; Get it Right -- bank $110, file $220000-$221FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 8096, untouched 96
.segment "BANK_110"

    .incbin "baserom.bin", $220000, $2000   ; 98% drawn as graphics
