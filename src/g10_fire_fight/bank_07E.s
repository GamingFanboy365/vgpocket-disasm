; Fire Fight -- bank $07E, file $0FC000-$0FDFFF, CPU $C000-$DFFF
; code 2346 bytes, CPU data 1621, graphics 0, untouched 5165
.segment "BANK_07E"

    .byte $3C,$00,$00,$00,$01,$FA,$FF,$FF,$00,$F4,$FF,$FF,$00,$EE,$FF,$FF
    .byte $00
; data region $0FC011-$0FC014 (table): bank 07E $C011: speed pair entry 4 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $E7,$FF,$FE,$00,$E1,$FF,$FE,$00,$DB,$FF,$FD,$00,$D5,$FF,$FC,$00
    .byte $CF,$FF,$FB,$00,$C8,$FF,$F9,$00,$C2,$FF,$F8,$00,$BC,$FF,$F6,$00
; data region $0FC031-$0FC034 (table): bank 07E $C031: speed pair entry 12 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $B6,$FF,$F4,$00,$B0,$FF,$F3,$00,$AA,$FF,$F1,$00,$A4,$FF,$EE,$00
    .byte $9F,$FF,$EC,$00,$99,$FF,$EA,$00,$93,$FF,$E7,$00,$8D,$FF,$E4,$00
; data region $0FC051-$0FC054 (table): bank 07E $C051: speed pair entry 20 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $88,$FF,$E1,$00,$82,$FF,$DE,$00,$7D,$FF,$DB,$00,$78,$FF,$D8,$00
    .byte $72,$FF,$D4,$00,$6D,$FF,$D1,$00,$68,$FF,$CD,$00,$63,$FF,$C9,$00
; data region $0FC071-$0FC074 (table): bank 07E $C071: speed pair entry 28 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $5E,$FF,$C5,$00,$59,$FF,$C1,$00,$55,$FF,$BD,$00,$50,$FF,$B9,$00
    .byte $4B,$FF,$B5,$00,$47,$FF,$B0,$00,$43,$FF,$AB,$00,$3F,$FF,$A7,$00
    .byte $3B,$FF,$A2,$00,$37,$FF,$9D,$00,$33,$FF,$98,$00,$2F,$FF,$93,$00
    .byte $2C,$FF,$8E,$00,$28,$FF,$88,$00,$25,$FF,$83,$00,$22,$FF,$7E,$00
    .byte $1F,$FF,$78,$00,$1C,$FF,$73,$00,$19,$FF,$6D,$00,$16,$FF,$67,$00
    .byte $14,$FF,$61,$00,$12,$FF,$5C,$00,$0F,$FF,$56,$00,$0D,$FF,$50,$00
    .byte $0C,$FF,$4A,$00,$0A,$FF,$44,$00,$08,$FF,$3E,$00,$07,$FF,$38,$00
    .byte $05,$FF,$31,$00,$04,$FF,$2B,$00,$03,$FF,$25,$00,$02,$FF,$1F,$00
    .byte $02,$FF,$19,$00,$01,$FF,$12,$00,$01,$FF,$0C,$00,$01,$FF,$06,$00
    .byte $00,$FF,$00,$00,$01,$FF,$FA,$FF,$01,$FF,$F4,$FF,$01,$FF,$EE,$FF
    .byte $02,$FF,$E7,$FF,$02,$FF,$E1,$FF,$03,$FF,$DB,$FF,$04,$FF,$D5,$FF
    .byte $05,$FF,$CF,$FF,$07,$FF,$C8,$FF,$08,$FF,$C2,$FF,$0A,$FF,$BC,$FF
    .byte $0C,$FF,$B6,$FF,$0D,$FF,$B0,$FF,$0F,$FF,$AA,$FF,$12,$FF,$A4,$FF
    .byte $14,$FF,$9F,$FF,$16,$FF,$99,$FF,$19,$FF,$93,$FF,$1C,$FF,$8D,$FF
    .byte $1F,$FF,$88,$FF,$22,$FF,$82,$FF,$25,$FF,$7D,$FF,$28,$FF,$78,$FF
    .byte $2C,$FF,$72,$FF,$2F,$FF,$6D,$FF,$33,$FF,$68,$FF,$37,$FF,$63,$FF
    .byte $3B,$FF,$5E,$FF,$3F,$FF,$59,$FF,$43,$FF,$55,$FF,$47,$FF,$50,$FF
    .byte $4B,$FF,$4B,$FF,$50,$FF,$47,$FF,$55,$FF,$43,$FF,$59,$FF,$3F,$FF
; data region $0FC191-$0FC194 (table): bank 07E $C191: speed pair entry 100 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $5E,$FF,$3B,$FF,$63,$FF,$37,$FF,$68,$FF,$33,$FF,$6D,$FF,$2F,$FF
    .byte $72,$FF,$2C,$FF,$78,$FF,$28,$FF,$7D,$FF,$25,$FF,$82,$FF,$22,$FF
; data region $0FC1B1-$0FC1B4 (table): bank 07E $C1B1: speed pair entry 108 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $88,$FF,$1F,$FF,$8D,$FF,$1C,$FF,$93,$FF,$19,$FF,$99,$FF,$16,$FF
    .byte $9F,$FF,$14,$FF,$A4,$FF,$12,$FF,$AA,$FF,$0F,$FF,$B0,$FF,$0D,$FF
; data region $0FC1D1-$0FC1D4 (table): bank 07E $C1D1: speed pair entry 116 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $B6,$FF,$0C,$FF,$BC,$FF,$0A,$FF,$C2,$FF,$08,$FF,$C8,$FF,$07,$FF
    .byte $CF,$FF,$05,$FF,$D5,$FF,$04,$FF,$DB,$FF,$03,$FF,$E1,$FF,$02,$FF
; data region $0FC1F1-$0FC1F4 (table): bank 07E $C1F1: speed pair entry 124 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $E7,$FF,$02,$FF,$EE,$FF,$01,$FF,$F4,$FF,$01,$FF,$FA,$FF,$01,$FF
    .byte $00,$00,$00,$FF,$06,$00,$01,$FF,$0C,$00,$01,$FF,$12,$00,$01,$FF
; data region $0FC211-$0FC214 (table): bank 07E $C211: speed pair entry 132 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $19,$00,$02,$FF,$1F,$00,$02,$FF,$25,$00,$03,$FF,$2B,$00,$04,$FF
    .byte $31,$00,$05,$FF,$38,$00,$07,$FF,$3E,$00,$08,$FF,$44,$00,$0A,$FF
; data region $0FC231-$0FC234 (table): bank 07E $C231: speed pair entry 140 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $4A,$00,$0C,$FF,$50,$00,$0D,$FF,$56,$00,$0F,$FF,$5C,$00,$12,$FF
    .byte $61,$00,$14,$FF,$67,$00,$16,$FF,$6D,$00,$19,$FF,$73,$00,$1C,$FF
; data region $0FC251-$0FC254 (table): bank 07E $C251: speed pair entry 148 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $78,$00,$1F,$FF,$7E,$00,$22,$FF,$83,$00,$25,$FF,$88,$00,$28,$FF
    .byte $8E,$00,$2C,$FF,$93,$00,$2F,$FF,$98,$00,$33,$FF,$9D,$00,$37,$FF
; data region $0FC271-$0FC274 (table): bank 07E $C271: speed pair entry 156 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $A2,$00,$3B,$FF,$A7,$00,$3F,$FF,$AB,$00,$43,$FF,$B0,$00,$47,$FF
    .byte $B5,$00,$4B,$FF,$B9,$00,$50,$FF,$BD,$00,$55,$FF,$C1,$00,$59,$FF
; data region $0FC291-$0FC294 (table): bank 07E $C291: speed pair entry 164 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $C5,$00,$5E,$FF,$C9,$00,$63,$FF,$CD,$00,$68,$FF,$D1,$00,$6D,$FF
    .byte $D4,$00,$72,$FF,$D8,$00,$78,$FF,$DB,$00,$7D,$FF,$DE,$00,$82,$FF
; data region $0FC2B1-$0FC2B4 (table): bank 07E $C2B1: speed pair entry 172 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $E1,$00,$88,$FF,$E4,$00,$8D,$FF,$E7,$00,$93,$FF,$EA,$00,$99,$FF
    .byte $EC,$00,$9F,$FF,$EE,$00,$A4,$FF,$F1,$00,$AA,$FF,$F3,$00,$B0,$FF
; data region $0FC2D1-$0FC2D4 (table): bank 07E $C2D1: speed pair entry 180 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $F4,$00,$B6,$FF,$F6,$00,$BC,$FF,$F8,$00,$C2,$FF,$F9,$00,$C8,$FF
    .byte $FB,$00,$CF,$FF,$FC,$00,$D5,$FF,$FD,$00,$DB,$FF,$FE,$00,$E1,$FF
; data region $0FC2F1-$0FC2F4 (table): bank 07E $C2F1: speed pair entry 188 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $FE,$00,$E7,$FF,$FF,$00,$EE,$FF,$FF,$00,$F4,$FF,$FF,$00,$FA,$FF
    .byte $00,$01,$00,$00,$FF,$00,$06,$00,$FF,$00,$0C,$00,$FF,$00,$12,$00
