; Boot menu -- bank $033, file $066000-$067FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_033"

    .incbin "baserom.bin", $066000, $2000   ; never accessed in recorded play
