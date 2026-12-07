; Grow and Mow -- bank $1B4, file $368000-$369FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2880, untouched 5312
.segment "BANK_1B4"

    .incbin "baserom.bin", $368000, $2000   ; 35% drawn as graphics
