; Get it Right -- bank $117, file $22E000-$22FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1029, graphics 136, untouched 7027
.segment "BANK_117"

    .incbin "baserom.bin", $22E000, $2000   ; 1% drawn as graphics, 12% read by CPU
