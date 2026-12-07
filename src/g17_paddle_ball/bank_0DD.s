; Paddle Ball -- bank $0DD, file $1BA000-$1BBFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 8192, graphics 0, untouched 0
.segment "BANK_0DD"

    .incbin "baserom.bin", $1BA000, $2000   ; 100% read by CPU
