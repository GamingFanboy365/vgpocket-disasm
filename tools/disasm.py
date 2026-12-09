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
import os, sys, gzip, argparse, collections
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
          if any(R.flags[off + k] & 4 and not R.flags[off + k] & 3 and
                 not dummy_read(R, off + k) for k in range(n)): continue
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

# ------------------------------------------------------------------ output
def hexb(x): return '$%02X' % x

def emit_module(R, m, banks, origins, code, owner, out_dir, regs, jtables, lib_entries=()):
    os.makedirs(out_dir, exist_ok=True)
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
    for f, nm in symbols.module_labels(m):
        labels[f] = nm
    # make names unique
    used = collections.Counter()
    for f in sorted(labels):
        nm = labels[f]; used[nm] += 1
        if used[nm] > 1: labels[f] = '%s_%d' % (nm, used[nm])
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
        i = 0
        while i < BANK:
            off = b * BANK + i
            cpu = org + i
            if off in labels:
                lines.append('%s:' % labels[off])
            note = symbols.comment(m, off)
            if note: lines.append('; ' + note)
            if off in regions:
                end, kind, rnote = regions[off]
                lines.append('; data region $%06X-$%06X (%s)%s' % (off, end - 1, kind, ': ' + rnote if rnote else ''))
            if off in lib_entries:
                lines.append('; library code that never runs (static decode, see tools/libcode.py)')
            if off in code:
                mn, mode, arg, n = code[off]
                if i + n > BANK:      # would cross the bank end
                    lines.append('    .byte %s' % hexb(R.rom[off])); i += 1; continue
                def lab(a, w, b=b, org=org):
                    if w == 2:
                        if a in regs: return regs[a]
                        if a >= 0x8000: return operand_label(b, org, a)
                    if a < 0x2000 and mode not in ('imm',):
                        return symbols.ram_name(m, a)
                    return None
                txt = m6502.fmt(mn, mode, arg, cpu, lab)
                lines.append('    %-28s; %04X' % (txt.lower() if False else txt, cpu))
                i += n
                continue
            if off in jt_words and i + 2 <= BANK:
                f = jt_words[off]; a = R.rom[off] | R.rom[off + 1] << 8
                nm = labels.get(f)
                ok = nm and origins[f // BANK] + f % BANK == a
                lines.append('    .word %-22s; %04X' % (nm if ok else '$%04X' % a, cpu))
                i += 2
                continue
            # data run up to next code / label / jump-table word
            j = i + 1
            while j < BANK and (b * BANK + j) not in code and (b * BANK + j) not in labels and (b * BANK + j) not in jt_words \
                    and (b * BANK + j) not in regions:
                j += 1
            run = j - i
            if run >= INCBIN_MIN:
                lines.append('    .incbin "baserom.bin", $%06X, $%04X   ; %s' % (off, run, data_kind(R, off, run)))
            else:
                for k in range(i, j, 16):
                    chunk = R.rom[b * BANK + k: b * BANK + min(j, k + 16)]
                    lines.append('    .byte ' + ','.join(hexb(x) for x in chunk))
            i = j
        open(os.path.join(out_dir, fn), 'w').write('\n'.join(lines) + '\n')
    main = ['; %s' % m['title'],
            '; module %s: file $%06X-$%06X' % (m['name'], m['start'], m['start'] + m['size'] - 1),
            '; games: %s' % (', '.join('%d %s' % (g, vg.name(g)) for g in m['games']) or '(boot menu)'),
            '; generated by tools/disasm.py; see docs/ for notes', '',
            '.include "vt09.inc"']
    if symbols.kernel_module(m):
        if symbols.zp_shift(m): main.append('ZP_SHIFT = %d' % symbols.zp_shift(m))
        main.append('.include "jtkernel.inc"')
    main.append('')
    for fn in files:
        main.append('.include "%s"' % fn)
    open(os.path.join(out_dir, 'main.s'), 'w').write('\n'.join(main) + '\n')
    return labels

def region_notes():
    """{start: (end, kind, note)} from data/regions/*.txt (see data/regions/README.md)"""
    out = {}
    d = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'data', 'regions')
    if not os.path.isdir(d): return out
    for f in sorted(os.listdir(d)):
        if not f.endswith('.txt'): continue
        for line in open(os.path.join(d, f)):
            body, _, note = line.partition(';')
            w = body.split()
            if len(w) < 3 or w[0].startswith('#'): continue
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

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--cdl', default=os.path.join(ROOT, 'data', 'vgpocket.cdl.gz'))
    ap.add_argument('--out', default=os.path.join(ROOT, 'src'))
    a = ap.parse_args()
    if not vg.check(): sys.exit('baserom.bin does not match (sha1 %s expected)' % vg.SHA1)
    R = Rom(a.cdl)
    mods, owner = module_table()
    origins = [bank_origin(R, b, owner) for b in range(NBANKS)]
    code, inline, jtables = analyse(R, mods, owner, origins)
    # library routines that no game calls, found by tools/libcode.py (computed
    # with the default code/data log only)
    lib_entries = set()
    if os.path.abspath(a.cdl) == os.path.abspath(os.path.join(ROOT, 'data', 'vgpocket.cdl.gz')):
        import progress
        progress.rom_measure(want_map=True)
        for e, ins, _ in progress.last_libcode:
            if any(f in code for f in ins): continue
            code.update(ins)
            lib_entries.add(min(ins))
    symbols.init(R, code)
    symbols.find_kernel_modules(mods)
    regs = symbols.register_names(os.path.join(ROOT, 'include', 'vt09.inc'))
    summary = []
    for m in mods:
        banks = [b for b in range(NBANKS) if owner[b] is m]
        emit_module(R, m, banks, origins, code, owner, os.path.join(a.out, m['name']), regs, jtables, lib_entries)
        summary.append((m['name'], banks))
    write_cfg(origins, os.path.join(ROOT, 'vgpocket.cfg'))
    open(os.path.join(a.out, 'modules.txt'), 'w').write(
        '\n'.join('%s %s' % (n, ' '.join('%03X' % b for b in bs)) for n, bs in summary) + '\n')
    tot = sum(v[3] for v in code.values())
    print('modules: %d  instructions: %d  code bytes: %d (%.1f%% of ROM)' % (len(mods), len(code), tot, 100.0 * tot / vg.SIZE))

if __name__ == '__main__':
    main()
