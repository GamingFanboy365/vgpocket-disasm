; Quick Shot -- bank $085, file $10A000-$10BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4608, untouched 3584
.segment "BANK_085"

    .incbin "baserom.bin", $10A000, $2000   ; 56% drawn as graphics
