<!-- Generated from wiki/Bulls-eye.wiki by tools/wiki2md.py; do not edit. -->

# Bulls-eye

| Bulls-eye |  |
|---|---|
| **Category** | Sports (slot 1 of 4) |
| **Genre** | Archery game |
| **Program** | `g39_bulls_eye`, ROM $350000-$35FFFF (64 KB) |

**Bulls-eye** is an archery game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Sports category of the [boot menu](Boot_menu.md).

## Gameplay

The field is a green lawn seen from above. An archer in red lies at a white shooting line on the left and shoots arrows to the right. The target stands at the right edge, seen edge-on as a thin blue and white arc against a black strip, and moves up and down. A front view of the target (blue, white and red rings with an orange centre) is shown in a box at the top right; after a hit, a small black **×** on it marks where the arrow struck.

Seen in testing:

- At the start of a game the wind box shows a changing value (**WIND ↓4**, then **WIND ↑5**) before it settles (on **WIND ↑7** in one run and **WIND ↑3** in another), apparently chosen by the player.
- The **ANGLE** display changes between shots (values from **00.00°** to **10.00°** were seen), apparently the aim.
- A game has three tries. Each arrow's points appear in the **SCORE** box on the field (20, 40, 100 and 150 were seen), and the points of a try add up in its row at the bottom (for example **0040**, **0210**, **0310**, **0460**, **0500** during one first try). Between tries the archer is shown standing; his pose depends on the result (see [Technical](#technical)).
- After the third try of one run, the field showed **SCORE** and **0500** in white letters and the bottom **SCORE** changed to **00500**: the best of the three tries (0500, 0060 and 0200), apparently. This was below the **QUALIFY** value of **1200**, and the game ended; the next frames show [Road Works](Road_Works.md), apparently because the game returned to the [boot menu](Boot_menu.md) and the random button presses started another game.
- In a later test run an arrow struck the orange centre of the target. It scored **600**, and a small white speech bubble with **NICE** in red appeared above the **SCORE** box.

The same game appears as *Golden Arrow* on the *25 Games* plug-and-play unit. That description has the player shoot arrows at a moving target and reach a qualifying score to go on to the next round, otherwise the game ends; at the start of a round the player picks the wind strength from an on-screen meter, and a positive wind blows the arrows upward and a negative one downward.[^pp25]

## Screens

- **Level start:** **Level 1** in small white letters and **READY** in red letters over the field. No title screen was seen.
- **Play:** the lawn, the archer and the moving target, with the panel below.
- **Result:** **SCORE** and the result in white letters in the middle of the field.
- **Pause:** **PAUSE** in red letters over the field.
- **Pass:** **PASS** blinking in red letters with a dark outline in the middle of the field, after a try that reached the qualifying score.
- **Victory:** **VICTORY** in large red serif letters with white highlights over the field, after the seventh level.

| ![A hit in the centre: 600 points and NICE](../../wiki/images/Bulls-eye_nice.png) | ![Pause](../../wiki/images/Bulls-eye_pause.png) |
|---|---|
| A hit in the centre: 600 points and NICE | Pause |

## Status bar

On the field:

- Top left: a tall box holding a column of arrows, apparently the arrows left in the current try.
- Top: **ANGLE** and a value with two decimals and a degree sign, e.g. **ANGLE07.84°**.
- Top right: the front view of the target.
- Bottom: **WIND** with an up or down arrow and a digit, and a **SCORE** box with the points of the last arrow in three digits.

A black panel with a red frame below the field:

- **QUALIFY** (in red) and the score needed, **1200**.
- **SCORE** and the game score in five digits.
- **1st TRY**, **2nd TRY** and **3rd TRY** with the points of each try in four digits; a small red arrow points at the current try.

## Later levels

The game has seven levels. The qualifying score is read from a table by the level number ($057D): **1200** for level 1, then **1500**, **1800**, **2100**, **2400**, **2700** and **3000** for level 7. When the level number reaches 7, **VICTORY** is shown instead of a new level ($A59C).

Random play never reached the qualifying score. The first four pictures below were made in the emulator by setting the try score or the level number in RAM; the scores in the panel are therefore not real results. When a try reaches the qualifying score, the result (**SCORE 1200**) is shown in the field, and the next level starts with **Level 2** in small white letters and the new qualifying score in the panel. The field and the target look the same in every level seen.

| ![A try of 1200, the qualifying score of level 1](../../wiki/images/Bulls-eye_qualified.png) | ![Start of level 2](../../wiki/images/Bulls-eye_level_2.png) | ![Level 7, qualifying score 3000](../../wiki/images/Bulls-eye_level_7.png) |
|---|---|---|
| A try of 1200, the qualifying score of level 1 | Start of level 2 | Level 7, qualifying score 3000 |

| ![VICTORY after level 7](../../wiki/images/Bulls-eye_victory.png) |  |  |
|---|---|---|
| VICTORY after level 7 |  |  |

A later run reached the qualifying score of level 1 with inputs only; nothing in the ROM or RAM was changed. The wind was chosen with B, and each arrow was shot by holding A for 18 frames and letting go at a time found by search. Every arrow scored 350, and the first try made **2800**. After the try the archer stood with both arms raised. The field then showed **SCORE** and **2800** in white letters, and the bottom **SCORE** changed to **02800**. Then **PASS** blinked in red letters with a dark outline in the middle of the field, and level 2 began with **Level 2** and **READY**. In that picture the panel still shows **QUALIFY 1200**.

| ![The first try at 2800, with the archer standing](../../wiki/images/Bulls-eye_try_2800.png) | ![The result, SCORE 2800](../../wiki/images/Bulls-eye_result_2800.png) | ![PASS](../../wiki/images/Bulls-eye_pass.png) |
|---|---|---|
| The first try at 2800, with the archer standing | The result, SCORE 2800 | PASS |

| ![Level 2 and READY after PASS](../../wiki/images/Bulls-eye_level_2_ready.png) |  |  |
|---|---|---|
| Level 2 and READY after PASS |  |  |

## Graphics not seen in testing

*This list comes from random play.*
No random run reached the qualifying score, so these were candidates:

- Large grey lettering **NICE** (tiles at $354260), apparently shown after a good shot. A small **NICE** speech bubble was later seen after a hit in the centre of the target (see [Gameplay](#gameplay)); whether these large tiles are used was not checked.
- Lettering **PASS** (tiles at $355800), stored next to a word **FAIL** in the same style whose tiles were displayed in testing. It was later seen after a qualifying try, in red letters with a dark outline (see [Later levels](#later-levels)); the grey colour listed before came from the tile viewer's palette.

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Bulls-eye_stage_0.png) |
|---|
| Stage 0 |

## Technical

Program `g39_bulls_eye`, ROM $350000-$35FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- After a try the standing archer is drawn at X $30, Y $90, with frames $0A/$0B when the try reached the qualifying score, $0C/$0D when it did not, and $0E/$0F when all three tries failed.
- A free-scroll routine at $C88E, which would scroll the map with the d-pad, is never called.
- Like [Flying Fish](Flying_Fish.md), the game carries two speed-lookup library routines ($E671, $EB0F) built without their table address; neither is called.
- Bank $1AD is empty: apart from its first byte (the bank's number, as at the start of most banks) it holds only zeros.

*Categories: VG Pocket 50-in-1, Sports games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
