; Target Shoot -- bank $197, file $32E000-$32FFFF, CPU $E000-$FFFF
; code 3883 bytes, CPU data 1582, graphics 0, untouched 3766
.segment "BANK_197"

    .byte $0E
LE001:
    .addr LE043                 ; E001
    .addr LE09B                 ; E003
    .addr LE0F3                 ; E005
    .addr LE14B                 ; E007
    .addr LE1BF                 ; E009
    .addr LE1E3                 ; E00B
    .addr LE207                 ; E00D
    .addr LE21F                 ; E00F
    .addr LE237                 ; E011
    .addr LE24F                 ; E013
    .addr LE26B                 ; E015
    .addr LE28B                 ; E017
    .addr LE2BF                 ; E019
    .addr LE2F3                 ; E01B
    .addr LE327                 ; E01D
    .addr LE37F                 ; E01F
    .addr LE3BB                 ; E021
    .addr LE3EF                 ; E023
    .addr LE423                 ; E025
    .addr LE477                 ; E027
    .addr LE48F                 ; E029
    .addr LE4A7                 ; E02B
    .addr LE4BF                 ; E02D
    .addr LE4D7                 ; E02F
    .addr LE4EF                 ; E031
    .addr LE507                 ; E033
    .addr LE51F                 ; E035
    .addr LE537                 ; E037
    .addr LE54F                 ; E039
    .addr LE5A7                 ; E03B
    .addr LE603                 ; E03D
    .addr LE647                 ; E03F
    .addr LE6A3                 ; E041
LE043:
    .byte $00,$00
    .addr LE17F                 ; E045
    .addr LE18F                 ; E047
    .addr LE19F                 ; E049
    .addr LE1AF                 ; E04B
    .byte $18,$14,$18,$14,$18,$14,$18,$14,$2D,$11,$F0,$F4,$00,$00,$F0,$FC
    .byte $01,$00,$F8,$EC,$02,$00,$F8,$F4,$03,$00,$F8,$FC,$04,$03,$F8,$04
    .byte $05,$00,$00,$EC,$06,$00,$00,$F4,$07,$03,$00,$FC,$08,$03,$08,$EC
    .byte $09,$01,$08,$F4,$0A,$02,$08,$FC,$0B,$01,$08,$04,$0C,$00,$10,$EC
    .byte $0D,$01,$10,$F4,$0E,$01,$10,$FC,$0F,$01,$10,$04,$10,$00
LE09B:
    .byte $00,$00
    .addr LE17F                 ; E09D
    .addr LE18F                 ; E09F
    .addr LE19F                 ; E0A1
    .addr LE1AF                 ; E0A3
    .byte $18,$14,$18,$14,$18,$14,$18,$14,$2D,$11,$F0,$F4,$00,$00,$F0,$FC
    .byte $01,$00,$F8,$EC,$02,$00,$F8,$F4,$11,$00,$F8,$FC,$12,$03,$F8,$04
    .byte $05,$00,$00,$EC,$06,$00,$00,$F4,$13,$03,$00,$FC,$14,$03,$08,$EC
    .byte $09,$01,$08,$F4,$0A,$02,$08,$FC,$0B,$01,$08,$04,$0C,$00,$10,$EC
    .byte $0D,$01,$10,$F4,$0E,$01,$10,$FC,$0F,$01,$10,$04,$10,$00
LE0F3:
    .byte $00,$00
    .addr LE17F                 ; E0F5
    .addr LE18F                 ; E0F7
    .byte $00,$00,$00,$00,$18,$14,$18,$14
LE101:
    .byte $18
LE102:
    .byte $14,$18,$14,$2D,$11,$F0,$EC,$15,$00,$F0,$F4,$16,$00,$F0,$FC,$17
    .byte $00,$F8,$EC,$18,$00,$F8,$F4,$19,$00,$F8,$FC,$1A,$00,$00,$EC,$1B
    .byte $00,$00,$F4,$1C,$00,$00,$FC,$1D,$00,$08,$EC,$1E,$01,$08,$F4,$1F
    .byte $01,$08,$FC,$20,$01,$08,$04,$0C,$00,$10,$EC,$21,$01,$10,$F4,$22
    .byte $01,$10,$FC,$23,$01,$10,$04,$24,$01
LE14B:
    .byte $00,$00
    .addr LE17F                 ; E14D
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$2D,$08
    .byte $F8,$F0,$25,$00,$F8,$F8,$26,$00,$F8,$00,$27,$00,$F8,$08,$28,$00
    .byte $00,$F0,$29,$00,$00,$F8,$2A,$00,$00,$00,$2B,$00,$00,$08,$2C,$00
LE17F:
; data region $32E17F-$32E17F (unused): byte +0 of the sprite palette at $E17F (colour 0): SetObjectPalettes copies 15 bytes from pointer+1, so no code reads it
    .byte $29,$20,$11,$0E,$04,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29
LE18F:
; data region $32E18F-$32E18F (unused): byte +0 of the sprite palette at $E18F, which SetObjectPalettes skips (it copies from pointer+1)
    .byte $29,$20,$26,$0E,$06,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29
LE19F:
; data region $32E19F-$32E19F (unused): byte +0 of the sprite palette at $E19F, which SetObjectPalettes skips (it copies from pointer+1)
    .byte $29,$37,$26,$0E,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29
LE1AF:
; data region $32E1AF-$32E1AF (unused): byte +0 of the sprite palette at $E1AF, which SetObjectPalettes skips (it copies from pointer+1)
    .byte $29,$20,$37,$0E,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29
LE1BF:
    .byte $40,$00,$00,$00
    .addr LE34F                 ; E1C3
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$04,$F8,$F8
    .byte $00,$01,$F8,$00,$00,$41,$00,$F8,$00,$81,$00,$00,$00,$C1
LE1E3:
    .byte $40,$00
    .addr LE33F                 ; E1E5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$04
    .byte $F8,$F8,$01,$00,$F8,$00,$01,$40,$00,$F8,$01,$80,$00,$00,$01,$C0
LE207:
    .byte $40,$00
    .addr LE33F                 ; E209
    .byte $00,$00,$00,$00,$00,$00,$02,$02,$04,$04,$03,$03,$05,$05,$0C,$01
    .byte $FD,$FD,$02,$00
LE21F:
    .byte $40,$00
    .addr LE33F                 ; E221
    .byte $00,$00,$00,$00,$00,$00,$02,$02,$04,$04,$03,$03,$05,$05,$0C,$01
    .byte $FD,$FD,$03,$00
LE237:
    .byte $40,$00
    .addr LE33F                 ; E239
    .byte $00,$00,$00,$00,$00,$00,$02,$02,$04,$04,$03,$03,$05,$05,$0C,$01
    .byte $FD,$FD,$04,$00
LE24F:
    .byte $40,$00
    .addr LE33F                 ; E251
    .byte $00,$00,$00,$00,$00,$00,$04,$08,$04,$08,$04,$08,$04,$08,$0C,$02
    .byte $FC,$F8,$05,$00,$FC,$00,$06,$00
LE26B:
    .byte $40,$00
    .addr LE33F                 ; E26D
    .byte $00,$00,$00,$00,$00,$00,$04,$0C,$04,$0C,$04,$0C,$04,$0C,$0C,$03
    .byte $FC,$F4,$07,$00,$FC,$FC,$08,$00,$FC,$04,$06,$00
LE28B:
    .byte $40,$00
    .addr LE33F                 ; E28D
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10,$0C,$08
    .byte $F0,$F0,$09,$00,$F0,$08,$09,$40,$F8,$F8,$09,$00,$F8,$00,$0A,$00
    .byte $00,$F8,$09,$40,$00,$00,$0A,$40,$08,$F0,$0A,$00,$08,$08,$09,$00
LE2BF:
; data region $32E2BF-$32E2D1 (unused): header (+0..+$12) of frame record $E2BF (frame 12 of the table at $E001): DrawOneObject reads a header only when ObjHitClass bit 7 is set, which EVTActFun does for objects with ObjSpriteAttr bit 3 (all spawns here: $0A/$2A/$4A/$6A/$89) only on the first frame after a conversion (ObjFrame $FF); frame 12 is only the second entry of the type 9 list $0B,$0C,$0D at $A387, so its header is never read (its sprites are)
    .byte $40,$00
    .addr LE33F                 ; E2C1
    .byte $00,$00,$00,$00,$00,$00,$18,$18,$18,$18,$18,$18,$18,$18,$0C,$08
    .byte $E8,$E8,$09,$00,$E8,$10,$0A,$00,$F0,$F0,$0A,$40,$F0,$08,$09,$40
    .byte $08,$F0,$0A,$00,$08,$08,$09,$00,$10,$E8,$0A,$00,$10,$10,$09,$00
