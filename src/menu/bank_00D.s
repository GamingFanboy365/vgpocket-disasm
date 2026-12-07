; Boot menu -- bank $00D, file $01A000-$01BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_00D"

    .incbin "baserom.bin", $01A000, $2000   ; never accessed in recorded play
