; Road Works -- bank $17B, file $2F6000-$2F7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2048, graphics 32, untouched 6112
.segment "BANK_17B"

    .incbin "baserom.bin", $2F6000, $2000   ; 0% drawn as graphics, 25% read by CPU
