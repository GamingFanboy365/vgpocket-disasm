; Wake the Baby -- bank $12B, file $256000-$257FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 4096, graphics 0, untouched 4096
.segment "BANK_12B"

    .incbin "baserom.bin", $256000, $2000   ; 50% read by CPU
