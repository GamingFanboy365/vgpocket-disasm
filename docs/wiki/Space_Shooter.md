<!-- Generated from wiki/Space_Shooter.wiki by tools/wiki2md.py; do not edit. -->

# Space Shooter

| Space Shooter |  |
|---|---|
| **Category** | Shooting (slot 5 of 6) |
| **Genre** | Shape-building shooter |
| **Program** | `g27_space_shooter`, ROM $290000-$29FFFF (64 KB) |

**Space Shooter** is a shooting game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Shooting category of the [boot menu](Boot_menu.md). The player's ship fires at large pipe-like shapes rather than at enemy craft.

## Gameplay

The playing field is a narrow black column between two metal pillars, with patterned panels filling the screen on either side. The player's green ship sits at the bottom of the column, below a dashed white line.

Large shapes built from straight and L-shaped pipe segments appear in the column above the ship: frames, brackets and nested corners, with gaps between the pieces. Below each group of shapes hangs a small white bracket of four corners. The ship fires small square blocks in the colour of the shapes; single blocks are seen between the ship and the shapes. The shapes change from frame to frame, apparently moving down the column and being added to by the blocks the player fires. The dashed line above the ship apparently marks the point the shapes must not reach.

There are three colour schemes, one for each area: area 1 has orange side panels with blue shapes, area 2 pink panels with green shapes, and area 3 green panels with brown shapes. A small square emblem appears at different heights in the right-hand panel.

When the last ship is lost, the game returns to the area selection screen. The score stayed at 00000 in all runs.

## Screens

- **Title / area select:** a ring of pink, blue and orange cubes around a green oval, and **AREA** with the choices **1**, **2** and **3**, the chosen one marked by a blue arrow. Right moves the arrow to the next number (**1** to **2** to **3**) and A starts the chosen area; Start does nothing on this screen.
- **Play:** the column with the shapes and the ship.
- **Pause:** **PAUSE** in blue and green letters in a green frame in the middle of the column.

| ![Area select with area 2 chosen](../../wiki/images/Space_Shooter_area2.png) | ![Area 1](../../wiki/images/Space_Shooter_area1_play.png) | ![Area 2](../../wiki/images/Space_Shooter_area2_play.png) |
|---|---|---|
| Area select with area 2 chosen | Area 1 | Area 2 |

| ![Area 3](../../wiki/images/Space_Shooter_area3_play.png) |  |  |
|---|---|---|
| Area 3 |  |  |

## Status bar

There is no separate bar; the left-hand panel shows:

- At the top, the score in five digits in a blue box (**00000**).
- At the bottom, one small green ship for each reserve ship (two at the start).

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*
Random play never finished an area, so these are candidates, not proven unused:

- **VICTORY.** The word **VICTORY** in large letters inside a bordered box (tiles at $2948E0-$294A5F), apparently shown when an area or the whole game is finished.
- **START.** **START** in large italic letters (tiles at $294320-$2944DF). The area selection screen shows no **START** text. The code confirms that it is unused: sprite frame 19 of the frame table ($8243, bank $14D) draws it, and no call of the game's sprite routine draws frame 19. Frame 2 ($809B), the score box with five 0 digits, is never drawn either; the game draws the score digit by digit. Read from the code; not checked in the emulator.
- **Score digits.** The digits 1 to 8 in the score font (tiles at $2941A0); only 0 was needed, since no points were scored.
- **Second copy of the title tiles.** The tiles at $2924C0-$293FFF (218 tiles) are a byte-for-byte copy of the title-screen tiles at $2904C0-$291FFF and were never displayed. The 38 tiles just before them ($292000-$2924BF) differ from the first set and were displayed, so the title apparently uses both blocks but always reads the shared part from the first copy.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Space_Shooter_stage_0.png) | ![Stage 1](../../wiki/images/Space_Shooter_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g27_space_shooter`, ROM $290000-$29FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- The kernel's trig-like tables (bank $14E, $D048-$D58A) are linked into the game, but nothing calls the code that uses them.

*Categories: VG Pocket 50-in-1, Shooting games*
