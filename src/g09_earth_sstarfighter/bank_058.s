; Earth'sstarfighter -- bank $058, file $0B0000-$0B1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 32, untouched 8160
.segment "BANK_058"

    .incbin "baserom.bin", $0B0000, $2000   ; 0% drawn as graphics
