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
`TOP SCORE`. It has a working pause screen. It has no title in the menu's name list, but the engine's unused TV TILT BOY menu (stage 2, see
below) lists *Aero Engine* in the place that matches sub-game 4. The same name is used on
other plug-and-play systems such as a DreamGEAR 25-in-1 unit
([Plug & Play TV Games Wiki](https://plugplaytvgames.fandom.com/wiki/25_Games)) ([wiki article](../wiki/Aero_Engine.wiki)).

## Leftover files

When the ROM image was put together, unused space was not cleared. Several areas hold pieces of
files from the developers' computers. Some are stored as two byte streams interleaved in 16-byte
blocks (see the note below the table); `tools/leftovers.py` reverses
that (`deint(data, 16)`) and writes the decoded text to `build/leftovers/` (not committed).

| File range | Program around it | Layout | What it is |
|---|---|---|---|
| $010A00-$010AFF, $010C00-$010FFF | Menu | plain | End of a Sunplus u'nSP assembler listing: `// End Table`, `0 error(s), 0 warning(s).`, symbols such as `__RES_SPGAPP_ACT` and `_WDiv_L8`. |
| $014C00-$014FFF | Menu | plain | u'nSP assembly source, e.g. `R1 = [_V_TX_H_Offset+0xB2]`. |
| $1D4000-$1D5FFF | Smart Monkey | 16-byte interleave | 6502 data source: palettes (`CARTOON_PAL00`-`03`), music tables (`MUSIC_ADDRESS_TAB_1`, `MUSIC_DATA`, `INSE_TAB`, `INSE_DATA1`-`49`, `CHANNEL_3_EFFECT_DATA`) and labels named after addresses (`MB8DA9`, `MB913C`), written with `DFB` directives. |
| $272400-$2729FF | Free Throws | 16-bit text cells, mixed | Dialog texts of a DOS debugger in two-byte screen cells (character and colour): `Call Stack`, `Breakpoint List`, `Condition`, `Pass Count`, `File Name`, `Line Number`, `Modify`, `Breakpoint At Function`, `Symbol Name`, with buttons `OK`, `Cancel`, `Help`. |
| $272A00-$272DDC | Free Throws | 16-byte interleave | The MS-DOS extended error message table (`Sharing violation`, `Lock violation`, `Invalid disk change`, `FCB unavailable`, `Code page mismatch` ... `Required system component not installed`), from the memory of the PC that built the image. |
| $2731A7-$273FFF | Free Throws | byte interleave | Two byte streams interleaved byte by byte; each holds x86 real-mode code with `INT 21h` calls (`CD 21`), a test for the `MZ` signature and the texts `[Options]` and `LoadTop=0`, apparently parts of a DOS program. |
| $301F00-$301FFF | Egg Catcher | 16-byte interleave | Kernel RAM equates: `EVTConvert: EQU EVT_BEG+EVTMaxNum*$17`, `EVTParent`, `EVTSpeed`, `EVTAngle`, `EVTHealth`. |
| $304000-$3057FF | Egg Catcher | 16-byte interleave | Source of the JungleTac kernel's start-up code and main loop (see below). |
| $322800-$323FFF | Target Shoot | 16-byte interleave | Listing from a Sunplus C compiler with debug records, e.g. `.stabs "WORD:t30=9",128,0,0,0`. |
| $132000-$133FFF | Leap | 16-byte interleave | Not text but x86 machine code: after de-interleaving, the 8 KB holds 77 function prologues (`55 8B EC`, push bp / mov bp,sp). Nothing in Leap maps this bank. |
| $0E3400-$0E37FF, $0E3C00-$0E3FFF, $0E4400-$0E47FF, $0E4C00-$0E4FFF | Fire Fight | 16-byte interleave | Not text: four pieces of one RealMedia (.rm) movie file with RV40 video, in the unused second half of four 2 KB sprite banks. After de-interleaving, a RealMedia data packet header (stream 1) stands at $0E36C9, $0E3C98, $0E4748 and $0E4C30, with timestamps of 541.041, 541.125, 541.125 and 541.208 seconds: about nine minutes into the film. The pieces lie at their natural distances (the hidden middle part of one picture needs exactly the 1,370 bytes between two of them), so the tiles were written over one continuous buffer. |
| $0E0400-$0E07FF, $0E1600-$0E17FF, $0E2C00-$0E2FFF | Fire Fight | 16-byte interleave | 6502 assembler source for tile data, in the unused part of three 2 KB sprite banks: lines of `DFB` with the 32 bytes of one tile and its tile number as a comment, e.g. `DFB $FF,$FF,$7F,$3F,` ... `;BD`, with CR LF line ends. The comments run `;BC`-`;C2`, `;DE`-`;E0` and `;116`-`;11C`. The tile data that the text gives was searched for in the ROM and is not there. |
| $300400-$3007FF, $300E00-$300FFF | Egg Catcher | 16-byte interleave | In the unused parts of the sprite bank: the end of a linker's bank list (`Bank005: Begin=0A000 End=0BC9A.`, the fields separated by tabs; the entries for banks 4 to 7 of a program are there, the first and last cut off), then the command line of a conversion tool, `D:\JT5SDK\PROJECTS\CATCHT~1\HEX2BIN.EXE` with the arguments `MOTO.HEX`, `MOTO.BIN`, `01` and `2000` after it, each ended by a zero byte, and a table of records named `CON_0156` to `CON_016B` (the name before them is cut to `ON_0155`); the second area holds `CON_019C` to `CON_01AB`. The bank ends in the list are not those of Egg Catcher's own banks. `tools/leftovers.py` does not find these areas (too few printable bytes). |
| $384200-$3847FF | Paint | 16-byte interleave | Not text but x86 machine code, in the unused rest of the first sprite page: after de-interleaving, the 1.5 KB holds 13 function prologues (`55 8B EC`) and 13 `5D CB` (pop bp / retf) endings; no `INT 21h` call and no text. |
| $305A00-$305FFF | Egg Catcher | 16-byte interleave | Not text: a piece of an MP3 file (MPEG-1 Layer III, 128 kbit/s, 44.1 kHz, joint stereo). After de-interleaving, three frame headers (`FF FB 93 64`) stand 418 bytes apart, the frame length that header gives; an MP3 decoder accepts the piece. It is about a tenth of a second of sound. |

The Sunplus u'nSP is a 16-bit microcontroller family unrelated to the 6502 in the VG Pocket.
Those leftovers suggest the same machines were also used for u'nSP projects.

The 16-byte interleave is the layout of 4bpp tiles on the 16-bit video bus ($2010 bit 6, see
[hardware.md](hardware.md)): in each 32-byte tile the even bytes are bit planes 0-1 and the odd
bytes are planes 2-3. This suggests the leftovers are memory contents that the image-building
tools handled as if they were tile data. The movie and music pieces show what else was open on
that computer. The Fire Fight, Egg Catcher ($300400, $300E00) and Paint pieces lie inside sprite
banks, in tile positions that no sprite uses; the last 64 bytes of a 2 KB bank can still be
fetched by the PPU (as the tiles of empty sprite slots) although they hold leftover text.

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
one where it hides a screen not otherwise seen. Leap was not forced in the emulator, but its code
never enters major 3 either: major 2 sets state $40 ($C544), and the only `LDA #$3x / JSR
SetStateMajor` is the `LDA #$31` at $C589 inside major 3's own first state, which loads stage 0 like
normal play (`NextStateMajor`/`IncStateMajor` are never called).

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
Sky Fighter's single record ($C003, bank $0AE) is not one of these: the game draws its stages from
maps with `LoadMap`, and its stage loader (`LoadStage`, $E662, the only caller of
`DrawStageNametables`) is called only from the routine at $E4A8, which nothing calls, so the stage
record is never read. Its screen pointer leads to $154000-$1543FF, which is not the play area but a
screen layout that fits no tile set in the ROM (see "Graphics that nothing draws" below).
Road Race's **PAUSE** sign (sprite frame 59, record $8761 in bank $0BC, tiles $1A-$27 at file
$172340-$1724FA) was never drawn in a recording either, but the game uses it: the play loop calls
`CheckPauseButton` ($CC71, bank $0BE) every frame, and Start pauses the game unless the car is
crashing. While paused the sign blinks above the road (X $7A, Y $60), 16 frames on and 16 off, until
Start is pressed again; sound $15 plays at both presses. No recording pressed Start during play.
Read from the code; not checked in the emulator.

### Data that nothing reads

Found while tracing the last unidentified bytes. Each item was checked for readers: no `JSR`,
`JMP`, jump-table entry or pointer reaches it, and no recording touches it.
For sound data the read flags of the merged recordings are not evidence either way: some of those
recordings were made by writing the sound request byte directly, to start every sound in turn, so
streams that no game code requests carry read flags. Whether a game plays a sound is taken from
its code (which requests it stores) and, where a bullet says so, from a run of the unpatched game
in which the driver's `StartSound` was watched.

* **Shared engine: stages 0-2 and the TV TILT BOY menu.** The stage records 0-2 (bank $1E, $C00F-$C062, with palettes at
  $C01B, $C037 and $C053) and their screens (bank $1D, $8000-$8BFF) are never loaded. The stage
  number `$4E` is only ever set to 3 (Motor Rally, $A8EB), 4 (Butterfly Catch, $A04C, bank $18), 5 (Bird Droppings,
  $B55F, bank $11) and 6 (Go Ball, $BA57, bank $18).
  Loaded by patching the stage number at $BA57 in a copy of the ROM, they show a FAST RUNNER
  title (stage 0), a Rally RACER title (stage 1) and a TV TILT BOY menu (stage 2) listing ten games
  in two columns, five "For Joypad Control" (Runner Car, Motor Rally, Ocean Quest, Last Cabra, Aero
  Engine) and five "For Tilt Control" (Insect Chase, Pinball Track, Birdie Nest, Bingo Zap, Spin
  Ball). The READY and the lives and timer sprites in those screenshots are Go Ball's own.
  Two objects of the menu survive in bank $11, types 10 and 11 of its object table ($A015/$A017 ->
  $AB72 and $AC4D, handlers $AB81 and $AC5C); nothing creates them. The cursor (frame $33) moves
  the sub-game number in `$90` with the pad (Up/Down within a column of five, Left/Right between the
  columns, Select to the next game) and sits beside the name (Y from $AC39, X from $AC43), so the
  columns are sub-games 0-4 and 5-9 in order. The marker (frame $32) toggles bit 4 of `$90` with
  Select and sits on the "For Joypad Control" or "For Tilt Control" box (Y $D7, X $40/$C0). Checked in
  a patched copy of the ROM (stage 2 loaded, both objects created, frames taken from bank $10).
  Missing: anything that loads stages 0-2, creates the objects or starts the chosen game; major
  states 1, 2, 5 and 6 are single-RTS stubs that are never entered. A ten-byte table at $C254
  ($00, $01, then $FF eight times) that nothing reads may have given each sub-game's title stage
  (FAST RUNNER for sub-game 0, Rally RACER for 1); this is inferred from its values only. No tilt input
  exists: the engine reads only the serial pads (`$4016/$4017` bit 0), every sub-game reads the
  same pad-1 bytes, and nothing reads bit 4 of `$90` (StateMajor4 keeps it with `AND #$1F`).
  The two frames are apparently bank $10's own: frames $32 and $33 of its sprite table are a long
  box outline and a small arrow (tiles at $00BA80-$00BAFF) that no game of the engine draws.
  ([wiki article](../wiki/Shared_engine.wiki))
* **Paddle Ball and Rainbows: a shared map neither uses.** File $1A2000-$1A2DF9 (Paddle Ball) and
  $3E2000-$3E2DF9 (Rainbows) are byte for byte the same 3,578 bytes. Neither game ever maps that
  bank, and it is not one of their stage-screen banks. After the bank-number byte it is a complete
  map in the kernel's `LoadMap` format: a header at $8001 (10 x 1 screens, screen table $8017,
  metatile table $8A2B, palette $8D5A), ten screens of 16 x 16 metatile numbers ($802B-$892A), 163
  metatiles of 5 bytes, 64 palette words and the property screens it points to, which end with
  $FF $FF at $9000. Each game has one map record and the kernel's map loader, but the routine that
  would load it ($E4BB in both games, `JSR LoadMap`) has no `JSR`, `JMP` or pointer to it. Read from
  the code; the map was not drawn in the emulator.
* **Free Throws: no pause.** `HandlePause` (bank $13F) is never called, so the pause object it
  spawns is never seen.
* **Sky Mission: an interrupt handler that never runs.** Start-up installs $FF48 as the IRQ
  handler but writes 0 to `IRQEnable` and never anything else, so the timer interrupt is never
  switched on. The music requests 0-2 in its request table ($99A8) are never issued either; they
  play when the request byte at $C3CE is changed.
* **Chuck Holes: a third channel.** The song header at $97C5 (bank $140) has three channel entries
  but a count that allows two, so the third channel's track ($98E9-$9976) never plays.
* **Quick Shot: unused sound data.** The song header at $9126 (bank $083) is in no pointer-table
  entry, so $9130-$9220 is never read. It lists two streams ($9130, $9186), and a third stream
  ($91D6, looping to itself) follows that its count byte leaves out. Sounds 40 and 42-44 (headers
  $9220, used by sounds 40 and 41, $9465, $970F and $995B) begin channel 0 with the end byte `$FF`,
  so the square-1 stream that follows in each ($922B, $9470, $971A, $9966, each looping to its own
  start) is never played; see the next item.
* **Sea Destroyer: a song that is never played, and its square-1 part.** For sounds $28-$2C the
  square-1 channel header points at $975C, which holds the end byte `$FF`; the stream that follows
  ($975D-$9849, which loops back to $975D with `FE FF 5D 97`) is never played. It is the same
  square-1 part as the shared engine's (next item). The game never plays the song at all: its only
  request, `LDA #$04` at $C5AD, is in major state 3, which is never entered (`StateMajor2` sets
  state $40). Requests $16 and $18 (sounds $0C and $0E) are the only ones issued in play; effects
  $06-$0B, $0D, $0F and $10 and songs $28-$2B have no request. Quick Shot (above) and Sub Hunter
  (header $9925, bank $1FB, stream $9930-$99F6) have the same layout: a lone `$FF` between the
  song header and its first stream, and the channel-0 pointer aimed at that `$FF` instead of the
  stream after it. Checked in the emulator: in 12,000 frames of play the driver's `StartSound`
  ($8671) got only $0C and $0E, plus $28 once at start-up, because the RAM clear leaves the request
  byte at 0; the game's stop request ends that on the next frame. No byte of $975D-$9849 was read.
  With `StateMajor2` patched to enter state $30 ($3AC508 = $30) the song plays on square 2 and
  the triangle; with the header pointer also moved to $975D ($3AB754 = `5D 97`) the square-1 part
  plays too and loops with the others every 1,600 frames.
* **Shared engine: the square-1 part of three sub-games' music.** The engine's sound bank ($01C)
  has the same layout in two songs: the headers of song $28 ($B9EA, also the pointer of $2A) and
  song $29 ($BC94) point channel 0 (square 1) at a lone `$FF` ($B9F4, $BC9E), which ends the channel
  at once. The stream after each ($B9F5-$BAE1, file $0399F5, and $BC9F-$BD8F, file $039C9F) is a
  complete square-1 part that loops to its own start with `$FE $FF`; no pointer other than that
  loop jump leads to it. These are the songs of requests 0 and 2 (Bandit Racer and River Racing)
  and 1 (Motor Rally), so these three games' music plays on square 2 and the triangle only; the
  engine's other songs ($2B-$32) start their square-1 part normally. Running each of the bank's
  sounds through the driver (tools/makensf.py) also showed that they use only volume envelopes 2
  and 23 of the 49 in the envelope table ($ADA5) and never start the drum sounds $01-$05.
  Checked in the emulator: in Bandit Racer and Motor Rally the CPU reads the `$FF` and no byte
  of the stream after it; with the header pointers moved one byte on ($0399EC = `F5 B9`,
  $039C96 = `9F BC`) the square-1 parts play and loop with the other channels (every 1,600
  frames in song $28, 1,920 in song $29).
