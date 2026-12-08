; Get it Right -- bank $11C, file $238000-$239FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4928, untouched 3264
.segment "BANK_11C"

    .incbin "baserom.bin", $238000, $2000   ; 60% drawn as graphics
