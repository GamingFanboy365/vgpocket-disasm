; Space Shooter -- bank $14A, file $294000-$295FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2626, untouched 5566
.segment "BANK_14A"

    .incbin "baserom.bin", $294000, $2000   ; 32% drawn as graphics
