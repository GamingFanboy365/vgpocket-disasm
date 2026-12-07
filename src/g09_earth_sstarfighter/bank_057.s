; Earth'sstarfighter -- bank $057, file $0AE000-$0AFFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 32, untouched 8160
.segment "BANK_057"

    .incbin "baserom.bin", $0AE000, $2000   ; 0% drawn as graphics
