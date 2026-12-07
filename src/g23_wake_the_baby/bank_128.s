; Wake the Baby -- bank $128, file $250000-$251FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_128"

    .incbin "baserom.bin", $250000, $2000   ; never accessed in recorded play
