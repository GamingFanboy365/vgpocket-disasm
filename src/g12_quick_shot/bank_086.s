; Quick Shot -- bank $086, file $10C000-$10DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_086"

    .incbin "baserom.bin", $10C000, $2000   ; never accessed in recorded play
