; Earth'sstarfighter -- bank $056, file $0AC000-$0ADFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2464, untouched 5728
.segment "BANK_056"

    .incbin "baserom.bin", $0AC000, $2000   ; 30% drawn as graphics
