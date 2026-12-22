; Surfs Up -- bank $1E5, file $3CA000-$3CBFFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 2561, graphics 0, untouched 3614
.segment "BANK_1E5"

    .byte $0A
B1E5_8001:
    .addr B1E5_805F             ; 8001
    .addr B1E5_808F             ; 8003
    .addr B1E5_80BF             ; 8005
    .addr B1E5_80F3             ; 8007
    .addr B1E5_811F             ; 8009
    .addr B1E5_8157             ; 800B
    .addr B1E5_818F             ; 800D
    .addr B1E5_81C3             ; 800F
    .addr B1E5_81F7             ; 8011
    .addr B1E5_8237             ; 8013
    .addr B1E5_8273             ; 8015
    .addr B1E5_82B3             ; 8017
    .addr B1E5_82EB             ; 8019
    .addr B1E5_831F             ; 801B
    .addr B1E5_8353             ; 801D
    .addr B1E5_8387             ; 801F
    .addr B1E5_83BB             ; 8021
    .addr B1E5_842F             ; 8023
    .addr B1E5_845F             ; 8025
    .addr B1E5_848F             ; 8027
    .addr B1E5_84BF             ; 8029
    .addr B1E5_84F3             ; 802B
    .addr B1E5_8523             ; 802D
    .addr B1E5_8553             ; 802F
    .addr B1E5_8583             ; 8031
    .addr B1E5_85F7             ; 8033
    .addr B1E5_8613             ; 8035
    .addr B1E5_862F             ; 8037
    .addr B1E5_864B             ; 8039
    .addr B1E5_8667             ; 803B
    .addr B1E5_8683             ; 803D
    .addr B1E5_869F             ; 803F
    .addr B1E5_86BB             ; 8041
    .addr B1E5_86D7             ; 8043
    .addr B1E5_86FB             ; 8045
    .addr B1E5_871F             ; 8047
    .addr B1E5_8743             ; 8049
; data region $3CA04B-$3CA056 (table): sprite frame pointer table at $8001 of this bank, 47 words up to the first frame record, read by DrawSpriteRecord $F698 callers with the frame number
    .addr B1E5_875F             ; 804B
    .addr B1E5_877B             ; 804D
    .addr B1E5_8797             ; 804F
    .addr B1E5_87B3             ; 8051
    .addr B1E5_880F             ; 8053
    .addr B1E5_883B             ; 8055
    .addr B1E5_886B             ; 8057
    .addr B1E5_8897             ; 8059
    .addr B1E5_88BF             ; 805B
    .addr B1E5_88E7             ; 805D
B1E5_805F:
    .byte $00,$00
    .addr B1E5_83EF             ; 8061
    .byte $00,$00,$00,$00,$00,$00,$0C,$0B,$08,$07,$10,$10,$10,$10,$0E,$07
    .byte $F0,$F0,$01,$00,$F0,$F8,$03,$00,$F0,$00,$05,$00,$F0,$08,$07,$00
    .byte $00,$F0,$09,$00,$00,$F8,$0B,$00,$00,$00,$0D,$00
B1E5_808F:
    .byte $0E,$00
    .addr B1E5_83EF             ; 8091
    .byte $00,$00,$00,$00,$00,$00,$0C,$0B,$08,$07,$10,$10,$10,$10,$1C,$07
    .byte $F0,$F0,$0F,$00,$F0,$F8,$11,$00,$F0,$00,$13,$00,$F0,$08,$15,$00
    .byte $00,$F0,$17,$00,$00,$F8,$19,$00,$00,$00,$1B,$00
B1E5_80BF:
    .byte $1C,$00
    .addr B1E5_83EF             ; 80C1
    .byte $00,$00,$00,$00,$00,$00,$0C,$03,$08,$0F,$10,$10,$10,$10,$2C,$08
    .byte $F0,$F0,$1D,$00,$F0,$F8,$1F,$00,$F0,$00,$21,$00,$F0,$08,$23,$00
    .byte $00,$F0,$25,$00,$00,$F8,$27,$00,$00,$00,$29,$00,$00,$08,$2B,$00
B1E5_80F3:
    .byte $2C,$00
    .addr B1E5_83EF             ; 80F5
    .byte $00,$00,$00,$00,$00,$00,$0C,$03,$08,$0F
B1E5_8101:
    .byte $10
B1E5_8102:
    .byte $10,$10,$10,$38,$06,$F0,$F8,$2D,$00,$F0,$00,$2F,$00,$00,$F0,$31
    .byte $00,$00,$F8,$33,$00,$00,$00,$35,$00,$00,$08,$37,$00
B1E5_811F:
    .byte $40,$00
    .addr B1E5_83EF             ; 8121
    .byte $00,$00,$00,$00,$00,$00,$14,$0B,$00,$07,$18,$10,$18,$10,$12,$09
    .byte $E8,$F8,$01,$00,$E8,$00,$03,$00,$E8,$08,$05,$00,$F8,$F0,$07,$00
    .byte $F8,$F8,$09,$00,$F8,$00,$0B,$00,$F8,$08,$0D,$00,$08,$F8,$0F,$00
    .byte $08,$00,$11,$00
B1E5_8157:
    .byte $52,$00
    .addr B1E5_83EF             ; 8159
    .byte $00,$00,$00,$00,$00,$00,$14,$0B,$00,$07,$18,$10,$18,$10,$24,$09
    .byte $E8,$F8,$13,$00,$E8,$00,$15,$00,$E8,$08,$17,$00,$F8,$F0,$19,$00
    .byte $F8,$F8,$1B,$00,$F8,$00,$1D,$00,$F8,$08,$1F,$00,$08,$F8,$21,$00
    .byte $08,$00,$23,$00
B1E5_818F:
    .byte $64,$00
    .addr B1E5_83EF             ; 8191
    .byte $00,$00,$00,$00,$00,$00,$14,$0B,$00,$07,$18,$10,$18,$10,$34,$08
    .byte $E8,$F8,$25,$00,$E8,$00,$27,$00,$E8,$08,$29,$00,$F8,$F0,$2B,$00
    .byte $F8,$F8,$2D,$00,$F8,$00,$2F,$00,$08,$F8,$31,$00,$08,$00,$33,$00
B1E5_81C3:
    .byte $80,$00
    .addr B1E5_83EF             ; 81C5
    .byte $00,$00,$00,$00,$00,$00,$14,$0B,$00,$07,$18,$10,$18,$10,$10,$08
    .byte $E8,$F8,$01,$00,$E8,$00,$03,$00,$F8,$F0,$05,$00,$F8,$F8,$07,$00
    .byte $F8,$00,$09,$00,$F8,$08,$0B,$00,$08,$00,$0D,$00,$08,$08,$0F,$00
B1E5_81F7:
    .byte $90,$00
    .addr B1E5_83EF             ; 81F9
    .byte $00,$00,$00,$00,$00,$00,$14,$0B,$00,$07,$18,$10,$18,$10,$26,$0B
    .byte $E8,$F0,$11,$00,$E8,$F8,$13,$00,$E8,$00,$15,$00,$F8,$F0,$17,$00
    .byte $F8,$F8,$19,$00,$F8,$00,$1B,$00,$F8,$08,$1D,$00,$08,$F0,$1F,$00
    .byte $08,$F8,$21,$00,$08,$00,$23,$00,$08,$08,$25,$00
B1E5_8237:
    .byte $A6,$00
    .addr B1E5_83EF             ; 8239
    .byte $00,$00,$00,$00,$00,$00,$18,$0B,$F8,$07,$18,$10,$18,$10,$3A,$0A
    .byte $E8,$F0,$27,$00,$E8,$F8,$29,$00,$E8,$00,$2B,$00,$F8,$F0,$2D,$00
    .byte $F8,$F8,$2F,$00,$F8,$00,$31,$00,$08,$F0,$33,$00,$08,$F8,$35,$00
    .byte $08,$00,$37,$00,$08,$08,$39,$00
B1E5_8273:
    .byte $C0,$00
    .addr B1E5_83EF             ; 8275
    .byte $00,$00,$00,$00,$00,$00,$18,$0B,$F8,$07,$18,$10,$18,$10,$16,$0B
    .byte $E8,$F0,$01,$00,$E8,$F8,$03,$00,$E8,$00,$05,$00,$E8,$08,$07,$00
    .byte $F8,$F0,$09,$00,$F8,$F8,$0B,$00,$F8,$00,$0D,$00,$08,$F0,$0F,$00
    .byte $08,$F8,$11,$00,$08,$00,$13,$00,$08,$08,$15,$00
B1E5_82B3:
    .byte $D6,$00
    .addr B1E5_83EF             ; 82B5
    .byte $00,$00,$00,$00,$00,$00,$10,$0B,$00,$07,$18,$10,$18,$10,$28,$09
    .byte $E8,$08,$17,$00,$F8,$F0,$19,$00,$F8,$F8,$1B,$00,$F8,$00,$1D,$00
    .byte $F8,$08,$1F,$00,$08,$F0,$21,$00,$08,$F8,$23,$00,$08,$00,$25,$00
    .byte $08,$08,$27,$00
B1E5_82EB:
    .byte $E8,$00
    .addr B1E5_83EF             ; 82ED
    .byte $00,$00,$00,$00,$00,$00,$10,$0B,$00,$07,$18,$10,$18,$10,$38,$08
    .byte $F8,$F0,$29,$00,$F8,$F8,$2B,$00,$F8,$00,$2D,$00,$F8,$08,$2F,$00
    .byte $08,$F0,$31,$00,$08,$F8,$33,$00,$08,$00,$35,$00,$08,$08,$37,$00
B1E5_831F:
    .byte $00,$01
    .addr B1E5_83EF             ; 8321
    .byte $00,$00,$00,$00,$00,$00,$10,$0B,$00,$07,$18,$10,$18,$10,$0E,$08
    .byte $F8,$F0,$01,$00,$F8,$F8,$03,$00,$F8,$00,$03,$00,$F8,$08,$05,$00
    .byte $08,$F0,$07,$00,$08,$F8,$09,$00,$08,$00,$0B,$00,$08,$08,$0D,$00
B1E5_8353:
    .byte $0E,$01
    .addr B1E5_83EF             ; 8355
    .byte $00,$00,$00,$00,$00,$00,$10,$0B,$00,$07,$18,$10,$18,$10,$16,$08
    .byte $F8,$F0,$01,$00,$F8,$F8,$03,$00,$F8,$00,$03,$00,$F8,$08,$05,$00
    .byte $08,$F0,$0F,$00,$08,$F8,$11,$00,$08,$00,$13,$00,$08,$08,$15,$00
B1E5_8387:
    .byte $16,$01
    .addr B1E5_83EF             ; 8389
    .byte $00,$00,$00,$00,$00,$00,$10,$0B,$00,$07,$18,$10,$18,$10,$24,$08
    .byte $F8,$F0,$17,$00,$F8,$F8,$19,$00,$F8,$00,$19,$00,$F8,$08,$1B,$00
    .byte $08,$F0,$1D,$00,$08,$F8,$1F,$00,$08,$00,$21,$00,$08,$08,$23,$00
B1E5_83BB:
    .byte $24,$01
    .addr B1E5_83EF             ; 83BD
    .byte $00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$34,$08
    .byte $F8,$E0,$25,$00,$F8,$E8,$27,$00,$F8,$F0,$29,$00,$F8,$F8,$2B,$00
    .byte $F8,$00,$2D,$00,$F8,$08,$2F,$00,$F8,$10,$31,$00,$F8,$18,$33,$00
