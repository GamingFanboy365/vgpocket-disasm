; Pool Pro -- bank $10B, file $216000-$217FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1757, graphics 0, untouched 6435
.segment "BANK_10B"

    .byte $0B,$B1,$81,$DD,$81,$09,$82,$31,$82,$59,$82,$7D,$82,$A1,$82,$C1
    .byte $82,$E1,$82,$FD,$82,$19,$83,$31,$83,$49,$83,$61,$83,$79,$83,$91
    .byte $83,$A9,$83,$C1,$83,$D9,$83,$F1,$83,$09,$84,$21,$84,$39,$84,$51
    .byte $84,$69,$84,$81,$84,$99,$84,$B1,$84,$C9,$84,$E1,$84,$F9,$84,$11
    .byte $85,$29,$85,$41,$85,$59,$85,$71,$85,$89,$85,$A1,$85,$B9,$85,$D1
    .byte $85,$E9,$85,$01,$86,$19,$86,$31,$86,$49,$86,$61,$86,$79,$86,$91
    .byte $86,$A9,$86,$C1,$86,$D9,$86,$F1,$86,$09,$87,$21,$87,$39,$87,$51
    .byte $87,$69,$87,$81,$87,$99,$87,$B1,$87,$C9,$87,$E1,$87,$F9,$87,$11
    .byte $88,$29,$88,$41,$88,$59,$88,$71,$88,$89,$88,$A1,$88,$B9,$88,$D1
    .byte $88,$E9,$88,$01,$89,$19,$89,$31,$89,$49,$89,$61,$89,$79,$89,$91
    .byte $89,$A9,$89,$C1,$89,$D9,$89,$F1,$89,$09,$8A,$21,$8A,$39,$8A,$51
    .byte $8A,$69,$8A,$81,$8A,$99,$8A,$B1,$8A,$C9,$8A,$E1,$8A,$F9,$8A,$11
    .byte $8B,$29,$8B,$41,$8B,$59,$8B,$71,$8B,$89,$8B,$A1,$8B,$B9,$8B,$D1
    .byte $8B,$E9,$8B,$01,$8C,$19,$8C,$31,$8C,$49,$8C,$61,$8C,$79,$8C,$91
    .byte $8C,$A9,$8C,$C1,$8C,$D9,$8C,$F1,$8C,$09,$8D,$21,$8D,$39,$8D,$51
    .byte $8D,$69,$8D,$81,$8D,$99,$8D,$B1,$8D,$C9,$8D,$E1,$8D,$F9,$8D,$11
    .byte $8E,$29,$8E,$41,$8E,$59,$8E,$71,$8E,$89,$8E,$A1,$8E,$B9,$8E,$D1
    .byte $8E,$E9,$8E,$01,$8F,$19,$8F,$31,$8F,$49,$8F,$61,$8F,$79,$8F,$91
    .byte $8F,$A9,$8F,$C1,$8F,$D9,$8F,$F1,$8F,$09,$90,$21,$90,$39,$90,$51
    .byte $90,$69,$90,$81,$90,$99,$90,$B1,$90,$C9,$90,$E1,$90,$F9,$90,$11
    .byte $91,$29,$91,$41,$91,$59,$91,$71,$91,$89,$91,$A1,$91,$B9,$91,$D1
    .byte $91,$E9,$91,$01,$92,$19,$92,$31,$92,$49,$92,$61,$92,$79,$92,$91
    .byte $92,$A9,$92,$C1,$92,$D9,$92,$F1,$92,$09,$93,$21,$93,$39,$93,$51
    .byte $93,$69,$93,$81,$93,$99,$93,$B1,$93,$C9,$93,$E1,$93,$F9,$93,$11
    .byte $94,$29,$94,$41,$94,$59,$94,$71,$94,$89,$94,$A1,$94
; data region $21618D-$2161B0 (table): sprite frame pointer table at $8001 of this bank, 216 words up to the first frame record, read by DrawSpriteRecord $FBCF callers with the frame number
    .incbin "baserom.bin", $21618D, $0607   ; 28% read by CPU
