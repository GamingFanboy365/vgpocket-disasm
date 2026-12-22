<!-- Generated from wiki/Sub_Hunter.wiki by tools/wiki2md.py; do not edit. -->

# Sub Hunter

| Sub Hunter |  |
|---|---|
| **Category** | Shooting (slot 6 of 6) |
| **Genre** | Two-board submarine hunting game against the computer |
| **Program** | `g49_sub_hunter`, ROM $3F0000-$3FFFFF (64 KB) |

**Sub Hunter** is a two-board submarine hunting game played against the computer on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Shooting category of the [boot menu](Boot_menu.md). Its play screen is headed **SUBMARINE WAR**.

## Gameplay

The play screen has two square boards of light-blue water with a fine grid, framed by yellow pipes:

- The left board belongs to the player. Four blue submarines, seen from above, are placed on it one at a time, lying either across or upright. Each new submarine appears at the same spot, so the one before must be moved away before the next can be placed. A on a submarine that is already placed picks it up again.
- The right board belongs to the computer. While the player places submarines, a dark blue box in its middle lists four submarines of different lengths: one long, two medium and one short. A red square cross-hair moves over this board. During the battle the box is gone, and in level 1 the board shows small islands with palm trees and sandbanks.

Below the boards are a red **PLAYER** sign on the left and a dark red **COM** sign on the right. On the player's turn **PLAYER** is lit and **COM** dim; on the computer's turn **COM** lights up and **PLAYER** dims.

In the three random runs the game stayed in the placing phase. A later run with chosen inputs (nothing in the ROM or RAM was changed) reached the battle. It starts when all four submarines are placed and A is pressed. Seen in that run:

- The player aims the cross-hair at the computer's board and fires. A miss leaves a ring marker (white rings on a dark blue square); a hit shows a flame. A shot at an island or at a cell that has already been hit is accepted too.
- The computer fired only after the player had missed. Its misses leave the same ring markers on the player's board, and the cells of the player's submarines that it hits turn red.
- The four bars in the header stand for the player's submarines, and they turn red as the submarines are hit.
- Sunk computer submarines are shown on its board as dark olive submarines.
- The two-digit number in the capsule between the signs rose during the battle (**02**, **10**, **17**); what it counts was not established.
- When all the computer's submarines are sunk, **MISSION** and **PASS** appear and the next level begins with placing (see [Later levels](#later-levels)).
- When all 12 cells of the player's submarines are hit, the player's submarines are shown dark, **GAME OVER** appears, and the game returns to the title screen.

