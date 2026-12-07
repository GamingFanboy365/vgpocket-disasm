; Fire Fight -- bank $06A, file $0D4000-$0D5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_06A"

    .incbin "baserom.bin", $0D4000, $2000   ; never accessed in recorded play