; data region $0FC311-$0FC314 (table): bank 07E $C311: speed pair entry 196 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $FE,$00,$19,$00,$FE,$00,$1F,$00,$FD,$00,$25,$00,$FC,$00,$2B,$00
    .byte $FB,$00,$31,$00,$F9,$00,$38,$00,$F8,$00,$3E,$00,$F6,$00,$44,$00
; data region $0FC331-$0FC334 (table): bank 07E $C331: speed pair entry 204 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $F4,$00,$4A,$00,$F3,$00,$50,$00,$F1,$00,$56,$00,$EE,$00,$5C,$00
    .byte $EC,$00,$61,$00,$EA,$00,$67,$00,$E7,$00,$6D,$00,$E4,$00,$73,$00
; data region $0FC351-$0FC354 (table): bank 07E $C351: speed pair entry 212 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $E1,$00,$78,$00,$DE,$00,$7E,$00,$DB,$00,$83,$00,$D8,$00,$88,$00
    .byte $D4,$00,$8E,$00,$D1,$00,$93,$00,$CD,$00,$98,$00,$C9,$00,$9D,$00
; data region $0FC371-$0FC374 (table): bank 07E $C371: speed pair entry 220 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $C5,$00,$A2,$00,$C1,$00,$A7,$00,$BD,$00,$AB,$00,$B9,$00,$B0,$00
    .byte $B5,$00,$B5,$00,$B0,$00,$B9,$00,$AB,$00,$BD,$00,$A7,$00,$C1,$00
; data region $0FC391-$0FC394 (table): bank 07E $C391: speed pair entry 228 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $A2,$00,$C5,$00,$9D,$00,$C9,$00,$98,$00,$CD,$00,$93,$00,$D1,$00
    .byte $8E,$00,$D4,$00,$88,$00,$D8,$00,$83,$00,$DB,$00,$7E,$00,$DE,$00
; data region $0FC3B1-$0FC3B4 (table): bank 07E $C3B1: speed pair entry 236 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $78,$00,$E1,$00,$73,$00,$E4,$00,$6D,$00,$E7,$00,$67,$00,$EA,$00
    .byte $61,$00,$EC,$00,$5C,$00,$EE,$00,$56,$00,$F1,$00,$50,$00,$F3,$00
; data region $0FC3D1-$0FC3D4 (table): bank 07E $C3D1: speed pair entry 244 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $4A,$00,$F4,$00,$44,$00,$F6,$00,$3E,$00,$F8,$00,$38,$00,$F9,$00
    .byte $31,$00,$FB,$00,$2B,$00,$FC,$00,$25,$00,$FD,$00,$1F,$00,$FE,$00
; data region $0FC3F1-$0FC3F4 (table): bank 07E $C3F1: speed pair entry 252 of the 4-byte table at $C001, read by SetObjectSpeedFromTable/SetObjectSpeedFromTableX2 (063:$AE85/$AE00) at $C001 + 4*((8n+$24) & $FF), so only entries 4, 12, ..., 252
    .byte $19,$00,$FE,$00,$12,$00,$FF,$00,$0C,$00,$FF,$00,$06,$00,$FF,$00
LC401:
    .addr LC417                 ; C401
    .addr LC4A3                 ; C403
    .addr LC52F                 ; C405
    .addr LC5BB                 ; C407
    .addr LC647                 ; C409
    .addr LC6D3                 ; C40B
    .addr LC75F                 ; C40D
    .addr LC7EB                 ; C40F
    .addr LC877                 ; C411
    .addr LC903                 ; C413
    .addr LC98F                 ; C415
LC417:
    .byte $00,$12,$10,$0F,$00,$FF,$00,$00,$00,$00
    .addr LC423                 ; C421
LC423:
    .byte $0E,$00,$31,$00,$12,$00,$2C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $16,$00,$20,$00,$26,$00,$15,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $36,$00,$37,$00,$10,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $22,$00,$21,$00,$07,$00,$02,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC4A3:
    .byte $01,$02,$20,$0F,$04,$06,$00,$00,$01,$00
    .addr LC4AF                 ; C4AD
LC4AF:
    .byte $3C,$00,$31,$00,$11,$00,$02,$00,$06,$00,$06,$00,$06,$00,$06,$00
    .byte $06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00
    .byte $20,$00,$38,$00,$27,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00
    .byte $06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00
    .byte $0E,$00,$09,$00,$2A,$00,$10,$00,$06,$00,$06,$00,$06,$00,$06,$00
    .byte $06,$00
LC501:
    .byte $06
LC502:
    .byte $00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$07,$00,$18
    .byte $00,$17,$00,$37,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06
    .byte $00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00
LC52F:
    .byte $01,$02,$20,$0F,$0C,$0E,$00,$00,$03,$00
    .addr LC53B                 ; C539
LC53B:
    .byte $31,$00,$21,$00,$00,$00,$2D,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $20,$00,$38,$00,$27,$00,$07,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $0E,$00,$09,$00,$19,$00,$39,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $2A,$00,$37,$00,$17,$00,$29,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
LC5BB:
    .byte $01,$02,$20,$0F,$10,$12,$00,$00,$05,$00
    .addr LC5C7                 ; C5C5
LC5C7:
    .byte $01,$00,$12,$00,$21,$00,$31,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $3C,$00,$20,$00,$38,$00,$39,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $29,$00,$28,$00,$08,$00,$06,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $37,$00,$17,$00,$19,$00,$0E,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
LC647:
    .byte $01,$02,$20,$0F,$14,$16,$00,$00,$07,$00
    .addr LC653                 ; C651
LC653:
    .byte $20,$00,$28,$00,$18,$00,$07,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $37,$00,$27,$00,$17,$00,$07,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $3A,$00,$1A,$00,$0A,$00,$0E,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $38,$00,$32,$00,$10,$00,$00,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
LC6D3:
    .byte $01,$02,$20,$0F,$18,$1A,$00,$00,$09,$00
    .addr LC6DF                 ; C6DD
LC6DF:
    .byte $31,$00,$29,$00,$20,$00,$3B,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $23,$00,$10,$00,$00,$00,$2D,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $32,$00,$0E,$00,$0E,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $37,$00,$2A,$00,$0E,$00,$0E,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
LC75F:
    .byte $01,$02,$20,$0F,$1C,$1E,$00,$00,$0B,$00
    .addr LC76B                 ; C769
LC76B:
    .byte $19,$00,$29,$00,$2A,$00,$3B,$00,$06,$00,$06,$00,$06,$00,$06,$00
    .byte $06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00
    .byte $20,$00,$38,$00,$27,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00
    .byte $06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00
    .byte $0E,$00,$23,$00,$0E,$00,$0E,$00,$06,$00,$06,$00,$06,$00,$06,$00
    .byte $06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00
    .byte $37,$00,$2A,$00,$0E,$00,$0E,$00,$06,$00,$06,$00,$06,$00,$06,$00
    .byte $06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00,$06,$00
LC7EB:
    .byte $01,$02,$20,$0F,$20,$22,$00,$00,$0D,$00
    .addr LC7F7                 ; C7F5
LC7F7:
    .byte $3C,$00,$31,$00,$24,$00,$14,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $20,$00,$36,$00,$27,$00,$16,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$37,$00,$0E,$00,$0E,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $37,$00,$2A,$00,$0E,$00,$0E,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
LC877:
    .byte $01,$02,$20,$0F,$24,$26,$00,$00,$0F,$00
    .addr LC883                 ; C881
LC883:
    .byte $0E,$00,$31,$00,$00,$00,$2D,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $20,$00,$38,$00,$17,$00,$0E,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $0E,$00,$23,$00,$10,$00,$0E,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $37,$00,$2A,$00,$0E,$00,$0E,$00,$17,$00,$17,$00,$17,$00,$17,$00
    .byte $17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00,$17,$00
LC903:
    .byte $01,$02,$20,$0F,$28,$2A,$00,$00,$11,$00
    .addr LC90F                 ; C90D
LC90F:
    .byte $11,$00,$31,$00,$23,$00,$03,$00,$03,$00,$03,$00,$03,$00,$03,$00
    .byte $03,$00,$03,$00,$03,$00,$03,$00,$03,$00,$03,$00,$03,$00,$03,$00
    .byte $20,$00,$38,$00,$27,$00,$17,$00,$03,$00,$03,$00,$03,$00,$03,$00
    .byte $03,$00,$03,$00,$03,$00,$03,$00,$03,$00,$03,$00,$03,$00,$03,$00
    .byte $19,$00,$06,$00,$24,$00,$14,$00,$03,$00,$03,$00,$03,$00,$03,$00
    .byte $03,$00,$03,$00,$03,$00,$03,$00,$03,$00,$03,$00,$03,$00,$03,$00
    .byte $37,$00,$2A,$00,$0E,$00,$0E,$00,$03,$00,$03,$00,$03,$00,$03,$00
    .byte $03,$00,$03,$00,$03,$00,$03,$00,$03,$00,$03,$00,$03,$00,$03,$00
