; Boot menu -- bank $033, file $066000-$067FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6856, untouched 1336
.segment "BANK_033"

    .incbin "baserom.bin", $066000, $2000   ; 83% drawn as graphics
