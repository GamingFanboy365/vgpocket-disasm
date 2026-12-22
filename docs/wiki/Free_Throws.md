<!-- Generated from wiki/Free_Throws.wiki by tools/wiki2md.py; do not edit. -->

# Free Throws

| Free Throws |  |
|---|---|
| **Category** | Sports (slot 2 of 4) |
| **Genre** | Basketball shooting game |
| **Program** | `g25_free_throws`, ROM $270000-$27FFFF (64 KB) |

**Free Throws** is a basketball shooting game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Sports category of the [boot menu](Boot_menu.md).

## Gameplay

One half of a basketball court is seen at an angle from above, with the basket at the upper left and a crowd of spectators in the stands behind. The court is orange with a dark green key and border, white lines, and a dashed circle around the free-throw line.

The player controls a single basketball player with black hair, a blue vest and dark shorts. He holds or bounces the ball, then jumps and throws it at the basket. Between shots he was seen at several places on the court: on the free-throw line, at the top of the key, on the arc at the right and near the sideline, so not only free throws are taken.

A small box with a green frame hangs at the front of the stands on the right. While the player stands with the ball it fills with a row of red segments, from a few up to almost the full width, and it is empty while the ball is in the air; it is apparently a gauge for the strength of the throw.

Seen in testing:

- **HIT** goes up one at a time during a round, counting baskets.
- The clock counts down from 60 seconds. When it reaches **00** the round ends and a new round starts with **HIT:00** and the clock at 60. No message was shown between rounds.
- **RECORD** starts at a preset **20**. It goes up with **HIT** when that is beaten: a round of 30 baskets, played with scripted input, showed **RECORD:30**.

## Screens

- **Start:** the game opens directly on the court. No title screen was seen.
- **Play:** the court with the status bar below.
- **Pause:** none. The game has no pause, because its pause routine is never called (see [Technical](#technical)).

## Status bar

A black strip at the bottom of the screen, with blue labels and white numbers:

- **TIME:** and the seconds left (e.g. **45**).
- **HIT:** and the number of baskets in two digits (e.g. **01**).
- **RECORD:** and the best score (**20**).

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Free_Throws_stage_0.png) |
|---|
| Stage 0 |

## Technical

Program `g25_free_throws`, ROM $270000-$27FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- **No pause.** The game contains the kernel's pause routine, `HandlePause` ($E8E7, bank $13F), which would pause on Start and spawn a pause object through $A8D9. Nothing calls it, so the game has no pause and the pause object is never seen.
- **Sounds that are never heard.** The sound headers 1-5 exist, but the sound request table only leads to sounds $06 and up, so they cannot be requested. The songs $29-$2C have valid headers but no code requests them; they play when a request is patched in.
- A free-scroll routine at $C48F, which would scroll the map with the d-pad, is never called.
- File $272A00-$272DDC holds a leftover piece of the MS-DOS extended error message table, $272400-$2729FF the dialog texts of a DOS debugger and $2731A7-$273FFF pieces of an x86 DOS program (see [Leftover development files](Leftover_development_files.md)).
- A routine that would draw a three-step meter near the top of the screen ($A948, bank $13B) and a small sound-effect engine that writes the square-wave registers directly ($D967 on) are never called. Called in patched copies of the ROM, the meter routine changes three tiles in the crowd above the court (its tile numbers are not meter tiles in this game; [Leap](Leap.md) has the same routine), and the second sound-effect player holds six effects of its own, two short runs of notes and four swept tones.

*Categories: VG Pocket 50-in-1, Sports games*
