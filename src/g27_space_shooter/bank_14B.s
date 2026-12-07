; Space Shooter -- bank $14B, file $296000-$297FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3072, graphics 0, untouched 5120
.segment "BANK_14B"

    .incbin "baserom.bin", $296000, $2000   ; 37% read by CPU
