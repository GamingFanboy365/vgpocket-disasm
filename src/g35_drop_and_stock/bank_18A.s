; Drop and Stock -- bank $18A, file $314000-$315FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6016, untouched 2176
.segment "BANK_18A"

    .incbin "baserom.bin", $314000, $2000   ; 73% drawn as graphics
