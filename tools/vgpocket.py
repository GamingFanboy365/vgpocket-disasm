"""Facts about the VG Pocket 50-in-1 ROM (VT09 OneBus, 4 MiB), read from baserom.bin.

All addresses here were found by disassembling the boot menu (src/menu); see
docs/rom_map.md. The ROM file itself is not part of this repository.
"""
import os, hashlib
HERE = os.path.dirname(os.path.abspath(__file__))
ROM_PATH = os.environ.get('VGPOCKET_ROM', os.path.join(HERE, '..', 'baserom.bin'))
SHA1 = 'c59dab0e43d364f59eb3a138abb585bc54e5d674'
MD5 = 'bb174a2cf5a8b088660bb2c552db99a5'
SIZE = 0x400000

_rom = None
def rom():
    global _rom
    if _rom is None:
        _rom = open(ROM_PATH, 'rb').read()
        if len(_rom) == SIZE + 16 and _rom[:4] == b'NES\x1a':
            _rom = _rom[16:]
    return _rom

# The boot menu runs with $4100=$00 $410B=$08: a 512 KiB window at file 0,
# fixed banks $C000-$FFFF = file $07C000-$07FFFF.
MENU_C000 = 0x07C000
def menu_byte(cpu):            # CPU address $C000-$FFFF of the boot menu
    return rom()[MENU_C000 + cpu - 0xC000]

NUM_GAMES = 50
T_SUBGAME = 0xCC38     # -> $01FF on launch: game number inside a shared engine block
T_CHRBASE = 0xCC6A     # -> $01FE: CHR base the game kernel copies to RAM $48
T_2018    = 0xCC9C     # -> $2018 (and $01FD): CHR intermediate bank
T_201A    = 0xCCCE     # -> $201A: CHR middle mask/RV6
T_410A    = 0xCD00     # -> $410A: PRG middle bank (PQ3)
T_410B    = 0xCD32     # -> $410B: PRG window size
T_4106    = 0xCD64     # -> $4106
T_4100    = 0xCD96     # -> $4100: PRG/CHR outer bank
T_NAMEPTR = 0xC96D     # 50 x word: game name strings
T_ORDER   = 0xCC06     # 50 x byte: menu position -> game index
T_CATSTART = 0xC495    # 5 x byte: first menu position of each category
T_CATCOUNT = 0xC49A    # 5 x byte: number of games in each category
CATEGORIES = ['Action', 'Racing', 'Shooting', 'Sports', 'Wits']

def name(i):
    a = menu_byte(T_NAMEPTR + 2 * i) | menu_byte(T_NAMEPTR + 2 * i + 1) << 8
    s = b''
    while menu_byte(a): s += bytes([menu_byte(a)]); a += 1
    return s.decode('ascii')

def launch(i):
    t = lambda base: menu_byte(base + i)
    return dict(sub=t(T_SUBGAME), chrbase=t(T_CHRBASE), r2018=t(T_2018), r201A=t(T_201A),
                r410A=t(T_410A), r410B=t(T_410B), r4106=t(T_4106), r4100=t(T_4100))

def window(i=None, r4100=None, r410B=None, r410A=None):
    """PRG window (file start, size) a game runs in."""
    if i is not None:
        L = launch(i); r4100, r410B, r410A = L['r4100'], L['r410B'], L['r410A']
    ps = r410B & 7
    mask = 0xFF if ps == 7 else 0x3F >> ps
    orv = (r410A | (r4100 >> 4) << 8) & ~mask
    return orv * 0x2000, (mask + 1) * 0x2000

def vectors(i):
    s, n = window(i); v = rom()[s + n - 6:s + n]
    return dict(nmi=v[0] | v[1] << 8, reset=v[2] | v[3] << 8, irq=v[4] | v[5] << 8)

def menu_lists():
    out = []
    for c in range(5):
        st, n = menu_byte(T_CATSTART + c), menu_byte(T_CATCOUNT + c)
        out.append([menu_byte(T_ORDER + st + k) for k in range(n)])
    return out

def menu_position(i):
    for c, lst in enumerate(menu_lists()):
        if i in lst: return c, lst.index(i)
    raise KeyError(i)

def check():
    h = hashlib.sha1(rom()).hexdigest()
    return h == SHA1

if __name__ == '__main__':
    print('ROM ok' if check() else 'ROM sha1 mismatch!')
    for c, lst in enumerate(menu_lists()):
        print(CATEGORIES[c])
        for i in lst:
            s, n = window(i); L = launch(i); v = vectors(i)
            print('  %2d  %-20s window %06X-%06X sub %d  reset $%04X' % (i, name(i), s, s + n - 1, L['sub'], v['reset']))
