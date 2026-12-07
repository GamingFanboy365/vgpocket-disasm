; Grow and Mow -- bank $1B2, file $364000-$365FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4704, untouched 3488
.segment "BANK_1B2"

    .incbin "baserom.bin", $364000, $2000   ; 57% drawn as graphics
