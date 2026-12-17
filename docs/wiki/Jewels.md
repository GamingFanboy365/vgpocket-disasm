<!-- Generated from wiki/Jewels.wiki by tools/wiki2md.py; do not edit. -->

# Jewels

| Jewels |  |
|---|---|
| **Category** | Wits (slot 16 of 31) |
| **Genre** | Falling-jewel puzzle game |
| **Program** | `g41_jewels`, ROM $370000-$37FFFF (64 KB) |

**Jewels** is a falling-jewel puzzle game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

A tall well, six jewels wide, stands in front of a dark green panel with a curling plant pattern. Behind it are a blue sky with clouds and large dark carved stone heads on the left and right.

Columns of three jewels fall into the well one at a time; the next column is shown to the left of the well. Each jewel sits in a small square box. Six kinds were seen: an orange triangle, a light blue circle, a red round stone, a purple square, a cream diamond and a green round stone. Seen in testing:

- The order of the jewels within a falling column changes, apparently when the player presses a button.
- Jewels disappear when several of the same kind line up, and **JEWELRY** goes up by the number removed. The score rose by 100 per jewel in testing (**00003** jewels gave **0000300**, **00008** gave **0001000**).
- When the stack reached the top, the well filled with orange tiles, **GAME OVER** appeared across it, and a new game started with an empty well.

The same game appears as *Jewel Master* on the *25 Games* plug-and-play unit. That description has pieces of three jewels drop into the playfield, three matching jewels in a row (across, down or diagonally) are removed, the stack grows with every piece that does not match, and the game ends when it reaches the top; any button changes the order of the jewels and pressing down drops the piece. Every 80 jewels matched advance the level and give a bomb piece that removes all jewels of the kind it lands on.[^pp25] No bomb piece was seen in random play; it was seen later with a patched copy of the game (see [Later levels](#later-levels)).

## Screens

- **Title:** the sea with six stone heads standing along the shore under a blue sky, and **HI SCORE** and **0000000** above them. The game's name is not shown. A starts the game; Start, B and Select do nothing on this screen.
- **Play:** the well with the stone heads and the score panel.
- **Game over:** the well filled with orange tiles bearing a dark swirl, and **GAME OVER** in letters of different colours.
- **Pause:** **pause** in small white lower-case letters in the well.

## Status bar

A dark green panel with an orange frame to the right of the well:

- **SCORE** and the score in seven digits.
- **JEWELRY** and the number of jewels removed, in five digits.
- **LEVEL** and the level in three digits (**001**).

## Later levels

Every 80 jewels removed, the game raises the level (`AdvanceLevel`, $B347) and makes the next piece a bomb (kind 7). Each match also shows the points it gave as small digits beside the well.

Random play never left level 1, so the pictures below were made with a copy of the game patched to raise the level every 3 jewels instead of every 80 (the `CMP #$50` at $B325, file offset $37B326, changed to 3). With it, runs reached level 89. What they show:

- **Backdrop colour.** The sky behind the stone heads changes with the level: red, blue, green and orange in turn, chosen by the level number modulo 4 from a table at $B3A3 ($16, $11, $19, $27). Level 1 is blue; level 4 is red, level 7 orange, level 30 green.
- **Bomb pieces.** A column of orange tiles with a dark swirl, the same tiles that fill the well at game over, falls in place of the next column of jewels.
- **Points.** Small black digits such as **00700** appear for a moment to the right of the well after a match.
- **Speed.** The fall delay comes from a table at $B398 for levels 1-9 and is 2 from level 10 on, so the pieces fall faster up to level 10.

In one of the runs, some frames at higher levels show broken tiles over the sky and the score panel.

| ![Level 11, orange sky, with the points for a match](../../wiki/images/Jewels_level_11.png) | ![Level 36, red sky](../../wiki/images/Jewels_level_36.png) | ![A bomb piece falling at level 58, green sky](../../wiki/images/Jewels_bomb_piece.png) |
|---|---|---|
| Level 11, orange sky, with the points for a match | Level 36, red sky | A bomb piece falling at level 58, green sky |

## Graphics not seen in testing

Random play never left level 1, so these are candidates, not proven unused:

- A large set of light grey picture tiles followed by box and frame pieces in the style of the jewel boxes (tiles from $376140 to about $377400). These lie in bank $1BB ($8000-$917E, file $376000-$37717D), which no code selects and the PPU never fetched in any recording. The bank is a byte-for-byte copy of $374000-$37517D (bank $1BA).
- The word **START** in the style of the score digits (sprite tiles at $378002-$37813F, bank $1BC), just before the two sets of digits 0-9 that the score uses. The PPU fetched the digits but never the START tiles; the title screen seen in testing showed only the high score.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Jewels_stage_0.png) | ![Stage 1](../../wiki/images/Jewels_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g41_jewels`, ROM $370000-$37FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- The sound headers 1-5 exist, but the sound request table only leads to sounds $06 and up, so they cannot be requested.
- A free-scroll routine at $D4C6, which would scroll the map with the d-pad, is never called.

*Categories: VG Pocket 50-in-1, Wits games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
