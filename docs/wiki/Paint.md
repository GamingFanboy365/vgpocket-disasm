<!-- Generated from wiki/Paint.wiki by tools/wiki2md.py; do not edit. -->

# Paint

| Paint |  |
|---|---|
| **Category** | Wits (slot 20 of 31) |
| **Genre** | Maze painting game |
| **Program** | `g42_paint`, ROM $380000-$38FFFF (64 KB) |

**Paint** is a maze painting game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The playfield is a maze of brown paths around orange-edged blocks, seen from above. A small pink striped figure moves along the paths and leaves them dark green behind it, so that the painted paths spread through the maze as it goes.

Several blocks hold pictures: a blue rabbit (top left), a spider (right), a blue snake-like squiggle (bottom), and a blue spotted creature with a round face lying in a nook on the right. An orange cat sits in a gap in the left edge of the maze. In the middle are two orange-and-black striped boxes, one holding a blue drop-shaped creature and the other an orange one, each with two eyes. Two cream-coloured bars cross the paths, one near the top and one near the bottom. The player can push them, the upper one up and down and the lower one left and right, and a creature that a bar runs over is caught.

Seen in testing (two of the three runs stayed on the pause screen almost throughout):

- A white digit in a block at the bottom right counted down **9**, **7**, **5**, **3**, **1** while the clock ran from **0199** to **0153**.
- In the last frame of that run the painted paths had been cleared except for a new stretch at the bottom, the clock read **0195**, the digit was back at **9**, and the blue and orange creatures were out of their boxes near the top of the maze. The **GAME OVER** lettering was among the graphics displayed during testing, so the game had apparently ended and started again in between; what ended it is not visible in the recorded frames.

Catching a creature gives a bonus that doubles each time, from 1 up to 8,192, and then stays at 9,999. Play with scripted input finished round 1 of the unmodified game.

## Screens

- **Play:** the maze, with the status column on the left. No title screen was seen.
- **Pause:** **PAUSE** in white letters above the striped boxes.
- **Pass:** a small **PASS** in white and yellow italic letters in the middle of the maze after a round, while the time left is counted into the score.
- **Victory:** a large **VICTORY** in cream serif letters in the same place after round 30.

## Status bar

A black column at the left edge, with the labels written from top to bottom and the numbers beside them, also read downward:

- **SCORE** and the score in seven digits (**0000000** throughout testing).
- **TIME** and the time in four digits, counting down from **0199**.
- **ROUND** and the round number in two digits (**01**).

## Later rounds

