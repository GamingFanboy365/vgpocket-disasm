; Earth'sstarfighter -- bank $058, file $0B0000-$0B1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 192, untouched 8000
.segment "BANK_058"

    .incbin "baserom.bin", $0B0000, $2000   ; 2% drawn as graphics
