; Matching Diamonds -- bank $0C6, file $18C000-$18DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0C6"

    .incbin "baserom.bin", $18C000, $2000   ; never accessed in recorded play
