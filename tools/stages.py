#!/usr/bin/env python3
"""Read the stage tables of the games built on the JungleTac game template.

LoadStage (docs/kernel.md) takes the stage number in $52, looks up a pointer in
a table that follows `LDA $52 / ASL A / TAY / LDA table,Y`, and reads a 12-byte
stage record into $4A, $4B, $57, $56, $4C, $4D, $53, $54, $4E, $4F, $50, $51:

  $4A      bits 0-1: which nametables get a screen (DrawStageNametables)
  $4B      ORed into $2010
  $4C/$4D  background CHR banks (ChrBank0000/0800)
  $53      ORed into $2018
  $4E      first screen: 1 KB at 8 KB bank B + ($4E >> 3) of the game's window,
           offset ($4E & 7) * $400 (DrawNametable); $4F is added to the address.
           B is an immediate in each game's DrawNametable (4 in Sub Hunter).
  $50/$51  palette: 4 x 16 byte pairs copied into the palette buffer

This finds every record statically, so the screens and palettes of stages that
were never reached in recorded play are identified too.

usage: stages.py [GAME ...]      prints the records; import for regions()
"""
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import vgpocket as vg

LOADSTAGE = bytes.fromhex('a9008587a518297f8d0020')
FIELDS = ('4A', '4B', '57', '56', '4C', '4D', '53', '54', '4E', '4F', '50', '51')

def _cpu_to_file(fixed, a):
    return fixed + a - 0xC000 if a >= 0xC000 else None

def find_tables(rom=None):
    """[(game, LoadStage file offset, table file offset)] for games whose stage table is in the fixed banks"""
    rom = rom or bytes(vg.rom())
    out = []
    for g in range(9, 50):
        s, n = vg.window(g); fx = s + n - 0x4000
        i = rom.find(LOADSTAGE, fx, s + n)
        if i < 0: continue
        k = rom.find(bytes.fromhex('a5520aa8b9'), i, i + 64)
        if k < 0: continue
        t = rom[k + 5] | rom[k + 6] << 8
        tf = _cpu_to_file(fx, t)
        if tf is not None: out.append((g, i, tf))
    return out

def records(g, tf, rom=None):
    """stage records of game g whose table is at file offset tf: [(stage, record file offset, fields dict)]"""
    rom = rom or bytes(vg.rom())
    s, n = vg.window(g); fx = s + n - 0x4000
    out = []; first = None
    for k in range(64):
        w = tf + 2 * k
        if first is not None and w >= first: break
        p = rom[w] | rom[w + 1] << 8
        f = _cpu_to_file(fx, p)
        if f is None or f + 12 > s + n: break
        rec = dict(zip(FIELDS, rom[f:f + 12]))
        pal = rec['50'] | rec['51'] << 8
        if pal < 0x8000: break
        out.append((k, f, rec))
        first = f if first is None else min(first, f)
    return out

DRAWNT = bytes.fromhex('a54e18651785')     # DrawNametable: LDA $4E / CLC / ADC $17 / STA $06

def screen_base(g, rom):
    """first 8 KB bank of the screens: the LDA # after the shifts in DrawNametable"""
    s, n = vg.window(g); fx = s + n - 0x4000
    i = rom.find(DRAWNT, fx, s + n)
    if i < 0: return None
    k = rom.find(bytes.fromhex('186506'), i, i + 48)
    if k < 2 or rom[k - 2] != 0xA9: return None
    return rom[k - 1]

def screen_file(g, scr, add=0, base=4):
    s, n = vg.window(g)
    return s + ((base + (scr >> 3)) * 0x2000) % n + (scr & 7) * 0x400 + add

def regions(rom=None):
    """[(file start, file end, kind, game)] identified from the stage records"""
    rom = rom or bytes(vg.rom())
    out = []
    for g, ls, tf in find_tables(rom):
        recs = records(g, tf, rom)
        if not recs: continue
        s, n = vg.window(g); fx = s + n - 0x4000
        base = screen_base(g, rom)
        out.append((tf, tf + 2 * len(recs), 'stage table', g))
        for k, f, r in recs:
            out.append((f, f + 12, 'stage record', g))
            pal = _cpu_to_file(fx, r['50'] | r['51'] << 8)
            if pal is not None: out.append((pal, pal + 128, 'stage palette', g))
            scrs = [r['4E']] + ([r['4E'] + 1] if r['4A'] & 3 in (1, 2) else [])
            for sc in scrs if base is not None else []:
                a = screen_file(g, sc & 0xFF, r['4F'], base)
                out.append((a, a + 0x400, 'stage screen', g))
    return out

if __name__ == '__main__':
    rom = bytes(vg.rom())
    want = [int(x) for x in sys.argv[1:]]
    for g, ls, tf in find_tables(rom):
        if want and g not in want: continue
        recs = records(g, tf, rom)
        print('%2d %-18s LoadStage $%06X  table $%06X  %d stages' % (g, vg.name(g), ls, tf, len(recs)))
        for k, f, r in recs:
            print('   %2d $%06X  ' % (k, f) + ' '.join('%s=%02X' % (x, r[x]) for x in FIELDS))
