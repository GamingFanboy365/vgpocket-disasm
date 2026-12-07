; Drop and Stock -- bank $189, file $312000-$313FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7520, untouched 672
.segment "BANK_189"

    .incbin "baserom.bin", $312000, $2000   ; 91% drawn as graphics
