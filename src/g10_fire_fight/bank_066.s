; Fire Fight -- bank $066, file $0CC000-$0CDFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2528, untouched 5664
.segment "BANK_066"

    .incbin "baserom.bin", $0CC000, $2000   ; 30% drawn as graphics
