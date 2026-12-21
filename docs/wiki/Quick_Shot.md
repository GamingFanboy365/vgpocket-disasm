<!-- Generated from wiki/Quick_Shot.wiki by tools/wiki2md.py; do not edit. -->

# Quick Shot

| Quick Shot |  |
|---|---|
| **Category** | Shooting (slot 3 of 6) |
| **Genre** | Fixed shooter |
| **Program** | `g12_quick_shot`, ROM $100000-$11FFFF (128 KB) |

**Quick Shot** is a fixed shooter on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Shooting category of the [boot menu](Boot_menu.md).

## Gameplay

A formation of 32 small winged creatures, eight across and four rows deep, hovers in a light blue sky: a row of green ones at the top, a row of red ones, and two rows of pink-and-blue ones. The player controls a small dark round shooter that moves along a strip of grass at the bottom of the screen, in front of a row of tree stumps with mushroom-cap roofs and a red flag on a pole. The formation shifts position between frames, and creatures disappear from it as they are shot; a small white star-shaped burst marks a hit.

Before play a table shows the points for each kind of creature:

- purple: **+100 POINTS**
- red: **+150 POINTS**
- green: **+200 POINTS**
- yellow: **+500 POINTS**

No yellow creature was seen during play. The player starts with three lives.

## Screens

- **Title:** a cartoon red aeroplane with a smiling face and a bird of prey inside a ring, against a night sky with clouds and stars, and a menu of **START**, **SCORE** and **EXIT** in a row. Left and Right move the choice, which blinks white. A confirms it; Start does nothing on this screen (pressed on **EXIT**, the word keeps blinking and the title stays).
  - **START** begins play at once.
  - **SCORE** shows the top-score table.
  - **EXIT** blacks out the screen and returns to the game list of the console's [boot menu](Boot_menu.md).
- **Points table:** the four creatures and their point values in yellow on blue: purple **+100 POINTS**, red **+150**, green **+200** and yellow **+500**. It alternates with the title screen when no button is pressed.
- **Top score:** **TOP SCORE** in pink letters on a green-and-blue bar, with the bird of prey perched on its right end, on a black background. Below it eight places, **1ST** to **8TH**, each with a six-digit score and a level, in yellow letters with a brown shadow: **050000 LEVEL 8**, **040000 LEVEL 7**, **030000 LEVEL 6**, **025000 LEVEL 5**, **020000 LEVEL 4**, **015000 LEVEL 3**, **010000 LEVEL 2** and **005000 LEVEL 1**, then **YOUR SCORE= 000000** in orange. While the screen is being drawn, the lower rows briefly show **0** in place of the scores. With no further input the title returns after about three seconds, with **SCORE** still chosen.
- **Play:** the formation and the shooter.
- **Pause:** **pause** in lower-case white letters below the formation.
- **Game over:** **GAME OVER** in large multicoloured letters on a dark blue screen, after which the title screen returns.

| ![Points table](../../wiki/images/Quick_Shot_points.png) | ![Top score table](../../wiki/images/Quick_Shot_topscore.png) |
|---|---|
| Points table | Top score table |

## Status bar

A line of white text at the top of the play area:

- The score in six digits (e.g. **000450**).
- **LEVEL=1**.
- A small shooter icon and the lives left (e.g. **×03**).

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*
Random play never cleared a level, so these are candidates, not proven unused:

- Several further copies of the game's tile set, each with the status-bar font, the **START** / **SCORE** / **EXIT** letters and a different set of small icons: round fruit-like objects, bowls, shield shapes, a clock-like face, a triangle and a square (tiles at $10B1A0, $10F0C0 and $112C20). They apparently provide other creatures or items for later levels.
- The word **VICTORY** in large serif letters (around $114D20), apparently shown when a level is cleared.

## Notes

- The pause message is in lower case (**pause**) and in a serif font that is not used anywhere else on screen.
- In one recorded frame shortly after a new game started, the score showed as **00** and **0** with the digits between them missing.

## Stages

The game's stage table has 6 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Quick_Shot_stage_0.png) | ![Stage 1](../../wiki/images/Quick_Shot_stage_1.png) | ![Stage 2](../../wiki/images/Quick_Shot_stage_2.png) |
|---|---|---|
| Stage 0 | Stage 1 | Stage 2 |

| ![Stage 3](../../wiki/images/Quick_Shot_stage_3.png) | ![Stage 4](../../wiki/images/Quick_Shot_stage_4.png) | ![Stage 5](../../wiki/images/Quick_Shot_stage_5.png) |
|---|---|---|
| Stage 3 | Stage 4 | Stage 5 |

## Technical

Program `g12_quick_shot`, ROM $100000-$11FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- **Level count.** The level number ($057E) runs from 1 to 9; when it reaches 10 the game shows its final screen ($B9FF). Each level has its own formation table, formation speed, backdrop colour and stage number.
- **An object that never appears.** The routine at $B4C4 spawns an object of type 9 near the top of the screen (Y $20) at timed intervals, but nothing calls it, so type 9 never appears. Its handler ($A20A) would remove it together with a player shot that hits it, with sound $11.
- **Unused sound data.** The song header at $9126 is in no pointer-table entry, so $9130-$9220 is never read; it lists two streams, and a third one follows that its count leaves out. In sounds 40-44 the first square-wave channel points at a lone end byte `$FF` placed between the song header and the stream, so each song's square-1 part ($922B, $9470, $971A, $9966) is never played. [Sea Destroyer](Sea_Destroyer.md) and [Sub Hunter](Sub_Hunter.md) have songs laid out the same way. Read from the code; not checked in the emulator.
- **Frame headers never loaded.** The waving flag (object type 4) steps through sprite frames 2, 3 and 4, but the game reloads a frame's header (CHR bank, palettes, hit box) only for objects whose sprite attribute has bit 3 clear, and every object except the title cursor has it set. The flag keeps frame 2's header, and the headers of frames 3 and 4 ($8087 and $80AB, bank $080) are never read. They hold the same CHR bank, palette and hit box as frame 2's, so the flag looks the same either way. Read from the code; not checked in the emulator.
- **Free scrolling.** Like many games on the unit, Quick Shot carries the kernel's free-scroll routine ($C355), which moves the map with the d-pad, and never calls it. The map-object spawner `SpawnMapObjects` ($D43C) only works while that mode is on, so it never runs either.

*Categories: VG Pocket 50-in-1, Shooting games*
