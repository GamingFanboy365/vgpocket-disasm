<!-- Generated from wiki/Patchn_Go.wiki by tools/wiki2md.py; do not edit. -->

# Patch'n Go

| Patch'n Go |  |
|---|---|
| **Category** | Wits (slot 21 of 31) |
| **Genre** | Sliding-tile path puzzle |
| **Program** | `g31_patch_n_go`, ROM $2D0000-$2DFFFF (64 KB) |

**Patch'n Go** is a sliding-tile puzzle game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The screen shows a garden seen from above, in front of a large building at night with rows of lit windows. A gateway with a round orange emblem above it leads out of the building at the top of the garden, and a gate at the bottom opens onto a street with a zebra crossing. Trees line both sides.

The garden is a grid of five by four square tiles. Each tile shows a piece of dark red path between green hedges: straight pieces, bends, T-junctions and crossings. One place in the grid is empty and grey. The empty place moves between frames, so the tiles apparently slide into it, as in a sliding puzzle. A white pointing glove, apparently the player's cursor, appears on the tiles and in the empty place.

Seen in testing:

- A small figure in blue comes out of the gateway at the top and walks along the paths.
- A figure in a grey coat and hat also walks about the paths. In one frame it stands right next to the blue figure.
- The number next to the clock counts down from 149.

From this, the aim is apparently to slide the tiles into a path that lets the blue figure reach the gate at the bottom, while avoiding the grey figure. The score stayed at 000000 in all runs, and no run reached the end of the time.

## Screens

- **Start:** the game opens directly on the garden. No title screen is shown; an unused one is described [below](#unused-content).
- **Play:** the garden, the building and the status bar.
- **Pause:** **PAUSE** in blue letters over the garden.

## Status bar

Two framed boxes at the bottom of the screen, on either side of the zebra crossing:

- Left: a clock and the time left in three digits (e.g. **131**).
- Right: the score in six digits (**000000**).

## Unused content

### Title screen

![The unused title screen, shown by calling the routine at $D504 when the game starts](../../wiki/images/Patchn_Go_unused_title.png)\
*The unused title screen, shown by calling the routine at $D504 when the game starts*

Stage 2 of the stage table is a complete title screen: large orange letters reading **BUY DRUG** on a starry purple sky, with green creatures in the letters, and a small **START** below that blinks. The name is different from the one in the menu, *Patch'n Go*.

The routine that loads this stage starts at $D504, right after an RTS. It sets the stage to 2, maps bank 5 and loads the palettes, in the same order and with the same values as the routines that load stage 0 ($C306) and stage 1 ($D2CE). Unlike those two, nothing in the game's 64 KB refers to $D504: there is no JSR or JMP to it and no address word for it, so the screen is never shown.

To see it, change the `JSR $C306` at file offset $2DC209 (bytes `20 06 C3`) to `JSR $D504` (`20 04 D5`). The game then starts on this screen and stays on it, with START blinking; pressing no buttons, it did not move on to the garden within 2,400 frames in testing.

### An eleventh grid layout

The game picks the garden's layout from ten 20-byte records through a table of ten pointers ($D5D9, bank $16E). Just before the first record, at $D5ED, is an eleventh layout in the same format that no pointer leads to. It was not loaded in the emulator.

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*
Random play never finished a stage, so these are candidates, not proven unused:

- **Stage-end text.** Large lettering for an end-of-stage tally (tiles at $2D2020-$2D2FFF): **STAGE CLEAR**, **TIME**, **100**, **BONUS**, **EXIT** and **NEXT STAGE**. Stage 1 in the [Stages](#stages) section draws this screen. The code loads that stage in the routine at $D2CE, which the play code calls (at $D1EF) when a check on $0808 fails, apparently at the end of a stage, so the screen is used; random play just never got that far.
- **More text.** Words in a second lettering style, among them **STAGE**, **VICTORY** and apparently **EXIT**, with digits (tiles at $2D2C00-$2D33FF and $2D9000-$2D9BFF).
- **Other garden tiles.** A further set of hedge and path tiles, some with checked borders (tiles at $2D3400-$2D3FFF), apparently for another stage.
- **Small sprites.** Small figures, some with raised arms, and mushroom-shaped figures (tiles around $2D8800-$2D8FFF).

## Stages

The game's stage table has 3 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Patchn_Go_stage_0.png) | ![Stage 1](../../wiki/images/Patchn_Go_stage_1.png) | ![Stage 2](../../wiki/images/Patchn_Go_stage_2.png) |
|---|---|---|
| Stage 0 | Stage 1 | Stage 2 |

## Technical

Program `g31_patch_n_go`, ROM $2D0000-$2DFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

A bug slows the walking figure's animation: the code that should reset its frame counter after 16 frames (at $CCF5) writes the 0 to an address in the game's own ROM instead, so the counter keeps running and the figure changes frame only every 256 frames. The second figure's counter is reset correctly.

The time bonus can come out too high: `AddClockToScore` ($D331, bank $16E) adds each clock digit (plus a bonus) to a score digit. When the sum is 10-17 it subtracts 10 and carries 1, but from 18 on it subtracts 18 and carries 2 (`CMP #$12 / SBC #$12`), which is worth 20, so the score comes out 2 points too high in that digit. In the digit the screen shows as ten-thousands the code subtracts 9 instead of 10 ($D3EA), so the total also comes out 10,000 too high when that digit carries: with 90000 points and a time bonus of 13200, **STAGE CLEAR** showed a total of **113200**.

*Categories: VG Pocket 50-in-1, Wits games*
