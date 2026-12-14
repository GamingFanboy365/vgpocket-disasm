; Sub Hunter -- bank $1F9, file $3F2000-$3F3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7092, untouched 1100
.segment "BANK_1F9"

    .incbin "baserom.bin", $3F2000, $2000   ; 86% drawn as graphics
