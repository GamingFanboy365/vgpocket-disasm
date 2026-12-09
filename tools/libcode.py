#!/usr/bin/env python3
"""Find library code that never runs: routines that a game links in but never calls.

The JungleTac kernel's library (map scrolling, score and digit helpers, stack
helpers, sound-driver pieces) is linked into many games, and each game calls
only part of it.  No recording runs the rest and nothing references it, so the
disassembler (tools/disasm.py) cannot reach it, and when the same routine runs
in no game copies.py has no identified original to match.  This tool decodes
such routines statically and accepts one only on strong evidence; it prefers to
leave plausible code unknown.

A routine is accepted when all of these hold:

  * Entry.  It starts at the first byte after a routine end in identified code
    (an RTS, RTI, JMP abs or JMP ind as the last instruction of decoded code,
    of code copied from decoded code (copies.py), of a code range in
    data/regions, or of a routine accepted earlier), or at a byte that such an
    instruction of the same module calls or jumps to (JSR/JMP abs, resolved to
    one bank) or that a jump table lists, or at the same place in a byte-for-
    byte copy of a routine accepted elsewhere.  A byte the CPU only touched as
    the discarded read after an executed RTS or other one-byte instruction (see
    disasm.dummy_read) counts as never identified.
  * Decode.  Following the fall-through and both sides of every branch, every
    path ends in RTS or JMP, or joins identified code at an instruction start,
    without meeting: an undocumented opcode, BRK, RTI or an opcode that decoded
    code in this ROM uses fewer than RARE (5) times (all (zp,X) forms, CLV,
    SED, BVC, ...), a byte already identified as something other than an
    instruction start (a branch, JSR or JMP into the middle of an instruction,
    or into data), the end of the 8 KB bank, a JSR to the inline jump-table
    routine (JumpTableA), a run of three identical one-byte instructions or of
    six identical bytes (fill; LSR A, ASL A, ROL A, ROR A, INX, INY, DEX, DEY
    and PLA repeats are real code and allowed), or an absolute operand outside
    the addresses decoded code here uses: RAM $0000-$0FFF, work RAM
    $6000-$7FFF, the registers named in include/vt09.inc, ROM $8000-$FFFF
    (JSR/JMP: ROM, or RAM $0000-$07FF; JMP ind: a pointer in RAM $0000-$07FF).
  * Size.  At least MIN_INS (4) instructions.
  * Shared.  Every byte lies in a piece of 32 or more never-identified bytes
    (unknown after copies.py) that occurs byte for byte in at least two other
    modules (in any area there, identified or not): library material, not one
    game's data.

The tests are run again after each pass, since an accepted routine is a new
routine end and a new caller, until nothing new is found.

python3 tools/libcode.py --check runs the same decoder where the answer is
known.  When this was written: from the 7101 routine starts in decoded code it
accepted 90% (the rest mostly too short or calling JumpTableA); from every
byte of the 116 KB of data in data/regions it accepted 1 decode and from every
byte of the 399 KB the CPU read as data 252 (0.06%, several of them code that
is also read, e.g. copied to RAM), and none of these once the shared test is
added.

usage: libcode.py [MODULE ...]   list accepted routines: FILE_START FILE_END BANK CPU
                                 LENGTH MODULE, and the modules holding the same bytes
       libcode.py --check        measure the decoder on identified code and data
"""
import os, sys, re
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import m6502

BANK = 0x2000
W = 32              # length of the shared piece
MIN_MODS = 3        # the module itself and two others
MIN_INS = 4
RARE = 5
ENDS = ('RTS', 'RTI', 'JMP')
BRANCH = {'BPL', 'BMI', 'BVC', 'BVS', 'BCC', 'BCS', 'BNE', 'BEQ'}
REPEAT_OK = {0x4A, 0x0A, 0x2A, 0x6A, 0xE8, 0xC8, 0xCA, 0x88, 0x68}

_regs = None
def registers():
    global _regs
    if _regs is None:
        _regs = set()
        for line in open(os.path.join(ROOT, 'include', 'vt09.inc')):
            m = re.match(r'\s*[A-Za-z_][A-Za-z0-9_]*\s*=\s*\$([0-9A-Fa-f]{4})', line)
            if m: _regs.add(int(m.group(1), 16))
    return _regs

