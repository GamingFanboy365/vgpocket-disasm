<!-- Generated from wiki/Leftover_development_files.wiki by tools/wiki2md.py; do not edit. -->

# Leftover development files

The ROM of the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md) contains several pieces of files that have nothing to do with the games: source code, compiler listings, text from MS-DOS, pieces of PC machine code, and even pieces of a movie file and of an MP3. They sit in space the games never use. When the ROM image was put together, unused space was filled with whatever was in the computer's memory or disk buffers instead of being cleared.

Most of the pieces are stored as two byte streams interleaved in blocks of 16 bytes. This is the layout the console uses for 16-colour tiles on its 16-bit video bus (in each 32-byte tile the even bytes hold two bit planes and the odd bytes the other two), which suggests that the tools that built the ROM handled this stray memory as if it were graphics. They are readable once the two streams are put back together (`tools/leftovers.py` in the disassembly does this).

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
| $0E3400-$0E37FF, $0E3C00-$0E3FFF, $0E4400-$0E47FF, $0E4C00-$0E4FFF | [Fire Fight](Fire_Fight.md) | Four pieces of one RealMedia (.rm) movie file with RV40 video, in the unused second half of four sprite banks. Once the two streams are put back together, each piece holds a RealMedia packet header for the video stream, with timestamps of 541.041 to 541.208 seconds: about nine minutes into the film. The pieces lie at their natural distances from each other, so the game's tiles were written over one continuous stretch of the file. Before this was found, the pieces looked like random bytes. |
| $0E0400-$0E07FF, $0E1600-$0E17FF, $0E2C00-$0E2FFF | [Fire Fight](Fire_Fight.md) | Assembler source for tile data, in the unused part of three sprite banks: lines such as `DFB $FF,$FF,$7F,$3F,` ... `;BD`, each with the 32 bytes of one tile and its tile number as a comment (`;BC` to `;C2`, `;DE` to `;E0` and `;116` to `;11C`). The tiles the text gives are not in the ROM. |
| $300400-$3007FF, $300E00-$300FFF | [Egg Catcher](Egg_Catcher.md) | In unused parts of the sprite bank: the end of a linker's list of banks (`Bank005: Begin=0A000 End=0BC9A.`, for banks 4 to 7 of some program), the command line `D:\JT5SDK\PROJECTS\CATCHT~1\HEX2BIN.EXE` with the arguments `MOTO.HEX`, `MOTO.BIN`, `01` and `2000`, and a table of records named `CON_0156` to `CON_016B` and `CON_019C` to `CON_01AB` |
| $384200-$3847FF | [Paint](Paint.md) | Not text but x86 machine code, in the unused rest of a sprite page: once the two streams are put back together, the 1.5 KB holds 13 function starts (`55 8B EC`) and 13 function ends (`5D CB`, pop bp / retf) |
| $305A00-$305FFF | [Egg Catcher](Egg_Catcher.md) | A piece of an MP3 file (128 kbit/s, 44.1 kHz, joint stereo): three frame headers stand 418 bytes apart, exactly the frame length the header gives, and an MP3 decoder accepts the piece. It is about a tenth of a second of sound. |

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

## The build folder

The Egg Catcher piece is the only place in the ROM that names a folder of the developers' computer: `D:\JT5SDK\PROJECTS\CATCHT~1\`, with a tool that turns a hex file into a binary one (`HEX2BIN.EXE MOTO.HEX MOTO.BIN`). `JT5SDK` matches the `JT5CPU` setting of the kernel source below. `CATCHT~1` is the short DOS form of a longer folder name that begins with "CATCHT". The bank list beside it gives the first and last address of each 8 KB bank of a program; its end addresses are not those of Egg Catcher's own banks, so which program's build it comes from is not known. The text was decoded from the ROM with `tools/leftovers.py`'s `deint`; the tool's own search does not find it, because too few of the bytes around it are text.

## What the u'nSP pieces suggest

The Sunplus u'nSP is not used anywhere in the VG Pocket. Its listings in the ROM suggest that the machine that assembled this ROM was also used for u'nSP projects.

## The movie and the MP3

The RealMedia and MP3 pieces are not development files at all: they show that someone had a film and music on the computer whose memory ended up in the ROM. Neither piece is long enough to tell which film or song it was. [Sea Destroyer](Sea_Destroyer.md) has 7 KB of similar random-looking bytes that are probably a third such piece, but no format has been found for them.

*Categories: VG Pocket 50-in-1, Unused content*
