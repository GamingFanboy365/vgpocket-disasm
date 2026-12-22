#!/usr/bin/env python3
"""Measure how far the project has got and update the tracker in README.md.

Three measures, each a percentage:

  rom      ROM bytes whose purpose is known: executed code, code the
           disassembler decodes statically (tools/disasm.py), data the CPU read,
           CHR data the PPU fetched (all from data/vgpocket.cdl.gz), padding
           (runs of 256+ identical bytes), the leftover-file regions
           documented in docs/unused.md, and the data regions listed in
           data/regions/*.txt (found by reading the code that uses them),
           unidentified runs that copy identified code or data (tools/copies.py),
           and library code that never runs: routines linked into a game that
           nothing calls, decoded statically from routine ends and references
           in identified code and shared by 3+ modules (tools/libcode.py).
  symbols  Routine labels in src/ (named labels, and automatic ones that
           are targets of JSR, a jump table, or a JMP from another bank or
           from 512 bytes away or more) that carry a real name instead of an
           automatic one (Lxxxx / Bxxx_xxxx).  Branch targets and the targets
           of nearby JMPs (long branches inside a routine) are listed but not
           counted.
  wiki     Games (50 plus the hidden one) that have a wiki article.

Overall = 0.50 * rom + 0.25 * symbols + 0.25 * wiki.

usage: progress.py [--write]   (--write rewrites the block in README.md)
"""
import gzip, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import vgpocket

# Bytes that the recording flags or the graphics-bank rule would count as graphics but that
# are not identified: Sea Destroyer's noise-like tiles $2A-$3F of the sprite bank at $3A1800
# (docs/unused.md). The PPU fetches the last 64 of them only as the pattern of empty sprite
# slots, and the 192 before $3A1E00 share a 256-byte window with real tiles.
NOT_IDENTIFIED = [(0x3A1D40, 0x3A2000)]

# Leftover development files found in padding (see docs/unused.md).
LEFTOVERS = [
    (0x010A00, 0x010B00), (0x010C00, 0x011000), (0x014C00, 0x015000),
    (0x1D4000, 0x1D6000), (0x272A00, 0x272D00), (0x301F00, 0x302000),
    (0x304000, 0x305800), (0x322800, 0x324000),
    (0x0E0400, 0x0E0800), (0x0E1600, 0x0E1800), (0x0E2C00, 0x0E2FC0),
    (0x300400, 0x3007C0), (0x300E00, 0x301000), (0x384200, 0x384800),
]

last_copies = []
last_libcode = []
last_ctx = None
last_dummy = {}
SKIP_REGION_FILES = set()   # tools/tablegaps.py leaves out its own output while it recomputes it

def read_regions():
    """data/regions/*.txt: lines 'START END KIND ; note' (file offsets, hex, END exclusive)"""
    out = []
    d = os.path.join(ROOT, 'data', 'regions')
    if not os.path.isdir(d): return out
    for line in (l for f in sorted(os.listdir(d)) if f.endswith('.txt') and f not in SKIP_REGION_FILES
                 for l in open(os.path.join(d, f))):
        line = line.split(';', 1)[0].strip()
        if not line or line.startswith('#'): continue
        a, b, kind = line.split()[:3]
        out.append((int(a, 16), int(b, 16), kind))
    return out

