; Pool Pro -- bank $102, file $204000-$205FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1696, untouched 6496
.segment "BANK_102"

    .incbin "baserom.bin", $204000, $2000   ; 20% drawn as graphics
