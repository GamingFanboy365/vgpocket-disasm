; Fire Fight -- bank $068, file $0D0000-$0D1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_068"

    .incbin "baserom.bin", $0D0000, $2000   ; never accessed in recorded play
