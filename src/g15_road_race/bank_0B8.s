; Road Race -- bank $0B8, file $170000-$171FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0B8"

    .incbin "baserom.bin", $170000, $2000   ; never accessed in recorded play
