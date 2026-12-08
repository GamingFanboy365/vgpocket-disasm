; Earth'sstarfighter -- bank $052, file $0A4000-$0A5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1257, untouched 6935
.segment "BANK_052"

    .incbin "baserom.bin", $0A4000, $2000   ; 15% drawn as graphics
