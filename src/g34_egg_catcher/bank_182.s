; Egg Catcher -- bank $182, file $304000-$305FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_182"

    .incbin "baserom.bin", $304000, $2000   ; never accessed in recorded play
