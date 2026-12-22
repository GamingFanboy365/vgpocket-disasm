<!-- Generated from wiki/Shared_engine.wiki by tools/wiki2md.py; do not edit. -->

# Shared engine

The **shared engine** is a single 128 KB program on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md) (ROM $020000-$03FFFF) that contains ten games. Nine are on the menu; the tenth, [Aero Engine](Aero_Engine.md), is never started. In the disassembly it is the module `src/engine10`.

## Sub-games

The [boot menu](Boot_menu.md) starts all nine entries with the same banking values and a different *sub-game* number, which the engine reads from the stack at start-up and keeps in RAM $90.

| Sub-game | Game | Menu category |
|---|---|---|
| 0 | [Bandit Racer](Bandit_Racer.md) | Racing |
| 1 | [Motor Rally](Motor_Rally.md) | Racing |
| 2 | [River Racing](River_Racing.md) | Wits |
| 3 | [Air War](Air_War.md) | Shooting |
| 4 | *[Aero Engine](Aero_Engine.md)* | none |
| 5 | [Butterfly Catch](Butterfly_Catch.md) | Wits |
| 6 | [Pipelines](Pipelines.md) | Wits |
| 7 | [Bird Droppings](Bird_Droppings.md) | Wits |
| 8 | [Go Ball](Go_Ball.md) | Wits |
| 9 | [Spin Ball](Spin_Ball.md) | Wits |

Two ten-entry tables at CPU $C25E and $C272 give each sub-game its NMI and IRQ handlers. Most sub-games share the default pair ($F738 and $F6C2); Motor Rally, Air War and sub-game 4 have their own. The tables have room for exactly ten games, so 4 is the only number the engine supports that the menu never uses.

## A cartridge-style kernel

The engine's main loop calls the same routines as the [JungleTac kernel](JungleTac_kernel.md) (`ClrACTFun`, `BiosKeyFun` and so on), but its start-up code differs from the one in the stand-alone games. Its reset handler disables interrupts by writing to $E000, the MMC3 cartridge mapper's IRQ-disable register, where the stand-alone games write the [VT09](VT09.md)'s own register $4103. (VT chips also understand MMC3-style register writes, so both work.) The leftover kernel source shows where this comes from: its start-up code has an `IF JT5CPU == 1` switch, and the other branch writes `PortE000Reg`. The shared engine was built with the cartridge branch, suggesting its games were first written for an MMC3-style cartridge board and later moved onto the VG Pocket. Its RAM layout is also older: for example the main loop sets its frame flag at $3C rather than at $3E.

## Unused stages

The engine has a stage table like the stand-alone games, but only stages 3-6 are ever loaded. The stage number in $4E is set to only four values: 3 by [Motor Rally](Motor_Rally.md) ($A8EB), 4 at $A04C (bank $18), 5 by [Bird Droppings](Bird_Droppings.md) ($B55F, bank $11) and 6 at $BA57 (bank $18). The records for stages 0-2 (bank $1E, $C00F-$C062, with palettes at $C01B, $C037 and $C053) and their screens (bank $1D, $8000-$8BFF) are never read.

