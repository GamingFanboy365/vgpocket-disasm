; Fire Fight -- bank $071, file $0E2000-$0E3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3712, untouched 4480
.segment "BANK_071"

    .incbin "baserom.bin", $0E2000, $2000   ; 45% drawn as graphics
