<!-- Generated from wiki/Air_War.wiki by tools/wiki2md.py; do not edit. -->

# Air War

| Air War |  |
|---|---|
| **Category** | Shooting (slot 1 of 6) |
| **Genre** | Vertically scrolling shooter |
| **Program** | `engine10`, ROM $020000-$03FFFF |

**Air War** is a vertically scrolling shooter on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Shooting category of the [boot menu](Boot_menu.md).

## Gameplay

The player flies a blue jet near the bottom of the screen over scrolling ground: a strip of yellow-green grassland with bushes, bordered by dark green forest, and in places a river or lake with a blue shore on the left side.

Seen in testing:

- **Enemy planes** in two kinds: small brown planes, which come in groups, and larger pale purple-and-white planes.
- **Ground targets**: square olive-green bunkers on the grass.
- **Shots and explosions**: small round white and blue pellets, red-and-white cross shapes, and a large white ball that is apparently an explosion. In the frame showing the large white ball the player's jet is not on screen, so it apparently marks the jet being destroyed.

The player starts with four lives. Two of the three recorded runs stayed on the pause screen for most of the recording, so little of the game was seen.

## Screens

- **Start:** the jet over the grassland, with no enemies yet. No title screen was seen.
- **Play:** scrolling ground with enemies.
- **Pause:** **PAUSE** in white letters with a red outline above the jet.
- One recorded frame between games is entirely black.

## Status bar

A black bar at the bottom of the screen:

- **LF** in blue, followed by one small plane icon per life (four at the start).
- **SC** in green, followed by the score in eight digits (e.g. **00001400**). Scores seen go up in hundreds.

## Unused content

### A ninth map screen

Air War's scrolling ground is map 8 of the engine (bank $010). Its screen table at $93B3 has 32 entries, but they name only eight screens ($93F3-$9AF3). A ninth 256-byte screen follows them at $9BF3 (file $021BF3), and nothing points to it. Only its top row is filled, with metatiles 138-148, which no listed screen uses. Drawn with the map's own tiles and palette, the row reads **LF**, four small planes, **SC** and the digits 0-9: the parts of the status bar, laid out as map metatiles. In play the status bar is drawn from a separate block of 96 tiles ($BCFF, bank $015). The screen was drawn from the ROM data, not loaded in the emulator.

## Graphics not seen in testing

The recordings never displayed 1,088 bytes of this game's pictures.

- **Background tiles** ($012D60-$012DFF, 160 bytes): tiles that the game's map places further on than the recordings got. **Used**, not reached.
- **Sprite tiles** ($01C4C0-$01CDFF in pieces, 928 bytes): curved blades, shield shapes, four small jets seen from above, two biplanes and some shots. **Not determined.** The game chooses the tile page of each enemy when it appears, and every one of these tile positions is named by some sprite list, so they may belong to enemies of later waves or to nothing.

## Technical

![The same drop with the pick-up type changed to $25 (left: nothing is drawn where the pick-up is) and as the game makes it, type $27 (right: the blue S disc).](../../wiki/images/Air_War_pickup_type_25.png)\
*The same drop with the pick-up type changed to $25 (left: nothing is drawn where the pick-up is) and as the game makes it, type $27 (right: the blue **S** disc).*

Runs in the [shared engine](Shared_engine.md) as sub-game 3 (module `engine10`, ROM $020000-$03FFFF). It is one of the three sub-games with their own NMI and IRQ handlers (see [shared engine](Shared_engine.md)).

- An 8-byte table at $B8E5 and an uncalled `LDA #$25` after the pick-up drop code are left from an earlier drop routine: $25 is the lowest pick-up type the collection code allows for, but only type $27 is ever created. [Aero Engine](Aero_Engine.md) has the same leftovers at $B6F7. Types $22 to $26 share an empty sprite frame and a handler that does nothing. A pick-up of type $25 or $26, forced in a copy of the ROM by changing the dropped type ($02B92E; $02D6B3 in Aero Engine), is invisible but is collected like the normal one: flying over the spot gives the same power-up.
- **Random numbers read from program code.** While the player's plane explodes, objects are created at random offsets from it. `AirWarGetRandomOffset` ($ABF0, bank $015) reads each offset from $FE00 plus the low byte of $D8 plus a random byte, plus the number of the free object slot. $FED8 in the fixed bank is a table of note periods that nothing else uses, but the random byte takes the read anywhere in $FE00-$FF0E, mostly program code of the engine, whose bytes then serve as the random numbers. Harmless, since any byte will do. Checked in the emulator: in 3,200 frames of random play the two loads read 246 different addresses from $FE09 to $FF0D.
- The plane's movement step comes from an 8-entry table (1, 2, 3, 4, 5, 4, 3, 2 at $AA83, bank $015), but its index $D2 is only ever set to 2 ($F9FA), and the code adds one more through the carry, so the plane always moves 4 pixels a frame and the other seven entries are never read. [Aero Engine](Aero_Engine.md) has the same table at $ABD1 (bank $016). Checked in the emulator: 12,000 frames of each game read only that entry, and with $D2 poked to 0-7 the plane moves 2, 3, 4, 5, 6, 5, 4 and 3 pixels a frame.
- **Wave commands that no wave uses.** The enemy waves are run from a script ($BA07-$BCCF, bank $015) through a table of 49 commands ($B4AC). The script uses only some of them. Among the others, $29 would destroy every enemy on the screen ($B366), $25 would black out the picture and stop the player's plane ($B33C), and $22 would wait for a number of frames. The command for the scroll speed ($B3A0) reads a value from the script but always sets $FF, so the eight places where the script asks for speed 1 have no effect. Read from the code and the script; not run.
- **Remains of a second player.** The routines that move and draw the player's plane take a player number, and the drawing routine makes any plane but the first flicker ($A255), but they are only ever run for player 0. The bullets have a kind that disappears after a time ($A4B5), which nothing creates. Read from the code; [Aero Engine](Aero_Engine.md) has the same leftovers ($A56B and $A7CB, bank $016).

*Categories: VG Pocket 50-in-1, Shooting games*
