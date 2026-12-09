; Boot menu -- bank $031, file $062000-$063FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2656, untouched 5536
.segment "BANK_031"

    .incbin "baserom.bin", $062000, $2000   ; 32% drawn as graphics
