<!-- Generated from wiki/Ricochet.wiki by tools/wiki2md.py; do not edit. -->

# Ricochet

| Ricochet |  |
|---|---|
| **Category** | Wits (slot 25 of 31) |
| **Genre** | Brick-breaking game |
| **Program** | `g28_ricochet`, ROM $2A0000-$2AFFFF (64 KB) |

**Ricochet** is a brick-breaking game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The playing field is a black rectangle with a light blue border on a blue background. A wall of small bricks in pink, orange, blue and green fills its upper part, in rows of thirteen bricks. A few bricks are orange with a white top; an ordinary ball does not break them, and they may be left when the level is cleared. The player moves a thin blue paddle along the bottom of the field and bounces a small grey ball into the wall.

Seen in testing:

- The ball breaks bricks it hits; the score goes up in steps of 50.
- Boxes fall from the wall. Catching one with the paddle has an effect (see [Items](#items)).
- After a ball is lost the screen goes black and **LEVEL 1** is written letter by letter; play then resumes with the ball on the paddle.
- When the last ball is lost, **LOST** and then **GAME OVER** appear on a black screen, and a new game starts at once with a full wall and three balls.

### Items

What a box does is picked at random from sixteen numbers. The table of effects ($AEB6, bank $155) has many entries twice or more:

- next level (0);
- a strong ball, which also breaks the bricks that an ordinary ball does not (1 and 11);
- one more ball (3, 10 and 13);
- one spare ball less, if there is one (2, 5, 12 and 15);
- the ball in play is lost (8);
- a wider paddle (4 and 14), up to size 4, or a narrower one (6);
- a fast ball (7) or a slow one (9).

The paddle was seen up to size 3; the widest size was only read from the code.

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

Random play never cleared level 1. Play with scripted input has since cleared levels 1 and 2 of the unmodified game and reached level 3. For the pictures below the **PASS** screen and levels 2-10 were reached in the emulator by setting the level counter ($0600, which the game itself counts up) in RAM, and **VICTORY** by also setting the game-complete flag ($06EE), which the game sets when level 10 is cleared. Each level has its own brick wall, with the brick colours of level 1 and also pale blue and brown bricks. The walls have different shapes, for example two blocks side by side in level 3, columns in level 6 and a rounded bowl shape in level 10. The level number is written letter by letter (**LEVEL 2** and so on) before each level, as for level 1.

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

![The unused opening: the red ball and the pink brick moving along the bottom of the screen, drawn by the routine at $B2CF in a patched copy of the ROM.](../../wiki/images/Ricochet_unused_opening.png)\
*The unused opening: the red ball and the pink brick moving along the bottom of the screen, drawn by the routine at $B2CF in a patched copy of the ROM.*

![The same routine then shows START in the middle of the screen.](../../wiki/images/Ricochet_unused_start_sign.png)\
*The same routine then shows **START** in the middle of the screen.*

The tiles at $2A4500-$2A4FFF hold **START** and other sprites the game never draws, and the tiles at $2A30A0-$2A379F hold three pink bricks with angry faces, each with a smiling red ball on top (see [Graphics not seen in testing](#graphics-not-seen-in-testing)). None of these was displayed in any run of the unpatched game. The game starts directly in level 1 when chosen from the menu and starts a new game straight after **GAME OVER**.

The **START** sign, the brick and the ball belong to an unused opening for each level: a routine at $B2CF that nothing calls walks the pink brick and the red ball across the bottom of the screen and then shows **START**. It was seen by calling the routine once a frame in a patched copy of the ROM. The faces are on a screen that is never shown and that no code copies from; they are apparently left from a title screen.

### Eleventh brick layout

![The eleventh layout, loaded by patching the starting level in a copy of the ROM. The status bar's level number is not updated by that patch.](../../wiki/images/Ricochet_unused_level_11.png)\
*The eleventh layout, loaded by patching the starting level in a copy of the ROM. The status bar's level number is not updated by that patch.*

The game has eleven brick layouts, but only ten are played: when the tenth level is cleared the game ends as completed, and the eleventh layout is never loaded. It is a wall of blue bricks with pink bricks along the top and the right-hand side. It can be seen by changing the game's starting level to the eleventh entry in a copy of the ROM (file offset $2ACC14, $00 to $0A).

The "next level" item has code for the end of the game that never runs: for the last level it branches past four instructions ($AEF0-$AEF9, bank $155) that would set the game-complete flag and end the level, and nothing else reaches them. Each layout is also stored in 224 bytes of which only 208 are copied, so the last 16 bytes of each are never read; in levels 7 and 8 they hold one more row of the pattern. Checked in the emulator with the item placed above the paddle in a save state: on the last level the "next level" item does nothing when caught, and play goes on. The unread rows are read from the data.

## Graphics not seen in testing

![The three faces stored below the lettering; nothing copies them to the screen](../../wiki/images/Ricochet_unused_faces.png)\
*The three faces stored below the lettering; nothing copies them to the screen*

![Sprite frames the game never draws: START, the pink brick and the red ball in three frames each, a ball that grows into a ring, four item boxes and an orange ball](../../wiki/images/Ricochet_unused_sprites.png)\
*Sprite frames the game never draws: START, the pink brick and the red ball in three frames each, a ball that grows into a ring, four item boxes and an orange ball*

About 4.5 KB of the game's tiles were never displayed in testing. The game's tables and code show which of them it uses. (**PASS**, **VICTORY** and the level digits 2 to 9, once listed here, are used and have been seen since: see [Later levels](#later-levels).)

Used, but not reached in testing:

- **Falling items.** Four item boxes (sprite frames 14, 17, 20 and 22; tiles in $2A4120-$2A44DF). Which item a brick releases is a random number from 0 to 15, and a table at $D405 gives the box for each number; these four are in it (see [Items](#items)).
- **The strong ball.** A blue ball (frame 12; one tile at $2A40C0), drawn in place of the grey one while the strong-ball item is active.

Unused:

- **Three faces.** Three pink bricks with angry faces, each with a smiling red ball on top (48 tiles at $2A30A0-$2A379F). They are stored on the screen from which the game copies its lettering (**LOST**, **PASS**, **GAME OVER**, **VICTORY** and **LEVEL**), below the words. The game copies only the rows with the words, and that screen itself is never shown.
- **START, the brick and the ball.** **START** in the blue and green lettering (frame 36), the pink brick seen from three sides (frames 30 to 32) and the red ball in three frames, one with sparkles (frames 33 to 35); tiles at $2A46E0-$2A4E7F. Only the routine at $B2CF uses them, and nothing calls it (see [Technical](#technical)): it would move the brick and the ball along the bottom of the screen and show **START** in the middle. Together with the faces they are apparently what is left of a [title screen](#probable-title-screen).
- **A ring.** A small white ball that grows into a ring in three frames (24 to 26; tiles at $2A4500-$2A455F). No code draws them.
- **Four more item boxes.** Boxes with a red bottle, an orange cross, a green leaf and a rocket (frames 15 and 27 to 29; tiles at $2A41A0-$2A421F and $2A4560-$2A46DF). They are not in the item table.
- **An orange ball** (frame 11; one tile at $2A40A0). The table of ball pictures has it as its second entry, but the ball kind is only ever 0 (grey) or 2 (blue).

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
- A routine at $B2CF (bank $155) that nothing calls would step a three-frame animation, draw two sprites moving left low on the screen (sprites $1E-$20 and $21-$23, Y $C0) and show sprite $24 in the middle of the screen once a flag ($06D2) is set. Its variables are otherwise only cleared. Called once a frame in a patched copy of the ROM, it walks the pink brick and the red ball across the bottom of the screen and then shows **START** (see [Probable title screen](#probable-title-screen)).

*Categories: VG Pocket 50-in-1, Wits games*
