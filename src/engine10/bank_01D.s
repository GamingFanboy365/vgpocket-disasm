; Shared engine (10 games) -- bank $01D, file $03A000-$03BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 5120, graphics 0, untouched 3072
.segment "BANK_01D"

; data region $03A000-$03A0E2 (unused): nametable screen 0 ($8000-$83FF of bank 01D: 960 tile bytes and 64 attribute bytes), drawn by DrawNametable $C58E (bank $0D + screen / 16, address $8000 + screen * $400) only for the stage records 0-2 that nothing loads (LoadStage $C35C (bank 01E) is called only by Bird Droppings ($011:$B563, stage 5), Motor Rally ($013:$A8EF, stage 3), Butterfly Catch ($018:$A050, stage 4) and Go Ball ($018:$BA5B, stage 6): no code stores 0, 1 or 2 in StageNumber $4E); it shows a "FAST RUNNER" title screen (a white racing car with the number 5) (seen in a patched copy of the ROM)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$02,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$03,$04,$05
; data region $03A0FB-$03A11D (unused): nametable screen 0 ($8000-$83FF of bank 01D: 960 tile bytes and 64 attribute bytes), drawn by DrawNametable $C58E (bank $0D + screen / 16, address $8000 + screen * $400) only for the stage records 0-2 that nothing loads (LoadStage $C35C (bank 01E) is called only by Bird Droppings ($011:$B563, stage 5), Motor Rally ($013:$A8EF, stage 3), Butterfly Catch ($018:$A050, stage 4) and Go Ball ($018:$BA5B, stage 6): no code stores 0, 1 or 2 in StageNumber $4E); it shows a "FAST RUNNER" title screen (a white racing car with the number 5) (seen in a patched copy of the ROM)
    .byte $06,$07,$08,$09,$0A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$0B,$0C,$00,$0D,$0E,$0F,$10,$11
    .byte $12,$13,$14,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$15,$16,$17,$18,$19,$1A,$1B,$1C
; data region $03A13A-$03A1B6 (unused): nametable screen 0 ($8000-$83FF of bank 01D: 960 tile bytes and 64 attribute bytes), drawn by DrawNametable $C58E (bank $0D + screen / 16, address $8000 + screen * $400) only for the stage records 0-2 that nothing loads (LoadStage $C35C (bank 01E) is called only by Bird Droppings ($011:$B563, stage 5), Motor Rally ($013:$A8EF, stage 3), Butterfly Catch ($018:$A050, stage 4) and Go Ball ($018:$BA5B, stage 6): no code stores 0, 1 or 2 in StageNumber $4E); it shows a "FAST RUNNER" title screen (a white racing car with the number 5) (seen in a patched copy of the ROM)
    .byte $1D,$1E,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$1F,$0C,$20,$1A,$21,$22,$1A,$23,$24,$25,$14
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$26,$27,$28,$29,$2A,$1A,$2A,$1A,$2B,$2C,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$0B,$2D,$2E,$2F,$1A,$1A,$1A,$1A,$30,$31,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$32,$1A,$33,$1A,$34,$35,$1A,$36,$37,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$38,$39,$3A,$3B,$3C,$3D,$3E,$3F,$40,$41,$42
; data region $03A1D7-$03A1D9 (unused): nametable screen 0 ($8000-$83FF of bank 01D: 960 tile bytes and 64 attribute bytes), drawn by DrawNametable $C58E (bank $0D + screen / 16, address $8000 + screen * $400) only for the stage records 0-2 that nothing loads (LoadStage $C35C (bank 01E) is called only by Bird Droppings ($011:$B563, stage 5), Motor Rally ($013:$A8EF, stage 3), Butterfly Catch ($018:$A050, stage 4) and Go Ball ($018:$BA5B, stage 6): no code stores 0, 1 or 2 in StageNumber $4E); it shows a "FAST RUNNER" title screen (a white racing car with the number 5) (seen in a patched copy of the ROM)
    .byte $43,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$44,$45,$46,$47,$48,$49,$4A,$4B,$4C,$4D,$4E,$4F,$50,$51,$52
    .byte $53,$54,$55
; data region $03A1FA-$03A253 (unused): nametable screen 0 ($8000-$83FF of bank 01D: 960 tile bytes and 64 attribute bytes), drawn by DrawNametable $C58E (bank $0D + screen / 16, address $8000 + screen * $400) only for the stage records 0-2 that nothing loads (LoadStage $C35C (bank 01E) is called only by Bird Droppings ($011:$B563, stage 5), Motor Rally ($013:$A8EF, stage 3), Butterfly Catch ($018:$A050, stage 4) and Go Ball ($018:$BA5B, stage 6): no code stores 0, 1 or 2 in StageNumber $4E); it shows a "FAST RUNNER" title screen (a white racing car with the number 5) (seen in a patched copy of the ROM)
    .byte $56,$57,$00,$00,$00,$00,$00,$00,$00,$00,$58,$59,$5A,$5B,$5C,$5D
    .byte $5E,$5F,$60,$61,$62,$63,$64,$65,$66,$67,$68,$69,$6A,$6B,$6C,$6D
    .byte $6E,$6F,$00,$00,$00,$00,$00,$00,$00,$00,$70,$71,$72,$73,$74,$75
    .byte $76,$77,$78,$79,$7A,$7A,$7A,$7A,$7B,$7C,$7A,$7D,$7E,$7F,$80,$81
    .byte $82,$83,$84,$84,$85,$86,$87,$88,$89,$8A,$8B,$8B,$8B,$8B,$8B,$8B
    .byte $8C,$8D,$8E,$8F,$8F,$8F,$8F,$8F,$8F,$8F,$8F,$90,$91,$92,$93,$94
    .byte $95,$96,$97,$98,$99,$9A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
