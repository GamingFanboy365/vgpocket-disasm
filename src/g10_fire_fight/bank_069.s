; Fire Fight -- bank $069, file $0D2000-$0D3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_069"

    .incbin "baserom.bin", $0D2000, $2000   ; never accessed in recorded play
