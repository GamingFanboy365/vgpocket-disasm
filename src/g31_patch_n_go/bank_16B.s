; Patch'n Go -- bank $16B, file $2D6000-$2D7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1024, graphics 0, untouched 7168
.segment "BANK_16B"

    .incbin "baserom.bin", $2D6000, $2000   ; 12% read by CPU
