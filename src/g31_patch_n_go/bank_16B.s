; Patch'n Go -- bank $16B, file $2D6000-$2D7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3072, graphics 32, untouched 5088
.segment "BANK_16B"

    .incbin "baserom.bin", $2D6000, $2000   ; 0% drawn as graphics, 37% read by CPU
