#!/usr/bin/env python3
"""Generate the ca65 disassembly of the VG Pocket 50-in-1 ROM.

usage: tools/disasm.py [--cdl data/vgpocket.cdl.gz] [--out src]

Inputs: baserom.bin (not distributed), the code/data log recorded with the
patched emulator (tools/furb_cdl_patch.py, tools/playgame.py), and the
hand-written knowledge in tools/symbols.py.

The ROM is cut into 8 KiB banks.  Each bank is owned by one "module": the
boot menu, the shared engine block that holds 10 small games, or one of the
41 stand-alone games.  A module is one ca65 assembly unit (src/<module>/main.s)
that includes one file per bank, so labels in the module's fixed banks
($C000-$FFFF) are visible to its switchable banks.  ld65 (vgpocket.cfg)
writes every bank back to its file offset; tools/build.py checks the SHA-1.
"""
import os, re, sys, gzip, argparse, collections
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import m6502, vgpocket as vg
import symbols

ROOT = os.path.normpath(os.path.join(HERE, '..'))
BANK = 0x2000
NBANKS = vg.SIZE // BANK
INCBIN_MIN = 1024          # non-code runs at least this long are .incbin'd from baserom.bin

# ------------------------------------------------------------------ modules
def module_table():
    """[(name, title, file_start, size, fixed_c000_file)]"""
    mods = []
    seen = {}
    for i in range(vg.NUM_GAMES):
        s, n = vg.window(i)
        seen.setdefault((s, n), []).append(i)
    for (s, n), games in sorted(seen.items()):
        if len(games) > 1:
            name, title = 'engine10', 'Shared engine (10 games)'
        else:
            g = games[0]
            name = 'g%02d_%s' % (g, symbols.slug(vg.name(g)))
            title = vg.name(g)
        mods.append(dict(name=name, title=title, start=s, size=n, games=games, fixed=s + n - 0x4000))
    # the boot menu runs in the first 512 KiB; it owns what no game window covers there
    mods.append(dict(name='menu', title='Boot menu', start=0, size=0x80000, games=[], fixed=0x7C000))
    owner = [None] * NBANKS
    for m in mods:
        if m['name'] == 'menu': continue
        for b in range(m['start'] // BANK, (m['start'] + m['size']) // BANK):
            owner[b] = m
    menu = mods[-1]
    for b in range(0x80000 // BANK):
        if owner[b] is None: owner[b] = menu
    for b in range(NBANKS):
        if owner[b] is None:
            sys.exit('bank %03X has no owner' % b)
    return mods, owner

# ------------------------------------------------------------------ analysis
class Rom:
    def __init__(self, cdl_path):
        self.rom = vg.rom()
        raw = gzip.open(cdl_path).read() if cdl_path.endswith('.gz') else open(cdl_path, 'rb').read()
        self.flags = raw[:vg.SIZE]
        self.page = raw[vg.SIZE:2 * vg.SIZE]

def bank_origin(R, b, owner):
    m = owner[b]
    off = b * BANK
    if off == m['fixed']: return 0xC000
    if off == m['fixed'] + BANK: return 0xE000
    cnt = collections.Counter(R.page[off + i] for i in range(BANK) if R.page[off + i])
    if cnt:
        pg = cnt.most_common(1)[0][0] - 1
        return pg << 13
    return 0x8000

def mem_for(R, m, origins):
    """CPU-view accessor for one module: fixed banks + one switchable bank."""
    fixed = m['fixed']
    def make(bank_file, bank_org):
        def mem(a):
            if 0xC000 <= a <= 0xFFFF:
                return R.rom[fixed + a - 0xC000]
            if bank_file is not None and bank_org <= a < bank_org + BANK:
                return R.rom[bank_file + a - bank_org]
            return None
        return mem
    return make

FLOW_END = {'RTS', 'RTI', 'JMP', 'BRK'}
BRANCH = {'BPL', 'BMI', 'BVC', 'BVS', 'BCC', 'BCS', 'BNE', 'BEQ'}

def file_of(m, origins, cur_bank_file, cur_org, a):
    """file offset of CPU address a as seen from code in the given bank, or None"""
    if 0xC000 <= a <= 0xFFFF:
        return m['fixed'] + a - 0xC000
    if cur_bank_file is not None and cur_org <= a < cur_org + BANK:
        return cur_bank_file + a - cur_org
    return None

def dummy_read(R, f):
    """True if byte f was only read as data, and that read can be the 6502's discarded read
    of the next byte: after an executed one-byte instruction (implied/accumulator, RTS, RTI),
    or after an executed branch that was taken."""
    if R.flags[f] != 4: return False
    p = f - 1
    if R.flags[p] & 1 and R.rom[p] in m6502.OPS and m6502.SIZE[m6502.OPS[R.rom[p]][1]] == 1: return True
    p = f - 2
    return bool(R.flags[p] & 1 and R.rom[p] in m6502.OPS and m6502.OPS[R.rom[p]][0] in BRANCH)

def region_code():
    """bytes that data/regions identifies as code (KIND code), and gaps of up to three bytes
    between two such lines: the log has a read there (an operand or a discarded read), but
    the evidence of the lines is that execution runs through"""
    rng = sorted((a, b) for a, (b, k, _) in _read_region_notes().items() if k == 'code')
    out = set(); last = None
    for a, b in rng:
        out.update(range(last if last is not None and a - last <= 3 else a, b))
        last = b
    return out

def analyse(R, mods, owner, origins):
    code = {}           # file offset -> (mn, mode, arg, size)
    entry_why = {}
    # seeds: CDL opcodes (only where executed at the bank's chosen origin)
    seeds = []
    for b in range(NBANKS):
        off = b * BANK
        org = origins[b]
        for i in range(BANK):
            if R.flags[off + i] & 1 and R.page[off + i] == 1 + (org >> 13):
                seeds.append(off + i)
    for m in mods:
        s, n = m['start'], m['size']
        v = R.rom[s + n - 6:s + n]
        for k in (0, 2, 4):
            a = v[k] | v[k + 1] << 8
            if a >= 0xC000: seeds.append(m['fixed'] + a - 0xC000)
        # the kernel installs its NMI/IRQ hooks with  lda #<h / sta $3C|$3A / lda #>h / sta $3D|$3B
        fx = R.rom[m['fixed']:m['fixed'] + 0x4000]
        for i in range(len(fx) - 8):
            if fx[i] == 0xA9 and fx[i + 2] == 0x85 and fx[i + 3] in (0x3A, 0x3C) and \
               fx[i + 4] == 0xA9 and fx[i + 6] == 0x85 and fx[i + 7] == fx[i + 3] + 1:
                a = fx[i + 1] | fx[i + 5] << 8
                if a >= 0xC000: seeds.append(m['fixed'] + a - 0xC000)
    for off, why in symbols.extra_entries(bytes(R.rom)):
        seeds.append(off)
    ok = region_code()
    inline_jsr = set()
    jtables = {}        # file offset of JSR JumpTableA -> [(word file offset, target file offset, target cpu)]
    def run(work):
      while work:
          off = work.pop()
          if off in code: continue
          b = off // BANK
          m = owner[b]
          org = origins[b]
          cpu = org + (off - b * BANK)
          bank_file = b * BANK
          def mem(a, bank_file=bank_file, org=org):
              f = file_of(m, origins, bank_file, org, a)
              if f is None or not (bank_file <= f < bank_file + BANK): return None   # stay inside this bank
              return R.rom[f]
          d = m6502.decode(mem, cpu)
          if not d: continue
          mn, mode, arg, n = d
          # refuse to decode over bytes the CDL saw only as data
          # (except a read the 6502 makes and discards, see dummy_read)
          # and except in code that data/regions identifies
          if any(R.flags[off + k] & 4 and not R.flags[off + k] & 3 and
                 not dummy_read(R, off + k) for k in range(n)) and \
             not any(off + k in ok for k in range(n)): continue
          # refuse overlaps with already decoded instructions
          if any((off + k) in code for k in range(1, n)) or any((off - k) in code and code[off - k][3] > k for k in (1, 2)):
              continue
          code[off] = d
          targets = []
          if mn in BRANCH:
              t = (cpu + 2 + (arg - 256 if arg >= 128 else arg)) & 0xFFFF
              targets.append(t)
          elif mn in ('JSR', 'JMP') and mode == 'abs':
              targets.append(arg)
          for t in targets:
              f = file_of(m, origins, bank_file, org, t)
              if f is not None and f // BANK == b or (f is not None and 0xC000 <= t):
                  work.append(f)
          fall = mn not in FLOW_END and not (mn == 'JSR' and symbols.is_inline_jsr(R, m, arg))
          if mn == 'JSR' and symbols.is_inline_jsr(R, m, arg):
              inline_jsr.add(off)
              ents = jump_table(R, m, origins, off, bank_file, org)
              jtables[off] = ents
              work.extend(f for _, f, _ in ents)
          if fall:
              work.append(off + n)
    run(list(seeds))
    # code of data/regions that the flow does not lead to (behind a jump table that is cut
    # short, or called by nothing): an instruction starts at the start of each stretch of it
    # and after each instruction there
    todo = sorted(ok)
    covered = lambda f: any(f - k in code and code[f - k][3] > k for k in (0, 1, 2))
    for i, f in enumerate(todo):
        if not covered(f) and (i == 0 or todo[i - 1] != f - 1 or covered(f - 1)): run([f])
    # library routines linked into a game but never called: where never-touched
    # bytes in a fixed bank equal the first 12 bytes of a routine decoded
    # elsewhere (a JSR/JMP target), decode from there too.  Repeat while that
    # finds more.
    for _ in range(4):
        starts = set()
        for off, (mn, mode, arg, n) in code.items():
            if mn in ('JSR', 'JMP') and mode == 'abs' and arg >= 0xC000:
                m = owner[off // BANK]
                if m is not None: starts.add(m['fixed'] + arg - 0xC000)
        keys = {bytes(R.rom[f:f + 12]) for f in starts if f in code}
        new = []
        for m in mods:
            fx = m['fixed']
            for f in range(fx, fx + 0x4000 - 12):
                if f in code: continue
                # untouched, apart from a discarded read (see dummy_read)
                if R.flags[f] and not dummy_read(R, f): continue
                if bytes(R.rom[f:f + 12]) in keys and not any(R.flags[f + 1:f + 12]): new.append(f)
        before = len(code)
        run(new)
        if len(code) == before: break
    # a table may have been read past its end before the code after it was decoded:
    # cut every table at the first word that overlaps decoded code
    for site, ents in jtables.items():
        for k, (w, f, a) in enumerate(ents):
            if w in code or (w + 1) in code or any((w - j) in code and code[w - j][3] > j for j in (1, 2)):
                jtables[site] = ents[:k]; break
    return code, inline_jsr, jtables

def jump_table(R, m, origins, site, bank_file, org):
    """words after JSR JumpTableA at file offset site: handler addresses, read
    until a word that is no handler address in this module, the CDL saw an opcode
    there, or the table runs into the lowest handler it has listed so far"""
    ents = []
    w = site + 3
    end = bank_file + BANK
    while len(ents) < 32 and w + 1 < end:
        if (R.flags[w] | R.flags[w + 1]) & 3: break
        after = [f for _, f, _ in ents if f > site]
        if after and w >= min(after): break
        a = R.rom[w] | R.rom[w + 1] << 8
        if a < 0x8000: break
        f = file_of(m, origins, bank_file, org, a)
        if f is None or not (m['start'] <= f < m['start'] + m['size']): break
        if not (f // BANK == bank_file // BANK or a >= 0xC000): break
        ents.append((w, f, a))
        w += 2
    return ents

# ------------------------------------------------------------------ references
# Every address the code or the data holds is written with a label where the
# target is a known place in the module, so that code and data can move (see
# tools/shifttest.py).  SYMBOLIC = False keeps everything that the old
# disassembly printed as a number numeric (the references are still found and
# reported, for the shift test's "before" numbers).
SYMBOLIC = True

LOADS = {'LDA': 'A', 'LDX': 'X', 'LDY': 'Y'}
STORES = {'STA': 'A', 'STX': 'X', 'STY': 'Y'}
WRITES = {'ADC': 'A', 'SBC': 'A', 'AND': 'A', 'ORA': 'A', 'EOR': 'A', 'PLA': 'A',
          'INX': 'X', 'DEX': 'X', 'TSX': 'X', 'INY': 'Y', 'DEY': 'Y'}
NEAR_PAIR = 10          # instructions between the two stores of a pointer

class Xref:
    """address references of one module: code operands, immediate pairs that build a
    pointer, pointer tables in data.  Fills
      items   {file offset: (size, kind, value, bank, how)}  data that holds an address:
              kind 'addr' (word), 'lo'/'hi' (one byte of value)
      imm     {code offset: ('lo'|'hi', value)}               LDA #<x / LDA #>x
      fields  [(file offset, size, value, symbolic, how)]     for tools/shifttest.py"""
    def __init__(self, R, m, banks, origins, code, owner, jtables, labels=None):
        self.R, self.m, self.banks, self.origins, self.code = R, m, banks, origins, code
        self.labels = labels or {}
        self.owner = owner
        self.mine = set(banks)
        self.win = collections.defaultdict(list)
        for b in banks: self.win[origins[b]].append(b)
        self.jt_words = set()
        self.jt_sites = jtables
        for site, ents in jtables.items():
            if owner[site // BANK] is m:
                for w, f, a in ents: self.jt_words.update((w, w + 1))
        self.items = {}
        self.imm = {}
        self.ptr_pairs = set()      # ((lo addr, index), (hi addr, index)) of RAM that holds pointers
        self.tables = {}            # file offset of a pointer table -> how it was found
        self.cands = []             # pointer tables seen in the code, see find()
        self._used = {}
        self.unconfirmed = []       # immediate pairs into scratch pointers that are not read through
        self.table_ents = {}        # table start -> targets of its entries
        self._reads = {}
        self.chains = []; self.refs = {}; self.pure = set()
        self.mapped = {}
        self.starts = set()
        self.mappers = {}
        self.item_file = {}         # item offset -> its target, where the bank comes from a table
        # banks seen mapped at run time where a reference is used (data/banks): file offset of
        # the instruction (LDA #< of an immediate pair) or data word -> (banks, name)
        self.runtime = {}
        for bk, cpu, tbs, name, note in bank_notes().get(m['name'], ()):
            self.runtime[bk * BANK + cpu - origins[bk]] = (tbs, name)

    # where does CPU address t, seen from code or data in bank b, lie?
    # site: the instruction, for the bank it has just mapped (see bank_context)
    def resolve(self, b, t, site=None):
        org = self.origins[b]
        if org <= t < org + BANK: return b * BANK + t - org, 'same'
        if t >= 0xC000: return self.m['fixed'] + t - 0xC000, 'fixed'
        if t < 0x8000: return None, 'ram'
        c = self.win.get(t & 0xE000, [])
        if len(c) == 1: return c[0] * BANK + (t & 0x1FFF), 'window'
        mapped = self.mapped.get(site, {}).get(t & 0xE000)
        if mapped is not None: return mapped * BANK + (t & 0x1FFF), 'mapped'
        rt = self.run_banks(site, t)
        if len(rt) == 1: return rt[0] * BANK + (t & 0x1FFF), 'runtime'
        return None, 'ambiguous' if c else 'unmapped'

    def run_banks(self, site, t):
        """the module's banks at t's window that data/banks lists for the reference at site"""
        rt = self.runtime.get(site) if site is not None else None
        if not rt: return []
        return [x for x in rt[0] if x in self.mine and self.origins[x] == t & 0xE000]

    def not_address(self, site):
        """data/banks says the value at site is no address (BANK CPU - ; why)"""
        rt = self.runtime.get(site)
        return bool(rt and not rt[0] and rt[1] == '-')

    def header_ref(self, site, t):
        """the name data/banks gives a reference at site that reads several banks at the same
        address (a table every one of those banks keeps at that place), or None"""
        rt = self.runtime.get(site) if site is not None else None
        return rt[1] if rt and rt[1] and rt[1] != '-' and len(self.run_banks(site, t)) > 1 else None

    def dead_load(self, off):
        """LDA abs at off loads a value nothing uses: A and the flags are loaded again before
        anything reads them, in the code that follows (also at the start of a routine it calls),
        e.g. the stray LDA $8000 / LDA $9000 some kernel games make before a load or a call"""
        code = self.code
        if code[off][0] != 'LDA' or code[off][1] != 'abs': return False
        g = off + code[off][3]; flags = True; depth = 0
        for _ in range(12):
            if g not in code: return False
            mn, mode, arg, n = code[g]
            if mn in ('ADC', 'SBC', 'AND', 'ORA', 'EOR', 'CMP', 'STA', 'PHA', 'TAX', 'TAY', 'BIT') or \
               mode == 'acc' or (mn in ('BEQ', 'BNE', 'BMI', 'BPL', 'PHP') and flags):
                return False
            if mn in ('LDA', 'PLA', 'TXA', 'TYA'): return True
            if mn in ('LDX', 'LDY', 'INX', 'DEX', 'INY', 'DEY', 'CPX', 'CPY', 'INC', 'DEC') or \
               (mn in ('ASL', 'LSR', 'ROL', 'ROR') and mode != 'acc'): flags = False
            if mn == 'JSR' and mode == 'abs' and depth == 0 and not symbols.is_inline_jsr(self.R, self.m, arg):
                f, how = self.resolve(g // BANK, arg)
                if f is None: return False
                g = f; depth = 1; continue
            if mn in ('JSR', 'JMP', 'RTS', 'RTI', 'BRK') or mode == 'rel': return False
            g += n
        return False

    def bank_context(self):
        """code that maps a bank and then calls or reads into it, in straight-line code:
        LDA #n / STA bankvar / JSR MapRom8000 (or MapRomA000) / JSR $9xxx.  The bank
        routines are read to find their variable and how it becomes the bank number
        (LDA var / LSR A / STA $4107).  Fills self.mapped {instruction: {window: bank}}"""
        code = self.code
        mappers = {}
        for f, nm in self.labels.items():
            if nm not in ('MapRom8000', 'MapRomA000') or f not in code: continue
            var = None; sh = 0; g = f
            for _ in range(8):
                if g not in code: break
                mn, mode, arg, n = code[g]
                if mn == 'LDA' and mode == 'zp': var = arg; sh = 0
                elif mn == 'LSR' and mode == 'acc': sh += 1
                elif mn == 'RTS': break
                g += n
            if var is not None: mappers[f] = (0x8000 if nm == 'MapRom8000' else 0xA000, var, sh)
        self.mappers = mappers
        if not mappers: return
        nb = self.m['size'] // BANK; first = self.m['start'] // BANK
        for seq in self.sequences():
            a = None; vals = {}; state = {}
            for off, (mn, mode, arg, n) in seq:
                if state: self.mapped[off] = dict(state)
                if mn == 'LDA': a = arg if mode == 'imm' else None
                elif mn == 'STA' and mode == 'zp': vals[arg] = a
                elif mn == 'JSR':
                    f, how = self.resolve(off // BANK, arg)
                    if f in mappers:
                        w, var, sh = mappers[f]
                        if vals.get(var) is not None:
                            bk = first + ((vals[var] >> sh) & (nb - 1))
                            if self.origins[bk] == w and bk in self.mine: state[w] = bk
                            else: state.pop(w, None)
                        else: state.pop(w, None)
                    elif not (0x8000 <= arg < 0xC000): state = {}
                    a = None
                elif mn in WRITES or mode == 'acc' or mn in ('TXA', 'TYA'): a = None

    def inside_ins(self, f):
        return any((f - k) in self.code and self.code[f - k][3] > k for k in (1, 2))

    def data_ok(self, f):
        """f can hold a data item: no code, no jump-table word, inside the module"""
        return f not in self.code and not self.inside_ins(f) and f not in self.jt_words and \
            f // BANK in self.mine and not self.R.flags[f] & 3

    def add_item(self, f, size, kind, value, how):
        if any(not self.data_ok(f + k) for k in range(size)): return False
        for k in range(size):
            if (f + k) in self.items: return (f + k) == f and self.items[f][:2] == (size, kind)
            if (f + k - 1) in self.items and self.items[f + k - 1][0] == 2: return False
        self.items[f] = (size, kind, value, f // BANK, how)
        return True

    # ---- code: register tracking along straight-line code
    def sequences(self):
        """lists of (offset, instruction) of straight-line code, cut at flow ends and at
        branch/jump targets (where the register contents are not known)"""
        code, R = self.code, self.R
        entry = set()
        for b in self.banks:
            org = self.origins[b]
            for i in range(BANK):
                off = b * BANK + i
                if off not in code: continue
                mn, mode, arg, n = code[off]
                if mode == 'rel':
                    t = (org + i + 2 + (arg - 256 if arg >= 128 else arg)) & 0xFFFF
                elif mn in ('JMP', 'JSR') and mode == 'abs': t = arg
                else: continue
                f, how = self.resolve(b, t)
                if f is not None: entry.add(f)
        out = []
        for b in self.banks:
            seq = []
            for i in range(BANK):
                off = b * BANK + i
                if off not in code: continue
                if seq and (seq[-1][0] + seq[-1][1][3] != off or off in entry):
                    out.append(seq); seq = []
                seq.append((off, code[off]))
                if code[off][0] in ('RTS', 'RTI', 'JMP', 'BRK'):
                    out.append(seq); seq = []
            if seq: out.append(seq)
        return out

    def stores(self, seq):
        """[(k, store offset, dst (addr, index), src)] of one sequence; src is
        ('imm', value, load offset) or ('mem', addr, index, gen, inc, load offset)"""
        reg = {}; gen = {'X': 0, 'Y': 0}; inc = {'X': 0, 'Y': 0}
        yc = None; ytab = False      # Y: a known constant, or an index set by TAY
        out = []
        for k, (off, (mn, mode, arg, n)) in enumerate(seq):
            idx = {'abx': 'X', 'zpx': 'X', 'aby': 'Y', 'zpy': 'Y'}.get(mode, '')
            if mn in ('INY', 'DEY'):
                if yc is not None: yc = (yc + (1 if mn == 'INY' else -1)) & 0xFF
            elif mn == 'TAY': yc = None; ytab = True
            elif mn == 'LDY' and mode == 'imm': yc = arg; ytab = False
            elif mn in ('LDY', 'JSR', 'PLA') and mn != 'PLA': yc = None; ytab = False
            if mn in LOADS:
                r = LOADS[mn]
                if mode == 'imm': reg[r] = ('imm', arg, off)
                elif mode in ('zp', 'abs', 'zpx', 'abx', 'zpy', 'aby'):
                    reg[r] = ('mem', arg, idx, gen.get(idx), inc.get(idx), off)
                elif mode == 'izy' and r == 'A':
                    # LDA (p),Y: a field of the record p points at, or an entry of a table
                    reg[r] = ('ind', arg, yc, gen['Y'] if ytab else None, inc['Y'], off)
                else: reg.pop(r, None)
                if r in gen: gen[r] += 1; inc[r] = 0
                # a load whose index register was just changed refers to other bytes
            elif mn in STORES and mode in ('zp', 'abs', 'zpx', 'abx', 'zpy', 'aby'):
                s = reg.get(STORES[mn])
                if s: out.append((k, off, (arg, idx), s))
            elif mn in ('TAX', 'TAY', 'TXA', 'TYA'):
                src, dst = {'TAX': ('A', 'X'), 'TAY': ('A', 'Y'), 'TXA': ('X', 'A'), 'TYA': ('Y', 'A')}[mn]
                if reg.get(src): reg[dst] = reg[src]
                else: reg.pop(dst, None)
                if dst in gen: gen[dst] += 1; inc[dst] = 0
            elif mn in ('INX', 'INY', 'DEX', 'DEY'):
                r = mn[2]
                reg.pop(r, None)
                inc[r] += 1 if mn[:2] == 'IN' else -1
            elif mn in WRITES or (mode == 'acc'):
                r = WRITES.get(mn, 'A')
                reg.pop(r, None)
                if r in gen: gen[r] += 1; inc[r] = 0
            elif mn == 'JSR':
                reg = {}; gen = {'X': gen['X'] + 1, 'Y': gen['Y'] + 1}; inc = {'X': 0, 'Y': 0}
        return out

    def find(self):
        code = self.code
        self.bank_context()
        self.banked_jump_tables()
        # pointers in RAM: operands of (zp),Y, (zp,X) and JMP (abs)
        for off, (mn, mode, arg, n) in code.items():
            if off // BANK not in self.mine: continue
            if mode in ('izy', 'izx'): self.ptr_pairs.add(((arg, ''), ((arg + 1) & 0xFF, '')))
            elif mode == 'ind':
                if arg < 0x8000: self.ptr_pairs.add(((arg, ''), (arg + 1, '')))
                else:
                    f, how = self.resolve(off // BANK, arg)
                    if f is not None: self.word_at(f, 'JMP (indirect) pointer')
        ind_banks = collections.defaultdict(set)      # pointer variable -> banks that read through it
        for off, (mn, mode, arg, n) in code.items():
            if off // BANK in self.mine and mode in ('izy', 'izx', 'ind'): ind_banks[arg].add(off // BANK)
        seqs = self.sequences()
        st = [self.stores(s) for s in seqs]
        same_loc = lambda a, b: a == b or (a[1] == b[1] and a[0] == b[0])
        # pointer pairs: two stores into the low and high byte of a known pointer.
        # RAM sources make new pointer locations (repeat until nothing new).
        found = []
        base = set(self.ptr_pairs)
        # stores into the base pointers that are not part of a pair (numbers, arithmetic):
        # such a variable is also scratch space, and a pair stored in it must be read through
        paired = set()
        for ss in st:
            for i, (k1, o1, d1, s1) in enumerate(ss):
                for k2, o2, d2, s2 in ss:
                    if abs(k1 - k2) <= NEAR_PAIR and ((d1, d2) in base or (d2, d1) in base):
                        paired.add(o1)
        group = lambda b: 'fixed' if self.origins[b] >= 0xC000 else b
        scratch = collections.defaultdict(set)      # address -> banks (or 'fixed') with such stores
        for off, (mn, mode, arg, n) in code.items():
            if off // BANK in self.mine and mode in ('zp', 'abs') and off not in paired and \
               mn in ('STA', 'STX', 'STY', 'ASL', 'LSR', 'ROL', 'ROR'):
                scratch[arg].add(group(off // BANK))
        def is_scratch(a, b):
            g = scratch.get(a, ())
            return bool(g) if group(b) == 'fixed' else (b in g or 'fixed' in g)
        bad = set()                 # RAM pairs that also get numbers stored in them
        for _ in range(6):
            new = set()
            found = []
            self.unconfirmed = []
            for seq, ss in zip(seqs, st):
                used = set()
                for i, (k1, o1, d1, s1) in enumerate(ss):
                    for j, (k2, o2, d2, s2) in enumerate(ss):
                        if i == j or abs(k1 - k2) > NEAR_PAIR or j in used: continue
                        if (d1, d2) not in self.ptr_pairs: continue
                        # a pointer variable the code also uses for numbers: the value
                        # must be read through it afterwards
                        if (d1, d2) in base and not d1[1] and (is_scratch(d1[0], o1 // BANK) or
                                                               is_scratch(d2[0], o1 // BANK)):
                            last = max(o1, o2)
                            # read through in the code after the stores, or (a pointer kept
                            # for later) somewhere else in the same switchable bank
                            local = o1 // BANK in ind_banks.get(d1[0], ()) and self.origins[o1 // BANK] < 0xC000
                            if not local and not self.setter(last) and \
                               not self.ptr_used(last + code[last][3], d1[0], d2[0]):
                                if s1[0] == s2[0] == 'imm' and s1[2] != s2[2]:
                                    self.unconfirmed.append((s1[2], s2[2], s1[1] | s2[1] << 8, o1 // BANK))
                                continue
                        found.append((seq, s1, s2, o1, o2, d1, d2))
                        used.add(j)
                        if s1[0] == s2[0] == 'imm' and (s1[1] | s2[1] << 8) < 0x8000 and (d1, d2) not in base:
                            bad.add((d1, d2))
                        # a pointer copied from RAM: the source holds a pointer too, if it is a
                        # word (high byte after the low byte) or two arrays with the same index
                        if s1[0] == s2[0] == 'mem' and s1[1] < 0x8000 and s2[1] < 0x8000 and \
                           s1[2] == s2[2] and (s2[1] == s1[1] + 1 or
                                               s1[2] and s1[1] >= 0x100 and 0 < abs(s2[1] - s1[1]) <= 0x40):
                            p = ((s1[1], s1[2]), (s2[1], s2[2]))
                            if p not in self.ptr_pairs: new.add(p)
                        break
            if not new and not (bad & self.ptr_pairs): break
            self.ptr_pairs |= new
            self.ptr_pairs -= bad
        # immediates: LDA #<x ... LDA #>x
        allst = collections.defaultdict(set)       # load offset -> destinations it was stored to
        for ss in st:
            for k, o, d, s in ss:
                if s[0] == 'imm': allst[s[2]].add(d)
        ptr_locs = {x for p in self.ptr_pairs for x in p}
        self.pairs_imm = []
        self.refs = collections.defaultdict(set)    # pointer pair -> {(target, end of the stores)}
        chains = []
        for seq, s1, s2, o1, o2, d1, d2 in found:
            dst = (d1, d2); end = max(o1, o2) + code[max(o1, o2)][3]
            if s1[0] == s2[0] == 'imm':
                v = s1[1] | s2[1] << 8
                if v < 0x8000 or s1[2] == s2[2]: continue
                f, how = self.resolve(o1 // BANK, v)
                if f is not None and not self.plausible(f): continue
                # the same LDA # also feeds a variable that holds no pointer: leave it alone
                shared = any(d not in ptr_locs for d in allst[s1[2]] | allst[s2[2]])
                self.pairs_imm.append((s1[2], s2[2], v, o1 // BANK, shared))
                if f is not None and self.owner[f // BANK] is self.m: self.refs[dst].add((f, end))
            elif s1[0] == s2[0] == 'mem' and s1[1] >= 0x8000 and s2[1] >= 0x8000 and \
                    s1[2] == s2[2] and s1[3] == s2[3]:
                self.rom_pair(o1 // BANK, s1, s2, dst, end)
            elif s1[0] == s2[0] == 'ind' and s1[1] == s2[1]:
                P = ((s1[1], ''), ((s1[1] + 1) & 0xFF, ''))
                if s1[2] is not None and s2[2] == (s1[2] + 1) & 0xFF:
                    chains.append((P, 'field', s1[2], dst, s1[5], end))
                elif s1[3] is not None and s1[3] == s2[3] and s2[4] == s1[4] + 1:
                    chains.append((P, 'table', s1[4], dst, s1[5], end))
        # the kernel's SetObjectPalettes reads the four palette pointers of a frame record
        # (+2, +4, +6, +8; 0 = none) in a loop on $03, which the register tracking cannot see
        for f, nm in self.labels.items():
            if nm == 'SetObjectPalettesNext' and f // BANK in self.mine:
                g = f
                for _ in range(4):
                    if g not in code: break
                    if code[g][1] == 'izy':
                        zp = code[g][2]
                        for k in (2, 4, 6, 8):
                            chains.append((((zp, ''), ((zp + 1) & 0xFF, '')), 'field', k, ((0, ''), (1, '')), g, g))
                        break
                    g += code[g][3]
        self.chains = chains
        self.pure = {p for p in base if not is_scratch(p[0][0], self.banks[0]) and not is_scratch(p[1][0], self.banks[0])}
        self.stage_tables()
        self.region_tables()
        self.vectors()
        # tables found in the code: all starts are known first, so that a table
        # stops where the next one begins
        self.starts = {c[1] for c in self.cands} | {c[2] for c in self.cands if c[0] == 'split'}
        self.object_tables()
        self.index_routines()
        for c in self.cands:
            if c[0] == 'word': ents = self.word_table(c[1], c[2], strict=c[3])
            elif c[0] == 'one': ents = self.word_at(c[1], c[2])
            else: ents = self.split_table(c[1], c[2], c[3])
            for t in ents or (): self.refs[c[-2]].add((t, c[-1]))
        self.follow_chains()
        self.sound_data()
        # data words that data/banks lists as pointers the game used at run time, where the
        # code reading has not found them
        for f, (tbs, name) in sorted(self.runtime.items()):
            if f in self.code or f in self.items or len(tbs) != 1 or f // BANK not in self.mine: continue
            if (f + 1) // BANK != f // BANK: continue
            v = self.R.rom[f] | self.R.rom[f + 1] << 8
            if v >= 0x8000 and self.resolve(f // BANK, v, f)[0] is not None:
                self.add_item(f, 2, 'addr', v, 'pointer used at run time')

    def ptr_used(self, start, lo, hi, depth=3):
        """True if a path from code offset start reads through the pointer lo/hi
        ((lo),Y, (lo,X), JMP (lo); also in a called routine) before it is stored to"""
        key = (start, lo, depth)
        if key in self._used: return self._used[key]
        self._used[key] = False
        code = self.code
        seen = set(); work = [start]; res = False
        while work and len(seen) < 1000 and not res:
            off = work.pop()
            if off in seen or off not in code: continue
            seen.add(off)
            mn, mode, arg, n = code[off]
            b = off // BANK
            if mode in ('izy', 'izx', 'ind') and arg == lo: res = True; break
            if mn in ('STA', 'STX', 'STY', 'ASL', 'LSR', 'ROL', 'ROR') and mode in ('zp', 'abs') and arg in (lo, hi) \
               and not self.reads_before(off, lo, hi):
                continue            # overwritten (pointer arithmetic, LDA lo / ADC / STA lo, goes on)
            if mn in ('RTS', 'RTI', 'BRK'): continue
            if mn == 'JMP':
                if mode == 'abs':
                    f, how = self.resolve(b, arg)
                    if f is not None: work.append(f)
                continue
            if mn == 'JSR':
                if symbols.is_inline_jsr(self.R, self.m, arg): continue
                f, how = self.resolve(b, arg)
                if f is not None and depth > 0 and self.ptr_used(f, lo, hi, depth - 1): res = True; break
            elif mode == 'rel':
                t = (self.origins[b] + off % BANK + 2 + (arg - 256 if arg >= 128 else arg)) & 0xFFFF
                f, how = self.resolve(b, t)
                if f is not None: work.append(f)
            work.append(off + n)
        self._used[key] = res
        return res

    def setter(self, off):
        """the store at off is followed only by more constant loads and stores, then RTS:
        a routine that sets up pointers for its caller"""
        for _ in range(12):
            off += self.code[off][3]
            if off not in self.code: return False
            mn, mode, arg, n = self.code[off]
            if mn == 'RTS': return True
            if not (mn in LOADS and mode == 'imm' or mn in STORES and mode in ('zp', 'abs')): return False
        return False

    def reads_before(self, off, lo, hi):
        """one of the 4 instructions before code offset off reads lo or hi"""
        for _ in range(4):
            prev = [off - k for k in (1, 2, 3) if (off - k) in self.code and self.code[off - k][3] == k]
            if not prev: return False
            off = prev[0]
            mn, mode, arg, n = self.code[off]
            if mode in ('zp', 'abs') and arg in (lo, hi) and mn in ('LDA', 'ADC', 'SBC', 'ORA', 'AND', 'EOR', 'LDX', 'LDY'):
                return True
        return False

    def plausible(self, f):
        """a pointer built in the code may point at f: an instruction, or data the CPU read
        or that data/regions describes (not inside an instruction, not untouched bytes)"""
        if self.inside_ins(f): return False
        if f in self.code or self.R.flags[f] & 4: return True
        return in_region(f)

    # ---- pointer tables
    def rom_pair(self, b, s1, s2, dst=None, end=None):
        """a pointer was loaded from ROM: s1 low byte, s2 high byte (same index register)"""
        e1 = s1[1] + (s1[4] or 0); e2 = s2[1] + (s2[4] or 0)
        idx = s1[2]
        f1, h1 = self.resolve(b, e1, s1[5]); f2, h2 = self.resolve(b, e2, s2[5])
        if e2 == e1 + 1:
            if not idx:
                if f1 is not None: self.cands.append(('one', f1, 'pointer read at $%04X' % e1, dst, end))
                return
            if f1 is not None: self.cands.append(('word', f1, 'word table read with %s' % idx, False, dst, end))
            elif h1 == 'ambiguous':
                # in each bank seen mapped there at run time (data/banks), and in each other bank
                # of the window where the table ends exactly at its lowest target
                rb = self.run_banks(s1[5], e1)
                for c in self.win[e1 & 0xE000]:
                    self.cands.append(('word', c * BANK + (e1 & 0x1FFF), 'word table read at $%04X,%s' % (e1, idx), c not in rb, dst, end))
        elif idx and f1 is not None and f2 is not None and f1 // BANK == f2 // BANK:
            self.cands.append(('split', f1, f2, 'split table read with %s' % idx, dst, end))

    def target_class(self, b, v, site=None):
        f, how = self.resolve(b, v, site)
        if f is None: return how, None
        if self.owner[f // BANK] is not self.m: return 'outside', None
        return f // BANK, f

    def item_target(self, w):
        """file offset in the module that the item at w points at, or None"""
        it = self.items.get(w)
        if not it: return None
        if w in self.item_file: return self.item_file[w]
        cls, tf = self.target_class(it[3], it[2], w)
        return tf

    def banked_jump_tables(self):
        """LDY i / LDA banks,Y / STA bankvar / JSR MapRomA000 / LDA i / JSR JumpTableA
        (the game template's StateMajor4, the shared engine's StartSubGame): entry k of
        the jump table is in the bank that entry k of the bank table maps"""
        if not self.mappers: return
        R, code = self.R, self.code
        nb = self.m['size'] // BANK; first = self.m['start'] // BANK
        for seq in self.sequences():
            tbl = None; vals = {}; bank_of = {}
            for off, (mn, mode, arg, n) in seq:
                if off // BANK not in self.mine: break
                if mn == 'LDA':
                    tbl = None
                    if mode in ('aby', 'abx'):
                        f, how = self.resolve(off // BANK, arg, off)
                        if f is not None and self.owner[f // BANK] is self.m: tbl = f
                elif mn == 'STA' and mode == 'zp': vals[arg] = tbl
                elif mn == 'JSR':
                    f, how = self.resolve(off // BANK, arg)
                    if f in self.mappers:
                        w, var, sh = self.mappers[f]
                        if vals.get(var) is not None: bank_of[w] = (vals[var], sh)
                    elif symbols.is_inline_jsr(R, self.m, arg) and bank_of and \
                            not any(e for e in self.jt_sites.get(off, ())):
                        for win, (t, sh) in bank_of.items():
                            count = (t - off - 3) // 2 if off < t <= off + 3 + 64 else 16
                            for k in range(count):
                                wd = off + 3 + 2 * k
                                if t + k >= (t // BANK + 1) * BANK or wd + 1 >= (wd // BANK + 1) * BANK: break
                                v = R.rom[wd] | R.rom[wd + 1] << 8
                                bk = first + ((R.rom[t + k] >> sh) & (nb - 1))
                                if not (win <= v < win + BANK) or self.origins[bk] != win or bk not in self.mine:
                                    break
                                tf = bk * BANK + (v & 0x1FFF)
                                if tf not in code: break
                                if self.add_item(wd, 2, 'addr', v, 'jump table into a mapped bank'):
                                    self.item_file[wd] = tf
                        break
                    tbl = None
                elif mn in WRITES or mode == 'acc' or mn in ('TXA', 'TYA'): tbl = None

    def word_at(self, f, how):
        """one pointer word at f; returns [its target] (file offsets in the module)"""
        if f + 1 >= (f // BANK + 1) * BANK: return []
        v = self.R.rom[f] | self.R.rom[f + 1] << 8
        if v >= 0x8000 and self.add_item(f, 2, 'addr', v, how) and self.item_target(f) is not None:
            return [self.item_target(f)]
        return []

    def word_table(self, ft, how, strict=False, count=None, mixed=False, most=256):
        """pointer words from ft: up to count, or while the words point into the same
        bank as the first (or all into the fixed banks) and the table does not run
        into the lowest address it points at after itself, code, a jump table or
        another table.  strict: the table must end exactly where its lowest target
        starts, with every word pointing into its own bank (tables found in one of
        several banks that the code sees at the same address); mixed: a table of a
        known format, whose words may point into any bank of the module, also at
        bytes the code logger never saw read; most: the largest number of words"""
        if ft in self.tables: return self.table_ents.get(ft, [])
        R = self.R
        b = ft // BANK; end = (b + 1) * BANK
        limit = end; cls0 = None; ents = []
        while len(ents) < (count or most):
            w = ft + 2 * len(ents)
            if w + 1 >= limit: break
            if not (self.data_ok(w) and self.data_ok(w + 1)): break
            if ents and (w in self.tables or w in self.items or w in self.starts): break
            if (R.flags[w] ^ R.flags[w + 1]) & 4: break
            v = R.rom[w] | R.rom[w + 1] << 8
            if v < 0x8000 and count is None: break
            cls, tf = self.target_class(b, v, w)
            if count is None:
                if cls0 is None: cls0 = cls
                elif cls != cls0 and not (not strict and isinstance(cls, int) and isinstance(cls0, int) and
                                          (mixed or self.plausible(tf))):
                    break           # a table may point into several banks of its module
                if cls == 'outside': break
            if tf is not None and tf // BANK == b and ft <= tf <= w + 1 and count is None: break
            if tf is not None and count is None and self.inside_ins(tf): break
            if tf is not None and tf // BANK == b and tf > w: limit = min(limit, tf)
            ents.append((w, v))
        if strict:
            if len(ents) < 2 or cls0 != b or ft + 2 * len(ents) != limit: return []
        if not ents or (count is None and len(ents) < 2 and not strict and cls0 in ('ambiguous', 'unmapped')):
            return []
        self.tables[ft] = how
        out = []
        for w, v in ents:
            if v >= 0x8000 and self.add_item(w, 2, 'addr', v, how) and self.item_target(w) is not None:
                out.append(self.item_target(w))
        self.table_ents[ft] = out
        return out

    def split_table(self, fl, fh, how):
        if fl in self.tables: return self.table_ents.get(fl, [])
        R = self.R
        n = fh - fl if 0 < fh - fl <= 256 else (fl - fh if 0 < fl - fh <= 256 else 64)
        ents = []
        for k in range(n):
            a, c = fl + k, fh + k
            if a // BANK != fl // BANK or c // BANK != fh // BANK: break
            if not (self.data_ok(a) and self.data_ok(c)): break
            if k and (a in self.tables or c in self.tables or a in self.starts or c in self.starts or a == fh): break
            v = R.rom[a] | R.rom[c] << 8
            cls, tf = self.target_class(fl // BANK, v)
            ents.append((a, c, v, cls))
        good = [e for e in ents if e[3] not in ('outside', 'ram') and
                (e[3] in ('ambiguous', 'unmapped') or self.plausible(self.target_class(fl // BANK, e[2])[1]))]
        if len(good) < max(2, (3 * len(ents) + 3) // 4): return []
        self.tables[fl] = how; self.tables[fh] = how
        out = []
        for a, c, v, cls in good:
            if self.add_item(a, 1, 'lo', v, how) and self.add_item(c, 1, 'hi', v, how) and \
               isinstance(cls, int):
                out.append(self.target_class(fl // BANK, v)[1])
        self.table_ents[fl] = out
        return out

    def ptr_reads(self, start, lo, hi):
        """offsets of the instructions that read through the pointer lo/hi on the paths
        from code offset start, up to where it is stored to (called routines included)"""
        key = (start, lo)
        if key in self._reads: return self._reads[key]
        code = self.code
        seen = set(); work = [(start, 3)]; out = set()
        while work and len(seen) < 2000:
            off, depth = work.pop()
            if off in seen or off not in code: continue
            seen.add(off)
            mn, mode, arg, n = code[off]
            b = off // BANK
            if mode in ('izy', 'izx', 'ind') and arg == lo: out.add(off)
            if mn in ('STA', 'STX', 'STY', 'ASL', 'LSR', 'ROL', 'ROR', 'INC', 'DEC') and mode in ('zp', 'abs') \
               and arg in (lo, hi):
                continue            # stored to, or moved (the offsets are not known any more)
            if mn in ('RTS', 'RTI', 'BRK'): continue
            if mn == 'JMP':
                if mode == 'abs':
                    f, how = self.resolve(b, arg)
                    if f is not None: work.append((f, depth))
                continue
            if mn == 'JSR':
                if symbols.is_inline_jsr(self.R, self.m, arg): continue
                f, how = self.resolve(b, arg)
                if f is not None and depth > 0: work.append((f, depth - 1))
            elif mode == 'rel':
                t = (self.origins[b] + off % BANK + 2 + (arg - 256 if arg >= 128 else arg)) & 0xFFFF
                f, how = self.resolve(b, t)
                if f is not None: work.append((f, depth))
            work.append((off + n, depth))
        self._reads[key] = out
        return out

    def follow_chains(self):
        """pointers inside the records and tables that known pointers point at:
        LDY #k / LDA (p),Y / STA q / INY / LDA (p),Y / STA q+1 makes the word at +k of
        every record p can point at (on the paths from where p was set; anywhere for
        a pointer variable that holds nothing else) a pointer; with Y from TAY, p
        points at a word table"""
        done = set()
        for _ in range(6):
            grew = False
            for P, kind, k, dst, site, end in self.chains:
                for r, rend in list(self.refs.get(P, ())):
                    if (r, site, k) in done: continue
                    if P not in self.pure and site not in self.ptr_reads(rend, P[0][0], P[1][0]): continue
                    done.add((r, site, k))
                    if (r + k) // BANK != r // BANK: continue
                    if kind == 'field': ents = self.word_at(r + k, 'record field +%d' % k)
                    else: ents = self.word_table(r + k, 'table through a pointer')
                    for t in ents:
                        if (t, end) not in self.refs[dst]:
                            self.refs[dst].add((t, end)); grew = True
            if not grew: break

    def object_tables(self):
        """the kernel's object tables, read by EVTCVTFun (data/labels): a word table
        indexed by object type points at tables indexed by the high nibble of the
        object's state, then by its low nibble, then by EVTAction; that one points at
        records that start with the object's handler (EVTRunFun jumps there)"""
        code = self.code
        for f, nm in self.labels.items():
            if nm != 'EVTCVTFun' or f // BANK not in self.mine: continue
            g = f; tops = []
            for _ in range(12):
                if g not in code: break
                mn, mode, arg, n = code[g]
                if mn == 'LDA' and mode == 'aby':
                    t, how = self.resolve(g // BANK, arg, g)
                    # the tables at the same address in every bank seen mapped there (data/banks)
                    ts = [t] if t is not None else [x * BANK + (arg & 0x1FFF) for x in self.run_banks(g, arg)]
                    if not ts or any(self.owner[x // BANK] is not self.m for x in ts): break
                    if not tops or ts[0] == tops[0] + 0x100: tops.extend(ts)
                g += n
            if not tops: continue
            for t in tops: self.starts.add(t)
            lv1 = set()
            for t in tops:
                lv1.update(self.word_table(t, 'object type table', mixed=True, most=128))
            lv2 = set()
            for t in sorted(lv1): lv2.update(self.word_table(t, 'object state table', mixed=True, most=16))
            lv3 = set()
            for t in sorted(lv2): lv3.update(self.word_table(t, 'object animation table', mixed=True, most=16))
            lv4 = set()
            for t in sorted(lv3): lv4.update(self.word_table(t, 'object action table', mixed=True))
            for t in sorted(lv4): self.word_at(t, 'object handler')

    def index_routines(self):
        """a small routine found in several games, p = the word at p + 2*A:
        ASL A / TAY / LDA (p),Y / PHA / INY / LDA (p),Y / STA p+1 / PLA / STA p / RTS.
        Where code sets p to a table (LDA #< / STA p / LDA #> / STA p+1) and calls it,
        the table holds pointers; a second call in a row indexes the table found by
        the first"""
        code = self.code
        shape = [('ASL', 'acc'), ('TAY', 'imp'), ('LDA', 'izy'), ('PHA', 'imp'), ('INY', 'imp'),
                 ('LDA', 'izy'), ('STA', 'zp'), ('PLA', 'imp'), ('STA', 'zp'), ('RTS', 'imp')]
        routines = {}
        for f, (mn, mode, arg, n) in code.items():
            if mn != 'ASL' or mode != 'acc': continue
            g = f; ins = []
            for want in shape:
                if g not in code or code[g][:2] != want: break
                ins.append(code[g]); g += code[g][3]
            else:
                zp = ins[2][2]
                if ins[5][2] == zp and ins[6][2] == zp + 1 and ins[8][2] == zp: routines[f] = zp
        if not routines: return
        for seq in self.sequences():
            imm = {}; a = None; cur = {}       # zp -> tables p points at
            known = {(lo, hi) for lo, hi, v, bb, sh in self.pairs_imm}
            for off, (mn, mode, arg, n) in seq:
                if off // BANK not in self.mine: break
                if mn == 'LDA': a = (arg, off) if mode == 'imm' else None
                elif mn == 'STA' and mode == 'zp':
                    imm[arg] = a; cur.pop(arg, None); cur.pop((arg - 1) & 0xFF, None)
                elif mn == 'JSR':
                    f, how = self.resolve(off // BANK, arg)
                    zp = routines.get(f)
                    if zp is None: imm = {}; cur = {}; a = None; continue
                    if zp in cur: tabs = cur[zp]
                    elif imm.get(zp) is not None and imm.get(zp + 1) is not None:
                        (vl, lo), (vh, hi) = imm[zp], imm[zp + 1]
                        t, how = self.resolve(off // BANK, vl | vh << 8)
                        tabs = [t] if t is not None and self.owner[t // BANK] is self.m else []
                        if tabs and (lo, hi) not in known and lo != hi:
                            self.pairs_imm.append((lo, hi, vl | vh << 8, lo // BANK, False))
                    else: tabs = []
                    nxt = []
                    for t in tabs:
                        nxt += self.word_table(t, 'word table read by $%04X' % arg, mixed=True)
                    imm.pop(zp, None); imm.pop(zp + 1, None)
                    cur[zp] = nxt; a = None
                elif mn in WRITES or mode == 'acc' or mn in ('TXA', 'TYA'): a = None

    def sound_data(self):
        """the JungleTac sound driver (StartSoundTracks, data/labels): the sound pointer
        table it reads (LDA table,Y) points at headers 'channel count - 1, then channel
        and stream pointer per channel'; inside a stream, $FE $FF and a word jump back
        to the loop point"""
        R, code = self.R, self.code
        # StartSoundTracks, by name or by its code: ASL A / TAY / LDA t,Y / STA p /
        # INY / LDA t,Y / STA p+1 / LDY #0 / LDA (p),Y / STA n / INY / LDA (p),Y / TAX
        shape = [('ASL', 'acc'), ('TAY', 'imp'), ('LDA', 'aby'), ('STA', 'zp'), ('INY', 'imp'),
                 ('LDA', 'aby'), ('STA', 'zp'), ('LDY', 'imm'), ('LDA', 'izy'), ('STA', 'zp'),
                 ('INY', 'imp'), ('LDA', 'izy'), ('TAX', 'imp')]
        found = {f for f, nm in self.labels.items() if nm == 'StartSoundTracks'}
        for f, (mn, mode, arg, n) in code.items():
            if mn != 'ASL' or mode != 'acc' or f // BANK not in self.mine: continue
            g = f; ins = []
            for want in shape:
                if g not in code or code[g][:2] != want: break
                ins.append(code[g]); g += code[g][3]
            else:
                if ins[2][2] == ins[5][2] and ins[6][2] == ins[3][2] + 1 and ins[7][2] == 0 and \
                   ins[8][2] == ins[11][2] == ins[3][2]:
                    found.add(f)
        for f in sorted(found):
            if f // BANK not in self.mine: continue
            g = f; ft = None
            for _ in range(10):
                if g not in code: break
                mn, mode, arg, n = code[g]
                if mn == 'LDA' and mode == 'aby':
                    ft, how = self.resolve(g // BANK, arg, g); break
                g += n
            if ft is None: continue
            # the table may hold $0000 for unused sound numbers: read it word by word
            # up to the lowest header it points at
            heads = []; limit = (ft // BANK + 1) * BANK; w = ft
            while w + 1 < limit and len(heads) < 128:
                v = R.rom[w] | R.rom[w + 1] << 8
                if v:
                    t, how = self.resolve(w // BANK, v)
                    if t is None or self.owner[t // BANK] is not self.m or self.inside_ins(t) or \
                       not 1 <= R.rom[t] + 1 <= 6:
                        break
                    if t // BANK == w // BANK and t > w: limit = min(limit, t)
                    if self.add_item(w, 2, 'addr', v, 'sound pointer table'): heads.append(t)
                    elif w not in self.items: break
                    else: heads.append(self.item_target(w))
                w += 2
            self.tables.setdefault(ft, 'sound pointer table')
            streams = set()
            for h in heads:
                if h is None: continue
                cnt = R.rom[h] + 1
                if not 1 <= cnt <= 6: continue
                for k in range(cnt):
                    streams.update(self.word_at(h + 2 + 3 * k, 'sound header stream pointer'))
            marks = sorted(streams | set(heads) | set(self.tables))
            for st in sorted(streams):
                nxt = next((x for x in marks if x > st), st + 0x800)
                end = min(nxt, st + 0x800, (st // BANK + 1) * BANK - 3)
                for q in range(st, end):
                    if R.rom[q] == 0xFE and R.rom[q + 1] == 0xFF:
                        v = R.rom[q + 2] | R.rom[q + 3] << 8
                        t, how = self.resolve(q // BANK, v)
                        if t is not None and st <= t <= q: self.word_at(q + 2, 'sound stream loop')

    def stage_tables(self):
        """stage records of the game template (tools/stages.py): the palette pointer at +10"""
        try:
            import stages
        except ImportError: return
        for g, ls, tf in stages.find_tables(bytes(self.R.rom)):
            if not g in self.m['games']: continue
            self.word_table(tf, 'stage table (LoadStage)', count=len(stages.records(g, tf, bytes(self.R.rom))))
            for k, f, rec in stages.records(g, tf, bytes(self.R.rom)):
                self.word_at(f + 10, 'stage record palette pointer')

    def region_tables(self):
        """pointer tables named in data/regions: 'pointer table ... N words/entries' over the whole region"""
        for st, (end, kind, note) in region_notes().items():
            if st // BANK not in self.mine or 'pointer' not in note: continue
            for mt in re.finditer(r'(\$[0-9A-F]+|\d+) (?:words|word pointers|entries|pointers)', note):
                c = mt.group(1)
                n = int(c[1:], 16) if c.startswith('$') else int(c)
                if n and end - st == 2 * n:
                    self.word_table(st, 'region table', count=n); break

    def vectors(self):
        s, n = self.m['start'], self.m['size']
        for k in (6, 4, 2):
            self.word_at(s + n - k, 'vector')

# ------------------------------------------------------------------ output
def hexb(x): return '$%02X' % x

ROM_WRITES = {'STA', 'STX', 'STY', 'INC', 'DEC', 'ASL', 'LSR', 'ROL', 'ROR'}

def emit_module(R, m, banks, origins, code, owner, out_dir, regs, jtables, lib_entries=(), shift=None, write_banks=None):
    os.makedirs(out_dir, exist_ok=True)
    # ports at ROM addresses (the MMC3-style registers of include/vt09.inc) name writes only
    wregs = {a: nm for a, nm in regs.items() if a >= 0x8000}
    regs = {a: nm for a, nm in regs.items() if a < 0x8000}
    labels = {}     # file offset -> name
    # collect labels: every in-module reference that lands on an instruction start or on a non-code byte
    def lab_for(f, cpu):
        b = f // BANK
        if 0xC000 <= cpu: return 'L%04X' % cpu
        return 'B%03X_%04X' % (b, cpu)
    refs = collections.defaultdict(set)
    for b in banks:
        org = origins[b]
        for i in range(BANK):
            off = b * BANK + i
            if off not in code: continue
            mn, mode, arg, n = code[off]
            cpu = org + i
            if mode in ('abs', 'abx', 'aby', 'ind', 'rel'):
                t = (cpu + 2 + (arg - 256 if arg >= 128 else arg)) & 0xFFFF if mode == 'rel' else arg
                if t < 0x8000: continue
                f = file_of(m, origins, b * BANK, org, t)
                if f is None: continue
                if owner[f // BANK] is not m: continue
                # must not land inside an instruction
                if any((f - k) in code and code[f - k][3] > k for k in (1, 2)): continue
                labels[f] = symbols.name_for(m, f, t) or lab_for(f, t)
                refs[f].add(off)
    # vectors / named entry points
    s, n = m['start'], m['size']
    v = R.rom[s + n - 6:s + n]
    for k, nm in ((0, 'NMI'), (2, 'RESET'), (4, 'IRQ')):
        a = v[k] | v[k + 1] << 8
        if a >= 0xC000:
            f = m['fixed'] + a - 0xC000
            if f in code: labels[f] = symbols.name_for(m, f, a) or nm
    # unreferenced kernel routines (reached through pointers): routine starts are
    # instructions that follow an RTS/RTI/JMP or non-code bytes
    fx = m['fixed']
    for f in range(fx, fx + 0x4000):
        if f not in code or f in labels: continue
        prev = [f - k for k in (1, 2, 3) if (f - k) in code and code[f - k][3] == k]
        if prev and code[prev[0]][0] not in ('RTS', 'RTI', 'JMP'): continue
        nm = symbols.name_for(m, f, 0xC000 + f - fx)
        if nm: labels[f] = nm
    for f in range(fx, fx + 0x4000):
        if f in code and code[f][0] == 'JMP' and code[f][1] == 'ind' and code[f][2] in (0x3A, 0x3C) \
           and m['name'] in symbols._kernel_mods:
            labels[f] = 'JmpNMIFunPtr' if code[f][2] == 0x3C else 'JmpIRQFunPtr'
    # jump tables after JSR JumpTableA: label every handler, and in kernel games
    # name the handlers of the state machine after their state numbers
    jt_words = {}
    mine = [s for s in jtables if owner[s // BANK] is m]
    for site in mine:
        for w, f, a in jtables[site]:
            if f in code:
                if f not in labels: labels[f] = symbols.name_for(m, f, a) or lab_for(f, a)
                jt_words[w] = f
    # a label cannot sit on the second byte of a .word: such operands stay numeric
    for w in jt_words:
        if (w + 1) in labels and (w + 1) not in code: del labels[w + 1]
    zp = symbols.state_zp(m)
    if zp is not None:
        auto = lambda f: f in labels and (labels[f].startswith('L') or labels[f].startswith('B')) and \
            all(c in '0123456789ABCDEF_' for c in labels[f][1:])
        cpu_of = lambda f: origins[f // BANK] + f % BANK
        majors = []
        for site in mine:
            if symbols.state_table_kind(R.rom, site, zp) == 'major':
                for k, (w, f, a) in enumerate(jtables[site]):
                    if f in code:
                        majors.append((k, f, a))
                        if auto(f): labels[f] = 'StateMajor%X' % k
        def calls(f):
            out = set()
            for _ in range(24):
                if f not in code: break
                mn, mode, arg, n = code[f]
                if mn in ('JSR', 'JMP') and mode == 'abs': out.add(arg)
                if mn == 'JSR' and mode == 'abs' and symbols.is_inline_jsr(R, m, arg):
                    # a jump table into a banked area: its words are kept as data
                    for i in range(16):
                        a = R.rom[f + 3 + 2 * i] | R.rom[f + 4 + 2 * i] << 8
                        if not 0x8000 <= a < 0xC000: break
                        out.add(a)
                    break
                if mn in ('RTS', 'RTI', 'JMP'): break
                f += n
            return out
        for site in mine:
            if symbols.state_table_kind(R.rom, site, zp) != 'minor': continue
            d = cpu_of(site - 4)
            ms = {k for k, f, a in majors if a == d or d in calls(f)}
            if len(ms) != 1: continue
            M = ms.pop()
            for k, (w, f, a) in enumerate(jtables[site]):
                if f in code and auto(f): labels[f] = 'State%X%X' % (M, k)
        # a minor table shared by several majors (the same handler in several
        # entries of the major table): State<majors>_<minor>
        for site in mine:
            if symbols.state_table_kind(R.rom, site, zp) != 'minor': continue
            d = cpu_of(site - 4)
            ms = sorted({k for k, f, a in majors if a == d or d in calls(f)})
            if len(ms) < 2: continue
            for k, (w, f, a) in enumerate(jtables[site]):
                if f in code and auto(f):
                    labels[f] = 'State%s_%X' % (''.join('%X' % M for M in ms), k)
        if m['name'] == 'engine10':
            for site in mine:
                if symbols.state_table_kind(R.rom, site, zp) != 'minor': continue
                pre = symbols.subgame_for(R.rom, site - 4)
                if pre is None: continue
                for k, (w, f, a) in enumerate(jtables[site]):
                    if f in code and auto(f): labels[f] = '%sState%X' % (pre, k)
    # tables indexed by the D-pad bits (Up $08, Down $04, Left $02, Right $01)
    # or by the stage's nametable layout ($4A & 3)
    if symbols.kernel_module(m):
        auto2 = lambda f: f in labels and (labels[f].startswith('L') or labels[f].startswith('B')) and \
            all(c in '0123456789ABCDEF_' for c in labels[f][1:])
        for site in mine:
            pre = R.rom[site - 4:site]
            kind = None
            zd = symbols.zp_shift(m)       # Smash Ball and Sky Mission: kernel zero page 5 bytes higher
            if pre[0] == 0xA5 and pre[2:] == bytes([0x29, 0x0F]) and 0 <= pre[1] - 0x34 - zd < 4:
                kind = ('Pressed', 'Pad2Pressed', 'Held', 'Pad2Held')[pre[1] - 0x34 - zd]
            elif pre == bytes([0xA5, 0x4A + zd, 0x29, 0x03]):
                kind = 'layout'
            elif R.rom[site - 5:site] == bytes([0xBD, 0x00, 0x08, 0x29, 0x0F]):
                kind = 'type'
            elif R.rom[site - 3:site] == bytes([0xBD, symbols.evt_slots(m), 0x08]):   # second property
                kind = 'action'
            if kind is None: continue
            idx = collections.defaultdict(list)
            for k, (w, f, a) in enumerate(jtables[site]): idx[f].append(k)
            for f, ks in idx.items():
                if not (f in code and auto2(f)): continue
                if kind in ('layout', 'type', 'action'):
                    labels[f] = {'layout': 'DrawNametablesLayout', 'type': 'ObjType',
                                 'action': 'ObjAction'}[kind] + '_'.join('%X' % k for k in ks)
                    continue
                common = ks[0]
                for k in ks: common &= k
                dirs = ''.join(n for b, n in ((8, 'Up'), (4, 'Down'), (2, 'Left'), (1, 'Right')) if common & b)
                if len(ks) == 1: labels[f] = kind + (dirs or 'None')
                else: labels[f] = kind + (dirs + 'Any' if dirs else 'Other')
    named = set()
    for f, nm in symbols.module_labels(m):
        labels[f] = nm; named.add(f)
    # ---- references (see Xref): pointers in data, immediate pairs, operands that
    # point inside an instruction or a word, or into a switchable bank seen from another
    X = Xref(R, m, banks, origins, code, owner, jtables, labels)
    X.find()
    for w, (size, kind, v, bb, how) in list(X.items.items()):
        if size == 2 and (w + 1) in labels and (w + 1) not in code and SYMBOLIC:
            if (w + 1) in named: del X.items[w]
            else: del labels[w + 1]
    old_labels = set(labels)
    cpu_of = lambda f: origins[f // BANK] + f % BANK
    def labelable(f):
        return owner[f // BANK] is m and not X.inside_ins(f) and (f - 1) not in jt_words and \
            not ((f - 1) in X.items and X.items[f - 1][0] == 2)
    def new_label(f):
        if f not in labels:
            c = cpu_of(f)
            labels[f] = (symbols.name_for(m, f, c) if f in code else None) or lab_for(f, c)
        return f
    def anchor(f, indexed=False):
        """(label offset, delta) that names file offset f"""
        if f in labels: return f, 0
        if labelable(f): return new_label(f), 0
        if indexed and X.inside_ins(f):
            # LDA table-1,Y: a table that starts right after the instruction
            for g in range(f + 1, f + 4):
                if g not in code and not X.inside_ins(g) and labelable(g): return new_label(g), f - g
        for k in (1, 2):
            if (f - k) in code and code[f - k][3] > k or (f - k) in X.items and X.items[f - k][0] > k or \
               ((f - k) in jt_words and k == 1):
                return new_label(f - k), k
        return None
    op_ref = {}         # code offset -> anchor of its absolute operand
    imm_ref = {}        # code offset -> ('<' or '>', anchor)
    item_ref = {}       # item offset -> anchor
    fields = []         # (file offset, size, address, symbolic, kind, how) of every address field
    hdr_ref = {}        # code or item offset -> (name, address): a table at the same place in several banks
    hdr_imm = {}        # code offset -> '<' or '>' for the immediate pairs among them
    for b in banks:
        for i in range(BANK):
            off = b * BANK + i
            if off not in code: continue
            mn, mode, arg, n = code[off]
            if mode not in ('abs', 'abx', 'aby', 'ind') or arg < 0x8000 or arg in regs: continue
            if mn in ROM_WRITES: continue       # a write to a port (the MMC3-style registers), not a reference
            f, how = X.resolve(b, arg, off)
            if f is None and X.dead_load(off): continue     # a read whose value nothing uses: no reference either
            a = None
            hn = X.header_ref(off, arg) if SYMBOLIC else None
            if hn:
                hdr_ref[off] = (hn, arg)
                fields.append((off + 1, 2, arg, True, 'operand', 'header'))
                continue
            if f is not None and owner[f // BANK] is m:
                tb = [f - d for d in (0x100, 0x101) if f - d in X.tables and (f - d) // BANK == f // BANK and
                      all((f - d + 2 * k) in X.items for k in range(0x81))]
                if how == 'runtime' and mode in ('abx', 'aby') and tb:
                    # entries 128 and up of a word table read at table+$100,Y (data/banks), where the
                    # table has that many
                    a = anchor(tb[0]); a = a and (a[0], a[1] + f - tb[0])
                elif f in labels and (how not in ('window', 'mapped') or SYMBOLIC): a = (f, 0)
                elif SYMBOLIC: a = anchor(f, mode in ('abx', 'aby'))
            if a: op_ref[off] = a
            fields.append((off + 1, 2, arg, a is not None, 'operand', how))
    loads = collections.defaultdict(set)
    for lo, hi, v, bb, shared in X.pairs_imm:
        loads[lo].add(v); loads[hi].add(v >> 8)
    for lo, hi, v, bb, shared in X.pairs_imm:
        if X.not_address(lo): continue
        f, how = X.resolve(bb, v, lo)
        a = None
        hn = X.header_ref(lo, v) if SYMBOLIC and not shared and len(loads[lo]) == 1 and len(loads[hi]) == 1 else None
        if hn:
            hdr_ref[lo] = hdr_ref[hi] = (hn, v); hdr_imm[lo] = '<'; hdr_imm[hi] = '>'
            fields.append((lo + 1, 1, v, True, 'immediate pair', 'header'))
            continue
        if f is not None and owner[f // BANK] is m and SYMBOLIC and not shared and len(loads[lo]) == 1 \
           and len(loads[hi]) == 1:
            a = anchor(f)
            if a: imm_ref[lo] = ('<', a); imm_ref[hi] = ('>', a)
        fields.append((lo + 1, 1, v, a is not None, 'immediate pair', how if not shared else 'shared'))
    for lo, hi, v, bb in X.unconfirmed:
        f, how = X.resolve(bb, v)
        if v >= 0x8000 and f is not None and owner[f // BANK] is m and X.plausible(f):
            fields.append((lo + 1, 1, v, False, 'immediate pair', 'unconfirmed'))
    for w, (size, kind, v, bb, how) in sorted(X.items.items()):
        f, rhow = (X.item_file[w], 'mapped') if w in X.item_file else X.resolve(bb, v, w)
        a = None
        hn = X.header_ref(w, v) if SYMBOLIC and size == 2 else None
        if hn:
            hdr_ref[w] = (hn, v)
            fields.append((w, size, v, True, how, 'header'))
            continue
        if f is not None and owner[f // BANK] is m and SYMBOLIC:
            a = anchor(f)
            if a: item_ref[w] = a
        fields.append((w, size, v, a is not None, how, rhow))
    # make names unique (labels of the older passes keep their names)
    used = collections.Counter()
    for f in sorted(labels, key=lambda f: (f not in old_labels, f)):
        nm = labels[f]; used[nm] += 1
        if used[nm] > 1: labels[f] = '%s_%d' % (nm, used[nm])
    def expr(a, paren=False):
        f, d = a
        if not d: return labels[f]
        e = labels[f] + ('+%d' % d if d > 0 else '-%d' % -d)
        return '(%s)' % e if paren else e
    # tables that several banks keep at the same address (data/banks): one equate per name,
    # at the lowest address the references use, and an assertion in every bank seen mapped
    # there that the table still starts at that address
    hdr_base = {}
    for site, (hn, t) in hdr_ref.items(): hdr_base[hn] = min(hdr_base.get(hn, t), t)
    hdr_banks = collections.defaultdict(set)
    for site, (hn, t) in hdr_ref.items(): hdr_banks[hn].update(X.run_banks(site, t))
    asserts = {}        # file offset -> equate name
    for hn, t in hdr_base.items():
        for bk in hdr_banks[hn]: asserts[bk * BANK + t - origins[bk]] = hn
    assert_banks = {f // BANK for f in asserts}
    def hexpr(site, paren=False):
        hn, t = hdr_ref[site]
        d = t - hdr_base[hn]
        e = hn + ('+$%X' % d if d else '')
        return '(%s)' % e if paren and d else e
    by_cpu_fixed = {}
    def operand_label(b, org, t):
        f = file_of(m, origins, b * BANK, org, t)
        if f is not None and f in labels: return labels[f]
        return None
    regions = region_notes()
    files = []
    for b in banks:
        org = origins[b]
        fn = 'bank_%03X.s' % b
        files.append(fn)
        lines = []
        lines.append('; %s -- bank $%03X, file $%06X-$%06X, CPU $%04X-$%04X' % (m['title'], b, b * BANK, b * BANK + BANK - 1, org, org + BANK - 1))
        stats = bank_stats(R, b, code)
        lines.append('; %s' % stats)
        lines.append('.segment "BANK_%03X"' % b)
        lines.append('')
        if b in assert_banks:
            lines.append('Bank%03X = *                  ; bank start, for the .assert lines below' % b)
        sh = shift if shift and shift['bank'] == b else None
        stops = {sh['ins'], sh['cut']} if sh else set()
        i = 0
        while i < BANK:
            off = b * BANK + i
            cpu = org + i
            if sh and i == sh['cut']:
                lines.append('; shifttest: %d bytes of padding removed here' % sh['n'])
                i += sh['n']
                continue
            if sh and i == sh['ins']:
                lines.append('    .res %d, $EA                 ; shifttest: inserted bytes' % sh['n'])
            if off in labels:
                lines.append('%s:' % labels[off])
            note = symbols.comment(m, off)
            if note: lines.append('; ' + note)
            if off in regions:
                end, kind, rnote = regions[off]
                lines.append('; data region $%06X-$%06X (%s)%s' % (off, end - 1, kind, ': ' + rnote if rnote else ''))
            if off in lib_entries:
                lines.append('; library code that never runs (static decode, see tools/libcode.py)')
            if off in asserts:
                hn = asserts.pop(off)
                lines.append('    .assert * - Bank%03X = %s - $%04X, error, "%s must stay at $%04X: code reads it there in every bank mapped at $%04X (data/banks)"'
                             % (b, hn, org, hn, hdr_base[hn], org))
            if off in code:
                mn, mode, arg, n = code[off]
                if i + n > BANK:      # would cross the bank end
                    lines.append('    .byte %s' % hexb(R.rom[off])); i += 1; continue
                def lab(a, w, b=b, org=org):
                    if w == 2:
                        if a in regs: return regs[a]
                        if a >= 0x8000:
                            if mode == 'rel': return operand_label(b, org, a)
                            if off in hdr_ref: return hexpr(off)
                            if a in wregs and mn in ROM_WRITES: return wregs[a]
                            return expr(op_ref[off]) if off in op_ref else None
                    if a < 0x2000 and mode not in ('imm',):
                        return symbols.ram_name(m, a)
                    return None
                if off in imm_ref:
                    txt = '%s #%s%s' % (mn, imm_ref[off][0], expr(imm_ref[off][1], True))
                elif off in hdr_imm:
                    txt = '%s #%s%s' % (mn, hdr_imm[off], hexpr(off, True))
                else:
                    txt = m6502.fmt(mn, mode, arg, cpu, lab)
                lines.append('    %-28s; %04X' % (txt.lower() if False else txt, cpu))
                i += n
                continue
            if off in jt_words and i + 2 <= BANK:
                f = jt_words[off]; a = R.rom[off] | R.rom[off + 1] << 8
                nm = labels.get(f)
                ok = nm and origins[f // BANK] + f % BANK == a
                lines.append('    .word %-22s; %04X' % (nm if ok else '$%04X' % a, cpu))
                fields.append((off, 2, a, bool(ok), 'jump table', 'same'))
                i += 2
                continue
            if SYMBOLIC and off in X.items and i + X.items[off][0] <= BANK:
                size, kind, v, bb, how = X.items[off]
                if size == 2:
                    t = expr(item_ref[off]) if off in item_ref else hexpr(off) if off in hdr_ref else '$%04X' % v
                    lines.append('    .addr %-22s; %04X' % (t, cpu))
                else:
                    t = ('<' if kind == 'lo' else '>') + (expr(item_ref[off], True) if off in item_ref else '$%04X' % v)
                    lines.append('    .byte %-22s; %04X' % (t, cpu))
                i += size
                continue
            # data run up to next code / label / jump-table word
            j = i + 1
            while j < BANK and (b * BANK + j) not in code and (b * BANK + j) not in labels and (b * BANK + j) not in jt_words \
                    and (b * BANK + j) not in regions and j not in stops and not (SYMBOLIC and (b * BANK + j) in X.items) \
                    and (b * BANK + j) not in asserts:
                j += 1
            run = j - i
            if run >= INCBIN_MIN:
                lines.append('    .incbin "baserom.bin", $%06X, $%04X   ; %s' % (off, run, data_kind(R, off, run)))
            else:
                for k in range(i, j, 16):
                    chunk = R.rom[b * BANK + k: b * BANK + min(j, k + 16)]
                    lines.append('    .byte ' + ','.join(hexb(x) for x in chunk))
            i = j
        if write_banks is None or b in write_banks:
            open(os.path.join(out_dir, fn), 'w').write('\n'.join(lines) + '\n')
    for f, hn in asserts.items():
        print('%s: no .assert for %s at $%06X (inside an instruction or a word)' % (m['name'], hn, f), file=sys.stderr)
    main = ['; %s' % m['title'],
            '; module %s: file $%06X-$%06X' % (m['name'], m['start'], m['start'] + m['size'] - 1),
            '; games: %s' % (', '.join('%d %s' % (g, vg.name(g)) for g in m['games']) or '(boot menu)'),
            '; generated by tools/disasm.py; see docs/ for notes', '',
            '.include "vt09.inc"']
    if symbols.kernel_module(m):
        if symbols.zp_shift(m): main.append('ZP_SHIFT = %d' % symbols.zp_shift(m))
        main.append('.include "jtkernel.inc"')
    cover, rdefs = symbols.ram_file(m)
    if hdr_base:
        main.append('')
        main.append('; tables that every bank mapped there keeps at the same address (data/banks/%s.txt);' % m['name'])
        main.append('; each of those banks asserts that its table starts there')
        for hn, t in sorted(hdr_base.items(), key=lambda x: x[1]):
            main.append('%-28s; banks %s' % ('%s = $%04X' % (hn, t), ' '.join('%03X' % x for x in sorted(hdr_banks[hn]))))
        main.append('')
    if rdefs:
        inc = ['; RAM names of %s, from data/ram/%s.txt' % (m['title'], m['name']), '']
        for a, z, nm, note in sorted(rdefs):
            size = '' if z == a else ' (%d bytes, to $%04X)' % (z - a + 1, z)
            c = (note or '') + size
            inc.append('%-28s; %s' % ('%s = $%04X' % (nm, a) if a >= 0x100 else '%s = $%02X' % (nm, a), c.strip())
                       if c.strip() else '%s = $%04X' % (nm, a) if a >= 0x100 else '%s = $%02X' % (nm, a))
        open(os.path.join(out_dir, 'ram.inc'), 'w').write('\n'.join(inc) + '\n')
        main.append('.include "ram.inc"')
    main.append('')
    for fn in files:
        main.append('.include "%s"' % fn)
    open(os.path.join(out_dir, 'main.s'), 'w').write('\n'.join(main) + '\n')
    return dict(labels=labels, fields=fields, xref=X)

_bank_notes = None
def bank_notes():
    """{module: [(bank, cpu, [target banks], name, note)]} from data/banks/*.txt (see
    data/banks/README.md): the banks seen mapped at run time where a reference is used"""
    global _bank_notes
    if _bank_notes is None:
        _bank_notes = {}
        d = os.path.join(ROOT, 'data', 'banks')
        for fn in sorted(os.listdir(d)) if os.path.isdir(d) else ():
            if not fn.endswith('.txt'): continue
            out = _bank_notes.setdefault(fn[:-4], [])
            for line in open(os.path.join(d, fn)):
                body, _, note = line.partition(';')
                w = body.split()
                if len(w) < 3: continue
                out.append((int(w[0], 16), int(w[1], 16), [] if w[2] == '-' else [int(x, 16) for x in w[2].split(',')],
                            w[3] if len(w) > 3 else '-' if w[2] == '-' else None, note.strip()))
    return _bank_notes

_region_notes = None
def region_notes():
    """{start: (end, kind, note)} from data/regions/*.txt (see data/regions/README.md)"""
    global _region_notes
    if _region_notes is None: _region_notes = _read_region_notes()
    return _region_notes

_in_region = None
def in_region(f):
    """True if file offset f lies in a range of data/regions"""
    global _in_region
    if _in_region is None:
        _in_region = bytearray(vg.SIZE)
        for st, (end, k, n) in region_notes().items():
            _in_region[st:end] = b'\x01' * (end - st)
    return bool(_in_region[f])

def _read_region_notes():
    out = {}
    d = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'data', 'regions')
    if not os.path.isdir(d): return out
    for f in sorted(os.listdir(d)):
        if not f.endswith('.txt'): continue
        for line in open(os.path.join(d, f)):
            body, _, note = line.partition(';')
            w = body.split()
            if len(w) < 3 or w[0].startswith('#'): continue
            if w[2] == 'gap': continue      # tools/tablegaps.py: too many to print, all alike
            out[int(w[0], 16)] = (int(w[1], 16), w[2], note.strip())
    return out

def data_kind(R, off, n):
    f = R.flags[off:off + n]
    chr_ = sum(1 for x in f if x & 8); rd = sum(1 for x in f if x & 4)
    if not any(f): return 'never accessed in recorded play'
    parts = []
    if chr_: parts.append('%d%% drawn as graphics' % (100 * chr_ // n))
    if rd: parts.append('%d%% read by CPU' % (100 * rd // n))
    return ', '.join(parts)

def bank_stats(R, b, code):
    off = b * BANK
    c = sum(code[o][3] for o in range(off, off + BANK) if o in code)
    f = R.flags[off:off + BANK]
    g = sum(1 for x in f if x & 8)
    d = sum(1 for x in f if x & 4 and not x & 3)
    return 'code %d bytes, CPU data %d, graphics %d, untouched %d' % (c, d, g, sum(1 for x in f if not x))

def write_cfg(origins, path):
    L = ['# ld65 configuration: every 8 KiB bank of the 4 MiB ROM at its file offset', 'MEMORY {']
    for b in range(NBANKS):
        L.append('    M%03X: start = $%04X, size = $2000, file = %%O, fill = yes, fillval = $FF;' % (b, origins[b]))
    L.append('}'); L.append('SEGMENTS {')
    for b in range(NBANKS):
        L.append('    BANK_%03X: load = M%03X, type = ro;' % (b, b))
    L.append('}')
    open(path, 'w').write('\n'.join(L) + '\n')

def prepare(cdl=None):
    """everything emit_module needs: ROM, code/data log, modules, bank origins, decoded
    code, jump tables and the library routines of tools/libcode.py"""
    cdl = cdl or os.path.join(ROOT, 'data', 'vgpocket.cdl.gz')
    if not vg.check(): sys.exit('baserom.bin does not match (sha1 %s expected)' % vg.SHA1)
    R = Rom(cdl)
    mods, owner = module_table()
    origins = [bank_origin(R, b, owner) for b in range(NBANKS)]
    code, inline, jtables = analyse(R, mods, owner, origins)
    # library routines that no game calls, found by tools/libcode.py (computed
    # with the default code/data log only)
    lib_entries = set()
    if os.path.abspath(cdl) == os.path.abspath(os.path.join(ROOT, 'data', 'vgpocket.cdl.gz')):
        import progress
        progress.rom_measure(want_map=True)
        for e, ins, _ in progress.last_libcode:
            if any(f in code for f in ins): continue
            code.update(ins)
            lib_entries.add(min(ins))
    symbols.init(R, code)
    symbols.find_kernel_modules(mods)
    regs = symbols.register_names(os.path.join(ROOT, 'include', 'vt09.inc'))
    return dict(R=R, mods=mods, owner=owner, origins=origins, code=code, jtables=jtables,
                lib_entries=lib_entries, regs=regs)

def module_banks(ctx, m):
    return [b for b in range(NBANKS) if ctx['owner'][b] is m]

def emit(ctx, m, out_dir, shift=None, write_banks=None):
    """write src/<module>/ for module m; shift (tools/shifttest.py) inserts filler bytes in one bank;
    write_banks: write only these bank files (and main.s)"""
    return emit_module(ctx['R'], m, module_banks(ctx, m), ctx['origins'], ctx['code'], ctx['owner'], out_dir,
                       ctx['regs'], ctx['jtables'], ctx['lib_entries'], shift=shift, write_banks=write_banks)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--cdl', default=os.path.join(ROOT, 'data', 'vgpocket.cdl.gz'))
    ap.add_argument('--out', default=os.path.join(ROOT, 'src'))
    a = ap.parse_args()
    ctx = prepare(a.cdl)
    summary = []
    for m in ctx['mods']:
        emit(ctx, m, os.path.join(a.out, m['name']))
        summary.append((m['name'], module_banks(ctx, m)))
    write_cfg(ctx['origins'], os.path.join(ROOT, 'vgpocket.cfg'))
    open(os.path.join(a.out, 'modules.txt'), 'w').write(
        '\n'.join('%s %s' % (n, ' '.join('%03X' % b for b in bs)) for n, bs in summary) + '\n')
    code = ctx['code']
    tot = sum(v[3] for v in code.values())
    print('modules: %d  instructions: %d  code bytes: %d (%.1f%% of ROM)' % (len(ctx['mods']), len(code), tot, 100.0 * tot / vg.SIZE))

if __name__ == '__main__':
    main()
