<!-- Generated from wiki/Fire_Fight.wiki by tools/wiki2md.py; do not edit. -->

# Fire Fight

| Fire Fight |  |
|---|---|
| **Category** | Wits (slot 9 of 31) |
| **Genre** | Trampoline rescue game |
| **Program** | `g10_fire_fight`, ROM $0C0000-$0FFFFF (256 KB) |

**Fire Fight** is a trampoline rescue game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

An orange brick building stands in the middle of the screen, with palm trees and the sea on either side. Its nine windows, in three rows of three, are either intact, dark, or on fire. Green figures appear in the windows, some waving their arms.

The player moves two firefighters in blue, who carry a trampoline between them along the street. A third firefighter bounces off the trampoline up the front of the building. Seen in testing:

- The bouncing firefighter reaches the windows, and several frames show a green figure from a window floating down together with him, apparently being rescued.
- A small red bird flies across the sky and in front of the building.
- A red fire engine stands at the right end of the street when play begins, and again at some later moments, apparently when play restarts after a life is lost.
- A fire that burns for long jumps to an empty window above it.
- A stage ends in one of two ways: when no window burns any more, with a bonus for the guests still in the windows, or when every guest has been rescued, without a bonus.
- When the lives counter reaches **×00**, **GAME OVER** appears and play starts again at stage 1.

