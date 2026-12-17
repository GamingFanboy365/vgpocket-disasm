<!-- Generated from wiki/Sky_Fighter.wiki by tools/wiki2md.py; do not edit. -->

# Sky Fighter

| Sky Fighter |  |
|---|---|
| **Category** | Shooting (slot 4 of 6) |
| **Genre** | Vertically scrolling shooter |
| **Program** | `g14_sky_fighter`, ROM $140000-$15FFFF (128 KB) |

**Sky Fighter** is a vertically scrolling shooter on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Shooting category of the [boot menu](Boot_menu.md).

## Gameplay

The player flies a small red fighter over scrolling jungle: dark green forest with patches of pink and yellow flowers, palm-like trees, stretches of orange sand with dark craters, and a small blue pond. The fighter fires pairs of shots straight ahead.

Seen in testing:

- **Enemies:** white jet fighters that fly in a diagonal line of three, and white-and-blue planes with red markings that come in from the top of the screen.
- **Explosions** are small orange-and-white bursts.

Most of the recording time was spent on the pause screen, as Start was pressed early in all three runs; one run stayed paused for its whole length. In another run the game ended with **GAME OVER** and a new game then began.

## Screens

- **Start:** the game opens directly on the jungle. No title screen was seen.
- **Play:** the scrolling jungle with enemies.
- **Pause:** **PAUSE** in large pale green letters over the play area.
- **Game over:** **GAME OVER** on two lines in pale green letters with a purple shadow, over the play area. It stays on screen until A is pressed, which starts a new game at once; Start does nothing on it.

## Status bar

There is no separate status bar; two numbers are drawn over the play area:

- The score in five white digits at the top (e.g. **00050**). Scores seen are multiples of 10.
- At the bottom right, a small striped red and yellow **E** and a two-digit number (e.g. **49**). The number went down and up again during play (49, then 03 just before a game over, later 58, 69 and 27), so it apparently shows the fighter's energy.

## Graphics not seen in testing

Random play only saw the opening jungle, so these are candidates for later parts of the game, not proven unused:

- Grey background tiles of angular, metallic-looking structures (tiles at $1400C0 and $140640).
- Pale, almost white terrain tiles unlike the jungle (tiles at $1422C0 to $143B40).
- White and grey sprite tiles that do not match any enemy seen, possibly larger enemies (tiles at $150240 to $152B40, the largest run at $152B40).

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Sky_Fighter_stage_0.png) |
|---|
| Stage 0 |

## Technical

Program `g14_sky_fighter`, ROM $140000-$15FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- A second restart routine ($C2BC) and two sound helpers ($E513, $E519) are never called.
- The stub at $C2FA is a four-entry jump table whose entries all point at `RTS`; it has no reference either.
- In `DrawAllSprites`, the `BCC` after `INC $0853 / LDA #$02` ($C4C5, $C4D4) tests the carry left by the earlier `CMP $0853`; on the equal path the carry is always set, so the `INC` is always undone at once.
- The 18-shot ring fired by one stage 2-3 enemy ($B4F6) stops every shot in flight and then looks for free shot slots with no upper limit; with 15 or more shots on screen it would write past the shot table. In play no shots were on screen when it fired, so this was only seen when forced. The loop that clears the shots when a boss dies ($AC65) never steps its index, so the leftover shots freeze until the next stage.
- When an enemy aims a shot at the player, the code that halves a fast shot's speed tests two bytes left by another enemy type ($0834/$0835) instead of the shot's Y speed ($0836/$0837), probably a typo. How often this changes a shot in play has not been measured.
- When an enemy fires a spread of three shots, only the first goes into a free shot slot; the other two take the next two slots whether or not a shot is already there, so shots on screen can vanish ($A8EE, $A921). In emulator runs this happened one to three times per stage.
- The game draws its stages from scrolling maps. Its stage loader (`LoadStage`, $E662), the only caller of the code that draws a stage's screens, is called only from a routine ($E4A8) that nothing calls, so the game's single stage record is never read.

*Categories: VG Pocket 50-in-1, Shooting games*
