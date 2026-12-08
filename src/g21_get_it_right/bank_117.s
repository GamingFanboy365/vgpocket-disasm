; Get it Right -- bank $117, file $22E000-$22FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1029, graphics 176, untouched 6987
.segment "BANK_117"

    .incbin "baserom.bin", $22E000, $2000   ; 2% drawn as graphics, 12% read by CPU
