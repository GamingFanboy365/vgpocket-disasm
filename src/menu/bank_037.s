; Boot menu -- bank $037, file $06E000-$06FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_037"

    .incbin "baserom.bin", $06E000, $2000   ; never accessed in recorded play
