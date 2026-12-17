; Boot menu -- bank $039, file $072000-$073FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_039"

; data region $072000-$072000 (unused): bank 039 $8000: bank number byte ($09, the bank's index within banks 030-03F); no instruction or recording reads it
    .incbin "baserom.bin", $072000, $2000   ; never accessed in recorded play
