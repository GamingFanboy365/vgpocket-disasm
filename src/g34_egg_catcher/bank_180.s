; Egg Catcher -- bank $180, file $300000-$301FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_180"

    .incbin "baserom.bin", $300000, $2000   ; never accessed in recorded play
