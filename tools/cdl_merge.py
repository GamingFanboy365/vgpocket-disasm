#!/usr/bin/env python3
"""Merge CDL files from tools/playgame.py runs: OR the flags, keep a known page.

A CDL file is flags[N] followed by page[N] for an N-byte ROM.  Flag bits:
1 = opcode, 2 = operand, 4 = read as data by the CPU, 8 = fetched by the PPU.
page = 1 + (CPU address >> 13) at the time of the access, 0 if never seen.
Inputs may be raw or .gz; the first input that knows a page wins.

usage: cdl_merge.py OUT.cdl.gz IN.cdl [IN.cdl ...]"""
import sys, gzip
import numpy as np

def load(p):
    d = gzip.open(p).read() if p.endswith('.gz') else open(p, 'rb').read()
    a = np.frombuffer(d, np.uint8); n = len(a) // 2
    return a[:n], a[n:]

def main():
    out, ins = sys.argv[1], sys.argv[2:]
    flags = page = None
    for p in ins:
        f, g = load(p)
        if flags is None: flags, page = f.copy(), g.copy(); continue
        flags |= f
        fill = (page == 0) & (g != 0)
        page[fill] = g[fill]
    with gzip.open(out, 'wb', 9) as z: z.write(flags.tobytes() + page.tobytes())
    print('merged %d files' % len(ins))

if __name__ == '__main__':
    main()
