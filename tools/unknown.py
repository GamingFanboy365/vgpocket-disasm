#!/usr/bin/env python3
"""List the ROM bytes whose purpose is not yet known (the gap in the "ROM bytes
identified" measure of progress.py), as runs of file offsets with their bank and
CPU address.

usage: unknown.py [MODULE ...] [--min N]   (MODULE as in src/modules.txt; default all)

Each line: FILE_START FILE_END LENGTH BANK CPU_START, plus the nearest named label
before the run in the generated source when there is one. A run becomes known when
it is executed or read in an emulator recording (data/vgpocket.cdl.gz), decoded as
code, or listed in data/regions/.
"""
import os, re, sys
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import progress, disasm

def main():
    args = sys.argv[1:]
    mn = 16
    if '--min' in args:
        i = args.index('--min'); mn = int(args[i + 1]); del args[i:i + 2]
    known, _ = progress.rom_measure(want_map=True)
    R = disasm.Rom(os.path.join(ROOT, 'data', 'vgpocket.cdl.gz'))
    mods, owner = disasm.module_table()
    origins = [disasm.bank_origin(R, b, owner) for b in range(disasm.NBANKS)]
    total = 0
    for b in range(disasm.NBANKS):
        m = owner[b]['name'] if owner[b] else '?'
        if args and m not in args: continue
        base = b * 0x2000
        i = base
        while i < base + 0x2000:
            if known[i]: i += 1; continue
            j = i
            while j < base + 0x2000 and not known[j]: j += 1
            if j - i >= mn:
                org = origins[b]
                cpu = ('%04X' % (org + i - base)) if org is not None else '----'
                print('%06X %06X %5d %s %03X %s' % (i, j, j - i, m, b, cpu))
                total += j - i
            i = j
    print('total %d bytes' % total, file=sys.stderr)

if __name__ == '__main__':
    main()
