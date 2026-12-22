<!-- Generated from wiki/Fun_Moves.wiki by tools/wiki2md.py; do not edit. -->

# Fun Moves

| Fun Moves |  |
|---|---|
| **Category** | Wits (slot 18 of 31) |
| **Genre** | Match-three puzzle |
| **Program** | `g19_fun_moves`, ROM $1E0000-$1FFFFF (128 KB) |

**Fun Moves** is a match-three puzzle on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

Before play, the player picks one of three sets of pieces: **FIGURES**, **FRUITS** or **FLOWERS**. The figures set was the one played in the random recordings. Its pieces are simple shapes: a red ball, a blue ball, an orange diamond, a yellow-green square, a green triangle pointing down and a pale blue triangle pointing up. The fruits set has a peach, cherries, a pear, an orange, a red apple and a bunch of bananas. The flowers set has a pale pink blossom, a pink rose, a dark red bud, a yellow-green flower, a pink many-petalled flower and an orange flower. The portrait beside the board is the face shown next to the chosen set on the selection screen.

The board is a grid of 7 by 7 pieces on a light blue panel. It is filled at the start of the level, and the starting layout looked the same in every recording. A small square cursor of four white corners moves over the board. In one recording, a diamond and the square below it swapped places. That made a row of three orange diamonds, which turned into white sparkles and disappeared.

Above the board, three small circles sit at the left end of a red-and-white bar that grows towards the right. Fewer circles were shown later in a game (three, two, then one).

The game does not notice when no match is possible any more. The board then stays as it is until the time has run out for every chance left.

![A board on which no swap makes a row of three, reached in the unmodified game](../../wiki/images/Fun_Moves_no_move_left.png)\
*A board on which no swap makes a row of three, reached in the unmodified game*

The same game appears as *Move Fun* on the *25 Games* plug-and-play unit.[^pp25] That description has the same Play and high-score options and the same choice of figures, fruits or flowers. There, the player moves pieces to make rows of at least three, which earns points and extra time. The bar at the top is the time left; when it reaches the right end a chance is lost, and the game ends after three lost chances. The first level needs 30 pieces, and each later level needs 10 more.[^pp25] This matches the circles, the bar and the **TOTAL 30** seen here.

## Screens

- **Title:** a dark green background patterned with apples, with a blue ribbon banner decorated with red flowers and pink bows. There is no game name. Below the banner are three buttons: a red apple marked **PLAY**, a pink flower marked **SCORE** and a green square marked **EXIT**. The chosen button rocks from side to side; Right and Left move the choice and A confirms it. Start, B and Up/Down do nothing here. A small green apple wanders over the screen; it does not follow the choice.
  - **PLAY** opens the piece selection.
  - **SCORE** opens the high-score table.
  - **EXIT** blacks out the screen and returns to the game list of the console's [boot menu](Boot_menu.md).
- **Score:** a high-score table headed **SCORE** in multicoloured letters, with the columns **LIST**, **SCORE** and **LEVEL**. The table holds eight preset entries, from **1ST 050000 08** down to **8TH 005000 01**, and ends with **YOUR SCORE 000000**. The background is pale orange with apples, oranges and diamonds. A returns to the title with **SCORE** still chosen; B does nothing, and with no press the table stayed on screen (over six seconds in testing).
- **Piece selection:** **PLEASE SELECT** in green letters, above three buttons: **FIGURES** with a boy's face, **FRUITS** with a girl's face and **FLOWERS** with a girl in a pink hat. A green apple marks the current choice; Down moves it and A starts the game with that set.
- **Play:** the board, with the panels described below.
- **Game over:** **GAMEOVER** in large letters of different colours across the middle of the board. The portrait oval is empty, no circles are left above the bar, and the bar has reached the right end. This was seen in one of eight later random runs (score **00250**, **COUNT 02**).

| ![High-score table](../../wiki/images/Fun_Moves_score.png) | ![Board with the fruits set](../../wiki/images/Fun_Moves_fruits.png) | ![Board with the flowers set](../../wiki/images/Fun_Moves_flowers.png) |
|---|---|---|
| High-score table | Board with the fruits set | Board with the flowers set |

| ![Piece selection](../../wiki/images/Fun_Moves_please_select.png) | ![Game over](../../wiki/images/Fun_Moves_game_over.png) |  |
|---|---|---|
| Piece selection | Game over |  |

## Status bar

- Top left: a striped **DJ** logo.
- Top: a rounded strip showing nine pictures, three from each set: a red ball, an orange diamond and a yellow-green square; an apple, cherries and a banana; and three flowers.
- Under the strip: the circles and the time bar.
- Left: a portrait of the boy from the selection screen in an oval frame.
- Under it: **SCORE** (five digits), **LEVEL** (**01**), **COUNT** (**00**) and **TOTAL** (**30**).

## Graphics not seen in testing

![The pause panel, which the game never shows.](../../wiki/images/Fun_Moves_unused_pause.png)\
*The pause panel, which the game never shows.*

![Poses of the three characters that are never shown: cheering, sitting sad and waving.](../../wiki/images/Fun_Moves_unused_poses.png)\
*Poses of the three characters that are never shown: cheering, sitting sad and waving.*

