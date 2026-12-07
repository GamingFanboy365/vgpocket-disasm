; Rainbows -- bank $1F2, file $3E4000-$3E5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1F2"

    .incbin "baserom.bin", $3E4000, $2000   ; never accessed in recorded play
