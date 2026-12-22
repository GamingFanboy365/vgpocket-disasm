; Dragon's Tail -- bank $19A, file $334000-$335FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4192, untouched 4000
.segment "BANK_19A"

    .incbin "baserom.bin", $334000, $2000   ; 51% drawn as graphics
