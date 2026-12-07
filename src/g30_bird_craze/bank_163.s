; Bird Craze -- bank $163, file $2C6000-$2C7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2048, graphics 0, untouched 6144
.segment "BANK_163"

    .incbin "baserom.bin", $2C6000, $2000   ; 25% read by CPU
