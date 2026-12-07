; Smash Ball -- bank $122, file $244000-$245FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7040, untouched 1152
.segment "BANK_122"

    .incbin "baserom.bin", $244000, $2000   ; 85% drawn as graphics
