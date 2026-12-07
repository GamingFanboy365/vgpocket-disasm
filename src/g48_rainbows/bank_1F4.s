; Rainbows -- bank $1F4, file $3E8000-$3E9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1F4"

    .incbin "baserom.bin", $3E8000, $2000   ; never accessed in recorded play
