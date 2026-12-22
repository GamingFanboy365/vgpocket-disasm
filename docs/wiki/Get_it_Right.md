<!-- Generated from wiki/Get_it_Right.wiki by tools/wiki2md.py; do not edit. -->

# Get it Right

| Get it Right |  |
|---|---|
| **Category** | Action (slot 1 of 5) |
| **Genre** | Sliding-piece colour puzzle |
| **Program** | `g21_get_it_right`, ROM $220000-$23FFFF (128 KB) |

**Get it Right** is a sliding-piece colour puzzle on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Action category of the [boot menu](Boot_menu.md).

## Gameplay

The play area is a black board in a green and orange frame, on a background of cracked grey stone. On the board six round sockets stand at the corners of a hexagon. Dotted lines join each socket to its neighbours and, through the centre of the board, to the opposite socket. Each socket has four short rays in its own colour: green (top), blue (upper right), magenta (lower right), grey (bottom), dark red (lower left) and orange (upper left).

Five coloured pieces, shaped like cushions, sit on five of the sockets: magenta, orange, green, yellow and blue. At the start of a round the grey socket at the bottom is empty, and the pieces are on sockets of other colours (for example the magenta piece on the green socket and the green piece on the orange socket). An orange pointing hand serves as the cursor and moves freely over the screen.

Seen in testing:

- A piece moves along a dotted line into the empty socket: in one run the blue piece moved from the magenta socket to the grey one, leaving the magenta socket empty. Since most piece colours match a socket colour, the aim is apparently to move each piece onto the socket of its own colour.
- The clock counts down from 150. When it ran out, one heart was lost, the board went back to its starting position and the clock restarted at 150.
- In one paused frame four of the pieces were not drawn, leaving their sockets visible, so the pieces apparently blink at some moments.

## Screens

- **Title:** a picture with no text: a round cream-and-pink creature with a curled antenna sits on a green field between two low brick walls, holding up a stack of coloured cushions (magenta, yellow, blue and green) while a red one flies off to the side, under a blue sky with clouds. A starts the game; Start, B and Select do nothing on this screen.
- **Play:** the board with the status bar above it.
- **Pause:** **PAUSE** in large red serif letters with a white outline across the board, with the pointing hand below it.

## Status bar

A row across the top of the screen:

- An orange bar with small red hearts (two at the start, one after the clock had run out once), ending in a black heart behind red bars, apparently the lives.
- **01** between two pairs of blue bars, apparently the round number.
- **TIME** in green and white letters and the remaining time in three digits (starting at **150**).

## Fail, game over and victory

Seen in later recordings:

- **Fail:** when the clock runs out, **FAIL** appears on the board in red serif letters with a white outline, and a heart is lost.
- **Game over:** when the last heart is gone, **GAME OVER** appears across the board in large outlined green and orange letters.
- **Victory:** after the twentieth board **VICTORY** appears on the board in the same serif letters. It was first seen in a copy of the ROM in which every board counts as solved at once (file offset $23C883, $C7 to $93, which points the first entry of the board-state jump table at the entry for a solved board). Since then play with scripted input has solved all twenty boards in the unmodified game, and the same screen came.

The game has twenty boards (the level counter $0618 runs from 0 to 19, `CMP #$14`); all of them were drawn by changing the starting level in a copy of the ROM.

| ![FAIL](../../wiki/images/Get_it_Right_fail.png) | ![GAME OVER](../../wiki/images/Get_it_Right_game_over.png) | ![VICTORY (patched ROM)](../../wiki/images/Get_it_Right_victory.png) |
|---|---|---|
| FAIL | GAME OVER | VICTORY (patched ROM) |

## Graphics not seen in testing

![Sprites the game never draws: a heart and three dots](../../wiki/images/Get_it_Right_unused_sprites.png)\
*Sprites the game never draws: a heart and three dots*

8,192 bytes of the game's tiles were never displayed in testing. The game's tables and code show which of them it uses.

The game keeps its boards and its lettering as blocks on spare screens, in two sets with their own tiles: the first for boards 1 to 13, the second for boards 14 to 20. Each set has its own **GAME OVER**, **FAIL**, **PAUSE**, **PASS** and **VICTORY**.

Used, but not reached in testing:

- **FAIL, PAUSE and GAME OVER of the second set** (29 tiles in $227AA0-$227BDF and $22AD80-$22B0FF), for a clock that runs out, a pause or a last life lost on boards 14 to 20. They were shown in the emulator with a copy of the ROM that loads the second set from the first board on (file offset $23C834 changed from `0D` to `00`).
- **One tile of a flame.** The top left tile of the large red flame ($238960), which holds only five pixels. The flames are drawn in place of the pieces when they flash; the rest of this flame was displayed.

Unused:

- **VICTORY of the first set** (24 tiles at $2298C0-$229BBF). **VICTORY** comes only after board 20, when the second set is loaded, so the first set's copy can never be shown. The second set holds the word twice: the one the game shows, and a leftover at the place it has in the first set ($22B8C0-$22BBBF).
- **A heart and three dots.** A red heart as a sprite (4 tiles at $2390E0-$23915F) and three small dots (3 tiles at $239160-$2391BF). No call draws them: the hearts of the status bar are background blocks, and the dot that runs ahead of a moving piece is the next sprite after these.
- **Leftover copies.** Copies of displayed tiles that no screen uses: in the second set ($22B520-$22BE5F, with the second **VICTORY**) and in the tile set of the title ($2347A0-$235FFF, copies of tiles of the two board sets). With a plain white filler tile beside the lettering of the first set ($225E60) and two stray tiles ($227FC0-$227FFF) they are 195 tiles, 6,240 bytes.

## Stages

The game's stage table has 3 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Get_it_Right_stage_0.png) | ![Stage 1](../../wiki/images/Get_it_Right_stage_1.png) | ![Stage 2](../../wiki/images/Get_it_Right_stage_2.png) |
|---|---|---|
| Stage 0 | Stage 1 | Stage 2 |

## Technical

Program `g21_get_it_right`, ROM $220000-$23FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- Two routines have no reference in the game's banks: $C7B7, which stops the sound, and $C7BD, a complete title loop.

*Categories: VG Pocket 50-in-1, Action games*
