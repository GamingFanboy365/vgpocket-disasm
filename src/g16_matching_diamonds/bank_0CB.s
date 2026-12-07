; Matching Diamonds -- bank $0CB, file $196000-$197FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0CB"

    .incbin "baserom.bin", $196000, $2000   ; never accessed in recorded play
