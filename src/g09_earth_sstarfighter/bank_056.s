; Earth'sstarfighter -- bank $056, file $0AC000-$0ADFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 8160, untouched 32
.segment "BANK_056"

    .incbin "baserom.bin", $0AC000, $2000   ; 99% drawn as graphics
