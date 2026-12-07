; Surfs Up -- bank $1E2, file $3C4000-$3C5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7104, untouched 1088
.segment "BANK_1E2"

    .incbin "baserom.bin", $3C4000, $2000   ; 86% drawn as graphics