def rom_measure(want_map=False):
    rom = vgpocket.rom()
    n = len(rom)
    known = bytearray(n)
    p = os.path.join(ROOT, 'data', 'vgpocket.cdl.gz')
    code = data = chr_ = 0
    if os.path.exists(p):
        d = gzip.open(p).read()
        flags = d[:n]
        for i, f in enumerate(flags):
            if f:
                known[i] = 1
                if f & 3: code += 1
                elif f & 4: data += 1
                else: chr_ += 1
    static = 0
    iscode = bytearray(n)
    cmap, jtables, mods = {}, {}, None
    try:
        import disasm
        R = disasm.Rom(p)
        mods, owner = disasm.module_table()
        origins = [disasm.bank_origin(R, b, owner) for b in range(disasm.NBANKS)]
        cmap, _, jtables = disasm.analyse(R, mods, owner, origins)
        for off, (_, _, _, sz) in cmap.items():
            for k in range(off, off + sz): iscode[k] = 1
            for k in range(off, off + sz):
                if not known[k]: known[k] = 1; static += 1; code += 1
        # bytes flagged as read only through a 6502 dummy read are not identified by the flag
        global last_dummy
        import dummyreads
        last_dummy = dummyreads.static_dummy(rom, flags, cmap, origins)
        for k in last_dummy:
            if known[k]: known[k] = 0; data -= 1
    except Exception as e:
        print('static code not counted: %s' % e, file=sys.stderr)
    stage = 0
    try:
        import stages
        for a, b, kind, g in stages.regions(bytes(rom)):
            for k in range(a, b):
                if not known[k]: known[k] = 1; stage += 1
    except Exception as e:
        print('stage data not counted: %s' % e, file=sys.stderr)
    pad = 0
    i = 0
    while i < n:
        j = i
        while j < n and rom[j] == rom[i]: j += 1
        if j - i >= 256:
            for k in range(i, j):
                if not known[k]: known[k] = 1; pad += 1
        i = j
    left = 0
    for a, b in LEFTOVERS:
        for k in range(a, b):
            if not known[k]: known[k] = 1; left += 1
    unseen_chr = chr_rest = 0
    try:
        import numpy as np, unseen
        fl = np.frombuffer(gzip.open(p).read()[:n], np.uint8)
        for a, b in unseen.chr_regions(bytes(rom), fl):
            for k in range(a, b):
                if not known[k]: known[k] = 1; unseen_chr += 1
        for a, b in unseen.chr_bank_rest(fl, bytes(rom)):
            for k in range(a, b):
                if not known[k]: known[k] = 1; chr_rest += 1
    except Exception as e:
        print('undisplayed graphics not counted: %s' % e, file=sys.stderr)
    # unidentified runs that are exact copies of identified code or data elsewhere
    global last_copies
    import copies
    isdata = bytearray(n)
    if os.path.exists(p):
        for i, f in enumerate(flags):
            if f & 4 and not iscode[i] and i not in last_dummy: isdata[i] = 1
    last_copies = copies.copy_runs(bytes(rom), known, iscode, isdata)
    copy_code = copy_data = 0
    for a, b, kind, _ in last_copies:
        for k in range(a, b): known[k] = 1
        if kind == 'code': copy_code += b - a
        else: copy_data += b - a
    # library routines that no game calls, decoded statically (see libcode.py)
    global last_libcode, last_ctx
    lib = 0
    last_libcode = []
    if mods is not None:
        last_ctx = dict(rom=bytes(rom), flags=flags, code=cmap, jtables=jtables, mods=mods, owner=owner, origins=origins)
        try:
            import libcode
            last_libcode = libcode.lib_routines(bytes(rom), known, cmap, jtables, last_copies, mods, owner, origins, read_regions(), flags)
            for k in libcode.accepted_bytes(last_libcode):
                if not known[k]: known[k] = 1; lib += 1
        except Exception as e:
            print('library code not counted: %s' % e, file=sys.stderr)
    # regions last: a region line over library code must not stop libcode.py decoding it
    region = 0
    for a, b, _ in read_regions():
        for k in range(a, b):
            if not known[k]: known[k] = 1; region += 1
    for a, b in NOT_IDENTIFIED:
        for k in range(a, b):
            if known[k]:
                known[k] = 0
                if flags[k] & 8: chr_ -= 1
                else: chr_rest -= 1
    stats = dict(code=code, static=static, stage=stage, data=data, chr=chr_, unseen_chr=unseen_chr,
                 padding=pad, leftover=left, region=region, chr_rest=chr_rest, copy_code=copy_code, copy_data=copy_data, lib=lib, total=n)
    if want_map: return known, stats
    return sum(known) * 100.0 / n, stats

