#!/usr/bin/env python3
"""Render a ROM region as tiles to a PNG.

Formats: 2bpp NES tiles (16 bytes each); --bpp4: VT 4bpp tiles of 32 bytes,
a 2bpp tile for planes 0-1 followed by one for planes 2-3; --bpp4w: VT09
16-bit CHR, even bytes give the low 2bpp tile and odd bytes the high one.

With --cdl, tiles the PPU fetched in any recorded run are tinted green and
tiles it never fetched stay grey, so graphics no run displayed stand out.

usage: tiles.py OFFSET LENGTH OUT.png [--bpp4|--bpp4w] [--cols 32] [--scale 2] [--cdl data/vgpocket.cdl.gz]
OFFSET and LENGTH are hex file offsets in baserom.bin.
"""
import argparse, gzip, os, sys
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('offset'); ap.add_argument('length'); ap.add_argument('out')
    ap.add_argument('--cols', type=int, default=32)
    ap.add_argument('--scale', type=int, default=2)
    ap.add_argument('--cdl')
    ap.add_argument('--bpp4', action='store_true')
    ap.add_argument('--bpp4w', action='store_true')
    a = ap.parse_args()
    off, n = int(a.offset, 16), int(a.length, 16)
    rom = open(os.path.join(ROOT, 'baserom.bin'), 'rb').read()
    flags = None
    if a.cdl:
        d = gzip.open(a.cdl).read() if a.cdl.endswith('.gz') else open(a.cdl, 'rb').read()
        flags = d[:len(d) // 2]
    size = 32 if (a.bpp4 or a.bpp4w) else 16
    tiles = n // size
    rows = (tiles + a.cols - 1) // a.cols
    im = Image.new('RGB', (a.cols * 8, rows * 8))
    px = im.load()
    for t in range(tiles):
        b = off + t * size
        seen = flags is not None and any(flags[b + k] & 8 for k in range(size))
        tx, ty = (t % a.cols) * 8, (t // a.cols) * 8
        blk = rom[b:b + size]
        if size == 16: planes = [blk]
        elif a.bpp4: planes = [blk[:16], blk[16:]]
        else: planes = [blk[0::2], blk[1::2]]
        for y in range(8):
            for x in range(8):
                c = 0
                for k, pl in enumerate(planes):
                    c |= (((pl[y] >> (7 - x)) & 1) | (((pl[y + 8] >> (7 - x)) & 1) << 1)) << (2 * k)
                v = c * 255 // (3 if size == 16 else 15)
                px[tx + x, ty + y] = (v // 3, v, v // 3) if seen else (v, v, v)
    if a.scale != 1: im = im.resize((im.width * a.scale, im.height * a.scale), Image.NEAREST)
    im.save(a.out)

if __name__ == '__main__':
    main()
