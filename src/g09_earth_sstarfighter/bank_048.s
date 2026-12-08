; Earth'sstarfighter -- bank $048, file $090000-$091FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 5504, untouched 2688
.segment "BANK_048"

    .incbin "baserom.bin", $090000, $2000   ; 67% drawn as graphics
