#!/usr/bin/env python3
"""Extract graphics and music from your own baserom.bin ("bring your own ROM").

usage: extract_assets.py [MODULE ...] [--rom baserom.bin] [--out build/assets]
                         [--what palettes,stages,tiles,sprites,maps,music] [--wav]
                         [--zip [FILE]] [--list]

MODULE as in src/modules.txt (menu, engine10 and the 41 stand-alone games; default: all).
Everything is decoded from the ROM's own formats, the way the game code reads them (no
emulator runs at extraction time). Output goes to OUT/<module>/ (default build/assets/), with
an index.json per module (what was written, with ROM offsets) and OUT/index.html listing it
all. The files hold graphics and music copied from your ROM dump: build/ is not part of the
repository, and they must not be committed or shared. The script refuses to write inside the
repository anywhere but under build/, and refuses a ROM whose SHA-1 is not the VG Pocket's.

What is extracted, per module:

palettes  every palette the stage records point at (64 colours: four background palettes
          of 16 colours, the VT09 4bpp layout) and every sprite palette the sprite frame
          records point at (16 colours), as a swatch PNG and JSON of NES colour numbers.
stages    every stage record's nametables (also the stages no code loads), each 32x30-tile
          screen rendered with its attribute bytes, CHR banks and palette, as LoadStage and
          DrawStageNametables set them up. A record supplies one, two or four screens (layout
          field); which of them the loader copies to which nametable is read from the module's
          own DrawStageNametables (stage_NN_ntXXXX.png). Most modules' loader copies only the
          first screen of a four-screen stage: the other three stay in ROM as sheets the game
          copies blocks from (boards, lettering) and are written as stage_NN_sheetK.png.
tiles     the CHR banks the stage records and sprite frame records select, as tile sheets
          coloured with a palette the bank is used with.
sprites   every entry of the sprite frame tables DrawObject reads (also frames no object
          shows), assembled from its pieces (tile, X/Y offset, H/V flip, palette and CHR
          page bits) as DrawObject and DrawObjectSprites do it, one PNG per frame and a
          contact sheet per frame bank.
          The shared engine's four frame banks are shared by sub-games with 8x8 and with 8x16
          sprites. Each frame is written once, in the size of the sub-game that shows it, in a
          folder per sub-game (sprites/bank_010/motor_rally/ ...): the size is PPUCTRL bit 5 of
          the value the sub-game's code stores, and a frame belongs to the sub-game whose object
          animation lists hold it or whose code draws it by number (EngineSubGames; index.json
          gives the evidence per sub-game and per frame). Frames nothing shows are written in
          both sizes under no_object/8x8/ and no_object/8x16/. Frame table entries that point
          into RAM (score and status displays the game builds there) are listed, not drawn.
          Pieces a picture cannot show (an 8x16 sprite with an even tile number takes its
          pattern from the background banks of the stage on screen) are left out and listed in
          index.json.
          Air War and Aero Engine (shared engine sub-games 3 and 4) draw their own sprite
          lists with DrawMetasprite: written under sprites/air_war/ and sprites/aero_engine/,
          one set per object type and the CHR bank and colours the game pairs with it (enemies:
          from their wave formation records; player, shots, bullets, explosions, power-ups: from
          the flags the code gives them).
maps      every map the map scroller (LoadMap) can load: the map record table, the 22-byte
          header, the screen pointer table and the metatile table (four tiles and an attribute
          byte), rendered as one PNG per map with the map's own CHR banks and palette, as the
          loader sets them up. Partial screen tables and unlisted screens are marked; records
          that do not point at a map are listed.
Earth'sstarfighter has its own engine: its four rounds (vertical maps of 240-pixel screens
from the round tables in bank $040), its scenes (title, SELECT, top scores: VRAM block lists),
their palettes and CHR lists, and the metasprite table at $8000 of bank $040 drawn with each
round's CHR and palette (one set per distinct sprite CHR/palette), plus the SELECT cursor.
The boot menu draws no sprites: its cursors are background blocks copied from the stage's
own screens (QueueScreenBlock), already in the menu's stage pictures.
music     the module's NSF (tools/makensf.py: the game's own sound driver) and, with --wav,
          one WAV per distinct track, rendered by running the driver (tools/musiclist.py's
          6502 interpreter, one call per frame) into a 2A03 model (two pulses, triangle, noise,
          DMC) at 44.1 kHz. Tracks the game requests are marked in the index.

Colours: the 64 RGB values of the NES/2C02 palette that the project's emulator (furb_cli,
Furbtendulator with its default NTSC settings) uses for its screenshots, so the PNGs can be
compared pixel for pixel with screenshots in wiki/images/. No game here turns on the VT09
"new palette" mode ($2010 bit 7: 12-bit colours), so every colour is an NES colour number.

The VT09 video model follows the hardware notes (docs/hardware.md) and the emulator the
project uses: 4bpp tiles (planes 0-1 and 2-3), the 16-bit video bus layout, the CHR bank
registers $2012-$2018/$201A/$4100, the extended background mode (BKEXTEN, $2010 bit 4: the
attribute bits pick a CHR page and every tile uses palette 0) and extended sprites (SPEXTEN,
bit 3: sprite attribute bits 2-4 pick a CHR page), and the palette RAM layout of 4bpp pixels
(colour bits 2-3 go to palette address bits 5-6).
"""
import argparse, binascii, hashlib, json, os, re, struct, sys, time, zipfile, zlib

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
sys.path.insert(0, HERE)
import vgpocket as vg

SHA1 = 'c59dab0e43d364f59eb3a138abb585bc54e5d674'
WHAT = ('palettes', 'stages', 'tiles', 'sprites', 'maps', 'music')

# NES colour numbers $00-$3F -> RGB, as furb_cli renders them (Furbtendulator's generated
# 2C02 NTSC palette, default settings). Read from furb_cli frame dumps (palette index and
# RGB of every pixel), so screenshots made with it match these values exactly.
NES_RGB = [
    (87, 87, 87), (0, 17, 132), (0, 0, 152), (55, 0, 136), (95, 0, 89), (111, 0, 20), (98, 0, 0), (65, 19, 0),
    (14, 43, 0), (0, 57, 0), (0, 63, 0), (0, 55, 17), (0, 39, 82), (0, 0, 0), (0, 0, 0), (0, 0, 0),
    (164, 164, 164), (0, 75, 221), (28, 43, 253), (121, 15, 236), (177, 2, 176), (203, 6, 86), (187, 38, 0), (144, 70, 0),
    (80, 104, 0), (0, 124, 0), (0, 133, 0), (0, 124, 61), (0, 103, 153), (0, 0, 0), (0, 0, 0), (0, 0, 0),
    (255, 255, 255), (0, 168, 255), (132, 135, 255), (212, 107, 255), (255, 92, 255), (255, 96, 190), (255, 122, 71), (248, 153, 0),
    (189, 192, 0), (78, 210, 0), (0, 222, 18), (0, 217, 134), (0, 195, 235), (64, 64, 64), (0, 0, 0), (0, 0, 0),
    (255, 255, 255), (170, 222, 255), (204, 209, 255), (237, 197, 255), (255, 192, 255), (255, 192, 234), (255, 202, 188), (255, 213, 158),
    (242, 236, 152), (196, 236, 143), (164, 242, 164), (144, 240, 203), (149, 232, 244), (179, 179, 179), (0, 0, 0), (0, 0, 0)]
TRANSPARENT = 64            # pixel value for "no pixel" in index images

# ---------------------------------------------------------------- PNG (deterministic, no Pillow needed)

def _chunk(t, d):
    return struct.pack('>I', len(d)) + t + d + struct.pack('>I', binascii.crc32(t + d) & 0xFFFFFFFF)

def write_png(path, w, h, px, scale=1):
    """px: w*h NES colour numbers (0-63) or TRANSPARENT; written as an indexed PNG"""
    if scale != 1:
        rows = []
        for y in range(h):
            r = []
            for v in px[y * w:(y + 1) * w]: r.extend([v] * scale)
            rows.extend([bytes(r)] * scale)
        w, h = w * scale, h * scale
    else:
        rows = [bytes(px[y * w:(y + 1) * w]) for y in range(h)]
    raw = b''.join(b'\0' + r for r in rows)
    plte = b''.join(bytes(c) for c in NES_RGB) + b'\0\0\0'
    trns = b'\xff' * 64 + b'\0'
    data = (b'\x89PNG\r\n\x1a\n' + _chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 3, 0, 0, 0)) +
            _chunk(b'PLTE', plte) + _chunk(b'tRNS', trns) + _chunk(b'IDAT', zlib.compress(raw, 9)) +
            _chunk(b'IEND', b''))
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'wb') as f: f.write(data)

def blit(dst, dw, src, sw, sh, x0, y0, opaque=False):
    dh = len(dst) // dw
    for y in range(sh):
        yy = y0 + y
        if not 0 <= yy < dh: continue
        for x in range(sw):
            v = src[y * sw + x]
            xx = x0 + x
            if 0 <= xx < dw and (opaque or v != TRANSPARENT): dst[yy * dw + xx] = v

