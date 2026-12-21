<!-- Generated from wiki/Ricochet.wiki by tools/wiki2md.py; do not edit. -->

# Ricochet

| Ricochet |  |
|---|---|
| **Category** | Wits (slot 25 of 31) |
| **Genre** | Brick-breaking game |
| **Program** | `g28_ricochet`, ROM $2A0000-$2AFFFF (64 KB) |

**Ricochet** is a brick-breaking game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The playing field is a black rectangle with a light blue border on a blue background. A wall of small bricks in pink, orange, blue and green fills its upper part, in rows of thirteen bricks. A few bricks are orange with a white top, apparently a different kind of brick. The player moves a thin blue paddle along the bottom of the field and bounces a small grey ball into the wall.

Seen in testing:

- The ball breaks bricks it hits; the score goes up in steps of 50.
- A box with **+1** in an orange frame falls from the wall. In the same run the ball count went up from 01 to 02, so the box apparently gives an extra ball.
- Between stretches of play the screen goes black and **LEVEL 1** is written letter by letter, apparently after a ball is lost; play then resumes with the ball on the paddle.
- When the last ball is lost, **LOST** and then **GAME OVER** appear on a black screen, and a new game starts at once with a full wall and three balls.

## Screens

- **Start:** a black screen, then the wall with the ball on the paddle. No title screen was seen.
- **Level start:** **LEVEL 1** in blue and green outlined letters on a black screen, written one letter at a time.
- **Play:** the wall, the paddle and the status bar.
- **Lost:** **LOST** in the same lettering on a black screen.
- **Game over:** **GAME OVER** in the same lettering on a black screen.
- **Level cleared:** **PASS** in the same lettering on a black screen, followed by the next level's number.
- **Game complete:** **VICTORY** in the same lettering on a black screen. In the emulator it was still showing, coming and going, at the end of a 15-second recording.
- **Pause:** **PAUSE** in blue and green letters over the wall.

## Status bar

A strip below the field:

- A pink-and-white ball and the number of balls in two digits (three at the start: **03**).
- **LEVEL** and the level in two digits (**LEVEL01**).
- **SCORE** and the score in six digits (e.g. **001700**).

## Later levels

Random play never cleared level 1. The **PASS** screen and levels 2-10 were reached in the emulator by setting the level counter ($0600, which the game itself counts up) in RAM, and **VICTORY** by also setting the game-complete flag ($06EE), which the game sets when level 10 is cleared. Each level has its own brick wall, with the brick colours of level 1 and also pale blue and brown bricks. The walls have different shapes, for example two blocks side by side in level 3, columns in level 6 and a rounded bowl shape in level 10. The level number is written letter by letter (**LEVEL 2** and so on) before each level, as for level 1.

| ![PASS after a cleared level](../../wiki/images/Ricochet_pass.png) | ![Level 3](../../wiki/images/Ricochet_level_3.png) | ![Level 4](../../wiki/images/Ricochet_level_4.png) |
|---|---|---|
| PASS after a cleared level | Level 3 | Level 4 |

| ![Level 6](../../wiki/images/Ricochet_level_6.png) | ![Level 7](../../wiki/images/Ricochet_level_7.png) | ![Level 9](../../wiki/images/Ricochet_level_9.png) |
|---|---|---|
| Level 6 | Level 7 | Level 9 |

| ![Level 10, the last level played](../../wiki/images/Ricochet_level_10.png) | ![VICTORY after level 10](../../wiki/images/Ricochet_victory.png) |  |
|---|---|---|
| Level 10, the last level played | VICTORY after level 10 |  |

## Unused content

### Probable title screen

The tiles at $2A4500-$2A4FFF hold **START** in large letters, in two versions, together with picture tiles (rounded shapes and hill-like shapes), and the tiles at $2A2EA0-$2A37FF hold parts of large cartoon faces with eyes, smiles and frowning eyebrows. None of these was displayed in any run. The game starts directly in level 1 when chosen from the menu and starts a new game straight after **GAME OVER**, so a title screen with a **START** prompt is apparently never shown on the VG Pocket.

### Eleventh brick layout

![The eleventh layout, loaded by patching the starting level in a copy of the ROM. The status bar's level number is not updated by that patch.](../../wiki/images/Ricochet_unused_level_11.png)\
*The eleventh layout, loaded by patching the starting level in a copy of the ROM. The status bar's level number is not updated by that patch.*

The game has eleven brick layouts, but only ten are played: when the tenth level is cleared the game ends as completed, and the eleventh layout is never loaded. It is a wall of blue bricks with pink bricks along the top and the right-hand side. It can be seen by changing the game's starting level to the eleventh entry in a copy of the ROM (file offset $2ACC14, $00 to $0A).

The "next level" item has code for the end of the game that never runs: for the last level it branches past four instructions ($AEF0-$AEF9, bank $155) that would set the game-complete flag and end the level, and nothing else reaches them. Each layout is also stored in 224 bytes of which only 208 are copied, so the last 16 bytes of each are never read; in levels 7 and 8 they hold one more row of the pattern. Read from the code; not checked in the emulator.

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*
Random play never cleared level 1, so these are candidates, not proven unused:

- **End-of-level text.** **PASS** and **VICTORY** in the same large lettering as **LOST** and **GAME OVER** (tiles in $2A2000-$2A2FFF), and the digits 2 to 9 in the **LEVEL** lettering (tiles at $2A2B40). All of these were later seen on the level-cleared and game-complete screens (see [Later levels](#later-levels)).
- **More falling items.** Further small icons in square frames like the **+1** box (tiles around $2A4000-$2A44FF), apparently other items released by bricks.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Ricochet_stage_0.png) | ![Stage 1](../../wiki/images/Ricochet_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g28_ricochet`, ROM $2A0000-$2AFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- Several items share the same code: there are four copies of "lose a ball", three of "one more ball" and two each of "strong ball" and "wider paddle".
- The kernel's trig-like tables ($E000-$E529) are linked into the game, but nothing calls the code that uses them.
- Two 10-byte tables of brick counts per level ($CAD3 and $CADD, bank $156) are never read: the game scans the grid to see whether a level is cleared (`CheckBricksLeft`, $D812), and it still counts broken bricks in $0677 without using the count. A 16-byte table at $D3EB has no reader either.
- A routine at $B2CF (bank $155) that nothing calls would step a three-frame animation, draw two sprites moving left low on the screen (sprites $1E-$20 and $21-$23, Y $C0) and show sprite $24 in the middle of the screen once a flag ($06D2) is set. Its variables are otherwise only cleared. Read from the code; not run in the emulator.

*Categories: VG Pocket 50-in-1, Wits games*
