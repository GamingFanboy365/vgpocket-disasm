; Paddle Ball -- bank $0D8, file $1B0000-$1B1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0D8"

    .incbin "baserom.bin", $1B0000, $2000   ; never accessed in recorded play
