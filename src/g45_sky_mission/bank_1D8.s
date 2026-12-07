; Sky Mission -- bank $1D8, file $3B0000-$3B1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1D8"

    .incbin "baserom.bin", $3B0000, $2000   ; never accessed in recorded play
