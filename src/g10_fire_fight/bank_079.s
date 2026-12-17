; Fire Fight -- bank $079, file $0F2000-$0F3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_079"

; data region $0F2000-$0F2000 (unused): bank number byte $32 (twice the bank's place in the program block, $79 - $60); no code reads $8000 of this bank
    .incbin "baserom.bin", $0F2000, $2000   ; never accessed in recorded play