LC98F:
    .byte $01,$02,$20,$0F,$2C,$2E,$00,$00,$13,$00
    .addr LC99B                 ; C999
LC99B:
    .byte $23,$00,$13,$00,$12,$00,$0C,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00
    .byte $0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00
    .byte $0A,$00,$19,$00,$29,$00,$0E,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00
    .byte $0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00
    .byte $18,$00,$1D,$00,$20,$00,$16,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00
    .byte $0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00
    .byte $37,$00,$2A,$00,$0E,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00
    .byte $0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00,$0A,$00
    LDA #$00                    ; CA1B
    STA MapSpeedY               ; CA1D
    LDA #$00                    ; CA1F
    STA MapSpeedX               ; CA21
    LDA #$80                    ; CA23
    STA MapScrollRequest        ; CA25
    LDA PadHeld                 ; CA27
    AND #$01                    ; CA29
    BEQ LCA31                   ; CA2B
    LDA #$02                    ; CA2D
    STA MapSpeedX               ; CA2F
LCA31:
    LDA PadHeld                 ; CA31
    AND #$02                    ; CA33
    BEQ LCA3B                   ; CA35
    LDA #$FE                    ; CA37
    STA MapSpeedX               ; CA39
LCA3B:
    LDA PadHeld                 ; CA3B
    AND #$04                    ; CA3D
    BEQ LCA45                   ; CA3F
    LDA #$02                    ; CA41
    STA MapSpeedY               ; CA43
LCA45:
    LDA PadHeld                 ; CA45
    AND #$08                    ; CA47
    BEQ LCA4F                   ; CA49
    LDA #$FE                    ; CA4B
    STA MapSpeedY               ; CA4D
LCA4F:
    RTS                         ; CA4F
RunStateMachine:
    LDA PadHeld                 ; CA50
    AND #$03                    ; CA52
    BEQ LCA59                   ; CA54
    JSR RandomNext              ; CA56
LCA59:
    LDA StateMajor              ; CA59
    LSR A                       ; CA5B
    LSR A                       ; CA5C
    LSR A                       ; CA5D
    LSR A                       ; CA5E
    JSR JumpTableA              ; CA5F
    .word StateMajor0           ; CA62
    .word StateMajor1           ; CA64
    .word StateMajor1           ; CA66
    .word StateMajor1           ; CA68
    .word StateMajor4           ; CA6A
    .word StateMajor5           ; CA6C
    .word StateMajor6           ; CA6E
StateMajor0:
    LDA #$A0                    ; CA70
    STA PPUCTRL_Shadow          ; CA72
    LDA PPUMASK_Shadow          ; CA74
    ORA #$1E                    ; CA76
    STA PPUMASK_Shadow          ; CA78
    LDA #$40                    ; CA7A
    STA Reg2010_Shadow          ; CA7C
    JSR ClearAllObjects         ; CA7E
    LDA #$40                    ; CA81
    JSR SetStateMajor           ; CA83
    LDA #$FE                    ; CA86
    STA SndRequest              ; CA88
    LDA #$02                    ; CA8B
    STA GameProgram             ; CA8D
    RTS                         ; CA90
StateMajor1:
    RTS                         ; CA91
StateMajor4:
    LDY GameProgram             ; CA92
    LDA LCAAB,Y                 ; CA95
    STA AddrA000Bank            ; CA98
    JSR MapRomA000              ; CA9A
    LDA GameProgram             ; CA9D
    AND #$0F                    ; CAA0
    JSR JumpTableA              ; CAA2
    .addr B060_A001             ; CAA5
    .addr B060_A001             ; CAA7
    .addr B060_A001             ; CAA9
LCAAB:
    .byte $00,$00,$00
StateMajor5:
    RTS                         ; CAAE
StateMajor6:
    RTS                         ; CAAF
    .byte $AC,$00,$05,$B9,$AB,$CA,$4C,$09,$E0,$A2,$00,$A0,$00,$B1,$04,$91
    .byte $02,$C8,$C4,$06,$D0,$F7,$A5,$04,$18,$69,$40,$85,$04,$A5,$05,$69
    .byte $00,$85,$05,$A5,$02,$18,$69,$40,$85,$02,$A5,$03,$69,$00,$85,$03
    .byte $E8,$E4,$07,$D0,$D6,$60
LoadStage:
    LDA #$00                    ; CAE6
    STA MapScrollRequest        ; CAE8
    LDA PPUCTRL_Shadow          ; CAEA
    AND #$7F                    ; CAEC
    STA PPUCTRL                 ; CAEE
    LDA PPUMASK_Shadow          ; CAF1
    AND #$F7                    ; CAF3
    AND #$EF                    ; CAF5
    STA PPUMASK                 ; CAF7
    JSR ClearPaletteBuffer      ; CAFA
    JSR WaitVBlankStart         ; CAFD
    JSR UploadPalette           ; CB00
    LDA Reg4106_Shadow          ; CB03
    STA VT_4106                 ; CB05
    LDA StageNumber             ; CB08
    ASL A                       ; CB0A
    TAY                         ; CB0B
    LDA LC401,Y                 ; CB0C
    STA $04                     ; CB0F
    LDA LC401+1,Y               ; CB11
    STA $05                     ; CB14
    BCC LCB22                   ; CB16
    LDA LC501,Y                 ; CB18
    STA $04                     ; CB1B
    LDA LC502,Y                 ; CB1D
    STA $05                     ; CB20
LCB22:
    LDY #$00                    ; CB22
    LDA ($04),Y                 ; CB24
    STA StageLayout             ; CB26
    INY                         ; CB28
    LDA ($04),Y                 ; CB29
    STA StageGfxBits            ; CB2B
    INY                         ; CB2D
    LDA ($04),Y                 ; CB2E
    STA StageRecordByte2        ; CB30
    INY                         ; CB32
    LDA ($04),Y                 ; CB33
    STA StageRecordByte3        ; CB35
    INY                         ; CB37
    LDA ($04),Y                 ; CB38
    STA StageChrBank0           ; CB3A
    INY                         ; CB3C
    LDA ($04),Y                 ; CB3D
    STA StageChrBank1           ; CB3F
    INY                         ; CB41
    LDA ($04),Y                 ; CB42
    STA StageChrHiBits          ; CB44
    INY                         ; CB46
    LDA ($04),Y                 ; CB47
    STA StageRecordByte7        ; CB49
    INY                         ; CB4B
    LDA ($04),Y                 ; CB4C
    STA StageFirstScreen        ; CB4E
    INY                         ; CB50
    LDA ($04),Y                 ; CB51
    STA StageFirstScreen+1      ; CB53
    INY                         ; CB55
    LDA ($04),Y                 ; CB56
    STA StagePalettePtr         ; CB58
    INY                         ; CB5A
    LDA ($04),Y                 ; CB5B
    STA StagePalettePtr+1       ; CB5D
    LDA Reg2010_Shadow          ; CB5F
    AND #$6D                    ; CB61
    ORA #$04                    ; CB63
    ORA StageGfxBits            ; CB65
    STA Reg2010_Shadow          ; CB67
    STA VT_GFXCTRL1             ; CB69
    LDA Reg2010_Shadow          ; CB6C
    AND #$10                    ; CB6E
    BEQ LCB88                   ; CB70
    LDA LaunchChrBase           ; CB72
    CLC                         ; CB74
    ADC #$01                    ; CB75
    ASL A                       ; CB77
    CLC                         ; CB78
    ADC StageChrBank0           ; CB79
    STA StageChrBank0           ; CB7B
    LDA LaunchChrBase           ; CB7D
    CLC                         ; CB7F
    ADC #$01                    ; CB80
    ASL A                       ; CB82
    CLC                         ; CB83
    ADC StageChrBank1           ; CB84
    STA StageChrBank1           ; CB86
LCB88:
    LDA Reg2010_Shadow          ; CB88
    AND #$10                    ; CB8A
    BNE LCBAA                   ; CB8C
    LDA LaunchChrBase           ; CB8E
    CLC                         ; CB90
    ADC #$01                    ; CB91
    ASL A                       ; CB93
    ASL A                       ; CB94
    ASL A                       ; CB95
    ASL A                       ; CB96
    CLC                         ; CB97
    ADC StageChrBank0           ; CB98
    STA StageChrBank0           ; CB9A
    LDA LaunchChrBase           ; CB9C
    CLC                         ; CB9E
    ADC #$01                    ; CB9F
    ASL A                       ; CBA1
    ASL A                       ; CBA2
    ASL A                       ; CBA3
    ASL A                       ; CBA4
    CLC                         ; CBA5
    ADC StageChrBank1           ; CBA6
    STA StageChrBank1           ; CBA8
LCBAA:
    LDA StageChrBank0           ; CBAA
    STA ChrBank0000             ; CBAC
    LDA StageChrBank1           ; CBAE
    STA ChrBank0800             ; CBB0
    JSR WriteChrBanks           ; CBB2
    LDA Reg2018_Shadow          ; CBB5
    AND #$F7                    ; CBB7
    ORA StageChrHiBits          ; CBB9
    STA Reg2018_Shadow          ; CBBB
    STA VT_CHR_VA18             ; CBBD
    JSR DrawStageNametables     ; CBC0
    LDA StagePalettePtr         ; CBC3
    STA $04                     ; CBC5
    LDA StagePalettePtr+1       ; CBC7
    STA $05                     ; CBC9
    LDY #$00                    ; CBCB
    LDX #$00                    ; CBCD
