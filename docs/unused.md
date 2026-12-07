# Unused and hidden content

Everything here was found in the ROM and checked in the emulator (furb_cli with
`tools/furb_cdl_patch.py`) unless it says otherwise.

## Hardware test mode

The boot menu contains a factory test that ordinary play never shows.

**How to open it:** hold **A and B** while switching the unit on. The check only happens on a
cold start: when the menu finds its warm-boot signature in RAM (`$0FFC-$0FFF` = 00 55 AA FF,
written once the player leaves the title screen) it skips the test entirely.

```
; menu, fixed bank (file $07C280)
    jsr CheckWarmBootSignature
    beq @warm                  ; signature present: returning from a game
    jsr LD442
    lda $36                    ; held buttons, pad 1
    ora $37                    ; held buttons, pad 2
    and #$C0                   ; A and B
    cmp #$C0
    bne @normal
    jsr HardwareTest           ; $C2C9
```

**Screen 1: version and controls.** The screen shows

```
VERSION 0E5EACE5
TESTRAM  FAIL
```

and two controller pictures, one per pad, whose buttons light up while held. The version digits
are the eight bytes at CPU $E001 (file $07E001): 00 0E 05 0E 0A 0C 0E 05.

The RAM test never runs. The routine that should perform it (`$C8F9`) only stores 1 in `$CB`, and
`$CB` = 1 selects the word FAIL, so the screen always reports a failure, on real hardware too.

**Screen 2: colour test.** Holding **A and Down** moves on to a full-screen colour test. Each press
of A steps through five colours, read from the table at $C351: $30 (white), $06 (red), $2A (green),
$02 (blue) and $0D (black), then back to white. There is no way out except switching off.

## Aero Engine, the hidden game in the shared engine

Ten games live in one 128 KB program at $020000-$03FFFF (`src/engine10`). The menu chooses
which one runs through the sub-game byte it leaves at `$01FF` (see [rom_map.md](rom_map.md)). The
nine menu entries that use this program pass sub-games 0, 1, 2, 3, 5, 6, 7, 8 and 9. **Sub-game 4
is never used.**

