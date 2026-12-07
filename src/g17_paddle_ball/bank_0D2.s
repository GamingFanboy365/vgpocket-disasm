; Paddle Ball -- bank $0D2, file $1A4000-$1A5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0D2"

    .incbin "baserom.bin", $1A4000, $2000   ; never accessed in recorded play
