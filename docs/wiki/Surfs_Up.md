<!-- Generated from wiki/Surfs_Up.wiki by tools/wiki2md.py; do not edit. -->

# Surfs Up

| Surfs Up |  |
|---|---|
| **Category** | Sports (slot 3 of 4) |
| **Genre** | Surfing game seen from above |
| **Program** | `g46_surfs_up`, ROM $3C0000-$3CFFFF (64 KB) |

**Surfs Up** is a surfing game seen from above on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Sports category of the [boot menu](Boot_menu.md).

## Gameplay

The screen shows dark blue sea seen from above, with a band of breaking white and light-blue surf across the upper part.

A surfer in a red top on a green board, holding a long paddle or pole, is present in every recorded frame and is apparently the player's character. Other things seen in the water:

- A second surfer in green on a long purple board.
- Swimmers, shown as a head and arms splashing in the water.
- A woman lying on a pink board.
- A floating yellow object with a red flag and a dark pattern, apparently a buoy or a bag to be collected.
- A white seagull flying over the surf.

The lives, shown as red hearts, went from three to one in one run, the score rose to **000500**, and then **GAME OVER** appeared. What earns points and what costs a life could not be told from the recordings.

## Screens

- **Start:** the game opens directly on the sea. No title screen was seen.
- **Play:** the sea and surf with the surfers and swimmers.
- **Game over:** **GAME OVER** in red letters with a light outline in the middle of the sea; the other figures are gone.
- **Pause:** **PAUSE** in large red letters with a white outline. In most pause frames some of its letters are missing or cut off.

## Status bar

The top line of the screen, over the sea:

- On the left, one red heart per life (three at the start).
- On the right, **SCORE:** and the score in six digits (e.g. **SCORE:000500**).

## Difficulty

![Play at difficulty 4, made by making the game start at that difficulty](../../wiki/images/Surfs_Up_difficulty_4.png)\
*Play at difficulty 4, made by making the game start at that difficulty*

The game has five difficulty levels, 0-4, kept in $058D. `UpdateDifficulty` ($ABD4) picks the level from the score digits, so play gets harder as the score rises, and `LoadDifficulty` ($AC26) copies seven timing values for that level from a table at $AC58. Most of the values are smaller at higher levels.

Random play never scored enough to leave level 0. Levels 1-4 were tried by making the game use them from the start (the `LDA #$00` at $AC1D, file offset $3C8C1E, changed to 1-4). In all four runs the player had lost a life by frame 1,000, and by frame 2,500 the unit was back in the [boot menu](Boot_menu.md) with other games started by the random presses, so each level was seen in one frame only. At level 1 that frame shows only the surfer on the purple board. At levels 2-4 it shows the surfer in red, two figures lying on pink boards, two of the yellow objects with flags, the seagull, and a purple board with no rider and spray under it; at level 4 also a swimmer.

## Graphics not seen in testing

- **Wipe-out.** Two copies of a grey figure crouching or tumbling, each next to a separate long board trailing spray (tiles at $3C7800). They apparently show a surfer falling off the board.

## Notes

- In one run, the frames recorded some time after **GAME OVER** show a different game (a table game with a tournament bracket and the text **Perfect Game !** / **Com gets a set !**). The unit apparently went back to the [boot menu](Boot_menu.md) after the game ended and the random presses started another game.

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Surfs_Up_stage_0.png) |
|---|
| Stage 0 |

## Technical

Program `g46_surfs_up`, ROM $3C0000-$3CFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- A free-scroll routine at $C08F, which would scroll the map with the d-pad, is never called.

*Categories: VG Pocket 50-in-1, Sports games*
