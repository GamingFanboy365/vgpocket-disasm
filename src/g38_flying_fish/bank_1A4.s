; Flying Fish -- bank $1A4, file $348000-$349FFF, CPU $8000-$9FFF
; code 3440 bytes, CPU data 2557, graphics 0, untouched 3636
.segment "BANK_1A4"

    .byte $08
B1A4_8001:
    .addr B1A4_806F             ; 8001
    .addr B1A4_80B3             ; 8003
    .addr B1A4_80EF             ; 8005
    .addr B1A4_8123             ; 8007
    .addr B1A4_8153             ; 8009
    .addr B1A4_818F             ; 800B
    .addr B1A4_81C3             ; 800D
    .addr B1A4_81F7             ; 800F
    .addr B1A4_828B             ; 8011
    .addr B1A4_82AF             ; 8013
    .addr B1A4_82D3             ; 8015
    .addr B1A4_82F7             ; 8017
    .addr B1A4_831B             ; 8019
    .addr B1A4_833F             ; 801B
    .addr B1A4_8363             ; 801D
    .addr B1A4_8387             ; 801F
    .addr B1A4_83EB             ; 8021
    .addr B1A4_840F             ; 8023
    .addr B1A4_8433             ; 8025
    .addr B1A4_846B             ; 8027
    .addr B1A4_84A3             ; 8029
    .addr B1A4_84DB             ; 802B
    .addr B1A4_8513             ; 802D
    .addr B1A4_8547             ; 802F
    .addr B1A4_85BB             ; 8031
    .addr B1A4_85EF             ; 8033
    .addr B1A4_8623             ; 8035
    .addr B1A4_8657             ; 8037
    .addr B1A4_867B             ; 8039
    .addr B1A4_8697             ; 803B
    .addr B1A4_86B3             ; 803D
    .addr B1A4_86CF             ; 803F
    .addr B1A4_86EB             ; 8041
    .addr B1A4_8707             ; 8043
    .addr B1A4_8723             ; 8045
    .addr B1A4_873F             ; 8047
    .addr B1A4_875B             ; 8049
; data region $34804B-$34806E (table): sprite frame pointer table at $8001 of this bank, 55 words up to the first frame record, read by DrawSpriteRecord $F5C3 callers with the frame number
    .addr B1A4_8777             ; 804B
    .addr B1A4_87D3             ; 804D
    .addr B1A4_8807             ; 804F
    .addr B1A4_883B             ; 8051
    .addr B1A4_889F             ; 8053
    .addr B1A4_88D3             ; 8055
    .addr B1A4_8907             ; 8057
    .addr B1A4_893B             ; 8059
    .addr B1A4_895F             ; 805B
    .addr B1A4_897B             ; 805D
    .addr B1A4_8997             ; 805F
    .addr B1A4_89B3             ; 8061
    .addr B1A4_89CF             ; 8063
    .addr B1A4_89EB             ; 8065
    .addr B1A4_8A07             ; 8067
    .addr B1A4_8A23             ; 8069
    .addr B1A4_8A3F             ; 806B
    .addr B1A4_8A5B             ; 806D
B1A4_806F:
    .byte $00,$00
    .addr B1A4_824B             ; 8071
    .addr B1A4_825B             ; 8073
    .byte $00,$00,$00,$00,$02,$06,$1E,$12,$02,$06,$1E,$12,$40,$0C,$FE,$FA
    .byte $00,$01,$FE,$02,$01,$01,$FE,$0A,$02,$01,$06,$FA,$03,$01,$06,$02
    .byte $04,$01,$06,$0A,$05,$01,$0E,$FA,$06,$01,$0E,$02,$07,$01,$0E,$0A
    .byte $08,$01,$16,$FA,$09,$00,$16,$02,$0A,$01,$16,$0A,$09,$40
B1A4_80B3:
; data region $3480B3-$3480C4 (table): bank 1A4: sprite record at $80B3 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1A4_824B             ; 80B5
    .addr B1A4_825B             ; 80B7
    .byte $00,$00,$00,$00,$02,$06,$1E,$12,$02,$06,$1E,$12
