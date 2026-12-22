; Fire Fight -- bank $065, file $0CA000-$0CBFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7936, untouched 256
.segment "BANK_065"

    .incbin "baserom.bin", $0CA000, $2000   ; 96% drawn as graphics
