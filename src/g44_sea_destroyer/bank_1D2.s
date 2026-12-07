; Sea Destroyer -- bank $1D2, file $3A4000-$3A5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1024, graphics 0, untouched 7168
.segment "BANK_1D2"

    .incbin "baserom.bin", $3A4000, $2000   ; 12% read by CPU
