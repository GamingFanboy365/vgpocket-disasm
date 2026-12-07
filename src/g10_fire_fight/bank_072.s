; Fire Fight -- bank $072, file $0E4000-$0E5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_072"

    .incbin "baserom.bin", $0E4000, $2000   ; never accessed in recorded play
