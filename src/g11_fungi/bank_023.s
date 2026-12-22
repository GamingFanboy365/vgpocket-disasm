; Fungi -- bank $023, file $046000-$047FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 32, untouched 8160
.segment "BANK_023"

; data region $046000-$046000 (unused): bank 023: bank number byte ($03, the bank's index within banks 020-02F) of a bank that is otherwise $00; no instruction or recording reads it. Not a picture, although tools/unseen.py counts the tile it starts as never-displayed graphics
    .incbin "baserom.bin", $046000, $2000   ; 0% drawn as graphics
