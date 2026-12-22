<!-- Generated from wiki/Aero_Engine.wiki by tools/wiki2md.py; do not edit. -->

# Aero Engine

| Aero Engine |  |
|---|---|
| **Program** | [Shared engine](Shared_engine.md), sub-game 4 |
| **Genre** | Horizontally scrolling shooter |
| **Menu entry** | None |
| **Status** | Complete and playable |

**Aero Engine** is a complete game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md) that cannot be reached from the menu. It is the fifth of the ten games in the [shared engine](Shared_engine.md) (sub-game 4). The menu starts the engine nine times with sub-game numbers 0-3 and 5-9 and never with 4.

The VG Pocket menu does not name the game: its title is not in the menu's list of names. The name does appear in the ROM, on an unused screen: the [TV TILT BOY menu](Shared_engine.md#unused-stages) that the shared engine carries but never loads lists **Aero Engine** as the fifth of its ten games, in the place that matches sub-game 4. The same name is used by the *25 Games* plug-and-play unit, a pirated version of DreamGEAR's 25 in 1, which includes the same game as *Aero Engine*: a horizontally scrolling shooter in which the player's ship fights other ships and mini-bosses, catches capsules that raise its firepower to two and then three shots, and loses a reserve ship on each hit.[^pp25][^1]

## Gameplay

The player flies a small blue fighter that faces right over a scrolling star field and shoots enemies coming from the right. Observed in the emulator:

- **Enemies:** rows of round orange-red pods that fly in formation; grey ships and drifting debris; green planets pass in the background.
- **Lattice section:** a stretch where the screen fills with a grid of blue diagonal beams joined by green nodes, with pods moving through the gaps.
- **Ground section:** metal towers standing on a rainbow-striped floor at the bottom of the screen.
- **Explosions** are large blue bursts.

The status bar at the bottom shows a row of orange icons on the left, which goes down as the player is hit (the reserve ships), a green **LV** indicator in the middle, and **TOP SCORE** with the score on the right. The game can be paused (a **PAUSE** message appears over the play area) and ends with **GAMEOVER** written as one word.

## How to play it

Change the sub-game byte of one of the shared engine's menu entries to 4. The sub-game table starts at file offset $07CC38 (CPU $CC38 in the menu); the entry for Motor Rally is the first byte, $07CC38. With the disassembly's tools:

```
python3 tools/playgame.py FURB_CLI vgpocket.nes 0 OUTDIR --sub 4
```

writes a patched copy of the ROM and plays it.

## Why it was left out (speculation)

No documentation explains why the game is not on the menu. The ROM suggests some likely reasons, but none of them is confirmed:

- **The count.** The menu's name list holds exactly 50 entries, matching the product's name. The shared engine brings ten games and there are 41 stand-alone games, which makes 51, so one had to be left out. Removing a name from the menu costs nothing, and the game's code stays in the ROM untouched, which is what is found.
- **A crowded category.** The Shooting category already has six games (Air War, Earth'sstarfighter, Quick Shot, Sky Fighter, Space Shooter and Sub Hunter), so another space shooter was the easiest one to drop.
- **The engine was carried over whole.** The shared engine's start-up code is the cartridge (MMC3) build of the [JungleTac kernel](JungleTac_kernel.md), so the block of ten games appears to have been ported as a unit from an older product. Removing one game from it would have meant rebuilding and retesting the block; leaving it in and not listing it was simpler.
- **A possible technical reason, with no evidence for it.** Aero Engine is one of only three games in the engine with its own interrupt handlers, probably for scrolling or split-screen effects, which might have behaved differently on the VG Pocket's LCD. It ran without visible problems in the emulator.

## Graphics not seen in testing

The game was only played from a changed copy of the ROM, and 832 bytes of its pictures were never displayed.

- **Score digits 3, 4, 8 and 9** ($0131A0-$0131BF and $0132C0-$0132DF, 64 bytes). **Used**: they belong to the font of the status bar, whose other digits were seen.
- **Background tiles** ($013C80-$013F6F in pieces, 240 bytes): tiles that the game's map places further on. **Used**: 208 of these bytes were shown in a longer emulator run.
- **Second copy of the GAME OVER letters** ($01EB00-$01EBDF, 224 bytes): the same bytes as the letters the game draws from $01E0E0. **Unused.** One blank tile at $013F70 (16 bytes) is also unused.
- **Sprite tiles** ($01E420-$01E4BF and $01EE40-$01EEFF in pieces, 288 bytes): small shots and pieces of an explosion. **Not determined**, for the same reason as in [Air War](Air_War.md): the tile page of each enemy is chosen when it appears.

## Technical

The engine keeps the sub-game number in RAM $90 and looks up per-game NMI and IRQ handlers in two ten-entry tables (CPU $C25E and $C272). Sub-game 4 has its own pair, $F84E and $F930. Most other sub-games share a default pair, so the hidden game was given its own interrupt code, apparently for screen effects during scrolling.

Like [Air War](Air_War.md), the game has collection code for pick-up types $25 to $27 but only ever drops type $27 ($B6F7, bank $016), and an eight-entry speed table ($ABD1) of which one entry is read, so the ship always moves 4 pixels a frame. Both were checked in the emulator: a pick-up forced to type $25 in a copy of the ROM ($02D6B3) is invisible and gives the normal power-up, and the other table entries work when the index is poked.

The waves of enemies are run from a script ($B7C4-$B9C7, bank $016) with the same set of commands as [Air War](Air_War.md)'s, of which many are never used. The script has two slips: a zero byte too many at $B8E7 and another at $B95F. Each is read as the start of a wave, with the following bytes, really the end of one loop and the start of the next, as its parameters. Seven enemies of one kind and eight of another are therefore sent out at the same time, and a loop is left open. At the end of the script the game goes through its last part four times and then ends the script, where Air War's begins again. Read from the script; not checked in the emulator.

*Categories: VG Pocket 50-in-1, Unused content, Shooting games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki (CC-BY-SA).
[^1]: [Plug N Play Tuesday: Aero Engine](https://www.youtube.com/watch?v=RwbgOD8HuLY), YouTube.
