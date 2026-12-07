; Earth'sstarfighter -- bank $044, file $088000-$089FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4480, untouched 3712
.segment "BANK_044"

    .incbin "baserom.bin", $088000, $2000   ; 54% drawn as graphics
