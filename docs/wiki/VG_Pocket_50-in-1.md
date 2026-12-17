<!-- Generated from wiki/VG_Pocket_50-in-1.wiki by tools/wiki2md.py; do not edit. -->

# VG Pocket 50-in-1

| VG Pocket 50-in-1 |  |
|---|---|
| **Developer** | JungleTac[^wp] |
| **Publisher** | PDP (Performance Designed Products)[^wp] |
| **Hardware** | [VT09](VT09.md) "OneBus" famiclone system-on-chip |
| **Screen** | 2-inch colour LCD[^wp] |
| **ROM** | 4 MB (32 Mbit) |
| **Games** | 50 on the menu, plus [one hidden](Aero_Engine.md) |

The **VG Pocket 50-in-1** (shown on its title screen as *vgPocket 50 games*) is a handheld game system with fifty built-in games. It belongs to the VG Pocket line of handhelds, which JungleTac built and Performance Designed Products (PDP) sold in the 2000s.[^wp] Inside is a [VT09](VT09.md) chip, an enhanced clone of the NES console hardware, so every game is a 6502 program.

The games are short titles grouped into five categories on the [menu](Boot_menu.md): Action, Racing, Shooting, Sports and Wits. Most of them run on the same in-house library, the [JungleTac kernel](JungleTac_kernel.md). Nine of them share a single program, the [shared engine](Shared_engine.md), which also contains a tenth game that the menu never starts.

## Games

In menu order. The number in brackets is how many games the category has.

### Action (5)

[Get it Right](Get_it_Right.md), [Lawn Gems](Lawn_Gems.md), [Leap](Leap.md), [Road Works](Road_Works.md), [Smash Ball](Smash_Ball.md)

### Racing (4)

[Bandit Racer](Bandit_Racer.md), [Motor Rally](Motor_Rally.md), [Road Ace](Road_Ace.md), [Road Race](Road_Race.md)

### Shooting (6)

[Air War](Air_War.md), [Earth'sstarfighter](Earthsstarfighter.md), [Quick Shot](Quick_Shot.md), [Sky Fighter](Sky_Fighter.md), [Space Shooter](Space_Shooter.md), [Sub Hunter](Sub_Hunter.md)

### Sports (4)

[Bulls-eye](Bulls-eye.md), [Free Throws](Free_Throws.md), [Surfs Up](Surfs_Up.md), [Target Shoot](Target_Shoot.md)

### Wits (31)

[Bird Craze](Bird_Craze.md), [Bird Droppings](Bird_Droppings.md), [Bounce](Bounce.md), [Butterfly Catch](Butterfly_Catch.md), [Chuck Holes](Chuck_Holes.md), [Dragon's Tail](Dragons_Tail.md), [Drop and Stock](Drop_and_Stock.md), [Egg Catcher](Egg_Catcher.md), [Fire Fight](Fire_Fight.md), [Flying Fish](Flying_Fish.md), [Fungi](Fungi.md), [Globs](Globs.md), [Go Ball](Go_Ball.md), [Go Bang](Go_Bang.md), [Grow and Mow](Grow_and_Mow.md), [Jewels](Jewels.md), [Matching Diamonds](Matching_Diamonds.md), [Fun Moves](Fun_Moves.md), [Paddle Ball](Paddle_Ball.md), [Paint](Paint.md), [Patch'n Go](Patchn_Go.md), [Pipelines](Pipelines.md), [Pool Pro](Pool_Pro.md), [Rainbows](Rainbows.md), [Ricochet](Ricochet.md), [River Racing](River_Racing.md), [Sea Destroyer](Sea_Destroyer.md), [Sky Mission](Sky_Mission.md), [Smart Monkey](Smart_Monkey.md), [Spin Ball](Spin_Ball.md), [Wake the Baby](Wake_the_Baby.md)

## Hidden and unused content

- [Hardware test mode](Hardware_test_mode.md): a factory test screen reached by holding A and B at power-on.
- [Aero Engine](Aero_Engine.md): a complete space shooter inside the shared engine that no menu entry launches.
- [Leftover development files](Leftover_development_files.md): pieces of source code, compiler listings and MS-DOS memory left in unused ROM space, including part of the source of the JungleTac kernel.

See [Unused content](Unused_content.md) for the full list.

## Technical overview

- [Boot menu](Boot_menu.md): how the menu is laid out and how it starts a game.
- [VT09](VT09.md): the system-on-chip, its banking and its 16-colour graphics modes.
- [JungleTac kernel](JungleTac_kernel.md): the start-up code, main loop, object system and NMI handler shared by the games.
- [Shared engine](Shared_engine.md): the program that holds ten games.
- [Sound driver](Sound_driver.md): the music and sound-effect driver that every game carries, and the sounds of each game.

*Categories: VG Pocket 50-in-1, Handheld game systems*

## References

[^wp]: [VG Pocket](https://en.wikipedia.org/wiki/VG_Pocket), Wikipedia (revision of 2 July 2026). The article lists the "VG Pocket 50" as having 50 built-in games and a 2" screen.
