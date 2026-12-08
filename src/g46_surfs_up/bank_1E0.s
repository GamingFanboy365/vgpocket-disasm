; Surfs Up -- bank $1E0, file $3C0000-$3C1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1, graphics 3748, untouched 4443
.segment "BANK_1E0"

; data region $3C0000-$3C001F (chr): tiles never displayed in graphics bank 1E0: the PPU fetched other tiles of this bank, and the only CPU access to it is the read of $9000 by the main loop's LDA $9000 at $F931 while the bank was mapped at $8000
    .incbin "baserom.bin", $3C0000, $0B20   ; 98% drawn as graphics
; data region $3C0B20-$3C0B7F (chr): tiles never displayed in graphics bank 1E0: the PPU fetched other tiles of this bank, and the only CPU access to it is the read of $9000 by the main loop's LDA $9000 at $F931 while the bank was mapped at $8000
    .byte $FB,$00,$DD,$00,$FD,$00,$FB,$00,$EF,$00,$DF,$00,$FD,$00,$FF,$00
    .byte $7C,$7C,$EE,$EE,$0E,$0E,$3C,$3C,$70,$70,$E0,$E0,$FE,$FE,$00,$00
    .byte $FB,$00,$DD,$00,$FD,$00,$FB,$00,$FD,$00,$DD,$00,$FB,$00,$FF,$00
    .byte $7C,$7C,$EE,$EE,$0E,$0E,$3C,$3C,$0E,$0E,$EE,$EE,$7C,$7C,$00,$00
    .byte $FB,$00,$FB,$00,$DB,$00,$DB,$00,$DB,$00,$FD,$00,$FB,$00,$FF,$00
    .byte $3C,$3C,$7C,$7C,$FC,$FC,$FC,$FC,$FC,$FC,$FE,$FE,$1C,$1C,$00,$00
    .byte $FD,$00,$DF,$00,$FB,$00,$FD,$00,$FD,$00,$DD,$00,$FB,$00,$FF,$00
    .byte $FE,$FE,$E0,$E0,$FC,$FC,$0E,$0E,$0E,$0E,$EE,$EE,$7C,$7C,$00,$00
; data region $3C0BA0-$3C0C1F (chr): tiles never displayed in graphics bank 1E0: the PPU fetched other tiles of this bank, and the only CPU access to it is the read of $9000 by the main loop's LDA $9000 at $F931 while the bank was mapped at $8000
    .incbin "baserom.bin", $3C0BA0, $1460   ; 17% drawn as graphics, 0% read by CPU
