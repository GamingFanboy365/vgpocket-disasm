; Space Shooter -- bank $148, file $290000-$291FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 8192, untouched 0
.segment "BANK_148"

    .incbin "baserom.bin", $290000, $2000   ; 100% drawn as graphics
