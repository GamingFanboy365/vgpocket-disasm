; Dragon's Tail -- bank $19B, file $336000-$337FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 768, untouched 7424
.segment "BANK_19B"

    .incbin "baserom.bin", $336000, $2000   ; 9% drawn as graphics
