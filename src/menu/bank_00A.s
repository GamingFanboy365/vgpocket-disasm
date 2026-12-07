; Boot menu -- bank $00A, file $014000-$015FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3228, untouched 4964
.segment "BANK_00A"

    .incbin "baserom.bin", $014000, $2000   ; 39% drawn as graphics
