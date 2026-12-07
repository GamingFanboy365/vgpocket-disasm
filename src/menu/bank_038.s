; Boot menu -- bank $038, file $070000-$071FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 64, untouched 8128
.segment "BANK_038"

    .incbin "baserom.bin", $070000, $2000   ; 0% drawn as graphics
