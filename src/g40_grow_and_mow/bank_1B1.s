; Grow and Mow -- bank $1B1, file $362000-$363FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4964, untouched 3228
.segment "BANK_1B1"

    .incbin "baserom.bin", $362000, $2000   ; 60% drawn as graphics
