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

When the last ship is lost, the game returns to the area selection screen.

An area ends when all its shapes are gone; the three areas hold 284, 401 and 444 shapes. Each area starts with a score of zero. After area 3 **VICTORY** appears. Play with scripted input finished all three areas of the unmodified game.

![VICTORY after area 3](../../wiki/images/Space_Shooter_victory.png)\
*VICTORY after area 3*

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

![Two sprite frames the game never draws: START and the score as five zeros in one piece](../../wiki/images/Space_Shooter_unused_start.png)\
*Two sprite frames the game never draws: START and the score as five zeros in one piece*

8,000 bytes of the game's tiles were never displayed in the recordings, which never finished an area. The game's tables and code show which of them it uses.

Used, but not reached in testing:

- **VICTORY.** The word **VICTORY** in large letters inside a bordered box (sprite frame $18; 12 tiles at $2948E0-$294A5F). The game draws it in the middle of the screen when the area counter reaches 3, that is after the third area; A then returns to the area selection. It has been seen since, in the unmodified game.
- **Score digits.** The digits 2 to 8 of the score (7 tiles at $2941C0-$29429F). The score is drawn digit by digit, and only 0 and 1 came up in testing. The 9 has no tile of its own: it is the 6 turned upside down.

Unused:

- **START.** **START** in large green italic letters (sprite frame 19; 13 tiles at $294340-$2944FF). No call of the game's sprite routine draws frame 19, and the area selection screen shows no such text. Frame 2, the score as five 0 digits in one piece, is never drawn either: the game draws the score digit by digit. Its only tile is the 0 digit, which was displayed.
- **Second copy of the title tiles.** The tiles at $2924C0-$293FFF (218 tiles, 6,976 bytes) are a byte-for-byte copy of the title tiles at $2904C0-$291FFF. They lie in the tile set of the play screen, behind the 38 tiles that the play screen uses ($292000-$2924BF). The screens of the play stage and the block tables of the three areas use no tile number that high, so the copy is never displayed; the title uses the first copy.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Space_Shooter_stage_0.png) | ![Stage 1](../../wiki/images/Space_Shooter_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g27_space_shooter`, ROM $290000-$29FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

![The unused START (sprite frame 19) drawn in place of the area-select cursor in a patched copy of the ROM.](../../wiki/images/Space_Shooter_unused_start_in_place.png)\
*The unused **START** (sprite frame 19) drawn in place of the area-select cursor in a patched copy of the ROM.*

- The kernel's trig-like tables (bank $14E, $D048-$D58A) are linked into the game, but nothing calls the code that uses them.
- Sprite frames 2 and 19 (the score in one piece and **START**, see [Graphics not seen in testing](#graphics-not-seen-in-testing)) are drawn by no code. Both frames draw correctly when the area-select cursor is given their numbers in a patched copy of the ROM ($29C181 = $02 or $13).

*Categories: VG Pocket 50-in-1, Shooting games*