* **Air War: a ninth map screen with its own metatiles.** The screen table of Air War's map (map 8,
  bank $010, $93B3, 32 entries) lists only the eight screens $93F3-$9AF3. A ninth 256-byte screen
  follows them at $9BF3 (file $021BF3-$021CF2), and no word in the bank points to it. Only its top
  row is filled, with metatile 0 and metatiles 138-148 ($9FA5-$9FDB of the metatile table $9CF3),
  which no listed screen uses, so those metatiles are never read either. Drawn with the map's own
  tiles and palette, the row reads **LF**, four small planes, **SC** and the digits 0-9: the pieces
  of the status bar, which the game draws instead from a 96-tile block ($BCFF, `AirWarDrawStatusBar`
  $BCD0, bank $015) to the nametable at $2C00. Drawn with tools/extract_assets.py's map renderer;
  not loaded in the emulator.
* **Space Shooter: two sprite frames never drawn.** Of the 29 frames of the sprite frame table
  ($8001, bank $14D), frames 2 ($809B, file $29A09B) and 19 ($8243, file $29A243) are drawn by no
  call of `DrawSpriteAt`, which gets every other frame number from immediates and tables, and
  the kernel's `DrawObjects` ($F77A), which could draw any frame, has no caller. Frame 2 is the
  score box with five 0 digits; the game draws the score digit by digit. Frame 19 is **START** in
  large green italic letters, the START tiles that the area-select screen never shows.
  Checked in the emulator by giving the area-select cursor these frame numbers ($29C181 = $02 or
  $13): both draw as described. (The **VICTORY** lettering, frame $18, is used: it is drawn at
  $C2C9 after the third area, and appeared with the `CMP #$03` at $C2A8 changed to 0 in a copy of
  the ROM.)
* **Fire Fight: four guest figures that never walk.** At the end of a stage the rescued guests walk
  to the ambulance as objects of type $15, which `SpawnType15` ($B7A1, bank $063) always creates
  with action 0 (record $AB0C, frames $6F/$70). The type's action table ($AB02) has four more
  records ($AB1A, $AB28, $AB36 and $AB44, file $0C6B1A-$0C6B51) with the same handler and timing and
  the frame pairs $71/$72, $73/$74, $75/$76 and $77/$78, which show other figures; no code gives a
  type $15 object another action, so every guest walks as the same figure. The eight frames use 15
  tiles at $0E5080-$0E525F that are never displayed (picture
  `wiki/images/Fire_Fight_unused_guests.png`). Checked in the emulator: with the action byte at
  $0C77A2 set to 1-4 the guests walk and are counted as before, as four other figures (one with a
  large bare head, one in a brimmed cap, one drawn mostly in the skin colour and a thin one all in
  green with long hair or a hood).
* **Quick Shot: two frame headers never loaded.** The waving flag (object type 4, spawned by
  `SpawnObjectType4` $AC9C, bank $081) steps through frames 2, 3 and 4. A frame's header (CHR
  address, palettes, hit box) is loaded only when the object's sprite attribute has bit 3 clear or
  its old frame is $FF (`EVTActFun`, $EA68), and every spawn except the title cursor's sets that
  bit, so the flag keeps frame 2's header and the headers of frames 3 and 4 ($8087-$8099 and
  $80AB-$80BD, bank $080, file $100087 and $1000AB) are never read. They give the same CHR bank
  (`SetObjectChrBanks` shifts the address right 6 times: 0 for all three), palette ($8197) and hit
  box as frame 2's, so nothing on screen changes. Checked in the emulator: the two headers are
  never read while the flag waves; with the flag's attribute bit 3 cleared ($102CE1 = $02) they
  are loaded on every step and the picture is the same in every frame compared.
* **Drop and Stock: a title screen that reads ZONE / DANGER.** The title routine at $C16C (bank
  $18E; $C16B is the `RTS` before it) has no caller: start-up goes straight to `RunGame`, so its
  tables ($D78C-$D868) are never read. Songs $28, $2A and $2C are never requested, and $29 only by
  that title routine. Run in the emulator with a copy of the ROM that calls it in place of the game
  (file $31C165: `20 F7 C2` changed to `20 6C C1`): on a background of dark crate outlines DANGER
  (sprite $4D) slides in from the right and ZONE ($4E) from the left above it, `DrawTitleStepBlock`
  ($C272) draws an orange swoosh around the two words from the blocks on stage 0's second screen
  (217 tiles, $310180-$311F9F), a sparkle ($4F) runs along it and START ($50) blinks below (picture
  `wiki/images/Drop_and_Stock_unused_title.png`). None of these tiles is displayed by the game as it
  is.
* **Matching Diamonds: an 18th board.** 329 bytes after the 17 boards that the pointer table at
  $D5D1 lists ($19DEB7-$19DFFF) have no pointer to them. The first 132 ($19DEB7-$19DF3A, the size
  of every board, 12 x 11 cells) are an 18th board: the board of level 17 ($DE33) with 19 cells
  changed, which leaves 12 pieces instead of 22 and turns three wall cells into pieces and one into
  an empty cell. The rest is $00. Not loaded in the emulator.
* **Jewels: a spare copy of the background tiles.** Bank $1BB, $8000-$917E, holds 4bpp graphics
  that no code selects and the PPU never fetched; it is a byte-for-byte copy of $374000-$37517D
  (bank $1BA), the background tiles the game does use. The sprite tiles at $378002-$37813F (bank
  $1BC) spell **START** in the style of the score digits that follow them; the PPU fetched those
  digits but never the START tiles.
* **Egg Catcher:** the second action of object type 6 ($30B434-$30B44C) is never used, because
  `$0580` is always 0 when `SpawnStartMessage` runs.
* **Music that is never played.** Smart Monkey, Space Shooter, Ricochet and Sky Mission contain
  songs (Smart Monkey five, requests $00-$04) that no code requests; their recorded runs have no
  music. The shared engine has an eleventh song (request $0A) that no sub-game plays. Listed by
  `tools/musiclist.py`; see wiki/Sound_driver.wiki.
* **Go Bang: five songs with no pointer, and a silent menu.** Go Bang's sound pointer table ($977E,
  bank $175) ends after sound $27; the bytes after it are the header of a three-channel song that
  no pointer leads to. Four more three-channel songs follow it, so the songs with headers at $97CE,
  $9936, $9A59, $9B6F and $9D5C (up to $9EF4) are all unreachable; no word for any of them is in
  the game's banks. The same songs, with other addresses, are in the sound banks of other games.
  The difficulty screen requests $01, which leads to sound $29, whose "pointer" is two bytes of
  the first header ($97D8), so the driver finds no valid sound and the screen stays silent.
* **Boot menu: an unused game name, "Seaworld".** The menu's game names are stored one after
  another in launch-table order, and `GameNamePointers` ($C96D, 50 words) points at each of them.
  Between "Road Race" (game 15, $CA7A) and "Matching Diamonds" (game 16, $CA8D) the block holds a
  51st name, `Seaworld` with its $00 end (file $07CA84-$07CA8C). No pointer in the table, and no
  other word or `LDA`/`LDX`/`LDY` pair in the menu's banks, leads to it, and no game of that name
  is in the ROM. Later VG Pocket models, the VG Pocket Mini and VG Pocket Max, use the name Sea
  World in their menus for a puzzle game in which hexagonal groups of seals and fish are rotated
  until the seals match a picture; that game is not in the 50-in-1, so the menu kept its name but
  not the game.
* **Boot menu: three songs it never plays.** The menu's sound bank ($03C) has complete
  three-channel songs $29, $2A and $2B (headers $91CE, $92BD and $93F7, streams up to $9517). They
  are sounds of requests 1-3 in the request table $90BD, but the menu only ever requests 0
  ($C366), $10 ($C407, $C4D0) and $FE (stop, $C3EE, $F89D). The same three songs, with
  only their stream pointers changed, are in Leap's (file $12B464) and Free Throws' ($27B464) sound
  banks. A one-channel sound header at $9518 that the pointer table skips (its entry 6 is $9522)
  holds the same bytes as Get it Right's sound 6 stream. Played through the driver they loop
  every 576, 768 and 896 frames (9.6, 12.8 and 14.9 s), each on square 1, square 2 and the
  triangle. Checked in the emulator: the menu starts only sounds $28 and $06; with the start-up
  request at $07C367 changed to 1, 2 or 3 the song plays instead of the jingle. (Song $2B's
  header and the start of its streams carry read flags in the merged recordings; those come from
  runs that wrote the request byte directly, not from the menu.)
* **Leap: italic digits and an unlisted map screen.** Bank $09D ($13A800-$13ACFF) holds the
  digits 0-9 as italic 16 x 16 sprites (2 x 2 tiles each). Entries 45-54 of Leap's sprite frame
  table (bank $096, $8001) are frame records that draw them, but no object's frame list holds
  those numbers, and the counters of the status bar are written with background tiles, so nothing
  draws them (picture `wiki/images/Leap_unused_sprites.png`). In bank
  $094, a 256-byte map screen of 16 x 16 metatile numbers sits at $8AEB, $100 before the first
  screen that the screen pointer table $8AAB (32 words) lists. No word for $8AEB is in Leap's banks.
  It uses only metatiles 0-17, which no listed screen uses ($95EB-$9644 of the metatile table).
* **Random-looking blocks in graphics banks.** Three games have blocks of high-entropy bytes among
  their graphics. Two are identified as leftover files (see "Leftover files"): Fire Fight's four
  blocks in banks $071-$072 are pieces of a RealMedia movie file, and Egg Catcher's $305A00-$305FFF
  is a piece of an MP3 file. Sea Destroyer's bank $1D0 holds $3A1D40-$3A1FFF (704 bytes: tiles
  $2A-$3F of the sprite bank at $3A1800, whose frame records use tiles up to $29); what it is is
  not known. None of them is ever shown. The Fire Fight and Sea Destroyer blocks are the unused
  second half of 2 KB sprite banks. The PPU reads only the last 64 bytes of such a bank ($0E37C0,
  $0E3FC0, $0E47C0, $3A1FC0), as the pattern of the empty sprite slots (Y $FF, tile $FF, 8x16,
  4bpp) on every scanline while the bank is in the last sprite slot ($2015). A fetch log of the
  emulator shows no fetch from these blocks for a sprite that is on a line, and no background fetch.
* **Sea Destroyer: 7 KB of unidentified bytes.** Bank $1D2 is the game's screen bank. Its first
  1 KB ($3A4000-$3A43FF) is the stage 0 screen, which the CPU reads when the stage loads. The other
  seven 1 KB slots, where screens 1-7 would be, hold $3A4400-$3A5FFF: 7,168 bytes that no recording
  fetched or read and nothing refers to (the game's only stage record uses screen 0). In the other
  games, unused screen slots hold blank fill or data the game reads; these look random: 7.97 bits
  of entropy per byte, no text, and no 8-byte run of them anywhere else in the ROM. They are most
  likely another piece of a file left in memory, like Fire Fight's movie and Egg Catcher's MP3
  pieces, because they are stored the same way: bytes at even and at odd offsets form two separate
  streams (within each, neighbouring bytes are statistically related; across them they are not).
  Which file is not known. What they are not:
  - 2bpp or 4bpp tiles, or anything the game displays;
  - a screen or tiles encrypted by XOR, addition or byte substitution with a key of 1-64 bytes
    (the index of coincidence is 1.01; a screen's is about 7), or XORed with any 1 KB of the ROM;
  - RealMedia packets, MP3 or other MPEG audio frames, or JPEG data (no $FF is followed by $00);
  - a file with a recognisable container or archive tag, at any interleave;
  - a deflate, LZH (-lh5-/-lh6-/-lh7-) or ARJ block starting inside the block, at any bit offset,
    with or without the interleave undone (a block that started earlier can't be ruled out);
  - evenly distributed bytes such as encrypted, LZMA or arithmetic-coded data ($B0 occurs 55 times
    against 28 expected, $00 only 12 times; chi-squared 347 on 255 degrees of freedom);
  - an LFSR or common LCG stream, or an executable.

  The statistics are closest to the output of a Huffman-coding compressor, cut out of the middle
  of a block. The 704 bytes at $3A1D40-$3A1FFF in bank $1D0 share no byte string with this block
  and are not identified either.
* **Target Shoot: tables of eight read with an index of 0-6.** `TrySpawnRandomObject` ($AE89) takes
  `RandomSeed` mod 7 twice ($AEA0, $AEB6) and uses the results to index the 8-byte type table
  $B04F, the 8-byte hit-class table $B057 and the 8-word start-record table $B05F. The eighth
  entry of each, and the eighth 19-byte start record ($B0F4-$B106) it points to, is never read.
  The eighth entries are type 4 (the blue disc) and a fourth start on the left, at X $1A, Y $9C.
  Checked in the emulator: 9,000 frames of play never read them; with both indexes forced to 7
  every target is a blue disc thrown from that start.
* **Patch'n Go: an eleventh grid layout.** The layout pointer table at $D5D9 (bank $16E) has ten
  words, for the 20-byte grid layouts $D601-$D6C8. Just before them, at $D5ED, is an eleventh
  layout in the same format (tile types 1-9 with the empty square at index 7, like all ten used
  layouts) that no pointer or immediate pair leads to. Checked in the emulator: with the table's
  first two words pointed at $D5ED ($2DD5D9 = `ED D5 ED D5`) the game loads and plays it; its
  third row is five straight horizontal pieces. In the unmodified game its first two bytes can be read as a
  pointer (see "Patch'n Go: EXIT can lead to an empty board").
* **Egg Catcher: spare palettes.** Bank $184 holds seven 16-byte sprite palette blocks in the
  format of those around them that no frame header points to ($817B, $818B, $839F, $83BF, $857F,
  $858F, $8727); most hold only the black colour $0E.
* **Grow and Mow and Paint: sound effects never played.** Both games request only $00 and $12,
  which their request tables turn into sound $28 (the music) and sound $08 (besides $FE, stop all).
  Grow and Mow's other twelve effects, $06, $07 and $09-$12 (bank $1B5, headers $95FF-$972D), have
  headers and streams but are never played, and so are Paint's effects $06, $07, $09 and $0A (bank
  $1C3, headers $912A, $916B, $918D and $92F3). Checked in the emulator: in 15,000 frames of play
  each game's `StartSound` got only $28 and $08. (Some of these effects carry read flags in the
  merged recordings; those come from runs that wrote the request byte directly.)
* **Earth'sstarfighter: intros for a fifth round.** The round-intro jump tables ($E2D4 for player
  1, $E3A0 for player 2, bank $05F) have five entries, but the round only steps 0, 1, 2, 3 and back
  to 0 (table $DE26), and the round data tables have four entries, so entry 4 ($E36A, $E436) is never
  taken. Those two handlers are the only code that uses metasprite $4E (`LDA #$4E` at $E382 and
  $E44E), the **ROUND 5** line. Checked in the emulator: with entry 0 of each table pointed at the
  fifth handler ($0BE2D4 = `6A E3`, $0BE3A0 = `36 E4`) the round starts with **ROUND 5** and
  **PLAYER 1** or **PLAYER 2**. (Metasprites $48 and $49, once listed here as unused, are the
  brown and the white **PAUSE** lettering: `DrawPauseMessage`, $E17D, draws metasprite $48 +
  `PauseBlink` while the game is paused with Start. No recording had paused a round.)