LCBCF:
    LDA ($04),Y                 ; CBCF
    STA PaletteBuffer,X         ; CBD1
    INY                         ; CBD4
    LDA ($04),Y                 ; CBD5
    STA PaletteBytes+128,X      ; CBD7
    INY                         ; CBDA
    INX                         ; CBDB
    CPX #$10                    ; CBDC
    BNE LCBCF                   ; CBDE
    LDX #$00                    ; CBE0
LCBE2:
    LDA ($04),Y                 ; CBE2
    STA PaletteBytes+32,X       ; CBE4
    INY                         ; CBE7
    LDA ($04),Y                 ; CBE8
    STA PaletteBytes+160,X      ; CBEA
    INY                         ; CBED
    INX                         ; CBEE
    CPX #$10                    ; CBEF
    BNE LCBE2                   ; CBF1
    LDX #$00                    ; CBF3
LCBF5:
    LDA ($04),Y                 ; CBF5
    STA PaletteBytes+64,X       ; CBF7
    INY                         ; CBFA
    LDA ($04),Y                 ; CBFB
    STA PaletteBytes+192,X      ; CBFD
    INY                         ; CC00
    INX                         ; CC01
    CPX #$10                    ; CC02
    BNE LCBF5                   ; CC04
    LDX #$00                    ; CC06
LCC08:
    LDA ($04),Y                 ; CC08
    STA PaletteBytes+96,X       ; CC0A
    INY                         ; CC0D
    LDA ($04),Y                 ; CC0E
    STA PaletteBytes+224,X      ; CC10
    INY                         ; CC13
    INX                         ; CC14
    CPX #$10                    ; CC15
    BNE LCC08                   ; CC17
    LDA PaletteBuffer           ; CC19
    STA PaletteBytes+8          ; CC1C
    STA PaletteBytes+16         ; CC1F
    STA PaletteBytes+24         ; CC22
    LDA StageStartNametable     ; CC25
    AND #$03                    ; CC27
    STA $0F                     ; CC29
    LDA PPUCTRL_Shadow          ; CC2B
    AND #$FC                    ; CC2D
    ORA $0F                     ; CC2F
    STA PPUCTRL_Shadow          ; CC31
    LDA StageStartScrollY       ; CC33
    AND #$0F                    ; CC35
    ASL A                       ; CC37
    ASL A                       ; CC38
    ASL A                       ; CC39
    ASL A                       ; CC3A
    STA ScrollY                 ; CC3B
    LDA StageStartScrollX       ; CC3D
    AND #$0F                    ; CC3F
    ASL A                       ; CC41
    ASL A                       ; CC42
    ASL A                       ; CC43
    ASL A                       ; CC44
    STA ScrollX                 ; CC45
    LDA StageStartScrollY       ; CC47
    AND #$10                    ; CC49
    LSR A                       ; CC4B
    LSR A                       ; CC4C
    LSR A                       ; CC4D
    STA $0F                     ; CC4E
    LDA StageStartScrollX       ; CC50
    AND #$10                    ; CC52
    LSR A                       ; CC54
    LSR A                       ; CC55
    LSR A                       ; CC56
    LSR A                       ; CC57
    ORA $0F                     ; CC58
    CLC                         ; CC5A
    ADC #$00                    ; CC5B
    AND #$03                    ; CC5D
    STA $0F                     ; CC5F
    LDA PPUCTRL_Shadow          ; CC61
    AND #$FC                    ; CC63
    ORA $0F                     ; CC65
    STA PPUCTRL_Shadow          ; CC67
    JSR WaitVBlankStart         ; CC69
    JSR UploadPalette           ; CC6C
    LDA ScrollX                 ; CC6F
    STA PPUSCROLL               ; CC71
    LDA ScrollY                 ; CC74
    STA PPUSCROLL               ; CC76
    LDA Reg2010_Shadow          ; CC79
    STA VT_GFXCTRL1             ; CC7B
    LDA PPUCTRL_Shadow          ; CC7E
    STA PPUCTRL                 ; CC80
    LDA PPUMASK_Shadow          ; CC83
    STA PPUMASK                 ; CC85
    RTS                         ; CC88
DrawStageNametables:
    LDA StageLayout             ; CC89
    AND #$03                    ; CC8B
    JSR JumpTableA              ; CC8D
    .word DrawNametablesLayout0 ; CC90
    .word DrawNametablesLayout1 ; CC92
    .word DrawNametablesLayout2 ; CC94
    .word DrawNametablesLayout3 ; CC96
DrawNametablesLayout0:
    LDA #$00                    ; CC98
    STA ScreenOffset            ; CC9A
    LDA #$00                    ; CC9C
    STA $00                     ; CC9E
    LDA #$20                    ; CCA0
    STA $01                     ; CCA2
    JSR DrawNametable           ; CCA4
    RTS                         ; CCA7
DrawNametablesLayout1:
    LDA #$00                    ; CCA8
    STA ScreenOffset            ; CCAA
    LDA #$00                    ; CCAC
    STA $00                     ; CCAE
    LDA #$20                    ; CCB0
    STA $01                     ; CCB2
    JSR DrawNametable           ; CCB4
    LDA #$01                    ; CCB7
    STA ScreenOffset            ; CCB9
    LDA #$00                    ; CCBB
    STA $00                     ; CCBD
    LDA #$2C                    ; CCBF
    STA $01                     ; CCC1
    JSR DrawNametable           ; CCC3
    RTS                         ; CCC6
DrawNametablesLayout2:
    LDA #$00                    ; CCC7
    STA ScreenOffset            ; CCC9
    LDA #$00                    ; CCCB
    STA $00                     ; CCCD
    LDA #$20                    ; CCCF
    STA $01                     ; CCD1
    JSR DrawNametable           ; CCD3
    LDA #$01                    ; CCD6
    STA ScreenOffset            ; CCD8
    LDA #$00                    ; CCDA
    STA $00                     ; CCDC
    LDA #$2C                    ; CCDE
    STA $01                     ; CCE0
    JSR DrawNametable           ; CCE2
    RTS                         ; CCE5
DrawNametablesLayout3:
    LDA #$00                    ; CCE6
    STA ScreenOffset            ; CCE8
    LDA #$00                    ; CCEA
    STA $00                     ; CCEC
    LDA #$20                    ; CCEE
    STA $01                     ; CCF0
    JSR DrawNametable           ; CCF2
    .byte $A9,$01,$85,$17,$A9,$00,$85,$00,$A9,$24,$85,$01,$20,$23,$CD,$A9
    .byte $02,$85,$17,$A9,$00,$85,$00,$A9,$28,$85,$01,$20,$23,$CD,$A9,$03
    .byte $85,$17,$A9,$00,$85,$00,$A9,$2C,$85,$01,$20,$23,$CD,$60
DrawNametable:
    LDA StageFirstScreen        ; CD23
    CLC                         ; CD25
    ADC ScreenOffset            ; CD26
    STA $06                     ; CD28
    LDA StageFirstScreen+1      ; CD2A
    ADC #$00                    ; CD2C
    STA $07                     ; CD2E
    LSR $06                     ; CD30
    ROR $07                     ; CD32
    LSR $06                     ; CD34
    ROR $07                     ; CD36
    LSR $06                     ; CD38
    ROR $07                     ; CD3A
    LDA #$1B                    ; CD3C
    CLC                         ; CD3E
    ADC $06                     ; CD3F
    STA $02                     ; CD41
    LDA #$00                    ; CD43
    CLC                         ; CD45
    ADC $07                     ; CD46
    STA $03                     ; CD48
    LDA $02                     ; CD4A
    ASL A                       ; CD4C
    STA Addr8000Bank            ; CD4D
    JSR MapRom8000              ; CD4F
    LDA StageFirstScreen        ; CD52
    CLC                         ; CD54
    ADC ScreenOffset            ; CD55
    AND #$07                    ; CD57
    STA $07                     ; CD59
    LDA StageFirstScreen+1      ; CD5B
    ADC #$00                    ; CD5D
    STA $06                     ; CD5F
    ASL $07                     ; CD61
    ASL $07                     ; CD63
    LDA $07                     ; CD65
    CLC                         ; CD67
    ADC #$80                    ; CD68
    STA $05                     ; CD6A
    LDA $06                     ; CD6C
    STA $04                     ; CD6E
    LDA $01                     ; CD70
    STA PPUADDR                 ; CD72
    LDA $00                     ; CD75
    STA PPUADDR                 ; CD77
    LDA #$00                    ; CD7A
    STA $06                     ; CD7C
    LDA #$04                    ; CD7E
    STA $07                     ; CD80
    LDY #$00                    ; CD82
