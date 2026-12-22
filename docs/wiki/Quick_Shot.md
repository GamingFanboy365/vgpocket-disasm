<!-- Generated from wiki/Quick_Shot.wiki by tools/wiki2md.py; do not edit. -->

# Quick Shot

| Quick Shot |  |
|---|---|
| **Category** | Shooting (slot 3 of 6) |
| **Genre** | Fixed shooter |
| **Program** | `g12_quick_shot`, ROM $100000-$11FFFF (128 KB) |

**Quick Shot** is a fixed shooter on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Shooting category of the [boot menu](Boot_menu.md).

## Gameplay

A formation of 32 small winged creatures, eight across and four rows deep, hovers in a light blue sky: a row of green ones at the top, a row of red ones, and two rows of pink-and-blue ones. The player controls a small dark round shooter that moves along a strip of grass at the bottom of the screen, in front of a row of tree stumps with mushroom-cap roofs and a red flag on a pole. The formation shifts position between frames, and creatures disappear from it as they are shot; a small white star-shaped burst marks a hit.

Before play a table shows the points for each kind of creature:

- purple: **+100 POINTS**
- red: **+150 POINTS**
- green: **+200 POINTS**
- yellow: **+500 POINTS**

No yellow creature was seen in the recordings. The player starts with three lives.

The game has nine levels. Play with scripted input cleared all of them in the unmodified game, and **VICTORY** appeared. The **TOP SCORE** table then shows no level number for that game.

| ![VICTORY after level 9](../../wiki/images/Quick_Shot_victory.png) | ![The top score table after it: first place has no level number](../../wiki/images/Quick_Shot_top_score_blank_level.png) |
|---|---|
| VICTORY after level 9 | The top score table after it: first place has no level number |

## Screens

- **Title:** a cartoon red aeroplane with a smiling face and a bird of prey inside a ring, against a night sky with clouds and stars, and a menu of **START**, **SCORE** and **EXIT** in a row. Left and Right move the choice, which blinks white. A confirms it; Start does nothing on this screen (pressed on **EXIT**, the word keeps blinking and the title stays).
  - **START** begins play at once.
  - **SCORE** shows the top-score table.
  - **EXIT** blacks out the screen and returns to the game list of the console's [boot menu](Boot_menu.md).
- **Points table:** the four creatures and their point values in yellow on blue: purple **+100 POINTS**, red **+150**, green **+200** and yellow **+500**. It alternates with the title screen when no button is pressed.
- **Top score:** **TOP SCORE** in pink letters on a green-and-blue bar, with the bird of prey perched on its right end, on a black background. Below it eight places, **1ST** to **8TH**, each with a six-digit score and a level, in yellow letters with a brown shadow: **050000 LEVEL 8**, **040000 LEVEL 7**, **030000 LEVEL 6**, **025000 LEVEL 5**, **020000 LEVEL 4**, **015000 LEVEL 3**, **010000 LEVEL 2** and **005000 LEVEL 1**, then **YOUR SCORE= 000000** in orange. While the screen is being drawn, the lower rows briefly show **0** in place of the scores. With no further input the title returns after about three seconds, with **SCORE** still chosen.
- **Play:** the formation and the shooter.
- **Pause:** **pause** in lower-case white letters below the formation.
- **Game over:** **GAME OVER** in large multicoloured letters on a dark blue screen, after which the title screen returns.

| ![Points table](../../wiki/images/Quick_Shot_points.png) | ![Top score table](../../wiki/images/Quick_Shot_topscore.png) |
|---|---|
| Points table | Top score table |

## Status bar

A line of white text at the top of the play area:

- The score in six digits (e.g. **000450**).
- **LEVEL=1**.
- A small shooter icon and the lives left (e.g. **×03**).

## Graphics not seen in testing

![The unused flying saucer (sprite frame 1).](../../wiki/images/Quick_Shot_unused_saucer.png)\
*The unused flying saucer (sprite frame 1).*

The recorded runs never displayed 593 of the game's picture tiles (18,976 bytes). Each group was traced to the stage screens, sprite frames and code that could draw it.

The game draws creatures, items and barriers by copying small blocks of tiles from the second screen of the current stage. Levels 1 to 3 use stage 1, levels 4 to 6 stage 2 and levels 7 to 9 stage 3 (table at $B9CC). The recordings never cleared level 1.

**Used, but not reached in the recordings** (115 tiles, 3,680 bytes):

- **Blocks of stages 2 and 3** (42 tiles at $10E800-$10F0DF and 41 at $1112E0-$111B9F): the clock item, the white ring that a creature turns into when it is hit, the three frames of the burst, and the damaged states of the barriers of levels 4 to 6 and 7 to 9. Starting the game at level 6 and at level 7 (the level number loaded at $A9FE, file offset $1029FF, changed from 1) and playing at random drew all of them except the two clocks.
- **Blocks of stage 1** (10 tiles): the clock item ($10A840, $10A860, $10AA80, $10AAA0) and six tiles of the undamaged tree-stump barrier ($10AEC0, $10B040, $10B060, $10B1A0-$10B1FF). The clock is item kind 8, which starts a freeze timer (`CollectFreezeItem`); a shot creature leaves it for one random value in 32 (table at $AF96). The undamaged barrier is drawn from this block only when the barrier item (kind 6, `RepairBarriers`) brings a damaged barrier back to full.
- **VICTORY** in large pink letters (20 tiles at $114D60-$11501F, in the second screen of stage 5). `DrawFinalText` ($BE17) draws it on the blue screen after level 9 is cleared ($B9FF), not after every level. With the first entry of the text table pointed at that routine (file offset $103CFE: `04 BD` changed to `17 BE`), the word appeared in place of the points table.
- **Two sprites** (2 tiles at $104280-$1042BF): frame 6, the second kind of player shot, used after the shot-type item (kind 7) is collected, and frame 7, the drop of the yellow creatures. The level 6 and level 7 runs drew frame 7.

