; Get it Right -- bank $117, file $22E000-$22FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1024, graphics 0, untouched 7168
.segment "BANK_117"

    .incbin "baserom.bin", $22E000, $2000   ; 12% read by CPU
