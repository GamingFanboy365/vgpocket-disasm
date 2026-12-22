; Wake the Baby -- bank $12C, file $258000-$259FFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 2497, graphics 0, untouched 3630
.segment "BANK_12C"

; data region $258000-$258000 (unused): bank number byte: the first byte of each of the module's last banks holds that bank's index in the module ($12C: 4, $12D: 5, $12E: 6, $12F: 7; Bird Craze and Fungi do the same); nothing reads it here; the sprite frame table follows at $8001
    .byte $04
B12C_8001:
; data region $258001-$258006 (table): bank 12C: sprite record pointer table read by DrawSpriteByIndex/DrawObject ($8001 + sprite number * 2) with this bank at $8000, 38 words up to the first record at $804D (other entries read in recorded play)
    .addr B12C_804D             ; 8001
    .addr B12C_80CD             ; 8003
    .addr B12C_814D             ; 8005
    .addr B12C_81B5             ; 8007
; data region $258009-$25800C (table): bank 12C: sprite record pointer table read by DrawSpriteByIndex/DrawObject ($8001 + sprite number * 2) with this bank at $8000, 38 words up to the first record at $804D (other entries read in recorded play)
    .addr B12C_8211             ; 8009
    .addr B12C_82A5             ; 800B
    .addr B12C_8301             ; 800D
; data region $25800F-$258012 (table): bank 12C: sprite record pointer table read by DrawSpriteByIndex/DrawObject ($8001 + sprite number * 2) with this bank at $8000, 38 words up to the first record at $804D (other entries read in recorded play)
    .addr B12C_835D             ; 800F
    .addr B12C_83F1             ; 8011
    .addr B12C_844D             ; 8013
    .addr B12C_8471             ; 8015
    .addr B12C_84C1             ; 8017
    .addr B12C_851D             ; 8019
; data region $25801B-$258042 (table): bank 12C: sprite record pointer table read by DrawSpriteByIndex/DrawObject ($8001 + sprite number * 2) with this bank at $8000, 38 words up to the first record at $804D (other entries read in recorded play)
    .addr B12C_8549             ; 801B
    .addr B12C_8575             ; 801D
    .addr B12C_85A1             ; 801F
    .addr B12C_85CD             ; 8021
    .addr B12C_85F9             ; 8023
    .addr B12C_8625             ; 8025
    .addr B12C_8651             ; 8027
    .addr B12C_867D             ; 8029
    .addr B12C_86A9             ; 802B
    .addr B12C_86D5             ; 802D
    .addr B12C_8701             ; 802F
    .addr B12C_872D             ; 8031
    .addr B12C_8759             ; 8033
    .addr B12C_8785             ; 8035
    .addr B12C_87B1             ; 8037
    .addr B12C_87DD             ; 8039
    .addr B12C_8809             ; 803B
    .addr B12C_8835             ; 803D
    .addr B12C_8861             ; 803F
    .addr B12C_888D             ; 8041
    .addr B12C_88B9             ; 8043
    .addr B12C_88DD             ; 8045
    .addr B12C_8901             ; 8047
    .addr B12C_8925             ; 8049
    .addr B12C_8949             ; 804B
B12C_804D:
; data region $25804D-$25805E (table): bank 12C: sprite record at $804D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 804F
    .byte $00,$00,$00,$00,$00,$00,$0C,$24,$0C,$24,$0C,$24,$0C,$24
