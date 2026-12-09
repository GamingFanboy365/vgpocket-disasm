; Matching Diamonds -- bank $0C8, file $190000-$191FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3360, untouched 4832
.segment "BANK_0C8"

    .incbin "baserom.bin", $190000, $2000   ; 41% drawn as graphics
