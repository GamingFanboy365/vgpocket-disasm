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

A full row of nine crates blinks and disappears. Two items can appear on the field: a pair of blue shoes, which makes the boy faster for 30 seconds, and a spinning disc, which gives 20 more seconds and points. Each cleared row gives back a little less time than it takes, so the discs matter. Play with scripted input finished levels 1 to 3 of the unmodified game. The crates fall faster in level 2 and again from level 6 on.

## Screens

- **Start:** the field with a few crates at the bottom and **GO** over the city.
- **Play:** the field on the left and the panel on the right.
- **Game over:** **GAME OVER** in orange letters over the field.

## Status bar

A panel to the right of the field:

- A portrait of the boy on a blue-and-white chequered background. He smiles and makes a V sign, or looks worried with his hands at his ears when the crates are piled high.
- **SCORE**: five digits.
- **TIME**: three digits, counting down from **200**.
- **COMBO**: two digits.
- **LEVEL**: **01**.
- **NEXT**: the number of rows to clear in the level: 15, 20, 30, 40 and 70 in levels 1 to 5, and 99 from level 6 on.

## Unused content

- **A title screen.** The ROM holds the pieces of a title picture (217 tiles in $310180-$311F9F) and, among the sprites, the words **DANGER** and **ZONE** in large orange letters, a sparkle and a small **START** (69 tiles in $316F80-$317ADF). None of these tiles was displayed in any run of the unpatched game, which starts directly with **GO** when chosen from the menu and goes straight back to play after **GAME OVER**. The code has a title routine at $C16C, but nothing calls it: start-up goes straight to the game, so the routine and its tables ($D78C-$D868) are never used. The routine was run in the emulator with a copy of the ROM that calls it in place of the game (file offset $31C165: `20 F7 C2` changed to `20 6C C1`). On a background of dark crate outlines, **DANGER** slides in from the right and **ZONE** from the left above it, an orange swoosh is drawn around the two words, a sparkle runs along it and **START** blinks below (see the picture under [Graphics not seen in testing](#graphics-not-seen-in-testing)). The lettering reads **ZONE** over **DANGER**, not the name the menu gives the game.
- **An item that never appears.** The code that draws an item and the code that collects it handle three item types, but the code that makes one appear (`UpdateItemAppear`, $D16E, bank $18E) picks from a random number 0-15 at $D192 and gives the shoes (type 1) for 0-4 and the disc (type 3) for both other ranges: `LDA #$03` stands at $D19E and at $D1AE. Nothing sets type 2, the hamburger; one of the two was probably meant to be `LDA #$02`. Read from the code.
- **Songs.** Songs $28, $2A and $2C are never requested by any code, and song $29 only by the uncalled title routine, so none of the four is heard.

## Graphics not seen in testing

![The unused title, shown by making the game call its title routine](../../wiki/images/Drop_and_Stock_unused_title.png)\
*The unused title, shown by making the game call its title routine*

![Sprites the game never draws: PAUSE, NEXT, LEVEL, a crate with a question mark, the hamburger, two poses of the boy and a set of digits](../../wiki/images/Drop_and_Stock_unused_sprites.png)\
*Sprites the game never draws: PAUSE, NEXT, LEVEL, a crate with a question mark, the hamburger, two poses of the boy and a set of digits*

12,192 bytes of the game's tiles were never displayed in the recordings, which never finished level 1. The game's tables and code show which of them it uses.

Used, but not reached in testing:

- **Two items.** A pair of blue shoes and a disc that spins in four frames (14 tiles at $316B80-$316D3F). An item can appear where a thrown crate lands, once enough time has passed since the last one; which of the two it is, is random.
- **A throwing pose.** The boy with a crate over his head, the first frame of the throw (9 tiles in $315E60-$315FBF).
- **The happy face.** The portrait with a happy face (9 tiles at $313E40-$313F5F), shown after a row of crates has been cleared, and the pink block with which the bottom row blinks before it is cleared (4 tiles at $3138A0 and $313920).

Unused:

- **The title.** Most of these tiles belong to the title screen that the game never shows (see [Unused content](#unused-content)): the pieces of its picture (217 tiles in $310180-$311F9F), which the title routine copies to the screen step by step, and four sprites, the words **DANGER** and **ZONE** in large orange letters, a sparkle and a small **START** (69 tiles in $316F80-$317ADF). The routine at $C16C was run in the emulator with a copy of the ROM that calls it in place of the game (the three bytes at file offset $31C165 changed from `20 F7 C2` to `20 6C C1`). On a background of dark crate outlines, with a row of crates along the bottom, **DANGER** slides in from the right and **ZONE** from the left above it; an orange swoosh is then drawn around the two words, a sparkle runs along it, and **START** blinks below. (The sparkle is what looks like arrow heads beside **START** in the tile sheet.)
- **PAUSE, NEXT and LEVEL.** **PAUSE** in white outlined letters and **NEXT** and **LEVEL** in orange letters (26 tiles in $314540-$31473F and $316DC0-$316EFF; the E and V of **LEVEL** are those of **GAME OVER**). No call draws them: the game's pause loop draws nothing, and there is no message between levels.
- **A hamburger.** A third item picture (4 tiles at $316D40-$316DBF). The code that draws an item and the code that collects it handle three item types, but the code that makes an item appear only ever chooses the shoes (type 1) or the disc (type 3): two of its three branches, at $D19E and $D1AE, both set type 3, and nothing sets type 2, the hamburger.
- **A crate with a question mark** (4 tiles at $3144C0-$31453F). No call draws it.
- **Sprite digits.** The white digits 0 to 9 as sprites (10 tiles in $314000-$31425F). They are in the table from which the letters of **READY** and **GO** are taken, but only those seven entries are ever read.
- **Two poses of the boy.** One standing and one running (11 tiles in $314AA0-$314B7F and $315160-$31523F). The first is in no table; the second is only in table entries that are never read.
- **Small leftovers.** The top right corner of the worried portrait on the screen that holds the portrait blocks (2 tiles, $313AC0 and $313B80; the game copies only the lower rows of that portrait) and two stray tiles at $313F60-$313F9F, copies of two title tiles.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Drop_and_Stock_stage_0.png) | ![Stage 1](../../wiki/images/Drop_and_Stock_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

![A column of nine crates, set up in a save state, with the boy on top.](../../wiki/images/Drop_and_Stock_9_crates_before.png)\
*A column of nine crates, set up in a save state, with the boy on top.*

![After pressing A: the crate he lifts was taken from the two-crate column at the right, which has a gap now.](../../wiki/images/Drop_and_Stock_9_crates_after.png)\
*After pressing A: the crate he lifts was taken from the two-crate column at the right, which has a gap now.*

Program `g35_drop_and_stock`, ROM $310000-$31FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- `CheckThrownCrateHitsItem` ($D244, bank $18E) has a loop with the wrong registers: it starts with `LDA #$00` where `LDX #$00` is needed, indexes `$0AE0,X` with an X it never sets, and ends with `INX / CMP #$02`, comparing A instead of X. It runs whenever an item lies on the field. X still holds the column of the item, so only an item in the two leftmost columns is really tested against the thrown crates. No harm from this was seen in play.
- **A fall speed that is never used.** `UpdateFallingCrates` ($CF7D, bank $18E) has a speed of 2 pixels a frame between the 1.5 of levels 2 and 3 and the 2.5 of level 6, apparently for levels 4 and 5. Its test looks at bit 6 of the level digit (`AND #$40`), which is never set, so levels 4 and 5 are as fast as level 3.
- **The tallest stack runs off the tables.** On a stack of 9 crates, pressing A empty-handed makes the cell lookup (`GetCellAtPixel`, $D64B) use row 15 of an 11-entry row table, and a crate thrown onto a 9-crate column is written outside the 81-cell grid. Checked in the emulator with a staircase of crates set up in a save state (the stack has to reach the top of the screen first): on a column of nine crates, the highest possible, A picks up a crate from a different column, and a crate thrown onto such a column disappears.

*Categories: VG Pocket 50-in-1, Wits games*
