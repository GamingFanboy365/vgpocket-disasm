; Quick Shot -- bank $084, file $108000-$109FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7648, untouched 544
.segment "BANK_084"

    .incbin "baserom.bin", $108000, $2000   ; 93% drawn as graphics
