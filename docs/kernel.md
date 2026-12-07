# The JungleTac kernel

Every stand-alone game except Earth'sstarfighter, and the shared engine, carries a copy of the same small run-time library
in its fixed banks ($C000-$FFFF). This project calls it the kernel. Its routine names come from
JungleTac's own source code: a fragment of the kernel source survives in unused space of the ROM
at $304000-$3057FF, interleaved in 16-byte blocks (see [unused.md](unused.md)). Names that are not
in that fragment were chosen for this project.

The reference copy is the one in Sub Hunter (fixed banks at file $3FC000). `tools/symbols.py`
finds the same routines in the other games by matching instruction patterns, with absolute
addresses of $8000 or higher treated as wildcards because the copies sit at different
addresses. Games whose reset code matches `ProMain` get the kernel RAM names in their disassembly.

## Start-up (`ProMain`)

`ProMain` is the reset handler. In order it:

1. disables interrupts and rendering, waits for the PPU (`WaitHBL`), sets up the VT video chip (`InitC3Chip`), and clears the palette, the PPU and the CPU RAM (`ClearPalette`, `ClearPPUBuffer`, `ClearCPUBuffer`);
2. copies the three bytes the menu left on the stack: `$01FD` to `$25` (the $2018 value), `$01FE` to `LaunchChrBase` ($48) and `$01FF` to `LaunchSubGame` ($49);
3. sets up sound (`InitAudio`) and installs the NMI and IRQ hooks in `NMIFunPtr` ($3C) and `IRQFunPtr` ($3A) (`SetVect`);
4. enables NMI and blanks the screen (`EnableNMIInit`, `DarkSceneInit`);
5. enters the main loop `PM_L0`.

## Main loop (`PM_L0`)

Once per frame (Sub Hunter's copy; other games add or drop game-specific calls between the
kernel ones):

```
PM_L0:  NMIFlag |= $80      ; "frame in progress": the NMI skips its updates
        ClrACTFun           ; hide all 64 sprites in the OAM buffer
        BiosKeyFun          ; read the pads: PadPressed $34/$35, PadHeld $36/$37
        AllEVTCVTFun        ; per-object conversion step
        AllEVTPosiFun       ; per-object positioning
        (game routines)
        PlayerRunFun        ; the game's own logic
        AllEVTRunFun        ; run every object's handler
        AllEVTActFun        ; animate objects
        (game routines)
        NMIFlag &= $7F      ; frame ready
        WaitNMI             ; wait until FrameCounter changes
        jmp PM_L0
```

In the second build (Rainbows, Fungi, Matching Diamonds and eight other games, and the menu) the loop
is a routine of its own, here called `MainLoop`: it sets `NMIFlag`, the PPU shadows and `$05CD`,
calls `ClrACTFun`, `BiosKeyFun` and the game's frame routine, then clears `NMIFlag` bit 7 and waits
for the NMI.

## Objects ("EVT")

Game objects live in a table at `EVT_BEG` = $0800 with `EVTMaxNum` = 16 slots. Each property is
an array of 16 bytes, so property *n* of slot *x* is at `$0800 + n*16 + x`. The names known from
the leftover source are:

| Address | Name | Equate in the leftover source |
|---|---|---|
| $0800 | `EVTType` | none; descriptive name: object type, $FF marks a free slot (`SpawnObject`) |
| $0810 | `EVTAction` | none; descriptive name: animation within the type's set (`EVTCVTFun`) |
| $0840 | `EVTYPosiL` | |
| $0870 | `EVTXPosiL` | |
| $0890 | `EVTDispY` | |
| $08A0 | `EVTDispX` | |
| $0970 | `EVTConvert` | `EVT_BEG+EVTMaxNum*$17` |
| $0980 | `EVTParent` | `EVT_BEG+EVTMaxNum*$18` |
| $0990 | `EVTSpeed` | `EVT_BEG+EVTMaxNum*$19` |
| $09A0 | `EVTAngle` | `EVT_BEG+EVTMaxNum*$1A` |
| $0AA0 | `EVTPROBank` | |

Some games are built with a larger `EVTMaxNum`, which spreads every property out (the stride is
read from `InitObject`): 17 slots in Quick Shot, 21 in Flying Fish, 24 in Fire Fight, Jewels and
Sea Destroyer, 26 in Chuck Holes and 30 in Target Shoot. In those games only `EVTType` ($0800)
keeps its name; the other 16-slot names above are not applied.

