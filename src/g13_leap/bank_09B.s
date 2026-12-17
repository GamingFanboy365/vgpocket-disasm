; Leap -- bank $09B, file $136000-$137FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_09B"

; data region $136000-$136000 (unused): bank 09B $8000: bank number byte $16 (twice the bank's place in the module, the value the game stores in Addr8000Bank for MapRom8000, which halves it); never read in the recordings and no absolute operand for it in the module's code
    .incbin "baserom.bin", $136000, $2000   ; never accessed in recorded play
