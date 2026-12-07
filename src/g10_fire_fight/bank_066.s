; Fire Fight -- bank $066, file $0CC000-$0CDFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_066"

    .incbin "baserom.bin", $0CC000, $2000   ; never accessed in recorded play
