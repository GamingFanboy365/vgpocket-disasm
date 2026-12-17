; Paddle Ball -- bank $0D1, file $1A2000-$1A3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0D1"

; data region $1A2000-$1A2000 (unused): bank 0D1 $8000: bank ID byte ($01, bank 1 in the game's numbering); nothing reads it
    .byte $01
; data region $1A2001-$1A2DF8 (unused): bank 0D1 $8001-$8DF8: a complete map in the kernel's LoadMap format that nothing loads: header at $8001 (10 x 1 screens, right limit $00A0, CHR banks, screen table $8017, metatile table $8A2B, palette $8D5A, screen info $8DDA, words $8DE4 and $8FF8), 10 screen pointers to $802B-$892B, 10 screens of 16x16 metatile numbers (0-162), 163 metatiles of 5 bytes ($8A2B-$8D59, attribute bytes 0-3), 64 palette words, 10 screen-info bytes ($0F) and 10 words at $8DE4 to the 256-byte property screens $8DF8 and $8EF8 (first byte of $8DF8 included); the game's only map record ($C473) names bank 0, and the routine that would load it ($E4BB, JSR LoadMap) has no caller; Rainbows carries the same bytes at $3E2001 (docs/unused.md)
    .incbin "baserom.bin", $1A2001, $0FFB   ; never accessed in recorded play
; data region $1A2FFC-$1A3001 (unused): bank 0D1 $8FFC-$9001: end of the 10-byte block at $8FF8 that the last word of the unused map header at $8001 points to (ends $FF $FF); part of that unused map
    .incbin "baserom.bin", $1A2FFC, $1004   ; never accessed in recorded play
