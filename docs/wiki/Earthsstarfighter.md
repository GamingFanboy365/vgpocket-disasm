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
- **Select:** pressing Start on the title opens a **SELECT** menu framed in orange stone, with four choices: **ONE PLAYER**, **TWO PLAYERS**, **TOPSCORE** and **EXIT**. Up and Down move a blue arrow; so does Select, which also goes from **EXIT** back to the top.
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

Left alone on the **SELECT** menu for about 2,048 frames, the game plays a demonstration of round 1, driven by a stored input table ($E52C), then shows the top-score table and returns to the title. Start during the demonstration goes back to the SELECT menu.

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

About 1.4 KB of the game's tiles were never displayed in testing. The scenery and the large insects once listed here belong to rounds 2 to 4 and their bosses, and have been displayed since those rounds were played.

![The lower right of the title's off-screen half, with ac.2003 written over the fence](../../wiki/images/Earthsstarfighter_unused_title_mark.png)\
*The lower right of the title's off-screen half, with **ac.2003** written over the fence*

![The unused pale letters](../../wiki/images/Earthsstarfighter_unused_lettering.png)\
*The unused pale letters*

![The message for a fifth round](../../wiki/images/Earthsstarfighter_unused_round5.png)\
*The message for a fifth round*

Used, but not reached in testing:

- **Parts of the large green digits 3, 6 and 9** of the top-score table (six tiles at $0919A0-$0919DF, $091AC0-$091B1F and $091C20). The table draws each score from a list of four tiles per digit ($F891), and no score in testing had these digits.
- **The S of PAUSE** ($0AEEC0). Start during a round shows a blinking **PAUSE** in the brown message lettering; the other four letters are shared with other messages. Testing never paused a round. With Start pressed in round 1 in the emulator, the tile was displayed.

Unused:

- **A second half of the title screen** (17 tiles at $08C000-$08C1FF and $08C2C0-$08C2FF). The title loads two screens side by side but never scrolls, so the right-hand one is never shown. It is apparently the same picture stored with an earlier numbering of the tiles, so most of it comes out scrambled with the present tile set. What still fits are the tiles that only this screen uses: they show the rope fence and a palm trunk with **ac.2003** written over them in small black letters, apparently the end of the maker's name and the year. The tiles that would hold the start of the line now hold parts of the present picture. Two more tiles are a spare copy of the grass.
- **The 5 of ROUND 5** ($0AEF60). The game has four rounds; the message **ROUND 5** exists as a sprite picture, but the only code that draws it belongs to a fifth round that is never started.
- **Pale letters spelling PLAYER 1 GAMEOVR** (17 tiles at $0AEF80-$0AF19F): the letters P, L, A, Y, E, R, 1, G, A, M, E, O, V and R in the pale lettering of the status bar, stored just before its digits. None of the game's 79 sprite pictures uses them and the status bar code never selects them. The game shows **PLAYER 1 GAME OVER** in the brown message lettering instead.

Not pictures: three of the tiles counted ($08E000, $0AA000 and $0B2000) are each a single stray byte in an otherwise empty tile, at the start of a bank.

## Notes

- The menu name **Earth'sstarfighter** runs two words together with no space.

## Technical

![The unused intro for a fifth round, shown by pointing the round 1 entry of the intro table at the fifth handler in a copy of the ROM.](../../wiki/images/Earthsstarfighter_round_5_intro.png)\
*The unused intro for a fifth round, shown by pointing the round 1 entry of the intro table at the fifth handler in a copy of the ROM.*

![The game paused with Start: the blinking PAUSE is metasprites $48 and $49.](../../wiki/images/Earthsstarfighter_pause.png)\
*The game paused with Start: the blinking **PAUSE** is metasprites $48 and $49.*

Program `g09_earth_sstarfighter`, ROM $080000-$0BFFFF. Unlike the other stand-alone games it is not built on the [JungleTac kernel](JungleTac_kernel.md): it has its own start-up code and main loop and keeps its variables in work RAM at $6000-$7FFF. Searching it for the kernel's routines finds only two: the routine that returns to the menu and a wait for the start of vertical blank. The title, the SELECT menu and the top-score table are "scenes" run by one routine (`RunScene`, $DE3E) from tables of four entries; entry 2 has the title's routines and is never selected.

- The sound headers 1-5 exist, but the sound request table only leads to sounds $06 and up, so they cannot be requested.
- **Intros for a fifth round.** The round-intro jump tables for both players ($E2D4 and $E3A0, bank $05F) have five entries, but the round only steps through 0-3 and back to 0, so the fifth pair of handlers ($E36A, $E436) never runs. They are the only code that uses metasprite $4E. The fifth pair of handlers draws **ROUND 5** with **PLAYER 1** or **PLAYER 2**; it was seen by redirecting the round 1 entry of each table in a copy of the ROM ($0BE2D4 = `6A E3`, $0BE3A0 = `36 E4`). Metasprites $48 and $49 (bank $040) are not unused, as this article once said: they are the brown and white **PAUSE** lettering that blinks while the game is paused with Start (`DrawPauseMessage`, $E17D). No recording had paused a round.
- **States no object reaches.** The state tables of object types 6 and 8 ($C3E0 and $C426, bank $05E) have entries for states 2, 3, 7 and 8 (type 6) and 2-8 (type 8). The spawn lists create these objects in state 0, 4 or 6, a hit sets state 9, and the handlers only step 0 to 1, 4 to 5 to 0, 6 to 5 and 9 to 13, so those entries are never used. Types 7, 9, $0A and $0B have a flicker for being hit (states 11-15 of type 7, $CA5B-$CAF4; states 4 and 5 of types 9 and $0A; states 4-8 of type $0B) that nothing sets either, and the scroll routine has a downward half ($E9E1) that is never asked for. Read from the code; in the recordings the table words of these states were never read.
- A block of seven routines in the fixed bank ($FD5F-$FE7B, among them a 24-bit add, number formatting and one that writes to `$4034` and `$4014` with the PPU address at $3F01) has no caller, and an entry in front of the metasprite routine ($FACE) is never used. Read from the code.

*Categories: VG Pocket 50-in-1, Shooting games*