LE2F3:
; data region $32E2F3-$32E2FF (unused): header bytes +0..+$0C of frame record $E2F3 (frame 13, the third entry of type 9's list $0B,$0C,$0D): never the first frame of a list, so DrawOneObject never reads its header (see $E2BF)
    .byte $40,$00
    .addr LE33F                 ; E2F5
    .byte $00,$00,$00,$00,$00,$00,$20,$20,$20,$20,$20,$20,$20,$20,$0C,$08
    .byte $E0,$E0,$0A,$40,$E0,$18,$0A,$00,$E8,$E8,$09,$00,$E8,$10,$0A,$00
    .byte $10,$E8,$0A,$00,$10,$10,$09,$00,$18,$E0,$09,$40,$18,$18,$0A,$40
LE327:
    .byte $40,$00
    .addr LE33F                 ; E329
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$0C,$01
    .byte $FC,$FC,$0B,$00
LE33F:
; data region $32E33F-$32E33F (unused): byte +0 of the sprite palette at $E33F, which SetObjectPalettes skips (it copies from pointer+1)
    .byte $29,$20,$11,$0E,$04,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29
LE34F:
; data region $32E34F-$32E34F (unused): byte +0 of the sprite palette at $E34F, which SetObjectPalettes skips (it copies from pointer+1)
    .byte $29,$20,$26,$0E,$06,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29
; data region $32E35F-$32E37E (unused): palette blocks for slots 2 and 3 of frames 4-14 (slot 0 $E33F, slot 1 $E34F), which no header points at (their slot 2/3 pointers are 0): $04 filler, the last four bytes $20; ends at frame record $E37F
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$20,$20,$20,$20
LE37F:
; data region $32E37F-$32E390 (table): frame record $E37F (frame 15, the first frame of object type $14's list) header +0..+$11 (CHR word for SetObjectChrBanks, palette pointers for SetObjectPalettes, hitbox for SetObjectHitbox), read by DrawOneObject ($FA1A) when the object's first frame is drawn
    .byte $80,$00,$00,$00
    .addr LE577                 ; E383
    .byte $00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14
; data region $32E391-$32E391 (unused): byte +$12 of frame record $E37F, the last header byte, which no code reads (DrawOneObject reads +0..+$11, DrawObjectSprites starts at +$13)
    .byte $2F
; data region $32E392-$32E3BA (sprite): bank 197 (mapped at $E000): frame 15 (pointer $E37F in the 33-word table at $E001, read by $FA2B/$FA30 and $FCC7/$FCCC before JSR DrawSpriteRecord $FBA7): sprite count at +$13 and 10 four-byte sprite entries
    .byte $0A,$F8,$EC,$00,$01,$F8,$F4,$01,$01,$F8,$FC,$02,$01,$F8,$04,$03
    .byte $01,$F8,$0C,$04,$01,$00,$EC,$05,$01,$00,$F4,$06,$01,$00,$FC,$07
    .byte $01,$00,$04,$08,$01,$00,$0C,$09,$01
LE3BB:
    .byte $80,$00,$00,$00
    .addr LE577                 ; E3BF
    .byte $00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$2F,$08,$F8,$F0
    .byte $0A,$01,$F8,$F8,$0B,$01,$F8,$00,$0C,$01,$F8,$08,$0D,$01,$00,$F0
    .byte $0E,$01,$00,$F8,$0F,$01,$00,$00,$10,$01,$00,$08,$11,$01
LE3EF:
    .byte $80,$00,$00,$00
    .addr LE577                 ; E3F3
    .byte $00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$2F,$08,$F8,$F0
    .byte $12,$01,$F8,$F8,$13,$01,$F8,$00,$14,$01,$F8,$08,$15,$01,$00,$F0
    .byte $16,$01,$00,$F8,$17,$01,$00,$00,$18,$01,$00,$08,$19,$01
LE423:
    .byte $80,$00,$00,$00
    .addr LE577                 ; E427
    .addr LE587                 ; E429
    .byte $00,$00,$00,$00,$10,$48,$00,$00,$10,$48,$2F,$10,$00,$00,$1A,$02
    .byte $00,$08,$1B,$02,$00,$10,$1C,$02,$00,$18,$1D,$02,$00,$28,$1B,$02
    .byte $00,$30,$1E,$02,$00,$38,$1D,$02,$00,$40,$1F,$02,$08,$00,$20,$02
    .byte $08,$08,$21,$02,$08,$10,$22,$02,$08,$18,$23,$02,$08,$28,$20,$02
    .byte $08,$30,$24,$02,$08,$38,$23,$02,$08,$40,$25,$02
LE477:
    .byte $80,$00,$00,$00
    .addr LE577                 ; E47B
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$2F,$01,$FC,$FC
    .byte $26,$01
LE48F:
    .byte $80,$00,$00,$00
    .addr LE577                 ; E493
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$2F,$01,$FC,$FC
    .byte $27,$01
LE4A7:
; data region $32E4A7-$32E4B8 (table): frame record $E4A7 (frame 21, digit 2, the frame of the digit object's action 2) header +0..+$11 (CHR word for SetObjectChrBanks, palette pointers for SetObjectPalettes, hitbox for SetObjectHitbox), read by DrawOneObject ($FA1A) when the object's first frame is drawn
    .byte $80,$00,$00,$00
    .addr LE577                 ; E4AB
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $32E4B9-$32E4B9 (unused): byte +$12 of frame record $E4A7, which no code reads (see $E391)
    .byte $2F,$01,$FC,$FC,$28,$01
LE4BF:
; data region $32E4BF-$32E4D0 (table): frame record $E4BF (frame 22, digit 3) header +0..+$11 (CHR word for SetObjectChrBanks, palette pointers for SetObjectPalettes, hitbox for SetObjectHitbox), read by DrawOneObject ($FA1A) when the object's first frame is drawn
    .byte $80,$00,$00,$00
    .addr LE577                 ; E4C3
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $32E4D1-$32E4D1 (unused): byte +$12 of frame record $E4BF, which no code reads (see $E391)
    .byte $2F,$01,$FC,$FC,$29,$01
LE4D7:
    .byte $80,$00,$00,$00
    .addr LE577                 ; E4DB
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$2F,$01,$FC,$FC
    .byte $2A,$01
LE4EF:
; data region $32E4EF-$32E4FF (table): frame record $E4EF (frame 24, digit 5) header +0..+$10 (CHR word, palette pointers, hitbox), read by DrawOneObject ($FA1A) when a digit object shows 5
    .byte $80,$00,$00,$00
    .addr LE577                 ; E4F3
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$2F,$01,$FC,$FC
    .byte $2B,$01
LE507:
; data region $32E507-$32E518 (table): frame record $E507 (frame 25, digit 6) header +0..+$11 (CHR word for SetObjectChrBanks, palette pointers for SetObjectPalettes, hitbox for SetObjectHitbox), read by DrawOneObject ($FA1A) when the object's first frame is drawn
    .byte $80,$00,$00,$00
    .addr LE577                 ; E50B
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $32E519-$32E519 (unused): byte +$12 of frame record $E507, which no code reads (see $E391)
    .byte $2F,$01,$FC,$FC,$2C,$01
LE51F:
; data region $32E51F-$32E530 (table): frame record $E51F (frame 26, digit 7) header +0..+$11 (CHR word for SetObjectChrBanks, palette pointers for SetObjectPalettes, hitbox for SetObjectHitbox), read by DrawOneObject ($FA1A) when the object's first frame is drawn
    .byte $80,$00,$00,$00
    .addr LE577                 ; E523
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $32E531-$32E531 (unused): byte +$12 of frame record $E51F, which no code reads (see $E391)
    .byte $2F,$01,$FC,$FC,$2D,$01
LE537:
; data region $32E537-$32E548 (table): frame record $E537 (frame 27, digit 8) header +0..+$11 (CHR word for SetObjectChrBanks, palette pointers for SetObjectPalettes, hitbox for SetObjectHitbox), read by DrawOneObject ($FA1A) when the object's first frame is drawn
    .byte $80,$00,$00,$00
    .addr LE577                 ; E53B
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $32E549-$32E549 (unused): byte +$12 of frame record $E537, which no code reads (see $E391)
    .byte $2F,$01,$FC,$FC,$2E,$01
LE54F:
; data region $32E54F-$32E560 (table): frame record $E54F (frame 28, digit 9) header +0..+$11 (CHR word for SetObjectChrBanks, palette pointers for SetObjectPalettes, hitbox for SetObjectHitbox), read by DrawOneObject ($FA1A) when the object's first frame is drawn
    .byte $80,$00,$00,$00
    .addr LE577                 ; E553
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $32E561-$32E561 (unused): byte +$12 of frame record $E54F, which no code reads (see $E391)
    .byte $2F,$01,$FC,$FC,$2C,$C1
; data region $32E567-$32E576 (unused): $04 palette block for slot 0 of frames 15-28 (slot 1 $E577, slot 2 $E587 for frame 18), which no header points at (their slot 0 pointers are 0)
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
LE577:
    .byte $29,$20,$26,$0E,$06,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29
LE587:
; data region $32E587-$32E587 (unused): byte +0 of the sprite palette at $E587, which SetObjectPalettes skips (it copies from pointer+1)
    .byte $29,$01,$21,$20,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29
; data region $32E597-$32E5A6 (unused): $04 palette block for slot 3 of frames 15-28, which no header points at (slot 3 pointers are 0); ends at frame record $E5A7
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
LE5A7:
    .byte $C0,$00
    .addr LE6DF                 ; E5A9
    .addr LE6EF                 ; E5AB
    .addr LE6FF                 ; E5AD
    .addr LE70F                 ; E5AF
    .byte $18,$14,$18,$14,$18,$14,$18,$14,$28,$12,$E8,$0C,$00,$00,$F0,$04
    .byte $01,$00,$F8,$EC,$02,$00,$F8,$F4,$03,$00,$F8,$FC,$04,$00,$F8,$04
    .byte $05,$02,$00,$EC,$06,$00,$00,$F4,$07,$00,$00,$FC,$08,$03,$00,$04
    .byte $09,$03,$08,$EC,$0A,$01,$08,$F4,$0B,$01,$08,$FC,$0C,$01,$08,$04
    .byte $0D,$00,$10,$EC,$0E,$00,$10,$F4,$0F,$01,$10,$FC,$10,$01,$10,$04
    .byte $11,$00
LE603:
    .byte $C0,$00
    .addr LE6DF                 ; E605
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$30,$00,$00,$10,$30,$28,$0C
    .byte $00,$00,$12,$00,$00,$08,$13,$00,$00,$10,$14,$00,$00,$18,$15,$00
    .byte $00,$20,$16,$00,$00,$28,$17,$00,$08,$00,$18,$00,$08,$08,$19,$00
    .byte $08,$10,$1A,$00,$08,$18,$1B,$00,$08,$20,$1C,$00,$08,$28,$1D,$00
LE647:
    .byte $C0,$00
    .addr LE6DF                 ; E649
    .addr LE6EF                 ; E64B
    .addr LE6FF                 ; E64D
    .addr LE70F                 ; E64F
    .byte $18,$14,$18,$14,$18,$14,$18,$14,$28,$12,$E8,$EC,$00,$40,$F0,$F4
    .byte $01,$40,$F8,$F4,$05,$42,$F8,$FC,$04,$40,$F8,$04,$03,$40,$F8,$0C
    .byte $02,$40,$00,$F4,$09,$43,$00,$FC,$08,$43,$00,$04,$07,$40,$00,$0C
    .byte $06,$40,$08,$F4,$0D,$40,$08,$FC,$0C,$41,$08,$04,$0B,$41,$08,$0C
    .byte $0A,$41,$10,$F4,$11,$40,$10,$FC,$10,$41,$10,$04,$0F,$41,$10,$0C
    .byte $0E,$40
LE6A3:
    .byte $C0,$00
    .addr LE6DF                 ; E6A5
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$28,$0A
    .byte $F8,$EC,$1E,$00,$F8,$F4,$1F,$00,$F8,$FC,$20,$00,$F8,$04,$21,$00
    .byte $F8,$0C,$22,$00,$00,$EC,$23,$00,$00,$F4,$24,$00,$00,$FC,$25,$00
    .byte $00,$04,$26,$00,$00,$0C,$27,$00
LE6DF:
; data region $32E6DF-$32E6DF (unused): byte +0 of the sprite palette at $E6DF, which SetObjectPalettes skips (it copies from pointer+1)
    .byte $29,$20,$11,$0E,$04,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29
LE6EF:
; data region $32E6EF-$32E6EF (unused): byte +0 of the sprite palette at $E6EF, which SetObjectPalettes skips (it copies from pointer+1)
    .byte $29,$20,$26,$0E,$06,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29
LE6FF:
; data region $32E6FF-$32E6FF (unused): byte +0 of the sprite palette at $E6FF, which SetObjectPalettes skips (it copies from pointer+1)
    .byte $29,$37,$26,$0E,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29
LE70F:
; data region $32E70F-$32E70F (unused): byte +0 of the sprite palette at $E70F, which SetObjectPalettes skips (it copies from pointer+1)
    .byte $29,$20,$37,$0E,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29
LE71F:
    .byte $00
LE720:
    .byte $00
LE721:
    .byte $00
LE722:
    .byte $00
LE723:
    .byte $00
LE724:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; E725
    CLD                         ; E727
    SEI                         ; E728
    LDX #$FF                    ; E729
    TXS                         ; E72B
    LDA #$00                    ; E72C
    STA PPUCTRL                 ; E72E
    STA PPUMASK                 ; E731
    STA PPUSCROLL               ; E734
    STA PPUSCROLL               ; E737
    STA VT_TIMER_IRQOFF         ; E73A
    LDA #$00                    ; E73D
    STA SND_CHN                 ; E73F
    LDA #$C0                    ; E742
    STA JOY2                    ; E744
LE747:
    LDA PPUSTATUS               ; E747
    BMI LE747                   ; E74A
LE74C:
    LDA PPUSTATUS               ; E74C
    BPL LE74C                   ; E74F
    LDA #$3F                    ; E751
    STA PPUADDR                 ; E753
    LDA #$00                    ; E756
    STA PPUADDR                 ; E758
    LDX #$00                    ; E75B
LE75D:
    LDA #$0E                    ; E75D
    STA PPUDATA                 ; E75F
    INX                         ; E762
    BNE LE75D                   ; E763
    TYA                         ; E765
    PHA                         ; E766
    LDA LE71F,Y                 ; E767
    PHA                         ; E76A
    LDA LE720,Y                 ; E76B
    PHA                         ; E76E
    LDA LE721,Y                 ; E76F
    PHA                         ; E772
    LDA LE722,Y                 ; E773
    PHA                         ; E776
    LDA LE723,Y                 ; E777
    PHA                         ; E77A
    LDA LE724,Y                 ; E77B
    PHA                         ; E77E
    LDX #$00                    ; E77F
LE781:
    LDA LE793,X                 ; E781
    STA ReturnStub,X            ; E784
    INX                         ; E787
    TXA                         ; E788
    CLC                         ; E789
    ADC #$93                    ; E78A
    CMP #$BF                    ; E78C
    BNE LE781                   ; E78E
    JMP ReturnStub              ; E790
LE793:
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF
RandomNext:
    LDA RandomSeed              ; E7BF
    ASL A                       ; E7C1
    ASL A                       ; E7C2
    STA $0F                     ; E7C3
    ASL A                       ; E7C5
    ASL A                       ; E7C6
    CLC                         ; E7C7
    ADC $0F                     ; E7C8
    SEC                         ; E7CA
    ADC RandomSeed              ; E7CB
    STA RandomSeed              ; E7CD
    RTS                         ; E7CF
CopyMemory:
    LDY #$00                    ; E7D0
LE7D2:
    LDA ($04),Y                 ; E7D2
    STA ($02),Y                 ; E7D4
    LDA $04                     ; E7D6
    CLC                         ; E7D8
    ADC #$01                    ; E7D9
    STA $04                     ; E7DB
    LDA $05                     ; E7DD
    ADC #$00                    ; E7DF
    STA $05                     ; E7E1
    LDA $02                     ; E7E3
    CLC                         ; E7E5
    ADC #$01                    ; E7E6
    STA $02                     ; E7E8
    LDA $03                     ; E7EA
    ADC #$00                    ; E7EC
    STA $03                     ; E7EE
    LDA $06                     ; E7F0
    SEC                         ; E7F2
    SBC #$01                    ; E7F3
    STA $06                     ; E7F5
    LDA $07                     ; E7F7
    SBC #$00                    ; E7F9
    STA $07                     ; E7FB
    LDA $06                     ; E7FD
    ORA $07                     ; E7FF
    BNE LE7D2                   ; E801
    RTS                         ; E803
FillMemory:
    LDY #$00                    ; E804
LE806:
    LDA $00                     ; E806
    STA ($02),Y                 ; E808
    LDA $02                     ; E80A
    CLC                         ; E80C
    ADC #$01                    ; E80D
    STA $02                     ; E80F
    LDA $03                     ; E811
    ADC #$00                    ; E813
    STA $03                     ; E815
    LDA $06                     ; E817
    SEC                         ; E819
    SBC #$01                    ; E81A
    STA $06                     ; E81C
    LDA $07                     ; E81E
    SBC #$00                    ; E820
    STA $07                     ; E822
    LDA $06                     ; E824
    ORA $07                     ; E826
    BNE LE806                   ; E828
    RTS                         ; E82A
WaitNMI:
    LDA FrameCounter            ; E82B
LE82D:
    CMP FrameCounter            ; E82D
    BEQ LE82D                   ; E82F
    RTS                         ; E831
WaitVBlankStart:
    LDA PPUSTATUS               ; E832
    BMI WaitVBlankStart         ; E835
LE837:
    LDA PPUSTATUS               ; E837
    BPL LE837                   ; E83A
    RTS                         ; E83C
    .byte $AD,$02,$20,$10,$FB,$AD,$02,$20,$30,$FB,$60
UploadPalette:
    LDA PPUCTRL_Shadow          ; E848
    AND #$7F                    ; E84A
    AND #$FB                    ; E84C
    STA PPUCTRL                 ; E84E
    LDA #$3F                    ; E851
    STA PPUADDR                 ; E853
    LDA #$00                    ; E856
    STA PPUADDR                 ; E858
    LDA #$0F                    ; E85B
    STA VT_DMACTRL              ; E85D
    LDA #$04                    ; E860
    STA OAMDMA                  ; E862
    RTS                         ; E865
UploadPaletteAlt:
    LDA PPUCTRL_Shadow          ; E866
    AND #$7F                    ; E868
    AND #$FB                    ; E86A
    STA PPUCTRL                 ; E86C
    LDA #$3F                    ; E86F
    STA PPUADDR                 ; E871
    LDA #$01                    ; E874
    STA PPUADDR                 ; E876
    LDA #$0F                    ; E879
    STA VT_DMACTRL              ; E87B
    LDA #$04                    ; E87E
    STA OAMDMA                  ; E880
    LDA #$3F                    ; E883
    STA PPUADDR                 ; E885
    LDA #$FF                    ; E888
    STA PPUADDR                 ; E88A
    LDA PaletteBytes+255        ; E88D
    STA PPUDATA                 ; E890
    RTS                         ; E893
FlushVramQueue:
    LDY VramQueueRead           ; E894
    CPY VramQueueWrite          ; E896
    BEQ LE8DF                   ; E898
LE89A:
    LDA VramQueue,Y             ; E89A
    STA PPUADDR                 ; E89D
    INY                         ; E8A0
    LDA VramQueue,Y             ; E8A1
    STA PPUADDR                 ; E8A4
    INY                         ; E8A7
    LDA VramQueue,Y             ; E8A8
    AND #$80                    ; E8AB
    BEQ LE8B8                   ; E8AD
    LDA PPUCTRL_Shadow          ; E8AF
    AND #$7F                    ; E8B1
    ORA #$04                    ; E8B3
    STA PPUCTRL                 ; E8B5
LE8B8:
    LDA VramQueue,Y             ; E8B8
    AND #$40                    ; E8BB
    BEQ LE8C8                   ; E8BD
    LDA PPUCTRL_Shadow          ; E8BF
    AND #$7F                    ; E8C1
    AND #$FB                    ; E8C3
    STA PPUCTRL                 ; E8C5
LE8C8:
    LDA VramQueue,Y             ; E8C8
    AND #$3F                    ; E8CB
    TAX                         ; E8CD
    INY                         ; E8CE
LE8CF:
    LDA VramQueue,Y             ; E8CF
    STA PPUDATA                 ; E8D2
    INY                         ; E8D5
    DEX                         ; E8D6
    BPL LE8CF                   ; E8D7
    CPY VramQueueWrite          ; E8D9
    BNE LE89A                   ; E8DB
    STY VramQueueRead           ; E8DD
LE8DF:
    RTS                         ; E8DF
JumpTableA:
    ASL A                       ; E8E0
    TAY                         ; E8E1
    INY                         ; E8E2
    PLA                         ; E8E3
    STA $04                     ; E8E4
    PLA                         ; E8E6
    STA $05                     ; E8E7
    LDA ($04),Y                 ; E8E9
    STA $02                     ; E8EB
    INY                         ; E8ED
    LDA ($04),Y                 ; E8EE
    STA $03                     ; E8F0
    JMP ($0002)                 ; E8F2
SetStateMajor:
    STA StateMajor              ; E8F5
    LDA #$00                    ; E8F7
    STA StateMinor              ; E8F9
    RTS                         ; E8FB
NextStateMajor:
; library code that never runs (static decode, see tools/libcode.py)
    LDA StateMajor              ; E8FC
    AND #$F0                    ; E8FE
    CLC                         ; E900
    ADC #$10                    ; E901
    STA StateMajor              ; E903
    LDA #$00                    ; E905
    STA StateMinor              ; E907
    RTS                         ; E909
IncStateMajor:
; library code that never runs (static decode, see tools/libcode.py)
    INC StateMajor              ; E90A
    LDA #$00                    ; E90C
    STA StateMinor              ; E90E
    RTS                         ; E910
; data region $32E911-$32E920 (unused): three tiny state helpers that nothing calls: $E911 STA StateMinor, $E914 StateMinor = (StateMinor AND #$F0) + $10, $E91E INC StateMinor, each ending RTS (the same bytes as Sea Destroyer's $E17A-$E189 and about 30 other games); no JSR/JMP operand, word or immediate pair for it in banks 195-197
    .byte $85,$2E,$60,$A5,$2E,$29,$F0,$18,$69,$10,$85,$2E,$60,$E6,$2E,$60
MapRom8000:
    LDA Addr8000Bank            ; E921
    LSR A                       ; E923
    STA VT_PRG_8000             ; E924
    RTS                         ; E927
MapRomA000:
    LDA AddrA000Bank            ; E928
    LSR A                       ; E92A
    STA VT_PRG_A000             ; E92B
    RTS                         ; E92E
WriteChrBanks:
    LDA ChrBank0000             ; E92F
    STA VT_CHR_0000             ; E931
    LDA ChrBank0800             ; E934
    STA VT_CHR_0800             ; E936
    LDA ChrBank1000             ; E939
    STA VT_CHR_1000             ; E93B
    LDA ChrBank1400             ; E93E
    STA VT_CHR_1400             ; E940
    LDA ChrBank1800             ; E943
    STA VT_CHR_1800             ; E945
    LDA ChrBank1C00             ; E948
    STA VT_CHR_1C00             ; E94A
    RTS                         ; E94D
BiosKeyFun:
    JSR ReadPadsTwice           ; E94E
    RTS                         ; E951
ReadPadsTwice:
    LDX #$00                    ; E952
    JSR ReadPadsRaw             ; E954
    LDX #$02                    ; E957
    JSR ReadPadsRaw             ; E959
    LDA $00                     ; E95C
    CMP $02                     ; E95E
    BNE ClearPads               ; E960
    LDA $01                     ; E962
    CMP $03                     ; E964
    BNE ClearPads               ; E966
    LDX #$00                    ; E968
    JSR UpdatePadEdges          ; E96A
    INX                         ; E96D
UpdatePadEdges:
    LDA $00,X                   ; E96E
    STA $0F                     ; E970
    EOR PadHeld,X               ; E972
    AND $00,X                   ; E974
    STA PadPressed,X            ; E976
    LDA $0F                     ; E978
    STA PadHeld,X               ; E97A
    RTS                         ; E97C
ClearPads:
    LDA #$00                    ; E97D
    STA PadHeld                 ; E97F
    STA PadHeld2                ; E981
    STA PadPressed              ; E983
    STA PadPressed2             ; E985
    RTS                         ; E987
ReadPadsRaw:
    LDA #$01                    ; E988
    STA JOY1                    ; E98A
    LDA #$00                    ; E98D
    STA JOY1                    ; E98F
    LDY #$08                    ; E992
LE994:
    LDA JOY1                    ; E994
    AND #$01                    ; E997
    STA $04                     ; E999
    LSR A                       ; E99B
    ORA $04                     ; E99C
    LSR A                       ; E99E
    ROL $00,X                   ; E99F
    LDA JOY2                    ; E9A1
    AND #$01                    ; E9A4
    STA $05                     ; E9A6
    LSR A                       ; E9A8
    ORA $05                     ; E9A9
    LSR A                       ; E9AB
    ROL $01,X                   ; E9AC
    DEY                         ; E9AE
    BNE LE994                   ; E9AF
    RTS                         ; E9B1
LE9B2:
    RTS                         ; E9B2
NmiVramBurst:
    LDA MapScrollRequest        ; E9B3
    AND #$10                    ; E9B5
    BEQ LE9B2                   ; E9B7
    LDA MapScrollRequest        ; E9B9
    AND #$EF                    ; E9BB
    STA MapScrollRequest        ; E9BD
    LDA PPUCTRL_Shadow          ; E9BF
    AND #$7F                    ; E9C1
    AND #$FB                    ; E9C3
    STA PPUCTRL                 ; E9C5
    TSX                         ; E9C8
    STX NmiSavedSP              ; E9C9
    LDX #$FF                    ; E9CB
    TXS                         ; E9CD
    LDA MapRowPpuAddr+1         ; E9CE
    STA PPUADDR                 ; E9D0
    LDA MapRowPpuAddr           ; E9D3
    STA PPUADDR                 ; E9D5
    PLA                         ; E9D8
    STA PPUDATA                 ; E9D9
    PLA                         ; E9DC
    STA PPUDATA                 ; E9DD
    PLA                         ; E9E0
    STA PPUDATA                 ; E9E1
    PLA                         ; E9E4
    STA PPUDATA                 ; E9E5
    PLA                         ; E9E8
    STA PPUDATA                 ; E9E9
    PLA                         ; E9EC
    STA PPUDATA                 ; E9ED
    PLA                         ; E9F0
    STA PPUDATA                 ; E9F1
    PLA                         ; E9F4
    STA PPUDATA                 ; E9F5
    PLA                         ; E9F8
    STA PPUDATA                 ; E9F9
    PLA                         ; E9FC
    STA PPUDATA                 ; E9FD
    PLA                         ; EA00
    STA PPUDATA                 ; EA01
    PLA                         ; EA04
    STA PPUDATA                 ; EA05
    PLA                         ; EA08
    STA PPUDATA                 ; EA09
    PLA                         ; EA0C
    STA PPUDATA                 ; EA0D
    PLA                         ; EA10
    STA PPUDATA                 ; EA11
    PLA                         ; EA14
    STA PPUDATA                 ; EA15
    PLA                         ; EA18
    STA PPUDATA                 ; EA19
    PLA                         ; EA1C
    STA PPUDATA                 ; EA1D
    PLA                         ; EA20
    STA PPUDATA                 ; EA21
    PLA                         ; EA24
    STA PPUDATA                 ; EA25
    PLA                         ; EA28
    STA PPUDATA                 ; EA29
    PLA                         ; EA2C
    STA PPUDATA                 ; EA2D
    PLA                         ; EA30
    STA PPUDATA                 ; EA31
    PLA                         ; EA34
    STA PPUDATA                 ; EA35
    PLA                         ; EA38
    STA PPUDATA                 ; EA39
    PLA                         ; EA3C
    STA PPUDATA                 ; EA3D
    PLA                         ; EA40
    STA PPUDATA                 ; EA41
    PLA                         ; EA44
    STA PPUDATA                 ; EA45
    PLA                         ; EA48
    STA PPUDATA                 ; EA49
    PLA                         ; EA4C
    STA PPUDATA                 ; EA4D
    PLA                         ; EA50
    STA PPUDATA                 ; EA51
    PLA                         ; EA54
    STA PPUDATA                 ; EA55
    LDX NmiSavedSP              ; EA58
    TXS                         ; EA5A
    RTS                         ; EA5B
LEA5C:
    RTS                         ; EA5C
UploadColumnFromStack:
; evidence: same code as the first-build kernel column upload used by DT
    LDA MapScrollRequest        ; EA5D
    AND #$20                    ; EA5F
    BEQ LEA5C                   ; EA61
    LDA MapScrollRequest        ; EA63
    AND #$DF                    ; EA65
    STA MapScrollRequest        ; EA67
    LDA PPUCTRL_Shadow          ; EA69
    AND #$7F                    ; EA6B
    ORA #$04                    ; EA6D
    STA PPUCTRL                 ; EA6F
    TSX                         ; EA72
    STX NmiSavedSP              ; EA73
    LDX #$1F                    ; EA75
    TXS                         ; EA77
    LDA MapColPpuAddr+1         ; EA78
    STA PPUADDR                 ; EA7A
    LDA MapColPpuAddr           ; EA7D
    CLC                         ; EA7F
    ADC #$00                    ; EA80
    STA PPUADDR                 ; EA82
    PLA                         ; EA85
    STA PPUDATA                 ; EA86
    PLA                         ; EA89
    STA PPUDATA                 ; EA8A
    PLA                         ; EA8D
    STA PPUDATA                 ; EA8E
    PLA                         ; EA91
    STA PPUDATA                 ; EA92
    PLA                         ; EA95
    STA PPUDATA                 ; EA96
    PLA                         ; EA99
    STA PPUDATA                 ; EA9A
    PLA                         ; EA9D
    STA PPUDATA                 ; EA9E
    PLA                         ; EAA1
    STA PPUDATA                 ; EAA2
    PLA                         ; EAA5
    STA PPUDATA                 ; EAA6
    PLA                         ; EAA9
    STA PPUDATA                 ; EAAA
    PLA                         ; EAAD
    STA PPUDATA                 ; EAAE
    PLA                         ; EAB1
    STA PPUDATA                 ; EAB2
    PLA                         ; EAB5
    STA PPUDATA                 ; EAB6
    PLA                         ; EAB9
    STA PPUDATA                 ; EABA
    PLA                         ; EABD
    STA PPUDATA                 ; EABE
    PLA                         ; EAC1
    STA PPUDATA                 ; EAC2
    PLA                         ; EAC5
    STA PPUDATA                 ; EAC6
    PLA                         ; EAC9
    STA PPUDATA                 ; EACA
    PLA                         ; EACD
    STA PPUDATA                 ; EACE
    PLA                         ; EAD1
    STA PPUDATA                 ; EAD2
    PLA                         ; EAD5
    STA PPUDATA                 ; EAD6
    PLA                         ; EAD9
    STA PPUDATA                 ; EADA
    PLA                         ; EADD
    STA PPUDATA                 ; EADE
    PLA                         ; EAE1
    STA PPUDATA                 ; EAE2
    PLA                         ; EAE5
    STA PPUDATA                 ; EAE6
    PLA                         ; EAE9
    STA PPUDATA                 ; EAEA
    PLA                         ; EAED
    STA PPUDATA                 ; EAEE
    PLA                         ; EAF1
    STA PPUDATA                 ; EAF2
    PLA                         ; EAF5
    STA PPUDATA                 ; EAF6
    PLA                         ; EAF9
    STA PPUDATA                 ; EAFA
    LDX NmiSavedSP              ; EAFD
    TXS                         ; EAFF
    RTS                         ; EB00
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScrollY                 ; EB01
    CLC                         ; EB03
    ADC ScreenOffset            ; EB04
    LSR A                       ; EB06
    LSR A                       ; EB07
    LSR A                       ; EB08
    AND #$1F                    ; EB09
    STA $04                     ; EB0B
    LDA #$00                    ; EB0D
    STA $05                     ; EB0F
    ASL $04                     ; EB11
    ROL $05                     ; EB13
    ASL $04                     ; EB15
    ROL $05                     ; EB17
    ASL $04                     ; EB19
    ROL $05                     ; EB1B
    ASL $04                     ; EB1D
    ROL $05                     ; EB1F
    ASL $04                     ; EB21
    ROL $05                     ; EB23
    ASL $04                     ; EB25
    ROL $05                     ; EB27
    LDA ScrollX                 ; EB29
    CLC                         ; EB2B
    ADC CurObjSlot              ; EB2C
    LSR A                       ; EB2E
    LSR A                       ; EB2F
    LSR A                       ; EB30
    AND #$1F                    ; EB31
    ASL A                       ; EB33
    CLC                         ; EB34
    ADC $04                     ; EB35
    STA $04                     ; EB37
    LDA $05                     ; EB39
    CLC                         ; EB3B
    ADC #$20                    ; EB3C
    STA $05                     ; EB3E
    RTS                         ; EB40
; data region $32EB41-$32EB66 (unused): routine at $EB41 that nothing calls: JSR $EB01, then appends five bytes (zero-page $05, $04, the constant 1, $00, $01) to the VRAM queue $0300 at index $2D; decodes cleanly to RTS; no JSR/JMP operand, word or immediate pair for it in banks 195-197
    .byte $20,$01,$EB,$A4,$2D,$A5,$05,$99,$00,$03,$C8,$A5,$04,$99,$00,$03
    .byte $C8,$A9,$01,$99,$00,$03,$C8,$A5,$00,$99,$00,$03,$C8,$A5,$01,$99
    .byte $00,$03,$C8,$84,$2D,$60
ClearPaletteBuffer:
    LDA #$0E                    ; EB67
    STA $00                     ; EB69
    LDA #$00                    ; EB6B
    STA $02                     ; EB6D
    LDA #$04                    ; EB6F
    STA $03                     ; EB71
    LDA #$40                    ; EB73
    STA $06                     ; EB75
    LDA #$00                    ; EB77
    STA $07                     ; EB79
    JSR FillMemory              ; EB7B
    RTS                         ; EB7E
RestartIrqTimer:
; evidence: same code as the kernel routine named RestartIrqTimer in other modules (reloads timer from PortC000Val when IRQEnable is set, then writes $4103+X)
    LDX IRQEnable               ; EB7F
    BEQ LEB8B                   ; EB81
    LDA PortC000Val             ; EB83
    STA VT_TIMER_PRELOAD        ; EB85
    STA VT_TIMER_RELOAD         ; EB88
LEB8B:
    LDA #$00                    ; EB8B
    STA VT_TIMER_IRQOFF,X       ; EB8D
    RTS                         ; EB90
Multiply8x8:
    LDA #$00                    ; EB91
    STA $02                     ; EB93
    LDY #$08                    ; EB95
LEB97:
    LSR $00                     ; EB97
    BCC LEB9E                   ; EB99
    CLC                         ; EB9B
    ADC $01                     ; EB9C
LEB9E:
    ROR A                       ; EB9E
    ROR $02                     ; EB9F
    DEY                         ; EBA1
    BNE LEB97                   ; EBA2
    STA $03                     ; EBA4
    RTS                         ; EBA6
; library code that never runs (static decode, see tools/libcode.py)
    LDA #$00                    ; EBA7
    STA $00                     ; EBA9
    STA $01                     ; EBAB
    STA $02                     ; EBAD
    STA $03                     ; EBAF
    LDY #$00                    ; EBB1
    LDA $05                     ; EBB3
    BPL LEBC5                   ; EBB5
    INY                         ; EBB7
    LDA #$00                    ; EBB8
    SEC                         ; EBBA
    SBC $04                     ; EBBB
    STA $04                     ; EBBD
    LDA #$00                    ; EBBF
    SBC $05                     ; EBC1
    STA $05                     ; EBC3
LEBC5:
    LDA $07                     ; EBC5
    BPL LEBD7                   ; EBC7
    INY                         ; EBC9
    LDA #$00                    ; EBCA
    SEC                         ; EBCC
    SBC $06                     ; EBCD
    STA $06                     ; EBCF
    LDA #$00                    ; EBD1
    SBC $07                     ; EBD3
    STA $07                     ; EBD5
LEBD7:
    TYA                         ; EBD7
    PHA                         ; EBD8
    LDY #$10                    ; EBD9
LEBDB:
    ROR $05                     ; EBDB
    ROR $04                     ; EBDD
    BCC LEBEE                   ; EBDF
    CLC                         ; EBE1
    LDA $02                     ; EBE2
    ADC $06                     ; EBE4
    STA $02                     ; EBE6
    LDA $03                     ; EBE8
    ADC $07                     ; EBEA
    STA $03                     ; EBEC
LEBEE:
    ROR $03                     ; EBEE
    ROR $02                     ; EBF0
    ROR $01                     ; EBF2
    ROR $00                     ; EBF4
    DEY                         ; EBF6
    BNE LEBDB                   ; EBF7
    PLA                         ; EBF9
    LSR A                       ; EBFA
    BCC LEC16                   ; EBFB
    LDA #$00                    ; EBFD
    SEC                         ; EBFF
    SBC $00                     ; EC00
    STA $00                     ; EC02
    LDA #$00                    ; EC04
    SBC $01                     ; EC06
    STA $01                     ; EC08
    LDA #$00                    ; EC0A
    SBC $02                     ; EC0C
    STA $02                     ; EC0E
    LDA #$00                    ; EC10
    SBC $03                     ; EC12
    .byte $85,$03
LEC16:
    .byte $60
Divide32by16:
    LDA #$00                    ; EC17
    STA $06                     ; EC19
    STA $07                     ; EC1B
    LDY #$20                    ; EC1D
    CLC                         ; EC1F
    ROL $00                     ; EC20
    ROL $01                     ; EC22
    ROL $02                     ; EC24
    ROL $03                     ; EC26
LEC28:
    ROL $06                     ; EC28
    ROL $07                     ; EC2A
    BCS LEC3E                   ; EC2C
    LDA $07                     ; EC2E
    CMP $05                     ; EC30
    BEQ LEC38                   ; EC32
    BCC LEC4B                   ; EC34
    BCS LEC3E                   ; EC36
LEC38:
    LDA $06                     ; EC38
    CMP $04                     ; EC3A
    BCC LEC4B                   ; EC3C
LEC3E:
    LDA $06                     ; EC3E
    SBC $04                     ; EC40
    STA $06                     ; EC42
    LDA $07                     ; EC44
    SBC $05                     ; EC46
    STA $07                     ; EC48
    SEC                         ; EC4A
LEC4B:
    ROL $00                     ; EC4B
    ROL $01                     ; EC4D
    ROL $02                     ; EC4F
    ROL $03                     ; EC51
    DEY                         ; EC53
    BNE LEC28                   ; EC54
    RTS                         ; EC56
; data region $32EC57-$32EC57 (unused): bank 197 $EC57: opcode byte ($A0) of LDY #$00, the first instruction of the routine $EC57-$EC82 that nothing calls (LDY #$00, LDA $06, STA $00, LDA $07, STA $01, LDA #$00, STA $02, STA $03, ... BNE $EC59, RTS), the rest of which is noted at $EC58; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 190-197 gives $EC57 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $EC56
    .byte $A0
; data region $32EC58-$32EC82 (unused): rest of the decimal conversion at $EC57 (five Divide32by16 calls with the place values at $EC83/$EC88, digits to $10-$14), which nothing calls; no JSR/JMP operand, word or immediate pair for it in banks 195-197
    .byte $00,$A5,$06,$85,$00,$A5,$07,$85,$01,$A9,$00,$85,$02,$85,$03,$B9
    .byte $83,$EC,$85,$04,$B9,$88,$EC,$85,$05,$98,$48,$20,$17,$EC,$68,$A8
    .byte $A5,$00,$99,$10,$00,$C8,$C0,$05,$D0,$D7,$60
; data region $32EC83-$32EC8C (unused): place values 10000, 1000, 100, 10, 1 (low bytes $EC83, high bytes $EC88), read only by the uncalled $EC57 (LDA $EC83,Y / LDA $EC88,Y at $EC67/$EC6C)
    .byte $10,$E8,$64,$0A,$01,$27,$03,$00,$00,$00
; data region $32EC8D-$32ED0A (unused): two library routines that nothing calls, each decoding cleanly to RTS, the same as Sea Destroyer's $E486 and $E49D: $EC8D adds $0E/$0F to the word $0514 + 2 * $0502, $ECA4 inserts $00/$01 into the sorted 6-word table at $0516; no JSR/JMP operand, word or immediate pair for it in banks 195-197 (the $8D $EC at $FCAE are STA $02EC opcode and operand)
    .byte $AD,$02,$05,$0A,$A8,$B9,$14,$05,$18,$65,$0E,$99,$14,$05,$B9,$15
    .byte $05,$65,$0F,$99,$15,$05,$60,$A9,$05,$85,$17,$A5,$17,$0A,$A8,$A5
    .byte $01,$D9,$17,$05,$90,$0D,$D0,$07,$A5,$00,$D9,$16,$05,$90,$04,$C6
    .byte $17,$10,$E8,$E6,$17,$A5,$17,$C9,$06,$F0,$42,$A9,$05,$85,$16,$A5
    .byte $16,$C5,$17,$F0,$2A,$A5,$16,$38,$E9,$01,$0A,$A8,$B9,$16,$05,$48
    .byte $A5,$16,$0A,$A8,$68,$99,$16,$05,$A5,$16,$38,$E9,$01,$0A,$A8,$B9
    .byte $17,$05,$48,$A5,$16,$0A,$A8,$68,$99,$17,$05,$C6,$16,$D0,$D0,$A5
    .byte $17,$0A,$A8,$A5,$00,$99,$16,$05,$A5,$01,$99,$17,$05,$60
HandlePause:
    LDA PauseState              ; ED0B
    BEQ LED14                   ; ED0D
    CMP #$FF                    ; ED0F
    BNE LED22                   ; ED11
    RTS                         ; ED13
LED14:
    LDA PadPressed              ; ED14
    AND #$10                    ; ED16
    BEQ LED47                   ; ED18
    JSR SpawnPauseObject        ; ED1A
    LDA #$FF                    ; ED1D
    STA PauseState              ; ED1F
    RTS                         ; ED21
LED22:
    LDA NMIFlag                 ; ED22
    ORA #$80                    ; ED24
    STA NMIFlag                 ; ED26
    JSR ClrACTFun               ; ED28
    JSR BiosKeyFun              ; ED2B
    JSR DrawClockSprites        ; ED2E
    JSR DrawObjects             ; ED31
    LDA NMIFlag                 ; ED34
    AND #$7F                    ; ED36
    STA NMIFlag                 ; ED38
    JSR WaitNMI                 ; ED3A
    LDA PadPressed              ; ED3D
    AND #$10                    ; ED3F
    BEQ LED22                   ; ED41
    LDA #$00                    ; ED43
    STA PauseState              ; ED45
LED47:
    RTS                         ; ED47
; data region $32ED48-$32ED48 (unused): bank 197 $ED48: opcode byte ($A5) of LDA $18, the first instruction of the routine $ED48-$ED60 that nothing calls (LDA $18, AND #$7F, STA $2000, JSR $EB67, JSR $E832, JSR $E848, JSR $E83D, LDA $18, STA $2000, RTS), the rest of which is noted at $ED49; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 190-197 gives $ED48 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $ED47
    .byte $A5
; data region $32ED49-$32EE4B (unused): rest of the routine $ED48 (palette upload with the screen off: ClearPaletteBuffer, WaitVBlankStart, UploadPalette, $E83D) and the routine $ED61 (angle-based speeds through $EBA7 into $056D-$056F and the object's speed fields, ends PLA/TAY/RTS), which nothing calls; decode cleanly; no JSR/JMP operand, word or immediate pair for it in banks 195-197
    .byte $18,$29,$7F,$8D,$00,$20,$20,$67,$EB,$20,$32,$E8,$20,$48,$E8,$20
    .byte $3D,$E8,$A5,$18,$8D,$00,$20,$60,$98,$48,$A5,$0F,$85,$14,$A9,$00
    .byte $85,$15,$06,$14,$26,$15,$06,$14,$26,$15,$A5,$14,$18,$85,$14,$A5
    .byte $15,$85,$15,$A0,$00,$B1,$14,$85,$04,$C8,$B1,$14,$85,$05,$A5,$10
    .byte $85,$06,$A5,$11,$85,$07,$20,$A7,$EB,$A5,$01,$8D,$6D,$05,$A5,$02
    .byte $8D,$6E,$05,$C9,$80,$A9,$00,$90,$02,$A9,$FF,$8D,$6F,$05,$A0,$02
    .byte $B1,$14,$85,$04,$C8,$B1,$14,$85,$05,$A5,$10,$85,$06,$A5,$11,$85
    .byte $07,$20,$A7,$EB,$A5,$01,$85,$10,$A5,$02,$85,$11,$A5,$11,$10,$11
    .byte $A5,$10,$49,$FF,$18,$69,$01,$85,$10,$A5,$11,$49,$FF,$69,$00,$85
    .byte $11,$A5,$0E,$85,$14,$A9,$00,$85,$15,$06,$14,$26,$15,$06,$14,$26
    .byte $15,$A5,$14,$18,$85,$14,$A5,$15,$85,$15,$A0,$00,$B1,$14,$85,$04
    .byte $C8,$B1,$14,$85,$05,$A5,$10,$85,$06,$A5,$11,$85,$07,$20,$A7,$EB
    .byte $A5,$01,$9D,$FE,$09,$A5,$02,$9D,$1C,$0A,$C9,$80,$A9,$00,$90,$02
    .byte $A9,$FF,$9D,$3A,$0A,$A0,$02,$B1,$14,$85,$04,$C8,$B1,$14,$85,$05
    .byte $A5,$10,$85,$06,$A5,$11,$85,$07,$20,$A7,$EB,$A5,$01,$9D,$58,$0A
    .byte $A5,$02,$9D,$76,$0A,$C9,$80,$A9,$00,$90,$02,$A9,$FF,$9D,$94,$0A
    .byte $68,$A8,$60
LEE4C:
    RTS                         ; EE4C
EVTCVTFun:
    LDA ObjConvert,X            ; EE4D
    AND #$80                    ; EE50
    BEQ LEE4C                   ; EE52
    LDA EVTType,X               ; EE54
    ASL A                       ; EE57
    TAY                         ; EE58
    LDA B195_A001,Y             ; EE59
    STA $02                     ; EE5C
    LDA B195_A001+1,Y           ; EE5E
    STA $03                     ; EE61
    BCC LEE6F                   ; EE63
    LDA B195_A101,Y             ; EE65
    STA $02                     ; EE68
    LDA B195_A102,Y             ; EE6A
    STA $03                     ; EE6D
LEE6F:
    LDA ObjAnimSet,X            ; EE6F
    AND #$F0                    ; EE72
    LSR A                       ; EE74
    LSR A                       ; EE75
    LSR A                       ; EE76
    CLC                         ; EE77
    ADC $02                     ; EE78
    STA $02                     ; EE7A
    LDA $03                     ; EE7C
    ADC #$00                    ; EE7E
    STA $03                     ; EE80
    LDY #$00                    ; EE82
    LDA ($02),Y                 ; EE84
    STA $04                     ; EE86
    INY                         ; EE88
    LDA ($02),Y                 ; EE89
    STA $05                     ; EE8B
    LDA ObjAnimSet,X            ; EE8D
    AND #$0F                    ; EE90
    ASL A                       ; EE92
    TAY                         ; EE93
    LDA ($04),Y                 ; EE94
    STA $02                     ; EE96
    INY                         ; EE98
    LDA ($04),Y                 ; EE99
    STA $03                     ; EE9B
    LDA ObjAction,X             ; EE9D
    ASL A                       ; EEA0
    TAY                         ; EEA1
    BCC LEEAB                   ; EEA2
    LDA $03                     ; EEA4
    CLC                         ; EEA6
    ADC #$01                    ; EEA7
    STA $03                     ; EEA9
LEEAB:
    LDA ($02),Y                 ; EEAB
    STA $04                     ; EEAD
    INY                         ; EEAF
    LDA ($02),Y                 ; EEB0
    STA $05                     ; EEB2
    LDY #$00                    ; EEB4
    LDA ($04),Y                 ; EEB6
    STA ObjHandlerLo,X          ; EEB8
    INY                         ; EEBB
    LDA ($04),Y                 ; EEBC
    STA ObjHandlerHi,X          ; EEBE
    INY                         ; EEC1
    LDA ($04),Y                 ; EEC2
    STA ObjAnimTicks,X          ; EEC4
    INY                         ; EEC7
    LDA ($04),Y                 ; EEC8
    STA ObjAnimFrames,X         ; EECA
    INY                         ; EECD
    LDA ObjConvert,X            ; EECE
    AND #$20                    ; EED1
    BNE LEEEC                   ; EED3
    LDA #$00                    ; EED5
    STA ObjAccelYFrac,X         ; EED7
    STA ObjAccelYLo,X           ; EEDA
    STA ObjAccelYHi,X           ; EEDD
    STA ObjAccelXFrac,X         ; EEE0
    STA ObjAccelXLo,X           ; EEE3
    STA ObjAccelXHi,X           ; EEE6
    JSR SetObjectSpeed          ; EEE9
LEEEC:
    LDA ObjConvert,X            ; EEEC
    AND #$10                    ; EEEF
    BNE LEEFD                   ; EEF1
    LDA #$00                    ; EEF3
    STA ObjAnimTick,X           ; EEF5
    LDA #$00                    ; EEF8
    STA ObjAnimFrame,X          ; EEFA
LEEFD:
    LDA $04                     ; EEFD
    CLC                         ; EEFF
    ADC #$08                    ; EF00
    STA ObjAnimListLo,X         ; EF02
    LDA $05                     ; EF05
    ADC #$00                    ; EF07
    STA ObjAnimListHi,X         ; EF09
    LDA #$40                    ; EF0C
    STA ObjConvert,X            ; EF0E
    LDA #$FF                    ; EF11
    STA ObjFrame,X              ; EF13
    RTS                         ; EF16
EVTRunFun:
; evidence: same as EVTRunFun in other modules; indirect JMP through the object's handler pointer, called per object from AllEVTRunFunFrom1
    LDA ObjHandlerLo,X          ; EF17
    STA $04                     ; EF1A
    LDA ObjHandlerHi,X          ; EF1C
    STA $05                     ; EF1F
    JMP ($0004)                 ; EF21
; data region $32EF24-$32EF24 (unused): a lone RTS after EVTRunFun's JMP ($0004): no branch, call or word reaches $EF24
    .byte $60
ClearObject:
    LDA #$FF                    ; EF25
    STA EVTType,X               ; EF27
    LDA #$FF                    ; EF2A
    STA ObjClearMark,X          ; EF2C
    LDA #$FF                    ; EF2F
    STA ObjFrame,X              ; EF31
    LDA #$00                    ; EF34
    STA ObjHitClass,X           ; EF36
    LDA #$00                    ; EF39
    STA ObjHitBy,X              ; EF3B
    LDA #$00                    ; EF3E
    STA ObjMoveMask,X           ; EF40
    LDA #$00                    ; EF43
    STA ObjAnimSet,X            ; EF45
    LDA #$00                    ; EF48
    STA ObjHitTop,X             ; EF4A
    LDA #$00                    ; EF4D
    STA ObjHitLeft,X            ; EF4F
    LDA #$00                    ; EF52
    STA ObjHitBottom,X          ; EF54
    LDA #$00                    ; EF57
    STA ObjHitRight,X           ; EF59
    LDA #$00                    ; EF5C
    STA ObjConvert,X            ; EF5E
    RTS                         ; EF61
EVTActFun:
    LDA ObjAnimListLo,X         ; EF62
    STA $04                     ; EF65
    LDA ObjAnimListHi,X         ; EF67
    STA $05                     ; EF6A
    LDA ObjAnimFrame,X          ; EF6C
    TAY                         ; EF6F
    LDA ($04),Y                 ; EF70
    CMP ObjFrame,X              ; EF72
    BEQ LEF9E                   ; EF75
    LDA ObjSpriteAttr,X         ; EF77
    AND #$08                    ; EF7A
    BEQ LEF85                   ; EF7C
    LDA ObjFrame,X              ; EF7E
    CMP #$FF                    ; EF81
    BNE LEF99                   ; EF83
LEF85:
    LDA NMIFlag                 ; EF85
    AND #$08                    ; EF87
    BNE LEF9E                   ; EF89
    LDA NMIFlag                 ; EF8B
    ORA #$08                    ; EF8D
    STA NMIFlag                 ; EF8F
    LDA ObjHitClass,X           ; EF91
    ORA #$80                    ; EF94
    STA ObjHitClass,X           ; EF96
LEF99:
    LDA ($04),Y                 ; EF99
    STA ObjFrame,X              ; EF9B
LEF9E:
    LDA ObjConvert,X            ; EF9E
    AND #$10                    ; EFA1
    BNE LEFC5                   ; EFA3
    LDA ObjAnimTick,X           ; EFA5
    CLC                         ; EFA8
    ADC #$01                    ; EFA9
    CMP ObjAnimTicks,X          ; EFAB
    BCC LEFC2                   ; EFAE
    LDA ObjAnimFrame,X          ; EFB0
    CLC                         ; EFB3
    ADC #$01                    ; EFB4
    CMP ObjAnimFrames,X         ; EFB6
    BCC LEFBD                   ; EFB9
    LDA #$00                    ; EFBB
LEFBD:
    STA ObjAnimFrame,X          ; EFBD
    LDA #$00                    ; EFC0
LEFC2:
    STA ObjAnimTick,X           ; EFC2
LEFC5:
    RTS                         ; EFC5
EVTPosiFun:
    LDA ObjConvert,X            ; EFC6
    AND #$20                    ; EFC9
    BNE LEFDC                   ; EFCB
    LDA ObjMoveMask,X           ; EFCD
    AND #$7F                    ; EFD0
    AND FrameCounter            ; EFD2
    BNE LEFDC                   ; EFD4
    JSR MoveObjectY             ; EFD6
    JSR MoveObjectX             ; EFD9
LEFDC:
    RTS                         ; EFDC
MoveObjectY:
    LDA ObjFlags,X              ; EFDD
    AND #$10                    ; EFE0
    BNE LF04A                   ; EFE2
    LDA ObjAccelYFrac,X         ; EFE4
    CLC                         ; EFE7
    ADC ObjSpeedYFrac,X         ; EFE8
    STA ObjSpeedYFrac,X         ; EFEB
    LDA ObjSpeedYLo,X           ; EFEE
    ADC ObjAccelYLo,X           ; EFF1
    STA ObjSpeedYLo,X           ; EFF4
    LDA ObjSpeedYHi,X           ; EFF7
    ADC ObjAccelYHi,X           ; EFFA
    STA ObjSpeedYHi,X           ; EFFD
    LDA ObjYFrac,X              ; F000
    CLC                         ; F003
    ADC ObjSpeedYFrac,X         ; F004
    STA ObjYFrac,X              ; F007
    LDA ObjSpeedYLo,X           ; F00A
    ADC #$00                    ; F00D
    STA ObjStepYLo,X            ; F00F
    LDA ObjSpeedYHi,X           ; F012
    ADC #$00                    ; F015
    STA ObjStepYHi,X            ; F017
    LDA ObjFlags,X              ; F01A
    AND #$04                    ; F01D
    BEQ LF036                   ; F01F
    LDA ObjStepYLo,X            ; F021
    EOR #$FF                    ; F024
    CLC                         ; F026
    ADC #$01                    ; F027
    STA ObjStepYLo,X            ; F029
    LDA ObjStepYHi,X            ; F02C
    EOR #$FF                    ; F02F
    ADC #$00                    ; F031
    STA ObjStepYHi,X            ; F033
LF036:
    LDA ObjYLo,X                ; F036
    CLC                         ; F039
    ADC ObjStepYLo,X            ; F03A
    STA ObjYLo,X                ; F03D
    LDA ObjYHi,X                ; F040
    ADC ObjStepYHi,X            ; F043
    STA ObjYHi,X                ; F046
    RTS                         ; F049
LF04A:
    LDA ObjYFrac,X              ; F04A
    CLC                         ; F04D
    ADC ObjSpeedYFrac,X         ; F04E
    STA ObjYFrac,X              ; F051
    LDA ObjSpeedYLo,X           ; F054
    ADC #$00                    ; F057
    STA ObjStepYLo,X            ; F059
    STA ObjSpeedYLo,X           ; F05C
    LDA ObjSpeedYHi,X           ; F05F
    ADC #$00                    ; F062
    STA ObjStepYHi,X            ; F064
    STA ObjSpeedYHi,X           ; F067
    LDA ObjFlags,X              ; F06A
    AND #$04                    ; F06D
    BEQ LF086                   ; F06F
    LDA ObjStepYLo,X            ; F071
    EOR #$FF                    ; F074
    CLC                         ; F076
    ADC #$01                    ; F077
    STA ObjStepYLo,X            ; F079
    LDA ObjStepYHi,X            ; F07C
    EOR #$FF                    ; F07F
    ADC #$00                    ; F081
    STA ObjStepYHi,X            ; F083
LF086:
    LDA ObjYLo,X                ; F086
    CLC                         ; F089
    ADC ObjStepYLo,X            ; F08A
    STA ObjYLo,X                ; F08D
    LDA ObjYHi,X                ; F090
    ADC ObjStepYHi,X            ; F093
    STA ObjYHi,X                ; F096
    RTS                         ; F099
MoveObjectX:
    LDA ObjFlags,X              ; F09A
    AND #$08                    ; F09D
    BNE LF107                   ; F09F
    LDA ObjAccelXFrac,X         ; F0A1
    CLC                         ; F0A4
    ADC ObjSpeedXFrac,X         ; F0A5
    STA ObjSpeedXFrac,X         ; F0A8
    LDA ObjSpeedXLo,X           ; F0AB
    ADC ObjAccelXLo,X           ; F0AE
    STA ObjSpeedXLo,X           ; F0B1
    LDA ObjSpeedXHi,X           ; F0B4
    ADC ObjAccelXHi,X           ; F0B7
    STA ObjSpeedXHi,X           ; F0BA
    LDA ObjXFrac,X              ; F0BD
    CLC                         ; F0C0
    ADC ObjSpeedXFrac,X         ; F0C1
    STA ObjXFrac,X              ; F0C4
    LDA ObjSpeedXLo,X           ; F0C7
    ADC #$00                    ; F0CA
    STA ObjStepXLo,X            ; F0CC
    LDA ObjSpeedXHi,X           ; F0CF
    ADC #$00                    ; F0D2
    STA ObjStepXHi,X            ; F0D4
    LDA ObjFlags,X              ; F0D7
    AND #$02                    ; F0DA
    BEQ LF0F3                   ; F0DC
    LDA ObjStepXLo,X            ; F0DE
    EOR #$FF                    ; F0E1
    CLC                         ; F0E3
    ADC #$01                    ; F0E4
    STA ObjStepXLo,X            ; F0E6
    LDA ObjStepXHi,X            ; F0E9
    EOR #$FF                    ; F0EC
    ADC #$00                    ; F0EE
    STA ObjStepXHi,X            ; F0F0
LF0F3:
    LDA ObjXLo,X                ; F0F3
    CLC                         ; F0F6
    ADC ObjStepXLo,X            ; F0F7
    STA ObjXLo,X                ; F0FA
    LDA ObjXHi,X                ; F0FD
    ADC ObjStepXHi,X            ; F100
    STA ObjXHi,X                ; F103
    RTS                         ; F106
LF107:
    LDA ObjXFrac,X              ; F107
    CLC                         ; F10A
    ADC ObjSpeedXFrac,X         ; F10B
    STA ObjXFrac,X              ; F10E
    LDA ObjSpeedXLo,X           ; F111
    ADC #$00                    ; F114
    STA ObjStepXLo,X            ; F116
    STA ObjSpeedXLo,X           ; F119
    LDA ObjSpeedXHi,X           ; F11C
    ADC #$00                    ; F11F
    STA ObjStepXHi,X            ; F121
    STA ObjSpeedXHi,X           ; F124
    LDA ObjFlags,X              ; F127
    AND #$02                    ; F12A
    BEQ LF143                   ; F12C
    LDA ObjStepXLo,X            ; F12E
    EOR #$FF                    ; F131
    CLC                         ; F133
    ADC #$01                    ; F134
    STA ObjStepXLo,X            ; F136
    LDA ObjStepXHi,X            ; F139
    EOR #$FF                    ; F13C
    ADC #$00                    ; F13E
    STA ObjStepXHi,X            ; F140
LF143:
    LDA ObjXLo,X                ; F143
    CLC                         ; F146
    ADC ObjStepXLo,X            ; F147
    STA ObjXLo,X                ; F14A
    LDA ObjXHi,X                ; F14D
    ADC ObjStepXHi,X            ; F150
    STA ObjXHi,X                ; F153
    RTS                         ; F156
ClearObjectAccelY:
; evidence: same code as the DT kernel routine; zeroes one object's Y acceleration fields
    LDA #$00                    ; F157
    STA ObjAccelYFrac,X         ; F159
    STA ObjAccelYLo,X           ; F15C
    STA ObjAccelYHi,X           ; F15F
    RTS                         ; F162
ClearObjectAccelX:
; evidence: same code as the DT kernel routine; zeroes one object's X acceleration fields
    LDA #$00                    ; F163
    STA ObjAccelXFrac,X         ; F165
    STA ObjAccelXLo,X           ; F168
    STA ObjAccelXHi,X           ; F16B
    RTS                         ; F16E
; data region $32F16F-$32F16F (unused): bank 197 $F16F: opcode byte ($20) of JSR $F157, the first instruction of the routine $F16F-$F175 that nothing calls (JSR $F157, JSR $F157, RTS), the rest of which is noted at $F170; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 190-197 gives $F16F and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $F16E
    .byte $20
; data region $32F170-$32F1B1 (unused): library speed helpers that no live code calls: the rest of $F16F (JSR $F157 twice), $F176 and $F182 (clear three speed bytes), $F18E (JSR $F176 twice), $F195 and $F1A0 (subtract $0D82/$0DDC from the position) and $F1AB (JSR $F195, JSR $F1A0); $F182/$F1A0 are called only from the never-run routines at $F793-$F87D and $F94D, $F195 only from $F1AB; decode cleanly; no JSR/JMP operand or word from live code in banks 195-197
    .byte $57,$F1,$20,$57,$F1,$60,$A9,$00,$9D,$FE,$09,$9D,$1C,$0A,$9D,$3A
    .byte $0A,$60,$A9,$00,$9D,$58,$0A,$9D,$76,$0A,$9D,$94,$0A,$60,$20,$76
    .byte $F1,$20,$76,$F1,$60,$BD,$78,$08,$38,$FD,$82,$0D,$9D,$78,$08,$60
    .byte $BD,$D2,$08,$38,$FD,$DC,$0D,$9D,$D2,$08,$60,$20,$95,$F1,$20,$A0
    .byte $F1,$60
SetObjectSpeed:
    LDA #$00                    ; F1B2
    STA ObjSpeedYHi,X           ; F1B4
    LDA ($04),Y                 ; F1B7
    STA ObjSpeedYFrac,X         ; F1B9
    INY                         ; F1BC
    LDA ($04),Y                 ; F1BD
    STA ObjSpeedYLo,X           ; F1BF
    BPL LF1C9                   ; F1C2
    LDA #$FF                    ; F1C4
    STA ObjSpeedYHi,X           ; F1C6
LF1C9:
    INY                         ; F1C9
    LDA #$00                    ; F1CA
    STA ObjSpeedXHi,X           ; F1CC
    LDA ($04),Y                 ; F1CF
    STA ObjSpeedXFrac,X         ; F1D1
    INY                         ; F1D4
    LDA ($04),Y                 ; F1D5
    STA ObjSpeedXLo,X           ; F1D7
    BPL LF1E1                   ; F1DA
    LDA #$FF                    ; F1DC
    STA ObjSpeedXHi,X           ; F1DE
LF1E1:
    INY                         ; F1E1
    RTS                         ; F1E2
ClearObjectsAndSprites:
; evidence: clears all 30 object slots and the sprite buffer; same code as DT ECB9 with stride 30
    LDX #$00                    ; F1E3
LF1E5:
    JSR ClearObject             ; F1E5
    INX                         ; F1E8
    CPX #$1E                    ; F1E9
    BNE LF1E5                   ; F1EB
    JSR ClrACTFun               ; F1ED
    LDX #$00                    ; F1F0
LF1F2:
    LDA #$FF                    ; F1F2
    STA OAMSprites+1,X          ; F1F4
    TXA                         ; F1F7
    CLC                         ; F1F8
    ADC #$04                    ; F1F9
    TAX                         ; F1FB
    BNE LF1F2                   ; F1FC
    RTS                         ; F1FE
; data region $32F1FF-$32F1FF (unused): bank 197 $F1FF: opcode byte ($85) of STA $04, the first instruction of the routine $F1FF-$F21B that nothing calls (STA $04, LDA #$00, STA $05, ASL $04, ROL $05, ASL $04, ROL $05, LDA $04, ... JSR $F1B2, RTS), the rest of which is noted at $F200; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 190-197 gives $F1FF and no branch targets it (the 3 byte pairs $FF,$F1 in bank 192 are graphics fetched by the PPU or lie in banks that hold no code); its only flag in the recordings is the discarded read after the RTS at $F1FE
    .byte $85
; data region $32F200-$32F21B (unused): rest of the routine at $F1FF (A * 4 into $04/$05, LDY #0, JSR SetObjectSpeed, RTS) that nothing calls; the same bytes are in about 13 other games; the words $F1FF at $3246AD/$325BD3/$325C53 are in graphics bank 192; no JSR/JMP operand, word or immediate pair for it in banks 195-197
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $85,$04,$A5,$05,$85,$05,$A0,$00,$20,$B2,$F1,$60
SpawnObjectSlot0:
    LDA #$00                    ; F21C
    STA $06                     ; F21E
    LDA #$01                    ; F220
    STA $07                     ; F222
    JSR SpawnObject             ; F224
    RTS                         ; F227
SpawnObjectSlots1to19:
    LDA #$01                    ; F228
    STA $06                     ; F22A
    LDA #$14                    ; F22C
    STA $07                     ; F22E
    JSR SpawnObject             ; F230
    RTS                         ; F233
SpawnObjectSlots20to23:
    LDA #$14                    ; F234
    STA $06                     ; F236
    LDA #$18                    ; F238
    STA $07                     ; F23A
    JSR SpawnObject             ; F23C
    RTS                         ; F23F
SpawnObjectSlots24to25:
    LDA #$18                    ; F240
    STA $06                     ; F242
    LDA #$1A                    ; F244
    STA $07                     ; F246
    JSR SpawnObject             ; F248
    RTS                         ; F24B
SpawnObjectSlot26:
    LDA #$1A                    ; F24C
    STA $06                     ; F24E
    LDA #$1B                    ; F250
    STA $07                     ; F252
    JSR SpawnObject             ; F254
    RTS                         ; F257
; data region $32F258-$32F258 (unused): bank 197 $F258: opcode byte ($A9) of LDA #$1B, the first instruction of the routine $F258-$F263 that nothing calls (LDA #$1B, STA $06, LDA #$1E, STA $07, JSR $F264, RTS), the rest of which is noted at $F259; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 190-197 gives $F258 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $F257
    .byte $A9
; data region $32F259-$32F263 (unused): rest of the spawn wrapper $F258 (slots $1B-$1D: LDA #$1B / STA $06 / LDA #$1E / STA $07 / JSR SpawnObject / RTS) that nothing calls, next to the live SpawnObjectSlot0..Slot26 wrappers; no JSR/JMP operand, word or immediate pair for it in banks 195-197
    .byte $1B,$85,$06,$A9,$1E,$85,$07,$20,$64,$F2,$60
SpawnObject:
    STX CurObjSlot              ; F264
    LDX $06                     ; F266
LF268:
    LDA EVTType,X               ; F268
    CMP #$FF                    ; F26B
    BNE LF276                   ; F26D
    JSR InitObject              ; F26F
    LDX CurObjSlot              ; F272
    SEC                         ; F274
    RTS                         ; F275
LF276:
    INX                         ; F276
    CPX $07                     ; F277
    BNE LF268                   ; F279
    LDX CurObjSlot              ; F27B
    CLC                         ; F27D
    RTS                         ; F27E
InitObject:
    LDY #$00                    ; F27F
    LDA ($04),Y                 ; F281
    STA EVTType,X               ; F283
    INY                         ; F286
    LDA ($04),Y                 ; F287
    STA ObjAction,X             ; F289
    INY                         ; F28C
    LDA ($04),Y                 ; F28D
    STA ObjAnimSet,X            ; F28F
    INY                         ; F292
    LDA ($04),Y                 ; F293
    STA ObjAngle,X              ; F295
    INY                         ; F298
    LDA ($04),Y                 ; F299
    STA ObjYLo,X                ; F29B
    INY                         ; F29E
    LDA ($04),Y                 ; F29F
    STA ObjYHi,X                ; F2A1
    INY                         ; F2A4
    LDA ($04),Y                 ; F2A5
    STA ObjXLo,X                ; F2A7
    INY                         ; F2AA
    LDA ($04),Y                 ; F2AB
    STA ObjXHi,X                ; F2AD
    INY                         ; F2B0
    LDA ($04),Y                 ; F2B1
    STA ObjHitClass,X           ; F2B3
    INY                         ; F2B6
    LDA ($04),Y                 ; F2B7
    STA ObjFlags,X              ; F2B9
    INY                         ; F2BC
    LDA ($04),Y                 ; F2BD
    STA ObjHealth,X             ; F2BF
    INY                         ; F2C2
    LDA ($04),Y                 ; F2C3
    STA ObjDamage,X             ; F2C5
    INY                         ; F2C8
    LDA ($04),Y                 ; F2C9
    STA ObjProBank,X            ; F2CB
    INY                         ; F2CE
    LDA ($04),Y                 ; F2CF
    STA ObjFrameBank,X          ; F2D1
    INY                         ; F2D4
    LDA ($04),Y                 ; F2D5
    AND #$F0                    ; F2D7
    ASL A                       ; F2D9
    STA ObjSpriteAttr,X         ; F2DA
    LDA ($04),Y                 ; F2DD
    AND #$08                    ; F2DF
    ORA ObjSpriteAttr,X         ; F2E1
    ORA #$01                    ; F2E4
    STA ObjSpriteAttr,X         ; F2E6
    INY                         ; F2E9
    LDA ($04),Y                 ; F2EA
    STA ObjInitByte15,X         ; F2EC
    LDA CurObjSlot              ; F2EF
    STA ObjParent,X             ; F2F1
    LDA #$80                    ; F2F4
    STA ObjConvert,X            ; F2F6
    RTS                         ; F2F9
CheckObjectAnimEnd:
; evidence: same code as DT EDD0
    LDA ObjAnimFrame,X          ; F2FA
    CLC                         ; F2FD
    ADC #$01                    ; F2FE
    CMP ObjAnimFrames,X         ; F300
    BNE LF30E                   ; F303
    LDA ObjAnimTick,X           ; F305
    CLC                         ; F308
    ADC #$01                    ; F309
    CMP ObjAnimTicks,X          ; F30B
LF30E:
    RTS                         ; F30E
; data region $32F30F-$32F30F (unused): bank 197 $F30F: opcode byte ($BD) of LDA $09FE,X, the first instruction of the routine $F30F-$F321 that nothing calls (LDA $09FE,X, ORA $0A1C,X, ORA $0A3A,X, ORA $0A58,X, ORA $0A76,X, ORA $0A94,X, RTS), the rest of which is noted at $F310; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 190-197 gives $F30F and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $F30E
    .byte $BD
; data region $32F310-$32F5B4 (unused): library map probe routines in the never-run block $F30F-$F9A5 (the source has it as one incbin, 0% read): $F30F, $F323, $F338, $F376, $F3A1, $F3C8, $F3F3, $F42C, $F469, $F4A6, $F4E7 and $F4F4 (the same set as Dragon's Tail's $EDE5-$F0C7); all decode cleanly; they are called only from inside the block; no JSR/JMP operand or word from live code in banks 195-197 (the words $F3F3 at $D966.. are attribute mask bytes)
    .byte $FE,$09,$1D,$1C,$0A,$1D,$3A,$0A,$1D,$58,$0A,$1D,$76,$0A,$1D,$94
    .byte $0A,$60,$60,$BD,$78,$08,$85,$12,$BD,$96,$08,$85,$13,$BD,$D2,$08
    .byte $85,$14,$BD,$F0,$08,$85,$15,$60,$85,$0F,$29,$80,$F0,$02,$A9,$FF
    .byte $85,$0E,$BD,$68,$09,$29,$80,$C9,$80,$BD,$B0,$0C,$90,$03,$BD,$74
    .byte $0C,$18,$7D,$78,$08,$85,$12,$BD,$96,$08,$69,$00,$85,$13,$A5,$12
    .byte $18,$65,$0F,$85,$12,$A5,$13,$65,$0E,$85,$13,$BD,$D2,$08,$85,$14
    .byte $BD,$F0,$08,$85,$15,$60,$BD,$68,$09,$29,$80,$C9,$80,$BD,$74,$0C
    .byte $90,$03,$BD,$B0,$0C,$85,$0F,$BD,$78,$08,$38,$E5,$0F,$85,$12,$BD
    .byte $96,$08,$E9,$00,$85,$13,$BD,$D2,$08,$85,$14,$BD,$F0,$08,$85,$15
    .byte $60,$BD,$78,$08,$85,$12,$BD,$96,$08,$85,$13,$BD,$68,$09,$29,$40
    .byte $C9,$40,$BD,$CE,$0C,$90,$03,$BD,$92,$0C,$18,$7D,$D2,$08,$85,$14
    .byte $BD,$F0,$08,$69,$00,$85,$15,$60,$BD,$78,$08,$85,$12,$BD,$96,$08
    .byte $85,$13,$BD,$68,$09,$29,$40,$C9,$40,$BD,$92,$0C,$90,$03,$BD,$CE
    .byte $0C,$85,$0F,$BD,$D2,$08,$38,$E5,$0F,$85,$14,$BD,$F0,$08,$E9,$00
    .byte $85,$15,$60,$BD,$68,$09,$29,$80,$C9,$80,$BD,$B0,$0C,$90,$03,$BD
    .byte $74,$0C,$18,$7D,$78,$08,$85,$12,$BD,$96,$08,$69,$00,$85,$13,$BD
    .byte $68,$09,$29,$40,$C9,$40,$BD,$CE,$0C,$90,$03,$BD,$92,$0C,$18,$7D
    .byte $D2,$08,$85,$14,$BD,$F0,$08,$69,$00,$85,$15,$60,$BD,$68,$09,$29
    .byte $80,$C9,$80,$BD,$B0,$0C,$90,$03,$BD,$74,$0C,$18,$7D,$78,$08,$85
    .byte $12,$BD,$96,$08,$69,$00,$85,$13,$BD,$68,$09,$29,$40,$C9,$40,$BD
    .byte $92,$0C,$90,$03,$BD,$CE,$0C,$85,$0F,$BD,$D2,$08,$38,$E5,$0F,$85
    .byte $14,$BD,$F0,$08,$E9,$00,$85,$15,$60,$BD,$68,$09,$29,$80,$C9,$80
    .byte $BD,$74,$0C,$90,$03,$BD,$B0,$0C,$85,$0F,$BD,$78,$08,$38,$E5,$0F
    .byte $85,$12,$BD,$96,$08,$E9,$00,$85,$13,$BD,$68,$09,$29,$40,$C9,$40
    .byte $BD,$CE,$0C,$90,$03,$BD,$92,$0C,$18,$7D,$D2,$08,$85,$14,$BD,$F0
    .byte $08,$69,$00,$85,$15,$60,$BD,$68,$09,$29,$80,$C9,$80,$BD,$74,$0C
    .byte $90,$03,$BD,$B0,$0C,$85,$0F,$BD,$78,$08,$38,$E5,$0F,$85,$12,$BD
    .byte $96,$08,$E9,$00,$85,$13,$BD,$68,$09,$29,$40,$C9,$40,$BD,$92,$0C
    .byte $90,$03,$BD,$CE,$0C,$85,$0F,$BD,$D2,$08,$38,$E5,$0F,$85,$14,$BD
    .byte $F0,$08,$E9,$00,$85,$15,$60,$A9,$00,$85,$0E,$20,$F4,$F4,$B0,$03
    .byte $20,$F2,$F5,$60,$BD,$44,$0F,$C9,$FF,$D0,$02,$18,$60,$A8,$B9,$66
    .byte $0B,$29,$30,$D0,$02,$18,$60,$B9,$68,$09,$29,$80,$C9,$80,$B9,$08
    .byte $0F,$90,$03,$B9,$CC,$0E,$18,$79,$78,$08,$18,$E5,$13,$B0,$02,$18
    .byte $60,$B9,$68,$09,$29,$80,$C9,$80,$B9,$CC,$0E,$90,$03,$B9,$08,$0F
    .byte $49,$FF,$18,$69,$01,$18,$79,$78,$08,$38,$E5,$13,$90,$02,$18,$60
    .byte $49,$FF,$18,$69,$01,$4A,$4A,$4A,$85,$07,$B9,$68,$09,$29,$40,$C9
    .byte $40,$B9,$26,$0F,$90,$03,$B9,$EA,$0E,$18,$79,$D2,$08,$18,$E5,$12
    .byte $B0,$02,$18,$60,$B9,$68,$09,$29,$40,$C9,$40,$B9,$EA,$0E,$90,$03
    .byte $B9,$08,$0F,$49,$FF,$18,$69,$01,$18,$79,$D2,$08,$38,$E5,$12,$90
    .byte $02,$18,$60,$49,$FF,$18,$69,$01,$4A,$4A,$4A,$85,$06,$B9,$CC,$0E
    .byte $18,$79,$08,$0F,$4A,$4A,$4A,$85,$0F,$B9,$68,$09,$29,$80,$F0,$07
    .byte $A5,$0F,$18,$E5,$07,$85,$07,$B9,$EA,$0E,$18,$79,$26,$0F,$4A,$4A
    .byte $4A,$85,$0E,$B9,$68,$09,$29,$40,$F0,$07,$A5,$0E,$18,$E5,$06,$85
    .byte $06,$A5,$07,$F0,$0B,$A5,$06,$18,$65,$0E,$85,$06,$C6,$07,$D0,$F1
    .byte $B9
; data region $32F5D1-$32F603 (unused): middle of the never-run routine $F4F4 (reads another object's map pointer $0C38/$0C56 with MapRom8000) and the start of $F5F2, called only from $F4F1 in the same block
    .byte $EC,$0C,$85,$30,$20,$21,$E9,$B9,$38,$0C,$85,$04,$B9,$56,$0C,$85
    .byte $05,$A4,$06,$B1,$04,$85,$0E,$BD,$EC,$0C,$85,$30,$20,$21,$E9,$38
    .byte $60,$A5,$81,$85,$30,$20,$21,$E9,$A5,$13,$85,$00,$A5,$6F,$85,$01
    .byte $20,$91,$EB,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$78,$85,$04,$C8,$B1
    .byte $78,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A,$4A,$18
    .byte $65,$0F,$A8,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05
    .byte $A5,$12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29,$08,$4A,$4A,$4A,$18
    .byte $65,$0F,$A8,$B1,$04,$85,$0E,$60,$A9,$00,$20
; data region $32F65C-$32F7FF (unused): never-run map collision routines: $F659 (dispatches with JumpTableA $E8E0 to the inline words $F672, $F751, $F75B, $F75D, $F778), $F672-$F750, $F751, $F75D, $F778, $F793 and $F7C8 (the same set as Dragon's Tail's $F12F-$F303); all decode cleanly; no JSR/JMP operand or word from live code in banks 195-197
    .byte $38,$F3,$20,$E7,$F4,$A5,$0E,$29,$07,$20,$E0,$E8,$72,$F6,$51,$F7
    .byte $5B,$F7,$5D,$F7,$78,$F7,$A9,$F8,$20,$38,$F3,$20,$E7,$F4,$A5,$0E
    .byte $29,$07,$C9,$03,$D0,$15,$BD,$78,$08,$18,$69,$F8,$9D,$78,$08,$BD
    .byte $96,$08,$69,$FF,$9D,$96,$08,$20,$5D,$F7,$60,$A9,$F8,$20,$38,$F3
    .byte $20,$E7,$F4,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$78,$08,$18,$69
    .byte $F8,$9D,$78,$08,$BD,$96,$08,$69,$FF,$9D,$96,$08,$20,$78,$F7,$60
    .byte $A9,$08,$20,$38,$F3,$20,$E7,$F4,$A5,$0E,$29,$07,$C9,$01,$D0,$15
    .byte $BD,$78,$08,$18,$69,$08,$9D,$78,$08,$BD,$96,$08,$69,$00,$9D,$96
    .byte $08,$20,$51,$F7,$60,$A9,$08,$20,$38,$F3,$20,$E7,$F4,$A5,$0E,$29
    .byte $07,$C9,$03,$D0,$15,$BD,$78,$08,$18,$69,$08,$9D,$78,$08,$BD,$96
    .byte $08,$69,$00,$9D,$96,$08,$20,$5D,$F7,$60,$A9,$08,$20,$38,$F3,$20
    .byte $E7,$F4,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$78,$08,$18,$69,$08
    .byte $9D,$78,$08,$BD,$96,$08,$69,$00,$9D,$96,$08,$20,$78,$F7,$60,$20
    .byte $F3,$F3,$20,$E7,$F4,$A5,$0E,$29,$07,$C9,$01,$D0,$04,$20,$51,$F7
    .byte $60,$20,$2C,$F4,$20,$E7,$F4,$A5,$0E,$29,$07,$C9,$01,$D0,$04,$20
    .byte $51,$F7,$60,$18,$60,$BD,$78,$08,$29,$F8,$9D,$78,$08,$38,$60,$18
    .byte $60,$BD,$D2,$08,$29,$07,$85,$10,$BD,$78,$08,$29,$F8,$85,$11,$A5
    .byte $11,$18,$69,$07,$38,$E5,$10,$9D,$78,$08,$38,$60,$BD,$D2,$08,$29
    .byte $07,$85,$10,$BD,$78,$08,$29,$F8,$85,$11,$A5,$11,$18,$69,$00,$18
    .byte $65,$10,$9D,$78,$08,$38,$60,$BD,$DC,$0D,$C9,$80,$B0,$16,$20,$F3
    .byte $F3,$20,$E7,$F4,$A5,$0E,$29,$07,$C9,$02,$D0,$1E,$20,$A0,$F1,$20
    .byte $82,$F1,$38,$60,$20,$2C,$F4,$20,$E7,$F4,$A5,$0E,$29,$07,$C9,$02
    .byte $D0,$08,$20,$A0,$F1,$20,$82,$F1,$38,$60,$18,$60,$A5,$36,$29,$01
    .byte $F0,$13,$A5,$36,$29,$FD,$09,$01,$85,$36,$BD,$B2,$0A,$29,$FD,$09
    .byte $01,$9D,$B2,$0A,$60,$A5,$36,$29,$02,$F0,$12,$A5,$36,$29,$FD,$09
    .byte $01,$85,$36,$BD,$B2,$0A,$29,$FE,$09,$02,$9D,$B2,$0A,$60,$BD,$B2
    .byte $0A,$29,$01,$F0
; data region $32F800-$32F890 (unused): bank 197 $F800-$F890: never-run kernel code between the lines for $32F65C and $32F891: the rest of routine $F7FA from the operand of its BEQ $F814 (clears bit 0 of $0AB2,X and bits 6 and 1 of $0968,X, RTS at $F813; $F814-$F82D sets them from bit 1), the routine $F82E-$F851 (when $87 is $80: JSR $F852, and for an object with $0AB2,X bit 6 JSR $F880, JSR $F8B6, the object's $0D82/$0DDC,X into $7E/$7F, JSR $F8EC), its helper $F852-$F87F (JSR $F3F3 or $F42C, then $F1A0/$F182 when $12 is outside $08-$F7) and the start of $F880 up to the opcode of CMP #$78 at $F890; every byte decodes in line with the code before and after it. Nothing refers to $F82E (no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 190-197), $F7FA is called only by JSR $F7FA at $F965 in the never-run routine $F94D, and $F852 and $F880 only from $F82E ($F835, $F83F). The read flags on $F800-$F806, $F870 and $F890 do not mark a table (tools/tablegaps.py took the unflagged bytes between them for table gaps): no decoded instruction or pointer addresses these bytes as data, and what read them was not traced
    .byte $13,$BD,$B2,$0A,$29,$FE,$9D,$B2,$0A,$BD,$68,$09,$29,$BF,$29,$FD
    .byte $9D,$68,$09,$60,$BD,$B2,$0A,$29,$02,$F0,$12,$BD,$B2,$0A,$29,$FD
    .byte $9D,$B2,$0A,$BD,$68,$09,$09,$40,$09,$02,$9D,$68,$09,$60,$A5,$87
    .byte $C9,$80,$D0,$1D,$20,$52,$F8,$BD,$B2,$0A,$29,$40,$F0,$13,$20,$80
    .byte $F8,$20,$B6,$F8,$BD,$82,$0D,$85,$7E,$BD,$DC,$0D,$85,$7F,$20,$EC
    .byte $F8,$60,$BD,$DC,$0D,$C9,$80,$B0,$10,$20,$F3,$F3,$A5,$12,$C9,$F8
    .byte $90,$06,$20,$A0,$F1,$20,$82,$F1,$60,$BD,$DC,$0D,$C9,$80,$90,$F9
    .byte $20,$2C,$F4,$A5,$12,$C9,$08,$B0,$06,$20,$A0,$F1,$20,$82,$F1,$60
    .byte $BD,$82,$0D,$C9,$80,$B0,$13,$A5,$80,$29,$04,$F0,$07,$BD,$78,$08
    .byte $C9
; data region $32F891-$32F90A (unused): bank 197 $F891-$F90A: never-run kernel code, from the operand byte of CMP #$78 at $F890 to the operand byte of BEQ $F91C at $F909: the tail of routine $F880 (BCS $F89A, LDA #$00, STA $0D82,X, RTS at $F899), its second half $F89A-$F8B5 (LDA $0D82,X, CMP #$80, BCC, LDA $80, AND #$08, ... RTS), the twin pair $F8B6-$F8CF / $F8D0-$F8EB for $0DDC,X and $08D2,X (AND #$01 / AND #$02), and the start of $F8EC (LDA $80, AND #$04, BEQ $F905, LDA $0878,X, SEC, SBC $7E, CMP #$78, ... STA $7E, LDA $80, AND #$08, BEQ); every byte decodes in line with the code before and after it (the instruction stream continues into the code noted at $F90B); the entries are reached only from the never-run routine $F82E: JSR $F880 at $F83E, JSR $F8B6 at $F841, JSR $F8EC at $F84E, the branches at $F885/$F892 to $F89A and at $F8BB/$F8C8 to $F8D0; nothing refers to $F82E, and no other JSR/JMP operand, pointer word or lo/hi immediate pair in banks 190-197 gives $F880, $F89A, $F8B6, $F8D0 or $F8EC (the pair $80,$F8 at file $324137 is in graphics bank 192; the bytes $D0,$F8 found in decoded code are BNE instructions with offset -8); no instruction in the range ran in the recordings; the one flag, on $F90A, is the discarded read of the page-crossing branch at $F9B7
    .byte $78,$B0,$06,$A9,$00,$9D,$82,$0D,$60,$BD,$82,$0D,$C9,$80,$90,$14
    .byte $A5,$80,$29,$08,$F0,$09,$BD,$78,$08,$C9,$78,$F0,$07,$90,$05,$A9
    .byte $00,$9D,$82,$0D,$60,$BD,$DC,$0D,$C9,$80,$B0,$13,$A5,$80,$29,$01
    .byte $F0,$07,$BD,$D2,$08,$C9,$80,$B0,$06,$A9,$00,$9D,$DC,$0D,$60,$BD
    .byte $DC,$0D,$C9,$80,$90,$14,$A5,$80,$29,$02,$F0,$09,$BD,$D2,$08,$C9
    .byte $80,$F0,$07,$90,$05,$A9,$00,$9D,$DC,$0D,$60,$A5,$80,$29,$04,$F0
    .byte $13,$BD,$78,$08,$38,$E5,$7E,$C9,$78,$F0,$09,$90,$07,$A5,$7E,$18
    .byte $69,$01,$85,$7E,$A5,$80,$29,$08,$F0,$11
; data region $32F90B-$32F9A5 (unused): never-run code at the end of the block $F30F-$F9A5: $F90B-$F94C is not a routine of its own but the rest of $F8EC (the fall-through of BEQ $F91C at $F909, see the line for $32F891; RTS at $F94C), followed by the two routines $F94D (calls $F182 and $F7FA) and $F969 (like Dragon's Tail's $F43F/$F468); decode cleanly; no JSR/JMP operand, word or immediate pair for it in banks 195-197
    .byte $BD,$78,$08,$38,$E5,$7E,$C9,$78,$B0,$07,$A5,$7E,$38,$E9,$01,$85
    .byte $7E,$A5,$80,$29,$04,$F0,$13,$BD,$D2,$08,$38,$E5,$7F,$C9,$80,$F0
    .byte $09,$90,$07,$A5,$7F,$18,$69,$01,$85,$7F,$A5,$80,$29,$02,$F0,$11
    .byte $BD,$D2,$08,$38,$E5,$7F,$C9,$80,$B0,$07,$A5,$7F,$38,$E9,$01,$85
    .byte $7F,$60,$20,$82,$F1,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D,$58,$0A
    .byte $A9,$01,$9D,$76,$0A,$A9,$00,$9D,$94,$0A,$20,$FA,$F7,$60,$BD,$1C
    .byte $0A,$29,$80,$F0,$29,$BD,$78,$08,$38,$E9,$18,$C9,$08,$B0,$09,$A9
    .byte $00,$9D,$1C,$0A,$9D,$3A,$0A,$60,$A5,$36,$29,$80,$D0,$08,$A9,$00
    .byte $9D,$1C,$0A,$9D,$3A,$0A,$60,$BD,$1C,$0A,$29,$80,$D0,$0C,$BD,$1C
    .byte $0A,$C9,$07,$90,$05,$A9,$00,$9D,$FE,$09,$60
DrawObjects:
    LDA NMIFlag                 ; F9A6
    ORA #$20                    ; F9A8
    STA NMIFlag                 ; F9AA
    LDX #$00                    ; F9AC
    STX CurObjSlot              ; F9AE
LF9B0:
    LDX CurObjSlot              ; F9B0
    LDA ObjConvert,X            ; F9B2
    AND #$C0                    ; F9B5
    BEQ LFA0A                   ; F9B7
    LDA ObjFrame,X              ; F9B9
    CMP #$FF                    ; F9BC
    BEQ LFA0A                   ; F9BE
    LDA ObjMoveMask,X           ; F9C0
    AND #$80                    ; F9C3
    BNE LF9E7                   ; F9C5
    LDA ObjYLo,X                ; F9C7
    SEC                         ; F9CA
    SBC CameraY                 ; F9CB
    STA ObjDispY,X              ; F9CD
    LDA ObjYHi,X                ; F9D0
    SBC CameraY+1               ; F9D3
    BNE LFA0A                   ; F9D5
    LDA ObjXLo,X                ; F9D7
    SEC                         ; F9DA
    SBC CameraX                 ; F9DB
    STA ObjDispX,X              ; F9DD
    LDA ObjXHi,X                ; F9E0
    SBC CameraX+1               ; F9E3
    BNE LFA0A                   ; F9E5
LF9E7:
    LDA ObjDispY,X              ; F9E7
    STA SpawnY                  ; F9EA
    LDA ObjDispX,X              ; F9ED
    STA SpawnX                  ; F9F0
    LDA ObjFlags,X              ; F9F3
    STA SpawnFlags              ; F9F6
    LDA ObjSpriteAttr,X         ; F9F9
    STA SpawnSpriteAttr         ; F9FC
    LDA ObjFrameBank,X          ; F9FF
    STA Addr8000Bank            ; FA02
    JSR MapRom8000              ; FA04
    JSR DrawOneObject           ; FA07
LFA0A:
    LDX CurObjSlot              ; FA0A
    INX                         ; FA0C
    STX CurObjSlot              ; FA0D
    CPX #$1E                    ; FA0F
    BNE LF9B0                   ; FA11
    LDA NMIFlag                 ; FA13
    AND #$DF                    ; FA15
    STA NMIFlag                 ; FA17
    RTS                         ; FA19
DrawOneObject:
; evidence: looks up the sprite definition at $E001 by object type $094A,X, sets CHR banks and palettes, then calls DrawObjectSprites
    LDA ObjFrame,X              ; FA1A
    ASL A                       ; FA1D
    TAY                         ; FA1E
    LDA LE001,Y                 ; FA1F
    STA $04                     ; FA22
    LDA LE001+1,Y               ; FA24
    STA $05                     ; FA27
    BCC LFA35                   ; FA29
    LDA LE101,Y                 ; FA2B
    STA $04                     ; FA2E
    LDA LE102,Y                 ; FA30
    STA $05                     ; FA33
LFA35:
    LDA ObjHitClass,X           ; FA35
    AND #$80                    ; FA38
    BEQ LFA4D                   ; FA3A
    JSR SetObjectChrBanks       ; FA3C
    JSR SetObjectPalettes       ; FA3F
    JSR SetObjectHitbox         ; FA42
    LDA ObjHitClass,X           ; FA45
    AND #$7F                    ; FA48
    STA ObjHitClass,X           ; FA4A
LFA4D:
    JSR DrawObjectSprites       ; FA4D
    RTS                         ; FA50
SetObjectHitbox:
    LDY #$0A                    ; FA51
    LDA ($04),Y                 ; FA53
    STA ObjHitTop,X             ; FA55
    INY                         ; FA58
    LDA ($04),Y                 ; FA59
    STA ObjHitLeft,X            ; FA5B
    INY                         ; FA5E
    LDA ($04),Y                 ; FA5F
    STA ObjHitBottom,X          ; FA61
    INY                         ; FA64
    LDA ($04),Y                 ; FA65
    STA ObjHitRight,X           ; FA67
    INY                         ; FA6A
    LDA ($04),Y                 ; FA6B
    STA ObjHitTop2,X            ; FA6D
    INY                         ; FA70
    LDA ($04),Y                 ; FA71
    STA ObjHitLeft2,X           ; FA73
    INY                         ; FA76
    LDA ($04),Y                 ; FA77
    STA ObjHitBottom2,X         ; FA79
    INY                         ; FA7C
    LDA ($04),Y                 ; FA7D
    STA ObjHitRight2,X          ; FA7F
    RTS                         ; FA82
SetObjectChrBanks:
    LDY #$00                    ; FA83
    LDA ($04),Y                 ; FA85
    STA $00                     ; FA87
    INY                         ; FA89
    LDA ($04),Y                 ; FA8A
    STA $01                     ; FA8C
SetSpriteChrBanks:
    LSR $01                     ; FA8E
    ROR $00                     ; FA90
    LSR $01                     ; FA92
    ROR $00                     ; FA94
    LSR $01                     ; FA96
    ROR $00                     ; FA98
    LSR $01                     ; FA9A
    ROR $00                     ; FA9C
    LSR $01                     ; FA9E
    ROR $00                     ; FAA0
    LSR $01                     ; FAA2
    ROR $00                     ; FAA4
    LDA Reg2010_Shadow          ; FAA6
    AND #$08                    ; FAA8
    BEQ LFAB7                   ; FAAA
    LDA LaunchChrBase           ; FAAC
    ASL A                       ; FAAE
    CLC                         ; FAAF
    .byte $69
; data region $32FAB1-$32FAB6 (code): code reachable from executed code but not decoded: CLC fall-through at $FAAF, reached by BEQ fall-through at $FAAA
    .byte $02,$18,$65,$00,$85,$00
LFAB7:
    LDA Reg2010_Shadow          ; FAB7
    AND #$08                    ; FAB9
    BNE LFACB                   ; FABB
    LDA LaunchChrBase           ; FABD
    ASL A                       ; FABF
    CLC                         ; FAC0
    ADC #$02                    ; FAC1
    ASL A                       ; FAC3
    ASL A                       ; FAC4
    ASL A                       ; FAC5
    CLC                         ; FAC6
    ADC $00                     ; FAC7
    STA $00                     ; FAC9
LFACB:
    LDA SpawnSpriteAttr         ; FACB
    AND #$07                    ; FACE
    STA $01                     ; FAD0
    LDA SpawnSpriteAttr         ; FAD2
    AND #$F0                    ; FAD5
    LSR A                       ; FAD7
    LSR A                       ; FAD8
    LSR A                       ; FAD9
    LSR A                       ; FADA
    LSR A                       ; FADB
    LSR A                       ; FADC
    TAY                         ; FADD
LFADE:
    LDA $00                     ; FADE
    STA a:ChrBank1000,Y         ; FAE0
    INY                         ; FAE3
    TYA                         ; FAE4
    AND #$03                    ; FAE5
    TAY                         ; FAE7
    INC $00                     ; FAE8
    DEC $01                     ; FAEA
    BNE LFADE                   ; FAEC
    RTS                         ; FAEE
SetObjectPalettes:
    LDX #$00                    ; FAEF
    LDY #$02                    ; FAF1
    STY $03                     ; FAF3
SetObjectPalettesNext:
    LDY $03                     ; FAF5
    LDA ($04),Y                 ; FAF7
    STA $00                     ; FAF9
    INY                         ; FAFB
    LDA ($04),Y                 ; FAFC
    STA $01                     ; FAFE
    INY                         ; FB00
    STY $03                     ; FB01
    LDA $00                     ; FB03
    ORA $01                     ; FB05
    BNE LFB0C                   ; FB07
    JMP LFB9B                   ; FB09
LFB0C:
    LDA $03                     ; FB0C
    SEC                         ; FB0E
    SBC #$04                    ; FB0F
    ASL A                       ; FB11
    CLC                         ; FB12
    ADC #$10                    ; FB13
    TAX                         ; FB15
    LDY #$00                    ; FB16
    INY                         ; FB18
    INX                         ; FB19
    LDA ($00),Y                 ; FB1A
    INY                         ; FB1C
    STA PaletteBuffer,X         ; FB1D
    INX                         ; FB20
    LDA ($00),Y                 ; FB21
    INY                         ; FB23
    STA PaletteBuffer,X         ; FB24
    INX                         ; FB27
    LDA ($00),Y                 ; FB28
    INY                         ; FB2A
    STA PaletteBuffer,X         ; FB2B
    INX                         ; FB2E
    TXA                         ; FB2F
    SEC                         ; FB30
    SBC #$04                    ; FB31
    CLC                         ; FB33
    ADC #$20                    ; FB34
    TAX                         ; FB36
    LDA ($00),Y                 ; FB37
    INY                         ; FB39
    STA PaletteBuffer,X         ; FB3A
    INX                         ; FB3D
    LDA ($00),Y                 ; FB3E
    INY                         ; FB40
    STA PaletteBuffer,X         ; FB41
    INX                         ; FB44
    LDA ($00),Y                 ; FB45
    INY                         ; FB47
    STA PaletteBuffer,X         ; FB48
    INX                         ; FB4B
    LDA ($00),Y                 ; FB4C
    INY                         ; FB4E
    STA PaletteBuffer,X         ; FB4F
    INX                         ; FB52
    TXA                         ; FB53
    SEC                         ; FB54
    SBC #$04                    ; FB55
    CLC                         ; FB57
    ADC #$20                    ; FB58
    TAX                         ; FB5A
    LDA ($00),Y                 ; FB5B
    INY                         ; FB5D
    STA PaletteBuffer,X         ; FB5E
    INX                         ; FB61
    LDA ($00),Y                 ; FB62
    INY                         ; FB64
    STA PaletteBuffer,X         ; FB65
    INX                         ; FB68
    LDA ($00),Y                 ; FB69
    INY                         ; FB6B
    STA PaletteBuffer,X         ; FB6C
    INX                         ; FB6F
    LDA ($00),Y                 ; FB70
    INY                         ; FB72
    STA PaletteBuffer,X         ; FB73
    INX                         ; FB76
    TXA                         ; FB77
    SEC                         ; FB78
    SBC #$04                    ; FB79
    CLC                         ; FB7B
    ADC #$20                    ; FB7C
    TAX                         ; FB7E
    LDA ($00),Y                 ; FB7F
    INY                         ; FB81
    STA PaletteBuffer,X         ; FB82
    INX                         ; FB85
    LDA ($00),Y                 ; FB86
    INY                         ; FB88
    STA PaletteBuffer,X         ; FB89
    INX                         ; FB8C
    LDA ($00),Y                 ; FB8D
    INY                         ; FB8F
    STA PaletteBuffer,X         ; FB90
    INX                         ; FB93
    LDA ($00),Y                 ; FB94
    INY                         ; FB96
    STA PaletteBuffer,X         ; FB97
    INX                         ; FB9A
LFB9B:
    LDY $03                     ; FB9B
    CPY #$0A                    ; FB9D
    BEQ LFBA4                   ; FB9F
    JMP SetObjectPalettesNext   ; FBA1
LFBA4:
    LDX CurObjSlot              ; FBA4
    RTS                         ; FBA6
DrawObjectSprites:
    LDY #$13                    ; FBA7
    LDA ($04),Y                 ; FBA9
    STA $06                     ; FBAB
    INY                         ; FBAD
LFBAE:
    LDX OAMRotate               ; FBAE
    LDA ($04),Y                 ; FBB0
    CLC                         ; FBB2
    ADC SpawnY                  ; FBB3
    STA OAMBuffer,X             ; FBB6
    INY                         ; FBB9
    LDA ($04),Y                 ; FBBA
    CLC                         ; FBBC
    ADC SpawnX                  ; FBBD
    STA OAMSprites+3,X          ; FBC0
    INY                         ; FBC3
    LDA SpawnSpriteAttr         ; FBC4
    AND #$F0                    ; FBC7
    CLC                         ; FBC9
    ADC ($04),Y                 ; FBCA
    STA OAMSprites+1,X          ; FBCC
    INY                         ; FBCF
    LDA SpawnFlags              ; FBD0
    AND #$21                    ; FBD3
    EOR ($04),Y                 ; FBD5
    STA OAMSprites+2,X          ; FBD7
    INY                         ; FBDA
    LDA SpawnX                  ; FBDB
    SEC                         ; FBDE
    SBC OAMSprites+3,X          ; FBDF
    BCS LFBE6                   ; FBE2
    EOR #$FF                    ; FBE4
LFBE6:
    CMP #$80                    ; FBE6
    BCC LFBEF                   ; FBE8
    LDA #$F4                    ; FBEA
    STA OAMBuffer,X             ; FBEC
LFBEF:
    LDA OAMRotate               ; FBEF
    CLC                         ; FBF1
    ADC #$C4                    ; FBF2
    STA OAMRotate               ; FBF4
    DEC $06                     ; FBF6
    BNE LFBAE                   ; FBF8
    RTS                         ; FBFA
ClrACTFun:
    LDA #$F8                    ; FBFB
    STA OAMBuffer               ; FBFD
    STA OAMSprites+4            ; FC00
    STA OAMSprites+8            ; FC03
    STA OAMSprites+12           ; FC06
    STA OAMSprites+16           ; FC09
    STA OAMSprites+20           ; FC0C
    STA OAMSprites+24           ; FC0F
    STA OAMSprites+28           ; FC12
    STA OAMSprites+32           ; FC15
    STA OAMSprites+36           ; FC18
    STA OAMSprites+40           ; FC1B
    STA OAMSprites+44           ; FC1E
    STA OAMSprites+48           ; FC21
    STA OAMSprites+52           ; FC24
    STA OAMSprites+56           ; FC27
    STA OAMSprites+60           ; FC2A
    STA OAMSprites+64           ; FC2D
    STA OAMSprites+68           ; FC30
    STA OAMSprites+72           ; FC33
    STA OAMSprites+76           ; FC36
    STA OAMSprites+80           ; FC39
    STA OAMSprites+84           ; FC3C
    STA OAMSprites+88           ; FC3F
    STA OAMSprites+92           ; FC42
    STA OAMSprites+96           ; FC45
    STA OAMSprites+100          ; FC48
    STA OAMSprites+104          ; FC4B
    STA OAMSprites+108          ; FC4E
    STA OAMSprites+112          ; FC51
    STA OAMSprites+116          ; FC54
    STA OAMSprites+120          ; FC57
    STA OAMSprites+124          ; FC5A
    STA OAMSprites+128          ; FC5D
    STA OAMSprites+132          ; FC60
    STA OAMSprites+136          ; FC63
    STA OAMSprites+140          ; FC66
    STA OAMSprites+144          ; FC69
    STA OAMSprites+148          ; FC6C
    STA OAMSprites+152          ; FC6F
    STA OAMSprites+156          ; FC72
    STA OAMSprites+160          ; FC75
    STA OAMSprites+164          ; FC78
    STA OAMSprites+168          ; FC7B
    STA OAMSprites+172          ; FC7E
    STA OAMSprites+176          ; FC81
    STA OAMSprites+180          ; FC84
    STA OAMSprites+184          ; FC87
    STA OAMSprites+188          ; FC8A
    STA OAMSprites+192          ; FC8D
    STA OAMSprites+196          ; FC90
    STA OAMSprites+200          ; FC93
    STA OAMSprites+204          ; FC96
    STA OAMSprites+208          ; FC99
    STA OAMSprites+212          ; FC9C
    STA OAMSprites+216          ; FC9F
    STA OAMSprites+220          ; FCA2
    STA OAMSprites+224          ; FCA5
    STA OAMSprites+228          ; FCA8
    STA OAMSprites+232          ; FCAB
    STA OAMSprites+236          ; FCAE
    STA OAMSprites+240          ; FCB1
    STA OAMSprites+244          ; FCB4
    STA OAMSprites+248          ; FCB7
    STA OAMSprites+252          ; FCBA
    LDA OAMRotate               ; FCBD
    CLC                         ; FCBF
    ADC #$4C                    ; FCC0
    STA OAMRotate               ; FCC2
    RTS                         ; FCC4
DrawSpriteByIndex:
    ASL A                       ; FCC5
    TAY                         ; FCC6
    LDA LE001,Y                 ; FCC7
    STA $04                     ; FCCA
    LDA LE001+1,Y               ; FCCC
    STA $05                     ; FCCF
    BCC LFCDD                   ; FCD1
    LDA LE101,Y                 ; FCD3
    STA $04                     ; FCD6
    LDA LE102,Y                 ; FCD8
    STA $05                     ; FCDB
LFCDD:
    JSR DrawObjectSprites       ; FCDD
    RTS                         ; FCE0
; data region $32FCE1-$32FCE1 (unused): bank 197 $FCE1: opcode byte ($20) of JSR $FCEE, the first instruction of the routine $FCE1-$FCED that nothing calls (JSR $FCEE, JSR $FCF6, JSR $FCFE, JSR $FD06, RTS), the rest of which is noted at $FCE2; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 190-197 gives $FCE1 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $FCE0
    .byte $20
; data region $32FCE2-$32FD0B (unused): the rest of $FCE1, which calls four palette loaders $FCEE/$FCF6/$FCFE/$FD06 (LDY #$00/$10/$20/$30, LDX #$00/$04/$08/$0C, JSR CopyPaletteBlock), none reached by live code; the words $FCFE in banks 190/192 are graphics; no JSR/JMP operand, word or immediate pair for it in banks 195-197
    .byte $EE,$FC,$20,$F6,$FC,$20,$FE,$FC,$20,$06,$FD,$60,$A0,$00,$A2,$00
    .byte $20,$0E,$FD,$60,$A0,$10,$A2,$04,$20,$0E,$FD,$60,$A0,$20,$A2,$08
    .byte $20,$0E,$FD,$60,$A0,$30,$A2,$0C,$20,$0E,$FD,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; FD0E
    STA PaletteBytes+16,X       ; FD10
    INY                         ; FD13
    LDA ($04),Y                 ; FD14
    STA PaletteBytes+17,X       ; FD16
    INY                         ; FD19
    LDA ($04),Y                 ; FD1A
    STA PaletteBytes+18,X       ; FD1C
    INY                         ; FD1F
    LDA ($04),Y                 ; FD20
    STA PaletteBytes+19,X       ; FD22
    INY                         ; FD25
    LDA ($04),Y                 ; FD26
    STA PaletteBytes+48,X       ; FD28
    INY                         ; FD2B
    LDA ($04),Y                 ; FD2C
    STA PaletteBytes+49,X       ; FD2E
    INY                         ; FD31
    LDA ($04),Y                 ; FD32
    STA PaletteBytes+50,X       ; FD34
    INY                         ; FD37
    LDA ($04),Y                 ; FD38
    STA PaletteBytes+51,X       ; FD3A
    INY                         ; FD3D
    LDA ($04),Y                 ; FD3E
    STA PaletteBytes+80,X       ; FD40
    INY                         ; FD43
    LDA ($04),Y                 ; FD44
    STA PaletteBytes+81,X       ; FD46
    INY                         ; FD49
    LDA ($04),Y                 ; FD4A
    STA PaletteBytes+82,X       ; FD4C
    INY                         ; FD4F
    LDA ($04),Y                 ; FD50
    STA PaletteBytes+83,X       ; FD52
    INY                         ; FD55
    LDA ($04),Y                 ; FD56
    STA PaletteBytes+112,X      ; FD58
    INY                         ; FD5B
    LDA ($04),Y                 ; FD5C
    STA PaletteBytes+113,X      ; FD5E
    INY                         ; FD61
    LDA ($04),Y                 ; FD62
    STA PaletteBytes+114,X      ; FD64
    INY                         ; FD67
    LDA ($04),Y                 ; FD68
    STA PaletteBytes+115,X      ; FD6A
    LDA PaletteBuffer,X         ; FD6D
    STA PaletteBytes+16,X       ; FD70
    RTS                         ; FD73
ProMain:
    CLD                         ; FD74
    SEI                         ; FD75
    LDX #$FF                    ; FD76
    TXS                         ; FD78
    LDA #$00                    ; FD79
    STA PPUCTRL                 ; FD7B
    STA PPUMASK                 ; FD7E
    STA PPUSCROLL               ; FD81
    STA PPUSCROLL               ; FD84
    STA VT_TIMER_IRQOFF         ; FD87
    LDX #$02                    ; FD8A
LFD8C:
    BIT PPUSTATUS               ; FD8C
    BPL LFD8C                   ; FD8F
LFD91:
    BIT PPUSTATUS               ; FD91
    BMI LFD91                   ; FD94
    DEX                         ; FD96
    BNE LFD8C                   ; FD97
    LDA #$C0                    ; FD99
    STA JOY2                    ; FD9B
    LDX #$00                    ; FD9E
    LDA #$3F                    ; FDA0
    STA PPUADDR                 ; FDA2
    LDA #$00                    ; FDA5
    STA PPUADDR                 ; FDA7
LFDAA:
    LDA #$3F                    ; FDAA
    STA PPUDATA                 ; FDAC
    DEX                         ; FDAF
    BNE LFDAA                   ; FDB0
    LDA #$20                    ; FDB2
    STA PPUADDR                 ; FDB4
    LDA #$00                    ; FDB7
    STA PPUADDR                 ; FDB9
    LDX #$00                    ; FDBC
    LDY #$00                    ; FDBE
LFDC0:
    LDA #$00                    ; FDC0
    STA PPUDATA                 ; FDC2
    INY                         ; FDC5
    BNE LFDC0                   ; FDC6
    INX                         ; FDC8
    CPX #$10                    ; FDC9
    BNE LFDC0                   ; FDCB
    LDA #$00                    ; FDCD
    LDX #$00                    ; FDCF
LFDD1:
    STA $00,X                   ; FDD1
    STA OAMBuffer,X             ; FDD3
    STA VramQueue,X             ; FDD6
    STA PaletteBuffer,X         ; FDD9
    STA PlayModeIndex,X         ; FDDC
    STA $0600,X                 ; FDDF
    STA SndMuteRequest,X        ; FDE2
    INX                         ; FDE5
    BNE LFDD1                   ; FDE6
    LDA MenuArg2018             ; FDE8
    STA Reg2018_Shadow          ; FDEB
    LDA MenuArgChrBase          ; FDED
    STA LaunchChrBase           ; FDF0
    LDA MenuArgSubGame          ; FDF2
    STA LaunchSubGame           ; FDF5
    LDA #$00                    ; FDF7
    STA SND_CHN                 ; FDF9
    LDA #<NMIAPPFun             ; FDFC
    STA NMIFunPtr               ; FDFE
    LDA #>NMIAPPFun             ; FE00
    STA NMIFunPtrHi             ; FE02
    LDA #<LFFAB                 ; FE04
    STA IRQFunPtr               ; FE06
    LDA #>LFFAB                 ; FE08
    STA IRQFunPtrHi             ; FE0A
    LDA #$00                    ; FE0C
    STA IRQEnable               ; FE0E
    LDA #$FF                    ; FE10
    STA PortC000Val             ; FE12
    LDA #$80                    ; FE14
    STA PPUCTRL                 ; FE16
    LDA #$1E                    ; FE19
    STA PPUMASK                 ; FE1B
    CLI                         ; FE1E
PM_L0:
    LDA NMIFlag                 ; FE1F
    ORA #$80                    ; FE21
    STA NMIFlag                 ; FE23
    JSR ClrACTFun               ; FE25
    JSR BiosKeyFun              ; FE28
    JSR AllEVTCVTFun            ; FE2B
    JSR AllEVTPosiFun           ; FE2E
    JSR RunStateMachine         ; FE31
    JSR CheckHitsSlot0vs1to19   ; FE34
    JSR CheckHitsSlots1to19vs24to25; FE37
    JSR PlayerRunFun            ; FE3A
    JSR AllEVTRunFunFrom1       ; FE3D
    JSR AllEVTActFunBanked      ; FE40
    JSR ClearHitFlags           ; FE43
    JSR DrawObjects             ; FE46
    LDA NMIFlag                 ; FE49
    AND #$7F                    ; FE4B
    STA NMIFlag                 ; FE4D
    JSR WaitNMI                 ; FE4F
    JMP PM_L0                   ; FE52
AllEVTCVTFun:
; evidence: same as AllEVTCVTFun in other modules; for each of 30 slots with $0AB2 bit 7, maps bank $0CEC,X at $A000 and calls EVTCVTFun
    LDX #$00                    ; FE55
LFE57:
    LDA ObjConvert,X            ; FE57
    AND #$80                    ; FE5A
    BEQ LFE69                   ; FE5C
    LDA ObjProBank,X            ; FE5E
    STA AddrA000Bank            ; FE61
    JSR MapRomA000              ; FE63
    JSR EVTCVTFun               ; FE66
LFE69:
    INX                         ; FE69
    CPX #$1E                    ; FE6A
    BNE LFE57                   ; FE6C
    RTS                         ; FE6E
AllEVTPosiFun:
; evidence: same as AllEVTPosiFun in other modules; for each of 30 slots with $0AB2 bit 6, calls EVTPosiFun
    LDX #$00                    ; FE6F
LFE71:
    LDA ObjConvert,X            ; FE71
    AND #$40                    ; FE74
    BEQ LFE7B                   ; FE76
    JSR EVTPosiFun              ; FE78
LFE7B:
    INX                         ; FE7B
    CPX #$1E                    ; FE7C
    BNE LFE71                   ; FE7E
    RTS                         ; FE80
PlayerRunFun:
    LDX #$00                    ; FE81
LFE83:
    LDA ObjConvert,X            ; FE83
    AND #$40                    ; FE86
    BEQ LFE95                   ; FE88
    LDA ObjProBank,X            ; FE8A
    STA AddrA000Bank            ; FE8D
    JSR MapRomA000              ; FE8F
    JSR EVTRunFun               ; FE92
LFE95:
    INX                         ; FE95
    CPX #$01                    ; FE96
    BNE LFE83                   ; FE98
    RTS                         ; FE9A
AllEVTRunFunFrom1:
; evidence: same as AllEVTRunFunFrom1 in other modules; slots 1-29 with $0AB2 bit 6: map bank $0CEC,X at $A000 and JSR EVTRunFun
    LDX #$01                    ; FE9B
LFE9D:
    LDA ObjConvert,X            ; FE9D
    AND #$40                    ; FEA0
    BEQ LFEAF                   ; FEA2
    LDA ObjProBank,X            ; FEA4
    STA AddrA000Bank            ; FEA7
    JSR MapRomA000              ; FEA9
    JSR EVTRunFun               ; FEAC
LFEAF:
    INX                         ; FEAF
    CPX #$1E                    ; FEB0
    BNE LFE9D                   ; FEB2
    RTS                         ; FEB4
AllEVTActFunBanked:
    LDA NMIFlag                 ; FEB5
    AND #$F7                    ; FEB7
    STA NMIFlag                 ; FEB9
    LDX #$00                    ; FEBB
LFEBD:
    LDA ObjConvert,X            ; FEBD
    AND #$40                    ; FEC0
    BEQ LFECF                   ; FEC2
    LDA ObjProBank,X            ; FEC4
    STA AddrA000Bank            ; FEC7
    JSR MapRomA000              ; FEC9
    JSR EVTActFun               ; FECC
LFECF:
    INX                         ; FECF
    CPX #$1E                    ; FED0
    BNE LFEBD                   ; FED2
    RTS                         ; FED4
; data region $32FED5-$32FED5 (unused): bank 197 $FED5: opcode byte ($A2) of LDX #$00, the first instruction of the routine $FED5-$FEF6 that nothing calls (LDX #$00, LDA $0AB2,X, AND #$40, BEQ $FEF1, LDA $0AEE,X, AND #$80, BNE $FEF1, LDA $0878,X, ... BNE $FED7, RTS), the rest of which is noted at $FED6; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 190-197 gives $FED5 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $FED4
    .byte $A2
; data region $32FED6-$32FEF6 (unused): the rest of an object loop at $FED5 (copies $0878/$08D2 to $090E/$092C for objects with $0AB2 bit 6 set and $0AEE bit 7 clear) that nothing calls; no JSR/JMP operand, word or immediate pair for it in banks 195-197
    .byte $00,$BD,$B2,$0A,$29,$40,$F0,$13,$BD,$EE,$0A,$29,$80,$D0,$0C,$BD
    .byte $78,$08,$9D,$0E,$09,$BD,$D2,$08,$9D,$2C,$09,$E8,$E0,$1E,$D0,$E1
    .byte $60
NMI:
    PHP                         ; FEF7
    PHA                         ; FEF8
    TXA                         ; FEF9
    PHA                         ; FEFA
    TYA                         ; FEFB
    PHA                         ; FEFC
    JSR JmpNMIFunPtr            ; FEFD
    LDA Addr8000Bank            ; FF00
    PHA                         ; FF02
    LDA #$0C                    ; FF03
    STA Addr8000Bank            ; FF05
    JSR MapRom8000              ; FF07
    JSR UpdateSound             ; FF0A
    PLA                         ; FF0D
    STA Addr8000Bank            ; FF0E
    JSR MapRom8000              ; FF10
    PLA                         ; FF13
    TAY                         ; FF14
    PLA                         ; FF15
    TAX                         ; FF16
    PLA                         ; FF17
    PLP                         ; FF18
    RTI                         ; FF19
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FF1A
; data region $32FF1D-$32FF1D (unused): a lone RTS after JmpNMIFunPtr's JMP (NMIFunPtr): no branch, call or word reaches $FF1D (the word at $3242BB is in a graphics bank)
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FF1E
    LDA #$00                    ; FF21
    STA NmiClearedBytes         ; FF23
    STA NmiClearedBytes+1       ; FF25
    STA NmiClearedBytes+2       ; FF27
    JSR RestartIrqTimer         ; FF29
    LDA PPUCTRL_Shadow          ; FF2C
    AND #$7F                    ; FF2E
    STA PPUCTRL                 ; FF30
    LDA PPUMASK_Shadow          ; FF33
    AND #$E7                    ; FF35
    STA PPUMASK                 ; FF37
    LDA NMIFlag                 ; FF3A
    AND #$80                    ; FF3C
    BNE LFF71                   ; FF3E
    LDA FrameCounter            ; FF40
    CLC                         ; FF42
    ADC #$01                    ; FF43
    STA FrameCounter            ; FF45
    LDA FrameCounterMid         ; FF47
    ADC #$00                    ; FF49
    STA FrameCounterMid         ; FF4B
    LDA FrameCounterHi          ; FF4D
    ADC #$00                    ; FF4F
    STA FrameCounterHi          ; FF51
    JSR WriteChrBanks           ; FF53
    JSR NmiVramBurst            ; FF56
    JSR UploadColumnFromStack   ; FF59
    JSR FlushVramQueue          ; FF5C
    JSR UploadPalette           ; FF5F
    LDA #$00                    ; FF62
    STA VT_DMACTRL              ; FF64
    LDA #$00                    ; FF67
    STA OAMADDR                 ; FF69
    LDA #$02                    ; FF6C
    STA OAMDMA                  ; FF6E
LFF71:
    LDA ScrollX                 ; FF71
    STA PPUSCROLL               ; FF73
    LDA ScrollY                 ; FF76
    STA PPUSCROLL               ; FF78
    LDA Reg4106_Shadow          ; FF7B
    STA VT_4106                 ; FF7D
    LDA Reg2010_Shadow          ; FF80
    STA VT_GFXCTRL1             ; FF82
    LDA Reg2018_Shadow          ; FF85
    STA VT_CHR_VA18             ; FF87
    LDA PPUCTRL_Shadow          ; FF8A
    ORA #$80                    ; FF8C
    STA PPUCTRL                 ; FF8E
    LDA PPUMASK_Shadow          ; FF91
    STA PPUMASK                 ; FF93
    RTS                         ; FF96
IRQ:
    PHP                         ; FF97
    PHA                         ; FF98
    TXA                         ; FF99
    PHA                         ; FF9A
    TYA                         ; FF9B
    PHA                         ; FF9C
    JSR JmpIRQFunPtr            ; FF9D
    PLA                         ; FFA0
    TAY                         ; FFA1
    PLA                         ; FFA2
    TAX                         ; FFA3
    PLA                         ; FFA4
    PLP                         ; FFA5
    RTI                         ; FFA6
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FFA7
    .byte $60
LFFAB:
    LDY #$0A                    ; FFAB
LFFAD:
    DEY                         ; FFAD
    BNE LFFAD                   ; FFAE
    LDA #$00                    ; FFB0
    STA VT_TIMER_IRQOFF         ; FFB2
    LDA IrqPpuAddrHi            ; FFB5
    STA PPUADDR                 ; FFB7
    LDA IrqPpuAddrLo            ; FFBA
    STA PPUADDR                 ; FFBC
    LDA IrqScrollX              ; FFBF
    STA PPUSCROLL               ; FFC1
    LDA IrqScrollY              ; FFC4
    STA PPUSCROLL               ; FFC6
    LDA IrqPPUCTRL              ; FFC9
    STA PPUCTRL                 ; FFCB
    LDA IrqPPUMASK              ; FFCE
    STA PPUMASK                 ; FFD0
    RTS                         ; FFD3
; data region $32FFD4-$32FFF9 (other): $00 fill between the last routine (RTS at $FFD3) and the NMI/reset/IRQ vectors at $FFFA
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $32FFFE-$32FFFF (table): the 6502 IRQ/BRK vector at $FFFE (the word IRQ, after the NMI and reset vectors that the CPU read); the CPU fetches it only on an IRQ or BRK, which no recording had
    .addr IRQ                   ; FFFE
