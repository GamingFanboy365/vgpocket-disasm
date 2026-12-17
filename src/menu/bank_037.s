; Boot menu -- bank $037, file $06E000-$06FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_037"

; data region $06E000-$06E000 (unused): bank 037 $8000: bank number byte ($07, the bank's index within banks 030-03F); no instruction or recording reads it
    .incbin "baserom.bin", $06E000, $2000   ; never accessed in recorded play
