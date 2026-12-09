; Grow and Mow -- bank $1B1, file $362000-$363FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6308, untouched 1884
.segment "BANK_1B1"

    .incbin "baserom.bin", $362000, $2000   ; 77% drawn as graphics
