; Earth'sstarfighter -- bank $053, file $0A6000-$0A7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_053"

    .incbin "baserom.bin", $0A6000, $2000   ; never accessed in recorded play
