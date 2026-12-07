; Earth'sstarfighter -- bank $04B, file $096000-$097FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_04B"

    .incbin "baserom.bin", $096000, $2000   ; never accessed in recorded play
