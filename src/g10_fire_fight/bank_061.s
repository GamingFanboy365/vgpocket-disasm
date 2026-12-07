; Fire Fight -- bank $061, file $0C2000-$0C3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1344, graphics 0, untouched 6848
.segment "BANK_061"

    .incbin "baserom.bin", $0C2000, $2000   ; 16% read by CPU
