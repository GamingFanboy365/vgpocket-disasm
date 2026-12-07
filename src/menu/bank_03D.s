; Boot menu -- bank $03D, file $07A000-$07BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_03D"

    .incbin "baserom.bin", $07A000, $2000   ; never accessed in recorded play
