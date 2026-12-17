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

- a green alarm clock;
- a red sack marked with a yellow zigzag;
- a white bag marked **$**;
- a small white sparkle.

A timer counts down from **0:59**. When it runs out, **TIME OVER** appears, the ball goes back to START and the number beside the flag icon drops by one. The score stayed at 00000 in all recorded runs, so it is not known what the items do.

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

## Technical

Runs in the [shared engine](Shared_engine.md) as sub-game 9 (module `engine10`, ROM $020000-$03FFFF).

*Categories: VG Pocket 50-in-1, Wits games*
