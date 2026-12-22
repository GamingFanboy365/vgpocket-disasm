<!-- Generated from wiki/Sea_Destroyer.wiki by tools/wiki2md.py; do not edit. -->

# Sea Destroyer

| Sea Destroyer |  |
|---|---|
| **Category** | Wits (slot 27 of 31) |
| **Genre** | Ship-against-submarine game |
| **Program** | `g44_sea_destroyer`, ROM $3A0000-$3AFFFF (64 KB) |

**Sea Destroyer** is a ship-against-submarine game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The screen shows a cross-section of the sea. A grey-blue warship sails on the surface at the top, under a pink sky. Below it the water darkens from light blue to violet, down to a rocky blue sea bed with a tall green water plant, a smaller plant and a rock.

The player moves the warship left and right along the surface. Seen in testing:

- The ship drops dark barrel-shaped objects that sink into the water, apparently depth charges.
- Grey and green submarines cross the screen at different depths.
- A round green craft with an antenna and a small grey craft also move about under water, the grey one sometimes near the sea bed.
- Small black spiked balls rise through the water, apparently mines or shots aimed at the ship.
- A red ring appears where something is hit, apparently an explosion.
- The score goes up in steps of 200. The lives counter falls from **03** to **00**, then **GAME OVER** appears and a new game starts.
- Enemies come more often as the score rises, but not steadily: from 10,000 points on twice as often as at the start, between 20,000 and 29,900 as slowly as at the start again, then faster, and fastest from 60,000 on. This is apparently a programming slip.

The same game appears as *Sea War* on the *25 Games* plug-and-play unit. That description has the player control a battleship at the top of the screen while enemies at various depths move from one side of the screen to the other and fire up at it; a button fires down at them, a hit from the enemy costs a life, and the game ends when all lives are lost.[^pp25]

## Screens

- **Start:** the game opens directly on the sea view. No title screen was seen.
- **Play:** the warship on the surface, with the submarines and other craft below.
- **Game over:** **GAME OVER** in red letters in the middle of the water.
- **Pause:** **PAUSE** in yellow letters in the upper part of the water.

## Status bar

A line of white text across the pink sky at the top of the screen:

- **SCORE:** and the score in six digits (e.g. **SCORE:000400**).
- **LIFE:** and the number of lives in two digits (**LIFE:03** at the start).

## Graphics not seen in testing

The only run of never-displayed tiles listed for this ROM window ($3ABB20, 71 tiles) shows no recognisable pictures when viewed as tiles; it is apparently data rather than graphics.

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Sea_Destroyer_stage_0.png) |
|---|
| Stage 0 |

## Technical

![The object type that is never created: a small slanted dark-blue shell, here placed in open water (upper left) in a patched copy of the ROM.](../../wiki/images/Sea_Destroyer_unused_object_22.png)\
*The object type that is never created: a small slanted dark-blue shell, here placed in open water (upper left) in a patched copy of the ROM.*

Program `g44_sea_destroyer`, ROM $3A0000-$3AFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- **A song that is never played, and its square-1 part.** For sounds $28-$2C, the header of the first square-wave channel points at $975C, which holds the end byte `$FF`. The stream that follows it ($975D-$9849, which loops back to $975D with `FE FF 5D 97`) is therefore never played; it is the same square-1 part as the one in the [shared engine](Shared_engine.md)'s sound bank. [Quick Shot](Quick_Shot.md) and [Sub Hunter](Sub_Hunter.md) have songs laid out the same way: a lone `$FF` between the song header and its first stream, with the first channel's pointer aimed at it. The game's song is never heard: its only request (`LDA #$04` at $C5AD) is in a start-up state the game skips (major state 3; `StateMajor2` sets state $40), and when that state is forced in a copy of the ROM ($3AC508 = $30) the song plays on two channels, because the first channel's pointer is aimed at an end byte one byte before its stream. With the pointer also moved to $975D ($3AB754 = `5D 97`) the square-1 part plays too and loops with the others every 1,600 frames.
- **Sounds that are never requested.** The game's code requests only sounds $0C and $0E in play (requests $16 and $18). Effects $06-$0B, $0D, $0F and $10 and songs $28-$2B are in the pointer table, but no code requests them. Checked in the emulator: in 12,000 frames of play the driver was given only $0C and $0E, plus $28 once at start-up, because the RAM clear leaves the request byte at 0; the game's stop request ends that on the next frame.
- **The enemy rate.** `SetSpawnInterval` ($AD08, bank $1D4) tests the ten-thousands digit of the score for being equal to 2 and to 4 where it should test for having reached them, so the digits 1, 3 and 5 get the interval of 4 ($30 frames) and 2 gets $48, close to the $50 of the start.
- A free-scroll routine at $C48F, which would scroll the map with the d-pad, and three hit-test loops of the kernel's collision library ($D82D, $D8C3 and $D8F5) are never called.
- **7 KB of unidentified bytes.** Bank $1D2 is the game's screen bank. Its first 1 KB is the stage 0 screen; the other seven 1 KB slots, where screens 1-7 would be, hold 7,168 bytes ($3A4400-$3A5FFF) that no recording fetched or read and nothing refers to. Other games leave such slots blank; these look random (about 7.97 bits of information per byte), hold no text and appear nowhere else in the ROM. They are most likely a piece of a file left in the computer's memory, like the movie and MP3 pieces in [Fire Fight](Fire_Fight.md) and [Egg Catcher](Egg_Catcher.md) (see [Leftover development files](Leftover_development_files.md)): they are stored as the same two interleaved streams. But they are not RealMedia, MP3 or JPEG data, no common compressed-file format starts inside them, and what file they came from is not known. Another 704 such bytes sit in the unused tiles of a sprite bank ($3A1D40-$3A1FFF).
- **An object type that is never created.** Entry 22 of the object type table ($A001, bank $1D4) leads to a complete record (one frame, number 8) whose handler is a lone `RTS` ($A3DF). No spawn in the game uses type $16, and the kernel's map-object spawner, which could, never runs because the game loads no map. A copy of the game-over spawn routine for type $17 instead of $18 ($A9C2) and a set-up routine at $ADF6 are never called either. The object is a motionless shell-shaped sprite with an empty handler; it was seen only by patching the pause sign's spawn to create it ($AD43), which put it at the ship's position, where it stayed until all objects were cleared.

*Categories: VG Pocket 50-in-1, Wits games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
