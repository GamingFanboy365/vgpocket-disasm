; Bulls-eye -- bank $1AC, file $358000-$359FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3584, untouched 4608
.segment "BANK_1AC"

    .incbin "baserom.bin", $358000, $2000   ; 43% drawn as graphics
