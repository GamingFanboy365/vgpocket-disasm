; Boot menu -- bank $002, file $004000-$005FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6320, untouched 1872
.segment "BANK_002"

    .incbin "baserom.bin", $004000, $2000   ; 77% drawn as graphics
