; Drop and Stock -- bank $188, file $310000-$311FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1056, untouched 7136
.segment "BANK_188"

    .incbin "baserom.bin", $310000, $2000   ; 12% drawn as graphics