LCD84:
    LDA ($04),Y                 ; CD84
    STA PPUDATA                 ; CD86
    LDA $04                     ; CD89
    CLC                         ; CD8B
    ADC #$01                    ; CD8C
    STA $04                     ; CD8E
    LDA $05                     ; CD90
    ADC #$00                    ; CD92
    STA $05                     ; CD94
    LDA $06                     ; CD96
    SEC                         ; CD98
    SBC #$01                    ; CD99
    STA $06                     ; CD9B
    LDA $07                     ; CD9D
    SBC #$00                    ; CD9F
    STA $07                     ; CDA1
    LDA $06                     ; CDA3
    ORA $07                     ; CDA5
    BNE LCD84                   ; CDA7
    LDA $04                     ; CDA9
    SEC                         ; CDAB
    SBC #$40                    ; CDAC
    STA $04                     ; CDAE
    LDA $05                     ; CDB0
    SBC #$00                    ; CDB2
    STA $05                     ; CDB4
    LDA $01                     ; CDB6
    AND #$04                    ; CDB8
    STA $00                     ; CDBA
    LDA $01                     ; CDBC
    AND #$08                    ; CDBE
    LSR A                       ; CDC0
    ORA $00                     ; CDC1
    ASL A                       ; CDC3
    ASL A                       ; CDC4
    ASL A                       ; CDC5
    ASL A                       ; CDC6
    TAX                         ; CDC7
    LDY #$00                    ; CDC8
LCDCA:
    LDA ($04),Y                 ; CDCA
    STA AttrTableCopy,X         ; CDCC
    INX                         ; CDCF
    INY                         ; CDD0
    CPY #$40                    ; CDD1
    BNE LCDCA                   ; CDD3
    RTS                         ; CDD5
QueueScreenBlockX2:
    TYA                         ; CDD6
    PHA                         ; CDD7
    TXA                         ; CDD8
    PHA                         ; CDD9
    LSR $05                     ; CDDA
    ROR $04                     ; CDDC
    LSR $03                     ; CDDE
    ROR $02                     ; CDE0
    LDA $05                     ; CDE2
    LSR A                       ; CDE4
    LSR A                       ; CDE5
    CLC                         ; CDE6
    ADC StageFirstScreen        ; CDE7
    LSR A                       ; CDE9
    LSR A                       ; CDEA
    LSR A                       ; CDEB
    CLC                         ; CDEC
    ADC #$1B                    ; CDED
    ASL A                       ; CDEF
    STA Addr8000Bank            ; CDF0
    JSR MapRom8000              ; CDF2
    LDA $05                     ; CDF5
    AND #$03                    ; CDF7
    STA $01                     ; CDF9
    LDA $05                     ; CDFB
    LSR A                       ; CDFD
    LSR A                       ; CDFE
    CLC                         ; CDFF
    ADC StageFirstScreen        ; CE00
    AND #$07                    ; CE02
    ASL A                       ; CE04
    ASL A                       ; CE05
    CLC                         ; CE06
    ADC $01                     ; CE07
    CLC                         ; CE09
    ADC #$80                    ; CE0A
    STA $05                     ; CE0C
    LDA $03                     ; CE0E
    CLC                         ; CE10
    AND #$0F                    ; CE11
    ADC #$20                    ; CE13
    STA $03                     ; CE15
    LDX #$00                    ; CE17
LCE19:
    LDY #$00                    ; CE19
    TXA                         ; CE1B
    PHA                         ; CE1C
    LDX VramQueueWrite          ; CE1D
    LDA $03                     ; CE1F
    STA VramQueue,X             ; CE21
    INX                         ; CE24
    LDA $02                     ; CE25
    STA VramQueue,X             ; CE27
    INX                         ; CE2A
    LDA $06                     ; CE2B
    SEC                         ; CE2D
    SBC #$01                    ; CE2E
    ORA #$40                    ; CE30
    STA VramQueue,X             ; CE32
    INX                         ; CE35
LCE36:
    LDA ($04),Y                 ; CE36
    STA VramQueue,X             ; CE38
    INX                         ; CE3B
    INY                         ; CE3C
    CPY $06                     ; CE3D
    BNE LCE36                   ; CE3F
    STX VramQueueWrite          ; CE41
    PLA                         ; CE43
    TAX                         ; CE44
    LDA $04                     ; CE45
    CLC                         ; CE47
    ADC #$20                    ; CE48
    STA $04                     ; CE4A
    LDA $05                     ; CE4C
    ADC #$00                    ; CE4E
    STA $05                     ; CE50
    LDA $02                     ; CE52
    CLC                         ; CE54
    ADC #$20                    ; CE55
    STA $02                     ; CE57
    LDA $03                     ; CE59
    ADC #$00                    ; CE5B
    STA $03                     ; CE5D
    INX                         ; CE5F
    CPX $07                     ; CE60
    BNE LCE19                   ; CE62
    PLA                         ; CE64
    TAX                         ; CE65
    PLA                         ; CE66
    TAY                         ; CE67
    RTS                         ; CE68
QueueScreenBlockX2_2:
    TYA                         ; CE69
    PHA                         ; CE6A
    TXA                         ; CE6B
    PHA                         ; CE6C
    LSR $05                     ; CE6D
    ROR $04                     ; CE6F
    LSR $03                     ; CE71
    ROR $02                     ; CE73
    LDA $05                     ; CE75
    LSR A                       ; CE77
    LSR A                       ; CE78
    CLC                         ; CE79
    ADC StageFirstScreen        ; CE7A
    LSR A                       ; CE7C
    LSR A                       ; CE7D
    LSR A                       ; CE7E
    CLC                         ; CE7F
    ADC #$1B                    ; CE80
    ASL A                       ; CE82
    STA Addr8000Bank            ; CE83
    JSR MapRom8000              ; CE85
    LDX #$00                    ; CE88
CopyScreenAttributeRow:
    LDY #$00                    ; CE8A
CopyScreenAttribute:
    TYA                         ; CE8C
    PHA                         ; CE8D
    STA ScreenOffset            ; CE8E
    CLC                         ; CE90
    ADC $04                     ; CE91
    STA $00                     ; CE93
    LDA $05                     ; CE95
    ADC #$00                    ; CE97
    AND #$03                    ; CE99
    STA $01                     ; CE9B
    LSR $01                     ; CE9D
    ROR $00                     ; CE9F
    LSR $01                     ; CEA1
    ROR $00                     ; CEA3
    LSR $01                     ; CEA5
    ROR $00                     ; CEA7
    LSR $01                     ; CEA9
    ROR $00                     ; CEAB
    LSR $01                     ; CEAD
    ROR $00                     ; CEAF
    LSR $01                     ; CEB1
    ROR $00                     ; CEB3
    LSR $01                     ; CEB5
    ROR $00                     ; CEB7
    ASL $00                     ; CEB9
    ASL $00                     ; CEBB
    ASL $00                     ; CEBD
    LDA $04                     ; CEBF
    CLC                         ; CEC1
    ADC ScreenOffset            ; CEC2
    AND #$1F                    ; CEC4
    LSR A                       ; CEC6
    LSR A                       ; CEC7
    CLC                         ; CEC8
    ADC $00                     ; CEC9
    CLC                         ; CECB
    ADC #$C0                    ; CECC
    STA $00                     ; CECE
    LDA #$03                    ; CED0
    STA $01                     ; CED2
    LDA $05                     ; CED4
    LSR A                       ; CED6
    LSR A                       ; CED7
    CLC                         ; CED8
    ADC StageFirstScreen        ; CED9
    AND #$07                    ; CEDB
    ASL A                       ; CEDD
    ASL A                       ; CEDE
    CLC                         ; CEDF
    ADC $01                     ; CEE0
    CLC                         ; CEE2
    ADC #$80                    ; CEE3
    STA $01                     ; CEE5
    LDY #$00                    ; CEE7
    LDA ($00),Y                 ; CEE9
    STA $0E                     ; CEEB
    LDA $04                     ; CEED
    CLC                         ; CEEF
    ADC ScreenOffset            ; CEF0
    AND #$40                    ; CEF2
    LSR A                       ; CEF4
    LSR A                       ; CEF5
    LSR A                       ; CEF6
    LSR A                       ; CEF7
    LSR A                       ; CEF8
    STA $0F                     ; CEF9
    LDA $04                     ; CEFB
    CLC                         ; CEFD
    ADC ScreenOffset            ; CEFE
    AND #$02                    ; CF00
    LSR A                       ; CF02
    CLC                         ; CF03
    ADC $0F                     ; CF04
    TAY                         ; CF06
    LDA $0E                     ; CF07
    AND LCFFB,Y                 ; CF09
CopyScreenAttributeShift:
    CPY #$00                    ; CF0C
    BEQ LCF16                   ; CF0E
    LSR A                       ; CF10
    LSR A                       ; CF11
    DEY                         ; CF12
    JMP CopyScreenAttributeShift; CF13
