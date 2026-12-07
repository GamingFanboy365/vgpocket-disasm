; Paddle Ball -- bank $0D0, file $1A0000-$1A1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 692, graphics 0, untouched 7500
.segment "BANK_0D0"

    .incbin "baserom.bin", $1A0000, $2000   ; 8% read by CPU
