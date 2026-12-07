; Boot menu -- bank $005, file $00A000-$00BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4320, untouched 3872
.segment "BANK_005"

    .incbin "baserom.bin", $00A000, $2000   ; 52% drawn as graphics
