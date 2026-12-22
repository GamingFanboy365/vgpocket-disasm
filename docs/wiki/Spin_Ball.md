<!-- Generated from wiki/Spin_Ball.wiki by tools/wiki2md.py; do not edit. -->

# Spin Ball

| Spin Ball |  |
|---|---|
| **Category** | Wits (slot 30 of 31) |
| **Genre** | Ball and track game |
| **Program** | `engine10`, ROM $020000-$03FFFF |

**Spin Ball** is a ball and track game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

A network of green tracks with light rails winds over a starfield with two small pink planets. A red-and-yellow ball with a swirl on it starts in a box labelled **START** near the top of the screen and rolls along the tracks, through bends and junctions. Some tracks run off the right edge of the screen.

Items appear on the tracks, one or two at a time and in different places:

- a green alarm clock: ten more seconds and 50 points;
- a white bag marked **$**: 200 points;
- a blue shield with a white cross: 50 points, and the ball is protected for 1,024 frames (about 17 seconds);
- a red sack marked with a yellow zigzag, a bomb: it destroys the ball unless the shield protects it, in which case it gives 50 points. If the ball stays away it goes off by itself after a while.

A small yellow key lies on the tracks as well. It opens the door in front of the goal: without the key the door sends the ball back, with it the door gives 200 points and is gone. The goal gives 500 points, and **PASS** appears. There are four levels; after the last one the game starts over with no points.

A timer counts down from **0:59**. When it runs out, **TIME OVER** appears, the ball goes back to START and the number beside the flag icon drops by one.

| ![The start of level 1, with a bomb at the lower left and part of the key at the right edge](../../wiki/images/Spin_Ball_key_and_bomb.png) | ![A shield on the track, and a bomb going off](../../wiki/images/Spin_Ball_shield_and_explosion.png) |
|---|---|
| The start of level 1, with a bomb at the lower left and part of the key at the right edge | A shield on the track, and a bomb going off |

## Screens

- **Play:** the track network, with the ball in the START box at the beginning. No title screen was seen.
- **Time over:** **TIME OVER** in red letters over the tracks.
- **Pause:** **PAUSE** in red letters under the START box.

## Status bar

A small block at the top centre of the screen:

- A blue sparkle above the five-digit score (**00000**).
- A clock icon above the timer (e.g. **0:59**).
- A red-and-yellow flag icon above a two-digit number that starts at **03** and drops by one after each TIME OVER, apparently the remaining tries.

The layout of star, clock and flag icons is the same as in [River Racing](River_Racing.md).

## Graphics not seen in testing

![A green ring in three frames, in no animation.](../../wiki/images/Spin_Ball_unused_sprites.png)\
*A green ring in three frames, in no animation.*

![Labels for a choice of one or two players that the game does not offer.](../../wiki/images/Spin_Ball_unused_labels.png)\
*Labels for a choice of one or two players that the game does not offer.*

The recordings never displayed 512 bytes of this game's pictures.

- **Green ring** ($00F580-$00F6EF, 368 bytes): frames 22-24 of the sprite table, a ring that turns or opens in three steps. **Unused**: no object's animation names these frames (the clock before them uses 18-21, the door after them 25).
- **PLAYER 1 and PLAYERS 2** ($00F8E0-$00F8FF, 32 bytes, the tiles these two labels do not share with other messages): frames 32 and 33, the fifth and sixth animations of the message object. **Unused**: the game creates that object with the first four only (READY, PASS, GAME OVER and TIME OVER). The game is for one player.
- **Part of the door** ($00F6F0-$00F71F, 48 bytes): three tiles of the **DOOR** sprite. **Used**: the door object is created during play; these tiles of it were not drawn in the recordings.
- **Table tiles** ($0156E0-$0156FF and $015720-$01573F, 64 bytes) that the game's four table maps place. **Used**.

## Technical

Runs in the [shared engine](Shared_engine.md) as sub-game 9 (module `engine10`, ROM $020000-$03FFFF).

*Categories: VG Pocket 50-in-1, Wits games*
