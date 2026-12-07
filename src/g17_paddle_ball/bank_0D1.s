; Paddle Ball -- bank $0D1, file $1A2000-$1A3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0D1"

    .incbin "baserom.bin", $1A2000, $2000   ; never accessed in recorded play
