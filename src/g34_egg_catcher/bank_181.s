; Egg Catcher -- bank $181, file $302000-$303FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 8012, untouched 180
.segment "BANK_181"

    .incbin "baserom.bin", $302000, $2000   ; 97% drawn as graphics