AUTO = re.compile(r'^(L[0-9A-F]{4}|B[0-9A-F]{3}_[0-9A-F]{4}):')
LABEL = re.compile(r'^([A-Za-z_][A-Za-z0-9_]*):')

REF = re.compile(r'^\s+(JSR|JMP|\.word)\s+([A-Za-z_][A-Za-z0-9_]*)\b')
ADDR = re.compile(r';\s*([0-9A-F]{4})\s*$')
NEAR = 512   # a JMP from closer than this, in the same bank, is a long branch inside a routine

DATA = re.compile(r'^\s+\.(byte|addr|word|res)\b')

def symbol_measure():
    """routine labels that carry a real name instead of an automatic one.
    A label is a routine when it is named, or when it is the target of a JSR or
    a jump-table word, or of a JMP from another bank or from NEAR bytes away or
    more.  Automatic labels reached only by branches or by a nearby JMP (the
    long branches of a routine's own control flow) are counted separately and
    do not take part in the percentage.  Automatic labels on data that nothing
    calls or jumps to (pointer targets in tables) are not counted at all."""
    named = auto = branch = 0
    for dp, _, fs in os.walk(os.path.join(ROOT, 'src')):
        defs, at, refs, pend, data = [], {}, {}, [], set()
        for f in sorted(fs):
            if not f.endswith('.s'): continue
            for line in open(os.path.join(dp, f)):
                m = LABEL.match(line)
                if m:
                    defs.append(m.group(1)); pend.append(m.group(1)); continue
                a = ADDR.search(line)
                if not a:
                    if pend and DATA.match(line):
                        data.update(pend); pend = []
                    continue
                pc = int(a.group(1), 16)
                for p in pend: at[p] = (f, pc)
                pend = []
                r = REF.match(line)
                if r: refs.setdefault(r.group(2), []).append((r.group(1), f, pc))
        for d in defs:
            if not AUTO.match(d + ':'): named += 1; continue
            rs = refs.get(d)
            if not rs:
                if d not in data: branch += 1
                continue
            tf, ta = at.get(d, (None, 0))
            if any(k != 'JMP' or f != tf or abs(pc - ta) >= NEAR for k, f, pc in rs): auto += 1
            else: branch += 1
    tot = named + auto
    return (named * 100.0 / tot if tot else 0.0), dict(named=named, auto=auto, branch=branch)

RAMOP = re.compile(r'^\s+[A-Z]{3}\s+(?:a:)?\(?([A-Za-z_][A-Za-z0-9_]*(?:[+-]\d+)?|\$[0-9A-F]{2,4})(?:[,)]|\s|$)')

def ram_measure():
    """RAM addresses ($0000-$1FFF) that instructions read or write: how many are
    named (data/ram/<module>.txt or the kernel's names in include/jtkernel.inc),
    counted once per module and address (a table counts each byte used).
    $00-$0F, the scratch bytes every routine uses for its own arguments, are
    not counted."""
    import symbols
    kern = set(symbols.KERNEL_RAM.values())
    named = bare = 0
    for dp, _, fs in os.walk(os.path.join(ROOT, 'src')):
        mine = set()
        inc = os.path.join(dp, 'ram.inc')
        if os.path.exists(inc):
            for line in open(inc):
                m = re.match(r'([A-Za-z_][A-Za-z0-9_]*) = ', line)
                if m: mine.add(m.group(1))
        seen_n, seen_b = set(), set()
        for f in fs:
            if not f.startswith('bank_'): continue
            for line in open(os.path.join(dp, f)):
                if '#' in line.split(';')[0]: continue
                m = RAMOP.match(line)
                if not m: continue
                t = m.group(1)
                if t[0] == '$':
                    if 0x10 <= int(t[1:], 16) < 0x2000: seen_b.add(t)
                elif re.split(r'[+-]', t)[0] in mine | kern:
                    seen_n.add(t)
        named += len(seen_n); bare += len(seen_b)
    tot = named + bare
    return (named * 100.0 / tot if tot else 0.0), dict(named=named, bare=bare)

