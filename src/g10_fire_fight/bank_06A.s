; Fire Fight -- bank $06A, file $0D4000-$0D5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4800, untouched 3392
.segment "BANK_06A"

    .incbin "baserom.bin", $0D4000, $2000   ; 58% drawn as graphics
