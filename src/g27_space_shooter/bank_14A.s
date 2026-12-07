; Space Shooter -- bank $14A, file $294000-$295FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_14A"

    .incbin "baserom.bin", $294000, $2000   ; never accessed in recorded play
