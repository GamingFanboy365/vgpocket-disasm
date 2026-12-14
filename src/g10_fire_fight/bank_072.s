; Fire Fight -- bank $072, file $0E4000-$0E5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4480, untouched 3712
.segment "BANK_072"

    .incbin "baserom.bin", $0E4000, $2000   ; 54% drawn as graphics
