; Wake the Baby -- bank $12C, file $258000-$259FFF, CPU $8000-$9FFF
; code 3193 bytes, CPU data 1535, graphics 0, untouched 4621
.segment "BANK_12C"

    .byte $04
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
    .byte $00,$00,$00,$00,$00,$00,$0C,$24,$0C,$24,$0C,$24,$0C,$24,$CA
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
    .byte $00,$00,$00,$00,$00,$00,$24,$0C,$24,$0C,$24,$0C,$24,$0C,$CA
; data region $2580E0-$2580FF (sprite): bank 12C: sprite record at $80CD (pointer table at $8001): count byte at +$13 and 27 4-byte sprite entries, read by DrawSpriteRecord
    .byte $1B,$DC,$F4,$08,$00,$DC,$FC,$07,$80,$DC,$04,$08,$40,$E4,$F4,$09
    .byte $00,$E4,$FC,$04,$00,$E4,$04,$09,$40,$EC,$F4,$09,$00,$EC,$FC,$0A
    .byte $00,$EC,$04,$09,$40,$F4,$F4,$09,$00,$F4,$FC,$04,$00,$F4,$04,$09
    .byte $40
; data region $258111-$25814C (sprite): bank 12C: sprite record at $80CD (pointer table at $8001): count byte at +$13 and 27 4-byte sprite entries, read by DrawSpriteRecord
    .byte $FC,$F4,$03,$00,$FC,$FC,$04,$00,$FC,$04,$0B,$00,$04,$F4,$09,$80
    .byte $04,$FC,$04,$00,$04,$04,$09,$C0,$0C,$F4,$09,$80,$0C,$FC,$0C,$00
    .byte $0C,$04,$09,$C0,$14,$F4,$09,$80,$14,$FC,$04,$00,$14,$04,$09,$C0
    .byte $1C,$F4,$08,$80,$1C,$FC,$07,$00,$1C,$04,$08,$C0
B12C_814D:
; data region $25814D-$25815E (table): bank 12C: sprite record at $814D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 814F
    .byte $00,$00,$00,$00,$00,$00,$0C,$1C,$0C,$1C,$0C,$1C,$0C,$1C,$CA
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
    .byte $00,$00,$00,$00,$00,$00,$0C,$18,$0C,$18,$0C,$18,$0C,$18,$CA,$12
    .byte $F4,$E8,$1D,$00,$F4,$F0,$1E,$00,$F4,$F8,$1F,$00,$F4,$00,$20,$00
    .byte $F4,$08,$21,$00,$F4,$10,$22,$00,$FC,$E8,$23,$00,$FC,$F0,$24,$00
    .byte $FC,$F8,$25,$00,$FC,$00,$26,$00,$FC,$08,$27,$00,$FC,$10,$28,$00
    .byte $04,$E8,$29,$00,$04,$F0,$1E,$80,$04,$F8,$2A,$00,$04,$00,$2B,$00
    .byte $04,$08,$2C,$00,$04,$10,$2D,$00
B12C_8211:
; data region $258211-$258222 (table): bank 12C: sprite record at $8211 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 8213
    .byte $00,$00,$00,$00,$00,$00,$10,$20,$10,$20,$10,$20,$10,$20,$CA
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
    .byte $00,$00,$00,$00,$00,$00,$0C,$18,$0C,$18,$0C,$18,$0C,$18,$CA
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
    .byte $00,$00,$00,$00,$00,$00,$18,$0C,$18,$0C,$18,$0C,$18,$0C,$CA,$12
    .byte $E8,$F4,$05,$04,$E8,$FC,$06,$04,$E8,$04,$07,$04,$F0,$F4,$08,$04
    .byte $F0,$FC,$09,$04,$F0,$04,$0A,$04,$F8,$F4,$0B,$04,$F8,$FC,$0C,$04
    .byte $F8,$04,$0D,$04,$00,$F4,$0E,$04,$00,$FC,$0F,$04,$00,$04,$10,$04
    .byte $08,$F4,$11,$04,$08,$FC,$12,$04,$08,$04,$11,$44,$10,$F4,$13,$04
    .byte $10,$FC,$14,$04,$10,$04,$15,$04
B12C_835D:
; data region $25835D-$25836E (table): bank 12C: sprite record at $835D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 835F
    .byte $00,$00,$00,$00,$00,$00,$10,$20,$10,$20,$10,$20,$10,$20,$CA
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
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$CA,$04
    .byte $F8,$F8,$2B,$04,$F8,$00,$2C,$04,$00,$F8,$2D,$04,$00,$00,$2E,$04
B12C_8471:
; data region $258471-$258482 (table): bank 12C: sprite record at $8471 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 8473
    .byte $00,$00,$00,$00,$00,$00,$0C,$14,$0C,$14,$0C,$14,$0C,$14,$CA,$0F
    .byte $F4,$EC,$2F,$04,$F4,$F4,$30,$04,$F4,$FC,$31,$04,$F4,$04,$32,$04
    .byte $F4,$0C,$33,$04,$FC,$EC,$34,$04,$FC,$F4,$35,$04,$FC,$FC,$36,$04
    .byte $FC,$04,$37,$04,$FC,$0C,$38,$04,$04,$EC,$39,$04,$04,$F4,$3A,$04
    .byte $04,$FC,$3B,$04,$04,$04,$3C,$04,$04,$0C,$3D,$04
B12C_84C1:
; data region $2584C1-$2584D2 (table): bank 12C: sprite record at $84C1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 84C3
    .byte $00,$00,$00,$00,$00,$00,$0C,$18,$0C,$18,$0C,$18,$0C,$18,$CA,$12
    .byte $F4,$E8,$3E,$04,$F4,$F0,$3F,$04,$F4,$F8,$00,$08,$F4,$00,$01,$08
    .byte $F4,$08,$02,$08,$F4,$10,$03,$08,$FC,$E8,$04,$08,$FC,$F0,$05,$08
    .byte $FC,$F8,$06,$08,$FC,$00,$07,$08,$FC,$08,$08,$08,$FC,$10,$09,$08
    .byte $04,$E8,$0A,$08,$04,$F0,$3F,$84,$04,$F8,$0B,$08,$04,$00,$0C,$08
    .byte $04,$08,$0D,$08,$04,$10,$0E,$08
B12C_851D:
; data region $25851D-$25852E (table): bank 12C: sprite record at $851D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 851F
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA,$06
    .byte $F4,$F8,$2E,$00,$F4,$00,$0D,$40,$FC,$F8,$0F,$08,$FC,$00,$10,$08
    .byte $04,$F8,$11,$08,$04,$00,$12,$08
B12C_8549:
; data region $258549-$25855A (table): bank 12C: sprite record at $8549 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_896D             ; 854B
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$CA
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
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$CA,$04,$F8,$F8
    .byte $36,$09,$F8,$00,$37,$09,$00,$F8,$38,$09,$00,$00,$39,$09
B12C_88DD:
; data region $2588DD-$2588EE (table): bank 12C: sprite record at $88DD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$00,$00
    .addr B12C_897D             ; 88E1
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$CA,$04,$F8,$F8
    .byte $3A,$09,$F8,$00,$3B,$09,$00,$F8,$3C,$09,$00,$00,$3D,$09
B12C_8901:
; data region $258901-$258901 (table): bank 12C: sprite record at $8901 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
; data region $258903-$258912 (table): bank 12C: sprite record at $8901 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B12C_897D             ; 8905
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$CA,$04,$F8,$F8
    .byte $3E,$09,$F8,$00,$3F,$09,$00,$F8,$00,$0D,$00,$00,$01,$0D
B12C_8925:
; data region $258925-$258936 (table): bank 12C: sprite record at $8925 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$00,$00
    .addr B12C_897D             ; 8929
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$CA,$04,$F8,$F8
    .byte $02,$0D,$F8,$00,$03,$0D,$00,$F8,$04,$0D,$00,$00,$05,$0D
B12C_8949:
; data region $258949-$25895A (table): bank 12C: sprite record at $8949 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$00,$00
    .addr B12C_897D             ; 894D
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$CA,$04,$F8,$F8
    .byte $06,$0D,$F8,$00,$07,$0D,$00,$F8,$08,$0D,$00,$00,$09,$0D
B12C_896D:
    .byte $2B,$0E,$2A,$02,$12,$19,$20,$25,$27,$22,$36,$17,$37,$35,$23,$13
B12C_897D:
    .byte $02,$12,$20,$2B,$38,$27,$23,$13,$25,$35,$3C,$36,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
StopAllChannels:
; clears the channel sound numbers $0507-$050C and $056A, then SilenceApu
    LDA #$00                    ; 89AD
    STX $F2                     ; 89AF
    TAX                         ; 89B1
