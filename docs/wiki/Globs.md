<!-- Generated from wiki/Globs.wiki by tools/wiki2md.py; do not edit. -->

# Globs

| Globs |  |
|---|---|
| **Category** | Wits (slot 12 of 31) |
| **Genre** | Ball-cluster puzzle |
| **Program** | `g24_globs`, ROM $260000-$26FFFF (64 KB) |

**Globs** is a puzzle game with coloured balls on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The play area is a black arena set into a wall of blue bricks. A large round space in the middle is joined by short passages to four smaller round chambers, one in each corner. A large dark-blue globe sits in the centre of the middle space.

Small red, green and blue balls appear in the corner chambers and the passages and move into the middle space, where they gather in a cluster around the globe. The cluster apparently grows as balls stick to the globe and to each other; its shape changed from frame to frame. No cursor or other player-controlled object is visible, so the player apparently acts on the globe and its cluster.

Seen in testing:

- A counter at the top, a small red ball followed by **=** and two digits, starts at **=00** and goes up during play, apparently the number of red balls dealt with.
- In one run **LEVEL 2** appeared over the arena when the counter showed **=10**, and play went on with the counter still running (**=14** later).
- In another run the counter reached **=13** on level 1, **GAME OVER** appeared with a large cluster around the globe, and a new game started from **=00**.

## Screens

- **Title:** a picture with no text: a round purple creature with closed, smiling eyes behind white glasses flexes its arms inside a gold ring, with seven orange stars around it and a white-and-red streak like a comet's tail sweeping past below. A starts the game with **LEVEL 1**; Start, B and Select do nothing on this screen.
- **Level start:** **LEVEL 1** (and later **LEVEL 2**) in orange letters over the arena.
- **Play:** the arena with the counter.
- **Game over:** **GAME OVER** in white letters with a red outline over the arena.

## Status bar

There is no separate status bar. A small black box at the top of the brick wall shows a red ball, **=** and a two-digit number in red.

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*

- **Pause text.** The letters P, U and S in the same style as **GAME OVER** (tiles at $2643A0) were never displayed. Together with the A and E of **GAME** they spell **PAUSE**, so they apparently belong to an ordinary pause message that was not reached in the recordings.
- **More ball tiles.** A row of small round ball tiles (from $2640A0), apparently further ball colours or animation frames.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Globs_stage_0.png) | ![Stage 1](../../wiki/images/Globs_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g24_globs`, ROM $260000-$26FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- The routine at $DB05 that checks the cells around a position checks the left neighbour twice and never checks the right one, (X+4, Y).
- **Ring 4 is never redrawn.** Holding Left or Right turns the five rings of cells round the globe, each at its own rate, and marks each turned ring for redrawing. The play loop draws rings 0-3 but never calls the routines for ring 4, the outermost (40 cells, $D965/$D981), so if that ring held balls, turning it would change the game's grid without changing the screen. Read from the code; not checked in the emulator.
- A block of code after a `JMP` in `MatchOrStickBall` ($C6E0-$C6FE), with four small routines that only it calls, is never reached.
- A 256-byte list of numbers 0-19 at $D477 (bank $136) is never read. It looks like a prepared random sequence of ball patterns; the game draws them from the random seed and the frame counter instead.
- The counter's tens digit is taken from an 11-entry table with nothing limiting the index (`DrawCounterTens`, $C8CA). From the 110th match of one game the tile would come from the unused list after the table. Read from the code; no recording got that far.

*Categories: VG Pocket 50-in-1, Wits games*
