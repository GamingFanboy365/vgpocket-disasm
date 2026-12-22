; Fungi -- bank $02A, file $054000-$055FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 32, untouched 8160
.segment "BANK_02A"

; data region $054000-$054000 (unused): bank 02A: bank number byte ($0A) of a bank that is otherwise $00; no instruction or recording reads it. Not a picture
    .incbin "baserom.bin", $054000, $2000   ; 0% drawn as graphics
