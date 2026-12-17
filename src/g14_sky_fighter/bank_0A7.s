; Sky Fighter -- bank $0A7, file $14E000-$14FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0A7"

; data region $14E000-$14E000 (unused): bank number byte $07 (the bank's place in the module's program block, $0A7 - $A0, like $0C at $0AC:$8000); this is a map/graphics data bank and no code reads $8000 of it (no operand or immediate pair gives $8000 in banks 0AC-0AF; the word hits are in graphics data)
    .incbin "baserom.bin", $14E000, $2000   ; never accessed in recorded play
