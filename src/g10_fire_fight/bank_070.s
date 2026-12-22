; Fire Fight -- bank $070, file $0E0000-$0E1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 5312, untouched 2880
.segment "BANK_070"

    .incbin "baserom.bin", $0E0000, $0400   ; 93% drawn as graphics
; data region $0E0400-$0E07FF (unused): not tiles: leftover assembler source text in the unused part of a 2 KB sprite bank, stored in the 16-byte interleave (tools/leftovers.py deint(data, 16)): lines of DFB with the 32 bytes of one tile and the tile number as a comment (;BC to ;C2), CR LF line ends. No sprite frame uses these tile positions, and no recording reads or fetches them. See docs/unused.md, Leftover files
    .incbin "baserom.bin", $0E0400, $1200   ; 65% drawn as graphics
; data region $0E1600-$0E17FF (unused): not tiles: a second piece of the same leftover source text (16-byte interleave; DFB lines with the comments ;DE to ;E0, beginning with the end of the line for ;DD), in tile positions no sprite frame uses; never read or fetched
    .incbin "baserom.bin", $0E1600, $0A00   ; 52% drawn as graphics
