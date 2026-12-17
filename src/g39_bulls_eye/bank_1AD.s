; Bulls-eye -- bank $1AD, file $35A000-$35BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1AD"

; data region $35A000-$35A000 (unused): bank 1AD $8000: bank number byte $0A (twice the bank's place in the module, as $02 at 1A9:$A000, $06 at 1AB:$8000 and $0E at 1AF:$E000), the only non-zero byte of bank 1AD (the rest is $00); never read in the recordings and no absolute operand for $8000 in banks 1A9-1AF
    .incbin "baserom.bin", $35A000, $2000   ; never accessed in recorded play
