<!-- Generated from wiki/Fungi.wiki by tools/wiki2md.py; do not edit. -->

# Fungi

| Fungi |  |
|---|---|
| **Category** | Wits (slot 11 of 31) |
| **Genre** | Maze game |
| **Program** | `g11_fungi`, ROM $040000-$05FFFF (128 KB) |

**Fungi** is a maze game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The play area is a maze of bright green paths between brown brick walls, seen from above. The player moves a round pale blue creature with a smiling face and pink feet along the paths. The paths hold:

- **Orange flowers** with purple stems, spread along most paths.
- **A large brown mushroom** in the middle of the maze.
- **Brown plant buds** on short green stems, some closed and one with an open, toothed mouth. A closed bud opens when the player stops next to it, and an open one stretches out of its place and catches the player from any of the four sides.
- **An orange ball** in the top left corner of the maze.

Later levels add more things:

- **Apples**, which can be pushed. An apple next to an open bud vanishes and closes the bud for about 8.5 seconds.
- **Skull blocks**, which vanish when two of them are pushed together.
- **Bombs**, which go off 7 to 8 seconds after they are first pushed. The blast clears the four squares around the bomb and sets off other bombs there.
- **Keys and gates.** One key can be carried at a time, and it opens one gate.
- **Chests.** Three of them give another life, up to four.

Each level allows 120 seconds, counted down in the status bar. When the time runs out, or a bud or a bomb gets the player, a life is lost and the maze is drawn again from the top row. When no lives remain, **GAMEOVER** appears.

The game has fifteen levels, and all of them can be finished: play with scripted input on the unmodified game went through all of them in one game. After level 15 the word **VICTORY** appears, and A starts again at level 1.

| ![Level 3, with skull blocks and bombs](../../wiki/images/Fungi_level_3.png) | ![Level 6](../../wiki/images/Fungi_level_6.png) | ![Level 10](../../wiki/images/Fungi_level_10.png) |
|---|---|---|
| Level 3, with skull blocks and bombs | Level 6 | Level 10 |

| ![Level 14](../../wiki/images/Fungi_level_14.png) | ![VICTORY after level 15](../../wiki/images/Fungi_victory.png) |  |
|---|---|---|
| Level 14 | VICTORY after level 15 |  |

## Screens

- **Start:** the game opens directly on the level 1 maze. No title screen was seen.
- **Redraw:** apparently after a life is lost, the paths are filled with bricks and drawn again from the top, and the level number box is blank while this happens.
- **Game over:** **GAMEOVER** in large blue letters over the brick wall above the maze.

## Status bar

A black strip across the top of the screen:

- Smiling blue faces for the lives (two at the start, for the lives in reserve).
- A purple clock icon and the time left in seconds (e.g. **115**).
- **SCORE** in green, with the score in four digits below it (e.g. **0060**).

At the right of the maze, a separate box shows **LEVEL** in orange with the level number in blue below it (**01**).

## Graphics not seen in testing

![PASS, VICTORY, FAIL and GAMEOVER as background lettering. The game shows these words with sprites in another font.](../../wiki/images/Fungi_unused_words.png)\
*PASS, VICTORY, FAIL and GAMEOVER as background lettering. The game shows these words with sprites in another font.*

The recordings never finished level 1, so 6,496 bytes of pictures were never displayed. The game uses 5,408 of them in later levels; 1,088 bytes are left over.

**Used, not reached in the recordings** (4,128 of these bytes were shown in the emulator by starting levels 3, 4, 5, 6, 9 and 15 in a changed copy of the ROM):

- **Maze objects of later levels** ($040340-$0409FF in pieces, 1,440 bytes): the blocks of the cell types that level 1 does not have, such as the gate, the key, the skull block and the bombs (first in level 3) with their lit and exploding frames.
- **Plant animations** ($040BC0-$041AFF in pieces, 2,688 bytes): the creeper growing from one cell to the next and closing on the player, drawn in four directions.
- **Sprites** ($0484A0-$048CDF in pieces, 1,280 bytes): the level-number digits 2 to 9, the score digits 8 and 9, the bomb, apple and skull block while they are pushed, and the words **PASS** (level done) and **VICTORY** (all 15 levels done).

**Unused:**

- **Background lettering** ($041B80-$041E3F and $041EC0-$041FBF, 960 bytes; more of its letters are at $044000-$04417F): the words **PASS**, **VICTORY**, **FAIL** and **GAMEOVER** in a brown serif font, laid out on the stage's second screen, which holds the blocks the game copies into the maze. No routine copies these four words: the game shows them as blue sprites instead.
- One plant tile at $0414A0 (32 bytes) beside the animation frames, which no routine copies.
- Three tiles at $046000, $054000 and $056000 (96 bytes) are not pictures: each is the number byte at the start of an otherwise empty bank.

## Notes

- **GAMEOVER** is written as one word.

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Fungi_stage_0.png) |
|---|
| Stage 0 |

## Technical

![The unused title loop, forced to run in a copy of the ROM: stage 0 without its maze, waiting for Start.](../../wiki/images/Fungi_unused_title_loop.png)\
*The unused title loop, forced to run in a copy of the ROM: stage 0 without its maze, waiting for Start.*

Program `g11_fungi`, ROM $040000-$05FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- **Level count.** The level number ($06D0) runs from 0 to 14, so the game has 15 levels. Each has its own list of maze cells, a cell count and a start position for the player (tables at $C11A-$C174, bank $02E). When a level is finished the number goes up by 1; when it reaches 15 the code calls $A29B instead of starting another level ($CC03-$CC16).
- **Time bonus.** After a level the time left is counted down and turned into points. By a mistake in the program ($A515) each step overwrites the last digit of the score instead of adding 2 to it, so ten units of time give 30 points instead of 20, and the score always ends in 3 after a level.
- **A title loop that never runs.** The start-up calls `TitleScreenStub` ($CB5A, bank $02E), which is a single `RTS`. The bytes after it are a complete title loop: it plays song 0, loads stage 0 and then, each frame, calls a routine at $A2E6 that every 24 frames copies one of two 12 x 2 tile blocks to row 20 of the screen (apparently a blinking prompt) until Start is pressed. Nothing jumps past the `RTS`, so none of it runs. Forced to run by changing the `RTS` to `NOP` in a copy of the ROM, it shows only the empty brick field with the clock and the **SCORE** and **LEVEL** labels and waits for Start; nothing blinks, because both blocks are plain bricks on this stage. The title picture it was written for is not in the game.
- Bank $022 holds 12 two-colour tiles of letter-like shapes ($044006-$04417F) and is otherwise empty; nothing in the recordings fetched or read it.

*Categories: VG Pocket 50-in-1, Wits games*
