; Space Shooter -- bank $14B, file $296000-$297FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3072, graphics 4, untouched 5116
.segment "BANK_14B"

    .incbin "baserom.bin", $296000, $2000   ; 0% drawn as graphics, 37% read by CPU