B12C_89B2:
    STA $0507,X                 ; 89B2
    INX                         ; 89B5
    CPX #$06                    ; 89B6
    BCC B12C_89B2               ; 89B8
    STA $056A                   ; 89BA
    LDX $F2                     ; 89BD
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
    STA $055E                   ; 89F1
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
    STX $F4                     ; 8A05
    STY $F5                     ; 8A07
    LDA $055E                   ; 8A09
    ASL A                       ; 8A0C
    TAY                         ; 8A0D
    LDA B12C_9A78,Y             ; 8A0E
    STA $F8                     ; 8A11
    INY                         ; 8A13
    LDA B12C_9A78,Y             ; 8A14
    STA $F9                     ; 8A17
    LDY #$00                    ; 8A19
    LDA ($F8),Y                 ; 8A1B
    STA $FA                     ; 8A1D
B12C_8A1F:
    INY                         ; 8A1F
    LDA ($F8),Y                 ; 8A20
    TAX                         ; 8A22
    LDA $055E                   ; 8A23
    CMP $0507,X                 ; 8A26
    BCS B12C_8A30               ; 8A29
    INY                         ; 8A2B
    INY                         ; 8A2C
    JMP B12C_8A96               ; 8A2D
B12C_8A30:
    INY                         ; 8A30
    LDA ($F8),Y                 ; 8A31
    STA $0525,X                 ; 8A33
    STA $F6                     ; 8A36
    INY                         ; 8A38
    LDA ($F8),Y                 ; 8A39
    STA $052B,X                 ; 8A3B
    STA $F7                     ; 8A3E
    LDA #$00                    ; 8A40
    STA $0519,X                 ; 8A42
    LDA #$01                    ; 8A45
    STA $0501,X                 ; 8A47
    CPX #$03                    ; 8A4A
    BEQ B12C_8A7A               ; 8A4C
    LDA #$F8                    ; 8A4E
    STA $0555,X                 ; 8A50
    CPX #$05                    ; 8A53
    BEQ B12C_8A7A               ; 8A55
    LDA #$00                    ; 8A57
    STA $0572,X                 ; 8A59
    STA $056D,X                 ; 8A5C
    STA $0586,X                 ; 8A5F
    CPX #$04                    ; 8A62
    BEQ B12C_8A7A               ; 8A64
    STA $058E,X                 ; 8A66
    CPX #$02                    ; 8A69
    BEQ B12C_8A7A               ; 8A6B
    STA $05B9,X                 ; 8A6D
    LDA #$01                    ; 8A70
    STA $05AD,X                 ; 8A72
    LDA #$80                    ; 8A75
    STA $05BB,X                 ; 8A77
B12C_8A7A:
    STY $F2                     ; 8A7A
    LDY #$00                    ; 8A7C
    LDA ($F6),Y                 ; 8A7E
    INY                         ; 8A80
    CMP #$10                    ; 8A81
    BCC B12C_8A8A               ; 8A83
    CPX #$04                    ; 8A85
    BEQ B12C_8A8A               ; 8A87
    DEY                         ; 8A89
B12C_8A8A:
    TYA                         ; 8A8A
    STA $0513,X                 ; 8A8B
    LDY $F2                     ; 8A8E
    LDA $055E                   ; 8A90
    STA $0507,X                 ; 8A93
B12C_8A96:
    DEC $FA                     ; 8A96
    BMI B12C_8A9D               ; 8A98
    JMP B12C_8A1F               ; 8A9A
B12C_8A9D:
    LDX $F4                     ; 8A9D
    LDY $F5                     ; 8A9F
    RTS                         ; 8AA1
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$BF,$89,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0,$00,$20,$C8,$8A,$60
B12C_8ABE:
    LDA #$30                    ; 8ABE
    STA SQ1_VOL,X               ; 8AC0
    JSR ApuWriteDelay           ; 8AC3
    BNE B12C_8ADA               ; 8AC6
RestoreMusicChannel:
; after the square-1 effect channel stops: rewrites channel 0's volume and period registers unless it is resting ($0513 & $41, $0569)
    LDA $0513,X                 ; 8AC8
    AND #$41                    ; 8ACB
    ORA $0569                   ; 8ACD
    BNE B12C_8ABE               ; 8AD0
    LDA $055B,X                 ; 8AD2
    JSR RewriteChannelVolume    ; 8AD5
    LDX #$00                    ; 8AD8
B12C_8ADA:
    LDA $05A9,X                 ; 8ADA
    STA SQ1_LO,Y                ; 8ADD
    JSR ApuWriteDelay           ; 8AE0
    LDA $0555,X                 ; 8AE3
    ORA #$08                    ; 8AE6
    STA SQ1_HI,Y                ; 8AE8
    JMP ApuWriteDelay           ; 8AEB
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$A2
    .byte $8A
UpdateSoundChannels:
; UpdateSoundChannel for each of the 6 channels whose $0507,X is not 0
    LDX #$00                    ; 8B0F
    LDY #$00                    ; 8B11
B12C_8B13:
    STX $0558                   ; 8B13
    STY $055D                   ; 8B16
    LDA $0507,X                 ; 8B19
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
    LDA $0569                   ; 8B31
    BEQ B12C_8B3D               ; 8B34
    LDA $0507,X                 ; 8B36
    CMP #$27                    ; 8B39
    BNE B12C_8B2D               ; 8B3B
B12C_8B3D:
    DEC $0501,X                 ; 8B3D
    BNE B12C_8B54               ; 8B40
    LDY #$00                    ; 8B42
    LDA $0525,X                 ; 8B44
    STA $F0                     ; 8B47
    LDA $052B,X                 ; 8B49
    STA $F1                     ; 8B4C
    LDA $0513,X                 ; 8B4E
    JMP ReadChannelCommand      ; 8B51
B12C_8B54:
    CPX #$02                    ; 8B54
    BEQ B12C_8BC9               ; 8B56
    BCS B12C_8B2D               ; 8B58
    LDA $0513,X                 ; 8B5A
    AND #$41                    ; 8B5D
    BNE B12C_8B2D               ; 8B5F
    LDA $05BB,X                 ; 8B61
    BMI B12C_8B8A               ; 8B64
    LDA $050D,X                 ; 8B66
    STA $F2                     ; 8B69
    LDA $05BB,X                 ; 8B6B
    AND #$10                    ; 8B6E
    BEQ B12C_8B77               ; 8B70
    LDA $F2                     ; 8B72
    ASL A                       ; 8B74
    STA $F2                     ; 8B75
B12C_8B77:
    LDA $0501,X                 ; 8B77
B12C_8B7A:
    SEC                         ; 8B7A
    SBC $F2                     ; 8B7B
    BEQ B12C_8BB9               ; 8B7D
    BCS B12C_8B7A               ; 8B7F
B12C_8B81:
    LDA $0513,X                 ; 8B81
    AND #$06                    ; 8B84
    CMP #$06                    ; 8B86
    BEQ B12C_8B99               ; 8B88
B12C_8B8A:
    LDA $0572,X                 ; 8B8A
    AND #$10                    ; 8B8D
    BEQ B12C_8B99               ; 8B8F
    DEC $05AD,X                 ; 8B91
    BNE B12C_8B99               ; 8B94
    INC $05AD,X                 ; 8B96
B12C_8B99:
    DEC $0599,X                 ; 8B99
    BNE B12C_8BB8               ; 8B9C
    INC $0599,X                 ; 8B9E
    JSR CheckNoteRelease        ; 8BA1
    LDA $0513,X                 ; 8BA4
    AND #$06                    ; 8BA7
    TAY                         ; 8BA9
    LDA B12C_9779,Y             ; 8BAA
    STA $F2                     ; 8BAD
    INY                         ; 8BAF
    LDA B12C_9779,Y             ; 8BB0
    STA $F3                     ; 8BB3
    JMP ($00F2)                 ; 8BB5
B12C_8BB8:
    RTS                         ; 8BB8
B12C_8BB9:
    LDA $0591,X                 ; 8BB9
    STA $FC                     ; 8BBC
    LDA $0594,X                 ; 8BBE
    STA $FD                     ; 8BC1
    JSR RecordPeriodHistory     ; 8BC3
    JMP B12C_8B81               ; 8BC6
B12C_8BC9:
    INC $0564                   ; 8BC9
    LDA $0564                   ; 8BCC
    AND #$40                    ; 8BCF
    BNE B12C_8BF4               ; 8BD1
    LDA $0564                   ; 8BD3
    AND #$0F                    ; 8BD6
    BNE B12C_8BF4               ; 8BD8
    LDA $0561,X                 ; 8BDA
    BEQ B12C_8BF4               ; 8BDD
    CMP #$80                    ; 8BDF
    BCS B12C_8BF4               ; 8BE1
    LDA $0589                   ; 8BE3
    SEC                         ; 8BE6
    SBC #$40                    ; 8BE7
    BCC B12C_8BF4               ; 8BE9
    STA $0589                   ; 8BEB
    STA TRI_LINEAR              ; 8BEE
    JSR ApuWriteDelay           ; 8BF1
B12C_8BF4:
    RTS                         ; 8BF4
UpdateVolumeEnvelope:
; volume envelope $0597,X (pointer table) step $059B,X to the channel volume
    LDA $0597,X                 ; 8BF5
    ASL A                       ; 8BF8
    TAY                         ; 8BF9
    LDA B12C_97F1,Y             ; 8BFA
    STA $F2                     ; 8BFD
    INY                         ; 8BFF
    LDA B12C_97F1,Y             ; 8C00
    STA $F3                     ; 8C03
