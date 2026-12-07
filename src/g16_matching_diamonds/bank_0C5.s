; Matching Diamonds -- bank $0C5, file $18A000-$18BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0C5"

    .incbin "baserom.bin", $18A000, $2000   ; never accessed in recorded play
