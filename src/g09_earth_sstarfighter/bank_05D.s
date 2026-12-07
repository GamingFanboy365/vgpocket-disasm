; Earth'sstarfighter -- bank $05D, file $0BA000-$0BBFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_05D"

    .incbin "baserom.bin", $0BA000, $2000   ; never accessed in recorded play
