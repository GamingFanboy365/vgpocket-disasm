; Fire Fight -- bank $075, file $0EA000-$0EBFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_075"

    .incbin "baserom.bin", $0EA000, $2000   ; never accessed in recorded play
