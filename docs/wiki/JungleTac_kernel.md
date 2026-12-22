<!-- Generated from wiki/JungleTac_kernel.wiki by tools/wiki2md.py; do not edit. -->

# JungleTac kernel

The **JungleTac kernel** is the small run-time library that most games on the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md) are built on. Each of these games carries its own copy in its two fixed ROM banks (CPU $C000-$FFFF), at slightly different addresses in each game. The routine names below are JungleTac's own: part of the kernel's source code was left in unused space in the ROM (see [Leftover development files](Leftover_development_files.md)).

The source supports two kinds of hardware through an `IF JT5CPU == 1` switch: the VT chip used here, and a cartridge board with MMC3-style registers.

## Start-up

`ProMain`, the reset handler, disables interrupts and the screen, waits for the video chip, sets up the [VT09](VT09.md) video registers (`InitC3Chip`), clears the palette, video memory and RAM, and copies the three bytes the [boot menu](Boot_menu.md) left on the stack (sub-game number, graphics base and video bank). It then initialises sound, installs the NMI and IRQ handlers through pointers in zero page, enables NMI and enters the main loop.

## Main loop

Once per frame the main loop `PM_L0`:

1. marks the frame as in progress (bit 7 of `NMIFlag`);
1. hides all sprites (`ClrACTFun`);
1. reads the controllers (`BiosKeyFun`), twice, keeping the result only if both reads agree;
1. runs the object system: `AllEVTCVTFun`, `AllEVTPosiFun`, then the game's own code through `PlayerRunFun`, then `AllEVTRunFun` and `AllEVTActFun`;
1. marks the frame as finished and waits until the NMI has counted it.

## Objects

Game objects ("EVT"s) live in a table of 16 slots at RAM $0800. Each property is an array of 16 bytes, so the table holds positions, speeds, angles, parent links, animation state and so on side by side. The leftover source names some of them: `EVTConvert`, `EVTParent`, `EVTSpeed`, `EVTAngle`, `EVTHealth`.

The object system has hit points and damage values, but no game uses them: every object is created with $FF hit points, which means that hits take nothing away. Games in which something needs several hits count them themselves.

## Interrupts

The NMI handler calls the game's NMI routine through a pointer, then maps in the game's sound bank and calls its sound driver. The default NMI routine (`NMIAPPFun`) uploads sprites, palette and queued background changes, and advances a 24-bit frame counter, but only if the main loop finished its frame. If the main loop ran late, the whole update waits for the next frame, so the game slows down instead of showing a half-drawn picture.

The sound driver that the NMI handler calls is described in [Sound driver](Sound_driver.md).

## Which games use it

The disassembly finds the kernel's start-up code in 40 of the 42 game programs. The two exceptions are the [shared engine](Shared_engine.md) and [Earth'sstarfighter](Earthsstarfighter.md), which start up with different code. (The [boot menu](Boot_menu.md)'s own reset code begins the same way as `ProMain`.) Among the 40, some games carry an older or trimmed copy in which only part of the routines match the reference copy in [Sub Hunter](Sub_Hunter.md).

*Categories: VG Pocket 50-in-1, Technical*
