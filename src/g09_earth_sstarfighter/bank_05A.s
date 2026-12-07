; Earth'sstarfighter -- bank $05A, file $0B4000-$0B5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_05A"

    .incbin "baserom.bin", $0B4000, $2000   ; never accessed in recorded play
