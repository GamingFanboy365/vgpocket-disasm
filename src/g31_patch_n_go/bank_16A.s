; Patch'n Go -- bank $16A, file $2D4000-$2D5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6976, untouched 1216
.segment "BANK_16A"

    .incbin "baserom.bin", $2D4000, $2000   ; 85% drawn as graphics
