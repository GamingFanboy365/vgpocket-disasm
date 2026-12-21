<!-- Generated from wiki/Earthsstarfighter.wiki by tools/wiki2md.py; do not edit. -->

# Earth'sstarfighter

| Earth'sstarfighter |  |
|---|---|
| **Category** | Shooting (slot 2 of 6) |
| **Genre** | Vertically scrolling shooter |
| **Program** | `g09_earth_sstarfighter`, ROM $080000-$0BFFFF (256 KB) |

**Earth'sstarfighter** is a vertically scrolling shooter on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Shooting category of the [boot menu](Boot_menu.md).

## Gameplay

The player flies a small white-and-purple craft with a yellow front over a scrolling jungle river: deep blue water with palm-covered islands, rocky banks, water lilies, pink lotus flowers, mossy stumps in the water, rope fences on the islands and wooden bridges and jetties.

Seen in testing:

- **Enemies** are insects: orange moths or butterflies that fly in groups, purple beetles, green beetles or bugs, and round brown beetles.
- **Target sight:** a small orange square with a yellow cross sometimes appears ahead of the player's craft, over the ground or the water. It apparently marks where a ground attack will land.
- **Item:** an orange square with the letter **R** was seen floating over the water, apparently a power-up.

The game has a two-player mode in which the players take turns: the status bar switches between **1P** and **2P**, and the message **PLAYER 1 GAME OVER** appears when the first player's lives run out, after which the second player continues. In the recordings a player starts with five lives.

## Screens

- **Title:** a dark blue sky with clouds over a white haze, two palm trees, and rope fences on a strip of grass. No title text was seen in the recorded frames.
- **Select:** pressing Start on the title opens a **SELECT** menu framed in orange stone, with four choices: **ONE PLAYER**, **TWO PLAYERS**, **TOPSCORE** and **EXIT**. Up and Down move a blue arrow.
- **Top score:** **TOPSCORE** shows a **SCORE** table of five places, **1ST** to **5TH**, in large green digits on a pink background framed by red ribbons. A button returns to the title. Without a finished game all five scores read 00000.
- **Exit:** **EXIT** returns to the console's [boot menu](Boot_menu.md).
- **Round start:** **ROUND 1** and **PLAYER 1** in brown letters over the river.
- **Play:** the scrolling river with enemies.
- **Game over:** **GAME OVER**, or **PLAYER 1 GAME OVER** / **PLAYER 2 GAME OVER** when two players take turns, in brown letters over the play area. The letters are drawn under the enemies, which can cover parts of them.

| ![SELECT menu](../../wiki/images/Earthsstarfighter_select.png) | ![Top score table](../../wiki/images/Earthsstarfighter_topscore.png) |
|---|---|
| SELECT menu | Top score table |

## Status bar

A black strip at the bottom of the screen with two lines:

- **1P** or **2P** and the current player's score in five digits (e.g. **00050**). Scores seen go up in steps of 50.
- A small craft icon and the number of lives left (e.g. **5**).

## Demonstration

Left alone on the **SELECT** menu for about 2,048 frames, the game plays a demonstration of round 1, driven by a stored input table ($E52C), then shows the top-score table and returns to the title.

![The demonstration, started from the SELECT menu.](../../wiki/images/Earthsstarfighter_demo.png)\
*The demonstration, started from the SELECT menu.*

## Later rounds

The game has four rounds (the round tables at $8F55 and $DE22 have four entries). Random play never finished round 1, so rounds 2-4 were seen by changing the starting round in a copy of the ROM (file offset $083002, $00 to $01-$03) and playing them with a controller that steers and dodges. Each round ends with a large boss; after the fourth round's boss the game returns to the top-score table.

- **Round 2:** rocky islands in deep blue water, with wire fences, a watchtower and stacks of crates and barrels. A large green creature appears in it.
- **Round 3:** a grey metal base with a large pool and rows of orange blocks.
- **Round 4:** sandy ground with palm trees, cacti, bushes and red flowers.

| ![Round 2](../../wiki/images/Earthsstarfighter_round2.png) | ![Round 2, the green creature](../../wiki/images/Earthsstarfighter_round2_boss.png) | ![Round 3](../../wiki/images/Earthsstarfighter_round3.png) |
|---|---|---|
| Round 2 | Round 2, the green creature | Round 3 |

| ![Round 4](../../wiki/images/Earthsstarfighter_round4.png) |  |  |
|---|---|---|
| Round 4 |  |  |

## Graphics not seen in testing

Random play only reached the first round, so these were listed as candidates for later rounds; much of the scenery below (fences, crates, the metal base) appears in rounds 2-4 (see above):

- Background tiles that do not match the jungle river, including what look like hut roofs, rocks and other scenery (tiles at $09A520) and pipe-like or metal structures with more foliage (tiles at $0A12E0 and $0A1C80).
- (The large digits 0-9 at $091AC0, once listed here, are the font of the top-score table, which the first recordings never opened.)
- Large insect-like sprites, bigger than any enemy seen, apparently bosses or large enemies (tiles at $0AC600 and $0AD5A0).
- The digits **3**, **4** and **5** of the brown message font (around $0AEF20), apparently for later round numbers such as **ROUND 3**.

## Notes

- The menu name **Earth'sstarfighter** runs two words together with no space.

## Technical

Program `g09_earth_sstarfighter`, ROM $080000-$0BFFFF. Unlike the other stand-alone games it is not built on the [JungleTac kernel](JungleTac_kernel.md): it has its own start-up code and main loop and keeps its variables in work RAM at $6000-$7FFF. Searching it for the kernel's routines finds only two: the routine that returns to the menu and a wait for the start of vertical blank. The title, the SELECT menu and the top-score table are "scenes" run by one routine (`RunScene`, $DE3E) from tables of four entries; entry 2 has the title's routines and is never selected.

- The sound headers 1-5 exist, but the sound request table only leads to sounds $06 and up, so they cannot be requested.
- **Intros for a fifth round.** The round-intro jump tables for both players ($E2D4 and $E3A0, bank $05F) have five entries, but the round only steps through 0-3 and back to 0, so the fifth pair of handlers ($E36A, $E436) never runs. They are the only code that uses metasprite $4E. Metasprites $48 and $49 (bank $040) are listed in the metasprite table but no object is ever given them. Read from the code; not checked in the emulator.
- **States no object reaches.** The state tables of object types 6 and 8 ($C3E0 and $C426, bank $05E) have entries for states 2, 3, 7 and 8 (type 6) and 2-8 (type 8). The spawn lists create these objects in state 0, 4 or 6, a hit sets state 9, and the handlers only step 0 to 1, 4 to 5 to 0, 6 to 5 and 9 to 13, so those entries are never used. Read from the code.
- A block of seven routines in the fixed bank ($FD5F-$FE7B, among them a 24-bit add, number formatting and one that writes to `$4034` and `$4014` with the PPU address at $3F01) has no caller, and an entry in front of the metasprite routine ($FACE) is never used. Read from the code.

*Categories: VG Pocket 50-in-1, Shooting games*
