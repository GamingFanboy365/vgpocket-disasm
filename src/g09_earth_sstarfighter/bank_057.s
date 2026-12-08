; Earth'sstarfighter -- bank $057, file $0AE000-$0AFFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4322, untouched 3870
.segment "BANK_057"

    .incbin "baserom.bin", $0AE000, $2000   ; 52% drawn as graphics
