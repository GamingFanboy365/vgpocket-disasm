; Pool Pro -- bank $100, file $200000-$201FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 8032, untouched 160
.segment "BANK_100"

    .incbin "baserom.bin", $200000, $2000   ; 98% drawn as graphics
