<!-- Generated from wiki/Flying_Fish.wiki by tools/wiki2md.py; do not edit. -->

# Flying Fish

| Flying Fish |  |
|---|---|
| **Category** | Wits (slot 10 of 31) |
| **Genre** | Fish-catching game |
| **Program** | `g38_flying_fish`, ROM $340000-$34FFFF (64 KB) |

**Flying Fish** is a fish-catching game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Wits category of the [boot menu](Boot_menu.md).

## Gameplay

The screen shows the open sea under a blue sky with clouds, with a small green island on the horizon. The waves scroll. The player moves a white glove along the bottom edge of the screen. Small red fish with big eyes leap out of the water and fly across the sky in arcs.

The glove can shoot upward on the end of a long, wavy brown arm to grab a fish, then pulls back down. Seen in testing:

- When fish are caught, a fish icon, **×** and a count appear on the sea, with a points value below (for example **×04** and **0040**, after which the score rose from 0000 to 0040).
- A black fish with a white stripe sometimes flies among the red ones. In one run the glove grabbed it and it burst into an orange explosion; the next frame showed one life fewer.
- A life was also lost when the clock ran out (from **013** to a new **Level 1** with one heart fewer). After each lost life the clock starts again at **060** and **Level 1** is shown again.

The same game appears as *Fish Catcher* on the *25 Games* plug-and-play unit. That description has the player move a hand at the bottom of the screen and extend it to catch fish that jump out of the water, with one minute per level; failing to catch a required number of fish, or catching a black fish, costs a life, and the game ends when no lives remain.[^pp25]

## Screens

- **Level start:** **Level 1** in small yellow letters above the horizon; in one run **READY** in large pink letters appeared below it. No title screen was seen.
- **Play:** the sea, the fish and the glove, with the status bar below.
- **Pause:** **PAUSE** in large pink letters over the sea.

## Status bar

A white panel with a green and yellow leafy border at the bottom of the screen:

- **LIFE** with red hearts (four at the start).
- **SCORE** in four digits (e.g. **0050**).
- **ROLE** and the number of fish needed: **30** in the first round, and then 40 and 30 in turn over the seven rounds.
- **TIME** in three digits, counting down from **060**.

## Graphics not seen in testing

About 1.5 KB of the game's tiles were never displayed in testing. All of them are lettering on the screen the game copies its messages from, and the code copies every one of them, so nothing here is unused.

Used, but not reached in testing:

- **FAIL** (six tiles at $346D20-$346DFF), copied to the middle of the screen when the time runs out with too few fish caught. It appeared in the emulator in a longer run made for this check.
- **PASS** (eight tiles at $346E20-$346F1F), shown when the time runs out with enough fish caught. Play with scripted input has since passed the first round.
- **The level numbers 2 to 7** (12 tiles at $347100-$34727F). **Level 1** to **Level 7** are stored as seven separate labels, and the one for the current level is shown at the start of each round.
- **VICTORY** in large red letters (20 tiles at $347300-$34757F), shown when the seventh level has been passed.

## Stages

The game's stage table has 1 entry. Each picture shows one entry, drawn by making the game load that entry whatever stage it asks for (`tools/stageview.py`); an entry can be a title or a picture as well as a level. The objects and status bar come from the game's own start-up code, so they need not match the real stage.

| ![Stage 0](../../wiki/images/Flying_Fish_stage_0.png) |
|---|
| Stage 0 |

## Technical

Program `g38_flying_fish`, ROM $340000-$34FFFF; built on the [JungleTac kernel](JungleTac_kernel.md).

- A hit check at $DBCF (slot 0 against slot 17) has no reference in the game's banks.
- A free-scroll routine at $C88E, which would scroll the map with the d-pad, is never called.
- Two library routines that look up 4-byte speed entries ($E77D and $EC1B) are linked in without the table: the `CLC` that comes before the table address is followed by no `ADC`, so the lookup would read from zero page. [Paint](Paint.md) has the same routines with the table address added. Neither is called.

*Categories: VG Pocket 50-in-1, Wits games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
