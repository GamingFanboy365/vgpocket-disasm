<!-- Generated from wiki/Wake_the_Baby.wiki by tools/wiki2md.py; do not edit. -->

# Wake the Baby

| Wake the Baby |  |
|---|---|
| **Category** | Wits (slot 31 of 31) |
| **Genre** | Sliding-block puzzle |
| **Program** | `g23_wake_the_baby`, ROM $250000-$25FFFF (64 KB) |

**Wake the Baby** is a sliding-block puzzle on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The game opens with an instruction screen. Its text reads, exactly as shown:

> *Move the babies who have waken up in the yellow prams out of the nursery under the condition that the other ba-bies will not be waken up.T-he baby will cry if he waits too long.So you can ues the objects you own to make he h-appy and don't make he wake up other sleeping babies be-fore you take he out.*

Below the text are three round portraits of babies named **Alan** (orange hair), **Joy** (pink hair) and **Leon** (pale pink hair).

The nursery is a black floor in a light-blue frame with a pattern of small dots, seen from above. It is filled with prams, each two squares long and lying either across or up and down. Most are blue and hold a sleeping baby; one is yellow and holds the awake baby, who has orange hair like Alan. The yellow pram lies in the third row from the top, and the frame has a gap on the right-hand side in the same row, apparently the way out. A white pointing hand is the cursor; the pram picked up with it turns dark blue and gets green corner marks.

Seen in testing:

- Prams slide along their own length into empty squares, and the **MOVE** counter goes up by one for each move.
- The bar on the left of the screen shrinks over time and turns from blue to pink when it is low, apparently the time before the awake baby starts to cry.
- In one run the rocking horse disappeared from the column of objects, apparently because it had been used.
- When the yellow pram has been pushed out through the gap the level is done and the next one starts. In later runs with scripted input all 21 levels were solved.
- When the bar on the left has run empty, after about 200 seconds, the box **GAMEOVER** appears.

![GAMEOVER when the time bar is empty](../../wiki/images/Wake_the_Baby_time_up.png)\
*GAMEOVER when the time bar is empty*

## Screens

![The pause screen](../../wiki/images/Wake_the_Baby_pause.png)\
*The pause screen*

- **Instructions:** the text and the three portraits above, in dark blue on white inside a lilac border with small pink flowers in the corners. The text is typed out a few letters at a time. A moves on to the level start; Start, B and Select do nothing on this screen.
- **Level start:** the empty nursery with **LEVER 01** in a small white box in the middle; the portrait and object slots are still empty. The prams then appear.
- **Play:** the nursery with the panels on each side.
- **Pause:** Start pauses the game and shows **PAUSE** in dark blue letters in a white box with a blue border over the middle of the nursery; the cursor is hidden. Start again goes back to play (`DrawPauseBanner`, $C2AB). This screen was seen in a later run made to test the pause.

## Status bar

Panels on each side of the nursery:

- Top left: **LEVEL** and the level number in three orange digits (**001**).
- Left: a round portrait of the awake baby (Alan in all runs), and below it the vertical time bar.
- Top right: **MOVE** and the number of moves in three orange digits.
- Right: a column of six oval slots with objects: apparently a toy figure, a rattle, a feeding bottle, a milk bottle and a rocking horse; the sixth slot was empty in all runs.

## Later levels

The game has 21 levels. The level number is kept in $0802, counted from 0. `PlayLevels` ($C1F6) plays one level after another while time is left and the level is below 21 (`CMP #$15` at $C201), and the occupancy-map and piece-map pointer tables (at $A001 and $A56B in bank $12D) hold 21 entries each. Random play never finished level 1; play with scripted input solved all 21.

## Graphics not seen in testing

![The VICTORY box, which the game can never show](../../wiki/images/Wake_the_Baby_unused_victory.png)\
*The VICTORY box, which the game can never show*

About 2.7 KB of the game's tiles were never displayed in testing. Nearly all of them belong to later levels and other events.

Used, but not reached in testing:

- **Level numbers 02 to 21** in the level start box (sprite frames 13 to 32; 29 tiles at $255280-$2556BF). They were all displayed in the emulator in a run in which every level was counted as solved.
- **Hedges.** A dark green hedge with flowers, three squares long, lying across and up and down (frames 0 and 1; 13 tiles at $254000-$25419F). From level 2 on the nursery also holds hedges three squares long; like the pram, the piece picked up with the hand is drawn with these frames. The one lying across was displayed in the emulator in runs started at levels 2 and 3.
- **GAME OVER** in a white box (frame 4; 16 tiles at $2545E0-$2547DF), shown when the time bar runs out. The bar loses one step every ten seconds and starts with twenty, and none of the recordings lasted that long.
- **Joy's and Leon's prams** (frames 5 and 8; six tiles each at $2547E0-$25489F and $254CA0-$254D5F). The awake baby is the one chosen with Left and Right on the instruction screen, and every run kept Alan.

Unused:

- **VICTORY** in a white box (frame 7; 15 tiles at $254AC0-$254C9F). The code to show it is there (`ShowAllLevelsDone`, $C2DA), but nothing in the game leads to it. After each level the level number goes up by one, and the box is shown only when the number is then 22 or more (`CMP #$16` at $C2D0). The game stops after its 21st level, when the number is 21, so the test never passes and the game returns to the instruction screen without a word. In the emulator, a run started at the last level with the level counted as solved went straight back to the instructions; the box only appeared when the level number was set one too high.

## Notes

- The level start box reads **LEVER 01**, a misspelling of "LEVEL", while the status panel spells **LEVEL** correctly.
- The instruction text has several errors: "waken up" for "woken up", "ues" for "use", and "make he happy" and "take he out" for "him". Words are split with hyphens at odd places ("T-he", "h-appy").

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Wake_the_Baby_stage_0.png) | ![Stage 1](../../wiki/images/Wake_the_Baby_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g23_wake_the_baby`, ROM $250000-$25FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- **VICTORY can never be shown.** After each level `AdvanceLevel` adds one to the level number and shows the **VICTORY** box (`ShowAllLevelsDone`, $C2DA) only when the number is then 22 or more (`CMP #$16` at $C2D0). The game stops after its 21st level, when the number is 21, so the test never passes and the game goes back to the instruction screen without a word. The test is apparently one too high. Checked in the emulator (see [Graphics not seen in testing](#graphics-not-seen-in-testing)).

*Categories: VG Pocket 50-in-1, Wits games*