LCF16:
    STA $0F                     ; CF16
    PLA                         ; CF18
    TAY                         ; CF19
    CLC                         ; CF1A
    ADC $02                     ; CF1B
    STA $00                     ; CF1D
    LDA $03                     ; CF1F
    ADC #$00                    ; CF21
    AND #$03                    ; CF23
    STA $01                     ; CF25
    TXA                         ; CF27
    PHA                         ; CF28
    TYA                         ; CF29
    PHA                         ; CF2A
    LSR $01                     ; CF2B
    ROR $00                     ; CF2D
    LSR $01                     ; CF2F
    ROR $00                     ; CF31
    LSR $01                     ; CF33
    ROR $00                     ; CF35
    LSR $01                     ; CF37
    ROR $00                     ; CF39
    LSR $01                     ; CF3B
    ROR $00                     ; CF3D
    LSR $01                     ; CF3F
    ROR $00                     ; CF41
    LSR $01                     ; CF43
    ROR $00                     ; CF45
    ASL $00                     ; CF47
    ASL $00                     ; CF49
    ASL $00                     ; CF4B
    LDA $02                     ; CF4D
    CLC                         ; CF4F
    ADC ScreenOffset            ; CF50
    AND #$1F                    ; CF52
    LSR A                       ; CF54
    LSR A                       ; CF55
    CLC                         ; CF56
    ADC $00                     ; CF57
    STA $00                     ; CF59
    LDA $03                     ; CF5B
    AND #$04                    ; CF5D
    ASL A                       ; CF5F
    ASL A                       ; CF60
    ASL A                       ; CF61
    ASL A                       ; CF62
    CLC                         ; CF63
    ADC $00                     ; CF64
    TAX                         ; CF66
    LDA $03                     ; CF67
    AND #$FC                    ; CF69
    CLC                         ; CF6B
    ADC #$03                    ; CF6C
    CLC                         ; CF6E
    ADC #$20                    ; CF6F
    STA $01                     ; CF71
    LDA $00                     ; CF73
    CLC                         ; CF75
    ADC #$C0                    ; CF76
    STA $00                     ; CF78
    LDA $02                     ; CF7A
    CLC                         ; CF7C
    ADC ScreenOffset            ; CF7D
    AND #$40                    ; CF7F
    LSR A                       ; CF81
    LSR A                       ; CF82
    LSR A                       ; CF83
    LSR A                       ; CF84
    LSR A                       ; CF85
    STA $0E                     ; CF86
    LDA $02                     ; CF88
    CLC                         ; CF8A
    ADC ScreenOffset            ; CF8B
    AND #$02                    ; CF8D
    LSR A                       ; CF8F
    CLC                         ; CF90
    ADC $0E                     ; CF91
    ASL A                       ; CF93
    ASL A                       ; CF94
    CLC                         ; CF95
    ADC $0F                     ; CF96
    TAY                         ; CF98
    LDA AttrTableCopy,X         ; CF99
    AND LD00F,Y                 ; CF9C
    ORA LCFFF,Y                 ; CF9F
    STA AttrTableCopy,X         ; CFA2
    LDA AttrTableCopy,X         ; CFA5
    STA $0E                     ; CFA8
    LDX VramQueueWrite          ; CFAA
    LDA $01                     ; CFAC
    STA VramQueue,X             ; CFAE
    INX                         ; CFB1
    LDA $00                     ; CFB2
    STA VramQueue,X             ; CFB4
    INX                         ; CFB7
    LDA #$40                    ; CFB8
    STA VramQueue,X             ; CFBA
    INX                         ; CFBD
    LDA $0E                     ; CFBE
    STA VramQueue,X             ; CFC0
    INX                         ; CFC3
    STX VramQueueWrite          ; CFC4
    PLA                         ; CFC6
    TAY                         ; CFC7
    PLA                         ; CFC8
    TAX                         ; CFC9
    INY                         ; CFCA
    INY                         ; CFCB
    CPY $06                     ; CFCC
    BEQ LCFD3                   ; CFCE
    JMP CopyScreenAttribute     ; CFD0
LCFD3:
    LDA $04                     ; CFD3
    CLC                         ; CFD5
    ADC #$40                    ; CFD6
    STA $04                     ; CFD8
    LDA $05                     ; CFDA
    ADC #$00                    ; CFDC
    STA $05                     ; CFDE
    LDA $02                     ; CFE0
    CLC                         ; CFE2
    ADC #$40                    ; CFE3
    STA $02                     ; CFE5
    LDA $03                     ; CFE7
    ADC #$00                    ; CFE9
    STA $03                     ; CFEB
    INX                         ; CFED
    INX                         ; CFEE
    CPX $07                     ; CFEF
    BEQ LCFF6                   ; CFF1
    JMP CopyScreenAttributeRow  ; CFF3
LCFF6:
    PLA                         ; CFF6
    TAX                         ; CFF7
    PLA                         ; CFF8
    TAY                         ; CFF9
    RTS                         ; CFFA
LCFFB:
    .byte $03,$0C,$30,$C0
LCFFF:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD00F:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LD01F:
    RTS                         ; D01F
SpawnMapListObjects:
; when $87 = $80: walks the object list of map $5C (index $0E00), copies 16-byte entries to $0E02 and spawns those whose position equals the camera $8C-$8F (never run in testing)
    LDA MapScrollRequest        ; D020
    CMP #$80                    ; D022
    BNE LD01F                   ; D024
    LDA MapBank                 ; D026
    STA Addr8000Bank            ; D028
    JSR MapRom8000              ; D02A
LD02D:
    LDA MapNumber               ; D02D
    ASL A                       ; D02F
    TAY                         ; D030
    STA $02                     ; D031
    STA $03                     ; D033
    BCC LD03B                   ; D035
    STA $02                     ; D037
    STA $03                     ; D039
LD03B:
    LDY #$04                    ; D03B
    LDA ($02),Y                 ; D03D
    STA $04                     ; D03F
    INY                         ; D041
    LDA ($02),Y                 ; D042
    STA $05                     ; D044
    LDA MapObjectIndex          ; D046
    STA $00                     ; D049
    LDA #$00                    ; D04B
    STA $01                     ; D04D
    ASL $00                     ; D04F
    ROL $01                     ; D051
    ASL $00                     ; D053
    ROL $01                     ; D055
    ASL $00                     ; D057
    ROL $01                     ; D059
    ASL $00                     ; D05B
    ROL $01                     ; D05D
    LDA $04                     ; D05F
    CLC                         ; D061
    ADC $00                     ; D062
    STA $02                     ; D064
    LDA $05                     ; D066
    ADC $01                     ; D068
    STA $03                     ; D06A
    LDY #$00                    ; D06C
    LDA ($02),Y                 ; D06E
    CMP #$FF                    ; D070
    BNE LD075                   ; D072
    RTS                         ; D074
LD075:
    STA SpawnType               ; D075
    INY                         ; D078
    LDA ($02),Y                 ; D079
    STA SpawnAction             ; D07B
    INY                         ; D07E
    LDA ($02),Y                 ; D07F
    STA SpawnAnimSet            ; D081
    INY                         ; D084
    LDA ($02),Y                 ; D085
    STA SpawnAngle              ; D087
    INY                         ; D08A
    LDA ($02),Y                 ; D08B
    STA SpawnY                  ; D08D
    INY                         ; D090
    LDA ($02),Y                 ; D091
    STA SpawnYHi                ; D093
    INY                         ; D096
    LDA ($02),Y                 ; D097
    STA SpawnX                  ; D099
    INY                         ; D09C
    LDA ($02),Y                 ; D09D
    STA SpawnXHi                ; D09F
    INY                         ; D0A2
    LDA ($02),Y                 ; D0A3
    STA SpawnHitClass           ; D0A5
    INY                         ; D0A8
    LDA ($02),Y                 ; D0A9
    STA SpawnFlags              ; D0AB
    INY                         ; D0AE
    LDA ($02),Y                 ; D0AF
    STA SpawnHealth             ; D0B1
    INY                         ; D0B4
    LDA ($02),Y                 ; D0B5
    STA SpawnDamage             ; D0B7
    INY                         ; D0BA
    LDA ($02),Y                 ; D0BB
    STA SpawnProBank            ; D0BD
    INY                         ; D0C0
    LDA ($02),Y                 ; D0C1
    STA SpawnFrameBank          ; D0C3
    INY                         ; D0C6
    LDA ($02),Y                 ; D0C7
    STA SpawnSpriteAttr         ; D0C9
    INY                         ; D0CC
    LDA ($02),Y                 ; D0CD
    STA SpawnByte15             ; D0CF
    LDA SpawnY                  ; D0D2
    SEC                         ; D0D5
    SBC CameraY                 ; D0D6
    LDA SpawnYHi                ; D0D8
    SBC CameraY+1               ; D0DB
    BNE LD0FD                   ; D0DD
    LDA SpawnX                  ; D0DF
    SEC                         ; D0E2
    SBC CameraX                 ; D0E3
    LDA SpawnXHi                ; D0E5
    SBC CameraX+1               ; D0E8
    BNE LD0FD                   ; D0EA
    LDA SpawnHitClass           ; D0EC
    AND #$3F                    ; D0EF
    STA SpawnHitClass           ; D0F1
    JSR SpawnMapObjectByClass   ; D0F4
    INC MapObjectIndex          ; D0F7
    JMP LD02D                   ; D0FA
