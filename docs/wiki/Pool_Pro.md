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

The **=NEXT** ball in the status bar starts as the orange ball and later changed to the dark red ball once the orange one had gone, so the balls are apparently played in a fixed order, the lowest one first. In some frames all balls on the table are drawn white with black numbers (**1** to **6** in the one-player game), apparently to show their order.

## Screens

- **Title:** a blue "Pool Pro" logo in an orange frame, in which pool balls take the place of the letters O, with four coloured balls in the corners of the frame. Below it **ONE PLAYER** and **TWO PLAYERS**, an orange ball as the cursor, a group of four pool balls, and the line **PRESS A BUTTON TO START**, which is shown only in some frames (apparently blinking). Down moves the cursor to **TWO PLAYERS** and A starts the chosen mode; Start does nothing on this screen.
- **Cup selection:** four panels on a blue brick wall, each with a picture and a number: **WORLD CUP** (a pink planet, **7500**), **INTERCONTINENTAL CUP** (a city skyline, **6000**), **NATIONAL CUP** (grey tower blocks, **4400**) and **CITY CUP** (a white building, **2600**). Only **CITY CUP** was highlighted and its number lit; the other three numbers were greyed out. The highlight could not be moved: Up and Right left it on **CITY CUP**, and B did nothing. A starts the one-player game. The numbers are apparently the scores needed to win each cup.
- **Play:** the table with the control panel below it.
- **Round end and victory** (not reached in testing; see stages 4 and 5 under [Stages](#stages)): a tally on a blue brick wall with **POCKETED IN A ROW**, **NUMBER SEQUENCE** and **TOTAL**, and a picture of a man and a woman at a pool table framed by the words **POOLPRO** with **VICTORY** below. Both are loaded by the routine at $CBC7, which the play code jumps to (`JMP $CBC7` at $AB5F and $ACE5 of bank $10D); the victory picture then waits for A.

## Status bar

A yellow-green control panel below the table:

- Top left: **MIN** and **MAX** with a small ball moving between them, apparently the shot power.
- Left panel: **SCORE :** and four digits in the one-player game, **1UP :** or **2UP :** and two digits in the two-player game; below it a coloured ball and **=NEXT**, the next ball to hit. In the one-player game a row of small balls under the score shows seven at the start and fewer later, apparently the shots or chances left.
- Centre: a large cue ball in a round frame with a dot on it, apparently the point where the cue strikes the ball.
- Right: **CENTER**, and below it either a small Pool Pro logo or a picture of a player in a white shirt leaning over a cue.

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*
Random play never finished a rack or reached a second cup, so these are candidates, not proven unused:

- **Result texts.** Letters for **POCKET** and **ED IN A ROW** (around $20C340-$20C560), apparently "POCKETED IN A ROW"; the letters N, U, M, B, R, S, Q, C and E arranged as **NUMBRSQUNCE** (around $20D1A0), apparently the distinct letters of "NUMBER SEQUENCE"; **TOTAL** (around $20D6C0); and a few letters beginning **VICT** (around $20FB60).
- **Ball numbers up to 15.** A set of ball numbers **1** to **15** (around $20DB80); only nine balls were seen in any rack, so the numbers 10 to 15 apparently belong to a larger rack.
- **Large player pictures.** Large black-and-white drawings of people with cues (tiles from about $20E300 to $20FA00), larger than the player picture in the status bar.
- **Second copies of the cup screen.** Two further copies of the cup selection tiles (sheet rows 17-23 and 26-29, from about $204400 and $206800), apparently for other states of that screen.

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

*Categories: VG Pocket 50-in-1, Wits games*
