; Sea Destroyer -- bank $1D1, file $3A2000-$3A3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 8128, untouched 64
.segment "BANK_1D1"

    .incbin "baserom.bin", $3A2000, $2000   ; 99% drawn as graphics
