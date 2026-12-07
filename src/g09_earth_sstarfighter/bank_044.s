; Earth'sstarfighter -- bank $044, file $088000-$089FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_044"

    .incbin "baserom.bin", $088000, $2000   ; never accessed in recorded play