* **Fungi: letter-like tiles.** Bank $022 begins with 12 two-colour 4bpp tiles ($044006-$04417F)
  that form letter-like shapes, followed by $00 to the end of the bank. The bytes occur nowhere
  else in the ROM, and no recording fetched or read anything in the bank. They are in the brown
  serif font of the unused background lettering (PASS, VICTORY, FAIL, GAMEOVER; see "Graphics
  that nothing draws" below).
* **The bank-number byte.** In most games the first byte of each switchable bank, and of the fixed
  bank, holds that bank's place in the game's ROM area (counted in 8 KB or 4 KB steps, e.g. $04 at
  the start of Leap's bank $092, $0E at $E000 in Egg Catcher), and nothing reads it. Some banks
  hold nothing else: Bull's Eye's bank $1AD, Target Shoot's $193 and Fungi's $027-$029 are $00
  after that byte.
* **Ricochet: brick-count tables that nothing reads.** Two 10-byte tables, one byte per level, sit
  after the last brick layout (bank $156, $CAD3 and $CADD). The second holds the number of bricks
  in each level's layout (level 7's entry counts the 15 bricks of its last row, which
  `LoadBrickLayout` never copies). The first holds lower counts: for levels 0, 3, 4 and 6 exactly
  the bricks a normal ball can break. They look like the totals for a level-clear test against a
  counter. The game scans the grid instead (`CheckBricksLeft`, $D812), and still counts
  `BricksBroken` ($0677) without ever reading it. A 16-byte table at $D3EB (0-22 in steps of 2,
  then 23-26) has no reader either; its step of 2 for 12 entries matches the 12 brick types'
  two-tile pictures, so it may be an older brick-type table.
* **Globs: a ready-made random list.** Bank $136 holds 256 bytes at $D477, each 0-19 in no order,
  that nothing reads. 20 is the largest number of ball patterns a level uses, so it looks like a
  prepared random sequence of ball patterns; `SpawnBall` ($C365) uses the random seed and the frame
  counter instead.
* **Bounce: two small tables.** After the ball sprite tables (bank $15E, $D422) come two 4-entry
  tables, 1 2 3 4 and 1 1 2 2, that nothing reads. The values are those of the ball's speeds, which
  the code sets from fixed numbers.
* **Air War and Aero Engine: a pick-up that is never dropped.** Both have an 8-byte table
  (1 0 1 1 0 0 0 0; $B8E5 in bank $015, $B6F7 in bank $016) and an uncalled `LDA #$25` after their
  pick-up drop code, and two constant bytes (8, 8) before an uncalled routine that would create
  eight enemies at once. $25 is the lowest pick-up type the collection code allows for
  (`SBC #$25` at $B7C8), but the drop code only ever creates type $27. Types $22-$26 share an
  empty sprite frame and a handler that is a lone `RTS`. Checked in the emulator by changing the
  dropped type ($02B92E in Air War, $02D6B3 in Aero Engine) to $25 or $26: the pick-up is
  invisible, and flying over it gives the same power-up as type $27 (sound $10, shot power + 1).
* **Air War and Aero Engine: a speed table with one live entry.** The player's plane moves by a step
  taken from an 8-byte table (1, 2, 3, 4, 5, 4, 3, 2; $AA83 in bank $015, $ABD1 in bank $016) with
  `PlayerMoveSpeed` (`$D2`) as the index; the code adds one more through the carry (`SEC / ADC`,
  `CLC / SBC`). The only store to `$D2` in the engine is `LDA #$02 / STA $D2` at $F9FA, when the
  player is set up, so the plane always moves 4 pixels a frame and the other seven entries are
  never read. Checked in the emulator: 12,000 frames of each game read only entry 2, and with
  `$D2` poked to 0-7 the plane moves 2, 3, 4, 5, 6, 5, 4 and 3 pixels a frame.
* **Lawn Gems: a second PAUSE object.** The game-over object (type 9, bank $1EE) has two action
  records. `SpawnType9` ($B915) always creates it with action 0 ($CBAE, frame $53, the **GAME OVER**
  lettering), from the player's handler ($A16D) and when the clock reaches 0 ($BB08). Action 1
  ($CBEB, file $3DCBEB-$3DCBFF) shows frame $54, the **PAUSE** lettering, and its handler ($CBF4)
  holds the object at X $80, Y $70; no code gives a type 9 object action 1. The pause that the game
  does have is a separate object (type 8, record $CC12, the same frame, created at X $84, Y $78 and
  risen to Y $48 three frames later). Object type
  1 also has a third action record ($A67C, bank $1ED: one frame, number $FF, and a handler that is a
  lone `RTS`) that no code selects. Checked in the emulator: with the action byte at $3DB920 set
  to 1, **PAUSE** appears at X $80, Y $70 when the clock runs out and the game stays on that
  screen, because the handler never ends the object. The two frames were also drawn with
  tools/extract_assets.py.
* **Tables whose first entries are never read.** Several tables are indexed by a counter that starts
  at 1, so entry 0 is dead: Quick Shot's backdrop colour and stage number per level ($B9B9 and
  $B9CC, bank $081; levels 1-9), Chuck Holes' per-level tables ($BC01 and $BF22 in bank $141, $A5DA,
  $A5E5 and $A5F2 in bank $143; levels 1-10) and Road Race's object limit per scene ($CCBE, bank
  $0BE; scenes 1-4). In Jewels the fall-delay table ($B398, bank $1BD) loses entries 0 and 1,
  because level 1's delay is loaded as a constant ($B139) and the table is read only after the level
  has gone up, and the jump table of `DrawFallingPiece` ($A87D) has an entry for row 0 that is never
  taken, because a new piece starts in row 1. Lawn Gems' title animation table ($D09E, bank $1EE, a
  word per step) is read from entry 2 on: the step counter is set to 1 and stepped before the first
  read (seen in the emulator: the title object read entries 2-31, then the title restarted). Road
  Ace's sprite number table $D578 (bank $1CE) has seven entries that are each read with a constant
  index; entries 1 and 2 are never asked for. Checked in the emulator: in runs of 2,500 to 9,000
  frames each table was read from its first live entry on and the dead entries were not read (a
  read flag on a table's first byte comes from the `RTS` before it, whose discarded read lands
  there). Two were not reached: Chuck Holes' $BC01, whose reader only runs when the player touches
  one kind of object, and Jewels' fall-delay table, which needs a level-up; for that one the
  earlier recordings show entries 2-9 read and entry 1 not.
* **Paint and Rainbows: two small tables with no reader.** Paint has 20 bytes at $BE92 (bank $1C1),
  the ten pairs 9/0, 8/1 ... 0/9, between `QueueGameOverBlock` and `FillScoreDigits`. Rainbows has
  ten bytes at $C6D1 (bank $1F6) holding $30-$39, the ASCII codes of the digits 0-9. No operand,
  word or immediate pair in either game's banks refers to them. Checked in the emulator: 15,000
  frames of Paint and 9,000 of Rainbows read neither table (the first byte of each is touched
  only by the discarded read of the `RTS` before it).

### Graphics that nothing draws

The tiles that were never displayed in any recording were sorted, game by game, into those the game
uses but the recordings did not reach and those that no code draws. Each game's article in `wiki/`
has the full list under "Graphics not seen in testing"; the pictures named here are in
`wiki/images/`. The notable unused ones follow. Unless a bullet says it was seen in the emulator, it
is read from the code and the tables: no frame list, block copy, table or draw call holds the frame
or tile, and no recording fetched it.

* **Shared engine: graphics of the TV TILT BOY front end.** The tile sets of stages 0-2 (the FAST
  RUNNER title, the Rally RACER title and the menu; 8,736 bytes of $0004C0-$002F7F were never
  displayed) belong to the stages that are never loaded (see "Data that nothing reads"), and so do
  the menu's cursor arrow and box marker, frames $33 and $32 of bank $10's sprite table
  ($00BA80-$00BAFF).
* **Motor Rally: ten motorbike frames and four signs.** Frames 5-11 and 13-15 of bank $10's sprite
  table ($0091A0-$00A75F, with loose tiles between them) show the bike leaning further to each side
  and a second upright set; the bike's animation lists (bank $13) use only frames 0-4 and 12. Four
  turn-warning signs with left and right arrows (frames 43-46, $00B680-$00B77F) are in no animation
  list, and a second set of digits and dashboard letters in the road picture's tile set
  ($003BA0-$003CFF) is on no screen (pictures `Motor_Rally_unused_bike.png` and
  `Motor_Rally_unused_signs.png`).
* **Bird Droppings: LOST.** Sprite frame $55 ($00E4A0-$00E51F) is the word LOST. The game's code
  draws frames $53, $54 (WIN), $56 (GAME OVER) and $61 by number, and never $55 (picture
  `Bird_Droppings_unused_lost.png`).
* **Go Ball: an orange box.** Object type 2 of Go Ball's object table (bank $16; frame 70, tiles
  $00E880-$00E8BF) is never created: every spawn of the game uses types 0, 1 and 3-10 (picture
  `Go_Ball_unused_box.png`).
* **Spin Ball: a green ring and two labels.** Frames 22-24 of bank $1A's sprite table
  ($00F580-$00F6EF), a green ring in three sizes, are in no animation list. The message object (type
  8) has actions 4 and 5, with the labels PLAYER 1 and PLAYERS 2 (frames 32 and 33), but its four
  spawns use actions 0-3 (pictures `Spin_Ball_unused_sprites.png` and
  `Spin_Ball_unused_labels.png`).
* **Fun Moves: a pause panel and poses that are never shown.** A pink panel reading PAUSE above an A
  button and EXIT ($1F3000-$1F35BF, with a second copy of its tiles at $1F2AC0-$1F2FFF that is on no
  sprite) belongs to the pause object, which only the uncalled `HandlePause` ($E8E7) creates. The
  three characters beside the board have cheering and sad poses that a bug and the game-over
  clean-up keep from ever showing (see "Fun Moves: the character never cheers" below), and waving
  frames (53, 57, 62, 63, 65, 66, 70, 72 and 73) that are in no animation (pictures
  `Fun_Moves_unused_pause.png` and `Fun_Moves_unused_poses.png`).
* **Smash Ball: five coloured shapes and opponents holding a ball.** Five coloured shapes are stored
  twice, as background blocks on the second screen ($241240-$24133F, $241480-$24153F), which no
  block copy reads, and as sprite frames 76-80 ($247980-$247B3F), which are in none of the frame
  tables ($DC72-$DCEB). Each of the four opponents has two frames holding a ball (896 bytes between
  $246100 and $2473FF); they are only in the table groups at $DCDF-$DCE6, which `DrawOpponent` never
  indexes (pictures `Smash_Ball_unused_shapes.png` and `Smash_Ball_unused_poses.png`).
* **Fungi: PASS, VICTORY, FAIL and GAMEOVER as background lettering.** The stage's second screen,
  from which the game copies its maze blocks, also holds these four words in a brown serif font
  ($041B80-$041E3F and $041EC0-$041FBF). No block copy has a source that far down the screen; the
  game shows PASS and VICTORY as blue sprites instead (picture `Fungi_unused_words.png`).
* **Fire Fight: flames.** Sprite frames $12-$16 (tiles $0E14C0, $0E1520 and $0E1560-$0E15FF), a
  small flame and a ground fire that grows in three steps, are used only by object type $18 (entry
  24 of the type table, $AC77), and every store to the spawn type in the game is a constant from $00
  to $17 (picture `Fire_Fight_unused_flames.png`).
* **Sky Fighter: a title screen layout without its tiles.** $154000-$1543FF, where the never-read
  stage record points, is not tile data but a screen layout: 32 x 30 tile numbers and 64 zero
  attribute bytes. It has small three-tile shapes scattered over it, a large picture in the upper
  middle and two blocks side by side below it, like a name of two words. No tile set in the ROM fits
  it, and the game has no title screen. The layout lies in the middle of the tiles of explosion
  frame $62, overwriting 32 of its 36 tiles; the explosion's frame list skips that frame ($5F, $60,
  $61, $63). Two more sprites are unused: a blue shot (frame $1F, $150B00), whose number is in no
  table, and a second frame of the large white plane (frame $26, $150F40-$150F7F), whose number is
  stored at $DF76 and never read.
* **Drop and Stock: lettering and sprites never drawn.** PAUSE in white outlined letters (sprite
  $13; the pause loop at $C4B8 draws nothing), NEXT ($49) and LEVEL ($4A) in orange, a crate with a
  question mark ($12), the digits 0-9 as sprites ($00-$09; entries 7-16 of the table at $D6E5, which
  is read with an index of 0-6 only, for the letters of READY and GO), two poses of the boy ($18/$31
  in no table, $22/$35 only in entries 4-7 of $D736, which are never read) and the hamburger (see
  "Drop and Stock: an item that never appears" below). Picture `Drop_and_Stock_unused_sprites.png`.
* **Matching Diamonds: unused pieces on the block screen.** Stage 1's second screen, from which the
  board blocks are copied, also holds a block for cell value 10 (an ice block with an up arrow; no
  board holds a 10, and the lift that looks like it is a sprite), a row of orange digits 0-9 (only
  the uncalled routine at $A805 copies from it) and a third MENU label. Stage 3's second screen
  holds large background digits 0-9 that nothing copies: the tally is drawn with sprites. The sprite
  of the ice block as a piece in the hand (frame 10) cannot occur, because `PickUpTile` refuses that
  cell value. The words PRESS and START are sprites that are prepared but never drawn (see below).
  Pictures `Matching_Diamonds_unused_blocks.png` and `Matching_Diamonds_unused_press_start.png`.
* **Pool Pro: tall digits.** Sprite frames $CE-$D7 (bank $10B; tiles $2111C0-$21141F) are black 8 x
  16 digits 1-9 and 0. No table or immediate in the game gives these numbers (picture
  `Pool_Pro_unused_digits.png`).
* **Dragon's Tail: a sprite "STAGE:" and a seventh wall block.** Object type 4 (frame 6, tiles
  $330200-$33029F) is spawned only by the routine at $D051, which has no caller. Wall block type 6
  (on stage 1's second screen) is in no stage's wall list ($D186, types 0-5). Picture
  `Dragons_Tail_unused_stage_sprite.png`.
* **Get it Right: a VICTORY that is never shown, and unused sprites.** Each of the two board sets
  (stage 0 for levels 0-12, stage 1 for levels 13-19) has its own row of lettering. VICTORY is
  copied from the set that is loaded after level 19, so the first set's VICTORY ($2298C0-$229BBF) is
  never displayed. Sprite frames 15 (a heart) and 16-18 (three dots) are drawn by no call (picture
  `Get_it_Right_unused_sprites.png`).
* **Earth'sstarfighter: an off-screen half of the title with "ac.2003".** The title loads two
  screens ($082007 to PPU $2000 and $082407 to $2400), but `TitleRun` never changes the scroll, so
  the second is never shown. It is the same picture with other tile numbers, apparently an earlier
  numbering, and comes out scrambled under the present tile set, except for tiles $40-$4F and
  $56/$57 of the title set ($08C000-$08C1FF, $08C2C0-$08C2FF), which only it uses: the fence and the
  palm with `ac.2003` written over them, apparently the end of a maker's name and the year (picture
  `Earthsstarfighter_unused_title_mark.png`).
* **Earth'sstarfighter: pale letters PLAYER 1 GAMEOVR.** 17 sprite tiles at $0AEF80-$0AF19F, in the
  lettering of the status bar and just before its digits. None of the 79 metasprites (bank $040,
  table $8000) uses them, and the status bar code (`BuildStatusBarDigits`) only writes tiles $0D-$19
  of that page (picture `Earthsstarfighter_unused_lettering.png`). Of the message font's digits only
  the 5 is unused; it belongs to the ROUND 5 intro above.
* **Bounce: the end lettering reads VICTROY.** 29 background tiles ($2B4700-$2B499F and
  $2B4C20-$2B4D5F) form the 6 x 2 block that `DrawAllLevelsBlock` copies after level 10. The game
  cannot get past level 5 (see "Bounce: the game cannot get past level 5" below), so the misspelt
  word is never seen (picture `Bounce_unused_victroy.png`).
* **Globs: most of the sprite sheet.** The game draws sprites in three places: the moving ball
  (frame (colour - 1) x 4, at $C45D), GAME OVER (frame $22, at $C256) and the LEVEL banner with its
  number (frames $25 and $27-$2A, at $DA61-$DAD9). Never drawn: frames 1-3 of each ball colour, a
  grey ball (frames 20-23; the list of ball colours never grows past the fifth, and there is no grey
  tile for a ball stuck to the cluster), PAUSE (35), PASS (36), small digits (24-33) and the large
  digits 0 and 5-9 (38, 43-47). Picture `Globs_unused_sprites.png`.
* **Paint: second poses of the maze pictures.** The block source screen ($38A400) holds each maze
  picture twice (a rabbit, a spotted creature, a cat, a spider and a squiggle). The only block
  sources in the code are $0954, $0958, $095C, $0964 and $0A00, so the second poses (34 tiles at
  $388F40-$38945F) are never copied (picture `Paint_unused_pictures.png`).
* **Road Ace: OVER, PAUSE and one car frame.** Entries 1 and 2 of the message sprite table $D578
  (frames 12, OVER, and 27, PAUSE) are never indexed, and car frame 8 (entry 8 of $D58D) is never
  computed: the ramp uses entries 3-7 and the flight 7 minus a quotient (picture
  `Road_Ace_unused_sprites.png`).
