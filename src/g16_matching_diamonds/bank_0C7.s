; Matching Diamonds -- bank $0C7, file $18E000-$18FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0C7"

    .incbin "baserom.bin", $18E000, $2000   ; never accessed in recorded play
