<!-- Generated from wiki/Paddle_Ball.wiki by tools/wiki2md.py; do not edit. -->

# Paddle Ball

| Paddle Ball |  |
|---|---|
| **Category** | Wits (slot 19 of 31) |
| **Genre** | Ball sorting game |
| **Program** | `g17_paddle_ball`, ROM $1A0000-$1BFFFF (128 KB) |

**Paddle Ball** is a ball sorting game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

A dark green can at the top left of the screen lets out small coloured balls (red, pink and green) into a black pipe. The pipe runs right, then down to a junction, where it splits into three pipes that lead down to three bottles standing on the ground: a red one on the left, a pink one in the middle and a green one on the right.

At the junction sits a short orange paddle. It stands upright or tilted to either side and decides which of the three pipes a ball goes into. The aim is to send each ball into the bottle of its own colour. Several balls are in the pipes at the same time.

The game has eight tasks. Later ones have four or five bottles, orange and blue balls as well, and two or three paddles. Left and Right turn all paddles together; where the upper junction has a middle pipe, Up or Down sets that paddle upright. A task lets out 20 balls, and 17 of them must be caught (16 on tasks 3 to 5). After the eighth task **END** appears and the first one starts again.

| ![Task 5, with two pink bottles](../../wiki/images/Paddle_Ball_task_5.png) | ![Task 8, with five bottles](../../wiki/images/Paddle_Ball_task_8.png) |
|---|---|
| Task 5, with two pink bottles | Task 8, with five bottles |

On the first task, the background is a blue sky with clouds, green bushes and blocks of hedge, and a strip of yellow-brown ground at the bottom.

## Screens

- **Play:** the pipes, can and bottles. No title screen was seen; every recording started on the playfield.
- **Pause:** **Pause** in large orange letters with a serif, over the pipes. While paused, the balls and the paddle are hidden, the **Task** label disappears and the counter box is empty. One recording was paused for its whole length.

## Status bar

At the top right, over the sky:

- **Task 17**, in purple and orange letters. This is not the number of the task but the number of balls that must be caught: 17, or 16 on tasks 3 to 5.
- Below it, a two-digit number in a red-bordered white box. It goes up when a ball is caught.

## Graphics not seen in testing

About 3.2 KB of the game's tiles were never displayed in testing. The backgrounds of the other levels, once listed here, have been displayed since.

Used, but not reached in testing (the game's sprite tables show where each belongs; all of them appeared in the emulator in a run in which every level was counted as passed):

- **Blue and orange balls** (sprite frames 8 to 10 and 16 to 18; four tiles at $1A4080-$1A40BF and $1A4100-$1A413F). The first level only lets out red, pink and green balls; later levels add the other two colours.
- **Level numbers 2 to 8** (frames 36 to 42; tiles at $1A45E0-$1A46BF), shown next to **LEVEL** before each level.
- **A second paddle** tilted left and right (frames 44 and 45; tiles at $1A46E0-$1A485F), for the levels whose pipes have two junctions.
- **END** in large purple letters (frame 47; tiles at $1A48E0-$1A4A5F), shown after the eighth level before the game starts again.
- **The digit 6** (frame 54; one tile at $1A50E0). The number after **Task** is the number of balls that must be caught out of 20: 17 on most levels, 16 on the third, fourth and fifth.

Unused:

- **Leftover background tiles.** 66 tiles at the end of five of the eight background tile sets ($1ABBA0-$1ABF7F, $1ADF60-$1ADF7F, $1B1D00-$1B1F7F, $1B3F40-$1B3F7F and $1B7E00-$1B7F7F). Every one is a copy of a tile that another level's background does use, and no screen of its own set uses it. The run through all eight levels displayed none of them.

## Stages

The game's stage table has 8 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Paddle_Ball_stage_0.png) | ![Stage 1](../../wiki/images/Paddle_Ball_stage_1.png) | ![Stage 2](../../wiki/images/Paddle_Ball_stage_2.png) |
|---|---|---|
| Stage 0 | Stage 1 | Stage 2 |

| ![Stage 3](../../wiki/images/Paddle_Ball_stage_3.png) | ![Stage 4](../../wiki/images/Paddle_Ball_stage_4.png) | ![Stage 5](../../wiki/images/Paddle_Ball_stage_5.png) |
|---|---|---|
| Stage 3 | Stage 4 | Stage 5 |

| ![Stage 6](../../wiki/images/Paddle_Ball_stage_6.png) | ![Stage 7](../../wiki/images/Paddle_Ball_stage_7.png) |  |
|---|---|---|
| Stage 6 | Stage 7 |  |

## Technical

![The unused wait loop ($C621) called in place of the empty start-up routine: the playfield stays empty until A is pressed.](../../wiki/images/Paddle_Ball_unused_wait_screen.png)\
*The unused wait loop ($C621) called in place of the empty start-up routine: the playfield stays empty until A is pressed.*

Program `g17_paddle_ball`, ROM $1A0000-$1BFFFF. Built on the [JungleTac kernel](JungleTac_kernel.md).

- **Ball paths.** There are four paths for the balls, taken from the tables at $D9B5 and $D9BD: one for task 1, one for tasks 2 to 4, one for tasks 5 and 6, and one for tasks 7 and 8.

### Data that nothing reads

- **A map shared with Rainbows.** File $1A2000-$1A2DF9 is byte for byte the same as $3E2000-$3E2DF9 in [Rainbows](Rainbows.md) (3,578 bytes). Neither game ever maps that bank, and it is not one of their stage-screen banks. It is a complete scrolling map in the kernel's map format (ten screens side by side, 163 metatiles and a palette); the routine that would load it ($E4BB) is never called.
- **Library tables.** The kernel's trig-like tables at $DA86-$DFE8 are linked into the game, but nothing calls the code that uses them.
- **Green balls on task 5.** The red and the blue bottle of task 5 would also count green balls ($D1BF and $D32B), but that task never lets one out.
- **The game crashes after 19 completed games.** After the eighth task, `ShowTaskBanner` ($D886) starts the next game with JSR `GameMain` ($D8B6) and never returns, so each completed game leaves 6 bytes on the stack. Every level start copies attribute bytes to $0140-$017F in the stack page (`DrawNametable`); when the 20th game starts the copy overwrites a return address, the program runs into BRK and the screen stays black. Checked in the emulator with a copy of the ROM patched so that each task ends after one ball and always counts as done.
- **A screen loop with no caller.** A routine at $C621 (bank $0DE) loads stage 0 and waits in a frame loop for the A button; on the press it draws an 8 x 2 tile block and returns. Nothing calls it, and it is the only caller of the kernel's screen block routine ($E986) in this game. The start-up calls the lone `RTS` after it instead ($C683). A second wait loop in front of it ($C5DA) has no caller either. Called in place of the `RTS` in a patched copy of the ROM, the routine holds the empty playfield on screen until A is pressed, and the game then starts.

*Categories: VG Pocket 50-in-1, Wits games*
