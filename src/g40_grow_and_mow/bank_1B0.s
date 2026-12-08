; Grow and Mow -- bank $1B0, file $360000-$361FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1, graphics 8000, untouched 192
.segment "BANK_1B0"

    .incbin "baserom.bin", $360000, $0FA0   ; 100% drawn as graphics
; data region $360FA0-$360FFF (chr): tiles never displayed in graphics bank 1B0: the PPU fetched other tiles of this bank, and the only CPU access to it is the read of $9000 by the main loop's LDA $9000 at $F92B while the bank was mapped at $8000
    .incbin "baserom.bin", $360FA0, $0800   ; 95% drawn as graphics, 0% read by CPU
; data region $3617A0-$3617FF (chr): tiles never displayed in graphics bank 1B0: the PPU fetched other tiles of this bank, and the only CPU access to it is the read of $9000 by the main loop's LDA $9000 at $F92B while the bank was mapped at $8000
    .incbin "baserom.bin", $3617A0, $0860   ; 95% drawn as graphics
