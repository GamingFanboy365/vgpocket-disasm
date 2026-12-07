; Earth'sstarfighter -- bank $057, file $0AE000-$0AFFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 928, untouched 7264
.segment "BANK_057"

    .incbin "baserom.bin", $0AE000, $2000   ; 11% drawn as graphics
