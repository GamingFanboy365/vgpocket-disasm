; Boot menu -- bank $003, file $006000-$007FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 272, untouched 7920
.segment "BANK_003"

    .incbin "baserom.bin", $006000, $2000   ; 3% drawn as graphics