Random play never finished round 1. Rounds 2-30 were seen in the emulator by setting the round number ($05C9) in RAM. In all of them the maze has the same layout, the same pictures and the same creatures as in round 1; only the colour of the paths changes (dark blue, green, bright blue, orange, black, grey, dark green, violet, magenta, dark purple, olive and shades of brown). The colours repeat, but not in a fixed cycle. These are the colours of the stage-table entries shown under [Stages](#stages). The **ROUND** counter shows the round number in two digits.

The game has 30 rounds. When a round is cleared the code adds 1 to the round number ($B88D) and shows a short message; when that makes it $1F (31), after round 30, it shows a wider message instead, and a button press then returns to the [boot menu](Boot_menu.md) rather than starting another round ($B9E8-$BA0E).

Both messages were seen in a later run. The ends of the rounds were forced by RAM edits: the maze cells were set to painted (value 2, the value the game itself writes), and the round number was set to 30 while **PASS** was waiting. The ROM was not changed. Cells painted this way are not redrawn, so the maze looks unpainted in the pictures.

- After a round, a small **PASS** in white and yellow italic letters appears in the middle of the maze. The time left counts down to **0000** and is added to the score, and a button press starts the next round.
- After round 30, a large **VICTORY** in cream serif letters appears in the same place, with the same count-down of the time into the score. A button press then returns to the [boot menu](Boot_menu.md).

| ![Round 2](../../wiki/images/Paint_round_2.png) | ![Round 13](../../wiki/images/Paint_round_13.png) | ![Round 30](../../wiki/images/Paint_round_30.png) |
|---|---|---|
| Round 2 | Round 13 | Round 30 |

| ![PASS after round 1, with the time being counted into the score](../../wiki/images/Paint_pass.png) | ![PASS with the time counted down to 0000](../../wiki/images/Paint_pass_end.png) | ![VICTORY after round 30](../../wiki/images/Paint_victory.png) |
|---|---|---|
| PASS after round 1, with the time being counted into the score | PASS with the time counted down to 0000 | VICTORY after round 30 |

| ![VICTORY with the time counted down to 0000](../../wiki/images/Paint_victory_end.png) |  |  |
|---|---|---|
| VICTORY with the time counted down to 0000 |  |  |

## Graphics not seen in testing

About 1.2 KB of the game's tiles were never displayed in testing. The **PASS** and **VICTORY** lettering once listed here has been displayed since, after a round and after round 30.

![The stored pictures: each animal is there twice, in two poses, but the game only ever shows one of each](../../wiki/images/Paint_unused_pictures.png)\
*The stored pictures: each animal is there twice, in two poses, but the game only ever shows one of each*

Used, but not reached in testing:

- **The digit 0 of the small white sprite digits** (two tiles at $3859E0-$385A1F). The same ten digits show the lives and the bonus for catching a creature, which starts at **0001**. The recordings never caught a creature and never showed the lives at 0.

Unused:

- **A second pose of each picture in the maze** (34 tiles at $388F40-$38945F). The screen the game copies **PASS**, **GAME OVER** and **VICTORY** from also holds the maze's pictures, each of them twice: the blue rabbit, the blue spotted creature, the orange cat, the spider and the blue squiggle, the second time in a slightly different pose. They were apparently meant to make the pictures move. The maze itself already contains one of each pair, and the only blocks the code ever copies from this screen are the painted and unpainted path pieces and the three messages, so the other poses are never shown.

Not pictures: two of the tiles counted ($384660 and $384760) lie in a 1.5 KB stretch of a sprite page ($384200-$3847FF) that holds no graphics at all but leftover PC machine code (see [Leftover development files](Leftover_development_files.md)).

## Stages

The game's stage table has 13 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Paint_stage_0.png) | ![Stage 1](../../wiki/images/Paint_stage_1.png) | ![Stage 2](../../wiki/images/Paint_stage_2.png) |
|---|---|---|
| Stage 0 | Stage 1 | Stage 2 |

| ![Stage 3](../../wiki/images/Paint_stage_3.png) | ![Stage 4](../../wiki/images/Paint_stage_4.png) | ![Stage 5](../../wiki/images/Paint_stage_5.png) |
|---|---|---|
| Stage 3 | Stage 4 | Stage 5 |

| ![Stage 6](../../wiki/images/Paint_stage_6.png) | ![Stage 7](../../wiki/images/Paint_stage_7.png) | ![Stage 8](../../wiki/images/Paint_stage_8.png) |
|---|---|---|
| Stage 6 | Stage 7 | Stage 8 |

| ![Stage 9](../../wiki/images/Paint_stage_9.png) | ![Stage 10](../../wiki/images/Paint_stage_10.png) | ![Stage 11](../../wiki/images/Paint_stage_11.png) |
|---|---|---|
| Stage 9 | Stage 10 | Stage 11 |

| ![Stage 12](../../wiki/images/Paint_stage_12.png) |  |  |
|---|---|---|
| Stage 12 |  |  |

## Technical

- **The second creature can hang the game.** When the second creature is boxed in by a wall and the first creature in one particular spot, its search for a free direction ($B0DC, bank $1C1) has no end and runs on through memory, and the game freezes. This was shown in the emulator by setting the two creatures' positions; it was not seen in random play.

Program `g42_paint`, ROM $380000-$38FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- A free-scroll routine at $D0F4, which would scroll the map with the d-pad, is never called.
- **Sound effects never played.** The game's code only requests the music (sound $28) and sound $08, so its effects $06, $07, $09 and $0A are never heard. Checked in the emulator: in five runs of 9,000 to 15,000 frames the driver was only ever given the music and sound $08.
- All 13 stage records use nametable layout 1, so the kernel's drawing code for layouts 0, 2 and 3 never runs.

*Categories: VG Pocket 50-in-1, Wits games*
