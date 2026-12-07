; Boot menu -- bank $036, file $06C000-$06DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_036"

    .incbin "baserom.bin", $06C000, $2000   ; never accessed in recorded play