B1E5_83EF:
; data region $3CA3EF-$3CA3EF (unused): byte +0 ($01) of the palette record $83EF (pointer at +2 of the frame records $805F-$83BB): SetObjectPalettes ($F607-$F60B: LDY #$00, INY, ... LDA ($00),Y) starts reading at +1, so +0 is never read
    .byte $01,$2C,$22,$02,$0E,$20,$08,$16,$18,$28,$13,$32,$37,$38,$14,$1A
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E
; data region $3CA423-$3CA42E (other): $0E fill: bytes +$34..+$3F of the 64-byte palette record $83EF (SetObjectPalettes reads only +1..+$0F; every palette record of this bank is padded to 64 bytes with $0E), up to the frame record $842F
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B1E5_842F:
    .byte $40,$01
    .addr B1E5_85B7             ; 8431
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$04,$04,$10,$10,$10,$10,$1D,$07
    .byte $F0,$F0,$01,$00,$F0,$F8,$03,$00,$F0,$00,$05,$00,$F0,$08,$07,$00
    .byte $00,$F8,$09,$00,$00,$00,$0B,$00,$00,$08,$0D,$00
B1E5_845F:
; data region $3CA45F-$3CA470 (sprite): frame record $845F (entry 18 of the frame table $8001) header +$0..+$11: CHR address $0140, palette pointers $85B7/$0000/$0000/$0000, hitbox bytes $08/$08/$04/$04/$10/$10/$10/$10; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $40,$01
    .addr B1E5_85B7             ; 8461
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$04,$04,$10,$10,$10,$10
; data region $3CA471-$3CA471 (unused): byte +$12 ($1D) of frame record $845F (entry 18 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D,$07,$F0,$F0,$0F,$00,$F0,$F8,$11,$00,$F0,$00,$13,$00,$F0,$08
    .byte $15,$00,$00,$F8,$17,$00,$00,$00,$19,$00,$00,$08,$1B,$00
B1E5_848F:
; data region $3CA48F-$3CA4A0 (sprite): frame record $848F (entry 19 of the frame table $8001) header +$0..+$11: CHR address $0140, palette pointers $85B7/$0000/$0000/$0000, hitbox bytes $08/$08/$04/$04/$10/$10/$10/$10; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $40,$01
    .addr B1E5_85B7             ; 8491
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$04,$04,$10,$10,$10,$10
; data region $3CA4A1-$3CA4A1 (unused): byte +$12 ($1D) of frame record $848F (entry 19 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D,$07,$F0,$F0,$1D,$00,$F0,$F8,$1F,$00,$F0,$00,$21,$00,$00,$F0
    .byte $23,$00,$00,$F8,$25,$00,$00,$00,$27,$00,$00,$08,$29,$00
B1E5_84BF:
; data region $3CA4BF-$3CA4D0 (sprite): frame record $84BF (entry 20 of the frame table $8001) header +$0..+$11: CHR address $0140, palette pointers $85B7/$0000/$0000/$0000, hitbox bytes $08/$08/$04/$04/$10/$10/$10/$10; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $40,$01
    .addr B1E5_85B7             ; 84C1
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$04,$04,$10,$10,$10,$10
; data region $3CA4D1-$3CA4D1 (unused): byte +$12 ($1D) of frame record $84BF (entry 20 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D,$08,$F0,$F0,$2B,$00,$F0,$F8,$2D,$00,$F0,$00,$2F,$00,$F0,$08
    .byte $31,$00,$00,$F0,$33,$00,$00,$F8,$35,$00,$00,$00,$37,$00,$00,$08
    .byte $39,$00
B1E5_84F3:
    .byte $40,$01
    .addr B1E5_85B7             ; 84F5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$04,$04,$10,$10,$10,$10,$1D,$07
    .byte $F0,$F0,$0D,$C0,$F0,$F8,$0B,$C0,$F0,$00,$09,$C0,$00,$F0,$07,$C0
    .byte $00,$F8,$05,$C0,$00,$00,$03,$C0,$00,$08,$01,$C0
B1E5_8523:
; data region $3CA523-$3CA534 (sprite): frame record $8523 (entry 22 of the frame table $8001) header +$0..+$11: CHR address $0140, palette pointers $85B7/$0000/$0000/$0000, hitbox bytes $08/$08/$04/$04/$10/$10/$10/$10; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $40,$01
    .addr B1E5_85B7             ; 8525
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$04,$04,$10,$10,$10,$10
; data region $3CA535-$3CA535 (unused): byte +$12 ($1D) of frame record $8523 (entry 22 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D,$07,$F0,$F0,$1B,$C0,$F0,$F8,$19,$C0,$F0,$00,$17,$C0,$00,$F0
    .byte $15,$C0,$00,$F8,$13,$C0,$00,$00,$11,$C0,$00,$08,$0F,$C0
B1E5_8553:
; data region $3CA553-$3CA564 (sprite): frame record $8553 (entry 23 of the frame table $8001) header +$0..+$11: CHR address $0140, palette pointers $85B7/$0000/$0000/$0000, hitbox bytes $08/$08/$04/$04/$10/$10/$10/$10; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $40,$01
    .addr B1E5_85B7             ; 8555
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$04,$04,$10,$10,$10,$10
; data region $3CA565-$3CA565 (unused): byte +$12 ($1D) of frame record $8553 (entry 23 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D,$07,$F0,$F0,$29,$C0,$F0,$F8,$27,$C0,$F0,$00,$25,$C0,$F0,$08
    .byte $23,$C0,$00,$F8,$21,$C0,$00,$00,$1F,$C0,$00,$08,$1D,$C0
B1E5_8583:
; data region $3CA583-$3CA594 (sprite): frame record $8583 (entry 24 of the frame table $8001) header +$0..+$11: CHR address $0140, palette pointers $85B7/$0000/$0000/$0000, hitbox bytes $08/$08/$04/$04/$10/$10/$10/$10; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $40,$01
    .addr B1E5_85B7             ; 8585
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$04,$04,$10,$10,$10,$10
; data region $3CA595-$3CA595 (unused): byte +$12 ($1D) of frame record $8583 (entry 24 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D,$08,$F0,$F0,$39,$C0,$F0,$F8,$37,$C0,$F0,$00,$35,$C0,$F0,$08
    .byte $33,$C0,$00,$F0,$31,$C0,$00,$F8,$2F,$C0,$00,$00,$2D,$C0,$00,$08
    .byte $2B,$C0
B1E5_85B7:
; data region $3CA5B7-$3CA5B7 (unused): byte +0 ($01) of the palette record $85B7 (pointer at +2 of frame records $842F-$8583): SetObjectPalettes ($F607-$F60B) starts reading at +1, so +0 is never read
    .byte $01,$2C,$22,$02,$0E,$20,$08,$16,$18,$28,$13,$32,$37,$38,$14,$1A
; data region $3CA5C7-$3CA5F6 (other): $0E fill: bytes +$10..+$3F of the 64-byte palette record $85B7 (SetObjectPalettes reads only +1..+$0F; every palette record of this bank is padded to 64 bytes with $0E), up to the frame record $85F7
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B1E5_85F7:
    .byte $80,$01
    .addr B1E5_87CF             ; 85F9
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$1C,$02
    .byte $F8,$F8,$01,$00,$F8,$00,$03,$00
B1E5_8613:
    .byte $80,$01
    .addr B1E5_87CF             ; 8615
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$1C,$02
    .byte $F8,$F8,$05,$00,$F8,$00,$07,$00
B1E5_862F:
; data region $3CA62F-$3CA640 (sprite): frame record $862F (entry 27 of the frame table $8001) header +$0..+$11: CHR address $0180, palette pointers $87CF/$0000/$0000/$0000, hitbox bytes $08/$08/$08/$08/$08/$08/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$01
    .addr B1E5_87CF             ; 8631
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3CA641-$3CA641 (unused): byte +$12 ($1C) of frame record $862F (entry 27 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1C,$02,$F8,$F8,$09,$00,$F8,$00,$0B,$00
B1E5_864B:
; data region $3CA64B-$3CA65C (sprite): frame record $864B (entry 28 of the frame table $8001) header +$0..+$11: CHR address $0180, palette pointers $87CF/$0000/$0000/$0000, hitbox bytes $08/$08/$08/$08/$08/$08/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$01
    .addr B1E5_87CF             ; 864D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3CA65D-$3CA65D (unused): byte +$12 ($1C) of frame record $864B (entry 28 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1C,$02,$F8,$F8,$0D,$00,$F8,$00,$0F,$00
B1E5_8667:
    .byte $80,$01
    .addr B1E5_87CF             ; 8669
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$1C,$02
    .byte $F8,$F8,$11,$00,$F8,$00,$13,$00
B1E5_8683:
; data region $3CA683-$3CA694 (sprite): frame record $8683 (entry 30 of the frame table $8001) header +$0..+$11: CHR address $0180, palette pointers $87CF/$0000/$0000/$0000, hitbox bytes $08/$08/$08/$08/$08/$08/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$01
    .addr B1E5_87CF             ; 8685
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3CA695-$3CA695 (unused): byte +$12 ($1C) of frame record $8683 (entry 30 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1C,$02,$F8,$F8,$15,$00,$F8,$00,$17,$00
B1E5_869F:
; data region $3CA69F-$3CA6B0 (sprite): frame record $869F (entry 31 of the frame table $8001) header +$0..+$11: CHR address $0180, palette pointers $87CF/$0000/$0000/$0000, hitbox bytes $08/$08/$08/$08/$08/$08/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$01
    .addr B1E5_87CF             ; 86A1
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3CA6B1-$3CA6B1 (unused): byte +$12 ($1C) of frame record $869F (entry 31 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1C,$02,$F8,$F8,$19,$00,$F8,$00,$1B,$00
B1E5_86BB:
; data region $3CA6BB-$3CA6CC (sprite): frame record $86BB (entry 32 of the frame table $8001) header +$0..+$11: CHR address $0180, palette pointers $87CF/$0000/$0000/$0000, hitbox bytes $08/$08/$08/$08/$08/$08/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$01
    .addr B1E5_87CF             ; 86BD
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3CA6CD-$3CA6CD (unused): byte +$12 ($1C) of frame record $86BB (entry 32 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1C,$02,$F8,$F8,$1D,$00,$F8,$00,$1F,$00
B1E5_86D7:
    .byte $80,$01
    .addr B1E5_87CF             ; 86D9
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1C,$04
    .byte $F0,$F8,$21,$00,$F0,$00,$23,$00,$00,$F8,$25,$00,$00,$00,$27,$00
B1E5_86FB:
    .byte $80,$01
    .addr B1E5_87CF             ; 86FD
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1C,$04
    .byte $F0,$F8,$29,$00,$F0,$00,$2B,$00,$00,$F8,$25,$00,$00,$00,$27,$00
B1E5_871F:
    .byte $80,$01
    .addr B1E5_87CF             ; 8721
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1C,$04
    .byte $F0,$F8,$2D,$00,$F0,$00,$2F,$00,$00,$F8,$31,$00,$00,$00,$33,$00
B1E5_8743:
; data region $3CA743-$3CA754 (sprite): frame record $8743 (entry 36 of the frame table $8001) header +$0..+$11: CHR address $0180, palette pointers $87CF/$0000/$0000/$0000, hitbox bytes $10/$08/$10/$08/$10/$08/$10/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$01
    .addr B1E5_87CF             ; 8745
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08
; data region $3CA755-$3CA755 (unused): byte +$12 ($1C) of frame record $8743 (entry 36 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1C,$02,$F0,$F8,$35,$00,$F0,$00,$37,$00
B1E5_875F:
    .byte $80,$01
    .addr B1E5_87CF             ; 8761
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$1C
; data region $3CA772-$3CA77A (sprite): frame 37 (pointer $875F): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F698 (LDY #$13)
    .byte $02,$F8,$F8,$1F,$C0,$F8,$00,$1D,$C0
B1E5_877B:
; data region $3CA77B-$3CA78C (sprite): frame record $877B (entry 38 of the frame table $8001) header +$0..+$11: CHR address $0180, palette pointers $87CF/$0000/$0000/$0000, hitbox bytes $08/$08/$08/$08/$08/$08/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$01
    .addr B1E5_87CF             ; 877D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3CA78D-$3CA78D (unused): byte +$12 ($1C) of frame record $877B (entry 38 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1C
; data region $3CA78E-$3CA796 (sprite): frame 38 (pointer $877B): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F698 (LDY #$13)
    .byte $02,$F8,$F8,$1B,$C0,$F8,$00,$19,$C0
B1E5_8797:
; data region $3CA797-$3CA7A8 (sprite): frame record $8797 (entry 39 of the frame table $8001) header +$0..+$11: CHR address $0180, palette pointers $87CF/$0000/$0000/$0000, hitbox bytes $08/$08/$08/$08/$08/$08/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$01
    .addr B1E5_87CF             ; 8799
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3CA7A9-$3CA7A9 (unused): byte +$12 ($1C) of frame record $8797 (entry 39 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1C
; data region $3CA7AA-$3CA7B2 (sprite): frame 39 (pointer $8797): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F698 (LDY #$13)
    .byte $02,$F8,$F8,$17,$C0,$F8,$00,$15,$C0
B1E5_87B3:
; data region $3CA7B3-$3CA7C4 (sprite): frame record $87B3 (entry 40 of the frame table $8001) header +$0..+$11: CHR address $0180, palette pointers $87CF/$0000/$0000/$0000, hitbox bytes $08/$08/$08/$08/$08/$08/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$01
    .addr B1E5_87CF             ; 87B5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3CA7C5-$3CA7C5 (unused): byte +$12 ($1C) of frame record $87B3 (entry 40 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1C
; data region $3CA7C6-$3CA7CE (sprite): frame 40 (pointer $87B3): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F698 (LDY #$13)
    .byte $02,$F8,$F8,$13,$C0,$F8,$00,$11,$C0
B1E5_87CF:
; data region $3CA7CF-$3CA7CF (unused): byte +0 ($01) of the palette record $87CF (pointer at +2 of frame records $85F7-$87B3): SetObjectPalettes ($F607-$F60B) starts reading at +1, so +0 is never read
    .byte $01,$2C,$22,$02,$0E,$20,$08,$16,$18,$28,$13,$32,$37,$38,$14,$1A
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B1E5_880F:
    .byte $C0,$01
    .addr B1E5_8913             ; 8811
; data region $3CA813-$3CA820 (sprite): frame record $880F (entry 41 of the frame table $8001) header +$4..+$11: palette pointers 2-4 $0000/$0000/$0000, hitbox bytes $08/$08/$04/$08/$10/$10/$10/$10; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$04,$08,$10,$10,$10,$10
; data region $3CA821-$3CA821 (unused): byte +$12 ($18) of frame record $880F (entry 41 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18
; data region $3CA822-$3CA83A (sprite): frame 41 (pointer $880F): sprite count at +$13 and 6 four-byte sprite entries, read by DrawSpriteRecord $F698 (LDY #$13)
    .byte $06,$F0,$F8,$01,$00,$F0,$00,$03,$00,$00,$F0,$05,$00,$00,$F8,$07
    .byte $00,$00,$00,$09,$00,$00,$08,$0B,$00
B1E5_883B:
; data region $3CA83B-$3CA84C (sprite): frame record $883B (entry 42 of the frame table $8001) header +$0..+$11: CHR address $01C0, palette pointers $8913/$0000/$0000/$0000, hitbox bytes $08/$08/$04/$08/$10/$10/$10/$10; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $C0,$01
    .addr B1E5_8913             ; 883D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$04,$08,$10,$10,$10,$10
; data region $3CA84D-$3CA84D (unused): byte +$12 ($18) of frame record $883B (entry 42 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18
; data region $3CA84E-$3CA86A (sprite): frame 42 (pointer $883B): sprite count at +$13 and 7 four-byte sprite entries, read by DrawSpriteRecord $F698 (LDY #$13)
    .byte $07,$F0,$F0,$0D,$00,$F0,$F8,$0F,$00,$F0,$00,$11,$00,$00,$F0,$13
    .byte $00,$00,$F8,$15,$00,$00,$00,$17,$00,$00,$08,$19,$00
B1E5_886B:
    .byte $C0,$01
    .addr B1E5_8913             ; 886D
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$04,$08,$10,$0C,$10,$0C,$18,$06
    .byte $F0,$F4,$1B,$00,$F0,$FC,$1D,$00,$F0,$04,$1F,$00,$00,$F4,$21,$00
    .byte $00,$FC,$23,$00,$00,$04,$25,$00
B1E5_8897:
; data region $3CA897-$3CA8A8 (sprite): frame record $8897 (entry 44 of the frame table $8001) header +$0..+$11: CHR address $01C0, palette pointers $8913/$0000/$0000/$0000, hitbox bytes $08/$04/$04/$09/$10/$0C/$10/$0C; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $C0,$01
    .addr B1E5_8913             ; 8899
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$04,$09,$10,$0C,$10,$0C
; data region $3CA8A9-$3CA8A9 (unused): byte +$12 ($18) of frame record $8897 (entry 44 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18,$05,$F0,$F4,$27,$00,$F0,$FC,$29,$00,$F0,$04,$2B,$00,$00,$FC
    .byte $2D,$00,$00,$04,$2F,$00
B1E5_88BF:
; data region $3CA8BF-$3CA8D0 (sprite): frame record $88BF (entry 45 of the frame table $8001) header +$0..+$11: CHR address $01C0, palette pointers $8913/$0000/$0000/$0000, hitbox bytes $08/$04/$04/$09/$10/$0C/$10/$0C; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $C0,$01
    .addr B1E5_8913             ; 88C1
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$04,$09,$10,$0C,$10,$0C
; data region $3CA8D1-$3CA8D1 (unused): byte +$12 ($18) of frame record $88BF (entry 45 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18,$05,$F0,$F4,$2B,$40,$F0,$FC,$29,$40,$F0,$04,$27,$40,$00,$F4
    .byte $2F,$40,$00,$FC,$2D,$40
B1E5_88E7:
; data region $3CA8E7-$3CA8F8 (sprite): frame record $88E7 (entry 46 of the frame table $8001) header +$0..+$11: CHR address $01C0, palette pointers $8913/$0000/$0000/$0000, hitbox bytes $08/$04/$04/$09/$10/$0C/$10/$0C; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F526: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $C0,$01
    .addr B1E5_8913             ; 88E9
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$04,$09,$10,$0C,$10,$0C
; data region $3CA8F9-$3CA8F9 (unused): byte +$12 ($18) of frame record $88E7 (entry 46 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F698 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18,$06,$F0,$F4,$1F,$40,$F0,$FC,$1D,$40,$F0,$04,$1B,$40,$00,$F4
    .byte $25,$40,$00,$FC,$23,$40,$00,$04,$21,$40
B1E5_8913:
; data region $3CA913-$3CA913 (unused): byte +0 ($01) of the palette record $8913 (pointer at +2 of frame records $880F-$88E7): SetObjectPalettes ($F607-$F60B) starts reading at +1, so +0 is never read
    .byte $01,$2C,$22,$02,$0E,$20,$08,$16,$18,$28,$13,$32,$37,$38,$14,$1A
; data region $3CA923-$3CA93D (other): $0E fill: bytes +$10..+$2A of the 64-byte palette record $8913 (SetObjectPalettes reads only +1..+$0F; the record is padded to 64 bytes with $0E like the others of this bank)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
StopAllSounds:
; clears the channel sound numbers $0C19-$0C1E and $0C7C, then SilenceAPU
    LDA #$00                    ; 8953
    STX SndPtr                  ; 8955
    TAX                         ; 8957
B1E5_8958:
    STA SndChanSound,X          ; 8958
    INX                         ; 895B
    CPX #$06                    ; 895C
    BCC B1E5_8958               ; 895E
    STA SndFrameDivider         ; 8960
    LDX SndPtr                  ; 8963
SilenceAPU:
; SND_CHN, triangle off, volume $30 on squares and noise, sweep $7F
    LDA #$0B                    ; 8965
    STA SND_CHN                 ; 8967
    LDA #$00                    ; 896A
    STA TRI_LINEAR              ; 896C
    LDA #$0F                    ; 896F
    STA SND_CHN                 ; 8971
    LDA #$30                    ; 8974
    STA SQ1_VOL                 ; 8976
    JSR SoundRegisterDelay      ; 8979
    STA SQ2_VOL                 ; 897C
    JSR SoundRegisterDelay      ; 897F
    STA NOISE_VOL               ; 8982
    JSR SoundRegisterDelay      ; 8985
    LDA #$7F                    ; 8988
    JSR SoundRegisterDelay      ; 898A
    STA SQ1_SWEEP               ; 898D
    JSR SoundRegisterDelay      ; 8990
    STA SQ2_SWEEP               ; 8993
    RTS                         ; 8996
StartSound:
; sound number A ($0C70; $28 and up first StopAllSounds): for each channel of its header table whose current number is not higher, set the stream pointer $0C37/$0C3D and reset the channel state
    STA SndCurSound             ; 8997
    CMP #$37                    ; 899A
    BCC B1E5_89A1               ; 899C
    JMP PlayDmcSample           ; 899E
B1E5_89A1:
    CMP #$28                    ; 89A1
    BCC B1E5_89A8               ; 89A3
    JSR StopAllSounds           ; 89A5
B1E5_89A8:
    JMP StartSoundTracks        ; 89A8
StartSoundTracks:
; sound driver: the sound's track list from a pointer table; each track whose sound outranks the channel's current one gets the channel (same code as StartSoundTracks in other games)
    STX SndScratch              ; 89AB
    STY SndScratch+1            ; 89AD
    LDA SndCurSound             ; 89AF
    ASL A                       ; 89B2
    TAY                         ; 89B3
    LDA B1E5_9A1E,Y             ; 89B4
    STA SndHeaderPtr            ; 89B7
    INY                         ; 89B9
    LDA B1E5_9A1E,Y             ; 89BA
    STA SndHeaderPtr+1          ; 89BD
    LDY #$00                    ; 89BF
    LDA (SndHeaderPtr),Y        ; 89C1
    STA SndTrackCount           ; 89C3
B1E5_89C5:
    INY                         ; 89C5
    LDA (SndHeaderPtr),Y        ; 89C6
    TAX                         ; 89C8
    LDA SndCurSound             ; 89C9
    CMP SndChanSound,X          ; 89CC
    BCS B1E5_89D6               ; 89CF
    INY                         ; 89D1
    INY                         ; 89D2
    JMP B1E5_8A3C               ; 89D3
B1E5_89D6:
    INY                         ; 89D6
    LDA (SndHeaderPtr),Y        ; 89D7
    STA SndStreamLo,X           ; 89D9
    STA SndTrackPtr             ; 89DC
    INY                         ; 89DE
    LDA (SndHeaderPtr),Y        ; 89DF
    STA SndStreamHi,X           ; 89E1
    STA SndTrackPtr+1           ; 89E4
    LDA #$00                    ; 89E6
    STA SndLoopCount,X          ; 89E8
    LDA #$01                    ; 89EB
    STA SndNoteTimer,X          ; 89ED
    CPX #$03                    ; 89F0
    BEQ B1E5_8A20               ; 89F2
    LDA #$F8                    ; 89F4
    STA SndPeriodHiLast,X       ; 89F6
    CPX #$05                    ; 89F9
    BEQ B1E5_8A20               ; 89FB
    LDA #$00                    ; 89FD
    STA SndChanMode,X           ; 89FF
    STA SndVolumeLimit,X        ; 8A02
    STA SndPeriodOffset,X       ; 8A05
    CPX #$04                    ; 8A08
    BEQ B1E5_8A20               ; 8A0A
    STA SndTranspose,X          ; 8A0C
    CPX #$02                    ; 8A0F
    BEQ B1E5_8A20               ; 8A11
    STA SndAltDuty,X            ; 8A13
    LDA #$01                    ; 8A16
    STA SndPitchEnvDelay,X      ; 8A18
    LDA #$80                    ; 8A1B
    STA SndEchoMode,X           ; 8A1D
B1E5_8A20:
    STY SndPtr                  ; 8A20
    LDY #$00                    ; 8A22
    LDA (SndTrackPtr),Y         ; 8A24
    INY                         ; 8A26
    CMP #$10                    ; 8A27
    BCC B1E5_8A30               ; 8A29
    CPX #$04                    ; 8A2B
    BEQ B1E5_8A30               ; 8A2D
    DEY                         ; 8A2F
B1E5_8A30:
    TYA                         ; 8A30
    STA SndChanFlags,X          ; 8A31
    LDY SndPtr                  ; 8A34
    LDA SndCurSound             ; 8A36
    STA SndChanSound,X          ; 8A39
B1E5_8A3C:
    DEC SndTrackCount           ; 8A3C
    BMI B1E5_8A43               ; 8A3E
    JMP B1E5_89C5               ; 8A40
B1E5_8A43:
    LDX SndScratch              ; 8A43
    LDY SndScratch+1            ; 8A45
    RTS                         ; 8A47
; data region $3CAA48-$3CAA48 (unused): bank 1E5 $8A48: the opcode of STA $0C6F that begins the sound-driver mute routine at $8A48 (ApplySoundMute in Fungi), whose rest the next line identifies; its only caller is JSR $8A48 at $8AB2 in the routine at $8A94, which nothing calls (no operand, word or immediate pair in banks 1E0-1E7 gives $8A94; the word $8A48 occurs only as that JSR operand). Its only read flag is the dummy read after the RTS at $8A47
    .byte $8D
; data region $3CAA49-$3CAA63 (unused): never-run code inside a routine whose bytes before $8A49 are identified: (operand of STA $0C6F), CMP #$00, BEQ $8A52, JMP $8965, LDA $0C1D, BNE $8A63, LDA $0C19, BEQ $8A63, LDX #$00, LDY #$00, JSR $8A6E, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 1E0-1E7 outside this run gives $8A52, and no decoded code branches into it
    .byte $6F,$0C,$C9,$00,$F0,$03,$4C,$65,$89,$AD,$1D,$0C,$D0,$0C,$AD,$19
    .byte $0C,$F0,$07,$A2,$00,$A0,$00,$20,$6E,$8A,$60
B1E5_8A64:
    LDA #$30                    ; 8A64
    STA SQ1_VOL,X               ; 8A66
    JSR SoundRegisterDelay      ; 8A69
    BNE B1E5_8A80               ; 8A6C
RestoreMusicChannel:
; sound driver: when an effect channel ends, rewrites the music channel's volume and period registers unless it is resting (same code as RestoreMusicChannel in other games)
    LDA SndChanFlags,X          ; 8A6E
    AND #$41                    ; 8A71
    ORA SndMuteFlag             ; 8A73
    BNE B1E5_8A64               ; 8A76
    LDA SndChanVolume,X         ; 8A78
    JSR ApplyChannelVolume      ; 8A7B
    LDX #$00                    ; 8A7E
B1E5_8A80:
    LDA SndPeriodLoLast,X       ; 8A80
    STA SQ1_LO,Y                ; 8A83
    JSR SoundRegisterDelay      ; 8A86
    LDA SndPeriodHiLast,X       ; 8A89
    ORA #$08                    ; 8A8C
    STA SQ1_HI,Y                ; 8A8E
    JMP SoundRegisterDelay      ; 8A91
; data region $3CAA94-$3CAAB4 (unused): never-run code from $8A94 (after the JMP at $8A91): LDA $0C7C, BEQ $8AAA, INC $0C82, LDA $0C82, CMP $0C7C, BNE $8AAA, LDA #$00, STA $0C82, RTS, LDA $0C12, CMP $0C7B, BEQ $8AB5, JSR $8A48 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 1E0-1E7 outside this run gives its entry points $8A94, $8AAA (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $AD,$7C,$0C,$F0,$11,$EE,$82,$0C,$AD,$82,$0C,$CD,$7C,$0C,$D0,$06
    .byte $A9,$00,$8D,$82,$0C,$60,$AD,$12,$0C,$CD,$7B,$0C,$F0,$03,$20,$48
    .byte $8A
UpdateSoundChannels:
; for the six channels: UpdateSoundChannel where $0C19,X is not zero
    LDX #$00                    ; 8AB5
    LDY #$00                    ; 8AB7
B1E5_8AB9:
    STX SndCurChannel           ; 8AB9
    STY SndCurRegOffset         ; 8ABC
    LDA SndChanSound,X          ; 8ABF
    BEQ B1E5_8AC7               ; 8AC2
    JSR UpdateSoundChannel      ; 8AC4
B1E5_8AC7:
    INX                         ; 8AC7
    CPX #$06                    ; 8AC8
    BEQ B1E5_8AD3               ; 8ACA
    LDA B1E5_9719,X             ; 8ACC
    TAY                         ; 8ACF
    JMP B1E5_8AB9               ; 8AD0
B1E5_8AD3:
    RTS                         ; 8AD3
UpdateSoundChannel:
; counts down the note time $0C13; at zero runs the stream (RunSoundStream), else steps the envelope
    JSR SelectSoundStubY        ; 8AD4
    LDA SndMuteFlag             ; 8AD7
    BEQ B1E5_8AE3               ; 8ADA
    LDA SndChanSound,X          ; 8ADC
    CMP #$27                    ; 8ADF
    BNE B1E5_8AD3               ; 8AE1
B1E5_8AE3:
    DEC SndNoteTimer,X          ; 8AE3
    BNE B1E5_8AFA               ; 8AE6
    LDY #$00                    ; 8AE8
    LDA SndStreamLo,X           ; 8AEA
    STA SndStreamPtr            ; 8AED
    LDA SndStreamHi,X           ; 8AEF
    STA SndStreamPtr+1          ; 8AF2
    LDA SndChanFlags,X          ; 8AF4
    JMP RunSoundStream          ; 8AF7
B1E5_8AFA:
    CPX #$02                    ; 8AFA
    BEQ B1E5_8B6F               ; 8AFC
    BCS B1E5_8AD3               ; 8AFE
    LDA SndChanFlags,X          ; 8B00
    AND #$41                    ; 8B03
    BNE B1E5_8AD3               ; 8B05
    LDA SndEchoMode,X           ; 8B07
    BMI B1E5_8B30               ; 8B0A
    LDA SndChanTempo,X          ; 8B0C
; data region $3CAB0F-$3CAB0F (code): code reachable from executed code but not decoded: BMI fall-through at $8B0A
    STA SndPtr                  ; 8B0F
; data region $3CAB11-$3CAB2F (code): code reachable from executed code but not decoded: STA fall-through at $8B0F, reached by BMI fall-through at $8B0A
    LDA SndEchoMode,X           ; 8B11
    AND #$10                    ; 8B14
    BEQ B1E5_8B1D               ; 8B16
    LDA SndPtr                  ; 8B18
    ASL A                       ; 8B1A
    STA SndPtr                  ; 8B1B
B1E5_8B1D:
    LDA SndNoteTimer,X          ; 8B1D
B1E5_8B20:
    SEC                         ; 8B20
    SBC SndPtr                  ; 8B21
    BEQ B1E5_8B5F               ; 8B23
    BCS B1E5_8B20               ; 8B25
B1E5_8B27:
    LDA SndChanFlags,X          ; 8B27
    AND #$06                    ; 8B2A
    CMP #$06                    ; 8B2C
    BEQ B1E5_8B3F               ; 8B2E
B1E5_8B30:
    LDA SndChanMode,X           ; 8B30
    AND #$10                    ; 8B33
    BEQ B1E5_8B3F               ; 8B35
    DEC SndPitchEnvDelay,X      ; 8B37
    BNE B1E5_8B3F               ; 8B3A
    INC SndPitchEnvDelay,X      ; 8B3C
B1E5_8B3F:
    DEC SndVolEnvDelay,X        ; 8B3F
    BNE B1E5_8B5E               ; 8B42
    INC SndVolEnvDelay,X        ; 8B44
    JSR CheckNoteRelease        ; 8B47
    LDA SndChanFlags,X          ; 8B4A
    AND #$06                    ; 8B4D
    TAY                         ; 8B4F
    LDA B1E5_971F,Y             ; 8B50
    STA SndPtr                  ; 8B53
    INY                         ; 8B55
    LDA B1E5_971F,Y             ; 8B56
    STA SndPtr+1                ; 8B59
    JMP (SndPtr)                ; 8B5B
B1E5_8B5E:
    RTS                         ; 8B5E
B1E5_8B5F:
; data region $3CAB5F-$3CAB5F (code): bank 1E5 $8B5F: the opcode of LDA $0CA3,X at $8B5F, the target of BEQ $8B5F at $8B23 in the never-run driver code that the lines for $8B0F-$8B2F identify (the fall-through of the BMI at $8B0A); the next line holds the rest up to JMP $8B27. Its only read flag is the dummy read after the RTS at $8B5E
    LDA SndNotePeriodLo,X       ; 8B5F
    STA SndPeriod               ; 8B62
    LDA SndNotePeriodHi,X       ; 8B64
    STA SndPeriod+1             ; 8B67
    JSR StorePeriodHistory      ; 8B69
    JMP B1E5_8B27               ; 8B6C
B1E5_8B6F:
    INC SndTriangleTick         ; 8B6F
    LDA SndTriangleTick         ; 8B72
    AND #$40                    ; 8B75
    BNE B1E5_8B9A               ; 8B77
    LDA SndTriangleTick         ; 8B79
    AND #$0F                    ; 8B7C
    BNE B1E5_8B9A               ; 8B7E
    LDA SndNoteLevel,X          ; 8B80
    BEQ B1E5_8B9A               ; 8B83
    CMP #$80                    ; 8B85
    BCS B1E5_8B9A               ; 8B87
    LDA SndTriLinear            ; 8B89
    SEC                         ; 8B8C
    SBC #$40                    ; 8B8D
    BCC B1E5_8B9A               ; 8B8F
    STA SndTriLinear            ; 8B91
    STA TRI_LINEAR              ; 8B94
    JSR SoundRegisterDelay      ; 8B97
B1E5_8B9A:
    RTS                         ; 8B9A
StepVolumeEnvelope:
; reads envelope $0CA9 at position $0CAD from a table (loop commands $FB-$FF), sets the channel volume
    LDA SndVolEnvelope,X        ; 8B9B
    ASL A                       ; 8B9E
    TAY                         ; 8B9F
    LDA B1E5_9797,Y             ; 8BA0
    STA SndPtr                  ; 8BA3
    INY                         ; 8BA5
    LDA B1E5_9797,Y             ; 8BA6
    STA SndPtr+1                ; 8BA9
B1E5_8BAB:
    LDA SndVolEnvStep,X         ; 8BAB
    TAY                         ; 8BAE
    LDA (SndPtr),Y              ; 8BAF
    CMP #$FB                    ; 8BB1
    BCS B1E5_8C10               ; 8BB3
    CMP #$10                    ; 8BB5
    BCC B1E5_8BC0               ; 8BB7
    LSR A                       ; 8BB9
    LSR A                       ; 8BBA
    LSR A                       ; 8BBB
    LSR A                       ; 8BBC
    STA SndVolEnvDelay,X        ; 8BBD
B1E5_8BC0:
    INC SndVolEnvStep,X         ; 8BC0
    LDA (SndPtr),Y              ; 8BC3
    AND #$0F                    ; 8BC5
    BEQ SetChannelVolume        ; 8BC7
    SEC                         ; 8BC9
    SBC SndVolumeDrop,X         ; 8BCA
    BCC B1E5_8BD3               ; 8BCD
    BEQ B1E5_8BD3               ; 8BCF
    BNE SetChannelVolume        ; 8BD1
B1E5_8BD3:
    LDA #$01                    ; 8BD3
SetChannelVolume:
; $0C6D = A, then ApplyChannelVolume
    STA SndChanVolume,X         ; 8BD5
ApplyChannelVolume:
; volume minus the channel attenuation $0C7F, ORed with the duty $0C79, written to the channel's volume register
    ORA SndChanVolume,X         ; 8BD8
    BEQ B1E5_8BE5               ; 8BDB
    SEC                         ; 8BDD
    SBC SndVolumeLimit,X        ; 8BDE
    BCC B1E5_8C02               ; 8BE1
    BEQ B1E5_8C02               ; 8BE3
B1E5_8BE5:
    STA SndPtr                  ; 8BE5
    LDA SndChanMode,X           ; 8BE7
    AND #$20                    ; 8BEA
    BNE B1E5_8C06               ; 8BEC
    LDA SndPtr                  ; 8BEE
    ORA SndChanDuty,X           ; 8BF0
B1E5_8BF3:
    JSR GetChannelRegister      ; 8BF3
    BCS B1E5_8BFE               ; 8BF6
    STA SQ1_VOL,X               ; 8BF8
    JSR SoundRegisterDelay      ; 8BFB
B1E5_8BFE:
    LDX SndCurChannel           ; 8BFE
    RTS                         ; 8C01
B1E5_8C02:
; data region $3CAC02-$3CAC03 (code): bank 1E5 $8C02-$8C03: LDA #$01, the target of BCC $8C02 at $8BE1 and BEQ $8C02 at $8BE3 in executed sound-driver code of ApplyChannelVolume (a nonzero volume that the subtraction of the attenuation $0C7F,X at $8BDE brings to 0 or below becomes 1; BNE $8BE5 at $8C04 then goes back to write it); neither branch was taken in recordings. Both bytes' read flags are dummy reads (byte after the RTS at $8C01; wrong-page read of the taken BCC $8D03 at $8CFC)
    LDA #$01                    ; 8C02
; data region $3CAC04-$3CAC05 (code): bank 1E5 $8C04-$8C05: BNE $8BE5, the instruction after LDA #$01 at $8C02 (the line for $3CAC02), which is the target of BCC $8C02 at $8BE1 and BEQ $8C02 at $8BE3 in executed sound-driver code of ApplyChannelVolume; the BNE is always taken (A = 1) and goes back to $8BE5 to write the volume. Neither branch to $8C02 was taken in recordings, so the two bytes carry no flag; nothing else refers to them
    BNE B1E5_8BE5               ; 8C04
B1E5_8C06:
    LDA SndAltDuty,X            ; 8C06
    AND #$F0                    ; 8C09
    ORA SndPtr                  ; 8C0B
    JMP B1E5_8BF3               ; 8C0D
B1E5_8C10:
    CMP #$FE                    ; 8C10
    BEQ B1E5_8C22               ; 8C12
    BCS B1E5_8C95               ; 8C14
    INC SndVolEnvStep,X         ; 8C16
    LDA SndVolEnvStep,X         ; 8C19
    STA SndVolEnvLoopStep,X     ; 8C1C
    JMP B1E5_8BAB               ; 8C1F
B1E5_8C22:
    INY                         ; 8C22
    INC SndVolEnvLoopCount,X    ; 8C23
    LDA (SndPtr),Y              ; 8C26
    CMP SndVolEnvLoopCount,X    ; 8C28
    BNE B1E5_8C3E               ; 8C2B
    LDA #$00                    ; 8C2D
    STA SndVolEnvLoopCount,X    ; 8C2F
    STA SndVolEnvLoopStep,X     ; 8C32
    INC SndVolEnvStep,X         ; 8C35
    INC SndVolEnvStep,X         ; 8C38
    JMP B1E5_8BAB               ; 8C3B
B1E5_8C3E:
    LDA SndVolEnvLoopStep,X     ; 8C3E
    STA SndVolEnvStep,X         ; 8C41
    JMP B1E5_8BAB               ; 8C44
B1E5_8C47:
; data region $3CAC47-$3CAC5A (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $8B4D
    DEC SndVolEnvStep,X         ; 8C47
    BMI B1E5_8C95               ; 8C4A
    DEC SndChanVolume,X         ; 8C4C
    BMI B1E5_8C57               ; 8C4F
    LDA SndChanVolume,X         ; 8C51
    JMP SetChannelVolume        ; 8C54
B1E5_8C57:
    INC SndChanVolume,X         ; 8C57
    RTS                         ; 8C5A
B1E5_8C5B:
    LDA SndChanFlags,X          ; 8C5B
    AND #$02                    ; 8C5E
    BNE B1E5_8CAC               ; 8C60
CheckNoteRelease:
; when the note time left $0C13 drops below $0CB3, sets the release bits (bits 1-2 of $0C25)
    LDA SndChanFlags,X          ; 8C62
    AND #$06                    ; 8C65
    CMP #$06                    ; 8C67
    BEQ B1E5_8C9F               ; 8C69
    LDA SndNoteTimer,X          ; 8C6B
    CMP SndReleaseTime,X        ; 8C6E
    BCS B1E5_8C9F               ; 8C71
    LDA SndChanFlags,X          ; 8C73
    ORA #$06                    ; 8C76
    STA SndChanFlags,X          ; 8C78
    LDA SndAltDuty,X            ; 8C7B
    AND #$0C                    ; 8C7E
    BNE B1E5_8CA0               ; 8C80
    JMP SetAltDutyFlagFromBit1  ; 8C82
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel flags when bit 1 of the channel's envelope byte is set (same code as SetAltDutyFlagFromBit1 in other games)
    LDA SndAltDuty,X            ; 8C85
    AND #$02                    ; 8C88
    BEQ B1E5_8C94               ; 8C8A
    LDA SndChanMode,X           ; 8C8C
    ORA #$20                    ; 8C8F
    STA SndChanMode,X           ; 8C91
B1E5_8C94:
    RTS                         ; 8C94
B1E5_8C95:
    LDA SndChanFlags,X          ; 8C95
    ORA #$04                    ; 8C98
    AND #$FD                    ; 8C9A
    STA SndChanFlags,X          ; 8C9C
B1E5_8C9F:
    RTS                         ; 8C9F
B1E5_8CA0:
    LSR A                       ; 8CA0
    LSR A                       ; 8CA1
    STA SndPtr                  ; 8CA2
    JSR SetAltDutyFlagFromBit1  ; 8CA4
    LDA SndPtr                  ; 8CA7
    JMP SetChannelVolume        ; 8CA9
B1E5_8CAC:
    LDA SndEchoMode,X           ; 8CAC
    BMI B1E5_8CDB               ; 8CAF
    STY SndPtr                  ; 8CB1
    LDA SndEchoMode,X           ; 8CB3
    AND #$0F                    ; 8CB6
    STA SndScratch              ; 8CB8
    LDA SndPeriodHistIndex,X    ; 8CBA
    SEC                         ; 8CBD
    SBC #$01                    ; 8CBE
    AND #$03                    ; 8CC0
    SEC                         ; 8CC2
    SBC SndScratch              ; 8CC3
    AND #$03                    ; 8CC5
    CPX #$01                    ; 8CC7
    BNE B1E5_8CCD               ; 8CC9
    ORA #$04                    ; 8CCB
B1E5_8CCD:
    TAY                         ; 8CCD
    LDA SndPeriodHistLo,Y       ; 8CCE
    STA SndPeriod               ; 8CD1
    LDA SndPeriodHistHi,Y       ; 8CD3
    STA SndPeriod+1             ; 8CD6
    JSR WritePeriodRegisters    ; 8CD8
B1E5_8CDB:
    LDA SndAltDuty,X            ; 8CDB
    AND #$0C                    ; 8CDE
    BNE B1E5_8C9F               ; 8CE0
    LDA SndVolEnvelope,X        ; 8CE2
    BMI B1E5_8D0C               ; 8CE5
    LDA SndVolEnvStep,X         ; 8CE7
    BMI B1E5_8D0C               ; 8CEA
    DEC SndFadeTimer,X          ; 8CEC
    BEQ B1E5_8CF4               ; 8CEF
    JMP StepVolumeEnvelope      ; 8CF1
B1E5_8CF4:
    INC SndVolumeDrop,X         ; 8CF4
    LDA SndVolumeDrop,X         ; 8CF7
    CMP #$10                    ; 8CFA
    BCC B1E5_8D03               ; 8CFC
    LDA #$0F                    ; 8CFE
    STA SndVolumeDrop,X         ; 8D00
B1E5_8D03:
    LDA SndFadeRate,X           ; 8D03
    STA SndFadeTimer,X          ; 8D06
    JMP StepVolumeEnvelope      ; 8D09
B1E5_8D0C:
    DEC SndFadeTimer,X          ; 8D0C
    BNE B1E5_8C9F               ; 8D0F
    LDA SndFadeRate,X           ; 8D11
    STA SndFadeTimer,X          ; 8D14
    DEC SndChanVolume,X         ; 8D17
    BMI B1E5_8D25               ; 8D1A
    LDA #$01                    ; 8D1C
    CMP SndChanVolume,X         ; 8D1E
    BEQ B1E5_8D25               ; 8D21
    BCS B1E5_8D2B               ; 8D23
B1E5_8D25:
    LDA SndChanVolume,X         ; 8D25
    JMP ApplyChannelVolume      ; 8D28
B1E5_8D2B:
    INC SndChanVolume,X         ; 8D2B
    RTS                         ; 8D2E
UpdatePitchEnvelope:
; sound driver: next step of the channel's pitch envelope, scaled (ScalePitchStep), added to or subtracted from the period (same code as UpdatePitchEnvelope in other games)
    LDA SndPitchEnvelope,X      ; 8D2F
    ASL A                       ; 8D32
    TAY                         ; 8D33
    LDA B1E5_9797,Y             ; 8D34
    STA SndPtr                  ; 8D37
    INY                         ; 8D39
    LDA B1E5_9797,Y             ; 8D3A
    STA SndPtr+1                ; 8D3D
    LDA SndPitchEnvStep,X       ; 8D3F
    TAY                         ; 8D42
    LDA (SndPtr),Y              ; 8D43
    CMP #$FB                    ; 8D45
    BCS B1E5_8DBB               ; 8D47
    CMP #$10                    ; 8D49
    BCC B1E5_8D54               ; 8D4B
    LSR A                       ; 8D4D
    LSR A                       ; 8D4E
    LSR A                       ; 8D4F
    LSR A                       ; 8D50
    STA SndPitchEnvDelay,X      ; 8D51
B1E5_8D54:
    INC SndPitchEnvStep,X       ; 8D54
    LDA (SndPtr),Y              ; 8D57
    AND #$0F                    ; 8D59
    STA SndPtr                  ; 8D5B
    CMP #$08                    ; 8D5D
    BCS B1E5_8D68               ; 8D5F
    JSR ScalePitchStep          ; 8D61
    JSR AddPitchStep            ; 8D64
    RTS                         ; 8D67
B1E5_8D68:
    LDA #$10                    ; 8D68
    SEC                         ; 8D6A
    SBC SndPtr                  ; 8D6B
    STA SndPtr                  ; 8D6D
    JSR ScalePitchStep          ; 8D6F
    JSR SubtractPitchStep       ; 8D72
    RTS                         ; 8D75
ScalePitchStep:
; sound driver: the step value times the channel's pitch-step scale, by repeated addition (same code as ScalePitchStep in other games)
    LDA SndPitchEnvScale,X      ; 8D76
    TAX                         ; 8D79
    LDA SndPtr                  ; 8D7A
B1E5_8D7C:
    DEX                         ; 8D7C
    BEQ B1E5_8D85               ; 8D7D
    CLC                         ; 8D7F
    ADC SndPtr                  ; 8D80
    JMP B1E5_8D7C               ; 8D82
B1E5_8D85:
    LDX SndCurChannel           ; 8D85
    STA SndPtr                  ; 8D88
    RTS                         ; 8D8A
AddPitchStep:
; sound driver: period work bytes = the channel's base period + A (same code as AddPitchStep in other games)
    CLC                         ; 8D8B
    ADC SndNotePeriodLo,X       ; 8D8C
    STA SndPeriod               ; 8D8F
    BCC B1E5_8D9B               ; 8D91
    LDA SndNotePeriodHi,X       ; 8D93
    STA SndPeriod+1             ; 8D96
    INC SndPeriod+1             ; 8D98
    RTS                         ; 8D9A
B1E5_8D9B:
    LDA SndNotePeriodHi,X       ; 8D9B
    STA SndPeriod+1             ; 8D9E
    RTS                         ; 8DA0
SubtractPitchStep:
; sound driver: period work bytes = the channel's base period minus the step value (same code as SubtractPitchStep in other games)
    LDA SndNotePeriodLo,X       ; 8DA1
    SEC                         ; 8DA4
    SBC SndPtr                  ; 8DA5
    BCS B1E5_8DB3               ; 8DA7
    STA SndPeriod               ; 8DA9
    LDA SndNotePeriodHi,X       ; 8DAB
    STA SndPeriod+1             ; 8DAE
    DEC SndPeriod+1             ; 8DB0
    RTS                         ; 8DB2
B1E5_8DB3:
    STA SndPeriod               ; 8DB3
    LDA SndNotePeriodHi,X       ; 8DB5
    STA SndPeriod+1             ; 8DB8
    RTS                         ; 8DBA
B1E5_8DBB:
    CMP #$FE                    ; 8DBB
    BEQ B1E5_8DCD               ; 8DBD
    BCS B1E5_8DF2               ; 8DBF
    INC SndPitchEnvStep,X       ; 8DC1
    LDA SndPitchEnvStep,X       ; 8DC4
    STA SndPitchEnvLoopStep,X   ; 8DC7
    JMP UpdatePitchEnvelope     ; 8DCA
B1E5_8DCD:
    INY                         ; 8DCD
    INC SndPitchEnvLoopCount,X  ; 8DCE
    LDA (SndPtr),Y              ; 8DD1
    CMP SndPitchEnvLoopCount,X  ; 8DD3
    BNE B1E5_8DE9               ; 8DD6
    LDA #$00                    ; 8DD8
    STA SndPitchEnvLoopCount,X  ; 8DDA
    STA SndPitchEnvLoopStep,X   ; 8DDD
    INC SndPitchEnvStep,X       ; 8DE0
    INC SndPitchEnvStep,X       ; 8DE3
    JMP UpdatePitchEnvelope     ; 8DE6
B1E5_8DE9:
    LDA SndPitchEnvLoopStep,X   ; 8DE9
    STA SndPitchEnvStep,X       ; 8DEC
    JMP UpdatePitchEnvelope     ; 8DEF
B1E5_8DF2:
    LDA #$FF                    ; 8DF2
    STA SndPitchEnvDelay,X      ; 8DF4
    RTS                         ; 8DF7
RunSoundStream:
; bit 0 of $0C25 picks one of the two command parsers for the stream at ($92)
    LSR A                       ; 8DF8
    BCC ParseCommandsFormat0    ; 8DF9
    JMP ParseCommandsFormat1    ; 8DFB
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a table, other bytes are notes (same code as ParseCommandsFormat0 in other games)
    LDA SndCurChannel           ; 8DFE
    CMP #$03                    ; 8E01
    BEQ B1E5_8E2B               ; 8E03
    LDA (SndStreamPtr),Y        ; 8E05
    AND #$F0                    ; 8E07
    CMP #$C0                    ; 8E09
    BCS B1E5_8E10               ; 8E0B
    JMP StartNote               ; 8E0D
B1E5_8E10:
    AND #$30                    ; 8E10
    LSR A                       ; 8E12
    LSR A                       ; 8E13
    LSR A                       ; 8E14
    TAX                         ; 8E15
    LDA B1E5_9733,X             ; 8E16
    STA SndPtr                  ; 8E19
    INX                         ; 8E1B
    LDA B1E5_9733,X             ; 8E1C
    STA SndPtr+1                ; 8E1F
    LDX SndCurChannel           ; 8E21
    LDA (SndStreamPtr),Y        ; 8E24
    AND #$0F                    ; 8E26
    JMP (SndPtr)                ; 8E28
B1E5_8E2B:
    LDA (SndStreamPtr),Y        ; 8E2B
    AND #$F0                    ; 8E2D
    CMP #$F0                    ; 8E2F
    BNE B1E5_8E41               ; 8E31
    LDA (SndStreamPtr),Y        ; 8E33
    AND #$0F                    ; 8E35
    CMP #$0B                    ; 8E37
    BCS B1E5_8E3E               ; 8E39
    JMP SetNoteDuration         ; 8E3B
B1E5_8E3E:
    JMP RunStreamControl        ; 8E3E
B1E5_8E41:
    CMP #$E0                    ; 8E41
    BEQ B1E5_8E87               ; 8E43
    CMP #$D0                    ; 8E45
    BEQ B1E5_8E4C               ; 8E47
    JMP SetNoteDuration         ; 8E49
B1E5_8E4C:
    LDA (SndStreamPtr),Y        ; 8E4C
    AND #$0F                    ; 8E4E
    STA SndChanTempo,X          ; 8E50
    LDA SndChanFlags,X          ; 8E53
    AND #$7F                    ; 8E56
    STA SndChanFlags,X          ; 8E58
    INY                         ; 8E5B
    JMP B1E5_8E2B               ; 8E5C
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; 8E5F
    LSR A                       ; 8E61
    LSR A                       ; 8E62
    LSR A                       ; 8E63
    LSR A                       ; 8E64
    CMP #$0F                    ; 8E65
    BNE B1E5_8E6F               ; 8E67
    LDA #$0F                    ; 8E69
    STA SND_CHN                 ; 8E6B
    RTS                         ; 8E6E
B1E5_8E6F:
    CMP #$0C                    ; 8E6F
    BNE B1E5_8E74               ; 8E71
    RTS                         ; 8E73
B1E5_8E74:
    TAX                         ; 8E74
    LDA SndChanFlags+3          ; 8E75
    BMI B1E5_8EB2               ; 8E78
    LDA B1E5_970D,X             ; 8E7A
    LDX SndCurChannel           ; 8E7D
    CMP #$37                    ; 8E80
    BCS PlayDmcSample           ; 8E82
    JMP PlayDrumSound           ; 8E84
B1E5_8E87:
    LDA SndChanFlags,X          ; 8E87
    ORA #$80                    ; 8E8A
    STA SndChanFlags,X          ; 8E8C
    LDA (SndStreamPtr),Y        ; 8E8F
    AND #$0F                    ; 8E91
    CMP #$04                    ; 8E93
    BNE B1E5_8EA0               ; 8E95
    LDA #$03                    ; 8E97
    STA SndDrumKitOffset        ; 8E99
B1E5_8E9C:
    INY                         ; 8E9C
    JMP B1E5_8E2B               ; 8E9D
B1E5_8EA0:
    CMP #$03                    ; 8EA0
    BNE B1E5_8EA9               ; 8EA2
    LDA #$0F                    ; 8EA4
    STA SndDrumKitOffset        ; 8EA6
B1E5_8EA9:
    BNE B1E5_8E9C               ; 8EA9
    LDA #$1B                    ; 8EAB
    STA SndDrumKitOffset        ; 8EAD
    BNE B1E5_8E9C               ; 8EB0
B1E5_8EB2:
    TXA                         ; 8EB2
    CLC                         ; 8EB3
    ADC SndDrumKitOffset        ; 8EB4
    BNE B1E5_8EC2               ; 8EB7
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 8EB9
    SBC #$35                    ; 8EBA
    STA SndCurSound             ; 8EBC
    LDA SndCurSound             ; 8EBF
B1E5_8EC2:
    ASL A                       ; 8EC2
    ASL A                       ; 8EC3
    TAX                         ; 8EC4
    LDA #$0F                    ; 8EC5
    STA SND_CHN                 ; 8EC7
    LDA B1E5_9961,X             ; 8ECA
    STA DMC_FREQ                ; 8ECD
    LDA B1E5_9962,X             ; 8ED0
    STA DMC_RAW                 ; 8ED3
    LDA B1E5_9963,X             ; 8ED6
    STA DMC_START               ; 8ED9
    LDA B1E5_9964,X             ; 8EDC
    STA DMC_LEN                 ; 8EDF
    LDA #$1F                    ; 8EE2
    STA SND_CHN                 ; 8EE4
    LDX #$03                    ; 8EE7
    RTS                         ; 8EE9
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA notes, $FB-$FF flow commands, high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games)
    LDA (SndStreamPtr),Y        ; 8EEA
    CMP #$E6                    ; 8EEC
    BCS B1E5_8EF3               ; 8EEE
    JMP B1E5_8F08               ; 8EF0
B1E5_8EF3:
    CMP #$F0                    ; 8EF3
    BCC B1E5_8F04               ; 8EF5
    AND #$0F                    ; 8EF7
    CMP #$0B                    ; 8EF9
    BCC B1E5_8F00               ; 8EFB
    JMP RunStreamControl        ; 8EFD
B1E5_8F00:
    LDA (SndStreamPtr),Y        ; 8F00
    BNE B1E5_8F08               ; 8F02
B1E5_8F04:
    CPX #$05                    ; 8F04
    BEQ B1E5_8F08               ; 8F06
B1E5_8F08:
    AND #$F0                    ; 8F08
    CMP #$00                    ; 8F0A
    BNE B1E5_8F81               ; 8F0C
    LDA (SndStreamPtr),Y        ; 8F0E
    AND #$0F                    ; 8F10
    BNE B1E5_8F17               ; 8F12
    JMP B1E5_8F81               ; 8F14
B1E5_8F17:
    STA SndChanTempo,X          ; 8F17
    LDA SndChanFlags,X          ; 8F1A
    AND #$F9                    ; 8F1D
    STA SndChanFlags,X          ; 8F1F
    INY                         ; 8F22
    LDA (SndStreamPtr),Y        ; 8F23
    CPX #$02                    ; 8F25
    BEQ B1E5_8F6F               ; 8F27
    CPX #$05                    ; 8F29
    BNE B1E5_8F35               ; 8F2B
    LDA #$30                    ; 8F2D
    STA SndChanDuty,X           ; 8F2F
    JMP B1E5_8F79               ; 8F32
B1E5_8F35:
    STA SndChanDuty,X           ; 8F35
    INY                         ; 8F38
    LDA (SndStreamPtr),Y        ; 8F39
    CMP #$88                    ; 8F3B
    BEQ B1E5_8F62               ; 8F3D
    LDA SndChanFlags,X          ; 8F3F
    ORA #$80                    ; 8F42
    STA SndChanFlags,X          ; 8F44
    LDA (SndStreamPtr),Y        ; 8F47
B1E5_8F49:
    CPX #$04                    ; 8F49
    BNE B1E5_8F50               ; 8F4B
    STA SndSweepCh4             ; 8F4D
B1E5_8F50:
    JSR GetChannelRegister      ; 8F50
    BCS B1E5_8F5B               ; 8F53
    STA SQ1_SWEEP,X             ; 8F55
    JSR SoundRegisterDelay      ; 8F58
B1E5_8F5B:
    LDX SndCurChannel           ; 8F5B
    INY                         ; 8F5E
B1E5_8F5F:
    JMP ParseCommandsFormat1    ; 8F5F
B1E5_8F62:
    LDA SndChanFlags,X          ; 8F62
    AND #$7F                    ; 8F65
    STA SndChanFlags,X          ; 8F67
    LDA #$7F                    ; 8F6A
    JMP B1E5_8F49               ; 8F6C
B1E5_8F6F:
    STA TRI_LINEAR              ; 8F6F
    JSR SoundRegisterDelay      ; 8F72
    INY                         ; 8F75
    JMP ParseCommandsFormat1    ; 8F76
B1E5_8F79:
    CMP #$00                    ; 8F79
    BNE B1E5_8F5F               ; 8F7B
    INY                         ; 8F7D
    JMP ParseCommandsFormat1    ; 8F7E
B1E5_8F81:
    CPX #$05                    ; 8F81
    BNE B1E5_8F8C               ; 8F83
    LDA (SndStreamPtr),Y        ; 8F85
    CMP #$10                    ; 8F87
    BNE B1E5_8F8C               ; 8F89
    INY                         ; 8F8B
B1E5_8F8C:
    LDA SndChanTempo,X          ; 8F8C
    STA SndNoteTimer,X          ; 8F8F
    LDA (SndStreamPtr),Y        ; 8F92
    CPX #$02                    ; 8F94
    BEQ B1E5_8FBB               ; 8F96
    LSR A                       ; 8F98
    LSR A                       ; 8F99
    LSR A                       ; 8F9A
    LSR A                       ; 8F9B
    STA SndNoteLevel,X          ; 8F9C
    CPX #$05                    ; 8F9F
    BEQ B1E5_8FAD               ; 8FA1
    LDA SndChanDuty,X           ; 8FA3
    AND #$10                    ; 8FA6
    BEQ B1E5_8FD7               ; 8FA8
    LDA SndNoteLevel,X          ; 8FAA
B1E5_8FAD:
    ORA SndChanDuty,X           ; 8FAD
B1E5_8FB0:
    JSR GetChannelRegister      ; 8FB0
    BCS B1E5_8FBB               ; 8FB3
    STA SQ1_VOL,X               ; 8FB5
    JSR SoundRegisterDelay      ; 8FB8
B1E5_8FBB:
    LDX SndCurChannel           ; 8FBB
    LDA (SndStreamPtr),Y        ; 8FBE
    AND #$0F                    ; 8FC0
    CPX #$05                    ; 8FC2
    BEQ B1E5_8FCF               ; 8FC4
    STA SndPeriod+1             ; 8FC6
    LDA (SndStreamPtr),Y        ; 8FC8
    BEQ B1E5_8FCF               ; 8FCA
    INY                         ; 8FCC
    LDA (SndStreamPtr),Y        ; 8FCD
B1E5_8FCF:
    STA SndPeriod               ; 8FCF
    JSR WriteChannelPeriod      ; 8FD1
    JMP SaveStreamPointer       ; 8FD4
B1E5_8FD7:
    LDA SndChanDuty,X           ; 8FD7
    JMP B1E5_8FB0               ; 8FDA
StartTriangleNote:
; sound driver: triangle linear counter from the channel setting and the command's low nibble (same code as StartTriangleNote in other games)
    LDA (SndStreamPtr),Y        ; 8FDD
    AND #$0F                    ; 8FDF
    TAX                         ; 8FE1
    INX                         ; 8FE2
    LDA #$00                    ; 8FE3
    STA SndTriangleTick         ; 8FE5
    LDA SndNoteLevel+2          ; 8FE8
    STA SndPtr                  ; 8FEB
    BEQ B1E5_9006               ; 8FED
    CMP #$80                    ; 8FEF
    BCS B1E5_901D               ; 8FF1
    INC SndPtr                  ; 8FF3
    LDA SndPtr                  ; 8FF5
B1E5_8FF7:
    DEX                         ; 8FF7
    BEQ B1E5_9002               ; 8FF8
    CLC                         ; 8FFA
    ADC SndPtr                  ; 8FFB
    BCS B1E5_9006               ; 8FFD
    JMP B1E5_8FF7               ; 8FFF
B1E5_9002:
    CMP #$80                    ; 9002
    BCC B1E5_9008               ; 9004
B1E5_9006:
    LDA #$90                    ; 9006
B1E5_9008:
    STA TRI_LINEAR              ; 9008
    JSR SoundRegisterDelay      ; 900B
    STA SndTriLinear            ; 900E
    LDX SndCurChannel           ; 9011
    LDA SndChanMode,X           ; 9014
    BPL B1E5_901A               ; 9017
    RTS                         ; 9019
B1E5_901A:
    JMP SetNotePeriod           ; 901A
B1E5_901D:
    SEC                         ; 901D
    SBC #$80                    ; 901E
    JMP B1E5_9008               ; 9020
B1E5_9023:
    LDA #$01                    ; 9023
    STA SndVolEnvDelay,X        ; 9025
    LDA SndNoteLevel,X          ; 9028
    JSR SetChannelVolume        ; 902B
    LDA SndVolEnvelope,X        ; 902E
    AND #$0F                    ; 9031
    STA SndVolEnvStep,X         ; 9033
    LDA SndChanFlags,X          ; 9036
    AND #$BB                    ; 9039
    ORA #$02                    ; 903B
    STA SndChanFlags,X          ; 903D
    LDA SndChanMode,X           ; 9040
    AND #$DF                    ; 9043
    STA SndChanMode,X           ; 9045
    JMP SetNotePeriod           ; 9048
SetAltDutyFlagFromBit0:
; sound driver: bit 5 of the channel flags = bit 0 of the channel's envelope byte (same code as SetAltDutyFlagFromBit0 in other games)
    LDA SndChanMode,X           ; 904B
    AND #$DF                    ; 904E
    STA SndChanMode,X           ; 9050
    LDA SndAltDuty,X            ; 9053
    LSR A                       ; 9056
    BCC B1E5_9061               ; 9057
    LDA SndChanMode,X           ; 9059
    ORA #$20                    ; 905C
    STA SndChanMode,X           ; 905E
B1E5_9061:
    RTS                         ; 9061
B1E5_9062:
    AND #$7F                    ; 9062
    STA SndScratch              ; 9064
    TXA                         ; 9066
    SEC                         ; 9067
    SBC SndScratch              ; 9068
    BCS B1E5_90D4               ; 906A
    SEC                         ; 906C
    SBC #$E8                    ; 906D
    TAX                         ; 906F
    LDA B1E5_973B,X             ; 9070
    STA SndPeriod               ; 9073
    INX                         ; 9075
    LDA B1E5_973B,X             ; 9076
    STA SndPeriod+1             ; 9079
    JMP B1E5_90E0               ; 907B
StartNote:
; note command: duration (SetNoteDuration), envelope restart, period from the note table shifted by the octave $0C9D, written by WriteChannelPeriod
    JSR SetNoteDuration         ; 907E
    CPX #$02                    ; 9081
    BNE B1E5_9088               ; 9083
    JMP StartTriangleNote       ; 9085
B1E5_9088:
    JSR SetAltDutyFlagFromBit0  ; 9088
    LDA SndVolEnvelope,X        ; 908B
    BMI B1E5_9023               ; 908E
    LDA #$00                    ; 9090
    STA SndVolumeDrop,X         ; 9092
    STA SndVolEnvStep,X         ; 9095
    STA SndVolEnvLoopStep,X     ; 9098
    STA SndVolEnvLoopCount,X    ; 909B
    STA SndVolEnvDelay,X        ; 909E
    INC SndVolEnvDelay,X        ; 90A1
    STY SndScratch              ; 90A4
    JSR StepVolumeEnvelope      ; 90A6
    LDY SndScratch              ; 90A9
    LDA SndChanFlags,X          ; 90AB
    AND #$B9                    ; 90AE
    STA SndChanFlags,X          ; 90B0
    LDA SndChanMode,X           ; 90B3
    AND #$DF                    ; 90B6
    STA SndChanMode,X           ; 90B8
SetNotePeriod:
; sound driver: period from the note table (high nibble of the command, transposed, octave shift) to the channel and the APU (same code as SetNotePeriod in other games)
    LDA (SndStreamPtr),Y        ; 90BB
    AND #$F0                    ; 90BD
    LSR A                       ; 90BF
    LSR A                       ; 90C0
    LSR A                       ; 90C1
    TAX                         ; 90C2
    TYA                         ; 90C3
    PHA                         ; 90C4
    LDY SndCurChannel           ; 90C5
    LDA SndTranspose,Y          ; 90C8
    BEQ B1E5_90D5               ; 90CB
    BMI B1E5_9062               ; 90CD
    TXA                         ; 90CF
    CLC                         ; 90D0
    ADC SndTranspose,Y          ; 90D1
B1E5_90D4:
    TAX                         ; 90D4
B1E5_90D5:
    LDA B1E5_9753,X             ; 90D5
    STA SndPeriod               ; 90D8
    INX                         ; 90DA
    LDA B1E5_9753,X             ; 90DB
    STA SndPeriod+1             ; 90DE
B1E5_90E0:
    PLA                         ; 90E0
    TAY                         ; 90E1
    LDX SndCurChannel           ; 90E2
    LDA SndOctave,X             ; 90E5
    TAX                         ; 90E8
B1E5_90E9:
    CPX #$05                    ; 90E9
    BEQ B1E5_90F4               ; 90EB
    LSR SndPeriod+1             ; 90ED
    ROR SndPeriod               ; 90EF
    INX                         ; 90F1
    BNE B1E5_90E9               ; 90F2
B1E5_90F4:
    LDX SndCurChannel           ; 90F4
    LDA SndPeriod               ; 90F7
    STA SndNotePeriodLo,X       ; 90F9
    LDA SndPeriod+1             ; 90FC
    STA SndNotePeriodHi,X       ; 90FE
    CPX #$02                    ; 9101
    BEQ B1E5_9120               ; 9103
    LDA SndEchoMode,X           ; 9105
    BMI B1E5_910D               ; 9108
; data region $3CB10A-$3CB10A (code): bank 1E5 $910A: the opcode of JSR $9184 at $910A, the fall-through of the executed BMI $910D at $9108 (LDA $0CCD,X before it) in the sound driver, which every recording took; its operand bytes are the lines for $3CB10B and $3CB10C. Its only read flag is the opcode read after the taken branch
    JSR StorePeriodHistory      ; 910A
B1E5_910D:
    LDA SndChanMode,X           ; 910D
    AND #$10                    ; 9110
    BEQ B1E5_9120               ; 9112
    LDA SndPitchEnvDelaySet,X   ; 9114
    BNE B1E5_9120               ; 9117
    TYA                         ; 9119
    PHA                         ; 911A
    JSR UpdatePitchEnvelope     ; 911B
    PLA                         ; 911E
    TAY                         ; 911F
B1E5_9120:
    JSR WriteChannelPeriod      ; 9120
    JMP SaveStreamPointer       ; 9123
WriteChannelPeriod:
; period $9E/$9F to the channel's period registers (high byte only when it changed)
    CPX #$05                    ; 9126
    BEQ WritePeriodRegisters    ; 9128
    JSR ApplyPitchOffset        ; 912A
    CPX #$02                    ; 912D
    BEQ WritePeriodRegisters    ; 912F
    LDA SndChanMode,X           ; 9131
    AND #$10                    ; 9134
    BEQ B1E5_9140               ; 9136
    LDA SndPitchEnvDelay,X      ; 9138
    CMP #$FF                    ; 913B
    BNE B1E5_9140               ; 913D
    RTS                         ; 913F
B1E5_9140:
    LDA SndPeriod+1             ; 9140
    CMP SndPeriodHiLast,X       ; 9142
    BNE B1E5_9159               ; 9145
    LDA SndChanFlags,X          ; 9147
    AND #$81                    ; 914A
    CMP #$81                    ; 914C
    BEQ WritePeriodRegisters    ; 914E
    LDA SndChanDuty,X           ; 9150
    AND #$10                    ; 9153
    BNE B1E5_9169               ; 9155
WritePeriodRegisters:
; sound driver: the channel's period (high byte with $08, low byte) to its APU timer registers, keeping copies, without the checks of WriteChannelPeriod (its second entry); used by the period-history replay
    LDA SndPeriod+1             ; 9157
B1E5_9159:
    STA SndPeriodHiLast,X       ; 9159
    ORA #$08                    ; 915C
    JSR GetChannelRegister      ; 915E
    BCS B1E5_9169               ; 9161
    STA SQ1_HI,X                ; 9163
    JSR SoundRegisterDelay      ; 9166
B1E5_9169:
    LDA SndPeriod               ; 9169
    LDX SndCurChannel           ; 916B
    CPX #$02                    ; 916E
    BCS B1E5_9175               ; 9170
    STA SndPeriodLoLast,X       ; 9172
B1E5_9175:
    JSR GetChannelRegister      ; 9175
    BCS B1E5_9180               ; 9178
    STA SQ1_LO,X                ; 917A
    JSR SoundRegisterDelay      ; 917D
B1E5_9180:
    LDX SndCurChannel           ; 9180
    RTS                         ; 9183
StorePeriodHistory:
; sound driver: the period $9E/$9F into the channel's 4-entry history ring (same code as StorePeriodHistory in other games); no song of this game uses it
    STY SndPtr                  ; 9184
    LDA SndPeriodHistIndex,X    ; 9186
    CPX #$01                    ; 9189
    BNE B1E5_918F               ; 918B
    ORA #$04                    ; 918D
B1E5_918F:
    TAY                         ; 918F
    LDA SndPeriod+1             ; 9190
    STA SndPeriodHistHi,Y       ; 9192
    LDA SndPeriod               ; 9195
    STA SndPeriodHistLo,Y       ; 9197
    LDA SndEchoMode,X           ; 919A
    AND #$40                    ; 919D
    BEQ B1E5_91BC               ; 919F
    LDA SndEchoMode,X           ; 91A1
    AND #$BF                    ; 91A4
    STA SndEchoMode,X           ; 91A6
    LDA #$03                    ; 91A9
    STA SndScratch              ; 91AB
B1E5_91AD:
    INY                         ; 91AD
    LDA SndPeriod+1             ; 91AE
    STA SndPeriodHistHi,Y       ; 91B0
    LDA SndPeriod               ; 91B3
    STA SndPeriodHistLo,Y       ; 91B5
    DEC SndScratch              ; 91B8
    BNE B1E5_91AD               ; 91BA
B1E5_91BC:
    LDY SndPtr                  ; 91BC
    INC SndPeriodHistIndex,X    ; 91BE
    LDA SndPeriodHistIndex,X    ; 91C1
    AND #$03                    ; 91C4
    STA SndPeriodHistIndex,X    ; 91C6
    RTS                         ; 91C9
ApplyPitchOffset:
; adds the channel's pitch offset $0C98 (bit 7 picks the direction) to the period $9E/$9F
    LDA SndPeriodOffset,X       ; 91CA
    STA SndPtr                  ; 91CD
    BEQ B1E5_91E2               ; 91CF
    BPL B1E5_91E3               ; 91D1
    AND #$7F                    ; 91D3
    STA SndPtr                  ; 91D5
    LDA SndPeriod               ; 91D7
    CLC                         ; 91D9
    ADC SndPtr                  ; 91DA
    STA SndPeriod               ; 91DC
    BCC B1E5_91E2               ; 91DE
    INC SndPeriod+1             ; 91E0
B1E5_91E2:
    RTS                         ; 91E2
B1E5_91E3:
    LDA SndPeriod               ; 91E3
    SEC                         ; 91E5
    SBC SndPtr                  ; 91E6
    STA SndPeriod               ; 91E8
    BCS B1E5_91EE               ; 91EA
    DEC SndPeriod+1             ; 91EC
B1E5_91EE:
    RTS                         ; 91EE
B1E5_91EF:
    JSR SaveStreamPointer       ; 91EF
    DEY                         ; 91F2
    JMP PlayDrumNote            ; 91F3
SetNoteDuration:
; note time $0C13 = $0C1F times the command's low nibble; sets the release time $0CB3
    LDA (SndStreamPtr),Y        ; 91F6
    AND #$0F                    ; 91F8
SetNoteLength:
; sound driver: note length = the channel's base length times A, plus the release point for the squares (same code as SetNoteLength in other games)
    STA SndPtr                  ; 91FA
    BEQ B1E5_920B               ; 91FC
    LDA SndChanTempo,X          ; 91FE
B1E5_9201:
    CLC                         ; 9201
    ADC SndChanTempo,X          ; 9202
    DEC SndPtr                  ; 9205
    BNE B1E5_9201               ; 9207
    BEQ B1E5_920E               ; 9209
B1E5_920B:
    LDA SndChanTempo,X          ; 920B
B1E5_920E:
    STA SndNoteTimer,X          ; 920E
    CPX #$02                    ; 9211
    BCS B1E5_9230               ; 9213
    LDA SndChanMode,X           ; 9215
    AND #$10                    ; 9218
    BEQ B1E5_9230               ; 921A
    LDA SndPitchEnvDelaySet,X   ; 921C
    STA SndPitchEnvDelay,X      ; 921F
    INC SndPitchEnvDelay,X      ; 9222
    LDA #$00                    ; 9225
    STA SndPitchEnvStep,X       ; 9227
    STA SndPitchEnvLoopCount,X  ; 922A
    STA SndPitchEnvLoopStep,X   ; 922D
B1E5_9230:
    CPX #$02                    ; 9230
    BEQ B1E5_9246               ; 9232
    CPX #$03                    ; 9234
    BEQ B1E5_91EF               ; 9236
    LDA SndReleaseFraction,X    ; 9238
    JSR ScaleNoteTime           ; 923B
    STA SndReleaseTime,X        ; 923E
    LDA #$01                    ; 9241
    STA SndFadeTimer,X          ; 9243
B1E5_9246:
    RTS                         ; 9246
ScaleNoteTime:
; ($0C13 times the low nibble of A) divided by 16
    AND #$0F                    ; 9247
    STA SndPtr                  ; 9249
    LDA #$00                    ; 924B
    STA SndScratch              ; 924D
    STA SndScratch+1            ; 924F
B1E5_9251:
    DEC SndPtr                  ; 9251
    BMI B1E5_9263               ; 9253
    CLC                         ; 9255
    LDA SndNoteTimer,X          ; 9256
    ADC SndScratch              ; 9259
    STA SndScratch              ; 925B
    BCC B1E5_9251               ; 925D
    INC SndScratch+1            ; 925F
    BNE B1E5_9251               ; 9261
B1E5_9263:
    ASL A                       ; 9263
    ROL SndScratch+1            ; 9264
    ASL A                       ; 9266
    ROL SndScratch+1            ; 9267
    ASL A                       ; 9269
    ROL SndScratch+1            ; 926A
    ASL A                       ; 926C
    ROL SndScratch+1            ; 926D
    LDA SndScratch+1            ; 926F
    RTS                         ; 9271
GetChannelRegister:
; X = APU register offset of channel X (from a table); carry set when channel 0 is overridden by channel 4 ($0C1D)
    PHA                         ; 9272
    CPX #$00                    ; 9273
    BEQ B1E5_927E               ; 9275
B1E5_9277:
    CLC                         ; 9277
B1E5_9278:
    LDA B1E5_9719,X             ; 9278
    TAX                         ; 927B
    PLA                         ; 927C
    RTS                         ; 927D
B1E5_927E:
    LDA SndChanSound+4          ; 927E
    BEQ B1E5_9277               ; 9281
    SEC                         ; 9283
    BNE B1E5_9278               ; 9284
B1E5_9286:
    JSR SetNoteLength           ; 9286
    LDA #$00                    ; 9289
    CPX #$02                    ; 928B
    BNE B1E5_9295               ; 928D
    JSR SilenceTriangle         ; 928F
    JMP B1E5_92A2               ; 9292
B1E5_9295:
    LDA #$30                    ; 9295
    JSR GetChannelRegister      ; 9297
    BCS B1E5_92A2               ; 929A
    STA SQ1_VOL,X               ; 929C
    JSR SoundRegisterDelay      ; 929F
B1E5_92A2:
    LDX SndCurChannel           ; 92A2
    LDA SndChanFlags,X          ; 92A5
    ORA #$40                    ; 92A8
    STA SndChanFlags,X          ; 92AA
    JMP SaveStreamPointer       ; 92AD
B1E5_92B0:
    STA SndChanTempo,X          ; 92B0
    INY                         ; 92B3
    LDA (SndStreamPtr),Y        ; 92B4
    CPX #$02                    ; 92B6
    BEQ B1E5_930F               ; 92B8
    AND #$F0                    ; 92BA
    STA SndChanDuty,X           ; 92BC
    LDA (SndStreamPtr),Y        ; 92BF
    AND #$0F                    ; 92C1
    STA SndNoteLevel,X          ; 92C3
    INY                         ; 92C6
    LDA (SndStreamPtr),Y        ; 92C7
    AND #$40                    ; 92C9
    BNE B1E5_92D2               ; 92CB
    LDA (SndStreamPtr),Y        ; 92CD
    JMP B1E5_92DE               ; 92CF
B1E5_92D2:
    LDA SndChanMode,X           ; 92D2
    ORA #$80                    ; 92D5
    STA SndChanMode,X           ; 92D7
    LDA (SndStreamPtr),Y        ; 92DA
    AND #$BF                    ; 92DC
B1E5_92DE:
    STA SndVolEnvelope,X        ; 92DE
    BPL B1E5_92E7               ; 92E1
    LDA #$00                    ; 92E3
    BEQ B1E5_92EA               ; 92E5
B1E5_92E7:
    LDA SndNoteLevel,X          ; 92E7
B1E5_92EA:
    STA SndVolumeLimit,X        ; 92EA
    INY                         ; 92ED
B1E5_92EE:
    LDA (SndStreamPtr),Y        ; 92EE
    AND #$0F                    ; 92F0
    STA SndReleaseFraction,X    ; 92F2
    LDA (SndStreamPtr),Y        ; 92F5
    LSR A                       ; 92F7
    LSR A                       ; 92F8
    LSR A                       ; 92F9
    LSR A                       ; 92FA
    STA SndFadeRate,X           ; 92FB
    LDA SndFadeRate,X           ; 92FE
    BNE B1E5_9308               ; 9301
    LDA #$01                    ; 9303
    STA SndFadeRate,X           ; 9305
B1E5_9308:
    STA SndFadeTimer,X          ; 9308
    INY                         ; 930B
    JMP ParseCommandsFormat0    ; 930C
B1E5_930F:
    STA SndNoteLevel+2          ; 930F
    INY                         ; 9312
    JMP ParseCommandsFormat0    ; 9313
B1E5_9316:
    STA SndPtr                  ; 9316
    LDA SndChanMode,X           ; 9318
    AND #$7F                    ; 931B
    STA SndChanMode,X           ; 931D
    LDA SndPtr                  ; 9320
    CMP #$06                    ; 9322
    BCS B1E5_932D               ; 9324
    STA SndOctave,X             ; 9326
    INY                         ; 9329
    JMP ParseCommandsFormat0    ; 932A
B1E5_932D:
    AND #$0F                    ; 932D
    SEC                         ; 932F
    SBC #$06                    ; 9330
    ASL A                       ; 9332
    TAX                         ; 9333
    LDA B1E5_9345,X             ; 9334
    STA SndPtr                  ; 9337
    INX                         ; 9339
    LDA B1E5_9345,X             ; 933A
    STA SndPtr+1                ; 933D
    LDX SndCurChannel           ; 933F
    JMP (SndPtr)                ; 9342
B1E5_9345:
; data region $3CB345-$3CB358 (table): sound command jump table: 10 words, index (command & $0F) - 6 for $E6-$EF (code at $932D)
    .addr B1E5_9359             ; 9345
    .addr B1E5_9370             ; 9347
    .addr B1E5_9382             ; 9349
    .addr B1E5_9386             ; 934B
    .addr B1E5_93B8             ; 934D
    .addr B1E5_93CB             ; 934F
    .addr B1E5_941B             ; 9351
    .addr B1E5_944B             ; 9353
    .addr B1E5_9458             ; 9355
    .addr B1E5_944B             ; 9357
B1E5_9359:
; data region $3CB359-$3CB385 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $932D
    INY                         ; 9359
    LDA (SndStreamPtr),Y        ; 935A
    STA SndChanTempo,X          ; 935C
    LDA SndChanMode,X           ; 935F
    BPL B1E5_936C               ; 9362
    LDA SndChanTempo,X          ; 9364
    AND #$0F                    ; 9367
    STA SndChanTempo,X          ; 9369
B1E5_936C:
    INY                         ; 936C
    JMP ParseCommandsFormat0    ; 936D
B1E5_9370:
    INY                         ; 9370
    LDA (SndStreamPtr),Y        ; 9371
    STA SndVolEnvelope,X        ; 9373
    LDA SndChanMode,X           ; 9376
    AND #$7F                    ; 9379
    STA SndChanMode,X           ; 937B
    INY                         ; 937E
    JMP ParseCommandsFormat0    ; 937F
B1E5_9382:
    INY                         ; 9382
    JMP B1E5_92EE               ; 9383
B1E5_9386:
    INY                         ; 9386
    LDA (SndStreamPtr),Y        ; 9387
    BEQ B1E5_93A0               ; 9389
    AND #$0F                    ; 938B
    BEQ B1E5_93B0               ; 938D
    LDA (SndStreamPtr),Y        ; 938F
    STA SndAltDuty,X            ; 9391
    LDA SndChanMode,X           ; 9394
    ORA #$20                    ; 9397
    STA SndChanMode,X           ; 9399
B1E5_939C:
    INY                         ; 939C
    JMP ParseCommandsFormat0    ; 939D
B1E5_93A0:
    LDA SndChanMode,X           ; 93A0
    AND #$DF                    ; 93A3
    STA SndChanMode,X           ; 93A5
    LDA #$00                    ; 93A8
    STA SndAltDuty,X            ; 93AA
    JMP B1E5_939C               ; 93AD
B1E5_93B0:
    LDA (SndStreamPtr),Y        ; 93B0
    STA SndChanDuty,X           ; 93B2
    JMP B1E5_939C               ; 93B5
B1E5_93B8:
    INY                         ; 93B8
    LDA (SndStreamPtr),Y        ; 93B9
    BMI B1E5_93C5               ; 93BB
    ASL A                       ; 93BD
B1E5_93BE:
    STA SndTranspose,X          ; 93BE
    INY                         ; 93C1
    JMP ParseCommandsFormat0    ; 93C2
B1E5_93C5:
    ASL A                       ; 93C5
    ORA #$80                    ; 93C6
    JMP B1E5_93BE               ; 93C8
B1E5_93CB:
; data region $3CB3CB-$3CB405 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $932D
    INY                         ; 93CB
    LDA (SndStreamPtr),Y        ; 93CC
    BEQ B1E5_940F               ; 93CE
    SEC                         ; 93D0
    SBC #$50                    ; 93D1
    STA SndPitchEnvelope,X      ; 93D3
    LDA SndChanMode,X           ; 93D6
    ORA #$10                    ; 93D9
    STA SndChanMode,X           ; 93DB
    INY                         ; 93DE
    LDA (SndStreamPtr),Y        ; 93DF
    AND #$F0                    ; 93E1
    LSR A                       ; 93E3
    LSR A                       ; 93E4
    LSR A                       ; 93E5
    LSR A                       ; 93E6
    CMP #$00                    ; 93E7
    BEQ B1E5_9401               ; 93E9
    STA SndPtr                  ; 93EB
    DEC SndPtr                  ; 93ED
    BEQ B1E5_93FE               ; 93EF
    LDA SndChanTempo,X          ; 93F1
    CLC                         ; 93F4
B1E5_93F5:
    ADC SndChanTempo,X          ; 93F5
    DEC SndPtr                  ; 93F8
    BNE B1E5_93F5               ; 93FA
    BEQ B1E5_9401               ; 93FC
B1E5_93FE:
    LDA SndChanTempo,X          ; 93FE
B1E5_9401:
    STA SndPitchEnvDelaySet,X   ; 9401
    LDA (SndStreamPtr),Y        ; 9404
; data region $3CB406-$3CB406 (code): bank 1E5 $9406: the opcode of AND #$0F at $9406 (LDA ($92),Y / AND #$0F / STA $0CC1,X / INY / JMP $8DFE), between the never-run driver command handler the line before identifies and its rest in the next line. Its only read flag is the wrong-page dummy read of the taken BEQ $9506 at $94F9
    AND #$0F                    ; 9406
    STA SndPitchEnvScale,X      ; 9408
    INY                         ; 940B
    JMP ParseCommandsFormat0    ; 940C
B1E5_940F:
    LDA SndChanMode,X           ; 940F
    AND #$EF                    ; 9412
    STA SndChanMode,X           ; 9414
    INY                         ; 9417
    JMP ParseCommandsFormat0    ; 9418
B1E5_941B:
    INY                         ; 941B
    LDA SndChanMode,X           ; 941C
    BPL B1E5_9429               ; 941F
    LDA (SndStreamPtr),Y        ; 9421
    AND #$0F                    ; 9423
    BEQ B1E5_9444               ; 9425
    BNE B1E5_942D               ; 9427
B1E5_9429:
    LDA (SndStreamPtr),Y        ; 9429
    BEQ B1E5_9444               ; 942B
B1E5_942D:
    CMP #$04                    ; 942D
    BCC B1E5_9436               ; 942F
    SEC                         ; 9431
    SBC #$03                    ; 9432
    ORA #$10                    ; 9434
B1E5_9436:
    ORA #$40                    ; 9436
    STA SndEchoMode,X           ; 9438
    LDA #$00                    ; 943B
    STA SndPeriodHistIndex,X    ; 943D
B1E5_9440:
    INY                         ; 9440
    JMP ParseCommandsFormat0    ; 9441
B1E5_9444:
    LDA #$80                    ; 9444
    STA SndEchoMode,X           ; 9446
    BNE B1E5_9440               ; 9449
B1E5_944B:
    INY                         ; 944B
    LDA (SndStreamPtr),Y        ; 944C
    STA SndPeriodOffset,X       ; 944E
    LDA SndChanFlags,X          ; 9451
    INY                         ; 9454
    JMP ParseCommandsFormat0    ; 9455
B1E5_9458:
    INY                         ; 9458
    LDA (SndStreamPtr),Y        ; 9459
    STA SndFrameDivider         ; 945B
    LDA #$00                    ; 945E
    STA SndFrameDivCount        ; 9460
    INY                         ; 9463
    JMP ParseCommandsFormat0    ; 9464
B1E5_9467:
    LDA SndLoopStartLo,X        ; 9467
    STA SndStreamLo,X           ; 946A
    LDA SndLoopStartHi,X        ; 946D
    STA SndStreamHi,X           ; 9470
    JMP B1E5_94A9               ; 9473
B1E5_9476:
    INY                         ; 9476
    LDA (SndStreamPtr),Y        ; 9477
    CMP #$FF                    ; 9479
    BNE B1E5_949F               ; 947B
    INY                         ; 947D
    LDA (SndStreamPtr),Y        ; 947E
    STA SndStreamLo,X           ; 9480
    STA SndPtr                  ; 9483
    INY                         ; 9485
    LDA (SndStreamPtr),Y        ; 9486
    STA SndStreamHi,X           ; 9488
    STA SndStreamPtr+1          ; 948B
    LDA SndPtr                  ; 948D
    STA SndStreamPtr            ; 948F
    LDY #$00                    ; 9491
B1E5_9493:
    LDA SndChanFlags,X          ; 9493
    LSR A                       ; 9496
    BCS B1E5_949C               ; 9497
    JMP ParseCommandsFormat0    ; 9499
B1E5_949C:
    JMP ParseCommandsFormat1    ; 949C
B1E5_949F:
    INC SndLoopCount,X          ; 949F
    CMP SndLoopCount,X          ; 94A2
    BEQ B1E5_94B7               ; 94A5
    BCS B1E5_9467               ; 94A7
B1E5_94A9:
    LDY #$00                    ; 94A9
    LDA SndStreamLo,X           ; 94AB
    STA SndStreamPtr            ; 94AE
    LDA SndStreamHi,X           ; 94B0
    STA SndStreamPtr+1          ; 94B3
    BNE B1E5_9493               ; 94B5
B1E5_94B7:
    LDA #$00                    ; 94B7
    STA SndLoopCount,X          ; 94B9
    LDA SndChanFlags,X          ; 94BC
    AND #$F7                    ; 94BF
    STA SndChanFlags,X          ; 94C1
    INY                         ; 94C4
    TYA                         ; 94C5
    CLC                         ; 94C6
    ADC SndStreamPtr            ; 94C7
    STA SndStreamPtr            ; 94C9
    LDA #$00                    ; 94CB
    TAY                         ; 94CD
    ADC SndStreamPtr+1          ; 94CE
    STA SndStreamPtr+1          ; 94D0
    LDA SndChanFlags,X          ; 94D2
    LSR A                       ; 94D5
    BCS B1E5_94DB               ; 94D6
    JMP ParseCommandsFormat0    ; 94D8
B1E5_94DB:
    LDA SndChanFlags,X          ; 94DB
    AND #$FB                    ; 94DE
    STA SndChanFlags,X          ; 94E0
    JMP ParseCommandsFormat1    ; 94E3
RunStreamControl:
; stream commands $FB-$FF: loop start/count, call, return, end
    CMP #$0E                    ; 94E6
    BEQ B1E5_9476               ; 94E8
    BCC B1E5_94EF               ; 94EA
    JMP EndSoundChannel         ; 94EC
B1E5_94EF:
    CMP #$0D                    ; 94EF
    BEQ B1E5_952C               ; 94F1
    CMP #$0C                    ; 94F3
    BEQ B1E5_9520               ; 94F5
    CMP #$0B                    ; 94F7
    BEQ B1E5_9506               ; 94F9
    LDA (SndStreamPtr),Y        ; 94FB
    AND #$0F                    ; 94FD
    STA SndVolumeLimit,X        ; 94FF
    INY                         ; 9502
    JMP ParseCommandsFormat0    ; 9503
B1E5_9506:
    INY                         ; 9506
    TYA                         ; 9507
    CLC                         ; 9508
    ADC SndStreamPtr            ; 9509
    STA SndLoopStartLo,X        ; 950B
    LDA #$00                    ; 950E
    ADC SndStreamPtr+1          ; 9510
    STA SndLoopStartHi,X        ; 9512
    LDA SndChanFlags,X          ; 9515
    ORA #$08                    ; 9518
    STA SndChanFlags,X          ; 951A
    JMP RunSoundStream          ; 951D
B1E5_9520:
    INY                         ; 9520
    LDA SndChanFlags,X          ; 9521
    AND #$DF                    ; 9524
    STA SndChanFlags,X          ; 9526
    JMP RunSoundStream          ; 9529
B1E5_952C:
    LDA SndChanFlags,X          ; 952C
    AND #$20                    ; 952F
    BEQ B1E5_9536               ; 9531
    JMP B1E5_9554               ; 9533
B1E5_9536:
    JSR ReadStreamPointer       ; 9536
    INY                         ; 9539
    TYA                         ; 953A
    CLC                         ; 953B
    ADC SndStreamPtr            ; 953C
    STA SndReturnLo,X           ; 953E
    LDA #$00                    ; 9541
    TAY                         ; 9543
    ADC SndStreamPtr+1          ; 9544
    STA SndReturnHi,X           ; 9546
    LDA SndChanFlags,X          ; 9549
    ORA #$20                    ; 954C
    STA SndChanFlags,X          ; 954E
    JMP B1E5_94A9               ; 9551
B1E5_9554:
    LDA SndReturnLo,X           ; 9554
    STA SndStreamPtr            ; 9557
    LDA SndReturnHi,X           ; 9559
    STA SndStreamPtr+1          ; 955C
    LDA SndChanFlags,X          ; 955E
    AND #$DF                    ; 9561
    STA SndChanFlags,X          ; 9563
    LDY #$00                    ; 9566
    JMP RunSoundStream          ; 9568
EndSoundChannel:
; clears $0C19,X and jumps through the channel's end handler table
    LDA SndChanSound,X          ; 956B
    STA SndScratch              ; 956E
    LDA #$00                    ; 9570
    STA SndChanSound,X          ; 9572
    TXA                         ; 9575
    ASL A                       ; 9576
    TAX                         ; 9577
    LDA B1E5_9727,X             ; 9578
    STA SndPtr                  ; 957B
    INX                         ; 957D
    LDA B1E5_9727,X             ; 957E
    STA SndPtr+1                ; 9581
    LDX SndCurChannel           ; 9583
    JMP (SndPtr)                ; 9586
B1E5_9589:
    LDA #$30                    ; 9589
    JSR GetChannelRegister      ; 958B
    BCS B1E5_9596               ; 958E
    STA SQ1_VOL,X               ; 9590
    JSR SoundRegisterDelay      ; 9593
B1E5_9596:
    LDX SndCurChannel           ; 9596
    RTS                         ; 9599
SilenceTriangle:
; SND_CHN $0B, triangle linear counter 0, SND_CHN $0F
    LDA #$0B                    ; 959A
    STA SND_CHN                 ; 959C
    LDA #$00                    ; 959F
    STA TRI_LINEAR              ; 95A1
    LDA #$0F                    ; 95A4
    STA SND_CHN                 ; 95A6
    RTS                         ; 95A9
B1E5_95AA:
    LDX SndCurRegOffset         ; 95AA
    LDA #$30                    ; 95AD
    STA SQ1_VOL,X               ; 95AF
    JSR SoundRegisterDelay      ; 95B2
    LDA #$7F                    ; 95B5
    STA SQ1_SWEEP,X             ; 95B7
    JSR SoundRegisterDelay      ; 95BA
    LDA SndChanFlags+4          ; 95BD
    AND #$F9                    ; 95C0
    STA SndChanFlags+4          ; 95C2
    STX SndStoppedReg           ; 95C5
    LDA SndChanSound,X          ; 95C8
    BEQ B1E5_95D3               ; 95CB
    LDY SndCurRegOffset         ; 95CD
    JSR RestoreMusicChannel     ; 95D0
B1E5_95D3:
    LDX SndCurChannel           ; 95D3
    RTS                         ; 95D6
B1E5_95D7:
; data region $3CB5D7-$3CB5D7 (code): bank 1E5 $95D7: the opcode of LDA #$30 at $95D7 (LDA #$30 / STA $400C / JSR $95FD / RTS, the rest is the next line): entry 3, the noise channel, of the per-channel end-of-sound jump table $9727 (.word $95D7 at $972D), read by LDA $9727,X at $9578/$957E with X = channel * 2. Its only read flag is the dummy read after the RTS at $95D6
    LDA #$30                    ; 95D7
    STA NOISE_VOL               ; 95D9
    JSR SoundRegisterDelay      ; 95DC
    RTS                         ; 95DF
SaveStreamPointer:
; stores ($92)+Y+1 as the channel's stream pointer $0C37/$0C3D
    INY                         ; 95E0
    TYA                         ; 95E1
    CLC                         ; 95E2
    ADC SndStreamPtr            ; 95E3
    STA SndStreamLo,X           ; 95E5
    LDA #$00                    ; 95E8
    ADC SndStreamPtr+1          ; 95EA
    STA SndStreamHi,X           ; 95EC
    RTS                         ; 95EF
ReadStreamPointer:
; next two stream bytes to the channel's stream pointer $0C37/$0C3D
    INY                         ; 95F0
    LDA (SndStreamPtr),Y        ; 95F1
    STA SndStreamLo,X           ; 95F3
    INY                         ; 95F6
    LDA (SndStreamPtr),Y        ; 95F7
    STA SndStreamHi,X           ; 95F9
    RTS                         ; 95FC
SoundRegisterDelay:
; ten NOPs; called after every APU register write
    NOP                         ; 95FD
    NOP                         ; 95FE
    NOP                         ; 95FF
    NOP                         ; 9600
    NOP                         ; 9601
    NOP                         ; 9602
    NOP                         ; 9603
    NOP                         ; 9604
    NOP                         ; 9605
    NOP                         ; 9606
    RTS                         ; 9607
UpdateSound:
; called by the NMI: power/idle checks, then sound request $0CDF ($FF none, $FE stop all, else StartSoundRequest), UpdateSoundChannels
    JSR CheckPowerAndIdle       ; 9608
    LDA SndRequest              ; 960B
    CMP #$FF                    ; 960E
    BEQ B1E5_961E               ; 9610
    CMP #$FE                    ; 9612
    BEQ B1E5_9622               ; 9614
    JSR StartSoundRequest       ; 9616
    LDA #$FF                    ; 9619
    STA SndRequest              ; 961B
B1E5_961E:
    JSR UpdateSoundChannels     ; 961E
    RTS                         ; 9621
B1E5_9622:
    LDA #$00                    ; 9622
    STA SndChanSound            ; 9624
    STA SndChanSound+1          ; 9627
    STA SndChanSound+2          ; 962A
    STA SndChanSound+3          ; 962D
    STA SndChanSound+4          ; 9630
    STA SndChanSound+5          ; 9633
    JSR SilenceAPU              ; 9636
    JSR UpdateSoundChannels     ; 9639
    LDA #$FF                    ; 963C
    STA SndRequest              ; 963E
    RTS                         ; 9641
StartSoundRequest:
; sound request $0CDF through a table to StartSound
    LDY SndRequest              ; 9642
    LDA B1E5_99EE,Y             ; 9645
    JSR StartSound              ; 9648
    RTS                         ; 964B
PlayDrumSound:
; drum sound below $37 for the noise-channel note (PlayDrumNote): saved, SelectSoundStubY with $3D (result unused), then the sound is started like any other sound
    STA SndPeriodHistHi+2       ; 964C
    LDA #$3D                    ; 964F
    JSR SelectSoundStubY        ; 9651
    LDA SndPeriodHistHi+2       ; 9654
    JSR StartSound              ; 9657
    TAY                         ; 965A
    LDA #$07                    ; 965B
    RTS                         ; 965D
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7 (same code as SelectSoundStubY in other games)
    LDY #$31                    ; 965E
    CMP #$32                    ; 9660
    BEQ B1E5_966A               ; 9662
    CMP #$36                    ; 9664
    BEQ B1E5_966A               ; 9666
    LDY #$3D                    ; 9668
B1E5_966A:
    LDA #$07                    ; 966A
    RTS                         ; 966C
CheckPowerAndIdle:
; CheckPowerButton then CheckIdlePowerOff
    JSR CheckPowerButton        ; 966D
    JSR CheckIdlePowerOff       ; 9670
    RTS                         ; 9673
CheckPowerButton:
; on a change of $412C bit 7: a short press jumps to ReturnToMenu, a hold of $0FF4 frames writes $411C (power off) and clears the signature $0FFC-$0FFF
    LDA PowerSwitchState        ; 9674
    EOR VT_412C                 ; 9677
    AND #$80                    ; 967A
    BEQ B1E5_96B2               ; 967C
    LDA VT_412C                 ; 967E
    AND #$80                    ; 9681
    STA PowerSwitchState        ; 9683
    LDA PowerSwitchState        ; 9686
    AND #$80                    ; 9689
    BNE B1E5_96AC               ; 968B
    LDA PowerPressTime          ; 968D
    CMP PowerShortPress         ; 9690
    BCS B1E5_9698               ; 9693
    JMP ReturnToMenu            ; 9695
B1E5_9698:
    LDA #$04                    ; 9698
    STA VT_411C                 ; 969A
    LDA #$00                    ; 969D
    STA WarmBootSignature       ; 969F
    STA WarmBootSignature+1     ; 96A2
    STA WarmBootSignature+2     ; 96A5
    STA WarmBootSignature+3     ; 96A8
    RTS                         ; 96AB
B1E5_96AC:
    LDA #$00                    ; 96AC
    STA PowerPressTime          ; 96AE
    RTS                         ; 96B1
B1E5_96B2:
    LDA PowerSwitchState        ; 96B2
    BEQ B1E5_96C1               ; 96B5
    LDA PowerPressTime          ; 96B7
    CMP #$FF                    ; 96BA
    BEQ B1E5_96C1               ; 96BC
    INC PowerPressTime          ; 96BE
B1E5_96C1:
    RTS                         ; 96C1
CheckIdlePowerOff:
; idle counter $0FF2/$0FF3 reset by any held button; past $0FF6/$0FF7 writes $411C (power off) and clears the signature
    LDA VT_412C                 ; 96C2
    AND #$80                    ; 96C5
    BNE B1E5_970C               ; 96C7
    LDA PadHeld                 ; 96C9
    BEQ B1E5_96D6               ; 96CB
    LDA #$00                    ; 96CD
    STA IdleTimer               ; 96CF
    STA IdleTimer+1             ; 96D2
    RTS                         ; 96D5
B1E5_96D6:
    LDA IdleTimer               ; 96D6
    CLC                         ; 96D9
    ADC #$01                    ; 96DA
    STA IdleTimer               ; 96DC
    LDA IdleTimer+1             ; 96DF
    ADC #$00                    ; 96E2
    STA IdleTimer+1             ; 96E4
    LDA IdleTimer+1             ; 96E7
    CMP IdleLimit+1             ; 96EA
    BCC B1E5_970C               ; 96ED
    BNE B1E5_96F9               ; 96EF
    LDA IdleTimer               ; 96F1
    CMP IdleLimit               ; 96F4
    BCC B1E5_970C               ; 96F7
B1E5_96F9:
    LDA #$04                    ; 96F9
    STA VT_411C                 ; 96FB
    LDA #$00                    ; 96FE
    STA WarmBootSignature       ; 9700
    STA WarmBootSignature+1     ; 9703
    STA WarmBootSignature+2     ; 9706
    STA WarmBootSignature+3     ; 9709
B1E5_970C:
    RTS                         ; 970C
B1E5_970D:
; data region $3CB70D-$3CB70D (table): bank 1E5 $970D: entry 0 ($01) of the 12-entry drum sound table read by LDA $970D,X at $8E7A, X = the high nibble of the noise-channel stream byte; the next line holds entries 1-$B. No recording played a drum note (the reader has no execution flag): the byte's read flag is the dummy read after the RTS at $970C
    .byte $01
; data region $3CB70E-$3CB718 (table): noise-note to sound number table, 12 entries indexed by the note nibble (LDA $970D,X at $8E7A)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1E5_9719:
    .byte $00,$04,$08,$0C,$00,$0C
B1E5_971F:
    .addr StepVolumeEnvelope    ; 971F
; data region $3CB721-$3CB722 (table): sound jump table, 4 words indexed by channel flags & $06 (code at $8B4D)
    .addr B1E5_8C47             ; 9721
    .addr B1E5_8C5B             ; 9723
    .addr B1E5_8CAC             ; 9725
B1E5_9727:
; data region $3CB727-$3CB72E (table): sound jump table, one word per channel 0-5 (code at $9575)
    .addr B1E5_9589             ; 9727
    .addr B1E5_9589             ; 9729
    .addr SilenceTriangle       ; 972B
    .addr B1E5_95D7             ; 972D
    .addr B1E5_95AA             ; 972F
    .addr B1E5_9589             ; 9731
B1E5_9733:
    .addr B1E5_9286             ; 9733
    .addr B1E5_92B0             ; 9735
    .addr B1E5_9316             ; 9737
    .addr RunStreamControl      ; 9739
B1E5_973B:
; data region $3CB73B-$3CB782 (table): note period table, 36 words: read at $90D5 (base $9753, note*2 + transpose) and at $9070 (negative transpose, base $973B)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1E5_9753:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B1E5_9783:
; data region $3CB783-$3CB786 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $00,$05
    .addr B1E5_99D1             ; 9785
B1E5_9787:
; data region $3CB787-$3CB78A (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $00,$05
    .addr B1E5_99D1             ; 9789
B1E5_978B:
; data region $3CB78B-$3CB78E (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $00,$05
    .addr B1E5_99D7             ; 978D
B1E5_978F:
; data region $3CB78F-$3CB792 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $00,$05
    .addr B1E5_99E4             ; 9791
B1E5_9793:
; data region $3CB793-$3CB796 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $00,$05
    .addr B1E5_99E4             ; 9795
B1E5_9797:
; data region $3CB797-$3CB960 (table): envelope pointer table ($9797, 49 words, up to the first record) and the envelope records they point at, read through ($F2),Y by the volume envelope code at $8B9B and the pitch envelope code at $8D2F; each record ends with $FF or $FE count
    .addr B1E5_97F9             ; 9797
    .addr B1E5_97FF             ; 9799
    .addr B1E5_9805             ; 979B
    .addr B1E5_980B             ; 979D
    .addr B1E5_9811             ; 979F
    .addr B1E5_9818             ; 97A1
    .addr B1E5_981E             ; 97A3
    .addr B1E5_9824             ; 97A5
    .addr B1E5_982A             ; 97A7
    .addr B1E5_9831             ; 97A9
    .addr B1E5_9835             ; 97AB
    .addr B1E5_983B             ; 97AD
    .addr B1E5_9841             ; 97AF
    .addr B1E5_984B             ; 97B1
    .addr B1E5_9851             ; 97B3
    .addr B1E5_9857             ; 97B5
    .addr B1E5_985C             ; 97B7
    .addr B1E5_9863             ; 97B9
    .addr B1E5_986A             ; 97BB
    .addr B1E5_9870             ; 97BD
    .addr B1E5_9875             ; 97BF
    .addr B1E5_987B             ; 97C1
    .addr B1E5_9882             ; 97C3
    .addr B1E5_9888             ; 97C5
    .addr B1E5_988F             ; 97C7
    .addr B1E5_9895             ; 97C9
    .addr B1E5_989E             ; 97CB
    .addr B1E5_98A3             ; 97CD
    .addr B1E5_98AA             ; 97CF
    .addr B1E5_98B0             ; 97D1
    .addr B1E5_98B7             ; 97D3
    .addr B1E5_98BD             ; 97D5
    .addr B1E5_98C3             ; 97D7
    .addr B1E5_98CC             ; 97D9
    .addr B1E5_98D4             ; 97DB
    .addr B1E5_98DA             ; 97DD
    .addr B1E5_98DF             ; 97DF
    .addr B1E5_98E5             ; 97E1
    .addr B1E5_98EC             ; 97E3
    .addr B1E5_98F3             ; 97E5
    .addr B1E5_98F9             ; 97E7
    .addr B1E5_9900             ; 97E9
    .addr B1E5_990F             ; 97EB
    .addr B1E5_991E             ; 97ED
    .addr B1E5_992D             ; 97EF
    .addr B1E5_993C             ; 97F1
    .addr B1E5_9941             ; 97F3
    .addr B1E5_9942             ; 97F5
    .addr B1E5_9952             ; 97F7
B1E5_97F9:
    .byte $14,$25,$34,$30,$11,$FF
B1E5_97FF:
    .byte $16,$25,$34,$30,$11,$FF
B1E5_9805:
    .byte $15,$16,$15,$14,$13,$FF
B1E5_980B:
    .byte $14,$25,$34,$43,$52,$FF
B1E5_9811:
    .byte $18,$17,$16,$15,$14,$13,$FF
B1E5_9818:
    .byte $14,$25,$36,$35,$34,$FF
B1E5_981E:
    .byte $17,$28,$37,$30,$12,$FF
B1E5_9824:
    .byte $17,$16,$15,$14,$13,$FF
B1E5_982A:
    .byte $14,$15,$16,$15,$14,$13,$FF
B1E5_9831:
    .byte $16,$25,$34,$FF
B1E5_9835:
    .byte $16,$15,$34,$43,$52,$FF
B1E5_983B:
    .byte $14,$14,$34,$43,$52,$FF
B1E5_9841:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B1E5_984B:
    .byte $16,$15,$34,$43,$52,$FF
B1E5_9851:
    .byte $1A,$24,$23,$12,$11,$FF
B1E5_9857:
    .byte $19,$25,$34,$43,$FF
B1E5_985C:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B1E5_9863:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B1E5_986A:
    .byte $16,$15,$24,$33,$43,$FF
B1E5_9870:
    .byte $17,$15,$14,$43,$FF
B1E5_9875:
    .byte $1B,$16,$25,$34,$43,$FF
B1E5_987B:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B1E5_9882:
    .byte $19,$16,$25,$34,$43,$FF
B1E5_9888:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1E5_988F:
    .byte $16,$16,$15,$14,$13,$FF
B1E5_9895:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B1E5_989E:
    .byte $18,$35,$24,$13,$FF
B1E5_98A3:
    .byte $17,$16,$35,$34,$33,$12,$FF
B1E5_98AA:
    .byte $15,$16,$15,$14,$13,$FF
B1E5_98B0:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1E5_98B7:
    .byte $1A,$18,$17,$16,$15,$FF
B1E5_98BD:
    .byte $18,$16,$25,$34,$43,$FF
B1E5_98C3:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B1E5_98CC:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B1E5_98D4:
    .byte $16,$15,$24,$33,$42,$FF
B1E5_98DA:
    .byte $14,$25,$34,$43,$FF
B1E5_98DF:
    .byte $15,$27,$16,$15,$14,$FF
B1E5_98E5:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B1E5_98EC:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B1E5_98F3:
    .byte $14,$16,$15,$14,$13,$FF
B1E5_98F9:
    .byte $14,$14,$35,$44,$53,$42,$FF
B1E5_9900:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1E5_990F:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1E5_991E:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1E5_992D:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B1E5_993C:
    .byte $FB,$10,$17,$FE,$FF
B1E5_9941:
    .byte $FF
B1E5_9942:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1E5_9952:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1E5_9961:
; data region $3CB961-$3CB9D0 (table): DMC sample table, 4 bytes ($4010-$4013) per entry, read at $8ECA with index sound - $35 (sounds $37 and up) or note + $0584; 28 entries up to the stream data that follows
    .byte $0F
B1E5_9962:
    .byte $00
B1E5_9963:
    .byte $05
B1E5_9964:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B1E5_99D1:
; data region $3CB9D1-$3CB9ED (sound): the streams of drum sounds 1-5 ($99D1: 6 bytes, $99D7: 13 bytes, $99E4: 10 bytes, each ending $FF), pointed at by the sound headers $9783-$9796 (channel 5) that the sound pointer table $9A1E gives for sounds 1-5; read by the sound driver once PlayDrumSound ($964C, JSR StartSound at $9657) starts one for a noise-channel note
    .byte $01,$45,$24,$21,$11,$FF
B1E5_99D7:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B1E5_99E4:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1E5_99EE:
    .byte $28
; data region $3CB9EF-$3CBA1D (table): sound request table: request $05CD (or the game's own request byte) -> sound number, read by LDA $99EE,Y at $9645; 48 entries up to the sound pointer table
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06
    .byte $07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16
    .byte $17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1E5_9A1E:
; data region $3CBA1E-$3CBA79 (table): sound pointer table, 46 words up to the first sound header (StartSound takes sounds below $37; LDA $9A1E,Y at $89B4)
    .byte $00,$00
    .addr B1E5_9783             ; 9A20
    .addr B1E5_9787             ; 9A22
    .addr B1E5_978B             ; 9A24
    .addr B1E5_978F             ; 9A26
    .addr B1E5_9793             ; 9A28
    .addr B1E5_9BC1             ; 9A2A
    .addr B1E5_9BCB             ; 9A2C
    .addr B1E5_9BE0             ; 9A2E
    .addr B1E5_9BFF             ; 9A30
    .addr B1E5_9C09             ; 9A32
    .addr B1E5_9C25             ; 9A34
    .addr B1E5_9C41             ; 9A36
    .addr B1E5_9C5F             ; 9A38
    .addr B1E5_9C78             ; 9A3A
    .addr B1E5_9C8E             ; 9A3C
    .addr B1E5_9C96             ; 9A3E
    .addr B1E5_9CD7             ; 9A40
    .addr B1E5_9CEF             ; 9A42
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr B1E5_9A7A             ; 9A6E
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B1E5_9A7A:
    .byte $02,$00
    .addr B1E5_9A84             ; 9A7C
    .byte $01
    .addr B1E5_9B0B             ; 9A7F
    .byte $02
    .addr B1E5_9B67             ; 9A82
B1E5_9A84:
    .byte $E9,$30,$EA,$05,$D7,$B1,$17,$72,$E3,$42,$40,$91,$41,$72,$50,$43
    .byte $22,$20,$91,$21,$52,$40,$23,$E4,$B1,$B1,$B1,$E3,$01,$E4,$B1,$91
    .byte $91,$71,$9F,$90,$E3,$00,$40,$90,$E4,$90,$E3,$00,$40,$90,$E4,$90
    .byte $E3,$00,$40,$90,$E4,$90,$E3,$00,$40,$90,$E4,$90,$E3,$20,$50,$90
    .byte $E4,$90,$E3,$20,$50,$90,$E4,$90,$E3,$20,$50,$90,$E4,$90,$E3,$20
    .byte $50,$90,$E4,$40,$70,$B0,$E3,$40,$E4,$40,$70,$B0,$E3,$40,$E4,$40
    .byte $70,$B0,$E3,$40,$E4,$40,$70,$B0,$E3,$40,$93,$43,$03,$E4,$93,$E3
    .byte $20,$40,$51,$00,$20,$41,$E4,$B0,$E3,$00,$41,$E4,$B0,$E3,$00,$41
    .byte $E4,$9F,$FE,$FF
    .addr B1E5_9A84             ; 9B08
; data region $3CBB0A-$3CBB0A (unused): $FD byte (the driver's call/return command) after the stream command FE FF $9A84 (jump back to the start) that ends the music stream $9A84: the parser reloads the stream pointer on FE FF, so it never reaches this byte; the next stream $9B0B starts right after it
    .byte $FD
B1E5_9B0B:
    .byte $EA,$05,$D7,$B1,$17,$72,$E4,$41,$91,$41,$91,$41,$91,$41,$91,$21
    .byte $91,$21,$91,$21,$91,$21,$91,$41,$71,$41,$71,$71,$41,$41,$71,$01
    .byte $41,$91,$01,$41,$91,$01,$41,$01,$41,$91,$41,$01,$41,$91,$41,$21
    .byte $51,$91,$51,$21,$51,$91,$51,$41,$71,$B1,$71,$41,$71,$B1,$71,$91
    .byte $41,$01,$91,$41,$01,$91,$41,$21,$51,$41,$91,$41,$71,$41,$71,$91
    .byte $41,$01,$91,$91,$41,$01,$91,$FE,$FF
    .addr B1E5_9B0B             ; 9B64
; data region $3CBB66-$3CBB66 (unused): $FD byte (the driver's call/return command) after the stream command FE FF $9B0B (jump back to the start) that ends the music stream $9B0B: the parser reloads the stream pointer on FE FF, so it never reaches this byte; the next stream $9B67 starts right after it
    .byte $FD
B1E5_9B67:
    .byte $EA,$05,$D7,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$01,$C1,$01
    .byte $C1,$01,$C1,$01,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $C1,$21,$C1,$C1,$21,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$21,$C1,$C1,$21,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$FE,$FF
    .addr B1E5_9B67             ; 9BBE
; data region $3CBBC0-$3CBBC0 (unused): $FD byte (the driver's call/return command) after the stream command FE FF $9B67 (jump back to the start) that ends the music stream $9B67: the parser reloads the stream pointer on FE FF, so it never reaches this byte; the sound header $9BC1 starts right after it
    .byte $FD
B1E5_9BC1:
; data region $3CBBC1-$3CBBC4 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $00,$04
    .addr B1E5_9BC5             ; 9BC3
B1E5_9BC5:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B1E5_9BCB:
; data region $3CBBCB-$3CBBCE (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $00,$04
    .addr B1E5_9BCF             ; 9BCD
B1E5_9BCF:
    .byte $02,$30,$02,$F3,$BA,$83,$97,$53,$37,$23,$17,$00,$33,$03,$32,$00
    .byte $FF
B1E5_9BE0:
    .byte $00,$04
    .addr B1E5_9BE4             ; 9BE2
B1E5_9BE4:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B1E5_9BFF:
; data region $3CBBFF-$3CBC02 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $00,$04
    .addr B1E5_9C03             ; 9C01
B1E5_9C03:
    .byte $0F,$A0,$C0,$F0,$EF,$FF
B1E5_9C09:
    .byte $00,$05
    .addr B1E5_9C0D             ; 9C0B
B1E5_9C0D:
    .byte $09,$4E,$6E,$9E,$CE,$EE,$EE,$DE,$CE,$BE,$AE,$9E,$8E,$7E,$7E,$6E
    .byte $5E,$4E,$3E,$2E,$2E,$2E,$0E,$FF
B1E5_9C25:
; data region $3CBC25-$3CBC28 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $00,$05
    .addr B1E5_9C29             ; 9C27
B1E5_9C29:
    .byte $08,$43,$63,$93,$C3,$E3,$E3,$D3,$C3,$B3,$A3,$93,$83,$73,$73,$63
    .byte $53,$43,$33,$23,$23,$23,$03,$FF
B1E5_9C41:
; data region $3CBC41-$3CBC47 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $01,$04
    .addr B1E5_9C48             ; 9C43
    .byte $05
    .addr B1E5_9C59             ; 9C46
B1E5_9C48:
    .byte $01,$30,$88,$40,$F0,$00,$00,$00,$00,$01,$F0,$88,$20,$0A,$10,$0B
    .byte $FF
B1E5_9C59:
    .byte $01,$AC,$00,$03,$32,$FF
B1E5_9C5F:
; data region $3CBC5F-$3CBC65 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $01,$04
    .addr B1E5_9C66             ; 9C61
    .byte $05
    .addr B1E5_9C72             ; 9C64
B1E5_9C66:
    .byte $01,$70,$A2,$F3,$BA,$83,$97,$53,$37,$23,$17,$FF
B1E5_9C72:
    .byte $01,$AC,$00,$03,$32,$FF
B1E5_9C78:
; data region $3CBC78-$3CBC7B (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $00,$05
    .addr B1E5_9C7C             ; 9C7A
B1E5_9C7C:
    .byte $01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD,$BC,$EF,$EF,$EE
    .byte $EF,$FF
B1E5_9C8E:
; data region $3CBC8E-$3CBC91 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $00,$05
    .addr B1E5_9C92             ; 9C90
B1E5_9C92:
    .byte $02,$8E,$7E,$FF
B1E5_9C96:
; data region $3CBC96-$3CBC99 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $00,$04
    .addr B1E5_9C9A             ; 9C98
B1E5_9C9A:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B1E5_9CD7:
; data region $3CBCD7-$3CBCDA (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $00,$04
    .addr B1E5_9CDB             ; 9CD9
B1E5_9CDB:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B1E5_9CEF:
; data region $3CBCEF-$3CBCF5 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9A1E and read by StartSound $8997
    .byte $01,$04
    .addr B1E5_9CF6             ; 9CF1
    .byte $05
    .addr B1E5_9D07             ; 9CF4
B1E5_9CF6:
    .byte $01,$30,$88,$40,$F0,$00,$00,$00,$00,$01,$F0,$88,$20,$0A,$10,$0B
    .byte $FF
B1E5_9D07:
    .byte $01,$AC,$00,$03,$32,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00
