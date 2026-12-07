; Quick Shot -- bank $086, file $10C000-$10DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 320, untouched 7872
.segment "BANK_086"

    .incbin "baserom.bin", $10C000, $2000   ; 3% drawn as graphics
