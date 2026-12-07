; Pool Pro -- bank $105, file $20A000-$20BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 5952, untouched 2240
.segment "BANK_105"

    .incbin "baserom.bin", $20A000, $2000   ; 72% drawn as graphics
