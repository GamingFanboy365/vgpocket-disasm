; Fire Fight -- bank $073, file $0E6000-$0E7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_073"

    .incbin "baserom.bin", $0E6000, $2000   ; never accessed in recorded play
