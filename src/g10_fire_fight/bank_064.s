; Fire Fight -- bank $064, file $0C8000-$0C9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7936, untouched 256
.segment "BANK_064"

    .incbin "baserom.bin", $0C8000, $2000   ; 96% drawn as graphics
