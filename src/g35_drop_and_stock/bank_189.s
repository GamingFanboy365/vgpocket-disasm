; Drop and Stock -- bank $189, file $312000-$313FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7936, untouched 256
.segment "BANK_189"

    .incbin "baserom.bin", $312000, $2000   ; 96% drawn as graphics
