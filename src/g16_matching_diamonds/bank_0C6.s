; Matching Diamonds -- bank $0C6, file $18C000-$18DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6240, untouched 1952
.segment "BANK_0C6"

    .incbin "baserom.bin", $18C000, $2000   ; 76% drawn as graphics
