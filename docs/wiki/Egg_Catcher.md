<!-- Generated from wiki/Egg_Catcher.wiki by tools/wiki2md.py; do not edit. -->

# Egg Catcher

| Egg Catcher |  |
|---|---|
| **Category** | Wits (slot 8 of 31) |
| **Genre** | Catching game |
| **Program** | `g34_egg_catcher`, ROM $300000-$30FFFF (64 KB) |

**Egg Catcher** is a catching game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The scene is a meadow in front of a river, with blue-grey mountains and white clouds in the background. Pink birds fly across the sky and drop white eggs and black bombs with lit fuses. The player moves a small white figure holding a large black pan from side to side along the bottom of the screen to catch the eggs. Each egg caught adds 10 to the score.

Seen in testing:

- A level starts with **Level 1** and **READY** over the mountains, and **TIME** at **60**.
- An orange explosion sometimes replaces the player, apparently when a bomb reaches the pan; a heart is then lost and the level starts again with **TIME** at 60.
- After some lost lives an egg icon with a count (**×00**, **×01**, **×02**) appears in the sky, sometimes with **FAIL** above it, apparently the number of eggs caught in that attempt.
- After the last heart was lost the game started again at **Level 1** with four hearts and a score of **00000**. No game-over screen was captured in the sampled frames of random play. In a later test run **FAIL** was followed by **GAMEOVER** over the scene, and then the [boot menu](Boot_menu.md) came back.

The same game appears as *Catch the Egg* on the *25 Games* plug-and-play unit. That description gives 60 seconds per round to catch as many eggs as possible as birds fly across the screen dropping them; catching a bomb costs a life, and the game ends when no lives are left.[^pp25]

## Screens

- **Level start:** **Level 1** in white letters and **READY** in orange letters over the scene.
- **Play:** the scene with the birds, the eggs and the player.
- **Fail:** **FAIL** in orange-and-white letters above an egg icon and a count.
- **Pause:** **PAUSE** in orange-and-white letters over the mountains.
- **Pass:** **PASS** in the same letters above the egg icon and count, when a level is completed.
- **Game over:** **GAMEOVER**, written as one word, in the same letters over the mountains.
- **Victory:** **VICTORY** in large red serif letters over the mountains, after level 7. **ROLE** and **TIME** show **00**. The code waits for A and then returns to the [boot menu](Boot_menu.md) ($B5E5).

## Status bar

A blue panel with a wooden frame at the bottom of the screen:

- **LIFE**: brown hearts, four at the start.
- **SCORE**: five digits (e.g. **00060**), going up in steps of 10.
- **ROLE**: **30** throughout random play, apparently the number of eggs needed. It is **30** in levels 1-2, **35** in levels 3-4 and **40** in levels 5-7 (table at $BCA2, also seen in the emulator).
- **TIME**: counts down from **60**.

## Later levels

Random play never finished level 1. The pictures below were made in the emulator by setting values the game keeps in RAM, such as the egg count (set to 99, which gave **PASS**) and the level number. The scene is the same in every level; each level starts with **Level** and its number over the mountains. The game has seven levels: when the level number ($0583) reaches 7, **VICTORY** is shown instead of a new level.

| ![PASS with 99 eggs](../../wiki/images/Egg_Catcher_pass.png) | ![Start of level 2](../../wiki/images/Egg_Catcher_level_2.png) | ![Level 7, ROLE 40](../../wiki/images/Egg_Catcher_level_7.png) |
|---|---|---|
| PASS with 99 eggs | Start of level 2 | Level 7, ROLE 40 |

| ![VICTORY after level 7](../../wiki/images/Egg_Catcher_victory.png) | ![GAMEOVER](../../wiki/images/Egg_Catcher_game_over.png) |  |
|---|---|---|
| VICTORY after level 7 | GAMEOVER |  |

## Notes

- The label **ROLE** is apparently a misspelling; it apparently gives the number of eggs needed (see [Status bar](#status-bar)).

## Graphics not seen in testing

About 1 KB of the game's tiles were never displayed in testing. Most of that is not graphics at all.

![Four steps of the explosion; the third one shown here is never used](../../wiki/images/Egg_Catcher_unused_explosion.png)\
*Four steps of the explosion; the third one shown here is never used*

Used, but not reached in testing:

- **The digit 7** of the white sprite digits (two tiles at $3009C0-$3009FF). The digits show the number of eggs caught at the end of a round, and no count in testing had a 7 in it.

Unused:

- **One step of the explosion** (six tiles at $301460-$30151F): the fireball with a large dark hole, between the frame with a small hole and the hollow ring. The explosion's list of eight frames has the full fireball a second time in this place (frames 19, 20, 21, 22, 23, 22, 25, 26), apparently a slip for 24, so the fireball closes up again for a moment before it fades.

Not pictures: 23 of the tiles counted are pieces of files left in the ROM by the computer it was built on (see [Leftover development files](Leftover_development_files.md)): 16 lie in the kernel source text at $304000-$3057FF, and 7 in two stretches of the sprite bank ($300400-$3007FF and $300E00-$300FFF) that hold a list of bank addresses from the build and the name of a conversion program.

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Egg_Catcher_stage_0.png) |
|---|
| Stage 0 |

## Technical

Program `g34_egg_catcher`, ROM $300000-$30FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- The **Level** / **READY** message at the start of a level is object type 6, spawned by `SpawnStartMessage`. Its record has a second action ($30B434-$30B44C) that is never used, because the action number `$0580` is always 0 when the message is spawned.
- Unused ROM space in this program holds pieces of the kernel's source code and, after them, a piece of an MP3 file. Two unused stretches of the sprite bank ($300400-$3007FF and $300E00-$300FFF) hold a list of bank addresses from a build and the command line of a conversion program. See [Leftover development files](Leftover_development_files.md).
- **One explosion frame is skipped.** The explosion's frame list ($B3A4, bank $185) is 19, 20, 21, 22, 23, 22, 25, 26. Frame 24 is in no list; the second 22 is apparently a slip for it (see [Graphics not seen in testing](#graphics-not-seen-in-testing)). Read from the data.
- A free-scroll routine at $C88E, which would scroll the map with the d-pad, is never called.
- Bank $184 holds seven 16-byte sprite palettes that no frame points to ($817B, $818B, $839F, $83BF, $857F, $858F, $8727); most hold only black.
- The library's score-add ($E596) and sorted high-score insert ($E5AD) routines are linked in but never called.

*Categories: VG Pocket 50-in-1, Wits games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
