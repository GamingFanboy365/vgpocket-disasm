; Fire Fight -- bank $078, file $0F0000-$0F1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_078"

    .incbin "baserom.bin", $0F0000, $2000   ; never accessed in recorded play
