; Earth'sstarfighter -- bank $058, file $0B0000-$0B1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_058"

    .incbin "baserom.bin", $0B0000, $2000   ; never accessed in recorded play
