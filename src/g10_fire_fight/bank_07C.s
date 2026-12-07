; Fire Fight -- bank $07C, file $0F8000-$0F9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_07C"

    .incbin "baserom.bin", $0F8000, $2000   ; never accessed in recorded play