![Stage 2: a TV TILT BOY menu listing the engine's ten sub-games under other names. The READY and the sprites in the corner belong to Go Ball, the game that was patched to load it.](../../wiki/images/Shared_engine_stage_2.png)\
*Stage 2: a **TV TILT BOY** menu listing the engine's ten sub-games under other names. The READY and the sprites in the corner belong to Go Ball, the game that was patched to load it.*

![Stage 0: FAST RUNNER.](../../wiki/images/Shared_engine_stage_0.png)\
*Stage 0: **FAST RUNNER**.*

![Stage 1: Rally RACER.](../../wiki/images/Shared_engine_stage_1.png)\
*Stage 1: **Rally RACER**.*

The three unused stages hold the screens of an earlier front end. They were shown by patching the stage number that one of the engine's games loads at $BA57 (bank $18) in a copy of the ROM, so the small sprites in the top corner (lives and a timer) and the word READY between the pictures belong to that game ([Go Ball](Go_Ball.md)), not to the screens.

- **Stage 0** is a title screen reading **FAST RUNNER** over a white racing car with the number 5.
- **Stage 1** is a title screen reading **Rally RACER** over a similar car seen from the front.
- **Stage 2** is a menu headed **TV TILT BOY** with two pictures. It lists ten games in two columns: **Runner Car**, **Motor Rally**, **Ocean Quest**, **Last Cabra** and **Aero Engine** above a box reading "For Joypad Control", and **Insect Chase**, **Pinball Track**, **Birdie Nest**, **Bingo Zap** and **Spin Ball** above "For Tilt Control".

### The menu's cursor

![The unused cursor (beside Birdie Nest) and control marker (bars along the "For Tilt Control" box) running on stage 2 in a patched copy of the ROM.](../../wiki/images/Shared_engine_TV_TILT_BOY_cursor.png)\
*The unused cursor (beside Birdie Nest) and control marker (bars along the "For Tilt Control" box) running on stage 2 in a patched copy of the ROM.*

Part of the menu's code survives in bank $11 ($AB72-$AC8B): two object types, numbers 10 and 11 of that bank's object table ($A015 and $A017), that nothing ever creates.

- Type 10 is the cursor (sprite frame $33). Each frame it takes the sub-game number from RAM $90 and moves it with the pad: Up and Down within a column of five, wrapping round; Left and Right between the columns; Select to the next game, wrapping from 9 to 0. It writes the number back to $90 and places itself next to the name: Y $84-$C4 in steps of 16, X $0C for the left column and $8C for the right. So the menu position is the engine's own sub-game number, with the left column holding sub-games 0-4 and the right column 5-9. That makes **Runner Car** [Bandit Racer](Bandit_Racer.md), **Ocean Quest** [River Racing](River_Racing.md), **Last Cabra** [Air War](Air_War.md), **Insect Chase** [Butterfly Catch](Butterfly_Catch.md), **Pinball Track** [Pipelines](Pipelines.md), **Birdie Nest** [Bird Droppings](Bird_Droppings.md) and **Bingo Zap** [Go Ball](Go_Ball.md), and [Aero Engine](Aero_Engine.md) an ordinary entry of the menu.
- Type 11 (sprite frame $32) marks one of the two boxes at the bottom. Select flips bit 4 of $90, and the marker moves to "For Joypad Control" (bit 4 clear, X $40) or "For Tilt Control" (bit 4 set, X $C0).

Both play sound $14 on each move. In a patched copy of the ROM, with stage 2 loaded, both objects created and frames $33 and $32 taken from bank $10's sprite table, they draw an arrow beside the names and light bars along the edges of the chosen box, and they move as described. The code that created the objects is gone, but bank $10's table is apparently the one the menu used: its frames $32 and $33 are a long box outline and a small arrow that no game of the engine draws (tiles at $00BA80-$00BAFF, see [Graphics not seen in testing](#graphics-not-seen-in-testing)).

Nothing else of the front end is left. No code loads stages 0-2, creates the two objects or starts the chosen game. The major states 1, 2, 5 and 6 of the engine's state table are empty (a single RTS each) and never entered. A ten-byte table at $C254, between the per-game tables, holds $00 for sub-game 0, $01 for sub-game 1 and $FF for the others. Nothing reads it, but its values fit a "title stage" for each game: FAST RUNNER for Runner Car and Rally RACER for Motor Rally. That is an inference, and the title pictures look like neither game (Bandit Racer has a small car seen from above, Motor Rally a motorbike).

The disassembly's tool `tools/tvtiltboy.py` rebuilds the front end as a stand-alone NES (MMC3) ROM from a copy of the VG Pocket ROM: it adds about 150 bytes of new code that loads stage 2, creates the two objects and starts the chosen game on Start, and returns to the menu when a game ends. All ten games start and play from it.

No tilt input exists in the ROM. The engine reads only the serial pads ($4016/$4017, bit 0), and every sub-game, in either column, reads the same pad-1 bytes. Bit 4 of $90, the control choice, survives the start of a game (the engine clears $90 with AND #$1F), but nothing reads it.

## Graphics not seen in testing

The engine keeps the tiles of all its games in the first 128 KB of the ROM ($000000-$01FFFF), as 1 KB pages of plain two-bit tiles. The recordings never displayed 21,344 bytes of them. Of these, 8,928 bytes belong to the unused front end or to no game:

- **FAST RUNNER** ($0004C0-$000FDF in pieces, 2,464 bytes): the letters and the car of stage 0. **Unused**, like the stage. The last 416 bytes ($000E00-$000FDF) are past the end of the stage's set and hold copies of [Motor Rally](Motor_Rally.md) sprite tiles.
- **Rally RACER** ($001000-$001FDF in pieces, 3,328 bytes): the letters and the car of stage 1. **Unused.**
- **TV TILT BOY menu** ($002000-$002F7F in pieces, 2,944 bytes): the heading, the two pictures, the game names and the control boxes of stage 2. **Unused.**
- **The menu's cursor** ($00BA80-$00BAFF, 128 bytes): frames $32 and $33 of bank $10's sprite table, a long box outline and a small arrow. **Unused.** No game of the engine draws these two frames, which fits the cursor and the control marker having taken them from this bank.
- **Loose tiles** ($00BFA0-$00BFDF, 64 bytes) in a sprite page that no game maps. **Unused.**

The other tiles of the three stage sets count as displayed although the stages are never loaded: in short emulator runs every game of the engine fetched a few tiles from the first pages, and [Bandit Racer](Bandit_Racer.md) and [Aero Engine](Aero_Engine.md) several hundred bytes of them.

The other 12,416 bytes are in the pages of the ten games and are described in their articles:

| Game | Used, not reached | Unused | Not determined |
|---|---|---|---|
| [Bandit Racer](Bandit_Racer.md) | 768 | 0 | 288 |
| [Motor Rally](Motor_Rally.md) | 0 | 5,504 | 0 |
| [River Racing](River_Racing.md) | 96 | 512 | 0 |
| [Air War](Air_War.md) | 160 | 0 | 928 |
| [Aero Engine](Aero_Engine.md) | 304 | 240 | 288 |
| [Butterfly Catch](Butterfly_Catch.md) | 512 | 480 | 0 |
| [Pipelines](Pipelines.md) | 256 | 0 | 320 |
| [Bird Droppings](Bird_Droppings.md) | 64 | 704 | 0 |
| [Go Ball](Go_Ball.md) | 0 | 480 | 0 |
| [Spin Ball](Spin_Ball.md) | 112 | 400 | 0 |

## Unused code and bugs

- Next to `StopObjectY`/`StopObjectX` and `ClearObjectAccelY`/`ClearObjectAccelX`, the engine has two three-instruction routines that call the Y routine twice (`JSR …Y / JSR …Y / RTS`) where both axes were apparently meant. Neither is called ($E9ED and $EA0C).
- The spawn wrapper at $EAC5 sets both the first and the end slot of its search to 8 (the slot just past its 8-slot table), so `SpawnObject` starts past the table and only stops when the index wraps round, after 256 tries. It belongs to map objects of groups 1 and 2, which no map of the ten games has.
- **Three sound effects never played.** The engine's own effect player (`PlaySfx`, $D839) is only started with effects 1, 3, 4 and 5. Effect 6 is started only by a routine ($D55E) that nothing calls, and effects 2 and 7 by nothing. Read from the code; not played in the emulator.
- **Square-1 parts that never play.** In the engine's sound bank ($01C) the headers of song $28 ($B9EA, also used for $2A) and song $29 ($BC94) point the square-1 channel at a lone end byte `$FF` placed just before its stream, so the channel stops at once. The streams that follow ($B9F5-$BAE1 and $BC9F-$BD8F) are complete square-1 parts that loop to their own start. These are the songs of [Bandit Racer](Bandit_Racer.md) and [River Racing](River_Racing.md) (requests 0 and 2) and of [Motor Rally](Motor_Rally.md) (request 1), so their music plays on square 2 and the triangle only. [Quick Shot](Quick_Shot.md), [Sea Destroyer](Sea_Destroyer.md) and [Sub Hunter](Sub_Hunter.md) have songs laid out the same way. Checked in the emulator: in Bandit Racer and Motor Rally the driver reads the end byte and nothing of the stream after it; with the two header pointers moved one byte on ($0399EC = `F5 B9`, $039C96 = `9F BC`), the square-1 parts play in time with the rest of each song.
- **[Air War](Air_War.md)**: a ninth map screen with its own metatiles, which the screen table does not list; its one row holds the pieces of the status bar.
- The wave-enemy spawner of Air War and Aero Engine (`SpawnWaveEnemy`, $FD74) has placement code for entry modes 1 and 4 that no formation record uses. With the mode byte of Air War's formations changed in copies of the ROM, mode 1 starts the enemies at the bottom of the screen, where the first waves never came into view, and mode 4 brings them down as mode 0 does. [Pipelines](Pipelines.md) has three routines with no reference ($A1B4, $A23E and $A287, bank $019), and [Butterfly Catch](Butterfly_Catch.md) a palette-cycling routine at $B9DF (bank $018) that nothing calls.
- **[Bandit Racer](Bandit_Racer.md)**: the status panel is copied to its nametable as rows of 64 tiles instead of 32, so the copy runs on through 184 bytes of program code, which land as tiles in a part of the nametable that is not shown ($B0D2, bank $011). Checked in the emulator.
- **[Air War](Air_War.md)**: the random offsets of the player's explosion are read from $FE00-$FF0E in the fixed bank, a note period table at $FED8 and the program code around it (`AirWarGetRandomOffset`, $ABF0, bank $015). Checked in the emulator. This is why the emulator's access log marks engine code in that page as read.
- The player's speed step in Air War and Aero Engine comes from an 8-entry table ($AA83, $ABD1) whose index is only ever 2. The plane's step is the table value plus one, 4 pixels a frame; the other entries work when the index is poked in the emulator (2 to 6 pixels a frame).
- Both games' pick-up code allows for types $25 to $27, but only $27 is ever dropped. A pick-up of type $25 or $26, forced in a copy of the ROM, is invisible but is collected like the normal one (see [Air War](Air_War.md)).
- A routine at $DAB8 (bank $01E) that would give an object a velocity of speed 8 has no reference, and its twin at $DA70 is reached only for speed 8, which was not seen. Read from the code; none of it ran in the recordings.
- **Objects with their own collision map.** The point test of the map collision ($ED3F, bank $01F) can look a point up in a table that belongs to an object, as moving ground or platforms would need ($ED52-$EE3C). No object of the ten games is marked for it. Read from the code.
- **[Motor Rally](Motor_Rally.md)**: code for curves and hills is run on every frame, but the bytes that would switch them on are never written.
- **[Air War](Air_War.md) and [Aero Engine](Aero_Engine.md)**: the wave scripts have commands that neither game uses, among them one that destroys every enemy on the screen, and Aero Engine's script has two stray bytes that put it out of step.

*Categories: VG Pocket 50-in-1, Technical*
