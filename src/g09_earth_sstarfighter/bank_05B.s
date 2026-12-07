; Earth'sstarfighter -- bank $05B, file $0B6000-$0B7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_05B"

    .incbin "baserom.bin", $0B6000, $2000   ; never accessed in recorded play
