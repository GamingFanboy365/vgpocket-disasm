<!-- Generated from wiki/Lawn_Gems.wiki by tools/wiki2md.py; do not edit. -->

# Lawn Gems

| Lawn Gems |  |
|---|---|
| **Category** | Action (slot 2 of 5) |
| **Genre** | Lawn-mowing maze game |
| **Program** | `g47_lawn_gems`, ROM $3D0000-$3DFFFF (64 KB) |

**Lawn Gems** is a lawn-mowing maze game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Action category of the [boot menu](Boot_menu.md).

## Gameplay

The level is a single screen seen from above: a lawn of long dark-green grass inside a border of white cobbles, divided into a maze by orange brick walls. Scattered over it are blue gems, grey boulders and a small orange box. A column of light grey stone slabs stands near the right edge.

The player drives a small red lawn mower with four white wheels. Where it has been, the grass turns light green, so the mowed paths stay visible. Seen in testing:

- Driving over a gem collects it: the gem counter in the status bar goes down and a second counter goes up (for example from **19** and **00** to **16** and **03**). The score rises in steps of 10.
- A blue car, also seen from above, drives up and down the right-hand side of the lawn, apparently an enemy.
- A clock counts down from about **1:48**.
- **GAME OVER** appeared several times with time still left on the clock, and a new game then started at level 1. What ended the game could not be told from the recordings.

## Screens

- **Title:** a picture with no text: a man riding an orange lawn mower along a stony path in front of a wooden fence, with uncut grass behind him, under a blue sky. A starts the game; Start, B and Select do nothing on this screen.
- **Level start:** the empty maze of brick walls on the lawn, before the gems and boulders appear.
- **Play:** the lawn with the mower, gems, boulders and the blue car.
- **Game over:** **GAME OVER** in large red letters over the upper part of the lawn; the gem icon in the status bar disappears.
- **Pause:** **PAUSE** in red letters over the lawn.

## Status bar

A panel of green wooden boards along the bottom, with signs on posts:

- **SCORE** and the score in six digits.
- A wooden sign reading **LEVEL** in green letters, with the level number (**1**) on an arrow-shaped board.
- The remaining time as minutes and seconds (e.g. **1:09**).
- A sign with a small face and a number (**1** or **2** in testing), with a red bar above it that was sometimes full and sometimes empty; their meaning is not clear from the recordings.
- A gem icon with two two-digit numbers: the upper one counts down and the lower one counts up as gems are collected, apparently the gems left and the gems taken.

## Later levels

The game has five levels. The level number is kept in $05E5, which starts at $FF and goes up by one at the start of each level (`StateMajor4`, $C8F9); its jump table has entries for levels 1-5 and a sixth entry, `RestartAfterLastLevel` ($CA96), that sets the state back to 0, so after level 5 the game goes back to its start.

Random play never finished level 1. The pictures below were made by making the game start at a later level: the `LDA #$FF` at $AC88 (file offset $3DAC89) was changed to 0-3 for levels 2-5. The **LEVEL** sign in the status bar shows the right number in each. Changed to 4, the game went straight past level 5 and showed only the title picture (the man on the mower in front of the fence), which agrees with the code.

The later levels use the same lawn and border with new mazes:

- Level 2: orange brick walls, gems and boulders, with the blue car on the right.
- Level 3: brick walls, a column of grey stone slabs on the left, and several small orange boxes. A small black creature with legs moves about the lawn.
- Level 4: mostly grey stone-slab walls with one brick column, many orange boxes and gems, the black creature and a round yellow object at the upper left.
- Level 5: a T of brick walls between two columns of stone slabs, with orange boxes and the black creature.

**GAME OVER** was seen in levels 2 and 4.

| ![Level 2](../../wiki/images/Lawn_Gems_level_2.png) | ![Level 3](../../wiki/images/Lawn_Gems_level_3.png) | ![Level 4](../../wiki/images/Lawn_Gems_level_4.png) |
|---|---|---|
| Level 2 | Level 3 | Level 4 |

| ![Level 5](../../wiki/images/Lawn_Gems_level_5.png) |  |  |
|---|---|---|
| Level 5 |  |  |

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*
Random play never finished level 1, so these are candidates for later levels or events, not proven unused.

- **EXIT sign.** A small sign reading **EXIT** (tiles at $3D5640), apparently shown when a level can be left, for example after all gems are collected. It did not appear in the pictures of levels 2-5 either.
- **Other scenery.** A block of grey map tiles with rounded rock-like and plant-like shapes (tiles from $3D4780 to about $3D5400), not used in level 1's lawn, apparently scenery for later levels.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Lawn_Gems_stage_0.png) | ![Stage 1](../../wiki/images/Lawn_Gems_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g47_lawn_gems`, ROM $3D0000-$3DFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- A free-scroll routine at $C11D, which would scroll the map with the d-pad, and two hit-test loops of the kernel's collision library ($C841 and $C8A5) are never called.
- **A second PAUSE object.** The game-over object (type 9, bank $1EE) has a second action record ($CBEB) that shows the **PAUSE** lettering (sprite frame $54) at a fixed place in the middle of the screen. The object is always created with its first action, the **GAME OVER** lettering (frame $53), and nothing switches it to the second. The pause the game has is a separate object (type 8) with the same frame. Read from the code; the frames were drawn from the ROM data.
- The title animation's table ($D09E, bank $1EE) is read from its third entry on: the step counter starts at 1 and is stepped before the first read, so the first two entries are never used. Seen in the emulator.

*Categories: VG Pocket 50-in-1, Action games*