The recordings never displayed 14,144 bytes of this game's pictures. Sorting them by what the program does with them gives 768 bytes that the game uses and 13,376 bytes that it cannot show.

- **Flower pieces changing places** ($1F5800-$1F5AFF, 768 bytes): the six pieces of the flowers set as drawn while two of them swap. **Used.** Choosing **FLOWERS** and swapping pieces shows them (checked in the emulator).
- **Pause panel** ($1F3000-$1F35BF, 1,472 bytes): a pink panel reading **PAUSE** above an A button and **EXIT**. **Unused.** The object that draws it is created only by a pause routine at $E8E7 that nothing calls; in the emulator, Start does nothing during play. A second copy of the same tiles follows the character poses ($1F2AC0-$1F2FFF, 1,344 bytes) and is on no sprite at all.
- **Poses of the character beside the board** ($1F0A40-$1F2A7F, 5,184 bytes in pieces). Each of the three characters has a cheering pair of frames, a sad pair (the boy sitting down) and extra waving frames. **Unused**, for three reasons:
  - The cheering frames are chosen only while a match flashes. During the flash the routine that draws the match leaves the object loop at the wrong slot, so the character's own routine is skipped until the flash is over. In the emulator the character kept its two standing frames through a double match.
  - The sad frames are chosen when the game is over, but the game removes every object in the same step that ends it, so the character is gone before it could change. The lists for the two girls also name one of the boy's frames.
  - The waving frames (frames 53, 57, 62, 63, 65, 66, 70, 72 and 73 of the sprite table) are in no animation.
- **Copies of sprite tiles** (992 bytes in small runs between $1F0F40 and $1F27FF): the same bytes as tiles used elsewhere on the sheet, on no sprite. **Unused.**
- **Second copy of the selection screen** ($1EAEE0-$1EBFDF, 4,352 bytes): the **FIGURES**, **FRUITS** and **FLOWERS** buttons and the three faces, byte for byte as in the selection screen's own set, stored after the SCORE table's lettering. The SCORE screens use none of them. **Unused.** One more tile at $1E7FE0 (32 bytes) is the last tile of the selection screen's set and is on no screen.

## Notes

- The game is listed as **Fun Moves** in the menu; the title screen shows no name.
- One recording ended in a different game, a table game with a rabbit and the labels **1P** and **TIME 60**. The player apparently left through **EXIT**, and the random input then started another game from the menu. Choosing **EXIT** on the title does return to the boot menu.

## Stages

The game's stage table has 4 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Fun_Moves_stage_0.png) | ![Stage 1](../../wiki/images/Fun_Moves_stage_1.png) | ![Stage 2](../../wiki/images/Fun_Moves_stage_2.png) |
|---|---|---|
| Stage 0 | Stage 1 | Stage 2 |

| ![Stage 3](../../wiki/images/Fun_Moves_stage_3.png) |  |  |
|---|---|---|
| Stage 3 |  |  |

## Technical

- **A column match changes the high-score table.** The list the game keeps while it removes a column match ($A8A5, bank $0FC) runs into the record table, so every column match overwrites part of the first record. After one column match on the starting board, the SCORE screen showed **1ST 011600** instead of **050000**. The table is only set up at power-on, so the change stays.
- **A big cascade freezes the game.** The list of row matches has room for five. When one refill makes six row matches, the game writes over its own lists, sparkles appear over the status panel and the board stops taking moves until time runs out, leaving a garbage high-score table. Seen in the emulator with a starting board patched to make such a cascade; not seen in play.

Program `g19_fun_moves`, ROM $1E0000-$1FFFFF. Built on the [JungleTac kernel](JungleTac_kernel.md).

- A free-scroll routine at $C239, which would scroll the map with the d-pad, is never called.
- **The character never cheers.** The character beside the board has cheering frames for the time a match flashes, but the routine that draws the flash ($A2E2, bank $0FC) returns to the object loop with the X register changed, so the loop skips the character's slot until the flash is over. The sad frames for the end of the game are never shown either, because the game removes every object in the same step that ends it. Seen in the emulator: the character kept its two standing frames through a double match (see [Graphics not seen in testing](#graphics-not-seen-in-testing)).
- **No pause.** The kernel's pause routine ($E8E7), the only code that creates the **PAUSE** panel object, is never called; Start does nothing during play.
- Four hit-test loops of the kernel's collision library ($D622, $D654, $D686 and $D6B8) are linked in without a caller. The loop at $D654 starts its index at 15 and stops when it reaches 15 again after `INY`, so it would run through all 256 values if it were ever called.
- **A new record replaces the one below it.** At game over `EnterScoreInRecordTable` ($B98C, bank $0FC) writes the score over the first lower record of the eight at $0654 without moving the lower ones down: with the starting table, a score of 43690 gives 50000, 43690, 30000 … 5000, and the 40000 record is lost. The new record's LEVEL column gets the COUNT value instead of the level. Checked in the emulator, with the score set by patching a copy of the ROM.

*Categories: VG Pocket 50-in-1, Wits games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
