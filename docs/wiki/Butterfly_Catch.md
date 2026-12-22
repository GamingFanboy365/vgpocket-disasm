<!-- Generated from wiki/Butterfly_Catch.wiki by tools/wiki2md.py; do not edit. -->

# Butterfly Catch

| Butterfly Catch |  |
|---|---|
| **Category** | Wits (slot 4 of 31) |
| **Genre** | Catching game |
| **Program** | `engine10`, ROM $020000-$03FFFF |

**Butterfly Catch** is a catching game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The player moves a white butterfly net over a single screen of sandy orange ground seen from above, with bushes, small plants, stones and a blue stream with two wooden bridges. A red butterfly flutters around the screen. When the net covers it, **YOU GET IT** appears and the number of butterflies still to catch goes down by one.

The first stage asks for five butterflies. From the second stage on, one to four other insects (a bee, a beetle, a dragonfly and a red bug) fly about as well, and touching one of them costs a life; only the red butterfly must be caught. After the fifth stage a closing message appears and the game starts again.

## Screens

- **Ready:** **READY** in pink letters before play. No title screen was seen.
- **Play:** the field, the net and the butterfly.
- **Catch:** **YOU GET IT** in pink letters near the bottom of the screen.
- **Pause:** **PAUSE** in pink letters.

## Status bar

A row of cream-coloured labels along the top edge:

- **Mission:** followed by a small butterfly icon and the number of butterflies still to catch (5 at the start).
- **Stage:** with the stage number (1).
- **Life:** with the number of lives (3).

## Hidden stage select

While **READY** is shown at the start of the game, each press of Select raises the stage number by one (after 5 it goes back to 1). The game then starts on that stage, with more butterflies flying about.

| ![Stage 3, chosen with Select during READY](../../wiki/images/Butterfly_Catch_stage3.png) |
|---|
| Stage 3, chosen with Select during READY |

## Notes

- The catch message reads **YOU GET IT**, apparently meant as "you got it".

## Graphics not seen in testing

The recordings never displayed 992 bytes of this game's pictures.

- **Flight frames of the other creatures** ($00CD00-$00CFDF in pieces, 480 bytes): parts of the eight frames (four directions, two wing positions) of the bee, the beetle, the dragonfly and the red bug, which are the second to fifth creatures. **Used**: each creature's routine picks its frame by the direction it flies in; they were not shown in the recordings, which stayed on the first stage.
- **Digits 6 and 7** ($00D7E0-$00D7FF, 32 bytes) of the counter font. **Used**, not reached.
- **Leftover sprite tiles** ($00DA00-$00DBDF, 480 bytes): tiles with the shapes of [Motor Rally](Motor_Rally.md)'s sprite sheet, on none of this game's sprites. **Unused.**

## Technical

Runs in the [shared engine](Shared_engine.md) as sub-game 5 (module `engine10`, ROM $020000-$03FFFF).

- The delay loop at $B970 (engine bank $18) saves A, P, X and Y on the stack but takes them back in the wrong order, so P gets the saved X, X the saved P and Y the saved A.
- A palette-cycling routine at $B9DF (bank $18), which rotates three palette bytes every ten calls like the routine at $B9C9 before it, is never called. Read from the code.

*Categories: VG Pocket 50-in-1, Wits games*
