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

About 1.2 KB of the game's tiles were never displayed in testing. The game draws sprites in only three places: the moving ball, **GAME OVER**, and the **LEVEL** banner with its number. Everything else in its sprite sheet is left over.

![Unused sprites: the grey ball, PAUSE, PASS, a set of small digits and the large digits the banner never needs](../../wiki/images/Globs_unused_sprites.png)\
*Unused sprites: the grey ball, PAUSE, PASS, a set of small digits and the large digits the banner never needs*

Used, but not reached in testing:

- **Magenta and orange balls** (sprite tiles at $2640C0 and $264100, and the matching background tiles for balls stuck to the cluster at $2638E0-$26391F). The game picks each new ball from a list that grows with the level: red and green on level 1, blue from level 2, magenta from level 3 and orange from level 4. Testing never got past level 2. With the list length of level 4 set from the start in a copy of the ROM, both colours appeared in the emulator, flying in and sticking to the cluster.
- **The large digits 3 and 4** (four tiles at $264580-$2645FF), for the banners **LEVEL 3** and **LEVEL 4** (at 30 and 60 on the counter).

Unused:

- **A grey ball** (two tiles at $264140-$26417F). It would be the sixth colour, but the list of balls never grows past the fifth, and there is no grey tile for a ball stuck to the cluster.
- **A second tile for each ball colour** (five tiles between $264020 and $26413F). Each colour has four sprite frames made from two tiles, apparently a spinning ball, but the game always draws the first frame.
- **PAUSE** and **PASS** in the white lettering of **GAME OVER** (three tiles at $2643A0-$2643FF; the other letters are shared). A pauses the game, but no message is drawn, and no code draws **PASS**.
- **Small red digits 0 to 9** (ten tiles at $264180-$2642BF). The counter at the top is made of background tiles, not these.
- **The large digits 0 and 5 to 9** (nine tiles at $2644C0 and $264600-$26473F), in the style of the level number. Only 1 to 4 are ever drawn.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Globs_stage_0.png) | ![Stage 1](../../wiki/images/Globs_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

![The counter after 130 matches, with the count set in a save state: the tens digit is drawn from data past the digit table and comes out as a green ball.](../../wiki/images/Globs_counter_130.png)\
*The counter after 130 matches, with the count set in a save state: the tens digit is drawn from data past the digit table and comes out as a green ball.*

Program `g24_globs`, ROM $260000-$26FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- The routine at $DB05 that checks the cells around a position checks the left neighbour twice and never checks the right one, (X+4, Y).
- **Ring 4 is never redrawn.** Holding Left or Right turns the five rings of cells round the globe, each at its own rate, and marks each turned ring for redrawing. The play loop draws rings 0-3 but never calls the routines for ring 4, the outermost (40 cells, $D965/$D981), so the outermost ring is turned with the others but never drawn. This cannot be noticed in play, because a ball that lands there ends the game at once. Checked in the emulator with a ball put into ring 4 in a save state and Left held: the ball was never drawn, it moved round the grid with the ring, and the game ended when it reached a game-over cell.
- A block of code after a `JMP` in `MatchOrStickBall` ($C6E0-$C6FE), with four small routines that only it calls, is never reached.
- A 256-byte list of numbers 0-19 at $D477 (bank $136) is never read. It looks like a prepared random sequence of ball patterns; the game draws them from the random seed and the frame counter instead.
- The counter's tens digit is taken from an 11-entry table with nothing limiting the index (`DrawCounterTens`, $C8C6). The match counter has two digits and no end: it reads **00** again at 100 matches, and from 110 its tens digit is drawn from the unused list after the table (a blank tile at 110 and 120, a green ball at 130). Checked in the emulator with the count set in a save state and the next match scored in play; no recording got that far.

*Categories: VG Pocket 50-in-1, Wits games*
