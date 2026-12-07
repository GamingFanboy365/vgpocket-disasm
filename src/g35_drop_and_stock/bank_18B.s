; Drop and Stock -- bank $18B, file $316000-$317FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3072, untouched 5120
.segment "BANK_18B"

    .incbin "baserom.bin", $316000, $2000   ; 37% drawn as graphics