B12C_8C05:
    LDA $059B,X                 ; 8C05
    TAY                         ; 8C08
    LDA ($F2),Y                 ; 8C09
    CMP #$FB                    ; 8C0B
    BCS B12C_8C6A               ; 8C0D
    CMP #$10                    ; 8C0F
    BCC B12C_8C1A               ; 8C11
    LSR A                       ; 8C13
    LSR A                       ; 8C14
    LSR A                       ; 8C15
    LSR A                       ; 8C16
    STA $0599,X                 ; 8C17
B12C_8C1A:
    INC $059B,X                 ; 8C1A
    LDA ($F2),Y                 ; 8C1D
    AND #$0F                    ; 8C1F
    BEQ WriteChannelVolume      ; 8C21
    SEC                         ; 8C23
    SBC $05BF,X                 ; 8C24
    BCC B12C_8C2D               ; 8C27
    BEQ B12C_8C2D               ; 8C29
    BNE WriteChannelVolume      ; 8C2B
B12C_8C2D:
    LDA #$01                    ; 8C2D
WriteChannelVolume:
; A to $055B,X, limited by $056D,X, ORed with $0567,X duty and written to SQ1_VOL+X
    STA $055B,X                 ; 8C2F
RewriteChannelVolume:
; A ORed with the level $055B,X, limited by $056D,X, with duty $0567,X to SQ1_VOL+X
    ORA $055B,X                 ; 8C32
    BEQ B12C_8C3F               ; 8C35
    SEC                         ; 8C37
    SBC $056D,X                 ; 8C38
    BCC B12C_8C5C               ; 8C3B
    BEQ B12C_8C5C               ; 8C3D
B12C_8C3F:
    STA $F2                     ; 8C3F
    LDA $0572,X                 ; 8C41
    AND #$20                    ; 8C44
    BNE B12C_8C60               ; 8C46
    LDA $F2                     ; 8C48
    ORA $0567,X                 ; 8C4A
B12C_8C4D:
    JSR GetChannelApuOffset     ; 8C4D
    BCS B12C_8C58               ; 8C50
    STA SQ1_VOL,X               ; 8C52
    JSR ApuWriteDelay           ; 8C55
B12C_8C58:
    LDX $0558                   ; 8C58
    RTS                         ; 8C5B
B12C_8C5C:
    LDA #$01                    ; 8C5C
    BNE B12C_8C3F               ; 8C5E
B12C_8C60:
    LDA $05B9,X                 ; 8C60
    AND #$F0                    ; 8C63
    ORA $F2                     ; 8C65
    JMP B12C_8C4D               ; 8C67
B12C_8C6A:
    CMP #$FE                    ; 8C6A
    BEQ B12C_8C7C               ; 8C6C
    BCS B12C_8CEF               ; 8C6E
    INC $059B,X                 ; 8C70
    LDA $059B,X                 ; 8C73
    STA $059F,X                 ; 8C76
    JMP B12C_8C05               ; 8C79
B12C_8C7C:
    INY                         ; 8C7C
    INC $059D,X                 ; 8C7D
    LDA ($F2),Y                 ; 8C80
    CMP $059D,X                 ; 8C82
    BNE B12C_8C98               ; 8C85
    LDA #$00                    ; 8C87
    STA $059D,X                 ; 8C89
    STA $059F,X                 ; 8C8C
    INC $059B,X                 ; 8C8F
    INC $059B,X                 ; 8C92
    JMP B12C_8C05               ; 8C95
B12C_8C98:
    LDA $059F,X                 ; 8C98
    STA $059B,X                 ; 8C9B
    JMP B12C_8C05               ; 8C9E
B12C_8CA1:
; data region $258CA1-$258CB4 (code): sound driver code, reached from the jump tables at $9779, $9781, $978D, $939F or from decoded driver code by branches and calls
    .byte $DE,$9B,$05,$30,$49,$DE,$5B,$05,$30,$06,$BD,$5B,$05,$4C,$2F,$8C
    .byte $FE,$5B,$05,$60
B12C_8CB5:
    LDA $0513,X                 ; 8CB5
    AND #$02                    ; 8CB8
    BNE B12C_8D06               ; 8CBA
CheckNoteRelease:
; once the time left $0501,X falls below $05A1,X, sets the release bits (6) in $0513,X
    LDA $0513,X                 ; 8CBC
    AND #$06                    ; 8CBF
    CMP #$06                    ; 8CC1
    BEQ B12C_8CF9               ; 8CC3
    LDA $0501,X                 ; 8CC5
    CMP $05A1,X                 ; 8CC8
    BCS B12C_8CF9               ; 8CCB
    LDA $0513,X                 ; 8CCD
    ORA #$06                    ; 8CD0
    STA $0513,X                 ; 8CD2
    LDA $05B9,X                 ; 8CD5
    AND #$0C                    ; 8CD8
    BNE B12C_8CFA               ; 8CDA
    JMP SelectReleaseVolumeFlags; 8CDC
SelectReleaseVolumeFlags:
; at the release: sets $0572,X bit 5 if bit 1 of $05B9,X is set
    LDA $05B9,X                 ; 8CDF
    AND #$02                    ; 8CE2
    BEQ B12C_8CEE               ; 8CE4
    LDA $0572,X                 ; 8CE6
    ORA #$20                    ; 8CE9
    STA $0572,X                 ; 8CEB
B12C_8CEE:
    RTS                         ; 8CEE
B12C_8CEF:
    LDA $0513,X                 ; 8CEF
    ORA #$04                    ; 8CF2
    AND #$FD                    ; 8CF4
    STA $0513,X                 ; 8CF6
B12C_8CF9:
    RTS                         ; 8CF9
B12C_8CFA:
    LSR A                       ; 8CFA
    LSR A                       ; 8CFB
    STA $F2                     ; 8CFC
    JSR SelectReleaseVolumeFlags; 8CFE
    LDA $F2                     ; 8D01
    JMP WriteChannelVolume      ; 8D03
B12C_8D06:
    LDA $05BB,X                 ; 8D06
    BMI B12C_8D35               ; 8D09
    STY $F2                     ; 8D0B
    LDA $05BB,X                 ; 8D0D
    AND #$0F                    ; 8D10
    STA $F4                     ; 8D12
    LDA $05BD,X                 ; 8D14
    SEC                         ; 8D17
    SBC #$01                    ; 8D18
    AND #$03                    ; 8D1A
    SEC                         ; 8D1C
    SBC $F4                     ; 8D1D
    AND #$03                    ; 8D1F
    CPX #$01                    ; 8D21
    BNE B12C_8D27               ; 8D23
    ORA #$04                    ; 8D25
B12C_8D27:
    TAY                         ; 8D27
    LDA $05C1,Y                 ; 8D28
    STA $FC                     ; 8D2B
    LDA $05C9,Y                 ; 8D2D
    STA $FD                     ; 8D30
    JSR WritePeriodRegisters    ; 8D32
B12C_8D35:
    LDA $05B9,X                 ; 8D35
    AND #$0C                    ; 8D38
    BNE B12C_8CF9               ; 8D3A
    LDA $0597,X                 ; 8D3C
    BMI B12C_8D66               ; 8D3F
    LDA $059B,X                 ; 8D41
    BMI B12C_8D66               ; 8D44
    DEC $05A7,X                 ; 8D46
    BEQ B12C_8D4E               ; 8D49
    JMP UpdateVolumeEnvelope    ; 8D4B
B12C_8D4E:
    INC $05BF,X                 ; 8D4E
    LDA $05BF,X                 ; 8D51
    CMP #$10                    ; 8D54
    BCC B12C_8D5D               ; 8D56
    LDA #$0F                    ; 8D58
    STA $05BF,X                 ; 8D5A
B12C_8D5D:
    LDA $05A5,X                 ; 8D5D
    STA $05A7,X                 ; 8D60
    JMP UpdateVolumeEnvelope    ; 8D63
B12C_8D66:
    DEC $05A7,X                 ; 8D66
    BNE B12C_8CF9               ; 8D69
    LDA $05A5,X                 ; 8D6B
    STA $05A7,X                 ; 8D6E
    DEC $055B,X                 ; 8D71
    BMI B12C_8D7F               ; 8D74
    LDA #$01                    ; 8D76
    CMP $055B,X                 ; 8D78
    BEQ B12C_8D7F               ; 8D7B
    BCS B12C_8D85               ; 8D7D
B12C_8D7F:
    LDA $055B,X                 ; 8D7F
    JMP RewriteChannelVolume    ; 8D82
B12C_8D85:
    INC $055B,X                 ; 8D85
    RTS                         ; 8D88