The same game appears as *Fire Fighter* on the *25 Games* plug-and-play unit. That description has the player move two people with a trampoline, launch a third into the air towards the burning windows to put out the flames, catch "guests" who float down with him, and avoid a bird; a life is lost when the bouncing person hits the ground, the game ends when all five are lost, and there are ten stages, with money bags and power-ups (a trumpet that calls a plane to douse the building, and a longer trampoline).[^pp25] No money bags or power-ups were seen in random play; a white bag marked **$** was seen later in stage 6, and a falling bag and a white aircraft, after which all the fires went out, were seen in stage 10 (see [Later stages](#later-stages)).

## Screens

- **Start:** the game opens directly on the building with the fire engine. No title screen was seen.
- **Stage start:** **STAGE** and **1** in large red letters over the building.
- **Play:** the building, the firefighters and the figures in the windows.
- **Game over:** **GAME OVER** in large red letters over the building.
- **Pause:** **PAUSE** in small white letters on the building.
- **Guest bonus:** at the end of a stage, **GUEST**, **BONUS** and a count such as **23×100** in white letters on the building, while a white ambulance stands in the street.
- **Victory:** **VICTORY** in large red-and-white letters over the stage 10 building, after the last stage.

## Status bar

A black strip at the bottom of the screen:

- **S-01**: the stage number.
- **SCORE** and the score in six digits (e.g. **000150**). Scores seen go up in steps of 50.
- A small blue firefighter's head, **×**, and the number of lives in two digits (five at the start: **×05**).

## Later stages

The game has ten stages. The stage number is kept in $05AF, counted from 0; after a stage is cleared the next one starts, and after stage 10 the game goes to an end screen (state $4C) instead. Two copies of the same routine do this: `AdvanceStage` ($A5D1, bank $060) when no guest is left, and `AdvanceStageAlt` ($BA50, bank $063) when the ambulance drives off after the guest bonus.

Random play never finished stage 1, but play with scripted input cleared stages 1 to 6 in the unmodified game. The pictures below were made by making the game start at a later stage: the `LDA #$00` at $A51A (file offset $0C051B) was changed to 1-9 for stages 2-10. The same value is also stored in the score digits, so the scores in these pictures (such as **033480** or **099990**) are not real scores.

Each stage takes place at a different building, as in the stage pictures in the [Stages](#stages) section, and each begins with **STAGE** and its number in large red letters:

- Stage 2: three tall tree trunks with windows, under a canopy of leaves, with mountains behind.
- Stage 3: two buildings of stacked yellow logs with palm trees on the roofs.
- Stage 4: a Japanese castle with white walls and green roofs.
- Stage 5: a grey mansion with a green roof and pale green towers with spires.
- Stage 6: two log houses on stilts, with ladders and a small kennel.
- Stage 7: a pink and white castle with towers.
- Stage 8: two grey houses with dark roofs.
- Stage 9: a purple building in space, with a door marked **EXIT** and the sign **F-01**.
- Stage 10: a building overgrown with green plants at night, with a crescent moon, bare trees and gravestones.

Play works as in stage 1: the figures in the windows, the fires, the bird and the fire engine appear, and **GAME OVER** was seen in stage 7. In stage 6 a round white bag with a red mark on it and a red tie at the top appears in front of a window.

| ![Stage 4 during play](../../wiki/images/Fire_Fight_stage_4_play.png) | ![Stage 6, with a white bag in front of a window](../../wiki/images/Fire_Fight_stage_6_play.png) | ![Game over in stage 7](../../wiki/images/Fire_Fight_stage_7_game_over.png) |
|---|---|---|
| Stage 4 during play | Stage 6, with a white bag in front of a window | Game over in stage 7 |

| ![The start of stage 10](../../wiki/images/Fire_Fight_stage_10_start.png) |  |  |
|---|---|---|
| The start of stage 10 |  |  |

### End of stage 10

In a later run the game was started at stage 10 with the same patch (value 9, so the score reads **099990**); no RAM was changed. A controller kept the trampoline under the bouncing firefighter, and no life was lost.

During the stage a white aircraft with a rotor on top and a red cross on its side, apparently a helicopter, appeared at the top right and then hovered over the top of the building. A light-blue and white bag fell from a window. Then all the fires went out and the firefighters disappeared, and a ring of white sparkles appeared around a window. This apparently matches the plane that douses the building in the *25 Games* description.[^pp25]

The stage then ended. A white ambulance with a red cross drove into the street, the green guests walked to it, and **GUEST**, **BONUS** and a count appeared on the building; the count went up from **00×100** to **23×100**. Then **VICTORY** appeared in large red-and-white letters over the stage 10 building, and after it the game started again (at stage 10, because of the patch).

| ![The white aircraft at the top right](../../wiki/images/Fire_Fight_aircraft.png) | ![A light-blue and white bag falling from a window](../../wiki/images/Fire_Fight_falling_bag.png) | ![All fires out, the firefighters gone, the aircraft over the building](../../wiki/images/Fire_Fight_fires_out.png) |
|---|---|---|
| The white aircraft at the top right | A light-blue and white bag falling from a window | All fires out, the firefighters gone, the aircraft over the building |

| ![A ring of sparkles around a window](../../wiki/images/Fire_Fight_sparkles.png) | ![GUEST BONUS 23×100, with the ambulance](../../wiki/images/Fire_Fight_guest_bonus.png) | ![VICTORY after stage 10](../../wiki/images/Fire_Fight_victory.png) |
|---|---|---|
| A ring of sparkles around a window | GUEST BONUS 23×100, with the ambulance | VICTORY after stage 10 |

## Unused content

### Title screen

![The unused title screen, restored by a one-byte patch.](../../wiki/images/Fire_Fight_unused_title.png)\
*The unused title screen, restored by a one-byte patch.*

The game has a complete title screen that the VG Pocket never shows. It reads **FIRE FIGHTER** in large flame-coloured and blue brush letters, shows a firefighter in a white helmet kneeling with a hose, and has **PUSH START BUTTON** at the bottom. *Fire Fighter* is also the game's name on the *25 Games* unit.[^pp25]

The code for it is still there. The game's main state handler (CPU $A001, in the bank at file $0C0000) dispatches through a table of sixteen addresses at $A008:

- State 0, the first state after start-up, runs $A028, which sets the state to $44 and goes straight to the stage set-up.
- The routine just after it, at $A036, is not in the table. It turns the screen on, calls the stage loader ($CAE6) with stage number 0, and sets state 1.
- State 1 ($A065) is still in the table. It animates the screen and, when A is pressed, sets state $44, the same state that state 0 now jumps to.

So the title screen was cut by pointing state 0 past it. Changing the first table entry from $A028 to $A036 (file offset $0C0008: `28` to `36`) restores it: the title screen appears, and pressing A starts stage 1 as usual. The title graphics are the tiles from $0C8020 that no recorded run displayed.

### Guest figures

![The walk to the ambulance with the spawn action set to 0 (top, the guest the game shows) and to 1 to 4 in copies of the ROM: a figure with a large bare head, one in a brimmed cap, one drawn mostly in the skin colour and a thin one all in green.](../../wiki/images/Fire_Fight_guest_figures.png)\
*The walk to the ambulance with the spawn action set to 0 (top, the guest the game shows) and to 1 to 4 in copies of the ROM: a figure with a large bare head, one in a brimmed cap, one drawn mostly in the skin colour and a thin one all in green.*

At the end of a stage the guests walk to the ambulance as objects of type $15, which are always created with action 0 ($B7A1, bank $063), so every guest is drawn with the same two walking frames ($6F/$70). The type's action table ($AB02) has four more actions with the same handler and timing and the frame pairs $71/$72, $73/$74, $75/$76 and $77/$78, which show other figures; no code gives a guest any of them. With the spawn action changed in a copy of the ROM (the byte at $0C77A2 set to 1-4), the guests walk to the ambulance as each of the four other figures and are counted the same way.

## Graphics not seen in testing

![The unused flame frames ($12 to $16).](../../wiki/images/Fire_Fight_unused_flames.png)\
*The unused flame frames ($12 to $16).*

![The four unused guest figures, two walking frames each ($71 to $78).](../../wiki/images/Fire_Fight_unused_guests.png)\
*The four unused guest figures, two walking frames each ($71 to $78).*

The recorded runs never displayed 1,006 of the game's picture tiles (32,192 bytes). Each group was traced to the stage screens, sprite frames and code that could draw it.

**Used, but not reached in the recordings** (29 tiles, 928 bytes):

- **Status-bar digits** (21 tiles). The top row of each stage's second screen holds the digits 0 to 9, and the score and lives counters copy them from there (`QueueDigitBlock`). A digit that never came up in a stage was never fetched: 6, 7 and 9 in stage 1 ($0CBB80, $0CBBA0, $0CBBE0), 7 and 9 in stage 2 ($0CF8C0, $0CF900), 6, 8 and 9 in stage 3 ($0D0B80, $0D0BC0, $0D0BE0), 6, 7 and 9 in stage 4 ($0D3420, $0D3440, $0D3480), 7, 8 and 9 in stage 5 ($0D5000-$0D505F), 8 in stage 6 ($0D6E80), 6 in stage 8 ($0DAA80), 6 and 7 in stage 9 ($0DCDA0, $0DCDC0) and 6, 7 and 8 in stage 10 ($0DEA40-$0DEA9F).
- **A dark cloud and raindrops** (8 tiles at $0E1D40-$0E1E3F, sprite frames $24 to $26). They are objects of types $0F and $10, which are created when the item of type $0D is caught (`CheckType0DHit`, $B3BC). A window leaves that item for one random value in 128 ($B232), and no recording got one. With every window item turned into this one (file offset $0C7215: `20 C8 E0` changed to `4C 59 B2`), ordinary random play drew all eight tiles, and a dark cloud came in at the top right of the screen.

**Unused** (916 tiles, 29,312 bytes):

- **Left-overs after each stage's tile set** (894 tiles). Each stage has an 8 KB bank of background tiles. The stage's own tiles fill the start of the bank, and its two screens use every one of them. The rest of the bank was not cleared: every tile there is an exact copy of the tile at the same place in an earlier bank. These are pieces of earlier buildings, figures from the windows and status-bar lettering such as **S-02** and **×31456789**. No stage screen holds any of these tile numbers, and the game changes the background only by copying blocks from the current stage's two screens, so nothing can draw them. The ranges are $0CBF00-$0CBFBF (stage 1, 6 tiles), $0CFC20-$0CFFBF (stage 2, 29), $0D0F00-$0D1FBF (stage 3, 133), $0D37A0-$0D3FBF (stage 4, 65), $0D5360-$0D5FBF (stage 5, 99), $0D71C0-$0D7FBF (stage 6, 112), $0D95A0-$0D9FBF (stage 7, 81), $0DADE0-$0DBFBF (stage 8, 143), $0DD100-$0DDFBF (stage 9, 118) and $0DF240-$0DFFBF (stage 10, 108).
- **Flames** (7 tiles at $0E14C0, $0E1520 and $0E1560-$0E15FF, sprite frames $12 to $16): a small flame in two frames, and a fire on the ground that grows in three steps. Only object type $18 uses them, and no code creates an object of that type: every type the game spawns is a fixed number from 0 to $17.
- **Guest figures** (15 tiles at $0E5080-$0E525F, sprite frames $71 to $78): the four other guests described under [Guest figures](#guest-figures).

**Not pictures** (61 tiles, 1,952 bytes). The areas $0E0400-$0E07FF, $0E1600-$0E17FF and $0E2C00-$0E2FFF, in the unused part of three sprite banks, hold text, not graphics. It is a piece of assembler source for tile data, stored in the same way as the movie pieces near it (see [Leftover development files](Leftover_development_files.md)): lines such as `DFB $FF,$FF,$7F,$3F,...;BD`, each with the 32 bytes of one tile and its number. The tiles that the text describes are not in the ROM.

## Stages

The game's stage table has 11 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Fire_Fight_stage_0.png) | ![Stage 1](../../wiki/images/Fire_Fight_stage_1.png) | ![Stage 2](../../wiki/images/Fire_Fight_stage_2.png) |
|---|---|---|
| Stage 0 | Stage 1 | Stage 2 |

| ![Stage 3](../../wiki/images/Fire_Fight_stage_3.png) | ![Stage 4](../../wiki/images/Fire_Fight_stage_4.png) | ![Stage 5](../../wiki/images/Fire_Fight_stage_5.png) |
|---|---|---|
| Stage 3 | Stage 4 | Stage 5 |

| ![Stage 6](../../wiki/images/Fire_Fight_stage_6.png) | ![Stage 7](../../wiki/images/Fire_Fight_stage_7.png) | ![Stage 8](../../wiki/images/Fire_Fight_stage_8.png) |
|---|---|---|
| Stage 6 | Stage 7 | Stage 8 |

| ![Stage 9](../../wiki/images/Fire_Fight_stage_9.png) | ![Stage 10](../../wiki/images/Fire_Fight_stage_10.png) |  |
|---|---|---|
| Stage 9 | Stage 10 |  |

## Technical

Program `g10_fire_fight`, ROM $0C0000-$0FFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- The spawn wrapper at $EDF2 sets both the first and the end slot of its search to $18 (the slot just past the 24-slot object table), so `SpawnObject` starts its search past the table and stops only when the index wraps round, after 256 tries. It is reached only from the map-object spawner (`SpawnMapObjectByClass`, $D0FE, classes 1 and 2), which never ran in testing.
- A free-scroll routine at $CA1B, which would scroll the map with the d-pad, is never called.
- The unused second half of four sprite banks ($0E3400-$0E4FFF) holds pieces of a RealMedia movie file; see [Leftover development files](Leftover_development_files.md). The console reads the last 64 bytes of three of them on every scanline, as the pattern of the empty sprite slots, but never draws them.

*Categories: VG Pocket 50-in-1, Wits games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
