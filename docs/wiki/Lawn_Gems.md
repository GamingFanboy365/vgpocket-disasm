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
- **GAME OVER** appeared several times with time still left on the clock, and a new game then started at level 1.
- Boulders can be pushed. An enemy hit by one bursts, and flames run out to the four cells around it and mow them. Brick walls next to the burst are blown away too; stone walls are not.
- When the last gem has been taken a small **EXIT** sign appears on a mowed cell; driving onto it ends the level.
- The round yellow object of level 4 sets the hits taken back to 0.

### Losing a gem

![Level 1 before and after an enemy bursts beside a gem. The gem at the right edge is gone, but the counter still says 15.](../../wiki/images/Lawn_Gems_gem_blown_up.png)\
*Level 1 before and after an enemy bursts beside a gem. The gem at the right edge is gone, but the counter still says 15.*

A gem next to a bursting enemy is destroyed but still counted as missing. The **EXIT** sign only comes when the counter reaches 0, so the level can then no longer be finished.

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

Random play never finished level 1; play with scripted input finished levels 1 and 2 in the unmodified game. The pictures below were made by making the game start at a later level: the `LDA #$FF` at $AC88 (file offset $3DAC89) was changed to 0-3 for levels 2-5. The **LEVEL** sign in the status bar shows the right number in each. Changed to 4, the game went straight past level 5 and showed only the title picture (the man on the mower in front of the fence), which agrees with the code.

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

![Lawn items no level places: a red glove, two round plates and two bombs](../../wiki/images/Lawn_Gems_unused_items.png)\
*Lawn items no level places: a red glove, two round plates and two bombs*

![Sprite frames no object shows: bombs, a chest, piles of gold, skulls, a box, a small gem, the blue car seen from the side and the spider facing two more ways](../../wiki/images/Lawn_Gems_unused_sprites.png)\
*Sprite frames no object shows: bombs, a chest, piles of gold, skulls, a box, a small gem, the blue car seen from the side and the spider facing two more ways*

About 4.5 KB of the game's tiles were never displayed in testing. The object tables and the level code show which of them the game uses.

Used, but not reached in testing:

- **Bursts and flames.** Twenty frames of yellow and orange flames (sprite frames 36-39 and 42-57; tiles at $3D4780-$3D51DF). When the blue car or the spider is hit by a pushed boulder, both burst (frames 46, 47, 52 and 53), and a flame runs out to the four neighbouring cells and mows them (object type 6, one set of four frames for each direction). Random play never hit an enemy with a boulder; the flames were seen in later runs with scripted input. The article once took these tiles for grey scenery.
- **EXIT sign.** A small sign reading **EXIT** on two posts (frames 71 to 73; tiles at $3D5640-$3D56DF and $3D5780-$3D57FF). The game puts it on a mowed cell when the last gem has been taken (the routine at $BE29, object type 7). No recording collected every gem; the sign was seen in the later runs.

Unused:

- **Five lawn items.** Blocks of 2 by 2 background tiles in the picture the game copies its lawn cells from (second screen of stage 1; tiles in $3D34E0-$3D3D9F): a red glove, two round plates with an orange and a red centre, and two black bombs. The level code copies its cells (stone, brick, box, boulder, gems and mowed grass) from eleven fixed places in that picture, and none of them is one of these five blocks.
- **Item sprites.** Two bombs with a fuse, a chest, two piles of gold coins, two skulls, a small box and a small gem (frames 58 to 62, 64, 66, 23 and 5; tiles at $3D51E0-$3D545F, $3D4600-$3D467F and $3D4240-$3D42BF). No object's frame list has them. One skull (frame 65) is used: it is in the mower's second frame list.
- **More views of the enemies.** The blue car seen from the side (frames 16 and 22; tiles at $3D4500-$3D457F), and the spider facing down and facing left (frames 6 to 8 and 18 to 20; tiles at $3D42C0-$3D43FF). The car's frame lists hold only frames 4 and 10, in which it points up and down, and the spider's only frames 0 to 2 and 12 to 14.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Lawn_Gems_stage_0.png) | ![Stage 1](../../wiki/images/Lawn_Gems_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

![The unused second PAUSE object, shown after the clock ran out in a patched copy of the ROM. The game stays on this screen.](../../wiki/images/Lawn_Gems_unused_pause.png)\
*The unused second **PAUSE** object, shown after the clock ran out in a patched copy of the ROM. The game stays on this screen.*

Program `g47_lawn_gems`, ROM $3D0000-$3DFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- A free-scroll routine at $C11D, which would scroll the map with the d-pad, and three hit-test loops of the kernel's collision library ($C7AB, $C841 and $C8A5) are never called.
- **A second PAUSE object.** The game-over object (type 9, bank $1EE) has a second action record ($CBEB) that shows the **PAUSE** lettering (sprite frame $54) at a fixed place in the middle of the screen. The object is always created with its first action, the **GAME OVER** lettering (frame $53), and nothing switches it to the second. The pause the game has is a separate object (type 8) with the same frame, which rises to Y $48. Forced in a copy of the ROM (the action byte at $3DB920 set to 1), the second PAUSE object appears when the clock runs out, lower on the screen than the real pause lettering (X $80, Y $70), and hangs the game, because nothing ends it.
- The title animation's table ($D09E, bank $1EE) is read from its third entry on: the step counter starts at 1 and is stepped before the first read, so the first two entries are never used. Seen in the emulator.
- The routines that mow the cells around a burst ($D283-$D3FB, bank $1EE) test only for stone walls (cell type 3) and do not take a gem off the counter $05D4.

*Categories: VG Pocket 50-in-1, Action games*
