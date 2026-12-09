; Egg Catcher -- bank $183, file $306000-$307FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4096, untouched 4096
.segment "BANK_183"

    .incbin "baserom.bin", $306000, $2000   ; 50% drawn as graphics
