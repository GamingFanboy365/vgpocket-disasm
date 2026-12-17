; Leap -- bank $09D, file $13A000-$13BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_09D"

    .incbin "baserom.bin", $13A000, $0801   ; never accessed in recorded play
; data region $13A801-$13ACFA (unused): bank 09D $A801-$ACFA: the digits 0-9 as italic 16x16 glyphs (2x2 tiles each, 32-byte tiles in the VT09 16-colour CHR format of the Leap background tiles in bank 09C, $500 bytes from $A800); the pattern occurs nowhere else in the ROM, and no recording fetches or reads bank 09D
    .incbin "baserom.bin", $13A801, $17FF   ; never accessed in recorded play
