; Boot menu -- bank $03A, file $074000-$075FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_03A"

; data region $074000-$074000 (unused): bank 03A $8000: bank number byte ($0A, the bank's index within banks 030-03F); no instruction or recording reads it
    .incbin "baserom.bin", $074000, $2000   ; never accessed in recorded play