; data region $25805F-$25805F (unused): byte +$12 of the frame record at $804D (frame 0 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA
; data region $258060-$2580CC (sprite): bank 12C: sprite record at $804D (pointer table at $8001): count byte at +$13 and 27 4-byte sprite entries, read by DrawSpriteRecord
    .byte $1B,$F4,$DC,$00,$00,$F4,$E4,$01,$00,$F4,$EC,$01,$00,$F4,$F4,$01
    .byte $00,$F4,$FC,$02,$00,$F4,$04,$01,$40,$F4,$0C,$01,$40,$F4,$14,$01
    .byte $40,$F4,$1C,$00,$40,$FC,$DC,$03,$00,$FC,$E4,$04,$00,$FC,$EC,$05
    .byte $00,$FC,$F4,$04,$00,$FC,$FC,$04,$00,$FC,$04,$04,$00,$FC,$0C,$06
    .byte $00,$FC,$14,$04,$00,$FC,$1C,$03,$40,$04,$DC,$00,$80,$04,$E4,$01
    .byte $80,$04,$EC,$01,$80,$04,$F4,$01,$80,$04,$FC,$07,$00,$04,$04,$01
    .byte $C0,$04,$0C,$01,$C0,$04,$14,$01,$C0,$04,$1C,$00,$C0
B12C_80CD:
; data region $2580CD-$2580DE (table): bank 12C: sprite record at $80CD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 80CF
    .byte $00,$00,$00,$00,$00,$00,$24,$0C,$24,$0C,$24,$0C,$24,$0C
; data region $2580DF-$2580DF (unused): byte +$12 of the frame record at $80CD (frame 1 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA
; data region $2580E0-$2580FF (sprite): bank 12C: sprite record at $80CD (pointer table at $8001): count byte at +$13 and 27 4-byte sprite entries, read by DrawSpriteRecord
    .byte $1B,$DC,$F4,$08,$00,$DC,$FC,$07,$80,$DC,$04,$08,$40,$E4,$F4,$09
    .byte $00,$E4,$FC,$04,$00,$E4,$04,$09,$40,$EC,$F4,$09,$00,$EC,$FC,$0A
    .byte $00
B12C_8101:
    .byte $EC
B12C_8102:
    .byte $04,$09,$40,$F4,$F4,$09,$00,$F4,$FC,$04,$00,$F4,$04,$09,$40
; data region $258111-$25814C (sprite): bank 12C: sprite record at $80CD (pointer table at $8001): count byte at +$13 and 27 4-byte sprite entries, read by DrawSpriteRecord
    .byte $FC,$F4,$03,$00,$FC,$FC,$04,$00,$FC,$04,$0B,$00,$04,$F4,$09,$80
    .byte $04,$FC,$04,$00,$04,$04,$09,$C0,$0C,$F4,$09,$80,$0C,$FC,$0C,$00
    .byte $0C,$04,$09,$C0,$14,$F4,$09,$80,$14,$FC,$04,$00,$14,$04,$09,$C0
    .byte $1C,$F4,$08,$80,$1C,$FC,$07,$00,$1C,$04,$08,$C0
B12C_814D:
; data region $25814D-$25815E (table): bank 12C: sprite record at $814D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 814F
    .byte $00,$00,$00,$00,$00,$00,$0C,$1C,$0C,$1C,$0C,$1C,$0C,$1C
; data region $25815F-$25815F (unused): byte +$12 of the frame record at $814D (frame 2 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA
; data region $258160-$2581B4 (sprite): bank 12C: sprite record at $814D (pointer table at $8001): count byte at +$13 and 21 4-byte sprite entries, read by DrawSpriteRecord
    .byte $15,$F4,$E4,$0D,$00,$F4,$EC,$0E,$00,$F4,$F4,$0F,$00,$F4,$FC,$10
    .byte $00,$F4,$04,$11,$00,$F4,$0C,$12,$00,$F4,$14,$0D,$40,$FC,$E4,$13
    .byte $00,$FC,$EC,$14,$00,$FC,$F4,$15,$00,$FC,$FC,$16,$00,$FC,$04,$17
    .byte $00,$FC,$0C,$18,$00,$FC,$14,$13,$40,$04,$E4,$0D,$80,$04,$EC,$19
    .byte $00,$04,$F4,$1A,$00,$04,$FC,$1B,$00,$04,$04,$1B,$00,$04,$0C,$1C
    .byte $00,$04,$14,$0D,$C0
B12C_81B5:
; data region $2581B5-$2581C6 (table): bank 12C: sprite record at $81B5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 81B7
    .byte $00,$00,$00,$00,$00,$00,$0C,$18,$0C,$18,$0C,$18,$0C,$18
; data region $2581C7-$2581C7 (unused): byte +$12 of the frame record at $81B5 (frame 3 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA,$12,$F4,$E8,$1D,$00,$F4,$F0,$1E,$00,$F4,$F8,$1F,$00,$F4,$00
    .byte $20,$00,$F4,$08,$21,$00,$F4,$10,$22,$00,$FC,$E8,$23,$00,$FC,$F0
    .byte $24,$00,$FC,$F8,$25,$00,$FC,$00,$26,$00,$FC,$08,$27,$00,$FC,$10
    .byte $28,$00,$04,$E8,$29,$00,$04,$F0,$1E,$80,$04,$F8,$2A,$00,$04,$00
    .byte $2B,$00,$04,$08,$2C,$00,$04,$10,$2D,$00
B12C_8211:
; data region $258211-$258222 (table): bank 12C: sprite record at $8211 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 8213
    .byte $00,$00,$00,$00,$00,$00,$10,$20,$10,$20,$10,$20,$10,$20
; data region $258223-$258223 (unused): byte +$12 of the frame record at $8211 (frame 4 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA
; data region $258224-$2582A4 (sprite): bank 12C: sprite record at $8211 (pointer table at $8001): count byte at +$13 and 32 4-byte sprite entries, read by DrawSpriteRecord
    .byte $20,$F0,$E0,$0D,$00,$F0,$E8,$2E,$00,$F0,$F0,$2E,$00,$F0,$F8,$2E
    .byte $00,$F0,$00,$2E,$00,$F0,$08,$2E,$00,$F0,$10,$2E,$00,$F0,$18,$0D
    .byte $40,$F8,$E0,$2F,$00,$F8,$E8,$30,$00,$F8,$F0,$31,$00,$F8,$F8,$32
    .byte $00,$F8,$00,$33,$00,$F8,$08,$34,$00,$F8,$10,$35,$00,$F8,$18,$36
    .byte $00,$00,$E0,$37,$00,$00,$E8,$38,$00,$00,$F0,$39,$00,$00,$F8,$3A
    .byte $00,$00,$00,$3B,$00,$00,$08,$3C,$00,$00,$10,$3D,$00,$00,$18,$3E
    .byte $00,$08,$E0,$0D,$80,$08,$E8,$2E,$80,$08,$F0,$2E,$80,$08,$F8,$2E
    .byte $80,$08,$00,$2E,$80,$08,$08,$2E,$80,$08,$10,$2E,$80,$08,$18,$0D
    .byte $C0
B12C_82A5:
; data region $2582A5-$2582B6 (table): bank 12C: sprite record at $82A5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 82A7
    .byte $00,$00,$00,$00,$00,$00,$0C,$18,$0C,$18,$0C,$18,$0C,$18
; data region $2582B7-$2582B7 (unused): byte +$12 of the frame record at $82A5 (frame 5 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA
; data region $2582B8-$258300 (sprite): bank 12C: sprite record at $82A5 (pointer table at $8001): count byte at +$13 and 18 4-byte sprite entries, read by DrawSpriteRecord
    .byte $12,$F4,$E8,$1D,$00,$F4,$F0,$1E,$00,$F4,$F8,$1F,$00,$F4,$00,$3F
    .byte $00,$F4,$08,$00,$04,$F4,$10,$22,$00,$FC,$E8,$23,$00,$FC,$F0,$24
    .byte $00,$FC,$F8,$25,$00,$FC,$00,$26,$00,$FC,$08,$01,$04,$FC,$10,$02
    .byte $04,$04,$E8,$29,$00,$04,$F0,$1E,$80,$04,$F8,$2A,$00,$04,$00,$03
    .byte $04,$04,$08,$04,$04,$04,$10,$2D,$00
B12C_8301:
; data region $258301-$258312 (table): bank 12C: sprite record at $8301 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 8303
    .byte $00,$00,$00,$00,$00,$00,$18,$0C,$18,$0C,$18,$0C,$18,$0C
; data region $258313-$258313 (unused): byte +$12 of the frame record at $8301 (frame 6 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA,$12,$E8,$F4,$05,$04,$E8,$FC,$06,$04,$E8,$04,$07,$04,$F0,$F4
    .byte $08,$04,$F0,$FC,$09,$04,$F0,$04,$0A,$04,$F8,$F4,$0B,$04,$F8,$FC
    .byte $0C,$04,$F8,$04,$0D,$04,$00,$F4,$0E,$04,$00,$FC,$0F,$04,$00,$04
    .byte $10,$04,$08,$F4,$11,$04,$08,$FC,$12,$04,$08,$04,$11,$44,$10,$F4
    .byte $13,$04,$10,$FC,$14,$04,$10,$04,$15,$04
B12C_835D:
; data region $25835D-$25836E (table): bank 12C: sprite record at $835D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 835F
    .byte $00,$00,$00,$00,$00,$00,$10,$20,$10,$20,$10,$20,$10,$20
; data region $25836F-$25836F (unused): byte +$12 of the frame record at $835D (frame 7 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA
; data region $258370-$2583F0 (sprite): bank 12C: sprite record at $835D (pointer table at $8001): count byte at +$13 and 32 4-byte sprite entries, read by DrawSpriteRecord
    .byte $20,$F0,$E0,$0D,$00,$F0,$E8,$2E,$00,$F0,$F0,$2E,$00,$F0,$F8,$2E
    .byte $00,$F0,$00,$2E,$00,$F0,$08,$2E,$00,$F0,$10,$2E,$00,$F0,$18,$0D
    .byte $40,$F8,$E0,$16,$04,$F8,$E8,$17,$04,$F8,$F0,$18,$04,$F8,$F8,$19
    .byte $04,$F8,$00,$1A,$04,$F8,$08,$1B,$04,$F8,$10,$1C,$04,$F8,$18,$1D
    .byte $04,$00,$E0,$1E,$04,$00,$E8,$1F,$04,$00,$F0,$20,$04,$00,$F8,$21
    .byte $04,$00,$00,$22,$04,$00,$08,$23,$04,$00,$10,$24,$04,$00,$18,$13
    .byte $40,$08,$E0,$0D,$80,$08,$E8,$2E,$80,$08,$F0,$2E,$80,$08,$F8,$2E
    .byte $80,$08,$00,$2E,$80,$08,$08,$2E,$80,$08,$10,$2E,$80,$08,$18,$0D
    .byte $C0
B12C_83F1:
; data region $2583F1-$2583FF (table): bank 12C: sprite record at $83F1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 83F3
    .byte $00,$00,$00,$00,$00,$00,$0C,$18,$0C,$18,$0C,$18,$0C,$18,$CA,$12
    .byte $F4,$E8,$1D,$00,$F4,$F0,$1E,$00,$F4,$F8,$1F,$00,$F4,$00,$25,$04
    .byte $F4,$08,$26,$04,$F4,$10,$22,$00
; data region $25841D-$25844C (sprite): bank 12C: sprite record at $83F1 (pointer table at $8001): count byte at +$13 and 18 4-byte sprite entries, read by DrawSpriteRecord
    .byte $FC,$E8,$23,$00,$FC,$F0,$24,$00,$FC,$F8,$25,$00,$FC,$00,$26,$00
    .byte $FC,$08,$27,$04,$FC,$10,$28,$04,$04,$E8,$29,$00,$04,$F0,$1E,$80
    .byte $04,$F8,$2A,$00,$04,$00,$29,$04,$04,$08,$2A,$04,$04,$10,$2D,$00
B12C_844D:
; data region $25844D-$25845E (table): bank 12C: sprite record at $844D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 844F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $25845F-$25845F (unused): byte +$12 of the frame record at $844D (frame 9 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA,$04,$F8,$F8,$2B,$04,$F8,$00,$2C,$04,$00,$F8,$2D,$04,$00,$00
    .byte $2E,$04
B12C_8471:
; data region $258471-$258482 (table): bank 12C: sprite record at $8471 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 8473
    .byte $00,$00,$00,$00,$00,$00,$0C,$14,$0C,$14,$0C,$14,$0C,$14
; data region $258483-$258483 (unused): byte +$12 of the frame record at $8471 (frame 10 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA,$0F,$F4,$EC,$2F,$04,$F4,$F4,$30,$04,$F4,$FC,$31,$04,$F4,$04
    .byte $32,$04,$F4,$0C,$33,$04,$FC,$EC,$34,$04,$FC,$F4,$35,$04,$FC,$FC
    .byte $36,$04,$FC,$04,$37,$04,$FC,$0C,$38,$04,$04,$EC,$39,$04,$04,$F4
    .byte $3A,$04,$04,$FC,$3B,$04,$04,$04,$3C,$04,$04,$0C,$3D,$04
B12C_84C1:
; data region $2584C1-$2584D2 (table): bank 12C: sprite record at $84C1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 84C3
    .byte $00,$00,$00,$00,$00,$00,$0C,$18,$0C,$18,$0C,$18,$0C,$18
; data region $2584D3-$2584D3 (unused): byte +$12 of the frame record at $84C1 (frame 11 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA,$12,$F4,$E8,$3E,$04,$F4,$F0,$3F,$04,$F4,$F8,$00,$08,$F4,$00
    .byte $01,$08,$F4,$08,$02,$08,$F4,$10,$03,$08,$FC,$E8,$04,$08,$FC,$F0
    .byte $05,$08,$FC,$F8,$06,$08,$FC,$00,$07,$08,$FC,$08,$08,$08,$FC,$10
    .byte $09,$08,$04,$E8,$0A,$08,$04,$F0,$3F,$84,$04,$F8,$0B,$08,$04,$00
    .byte $0C,$08,$04,$08,$0D,$08,$04,$10,$0E,$08
B12C_851D:
; data region $25851D-$25852E (table): bank 12C: sprite record at $851D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 851F
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08
; data region $25852F-$25852F (unused): byte +$12 of the frame record at $851D (frame 12 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA,$06,$F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8,$0F,$08,$FC,$00
    .byte $10,$08,$04,$F8,$11,$08,$04,$00,$12,$08
B12C_8549:
; data region $258549-$25855A (table): bank 12C: sprite record at $8549 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 854B
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08
; data region $25855B-$25855B (unused): byte +$12 of the frame record at $8549 (frame 13 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA
; data region $25855C-$258573 (sprite): bank 12C: sprite record at $8549 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $06,$F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8,$13,$08,$FC,$00,$14
    .byte $08,$04,$F8,$15,$08,$04,$00,$16,$08
B12C_8575:
    .byte $00,$00
    .addr B12C_896D             ; 8577
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $258593-$25859F (sprite): bank 12C: sprite record at $8575 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $17,$08,$FC,$00,$18,$08,$04,$F8,$15,$08,$04,$00,$16,$08
B12C_85A1:
    .byte $00,$00
    .addr B12C_896D             ; 85A3
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $2585BF-$2585CB (sprite): bank 12C: sprite record at $85A1 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $19,$08,$FC,$00,$1A,$08,$04,$F8,$1B,$08,$04,$00,$1C,$08
B12C_85CD:
    .byte $00,$00
    .addr B12C_896D             ; 85CF
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $2585EB-$2585F7 (sprite): bank 12C: sprite record at $85CD (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $1D,$08,$FC,$00,$1E,$08,$04,$F8,$15,$08,$04,$00,$16,$08
B12C_85F9:
    .byte $00,$00
    .addr B12C_896D             ; 85FB
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $258617-$258623 (sprite): bank 12C: sprite record at $85F9 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $1F,$08,$FC,$00,$20,$08,$04,$F8,$15,$08,$04,$00,$16,$08
B12C_8625:
    .byte $00,$00
    .addr B12C_896D             ; 8627
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $258643-$25864F (sprite): bank 12C: sprite record at $8625 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $21,$08,$FC,$00,$22,$08,$04,$F8,$1B,$08,$04,$00,$1C,$08
B12C_8651:
    .byte $00,$00
    .addr B12C_896D             ; 8653
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $25866F-$25867B (sprite): bank 12C: sprite record at $8651 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $1F,$08,$FC,$00,$23,$08,$04,$F8,$15,$08,$04,$00,$16,$08
B12C_867D:
    .byte $00,$00
    .addr B12C_896D             ; 867F
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $25869B-$2586A7 (sprite): bank 12C: sprite record at $867D (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $1D,$08,$FC,$00,$24,$08,$04,$F8,$15,$08,$04,$00,$16,$08
B12C_86A9:
    .byte $00,$00
    .addr B12C_896D             ; 86AB
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $2586C7-$2586D3 (sprite): bank 12C: sprite record at $86A9 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $25,$08,$FC,$00,$26,$08,$04,$F8,$27,$08,$04,$00,$16,$08
B12C_86D5:
    .byte $00,$00
    .addr B12C_896D             ; 86D7
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $2586F3-$2586FF (sprite): bank 12C: sprite record at $86D5 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $28,$08,$FC,$00,$29,$08,$04,$F8,$2A,$08,$04,$00,$2B,$08
B12C_8701:
    .byte $00,$00
    .addr B12C_896D             ; 8703
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $25871F-$25872B (sprite): bank 12C: sprite record at $8701 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $2C,$08,$FC,$00,$14,$08,$04,$F8,$27,$08,$04,$00,$16,$08
B12C_872D:
    .byte $00,$00
    .addr B12C_896D             ; 872F
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $25874B-$258757 (sprite): bank 12C: sprite record at $872D (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $2D,$08,$FC,$00,$18,$08,$04,$F8,$27,$08,$04,$00,$16,$08
B12C_8759:
    .byte $00,$00
    .addr B12C_896D             ; 875B
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $258777-$258783 (sprite): bank 12C: sprite record at $8759 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $2E,$08,$FC,$00,$2F,$08,$04,$F8,$30,$08,$04,$00,$1C,$08
B12C_8785:
    .byte $00,$00
    .addr B12C_896D             ; 8787
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $2587A3-$2587AF (sprite): bank 12C: sprite record at $8785 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $31,$08,$FC,$00,$1E,$08,$04,$F8,$27,$08,$04,$00,$16,$08
B12C_87B1:
    .byte $00,$00
    .addr B12C_896D             ; 87B3
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $2587CF-$2587DB (sprite): bank 12C: sprite record at $87B1 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $32,$08,$FC,$00,$20,$08,$04,$F8,$27,$08,$04,$00,$16,$08
B12C_87DD:
    .byte $00,$00
    .addr B12C_896D             ; 87DF
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $2587FB-$2587FF (sprite): bank 12C: sprite record at $87DD (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $33,$08,$FC,$00,$22,$08
; data region $258801-$258807 (sprite): bank 12C: sprite record at $87DD (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$30,$08,$04,$00,$1C,$08
B12C_8809:
    .byte $00,$00
    .addr B12C_896D             ; 880B
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $258827-$258833 (sprite): bank 12C: sprite record at $8809 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $32,$08,$FC,$00,$23,$08,$04,$F8,$27,$08,$04,$00,$16,$08
B12C_8835:
    .byte $00,$00
    .addr B12C_896D             ; 8837
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $258853-$25885F (sprite): bank 12C: sprite record at $8835 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $31,$08,$FC,$00,$24,$08,$04,$F8,$27,$08,$04,$00,$16,$08
B12C_8861:
    .byte $00,$00
    .addr B12C_896D             ; 8863
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $25887F-$25888B (sprite): bank 12C: sprite record at $8861 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $34,$08,$FC,$00,$26,$08,$04,$F8,$15,$08,$04,$00,$16,$08
B12C_888D:
    .byte $00,$00
    .addr B12C_896D             ; 888F
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8
; data region $2588AB-$2588B8 (sprite): bank 12C: sprite record at $888D (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $35,$08,$FC,$00,$10,$08,$04,$F8,$11,$08,$04,$00,$12,$08
B12C_88B9:
; data region $2588B9-$2588CA (table): bank 12C: sprite record at $88B9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$00,$00
    .addr B12C_897D             ; 88BD
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $2588CB-$2588CB (unused): byte +$12 of the frame record at $88B9 (frame 33 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA,$04,$F8,$F8,$36,$09,$F8,$00,$37,$09,$00,$F8,$38,$09,$00,$00
    .byte $39,$09
B12C_88DD:
; data region $2588DD-$2588EE (table): bank 12C: sprite record at $88DD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$00,$00
    .addr B12C_897D             ; 88E1
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $2588EF-$2588EF (unused): byte +$12 of the frame record at $88DD (frame 34 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA,$04,$F8,$F8,$3A,$09,$F8,$00,$3B,$09,$00,$F8,$3C,$09,$00,$00
    .byte $3D,$09
B12C_8901:
; data region $258901-$258901 (table): bank 12C: sprite record at $8901 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00
; data region $258902-$258902 (table): bank 12C $8902: byte +1 of the frame record at $8901 (frame 35 of the pointer table at $8001, word at $8047): the high byte ($00) of its CHR bank word, read by LDA ($04),Y at $FA4D (Y = 1, INY at $FA4C) in SetObjectChrBanks when the record is drawn through DrawObject, like the same byte of the other frame records; no recording draws this frame (byte +0 at $8901 and the header bytes from $8903 have no read flag): the read flag in the log is only the discarded read of the page-crossing BCC at $89FD; the rest of the header is noted at $8901 and $8903
    .byte $00
; data region $258903-$258912 (table): bank 12C: sprite record at $8901 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_897D             ; 8905
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $258913-$258913 (unused): byte +$12 of the frame record at $8901 (frame 35 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA,$04,$F8,$F8,$3E,$09,$F8,$00,$3F,$09,$00,$F8,$00,$0D,$00,$00
    .byte $01,$0D
B12C_8925:
; data region $258925-$258936 (table): bank 12C: sprite record at $8925 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$00,$00
    .addr B12C_897D             ; 8929
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $258937-$258937 (unused): byte +$12 of the frame record at $8925 (frame 36 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA,$04,$F8,$F8,$02,$0D,$F8,$00,$03,$0D,$00,$F8,$04,$0D,$00,$00
    .byte $05,$0D
B12C_8949:
; data region $258949-$25895A (table): bank 12C: sprite record at $8949 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$00,$00
    .addr B12C_897D             ; 894D
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $25895B-$25895B (unused): byte +$12 of the frame record at $8949 (frame 37 of the table at $8001), $CA in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $CA,$04,$F8,$F8,$06,$0D,$F8,$00,$07,$0D,$00,$F8,$08,$0D,$00,$00
    .byte $09,$0D
B12C_896D:
    .byte $2B,$0E,$2A,$02,$12,$19,$20,$25,$27,$22,$36,$17,$37,$35,$23,$13
B12C_897D:
    .byte $02,$12,$20,$2B,$38,$27,$23,$13,$25,$35,$3C,$36,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
StopAllChannels:
; clears the channel sound numbers $0507-$050C and $056A, then SilenceApu
    LDA #$00                    ; 89AD
    STX SndPtr                  ; 89AF
    TAX                         ; 89B1
B12C_89B2:
    STA SndChanSound,X          ; 89B2
    INX                         ; 89B5
    CPX #$06                    ; 89B6
    BCC B12C_89B2               ; 89B8
    STA SndFrameDivider         ; 89BA
    LDX SndPtr                  ; 89BD
SilenceApu:
; triangle off, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; 89BF
    STA SND_CHN                 ; 89C1
    LDA #$00                    ; 89C4
    STA TRI_LINEAR              ; 89C6
    LDA #$0F                    ; 89C9
    STA SND_CHN                 ; 89CB
    LDA #$30                    ; 89CE
    STA SQ1_VOL                 ; 89D0
    JSR ApuWriteDelay           ; 89D3
    STA SQ2_VOL                 ; 89D6
    JSR ApuWriteDelay           ; 89D9
    STA NOISE_VOL               ; 89DC
    JSR ApuWriteDelay           ; 89DF
    LDA #$7F                    ; 89E2
    JSR ApuWriteDelay           ; 89E4
    STA SQ1_SWEEP               ; 89E7
    JSR ApuWriteDelay           ; 89EA
    STA SQ2_SWEEP               ; 89ED
    RTS                         ; 89F0
StartSound:
; A = sound number ($055E); $37+ goes to the DMC sample path, $28+ stops all channels first; per-channel data pointers $0525/$052B from the sound's header, if its number is not below the channel's current one ($0507,X)
    STA SndCurSound             ; 89F1
    CMP #$37                    ; 89F4
    BCC B12C_89FB               ; 89F6
    JMP PlayDmcSample           ; 89F8
B12C_89FB:
    CMP #$28                    ; 89FB
    BCC B12C_8A02               ; 89FD
    JSR StopAllChannels         ; 89FF
B12C_8A02:
    JMP B12C_8A05               ; 8A02
B12C_8A05:
    STX SndScratch              ; 8A05
    STY SndScratch+1            ; 8A07
    LDA SndCurSound             ; 8A09
    ASL A                       ; 8A0C
    TAY                         ; 8A0D
    LDA B12C_9A78,Y             ; 8A0E
    STA SndHeaderPtr            ; 8A11
    INY                         ; 8A13
    LDA B12C_9A78,Y             ; 8A14
    STA SndHeaderPtr+1          ; 8A17
    LDY #$00                    ; 8A19
    LDA (SndHeaderPtr),Y        ; 8A1B
    STA SndTrackCount           ; 8A1D
B12C_8A1F:
    INY                         ; 8A1F
    LDA (SndHeaderPtr),Y        ; 8A20
    TAX                         ; 8A22
    LDA SndCurSound             ; 8A23
    CMP SndChanSound,X          ; 8A26
    BCS B12C_8A30               ; 8A29
    INY                         ; 8A2B
    INY                         ; 8A2C
    JMP B12C_8A96               ; 8A2D
B12C_8A30:
    INY                         ; 8A30
    LDA (SndHeaderPtr),Y        ; 8A31
    STA SndStreamLo,X           ; 8A33
    STA SndTrackPtr             ; 8A36
    INY                         ; 8A38
    LDA (SndHeaderPtr),Y        ; 8A39
    STA SndStreamHi,X           ; 8A3B
    STA SndTrackPtr+1           ; 8A3E
    LDA #$00                    ; 8A40
    STA SndLoopCount,X          ; 8A42
    LDA #$01                    ; 8A45
    STA SndNoteTimer,X          ; 8A47
    CPX #$03                    ; 8A4A
    BEQ B12C_8A7A               ; 8A4C
    LDA #$F8                    ; 8A4E
    STA SndPeriodHiLast,X       ; 8A50
    CPX #$05                    ; 8A53
    BEQ B12C_8A7A               ; 8A55
    LDA #$00                    ; 8A57
    STA SndChanMode,X           ; 8A59
    STA SndVolumeLimit,X        ; 8A5C
    STA SndPeriodOffset,X       ; 8A5F
    CPX #$04                    ; 8A62
    BEQ B12C_8A7A               ; 8A64
    STA SndTranspose,X          ; 8A66
    CPX #$02                    ; 8A69
    BEQ B12C_8A7A               ; 8A6B
    STA SndAltDuty,X            ; 8A6D
    LDA #$01                    ; 8A70
    STA SndPitchEnvDelay,X      ; 8A72
    LDA #$80                    ; 8A75
    STA SndEchoMode,X           ; 8A77
B12C_8A7A:
    STY SndPtr                  ; 8A7A
    LDY #$00                    ; 8A7C
    LDA (SndTrackPtr),Y         ; 8A7E
    INY                         ; 8A80
    CMP #$10                    ; 8A81
    BCC B12C_8A8A               ; 8A83
    CPX #$04                    ; 8A85
    BEQ B12C_8A8A               ; 8A87
    DEY                         ; 8A89
B12C_8A8A:
    TYA                         ; 8A8A
    STA SndChanFlags,X          ; 8A8B
    LDY SndPtr                  ; 8A8E
    LDA SndCurSound             ; 8A90
    STA SndChanSound,X          ; 8A93
B12C_8A96:
    DEC SndTrackCount           ; 8A96
    BMI B12C_8A9D               ; 8A98
    JMP B12C_8A1F               ; 8A9A
B12C_8A9D:
    LDX SndScratch              ; 8A9D
    LDY SndScratch+1            ; 8A9F
    RTS                         ; 8AA1
; data region $258AA2-$258AA2 (unused): bank 12C $8AA2: first byte (STA opcode) of the sound driver's mute routine at $8AA2 (STA $055D / CMP #$00 / BEQ $8AAC / JMP $89BF / LDA $050B / BNE $8ABD / LDA $0507 / BEQ $8ABD / LDX #$00 / LDY #$00 / JSR $8AC8 / RTS; the rest is noted at $8AA3); its only caller is the JSR $8AA2 at $8B0C in the sound driver's frame-divider entry $8AEE (LDA $056A / BEQ / INC ... RTS, then at $8B04 the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 128-12F gives $8AEE or $8B04 (the live driver enters at $8B0F, the instruction after that JSR), and none gives an address inside the routine; the read flag in the log is only the discarded read after the RTS at $8AA1
    .byte $8D
; data region $258AA3-$258ABD (unused): code: ApplySoundMute (STA $055D / CMP #0 / BEQ / JMP $89BF / ... JSR $8AC8 / RTS), the same code as ApplySoundMute in Fungi (file $0580F6); its only caller is the JSR $8AA2 in the uncalled entry at $8AEE
    .byte $5D,$05,$C9,$00,$F0,$03,$4C,$BF,$89,$AD,$0B,$05,$D0,$0C,$AD,$07
    .byte $05,$F0,$07,$A2,$00,$A0,$00,$20,$C8,$8A,$60
B12C_8ABE:
    LDA #$30                    ; 8ABE
    STA SQ1_VOL,X               ; 8AC0
    JSR ApuWriteDelay           ; 8AC3
    BNE B12C_8ADA               ; 8AC6
RestoreMusicChannel:
; after the square-1 effect channel stops: rewrites channel 0's volume and period registers unless it is resting ($0513 & $41, $0569)
    LDA SndChanFlags,X          ; 8AC8
    AND #$41                    ; 8ACB
    ORA SndMuteFlag             ; 8ACD
    BNE B12C_8ABE               ; 8AD0
    LDA SndChanVolume,X         ; 8AD2
    JSR RewriteChannelVolume    ; 8AD5
    LDX #$00                    ; 8AD8
B12C_8ADA:
    LDA SndPeriodLoLast,X       ; 8ADA
    STA SQ1_LO,Y                ; 8ADD
    JSR ApuWriteDelay           ; 8AE0
    LDA SndPeriodHiLast,X       ; 8AE3
    ORA #$08                    ; 8AE6
    STA SQ1_HI,Y                ; 8AE8
    JMP ApuWriteDelay           ; 8AEB
; data region $258AEE-$258B0E (unused): code: the sound driver's frame-divider entry (LDA $056A / BEQ / INC $0570 ... RTS, then the mute check with JSR $8AA2) that falls into UpdateSoundChannels, the same code as the never-run library entry at $8142 in Fungi (file $058142); no JSR/JMP or pointer to $8AEE in the module's banks
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$A2
    .byte $8A
UpdateSoundChannels:
; UpdateSoundChannel for each of the 6 channels whose $0507,X is not 0
    LDX #$00                    ; 8B0F
    LDY #$00                    ; 8B11
B12C_8B13:
    STX SndCurChannel           ; 8B13
    STY SndCurRegOffset         ; 8B16
    LDA SndChanSound,X          ; 8B19
    BEQ B12C_8B21               ; 8B1C
    JSR UpdateSoundChannel      ; 8B1E
B12C_8B21:
    INX                         ; 8B21
    CPX #$06                    ; 8B22
    BEQ B12C_8B2D               ; 8B24
    LDA B12C_9773,X             ; 8B26
    TAY                         ; 8B29
    JMP B12C_8B13               ; 8B2A
B12C_8B2D:
    RTS                         ; 8B2D
UpdateSoundChannel:
; counts down the note length $0501,X; at 0 reads the next command from ($0525/$052B,X)
    JSR SelectSoundStubY        ; 8B2E
    LDA SndMuteFlag             ; 8B31
    BEQ B12C_8B3D               ; 8B34
    LDA SndChanSound,X          ; 8B36
    CMP #$27                    ; 8B39
    BNE B12C_8B2D               ; 8B3B
B12C_8B3D:
    DEC SndNoteTimer,X          ; 8B3D
    BNE B12C_8B54               ; 8B40
    LDY #$00                    ; 8B42
    LDA SndStreamLo,X           ; 8B44
    STA SndStreamPtr            ; 8B47
    LDA SndStreamHi,X           ; 8B49
    STA SndStreamPtr+1          ; 8B4C
    LDA SndChanFlags,X          ; 8B4E
    JMP ReadChannelCommand      ; 8B51
B12C_8B54:
    CPX #$02                    ; 8B54
    BEQ B12C_8BC9               ; 8B56
    BCS B12C_8B2D               ; 8B58
    LDA SndChanFlags,X          ; 8B5A
    AND #$41                    ; 8B5D
    BNE B12C_8B2D               ; 8B5F
    LDA SndEchoMode,X           ; 8B61
    BMI B12C_8B8A               ; 8B64
    LDA SndChanTempo,X          ; 8B66
    STA SndPtr                  ; 8B69
    LDA SndEchoMode,X           ; 8B6B
    AND #$10                    ; 8B6E
    BEQ B12C_8B77               ; 8B70
    LDA SndPtr                  ; 8B72
    ASL A                       ; 8B74
    STA SndPtr                  ; 8B75
B12C_8B77:
    LDA SndNoteTimer,X          ; 8B77
B12C_8B7A:
    SEC                         ; 8B7A
    SBC SndPtr                  ; 8B7B
    BEQ B12C_8BB9               ; 8B7D
    BCS B12C_8B7A               ; 8B7F
B12C_8B81:
    LDA SndChanFlags,X          ; 8B81
    AND #$06                    ; 8B84
    CMP #$06                    ; 8B86
    BEQ B12C_8B99               ; 8B88
B12C_8B8A:
    LDA SndChanMode,X           ; 8B8A
    AND #$10                    ; 8B8D
    BEQ B12C_8B99               ; 8B8F
    DEC SndPitchEnvDelay,X      ; 8B91
    BNE B12C_8B99               ; 8B94
    INC SndPitchEnvDelay,X      ; 8B96
B12C_8B99:
    DEC SndVolEnvDelay,X        ; 8B99
    BNE B12C_8BB8               ; 8B9C
    INC SndVolEnvDelay,X        ; 8B9E
    JSR CheckNoteRelease        ; 8BA1
    LDA SndChanFlags,X          ; 8BA4
    AND #$06                    ; 8BA7
    TAY                         ; 8BA9
    LDA B12C_9779,Y             ; 8BAA
    STA SndPtr                  ; 8BAD
    INY                         ; 8BAF
    LDA B12C_9779,Y             ; 8BB0
    STA SndPtr+1                ; 8BB3
    JMP (SndPtr)                ; 8BB5
B12C_8BB8:
    RTS                         ; 8BB8
B12C_8BB9:
    LDA SndNotePeriodLo,X       ; 8BB9
    STA SndPeriod               ; 8BBC
    LDA SndNotePeriodHi,X       ; 8BBE
    STA SndPeriod+1             ; 8BC1
    JSR RecordPeriodHistory     ; 8BC3
    JMP B12C_8B81               ; 8BC6
B12C_8BC9:
    INC SndTriangleTick         ; 8BC9
    LDA SndTriangleTick         ; 8BCC
    AND #$40                    ; 8BCF
    BNE B12C_8BF4               ; 8BD1
    LDA SndTriangleTick         ; 8BD3
    AND #$0F                    ; 8BD6
    BNE B12C_8BF4               ; 8BD8
    LDA SndNoteLevel,X          ; 8BDA
    BEQ B12C_8BF4               ; 8BDD
    CMP #$80                    ; 8BDF
    BCS B12C_8BF4               ; 8BE1
    LDA SndTriLinear            ; 8BE3
    SEC                         ; 8BE6
    SBC #$40                    ; 8BE7
    BCC B12C_8BF4               ; 8BE9
    STA SndTriLinear            ; 8BEB
    STA TRI_LINEAR              ; 8BEE
    JSR ApuWriteDelay           ; 8BF1
B12C_8BF4:
    RTS                         ; 8BF4
UpdateVolumeEnvelope:
; volume envelope $0597,X (pointer table) step $059B,X to the channel volume
    LDA SndVolEnvelope,X        ; 8BF5
    ASL A                       ; 8BF8
    TAY                         ; 8BF9
    LDA B12C_97F1,Y             ; 8BFA
    STA SndPtr                  ; 8BFD
    INY                         ; 8BFF
    LDA B12C_97F1,Y             ; 8C00
    STA SndPtr+1                ; 8C03
B12C_8C05:
    LDA SndVolEnvStep,X         ; 8C05
    TAY                         ; 8C08
    LDA (SndPtr),Y              ; 8C09
    CMP #$FB                    ; 8C0B
    BCS B12C_8C6A               ; 8C0D
    CMP #$10                    ; 8C0F
    BCC B12C_8C1A               ; 8C11
    LSR A                       ; 8C13
    LSR A                       ; 8C14
    LSR A                       ; 8C15
    LSR A                       ; 8C16
    STA SndVolEnvDelay,X        ; 8C17
B12C_8C1A:
    INC SndVolEnvStep,X         ; 8C1A
    LDA (SndPtr),Y              ; 8C1D
    AND #$0F                    ; 8C1F
    BEQ WriteChannelVolume      ; 8C21
    SEC                         ; 8C23
    SBC SndVolumeDrop,X         ; 8C24
    BCC B12C_8C2D               ; 8C27
    BEQ B12C_8C2D               ; 8C29
    BNE WriteChannelVolume      ; 8C2B
B12C_8C2D:
    LDA #$01                    ; 8C2D
WriteChannelVolume:
; A to $055B,X, limited by $056D,X, ORed with $0567,X duty and written to SQ1_VOL+X
    STA SndChanVolume,X         ; 8C2F
RewriteChannelVolume:
; A ORed with the level $055B,X, limited by $056D,X, with duty $0567,X to SQ1_VOL+X
    ORA SndChanVolume,X         ; 8C32
    BEQ B12C_8C3F               ; 8C35
    SEC                         ; 8C37
    SBC SndVolumeLimit,X        ; 8C38
    BCC B12C_8C5C               ; 8C3B
    BEQ B12C_8C5C               ; 8C3D
B12C_8C3F:
    STA SndPtr                  ; 8C3F
    LDA SndChanMode,X           ; 8C41
    AND #$20                    ; 8C44
    BNE B12C_8C60               ; 8C46
    LDA SndPtr                  ; 8C48
    ORA SndChanDuty,X           ; 8C4A
B12C_8C4D:
    JSR GetChannelApuOffset     ; 8C4D
    BCS B12C_8C58               ; 8C50
    STA SQ1_VOL,X               ; 8C52
    JSR ApuWriteDelay           ; 8C55
B12C_8C58:
    LDX SndCurChannel           ; 8C58
    RTS                         ; 8C5B
B12C_8C5C:
    LDA #$01                    ; 8C5C
    BNE B12C_8C3F               ; 8C5E
B12C_8C60:
    LDA SndAltDuty,X            ; 8C60
    AND #$F0                    ; 8C63
    ORA SndPtr                  ; 8C65
    JMP B12C_8C4D               ; 8C67
B12C_8C6A:
    CMP #$FE                    ; 8C6A
    BEQ B12C_8C7C               ; 8C6C
    BCS B12C_8CEF               ; 8C6E
    INC SndVolEnvStep,X         ; 8C70
    LDA SndVolEnvStep,X         ; 8C73
    STA SndVolEnvLoopStep,X     ; 8C76
    JMP B12C_8C05               ; 8C79
B12C_8C7C:
    INY                         ; 8C7C
    INC SndVolEnvLoopCount,X    ; 8C7D
    LDA (SndPtr),Y              ; 8C80
    CMP SndVolEnvLoopCount,X    ; 8C82
    BNE B12C_8C98               ; 8C85
    LDA #$00                    ; 8C87
    STA SndVolEnvLoopCount,X    ; 8C89
    STA SndVolEnvLoopStep,X     ; 8C8C
    INC SndVolEnvStep,X         ; 8C8F
    INC SndVolEnvStep,X         ; 8C92
    JMP B12C_8C05               ; 8C95
B12C_8C98:
    LDA SndVolEnvLoopStep,X     ; 8C98
    STA SndVolEnvStep,X         ; 8C9B
    JMP B12C_8C05               ; 8C9E
B12C_8CA1:
; data region $258CA1-$258CB4 (code): sound driver code, reached from the jump tables at $9779, $9781, $978D, $939F or from decoded driver code by branches and calls
    DEC SndVolEnvStep,X         ; 8CA1
    BMI B12C_8CEF               ; 8CA4
    DEC SndChanVolume,X         ; 8CA6
    BMI B12C_8CB1               ; 8CA9
    LDA SndChanVolume,X         ; 8CAB
    JMP WriteChannelVolume      ; 8CAE
B12C_8CB1:
    INC SndChanVolume,X         ; 8CB1
    RTS                         ; 8CB4
B12C_8CB5:
    LDA SndChanFlags,X          ; 8CB5
    AND #$02                    ; 8CB8
    BNE B12C_8D06               ; 8CBA
CheckNoteRelease:
; once the time left $0501,X falls below $05A1,X, sets the release bits (6) in $0513,X
    LDA SndChanFlags,X          ; 8CBC
    AND #$06                    ; 8CBF
    CMP #$06                    ; 8CC1
    BEQ B12C_8CF9               ; 8CC3
    LDA SndNoteTimer,X          ; 8CC5
    CMP SndReleaseTime,X        ; 8CC8
    BCS B12C_8CF9               ; 8CCB
    LDA SndChanFlags,X          ; 8CCD
    ORA #$06                    ; 8CD0
    STA SndChanFlags,X          ; 8CD2
    LDA SndAltDuty,X            ; 8CD5
    AND #$0C                    ; 8CD8
    BNE B12C_8CFA               ; 8CDA
    JMP SelectReleaseVolumeFlags; 8CDC
SelectReleaseVolumeFlags:
; at the release: sets $0572,X bit 5 if bit 1 of $05B9,X is set
    LDA SndAltDuty,X            ; 8CDF
    AND #$02                    ; 8CE2
    BEQ B12C_8CEE               ; 8CE4
    LDA SndChanMode,X           ; 8CE6
    ORA #$20                    ; 8CE9
    STA SndChanMode,X           ; 8CEB
B12C_8CEE:
    RTS                         ; 8CEE
B12C_8CEF:
    LDA SndChanFlags,X          ; 8CEF
    ORA #$04                    ; 8CF2
    AND #$FD                    ; 8CF4
    STA SndChanFlags,X          ; 8CF6
B12C_8CF9:
    RTS                         ; 8CF9
B12C_8CFA:
    LSR A                       ; 8CFA
    LSR A                       ; 8CFB
    STA SndPtr                  ; 8CFC
    JSR SelectReleaseVolumeFlags; 8CFE
    LDA SndPtr                  ; 8D01
    JMP WriteChannelVolume      ; 8D03
B12C_8D06:
    LDA SndEchoMode,X           ; 8D06
    BMI B12C_8D35               ; 8D09
    STY SndPtr                  ; 8D0B
    LDA SndEchoMode,X           ; 8D0D
    AND #$0F                    ; 8D10
    STA SndScratch              ; 8D12
    LDA SndPeriodHistIndex,X    ; 8D14
    SEC                         ; 8D17
    SBC #$01                    ; 8D18
    AND #$03                    ; 8D1A
    SEC                         ; 8D1C
    SBC SndScratch              ; 8D1D
    AND #$03                    ; 8D1F
    CPX #$01                    ; 8D21
    BNE B12C_8D27               ; 8D23
    ORA #$04                    ; 8D25
B12C_8D27:
    TAY                         ; 8D27
    LDA SndPeriodHistLo,Y       ; 8D28
    STA SndPeriod               ; 8D2B
    LDA SndPeriodHistHi,Y       ; 8D2D
    STA SndPeriod+1             ; 8D30
    JSR WritePeriodRegisters    ; 8D32
B12C_8D35:
    LDA SndAltDuty,X            ; 8D35
    AND #$0C                    ; 8D38
    BNE B12C_8CF9               ; 8D3A
    LDA SndVolEnvelope,X        ; 8D3C
    BMI B12C_8D66               ; 8D3F
    LDA SndVolEnvStep,X         ; 8D41
    BMI B12C_8D66               ; 8D44
    DEC SndFadeTimer,X          ; 8D46
    BEQ B12C_8D4E               ; 8D49
    JMP UpdateVolumeEnvelope    ; 8D4B
B12C_8D4E:
    INC SndVolumeDrop,X         ; 8D4E
    LDA SndVolumeDrop,X         ; 8D51
    CMP #$10                    ; 8D54
    BCC B12C_8D5D               ; 8D56
    LDA #$0F                    ; 8D58
    STA SndVolumeDrop,X         ; 8D5A
B12C_8D5D:
    LDA SndFadeRate,X           ; 8D5D
    STA SndFadeTimer,X          ; 8D60
    JMP UpdateVolumeEnvelope    ; 8D63
B12C_8D66:
    DEC SndFadeTimer,X          ; 8D66
    BNE B12C_8CF9               ; 8D69
    LDA SndFadeRate,X           ; 8D6B
    STA SndFadeTimer,X          ; 8D6E
    DEC SndChanVolume,X         ; 8D71
    BMI B12C_8D7F               ; 8D74
    LDA #$01                    ; 8D76
    CMP SndChanVolume,X         ; 8D78
    BEQ B12C_8D7F               ; 8D7B
    BCS B12C_8D85               ; 8D7D
B12C_8D7F:
    LDA SndChanVolume,X         ; 8D7F
    JMP RewriteChannelVolume    ; 8D82
B12C_8D85:
    INC SndChanVolume,X         ; 8D85
    RTS                         ; 8D88
StepPitchEnvelope:
; pitch-envelope table (index $05B1,X, position $05B3,X): step * $05AF,X added to or taken from the base period; $FB-$FF loop/end codes
    LDA SndPitchEnvelope,X      ; 8D89
    ASL A                       ; 8D8C
    TAY                         ; 8D8D
    LDA B12C_97F1,Y             ; 8D8E
    STA SndPtr                  ; 8D91
    INY                         ; 8D93
    LDA B12C_97F1,Y             ; 8D94
    STA SndPtr+1                ; 8D97
    LDA SndPitchEnvStep,X       ; 8D99
    TAY                         ; 8D9C
    LDA (SndPtr),Y              ; 8D9D
    CMP #$FB                    ; 8D9F
    BCS B12C_8E15               ; 8DA1
    CMP #$10                    ; 8DA3
    BCC B12C_8DAE               ; 8DA5
    LSR A                       ; 8DA7
    LSR A                       ; 8DA8
    LSR A                       ; 8DA9
    LSR A                       ; 8DAA
    STA SndPitchEnvDelay,X      ; 8DAB
B12C_8DAE:
    INC SndPitchEnvStep,X       ; 8DAE
    LDA (SndPtr),Y              ; 8DB1
    AND #$0F                    ; 8DB3
    STA SndPtr                  ; 8DB5
    CMP #$08                    ; 8DB7
    BCS B12C_8DC2               ; 8DB9
    JSR ScalePitchStep          ; 8DBB
    JSR AddToBasePeriod         ; 8DBE
    RTS                         ; 8DC1
B12C_8DC2:
    LDA #$10                    ; 8DC2
    SEC                         ; 8DC4
    SBC SndPtr                  ; 8DC5
    STA SndPtr                  ; 8DC7
    JSR ScalePitchStep          ; 8DC9
    JSR SubtractFromBasePeriod  ; 8DCC
    RTS                         ; 8DCF
ScalePitchStep:
; $F2 = $F2 * $05AF,X by repeated addition
    LDA SndPitchEnvScale,X      ; 8DD0
    TAX                         ; 8DD3
    LDA SndPtr                  ; 8DD4
B12C_8DD6:
    DEX                         ; 8DD6
    BEQ B12C_8DDF               ; 8DD7
    CLC                         ; 8DD9
    ADC SndPtr                  ; 8DDA
    JMP B12C_8DD6               ; 8DDC
B12C_8DDF:
    LDX SndCurChannel           ; 8DDF
    STA SndPtr                  ; 8DE2
    RTS                         ; 8DE4
AddToBasePeriod:
; $FC/$FD = base period $0591/$0594,X + A
    CLC                         ; 8DE5
    ADC SndNotePeriodLo,X       ; 8DE6
    STA SndPeriod               ; 8DE9
    BCC B12C_8DF5               ; 8DEB
    LDA SndNotePeriodHi,X       ; 8DED
    STA SndPeriod+1             ; 8DF0
    INC SndPeriod+1             ; 8DF2
    RTS                         ; 8DF4
B12C_8DF5:
    LDA SndNotePeriodHi,X       ; 8DF5
    STA SndPeriod+1             ; 8DF8
    RTS                         ; 8DFA
SubtractFromBasePeriod:
; $FC/$FD = base period $0591/$0594,X - $F2
    LDA SndNotePeriodLo,X       ; 8DFB
    SEC                         ; 8DFE
    SBC SndPtr                  ; 8DFF
    BCS B12C_8E0D               ; 8E01
    STA SndPeriod               ; 8E03
    LDA SndNotePeriodHi,X       ; 8E05
    STA SndPeriod+1             ; 8E08
    DEC SndPeriod+1             ; 8E0A
    RTS                         ; 8E0C
B12C_8E0D:
    STA SndPeriod               ; 8E0D
    LDA SndNotePeriodHi,X       ; 8E0F
    STA SndPeriod+1             ; 8E12
    RTS                         ; 8E14
B12C_8E15:
    CMP #$FE                    ; 8E15
    BEQ B12C_8E27               ; 8E17
    BCS B12C_8E4C               ; 8E19
    INC SndPitchEnvStep,X       ; 8E1B
    LDA SndPitchEnvStep,X       ; 8E1E
    STA SndPitchEnvLoopStep,X   ; 8E21
    JMP StepPitchEnvelope       ; 8E24
B12C_8E27:
    INY                         ; 8E27
    INC SndPitchEnvLoopCount,X  ; 8E28
    LDA (SndPtr),Y              ; 8E2B
    CMP SndPitchEnvLoopCount,X  ; 8E2D
    BNE B12C_8E43               ; 8E30
    LDA #$00                    ; 8E32
    STA SndPitchEnvLoopCount,X  ; 8E34
    STA SndPitchEnvLoopStep,X   ; 8E37
    INC SndPitchEnvStep,X       ; 8E3A
    INC SndPitchEnvStep,X       ; 8E3D
    JMP StepPitchEnvelope       ; 8E40
B12C_8E43:
    LDA SndPitchEnvLoopStep,X   ; 8E43
    STA SndPitchEnvStep,X       ; 8E46
    JMP StepPitchEnvelope       ; 8E49
B12C_8E4C:
    LDA #$FF                    ; 8E4C
    STA SndPitchEnvDelay,X      ; 8E4E
    RTS                         ; 8E51
ReadChannelCommand:
; dispatches the command byte at ($F0),Y: notes, $C0-$F0 commands through a pointer table, flow commands
    LSR A                       ; 8E52
    BCC ParseCommandsFormat0    ; 8E53
    JMP ParseCommandsFormat1    ; 8E55
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a four-word pointer table, other bytes are notes (StartNote); the noise channel has its own $Dx/$Ex/$Fx decoding (same code as ParseCommandsFormat0 in other games); Smart Monkey bank 0EC $84AC
    LDA SndCurChannel           ; 8E58
    CMP #$03                    ; 8E5B
    BEQ B12C_8E85               ; 8E5D
    LDA (SndStreamPtr),Y        ; 8E5F
    AND #$F0                    ; 8E61
    CMP #$C0                    ; 8E63
    BCS B12C_8E6A               ; 8E65
    JMP StartChannelNote        ; 8E67
B12C_8E6A:
    AND #$30                    ; 8E6A
    LSR A                       ; 8E6C
    LSR A                       ; 8E6D
    LSR A                       ; 8E6E
    TAX                         ; 8E6F
    LDA B12C_978D,X             ; 8E70
    STA SndPtr                  ; 8E73
    INX                         ; 8E75
    LDA B12C_978D,X             ; 8E76
    STA SndPtr+1                ; 8E79
    LDX SndCurChannel           ; 8E7B
    LDA (SndStreamPtr),Y        ; 8E7E
    AND #$0F                    ; 8E80
    JMP (SndPtr)                ; 8E82
B12C_8E85:
    LDA (SndStreamPtr),Y        ; 8E85
    AND #$F0                    ; 8E87
    CMP #$F0                    ; 8E89
    BNE B12C_8E9B               ; 8E8B
    LDA (SndStreamPtr),Y        ; 8E8D
    AND #$0F                    ; 8E8F
    CMP #$0B                    ; 8E91
    BCS B12C_8E98               ; 8E93
    JMP SetNoteLength           ; 8E95
B12C_8E98:
    JMP RunChannelFlowCommand   ; 8E98
B12C_8E9B:
    CMP #$E0                    ; 8E9B
    BEQ B12C_8EE1               ; 8E9D
    CMP #$D0                    ; 8E9F
    BEQ B12C_8EA6               ; 8EA1
    JMP SetNoteLength           ; 8EA3
B12C_8EA6:
    LDA (SndStreamPtr),Y        ; 8EA6
    AND #$0F                    ; 8EA8
    STA SndChanTempo,X          ; 8EAA
    LDA SndChanFlags,X          ; 8EAD
    AND #$7F                    ; 8EB0
    STA SndChanFlags,X          ; 8EB2
    INY                         ; 8EB5
    JMP B12C_8E85               ; 8EB6
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA (SndStreamPtr),Y        ; 8EB9
    LSR A                       ; 8EBB
    LSR A                       ; 8EBC
    LSR A                       ; 8EBD
    LSR A                       ; 8EBE
    CMP #$0F                    ; 8EBF
    BNE B12C_8EC9               ; 8EC1
    LDA #$0F                    ; 8EC3
    STA SND_CHN                 ; 8EC5
    RTS                         ; 8EC8
B12C_8EC9:
    CMP #$0C                    ; 8EC9
    BNE B12C_8ECE               ; 8ECB
    RTS                         ; 8ECD
B12C_8ECE:
    TAX                         ; 8ECE
    LDA SndChanFlags+3          ; 8ECF
    BMI B12C_8F0C               ; 8ED2
    LDA B12C_9767,X             ; 8ED4
    LDX SndCurChannel           ; 8ED7
    CMP #$37                    ; 8EDA
    BCS PlayDmcSample           ; 8EDC
    JMP PlayDrumSound           ; 8EDE
B12C_8EE1:
    LDA SndChanFlags,X          ; 8EE1
    ORA #$80                    ; 8EE4
    STA SndChanFlags,X          ; 8EE6
    LDA (SndStreamPtr),Y        ; 8EE9
    AND #$0F                    ; 8EEB
    CMP #$04                    ; 8EED
    BNE B12C_8EFA               ; 8EEF
    LDA #$03                    ; 8EF1
    STA SndDrumKitOffset        ; 8EF3
B12C_8EF6:
    INY                         ; 8EF6
    JMP B12C_8E85               ; 8EF7
B12C_8EFA:
    CMP #$03                    ; 8EFA
    BNE B12C_8F03               ; 8EFC
    LDA #$0F                    ; 8EFE
    STA SndDrumKitOffset        ; 8F00
B12C_8F03:
    BNE B12C_8EF6               ; 8F03
    LDA #$1B                    ; 8F05
    STA SndDrumKitOffset        ; 8F07
    BNE B12C_8EF6               ; 8F0A
B12C_8F0C:
    TXA                         ; 8F0C
    CLC                         ; 8F0D
    ADC SndDrumKitOffset        ; 8F0E
    BNE B12C_8F1C               ; 8F11
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 8F13
    SBC #$35                    ; 8F14
    STA SndCurSound             ; 8F16
    LDA SndCurSound             ; 8F19
B12C_8F1C:
    ASL A                       ; 8F1C
    ASL A                       ; 8F1D
    TAX                         ; 8F1E
    LDA #$0F                    ; 8F1F
    STA SND_CHN                 ; 8F21
    LDA B12C_99BB,X             ; 8F24
    STA DMC_FREQ                ; 8F27
    LDA B12C_99BC,X             ; 8F2A
    STA DMC_RAW                 ; 8F2D
    LDA B12C_99BD,X             ; 8F30
    STA DMC_START               ; 8F33
    LDA B12C_99BE,X             ; 8F36
    STA DMC_LEN                 ; 8F39
    LDA #$1F                    ; 8F3C
    STA SND_CHN                 ; 8F3E
    LDX #$03                    ; 8F41
    RTS                         ; 8F43
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA note lengths, $FB-$FF flow commands (RunStreamControl), high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games); Smart Monkey bank 0EC $8598
    LDA (SndStreamPtr),Y        ; 8F44
    CMP #$E6                    ; 8F46
    BCS B12C_8F4D               ; 8F48
    JMP B12C_8F62               ; 8F4A
B12C_8F4D:
    CMP #$F0                    ; 8F4D
    BCC B12C_8F5E               ; 8F4F
    AND #$0F                    ; 8F51
    CMP #$0B                    ; 8F53
    BCC B12C_8F5A               ; 8F55
    JMP RunChannelFlowCommand   ; 8F57
B12C_8F5A:
    LDA (SndStreamPtr),Y        ; 8F5A
    BNE B12C_8F62               ; 8F5C
B12C_8F5E:
    CPX #$05                    ; 8F5E
    BEQ B12C_8F62               ; 8F60
B12C_8F62:
    AND #$F0                    ; 8F62
    CMP #$00                    ; 8F64
    BNE B12C_8FDB               ; 8F66
    LDA (SndStreamPtr),Y        ; 8F68
    AND #$0F                    ; 8F6A
    BNE B12C_8F71               ; 8F6C
    JMP B12C_8FDB               ; 8F6E
B12C_8F71:
    STA SndChanTempo,X          ; 8F71
    LDA SndChanFlags,X          ; 8F74
    AND #$F9                    ; 8F77
    STA SndChanFlags,X          ; 8F79
    INY                         ; 8F7C
    LDA (SndStreamPtr),Y        ; 8F7D
    CPX #$02                    ; 8F7F
    BEQ B12C_8FC9               ; 8F81
    CPX #$05                    ; 8F83
    BNE B12C_8F8F               ; 8F85
    LDA #$30                    ; 8F87
    STA SndChanDuty,X           ; 8F89
    JMP B12C_8FD3               ; 8F8C
B12C_8F8F:
    STA SndChanDuty,X           ; 8F8F
    INY                         ; 8F92
    LDA (SndStreamPtr),Y        ; 8F93
    CMP #$88                    ; 8F95
    BEQ B12C_8FBC               ; 8F97
    LDA SndChanFlags,X          ; 8F99
    ORA #$80                    ; 8F9C
    STA SndChanFlags,X          ; 8F9E
    LDA (SndStreamPtr),Y        ; 8FA1
B12C_8FA3:
    CPX #$04                    ; 8FA3
    BNE B12C_8FAA               ; 8FA5
    STA SndSweepCh4             ; 8FA7
B12C_8FAA:
    JSR GetChannelApuOffset     ; 8FAA
    BCS B12C_8FB5               ; 8FAD
    STA SQ1_SWEEP,X             ; 8FAF
    JSR ApuWriteDelay           ; 8FB2
B12C_8FB5:
    LDX SndCurChannel           ; 8FB5
    INY                         ; 8FB8
B12C_8FB9:
    JMP ParseCommandsFormat1    ; 8FB9
B12C_8FBC:
    LDA SndChanFlags,X          ; 8FBC
    AND #$7F                    ; 8FBF
    STA SndChanFlags,X          ; 8FC1
    LDA #$7F                    ; 8FC4
    JMP B12C_8FA3               ; 8FC6
B12C_8FC9:
    STA TRI_LINEAR              ; 8FC9
    JSR ApuWriteDelay           ; 8FCC
    INY                         ; 8FCF
    JMP ParseCommandsFormat1    ; 8FD0
B12C_8FD3:
    CMP #$00                    ; 8FD3
    BNE B12C_8FB9               ; 8FD5
    INY                         ; 8FD7
    JMP ParseCommandsFormat1    ; 8FD8
B12C_8FDB:
    CPX #$05                    ; 8FDB
    BNE B12C_8FE6               ; 8FDD
    LDA (SndStreamPtr),Y        ; 8FDF
    CMP #$10                    ; 8FE1
    BNE B12C_8FE6               ; 8FE3
    INY                         ; 8FE5
B12C_8FE6:
    LDA SndChanTempo,X          ; 8FE6
    STA SndNoteTimer,X          ; 8FE9
    LDA (SndStreamPtr),Y        ; 8FEC
    CPX #$02                    ; 8FEE
    BEQ B12C_9015               ; 8FF0
    LSR A                       ; 8FF2
    LSR A                       ; 8FF3
    LSR A                       ; 8FF4
    LSR A                       ; 8FF5
    STA SndNoteLevel,X          ; 8FF6
    CPX #$05                    ; 8FF9
    BEQ B12C_9007               ; 8FFB
    LDA SndChanDuty,X           ; 8FFD
    AND #$10                    ; 9000
    BEQ B12C_9031               ; 9002
    LDA SndNoteLevel,X          ; 9004
B12C_9007:
    ORA SndChanDuty,X           ; 9007
B12C_900A:
    JSR GetChannelApuOffset     ; 900A
    BCS B12C_9015               ; 900D
    STA SQ1_VOL,X               ; 900F
    JSR ApuWriteDelay           ; 9012
B12C_9015:
    LDX SndCurChannel           ; 9015
    LDA (SndStreamPtr),Y        ; 9018
    AND #$0F                    ; 901A
    CPX #$05                    ; 901C
    BEQ B12C_9029               ; 901E
    STA SndPeriod+1             ; 9020
    LDA (SndStreamPtr),Y        ; 9022
    BEQ B12C_9029               ; 9024
    INY                         ; 9026
    LDA (SndStreamPtr),Y        ; 9027
B12C_9029:
    STA SndPeriod               ; 9029
    JSR WriteChannelPeriod      ; 902B
    JMP SaveChannelPointer      ; 902E
B12C_9031:
    LDA SndChanDuty,X           ; 9031
    JMP B12C_900A               ; 9034
StartTriangleNote:
; triangle linear counter from $0563 and the command's low nibble
    LDA (SndStreamPtr),Y        ; 9037
    AND #$0F                    ; 9039
    TAX                         ; 903B
    INX                         ; 903C
    LDA #$00                    ; 903D
    STA SndTriangleTick         ; 903F
    LDA SndNoteLevel+2          ; 9042
    STA SndPtr                  ; 9045
    BEQ B12C_9060               ; 9047
    CMP #$80                    ; 9049
    BCS B12C_9077               ; 904B
    INC SndPtr                  ; 904D
    LDA SndPtr                  ; 904F
B12C_9051:
    DEX                         ; 9051
    BEQ B12C_905C               ; 9052
    CLC                         ; 9054
    ADC SndPtr                  ; 9055
    BCS B12C_9060               ; 9057
    JMP B12C_9051               ; 9059
B12C_905C:
    CMP #$80                    ; 905C
    BCC B12C_9062               ; 905E
B12C_9060:
    LDA #$90                    ; 9060
B12C_9062:
    STA TRI_LINEAR              ; 9062
    JSR ApuWriteDelay           ; 9065
    STA SndTriLinear            ; 9068
    LDX SndCurChannel           ; 906B
    LDA SndChanMode,X           ; 906E
    BPL B12C_9074               ; 9071
    RTS                         ; 9073
B12C_9074:
    JMP SetNotePeriod           ; 9074
B12C_9077:
    SEC                         ; 9077
    SBC #$80                    ; 9078
    JMP B12C_9062               ; 907A
B12C_907D:
    LDA #$01                    ; 907D
    STA SndVolEnvDelay,X        ; 907F
    LDA SndNoteLevel,X          ; 9082
    JSR WriteChannelVolume      ; 9085
    LDA SndVolEnvelope,X        ; 9088
    AND #$0F                    ; 908B
    STA SndVolEnvStep,X         ; 908D
    LDA SndChanFlags,X          ; 9090
    AND #$BB                    ; 9093
    ORA #$02                    ; 9095
    STA SndChanFlags,X          ; 9097
    LDA SndChanMode,X           ; 909A
    AND #$DF                    ; 909D
    STA SndChanMode,X           ; 909F
    JMP SetNotePeriod           ; 90A2
SelectNoteVolumeFlags:
; at a note start: $0572,X bit 5 = bit 0 of $05B9,X
    LDA SndChanMode,X           ; 90A5
    AND #$DF                    ; 90A8
    STA SndChanMode,X           ; 90AA
    LDA SndAltDuty,X            ; 90AD
    LSR A                       ; 90B0
    BCC B12C_90BB               ; 90B1
    LDA SndChanMode,X           ; 90B3
    ORA #$20                    ; 90B6
    STA SndChanMode,X           ; 90B8
B12C_90BB:
    RTS                         ; 90BB
B12C_90BC:
    AND #$7F                    ; 90BC
    STA SndScratch              ; 90BE
    TXA                         ; 90C0
    SEC                         ; 90C1
    SBC SndScratch              ; 90C2
    BCS B12C_912E               ; 90C4
    SEC                         ; 90C6
    SBC #$E8                    ; 90C7
    TAX                         ; 90C9
    LDA B12C_9795,X             ; 90CA
    STA SndPeriod               ; 90CD
    INX                         ; 90CF
    LDA B12C_9795,X             ; 90D0
    STA SndPeriod+1             ; 90D3
    JMP B12C_913A               ; 90D5
StartChannelNote:
; note command: length, envelopes, then SetNotePeriod
    JSR SetNoteLength           ; 90D8
    CPX #$02                    ; 90DB
    BNE B12C_90E2               ; 90DD
    JMP StartTriangleNote       ; 90DF
B12C_90E2:
    JSR SelectNoteVolumeFlags   ; 90E2
    LDA SndVolEnvelope,X        ; 90E5
    BMI B12C_907D               ; 90E8
    LDA #$00                    ; 90EA
    STA SndVolumeDrop,X         ; 90EC
    STA SndVolEnvStep,X         ; 90EF
    STA SndVolEnvLoopStep,X     ; 90F2
    STA SndVolEnvLoopCount,X    ; 90F5
    STA SndVolEnvDelay,X        ; 90F8
    INC SndVolEnvDelay,X        ; 90FB
    STY SndScratch              ; 90FE
    JSR UpdateVolumeEnvelope    ; 9100
    LDY SndScratch              ; 9103
    LDA SndChanFlags,X          ; 9105
    AND #$B9                    ; 9108
    STA SndChanFlags,X          ; 910A
    LDA SndChanMode,X           ; 910D
    AND #$DF                    ; 9110
    STA SndChanMode,X           ; 9112
SetNotePeriod:
; period from the note table (high nibble of the command, transposed by $058E,X, octave shift $058B,X) to $0591/$0594,X and the APU
    LDA (SndStreamPtr),Y        ; 9115
    AND #$F0                    ; 9117
    LSR A                       ; 9119
    LSR A                       ; 911A
    LSR A                       ; 911B
    TAX                         ; 911C
    TYA                         ; 911D
    PHA                         ; 911E
    LDY SndCurChannel           ; 911F
    LDA SndTranspose,Y          ; 9122
    BEQ B12C_912F               ; 9125
    BMI B12C_90BC               ; 9127
    TXA                         ; 9129
    CLC                         ; 912A
    ADC SndTranspose,Y          ; 912B
B12C_912E:
    TAX                         ; 912E
B12C_912F:
    LDA B12C_97AD,X             ; 912F
    STA SndPeriod               ; 9132
    INX                         ; 9134
    LDA B12C_97AD,X             ; 9135
    STA SndPeriod+1             ; 9138
B12C_913A:
    PLA                         ; 913A
    TAY                         ; 913B
    LDX SndCurChannel           ; 913C
    LDA SndOctave,X             ; 913F
    TAX                         ; 9142
B12C_9143:
    CPX #$05                    ; 9143
    BEQ B12C_914E               ; 9145
    LSR SndPeriod+1             ; 9147
    ROR SndPeriod               ; 9149
    INX                         ; 914B
    BNE B12C_9143               ; 914C
B12C_914E:
    LDX SndCurChannel           ; 914E
    LDA SndPeriod               ; 9151
    STA SndNotePeriodLo,X       ; 9153
    LDA SndPeriod+1             ; 9156
    STA SndNotePeriodHi,X       ; 9158
    CPX #$02                    ; 915B
    BEQ B12C_917A               ; 915D
    LDA SndEchoMode,X           ; 915F
    BMI B12C_9167               ; 9162
    JSR RecordPeriodHistory     ; 9164
B12C_9167:
    LDA SndChanMode,X           ; 9167
    AND #$10                    ; 916A
    BEQ B12C_917A               ; 916C
    LDA SndPitchEnvDelaySet,X   ; 916E
    BNE B12C_917A               ; 9171
    TYA                         ; 9173
    PHA                         ; 9174
    JSR StepPitchEnvelope       ; 9175
    PLA                         ; 9178
    TAY                         ; 9179
B12C_917A:
    JSR WriteChannelPeriod      ; 917A
    JMP SaveChannelPointer      ; 917D
WriteChannelPeriod:
; $FC/$FD to SQ1_LO/SQ1_HI+X (high byte cached in $0555,X)
    CPX #$05                    ; 9180
    BEQ WritePeriodRegisters    ; 9182
    JSR ApplyPeriodOffset       ; 9184
    CPX #$02                    ; 9187
    BEQ WritePeriodRegisters    ; 9189
    LDA SndChanMode,X           ; 918B
    AND #$10                    ; 918E
    BEQ B12C_919A               ; 9190
    LDA SndPitchEnvDelay,X      ; 9192
    CMP #$FF                    ; 9195
    BNE B12C_919A               ; 9197
    RTS                         ; 9199
B12C_919A:
    LDA SndPeriod+1             ; 919A
    CMP SndPeriodHiLast,X       ; 919C
    BNE B12C_91B3               ; 919F
    LDA SndChanFlags,X          ; 91A1
    AND #$81                    ; 91A4
    CMP #$81                    ; 91A6
    BEQ WritePeriodRegisters    ; 91A8
    LDA SndChanDuty,X           ; 91AA
    AND #$10                    ; 91AD
    BNE B12C_91C3               ; 91AF
WritePeriodRegisters:
; entry inside WriteChannelPeriod that skips the change test: $FD (| $08) to SQ1_HI and $FC to SQ1_LO of the channel
    LDA SndPeriod+1             ; 91B1
B12C_91B3:
    STA SndPeriodHiLast,X       ; 91B3
    ORA #$08                    ; 91B6
    JSR GetChannelApuOffset     ; 91B8
    BCS B12C_91C3               ; 91BB
    STA SQ1_HI,X                ; 91BD
    JSR ApuWriteDelay           ; 91C0
B12C_91C3:
    LDA SndPeriod               ; 91C3
    LDX SndCurChannel           ; 91C5
    CPX #$02                    ; 91C8
    BCS B12C_91CF               ; 91CA
    STA SndPeriodLoLast,X       ; 91CC
B12C_91CF:
    JSR GetChannelApuOffset     ; 91CF
    BCS B12C_91DA               ; 91D2
    STA SQ1_LO,X                ; 91D4
    JSR ApuWriteDelay           ; 91D7
B12C_91DA:
    LDX SndCurChannel           ; 91DA
    RTS                         ; 91DD
RecordPeriodHistory:
; stores the period $FC/$FD in the channel's 4-entry ring $05C1/$05C9 (index $05BD,X, channel 1 at +4; all four when $05BB,X bit 6 is set), index + 1 mod 4
    STY SndPtr                  ; 91DE
    LDA SndPeriodHistIndex,X    ; 91E0
    CPX #$01                    ; 91E3
    BNE B12C_91E9               ; 91E5
    ORA #$04                    ; 91E7
B12C_91E9:
    TAY                         ; 91E9
    LDA SndPeriod+1             ; 91EA
    STA SndPeriodHistHi,Y       ; 91EC
    LDA SndPeriod               ; 91EF
    STA SndPeriodHistLo,Y       ; 91F1
    LDA SndEchoMode,X           ; 91F4
    AND #$40                    ; 91F7
    BEQ B12C_9216               ; 91F9
    LDA SndEchoMode,X           ; 91FB
    AND #$BF                    ; 91FE
    STA SndEchoMode,X           ; 9200
    LDA #$03                    ; 9203
    STA SndScratch              ; 9205
B12C_9207:
    INY                         ; 9207
    LDA SndPeriod+1             ; 9208
    STA SndPeriodHistHi,Y       ; 920A
    LDA SndPeriod               ; 920D
    STA SndPeriodHistLo,Y       ; 920F
    DEC SndScratch              ; 9212
    BNE B12C_9207               ; 9214
B12C_9216:
    LDY SndPtr                  ; 9216
    INC SndPeriodHistIndex,X    ; 9218
    LDA SndPeriodHistIndex,X    ; 921B
    AND #$03                    ; 921E
    STA SndPeriodHistIndex,X    ; 9220
    RTS                         ; 9223
ApplyPeriodOffset:
; adds the channel's signed offset $0586,X to the period $FC/$FD
    LDA SndPeriodOffset,X       ; 9224
    STA SndPtr                  ; 9227
    BEQ B12C_923C               ; 9229
    BPL B12C_923D               ; 922B
    AND #$7F                    ; 922D
    STA SndPtr                  ; 922F
    LDA SndPeriod               ; 9231
    CLC                         ; 9233
    ADC SndPtr                  ; 9234
    STA SndPeriod               ; 9236
    BCC B12C_923C               ; 9238
    INC SndPeriod+1             ; 923A
B12C_923C:
    RTS                         ; 923C
B12C_923D:
    LDA SndPeriod               ; 923D
    SEC                         ; 923F
    SBC SndPtr                  ; 9240
    STA SndPeriod               ; 9242
    BCS B12C_9248               ; 9244
    DEC SndPeriod+1             ; 9246
B12C_9248:
    RTS                         ; 9248
B12C_9249:
    JSR SaveChannelPointer      ; 9249
    DEY                         ; 924C
    JMP PlayDrumNote            ; 924D
SetNoteLength:
; length $0501,X = $050D,X times the low nibble of the command; restarts the pitch envelope
    LDA (SndStreamPtr),Y        ; 9250
    AND #$0F                    ; 9252
SetNoteLengthA:
; SetNoteLength with the multiplier in A
    STA SndPtr                  ; 9254
    BEQ B12C_9265               ; 9256
    LDA SndChanTempo,X          ; 9258
B12C_925B:
    CLC                         ; 925B
    ADC SndChanTempo,X          ; 925C
    DEC SndPtr                  ; 925F
    BNE B12C_925B               ; 9261
    BEQ B12C_9268               ; 9263
B12C_9265:
    LDA SndChanTempo,X          ; 9265
B12C_9268:
    STA SndNoteTimer,X          ; 9268
    CPX #$02                    ; 926B
    BCS B12C_928A               ; 926D
    LDA SndChanMode,X           ; 926F
    AND #$10                    ; 9272
    BEQ B12C_928A               ; 9274
    LDA SndPitchEnvDelaySet,X   ; 9276
    STA SndPitchEnvDelay,X      ; 9279
    INC SndPitchEnvDelay,X      ; 927C
    LDA #$00                    ; 927F
    STA SndPitchEnvStep,X       ; 9281
    STA SndPitchEnvLoopCount,X  ; 9284
    STA SndPitchEnvLoopStep,X   ; 9287
B12C_928A:
    CPX #$02                    ; 928A
    BEQ B12C_92A0               ; 928C
    CPX #$03                    ; 928E
    BEQ B12C_9249               ; 9290
    LDA SndReleaseFraction,X    ; 9292
    JSR ScaleNoteLength         ; 9295
    STA SndReleaseTime,X        ; 9298
    LDA #$01                    ; 929B
    STA SndFadeTimer,X          ; 929D
B12C_92A0:
    RTS                         ; 92A0
ScaleNoteLength:
; length $0501,X times the low nibble of A, divided by 16
    AND #$0F                    ; 92A1
    STA SndPtr                  ; 92A3
    LDA #$00                    ; 92A5
    STA SndScratch              ; 92A7
    STA SndScratch+1            ; 92A9
B12C_92AB:
    DEC SndPtr                  ; 92AB
    BMI B12C_92BD               ; 92AD
    CLC                         ; 92AF
    LDA SndNoteTimer,X          ; 92B0
    ADC SndScratch              ; 92B3
    STA SndScratch              ; 92B5
    BCC B12C_92AB               ; 92B7
    INC SndScratch+1            ; 92B9
    BNE B12C_92AB               ; 92BB
B12C_92BD:
    ASL A                       ; 92BD
    ROL SndScratch+1            ; 92BE
    ASL A                       ; 92C0
    ROL SndScratch+1            ; 92C1
    ASL A                       ; 92C3
    ROL SndScratch+1            ; 92C4
    ASL A                       ; 92C6
    ROL SndScratch+1            ; 92C7
    LDA SndScratch+1            ; 92C9
    RTS                         ; 92CB
GetChannelApuOffset:
; X = channel -> APU register offset (table: 0,4,8,$C,0,$C); carry set (skip the write) for channel 0 while channel 4 ($050B) plays
    PHA                         ; 92CC
    CPX #$00                    ; 92CD
    BEQ B12C_92D8               ; 92CF
B12C_92D1:
    CLC                         ; 92D1
B12C_92D2:
    LDA B12C_9773,X             ; 92D2
    TAX                         ; 92D5
    PLA                         ; 92D6
    RTS                         ; 92D7
B12C_92D8:
    LDA SndChanSound+4          ; 92D8
    BEQ B12C_92D1               ; 92DB
    SEC                         ; 92DD
    BNE B12C_92D2               ; 92DE
B12C_92E0:
    JSR SetNoteLengthA          ; 92E0
    LDA #$00                    ; 92E3
    CPX #$02                    ; 92E5
    BNE B12C_92EF               ; 92E7
    JSR SilenceTriangle         ; 92E9
    JMP B12C_92FC               ; 92EC
B12C_92EF:
    LDA #$30                    ; 92EF
    JSR GetChannelApuOffset     ; 92F1
    BCS B12C_92FC               ; 92F4
    STA SQ1_VOL,X               ; 92F6
    JSR ApuWriteDelay           ; 92F9
B12C_92FC:
    LDX SndCurChannel           ; 92FC
    LDA SndChanFlags,X          ; 92FF
    ORA #$40                    ; 9302
    STA SndChanFlags,X          ; 9304
    JMP SaveChannelPointer      ; 9307
B12C_930A:
    STA SndChanTempo,X          ; 930A
    INY                         ; 930D
    LDA (SndStreamPtr),Y        ; 930E
    CPX #$02                    ; 9310
    BEQ B12C_9369               ; 9312
    AND #$F0                    ; 9314
    STA SndChanDuty,X           ; 9316
    LDA (SndStreamPtr),Y        ; 9319
    AND #$0F                    ; 931B
    STA SndNoteLevel,X          ; 931D
    INY                         ; 9320
    LDA (SndStreamPtr),Y        ; 9321
    AND #$40                    ; 9323
    BNE B12C_932C               ; 9325
    LDA (SndStreamPtr),Y        ; 9327
    JMP B12C_9338               ; 9329
B12C_932C:
    LDA SndChanMode,X           ; 932C
    ORA #$80                    ; 932F
    STA SndChanMode,X           ; 9331
    LDA (SndStreamPtr),Y        ; 9334
    AND #$BF                    ; 9336
B12C_9338:
    STA SndVolEnvelope,X        ; 9338
    BPL B12C_9341               ; 933B
    LDA #$00                    ; 933D
    BEQ B12C_9344               ; 933F
B12C_9341:
    LDA SndNoteLevel,X          ; 9341
B12C_9344:
    STA SndVolumeLimit,X        ; 9344
    INY                         ; 9347
B12C_9348:
    LDA (SndStreamPtr),Y        ; 9348
    AND #$0F                    ; 934A
    STA SndReleaseFraction,X    ; 934C
    LDA (SndStreamPtr),Y        ; 934F
    LSR A                       ; 9351
    LSR A                       ; 9352
    LSR A                       ; 9353
    LSR A                       ; 9354
    STA SndFadeRate,X           ; 9355
    LDA SndFadeRate,X           ; 9358
    BNE B12C_9362               ; 935B
    LDA #$01                    ; 935D
    STA SndFadeRate,X           ; 935F
B12C_9362:
    STA SndFadeTimer,X          ; 9362
    INY                         ; 9365
    JMP ParseCommandsFormat0    ; 9366
B12C_9369:
    STA SndNoteLevel+2          ; 9369
    INY                         ; 936C
    JMP ParseCommandsFormat0    ; 936D
B12C_9370:
    STA SndPtr                  ; 9370
    LDA SndChanMode,X           ; 9372
    AND #$7F                    ; 9375
    STA SndChanMode,X           ; 9377
    LDA SndPtr                  ; 937A
    CMP #$06                    ; 937C
    BCS B12C_9387               ; 937E
    STA SndOctave,X             ; 9380
    INY                         ; 9383
    JMP ParseCommandsFormat0    ; 9384
B12C_9387:
    AND #$0F                    ; 9387
    SEC                         ; 9389
    SBC #$06                    ; 938A
    ASL A                       ; 938C
    TAX                         ; 938D
    LDA B12C_939F,X             ; 938E
    STA SndPtr                  ; 9391
    INX                         ; 9393
    LDA B12C_939F,X             ; 9394
    STA SndPtr+1                ; 9397
    LDX SndCurChannel           ; 9399
    JMP (SndPtr)                ; 939C
B12C_939F:
; data region $25939F-$2593B2 (table): jump table of commands $E6-$EF, 10 words, read at $938E with (low nibble - 6) * 2
    .addr B12C_93B3             ; 939F
    .addr B12C_93CA             ; 93A1
    .addr B12C_93DC             ; 93A3
    .addr B12C_93E0             ; 93A5
    .addr B12C_9412             ; 93A7
    .addr B12C_9425             ; 93A9
    .addr B12C_9475             ; 93AB
    .addr B12C_94A5             ; 93AD
    .addr B12C_94B2             ; 93AF
    .addr B12C_94A5             ; 93B1
B12C_93B3:
; data region $2593B3-$2593DF (code): sound driver code, reached from the jump tables at $9779, $9781, $978D, $939F or from decoded driver code by branches and calls
    INY                         ; 93B3
    LDA (SndStreamPtr),Y        ; 93B4
    STA SndChanTempo,X          ; 93B6
    LDA SndChanMode,X           ; 93B9
    BPL B12C_93C6               ; 93BC
    LDA SndChanTempo,X          ; 93BE
    AND #$0F                    ; 93C1
    STA SndChanTempo,X          ; 93C3
B12C_93C6:
    INY                         ; 93C6
    JMP ParseCommandsFormat0    ; 93C7
B12C_93CA:
    INY                         ; 93CA
    LDA (SndStreamPtr),Y        ; 93CB
    STA SndVolEnvelope,X        ; 93CD
    LDA SndChanMode,X           ; 93D0
    AND #$7F                    ; 93D3
    STA SndChanMode,X           ; 93D5
    INY                         ; 93D8
    JMP ParseCommandsFormat0    ; 93D9
B12C_93DC:
    INY                         ; 93DC
    JMP B12C_9348               ; 93DD
B12C_93E0:
    INY                         ; 93E0
    LDA (SndStreamPtr),Y        ; 93E1
    BEQ B12C_93FA               ; 93E3
    AND #$0F                    ; 93E5
    BEQ B12C_940A               ; 93E7
    LDA (SndStreamPtr),Y        ; 93E9
    STA SndAltDuty,X            ; 93EB
    LDA SndChanMode,X           ; 93EE
    ORA #$20                    ; 93F1
    STA SndChanMode,X           ; 93F3
B12C_93F6:
    INY                         ; 93F6
    JMP ParseCommandsFormat0    ; 93F7
B12C_93FA:
    LDA SndChanMode,X           ; 93FA
    AND #$DF                    ; 93FD
    STA SndChanMode,X           ; 93FF
    LDA #$00                    ; 9402
    STA SndAltDuty,X            ; 9404
    JMP B12C_93F6               ; 9407
B12C_940A:
    LDA (SndStreamPtr),Y        ; 940A
    STA SndChanDuty,X           ; 940C
    JMP B12C_93F6               ; 940F
B12C_9412:
    INY                         ; 9412
    LDA (SndStreamPtr),Y        ; 9413
    BMI B12C_941F               ; 9415
    ASL A                       ; 9417
B12C_9418:
    STA SndTranspose,X          ; 9418
    INY                         ; 941B
    JMP ParseCommandsFormat0    ; 941C
B12C_941F:
    ASL A                       ; 941F
    ORA #$80                    ; 9420
    JMP B12C_9418               ; 9422
B12C_9425:
; data region $259425-$2594C0 (code): sound driver code, reached from the jump tables at $9779, $9781, $978D, $939F or from decoded driver code by branches and calls
    INY                         ; 9425
    LDA (SndStreamPtr),Y        ; 9426
    BEQ B12C_9469               ; 9428
    SEC                         ; 942A
    SBC #$50                    ; 942B
    STA SndPitchEnvelope,X      ; 942D
    LDA SndChanMode,X           ; 9430
    ORA #$10                    ; 9433
    STA SndChanMode,X           ; 9435
    INY                         ; 9438
    LDA (SndStreamPtr),Y        ; 9439
    AND #$F0                    ; 943B
    LSR A                       ; 943D
    LSR A                       ; 943E
    LSR A                       ; 943F
    LSR A                       ; 9440
    CMP #$00                    ; 9441
    BEQ B12C_945B               ; 9443
    STA SndPtr                  ; 9445
    DEC SndPtr                  ; 9447
    BEQ B12C_9458               ; 9449
    LDA SndChanTempo,X          ; 944B
    CLC                         ; 944E
B12C_944F:
    ADC SndChanTempo,X          ; 944F
    DEC SndPtr                  ; 9452
    BNE B12C_944F               ; 9454
    BEQ B12C_945B               ; 9456
B12C_9458:
    LDA SndChanTempo,X          ; 9458
B12C_945B:
    STA SndPitchEnvDelaySet,X   ; 945B
    LDA (SndStreamPtr),Y        ; 945E
    AND #$0F                    ; 9460
    STA SndPitchEnvScale,X      ; 9462
    INY                         ; 9465
    JMP ParseCommandsFormat0    ; 9466
B12C_9469:
    LDA SndChanMode,X           ; 9469
    AND #$EF                    ; 946C
    STA SndChanMode,X           ; 946E
    INY                         ; 9471
    JMP ParseCommandsFormat0    ; 9472
B12C_9475:
    INY                         ; 9475
    LDA SndChanMode,X           ; 9476
    BPL B12C_9483               ; 9479
    LDA (SndStreamPtr),Y        ; 947B
    AND #$0F                    ; 947D
    BEQ B12C_949E               ; 947F
    BNE B12C_9487               ; 9481
B12C_9483:
    LDA (SndStreamPtr),Y        ; 9483
    BEQ B12C_949E               ; 9485
B12C_9487:
    CMP #$04                    ; 9487
    BCC B12C_9490               ; 9489
    SEC                         ; 948B
    SBC #$03                    ; 948C
    ORA #$10                    ; 948E
B12C_9490:
    ORA #$40                    ; 9490
    STA SndEchoMode,X           ; 9492
    LDA #$00                    ; 9495
    STA SndPeriodHistIndex,X    ; 9497
B12C_949A:
    INY                         ; 949A
    JMP ParseCommandsFormat0    ; 949B
B12C_949E:
    LDA #$80                    ; 949E
    STA SndEchoMode,X           ; 94A0
    BNE B12C_949A               ; 94A3
B12C_94A5:
    INY                         ; 94A5
    LDA (SndStreamPtr),Y        ; 94A6
    STA SndPeriodOffset,X       ; 94A8
    LDA SndChanFlags,X          ; 94AB
    INY                         ; 94AE
    JMP ParseCommandsFormat0    ; 94AF
B12C_94B2:
    INY                         ; 94B2
    LDA (SndStreamPtr),Y        ; 94B3
    STA SndFrameDivider         ; 94B5
    LDA #$00                    ; 94B8
    STA $0570                   ; 94BA
    INY                         ; 94BD
    JMP ParseCommandsFormat0    ; 94BE
B12C_94C1:
    LDA SndLoopStartLo,X        ; 94C1
    STA SndStreamLo,X           ; 94C4
    LDA SndLoopStartHi,X        ; 94C7
    STA SndStreamHi,X           ; 94CA
    JMP B12C_9503               ; 94CD
B12C_94D0:
    INY                         ; 94D0
    LDA (SndStreamPtr),Y        ; 94D1
    CMP #$FF                    ; 94D3
    BNE B12C_94F9               ; 94D5
    INY                         ; 94D7
    LDA (SndStreamPtr),Y        ; 94D8
    STA SndStreamLo,X           ; 94DA
    STA SndPtr                  ; 94DD
    INY                         ; 94DF
    LDA (SndStreamPtr),Y        ; 94E0
    STA SndStreamHi,X           ; 94E2
    STA SndStreamPtr+1          ; 94E5
    LDA SndPtr                  ; 94E7
    STA SndStreamPtr            ; 94E9
    LDY #$00                    ; 94EB
B12C_94ED:
    LDA SndChanFlags,X          ; 94ED
    LSR A                       ; 94F0
    BCS B12C_94F6               ; 94F1
    JMP ParseCommandsFormat0    ; 94F3
B12C_94F6:
    JMP ParseCommandsFormat1    ; 94F6
B12C_94F9:
    INC SndLoopCount,X          ; 94F9
    CMP SndLoopCount,X          ; 94FC
    BEQ B12C_9511               ; 94FF
    BCS B12C_94C1               ; 9501
B12C_9503:
    LDY #$00                    ; 9503
    LDA SndStreamLo,X           ; 9505
    STA SndStreamPtr            ; 9508
    LDA SndStreamHi,X           ; 950A
    STA SndStreamPtr+1          ; 950D
    BNE B12C_94ED               ; 950F
B12C_9511:
    LDA #$00                    ; 9511
    STA SndLoopCount,X          ; 9513
    LDA SndChanFlags,X          ; 9516
    AND #$F7                    ; 9519
    STA SndChanFlags,X          ; 951B
    INY                         ; 951E
    TYA                         ; 951F
    CLC                         ; 9520
    ADC SndStreamPtr            ; 9521
    STA SndStreamPtr            ; 9523
    LDA #$00                    ; 9525
    TAY                         ; 9527
    ADC SndStreamPtr+1          ; 9528
    STA SndStreamPtr+1          ; 952A
    LDA SndChanFlags,X          ; 952C
    LSR A                       ; 952F
    BCS B12C_9535               ; 9530
    JMP ParseCommandsFormat0    ; 9532
B12C_9535:
    LDA SndChanFlags,X          ; 9535
    AND #$FB                    ; 9538
    STA SndChanFlags,X          ; 953A
    JMP ParseCommandsFormat1    ; 953D
RunChannelFlowCommand:
; commands $FB-$FF: loop start/repeat, call/return, end
    CMP #$0E                    ; 9540
    BEQ B12C_94D0               ; 9542
    BCC B12C_9549               ; 9544
    JMP EndChannelSound         ; 9546
B12C_9549:
    CMP #$0D                    ; 9549
    BEQ B12C_9586               ; 954B
    CMP #$0C                    ; 954D
    BEQ B12C_957A               ; 954F
    CMP #$0B                    ; 9551
    BEQ B12C_9560               ; 9553
    LDA (SndStreamPtr),Y        ; 9555
    AND #$0F                    ; 9557
    STA SndVolumeLimit,X        ; 9559
    INY                         ; 955C
    JMP ParseCommandsFormat0    ; 955D
B12C_9560:
    INY                         ; 9560
    TYA                         ; 9561
    CLC                         ; 9562
    ADC SndStreamPtr            ; 9563
    STA SndLoopStartLo,X        ; 9565
    LDA #$00                    ; 9568
    ADC SndStreamPtr+1          ; 956A
    STA SndLoopStartHi,X        ; 956C
    LDA SndChanFlags,X          ; 956F
    ORA #$08                    ; 9572
    STA SndChanFlags,X          ; 9574
    JMP ReadChannelCommand      ; 9577
B12C_957A:
    INY                         ; 957A
    LDA SndChanFlags,X          ; 957B
    AND #$DF                    ; 957E
    STA SndChanFlags,X          ; 9580
    JMP ReadChannelCommand      ; 9583
B12C_9586:
    LDA SndChanFlags,X          ; 9586
    AND #$20                    ; 9589
    BEQ B12C_9590               ; 958B
    JMP B12C_95AE               ; 958D
B12C_9590:
    JSR LoadChannelPointer      ; 9590
    INY                         ; 9593
    TYA                         ; 9594
    CLC                         ; 9595
    ADC SndStreamPtr            ; 9596
    STA SndReturnLo,X           ; 9598
    LDA #$00                    ; 959B
    TAY                         ; 959D
    ADC SndStreamPtr+1          ; 959E
    STA SndReturnHi,X           ; 95A0
    LDA SndChanFlags,X          ; 95A3
    ORA #$20                    ; 95A6
    STA SndChanFlags,X          ; 95A8
    JMP B12C_9503               ; 95AB
B12C_95AE:
    LDA SndReturnLo,X           ; 95AE
    STA SndStreamPtr            ; 95B1
    LDA SndReturnHi,X           ; 95B3
    STA SndStreamPtr+1          ; 95B6
    LDA SndChanFlags,X          ; 95B8
    AND #$DF                    ; 95BB
    STA SndChanFlags,X          ; 95BD
; data region $2595C0-$2595C4 (code): code that decoded code at $95BD (bank 12C) branches, falls or calls into; not decoded by disasm.py
    LDY #$00                    ; 95C0
    JMP ReadChannelCommand      ; 95C2
EndChannelSound:
; clears $0507,X and jumps to the channel's stop handler (table)
    LDA SndChanSound,X          ; 95C5
    STA SndScratch              ; 95C8
    LDA #$00                    ; 95CA
    STA SndChanSound,X          ; 95CC
    TXA                         ; 95CF
    ASL A                       ; 95D0
    TAX                         ; 95D1
    LDA B12C_9781,X             ; 95D2
    STA SndPtr                  ; 95D5
    INX                         ; 95D7
    LDA B12C_9781,X             ; 95D8
    STA SndPtr+1                ; 95DB
    LDX SndCurChannel           ; 95DD
    JMP (SndPtr)                ; 95E0
B12C_95E3:
    LDA #$30                    ; 95E3
    JSR GetChannelApuOffset     ; 95E5
    BCS B12C_95F0               ; 95E8
    STA SQ1_VOL,X               ; 95EA
    JSR ApuWriteDelay           ; 95ED
B12C_95F0:
    LDX SndCurChannel           ; 95F0
    RTS                         ; 95F3
SilenceTriangle:
; $4015 = $0B, linear counter 0, $4015 = $0F
    LDA #$0B                    ; 95F4
    STA SND_CHN                 ; 95F6
    LDA #$00                    ; 95F9
    STA TRI_LINEAR              ; 95FB
    LDA #$0F                    ; 95FE
    STA SND_CHN                 ; 9600
    RTS                         ; 9603
B12C_9604:
    LDX SndCurRegOffset         ; 9604
    LDA #$30                    ; 9607
    STA SQ1_VOL,X               ; 9609
    JSR ApuWriteDelay           ; 960C
    LDA #$7F                    ; 960F
    STA SQ1_SWEEP,X             ; 9611
    JSR ApuWriteDelay           ; 9614
    LDA SndChanFlags+4          ; 9617
    AND #$F9                    ; 961A
    STA SndChanFlags+4          ; 961C
    STX SndStoppedReg           ; 961F
    LDA SndChanSound,X          ; 9622
    BEQ B12C_962D               ; 9625
    LDY SndCurRegOffset         ; 9627
    JSR RestoreMusicChannel     ; 962A
B12C_962D:
    LDX SndCurChannel           ; 962D
    RTS                         ; 9630
B12C_9631:
; data region $259631-$259631 (code): bank 12C $9631: first byte (LDA opcode) of the noise channel's end routine (LDA #$30 / STA $400C / JSR $9657 / RTS): entry 3 (word $9631 at $9787) of the per-channel end-routine table $9781, which the end-of-sound code reads at $95D2/$95D8 with X = channel * 2 (TXA / ASL A / TAX at $95CF) and enters with JMP ($00F2) at $95E0 when the sound on channel 3 (noise) ends; the read flag in the log is only the discarded read after the RTS at $9630; the rest is noted at $9632
    LDA #$30                    ; 9631
    STA NOISE_VOL               ; 9633
    JSR ApuWriteDelay           ; 9636
    RTS                         ; 9639
SaveChannelPointer:
; ($F0)+Y+1 to the channel data pointer $0525/$052B,X
    INY                         ; 963A
    TYA                         ; 963B
    CLC                         ; 963C
    ADC SndStreamPtr            ; 963D
    STA SndStreamLo,X           ; 963F
    LDA #$00                    ; 9642
    ADC SndStreamPtr+1          ; 9644
    STA SndStreamHi,X           ; 9646
    RTS                         ; 9649
LoadChannelPointer:
; the next two data bytes become the channel data pointer $0525/$052B,X
    INY                         ; 964A
    LDA (SndStreamPtr),Y        ; 964B
    STA SndStreamLo,X           ; 964D
    INY                         ; 9650
    LDA (SndStreamPtr),Y        ; 9651
    STA SndStreamHi,X           ; 9653
    RTS                         ; 9656
ApuWriteDelay:
; ten NOPs, called after each APU register write
    NOP                         ; 9657
    NOP                         ; 9658
    NOP                         ; 9659
    NOP                         ; 965A
    NOP                         ; 965B
    NOP                         ; 965C
    NOP                         ; 965D
    NOP                         ; 965E
    NOP                         ; 965F
    NOP                         ; 9660
    RTS                         ; 9661
RunSoundDriver:
; called by the NMI with the sound bank at $8000: power/idle checks, then sound request $05CD ($FF none, $FE stop all, else start it) and every channel update
    JSR CheckPowerAndIdle       ; 9662
    LDA SndRequest              ; 9665
    CMP #$FF                    ; 9668
    BEQ B12C_9678               ; 966A
    CMP #$FE                    ; 966C
    BEQ B12C_967C               ; 966E
    JSR PlayQueuedSound         ; 9670
    LDA #$FF                    ; 9673
    STA SndRequest              ; 9675
B12C_9678:
    JSR UpdateSoundChannels     ; 9678
    RTS                         ; 967B
B12C_967C:
    LDA #$00                    ; 967C
    STA SndChanSound            ; 967E
    STA SndChanSound+1          ; 9681
    STA SndChanSound+2          ; 9684
    STA SndChanSound+3          ; 9687
    STA SndChanSound+4          ; 968A
    STA SndChanSound+5          ; 968D
    JSR SilenceApu              ; 9690
    JSR UpdateSoundChannels     ; 9693
    LDA #$FF                    ; 9696
    STA SndRequest              ; 9698
    RTS                         ; 969B
PlayQueuedSound:
; sound number from table[$05CD] to StartSound
    LDY SndRequest              ; 969C
    LDA B12C_9A48,Y             ; 969F
    JSR StartSound              ; 96A2
    RTS                         ; 96A5
PlayDrumSound:
; sound driver: drum played as a sound effect: number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; Smart Monkey bank 0EC $8CFA
    STA SndPeriodHistHi+2       ; 96A6
    LDA #$3D                    ; 96A9
    JSR SelectSoundStubY        ; 96AB
    LDA SndPeriodHistHi+2       ; 96AE
    JSR StartSound              ; 96B1
    TAY                         ; 96B4
    LDA #$07                    ; 96B5
    RTS                         ; 96B7
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; called first thing by the channel update, which reloads A
    LDY #$31                    ; 96B8
    CMP #$32                    ; 96BA
    BEQ B12C_96C4               ; 96BC
    CMP #$36                    ; 96BE
    BEQ B12C_96C4               ; 96C0
    LDY #$3D                    ; 96C2
B12C_96C4:
    LDA #$07                    ; 96C4
    RTS                         ; 96C6
CheckPowerAndIdle:
; calls CheckPowerSwitch and UpdateIdleCounter
    JSR CheckPowerSwitch        ; 96C7
    JSR UpdateIdleCounter       ; 96CA
    RTS                         ; 96CD
CheckPowerSwitch:
; compares $412C bit 7 with the last state in $0FF0
    LDA PowerSwitchState        ; 96CE
    EOR VT_412C                 ; 96D1
    AND #$80                    ; 96D4
    BEQ B12C_970C               ; 96D6
    LDA VT_412C                 ; 96D8
    AND #$80                    ; 96DB
    STA PowerSwitchState        ; 96DD
    LDA PowerSwitchState        ; 96E0
    AND #$80                    ; 96E3
    BNE B12C_9706               ; 96E5
    LDA PowerPressTime          ; 96E7
    CMP PowerShortPress         ; 96EA
    BCS B12C_96F2               ; 96ED
    JMP ReturnToMenu            ; 96EF
B12C_96F2:
    LDA #$04                    ; 96F2
    STA VT_411C                 ; 96F4
    LDA #$00                    ; 96F7
    STA WarmBootSignature       ; 96F9
    STA WarmBootSignature+1     ; 96FC
    STA WarmBootSignature+2     ; 96FF
    STA WarmBootSignature+3     ; 9702
    RTS                         ; 9705
B12C_9706:
    LDA #$00                    ; 9706
    STA PowerPressTime          ; 9708
    RTS                         ; 970B
B12C_970C:
    LDA PowerSwitchState        ; 970C
    BEQ B12C_971B               ; 970F
    LDA PowerPressTime          ; 9711
    CMP #$FF                    ; 9714
    BEQ B12C_971B               ; 9716
    INC PowerPressTime          ; 9718
B12C_971B:
    RTS                         ; 971B
UpdateIdleCounter:
; $0FF2/$0FF3 cleared by any held button (PadHeld), else +1 and compared with $0FF7
    LDA VT_412C                 ; 971C
    AND #$80                    ; 971F
    BNE B12C_9766               ; 9721
    LDA PadHeld                 ; 9723
    BEQ B12C_9730               ; 9725
    LDA #$00                    ; 9727
    STA IdleTimer               ; 9729
    STA IdleTimer+1             ; 972C
    RTS                         ; 972F
B12C_9730:
    LDA IdleTimer               ; 9730
    CLC                         ; 9733
    ADC #$01                    ; 9734
    STA IdleTimer               ; 9736
    LDA IdleTimer+1             ; 9739
    ADC #$00                    ; 973C
    STA IdleTimer+1             ; 973E
    LDA IdleTimer+1             ; 9741
    CMP IdleLimit+1             ; 9744
    BCC B12C_9766               ; 9747
    BNE B12C_9753               ; 9749
    LDA IdleTimer               ; 974B
    CMP IdleLimit               ; 974E
    BCC B12C_9766               ; 9751
B12C_9753:
    LDA #$04                    ; 9753
    STA VT_411C                 ; 9755
    LDA #$00                    ; 9758
    STA WarmBootSignature       ; 975A
    STA WarmBootSignature+1     ; 975D
    STA WarmBootSignature+2     ; 9760
    STA WarmBootSignature+3     ; 9763
B12C_9766:
    RTS                         ; 9766
B12C_9767:
; data region $259767-$259767 (table): bank 12C $9767: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $9767, read by LDA $9767,X at $8ED4 in the noise-channel note routine $8EB9 with X = the high nibble of the stream byte (four LSR at $8EBB, TAX at $8ECE; nibble $F returns at $8EC8 and $C at $8ECD, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $96A6 at $8EDE starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $9766 sets it too; entries 1-11 are noted at $9768
    .byte $01
; data region $259768-$259772 (table): drum sound numbers for noise-channel notes 0-B, read at $8ED4
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B12C_9773:
    .byte $00,$04,$08,$0C,$00,$0C
B12C_9779:
    .addr UpdateVolumeEnvelope  ; 9779
; data region $25977B-$25977C (table): jump table, 4 words, read at $8BAA with $0C65-flags & 6
    .addr B12C_8CA1             ; 977B
    .addr B12C_8CB5             ; 977D
    .addr B12C_8D06             ; 977F
B12C_9781:
; data region $259781-$259788 (table): per-channel end-of-sound jump table, 6 words, read at $95D2 with channel*2
    .addr B12C_95E3             ; 9781
    .addr B12C_95E3             ; 9783
    .addr SilenceTriangle       ; 9785
    .addr B12C_9631             ; 9787
    .addr B12C_9604             ; 9789
    .addr B12C_95E3             ; 978B
B12C_978D:
    .addr B12C_92E0             ; 978D
    .addr B12C_930A             ; 978F
    .addr B12C_9370             ; 9791
    .addr RunChannelFlowCommand ; 9793
B12C_9795:
; data region $259795-$2597B4 (table): note period table: $90CA reads it at $9795 (note*2 - transpose + 24) and $912F at $97AD (note*2 + transpose 0-24)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B12C_97AD:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02
; data region $2597CF-$2597DC (table): note period table: $90CA reads it at $9795 (note*2 - transpose + 24) and $912F at $97AD (note*2 + transpose 0-24)
    .byte $81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B12C_97DD:
; data region $2597DD-$2597F0 (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $9A78, $37 entries, CMP #$37 at $89F4)
    .byte $00,$05
    .addr B12C_9A2B             ; 97DF
B12C_97E1:
    .byte $00,$05
    .addr B12C_9A2B             ; 97E3
B12C_97E5:
    .byte $00,$05
    .addr B12C_9A31             ; 97E7
B12C_97E9:
    .byte $00,$05
    .addr B12C_9A3E             ; 97EB
B12C_97ED:
    .byte $00,$05
    .addr B12C_9A3E             ; 97EF
B12C_97F1:
; data region $2597F1-$259852 (table): volume envelope pointer table, 49 words up to the first envelope, read at $8BFA with the envelope number from a $Dx command
    .addr B12C_9853             ; 97F1
    .addr B12C_9859             ; 97F3
    .addr B12C_985F             ; 97F5
    .addr B12C_9865             ; 97F7
    .addr B12C_986B             ; 97F9
    .addr B12C_9872             ; 97FB
    .addr B12C_9878             ; 97FD
    .addr B12C_987E             ; 97FF
    .addr B12C_9884             ; 9801
    .addr B12C_988B             ; 9803
    .addr B12C_988F             ; 9805
    .addr B12C_9895             ; 9807
    .addr B12C_989B             ; 9809
    .addr B12C_98A5             ; 980B
    .addr B12C_98AB             ; 980D
    .addr B12C_98B1             ; 980F
    .addr B12C_98B6             ; 9811
    .addr B12C_98BD             ; 9813
    .addr B12C_98C4             ; 9815
    .addr B12C_98CA             ; 9817
    .addr B12C_98CF             ; 9819
    .addr B12C_98D5             ; 981B
    .addr B12C_98DC             ; 981D
    .addr B12C_98E2             ; 981F
    .addr B12C_98E9             ; 9821
    .addr B12C_98EF             ; 9823
    .addr B12C_98F8             ; 9825
    .addr B12C_98FD             ; 9827
    .addr B12C_9904             ; 9829
    .addr B12C_990A             ; 982B
    .addr B12C_9911             ; 982D
    .addr B12C_9917             ; 982F
    .addr B12C_991D             ; 9831
    .addr B12C_9926             ; 9833
    .addr B12C_992E             ; 9835
    .addr B12C_9934             ; 9837
    .addr B12C_9939             ; 9839
    .addr B12C_993F             ; 983B
    .addr B12C_9946             ; 983D
    .addr B12C_994D             ; 983F
    .addr B12C_9953             ; 9841
    .addr B12C_995A             ; 9843
    .addr B12C_9969             ; 9845
    .addr B12C_9978             ; 9847
    .addr B12C_9987             ; 9849
    .addr B12C_9996             ; 984B
    .addr B12C_999B             ; 984D
    .addr B12C_999C             ; 984F
    .addr B12C_99AC             ; 9851
B12C_9853:
; data region $259853-$2599BA (table): volume envelopes (each runs to $FF, or to $FE and its repeat count) pointed to by the 49 entries of the table at $97F1, read by StepVolumeEnvelope $8BF5
    .byte $14,$25,$34,$30,$11,$FF
B12C_9859:
    .byte $16,$25,$34,$30,$11,$FF
B12C_985F:
    .byte $15,$16,$15,$14,$13,$FF
B12C_9865:
    .byte $14,$25,$34,$43,$52,$FF
B12C_986B:
    .byte $18,$17,$16,$15,$14,$13,$FF
B12C_9872:
    .byte $14,$25,$36,$35,$34,$FF
B12C_9878:
    .byte $17,$28,$37,$30,$12,$FF
B12C_987E:
    .byte $17,$16,$15,$14,$13,$FF
B12C_9884:
    .byte $14,$15,$16,$15,$14,$13,$FF
B12C_988B:
    .byte $16,$25,$34,$FF
B12C_988F:
    .byte $16,$15,$34,$43,$52,$FF
B12C_9895:
    .byte $14,$14,$34,$43,$52,$FF
B12C_989B:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B12C_98A5:
    .byte $16,$15,$34,$43,$52,$FF
B12C_98AB:
    .byte $1A,$24,$23,$12,$11,$FF
B12C_98B1:
    .byte $19,$25,$34,$43,$FF
B12C_98B6:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B12C_98BD:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B12C_98C4:
    .byte $16,$15,$24,$33,$43,$FF
B12C_98CA:
    .byte $17,$15,$14,$43,$FF
B12C_98CF:
    .byte $1B,$16,$25,$34,$43,$FF
B12C_98D5:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B12C_98DC:
    .byte $19,$16,$25,$34,$43,$FF
B12C_98E2:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B12C_98E9:
    .byte $16,$16,$15,$14,$13,$FF
B12C_98EF:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B12C_98F8:
    .byte $18,$35,$24,$13,$FF
B12C_98FD:
    .byte $17,$16,$35,$34,$33,$12,$FF
B12C_9904:
    .byte $15,$16,$15,$14,$13,$FF
B12C_990A:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B12C_9911:
    .byte $1A,$18,$17,$16,$15,$FF
B12C_9917:
    .byte $18,$16,$25,$34,$43,$FF
B12C_991D:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B12C_9926:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B12C_992E:
    .byte $16,$15,$24,$33,$42,$FF
B12C_9934:
    .byte $14,$25,$34,$43,$FF
B12C_9939:
    .byte $15,$27,$16,$15,$14,$FF
B12C_993F:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B12C_9946:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B12C_994D:
    .byte $14,$16,$15,$14,$13,$FF
B12C_9953:
    .byte $14,$14,$35,$44,$53,$42,$FF
B12C_995A:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B12C_9969:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B12C_9978:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B12C_9987:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B12C_9996:
    .byte $FB,$10,$17,$FE,$FF
B12C_999B:
    .byte $FF
B12C_999C:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B12C_99AC:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B12C_99BB:
; data region $2599BB-$259A2A (table): DMC sample table, 28 entries of 4 bytes for $4010-$4013, read at $8F24; index = noise note + $0CD6 (3, $0F or $1B), up to $26
    .byte $0F
B12C_99BC:
    .byte $00
B12C_99BD:
    .byte $05
B12C_99BE:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B12C_9A2B:
; data region $259A2B-$259A47 (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $9A78, $37 entries, CMP #$37 at $89F4)
    .byte $01,$45,$24,$21,$11,$FF
B12C_9A31:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B12C_9A3E:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B12C_9A48:
    .byte $28,$29
; data region $259A4A-$259A77 (table): sound request table, 48 bytes up to the pointer table, read at $969F with the request number ($05CD)
    .byte $2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06,$07
    .byte $08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17
    .byte $18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B12C_9A78:
; data region $259A78-$259AC7 (table): sound pointer table, $37 words (CMP #$37 at $89F4), read at $8A0E
    .byte $00,$00
    .addr B12C_97DD             ; 9A7A
    .addr B12C_97E1             ; 9A7C
    .addr B12C_97E5             ; 9A7E
    .addr B12C_97E9             ; 9A80
    .addr B12C_97ED             ; 9A82
    .addr B12C_9CD9             ; 9A84
    .addr B12C_9CE3             ; 9A86
    .addr B12C_9CED             ; 9A88
    .addr B12C_9D0C             ; 9A8A
    .addr B12C_9D2A             ; 9A8C
    .addr B12C_9D98             ; 9A8E
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B12C_9ACC             ; 9AC8
    .addr B12C_9BE0             ; 9ACA
B12C_9ACC:
    .byte $02,$00
    .addr B12C_9AD6             ; 9ACE
    .byte $01
    .addr B12C_9B38             ; 9AD1
    .byte $02
    .addr B12C_9B96             ; 9AD4
B12C_9AD6:
    .byte $E9,$30,$EA,$05,$D5,$B1,$17,$72,$C1,$E4,$71,$C1,$71,$C1,$71,$C1
    .byte $71,$C1,$E3,$01,$C1,$01,$C1,$01,$C1,$01,$41,$41,$71,$71,$41,$41
    .byte $20,$40,$01,$21,$21,$51,$21,$21,$21,$E4,$B0,$90,$71,$91,$90,$B0
    .byte $E3,$01,$00,$20,$41,$40,$50,$73,$90,$70,$51,$50,$40,$21,$20,$00
    .byte $E4,$B1,$E3,$03,$E2,$01,$E3,$B0,$90,$90,$E2,$00,$E3,$51,$B1,$90
    .byte $70,$70,$B0,$21,$00,$20,$40,$50,$71,$90,$B2,$E2,$05,$FE,$FF
    .addr B12C_9AD6             ; 9B35
; data region $259B37-$259B37 (unused): a $FD byte after the closing $FE $FF jump (to $9AD6) of a sound stream: the jump is always taken, so the stream parser never reads it
    .byte $FD
B12C_9B38:
    .byte $EA,$05,$D5,$B1,$17,$72,$C1,$E4,$01,$C1,$41,$C1,$71,$C1,$E3,$01
    .byte $E4,$01,$01,$41,$41,$71,$71,$E3,$01,$01,$41,$40,$00,$41,$40,$00
    .byte $41,$40,$00,$71,$51,$51,$50,$20,$51,$50,$20,$51,$50,$20,$E4,$71
    .byte $E3,$21,$51,$51,$91,$91,$01,$01,$41,$41,$20,$40,$51,$20,$40,$51
    .byte $E4,$70,$90,$B1,$E3,$00,$20,$41,$51,$41,$51,$21,$41,$21,$41,$E4
    .byte $B1,$E3,$01,$41,$71,$B1,$E2,$03,$03,$FE,$FF
    .addr B12C_9B38             ; 9B93
; data region $259B95-$259B95 (unused): a $FD byte after the closing $FE $FF jump (to $9B38) of a sound stream: the jump is always taken, so the stream parser never reads it
    .byte $FD
B12C_9B96:
    .byte $EA,$05,$D5,$02,$E3,$01,$C1,$01,$01,$01,$C1,$01,$01,$41,$C1,$41
    .byte $41,$41,$C1,$41,$41,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$21,$C1,$21
    .byte $C1,$21,$21,$C1,$21,$51,$C1,$51,$C1,$41,$C1,$41,$C1,$51,$C1,$51
    .byte $C1,$21,$C1,$01,$01,$01,$C1,$41,$C1,$C1,$21,$C1,$21,$01,$C1,$21
    .byte $C1,$41,$C1,$71,$C1,$FE,$FF
    .addr B12C_9B96             ; 9BDD
; data region $259BDF-$259BDF (unused): a $FD byte after the closing $FE $FF jump (to $9B96) of a sound stream: the jump is always taken, so the stream parser never reads it
    .byte $FD
B12C_9BE0:
    .byte $02,$00
    .addr B12C_9BEA             ; 9BE2
    .byte $01
    .addr B12C_9C2C             ; 9BE5
    .byte $02
    .addr B12C_9C8D             ; 9BE8
B12C_9BEA:
    .byte $E9,$30,$EA,$04,$D5,$B1,$17,$72,$E4,$91,$E3,$01,$41,$03,$E4,$91
    .byte $E3,$41,$01,$E4,$91,$E3,$21,$51,$23,$E4,$91,$E3,$51,$21,$41,$71
    .byte $B1,$73,$41,$B1,$71,$93,$93,$93,$93,$B1,$91,$71,$B1,$B7,$91,$41
    .byte $01,$91,$97,$51,$21,$91,$51,$41,$21,$E4,$B1,$71,$9F,$FE,$FF
    .addr B12C_9BEA             ; 9C29
; data region $259C2B-$259C2B (unused): a $FD byte after the closing $FE $FF jump (to $9BEA) of a sound stream: the jump is always taken, so the stream parser never reads it
    .byte $FD
B12C_9C2C:
    .byte $EA,$04,$D5,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$21,$91,$51,$91,$21,$91,$51,$91,$E4,$B1,$E3,$71,$41,$71
    .byte $E4,$B1,$E3,$71,$41,$71,$E4,$91,$E3,$01,$41,$91,$01,$41,$91,$E2
    .byte $01,$41,$E3,$B1,$71,$41,$71,$41,$E4,$B1,$71,$E2,$41,$01,$E3,$91
    .byte $41,$91,$41,$01,$E4,$91,$E2,$21,$E3,$91,$51,$21,$B1,$71,$41,$E4
    .byte $B1,$91,$E3,$01,$41,$91,$E4,$91,$E3,$01,$41,$91,$FE,$FF
    .addr B12C_9C2C             ; 9C8A
; data region $259C8C-$259C8C (unused): a $FD byte after the closing $FE $FF jump (to $9C2C) of a sound stream: the jump is always taken, so the stream parser never reads it
    .byte $FD
B12C_9C8D:
    .byte $EA,$04,$D5,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$C1
    .byte $41,$41,$C1,$C1,$41,$41,$C1,$C1,$41,$41,$C1,$41,$41,$41,$41,$C1
    .byte $41,$41,$41,$C1,$41,$21,$21,$C1,$21,$41,$41,$C1,$41,$E4,$91,$C1
    .byte $E3,$01,$C1,$41,$C1,$91,$C1,$FE,$FF
    .addr B12C_9C8D             ; 9CD6
; data region $259CD8-$259CD8 (unused): a $FD byte after the closing $FE $FF jump (to $9C8D) of a sound stream: the jump is always taken, so the stream parser never reads it
    .byte $FD
B12C_9CD9:
    .byte $00,$04
    .addr B12C_9CDD             ; 9CDB
B12C_9CDD:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B12C_9CE3:
    .byte $00,$04
    .addr B12C_9CE7             ; 9CE5
B12C_9CE7:
    .byte $0F,$A0,$C0,$F0,$EF,$FF
B12C_9CED:
    .byte $00,$04
    .addr B12C_9CF1             ; 9CEF
B12C_9CF1:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B12C_9D0C:
    .byte $01,$04
    .addr B12C_9D13             ; 9D0E
    .byte $05
    .addr B12C_9D24             ; 9D11
B12C_9D13:
    .byte $01,$30,$88,$40,$F0,$00,$00,$00,$00,$01,$F0,$88,$20,$0A,$10,$0B
    .byte $FF
B12C_9D24:
    .byte $01,$AC,$00,$03,$32,$FF
B12C_9D2A:
    .byte $01,$04
    .addr B12C_9D31             ; 9D2C
    .byte $05
    .addr B12C_9D82             ; 9D2F
B12C_9D31:
    .byte $03,$F0,$81,$F0,$FE,$70,$FE,$30,$02,$30,$00,$02,$30,$83,$F0,$8E
    .byte $F0,$97,$F0,$9B,$F0,$AD,$F0,$AD,$F0,$B7,$F0,$CD,$F0,$D9,$F0,$F4
    .byte $E1,$02,$E1,$21,$E1,$32,$E1,$57,$D1,$68,$D1,$97,$D1,$AF,$D1,$E4
    .byte $C2,$01,$C2,$3F,$C2,$61,$C2,$AB,$B2,$D3,$B3,$2B,$B3,$5B,$B3,$C4
    .byte $B3,$FA,$B4,$76,$B4,$BA,$B5,$4E,$B5,$9E,$B6,$4E,$B6,$AE,$B6,$AE
    .byte $FF
B12C_9D82:
    .byte $03,$5C,$46,$33,$02,$00,$04,$52,$53,$54,$55,$56,$57,$68,$69,$6A
    .byte $6B,$7C,$7D,$7E,$7F,$FF
B12C_9D98:
    .byte $00,$04
    .addr B12C_9D9C             ; 9D9A
B12C_9D9C:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF,$00,$00,$00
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
    .byte $00,$00,$00,$00
