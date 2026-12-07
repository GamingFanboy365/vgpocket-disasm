; Wake the Baby -- bank $12A, file $254000-$255FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_12A"

    .incbin "baserom.bin", $254000, $2000   ; never accessed in recorded play
