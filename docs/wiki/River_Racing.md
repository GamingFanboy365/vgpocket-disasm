<!-- Generated from wiki/River_Racing.wiki by tools/wiki2md.py; do not edit. -->

# River Racing

| River Racing |  |
|---|---|
| **Category** | Wits (slot 26 of 31) |
| **Genre** | Horizontally scrolling boat game |
| **Program** | `engine10`, ROM $020000-$03FFFF |

**River Racing** is a horizontally scrolling boat game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The player steers a small yellow boat that points right along a blue river running across the middle of the screen. The scenery scrolls from right to left. Both banks are a dockside area seen from above: warehouses with blue roofs, stacks of wooden crates, yellow hatched loading areas, hedges, flower beds, a building with pipes and a crane reaching out over the quay.

Floating in the river are round tokens marked **T**. In one frame the boat is missing and a small red burst lies at the edge of the river, apparently the boat crashing into the bank.

A boat wrecked on the bank costs a try, like running out of time. Other boats are on the river too: passing one gives 50 points, and one that runs into the bank gives 100. Of the **T** tokens, one kind adds a try (up to nine) and the other five seconds. The game has four levels; after the last one it starts again.

A timer counts down from 99. When it reaches zero, **TIME OVER** appears over the river, the timer starts again from 99 and the number beside the flag icon goes down by one. The score is kept.

## Screens

- **Play:** the river and its banks, with the status display on the upper bank. No title screen was seen.
- **Time over:** **TIME OVER** in red letters over the river.
- **Pause:** **PAUSE** in red letters over the river.

## Status bar

The status display is a small block of numbers drawn over the upper bank, near the middle of the screen:

- A small orange star above the five-digit score (e.g. **00050**).
- A clock icon above the timer (two digits, from 99).
- A small flag icon above a two-digit number that starts at **05** and drops by one after each TIME OVER, the remaining tries. A token can raise it.

[Spin Ball](Spin_Ball.md) uses the same layout of star, clock and flag icons.

## Notes

- The game is in the Wits category although it is a boat game.

## Graphics not seen in testing

The recordings never displayed 608 bytes of this game's pictures.

- **GAME OVER** ($00C760-$00C81F in pieces, 96 bytes): the letters that only this message has. **Used**: the message object is created with this animation at $A84F, which the recordings did not reach.
- **Leftover sprite tiles** ($00CA00-$00CBFF, 512 bytes): the same bytes as part of [Motor Rally](Motor_Rally.md)'s sprite sheet ($008A00), on none of this game's sprites. **Unused.**

## Technical

Runs in the [shared engine](Shared_engine.md) as sub-game 2 (module `engine10`, ROM $020000-$03FFFF).

- **An unused start.** Action 0 of the player's boat ($A027, bank $014) would wait for a count-down, or for the A button, before letting the boat go. The boat is always created in action 1, and no code sets action 0. Read from the code; not run.
- The game's music (request 2, the same song as [Bandit Racer](Bandit_Racer.md)'s) has a square-1 part that never plays: the song header points that channel at an end byte just before the part ($B9F4, bank $01C), so the music is heard on square 2 and the triangle only. See [shared engine](Shared_engine.md). Checked in the emulator in [Bandit Racer](Bandit_Racer.md), which plays the same song: the driver reads the end byte and nothing of the part after it.

*Categories: VG Pocket 50-in-1, Wits games*
