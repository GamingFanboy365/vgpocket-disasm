; Jewels -- bank $1BA, file $374000-$375FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4544, untouched 3648
.segment "BANK_1BA"

    .incbin "baserom.bin", $374000, $2000   ; 55% drawn as graphics
