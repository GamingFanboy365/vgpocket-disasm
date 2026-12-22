<!-- Generated from wiki/Pool_Pro.wiki by tools/wiki2md.py; do not edit. -->

# Pool Pro

| Pool Pro |  |
|---|---|
| **Category** | Wits (slot 23 of 31) |
| **Genre** | Pool game seen from above |
| **Program** | `g20_pool_pro`, ROM $200000-$21FFFF (128 KB) |

**Pool Pro** is a pool (billiards) game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

A green pool table with six pockets, red cushions and white corners is seen from above, on a blue brick background. A line of small dots runs from the white cue ball across the cloth, apparently the aiming line. The control panel below the table shows the shot power and the next ball to hit.

The title screen offers **ONE PLAYER** and **TWO PLAYERS**. The two modes use different racks:

- **One player:** six coloured balls (orange, dark red, green, blue, purple and red) racked in a small diamond. The cup selection screen (see below) is shown before the one-player game. The score counts up in hundreds (**0200** was reached in one run).
- **Two players:** nine balls racked in a diamond (the six above plus pink, black and lilac). The game goes straight from the title to the table, with no cup selection. The players take turns, shown as **1UP** and **2UP**. At the start the panel reads **1UP :00**, and with no shot taken the number counted up by about one a second.

The **=NEXT** ball in the status bar starts as the orange ball and later changed to the dark red ball once the orange one had gone, so the balls are played in a fixed order, the lowest one first. In some frames all balls on the table are drawn white with black numbers (**1** to **6** in the one-player game), apparently to show their order.

## Screens