def contact_sheet(items, cols=8, pad=2, bg=TRANSPARENT):
    """items: [(w, h, px)] -> (w, h, px), cells as large as the largest item"""
    if not items: return 0, 0, []
    cw = max(i[0] for i in items) + pad; ch = max(i[1] for i in items) + pad
    cols = min(cols, len(items)); rows = (len(items) + cols - 1) // cols
    W, H = cols * cw + pad, rows * ch + pad
    out = [bg] * (W * H)
    for k, (w, h, px) in enumerate(items):
        blit(out, W, px, w, h, pad + (k % cols) * cw, pad + (k // cols) * ch)
    return W, H, out

# ---------------------------------------------------------------- VT09 video model

VB0S_TABLE = (0, 1, 2, 0, 3, 4, 5, 0)

class Video:
    """CHR addressing and palette RAM of the VT09 picture unit, for one register setting.
    regs: $2012-$2017 values (list of 6); r2010, r2018, r201A, r4100, ctrl ($2000);
    comr7: MMC3-style CHR inversion ($8000 bit 7, only the shared engine uses those ports)."""
    def __init__(self, rom, r2010, regs, r2018=0, r201a=0, r4100=0, ctrl=0, comr7=False, palram=None):
        self.rom = rom; self.r2010 = r2010; self.regs = list(regs); self.r2018 = r2018
        self.r201a = r201a; self.r4100 = r4100; self.ctrl = ctrl; self.comr7 = comr7
        self.palram = palram or [0] * 256
        self.cache = {}

    def slot_reg(self, slot):
        """CHR register of 1 KB slot 0-7 of PPU $0000-$1FFF"""
        if self.comr7: slot ^= 4
        r = self.regs
        return (r[4] & ~1, r[4] | 1, r[5] & ~1, r[5] | 1, r[0], r[1], r[2], r[3])[slot] & 0xFF

    def page(self, reg, bpp4, ext, eva=0):
        """1 KB page of the CHR address space (of the half-size planes in 4bpp mode)"""
        a = 0xFF >> VB0S_TABLE[self.r201a & 7]
        o = (self.r201a & 0xF8) & ~a
        va21 = self.r4100 & 0x0F
        AND = 0x7FFF >> 1 if bpp4 else 0x7FFF
        if ext:
            return (((reg & a | o) << 3) | eva | va21 << 11) & AND
        return ((reg & a | o | ((self.r2018 >> 4) & 7) << 8) | va21 << 11) & AND

    def decode(self, page, t, bpp4):
        """8x8 colour values (0-15) of tile t of a page: list of 64"""
        v16 = bool(self.r2010 & 0x40)
        key = (page, t, bpp4, v16)
        c = self.cache.get(key)
        if c is not None: return c
        rom = self.rom
        out = [0] * 64
        if bpp4:
            base = ((page << 10) & 0x1FFFFF) * 2 + t * 32
            if v16:
                lo = rom[base:base + 32:2]; hi = rom[base + 1:base + 32:2]
            else:
                lo = rom[base:base + 16]; hi = rom[base + 16:base + 32]
        else:
            base = ((page << 10) & 0x3FFFFF) + t * 16
            lo = rom[base:base + 16]; hi = bytes(16)
        for y in range(8):
            a0, a1, b0, b1 = lo[y], lo[y + 8], hi[y], hi[y + 8]
            for x in range(8):
                s = 7 - x
                out[y * 8 + x] = ((a0 >> s) & 1) | ((a1 >> s) & 1) << 1 | ((b0 >> s) & 1) << 2 | ((b1 >> s) & 1) << 3
        self.cache[key] = out
        return out

    def rom_offset(self, page, t, bpp4):
        if bpp4: return ((page << 10) & 0x1FFFFF) * 2 + t * 32
        return ((page << 10) & 0x3FFFFF) + t * 16

    def colour(self, c, pal, sprite=False):
        """NES colour of colour value c (0-15) in palette pal (0-3)"""
        tc = (c & 3) | pal << 2 | (0x10 if sprite else 0) | (c >> 2) << 5
        if not tc & 0x63: tc = 0
        return self.palram[tc] & 0x3F

    # background
    def bg_tile(self, tile, attr):
        """(page, t, palette) of a background tile with attribute bits attr"""
        bpp4 = bool(self.r2010 & 0x02); ext = bool(self.r2010 & 0x10)
        pat = tile << 4 | (self.ctrl & 0x10) << 8
        slot = pat >> 10 & 7
        reg = self.slot_reg(slot)
        if ext:
            p = self.page(reg, bpp4, True, 4 if self.r2018 & 0x08 else 0) + attr
            return p, tile & 63, 0, bpp4
        return self.page(reg, bpp4, False), tile & 63, attr, bpp4

    def render_nametable(self, nt):
        """256x240 NES colour numbers of a 1 KB nametable (960 tiles + 64 attribute bytes)"""
        out = [0] * (256 * 240)
        for ty in range(30):
            for tx in range(32):
                tile = nt[ty * 32 + tx]
                ab = nt[0x3C0 + (ty >> 2) * 8 + (tx >> 2)]
                a = (ab >> (((ty >> 1) & 1) * 4 + ((tx >> 1) & 1) * 2)) & 3
                p, t, pal, bpp4 = self.bg_tile(tile, a)
                px = self.decode(p, t, bpp4)
                o = ty * 8 * 256 + tx * 8
                for y in range(8):
                    row = o + y * 256
                    for x in range(8):
                        out[row + x] = self.colour(px[y * 8 + x], pal)
        return out

    # sprites
    def sprite_tile(self, tile, attr, row16=0):
        """(page, t, bpp4) of a sprite tile (row16: 0 or 1, the half of an 8x16 sprite)"""
        bpp4 = bool(self.r2010 & 0x04); ext = bool(self.r2010 & 0x08)
        if self.ctrl & 0x20:
            pat = (tile & 0xFE) << 4 | (tile & 1) << 12 | row16 << 4
        else:
            pat = tile << 4 | (self.ctrl & 0x08) << 9
        slot = pat >> 10 & 7
        reg = self.slot_reg(slot)
        t = (pat >> 4) & 63
        if ext:
            return self.page(reg, bpp4, True) + ((attr >> 2) & 7), t, bpp4
        return self.page(reg, bpp4, False), t, bpp4

    def draw_sprite(self, dst, dw, x0, y0, tile, attr):
        """draw one hardware sprite (OAM tile and attribute) with its top-left at x0, y0"""
        tall = bool(self.ctrl & 0x20)
        hf, vf = attr & 0x40, attr & 0x80
        pal = attr & 3
        dh = len(dst) // dw
        for half in ((0, 1) if tall else (0,)):
            p, t, bpp4 = self.sprite_tile(tile, attr, half ^ (1 if (vf and tall) else 0))
            px = self.decode(p, t, bpp4)
            for y in range(8):
                sy = 7 - y if vf else y
                yy = y0 + half * 8 + y
                if not 0 <= yy < dh: continue
                for x in range(8):
                    c = px[sy * 8 + (7 - x if hf else x)]
                    xx = x0 + x
                    if c and 0 <= xx < dw: dst[yy * dw + xx] = self.colour(c, pal, True)

def dma_palette(buf):
    """palette RAM after the VT DMA of a 256-byte buffer to $3F00 ($3F00/$3F10 ... mirror)"""
    pal = [0] * 256
    for i, v in enumerate(buf[:256]):
        pal[i] = v
        if not i & 0x63: pal[i ^ 0x10] = v
    return pal

def swatch(colours, cols=16, cell=12):
    rows = (len(colours) + cols - 1) // cols
    W, H = cols * cell, rows * cell
    px = [TRANSPARENT] * (W * H)
    for k, c in enumerate(colours):
        x0, y0 = (k % cols) * cell, (k // cols) * cell
        for y in range(cell - 1):
            for x in range(cell - 1): px[(y0 + y) * W + x0 + x] = c & 0x3F
    return W, H, px

# ---------------------------------------------------------------- modules and the game template

def module_list():
    """[(name, title, games)] in src/modules.txt order"""
    import makensf
    order = [l.split()[0] for l in open(os.path.join(ROOT, 'src', 'modules.txt')) if l.strip()]
    mods = {m['name']: m for m in makensf.modules()}
    return [mods[n] for n in order if n in mods]

LOOKUP = re.compile(rb'\xa5(.)\x0a\xa8\xb9(..)\x85\x04\xb9..\x85\x05', re.S)
READ12 = re.compile(rb'\xb1\x04\x85(.)', re.S)
DRAWNT4 = re.compile(rb'(\x46\x06\x66\x07){4}\xa9(.)\x18\x65\x06', re.S)
DRAWNT = re.compile(rb'\xa5.\x18\x65.\x85\x06\xa5.\x69\x00\x85\x07(\x46\x06\x66\x07){3}\xa9(.)\x18\x65\x06', re.S)
GFX2010 = re.compile(rb'\xa5(.)\x29(.)\x09(.)\x05(.)\x85\1\x8d\x10\x20', re.S)    # LDA r2010 / AND / ORA / ORA rec / STA / STA $2010
CHRADD = re.compile(rb'\xa5(.)\x18\x69(.)\x0a\x18\x65(.)\x85\3', re.S)               # ext: LDA base / CLC / ADC #k / ASL / CLC / ADC bank
CHRADD16 = re.compile(rb'\xa5(.)\x18\x69(.)\x0a\x0a\x0a\x0a\x18\x65(.)\x85\3', re.S) # non-ext: ... ASL x4 ...
R2018 = re.compile(rb'\xa5(.)\x29\xf7\x05(.)\x85\1\x8d\x18\x20', re.S)
# DrawStageNametables: LDA StageLayout / AND #$03 / JSR JumpTableA / four words; each routine is a run of
# LDA #n / STA ScreenOffset / LDA #lo / STA $00 / LDA #hi / STA $01 / JSR DrawNametable, then RTS
LAYOUTS = re.compile(rb'\xa5.\x29\x03\x20..(.{8})', re.S)
LAYOUT_STEP = re.compile(rb'\xa9(.)\x85.\xa9(.)\x85\x00\xa9(.)\x85\x01\x20(..)', re.S)
# screens a stage record holds, by the layout field (bits 0-1 of byte 0): the loader of the first kernel
# build (Fire Fight, Road Works, the shared engine) draws 1, 2, 2 and 4 screens; the later build draws
# only the first screen of a layout 3 stage and leaves the other three in ROM as block sheets
LAYOUT_SCREENS = (1, 2, 2, 4)

def stage_layouts(rom, fixed):
    """{layout: [(screen offset, PPU address)]} as the module's DrawStageNametables draws them, or None"""
    for m in LAYOUTS.finditer(rom, fixed, fixed + 0x4000):
        out = {}
        for lay in range(4):
            a = m.group(1)[2 * lay] | m.group(1)[2 * lay + 1] << 8
            if not 0xC000 <= a <= 0xFFFF: break
            f = fixed + a - 0xC000; steps = []
            while True:
                st = LAYOUT_STEP.match(rom, f)
                if not st: break
                steps.append((st.group(1)[0], st.group(2)[0] | st.group(3)[0] << 8)); f = st.end()
            if not steps or rom[f] != 0x60 or len(set(o for o, _ in steps)) != len(steps): break
            out[lay] = steps
        if len(out) == 4: return out
    return None

def stage_screens(self, rec, first, file_of):
    """[(PPU address or None, screen number, file offset)] of a stage record: every screen its layout
    holds (LAYOUT_SCREENS), with the nametable the module's loader copies it to (None: this loader
    leaves the screen in ROM)"""
    lay = rec['layout'] & 3
    if not self.layouts:                    # loader not in the known form: only what every build draws
        return [(a, first + k, file_of(first + k)) for k, a in enumerate((0x2000, 0x2C00)[:2 if lay in (1, 2) else 1])]
    drawn = dict(self.layouts[lay])
    return [(drawn.get(k), first + k, file_of(first + k)) for k in range(max(LAYOUT_SCREENS[lay], max(drawn) + 1))]

class Template:
    """A program built on the JungleTac game template (40 stand-alone games and the boot menu):
    LoadStage reads a 12-byte stage record into $4A-$57 (layout, $2010 bits, CHR banks,
    $2018 bits, first screen, palette), DrawStageNametables copies 1 KB screens raw from ROM."""
    FIELDS = ('layout', 'gfx2010', 'b2', 'b3', 'chr0', 'chr1', 'hi2018', 'b7', 'screen', 'screen_hi', 'pal_lo', 'pal_hi')

    def __init__(self, rom, mod):
        self.rom = rom; self.mod = mod; self.name = mod['name']
        s, n = mod['start'], mod['size']
        self.start, self.size = s, n
        self.fixed = mod['fixed'][0] * 0x2000                  # file offset of CPU $C000
        if self.name == 'menu':
            self.game = None
            # ProMain: LDA #$0C / STA ChrBaseOffset ($F865); the menu's $2018/$201A/$4100 stay 0
            k = 0x7F866
            if rom[k - 1] != 0xA9: raise ValueError('menu: ChrBaseOffset store not found')
            self.chrbase, self.r2018, self.r201a, self.r4100 = rom[k], 0, 0, 0
        else:
            self.game = mod['games'][0]
            L = vg.launch(self.game)
            self.chrbase, self.r2018, self.r201a, self.r4100 = L['chrbase'], L['r2018'], L['r201A'], L['r4100']
        self.ok = self._find()

    def cpu_file(self, a):
        """file offset of a CPU address in the fixed banks ($C000-$FFFF), else None"""
        return self.fixed + a - 0xC000 if 0xC000 <= a <= 0xFFFF else None

    def _find(self):
        rom, s, n = self.rom, self.start, self.size
        lo, hi = (self.fixed, self.fixed + 0x4000)
        self.lookup = self.table = None
        for m in LOOKUP.finditer(rom, lo, hi):
            if len(READ12.findall(rom, m.end(), m.end() + 80)) < 12: continue
            t = m.group(2)[0] | m.group(2)[1] << 8
            if self.cpu_file(t) is not None:
                self.lookup, self.table = m.start(), self.cpu_file(t); break
        if self.table is None: self.why = 'no stage table'; return False
        seg = rom[self.lookup:self.lookup + 320]
        g = GFX2010.search(seg); a = CHRADD.findall(seg); b = CHRADD16.findall(seg); c = R2018.search(seg)
        if not (g and len(a) >= 2 and len(b) >= 2 and c):
            self.why = 'LoadStage not in the known form'; return False
        self.zp2010 = g.group(1)[0]
        self.and2010, self.ora2010 = g.group(2)[0], g.group(3)[0]
        self.add = [x[1][0] for x in a[:2]]; self.add16 = [x[1][0] for x in b[:2]]
        self.zpctrl = self.zp2010 - 0x0C                        # PPUCTRL_Shadow = $18 (+ shift)
        # the game's $2010 and PPUCTRL set-up: LDA #imm / STA shadow anywhere in the window
        def imms(zp):
            v = {}
            for b in self.mod['banks']:
                for k in range(b * 0x2000, b * 0x2000 + 0x2000 - 3):
                    if rom[k] == 0xA9 and rom[k + 2] == 0x85 and rom[k + 3] == zp:
                        v[rom[k + 1]] = v.get(rom[k + 1], 0) + 1
            return v
        v2010 = imms(self.zp2010)
        if len(v2010) != 1: self.why = '$2010 set-up not unique: %s' % v2010; return False
        self.init2010 = list(v2010)[0]
        self.ctrls = sorted(imms(self.zpctrl))
        if not self.ctrls or any(c & 0x10 for c in self.ctrls):
            self.why = 'background pattern table not at $0000'; return False
        m = DRAWNT.search(rom, lo, hi)
        if m: self.screen_bank, self.shifts = m.group(2)[0], 3
        else:
            m = DRAWNT4.search(rom, lo, hi)
            if not m: self.why = 'DrawNametable not found'; return False
            self.screen_bank, self.shifts = m.group(2)[0], 4
        self.records = self._records()
        self.layouts = stage_layouts(rom, self.fixed)
        return True

    def _records(self):
        rom = self.rom; out = []; first = None
        for k in range(64):
            w = self.table + 2 * k
            if first is not None and w >= first: break
            p = rom[w] | rom[w + 1] << 8
            f = self.cpu_file(p)
            if f is None or f + 12 > self.fixed + 0x4000: break
            rec = dict(zip(self.FIELDS, rom[f:f + 12]))
            if (rec['pal_lo'] | rec['pal_hi'] << 8) < 0x8000: break
            out.append((k, f, rec))
            first = f if first is None else min(first, f)
        return out

    def screen_file(self, scr):
        """DrawNametable: 8 KB bank screen_bank + scr >> 3 of the window, offset (scr & 7) * $400;
        in the four-shift form (Road Works, as the shared engine) bank + scr >> 4, offset
        (scr * 4 & $FF) * $100, which stays in the $8000 bank only for (scr & 15) < 8"""
        if self.shifts == 3:
            return self.start + ((self.screen_bank + (scr >> 3)) * 0x2000) % self.size + (scr & 7) * 0x400
        if (scr * 4 & 0xFF) >= 0x20: return None
        return self.start + ((self.screen_bank + (scr >> 4)) * 0x2000) % self.size + (scr * 4 & 0xFF) * 0x100

    def stage_setup(self, rec):
        """the registers and palette RAM LoadStage leaves (background part)"""
        r2010 = (self.init2010 & self.and2010) | self.ora2010 | rec['gfx2010']
        cb = []
        for k, key in enumerate(('chr0', 'chr1')):
            if r2010 & 0x10: cb.append((rec[key] + ((self.chrbase + self.add[k]) << 1)) & 0xFF)
            else: cb.append((rec[key] + ((self.chrbase + self.add16[k]) << 4)) & 0xFF)
        r2018 = (self.r2018 & 0xF7) | rec['hi2018']
        pal = self.cpu_file(rec['pal_lo'] | rec['pal_hi'] << 8)
        buf = [0x0E] * 0x40 + [0] * 0xC0
        d = self.rom[pal:pal + 128]
        for blk in range(4):
            for x in range(16):
                buf[blk * 0x20 + x] = d[blk * 32 + 2 * x]
                buf[0x80 + blk * 0x20 + x] = d[blk * 32 + 2 * x + 1]
        buf[8] = buf[0x10] = buf[0x18] = buf[0]
        v = Video(self.rom, r2010, [0, 0, 0, 0] + cb, r2018, self.r201a, self.r4100, self.ctrls[0], palram=dma_palette(buf))
        return v, pal, buf

    def screens(self, rec):
        """[(PPU address or None, screen number, file offset)]: the screens DrawStageNametables copies and,
        with address None, the further screens of a layout 3 stage that this kernel build leaves in ROM"""
        add = rec['screen_hi']
        f = lambda n: None if self.screen_file(n & 0xFF) is None else self.screen_file(n & 0xFF) + add
        return [(a, n & 0xFF, fo) for a, n, fo in stage_screens(self, rec, rec['screen'], f)]

class Engine:
    """The shared engine's own stage loader (bank $1E, LoadStage $C35C): 12-byte records from the
    table at $C001: layout, 3 bytes, CHR offset and size (16-byte tile units: MMC3 R0 = offset /
    64, R1 = (offset + size - 1) / 64, 2bpp tiles counted in 1 KB from file offset 0), first
    screen (bank $0D + n / 16, offset (n * 4 & $FF) * $100 + high byte), 16-byte palette for the
    background and the sprites."""
    def __init__(self, rom, mod):
        self.rom = rom; self.mod = mod; self.name = mod['name']
        self.start, self.size = mod['start'], mod['size']
        self.fixed = mod['fixed'][0] * 0x2000
        self.ok = self._find()

    def cpu_file(self, a):
        return self.fixed + a - 0xC000 if 0xC000 <= a <= 0xFFFF else None

    def _find(self):
        rom = self.rom
        # LDA StageNumber / ASL A / TAY / LDA $C001,Y ... in LoadStage, followed by 12 record reads
        for m in LOOKUP.finditer(rom, self.fixed, self.fixed + 0x4000):
            if len(READ12.findall(rom, m.end(), m.end() + 80)) >= 12:
                t = m.group(2)[0] | m.group(2)[1] << 8
                self.lookup, self.table = m.start(), self.cpu_file(t); break
        else:
            self.why = 'no stage table'; return False
        # DrawNametable: LDA #$0D / CLC / ADC $06 after four LSR/ROR pairs
        m = re.search(rb'(\x46\x06\x66\x07){4}\xa9(.)\x18\x65\x06', rom[self.fixed:self.fixed + 0x4000], re.S)
        if not m: self.why = 'DrawNametable not found'; return False
        self.screen_bank = m.group(2)[0]
        self.records = []
        first = None
        for k in range(64):
            w = self.table + 2 * k
            if first is not None and w >= first: break
            f = self.cpu_file(rom[w] | rom[w + 1] << 8)
            if f is None: break
            r = rom[f:f + 12]
            rec = dict(layout=r[0], b1=r[1], b2=r[2], b3=r[3], chroff=r[4] | r[5] << 8, chrsize=r[6] | r[7] << 8,
                       screen=r[8] | r[9] << 8, pal=r[10] | r[11] << 8)
            if self.cpu_file(rec['pal']) is None: break
            self.records.append((k, f, rec))
            first = f if first is None else min(first, f)
        self.layouts = stage_layouts(rom, self.fixed)
        return True

    def screen_file(self, n):
        lo, hi = n & 0xFF, n >> 8
        if (lo * 4 & 0xFF) >= 0x20: return None         # would be past $9FFF (the $A000 bank)
        return self.start + (self.screen_bank + (lo >> 4)) * 0x2000 + (lo * 4 & 0xFF) * 0x100 + hi

    def stage_setup(self, rec):
        r0 = (rec['chroff'] >> 6) & 0xFF
        r1 = ((rec['chroff'] + rec['chrsize'] - 1) >> 6) & 0xFF
        pal = self.cpu_file(rec['pal'])
        d = list(self.rom[pal:pal + 16])
        v = Video(self.rom, 0, [0, 0, 0, 0, r0, r1], 0, 0, 0, 0xA0, palram=dma_palette(d + d + [0] * 224))
        return v, pal, d

    def screens(self, rec):
        return stage_screens(self, rec, rec['screen'], self.screen_file)

# ---------------------------------------------------------------- sprite frames (DrawObject)

DRAWOBJ = re.compile(rb'\xbd..\x0a\xa8\xb9(..)\x85\x04\xb9..\x85\x05\x90.\xb9..\x85\x04\xb9..\x85\x05', re.S)
SPRITES = re.compile(rb'\xa0\x13\xb1\x04\x85\x06\xc8\xa6.\xb1\x04\x18(?:\x65.|\x6d..)\x9d..\xc8\xb1\x04\x18(?:\x65.|\x6d..)\x9d..\xc8'
                     rb'(?:\xa5.|\xad..)\x29\xf0\x18\x71\x04\x9d..\xc8(?:\xa5.|\xad..)\x29(.)([\x51\x11])\x04\x9d..\xc8', re.S)
CHRBANKS = re.compile(rb'\xa0\x00\xb1\x04\x85\x00\xc8\xb1\x04\x85\x01(?:\x46\x01\x66\x00){6}'
                      rb'\xa5(.)\x29\x08\xf0\x0b\xa5(.)\x0a\x18\x69(.)\x18\x65\x00\x85\x00', re.S)
OBJPAL = re.compile(rb'\xa2\x00\xa0\x02\x84\x03\xa4\x03\xb1\x04\x85\x00\xc8\xb1\x04\x85\x01\xc8\x84\x03', re.S)

class Frames:
    """The sprite frame tables of a template game (kernel DrawObject): ObjFrame indexes a table
    of 256 record pointers at a fixed CPU address in the object's frame bank ($8001 in most
    games). A record: +0 CHR word (tile units: SetObjectChrBanks puts word / 64 plus the game's
    CHR base in the sprite bank registers $2012-$2015), +2..+9 four sprite palette pointers
    (0 = leave that palette; 16 bytes, colour 0 unused), +$0A..+$11 hit box, +$13 piece count,
    then 4 bytes per piece: Y offset, X offset, tile, OAM attribute (DrawObjectSprites)."""
    def __init__(self, rom, mod, tmpl):
        self.rom = rom; self.mod = mod; self.t = tmpl; self.name = mod['name']
        self.fixed = mod['fixed'][0] * 0x2000
        self.ram_frames = {}                # bank: [(frame, RAM address)] of the last frames() call for it
        self.ok = self._find()

    def _find(self):
        rom = self.rom; fx = self.fixed
        m = DRAWOBJ.search(rom, fx, fx + 0x4000)
        s = SPRITES.search(rom, fx, fx + 0x4000)
        c = CHRBANKS.search(rom, fx, fx + 0x4000)
        p = OBJPAL.search(rom, fx, fx + 0x4000)
        if not (m and s and c and p): self.why = 'DrawObject not in the kernel form'; return False
        self.table = m.group(1)[0] | m.group(1)[1] << 8
        self.flagmask = s.group(1)[0]
        self.flagop = 'eor' if s.group(2) == b'\x51' else 'ora'     # attribute = record attr EOR/ORA (flags & mask)
        self.chradd = c.group(3)[0]
        self.drawobject = 0xC000 + m.start() - fx
        t = self.t
        self.r2010 = (t.init2010 & t.and2010) | t.ora2010
        # banks holding a frame table
        self.banks = []
        if self.table >= 0xC000:
            self.banks = [None]
        else:
            for b in self.mod['banks']:
                if b * 0x2000 in (fx, fx + 0x2000): continue
                fr = self.frames(b)
                if len(fr) >= 4 and fr[0][0] == 0: self.banks.append(b)
        if not self.banks: self.why = 'no frame table found'; return False
        return True

    def resolve(self, bank, a):
        """file offset of CPU address a with bank mapped at $8000"""
        if 0xC000 <= a <= 0xFFFF: return self.fixed + a - 0xC000
        if 0x8000 <= a < 0xA000 and bank is not None: return bank * 0x2000 + a - 0x8000
        return None

    def frames(self, bank):
        """[(frame, record file offset, record dict)] up to the end of the table (the first record).
        An entry that points into RAM ($0000-$07FF) is a frame record the game builds there at run
        time (the shared engine's score and status displays): it has no fixed picture, is kept in
        ram_frames[bank] and the table goes on after it."""
        rom = self.rom; out = []; first = None
        ram = self.ram_frames[bank] = []
        tf = self.resolve(bank, self.table)
        for k in range(256):
            w = tf + 2 * k
            if first is not None and w >= first: break
            a = rom[w] | rom[w + 1] << 8
            if a < 0x0800 and out: ram.append((k, a)); continue
            f = self.resolve(bank, a)
            if f is None: break
            n = rom[f + 0x13]
            end = f + 0x14 + 4 * n
            if not 1 <= n <= 64 or (end - 1) // 0x2000 != f // 0x2000: break
            pals = []
            bad = False
            for j in range(4):
                pa = rom[f + 2 + 2 * j] | rom[f + 3 + 2 * j] << 8
                if pa == 0: pals.append(None); continue
                pf = self.resolve(bank, pa)
                if pf is None and not 0xA000 <= pa < 0xC000: bad = True
                pals.append((pa, pf))
            if bad: break
            pieces = [tuple(rom[f + 0x14 + 4 * i:f + 0x18 + 4 * i]) for i in range(n)]
            out.append((k, f, dict(chr=rom[f] | rom[f + 1] << 8, pals=pals, pieces=pieces, cpu=a)))
            if 0x8000 <= a < 0xA000 or a >= 0xC000:
                if f > tf: first = f if first is None else min(first, f)
        return out

    def sprite_regs(self, word):
        """$2012-$2015 for a frame whose object has attribute bits 0 (first slot $1000, tiles as in the record)"""
        t = self.t
        if self.r2010 & 0x08: r = (word >> 6) + ((t.chrbase << 1) + self.chradd)
        else: r = (word >> 6) + (((t.chrbase << 1) + self.chradd) << 3)
        return [(r + k) & 0xFF for k in range(4)]

    ncolours = 16

    def palette_ram(self, pals, rom):
        """sprite part of palette RAM from the four palette pointers ([(cpu, file) or None])"""
        pr = [0] * 256
        known = []
        for j, p in enumerate(pals):
            if p is None or p[1] is None: known.append(False); continue
            d = rom[p[1]:p[1] + self.ncolours]
            for c in range(1, self.ncolours):
                pr[0x10 + 4 * j + (c & 3) + (c >> 2) * 0x20] = d[c]
            known.append(True)
        return pr, known

def render_frame(video, pieces, frame=None):
    """(w, h, px, origin) of a frame: pieces (y, x, tile, attr), offsets signed, OAM Y + 1 on screen;
    earlier pieces drawn on top (lower OAM index); frame: all pieces, for the bounding box"""
    tall = bool(video.ctrl & 0x20)
    hgt = 16 if tall else 8
    sy = lambda v: v - 256 if v >= 128 else v
    box = frame or pieces
    bys = [sy(p[0]) + 1 for p in box]; bxs = [sy(p[1]) for p in box]
    ys = [sy(p[0]) + 1 for p in pieces]; xs = [sy(p[1]) for p in pieces]
    x0, y0 = min(bxs), min(bys)
    W, H = max(bxs) + 8 - x0, max(bys) + hgt - y0
    px = [TRANSPARENT] * (W * H)
    for (y, x, tile, attr), yy, xx in reversed(list(zip(pieces, ys, xs))):
        video.draw_sprite(px, W, xx - x0, yy - y0, tile, attr)
    return W, H, px, (-x0, -y0)

class EngineFrames(Frames):
    """The shared engine's frame tables (same record format, kernel DrawObject at $F29F in bank
    $1F): SetObjectChrBanks puts word / 64 + $20 in MMC3 R2-R5 (1 KB 2bpp banks at PPU $1000,
    counted from file offset 0), SetObjectPalettes copies colours 1-3 of each palette."""
    ncolours = 4

    def _find(self):
        rom = self.rom; fx = self.fixed
        m = DRAWOBJ.search(rom, fx, fx + 0x4000)
        c = re.search(rb'(?:\x46\x01\x66\x00){6}\xa5\x00\x18\x69(.)\x85\x00', rom[fx:fx + 0x4000], re.S)
        s = re.search(rb'\xa0\x13\xb1\x04\x85\x06\xc8.{10,40}?\x29\xf0\x18\x71\x04\x9d..\xc8(?:\xa5.|\xad..)\x29(.)([\x51\x11])\x04', rom[fx:fx + 0x4000], re.S)
        if not (m and c and s): self.why = 'DrawObject not in the expected form'; return False
        self.table = m.group(1)[0] | m.group(1)[1] << 8
        self.chradd = c.group(1)[0]
        self.flagmask = s.group(1)[0]; self.flagop = 'eor' if s.group(2) == b'\x51' else 'ora'
        self.drawobject = 0xC000 + m.start() - fx
        self.r2010 = 0
        self.banks = [b for b in self.mod['banks'] if b * 0x2000 not in (fx, fx + 0x2000)
                      and len(self.frames(b)) >= 4 and self.frames(b)[0][0] == 0]
        if not self.banks: self.why = 'no frame table found'; return False
        return True

    def sprite_regs(self, word):
        r = (word >> 6) + self.chradd
        return [(r + k) & 0xFF for k in range(4)]

# ---------------------------------------------------------------- shared engine: frames per sub-game

SUBGAMES = ('Bandit Racer', 'Motor Rally', 'River Racing', 'Air War', 'Aero Engine', 'Butterfly Catch', 'Pipelines',
            'Bird Droppings', 'Go Ball', 'Spin Ball')
# StartSubGame: LDA SubGameNumber / AND #$0F / TAY / LDA SubGameBank,Y / STA BankA000Number / JSR MapRomA000 /
# LDA SubGameNumber / AND #$0F / JSR JumpTableA / entry words, then the bank table
STARTSUB = re.compile(rb'\xa5(.)\x29\x0f\xa8\xb9(..)\x85.\x20..\xa5\1\x29\x0f\x20(..)', re.S)
# a SpawnPauseObject entry: LDA #type / STA $00 / LDA #program bank / STA $04 / LDA #frame bank / STA $05 / LDA # / STA $01 / JSR
PAUSEREC = re.compile(rb'\xa9(.)\x85\x00\xa9(.)\x85\x04\xa9(.)\x85\x05\xa9(.)\x85\x01\x20', re.S)
# DrawSpriteByIndex: ASL A / TAY / LDA SpriteFrames,Y ... / JSR DrawSpriteRecord / RTS
SPRINDEX = re.compile(rb'\x0a\xa8\xb9..\x85\x04\xb9..\x85\x05\x90.\xb9..\x85\x04\xb9..\x85\x05\x20..\x60', re.S)
# DrawObjects: LDA ObjFrameBank,X / STA Bank8000Number / JSR MapRom8000 / JSR DrawObject
OBJBANK = re.compile(rb'\xbd..\x85(.)\x20(..)\x20(..)', re.S)
# SpawnPauseRecord: LDA $04 / STA ObjRecord+12 / LDA $05 / STA ObjRecord+13
OBJREC = re.compile(rb'\xa5\x04\x85(.)\xa5\x05\x85(.)', re.S)
# EVTActFun: LDA ObjAnimListLo,X / STA $04 / LDA ObjAnimListHi,X / STA $05 / LDA ObjAnimFrame,X / TAY / LDA ($04),Y
ANIMVARS = re.compile(rb'\xbd(..)\x85\x04\xbd(..)\x85\x05\xbd(..)\xa8\xb1\x04', re.S)
# Frames a sub-game draws with DrawSpriteByIndex from a number it works out (calls with LDA #frame are found
# in the code). ('var', address, steps): every LDA #n / STA address of the sub-game gives frames n .. n+steps-1;
# ('table', address, entries): the bytes of a table; ('range', first, last).
ENGINE_INDEX_FRAMES = {
    'Butterfly Catch': [
        ('var', 0x062B, 2, 'creature 1: ButterflyCatchSetFrame1 ($A83F) stores the base frame by direction in $062B, Animate1 ($A884) alternates $062C between it and the next; drawn at $A770 and $B675'),
        ('var', 0x063F, 2, 'creature 2: base frame in $063F ($AA18-$AA38), Animate2 ($AA3C); drawn at $A921 and $B6BD'),
        ('var', 0x0653, 2, 'creature 3: base frame in $0653 ($ABD2-$ABF2), Animate3 ($ABF6); drawn at $AADA and $B705'),
        ('var', 0x0667, 2, 'creature 4: base frame in $0667 ($AD8F-$ADAF), Animate4 ($ADB3); drawn at $AC96 and $B74D'),
        ('var', 0x067B, 2, 'creature 5: base frame in $067B ($AF4E-$AF6E), Animate5 ($AF72); drawn at $AE54 and $B795'),
        ('var', 0x06CB, 3, 'the net: ButterflyCatchSetNetFrame ($B1BA) stores the base frame by direction in $06CB, AnimateNet ($AFED) steps $06CC through three frames; drawn at $AFE9 and $B7B1'),
        ('range', 0x35, 0x3E, 'status digits: LDA #$35 / CLC / ADC digit at $B934, $B94D and $B966 (frames $3D and $3E are also drawn by number)')],
    'Bird Droppings': [
        ('table', 0xBB9B, 10, 'score digits: LDA $BB9B,Y / JSR DrawSpriteByIndex at $BB0E-$BB38, Y a decimal digit')],
}

class EngineSubGames:
    """Which sub-game of the shared engine shows which sprite frame, and with which sprite size, read from
    the code. The sub-game number picks a program bank and entry (StartSubGame). Sprite size: PPUCTRL bit 5
    of the value the sub-game stores in PpuCtrlCopy ($18), or the kernel's own value when it stores none.
    Frames: (1) objects: InitObject takes the program bank and the frame bank of an object from its spawn
    record; EVTCVTFun reads the object type table at $A001 of the program bank (type -> animation groups ->
    sets -> actions; an action record holds handler, ticks, frame count, four bytes and the frame list),
    and EVTActFun is the only code that sets an object's frame, from that list. The (program bank, frame
    bank) pair of a sub-game comes from its SpawnPauseObject entry and from the LDA #/STA pairs that fill
    spawn records in its code. (2) DrawSpriteByIndex calls in the sub-game's code, with the frame bank the
    sub-game maps at $8000.
    Two things an object handler does to its own animation are followed, because they reach frames the
    action record's count leaves out: a handler that stores ObjAnimFrame itself, with list bytes between
    the counted list and the handler (Go Ball's lives display: three frames, count 1), and a handler that
    stores the address of another frame list in ObjAnimListLo/Hi (Spin Ball's ball in its other modes)."""
    def __init__(self, rom, mod, F):
        self.rom = rom; self.mod = mod; self.F = F
        self.fixed = mod['fixed'][0] * 0x2000
        self.ok = self._find()

    def bank(self, b): return self.mod['start'] + b * 0x2000        # file offset of engine bank b (0-15)

    def _find(self):
        rom, fx = self.rom, self.fixed
        seg = rom[fx:fx + 0x4000]
        m = STARTSUB.search(seg)
        if not m: self.why = 'StartSubGame not in the known form'; return False
        tb = (m.group(2)[0] | m.group(2)[1] << 8) - 0xC000
        n = (tb - m.end()) // 2
        if n != len(SUBGAMES): self.why = 'StartSubGame: %d entries, %d expected' % (n, len(SUBGAMES)); return False
        self.main = [seg[m.end() + 2 * i] | seg[m.end() + 2 * i + 1] << 8 for i in range(n)]
        self.code = list(seg[tb:tb + n])
        subvar, jta = m.group(1), m.group(3)
        # sprite size
        self.ctrl_default = sorted(set(x.group(1)[0] for x in re.finditer(rb'\xa9(.)\x85\x18', seg, re.S)))
        self.ctrl = {}
        for b in sorted(set(self.code)):
            for x in re.finditer(rb'\xa9(.)\x85\x18', rom[self.bank(b):self.bank(b) + 0x2000], re.S):
                o = self.owner(b, 0xA000 + x.start())
                if o is not None: self.ctrl.setdefault(o, []).append((0xA000 + x.start(), x.group(1)[0]))
        # SpawnPauseObject
        self.pause = {}
        for x in re.finditer(re.escape(b'\xa5' + subvar + b'\x29\x0f\x20' + jta), seg, re.S):
            if x.start() == m.start() + 13: continue
            ws = [seg[x.end() + 2 * i] | seg[x.end() + 2 * i + 1] << 8 for i in range(n)]
            if not all(0xC000 <= w <= 0xFFFF for w in ws): continue
            ent = {}
            for i, w in enumerate(ws):
                q = PAUSEREC.match(seg, w - 0xC000)
                if q: ent[i] = tuple(g[0] for g in q.groups())
                elif seg[w - 0xC000] != 0x60: ent = None; break
            if ent: self.pause = ent; self.pause_table = 0xC000 + x.end(); break
        q = OBJREC.search(seg)
        if not q or not self.pause: self.why = 'SpawnPauseObject not in the known form'; return False
        r12, r13 = q.group(1), q.group(2)
        self.pairs = {}                         # sub-game: {(program bank, frame bank): [evidence]}
        for i, (ty, pro, fb, at) in self.pause.items():
            self.pairs.setdefault(i, {}).setdefault((pro, fb), []).append('SpawnPauseObject entry %d ($%04X): type $%02X' % (i, self.pause_table + 2 * i, ty))
        for b in sorted(set(self.code)):
            for x in re.finditer(rb'\xa9(.)' + re.escape(b'\x85' + r12) + rb'\xa9(.)' + re.escape(b'\x85' + r13), rom[self.bank(b):self.bank(b) + 0x2000], re.S):
                o = self.owner(b, 0xA000 + x.start())
                if o is not None:
                    self.pairs.setdefault(o, {}).setdefault((x.group(1)[0], x.group(2)[0]), []).append('spawn record filled at $%04X (bank $%02X)' % (0xA000 + x.start(), self.bank(b) >> 13))
        # DrawSpriteByIndex and the bank its callers map at $8000
        x = ANIMVARS.search(seg)
        self.animvars = x.groups() if x else None       # ObjAnimListLo, ObjAnimListHi, ObjAnimFrame
        x = SPRINDEX.search(seg); y = OBJBANK.search(seg)
        self.sprindex = 0xC000 + x.start() if x else None
        self.bank8000 = y.group(1) if y else None
        return True

    def ram_template(self, a):
        """[(sub-game, bank, CPU address, length)]: CopyMemory calls that fill RAM address a (LDA #/STA $04, $05: source; $02, $03: a; $06: length)"""
        out = []
        for b in sorted(set(self.code)):
            for x in re.finditer(rb'\xa9(.)\x85\x04\xa9(.)\x85\x05' + re.escape(bytes([0xA9, a & 0xFF, 0x85, 0x02, 0xA9, a >> 8, 0x85, 0x03])) + rb'\xa9(.)\x85\x06',
                                 self.rom[self.bank(b):self.bank(b) + 0x2000], re.S):
                out.append((self.owner(b, 0xA000 + x.start()), self.bank(b) >> 13, x.group(1)[0] | x.group(2)[0] << 8, x.group(3)[0]))
        return out

    def owner(self, b, a):
        """sub-game whose code holds address a of code bank b: the one with the nearest entry at or below a"""
        c = [(self.main[i], i) for i in range(len(self.main)) if self.code[i] == b and self.main[i] <= a]
        return max(c)[1] if c else None

    def region(self, i):
        """(file offset, CPU address, length) of sub-game i's code: from its entry to the next sub-game's entry in the bank"""
        nxt = [self.main[j] for j in range(len(self.main)) if self.code[j] == self.code[i] and self.main[j] > self.main[i]]
        end = min(nxt) if nxt else 0xC000
        return self.bank(self.code[i]) + self.main[i] - 0xA000, self.main[i], end - self.main[i]

    def size(self, i):
        """('8x8' | '8x16' | None, evidence)"""
        w = self.ctrl.get(i, [])
        vals = sorted(set(v for _, v in w))
        if len(set(v & 0x20 for v in vals)) == 1:
            return ('8x16' if vals[0] & 0x20 else '8x8',
                    'stores %s in PpuCtrlCopy at %s (bank $%02X)' % (', '.join('$%02X' % v for v in vals), ', '.join('$%04X' % a for a, _ in w), self.bank(self.code[i]) >> 13))
        if not w and len(set(v & 0x20 for v in self.ctrl_default)) == 1:
            return ('8x16' if self.ctrl_default[0] & 0x20 else '8x8',
                    'stores no value of its own in PpuCtrlCopy: keeps the kernel\'s %s (StateMajor0/3, fixed bank)' % ', '.join('$%02X' % v for v in self.ctrl_default))
        return None, 'PPUCTRL values %s: sprite size not settled' % ['$%02X' % v for v in vals]

    def object_types(self, b):
        """{type: {frame: [action record CPU addresses]}} of the object type table at $A001 of engine bank b"""
        rom = self.rom; base = self.bank(b)
        w = lambda a: rom[base + a - 0xA000] | rom[base + a - 0x9FFF] << 8
        def words(a):
            r = []; lim = None
            while (lim is None or a < lim) and len(r) < 128:
                v = w(a)
                if not 0xA000 <= v < 0xBFF8: break
                r.append(v)
                if v > a: lim = v if lim is None else min(lim, v)
                a += 2
            return r
        out = {}; recs = {}; bounds = set(self.main[i] for i in range(len(self.main)) if self.code[i] == b)
        for ti, t in enumerate(words(0xA001)):
            bounds.add(t)
            for g in words(t):
                bounds.add(g)
                for st in words(g):
                    bounds.add(st)
                    for rec in words(st):
                        n = rom[base + rec - 0xA000 + 3]
                        if not 1 <= n <= 64 or rec + 8 + n > 0xC000: continue
                        recs.setdefault(rec, set()).add(ti); bounds.update((rec, w(rec)))
        for rec, types in recs.items():
            n = rom[base + rec - 0xA000 + 3]; h = w(rec)
            fl = list(rom[base + rec - 0xA000 + 8:base + rec - 0xA000 + 8 + n])
            if self.animvars and 0xA000 <= h < 0xC000:
                end = min([x for x in bounds if x > h] or [0xC000])
                code = rom[base + h - 0xA000:base + end - 0xA000]
                lo, hi, pos = self.animvars
                # the handler picks the list position itself: the list runs on to the handler
                if rec + 8 + n < h <= rec + 8 + n + 16 and not any(rec + 8 + n <= x < h for x in bounds) and b'\x9d' + pos in code[:64]:
                    fl += list(rom[base + rec - 0xA000 + 8 + n:base + h - 0xA000])
                # the handler points the object at another list of the same length
                for x in re.finditer(rb'\xa9(.)\x9d' + re.escape(lo) + rb'\xa9(.)\x9d' + re.escape(hi), code, re.S):
                    a = x.group(1)[0] | x.group(2)[0] << 8
                    if 0xA000 <= a and a + n <= 0xC000: fl += list(rom[base + a - 0xA000:base + a - 0xA000 + n])
            for ti in types:
                for f in fl:
                    if f != 0xFF: out.setdefault(ti, {}).setdefault(f, []).append(rec)
        return out

    def uses(self, tables):
        """{(frame bank 0-15, frame): [(sub-game, evidence)]}; tables: {frame bank: frames in its table}.
        Also self.notes: things that could not be placed."""
        rom = self.rom; use = {}; self.notes = []
        def add(fb, f, i, why):
            if f < tables.get(fb, 0):
                use.setdefault((fb, f), [])
                if (i, why) not in use[(fb, f)]: use[(fb, f)].append((i, why))
                return True
            return False
        for i in range(len(self.main)):
            for (pro, fb), ev in sorted(self.pairs.get(i, {}).items()):
                for ty, fr in sorted(self.object_types(pro).items()):
                    for f in sorted(fr):
                        if not add(fb, f, i, 'object type %d of bank $%02X (animation at %s)' % (ty, self.bank(pro) >> 13, ', '.join('$%04X' % r for r in sorted(set(fr[f]))[:4]))):
                            self.notes.append('object type %d of bank $%02X lists frame %d, past the %d entries of frame bank $%02X (%s): not a frame of that bank' % (
                                ty, self.bank(pro) >> 13, f, tables.get(fb, 0), self.bank(fb) >> 13, SUBGAMES[i]))
            if self.sprindex is None: continue
            fo, cpu, n = self.region(i)
            seg = rom[fo:fo + n]
            call = bytes([0x20, self.sprindex & 0xFF, self.sprindex >> 8])
            calls = [x.start() for x in re.finditer(re.escape(call), seg)]
            if not calls: continue
            fbs = sorted(set(x.group(1)[0] for x in re.finditer(rb'\xa9(.)' + re.escape(b'\x85' + self.bank8000) + rb'\x20', seg, re.S))) if self.bank8000 else []
            if len(fbs) != 1:
                self.notes.append('%s calls DrawSpriteByIndex but maps frame banks %s at $8000: its frames are not placed' % (SUBGAMES[i], fbs)); continue
            fb = fbs[0]
            for c in calls:
                if c >= 2 and seg[c - 2] == 0xA9:
                    add(fb, seg[c - 1], i, 'LDA #$%02X / JSR DrawSpriteByIndex at $%04X (bank $%02X)' % (seg[c - 1], cpu + c - 2, self.bank(self.code[i]) >> 13))
            for kind, a, b, why in ENGINE_INDEX_FRAMES.get(SUBGAMES[i], []):
                if kind == 'var':
                    fr = sorted(set(x.group(1)[0] + k for x in re.finditer(rb'\xa9(.)' + re.escape(bytes([0x8D, a & 0xFF, a >> 8])), seg, re.S) for k in range(b)))
                elif kind == 'table':
                    fr = list(rom[self.bank(self.code[i]) + a - 0xA000:self.bank(self.code[i]) + a - 0xA000 + b])
                else:
                    fr = list(range(a, b + 1))
                for f in fr: add(fb, f, i, 'DrawSpriteByIndex: ' + why)
        return use

# ---------------------------------------------------------------- scrolling maps (LoadMap)

# LDA MapNumber / ASL / TAY / LDA tbl,Y / STA $04 / LDA tbl+1,Y / STA $05 / BCC / LDA tbl2,Y ... /
# LDY #0 / LDA ($04),Y / STA MapBank / INY / LDA ($04),Y / STA gfx / INY / LDA ($04),Y / STA $00
MAPLOAD = re.compile(rb'\xa5(.)\x0a\xa8\xb9(..)\x85\x04\xb9(..)\x85\x05\x90.\xb9(..)\x85\x04\xb9(..)\x85\x05'
                     rb'\xa0\x00\xb1\x04\x85(.)\xc8\xb1\x04\x85(.)\xc8\xb1\x04\x85\x00\xc8\xb1\x04\x85\x01'
                     rb'\xa5\6\x85(.)\x20(..)', re.S)
MAPHDR = re.compile(rb'\xa0\x00\xb1\x00\x85.(?:\xc8\xb1\x00\x85.){21}', re.S)

class MapSet:
    """The kernel's map scroller (LoadMap, docs/kernel.md "Map scroller"): map number $5C indexes a
    word table in the fixed bank; the 4-byte record gives the map bank, the $2010 graphics bits and
    the header address in that bank. Header: height and width in screens, bottom and right limits
    (metatiles), two CHR bank bytes, the $2018 bits, one byte, then the screen pointer table,
    the metatile table (5 bytes: top-left, top-right, bottom-left, bottom-right tile, attribute),
    the palette (64 words, as a stage palette), the screen info table and two more tables.
    A screen is 16 x 16 metatile numbers; GetMapMetatile finds a screen through the word at
    (row * width + column) * 2 (8-bit index) of the screen table. The shared engine's LoadMap
    ($C623, bank $1E) reads the same layout with a CHR offset and size in place of the CHR bytes
    (MMC3 R0 = offset / 64 + $40, R1 = (offset + size - 1) / 64 + $40) and a 16-byte palette."""
    def __init__(self, rom, mod, tmpl):
        self.rom = rom; self.mod = mod; self.t = tmpl; self.name = mod['name']
        self.engine = isinstance(tmpl, Engine)
        self.fixed = mod['fixed'][0] * 0x2000
        self.ok = self._find()

    def _find(self):
        rom, fx = self.rom, self.fixed
        m = MAPLOAD.search(rom, fx, fx + 0x4000)
        if not m: self.why = 'no LoadMap in the fixed banks'; return False
        self.loadmap = 0xC000 + m.start() - fx
        self.mapvar = m.group(1)[0]
        self.table = m.group(2)[0] | m.group(2)[1] << 8
        mr = m.group(9)[0] | m.group(9)[1] << 8              # MapRom8000
        f = self.cpu(mr)
        self.bank_shift = 1 if f is not None and rom[f + 2] == 0x4A else 0   # LDA Addr8000Bank / LSR A
        seg = rom[m.start():m.start() + 400]
        if not MAPHDR.search(seg): self.why = 'LoadMap header reads not in the known form'; return False
        if not self.engine:
            g = GFX2010.search(seg); a = CHRADD.findall(seg); b = CHRADD16.findall(seg); c = R2018.search(seg)
            if not (g and len(a) >= 2 and len(b) >= 2 and c):
                self.why = 'LoadMap graphics set-up not in the known form'; return False
            self.and2010, self.ora2010 = g.group(2)[0], g.group(3)[0]
            self.add = [x[1][0] for x in a[:2]]; self.add16 = [x[1][0] for x in b[:2]]
        return True

    def cpu(self, a):
        return self.fixed + a - 0xC000 if 0xC000 <= a <= 0xFFFF else None

    def bank_file(self, bank):
        """file offset of an 8 KB bank number as the module's bank register takes it"""
        if self.engine: return self.mod['start'] + (bank * 0x2000) % self.mod['size']
        return self.mod['start'] + ((bank >> self.bank_shift) * 0x2000) % self.mod['size']

    def resolver(self, bank, bank_a000=None):
        b8 = self.bank_file(bank)
        ba = None if bank_a000 is None else self.bank_file(bank_a000)
        def res(a):
            if 0x8000 <= a < 0xA000: return b8 + a - 0x8000
            if 0xA000 <= a < 0xC000 and ba is not None: return ba + a - 0xA000
            return self.cpu(a)
        return res

    def records(self):
        """[(map, record file offset, record bytes)] of the word table, up to the first record"""
        rom = self.rom; out = []; first = None
        for k in range(128):
            w = self.cpu(self.table + 2 * k)
            if w is None or (first is not None and w >= first): break
            p = rom[w] | rom[w + 1] << 8
            f = self.cpu(p)
            if f is None: break
            out.append((k, f, rom[f:f + 4]))
            first = f if first is None else min(first, f)
        return out

    def header(self, res, hdr):
        """decoded header, or a reason it is not a map"""
        rom = self.rom
        hf = res(hdr)
        if hf is None: return None, 'header address $%04X is not in the map bank' % hdr
        h = rom[hf:hf + 22]
        w = lambda i: h[i] | h[i + 1] << 8
        H, W = h[0], h[1]
        d = dict(file=hf, height=H, width=W, bottom=w(2), right=w(4), screens=w(10), metatiles=w(12), palette=w(14),
                 screen_info=w(16), word18=w(18), word20=w(20))
        if self.engine: d.update(chroff=w(6), chrsize=w(8))
        else: d.update(chr0=h[6], chr1=h[7], hi2018=h[8], byte9=h[9])
        if not (1 <= H and 1 <= W and H * W <= 128):
            return None, 'header at %s gives a %d x %d map' % (hexo(hf), H, W)
        for key in ('screens', 'metatiles', 'palette'):
            if res(d[key]) is None: return None, 'header at %s: %s address $%04X outside the map bank' % (hexo(hf), key, d[key])
        st = res(d['screens'])
        ptrs = []
        for s in range(H * W):
            o = (2 * s) & 0xFF
            p = rom[st + o] | rom[st + o + 1] << 8
            if res(p) is None:
                if s // W == 0: return None, 'header at %s: screen %d pointer $%04X outside the map bank' % (hexo(hf), s, p)
                # the screen table runs into other data: keep the whole screen rows before it
                d['rows_drawn'] = s // W
                d['rows_note'] = ('screen %d of the table (pointer $%04X) is not a screen: the table runs into the next one; '
                                  'screen rows %d-%d are not drawn' % (s, p, s // W, H - 1))
                ptrs = ptrs[:(s // W) * W]
                break
            ptrs.append(p)
        d['screen_ptrs'] = ptrs
        return d, None

    def setup(self, gfx, d, res):
        """Video and palette RAM as LoadMap leaves them"""
        rom = self.rom
        if self.engine:
            r0 = ((d['chroff'] >> 6) + 0x40) & 0xFF
            r1 = (((d['chroff'] + d['chrsize'] - 1) >> 6) + 0x40) & 0xFF
            pf = res(d['palette'])
            pd = list(rom[pf:pf + 16])
            return Video(rom, 0, [0, 0, 0, 0, r0, r1], 0, 0, 0, 0xA0, palram=dma_palette(pd + pd + [0] * 224)), pf
        t = self.t
        r2010 = (t.init2010 & self.and2010) | self.ora2010 | gfx
        cb = []
        for k, key in enumerate(('chr0', 'chr1')):
            if r2010 & 0x10: cb.append((d[key] + ((t.chrbase + self.add[k]) << 1)) & 0xFF)
            else: cb.append((d[key] + ((t.chrbase + self.add16[k]) << 4)) & 0xFF)
        r2018 = (t.r2018 & 0xF7) | d['hi2018']
        pf = res(d['palette'])
        buf = [0x0E] * 0x40 + [0] * 0xC0
        p = rom[pf:pf + 128]
        for blk in range(4):
            for x in range(16):
                buf[blk * 0x20 + x] = p[blk * 32 + 2 * x]
                buf[0x80 + blk * 0x20 + x] = p[blk * 32 + 2 * x + 1]
        buf[8] = buf[0x10] = buf[0x18] = buf[0]
        return Video(rom, r2010, [0, 0, 0, 0] + cb, r2018, t.r201a, t.r4100, t.ctrls[0], palram=dma_palette(buf)), pf

    def attr_tables(self):
        """SetMetatileAttribute's OR and AND tables (16 bytes each, quadrant * 4 + attribute):
        the attribute a metatile gets is read back from what they write"""
        return None

def render_map(video, rom, d, res, screens=None, rows=None):
    """(w, h, px, metatiles used) of a whole map: every screen of the screen table, 16 x 16 metatiles,
    each 2 x 2 tiles with the palette of its attribute byte (bits 0-1)"""
    H, W = d['height'], d['width']
    screens = screens or d['screen_ptrs']
    mt = res(d['metatiles'])
    PW, PH = W * 256, H * 256 if rows is None else rows * 16
    px = [0] * (PW * PH)
    cache = {}; used = set(); attrs = set()
    for s, sp in enumerate(screens):
        sr, sc = divmod(s, W)
        sf = res(sp)
        for mr in range(16):
            if rows is not None and sr * 16 + mr >= rows: break
            for mc in range(16):
                n = rom[sf + mr * 16 + mc]
                blk = cache.get(n)
                if blk is None:
                    rf = mt + 5 * n
                    rec = rom[rf:rf + 5]
                    a = rec[4] & 3; attrs.add(rec[4])
                    blk = [[0] * 16 for _ in range(16)]
                    for q in range(4):
                        pg, t, pal, b4 = video.bg_tile(rec[q], a)
                        tp = video.decode(pg, t, b4)
                        ox, oy = (q & 1) * 8, (q >> 1) * 8
                        for y in range(8):
                            row = blk[oy + y]
                            for x in range(8): row[ox + x] = video.colour(tp[y * 8 + x], pal)
                    cache[n] = blk
                used.add(n)
                y0 = (sr * 16 + mr) * 16; x0 = sc * 256 + mc * 16
                for y in range(16):
                    o = (y0 + y) * PW + x0
                    px[o:o + 16] = blk[y]
    return PW, PH, px, used, attrs

# maps of the shared engine: sub-game, its bank at $A000 (SubGameBank, $C2F3) and where the map number comes from
ENGINE_MAPS = {0: ('Bandit Racer', 1, 'map from the table at $AE36 (bank $11)'), 1: ('Bandit Racer', 1, 'map from the table at $AE36 (bank $11)'),
               2: ('Bandit Racer', 1, 'map from the table at $AE36 (bank $11)'), 3: ('Bandit Racer', 1, 'map from the table at $AE36 (bank $11)'),
               4: ('River Racing', 4, 'map = level $060E + 4 ($A6C5, bank $14)'), 5: ('River Racing', 4, 'map = level $060E + 4 ($A6C5, bank $14)'),
               6: ('River Racing', 4, 'map = level $060E + 4 ($A6C5, bank $14)'), 7: ('River Racing', 4, 'map = level $060E + 4 ($A6C5, bank $14)'),
               8: ('Air War', 5, 'LDA #$08 / STA $58 in AirWarInitScreen ($A0A2, bank $15)'),
               9: ('Aero Engine', 6, 'LDA #$09 / STA $58 in AeroEngineInitScreen ($A3A8, bank $16)'),
               10: ('Pipelines', 9, 'PipelinesGetMapNumber ($A98F, bank $19): $0A-$0D by level'), 11: ('Pipelines', 9, 'PipelinesGetMapNumber ($A98F, bank $19)'),
               12: ('Pipelines', 9, 'PipelinesGetMapNumber ($A98F, bank $19)'), 13: ('Pipelines', 9, 'PipelinesGetMapNumber ($A98F, bank $19)'),
               14: ('Spin Ball', 11, 'map = $0601 + $0E ($A983, bank $1B)'), 15: ('Spin Ball', 11, 'map = $0601 + $0E ($A983, bank $1B)'),
               16: ('Spin Ball', 11, 'map = $0601 + $0E ($A983, bank $1B)'), 17: ('Spin Ball', 11, 'map = $0601 + $0E ($A983, bank $1B)')}
# what loads each kernel map (from the game code), and maps no code loads
MAP_USE = {
    'g13_leap': {0: 'the only map: LoadMap from $B609 (bank $097)'},
    'g14_sky_fighter': {0: 'StartStage ($C0D4): stages 2 and up', 1: 'StartStage: stage 1', 2: 'StartStage: stage 0'},
    'g15_road_race': {0: 'LoadSceneMap ($C2C5): scene 3 (scene map table $CCBA)', 1: 'LoadSceneMap: scene 1', 2: 'LoadSceneMap: scene 2', 3: 'LoadSceneMap: scenes 4 and up'},
    'g48_rainbows': {0: 'unused: the routine that would load it ($E4BB, JSR LoadMap) has no caller; the bank is never mapped'},
}
# extra map data the records do not reach
MAP_EXTRA = {
    # Paddle Ball's record ($C473) names bank 0, but the map (the same bytes as Rainbows' map) is in bank 1
    'g17_paddle_ball': [dict(map=0, bank=1, why='unused: the record at $C473 names bank 0 (not a map there) and nothing calls the loader ($E4BB); '
                             'the map in the kernel format is in bank 1 ($8001), byte for byte as Rainbows\' map, and is drawn from there with the record\'s graphics bits')],
}
# maps whose CHR banks do not hold their tiles: drawn as LoadMap would set them up, under a name that says so
MAP_UNVERIFIED = {
    'g48_rainbows': {0: 'never loaded, so never seen; the header\'s CHR bytes ($00, $FF) with the game\'s CHR base select pages whose tiles do not fit '
                        'the metatiles (the picture is broken up), so the graphics this map was made for are not known'},
    'g17_paddle_ball': {0: 'never loaded, so never seen; drawn with the record\'s graphics bits and the header\'s CHR bytes ($00, $FF) on Paddle Ball\'s '
                           'CHR base, whose pages do not hold tiles that fit the metatiles; the graphics this map was made for are not known'},
}
# map screens no screen table lists: module: [(map, CPU address in the map bank, note)]
MAP_LOOSE_SCREENS = {
    'g13_leap': [(0, 0x8AEB, 'a map screen at $8AEB in bank $094, just before the first listed screen; no pointer leads to it (metatiles 0-17, which no listed screen uses)')],
}

def extract_maps(rom, mod, t, d, png, files, sheets):
    out = dict(maps=[])
    if t is None:
        out['skipped'] = 'no stage loader / map loader decoded for this module'; return out
    M = MapSet(rom, mod, t)
    if not M.ok:
        out['skipped'] = 'no map scroller: %s' % M.why; return out
    out.update(loadmap='$%04X' % M.loadmap, table='$%04X' % M.table, map_variable='$%02X' % M.mapvar,
               bank_register='bank byte >> 1' if M.bank_shift else 'bank byte as is',
               note=('Each map is drawn whole, as GetMapMetatile reads it: map pixel (x, y) is screen (y / 256, x / 256) of the screen table, '
                     'metatile ((y / 16) & 15, (x / 16) & 15). The nametable is 30 tiles high, so the screen shows 240 of the 256 rows of a map '
                     'screen at a time; in a one-screen-high map metatile row 15 never comes into view.'))
    name = mod['name']
    extra = {e['map']: e for e in MAP_EXTRA.get(name, [])}
    recs = M.records()
    if not recs:
        out['skipped'] = ('LoadMap ($%04X) is linked, but its map table at $%04X holds no map record (the first word, $%04X, is not an address '
                          'in the fixed bank: the table address holds other code or data)' % (M.loadmap, M.table, rom[M.cpu(M.table)] | rom[M.cpu(M.table) + 1] << 8))
        return out
    for k, f, r in recs:
        bank, gfx, hdr = r[0], r[1], r[2] | r[3] << 8
        e = dict(map=k, record=hexo(f), record_bytes=['$%02X' % x for x in r])
        abank = ENGINE_MAPS[k][1] if M.engine and k in ENGINE_MAPS else None
        res = M.resolver(bank, abank)
        hd, why = M.header(res, hdr)
        if hd is None and k in extra:
            ex = extra[k]
            e['record_problem'] = why
            bank = ex['bank']; res = M.resolver(bank, abank); hd, why = M.header(res, hdr)
            e['use'] = ex['why']
        if hd is None:
            # Pipelines maps 11-13: the screen tables run into the next table; keep the screens the table holds
            e['not_a_map'] = why
            out.setdefault('not_maps', []).append(e)
            continue
        if M.engine and k in ENGINE_MAPS:
            e['sub_game'] = ENGINE_MAPS[k][0]; e['use'] = ENGINE_MAPS[k][2]
        elif 'use' not in e:
            e['use'] = MAP_USE.get(name, {}).get(k, 'loaded by the game')
        v, pf = M.setup(gfx, hd, res)
        e.update(bank=bank, header=hexo(hd['file']), size_screens=dict(high=hd['height'], wide=hd['width']),
                 limits=dict(bottom=hd['bottom'], right=hd['right']), screen_table=hexo(res(hd['screens'])),
                 metatile_table=hexo(res(hd['metatiles'])), palette=hexo(pf),
                 screens=[hexo(res(p)) for p in hd['screen_ptrs']])
        if M.engine:
            e.update(chr_offset='$%04X' % hd['chroff'], chr_size='$%04X' % hd['chrsize'], mmc3_r0='$%02X' % v.regs[4], mmc3_r1='$%02X' % v.regs[5])
        else:
            e.update(registers=dict(r2010='$%02X' % v.r2010, r2016='$%02X' % v.regs[4], r2017='$%02X' % v.regs[5], r2018='$%02X' % v.r2018,
                                    r201A='$%02X' % v.r201a, r4100='$%02X' % v.r4100, ppuctrl='$%02X' % v.ctrl))
        if 'rows_drawn' in hd: e['partial'] = hd['rows_note']
        W, H, px, used, attrs = render_map(v, rom, hd, res, rows=hd['rows_drawn'] * 16 if 'rows_drawn' in hd else None)
        bad = MAP_UNVERIFIED.get(name, {}).get(k)
        rel = 'maps/map_%02d%s.png' % (k, '_tiles_unknown' if bad else '')
        if bad: e['graphics_not_verified'] = bad
        png(rel, W, H, px)
        e['png'] = rel; e['pixels'] = [W, H]
        e['metatiles_used'] = len(used); e['attribute_values'] = sorted(attrs)
        # palette swatch
        if M.engine:
            cols = [v.palram[i] & 0x3F for i in range(16)]
            w_, h_, sp = swatch(cols, 4)
        else:
            pals = [[v.palram[(c & 3) | p << 2 | (c >> 2) << 5] & 0x3F for c in range(16)] for p in range(4)]
            cols = [c for p_ in pals for c in p_]
            w_, h_, sp = swatch(cols, 16)
        png('palettes/map_%02d.png' % k, w_, h_, sp)
        write_json(os.path.join(d, 'palettes/map_%02d.json' % k), dict(source=hexo(pf), colours=cols)); files.append('palettes/map_%02d.json' % k)
        e['palette_png'] = 'palettes/map_%02d.png' % k
        if sheets is not None:
            mt = res(hd['metatiles'])
            for n in sorted(used):
                rec = rom[mt + 5 * n:mt + 5 * n + 5]
                for q in range(4):
                    p_, t_, pl, b4 = v.bg_tile(rec[q], rec[4] & 3)
                    sheets.use(v, p_, t_, b4, pl, False, ('map', k), 'background')
        out['maps'].append(e)
        for mk, cpu, note in MAP_LOOSE_SCREENS.get(name, []):
            if mk != k: continue
            fo = res(cpu)
            one = dict(hd, height=1, width=1, screen_ptrs=[cpu])
            W, H, px, used, attrs = render_map(v, rom, one, res)
            rel = 'maps/map_%02d_unlisted_%04X.png' % (k, cpu)
            png(rel, W, H, px)
            e.setdefault('unlisted_screens', []).append(dict(rom=hexo(fo), png=rel, note=note, metatiles_used=sorted(used)))
    return out

# ---------------------------------------------------------------- Earth'sstarfighter (its own engine)

ESF_ROUNDS = re.compile(rb'\xa6(.)\xbd(..)\x85(.)\xa5\1\x0a\xa8' + rb'\xb9(..)\x85.\xb9..\x85.' * 5 + rb'\x60', re.S)
# CHR registers the game's lists never write ($2013-$2015, $2017): they keep what the boot menu
# leaves when it starts the game (read from the emulator's registers in the title, select and play)
ESF_MENU_CHR = {1: 0x05, 2: 0x06, 3: 0x07, 5: 0x02, 0: 0x04}

class Starfighter:
    """Earth'sstarfighter's own engine (banks $040-$05F; the bank at $8000 is the 8 KB bank number
    relative to the module). Rounds: LoadRoundPointers ($C000) reads, by round, the bank (table
    $8F55 in bank $040) and five pointers in that bank: map size and screen list, the screen data
    (256 bytes a screen: 15 rows of 16 metatile numbers), the metatiles (5 bytes: top-left,
    top-right, bottom-left, bottom-right tile, attribute byte holding the palette of each corner of
    an attribute cell), a CHR list and a palette. Scenes (title, SELECT, top scores) are drawn by
    DrawVramBlockList from the lists at $8F3D (bank from $8F29), with the CHR lists at $8F45 and
    palettes at $8F4D. CHR lists are (register, bank) pairs, bank + 2 * the CHR base to $2016,
    $2017, $2012-$2015, ending with $FF ($2018 bit 3 set) or $FE (cleared). Palettes: backdrop
    word, then words for the entries $01-$0F, $20-$2F, $40-$4F, $60-$6F and (from byte $82)
    $11-$1F, $30-$3F, $50-$5F, $70-$7F; low bytes to the buffer $0300, high bytes to $0380, sent by
    the VT palette DMA. Sprites: DrawMetasprite ($FAEE) reads MetaspriteTable at $8000 of the bank
    mapped there: records Y, tile, attribute, X (signed offsets), $80 ends."""
    SCENES = ('title', 'SELECT menu', 'title (again, as scene 0)', 'top scores')

    def __init__(self, rom, mod):
        self.rom = rom; self.mod = mod
        self.start = mod['start']; self.fixed = mod['fixed'][0] * 0x2000
        L = vg.launch(mod['games'][0])
        self.chrbase, self.r2018 = L['chrbase'], L['r2018']
        self.ok = self._find()

    def bank(self, n): return self.start + (n * 0x2000) % self.mod['size']
    def at(self, bank, a): return self.bank(bank) + a - 0x8000 if 0x8000 <= a < 0xA000 else (self.fixed + a - 0xC000 if a >= 0xC000 else None)
    def word(self, f): return self.rom[f] | self.rom[f + 1] << 8

    def _find(self):
        rom, fx = self.rom, self.fixed
        m = ESF_ROUNDS.search(rom, fx, fx + 0x4000)
        g = re.search(rb'\xa9(.)\x8d\x10\x20', rom[fx:fx + 0x4000], re.S)
        if not (m and g): self.why = 'LoadRoundPointers / $2010 set-up not found'; return False
        self.r2010 = g.group(1)[0]
        w = lambda b: b[0] | b[1] << 8
        self.t_bank = w(m.group(2)); self.t_map, self.t_rows, self.t_mt, self.t_chr, self.t_pal = [w(m.group(k)) for k in range(4, 9)]
        self.nrounds = (self.t_map - self.t_bank)
        # scene tables, read by the scene runner ($DE5E-$DED3): LDA tbl,Y
        self.t_scene = {}
        for key, a in (('bank', 0x8F29), ('setup', 0x8F2D), ('run', 0x8F35), ('screens', 0x8F3D), ('chr', 0x8F45), ('pal', 0x8F4D)):
            if rom.find(bytes([0xB9, a & 0xFF, a >> 8]), fx, fx + 0x4000) < 0: self.why = 'scene table $%04X not read in the known form' % a; return False
            self.t_scene[key] = a
        self.nscenes = self.t_scene['setup'] - self.t_scene['bank']
        return True

    def chr_list(self, bank, a, regs, r2018):
        """apply a CHR list: (regs $2012-$2017, $2018, [(register, value)])"""
        regs = list(regs); f = self.at(bank, a); out = []
        tab = (4, 5, 0, 1, 2, 3)                          # $2016, $2017, $2012-$2015
        for k in range(0, 64, 2):
            r = self.rom[f + k]
            if r == 0xFF: return regs, r2018 | 0x08, out, 'FF'
            if r == 0xFE: return regs, r2018 & 0xF7, out, 'FE'
            v = (self.rom[f + k + 1] + 2 * self.chrbase) & 0xFF
            regs[tab[r]] = v; out.append((0x2012 + tab[r], v))
        raise ValueError('CHR list without end')

    def palette(self, bank, a):
        d = self.rom[self.at(bank, a):self.at(bank, a) + 0x102]
        buf = [0] * 256
        buf[0] = buf[0x10] = d[0]; buf[0x80] = buf[0x90] = d[1]
        o = 2
        for base in ((0x01, 0x20, 0x40, 0x60), (0x11, 0x30, 0x50, 0x70)):
            if base[0] == 0x11: o = 0x82
            for b in base:
                for e in range(b, (b & 0xF0) + 16):
                    buf[e] = d[o]; buf[e + 0x80] = d[o + 1]; o += 2
        return buf

    def video(self, regs, r2018, palbuf, ctrl):
        return Video(self.rom, self.r2010, regs, r2018, 0, 0, ctrl, palram=dma_palette(palbuf))

    def rounds(self):
        b0 = 0
        out = []
        for r in range(self.nrounds):
            bk = self.rom[self.at(b0, self.t_bank) + r]
            p = [self.word(self.at(b0, t) + 2 * r) for t in (self.t_map, self.t_rows, self.t_mt, self.t_chr, self.t_pal)]
            out.append(dict(round=r, bank=bk, map=p[0], rows=p[1], metatiles=p[2], chr=p[3], pal=p[4]))
        return out

    def scenes(self):
        out = []
        for s in range(self.nscenes):
            bk = self.rom[self.at(0, self.t_scene['bank']) + s]
            p = {k: self.word(self.at(0, self.t_scene[k]) + 2 * s) for k in ('setup', 'screens', 'chr', 'pal')}
            sf = self.at(bk, p['setup'])
            ctrl = self.rom[sf + 6] if self.rom[sf:sf + 5] == b'\xa9\x04\x8d\x00\x05' and self.rom[sf + 5] == 0xA9 else None
            out.append(dict(scene=s, bank=bk, ctrl=ctrl, **p))
        return out

    def blocks(self, bank, a):
        """DrawVramBlockList: [(source CPU address, PPU address, length)] until $FF"""
        f = self.at(bank, a); out = []
        while self.rom[f] != 0xFF:
            src, ppu, n = self.word(f + 1), self.word(f + 3), self.word(f + 5) + 1
            out.append((src, ppu, n)); f += 7
        return out

    def render_round_map(self, v, rd):
        rom = self.rom; bk = rd['bank']
        mf = self.at(bk, rd['map']); W, H = rom[mf], rom[mf + 1]
        lst = rom[mf + 2:mf + 2 + W * H]
        mt = self.at(bk, rd['metatiles'])
        PW, PH = W * 256, H * 240
        px = [0] * (PW * PH); used = set(); cache = {}
        for s in range(W * H):
            sy, sx = divmod(s, W)
            for r in range(15):
                rowp = (rd['rows'] + r * 16) & 0xFFFF
                rowf = self.at(bk, (rowp + (lst[s] << 8)) & 0xFFFF)
                for c in range(16):
                    n = rom[rowf + c]
                    key = (n, (c & 1) * 2 + (r & 1) * 4)
                    blk = cache.get(key)
                    if blk is None:
                        rec = rom[mt + 5 * n:mt + 5 * n + 5]
                        a = (rec[4] >> key[1]) & 3
                        blk = [[0] * 16 for _ in range(16)]
                        for q in range(4):
                            pg, t, pal, b4 = v.bg_tile(rec[q], a)
                            tp = v.decode(pg, t, b4)
                            for y in range(8):
                                for x in range(8): blk[(q >> 1) * 8 + y][(q & 1) * 8 + x] = v.colour(tp[y * 8 + x], pal)
                        cache[key] = blk
                    used.add(n)
                    y0 = sy * 240 + r * 16; x0 = sx * 256 + c * 16
                    for y in range(16):
                        o = (y0 + y) * PW + x0
                        px[o:o + 16] = blk[y]
        return PW, PH, px, W, H, list(lst), used

    def metasprites(self, bank):
        """[(number, record file offset or None, CPU address, pieces (y, x, tile, attr))] of the table at $8000 of a bank"""
        rom = self.rom; tf = self.bank(bank); out = []; first = None
        for k in range(256):
            w = tf + 2 * k
            if first is not None and w >= first: break
            a = self.word(w)
            f = self.at(bank, a)
            pieces = []
            if f is not None:
                while rom[f] != 0x80 and len(pieces) < 64:
                    y, t, at, x = rom[f:f + 4]; pieces.append((y, x, t, at)); f += 4
                first = min(first, self.at(bank, a)) if first is not None else self.at(bank, a)
            out.append((k, self.at(bank, a), a, pieces))
        return out

def extract_starfighter(rom, mod, d, what, png, files, sheets):
    S = Starfighter(rom, mod)
    out = {}
    if not S.ok: out['skipped'] = S.why; return out
    menu_regs = [ESF_MENU_CHR[0], ESF_MENU_CHR[1], ESF_MENU_CHR[2], ESF_MENU_CHR[3], 0, ESF_MENU_CHR[5]]
    note = ("CHR registers $2013-$2015 and $2017 are never written by the game: they keep $05, $06, $07 and $02, the values the boot "
            "menu leaves (seen in the emulator); $2012 keeps $04 until a list sets it. Colours from the VT palette RAM as the palette "
            "DMA fills it ($3F10 also lands on $3F00). Background: extended mode ($2010 = $%02X): every tile uses palette 0 and the "
            "attribute bits pick the CHR page." % S.r2010)
    out['note'] = note
    contexts = []                                         # (name, video) for the sprite sets
    # ---- rounds: maps, palettes
    rl = []
    for rd in S.rounds():
        regs, r2018, wr, end = S.chr_list(rd['bank'], rd['chr'], menu_regs, S.r2018)
        regs[4] = regs[4]
        buf = S.palette(rd['bank'], rd['pal'])
        v = S.video(regs, r2018, buf, 0x89)
        e = dict(round=rd['round'], bank='$%03X' % (0x40 + rd['bank']), map_data=hexo(S.at(rd['bank'], rd['map'])), screen_data='$%04X' % rd['rows'],
                 metatiles=hexo(S.at(rd['bank'], rd['metatiles'])), chr_list=hexo(S.at(rd['bank'], rd['chr'])), chr_writes=['$%04X = $%02X' % x for x in wr] + ['$2018 bit 3 ' + ('set' if end == 'FF' else 'clear')],
                 palette=hexo(S.at(rd['bank'], rd['pal'])),
                 registers=dict(r2010='$%02X' % S.r2010, chr=['$%02X' % x for x in regs], r2018='$%02X' % r2018, ppuctrl='$89'))
        if 'maps' in what:
            PW, PH, px, W, H, lst, used = S.render_round_map(v, rd)
            rel = 'maps/round_%d.png' % rd['round']; png(rel, PW, PH, px)
            e.update(png=rel, size_screens=dict(wide=W, high=H), screen_list=lst, metatiles_used=len(used), pixels=[PW, PH],
                     start='the round starts at the bottom: scroll Y $1EF0 (InitRoundVariables), screen %d, and scrolls up' % (0x1EF0 // 240),
                     hud='the play area is the top 216 lines: from there the timer IRQ shows the cleared nametable $2C00, and the score and lives are sprites (metasprite 41, built in RAM at $0700)')
            if sheets is not None:
                mt = S.at(rd['bank'], rd['metatiles'])
                for n in sorted(used):
                    rec = rom[mt + 5 * n:mt + 5 * n + 5]
                    for q in range(4):
                        for sh in (0, 2, 4, 6):
                            p_, t_, pl, b4 = v.bg_tile(rec[q], (rec[4] >> sh) & 3)
                            sheets.use(v, p_, t_, b4, pl, False, ('round', rd['round']), 'background')
        if 'palettes' in what:
            pals = [[v.palram[(c & 3) | p << 2 | (c >> 2) << 5] & 0x3F for c in range(16)] for p in range(8)]
            cols = [c for p_ in pals for c in p_]
            w_, h_, sp = swatch(cols, 16); png('palettes/round_%d.png' % rd['round'], w_, h_, sp)
            write_json(os.path.join(d, 'palettes/round_%d.json' % rd['round']), dict(source=e['palette'], layout='8 palettes x 16 colours (4 background, then 4 sprite; VT 4bpp)', palettes=pals))
            files.append('palettes/round_%d.json' % rd['round']); e['palette_png'] = 'palettes/round_%d.png' % rd['round']
        rl.append(e)
        contexts.append(('round_%d' % rd['round'], 0, v, 'round %d (CHR list %s, palette %s)' % (rd['round'], e['chr_list'], e['palette'])))
    out['rounds'] = rl
    # ---- scenes
    sl = []
    for sc in S.scenes():
        regs, r2018, wr, end = S.chr_list(sc['bank'], sc['chr'], menu_regs, S.r2018)
        buf = S.palette(sc['bank'], sc['pal'])
        ctrl = sc['ctrl'] if sc['ctrl'] is not None else 0x08
        v = S.video(regs, r2018, buf, ctrl)
        vram = {}
        bl = S.blocks(sc['bank'], sc['screens'])
        for src, ppu, n in bl:
            f = S.at(sc['bank'], src)
            for i in range(n): vram[(ppu + i) & 0x3FFF] = rom[f + i]
        e = dict(scene=sc['scene'], name=S.SCENES[sc['scene']] if sc['scene'] < len(S.SCENES) else '', bank='$%03X' % (0x40 + sc['bank']),
                 blocks=[dict(source=hexo(S.at(sc['bank'], s_)), ppu='$%04X' % p_, length=n_) for s_, p_, n_ in bl],
                 chr_list=hexo(S.at(sc['bank'], sc['chr'])), chr_writes=['$%04X = $%02X' % x for x in wr] + ['$2018 bit 3 ' + ('set' if end == 'FF' else 'clear')],
                 palette=hexo(S.at(sc['bank'], sc['pal'])), registers=dict(chr=['$%02X' % x for x in regs], r2018='$%02X' % r2018, ppuctrl='$%02X' % ctrl), screens=[])
        dup = [x for x in sl if x['blocks'] == e['blocks'] and x['chr_list'] == e['chr_list'] and x['palette'] == e['palette']]
        if dup:
            e['same_as_scene'] = dup[0]['scene']; e['screens'] = dup[0]['screens']; sl.append(e); continue
        for nt in range(4):
            base = 0x2000 + nt * 0x400
            if not all((base + i) in vram for i in range(0x400)): continue
            rel = 'stages/scene_%d_nt%04X.png' % (sc['scene'], base)
            if 'stages' in what:
                png(rel, 256, 240, v.render_nametable(bytes(vram[base + i] for i in range(0x400))))
            e['screens'].append(dict(ppu='$%04X' % base, png=rel if 'stages' in what else None))
        if 'palettes' in what:
            pals = [[v.palram[(c & 3) | p << 2 | (c >> 2) << 5] & 0x3F for c in range(16)] for p in range(8)]
            w_, h_, sp = swatch([c for p_ in pals for c in p_], 16); png('palettes/scene_%d.png' % sc['scene'], w_, h_, sp)
            write_json(os.path.join(d, 'palettes/scene_%d.json' % sc['scene']), dict(source=e['palette'], palettes=pals)); files.append('palettes/scene_%d.json' % sc['scene'])
            e['palette_png'] = 'palettes/scene_%d.png' % sc['scene']
        if sc['scene'] == 3: e['note'] = 'the scores and the 1P mark are written into the screen at run time; the picture is the screen as the block list draws it'
        sl.append(e)
        if sc['scene'] == 1:
            contexts.append(('scene_1', sc['bank'], v, 'SELECT menu (bank $041 table: its one metasprite is the cursor DrawSelectCursor draws)'))
    out['scenes'] = sl
    # ---- metasprites
    if 'sprites' in what or 'tiles' in what:
        sp_out = []
        seen = {}
        for name, bank, v, why in contexts:
            ms = S.metasprites(bank)
            key = (bank, tuple(v.regs[:4]), tuple(v.palram[i] for i in range(256) if i & 0x10 and i < 0x80))
            if key in seen:
                sp_out.append(dict(set=name, same_as=seen[key])); continue
            seen[key] = name
            items = []; frames = []
            for k, f, a, pieces in ms:
                fe = dict(metasprite=k, cpu='$%04X' % a, record=hexo(f) if f is not None else None)
                if f is None:
                    fe['skipped'] = 'points to RAM $%04X (built at run time)' % a; frames.append(fe); continue
                if not pieces:
                    fe['skipped'] = 'no pieces'; frames.append(fe); continue
                w, h, px, org = render_frame(v, pieces)
                rel = 'sprites/%s/frame_%03d.png' % (name, k)
                if 'sprites' in what: png(rel, w, h, px)
                items.append((w, h, px))
                fe.update(png=rel, origin=list(org), size=[w, h], pieces=[dict(y=(y - 256 if y > 127 else y), x=(x - 256 if x > 127 else x), tile='$%02X' % t,
                          attr='$%02X' % at, palette=at & 3, hflip=bool(at & 0x40), vflip=bool(at & 0x80), chr_page_bits=(at >> 2) & 7) for y, x, t, at in pieces])
                frames.append(fe)
                if sheets is not None:
                    for y, x, t, at in pieces:
                        p_, t_, b4 = v.sprite_tile(t, at, 0)
                        sheets.use(v, p_, t_, b4, at & 3, True, ('ms', name, k), 'sprite')
            ent = dict(set=name, table='$8000 of bank $%03X' % (0x40 + bank), drawn_with=why, sprite_registers=['$%02X' % x for x in v.regs[:4]], frames=frames)
            if 'sprites' in what and items:
                W, H, px = contact_sheet(items, cols=16); png('sprites/%s/sheet.png' % name, W, H, px); ent['sheet'] = 'sprites/%s/sheet.png' % name
            sp_out.append(ent)
        out['metasprites'] = sp_out
        out['metasprite_note'] = ('DrawMetasprite rotates the OAM slot of every sprite each frame (RotateOamOffset), so which of two overlapping '
                                  'pieces is in front changes from frame to frame; the pictures draw earlier records in front. Rounds whose CHR and '
                                  'sprite palettes are the same share one set.')
    return out

# ---------------------------------------------------------------- extraction

def hexo(n): return '$%06X' % n

class Sheets:
    """CHR pages a module uses, with the colouring of their first use"""
    def __init__(self): self.pages = {}

    def page(self, video, page, bpp4, ctx, kind):
        key = (video.rom_offset(page, 0, bpp4), bpp4, bool(video.r2010 & 0x40) if bpp4 else False)
        p = self.pages.get(key)
        if p is None:
            p = self.pages[key] = dict(video=video, page=page, bpp4=bpp4, ctx=ctx, kind=kind, tiles={}, uses=set())
        p['uses'].add(ctx)
        return p

    def use(self, video, page, t, bpp4, pal, sprite, ctx, kind):
        p = self.page(video, page, bpp4, ctx, kind)
        if p['ctx'] == ctx and t not in p['tiles']: p['tiles'][t] = (pal, sprite)

    def render(self, key):
        p = self.pages[key]; v = p['video']
        counts = {}
        for pal in p['tiles'].values(): counts[pal] = counts.get(pal, 0) + 1
        default = max(sorted(counts), key=lambda k: counts[k]) if counts else (0, p['kind'] == 'sprite')
        W, H = 128, 32
        px = [TRANSPARENT] * (W * H)
        for t in range(64):
            pal, spr = p['tiles'].get(t, default)
            d = v.decode(p['page'], t, p['bpp4'])
            x0, y0 = (t % 16) * 8, (t // 16) * 8
            for y in range(8):
                for x in range(8):
                    c = d[y * 8 + x]
                    px[(y0 + y) * W + x0 + x] = v.colour(c, pal, spr) if c else (TRANSPARENT if spr else v.palram[0] & 0x3F)
        return W, H, px

def ctx_name(c):
    """what a tile sheet's colouring comes from"""
    if c[0] == 'stage': return 'stage %d' % c[1]
    if c[0] == 'frame': return 'bank $%03X frame %d' % (c[1], c[2])
    if c[0] == 'map': return 'map %d' % c[1]
    if c[0] == 'round': return 'round %d map' % c[1]
    if c[0] == 'ms': return 'metasprite %d (%s)' % (c[2], c[1])
    return ' '.join(str(x) for x in c)

def sprite_mode(frames, bank, allowed):
    """8x16 or 8x8 for a frame bank: the code tells which modes the module can set (allowed); when it
    can set both, the frames tell: 8x16 sprites need odd tile numbers (pattern table $1000) and no
    two pieces in a column 8 pixels apart"""
    if len(allowed) == 1: return list(allowed)[0], 'the module only sets %s sprites' % list(allowed)[0]
    s8 = lambda v: v - 256 if v >= 128 else v
    odd = even = d8 = d16 = 0
    for k, f, r in frames:
        cols = {}
        for y, x, t, a in r['pieces']:
            cols.setdefault(s8(x), []).append(s8(y)); odd += t & 1; even += 1 - (t & 1)
        if any(abs(a - b) == 8 for ys in cols.values() for a in ys for b in ys): d8 += 1
        elif any(abs(a - b) == 16 for ys in cols.values() for a in ys for b in ys): d16 += 1
    if odd >= 0.9 * (odd + even) and d16 >= d8:
        return '8x16', 'module sets both sizes; %d of %d tile numbers odd, %d frames with pieces 16 apart, %d with pieces 8 apart' % (odd, odd + even, d16, d8)
    return '8x8', 'module sets both sizes; %d of %d tile numbers odd, %d frames with pieces 8 apart, %d with pieces 16 apart' % (odd, odd + even, d8, d16)

# The shared engine's sub-games set their own PPUCTRL (bit 5: 8x16 sprites) and share frame banks
# ---- Air War and Aero Engine (engine sub-games 3 and 4): their own sprite lists
# Each draws its objects with the kernel's DrawMetasprite ($FA8E: records Y, tile, attribute, X; $80 ends;
# tile + $EC, attribute + $ED with bit 5 cleared). The low nibble of an object's flags picks both:
# bits 2-3 add $00/$40/$80/$C0 to the tile (8x16 sprites: the 1 KB CHR slot R2/R3/R4/R5), bits 0-1
# add the palette. InitShooter puts base, base+1, base+2, base+3 ($0672) in R4, R5, R2, R3; an enemy
# wave record (bytes: CHR bank - base, colours 1-3, entry mode, flags, type, ...) gets R2 or R3 set to
# its bank and a sprite palette 0 or 1 set to its colours (AllocEnemyGraphics), so the picture of an
# enemy follows from its record. The other objects use fixed flags (evidence below; all were seen
# with these flags in the emulator, read from the object records in RAM).
SPAWN_FORMATION = 0xFBB9
SHOOTERS = [
    dict(name='Air War', folder='air_war', sub=3, bank=0x15, palettes=0xA0D6,
         tables=(('player', 0xA523), ('shot', 0xA547), ('enemy', 0xA585), ('bullet', 0xA5E0)),
         fixed=(('player', 0, (0xA, 0xB), 'InitShooterPlayer sets the flags to $8A ($F9FC); bit 0 (palette 3) blinks while invincible after a respawn (AirWarUpdateInvincibility $B2FF)'),
                ('player', 1, (0xE,), 'exploding: AirWarKillPlayer ORs $04 into the flags ($B7E3)'),
                ('shot', 2, (0xE,), 'AirWarFireShots: flags $9E, type 2 ($AAD4)'),
                ('shot', 7, (0xE, 0xF), 'flags ORed with $AE, type 7 ($ABE5); bit 0 alternates'),
                ('shot', 0, (0xE, 0xF), 'type 0 with the flags of the shot it replaces (seen in the emulator)'),
                ('bullet', 1, (0xF,), 'AirWarSpawnBullet: type 1, flags $8F ($B03D, $B053)'),
                ('bullet', 3, (0xF,), 'type 3, flags $8F ($B1A2)'),
                ('bullet', 9, (0xF,), 'AirWarSpawnRingBullet: type 9, flags $8F'),
                ('bullet', 8, (0xA,), 'AirWarSpawnGameOver: type 8, flags $8A ($AC37)'),
                ('enemy', 0x20, (0xE, 0xF), 'explosion pieces: type $20, flags $8E or $8F ($B87C, $B887)'),
                ('enemy', 0x27, (0xA,), 'power-up: type $27, flags $88 | 2 ($B92D, $B8F1)'))),
    dict(name='Aero Engine', folder='aero_engine', sub=4, bank=0x16, palettes=0xA3DB,
         tables=(('player', 0xA839), ('shot', 0xA85B), ('enemy', 0xA865), ('bullet', 0xA902)),
         fixed=(('player', 0, (0xA, 0xB), 'InitShooterPlayer sets the flags to $8A ($F9FC); bit 0 (palette 3) blinks while invincible after a respawn'),
                ('player', 1, (0xA,), 'exploding: AeroEngineKillPlayer keeps the flags'),
                ('shot', 1, (0xE,), 'AeroEngineFireShots: flags $9E, type 1 ($AC3B)'),
                ('bullet', 1, (0xF,), 'type 1, flags $8F ($AE01)'),
                ('bullet', 2, (0xF,), 'type 2, flags $8F ($AEB1)'),
                ('bullet', 8, (0xA,), 'AeroEngineSpawnGameOver: type 8, flags $8A ($AD06)'),
                ('enemy', 0x20, (0xF,), 'explosion pieces: type $20, flags $8F ($B646, $B650)'),
                ('enemy', 0x27, (0xA,), 'power-up: type $27, flags $88 | 2 (death handler at $B6A9)'))),
]

class ShooterSprites:
    def __init__(self, rom, mod, g):
        self.rom = rom; self.g = g; self.ok = False
        self.base = g['bank'] * 0x2000      # file offset of the sub-game's bank (mapped at $A000)
        if not mod['start'] <= self.base < mod['start'] + mod['size']: self.why = 'bank outside the module'; return
        fx = mod['fixed'][0] * 0x2000
        if rom[fx + SPAWN_FORMATION - 0xC000:fx + SPAWN_FORMATION - 0xC000 + 3] != bytes([0x20, 0xC7, 0xFB]):
            self.why = 'SpawnWaveFormation not at $FBB9'; return
        m = re.search(rb'\xa9(.)\x8d\x72\x06', rom[self.base:self.base + 0x2000], re.S)
        if not m: self.why = 'no CHR base store ($0672)'; return
        self.chrbase = m.group(1)[0]
        self.ok = True

    def f(self, a): return self.base + a - 0xA000
    def w(self, a): return self.rom[self.f(a)] | self.rom[self.f(a) + 1] << 8

    def parse(self, a):
        if not 0xA000 <= a < 0xC000: return None
        out = []; o = self.f(a)
        for k in range(48):
            if o >= self.base + 0x2000: return None
            if self.rom[o] == 0x80: return out
            if o + 4 > self.base + 0x2000: return None
            out.append(tuple(self.rom[o:o + 4])); o += 4
        return None

    def tables(self):
        """{class: [frame table per type]}, {frame table: [sprite list addresses]}: a type table runs up to the
        lowest frame table it points to above it, a frame table up to the next table or list that starts"""
        types = {}
        for cls, T in self.g['tables']:
            bound = 0x10000; k = 0; lst = []
            while T + 2 * k < bound:
                v = self.w(T + 2 * k); lst.append(v)
                if v > T: bound = min(bound, v)
                k += 1
            types[cls] = lst
        starts = set(T for _, T in self.g['tables']) | set(v for l in types.values() for v in l)
        frames = {}
        for _ in range(8):
            frames = {}
            for ft in sorted(set(v for l in types.values() for v in l)):
                out = []; k = 0
                while k < 64:
                    a = ft + 2 * k
                    if k and a in starts: break
                    v = self.w(a)
                    if self.parse(v) is None: break
                    out.append(v); k += 1
                frames[ft] = out
            new = starts | set(v for l in frames.values() for v in l)
            if new == starts: break
            starts = new
        return types, frames

    def formations(self):
        """wave formation records: (record CPU address, file offset, bytes) found as LDA/STA $E8/$E9 + JMP SpawnWaveFormation"""
        rom = self.rom; seg = rom[self.base:self.base + 0x2000]; out = {}
        jmp = b'\x4c' + bytes([SPAWN_FORMATION & 0xFF, SPAWN_FORMATION >> 8])
        for m in re.finditer(rb'\xa9(.)\x85\xe9\xa9(.)\x85\xe8' + re.escape(jmp), seg, re.S):
            out.setdefault(m.group(2)[0] | m.group(1)[0] << 8, 0xA000 + m.start())
        for m in re.finditer(rb'\xa9(.)\x85\xe8\xa9(.)\x85\xe9' + re.escape(jmp), seg, re.S):
            out.setdefault(m.group(1)[0] | m.group(2)[0] << 8, 0xA000 + m.start())
        return [(a, self.f(a), rom[self.f(a):self.f(a) + 7], out[a]) for a in sorted(out) if 0xA000 <= a < 0xC000]

    def fixed_palettes(self):
        p = self.f(self.g['palettes'])
        return [list(self.rom[p + 4 * k:p + 4 * k + 4]) for k in range(4)]

def extract_shooters(rom, mod, d, what, png, files, sheets):
    out = []
    for g in SHOOTERS:
        S = ShooterSprites(rom, mod, g)
        ent = dict(sub_game=g['name'], bank='$%03X' % g['bank'], sets=[])
        if not S.ok: ent['skipped'] = S.why; out.append(ent); continue
        types, frames = S.tables()
        fpal = S.fixed_palettes()
        ent.update(chr_base='$%02X' % S.chrbase, fixed_palettes=dict(source=hexo(S.f(g['palettes'])), palettes=[[c & 0x3F for c in p] for p in fpal]),
                   type_tables={cls: '$%04X' % T for cls, T in g['tables']}, sprite_size='8x16')
        contexts = []
        for cls, ty, nibs, why in g['fixed']:
            for nib in nibs:
                contexts.append(dict(cls=cls, type=ty, nib=nib, bank=None, colours=None, why=why))
        merged = {}
        for a, fo, rec, stub in S.formations():
            if rec[6] >= len(types['enemy']): continue
            key = (types['enemy'][rec[6]], (rec[0] + S.chrbase) & 0xFF, bytes(rec[1:4]))
            why = 'wave formation record $%04X (%s, spawned by the wave command at $%04X): type $%02X, CHR bank $%02X + $%02X, colours %s' % (
                a, hexo(fo), stub, rec[6], rec[0], S.chrbase, ' '.join('$%02X' % c for c in rec[1:4]))
            if key in merged:
                merged[key]['types'].append(rec[6]); merged[key]['why'] += '; ' + why; continue
            merged[key] = dict(cls='enemy', type=rec[6], types=[rec[6]], nib=0, bank=key[1], colours=list(rec[1:4]), why=why, record='%04X' % a)
            contexts.append(merged[key])
        for c in contexts:
            tl = types[c['cls']]
            if c['type'] >= len(tl): continue
            ft = tl[c['type']]
            regs = [S.chrbase + 2, S.chrbase + 3, S.chrbase, S.chrbase + 1]
            pr = [0] * 256
            for p in range(4):
                for k in range(4): pr[0x10 + 4 * p + k] = fpal[p][k] & 0x3F
            unknown = {0, 1}
            if c['colours'] is not None:
                regs[0] = c['bank']; unknown = {1}
                for k in range(3): pr[0x11 + k] = c['colours'][k] & 0x3F
            ta, pa = (c['nib'] >> 2) << 6, c['nib'] & 3
            v = Video(rom, 0, regs + [0, 0], 0, 0, 0, 0xA8, palram=pr)
            name = '%s_%02X' % (c['cls'], c['type']) + ('_flags%X' % c['nib'] if c['colours'] is None else '_rec%s' % c['record'])
            sd = 'sprites/%s/%s' % (g['folder'], name)
            se = dict(set=name, object=c['cls'], types=c.get('types', [c['type']]), frame_table='$%04X' % ft, evidence=c['why'],
                      flags_low_nibble='$%X' % c['nib'] if c['colours'] is None else 'chosen at spawn (CHR slot R2/R3, palette 0/1); drawn here with R2 and palette 0',
                      chr_bank='$%02X' % (c['bank'] if c['colours'] is not None else regs[c['nib'] >> 2]),
                      colours=[0x0F] + [x & 0x3F for x in c['colours']] if c['colours'] is not None else [x & 0x3F for x in fpal[(c['nib'] & 3)]],
                      frames=[])
            items = []
            for k, la in enumerate(frames.get(ft, [])):
                P = S.parse(la)
                if not P: continue
                pieces = [(y, x, (t + ta) & 0xFF, ((at + pa) & 0xFF) & 0xDF) for y, t, at, x in P]
                bad = sorted(set(p[3] & 3 for p in pieces) & unknown)
                w, h, px, org = render_frame(v, pieces)
                rel = '%s/frame_%02d.png' % (sd, k)
                if 'sprites' in what: png(rel, w, h, px)
                items.append((w, h, px))
                fe = dict(frame=k, list='$%04X' % la, record=hexo(S.f(la)), png=rel if 'sprites' in what else None, origin=list(org), size=[w, h],
                          pieces=[dict(y=(y - 256 if y > 127 else y), x=(x - 256 if x > 127 else x), tile='$%02X' % t, attr='$%02X' % a,
                                       palette=a & 3, hflip=bool(a & 0x40), vflip=bool(a & 0x80)) for y, x, t, a in pieces])
                if bad: fe['palette_not_known'] = 'pieces in sprite palette %s, which holds the colours of whatever enemy was spawned last' % bad
                se['frames'].append(fe)
                if sheets is not None:
                    for (y, x, t, a) in pieces:
                        for half in (0, 1):
                            p_, t_, b4 = v.sprite_tile(t, a, half)
                            sheets.use(v, p_, t_, b4, a & 3, True, ('shooter', g['folder'], name), 'sprite')
            if not se['frames']: continue
            if 'sprites' in what:
                W, H, px = contact_sheet(items, cols=16)
                png('%s/sheet.png' % sd, W, H, px); se['sheet'] = '%s/sheet.png' % sd
            ent['sets'].append(se)
        ent['note'] = ('Frame tables are read up to the next table or list that starts: some enemy types animate past the end '
                       'of their own table into the next type\'s frames (seen: Air War types 2, 3 and 9, frame 12), which are written '
                       'only under the type that owns them. Enemies spawned by other enemies (bosses\' parts) copy the parent\'s flags; '
                       'only the types listed were matched with their flags. Type $21 (a dying enemy) draws an empty list. '
                       'The power-up table\'s last entry points to a PAUSE list that the pause routine does not use (it puts its sprites one by one).')
        out.append(ent)
    return out

ENGINE_SPRITE_NOTE = ('Air War and Aero Engine draw their sprites with their own routines: see shooter_sprites. The other '
                      'sub-games share four frame banks; each frame is written once, in the sprite size of the sub-game whose code '
                      'shows it (sub_games: size and frame banks as read from the code; a frame\'s used_by says what shows it), in a '
                      'folder per sub-game. Frames that no object and no DrawSpriteByIndex call shows are in no_object, in both '
                      'sizes. Frames the games build in RAM are listed in frames_built_in_ram and not drawn.')

def module_sprite_sizes(rom, mod, tmpl):
    """sprite sizes the module's code can set: PPUCTRL shadow immediates, and (second kernel build)
    a call to the routine that ORs $20 into it"""
    if isinstance(tmpl, Engine):
        zp = 0x18; ctrls = set()
        for b in mod['banks']:
            for k in range(b * 0x2000, b * 0x2000 + 0x2000 - 3):
                if rom[k] == 0xA9 and rom[k + 2] == 0x85 and rom[k + 3] == zp: ctrls.add(rom[k + 1])
    else:
        zp = tmpl.zpctrl; ctrls = set(tmpl.ctrls)
    sizes = set('8x16' if c & 0x20 else '8x8' for c in ctrls)
    fx = mod['fixed'][0] * 0x2000
    pat = bytes([0xA5, zp, 0x09, 0x20, 0x85, zp])
    i = rom.find(pat, fx, fx + 0x4000)
    while i >= 0:
        s = i
        while rom[s - 1] != 0x60 and s > i - 16: s -= 1
        cpu = 0xC000 + s - fx
        call = bytes([0x20, cpu & 0xFF, cpu >> 8])
        if any(rom.find(call, b * 0x2000, b * 0x2000 + 0x2000) >= 0 for b in mod['banks']): sizes.add('8x16')
        i = rom.find(pat, i + 1, fx + 0x4000)
    return sizes, sorted(ctrls)

def write_json(path, obj):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'w') as f: json.dump(obj, f, indent=1, sort_keys=False); f.write('\n')

def extract_module(rom, mod, out, what, wav=False, log=print):
    name = mod['name']
    d = os.path.join(out, name)
    idx = dict(module=name, title=mod['title'], rom_window=[hexo(mod['start']), hexo(mod['start'] + mod['size'] - 1)],
               palette='NES colour numbers; RGB from the furb_cli 2C02 NTSC palette (see extract_assets.py)', skipped=[])
    if name == 'g09_earth_sstarfighter':
        t = None
    else:
        t = Engine(rom, mod) if name == 'engine10' else Template(rom, mod)
        if not t.ok:
            idx['skipped'].append(dict(what='palettes, stages', why=t.why)); t = None
    sheets = Sheets()
    files = []
    def png(rel, w, h, px, **meta):
        write_png(os.path.join(d, rel), w, h, px); files.append(rel)
    # ---- stages and their palettes
    if t is not None and ('stages' in what or 'palettes' in what or 'tiles' in what):
        sl = []
        for k, f, rec in t.records:
            v, pal, buf = t.stage_setup(rec)
            ent = dict(stage=k, record=hexo(f), fields={a: '$%02X' % b if isinstance(b, int) and b < 256 else '$%04X' % b for a, b in rec.items()},
                       palette=hexo(pal), registers=dict(r2010='$%02X' % v.r2010, r2016='$%02X' % v.regs[4], r2017='$%02X' % v.regs[5],
                       r2018='$%02X' % v.r2018, r201A='$%02X' % v.r201a, r4100='$%02X' % v.r4100, ppuctrl='$%02X' % v.ctrl))
            if isinstance(t, Engine):
                cols = [v.palram[i] & 0x3F for i in range(16)]
                pj = dict(source=hexo(pal), layout='4 background palettes x 4 colours (2bpp); the engine copies the same 16 bytes to the sprite palettes', palettes=[cols[i * 4:i * 4 + 4] for i in range(4)])
            else:
                pals = [[v.palram[(c & 3) | p << 2 | (c >> 2) << 5] & 0x3F for c in range(16)] for p in range(4)]
                pj = dict(source=hexo(pal), layout='4 background palettes x 16 colours (VT 4bpp: colour c of palette p is palette RAM (c & 3) | p << 2 | (c >> 2) << 5); colour 0 shows the backdrop palette RAM $00',
                          backdrop=v.palram[0] & 0x3F, palettes=pals,
                          extended_background=bool(v.r2010 & 0x10))
                cols = [c for p in pals for c in p]
            if 'palettes' in what:
                w, h, px = swatch(cols, 16 if len(cols) == 64 else 4)
                png('palettes/stage_%02d.png' % k, w, h, px)
                write_json(os.path.join(d, 'palettes/stage_%02d.json' % k), pj); files.append('palettes/stage_%02d.json' % k)
                ent['palette_png'] = 'palettes/stage_%02d.png' % k
            ent['screens'] = []
            for sn, (a, n, fo) in enumerate(t.screens(rec)):
                se = dict(ppu='$%04X' % a if a is not None else None, screen=n)
                if a is None:
                    se['not_loaded'] = ('screen %d of a layout 3 stage (four screens): this module\'s DrawStageNametables copies only the first '
                                        'to a nametable; the game takes blocks of tiles and their attribute bits from the others '
                                        '(QueueScreenBlock). Drawn with the stage\'s CHR banks and palette and its own attribute bytes' % (sn + 1))
                if fo is None:
                    se['skipped'] = 'screen address past the $8000 bank'; ent['screens'].append(se); continue
                nt = rom[fo:fo + 0x400]
                rel = 'stages/stage_%02d_nt%04X.png' % (k, a) if a is not None else 'stages/stage_%02d_sheet%d.png' % (k, sn)
                if 'stages' in what:
                    png(rel, 256, 240, v.render_nametable(nt))
                se.update(rom=hexo(fo), png=rel if 'stages' in what else None)
                ent['screens'].append(se)
                if 'tiles' in what:
                    for i in range(960):
                        ab = nt[0x3C0 + (i // 32 >> 2) * 8 + (i % 32 >> 2)]
                        at = (ab >> ((((i // 32) >> 1) & 1) * 4 + (((i % 32) >> 1) & 1) * 2)) & 3
                        p_, t_, pl, b4 = v.bg_tile(nt[i], at)
                        sheets.use(v, p_, t_, b4, pl, False, ('stage', k), 'background')
            if 'tiles' in what:
                for slot in range(4):
                    reg = v.slot_reg(slot)
                    for a in ((0, 1, 2, 3) if v.r2010 & 0x10 else (0,)):
                        p_, t_, pl, b4 = v.bg_tile(slot * 64, a)
                        sheets.page(v, p_, b4, ('stage', k), 'background')
            sl.append(ent)
        idx['stages'] = sl
        if t.layouts:
            idx['stage_layouts'] = dict(
                note='screens DrawStageNametables copies for each value of the layout field (bits 0-1 of record byte 0), read from the routine: '
                     'screen offset from the record\'s first screen and nametable address',
                layouts={str(lay): [dict(screen_offset=o, ppu='$%04X' % a) for o, a in t.layouts[lay]] for lay in range(4)},
                screens_per_layout=list(LAYOUT_SCREENS))
        if isinstance(t, Engine):
            idx['stages_note'] = 'shared engine LoadStage (bank $1E $C35C), table at $C001; only stages 3-6 are loaded by a sub-game'
    # ---- sprites
    if t is not None and ('sprites' in what or 'palettes' in what or 'tiles' in what):
        F = EngineFrames(rom, mod, t) if isinstance(t, Engine) else Frames(rom, mod, t)
        if not F.ok and name == 'menu':
            idx['skipped'].append(dict(what='sprites', why='the menu draws no sprites (its OAM stays empty on the title, category and game list screens): '
                                       'the category cursor (2x2 tiles, table $C489) and the selected game row (12x3 tiles) are background blocks '
                                       'that QueueScreenBlock ($E3EC) copies from the stage\'s own screen data, so they are in the stage pictures'))
        elif not F.ok:
            idx['skipped'].append(dict(what='sprites', why=F.why))
        else:
            sizes, ctrls = module_sprite_sizes(rom, mod, t)
            sp = dict(drawobject='$%04X' % F.drawobject, table='$%04X' % F.table, chr_add='$%02X' % F.chradd,
                      r2010='$%02X' % F.r2010, flags=dict(mask='$%02X' % F.flagmask, op=F.flagop),
                      sizes_the_code_sets=sorted(sizes), ppuctrl_values=['$%02X' % c for c in ctrls], banks=[])
            if isinstance(t, Engine):
                sp['note'] = ENGINE_SPRITE_NOTE
            seenpal = {}
            G = use = None
            if isinstance(t, Engine):
                G = EngineSubGames(rom, mod, F)
                first_bank = mod['start'] // 0x2000
                if G.ok:
                    use = G.uses({bb - first_bank: len(F.frames(bb)) + len(F.ram_frames[bb]) for bb in F.banks})
                    sp['sub_games'] = [dict(sub_game=i, name=SUBGAMES[i], code_bank='$%03X' % (first_bank + G.code[i]), entry='$%04X' % G.main[i],
                                            sprite_size=G.size(i)[0], sprite_size_evidence=G.size(i)[1],
                                            object_banks=[dict(program_bank='$%03X' % (first_bank + pro), frame_bank='$%03X' % (first_bank + fb), evidence=ev[:3] + (['and %d more' % (len(ev) - 3)] if len(ev) > 3 else []))
                                                          for (pro, fb), ev in sorted(G.pairs.get(i, {}).items())]) for i in range(len(SUBGAMES))]
                    if G.notes: sp['frame_use_notes'] = G.notes
                else:
                    sp['frame_use_notes'] = ['frames not sorted by sub-game (%s): every frame is written in both sprite sizes' % G.why]
            for b in F.banks:
                frs = F.frames(b)
                bk = b if b is not None else F.resolve(None, F.table) // 0x2000
                # groups of a bank: (label, folder under the bank, sizes, evidence, frame numbers or None for all, sub-games)
                if isinstance(t, Engine):
                    groups = []
                    if use is None:
                        groups.append((None, '', ['8x8', '8x16'], 'not sorted by sub-game', None, []))
                    else:
                        fb = b - first_bank; by = {}
                        for k, f, rec in frs:
                            by.setdefault(tuple(sorted(set(i for i, _ in use.get((fb, k), [])))), []).append(k)
                        for users in sorted(by, key=lambda u: (not u, u)):
                            if not users:
                                groups.append(('no object', 'no_object', ['8x8', '8x16'],
                                               'in no animation list of the sub-games\' object tables and drawn by no DrawSpriteByIndex call: nothing tells '
                                               'the sprite size, so both are written', by[users], []))
                                continue
                            sz = sorted(set(G.size(i)[0] or '?' for i in users))
                            groups.append((' / '.join(SUBGAMES[i] for i in users), '_'.join(SUBGAMES[i].lower().replace(' ', '_') for i in users),
                                           sz if '?' not in sz else ['8x8', '8x16'], '; '.join('%s %s' % (SUBGAMES[i], G.size(i)[1]) for i in users),
                                           by[users], [SUBGAMES[i] for i in users]))
                        for k, a in F.ram_frames[b]:
                            us = use.get((fb, k), []); tp = G.ram_template(a)
                            sp.setdefault('frames_built_in_ram', []).append(dict(
                                bank='$%03X' % bk, frame=k, table_entry='$%04X' % a,
                                sub_games=sorted(set(SUBGAMES[i] for i, _ in us) | set(SUBGAMES[i] for i, _, _, _ in tp if i is not None)), used_by=[w for _, w in us],
                                copied_from=[dict(bank='$%03X' % b_, cpu='$%04X' % c_, length=n_, rom=hexo(b_ * 0x2000 + c_ - 0xA000)) for _, b_, c_, n_ in tp],
                                not_drawn='the table entry points to RAM $%04X: the game copies a frame record there and writes tile numbers into it as it '
                                          'plays (score, time, lives), so the frame has no fixed picture' % a))
                else:
                    size, why = sprite_mode(frs, b, sizes)
                    groups = [(None, '', [size], why, None, [])]
                for label, folder, modes, why, members, subs in groups:
                  for size in modes:
                    # sprites come from the pattern table at $1000 (PPUCTRL bit 3, set by every module), where
                    # SetObjectChrBanks maps the frame's CHR; 8x16 sprites take even tile numbers from $0000
                    ctrl = 0x08 | (0x20 if size == '8x16' else 0)
                    bdir = '/'.join(x for x in ('sprites/bank_%03X' % bk, folder, size if len(modes) > 1 else '') if x)
                    bent = dict(bank='$%03X' % bk, table=hexo(F.resolve(b, F.table)), sprite_size=size, sprite_size_evidence=why, frames=[])
                    if isinstance(t, Engine):
                        bent['sub_games'] = subs
                        if label: bent['group'] = label
                    items = []
                    for k, f, rec in frs:
                        if members is not None and k not in members: continue
                        regs = F.sprite_regs(rec['chr'])
                        prr, known = F.palette_ram(rec['pals'], rom)
                        v = Video(rom, F.r2010, regs + [0, 0], getattr(t, 'r2018', 0), getattr(t, 'r201a', 0), getattr(t, 'r4100', 0), ctrl, palram=prr)
                        # pieces this picture cannot show: 8x16 sprites with an even tile number use the
                        # background's CHR banks ($0000-$0FFF), which depend on the stage on screen; and
                        # pieces whose palette the record leaves to an earlier frame
                        skip = [i for i, (y, x, tl, a) in enumerate(rec['pieces'])
                                if (size == '8x16' and not tl & 1) or not known[a & 3]]
                        w, h, px, org = render_frame(v, [p for i, p in enumerate(rec['pieces']) if i not in skip], frame=rec['pieces'])
                        rel = '%s/frame_%03d.png' % (bdir, k)
                        if 'sprites' in what: png(rel, w, h, px)
                        items.append((w, h, px))
                        pj = []
                        for j, p in enumerate(rec['pals']):
                            if p is None: pj.append(None); continue
                            if p[1] is None: pj.append(dict(cpu='$%04X' % p[0], file=None)); continue
                            colours = [prr[0x10 + 4 * j + (c & 3) + (c >> 2) * 0x20] & 0x3F for c in range(F.ncolours)]
                            colours[0] = None
                            pj.append(dict(cpu='$%04X' % p[0], file=hexo(p[1]), colours=colours))
                            seenpal.setdefault(p[1], colours)
                        fe = dict(frame=k, record=hexo(f), cpu='$%04X' % rec['cpu'], chr_word='$%04X' % rec['chr'],
                            sprite_banks=['$%02X' % r for r in regs], palettes=pj, origin=list(org), size=[w, h],
                            pieces=[dict(y=(y - 256 if y > 127 else y), x=(x - 256 if x > 127 else x), tile='$%02X' % tl, attr='$%02X' % a,
                                         palette=a & 3, hflip=bool(a & 0x40), vflip=bool(a & 0x80), behind=bool(a & 0x20), chr_page_bits=(a >> 2) & 7 if F.r2010 & 0x08 else None)
                                    for y, x, tl, a in rec['pieces']], png=rel if 'sprites' in what else None)
                        if use is not None and members is not None:
                            fe['used_by'] = [w_ for _, w_ in use.get((b - first_bank, k), [])]
                        if skip:
                            fe['pieces_not_drawn'] = skip
                            fe['pieces_not_drawn_why'] = ('8x16 sprite with an even tile number: its pattern comes from the background CHR banks of whatever stage is on screen'
                                                          if size == '8x16' and any(not rec['pieces'][i][2] & 1 for i in skip) else '') + \
                                                         (' palette left unset by the record' if any(not known[rec['pieces'][i][3] & 3] for i in skip) else '')
                        bent['frames'].append(fe)
                        if 'tiles' in what:
                            for i, (y, x, tl, a) in enumerate(rec['pieces']):
                                if i in skip: continue
                                for half in ((0, 1) if ctrl & 0x20 else (0,)):
                                    p_, t_, b4 = v.sprite_tile(tl, a, half)
                                    sheets.use(v, p_, t_, b4, a & 3, True, ('frame', bk, k), 'sprite')
                    if 'sprites' in what:
                        W, H, px = contact_sheet(items, cols=16)
                        png('%s/sheet.png' % bdir, W, H, px)
                        bent['sheet'] = '%s/sheet.png' % bdir
                    sp['banks'].append(bent)
            idx['sprites'] = sp
            if 'palettes' in what:
                pl = []
                for fo in sorted(seenpal):
                    cols = seenpal[fo]
                    w, h, px = swatch([TRANSPARENT if c is None else c for c in cols], len(cols))
                    png('palettes/sprite_%06X.png' % fo, w, h, px)
                    pl.append(dict(rom=hexo(fo), colours=cols, png='palettes/sprite_%06X.png' % fo))
                idx['sprite_palettes'] = pl
    if name == 'engine10' and ('sprites' in what or 'tiles' in what):
        idx['shooter_sprites'] = extract_shooters(rom, mod, d, what, png, files, sheets if 'tiles' in what else None)
    # ---- Earth'sstarfighter: rounds (maps), scenes, metasprites
    if name == 'g09_earth_sstarfighter':
        es = extract_starfighter(rom, mod, d, what, png, files, sheets if 'tiles' in what else None)
        if 'skipped' in es: idx['skipped'].append(dict(what='palettes, stages, maps, sprites', why=es.pop('skipped')))
        idx['starfighter'] = es
    # ---- maps
    elif 'maps' in what:
        mp = extract_maps(rom, mod, t, d, png, files, sheets if 'tiles' in what else None)
        if mp.get('maps') or mp.get('not_maps'): idx['maps'] = mp
        if mp.get('skipped'): idx['skipped'].append(dict(what='maps', why=mp.pop('skipped')))
    # ---- tiles
    if 'tiles' in what and sheets.pages:
        tl = []
        for key in sorted(sheets.pages):
            p = sheets.pages[key]
            w, h, px = sheets.render(key)
            rel = 'tiles/chr_%06X.png' % key[0]
            png(rel, w, h, px)
            first = p['ctx']
            tl.append(dict(rom=hexo(key[0]), length=0x800 if key[1] else 0x400, format=('4bpp, 16-bit bus layout' if key[2] else '4bpp, planes 0-1 then 2-3') if key[1] else '2bpp',
                           kind=p['kind'], coloured_as=ctx_name(first),
                           tiles_drawn=len(p['tiles']), png=rel))
        idx['tiles'] = tl
    # ---- music
    if 'music' in what:
        idx['music'] = extract_music(rom, mod, d, wav, files, log)
    # a frame bank's folder holds only this run's pictures: frame and sheet PNGs that an earlier run left there
    # under another path (the shared engine's frames used to be sorted by sprite size only) are removed
    if 'sprites' in what:
        mine = set(files)
        for bd in sorted(set(f.split('/')[1] for f in files if f.startswith('sprites/bank_'))):
            top = os.path.join(d, 'sprites', bd)
            for dp, dn, fn in os.walk(top, topdown=False):
                for f in fn:
                    if re.fullmatch(r'frame_\d{3}\.png|sheet\.png', f) and os.path.relpath(os.path.join(dp, f), d).replace(os.sep, '/') not in mine:
                        os.remove(os.path.join(dp, f))
                if dp != top and not os.listdir(dp): os.rmdir(dp)
    idx['files'] = sorted(files)
    # keep what an earlier run with other --what kinds wrote
    ip = os.path.join(d, 'index.json')
    if os.path.exists(ip):
        old = json.load(open(ip))
        for key, val in old.items():
            if key not in idx: idx[key] = val
        idx['files'] = sorted(set(idx['files']) | set(f for f in old.get('files', []) if os.path.exists(os.path.join(d, f))))
        idx['skipped'] += [x for x in old.get('skipped', []) if x not in idx['skipped'] and not any(w in x['what'] for w in what)]
    write_json(ip, idx)
    return idx

# ---------------------------------------------------------------- music: NSF and a 2A03 model

CPU_HZ = 1789773            # NTSC 2A03
RATE = 44100
FRAME_CYCLES = 29780.5      # CPU cycles per NTSC frame (one PLAY call)
LENGTHS = [10, 254, 20, 2, 40, 4, 80, 6, 160, 8, 60, 10, 14, 12, 26, 14,
           12, 16, 24, 18, 48, 20, 96, 22, 192, 24, 72, 26, 16, 28, 32, 30]
DUTY = [[0, 1, 0, 0, 0, 0, 0, 0], [0, 1, 1, 0, 0, 0, 0, 0], [0, 1, 1, 1, 1, 0, 0, 0], [1, 0, 0, 1, 1, 1, 1, 1]]
TRI = list(range(15, -1, -1)) + list(range(16))
NOISE_PERIOD = [4, 8, 16, 32, 64, 96, 128, 160, 202, 254, 380, 508, 762, 1016, 2034, 4068]
DMC_PERIOD = [428, 380, 340, 320, 286, 254, 226, 214, 190, 160, 142, 128, 106, 84, 72, 54]
PULSE_MIX = [0.0] + [95.88 / (8128.0 / n + 100) for n in range(1, 31)]
TND_MIX = [0.0] + [163.67 / (24329.0 / n + 100) for n in range(1, 203)]

def _lfsr(mode):
    r = 1; out = []
    for _ in range(32767 if not mode else 93):
        out.append(0 if r & 1 else 1)
        fb = (r ^ (r >> (6 if mode else 1))) & 1
        r = (r >> 1) | fb << 14
    return out
NOISE_SEQ = (_lfsr(0), _lfsr(1))

class Envelope:
    def __init__(self): self.start = False; self.div = 0; self.decay = 0; self.reg = 0
    def clock(self):
        if self.start: self.start = False; self.decay = 15; self.div = self.reg & 15; return
        if self.div: self.div -= 1; return
        self.div = self.reg & 15
        if self.decay: self.decay -= 1
        elif self.reg & 0x20: self.decay = 15
    def vol(self): return self.reg & 15 if self.reg & 0x10 else self.decay

class APU:
    """2A03 sound: two pulses, triangle, noise, DMC; frame counter in the mode $4017 selects.
    Register writes of a frame take effect at its start (the driver writes them in one call)."""
    def __init__(self, mem):
        self.mem = mem
        self.en = 0
        self.p = [dict(env=Envelope(), t=0, len=0, ph=0.0, sw=0, swdiv=0, swreload=False, duty=0) for _ in range(2)]
        self.tri = dict(t=0, len=0, lin=0, linreg=0, reload=False, ph=0.0, ctl=False)
        self.noi = dict(env=Envelope(), per=4, mode=0, len=0, ph=0.0)
        self.dmc = dict(rate=0, loop=False, addr=0xC000, length=1, level=0, bits=[], pos=0.0, active=False)
        self.five = False; self.fc = 0.0; self.step = 0
        self.cyc = 0.0              # CPU cycles rendered
        self.out = []

    def write(self, r, v):
        if r < 0x4008:
            p = self.p[(r - 0x4000) >> 2]; k = r & 3
            if k == 0: p['duty'] = v >> 6; p['env'].reg = v
            elif k == 1: p['sw'] = v; p['swreload'] = True
            elif k == 2: p['t'] = (p['t'] & 0x700) | v
            else:
                p['t'] = (p['t'] & 0xFF) | (v & 7) << 8
                if self.en & (1 << ((r - 0x4000) >> 2)): p['len'] = LENGTHS[v >> 3]
                p['ph'] = 0.0; p['env'].start = True
        elif r < 0x400C:
            t = self.tri; k = r & 3
            if k == 0: t['linreg'] = v & 0x7F; t['ctl'] = bool(v & 0x80)
            elif k == 2: t['t'] = (t['t'] & 0x700) | v
            elif k == 3:
                t['t'] = (t['t'] & 0xFF) | (v & 7) << 8
                if self.en & 4: t['len'] = LENGTHS[v >> 3]
                t['reload'] = True
        elif r < 0x4010:
            n = self.noi; k = r & 3
            if k == 0: n['env'].reg = v
            elif k == 2: n['per'] = NOISE_PERIOD[v & 15]; n['mode'] = v >> 7
            elif k == 3:
                if self.en & 8: n['len'] = LENGTHS[v >> 3]
                n['env'].start = True
        elif r < 0x4014:
            d = self.dmc; k = r & 3
            if k == 0: d['rate'] = DMC_PERIOD[v & 15]; d['loop'] = bool(v & 0x40)
            elif k == 1: d['level'] = v & 0x7F
            elif k == 2: d['addr'] = 0xC000 + v * 64
            else: d['length'] = v * 16 + 1
        elif r == 0x4015:
            self.en = v & 0x1F
            for i in range(2):
                if not v & (1 << i): self.p[i]['len'] = 0
            if not v & 4: self.tri['len'] = 0
            if not v & 8: self.noi['len'] = 0
            d = self.dmc
            if not v & 0x10: d['active'] = False
            elif not d['active']: self._dmc_start()
        elif r == 0x4017:
            self.five = bool(v & 0x80); self.fc = 0.0; self.step = 0
            if self.five: self._quarter(); self._half()

    def _dmc_start(self):
        d = self.dmc
        lvl = d['level']; bits = []
        for k in range(d['length']):
            b = self.mem[(d['addr'] + k - 0x8000) % 0x8000 + 0x8000]
            for i in range(8):
                if b >> i & 1:
                    if lvl <= 125: lvl += 2
                elif lvl >= 2: lvl -= 2
                bits.append(lvl)
        d['bits'] = bits; d['pos'] = 0.0; d['active'] = True

    def _quarter(self):
        for p in self.p: p['env'].clock()
        self.noi['env'].clock()
        t = self.tri
        if t['reload']: t['lin'] = t['linreg']
        elif t['lin']: t['lin'] -= 1
        if not t['ctl']: t['reload'] = False

    def _sweep_target(self, i):
        p = self.p[i]; sh = p['sw'] & 7
        c = p['t'] >> sh
        if p['sw'] & 8: c = -c - (1 if i == 0 else 0)
        return p['t'] + c

    def _half(self):
        for i, p in enumerate(self.p):
            if p['len'] and not p['env'].reg & 0x20: p['len'] -= 1
            sw = p['sw']
            if p['swdiv'] == 0 and sw & 0x80 and sw & 7 and p['t'] >= 8 and self._sweep_target(i) <= 0x7FF:
                p['t'] = self._sweep_target(i)
            if p['swdiv'] == 0 or p['swreload']: p['swdiv'] = (sw >> 4) & 7; p['swreload'] = False
            else: p['swdiv'] -= 1
        if self.tri['len'] and not self.tri['ctl']: self.tri['len'] -= 1
        n = self.noi
        if n['len'] and not n['env'].reg & 0x20: n['len'] -= 1

    def _render(self, cycles):
        """render the next `cycles` CPU cycles into self.out with the current state"""
        n0 = int(self.cyc * RATE / CPU_HZ)
        self.cyc += cycles
        n = int(self.cyc * RATE / CPU_HZ) - n0
        if n <= 0: return
        cps = CPU_HZ / RATE
        rng = range(n)
        chans = []
        for i, p in enumerate(self.p):
            t = p['t']
            if p['len'] and t >= 8 and self._sweep_target(i) <= 0x7FF and p['env'].vol():
                step = cps / (2 * (t + 1)); ph = p['ph']; seq = DUTY[p['duty']]; vol = p['env'].vol()
                chans.append([seq[int(ph + k * step) & 7] * vol for k in rng])
                p['ph'] = (ph + n * step) % 8
            else: chans.append(None)
        t = self.tri
        if t['len'] and t['lin'] and t['t'] >= 2:
            step = cps / (t['t'] + 1); ph = t['ph']
            tri = [TRI[int(ph + k * step) & 31] for k in rng]
            t['ph'] = (ph + n * step) % 32
        else:
            tri = [TRI[int(t['ph']) & 31]] * n
        no = self.noi
        if no['len'] and no['env'].vol():
            seq = NOISE_SEQ[no['mode']]; L = len(seq); step = cps / no['per']; ph = no['ph']; vol = no['env'].vol()
            noi = [seq[int(ph + k * step) % L] * vol for k in rng]
            no['ph'] = (ph + n * step) % L
        else: noi = None
        d = self.dmc
        if d['active']:
            step = cps / d['rate']; bits = d['bits']; L = len(bits); ph = d['pos']; dm = []
            for k in rng:
                j = int(ph + k * step)
                if j >= L:
                    if d['loop']:
                        d['level'] = bits[-1]; self._dmc_start(); ph = -k * step; bits = d['bits']; L = len(bits); j = 0
                    else:
                        d['level'] = bits[-1]; d['active'] = False; dm.extend([d['level']] * (n - k)); break
                dm.append(bits[j])
            if d['active']: d['pos'] = ph + n * step
        else:
            dm = [d['level']] * n
        p1, p2 = chans
        z = [0] * n
        p1 = p1 or z; p2 = p2 or z; noi = noi or z
        PM, TM = PULSE_MIX, TND_MIX
        self.out.extend([PM[a + b] + TM[3 * c + 2 * e + f] for a, b, c, e, f in zip(p1, p2, tri, noi, dm)])

    def run_frame(self):
        """render one frame (FRAME_CYCLES), clocking the frame counter on the way"""
        left = FRAME_CYCLES
        steps = (7457, 7456, 7458, 7458, 7452) if self.five else (7457, 7456, 7458, 7457.5)
        while left > 0:
            nxt = steps[self.step] - self.fc
            if nxt > left:
                self._render(left); self.fc += left; left = 0; break
            self._render(nxt); left -= nxt; self.fc = 0.0
            s = self.step
            if self.five:
                if s != 3: self._quarter()
                if s in (1, 4): self._half()
                self.step = (s + 1) % 5
            else:
                self._quarter()
                if s in (1, 3): self._half()
                self.step = (s + 1) % 4

def render_track(nsf, track, frames, fade=0):
    """16-bit mono samples of an NSF track: INIT, then PLAY once per frame"""
    import musiclist
    cpu = musiclist.NSFCPU(nsf)
    apu = APU(cpu.mem)
    cpu.apu = []
    cpu.call(cpu.init, track, 0)
    for r, v in cpu.apu: apu.write(r, v)
    for f in range(frames):
        cpu.apu = []
        cpu.call(cpu.play)
        for r, v in cpu.apu: apu.write(r, v)
        apu.run_frame()
    # DC removal (first-order high-pass near 20 Hz, as an output capacitor) and scaling
    out = apu.out; a = 0.997; y = 0.0; prev = out[0] if out else 0.0
    n = len(out); fs = int(fade * RATE); res = bytearray(2 * n)
    for k, x in enumerate(out):
        y = a * (y + x - prev); prev = x
        g = 1.0 if k < n - fs else (n - k) / fs
        v = int(y * g * 40000)
        res[2 * k:2 * k + 2] = struct.pack('<h', -32768 if v < -32768 else 32767 if v > 32767 else v)
    return bytes(res)

def write_wav(path, pcm):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'wb') as f:
        f.write(b'RIFF' + struct.pack('<I', 36 + len(pcm)) + b'WAVEfmt ' +
                struct.pack('<IHHIIHH', 16, 1, 1, RATE, RATE * 2, 2, 16) + b'data' + struct.pack('<I', len(pcm)) + pcm)

MAX_FRAMES = 9000           # as musiclist.py: 2.5 minutes

def extract_music(rom, mod, d, wav, files, log):
    import makensf, musiclist
    name = mod['name']
    nsf, drv, tracks = makensf.build(name)
    rel = 'music/%s.nsf' % name
    os.makedirs(os.path.join(d, 'music'), exist_ok=True)
    with open(os.path.join(d, rel), 'wb') as f: f.write(nsf)
    files.append(rel)
    _, rows, const, other = musiclist.listing(name, MAX_FRAMES)
    comp = musiclist.COMPUTED.get(name, (set(), ''))
    out = dict(nsf=rel, driver_bank='$%03X' % drv.bank, request_byte='$%04X' % drv.request,
               requested_note=comp[1] or None, tracks=[])
    for r in rows:
        ent = dict(track=r['track'], request='$%02X' % r['request'], sound='$%02X' % r['sound'],
                   kind='music' if r['sound'] >= 0x28 else 'effect', requested=r['requested'],
                   length=dict(kind=r['kind'], frames=r['frames']), channels=[musiclist.CHANNEL[c] for c in sorted(r['chans'])] + (['DMC'] if r['dmc'] else []),
                   same_as_track=r['same'])
        if wav and r['kind'] != 'error':
            if r['same']:
                ent['wav'] = 'music/track_%02d.wav' % r['same']
            else:
                n = r['frames']
                if r['kind'] == 'ends': frames, fade = n + 30, 0
                elif r['kind'] in ('loops', 'repeats'): frames, fade = min(n + 600, MAX_FRAMES), 3
                else: frames, fade = n, 3
                pcm = render_track(nsf, r['track'] - 1, frames, fade)
                w = 'music/track_%02d.wav' % r['track']
                write_wav(os.path.join(d, w), pcm); files.append(w)
                ent['wav'] = w; ent['wav_frames'] = frames
        out['tracks'].append(ent)
    return out

# ---------------------------------------------------------------- index page, zip, CLI

def html_index(out, idxs):
    e = lambda s: str(s).replace('&', '&amp;').replace('<', '&lt;')
    h = ['<!DOCTYPE html><html><head><meta charset="utf-8"><title>VG Pocket assets</title>',
         '<style>body{font-family:sans-serif;background:#222;color:#ddd}img{image-rendering:pixelated;margin:2px;background:#444}'
         'a{color:#9cf}h2{border-top:1px solid #555;padding-top:8px}table{border-collapse:collapse}td{padding:1px 6px}</style></head><body>',
         '<h1>VG Pocket 50-in-1: extracted assets</h1>',
         '<p>Extracted from your own ROM dump by tools/extract_assets.py. Do not commit or share these files.</p><ul>']
    for i in idxs: h.append('<li><a href="#%s">%s</a> (%s)</li>' % (e(i['module']), e(i['title']), e(i['module'])))
    h.append('</ul>')
    for i in idxs:
        m = i['module']
        h.append('<h2 id="%s">%s <small>%s, ROM %s-%s</small></h2>' % (e(m), e(i['title']), e(m), *i['rom_window']))
        for s in i.get('skipped', []): h.append('<p>Not extracted: %s: %s</p>' % (e(s['what']), e(s['why'])))
        for st in i.get('stages', []):
            h.append('<p>Stage %d (record %s, palette %s)<br>' % (st['stage'], st['record'], st['palette']))
            if st.get('palette_png'): h.append('<img src="%s/%s"><br>' % (m, st['palette_png']))
            for sc in st['screens']:
                if sc.get('png'): h.append('<img src="%s/%s" title="%s screen %d">' % (m, sc['png'], sc['ppu'] or 'not loaded: block sheet,', sc['screen']))
            h.append('</p>')
        if i.get('tiles'):
            h.append('<p>Tile sheets:<br>' + ''.join('<img src="%s/%s" title="%s %s">' % (m, t['png'], t['rom'], t['format']) for t in i['tiles']) + '</p>')
        for b in i.get('sprites', {}).get('banks', []):
            if b.get('sheet'): h.append('<p>Sprite frames, bank %s%s (%d frames, %s):<br><img src="%s/%s"></p>' % (
                b['bank'], ', ' + e(b['group']) if b.get('group') else '', len(b['frames']), b['sprite_size'], m, b['sheet']))
        for r in i.get('sprites', {}).get('frames_built_in_ram', []):
            h.append('<p>Bank %s frame %d (%s) not drawn: %s</p>' % (r['bank'], r['frame'], e(', '.join(r['sub_games']) or 'no object'), e(r['not_drawn'])))
        mp = i.get('maps', {})
        for me in mp.get('maps', []):
            h.append('<p>Map %d (%s%d x %d screens%s): %s<br><a href="%s/%s"><img src="%s/%s" style="max-height:600px"></a></p>' % (
                me['map'], me['sub_game'] + ', ' if me.get('sub_game') else '', me['size_screens']['high'], me['size_screens']['wide'],
                '; graphics not verified: ' + e(me['graphics_not_verified']) if me.get('graphics_not_verified') else '', e(me['use']),
                m, me['png'], m, me['png']))
            for u in me.get('unlisted_screens', []):
                h.append('<p>Unlisted screen %s: %s<br><img src="%s/%s"></p>' % (u['rom'], e(u['note']), m, u['png']))
        for me in mp.get('not_maps', []):
            h.append('<p>Map table entry %d (record %s) is not a map: %s</p>' % (me['map'], me['record'], e(me['not_a_map'])))
        for g in i.get('shooter_sprites', []):
            h.append('<p>%s sprites (own sprite lists, bank %s)%s</p>' % (e(g['sub_game']), g['bank'], ': ' + e(g['skipped']) if g.get('skipped') else ''))
            for se in g.get('sets', []):
                if se.get('sheet'):
                    h.append('<p>%s (%d frames, CHR bank %s): %s<br><img src="%s/%s"></p>' % (
                        e(se['set']), len(se['frames']), se['chr_bank'], e(se['evidence']), m, se['sheet']))
        es = i.get('starfighter')
        if es:
            h.append('<p>%s</p>' % e(es['note']))
            for sc in es['scenes']:
                if sc.get('same_as_scene') is not None:
                    h.append('<p>Scene %d (%s): same screens as scene %d</p>' % (sc['scene'], e(sc['name']), sc['same_as_scene'])); continue
                h.append('<p>Scene %d (%s), palette %s<br>' % (sc['scene'], e(sc['name']), sc['palette']))
                if sc.get('palette_png'): h.append('<img src="%s/%s"><br>' % (m, sc['palette_png']))
                h.append(''.join('<img src="%s/%s" title="%s">' % (m, s['png'], s['ppu']) for s in sc['screens'] if s.get('png')) + '</p>')
            for rd in es['rounds']:
                h.append('<p>Round %d map (%d x %d screens), palette %s: %s<br>' % (
                    rd['round'], rd['size_screens']['high'], rd['size_screens']['wide'], rd['palette'], e(rd.get('start', ''))))
                if rd.get('palette_png'): h.append('<img src="%s/%s"><br>' % (m, rd['palette_png']))
                h.append('<a href="%s/%s"><img src="%s/%s" style="max-height:600px"></a></p>' % (m, rd['png'], m, rd['png']))
            h.append('<p>%s</p>' % e(es['metasprite_note']))
            for ms in es['metasprites']:
                h.append('<p>Metasprites %s (%s, %d frames, drawn with %s):<br><img src="%s/%s"></p>' % (
                    e(ms['set']), e(ms['table']), len(ms['frames']), e(ms['drawn_with']), m, ms['sheet']))
        mu = i.get('music')
        if mu:
            h.append('<p>Music and effects: <a href="%s/%s">%s</a></p><table>' % (m, mu['nsf'], e(mu['nsf'])))
            h.append('<tr><th>track</th><th>request</th><th>kind</th><th>requested</th><th>length</th><th>WAV</th></tr>')
            for t in mu['tracks']:
                w = '<a href="%s/%s">wav</a>' % (m, t['wav']) if t.get('wav') else ''
                h.append('<tr><td>%d</td><td>%s</td><td>%s</td><td>%s</td><td>%s %d</td><td>%s</td></tr>' % (
                    t['track'], t['request'], t['kind'], t['requested'], t['length']['kind'], t['length']['frames'], w))
            h.append('</table>')
    h.append('</body></html>\n')
    with open(os.path.join(out, 'index.html'), 'w') as f: f.write('\n'.join(h))

def make_zip(out, path):
    with zipfile.ZipFile(path, 'w', zipfile.ZIP_DEFLATED) as z:
        for dp, dn, fn in os.walk(out):
            dn.sort()
            for n in sorted(fn):
                p = os.path.join(dp, n)
                zi = zipfile.ZipInfo(os.path.join('vgpocket_assets', os.path.relpath(p, out)), (1980, 1, 1, 0, 0, 0))
                zi.compress_type = zipfile.ZIP_DEFLATED; zi.external_attr = 0o644 << 16
                with open(p, 'rb') as f: z.writestr(zi, f.read())

def safe_path(p, what):
    """refuse paths inside the repository other than under build/"""
    a = os.path.realpath(p)
    root = os.path.realpath(ROOT)
    if (a + os.sep).startswith(root + os.sep) and not (a + os.sep).startswith(os.path.join(root, 'build') + os.sep):
        sys.exit('extract_assets: refusing to write %s %s inside the repository outside build/' % (what, p))
    return a

def load_rom(path):
    data = open(path, 'rb').read()
    body = data[16:] if data[:4] == b'NES\x1a' and len(data) == 0x400010 else data
    if hashlib.sha1(body).hexdigest() != SHA1:
        sys.exit('extract_assets: %s is not the VG Pocket 50-in-1 ROM (SHA-1 %s, expected %s)' % (path, hashlib.sha1(body).hexdigest(), SHA1))
    return body

def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0], formatter_class=argparse.RawDescriptionHelpFormatter,
                                 epilog='\n'.join(__doc__.split('\n')[7:]))
    ap.add_argument('modules', nargs='*', metavar='MODULE')
    ap.add_argument('--rom', default=os.path.join(ROOT, 'baserom.bin'))
    ap.add_argument('--out', default=os.path.join(ROOT, 'build', 'assets'))
    ap.add_argument('--what', default=','.join(WHAT), help='comma-separated: ' + ','.join(WHAT))
    ap.add_argument('--wav', action='store_true', help='also render each distinct track to WAV (pure Python; about 2 minutes for all modules)')
    ap.add_argument('--zip', nargs='?', const=os.path.join(ROOT, 'build', 'vgpocket_assets.zip'), metavar='FILE',
                    help='pack OUT into one zip file (default build/vgpocket_assets.zip)')
    ap.add_argument('--list', action='store_true', help='list the modules and exit')
    a = ap.parse_args()
    what = set(w.strip() for w in a.what.split(',') if w.strip())
    bad = what - set(WHAT)
    if bad: ap.error('unknown --what: %s' % ', '.join(sorted(bad)))
    rom = load_rom(a.rom)
    vg._rom = rom
    vg.ROM_PATH = os.path.abspath(a.rom)
    mods = module_list()
    if a.list:
        for m in mods: print('%-26s %s' % (m['name'], m['title']))
        return
    names = [m['name'] for m in mods]
    for n in a.modules:
        if n not in names: ap.error('unknown module %s (see --list)' % n)
    sel = [m for m in mods if not a.modules or m['name'] in a.modules]
    out = safe_path(a.out, 'output')
    zp = safe_path(a.zip, 'zip') if a.zip else None
    os.makedirs(out, exist_ok=True)
    t0 = time.time(); idxs = []
    for m in sel:
        t1 = time.time()
        i = extract_module(rom, m, out, what, a.wav)
        idxs.append(i)
        print('%-26s %4d files  %5.1f s%s' % (m['name'], len(i['files']), time.time() - t1,
              ''.join('  [skipped %s]' % s['what'] for s in i['skipped'])))
    # the top-level page lists every module extracted so far
    allidx = []
    for m in mods:
        p = os.path.join(out, m['name'], 'index.json')
        if os.path.exists(p): allidx.append(json.load(open(p)))
    html_index(out, allidx)
    write_json(os.path.join(out, 'index.json'), dict(modules=[dict(module=i['module'], title=i['title'], index=i['module'] + '/index.json') for i in allidx]))
    print('%d modules in %.1f s -> %s' % (len(sel), time.time() - t0, out))
    if zp:
        os.makedirs(os.path.dirname(zp), exist_ok=True)
        make_zip(out, zp)
        print('zip: %s (%d KB)' % (zp, os.path.getsize(zp) // 1024))

if __name__ == '__main__':
    main()