* **Road Works: PAUSE and an EXIT sign as sprites.** Frame 14 is drawn only by `BlinkPauseSprite`
  while the pause flag is set, which nothing sets (see "Road Works: a pause on Select that was cut"
  below); frame 15, an EXIT board, is in no draw call (picture `Road_Works_unused_sprites.png`).
* **Sub Hunter: a third obstacle, and animations cut one frame short.** The obstacle code ($BDF8)
  copies the 2 x 2 block at $0A30 or $0A2C of the block screen, the island or the rock; the third
  picture next to them ($0A34, a dark swirl) is never used. The splash and the explosion of object
  type 7 each list six frames with a frame count of five, so their last frames (4 and 10) are never
  shown. The frame count is read from the code, not checked in the emulator; the read flags on those
  frame records are not evidence, because code bytes after them carry such flags too. Picture
  `Sub_Hunter_unused_obstacle.png`.
* **Chuck Holes: PASS, GAME OVER and END as sprites.** 34 tiles at $285800-$285C3F in the lettering
  of READY and PAUSE. The frame table (38 frames) has no frame made of them; the game shows all
  three messages as background boxes (picture `Chuck_Holes_unused_lettering.png`).
* **Ricochet: three faces and unused sprite frames.** 48 background tiles at $2A30A0-$2A379F (three
  pink bricks with angry faces, each with a smiling red ball on top) are on a screen from which the
  game copies only the rows with its lettering. Sprite frames 24-36 are a ring in three sizes, four
  item boxes that are not in the item table, the pink brick and the red ball in three frames each
  and START; only the uncalled routine at $B2CF draws the last seven (see "Small routines with no
  caller"). Pictures `Ricochet_unused_faces.png` and `Ricochet_unused_sprites.png`.
* **Sky Mission: six cell blocks and a second digit set.** Cell types 5, 6, 8, 9, 11 and 12 (8 tiles
  at $3B1860-$3B189F and $3B1940-$3B19FF) are in no level layout: the layouts ($B305) use types 1-4
  and 7. Sprite digits (frames 9-18) and a sparkle (frame 68) are in no list (pictures
  `Sky_Mission_unused_blocks.png` and `Sky_Mission_unused_digits.png`).
* **Lawn Gems: five item pictures.** 2 x 2 blocks in the cell picture (a glove, two plates and two
  bombs; 17 tiles at $3D34E0-$3D3D9F) match no block source, and sprite frames 5-8, 16, 18-20, 22,
  23, 58-62, 64 and 66 are in no list (pictures `Lawn_Gems_unused_items.png` and
  `Lawn_Gems_unused_sprites.png`).
* **Leap: red frog frames.** The frog has a red copy of each of its sixteen frames for the blink
  after a hit; frames 16, 18, 20, 22, 24 and 30 of them are in no action list (picture
  `Leap_unused_sprites.png`, with the orange digits listed under "Data that nothing reads").
* **Rainbows, Road Race: lettering.** Rainbows has ROLE, an X and a digit set (frames 43, 36 and
  48-57) that no code draws (picture `Rainbows_unused_lettering.png`); Road Race has START and a
  pale DANGER (frames 52 and 40; picture `Road_Race_unused_lettering.png`).
* **Go Bang, Patch'n Go, Smart Monkey: more lettering and figures.** Go Bang has CONTINUE, PAUSE,
  TIME, YOU, YES and NO buttons and sprite versions of EASY, HARD and the two stones
  (`Go_Bang_unused_lettering.png`; the routine that would draw EASY or HARD is under "Small routines
  with no caller"). Patch'n Go has EXIT, RETRY, STAGE, digits and extra figures
  (`Patchn_Go_unused_lettering.png`, `Patchn_Go_unused_figures.png`). Smart Monkey has blue foxes, a
  digit set, a dark green monkey and a blue ball (`Smart_Monkey_unused_blue_foxes.png`,
  `Smart_Monkey_unused_sprites.png`).
* **Leftover copies of tiles at the ends of tile sets.** A large part of the never-displayed tiles
  are byte-for-byte copies of tiles that are displayed from another place, in no screen, metatile or
  frame of their own set: apparently what was in the build buffer before a screen's own tiles were
  put over its start. Fire Fight has 28,608 such bytes after the packed tile sets of ten banks (the
  tile sets once taken for those of further stages) and Quick Shot 15,168 in five; Sky Fighter has
  4,320 in its first stage's two banks. Space Shooter has the title tiles in its play set
  ($2924C0-$293FFF, 6,976 bytes), Dragon's Tail 9,504 bytes ($3351E0-$335EFF, $336420-$337EFF),
  Matching Diamonds 9,824 ($1869A0-$187F9F, $18D980-$18DFDF, $18F400-$18FF9F), Pool Pro 6,368
  ($206CC0-$207B7F, $20B740-$20BFFF, $20DD60-$20DFFF, $20FD60-$20FFFF) and Get it Right 6,144
  ($22B520-$22BE5F, $2347A0-$235FFF). The boot menu's test screen, category screen and game list
  sets end with 6,624 bytes of title-picture tiles ($062A40-$063FDF, $067AC0-$067FFF, $069FE0). Fun
  Moves has a second copy of the selection screen's tiles in the SCORE set ($1EAEE0-$1EBFDF, 4,352
  bytes) and Smash Ball 5,088 bytes of the match set in the bracket set ($2425E0-$243BDF). In the
  shared engine, copies of Motor Rally sprite tiles stand in the sprite pages of River Racing
  ($00CA00), Butterfly Catch ($00DA00) and Go Ball ($00EE00), and copies of Aero Engine background
  tiles after Bird Droppings' set ($005C00). Smaller runs: Go Bang 140 tiles ($2E2E00-$2E3FFF), Road
  Race 100, Patch'n Go 97, Sky Mission 96 ($3B2B00-$3B39FF), Paddle Ball 66, Surf's Up 25, Grow and
  Mow 12 and Leap 8.
* **Not pictures, and a limit of the fetch log.** Some bytes counted with the never-displayed
  graphics are not tiles: the leftover text and code in Fire Fight, Egg Catcher and Paint (see
  "Leftover files"), Sky Fighter's screen layout at $154000, and single bank-number bytes at the
  start of otherwise empty banks (boot menu $070000; Fungi $046000, $054000 and $056000; a lone $EA
  at Earth'sstarfighter's $08E000, $0AA000 and $0B2000). The other way round, the fetch flag is also
  set for the two tiles the PPU reads past the right edge of each line, which with a scroll of 0 are
  columns 0-1 of the neighbouring screen. In games that keep their block source screen there, a few
  tiles that no code copies therefore count as displayed (seen in Paint, where the left half of the
  second spider and squiggle is flagged, and in the off-screen half of Earth'sstarfighter's title).
  They were not searched for.

## Code that never runs, and bugs

Found while naming routines. "No reference" means no `JSR`, `JMP` or 16-bit word pointing at the
address anywhere in the game's ROM window.

### Shared code

* **Free-scroll routine.** Twenty games carry a routine that clears the map scroll speeds
  `$7E/$7F`, sets `$87 = $80` and then sets the speeds to +2 or -2 from the held d-pad (Right/Left
  for `$7F`, Down/Up for `$7E`), i.e. scrolls the map freely with the pad. None of them calls it.
  It is at $C11D in Lawn Gems and Sub Hunter, $CA1B in Fire Fight, $C355 in Quick Shot, $C499 in
  Leap, $C239 in Fun Moves, $C48F in Free Throws and Sea Destroyer, $D11C in Chuck Holes and Grow
  and Mow, $D8B8 in Road Works, $C88E in Egg Catcher, Flying Fish and Bulls-eye, $D3C3 in Target
  Shoot, $D8D3 in Dragon's Tail, $D4C6 in Jewels, $D0F4 in Paint, $C08F in Surf's Up, and in a
  switchable bank of Pool Pro (file $21BEBB). The boot menu has one too, at $C780 (with its map
  variables at `$82`, `$83` and `$8B`), followed by an empty four-way state dispatcher at $C7B5
  whose entries are all `RTS`; neither is called. The shared engine has a copy as well
  (`SetScrollSpeedFromPad`, $C187, bank $01E), and that one is used: Butterfly Catch calls it for
  one frame while it starts ($A085, bank $018). No map is loaded then, so nothing moves on the
  screen.
* **Collision loops with no caller.** Hit-test loops of the kernel's collision library (one object
  against a range of others) are linked into many games without a caller, e.g. Sub Hunter and Lawn
  Gems $C7AB, $C841 and $C8A5, Chuck Holes $D89B and $D92A (bank $146), Sea Destroyer $D82D, $D8C3
  and $D8F5, Fun Moves $D622, $D654, $D686 and $D6B8. Sub Hunter's $C7AB starts its index at 15
  and stops when it reaches 15 again after `INY`, so it would run through all 256 values if it
  were ever called (Fun Moves $D654 has the same loop).
* **"Clear both" routines that clear one axis twice.** Next to `StopObjectY`/`StopObjectX` and
  `ClearObjectAccelY`/`ClearObjectAccelX`, the kernel and the shared engine have two routines of
  three instructions, `JSR …Y / JSR …Y / RTS`, that call the Y routine twice. Neither is called
  (Sub Hunter $EC5D and $EC7C; engine $E9ED and $EA0C).

* **Sound driver: a store that cannot run.** In the shared sound driver (e.g. Pool Pro bank $10C,
  $8550-$855F) the `BNE` at $8557 is reached either from the `BNE` at $8550 or after `LDA #$0F`,
  so the zero flag is always clear and it always branches; the following `LDA #$1B / STA $0584`
  never runs. The same bytes are in every copy of the driver. The code handles the noise channel's
  `$E0-$EF` commands, which ran in no recording. Checked in the emulator by giving Bandit
  Racer's song a noise channel made of the sixteen commands: the handler ran sixteen times, the
  `BNE` fifteen times and the store never.
  Every copy also has a latent overlap in its "echo" (a stream command, `$EC`, that makes a square
  channel keep its last four periods): `RecordPeriodHistory` (e.g. Ricochet $8EDA, bank $154) stores
  the low bytes at offset $C1 of the driver's RAM block and the high bytes at offset $C9, with
  channel 1's entries at index 4-7 (`ORA #$04`). The high bytes have room for two bytes only, so
  channel 0's entries 2-3 land on $CB-$CC (the drum code's save byte) and channel 1's on $CD-$D0,
  the first of which is the sound request byte (`STA $05C9,Y` with Y = 4 is `$05CD` in Ricochet). A
  square-2 note with the echo on leaves its period's high byte there, and on the next frame the
  driver starts that request (0-7, music). No sound in the ROM turns the echo on: running every
  track of all 43 programs through the driver (tools/makensf.py) never cleared the echo's off bit
  on channel 0 or 1 and never left anything but $FF in the request byte, and `RecordPeriodHistory`
  ran in no recording. Checked in the emulator by putting `EC 01` in front of the square-2 part of
  Bandit Racer's song: on the song's first frame the request byte became $03, and on the next
  frame the driver started song $2B, Air War's, in its place.

* **Spawn wrappers with an empty slot range.** `SpawnObject` searches the object table from slot
  `$06` with `INX / CPX $07`, so it needs `$07` > `$06`. Some wrappers set both to the same value
  (the slot just past the table): the shared engine's at $EAC5 (`$06` = `$07` = 8, 8 slots), Road
  Works $E8AE (8) and Fire Fight $EDF2 (`$18`, 24 slots). The search then starts past the table
  and only stops when X wraps round, after 256 tries, testing other object properties as free-slot
  markers. In Fire Fight it is reached only from the map-object spawner (`SpawnMapObjectByClass`
  $D0FE, classes 1 and 2), which never ran in testing. The engine's belongs to map objects of
  groups 1 and 2 (`SpawnMapObjectNoSlots`, $D1C2, bank $01E), but no map has any: the 174 object
  records of Bandit Racer's four maps are all of group 0 or 3, and the other games' maps have no
  object records.
* **Hit points that no game uses.** When two objects touch, `RecordHit` takes each one's damage
  value from the other's hit points unless these are $FF (hit points `$04D8` and damage `$04E0` in
  the shared engine, $D310 and $D322; `$09B0` and `$09C0` in Leap, $D861 and $D873). Every record
  that creates an object, in the code and in the object lists of the maps, sets the hit points to
  $FF, so the subtraction never runs in any game. Games in which something needs several hits
  count them in variables of their own. Read from the code of the shared engine and the 13 kernel
  games that test collisions; it ran in no recording.
* **Acceleration flags of the object mover.** `MoveObjectY` and `MoveObjectX` look at four bits of
  an object's flag byte (`$08C0`): bits 4 and 3 make them add a second acceleration, bits 2 and 1
  reverse the step (e.g. Quick Shot $EB12, $EB3B, $EBCF and $EBF8). Only Grow and Mow sets bit 4
  ($A152, bank $1B3) and only the shared engine bit 1 (`ApplyObjectFacing`, $F072); in the other
  games these branches never run. Read from the code.
* **A timer interrupt that is never switched on.** Nearly every game installs an interrupt handler
  at start-up (`$3A/$3B`) and carries the code that restarts the timer, but only writes 0 to the
  switch `IRQEnable` (`$47`). Only Quick Shot, Leap, Flying Fish, Jewels and Rainbows ever set it,
  each with a handler of its own.
* **Breakpoint marks.** Thirty instructions in 15 games load a byte from an address between $5000
  and $5800, where the chip has nothing, and do not use it; Road Race has one that stores to $5000
  ($C38A, bank $0BE). The games use round numbers of their own for different places, e.g. Fun
  Moves $5000 ($A38B), $5100 ($AE73), $5200 ($A2E7), $5700 ($AF7D) and $5800 ($AE24), Ricochet
  $5003-$5005 ($A031, $A852 and $A86F), Globs $5500 and $5555 ($C3A3 and $DA88). Several stand
  where something rare happens: Paint's $5100 at $B185 (bank $1C1) where the player is caught,
  Drop and Stock's $5000 at $D627 where he is pushed out of a crate. They do nothing on the
  console and look like marks at which the programmers' emulator was set to stop.
