; Boot menu -- bank $032, file $064000-$065FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7424, untouched 768
.segment "BANK_032"

    .incbin "baserom.bin", $064000, $2000   ; 90% drawn as graphics
