<!-- Generated from wiki/Road_Race.wiki by tools/wiki2md.py; do not edit. -->

# Road Race

| Road Race |  |
|---|---|
| **Category** | Racing (slot 4 of 4) |
| **Genre** | Vertically scrolling driving game |
| **Program** | `g15_road_race`, ROM $160000-$17FFFF (128 KB) |

**Road Race** is a vertically scrolling driving game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Racing category of the [boot menu](Boot_menu.md).

## Gameplay

The road is seen from above and scrolls down the screen. The player's small orange car drives up a grey two-lane road with a dashed white centre line. The road edges zigzag in and out, so the road keeps changing width. On both sides are orange ground, yellow-green verges, round green trees, grey and dark red buildings, crates and brown round-topped objects.

On the road there are small red traffic cones and small grey squares. A speed reading in the top left corner went from **000** up to **173** in the recordings. In some frames the small car is missing and a larger orange car, with a blue windscreen, is drawn in the middle of the road instead; what causes this was not seen.

Each attempt starts with a black **SCENE 1** screen showing the score and a car icon with a count. The count was seen as 03, 02 and 01, apparently the cars left. After some attempts the game went back to the title screen, apparently after a game over. Random play never got past Scene 1, and its score stayed at 000000; a later play-through reached the end (see [Later scenes and ending](#later-scenes-and-ending)).

## Screens

- **Title:** a picture of a red sports car parked in front of a white windmill on grass, under a blue sky with pink clouds. There is no text. A starts the game with the **SCENE 1** screen; Start, B and Select do nothing on this screen.
- **Scene:** black screen with the score (**000000**) at the top left, **SCENE 1** in orange letters, and a car icon followed by **×03** (or 02, 01).
- **Play:** the scrolling road with the car.
- Some recorded frames are completely black, apparently between screens.

## Status bar

During play the only display is the speed in the top left corner: three yellow digits followed by a small **km/h** (e.g. **080 km/h**).

## Later scenes and ending

A recorded play-through (without any change to the game) went through all four scenes, about 20,300 frames, and reached the end. Later scenes use other roadside scenery: a grey road between rock walls (with a red **DANGER** sign), a sandy canyon, and a city with trees, blue office blocks and fuel tanks. After the last scene the screen shows **VICTORY** in orange on black, followed by a picture of a red sports car in front of a windmill under a blue sky.

| ![Rock walls and a DANGER sign](../../wiki/images/Road_Race_later_scenery_1.png) | ![Canyon](../../wiki/images/Road_Race_later_scenery_2.png) | ![City](../../wiki/images/Road_Race_later_scenery_3.png) |
|---|---|---|
| Rock walls and a DANGER sign | Canyon | City |

| ![VICTORY](../../wiki/images/Road_Race_victory.png) | ![Ending picture](../../wiki/images/Road_Race_ending.png) |  |
|---|---|---|
| VICTORY | Ending picture |  |

## Graphics not seen in testing

Random play reached only Scene 1, so these were listed as candidates; the later scenes above show much of this scenery.

- **Two more sets of roadside scenery**: tiles at $16BEC0 (206 tiles) and $16E900 (173 tiles), with smaller runs between them. They are laid out like the Scene 1 town scenery that was shown, but with different buildings and ground. Apparently they are the scenery for later scenes.
- **Shaded picture tiles**: tiles at $168020, $1683A0 and $169460, dithered grey and white shapes in the same part of the ROM as the title picture. They could not be pieced together from the tile sheet. They may be a second full-screen picture.
- **Vehicle parts**: a few white and red sprite tiles among the car sprites, around $170500.
- **PAUSE sign**: sprite frame 59 (tiles at $172340). The game does use it: pressing Start during play pauses the game (except while the car is crashing), and the sign blinks above the road until Start is pressed again. No recording paused the game. Read from the code (`CheckPauseButton`, $CC71); not checked in the emulator.
- **Score numbers**: small digits around $171180 that apparently read **5000**, **10** and **0**, perhaps points shown when something is hit or collected.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Road_Race_stage_0.png) | ![Stage 1](../../wiki/images/Road_Race_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

- **Big wrecks can lose points.** Wrecking a 500-point car adds 5 to the hundreds digit, but the carry routine ($C9CA, bank $0BE) sets a digit of 10 or more to 0 instead of taking 10 from it, so with 600-900 in the hundreds the wreck loses 100-400 points. Read from the code, not reproduced in play.

Program `g15_road_race`, ROM $160000-$17FFFF. Built on the [JungleTac kernel](JungleTac_kernel.md).

*Categories: VG Pocket 50-in-1, Racing games*
