; Rainbows -- bank $1F3, file $3E6000-$3E7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2048, graphics 0, untouched 6144
.segment "BANK_1F3"

    .incbin "baserom.bin", $3E6000, $2000   ; 25% read by CPU
