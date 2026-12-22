<!-- Generated from wiki/Go_Ball.wiki by tools/wiki2md.py; do not edit. -->

# Go Ball

| Go Ball |  |
|---|---|
| **Category** | Wits (slot 13 of 31) |
| **Genre** | Marble and holes game |
| **Program** | `engine10`, ROM $020000-$03FFFF |

**Go Ball** is a marble and holes game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The player rolls a blue marble around a wooden board with an orange frame, seen from above on a black background. The board has several round black holes; one of them is marked with a star, and the star is shown in some frames and not in others, so it apparently blinks. The arrangement of the holes changes during a game. There are seven boards; after the seventh the first comes again. **WIN** appears when a board is done. Each star hole that has been reached takes six seconds off the time the clock starts from.

![WIN over a finished board.](../../wiki/images/Go_Ball_win.png)\
*WIN over a finished board.*

A timer counts down from **01:04**. The player has three marbles. When they are used up a new game starts with three marbles again.

The same game appears as *Bingo Zap* on the *25 Games* plug-and-play unit, which also starts with 1:04 on the clock. There, one hole blinks to show where the marble must go; putting it in the wrong hole or running out of time costs a reserve marble, and after several correct holes some time is added to the clock.[^pp25]

## Screens

- **Ready:** **READY** in blue and white letters on an empty board. No title screen was seen.
- **Play:** the board with holes and the marble.
- **Pause:** **PAUSE** in blue and white letters.
- In one recorded frame the board is empty, with no holes, marble or status display.

## Status bar

Above the board, on the black background:

- One small blue marble per remaining marble (three at the start).
- A small clock icon above the timer, written as minutes and seconds (e.g. **01:03**).

## Graphics not seen in testing

![An orange box that belongs to an object the game never creates.](../../wiki/images/Go_Ball_unused_box.png)\
*An orange box that belongs to an object the game never creates.*

The recordings never displayed 480 bytes of this game's pictures, and the program uses none of them.

- **Orange box** ($00E880-$00E8BF, 64 bytes): a square with a round emblem, the only frame of object type 2. **Unused**: every place that creates an object in this game asks for one of the types 0, 1 and 3 to 10, never for type 2.
- **Leftover sprite tiles** ($00EE00-$00EFDF in pieces, 416 bytes): the same bytes as part of [Motor Rally](Motor_Rally.md)'s sprite sheet ($00AE00), on none of this game's sprites. **Unused.**

## Technical

Runs in the [shared engine](Shared_engine.md) as sub-game 8 (module `engine10`, ROM $020000-$03FFFF).

*Categories: VG Pocket 50-in-1, Wits games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