The engine has exactly ten sub-games: two ten-entry tables at CPU $C25E and $C272 give each one
its NMI and IRQ handlers, and sub-game 4 has its own pair ($F84E and $F930). Launching it
(`tools/playgame.py FURB ROM 0 OUT --sub 4`) gives a complete horizontally scrolling space shooter: a blue fighter flies
right over a star field, with a status bar showing a row of orange markers, an `LV` counter and
`TOP SCORE`. It has a working pause screen. It has no title in the menu's name list. The game is known as *Aero Engine*, the name it has on
other plug-and-play systems such as a DreamGEAR 25-in-1 unit
([Plug & Play TV Games Wiki](https://plugplaytvgames.fandom.com/wiki/25_Games)) ([wiki article](../wiki/Aero_Engine.wiki)).

## Leftover files

When the ROM image was put together, unused space was not cleared. Several areas hold pieces of
files from the developers' computers. Some are stored as two byte streams interleaved in 16-byte
blocks, as if a 16-bit image had been split for two 8-bit chips; `tools/leftovers.py` reverses
that (`deint(data, 16)`) and writes the decoded text to `build/leftovers/` (not committed).

| File range | Program around it | Layout | What it is |
|---|---|---|---|
| $010A00-$010AFF, $010C00-$010FFF | Menu | plain | End of a Sunplus u'nSP assembler listing: `// End Table`, `0 error(s), 0 warning(s).`, symbols such as `__RES_SPGAPP_ACT` and `_WDiv_L8`. |
| $014C00-$014FFF | Menu | plain | u'nSP assembly source, e.g. `R1 = [_V_TX_H_Offset+0xB2]`. |
| $1D4000-$1D5FFF | Smart Monkey | 16-byte interleave | 6502 data source: palettes (`CARTOON_PAL00`-`03`), music tables (`MUSIC_ADDRESS_TAB_1`, `MUSIC_DATA`, `INSE_TAB`, `INSE_DATA1`-`49`, `CHANNEL_3_EFFECT_DATA`) and labels named after addresses (`MB8DA9`, `MB913C`), written with `DFB` directives. |
| $272A00-$272CFF | Free Throws | 16-byte interleave | The MS-DOS extended error message table (`Sharing violation`, `Lock violation`, `Invalid disk change`, `FCB unavailable`, `Code page mismatch` ...), from the memory of the PC that built the image. |
| $301F00-$301FFF | Egg Catcher | 16-byte interleave | Kernel RAM equates: `EVTConvert: EQU EVT_BEG+EVTMaxNum*$17`, `EVTParent`, `EVTSpeed`, `EVTAngle`, `EVTHealth`. |
| $304000-$3057FF | Egg Catcher | 16-byte interleave | Source of the JungleTac kernel's start-up code and main loop (see below). |
| $322800-$323FFF | Target Shoot | 16-byte interleave | Listing from a Sunplus C compiler with debug records, e.g. `.stabs "WORD:t30=9",128,0,0,0`. |

The Sunplus u'nSP is a 16-bit microcontroller family unrelated to the 6502 in the VG Pocket.
Those leftovers suggest the same machines were also used for u'nSP projects.

### The kernel source

The longest leftover is about 200 lines of the 6502 source of the library every game is built
on. It names the routines that this disassembly uses (`ProMain`, `WaitHBL`, `InitC3Chip`,
`ClearPalette`, `ClearPPUBuffer`, `ClearCPUBuffer`, `InitAudio`, `SetVect`, `EnableNMIInit`,
`DarkSceneInit`, `PM_L0`, `AllEVTCVTFun`, `AllEVTPosiFun`, `PlayerRunFun`, `AllEVTRunFun`,
`AllEVTActFun`, `AllEVTDispFun`), with local labels like `WHBL_L0` and `CCB_L0`.

It begins:

```
;=======================================================================================+
;                                       All General Physical Init                       +
;=======================================================================================+
ProMain:                CLD                             ; Set Hex Mode
                        SEI                             ; Disable Irq
                        LDX     #0FFH
                        TXS                             ; Set Stack Top Point(0X01FF)
                        LDA     #000H
                        STA     Port2000Reg
                        STA     Port2001Reg             ; Clear Port2000 And Port2001
                        STA     Port2005Reg             ; Clear Port2005X
                        STA     Port2005Reg             ; Clear Port2005Y
IF      JT5CPU  ==      1
                        STA     Port4103Reg
ELSE
                        STA     PortE000Reg
                        LDA     #$80
                        STA     PortA001Reg
ENDI
```

The `IF JT5CPU == 1` block shows the kernel was written to build for two kinds of hardware.
`$4103` is a VT timer register (IRQ off). `$E000` and `$A001` are MMC3 registers (IRQ disable
and PRG-RAM protect), so the same source could also produce a cartridge game for an MMC3-style
board. The stand-alone games are the `JT5CPU` build. The shared engine's reset code writes
$E000 instead (`src/engine10`, $F512), so it was built with the cartridge setting.

## Unused content in individual games

### Fire Fight: title screen

Fire Fight has a complete title screen ("FIRE FIGHTER", a firefighter with a hose, "PUSH START
BUTTON") that is never shown. Its state handler (CPU $A001, bank at file $0C0000) dispatches
through a 16-entry table at $A008. State 0 ($A028) jumps straight to state $44, the stage set-up.
The title set-up routine at $A036 sits right after it but is not in the table; it loads "stage 0"
(the title graphics, tiles from $0C8020) and sets state 1, whose handler ($A065) waits for A and
then sets state $44. Patching the first table entry to $A036 (file $0C0008: `28` -> `36`)
restores the title screen. See [wiki/Fire_Fight.wiki](../wiki/Fire_Fight.wiki).

### Dragon's Tail: title screen

Dragon's Tail has a finished title screen reading "DRAGON FIRE" (yellow outlined letters) and
"PRESS START", which is never shown. The game uses the kernel's two-level state numbers
(`$2F`: high nibble = major state, low nibble = minor state; SetStateMajor at $E15E).
The major dispatch at CPU $D90F (`LDA $2F / LSR x4 / JSR $E149`) has entries
0:$D926, 1:$D942, 2:$D948, 3:$D953, 4:$D9FA.

* Major 2 ($D948) sets state $40, so the start-up goes $10 -> $20 -> $40 and skips major 3.
  No `LDA #$3x / JSR $E15E` exists anywhere in the program.
* Major 3's minor table ($D95A) has two entries. State $30 ($D95E) loads stage 0 of the stage
  table at $D729 (the title picture) through $DA07 and sets $31. State $31 ($D9F9) is a lone `RTS`,
  so the title could never start the game.
* The opening screen seen in normal play, "STAGE: 01", is stage 2 of the same table (state $40, $C4E7).

Patching file $33D949 `40` -> `30` sends the start-up into major 3, and the title appears and stays.
"Dragon Fire" is also the name of this game on the 25 Games plug-and-play unit.

The same unreached "major 3" exists in most games built on this template
(Quick Shot, Leap, Fun Moves, Chuck Holes, Egg Catcher, Target Shoot, Flying Fish, Bulls-eye,
Grow and Mow, Jewels, Paint, Sea Destroyer, Surfs Up). When forced on, it either does nothing
useful, starts the game, or shows the same title screen that normal play already shows
(checked for Quick Shot, Fun Moves, Chuck Holes and Grow and Mow), so among the games checked Dragon's Tail is the only
one where it hides a screen not otherwise seen. Leap was not checked: its major-2 handler does not
set the state with a simple `LDA #$40`.

### Patch'n Go: title screen

Patch'n Go's stage table (file $2DC001, read by `tools/stages.py`) has three entries:
0 is the garden seen in play, 1 is the "STAGE CLEAR / TIME / BONUS / EXIT / NEXT STAGE" tally, and
2 is a title screen reading "BUY DRUG" (large orange letters with green creatures on a starry
purple sky) with a small blinking "START". The game is listed as Patch'n Go in the menu and starts
straight on the garden.

Each stage has a small loader in the program bank, all with the same shape
(`LDA #0 / STA $58 / LDA #0 / STA $59 / LDA #k / JSR LoadStageNumber`, then map bank 5 and load the palettes):

| Stage | Loader | Called from |
|---|---|---|
| 0 | $C306 | $C209 (game start) |
| 1 | $D2CE | $D1EF (play code, when the check on $0808 fails) |
| 2 | $D504 | nowhere |

$D504 follows an RTS. No JSR, JMP or address word for $D504 (or $D503) exists anywhere in the
game's 64 KB ($2D0000-$2DFFFF), so the title is never shown.

Patching file $2DC209 `20 06 C3` -> `20 04 D5` (JSR $C306 -> JSR $D504) makes the game start on
this screen. It then stays there with START blinking (2,400 frames tested, no buttons pressed).

### Smart Monkey: title screen and two-player mode

Stage 1 of the stage table (file $1DC001) is a title picture: two monkeys on a log with "1PLAYER" and
"2PLAYERS". The routine that shows it starts at $C2C9 (after the RTS at $C2C8):

* `LDA #$55 / STA $0702 / LDA #$B0 / STA $0703`: cursor position; then `LDA #1 / JSR $E9A9` (LoadStageNumber) loads stage 1.
* A loop reads PadHeld ($36): Down (`& $04`) sets $0703 to $C0, Up (`& $08`) sets it to $B0; A (`PadPressed & $80`) leaves.

No JSR, JMP or address word for $C2C9 exists in the game's window ($1C0000-$1DFFFF). The two
`4C C8 C2` hits are jumps to the RTS before it.

The main loop at $C139 still does `LDA $0703 / CMP #$C0 / BNE $C159`, and the skipped bytes at
$C154 are `LDA #3 / STA $0629`. $0628 and $0629 are handled alike by $C196 and $C23D (each plays a
turn when its byte is non-zero), so $0629 is apparently player 2's lives. Nothing else sets $0703 to
$C0, so two-player mode is unreachable.

Patching file $1DC145 `20 E7 E9` -> `20 C9 C2` (JSR SetSprites8x16 -> JSR $C2C9 at the top of the
main loop) shows the title before each game; A starts play.

### Stages that random play missed but the game uses

A check of every stage table against the play logs found these records never read in play. Each
was traced to its loader:

| Game | Stage | Shows | Loaded by | Reached from |
|---|---|---|---|---|
| Matching Diamonds | 3 | "Congratulations / Level Completed !" | $C3D3 | `JMP $C3D3` at $C3B6 |
| Matching Diamonds | 0 | Ending, "Thank you for playing this -Happy Diamond Game-" | $C4A3 | `BEQ` at $C450 when $068A = $11 |
| Pool Pro | 4, 5 | Round tally; "VICTORY" picture | $CBC7 | `JMP $CBC7` at $AB5F and $ACE5 (bank $10D) |
| Patch'n Go | 1 | "STAGE CLEAR" tally | $D2CE | `JSR $D2CE` at $D1EF |

The other unread records are later levels (the stage viewer shows other play areas): Fire Fight
2-10, Quick Shot 2-3, Get it Right 1 (a second board), Paddle Ball 1-7 (other backgrounds) and Paint
1-12 (the maze in other colours).
Sky Fighter's single record is its play area, which play does show (its record is apparently read some other way).
