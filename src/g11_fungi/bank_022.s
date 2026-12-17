; Fungi -- bank $022, file $044000-$045FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_022"

    .byte $00,$00,$00,$00,$00,$00
; data region $044006-$04417E (unused): bank 022 $8006-$817E: 4bpp tile graphics in the 16-bit layout (tools/tiles.py --bpp4w): 12 tiles ($8000-$817F) in two colours forming letter-like shapes, followed by $00 to the end of the bank; the bytes occur nowhere else in the ROM, bank 022 was never accessed in recorded play (no tile fetched, no byte read), and no word, operand or pair in Fungi points into it
    .incbin "baserom.bin", $044006, $1FFA   ; never accessed in recorded play
