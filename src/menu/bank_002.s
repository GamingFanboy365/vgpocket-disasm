; Boot menu -- bank $002, file $004000-$005FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6288, untouched 1904
.segment "BANK_002"

    .incbin "baserom.bin", $004000, $2000   ; 76% drawn as graphics