StepPitchEnvelope:
; pitch-envelope table (index $05B1,X, position $05B3,X): step * $05AF,X added to or taken from the base period; $FB-$FF loop/end codes
    LDA $05B1,X                 ; 8D89
    ASL A                       ; 8D8C
    TAY                         ; 8D8D
    LDA B12C_97F1,Y             ; 8D8E
    STA $F2                     ; 8D91
    INY                         ; 8D93
    LDA B12C_97F1,Y             ; 8D94
    STA $F3                     ; 8D97
    LDA $05B3,X                 ; 8D99
    TAY                         ; 8D9C
    LDA ($F2),Y                 ; 8D9D
    CMP #$FB                    ; 8D9F
    BCS B12C_8E15               ; 8DA1
    CMP #$10                    ; 8DA3
    BCC B12C_8DAE               ; 8DA5
    LSR A                       ; 8DA7
    LSR A                       ; 8DA8
    LSR A                       ; 8DA9
    LSR A                       ; 8DAA
    STA $05AD,X                 ; 8DAB
B12C_8DAE:
    INC $05B3,X                 ; 8DAE
    LDA ($F2),Y                 ; 8DB1
    AND #$0F                    ; 8DB3
    STA $F2                     ; 8DB5
    CMP #$08                    ; 8DB7
    BCS B12C_8DC2               ; 8DB9
    JSR ScalePitchStep          ; 8DBB
    JSR AddToBasePeriod         ; 8DBE
    RTS                         ; 8DC1
B12C_8DC2:
    LDA #$10                    ; 8DC2
    SEC                         ; 8DC4
    SBC $F2                     ; 8DC5
    STA $F2                     ; 8DC7
    JSR ScalePitchStep          ; 8DC9
    JSR SubtractFromBasePeriod  ; 8DCC
    RTS                         ; 8DCF
ScalePitchStep:
; $F2 = $F2 * $05AF,X by repeated addition
    LDA $05AF,X                 ; 8DD0
    TAX                         ; 8DD3
    LDA $F2                     ; 8DD4
B12C_8DD6:
    DEX                         ; 8DD6
    BEQ B12C_8DDF               ; 8DD7
    CLC                         ; 8DD9
    ADC $F2                     ; 8DDA
    JMP B12C_8DD6               ; 8DDC
B12C_8DDF:
    LDX $0558                   ; 8DDF
    STA $F2                     ; 8DE2
    RTS                         ; 8DE4
AddToBasePeriod:
; $FC/$FD = base period $0591/$0594,X + A
    CLC                         ; 8DE5
    ADC $0591,X                 ; 8DE6
    STA $FC                     ; 8DE9
    BCC B12C_8DF5               ; 8DEB
    LDA $0594,X                 ; 8DED
    STA $FD                     ; 8DF0
    INC $FD                     ; 8DF2
    RTS                         ; 8DF4
B12C_8DF5:
    LDA $0594,X                 ; 8DF5
    STA $FD                     ; 8DF8
    RTS                         ; 8DFA
SubtractFromBasePeriod:
; $FC/$FD = base period $0591/$0594,X - $F2
    LDA $0591,X                 ; 8DFB
    SEC                         ; 8DFE
    SBC $F2                     ; 8DFF
    BCS B12C_8E0D               ; 8E01
    STA $FC                     ; 8E03
    LDA $0594,X                 ; 8E05
    STA $FD                     ; 8E08
    DEC $FD                     ; 8E0A
    RTS                         ; 8E0C
B12C_8E0D:
    STA $FC                     ; 8E0D
    LDA $0594,X                 ; 8E0F
    STA $FD                     ; 8E12
    RTS                         ; 8E14
B12C_8E15:
    CMP #$FE                    ; 8E15
    BEQ B12C_8E27               ; 8E17
    BCS B12C_8E4C               ; 8E19
    INC $05B3,X                 ; 8E1B
    LDA $05B3,X                 ; 8E1E
    STA $05B5,X                 ; 8E21
    JMP StepPitchEnvelope       ; 8E24
B12C_8E27:
    INY                         ; 8E27
    INC $05B7,X                 ; 8E28
    LDA ($F2),Y                 ; 8E2B
    CMP $05B7,X                 ; 8E2D
    BNE B12C_8E43               ; 8E30
    LDA #$00                    ; 8E32
    STA $05B7,X                 ; 8E34
    STA $05B5,X                 ; 8E37
    INC $05B3,X                 ; 8E3A
    INC $05B3,X                 ; 8E3D
    JMP StepPitchEnvelope       ; 8E40
B12C_8E43:
    LDA $05B5,X                 ; 8E43
    STA $05B3,X                 ; 8E46
    JMP StepPitchEnvelope       ; 8E49
B12C_8E4C:
    LDA #$FF                    ; 8E4C
    STA $05AD,X                 ; 8E4E
    RTS                         ; 8E51
ReadChannelCommand:
; dispatches the command byte at ($F0),Y: notes, $C0-$F0 commands through a pointer table, flow commands
    LSR A                       ; 8E52
    BCC ParseCommandsFormat0    ; 8E53
    JMP ParseCommandsFormat1    ; 8E55
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a four-word pointer table, other bytes are notes (StartNote); the noise channel has its own $Dx/$Ex/$Fx decoding (same code as ParseCommandsFormat0 in other games); Smart Monkey bank 0EC $84AC
    LDA $0558                   ; 8E58
    CMP #$03                    ; 8E5B
    BEQ B12C_8E85               ; 8E5D
    LDA ($F0),Y                 ; 8E5F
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
    STA $F2                     ; 8E73
    INX                         ; 8E75
    LDA B12C_978D,X             ; 8E76
    STA $F3                     ; 8E79
    LDX $0558                   ; 8E7B
    LDA ($F0),Y                 ; 8E7E
    AND #$0F                    ; 8E80
    JMP ($00F2)                 ; 8E82
B12C_8E85:
    LDA ($F0),Y                 ; 8E85
    AND #$F0                    ; 8E87
    CMP #$F0                    ; 8E89
    BNE B12C_8E9B               ; 8E8B
    LDA ($F0),Y                 ; 8E8D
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
    LDA ($F0),Y                 ; 8EA6
    AND #$0F                    ; 8EA8
    STA $050D,X                 ; 8EAA
    LDA $0513,X                 ; 8EAD
    AND #$7F                    ; 8EB0
    STA $0513,X                 ; 8EB2
    INY                         ; 8EB5
    JMP B12C_8E85               ; 8EB6
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA ($F0),Y                 ; 8EB9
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
    LDA $0516                   ; 8ECF
    BMI B12C_8F0C               ; 8ED2
    LDA B12C_9767,X             ; 8ED4
    LDX $0558                   ; 8ED7
    CMP #$37                    ; 8EDA
    BCS PlayDmcSample           ; 8EDC
    JMP PlayDrumSound           ; 8EDE
B12C_8EE1:
    LDA $0513,X                 ; 8EE1
    ORA #$80                    ; 8EE4
    STA $0513,X                 ; 8EE6
    LDA ($F0),Y                 ; 8EE9
    AND #$0F                    ; 8EEB
    CMP #$04                    ; 8EED
    BNE B12C_8EFA               ; 8EEF
    LDA #$03                    ; 8EF1
    STA $0584                   ; 8EF3
B12C_8EF6:
    INY                         ; 8EF6
    JMP B12C_8E85               ; 8EF7
B12C_8EFA:
    CMP #$03                    ; 8EFA
    BNE B12C_8F03               ; 8EFC
    LDA #$0F                    ; 8EFE
    STA $0584                   ; 8F00
B12C_8F03:
    BNE B12C_8EF6               ; 8F03
    LDA #$1B                    ; 8F05
    .byte $8D
; data region $258F08-$258F0B (code): code that decoded code at $8F05 (bank 12C) branches, falls or calls into; not decoded by disasm.py
    .byte $84,$05,$D0,$EA
B12C_8F0C:
    TXA                         ; 8F0C
    CLC                         ; 8F0D
    ADC $0584                   ; 8F0E
    BNE B12C_8F1C               ; 8F11
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 8F13
    SBC #$35                    ; 8F14
    STA $055E                   ; 8F16
    LDA $055E                   ; 8F19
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
    LDA ($F0),Y                 ; 8F44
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
    LDA ($F0),Y                 ; 8F5A
    BNE B12C_8F62               ; 8F5C
B12C_8F5E:
    CPX #$05                    ; 8F5E
    BEQ B12C_8F62               ; 8F60
B12C_8F62:
    AND #$F0                    ; 8F62
    CMP #$00                    ; 8F64
    BNE B12C_8FDB               ; 8F66
    LDA ($F0),Y                 ; 8F68
    AND #$0F                    ; 8F6A
    BNE B12C_8F71               ; 8F6C
    JMP B12C_8FDB               ; 8F6E
B12C_8F71:
    STA $050D,X                 ; 8F71
    LDA $0513,X                 ; 8F74
    AND #$F9                    ; 8F77
    STA $0513,X                 ; 8F79
    INY                         ; 8F7C
    LDA ($F0),Y                 ; 8F7D
    CPX #$02                    ; 8F7F
    BEQ B12C_8FC9               ; 8F81
    CPX #$05                    ; 8F83
    BNE B12C_8F8F               ; 8F85
    LDA #$30                    ; 8F87
    STA $0567,X                 ; 8F89
    JMP B12C_8FD3               ; 8F8C
