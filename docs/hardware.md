# Hardware

The VG Pocket is a handheld famiclone made by JungleTac and sold by PDP. Its system-on-chip is a
V.R. Technology "OneBus" part. The game code uses the VT09 register set, so this project uses
NES 2.0 mapper 256, submapper 0, extended console type 8 (VT09) when running the ROM in an
emulator:

```
4E 45 53 1A 00 00 00 0B 01 01 00 00 00 08 00 00
```

`tools/build.py --nes` writes `build/vgpocket.nes` with this header.

The register descriptions below come from the NESdev wiki pages
[VT02+ PRG-ROM Bankswitching](https://www.nesdev.org/wiki/VT02+_PRG-ROM_Bankswitching),
[VT02+ Registers](https://www.nesdev.org/wiki/VT02+_Registers),
[VT02+ Video Modes](https://www.nesdev.org/wiki/VT02+_Video_Modes) and
[VT02+ CHR Pattern Data Layout](https://www.nesdev.org/wiki/VT02+_CHR_Pattern_Data_Layout).
Anything marked *observed* was worked out from this ROM and is not on those pages.

## PRG banking

The CPU sees four 8 KB banks at $8000, $A000, $C000 and $E000. An 8 KB bank number is built from
three parts:

```
bank = (inner & mask) | (middle & ~mask) | (outer << 8)
```

| Register | Role |
|---|---|
| $4100 bits 7-4 | Outer bank: selects a 2 MB block. Games 20-49 use $10 (the second 2 MB). |
| $410A | Middle bank (PQ3): fills the bits the mask removes from the inner bank. |
| $410B bits 2-0 | Window size (PS): 0 = 512 KB, 1 = 256 KB, 2 = 128 KB, 3 = 64 KB, 4 = 32 KB, 5 = 16 KB, 6 = 8 KB, 7 = 2 MB. |
| $410B bit 6 | PQ2EN: when set, $4109 selects the $C000 bank. No game here sets it. |
| $4107 / $4108 | Inner bank for $8000 / $A000 (PQ0 / PQ1). |
| $4109 | Inner bank for $C000 when PQ2EN is set. |

With PQ2EN clear, $C000 and $E000 are the last two banks of the window. Every game is laid out
that way: its two final 8 KB banks hold the kernel and the vectors.

At power-on the registers are zero, so the CPU sees the first 512 KB of the ROM and runs the menu's
reset code at file $07C000-$07FFFF. The menu then writes $410B = $08 (*observed*; bit 3 is not
described on the pages above).

The three window sizes used by games, with the $410B values the menu writes: $02 or $0A (128 KB),
$09 (256 KB) and $0B (64 KB). See [rom_map.md](rom_map.md) for every game's values.

## Graphics

There is no CHR ROM. The PPU fetches tiles from the same 4 MB ROM through the VT video bank
registers ($2012-$2018, $201A and the low nibble of $4100). The games use the VT 4bpp modes, which
give 16 colours per tile:

| Register | Role |
|---|---|
| $2010 bit 1 (BK16EN) | 4bpp background tiles |
| $2010 bit 2 (SP16EN) | 4bpp sprite tiles |
| $2010 bit 6 (V16BEN) | 16-bit video data bus |

Two 32-byte tile layouts appear in the ROM. With the 8-bit bus, a tile is a normal 2bpp tile
(planes 0 and 1) followed by a second one (planes 2 and 3). With the 16-bit bus, the even bytes
form the low 2bpp tile and the odd bytes the high one. `tools/tiles.py` draws both
(`--bpp4` and `--bpp4w`); Patch'n Go, for example, uses the 16-bit layout.

## Handheld board I/O (*observed*)

These addresses are used by the menu and kernel but are not standard VT09 registers as far as
the pages above describe them.

| Address | Use |
|---|---|
| $4112, $4113 | `LcdInit` ($C92E in the menu) and `LcdSendByte` ($C94D) shift bytes out through $4112 bit 7, strobing $4113, to set up the LCD controller. The menu sends $0A and $AE. |
| $412C bit 7 | A button or switch input; the menu acts when it changes (menu bank $3C, $8D20-$8DDB). |
| $411C | The menu and every game write $04 here after that input changes, and after three minutes without a button (below), then spoil the warm-boot signature. This is most likely the power-off control. The emulator ignores the write, and its effect has not been observed on hardware. |

The menu and every game (in the sound driver's bank, e.g. Globs $8D70) keep an idle counter at
$0FF2/$0FF3 that any held button resets. When it reaches the limit in $0FF6/$0FF7, which the menu sets to
$2A30 (10,800 frames, three minutes), the code writes $04 to $411C and spoils the warm-boot signature, as
after a press of the power button: apparently an automatic switch-off. In the emulator the menu, Globs,
Rainbows, Sky Fighter and Road Works all did this when left alone; there the write has no effect and the
game simply goes on.

## Warm boot

When the player leaves the title screen, the menu writes the bytes 00 55 AA FF to RAM
$0FFC-$0FFF (`SetWarmBootSignature`, $C919). On reset, `CheckWarmBootSignature` ($C8FE) looks
for them, so the menu can tell a cold power-on from a return from a game: on a warm start it skips
its power-on set-up and reloads the category kept in $0FFA. The A+B
[hardware test](unused.md#hardware-test-mode) is only checked on a cold start.
