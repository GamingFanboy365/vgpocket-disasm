#!/usr/bin/env python3
"""Build one NSF file per game from baserom.bin, playing the game's own sound driver.

usage: makensf.py [MODULE ...] [--out DIR] [--info]
MODULE as in src/modules.txt (default: every module: engine10, the 41 stand-alone games
and the menu). Files go to build/music/<module>.nsf; build/ is not part of the repository,
and the NSF files hold ROM code and data, so they must not be committed or distributed.
--info prints what was found in each module instead of writing files.

Every game carries a copy of the same JungleTac sound driver (see wiki/Sound_driver.wiki).
The tool finds the copy by its entry routine, the one the NMI calls once per frame:

    JSR power      ; power switch / auto power-off check
    LDA request    ; $FF none, $FE stop all, else a request number
    CMP #$FF / BEQ / CMP #$FE / BEQ
    JSR PlayRequestedSound   ; LDY request / LDA RequestTable,Y / JSR StartSound
    LDA #$FF / STA request
    JSR UpdateSoundChannels
    RTS

NSF layout (bankswitched, 4 KB pages, load address $8000):
  page 0      a stub page written by this tool (INIT code and the track -> request table)
  pages 1-2   the 8 KB bank that holds the driver
  pages 3-6   the game's two fixed banks ($C000-$FFFF): Sky Fighter keeps sound data
              there, and the DMC registers can only address $C000-$FFFF
(In Target Shoot the driver bank is the fixed bank at $C000, so the file has five pages.)
The bank registers $5FF8-$5FFF put the driver bank in the 8 KB window the game's NMI maps
it to ($8000; $A000 in the shared engine, which maps it through its MMC3-style registers;
in Target Shoot the driver sits in the fixed bank at $C000), the fixed banks at $C000-$FFFF,
and the stub page in the remaining window. The driver never switches banks itself, so no
VT09 bank register writes have to be translated, and the ROM code is copied unchanged.

INIT (A = track): writes $C0 to $4017 as every game's reset code does, sends the driver's
own stop request ($FE) through its frame routine, then stores the track's request number
in the request byte and calls the driver's PlayRequestedSound (which looks the request up
in the game's request table and calls StartSound), and sets the request byte back to $FF.
PLAY is the driver's frame routine 3 bytes in, after the JSR to the power-switch check
(that routine reads VT09 power registers and can jump back to the menu).

Tracks: one per entry of the game's request table (48 requests) whose sound the driver
can start (a valid sound header), in request order; request $0F (DMC sample $37) is left
out, see Driver.tracks. musiclist.py prints the track list.
"""
import os, re, sys, argparse
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.normpath(os.path.join(HERE, '..'))
sys.path.insert(0, HERE)
import vgpocket as vg

ARTIST = 'VG Pocket 50-in-1 (from ROM)'
NTSC_SPEED = 16639          # microseconds per PLAY call (60.1 Hz, the NMI rate)

def slug(s):
    return re.sub('[^a-z0-9]+', '_', s.lower()).strip('_')

