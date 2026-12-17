<!-- Generated from wiki/Dragons_Tail.wiki by tools/wiki2md.py; do not edit. -->

# Dragon's Tail

| Dragon's Tail |  |
|---|---|
| **Category** | Wits (slot 6 of 31) |
| **Genre** | Snake game |
| **Program** | `g37_dragon_s_tail`, ROM $330000-$33FFFF (64 KB) |

**Dragon's Tail** is a snake game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The player steers a long, thin green dragon around a black arena walled in by pink and dark red studded blocks. A small red flame lies somewhere in the arena, and the dragon apparently has to eat it: in one recording the flame counter at the top fell from **20** to **18**. The dragon turns at right angles and apparently keeps moving on its own.

When the dragon's head runs into the wall, a white and orange flash appears at the head, a gap is knocked in the wall where it struck, and **GAME OVER** follows. The game then shows **STAGE: 01** on a black screen and starts again.

The same game appears as *Dragon Fire* on the *25 Games* plug-and-play unit. That description has the player steer a dragon that must eat 20 fireballs to go on to the next stage, growing with each one, and the game ends when it runs into itself, a wall or an obstacle.[^pp25]

## Screens

- **Stage start:** **STAGE: 01** in white letters on a black screen. It is the first thing shown when the game starts and stays until A is pressed; Start, Select and the direction buttons do nothing on it, so the stage number cannot be changed.
- **Play:** the walled arena with the counter frame above it.
- **Game over:** **GAME OVER** in blue letters in the arena.
- **Pause:** **pause** in white lower-case letters on a small green sign in the middle of the arena.

## Status bar

An ornate gold frame above the arena:

- **STAGE: 01**: the stage number.
- A small pink flame, a colon and a number (**20** at the start), apparently the number of flames still to eat.

## Unused content

### Title screen

![The unused title screen, restored by patching one byte.](../../wiki/images/Dragons_Tail_unused_title.png)\
*The unused title screen, restored by patching one byte.*

The ROM holds a finished title screen that the game never shows. It reads **DRAGON FIRE** in large yellow outlined letters, with **PRESS START** in purple below. *Dragon Fire* is the name the same game has on the *25 Games* unit.[^pp25]

The title belongs to the [JungleTac kernel](JungleTac_kernel.md) start-up, which runs through a series of "major states". In this game the start-up goes from major state 1 to 2 and then straight to major state 4, the game itself. Major state 3, the title, is skipped:

- The handler of major state 2 (CPU $D948) sets state $40. No code anywhere in the program sets state $30.
- State $30 (CPU $D95E) loads stage 0 of the stage table at $D729, which is the title picture, and then sets state $31.
- State $31 (CPU $D9F9), the step that would wait for Start, is a single `RTS`. The title was never wired up to start the game.

The normal opening screen, **STAGE: 01**, is stage 2 of the same table, loaded by state $40.

To restore it, change the byte at file offset $33D949 (ROM without header) from `40` to `30`. The title then appears when the game is chosen, and stays on screen, because pressing buttons does nothing.

The same unreached major state 3 exists in most games built on this template. When forced on in the games checked (Quick Shot, Fun Moves, Chuck Holes and Grow and Mow), it does nothing useful, starts the game, or shows the title screen that normal play already shows, so among the games checked Dragon's Tail is the only one where it hides a screen not otherwise seen.

**Speculation:** on a 50-in-1 the menu already names the game, which may be why its own title was left out. The empty wait step suggests the title was dropped before it was finished.

### Title graphics

The tiles of the title (from $332020 to about $333F00, **PRESS START** at about $333B80) are never displayed in normal play.

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*
Random play never cleared stage 1, so these are candidates, not proven unused:

- **VICTORY.** The word **VICTORY** in grey letters, next to the **GAME OVER** lettering (tiles at $331180), apparently for a cleared stage or a finished game.
- **Other walls.** Among the stage tiles, next to the studded wall blocks that were seen, there are brick-pattern tiles and plain square blocks (tiles from about $334C80), apparently for the walls or obstacles of later stages.
- **Second tile set.** A second copy of the stage tiles, with the frame, the **STAGE** lettering, the digits and the wall blocks, from about $336000.

## Notes

- Unlike the description of the *25 Games* version, the recordings never show the dragon running into itself or any obstacle inside the arena in stage 1.

## Stages

The game's stage table has 3 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Dragons_Tail_stage_0.png) | ![Stage 1](../../wiki/images/Dragons_Tail_stage_1.png) | ![Stage 2](../../wiki/images/Dragons_Tail_stage_2.png) |
|---|---|---|
| Stage 0 | Stage 1 | Stage 2 |

## Technical

Program `g37_dragon_s_tail`, ROM $330000-$33FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- A free-scroll routine at $D8D3, which would scroll the map with the d-pad, is never called.

*Categories: VG Pocket 50-in-1, Wits games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