B12C_8F8F:
    STA $0567,X                 ; 8F8F
    INY                         ; 8F92
    LDA ($F0),Y                 ; 8F93
    CMP #$88                    ; 8F95
    BEQ B12C_8FBC               ; 8F97
    LDA $0513,X                 ; 8F99
    ORA #$80                    ; 8F9C
    STA $0513,X                 ; 8F9E
    LDA ($F0),Y                 ; 8FA1
B12C_8FA3:
    CPX #$04                    ; 8FA3
    BNE B12C_8FAA               ; 8FA5
    STA $057A                   ; 8FA7
B12C_8FAA:
    JSR GetChannelApuOffset     ; 8FAA
    BCS B12C_8FB5               ; 8FAD
    STA SQ1_SWEEP,X             ; 8FAF
    JSR ApuWriteDelay           ; 8FB2
B12C_8FB5:
    LDX $0558                   ; 8FB5
    INY                         ; 8FB8
B12C_8FB9:
    JMP ParseCommandsFormat1    ; 8FB9
B12C_8FBC:
    LDA $0513,X                 ; 8FBC
    AND #$7F                    ; 8FBF
    STA $0513,X                 ; 8FC1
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
    LDA ($F0),Y                 ; 8FDF
    CMP #$10                    ; 8FE1
    BNE B12C_8FE6               ; 8FE3
    INY                         ; 8FE5
B12C_8FE6:
    LDA $050D,X                 ; 8FE6
    STA $0501,X                 ; 8FE9
    LDA ($F0),Y                 ; 8FEC
    CPX #$02                    ; 8FEE
    BEQ B12C_9015               ; 8FF0
    LSR A                       ; 8FF2
    LSR A                       ; 8FF3
    LSR A                       ; 8FF4
    LSR A                       ; 8FF5
    STA $0561,X                 ; 8FF6
    CPX #$05                    ; 8FF9
    BEQ B12C_9007               ; 8FFB
    LDA $0567,X                 ; 8FFD
    AND #$10                    ; 9000
    BEQ B12C_9031               ; 9002
    LDA $0561,X                 ; 9004
B12C_9007:
    ORA $0567,X                 ; 9007
B12C_900A:
    JSR GetChannelApuOffset     ; 900A
    BCS B12C_9015               ; 900D
    STA SQ1_VOL,X               ; 900F
    JSR ApuWriteDelay           ; 9012
B12C_9015:
    LDX $0558                   ; 9015
    LDA ($F0),Y                 ; 9018
    AND #$0F                    ; 901A
    CPX #$05                    ; 901C
    BEQ B12C_9029               ; 901E
    STA $FD                     ; 9020
    LDA ($F0),Y                 ; 9022
    BEQ B12C_9029               ; 9024
    INY                         ; 9026
    LDA ($F0),Y                 ; 9027
B12C_9029:
    STA $FC                     ; 9029
    JSR WriteChannelPeriod      ; 902B
    JMP SaveChannelPointer      ; 902E
B12C_9031:
    LDA $0567,X                 ; 9031
    JMP B12C_900A               ; 9034
StartTriangleNote:
; triangle linear counter from $0563 and the command's low nibble
    LDA ($F0),Y                 ; 9037
    AND #$0F                    ; 9039
    TAX                         ; 903B
    INX                         ; 903C
    LDA #$00                    ; 903D
    STA $0564                   ; 903F
    LDA $0563                   ; 9042
    STA $F2                     ; 9045
    BEQ B12C_9060               ; 9047
    CMP #$80                    ; 9049
    BCS B12C_9077               ; 904B
    INC $F2                     ; 904D
    LDA $F2                     ; 904F
B12C_9051:
    DEX                         ; 9051
    BEQ B12C_905C               ; 9052
    CLC                         ; 9054
    ADC $F2                     ; 9055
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
    STA $0589                   ; 9068
    LDX $0558                   ; 906B
    LDA $0572,X                 ; 906E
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
    STA $0599,X                 ; 907F
    LDA $0561,X                 ; 9082
    JSR WriteChannelVolume      ; 9085
    LDA $0597,X                 ; 9088
    AND #$0F                    ; 908B
    STA $059B,X                 ; 908D
    LDA $0513,X                 ; 9090
    AND #$BB                    ; 9093
    ORA #$02                    ; 9095
    STA $0513,X                 ; 9097
    LDA $0572,X                 ; 909A
    AND #$DF                    ; 909D
    STA $0572,X                 ; 909F
    JMP SetNotePeriod           ; 90A2
SelectNoteVolumeFlags:
; at a note start: $0572,X bit 5 = bit 0 of $05B9,X
    LDA $0572,X                 ; 90A5
    AND #$DF                    ; 90A8
    STA $0572,X                 ; 90AA
    LDA $05B9,X                 ; 90AD
    LSR A                       ; 90B0
    BCC B12C_90BB               ; 90B1
    LDA $0572,X                 ; 90B3
    ORA #$20                    ; 90B6
    STA $0572,X                 ; 90B8
B12C_90BB:
    RTS                         ; 90BB
B12C_90BC:
    AND #$7F                    ; 90BC
    STA $F4                     ; 90BE
    TXA                         ; 90C0
    SEC                         ; 90C1
    SBC $F4                     ; 90C2
    BCS B12C_912E               ; 90C4
    SEC                         ; 90C6
    SBC #$E8                    ; 90C7
    TAX                         ; 90C9
    LDA B12C_9795,X             ; 90CA
    STA $FC                     ; 90CD
    INX                         ; 90CF
    LDA B12C_9795,X             ; 90D0
    STA $FD                     ; 90D3
    JMP B12C_913A               ; 90D5
StartChannelNote:
; note command: length, envelopes, then SetNotePeriod
    JSR SetNoteLength           ; 90D8
    CPX #$02                    ; 90DB
    BNE B12C_90E2               ; 90DD
    JMP StartTriangleNote       ; 90DF
B12C_90E2:
    JSR SelectNoteVolumeFlags   ; 90E2
    LDA $0597,X                 ; 90E5
    BMI B12C_907D               ; 90E8
    LDA #$00                    ; 90EA
    STA $05BF,X                 ; 90EC
    STA $059B,X                 ; 90EF
    STA $059F,X                 ; 90F2
    STA $059D,X                 ; 90F5
    STA $0599,X                 ; 90F8
    INC $0599,X                 ; 90FB
    STY $F4                     ; 90FE
    JSR UpdateVolumeEnvelope    ; 9100
    LDY $F4                     ; 9103
    LDA $0513,X                 ; 9105
    AND #$B9                    ; 9108
    STA $0513,X                 ; 910A
    LDA $0572,X                 ; 910D
    AND #$DF                    ; 9110
    STA $0572,X                 ; 9112
SetNotePeriod:
; period from the note table (high nibble of the command, transposed by $058E,X, octave shift $058B,X) to $0591/$0594,X and the APU
    LDA ($F0),Y                 ; 9115
    AND #$F0                    ; 9117
    LSR A                       ; 9119
    LSR A                       ; 911A
    LSR A                       ; 911B
    TAX                         ; 911C
    TYA                         ; 911D
    PHA                         ; 911E
    LDY $0558                   ; 911F
    LDA $058E,Y                 ; 9122
    BEQ B12C_912F               ; 9125
    BMI B12C_90BC               ; 9127
    TXA                         ; 9129
    CLC                         ; 912A
    ADC $058E,Y                 ; 912B
B12C_912E:
    TAX                         ; 912E
B12C_912F:
    LDA B12C_97AD,X             ; 912F
    STA $FC                     ; 9132
    INX                         ; 9134
    LDA B12C_97AD,X             ; 9135
    STA $FD                     ; 9138
B12C_913A:
    PLA                         ; 913A
    TAY                         ; 913B
    LDX $0558                   ; 913C
    LDA $058B,X                 ; 913F
    TAX                         ; 9142
B12C_9143:
    CPX #$05                    ; 9143
    BEQ B12C_914E               ; 9145
    LSR $FD                     ; 9147
    ROR $FC                     ; 9149
    INX                         ; 914B
    BNE B12C_9143               ; 914C
B12C_914E:
    LDX $0558                   ; 914E
    LDA $FC                     ; 9151
    STA $0591,X                 ; 9153
    LDA $FD                     ; 9156
    STA $0594,X                 ; 9158
    CPX #$02                    ; 915B
    BEQ B12C_917A               ; 915D
    LDA $05BB,X                 ; 915F
    BMI B12C_9167               ; 9162
    JSR RecordPeriodHistory     ; 9164
B12C_9167:
    LDA $0572,X                 ; 9167
    AND #$10                    ; 916A
    BEQ B12C_917A               ; 916C
    LDA $05AB,X                 ; 916E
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
    LDA $0572,X                 ; 918B
    AND #$10                    ; 918E
    BEQ B12C_919A               ; 9190
    LDA $05AD,X                 ; 9192
    CMP #$FF                    ; 9195
    BNE B12C_919A               ; 9197
    RTS                         ; 9199
