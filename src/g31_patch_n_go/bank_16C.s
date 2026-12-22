; Patch'n Go -- bank $16C, file $2D8000-$2D9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4416, untouched 3776
.segment "BANK_16C"

    .incbin "baserom.bin", $2D8000, $2000   ; 53% drawn as graphics
