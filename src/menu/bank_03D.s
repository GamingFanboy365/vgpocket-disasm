; Boot menu -- bank $03D, file $07A000-$07BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_03D"

; data region $07A000-$07A000 (unused): bank 03D $8000: bank number byte ($0D, the bank's index within banks 030-03F); no instruction or recording reads it
    .incbin "baserom.bin", $07A000, $2000   ; never accessed in recorded play
