; Earth'sstarfighter -- bank $04B, file $096000-$097FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 6674, graphics 0, untouched 1518
.segment "BANK_04B"

    .incbin "baserom.bin", $096000, $2000   ; 81% read by CPU
