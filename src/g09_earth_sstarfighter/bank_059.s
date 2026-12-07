; Earth'sstarfighter -- bank $059, file $0B2000-$0B3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 160, untouched 8032
.segment "BANK_059"

    .incbin "baserom.bin", $0B2000, $2000   ; 1% drawn as graphics