_mods = None
def modules():
    """[dict(name, title, games, start, size, banks)]: engine10, the stand-alone games, menu.
    banks: the module's 8 KB bank numbers; fixed: the banks at $C000 and $E000."""
    global _mods
    if _mods is not None: return _mods
    out = {}
    for i in range(vg.NUM_GAMES):
        s, n = vg.window(i)
        if (s, n) in out: out[(s, n)]['games'].append(i); continue
        out[(s, n)] = dict(start=s, size=n, games=[i])
    res = []
    for (s, n), m in out.items():
        g = m['games'][0]
        if len(m['games']) > 1:
            m['name'] = 'engine10'; m['title'] = 'Shared engine (10 games)'
        else:
            m['name'] = 'g%02d_%s' % (g, slug(vg.name(g))); m['title'] = vg.name(g)
        m['banks'] = list(range(s // 0x2000, (s + n) // 0x2000))
        m['fixed'] = [(s + n) // 0x2000 - 2, (s + n) // 0x2000 - 1]
        res.append(m)
    # the boot menu runs in the first 512 KB; its own banks are the ones no game window holds
    taken = set(b for m in res for b in m['banks'])
    res.append(dict(name='menu', title='VG Pocket 50-in-1 menu', games=[], start=0, size=0x80000,
                    banks=[b for b in range(0x40) if b not in taken], fixed=[0x3E, 0x3F]))
    _mods = res
    return res

def module(name):
    for m in modules():
        if m['name'] == name: return m
    raise KeyError(name)

ENTRY = re.compile(rb'\x20..\xAD(..)\xC9\xFF\xF0\x0C\xC9\xFE\xF0\x0C\x20(..)\xA9\xFF\x8D\1\x20(..)\x60', re.S)
# jump branch of the stream command $FE: INY / LDA (zp),Y / CMP #$FF / BNE / INY <- jump ($FE $FF lo hi)
LOOPJUMP = re.compile(rb'\xC8\xB1(.)\xC9\xFF\xD0.(\xC8)\xB1\1\x9D', re.S)

class Driver:
    """The sound driver copy of one module, read from the ROM."""
    def __init__(self, m):
        rom = vg.rom(); self.m = m; self.rom = rom
        w = lambda k: rom[k] | rom[k + 1] << 8
        hits = [h for b in m['banks'] for h in ENTRY.finditer(rom, b * 0x2000, b * 0x2000 + 0x2000)]
        if len(hits) != 1:
            raise ValueError('%s: %d copies of the sound driver entry found' % (m['name'], len(hits)))
        o = hits[0].start()
        self.bank = o // 0x2000
        self.playreq = w(o + 15)
        self.window = self.playreq & 0xE000
        self.entry = self.window + (o & 0x1FFF)
        self.request = w(o + 4)
        self.update_channels = w(o + 23)
        self.map = {0xC000: m['fixed'][0], 0xE000: m['fixed'][1]}
        if self.window in self.map:
            if self.map[self.window] != self.bank: raise ValueError('%s: driver window' % m['name'])
        else:
            self.map[self.window] = self.bank
        p = self.f(self.playreq)
        if not (rom[p] == 0xAC and w(p + 1) == self.request and rom[p + 3] == 0xB9 and rom[p + 6] == 0x20):
            raise ValueError('%s: PlayRequestedSound not as expected' % m['name'])
        self.reqtab = w(p + 4)
        self.start_sound = w(p + 7)
        s = self.f(self.start_sound)
        if not (rom[s] == 0x8D and rom[s + 3] == 0xC9 and rom[s + 4] == 0x37):
            raise ValueError('%s: StartSound not as expected' % m['name'])
        self.cur_sound = w(s + 1)
        k = s
        while not (rom[k] == 0x0A and rom[k + 1] == 0xA8 and rom[k + 2] == 0xB9): k += 1
        self.ptab = w(k + 3)
        st = self.f(self.entry + 0x1A)      # the stop branch: LDA #0 / STA chan0 ... chan5
        assert rom[st] == 0xA9 and rom[st + 2] == 0x8D, m['name']
        self.channels = w(st + 3)            # six channel sound numbers
        self.ram = self.channels - 7         # driver RAM block (request byte at +$CD)
        n = self.ptab - self.reqtab
        self.nreq = n if 0 < n <= 0x30 else 0x30
        j = LOOPJUMP.search(rom, self.bank * 0x2000, self.bank * 0x2000 + 0x2000)
        self.loop_pc = self.window + (j.start(2) & 0x1FFF) if j else None

    def f(self, cpu):
        """file offset of a CPU address in the game's mapping during the NMI (None: unmapped)"""
        b = self.map.get(cpu & 0xE000)
        return None if b is None else b * 0x2000 + (cpu & 0x1FFF)

    def byte(self, cpu):
        o = self.f(cpu); return None if o is None else self.rom[o]

    def word(self, cpu):
        a, b = self.byte(cpu), self.byte(cpu + 1)
        return None if a is None or b is None else a | b << 8

    def requests(self):
        return [self.byte(self.reqtab + r) for r in range(self.nreq)]

    def header(self, s):
        """the sound's track list [(channel, stream address)], or None if no valid header"""
        if s >= 0x37: return None
        p = self.word(self.ptab + 2 * s)
        if not p or self.f(p) is None: return None
        n = self.byte(p)
        if n is None or n > 5: return None
        out = []
        for k in range(n + 1):
            c, a = self.byte(p + 1 + 3 * k), self.word(p + 2 + 3 * k)
            if c is None or c > 5 or a is None or self.f(a) is None or c in [x[0] for x in out]: return None
            out.append((c, a))
        return out

    def dmc_entry(self, s):
        """sounds $37 and up are DMC samples: (freq, raw, address, length) from PlayDmcSample's table"""
        rom = self.rom
        k = self.f(self.start_sound)
        jmp = rom[k + 8] | rom[k + 9] << 8 if rom[k + 7] == 0x4C else None
        if jmp is None: return None
        d = self.f(jmp)
        for i in range(d, d + 0x30):
            if rom[i] == 0xBD and rom[i + 3] == 0x8D and rom[i + 4] == 0x10 and rom[i + 5] == 0x40:
                t = (rom[i + 1] | rom[i + 2] << 8) + (s - 0x35) * 4
                e = [self.byte(t + j) for j in range(4)]
                return None if None in e else (e[0], e[1], 0xC000 + e[2] * 64, e[3] * 16 + 1)
        return None

    def playable(self, s):
        if s >= 0x37:
            e = self.dmc_entry(s)
            return bool(e) and not e[0] & 0x80 and e[3] > 1
        return self.header(s) is not None

    def tracks(self):
        """[(request, sound)] the NSF plays, in request order. Request $0F (sound $37) is left
        out: in every game its DMC table entry points at $C000, the start of the fixed bank
        (code), with the same rate and length, and no game requests it."""
        return [(r, s) for r, s in enumerate(self.requests()) if s < 0x37 and self.playable(s)]

def assemble_stub(d, base, reqs):
    """INIT code at base; the track -> request table follows it"""
    req = d.request
    lo, hi = req & 0xFF, req >> 8
    code = bytearray()
    def op(*b): code.extend(b)
    tab = base + 0x40
    op(0xA8)                                   # TAY             track number
    op(0xB9, tab & 0xFF, tab >> 8)             # LDA tracks,Y    -> request number
    op(0x48)                                   # PHA
    op(0xA9, 0xC0, 0x8D, 0x17, 0x40)           # LDA #$C0 / STA $4017   (as the games' reset code)
    op(0xA9, 0xFE, 0x8D, lo, hi)               # LDA #$FE / STA request (driver: stop all)
    e = d.entry + 3
    op(0x20, e & 0xFF, e >> 8)                 # JSR entry+3     (stop all, request = $FF)
    op(0x68, 0x8D, lo, hi)                     # PLA / STA request
    op(0x20, d.playreq & 0xFF, d.playreq >> 8) # JSR PlayRequestedSound
    op(0xA9, 0xFF, 0x8D, lo, hi)               # LDA #$FF / STA request
    op(0x60)                                   # RTS
    assert len(code) <= 0x40
    page = bytearray(0x1000)
    page[:len(code)] = code
    page[0x40:0x40 + len(reqs)] = bytes(reqs)
    return bytes(page)

def build(name):
    """(nsf bytes, Driver, tracks)"""
    m = module(name); d = Driver(m); rom = vg.rom()
    tracks = d.tracks()
    stub_win = 0x8000 if d.window != 0x8000 else 0xA000
    pages = [None]                             # page 0: stub
    banks = [0] * 8
    for win in (0x8000, 0xA000, 0xC000, 0xE000):
        b = d.map.get(win)
        k = (win - 0x8000) // 0x1000
        if b is None:
            banks[k] = banks[k + 1] = 0
            continue
        banks[k], banks[k + 1] = len(pages), len(pages) + 1
        pages += [rom[b * 0x2000:b * 0x2000 + 0x1000], rom[b * 0x2000 + 0x1000:b * 0x2000 + 0x2000]]
    pages[0] = assemble_stub(d, stub_win, [r for r, s in tracks])
    hdr = bytearray(0x80)
    hdr[0:5] = b'NESM\x1a'; hdr[5] = 1
    hdr[6] = len(tracks); hdr[7] = 1
    for at, v in ((8, 0x8000), (10, stub_win), (12, d.entry + 3), (0x6E, NTSC_SPEED), (0x78, 19997)):
        hdr[at] = v & 0xFF; hdr[at + 1] = v >> 8
    for at, s in ((0x0E, m['title']), (0x2E, ARTIST)):
        b = s.encode('ascii')[:31]; hdr[at:at + len(b)] = b
    hdr[0x70:0x78] = bytes(banks)
    return bytes(hdr) + b''.join(pages), d, tracks

def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('modules', nargs='*')
    ap.add_argument('--out', default=os.path.join(ROOT, 'build', 'music'))
    ap.add_argument('--info', action='store_true')
    a = ap.parse_args()
    names = a.modules or [m['name'] for m in modules()]
    if not a.info: os.makedirs(a.out, exist_ok=True)
    for n in names:
        data, d, tracks = build(n)
        if a.info:
            print('%-24s driver bank $%03X at $%04X (NMI entry), request $%04X, request table $%04X, '
                  'pointer table $%04X, RAM $%04X, %d tracks' % (n, d.bank, d.entry, d.request, d.reqtab,
                  d.ptab, d.ram, len(tracks)))
            continue
        p = os.path.join(a.out, n + '.nsf')
        open(p, 'wb').write(data)
        print('%s: %d tracks, %d KB' % (os.path.relpath(p, ROOT), len(tracks), len(data) // 1024))

if __name__ == '__main__':
    main()
