; Pool Pro -- bank $103, file $206000-$207FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4064, untouched 4128
.segment "BANK_103"

    .incbin "baserom.bin", $206000, $2000   ; 49% drawn as graphics
