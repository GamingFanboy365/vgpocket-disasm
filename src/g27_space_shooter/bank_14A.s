; Space Shooter -- bank $14A, file $294000-$295FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2594, untouched 5598
.segment "BANK_14A"

    .incbin "baserom.bin", $294000, $2000   ; 31% drawn as graphics
