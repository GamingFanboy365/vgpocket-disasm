; Fire Fight -- bank $07B, file $0F6000-$0F7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2048, graphics 0, untouched 6144
.segment "BANK_07B"

    .incbin "baserom.bin", $0F6000, $2000   ; 25% read by CPU
