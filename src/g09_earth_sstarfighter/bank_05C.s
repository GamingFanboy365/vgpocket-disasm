; Earth'sstarfighter -- bank $05C, file $0B8000-$0B9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_05C"

    .incbin "baserom.bin", $0B8000, $2000   ; never accessed in recorded play
