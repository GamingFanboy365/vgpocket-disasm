<!-- Generated from wiki/Road_Works.wiki by tools/wiki2md.py; do not edit. -->

# Road Works

| Road Works |  |
|---|---|
| **Category** | Action (slot 4 of 5) |
| **Genre** | Road-building puzzle |
| **Program** | `g33_road_works`, ROM $2F0000-$2FFFFF (64 KB) |

**Road Works** is a road-building puzzle on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Action category of the [boot menu](Boot_menu.md).

## Gameplay

The playing field is a green grid of 10 by 10 squares in an orange frame. A white camper van stands on a short piece of road in the top-left corner, and a small house with a road leading to it stands in the bottom-right corner. Some squares hold a palm tree or a rock, and a few pieces of road are already laid in the field at the start. The puzzle is to lay a road from the van to the house. There are ten levels; after the tenth the first one comes again and the score is kept.

A bar below the field shows the road pieces available, each with a count: four kinds of bend, a horizontal straight, a vertical straight and a shovel. At the start of the level the counts run up from 0 to their values (**4**, **2**, **2**, **3**, **3**, **4** and **9** in level 1). A yellow bulldozer moves over the field and the rest of the screen, apparently as the cursor. In one recording a bend was placed in the field, its count went down by one and the score fell from **005000** to **004900**; later the piece was gone again and the count was back to its old value.

## Screens

- **Start:** an orange crane with a hook standing in a triangle of road with green grass inside, on a background of pink, white and yellow stripes. No title text is shown. A starts the game; Start does nothing on this screen.
- **Demonstration:** if no button is pressed, the title gives way after a few seconds to a demonstration on a different field from level 1, with the counts **1**, **0**, **0**, **0**, **8**, **8** and **9** in the piece bar. Road pieces are laid one by one by themselves, down the left side of the field from the van and then along the bottom towards the house, while the time counts up and the score goes down (from **005000** to **003200** by 35 seconds). The road is never finished: the last pieces land one square too far left, so it ends one square before the house with one straight left in the bar, and the cursor then presses **EXIT**. The title then returns and the cycle repeats. Pressing A or B during the demonstration goes back to the title; one frame of scrambled tiles is shown during the switch.
- **Play:** the field on the right, the information panel on the left and the piece bar below.

| ![Demonstration, road nearly finished](../../wiki/images/Road_Works_demo.png) | ![End of the demonstration: the square before the house is empty and the cursor is on EXIT](../../wiki/images/Road_Works_demo_end.png) |
|---|---|
| Demonstration, road nearly finished | End of the demonstration: the square before the house is empty and the cursor is on EXIT |

## Status bar

A panel on the left of the field:

- A small picture of a crane in a landscape.
- **TIME**: the time taken, as minutes and seconds (e.g. **01:08**), counting up from **00:00**.
- **SCORE**: six digits; it starts at **000000**, is set to **005000** when play begins and goes down when pieces are placed.
- Two oval buttons, **Reset** and **EXIT**, which the bulldozer cursor can be moved onto. A pressed with the bulldozer on a button works it (the bulldozer has to be placed fairly exactly; slightly above or below the button, A does nothing):
  - **Reset** restarts the level: the time goes back to **00:00** and the bulldozer returns to its starting place in the field.
  - **EXIT** goes back to the game's own crane title screen, not to the console's boot menu.

The piece bar below the field shows each road piece with the number left.

## Notes

- **Reset** is written in mixed case, **EXIT** in capitals.
- The game is in the Action category of the boot menu although it plays as a puzzle.

## Graphics not seen in testing

About 0.7 KB of the game's tiles were never displayed in testing.

![Unused sprites: PAUSE and an EXIT sign](../../wiki/images/Road_Works_unused_sprites.png)\
*Unused sprites: PAUSE and an EXIT sign*

Used, but not reached in testing:

- **Two corner pieces carried by the cursor** (sprite frames 2 and 3; four tiles at $2F40E0-$2F419F). A road piece picked from the bar is drawn as a sprite until it is put down. Random play never picked the third and fourth pieces of the bar.
- **The van seen from above** (frames 9 and 10; two tiles at $2F42C0-$2F42FF), for driving down and up the finished road. In testing the van only drove sideways.

Unused:

- **PAUSE** in brown letters (frame 14). The code would blink it in the middle of the screen while the game is paused, but the pause can never be switched on (see Technical).
- **An EXIT sign** (frame 15): white letters on a brown board. No code draws it; the **EXIT** button on the screen is part of the background.

These two take up 15 tiles at $2F4500-$2F46DF.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Road_Works_stage_0.png) | ![Stage 1](../../wiki/images/Road_Works_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g33_road_works`, ROM $2F0000-$2FFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- The code has a pause on Select that is never used: the routine that would switch it on and off (bank $17C, $B750) is never called, so the blinking pause sprite never shows.
- **A two-player score library.** Bank $17C holds score routines for two players ($A07D-$A3E5): adding 100, 500, 1000 or 5000 points and taking points away, each in a player 1 and a player 2 version, with small routines that choose the version by a player number ($06B6) and keep a level and other values for each player, as alternating turns would need. Nothing calls these routines and nothing sets the player number; the game calls two of the player 1 routines directly. A routine at $B11C, also never called, would step the level number when the clock shows less than 0:05. Checked in the emulator with copies of the ROM patched to call one of the choosing routines when Select is pressed: with the player number 0 the score on screen went up by 100, 500, 1000 and 5000; with the player number 1 the same amounts went into a second score in memory ($06A7-$06AC) that is never drawn.
- The map-object spawner at $D4E6 (bank $17E), which reads the 16-byte object records of the map like Quick Shot's `SpawnMapObjects`, has no reference, so the record handlers at $D5B8-$D5F5 cannot run either.
- The spawn wrapper at $E8AE sets both the first and the end slot of its search to 8, the slot just past the table, so `SpawnObject` starts its search past the table and stops only when the index wraps round, after 256 tries.
- A free-scroll routine at $D8B8, which would scroll the map with the d-pad, is never called.
- **The kernel's object engine never runs.** The game links the [JungleTac kernel](JungleTac_kernel.md)'s object library with its tables moved to $6000-$61FF ($E4B0-$EFE0: object set-up, movement, animation, map collision and camera follow) and the per-frame loops that would drive it ($F4A2-$F53B), but nothing outside that code calls any of it, and none of it ran in the recordings; Road Works moves its objects with its own code. Six collision loops for the same tables in bank $17E ($D74C-$D8B7) are never called either.

*Categories: VG Pocket 50-in-1, Action games*
