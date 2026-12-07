; Fire Fight -- bank $07A, file $0F4000-$0F5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_07A"

    .incbin "baserom.bin", $0F4000, $2000   ; never accessed in recorded play
