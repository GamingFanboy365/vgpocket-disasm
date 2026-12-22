; Earth'sstarfighter -- bank $048, file $090000-$091FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 5788, untouched 2404
.segment "BANK_048"

    .incbin "baserom.bin", $090000, $2000   ; 70% drawn as graphics
