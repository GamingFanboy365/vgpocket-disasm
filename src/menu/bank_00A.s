; Boot menu -- bank $00A, file $014000-$015FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4952, untouched 3240
.segment "BANK_00A"

    .incbin "baserom.bin", $014000, $2000   ; 60% drawn as graphics
