; Pool Pro -- bank $106, file $20C000-$20DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7232, untouched 960
.segment "BANK_106"

    .incbin "baserom.bin", $20C000, $2000   ; 88% drawn as graphics
