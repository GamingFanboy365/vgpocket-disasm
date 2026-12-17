<!-- Generated from wiki/Matching_Diamonds.wiki by tools/wiki2md.py; do not edit. -->

# Matching Diamonds

| Matching Diamonds |  |
|---|---|
| **Category** | Wits (slot 17 of 31) |
| **Genre** | Tile-matching puzzle |
| **Program** | `g16_matching_diamonds`, ROM $180000-$19FFFF (128 KB) |

**Matching Diamonds** is a tile-matching puzzle on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md). Despite the name, the game has a Christmas theme and no diamonds were seen.

## Gameplay

The playfield is a red area with falling snowflakes, inside a frame topped with snow. In it, a small maze of blue ice blocks holds a group of square picture tiles:

- a Christmas tree;
- a snowman;
- a pink wrapped present;
- a pink stocking;
- an elf's face with a green hat;
- a red-and-green bell or holly decoration.

In level 1 there are two of each picture, in two rows: five tiles on a ledge and seven tiles in the row below. A cursor made of four small corner brackets moves over the playfield. The game is apparently won by bringing matching pictures together so that they disappear. In random play no tile moved or disappeared and the score stayed at 00000. In a later test run three tiles were matched at once: they sparkled and disappeared, and the score went up from **00000** to **00300**.

When the last tile has gone, the level-complete screen shows the score, the bonus left on the counter and their total, and the next level starts with that total as its score (for example **00950** after a bonus of **0950**) and the **BONUS** counter back at **1000**. The code counts 17 levels; after the seventeenth the ending is shown, and A then returns to the title picture.

A **BONUS** counter starts at **1000** at the start of each level and counts down by 10 at a steady rate. In one recording it reached **0000** and play went on briefly before the game returned to the title screen.

The level starts with **LEVEL 01** spelled out letter by letter in large green and purple letters, which fly into place across the empty playfield before the tiles appear.

## Screens

