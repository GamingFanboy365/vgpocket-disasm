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

## Technical

Runs in the [shared engine](Shared_engine.md) as sub-game 3 (module `engine10`, ROM $020000-$03FFFF). It is one of the three sub-games with their own NMI and IRQ handlers (see [shared engine](Shared_engine.md)).

- An 8-byte table at $B8E5 and an uncalled `LDA #$25` after the pick-up drop code are left from an earlier drop routine: $25 is the lowest pick-up type the collection code allows for, but only type $27 is ever created. [Aero Engine](Aero_Engine.md) has the same leftovers at $B6F7.

*Categories: VG Pocket 50-in-1, Shooting games*
