<!-- Generated from wiki/Pipelines.wiki by tools/wiki2md.py; do not edit. -->

# Pipelines

| Pipelines |  |
|---|---|
| **Category** | Wits (slot 22 of 31) |
| **Genre** | Ball maze game |
| **Program** | `engine10`, ROM $020000-$03FFFF |

**Pipelines** is a ball maze game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The player guides a small red ball through a network of wide grey tubes seen from above, laid out over a starfield with a pink planet. The ball starts at the left edge of the screen, where a grey arrow points into the tubes. The tube network is larger than the screen and scrolls when the ball moves towards the edge.

Round black holes are set into the edges of the tubes. The player has three lives, shown as hearts, and a timer that starts at **2:60** and counts down. In the recordings a heart was lost and the timer went back to 2:60 several times, apparently each time the ball fell into a hole. When all hearts are gone **GAMEOVER** appears.

A small yellow key lies in the tubes, and further on a door closes one of them. Without the key the ball is stopped at the door; with it the way to the exit, a tube with a grey arrow at the right edge, is open. The exit leads to the next maze, which again starts with 2:60 on the timer. There are four mazes.

| ![The key in the first maze; the door is at the right edge](../../wiki/images/Pipelines_key.png) | ![The ball near the door; the arrow at the upper right is the exit](../../wiki/images/Pipelines_door.png) | ![READY before the second maze](../../wiki/images/Pipelines_maze_2.png) |
|---|---|---|
| The key in the first maze; the door is at the right edge | The ball near the door; the arrow at the upper right is the exit | READY before the second maze |

The same game appears as *Pinball Track* on the *25 Games* plug-and-play unit, which describes three minutes per life to move the ball through a maze, find a key and leave by the exit; touching a hole or running out of time costs one of three lives.[^pp25]

## Screens

- **Ready:** **READY** in blue letters over the tubes before play starts. No title screen was seen.
- **Play:** the tubes and the ball.
- **Game over:** **GAMEOVER** in white and orange letters.
- **Pause:** **PAUSE** in blue letters.

## Status bar

In the top left corner, over the starfield:

- One red heart per life (three at the start).
- The timer below the hearts, in yellow-orange digits (e.g. **2:59**).

## Notes

- The timer starts at **2:60**, not 3:00, and then counts 2:59, 2:58 and so on.
- **GAMEOVER** is written as one word.

## Graphics not seen in testing

The recordings never displayed 576 bytes of this game's pictures.

- **Pipe tiles** ($014960-$01497F and $014A60-$014B5F, 256 bytes): large bends and joints that the maps of the later levels place. **Used**.
- **Ten small tile pairs** ($014C40-$014FDF in pieces, 320 bytes) in the pipe tile set that none of the four level maps places. **Not determined**: no use was found, but the code was not searched for every way of drawing them.

## Technical

Runs in the [shared engine](Shared_engine.md) as sub-game 6 (module `engine10`, ROM $020000-$03FFFF).

- The controls have code for diagonal pad presses, but it can never run: each single direction is checked first and ends the check, so a diagonal press always acts as one direction (Left or Right before Up or Down).
- Three routines in bank $019 have no reference: $A1B4 sets an object's action to 0, and $A23E and $A287 move an object's X or Y position to one of two fixed points within its 16-pixel cell. Read from the code.

*Categories: VG Pocket 50-in-1, Wits games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
