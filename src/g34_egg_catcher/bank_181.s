; Egg Catcher -- bank $181, file $302000-$303FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_181"

    .incbin "baserom.bin", $302000, $2000   ; never accessed in recorded play
