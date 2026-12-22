<!-- Generated from wiki/Motor_Rally.wiki by tools/wiki2md.py; do not edit. -->

# Motor Rally

| Motor Rally |  |
|---|---|
| **Category** | Racing (slot 2 of 4) |
| **Genre** | Motorcycle racing seen from behind the rider |
| **Program** | `engine10`, ROM $020000-$03FFFF |

**Motor Rally** is a motorcycle racing game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md), in the Racing category of the [boot menu](Boot_menu.md).

## Gameplay

The player rides a red motorcycle with a rider in red and white, seen from behind. The road runs into the distance towards a line of trees under a blue sky with clouds; it has red-and-white kerbs at the edges, and white centre markings. It is always straight and flat; it only shifts to the side as the bike moves across it. Street lamps stand beside the road.

Before the start a set of three lights hangs over the road. All three are red before a race and turn green one after another during the count-down; in a later run all three were seen green. Other riders on green-and-white motorcycles appear ahead and are overtaken or pass the player. A clock counts down from 02:08; when it reaches 00:00 the words **TIME OVER** appear and a new race starts from 02:08. When the distance left reaches 0 first, the course is finished (see [Later courses](#later-courses)).

The game is apparently the same as *Motor Rally* on the *25 Games* plug-and-play unit, where the race also begins with 2:08 on the clock, the player must avoid other riders and road blocks, a collision stops the bike and costs time, and the race ends when the time runs out.[^pp25] Road blocks were not seen in testing, although barriers are among the objects of the game.

## Screens

- **Start:** the bike on the starting line under the three lights. No title screen was seen; the game begins directly on the road.
- **Race:** the road view with the dashboard below.
- **Time over:** **TIME OVER** in red letters over the sky; the lights reappear, all red, and the race restarts.
- **Pause:** **PAUSE** in red letters above the road.
- **Finished:** **FINISHED** blinks in red letters over the sky; the clock stops and the bike stands at **000KM/H**.

In a later test run the bike was ridden until the time ran out. The distance number fell from **04118** to **01431**, so the course was not finished. At **TIME OVER** the bike stood still (**000KM/H**) with the rider's foot on the road.

| ![Racing at 160 km/h, with a street lamp beside the road](../../wiki/images/Motor_Rally_race.png) | ![TIME OVER with 01431 left](../../wiki/images/Motor_Rally_time_over.png) |
|---|---|
| Racing at 160 km/h, with a street lamp beside the road | TIME OVER with 01431 left |

## Status bar

The lower quarter of the screen is a green and grey dashboard with three panels:

- In the middle, two small displays: the remaining time (e.g. **02:08**) and a five-digit number that starts at **04118** and goes down during the race, the distance left; the course is finished when it reaches **00000**. Below them, the speed as three digits followed by **KM/H** (e.g. **038KM/H**).
- On each side, a gauge with three columns of white bars whose height changes during the race.

## Later courses

The game has four courses. In a later run the bike was ridden with A held and no steering. So that the time would not run out first, the clock's minutes digit ($06EC) was raised from 2 to 9 in RAM at the start of each course; the ROM was not changed. The clock readings in these pictures are therefore not real times.

When the distance reaches 0, **FINISHED** blinks in red letters over the sky, the clock stops and the bike stands at **000KM/H**. Pressing B starts the next course. Courses 2-4 start like the first, with the three lights, **02:08** on the clock and **04118** left. After the fourth course, B gives a black screen, and then the game starts again at course 1.

| ![FINISHED at the end of course 1](../../wiki/images/Motor_Rally_finished.png) | ![The start of course 2, with the first light green](../../wiki/images/Motor_Rally_course_2_start.png) | ![FINISHED at the end of course 4](../../wiki/images/Motor_Rally_course_4_finished.png) |
|---|---|---|
| FINISHED at the end of course 1 | The start of course 2, with the first light green | FINISHED at the end of course 4 |

| ![All three lights green, after the game started again at course 1](../../wiki/images/Motor_Rally_lights_green.png) |  |  |
|---|---|---|
| All three lights green, after the game started again at course 1 |  |  |

## Unused curves and hills

The program contains code for curves, which push the bike to the outside and move the skyline sideways, and for hills, which raise and lower the horizon. It is run on every frame, but the four bytes that control it are never written: the curve direction ($06DD), the curve step ($06DF), the hill flags ($06DE) and the hill step ($06E0) stay 0 throughout. The four unused turn signs described below fit this. The code was tried in the emulator by writing the bytes on every frame of a race. With a curve switched on, the bike drifts across the road to the kerb and the skyline slides away to the side; with a hill, the horizon rises by about 15 lines. The road itself stays straight in both cases, so the part that would bend it is missing or was never written.

A reaction of the other riders is switched off in the same way: a rival close to the player would ride a little faster than he does ($A58E, bank $013), but only if $06D0 or $06D1 is not 0, and the game only ever clears them.

| ![The curve code switched on by hand: the bike is pushed to the kerb](../../wiki/images/Motor_Rally_curve_drift.png) | ![The hill code switched on by hand: the horizon is higher and the road longer](../../wiki/images/Motor_Rally_hill.png) |
|---|---|
| The curve code switched on by hand: the bike is pushed to the kerb | The hill code switched on by hand: the horizon is higher and the road longer |

## Graphics not seen in testing

![Ten frames of the player's motorbike that no animation uses: leaning hard to the right and to the left, and a second upright set.](../../wiki/images/Motor_Rally_unused_bike.png)\
*Ten frames of the player's motorbike that no animation uses: leaning hard to the right and to the left, and a second upright set.*

![Turn-warning signs that are never placed beside the road.](../../wiki/images/Motor_Rally_unused_signs.png)\
*Turn-warning signs that are never placed beside the road.*

The recordings never displayed 5,504 bytes of this game's pictures, and the program uses none of them.

- **Motorbike frames** ($0091A0-$00A75F, 4,512 bytes): frames 5-11 and 13-15 of the sprite table, the bike leaning in three steps to each side and four more upright frames. **Unused.** The bike's animations name only frames 0-4 and 12 (upright, and one slight lean each way), and the bike's routines only step through those lists.
- **Turn signs** ($00B680-$00B77F, 256 bytes): frames 43-46, white signs with a red arrow bending left or right. **Unused**: no object type has them in its animation. The objects the game creates are the rival bikes, the lamp posts, the barriers, the starting lights and the messages.
- **A second set of digits** ($003BA0-$003C5F and $003CC0-$003CFF, 256 bytes): 0-9, **KM**, **/H**, a colon and a bar symbol in a plain outlined font, stored in the tile set of the road picture. **Unused**: the dashboard has its own digits in its own tile set, no screen of the game holds these, and none was displayed in any run.
- **Loose sprite tiles** ($008B80-$008FDF, $00AFA0-$00AFDF and $00B780-$00B7FF, 480 bytes): tiles at the ends of the sprite pages that are on no sprite, most of them the same bytes as tiles a little further on. **Unused.**

Copies of some of this game's sprite tiles also sit unused in the sprite pages of [River Racing](River_Racing.md), [Butterfly Catch](Butterfly_Catch.md) and [Go Ball](Go_Ball.md).

## Technical

Runs in the [shared engine](Shared_engine.md) as sub-game 1 (module `engine10`, ROM $020000-$03FFFF). It is one of the three sub-games with their own NMI and IRQ handlers (see [shared engine](Shared_engine.md)).

Motor Rally uses stage 3 of the engine's stage table (set at $A8EB).

The course number is kept in $93; B after **FINISHED** adds 1 to it. A course ends when the camera position $06CF reaches $70. The course table at $B6B9 gives all four courses the same length ($70), the same distance (**04118**) and the same time (**02:08**). The courses differ in their lists of roadside objects (two lists per course, at $B6E1) and in the value that reloads the timer for the other riders ($B303): $A0, $80, $60 and $40 frames for courses 1-4.

`ReadPadFacing` ($F012 in the shared engine), which Motor Rally's steering calls, rewrites the pad byte $34 as Right only (`AND #$FD / ORA #$01`) both in its Right branch and in its Left branch. The Left branch looks like a copy of the Right one that was not changed.

The game's music (request 1, sound $29) has a square-1 part ($BC9F-$BD8F, bank $01C) that never plays: the song header points that channel at an end byte just before it ($BC9E), so the music is heard on square 2 and the triangle only. See [shared engine](Shared_engine.md). Checked in the emulator: the driver reads the end byte and nothing of the part after it, and with the header pointer moved one byte on in a copy of the ROM the part plays in time with the rest of the song.

*Categories: VG Pocket 50-in-1, Racing games*

## References

[^pp25]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki.
