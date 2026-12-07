; Boot menu -- bank $00C, file $018000-$019FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_00C"

    .incbin "baserom.bin", $018000, $2000   ; never accessed in recorded play