B12C_919A:
    LDA $FD                     ; 919A
    CMP $0555,X                 ; 919C
    BNE B12C_91B3               ; 919F
    LDA $0513,X                 ; 91A1
    AND #$81                    ; 91A4
    CMP #$81                    ; 91A6
    BEQ WritePeriodRegisters    ; 91A8
    LDA $0567,X                 ; 91AA
    AND #$10                    ; 91AD
    BNE B12C_91C3               ; 91AF
WritePeriodRegisters:
; entry inside WriteChannelPeriod that skips the change test: $FD (| $08) to SQ1_HI and $FC to SQ1_LO of the channel
    LDA $FD                     ; 91B1
B12C_91B3:
    STA $0555,X                 ; 91B3
    ORA #$08                    ; 91B6
    JSR GetChannelApuOffset     ; 91B8
    BCS B12C_91C3               ; 91BB
    STA SQ1_HI,X                ; 91BD
    JSR ApuWriteDelay           ; 91C0
B12C_91C3:
    LDA $FC                     ; 91C3
    LDX $0558                   ; 91C5
    CPX #$02                    ; 91C8
    BCS B12C_91CF               ; 91CA
    STA $05A9,X                 ; 91CC
B12C_91CF:
    JSR GetChannelApuOffset     ; 91CF
    BCS B12C_91DA               ; 91D2
    STA SQ1_LO,X                ; 91D4
    JSR ApuWriteDelay           ; 91D7
B12C_91DA:
    LDX $0558                   ; 91DA
    RTS                         ; 91DD
RecordPeriodHistory:
; stores the period $FC/$FD in the channel's 4-entry ring $05C1/$05C9 (index $05BD,X, channel 1 at +4; all four when $05BB,X bit 6 is set), index + 1 mod 4
    STY $F2                     ; 91DE
    LDA $05BD,X                 ; 91E0
    CPX #$01                    ; 91E3
    BNE B12C_91E9               ; 91E5
    ORA #$04                    ; 91E7
B12C_91E9:
    TAY                         ; 91E9
    LDA $FD                     ; 91EA
    STA $05C9,Y                 ; 91EC
    LDA $FC                     ; 91EF
    STA $05C1,Y                 ; 91F1
    LDA $05BB,X                 ; 91F4
    AND #$40                    ; 91F7
    BEQ B12C_9216               ; 91F9
    LDA $05BB,X                 ; 91FB
    AND #$BF                    ; 91FE
    STA $05BB,X                 ; 9200
    LDA #$03                    ; 9203
    STA $F4                     ; 9205
B12C_9207:
    INY                         ; 9207
    LDA $FD                     ; 9208
    STA $05C9,Y                 ; 920A
    LDA $FC                     ; 920D
    STA $05C1,Y                 ; 920F
    DEC $F4                     ; 9212
    BNE B12C_9207               ; 9214
B12C_9216:
    LDY $F2                     ; 9216
    INC $05BD,X                 ; 9218
    LDA $05BD,X                 ; 921B
    AND #$03                    ; 921E
    STA $05BD,X                 ; 9220
    RTS                         ; 9223
ApplyPeriodOffset:
; adds the channel's signed offset $0586,X to the period $FC/$FD
    LDA $0586,X                 ; 9224
    STA $F2                     ; 9227
    BEQ B12C_923C               ; 9229
    BPL B12C_923D               ; 922B
    AND #$7F                    ; 922D
    STA $F2                     ; 922F
    LDA $FC                     ; 9231
    CLC                         ; 9233
    ADC $F2                     ; 9234
    STA $FC                     ; 9236
    BCC B12C_923C               ; 9238
    INC $FD                     ; 923A
B12C_923C:
    RTS                         ; 923C
B12C_923D:
    LDA $FC                     ; 923D
    SEC                         ; 923F
    SBC $F2                     ; 9240
    STA $FC                     ; 9242
    BCS B12C_9248               ; 9244
    DEC $FD                     ; 9246
B12C_9248:
    RTS                         ; 9248
B12C_9249:
    JSR SaveChannelPointer      ; 9249
    DEY                         ; 924C
    JMP PlayDrumNote            ; 924D
SetNoteLength:
; length $0501,X = $050D,X times the low nibble of the command; restarts the pitch envelope
    LDA ($F0),Y                 ; 9250
    AND #$0F                    ; 9252
SetNoteLengthA:
; SetNoteLength with the multiplier in A
    STA $F2                     ; 9254
    BEQ B12C_9265               ; 9256
    LDA $050D,X                 ; 9258
B12C_925B:
    CLC                         ; 925B
    ADC $050D,X                 ; 925C
    DEC $F2                     ; 925F
    BNE B12C_925B               ; 9261
    BEQ B12C_9268               ; 9263
B12C_9265:
    LDA $050D,X                 ; 9265
B12C_9268:
    STA $0501,X                 ; 9268
    CPX #$02                    ; 926B
    BCS B12C_928A               ; 926D
    LDA $0572,X                 ; 926F
    AND #$10                    ; 9272
    BEQ B12C_928A               ; 9274
    LDA $05AB,X                 ; 9276
    STA $05AD,X                 ; 9279
    INC $05AD,X                 ; 927C
    LDA #$00                    ; 927F
    STA $05B3,X                 ; 9281
    STA $05B7,X                 ; 9284
    STA $05B5,X                 ; 9287
B12C_928A:
    CPX #$02                    ; 928A
    BEQ B12C_92A0               ; 928C
    CPX #$03                    ; 928E
    BEQ B12C_9249               ; 9290
    LDA $05A3,X                 ; 9292
    JSR ScaleNoteLength         ; 9295
    STA $05A1,X                 ; 9298
    LDA #$01                    ; 929B
    STA $05A7,X                 ; 929D
B12C_92A0:
    RTS                         ; 92A0
ScaleNoteLength:
; length $0501,X times the low nibble of A, divided by 16
    AND #$0F                    ; 92A1
    STA $F2                     ; 92A3
    LDA #$00                    ; 92A5
    STA $F4                     ; 92A7
    STA $F5                     ; 92A9
B12C_92AB:
    DEC $F2                     ; 92AB
    BMI B12C_92BD               ; 92AD
    CLC                         ; 92AF
    LDA $0501,X                 ; 92B0
    ADC $F4                     ; 92B3
    STA $F4                     ; 92B5
    BCC B12C_92AB               ; 92B7
    INC $F5                     ; 92B9
    BNE B12C_92AB               ; 92BB
B12C_92BD:
    ASL A                       ; 92BD
    ROL $F5                     ; 92BE
    ASL A                       ; 92C0
    ROL $F5                     ; 92C1
    ASL A                       ; 92C3
    ROL $F5                     ; 92C4
    ASL A                       ; 92C6
    ROL $F5                     ; 92C7
    LDA $F5                     ; 92C9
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
    LDA $050B                   ; 92D8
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
    LDX $0558                   ; 92FC
    LDA $0513,X                 ; 92FF
    ORA #$40                    ; 9302
    STA $0513,X                 ; 9304
    JMP SaveChannelPointer      ; 9307
B12C_930A:
    STA $050D,X                 ; 930A
    INY                         ; 930D
    LDA ($F0),Y                 ; 930E
    CPX #$02                    ; 9310
    BEQ B12C_9369               ; 9312
    AND #$F0                    ; 9314
    STA $0567,X                 ; 9316
    LDA ($F0),Y                 ; 9319
    AND #$0F                    ; 931B
    STA $0561,X                 ; 931D
    INY                         ; 9320
    LDA ($F0),Y                 ; 9321
    AND #$40                    ; 9323
    BNE B12C_932C               ; 9325
    LDA ($F0),Y                 ; 9327
    JMP B12C_9338               ; 9329
B12C_932C:
    LDA $0572,X                 ; 932C
    ORA #$80                    ; 932F
    STA $0572,X                 ; 9331
    LDA ($F0),Y                 ; 9334
    AND #$BF                    ; 9336
B12C_9338:
    STA $0597,X                 ; 9338
    BPL B12C_9341               ; 933B
    LDA #$00                    ; 933D
    BEQ B12C_9344               ; 933F
B12C_9341:
    LDA $0561,X                 ; 9341
B12C_9344:
    STA $056D,X                 ; 9344
    INY                         ; 9347
    LDA ($F0),Y                 ; 9348
    AND #$0F                    ; 934A
    STA $05A3,X                 ; 934C
    LDA ($F0),Y                 ; 934F
    LSR A                       ; 9351
    LSR A                       ; 9352
    LSR A                       ; 9353
    LSR A                       ; 9354
    STA $05A5,X                 ; 9355
    LDA $05A5,X                 ; 9358
    BNE B12C_9362               ; 935B
    LDA #$01                    ; 935D
    STA $05A5,X                 ; 935F
B12C_9362:
    STA $05A7,X                 ; 9362
    INY                         ; 9365
    JMP ParseCommandsFormat0    ; 9366
B12C_9369:
    STA $0563                   ; 9369
    INY                         ; 936C
    JMP ParseCommandsFormat0    ; 936D
