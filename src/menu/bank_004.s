; Boot menu -- bank $004, file $008000-$009FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3982, untouched 4210
.segment "BANK_004"

    .incbin "baserom.bin", $008000, $2000   ; 48% drawn as graphics