; data region $03A26E-$03A275 (unused): nametable screen 0 ($8000-$83FF of bank 01D: 960 tile bytes and 64 attribute bytes), drawn by DrawNametable $C58E (bank $0D + screen / 16, address $8000 + screen * $400) only for the stage records 0-2 that nothing loads (LoadStage $C35C (bank 01E) is called only by Bird Droppings ($011:$B563, stage 5), Motor Rally ($013:$A8EF, stage 3), Butterfly Catch ($018:$A050, stage 4) and Go Ball ($018:$BA5B, stage 6): no code stores 0, 1 or 2 in StageNumber $4E); it shows a "FAST RUNNER" title screen (a white racing car with the number 5) (seen in a patched copy of the ROM)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$9B,$9C,$9D,$9E,$9F,$A0,$A1,$A2,$A3,$A4
    .byte $A5,$A6,$A7,$A8,$A9,$AA,$AB,$AC
; data region $03A296-$03A3FF (unused): nametable screen 0 ($8000-$83FF of bank 01D: 960 tile bytes and 64 attribute bytes), drawn by DrawNametable $C58E (bank $0D + screen / 16, address $8000 + screen * $400) only for the stage records 0-2 that nothing loads (LoadStage $C35C (bank 01E) is called only by Bird Droppings ($011:$B563, stage 5), Motor Rally ($013:$A8EF, stage 3), Butterfly Catch ($018:$A050, stage 4) and Go Ball ($018:$BA5B, stage 6): no code stores 0, 1 or 2 in StageNumber $4E); it shows a "FAST RUNNER" title screen (a white racing car with the number 5) (seen in a patched copy of the ROM)
    .byte $A8,$9B,$AD,$AE,$AF,$B0,$00,$00,$00,$00,$00,$00,$00,$00,$B1,$B2
    .byte $B3,$B4,$B5,$B6,$B7,$B8,$00,$B9,$BA,$BB,$BC,$BD,$BE,$BF,$C0,$C1
    .byte $C2,$C3,$C4,$C5,$C6,$C7,$00,$00,$00,$00,$00,$00,$00,$00,$C8,$C9
    .byte $CA,$CB,$CC,$CD,$CE,$CF,$00,$D0,$D1,$D2,$D3,$D4,$C8,$D5,$D6,$D7
    .byte $D8,$D9,$DA,$DB,$DC,$DD,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$50,$F0,$F0,$50,$50,$00,$00,$05,$C5,$F5,$F9,$F5
    .byte $3D,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $03A400-$03A498 (unused): nametable screen 1 ($8400-$87FF of bank 01D: 960 tile bytes and 64 attribute bytes), drawn by DrawNametable $C58E (bank $0D + screen / 16, address $8000 + screen * $400) only for the stage records 0-2 that nothing loads (LoadStage $C35C (bank 01E) is called only by Bird Droppings ($011:$B563, stage 5), Motor Rally ($013:$A8EF, stage 3), Butterfly Catch ($018:$A050, stage 4) and Go Ball ($018:$BA5B, stage 6): no code stores 0, 1 or 2 in StageNumber $4E); it shows a "Rally RACER" title screen (seen in a patched copy of the ROM)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$03
    .byte $04,$05,$06
; data region $03A4B3-$03A4B8 (unused): nametable screen 1 ($8400-$87FF of bank 01D: 960 tile bytes and 64 attribute bytes), drawn by DrawNametable $C58E (bank $0D + screen / 16, address $8000 + screen * $400) only for the stage records 0-2 that nothing loads (LoadStage $C35C (bank 01E) is called only by Bird Droppings ($011:$B563, stage 5), Motor Rally ($013:$A8EF, stage 3), Butterfly Catch ($018:$A050, stage 4) and Go Ball ($018:$BA5B, stage 6): no code stores 0, 1 or 2 in StageNumber $4E); it shows a "Rally RACER" title screen (seen in a patched copy of the ROM)
    .byte $07,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$09,$0A,$0B,$0C