B12C_9370:
    STA $F2                     ; 9370
    LDA $0572,X                 ; 9372
    AND #$7F                    ; 9375
    STA $0572,X                 ; 9377
    LDA $F2                     ; 937A
    CMP #$06                    ; 937C
    BCS B12C_9387               ; 937E
    STA $058B,X                 ; 9380
    INY                         ; 9383
    JMP ParseCommandsFormat0    ; 9384
B12C_9387:
    AND #$0F                    ; 9387
    SEC                         ; 9389
    SBC #$06                    ; 938A
    ASL A                       ; 938C
    TAX                         ; 938D
    LDA B12C_939F,X             ; 938E
    STA $F2                     ; 9391
    INX                         ; 9393
    LDA B12C_939F,X             ; 9394
    STA $F3                     ; 9397
    LDX $0558                   ; 9399
    JMP ($00F2)                 ; 939C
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
    .byte $C8,$B1,$F0,$9D,$0D,$05,$BD,$72,$05,$10,$08,$BD,$0D,$05,$29,$0F
    .byte $9D,$0D,$05,$C8,$4C,$58,$8E
B12C_93CA:
    .byte $C8,$B1,$F0,$9D,$97,$05,$BD,$72,$05,$29,$7F,$9D,$72,$05,$C8,$4C
    .byte $58,$8E
B12C_93DC:
    .byte $C8,$4C,$48,$93
B12C_93E0:
    INY                         ; 93E0
    LDA ($F0),Y                 ; 93E1
    BEQ B12C_93FA               ; 93E3
    AND #$0F                    ; 93E5
    BEQ B12C_940A               ; 93E7
    LDA ($F0),Y                 ; 93E9
    STA $05B9,X                 ; 93EB
    LDA $0572,X                 ; 93EE
    ORA #$20                    ; 93F1
    STA $0572,X                 ; 93F3
B12C_93F6:
    INY                         ; 93F6
    JMP ParseCommandsFormat0    ; 93F7
B12C_93FA:
    LDA $0572,X                 ; 93FA
    AND #$DF                    ; 93FD
    STA $0572,X                 ; 93FF
    LDA #$00                    ; 9402
    STA $05B9,X                 ; 9404
    JMP B12C_93F6               ; 9407
B12C_940A:
    LDA ($F0),Y                 ; 940A
    STA $0567,X                 ; 940C
    JMP B12C_93F6               ; 940F
B12C_9412:
    INY                         ; 9412
    LDA ($F0),Y                 ; 9413
    BMI B12C_941F               ; 9415
    ASL A                       ; 9417
B12C_9418:
    STA $058E,X                 ; 9418
    INY                         ; 941B
    JMP ParseCommandsFormat0    ; 941C
B12C_941F:
    ASL A                       ; 941F
    ORA #$80                    ; 9420
    JMP B12C_9418               ; 9422
B12C_9425:
; data region $259425-$2594C0 (code): sound driver code, reached from the jump tables at $9779, $9781, $978D, $939F or from decoded driver code by branches and calls
    .byte $C8,$B1,$F0,$F0,$3F,$38,$E9,$50,$9D,$B1,$05,$BD,$72,$05,$09,$10
    .byte $9D,$72,$05,$C8,$B1,$F0,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$F2,$C6,$F2,$F0,$0D,$BD,$0D,$05,$18,$7D,$0D,$05,$C6,$F2,$D0
    .byte $F9,$F0,$03,$BD,$0D,$05,$9D,$AB,$05,$B1,$F0,$29,$0F,$9D,$AF,$05
    .byte $C8,$4C,$58,$8E,$BD,$72,$05,$29,$EF,$9D,$72,$05,$C8,$4C,$58,$8E
B12C_9475:
    .byte $C8,$BD,$72,$05,$10,$08,$B1,$F0,$29,$0F,$F0,$1D,$D0,$04,$B1,$F0
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$BB,$05
    .byte $A9,$00,$9D,$BD,$05,$C8,$4C,$58,$8E,$A9,$80,$9D,$BB,$05,$D0,$F5
B12C_94A5:
    .byte $C8,$B1,$F0,$9D,$86,$05,$BD,$13,$05,$C8,$4C,$58,$8E
B12C_94B2:
    .byte $C8,$B1,$F0,$8D,$6A,$05,$A9,$00,$8D,$70,$05,$C8,$4C,$58,$8E
B12C_94C1:
    LDA $0531,X                 ; 94C1
    STA $0525,X                 ; 94C4
    LDA $0537,X                 ; 94C7
    STA $052B,X                 ; 94CA
    JMP B12C_9503               ; 94CD
B12C_94D0:
    INY                         ; 94D0
    LDA ($F0),Y                 ; 94D1
    CMP #$FF                    ; 94D3
    BNE B12C_94F9               ; 94D5
    INY                         ; 94D7
    LDA ($F0),Y                 ; 94D8
    STA $0525,X                 ; 94DA
    STA $F2                     ; 94DD
    INY                         ; 94DF
    LDA ($F0),Y                 ; 94E0
    STA $052B,X                 ; 94E2
    STA $F1                     ; 94E5
    LDA $F2                     ; 94E7
    STA $F0                     ; 94E9
    LDY #$00                    ; 94EB
B12C_94ED:
    LDA $0513,X                 ; 94ED
    LSR A                       ; 94F0
    BCS B12C_94F6               ; 94F1
    JMP ParseCommandsFormat0    ; 94F3
B12C_94F6:
    JMP ParseCommandsFormat1    ; 94F6
B12C_94F9:
    INC $0519,X                 ; 94F9
    CMP $0519,X                 ; 94FC
    BEQ B12C_9511               ; 94FF
    BCS B12C_94C1               ; 9501
B12C_9503:
    LDY #$00                    ; 9503
    LDA $0525,X                 ; 9505
    STA $F0                     ; 9508
    LDA $052B,X                 ; 950A
    STA $F1                     ; 950D
    BNE B12C_94ED               ; 950F
B12C_9511:
    LDA #$00                    ; 9511
    STA $0519,X                 ; 9513
    LDA $0513,X                 ; 9516
    AND #$F7                    ; 9519
    STA $0513,X                 ; 951B
    INY                         ; 951E
    TYA                         ; 951F
    CLC                         ; 9520
    ADC $F0                     ; 9521
    STA $F0                     ; 9523
    LDA #$00                    ; 9525
    TAY                         ; 9527
    ADC $F1                     ; 9528
    STA $F1                     ; 952A
    LDA $0513,X                 ; 952C
    LSR A                       ; 952F
    BCS B12C_9535               ; 9530
    JMP ParseCommandsFormat0    ; 9532
B12C_9535:
    LDA $0513,X                 ; 9535
    AND #$FB                    ; 9538
    STA $0513,X                 ; 953A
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
    LDA ($F0),Y                 ; 9555
    AND #$0F                    ; 9557
    STA $056D,X                 ; 9559
    INY                         ; 955C
    JMP ParseCommandsFormat0    ; 955D
B12C_9560:
    INY                         ; 9560
    TYA                         ; 9561
    CLC                         ; 9562
    ADC $F0                     ; 9563
    STA $0531,X                 ; 9565
    LDA #$00                    ; 9568
    ADC $F1                     ; 956A
    STA $0537,X                 ; 956C
    LDA $0513,X                 ; 956F
    ORA #$08                    ; 9572
    STA $0513,X                 ; 9574
    JMP ReadChannelCommand      ; 9577
B12C_957A:
    INY                         ; 957A
    LDA $0513,X                 ; 957B
    AND #$DF                    ; 957E
    STA $0513,X                 ; 9580
    JMP ReadChannelCommand      ; 9583
B12C_9586:
    LDA $0513,X                 ; 9586
    AND #$20                    ; 9589
    BEQ B12C_9590               ; 958B
    JMP B12C_95AE               ; 958D
B12C_9590:
    JSR LoadChannelPointer      ; 9590
    INY                         ; 9593
    TYA                         ; 9594
    CLC                         ; 9595
    ADC $F0                     ; 9596
    STA $0549,X                 ; 9598
    LDA #$00                    ; 959B
    TAY                         ; 959D
    ADC $F1                     ; 959E
    STA $054F,X                 ; 95A0
    LDA $0513,X                 ; 95A3
    ORA #$20                    ; 95A6
    STA $0513,X                 ; 95A8
    JMP B12C_9503               ; 95AB
B12C_95AE:
    LDA $0549,X                 ; 95AE
    STA $F0                     ; 95B1
    LDA $054F,X                 ; 95B3
    STA $F1                     ; 95B6
    LDA $0513,X                 ; 95B8
    AND #$DF                    ; 95BB
    STA $0513,X                 ; 95BD
; data region $2595C0-$2595C4 (code): code that decoded code at $95BD (bank 12C) branches, falls or calls into; not decoded by disasm.py
    .byte $A0,$00,$4C,$52,$8E
EndChannelSound:
; clears $0507,X and jumps to the channel's stop handler (table)
    LDA $0507,X                 ; 95C5
    STA $F4                     ; 95C8
    LDA #$00                    ; 95CA
    STA $0507,X                 ; 95CC
    TXA                         ; 95CF
    ASL A                       ; 95D0
    TAX                         ; 95D1
    LDA B12C_9781,X             ; 95D2
    STA $F2                     ; 95D5
    INX                         ; 95D7
    LDA B12C_9781,X             ; 95D8
    STA $F3                     ; 95DB
    LDX $0558                   ; 95DD
    JMP ($00F2)                 ; 95E0
