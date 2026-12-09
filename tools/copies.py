#!/usr/bin/env python3
"""Find unidentified ROM bytes that are exact copies of bytes identified elsewhere.

Many games link the same library code and tables (the sound driver, the decimal
conversion, trig-like tables), and keep copies that nothing in that game calls
or reads. A run of unidentified bytes is reported as a copy when at least K
(24) bytes of it, not all alike (4+ distinct values, not a constant-step sequence), equal bytes elsewhere in
the ROM that are decoded code or that the CPU read as data in a recording; the
run is then extended byte by byte while the copy still matches.

usage: copies.py [MODULE ...]    lists FILE_START FILE_END LENGTH KIND SOURCE
"""
import os, sys
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))

K = 24

def distinctive(g):
    """enough variety to be unlikely by chance: 4+ distinct values, and not a sequence
    with a constant step (counting tile numbers and the like occur everywhere)"""
    if len(set(g)) < 4: return False
    d = {(g[i + 1] - g[i]) & 0xFF for i in range(len(g) - 1)}
    return len(d) > 2

def copy_runs(rom, known, iscode, isdata):
    """[(start, end, 'code'|'data', source offset)] of unknown runs copying identified bytes"""
    n = len(rom)
    ident = bytes(1 if (iscode[i] or isdata[i]) else 0 for i in range(n))
    idx = {}
    for i in range(n - K):
        if ident[i] and ident[i + K - 1]:
            g = rom[i:i + K]
            if g not in idx and distinctive(g): idx[g] = i
    out = []
    i = 0
    while i < n - K:
        if known[i]: i += 1; continue
        g = rom[i:i + K]
        j = idx.get(g)
        if j is None: i += 1; continue
        L = K
        while i + L < n and j + L < n and rom[i + L] == rom[j + L] and not known[i + L]: L += 1
        out.append((i, i + L, 'code' if iscode[j] else 'data', j))
        i += L
    return out

def main():
    import progress, disasm
    known, _ = progress.rom_measure(want_map=True)
    mods, owner = disasm.module_table()
    want = set(sys.argv[1:])
    for a, b, kind, src in progress.last_copies:
        m = owner[a // disasm.BANK]['name']
        if want and m not in want: continue
        print('%06X %06X %5d %s %-4s copy of $%06X (%s)' % (a, b, b - a, m, kind, src, owner[src // disasm.BANK]['name']))

if __name__ == '__main__':
    main()
