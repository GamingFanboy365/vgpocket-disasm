<!-- Generated from wiki/Unused_content.wiki by tools/wiki2md.py; do not edit. -->

# Unused content

This page lists content in the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md) that normal play does not show. Each item was found in the disassembly and checked in an emulator, unless it says otherwise.

## Hidden features

- **[Hardware test mode](Hardware_test_mode.md)**: hold A and B while switching on. A button test with a version number and a RAM test that always reports FAIL, followed by a full-screen colour test.

## Unused games

- **[Aero Engine](Aero_Engine.md)**: sub-game 4 of the [shared engine](Shared_engine.md), a complete horizontally scrolling space shooter. The menu passes the engine nine of its ten sub-game numbers and never 4.

No other unused game exists as a separate program: every part of the ROM belongs to the menu, the shared engine or one of the 41 stand-alone games on the menu.

## Unused content in games

- **[Fire Fight](Fire_Fight.md)**: a complete title screen reading "FIRE FIGHTER", cut by pointing the game's first state past it. A one-byte patch restores it.
- **[Dragon's Tail](Dragons_Tail.md)**: a complete title screen reading "DRAGON FIRE / PRESS START", the game's name on the *25 Games* unit. No code ever enters the kernel state that draws it, and the step that should wait for Start is empty. A one-byte patch shows it.
- **[Patch'n Go](Patchn_Go.md)**: a complete title screen reading "BUY DRUG" with a blinking START, kept as stage 2 of the stage table. The routine that loads it ($D504) is never called or referred to anywhere in the game. A three-byte patch shows it.
- **[Drop and Stock](Drop_and_Stock.md)**: a title routine ($C16B) that nothing calls, with its tables. A crate title picture and a "◄ START ►" sprite that were never displayed are probably its graphics.
- **[Boot menu](Boot_menu.md)**: a 51st game name, "Seaworld", that no pointer leads to. Later VG Pocket models, the VG Pocket Mini and VG Pocket Max, use the name Sea World for a puzzle game that is not in the 50-in-1.
- **[Smart Monkey](Smart_Monkey.md)**: a title screen with the two monkeys and a **1PLAYER** / **2PLAYERS** choice, kept as stage 1. The routine that shows it ($C2C9) is never called, so the game's two-player mode, which the main loop still checks for, can't be reached. A three-byte patch shows it.

### Probable

These are graphics that were never displayed in testing, in games that start straight into play. The code has not yet been checked to rule out that they appear somewhere:

- **[Ricochet](Ricochet.md)**: large START lettering and cartoon-face picture tiles.

### Data that nothing reads

- Music that no code requests: [Smart Monkey](Smart_Monkey.md), [Space Shooter](Space_Shooter.md), [Ricochet](Ricochet.md) and [Sky Mission](Sky_Mission.md) have songs but play none, and the [Shared engine](Shared_engine.md) has an eleventh song no sub-game uses. [Go Bang](Go_Bang.md) has five songs that no pointer leads to, and its difficulty screen, which asks for music, is silent. See [Sound driver](Sound_driver.md).

Each of these was checked for readers: no jump, call, jump-table entry or pointer reaches it, and no emulator recording touches it.

- **[Shared engine](Shared_engine.md)**: stage records 0-2 and their screens are never loaded; the engine only ever asks for stages 3-6. They hold an earlier front end: FAST RUNNER and Rally RACER title screens and a TV TILT BOY menu listing the engine's ten games, with a "For Joypad Control" and a "For Tilt Control" column. The menu's cursor and control marker survive as two object types that nothing creates; the code that loaded the menu and started a game is gone, and no tilt input exists.
- **[Paddle Ball](Paddle_Ball.md)** and **[Rainbows](Rainbows.md)**: each holds the same 3,578-byte bank, a complete ten-screen scrolling map, which neither game ever maps or loads.
- **[Boot menu](Boot_menu.md)**: three complete songs that the menu never requests (the same songs are in [Leap](Leap.md) and [Free Throws](Free_Throws.md)).
- **[Paddle Ball](Paddle_Ball.md)**: ball paths 1-3 are never used, because the path number is only ever set to 0.
- **[Free Throws](Free_Throws.md)**: the pause routine is never called, so the game has no pause. A meter-drawing routine and a small sound-effect engine are never called either.
- **[Sky Mission](Sky_Mission.md)**: an interrupt handler that is installed but never switched on, and music requests 0-2 that are never issued.
- **[Chuck Holes](Chuck_Holes.md)**: a song whose header lists three channels but whose count allows two, so the third channel never plays.
- **[Quick Shot](Quick_Shot.md)**: a song header that no pointer refers to, and sound data after end markers in sounds 40 and 42-44.
- **[Sea Destroyer](Sea_Destroyer.md)**: a music stream that is never played, because the header for sounds $28-$2C points at the end byte just before it. [Quick Shot](Quick_Shot.md), [Sub Hunter](Sub_Hunter.md) and the [shared engine](Shared_engine.md) (the music of [Bandit Racer](Bandit_Racer.md), [River Racing](River_Racing.md) and [Motor Rally](Motor_Rally.md), whose square-1 part never plays) have songs laid out the same way. Sea Destroyer also has 7 KB of random-looking bytes that nothing reaches and that are not identified.
- **[Drop and Stock](Drop_and_Stock.md)**: songs $28, $2A and $2C are never requested, and $29 only by the uncalled title routine.
- **[Matching Diamonds](Matching_Diamonds.md)**: an 18th level board after the 17 that are used, with no pointer to it: the last board with fewer pieces.
- **[Jewels](Jewels.md)**: a spare copy of its background tiles in bank $1BB that no code selects, and START lettering that is never shown.
- **[Leap](Leap.md)**: italic digits 0-9 in a bank that is never used, and a map screen that the screen table does not list.
- **[Patch'n Go](Patchn_Go.md)**: an eleventh garden layout with no pointer to it.
- **[Target Shoot](Target_Shoot.md)**: three tables of eight entries read with an index of 0-6, so each eighth entry is unused.
- **[Earth'sstarfighter](Earthsstarfighter.md)**: round-intro handlers for a fifth round that does not exist, and two unused metasprites.
- **[Grow and Mow](Grow_and_Mow.md)** and **[Paint](Paint.md)**: sound effects with complete data that are never requested.
- **[Fungi](Fungi.md)**: a bank holding only 12 letter-like tiles, never used.
- **[Air War](Air_War.md)**: a ninth map screen that the screen table does not list, with eleven metatiles of its own: the status bar's LF, plane, SC and digit pieces.
- **[Space Shooter](Space_Shooter.md)**: two sprite frames that are never drawn, a START sign and a score box.
- **[Fire Fight](Fire_Fight.md)**: four more walking figures for the guests, never chosen because every guest is created with the first.
- **[Quick Shot](Quick_Shot.md)**: the headers of two flag frames are never loaded; they match the header that is used.
- **[Egg Catcher](Egg_Catcher.md)**: a second action of the level-start message object that is never chosen, and seven spare sprite palettes.
- **[Lawn Gems](Lawn_Gems.md)**: a second action of the game-over object that shows the PAUSE lettering, never chosen.
- The first byte of most banks holds the bank's own number and is never read; a few banks hold nothing else (for example [Bull's Eye](Bulls-eye.md) bank $1AD).

## Leftover files

- **[Leftover development files](Leftover_development_files.md)**: source code of the [JungleTac kernel](JungleTac_kernel.md) and of a music and palette data file, Sunplus u'nSP assembler and C compiler listings, the MS-DOS error message table, the dialog texts of a DOS debugger pieces of x86 machine code (in [Leap](Leap.md) and [Free Throws](Free_Throws.md)), pieces of a RealMedia movie file (in [Fire Fight](Fire_Fight.md)) and of an MP3 (in [Egg Catcher](Egg_Catcher.md)), left in unused ROM space.

## Unused code

The disassembly marks as data every byte that was not seen running in the emulator, so code that never runs in normal play shows up there. Details are in the linked articles.

### Shared code

- A free-scroll routine, which moves the map with the d-pad, is linked into twenty games but never called.
- Hit-test loops from the kernel's collision library with no caller, in [Sub Hunter](Sub_Hunter.md), [Lawn Gems](Lawn_Gems.md), [Sea Destroyer](Sea_Destroyer.md) and [Fun Moves](Fun_Moves.md).
- Two "clear both axes" routines that call the Y routine twice and are never called, in the kernel ([Sub Hunter](Sub_Hunter.md)) and in the [shared engine](Shared_engine.md).
- In the shared sound driver, a store after a branch that is always taken can never run. The same bytes are in every copy of the driver (see [Pool Pro](Pool_Pro.md)). Every copy also stores square 2's period history over the sound request byte; no sound turns that history on (see [Sound driver](Sound_driver.md)).
- Spawn wrappers whose slot range is empty, so the search starts past the object table: in the [shared engine](Shared_engine.md), [Road Works](Road_Works.md) and [Fire Fight](Fire_Fight.md).
- Library code with no caller: the kernel's trig-like tables (e.g. in [Smash Ball](Smash_Ball.md), [Ricochet](Ricochet.md), [Paddle Ball](Paddle_Ball.md) and [Space Shooter](Space_Shooter.md)) and a decimal conversion routine (e.g. in [Chuck Holes](Chuck_Holes.md) and [Sub Hunter](Sub_Hunter.md)). Most games also carry, uncalled, the kernel's byte stack, minor-state, score-add and high-score routines, map loading, collision and camera-follow code, sine and arctangent tables, and in [Leap](Leap.md), [Fun Moves](Fun_Moves.md), [Grow and Mow](Grow_and_Mow.md) and [Quick Shot](Quick_Shot.md) the [shared engine](Shared_engine.md)'s car-engine sound library.
- Two speed-lookup routines built without their table address, in [Flying Fish](Flying_Fish.md), [Bull's Eye](Bulls-eye.md), [Egg Catcher](Egg_Catcher.md) and the [shared engine](Shared_engine.md) (never called).
- Sounds that cannot be requested: the sound headers 1-5 in [Earth'sstarfighter](Earthsstarfighter.md), [Free Throws](Free_Throws.md), [Jewels](Jewels.md) and [Sky Mission](Sky_Mission.md). Some songs with valid headers are never requested either (e.g. Free Throws songs $29-$2C, Sky Mission songs $28-$2A).
- Duplicated banks that no recording reads: [Sky Mission](Sky_Mission.md) bank $1DB and [Jewels](Jewels.md) bank $1BB are copies of other banks.

### Boot menu

- The [boot menu](Boot_menu.md)'s hardware test (above).
- The menu's power-button code, which the emulator cannot trigger. Its short-press path, which would return to the menu, can never run.
- A free-scroll routine and an empty state dispatcher, as in the games, never called.

### Games

- [Air War](Air_War.md): the random offsets of the player's explosion are read from a page of program code.
- [Bandit Racer](Bandit_Racer.md) has data for a fifth stage that is never played. Its status panel is copied with twice its length, so program code is written to a hidden part of the nametable.
- [Butterfly Catch](Butterfly_Catch.md) has a hidden stage select: press Select while READY is shown. Its delay loop restores the registers in the wrong order.
- [Chuck Holes](Chuck_Holes.md): the last 8 bytes of every level-grid slot are never read.
- [Drop and Stock](Drop_and_Stock.md): a loop that checks a thrown crate against the items uses the wrong registers.
- [Flying Fish](Flying_Fish.md), [Target Shoot](Target_Shoot.md) and [Get it Right](Get_it_Right.md) have hit checks or title code with no caller.
- [Fun Moves](Fun_Moves.md): a new record replaces the record below it instead of pushing the lower ones down.
- [Fungi](Fungi.md): a complete title loop that sits behind a lone `RTS` and never runs.
- [Globs](Globs.md): one of the neighbour cells is never checked, and the outermost ring of cells is never redrawn when it turns.
- [Leap](Leap.md): the A button is ignored, and routines that would add or take away a heart and spawn objects have no caller.
- [Matching Diamonds](Matching_Diamonds.md): Start does nothing, and the intro letter routine throws a result away. The game hangs after 27 returns to the title, because each one leaves 2 bytes on the stack.
- [Motor Rally](Motor_Rally.md): the steering routine rewrites Left as Right.
- [Paddle Ball](Paddle_Ball.md): the game crashes after 19 completed games, because each one leaves 6 bytes on the stack.
- [Patch'n Go](Patchn_Go.md): a store into ROM slows the walker's animation, and the time bonus carries wrongly.
- [Pipelines](Pipelines.md): the code for diagonal pad presses can never run.
- [Quick Shot](Quick_Shot.md) has an object type (9) that only a routine with no caller spawns.
- [Ricochet](Ricochet.md) has an eleventh brick layout that is never loaded, a dead game-complete branch in its "next level" item, and several items share identical code.
- [Road Ace](Road_Ace.md): the jump code reads the first byte of a routine as data.
- [Road Works](Road_Works.md) has a pause on Select whose code is never called, a two-player score library that nothing calls, and a map-object spawner with no caller. The kernel's whole object engine is linked in but never runs.
- [Sky Fighter](Sky_Fighter.md) has a restart routine, a stub and two sound helpers with no reference, and a branch that always undoes an `INC`.
- [Sky Fighter](Sky_Fighter.md): one enemy's shot ring has no limit on its slot search (not reached in play), and the boss-death clear loop clears only one slot.
- [Shared engine](Shared_engine.md): sound effects 2, 6 and 7 are never played, two entry modes of the wave-enemy spawner are never used, and [Pipelines](Pipelines.md) and [Butterfly Catch](Butterfly_Catch.md) have routines with no caller.
- [Sky Mission](Sky_Mission.md): the upward speed is never capped, and the B button does nothing.
- [Smart Monkey](Smart_Monkey.md): a display timer is given the wrong value, and the second shot can never hit the rising object.
- [Rainbows](Rainbows.md): the sparkle animation reads one byte past its table.
- [Sea Destroyer](Sea_Destroyer.md) has an object type that nothing creates.
- [Sub Hunter](Sub_Hunter.md): random cells 16-31 are never chosen, and the search for a submarine's cell can look one entry past the table.
- [Target Shoot](Target_Shoot.md): a spawn test compares with the wrong byte.

## Screens that are used after all

Some stage records were never read in random play, but the game does use them:

- [Matching Diamonds](Matching_Diamonds.md): the level-complete screen (stage 3) and the ending (stage 0).
- [Pool Pro](Pool_Pro.md): the round tally and the VICTORY picture (stages 4 and 5).
- [Patch'n Go](Patchn_Go.md): the STAGE CLEAR tally (stage 1).
- Later levels and other play areas, by record number: [Fire Fight](Fire_Fight.md) 2-10, [Quick Shot](Quick_Shot.md) 2-3, [Get it Right](Get_it_Right.md) 1 (a second board), [Paddle Ball](Paddle_Ball.md) 1-7 (other backgrounds) and [Paint](Paint.md) 1-12 (the maze in other colours).
- [Road Race](Road_Race.md)'s PAUSE sign, a sprite rather than a stage record, was never drawn in testing either, but Start pauses the game and shows it.
- [Sky Fighter](Sky_Fighter.md)'s single record is its play area, which play does show; the game draws its stages from maps, and its stage loader is never called.

*Categories: VG Pocket 50-in-1, Unused content*
