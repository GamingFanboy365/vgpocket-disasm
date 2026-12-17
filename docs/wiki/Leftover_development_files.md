<!-- Generated from wiki/Leftover_development_files.wiki by tools/wiki2md.py; do not edit. -->

# Leftover development files

The ROM of the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md) contains several pieces of files that have nothing to do with the games: source code, compiler listings, text from MS-DOS and a piece of PC machine code. They sit in space the games never use. When the ROM image was put together, unused space was filled with whatever was in the computer's memory or disk buffers instead of being cleared.

Most of the pieces are stored as two byte streams interleaved in blocks of 16 bytes, the way a 16-bit image looks when it is split for two 8-bit chips. They are readable once the two streams are put back together (`tools/leftovers.py` in the disassembly does this).

## The pieces

| ROM range | Inside | What it is |
|---|---|---|
| $010A00-$010AFF, $010C00-$010FFF | [Boot menu](Boot_menu.md) | The end of an assembler listing for the Sunplus u'nSP, a 16-bit microcontroller family: `// End Table`, `0 error(s), 0 warning(s).` |
| $014C00-$014FFF | Boot menu | u'nSP assembly source, e.g. `R1 = [_V_TX_H_Offset+0xB2]` |
| $1D4000-$1D5FFF | [Smart Monkey](Smart_Monkey.md) | 6502 data source with palettes (`CARTOON_PAL00`) and music tables (`MUSIC_DATA`, `INSE_TAB`, `INSE_DATA1` to `INSE_DATA49`, `CHANNEL_3_EFFECT_DATA`). Some labels are just addresses, like `MB8DA9`, the style a disassembler produces. |
| $272400-$2729FF | [Free Throws](Free_Throws.md) | Dialog texts of a DOS debugger, stored as screen characters with colour bytes: "Call Stack", "Breakpoint List", "Condition", "Pass Count", "File Name", "Line Number", "Breakpoint At Function", "Symbol Name"... |
| $272A00-$272DDC | [Free Throws](Free_Throws.md) | The MS-DOS table of extended error messages: "Sharing violation", "Lock violation", "Invalid disk change", "FCB unavailable", "Code page mismatch" ... "Required system component not installed" |
| $2731A7-$273FFF | [Free Throws](Free_Throws.md) | Pieces of an x86 DOS program, two byte streams interleaved byte by byte: calls to the DOS interrupt (INT 21h), a check for the "MZ" signature of DOS programs, and the texts "\[Options\]" and "LoadTop=0" |
| $301F00-$301FFF | [Egg Catcher](Egg_Catcher.md) | Kernel RAM definitions such as `EVTConvert: EQU EVT_BEG+EVTMaxNum*$17` |
| $304000-$3057FF | Egg Catcher | About 200 lines of the [JungleTac kernel](JungleTac_kernel.md) source |
| $322800-$323FFF | [Target Shoot](Target_Shoot.md) | A listing from a Sunplus C compiler, with debugging records such as `.stabs "WORD:t30=9",128,0,0,0` |
| $132000-$133FFF | [Leap](Leap.md) | Not text but x86 machine code: once the two streams are put back together, the 8 KB holds 77 function starts (`55 8B EC`, push bp / mov bp,sp). Nothing in Leap maps this bank. |

## The kernel source

The most useful piece is the start of the kernel's source code, with JungleTac's comments. It begins:

```
;=======================================================================================+
;                                       All General Physical Init                       +
;=======================================================================================+
ProMain:                CLD                             ; Set Hex Mode
                        SEI                             ; Disable Irq
                        LDX     #0FFH
                        TXS                             ; Set Stack Top Point(0X01FF)
```

It continues through the start-up routines and the main loop, and gives the names this project uses for them: `ProMain`, `WaitHBL`, `InitC3Chip`, `ClearPalette`, `ClearPPUBuffer`, `ClearCPUBuffer`, `InitAudio`, `SetVect`, `EnableNMIInit`, `DarkSceneInit`, `PM_L0`, `AllEVTCVTFun`, `AllEVTPosiFun`, `PlayerRunFun`, `AllEVTRunFun`, `AllEVTActFun` and `AllEVTDispFun`.

An `IF JT5CPU == 1` block selects between the VT chip's interrupt register and the registers of an MMC3-style cartridge board, so the same source could build games for either. The [shared engine](Shared_engine.md) was built with the cartridge setting.

## What the u'nSP pieces suggest

The Sunplus u'nSP is not used anywhere in the VG Pocket. Its listings in the ROM suggest that the machine that assembled this ROM was also used for u'nSP projects.

*Categories: VG Pocket 50-in-1, Unused content*
