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

The aim is to slide the tiles into a path that lets the blue figure reach the gate at the bottom. Two people stand in the garden, and each one the figure passes on the way gives a bonus. When the figure reaches the gate, **STAGE CLEAR** adds 100 points for each unit of time left and 300 for each person, and offers **EXIT** and **NEXT STAGE**. A game has five gardens; after the last one **VICTORY** appears. When the clock reaches 000 the game ends with **GAME OVER**.

| ![GAME OVER when the time has run out](../../wiki/images/Patchn_Go_GAME_OVER.png) | ![VICTORY after the last garden](../../wiki/images/Patchn_Go_VICTORY.png) | ![STAGE CLEAR with a total 200 points too high (see Technical)](../../wiki/images/Patchn_Go_stage_clear_40500.png) |
|---|---|---|
| GAME OVER when the time has run out | VICTORY after the last garden | STAGE CLEAR with a total 200 points too high (see [Technical](#technical)) |

### The empty garden

![The empty second garden after EXIT on the fourth one](../../wiki/images/Patchn_Go_empty_board.png)\
*The empty second garden after EXIT on the fourth one*

Choosing **EXIT** after the fourth garden breaks the next game: its second garden comes up without any paths, twenty empty tiles with the figures on them and the clock running. The number that picks the garden is not reset by **EXIT**, so the game reads past its table of layouts. For a similar reason every game after the first leaves out one pair of the ten gardens. This happens on the unmodified game with the buttons alone.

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

![The eleventh layout at the start of a game, with the pointer table pointed at it in a copy of the ROM.](../../wiki/images/Patchn_Go_unused_layout_11.png)\
*The eleventh layout at the start of a game, with the pointer table pointed at it in a copy of the ROM.*

The game picks the garden's layout from ten 20-byte records through a table of ten pointers ($D5D9, bank $16E). Just before the first record, at $D5ED, is an eleventh layout in the same format that no pointer leads to. The eleventh layout loads and plays when the pointer table is pointed at it ($2DD5D9 = `ED D5 ED D5` in a copy of the ROM); its third row is a straight path across the board.

### A stage sign

![STAGE 1 drawn by the unused routine at $D29D, called from the play loop in a patched copy of the ROM.](../../wiki/images/Patchn_Go_unused_stage_sign.png)\
***STAGE 1** drawn by the unused routine at $D29D, called from the play loop in a patched copy of the ROM.*

A routine at $D29D (bank $16E) that nothing calls counts $0830 up to $18 and draws sprite frames $33 and $34 at the middle of the screen. Called from the play loop in a patched copy of the ROM, it shows **STAGE 1** for the first 24 frames of a level. The digit is always the first of the five in its list ($D77B), so it would read **STAGE 1** on every level. The unpatched game shows no such sign.

## Graphics not seen in testing

![Lettering no code draws: STAGE with the digits 1 to 5, EXIT, RETRY and two signs](../../wiki/images/Patchn_Go_unused_lettering.png)\
*Lettering no code draws: STAGE with the digits 1 to 5, EXIT, RETRY and two signs*

![Figure frames no code draws: the blue figure facing the player, and walking frames of the two people who only ever stand](../../wiki/images/Patchn_Go_unused_figures.png)\
*Figure frames no code draws: the blue figure facing the player, and walking frames of the two people who only ever stand*

About 6.5 KB of the game's tiles were never displayed in testing. The game's own tables and code show which of them it uses. (The **STAGE CLEAR** lettering once listed here is used and has been seen since: see stage 1 under [Stages](#stages).)

Used, but not reached in the recordings (**GAME OVER** and **VICTORY** have been seen since, in play with scripted input):

- **GAME OVER.** The two words in large orange letters (sprite frames 45 and 46; tiles at $2D8F40-$2D913F). The routine at $D9DA draws them, with the clock and the score, when the clock reaches 000.
- **VICTORY.** The word in the same orange letters (frame 58; tiles at $2D9920-$2D9B1F). The routine at $DABB draws it with the score when the walker reaches the gate in the last layout.
- **Two standing people.** A person with green hair in a grey coat and a person in white (frames 27 and 31; four tiles in $2D8B40-$2D8CFF). The game draws them standing on the garden until the walker passes their tile. Only part of each was ever fetched in testing.

Unused:

- **A second and third copy of garden tiles.** 83 tiles at $2D3200-$2D3D7F, in the tile set of the **STAGE CLEAR** screen, and 14 tiles at $2D5B40-$2D5D7F, in the tile set of the unused title screen. They show hedges, paths and pieces of the status bar, and every one is the same, byte for byte, as a tile of the garden's own set at $2D1000-$2D1FFF. Neither screen uses them.
- **STAGE 1 to 5, EXIT and RETRY.** The word **STAGE** and the digits 1 to 5 in blue letters, **EXIT** and **RETRY** in larger blue letters, and a small × and = sign (frames 47 to 56; tiles at $2D9140-$2D97BF). **EXIT** appears in no table. The others are listed only in two short tables of frame numbers ($D764 and $D77B) that the game never reads past their first entry, and that entry is read only by a routine nothing calls ($D29D). The **STAGE CLEAR** screen has its own **EXIT** and **NEXT STAGE** in the background.
- **More figure frames.** The blue figure facing the player, once with arms down and once with arms raised (frames 22 and 23; tiles at $2D8900-$2D8A3F), and six walking frames of the two people above (frames 26, 28 to 30, 32 and 33; tiles in $2D8AE0-$2D8DDF). The tables of walking frames ($D734-$D763) do not list them, and no other code draws them: the two people never walk.

## Stages

The game's stage table has 3 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Patchn_Go_stage_0.png) | ![Stage 1](../../wiki/images/Patchn_Go_stage_1.png) | ![Stage 2](../../wiki/images/Patchn_Go_stage_2.png) |
|---|---|---|
| Stage 0 | Stage 1 | Stage 2 |

## Technical

Program `g31_patch_n_go`, ROM $2D0000-$2DFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

A bug slows the walking figure's animation: the code that should reset its frame counter after 16 frames (at $CCF5) writes the 0 to an address in the game's own ROM instead, so the counter keeps running and the figure changes frame only every 256 frames. The second figure's counter is reset correctly.

The time bonus can come out too high: `AddClockToScore` ($D331, bank $16E) adds each clock digit (plus a bonus) to a score digit. When the sum is 10-17 it subtracts 10 and carries 1, but from 18 on it subtracts 18 and carries 2 (`CMP #$12 / SBC #$12`), which is worth 20, so the score comes out 2 points too high in that digit: 31,900 points plus 7,800 and 600 gave 40,500. In the digit the screen shows as ten-thousands the code subtracts 9 instead of 10 ($D3EA), which would add another 10,000, but a game is too short for that digit to carry. It was only seen with the score set by hand: 90000 points and a time bonus of 13200 gave **113200**.

The choice of the garden: `LevelBase` ($0866) goes up by 4 for each garden. **EXIT** does not reset it, and after **GAME OVER** and **VICTORY** it is set to 4 before the main loop ($C211) adds 4 again. With the value $14 the pointer is read from the bytes behind the table at $D5D9, which are the start of the unused eleventh layout, and leads to $0102 in the stack page.

*Categories: VG Pocket 50-in-1, Wits games*
