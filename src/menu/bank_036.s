; Boot menu -- bank $036, file $06C000-$06DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_036"

; data region $06C000-$06C000 (unused): bank 036 $8000: bank number byte ($06, the bank's index within banks 030-03F); no instruction or recording reads it
    .incbin "baserom.bin", $06C000, $2000   ; never accessed in recorded play
