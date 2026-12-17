; Fire Fight -- bank $078, file $0F0000-$0F1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_078"

; data region $0F0000-$0F0000 (unused): bank number byte $30 (twice the bank's place in the program block, $78 - $60); no code reads $8000 of this bank
    .incbin "baserom.bin", $0F0000, $2000   ; never accessed in recorded play
