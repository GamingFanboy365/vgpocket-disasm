; Fire Fight -- bank $074, file $0E8000-$0E9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_074"

; data region $0E8000-$0E8000 (unused): bank number byte $28 (twice the bank's place in the program block, $74 - $60, like $3C at $07E:$C000); no code reads $8000 of this bank (no operand or word for it in banks 060-07F)
    .incbin "baserom.bin", $0E8000, $2000   ; never accessed in recorded play
