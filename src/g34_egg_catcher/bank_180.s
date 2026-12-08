; Egg Catcher -- bank $180, file $300000-$301FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 5220, untouched 2972
.segment "BANK_180"

    .incbin "baserom.bin", $300000, $2000   ; 63% drawn as graphics
