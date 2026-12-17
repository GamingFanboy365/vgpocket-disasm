<!-- Generated from wiki/Smart_Monkey.wiki by tools/wiki2md.py; do not edit. -->

# Smart Monkey

| Smart Monkey |  |
|---|---|
| **Category** | Wits (slot 29 of 31) |
| **Genre** | Single-screen action game |
| **Program** | `g18_smart_monkey`, ROM $1C0000-$1DFFFF (128 KB) |

**Smart Monkey** is a single-screen action game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The game takes place between two large tree trunks, with a branch along the top of the screen, a short branch on the left trunk and a long branch at the bottom with two yellow fruits on it. A ladder of small rungs runs down the right trunk.

- **The player** is apparently a dark monkey in a hat that hangs from a rope on the right side, next to the ladder. Two small pink monkeys sit on a branch at the top right, by a hole in the trunk, and hold the rope. The monkey was seen at different heights on the rope.
- **Foxes** in purple clothes walk along the top branch, which starts at a hole in the left trunk. They float down into the open space hanging under striped balloons. One fox was seen on the ladder next to the monkey.
- Small objects fly across the open space, apparently shots or things thrown by the monkey. A small green ball was also seen.

As the score went up, the number next to the fox icon in the status bar went down (36, 34, 33), apparently the foxes left to deal with. The monkey count went from 3 to 1 in one recording, and the game then started again with 3.

## Screens

- **Play:** the trees with the monkey, foxes and balloons. Every recording started on the playfield; the game has a title screen that is never shown (see [below](#unused-content)).
- **Pause:** **PAUSE** in red letters in the middle of the screen. One recording was paused for almost its whole length.
- **Game over:** when the last monkey is lost, **GAME OVER** appears in red letters in the middle of the screen and the fox count in the status bar is blank.
- **Victory:** after the last level, **VICTORY** in large orange letters in the middle of the empty playfield.

## Status bar

A dark bar across the bottom of the screen:

- An orange round icon and **X3**, apparently the lives.
- **PL 1**, apparently the current player.
- A six-digit score (**000000**).
- A fox's head and a two-digit number, starting at **36**.

## Later levels

The game has ten levels. The level number ($062A, counted from 0) picks one of ten level routines through a jump table at $C1D0; when no foxes are left the number goes up by one, and when it reaches 10 the game shows the victory screen ($C1A4) instead. The level is not shown on screen.

Random play stayed on level 1. The pictures below were made by making the game start at a later level: the `LDA #$00` at $C178 (file offset $1DC179) was changed to 1-9 for levels 2-10, and to 10 for the victory screen.

All levels use the same trees. They differ in what moves about:

- In levels 2, 5, 8 and 10 a grey rock sits on the top branch, and white and orange objects fly across the open space.
- In levels 4, 6, 7 and 9 red apples fall through the open space, and a fox in light blue walks on the top branch.
- In level 6 no foxes with balloons were seen.

The fox count at the start of the level was 40 in levels 2 and 3, 44 in level 4, 48 in levels 5 and 7, 32 in level 6, 52 in level 8, 56 in level 9 and 64 in level 10.

In the victory picture the status bar shows **PL 0** and no fox count, because the game was started straight at the end and the code that sets the player number ($C1C3) did not run.

| ![Level 3: foxes under balloons](../../wiki/images/Smart_Monkey_level_3.png) | ![Level 4: falling apples and a fox in light blue](../../wiki/images/Smart_Monkey_level_4.png) | ![Level 6](../../wiki/images/Smart_Monkey_level_6.png) |
|---|---|---|
| Level 3: foxes under balloons | Level 4: falling apples and a fox in light blue | Level 6 |

| ![Level 10: the rock on the top branch](../../wiki/images/Smart_Monkey_level_10.png) | ![Game over](../../wiki/images/Smart_Monkey_game_over.png) | ![Victory screen](../../wiki/images/Smart_Monkey_victory.png) |
|---|---|---|
| Level 10: the rock on the top branch | Game over | Victory screen |

## Unused content

### Title screen and two-player mode

![The unused title screen, shown by calling the routine at $C2C9 from the game's main loop](../../wiki/images/Smart_Monkey_unused_title.png)\
*The unused title screen, shown by calling the routine at $C2C9 from the game's main loop*

Stage 1 of the stage table is a title screen: the two monkeys from the game, one light brown and one dark green with a long tail, standing on a fallen log in a meadow under a tree, with hills behind and **1PLAYER** and **2PLAYERS** in red letters below.

The routine that shows it starts at $C2C9, right after an RTS. It loads stage 1, then waits in a loop: Up and Down move a cursor between the two lines (its Y position in $0703 is set to $B0 or $C0) and A leaves the loop. Nothing in the game's 128 KB refers to $C2C9, so this screen is never shown and the game always starts straight on the playfield.

The choice is still read by the game. The main loop at $C139 compares $0703 with $C0 (the 2PLAYERS line), and if it matches it sets $0629, apparently the second player's lives, to 3 before play starts. The routine at $C23D plays a turn with $0629 when it is not zero. Because only the title routine sets $0703 to $C0, the two-player mode can't be reached in the game as shipped, although **PL 1** is still shown in the status bar.

To see the title, change the `JSR $E9E7` (SetSprites8x16) at file offset $1DC145 (bytes `20 E7 E9`) to `JSR $C2C9` (`20 C9 C2`). The title then appears whenever a game begins; pressing A starts play, which looked normal in testing.

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*
Most of these belong to the unused title screen described above.

- **Large picture**: about 100 tiles of picture graphics at $1D3000 (99 tiles), with more at $1D1540 and $1D3CE0. They look like parts of a large drawing, apparently a title or ending picture.
- **Player-count text**: tiles at $1D6000 (131 tiles) include another picture and lettering that apparently reads **1 PLAYER** and **2 PLAYERS**. Together with **PL 1** in the status bar, this suggests a two-player mode chosen on a title screen that random play skipped.
- **More sprites**: runs at $1C54C0 and $1C5C80 (162 tiles) hold further character poses and large and small digits.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Smart_Monkey_stage_0.png) | ![Stage 1](../../wiki/images/Smart_Monkey_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g18_smart_monkey`, ROM $1C0000-$1DFFFF. Built on the [JungleTac kernel](JungleTac_kernel.md).

In `CheckThrowHitByShot`, the branch for the first shot ($D5B5) stores $50 in a display timer ($0610,X) and the throw's X position in $0614,X. The branch for the second shot ($D615) loads $50 but then loads the X position at once and stores it in both, so the timer gets the X position. This code was not seen running.

In `CheckShotsHitRisingObject` ($D342) a misplaced branch skips the test for the second shot: the branch at $D37C is always taken, because the carry is always set there, so only the first shot can hit the rising object.

When a fox's throw bounces off the monkey, the code ($A293) changes the picture of the first fox slot instead of the fox that threw. In recorded play this only restarted that fox's balloon animation or was undone before drawing, but a first fox still walking along the top branch is then drawn with its balloon, throw and hit pictures until it starts to descend. This was seen in the emulator with that fox set walking on the branch from a saved state.

*Categories: VG Pocket 50-in-1, Wits games*
