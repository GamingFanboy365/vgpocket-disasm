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

The bird drops two kinds of object: orange swirled droppings and pale golden eggs. The **Eggs** counter went up from 00 to 01 in one game. Once, **GAME OVER** appeared while the life counter still read 10.

The same game appears as *Birdie Nest* on the *25 Games* plug-and-play unit. There, the hand must stay roughly below the bird; if the bird gets too far ahead or behind, it dives to the ground and the game ends. Ten hits from droppings also end the game, and catching ten golden eggs finishes the round.[^pp25]

## Screens

- **Ready:** **READY** in white letters in an empty sky, with the status bar showing only the labels. No title screen was seen.
- **Play:** the bird, the hand and the dotted line.
- **Game over:** **GAME OVER** in white and orange letters. One frame just before it is entirely black.

## Status bar

Two slanted purple panels across the top of the screen:

- **Eggs** with a two-digit count of eggs caught (from 00).
- **Lives** with a two-digit count, starting at 10.

## Technical

Runs in the [shared engine](Shared_engine.md) as sub-game 7 (module `engine10`, ROM $020000-$03FFFF).

*Categories: VG Pocket 50-in-1, Wits games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
