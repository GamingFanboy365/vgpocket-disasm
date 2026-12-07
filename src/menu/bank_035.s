; Boot menu -- bank $035, file $06A000-$06BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_035"

    .incbin "baserom.bin", $06A000, $2000   ; never accessed in recorded play
