; Fire Fight -- bank $076, file $0EC000-$0EDFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_076"

    .incbin "baserom.bin", $0EC000, $2000   ; never accessed in recorded play
