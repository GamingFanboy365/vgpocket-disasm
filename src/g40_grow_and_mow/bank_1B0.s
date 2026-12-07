; Grow and Mow -- bank $1B0, file $360000-$361FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1, graphics 8000, untouched 192
.segment "BANK_1B0"

    .incbin "baserom.bin", $360000, $2000   ; 97% drawn as graphics, 0% read by CPU
