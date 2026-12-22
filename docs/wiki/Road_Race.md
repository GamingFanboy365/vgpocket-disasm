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

![START and the pale DANGER, sprite frames the game never draws](../../wiki/images/Road_Race_unused_lettering.png)\
*START and the pale DANGER, sprite frames the game never draws*

About 4 KB of the game's tiles were never displayed in testing. The roadside scenery of scenes 2 to 4 and the **PAUSE** sign, once listed here, have been displayed since.

Used, but not reached in testing:

- **Orange digits 5, 6, 8 and 9** (sprite frames 46, 47, 49 and 50; tiles at $1718C0-$17193F and $171980-$1719FF). The orange digits show the scene number and the number of cars left on the screen before each scene. The game has four scenes, so these four digits only appear when the player has that many cars left; extra cars can be collected without limit.

Unused:

- **Leftover scenery tiles.** 100 tiles at the end of the tile sets of scenes 2, 3 and 4 ($16BE80-$16BFDF, $16DB60-$16DFDF and $16F8E0-$16FFDF). Every one is a copy of a tile of an earlier scene, and no block of the scene's own map uses it. Apparently each tile set was started from the one before, and what was not replaced stayed.
- **START** in blue-and-brown letters (frame 52; tiles at $171B80-$171CFF). The game draws **GAME** (frame 51) and **OVER** (frame 53), which stand on either side of it in the frame table, but no code draws this frame.
- **A pale DANGER** (frame 40; five tiles in $171640-$17175F). The warning is the red **DANGER** (frame 39), blinked on and off; the pale one, apparently its second blink frame, is never drawn.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Road_Race_stage_0.png) | ![Stage 1](../../wiki/images/Road_Race_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g15_road_race`, ROM $160000-$17FFFF. Built on the [JungleTac kernel](JungleTac_kernel.md).

- **A 500-point wreck can be worth as little as 100.** Wrecking a 500-point car adds 5 to the hundreds digit, but the carry routine ($C9CA, bank $0BE) sets a digit of 10 or more to 0 instead of taking 10 from it. A 500-point wreck removed while the hundreds digit of the score is 6 to 9 therefore only rounds the score up to the next thousand: it is worth 400 to 100 points, and the score itself never goes down. Checked in the emulator with the hundreds digit and a wreck set up in a save state: 600, 700, 800 and 900 each became 1000, while 200 became 700.

*Categories: VG Pocket 50-in-1, Racing games*
