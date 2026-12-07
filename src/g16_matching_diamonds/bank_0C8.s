; Matching Diamonds -- bank $0C8, file $190000-$191FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0C8"

    .incbin "baserom.bin", $190000, $2000   ; never accessed in recorded play
