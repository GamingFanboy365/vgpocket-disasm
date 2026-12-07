; Egg Catcher -- bank $183, file $306000-$307FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3072, untouched 5120
.segment "BANK_183"

    .incbin "baserom.bin", $306000, $2000   ; 37% drawn as graphics
