; Rainbows -- bank $1F1, file $3E2000-$3E3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1F1"

; data region $3E2000-$3E2000 (unused): bank 1F1 $8000: bank number byte ($01, bank 1 in the game's numbering); nothing reads it (LoadMap reads the map header from $8001)
    .byte $01
; data region $3E2001-$3E2DF8 (unused): bank 1F1 $8001-$8DF8: a complete map in the kernel's LoadMap format, the same bytes as Paddle Ball's unused map at $1A2001: header at $8001 (10 x 1 screens, CHR banks, screen table $8017, metatile table $8A2B, palette $8D5A, screen info $8DDA, words $8DE4 and $8FF8), 10 screen pointers to $802B-$892B, 10 screens of 16x16 metatile numbers (0-162), 163 metatiles of 5 bytes (attribute bytes 0-3), 64 palette words, 10 screen-info bytes ($0F) and 10 words at $8DE4 to the 256-byte property screens $8DF8 and $8EF8 (first byte of $8DF8 included); the game's only map record ($C091, map bank 1, header $8001) names it, but LoadMap ($EB3C) is called only from $E4D8 in the routine at $E4BB, which nothing calls (no JSR/JMP or pointer to $E4BB); bank 1F1 has no CPU read in the recordings
    .incbin "baserom.bin", $3E2001, $0FFB   ; never accessed in recorded play
; data region $3E2FFC-$3E3001 (unused): bank 1F1 $8FFC-$9001: end of the block at $8FF8 that the last word of the unused map header at $8001 points to, ending $FF $FF at $9000 (the map record at $C091 also holds the words $9000 and $9001); part of that unused map, which nothing loads
    .incbin "baserom.bin", $3E2FFC, $1004   ; never accessed in recorded play