LD0FD:
    RTS                         ; D0FD
SpawnMapObjectByClass:
; JumpTableA on bits 4-5 of $0E0A: SpawnMapObjectSlots1to7, SpawnMapObjectSlot24 (twice) or SpawnMapObjectSlots8to23 (called by SpawnMapListObjects)
    LDA SpawnHitClass           ; D0FE
    AND #$30                    ; D101
    LSR A                       ; D103
    LSR A                       ; D104
    LSR A                       ; D105
    LSR A                       ; D106
    JSR JumpTableA              ; D107
    .word SpawnMapObjectSlots1to7; D10A
    .word SpawnMapObjectSlot24  ; D10C
    .word SpawnMapObjectSlot24  ; D10E
    .word SpawnMapObjectSlots8to23; D110
SpawnMapObjectSlots1to7:
; $0E0A &= $0F, record at $0E02, EmptyHook, SpawnObjectSlots1to7
    LDA SpawnHitClass           ; D112
    AND #$0F                    ; D115
    STA SpawnHitClass           ; D117
    LDA #$02                    ; D11A
    STA $04                     ; D11C
    LDA #$0E                    ; D11E
    STA $05                     ; D120
    JSR EmptyHook               ; D122
    JSR SpawnObjectSlots1to7    ; D125
    RTS                         ; D128
SpawnMapObjectSlot24:
; $0E0A &= $3F, record at $0E02, EmptyHook, SpawnObjectFromSlot24
    LDA SpawnHitClass           ; D129
    AND #$3F                    ; D12C
    STA SpawnHitClass           ; D12E
    LDA #$02                    ; D131
    STA $04                     ; D133
    LDA #$0E                    ; D135
    STA $05                     ; D137
    JSR EmptyHook               ; D139
    JSR SpawnObjectFromSlot24   ; D13C
    RTS                         ; D13F
SpawnMapObjectSlots8to23:
; $0E0A &= $0F, record at $0E02, EmptyHook, SpawnObjectSlots8to23
    LDA SpawnHitClass           ; D140
    AND #$0F                    ; D143
    STA SpawnHitClass           ; D145
    LDA #$02                    ; D148
    STA $04                     ; D14A
    LDA #$0E                    ; D14C
    STA $05                     ; D14E
    JSR EmptyHook               ; D150
    JSR SpawnObjectSlots8to23   ; D153
    RTS                         ; D156
HitCenterOfX:
    JSR HitCenterYOfX           ; D157
    JSR HitCenterXOfX           ; D15A
    RTS                         ; D15D
HitCenterYOfX:
    LDA ObjHitBottom,X          ; D15E
    CLC                         ; D161
    ADC ObjHitTop,X             ; D162
    LSR A                       ; D165
    STA $0E                     ; D166
    LDA ObjYLo,X                ; D168
    SEC                         ; D16B
    SBC ObjHitTop,X             ; D16C
    STA HitCenterY              ; D16F
    LDA ObjYHi,X                ; D171
    SBC #$00                    ; D174
    STA HitCenterY+1            ; D176
    LDA HitCenterY              ; D178
    CLC                         ; D17A
    ADC $0E                     ; D17B
    STA HitCenterY              ; D17D
    LDA HitCenterY+1            ; D17F
    ADC #$00                    ; D181
    STA HitCenterY+1            ; D183
    RTS                         ; D185
HitCenterXOfX:
    LDA ObjHitRight,X           ; D186
    CLC                         ; D189
    ADC ObjHitLeft,X            ; D18A
    LSR A                       ; D18D
    STA HitHalfWidth            ; D18E
    LDA ObjXLo,X                ; D190
    SEC                         ; D193
    SBC ObjHitLeft,X            ; D194
    STA HitCenterX              ; D197
    LDA ObjXHi,X                ; D199
    SBC #$00                    ; D19C
    STA HitCenterX+1            ; D19E
    LDA HitCenterX              ; D1A0
    CLC                         ; D1A2
    ADC HitHalfWidth            ; D1A3
    STA HitCenterX              ; D1A5
    LDA HitCenterX+1            ; D1A7
    ADC #$00                    ; D1A9
    STA HitCenterX+1            ; D1AB
    RTS                         ; D1AD
HitCenterOfY:
    JSR HitCenterYOfY           ; D1AE
    JSR HitCenterXOfY           ; D1B1
    RTS                         ; D1B4
HitCenterYOfY:
    LDA ObjHitBottom,Y          ; D1B5
    CLC                         ; D1B8
    ADC ObjHitTop,Y             ; D1B9
    LSR A                       ; D1BC
    STA $00                     ; D1BD
    LDA ObjYLo,Y                ; D1BF
    SEC                         ; D1C2
    SBC ObjHitTop,Y             ; D1C3
    STA $06                     ; D1C6
    LDA ObjYHi,Y                ; D1C8
    SBC #$00                    ; D1CB
    STA $07                     ; D1CD
    LDA $06                     ; D1CF
    CLC                         ; D1D1
    ADC $00                     ; D1D2
    STA $06                     ; D1D4
    LDA $07                     ; D1D6
    ADC #$00                    ; D1D8
    STA $07                     ; D1DA
    RTS                         ; D1DC
HitCenterXOfY:
    LDA ObjHitRight,Y           ; D1DD
    CLC                         ; D1E0
    ADC ObjHitLeft,Y            ; D1E1
    LSR A                       ; D1E4
    STA $04                     ; D1E5
    LDA ObjXLo,Y                ; D1E7
    SEC                         ; D1EA
    SBC ObjHitLeft,Y            ; D1EB
    STA $02                     ; D1EE
    LDA ObjXHi,Y                ; D1F0
    SBC #$00                    ; D1F3
    STA $03                     ; D1F5
    LDA $02                     ; D1F7
    CLC                         ; D1F9
    ADC $04                     ; D1FA
    STA $02                     ; D1FC
    LDA $03                     ; D1FE
    ADC #$00                    ; D200
    STA $03                     ; D202
    RTS                         ; D204
TestHitOverlap:
    LDA $0E                     ; D205
    CLC                         ; D207
    ADC $00                     ; D208
    STA $00                     ; D20A
    LDA HitHalfWidth            ; D20C
    CLC                         ; D20E
    ADC $04                     ; D20F
    STA $04                     ; D211
    LDA HitCenterY              ; D213
    SEC                         ; D215
    SBC $06                     ; D216
    STA $06                     ; D218
    LDA HitCenterY+1            ; D21A
    SBC $07                     ; D21C
    STA $07                     ; D21E
    BPL LD233                   ; D220
    LDA $06                     ; D222
    EOR #$FF                    ; D224
    CLC                         ; D226
    ADC #$01                    ; D227
    STA $06                     ; D229
    LDA $07                     ; D22B
    EOR #$FF                    ; D22D
    ADC #$00                    ; D22F
    STA $07                     ; D231
LD233:
    LDA HitCenterX              ; D233
    SEC                         ; D235
    SBC $02                     ; D236
    STA $02                     ; D238
    LDA HitCenterX+1            ; D23A
    SBC $03                     ; D23C
    STA $03                     ; D23E
    BPL LD253                   ; D240
    LDA $02                     ; D242
    EOR #$FF                    ; D244
    CLC                         ; D246
    ADC #$01                    ; D247
    STA $02                     ; D249
    LDA $03                     ; D24B
    EOR #$FF                    ; D24D
    ADC #$00                    ; D24F
    STA $03                     ; D251
LD253:
    LDA $07                     ; D253
    BNE LD266                   ; D255
    LDA $03                     ; D257
    BNE LD266                   ; D259
    LDA $00                     ; D25B
    CMP $06                     ; D25D
    BCC LD267                   ; D25F
    LDA $04                     ; D261
    CMP $02                     ; D263
    RTS                         ; D265
LD266:
    CLC                         ; D266
LD267:
    RTS                         ; D267
RecordHit:
; 24-slot RecordHit: partner + bit 6 into $0AD0 of both objects, damage $0AA0 subtracted from HP $0A88
    TXA                         ; D268
    ORA #$40                    ; D269
    STA ObjHitBy,Y              ; D26B
    TYA                         ; D26E
    ORA #$40                    ; D26F
    STA ObjHitBy,X              ; D271
    LDA ObjHealth,X             ; D274
    CMP #$FF                    ; D277
    BEQ LD286                   ; D279
    SEC                         ; D27B
    SBC ObjDamage,Y             ; D27C
    BCS LD283                   ; D27F
    LDA #$00                    ; D281
LD283:
    STA ObjHealth,X             ; D283
LD286:
    LDA ObjHealth,Y             ; D286
    CMP #$FF                    ; D289
    BEQ LD298                   ; D28B
    SEC                         ; D28D
    SBC ObjDamage,X             ; D28E
    BCS LD295                   ; D291
    LDA #$00                    ; D293
LD295:
    STA ObjHealth,Y             ; D295
