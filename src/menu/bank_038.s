; Boot menu -- bank $038, file $070000-$071FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 64, untouched 8128
.segment "BANK_038"

; data region $070000-$070000 (unused): bank 038 $8000: bank number byte ($08, the bank's index within banks 030-03F) of a bank that is otherwise $00; no instruction or recording reads it. Not a picture, although tools/unseen.py counts the tile it starts as never-displayed graphics
    .incbin "baserom.bin", $070000, $2000   ; 0% drawn as graphics
