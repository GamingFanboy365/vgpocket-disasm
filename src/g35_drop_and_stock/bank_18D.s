; Drop and Stock -- bank $18D, file $31A000-$31BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3381, graphics 0, untouched 4811
.segment "BANK_18D"

    .incbin "baserom.bin", $31A000, $2000   ; 41% read by CPU
