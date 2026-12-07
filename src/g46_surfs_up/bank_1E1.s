; Surfs Up -- bank $1E1, file $3C2000-$3C3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2049, graphics 0, untouched 6143
.segment "BANK_1E1"

    .incbin "baserom.bin", $3C2000, $2000   ; 25% read by CPU
