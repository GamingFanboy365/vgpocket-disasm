; Get it Right -- bank $115, file $22A000-$22BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4860, untouched 3332
.segment "BANK_115"

    .incbin "baserom.bin", $22A000, $2000   ; 59% drawn as graphics
