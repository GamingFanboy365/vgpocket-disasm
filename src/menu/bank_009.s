; Boot menu -- bank $009, file $012000-$013FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7072, untouched 1120
.segment "BANK_009"

    .incbin "baserom.bin", $012000, $2000   ; 86% drawn as graphics
