; Bulls-eye -- bank $1AC, file $358000-$359FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4640, untouched 3552
.segment "BANK_1AC"

    .incbin "baserom.bin", $358000, $2000   ; 56% drawn as graphics