; data region $03A4D3-$03A64A (unused): nametable screen 1 ($8400-$87FF of bank 01D: 960 tile bytes and 64 attribute bytes), drawn by DrawNametable $C58E (bank $0D + screen / 16, address $8000 + screen * $400) only for the stage records 0-2 that nothing loads (LoadStage $C35C (bank 01E) is called only by Bird Droppings ($011:$B563, stage 5), Motor Rally ($013:$A8EF, stage 3), Butterfly Catch ($018:$A050, stage 4) and Go Ball ($018:$BA5B, stage 6): no code stores 0, 1 or 2 in StageNumber $4E); it shows a "Rally RACER" title screen (seen in a patched copy of the ROM)
    .byte $0D,$0E,$0F,$10,$11,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$12,$13,$14,$00,$00,$15,$16,$17,$18
    .byte $19,$1A,$1B,$1C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25,$26,$27
    .byte $28,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$1C
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$33,$3D,$3E,$3E,$3E,$3F,$40,$41,$3E,$42,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$43,$44,$45,$46,$47,$48,$49,$4A,$4B,$00,$4C,$4D,$4E,$4F
    .byte $50,$51,$52,$53,$50,$51,$54,$55,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$56,$57,$58,$59,$5A,$5B,$5C,$5D,$5E,$5F,$60,$61,$62,$63
    .byte $64,$65,$66,$67,$64,$68,$69,$6A,$6B,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$6C,$3E,$57,$6D,$6E,$6F,$70,$71,$72,$73,$74,$75,$76,$77,$78
    .byte $64,$79,$7A,$7B,$64,$7C,$7D,$7E,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $7F,$80,$3E,$81,$82,$83,$84,$85,$86,$3E,$87,$88,$89,$8A,$8B,$8C
    .byte $8D,$8A,$8A,$8E,$8D,$8F,$90,$8A,$91,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$92,$93,$94,$95,$96,$97,$98,$99,$9A,$9B,$9C,$9D,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$9E,$9F,$A0,$00,$A1,$A2,$A3,$A4,$A5,$A6,$A7,$A8,$A9,$AA,$AB
    .byte $AC,$AD,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $AE,$AF,$00,$00,$00,$B0,$B1,$B2,$B3,$B4,$B5,$B6,$B7,$B8,$B9,$BA
    .byte $BB,$BC,$BD,$BE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00
; data region $03A669-$03A7FF (unused): nametable screen 1 ($8400-$87FF of bank 01D: 960 tile bytes and 64 attribute bytes), drawn by DrawNametable $C58E (bank $0D + screen / 16, address $8000 + screen * $400) only for the stage records 0-2 that nothing loads (LoadStage $C35C (bank 01E) is called only by Bird Droppings ($011:$B563, stage 5), Motor Rally ($013:$A8EF, stage 3), Butterfly Catch ($018:$A050, stage 4) and Go Ball ($018:$BA5B, stage 6): no code stores 0, 1 or 2 in StageNumber $4E); it shows a "Rally RACER" title screen (seen in a patched copy of the ROM)
    .byte $BF,$C0,$C1,$C2,$C3,$C4,$C5,$C6,$C7,$C8,$C9,$CA,$3E,$CB,$BE,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$CC,$CD,$CE,$3E,$3E,$CF,$D0,$D1,$3E,$D2,$D3,$D4,$D5,$BE
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$D6,$D7,$D8,$D9,$3E,$DA,$DB,$DC,$3E,$D2,$DD,$DE,$DF
    .byte $BE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$E0,$E1,$E2,$3E,$E3,$E4,$E5,$BB,$E6,$E7,$E8
    .byte $E9,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$EA,$EB,$EC,$D4,$ED,$EE,$EF,$F0,$F1,$F2
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$F3,$F4,$F5,$F6,$F7,$F8,$F9,$FA
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$FB,$FC,$FD,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $88,$AA,$66,$55,$55,$55,$00,$00,$0C,$FF,$BF,$67,$51,$00,$00,$00
    .byte $00,$0C,$CF,$75,$55,$31,$00,$00,$00,$00,$00,$0F,$0F,$03,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00
; data region $03A800-$03ABFF (unused): nametable screen 2 ($8800-$8BFF of bank 01D: 960 tile bytes and 64 attribute bytes), drawn by DrawNametable $C58E (bank $0D + screen / 16, address $8000 + screen * $400) only for the stage records 0-2 that nothing loads (LoadStage $C35C (bank 01E) is called only by Bird Droppings ($011:$B563, stage 5), Motor Rally ($013:$A8EF, stage 3), Butterfly Catch ($018:$A050, stage 4) and Go Ball ($018:$BA5B, stage 6): no code stores 0, 1 or 2 in StageNumber $4E); it shows a "TV TILT BOY" game menu with two pictures and two columns of names: Runner Car, Motor Rally, Ocean Quest, Last Cobra, Aero Engine "For JoyPad Control", and Insect Chase, Pinball Track, Birdie Nest, Bingo Zap, Spin Ball "For Tilt Control" (the ten sub-games 0-9 of this engine in order, under other names) (seen in a patched copy of the ROM)
    .incbin "baserom.bin", $03A800, $1800   ; 83% read by CPU
