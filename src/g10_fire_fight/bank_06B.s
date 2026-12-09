; Fire Fight -- bank $06B, file $0D6000-$0D7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4480, untouched 3712
.segment "BANK_06B"

    .incbin "baserom.bin", $0D6000, $2000   ; 54% drawn as graphics
