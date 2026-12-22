<!-- Generated from wiki/Sound_driver.wiki by tools/wiki2md.py; do not edit. -->

# Sound driver

The **sound driver** plays the music and sound effects of every game on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md). All 43 programs in the ROM (the 41 stand-alone games, the [shared engine](Shared_engine.md) and the [boot menu](Boot_menu.md)) carry their own copy of the same JungleTac driver. The copies hold the same code with small differences, assembled at different addresses and with their variables at different RAM addresses. Each program has its own music and effects. Nothing in the ROM names the songs.

## Where it runs

Each copy sits in one 8 KB bank of its program. Once per frame the NMI handler of the [JungleTac kernel](JungleTac_kernel.md) maps that bank at CPU $8000 and calls the driver's entry routine, then maps the previous bank back. The exceptions:

- The [shared engine](Shared_engine.md) maps the driver bank ($01C) at $A000 through its MMC3-style registers and calls $ACB6.
- [Earth'sstarfighter](Earthsstarfighter.md) has an NMI handler of its own. It calls a routine that maps bank $14 of the game (ROM bank $054) at $8000 and calls $8CB5.
- In [Target Shoot](Target_Shoot.md) the driver is in the fixed bank at $C000 (entry $CCB6). The NMI handler still maps a bank at $8000 first, as in the other games.

In every copy the entry routine starts $CB5 bytes after the routine that stops all channels (`SoundStopAll` in the shared engine). In 18 programs the driver begins at the start of its bank ($8001, $8000 in Earth'sstarfighter, $A001 in the shared engine, $C001 in Target Shoot). In the other 25 it begins further into the bank, between $8301 and $8E89. The driver keeps its variables in a block of about $E0 bytes of RAM: at $0500 in 22 programs, $0C12 in 9, $0700 in 4, $0E12 in 3, and $0400, $0C52, $0D52, $0E00 or $0E92 in one program each.

## Requests

Games do not call the driver. They write a *request number* to the driver's request byte (offset $CD in its RAM block, for example $05CD or $0CDF). Once per frame the entry routine:

1. calls the power-switch check (a press of the power button writes $04 to the VT09 register $411C; a short press was meant to return to the menu, but the limit between short and long is always 0, see [Boot menu](Boot_menu.md#power-handling)) and the idle timer, which makes the same write after three minutes without a button;
1. reads the request byte: $FF means no request, and $FE stops all channels and silences the APU. Any other value is an index into the *request table*. The routine starts the sound number found there (`StartSound`) and sets the request byte back to $FF;
1. updates the six channels (`UpdateSoundChannels`).

The 48-byte request table is the same in all 43 programs:

| Requests | Sounds | Kind |
|---|---|---|
| $00-$0E | $28-$36 | music |
| $0F | $37 | DMC sample |
| $10-$2F | $06-$25 | sound effects |

A pointer table of two-byte addresses, one per sound number, follows the request table. A sound the program does not have has the pointer $0000. In most programs the table ends after the last song (after $28 in Road Race, $2C in Sub Hunter, $32 in the shared engine), and the first song's header follows it. Requests that lead past the end of the table or to a $0000 pointer have no sound; this is true of most of the 48 requests.

## Sounds and channels

A sound starts with a header: the number of tracks minus one, then for each track a channel number and the address of its data stream. The driver has six channels:

| Channel | Plays on |
|---|---|
| 0 | square 1 (music) |
| 1 | square 2 |
| 2 | triangle |
| 3 | noise (music, including drums) |
| 4 | square 1 (effects) |
| 5 | noise (effects) |

Sounds $28 and up (music) stop every channel first. A lower-numbered sound (an effect) takes a channel only if the sound already playing there has a number that is not higher. While channel 4 plays an effect, the music on channel 0 keeps running but does not write to square 1.

Every song in the ROM uses two or three of channels 0-2 (the squares and the triangle), and the effects use only channels 4 and 5. Sounds 1-5 are drum sounds, which the noise channel plays for its notes through a 16-entry drum table (`PlayDrumNote`). Every program has them, but none of its songs uses the noise channel. Sound numbers $37 and up are DMC samples. For these, `PlayDmcSample` writes a 4-byte entry of a table, selected by the sound number minus $35, to the DMC registers $4010-$4013.

## Data streams

Each channel reads its stream once its current note has run out:

- A byte below $C0 is a note: the high nibble selects the pitch from a note table, and the low nibble is the length in units of the channel's tempo.
- Bytes $C0 and up are commands in four groups, selected by the high nibble ($C-$F) through a table of handlers, with the low nibble as their value.
- In the $F group, $FB marks a loop point, $FD calls a part of the stream and returns from it, $FE repeats a part a given number of times, $FE $FF followed by an address jumps there, and $FF ends the channel.
- The volume of each note follows a volume envelope from a table, with a release step when the note is near its end. The pitch can follow a pitch envelope. The triangle's notes are timed with its linear counter.
- Music loops with $FE $FF back to an earlier point, so it plays until the game stops it or starts another sound. Most effects end with $FF.
- A second stream format (bit 0 of the channel's mode) uses $F0-$FA for notes.

## Request $0F

Request $0F leads to the DMC sample $37 in every program. Its table entry is the same everywhere: rate $D, start $C000, 321 bytes. $C000 is the start of the program's first fixed bank, which holds code, not sample data. No program requests $0F.

## Sounds in each program

The table counts the requests $00-$0E (music) and $10-$2F (effects) that lead to a valid sound header. "Requested" counts those the program's code asks for. Most requests are a constant stored to the request byte. The rest are computed by the game: the shared engine plays the sub-game's number, Earth'sstarfighter the round number plus 2, Smash Ball the round number minus 1. In the shared engine, Air War and Aero Engine start their music in a way that was not traced in the code; recorded runs of both games play requests $03 and $04. "Never requested" lists the requests that lead to a sound that no code asks for. Where several requests lead to the same sound header, the number of different sounds is given in brackets. The "Requested" columns rest on the code, not on the emulator's access log: some of the recordings merged into that log were made with the request byte written directly, to start every sound, so sound data that no game code requests can be marked as read there.

| Program | Driver bank | Entry | Request byte | Music: Requests | Music: Requested | Music: Never requested | Effects: Requests | Effects: Requested | Effects: Never requested |
|---|---|---|---|---|---|---|---|---|---|
| [Shared engine](Shared_engine.md) | $01C | $ACB6 | $07CD | 11 (7 different) | 10 | $0A | 14 | 7 | $15, $16, $17, $18, $19, $1A, $1C |
| [Earth'sstarfighter](Earthsstarfighter.md) | $054 | $8CB5 | $0ECD | 6 | 5 | $01 | 6 | 5 | $10 |
| [Fire Fight](Fire_Fight.md) | $062 | $8CB6 | $0EDF | 2 | 2 | none | 8 | 6 | $13, $15 |
| [Fungi](Fungi.md) | $02C | $8CB6 | $05CD | 2 | 2 | none | 8 | 7 | $16 |
| [Quick Shot](Quick_Shot.md) | $083 | $8CB6 | $0D1F | 5 (4 different) | 2 | $01, $02, $03 | 11 | 5 | $13, $14, $17, $18, $19, $1A |
| [Leap](Leap.md) | $095 | $8CB6 | $0CDF | 5 | 3 | $00, $03 | 9 | 6 | $12, $13, $15 |
| [Sky Fighter](Sky_Fighter.md) | $0AC | $9B3E | $05CD | 1 | 1 | none | 6 | 6 | none |
| [Road Race](Road_Race.md) | $0BC | $9486 | $05CD | 1 | 1 | none | 6 | 6 | none |
| [Matching Diamonds](Matching_Diamonds.md) | $0CC | $93DE | $05CD | 2 | 1 | $00 | 8 | 2 | $10, $11, $12, $13, $14, $17 |
| [Paddle Ball](Paddle_Ball.md) | $0DC | $8CB6 | $05CD | 3 | 1 | $00, $01 | 1 | 1 | none |
| [Smart Monkey](Smart_Monkey.md) | $0EC | $8CB6 | $05CD | 5 | 0 | $00, $01, $02, $03, $04 | 16 | 12 | $12, $17, $1B, $1C |
| [Fun Moves](Fun_Moves.md) | $0FD | $8CB6 | $0CDF | 1 | 1 | none | 13 | 2 | $10, $11, $13, $14, $15, $16, $17, $18, $19, $1A, $1B |
| [Pool Pro](Pool_Pro.md) | $10C | $8CB6 | $05CD | 1 | 1 | none | 3 (2 different) | 3 | none |
| [Get it Right](Get_it_Right.md) | $11D | $923A | $05CD | 5 | 2 | $00, $03, $04 | 8 | 4 | $14, $15, $16, $17 |
| [Smash Ball](Smash_Ball.md) | $124 | $8CB6 | $05CD | 4 | 4 | none | 9 | 6 | $11, $15, $16 |
| [Wake the Baby](Wake_the_Baby.md) | $12C | $9662 | $05CD | 2 | 2 | none | 6 | 5 | $11 |
| [Globs](Globs.md) | $135 | $8CB6 | $05CD | 1 | 1 | none | 1 | 1 | none |
| [Free Throws](Free_Throws.md) | $13D | $8CB6 | $0CDF | 5 | 1 | $00, $02, $03, $04 | 6 | 3 | $12, $13, $15 |
| [Chuck Holes](Chuck_Holes.md) | $140 | $920A | $0F5F | 2 | 2 | none | 13 | 6 | $14, $17, $18, $19, $1A, $1B, $1C |
| [Space Shooter](Space_Shooter.md) | $14D | $9174 | $05CD | 1 | 0 | $00 | 4 | 4 | none |
| [Ricochet](Ricochet.md) | $154 | $935E | $05CD | 2 | 0 | $00, $01 | 9 | 3 | $10, $13, $14, $16, $17, $18 |
| [Bounce](Bounce.md) | $15D | $9428 | $05CD | 2 | 1 | $00 | 9 | 9 | none |
| [Bird Craze](Bird_Craze.md) | $165 | $9338 | $05CD | 1 | 1 | none | 3 | 1 | $10, $11 |
| [Patch'n Go](Patchn_Go.md) | $16D | $973C | $05CD | 1 | 1 | none | 4 | 4 | none |
| [Go Bang](Go_Bang.md) | $175 | $9368 | $05CD | 0 | 0 | none | 6 | 5 | $14 |
| [Road Works](Road_Works.md) | $17D | $8FB6 | $04CD | 5 | 2 | $02, $03, $04 | 8 | 3 | $10, $11, $13, $16, $17 |
| [Egg Catcher](Egg_Catcher.md) | $184 | $975B | $0CDF | 1 | 1 | none | 3 | 3 | none |
| [Drop and Stock](Drop_and_Stock.md) | $18C | $8CB6 | $05CD | 5 | 2 | $00, $02, $04 | 16 | 8 | $10, $12, $13, $16, $17, $18, $1B, $1D |
| [Target Shoot](Target_Shoot.md) | $196 | $CCB6 | $07CD | 1 | 1 | none | 5 | 3 | $10, $14 |
| [Dragon's Tail](Dragons_Tail.md) | $19C | $8CB6 | $07CD | 5 (1 different) | 2 | $01, $02, $03 | 3 | 3 | none |
| [Flying Fish](Flying_Fish.md) | $1A4 | $97B5 | $0E1F | 1 | 1 | none | 5 | 2 | $10, $11, $13 |
| [Bulls-eye](Bulls-eye.md) | $1AB | $94A5 | $0CDF | 1 | 1 | none | 4 | 4 | none |
| [Grow and Mow](Grow_and_Mow.md) | $1B5 | $9046 | $0CDF | 1 | 1 | none | 13 | 1 | $10, $11, $13, $14, $15, $16, $17, $18, $19, $1A, $1B, $1C |
| [Jewels](Jewels.md) | $1BC | $96B5 | $0EDF | 1 | 1 | none | 3 | 3 | none |
| [Paint](Paint.md) | $1C3 | $8CB6 | $07CD | 1 | 1 | none | 5 | 1 | $10, $11, $13, $14 |
| [Road Ace](Road_Ace.md) | $1CD | $90EA | $05CD | 3 | 2 | $00 | 3 | 3 | none |
| [Sea Destroyer](Sea_Destroyer.md) | $1D5 | $92E2 | $0EDF | 5 (1 different) | 1 | $00, $01, $02, $03 | 11 | 2 | $10, $11, $12, $13, $14, $15, $17, $19, $1A |
| [Sky Mission](Sky_Mission.md) | $1DC | $95C2 | $05CD | 3 | 0 | $00, $01, $02 | 7 | 7 | none |
| [Surfs Up](Surfs_Up.md) | $1E5 | $9608 | $0CDF | 1 | 1 | none | 13 | 2 | $10, $11, $13, $15, $16, $17, $18, $19, $1A, $1B, $1C |
| [Lawn Gems](Lawn_Gems.md) | $1EB | $94B5 | $0CDF | 5 (1 different) | 1 | $00, $01, $03, $04 | 7 | 7 | none |
| [Rainbows](Rainbows.md) | $1F5 | $96CA | $05CD | 1 | 1 | none | 2 | 1 | $10 |
| [Sub Hunter](Sub_Hunter.md) | $1FB | $94B5 | $0CDF | 5 (1 different) | 1 | $00, $01, $03, $04 | 8 | 8 | none |
| [Boot menu](Boot_menu.md) | $03C | $8CB6 | $05CD | 4 | 1 | $01, $02, $03 | 1 | 1 | none |

Notes:

- **Shared engine:** the routine `PlaySubGameMusic` ($C34E) requests the sub-game number, so each of the ten games has its own entry among requests $00-$09. Some of these lead to the same music: [Bandit Racer](Bandit_Racer.md) (0) and [River Racing](River_Racing.md) (2) share one song, and so do [Air War](Air_War.md) (3) and [Bird Droppings](Bird_Droppings.md) (7), [Aero Engine](Aero_Engine.md) (4) and [Spin Ball](Spin_Ball.md) (9), and [Butterfly Catch](Butterfly_Catch.md) (5) and [Go Ball](Go_Ball.md) (8). Request $0A leads to an eleventh song that no game plays. In songs $28 (also $2A) and $29, the music of Bandit Racer, River Racing and Motor Rally, the square-1 channel points at a lone end byte just before its stream, so the square-1 part ($B9F5, $BC9F) never plays; see [shared engine](Shared_engine.md).
- **Echo overlap:** a stream command can make a square channel keep its last four periods (the "echo"). The driver stores the high bytes of that history at offset $C9 of its RAM block with room for two bytes, so channel 1's entries (index 4-7) are written to offsets $CD-$D0, over the request byte, in every copy. A square-2 note with the echo on would leave its period's high byte as a request for the next frame. No sound in the ROM turns the echo on (checked by running every track of the 43 programs through the driver), so this never happens. The command that turns the echo on is `$EC` followed by a parameter byte. Checked in the emulator: with the echo turned on in the square-2 part of [Bandit Racer](Bandit_Racer.md)'s song in a copy of the ROM, the first note's high period byte ($03) became a request and the driver switched to [Air War](Air_War.md)'s song on the next frame.
- **No music at all:** [Smart Monkey](Smart_Monkey.md), [Space Shooter](Space_Shooter.md), [Ricochet](Ricochet.md) and [Sky Mission](Sky_Mission.md) contain music that their code never requests, and recorded runs of these games (about half a minute each) have no music. 17 more programs have music requests that are never used; in Sub Hunter, Lawn Gems, Sea Destroyer and Dragon's Tail these are the same song as the one the game's code requests. In [Sea Destroyer](Sea_Destroyer.md) that one request is in a start-up state the game never enters, so its song is not heard at all.
- **[Go Bang](Go_Bang.md):** the pointer table ends after sound $27. The bytes after it are the header of a three-channel song, which no pointer leads to. Go Bang's code requests $01 on its EASY/HARD screen. That request leads to sound $29, whose "pointer" is two bytes of that header ($97D8, the song's first stream), so the driver finds no valid header there. The screen is silent in the emulator.
- **Request $04 without a sound:** [Fun Moves](Fun_Moves.md), [Chuck Holes](Chuck_Holes.md), [Grow and Mow](Grow_and_Mow.md), [Jewels](Jewels.md) and [Surfs Up](Surfs_Up.md) have code that requests $04, but sound $2C has the pointer $0000 in these games. In Grow and Mow the request is at $D239, in a jump-table handler of the fixed bank that the recorded play never ran.
- **[Boot menu](Boot_menu.md):** request $00 is the six-second tune played at power-on.

## NSF files

`tools/makensf.py` in the disassembly makes one NSF file for each of the 43 programs from the user's own ROM dump. These files are not distributed. Each file holds the driver's bank and the program's two fixed banks ([Sky Fighter](Sky_Fighter.md) keeps some of its sounds in a fixed bank, and DMC samples can only be read from $C000-$FFFF). The file maps them with NSF bank switching where the program maps them during the NMI. A short start-up routine stops all sounds through the driver's own $FE request, then starts the track's request through the driver's own request handler. Once per frame the player calls the driver's entry routine, just after its call to the power-switch check. The files have 424 tracks in all: every request that leads to a valid sound header, except the DMC request $0F. `tools/musiclist.py` lists the tracks with their request and sound numbers, whether the game requests them, their length in frames, and their channels.

*Categories: VG Pocket 50-in-1, Technical*
