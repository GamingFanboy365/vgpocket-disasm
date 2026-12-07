; Pool Pro -- bank $101, file $202000-$203FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7840, untouched 352
.segment "BANK_101"

    .incbin "baserom.bin", $202000, $2000   ; 95% drawn as graphics
