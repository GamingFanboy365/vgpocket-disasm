<!-- Generated from wiki/Leap.wiki by tools/wiki2md.py; do not edit. -->

# Leap

| Leap |  |
|---|---|
| **Category** | Action (slot 3 of 5) |
| **Genre** | Platform game |
| **Program** | `g13_leap`, ROM $120000-$13FFFF (128 KB) |

**Leap** is a platform game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Action category of the [boot menu](Boot_menu.md).

## Gameplay

The player controls a small green frog in red-and-white shorts inside a tall shaft of dark purple stone, edged on both sides by light blue walls. Short ledges of several kinds are spread over the shaft:

- plain light blue ledges;
- grey stone slabs;
- ledges topped with a row of silver spikes;
- green-edged ledges with springs;
- grey rounded ledges with a dotted surface.

The ledges change position from frame to frame while the frog moves between them, and a **LAYER** counter in the status bar went up from **000** to **002** in the recordings, apparently counting the ledges or screens passed. In one frame the bottom of the shaft is lined with spikes.

The frog's life is shown as a row of hearts. The number of hearts in the recorded frames varies widely, from none to seven or eight, even between nearby frames, so the row apparently flashes or refills. The game went back to the title screen several times during the runs, apparently at game over; no game over message was seen. Two of the three runs show the same still picture for most of the recording, apparently because the game was paused; no pause message is shown.

## Screens

- **Title:** a large frog in red-and-white striped shorts inside a ring of red hearts, with two small frogs sitting on clouds in a blue sky above green hills. No title text was seen in the recorded frames. A starts the game; Start, B and Select do nothing on this screen.
- **Play:** the shaft with the ledges and the frog.
- A few recorded frames between play and the title screen are entirely black.

## Status bar

A black strip at the bottom of the screen:

- **LIFE** in red, followed by a row of red hearts (up to seven or eight were seen).
- **LAYER** in green, followed by three digits (e.g. **001**).
- **RECORD** in blue, followed by three digits. It showed **099** throughout, apparently a preset best result.

## Graphics not seen in testing

![Sprite frames no object shows: six red frames of the frog and a set of orange digits](../../wiki/images/Leap_unused_sprites.png)\
*Sprite frames no object shows: six red frames of the frog and a set of orange digits*

About 2.6 KB of the game's tiles were never displayed in testing. The object tables and the status bar code show which of them the game uses.

Used, but not reached in testing:

- **A stone slab turning over.** Three frames of a grey stone slab seen at different angles, with moss on its underside (sprite frames 40 to 42; 54 tiles at $1398C0-$139F7F). When the frog lands on a stone slab, the slab plays a six-frame animation (frames 40 to 44, then the flat slab again) and does not carry the frog while it plays. None of the first recordings landed on one; three of four longer runs made for this check did, and showed the animation.
- **Status bar digits 5, 7 and 8** (three tiles at $1202C0-$1202DF and $120300-$12033F). The **LAYER** and **RECORD** counters are written with these digits; the counters never showed them in testing.

Unused:

- **Six red frames of the frog** (frames 16, 18, 20, 22, 24 and 30; 16 tiles in $138480-$1389FF). The frog has a red copy of each of its sixteen frames, and blinks red after it is hurt: the hurt animations alternate a normal frame with a red one. Only ten of the red frames are in those lists; these six are in none.
- **Orange digits.** Slanted orange digits 0 to 9 on black (frames 45 to 54, tiles at $13A800-$13ACFF; nothing in their part of the ROM was ever displayed, so they are not in the count above). No object's frame list has them, and the counters in the status bar are written with background tiles.
- **Eight leftover tiles** in no sprite frame: four at $138780-$1387FF and four at $139F80-$139FFF. Each is a copy of a tile a little further on in the ROM.

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Leap_stage_0.png) |
|---|
| Stage 0 |

## Technical

![The unused meter routine ($AE7E) called in a patched copy of the ROM: its tiles land in the scrolling tower as stray 2 digits (lower left).](../../wiki/images/Leap_unused_meter.png)\
*The unused meter routine ($AE7E) called in a patched copy of the ROM: its tiles land in the scrolling tower as stray **2** digits (lower left).*

![One of the unused spawn routines ($B982) called in a patched copy of the ROM: it puts more frogs on the screen.](../../wiki/images/Leap_unused_spawn_frogs.png)\
*One of the unused spawn routines ($B982) called in a patched copy of the ROM: it puts more frogs on the screen.*

Program `g13_leap`, ROM $120000-$13FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- Bank $99 (file $132000-$133FFF) is never mapped by the game. It holds a leftover piece of x86 machine code from a PC: after the two interleaved byte streams are put back together, the 8 KB contains 77 function starts (`55 8B EC`, push bp / mov bp,sp). See [Leftover development files](Leftover_development_files.md).
- The A button is ignored during play: every frame, before the frog is moved, the play state clears A from the pad bits it reads. The frog's code still has actions for A and for A with Down, but they can never happen.
- A free-scroll routine at $C499, which would scroll the map with the d-pad, is never called.
- **Italic digits.** Bank $09D ($13A800-$13ACFF) holds the digits 0-9 as italic 16 x 16 sprites. Entries 45-54 of the game's sprite frame table draw them, but no object's frame list holds those numbers, and the counters in the status bar are written with background tiles, so they are never shown.
- **An unlisted map screen.** In bank $094 a map screen sits at $8AEB, just before the first of the screens that the screen pointer table ($8AAB) lists; no pointer leads to it. It is built only from metatiles 0-17, which no listed screen uses.
- **Routines with no caller.** Bank $097 holds routines that nothing calls, among them one that takes away a heart and respawns the frog or ends the game ($AE51), one that every third call plays sound $11 and adds a heart ($AE7E), five that spawn objects of types 0-4 ($B982-$BB5C), and nine small ones at $AC70-$ACEC, three of which would add 100, 300 or 500 layers as a bonus. Checked in the emulator with copies of the ROM patched to call one routine when Select is pressed: $AE51 took a single heart (a normal hit takes three), the third call of $AE7E gave a fifth heart, apparently a reward for every third pick-up of something that is no longer in the game, and the spawn routines put a second frog and extra platforms on the screen. As in most games built on the same template, the kernel state "major 3" is never entered: only its own first state sets it.

*Categories: VG Pocket 50-in-1, Action games*
