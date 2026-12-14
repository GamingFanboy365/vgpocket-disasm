; Bulls-eye -- bank $1AC, file $358000-$359FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4672, untouched 3520
.segment "BANK_1AC"

    .incbin "baserom.bin", $358000, $2000   ; 57% drawn as graphics
