<!-- Generated from wiki/Go_Bang.wiki by tools/wiki2md.py; do not edit. -->

# Go Bang

| Go Bang |  |
|---|---|
| **Category** | Wits (slot 14 of 31) |
| **Genre** | Five-in-a-row board game against the computer |
| **Program** | `g32_go_bang`, ROM $2E0000-$2EFFFF (64 KB) |

**Go Bang** is a five-in-a-row board game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The game is played on a brown wooden board with a grid of 13 by 13 lines and four star points. Black and white stones are placed on the intersections, one at a time, by the player and the computer. A white square bracket marks the cursor position, and it is usually seen over the stone placed last. The recordings do not show clearly which colour the player has.

Before play the player chooses **★EASY★** or **★HARD★**, and the chosen level is shown beside the board. Each game is one round; at the end **LOSE** appears over the board in large purple letters, the **LOSE** counter goes up, the board is cleared and the next round starts. In one recording the computer's white stones formed an open row of four shortly before a lost round. In several other frames that show **LOSE**, no row of five stones of either colour is visible, so a round is also lost in another way: when the **TIME** counter runs out. In later runs with scripted input rounds were won, lost and drawn; a round is drawn when 112 stones lie on the board and nobody has five in a row.

When several moves look equally good, the computer always takes the one furthest up and then furthest left. A routine that should prefer the centre has a bug and never does.

From time to time the game went back to the difficulty menu. One way this happens: if no stone is placed at all after the game starts, **TIME** counts down from **30** to **00** (about one step a second), **OVER** appears over the empty board in purple letters, the **LOSE** counter becomes **01**, and about two seconds later the difficulty menu returns.

## Screens

- **Menu:** a large yellow sun with rings over an orange sky, above a board in perspective with black and white stones on it. Two green buttons, **★EASY★** and **★HARD★**, are chosen with a small red flag. Down moves the flag to **★HARD★** and A starts the game at the chosen level; Start does nothing on this screen. No title text is shown.
- **Play:** the board on the left and the counters on the right.
- **Round lost:** **LOSE** in purple letters over the board.
- **Time out:** **OVER** in purple letters with a white edge in the middle of the board, when the time runs out before any stone has been placed; the difficulty menu follows.

| ![OVER after the time ran out](../../wiki/images/Go_Bang_over.png) |
|---|
| OVER after the time ran out |

## Status bar

A column to the right of the board:

- **EASY** or **HARD** in orange letters: the chosen level.
- **TIME**: counts down from **30** and goes back to 30 during play.
- **ROUND**: the number of the round, in two digits, starting at **00**.
- **WIN**, **LOSE** and **DEUCE**: the number of rounds won, lost and drawn, in two digits.

## Graphics not seen in testing

![Sprites the game has but never draws: CONTINUE, PAUSE, TIME, YOU, the YES and NO buttons, EASY and HARD as sprites, and the two stones as sprites](../../wiki/images/Go_Bang_unused_lettering.png)\
*Sprites the game has but never draws: CONTINUE, PAUSE, TIME, YOU, the YES and NO buttons, EASY and HARD as sprites, and the two stones as sprites*

About 7 KB of the game's tiles were never displayed in testing. The game's own tables and code show which of them it uses.

Used, but not reached in testing:

- **Stones on the edge of the board.** Sixteen tiles of stones drawn over the outer lines and corners of the board (in $2E2800-$2E2B7F). The game copies a stone to the screen as a block of 2 by 2 tiles and takes a different block for each kind of point: the middle, the four edges and the four corners, for each colour (tables at $CFEA and $D0CA). In testing no stone was placed on some of the edge and corner points.
- **WIN and DEUCE.** The words **WIN** and **DEUCE** in the purple lettering of **LOSE** and **OVER** (tiles in $2E8600-$2E887F). **WIN** is drawn at the end of a round when the row of five is the player's (the routine at $CCE1), and **DEUCE** after 112 stones with no winner ($CDA3). No round was won or drawn in the recordings; both words were seen in later runs.

Unused:

- **A second copy of the menu picture's board.** 140 tiles at $2E2E00-$2E3FFF, in the tile set of the play screen. Every one is the same, byte for byte, as a tile of the lower part of the menu picture (the board in perspective with its stones). The menu draws its own copy from another part of the ROM, and neither screen of the play stage uses these tiles.
- **YES and NO buttons.** Four oval buttons: **YES** and **NO**, each in blue and in red (sprite frames 23 to 26; tiles at $2E8880-$2E8BBF). They are apparently for a question after a round, with the chosen answer shown in red. No code draws these frames: after a round the game clears the board and starts the next one without asking.
- **CONTINUE, PAUSE, TIME and YOU.** Four more words in the purple lettering (frames 22, 31, 19 and 32). The words share letter tiles with **WIN** and **DEUCE**; the letters only they use are at $2E86C0-$2E873F and $2E9140-$2E91DF. No code draws these frames. The **TIME** on the screen is part of the background, and **YOU** is apparently left from a **YOU WIN** or **YOU LOSE** message.
- **Sprite versions of the stones and the level.** A white and a black stone, the words **EASY** and **HARD** in orange letters, and a small red cross, all as sprites (frames 0 to 4; tiles in $2E8000-$2E835F). The game draws stones and the level word as background tiles instead. A routine at $CD02 would draw **EASY** or **HARD** as a sprite beside the board, but nothing calls it.

## Notes

- **DEUCE** is apparently used to mean a drawn round.
- The difficulty word is drawn in a font in which the A of **HARD** and **EASY** looks like an 8.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Go_Bang_stage_0.png) | ![Stage 1](../../wiki/images/Go_Bang_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

![The unused routine at $CD02 called in patched copies of the ROM: EASY (left) and HARD (right) drawn as sprites beside the board.](../../wiki/images/Go_Bang_unused_sprite_labels.png)\
*The unused routine at $CD02 called in patched copies of the ROM: **EASY** (left) and **HARD** (right) drawn as sprites beside the board.*

Program `g32_go_bang`, ROM $2E0000-$2EFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- **A sprite label for the level.** A routine at $CD02 (bank $176) that nothing calls draws **EASY** or **HARD** as a sprite at the right of the board (sprite 2 at Y $20 or sprite 3 at Y $40, X $E4), chosen by the difficulty. The game now writes the word into the background there. Seen by calling the routine in patched copies of the ROM.
- **Five songs with no pointer, and a silent menu.** The sound pointer table ($977E, bank $175) ends after sound $27. The bytes after it are five complete three-channel songs (headers $97CE, $9936, $9A59, $9B6F and $9D5C) that no pointer leads to; the same songs are in other games' sound banks. The difficulty screen asks for request $01, which leads to sound $29, whose pointer would be read from the first of these headers, so the driver finds no valid sound and the screen is silent.
- **No preference for the centre.** `BreakTieByCentreDistance` ($C8B7, bank $176) should take the cell nearer to the centre when two score the same, but it does not store the second cell where the distance routine ($CBCB) looks for it ($BB), so it measures the same cell twice and never changes its choice. With the missing store added in a copy of the ROM the computer answers a stone in the upper left on the side towards the centre.
- **A second test for a draw that never decides.** The code also counts the empty cells and would call a draw below 48, but it counts the first 169 bytes of a board that is stored 16 cells wide ($CD87), 43 of which are never on the board. The round has long ended by the number of stones.

*Categories: VG Pocket 50-in-1, Wits games*
