; Pool Pro -- bank $102, file $204000-$205FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_102"

    .incbin "baserom.bin", $204000, $2000   ; never accessed in recorded play
