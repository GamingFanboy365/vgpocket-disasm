<!-- Generated from wiki/Paddle_Ball.wiki by tools/wiki2md.py; do not edit. -->

# Paddle Ball

| Paddle Ball |  |
|---|---|
| **Category** | Wits (slot 19 of 31) |
| **Genre** | Ball sorting game |
| **Program** | `g17_paddle_ball`, ROM $1A0000-$1BFFFF (128 KB) |

**Paddle Ball** is a ball sorting game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

A dark green can at the top left of the screen lets out small coloured balls (red, pink and green) into a black pipe. The pipe runs right, then down to a junction, where it splits into three pipes that lead down to three bottles standing on the ground: a red one on the left, a pink one in the middle and a green one on the right.

At the junction sits a short orange paddle. It was seen upright and tilted to either side, and apparently decides which of the three pipes a ball goes into. The aim is apparently to send each ball into the bottle of its own colour. Several balls are in the pipes at the same time.

The background is a blue sky with clouds, green bushes and blocks of hedge, and a strip of yellow-brown ground at the bottom.

## Screens

- **Play:** the pipes, can and bottles. No title screen was seen; every recording started on the playfield.
- **Pause:** **Pause** in large orange letters with a serif, over the pipes. While paused, the balls and the paddle are hidden, the **Task** label disappears and the counter box is empty. One recording was paused for its whole length.

## Status bar

At the top right, over the sky:

- **Task 17**, in purple and orange letters. It read 17 in every recording, from the first frame on.
- Below it, a two-digit number in a red-bordered white box. During play it went up and down (00, 04, 01, 00, 06, 02); what it counts was not determined.

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*

- **END**: the word **END** in two styles of large serif letters, around $1A48E0, next to the **Task** and **Pause** lettering. It apparently belongs to an ending or game-over screen that was not reached.
- **Other backgrounds**: about 1,900 tiles of scenery that was never shown, from $1AA020 (251 tiles) to $1B6BE0 (157 tiles), including a run of 669 tiles at $1B0BE0. They include clouds, ground, leaves and more bottles and jars of other shapes, in the same layout as the background that was shown. Apparently they are the backgrounds for other tasks.

## Notes

- All three recordings show **Task 17** from the start, not a low number. Whether the game always starts there, or the task can be chosen, was not seen.

## Stages

The game's stage table has 8 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Paddle_Ball_stage_0.png) | ![Stage 1](../../wiki/images/Paddle_Ball_stage_1.png) | ![Stage 2](../../wiki/images/Paddle_Ball_stage_2.png) |
|---|---|---|
| Stage 0 | Stage 1 | Stage 2 |

| ![Stage 3](../../wiki/images/Paddle_Ball_stage_3.png) | ![Stage 4](../../wiki/images/Paddle_Ball_stage_4.png) | ![Stage 5](../../wiki/images/Paddle_Ball_stage_5.png) |
|---|---|---|
| Stage 3 | Stage 4 | Stage 5 |

| ![Stage 6](../../wiki/images/Paddle_Ball_stage_6.png) | ![Stage 7](../../wiki/images/Paddle_Ball_stage_7.png) |  |
|---|---|---|
| Stage 6 | Stage 7 |  |

## Technical

Program `g17_paddle_ball`, ROM $1A0000-$1BFFFF. Built on the [JungleTac kernel](JungleTac_kernel.md).

### Data that nothing reads

- **Ball paths 1-3.** The ball path tables at $D9B5 and $D9BD have four entries each, but their index $0617 is only ever set to 0 (at $C53E). Paths 1-3 and their data ($D9D9-$DA4F) are never used.
- **A map shared with Rainbows.** File $1A2000-$1A2DF9 is byte for byte the same as $3E2000-$3E2DF9 in [Rainbows](Rainbows.md) (3,578 bytes). Neither game ever maps that bank, and it is not one of their stage-screen banks. It is a complete scrolling map in the kernel's map format (ten screens side by side, 163 metatiles and a palette); the routine that would load it ($E4BB) is never called.
- **Library tables.** The kernel's trig-like tables at $DA86-$DFE8 are linked into the game, but nothing calls the code that uses them.
- **The game crashes after 19 completed games.** After the eighth task, `ShowTaskBanner` ($D886) starts the next game with JSR `GameMain` ($D8B6) and never returns, so each completed game leaves 6 bytes on the stack. Every level start copies attribute bytes to $0140-$017F in the stack page (`DrawNametable`); when the 20th game starts the copy overwrites a return address, the program runs into BRK and the screen stays black. Checked in the emulator with a copy of the ROM patched so that each task ends after one ball and always counts as done.
- **A screen loop with no caller.** A routine at $C621 (bank $0DE) loads stage 0 and waits in a frame loop for the A button; on the press it draws an 8 x 2 tile block and returns. Nothing calls it, and it is the only caller of the kernel's screen block routine ($E986) in this game. Read from the code; not run in the emulator.

*Categories: VG Pocket 50-in-1, Wits games*
