; Egg Catcher -- bank $180, file $300000-$301FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 5672, untouched 2520
.segment "BANK_180"

    .incbin "baserom.bin", $300000, $0400   ; 84% drawn as graphics
; data region $300400-$3007BF (unused): not tiles: leftover build files in the unused part of the sprite bank, stored in the 16-byte interleave (tools/leftovers.py deint(data, 16)): binary records, the end of a linker's bank list (Bank004 to Bank007 with Begin= and End= addresses), the command line of HEX2BIN.EXE under D:\JT5SDK\PROJECTS\ with its arguments, and records named CON_0156 and up. No sprite frame uses these tile positions, and no recording reads them. The text goes on to $3007FF (CON_016A, CON_016B), but those last 64 bytes of the 2 KB bank are fetched by the PPU as the tiles of empty sprite slots. See docs/unused.md, Leftover files
    .incbin "baserom.bin", $300400, $0A00   ; 52% drawn as graphics
; data region $300E00-$300FFF (unused): not tiles: a second piece of the same leftover (16-byte interleave): 16 of the 32-byte records with the names CON_019C to CON_01AB, in tile positions no sprite frame uses; never read or fetched
    .incbin "baserom.bin", $300E00, $1200   ; 75% drawn as graphics
