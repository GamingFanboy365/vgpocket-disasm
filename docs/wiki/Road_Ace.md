<!-- Generated from wiki/Road_Ace.wiki by tools/wiki2md.py; do not edit. -->

# Road Ace

| Road Ace |  |
|---|---|
| **Category** | Racing (slot 3 of 4) |
| **Genre** | Car jumping game |
| **Program** | `g43_road_ace`, ROM $390000-$39FFFF (64 KB) |

**Road Ace** is a car jumping game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Racing category of the [boot menu](Boot_menu.md).

## Gameplay

The scene is seen from the side: a palm tree, yellow and orange hills and a pink and blue sky with clouds. A grey road runs in from the left and ends at a ramp. Beyond it the road is broken: a stretch of sandy ground, then one or two short pieces of road further to the right, whose positions change from one attempt to the next.

The player's small red car drives up the ramp and flies through the air. Seen in testing:

- The speed bar fills from left to right in green, yellow, brown and dark red as the car speeds up, apparently set by the player before the jump.
- When the car landed on a piece of road, **You win** appeared in orange letters in the sky; when it came down on the sand, short of a piece or beyond it, **You lose** appeared. Small dark stones fly up when the car hits the ground.
- After each jump a new attempt starts at the ramp, and the score counts wins and attempts (e.g. **02/05** after a win, then **02/09** after several losses).

## Screens

- **Title:** a large picture of a dark red hatchback driving along a grey road through green countryside. It has no text. It is shown whenever the game is started from the menu and stays until A is pressed; Start, B and Select do nothing on it.
- **Game start:** after a moment of black screen the road scene appears with **GAME** and **START** in orange letters in the sky, which move across towards each other and then disappear before the car drives in.
- **Play:** the road scene with the panel below.
- **Result:** **You win** or **You lose** in orange letters above the road.

| ![GAME START](../../wiki/images/Road_Ace_game_start.png) |
|---|
| GAME START |

## Status bar

A dark blue panel at the bottom of the screen:

- **SPD:** and a long bar that fills with coloured blocks. Three small red markers stand above the bar.
- **SCORE:** and two numbers separated by a slash, in orange: the jumps won and the jumps made, apparently.

## Graphics not seen in testing

About 0.8 KB of the game's tiles were never displayed in testing, and none of them can be: the code never asks for these pictures.

![Unused sprites: the car at its steepest angle, OVER and PAUSE](../../wiki/images/Road_Ace_unused_sprites.png)\
*Unused sprites: the car at its steepest angle, OVER and PAUSE*

Unused:

- **OVER** and **PAUSE** in the orange lettering of **GAME** and **START** (sprite frames 12 and 27; 18 tiles at $398900-$3989FF and $398D80-$398EBF). The list of message sprites holds **GAME**, **OVER**, **PAUSE**, **You**, **START**, **win** and **lose**, but the code only ever takes the first and the last four. The game has no end and no pause.
- **The car at its steepest angle** (frame 8; five tiles at $3985C0-$39865F). The car has six frames tilted further and further nose up; the ramp and the flight use the first five, and the steepest one is never chosen.
- **One background tile** ($393FA0), an exact copy of a tile that is displayed.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Road_Ace_stage_0.png) | ![Stage 1](../../wiki/images/Road_Ace_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g43_road_ace`, ROM $390000-$39FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- The jump code at $CEB1 and $CF15 loads the first byte of the routine at $CF86 (which returns the time since take-off) instead of calling it, so the value it uses is always $AD rather than the time in the air.

*Categories: VG Pocket 50-in-1, Racing games*
