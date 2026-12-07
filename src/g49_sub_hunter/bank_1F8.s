; Sub Hunter -- bank $1F8, file $3F0000-$3F1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1F8"

    .incbin "baserom.bin", $3F0000, $2000   ; never accessed in recorded play
