#!/usr/bin/env python3
"""List and draw graphics in a game's ROM window that no recorded run displayed.

A 32-byte 4bpp tile counts as "unseen" when none of its bytes has the PPU
fetch flag in the code/data log, none was run or read by the CPU, and it is
not blank (all bytes equal), and looks like a picture (at least 30% of
horizontally adjacent pixels equal; code and packed data look like noise).  Unseen tiles next to each other are grouped into
runs; runs of at least --min tiles are reported.  The sheet (OUT.png) shows the
whole window: unseen tiles at full brightness, displayed tiles dimmed and
tinted green, code/data and noise-like tiles dark red, blank tiles black.

Tile layout: VT 4bpp tiles come in two layouts (see docs/hardware.md).  The
layout is guessed per window by which one gives smoother pictures, measured
on the tiles the PPU fetched in recorded play (this matches bit 6 of $2010 in
the emulator's register dumps for all 41 stand-alone games); --layout
overrides it.

usage: unseen.py GAME_INDEX OUT.png [--cdl data/vgpocket.cdl.gz] [--min 16] [--layout 8|16]
       unseen.py menu OUT.png ...
"""
import argparse, gzip, os, sys
import numpy as np
from PIL import Image
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import vgpocket as vg
ROOT = os.path.dirname(HERE)

def decode(block, layout):
    """32 bytes -> 8x8 array of colour indexes 0-15"""
    b = np.frombuffer(block, np.uint8)
    if layout == 8: lo, hi = b[:16], b[16:]
    else: lo, hi = b[0::2], b[1::2]
    bits = lambda v: (v[:, None] >> np.arange(7, -1, -1)) & 1
    return bits(lo[:8]) | bits(lo[8:]) << 1 | bits(hi[:8]) << 2 | bits(hi[8:]) << 3

def smoothness(rom, start, size, layout, flags=None, n=4000):
    """share of adjacent equal pixels (both directions) over non-blank tiles;
    with flags, only tiles the PPU fetched in recorded play are measured"""
    eq = tot = 0
    for t in range(0, min(size, n * 32), 32):
        if flags is not None and not (flags[start + t:start + t + 32] & 8).any(): continue
        blk = rom[start + t:start + t + 32]
        if len(set(blk)) < 3: continue
        px = decode(blk, layout)
        eq += int((px[:, 1:] == px[:, :-1]).sum()) + int((px[1:] == px[:-1]).sum()); tot += 112
    return eq / tot if tot else 0

def only_graphics(f, fetched=1):
    """True for the flags of a bank that holds only graphics: the PPU fetched at least
    `fetched` bytes of it, the CPU ran nothing there, and read at most one byte for every
    64 fetched (a few games read a stray byte of their tiles)"""
    n = int(((f & 8) != 0).sum())
    return n >= fetched and not (f & 3).any() and int(((f & 4) != 0).sum()) * 64 <= n

