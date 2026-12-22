<!-- Generated from wiki/Bird_Craze.wiki by tools/wiki2md.py; do not edit. -->

# Bird Craze

| Bird Craze |  |
|---|---|
| **Category** | Wits (slot 1 of 31) |
| **Genre** | Bird shooting game |
| **Program** | `g30_bird_craze`, ROM $2C0000-$2CFFFF (64 KB) |

**Bird Craze** is a bird shooting game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The screen shows a seaside landscape: a white windmill with orange sails and dark trees on the left, a large thatched shelter on the right, the sea and a sandy path in the middle distance, a blue sky with clouds, and a grass field in the foreground. It does not scroll.

The player is a hunter seen from behind at the bottom of the screen, holding a gun pointing upwards. A white square sight moves about the screen, and the hunter moves along the bottom, apparently following the sight. Several dark green birds with orange beaks fly about the sky and low over the field.

Seen in testing:

- The **BIRD** counter goes up by one for each bird shot. It has only two digits: if 100 or more birds are shot in one round, a wrong sprite is drawn in place of the tens digit.
- The **TIME** counter starts at 60 and counts down. When it reaches 00, **FAIL** appears and a life is lost.
- Each try begins with **LEVEL1** and **Go!!** over the landscape.
- The **ROLE** value is the number of birds to be shot in 60 seconds: 50, 40, 35, 30 and 25 on the five levels.

Play with scripted input passed all five levels of the unmodified game, and **VICTORY** appeared after the last one.

![VICTORY after 157 birds in the last round. An explosion covers the BIRD counter.](../../wiki/images/Bird_Craze_count_157.png)\
*VICTORY after 157 birds in the last round. An explosion covers the BIRD counter.*

## Screens

- **Start:** the game opens directly on the landscape with **LEVEL1** in white letters. No title screen was seen.
- **Level start:** **LEVEL1** in white letters and **Go!!** in orange letters below it.
- **Play:** the landscape, the birds, the sight and the hunter.
- **Fail:** **FAIL** in white letters over the landscape when the time runs out.
- **Pause:** **PAUSE** in white letters over the landscape.

## Status bar

A dark red strip with a striped border near the bottom of the screen:

- **LIFE:** and one small brown figure for each life (three at the start).
- **BIRD:** and two digits (e.g. **01**).
- **ROLE:** and two digits (**50**).
- **TIME:** and two digits (from **60**).

## Graphics not seen in testing

Only ten tiles (320 bytes) of the game's graphics were never displayed in testing. **GAME OVER**, **PASS** and the level digits 2 to 5 once listed here have been displayed since.

Used, but not reached in testing:

- **VICTORY** in the large lettering of **FAIL** and **PAUSE** (sprite frame 36; ten tiles at $2C9560-$2C96BF). It takes the place of **PASS** when the fifth and last level is passed. It has been seen since, when all levels were passed.

## Notes

- The label **ROLE** is used for the target number of birds.

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Bird_Craze_stage_0.png) |
|---|
| Stage 0 |

## Technical

- **Birds start facing the wrong way.** The start-up code ($C202) picks every bird's first picture from the first bird's direction, so the second and fourth birds, which fly right, face left for about a quarter of a second at the start of each game. Seen in the emulator.
- **The bird counter** ($0650 units, $064F tens) has no limit: at $C310 (bank $166) the tens go up by 1 each time the units pass 9, and the sprite number of the digit runs past the 9.

Program `g30_bird_craze`, ROM $2C0000-$2CFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

*Categories: VG Pocket 50-in-1, Wits games*
