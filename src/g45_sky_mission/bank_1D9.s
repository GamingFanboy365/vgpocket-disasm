; Sky Mission -- bank $1D9, file $3B2000-$3B3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1D9"

    .incbin "baserom.bin", $3B2000, $2000   ; never accessed in recorded play
