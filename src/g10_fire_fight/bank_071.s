; Fire Fight -- bank $071, file $0E2000-$0E3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_071"

    .incbin "baserom.bin", $0E2000, $2000   ; never accessed in recorded play
