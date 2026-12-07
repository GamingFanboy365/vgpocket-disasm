; Bulls-eye -- bank $1A8, file $350000-$351FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1A8"

    .incbin "baserom.bin", $350000, $2000   ; never accessed in recorded play
