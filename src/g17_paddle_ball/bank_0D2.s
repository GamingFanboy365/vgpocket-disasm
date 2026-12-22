; Paddle Ball -- bank $0D2, file $1A4000-$1A5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4352, untouched 3840
.segment "BANK_0D2"

    .incbin "baserom.bin", $1A4000, $2000   ; 53% drawn as graphics
