; Fire Fight -- bank $075, file $0EA000-$0EBFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_075"

; data region $0EA000-$0EA000 (unused): bank number byte $2A (twice the bank's place in the program block, $75 - $60); no code reads $8000 of this bank
    .incbin "baserom.bin", $0EA000, $2000   ; never accessed in recorded play
