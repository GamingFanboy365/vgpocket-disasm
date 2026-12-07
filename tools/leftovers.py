#!/usr/bin/env python3
"""Find and decode the leftover text (developer files, listings, DOS memory)
in unused areas of the VG Pocket ROM.  Some of it is stored as two byte
streams interleaved in blocks (as if a 16-bit image was split into two 8-bit
chips); each 256-byte chunk is decoded with the block size that gives the
most words.  Writes build/leftovers/XXXXXX.txt (not committed: it is ROM data).

usage: tools/leftovers.py [--list]"""
import os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import vgpocket as vg
ROOT = os.path.normpath(os.path.join(HERE, '..'))
CH = 0x100
WORD = re.compile(rb'[A-Za-z_]{4,}')

def deint(s, k):
    if k == 0: return s
    ev, od = s[0::2], s[1::2]; out = bytearray()
    for i in range(0, len(ev), k): out += ev[i:i + k] + od[i:i + k]
    return bytes(out)

def text_score(b):
    pr = sum(32 <= c < 127 or c in (9, 10, 13) for c in b) / len(b)
    return pr, len(WORD.findall(b))

def scan():
    rom = vg.rom(); found = []
    for a in range(0, len(rom), CH):
        c = rom[a:a + CH]
        pr, _ = text_score(c)
        if pr < 0.85 or len(set(c)) < 24: continue
        best = max(((text_score(deint(c, k))[1], -k, k) for k in (0, 1, 2, 4, 8, 16, 32, 64)))
        if best[0] >= 6: found.append((a, best[2], best[0]))
    regions = []
    for a, k, w in found:
        if regions and regions[-1]['end'] == a and regions[-1]['k'] == k:
            regions[-1]['end'] = a + CH; regions[-1]['words'] += w
        else:
            regions.append(dict(start=a, end=a + CH, k=k, words=w))
    return regions

if __name__ == '__main__':
    rom = vg.rom(); out = os.path.join(ROOT, 'build', 'leftovers'); os.makedirs(out, exist_ok=True)
    for r in scan():
        t = b''.join(deint(rom[a:a + CH], r['k']) for a in range(r['start'], r['end'], CH))
        print('$%06X-$%06X  %5d bytes  interleave %-2s  %r' % (r['start'], r['end'] - 1, r['end'] - r['start'], r['k'] or '-', t[:60]))
        if '--list' not in sys.argv:
            open(os.path.join(out, '%06X.txt' % r['start']), 'wb').write(t)
