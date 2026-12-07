; Road Works -- bank $17B, file $2F6000-$2F7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2048, graphics 0, untouched 6144
.segment "BANK_17B"

    .incbin "baserom.bin", $2F6000, $2000   ; 25% read by CPU
