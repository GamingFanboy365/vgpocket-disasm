; Road Race -- bank $0B4, file $168000-$169FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0B4"

    .incbin "baserom.bin", $168000, $2000   ; never accessed in recorded play
