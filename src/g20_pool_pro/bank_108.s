; Pool Pro -- bank $108, file $210000-$211FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3680, untouched 4512
.segment "BANK_108"

    .incbin "baserom.bin", $210000, $2000   ; 44% drawn as graphics
