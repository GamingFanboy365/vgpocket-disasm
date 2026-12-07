#!/usr/bin/env python3
"""Drive furb_cli through the VG Pocket menu into one game, play it with
pseudo-random input, dump screenshots and accumulate a CDL file.

usage: playgame.py FURB_CLI ROM.nes GAME_INDEX OUTDIR [--frames N] [--seed S] [--shots K]
                   [--opening BUTTONS] [--sub N] [--cdl FILE]
GAME_INDEX is the launch-table index (0-49, see docs/rom_map.md).

Moving the menu cursor with timed presses is unreliable (presses are lost
while the list scrolls), so the game is never chosen by moving the cursor.
Instead a patched copy of the ROM (OUTDIR/patched.nes) gets the eight launch
bytes of GAME_INDEX in the table entry of the first game of the first
category, and the script picks that entry.  --sub N also replaces the
sub-game byte; --sub 4 with game 0 starts the shared engine's hidden game.
"""
import sys, os, random, subprocess, argparse
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

ap = argparse.ArgumentParser()
ap.add_argument('furb'); ap.add_argument('rom'); ap.add_argument('game', type=int); ap.add_argument('out')
ap.add_argument('--frames', type=int, default=20000); ap.add_argument('--seed', type=int, default=1)
ap.add_argument('--shots', type=int, default=24); ap.add_argument('--cdl')
ap.add_argument('--sub', type=int)
ap.add_argument('--opening', default='Start', help="buttons tapped 60 frames apart after the game starts, e.g. 'A,Start'")
a = ap.parse_args()
ev = ['300-305:A', '360-364:A', '610-614:A']   # menu, first category, first entry
start = 730
rnd = random.Random(a.seed)
# get past the game's own title screen; Start also pauses in most games, so it is never pressed at random
for k, btn in enumerate(x for x in a.opening.split(',') if x):
    ev.append('%d-%d:%s' % (start + 60 * k, start + 60 * k + 5, btn))
t = start + 300
moves = ['Left', 'Right', 'Up', 'Down', 'A', 'B', 'A+Left', 'A+Right', 'A+Up', 'B+Up', 'A+B', 'Up+Right', 'Up+Left', 'Down+A', '']
while t < a.frames - 10:
    d = rnd.randint(6, 90); m = rnd.choice(moves)
    if m: ev.append('%d-%d:%s' % (t, t + d - 1, m))
    t += d + rnd.randint(0, 4)
os.makedirs(a.out, exist_ok=True)
import vgpocket as vg
rom = bytearray(open(a.rom, 'rb').read())
hdr = 16 if rom[:4] == b'NES\x1a' else 0
first = vg.menu_lists()[0][0]                   # game index of Action, slot 1
for tab in (vg.T_SUBGAME, vg.T_CHRBASE, vg.T_2018, vg.T_201A, vg.T_410A, vg.T_410B, vg.T_4106, vg.T_4100):
    base = hdr + 0x07C000 + tab - 0xC000
    rom[base + first] = rom[base + a.game]
if a.sub is not None:
    rom[hdr + 0x07C000 + vg.T_SUBGAME - 0xC000 + first] = a.sub
a.rom = os.path.join(a.out, 'patched.nes'); open(a.rom, 'wb').write(rom)
shots = sorted(set([start + 30, start + 200] + [start + 300 + i * (a.frames - start - 301) // max(1, a.shots - 2) for i in range(a.shots - 2)]))
shots = [s for s in shots if s < a.frames]
cmd = [a.furb, a.rom, '--frames', str(a.frames), '--input', ';'.join(ev), '--dump', ','.join(map(str, shots)),
       '--out', os.path.join(a.out, 'f'), '--no-save', '--quiet']
if a.cdl: cmd += ['--cdl', a.cdl]
subprocess.run(cmd, check=True, stderr=subprocess.DEVNULL)
print(a.game, 'ok', len(shots), 'shots')
