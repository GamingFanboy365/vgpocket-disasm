; Boot menu -- bank $00F, file $01E000-$01FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_00F"

    .incbin "baserom.bin", $01E000, $2000   ; never accessed in recorded play
