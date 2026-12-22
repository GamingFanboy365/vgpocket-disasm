<!-- Generated from wiki/Target_Shoot.wiki by tools/wiki2md.py; do not edit. -->

# Target Shoot

| Target Shoot |  |
|---|---|
| **Category** | Sports (slot 4 of 4) |
| **Genre** | Clay target shooting |
| **Program** | `g36_target_shoot`, ROM $320000-$32FFFF (64 KB) |

**Target Shoot** is a clay target shooting game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Sports category of the [boot menu](Boot_menu.md).

## Gameplay

The shooter, in a blue cap and an orange shirt, is seen from behind at the bottom of the screen, standing on a grey platform in a meadow with trees and mountains behind. Grey launchers stand at the left and right edges of the field. Small purple discs fly across the field and the sky, and black spots lie on the grass.

Two small square sights move over the field. They are dark red most of the time and turn black at some moments. When the shooter fires, he raises the gun to the left or to the right and a small white burst appears at the muzzle.

A round has three tries of about 30 seconds each. A clock on a signpost counts down in seconds and hundredths (e.g. **28:90**) during each try, and the points of each try are shown in the status bar, going up in steps of 100. After the third try the clock is cleared, **SCORE** and the result (**0400** in one run, where the tries scored 0200, 0400 and 0300, so apparently the best try counts) appear over the field, and then **GAME OVER**, apparently because the qualifying score of **1200** was not reached.

The same game appears as *Dart Champion* on the *25 Games* plug-and-play unit. That description has targets fly across the screen while two cursors rise from the bottom and turn black when a target is in range; one button fires to the left and the other to the right, and the player must reach a qualifying score to go on to the next round, or the game ends.[^pp25]

## Screens

- **Start:** **Level 1** in white letters and **Go!!** in orange letters over the field.
- **Play:** the field, the shooter and the clock.
- **Result:** **SCORE** and the points in white over the field.
- **Game over:** **GAME OVER** in blue letters over the field.
- **Pause:** **pause** in small white lower-case letters over the field.

## Status bar

An orange strip at the bottom of the screen:

- **QUALIFY** **1200**: the score needed.
- **SCORE** **00000**: stayed at zero in all recordings.
- **1st TRY**, **2nd TRY** and **3rd TRY**, each with a four-digit score (e.g. **0200**). A blue arrow points at the current try.

The clock is on a small sign in the field, to the right of the shooter.

## Graphics not seen in testing

About 1 KB of the game's tiles were never displayed in testing. Both groups are shown for passing a level, and random play never reached the qualifying score.

Used, but not reached in testing:

- **PASS** in orange outlined letters (sprite frame 15; ten tiles at $329000-$32913F). It blinks in the middle of the screen after a level whose qualifying score was reached, before the next level starts.
- **VICTORY** in large white letters (20 background tiles at $325BC0-$325E3F). The game copies it to the middle of the screen when the last of its nine levels is passed.

Both appeared in the emulator in a copy of the ROM with every qualifying score set to 0 and the clock shortened. **VICTORY** stays until Start is pressed, and the game then returns to the boot menu (seen with the level and the scores set by hand).

![VICTORY after the ninth level (level and scores set by hand)](../../wiki/images/Target_Shoot_victory.png)\
*VICTORY after the ninth level (level and scores set by hand)*

## Notes

- In the first recording, after **GAME OVER** the screen changed to a different game (a blue table with a rabbit and a monkey, **1P** and **TIME 60**), apparently because the random button presses left Target Shoot and started another game.

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Target_Shoot_stage_0.png) |
|---|
| Stage 0 |

## Technical

![Both random indexes forced to the unused eighth entry: every target is a blue disc thrown from a fourth start on the left.](../../wiki/images/Target_Shoot_eighth_entry.png)\
*Both random indexes forced to the unused eighth entry: every target is a blue disc thrown from a fourth start on the left.*

Program `g36_target_shoot`, ROM $320000-$32FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- A hit check at $DB18 (slot 0 against slots 20-23) has no reference in the game's banks.
- `TrySpawnRandomObject` ($AE89) divides the counter $0573 by 40 and then compares the remainder with zero-page $00 (`CMP $00`), the work byte the division leaves behind, rather than with 0 (`CMP #$00`).
- A free-scroll routine at $D3C3, which would scroll the map with the d-pad, is never called.
- File $322800-$323FFF holds a leftover listing from a Sunplus C compiler (see [Leftover development files](Leftover_development_files.md)).
- **Tables of eight read with an index of 0-6.** `TrySpawnRandomObject` picks a type, a hit class and a start record with `RandomSeed` mod 7, but the three tables ($B04F, $B057 and the start-record pointers $B05F) have eight entries each, so the eighth entry of each and the eighth start record ($B0F4) are never used. The unused eighth entry is a blue disc (type 4) thrown from a fourth start on the left (X $1A, Y $9C). In 9,000 frames of play in the emulator it was never read; it works when both indexes are forced to 7 in a copy of the ROM.

*Categories: VG Pocket 50-in-1, Sports games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
