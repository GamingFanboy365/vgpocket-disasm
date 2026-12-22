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

In level 1 there are two of each picture, in two rows: five tiles on a ledge and seven tiles in the row below. A cursor made of four small corner brackets moves over the playfield. The game is apparently won by bringing matching pictures together so that they disappear. A picks up a tile and puts it down; B takes the last move back. Start does nothing. In random play no tile moved or disappeared and the score stayed at 00000. In a later test run three tiles were matched at once: they sparkled and disappeared, and the score went up from **00000** to **00300**.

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

Random play never finished level 1; play with scripted input finished levels 1 to 4 of the unmodified game. The pictures here come from earlier runs, in which the level-complete screen and levels 2-17 were reached in the emulator by changing values the game itself keeps in RAM: the count of tiles left ($068B, set to 0) and the level number ($068A, set while the level-complete screen is shown). Later levels have larger mazes of ice blocks in different shapes, with more tiles. Some of them also have light blue blocks with diagonal stripes, and some (levels 4, 5 and 9) a lavender block marked with a black up arrow, apparently a lift; the code has routines that move and draw one. Levels 13 to 17 fill most of the playfield. In every level seen the **BONUS** counter started at **1000**.

| ![Level 2](../../wiki/images/Matching_Diamonds_level_2.png) | ![Level 4, with the arrow block](../../wiki/images/Matching_Diamonds_level_4.png) | ![Level 9](../../wiki/images/Matching_Diamonds_level_9.png) |
|---|---|---|
| Level 2 | Level 4, with the arrow block | Level 9 |

| ![Level 13](../../wiki/images/Matching_Diamonds_level_13.png) | ![Level 17, the last level](../../wiki/images/Matching_Diamonds_level_17.png) |  |
|---|---|---|
| Level 13 | Level 17, the last level |  |

## Graphics not seen in testing

![PRESS START on the title screen, shown by adding the two missing drawing calls](../../wiki/images/Matching_Diamonds_unused_press_start.png)\
***PRESS START** on the title screen, shown by adding the two missing drawing calls*

![Unused pieces stored beside the board blocks: a block with an arrow, a row of digits and a third MENU label](../../wiki/images/Matching_Diamonds_unused_blocks.png)\
*Unused pieces stored beside the board blocks: a block with an arrow, a row of digits and a third **MENU** label*

12,864 bytes of the game's tiles were never displayed in testing. The game's tables and code show which of them it uses. (The ending text, the large picture and the rounded lettering once listed here have been displayed since: they belong to the ending and the level-complete screen.)

Used, but not reached in testing:

- **Pieces in the hand.** A piece that is picked up is drawn as a sprite under the cursor. The sprites of three kinds of piece were not seen (board values 1, 5 and 9; 12 tiles at $190000, $190200 and $190400).
- **Tally digits.** The large digits 1 to 4 and 6 to 8 of the level-complete tally (24 tiles in $190740-$190ADF). The tallies that were seen had only 0, 5 and 9 in them.

Unused:

- **PRESS START.** The words **PRESS** and **START** in blue letters, as two sprites (16 tiles at $191200-$1913FF). The title routine at $C251 prepares them once a second: it puts the two sprite numbers and their positions (Y $D8, X $68 and $98) into the variables of the cursor, the second over the first, but it never calls the routine that draws the cursor. Nothing appears, and the title has no text. In a copy of the ROM with the two drawing calls put in (30 bytes at file offset $19C29E), **PRESS START** appears at the bottom of the title picture.
- **A block with an arrow.** A blue ice block with a black up arrow (4 tiles at $186200-$18627F), stored among the board blocks as the block for cell value 10. No board holds a 10: the 17 boards and the unused 18th use the values 0 to 9 and 11, and the game never writes one. The lift of some levels, which looks much the same, is drawn as a sprite.
- **A row of digits.** Orange digits 0 to 9 (10 tiles in $186300-$18645F), stored beside the board blocks. The numbers of the status bar are sprites. Only the routine at $A805 copies three of these digits to the screen, and nothing calls it.
- **A third MENU label.** **MENU** in yellow letters on plain red (9 tiles in $1865C0-$1866FF), beside the normal and the highlighted **RETRY** and **MENU** buttons. The button code copies only those.
- **The ice block in the hand.** The sprite of an ice block as a picked-up piece (4 tiles at $190500-$19057F). Ice blocks cannot be picked up.
- **Background digits of the level-complete screen.** The second half of that screen holds a row of large digits 0 to 9 (tiles in $18D540-$18D97F). Nothing copies from it; the tally is drawn with sprite digits. Only 8 of these tiles count as never displayed (parts of 4, 8 and 9): the others were drawn as board blocks when the stage pictures were made by forcing this stage in place of the play stage.
- **Leftover copies.** Three tile sets end with copies of another screen's tiles that no screen uses: the ending text in the tile set of the play screen ($1869A0-$187F9F, the same bytes as $1849A0-$185F9F), title tiles in the set of the level-complete screen ($18D980-$18DFDF, the same as $18B980-$18BFDF) and ending tiles in the set of the title ($18F400-$18FF9F, the same as $185400-$185F9F). With eight single stray tiles of the same kind they are 315 tiles, 10,080 bytes.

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
- **PRESS START is prepared but never drawn.** The title routine (`ShowTitleScreen`, $C251, bank $0CE) stores the sprite numbers $30 and $31 (**PRESS** and **START**) and their positions in the cursor's variables during half of each second, but never calls the routine that draws the cursor, so the title has no text (see [Graphics not seen in testing](#graphics-not-seen-in-testing)).
- Two small routines have no caller (bank $0CD): $A44D draws sprite 9, and $A805 queues three 1 x 1 screen blocks. Called in a patched copy of the ROM, the second blanks three cells of the board.
- The board pointer table at $D5D1 lists 17 boards, one per level. The 329 bytes after the last board (file $19DEB7-$19DFFF) have no pointer to them and are never read. The first 132 of them, the size of every board, are an 18th board: the board of level 17 with 19 cells changed, leaving 12 pieces instead of 22 (three wall cells hold pieces and one is empty). The rest is zero. The board was not loaded in the emulator.
- In a test run with the score set to **99900** in RAM, a 300-point match left the display at **00200**: the score has five digits and starts again from 0 after 99999.
- `MoveIntroLetterLeft` ($AD6D) subtracts the low bytes and throws the result away (`LDA $0675 / SEC / SBC $0672 / LDA $0676` ...), so only the borrow is used.
- **The game hangs after 27 returns to the title.** `PlayLevel` ($C2F5) is called with JSR but never returns: MENU ($C4A0) and the end of the last level ($C4D0) jump straight back to the title ($C247), so each return leaves 2 bytes on the stack. Every level start copies attribute bytes into the stack page ($0180-$01BF, `DrawNametable` $E841); after 27 returns that copy overwrites a return address when the 28th game starts, and the screen stays black. Checked in the emulator by quitting with MENU 28 times.

*Categories: VG Pocket 50-in-1, Wits games*
