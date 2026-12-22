<!-- Generated from wiki/Bandit_Racer.wiki by tools/wiki2md.py; do not edit. -->

# Bandit Racer

| Bandit Racer |  |
|---|---|
| **Category** | Racing (slot 1 of 4) |
| **Genre** | Top-down vertically scrolling driving game |
| **Program** | `engine10`, ROM $020000-$03FFFF |

**Bandit Racer** is a top-down vertically scrolling driving game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Racing category of the [boot menu](Boot_menu.md).

## Gameplay

The player drives a small red car up a straight grey road with white edge lines and a dashed centre line. The road scrolls downwards as the car moves. On both sides is yellow-green ground with palm trees, round trees, roadside posts and large buildings with pink-striped walls and red roofs.

Objects seen on the road:

- **Coins** marked with a **$** sign.
- **Barricades**: short wooden barriers with orange and black stripes.
- **Fuel cans**, which add ten to the fuel, up to 99.
- **Other vehicles**: blue racing cars and green trucks. They crash into barricades too.

A coin gives 100 points, and the score also rises as the car drives, faster at a higher speed. Fuel goes down by one a second; when it reaches **00** the words **TIME OVER** appear, and a new game starts with a count-down and the score set back to zero.

The game has four stages. Each starts with fuel of its own (**60**, **50**, **70** and **60**, read from the code). After the fourth stage the game starts again at the first one with no points.

| ![Two blue cars ahead](../../wiki/images/Bandit_Racer_rival_car.png) | ![A green truck and a barricade](../../wiki/images/Bandit_Racer_truck_and_barricade.png) |
|---|---|
| Two blue cars ahead | A green truck and a barricade |

## Screens

- **Count-down:** large orange numbers counting down over the road (**3** and **1** were seen), then **GO**. No title screen was seen.
- **Driving:** the scrolling road and the status bar.
- **Time over:** **TIME OVER** in orange letters beside the road.

## Status bar

A single row at the bottom of the screen, with green labels and white numbers:

- **SCORE** with six digits.
- **FUEL** with two digits. It shows 00 during the count-down.
- **SPEED** with three digits.

## Notes

- Fuel running out is reported as **TIME OVER**, not as running out of fuel.

## Graphics not seen in testing

The recordings never displayed 1,056 bytes of this game's pictures (the [shared engine](Shared_engine.md) stores its tiles for all ten games in the first 128 KB of the ROM).

- **PAUSE** ($008660-$0086DF, 128 bytes): the pause message. **Used**: Start during a race shows it (seen in the emulator).
- **FINISHED** ($008240-$00831F, 192 bytes): the message object the game creates at the end of a race ($AF53). **Used**: it is shown when a stage has been driven to its end.
- **Track tiles** ($0105A0-$0107DF, 448 bytes): pieces of the road and roadside that only the maps of the three later tracks place. **Used**.
- **Nine small tile pairs** ($010A20-$010F3F in pieces, 288 bytes) in the track tile set that none of the four track maps places. **Not determined**: no use was found, but the code was not searched for every way of drawing them.

## Technical

Runs in the [shared engine](Shared_engine.md) as sub-game 0 (module `engine10`, ROM $020000-$03FFFF).

- The code has a fifth stage (number 4, counting from 0) with its own entry in the stage record table ($AE2E), count-down position, fuel value and end check ($AF0A), but after the fourth stage the next-stage jump table ($AFC1, engine bank $11) restarts the game instead of starting it.
- **A crash that no road can cause.** An edge tile of type 1 ahead of the car would start a crash of its own ($A42A and $A44E, bank $011), in which the car is moved to the left and right until it stands clear. The four road maps only have edges of types 2, 3 and 4. Read from the code and the maps; not run.
- The game's music (sound $28 of the engine, shared with [River Racing](River_Racing.md)) has a square-1 part that never plays: the song header points that channel at an end byte just before the part ($B9F4, bank $01C), so the music is heard on square 2 and the triangle only. See [shared engine](Shared_engine.md). Checked in the emulator: the driver reads the end byte and nothing of the part after it, and with the header pointer moved one byte on in a copy of the ROM the part plays in time with the rest of the song.
- **The status panel is copied with twice its length.** The routine that copies the status panel to its nametable takes the row length less one, and the game asks for 6 rows with $3F: rows of 64 tiles, 384 bytes, where the panel picture is 6 rows of 32 ($B10E-$B1CD, engine bank $011). The copy runs on through the 8 attribute bytes and 184 bytes of program code that follow, which land as tiles at $2CC0-$2D7F. The attribute copy passes one byte too many in the same way, so the opcode at $B1D6 goes to $2FC8. Nothing wrong was seen on screen, because the status bar shows only the first rows of that nametable. Checked in the emulator: the loads at $B081 run from $B10E to $B28D.

*Categories: VG Pocket 50-in-1, Racing games*