LD298:
    RTS                         ; D298
    .byte $A2,$00,$BD,$B8,$0A,$29,$0F,$F0,$23,$20,$57,$D1,$A0,$18,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$B8,$0A,$29,$0F,$F0,$0B,$20,$AE,$D1,$20
    .byte $05,$D2,$90,$03,$20,$68,$D2,$C8,$C0,$18,$D0,$E2,$E8,$E0,$01,$D0
    .byte $D1,$60
CheckHitsSlot0vs1to7:
; object 0 (if it has a hit class) against objects 1-7 on alternate frames: HitCenterOfX/Y, TestHitOverlap, RecordHit
    LDX #$00                    ; D2CB
LD2CD:
    LDA ObjHitClass,X           ; D2CD
    AND #$0F                    ; D2D0
    BEQ LD316                   ; D2D2
    LDA ObjXLo,X                ; D2D4
    PHA                         ; D2D7
    LDA ObjXHi,X                ; D2D8
    PHA                         ; D2DB
    LDA GameProgram             ; D2DC
    AND #$0F                    ; D2DF
    CMP #$00                    ; D2E1
    BNE LD2EB                   ; D2E3
    ASL ObjXLo,X                ; D2E5
    ROL ObjXHi,X                ; D2E8
LD2EB:
    JSR HitCenterOfX            ; D2EB
    PLA                         ; D2EE
    STA ObjXHi,X                ; D2EF
    PLA                         ; D2F2
    STA ObjXLo,X                ; D2F3
    LDY #$01                    ; D2F6
LD2F8:
    TYA                         ; D2F8
    EOR FrameCounter            ; D2F9
    AND #$01                    ; D2FB
    BNE LD311                   ; D2FD
    LDA ObjHitClass,Y           ; D2FF
    AND #$0F                    ; D302
    BEQ LD311                   ; D304
    JSR HitCenterOfY            ; D306
    JSR TestHitOverlap          ; D309
    BCC LD311                   ; D30C
    JSR RecordHit               ; D30E
LD311:
    INY                         ; D311
    CPY #$08                    ; D312
    BNE LD2F8                   ; D314
LD316:
    INX                         ; D316
    CPX #$01                    ; D317
    BNE LD2CD                   ; D319
    RTS                         ; D31B
    .byte $A2,$00,$BD,$B8,$0A,$29,$0F,$F0,$23,$20,$57,$D1,$A0,$08,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$B8,$0A,$29,$0F,$F0,$0B,$20,$AE,$D1,$20
    .byte $05,$D2,$90,$03,$20,$68,$D2,$C8,$C0,$18,$D0,$E2,$E8,$E0,$01,$D0
    .byte $D1,$60
    LDX #$01                    ; D34E
LD350:
    LDA ObjHitClass,X           ; D350
    AND #$0F                    ; D353
    BEQ LD37A                   ; D355
    JSR HitCenterOfX            ; D357
    LDY #$18                    ; D35A
LD35C:
    TYA                         ; D35C
    EOR FrameCounter            ; D35D
    AND #$01                    ; D35F
    BNE LD375                   ; D361
    LDA ObjHitClass,Y           ; D363
    AND #$0F                    ; D366
    BEQ LD375                   ; D368
    JSR HitCenterOfY            ; D36A
    JSR TestHitOverlap          ; D36D
    BCC LD375                   ; D370
    JSR RecordHit               ; D372
LD375:
    INY                         ; D375
    CPY #$18                    ; D376
    BNE LD35C                   ; D378
LD37A:
    INX                         ; D37A
    CPX #$08                    ; D37B
    BNE LD350                   ; D37D
    RTS                         ; D37F
CheckHitsSlots1to7vs8to23:
; objects 1-7 against objects 8-23, same test
    LDX #$01                    ; D380
LD382:
    LDA ObjHitClass,X           ; D382
    AND #$0F                    ; D385
    BEQ LD3AC                   ; D387
    JSR HitCenterOfX            ; D389
    LDY #$08                    ; D38C
LD38E:
    TYA                         ; D38E
    EOR FrameCounter            ; D38F
    AND #$01                    ; D391
    BNE LD3A7                   ; D393
    LDA ObjHitClass,Y           ; D395
    AND #$0F                    ; D398
    BEQ LD3A7                   ; D39A
    JSR HitCenterOfY            ; D39C
    JSR TestHitOverlap          ; D39F
    BCC LD3A7                   ; D3A2
    JSR RecordHit               ; D3A4
LD3A7:
    INY                         ; D3A7
    CPY #$18                    ; D3A8
    BNE LD38E                   ; D3AA
LD3AC:
    INX                         ; D3AC
    CPX #$08                    ; D3AD
    BNE LD382                   ; D3AF
    RTS                         ; D3B1
    .byte $A2,$00,$BD,$B8,$0A,$29,$0F,$F0,$2E,$A9,$FF,$9D,$D0,$0D,$20,$57
    .byte $D1,$A0,$18,$B9,$B8,$0A,$29,$0F,$F0,$18,$A9,$FF,$99,$D0,$0D,$20
    .byte $AE,$D1,$20,$05,$D2,$90,$0B,$20,$68,$D2,$98,$9D,$D0,$0D,$8A,$99
    .byte $D0,$0D,$C8,$C0,$18,$D0,$DC,$E8,$E0,$01,$D0,$C6,$60
ClearHitFlags:
; clears bit 6 of $0AD0 for all 24 objects
    LDX #$00                    ; D3EF
LD3F1:
    LDA ObjHitBy,X              ; D3F1
    AND #$40                    ; D3F4
    BEQ LD400                   ; D3F6
    LDA ObjHitBy,X              ; D3F8
    AND #$BF                    ; D3FB
    STA ObjHitBy,X              ; D3FD
LD400:
    INX                         ; D400
    CPX #$18                    ; D401
    BNE LD3F1                   ; D403
    RTS                         ; D405
SilenceSquare1:
    LDA #$30                    ; D406
    STA SQ1_VOL                 ; D408
    STA Sq1RegCopy              ; D40B
    LDA #$7F                    ; D40E
    STA SQ1_SWEEP               ; D410
    STA Sq1RegCopy+1            ; D413
    LDA #$00                    ; D416
    STA SQ1_LO                  ; D418
    STA Sq1RegCopy+2            ; D41B
    LDA #$00                    ; D41E
    STA SQ1_HI                  ; D420
    STA Sq1RegCopy+3            ; D423
    RTS                         ; D426
    .byte $AD,$50,$05,$8D,$4F,$05,$A2,$00,$BD,$B0,$09,$49,$FF,$18,$69,$01
    .byte $85,$01,$BD,$98,$09,$49,$FF,$69,$00,$85,$00
    LSR $01                     ; D442
    ROR $00                     ; D444
    LSR $01                     ; D446
    ROR $00                     ; D448
    LSR $01                     ; D44A
    ROR $00                     ; D44C
    LDA $00                     ; D44E
    STA Div8ResultLo            ; D450
    RTS                         ; D453
    .incbin "baserom.bin", $0FD454, $0563   ; 0% read by CPU
AddDecimalDigits:
; adds the digits $06/$07/$02/$03 to $00/$01/$04/$05 with a carry at 10
    LDA $00                     ; D9B7
    CLC                         ; D9B9
    ADC $06                     ; D9BA
    CMP #$0A                    ; D9BC
    BCC LD9C5                   ; D9BE
    INC $01                     ; D9C0
    SEC                         ; D9C2
    SBC #$0A                    ; D9C3
LD9C5:
    STA $00                     ; D9C5
    LDA $01                     ; D9C7
    CLC                         ; D9C9
    ADC $07                     ; D9CA
    CMP #$0A                    ; D9CC
    BCC LD9D5                   ; D9CE
    INC $04                     ; D9D0
    SEC                         ; D9D2
    SBC #$0A                    ; D9D3
LD9D5:
    STA $01                     ; D9D5
    LDA $04                     ; D9D7
    CLC                         ; D9D9
    ADC $02                     ; D9DA
    CMP #$0A                    ; D9DC
    BCC LD9E5                   ; D9DE
    INC $05                     ; D9E0
    SEC                         ; D9E2
    SBC #$0A                    ; D9E3
LD9E5:
    STA $04                     ; D9E5
    LDA $05                     ; D9E7
    CLC                         ; D9E9
    ADC $03                     ; D9EA
    CMP #$0A                    ; D9EC
    BCC LD9FB                   ; D9EE
    LDA #$09                    ; D9F0
    STA $00                     ; D9F2
    STA $01                     ; D9F4
    STA $04                     ; D9F6
    STA $05                     ; D9F8
    RTS                         ; D9FA
LD9FB:
    STA $05                     ; D9FB
    RTS                         ; D9FD
RandomBelow:
; $00 = a value below $00 from RandomNext (repeated subtraction)
    JSR RandomNext              ; D9FE
    LDA RandomSeed              ; DA01
    STA $01                     ; DA03
LDA05:
    LDA $01                     ; DA05
    SEC                         ; DA07
    SBC $00                     ; DA08
    STA $01                     ; DA0A
    CMP $00                     ; DA0C
    BCS LDA05                   ; DA0E
    STA $00                     ; DA10
    RTS                         ; DA12
    .incbin "baserom.bin", $0FDA13, $05ED   ; 0% read by CPU
