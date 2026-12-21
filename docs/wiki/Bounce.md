<!-- Generated from wiki/Bounce.wiki by tools/wiki2md.py; do not edit. -->

# Bounce

| Bounce |  |
|---|---|
| **Category** | Wits (slot 3 of 31) |
| **Genre** | Four-paddle ball game |
| **Program** | `g29_bounce`, ROM $2B0000-$2BFFFF (64 KB) |

**Bounce** is a ball-and-paddle game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The playing field is a square filled with a maze pattern in pink and dark blue. Four green paddles with orange ends lie along its edges, one on each side. The top and bottom paddles are always at the same horizontal position and the left and right paddles at the same height, so the player apparently moves them in pairs. An orange ball bounces around inside the square; it passes over the maze walls, so the maze is apparently only a background picture.

Seen in testing:

- The score goes up in steps of 20, apparently each time the ball is returned by a paddle.
- When the ball gets past the paddles, **FAIL** appears in the middle of the field and a heart is lost.
- Each try starts with **LEVEL 1** in the middle of the field. While **LEVEL 1** or **FAIL** is shown the paddles and ball are hidden, and the score and lives boxes apparently flash: some of these frames show them empty.
- After the last heart is lost, a new game starts with three hearts and a score of 00000.

## Screens

- **Start:** the game opens directly on the field with the paddles and the ball. No title screen was seen.
- **Level start:** **LEVEL 1** in yellow letters over the maze.
- **Fail:** **FAIL** in yellow letters over the maze.
- **Pause:** **PAUSE** in yellow letters over the maze.

## Status bar

A pink strip at the top of the screen:

- **SCORE** and the score in five green digits in a black box (e.g. **00040**).
- **LIVES** and one red heart for each life in a black box (three at the start).

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*
Random play never cleared level 1, so these are candidates, not proven unused:

- **VICTORY.** The word **VICTORY** in the same lettering as **LEVEL**, **FAIL** and **PAUSE** (tiles around $2B4700-$2B4DFF), apparently for the end of the game. The code shows it belongs after level 10, which the game cannot reach (see Technical).
- **Round pictures.** Four round 16×16 pictures in several colours stored as sprite tiles after a set of digit sprites (tiles from about $2B8AC0), apparently other balls or items.

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Bounce_stage_0.png) |
|---|
| Stage 0 |

## Technical

- **The game cannot get past level 5.** Levels 1-5 are cleared by reaching a score (1,500, 3,000, 5,000, 8,000 and 12,000 points), but the score routine ($C7D1) moves the score into a separate ten-thousands counter as soon as it reaches about 10,000, so the score in hundreds that the level check reads never gets past 99. Level 5's 12,000 can never be met, and the later levels, the end sequence and the **VICTORY** lettering are never reached. From then on the displayed score is 15 points too high. Checked in the emulator with a copy of the ROM patched to start at level 4 with 9,980 points.
- Two 4-entry tables after the ball sprite tables ($D422, bank $15E: 1 2 3 4 and 1 1 2 2) are never read. Their values are those of the ball's speeds, which the code sets from fixed numbers.

Program `g29_bounce`, ROM $2B0000-$2BFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

*Categories: VG Pocket 50-in-1, Wits games*
