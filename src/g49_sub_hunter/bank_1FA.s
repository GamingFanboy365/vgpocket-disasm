; Sub Hunter -- bank $1FA, file $3F4000-$3F5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1824, untouched 6368
.segment "BANK_1FA"

    .incbin "baserom.bin", $3F4000, $2000   ; 22% drawn as graphics