; data region $3480C5-$3480C5 (unused): byte +$12 ($40) of the frame record at $80B3 (frame 1 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $40,$0A,$FE,$FA,$0B,$01,$FE,$02,$0C,$01,$FE,$0A,$0D,$01,$06,$FA
    .byte $0E,$01,$06,$02,$0F,$01,$06,$0A,$10,$01,$0E,$FA,$11,$01,$0E,$02
    .byte $12,$01,$0E,$0A,$13,$01,$16,$02,$14,$01
B1A4_80EF:
    .byte $00,$00
    .addr B1A4_824B             ; 80F1
    .addr B1A4_825B             ; 80F3
    .byte $00,$00,$00,$00,$02,$06,$3E,$0A,$02,$06,$3E,$0A
B1A4_8101:
    .byte $40
B1A4_8102:
    .byte $08,$FE,$02,$15,$01,$06,$02,$15,$81,$0E,$02,$15,$01,$16,$02,$15
    .byte $81,$1E,$02,$15,$01,$26,$02,$15,$81,$2E,$02,$15,$01,$36,$02,$15
    .byte $81
B1A4_8123:
    .byte $00,$00
    .addr B1A4_824B             ; 8125
    .addr B1A4_825B             ; 8127
    .byte $00,$00,$00,$00,$02,$06,$36,$0A,$02,$06,$36,$0A,$40,$07,$FE,$02
    .byte $15,$01,$06,$02,$15,$81,$0E,$02,$15,$01,$16,$02,$15,$81,$1E,$02
    .byte $15,$01,$26,$02,$15,$81,$2E,$02,$15,$01
B1A4_8153:
    .byte $00,$00
    .addr B1A4_824B             ; 8155
    .addr B1A4_825B             ; 8157
    .addr B1A4_826B             ; 8159
    .byte $00,$00,$04,$06,$0C,$22,$04,$06,$0C,$22,$40,$0A,$FC,$FA,$16,$01
    .byte $FC,$02,$17,$01,$FC,$0A,$18,$01,$FC,$12,$19,$01,$FC,$1A,$1A,$01
    .byte $04,$FA,$1B,$02,$04,$02,$1C,$02,$04,$0A,$1D,$02,$04,$12,$1E,$02
    .byte $04,$1A,$1F,$00
B1A4_818F:
    .byte $00,$00
    .addr B1A4_824B             ; 8191
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A,$40,$08
    .byte $FE,$FA,$20,$00,$FE,$02,$21,$00,$FE,$0A,$22,$00,$FE,$12,$23,$00
    .byte $06,$FA,$24,$00,$06,$02,$25,$00,$06,$0A,$26,$00,$06,$12,$27,$00
B1A4_81C3:
    .byte $00,$00
    .addr B1A4_824B             ; 81C5
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A,$40,$08
    .byte $FE,$FA,$28,$00,$FE,$02,$29,$00,$FE,$0A,$2A,$00,$FE,$12,$2B,$00
    .byte $06,$FA,$2C,$00,$06,$02,$2D,$00,$06,$0A,$2E,$00,$06,$12,$2F,$00
B1A4_81F7:
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B1A4_827B             ; 81FF
    .byte $02,$06,$0E,$3A,$02,$06,$0E,$3A,$40,$10,$FE,$FA,$30,$03,$FE,$02
    .byte $31,$03,$FE,$0A,$32,$03,$FE,$12,$33,$03,$FE,$1A,$34,$03,$FE,$22
    .byte $35,$03,$FE,$2A,$36,$03,$FE,$32,$37,$03,$06,$FA,$38,$03,$06,$02
    .byte $39,$03,$06,$0A,$3A,$03,$06,$12,$3B,$03,$06,$1A,$3C,$03,$06,$22
    .byte $3D,$03,$06,$2A,$3E,$03,$06,$32,$3F,$03
B1A4_824B:
; data region $34824B-$34824B (unused): byte 0 ($23) of the 16-byte sprite palette block at $824B (palette pointer of the frame records at $806F, $80B3, $80EF, $8123, $8153, $818F, $81C3): SetObjectPalettes ($F50B) starts its copy at byte 1 (LDY #$00 / INY before the first LDA ($00),Y at $F536), so byte 0 of a block is never read
    .byte $23,$07,$26,$36,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B1A4_825B:
; data region $34825B-$34825B (unused): byte 0 ($23) of the 16-byte sprite palette block at $825B (palette pointer of the frame records at $806F, $80B3, $80EF, $8123, $8153): SetObjectPalettes ($F50B) starts its copy at byte 1 (LDY #$00 / INY before the first LDA ($00),Y at $F536), so byte 0 of a block is never read
    .byte $23,$0E,$17,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B1A4_826B:
; data region $34826B-$34826B (unused): byte 0 ($23) of the 16-byte sprite palette block at $826B (palette pointer of the frame records at $8153): SetObjectPalettes ($F50B) starts its copy at byte 1 (LDY #$00 / INY before the first LDA ($00),Y at $F536), so byte 0 of a block is never read
    .byte $23,$0E,$26,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B1A4_827B:
; data region $34827B-$34827B (unused): byte 0 ($23) of the 16-byte sprite palette block at $827B (palette pointer of the frame records at $81F7): SetObjectPalettes ($F50B) starts its copy at byte 1 (LDY #$00 / INY before the first LDA ($00),Y at $F536), so byte 0 of a block is never read
    .byte $23,$16,$27,$38,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B1A4_828B:
    .byte $40,$00
    .addr B1A4_83AB             ; 828D
    .byte $00,$00,$00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09,$0F,$04
    .byte $F8,$F9,$00,$00,$F8,$01,$01,$00,$00,$F9,$02,$00,$00,$01,$03,$00
B1A4_82AF:
    .byte $40,$00
    .addr B1A4_83AB             ; 82B1
    .byte $00,$00,$00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09,$0F,$04
    .byte $F8,$F9,$04,$00,$F8,$01,$05,$00,$00,$F9,$06,$00,$00,$01,$07,$00
B1A4_82D3:
    .byte $40,$00
    .addr B1A4_83AB             ; 82D5
    .byte $00,$00,$00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09,$0F,$04
    .byte $F8,$F9,$01,$40,$F8,$01,$00,$40,$00,$F9,$03,$40,$00,$01,$02,$40
B1A4_82F7:
; data region $3482F7-$3482FF (table): bank 1A4: sprite record at $82F7 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$00
    .addr B1A4_83AB             ; 82F9
    .byte $00,$00,$00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09,$0F,$04
    .byte $F8,$F9,$05,$40,$F8,$01,$04,$40,$00,$F9,$07,$40,$00,$01,$06,$40
B1A4_831B:
    .byte $40,$00
    .addr B1A4_83AB             ; 831D
    .byte $00,$00,$00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09,$0F,$04
    .byte $F8,$F9,$08,$00,$F8,$01,$09,$00,$00,$F9,$0A,$00,$00,$01,$0B,$00
B1A4_833F:
    .byte $40,$00
    .addr B1A4_83AB             ; 8341
    .byte $00,$00,$00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09,$0F,$04
    .byte $F8,$F9,$0A,$80,$F8,$01,$0C,$00,$00,$F9,$0D,$00,$00,$01,$0E,$00
B1A4_8363:
; data region $348363-$348374 (table): bank 1A4: sprite record at $8363 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$00
    .addr B1A4_83AB             ; 8365
    .byte $00,$00,$00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09
; data region $348375-$348375 (unused): byte +$12 ($0F) of the frame record at $8363 (frame 14 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $0F
; data region $348376-$348386 (sprite): frame 14 (pointer $8363): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $04,$F8,$F9,$09,$40,$F8,$01,$08,$40,$00,$F9,$0B,$40,$00,$01,$0A
    .byte $40
B1A4_8387:
; data region $348387-$348398 (table): bank 1A4: sprite record at $8387 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$00
    .addr B1A4_83AB             ; 8389
    .byte $00,$00,$00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09
; data region $348399-$348399 (unused): byte +$12 ($0F) of the frame record at $8387 (frame 15 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $0F
; data region $34839A-$3483AA (sprite): frame 15 (pointer $8387): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $04,$F8,$F9,$0C,$40,$F8,$01,$0A,$C0,$00,$F9,$0E,$40,$00,$01,$0D
    .byte $40
B1A4_83AB:
; data region $3483AB-$3483AB (unused): byte 0 ($23) of the 16-byte sprite palette block at $83AB (palette pointer of the frame records at $828B, $82AF, $82D3, $82F7, $831B, $833F, $8363, $8387): SetObjectPalettes ($F50B) starts its copy at byte 1 (LDY #$00 / INY before the first LDA ($00),Y at $F536), so byte 0 of a block is never read
    .byte $23,$0E,$20,$16,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $3483BB-$3483EA (unused): bank 1A4 $83BB-$83EA: 48 bytes of $0E (the black colour), three blank 16-byte palette blocks after the palette block at $83AB; no palette pointer of the 55 frame records at $8001 points into them (pointers checked for every record), and there is no word, immediate pair or operand for $83BB/$83CB/$83DB in the module's banks
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B1A4_83EB:
    .byte $80,$00,$00,$00,$00,$00,$00,$00
    .addr B1A4_85AB             ; 83F3
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$39,$04,$F8,$F8,$00,$03,$F8,$00
    .byte $01,$03,$00,$F8,$02,$03,$00,$00,$03,$03
B1A4_840F:
    .byte $80,$00,$00,$00
; data region $348413-$348420 (table): bank 1A4: sprite record at $840F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$00,$00
    .addr B1A4_85AB             ; 8417
    .byte $08,$08,$08,$08,$08,$08,$08,$08
; data region $348421-$348421 (unused): byte +$12 ($39) of the frame record at $840F (frame 17 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $39,$04,$F8,$F8,$04,$03,$F8,$00,$05,$03,$00,$F8,$06,$03,$00,$00
    .byte $07,$03
B1A4_8433:
; data region $348433-$348444 (table): bank 1A4: sprite record at $8433 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$00,$00,$00,$00,$00,$00
    .addr B1A4_85AB             ; 843B
    .byte $0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
; data region $348445-$348445 (unused): byte +$12 ($39) of the frame record at $8433 (frame 18 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $39,$09,$F4,$F4,$08,$03,$F4,$FC,$09,$03,$F4,$04,$0A,$03,$FC,$F4
    .byte $0B,$03,$FC,$FC,$0C,$03,$FC,$04,$0D,$03,$04,$F4,$0E,$03,$04,$FC
    .byte $0F,$03,$04,$04,$10,$03
B1A4_846B:
; data region $34846B-$34847C (table): bank 1A4: sprite record at $846B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$00,$00,$00,$00,$00,$00
    .addr B1A4_85AB             ; 8473
    .byte $0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
; data region $34847D-$34847D (unused): byte +$12 ($39) of the frame record at $846B (frame 19 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $39,$09,$F4,$F4,$11,$03,$F4,$FC,$12,$03,$F4,$04,$13,$03,$FC,$F4
    .byte $14,$03,$FC,$FC,$15,$03,$FC,$04,$16,$03,$04,$F4,$17,$03,$04,$FC
    .byte $18,$03,$04,$04,$19,$03
B1A4_84A3:
    .byte $80,$00,$00,$00,$00,$00,$00,$00
    .addr B1A4_85AB             ; 84AB
    .byte $0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$39,$09,$F4,$F4,$1A,$03,$F4,$FC
    .byte $1B,$03,$F4,$04,$1C,$03,$FC,$F4,$1D,$03,$FC,$FC,$1E,$03,$FC,$04
    .byte $1F,$03,$04,$F4,$20,$03,$04,$FC,$21,$03,$04,$04,$22,$03
B1A4_84DB:
; data region $3484DB-$3484EC (table): bank 1A4: sprite record at $84DB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$00,$00,$00,$00,$00,$00
    .addr B1A4_85AB             ; 84E3
    .byte $0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
; data region $3484ED-$3484ED (unused): byte +$12 ($39) of the frame record at $84DB (frame 21 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $39,$09,$F4,$F4,$23,$03,$F4,$FC,$24,$03,$F4,$04,$13,$03,$FC,$F4
    .byte $25,$03,$FC,$FC,$26,$03,$FC,$04,$16,$03,$04,$F4,$27,$03,$04,$FC
    .byte $28,$03,$04,$04,$19,$03
B1A4_8513:
    .byte $80,$00
    .addr B1A4_857B             ; 8515
    .byte $00,$00,$00,$00
    .addr B1A4_85AB             ; 851B
    .byte $0C,$0C,$0C,$0C,$0C,$0C
; data region $348523-$348524 (table): bank 1A4: sprite record at $8513 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $0C,$0C
; data region $348525-$348525 (unused): byte +$12 ($39) of the frame record at $8513 (frame 22 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $39,$08,$F4,$F4,$29,$03,$F4,$FC,$2A,$03,$F4,$04,$2B,$03,$FC,$F4
    .byte $2C,$03,$FC,$04,$2D,$03,$04,$F4,$2E,$03,$04,$FC,$2F,$03,$04,$04
    .byte $30,$03
B1A4_8547:
; data region $348547-$348558 (table): bank 1A4: sprite record at $8547 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00
    .addr B1A4_857B             ; 8549
    .byte $00,$00,$00,$00
    .addr B1A4_85AB             ; 854F
    .byte $0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
; data region $348559-$348559 (unused): byte +$12 ($39) of the frame record at $8547 (frame 23 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $39,$08,$F4,$F4,$31,$03,$F4,$FC,$32,$03,$F4,$04,$33,$03,$FC,$F4
    .byte $34,$03,$FC,$04,$35,$03,$04,$F4,$36,$03,$04,$FC,$37,$03,$04,$04
    .byte $38,$03
B1A4_857B:
; data region $34857B-$34857B (unused): byte 0 ($23) of the 16-byte sprite palette block at $857B (palette pointer of the frame records at $8513, $8547): SetObjectPalettes ($F50B) starts its copy at byte 1 (LDY #$00 / INY before the first LDA ($00),Y at $F536), so byte 0 of a block is never read
    .byte $23,$07,$26,$36,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $23,$0E,$17,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $23,$0E,$26,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B1A4_85AB:
    .byte $23,$16,$27,$38,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B1A4_85BB:
    .byte $C0,$00
    .addr B1A4_8793             ; 85BD
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A,$1E,$08
    .byte $FE,$FA,$00,$00,$FE,$02,$01,$00,$FE,$0A,$02,$00,$FE,$12,$02,$40
    .byte $06,$FA,$03,$00,$06,$02,$04,$00,$06,$0A,$05,$00,$06,$12,$06,$00
B1A4_85EF:
    .byte $C0,$00
    .addr B1A4_8793             ; 85F1
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A,$1E,$08
    .byte $FE,$FA,$00,$00,$FE,$02,$07,$00,$FE,$0A,$02,$00,$FE,$12,$02,$40
    .byte $06,$FA,$08,$00,$06,$02,$09,$00,$06,$0A,$05,$00,$06,$12,$06,$00
B1A4_8623:
    .byte $C0,$00
    .addr B1A4_8793             ; 8625
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A,$1E,$08
    .byte $FE,$FA,$0A,$00,$FE,$02,$0A,$00,$FE,$0A,$0A,$00,$FE,$12,$0A,$00
    .byte $06,$FA,$0B,$00,$06,$02,$0B,$00,$06,$0A,$0B,$00,$06,$12,$0B,$00
B1A4_8657:
    .byte $C0,$00
    .addr B1A4_8793             ; 8659
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A,$1E,$04
    .byte $FE,$FA,$0A,$00,$FE,$12,$0A,$00,$06,$FA,$0B,$00,$06,$12,$0B,$00
B1A4_867B:
    .byte $C0,$00
    .addr B1A4_8793             ; 867D
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$1E,$02
    .byte $FE,$FA,$0A,$00,$06,$FA,$0B,$00
B1A4_8697:
    .byte $C0,$00
    .addr B1A4_8793             ; 8699
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$1E,$02
    .byte $FE,$FA,$0C,$00,$06,$FA,$0D,$00
B1A4_86B3:
    .byte $C0,$00
    .addr B1A4_8793             ; 86B5
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$1E,$02
    .byte $FE,$FA,$0E,$00,$06,$FA,$0F,$00
B1A4_86CF:
    .byte $C0,$00
    .addr B1A4_8793             ; 86D1
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$1E,$02
    .byte $FE,$FA,$10,$00,$06,$FA,$11,$00
B1A4_86EB:
    .byte $C0,$00
    .addr B1A4_8793             ; 86ED
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$1E,$02
    .byte $FE,$FA,$12,$00,$06,$FA,$13,$00
B1A4_8707:
    .byte $C0,$00
    .addr B1A4_8793             ; 8709
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$1E,$02
    .byte $FE,$FA,$14,$00,$06,$FA,$15,$00
B1A4_8723:
    .byte $C0,$00
    .addr B1A4_8793             ; 8725
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$1E,$02
    .byte $FE,$FA,$16,$00,$06,$FA,$17,$00
B1A4_873F:
    .byte $C0,$00
    .addr B1A4_8793             ; 8741
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$1E,$02
    .byte $FE,$FA,$18,$00,$06,$FA,$19,$00
B1A4_875B:
    .byte $C0,$00
    .addr B1A4_8793             ; 875D
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$1E,$02
    .byte $FE,$FA,$1A,$00,$06,$FA,$1B,$00
B1A4_8777:
; data region $348777-$348788 (table): bank 1A4: sprite record at $8777 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $C0,$00
    .addr B1A4_8793             ; 8779
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $348789-$348789 (unused): byte +$12 ($1E) of the frame record at $8777 (frame 37 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $34878A-$348792 (sprite): frame 37 (pointer $8777): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $02,$FE,$FA,$1C,$00,$06,$FA,$1D,$00
B1A4_8793:
; data region $348793-$348793 (unused): byte 0 ($23) of the 16-byte sprite palette block at $8793 (palette pointer of the frame records at $85BB, $85EF, $8623, $8657, $867B, $8697, $86B3, $86CF, $86EB, $8707, $8723, $873F, $875B, $8777): SetObjectPalettes ($F50B) starts its copy at byte 1 (LDY #$00 / INY before the first LDA ($00),Y at $F536), so byte 0 of a block is never read
    .byte $23,$0E,$20,$16,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $3487A3-$3487D2 (unused): bank 1A4 $87A3-$87D2: 48 bytes of $0E (the black colour), three blank 16-byte palette blocks after the palette block at $8793; no palette pointer of the 55 frame records at $8001 points into them, and there is no word, immediate pair or operand for $87A3/$87B3/$87C3 in the module's banks
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B1A4_87D3:
; data region $3487D3-$3487E4 (table): bank 1A4: sprite record at $87D3 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$01
    .addr B1A4_888F             ; 87D5
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A
; data region $3487E5-$3487E5 (unused): byte +$12 ($20) of the frame record at $87D3 (frame 38 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $20
; data region $3487E6-$348806 (sprite): frame 38 (pointer $87D3): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $08,$FE,$FA,$00,$00,$FE,$02,$01,$00,$FE,$0A,$02,$00,$FE,$12,$03
    .byte $00,$06,$FA,$04,$00,$06,$02,$05,$00,$06,$0A,$06,$00,$06,$12,$07
    .byte $00
B1A4_8807:
; data region $348807-$348818 (table): bank 1A4: sprite record at $8807 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$01
    .addr B1A4_888F             ; 8809
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A
; data region $348819-$348819 (unused): byte +$12 ($20) of the frame record at $8807 (frame 39 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $20
; data region $34881A-$34883A (sprite): frame 39 (pointer $8807): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $08,$FE,$FA,$08,$00,$FE,$02,$09,$00,$FE,$0A,$0A,$00,$FE,$12,$0B
    .byte $00,$06,$FA,$0C,$00,$06,$02,$0D,$00,$06,$0A,$0E,$00,$06,$12,$0F
    .byte $00
B1A4_883B:
; data region $34883B-$34884C (table): bank 1A4: sprite record at $883B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$01,$00,$00,$00,$00,$00,$00
    .addr B1A4_889B             ; 8843
    .byte $02,$06,$0E,$3A,$02,$06,$0E,$3A
; data region $34884D-$34884D (unused): byte +$12 ($20) of the frame record at $883B (frame 40 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $20
; data region $34884E-$34888E (sprite): frame 40 (pointer $883B): sprite count at +$13 and 16 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $10,$FE,$FA,$10,$03,$FE,$02,$11,$03,$FE,$0A,$12,$03,$FE,$12,$13
    .byte $03,$FE,$1A,$14,$03,$FE,$22,$15,$03,$FE,$2A,$16,$03,$FE,$32,$17
    .byte $03,$06,$FA,$18,$03,$06,$02,$19,$03,$06,$0A,$1A,$03,$06,$12,$1B
    .byte $03,$06,$1A,$1C,$03,$06,$22,$1D,$03,$06,$2A,$1E,$03,$06,$32,$1F
    .byte $03
B1A4_888F:
; data region $34888F-$34888F (unused): byte 0 ($23) of the 16-byte sprite palette block at $888F (palette pointer of the frame records at $87D3, $8807): SetObjectPalettes ($F50B) starts its copy at byte 1 (LDY #$00 / INY before the first LDA ($00),Y at $F536), so byte 0 of a block is never read
    .byte $23
; data region $348890-$34889E (palette): bank 1A4: sprite palette block at $888F, bytes +1..+$0F copied to the palette buffer by SetObjectPalettes from a palette pointer of the sprite record header at $87D3 (read when drawn through DrawObject)
    .byte $07,$26,$36,$23,$0E,$0E,$20,$23,$0E,$26,$20
B1A4_889B:
    .byte $23,$0E,$27,$38
B1A4_889F:
; data region $34889F-$3488AA (palette): bank 1A4: sprite palette block at $889B, bytes +1..+$0F copied to the palette buffer by SetObjectPalettes from a palette pointer of the sprite record header at $883B (read when drawn through DrawObject)
    .byte $40,$01,$00,$00
    .addr B1A4_8A7B             ; 88A3
    .addr B1A4_8A7F             ; 88A5
    .byte $00,$00,$02,$06
; data region $3488AB-$3488B0 (table): bank 1A4: sprite record at $889F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $0E,$1A,$02,$06,$0E,$1A
; data region $3488B1-$3488B1 (unused): byte +$12 ($1E) of the frame record at $889F (frame 41 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $3488B2-$3488D2 (sprite): frame 41 (pointer $889F): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $08,$FE,$FA,$00,$02,$FE,$02,$01,$02,$FE,$0A,$02,$01,$FE,$12,$02
    .byte $41,$06,$FA,$03,$02,$06,$02,$04,$02,$06,$0A,$05,$01,$06,$12,$06
    .byte $01
B1A4_88D3:
; data region $3488D3-$3488E4 (table): bank 1A4: sprite record at $88D3 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$01,$00,$00
    .addr B1A4_8A7B             ; 88D7
    .addr B1A4_8A7F             ; 88D9
    .byte $00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A
; data region $3488E5-$3488E5 (unused): byte +$12 ($1E) of the frame record at $88D3 (frame 42 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $3488E6-$348906 (sprite): frame 42 (pointer $88D3): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $08,$FE,$FA,$00,$02,$FE,$02,$07,$02,$FE,$0A,$02,$01,$FE,$12,$02
    .byte $41,$06,$FA,$08,$02,$06,$02,$09,$02,$06,$0A,$05,$01,$06,$12,$06
    .byte $01
B1A4_8907:
; data region $348907-$348918 (table): bank 1A4: sprite record at $8907 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$01,$00,$00
    .addr B1A4_8A7B             ; 890B
    .byte $00,$00,$00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A
; data region $348919-$348919 (unused): byte +$12 ($1E) of the frame record at $8907 (frame 43 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $34891A-$34893A (sprite): frame 43 (pointer $8907): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $08,$FE,$FA,$0A,$01,$FE,$02,$0A,$01,$FE,$0A,$0A,$01,$FE,$12,$0A
    .byte $01,$06,$FA,$0B,$01,$06,$02,$0B,$01,$06,$0A,$0B,$01,$06,$12,$0B
    .byte $01
B1A4_893B:
; data region $34893B-$34894C (table): bank 1A4: sprite record at $893B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$01
    .addr B1A4_8A77             ; 893D
    .addr B1A4_8A7B             ; 893F
    .byte $00,$00,$00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A
; data region $34894D-$34894D (unused): byte +$12 ($1E) of the frame record at $893B (frame 44 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $34894E-$34895E (sprite): frame 44 (pointer $893B): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $04,$FE,$FA,$0A,$01,$FE,$12,$0A,$01,$06,$FA,$0B,$01,$06,$12,$0B
    .byte $01
B1A4_895F:
; data region $34895F-$348970 (table): bank 1A4: sprite record at $895F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$01,$00,$00
    .addr B1A4_8A7B             ; 8963
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $348971-$348971 (unused): byte +$12 ($1E) of the frame record at $895F (frame 45 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $348972-$34897A (sprite): frame 45 (pointer $895F): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $02,$FE,$FA,$0A,$01,$06,$FA,$0B,$01
B1A4_897B:
; data region $34897B-$34898C (table): bank 1A4: sprite record at $897B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$01,$00,$00
    .addr B1A4_8A7B             ; 897F
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $34898D-$34898D (unused): byte +$12 ($1E) of the frame record at $897B (frame 46 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $34898E-$348996 (sprite): frame 46 (pointer $897B): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $02,$FE,$FA,$0C,$01,$06,$FA,$0D,$01
B1A4_8997:
; data region $348997-$3489A8 (table): bank 1A4: sprite record at $8997 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$01,$00,$00
    .addr B1A4_8A7B             ; 899B
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $3489A9-$3489A9 (unused): byte +$12 ($1E) of the frame record at $8997 (frame 47 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $3489AA-$3489B2 (sprite): frame 47 (pointer $8997): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $02,$FE,$FA,$0E,$01,$06,$FA,$0F,$01
B1A4_89B3:
; data region $3489B3-$3489C4 (table): bank 1A4: sprite record at $89B3 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$01,$00,$00
    .addr B1A4_8A7B             ; 89B7
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $3489C5-$3489C5 (unused): byte +$12 ($1E) of the frame record at $89B3 (frame 48 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $3489C6-$3489CE (sprite): frame 48 (pointer $89B3): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $02,$FE,$FA,$10,$01,$06,$FA,$11,$01
B1A4_89CF:
; data region $3489CF-$3489E0 (table): bank 1A4: sprite record at $89CF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$01,$00,$00
    .addr B1A4_8A7B             ; 89D3
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $3489E1-$3489E1 (unused): byte +$12 ($1E) of the frame record at $89CF (frame 49 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $3489E2-$3489EA (sprite): frame 49 (pointer $89CF): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $02,$FE,$FA,$12,$01,$06,$FA,$13,$01
B1A4_89EB:
; data region $3489EB-$3489FC (table): bank 1A4: sprite record at $89EB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$01,$00,$00
    .addr B1A4_8A7B             ; 89EF
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $3489FD-$3489FD (unused): byte +$12 ($1E) of the frame record at $89EB (frame 50 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $3489FE-$348A06 (sprite): frame 50 (pointer $89EB): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $02,$FE,$FA,$14,$01,$06,$FA,$15,$01
B1A4_8A07:
; data region $348A07-$348A18 (table): bank 1A4: sprite record at $8A07 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$01,$00,$00
    .addr B1A4_8A7B             ; 8A0B
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $348A19-$348A19 (unused): byte +$12 ($1E) of the frame record at $8A07 (frame 51 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $348A1A-$348A22 (sprite): frame 51 (pointer $8A07): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $02,$FE,$FA,$16,$01,$06,$FA,$17,$01
B1A4_8A23:
; data region $348A23-$348A34 (table): bank 1A4: sprite record at $8A23 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$01,$00,$00
    .addr B1A4_8A7B             ; 8A27
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $348A35-$348A35 (unused): byte +$12 ($1E) of the frame record at $8A23 (frame 52 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $348A36-$348A3E (sprite): frame 52 (pointer $8A23): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $02,$FE,$FA,$18,$01,$06,$FA,$19,$01
B1A4_8A3F:
; data region $348A3F-$348A50 (table): bank 1A4: sprite record at $8A3F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$01,$00,$00
    .addr B1A4_8A7B             ; 8A43
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $348A51-$348A51 (unused): byte +$12 ($1E) of the frame record at $8A3F (frame 53 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $348A52-$348A5A (sprite): frame 53 (pointer $8A3F): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $02,$FE,$FA,$1A,$01,$06,$FA,$1B,$01
B1A4_8A5B:
; data region $348A5B-$348A6C (table): bank 1A4: sprite record at $8A5B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$01,$00,$00
    .addr B1A4_8A7B             ; 8A5F
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $348A6D-$348A6D (unused): byte +$12 ($1E) of the frame record at $8A5B (frame 54 of the table at $8001 in bank 1A4): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $F46D) and the sprite count +$13 (DrawObjectSprites $F5C3, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $1E
; data region $348A6E-$348A76 (sprite): frame 54 (pointer $8A5B): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F5C3 (LDY #$13)
    .byte $02,$FE,$FA,$1C,$01,$06,$FA,$1D,$01
B1A4_8A77:
; data region $348A77-$348A77 (unused): byte 0 ($23) of the 16-byte sprite palette block at $8A77 (palette pointer of the frame records at $893B): SetObjectPalettes ($F50B) starts its copy at byte 1 (LDY #$00 / INY before the first LDA ($00),Y at $F536), so byte 0 of a block is never read
    .byte $23
; data region $348A78-$348A7B (palette): bank 1A4: sprite palette block at $8A77, bytes +1..+$0F copied to the palette buffer by SetObjectPalettes from a palette pointer of the sprite record header at $893B (read when drawn through DrawObject)
    .byte $07,$26,$36
B1A4_8A7B:
    .byte $23
; data region $348A7C-$348A8A (palette): bank 1A4: sprite palette block at $8A7B, bytes +1..+$0F copied to the palette buffer by SetObjectPalettes from a palette pointer of the sprite record header at $889F (read when drawn through DrawObject)
    .byte $0E,$17,$20
B1A4_8A7F:
    .byte $23,$0E,$26,$20,$23,$16,$27,$38,$00,$00,$00,$00
; data region $348A8B-$348A8E (palette): bank 1A4: sprite palette block at $8A7F, bytes +1..+$0F copied to the palette buffer by SetObjectPalettes from a palette pointer of the sprite record header at $889F (read when drawn through DrawObject)
    .byte $00,$00,$00,$00
; data region $348A8F-$348AFF (other): bank 1A4 $8A8F-$8AFF: $00 fill after the last sprite palette block ($8A83) up to the sound driver code that starts on the page boundary at $8B00; no recording or instruction reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00
StopAllSound:
; clears the six channel priorities $0D59-$0D5E and $0DBC, then SilenceApu
    LDA #$00                    ; 8B00
    STX SndPtr                  ; 8B02
    TAX                         ; 8B04
B1A4_8B05:
    STA SndChanSound,X          ; 8B05
    INX                         ; 8B08
    CPX #$06                    ; 8B09
    BCC B1A4_8B05               ; 8B0B
    STA SndFrameDivider         ; 8B0D
    LDX SndPtr                  ; 8B10
SilenceApu:
; triangle linear 0, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; 8B12
    STA SND_CHN                 ; 8B14
    LDA #$00                    ; 8B17
    STA TRI_LINEAR              ; 8B19
    LDA #$0F                    ; 8B1C
    STA SND_CHN                 ; 8B1E
    LDA #$30                    ; 8B21
    STA SQ1_VOL                 ; 8B23
    JSR ApuWriteDelay           ; 8B26
    STA SQ2_VOL                 ; 8B29
    JSR ApuWriteDelay           ; 8B2C
    STA NOISE_VOL               ; 8B2F
    JSR ApuWriteDelay           ; 8B32
    LDA #$7F                    ; 8B35
    JSR ApuWriteDelay           ; 8B37
    STA SQ1_SWEEP               ; 8B3A
    JSR ApuWriteDelay           ; 8B3D
    STA SQ2_SWEEP               ; 8B40
    RTS                         ; 8B43
StartSound:
; A = sound: for each channel in its header whose priority $0D59,X is not higher, sets the stream pointer $0D77/$0D7D and resets the channel
    STA SndCurSound             ; 8B44
    CMP #$37                    ; 8B47
    BCC B1A4_8B4E               ; 8B49
    JMP PlayDmcSample           ; 8B4B
B1A4_8B4E:
    CMP #$28                    ; 8B4E
    BCC B1A4_8B55               ; 8B50
    JSR StopAllSound            ; 8B52
B1A4_8B55:
    JMP StartSoundTracks        ; 8B55
StartSoundTracks:
; sound driver: the sound's track list from a pointer table; each track whose sound outranks the channel's current one gets the channel's data pointer and a reset state
    STX SndScratch              ; 8B58
    STY SndScratch+1            ; 8B5A
    LDA SndCurSound             ; 8B5C
    ASL A                       ; 8B5F
    TAY                         ; 8B60
    LDA B1A4_9BD2,Y             ; 8B61
    STA SndHeaderPtr            ; 8B64
    INY                         ; 8B66
    LDA B1A4_9BD2,Y             ; 8B67
    STA SndHeaderPtr+1          ; 8B6A
    LDY #$00                    ; 8B6C
    LDA (SndHeaderPtr),Y        ; 8B6E
    STA SndTrackCount           ; 8B70
B1A4_8B72:
    INY                         ; 8B72
    LDA (SndHeaderPtr),Y        ; 8B73
    TAX                         ; 8B75
    LDA SndCurSound             ; 8B76
    CMP SndChanSound,X          ; 8B79
    BCS B1A4_8B83               ; 8B7C
    INY                         ; 8B7E
    INY                         ; 8B7F
    JMP B1A4_8BE9               ; 8B80
B1A4_8B83:
    INY                         ; 8B83
    LDA (SndHeaderPtr),Y        ; 8B84
    STA SndStreamLo,X           ; 8B86
    STA SndTrackPtr             ; 8B89
    INY                         ; 8B8B
    LDA (SndHeaderPtr),Y        ; 8B8C
    STA SndStreamHi,X           ; 8B8E
    STA SndTrackPtr+1           ; 8B91
    LDA #$00                    ; 8B93
    STA SndLoopCount,X          ; 8B95
    LDA #$01                    ; 8B98
    STA SndNoteTimer,X          ; 8B9A
    CPX #$03                    ; 8B9D
    BEQ B1A4_8BCD               ; 8B9F
    LDA #$F8                    ; 8BA1
    STA SndPeriodHiLast,X       ; 8BA3
    CPX #$05                    ; 8BA6
    BEQ B1A4_8BCD               ; 8BA8
    LDA #$00                    ; 8BAA
    STA SndChanMode,X           ; 8BAC
    STA SndVolumeLimit,X        ; 8BAF
    STA SndPeriodOffset,X       ; 8BB2
    CPX #$04                    ; 8BB5
    BEQ B1A4_8BCD               ; 8BB7
    STA SndTranspose,X          ; 8BB9
    CPX #$02                    ; 8BBC
    BEQ B1A4_8BCD               ; 8BBE
    STA SndAltDuty,X            ; 8BC0
    LDA #$01                    ; 8BC3
    STA SndPitchEnvDelay,X      ; 8BC5
    LDA #$80                    ; 8BC8
    STA SndEchoMode,X           ; 8BCA
B1A4_8BCD:
    STY SndPtr                  ; 8BCD
    LDY #$00                    ; 8BCF
    LDA (SndTrackPtr),Y         ; 8BD1
    INY                         ; 8BD3
    CMP #$10                    ; 8BD4
    BCC B1A4_8BDD               ; 8BD6
    CPX #$04                    ; 8BD8
    BEQ B1A4_8BDD               ; 8BDA
    DEY                         ; 8BDC
B1A4_8BDD:
    TYA                         ; 8BDD
    STA SndChanFlags,X          ; 8BDE
    LDY SndPtr                  ; 8BE1
    LDA SndCurSound             ; 8BE3
    STA SndChanSound,X          ; 8BE6
B1A4_8BE9:
    DEC SndTrackCount           ; 8BE9
    BMI B1A4_8BF0               ; 8BEB
    JMP B1A4_8B72               ; 8BED
B1A4_8BF0:
    LDX SndScratch              ; 8BF0
    LDY SndScratch+1            ; 8BF2
    RTS                         ; 8BF4
; data region $348BF5-$348C0B (unused): bank 1A4 $8BF5-$8C0B: never-run sound driver routine $8BF5 (the mute/unmute step: STA $0DAF, CMP #$00, BEQ $8BFF, JMP $8B12, LDA $0D5D, BNE $8C10, LDA $0D59, BEQ $8C10, LDX #$00, LDY #$00 (opcode byte only)); its end, JSR $8C1B / RTS, is noted at $8C0C; its only caller is JSR $8BF5 at $8C5F, inside the uncalled frame-divider entry $8C41 (noted at $8C41, which nothing reaches): no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 1A0-1A7 gives $8BF5 anywhere else and no branch targets it (the pair at $8C60 is that JSR operand); the flags are discarded reads only: $8BF5 after the RTS at $8BF4, $8C0B of the page-crossing branch at $8CEF
    .byte $8D,$AF,$0D,$C9,$00,$F0,$03,$4C,$12,$8B,$AD,$5D,$0D,$D0,$0C,$AD
    .byte $59,$0D,$F0,$07,$A2,$00,$A0
; data region $348C0C-$348C10 (unused): code: the end of ApplySoundMute ($8BF5: STA $0DAF / CMP #0 / BEQ / JMP $8B12 / ... LDY #$00 / JSR $8C1B / RTS), the same code as ApplySoundMute in Fungi (file $0580F6); its only caller is the JSR $8BF5 at $8C5F in the uncalled entry at $8C41
    .byte $00,$20,$1B,$8C,$60
B1A4_8C11:
    LDA #$30                    ; 8C11
    STA SQ1_VOL,X               ; 8C13
    JSR ApuWriteDelay           ; 8C16
    BNE B1A4_8C2D               ; 8C19
RestoreMusicChannel:
; sound driver: volume $30 if the channel is muted, else RewriteChannelVolume; then the saved period low/high to the square's timer registers again
    LDA SndChanFlags,X          ; 8C1B
    AND #$41                    ; 8C1E
    ORA SndMuteFlag             ; 8C20
    BNE B1A4_8C11               ; 8C23
    LDA SndChanVolume,X         ; 8C25
    JSR RewriteChannelVolume    ; 8C28
    LDX #$00                    ; 8C2B
B1A4_8C2D:
    LDA SndPeriodLoLast,X       ; 8C2D
    STA SQ1_LO,Y                ; 8C30
    JSR ApuWriteDelay           ; 8C33
    LDA SndPeriodHiLast,X       ; 8C36
    ORA #$08                    ; 8C39
    STA SQ1_HI,Y                ; 8C3B
    JMP ApuWriteDelay           ; 8C3E
; data region $348C41-$348C61 (unused): code: the sound driver's frame-divider entry ($8C41: LDA $0DBC / BEQ / INC $0DC2 ... RTS, then the mute check with JSR $8BF5) that falls into the channel update at $8C62, the same code as the never-run entry at $8142 in Fungi; no JSR/JMP or pointer to $8C41 in the module's banks (the NMI calls UpdateSound)
    .byte $AD,$BC,$0D,$F0,$11,$EE,$C2,$0D,$AD,$C2,$0D,$CD,$BC,$0D,$D0,$06
    .byte $A9,$00,$8D,$C2,$0D,$60,$AD,$52,$0D,$CD,$BB,$0D,$F0,$03,$20,$F5
    .byte $8B
UpdateSoundChannels:
; for the 6 channels with a priority set, UpdateSoundChannel
    LDX #$00                    ; 8C62
    LDY #$00                    ; 8C64
B1A4_8C66:
    STX SndCurChannel           ; 8C66
    STY SndCurRegOffset         ; 8C69
    LDA SndChanSound,X          ; 8C6C
    BEQ B1A4_8C74               ; 8C6F
    JSR UpdateSoundChannel      ; 8C71
B1A4_8C74:
    INX                         ; 8C74
    CPX #$06                    ; 8C75
    BEQ B1A4_8C80               ; 8C77
    LDA B1A4_98CD,X             ; 8C79
    TAY                         ; 8C7C
    JMP B1A4_8C66               ; 8C7D
B1A4_8C80:
    RTS                         ; 8C80
UpdateSoundChannel:
; counts down note length $0D53,X; at 0 reads the channel stream ($0D77/$0D7D), else runs the envelope
    JSR SelectSoundStubY        ; 8C81
    LDA SndMuteFlag             ; 8C84
    BEQ B1A4_8C90               ; 8C87
    LDA SndChanSound,X          ; 8C89
    CMP #$27                    ; 8C8C
    BNE B1A4_8C80               ; 8C8E
B1A4_8C90:
    DEC SndNoteTimer,X          ; 8C90
    BNE B1A4_8CA7               ; 8C93
    LDY #$00                    ; 8C95
    LDA SndStreamLo,X           ; 8C97
    STA SndStreamPtr            ; 8C9A
    LDA SndStreamHi,X           ; 8C9C
    STA SndStreamPtr+1          ; 8C9F
    LDA SndChanFlags,X          ; 8CA1
    JMP RunSoundStream          ; 8CA4
B1A4_8CA7:
    CPX #$02                    ; 8CA7
    BEQ B1A4_8D1C               ; 8CA9
    BCS B1A4_8C80               ; 8CAB
    LDA SndChanFlags,X          ; 8CAD
    AND #$41                    ; 8CB0
    BNE B1A4_8C80               ; 8CB2
    LDA SndEchoMode,X           ; 8CB4
    BMI B1A4_8CDD               ; 8CB7
    LDA SndChanTempo,X          ; 8CB9
    STA SndPtr                  ; 8CBC
    LDA SndEchoMode,X           ; 8CBE
    AND #$10                    ; 8CC1
    BEQ B1A4_8CCA               ; 8CC3
    LDA SndPtr                  ; 8CC5
    ASL A                       ; 8CC7
    STA SndPtr                  ; 8CC8
B1A4_8CCA:
    LDA SndNoteTimer,X          ; 8CCA
B1A4_8CCD:
    SEC                         ; 8CCD
    SBC SndPtr                  ; 8CCE
    BEQ B1A4_8D0C               ; 8CD0
    BCS B1A4_8CCD               ; 8CD2
B1A4_8CD4:
    LDA SndChanFlags,X          ; 8CD4
    AND #$06                    ; 8CD7
    CMP #$06                    ; 8CD9
    BEQ B1A4_8CEC               ; 8CDB
B1A4_8CDD:
    LDA SndChanMode,X           ; 8CDD
    AND #$10                    ; 8CE0
    BEQ B1A4_8CEC               ; 8CE2
    DEC SndPitchEnvDelay,X      ; 8CE4
    BNE B1A4_8CEC               ; 8CE7
    INC SndPitchEnvDelay,X      ; 8CE9
B1A4_8CEC:
    DEC SndVolEnvDelay,X        ; 8CEC
    BNE B1A4_8D0B               ; 8CEF
    INC SndVolEnvDelay,X        ; 8CF1
    JSR CheckNoteRelease        ; 8CF4
    LDA SndChanFlags,X          ; 8CF7
    AND #$06                    ; 8CFA
    TAY                         ; 8CFC
    LDA B1A4_98D3,Y             ; 8CFD
    STA SndPtr                  ; 8D00
    INY                         ; 8D02
    LDA B1A4_98D3,Y             ; 8D03
    STA SndPtr+1                ; 8D06
    JMP (SndPtr)                ; 8D08
B1A4_8D0B:
    RTS                         ; 8D0B
B1A4_8D0C:
    LDA SndNotePeriodLo,X       ; 8D0C
    STA SndPeriod               ; 8D0F
    LDA SndNotePeriodHi,X       ; 8D11
    STA SndPeriod+1             ; 8D14
    JSR StorePeriodHistory      ; 8D16
    JMP B1A4_8CD4               ; 8D19
B1A4_8D1C:
    INC SndTriangleTick         ; 8D1C
    LDA SndTriangleTick         ; 8D1F
    AND #$40                    ; 8D22
    BNE B1A4_8D47               ; 8D24
    LDA SndTriangleTick         ; 8D26
    AND #$0F                    ; 8D29
    BNE B1A4_8D47               ; 8D2B
    LDA SndNoteLevel,X          ; 8D2D
    BEQ B1A4_8D47               ; 8D30
    CMP #$80                    ; 8D32
    BCS B1A4_8D47               ; 8D34
    LDA SndTriLinear            ; 8D36
    SEC                         ; 8D39
    SBC #$40                    ; 8D3A
    BCC B1A4_8D47               ; 8D3C
    STA SndTriLinear            ; 8D3E
; data region $348D41-$348D41 (code): code reachable from executed code but not decoded: BCC fall-through at $8D3C
    STA TRI_LINEAR              ; 8D41
    JSR ApuWriteDelay           ; 8D44
B1A4_8D47:
    RTS                         ; 8D47
StepVolumeEnvelope:
; sound driver: next entry of the channel's volume envelope (high nibble duration, low nibble level minus fade, $FB-$FF loop/end codes), falls into SetChannelVolume
    LDA SndVolEnvelope,X        ; 8D48
    ASL A                       ; 8D4B
    TAY                         ; 8D4C
    LDA B1A4_994B,Y             ; 8D4D
    STA SndPtr                  ; 8D50
    INY                         ; 8D52
    LDA B1A4_994B,Y             ; 8D53
    STA SndPtr+1                ; 8D56
B1A4_8D58:
    LDA SndVolEnvStep,X         ; 8D58
    TAY                         ; 8D5B
    LDA (SndPtr),Y              ; 8D5C
    CMP #$FB                    ; 8D5E
    BCS B1A4_8DBD               ; 8D60
    CMP #$10                    ; 8D62
    BCC B1A4_8D6D               ; 8D64
    LSR A                       ; 8D66
    LSR A                       ; 8D67
    LSR A                       ; 8D68
    LSR A                       ; 8D69
    STA SndVolEnvDelay,X        ; 8D6A
B1A4_8D6D:
    INC SndVolEnvStep,X         ; 8D6D
    LDA (SndPtr),Y              ; 8D70
    AND #$0F                    ; 8D72
    BEQ SetChannelVolume        ; 8D74
    SEC                         ; 8D76
    SBC SndVolumeDrop,X         ; 8D77
    BCC B1A4_8D80               ; 8D7A
    BEQ B1A4_8D80               ; 8D7C
    BNE SetChannelVolume        ; 8D7E
B1A4_8D80:
    LDA #$01                    ; 8D80
SetChannelVolume:
; sound driver: A -> the channel's volume byte, then RewriteChannelVolume
    STA SndChanVolume,X         ; 8D82
RewriteChannelVolume:
; sound driver: volume minus attenuation (at least 1), OR duty, to the channel's APU volume register (GetChannelRegOffset, ApuWriteDelay)
    ORA SndChanVolume,X         ; 8D85
    BEQ B1A4_8D92               ; 8D88
    SEC                         ; 8D8A
    SBC SndVolumeLimit,X        ; 8D8B
    BCC B1A4_8DAF               ; 8D8E
    BEQ B1A4_8DAF               ; 8D90
B1A4_8D92:
    STA SndPtr                  ; 8D92
    LDA SndChanMode,X           ; 8D94
    AND #$20                    ; 8D97
    BNE B1A4_8DB3               ; 8D99
    LDA SndPtr                  ; 8D9B
    ORA SndChanDuty,X           ; 8D9D
B1A4_8DA0:
    JSR GetChannelRegOffset     ; 8DA0
    BCS B1A4_8DAB               ; 8DA3
    STA SQ1_VOL,X               ; 8DA5
    JSR ApuWriteDelay           ; 8DA8
B1A4_8DAB:
    LDX SndCurChannel           ; 8DAB
    RTS                         ; 8DAE
B1A4_8DAF:
    LDA #$01                    ; 8DAF
    BNE B1A4_8D92               ; 8DB1
B1A4_8DB3:
    LDA SndAltDuty,X            ; 8DB3
    AND #$F0                    ; 8DB6
    ORA SndPtr                  ; 8DB8
    JMP B1A4_8DA0               ; 8DBA
B1A4_8DBD:
    CMP #$FE                    ; 8DBD
    BEQ B1A4_8DCF               ; 8DBF
    BCS B1A4_8E42               ; 8DC1
    INC SndVolEnvStep,X         ; 8DC3
    LDA SndVolEnvStep,X         ; 8DC6
    STA SndVolEnvLoopStep,X     ; 8DC9
    JMP B1A4_8D58               ; 8DCC
B1A4_8DCF:
    INY                         ; 8DCF
    INC SndVolEnvLoopCount,X    ; 8DD0
    LDA (SndPtr),Y              ; 8DD3
    CMP SndVolEnvLoopCount,X    ; 8DD5
    BNE B1A4_8DEB               ; 8DD8
    LDA #$00                    ; 8DDA
    STA SndVolEnvLoopCount,X    ; 8DDC
    STA SndVolEnvLoopStep,X     ; 8DDF
    INC SndVolEnvStep,X         ; 8DE2
    INC SndVolEnvStep,X         ; 8DE5
    JMP B1A4_8D58               ; 8DE8
B1A4_8DEB:
    LDA SndVolEnvLoopStep,X     ; 8DEB
    STA SndVolEnvStep,X         ; 8DEE
    JMP B1A4_8D58               ; 8DF1
B1A4_8DF4:
; data region $348DF4-$348E07 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $8CFA
    DEC SndVolEnvStep,X         ; 8DF4
    BMI B1A4_8E42               ; 8DF7
    DEC SndChanVolume,X         ; 8DF9
    BMI B1A4_8E04               ; 8DFC
    LDA SndChanVolume,X         ; 8DFE
    JMP SetChannelVolume        ; 8E01
B1A4_8E04:
    INC SndChanVolume,X         ; 8E04
    RTS                         ; 8E07
B1A4_8E08:
    LDA SndChanFlags,X          ; 8E08
    AND #$02                    ; 8E0B
    BNE B1A4_8E59               ; 8E0D
CheckNoteRelease:
; sound driver: once the note time left drops below the channel's release point, sets release bits 1-2 of the channel flags
    LDA SndChanFlags,X          ; 8E0F
    AND #$06                    ; 8E12
    CMP #$06                    ; 8E14
    BEQ B1A4_8E4C               ; 8E16
    LDA SndNoteTimer,X          ; 8E18
    CMP SndReleaseTime,X        ; 8E1B
    BCS B1A4_8E4C               ; 8E1E
    LDA SndChanFlags,X          ; 8E20
    ORA #$06                    ; 8E23
    STA SndChanFlags,X          ; 8E25
    LDA SndAltDuty,X            ; 8E28
    AND #$0C                    ; 8E2B
    BNE B1A4_8E4D               ; 8E2D
    JMP SetAltDutyFlagFromBit1  ; 8E2F
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel's mode byte when bit 1 of its release setting is set
    LDA SndAltDuty,X            ; 8E32
    AND #$02                    ; 8E35
    BEQ B1A4_8E41               ; 8E37
    LDA SndChanMode,X           ; 8E39
    ORA #$20                    ; 8E3C
    STA SndChanMode,X           ; 8E3E
B1A4_8E41:
    RTS                         ; 8E41
B1A4_8E42:
    LDA SndChanFlags,X          ; 8E42
    ORA #$04                    ; 8E45
    AND #$FD                    ; 8E47
    STA SndChanFlags,X          ; 8E49
B1A4_8E4C:
    RTS                         ; 8E4C
B1A4_8E4D:
    LSR A                       ; 8E4D
    LSR A                       ; 8E4E
    STA SndPtr                  ; 8E4F
    JSR SetAltDutyFlagFromBit1  ; 8E51
    LDA SndPtr                  ; 8E54
    JMP SetChannelVolume        ; 8E56
B1A4_8E59:
    LDA SndEchoMode,X           ; 8E59
    BMI B1A4_8E88               ; 8E5C
    STY SndPtr                  ; 8E5E
    LDA SndEchoMode,X           ; 8E60
    AND #$0F                    ; 8E63
    STA SndScratch              ; 8E65
    LDA SndPeriodHistIndex,X    ; 8E67
    SEC                         ; 8E6A
    SBC #$01                    ; 8E6B
    AND #$03                    ; 8E6D
    SEC                         ; 8E6F
    SBC SndScratch              ; 8E70
    AND #$03                    ; 8E72
    CPX #$01                    ; 8E74
    BNE B1A4_8E7A               ; 8E76
    ORA #$04                    ; 8E78
B1A4_8E7A:
    TAY                         ; 8E7A
    LDA SndPeriodHistLo,Y       ; 8E7B
    STA SndPeriod               ; 8E7E
    LDA SndPeriodHistHi,Y       ; 8E80
    STA SndPeriod+1             ; 8E83
    JSR ForceWriteChannelPeriod ; 8E85
B1A4_8E88:
    LDA SndAltDuty,X            ; 8E88
    AND #$0C                    ; 8E8B
    BNE B1A4_8E4C               ; 8E8D
    LDA SndVolEnvelope,X        ; 8E8F
    BMI B1A4_8EB9               ; 8E92
    LDA SndVolEnvStep,X         ; 8E94
    BMI B1A4_8EB9               ; 8E97
    DEC SndFadeTimer,X          ; 8E99
    BEQ B1A4_8EA1               ; 8E9C
    JMP StepVolumeEnvelope      ; 8E9E
B1A4_8EA1:
    INC SndVolumeDrop,X         ; 8EA1
    LDA SndVolumeDrop,X         ; 8EA4
    CMP #$10                    ; 8EA7
    BCC B1A4_8EB0               ; 8EA9
    LDA #$0F                    ; 8EAB
    STA SndVolumeDrop,X         ; 8EAD
B1A4_8EB0:
    LDA SndFadeRate,X           ; 8EB0
    STA SndFadeTimer,X          ; 8EB3
    JMP StepVolumeEnvelope      ; 8EB6
B1A4_8EB9:
    DEC SndFadeTimer,X          ; 8EB9
    BNE B1A4_8E4C               ; 8EBC
    LDA SndFadeRate,X           ; 8EBE
    STA SndFadeTimer,X          ; 8EC1
    DEC SndChanVolume,X         ; 8EC4
    BMI B1A4_8ED2               ; 8EC7
    LDA #$01                    ; 8EC9
    CMP SndChanVolume,X         ; 8ECB
    BEQ B1A4_8ED2               ; 8ECE
    BCS B1A4_8ED8               ; 8ED0
B1A4_8ED2:
    LDA SndChanVolume,X         ; 8ED2
    JMP RewriteChannelVolume    ; 8ED5
B1A4_8ED8:
    INC SndChanVolume,X         ; 8ED8
    RTS                         ; 8EDB
StepPitchEnvelope:
; sound driver: next entry of the channel's pitch envelope (same table and loop codes as the volume one); low nibble 0-7 adds, 8-15 subtracts a scaled step from the base period
    LDA SndPitchEnvelope,X      ; 8EDC
    ASL A                       ; 8EDF
    TAY                         ; 8EE0
    LDA B1A4_994B,Y             ; 8EE1
    STA SndPtr                  ; 8EE4
    INY                         ; 8EE6
    LDA B1A4_994B,Y             ; 8EE7
    STA SndPtr+1                ; 8EEA
    LDA SndPitchEnvStep,X       ; 8EEC
    TAY                         ; 8EEF
    LDA (SndPtr),Y              ; 8EF0
    CMP #$FB                    ; 8EF2
    BCS B1A4_8F68               ; 8EF4
    CMP #$10                    ; 8EF6
    BCC B1A4_8F01               ; 8EF8
    LSR A                       ; 8EFA
    LSR A                       ; 8EFB
    LSR A                       ; 8EFC
    LSR A                       ; 8EFD
    STA SndPitchEnvDelay,X      ; 8EFE
B1A4_8F01:
    INC SndPitchEnvStep,X       ; 8F01
    LDA (SndPtr),Y              ; 8F04
    AND #$0F                    ; 8F06
    STA SndPtr                  ; 8F08
    CMP #$08                    ; 8F0A
    BCS B1A4_8F15               ; 8F0C
    JSR ScalePitchStep          ; 8F0E
    JSR AddPitchStep            ; 8F11
    RTS                         ; 8F14
B1A4_8F15:
    LDA #$10                    ; 8F15
    SEC                         ; 8F17
    SBC SndPtr                  ; 8F18
    STA SndPtr                  ; 8F1A
    JSR ScalePitchStep          ; 8F1C
    JSR SubtractPitchStep       ; 8F1F
    RTS                         ; 8F22
ScalePitchStep:
; sound driver: the step in the temp byte times the channel's pitch multiplier (repeated addition)
    LDA SndPitchEnvScale,X      ; 8F23
    TAX                         ; 8F26
    LDA SndPtr                  ; 8F27
B1A4_8F29:
    DEX                         ; 8F29
    BEQ B1A4_8F32               ; 8F2A
    CLC                         ; 8F2C
    ADC SndPtr                  ; 8F2D
    JMP B1A4_8F29               ; 8F2F
B1A4_8F32:
    LDX SndCurChannel           ; 8F32
    STA SndPtr                  ; 8F35
    RTS                         ; 8F37
AddPitchStep:
; sound driver: period temp = channel base period + A (16-bit)
    CLC                         ; 8F38
    ADC SndNotePeriodLo,X       ; 8F39
    STA SndPeriod               ; 8F3C
    BCC B1A4_8F48               ; 8F3E
    LDA SndNotePeriodHi,X       ; 8F40
    STA SndPeriod+1             ; 8F43
    INC SndPeriod+1             ; 8F45
    RTS                         ; 8F47
B1A4_8F48:
    LDA SndNotePeriodHi,X       ; 8F48
    STA SndPeriod+1             ; 8F4B
    RTS                         ; 8F4D
SubtractPitchStep:
; sound driver: period temp = channel base period - step (16-bit)
    LDA SndNotePeriodLo,X       ; 8F4E
    SEC                         ; 8F51
    SBC SndPtr                  ; 8F52
    BCS B1A4_8F60               ; 8F54
    STA SndPeriod               ; 8F56
    LDA SndNotePeriodHi,X       ; 8F58
    STA SndPeriod+1             ; 8F5B
    DEC SndPeriod+1             ; 8F5D
    RTS                         ; 8F5F
B1A4_8F60:
    STA SndPeriod               ; 8F60
    LDA SndNotePeriodHi,X       ; 8F62
    STA SndPeriod+1             ; 8F65
    RTS                         ; 8F67
B1A4_8F68:
    CMP #$FE                    ; 8F68
    BEQ B1A4_8F7A               ; 8F6A
    BCS B1A4_8F9F               ; 8F6C
    INC SndPitchEnvStep,X       ; 8F6E
    LDA SndPitchEnvStep,X       ; 8F71
    STA SndPitchEnvLoopStep,X   ; 8F74
    JMP StepPitchEnvelope       ; 8F77
B1A4_8F7A:
    INY                         ; 8F7A
    INC SndPitchEnvLoopCount,X  ; 8F7B
    LDA (SndPtr),Y              ; 8F7E
    CMP SndPitchEnvLoopCount,X  ; 8F80
    BNE B1A4_8F96               ; 8F83
    LDA #$00                    ; 8F85
    STA SndPitchEnvLoopCount,X  ; 8F87
    STA SndPitchEnvLoopStep,X   ; 8F8A
    INC SndPitchEnvStep,X       ; 8F8D
    INC SndPitchEnvStep,X       ; 8F90
    JMP StepPitchEnvelope       ; 8F93
B1A4_8F96:
    LDA SndPitchEnvLoopStep,X   ; 8F96
    STA SndPitchEnvStep,X       ; 8F99
    JMP StepPitchEnvelope       ; 8F9C
B1A4_8F9F:
    LDA #$FF                    ; 8F9F
    STA SndPitchEnvDelay,X      ; 8FA1
    RTS                         ; 8FA4
RunSoundStream:
; sound driver: bit 0 of the channel flags (in A) picks ParseCommandsFormat1 or ParseCommandsFormat0
    LSR A                       ; 8FA5
    BCC ParseCommandsFormat0    ; 8FA6
    JMP ParseCommandsFormat1    ; 8FA8
ParseCommandsFormat0:
; sound driver: channel data with flag bit 0 clear: $C0-$FF commands through a jump table, other bytes are notes (StartNote); channel 3 has its own $Dx/$Ex/$Fx set
    LDA SndCurChannel           ; 8FAB
    CMP #$03                    ; 8FAE
    BEQ B1A4_8FD8               ; 8FB0
    LDA (SndStreamPtr),Y        ; 8FB2
    AND #$F0                    ; 8FB4
    CMP #$C0                    ; 8FB6
    BCS B1A4_8FBD               ; 8FB8
    JMP StartNote               ; 8FBA
B1A4_8FBD:
    AND #$30                    ; 8FBD
    LSR A                       ; 8FBF
    LSR A                       ; 8FC0
    LSR A                       ; 8FC1
    TAX                         ; 8FC2
    LDA B1A4_98E7,X             ; 8FC3
    STA SndPtr                  ; 8FC6
    INX                         ; 8FC8
    LDA B1A4_98E7,X             ; 8FC9
    STA SndPtr+1                ; 8FCC
    LDX SndCurChannel           ; 8FCE
    LDA (SndStreamPtr),Y        ; 8FD1
    AND #$0F                    ; 8FD3
    JMP (SndPtr)                ; 8FD5
B1A4_8FD8:
    LDA (SndStreamPtr),Y        ; 8FD8
    AND #$F0                    ; 8FDA
    CMP #$F0                    ; 8FDC
    BNE B1A4_8FEE               ; 8FDE
    LDA (SndStreamPtr),Y        ; 8FE0
    AND #$0F                    ; 8FE2
    CMP #$0B                    ; 8FE4
    BCS B1A4_8FEB               ; 8FE6
    JMP SetNoteLengthFromStream ; 8FE8
B1A4_8FEB:
    JMP RunStreamControl        ; 8FEB
B1A4_8FEE:
    CMP #$E0                    ; 8FEE
    BEQ B1A4_9034               ; 8FF0
    CMP #$D0                    ; 8FF2
    BEQ B1A4_8FF9               ; 8FF4
    JMP SetNoteLengthFromStream ; 8FF6
B1A4_8FF9:
    LDA (SndStreamPtr),Y        ; 8FF9
    AND #$0F                    ; 8FFB
    STA SndChanTempo,X          ; 8FFD
    LDA SndChanFlags,X          ; 9000
    AND #$7F                    ; 9003
    STA SndChanFlags,X          ; 9005
    INY                         ; 9008
    JMP B1A4_8FD8               ; 9009
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; 900C
    LSR A                       ; 900E
    LSR A                       ; 900F
    LSR A                       ; 9010
    LSR A                       ; 9011
    CMP #$0F                    ; 9012
    BNE B1A4_901C               ; 9014
    LDA #$0F                    ; 9016
    STA SND_CHN                 ; 9018
    RTS                         ; 901B
B1A4_901C:
    CMP #$0C                    ; 901C
    BNE B1A4_9021               ; 901E
    RTS                         ; 9020
B1A4_9021:
    TAX                         ; 9021
    LDA SndChanFlags+3          ; 9022
    BMI B1A4_905F               ; 9025
    LDA B1A4_98C1,X             ; 9027
    LDX SndCurChannel           ; 902A
; data region $34902D-$34902D (code): code reachable from executed code but not decoded: LDX fall-through at $902A, reached by BEQ at $93E3
    CMP #$37                    ; 902D
; data region $34902F-$349033 (code): code reachable from executed code but not decoded: CMP fall-through at $902D, reached by BEQ at $93E3
    BCS PlayDmcSample           ; 902F
    JMP PlayDrumSound           ; 9031
B1A4_9034:
    LDA SndChanFlags,X          ; 9034
    ORA #$80                    ; 9037
    STA SndChanFlags,X          ; 9039
    LDA (SndStreamPtr),Y        ; 903C
    AND #$0F                    ; 903E
    CMP #$04                    ; 9040
    BNE B1A4_904D               ; 9042
    LDA #$03                    ; 9044
    STA SndDrumKitOffset        ; 9046
B1A4_9049:
    INY                         ; 9049
    JMP B1A4_8FD8               ; 904A
B1A4_904D:
    CMP #$03                    ; 904D
    BNE B1A4_9056               ; 904F
    LDA #$0F                    ; 9051
    STA SndDrumKitOffset        ; 9053
B1A4_9056:
    BNE B1A4_9049               ; 9056
    LDA #$1B                    ; 9058
    STA SndDrumKitOffset        ; 905A
    BNE B1A4_9049               ; 905D
B1A4_905F:
    TXA                         ; 905F
    CLC                         ; 9060
    ADC SndDrumKitOffset        ; 9061
    BNE B1A4_906F               ; 9064
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 9066
    SBC #$35                    ; 9067
    STA SndCurSound             ; 9069
    LDA SndCurSound             ; 906C
B1A4_906F:
    ASL A                       ; 906F
    ASL A                       ; 9070
    TAX                         ; 9071
    LDA #$0F                    ; 9072
    STA SND_CHN                 ; 9074
    LDA B1A4_9B15,X             ; 9077
    STA DMC_FREQ                ; 907A
    LDA B1A4_9B16,X             ; 907D
    STA DMC_RAW                 ; 9080
    LDA B1A4_9B17,X             ; 9083
    STA DMC_START               ; 9086
    LDA B1A4_9B18,X             ; 9089
    STA DMC_LEN                 ; 908C
    LDA #$1F                    ; 908F
    STA SND_CHN                 ; 9091
    LDX #$03                    ; 9094
    RTS                         ; 9096
ParseCommandsFormat1:
; sound driver: channel data with flag bit 0 set: $F0-$FA note lengths, $FB-$FF RunStreamControl, high nibble 0 sets length/duty/sweep, other bytes notes
    LDA (SndStreamPtr),Y        ; 9097
    CMP #$E6                    ; 9099
    BCS B1A4_90A0               ; 909B
    JMP B1A4_90B5               ; 909D
B1A4_90A0:
    CMP #$F0                    ; 90A0
    BCC B1A4_90B1               ; 90A2
    AND #$0F                    ; 90A4
    CMP #$0B                    ; 90A6
    BCC B1A4_90AD               ; 90A8
    JMP RunStreamControl        ; 90AA
B1A4_90AD:
    LDA (SndStreamPtr),Y        ; 90AD
    BNE B1A4_90B5               ; 90AF
B1A4_90B1:
    CPX #$05                    ; 90B1
    BEQ B1A4_90B5               ; 90B3
B1A4_90B5:
    AND #$F0                    ; 90B5
    CMP #$00                    ; 90B7
    BNE B1A4_912E               ; 90B9
    LDA (SndStreamPtr),Y        ; 90BB
    AND #$0F                    ; 90BD
    BNE B1A4_90C4               ; 90BF
    JMP B1A4_912E               ; 90C1
B1A4_90C4:
    STA SndChanTempo,X          ; 90C4
    LDA SndChanFlags,X          ; 90C7
    AND #$F9                    ; 90CA
    STA SndChanFlags,X          ; 90CC
    INY                         ; 90CF
    LDA (SndStreamPtr),Y        ; 90D0
    CPX #$02                    ; 90D2
    BEQ B1A4_911C               ; 90D4
    CPX #$05                    ; 90D6
    BNE B1A4_90E2               ; 90D8
    LDA #$30                    ; 90DA
    STA SndChanDuty,X           ; 90DC
    JMP B1A4_9126               ; 90DF
B1A4_90E2:
    STA SndChanDuty,X           ; 90E2
    INY                         ; 90E5
    LDA (SndStreamPtr),Y        ; 90E6
    CMP #$88                    ; 90E8
    BEQ B1A4_910F               ; 90EA
    LDA SndChanFlags,X          ; 90EC
    ORA #$80                    ; 90EF
    STA SndChanFlags,X          ; 90F1
    LDA (SndStreamPtr),Y        ; 90F4
B1A4_90F6:
    CPX #$04                    ; 90F6
    BNE B1A4_90FD               ; 90F8
    STA SndSweepCh4             ; 90FA
B1A4_90FD:
    JSR GetChannelRegOffset     ; 90FD
    BCS B1A4_9108               ; 9100
    STA SQ1_SWEEP,X             ; 9102
    JSR ApuWriteDelay           ; 9105
B1A4_9108:
    LDX SndCurChannel           ; 9108
    INY                         ; 910B
B1A4_910C:
    JMP ParseCommandsFormat1    ; 910C
B1A4_910F:
    LDA SndChanFlags,X          ; 910F
    AND #$7F                    ; 9112
    STA SndChanFlags,X          ; 9114
    LDA #$7F                    ; 9117
    JMP B1A4_90F6               ; 9119
B1A4_911C:
    STA TRI_LINEAR              ; 911C
    JSR ApuWriteDelay           ; 911F
    INY                         ; 9122
    JMP ParseCommandsFormat1    ; 9123
B1A4_9126:
    CMP #$00                    ; 9126
    BNE B1A4_910C               ; 9128
    INY                         ; 912A
    JMP ParseCommandsFormat1    ; 912B
B1A4_912E:
    CPX #$05                    ; 912E
    BNE B1A4_9139               ; 9130
    LDA (SndStreamPtr),Y        ; 9132
    CMP #$10                    ; 9134
    BNE B1A4_9139               ; 9136
    INY                         ; 9138
B1A4_9139:
    LDA SndChanTempo,X          ; 9139
    STA SndNoteTimer,X          ; 913C
    LDA (SndStreamPtr),Y        ; 913F
    CPX #$02                    ; 9141
    BEQ B1A4_9168               ; 9143
    LSR A                       ; 9145
    LSR A                       ; 9146
    LSR A                       ; 9147
    LSR A                       ; 9148
    STA SndNoteLevel,X          ; 9149
    CPX #$05                    ; 914C
    BEQ B1A4_915A               ; 914E
    LDA SndChanDuty,X           ; 9150
    AND #$10                    ; 9153
    BEQ B1A4_9184               ; 9155
    LDA SndNoteLevel,X          ; 9157
B1A4_915A:
    ORA SndChanDuty,X           ; 915A
B1A4_915D:
    JSR GetChannelRegOffset     ; 915D
    BCS B1A4_9168               ; 9160
    STA SQ1_VOL,X               ; 9162
    JSR ApuWriteDelay           ; 9165
B1A4_9168:
    LDX SndCurChannel           ; 9168
    LDA (SndStreamPtr),Y        ; 916B
    AND #$0F                    ; 916D
    CPX #$05                    ; 916F
    BEQ B1A4_917C               ; 9171
    STA SndPeriod+1             ; 9173
    LDA (SndStreamPtr),Y        ; 9175
    BEQ B1A4_917C               ; 9177
    INY                         ; 9179
    LDA (SndStreamPtr),Y        ; 917A
B1A4_917C:
    STA SndPeriod               ; 917C
    JSR WriteChannelPeriod      ; 917E
    JMP SaveChannelStreamPos    ; 9181
B1A4_9184:
    LDA SndChanDuty,X           ; 9184
    JMP B1A4_915D               ; 9187
StartTriangleNote:
; sound driver: triangle linear counter from the command's low nibble times the channel setting (capped) to $4008, then SetNotePeriod
    LDA (SndStreamPtr),Y        ; 918A
    AND #$0F                    ; 918C
    TAX                         ; 918E
    INX                         ; 918F
    LDA #$00                    ; 9190
    STA SndTriangleTick         ; 9192
    LDA SndNoteLevel+2          ; 9195
    STA SndPtr                  ; 9198
    BEQ B1A4_91B3               ; 919A
    CMP #$80                    ; 919C
    BCS B1A4_91CA               ; 919E
    INC SndPtr                  ; 91A0
    LDA SndPtr                  ; 91A2
B1A4_91A4:
    DEX                         ; 91A4
    BEQ B1A4_91AF               ; 91A5
    CLC                         ; 91A7
    ADC SndPtr                  ; 91A8
    BCS B1A4_91B3               ; 91AA
    JMP B1A4_91A4               ; 91AC
B1A4_91AF:
    CMP #$80                    ; 91AF
    BCC B1A4_91B5               ; 91B1
B1A4_91B3:
    LDA #$90                    ; 91B3
B1A4_91B5:
    STA TRI_LINEAR              ; 91B5
    JSR ApuWriteDelay           ; 91B8
    STA SndTriLinear            ; 91BB
    LDX SndCurChannel           ; 91BE
    LDA SndChanMode,X           ; 91C1
    BPL B1A4_91C7               ; 91C4
    RTS                         ; 91C6
B1A4_91C7:
    JMP SetNotePeriod           ; 91C7
B1A4_91CA:
    SEC                         ; 91CA
    SBC #$80                    ; 91CB
    JMP B1A4_91B5               ; 91CD
B1A4_91D0:
    LDA #$01                    ; 91D0
    STA SndVolEnvDelay,X        ; 91D2
    LDA SndNoteLevel,X          ; 91D5
    JSR SetChannelVolume        ; 91D8
    LDA SndVolEnvelope,X        ; 91DB
    AND #$0F                    ; 91DE
    STA SndVolEnvStep,X         ; 91E0
    LDA SndChanFlags,X          ; 91E3
    AND #$BB                    ; 91E6
    ORA #$02                    ; 91E8
    STA SndChanFlags,X          ; 91EA
    LDA SndChanMode,X           ; 91ED
    AND #$DF                    ; 91F0
    STA SndChanMode,X           ; 91F2
    JMP SetNotePeriod           ; 91F5
SetAltDutyFlagFromBit0:
; sound driver: clears bit 5 of the channel's mode byte and sets it again when bit 0 of its release setting is set
    LDA SndChanMode,X           ; 91F8
    AND #$DF                    ; 91FB
    STA SndChanMode,X           ; 91FD
    LDA SndAltDuty,X            ; 9200
    LSR A                       ; 9203
    BCC B1A4_920E               ; 9204
    LDA SndChanMode,X           ; 9206
    ORA #$20                    ; 9209
    STA SndChanMode,X           ; 920B
B1A4_920E:
    RTS                         ; 920E
B1A4_920F:
    AND #$7F                    ; 920F
    STA SndScratch              ; 9211
    TXA                         ; 9213
    SEC                         ; 9214
    SBC SndScratch              ; 9215
    BCS B1A4_9281               ; 9217
    SEC                         ; 9219
    SBC #$E8                    ; 921A
    TAX                         ; 921C
    LDA B1A4_98EF,X             ; 921D
    STA SndPeriod               ; 9220
    INX                         ; 9222
    LDA B1A4_98EF,X             ; 9223
    STA SndPeriod+1             ; 9226
    JMP B1A4_928D               ; 9228
StartNote:
; sound driver: note byte: SetNoteLengthFromCommand; StartTriangleNote for channel 2, else restart the volume envelope; then SetNotePeriod
    JSR SetNoteLengthFromStream ; 922B
    CPX #$02                    ; 922E
    BNE B1A4_9235               ; 9230
    JMP StartTriangleNote       ; 9232
B1A4_9235:
    JSR SetAltDutyFlagFromBit0  ; 9235
    LDA SndVolEnvelope,X        ; 9238
    BMI B1A4_91D0               ; 923B
    LDA #$00                    ; 923D
    STA SndVolumeDrop,X         ; 923F
    STA SndVolEnvStep,X         ; 9242
    STA SndVolEnvLoopStep,X     ; 9245
    STA SndVolEnvLoopCount,X    ; 9248
    STA SndVolEnvDelay,X        ; 924B
    INC SndVolEnvDelay,X        ; 924E
    STY SndScratch              ; 9251
    JSR StepVolumeEnvelope      ; 9253
    LDY SndScratch              ; 9256
    LDA SndChanFlags,X          ; 9258
    AND #$B9                    ; 925B
    STA SndChanFlags,X          ; 925D
    LDA SndChanMode,X           ; 9260
    AND #$DF                    ; 9263
    STA SndChanMode,X           ; 9265
SetNotePeriod:
; sound driver: high nibble of the note byte (+ transpose) indexes the period table, shifted right for the octave; kept as base period, pitch envelope, WriteChannelPeriod, SetTrackPointerAfterY
    LDA (SndStreamPtr),Y        ; 9268
    AND #$F0                    ; 926A
    LSR A                       ; 926C
    LSR A                       ; 926D
    LSR A                       ; 926E
    TAX                         ; 926F
    TYA                         ; 9270
    PHA                         ; 9271
    LDY SndCurChannel           ; 9272
    LDA SndTranspose,Y          ; 9275
    BEQ B1A4_9282               ; 9278
    BMI B1A4_920F               ; 927A
    TXA                         ; 927C
    CLC                         ; 927D
    ADC SndTranspose,Y          ; 927E
B1A4_9281:
    TAX                         ; 9281
B1A4_9282:
    LDA B1A4_9907,X             ; 9282
    STA SndPeriod               ; 9285
    INX                         ; 9287
    LDA B1A4_9907,X             ; 9288
    STA SndPeriod+1             ; 928B
B1A4_928D:
    PLA                         ; 928D
    TAY                         ; 928E
    LDX SndCurChannel           ; 928F
    LDA SndOctave,X             ; 9292
    TAX                         ; 9295
B1A4_9296:
    CPX #$05                    ; 9296
    BEQ B1A4_92A1               ; 9298
    LSR SndPeriod+1             ; 929A
    ROR SndPeriod               ; 929C
    INX                         ; 929E
    BNE B1A4_9296               ; 929F
B1A4_92A1:
    LDX SndCurChannel           ; 92A1
    LDA SndPeriod               ; 92A4
    STA SndNotePeriodLo,X       ; 92A6
    LDA SndPeriod+1             ; 92A9
    STA SndNotePeriodHi,X       ; 92AB
    CPX #$02                    ; 92AE
    BEQ B1A4_92CD               ; 92B0
    LDA SndEchoMode,X           ; 92B2
    BMI B1A4_92BA               ; 92B5
    JSR StorePeriodHistory      ; 92B7
B1A4_92BA:
    LDA SndChanMode,X           ; 92BA
    AND #$10                    ; 92BD
    BEQ B1A4_92CD               ; 92BF
    LDA SndPitchEnvDelaySet,X   ; 92C1
    BNE B1A4_92CD               ; 92C4
    TYA                         ; 92C6
    PHA                         ; 92C7
    JSR StepPitchEnvelope       ; 92C8
    PLA                         ; 92CB
    TAY                         ; 92CC
B1A4_92CD:
    JSR WriteChannelPeriod      ; 92CD
    JMP SaveChannelStreamPos    ; 92D0
WriteChannelPeriod:
; sound driver: ApplyPeriodOffset, then the period to the channel's APU timer registers (the high byte only when it changed)
    CPX #$05                    ; 92D3
    BEQ ForceWriteChannelPeriod ; 92D5
    JSR ApplyPeriodOffset       ; 92D7
    CPX #$02                    ; 92DA
    BEQ ForceWriteChannelPeriod ; 92DC
    LDA SndChanMode,X           ; 92DE
    AND #$10                    ; 92E1
    BEQ B1A4_92ED               ; 92E3
    LDA SndPitchEnvDelay,X      ; 92E5
    CMP #$FF                    ; 92E8
    BNE B1A4_92ED               ; 92EA
    RTS                         ; 92EC
B1A4_92ED:
    LDA SndPeriod+1             ; 92ED
    CMP SndPeriodHiLast,X       ; 92EF
    BNE B1A4_9306               ; 92F2
    LDA SndChanFlags,X          ; 92F4
    AND #$81                    ; 92F7
    CMP #$81                    ; 92F9
    BEQ ForceWriteChannelPeriod ; 92FB
    LDA SndChanDuty,X           ; 92FD
    AND #$10                    ; 9300
    BNE B1A4_9316               ; 9302
ForceWriteChannelPeriod:
; sound driver: second half of WriteChannelPeriod without the unchanged-high-byte test; called with a period taken from the period history
    LDA SndPeriod+1             ; 9304
B1A4_9306:
    STA SndPeriodHiLast,X       ; 9306
    ORA #$08                    ; 9309
    JSR GetChannelRegOffset     ; 930B
    BCS B1A4_9316               ; 930E
    STA SQ1_HI,X                ; 9310
    JSR ApuWriteDelay           ; 9313
B1A4_9316:
    LDA SndPeriod               ; 9316
    LDX SndCurChannel           ; 9318
    CPX #$02                    ; 931B
    BCS B1A4_9322               ; 931D
    STA SndPeriodLoLast,X       ; 931F
B1A4_9322:
    JSR GetChannelRegOffset     ; 9322
    BCS B1A4_932D               ; 9325
    STA SQ1_LO,X                ; 9327
    JSR ApuWriteDelay           ; 932A
B1A4_932D:
    LDX SndCurChannel           ; 932D
    RTS                         ; 9330
StorePeriodHistory:
; sound driver: period into the channel's four-entry ring at the current index (all four when flagged), index + 1 mod 4
    STY SndPtr                  ; 9331
    LDA SndPeriodHistIndex,X    ; 9333
    CPX #$01                    ; 9336
    BNE B1A4_933C               ; 9338
    ORA #$04                    ; 933A
B1A4_933C:
    TAY                         ; 933C
    LDA SndPeriod+1             ; 933D
    STA SndPeriodHistHi,Y       ; 933F
    LDA SndPeriod               ; 9342
    STA SndPeriodHistLo,Y       ; 9344
    LDA SndEchoMode,X           ; 9347
    AND #$40                    ; 934A
    BEQ B1A4_9369               ; 934C
    LDA SndEchoMode,X           ; 934E
    AND #$BF                    ; 9351
    STA SndEchoMode,X           ; 9353
    LDA #$03                    ; 9356
    STA SndScratch              ; 9358
B1A4_935A:
    INY                         ; 935A
    LDA SndPeriod+1             ; 935B
    STA SndPeriodHistHi,Y       ; 935D
    LDA SndPeriod               ; 9360
    STA SndPeriodHistLo,Y       ; 9362
    DEC SndScratch              ; 9365
    BNE B1A4_935A               ; 9367
B1A4_9369:
    LDY SndPtr                  ; 9369
    INC SndPeriodHistIndex,X    ; 936B
    LDA SndPeriodHistIndex,X    ; 936E
    AND #$03                    ; 9371
    STA SndPeriodHistIndex,X    ; 9373
    RTS                         ; 9376
ApplyPeriodOffset:
; sound driver: adds (offset bit 7 set) or subtracts the channel's fine-tune offset to/from the period temp
    LDA SndPeriodOffset,X       ; 9377
    STA SndPtr                  ; 937A
    BEQ B1A4_938F               ; 937C
    BPL B1A4_9390               ; 937E
    AND #$7F                    ; 9380
    STA SndPtr                  ; 9382
    LDA SndPeriod               ; 9384
    CLC                         ; 9386
    ADC SndPtr                  ; 9387
    STA SndPeriod               ; 9389
    BCC B1A4_938F               ; 938B
    INC SndPeriod+1             ; 938D
B1A4_938F:
    RTS                         ; 938F
B1A4_9390:
    LDA SndPeriod               ; 9390
    SEC                         ; 9392
    SBC SndPtr                  ; 9393
    STA SndPeriod               ; 9395
    BCS B1A4_939B               ; 9397
    DEC SndPeriod+1             ; 9399
B1A4_939B:
    RTS                         ; 939B
B1A4_939C:
    JSR SaveChannelStreamPos    ; 939C
    DEY                         ; 939F
    JMP PlayDrumNote            ; 93A0
SetNoteLengthFromStream:
; low nibble of the stream byte times $0D5F,X -> note length $0D53,X
    LDA (SndStreamPtr),Y        ; 93A3
    AND #$0F                    ; 93A5
SetNoteLength:
; sound driver: note timer = base length times A (A = 0: once); resets the pitch envelope; squares also get the release point (ScaleNoteLength)
    STA SndPtr                  ; 93A7
    BEQ B1A4_93B8               ; 93A9
    LDA SndChanTempo,X          ; 93AB
B1A4_93AE:
    CLC                         ; 93AE
    ADC SndChanTempo,X          ; 93AF
    DEC SndPtr                  ; 93B2
    BNE B1A4_93AE               ; 93B4
    BEQ B1A4_93BB               ; 93B6
B1A4_93B8:
    LDA SndChanTempo,X          ; 93B8
B1A4_93BB:
    STA SndNoteTimer,X          ; 93BB
    CPX #$02                    ; 93BE
    BCS B1A4_93DD               ; 93C0
    LDA SndChanMode,X           ; 93C2
    AND #$10                    ; 93C5
    BEQ B1A4_93DD               ; 93C7
    LDA SndPitchEnvDelaySet,X   ; 93C9
    STA SndPitchEnvDelay,X      ; 93CC
    INC SndPitchEnvDelay,X      ; 93CF
    LDA #$00                    ; 93D2
    STA SndPitchEnvStep,X       ; 93D4
    STA SndPitchEnvLoopCount,X  ; 93D7
    STA SndPitchEnvLoopStep,X   ; 93DA
B1A4_93DD:
    CPX #$02                    ; 93DD
    BEQ B1A4_93F3               ; 93DF
    CPX #$03                    ; 93E1
    BEQ B1A4_939C               ; 93E3
    LDA SndReleaseFraction,X    ; 93E5
    JSR ScaleNoteLength         ; 93E8
    STA SndReleaseTime,X        ; 93EB
    LDA #$01                    ; 93EE
    STA SndFadeTimer,X          ; 93F0
B1A4_93F3:
    RTS                         ; 93F3
ScaleNoteLength:
; sound driver: (note timer * (A & $0F)) / 16 -> A
    AND #$0F                    ; 93F4
    STA SndPtr                  ; 93F6
    LDA #$00                    ; 93F8
    STA SndScratch              ; 93FA
    STA SndScratch+1            ; 93FC
B1A4_93FE:
    DEC SndPtr                  ; 93FE
    BMI B1A4_9410               ; 9400
    CLC                         ; 9402
    LDA SndNoteTimer,X          ; 9403
    ADC SndScratch              ; 9406
    STA SndScratch              ; 9408
    BCC B1A4_93FE               ; 940A
    INC SndScratch+1            ; 940C
    BNE B1A4_93FE               ; 940E
B1A4_9410:
    ASL A                       ; 9410
    ROL SndScratch+1            ; 9411
    ASL A                       ; 9413
    ROL SndScratch+1            ; 9414
    ASL A                       ; 9416
    ROL SndScratch+1            ; 9417
    ASL A                       ; 9419
    ROL SndScratch+1            ; 941A
    LDA SndScratch+1            ; 941C
    RTS                         ; 941E
GetChannelRegOffset:
; X = channel -> APU register offset from a table; carry set for channel 0 while $0D5D is busy
    PHA                         ; 941F
    CPX #$00                    ; 9420
    BEQ B1A4_942B               ; 9422
B1A4_9424:
    CLC                         ; 9424
B1A4_9425:
    LDA B1A4_98CD,X             ; 9425
    TAX                         ; 9428
    PLA                         ; 9429
    RTS                         ; 942A
B1A4_942B:
    LDA SndChanSound+4          ; 942B
    BEQ B1A4_9424               ; 942E
    SEC                         ; 9430
    BNE B1A4_9425               ; 9431
B1A4_9433:
    JSR SetNoteLength           ; 9433
    LDA #$00                    ; 9436
    CPX #$02                    ; 9438
    BNE B1A4_9442               ; 943A
    JSR SilenceTriangle         ; 943C
    JMP B1A4_944F               ; 943F
B1A4_9442:
    LDA #$30                    ; 9442
    JSR GetChannelRegOffset     ; 9444
    BCS B1A4_944F               ; 9447
    STA SQ1_VOL,X               ; 9449
    JSR ApuWriteDelay           ; 944C
B1A4_944F:
    LDX SndCurChannel           ; 944F
    LDA SndChanFlags,X          ; 9452
    ORA #$40                    ; 9455
    STA SndChanFlags,X          ; 9457
    JMP SaveChannelStreamPos    ; 945A
B1A4_945D:
    STA SndChanTempo,X          ; 945D
    INY                         ; 9460
    LDA (SndStreamPtr),Y        ; 9461
    CPX #$02                    ; 9463
    BEQ B1A4_94BC               ; 9465
    AND #$F0                    ; 9467
    STA SndChanDuty,X           ; 9469
    LDA (SndStreamPtr),Y        ; 946C
    AND #$0F                    ; 946E
    STA SndNoteLevel,X          ; 9470
    INY                         ; 9473
    LDA (SndStreamPtr),Y        ; 9474
    AND #$40                    ; 9476
    BNE B1A4_947F               ; 9478
    LDA (SndStreamPtr),Y        ; 947A
    JMP B1A4_948B               ; 947C
B1A4_947F:
    LDA SndChanMode,X           ; 947F
    ORA #$80                    ; 9482
    STA SndChanMode,X           ; 9484
    LDA (SndStreamPtr),Y        ; 9487
    AND #$BF                    ; 9489
B1A4_948B:
    STA SndVolEnvelope,X        ; 948B
    BPL B1A4_9494               ; 948E
    LDA #$00                    ; 9490
    BEQ B1A4_9497               ; 9492
B1A4_9494:
    LDA SndNoteLevel,X          ; 9494
B1A4_9497:
    STA SndVolumeLimit,X        ; 9497
    INY                         ; 949A
B1A4_949B:
    LDA (SndStreamPtr),Y        ; 949B
    AND #$0F                    ; 949D
    STA SndReleaseFraction,X    ; 949F
    LDA (SndStreamPtr),Y        ; 94A2
    LSR A                       ; 94A4
    LSR A                       ; 94A5
    LSR A                       ; 94A6
    LSR A                       ; 94A7
    STA SndFadeRate,X           ; 94A8
    LDA SndFadeRate,X           ; 94AB
    BNE B1A4_94B5               ; 94AE
    LDA #$01                    ; 94B0
    STA SndFadeRate,X           ; 94B2
B1A4_94B5:
    STA SndFadeTimer,X          ; 94B5
    INY                         ; 94B8
    JMP ParseCommandsFormat0    ; 94B9
B1A4_94BC:
    STA SndNoteLevel+2          ; 94BC
    INY                         ; 94BF
    JMP ParseCommandsFormat0    ; 94C0
B1A4_94C3:
    STA SndPtr                  ; 94C3
    LDA SndChanMode,X           ; 94C5
    AND #$7F                    ; 94C8
    STA SndChanMode,X           ; 94CA
    LDA SndPtr                  ; 94CD
    CMP #$06                    ; 94CF
    BCS B1A4_94DA               ; 94D1
    STA SndOctave,X             ; 94D3
    INY                         ; 94D6
    JMP ParseCommandsFormat0    ; 94D7
B1A4_94DA:
    AND #$0F                    ; 94DA
    SEC                         ; 94DC
    SBC #$06                    ; 94DD
    ASL A                       ; 94DF
    TAX                         ; 94E0
    LDA B1A4_94F2,X             ; 94E1
    STA SndPtr                  ; 94E4
    INX                         ; 94E6
    LDA B1A4_94F2,X             ; 94E7
    STA SndPtr+1                ; 94EA
    LDX SndCurChannel           ; 94EC
    JMP (SndPtr)                ; 94EF
B1A4_94F2:
; data region $3494F2-$349505 (table): sound command jump table: 10 words, index (command & $0F) - 6 for $E6-$EF (code at $94DA)
    .addr B1A4_9506             ; 94F2
    .addr B1A4_951D             ; 94F4
    .addr B1A4_952F             ; 94F6
    .addr B1A4_9533             ; 94F8
    .addr B1A4_9565             ; 94FA
    .addr B1A4_9578             ; 94FC
    .byte $C8,$95,$F8,$95,$05,$96,$F8,$95
B1A4_9506:
; data region $349506-$349532 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $94DA
    INY                         ; 9506
    LDA (SndStreamPtr),Y        ; 9507
    STA SndChanTempo,X          ; 9509
    LDA SndChanMode,X           ; 950C
    BPL B1A4_9519               ; 950F
    LDA SndChanTempo,X          ; 9511
    AND #$0F                    ; 9514
    STA SndChanTempo,X          ; 9516
B1A4_9519:
    INY                         ; 9519
    JMP ParseCommandsFormat0    ; 951A
B1A4_951D:
    INY                         ; 951D
    LDA (SndStreamPtr),Y        ; 951E
    STA SndVolEnvelope,X        ; 9520
    LDA SndChanMode,X           ; 9523
    AND #$7F                    ; 9526
    STA SndChanMode,X           ; 9528
    INY                         ; 952B
    JMP ParseCommandsFormat0    ; 952C
B1A4_952F:
    INY                         ; 952F
    JMP B1A4_949B               ; 9530
B1A4_9533:
    INY                         ; 9533
    LDA (SndStreamPtr),Y        ; 9534
    BEQ B1A4_954D               ; 9536
    AND #$0F                    ; 9538
    BEQ B1A4_955D               ; 953A
    LDA (SndStreamPtr),Y        ; 953C
    STA SndAltDuty,X            ; 953E
    LDA SndChanMode,X           ; 9541
    ORA #$20                    ; 9544
    STA SndChanMode,X           ; 9546
B1A4_9549:
    INY                         ; 9549
    JMP ParseCommandsFormat0    ; 954A
B1A4_954D:
    LDA SndChanMode,X           ; 954D
    AND #$DF                    ; 9550
    STA SndChanMode,X           ; 9552
    LDA #$00                    ; 9555
    STA SndAltDuty,X            ; 9557
    JMP B1A4_9549               ; 955A
B1A4_955D:
    LDA (SndStreamPtr),Y        ; 955D
    STA SndChanDuty,X           ; 955F
    JMP B1A4_9549               ; 9562
B1A4_9565:
    INY                         ; 9565
    LDA (SndStreamPtr),Y        ; 9566
    BMI B1A4_9572               ; 9568
    ASL A                       ; 956A
B1A4_956B:
    STA SndTranspose,X          ; 956B
    INY                         ; 956E
    JMP ParseCommandsFormat0    ; 956F
B1A4_9572:
    ASL A                       ; 9572
    ORA #$80                    ; 9573
    JMP B1A4_956B               ; 9575
B1A4_9578:
; data region $349578-$349613 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $94DA
    INY                         ; 9578
    LDA (SndStreamPtr),Y        ; 9579
    BEQ B1A4_95BC               ; 957B
    SEC                         ; 957D
    SBC #$50                    ; 957E
    STA SndPitchEnvelope,X      ; 9580
    LDA SndChanMode,X           ; 9583
    ORA #$10                    ; 9586
    STA SndChanMode,X           ; 9588
    INY                         ; 958B
    LDA (SndStreamPtr),Y        ; 958C
    AND #$F0                    ; 958E
    LSR A                       ; 9590
    LSR A                       ; 9591
    LSR A                       ; 9592
    LSR A                       ; 9593
    CMP #$00                    ; 9594
    BEQ B1A4_95AE               ; 9596
    STA SndPtr                  ; 9598
    DEC SndPtr                  ; 959A
    BEQ B1A4_95AB               ; 959C
    LDA SndChanTempo,X          ; 959E
    CLC                         ; 95A1
B1A4_95A2:
    ADC SndChanTempo,X          ; 95A2
    DEC SndPtr                  ; 95A5
    BNE B1A4_95A2               ; 95A7
    BEQ B1A4_95AE               ; 95A9
B1A4_95AB:
    LDA SndChanTempo,X          ; 95AB
B1A4_95AE:
    STA SndPitchEnvDelaySet,X   ; 95AE
    LDA (SndStreamPtr),Y        ; 95B1
    AND #$0F                    ; 95B3
    STA SndPitchEnvScale,X      ; 95B5
    INY                         ; 95B8
    JMP ParseCommandsFormat0    ; 95B9
B1A4_95BC:
    LDA SndChanMode,X           ; 95BC
    AND #$EF                    ; 95BF
    STA SndChanMode,X           ; 95C1
    INY                         ; 95C4
    JMP ParseCommandsFormat0    ; 95C5
    INY                         ; 95C8
    LDA SndChanMode,X           ; 95C9
    BPL B1A4_95D6               ; 95CC
    LDA (SndStreamPtr),Y        ; 95CE
    AND #$0F                    ; 95D0
    BEQ B1A4_95F1               ; 95D2
    BNE B1A4_95DA               ; 95D4
B1A4_95D6:
    LDA (SndStreamPtr),Y        ; 95D6
    BEQ B1A4_95F1               ; 95D8
B1A4_95DA:
    CMP #$04                    ; 95DA
    BCC B1A4_95E3               ; 95DC
    SEC                         ; 95DE
    SBC #$03                    ; 95DF
    ORA #$10                    ; 95E1
B1A4_95E3:
    ORA #$40                    ; 95E3
    STA SndEchoMode,X           ; 95E5
    LDA #$00                    ; 95E8
    STA SndPeriodHistIndex,X    ; 95EA
B1A4_95ED:
    INY                         ; 95ED
    JMP ParseCommandsFormat0    ; 95EE
B1A4_95F1:
    LDA #$80                    ; 95F1
    STA SndEchoMode,X           ; 95F3
    BNE B1A4_95ED               ; 95F6
    INY                         ; 95F8
    LDA (SndStreamPtr),Y        ; 95F9
    STA SndPeriodOffset,X       ; 95FB
    LDA SndChanFlags,X          ; 95FE
    INY                         ; 9601
    JMP ParseCommandsFormat0    ; 9602
    INY                         ; 9605
    LDA (SndStreamPtr),Y        ; 9606
    STA SndFrameDivider         ; 9608
    LDA #$00                    ; 960B
    STA SndFrameDivCount        ; 960D
    INY                         ; 9610
    JMP ParseCommandsFormat0    ; 9611
B1A4_9614:
    LDA SndLoopStartLo,X        ; 9614
    STA SndStreamLo,X           ; 9617
    LDA SndLoopStartHi,X        ; 961A
    STA SndStreamHi,X           ; 961D
    JMP B1A4_9656               ; 9620
B1A4_9623:
    INY                         ; 9623
    LDA (SndStreamPtr),Y        ; 9624
    CMP #$FF                    ; 9626
    BNE B1A4_964C               ; 9628
    INY                         ; 962A
    LDA (SndStreamPtr),Y        ; 962B
    STA SndStreamLo,X           ; 962D
    STA SndPtr                  ; 9630
    INY                         ; 9632
    LDA (SndStreamPtr),Y        ; 9633
    STA SndStreamHi,X           ; 9635
    STA SndStreamPtr+1          ; 9638
    LDA SndPtr                  ; 963A
    STA SndStreamPtr            ; 963C
    LDY #$00                    ; 963E
B1A4_9640:
    LDA SndChanFlags,X          ; 9640
    LSR A                       ; 9643
    BCS B1A4_9649               ; 9644
    JMP ParseCommandsFormat0    ; 9646
B1A4_9649:
    JMP ParseCommandsFormat1    ; 9649
B1A4_964C:
    INC SndLoopCount,X          ; 964C
    CMP SndLoopCount,X          ; 964F
    BEQ B1A4_9664               ; 9652
    BCS B1A4_9614               ; 9654
B1A4_9656:
    LDY #$00                    ; 9656
    LDA SndStreamLo,X           ; 9658
    STA SndStreamPtr            ; 965B
    LDA SndStreamHi,X           ; 965D
    STA SndStreamPtr+1          ; 9660
    BNE B1A4_9640               ; 9662
B1A4_9664:
    LDA #$00                    ; 9664
    STA SndLoopCount,X          ; 9666
    LDA SndChanFlags,X          ; 9669
    AND #$F7                    ; 966C
    STA SndChanFlags,X          ; 966E
    INY                         ; 9671
    TYA                         ; 9672
    CLC                         ; 9673
    ADC SndStreamPtr            ; 9674
    STA SndStreamPtr            ; 9676
    LDA #$00                    ; 9678
    TAY                         ; 967A
    ADC SndStreamPtr+1          ; 967B
    STA SndStreamPtr+1          ; 967D
    LDA SndChanFlags,X          ; 967F
    LSR A                       ; 9682
    BCS B1A4_9688               ; 9683
    JMP ParseCommandsFormat0    ; 9685
B1A4_9688:
    LDA SndChanFlags,X          ; 9688
    AND #$FB                    ; 968B
    STA SndChanFlags,X          ; 968D
    JMP ParseCommandsFormat1    ; 9690
RunStreamControl:
; sound driver: control commands $xB set loop point, $xC clear call flag, $xD call/return, $xE repeat or jump ($FF + address), $xF end (EndChannelTrack); lower ones set the attenuation
    CMP #$0E                    ; 9693
    BEQ B1A4_9623               ; 9695
    BCC B1A4_969C               ; 9697
    JMP EndChannelTrack         ; 9699
B1A4_969C:
    CMP #$0D                    ; 969C
    BEQ B1A4_96D9               ; 969E
    CMP #$0C                    ; 96A0
    BEQ B1A4_96CD               ; 96A2
    CMP #$0B                    ; 96A4
    BEQ B1A4_96B3               ; 96A6
    LDA (SndStreamPtr),Y        ; 96A8
    AND #$0F                    ; 96AA
    STA SndVolumeLimit,X        ; 96AC
    INY                         ; 96AF
    JMP ParseCommandsFormat0    ; 96B0
B1A4_96B3:
    INY                         ; 96B3
    TYA                         ; 96B4
    CLC                         ; 96B5
    ADC SndStreamPtr            ; 96B6
    STA SndLoopStartLo,X        ; 96B8
    LDA #$00                    ; 96BB
    ADC SndStreamPtr+1          ; 96BD
    STA SndLoopStartHi,X        ; 96BF
    LDA SndChanFlags,X          ; 96C2
    ORA #$08                    ; 96C5
    STA SndChanFlags,X          ; 96C7
    JMP RunSoundStream          ; 96CA
B1A4_96CD:
    INY                         ; 96CD
    LDA SndChanFlags,X          ; 96CE
    AND #$DF                    ; 96D1
    STA SndChanFlags,X          ; 96D3
    JMP RunSoundStream          ; 96D6
B1A4_96D9:
    LDA SndChanFlags,X          ; 96D9
    AND #$20                    ; 96DC
    BEQ B1A4_96E3               ; 96DE
    JMP B1A4_9701               ; 96E0
B1A4_96E3:
    JSR ReadChannelStreamPtr    ; 96E3
    INY                         ; 96E6
    TYA                         ; 96E7
    CLC                         ; 96E8
    ADC SndStreamPtr            ; 96E9
    STA SndReturnLo,X           ; 96EB
    LDA #$00                    ; 96EE
    TAY                         ; 96F0
    ADC SndStreamPtr+1          ; 96F1
    STA SndReturnHi,X           ; 96F3
    LDA SndChanFlags,X          ; 96F6
    ORA #$20                    ; 96F9
    STA SndChanFlags,X          ; 96FB
    JMP B1A4_9656               ; 96FE
B1A4_9701:
    LDA SndReturnLo,X           ; 9701
    STA SndStreamPtr            ; 9704
    LDA SndReturnHi,X           ; 9706
    STA SndStreamPtr+1          ; 9709
    LDA SndChanFlags,X          ; 970B
    AND #$DF                    ; 970E
    STA SndChanFlags,X          ; 9710
    LDY #$00                    ; 9713
    JMP RunSoundStream          ; 9715
EndChannelTrack:
; sound driver: clears the channel's sound number and jumps to its end routine from a per-channel table
    LDA SndChanSound,X          ; 9718
    STA SndScratch              ; 971B
    LDA #$00                    ; 971D
    STA SndChanSound,X          ; 971F
    TXA                         ; 9722
    ASL A                       ; 9723
    TAX                         ; 9724
    LDA B1A4_98DB,X             ; 9725
    STA SndPtr                  ; 9728
    INX                         ; 972A
    LDA B1A4_98DB,X             ; 972B
    STA SndPtr+1                ; 972E
    LDX SndCurChannel           ; 9730
    JMP (SndPtr)                ; 9733
B1A4_9736:
    LDA #$30                    ; 9736
    JSR GetChannelRegOffset     ; 9738
    BCS B1A4_9743               ; 973B
    STA SQ1_VOL,X               ; 973D
    JSR ApuWriteDelay           ; 9740
B1A4_9743:
    LDX SndCurChannel           ; 9743
    RTS                         ; 9746
SilenceTriangle:
; $4015 = $0B, triangle linear 0, $4015 = $0F
    LDA #$0B                    ; 9747
    STA SND_CHN                 ; 9749
    LDA #$00                    ; 974C
    STA TRI_LINEAR              ; 974E
    LDA #$0F                    ; 9751
    STA SND_CHN                 ; 9753
    RTS                         ; 9756
B1A4_9757:
    LDX SndCurRegOffset         ; 9757
    LDA #$30                    ; 975A
    STA SQ1_VOL,X               ; 975C
    JSR ApuWriteDelay           ; 975F
    LDA #$7F                    ; 9762
    STA SQ1_SWEEP,X             ; 9764
    JSR ApuWriteDelay           ; 9767
    LDA SndChanFlags+4          ; 976A
    AND #$F9                    ; 976D
    STA SndChanFlags+4          ; 976F
    STX SndStoppedReg           ; 9772
    LDA SndChanSound,X          ; 9775
    BEQ B1A4_9780               ; 9778
    LDY SndCurRegOffset         ; 977A
    JSR RestoreMusicChannel     ; 977D
B1A4_9780:
    LDX SndCurChannel           ; 9780
    RTS                         ; 9783
B1A4_9784:
; data region $349784-$349784 (code): bank 1A4 $9784: opcode byte of LDA #$30, the first instruction of the sound driver handler $9784 (LDA #$30, STA $400C, JSR $97AA, RTS: noise volume off; the rest is noted at $9785); the handler is entry 3 (word at $98E1) of the per-channel end-of-sound jump table $98DB, read by LDA $98DB,X at $9725/$972B with X = channel * 2 and entered by JMP ($0094) at $9733 when the sound on channel 3 (noise) ends; not reached in the recordings: its only flag in the recordings is the discarded read after the RTS at $9783
    LDA #$30                    ; 9784
    STA NOISE_VOL               ; 9786
    JSR ApuWriteDelay           ; 9789
    RTS                         ; 978C
SaveChannelStreamPos:
; ($92)+Y+1 -> stream pointer $0D77/$0D7D,X
    INY                         ; 978D
    TYA                         ; 978E
    CLC                         ; 978F
    ADC SndStreamPtr            ; 9790
    STA SndStreamLo,X           ; 9792
    LDA #$00                    ; 9795
    ADC SndStreamPtr+1          ; 9797
    STA SndStreamHi,X           ; 9799
    RTS                         ; 979C
ReadChannelStreamPtr:
; next two stream bytes -> stream pointer $0D77/$0D7D,X
    INY                         ; 979D
    LDA (SndStreamPtr),Y        ; 979E
    STA SndStreamLo,X           ; 97A0
    INY                         ; 97A3
    LDA (SndStreamPtr),Y        ; 97A4
    STA SndStreamHi,X           ; 97A6
    RTS                         ; 97A9
ApuWriteDelay:
; ten NOPs and RTS, called after every APU register write
    NOP                         ; 97AA
    NOP                         ; 97AB
    NOP                         ; 97AC
    NOP                         ; 97AD
    NOP                         ; 97AE
    NOP                         ; 97AF
    NOP                         ; 97B0
    NOP                         ; 97B1
    NOP                         ; 97B2
    NOP                         ; 97B3
    RTS                         ; 97B4
UpdateSound:
; sound request $0E1F: $FF none, $FE stop all channels, else StartRequestedSound; then UpdateSoundChannels
    JSR UpdatePowerControls     ; 97B5
    LDA SndRequest              ; 97B8
    CMP #$FF                    ; 97BB
    BEQ B1A4_97CB               ; 97BD
    CMP #$FE                    ; 97BF
    BEQ B1A4_97CF               ; 97C1
    JSR StartRequestedSound     ; 97C3
    LDA #$FF                    ; 97C6
    STA SndRequest              ; 97C8
B1A4_97CB:
    JSR UpdateSoundChannels     ; 97CB
    RTS                         ; 97CE
B1A4_97CF:
    LDA #$00                    ; 97CF
    STA SndChanSound            ; 97D1
    STA SndChanSound+1          ; 97D4
    STA SndChanSound+2          ; 97D7
    STA SndChanSound+3          ; 97DA
    STA SndChanSound+4          ; 97DD
    STA SndChanSound+5          ; 97E0
    JSR SilenceApu              ; 97E3
    JSR UpdateSoundChannels     ; 97E6
    LDA #$FF                    ; 97E9
    STA SndRequest              ; 97EB
    RTS                         ; 97EE
StartRequestedSound:
; StartSound with the table entry for request $0E1F
    LDY SndRequest              ; 97EF
    LDA B1A4_9BA2,Y             ; 97F2
    JSR StartSound              ; 97F5
    RTS                         ; 97F8
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; no song of this game has such a note
; data region $3497F9-$3497F9 (code): bank 1A4 $97F9: opcode byte of STA $0E1D, the first instruction of the sound driver routine $97F9-$980A (STA $0E1D, LDA #$3D, JSR $980B, LDA $0E1D, JSR $8B44, TAY, LDA #$07, RTS; the rest is noted at $97FA), reached by JMP $97F9 at $9031 in the drum-note code (drum sound number below $37); not reached in the recordings: its only flag in the recordings is the discarded read after the RTS at $97F8
    STA SndPeriodHistHi+2       ; 97F9
    LDA #$3D                    ; 97FC
    JSR SelectSoundStubY        ; 97FE
    LDA SndPeriodHistHi+2       ; 9801
    JSR StartSound              ; 9804
    TAY                         ; 9807
    LDA #$07                    ; 9808
    RTS                         ; 980A
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7; called first by UpdateSoundChannel
    LDY #$31                    ; 980B
    CMP #$32                    ; 980D
    BEQ B1A4_9817               ; 980F
    CMP #$36                    ; 9811
    BEQ B1A4_9817               ; 9813
    LDY #$3D                    ; 9815
B1A4_9817:
    LDA #$07                    ; 9817
    RTS                         ; 9819
UpdatePowerControls:
; sound driver: CheckPowerSwitch, then the idle power-off counter
    JSR CheckPowerSwitch        ; 981A
    JSR UpdateIdleTimer         ; 981D
    RTS                         ; 9820
CheckPowerSwitch:
; sound driver: on a change of $412C bit 7, a press held 8 to $0FF4-1 counts ($0FF1) jumps to ReturnToMenu, a longer one writes $04 to $411C and clears the warm-boot signature; shorter presses are ignored
    LDA PowerSwitchState        ; 9821
    EOR VT_412C                 ; 9824
    AND #$80                    ; 9827
    BEQ B1A4_9866               ; 9829
    LDA VT_412C                 ; 982B
    AND #$80                    ; 982E
    STA PowerSwitchState        ; 9830
    LDA PowerSwitchState        ; 9833
    AND #$80                    ; 9836
    BNE B1A4_9860               ; 9838
    LDA PowerPressTime          ; 983A
    CMP #$08                    ; 983D
    BCC B1A4_9860               ; 983F
    LDA PowerPressTime          ; 9841
    CMP PowerShortPress         ; 9844
    BCS B1A4_984C               ; 9847
    JMP ReturnToMenu            ; 9849
B1A4_984C:
    LDA #$04                    ; 984C
    STA VT_411C                 ; 984E
    LDA #$00                    ; 9851
    STA WarmBootSignature       ; 9853
    STA WarmBootSignature+1     ; 9856
    STA WarmBootSignature+2     ; 9859
    STA WarmBootSignature+3     ; 985C
    RTS                         ; 985F
B1A4_9860:
    LDA #$00                    ; 9860
    STA PowerPressTime          ; 9862
    RTS                         ; 9865
B1A4_9866:
    LDA PowerSwitchState        ; 9866
    BEQ B1A4_9875               ; 9869
    LDA PowerPressTime          ; 986B
    CMP #$FF                    ; 986E
    BEQ B1A4_9875               ; 9870
    INC PowerPressTime          ; 9872
B1A4_9875:
    RTS                         ; 9875
UpdateIdleTimer:
; unless $412C bit 7 is set, clears $0FF2/$0FF3 when a button is held, else counts it up and compares with $0FF7
    LDA VT_412C                 ; 9876
    AND #$80                    ; 9879
    BNE B1A4_98C0               ; 987B
    LDA PadHeld                 ; 987D
    BEQ B1A4_988A               ; 987F
    LDA #$00                    ; 9881
    STA IdleTimer               ; 9883
    STA IdleTimer+1             ; 9886
    RTS                         ; 9889
B1A4_988A:
    LDA IdleTimer               ; 988A
    CLC                         ; 988D
    ADC #$01                    ; 988E
    STA IdleTimer               ; 9890
    LDA IdleTimer+1             ; 9893
    ADC #$00                    ; 9896
    STA IdleTimer+1             ; 9898
    LDA IdleTimer+1             ; 989B
    CMP IdleLimit+1             ; 989E
    BCC B1A4_98C0               ; 98A1
    BNE B1A4_98AD               ; 98A3
    LDA IdleTimer               ; 98A5
    CMP IdleLimit               ; 98A8
    BCC B1A4_98C0               ; 98AB
B1A4_98AD:
    LDA #$04                    ; 98AD
    STA VT_411C                 ; 98AF
    LDA #$00                    ; 98B2
    STA WarmBootSignature       ; 98B4
    STA WarmBootSignature+1     ; 98B7
    STA WarmBootSignature+2     ; 98BA
    STA WarmBootSignature+3     ; 98BD
B1A4_98C0:
    RTS                         ; 98C0
B1A4_98C1:
; data region $3498C1-$3498C1 (table): bank 1A4 $98C1: entry 0 (sound $01, for noise-channel note 0) of the 12-byte drum sound table $98C1-$98CC, read by LDA $98C1,X at $9027 in the drum-note code with X = the high nibble of the note byte (four LSR before it; nibbles $0F and $0C return before the read); entries 1-$B are noted at $98C2; the drum-note code did not run in the recordings: its only flag in the recordings is the discarded read after the RTS at $98C0
    .byte $01
; data region $3498C2-$3498CC (table): noise-note to sound number table, 12 entries indexed by the note nibble (LDA $98C1,X at $9027)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1A4_98CD:
    .byte $00,$04,$08,$0C,$00,$0C
B1A4_98D3:
    .addr StepVolumeEnvelope    ; 98D3
; data region $3498D5-$3498D6 (table): sound jump table, 4 words indexed by channel flags & $06 (code at $8CFA)
    .addr B1A4_8DF4             ; 98D5
    .addr B1A4_8E08             ; 98D7
    .addr B1A4_8E59             ; 98D9
B1A4_98DB:
; data region $3498DB-$3498E2 (table): sound jump table, one word per channel 0-5 (code at $9722)
    .addr B1A4_9736             ; 98DB
    .addr B1A4_9736             ; 98DD
    .addr SilenceTriangle       ; 98DF
    .addr B1A4_9784             ; 98E1
    .addr B1A4_9757             ; 98E3
    .addr B1A4_9736             ; 98E5
B1A4_98E7:
    .addr B1A4_9433             ; 98E7
    .addr B1A4_945D             ; 98E9
    .addr B1A4_94C3             ; 98EB
    .addr RunStreamControl      ; 98ED
B1A4_98EF:
; data region $3498EF-$349936 (table): note period table, 36 words: read at $9282 (base $9907, note*2 + transpose) and at $921D (negative transpose, base $98EF)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1A4_9907:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B1A4_9937:
; data region $349937-$34993A (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9BD2 and read by StartSound $8B44
    .byte $00,$05
    .addr B1A4_9B85             ; 9939
B1A4_993B:
; data region $34993B-$34993E (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9BD2 and read by StartSound $8B44
    .byte $00,$05
    .addr B1A4_9B85             ; 993D
B1A4_993F:
; data region $34993F-$349942 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9BD2 and read by StartSound $8B44
    .byte $00,$05
    .addr B1A4_9B8B             ; 9941
B1A4_9943:
; data region $349943-$349946 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9BD2 and read by StartSound $8B44
    .byte $00,$05
    .addr B1A4_9B98             ; 9945
B1A4_9947:
; data region $349947-$34994A (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9BD2 and read by StartSound $8B44
    .byte $00,$05
    .addr B1A4_9B98             ; 9949
B1A4_994B:
; data region $34994B-$349B14 (table): envelope pointer table ($994B, 49 words, up to the first record) and the envelope records they point at, read through ($F2),Y by the volume envelope code at $8D48 and the pitch envelope code at $8EDC; each record ends with $FF or $FE count
    .addr B1A4_99AD             ; 994B
    .addr B1A4_99B3             ; 994D
    .addr B1A4_99B9             ; 994F
    .addr B1A4_99BF             ; 9951
    .addr B1A4_99C5             ; 9953
    .addr B1A4_99CC             ; 9955
    .addr B1A4_99D2             ; 9957
    .addr B1A4_99D8             ; 9959
    .addr B1A4_99DE             ; 995B
    .addr B1A4_99E5             ; 995D
    .addr B1A4_99E9             ; 995F
    .addr B1A4_99EF             ; 9961
    .addr B1A4_99F5             ; 9963
    .addr B1A4_99FF             ; 9965
    .addr B1A4_9A05             ; 9967
    .addr B1A4_9A0B             ; 9969
    .addr B1A4_9A10             ; 996B
    .addr B1A4_9A17             ; 996D
    .addr B1A4_9A1E             ; 996F
    .addr B1A4_9A24             ; 9971
    .addr B1A4_9A29             ; 9973
    .addr B1A4_9A2F             ; 9975
    .addr B1A4_9A36             ; 9977
    .addr B1A4_9A3C             ; 9979
    .addr B1A4_9A43             ; 997B
    .addr B1A4_9A49             ; 997D
    .addr B1A4_9A52             ; 997F
    .addr B1A4_9A57             ; 9981
    .addr B1A4_9A5E             ; 9983
    .addr B1A4_9A64             ; 9985
    .addr B1A4_9A6B             ; 9987
    .addr B1A4_9A71             ; 9989
    .addr B1A4_9A77             ; 998B
    .addr B1A4_9A80             ; 998D
    .addr B1A4_9A88             ; 998F
    .addr B1A4_9A8E             ; 9991
    .addr B1A4_9A93             ; 9993
    .addr B1A4_9A99             ; 9995
    .addr B1A4_9AA0             ; 9997
    .addr B1A4_9AA7             ; 9999
    .addr B1A4_9AAD             ; 999B
    .addr B1A4_9AB4             ; 999D
    .addr B1A4_9AC3             ; 999F
    .addr B1A4_9AD2             ; 99A1
    .addr B1A4_9AE1             ; 99A3
    .addr B1A4_9AF0             ; 99A5
    .addr B1A4_9AF5             ; 99A7
    .addr B1A4_9AF6             ; 99A9
    .addr B1A4_9B06             ; 99AB
B1A4_99AD:
    .byte $14,$25,$34,$30,$11,$FF
B1A4_99B3:
    .byte $16,$25,$34,$30,$11,$FF
B1A4_99B9:
    .byte $15,$16,$15,$14,$13,$FF
B1A4_99BF:
    .byte $14,$25,$34,$43,$52,$FF
B1A4_99C5:
    .byte $18,$17,$16,$15,$14,$13,$FF
B1A4_99CC:
    .byte $14,$25,$36,$35,$34,$FF
B1A4_99D2:
    .byte $17,$28,$37,$30,$12,$FF
B1A4_99D8:
    .byte $17,$16,$15,$14,$13,$FF
B1A4_99DE:
    .byte $14,$15,$16,$15,$14,$13,$FF
B1A4_99E5:
    .byte $16,$25,$34,$FF
B1A4_99E9:
    .byte $16,$15,$34,$43,$52,$FF
B1A4_99EF:
    .byte $14,$14,$34,$43,$52,$FF
B1A4_99F5:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B1A4_99FF:
    .byte $16,$15,$34,$43,$52,$FF
B1A4_9A05:
    .byte $1A,$24,$23,$12,$11,$FF
B1A4_9A0B:
    .byte $19,$25,$34,$43,$FF
B1A4_9A10:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B1A4_9A17:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B1A4_9A1E:
    .byte $16,$15,$24,$33,$43,$FF
B1A4_9A24:
    .byte $17,$15,$14,$43,$FF
B1A4_9A29:
    .byte $1B,$16,$25,$34,$43,$FF
B1A4_9A2F:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B1A4_9A36:
    .byte $19,$16,$25,$34,$43,$FF
B1A4_9A3C:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1A4_9A43:
    .byte $16,$16,$15,$14,$13,$FF
B1A4_9A49:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B1A4_9A52:
    .byte $18,$35,$24,$13,$FF
B1A4_9A57:
    .byte $17,$16,$35,$34,$33,$12,$FF
B1A4_9A5E:
    .byte $15,$16,$15,$14,$13,$FF
B1A4_9A64:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1A4_9A6B:
    .byte $1A,$18,$17,$16,$15,$FF
B1A4_9A71:
    .byte $18,$16,$25,$34,$43,$FF
B1A4_9A77:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B1A4_9A80:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B1A4_9A88:
    .byte $16,$15,$24,$33,$42,$FF
B1A4_9A8E:
    .byte $14,$25,$34,$43,$FF
B1A4_9A93:
    .byte $15,$27,$16,$15,$14,$FF
B1A4_9A99:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B1A4_9AA0:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B1A4_9AA7:
    .byte $14,$16,$15,$14,$13,$FF
B1A4_9AAD:
    .byte $14,$14,$35,$44,$53,$42,$FF
B1A4_9AB4:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1A4_9AC3:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1A4_9AD2:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1A4_9AE1:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B1A4_9AF0:
    .byte $FB,$10,$17,$FE,$FF
B1A4_9AF5:
    .byte $FF
B1A4_9AF6:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1A4_9B06:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1A4_9B15:
; data region $349B15-$349B84 (table): DMC sample table, 4 bytes ($4010-$4013) per entry, read at $9077 with index sound - $35 (sounds $37 and up) or note + $0584; 28 entries up to the stream data that follows
    .byte $0F
B1A4_9B16:
    .byte $00
B1A4_9B17:
    .byte $05
B1A4_9B18:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B1A4_9B85:
; data region $349B85-$349BA1 (sound): sound data of the drum sounds 1-5 (the driver's drum table maps noise-channel notes to them), read by the sound driver; found by running the driver's own code (StartSound, then UpdateSoundChannels once per frame) on each
    .byte $01,$45,$24,$21,$11,$FF
B1A4_9B8B:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B1A4_9B98:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1A4_9BA2:
    .byte $28
; data region $349BA3-$349BD1 (table): sound request table: request $05CD (or the game's own request byte) -> sound number, read by LDA $9BA2,Y at $97F2; 48 entries up to the sound pointer table
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06
    .byte $07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16
    .byte $17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1A4_9BD2:
; data region $349BD2-$349C2F (table): sound pointer table, 47 words up to the first sound header (StartSound takes sounds below $37; LDA $9BD2,Y at $8B61)
    .byte $00,$00
    .addr B1A4_9937             ; 9BD4
    .addr B1A4_993B             ; 9BD6
    .addr B1A4_993F             ; 9BD8
    .addr B1A4_9943             ; 9BDA
    .addr B1A4_9947             ; 9BDC
    .addr B1A4_9C30             ; 9BDE
    .addr B1A4_9C71             ; 9BE0
    .addr B1A4_9C89             ; 9BE2
    .addr B1A4_9C93             ; 9BE4
    .addr B1A4_9DF9             ; 9BE6
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr B1A4_9CB2             ; 9C22
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B1A4_9C30:
; data region $349C30-$349C33 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9BD2 and read by StartSound $8B44
    .byte $00,$04
    .addr B1A4_9C34             ; 9C32
B1A4_9C34:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B1A4_9C71:
; data region $349C71-$349C74 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9BD2 and read by StartSound $8B44
    .byte $00,$04
    .addr B1A4_9C75             ; 9C73
B1A4_9C75:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B1A4_9C89:
    .byte $00,$04
    .addr B1A4_9C8D             ; 9C8B
B1A4_9C8D:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B1A4_9C93:
; data region $349C93-$349C96 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9BD2 and read by StartSound $8B44
    .byte $00,$04
    .addr B1A4_9C97             ; 9C95
B1A4_9C97:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B1A4_9CB2:
    .byte $02,$00
    .addr B1A4_9CBC             ; 9CB4
    .byte $01
    .addr B1A4_9D43             ; 9CB7
    .byte $02
    .addr B1A4_9D9F             ; 9CBA
B1A4_9CBC:
    .byte $E9,$30,$EA,$05,$D7,$B1,$17,$72,$E3,$42,$40,$91,$41,$72,$50,$43
    .byte $22,$20,$91,$21,$52,$40,$23,$E4,$B1,$B1,$B1,$E3,$01,$E4,$B1,$91
    .byte $91,$71,$9F,$90,$E3,$00,$40,$90,$E4,$90,$E3,$00,$40,$90,$E4,$90
    .byte $E3,$00,$40,$90,$E4,$90,$E3,$00,$40,$90,$E4,$90,$E3,$20,$50,$90
    .byte $E4,$90,$E3,$20,$50,$90,$E4,$90,$E3,$20,$50,$90,$E4,$90,$E3,$20
    .byte $50,$90,$E4,$40,$70,$B0,$E3,$40,$E4,$40,$70,$B0,$E3,$40,$E4,$40
    .byte $70,$B0,$E3,$40,$E4,$40,$70,$B0,$E3,$40,$93,$43,$03,$E4,$93,$E3
    .byte $20,$40,$51,$00,$20,$41,$E4,$B0,$E3,$00,$41,$E4,$B0,$E3,$00,$41
    .byte $E4,$9F,$FE,$FF
    .addr B1A4_9CBC             ; 9D40
; data region $349D42-$349D42 (unused): a $FD byte after the closing $FE $FF jump (to $9CBC) of the sound stream before it: the jump is always taken, so the stream parser never reads it (the streams ending at $9D9D and $9DF7 end the same way)
    .byte $FD
B1A4_9D43:
    .byte $EA,$05,$D7,$B1,$17,$72,$E4,$41,$91,$41,$91,$41,$91,$41,$91,$21
    .byte $91,$21,$91,$21,$91,$21,$91,$41,$71,$41,$71,$71,$41,$41,$71,$01
    .byte $41,$91,$01,$41,$91,$01,$41,$01,$41,$91,$41,$01,$41,$91,$41,$21
    .byte $51,$91,$51,$21,$51,$91,$51,$41,$71,$B1,$71,$41,$71,$B1,$71,$91
    .byte $41,$01,$91,$41,$01,$91,$41,$21,$51,$41,$91,$41,$71,$41,$71,$91
    .byte $41,$01,$91,$91,$41,$01,$91,$FE,$FF
    .addr B1A4_9D43             ; 9D9C
; data region $349D9E-$349D9E (unused): a $FD byte after the closing $FE $FF jump (to $9D43) of the sound stream before it, never read because the jump is always taken
    .byte $FD
B1A4_9D9F:
    .byte $EA,$05,$D7,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$01,$C1,$01
    .byte $C1,$01,$C1,$01,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $C1,$21,$C1,$C1,$21,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$21,$C1,$C1,$21,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$FE,$FF
    .addr B1A4_9D9F             ; 9DF6
; data region $349DF8-$349DF8 (unused): a $FD byte after the closing $FE $FF jump (to $9D9F) of the sound stream before it, never read because the jump is always taken
    .byte $FD
B1A4_9DF9:
    .byte $00,$05
    .addr B1A4_9DFD             ; 9DFB
B1A4_9DFD:
    .byte $01,$FB,$EE,$EF,$FE,$02,$01,$EF,$F8,$EF,$EC,$EB,$00,$00,$EB,$EB
    .byte $EB,$02,$DB,$CD,$BC,$AB,$9B,$BB,$7B,$6B,$03,$5B,$4B,$3C,$2C,$1B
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
    .byte $00,$00,$00