`SpawnObject` takes the first free slot from `$06` up to (not including) `$07`. Games call it
through small wrappers that set the range; they are named after it, e.g. `SpawnObjectSlot15` or
`SpawnObjectSlots1to11`.

## NMI and IRQ

`NMI` saves the registers and calls the hook in `NMIFunPtr` (`JmpNMIFunPtr`). It then maps the
game's sound bank at $8000, calls the sound driver, and restores the previous bank. (In Sub Hunter
the sound driver is at $94B5 in bank 6; the bank and address differ between games.)

The default hook, `NMIAPPFun`, always rewrites the scroll, $4106, $2010, $2018 and the PPU control
registers. If bit 7 of `NMIFlag` is clear, meaning the main loop finished the frame, it also adds 1
to the 24-bit `FrameCounter`, writes the CHR bank registers (`WriteChrBanks`), flushes the VRAM
update queue (`FlushVramQueue`, list at $0300 with read pointer $2C and write pointer $2D), uploads
the palette (`UploadPalette`) and runs the OAM DMA from $0200. If the main loop overran, the frame
is dropped: nothing is uploaded and `WaitNMI` keeps waiting.

`IRQ` saves the registers and calls the hook in `IRQFunPtr` ($3A).

## Other routines

| Routine | Address (Sub Hunter) | Purpose |
|---|---|---|
| `JumpTableA` | $E149 | `jsr JumpTableA` followed by a table of `.word`s: jumps to entry A. |
| `SetStateMajor`, `NextStateMajor`, `IncStateMajor` | $E15E, $E165, $E173 | Game state machine (`StateMajor` $2F). |
| `SetStateMinor`, `NextStateMinor`, `IncStateMinor` | $E17A, $E17D, $E187 | Sub-state (`StateMinor` $2E). |
| `MapRom8000`, `MapRomA000` | $E18A, $E191 | Write `Addr8000Bank`/`AddrA000Bank` (shifted right once) to $4107/$4108. |
| `WriteChrBanks` | $E198 | Copy `ChrBank*` ($41-$46) to $2012-$2017. |
| `ReadPadsTwice` | $E1BB | Read both pads twice and keep the result only if the reads agree. |
| `UploadPalette` | $E0B1 | DMA the palette buffer at $0400 to PPU $3F00 through $4034/$4014. |
| `ReturnToMenu` | $FAC3 | Copy a stub to $0100 that maps the menu back in and jumps through $FFFC. |
| `RandomNext` | $E028 | `RandomSeed` ($40) = $40 * 21 + 1. |
| `CopyMemory`, `FillMemory` | $E039, $E06D | Copy ($06/$07) bytes from ($04) to ($02); fill ($06/$07) bytes at ($02) with $00. |
| `ClearPaletteBuffer` | $E3D0 | Fill the palette buffer ($0400, $40 bytes) with $0E. |
| `UpdatePadEdges`, `ClearPads` | $E1D7, $E1E6 | New presses = new & ~held for pad X; clear both pads. |
| `LoadStage` | $C15D | Stage number in $52 -> 12-byte stage record -> $4A-$51, $53-$57; then CHR and palette set-up. Not kernel code but part of the game template, in all 40 stand-alone games built on the kernel (some keep the stage number and record in other zero-page bytes); `tools/stages.py` lists every record. |
| `DrawStageNametables`, `DrawNametable` | $C300, $C36D | $4A & 3 picks which nametables get a screen; one screen is 1 KB copied from ROM to the PPU. |
| `ClearObject`, `ClearAllObjects` | $EA13, $ECD1 | Free one object slot / all 16 (and hide all sprites). |
| `SpawnObject`, `InitObject` | $ED52, $ED6D | Find a free slot in a range and set it up from a record at ($04). |
| `MoveObjectY`, `MoveObjectX` | $EACB, $EB88 | Add acceleration to speed and speed to position, per axis, unless the object's flags stop that axis. |
| `StopObjectY`, `StopObjectX`, `SetObjectSpeed` | $EC64, $EC70, $ECA0 | Clear or set an object's speed. |
| `DrawObjects`, `DrawObject` | $F494, $F508 | Draw all objects relative to the camera ($8C-$8F); one object from its frame record (table at $9000). |
| `SetObjectChrBanks`, `SetObjectPalettes` | $F571, $F5DD | Sprite CHR banks and palettes from an object's frame record. |

