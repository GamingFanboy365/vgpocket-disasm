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

The recorded runs never displayed 445 of the game's picture tiles (14,240 bytes). Each group was traced to the maps, the sprite number tables and the code that could draw it.

The game has four stages: jungle, sea with islands, and two over a desert that share one map. Each map scrolls to its top, where a large enemy appears. The recordings saw the first large enemy but never destroyed it, and they stopped before the top of the later maps.

**Used, but not reached in the recordings** (280 tiles, 8,960 bytes). All of these were drawn in a run with every kind of damage to the player's fighter patched out, which played the four stages through:

- **The top of the later maps** (30 tiles): 27 at $1428E0-$14335F in the top screen of the second stage's map, and $140480, $1404C0 and $140520 in the top screen of the desert map.
- **The large enemies of stages 2 to 4** (86 tiles at $152680-$15323F, sprite frames $5C to $5E): a blue and orange aircraft, a grey-green aircraft with red and blue parts, and a blue block-shaped machine.
- **The large explosion** (137 tiles at $153260-$153FBF and $154440-$1548BF, frames $5F, $60, $61 and $63), shown when a large enemy is destroyed.
- **VICTORY** in red letters (16 tiles at $150F80-$15117F, frame $27). `FinishStage` ($AF99) draws it in the middle of the screen after the fourth large enemy is destroyed, and waits for A; the game then starts again at the first stage.
- **Item boxes** marked **F** and **P** (8 tiles at $151600-$1516FF, frames $34 and $35): the energy item and the weapon item, which fall down the screen.
- **Small sprites** (3 tiles): an orange shot that a large enemy aims at the player ($150AC0, frame $1E), and two small red flashes shown while a large enemy's stream of shots starts ($152180 and $1521C0, frames $59 and $5A).

**Unused** (142 tiles, 4,544 bytes):

- **Left-over background tiles** (135 tiles). The first stage's map uses 158 tiles at the start of its bank; 66 other tiles in the bank ($1487C0 and $1494A0-$149F9F) are used by no square of the map. All but three are exact copies of tiles that other stages display, most of them second-stage tiles at the same place in their bank; the three others ($149540, $1499E0, $149C00) belong to map squares that appear nowhere on the map. A second bank that only the first stage maps ($14C020-$14CA5F, 68 tiles) holds copies of second-stage tiles too, and no map square selects it. One more copy is at $1427C0, in the second stage's bank.
- **A blue shot** (1 tile at $150B00, frame $1F). It follows the orange shot in the sprite list, but no table holds its number.
- **A second frame of the large white plane** (2 tiles at $150F40-$150F7F, frame $26). Its number is stored at $DF76, next to the frame in use ($25), and nothing reads it.
- **The rest of a fourth explosion frame** (4 tiles at $153FC0-$153FFF and $154400-$15443F, frame $62). The explosion uses frames $5F, $60, $61 and $63 and skips this one, because most of its tiles are overwritten (see below).

**Not pictures** (23 tiles, 736 bytes). The area $154000-$1543FF does not hold tiles. It is a screen layout of 32 by 30 tile numbers, and the game's one stage record, which is never read (see [Technical](#technical)), points at it. The layout has small shapes of three tiles scattered over it, a large picture in the upper middle, and below it two blocks side by side, about 11 and 15 tiles wide and three to four rows high, like a name of two words: apparently a title screen. The game has no title screen, and no tile set in the ROM fits the layout. It lies in the middle of the tiles of explosion frame $62, which is why that frame is broken.

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Sky_Fighter_stage_0.png) |
|---|
| Stage 0 |

## Technical

Program `g14_sky_fighter`, ROM $140000-$15FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- A second restart routine ($C2BC) and two sound helpers ($E513, $E519) are never called.
- The code knows one more kind of enemy ($D1), which would drop single shots straight down ($A696, $A892 and $AA45, bank $0AD), but no stage sends it.
- A check that would refill the energy to 69 is made on every frame ($C3CF), but nothing ever asks for it.
- The stub at $C2FA is a four-entry jump table whose entries all point at `RTS`; it has no reference either.
- In `DrawAllSprites`, the `BCC` after `INC $0853 / LDA #$02` ($C4C5, $C4D4) tests the carry left by the earlier `CMP $0853`; on the equal path the carry is always set, so the `INC` is always undone at once.
- The 18-shot ring fired by one stage 2-3 enemy ($B4F6) stops every shot in flight and then looks for free shot slots with no upper limit; with 15 or more shots on screen it would write past the shot table. In play no shots were on screen when it fired, so this was only seen when forced. The loop that clears the shots when a boss dies ($AC65) never steps its index, so the leftover shots freeze until the next stage.
- When an enemy aims a shot at the player, the code that halves a fast shot's speed tests two bytes left by another enemy type ($0834/$0835) instead of the shot's Y speed ($0836/$0837), probably a typo. How often this changes a shot in play has not been measured.
- When an enemy fires a spread of three shots, only the first goes into a free shot slot; the other two take the next two slots whether or not a shot is already there, so shots on screen can vanish ($A8EE, $A921). In emulator runs this happened one to three times per stage.
- The game draws its stages from scrolling maps. Its stage loader (`LoadStage`, $E662), the only caller of the code that draws a stage's screens, is called only from a routine ($E4A8) that nothing calls, so the game's single stage record ($C003, bank $0AE) is never read. The record's screen pointer leads to $154000-$1543FF, which is not the play area: it is a screen layout of 32 by 30 tile numbers that fits no tile set in the ROM, apparently a title screen (see [Graphics not seen in testing](#graphics-not-seen-in-testing)).
- Of the two sprite numbers stored at $DF76 and $DF77 (bank $0AE), only the second is read: `FinishStage` ($AF99) takes the **VICTORY** frame ($27) from $DF77. Nothing reads $DF76, which holds $26, a second frame of the large white plane.

*Categories: VG Pocket 50-in-1, Shooting games*
