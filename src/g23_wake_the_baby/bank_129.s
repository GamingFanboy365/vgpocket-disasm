; Wake the Baby -- bank $129, file $252000-$253FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_129"

    .incbin "baserom.bin", $252000, $2000   ; never accessed in recorded play
