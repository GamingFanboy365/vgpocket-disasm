; Quick Shot -- bank $08D, file $11A000-$11BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3072, graphics 0, untouched 5120
.segment "BANK_08D"

    .incbin "baserom.bin", $11A000, $2000   ; 37% read by CPU
