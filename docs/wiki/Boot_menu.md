<!-- Generated from wiki/Boot_menu.wiki by tools/wiki2md.py; do not edit. -->

# Boot menu

The **boot menu** is the program that runs when the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md) is switched on. It shows the title screen, lets the player pick a category and a game, and starts the game by reprogramming the [VT09](VT09.md)'s banking registers. It also handles the power button and the automatic switch-off.

## Screens

1. **Title screen:** the *vgPocket* logo and a "50 games" badge over a pile of coloured blocks. Pressing A continues.
1. **Category screen:** five wooden signs hanging on chains over a field of green bubbles, reading Action, Racing, Shooting, Sports and Wits. A paw-print cursor marks the selected sign.
1. **Game list:** a black screen listing the games of the chosen category, eight rows at a time, each with a green paw icon. The selected game is shown on a purple bar. The list scrolls when the cursor passes the last visible row.

The categories hold 5, 4, 6, 4 and 31 games. Within each category the games are sorted alphabetically, except that "Fun Moves" sits after "Matching Diamonds" in the Wits list.

## Starting a game

The menu holds eight tables with one byte per game. When a game is chosen, the routine `LaunchSelectedGame` (CPU $CDC8) pushes that game's eight bytes on the stack and copies a short stub to RAM at $0100. The stub runs from RAM because it switches the ROM out from under itself:

1. It pops the values into the outer bank ($4100), $4106, the window size ($410B) and the middle bank ($410A), then sets the inner banks ($4109, $4108, $4107).
1. It writes the two video bank registers $201A and $2018.
1. It jumps through the reset vector, which now belongs to the game.

Three bytes stay on the stack. Every game's start-up code copies them to zero page: the sub-game number, a graphics base, and the $2018 value. Only the [shared engine](Shared_engine.md) uses the sub-game number, to choose which of its games to run; one value it understands, 4, is never sent (see [Aero Engine](Aero_Engine.md)).

Full tables of every game's values are in `docs/rom_map.md`.

## Power handling

The emulator used for this project does not model the VG Pocket's power circuit, so this part is read from the code (menu bank $3C, CPU $8D20-$8DDB) rather than seen running:

- Bit 7 of $412C is a button or switch input. The menu remembers its last state in $0FF0 and acts when it changes.
- After such a change, and a counter check, the menu writes $04 to $411C, then overwrites the warm-boot signature (see below) so that the next start is treated as a cold one. Writing $04 to $411C is most likely what switches the unit off.
- While no button is held, a counter at $0FF2-$0FF3 counts up; any held button resets it. After 10,800 frames (three minutes) the menu writes the same $04 to $411C and spoils the warm-boot signature, apparently to switch the unit off by itself. This part was seen running in the emulator, which ignores the write; its effect on the real unit has not been observed. Every game has the same timer.
- A short press would jump back to the menu instead of switching off, but both start-up paths set the hold-time limit at $0FF4 to 0, so that path never runs. The games have the same check and never set another limit.

## Warm and cold starts

When the player leaves the title screen, the menu writes the bytes 00 55 AA FF to RAM $0FFC-$0FFF and keeps the chosen category in $0FFA. RAM keeps its contents across a reset, so when a game later resets back into the menu the signature is still there. The menu then skips its power-on set-up (including the [hardware test mode](Hardware_test_mode.md) check) and reloads the saved category.

## Hidden test

On a cold start, if A and B are held, the menu runs the [hardware test mode](Hardware_test_mode.md) instead of showing the title screen. It shows a version number, a RAM test result that always reads FAIL and two controller pictures; holding A and Down then leads to a full-screen colour test. Both screens were seen in the emulator.

## Graphics not seen in testing

The recordings never displayed 6,656 bytes of the menu's own pictures. None of them is used.

- **Copies of the title picture** ($062A40-$063FDF, $067AC0-$067FFF and $069FE0-$069FFF, 6,624 bytes). The tile sets of the test screen, the category screen and the game list were each made from a copy of the title screen's set by replacing its first tiles: 82 for the test screen, 214 for the category screen and 255 for the game list. The tiles after those are still the pieces of the **VG Pocket 50 games** picture, byte for byte as in the title's set ($060000), and the three screens use none of them. **Unused.**
- One tile at $070000 (32 bytes) is not a picture: it is the number byte at the start of an otherwise empty bank.

## Unused content

- **A 51st game name, "Seaworld".** The menu stores its game names one after another in launch order, and a table of 50 pointers ($C96D) leads to each. Between "Road Race" (game 15) and "Matching Diamonds" (game 16) the list holds one more name, **Seaworld** (file $07CA84), that no pointer leads to, and no game of that name is in the ROM. Later VG Pocket models, the VG Pocket Mini and VG Pocket Max, use the name Sea World in their menus for a puzzle game in which hexagonal groups of seals and fish are rotated until the seals match a picture; that game is not in the 50-in-1, so the menu kept its name but not the game.
- **Three songs it never plays.** The menu's sound bank holds three complete three-channel songs (sounds $29-$2B, headers $91CE, $92BD and $93F7) for requests 1-3, but the menu only ever requests 0, $10 and $FE (stop). The same three songs are in [Leap](Leap.md)'s and [Free Throws](Free_Throws.md)' sound banks. Played through the driver, the three songs loop every 9.6, 12.8 and 14.9 seconds, each on both square channels and the triangle. In the emulator the menu itself starts only sound $28 (the power-on tune) and sound $06; the songs play when the start-up request is changed to 1, 2 or 3 in a copy of the ROM ($07C367).
- Like many games, the menu carries the kernel's free-scroll routine ($C780), which would move a map with the d-pad, and an empty four-way state dispatcher ($C7B5); neither is called.
- The routine that draws the game names has characters for the full stop, 0 and 1, which no name contains.

*Categories: VG Pocket 50-in-1, Technical*
