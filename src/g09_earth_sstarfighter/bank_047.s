; Earth'sstarfighter -- bank $047, file $08E000-$08FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 136, untouched 8056
.segment "BANK_047"

; data region $08E000-$08E000 (unused): bank 047: a lone $EA at the start of a bank that is otherwise $00; no pointer, operand or recording refers to it. Not a picture, although tools/unseen.py counts the tile it starts as never-displayed graphics
    .incbin "baserom.bin", $08E000, $2000   ; 1% drawn as graphics
