; Wake the Baby -- bank $12A, file $254000-$255FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3552, untouched 4640
.segment "BANK_12A"

    .incbin "baserom.bin", $254000, $2000   ; 43% drawn as graphics
