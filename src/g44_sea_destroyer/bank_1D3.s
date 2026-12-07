; Sea Destroyer -- bank $1D3, file $3A6000-$3A7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2592, untouched 5600
.segment "BANK_1D3"

    .incbin "baserom.bin", $3A6000, $2000   ; 31% drawn as graphics
