; Boot menu -- bank $009, file $012000-$013FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6906, untouched 1286
.segment "BANK_009"

    .incbin "baserom.bin", $012000, $2000   ; 84% drawn as graphics
