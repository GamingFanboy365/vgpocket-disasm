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

"Com" apparently stands for the computer opponent. Both messages were seen several times; after some of them the tournament bracket was shown again and play restarted. No message for a point won by the player was seen, and the score stayed at zero.

A flip-card scoreboard stands on the grass to the right of the table, showing two numbers (**0** and **0** in all frames), apparently the sets won by each side.

## Screens

- **Tournament bracket:** shown first, on a dark green background. Sixteen characters stand in a row at the bottom of a knock-out bracket that leads up to a gold trophy. The rabbit and the monkey are at the far left, paired for the first match; the others are more monkeys, brown-and-white animals (apparently foxes or cats), pink pigs and orange bears.
- **Match:** the table with the status bar above it.
- **Point lost:** the messages above in white letters in a black box with a red brick border.
- **Pause:** **GAME** and **PAUSE** in orange and white letters on the table.

## Status bar

A strip at the top of the screen, over a picture of the stadium crowd:

- **1P** and the score in eight digits (**00000000**).
- **TIME** and two digits, counting down from **60**. The clock went back to 60 several times during a match, apparently at the start of each point.

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*
Random play never won a match, so these are candidates, not proven unused:

- **Further opponents.** Sprites of animal characters in several play poses (from $246400, sheet rows 25-29), apparently the later opponents in the bracket, who were only seen as small figures on the bracket screen.
- **Copies of the status bar and scoreboard tiles.** Grey copies of the stadium strip, the digits and the message font (tiles from $240E20 to about $243A00).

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

*Categories: VG Pocket 50-in-1, Action games*
