; Jewels -- bank $1BA, file $374000-$375FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1BA"

    .incbin "baserom.bin", $374000, $2000   ; never accessed in recorded play
