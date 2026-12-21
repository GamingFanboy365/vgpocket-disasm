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

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*

- More frog poses in the same style as the in-game frog (around $138400), apparently further animation frames.
- Grey stone textures and a set of large outlined digits 0-9 (in the run starting at $1398C0).

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Leap_stage_0.png) |
|---|
| Stage 0 |

## Technical

Program `g13_leap`, ROM $120000-$13FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- Bank $99 (file $132000-$133FFF) is never mapped by the game. It holds a leftover piece of x86 machine code from a PC: after the two interleaved byte streams are put back together, the 8 KB contains 77 function starts (`55 8B EC`, push bp / mov bp,sp). See [Leftover development files](Leftover_development_files.md).
- The A button is ignored during play: every frame, before the frog is moved, the play state clears A from the pad bits it reads. The frog's code still has actions for A and for A with Down, but they can never happen.
- A free-scroll routine at $C499, which would scroll the map with the d-pad, is never called.
- **Italic digits.** Bank $09D ($13A800-$13ACFF) holds the digits 0-9 as italic 16 x 16 sprites. Entries 45-54 of the game's sprite frame table draw them, but they were never seen in play, and which object (if any) uses those frames has not been traced.
- **An unlisted map screen.** In bank $094 a map screen sits at $8AEB, just before the first of the screens that the screen pointer table ($8AAB) lists; no pointer leads to it. It is built only from metatiles 0-17, which no listed screen uses.
- **Routines with no caller.** Bank $097 holds routines that nothing calls, among them one that takes away a heart and respawns the frog or ends the game ($AE51), one that every third call plays sound $11 and adds a heart ($AE7E), and five that spawn objects of types 0-4 ($B982-$BB5C). As in most games built on the same template, the kernel state "major 3" is never entered: only its own first state sets it.

*Categories: VG Pocket 50-in-1, Action games*
