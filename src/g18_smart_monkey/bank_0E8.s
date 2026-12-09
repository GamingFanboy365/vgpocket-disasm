; Smart Monkey -- bank $0E8, file $1D0000-$1D1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 5504, untouched 2688
.segment "BANK_0E8"

    .incbin "baserom.bin", $1D0000, $2000   ; 67% drawn as graphics