; data region $216794-$216798 (sprite): frame 57 (pointer $8781): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$19,$00,$00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$72
; data region $2167AC-$2167B0 (sprite): frame 58 (pointer $8799): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$1A,$00,$00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$72
; data region $2167C4-$2167C8 (sprite): frame 59 (pointer $87B1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$1B,$00,$00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$72
; data region $2167DC-$2167E0 (sprite): frame 60 (pointer $87C9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$1C,$00,$00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$72
; data region $2167F4-$2167F8 (sprite): frame 61 (pointer $87E1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$1D,$00,$00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$72
; data region $21680C-$216810 (sprite): frame 62 (pointer $87F9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .incbin "baserom.bin", $21680C, $0CC0   ; 21% read by CPU
; data region $2174CC-$2174D0 (sprite): frame 198 (pointer $94B9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$6E,$00,$00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$72
; data region $2174E4-$2174E8 (sprite): frame 199 (pointer $94D1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$6F,$00,$00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$72
; data region $2174FC-$217500 (sprite): frame 200 (pointer $94E9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$70,$00,$00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$71,$00,$32,$20,$0E
    .byte $08,$28,$38,$18,$16,$27,$06,$02,$2B,$32,$32,$32,$32,$32,$20,$0E
    .byte $08,$28,$38,$18,$16,$04,$16,$23,$0E,$32,$32,$32,$32,$32,$20,$0E
    .byte $08,$28,$38,$18,$16,$24,$17,$12,$25,$32,$32,$32,$32,$32,$20,$0E
    .byte $08,$28,$38,$18,$16,$1C,$05,$36,$32,$32,$32,$32,$32,$80,$00,$01
    .byte $97,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$21
    .byte $04,$F8,$F8,$00,$00,$F8,$00,$01,$00,$00,$F8,$02,$00,$00,$00,$03
    .byte $00,$80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$21,$04,$F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06
    .byte $00,$00,$00,$07,$00,$80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$21,$04,$F8,$F8,$08,$00,$F8,$00,$08
    .byte $40,$00,$F8,$09,$00,$00,$00,$09,$40,$80,$00,$01,$97,$00,$00,$00
    .byte $00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$21,$04,$F8,$F8,$0A
    .byte $00,$F8,$00,$0B,$00,$00,$F8,$0C,$00,$00,$00,$0D,$00,$80,$00,$01
    .byte $97,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$21
; data region $2175FC-$217604 (sprite): frame 206 (pointer $95E9): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$0E,$00,$00,$FC,$0F,$00,$80,$00,$01,$97,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$21
; data region $217618-$217620 (sprite): frame 207 (pointer $9605): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$10,$00,$00,$FC,$11,$00,$80,$00,$01,$97,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$21
; data region $217634-$21763C (sprite): frame 208 (pointer $9621): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$12,$00,$00,$FC,$13,$00,$80,$00,$01,$97,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$21
; data region $217650-$217658 (sprite): frame 209 (pointer $963D): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$14,$00,$00,$FC,$15,$00,$80,$00,$01,$97,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$21
; data region $21766C-$217674 (sprite): frame 210 (pointer $9659): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$16,$00,$00,$FC,$17,$00,$80,$00,$01,$97,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$21
; data region $217688-$217690 (sprite): frame 211 (pointer $9675): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$12,$40,$00,$FC,$18,$00,$80,$00,$01,$97,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$21
; data region $2176A4-$2176AC (sprite): frame 212 (pointer $9691): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$19,$00,$00,$FC,$1A,$00,$80,$00,$01,$97,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$21
; data region $2176C0-$2176C8 (sprite): frame 213 (pointer $96AD): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$1B,$00,$00,$FC,$1C,$00,$80,$00,$01,$97,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$21
; data region $2176DC-$2176E4 (sprite): frame 214 (pointer $96C9): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$1D,$00,$00,$FC,$1E,$00,$80,$00,$01,$97,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$21
; data region $2176F8-$217700 (sprite): frame 215 (pointer $96E5): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .incbin "baserom.bin", $2176F8, $0908   ; 2% read by CPU
