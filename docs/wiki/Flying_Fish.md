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
- **ROLE** and **30**. The number did not change in any run; its meaning is not clear from testing.
- **TIME** in three digits, counting down from **060**.

## Graphics not seen in testing

*This list comes from random play. The pictures in the Stages section were made later by forcing each stage, and they draw some of these graphics, so not everything listed here is left out of the game.*
No run lost all its lives, so these are candidates, not proven unused:

- Large grey lettering in the same style as **READY** and **PAUSE**, stored next to them, which apparently reads **GAME OVER** (tiles at $340600 to $3407FF).
- White outline pieces, apparently parts of large outlined lettering or digits (tiles at $347300).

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
