; Boot menu -- bank $004, file $008000-$009FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3606, untouched 4586
.segment "BANK_004"

    .incbin "baserom.bin", $008000, $2000   ; 44% drawn as graphics
