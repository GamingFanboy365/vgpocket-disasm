; Go Bang -- bank $175, file $2EA000-$2EBFFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 931, graphics 0, untouched 6183
.segment "BANK_175"

; data region $2EA000-$2EA000 (unused): bank 175 $8000: bank ID byte, the bank's number in the game's numbering ($05; the code maps this bank with LDA #$05 / STA Addr8000Bank, e.g. at $C15F and $FC10); nothing reads it
    .byte $05
B175_8001:
; data region $2EA001-$2EA042 (table): sprite frame pointer table at $8001 of this bank, 33 words up to the first frame record, read by DrawSpriteRecord $F96E callers with the frame number
    .addr B175_8043             ; 8001
    .addr B175_8067             ; 8003
    .addr B175_808B             ; 8005
    .addr B175_80BF             ; 8007
    .addr B175_80F3             ; 8009
    .addr B175_8113             ; 800B
    .addr B175_8137             ; 800D
    .addr B175_814F             ; 800F
    .addr B175_8167             ; 8011
    .addr B175_817F             ; 8013
    .addr B175_8197             ; 8015
    .addr B175_81AF             ; 8017
    .addr B175_81C7             ; 8019
    .addr B175_81DF             ; 801B
    .addr B175_81F7             ; 801D
    .addr B175_820F             ; 801F
    .addr B175_8227             ; 8021
    .addr B175_8243             ; 8023
    .addr B175_8277             ; 8025
    .addr B175_82A3             ; 8027
    .addr B175_82D7             ; 8029
    .addr B175_830B             ; 802B
    .addr B175_8347             ; 802D
    .addr B175_839B             ; 802F
    .addr B175_83CF             ; 8031
    .addr B175_8403             ; 8033
    .addr B175_8437             ; 8035
    .addr B175_846B             ; 8037
    .addr B175_84D3             ; 8039
    .addr B175_853B             ; 803B
    .addr B175_85A3             ; 803D
    .addr B175_860B             ; 803F
    .addr B175_8647             ; 8041
B175_8043:
; data region $2EA043-$2EA055 (unused): bank 175 $8043-$8055: header bytes +$0..+$12 of frame record 0 at $8043 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 8045
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$8F
; data region $2EA056-$2EA066 (sprite): frame 0 (pointer $8043): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $04,$F8,$F8,$00,$00,$F8,$00,$01,$00,$00,$F8,$02,$00,$00,$00,$03
    .byte $00
B175_8067:
; data region $2EA067-$2EA079 (unused): bank 175 $8067-$8079: header bytes +$0..+$12 of frame record 1 at $8067 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 8069
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$8F
; data region $2EA07A-$2EA08A (sprite): frame 1 (pointer $8067): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $04,$F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00,$00,$00,$07
    .byte $00
B175_808B:
; data region $2EA08B-$2EA09D (unused): bank 175 $808B-$809D: header bytes +$0..+$12 of frame record 2 at $808B (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 808D
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F
; data region $2EA09E-$2EA0BE (sprite): frame 2 (pointer $808B): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $08,$F8,$F0,$08,$00,$F8,$F8,$09,$00,$F8,$00,$0A,$00,$F8,$08,$0B
    .byte $00,$00,$F0,$0C,$00,$00,$F8,$0D,$00,$00,$00,$0E,$00,$00,$08,$0F
    .byte $00
B175_80BF:
; data region $2EA0BF-$2EA0D1 (unused): bank 175 $80BF-$80D1: header bytes +$0..+$12 of frame record 3 at $80BF (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 80C1
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F
; data region $2EA0D2-$2EA0F2 (sprite): frame 3 (pointer $80BF): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $08,$F8,$F0,$10,$00,$F8,$F8,$11,$00,$F8,$00,$12,$00,$F8,$08,$13
    .byte $00,$00,$F0,$14,$00,$00,$F8,$15,$00,$00,$00,$16,$00,$00,$08,$17
    .byte $00
B175_80F3:
; data region $2EA0F3-$2EA105 (unused): bank 175 $80F3-$8105: header bytes +$0..+$12 of frame record 4 at $80F3 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 80F5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08
B175_8101:
    .byte $08
B175_8102:
    .byte $08,$08,$08,$8F
; data region $2EA106-$2EA112 (sprite): frame 4 (pointer $80F3): sprite count at +$13 and 3 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $03,$F8,$F8,$18,$00,$F8,$00,$19,$00,$00,$00,$1A,$00
B175_8113:
; data region $2EA113-$2EA125 (unused): bank 175 $8113-$8125: header bytes +$0..+$12 of frame record 5 at $8113 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 8115
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$8F,$04
    .byte $F8,$F8,$1B,$00,$F8,$00,$1B,$40,$00,$F8,$1B,$80,$00,$00,$1B,$C0
B175_8137:
; data region $2EA137-$2EA149 (unused): bank 175 $8137-$8149: header bytes +$0..+$12 of frame record 6 at $8137 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 8139
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$1C,$00
B175_814F:
; data region $2EA14F-$2EA161 (unused): bank 175 $814F-$8161: header bytes +$0..+$12 of frame record 7 at $814F (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 8151
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$1D,$00
B175_8167:
; data region $2EA167-$2EA179 (unused): bank 175 $8167-$8179: header bytes +$0..+$12 of frame record 8 at $8167 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 8169
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$1E,$00
B175_817F:
; data region $2EA17F-$2EA191 (unused): bank 175 $817F-$8191: header bytes +$0..+$12 of frame record 9 at $817F (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 8181
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$1F,$00
B175_8197:
; data region $2EA197-$2EA1A9 (unused): bank 175 $8197-$81A9: header bytes +$0..+$12 of frame record 10 at $8197 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 8199
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$20,$00
B175_81AF:
; data region $2EA1AF-$2EA1C1 (unused): bank 175 $81AF-$81C1: header bytes +$0..+$12 of frame record 11 at $81AF (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 81B1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$21,$00
B175_81C7:
; data region $2EA1C7-$2EA1D9 (unused): bank 175 $81C7-$81D9: header bytes +$0..+$12 of frame record 12 at $81C7 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 81C9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$22,$00
B175_81DF:
; data region $2EA1DF-$2EA1F1 (unused): bank 175 $81DF-$81F1: header bytes +$0..+$12 of frame record 13 at $81DF (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 81E1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$23,$00
B175_81F7:
; data region $2EA1F7-$2EA1FF (unused): bank 175 $81F7-$81FF: header bytes +$0..+$8 of frame record 14 at $81F7 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 81F9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$24,$00
B175_820F:
; data region $2EA20F-$2EA221 (unused): bank 175 $820F-$8221: header bytes +$0..+$12 of frame record 15 at $820F (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 8211
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$25,$00
B175_8227:
; data region $2EA227-$2EA239 (unused): bank 175 $8227-$8239: header bytes +$0..+$12 of frame record 16 at $8227 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 8229
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$8F,$02
    .byte $F8,$FC,$26,$00,$00,$FC,$27,$00
B175_8243:
; data region $2EA243-$2EA255 (unused): bank 175 $8243-$8255: header bytes +$0..+$12 of frame record 17 at $8243 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 8245
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F,$08
    .byte $F8,$F0,$28,$00,$F8,$F8,$29,$00,$F8,$00,$2A,$00,$F8,$08,$2B,$00
    .byte $00,$F0,$2C,$00,$00,$F8,$2D,$00,$00,$00,$2E,$00,$00,$08,$2F,$00
B175_8277:
; data region $2EA277-$2EA289 (unused): bank 175 $8277-$8289: header bytes +$0..+$12 of frame record 18 at $8277 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 8279
    .addr B175_8683             ; 827B
    .byte $00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$8F
; data region $2EA28A-$2EA2A2 (sprite): frame 18 (pointer $8277): sprite count at +$13 and 6 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $06,$F8,$F4,$30,$00,$F8,$FC,$31,$00,$F8,$04,$32,$00,$00,$F4,$33
    .byte $01,$00,$FC,$34,$00,$00,$04,$35,$01
B175_82A3:
; data region $2EA2A3-$2EA2B5 (unused): bank 175 $82A3-$82B5: header bytes +$0..+$12 of frame record 19 at $82A3 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 82A5
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F
; data region $2EA2B6-$2EA2D6 (sprite): frame 19 (pointer $82A3): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $08,$F8,$F0,$36,$00,$F8,$F8,$31,$00,$F8,$00,$37,$00,$F8,$08,$2B
    .byte $00,$00,$F0,$38,$00,$00,$F8,$34,$00,$00,$00,$39,$00,$00,$08,$2F
    .byte $00
B175_82D7:
; data region $2EA2D7-$2EA2E9 (unused): bank 175 $82D7-$82E9: header bytes +$0..+$12 of frame record 20 at $82D7 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 82D9
    .addr B175_8683             ; 82DB
    .byte $00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F,$08,$F8,$F0
    .byte $29,$00,$F8,$F8,$3A,$00,$F8,$00,$2B,$00,$F8,$08,$3B,$00,$00,$F0
    .byte $2D,$00,$00,$F8,$3C,$01,$00,$00,$2F,$00,$00,$08,$3D,$00
B175_830B:
; data region $2EA30B-$2EA31D (unused): bank 175 $830B-$831D: header bytes +$0..+$12 of frame record 21 at $830B (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 830D
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$8F
; data region $2EA31E-$2EA346 (sprite): frame 21 (pointer $830B): sprite count at +$13 and 10 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $0A,$F8,$EC,$3E,$00,$F8,$F4,$2B,$00,$F8,$FC,$3F,$00,$F8,$04,$00
    .byte $04,$F8,$0C,$2B,$00,$00,$EC,$01,$04,$00,$F4,$2F,$00,$00,$FC,$02
    .byte $04,$00,$04,$03,$04,$00,$0C,$2F,$00
B175_8347:
; data region $2EA347-$2EA359 (unused): bank 175 $8347-$8359: header bytes +$0..+$12 of frame record 22 at $8347 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 8349
    .addr B175_8683             ; 834B
    .byte $00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$8F
; data region $2EA35A-$2EA39A (sprite): frame 22 (pointer $8347): sprite count at +$13 and 16 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $10,$F8,$E0,$00,$04,$F8,$E8,$29,$00,$F8,$F0,$32,$00,$F8,$F8,$36
    .byte $00,$F8,$00,$31,$00,$F8,$08,$32,$00,$F8,$10,$3F,$00,$F8,$18,$2B
    .byte $00,$00,$E0,$03,$04,$00,$E8,$2D,$00,$00,$F0,$35,$01,$00,$F8,$38
    .byte $00,$00,$00,$34,$00,$00,$08,$35,$01,$00,$10,$02,$04,$00,$18,$2F
    .byte $00
B175_839B:
; data region $2EA39B-$2EA3AD (unused): bank 175 $839B-$83AD: header bytes +$0..+$12 of frame record 23 at $839B (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 839D
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F
; data region $2EA3AE-$2EA3CE (sprite): frame 23 (pointer $839B): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $08,$F8,$F0,$04,$04,$F8,$F8,$05,$04,$F8,$00,$06,$04,$F8,$08,$07
    .byte $04,$00,$F0,$08,$04,$00,$F8,$09,$04,$00,$00,$0A,$04,$00,$08,$0B
    .byte $04
B175_83CF:
; data region $2EA3CF-$2EA3E1 (unused): bank 175 $83CF-$83E1: header bytes +$0..+$12 of frame record 24 at $83CF (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 83D1
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F
; data region $2EA3E2-$2EA3FF (sprite): frame 24 (pointer $83CF): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $08,$F8,$F0,$0C,$04,$F8,$F8,$0D,$04,$F8,$00,$0E,$04,$F8,$08,$0F
    .byte $04,$00,$F0,$10,$04,$00,$F8,$11,$04,$00,$00,$12,$04,$00,$08,$13
    .byte $04
B175_8403:
    .byte $00,$00
    .addr B175_8673             ; 8405
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F,$08
    .byte $F8,$F0,$14,$04,$F8,$F8,$15,$04,$F8,$00,$16,$04,$F8,$08,$14,$44
    .byte $00,$F0,$14,$84,$00,$F8,$17,$04,$00,$00,$18,$04,$00,$08,$14,$C4
B175_8437:
    .byte $00,$00
    .addr B175_8673             ; 8439
; data region $2EA43B-$2EA449 (unused): bank 175 $843B-$8449: header bytes +$4..+$12 of frame record 26 at $8437 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F
; data region $2EA44A-$2EA46A (sprite): frame 26 (pointer $8437): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $08,$F8,$F0,$19,$04,$F8,$F8,$1A,$04,$F8,$00,$1B,$04,$F8,$08,$19
    .byte $44,$00,$F0,$19,$84,$00,$F8,$1C,$04,$00,$00,$1D,$04,$00,$08,$19
    .byte $C4
B175_846B:
; data region $2EA46B-$2EA47D (unused): bank 175 $846B-$847D: header bytes +$0..+$12 of frame record 27 at $846B (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00,$00,$00
    .addr B175_8683             ; 846F
    .byte $00,$00,$00,$00,$0C,$1C,$0C,$1C,$0C,$1C,$0C,$1C,$8F,$15,$F4,$E4
    .byte $1E,$05,$F4,$EC,$1F,$05,$F4,$F4,$20,$05,$F4,$FC,$21,$05,$F4,$04
    .byte $22,$05,$F4,$0C,$23,$05,$F4,$14,$1E,$45,$FC,$E4,$24,$05,$FC,$EC
    .byte $25,$05,$FC,$F4,$26,$05,$FC,$FC,$27,$05,$FC,$04,$28,$05,$FC,$0C
    .byte $29,$05,$FC,$14,$24,$45,$04,$E4,$2A,$05,$04,$EC,$2B,$05,$04,$F4
    .byte $2B,$05,$04,$FC,$2B,$05,$04,$04,$2B,$05,$04,$0C,$2B,$05,$04,$14
    .byte $2A,$45
B175_84D3:
; data region $2EA4D3-$2EA4E5 (unused): bank 175 $84D3-$84E5: header bytes +$0..+$12 of frame record 28 at $84D3 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00,$00,$00
    .addr B175_8683             ; 84D7
    .byte $00,$00,$00,$00,$0C,$1C,$0C,$1C,$0C,$1C,$0C,$1C,$8F,$15,$F4,$E4
    .byte $1E,$05,$F4,$EC,$23,$45,$F4,$F4,$2C,$05,$F4,$FC,$2D,$05,$F4,$04
    .byte $2E,$05,$F4,$0C,$2F,$05,$F4,$14,$1E,$45,$FC,$E4,$24,$05,$FC,$EC
    .byte $30,$05,$FC,$F4,$31,$05,$FC,$FC,$32,$05,$FC,$04,$33,$05,$FC,$0C
    .byte $34,$05,$FC,$14,$24,$45,$04,$E4,$2A,$05,$04,$EC,$2B,$05,$04,$F4
    .byte $2B,$05,$04,$FC,$2B,$05,$04,$04,$2B,$05,$04,$0C,$2B,$05,$04,$14
    .byte $2A,$45
B175_853B:
; data region $2EA53B-$2EA54D (unused): bank 175 $853B-$854D: header bytes +$0..+$12 of frame record 29 at $853B (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00,$00,$00
    .addr B175_8683             ; 853F
    .addr B175_8693             ; 8541
    .byte $00,$00,$0C,$1C,$0C,$1C,$0C,$1C,$0C,$1C,$8F,$15,$F4,$E4,$35,$06
    .byte $F4,$EC,$36,$06,$F4,$F4,$37,$06,$F4,$FC,$38,$06,$F4,$04,$39,$06
    .byte $F4,$0C,$3A,$06,$F4,$14,$35,$46,$FC,$E4,$3B,$06,$FC,$EC,$3C,$06
    .byte $FC,$F4,$3D,$06,$FC,$FC,$3E,$06,$FC,$04,$3F,$06,$FC,$0C,$00,$0A
    .byte $FC,$14,$3B,$46,$04,$E4,$2A,$05,$04,$EC,$2B,$05,$04,$F4,$2B,$05
    .byte $04,$FC,$2B,$05,$04,$04,$2B,$05,$04,$0C,$2B,$05,$04,$14,$2A,$45
B175_85A3:
; data region $2EA5A3-$2EA5B5 (unused): bank 175 $85A3-$85B5: header bytes +$0..+$12 of frame record 30 at $85A3 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00,$00,$00
    .addr B175_8683             ; 85A7
    .addr B175_8693             ; 85A9
    .byte $00,$00,$0C,$1C,$0C,$1C,$0C,$1C,$0C,$1C,$8F,$15,$F4,$E4,$35,$06
    .byte $F4,$EC,$3A,$46,$F4,$F4,$01,$0A,$F4,$FC,$02,$0A,$F4,$04,$03,$0A
    .byte $F4,$0C,$04,$0A,$F4,$14,$35,$46,$FC,$E4,$3B,$06,$FC,$EC,$05,$0A
    .byte $FC,$F4,$06,$0A,$FC,$FC,$07,$0A,$FC,$04,$08,$0A,$FC,$0C,$09,$0A
    .byte $FC,$14,$3B,$46,$04,$E4,$2A,$05,$04,$EC,$2B,$05,$04,$F4,$2B,$05
    .byte $04,$FC,$2B,$05,$04,$04,$2B,$05,$04,$0C,$2B,$05,$04,$14,$2A,$45
B175_860B:
; data region $2EA60B-$2EA61D (unused): bank 175 $860B-$861D: header bytes +$0..+$12 of frame record 31 at $860B (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 860D
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$8F
; data region $2EA61E-$2EA646 (sprite): frame 31 (pointer $860B): sprite count at +$13 and 10 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $0A,$F8,$EC,$3B,$00,$F8,$F4,$0A,$08,$F8,$FC,$3F,$00,$F8,$04,$2A
    .byte $00,$F8,$0C,$2B,$00,$00,$EC,$0B,$08,$00,$F4,$0C,$08,$00,$FC,$02
    .byte $04,$00,$04,$2E,$00,$00,$0C,$2F,$00
B175_8647:
; data region $2EA647-$2EA659 (unused): bank 175 $8647-$8659: header bytes +$0..+$12 of frame record 32 at $8647 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Go Bang draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13, and never calls DrawObjects, the only reader of the header
    .byte $00,$00
    .addr B175_8673             ; 8649
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$8F
; data region $2EA65A-$2EA672 (sprite): frame 32 (pointer $8647): sprite count at +$13 and 6 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $06,$F8,$F4,$0D,$08,$F8,$FC,$29,$00,$F8,$04,$3F,$00,$00,$F4,$0E
    .byte $08,$00,$FC,$2D,$00,$00,$04,$02,$04
B175_8673:
    .byte $29,$38,$27,$08,$20,$0E,$07,$00,$3D,$16,$32,$02,$33,$0C,$14,$06
B175_8683:
    .byte $29,$0B,$04,$06,$02,$0C,$1A,$14,$2A,$16,$0E,$39,$33,$20,$10,$0E
B175_8693:
    .byte $29,$0B,$1A,$2A,$27,$0E,$39,$20,$10,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
StopAllChannels:
; clears the channel sound numbers $0507-$050C and $056A, then SilenceApu
    LDA #$00                    ; 86B3
    STX SndPtr                  ; 86B5
    TAX                         ; 86B7
B175_86B8:
    STA SndChanSound,X          ; 86B8
    INX                         ; 86BB
    CPX #$06                    ; 86BC
    BCC B175_86B8               ; 86BE
    STA SndFrameDivider         ; 86C0
    LDX SndPtr                  ; 86C3
SilenceApu:
; triangle off, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; 86C5
    STA SND_CHN                 ; 86C7
    LDA #$00                    ; 86CA
    STA TRI_LINEAR              ; 86CC
    LDA #$0F                    ; 86CF
    STA SND_CHN                 ; 86D1
    LDA #$30                    ; 86D4
    STA SQ1_VOL                 ; 86D6
    JSR ApuWriteDelay           ; 86D9
    STA SQ2_VOL                 ; 86DC
    JSR ApuWriteDelay           ; 86DF
    STA NOISE_VOL               ; 86E2
    JSR ApuWriteDelay           ; 86E5
    LDA #$7F                    ; 86E8
    JSR ApuWriteDelay           ; 86EA
    STA SQ1_SWEEP               ; 86ED
    JSR ApuWriteDelay           ; 86F0
    STA SQ2_SWEEP               ; 86F3
    RTS                         ; 86F6
StartSound:
; A = sound number ($055E); $37+ goes to the DMC sample path, $28+ stops all channels first; per-channel data pointers $0525/$052B from the sound's header, if its number is not below the channel's current one ($0507,X)
    STA SndCurSound             ; 86F7
    CMP #$37                    ; 86FA
    BCC B175_8701               ; 86FC
    JMP PlayDmcSample           ; 86FE
B175_8701:
    CMP #$28                    ; 8701
    BCC B175_8708               ; 8703
    JSR StopAllChannels         ; 8705
B175_8708:
    JMP StartSoundTracks        ; 8708
StartSoundTracks:
; sound driver: the sound's track list from a pointer table; each track whose sound outranks the channel's current one gets the channel's data pointer and a reset state
    STX SndScratch              ; 870B
    STY SndScratch+1            ; 870D
    LDA SndCurSound             ; 870F
    ASL A                       ; 8712
    TAY                         ; 8713
    LDA B175_977E,Y             ; 8714
    STA SndHeaderPtr            ; 8717
    INY                         ; 8719
    LDA B175_977E,Y             ; 871A
    STA SndHeaderPtr+1          ; 871D
    LDY #$00                    ; 871F
    LDA (SndHeaderPtr),Y        ; 8721
    STA SndTrackCount           ; 8723
B175_8725:
    INY                         ; 8725
    LDA (SndHeaderPtr),Y        ; 8726
    TAX                         ; 8728
    LDA SndCurSound             ; 8729
    CMP SndChanSound,X          ; 872C
    BCS B175_8736               ; 872F
    INY                         ; 8731
    INY                         ; 8732
    JMP B175_879C               ; 8733
B175_8736:
    INY                         ; 8736
    LDA (SndHeaderPtr),Y        ; 8737
    STA SndStreamLo,X           ; 8739
    STA SndTrackPtr             ; 873C
    INY                         ; 873E
    LDA (SndHeaderPtr),Y        ; 873F
    STA SndStreamHi,X           ; 8741
    STA SndTrackPtr+1           ; 8744
    LDA #$00                    ; 8746
    STA SndLoopCount,X          ; 8748
    LDA #$01                    ; 874B
    STA SndNoteTimer,X          ; 874D
    CPX #$03                    ; 8750
    BEQ B175_8780               ; 8752
    LDA #$F8                    ; 8754
    STA SndPeriodHiLast,X       ; 8756
    CPX #$05                    ; 8759
    BEQ B175_8780               ; 875B
    LDA #$00                    ; 875D
    STA SndChanMode,X           ; 875F
    STA SndVolumeLimit,X        ; 8762
    STA SndPeriodOffset,X       ; 8765
    CPX #$04                    ; 8768
    BEQ B175_8780               ; 876A
    STA SndTranspose,X          ; 876C
    CPX #$02                    ; 876F
    BEQ B175_8780               ; 8771
    STA SndAltDuty,X            ; 8773
    LDA #$01                    ; 8776
    STA SndPitchEnvDelay,X      ; 8778
    LDA #$80                    ; 877B
    STA SndEchoMode,X           ; 877D
B175_8780:
    STY SndPtr                  ; 8780
    LDY #$00                    ; 8782
    LDA (SndTrackPtr),Y         ; 8784
    INY                         ; 8786
    CMP #$10                    ; 8787
    BCC B175_8790               ; 8789
    CPX #$04                    ; 878B
    BEQ B175_8790               ; 878D
    DEY                         ; 878F
B175_8790:
    TYA                         ; 8790
    STA SndChanFlags,X          ; 8791
    LDY SndPtr                  ; 8794
    LDA SndCurSound             ; 8796
    STA SndChanSound,X          ; 8799
B175_879C:
    DEC SndTrackCount           ; 879C
    BMI B175_87A3               ; 879E
    JMP B175_8725               ; 87A0
B175_87A3:
    LDX SndScratch              ; 87A3
    LDY SndScratch+1            ; 87A5
    RTS                         ; 87A7
; data region $2EA7A8-$2EA7A8 (unused): bank 175 $87A8: first byte (STA opcode) of the sound driver's mute routine at $87A8 (STA $055D / CMP #$00 / BEQ $87B2 / JMP $86C5 / LDA $050B / BNE $87C3 / LDA $0507 / BEQ $87C3 / LDX #$00 / LDY #$00 / JSR $87CE / RTS; the rest is noted at $87A9); its only caller is the JSR $87A8 at $8812 in the sound driver's frame-divider entry $87F4 (LDA $056A / BEQ / INC ... RTS, then at $880A the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 170-177 gives $87F4 or $880A (the live driver enters at $8815, the instruction after that JSR), and none gives an address inside the routine (not counted: the byte pair at 174:$8AD5: in another bank mapped at the same address range, so it cannot point into this bank; the byte pair at 177:$E018: a zero-page operand and the next opcode); the read flag in the log is only the discarded read after the RTS at $87A7
    .byte $8D
; data region $2EA7A9-$2EA7C3 (unused): bank 175 $87A9-$87C3: sound-driver routine at $87A8 (ApplySoundMute in Paddle Ball's copy: store the mute request, silence or rewrite channel 0, RTS); its only caller is the unused routine at $8806 (JSR $87A8 at $8812)
    .byte $5D,$05,$C9,$00,$F0,$03,$4C,$C5,$86,$AD,$0B,$05,$D0,$0C,$AD,$07
    .byte $05,$F0,$07,$A2,$00,$A0,$00,$20,$CE,$87,$60
B175_87C4:
    LDA #$30                    ; 87C4
    STA SQ1_VOL,X               ; 87C6
    JSR ApuWriteDelay           ; 87C9
    BNE B175_87E0               ; 87CC
RestoreMusicChannel:
; sound driver: volume $30 if the channel is muted, else RewriteChannelVolume; then the saved period low/high to the square's timer registers again
    LDA SndChanFlags,X          ; 87CE
    AND #$41                    ; 87D1
    ORA SndMuteFlag             ; 87D3
    BNE B175_87C4               ; 87D6
    LDA SndChanVolume,X         ; 87D8
    JSR RewriteChannelVolume    ; 87DB
    LDX #$00                    ; 87DE
B175_87E0:
    LDA SndPeriodLoLast,X       ; 87E0
    STA SQ1_LO,Y                ; 87E3
    JSR ApuWriteDelay           ; 87E6
    LDA SndPeriodHiLast,X       ; 87E9
    ORA #$08                    ; 87EC
    STA SQ1_HI,Y                ; 87EE
    JMP ApuWriteDelay           ; 87F1
; data region $2EA7F4-$2EA814 (unused): bank 175 $87F4-$8814: two sound-driver routines nothing calls: $87F4 counts $0570 up to $056A and wraps it (RTS); $8806 calls $87A8 when $0500 != $0569 and falls into UpdateSoundChannels; the same code as Sub Hunter's $8941/$8957, never run
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$A8
    .byte $87
UpdateSoundChannels:
; UpdateSoundChannel for each of the 6 channels whose $0507,X is not 0
    LDX #$00                    ; 8815
    LDY #$00                    ; 8817
B175_8819:
    STX SndCurChannel           ; 8819
    STY SndCurRegOffset         ; 881C
    LDA SndChanSound,X          ; 881F
    BEQ B175_8827               ; 8822
    JSR UpdateSoundChannel      ; 8824
B175_8827:
    INX                         ; 8827
    CPX #$06                    ; 8828
    BEQ B175_8833               ; 882A
    LDA B175_9479,X             ; 882C
    TAY                         ; 882F
    JMP B175_8819               ; 8830
B175_8833:
    RTS                         ; 8833
UpdateSoundChannel:
; counts down the note length $0501,X; at 0 reads the next command from ($0525/$052B,X)
    JSR SelectSoundStubY        ; 8834
    LDA SndMuteFlag             ; 8837
    BEQ B175_8843               ; 883A
    LDA SndChanSound,X          ; 883C
    CMP #$27                    ; 883F
    BNE B175_8833               ; 8841
B175_8843:
    DEC SndNoteTimer,X          ; 8843
    BNE B175_885A               ; 8846
    LDY #$00                    ; 8848
    LDA SndStreamLo,X           ; 884A
    STA SndStreamPtr            ; 884D
    LDA SndStreamHi,X           ; 884F
    STA SndStreamPtr+1          ; 8852
    LDA SndChanFlags,X          ; 8854
    JMP ReadChannelCommand      ; 8857
B175_885A:
    CPX #$02                    ; 885A
    BEQ B175_88CF               ; 885C
    BCS B175_8833               ; 885E
    LDA SndChanFlags,X          ; 8860
    AND #$41                    ; 8863
    BNE B175_8833               ; 8865
    LDA SndEchoMode,X           ; 8867
    BMI B175_8890               ; 886A
    LDA SndChanTempo,X          ; 886C
    STA SndPtr                  ; 886F
    LDA SndEchoMode,X           ; 8871
    AND #$10                    ; 8874
    BEQ B175_887D               ; 8876
    LDA SndPtr                  ; 8878
    ASL A                       ; 887A
    STA SndPtr                  ; 887B
B175_887D:
    LDA SndNoteTimer,X          ; 887D
B175_8880:
    SEC                         ; 8880
    SBC SndPtr                  ; 8881
    BEQ B175_88BF               ; 8883
    BCS B175_8880               ; 8885
B175_8887:
    LDA SndChanFlags,X          ; 8887
    AND #$06                    ; 888A
    CMP #$06                    ; 888C
    BEQ B175_889F               ; 888E
B175_8890:
    LDA SndChanMode,X           ; 8890
    AND #$10                    ; 8893
    BEQ B175_889F               ; 8895
    DEC SndPitchEnvDelay,X      ; 8897
    BNE B175_889F               ; 889A
    INC SndPitchEnvDelay,X      ; 889C
B175_889F:
    DEC SndVolEnvDelay,X        ; 889F
    BNE B175_88BE               ; 88A2
    INC SndVolEnvDelay,X        ; 88A4
    JSR CheckNoteRelease        ; 88A7
    LDA SndChanFlags,X          ; 88AA
    AND #$06                    ; 88AD
    TAY                         ; 88AF
    LDA B175_947F,Y             ; 88B0
    STA SndPtr                  ; 88B3
    INY                         ; 88B5
    LDA B175_947F,Y             ; 88B6
    STA SndPtr+1                ; 88B9
    JMP (SndPtr)                ; 88BB
B175_88BE:
    RTS                         ; 88BE
B175_88BF:
    LDA SndNotePeriodLo,X       ; 88BF
    STA SndPeriod               ; 88C2
    LDA SndNotePeriodHi,X       ; 88C4
    STA SndPeriod+1             ; 88C7
    JSR StorePeriodHistory      ; 88C9
    JMP B175_8887               ; 88CC
B175_88CF:
    INC SndTriangleTick         ; 88CF
    LDA SndTriangleTick         ; 88D2
    AND #$40                    ; 88D5
    BNE B175_88FA               ; 88D7
    LDA SndTriangleTick         ; 88D9
    AND #$0F                    ; 88DC
    BNE B175_88FA               ; 88DE
    LDA SndNoteLevel,X          ; 88E0
    BEQ B175_88FA               ; 88E3
    CMP #$80                    ; 88E5
    BCS B175_88FA               ; 88E7
    LDA SndTriLinear            ; 88E9
    SEC                         ; 88EC
    SBC #$40                    ; 88ED
    BCC B175_88FA               ; 88EF
    STA SndTriLinear            ; 88F1
    STA TRI_LINEAR              ; 88F4
    JSR ApuWriteDelay           ; 88F7
B175_88FA:
    RTS                         ; 88FA
UpdateVolumeEnvelope:
; volume envelope $0597,X (pointer table) step $059B,X to the channel volume
    LDA SndVolEnvelope,X        ; 88FB
    ASL A                       ; 88FE
    TAY                         ; 88FF
    LDA B175_94F7,Y             ; 8900
    STA SndPtr                  ; 8903
    INY                         ; 8905
    LDA B175_94F7,Y             ; 8906
    STA SndPtr+1                ; 8909
B175_890B:
    LDA SndVolEnvStep,X         ; 890B
    TAY                         ; 890E
    LDA (SndPtr),Y              ; 890F
    CMP #$FB                    ; 8911
    BCS B175_8970               ; 8913
    CMP #$10                    ; 8915
    BCC B175_8920               ; 8917
    LSR A                       ; 8919
    LSR A                       ; 891A
    LSR A                       ; 891B
    LSR A                       ; 891C
    STA SndVolEnvDelay,X        ; 891D
B175_8920:
    INC SndVolEnvStep,X         ; 8920
    LDA (SndPtr),Y              ; 8923
    AND #$0F                    ; 8925
    BEQ WriteChannelVolume      ; 8927
    SEC                         ; 8929
    SBC SndVolumeDrop,X         ; 892A
    BCC B175_8933               ; 892D
    BEQ B175_8933               ; 892F
    BNE WriteChannelVolume      ; 8931
B175_8933:
    LDA #$01                    ; 8933
WriteChannelVolume:
; A to $055B,X, limited by $056D,X, ORed with $0567,X duty and written to SQ1_VOL+X
    STA SndChanVolume,X         ; 8935
RewriteChannelVolume:
; A ORed with the level $055B,X, limited by $056D,X, with duty $0567,X to SQ1_VOL+X
    ORA SndChanVolume,X         ; 8938
    BEQ B175_8945               ; 893B
    SEC                         ; 893D
    SBC SndVolumeLimit,X        ; 893E
    BCC B175_8962               ; 8941
    BEQ B175_8962               ; 8943
B175_8945:
    STA SndPtr                  ; 8945
    LDA SndChanMode,X           ; 8947
    AND #$20                    ; 894A
    BNE B175_8966               ; 894C
    LDA SndPtr                  ; 894E
    ORA SndChanDuty,X           ; 8950
B175_8953:
    JSR GetChannelApuOffset     ; 8953
    BCS B175_895E               ; 8956
    STA SQ1_VOL,X               ; 8958
    JSR ApuWriteDelay           ; 895B
B175_895E:
    LDX SndCurChannel           ; 895E
    RTS                         ; 8961
B175_8962:
    LDA #$01                    ; 8962
    BNE B175_8945               ; 8964
B175_8966:
    LDA SndAltDuty,X            ; 8966
    AND #$F0                    ; 8969
    ORA SndPtr                  ; 896B
    JMP B175_8953               ; 896D
B175_8970:
    CMP #$FE                    ; 8970
    BEQ B175_8982               ; 8972
    BCS B175_89F5               ; 8974
    INC SndVolEnvStep,X         ; 8976
    LDA SndVolEnvStep,X         ; 8979
    STA SndVolEnvLoopStep,X     ; 897C
    JMP B175_890B               ; 897F
B175_8982:
    INY                         ; 8982
    INC SndVolEnvLoopCount,X    ; 8983
    LDA (SndPtr),Y              ; 8986
    CMP SndVolEnvLoopCount,X    ; 8988
    BNE B175_899E               ; 898B
    LDA #$00                    ; 898D
    STA SndVolEnvLoopCount,X    ; 898F
    STA SndVolEnvLoopStep,X     ; 8992
    INC SndVolEnvStep,X         ; 8995
    INC SndVolEnvStep,X         ; 8998
    JMP B175_890B               ; 899B
B175_899E:
    LDA SndVolEnvLoopStep,X     ; 899E
    STA SndVolEnvStep,X         ; 89A1
    JMP B175_890B               ; 89A4
B175_89A7:
; data region $2EA9A7-$2EA9C1 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $88AD, reached by BCS fall-through at $885E
    DEC SndVolEnvStep,X         ; 89A7
    BMI B175_89F5               ; 89AA
    DEC SndChanVolume,X         ; 89AC
    BMI B175_89B7               ; 89AF
    LDA SndChanVolume,X         ; 89B1
    JMP WriteChannelVolume      ; 89B4
B175_89B7:
    INC SndChanVolume,X         ; 89B7
    RTS                         ; 89BA
B175_89BB:
    LDA SndChanFlags,X          ; 89BB
    AND #$02                    ; 89BE
    BNE B175_8A0C               ; 89C0
CheckNoteRelease:
; sound driver: once the note time left drops below the channel's release point, sets release bits 1-2 of the channel flags
    LDA SndChanFlags,X          ; 89C2
    AND #$06                    ; 89C5
    CMP #$06                    ; 89C7
    BEQ B175_89FF               ; 89C9
    LDA SndNoteTimer,X          ; 89CB
    CMP SndReleaseTime,X        ; 89CE
    BCS B175_89FF               ; 89D1
    LDA SndChanFlags,X          ; 89D3
    ORA #$06                    ; 89D6
    STA SndChanFlags,X          ; 89D8
    LDA SndAltDuty,X            ; 89DB
    AND #$0C                    ; 89DE
    BNE B175_8A00               ; 89E0
    JMP SetAltDutyFlagFromBit1  ; 89E2
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel's mode byte when bit 1 of its release setting is set
    LDA SndAltDuty,X            ; 89E5
    AND #$02                    ; 89E8
    BEQ B175_89F4               ; 89EA
    LDA SndChanMode,X           ; 89EC
    ORA #$20                    ; 89EF
    STA SndChanMode,X           ; 89F1
B175_89F4:
    RTS                         ; 89F4
B175_89F5:
    LDA SndChanFlags,X          ; 89F5
    ORA #$04                    ; 89F8
    AND #$FD                    ; 89FA
    STA SndChanFlags,X          ; 89FC
B175_89FF:
    RTS                         ; 89FF
B175_8A00:
    LSR A                       ; 8A00
    LSR A                       ; 8A01
    STA SndPtr                  ; 8A02
    JSR SetAltDutyFlagFromBit1  ; 8A04
    LDA SndPtr                  ; 8A07
    JMP WriteChannelVolume      ; 8A09
B175_8A0C:
; data region $2EAA0C-$2EAA8E (code): code reachable from executed code but not decoded: BNE at $89E0, reached by BCS fall-through at $885E
    LDA SndEchoMode,X           ; 8A0C
    BMI B175_8A3B               ; 8A0F
    STY SndPtr                  ; 8A11
    LDA SndEchoMode,X           ; 8A13
    AND #$0F                    ; 8A16
    STA SndScratch              ; 8A18
    LDA SndPeriodHistIndex,X    ; 8A1A
    SEC                         ; 8A1D
    SBC #$01                    ; 8A1E
    AND #$03                    ; 8A20
    SEC                         ; 8A22
    SBC SndScratch              ; 8A23
    AND #$03                    ; 8A25
    CPX #$01                    ; 8A27
    BNE B175_8A2D               ; 8A29
    ORA #$04                    ; 8A2B
B175_8A2D:
    TAY                         ; 8A2D
    LDA SndPeriodHistLo,Y       ; 8A2E
    STA SndPeriod               ; 8A31
    LDA SndPeriodHistHi,Y       ; 8A33
    STA SndPeriod+1             ; 8A36
    JSR WriteChannelPeriodRegs  ; 8A38
B175_8A3B:
    LDA SndAltDuty,X            ; 8A3B
    AND #$0C                    ; 8A3E
    BNE B175_89FF               ; 8A40
    LDA SndVolEnvelope,X        ; 8A42
    BMI B175_8A6C               ; 8A45
    LDA SndVolEnvStep,X         ; 8A47
    BMI B175_8A6C               ; 8A4A
    DEC SndFadeTimer,X          ; 8A4C
    BEQ B175_8A54               ; 8A4F
    JMP UpdateVolumeEnvelope    ; 8A51
B175_8A54:
    INC SndVolumeDrop,X         ; 8A54
    LDA SndVolumeDrop,X         ; 8A57
    CMP #$10                    ; 8A5A
    BCC B175_8A63               ; 8A5C
    LDA #$0F                    ; 8A5E
    STA SndVolumeDrop,X         ; 8A60
B175_8A63:
    LDA SndFadeRate,X           ; 8A63
    STA SndFadeTimer,X          ; 8A66
    JMP UpdateVolumeEnvelope    ; 8A69
B175_8A6C:
    DEC SndFadeTimer,X          ; 8A6C
    BNE B175_89FF               ; 8A6F
    LDA SndFadeRate,X           ; 8A71
    STA SndFadeTimer,X          ; 8A74
    DEC SndChanVolume,X         ; 8A77
    BMI B175_8A85               ; 8A7A
    LDA #$01                    ; 8A7C
    CMP SndChanVolume,X         ; 8A7E
    BEQ B175_8A85               ; 8A81
    BCS B175_8A8B               ; 8A83
B175_8A85:
    LDA SndChanVolume,X         ; 8A85
    JMP RewriteChannelVolume    ; 8A88
B175_8A8B:
    INC SndChanVolume,X         ; 8A8B
    RTS                         ; 8A8E
UpdatePitchEnvelope:
; pitch envelope $05B1,X step $05B3,X, scaled by $05AF,X, added to or subtracted from the period $0591/$0594
    LDA SndPitchEnvelope,X      ; 8A8F
    ASL A                       ; 8A92
    TAY                         ; 8A93
    LDA B175_94F7,Y             ; 8A94
    STA SndPtr                  ; 8A97
    INY                         ; 8A99
    LDA B175_94F7,Y             ; 8A9A
    STA SndPtr+1                ; 8A9D
    LDA SndPitchEnvStep,X       ; 8A9F
    TAY                         ; 8AA2
    LDA (SndPtr),Y              ; 8AA3
    CMP #$FB                    ; 8AA5
    BCS B175_8B1B               ; 8AA7
    CMP #$10                    ; 8AA9
    BCC B175_8AB4               ; 8AAB
    LSR A                       ; 8AAD
    LSR A                       ; 8AAE
    LSR A                       ; 8AAF
    LSR A                       ; 8AB0
    STA SndPitchEnvDelay,X      ; 8AB1
B175_8AB4:
    INC SndPitchEnvStep,X       ; 8AB4
    LDA (SndPtr),Y              ; 8AB7
    AND #$0F                    ; 8AB9
    STA SndPtr                  ; 8ABB
    CMP #$08                    ; 8ABD
    BCS B175_8AC8               ; 8ABF
    JSR ScalePitchStep          ; 8AC1
    JSR AddPitchStep            ; 8AC4
    RTS                         ; 8AC7
B175_8AC8:
    LDA #$10                    ; 8AC8
    SEC                         ; 8ACA
    SBC SndPtr                  ; 8ACB
    STA SndPtr                  ; 8ACD
    JSR ScalePitchStep          ; 8ACF
    JSR SubtractPitchStep       ; 8AD2
    RTS                         ; 8AD5
ScalePitchStep:
; $F2 times $05AF,X
    LDA SndPitchEnvScale,X      ; 8AD6
    TAX                         ; 8AD9
    LDA SndPtr                  ; 8ADA
B175_8ADC:
    DEX                         ; 8ADC
    BEQ B175_8AE5               ; 8ADD
    CLC                         ; 8ADF
    ADC SndPtr                  ; 8AE0
    JMP B175_8ADC               ; 8AE2
B175_8AE5:
    LDX SndCurChannel           ; 8AE5
    STA SndPtr                  ; 8AE8
    RTS                         ; 8AEA
AddPitchStep:
; $FC/$FD = period $0591/$0594,X + A
    CLC                         ; 8AEB
    ADC SndNotePeriodLo,X       ; 8AEC
    STA SndPeriod               ; 8AEF
    BCC B175_8AFB               ; 8AF1
    LDA SndNotePeriodHi,X       ; 8AF3
    STA SndPeriod+1             ; 8AF6
    INC SndPeriod+1             ; 8AF8
    RTS                         ; 8AFA
B175_8AFB:
    LDA SndNotePeriodHi,X       ; 8AFB
    STA SndPeriod+1             ; 8AFE
    RTS                         ; 8B00
SubtractPitchStep:
; $FC/$FD = period $0591/$0594,X - $F2
    LDA SndNotePeriodLo,X       ; 8B01
    SEC                         ; 8B04
    SBC SndPtr                  ; 8B05
    BCS B175_8B13               ; 8B07
    STA SndPeriod               ; 8B09
    LDA SndNotePeriodHi,X       ; 8B0B
    STA SndPeriod+1             ; 8B0E
    DEC SndPeriod+1             ; 8B10
    RTS                         ; 8B12
B175_8B13:
    STA SndPeriod               ; 8B13
    LDA SndNotePeriodHi,X       ; 8B15
    STA SndPeriod+1             ; 8B18
    RTS                         ; 8B1A
B175_8B1B:
    CMP #$FE                    ; 8B1B
    BEQ B175_8B2D               ; 8B1D
    BCS B175_8B52               ; 8B1F
    INC SndPitchEnvStep,X       ; 8B21
    LDA SndPitchEnvStep,X       ; 8B24
    STA SndPitchEnvLoopStep,X   ; 8B27
    JMP UpdatePitchEnvelope     ; 8B2A
B175_8B2D:
    INY                         ; 8B2D
    INC SndPitchEnvLoopCount,X  ; 8B2E
    LDA (SndPtr),Y              ; 8B31
    CMP SndPitchEnvLoopCount,X  ; 8B33
    BNE B175_8B49               ; 8B36
    LDA #$00                    ; 8B38
    STA SndPitchEnvLoopCount,X  ; 8B3A
    STA SndPitchEnvLoopStep,X   ; 8B3D
    INC SndPitchEnvStep,X       ; 8B40
    INC SndPitchEnvStep,X       ; 8B43
    JMP UpdatePitchEnvelope     ; 8B46
B175_8B49:
    LDA SndPitchEnvLoopStep,X   ; 8B49
    STA SndPitchEnvStep,X       ; 8B4C
    JMP UpdatePitchEnvelope     ; 8B4F
B175_8B52:
    LDA #$FF                    ; 8B52
    STA SndPitchEnvDelay,X      ; 8B54
    RTS                         ; 8B57
ReadChannelCommand:
; dispatches the command byte at ($F0),Y: notes, $C0-$F0 commands through a pointer table, flow commands
    LSR A                       ; 8B58
    BCC ParseCommandsFormat0    ; 8B59
    JMP ParseCommandsFormat1    ; 8B5B
ParseCommandsFormat0:
; sound driver: channel data with flag bit 0 clear: $C0-$FF commands through a jump table, other bytes are notes (StartNote); channel 3 has its own $Dx/$Ex/$Fx set
    LDA SndCurChannel           ; 8B5E
    CMP #$03                    ; 8B61
    BEQ B175_8B8B               ; 8B63
    LDA (SndStreamPtr),Y        ; 8B65
    AND #$F0                    ; 8B67
    CMP #$C0                    ; 8B69
    BCS B175_8B70               ; 8B6B
    JMP StartChannelNote        ; 8B6D
B175_8B70:
    AND #$30                    ; 8B70
    LSR A                       ; 8B72
    LSR A                       ; 8B73
    LSR A                       ; 8B74
    TAX                         ; 8B75
    LDA B175_9493,X             ; 8B76
    STA SndPtr                  ; 8B79
    INX                         ; 8B7B
    LDA B175_9493,X             ; 8B7C
    STA SndPtr+1                ; 8B7F
    LDX SndCurChannel           ; 8B81
    LDA (SndStreamPtr),Y        ; 8B84
    AND #$0F                    ; 8B86
    JMP (SndPtr)                ; 8B88
B175_8B8B:
    LDA (SndStreamPtr),Y        ; 8B8B
    AND #$F0                    ; 8B8D
    CMP #$F0                    ; 8B8F
    BNE B175_8BA1               ; 8B91
    LDA (SndStreamPtr),Y        ; 8B93
    AND #$0F                    ; 8B95
    CMP #$0B                    ; 8B97
    BCS B175_8B9E               ; 8B99
    JMP SetNoteLength           ; 8B9B
B175_8B9E:
    JMP RunChannelFlowCommand   ; 8B9E
B175_8BA1:
    CMP #$E0                    ; 8BA1
    BEQ B175_8BE7               ; 8BA3
    CMP #$D0                    ; 8BA5
    BEQ B175_8BAC               ; 8BA7
    JMP SetNoteLength           ; 8BA9
B175_8BAC:
    LDA (SndStreamPtr),Y        ; 8BAC
    AND #$0F                    ; 8BAE
    STA SndChanTempo,X          ; 8BB0
    LDA SndChanFlags,X          ; 8BB3
    AND #$7F                    ; 8BB6
    STA SndChanFlags,X          ; 8BB8
    INY                         ; 8BBB
    JMP B175_8B8B               ; 8BBC
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; 8BBF
    LSR A                       ; 8BC1
    LSR A                       ; 8BC2
    LSR A                       ; 8BC3
    LSR A                       ; 8BC4
    CMP #$0F                    ; 8BC5
    BNE B175_8BCF               ; 8BC7
    LDA #$0F                    ; 8BC9
    STA SND_CHN                 ; 8BCB
    RTS                         ; 8BCE
B175_8BCF:
    CMP #$0C                    ; 8BCF
    BNE B175_8BD4               ; 8BD1
    RTS                         ; 8BD3
B175_8BD4:
    TAX                         ; 8BD4
    LDA SndChanFlags+3          ; 8BD5
    BMI B175_8C12               ; 8BD8
    LDA B175_946D,X             ; 8BDA
    LDX SndCurChannel           ; 8BDD
    CMP #$37                    ; 8BE0
    BCS PlayDmcSample           ; 8BE2
    JMP PlayDrumSound           ; 8BE4
B175_8BE7:
    LDA SndChanFlags,X          ; 8BE7
    ORA #$80                    ; 8BEA
    STA SndChanFlags,X          ; 8BEC
    LDA (SndStreamPtr),Y        ; 8BEF
    AND #$0F                    ; 8BF1
    CMP #$04                    ; 8BF3
    BNE B175_8C00               ; 8BF5
    LDA #$03                    ; 8BF7
    STA SndDrumKitOffset        ; 8BF9
B175_8BFC:
    INY                         ; 8BFC
    JMP B175_8B8B               ; 8BFD
B175_8C00:
    CMP #$03                    ; 8C00
    BNE B175_8C09               ; 8C02
    LDA #$0F                    ; 8C04
    STA SndDrumKitOffset        ; 8C06
B175_8C09:
    BNE B175_8BFC               ; 8C09
    LDA #$1B                    ; 8C0B
    STA SndDrumKitOffset        ; 8C0D
    BNE B175_8BFC               ; 8C10
B175_8C12:
    TXA                         ; 8C12
    CLC                         ; 8C13
    ADC SndDrumKitOffset        ; 8C14
    BNE B175_8C22               ; 8C17
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 8C19
    SBC #$35                    ; 8C1A
    STA SndCurSound             ; 8C1C
    LDA SndCurSound             ; 8C1F
B175_8C22:
    ASL A                       ; 8C22
    ASL A                       ; 8C23
    TAX                         ; 8C24
    LDA #$0F                    ; 8C25
    STA SND_CHN                 ; 8C27
    LDA B175_96C1,X             ; 8C2A
    STA DMC_FREQ                ; 8C2D
    LDA B175_96C2,X             ; 8C30
    STA DMC_RAW                 ; 8C33
    LDA B175_96C3,X             ; 8C36
    STA DMC_START               ; 8C39
    LDA B175_96C4,X             ; 8C3C
    STA DMC_LEN                 ; 8C3F
    LDA #$1F                    ; 8C42
    STA SND_CHN                 ; 8C44
    LDX #$03                    ; 8C47
    RTS                         ; 8C49
ParseCommandsFormat1:
; sound driver: channel data with flag bit 0 set: $F0-$FA note lengths, $FB-$FF RunStreamControl, high nibble 0 sets length/duty/sweep, other bytes notes
    LDA (SndStreamPtr),Y        ; 8C4A
    CMP #$E6                    ; 8C4C
    BCS B175_8C53               ; 8C4E
    JMP B175_8C68               ; 8C50
B175_8C53:
    CMP #$F0                    ; 8C53
    BCC B175_8C64               ; 8C55
    AND #$0F                    ; 8C57
    CMP #$0B                    ; 8C59
    BCC B175_8C60               ; 8C5B
    JMP RunChannelFlowCommand   ; 8C5D
B175_8C60:
    LDA (SndStreamPtr),Y        ; 8C60
    BNE B175_8C68               ; 8C62
B175_8C64:
    CPX #$05                    ; 8C64
    BEQ B175_8C68               ; 8C66
B175_8C68:
    AND #$F0                    ; 8C68
    CMP #$00                    ; 8C6A
    BNE B175_8CE1               ; 8C6C
    LDA (SndStreamPtr),Y        ; 8C6E
    AND #$0F                    ; 8C70
    BNE B175_8C77               ; 8C72
    JMP B175_8CE1               ; 8C74
B175_8C77:
    STA SndChanTempo,X          ; 8C77
    LDA SndChanFlags,X          ; 8C7A
    AND #$F9                    ; 8C7D
    STA SndChanFlags,X          ; 8C7F
    INY                         ; 8C82
    LDA (SndStreamPtr),Y        ; 8C83
    CPX #$02                    ; 8C85
    BEQ B175_8CCF               ; 8C87
    CPX #$05                    ; 8C89
    BNE B175_8C95               ; 8C8B
    LDA #$30                    ; 8C8D
    STA SndChanDuty,X           ; 8C8F
    JMP B175_8CD9               ; 8C92
B175_8C95:
    STA SndChanDuty,X           ; 8C95
    INY                         ; 8C98
    LDA (SndStreamPtr),Y        ; 8C99
    CMP #$88                    ; 8C9B
    BEQ B175_8CC2               ; 8C9D
    LDA SndChanFlags,X          ; 8C9F
    ORA #$80                    ; 8CA2
    STA SndChanFlags,X          ; 8CA4
    LDA (SndStreamPtr),Y        ; 8CA7
B175_8CA9:
    CPX #$04                    ; 8CA9
    BNE B175_8CB0               ; 8CAB
    STA SndSweepCh4             ; 8CAD
B175_8CB0:
    JSR GetChannelApuOffset     ; 8CB0
    BCS B175_8CBB               ; 8CB3
    STA SQ1_SWEEP,X             ; 8CB5
    JSR ApuWriteDelay           ; 8CB8
B175_8CBB:
    LDX SndCurChannel           ; 8CBB
    INY                         ; 8CBE
B175_8CBF:
    JMP ParseCommandsFormat1    ; 8CBF
B175_8CC2:
    LDA SndChanFlags,X          ; 8CC2
    AND #$7F                    ; 8CC5
    STA SndChanFlags,X          ; 8CC7
    LDA #$7F                    ; 8CCA
    JMP B175_8CA9               ; 8CCC
B175_8CCF:
    STA TRI_LINEAR              ; 8CCF
    JSR ApuWriteDelay           ; 8CD2
    INY                         ; 8CD5
    JMP ParseCommandsFormat1    ; 8CD6
B175_8CD9:
    CMP #$00                    ; 8CD9
    BNE B175_8CBF               ; 8CDB
    INY                         ; 8CDD
    JMP ParseCommandsFormat1    ; 8CDE
B175_8CE1:
    CPX #$05                    ; 8CE1
    BNE B175_8CEC               ; 8CE3
    LDA (SndStreamPtr),Y        ; 8CE5
    CMP #$10                    ; 8CE7
    BNE B175_8CEC               ; 8CE9
    INY                         ; 8CEB
B175_8CEC:
    LDA SndChanTempo,X          ; 8CEC
    STA SndNoteTimer,X          ; 8CEF
    LDA (SndStreamPtr),Y        ; 8CF2
    CPX #$02                    ; 8CF4
    BEQ B175_8D1B               ; 8CF6
    LSR A                       ; 8CF8
    LSR A                       ; 8CF9
    LSR A                       ; 8CFA
    LSR A                       ; 8CFB
    STA SndNoteLevel,X          ; 8CFC
    CPX #$05                    ; 8CFF
    BEQ B175_8D0D               ; 8D01
    LDA SndChanDuty,X           ; 8D03
    AND #$10                    ; 8D06
    BEQ B175_8D37               ; 8D08
    LDA SndNoteLevel,X          ; 8D0A
B175_8D0D:
    ORA SndChanDuty,X           ; 8D0D
B175_8D10:
    JSR GetChannelApuOffset     ; 8D10
    BCS B175_8D1B               ; 8D13
    STA SQ1_VOL,X               ; 8D15
    JSR ApuWriteDelay           ; 8D18
B175_8D1B:
    LDX SndCurChannel           ; 8D1B
    LDA (SndStreamPtr),Y        ; 8D1E
    AND #$0F                    ; 8D20
    CPX #$05                    ; 8D22
    BEQ B175_8D2F               ; 8D24
    STA SndPeriod+1             ; 8D26
    LDA (SndStreamPtr),Y        ; 8D28
    BEQ B175_8D2F               ; 8D2A
    INY                         ; 8D2C
    LDA (SndStreamPtr),Y        ; 8D2D
B175_8D2F:
    STA SndPeriod               ; 8D2F
    JSR WriteChannelPeriod      ; 8D31
    JMP SaveChannelPointer      ; 8D34
B175_8D37:
    LDA SndChanDuty,X           ; 8D37
    JMP B175_8D10               ; 8D3A
StartTriangleNote:
; triangle linear counter from $0563 and the command's low nibble
    LDA (SndStreamPtr),Y        ; 8D3D
    AND #$0F                    ; 8D3F
    TAX                         ; 8D41
    INX                         ; 8D42
    LDA #$00                    ; 8D43
    STA SndTriangleTick         ; 8D45
    LDA SndNoteLevel+2          ; 8D48
    STA SndPtr                  ; 8D4B
    BEQ B175_8D66               ; 8D4D
    CMP #$80                    ; 8D4F
    BCS B175_8D7D               ; 8D51
    INC SndPtr                  ; 8D53
    LDA SndPtr                  ; 8D55
B175_8D57:
    DEX                         ; 8D57
    BEQ B175_8D62               ; 8D58
    CLC                         ; 8D5A
    ADC SndPtr                  ; 8D5B
    BCS B175_8D66               ; 8D5D
    JMP B175_8D57               ; 8D5F
B175_8D62:
    CMP #$80                    ; 8D62
    BCC B175_8D68               ; 8D64
B175_8D66:
    LDA #$90                    ; 8D66
B175_8D68:
    STA TRI_LINEAR              ; 8D68
    JSR ApuWriteDelay           ; 8D6B
    STA SndTriLinear            ; 8D6E
    LDX SndCurChannel           ; 8D71
    LDA SndChanMode,X           ; 8D74
    BPL B175_8D7A               ; 8D77
    RTS                         ; 8D79
B175_8D7A:
    JMP SetNotePeriod           ; 8D7A
B175_8D7D:
    SEC                         ; 8D7D
    SBC #$80                    ; 8D7E
    JMP B175_8D68               ; 8D80
B175_8D83:
    LDA #$01                    ; 8D83
    STA SndVolEnvDelay,X        ; 8D85
    LDA SndNoteLevel,X          ; 8D88
    JSR WriteChannelVolume      ; 8D8B
    LDA SndVolEnvelope,X        ; 8D8E
    AND #$0F                    ; 8D91
    STA SndVolEnvStep,X         ; 8D93
    LDA SndChanFlags,X          ; 8D96
    AND #$BB                    ; 8D99
    ORA #$02                    ; 8D9B
    STA SndChanFlags,X          ; 8D9D
    LDA SndChanMode,X           ; 8DA0
    AND #$DF                    ; 8DA3
    STA SndChanMode,X           ; 8DA5
    JMP SetNotePeriod           ; 8DA8
SetAltDutyFlagFromBit0:
; sound driver: clears bit 5 of the channel's mode byte and sets it again when bit 0 of its release setting is set
    LDA SndChanMode,X           ; 8DAB
    AND #$DF                    ; 8DAE
    STA SndChanMode,X           ; 8DB0
    LDA SndAltDuty,X            ; 8DB3
    LSR A                       ; 8DB6
    BCC B175_8DC1               ; 8DB7
    LDA SndChanMode,X           ; 8DB9
    ORA #$20                    ; 8DBC
    STA SndChanMode,X           ; 8DBE
B175_8DC1:
    RTS                         ; 8DC1
B175_8DC2:
    AND #$7F                    ; 8DC2
    STA SndScratch              ; 8DC4
    TXA                         ; 8DC6
    SEC                         ; 8DC7
    SBC SndScratch              ; 8DC8
    BCS B175_8E34               ; 8DCA
    SEC                         ; 8DCC
    SBC #$E8                    ; 8DCD
    TAX                         ; 8DCF
    LDA B175_949B,X             ; 8DD0
    STA SndPeriod               ; 8DD3
    INX                         ; 8DD5
    LDA B175_949B,X             ; 8DD6
    STA SndPeriod+1             ; 8DD9
    JMP B175_8E40               ; 8DDB
StartChannelNote:
; note command: length, envelopes, then SetNotePeriod
    JSR SetNoteLength           ; 8DDE
    CPX #$02                    ; 8DE1
    BNE B175_8DE8               ; 8DE3
    JMP StartTriangleNote       ; 8DE5
B175_8DE8:
    JSR SetAltDutyFlagFromBit0  ; 8DE8
    LDA SndVolEnvelope,X        ; 8DEB
    BMI B175_8D83               ; 8DEE
    LDA #$00                    ; 8DF0
    STA SndVolumeDrop,X         ; 8DF2
    STA SndVolEnvStep,X         ; 8DF5
    STA SndVolEnvLoopStep,X     ; 8DF8
    STA SndVolEnvLoopCount,X    ; 8DFB
    STA SndVolEnvDelay,X        ; 8DFE
    INC SndVolEnvDelay,X        ; 8E01
    STY SndScratch              ; 8E04
    JSR UpdateVolumeEnvelope    ; 8E06
    LDY SndScratch              ; 8E09
    LDA SndChanFlags,X          ; 8E0B
    AND #$B9                    ; 8E0E
    STA SndChanFlags,X          ; 8E10
    LDA SndChanMode,X           ; 8E13
    AND #$DF                    ; 8E16
    STA SndChanMode,X           ; 8E18
SetNotePeriod:
; period from the note table (high nibble of the command, transposed by $058E,X, octave shift $058B,X) to $0591/$0594,X and the APU
    LDA (SndStreamPtr),Y        ; 8E1B
    AND #$F0                    ; 8E1D
    LSR A                       ; 8E1F
    LSR A                       ; 8E20
    LSR A                       ; 8E21
    TAX                         ; 8E22
    TYA                         ; 8E23
    PHA                         ; 8E24
    LDY SndCurChannel           ; 8E25
    LDA SndTranspose,Y          ; 8E28
    BEQ B175_8E35               ; 8E2B
    BMI B175_8DC2               ; 8E2D
    TXA                         ; 8E2F
    CLC                         ; 8E30
    ADC SndTranspose,Y          ; 8E31
B175_8E34:
    TAX                         ; 8E34
B175_8E35:
    LDA B175_94B3,X             ; 8E35
    STA SndPeriod               ; 8E38
    INX                         ; 8E3A
    LDA B175_94B3,X             ; 8E3B
    STA SndPeriod+1             ; 8E3E
B175_8E40:
    PLA                         ; 8E40
    TAY                         ; 8E41
    LDX SndCurChannel           ; 8E42
    LDA SndOctave,X             ; 8E45
    TAX                         ; 8E48
B175_8E49:
    CPX #$05                    ; 8E49
    BEQ B175_8E54               ; 8E4B
    LSR SndPeriod+1             ; 8E4D
    ROR SndPeriod               ; 8E4F
    INX                         ; 8E51
    BNE B175_8E49               ; 8E52
B175_8E54:
    LDX SndCurChannel           ; 8E54
    LDA SndPeriod               ; 8E57
    STA SndNotePeriodLo,X       ; 8E59
    LDA SndPeriod+1             ; 8E5C
    STA SndNotePeriodHi,X       ; 8E5E
    CPX #$02                    ; 8E61
    BEQ B175_8E80               ; 8E63
    LDA SndEchoMode,X           ; 8E65
    BMI B175_8E6D               ; 8E68
    JSR StorePeriodHistory      ; 8E6A
B175_8E6D:
    LDA SndChanMode,X           ; 8E6D
    AND #$10                    ; 8E70
    BEQ B175_8E80               ; 8E72
    LDA SndPitchEnvDelaySet,X   ; 8E74
    BNE B175_8E80               ; 8E77
    TYA                         ; 8E79
    PHA                         ; 8E7A
    JSR UpdatePitchEnvelope     ; 8E7B
    PLA                         ; 8E7E
    TAY                         ; 8E7F
B175_8E80:
    JSR WriteChannelPeriod      ; 8E80
    JMP SaveChannelPointer      ; 8E83
WriteChannelPeriod:
; $FC/$FD to SQ1_LO/SQ1_HI+X (high byte cached in $0555,X)
    CPX #$05                    ; 8E86
    BEQ WriteChannelPeriodRegs  ; 8E88
    JSR ApplyPeriodOffset       ; 8E8A
    CPX #$02                    ; 8E8D
    BEQ WriteChannelPeriodRegs  ; 8E8F
    LDA SndChanMode,X           ; 8E91
    AND #$10                    ; 8E94
    BEQ B175_8EA0               ; 8E96
    LDA SndPitchEnvDelay,X      ; 8E98
    CMP #$FF                    ; 8E9B
    BNE B175_8EA0               ; 8E9D
    RTS                         ; 8E9F
B175_8EA0:
    LDA SndPeriod+1             ; 8EA0
    CMP SndPeriodHiLast,X       ; 8EA2
    BNE B175_8EB9               ; 8EA5
    LDA SndChanFlags,X          ; 8EA7
    AND #$81                    ; 8EAA
    CMP #$81                    ; 8EAC
    BEQ WriteChannelPeriodRegs  ; 8EAE
    LDA SndChanDuty,X           ; 8EB0
    AND #$10                    ; 8EB3
    BNE B175_8EC9               ; 8EB5
WriteChannelPeriodRegs:
; sound driver: the second half of WriteChannelPeriod without the offset and the unchanged-high-byte test; also called with a period from the period history
    LDA SndPeriod+1             ; 8EB7
B175_8EB9:
    STA SndPeriodHiLast,X       ; 8EB9
    ORA #$08                    ; 8EBC
    JSR GetChannelApuOffset     ; 8EBE
    BCS B175_8EC9               ; 8EC1
    STA SQ1_HI,X                ; 8EC3
    JSR ApuWriteDelay           ; 8EC6
B175_8EC9:
    LDA SndPeriod               ; 8EC9
    LDX SndCurChannel           ; 8ECB
    CPX #$02                    ; 8ECE
    BCS B175_8ED5               ; 8ED0
    STA SndPeriodLoLast,X       ; 8ED2
B175_8ED5:
    JSR GetChannelApuOffset     ; 8ED5
    BCS B175_8EE0               ; 8ED8
    STA SQ1_LO,X                ; 8EDA
    JSR ApuWriteDelay           ; 8EDD
B175_8EE0:
    LDX SndCurChannel           ; 8EE0
    RTS                         ; 8EE3
StorePeriodHistory:
; $FC/$FD into a 4-entry ring at $05C1/$05C9 (index $05BD,X)
    STY SndPtr                  ; 8EE4
    LDA SndPeriodHistIndex,X    ; 8EE6
    CPX #$01                    ; 8EE9
    BNE B175_8EEF               ; 8EEB
    ORA #$04                    ; 8EED
B175_8EEF:
    TAY                         ; 8EEF
    LDA SndPeriod+1             ; 8EF0
    STA SndPeriodHistHi,Y       ; 8EF2
    LDA SndPeriod               ; 8EF5
    STA SndPeriodHistLo,Y       ; 8EF7
    LDA SndEchoMode,X           ; 8EFA
    AND #$40                    ; 8EFD
    BEQ B175_8F1C               ; 8EFF
    LDA SndEchoMode,X           ; 8F01
    AND #$BF                    ; 8F04
    STA SndEchoMode,X           ; 8F06
    LDA #$03                    ; 8F09
    STA SndScratch              ; 8F0B
B175_8F0D:
    INY                         ; 8F0D
    LDA SndPeriod+1             ; 8F0E
    STA SndPeriodHistHi,Y       ; 8F10
    LDA SndPeriod               ; 8F13
    STA SndPeriodHistLo,Y       ; 8F15
    DEC SndScratch              ; 8F18
    BNE B175_8F0D               ; 8F1A
B175_8F1C:
    LDY SndPtr                  ; 8F1C
    INC SndPeriodHistIndex,X    ; 8F1E
    LDA SndPeriodHistIndex,X    ; 8F21
    AND #$03                    ; 8F24
    STA SndPeriodHistIndex,X    ; 8F26
    RTS                         ; 8F29
ApplyPeriodOffset:
; adds the channel's signed offset $0586,X to the period $FC/$FD
    LDA SndPeriodOffset,X       ; 8F2A
    STA SndPtr                  ; 8F2D
    BEQ B175_8F42               ; 8F2F
    BPL B175_8F43               ; 8F31
    AND #$7F                    ; 8F33
    STA SndPtr                  ; 8F35
    LDA SndPeriod               ; 8F37
    CLC                         ; 8F39
    ADC SndPtr                  ; 8F3A
    STA SndPeriod               ; 8F3C
    BCC B175_8F42               ; 8F3E
    INC SndPeriod+1             ; 8F40
B175_8F42:
    RTS                         ; 8F42
B175_8F43:
    LDA SndPeriod               ; 8F43
    SEC                         ; 8F45
    SBC SndPtr                  ; 8F46
    STA SndPeriod               ; 8F48
    BCS B175_8F4E               ; 8F4A
    DEC SndPeriod+1             ; 8F4C
B175_8F4E:
    RTS                         ; 8F4E
B175_8F4F:
    JSR SaveChannelPointer      ; 8F4F
    DEY                         ; 8F52
    JMP PlayDrumNote            ; 8F53
SetNoteLength:
; length $0501,X = $050D,X times the low nibble of the command; restarts the pitch envelope
    LDA (SndStreamPtr),Y        ; 8F56
    AND #$0F                    ; 8F58
SetNoteLengthA:
; SetNoteLength with the multiplier in A
    STA SndPtr                  ; 8F5A
    BEQ B175_8F6B               ; 8F5C
    LDA SndChanTempo,X          ; 8F5E
B175_8F61:
    CLC                         ; 8F61
    ADC SndChanTempo,X          ; 8F62
    DEC SndPtr                  ; 8F65
    BNE B175_8F61               ; 8F67
    BEQ B175_8F6E               ; 8F69
B175_8F6B:
    LDA SndChanTempo,X          ; 8F6B
B175_8F6E:
    STA SndNoteTimer,X          ; 8F6E
    CPX #$02                    ; 8F71
    BCS B175_8F90               ; 8F73
    LDA SndChanMode,X           ; 8F75
    AND #$10                    ; 8F78
    BEQ B175_8F90               ; 8F7A
    LDA SndPitchEnvDelaySet,X   ; 8F7C
    STA SndPitchEnvDelay,X      ; 8F7F
    INC SndPitchEnvDelay,X      ; 8F82
    LDA #$00                    ; 8F85
    STA SndPitchEnvStep,X       ; 8F87
    STA SndPitchEnvLoopCount,X  ; 8F8A
    STA SndPitchEnvLoopStep,X   ; 8F8D
B175_8F90:
    CPX #$02                    ; 8F90
    BEQ B175_8FA6               ; 8F92
    CPX #$03                    ; 8F94
    BEQ B175_8F4F               ; 8F96
    LDA SndReleaseFraction,X    ; 8F98
    JSR ScaleNoteLength         ; 8F9B
    STA SndReleaseTime,X        ; 8F9E
    LDA #$01                    ; 8FA1
    STA SndFadeTimer,X          ; 8FA3
B175_8FA6:
    RTS                         ; 8FA6
ScaleNoteLength:
; length $0501,X times the low nibble of A, divided by 16
    AND #$0F                    ; 8FA7
    STA SndPtr                  ; 8FA9
    LDA #$00                    ; 8FAB
    STA SndScratch              ; 8FAD
    STA SndScratch+1            ; 8FAF
B175_8FB1:
    DEC SndPtr                  ; 8FB1
    BMI B175_8FC3               ; 8FB3
    CLC                         ; 8FB5
    LDA SndNoteTimer,X          ; 8FB6
    ADC SndScratch              ; 8FB9
    STA SndScratch              ; 8FBB
    BCC B175_8FB1               ; 8FBD
    INC SndScratch+1            ; 8FBF
    BNE B175_8FB1               ; 8FC1
B175_8FC3:
    ASL A                       ; 8FC3
    ROL SndScratch+1            ; 8FC4
    ASL A                       ; 8FC6
    ROL SndScratch+1            ; 8FC7
    ASL A                       ; 8FC9
    ROL SndScratch+1            ; 8FCA
    ASL A                       ; 8FCC
    ROL SndScratch+1            ; 8FCD
    LDA SndScratch+1            ; 8FCF
    RTS                         ; 8FD1
GetChannelApuOffset:
; X = channel -> APU register offset (table: 0,4,8,$C,0,$C); carry set (skip the write) for channel 0 while channel 4 ($050B) plays
    PHA                         ; 8FD2
    CPX #$00                    ; 8FD3
    BEQ B175_8FDE               ; 8FD5
B175_8FD7:
    CLC                         ; 8FD7
B175_8FD8:
    LDA B175_9479,X             ; 8FD8
    TAX                         ; 8FDB
    PLA                         ; 8FDC
    RTS                         ; 8FDD
B175_8FDE:
    LDA SndChanSound+4          ; 8FDE
    BEQ B175_8FD7               ; 8FE1
    SEC                         ; 8FE3
    BNE B175_8FD8               ; 8FE4
B175_8FE6:
    JSR SetNoteLengthA          ; 8FE6
    LDA #$00                    ; 8FE9
    CPX #$02                    ; 8FEB
    BNE B175_8FF5               ; 8FED
    JSR SilenceTriangle         ; 8FEF
    JMP B175_9002               ; 8FF2
B175_8FF5:
    LDA #$30                    ; 8FF5
    JSR GetChannelApuOffset     ; 8FF7
    BCS B175_9002               ; 8FFA
    STA SQ1_VOL,X               ; 8FFC
    JSR ApuWriteDelay           ; 8FFF
B175_9002:
    LDX SndCurChannel           ; 9002
    LDA SndChanFlags,X          ; 9005
    ORA #$40                    ; 9008
    STA SndChanFlags,X          ; 900A
    JMP SaveChannelPointer      ; 900D
B175_9010:
; data region $2EB010-$2EB0A4 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $8B70, reached by BEQ fall-through at $9259
    STA SndChanTempo,X          ; 9010
    INY                         ; 9013
    LDA (SndStreamPtr),Y        ; 9014
    CPX #$02                    ; 9016
    BEQ B175_906F               ; 9018
    AND #$F0                    ; 901A
    STA SndChanDuty,X           ; 901C
    LDA (SndStreamPtr),Y        ; 901F
    AND #$0F                    ; 9021
    STA SndNoteLevel,X          ; 9023
    INY                         ; 9026
    LDA (SndStreamPtr),Y        ; 9027
    AND #$40                    ; 9029
    BNE B175_9032               ; 902B
    LDA (SndStreamPtr),Y        ; 902D
    JMP B175_903E               ; 902F
B175_9032:
    LDA SndChanMode,X           ; 9032
    ORA #$80                    ; 9035
    STA SndChanMode,X           ; 9037
    LDA (SndStreamPtr),Y        ; 903A
    AND #$BF                    ; 903C
B175_903E:
    STA SndVolEnvelope,X        ; 903E
    BPL B175_9047               ; 9041
    LDA #$00                    ; 9043
    BEQ B175_904A               ; 9045
B175_9047:
    LDA SndNoteLevel,X          ; 9047
B175_904A:
    STA SndVolumeLimit,X        ; 904A
    INY                         ; 904D
B175_904E:
    LDA (SndStreamPtr),Y        ; 904E
    AND #$0F                    ; 9050
    STA SndReleaseFraction,X    ; 9052
    LDA (SndStreamPtr),Y        ; 9055
    LSR A                       ; 9057
    LSR A                       ; 9058
    LSR A                       ; 9059
    LSR A                       ; 905A
    STA SndFadeRate,X           ; 905B
    LDA SndFadeRate,X           ; 905E
    BNE B175_9068               ; 9061
    LDA #$01                    ; 9063
    STA SndFadeRate,X           ; 9065
B175_9068:
    STA SndFadeTimer,X          ; 9068
    INY                         ; 906B
    JMP ParseCommandsFormat0    ; 906C
B175_906F:
    STA SndNoteLevel+2          ; 906F
    INY                         ; 9072
    JMP ParseCommandsFormat0    ; 9073
B175_9076:
    STA SndPtr                  ; 9076
    LDA SndChanMode,X           ; 9078
    AND #$7F                    ; 907B
    STA SndChanMode,X           ; 907D
    LDA SndPtr                  ; 9080
    CMP #$06                    ; 9082
    BCS B175_908D               ; 9084
    STA SndOctave,X             ; 9086
    INY                         ; 9089
    JMP ParseCommandsFormat0    ; 908A
B175_908D:
    AND #$0F                    ; 908D
    SEC                         ; 908F
    SBC #$06                    ; 9090
    ASL A                       ; 9092
    TAX                         ; 9093
    LDA B175_90A5,X             ; 9094
    STA SndPtr                  ; 9097
    INX                         ; 9099
    LDA B175_90A5,X             ; 909A
    STA SndPtr+1                ; 909D
    LDX SndCurChannel           ; 909F
    JMP (SndPtr)                ; 90A2
B175_90A5:
; data region $2EB0A5-$2EB0B8 (table): sound command jump table: 10 words, index (command & $0F) - 6 for $E6-$EF (code at $908D)
    .addr B175_90B9             ; 90A5
    .addr B175_90D0             ; 90A7
    .addr B175_90E2             ; 90A9
    .addr B175_90E6             ; 90AB
    .addr B175_9118             ; 90AD
    .addr B175_912B             ; 90AF
    .addr B175_917B             ; 90B1
    .addr B175_91AB             ; 90B3
    .addr B175_91B8             ; 90B5
    .addr B175_91AB             ; 90B7
B175_90B9:
; data region $2EB0B9-$2EB1C6 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $908D, reached by BEQ fall-through at $9259
    INY                         ; 90B9
    LDA (SndStreamPtr),Y        ; 90BA
    STA SndChanTempo,X          ; 90BC
    LDA SndChanMode,X           ; 90BF
    BPL B175_90CC               ; 90C2
    LDA SndChanTempo,X          ; 90C4
    AND #$0F                    ; 90C7
    STA SndChanTempo,X          ; 90C9
B175_90CC:
    INY                         ; 90CC
    JMP ParseCommandsFormat0    ; 90CD
B175_90D0:
    INY                         ; 90D0
    LDA (SndStreamPtr),Y        ; 90D1
    STA SndVolEnvelope,X        ; 90D3
    LDA SndChanMode,X           ; 90D6
    AND #$7F                    ; 90D9
    STA SndChanMode,X           ; 90DB
    INY                         ; 90DE
    JMP ParseCommandsFormat0    ; 90DF
B175_90E2:
    INY                         ; 90E2
    JMP B175_904E               ; 90E3
B175_90E6:
    INY                         ; 90E6
    LDA (SndStreamPtr),Y        ; 90E7
    BEQ B175_9100               ; 90E9
    AND #$0F                    ; 90EB
    BEQ B175_9110               ; 90ED
    LDA (SndStreamPtr),Y        ; 90EF
    STA SndAltDuty,X            ; 90F1
    LDA SndChanMode,X           ; 90F4
    ORA #$20                    ; 90F7
    STA SndChanMode,X           ; 90F9
B175_90FC:
    INY                         ; 90FC
    JMP ParseCommandsFormat0    ; 90FD
B175_9100:
    LDA SndChanMode,X           ; 9100
    AND #$DF                    ; 9103
    STA SndChanMode,X           ; 9105
    LDA #$00                    ; 9108
    STA SndAltDuty,X            ; 910A
    JMP B175_90FC               ; 910D
B175_9110:
    LDA (SndStreamPtr),Y        ; 9110
    STA SndChanDuty,X           ; 9112
    JMP B175_90FC               ; 9115
B175_9118:
    INY                         ; 9118
    LDA (SndStreamPtr),Y        ; 9119
    BMI B175_9125               ; 911B
    ASL A                       ; 911D
B175_911E:
    STA SndTranspose,X          ; 911E
    INY                         ; 9121
    JMP ParseCommandsFormat0    ; 9122
B175_9125:
    ASL A                       ; 9125
    ORA #$80                    ; 9126
    JMP B175_911E               ; 9128
B175_912B:
    INY                         ; 912B
    LDA (SndStreamPtr),Y        ; 912C
    BEQ B175_916F               ; 912E
    SEC                         ; 9130
    SBC #$50                    ; 9131
    STA SndPitchEnvelope,X      ; 9133
    LDA SndChanMode,X           ; 9136
    ORA #$10                    ; 9139
    STA SndChanMode,X           ; 913B
    INY                         ; 913E
    LDA (SndStreamPtr),Y        ; 913F
    AND #$F0                    ; 9141
    LSR A                       ; 9143
    LSR A                       ; 9144
    LSR A                       ; 9145
    LSR A                       ; 9146
    CMP #$00                    ; 9147
    BEQ B175_9161               ; 9149
    STA SndPtr                  ; 914B
    DEC SndPtr                  ; 914D
    BEQ B175_915E               ; 914F
    LDA SndChanTempo,X          ; 9151
    CLC                         ; 9154
B175_9155:
    ADC SndChanTempo,X          ; 9155
    DEC SndPtr                  ; 9158
    BNE B175_9155               ; 915A
    BEQ B175_9161               ; 915C
B175_915E:
    LDA SndChanTempo,X          ; 915E
B175_9161:
    STA SndPitchEnvDelaySet,X   ; 9161
    LDA (SndStreamPtr),Y        ; 9164
    AND #$0F                    ; 9166
    STA SndPitchEnvScale,X      ; 9168
    INY                         ; 916B
    JMP ParseCommandsFormat0    ; 916C
B175_916F:
    LDA SndChanMode,X           ; 916F
    AND #$EF                    ; 9172
    STA SndChanMode,X           ; 9174
    INY                         ; 9177
    JMP ParseCommandsFormat0    ; 9178
B175_917B:
    INY                         ; 917B
    LDA SndChanMode,X           ; 917C
    BPL B175_9189               ; 917F
    LDA (SndStreamPtr),Y        ; 9181
    AND #$0F                    ; 9183
    BEQ B175_91A4               ; 9185
    BNE B175_918D               ; 9187
B175_9189:
    LDA (SndStreamPtr),Y        ; 9189
    BEQ B175_91A4               ; 918B
B175_918D:
    CMP #$04                    ; 918D
    BCC B175_9196               ; 918F
    SEC                         ; 9191
    SBC #$03                    ; 9192
    ORA #$10                    ; 9194
B175_9196:
    ORA #$40                    ; 9196
    STA SndEchoMode,X           ; 9198
    LDA #$00                    ; 919B
    STA SndPeriodHistIndex,X    ; 919D
B175_91A0:
    INY                         ; 91A0
    JMP ParseCommandsFormat0    ; 91A1
B175_91A4:
    LDA #$80                    ; 91A4
    STA SndEchoMode,X           ; 91A6
    BNE B175_91A0               ; 91A9
B175_91AB:
    INY                         ; 91AB
    LDA (SndStreamPtr),Y        ; 91AC
    STA SndPeriodOffset,X       ; 91AE
    LDA SndChanFlags,X          ; 91B1
    INY                         ; 91B4
    JMP ParseCommandsFormat0    ; 91B5
B175_91B8:
    INY                         ; 91B8
    LDA (SndStreamPtr),Y        ; 91B9
    STA SndFrameDivider         ; 91BB
    LDA #$00                    ; 91BE
    STA SndFrameDivCount        ; 91C0
    INY                         ; 91C3
    JMP ParseCommandsFormat0    ; 91C4
B175_91C7:
    LDA SndLoopStartLo,X        ; 91C7
    STA SndStreamLo,X           ; 91CA
    LDA SndLoopStartHi,X        ; 91CD
    STA SndStreamHi,X           ; 91D0
    JMP B175_9209               ; 91D3
B175_91D6:
    INY                         ; 91D6
    LDA (SndStreamPtr),Y        ; 91D7
    CMP #$FF                    ; 91D9
    BNE B175_91FF               ; 91DB
    INY                         ; 91DD
    LDA (SndStreamPtr),Y        ; 91DE
    STA SndStreamLo,X           ; 91E0
    STA SndPtr                  ; 91E3
    INY                         ; 91E5
    LDA (SndStreamPtr),Y        ; 91E6
    STA SndStreamHi,X           ; 91E8
    STA SndStreamPtr+1          ; 91EB
    LDA SndPtr                  ; 91ED
    STA SndStreamPtr            ; 91EF
    LDY #$00                    ; 91F1
B175_91F3:
    LDA SndChanFlags,X          ; 91F3
    LSR A                       ; 91F6
    BCS B175_91FC               ; 91F7
    JMP ParseCommandsFormat0    ; 91F9
B175_91FC:
    JMP ParseCommandsFormat1    ; 91FC
B175_91FF:
    INC SndLoopCount,X          ; 91FF
    CMP SndLoopCount,X          ; 9202
    BEQ B175_9217               ; 9205
    BCS B175_91C7               ; 9207
B175_9209:
    LDY #$00                    ; 9209
    LDA SndStreamLo,X           ; 920B
    STA SndStreamPtr            ; 920E
    LDA SndStreamHi,X           ; 9210
    STA SndStreamPtr+1          ; 9213
    BNE B175_91F3               ; 9215
B175_9217:
    LDA #$00                    ; 9217
    STA SndLoopCount,X          ; 9219
    LDA SndChanFlags,X          ; 921C
    AND #$F7                    ; 921F
    STA SndChanFlags,X          ; 9221
    INY                         ; 9224
    TYA                         ; 9225
    CLC                         ; 9226
    ADC SndStreamPtr            ; 9227
    STA SndStreamPtr            ; 9229
    LDA #$00                    ; 922B
    TAY                         ; 922D
    ADC SndStreamPtr+1          ; 922E
    STA SndStreamPtr+1          ; 9230
    LDA SndChanFlags,X          ; 9232
    LSR A                       ; 9235
    BCS B175_923B               ; 9236
    JMP ParseCommandsFormat0    ; 9238
B175_923B:
    LDA SndChanFlags,X          ; 923B
    AND #$FB                    ; 923E
    STA SndChanFlags,X          ; 9240
    JMP ParseCommandsFormat1    ; 9243
RunChannelFlowCommand:
; commands $FB-$FF: loop start/repeat, call/return, end
    CMP #$0E                    ; 9246
    BEQ B175_91D6               ; 9248
    BCC B175_924F               ; 924A
    JMP EndChannelSound         ; 924C
B175_924F:
    CMP #$0D                    ; 924F
    BEQ B175_928C               ; 9251
    CMP #$0C                    ; 9253
    BEQ B175_9280               ; 9255
    CMP #$0B                    ; 9257
    BEQ B175_9266               ; 9259
    LDA (SndStreamPtr),Y        ; 925B
    AND #$0F                    ; 925D
    STA SndVolumeLimit,X        ; 925F
    INY                         ; 9262
    JMP ParseCommandsFormat0    ; 9263
B175_9266:
    INY                         ; 9266
    TYA                         ; 9267
    CLC                         ; 9268
    ADC SndStreamPtr            ; 9269
    STA SndLoopStartLo,X        ; 926B
    LDA #$00                    ; 926E
    ADC SndStreamPtr+1          ; 9270
    STA SndLoopStartHi,X        ; 9272
    LDA SndChanFlags,X          ; 9275
    ORA #$08                    ; 9278
    STA SndChanFlags,X          ; 927A
    JMP ReadChannelCommand      ; 927D
B175_9280:
    INY                         ; 9280
    LDA SndChanFlags,X          ; 9281
    AND #$DF                    ; 9284
    STA SndChanFlags,X          ; 9286
    JMP ReadChannelCommand      ; 9289
B175_928C:
    LDA SndChanFlags,X          ; 928C
    AND #$20                    ; 928F
    BEQ B175_9296               ; 9291
    JMP B175_92B4               ; 9293
B175_9296:
    JSR LoadChannelPointer      ; 9296
    INY                         ; 9299
    TYA                         ; 929A
    CLC                         ; 929B
    ADC SndStreamPtr            ; 929C
    STA SndReturnLo,X           ; 929E
    LDA #$00                    ; 92A1
    TAY                         ; 92A3
    ADC SndStreamPtr+1          ; 92A4
    STA SndReturnHi,X           ; 92A6
    LDA SndChanFlags,X          ; 92A9
    ORA #$20                    ; 92AC
    STA SndChanFlags,X          ; 92AE
    JMP B175_9209               ; 92B1
B175_92B4:
    LDA SndReturnLo,X           ; 92B4
    STA SndStreamPtr            ; 92B7
    LDA SndReturnHi,X           ; 92B9
    STA SndStreamPtr+1          ; 92BC
    LDA SndChanFlags,X          ; 92BE
    AND #$DF                    ; 92C1
    STA SndChanFlags,X          ; 92C3
; data region $2EB2C6-$2EB2C6 (code): code reachable from executed code but not decoded: STA fall-through at $92C3, reached by BEQ at $9251
    LDY #$00                    ; 92C6
; data region $2EB2C8-$2EB2CA (code): code reachable from executed code but not decoded: LDY fall-through at $92C6, reached by BEQ at $9251
    JMP ReadChannelCommand      ; 92C8
EndChannelSound:
; clears $0507,X and jumps to the channel's stop handler (table)
    LDA SndChanSound,X          ; 92CB
    STA SndScratch              ; 92CE
    LDA #$00                    ; 92D0
    STA SndChanSound,X          ; 92D2
    TXA                         ; 92D5
    ASL A                       ; 92D6
    TAX                         ; 92D7
    LDA B175_9487,X             ; 92D8
    STA SndPtr                  ; 92DB
    INX                         ; 92DD
    LDA B175_9487,X             ; 92DE
    STA SndPtr+1                ; 92E1
    LDX SndCurChannel           ; 92E3
    JMP (SndPtr)                ; 92E6
B175_92E9:
    LDA #$30                    ; 92E9
    JSR GetChannelApuOffset     ; 92EB
    BCS B175_92F6               ; 92EE
    STA SQ1_VOL,X               ; 92F0
    JSR ApuWriteDelay           ; 92F3
B175_92F6:
    LDX SndCurChannel           ; 92F6
    RTS                         ; 92F9
SilenceTriangle:
; $4015 = $0B, linear counter 0, $4015 = $0F
    LDA #$0B                    ; 92FA
    STA SND_CHN                 ; 92FC
    LDA #$00                    ; 92FF
    STA TRI_LINEAR              ; 9301
    LDA #$0F                    ; 9304
    STA SND_CHN                 ; 9306
    RTS                         ; 9309
B175_930A:
    LDX SndCurRegOffset         ; 930A
    LDA #$30                    ; 930D
    STA SQ1_VOL,X               ; 930F
    JSR ApuWriteDelay           ; 9312
    LDA #$7F                    ; 9315
    STA SQ1_SWEEP,X             ; 9317
    JSR ApuWriteDelay           ; 931A
    LDA SndChanFlags+4          ; 931D
    AND #$F9                    ; 9320
    STA SndChanFlags+4          ; 9322
    STX SndStoppedReg           ; 9325
    LDA SndChanSound,X          ; 9328
    BEQ B175_9333               ; 932B
    LDY SndCurRegOffset         ; 932D
    JSR RestoreMusicChannel     ; 9330
B175_9333:
    LDX SndCurChannel           ; 9333
    RTS                         ; 9336
B175_9337:
; data region $2EB337-$2EB337 (code): bank 175 $9337: first byte (LDA opcode) of the noise channel's end routine (LDA #$30 / STA $400C / JSR $935D / RTS): entry 3 (word $9337 at $948D) of the per-channel end-routine table $9487, which the end-of-sound code reads at $92D8/$92DE with X = channel * 2 (TXA / ASL A / TAX at $92D5) and enters with JMP ($00F2) at $92E6 when the sound on channel 3 (noise) ends; the read flag in the log is only the discarded read after the RTS at $9336; the rest is noted at $9338
    LDA #$30                    ; 9337
    STA NOISE_VOL               ; 9339
    JSR ApuWriteDelay           ; 933C
    RTS                         ; 933F
SaveChannelPointer:
; ($F0)+Y+1 to the channel data pointer $0525/$052B,X
    INY                         ; 9340
    TYA                         ; 9341
    CLC                         ; 9342
    ADC SndStreamPtr            ; 9343
    STA SndStreamLo,X           ; 9345
    LDA #$00                    ; 9348
    ADC SndStreamPtr+1          ; 934A
    STA SndStreamHi,X           ; 934C
    RTS                         ; 934F
LoadChannelPointer:
; the next two data bytes become the channel data pointer $0525/$052B,X
    INY                         ; 9350
    LDA (SndStreamPtr),Y        ; 9351
    STA SndStreamLo,X           ; 9353
    INY                         ; 9356
    LDA (SndStreamPtr),Y        ; 9357
    STA SndStreamHi,X           ; 9359
    RTS                         ; 935C
ApuWriteDelay:
; ten NOPs, called after each APU register write
    NOP                         ; 935D
    NOP                         ; 935E
    NOP                         ; 935F
    NOP                         ; 9360
    NOP                         ; 9361
    NOP                         ; 9362
    NOP                         ; 9363
    NOP                         ; 9364
    NOP                         ; 9365
    NOP                         ; 9366
    RTS                         ; 9367
RunSoundDriver:
; called by the NMI with the sound bank at $8000: power/idle checks, then sound request $05CD ($FF none, $FE stop all, else start it) and every channel update
    JSR CheckPowerAndIdle       ; 9368
    LDA SndRequest              ; 936B
    CMP #$FF                    ; 936E
    BEQ B175_937E               ; 9370
    CMP #$FE                    ; 9372
    BEQ B175_9382               ; 9374
    JSR PlayQueuedSound         ; 9376
    LDA #$FF                    ; 9379
    STA SndRequest              ; 937B
B175_937E:
    JSR UpdateSoundChannels     ; 937E
    RTS                         ; 9381
B175_9382:
    LDA #$00                    ; 9382
    STA SndChanSound            ; 9384
    STA SndChanSound+1          ; 9387
    STA SndChanSound+2          ; 938A
    STA SndChanSound+3          ; 938D
    STA SndChanSound+4          ; 9390
    STA SndChanSound+5          ; 9393
    JSR SilenceApu              ; 9396
    JSR UpdateSoundChannels     ; 9399
    LDA #$FF                    ; 939C
    STA SndRequest              ; 939E
    RTS                         ; 93A1
PlayQueuedSound:
; sound number from table[$05CD] to StartSound
    LDY SndRequest              ; 93A2
    LDA B175_974E,Y             ; 93A5
    JSR StartSound              ; 93A8
    RTS                         ; 93AB
PlayDrumSound:
; drum sound below $37 for the noise-channel note (PlayDrumNote): saved, SelectSoundStubY with $3D (result unused), then the sound is started like any other sound
    STA SndPeriodHistHi+2       ; 93AC
    LDA #$3D                    ; 93AF
    JSR SelectSoundStubY        ; 93B1
    LDA SndPeriodHistHi+2       ; 93B4
    JSR StartSound              ; 93B7
    TAY                         ; 93BA
    LDA #$07                    ; 93BB
    RTS                         ; 93BD
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7; called first by UpdateSoundChannel
    LDY #$31                    ; 93BE
    CMP #$32                    ; 93C0
    BEQ B175_93CA               ; 93C2
    CMP #$36                    ; 93C4
    BEQ B175_93CA               ; 93C6
    LDY #$3D                    ; 93C8
B175_93CA:
    LDA #$07                    ; 93CA
    RTS                         ; 93CC
CheckPowerAndIdle:
; calls CheckPowerSwitch and UpdateIdleCounter
    JSR CheckPowerSwitch        ; 93CD
    JSR UpdateIdleCounter       ; 93D0
    RTS                         ; 93D3
CheckPowerSwitch:
; compares $412C bit 7 with the last state in $0FF0
    LDA PowerSwitchState        ; 93D4
    EOR VT_412C                 ; 93D7
    AND #$80                    ; 93DA
    BEQ B175_9412               ; 93DC
    LDA VT_412C                 ; 93DE
    AND #$80                    ; 93E1
    STA PowerSwitchState        ; 93E3
    LDA PowerSwitchState        ; 93E6
    AND #$80                    ; 93E9
    BNE B175_940C               ; 93EB
    LDA PowerPressTime          ; 93ED
    CMP PowerShortPress         ; 93F0
    BCS B175_93F8               ; 93F3
    JMP ReturnToMenu            ; 93F5
B175_93F8:
    LDA #$04                    ; 93F8
    STA VT_411C                 ; 93FA
    LDA #$00                    ; 93FD
    STA WarmBootSignature       ; 93FF
    STA WarmBootSignature+1     ; 9402
    STA WarmBootSignature+2     ; 9405
    STA WarmBootSignature+3     ; 9408
    RTS                         ; 940B
B175_940C:
    LDA #$00                    ; 940C
    STA PowerPressTime          ; 940E
    RTS                         ; 9411
B175_9412:
    LDA PowerSwitchState        ; 9412
    BEQ B175_9421               ; 9415
    LDA PowerPressTime          ; 9417
    CMP #$FF                    ; 941A
    BEQ B175_9421               ; 941C
    INC PowerPressTime          ; 941E
B175_9421:
    RTS                         ; 9421
UpdateIdleCounter:
; $0FF2/$0FF3 cleared by any held button (PadHeld), else +1 and compared with $0FF7
    LDA VT_412C                 ; 9422
    AND #$80                    ; 9425
    BNE B175_946C               ; 9427
    LDA PadHeld                 ; 9429
    BEQ B175_9436               ; 942B
    LDA #$00                    ; 942D
    STA IdleTimer               ; 942F
    STA IdleTimer+1             ; 9432
    RTS                         ; 9435
B175_9436:
    LDA IdleTimer               ; 9436
    CLC                         ; 9439
    ADC #$01                    ; 943A
    STA IdleTimer               ; 943C
    LDA IdleTimer+1             ; 943F
    ADC #$00                    ; 9442
    STA IdleTimer+1             ; 9444
    LDA IdleTimer+1             ; 9447
    CMP IdleLimit+1             ; 944A
    BCC B175_946C               ; 944D
    BNE B175_9459               ; 944F
    LDA IdleTimer               ; 9451
    CMP IdleLimit               ; 9454
    BCC B175_946C               ; 9457
B175_9459:
    LDA #$04                    ; 9459
    STA VT_411C                 ; 945B
    LDA #$00                    ; 945E
    STA WarmBootSignature       ; 9460
    STA WarmBootSignature+1     ; 9463
    STA WarmBootSignature+2     ; 9466
    STA WarmBootSignature+3     ; 9469
B175_946C:
    RTS                         ; 946C
B175_946D:
; data region $2EB46D-$2EB46D (table): bank 175 $946D: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $946D, read by LDA $946D,X at $8BDA in the noise-channel note routine $8BBF with X = the high nibble of the stream byte (four LSR at $8BC1, TAX at $8BD4; nibble $F returns at $8BCE and $C at $8BD3, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $93AC at $8BE4 starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $946C sets it too; entries 1-11 are noted at $946E
    .byte $01
; data region $2EB46E-$2EB478 (table): noise-note to sound number table, 12 entries indexed by the note nibble (LDA $946D,X at $8BDA)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B175_9479:
; data region $2EB479-$2EB479 (table): channel register offsets, one byte per channel 0-5 (LDA $9479,X at $882C, $8FD8)
    .byte $00,$04,$08,$0C,$00,$0C
B175_947F:
; data region $2EB47F-$2EB486 (table): sound jump table, 4 words indexed by channel flags & $06 (code at $88AD)
    .addr UpdateVolumeEnvelope  ; 947F
    .addr B175_89A7             ; 9481
    .addr B175_89BB             ; 9483
    .addr B175_8A0C             ; 9485
B175_9487:
; data region $2EB487-$2EB48E (table): sound jump table, one word per channel 0-5 (code at $92D5)
    .addr B175_92E9             ; 9487
    .addr B175_92E9             ; 9489
    .addr SilenceTriangle       ; 948B
    .addr B175_9337             ; 948D
    .addr B175_930A             ; 948F
    .addr B175_92E9             ; 9491
B175_9493:
; data region $2EB493-$2EB49A (table): sound command group jump table, 4 words, index (command & $30) / 8 (code at $8B70)
    .addr B175_8FE6             ; 9493
    .addr B175_9010             ; 9495
    .addr B175_9076             ; 9497
    .addr RunChannelFlowCommand ; 9499
B175_949B:
; data region $2EB49B-$2EB4E2 (table): note period table, 36 words: read at $8E35 (base $94B3, note*2 + transpose) and at $8DD0 (negative transpose, base $949B)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B175_94B3:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B175_94E3:
; data region $2EB4E3-$2EB4E6 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $977E and read by StartSound $86F7
    .byte $00,$05
    .addr B175_9731             ; 94E5
B175_94E7:
; data region $2EB4E7-$2EB4EA (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $977E and read by StartSound $86F7
    .byte $00,$05
    .addr B175_9731             ; 94E9
B175_94EB:
; data region $2EB4EB-$2EB4EE (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $977E and read by StartSound $86F7
    .byte $00,$05
    .addr B175_9737             ; 94ED
B175_94EF:
; data region $2EB4EF-$2EB4F2 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $977E and read by StartSound $86F7
    .byte $00,$05
    .addr B175_9744             ; 94F1
B175_94F3:
; data region $2EB4F3-$2EB4F6 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $977E and read by StartSound $86F7
    .byte $00,$05
    .addr B175_9744             ; 94F5
B175_94F7:
; data region $2EB4F7-$2EB6C0 (table): envelope pointer table ($94F7, 49 words, up to the first record) and the envelope records they point at, read through ($F2),Y by the volume envelope code at $88FB and the pitch envelope code at $8A8F; each record ends with $FF or $FE count
    .addr B175_9559             ; 94F7
    .addr B175_955F             ; 94F9
    .addr B175_9565             ; 94FB
    .addr B175_956B             ; 94FD
    .addr B175_9571             ; 94FF
    .addr B175_9578             ; 9501
    .addr B175_957E             ; 9503
    .addr B175_9584             ; 9505
    .addr B175_958A             ; 9507
    .addr B175_9591             ; 9509
    .addr B175_9595             ; 950B
    .addr B175_959B             ; 950D
    .addr B175_95A1             ; 950F
    .addr B175_95AB             ; 9511
    .addr B175_95B1             ; 9513
    .addr B175_95B7             ; 9515
    .addr B175_95BC             ; 9517
    .addr B175_95C3             ; 9519
    .addr B175_95CA             ; 951B
    .addr B175_95D0             ; 951D
    .addr B175_95D5             ; 951F
    .addr B175_95DB             ; 9521
    .addr B175_95E2             ; 9523
    .addr B175_95E8             ; 9525
    .addr B175_95EF             ; 9527
    .addr B175_95F5             ; 9529
    .addr B175_95FE             ; 952B
    .addr B175_9603             ; 952D
    .addr B175_960A             ; 952F
    .addr B175_9610             ; 9531
    .addr B175_9617             ; 9533
    .addr B175_961D             ; 9535
    .addr B175_9623             ; 9537
    .addr B175_962C             ; 9539
    .addr B175_9634             ; 953B
    .addr B175_963A             ; 953D
    .addr B175_963F             ; 953F
    .addr B175_9645             ; 9541
    .addr B175_964C             ; 9543
    .addr B175_9653             ; 9545
    .addr B175_9659             ; 9547
    .addr B175_9660             ; 9549
    .addr B175_966F             ; 954B
    .addr B175_967E             ; 954D
    .addr B175_968D             ; 954F
    .addr B175_969C             ; 9551
    .addr B175_96A1             ; 9553
    .addr B175_96A2             ; 9555
    .addr B175_96B2             ; 9557
B175_9559:
    .byte $14,$25,$34,$30,$11,$FF
B175_955F:
    .byte $16,$25,$34,$30,$11,$FF
B175_9565:
    .byte $15,$16,$15,$14,$13,$FF
B175_956B:
    .byte $14,$25,$34,$43,$52,$FF
B175_9571:
    .byte $18,$17,$16,$15,$14,$13,$FF
B175_9578:
    .byte $14,$25,$36,$35,$34,$FF
B175_957E:
    .byte $17,$28,$37,$30,$12,$FF
B175_9584:
    .byte $17,$16,$15,$14,$13,$FF
B175_958A:
    .byte $14,$15,$16,$15,$14,$13,$FF
B175_9591:
    .byte $16,$25,$34,$FF
B175_9595:
    .byte $16,$15,$34,$43,$52,$FF
B175_959B:
    .byte $14,$14,$34,$43,$52,$FF
B175_95A1:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B175_95AB:
    .byte $16,$15,$34,$43,$52,$FF
B175_95B1:
    .byte $1A,$24,$23,$12,$11,$FF
B175_95B7:
    .byte $19,$25,$34,$43,$FF
B175_95BC:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B175_95C3:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B175_95CA:
    .byte $16,$15,$24,$33,$43,$FF
B175_95D0:
    .byte $17,$15,$14,$43,$FF
B175_95D5:
    .byte $1B,$16,$25,$34,$43,$FF
B175_95DB:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B175_95E2:
    .byte $19,$16,$25,$34,$43,$FF
B175_95E8:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B175_95EF:
    .byte $16,$16,$15,$14,$13,$FF
B175_95F5:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B175_95FE:
    .byte $18,$35,$24,$13,$FF
B175_9603:
    .byte $17,$16,$35,$34,$33,$12,$FF
B175_960A:
    .byte $15,$16,$15,$14,$13,$FF
B175_9610:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B175_9617:
    .byte $1A,$18,$17,$16,$15,$FF
B175_961D:
    .byte $18,$16,$25,$34,$43,$FF
B175_9623:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B175_962C:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B175_9634:
    .byte $16,$15,$24,$33,$42,$FF
B175_963A:
    .byte $14,$25,$34,$43,$FF
B175_963F:
    .byte $15,$27,$16,$15,$14,$FF
B175_9645:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B175_964C:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B175_9653:
    .byte $14,$16,$15,$14,$13,$FF
B175_9659:
    .byte $14,$14,$35,$44,$53,$42,$FF
B175_9660:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B175_966F:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B175_967E:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B175_968D:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B175_969C:
    .byte $FB,$10,$17,$FE,$FF
B175_96A1:
    .byte $FF
B175_96A2:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B175_96B2:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B175_96C1:
; data region $2EB6C1-$2EB730 (table): DMC sample table, 4 bytes ($4010-$4013) per entry, read at $8C2A with index sound - $35 (sounds $37 and up) or note + $0584; 28 entries up to the stream data that follows
    .byte $0F
B175_96C2:
    .byte $00
B175_96C3:
    .byte $05
B175_96C4:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B175_9731:
; data region $2EB731-$2EB736 (sound): bank 175: noise stream at $9731 of sounds 1 and 2* (headers at $94E4/$94E8 in the pointer table $977E); the driver run on sound 1 (StartSound, then UpdateSoundChannels per frame) reads $9731-$9736 up to the $FF
    .byte $01,$45,$24,$21,$11,$FF
B175_9737:
; data region $2EB737-$2EB743 (sound): bank 175: noise stream at $9737 of sound 3* (header $94EC); the driver run on sound 3 reads $9737-$9743 up to the $FF
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B175_9744:
; data region $2EB744-$2EB74D (sound): bank 175: noise stream at $9744 of sounds 4 and 5* (headers $94F0/$94F4); the driver run on sound 4 reads $9744-$974D up to the $FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B175_974E:
; data region $2EB74E-$2EB77D (table): sound request table: request $05CD (or the game's own request byte) -> sound number, read by LDA $974E,Y at $93A5; 48 entries up to the sound pointer table
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B175_977E:
; data region $2EB77E-$2EB7D7 (table): sound pointer table, 45 words up to the first sound header (StartSound takes sounds below $37; LDA $977E,Y at $8714)
    .byte $00,$00
    .addr B175_94E3             ; 9780
    .addr B175_94E7             ; 9782
    .addr B175_94EB             ; 9784
    .addr B175_94EF             ; 9786
    .addr B175_94F3             ; 9788
    .addr B175_9F03             ; 978A
    .addr B175_9EF5             ; 978C
    .addr B175_9F30             ; 978E
    .addr B175_9F0D             ; 9790
    .addr B175_9F17             ; 9792
    .addr B175_9F38             ; 9794
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$02,$00
    .addr B175_97D8             ; 97D0
    .byte $01,$4C,$98,$02
    .addr B175_98C0             ; 97D6
B175_97D8:
    .byte $E9,$30,$EA,$03,$D5,$B1,$17,$72,$E3,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$21,$21,$21,$21,$21,$21,$21,$21,$41,$41,$41,$41,$41,$41,$41
    .byte $41,$51,$51,$71,$51,$41,$41,$51,$41,$21,$21,$91,$21,$21,$21,$91
    .byte $21,$41,$41,$B1,$41,$41,$41,$B1,$41,$E2,$01,$E3,$B1,$A1,$91,$81
    .byte $71,$61,$51,$E2,$21,$11,$01,$E3,$B1,$A1,$91,$81,$71,$21,$E2,$21
    .byte $21,$01,$E3,$21,$21,$B1,$91,$41,$41,$E2,$01,$E3,$41,$41,$41,$B1
    .byte $41,$21,$51,$91,$C1,$01,$51,$91,$C1,$E4,$B1,$E3,$21,$73,$07,$FE
    .byte $FF
; data region $2EB849-$2EB84B (unused): bank 175 $9849-$984B: the loop address $97D8 of the jump command $FE $FF before it, the $FD that ends the stream; part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $D8,$97,$FD,$EA,$03,$D5,$B1,$17,$72,$E3,$01,$C1,$41,$C1,$51,$C1
    .byte $91,$C1,$21,$C1,$21,$C1,$E4,$B1,$C1,$E3,$71,$C1,$41,$01,$41,$01
    .byte $E4,$71,$E3,$01,$41,$01,$21,$21,$41,$21,$01,$01,$21,$01,$21,$91
    .byte $51,$91,$21,$91,$51,$91,$E4,$B1,$E3,$71,$41,$71,$E4,$B1,$E3,$71
    .byte $41,$71,$01,$C1,$01,$C1,$01,$C1,$01,$C1,$71,$C1,$71,$C1,$71,$C1
    .byte $71,$C1,$21,$C1,$21,$21,$21,$C1,$C1,$41,$01,$C1,$41,$C1,$41,$C1
    .byte $71,$C1,$21,$C1,$C1,$51,$01,$C1,$C1,$51,$21,$C1,$71,$71,$01,$C1
    .byte $41,$71,$FE,$FF
; data region $2EB8BD-$2EB8BF (unused): bank 175 $98BD-$98BF: the loop address $984C of the jump command $FE $FF before it, the $FD that ends the stream; part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $4C,$98,$FD
B175_98C0:
    .byte $EA,$03,$D5,$02,$E3,$01,$C1,$41,$C1,$51,$C1,$91,$C1,$21,$C1,$21
    .byte $C1,$E4,$B1,$C1,$E3,$71,$C1,$01,$C1,$C1,$41,$01,$C1,$C1,$01,$21
    .byte $21,$C1,$21,$01,$01,$C1,$01,$21,$C1,$51,$91,$21,$C1,$51,$91,$E4
    .byte $B1,$C1,$E3,$41,$C1,$E4,$B1,$C1,$E3,$41,$C1,$01,$C1,$01,$C1,$01
    .byte $C1,$C1,$01,$E4,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$E3,$21,$E4
    .byte $B1,$E3,$71,$51,$21,$71,$41,$01,$71,$41,$71,$E4,$B1,$E3,$71,$41
    .byte $71,$21,$91,$51,$91,$01,$91,$51,$91,$21,$21,$71,$71,$01,$71,$41
    .byte $71,$FE,$FF
; data region $2EB933-$2EB93F (unused): bank 175 $9933-$993F: the loop address $98C0 of the jump command $FE $FF before it, the $FD that ends the stream, the first 10 bytes of the next song header at $9936 (channel count - 1, then channel and stream pointer per channel); part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $C0,$98,$FD,$02,$00,$40,$99,$01,$A6,$99,$02,$0F,$9A,$E9,$30,$EA
    .byte $02,$D6,$B1,$17,$72,$E3,$70,$50,$40,$20,$01,$01,$E4,$B1,$B1,$A1
    .byte $C1,$E3,$70,$50,$40,$20,$01,$01,$E4,$B1,$B1,$A1,$C1,$E3,$90,$70
    .byte $50,$40,$21,$21,$90,$70,$50,$40,$21,$C1,$70,$50,$40,$20,$0B,$E4
    .byte $90,$B0,$E3,$00,$20,$40,$20,$00,$E4,$B0,$90,$B0,$E3,$00,$20,$40
    .byte $20,$00,$E4,$B0,$E3,$20,$40,$50,$70,$90,$70,$50,$40,$20,$40,$50
    .byte $70,$90,$70,$50,$40,$21,$01,$E4,$B1,$91,$73,$E3,$23,$0F,$FE,$FF
; data region $2EB9A3-$2EB9A5 (unused): bank 175 $99A3-$99A5: the loop address $9940 of the jump command $FE $FF before it, the $FD that ends the stream; part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $40,$99,$FD,$EA,$02,$D6,$B1,$17,$72,$E4,$71,$71,$E3,$00,$20,$41
    .byte $E4,$71,$71,$50,$40,$21,$71,$71,$E3,$00,$20,$41,$E4,$71,$71,$E3
    .byte $50,$40,$21,$21,$51,$20,$50,$90,$50,$51,$21,$E4,$71,$E3,$21,$21
    .byte $71,$01,$41,$71,$E2,$01,$E3,$71,$41,$E4,$91,$E3,$41,$91,$41,$E4
    .byte $91,$E3,$41,$91,$41,$E4,$91,$E3,$21,$51,$21,$E4,$91,$E3,$21,$51
    .byte $21,$E4,$71,$E3,$01,$41,$01,$E4,$71,$B1,$E3,$21,$E4,$B1,$E3,$01
    .byte $71,$41,$71,$01,$71,$41,$71,$FE,$FF
; data region $2EBA0C-$2EBA0E (unused): bank 175 $9A0C-$9A0E: the loop address $99A6 of the jump command $FE $FF before it, the $FD that ends the stream; part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $A6,$99,$FD,$EA,$02,$D6,$02,$E3,$01,$C1,$C1,$01,$01,$C1,$C1,$21
    .byte $01,$C1,$01,$C1,$01,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$C1,$C1,$21
    .byte $21,$C1,$01,$C1,$41,$C1,$01,$C1,$41,$C1,$C1,$41,$41,$C1,$C1,$91
    .byte $21,$C1,$C1,$21,$21,$C1,$51,$C1,$01,$C1,$41,$C1,$21,$C1,$C1,$71
    .byte $01,$C1,$71,$C1,$01,$C1,$71,$71,$FE,$FF
; data region $2EBA56-$2EBA61 (unused): bank 175 $9A56-$9A61: the loop address $9A0F of the jump command $FE $FF before it, the $FD that ends the stream, the first 9 bytes of the next song header at $9A59 (channel count - 1, then channel and stream pointer per channel); part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $0F,$9A,$FD,$02,$00,$63,$9A,$01,$B9,$9A,$02,$25,$9B,$E9,$30,$EA
    .byte $03,$D6,$70,$02,$12,$E3,$40,$72,$90,$E2,$02,$E3,$40,$72,$90,$E2
    .byte $02,$E3,$91,$51,$41,$21,$55,$21,$E4,$B0,$E3,$42,$40,$72,$E4,$B0
    .byte $E3,$42,$40,$72,$41,$21,$01,$E4,$B1,$E3,$07,$00,$92,$90,$52,$51
    .byte $C1,$01,$C1,$E4,$70,$E3,$42,$40,$02,$21,$C1,$E4,$71,$C1,$E3,$00
    .byte $92,$90,$52,$50,$22,$73,$E4,$70,$E3,$42,$40,$02,$23,$03,$FE,$FF
; data region $2EBAB6-$2EBAB6 (unused): bank 175 $9AB6: the low byte of the loop address $9A63 of the jump command $FE $FF before it; part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $63,$9A,$FD,$EA,$03,$D6,$B1,$17,$72,$E4,$00,$70,$40,$70,$00,$90
    .byte $50,$90,$00,$70,$40,$70,$00,$90,$50,$90,$21,$91,$71,$51,$51,$21
    .byte $71,$21,$70,$E3,$40,$E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4
    .byte $70,$E3,$40,$E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$70
    .byte $70,$70,$20,$20,$70,$70,$01,$41,$71,$41,$01,$91,$51,$91,$01,$91
    .byte $51,$91,$01,$71,$41,$71,$71,$41,$01,$71,$01,$91,$51,$91,$21,$51
    .byte $21,$71,$01,$71,$41,$71,$71,$41,$01,$41,$FE,$FF
; data region $2EBB22-$2EBB22 (unused): bank 175 $9B22: the low byte of the loop address $9AB9 of the jump command $FE $FF before it; part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $B9,$9A,$FD,$EA,$03,$D6,$02,$E3,$01,$C1,$91,$C1,$01,$C1,$51,$C1
    .byte $91,$51,$41,$21,$21,$91,$51,$91,$41,$C1,$41,$C1,$71,$C1,$41,$C1
    .byte $01,$C1,$41,$C1,$01,$C1,$01,$01,$01,$C1,$91,$C1,$51,$C1,$91,$C1
    .byte $41,$C1,$01,$C1,$71,$C1,$01,$C1,$01,$91,$51,$91,$51,$C1,$21,$C1
    .byte $01,$C1,$71,$C1,$01,$C1,$01,$01,$FE,$FF
; data region $2EBB6C-$2EBB78 (unused): bank 175 $9B6C-$9B78: the loop address $9B25 of the jump command $FE $FF before it, the $FD that ends the stream, the first 10 bytes of the next song header at $9B6F (channel count - 1, then channel and stream pointer per channel); part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $25,$9B,$FD,$02,$00,$79,$9B,$01,$2B,$9C,$02,$CA,$9C,$E9,$30,$EA
    .byte $03,$D5,$70,$02,$12,$E3,$02,$00,$01,$41,$73,$E4,$70,$90,$B1,$E3
    .byte $02,$00,$01,$41,$77,$52,$50,$51,$91,$E2,$03,$E3,$00,$50,$91,$52
    .byte $50,$51,$91,$E2,$07,$22,$20,$22,$E3,$B0,$B1,$71,$51,$21,$E4,$72
    .byte $70,$E3,$71,$51,$71,$51,$21,$E4,$B1,$70,$90,$B0,$E3,$00,$E4,$90
    .byte $B0,$E3,$00,$20,$E4,$70,$90,$B0,$E3,$00,$E4,$90,$B0,$E3,$00,$20
    .byte $E4,$72,$70,$E3,$70,$50,$40,$20,$07,$42,$40,$41,$01,$E4,$B3,$93
    .byte $E3,$52,$50,$51,$21,$E4,$B7,$E3,$92,$90,$91,$71,$51,$41,$21,$01
    .byte $E4,$70,$90,$B0,$E3,$00,$E4,$B0,$E3,$00,$20,$70,$07,$42,$40,$41
    .byte $01,$E4,$B3,$93,$E3,$52,$50,$51,$21,$E4,$B7,$E3,$92,$90,$91,$71
    .byte $51,$41,$21,$01,$E4,$70,$90,$B0,$E3,$00,$E4,$B0,$E3,$00,$20,$40
    .byte $20,$40,$50,$70,$50,$70,$90,$B0,$E2,$0F,$FE,$FF
; data region $2EBC28-$2EBC2A (unused): bank 175 $9C28-$9C2A: the loop address $9B79 of the jump command $FE $FF before it, the $FD that ends the stream; part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $79,$9B,$FD,$EA,$03,$D5,$B1,$17,$72,$E4,$01,$71,$41,$71,$01,$71
    .byte $41,$71,$01,$71,$41,$71,$01,$71,$41,$71,$01,$91,$51,$91,$01,$91
    .byte $51,$91,$01,$91,$51,$91,$01,$91,$51,$91,$21,$71,$B1,$71,$21,$71
    .byte $B1,$71,$21,$71,$B1,$71,$21,$71,$B1,$71,$21,$21,$41,$41,$71,$71
    .byte $E3,$41,$41,$E4,$71,$71,$E3,$71,$21,$01,$71,$41,$71,$E4,$01,$91
    .byte $41,$91,$01,$91,$41,$91,$51,$51,$21,$21,$71,$71,$21,$21,$01,$91
    .byte $51,$41,$91,$71,$51,$41,$71,$71,$71,$71,$01,$71,$41,$71,$01,$41
    .byte $91,$41,$01,$41,$91,$41,$E3,$52,$50,$51,$21,$E4,$21,$71,$B1,$71
    .byte $E3,$92,$90,$91,$71,$51,$41,$21,$01,$E4,$21,$71,$21,$71,$71,$21
    .byte $21,$71,$01,$41,$71,$E3,$01,$E4,$01,$41,$71,$E3,$01,$FE,$FF
; data region $2EBCC7-$2EBCC9 (unused): bank 175 $9CC7-$9CC9: the loop address $9C2B of the jump command $FE $FF before it, the $FD that ends the stream; part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $2B,$9C,$FD,$EA,$03,$D5,$02,$E3,$01,$C1,$01,$C1,$41,$C1,$01,$C1
    .byte $01,$01,$41,$C1,$71,$C1,$41,$C1,$51,$51,$51,$C1,$01,$C1,$91,$C1
    .byte $01,$C1,$91,$C1,$51,$C1,$91,$C1,$21,$C1,$71,$C1,$21,$C1,$71,$C1
    .byte $21,$21,$71,$C1,$71,$C1,$71,$C1,$21,$C1,$41,$C1,$21,$C1,$41,$C1
    .byte $21,$21,$21,$71,$01,$C1,$71,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41
    .byte $21,$C1,$21,$C1,$21,$C1,$C1,$21,$41,$41,$41,$C1,$21,$C1,$21,$C1
    .byte $21,$C1,$71,$C1,$01,$01,$01,$C1,$01,$01,$01,$C1,$41,$C1,$41,$41
    .byte $51,$51,$21,$C1,$21,$C1,$21,$21,$51,$C1,$51,$41,$51,$C1,$21,$C1
    .byte $21,$C1,$41,$C1,$21,$C1,$71,$C1,$01,$C1,$01,$C1,$01,$01,$01,$01
    .byte $FE,$FF
; data region $2EBD59-$2EBD65 (unused): bank 175 $9D59-$9D65: the loop address $9CCA of the jump command $FE $FF before it, the $FD that ends the stream, the first 10 bytes of the next song header at $9D5C (channel count - 1, then channel and stream pointer per channel); part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $CA,$9C,$FD,$02,$00,$66,$9D,$01,$FF,$9D,$02,$7B,$9E,$E9,$30,$EA
    .byte $05,$D5,$70,$02,$12,$E3,$90,$B0,$E2,$11,$E3,$90,$B0,$E2,$01,$E3
    .byte $90,$B0,$E2,$10,$E3,$B0,$90,$B0,$E2,$01,$E3,$90,$B0,$E2,$10,$E3
    .byte $B0,$90,$B0,$E2,$01,$41,$15,$40,$20,$11,$41,$E3,$81,$E2,$40,$20
    .byte $11,$41,$E3,$71,$E2,$40,$20,$11,$41,$E3,$81,$E2,$41,$E3,$93,$C1
    .byte $E2,$00,$E3,$A0,$91,$E2,$00,$E3,$A0,$81,$E2,$00,$E3,$A0,$90,$A0
    .byte $E2,$00,$E3,$A0,$81,$E2,$00,$E3,$B0,$90,$A0,$E2,$00,$E3,$A0,$81
    .byte $E2,$51,$E3,$95,$90,$B0,$E2,$00,$E3,$B0,$E2,$00,$20,$41,$E3,$90
    .byte $B0,$E2,$00,$E3,$B0,$E2,$00,$20,$41,$E3,$90,$B0,$E2,$00,$E3,$B0
    .byte $90,$B0,$E2,$00,$E3,$B0,$E2,$00,$20,$41,$E3,$41,$61,$81,$91,$81
    .byte $91,$FE,$FF
; data region $2EBDFC-$2EBDFE (unused): bank 175 $9DFC-$9DFE: the loop address $9D66 of the jump command $FE $FF before it, the $FD that ends the stream; part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $66,$9D,$FD,$EA,$05,$D5,$B1,$17,$72,$C1,$E4,$91,$E3,$41,$E4,$41
    .byte $E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41
    .byte $E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41
    .byte $E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41
    .byte $E3,$41,$E4,$91,$C1,$41,$C1,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$51
    .byte $E3,$01,$E4,$01,$E3,$01,$E4,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$91
    .byte $C1,$91,$C1,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41,$01,$41,$E4,$91
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$FE,$FF
; data region $2EBE78-$2EBE7A (unused): bank 175 $9E78-$9E7A: the loop address $9DFF of the jump command $FE $FF before it, the $FD that ends the stream; part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $FF,$9D,$FD,$EA,$05,$D5,$02,$C1,$E4,$91,$E3,$41,$E4,$41,$E3,$41
    .byte $E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41
    .byte $E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41
    .byte $E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41
    .byte $E4,$91,$C1,$41,$C1,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$51,$E3,$01
    .byte $E4,$01,$E3,$01,$E4,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$91,$C1,$91
    .byte $C1,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41,$01,$41,$E4,$91,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$41,$FE,$FF
; data region $2EBEF2-$2EBEF4 (unused): bank 175 $9EF2-$9EF4: the loop address $9E7B of the jump command $FE $FF before it, the $FD that ends the stream; part of the five three-channel songs at $97CE, $9936, $9A59, $9B6F and $9D5C, which no pointer-table entry leads to (the table at $977E ends after sound $27; docs/unused.md); with a pointer patched to each header the driver plays all three streams and loops
    .byte $7B,$9E,$FD
B175_9EF5:
    .byte $00,$04
    .addr B175_9EF9             ; 9EF7
B175_9EF9:
    .byte $08,$50,$8B,$00,$00,$51,$05,$60,$52,$FF
B175_9F03:
    .byte $00,$04
    .addr B175_9F07             ; 9F05
B175_9F07:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B175_9F0D:
    .byte $00,$04
    .addr B175_9F11             ; 9F0F
B175_9F11:
    .byte $0F,$A0,$C0,$F0,$EF,$FF
B175_9F17:
; data region $2EBF17-$2EBF1D (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $977E and read by StartSound $86F7
    .byte $01,$04
    .addr B175_9F1E             ; 9F19
    .byte $05
    .addr B175_9F2A             ; 9F1C
B175_9F1E:
    .byte $01,$70,$A2,$F3,$BA,$83,$97,$53,$37,$23,$17,$FF
B175_9F2A:
    .byte $01,$AC,$00,$03,$32,$FF
B175_9F30:
    .byte $00,$05
    .addr B175_9F34             ; 9F32
B175_9F34:
    .byte $02,$8E,$7E,$FF
B175_9F38:
    .byte $00,$04
    .addr B175_9F3C             ; 9F3A
B175_9F3C:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
; data region $2EBF79-$2EBFFF (other): bank 175 $9F79-$9FFF: $00 fill to the end of the bank after the last sound stream (ends $FF at $9F78)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00
