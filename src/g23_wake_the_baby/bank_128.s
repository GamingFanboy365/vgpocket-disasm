; Wake the Baby -- bank $128, file $250000-$251FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6560, untouched 1632
.segment "BANK_128"

    .incbin "baserom.bin", $250000, $2000   ; 80% drawn as graphics
