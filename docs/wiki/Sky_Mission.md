<!-- Generated from wiki/Sky_Mission.wiki by tools/wiki2md.py; do not edit. -->

# Sky Mission

| Sky Mission |  |
|---|---|
| **Category** | Wits (slot 28 of 31) |
| **Genre** | Balloon shooting game |
| **Program** | `g45_sky_mission`, ROM $3B0000-$3BFFFF (64 KB) |

**Sky Mission** is a balloon shooting game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The play screen is a single, non-scrolling view: blue sky with white clouds, a row of dark green fir trees, and a strip of grass along the bottom. Three red balloons float in the sky, each carrying a small box marked with a blue **E** on a string. The balloons drift slowly up and down.

The player controls a boy in brown with brown hair, holding a white gun. He runs along the grass and jumps into the air, and fires small orange diamond-shaped shots. In several frames he is seen curled up on the ground or tumbling in mid-air, apparently rolling or somersaulting.

Seen in testing:

- The **E** counter in the status bar counts down steadily during play (from **0050** at the start).
- In one run a balloon disappeared, the score rose from **00000** to **00250** and the **E** counter jumped from **0012** to **0067**, so shooting a balloon or collecting its **E** box apparently gives points and refills **E**.
- The recordings never left stage 1. Play with scripted input went through all ten stages of the unmodified game. After the tenth **VICTORY** appears.

## Screens

- **Title:** **SKY MISSION** in large pink letters with a yellow outline on black; below it the boy stands and fires at a red-and-white burst. A starts the game; Start, B and Select do nothing on this screen.
- **Play:** the sky, trees and grass with the three balloons and the boy.
- **Pause:** **GAME** above **PAUSE** in large yellow-and-brown letters in the middle of the sky.

## Status bar

A black panel with a green frame at the bottom of the screen:

- **STAGE:** and the stage number in two digits (**STAGE:01**).
- **E:** and a four-digit counter that falls during play, apparently energy or time.
- **SCORE:** and the score in five digits.

## Graphics not seen in testing

![Six building blocks that no stage layout uses](../../wiki/images/Sky_Mission_unused_blocks.png)\
*Six building blocks that no stage layout uses*

![The large digits and the sparkle, sprite frames the game never draws](../../wiki/images/Sky_Mission_unused_digits.png)\
*The large digits and the sparkle, sprite frames the game never draws*

About 4.4 KB of the game's tiles were never displayed in testing. The town and the other scenery once listed here are the backdrops of stages 4 to 10, and they have been displayed since.

Used, but not reached in testing:

- **VICTORY** in large yellow-and-brown letters (sprite frame 69; 12 tiles at $3B5C40-$3B5DFF). It is shown in the middle of the screen when stage 10 is cleared, until A or Start is pressed. It appeared in the emulator when the game was started at stage 10 with the stage-clear test forced, and later in ordinary play.

Unused:

- **Six building blocks.** Two brick posts, two brick ledges and the two halves of a yellow roof (8 tiles at $3B1860-$3B189F and $3B1940-$3B19FF). The game builds each stage from a grid of cells, and a row of thirteen blocks holds the picture for each kind of cell. The ten stage layouts use only five of them: the brick wall, the two halves of the red frame, one post and one ledge.
- **A second copy of the scenery.** 96 tiles at $3B2B00-$3B39FF, in the tile set of the title screen, are the same as tiles of the play screen: the backdrops of stages 4 to 10 and the six blocks above. The title screen uses none of them.
- **Large digits.** White digits 0 to 9 (frames 9 to 18; tiles at $3B4280-$3B44FF). They follow the shot in the game's table of sprite numbers ($B267), but the code only reads the first two entries of that table. The stage number, the energy and the score are all written with background tiles.
- **A sparkle.** Three small brown stars (frame 68; tiles at $3B5BC0-$3B5C3F). No table or routine has this frame.

## Notes

- The pause screen reads **GAME PAUSE** rather than just **PAUSE**.

## Stages

The game's stage table has 2 entries. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Sky_Mission_stage_0.png) | ![Stage 1](../../wiki/images/Sky_Mission_stage_1.png) |
|---|---|
| Stage 0 | Stage 1 |

## Technical

Program `g45_sky_mission`, ROM $3B0000-$3BFFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- The B button does nothing during play: its test at $C3D2 branches to the next instruction either way.
- **Music that is never requested.** The sound request table at $99A8 (bank $1DC) maps requests 0-2 to the songs $28, $29 and $2A, but no code in the game asks for requests 0-2, so these songs are never heard. They play when the request byte at $C3CE (the `LDA #$10` at $C3CD, stored in the request variable $05CD) is changed to 0, 1 or 2. In those test runs the screen was the ordinary stage 1 play screen. The sound headers 1-5 exist too, but the request table only leads to sounds $06 and up.
- **An interrupt handler that never runs.** Start-up installs $FF48 as the IRQ handler ($FE52-$FE54) but writes 0 to `IRQEnable` ($FE5C) and never anything else, so the timer interrupt is never switched on and the handler never runs.
- **No cap on the upward speed.** `PushPlayerUp` ($AFB9, bank $1DD) does `CMP #$78` followed by a `BCC` to the very next instruction, so unlike its three sibling routines it never limits the speed to $78.
- **A second explosion cuts the first one short.** The box under a balloon explodes when shot, but the code ($C9E0, bank $1DE) stores the explosion using the count of balloon bursts instead of the count of explosions. When a second box is shot while the first one is still exploding, the first explosion disappears half-way. Seen in the emulator in stage 1; with that one instruction corrected in a copy of the ROM, both explosions played to the end.
- **Slowdown from the hit checks.** The checks for shot hits and for one kind of contact ($C778 and $C66E, bank $1DE) go two entries past the end of their list, and each extra lookup runs round a whole 256-byte page of RAM. The game then misses frames: in one stage 1 run it stood still on 24 of 51 frames while a shot was in flight, and in stage 3 on about one frame in five. With the limit corrected in a copy of the ROM, the frames were not lost.
- **A duplicated bank.** File $3B6C00-$3B79F3 (bank $1DB) is a byte-for-byte copy of $3BAC00-$3BB9F3 (bank $1DD). No recording reads the copy.

*Categories: VG Pocket 50-in-1, Wits games*
