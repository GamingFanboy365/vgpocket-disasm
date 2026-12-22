<!-- Generated from wiki/Chuck_Holes.wiki by tools/wiki2md.py; do not edit. -->

# Chuck Holes

| Chuck Holes |  |
|---|---|
| **Category** | Wits (slot 5 of 31) |
| **Genre** | Digging puzzle game |
| **Program** | `g26_chuck_holes`, ROM $280000-$28FFFF (64 KB) |

**Chuck Holes** is a digging puzzle game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The level is a single screen framed by light blue blocks. Across the upper part runs a thick band of green earth with four blue crystals resting on top of it. Below it is a corridor where the player starts, and a red ball lies next to the starting point. The lower part is a set of U-shaped block walls filled with brown brick, holding a further blue crystal and a treasure chest.

The player is a small yellow-haired figure. **READY** and then **GO** appear next to him at the start of each try. Seen in testing:

- The player digs through the green earth, leaving a black tunnel behind him.
- When a tunnel is dug under a crystal, the crystal falls down it; one frame shows a crystal that has dropped through the tunnel to the corridor below.
- Several tries ended with the player standing in a tunnel under a crystal, followed by a white puff or a spark at that spot and the loss of a life, so a falling crystal apparently crushes the player.
- A clock starts at 30 and counts down.
- When the last life is lost, **GAME OVER** appears in a framed box over the level.

The game has ten levels. When one is finished **PASS** appears in a framed box, and **END** after the tenth. Play with scripted input finished level 1; later levels were seen by patching the starting level (see [Later levels](#later-levels)).

![END after the last level (shown by setting the level and the level-done flag by hand)](../../wiki/images/Chuck_Holes_END.png)\
*END after the last level (shown by setting the level and the level-done flag by hand)*

## Screens

![The pause screen](../../wiki/images/Chuck_Holes_pause.png)\
*The pause screen*

- **Title:** two round characters in green and pink caps inside a brick frame, one with a star and one with zigzag lines above its head, and a box reading **GAME START** with a pointing hand. The words **GAME START** blink between green and red. It is the only choice: the direction buttons change nothing, A starts the game, and Start, B and Select do nothing.
- **Level start:** the level with **READY**, then **GO**, in red letters beside the player.
- **Play:** the level and the status bar. After a life is lost the level is redrawn, and several frames show it partly drawn, with the rest of the screen black.
- **Game over:** **GAME OVER** in red letters in a framed box over the level.
- **Pause:** Start pauses the game. **PAUSE** appears in red letters in the middle of the level, and the clock stops. This screen was seen in a later run made to test the pause.

## Status bar

A framed strip at the top of the screen:

- On the left, one yellow head for each remaining life (three at the start).
- **LEVEL** and the level number in two digits (**01**).
- A smiling face and the score in four digits (**0000**).
- A clock and the time left in two digits (from **30**).

## Later levels

The level counter ($057C) runs from 1 to 10; after a level is cleared the code checks whether it has passed 10. Random play never finished level 1, so the pictures of levels 2-9 were made by changing the starting level in a copy of the ROM (file offset $286053, $01 to $02-$09). Later levels bring keys, chests, doors and more creatures:

| ![Level 2](../../wiki/images/Chuck_Holes_level_2.png) | ![Level 3](../../wiki/images/Chuck_Holes_level_3.png) | ![Level 4](../../wiki/images/Chuck_Holes_level_4.png) |
|---|---|---|
| Level 2 | Level 3 | Level 4 |

| ![Level 5](../../wiki/images/Chuck_Holes_level_5.png) | ![Level 6](../../wiki/images/Chuck_Holes_level_6.png) | ![Level 7](../../wiki/images/Chuck_Holes_level_7.png) |
|---|---|---|
| Level 5 | Level 6 | Level 7 |

| ![Level 8](../../wiki/images/Chuck_Holes_level_8.png) | ![Level 9](../../wiki/images/Chuck_Holes_level_9.png) |  |
|---|---|---|
| Level 8 | Level 9 |  |

## Graphics not seen in testing

![PASS, GAME OVER and END as sprites, which the game never draws](../../wiki/images/Chuck_Holes_unused_lettering.png)\
*PASS, GAME OVER and END as sprites, which the game never draws*

About 2.1 KB of the game's tiles were never displayed in testing. The keys, chests and creatures once listed here belong to later levels and have been displayed since.

Used, but not reached in testing:

- **PASS** and **END** in framed boxes like the **GAME OVER** box (background tiles at $28AA00-$28AADF and $28AD80-$28AE5F). The game copies **PASS** to the middle of the screen when a level is finished, and **END** after the last level (level 10). No recording finished a level; **PASS** was seen in a later run that finished level 1, **END** with the level-done flag of level 10 set by hand.
- **A puff and a spark** (sprite frames 22, 23, 34 and 35; tiles in $284D00-$284DDF and $285280-$28535F), the two frames a creature shows when a falling crystal, ball or nut hits it: one pair for the flying insect, one for the green creatures.
- **A rolling red ball** and **a rolling brown nut** (frames 36 and 37; tiles at $285380-$28547F). The red ball and the nut lie in the level as background blocks and turn into these sprites when they start to fall; only the blue crystal was seen falling.

Unused:

- **PASS, GAME OVER and END as sprites** in the red lettering of **READY** and **PAUSE** (34 tiles at $285800-$285C3F). The sprite frame table has no frame made of them. The game shows all three messages as background boxes instead.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Chuck_Holes_stage_0.png) | ![Stage 1](../../wiki/images/Chuck_Holes_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g26_chuck_holes`, ROM $280000-$28FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- **Pause.** The pause routine (`HandlePause`, $E8E7) checks for Start, and at $E8F6 calls a routine at $A520 that places an object of type $0A at X $80, Y $88, which is where **PAUSE** appears.
- **A third music channel that never plays.** The song header at $97C5 (bank $140) has three channel entries, but its channel count allows only two, so the third channel's track ($98E9-$9976) is never played.
- **Level-grid slots.** Each level grid is stored in a 240-byte slot, but only $E8 (232) bytes are copied into RAM, so the last 8 bytes of every slot are never read.
- **Unused library code.** The game carries a free-scroll routine ($D11C) and a decimal conversion routine with its 10000/1000/100/10/1 table (file $28E450-$28E820) that nothing calls.

*Categories: VG Pocket 50-in-1, Wits games*
