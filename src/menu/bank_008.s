; Boot menu -- bank $008, file $010000-$011FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 5988, untouched 2204
.segment "BANK_008"

    .incbin "baserom.bin", $010000, $2000   ; 73% drawn as graphics
