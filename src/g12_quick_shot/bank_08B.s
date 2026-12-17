; Quick Shot -- bank $08B, file $116000-$117FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_08B"

; data region $116000-$116000 (unused): bank 08B $8000: bank number byte $16 (twice the bank's place in the module, the value the game stores in Addr8000Bank for MapRom8000); never read in the recordings and no absolute operand for it in the module's code
    .incbin "baserom.bin", $116000, $2000   ; never accessed in recorded play
