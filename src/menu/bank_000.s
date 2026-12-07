; Boot menu -- bank $000, file $000000-$001FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1984, untouched 6208
.segment "BANK_000"

    .incbin "baserom.bin", $000000, $2000   ; 24% drawn as graphics
