<!-- Generated from wiki/Bird_Droppings.wiki by tools/wiki2md.py; do not edit. -->

# Bird Droppings

| Bird Droppings |  |
|---|---|
| **Category** | Wits (slot 2 of 31) |
| **Genre** | Catching and dodging game |
| **Program** | `engine10`, ROM $020000-$03FFFF |

**Bird Droppings** is a catching and dodging game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

A white pelican with an orange beak flies in a light blue sky with clouds. Below, along the bottom of the screen, is a bed of purple flowers, where the player moves a hand left and right. A dotted line joins the hand to the bird, and the line leans as the bird drifts ahead of or behind the hand.

The bird drops two kinds of object: orange swirled droppings and pale golden eggs. While the hand is still, the bird stays above it; moving the hand makes the line lean. When it leans too far the game is over, however many lives are left. Ten eggs win the round, and **WIN** appears.

The same game appears as *Birdie Nest* on the *25 Games* plug-and-play unit. There, the hand must stay roughly below the bird; if the bird gets too far ahead or behind, it dives to the ground and the game ends. Ten hits from droppings also end the game, and catching ten golden eggs finishes the round.[^pp25]

## Screens

- **Ready:** **READY** in white letters in an empty sky, with the status bar showing only the labels. No title screen was seen.
- **Play:** the bird, the hand and the dotted line.
- **Win:** **WIN** in white and orange letters over the empty sky.
- **Game over:** **GAME OVER** in white and orange letters. One frame just before it is entirely black.

![WIN after ten eggs.](../../wiki/images/Bird_Droppings_win.png)\
*WIN after ten eggs.*

## Status bar

Two slanted purple panels across the top of the screen:

- **Eggs** with a two-digit count of eggs caught (from 00).
- **Lives** with a two-digit count, starting at 10.

## Graphics not seen in testing

![LOST, a message no code draws.](../../wiki/images/Bird_Droppings_unused_lost.png)\
*LOST, a message no code draws.*

The recordings never displayed 768 bytes of this game's pictures.

- **WIN** ($00E460-$00E49F, 64 bytes): the message drawn when ten eggs have been caught ($BB56). **Used**: it was shown in a later run in which ten eggs were caught.
- **LOST** ($00E4A0-$00E4BF and $00E500-$00E51F, 64 bytes): sprite $55 of the table, between WIN ($54) and GAME OVER ($56). **Unused**: the game draws READY, WIN and GAME OVER by number and never asks for $55.
- **Leftover background tiles** ($005C00-$005F7F in pieces, 640 bytes): rock and cloud texture after the end of the game's own tile set, most of it the same bytes as [Aero Engine](Aero_Engine.md)'s background tiles. **Unused**: the screen uses none of these tile numbers.

## Technical

Runs in the [shared engine](Shared_engine.md) as sub-game 7 (module `engine10`, ROM $020000-$03FFFF).

*Categories: VG Pocket 50-in-1, Wits games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
