<!-- Generated from wiki/Smash_Ball.wiki by tools/wiki2md.py; do not edit. -->

# Smash Ball

| Smash Ball |  |
|---|---|
| **Category** | Action (slot 5 of 5) |
| **Genre** | Ball game against a computer opponent, tournament format |
| **Program** | `g22_smash_ball`, ROM $240000-$24FFFF (64 KB) |

**Smash Ball** is a ball game played against the computer on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Action category of the [boot menu](Boot_menu.md).

## Gameplay

A long light-blue table is seen in perspective on green grass, with a stadium crowd behind it. The player controls a blue rabbit who moves left and right along the grey near end of the table; the opponent, a green monkey, stands at the far end. Five pink balls sit along the near edge of the table, and up to five along the far edge; the number at the far edge changed during play. A single pink ball travels up and down the table between the two players, and in some frames the rabbit holds a ball above his head, apparently about to throw or hit it.

When a point ends, the rabbit sits dazed with stars around his head and a message in a brick-bordered box appears over the table:

- **Perfect Game !** / **Com gets a set !**
- **Perfect Game !** / **You Lose !**

"Com" apparently stands for the computer opponent. When the player wins, the box says **You win !** instead. A set ends when all ten balls lie on one side (**Perfect Game !**) or when the clock runs out; then the balls at the far edge are counted. The player wants the balls on the opponent's side. A won set gives points for the time left and 500 for each ball of the bonus.

Play with scripted input won the first match and began the second round, against another animal. After the match of the fourth round **VICTORY** appears.

![VICTORY after the fourth round (shown by setting the round and the sets by hand)](../../wiki/images/Smash_Ball_VICTORY.png)\
*VICTORY after the fourth round (shown by setting the round and the sets by hand)*

A flip-card scoreboard stands on the grass to the right of the table, showing two numbers (**0** and **0** in all frames), apparently the sets won by each side.

## Screens

- **Tournament bracket:** shown first, on a dark green background. Sixteen characters stand in a row at the bottom of a knock-out bracket that leads up to a gold trophy. The rabbit and the monkey are at the far left, paired for the first match; the others are more monkeys, brown-and-white animals (apparently foxes or cats), pink pigs and orange bears.
- **Match:** the table with the status bar above it.
- **Point lost:** the messages above in white letters in a black box with a red brick border.
- **Pause:** **GAME** and **PAUSE** in orange and white letters on the table.

## Status bar

A strip at the top of the screen, over a picture of the stadium crowd:

- **1P** and the score in eight digits (**00000000**).
- **TIME** and two digits, counting down from **60**. It starts again for each set.

## Graphics not seen in testing

![Five coloured shapes stored as sprites and as background tiles, used by nothing.](../../wiki/images/Smash_Ball_unused_shapes.png)\
*Five coloured shapes stored as sprites and as background tiles, used by nothing.*

![Each opponent holding a ball: two frames per animal that the game never selects.](../../wiki/images/Smash_Ball_unused_poses.png)\
*Each opponent holding a ball: two frames per animal that the game never selects.*

The recordings never won a set, so 14,144 bytes of pictures were never displayed. Of these the game uses 7,328 bytes and cannot show 6,816.

**Used, not reached in the recordings** (most of it was shown in the emulator, in a copy of the ROM changed so that every ball starts on the opponent's side and the player wins each set at once):

- **The later opponents** ($246400-$24757F, 3,840 bytes): the fox, the pig and the bear in all their play poses. They are the opponents of rounds 2, 3 and 4.
- **End-of-set poses** ($244C00-$244FFF and $245F80-$24607F, 1,248 bytes): the rabbit cheering after a set it wins, and the monkey after a set it loses.
- **VICTORY** ($247D80-$247F3F, 384 bytes): the word shown over the table after the last round.
- **Mountain skyline** ($240D60-$24103F, 672 bytes): the strip above the table in rounds 2 and 4, in place of the stadium crowd.
- **Messages and bonus count** ($241140-$241BDF in pieces, 1,184 bytes): the scoreboard card for a set won by the player, the letters of **You win !** and **Draw Game !**, the large digits and the line "ball × count × 500" of the bonus paid after a won set, and one piece of a ball lying at the near edge. **Draw Game !** and the ball piece were not reached in the emulator either.

**Unused:**

- **Five coloured shapes** (sprites at $247980-$247B3F, 384 bytes; the same shapes as background tiles at $241240-$24133F and $241480-$24153F, 448 bytes): an orange bar, a red corner, a green arch, a teal corner and a blue U. The sprite frames (76-80) are in none of the game's sprite tables, and no routine copies the background cells that hold them.
- **Opponents holding a ball** ($246100-$2461FF, $246780-$2467FF, $246D80-$246E7F and $247300-$2473FF, 896 bytes): two frames for each of the four opponents. They are listed only in two groups of the opponent frame table ($DCDF-$DCE6) that the drawing routine never indexes.
- **Copies in the bracket screen's set** ($2425E0-$243BDF, 5,088 bytes): the bracket screen's tile set is a copy of the match set with its first 46 tiles replaced. The rest (stadium strip, digits, message letters) is the same bytes as the match set $2000 below, and the bracket screen uses none of it.

## Notes

- The messages begin with **Perfect Game !** even when the player has lost.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Smash_Ball_stage_0.png) | ![Stage 1](../../wiki/images/Smash_Ball_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g22_smash_ball`, ROM $240000-$24FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- The kernel's trig-like tables ($E000-$E529) are linked into the game, but nothing calls the code that uses them.
- **An opponent that does not look ahead.** The routine that lets the opponent run to a rolling ball ($CC4D, bank $126) should allow for the way it will cover before the ball arrives, but multiplies the distance by a factor it has just set to 0 ($CC80). Read from the code.

*Categories: VG Pocket 50-in-1, Action games*
