; Fire Fight -- bank $067, file $0CE000-$0CFFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_067"

    .incbin "baserom.bin", $0CE000, $2000   ; never accessed in recorded play
