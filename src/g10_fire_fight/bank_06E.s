; Fire Fight -- bank $06E, file $0DC000-$0DDFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_06E"

    .incbin "baserom.bin", $0DC000, $2000   ; never accessed in recorded play
