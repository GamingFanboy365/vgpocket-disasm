; Leap -- bank $092, file $124000-$125FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_092"

; data region $124000-$124000 (unused): bank 092 $8000: bank number byte $04 (twice the bank's place in the module, the value the game stores in Addr8000Bank for MapRom8000, which halves it); never read in the recordings and no absolute operand for it in the module's code
    .incbin "baserom.bin", $124000, $2000   ; never accessed in recorded play
