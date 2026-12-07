; Boot menu -- bank $008, file $010000-$011FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 5104, untouched 3088
.segment "BANK_008"

    .incbin "baserom.bin", $010000, $2000   ; 62% drawn as graphics
