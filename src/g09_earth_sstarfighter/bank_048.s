; Earth'sstarfighter -- bank $048, file $090000-$091FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_048"

    .incbin "baserom.bin", $090000, $2000   ; never accessed in recorded play
