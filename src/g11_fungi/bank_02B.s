; Fungi -- bank $02B, file $056000-$057FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 32, untouched 8160
.segment "BANK_02B"

; data region $056000-$056000 (unused): bank 02B: bank number byte ($0B) of a bank that is otherwise $00; no instruction or recording reads it. Not a picture
    .incbin "baserom.bin", $056000, $2000   ; 0% drawn as graphics