def chr_regions(rom, flags):
    """[(start, end)] of tiles that are graphics nobody displayed: picture-like
    tiles (the test used for the sheet) that no run fetched or read, inside
    8 KB banks that hold only graphics (only_graphics).
    Each game window is checked with its own tile layout."""
    out, done = [], set()
    windows = [(0, 0x80000)] + [vg.window(i) for i in range(50)]
    for start, size in windows:
        if start in done: continue
        done.add(start)
        seen = flags if (flags[start:start + size] & 8).any() else None
        layout = max((8, 16), key=lambda l: smoothness(rom, start, size, l, seen, n=size // 32))
        for b in range(start, start + size, 0x2000):
            f = flags[b:b + 0x2000]
            if not only_graphics(f): continue
            for t in range(b, b + 0x2000, 32):
                if flags[t:t + 32].any(): continue
                blk = rom[t:t + 32]
                if len(set(blk)) == 1: continue
                dec = decode(blk, layout)
                if (dec[:, 1:] == dec[:, :-1]).mean() < 0.3: continue
                out.append((t, t + 32))
    return out

def _entropy(b):
    n = len(b)
    if not n: return 0.0
    c = np.bincount(np.frombuffer(bytes(b), np.uint8), minlength=256)
    c = c[c > 0] / n
    return float(-(c * np.log2(c)).sum())

# Every 256-byte window of the ROM that the PPU fetched in full has at most
# 6.97 bits of entropy per byte; packed or random data has 7.5 or more.
NOISE_ENTROPY = 7.0
# A bank counts as a graphics bank only if the PPU fetched at least one tile (16
# bytes) of it; Egg Catcher's bank $182, the leftover kernel source, had 4 fetched.
MIN_FETCHED = 16

def chr_bank_rest(flags, rom=None):
    """[(start, end)] of the bytes nobody fetched or read inside 8 KB banks that
    hold only graphics (the PPU fetched at least MIN_FETCHED bytes of the bank and
    the CPU hardly read any of it, see only_graphics). They are tiles of that bank that were
    never displayed, but do not look like pictures (so chr_regions leaves them out).
    With rom, bytes in 256-byte windows that look like noise (entropy above
    NOISE_ENTROPY bits per byte, more than any displayed graphics) are left out:
    where they sit says nothing about what they are."""
    out = []
    for b in range(0, len(flags), 0x2000):
        f = flags[b:b + 0x2000]
        if not only_graphics(f, MIN_FETCHED): continue
        noisy = bytearray(0x2000)
        if rom is not None:
            for w in range(0, 0x2000, 0x100):
                if _entropy(rom[b + w:b + w + 0x100]) > NOISE_ENTROPY:
                    for k in range(w, w + 0x100): noisy[k] = 1
        i = 0
        while i < 0x2000:
            if f[i] or noisy[i]: i += 1; continue
            j = i
            while j < 0x2000 and not f[j] and not noisy[j]: j += 1
            out.append((b + i, b + j)); i = j
    return out

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('game'); ap.add_argument('out')
    ap.add_argument('--cdl', default=os.path.join(ROOT, 'data', 'vgpocket.cdl.gz'))
    ap.add_argument('--min', type=int, default=16)
    ap.add_argument('--layout', type=int, choices=(8, 16))
    ap.add_argument('--cols', type=int, default=64)
    a = ap.parse_args()
    rom = vg.rom()
    if a.game == 'menu': start, size = 0, 0x80000
    else: start, size = vg.window(int(a.game))
    d = gzip.open(a.cdl).read() if a.cdl.endswith('.gz') else open(a.cdl, 'rb').read()
    flags = np.frombuffer(d[:len(d) // 2], np.uint8)
    seen = flags if (flags[start:start + size] & 8).any() else None
    layout = a.layout or max((8, 16), key=lambda l: smoothness(rom, start, size, l, seen, n=size // 32))
    ntiles = size // 32
    rows = (ntiles + a.cols - 1) // a.cols
    img = np.zeros((rows * 8, a.cols * 8, 3), np.uint8)
    state = []
    for t in range(ntiles):
        off = start + t * 32
        blk = rom[off:off + 32]
        f = flags[off:off + 32]
        if len(set(blk)) == 1: st = 'blank'
        elif (f & 3).any() or (f & 4).any() and not (f & 8).any(): st = 'cpu'
        elif (f & 8).any(): st = 'seen'
        else: st = 'unseen'
        dec = decode(blk, layout)
        # code and packed data look like noise; graphics have runs of equal pixels
        if st == 'unseen' and (dec[:, 1:] == dec[:, :-1]).mean() < 0.3: st = "noise"
        state.append(st)
        px = (dec * 17).astype(np.uint8)
        y, x = (t // a.cols) * 8, (t % a.cols) * 8
        if st == 'unseen': rgb = np.stack([px, px, px], -1)
        elif st == 'seen': rgb = np.stack([px // 4, px // 2, px // 4], -1)
        elif st in ('cpu', 'noise'): rgb = np.stack([px // 3 + 20, px // 8, px // 8], -1)
        else: rgb = np.zeros((8, 8, 3), np.uint8)
        img[y:y + 8, x:x + 8] = rgb
    Image.fromarray(img).resize((img.shape[1] * 2, img.shape[0] * 2), Image.NEAREST).save(a.out)
    runs, i = [], 0
    while i < ntiles:
        if state[i] != 'unseen': i += 1; continue
        j = i
        while j < ntiles and state[j] in ('unseen', 'blank'): j += 1
        k = j
        while k > i and state[k - 1] == 'blank': k -= 1
        n = sum(1 for s in state[i:k] if s == 'unseen')
        if n >= a.min: runs.append((start + i * 32, k - i, n))
        i = j
    cnt = {s: state.count(s) for s in ('seen', 'unseen', 'cpu', 'noise', 'blank')}
    print('window $%06X-$%06X layout %d-bit  tiles: %s' % (start, start + size - 1, layout, cnt))
    for off, span, n in runs:
        print('  unseen run at $%06X: %d tiles (%d non-blank)  sheet row %d' % (off, span, n, (off - start) // 32 // a.cols))

if __name__ == '__main__':
    main()
