<!-- Generated from wiki/Rainbows.wiki by tools/wiki2md.py; do not edit. -->

# Rainbows

| Rainbows |  |
|---|---|
| **Category** | Wits (slot 24 of 31) |
| **Genre** | Catching game |
| **Program** | `g48_rainbows`, ROM $3E0000-$3EFFFF (64 KB) |

**Rainbows** is a catching game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The screen shows a lilac sky with light-blue clouds over a grey city skyline and a strip of dark blue sea. The player moves a brown pot with a shiny highlight left and right along the bottom of the screen.

Yellow stars fall from the top one at a time, each trailing a long, thin vertical rainbow stripe. Seen in testing:

- When the pot catches a star, a burst of orange sparkles rises from the pot and the **RAINBOW** counter goes up by one. Stars that are missed fall into the sea.
- A round lasts 60 seconds. When **TIME** reached **00** with fewer rainbows than the **ROLE** number (45), one pot disappeared from the **LIFE** display and a new round started with **RAINBOW:00** and **TIME:60**. So **ROLE** is apparently the number of stars needed to clear the round.
- The best count reached in testing was 9, so no round was ever cleared, and no game-over screen was seen.

## Screens

- **Level start:** **LEVEL1** in white letters with an orange shadow in the sky, before the first star falls. It appears again when a new round starts after a life is lost.
- **Play:** the sky, city and sea with the pot and the falling stars.

## Status bar

A dark red strip with striped borders at the bottom of the screen:

- **LIFE:** followed by one small pot per life (three at the start).
- **RAINBOW:** and the number of stars caught in this round, in two digits.
- **ROLE:** and a two-digit number (**45** in level 1), apparently the number of stars needed.
- **TIME:** and the seconds left in the round, counting down from **60**.

## Graphics not seen in testing

The ROM holds a large outlined font with whole words and digits. Some of it was never displayed in any run; since no round was cleared and no game was lost, these are candidates, not proven unused:

- **Level numbers.** Large digits **2** to **5** next to **LEVEL** and **1** (tiles at $3E5080), apparently for **LEVEL2** to **LEVEL5**, which would make five levels.
- **PAUSE** (tiles at $3E5480) and **GAMEOVER** in the same font, apparently the pause and game-over messages.
- **PASS** (tiles at about $3E57C0), apparently shown when a round is cleared.
- **VICTORY** (tiles at about $3E5D40), apparently shown after the last level.
- A set of large digits 0-9 (tiles at $3E5AC0), apparently for a score or bonus display.

## Notes

- **ROLE** in the status bar is apparently meant as a target or quota; the word does not fit that meaning in English.

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Rainbows_stage_0.png) |
|---|
| Stage 0 |

## Technical

Program `g48_rainbows`, ROM $3E0000-$3EFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

File $3E2000-$3E2DF9 is never read. It is byte for byte the same 3,578 bytes as $1A2000-$1A2DF9 in [Paddle Ball](Paddle_Ball.md). Neither game ever maps that bank, and it is not one of their stage-screen banks. It is a complete scrolling map in the kernel's map format: ten screens side by side, 163 metatiles and a palette. The game has a map record for it, but the routine that would load it ($E4BB) is never called. Read from the code; the map was not drawn in the emulator.

- **The sparkle reads one byte past its table.** The sparkle animation ($C53C, bank $1F6) steps every 5 frames and loads its sprite number from a 4-byte table at $C581 with the new step, 1-4, as the index. At step 4 the load takes the byte after the table, the opcode of the instruction at $C585. The code then resets the step and loads entry 0, so the wrong value is never drawn. Checked in the emulator.
- Ten bytes at $C6D1 (bank $1F6) hold $30-$39, the ASCII codes of the digits 0-9; nothing refers to them.

*Categories: VG Pocket 50-in-1, Wits games*
