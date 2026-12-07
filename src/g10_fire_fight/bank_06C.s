; Fire Fight -- bank $06C, file $0D8000-$0D9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_06C"

    .incbin "baserom.bin", $0D8000, $2000   ; never accessed in recorded play
