; Earth'sstarfighter -- bank $049, file $092000-$093FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_049"

    .incbin "baserom.bin", $092000, $2000   ; never accessed in recorded play
