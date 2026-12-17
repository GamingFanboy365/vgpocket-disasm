<!-- Generated from wiki/Grow_and_Mow.wiki by tools/wiki2md.py; do not edit. -->

# Grow and Mow

| Grow and Mow |  |
|---|---|
| **Category** | Wits (slot 15 of 31) |
| **Genre** | Lawn-mowing game |
| **Program** | `g40_grow_and_mow`, ROM $360000-$36FFFF (64 KB) |

**Grow and Mow** is a lawn-mowing game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

A garden is seen from above, framed by a row of small bushes. Long dark grass covers it, and among it stand round green bushes, rows of shrubs with red flowers and a round blue pond. The player steers a man in blue with orange hair who pushes an orange lawn mower. Where he has been, the grass turns light green.

Seen in testing:

- The score rises as grass is cut, by a few points per stretch of lawn (e.g. **00008**, **00013**, **00018**).
- A small white cloud with rain drifts over the garden.
- The clock counts down from **100**. When it reached **000** in one run, **FALL** appeared in large orange letters, one of the three lives was lost, and the stage started again with all the grass grown back.

The same game appears as *Grass Cutter* on the *25 Games* plug-and-play unit. That description has the player cut all the grass with a lawn mower within 99 time units; a fast-moving cloud passes several times during a stage and makes mowed areas grow back, and running out of time costs a life.[^pp25] Regrowth under the cloud could not be confirmed from the recorded frames.

## Screens

- **Title:** a landscape: a white lighthouse with a black top and a small house, trees, blue mountains, a pond and clouds. It has no text. It is shown whenever the game is started from the menu and stays until A is pressed, which starts stage 1; Start, B and Select do nothing on it.
- **Play:** the garden with the status bar above.
- **Stage failed:** **FALL** in large orange letters over the garden.
- **Pause:** **PAUSE** in large orange letters over the garden.

## Status bar

A green strip at the top of the screen:

- **STAGE** and the stage number in two digits (**01**).
- Small figures of the mower man, one per life (three at the start).
- **TIME** in three digits.
- **SCORE** in five digits.

## Later stages

The game has nine stages. The stage number is kept in $057A; after the last stage, when it reaches 10, the game draws an ending ($A655) and goes back to the title. Random play never finished stage 1, so stages 2-9 were seen by making the game start at a later stage (the `LDA #$01` at $A5CE, file offset $3665CF, changed to 2-9).

The clock starts at **100** in stages 1-3, **070** in stages 4-6 and **050** in stages 7-9 (table at $AE7A). The gardens of stages 2-9 come in three layouts, each used again three stages later:

- Stages 2, 5 and 8: a blue pond at the lower left, a round blue fountain in the middle and a large bush at the top right.
- Stages 3, 6 and 9: the round fountain at the top right, a curve of shrubs with red flowers and a clump of large bushes at the lower left.
- Stages 4 and 7: a large bush at the top left, the fountain on the right and a clump of large bushes at the lower left.

The rain cloud was seen in stage 3.

| ![Stage 2](../../wiki/images/Grow_and_Mow_level_2.png) | ![Stage 3, with the rain cloud](../../wiki/images/Grow_and_Mow_level_3.png) | ![Stage 4](../../wiki/images/Grow_and_Mow_level_4.png) |
|---|---|---|
| Stage 2 | Stage 3, with the rain cloud | Stage 4 |

| ![Stage 9](../../wiki/images/Grow_and_Mow_level_9.png) |  |  |
|---|---|---|
| Stage 9 |  |  |

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*
No run lost all its lives or finished the last stage, so these are candidates, not proven unused:

- Large grey lettering **GAME OVER** in the same style as **FALL** and **PAUSE** (tiles at about $363560).
- Another word in the same lettering, apparently **VICTORY** (tiles at about $363C40).

## Notes

- **FALL** is apparently a misspelling of "FAIL".

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Grow_and_Mow_stage_0.png) | ![Stage 1](../../wiki/images/Grow_and_Mow_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g40_grow_and_mow`, ROM $360000-$36FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- A free-scroll routine at $D11C, which would scroll the map with the d-pad, is never called.
- **Sound effects never played.** The game only requests the music (sound $28) and sound $08, so the sound effects $06, $07, $09 and $0D-$0F, which have complete headers and streams, are never heard. Read from the code; not checked in the emulator.

*Categories: VG Pocket 50-in-1, Wits games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