B12C_95E3:
    LDA #$30                    ; 95E3
    JSR GetChannelApuOffset     ; 95E5
    BCS B12C_95F0               ; 95E8
    STA SQ1_VOL,X               ; 95EA
    JSR ApuWriteDelay           ; 95ED
B12C_95F0:
    LDX $0558                   ; 95F0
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
    LDX $055D                   ; 9604
    LDA #$30                    ; 9607
    STA SQ1_VOL,X               ; 9609
    JSR ApuWriteDelay           ; 960C
    LDA #$7F                    ; 960F
    STA SQ1_SWEEP,X             ; 9611
    JSR ApuWriteDelay           ; 9614
    LDA $0517                   ; 9617
    AND #$F9                    ; 961A
    STA $0517                   ; 961C
    STX $058A                   ; 961F
    LDA $0507,X                 ; 9622
    BEQ B12C_962D               ; 9625
    LDY $055D                   ; 9627
    JSR RestoreMusicChannel     ; 962A
B12C_962D:
    LDX $0558                   ; 962D
    RTS                         ; 9630
B12C_9631:
    .byte $A9
; data region $259632-$259639 (code): sound driver code, reached from the jump tables at $9779, $9781, $978D, $939F or from decoded driver code by branches and calls
    .byte $30,$8D,$0C,$40,$20,$57,$96,$60
SaveChannelPointer:
; ($F0)+Y+1 to the channel data pointer $0525/$052B,X
    INY                         ; 963A
    TYA                         ; 963B
    CLC                         ; 963C
    ADC $F0                     ; 963D
    STA $0525,X                 ; 963F
    LDA #$00                    ; 9642
    ADC $F1                     ; 9644
    STA $052B,X                 ; 9646
    RTS                         ; 9649
LoadChannelPointer:
; the next two data bytes become the channel data pointer $0525/$052B,X
    INY                         ; 964A
    LDA ($F0),Y                 ; 964B
    STA $0525,X                 ; 964D
    INY                         ; 9650
    LDA ($F0),Y                 ; 9651
    STA $052B,X                 ; 9653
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
    LDA $05CD                   ; 9665
    CMP #$FF                    ; 9668
    BEQ B12C_9678               ; 966A
    CMP #$FE                    ; 966C
    BEQ B12C_967C               ; 966E
    JSR PlayQueuedSound         ; 9670
    LDA #$FF                    ; 9673
    STA $05CD                   ; 9675
B12C_9678:
    JSR UpdateSoundChannels     ; 9678
    RTS                         ; 967B
B12C_967C:
    LDA #$00                    ; 967C
    STA $0507                   ; 967E
    STA $0508                   ; 9681
    STA $0509                   ; 9684
    STA $050A                   ; 9687
    STA $050B                   ; 968A
    STA $050C                   ; 968D
    JSR SilenceApu              ; 9690
    JSR UpdateSoundChannels     ; 9693
    LDA #$FF                    ; 9696
    STA $05CD                   ; 9698
    RTS                         ; 969B
PlayQueuedSound:
; sound number from table[$05CD] to StartSound
    LDY $05CD                   ; 969C
    LDA B12C_9A48,Y             ; 969F
    JSR StartSound              ; 96A2
    RTS                         ; 96A5
PlayDrumSound:
; sound driver: drum played as a sound effect: number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; Smart Monkey bank 0EC $8CFA
    STA $05CB                   ; 96A6
    LDA #$3D                    ; 96A9
    JSR SelectSoundStubY        ; 96AB
    LDA $05CB                   ; 96AE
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
    LDA $0FF0                   ; 96CE
    EOR VT_412C                 ; 96D1
    AND #$80                    ; 96D4
    BEQ B12C_970C               ; 96D6
    LDA VT_412C                 ; 96D8
    AND #$80                    ; 96DB
    STA $0FF0                   ; 96DD
    LDA $0FF0                   ; 96E0
    AND #$80                    ; 96E3
    BNE B12C_9706               ; 96E5
    LDA $0FF1                   ; 96E7
    CMP $0FF4                   ; 96EA
    BCS B12C_96F2               ; 96ED
    JMP ReturnToMenu            ; 96EF
B12C_96F2:
    LDA #$04                    ; 96F2
    STA VT_411C                 ; 96F4
    LDA #$00                    ; 96F7
    STA $0FFC                   ; 96F9
    STA $0FFD                   ; 96FC
    STA $0FFE                   ; 96FF
    STA $0FFF                   ; 9702
    RTS                         ; 9705
B12C_9706:
    LDA #$00                    ; 9706
    STA $0FF1                   ; 9708
    RTS                         ; 970B
B12C_970C:
    LDA $0FF0                   ; 970C
    BEQ B12C_971B               ; 970F
    LDA $0FF1                   ; 9711
    CMP #$FF                    ; 9714
    BEQ B12C_971B               ; 9716
    INC $0FF1                   ; 9718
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
    STA $0FF2                   ; 9729
    STA $0FF3                   ; 972C
    RTS                         ; 972F
B12C_9730:
    LDA $0FF2                   ; 9730
    CLC                         ; 9733
    ADC #$01                    ; 9734
    STA $0FF2                   ; 9736
    LDA $0FF3                   ; 9739
    ADC #$00                    ; 973C
    STA $0FF3                   ; 973E
    LDA $0FF3                   ; 9741
    CMP $0FF7                   ; 9744
    BCC B12C_9766               ; 9747
    BNE B12C_9753               ; 9749
    LDA $0FF2                   ; 974B
    CMP $0FF6                   ; 974E
    BCC B12C_9766               ; 9751
B12C_9753:
    LDA #$04                    ; 9753
    STA VT_411C                 ; 9755
    LDA #$00                    ; 9758
    STA $0FFC                   ; 975A
    STA $0FFD                   ; 975D
    STA $0FFE                   ; 9760
    STA $0FFF                   ; 9763
B12C_9766:
    RTS                         ; 9766
B12C_9767:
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
    .byte $FD
B12C_9B38:
    .byte $EA,$05,$D5,$B1,$17,$72,$C1,$E4,$01,$C1,$41,$C1,$71,$C1,$E3,$01
    .byte $E4,$01,$01,$41,$41,$71,$71,$E3,$01,$01,$41,$40,$00,$41,$40,$00
    .byte $41,$40,$00,$71,$51,$51,$50,$20,$51,$50,$20,$51,$50,$20,$E4,$71
    .byte $E3,$21,$51,$51,$91,$91,$01,$01,$41,$41,$20,$40,$51,$20,$40,$51
    .byte $E4,$70,$90,$B1,$E3,$00,$20,$41,$51,$41,$51,$21,$41,$21,$41,$E4
    .byte $B1,$E3,$01,$41,$71,$B1,$E2,$03,$03,$FE,$FF
    .addr B12C_9B38             ; 9B93
    .byte $FD
B12C_9B96:
    .byte $EA,$05,$D5,$02,$E3,$01,$C1,$01,$01,$01,$C1,$01,$01,$41,$C1,$41
    .byte $41,$41,$C1,$41,$41,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$21,$C1,$21
    .byte $C1,$21,$21,$C1,$21,$51,$C1,$51,$C1,$41,$C1,$41,$C1,$51,$C1,$51
    .byte $C1,$21,$C1,$01,$01,$01,$C1,$41,$C1,$C1,$21,$C1,$21,$01,$C1,$21
    .byte $C1,$41,$C1,$71,$C1,$FE,$FF
    .addr B12C_9B96             ; 9BDD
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
    .byte $FD
B12C_9C2C:
    .byte $EA,$04,$D5,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$21,$91,$51,$91,$21,$91,$51,$91,$E4,$B1,$E3,$71,$41,$71
    .byte $E4,$B1,$E3,$71,$41,$71,$E4,$91,$E3,$01,$41,$91,$01,$41,$91,$E2
    .byte $01,$41,$E3,$B1,$71,$41,$71,$41,$E4,$B1,$71,$E2,$41,$01,$E3,$91
    .byte $41,$91,$41,$01,$E4,$91,$E2,$21,$E3,$91,$51,$21,$B1,$71,$41,$E4
    .byte $B1,$91,$E3,$01,$41,$91,$E4,$91,$E3,$01,$41,$91,$FE,$FF
    .addr B12C_9C2C             ; 9C8A
    .byte $FD
B12C_9C8D:
    .byte $EA,$04,$D5,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$C1
    .byte $41,$41,$C1,$C1,$41,$41,$C1,$C1,$41,$41,$C1,$41,$41,$41,$41,$C1
    .byte $41,$41,$41,$C1,$41,$21,$21,$C1,$21,$41,$41,$C1,$41,$E4,$91,$C1
    .byte $E3,$01,$C1,$41,$C1,$91,$C1,$FE,$FF
    .addr B12C_9C8D             ; 9CD6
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
