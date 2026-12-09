; Fire Fight -- bank $068, file $0D0000-$0D1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3712, untouched 4480
.segment "BANK_068"

    .incbin "baserom.bin", $0D0000, $2000   ; 45% drawn as graphics
