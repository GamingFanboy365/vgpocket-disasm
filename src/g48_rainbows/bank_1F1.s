; Rainbows -- bank $1F1, file $3E2000-$3E3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1F1"

    .incbin "baserom.bin", $3E2000, $2000   ; never accessed in recorded play
