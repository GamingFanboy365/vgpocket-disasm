; Patch'n Go -- bank $16B, file $2D6000-$2D7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1024, graphics 32, untouched 7136
.segment "BANK_16B"

    .incbin "baserom.bin", $2D6000, $2000   ; 0% drawn as graphics, 12% read by CPU
