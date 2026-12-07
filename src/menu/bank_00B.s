; Boot menu -- bank $00B, file $016000-$017FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_00B"

    .incbin "baserom.bin", $016000, $2000   ; never accessed in recorded play
