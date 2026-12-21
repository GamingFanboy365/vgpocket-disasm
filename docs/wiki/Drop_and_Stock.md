<!-- Generated from wiki/Drop_and_Stock.wiki by tools/wiki2md.py; do not edit. -->

# Drop and Stock

| Drop and Stock |  |
|---|---|
| **Category** | Wits (slot 7 of 31) |
| **Genre** | Falling-crate stacking game |
| **Program** | `g35_drop_and_stock`, ROM $310000-$31FFFF (64 KB) |

**Drop and Stock** is a falling-crate stacking game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The playing field is a narrow window, nine crates wide, showing a city skyline over a river under a purple sky. Grabbers hang from a rail along the top of the field and drop orange-and-white striped crates, which pile up from the bottom. Water with white foam fills the bottom of the field between the crates.

The player controls a small boy in a green helmet who runs and jumps along the bottom of the field and on the crates. In one frame he holds a crate above his head. Seen in testing:

- Play starts with **GO** in orange letters over the city.
- When a crate falls onto the boy he is left flattened, once with a white whirl beside him.
- **GAME OVER** appears in large orange letters while the crates are piled high and the boy lies flattened at the bottom. Play then starts again at level 01 without a title screen.

In two of the three recordings the screen stayed unchanged for the whole run after the first crate was picked up, apparently because the game was paused; no pause text is shown.

## Screens

- **Start:** the field with a few crates at the bottom and **GO** over the city.
- **Play:** the field on the left and the panel on the right.
- **Game over:** **GAME OVER** in orange letters over the field.

## Status bar

A panel to the right of the field:

- A portrait of the boy on a blue-and-white chequered background. He smiles and makes a V sign, or looks worried with his hands at his ears when the crates are piled high.
- **SCORE**: five digits; it stayed at **00000** in all recordings.
- **TIME**: three digits, counting down from **200**.
- **COMBO**: two digits, **00** throughout testing.
- **LEVEL**: **01**.
- **NEXT**: **15** throughout testing, apparently the number still needed to reach the next level.

## Unused content

- **A title screen.** The ROM holds a large picture of crates with big dark lettering across it (tiles from $310020 to about $311BA0), and, among the sprites, the word **START** in grey between two arrow heads, **◄ START ►** (tiles at $317940-$317ABF). None of these tiles was displayed in any run. The game starts directly with **GO** when chosen from the menu and goes straight back to play after **GAME OVER**. The code has a title routine at $C16B, but nothing calls it: start-up goes straight to the game, so the routine and its tables ($D78C-$D868) are never used. The tiles above are probably its graphics; the routine was not run in the emulator.
- **Songs.** Songs $28, $2A and $2C are never requested by any code, and song $29 only by the uncalled title routine, so none of the four is heard.

## Graphics not seen in testing

Random play never finished level 1, so these are candidates, not proven unused:

- **Bonus items.** A spinning disc in several frames and a hamburger, apparently items to collect (tiles at $316C00-$316D7F).
- **Level text.** Large letters N, E, X, T, L and V, apparently for a "next level" message (tiles from $316D80).
- **Fonts.** A set of grey digits 0-9 and other small grey symbols (tiles near $313E40 and $3144C0).

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Drop_and_Stock_stage_0.png) | ![Stage 1](../../wiki/images/Drop_and_Stock_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g35_drop_and_stock`, ROM $310000-$31FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- `CheckThrownCrateHitsItem` ($D244, bank $18E) has a loop with the wrong registers: it starts with `LDA #$00` where `LDX #$00` is needed, indexes `$0AE0,X` with an X it never sets, and ends with `INX / CMP #$02`, comparing A instead of X. This code was not seen running.
- Read from the code, not confirmed in the emulator: on a stack of 9 crates, pressing A empty-handed makes the cell lookup (`GetCellAtPixel`, $D64B) use row 15 of an 11-entry row table, and a crate thrown onto a 9-crate column is written outside the 81-cell grid.

*Categories: VG Pocket 50-in-1, Wits games*