Routines found in other games and named from them (address in the game named; `tools/symbols.py`
finds the same code in the others):

| Routine | Address | Purpose |
|---|---|---|
| `BiosKeyFun` (second build) | $E1B5 (Fungi) | Read the pads; unless bit 6 of `LaunchSubGame` is set, OR the two pads together into both (bit 7 takes another path). |
| `QueueScreenBlock` | $E98D (Fungi) | Copy $06 x $07 tiles of the current stage screen, from offset ($04) into the screen, to the VRAM queue for PPU address ($02). Also in the boot menu. |
| `QueueScreenBlockX2` | $CDD6 (Fire Fight) | The same with the offsets halved first and the bank doubled. |
| `CopyScreenAttribute`, `CopyScreenAttributeRow` | $EA3D (Fungi), $E9A1 (Matching Diamonds) | Take the 2-bit palette of a tile from the stage screen's attribute bytes and put it in the attribute buffer for another position; the second does a row. |
| `SetSpriteChrBanks` | $FA86 (Fungi) | Sprite CHR banks from the CHR address in $00/$01, count and first slot in $B7 (the second half of `SetObjectChrBanks`). |
| `RunStateMachine` | $CA50 (Fire Fight) | Stir `RandomNext` while Left or Right is held, then dispatch on the high nibble of `StateMajor`. |
| `HandlePause` | $E9A4 (Fire Fight) | Start toggles $3F; while paused, read the pads and draw the objects without running them. |
| `SetObjectHitbox` | $F553 (Leap) | Eight bytes from the frame record (+$0A) to $0A60-$0A90 and $0BA0-$0BD0. |
| `HitCenterOfX`, `HitCenterOfY` | $D73D, $D794 (Leap) | Centre of the hitbox of object X (into $12-$15) or object Y (into $02-$07); each calls a Y and an X half (`HitCenterYOfX` ...). |
| `TestHitOverlap` | $D7EB (Leap), $C717 (Sub Hunter) | Carry set if the two centres are closer than the half-sizes on both axes. |
| `RecordHit`, `ClearHitFlags`, `CheckPlayerHits` | $D84E, $D9B0, $D8B1 (Leap) | Mark both objects in $09E0 (partner, bit 6) and subtract damage $09C0 from HP $09B0; clear bit 6 for all 16 objects; test object 0 against objects 1-11. |
| `AllEVTActFunBanked` | $F9F3 (Leap) | `AllEVTActFun` that maps each object's program bank ($A000) first. |
| `Multiply8x8`, `Divide32by16` | $E403 (shared engine), $E410 (Quick Shot) | $00 * $01 -> $02/$03; $00-$03 / $04/$05 -> quotient in $00-$03, remainder in $06/$07. |
| `SilenceSquare1` | $D80F (Quick Shot) | Square 1 volume $30, sweep $7F, period 0, with copies at $0556-$0559. |

Addresses are those in Sub Hunter. A second build of the kernel (Rainbows and others) has its own versions of `JumpTableA`, `MapRom8000`/`A000`, `ScreenOn`, `EndFrame` (the end-of-frame wait: stir `RandomNext`, clear `NMIFlag` bit 7, `WaitNMI`, set it again), `DrawStageNametables`, the palette-block loaders (`LoadPaletteBlocks`, `CopyPaletteBlock`) and the sprite-record drawers (`DrawSpriteRecord`, `DrawSpriteByIndex`); `tools/symbols.py` matches both.

Smash Ball and Sky Mission are built with every kernel zero-page variable from `PPUCTRL_Shadow` on
5 bytes higher (pads at `$39`/`$3B`, `RandomSeed` at `$45`, the CHR bank shadows at `$46-$4B`,
the stage layout at `$4F`). `tools/symbols.py` reads the shift from `WriteChrBanks`, and their
`main.s` sets `ZP_SHIFT = 5` for `include/jtkernel.inc`.

## Map scroller

About 30 games link a metatile map scroller (names from Quick Shot and Matching Diamonds; the
same code is found in the others). It is a library, so many games carry it without using it.

* `LoadMap` reads map `$5C`: its bank (`$81`), size in screens (`$6E` high, `$6F` wide), edge
  limits in metatiles (`$70/$71`, `$90/$91`), the screen pointer table (`$72`) and the metatile
  table (`$74`, 5 bytes each: four tile numbers and an attribute byte).