- **Title:** a blue "Pool Pro" logo in an orange frame, in which pool balls take the place of the letters O, with four coloured balls in the corners of the frame. Below it **ONE PLAYER** and **TWO PLAYERS**, an orange ball as the cursor, a group of four pool balls, and the line **PRESS A BUTTON TO START**, which is shown only in some frames (apparently blinking). Down moves the cursor to **TWO PLAYERS** and A starts the chosen mode; Start does nothing on this screen.
- **Cup selection:** four panels on a blue brick wall, each with a picture and a number: **WORLD CUP** (a pink planet, **7500**), **INTERCONTINENTAL CUP** (a city skyline, **6000**), **NATIONAL CUP** (grey tower blocks, **4400**) and **CITY CUP** (a white building, **2600**). Only **CITY CUP** was highlighted and its number lit; the other three numbers were greyed out. The highlight could not be moved: Up and Right left it on **CITY CUP**, and B did nothing. A starts the one-player game. The numbers are the scores needed to win each cup. Each cup won lights the next one; after the **WORLD CUP** the game comes back to this screen with only **CITY CUP** lit. All four cups were won in the unmodified game with scripted input.
- **Play:** the table with the control panel below it.
- **Round end and victory** (stages 4 and 5 under [Stages](#stages)): a tally on a blue brick wall with **POCKETED IN A ROW**, **NUMBER SEQUENCE** and **TOTAL**, and a picture of a man and a woman at a pool table framed by the words **POOLPRO** with **VICTORY** below. Both are loaded by the routine at $CBC7, which the play code jumps to (`JMP $CBC7` at $AB5F and $ACE5 of bank $10D); the victory picture then waits for A.

## Scoring and bugs

After a rack the tally adds 500 points for each ball that was part of a turn with two balls or more (**POCKETED IN A ROW**), and points for balls pocketed in the order of their numbers (**NUMBER SEQUENCE**), to the score of the rack.

- **A freeze.** If a ball other than the orange one lies on the cue ball's spot when the cue ball has to be put back, the game freezes and has to be switched off. This was seen in ordinary play, after two shots of a two-player game.
- **128,000 points for playing badly.** Whoever never pockets two balls in a row gets 128,000 extra points and wins the cup, because the program counts down from 0 and goes round 256 times. Six balls pocketed one at a time gave a total of **128600**; without a miss they give about 3,600.
- **Long sequences pay too little.** The second ball of a number sequence gives 600 points and every further one 300, although the code was written to give more for each ball.

| ![The frozen table: the dark red ball lies on the cue ball's spot](../../wiki/images/Pool_Pro_hang.png) | ![The tally after six balls with a miss after each: TOTAL 128600](../../wiki/images/Pool_Pro_tally_without_streak.png) | ![The tally of a World Cup rack](../../wiki/images/Pool_Pro_tally_world_cup.png) |
|---|---|---|
| The frozen table: the dark red ball lies on the cue ball's spot | The tally after six balls with a miss after each: TOTAL 128600 | The tally of a World Cup rack |

## Status bar

A yellow-green control panel below the table:

- Top left: **MIN** and **MAX** with a small ball moving between them, apparently the shot power.
- Left panel: **SCORE :** and four digits in the one-player game, **1UP :** or **2UP :** and two digits in the two-player game; below it a coloured ball and **=NEXT**, the next ball to hit. In the one-player game a row of small balls under the score shows seven at the start and fewer later, apparently the shots or chances left.
- Centre: a large cue ball in a round frame with a dot on it, apparently the point where the cue strikes the ball.
- Right: **CENTER**, and below it either a small Pool Pro logo or a picture of a player in a white shirt leaning over a cue.

## Graphics not seen in testing

![The tall digits that no code draws](../../wiki/images/Pool_Pro_unused_digits.png)\
*The tall digits that no code draws*

12,096 bytes of the game's tiles were never displayed in the recordings, which never finished a rack. (Later runs with scripted input won all four cups.) The game's tables and code show which of them it uses. (The result texts and the large pictures once listed here have been displayed since: they belong to the tally, game over and victory screens.)

Used, but not reached in testing:

- **Lit cup panels.** On the cup selection screen only **CITY CUP** is lit at first. The lit versions of the **WORLD CUP**, **INTERCONTINENTAL CUP** and **NATIONAL CUP** panels (129 tiles in $204480-$205B7F) are kept on the second half of that screen, and the game copies one more of them over the dark panels for each cup won. They were shown in the emulator with a copy of the ROM that takes three cups as won (`LDA #$03` in place of the four reads of the cup number at file offsets $21A1ED, $21A1FC, $21A259 and $21A2B6).
- **Balls 11 to 15.** The numbered balls **11** to **15** (5 tiles at $210340-$2103DF) and the numbers 12 to 15 in the tally's list of pocketed balls (4 tiles at $20DCE0-$20DD5F). The racks of the four cups have 6, 9, 10 and 15 balls; only the last one, the World Cup, has these.
- **Other frames and digits.** Five of the rolling frames of the green ball (5 tiles in $210AE0-$210BBF), the small digits 7, 8 and 9 of the shot counter and shot clock (3 tiles at $210DC0-$210E1F) and the lower halves of the tally digits 2, 3, 4, 5, 7 and 9 (5 tiles at $20DAE0-$20DB7F).

Unused:

- **Tall digits.** Black digits 1 to 9 and 0, twice as tall as the small ones (sprites $CE-$D7; 19 tiles at $2111C0-$21141F). No table and no instruction of the game gives these sprite numbers.
- **Leftover copies.** Several tile sets hold copies of another screen's tiles that no screen uses: tiles of the cup selection screen in the tile set of the table ($206CC0-$207B7F), and the lower part of the game over picture ($209740-$209FFF) at the end of the tile sets of the title ($20B740-$20BFFF), the tally ($20DD60-$20DFFF) and the victory picture ($20FD60-$20FFFF). With nine single stray tiles of the same kind they are 208 tiles, 6,656 bytes.

## Stages

The game's stage table has 6 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Pool_Pro_stage_0.png) | ![Stage 1](../../wiki/images/Pool_Pro_stage_1.png) | ![Stage 2](../../wiki/images/Pool_Pro_stage_2.png) |
|---|---|---|
| Stage 0 | Stage 1 | Stage 2 |

| ![Stage 3](../../wiki/images/Pool_Pro_stage_3.png) | ![Stage 4](../../wiki/images/Pool_Pro_stage_4.png) | ![Stage 5](../../wiki/images/Pool_Pro_stage_5.png) |
|---|---|---|
| Stage 3 | Stage 4 | Stage 5 |

## Technical

Program `g20_pool_pro`, ROM $200000-$21FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- A free-scroll routine in a switchable bank (file $21BEBB), which would scroll the map with the d-pad, is never called.
- In the shared sound driver (bank $10C, $8550-$855F) the `BNE` at $8557 is reached either from the `BNE` at $8550 or after `LDA #$0F`, so the zero flag is always clear and it always branches; the following `LDA #$1B / STA $0584` never runs. The same bytes are in every copy of the driver.
- The collision angle table ($D21E, bank $10E) has rows of 9 entries for distances 0-8, but it is looked up with positions taken at the end of the movement pass, when a ball may have moved one more step, so a distance of 9 occurs and the lookup reads the first entry of the next row (always 0). Seen in the emulator in long runs of random play.
- **The freeze** is in the loops at $A789-$A7E7 (bank $10D). They test the balls against the first spot ($4B, $60) and then ball 1 against the second ($3B, $60); when ball 1 is not there the second loop jumps back into the first at $A7AC. **The 128,000 points** come from `DEC $09EB / BNE` at $CC45 (bank $10E) with a count of 0. **The short sequence bonus** comes from the multiplication at $CD21, which shifts the run counter $06CB down to 0.

*Categories: VG Pocket 50-in-1, Wits games*
