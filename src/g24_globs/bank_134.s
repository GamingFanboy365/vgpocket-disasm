; Globs -- bank $134, file $268000-$269FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 185, graphics 0, untouched 8007
.segment "BANK_134"

    .byte $04,$61,$80
; data region $268003-$268060 (table): sprite frame pointer table at $8001 of this bank, 48 words up to the first frame record, read by DrawSpriteRecord $F975 callers with the frame number
    .byte $79,$80,$91,$80,$A9,$80,$C1,$80,$D9,$80,$F1,$80,$09,$81,$21,$81
    .byte $39,$81,$51,$81,$69,$81,$81,$81,$99,$81,$B1,$81,$C9,$81,$E1,$81
    .byte $F9,$81,$11,$82,$29,$82,$41,$82,$59,$82,$71,$82,$89,$82,$A1,$82
    .byte $B9,$82,$D1,$82,$E9,$82,$01,$83,$19,$83,$31,$83,$49,$83,$61,$83
    .byte $79,$83,$91,$83,$C5,$83,$ED,$83,$11,$84,$4D,$84,$69,$84,$85,$84
    .byte $A1,$84,$BD,$84,$D9,$84,$F5,$84,$11,$85,$2D,$85,$49,$85,$00,$00
    .byte $65,$85,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
    .byte $3A,$01,$FC,$FC,$00,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $26808C-$268090 (sprite): frame 1 (pointer $8079): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$01,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $2680A4-$2680A8 (sprite): frame 2 (pointer $8091): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$00,$C0,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $2680BC-$2680C0 (sprite): frame 3 (pointer $80A9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$01,$C0,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A,$01,$FC,$FC,$02,$00,$00,$00,$65
    .byte $85,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $2680EC-$2680F0 (sprite): frame 5 (pointer $80D9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$03,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $268104-$268108 (sprite): frame 6 (pointer $80F1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$02,$C0,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $26811C-$268120 (sprite): frame 7 (pointer $8109): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$03,$C0,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A,$01,$FC,$FC,$04,$00,$00,$00,$65
    .byte $85,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $26814C-$268150 (sprite): frame 9 (pointer $8139): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$05,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $268164-$268168 (sprite): frame 10 (pointer $8151): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$04,$C0,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $26817C-$268180 (sprite): frame 11 (pointer $8169): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$05,$C0,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $268194-$268198 (sprite): frame 12 (pointer $8181): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$06,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $2681AC-$2681B0 (sprite): frame 13 (pointer $8199): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$07,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $2681C4-$2681C8 (sprite): frame 14 (pointer $81B1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$06,$C0,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $2681DC-$2681E0 (sprite): frame 15 (pointer $81C9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$07,$C0,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $2681F4-$2681F8 (sprite): frame 16 (pointer $81E1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$08,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $26820C-$268210 (sprite): frame 17 (pointer $81F9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$09,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $268224-$268228 (sprite): frame 18 (pointer $8211): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$08,$C0,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $26823C-$268240 (sprite): frame 19 (pointer $8229): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$09,$C0,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $268254-$268258 (sprite): frame 20 (pointer $8241): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0A,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $26826C-$268270 (sprite): frame 21 (pointer $8259): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0B,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $268284-$268288 (sprite): frame 22 (pointer $8271): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0A,$C0,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $26829C-$2682A0 (sprite): frame 23 (pointer $8289): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0B,$C0,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $2682B4-$2682B8 (sprite): frame 24 (pointer $82A1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0C,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $2682CC-$2682D0 (sprite): frame 25 (pointer $82B9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0D,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $2682E4-$2682E8 (sprite): frame 26 (pointer $82D1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0E,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $2682FC-$268300 (sprite): frame 27 (pointer $82E9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0F,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $268314-$268318 (sprite): frame 28 (pointer $8301): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$10,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $26832C-$268330 (sprite): frame 29 (pointer $8319): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$11,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $268344-$268348 (sprite): frame 30 (pointer $8331): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$12,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $26835C-$268360 (sprite): frame 31 (pointer $8349): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$13,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $268374-$268378 (sprite): frame 32 (pointer $8361): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$14,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$3A
; data region $26838C-$268390 (sprite): frame 33 (pointer $8379): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$15,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $24,$04,$24,$04,$24,$04,$24,$3A,$08,$FC,$DC,$16,$00,$FC,$E4,$17
    .byte $00,$FC,$EC,$18,$00,$FC,$F4,$19,$00,$FC,$04,$1A,$00,$FC,$0C,$1B
    .byte $00,$FC,$14,$19,$00,$FC,$1C,$1C,$00,$00,$00,$65,$85,$00,$00,$00
    .byte $00,$00,$00,$04,$14,$04,$14,$04,$14,$04,$14,$3A
; data region $2683D8-$2683EC (sprite): frame 35 (pointer $83C5): sprite count at +$13 and 5 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $05,$FC,$EC,$1D,$00,$FC,$F4,$17,$00,$FC,$FC,$1E,$00,$FC,$04,$1F
    .byte $00,$FC,$0C,$19,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$04
    .byte $10,$04,$10,$04,$10,$04,$10,$3A
; data region $268400-$268410 (sprite): frame 36 (pointer $83ED): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $04,$FC,$F0,$1D,$00,$FC,$F8,$17,$00,$FC,$00,$1F,$00,$FC,$08,$1F
    .byte $00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08
    .byte $14,$08,$14,$3A,$0A,$F8,$EC,$20,$00,$F8,$F4,$21,$00,$F8,$FC,$22
    .byte $00,$F8,$04,$21,$00,$F8,$0C,$20,$00,$00,$EC,$23,$00,$00,$F4,$24
    .byte $00,$00,$FC,$25,$00,$00,$04,$24,$00,$00,$0C,$23,$00,$00,$00,$65
    .byte $85,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $268460-$268468 (sprite): frame 38 (pointer $844D): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$26,$00,$00,$FC,$27,$00,$00,$00,$65,$85,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A,$02,$F8,$FC,$28
    .byte $00,$00,$FC,$29,$00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$08
    .byte $04,$08,$04,$08,$04,$08,$04,$3A,$02,$F8,$FC,$2A,$00,$00,$FC,$2B
    .byte $00,$00,$00,$65,$85,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08
    .byte $04,$08,$04,$3A
; data region $2684B4-$2684BC (sprite): frame 41 (pointer $84A1): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$2C,$00,$00,$FC,$2D,$00,$00,$00,$65,$85,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $2684D0-$2684D8 (sprite): frame 42 (pointer $84BD): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$2E,$00,$00,$FC,$2F,$00,$00,$00,$65,$85,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $2684EC-$2684F4 (sprite): frame 43 (pointer $84D9): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$30,$00,$00,$FC,$31,$00,$00,$00,$65,$85,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $268508-$268510 (sprite): frame 44 (pointer $84F5): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$32,$00,$00,$FC,$33,$00,$00,$00,$65,$85,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $268524-$26852C (sprite): frame 45 (pointer $8511): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$34,$00,$00,$FC,$35,$00,$00,$00,$65,$85,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $268540-$268548 (sprite): frame 46 (pointer $852D): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$36,$00,$00,$FC,$37,$00,$00,$00,$65,$85,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $26855C-$268564 (sprite): frame 47 (pointer $8549): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .incbin "baserom.bin", $26855C, $1AA4   ; 0% read by CPU
