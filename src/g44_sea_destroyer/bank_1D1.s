; Sea Destroyer -- bank $1D1, file $3A2000-$3A3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1D1"

    .incbin "baserom.bin", $3A2000, $2000   ; never accessed in recorded play
