; Paddle Ball -- bank $0DB, file $1B6000-$1B7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0DB"

    .incbin "baserom.bin", $1B6000, $2000   ; never accessed in recorded play
