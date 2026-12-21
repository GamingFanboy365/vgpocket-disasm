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

Program `g44_sea_destroyer`, ROM $3A0000-$3AFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- **A music stream that is never played.** For sounds $28-$2C, the header of the first square-wave channel points at $975C, which holds the end byte `$FF`. The stream that follows it ($975D-$9849, which loops back to $975D with `FE FF 5D 97`) is therefore never played. [Quick Shot](Quick_Shot.md) and [Sub Hunter](Sub_Hunter.md) have songs laid out the same way: a lone `$FF` between the song header and its first stream, with the first channel's pointer aimed at it.
- **Sounds that are never requested.** Sounds $06-$10 and $28-$2B are in the pointer table, but no code requests them.
- A free-scroll routine at $C48F, which would scroll the map with the d-pad, and three hit-test loops of the kernel's collision library ($D82D, $D8C3 and $D8F5) are never called.
- **7 KB of unidentified bytes.** Bank $1D2 is the game's screen bank. Its first 1 KB is the stage 0 screen; the other seven 1 KB slots, where screens 1-7 would be, hold 7,168 bytes ($3A4400-$3A5FFF) that no recording fetched or read and nothing refers to. Other games leave such slots blank; these look random (about 7.97 bits of information per byte), hold no text and appear nowhere else in the ROM. They are most likely a piece of a file left in the computer's memory, like the movie and MP3 pieces in [Fire Fight](Fire_Fight.md) and [Egg Catcher](Egg_Catcher.md) (see [Leftover development files](Leftover_development_files.md)): they are stored as the same two interleaved streams. But they are not RealMedia, MP3 or JPEG data, no common compressed-file format starts inside them, and what file they came from is not known. Another 704 such bytes sit in the unused tiles of a sprite bank ($3A1D40-$3A1FFF).
- **An object type that is never created.** Entry 22 of the object type table ($A001, bank $1D4) leads to a complete record (one frame, number 8) whose handler is a lone `RTS` ($A3DF). No spawn in the game uses type $16, and the kernel's map-object spawner, which could, never runs because the game loads no map. A copy of the game-over spawn routine for type $17 instead of $18 ($A9C2) and a set-up routine at $ADF6 are never called either. Read from the code.

*Categories: VG Pocket 50-in-1, Wits games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
