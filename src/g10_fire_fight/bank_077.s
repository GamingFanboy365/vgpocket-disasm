; Fire Fight -- bank $077, file $0EE000-$0EFFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_077"

; data region $0EE000-$0EE000 (unused): bank number byte $2E (twice the bank's place in the program block, $77 - $60); no code reads $8000 of this bank
    .incbin "baserom.bin", $0EE000, $2000   ; never accessed in recorded play