- **Title:** a picture in a green frame of Santa Claus and a reindeer on a snowy rooftop at night, with a few picture tiles (a tree, an acorn or pine cone, a reindeer and a snowman) in front of them. There is no text. A starts the game; Start, B and Select do nothing on this screen.
- **Level start:** **LEVEL 01** forming letter by letter over the playfield.
- **Play:** the ice-block maze with the picture tiles.
- **Level complete** (stage 3 under [Stages](#stages)): **Congratulations / Level Completed !** with **Score**, **Bonus** and **Total** on a light blue background with snowflakes, loaded at $C3D3. It waits for A, then the next level starts.
- **Ending** (stage 0 under [Stages](#stages)): a girl in a Santa outfit and a flying reindeer, with **Thank you for playing this -Happy Diamond Game-**, **Congratulate you on completing all the missions** and **- END -**. The routine at $C4A3 shows it and waits for A; the level-complete code branches there when the level counter $068A reaches $11, after the seventeenth level. In the emulator it appeared after level 17 was completed, and the title picture followed.

| ![Three tiles sparkling as they disappear (300 points)](../../wiki/images/Matching_Diamonds_match.png) | ![Level complete after level 1](../../wiki/images/Matching_Diamonds_level_complete.png) |
|---|---|
| Three tiles sparkling as they disappear (300 points) | Level complete after level 1 |

## Status bar

A panel on the left side, under a picture of Santa Claus carrying a sack:

- **SCORE** with a five-digit score (**00000**).
- **BONUS** with a four-digit count, starting at **1000**.
- **LEVEL** with the level number (**01**).
- Two buttons labelled **RETRY** and **MENU**. The playfield cursor can be moved left out of the playfield onto them, and A works the button under it:
  - **MENU** goes back to the game's title picture.
  - **RETRY** puts the cursor back at its starting place under the tiles. The **BONUS** count carried on from where it was rather than going back to **1000**. No tile had been moved in that test, so it could not be seen whether the tiles are put back as well.

A snowman stands at the bottom left corner.

## Later levels

Random play never finished level 1. The level-complete screen and levels 2-17 were reached in the emulator by changing values the game itself keeps in RAM: the count of tiles left ($068B, set to 0) and the level number ($068A, set while the level-complete screen is shown). Later levels have larger mazes of ice blocks in different shapes, with more tiles. Some of them also have light blue blocks with diagonal stripes, and some (levels 4, 5 and 9) a lavender block marked with a black up arrow, apparently a lift; the code has routines that move and draw one. Levels 13 to 17 fill most of the playfield. In every level seen the **BONUS** counter started at **1000**.

| ![Level 2](../../wiki/images/Matching_Diamonds_level_2.png) | ![Level 4, with the arrow block](../../wiki/images/Matching_Diamonds_level_4.png) | ![Level 9](../../wiki/images/Matching_Diamonds_level_9.png) |
|---|---|---|
| Level 2 | Level 4, with the arrow block | Level 9 |

| ![Level 13](../../wiki/images/Matching_Diamonds_level_13.png) | ![Level 17, the last level](../../wiki/images/Matching_Diamonds_level_17.png) |  |
|---|---|---|
| Level 13 | Level 17, the last level |  |

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*
Random play never finished a level. The ending text below was later seen on the ending screen (see [Screens](#screens)); the other items are probably also used by the level-end and ending screens.

- **Ending text**: two copies of a picture with text that is partly readable in the tile sheet: "...thank you for playing..." and "...all the missions...". Tiles at $184680 (124 tiles) and $1869A0 (99 tiles) and $187C00 (108 tiles), with smaller runs nearby.
- **Large picture**: grey picture tiles at the start of the ROM window ($180060, 68 tiles, and the runs that follow up to $181CA0), apparently another full-screen drawing.
- **Fancy lettering**: words in a large rounded font, including **Level** and **Bonus**, at $18C500 and $18CB80 (157 tiles), apparently for a level-complete or bonus screen.
- **PRESS START**: the words **PRESS START** in two styles, among the tiles at $191000. The title screen was shown in several recorded frames and never showed this text, so it may be unused, but it may also blink or appear only after a delay.

## Notes

- The game is called **Matching Diamonds** in the menu, but its pictures are Christmas objects.

## Stages

The game's stage table has 4 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Matching_Diamonds_stage_0.png) | ![Stage 1](../../wiki/images/Matching_Diamonds_stage_1.png) | ![Stage 2](../../wiki/images/Matching_Diamonds_stage_2.png) |
|---|---|---|
| Stage 0 | Stage 1 | Stage 2 |

| ![Stage 3](../../wiki/images/Matching_Diamonds_stage_3.png) |  |  |
|---|---|---|
| Stage 3 |  |  |

## Technical

Program `g16_matching_diamonds`, ROM $180000-$19FFFF. Built on the [JungleTac kernel](JungleTac_kernel.md).

- The code has an undo: after each tile move the board and score are saved ($CC04), and holding B without A while nothing is moving puts them back ($CC5F). Picking up a tile needs A held and B not held, so B is kept free for this. Read from the code; not tried in the emulator.
- The Start button handler at $C9E7 ends in a branch of length 0, so it has no effect.
- The board pointer table at $D5D1 lists 17 boards, one per level. The 329 bytes after the last board (file $19DEB7-$19DFFF) have no pointer to them and are never read. The first 132 of them, the size of every board, are an 18th board: the board of level 17 with 19 cells changed, leaving 12 pieces instead of 22 (three wall cells hold pieces and one is empty). The rest is zero. The board was not loaded in the emulator.
- In a test run with the score set to **99900** in RAM, a 300-point match left the display at **00200**: the score has five digits and starts again from 0 after 99999.
- `MoveIntroLetterLeft` ($AD6D) subtracts the low bytes and throws the result away (`LDA $0675 / SEC / SBC $0672 / LDA $0676` ...), so only the borrow is used.
- **The game hangs after 27 returns to the title.** `PlayLevel` ($C2F5) is called with JSR but never returns: MENU ($C4A0) and the end of the last level ($C4D0) jump straight back to the title ($C247), so each return leaves 2 bytes on the stack. Every level start copies attribute bytes into the stack page ($0180-$01BF, `DrawNametable` $E841); after 27 returns that copy overwrites a return address when the 28th game starts, and the screen stays black. Checked in the emulator by quitting with MENU 28 times.

*Categories: VG Pocket 50-in-1, Wits games*