| ![The battle: a hit (flame) and misses (ring markers) on the computer's board](../../wiki/images/Sub_Hunter_battle.png) | ![The computer's turn: COM lit, hit cells red, two header bars red](../../wiki/images/Sub_Hunter_com_turn.png) | ![GAME OVER, with the player's submarines shown dark](../../wiki/images/Sub_Hunter_game_over.png) |
|---|---|---|
| The battle: a hit (flame) and misses (ring markers) on the computer's board | The computer's turn: COM lit, hit cells red, two header bars red | GAME OVER, with the player's submarines shown dark |

## Screens

- **Title:** a picture in a frame of blue grid lines: a palm tree on a small island at night, with three white gulls and a purple sea. It has no text. A starts the game; Start, B and Select do nothing on this screen.
- **Play:** the header with **SUBMARINE WAR**, the two boards, and the **PLAYER** and **COM** signs.
- **Mission pass:** **MISSION** and **PASS** in white letters on dark bars across the middle of the boards, after levels 1-4.
- **Mission complete:** **MISSION** and **COMPLETE** in the same style, after level 5; then the title screen.
- **Game over:** **GAME OVER** in the same style across the player's board.

## Status bar

The header across the top of the play screen holds:

- **SUBMARINE WAR** in yellow letters.
- A round target of black and white rings with a red centre, which changes from frame to frame.
- **LEVEL** with a small arrow and the level number (**1**).
- Four blue bars of decreasing length, stacked like the submarine list. They stand for the player's submarines and turn red as these are hit.

Between the **PLAYER** and **COM** signs at the bottom, a capsule-shaped display shows a two-digit number. It reads **00** during placing and rose during the battle; what it counts was not established.

## Later levels

The game has five levels. After each of levels 1-4 **MISSION PASS** is shown and the next level starts with placing; levels 4 and 5 have no islands on the computer's board. After level 5 **MISSION COMPLETE** is shown, and then the title screen.

| ![MISSION PASS after level 1, with the computer's sunk submarines shown](../../wiki/images/Sub_Hunter_mission_pass.png) | ![MISSION COMPLETE after level 5](../../wiki/images/Sub_Hunter_mission_complete.png) |
|---|---|
| MISSION PASS after level 1, with the computer's sunk submarines shown | MISSION COMPLETE after level 5 |

## Graphics not seen in testing

About 0.4 KB of the game's tiles were never displayed in testing. The result banners, turn signs, splashes and submarine pieces once listed here have all been displayed since the battle was played through.

![The three obstacle pictures; the game only ever places the island and the rock](../../wiki/images/Sub_Hunter_unused_obstacle.png)\
*The three obstacle pictures; the game only ever places the island and the rock*

Used, but not reached in testing:

- **Four tiles of the smallest submarine** ($3F2EC0, $3F2FA0, $3F2FE0 and $3F30E0). They belong to pictures that only come up in particular cases: the two-square submarine placed upright, the same submarine upright with its first square hit, and the lying one with only its first square hit.

Unused:

- **A third obstacle** (three tiles at $3F38E0 and $3F39C0-$3F39FF): a dark blue swirl, apparently a whirlpool, stored next to the palm island and the orange rock. The code that scatters obstacles over the computer's board only ever picks the island or the rock.
- **The last frame of the splash and of the explosion** (five sprite tiles at $3F4080 and $3F4200-$3F427F): the widest ring and the last burst. Both animations list six frames, but their length is given as five, and the object is removed at the end of the fifth.

## Notes

- The game is called **Sub Hunter** in this collection, but its play screen reads **SUBMARINE WAR**.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Sub_Hunter_stage_0.png) | ![Stage 1](../../wiki/images/Sub_Hunter_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g49_sub_hunter`, ROM $3F0000-$3FFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- **Start of the battle.** `CheckAllSubsPlaced` ($A8F7) lets the battle begin when A is pressed after all four submarines have been placed.
- **Random cells 16-31 never chosen.** `PlaceComSubsRandomly` ($B5FB) and `MarkRandomComCells` (bank $1FD) take a random cell as `RandomSeed AND #$2F` and retry while it is $31 or more. The mask clears bit 4, so cells 16-31 can never be the random cell, and the retry can never trigger; `AND #$3F` (0-63, retried above 48) fits the test.
- **Code with no caller.** A free-scroll routine ($C11D), three hit-test loops of the kernel's collision library ($C7AB, $C841 and $C8A5) and a decimal conversion routine with its 10000/1000/100/10/1 table ($E450-$E8FE) are never called. The loop at $C7AB starts its index at 15 and stops when it reaches 15 again after `INY`, so it would run through all 256 values if it were ever called.
- **"Clear both" routines that clear one axis twice.** Next to `StopObjectY`/`StopObjectX` and `ClearObjectAccelY`/`ClearObjectAccelX` there are two three-instruction routines ($EC5D and $EC7C) that call the Y routine twice. Neither is called.

- **The computer cannot miss too often.** `TakeComShot` ($A9E7) counts the computer's misses in a row in $05C7 and resets the count only on a hit ($AA38). When the count reaches the level's limit $05CF (4 in level 1, 3 in levels 2-5, set at $AE1E-$AE6E), an empty cell is rejected and the routine picks again until it finds a submarine cell, so the computer misses at most 3 times in a row in level 1 and 2 times in later levels.
- **A music stream that is never played.** For sounds $28-$2C the first square-wave channel of the song header ($9925, bank $1FB) points at a lone end byte `$FF` placed between the header and the stream, so the square-1 part ($9930-$99F6) never plays; [Sea Destroyer](Sea_Destroyer.md) and [Quick Shot](Quick_Shot.md) have the same layout. Checked by running the song through the driver: as stored, the square-1 channel reads only the end byte; with the header pointer moved to the stream ($9927 changed to $9930) the part plays and loops with square 2 at frame 1,580.
- **The cell search can look one entry too far.** When the battle starts, `MarkPlacedSubsOnBoard` ($AA71, bank $1FD) looks up each submarine's position in the table of the 49 board cells ($B82D). The loop gives up only when its index reaches 50 (`CMP #$32` at $AB2B), so a position that matched no cell would also be compared with a 50th pair at $B88F. Those bytes begin a second cell table that nothing refers to (49 pairs at $B88F-$B8F0, the same grid moved 16 pixels down and right). A placed submarine always stands on a cell, so the search ends earlier, and no recording read the extra pair. Read from the code; not forced in the emulator.
- **A second pause sign.** Entry 5 of the object table ($A001, bank $1FD) is a complete object that rises a pixel a frame, waits while the game is paused and then removes itself ($A301-$A30A on). It works like the pause sign of [Lawn Gems](Lawn_Gems.md) and nothing creates it. Read from the code; not run.

*Categories: VG Pocket 50-in-1, Shooting games*
