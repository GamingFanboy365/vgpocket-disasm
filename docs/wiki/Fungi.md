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
- **Brown plant buds** on short green stems, some closed and one with an open, toothed mouth. In some frames a bud with an open mouth has left its place and moves along a path with its stem trailing behind, apparently as an enemy.
- **An orange ball** in the top left corner of the maze.

The score rose in steps of 10 during play, apparently when the creature reached flowers. A clock icon and a two-digit counter in the status bar count down; in several runs the counter ran low, the maze was cleared and redrawn piece by piece starting from the top row, and one life icon was gone afterwards, so a life is apparently lost when the time runs out. When no lives remain, **GAMEOVER** appears.

## Screens

- **Start:** the game opens directly on the level 1 maze. No title screen was seen.
- **Redraw:** apparently after a life is lost, the paths are filled with bricks and drawn again from the top, and the level number box is blank while this happens.
- **Game over:** **GAMEOVER** in large blue letters over the brick wall above the maze.

## Status bar

A black strip across the top of the screen:

- Smiling blue faces for the lives (two at the start).
- A purple clock icon and the time left in two digits (e.g. **18**).
- **SCORE** in green, with the score in four digits below it (e.g. **0060**).

At the right of the maze, a separate box shows **LEVEL** in orange with the level number in blue below it (**01**).

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*
Random play never finished level 1, so these are candidates for later levels, not proven unused:

- More small sprites in the style of the maze objects, including other mushrooms, plants, bowl-like shapes and creatures with legs (tiles at $040400, $040BC0, $041100, $041880 and $041B80).
- Two rows of grey lettering in a font not seen on screen (in the run starting at $041EC0).

## Notes

- **GAMEOVER** is written as one word.

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Fungi_stage_0.png) |
|---|
| Stage 0 |

## Technical

Program `g11_fungi`, ROM $040000-$05FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- **Level count.** The level number ($06D0) runs from 0 to 14, so the game has 15 levels. Each has its own list of maze cells, a cell count and a start position for the player (tables at $C11A-$C174, bank $02E). When a level is finished the number goes up by 1; when it reaches 15 the code calls $A29B instead of starting another level ($CC03-$CC16). Levels after the first were not seen in the emulator.
- **A title loop that never runs.** The start-up calls `TitleScreenStub` ($CB5A, bank $02E), which is a single `RTS`. The bytes after it are a complete title loop: it plays song 0, loads stage 0 and then, each frame, calls a routine at $A2E6 that alternately draws one of two 6 x 2 tile blocks (apparently a blinking prompt) until Start is pressed. Nothing jumps past the `RTS`, so none of it runs. Read from the code; not forced in the emulator.
- Bank $022 holds 12 two-colour tiles of letter-like shapes ($044006-$04417F) and is otherwise empty; nothing in the recordings fetched or read it.

*Categories: VG Pocket 50-in-1, Wits games*