**Unused** (478 tiles, 15,296 bytes):

- **A yellow flying saucer** (4 tiles at $104080-$1040FF, sprite frame 1). Only object type 9 uses it, and the routine that creates that object ($B4C4) is never called (see [Technical](#technical)).
- **Left-overs after each stage's tile set** (474 tiles). Each stage has an 8 KB bank of background tiles, and its own tiles fill the start of it. The rest of the bank was not cleared: every tile there is an exact copy of the tile at the same place in an earlier bank, such as pieces of the title picture, the **START** / **SCORE** / **EXIT** letters and the icons of earlier stages. No stage screen holds any of these tile numbers, and the game changes the background only by copying blocks from the current stage's screens, so nothing can draw them. The ranges are $10B200-$10BE5F (stage 1, 94 tiles), $10F0E0-$10FE5F (stage 2, 103), $111BA0-$111E5F (stage 3, 22), $112CC0-$113E5F (stage 4, 141) and $115020-$115E5F (stage 5, 114).

## Notes

- The pause message is in lower case (**pause**) and in a serif font that is not used anywhere else on screen.
- In one recorded frame shortly after a new game started, the score showed as **00** and **0** with the digits between them missing.

## Stages

The game's stage table has 6 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Quick_Shot_stage_0.png) | ![Stage 1](../../wiki/images/Quick_Shot_stage_1.png) | ![Stage 2](../../wiki/images/Quick_Shot_stage_2.png) |
|---|---|---|
| Stage 0 | Stage 1 | Stage 2 |

| ![Stage 3](../../wiki/images/Quick_Shot_stage_3.png) | ![Stage 4](../../wiki/images/Quick_Shot_stage_4.png) | ![Stage 5](../../wiki/images/Quick_Shot_stage_5.png) |
|---|---|---|
| Stage 3 | Stage 4 | Stage 5 |

## Technical

![The unused bonus saucer crossing the top of the screen (top right), in a copy of the ROM patched to call the routine that launches it.](../../wiki/images/Quick_Shot_saucer_in_play.png)\
*The unused bonus saucer crossing the top of the screen (top right), in a copy of the ROM patched to call the routine that launches it.*

Program `g12_quick_shot`, ROM $100000-$11FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- **Level count.** The level number ($057E) runs from 1 to 9; when it reaches 10 the game shows its final screen ($B9FF). Each level has its own formation table, formation speed, backdrop colour and stage number.
- **No level in the score table.** After a finished game the level number is 10. The table routine ($BAB9, bank $081) looks it up in a list of ten digits ($BA85) and reads past its end, so it draws whatever tile number lies in RAM at $0296.
- **A bonus saucer that never comes.** The game holds a complete bonus saucer (object type 9) that would fly across the top of the screen about every 13 seconds and give an extra life when shot, but nothing calls the routine that launches it ($B4C4). That routine counts frames, and each time its count reaches the interval that the level set-up stores in $059F ($0C) it spawns the saucer at the left edge (X 0, Y $20). The saucer's handler ($A20A) moves it right about a pixel a frame; when a player shot hits it, it removes both, plays sound $11 and calls $A91E, which adds a life. Shown by patching the call in: in a copy of the ROM that calls $B4C4 once a frame, the saucer crossed the top of the screen in about 250 frames, twice in the first minute, and shooting it raised the lives from 3 to 4.
- **Unused sound data.** The song header at $9126 is in no pointer-table entry, so $9130-$9220 is never read; it lists two streams, and a third one follows that its count leaves out. In sounds 40-44 the first square-wave channel points at a lone end byte `$FF` placed between the song header and the stream, so each song's square-1 part ($922B, $9470, $971A, $9966) is never played. [Sea Destroyer](Sea_Destroyer.md) and [Sub Hunter](Sub_Hunter.md) have songs laid out the same way. Read from the code; the same layout was checked in Sea Destroyer, in Sub Hunter and in the [shared engine](Shared_engine.md), where the driver reads the end byte and nothing of the part after it.
- **Frame headers never loaded.** The waving flag (object type 4) steps through sprite frames 2, 3 and 4, but the game reloads a frame's header (CHR bank, palettes, hit box) only for objects whose sprite attribute has bit 3 clear, and every object except the title cursor has it set. The flag keeps frame 2's header, and the headers of frames 3 and 4 ($8087 and $80AB, bank $080) are never read. They hold the same CHR bank, palette and hit box as frame 2's, so the flag looks the same either way. Checked in the emulator: the headers are not read while the flag waves, and forcing them to load (the flag's attribute bit 3 cleared, $102CE1 = $02) changes nothing on screen.
- **Free scrolling.** Like many games on the unit, Quick Shot carries the kernel's free-scroll routine ($C355), which moves the map with the d-pad, and never calls it. The map-object spawner `SpawnMapObjects` ($D43C) only works while that mode is on, so it never runs either.

*Categories: VG Pocket 50-in-1, Shooting games*