def plausible_operand(mn, mode, arg):
    if mn in ('JSR', 'JMP') and mode == 'abs': return arg >= 0x8000 or arg < 0x0800
    if mode == 'ind': return arg < 0x0800
    if mode not in ('abs', 'abx', 'aby'): return True
    return arg < 0x1000 or 0x6000 <= arg < 0x8000 or arg >= 0x8000 or arg in registers()

def shared_cover(rom, known, mods, owner):
    """bytearray: 1 where the byte lies in a W-byte window of unknown bytes that
    occurs in at least MIN_MODS modules"""
    import numpy as np
    n = len(rom)
    a = np.frombuffer(bytes(rom), np.uint8)
    h = np.zeros(n - W + 1, np.uint64)
    P = np.uint64(0x100000001B3)
    with np.errstate(over='ignore'):
        for k in range(W):
            h = h * P + a[k:n - W + 1 + k].astype(np.uint64)
    kn = np.frombuffer(bytes(known), np.uint8).astype(np.int32)
    ck = np.concatenate(([0], np.cumsum(kn)))
    cand = np.nonzero(ck[W:] - ck[:-W] == 0)[0]          # windows of unknown bytes only
    if len(cand) == 0: return bytearray(n)
    mid_of_bank = np.array([mods.index(owner[b]) for b in range(n // BANK)], np.int64)
    hs = np.unique(h[cand])
    pos = np.nonzero(np.isin(h, hs))[0]
    pairs = np.unique(np.stack([h[pos], mid_of_bank[pos // BANK].astype(np.uint64)]), axis=1)
    keys, cnt = np.unique(pairs[0], return_counts=True)
    good = keys[cnt >= MIN_MODS]
    ok = cand[np.isin(h[cand], good)]
    # a window must not cross a bank boundary into another module's bank
    ok = ok[(ok // BANK) == ((ok + W - 1) // BANK)]
    d = np.zeros(n + 1, np.int32)
    np.add.at(d, ok, 1); np.add.at(d, ok + W, -1)
    return bytearray((np.cumsum(d)[:n] > 0).astype(np.uint8).tobytes())

class Decoder:
    """decode routines in one ROM; known: identified bytes; codemap: file offset ->
    (mn, mode, arg, size) of identified instructions"""
    def __init__(self, rom, known, codemap, mods, owner, origins, inline_targets, rare):
        self.rom, self.known, self.codemap, self.rare = rom, known, codemap, rare
        self.mods, self.owner, self.origins = mods, owner, origins
        self.inline = inline_targets          # {module name: set of CPU addresses of JumpTableA}
        self.inside = set()                   # file offsets inside (not at the start of) identified instructions
        for f, d in codemap.items():
            for k in range(1, d[3]): self.inside.add(f + k)

    def add(self, ins):
        for f, d in ins.items():
            self.codemap[f] = d
            for k in range(1, d[3]): self.inside.add(f + k)

    def resolve(self, f0, t):
        """file offset of CPU address t referenced from file offset f0, or None if
        it cannot be pinned to one bank"""
        b = f0 // BANK
        m = self.owner[b]
        if t >= 0xC000: return m['fixed'] + t - 0xC000
        org = self.origins[b]
        if b * BANK not in (m['fixed'], m['fixed'] + BANK) and org <= t < org + BANK:
            return b * BANK + t - org
        if t < 0x8000: return None
        cands = [c for c in range(m['start'] // BANK, (m['start'] + m['size']) // BANK)
                 if c * BANK not in (m['fixed'], m['fixed'] + BANK) and self.origins[c] <= t < self.origins[c] + BANK]
        if len(cands) == 1: return cands[0] * BANK + t - self.origins[cands[0]]
        return None

    def decode(self, entry, free=None):
        """(instructions, None) or (None, reason).  free(f): may byte f be decoded"""
        free = free or (lambda f: not self.known[f])
        rom, cm = self.rom, self.codemap
        b = entry // BANK
        lo, hi = b * BANK, b * BANK + BANK
        org = self.origins[b]
        m = self.owner[b]
        ins = {}
        work = [entry]
        while work:
            f = work.pop()
            if f in ins or f in cm: continue
            if f in self.inside: return None, 'into an instruction'
            if not free(f): return None, 'into data'
            op = rom[f]
            if op not in m6502.OPS: return None, 'undocumented opcode'
            if op == 0: return None, 'BRK'
            if op in self.rare: return None, 'opcode real code avoids'
            mn, mode = m6502.OPS[op]
            n = m6502.SIZE[mode]
            if f + n > hi: return None, 'bank end'
            for k in range(1, n):
                if f + k in ins or f + k in cm or f + k in self.inside or not free(f + k):
                    return None, 'overlap'
            arg = None if n == 1 else (rom[f + 1] if n == 2 else rom[f + 1] | rom[f + 2] << 8)
            if not plausible_operand(mn, mode, arg): return None, 'operand'
            ins[f] = (mn, mode, arg, n)
            cpu = org + f - lo
            if mn in BRANCH:
                t = (cpu + 2 + (arg - 256 if arg >= 128 else arg)) & 0xFFFF
                if not org <= t < org + BANK: return None, 'branch out of bank'
                work.append(lo + t - org)
            if mn in ('JSR', 'JMP') and mode == 'abs':
                if mn == 'JSR' and arg in self.inline.get(m['name'], ()): return None, 'inline table'
                if arg >= 0x8000:
                    g = self.resolve(f, arg)
                    if g is not None and (g in self.inside or (self.known[g] and g not in cm)):
                        return None, 'call into data'
            if mn not in ENDS: work.append(f + n)
        # no instruction may start inside another one
        for f, d in ins.items():
            for k in range(1, d[3]):
                if f + k in ins: return None, 'into an instruction'
        # fill: three identical one-byte instructions, or six identical bytes
        offs = sorted(ins)
        for i in range(len(offs) - 2):
            f = offs[i]; n = ins[f][3]
            if offs[i + 1] == f + n and offs[i + 2] == f + 2 * n and \
               rom[f:f + n] == rom[f + n:f + 2 * n] == rom[f + 2 * n:f + 3 * n]:
                if n == 1 and rom[f] not in REPEAT_OK: return None, 'fill'
                if n > 1 and len(set(rom[f:f + 3 * n])) == 1: return None, 'fill'
        if len(ins) < MIN_INS: return None, 'too short'
        return ins, None

def rare_opcodes(code):
    """opcodes that decoded code in this ROM uses fewer than RARE times (all
    (zp,X) forms, CLV, SED, BVC and others), and RTI: a library routine called
    with JSR ends in RTS or JMP"""
    import collections
    c = collections.Counter(d[0] + ' ' + d[1] for d in code.values())
    return {op for op, (mn, mode) in m6502.OPS.items() if c[mn + ' ' + mode] < RARE} | {0x40}

def inline_targets(rom, mods):
    import symbols
    out = {}
    for m in mods:
        s = set()
        for a in range(0xC000, 0x10000 - 8):
            f = m['fixed'] + a - 0xC000
            if rom[f:f + 5] == symbols.INLINE_JSR_SIG or (rom[f] == 0x84 and rom[f + 2:f + 7] == symbols.INLINE_JSR_SIG):
                s.add(a)
        out[m['name']] = s
    return out

def copied_code(code, copies):
    """instructions of the code that copies.py found copied elsewhere, at the copy"""
    out = {}
    for a, b, kind, src in copies:
        if kind != 'code': continue
        for k in range(src, src + b - a):
            d = code.get(k)
            if d and k + d[3] <= src + b - a: out[a + k - src] = d
    return out

def region_code(rom, regions):
    """instructions of the code ranges in data/regions (KIND code), decoded linearly"""
    out = {}
    for a, b, kind in regions:
        if kind != 'code': continue
        f = a
        while f < b and rom[f] in m6502.OPS:
            mn, mode = m6502.OPS[rom[f]]
            n = m6502.SIZE[mode]
            if f + n > b: break
            out[f] = (mn, mode, None if n == 1 else (rom[f + 1] if n == 2 else rom[f + 1] | rom[f + 2] << 8), n)
            f += n
    return out

def lib_routines(rom, known, code, jtables, copies, mods, owner, origins, regions=(), flags=None):
    """[(entry, {file offset: instruction}, why)] of accepted routines; known is the
    map of identified bytes after copies (not changed), regions as read by
    progress.read_regions(), flags the code/data log"""
    if flags is not None:
        # a byte the CPU only read as the discarded read after an executed
        # one-byte instruction or taken branch (see disasm.dummy_read) may start a routine
        known = bytearray(known)
        held = {k for a, b, _ in regions for k in range(a, b)} | {k for a, b, _, _ in copies for k in range(a, b)}
        for f in range(2, len(rom)):
            if flags[f] == 4 and f not in held and (
                    flags[f - 1] & 1 and rom[f - 1] in m6502.OPS and m6502.SIZE[m6502.OPS[rom[f - 1]][1]] == 1 or
                    flags[f - 2] & 1 and rom[f - 2] in m6502.OPS and m6502.OPS[rom[f - 2]][0] in BRANCH):
                known[f] = 0
    cover = shared_cover(rom, known, mods, owner)
    codemap = dict(code)
    codemap.update(copied_code(code, copies))
    for f, d in region_code(rom, regions).items(): codemap.setdefault(f, d)
    D = Decoder(rom, known, codemap, mods, owner, origins, inline_targets(rom, mods), rare_opcodes(code))
    taken = bytearray(len(rom))
    free = lambda f: not known[f] and not taken[f] and cover[f]
    out = []
    jt = [(f, 'jump table') for ents in jtables.values() for _, f, _ in ents]
    new = dict(codemap)
    tried = set()
    # the same bytes as an accepted routine elsewhere: candidate entries at the same place
    index = {}
    for i in range(len(rom) - 8):
        if cover[i] and not known[i]: index.setdefault(bytes(rom[i:i + 8]), []).append(i)
    same = []
    while new or same:
        entries = {}
        for f, why in same: entries.setdefault(f, why)
        same = []
        for f, (mn, mode, arg, n) in new.items():
            if mn in ENDS: entries.setdefault(f + n, 'after routine end')
            if mn in ('JSR', 'JMP') and mode == 'abs' and arg >= 0x8000:
                g = D.resolve(f, arg)
                if g is not None and owner[g // BANK] is owner[f // BANK]: entries.setdefault(g, '%s from $%06X' % (mn, f))
        for f, why in jt: entries.setdefault(f, why)
        jt = []
        new = {}
        for e in sorted(entries):
            if e in tried or e >= len(rom) or not free(e) or e % BANK == 0 and entries[e] == 'after routine end': continue
            tried.add(e)
            ins, _ = D.decode(e, free)
            if ins is None: continue
            D.add(ins)
            for f, d in ins.items():
                for k in range(d[3]): taken[f + k] = 1
            out.append((e, ins, entries[e]))
            new.update(ins)
            lo = min(ins); hi = max(f + d[3] for f, d in ins.items())
            for i in index.get(bytes(rom[lo:lo + 8]), ()):
                if i != lo and rom[i:i + hi - lo] == rom[lo:hi]:
                    same.append((i + e - lo, 'same bytes as $%06X' % e))
    return out

def accepted_bytes(routines):
    return {f + k for _, ins, _ in routines for f, d in ins.items() for k in range(d[3])}

# ------------------------------------------------------------------ checks
def check():
    """run the decoder where the answer is known, with the same rules:
    code:  from every JSR target in decoded code (a routine start), over the decoded
           code, with nothing identified to join (so each routine is decoded whole)
    data:  over bytes known to be data, joining decoded code: the data regions of
           data/regions (traced in the code), and bytes the CPU read as data in a
           recording (these include some code that is read too, e.g. copied to RAM);
           entries at the byte after a routine end in decoded code, and at every
           byte.  'shared' also requires the bytes to lie in 32-byte pieces of such
           data found in 3+ modules, as the real test does."""
    import progress, collections
    known, _ = progress.rom_measure(want_map=True)
    ctx = progress.last_ctx
    rom, code, flags = ctx['rom'], ctx['code'], ctx['flags']
    mods, owner, origins = ctx['mods'], ctx['owner'], ctx['origins']
    n = len(rom)
    inside = {f + k for f, d in code.items() for k in range(1, d[3])}
    inl = inline_targets(rom, mods)
    rare = rare_opcodes(code)
    # code
    D = Decoder(rom, bytearray(n), {}, mods, owner, origins, inl, rare)
    starts = set()
    for f, (mn, mode, arg, _) in code.items():
        if mn == 'JSR' and mode == 'abs' and arg >= 0x8000:
            g = D.resolve(f, arg)
            if g is not None and g in code: starts.add(g)
    res = collections.Counter()
    for s in sorted(starts):
        ins, why = D.decode(s, lambda f: f in code or f in inside)
        res[why or 'accepted'] += 1
    print('code: %d routine starts (JSR targets in decoded code)' % len(starts))
    for k, v in res.most_common(): print('   %6d  %5.1f%%  %s' % (v, 100.0 * v / len(starts), k))
    # data
    regions = bytearray(n)
    for a, b, kind in progress.read_regions():
        if kind != 'code':
            for k in range(a, b): regions[k] = 1
    read = bytearray(1 if flags[i] & 4 and not flags[i] & 3 and i not in code and i not in inside else 0 for i in range(n))
    for name, isdata in (('data regions (data/regions, not code)', regions), ('CPU-read data (CDL)', read)):
        notd = bytearray(0 if x else 1 for x in isdata)
        cover = shared_cover(rom, notd, mods, owner)
        D = Decoder(rom, notd, dict(code), mods, owner, origins, inl, rare)
        print('%s: %d bytes, %d of them in pieces shared by 3+ modules' % (name, n - sum(notd), sum(cover)))
        for ename, ents in (('after a routine end', sorted({f + d[3] for f, d in code.items() if d[0] in ENDS and isdata[f + d[3]]})),
                            ('at every byte', [i for i in range(n) if isdata[i]])):
            res = collections.Counter(); acc = []; sh = []
            for s in ents:
                ins, why = D.decode(s, lambda f: isdata[f])
                res[why or 'accepted'] += 1
                if ins:
                    acc.append(s)
                    if all(cover[f + k] for f, d in ins.items() for k in range(d[3])): sh.append(s)
            print('   entries %s: %d, accepted %d (%.3f%%), accepted and shared %d (%.3f%%)' % (
                ename, len(ents), len(acc), 100.0 * len(acc) / max(1, len(ents)), len(sh), 100.0 * len(sh) / max(1, len(ents))))
            print('      rejected: ' + ', '.join('%s %d' % kv for kv in res.most_common() if kv[0] != 'accepted'))
            if sh: print('      accepted and shared at: ' + ' '.join('%06X' % s for s in sh[:40]))

def main():
    if '--check' in sys.argv: return check()
    import progress
    progress.rom_measure(want_map=True)
    ctx = progress.last_ctx
    rom, mods, owner, origins, code = ctx['rom'], ctx['mods'], ctx['owner'], ctx['origins'], ctx['code']
    lib = {}
    for e, ins, _ in progress.last_libcode: lib.update(ins)
    want = set(a for a in sys.argv[1:] if not a.startswith('-'))
    total = 0
    print('# FILE_START FILE_END BANK CPU LENGTH MODULE (entry); same bytes elsewhere: module $CPU '
          '[code = decoded code there, lib = accepted there too]')
    for e, ins, why in sorted(progress.last_libcode, key=lambda r: r[0]):
        m = owner[e // BANK]
        if want and m['name'] not in want: continue
        lo = min(ins); hi = max(f + d[3] for f, d in ins.items())
        size = sum(d[3] for d in ins.values())
        total += size
        b = e // BANK
        blob = bytes(rom[lo:hi])
        where = []
        i = rom.find(blob)
        while i >= 0:
            if i != lo:
                tag = ' code' if i in code else (' lib' if i in lib else '')
                where.append('%s $%04X%s' % (owner[i // BANK]['name'], origins[i // BANK] + i % BANK, tag))
            i = rom.find(blob, i + 1)
        print('%06X %06X %03X $%04X %4d %s (%s); same bytes: %s' % (
            lo, hi, b, origins[b] + lo % BANK, size, m['name'], why,
            ', '.join(where) if where else 'only in 32-byte pieces'))
    print('total %d bytes' % total, file=sys.stderr)

if __name__ == '__main__':
    main()