* A map position is a screen, a metatile inside it (16 x 16 per screen) and a nametable tile:
  `$60/$64/$68` for the row and `$61/$65/$69` for the column. The camera keeps its own copy in
  `$5E-$67`.
* `GetMapMetatile` finds the metatile at a position (`MapScreenIndex`, `MapMetatileOffset`);
  `BuildMapRow` and `BuildMapColumn` build a strip of tiles in `$0100`/`$0120`, put the palettes
  into `$0140` (`SetMetatileAttribute`, present twice as byte-identical copies) and queue it
  all for the PPU. `DrawMapScreen` draws a whole nametable one column per frame.
* While scrolling, `ApplyMapScroll` adds the speeds `$7F`/`$7E` to the scroll registers and sets
  request bits in `$87` (bit 0 right, 1 left, 2 down, 3 up). `MoveMapCamera` steps the camera
  for each request, and `DrawMapEdgeRight` / `Left` / `Bottom` / `Top` build the strip that has
  come into view. `CheckMapRightEdge` and `CheckMapBottomEdge` stop the camera at the map's edge.
* `UpdateScreenScrollFlags` copies the camera position into the map position. When the camera
  sits exactly on a screen boundary, it takes the scroll bits of that screen's info byte
  (`GetMapScreenInfo`) into `$80`: bits 2-3 at a row boundary, bits 0-1 at a column boundary.
* In Fungi, Get It Right, Wake the Baby, Patch'n Go, Road Ace and the menu, the map variables
  are laid out differently (the position is in `$64/$65`), and the strips are sent by the NMI:
  `BuildMapRow` and `BuildMapColumn` set bit 4 or 5 of `$8B`, and `UploadMapRow` /
  `UploadMapColumn` copy the buffer to the PPU address in `$8C/$8D`.

## The shared engine's build

The shared engine (`engine10`, file $020000-$03FFFF) carries an older, cartridge build of the
kernel: banks are switched through the MMC3 registers $8000/$8001 (`MapRom8000` $E1E1 writes R6
from $2E, `MapRomA000` $E1EE writes R7 from $2F), `StateMajor` is $2D and `StateMinor` $2C
(`SetStateMajor` $E1B5 and its five neighbours), and there are 8 objects at $0400-$05FF.

It has a few routines of its own: `JumpTableY` ($F9B0) is `JumpTableA` that keeps Y (saved in
`$D0`), used by several sub-games; `UploadPalette` ($E0B1) copies 32 bytes from
the stack page ($0160) to the palette; `WriteChrBanks` ($E1FB) writes the CHR banks `$3F-$44` to
MMC3 registers 0-5. Its object helpers keep speed in `$0488-$0498` (Y) and `$04A0-$04B0` (X) and
acceleration in `$05A0-$05B0` (Y) and `$05B8-$05C8` (X) (`StopObjectY`, `StopObjectX`,
`ClearObjectAccelY`, `ClearObjectAccelX`).

Both this build and the kernel's contain two never-called three-instruction routines next to
these: `JSR ClearObjectAccelY / JSR ClearObjectAccelY / RTS` and `JSR StopObjectY / JSR
StopObjectY / RTS`. Each calls the Y routine twice where a "clear both" routine would call the Y and
then the X one.

Major state 4 is `StartSubGame` ($C2CB): it maps `SubGameBank[$90 & $0F]` ($C2F3) at $A000 and
jumps through the ten-word table after its `JumpTableA` call. Eight of the ten entries dispatch on
the low nibble of $2D, so each sub-game's states are named after it (`BanditRacerState0` ...).
Air War and Aero Engine instead run their own loop.

| Sub-game | Game | Bank | Entry |
|---|---|---|---|
| 0 | Bandit Racer | 1 | $AC8C |
| 1 | Motor Rally | 3 | $A8C8 |
| 2 | River Racing | 4 | $A65D |
| 3 | Air War | 5 | $A001 |
| 4 | Aero Engine (hidden) | 6 | $A300 |
| 5 | Butterfly Catch | 8 | $A001 |
| 6 | Pipelines | 9 | $A566 |
| 7 | Bird Droppings | 1 | $B515 |
| 8 | Go Ball | 8 | $BA08 |
| 9 | Spin Ball | 11 | $A912 |

## Coverage

`tools/symbols.py` reports how many games each routine was found in. The routines reached only
through pointers (`NMIAPPFun`, `FlushVramQueue`, `ReturnToMenu`) are found only where the code
logger saw them run.