* **More kernel routines that nothing calls.** Surf's Up has two small routines with no reference
  (bank $1E7): $EC86, an object's X position minus `$0AF0,X`, and $EC9C, which calls it and its Y
  counterpart $EC91. Jewels has one that copies an object's position to `$12-$15` ($EDE7; the same
  bytes are in Fire Fight at $EEBD and Sea Destroyer at $EE18). Matching Diamonds, Paddle Ball and
  Go Bang carry a signed table lookup ($E53A-$E57F) and the routine that only it calls
  (`ReadBankedWordTableSigned`, $E5A2). Target Shoot's fixed bank (bank $197) has a routine at $FCE1
  that would load four palette blocks through `CopyPaletteBlock`, and the whole of its map probe and
  map collision code ($F30F-$F9A5) is never reached. No `JSR`, `JMP`, word or immediate pair in the
  games' banks leads to any of them. Checked in the emulator: runs of 6,000 to 12,000 frames of
  each game executed no byte of any of them (Fire Fight's copy only in the earlier recordings).
* **`RTS` bytes that nothing reaches.** Some routines are followed by a spare `RTS`: Leap's bank
  $097 has eight directly after another `RTS` ($A0C4, $A0F6, $A195, $AF77, $B092, $B0E9, $B1A2 and
  $B957), Lawn Gems two ($A08E, $AC93), Sub Hunter three ($A109, $A996, $B048), and the boot menu's
  game list drawer ends in three `RTS` in a row ($C77D-$C77F). Sub Hunter also has an `RTS` after
  nine of its `JMP` instructions (e.g. $A805, $AB33, $B412), and the kernel has one after each of
  its three indirect jumps (e.g. Lawn Gems $EA15, $FA0E and $FA9B). Checked in the emulator: none
  of them is ever executed. Those directly after another `RTS` do show up as read, because the
  CPU reads and discards the byte after every `RTS`.

### Boot menu

* **Power button.** On a change of the power input (`$412C` bit 7), `CheckPowerButton` compares
  how long it was held (`$0FF1`) with `$0FF4`: a shorter hold would jump to $D584, which resets to
  the menu; a longer one writes 4 to `$411C` (power off) and clears the warm-boot signature. Both
  start-up paths ($CE59, $F853) set `$0FF4` to 0, so the comparison always passes and the
  short-press path never runs; its bytes are not decoded in any recording. The games carry the
  same check in their sound driver bank and none of them writes `$0FF4`, so there too a short
  press can never return to the menu. The emulator does not model the input.
* **Letters the game list never needs.** The routine that draws the game names has characters for
  the full stop, 0 and 1 ($C6AC, $C6B5 and $C6BE, bank $03E), which none of the 50 names contains.

### Games

* **Leap: the A button is ignored.** The play state (State42, $B62E) clears bit 7 (A) of `PadHeld`
  and `PadPressed` every frame before `PlayerRunFun` runs the frog. The frog's handlers still test
  A: A with Down ($A21D) moves the frog 8 pixels down and sets action $0D, and A alone ($A24B)
  sets action 9, a jump. There is one way to see both. When Start ends the pause, the pads are
  read once more after the mask, so if A is held together with that press, the frog jumps once, or
  with Down held as well drops through its ledge. Seen in the emulator with the unmodified ROM and
  pad input only (picture `Leap_unpause_jump.png`).
* **Leap: a scroll speed read past its table.** The speed of the tower comes from a table of 42
  bytes ($B958, bank $097; 1, and 2 in the last three entries) with one entry for every ten
  layers, and nothing limits its index `$059E`. At layer 420 the game reads the first byte of the
  code behind the table, $A9, which is -87 pixels a frame: the tower races off the other way, the
  counter runs to 430 in half a second, and there the next byte is 0 and the tower stops for good,
  with the frog lost off the screen. The game cannot be ended from there. Seen in the emulator
  with the layer counter and the index set to layer 415 (picture `Leap_layer_430_stop.png`).
* **Leap: floor types no map uses.** The frog's code knows a floor that throws it into the air
  with sound $10, in a pose that depends on its place (collision attribute bit 7,
  `CheckBounceFloorLeft` and its twin, $A713-$A7CA, bank $097), and the library behind it knows
  solid floors and ceilings (bit 6) and slopes. The blocks of the tower only have the attributes
  $00, $01 (a ledge) and $82 (the side wall, which the frog cannot enter). Read from the code and
  the map.
* **Lawn Gems: blowing up a gem makes the level unwinnable.** When an enemy is crushed by a
  boulder, `MowCellBelow`, `MowCellLeft`, `MowCellRight` and `MowCellAbove` ($D283-$D3FB, bank
  $1EE) mow the four cells around it whatever they hold, unless it is a stone wall (cell type 3).
  A gem there is gone, but the counter of the gems left (`$05D4/$05D5`) does not go down, and the
  EXIT sign ($BDD2, bank $1ED) only appears when it reaches 0. Seen in level 1 of the unmodified
  game: 14 gems on the lawn, 15 on the counter (picture `Lawn_Gems_gem_blown_up.png`). That the
  sign then never comes was read from the code.
* **Smash Ball: the opponent's look-ahead is always 0.** `UpdateOpponentAIBusy` ($CC4D, bank $126)
  multiplies the distance of a rolling ball by a factor to work out how far the opponent will have
  run when it arrives, but sets that factor to 0 just before ($CC80). The product is always 0, the
  opponent judges the ball from where it stands, and the limits at $CCC2 and $CCDA never apply.
  Read from the code; the code around them ran in a match of the unmodified game and these parts
  did not.
* **Road Ace: gravity reads code as data.** At $CEB1 and $CF15 the jump code loads `LDA $CF86`
  where `$CF86` is the routine that returns the frames since take-off. The load reads that
  routine's first byte ($AD, the opcode of `LDA`), so the value used is always $AD instead of the
  time in the air; a `JSR $CF86` was apparently intended.
* **Globs: one neighbour never checked.** The routine at $DB05 checks the cells around a position
  through `$06A0/$06A1`: (X-4, Y), (X, Y+4), (X-4, Y) again and (X, Y-4). The cell at (X+4, Y) is
  never checked.
* **Butterfly Catch: registers restored in the wrong order.** The delay loop at $B970 (engine bank
  $18) pushes A, P, X and Y, but pulls them back so that P gets the saved X, X the saved P and Y
  the saved A.
* **Motor Rally: Left rewritten as Right.** `ReadPadFacing` ($F012 in the shared engine, called by
  Motor Rally's steering) rewrites the pad byte `$34` as Right only (`AND #$FD / ORA #$01`) in
  both its Right and its Left branch.
* **Motor Rally: curves and hills that were cut.** The bike's sideways drift in a curve
  (`MotorRallyApplyCurveDrift`, $A41D, bank $013) and the movement of the horizon ($AB7A) read a
  curve direction `$06DD`, a curve step `$06DF`, hill flags `$06DE` and a hill step `$06E0`.
  Nothing in the game writes any of the four, so they stay 0: every road is straight and flat, and
  the branches for the other curve direction ($A43A, $ABA9) and for hills ($AC14, $AC28) never
  run. The four unused turn-warning signs (frames 43-46, see "Graphics that nothing draws") fit
  this. Checked in the emulator by writing the bytes on every frame of a race: with `$06DD` = 1
  and `$06DF` = $FF the bike is pushed to the right kerb and the skyline slides to the side; with
  `$06DE` = 1 and `$06E0` = $40 the horizon rises by about 15 lines. The road itself stays
  straight in both cases (pictures `Motor_Rally_curve_drift.png` and `Motor_Rally_hill.png`). A
  reaction of the rivals is switched off in the same way: a rival close to the player would take
  his speed plus 2 ($A58E), but only if `$06D0/$06D1` is not 0, and the game only ever clears
  these.
* **Road Works: a pause on Select that was cut.** The routine at $B750 (bank $17C) calls
  `BiosKeyFun` and flips `$0623` when Select is pressed. Nothing calls it. While `$0623` is set,
  `BlinkPauseSprite` ($B714) would blink a sprite and the input routine ($AEDE) would ignore the
  d-pad; since the only other write to `$0623` clears it, neither happens. In the input routine,
  Start with no direction and Select lead only to a `NOP` ($AF2B, $AF32).
* **Road Works: a two-player score library.** Bank $17C holds score code for two players at
  $A07D-$A3E5: add 100, 500, 1000 or 5000 points and take 1 from the lowest digit, each in a
  version for player 1 (score digits $06A1-$06A6) and one for player 2 ($06A7-$06AC), and small
  dispatchers ($A311-$A3E5) that pick the version by the player number at `$06B6`. Further
  dispatchers step a level per player (`$06AD/$06AE`, copied to and from the level `$06B5`), count
  down another byte per player (`$06AF/$06B0`) and swap a two-byte value (`$06B7/$06B8`) with a
  saved copy per player (`$06B1-$06B4`), the state a game of alternating turns would need. No
  `JSR`, `JMP` or word in Road Works' code banks reaches any dispatcher, and no instruction reads
  or writes `$06B6`; the game calls the player 1 routines
  `Add5000ToScore` ($A12A, from $B58C) and `Subtract100FromScore` ($A178, from $DC24) directly.
  Near the pause code, a routine at $B11C that nothing calls would, when the clock shows less than
  0:05, step the level number (`AdvanceLevel`, $A471) and set the flags that redraw the field and
  the score. Checked in the emulator with copies of the ROM patched to call one dispatcher when
  Select is pressed: with `$06B6` = 0 the score on screen went from 5000 to 5100, 5500, 6000 and
  10000 for the four adding dispatchers, and with `$06B6` = 1 the same amounts went into
  `$06A7-$06AC`, which nothing draws. The take-1 routine ($A15D) falls into
  `Subtract100FromScore` when the two lowest digits are 0 without setting them to 9, so 5000 less
  1 gave 4900. No instruction of the dispatchers, the player 2 routines or $B11C ran in the
  recordings.
* **Road Works: map-object spawner never called.** `$D4E6` (bank $17E), which reads the 16-byte
  object records of the map like Quick Shot's `SpawnMapObjects`, has no reference, so the record
  handlers at $D5B8-$D5F5 cannot run either.
* **Road Works: the demonstration leaves its road unfinished.** The cursor of the demonstration
  stops short of its targets along the bottom row, so the last straights land one square too far
  left: the square before the house stays empty, one straight is left in the bar, and the cursor
  then presses **EXIT**. This was the same in both demonstrations watched in the emulator (picture
  `Road_Works_demo_end.png`). The code has four more steps ($1C-$1F, from $BAFD, bank $17C) that
  are never reached.
* **Matching Diamonds: Start does nothing.** At $C9E7 the Start handler is `LDA $065F / CMP #$01 /
  BEQ` with a branch distance of 0, followed by `RTS`; both outcomes reach the same `RTS`.
* **Matching Diamonds: `MoveIntroLetterLeft` ($AD6D)** subtracts the low bytes and throws the result
  away (`LDA $0675 / SEC / SBC $0672 / LDA $0676 …`), so only the borrow is used.
* **Patch'n Go: a store into ROM.** At $CCF5 the walker's animation code counts `$086E` up to 16
  and then stores 0 to `$CD00`, an address in its own fixed bank, instead of to `$086E`. Nothing
  else clears `$086E`, so after the first 16 frames the walker's two animation frames swap only
  when the counter wraps round to 16 again, every 256 frames. The matching code for the second
  figure ($CE25-$CE31) resets its own counter `$086F` correctly. (The address is in the range of
  the mapper registers; whether the write has an effect there is not established.)
* **Sky Fighter.** The restart routine at $C2BC (like the one at $AE7E that is used, plus a call to
  `RandomNext`), the stub at $C2FA (a four-entry jump table whose entries all point at `RTS`) and the
  sound helpers at $E513 and $E519 have no reference in the game's banks. In `DrawAllSprites`, the
  `BCC` after `INC $0853 / LDA #$02` ($C4C5, $C4D4) tests the carry left by the earlier
  `CMP $0853`; on the equal path the carry is always set, so the `INC` is always undone at once.
* **Sky Fighter: an enemy that is never sent out.** `FireEnemyShots` (bank $0AD) has a case for an
  enemy of kind $D1 ($A696, $A892): a single shot that falls straight down from the enemy, in a
  shot mode of its own with its own movement code ($10, $AA45). No code creates an enemy of that
  kind; the kinds in use are $10 to $D0 in steps of $10, $D2, $D4, $D5 and $E0. Read from the
  code.
* **Sky Fighter: an energy refill that nothing asks for.** Every frame `DrawAllSprites` tests a
  flag ($C3CF, `$0D00`) and would set the energy to 69 if it were $FF. The only write to the flag
  ($AE80) stores 0.
* **Never-called hit checks and title code.** Target Shoot $DB18 (slot 0 against slots 20-23),
  Flying Fish $DBCF (slot 0 against slot 17), Get it Right $C7B7 (stops the sound) and $C7BD (a
  complete title loop) have no reference in their games' banks.
* **Butterfly Catch: hidden stage select.** While **READY** is shown at the start (state 5, $A119
  in engine bank $18), each press of Select adds one to the stage `$060E`, wrapping from 5 to 1.
  Checked in the emulator: Select presses during READY start the game on stage 2 or 3, with the
  extra butterflies of that stage (`ButterflyCatchSetupStage`, $B869, turns on n-1 of butterflies
  2-5 for stage n).
* **Bandit Racer: a fifth stage that is never played.** Stages are numbered from 0 in `$0604`.
  After stage 3 ends ($AEF7 sets `$0604` = 4), the next-stage jump table ($AFC1, engine bank $11)
  restarts the game ($AFEF) instead of starting stage 4. Stage 4 still has an entry in the stage
  record table ($AE2E), a count-down position, a fuel value and an end check ($AF0A); none of them
  is used.
* **Bandit Racer: a crash that no road can cause.** The test of the road under the car knows edge
  tiles of types 1 to 4. A tile of type 1 ahead of the car would start a crash of its own (actions
  4 and 5, $A42A and $A44E, bank $011): the car is moved to the left and right in growing steps
  until it stands clear of the tile, and other vehicles have an action for such a tile too ($A59B,
  $A634, $A948). The four road maps only hold edges of types 2, 3 and 4. A third kind of
  collision, with an object of hit class 6 ($A342, action 6 at $A527), has no object that could
  cause it. Read from the code and the maps; not run.
* **Sky Mission: missing speed cap and empty B handler.** `PushPlayerUp` ($AFB9, bank $1DD) does
  `CMP #$78 / BCC` to the very next instruction, so the upward speed is never capped at $78 as in
  its three sibling routines. At $C3D2 the B button test branches to the instruction after it
  either way, so B does nothing in play.
* **Sky Mission: a second explosion cuts the first one short.** When a shot hits the box under a
  balloon, `CheckShotHits` (bank $1DE) stores the box's explosion in the hit-effect table at index
  `$0D9F`, the number of balloon-burst effects ($C9E0), but counts it in `$0D80`, the number of hit
  effects ($C9F7); the other hit effects use `$0D80` ($CACD, $CB23). If a second box is shot while
  the first box's explosion is still playing, the new explosion takes the first one's slot and the
  first vanishes half-way; a box shot just after a balloon has burst gets its explosion written
  past the count, where it is not drawn. Checked in the emulator: in stage 1, shooting two boxes
  24 frames apart removed the first explosion at once; with `LDX $0D9F` changed to `LDX $0D80` in
  a copy of the ROM, both explosions played to the end.
* **Sky Mission: hit checks that run past the end of the list and slow the game down.**
  `CheckShotHits` ($C778) and `CheckType11Contacts` ($C66E, bank $1DE) set their limit to the
  number of entries plus one ($C788, $C688) and test it after each entry, so they also look up two
  entries that do not exist. `FindOverlappingEntry` ($CBDE) does not stop at the $FF end of the
  list: its index runs round the whole 256-byte page and finds the first entry of that type again,
  which takes about 75 scanlines per lookup. The frame overruns: in a stage 1 run the game's frame
  counter `$0600` stood still on 24 of 51 frames with a shot in flight, and in stage 3 without
  shooting on 41 of 199 frames; with `ADC #$01` changed to `ADC #$FF` at both places in a copy of
  the ROM, no frames (stage 1) or one (stage 3) were lost. In all ten stages the extra lookups only
  repeated the result of the real test. Because a stage is loaded over the old list without
  clearing it, a shot entry left past the end could be tested too: forced in the emulator with such
  an entry at a balloon, firing popped that balloon and removed the real shot. Not seen in play.
* **Ricochet: duplicate item handlers.** In the item jump table (bank $155, $AEB6) several items
  share identical code: items 2, 5, 12 and 15 (lose a ball), 3, 10 and 13 (one more ball), 1 and 11
  (strong ball), 4 and 14 (wider paddle).
* **Smart Monkey: wrong value in a display timer.** In `CheckThrowHitByShot` the branch for the
  first shot ($D5B5) stores $50 into the timer `$0610,X` and the throw's X position `$07B5,X` into
  `$0614,X`. The branch for the second shot ($D615) loads $50 but then loads `$07B5,X` at once and
  stores it into both, so the timer gets the X position. This code was not seen running.
* **Smart Monkey: the second shot never hits the rising object.** `CheckShotsHitRisingObject`
  ($D342, bank $0EE) tests the object at `$074F`/`$0750` against shot 1 (`$0746`/`$0747`) and,
  when shot 1 misses, branches to $D372 to test shot 2 (`$0748`/`$0749`). Both branches arrive
  with the carry set, and the `BCS $D3C5` at $D37C (meant, it seems, to follow the `CMP #$04` at
  $D384, which has no branch after it) is reached before anything changes the carry, so it is
  always taken: $D37E-$D39C never run and only shot 1 can hit the object.
* **Smart Monkey: a bouncing throw changes the first fox's picture.** When a fox's throw bounces
  off the monkey (`CheckFoxThrowHitsPlayer`, $A26D, bank $0E1), the code stores sprite $0C into
  `$0722` at $A293. That is the sprite of fox slot 0, whichever fox threw; a `,X` seems to be
  missing. A descending fox 0 only restarts its balloon animation, and a fox 0 that has landed is
  set back to its walking frame before it is drawn. A fox 0 still walking along the top branch,
  however, is drawn with the balloon frame, and its walk counter then steps through frames
  $0D-$13 (balloon, throw and hit pictures) instead of $14/$15 until it starts to descend.
  Checked in the emulator: in six bounces in recorded play, all by the throws of foxes 2 and 3,
  fox 0's frame changed each time; with fox 0 set walking on the branch from a saved state (RAM
  set to the values the game's own walk code writes), it walked on carrying a balloon after fox
  3's throw bounced.
* **Matching Diamonds: hangs after 27 returns to the title.** `PlayLevel` ($C2F5) is called with
  `JSR` at $C24A but never returns: the MENU button ($C4A0) and the end of the last level ($C4D0)
  jump straight back to the title at $C247, so each return to the title leaves the return address
  $C24C on the stack, and nothing resets the stack pointer. Every level start copies the 64
  attribute bytes of nametable $2C00 to $0180-$01BF, in the stack page (`DrawNametable`, $E841).
  After 27 returns the stack has grown down into that range: when the 28th game starts the copy
  overwrites the return address of the call at $E80E, which then returns to $E801 and draws the
  same screen again for ever with the display off. Checked in the emulator (quitting with MENU 28
  times leaves a black screen).
* **Paddle Ball: crashes after 19 completed games.** When all eight tasks are done,
  `ShowTaskBanner` ($D886) starts a new game with `JSR GameMain` ($D8B6) and never returns, so each
  completed game leaves 6 bytes on the stack (the return addresses of `RunGame`, `ShowTaskBanner`
  and `GameMain`) and nothing resets the stack pointer. Every level start copies 64 attribute bytes
  to $0140-$017F, in the stack page (`DrawNametable`). When the 20th game starts, the copy
  overwrites `DrawNametable`'s own return address; the program runs into `BRK` and the screen stays
  black. Checked in the emulator with a copy of the ROM patched so that each task ends after one
  ball and always counts as done ($CA07, $CAB9).
* **Paddle Ball: green balls on task 5.** When a ball lands, the check for the red bottle
  ($D1BF-$D1E7, bank $0DE) and the one for the blue bottle ($D32B-$D350) also count a green ball
  if the task is 5. That task only lets out red, blue and pink balls (colour pattern $0D, $CDB8),
  so neither part can run. Neither did in a run through all eight tasks of the unmodified game.
* **Fun Moves: a new record replaces the one below it.** At game over `EnterScoreInRecordTable`
  ($B98C, bank $0FC) writes the score over the first of the eight records at $0654 that is lower,
  without moving the lower records down, so the record it replaces is lost while the lowest one
  stays. With the starting table, a score of 43690 gives 50000, 43690, 30000 ... 5000: the 40000
  record is gone. The new record's LEVEL column also gets the COUNT value (`$05A5`) instead of the
  level (`$05A4`). Checked in the emulator, with the score set by patching the score reset at
  $B04F in a copy of the ROM.
* **Fun Moves: a column match changes the high-score table.** `ListCellsAboveMatches` ($A8A5,
  bank $0FC) keeps the start of each column match's cell list at `$0652 + 2 × n`, which runs into
  the record table at `$0654`: every column match overwrites the first record's high byte, and two
  to four matches overwrite more. The table is set up only at power-on, so the damage stays.
  Checked in the emulator: after one column match on the starting board the SCORE screen showed
  1ST 011600 instead of 050000.
* **Fun Moves: a big cascade freezes the game.** The row match list at `$0636` has room for five
  matches before the column list at `$0640`. When one refill makes six row matches, the sixth is
  overwritten by the column list's $FF end marker and read back as a cell number;
  `ListCellsAboveMatches` ($A7FD) then writes over the match lists and the record table, sparkles
  are drawn over the status panel, and the match flash never ends, so the board takes no more
  moves until time runs out. The SCORE screen is then full of garbage records. Checked in the
  emulator with a copy of the ROM whose starting board ($B628) gives such a cascade after one
  swap; not seen in play.
* **Fun Moves: the board can lock up.** Nothing checks whether a match is still possible. In
  scripted play of the unmodified ROM the board twice came to a state in which none of the 84
  possible swaps makes a row of three (picture `Fun_Moves_no_move_left.png`). It is not shuffled;
  the player can only wait until the time bar has used up the remaining chances.
* **Fungi: the time bonus is not really added.** After a level the time left is counted down to 0
  (`AddTimeBonus`, $A515, bank $02D). At each step the ones digit of the score (`$06DA`) should go up
  by 2, but it is overwritten with the old ones digit of the timer plus 2. Points come only from the
  carries, at the timer digits 9, 8 and 0, so ten units of time are worth 30 points instead of 20,
  and the score always ends in 3 afterwards, as in the pictures of the later levels
  (`Fungi_level_10.png`).
* **Sky Fighter: a shot ring with no slot limit (not reached in play).** The 18-shot ring of the
  stage 2-3 enemy kind $E0 ($B4F6-$B5AA) first stops every shot in flight (it clears the speeds of
  all 32 slots) and then looks for a free shot slot for each shot, starting from slot 0 with no
  upper limit. With 15 or more shots already on screen it would write past the 32-slot shot table
  at $0A20 (forced in the emulator, it overwrote $0940-$0951, $0A80-$0A91 and $0D40-$0D51). In
  play no shots were on screen when the ring fired. Also, the loop that clears the shots when a
  boss dies ($AC65-$AC78) never steps its index, so it clears slot 0 thirty-two times; the
  leftover shots freeze and are gone at the next stage.
* **Sky Fighter: a search that may never end.** Three routines of the large enemies look for a free
  one of the 32 enemy shots ($B08D, $B2AC and the loop at $B41E, bank $0AD). When all 32 are taken
  they start again from the first, without waiting for a frame, so the game would stop for good.
  Read from the code; whether play can fill all 32 was not checked.
* **Sky Fighter: aimed enemy shots test the wrong speed bytes.** When an enemy fires at the
  player (`FireEnemyShots`, bank $0AD), the shot's X speed is copied to $0830/$0831 and its Y speed
  to $0836/$0837 ($A7DC-$A7EE). The shot is then slowed by half while both speeds are 3 or more,
  but the Y test at $A7FB-$A80F reads $0834/$0835, bytes the enemy kind $90 code writes ($D29E,
  $D2A4), not the Y speed just stored. Probably a typo for $0836/$0837. How often it changes a
  shot's speed in play has not been measured.
* **Sky Fighter: spread shots replace shots already in flight.** When an enemy of kind $B0, $C0,
  $D0 or $D5 fires its three shots (`FireEnemySpreadShot`, $A8AE, bank $0AD), only the first goes
  into a free slot of the shot table at $0A20; the other two take the next two slots whether they
  are free or not ($A8EE, $A921), so a shot already on screen there disappears. Checked in the
  emulator: in a stage 0 run two shots of a falling row vanished when a kind $D5 enemy fired, and
  runs to the boss of each stage showed it 1 to 3 times per stage (with a copy of the ROM in which
  the player cannot explode, so the runs could go on). With 30 or more shots on screen the spread
  would be written past the 32-slot table; at most 24 slots were seen in use.
* **Bounce: the game cannot get past level 5.** `RunGameFrameLoop` ($C37A, bank $15E) compares
  the level target from the table at $D44B (15, 30, 50, 80, 120, then 1, 2, 4, 8) with the score
  in hundreds (`$062C`) for levels 1-6 and with the ten-thousands count `$0630` from level 7 on.
  But `AddScore` ($C7D1) never lets the score itself reach 10,000: once its high byte reaches $27
  (9,984) it clears that byte, takes 1 from the low byte and adds 1 to `$0630` ($C7FD-$C807). So
  the score in hundreds never exceeds 99, level 5's target of 120 (12,000 points) is never met,
  and levels 6-10 and the end sequence after level 10 (`PlayAllLevelsSequence`, $C3AA) cannot be
  reached; this is why the end lettering, which reads VICTROY, is never seen. The wrap also takes away 9,985 points
  and adds 10,000 on the display, so the score shown is 15 too high from then on. Checked in the
  emulator with a copy of the ROM patched to start at level 4 with 9,980 points: level 5 began at
  once, the next paddle return showed 10010, and the game stayed at level 5.
* **Road Race: a 500-point wreck can be worth as little as 100.** When a wrecked car is removed,
  `UpdateWreckedObjects` (bank $0BE) adds the slot's value from $CD26 to the hundreds digit
  `$0750` ($C9AE-$C9B5): 5 (500 points) for slots 0, 1, 18 and 19, 1 for the others.
  `CarryScoreDigits` ($C9CA) then sets any digit of 10 or more to 0 instead of taking 10 from it,
  before adding 1 to the next digit. With a hundreds digit of 6 to 9, a 500-point wreck therefore
  adds only 400 to 100 points (700 + 500 gives 1000, not 1200); the score itself never goes down.
  The top digit `$0753` is never carried. Checked in the emulator with the hundreds digit and a
  wreck set up in a save state: 600, 700, 800 and 900 each became 1000 when a wreck in slot 0, 1
  or 18 was removed, while 200 became 700.
* **Paint: the second creature can hang the game.** `TryNextEnemy2Direction` ($B0DC, bank $1C1)
  steps through the direction list at `$05EC` with no end check. `TryEnemy2MoveUp` ($A53F) tests
  whatever column the previous test left in `$05A4`, and enemy 1's cell counts as blocked, so with
  enemy 2 coming down the centre column to row 15 while enemy 1 steps into row 16, column 16,
  every direction fails; the index then runs on through RAM for ever and the game freezes. Checked
  in the emulator with the two creatures' positions set to that moment; not seen in random play.
  Enemy 1's list cannot run out this way.
* **Bird Craze: birds start facing the wrong way.** `InitGame` (bank $166) chooses every bird's
  first frame from bird 0's direction (`LDA $0630` at $C202 without `,Y`). Birds 1 and 3, which
  fly right, start on the left-facing frames $20/$21 and turn round after about a quarter of a
  second. Checked in the emulator.
* **Bird Craze: a counter that breaks at 100 birds.** The BIRD counter has two digits, `$0650` and
  `$064F`. When the units pass 9 the tens go up by 1 ($C310, bank $166), and nothing limits them.
  From the 100th bird of a round on, the sprite number of the tens digit runs past the 9 and other
  pictures are drawn in its place. Seen in scripted play of the unmodified ROM: with 157 birds an
  explosion covers the counter (picture `Bird_Craze_count_157.png`). The round is still passed.
* **Surf's Up: the game gets easier at 20,000 points.** `UpdateDifficulty` ($ABD4, bank $1E4)
  picks the difficulty from the score. For the ten-thousands digit it tests 4 or more (difficulty
  4) and then exactly 2 (`CMP #$02 / BEQ` at $ABF7, difficulty 2); 1 and 3 both give 3. So the
  order is 0, 1 from 5,000 points, 3 from 10,000, 2 from 20,000, 3 from 30,000 and 4 from 40,000.
  At difficulty 2 two kinds of object come less often than at 3 (intervals $D8 and $98 against $C0
  and $78 in the table at $AC58). A `BCC` in place of the `BEQ` was perhaps meant. Checked in the
  emulator with the score set in RAM.
* **Drop and Stock: a loop with the wrong registers.** `CheckThrownCrateHitsItem` ($D244, bank
  $18E) begins its loop with `LDA #$00` where `LDX #$00` is needed, indexes `$0AE0,X` with an X it
  never sets, and ends with `INX / CMP #$02`, comparing A instead of X. It runs whenever an item
  lies on the field. X still holds the item's column from the routine before, so only an item in
  the two leftmost columns is tested against the thrown crates; for the others the loop reads the
  RAM behind the two entries. No harm from this was seen in play.
* **Drop and Stock: a fall speed that is never used.** The crates fall faster by level
  (`UpdateFallingCrates`, $CF7D, bank $18E): 1.2 pixels a frame in level 1, 1.5 in levels 2 and 3
  and 2.5 from level 6 on. A speed of 2 is set at $CF97 behind `AND #$40` on the level digit,
  which is only ever 0-9; `AND #$04`, levels 4 and 5, was apparently meant. Those two levels keep
  the speed of level 3.
* **Ricochet: an eleventh brick layout.** The layout pointer table ($C11D, bank $156) has eleven
  entries, but the level counter `$0600` only reaches 9: on clearing level index 9, `$D82F` sets the
  game-complete flag `$06EE` instead of loading a next level, and the "next level" item ($AED6) does
  nothing from index 9 on. Entry 10 (a wall of blue bricks edged with pink) is therefore never
  loaded; patching the start level at file $2ACC14 to $0A shows it (wiki image
  `Ricochet_unused_level_11.png`). Each layout is stored in a 224-byte block, but `LoadBrickLayout`
  copies only $D0 bytes, so the last 16 bytes of each block are never read (they are $00 except in
  levels 7 and 8, where they hold a further row of the pattern).
* **Ricochet: the item's game-complete branch is dead.** In the "next level" item ($AED6, bank
  $155), `LDA $0600 / CMP #$09 / BCS $AEFA` skips straight to the end for level index 9 and up. The
  four instructions after the `JMP $AEFA` at $AEED (`LDA #$01 / STA $06EE / LDA #$01 / STA $06D8`,
  $AEF0-$AEF9), which would set the game-complete flag and end the level, are reached by no branch,
  jump or word; the `BCS` apparently should have gone to $AEF0. Checked in the emulator with the
  item placed above the paddle in a save state: caught at level index 8 it starts the last level,
  and at index 9 it just disappears and play goes on. In a copy with the `BCS` pointed at $AEF0
  the catch at index 9 ended the game, but on a black screen: the VICTORY lettering is drawn only
  from level index 10 (`RunGameCompleteText`, $D863), and these instructions leave the index at 9.
* **Road Works: the kernel's object engine never runs.** Road Works links the kernel's object
  library with its tables moved to $6000-$61FF ($E4B0-$EFE0: slot set-up, movement, animation,
  speed helpers, hitbox points, map collision and camera follow) and the per-frame loops that would
  drive it ($F4A2-$F53B). No `JSR`, `JMP` or pointer from outside this code reaches any of it, and no
  instruction in $E4B0-$EFE0 ran in the recordings; the game moves its objects with its own code.
  Bank $17E also holds six pair-collision loops for the same tables ($D74C-$D8B7) and two map-buffer
  routines ($CE9E, $CF12) that nothing calls. Read from the code; in the recordings, and in a
  further 20,000 frames of random play, no instruction in any of these ranges ran.
* **Quick Shot: a bonus saucer that never comes.** Entry 9 of the object type table ($A001, bank
  $081) names a complete record ($A1FB) and handler ($A20A): a one-frame object that moves right
  about a pixel a frame and is freed at the right edge. When a player shot hits it, it removes
  both, plays sound $11, lowers `$0588` and calls $A91E, which adds a life (`INC $05A2`, redrawn
  by $B573). The only code that spawns type 9 is `$B4C4`: it counts frames in `$059D` and
  `$059E`, and each time `$059E` reaches `$059F`, which `InitLevelVariables` sets to $0C (about
  13 seconds), it spawns the object at the left edge near the top of the screen (X 0, Y $20).
  Nothing calls `$B4C4`, so the handler and $A91E never run, and the object's picture, a yellow
  flying saucer (sprite frame 1, four tiles at $104080-$1040FF), is never displayed. Checked in
  the emulator with a copy of the ROM patched to call `$B4C4` once a frame: a small saucer crossed
  the top of the screen in about 250 frames, twice in the first minute, and shooting it raised the
  lives from 3 to 4 (pictures `wiki/images/Quick_Shot_unused_saucer.png` and
  `Quick_Shot_saucer_in_play.png`).
* **Fungi: a title loop after an `RTS`.** The start-up at $CB50 calls `TitleScreenStub` ($CB5A,
  bank $02E), which is a lone `RTS`. The bytes after it ($CB5B-$CB83) are a complete title loop:
  request song 0, load stage 0, switch the screen on, then each frame call $A2E6 (bank $02D), which
  every 24 frames copies a 12 x 2 tile block to row 20 of the screen from row 16 or row 20 of the
  stage in turn (a blinking prompt), until Start is pressed. Nothing points to $CB5B, so it never
  runs, and $A2E6 is called only from it. Checked in the emulator with the `RTS` changed to `NOP`
  in a copy of the ROM: the game opens on stage 0 without its maze (bricks, the clock and the
  SCORE and LEVEL labels) and waits for Start, and $A2E6 runs every frame, but nothing blinks,
  because both rows are plain bricks on this stage. The loop was written for a title picture that
  the game no longer has.
* **Leap: game routines with no caller.** Bank $097 holds routines that nothing calls: $AE51 takes
  one heart and either respawns the frog or ends the game; $AE7E counts calls in `$0599`, shows
  the count as a three-tile meter through $B7E4 and every third time plays sound $11 and adds a
  heart (`INC $0592`); five routines at $B982-$BB5C fill the spawn record with object types 0-4
  and spawn them; a timer at $B70F and a counter at $B7B2; and nine small routines at
  $AC70-$ACEC, three of which add 100, 300 and 500 to the layer count. Entries 1-4 of the map
  number table $B7D9 are never read either, because its index `$0571` is only ever 0. Checked in
  the emulator with copies of the ROM patched to call one routine when Select is pressed during
  play: the third call of $AE7E gave a fifth heart, and its meter tiles landed at PPU $2089, which
  in this game is part of the scrolling tower, so stray "2" tiles appeared among the platforms;
  $B982 put a second frog on the screen, and $BA40, $BA9F and $BAFE one more platform each (a
  green one, a grey one and a spiked one); $AE51 took one heart per call (a normal hit takes
  three) and, called in mid-play, broke up the picture. The meter routine is also in Free Throws
  ($A948).
* **Globs: ring 4 is never redrawn.** `RotateRingsFromPad` ($D577, bank $136) rotates ring 4 (the
  40 slots at `$0B80`) with `RotateRing4Left`/`Right`, which set its redraw flag `$0741`, and
  `CopyRingsToGrid` copies it into the cell grid. But `UpdatePlay` calls only `DrawRing0Step` to
  `DrawRing3Step` ($C1E3-$C1EC); ring 4's draw routines ($D965, and $D981 called only from it)
  have no caller. In play this stays hidden: a ball that reaches ring 4 sticks on a game-over
  cell and ends the game in the same frame, before the rings turn again. Checked in the emulator
  with a ball put into ring 4 in a save state and Left held: the ball was never drawn,
  `RotateRing4Left` moved it five cells round the grid (one step about every 110 frames), and
  when it reached a game-over cell the game ended with nothing to be seen at the rim. A block
  after `JMP $C702` at $C6DD in `MatchOrStickBall` ($C6E0-$C6FE, with the routines $C76E, $C780,
  $CAC0 and $CAE6 that only it calls) is reached by nothing.
* **Free Throws: a meter and a sound-effect engine with no caller.** The routine at $A948 (bank
  $13B) would draw a three-step meter (one of four 3-tile rows, picked by `$0599`) at PPU $2089;
  nothing calls it. A small sound-effect engine that writes the square-1 registers directly
  (from $D967, like the shared engine's `PlaySfx`/`UpdateSfx` with its variables at $0550-$056B)
  never runs either. Checked in the emulator with copies of the ROM patched to call them during
  play: the meter routine changed three tiles in the crowd above the court, one more per step
  (its tile numbers, $00 and $13, are not meter tiles in this game; Leap has the same routine),
  and the engine played its effects 1 to 6 through `$4000-$4003` (two short runs of notes and
  four swept tones).
* **Shared engine: three sound effects never played.** `PlaySfx` ($D839, bank $01E) is called
  only with effects 1, 3, 4 and 5. Effect 6 is started only by the routine at $D55E and effect 1
  also by $D522, neither of which is called, and effects 2 ($D8F9) and 7 ($D930) by nothing. Read
  from the code; not played in the emulator.
* **Shared engine: objects with their own collision map.** The point test of the map collision
  (`GetObjectMapCollision`, $ED3F, bank $01F) can first look the point up in a table that belongs
  to an object ($ED52-$EE3C, 235 bytes, mirrored objects included), as moving ground or platforms
  would need. It runs only for an object with hit-class bits 4 or 5, and no object of the ten
  games has them. Read from the code.
* **Shared engine: more routines that never run.** The wave-enemy spawner of Air War and Aero
  Engine (`SpawnWaveEnemy`, $FD74, bank $01F) places each enemy by one of six entry modes from the
  table at $FD91, but the 22 formation records of the two games (bank $015 $B519-$B63E, bank $016
  $B2FE-$B3BE) use only modes 0, 2 and 3, so the placement code of modes 1 ($FDBA) and 4 ($FDEC)
  never runs (mode 5 is a bare `RTS`). Pipelines (bank $019) has three routines with no reference:
  $A1B4 (sets an object's action to 0, like `PipelinesSetAction` with A = 0) and $A23E and $A287,
  which move an object's X or Y position to one of two fixed points within its 16-pixel cell.
  Butterfly Catch (bank $018) has a palette-cycling routine at $B9DF, like the one at $B9C9 before
  it, that nothing calls. In bank $01E a routine at $DAB8, which would store a direction's velocity
  at speed 8 straight into an object's speed bytes, has no reference; its twin
  `GetDirectionVelocitySpeed8` ($DA70) is reached only for speed 8, which no recording used.
  Checked in the emulator for the two entry modes, with the mode byte of Air War's mode-0
  formations changed in copies of the ROM: with mode 1 (X in steps of 8, Y $D4, the bottom of the
  screen) the first waves never came into view, and with mode 4 (Y taken from `$E2`) they came
  down as with mode 0. The other routines are read from the code; none of their instructions ran
  in the recordings.
* **Chuck Holes: level-grid slots.** Each level grid is stored in a 240-byte slot, but the copy
  into RAM takes only $E8 bytes, so the last 8 bytes of every slot are never read.
* **Shared library code with no caller.** Several games carry the kernel's trig-like tables
  (e.g. Smash Ball and Ricochet $E000-$E529, Paddle Ball $DA86-$DFE8, Space Shooter bank $14E
  $D048-$D58A) and a decimal conversion routine with its 10000/1000/100/10/1 table (e.g. Chuck
  Holes file $28E450-$28E820, Sub Hunter $E450-$E8FE) that nothing calls. More library code is
  carried but never called in most games: the five byte-stack routines at the start of the fixed
  bank ($E001 in most games), `SetStateMinor`/`NextStateMinor`/`IncStateMinor`, a score-add routine
  and a sorted high-score insert (e.g. Egg Catcher and Flying Fish $E596/$E5AD), the map loader and
  map scroller, object-against-map collision and camera-follow routines (e.g. Jewels $EF2D-$F46A,
  Flying Fish $ED3F-$F3C1, Fungi $F2AB-$F791), a stage slideshow player (menu $E74D, Get it Right
  $EDD2, Fungi $ECEE, Patch'n Go and Road Ace $ECB1), the sound driver's frame-divider entry (Fungi,
  Paddle Ball, the menu, Quick Shot and Road Works at $8142 or $8442, Jewels at $8B41, Target Shoot
  at $C142, the shared engine at $A142 in bank $01C) with the mute routine that only it calls
  (`ApplySoundMute`: $80F6 in Fungi, Paddle Ball and the menu, $8AF5 in Jewels, $C0F6 in Target
  Shoot), sine and
  arctangent tables (the 257-byte arctangent table read by Earth'sstarfighter's aim code at $8E28 is
  copied in 19 places, e.g. Fungi $DDB4 and Go Bang $D5CC), and nametable layouts that no stage
  record uses (all 13 of Paint's stages use layout 1; Fire Fight's 11 use layouts 0 and 1, so its
  `DrawNametablesLayout2` and `DrawNametablesLayout3`, $CCC7 and $CCE6 in bank $07E, never run).
  The shared engine's car-engine sound library
  is linked, uncalled, into Leap ($D9E8-$DF30), Quick Shot ($D830-$DCA2), Fun Moves (bank $0FE,
  $D72D-$DB9F) and Grow and Mow (bank $1B6, $D8B2-$DD24).
  The 1 KB sine and cosine table (256 words each) is also in 19 programs. Pool Pro's copy (bank
  $10F, $E001-$E400) is the only one read in the recordings, as its ball direction velocities, and
  it differs from all the others in two words: they have $0100 where Pool Pro has $00FF, at sine
  entry 192 and cosine entry 0 (e.g. Fungi $D9B4, Road Race $CD50, Paddle Ball $DA86, Drop and
  Stock $D90B). After the arctangent table several copies have a 64-byte table of two runs of 32
  values stepping by 8 ($BC down to $C4, then $44 up to $3C; e.g. Paddle Ball $DF87, Road Race
  $D251, Go Bang $D6CD, and a rotated variant in Sky Fighter $D9D7) that nothing reads.
* **Speed lookups with no table.** Next to `SetObjectSpeed`, the kernel has a routine that turns a
  number into a pointer to a 4-byte speed entry ($EC23 in Paint: A × 4 + $C5BE) and one that
  scales a vector by two such entries ($E77D in Paint, table $C5BE). In Flying Fish ($EC1B,
  $E77D), Bull's Eye ($EB0F, $E671), Egg Catcher ($EB05) and the shared engine ($EA6C) the `CLC`
  is followed by no `ADC` of a table address (`ASL / ROL` twice, then `LDA $04 / CLC / STA $04`),
  so the pointer would be 4 × the number, in zero page. None of these copies is called. Checked
  in the emulator by calling Egg Catcher's copy with A = 5 in a patched copy of the ROM: the
  pointer became $0014 and the object's four speed bytes were taken from RAM `$14-$17`. No
  instruction of any copy ran in the recordings.
* **Duplicated banks.** Sky Mission $3B6C00-$3B79F3 (bank $1DB) is a byte-for-byte copy of
  $3BAC00-$3BB9F3 (bank $1DD), and Jewels $376000-$37717D (bank $1BB) is a copy of
  $374000-$37517D (bank $1BA). No recording reads the copies.
* **Sounds that cannot be requested.** In Earth'sstarfighter, Free Throws, Jewels and Sky Mission
  the sound headers 1-5 exist, but the request tables map only to $06 and up. Some songs and
  effects with valid headers are never requested by any code either (e.g. Free Throws songs
  $29-$2C, Sky Mission songs $28-$2A); they play when a request is patched in.
* **Sub Hunter: random cells 16-31 never chosen.** `PlaceComSubsRandomly` ($B5FB) and
  `MarkRandomComCells` (bank $1FD) take a random cell as `RandomSeed AND #$2F` and retry while it is
  $31 or more. The mask clears bit 4, so cells 16-31 can never be the random cell, and the retry
  can never trigger; `AND #$3F` (0-63, retried above 48) fits the test.
* **Target Shoot: spawn test against the wrong byte.** `TrySpawnRandomObject` ($AE89) divides the
  counter `$0573` by 40 and then compares the remainder with zero-page `$00` (`CMP $00`), the
  work byte the division leaves behind, rather than with 0 (`CMP #$00`).
* **Pipelines: diagonal moves that cannot happen.** The pad handler (engine bank $19, $A026-$A08B)
  tests Left, Right, Up and Down one at a time, each ending with `JMP $A08E`, and only then tests the
  diagonals (Up+Left, Down+Left, Up+Right, Down+Right). Any diagonal press is caught by a
  single-direction test first, so the diagonal branches and their four routines
  (`PipelinesAccelUpLeft` etc., $A2F8-$A30D) never run.
* **Patch'n Go: time bonus carries wrongly.** `AddClockToScore` ($D331, bank $16E) adds each clock
  digit (plus a bonus) to a score digit. When the sum is 10-17 it subtracts 10 and carries 1, but
  from 18 on it subtracts 18 and carries 2 (`CMP #$12 / SBC #$12`), which is worth 20, so the
  score comes out 2 points too high in that digit. Seen in the unmodified game: 31,900 points plus
  7,800 and 600 gave a total of 40,500 (picture `Patchn_Go_stage_clear_40500.png`). In the digit
  that the screen shows as ten-thousands (`ScoreHundreds`, $083A), a sum of 10-17 subtracts 9
  instead of 10 (`SBC #$09` at $D3EA), which would make the total 10,000 too high. With the score
  set to 90000, a time bonus of 13200 gave 113200. In an unmodified game this cannot happen: a
  game has five boards at most, worth less than 16,000 points each, so the digit never carries.
* **Patch'n Go: EXIT can lead to an empty board.** `LevelBase` (`$0866`) picks the pair of layouts
  for the next board; a new pair starts every 4. It is not reset when the player chooses **EXIT**
  on the STAGE CLEAR screen, and after GAME OVER ($DAB7) and VICTORY ($DB4A) it is set to 4 before
  `PlayGame` ($C211) adds 4 once more. So every game after the first leaves out the second pair of
  layouts. After **EXIT** on the fourth board the value is $14, and the second board of the next
  game is taken from beyond the ten words of the pointer table $D5D9: the first two bytes of the
  unused eleventh layout ($D5ED) are read as the pointer $0102, which leads into the stack page,
  and the garden comes up with twenty empty tiles. Seen in the emulator with the unmodified ROM
  and pad input only (picture `Patchn_Go_empty_board.png`).
* **Globs: the match counter runs off its digit table.** `DrawCounterTens` ($C8C6, bank $136) takes
  the tens digit's tile from an 11-entry table ($D46C: the digits 0 to 9 and 0 again) with
  `MatchTens` as the index, and nothing limits that value or ends the game on it. At 100 matches
  the counter starts again at 00, and from the 110th match of one game the tile comes from the
  unused random list that follows the table ($D477). Checked in the emulator with `MatchTens` set
  in a save state and the next match scored in play: the tens digit was 0 at 100, a blank tile
  at 110 and 120 ($06, $0A) and a green ball at 130 ($02). No recording got that far in play.
* **Pool Pro: the collision angle table is read past the end of a row.** The table at $D21E (bank
  $10E) has rows of 9 bytes for distances 0-8, but the positions it is looked up with are taken at
  the end of the movement pass, when each ball may have moved one more step, so a distance of 9
  occurs. Column 9 of a row is column 0 of the next row, which is always 0. Seen in the emulator
  (lookups 0/9, 1/9 and 2/9 in long runs of random play). The lookups by speed can go further
  past the row, since speeds reach about 10.
* **Pool Pro: the game hangs when a ball lies on the cue ball's spot.** When the cue ball has to
  be put back it goes to ($4B, $60). If ball 2 or a higher one lies within 8 pixels of that spot,
  the loop at $A789-$A7B8 (bank $10D) moves the cue ball to ($3B, $60) and tests ball 1 against
  that place ($A7BD). If ball 1 is not there, the program goes to $A7AC, back into the first loop,
  which finds the same ball again. The two loops alternate for ever without waiting for a frame,
  and the game stops responding. Seen in the emulator with the unmodified ROM and pad input only:
  after two shots of a two-player game the program was still between $A789 and $A7C0 41 seconds
  later (picture `Pool_Pro_hang.png`).
* **Pool Pro: the worst way to clear a rack scores the most.** The tally after a rack ($CBC7, bank
  $10E) adds up the lengths of all turns with two or more balls and then counts that sum down with
  `DEC $09EB / BNE` ($CC45), adding 500 points each time. If the player never pocketed two balls
  in a row the sum is 0, the loop runs 256 times, and the total is 128,000 points too high, more
  than any cup asks for. Checked in the emulator with the unmodified ROM: six balls pocketed with
  a miss after each gave TOTAL 128600 and VICTORY, where a rack without a miss gives about 3,600
  (picture `Pool_Pro_tally_without_streak.png`).
* **Pool Pro: long number sequences pay too little.** For each ball pocketed in the order of the
  numbers the tally adds 3 times (in hundreds) the length of the run so far, but the
  multiplication at $CD21 (bank $10E) shifts the run counter `$06CB` itself down to 0. The second
  ball of a run gives 600 points and each further one only 300, however long the run. Seen in the
  emulator: 14-15 and 4-5-6-7 in one World Cup rack gave 1,800 points, not 3,300 (picture
  `Pool_Pro_tally_world_cup.png`).
* **Go Bang: the computer never prefers the centre.** When two cells score the same,
  `BreakTieByCentreDistance` ($C8B7, bank $176) should take the one nearer to the centre. It
  measures the new cell, loads the best cell so far with `LDA $0818`, but does not store it in
  `$BB`, where `GetCentreDistance` ($CBCB) looks, and so measures the new cell twice. The two
  distances are always equal and the instructions that take the new cell ($C8D1-$C8D6) never run:
  the computer plays the first of the equal cells, the one furthest up and then furthest left.
  Checked in the emulator with the missing store added in a copy of the ROM: the computer then
  answers a stone in the upper left part of the board on the side towards the centre, and not on
  the side towards the corner.
* **Sea Destroyer: harder, then easier again.** The time between two enemies is set from the score
  (`SetSpawnInterval`, $AD08, bank $1D4), but the code tests the ten-thousands digit for being
  equal to 2 and 4 instead of having passed them. An enemy can come 2 times in 192 frames below
  10,000 points, 4 times from 10,000 (the rate meant for 40,000), only 2 times again from 20,000
  to 29,900, 4 times from 30,000 and 6 times from 60,000. Seen in the emulator in a game played to
  101,100 points with the unmodified ROM.
* **Quick Shot: no level beside a finished game.** Clearing level 9 raises the level number to 10,
  and that number goes into the TOP SCORE table. The table routine ($BAB9, bank $081) looks the
  level up in a list of ten digits ($BA85), so 10 runs into the list behind it, and the tile comes
  from RAM at $0296. Seen in the emulator with the unmodified ROM after all nine levels were
  cleared: first place shows its score and LEVEL with no number (picture
  `Quick_Shot_top_score_blank_level.png`).
* **Drop and Stock: the tallest stack runs off the tables.** When the player stands on a stack of
  9 crates and presses A empty-handed, the row number for the cell lookup (`GetCellAtPixel`,
  $D64B, bank $18E) underflows to 15 and reads past the 11-entry row table ($D70F) into the crate
  X table; and a crate thrown onto a 9-crate column is written outside the 81-cell grid
  (`$0A00-$0A50`). Checked in the emulator with a staircase of crates set up in a save state
  (columns of 0 and 9 down to 2 crates; a full bottom row would be cleared): on the 9-crate
  column, A took its row from $D71E and picked up the top crate of the 2-crate column seven
  columns away. A crate thrown onto a 9-crate column was stored at `$0A53` (`STA $0A00,Y` at
  $D15E) and vanished: it is not drawn, and nothing read that byte afterwards.
* **Bandit Racer: the status panel is copied with twice its length.** `BanditRacerDrawTileRect`
  ($B062, engine bank $011) copies rows of tiles to a nametable; it takes the row length less one in
  `$07` and the number of rows in `$06`. `BanditRacerDrawStatusPanel` ($B0D2) asks for 6 rows with
  `$07` = $3F from $B10E to $2C00: 6 rows of 64 tiles, 384 bytes. The panel picture is 192 bytes
  ($B10E-$B1CD), 6 rows of 32, so $1F was needed. The copy runs on through the 8 attribute bytes at
  $B1CE and the 184 bytes of program code after them ($B1D6-$B28D), which land as tile numbers at
  $2CC0-$2D7F. `BanditRacerSetStatusAttributes` ($B0F0) makes the same slip: it passes 8 for its 8
  attribute bytes, so a ninth byte, the opcode $AD at $B1D6, goes to $2FC8. Nothing wrong was seen
  on screen: the status bar shows only the first rows of that nametable. Checked in the emulator: at
  the start of the game the loads at $B081 run from $B10E to $B28D and then from $B1CE to $B1D6.
* **Air War: random numbers read from program code.** While the player's plane explodes, an object
  is created each frame at a random offset from it ($ABAB, bank $015). The two offsets come from
  `AirWarGetRandomOffset` ($ABF0) through `LDA ($E0),Y`, where the pointer is $FE00 plus the low
  byte of $D8 plus a random byte (`$0641` or `$0642`; the carry is dropped) and Y is the number of
  the free slot (0-15). $FED8 in the fixed bank is a table of note periods ($0000, $06AE, $064E,
  $05F3 ...) that no instruction uses as such, but with a random byte of 0-255 the fetch lands
  anywhere in $FE00-$FF0E, mostly on engine code, whose bytes then serve as the random numbers.
  Harmless, since any byte will do. Checked in the emulator: in 3,200 frames of random play the two
  loads ran 718 times and read 246 different addresses from $FE09 to $FF0D.
* **Air War and Aero Engine: wave commands that no wave uses.** The enemy waves are run from a
  script ($BA07-$BCCF, bank $015, in Air War; $B7C4-$B9C7, bank $016, in Aero Engine) through
  tables of 49 commands ($B4AC and $B291). Neither script uses, among others, $22, which would
  wait for a number of frames (`$0643`); $25, which blacks out the palettes and stops the player's
  plane ($B33C, $B123); and $29, which destroys every enemy on the screen ($B366 with $B6F7;
  $B14D). Command $23 sets the scroll speed, but Air War's copy ($B3A0) reads the value from the
  script and then overwrites it with $FF, so the eight places where its script asks for speed 1
  have no effect; Aero Engine's copy ($B187) uses the value. Read from the code and the two
  scripts; none of the unused commands ran.
* **Air War and Aero Engine: remains of a second player and a timed bullet.** The player routines
  handle a player number in X, and the draw routine has a branch for a number other than 0, which
  makes that plane flicker ($A255, bank $015; $A56B, bank $016), but they are only ever run for
  player 0. The bullet routine knows a bullet that disappears after a time (flag bit 5, $A4B5 and
  $A7CB); every bullet is created with the flags $8A, $8E or $8F, without that bit. Read from the
  code.
* **Aero Engine: two slips in the wave script.** The script of the hidden game has a $00 too many
  after a wave command at $B8E7 and again at $B95F (bank $016). It is read as "wave 0" with the
  next two bytes as its parameters, which are really the end of a loop and the start of the next
  one. The script is out of step for four commands: seven enemies of wave 0 and eight of wave 4
  are sent out at once, and the loop that was open is never closed. Because of the two open loops
  the script does not start again at its end as Air War's does: it plays its last part, from
  $B958, four times and then reaches the end command $2F. Read from the script; not checked in the
  emulator.
* **River Racing: an unused start.** Action 0 of the player's boat ($A027, bank $014) counts
  `$0601` down and lets the boat go when it reaches 0, or earlier if A is held. The boat is always
  created in action 1, and no code sets action 0. Read from the code; not run. At the end of the
  fourth level the game also asks for the game-over state ($A5D3) and overwrites the request with
  the level-end state in the next instructions, without harm, since that state sees the last level
  itself and restarts the game.
* **Sub Hunter: the cell search can look one entry too far.** When the battle starts,
  `MarkPlacedSubsOnBoard` ($AA71, bank $1FD) looks up each of the four submarines' positions in the
  table of the 49 board cells ($B82D, a (Y, X) pair per cell). The search loop gives up only when
  its index reaches 50 (`CMP #$32` at $AB2B), so a position that matched no cell would also be
  compared with a 50th pair at $B88F/$B890. Those bytes begin a second cell table that nothing
  refers to (49 pairs at $B88F-$B8F0: the same grid moved 16 pixels down and right). A placed
  submarine always stands on a cell, so the search ends before that: the recordings that reached the
  battle never read $B88F or $B890. Checked in the emulator with the four positions set in a save
  state before the battle: with every submarine on a cell neither byte was read; with one moved a
  pixel off its cell, the compare at $AAA6 read $B890 with index 49, nothing matched, and the
  routine returned at $AB2F without marking that submarine or the ones after it on the board.
* **Sub Hunter: a second pause sign.** Entry 5 of the object type table ($A001, bank $1FD) leads
  to a complete record ($A301) and handler ($A30A) for an object that rises a pixel a frame, stops
  at Y $84 or $7E, waits there while the game is paused (`$3F`) and then removes itself. The code
  is that of the pause sign in Lawn Gems ($CC1B), so it is apparently an earlier version of Sub
  Hunter's own. No spawn uses type 5. Read from the code; not run.
* **Rainbows: the sparkle reads one byte past its table.** The sparkle animation ($C53C, bank $1F6)
  adds 1 to its step every 5 frames and loads the sprite number from the 4-byte table at $C581 ($19,
  $1A, $1B, $1C) with the new step, 1-4, as the index ($C554). At step 4 the load takes the byte
  after the table, $20 (the opcode of the `JSR` at $C585). The code then finds the step at 4, sets
  it back to 0, switches the sparkle off and loads entry 0, so the wrong value is never drawn.
  Checked in the emulator: each sparkle ends with the load at $C554 reading $C585.
* **Sea Destroyer: an object type that is never created.** Entry 22 of the object type table ($A001,
  bank $1D4) leads to a complete record ($A3D6: one frame, number 8) whose handler is a lone `RTS`
  ($A3DF). No spawn uses type $16: the spawn type is always one of the constants 0, 1, $0E-$15, $17
  and $18 or comes from two six-entry tables ($AC06, $AC0C) that hold types 2-$0D. The kernel's
  map-object spawner, the only other source of a type, cannot run, because it needs the map scroll
  flag `$87` = $80, which only the uncalled free-scroll routine sets, and the game never loads a
  map. A copy of `SpawnGameOverObject` ($AA1E) that would create type $17 instead of $18 ($A9C2) and
  a set-up routine at $ADF6 are not called either. Checked in the emulator with a copy of the ROM
  in which the pause sign's spawn creates type $16 instead ($AD43): Start then put an object with
  sprite frame 8, a small slanted dark-blue shell, at the ship's position; it never moved, its
  handler at $A3DF ran once a frame, and it stayed until all objects were cleared.
* **Earth'sstarfighter: states no object reaches, and a routine block with no caller.** The state
  tables of object types 6 and 8 ($C3E0 and $C426, bank $05E) have entries that are never used:
  states 2, 3, 7 and 8 of type 6 (two lone `RTS`, $C98A and $C994) and states 2-8 of type 8
  (handlers $CBB6-$CBC0). The spawn lists of the four rounds create type 6 with state 0, 4 or 6
  and type 8 with state 0, a hit sets state 9, and the handlers only step 0 to 1, 4 to 5 to 0, 6
  to 5 and 9 to 13. Three more kinds of enemy have a flicker for being hit that never comes: type
  7 in states 11 to 15 ($CA5B-$CAF4, while it turns), types 9 and $0A in states 4 and 5 ($CBDC and
  $CC06) and type $0B in states 4 to 8 ($CC30); neither the spawn lists nor the code set these
  states. The map scroll has a downward half (`ScrollMapDown`, $E9E1, and $EA1C, bank $05F), but
  the direction byte is only ever set to up. The first entry of the demo's input table ($E52C,
  bank $05F) is skipped, because the index is stepped before the first read (seen in a trace of
  the demo: the first reads use index 2; the read flag on $E52C in the recordings is the discarded
  read after the `RTS` in front of the table). The fixed bank holds a block of seven routines that
  nothing calls ($FD5F-$FE7B: one writes $0F to `$4034`, sets the PPU address to $3F01 and writes
  $03 to `$4014`; a 24-bit add; number formatting), and an entry in front of `DrawMetasprite`
  ($FACE, which would first subtract `$50-$53` from the position) that no call uses. Read from the
  code; in the recordings the table words of these states were never read and no instruction of
  these handlers or routines ran.
* **Fun Moves: the character never cheers.** The character beside the board (object type 6, handler
  $A47B, bank $0FC) picks its cheering frames only while a match flashes (play phase 1). But the
  handler of the pieces (type 3, $A2E2) returns to the object loop with X changed by
  `DrawMatchFrame`, to twice the match index, so the loop goes on from another slot and skips the
  character's slot until the flash is over. The sad frames for the end of the game are never shown
  either: `ShowGameOver` ($B92E) clears all objects in the same step that sets the game-over phase.
  Seen in the emulator with a trace of the object loop: the character kept its two standing frames
  through a double match. The kernel's pause routine (`HandlePause`, $E8E7) has no caller, so Start
  does nothing during play and the PAUSE panel is never seen.
* **Matching Diamonds: PRESS START is prepared but never drawn.** `ShowTitleScreen` ($C251, bank
  $0CE) stores sprite $30 with the position ($68, $D8) and then sprite $31 with ($98, $D8) in the
  cursor's variables (`$0600/$0603/$0605`) on every frame of the visible half of a 60-frame blink
  ($C29E-$C2B9), but never calls `DrawCursor` ($C90F) or `DrawSpriteAt`. The two sprites, PRESS and
  START (16 tiles at $191200-$1913FF), never appear, and the title has no text. With the two calls
  put in, in a copy of the ROM (30 bytes at file $19C29E), PRESS START shows at the bottom of the
  title (`wiki/images/Matching_Diamonds_unused_press_start.png`).
* **Drop and Stock: an item that never appears.** `UpdateItemAppear` ($D16E, bank $18E) picks the
  item from a random number 0-15 ($D192): 0-4 give type 1 (the shoes, sprite $43), and both other
  ranges give type 3 (`LDA #$03` at $D19E and at $D1AE; the spinning disc, sprites $44-$47). Type 2,
  the hamburger (sprite $48, tiles $316D40-$316DBF), is drawn by `DrawItem` ($D1C0, its branch at
  $D20B) and handled when it is collected, but nothing sets it. One of the two `LDA #$03` was
  probably meant to be `LDA #$02`. Read from the code.
* **Wake the Baby: VICTORY can never be shown.** After a level `AdvanceLevel` (bank $12E) adds 1 to
  the level number and shows the VICTORY box (`ShowAllLevelsDone`, $C2DA; sprite frame 7, tiles
  $254AC0-$254C9F) only if the number is then $16 or more (`CMP #$16` at $C2D0). The game stops
  after its 21st level, when the number is $15, so the test never passes and the game returns to the
  instruction screen without a word; the test is apparently one too high. Checked in the emulator: a
  run started at the last level with the level counted as solved went straight back to the
  instructions, and the box appeared only when the level number was set one too high
  (`wiki/images/Wake_the_Baby_unused_victory.png`).
* **Egg Catcher: one explosion frame is skipped.** The explosion's frame list ($B3A4, bank $185) is
  19, 20, 21, 22, 23, 22, 25, 26. Frame 24 (the fireball with a large dark hole, tiles
  $301460-$30151F) is in no list; the second 22 is apparently a slip for it, so the fireball closes
  up again for a moment before it fades (`wiki/images/Egg_Catcher_unused_explosion.png`). Read from
  the data.
* **Small routines with no caller.** No `JSR`, `JMP`, branch, word or immediate pair leads to any of
  these, and none ran in the recordings. Ricochet $B2CF (bank $155) steps a three-frame
  animation every 8 frames and draws two sprites from the tables $B41B and $B41E ($1E-$20 and
  $21-$23) at Y $C0, moving left, and sprite $24 at ($80, $70) once `$06D2` is 1; its variables
  `$06D0-$06D4` are otherwise only cleared. Called once a frame in a patched copy of the ROM, it
  walks the pink brick and the red ball across the bottom of the screen and then shows the word
  START: an opening for each level, made of the sprite frames the game otherwise never draws.
  Paddle Ball $C621 (bank $0DE) loads stage 0 and waits in a frame loop for the A button; on the
  press it draws an 8 x 2 tile block and returns. It is the only caller of the kernel's screen
  block routine ($E986) in that game, and the start-up calls the lone `RTS` after it instead
  ($C683); called in its place it shows the empty playfield until A is pressed. A second wait
  loop in front of it ($C5DA) has no caller either. Matching Diamonds $A44D (bank $0CD) draws
  sprite 9 at `$0628`/`$0627`, and $A805 queues three 1 x 1 screen blocks, which blank three
  cells of the board. Patch'n Go $D29D (bank $16E) counts `$0830` up to $18 and draws sprite
  frames $33 and $34 at ($78, $77) and ($98, $77): patched in, the words STAGE 1 stand in the
  middle of the screen for the first 24 frames of a level. Go Bang $CD02 (bank $176) draws
  sprite 2 at Y $20 or sprite 3 at Y $40, X $E4, chosen by the difficulty `$0884`: the words
  EASY and HARD as sprites, beside the label the game draws in the background. Sky Mission $AEE3
  (bank $1DD) loads a stage's word from the table $B305, as the used code at $A2A0 does. Paint
  has two stubs, `JSR $B7F7 / RTS`, after the velocity routines of its two creatures ($A43D and
  $A653, bank $1C1). The first five were run in the emulator; the last two are read from the
  code.
