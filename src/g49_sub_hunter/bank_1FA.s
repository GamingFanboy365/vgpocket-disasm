; Sub Hunter -- bank $1FA, file $3F4000-$3F5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1FA"

    .incbin "baserom.bin", $3F4000, $2000   ; never accessed in recorded play