def wiki_measure():
    d = os.path.join(ROOT, 'wiki')
    have = 0
    names = [vgpocket.name(i) for i in range(50)] + ['Aero Engine']
    files = set(os.listdir(d)) if os.path.isdir(d) else set()
    for nm in names:
        fn = nm.replace(' ', '_').replace("'", '') + '.wiki'
        if fn in files: have += 1
    return have * 100.0 / len(names), dict(have=have, total=len(names))

def neverrun_measure():
    """never-run code (decoded, no recording ran it) by verdict of data/neverrun, in bytes;
    rom_measure() must have run first"""
    import neverrun
    code = dict(last_ctx['code'])
    for e, ins, _ in last_libcode:
        if not any(f in code for f in ins): code.update(ins)
    c = neverrun.totals(code, last_ctx['flags'])
    tot = sum(c.values()); settled = c['reachable'] + c['dead']
    return (settled * 100.0 / tot if tot else 100.0), c

def bar(p, w=20):
    k = int(round(p * w / 100))
    return '`' + '#' * k + '-' * (w - k) + '`'

def main():
    r, rs = rom_measure()
    s, ss = symbol_measure()
    w, ws = wiki_measure()
    v, vs = ram_measure()
    q, qs = neverrun_measure()
    overall = 0.5 * r + 0.25 * s + 0.25 * w
    kb = lambda x: '%d KB' % (x // 1024)
    block = '\n'.join([
        '<!-- progress:start -->',
        '**Overall: %.1f%%** %s' % (overall, bar(overall)),
        '',
        '| Measure | Progress | Detail |',
        '|---|---|---|',
        "| ROM bytes identified (50%% weight) | %.1f%% %s | code %s (%s of it decoded but not seen running), data %s (plus %s of stage screens and palettes found from the stage tables, %s of data regions traced in the code, see `data/regions/`), CHR %s (plus %s of graphics never displayed, see `unseen.py`, and %s of other never-fetched tiles in banks that hold only graphics), copies of identified code %s and data %s elsewhere in the ROM (see `copies.py`), library code that never runs %s (static decode, see `libcode.py`), padding %s, leftovers %s of %s |"
        % (r, bar(r), kb(rs['code']), kb(rs['static']), kb(rs['data']), kb(rs['stage']), kb(rs['region']), kb(rs['chr']), kb(rs['unseen_chr']), kb(rs['chr_rest']), kb(rs['copy_code']), kb(rs['copy_data']), kb(rs['lib']), kb(rs['padding']), kb(rs['leftover']), kb(rs['total'])),
        '| Routines named (25%% weight) | %.1f%% %s | %d named, %d automatic (plus %d branch and long-branch `JMP` targets inside routines, not counted) |'
        % (s, bar(s), ss['named'], ss['auto'], ss['branch']),
        '| Games with wiki articles (25%% weight) | %.1f%% %s | %d of %d |'
        % (w, bar(w), ws['have'], ws['total']),
        '| RAM addresses named (not in the overall figure) | %.1f%% %s | %d named, %d still numbers (distinct addresses per module that instructions use, scratch bytes $00-$0F not counted; see `data/ram/`) |'
        % (v, bar(v), vs['named'], vs['bare']),
        '| Code never seen running, sorted (not in the overall figure) | %.1f%% %s | %s can run in the unmodified game but was not reached, %s is dead code, %s undetermined or without a verdict (library code included; see `neverrun.py` and `data/neverrun/`) |'
        % (q, bar(q), kb(qs['reachable']), kb(qs['dead']), '%d bytes' % (qs['undetermined'] + qs[''])),
        '',
        '_Generated by `tools/progress.py --write`._',
        '<!-- progress:end -->',
    ])
    print(block)
    if '--write' in sys.argv:
        p = os.path.join(ROOT, 'README.md')
        t = open(p).read()
        t = re.sub(r'<!-- progress:start -->.*?<!-- progress:end -->', lambda m: block, t, flags=re.S)
        open(p, 'w').write(t)

if __name__ == '__main__':
    main()
