; Paint -- bank $1C5, file $38A000-$38BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2048, graphics 0, untouched 6144
.segment "BANK_1C5"

    .incbin "baserom.bin", $38A000, $2000   ; 25% read by CPU
