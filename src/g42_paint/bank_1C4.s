; Paint -- bank $1C4, file $388000-$389FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 5792, untouched 2400
.segment "BANK_1C4"

    .incbin "baserom.bin", $388000, $2000   ; 70% drawn as graphics
