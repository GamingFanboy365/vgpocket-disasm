#!/usr/bin/env python3
"""Show every stage of the games that have a stage table (tools/stages.py).

For each stage k in a game's stage table (tools/stages.py), a copy of the ROM
gets the stage loader's `LDA $52` (another zero-page byte in some games)
replaced by `LDA #k`, so whatever stage the game
loads, it gets stage k.  The game is then started through tools/playgame.py,
which saves screenshots and a code/data log.  This makes the emulator draw the
screens and graphics of stages that random play never reaches, and the logs
can be merged into data/vgpocket.cdl.gz with tools/cdl_merge.py.

usage: stageview.py FURB_CLI ROM.nes OUTDIR [--games 10,37] [--frames 1500] [--jobs 4]
Writes OUTDIR/gGG_sKK/ (screenshots) and OUTDIR/gGG_sKK.cdl.
"""
import os, sys, argparse, subprocess
from concurrent.futures import ThreadPoolExecutor
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import vgpocket as vg, stages

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('furb'); ap.add_argument('rom'); ap.add_argument('out')
    ap.add_argument('--games'); ap.add_argument('--frames', type=int, default=1500)
    ap.add_argument('--jobs', type=int, default=4)
    a = ap.parse_args()
    base = open(a.rom, 'rb').read(); hdr = 16 if base[:4] == b'NES\x1a' else 0
    rom = bytes(vg.rom())
    want = set(int(x) for x in a.games.split(',')) if a.games else None
    os.makedirs(a.out, exist_ok=True)
    jobs = []
    for g, ls, tf in stages.find_tables(rom):
        if want and g not in want: continue
        k = ls                                  # LDA stage (zero page) in the stage loader's lookup
        for st, f, r in stages.records(g, tf, rom):
            tag = 'g%02d_s%02d' % (g, st)
            p = bytearray(base); p[hdr + k] = 0xA9; p[hdr + k + 1] = st
            pr = os.path.join(a.out, tag + '.nes'); open(pr, 'wb').write(p)
            jobs.append((g, tag, pr))
    def run(j):
        g, tag, pr = j
        subprocess.run([sys.executable, os.path.join(HERE, 'playgame.py'), a.furb, pr, str(g),
                        os.path.join(a.out, tag), '--frames', str(a.frames), '--shots', '4',
                        '--cdl', os.path.join(a.out, tag + '.cdl')],
                       check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        os.remove(pr)
        return tag
    with ThreadPoolExecutor(a.jobs) as ex:
        for tag in ex.map(run, jobs): print(tag, flush=True)

if __name__ == '__main__':
    main()
