; Ricochet -- bank $154, file $2A8000-$2A9FFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 1946, graphics 0, untouched 4267
.segment "BANK_154"

; data region $2A8000-$2A8000 (unused): bank 154 $8000: bank number byte $04 (the bank's place in the module, the value Ricochet stores in Addr8000Bank for this bank, e.g. LDA #$04 at $CC26; MapRom8000 writes it unchanged), like $05 at 155:$A000, $06 at 156:$C000 and $07 at 157:$E000; the frame table starts at $8001 and no instruction operand reads $8000
    .byte $04
B154_8001:
; data region $2A8001-$2A804A (table): bank 154: sprite record pointer table read by DrawSpriteByIndex ($8001 + index * 2) with this bank at $8000, 38 words up to the first record at $804D (some entries read in recorded play)
    .addr B154_804D             ; 8001
    .addr B154_806D             ; 8003
    .addr B154_808D             ; 8005
    .addr B154_80B1             ; 8007
    .addr B154_80D5             ; 8009
    .addr B154_80FD             ; 800B
    .addr B154_8125             ; 800D
    .addr B154_8151             ; 800F
    .addr B154_817D             ; 8011
    .addr B154_81AD             ; 8013
    .addr B154_81DD             ; 8015
    .addr B154_81F5             ; 8017
    .addr B154_820D             ; 8019
    .addr B154_8225             ; 801B
    .addr B154_8249             ; 801D
    .addr B154_826D             ; 801F
    .addr B154_8291             ; 8021
    .addr B154_82B5             ; 8023
    .addr B154_82D9             ; 8025
    .addr B154_82FD             ; 8027
    .addr B154_8321             ; 8029
    .addr B154_8345             ; 802B
    .addr B154_8369             ; 802D
    .addr B154_838D             ; 802F
    .addr B154_83A9             ; 8031
    .addr B154_83CD             ; 8033
    .addr B154_83F1             ; 8035
    .addr B154_8415             ; 8037
    .addr B154_8439             ; 8039
    .addr B154_845D             ; 803B
    .addr B154_8481             ; 803D
    .addr B154_84C5             ; 803F
    .addr B154_8509             ; 8041
    .addr B154_854D             ; 8043
    .addr B154_8579             ; 8045
    .addr B154_85A5             ; 8047
    .addr B154_85D1             ; 8049
    .addr B154_861D             ; 804B
B154_804D:
; data region $2A804D-$2A805E (table): bank 154: sprite record at $804D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 804F
    .byte $00,$00,$00,$00,$00,$00,$04,$0C,$04,$0C,$04,$0C,$04,$0C
; data region $2A805F-$2A805F (unused): byte +$12 of frame record $804D (entry 0 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8060-$2A806C (sprite): bank 154: sprite record at $804D (pointer table at $8001): count byte at +$13 and 3 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $03,$FC,$F4,$00,$00,$FC,$FC,$01,$00,$FC,$04,$00,$40
B154_806D:
; data region $2A806D-$2A807E (table): bank 154: sprite record at $806D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 806F
    .byte $00,$00,$00,$00,$00,$00,$04,$0C,$04,$0C,$04,$0C,$04,$0C
; data region $2A807F-$2A807F (unused): byte +$12 of frame record $806D (entry 1 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8080-$2A808C (sprite): bank 154: sprite record at $806D (pointer table at $8001): count byte at +$13 and 3 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $03,$FC,$F4,$02,$00,$FC,$FC,$03,$00,$FC,$04,$02,$40
B154_808D:
; data region $2A808D-$2A809E (table): bank 154: sprite record at $808D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 808F
    .byte $00,$00,$00,$00,$00,$00,$04,$10,$04,$10,$04,$10,$04,$10
; data region $2A809F-$2A809F (unused): byte +$12 of frame record $808D (entry 2 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82,$04,$FC,$F0,$00,$00,$FC,$F8,$01,$00,$FC,$00,$01,$00,$FC,$08
    .byte $00,$40
B154_80B1:
; data region $2A80B1-$2A80C2 (table): bank 154: sprite record at $80B1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 80B3
    .byte $00,$00,$00,$00,$00,$00,$04,$10,$04,$10,$04,$10,$04,$10
; data region $2A80C3-$2A80C3 (unused): byte +$12 of frame record $80B1 (entry 3 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82,$04,$FC,$F0,$02,$00,$FC,$F8,$03,$00,$FC,$00,$03,$00,$FC,$08
    .byte $02,$40
B154_80D5:
; data region $2A80D5-$2A80E6 (table): bank 154: sprite record at $80D5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 80D7
    .byte $00,$00,$00,$00,$00,$00,$04,$14,$04,$14,$04,$14,$04,$14
; data region $2A80E7-$2A80E7 (unused): byte +$12 of frame record $80D5 (entry 4 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A80E8-$2A80FC (sprite): bank 154: sprite record at $80D5 (pointer table at $8001): count byte at +$13 and 5 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $05,$FC,$EC,$00,$00,$FC,$F4,$01,$00,$FC,$FC,$01,$00,$FC,$04,$01
    .byte $00,$FC,$0C,$00,$40
B154_80FD:
; data region $2A80FD-$2A810E (table): bank 154: sprite record at $80FD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 80FF
B154_8101:
    .byte $00
B154_8102:
    .byte $00,$00,$00,$00,$00,$04,$14,$04,$14,$04,$14,$04,$14
; data region $2A810F-$2A810F (unused): byte +$12 of frame record $80FD (entry 5 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8110-$2A8124 (sprite): bank 154: sprite record at $80FD (pointer table at $8001): count byte at +$13 and 5 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $05,$FC,$EC,$02,$00,$FC,$F4,$03,$00,$FC,$FC,$03,$00,$FC,$04,$03
    .byte $00,$FC,$0C,$02,$40
B154_8125:
; data region $2A8125-$2A8136 (table): bank 154: sprite record at $8125 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 8127
    .byte $00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18,$04,$18
; data region $2A8137-$2A8137 (unused): byte +$12 of frame record $8125 (entry 6 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8138-$2A8150 (sprite): bank 154: sprite record at $8125 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $06,$FC,$E8,$00,$00,$FC,$F0,$01,$00,$FC,$F8,$01,$00,$FC,$00,$01
    .byte $00,$FC,$08,$01,$00,$FC,$10,$00,$40
B154_8151:
; data region $2A8151-$2A8162 (table): bank 154: sprite record at $8151 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 8153
    .byte $00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18,$04,$18
; data region $2A8163-$2A8163 (unused): byte +$12 of frame record $8151 (entry 7 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8164-$2A817C (sprite): bank 154: sprite record at $8151 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $06,$FC,$E8,$02,$00,$FC,$F0,$03,$00,$FC,$F8,$03,$00,$FC,$00,$03
    .byte $00,$FC,$08,$03,$00,$FC,$10,$02,$40
B154_817D:
; data region $2A817D-$2A818E (table): bank 154: sprite record at $817D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 817F
    .byte $00,$00,$00,$00,$00,$00,$04,$1C,$04,$1C,$04,$1C,$04,$1C
; data region $2A818F-$2A818F (unused): byte +$12 of frame record $817D (entry 8 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8190-$2A81AC (sprite): bank 154: sprite record at $817D (pointer table at $8001): count byte at +$13 and 7 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $07,$FC,$E4,$00,$00,$FC,$EC,$01,$00,$FC,$F4,$01,$00,$FC,$FC,$01
    .byte $00,$FC,$04,$01,$00,$FC,$0C,$01,$00,$FC,$14,$00,$40
B154_81AD:
; data region $2A81AD-$2A81BE (table): bank 154: sprite record at $81AD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 81AF
    .byte $00,$00,$00,$00,$00,$00,$04,$1C,$04,$1C,$04,$1C,$04,$1C
; data region $2A81BF-$2A81BF (unused): byte +$12 of frame record $81AD (entry 9 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A81C0-$2A81DC (sprite): bank 154: sprite record at $81AD (pointer table at $8001): count byte at +$13 and 7 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $07,$FC,$E4,$02,$00,$FC,$EC,$03,$00,$FC,$F4,$03,$00,$FC,$FC,$03
    .byte $00,$FC,$04,$03,$00,$FC,$0C,$03,$00,$FC,$14,$02,$40
B154_81DD:
; data region $2A81DD-$2A81EE (table): bank 154: sprite record at $81DD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 81DF
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $2A81EF-$2A81EF (unused): byte +$12 of frame record $81DD (entry 10 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82,$01,$FC,$FC,$04,$00
B154_81F5:
; data region $2A81F5-$2A8206 (table): bank 154: sprite record at $81F5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 81F7
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $2A8207-$2A8207 (unused): byte +$12 of frame record $81F5 (entry 11 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8208-$2A820C (sprite): bank 154: sprite record at $81F5 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$05,$00
B154_820D:
; data region $2A820D-$2A821E (table): bank 154: sprite record at $820D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 820F
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$82
; data region $2A8220-$2A8224 (sprite): bank 154: sprite record at $820D (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$06,$00
B154_8225:
; data region $2A8225-$2A8236 (table): bank 154: sprite record at $8225 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 8227
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10
; data region $2A8237-$2A8237 (unused): byte +$12 of frame record $8225 (entry 13 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82,$04,$00,$00,$07,$00,$00,$08,$07,$40,$08,$00,$08,$00,$08,$08
    .byte $08,$40
B154_8249:
; data region $2A8249-$2A825A (table): bank 154: sprite record at $8249 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 824B
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10
; data region $2A825B-$2A825B (unused): byte +$12 of frame record $8249 (entry 14 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A825C-$2A826C (sprite): bank 154: sprite record at $8249 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$00,$00,$09,$00,$00,$08,$0A,$00,$08,$00,$0B,$00,$08,$08,$0C
    .byte $00
B154_826D:
; data region $2A826D-$2A827E (table): bank 154: sprite record at $826D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 826F
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10
; data region $2A827F-$2A827F (unused): byte +$12 of frame record $826D (entry 15 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8280-$2A8290 (sprite): bank 154: sprite record at $826D (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$00,$00,$0D,$00,$00,$08,$0E,$00,$08,$00,$0F,$00,$08,$08,$10
    .byte $00
B154_8291:
; data region $2A8291-$2A82A2 (table): bank 154: sprite record at $8291 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 8293
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10
; data region $2A82A3-$2A82A3 (unused): byte +$12 of frame record $8291 (entry 16 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82,$04,$00,$00,$11,$00,$00,$08,$12,$00,$08,$00,$13,$00,$08,$08
    .byte $14,$00
B154_82B5:
; data region $2A82B5-$2A82C6 (table): bank 154: sprite record at $82B5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 82B7
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10
; data region $2A82C7-$2A82C7 (unused): byte +$12 of frame record $82B5 (entry 17 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A82C8-$2A82D8 (sprite): bank 154: sprite record at $82B5 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$00,$00,$15,$00,$00,$08,$15,$40,$08,$00,$16,$00,$08,$08,$16
    .byte $40
B154_82D9:
; data region $2A82D9-$2A82EA (table): bank 154: sprite record at $82D9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 82DB
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10
; data region $2A82EB-$2A82EB (unused): byte +$12 of frame record $82D9 (entry 18 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82,$04,$00,$00,$17,$00,$00,$08,$18,$00,$08,$00,$0C,$40,$08,$08
    .byte $19,$00
B154_82FD:
; data region $2A82FD-$2A830E (table): bank 154: sprite record at $82FD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 82FF
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10
; data region $2A830F-$2A830F (unused): byte +$12 of frame record $82FD (entry 19 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8310-$2A8320 (sprite): bank 154: sprite record at $82FD (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$00,$00,$1A,$00,$00,$08,$1A,$40,$08,$00,$1B,$00,$08,$08,$1B
    .byte $40
B154_8321:
; data region $2A8321-$2A8332 (table): bank 154: sprite record at $8321 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 8323
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10
; data region $2A8333-$2A8333 (unused): byte +$12 of frame record $8321 (entry 20 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8334-$2A8344 (sprite): bank 154: sprite record at $8321 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$00,$00,$1C,$00,$00,$08,$1D,$00,$08,$00,$1E,$00,$08,$08,$1E
    .byte $40
B154_8345:
; data region $2A8345-$2A8356 (table): bank 154: sprite record at $8345 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 8347
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10
; data region $2A8357-$2A8357 (unused): byte +$12 of frame record $8345 (entry 21 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82,$04,$00,$00,$1F,$00,$00,$08,$20,$00,$08,$00,$21,$00,$08,$08
    .byte $22,$00
B154_8369:
; data region $2A8369-$2A837A (table): bank 154: sprite record at $8369 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 836B
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10
; data region $2A837B-$2A837B (unused): byte +$12 of frame record $8369 (entry 22 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A837C-$2A838C (sprite): bank 154: sprite record at $8369 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$00,$00,$23,$00,$00,$08,$24,$00,$08,$00,$25,$00,$08,$08,$26
    .byte $00
B154_838D:
; data region $2A838D-$2A839E (table): bank 154: sprite record at $838D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 838F
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$08,$10,$00,$00,$08,$10
; data region $2A839F-$2A839F (unused): byte +$12 of frame record $838D (entry 23 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82,$02,$00,$00,$27,$00,$00,$08,$27,$40
B154_83A9:
; data region $2A83A9-$2A83BA (table): bank 154: sprite record at $83A9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 83AB
    .byte $00,$00,$00,$00,$00,$00,$06,$00,$0A,$10,$06,$00,$0A,$10
; data region $2A83BB-$2A83BB (unused): byte +$12 of frame record $83A9 (entry 24 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A83BC-$2A83CC (sprite): bank 154: sprite record at $83A9 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$FA,$00,$28,$00,$FA,$08,$28,$40,$02,$00,$28,$80,$02,$08,$28
    .byte $C0
B154_83CD:
; data region $2A83CD-$2A83DE (table): bank 154: sprite record at $83CD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 83CF
    .byte $00,$00,$00,$00,$00,$00,$06,$00,$0A,$10,$06,$00,$0A,$10
; data region $2A83DF-$2A83DF (unused): byte +$12 of frame record $83CD (entry 25 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A83E0-$2A83F0 (sprite): bank 154: sprite record at $83CD (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$FA,$00,$29,$00,$FA,$08,$29,$40,$02,$00,$29,$80,$02,$08,$29
    .byte $C0
B154_83F1:
; data region $2A83F1-$2A8402 (table): bank 154: sprite record at $83F1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 83F3
    .byte $00,$00,$00,$00,$00,$00,$06,$00,$0A,$10,$06,$00,$0A,$10
; data region $2A8403-$2A8403 (unused): byte +$12 of frame record $83F1 (entry 26 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8404-$2A8414 (sprite): bank 154: sprite record at $83F1 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$FA,$00,$2A,$00,$FA,$08,$2A,$40,$02,$00,$2A,$80,$02,$08,$2A
    .byte $C0
B154_8415:
; data region $2A8415-$2A8426 (table): bank 154: sprite record at $8415 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 8417
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10
; data region $2A8427-$2A8427 (unused): byte +$12 of frame record $8415 (entry 27 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8428-$2A8438 (sprite): bank 154: sprite record at $8415 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$00,$00,$2B,$00,$00,$08,$2C,$00,$08,$00,$2D,$00,$08,$08,$2E
    .byte $00
B154_8439:
; data region $2A8439-$2A844A (table): bank 154: sprite record at $8439 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 843B
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10
; data region $2A844B-$2A844B (unused): byte +$12 of frame record $8439 (entry 28 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A844C-$2A845C (sprite): bank 154: sprite record at $8439 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$00,$00,$2F,$00,$00,$08,$30,$00,$08,$00,$31,$00,$08,$08,$32
    .byte $00
B154_845D:
; data region $2A845D-$2A846E (table): bank 154: sprite record at $845D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 845F
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10
; data region $2A846F-$2A846F (unused): byte +$12 of frame record $845D (entry 29 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8470-$2A8480 (sprite): bank 154: sprite record at $845D (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$00,$00,$33,$00,$00,$08,$34,$00,$08,$00,$35,$00,$08,$08,$36
    .byte $00
B154_8481:
; data region $2A8481-$2A8492 (table): bank 154: sprite record at $8481 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 8483
    .byte $00,$00,$00,$00,$00,$00,$0C,$10,$0C,$10,$0C,$10,$0C,$10
; data region $2A8493-$2A8493 (unused): byte +$12 of frame record $8481 (entry 30 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8494-$2A84C4 (sprite): bank 154: sprite record at $8481 (pointer table at $8001): count byte at +$13 and 12 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $0C,$F4,$F0,$37,$00,$F4,$F8,$38,$00,$F4,$00,$39,$00,$F4,$08,$3A
    .byte $00,$FC,$F0,$39,$00,$FC,$F8,$3B,$00,$FC,$00,$3C,$00,$FC,$08,$3D
    .byte $00,$04,$F0,$3E,$00,$04,$F8,$3F,$00,$04,$00,$40,$00,$04,$08,$41
    .byte $00
B154_84C5:
; data region $2A84C5-$2A84D6 (table): bank 154: sprite record at $84C5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 84C7
    .byte $00,$00,$00,$00,$00,$00,$0C,$10,$0C,$10,$0C,$10,$0C,$10
; data region $2A84D7-$2A84D7 (unused): byte +$12 of frame record $84C5 (entry 31 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A84D8-$2A8508 (sprite): bank 154: sprite record at $84C5 (pointer table at $8001): count byte at +$13 and 12 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $0C,$F4,$F0,$42,$00,$F4,$F8,$43,$00,$F4,$00,$44,$00,$F4,$08,$45
    .byte $00,$FC,$F0,$46,$00,$FC,$F8,$39,$00,$FC,$00,$39,$00,$FC,$08,$47
    .byte $00,$04,$F0,$48,$00,$04,$F8,$49,$00,$04,$00,$4A,$00,$04,$08,$4B
    .byte $00
B154_8509:
; data region $2A8509-$2A851A (table): bank 154: sprite record at $8509 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 850B
    .byte $00,$00,$00,$00,$00,$00,$0C,$10,$0C,$10,$0C,$10,$0C,$10
; data region $2A851B-$2A851B (unused): byte +$12 of frame record $8509 (entry 32 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A851C-$2A854C (sprite): bank 154: sprite record at $8509 (pointer table at $8001): count byte at +$13 and 12 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $0C,$F4,$F0,$4C,$00,$F4,$F8,$4C,$40,$F4,$00,$4D,$00,$F4,$08,$4E
    .byte $00,$FC,$F0,$4F,$00,$FC,$F8,$4F,$40,$FC,$00,$39,$00,$FC,$08,$50
    .byte $00,$04,$F0,$51,$00,$04,$F8,$40,$00,$04,$00,$52,$00,$04,$08,$53
    .byte $00
B154_854D:
; data region $2A854D-$2A855E (table): bank 154: sprite record at $854D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 854F
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08
; data region $2A855F-$2A855F (unused): byte +$12 of frame record $854D (entry 33 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A8560-$2A8578 (sprite): bank 154: sprite record at $854D (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $06,$F4,$F8,$54,$00,$F4,$00,$55,$00,$FC,$F8,$56,$00,$FC,$00,$57
    .byte $00,$04,$F8,$58,$00,$04,$00,$59,$00
B154_8579:
; data region $2A8579-$2A858A (table): bank 154: sprite record at $8579 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 857B
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08
; data region $2A858B-$2A858B (unused): byte +$12 of frame record $8579 (entry 34 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A858C-$2A85A4 (sprite): bank 154: sprite record at $8579 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $06,$F4,$F8,$5A,$00,$F4,$00,$5B,$00,$FC,$F8,$5C,$00,$FC,$00,$5D
    .byte $00,$04,$F8,$5E,$00,$04,$00,$5F,$00
B154_85A5:
; data region $2A85A5-$2A85B6 (table): bank 154: sprite record at $85A5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 85A7
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08
; data region $2A85B7-$2A85B7 (unused): byte +$12 of frame record $85A5 (entry 35 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A85B8-$2A85D0 (sprite): bank 154: sprite record at $85A5 (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $06,$F4,$F8,$60,$00,$F4,$00,$61,$00,$FC,$F8,$62,$00,$FC,$00,$63
    .byte $00,$04,$F8,$64,$00,$04,$00,$65,$00
B154_85D1:
; data region $2A85D1-$2A85E2 (table): bank 154: sprite record at $85D1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 85D3
    .byte $00,$00,$00,$00,$00,$00,$08,$1C,$08,$1C,$08,$1C,$08,$1C
; data region $2A85E3-$2A85E3 (unused): byte +$12 of frame record $85D1 (entry 36 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82
; data region $2A85E4-$2A861C (sprite): bank 154: sprite record at $85D1 (pointer table at $8001): count byte at +$13 and 14 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $0E,$F8,$E4,$66,$00,$F8,$EC,$67,$00,$F8,$F4,$68,$00,$F8,$FC,$69
    .byte $00,$F8,$04,$6A,$00,$F8,$0C,$6B,$00,$F8,$14,$6C,$00,$00,$E4,$6D
    .byte $00,$00,$EC,$6E,$00,$00,$F4,$6F,$00,$00,$FC,$70,$00,$00,$04,$71
    .byte $00,$00,$0C,$72,$00,$00,$14,$73,$00
B154_861D:
; data region $2A861D-$2A862E (table): bank 154: sprite record at $861D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B154_8669             ; 861F
    .byte $00,$00,$00,$00,$00,$00,$08,$1C,$08,$1C,$08,$1C,$08,$1C
; data region $2A862F-$2A862F (unused): byte +$12 of frame record $861D (entry 37 of the frame table at $8001): the last header byte, which no code reads (DrawObject $FA6F reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at LDY #$13 at $FBFA; no LDY #$12 in banks 154-157)
    .byte $82,$0E,$F8,$E4,$74,$00,$F8,$EC,$75,$00,$F8,$F4,$76,$00,$F8,$FC
    .byte $77,$00,$F8,$04,$78,$00,$F8,$0C,$79,$00,$F8,$14,$7A,$00,$00,$E4
    .byte $7B,$00,$00,$EC,$7C,$00,$00,$F4,$7D,$00,$00,$FC,$7E,$00,$00,$04
    .byte $7F,$00,$00,$0C,$80,$00,$00,$14,$81,$00
B154_8669:
    .byte $2B,$1A,$2A,$0E,$2D,$10,$20,$38,$02,$11,$31,$27,$06,$16,$35,$15
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10
StopAllSounds:
; clears the six channel priorities $0507-$050C and $056A, then falls into SilenceSoundChannels; StartSound calls it for sounds $28-$36
; data region $2A86A9-$2A86BA (code): bank 154 $86A9-$86BB: reached from the not-taken side of BCC $86F9
    LDA #$00                    ; 86A9
    STX SndPtr                  ; 86AB
    TAX                         ; 86AD
B154_86AE:
    STA SndChanSound,X          ; 86AE
    INX                         ; 86B1
    CPX #$06                    ; 86B2
    BCC B154_86AE               ; 86B4
    STA SndFrameDivider         ; 86B6
    LDX SndPtr                  ; 86B9
SilenceSoundChannels:
; $4015 = $0B/$0F, triangle linear 0, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; 86BB
    STA SND_CHN                 ; 86BD
    LDA #$00                    ; 86C0
    STA TRI_LINEAR              ; 86C2
    LDA #$0F                    ; 86C5
    STA SND_CHN                 ; 86C7
    LDA #$30                    ; 86CA
    STA SQ1_VOL                 ; 86CC
    JSR ApuWriteDelay           ; 86CF
    STA SQ2_VOL                 ; 86D2
    JSR ApuWriteDelay           ; 86D5
    STA NOISE_VOL               ; 86D8
    JSR ApuWriteDelay           ; 86DB
    LDA #$7F                    ; 86DE
    JSR ApuWriteDelay           ; 86E0
    STA SQ1_SWEEP               ; 86E3
    JSR ApuWriteDelay           ; 86E6
    STA SQ2_SWEEP               ; 86E9
    RTS                         ; 86EC
StartSound:
; A = sound number ($055E): pointer table at $9774, sets up each listed channel whose priority $0507,X is not higher
    STA SndCurSound             ; 86ED
    CMP #$37                    ; 86F0
    BCC B154_86F7               ; 86F2
    JMP PlayDmcSample           ; 86F4
B154_86F7:
    CMP #$28                    ; 86F7
    BCC B154_86FE               ; 86F9
    JSR StopAllSounds           ; 86FB
B154_86FE:
    JMP B154_8701               ; 86FE
B154_8701:
    STX SndScratch              ; 8701
    STY SndScratch+1            ; 8703
    LDA SndCurSound             ; 8705
    ASL A                       ; 8708
    TAY                         ; 8709
    LDA B154_9774,Y             ; 870A
    STA SndHeaderPtr            ; 870D
    INY                         ; 870F
    LDA B154_9774,Y             ; 8710
    STA SndHeaderPtr+1          ; 8713
    LDY #$00                    ; 8715
    LDA (SndHeaderPtr),Y        ; 8717
    STA SndTrackCount           ; 8719
B154_871B:
    INY                         ; 871B
    LDA (SndHeaderPtr),Y        ; 871C
    TAX                         ; 871E
    LDA SndCurSound             ; 871F
    CMP SndChanSound,X          ; 8722
    BCS B154_872C               ; 8725
    INY                         ; 8727
; data region $2A8728-$2A872B (code): bank 154 $8728-$872C: reached from the not-taken side of BCS $8725
    INY                         ; 8728
    JMP B154_8792               ; 8729
B154_872C:
    INY                         ; 872C
    LDA (SndHeaderPtr),Y        ; 872D
    STA SndStreamLo,X           ; 872F
    STA SndTrackPtr             ; 8732
    INY                         ; 8734
    LDA (SndHeaderPtr),Y        ; 8735
    STA SndStreamHi,X           ; 8737
    STA SndTrackPtr+1           ; 873A
    LDA #$00                    ; 873C
    STA SndLoopCount,X          ; 873E
    LDA #$01                    ; 8741
    STA SndNoteTimer,X          ; 8743
    CPX #$03                    ; 8746
    BEQ B154_8776               ; 8748
    LDA #$F8                    ; 874A
    STA SndPeriodHiLast,X       ; 874C
    CPX #$05                    ; 874F
    BEQ B154_8776               ; 8751
    LDA #$00                    ; 8753
    STA SndChanMode,X           ; 8755
    STA SndVolumeLimit,X        ; 8758
    STA SndPeriodOffset,X       ; 875B
    CPX #$04                    ; 875E
    BEQ B154_8776               ; 8760
    STA SndTranspose,X          ; 8762
    CPX #$02                    ; 8765
    BEQ B154_8776               ; 8767
    STA SndAltDuty,X            ; 8769
    LDA #$01                    ; 876C
    STA SndPitchEnvDelay,X      ; 876E
    LDA #$80                    ; 8771
    STA SndEchoMode,X           ; 8773
B154_8776:
    STY SndPtr                  ; 8776
    LDY #$00                    ; 8778
    LDA (SndTrackPtr),Y         ; 877A
    INY                         ; 877C
    CMP #$10                    ; 877D
    BCC B154_8786               ; 877F
    CPX #$04                    ; 8781
    BEQ B154_8786               ; 8783
    DEY                         ; 8785
B154_8786:
    TYA                         ; 8786
    STA SndChanFlags,X          ; 8787
    LDY SndPtr                  ; 878A
    LDA SndCurSound             ; 878C
    STA SndChanSound,X          ; 878F
B154_8792:
    DEC SndTrackCount           ; 8792
    BMI B154_8799               ; 8794
    JMP B154_871B               ; 8796
B154_8799:
    LDX SndScratch              ; 8799
    LDY SndScratch+1            ; 879B
    RTS                         ; 879D
; data region $2A879E-$2A879E (unused): bank 154 $879E: first byte (STA opcode) of the sound driver's mute routine at $879E (STA $055D / CMP #$00 / BEQ $87A8 / JMP $86BB / LDA $050B / BNE $87B9 / LDA $0507 / BEQ $87B9 / LDX #$00 / LDY #$00 / JSR $87C4 / RTS; the rest is noted at $879F); its only caller is the JSR $879E at $8808 in the sound driver's frame-divider entry $87EA (LDA $056A / BEQ / INC ... RTS, then at $8800 the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 150-157 gives $87EA or $8800 (the live driver enters at $880B, the instruction after that JSR), and none gives an address inside the routine (not counted: the byte pair at 152:$8629: in another bank mapped at the same address range, so it cannot point into this bank; the byte pairs at 157:$E12E, 157:$E1D2, 157:$E252, 157:$E3AE: a $00 byte and the next byte in a table of byte values each followed by $00; the immediate operands at 157:$FE83, 157:$FE87: values the reset code stores to register shadows (LDA #$88 / STA $18 / LDA #$00 / STA $19); the immediate operands at 155:$AA44, 155:$AA7D: values stored to game variables (LDA #$88 / STA $0606 ... LDA #$06 / STA $0604)); the read flag in the log is only the discarded read after the RTS at $879D
    .byte $8D
; data region $2A879F-$2A87B9 (unused): rest of ApplySoundMute $879E (STA $055D, JMP $86BB for a nonzero A, else JSR $87C4 when channel 4 is silent and channel 0 plays; RTS), called only by the JSR at $8808 in the routine at $87EA, which nothing calls (same as Bounce's $8868/$88B4 and Globs' $80F6/$8142)
    .byte $5D,$05,$C9,$00,$F0,$03,$4C,$BB,$86,$AD,$0B,$05,$D0,$0C,$AD,$07
    .byte $05,$F0,$07,$A2,$00,$A0,$00,$20,$C4,$87,$60
B154_87BA:
; data region $2A87BA-$2A87E9 (code): bank 154 $87BA-$87EA: reached from the not-taken side of BEQ $9321
    LDA #$30                    ; 87BA
    STA SQ1_VOL,X               ; 87BC
    JSR ApuWriteDelay           ; 87BF
    BNE B154_87D6               ; 87C2
RestoreChannelVolume:
; volume $30 if the channel is resting or muted ($0513,X & $41, $0569), else RefreshChannelVolume; then the saved period $05A9/$0555 back to SQ1_LO/HI,Y
    LDA SndChanFlags,X          ; 87C4
    AND #$41                    ; 87C7
    ORA SndMuteFlag             ; 87C9
    BNE B154_87BA               ; 87CC
    LDA SndChanVolume,X         ; 87CE
    JSR RefreshChannelVolume    ; 87D1
    LDX #$00                    ; 87D4
B154_87D6:
    LDA SndPeriodLoLast,X       ; 87D6
    STA SQ1_LO,Y                ; 87D9
    JSR ApuWriteDelay           ; 87DC
    LDA SndPeriodHiLast,X       ; 87DF
    ORA #$08                    ; 87E2
    STA SQ1_HI,Y                ; 87E4
    JMP ApuWriteDelay           ; 87E7
; data region $2A87EA-$2A880A (unused): sound driver routine at $87EA that nothing calls: a frame divider on $056A/$0570, then JSR $879E when $0500 differs from $0569, falling into UpdateSoundChannels ($880B); decodes cleanly; no JSR/JMP operand, word or immediate pair for it in banks 154-157 (same as Bounce's $88B4)
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$9E
    .byte $87
UpdateSoundChannels:
; loops X over six channels (register offset from $946F) and runs UpdateSoundChannel for each active one ($0507,X != 0)
    LDX #$00                    ; 880B
    LDY #$00                    ; 880D
B154_880F:
    STX SndCurChannel           ; 880F
    STY SndCurRegOffset         ; 8812
    LDA SndChanSound,X          ; 8815
    BEQ B154_881D               ; 8818
    JSR UpdateSoundChannel      ; 881A
B154_881D:
    INX                         ; 881D
    CPX #$06                    ; 881E
    BEQ B154_8829               ; 8820
    LDA B154_946F,X             ; 8822
    TAY                         ; 8825
    JMP B154_880F               ; 8826
B154_8829:
    RTS                         ; 8829
UpdateSoundChannel:
; counts down note length $0501,X; at zero reads the channel's data stream ($0525/$052B,X); else steps envelopes
    JSR SelectSoundStubY        ; 882A
    LDA SndMuteFlag             ; 882D
    BEQ B154_8839               ; 8830
    LDA SndChanSound,X          ; 8832
    CMP #$27                    ; 8835
    BNE B154_8829               ; 8837
B154_8839:
    DEC SndNoteTimer,X          ; 8839
    BNE B154_8850               ; 883C
    LDY #$00                    ; 883E
    LDA SndStreamLo,X           ; 8840
    STA SndStreamPtr            ; 8843
    LDA SndStreamHi,X           ; 8845
    STA SndStreamPtr+1          ; 8848
    LDA SndChanFlags,X          ; 884A
    JMP ParseChannelStream      ; 884D
B154_8850:
    CPX #$02                    ; 8850
    BEQ B154_88C5               ; 8852
    BCS B154_8829               ; 8854
    LDA SndChanFlags,X          ; 8856
    AND #$41                    ; 8859
    BNE B154_8829               ; 885B
    LDA SndEchoMode,X           ; 885D
    BMI B154_8886               ; 8860
    LDA SndChanTempo,X          ; 8862
    STA SndPtr                  ; 8865
    LDA SndEchoMode,X           ; 8867
    AND #$10                    ; 886A
    BEQ B154_8873               ; 886C
    LDA SndPtr                  ; 886E
    ASL A                       ; 8870
    STA SndPtr                  ; 8871
B154_8873:
    LDA SndNoteTimer,X          ; 8873
B154_8876:
    SEC                         ; 8876
    SBC SndPtr                  ; 8877
    BEQ B154_88B5               ; 8879
    BCS B154_8876               ; 887B
B154_887D:
    LDA SndChanFlags,X          ; 887D
    AND #$06                    ; 8880
    CMP #$06                    ; 8882
    BEQ B154_8895               ; 8884
B154_8886:
    LDA SndChanMode,X           ; 8886
    AND #$10                    ; 8889
    BEQ B154_8895               ; 888B
    DEC SndPitchEnvDelay,X      ; 888D
    BNE B154_8895               ; 8890
    INC SndPitchEnvDelay,X      ; 8892
B154_8895:
    DEC SndVolEnvDelay,X        ; 8895
    BNE B154_88B4               ; 8898
    INC SndVolEnvDelay,X        ; 889A
    JSR CheckNoteRelease        ; 889D
    LDA SndChanFlags,X          ; 88A0
    AND #$06                    ; 88A3
    TAY                         ; 88A5
    LDA B154_9475,Y             ; 88A6
    STA SndPtr                  ; 88A9
    INY                         ; 88AB
    LDA B154_9475,Y             ; 88AC
    STA SndPtr+1                ; 88AF
    JMP (SndPtr)                ; 88B1
B154_88B4:
    RTS                         ; 88B4
B154_88B5:
    LDA SndNotePeriodLo,X       ; 88B5
    STA SndPeriod               ; 88B8
    LDA SndNotePeriodHi,X       ; 88BA
    STA SndPeriod+1             ; 88BD
    JSR RecordPeriodHistory     ; 88BF
    JMP B154_887D               ; 88C2
B154_88C5:
    INC SndTriangleTick         ; 88C5
    LDA SndTriangleTick         ; 88C8
    AND #$40                    ; 88CB
    BNE B154_88F0               ; 88CD
    LDA SndTriangleTick         ; 88CF
    AND #$0F                    ; 88D2
    BNE B154_88F0               ; 88D4
    LDA SndNoteLevel,X          ; 88D6
    BEQ B154_88F0               ; 88D9
    CMP #$80                    ; 88DB
    BCS B154_88F0               ; 88DD
    LDA SndTriLinear            ; 88DF
    SEC                         ; 88E2
    SBC #$40                    ; 88E3
    BCC B154_88F0               ; 88E5
    STA SndTriLinear            ; 88E7
    STA TRI_LINEAR              ; 88EA
    JSR ApuWriteDelay           ; 88ED
B154_88F0:
    RTS                         ; 88F0
StepVolumeEnvelope:
; reads envelope table $94ED (index $0597,X, position $059B,X) and writes the volume
    LDA SndVolEnvelope,X        ; 88F1
    ASL A                       ; 88F4
    TAY                         ; 88F5
    LDA B154_94ED,Y             ; 88F6
    STA SndPtr                  ; 88F9
    INY                         ; 88FB
    LDA B154_94ED,Y             ; 88FC
    STA SndPtr+1                ; 88FF
B154_8901:
    LDA SndVolEnvStep,X         ; 8901
    TAY                         ; 8904
    LDA (SndPtr),Y              ; 8905
    CMP #$FB                    ; 8907
    BCS B154_8966               ; 8909
    CMP #$10                    ; 890B
    BCC B154_8916               ; 890D
    LSR A                       ; 890F
    LSR A                       ; 8910
    LSR A                       ; 8911
    LSR A                       ; 8912
    STA SndVolEnvDelay,X        ; 8913
B154_8916:
    INC SndVolEnvStep,X         ; 8916
    LDA (SndPtr),Y              ; 8919
    AND #$0F                    ; 891B
    BEQ SetChannelVolume        ; 891D
    SEC                         ; 891F
    SBC SndVolumeDrop,X         ; 8920
    BCC B154_8929               ; 8923
    BEQ B154_8929               ; 8925
    BNE SetChannelVolume        ; 8927
B154_8929:
    LDA #$01                    ; 8929
SetChannelVolume:
; stores A in the channel volume $055B,X, then RefreshChannelVolume
    STA SndChanVolume,X         ; 892B
RefreshChannelVolume:
; volume $055B,X less $056D,X, ORed with duty $0567,X, written to $4000,X unless the channel is taken over
    ORA SndChanVolume,X         ; 892E
    BEQ B154_893B               ; 8931
    SEC                         ; 8933
    SBC SndVolumeLimit,X        ; 8934
    BCC B154_8958               ; 8937
    BEQ B154_8958               ; 8939
B154_893B:
    STA SndPtr                  ; 893B
    LDA SndChanMode,X           ; 893D
    AND #$20                    ; 8940
    BNE B154_895C               ; 8942
    LDA SndPtr                  ; 8944
    ORA SndChanDuty,X           ; 8946
B154_8949:
    JSR GetChannelRegOffset     ; 8949
    BCS B154_8954               ; 894C
    STA SQ1_VOL,X               ; 894E
    JSR ApuWriteDelay           ; 8951
B154_8954:
    LDX SndCurChannel           ; 8954
    RTS                         ; 8957
B154_8958:
    LDA #$01                    ; 8958
    BNE B154_893B               ; 895A
B154_895C:
    LDA SndAltDuty,X            ; 895C
    AND #$F0                    ; 895F
    ORA SndPtr                  ; 8961
    JMP B154_8949               ; 8963
B154_8966:
    CMP #$FE                    ; 8966
    BEQ B154_8978               ; 8968
    BCS B154_89EB               ; 896A
    INC SndVolEnvStep,X         ; 896C
    LDA SndVolEnvStep,X         ; 896F
    STA SndVolEnvLoopStep,X     ; 8972
    JMP B154_8901               ; 8975
B154_8978:
    INY                         ; 8978
    INC SndVolEnvLoopCount,X    ; 8979
    LDA (SndPtr),Y              ; 897C
    CMP SndVolEnvLoopCount,X    ; 897E
    BNE B154_8994               ; 8981
    LDA #$00                    ; 8983
    STA SndVolEnvLoopCount,X    ; 8985
    STA SndVolEnvLoopStep,X     ; 8988
    INC SndVolEnvStep,X         ; 898B
    INC SndVolEnvStep,X         ; 898E
    JMP B154_8901               ; 8991
B154_8994:
    LDA SndVolEnvLoopStep,X     ; 8994
    STA SndVolEnvStep,X         ; 8997
    JMP B154_8901               ; 899A
B154_899D:
; data region $2A899D-$2A89B0 (code): the release handler at $899D (DEC $059B,X / BMI / DEC $055B,X / BMI / LDA $055B,X / JMP $892B; INC $055B,X / RTS), entry 1 of the jump table at $9475 (LDA $9475,Y at $88A6, Y = SndChanFlags AND #$06, JMP (SndPtr) at $88B1): taken when bits 1-2 of SndChanFlags are %01, which the decoded code at $8D8C-$8D93 sets (AND #$BB / ORA #$02, reached by BMI at $8DE4); not reached in recorded play
    DEC SndVolEnvStep,X         ; 899D
    BMI B154_89EB               ; 89A0
    DEC SndChanVolume,X         ; 89A2
    BMI B154_89AD               ; 89A5
    LDA SndChanVolume,X         ; 89A7
    JMP SetChannelVolume        ; 89AA
B154_89AD:
    INC SndChanVolume,X         ; 89AD
    RTS                         ; 89B0
B154_89B1:
    LDA SndChanFlags,X          ; 89B1
    AND #$02                    ; 89B4
    BNE B154_8A02               ; 89B6
CheckNoteRelease:
; once the note time $0501,X drops below the release point $05A1,X sets bits 1-2 of $0513,X and may pick a release volume
; data region $2A89B8-$2A89EA (code): bank 154 $89B8-$89EB: reached from the not-taken side of BCS $8854
    LDA SndChanFlags,X          ; 89B8
    AND #$06                    ; 89BB
    CMP #$06                    ; 89BD
    BEQ B154_89F5               ; 89BF
    LDA SndNoteTimer,X          ; 89C1
    CMP SndReleaseTime,X        ; 89C4
    BCS B154_89F5               ; 89C7
    LDA SndChanFlags,X          ; 89C9
    ORA #$06                    ; 89CC
    STA SndChanFlags,X          ; 89CE
    LDA SndAltDuty,X            ; 89D1
    AND #$0C                    ; 89D4
    BNE B154_89F6               ; 89D6
    JMP SetAltDutyFlagFromBit1  ; 89D8
SetAltDutyFlagFromBit1:
; sets $0572,X bit 5 when bit 1 of $05B9,X is set (the release-time twin of SetAltDutyFlagFromBit0)
    LDA SndAltDuty,X            ; 89DB
    AND #$02                    ; 89DE
    BEQ B154_89EA               ; 89E0
    LDA SndChanMode,X           ; 89E2
    ORA #$20                    ; 89E5
    STA SndChanMode,X           ; 89E7
B154_89EA:
    RTS                         ; 89EA
B154_89EB:
    LDA SndChanFlags,X          ; 89EB
    ORA #$04                    ; 89EE
    AND #$FD                    ; 89F0
    STA SndChanFlags,X          ; 89F2
B154_89F5:
    RTS                         ; 89F5
B154_89F6:
; data region $2A89F6-$2A8A01 (code): bank 154 $89F6-$8A02: reached from the not-taken side of BCS $8854
    LSR A                       ; 89F6
    LSR A                       ; 89F7
    STA SndPtr                  ; 89F8
    JSR SetAltDutyFlagFromBit1  ; 89FA
    LDA SndPtr                  ; 89FD
    JMP SetChannelVolume        ; 89FF
B154_8A02:
    LDA SndEchoMode,X           ; 8A02
    BMI B154_8A31               ; 8A05
    STY SndPtr                  ; 8A07
    LDA SndEchoMode,X           ; 8A09
    AND #$0F                    ; 8A0C
    STA SndScratch              ; 8A0E
    LDA SndPeriodHistIndex,X    ; 8A10
    SEC                         ; 8A13
    SBC #$01                    ; 8A14
    AND #$03                    ; 8A16
    SEC                         ; 8A18
    SBC SndScratch              ; 8A19
    AND #$03                    ; 8A1B
    CPX #$01                    ; 8A1D
    BNE B154_8A23               ; 8A1F
    ORA #$04                    ; 8A21
B154_8A23:
    TAY                         ; 8A23
    LDA SndPeriodHistLo,Y       ; 8A24
    STA SndPeriod               ; 8A27
    LDA SndPeriodHistHi,Y       ; 8A29
    STA SndPeriod+1             ; 8A2C
    JSR WritePeriodRegisters    ; 8A2E
B154_8A31:
    LDA SndAltDuty,X            ; 8A31
    AND #$0C                    ; 8A34
    BNE B154_89F5               ; 8A36
    LDA SndVolEnvelope,X        ; 8A38
    BMI B154_8A62               ; 8A3B
    LDA SndVolEnvStep,X         ; 8A3D
    BMI B154_8A62               ; 8A40
    DEC SndFadeTimer,X          ; 8A42
    BEQ B154_8A4A               ; 8A45
    JMP StepVolumeEnvelope      ; 8A47
B154_8A4A:
    INC SndVolumeDrop,X         ; 8A4A
    LDA SndVolumeDrop,X         ; 8A4D
    CMP #$10                    ; 8A50
    BCC B154_8A59               ; 8A52
    LDA #$0F                    ; 8A54
    STA SndVolumeDrop,X         ; 8A56
B154_8A59:
    LDA SndFadeRate,X           ; 8A59
    STA SndFadeTimer,X          ; 8A5C
    JMP StepVolumeEnvelope      ; 8A5F
B154_8A62:
    DEC SndFadeTimer,X          ; 8A62
    BNE B154_89F5               ; 8A65
    LDA SndFadeRate,X           ; 8A67
    STA SndFadeTimer,X          ; 8A6A
    DEC SndChanVolume,X         ; 8A6D
    BMI B154_8A7B               ; 8A70
    LDA #$01                    ; 8A72
    CMP SndChanVolume,X         ; 8A74
    BEQ B154_8A7B               ; 8A77
    BCS B154_8A81               ; 8A79
B154_8A7B:
    LDA SndChanVolume,X         ; 8A7B
    JMP RefreshChannelVolume    ; 8A7E
B154_8A81:
    INC SndChanVolume,X         ; 8A81
    RTS                         ; 8A84
StepPitchEnvelope:
; reads the pitch-envelope table $94ED (index $05B1,X, position $05B3,X): step * $05AF,X added to or taken from the base period; $FB-$FF loop/end codes
    LDA SndPitchEnvelope,X      ; 8A85
    ASL A                       ; 8A88
    TAY                         ; 8A89
    LDA B154_94ED,Y             ; 8A8A
    STA SndPtr                  ; 8A8D
    INY                         ; 8A8F
    LDA B154_94ED,Y             ; 8A90
    STA SndPtr+1                ; 8A93
    LDA SndPitchEnvStep,X       ; 8A95
    TAY                         ; 8A98
    LDA (SndPtr),Y              ; 8A99
    CMP #$FB                    ; 8A9B
    BCS B154_8B11               ; 8A9D
    CMP #$10                    ; 8A9F
    BCC B154_8AAA               ; 8AA1
    LSR A                       ; 8AA3
    LSR A                       ; 8AA4
    LSR A                       ; 8AA5
    LSR A                       ; 8AA6
    STA SndPitchEnvDelay,X      ; 8AA7
B154_8AAA:
    INC SndPitchEnvStep,X       ; 8AAA
    LDA (SndPtr),Y              ; 8AAD
    AND #$0F                    ; 8AAF
    STA SndPtr                  ; 8AB1
    CMP #$08                    ; 8AB3
    BCS B154_8ABE               ; 8AB5
    JSR ScalePitchStep          ; 8AB7
    JSR AddToBasePeriod         ; 8ABA
    RTS                         ; 8ABD
B154_8ABE:
    LDA #$10                    ; 8ABE
    SEC                         ; 8AC0
    SBC SndPtr                  ; 8AC1
    STA SndPtr                  ; 8AC3
    JSR ScalePitchStep          ; 8AC5
    JSR SubtractFromBasePeriod  ; 8AC8
    RTS                         ; 8ACB
ScalePitchStep:
; $F2 = $F2 * $05AF,X by repeated addition
    LDA SndPitchEnvScale,X      ; 8ACC
    TAX                         ; 8ACF
    LDA SndPtr                  ; 8AD0
B154_8AD2:
    DEX                         ; 8AD2
    BEQ B154_8ADB               ; 8AD3
    CLC                         ; 8AD5
    ADC SndPtr                  ; 8AD6
    JMP B154_8AD2               ; 8AD8
B154_8ADB:
    LDX SndCurChannel           ; 8ADB
    STA SndPtr                  ; 8ADE
    RTS                         ; 8AE0
AddToBasePeriod:
; $FC/$FD = base period $0591/$0594,X + A
    CLC                         ; 8AE1
    ADC SndNotePeriodLo,X       ; 8AE2
    STA SndPeriod               ; 8AE5
    BCC B154_8AF1               ; 8AE7
    LDA SndNotePeriodHi,X       ; 8AE9
    STA SndPeriod+1             ; 8AEC
    INC SndPeriod+1             ; 8AEE
    RTS                         ; 8AF0
B154_8AF1:
    LDA SndNotePeriodHi,X       ; 8AF1
    STA SndPeriod+1             ; 8AF4
    RTS                         ; 8AF6
SubtractFromBasePeriod:
; $FC/$FD = base period $0591/$0594,X - $F2
    LDA SndNotePeriodLo,X       ; 8AF7
    SEC                         ; 8AFA
    SBC SndPtr                  ; 8AFB
    BCS B154_8B09               ; 8AFD
    STA SndPeriod               ; 8AFF
    LDA SndNotePeriodHi,X       ; 8B01
    STA SndPeriod+1             ; 8B04
    DEC SndPeriod+1             ; 8B06
    RTS                         ; 8B08
B154_8B09:
    STA SndPeriod               ; 8B09
    LDA SndNotePeriodHi,X       ; 8B0B
    STA SndPeriod+1             ; 8B0E
    RTS                         ; 8B10
B154_8B11:
    CMP #$FE                    ; 8B11
    BEQ B154_8B23               ; 8B13
    BCS B154_8B48               ; 8B15
    INC SndPitchEnvStep,X       ; 8B17
    LDA SndPitchEnvStep,X       ; 8B1A
    STA SndPitchEnvLoopStep,X   ; 8B1D
    JMP StepPitchEnvelope       ; 8B20
B154_8B23:
    INY                         ; 8B23
    INC SndPitchEnvLoopCount,X  ; 8B24
    LDA (SndPtr),Y              ; 8B27
    CMP SndPitchEnvLoopCount,X  ; 8B29
    BNE B154_8B3F               ; 8B2C
    LDA #$00                    ; 8B2E
    STA SndPitchEnvLoopCount,X  ; 8B30
    STA SndPitchEnvLoopStep,X   ; 8B33
    INC SndPitchEnvStep,X       ; 8B36
    INC SndPitchEnvStep,X       ; 8B39
    JMP StepPitchEnvelope       ; 8B3C
B154_8B3F:
    LDA SndPitchEnvLoopStep,X   ; 8B3F
    STA SndPitchEnvStep,X       ; 8B42
    JMP StepPitchEnvelope       ; 8B45
B154_8B48:
    LDA #$FF                    ; 8B48
    STA SndPitchEnvDelay,X      ; 8B4A
    RTS                         ; 8B4D
ParseChannelStream:
; reached by JMP from UpdateSoundChannel and the command handlers: data byte at ($F0),Y, $C0 and up dispatched through the pointer table $9489, others handled as notes ($8DD4)
    LSR A                       ; 8B4E
    BCC ParseCommandsFormat0    ; 8B4F
    JMP ParseCommandsFormat1    ; 8B51
ParseCommandsFormat0:
; channel data with flags bit 0 clear: $C0-$FF commands through a pointer table, other bytes are notes (StartNote)
    LDA SndCurChannel           ; 8B54
    CMP #$03                    ; 8B57
    BEQ B154_8B81               ; 8B59
    LDA (SndStreamPtr),Y        ; 8B5B
    AND #$F0                    ; 8B5D
    CMP #$C0                    ; 8B5F
    BCS B154_8B66               ; 8B61
    JMP StartNote               ; 8B63
B154_8B66:
    AND #$30                    ; 8B66
    LSR A                       ; 8B68
    LSR A                       ; 8B69
    LSR A                       ; 8B6A
    TAX                         ; 8B6B
    LDA B154_9489,X             ; 8B6C
    STA SndPtr                  ; 8B6F
    INX                         ; 8B71
    LDA B154_9489,X             ; 8B72
    STA SndPtr+1                ; 8B75
    LDX SndCurChannel           ; 8B77
    LDA (SndStreamPtr),Y        ; 8B7A
    AND #$0F                    ; 8B7C
    JMP (SndPtr)                ; 8B7E
B154_8B81:
    LDA (SndStreamPtr),Y        ; 8B81
    AND #$F0                    ; 8B83
    CMP #$F0                    ; 8B85
    BNE B154_8B97               ; 8B87
    LDA (SndStreamPtr),Y        ; 8B89
    AND #$0F                    ; 8B8B
    CMP #$0B                    ; 8B8D
    BCS B154_8B94               ; 8B8F
    JMP SetNoteLengthFromStream ; 8B91
B154_8B94:
    JMP RunFlowCommand          ; 8B94
B154_8B97:
    CMP #$E0                    ; 8B97
    BEQ B154_8BDD               ; 8B99
    CMP #$D0                    ; 8B9B
    BEQ B154_8BA2               ; 8B9D
    JMP SetNoteLengthFromStream ; 8B9F
B154_8BA2:
    LDA (SndStreamPtr),Y        ; 8BA2
    AND #$0F                    ; 8BA4
    STA SndChanTempo,X          ; 8BA6
    LDA SndChanFlags,X          ; 8BA9
    AND #$7F                    ; 8BAC
    STA SndChanFlags,X          ; 8BAE
    INY                         ; 8BB1
    JMP B154_8B81               ; 8BB2
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; 8BB5
    LSR A                       ; 8BB7
    LSR A                       ; 8BB8
    LSR A                       ; 8BB9
    LSR A                       ; 8BBA
    CMP #$0F                    ; 8BBB
    BNE B154_8BC5               ; 8BBD
    LDA #$0F                    ; 8BBF
    STA SND_CHN                 ; 8BC1
    RTS                         ; 8BC4
B154_8BC5:
    CMP #$0C                    ; 8BC5
    BNE B154_8BCA               ; 8BC7
    RTS                         ; 8BC9
B154_8BCA:
    TAX                         ; 8BCA
    LDA SndChanFlags+3          ; 8BCB
    BMI B154_8C08               ; 8BCE
    LDA B154_9463,X             ; 8BD0
    LDX SndCurChannel           ; 8BD3
    CMP #$37                    ; 8BD6
    BCS PlayDmcSample           ; 8BD8
    JMP PlayDrumSound           ; 8BDA
B154_8BDD:
    LDA SndChanFlags,X          ; 8BDD
    ORA #$80                    ; 8BE0
    STA SndChanFlags,X          ; 8BE2
    LDA (SndStreamPtr),Y        ; 8BE5
    AND #$0F                    ; 8BE7
    CMP #$04                    ; 8BE9
    BNE B154_8BF6               ; 8BEB
    LDA #$03                    ; 8BED
    STA SndDrumKitOffset        ; 8BEF
B154_8BF2:
    INY                         ; 8BF2
    JMP B154_8B81               ; 8BF3
B154_8BF6:
    CMP #$03                    ; 8BF6
    BNE B154_8BFF               ; 8BF8
    LDA #$0F                    ; 8BFA
    STA SndDrumKitOffset        ; 8BFC
B154_8BFF:
    BNE B154_8BF2               ; 8BFF
    LDA #$1B                    ; 8C01
    STA SndDrumKitOffset        ; 8C03
    BNE B154_8BF2               ; 8C06
B154_8C08:
    TXA                         ; 8C08
    CLC                         ; 8C09
    ADC SndDrumKitOffset        ; 8C0A
    BNE B154_8C18               ; 8C0D
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 8C0F
    SBC #$35                    ; 8C10
    STA SndCurSound             ; 8C12
    LDA SndCurSound             ; 8C15
B154_8C18:
    ASL A                       ; 8C18
    ASL A                       ; 8C19
    TAX                         ; 8C1A
    LDA #$0F                    ; 8C1B
    STA SND_CHN                 ; 8C1D
    LDA B154_96B7,X             ; 8C20
    STA DMC_FREQ                ; 8C23
    LDA B154_96B8,X             ; 8C26
    STA DMC_RAW                 ; 8C29
    LDA B154_96B9,X             ; 8C2C
    STA DMC_START               ; 8C2F
    LDA B154_96BA,X             ; 8C32
    STA DMC_LEN                 ; 8C35
    LDA #$1F                    ; 8C38
    STA SND_CHN                 ; 8C3A
    LDX #$03                    ; 8C3D
    RTS                         ; 8C3F
ParseCommandsFormat1:
; channel data with flags bit 0 set: $F0-$FA notes, $FB-$FF flow commands (RunFlowCommand), high nibble 0 sets length/duty/sweep
    LDA (SndStreamPtr),Y        ; 8C40
    CMP #$E6                    ; 8C42
    BCS B154_8C49               ; 8C44
    JMP B154_8C5E               ; 8C46
B154_8C49:
    CMP #$F0                    ; 8C49
    BCC B154_8C5A               ; 8C4B
    AND #$0F                    ; 8C4D
    CMP #$0B                    ; 8C4F
    BCC B154_8C56               ; 8C51
    JMP RunFlowCommand          ; 8C53
B154_8C56:
    LDA (SndStreamPtr),Y        ; 8C56
    BNE B154_8C5E               ; 8C58
B154_8C5A:
    CPX #$05                    ; 8C5A
    BEQ B154_8C5E               ; 8C5C
B154_8C5E:
    AND #$F0                    ; 8C5E
    CMP #$00                    ; 8C60
    BNE B154_8CD7               ; 8C62
    LDA (SndStreamPtr),Y        ; 8C64
    AND #$0F                    ; 8C66
    BNE B154_8C6D               ; 8C68
    JMP B154_8CD7               ; 8C6A
B154_8C6D:
    STA SndChanTempo,X          ; 8C6D
    LDA SndChanFlags,X          ; 8C70
    AND #$F9                    ; 8C73
    STA SndChanFlags,X          ; 8C75
    INY                         ; 8C78
    LDA (SndStreamPtr),Y        ; 8C79
    CPX #$02                    ; 8C7B
    BEQ B154_8CC5               ; 8C7D
    CPX #$05                    ; 8C7F
    BNE B154_8C8B               ; 8C81
    LDA #$30                    ; 8C83
    STA SndChanDuty,X           ; 8C85
    JMP B154_8CCF               ; 8C88
B154_8C8B:
    STA SndChanDuty,X           ; 8C8B
    INY                         ; 8C8E
    LDA (SndStreamPtr),Y        ; 8C8F
    CMP #$88                    ; 8C91
    BEQ B154_8CB8               ; 8C93
    LDA SndChanFlags,X          ; 8C95
    ORA #$80                    ; 8C98
    STA SndChanFlags,X          ; 8C9A
    LDA (SndStreamPtr),Y        ; 8C9D
B154_8C9F:
    CPX #$04                    ; 8C9F
    BNE B154_8CA6               ; 8CA1
    STA SndSweepCh4             ; 8CA3
B154_8CA6:
    JSR GetChannelRegOffset     ; 8CA6
    BCS B154_8CB1               ; 8CA9
    STA SQ1_SWEEP,X             ; 8CAB
    JSR ApuWriteDelay           ; 8CAE
B154_8CB1:
    LDX SndCurChannel           ; 8CB1
    INY                         ; 8CB4
B154_8CB5:
    JMP ParseCommandsFormat1    ; 8CB5
B154_8CB8:
    LDA SndChanFlags,X          ; 8CB8
    AND #$7F                    ; 8CBB
    STA SndChanFlags,X          ; 8CBD
    LDA #$7F                    ; 8CC0
    JMP B154_8C9F               ; 8CC2
B154_8CC5:
    STA TRI_LINEAR              ; 8CC5
    JSR ApuWriteDelay           ; 8CC8
    INY                         ; 8CCB
    JMP ParseCommandsFormat1    ; 8CCC
B154_8CCF:
    CMP #$00                    ; 8CCF
    BNE B154_8CB5               ; 8CD1
    INY                         ; 8CD3
; data region $2A8CD4-$2A8CD6 (code): bank 154 $8CD4-$8CD7: reached from the not-taken side of BNE $8CD1
    JMP ParseCommandsFormat1    ; 8CD4
B154_8CD7:
    CPX #$05                    ; 8CD7
    BNE B154_8CE2               ; 8CD9
    LDA (SndStreamPtr),Y        ; 8CDB
    CMP #$10                    ; 8CDD
    BNE B154_8CE2               ; 8CDF
    INY                         ; 8CE1
B154_8CE2:
    LDA SndChanTempo,X          ; 8CE2
    STA SndNoteTimer,X          ; 8CE5
    LDA (SndStreamPtr),Y        ; 8CE8
    CPX #$02                    ; 8CEA
    BEQ B154_8D11               ; 8CEC
    LSR A                       ; 8CEE
    LSR A                       ; 8CEF
    LSR A                       ; 8CF0
    LSR A                       ; 8CF1
    STA SndNoteLevel,X          ; 8CF2
    CPX #$05                    ; 8CF5
    BEQ B154_8D03               ; 8CF7
    LDA SndChanDuty,X           ; 8CF9
    AND #$10                    ; 8CFC
    BEQ B154_8D2D               ; 8CFE
    LDA SndNoteLevel,X          ; 8D00
B154_8D03:
    ORA SndChanDuty,X           ; 8D03
B154_8D06:
    JSR GetChannelRegOffset     ; 8D06
    BCS B154_8D11               ; 8D09
    STA SQ1_VOL,X               ; 8D0B
    JSR ApuWriteDelay           ; 8D0E
B154_8D11:
    LDX SndCurChannel           ; 8D11
    LDA (SndStreamPtr),Y        ; 8D14
    AND #$0F                    ; 8D16
    CPX #$05                    ; 8D18
    BEQ B154_8D25               ; 8D1A
    STA SndPeriod+1             ; 8D1C
    LDA (SndStreamPtr),Y        ; 8D1E
    BEQ B154_8D25               ; 8D20
    INY                         ; 8D22
    LDA (SndStreamPtr),Y        ; 8D23
B154_8D25:
    STA SndPeriod               ; 8D25
    JSR WriteChannelPeriod      ; 8D27
    JMP AdvanceChannelPointer   ; 8D2A
B154_8D2D:
    LDA SndChanDuty,X           ; 8D2D
    JMP B154_8D06               ; 8D30
B154_8D33:
    LDA (SndStreamPtr),Y        ; 8D33
    AND #$0F                    ; 8D35
    TAX                         ; 8D37
    INX                         ; 8D38
    LDA #$00                    ; 8D39
    STA SndTriangleTick         ; 8D3B
    LDA SndNoteLevel+2          ; 8D3E
    STA SndPtr                  ; 8D41
    BEQ B154_8D5C               ; 8D43
    CMP #$80                    ; 8D45
    BCS B154_8D73               ; 8D47
    INC SndPtr                  ; 8D49
    LDA SndPtr                  ; 8D4B
B154_8D4D:
    DEX                         ; 8D4D
    BEQ B154_8D58               ; 8D4E
    CLC                         ; 8D50
    ADC SndPtr                  ; 8D51
    BCS B154_8D5C               ; 8D53
    JMP B154_8D4D               ; 8D55
B154_8D58:
    CMP #$80                    ; 8D58
    BCC B154_8D5E               ; 8D5A
B154_8D5C:
    LDA #$90                    ; 8D5C
B154_8D5E:
    STA TRI_LINEAR              ; 8D5E
    JSR ApuWriteDelay           ; 8D61
    STA SndTriLinear            ; 8D64
    LDX SndCurChannel           ; 8D67
    LDA SndChanMode,X           ; 8D6A
    BPL B154_8D70               ; 8D6D
    RTS                         ; 8D6F
B154_8D70:
    JMP B154_8E11               ; 8D70
B154_8D73:
    SEC                         ; 8D73
    SBC #$80                    ; 8D74
    JMP B154_8D5E               ; 8D76
B154_8D79:
    LDA #$01                    ; 8D79
    STA SndVolEnvDelay,X        ; 8D7B
    LDA SndNoteLevel,X          ; 8D7E
    JSR SetChannelVolume        ; 8D81
    LDA SndVolEnvelope,X        ; 8D84
    AND #$0F                    ; 8D87
    STA SndVolEnvStep,X         ; 8D89
    LDA SndChanFlags,X          ; 8D8C
    AND #$BB                    ; 8D8F
    ORA #$02                    ; 8D91
    STA SndChanFlags,X          ; 8D93
    LDA SndChanMode,X           ; 8D96
    AND #$DF                    ; 8D99
    STA SndChanMode,X           ; 8D9B
    JMP B154_8E11               ; 8D9E
SetAltDutyFlagFromBit0:
; $0572,X bit 5 = bit 0 of $05B9,X (with bit 5 set RefreshChannelVolume uses the high nibble of $05B9,X instead of the duty)
    LDA SndChanMode,X           ; 8DA1
    AND #$DF                    ; 8DA4
    STA SndChanMode,X           ; 8DA6
    LDA SndAltDuty,X            ; 8DA9
    LSR A                       ; 8DAC
    BCC B154_8DB7               ; 8DAD
    LDA SndChanMode,X           ; 8DAF
    ORA #$20                    ; 8DB2
    STA SndChanMode,X           ; 8DB4
B154_8DB7:
    RTS                         ; 8DB7
B154_8DB8:
    AND #$7F                    ; 8DB8
    STA SndScratch              ; 8DBA
    TXA                         ; 8DBC
    SEC                         ; 8DBD
    SBC SndScratch              ; 8DBE
    BCS B154_8E2A               ; 8DC0
    SEC                         ; 8DC2
    SBC #$E8                    ; 8DC3
    TAX                         ; 8DC5
    LDA B154_9491,X             ; 8DC6
    STA SndPeriod               ; 8DC9
    INX                         ; 8DCB
    LDA B154_9491,X             ; 8DCC
    STA SndPeriod+1             ; 8DCF
    JMP B154_8E36               ; 8DD1
StartNote:
; note command: SetNoteLengthFromStream, envelopes reset, then the period; channel 2 goes to the triangle path
    JSR SetNoteLengthFromStream ; 8DD4
    CPX #$02                    ; 8DD7
    BNE B154_8DDE               ; 8DD9
    JMP B154_8D33               ; 8DDB
B154_8DDE:
    JSR SetAltDutyFlagFromBit0  ; 8DDE
    LDA SndVolEnvelope,X        ; 8DE1
    BMI B154_8D79               ; 8DE4
    LDA #$00                    ; 8DE6
    STA SndVolumeDrop,X         ; 8DE8
    STA SndVolEnvStep,X         ; 8DEB
    STA SndVolEnvLoopStep,X     ; 8DEE
    STA SndVolEnvLoopCount,X    ; 8DF1
    STA SndVolEnvDelay,X        ; 8DF4
    INC SndVolEnvDelay,X        ; 8DF7
    STY SndScratch              ; 8DFA
    JSR StepVolumeEnvelope      ; 8DFC
    LDY SndScratch              ; 8DFF
    LDA SndChanFlags,X          ; 8E01
    AND #$B9                    ; 8E04
    STA SndChanFlags,X          ; 8E06
    LDA SndChanMode,X           ; 8E09
    AND #$DF                    ; 8E0C
    STA SndChanMode,X           ; 8E0E
B154_8E11:
    LDA (SndStreamPtr),Y        ; 8E11
    AND #$F0                    ; 8E13
    LSR A                       ; 8E15
    LSR A                       ; 8E16
    LSR A                       ; 8E17
    TAX                         ; 8E18
    TYA                         ; 8E19
    PHA                         ; 8E1A
    LDY SndCurChannel           ; 8E1B
    LDA SndTranspose,Y          ; 8E1E
    BEQ B154_8E2B               ; 8E21
    BMI B154_8DB8               ; 8E23
    TXA                         ; 8E25
    CLC                         ; 8E26
    ADC SndTranspose,Y          ; 8E27
B154_8E2A:
    TAX                         ; 8E2A
B154_8E2B:
    LDA B154_94A9,X             ; 8E2B
    STA SndPeriod               ; 8E2E
    INX                         ; 8E30
    LDA B154_94A9,X             ; 8E31
    STA SndPeriod+1             ; 8E34
B154_8E36:
    PLA                         ; 8E36
    TAY                         ; 8E37
    LDX SndCurChannel           ; 8E38
    LDA SndOctave,X             ; 8E3B
    TAX                         ; 8E3E
B154_8E3F:
    CPX #$05                    ; 8E3F
    BEQ B154_8E4A               ; 8E41
    LSR SndPeriod+1             ; 8E43
    ROR SndPeriod               ; 8E45
    INX                         ; 8E47
    BNE B154_8E3F               ; 8E48
B154_8E4A:
    LDX SndCurChannel           ; 8E4A
    LDA SndPeriod               ; 8E4D
    STA SndNotePeriodLo,X       ; 8E4F
    LDA SndPeriod+1             ; 8E52
    STA SndNotePeriodHi,X       ; 8E54
    CPX #$02                    ; 8E57
    BEQ B154_8E76               ; 8E59
    LDA SndEchoMode,X           ; 8E5B
    BMI B154_8E63               ; 8E5E
    JSR RecordPeriodHistory     ; 8E60
B154_8E63:
    LDA SndChanMode,X           ; 8E63
    AND #$10                    ; 8E66
    BEQ B154_8E76               ; 8E68
    LDA SndPitchEnvDelaySet,X   ; 8E6A
    BNE B154_8E76               ; 8E6D
    TYA                         ; 8E6F
    PHA                         ; 8E70
    JSR StepPitchEnvelope       ; 8E71
    PLA                         ; 8E74
    TAY                         ; 8E75
B154_8E76:
    JSR WriteChannelPeriod      ; 8E76
    JMP AdvanceChannelPointer   ; 8E79
WriteChannelPeriod:
; writes the period in $FC/$FD to $4002/$4003 of the channel (via GetChannelRegOffset)
    CPX #$05                    ; 8E7C
    BEQ WritePeriodRegisters    ; 8E7E
    JSR ApplyPeriodOffset       ; 8E80
    CPX #$02                    ; 8E83
    BEQ WritePeriodRegisters    ; 8E85
    LDA SndChanMode,X           ; 8E87
    AND #$10                    ; 8E8A
    BEQ B154_8E96               ; 8E8C
    LDA SndPitchEnvDelay,X      ; 8E8E
    CMP #$FF                    ; 8E91
    BNE B154_8E96               ; 8E93
    RTS                         ; 8E95
B154_8E96:
    LDA SndPeriod+1             ; 8E96
    CMP SndPeriodHiLast,X       ; 8E98
    BNE B154_8EAF               ; 8E9B
    LDA SndChanFlags,X          ; 8E9D
    AND #$81                    ; 8EA0
    CMP #$81                    ; 8EA2
    BEQ WritePeriodRegisters    ; 8EA4
    LDA SndChanDuty,X           ; 8EA6
    AND #$10                    ; 8EA9
    BNE B154_8EBF               ; 8EAB
WritePeriodRegisters:
; entry inside WriteChannelPeriod that skips the change test: $FD (| $08) to SQ1_HI and $FC to SQ1_LO of the channel; used to replay a period from RecordPeriodHistory's ring
    LDA SndPeriod+1             ; 8EAD
B154_8EAF:
    STA SndPeriodHiLast,X       ; 8EAF
    ORA #$08                    ; 8EB2
    JSR GetChannelRegOffset     ; 8EB4
    BCS B154_8EBF               ; 8EB7
    STA SQ1_HI,X                ; 8EB9
    JSR ApuWriteDelay           ; 8EBC
B154_8EBF:
    LDA SndPeriod               ; 8EBF
    LDX SndCurChannel           ; 8EC1
    CPX #$02                    ; 8EC4
    BCS B154_8ECB               ; 8EC6
    STA SndPeriodLoLast,X       ; 8EC8
B154_8ECB:
    JSR GetChannelRegOffset     ; 8ECB
    BCS B154_8ED6               ; 8ECE
    STA SQ1_LO,X                ; 8ED0
    JSR ApuWriteDelay           ; 8ED3
B154_8ED6:
    LDX SndCurChannel           ; 8ED6
    RTS                         ; 8ED9
RecordPeriodHistory:
; stores the period $FC/$FD in the channel's 4-entry ring $05C1/$05C9 (index $05BD,X, channel 1 at +4; all four entries when $05BB,X bit 6 is set, which it clears), index + 1 mod 4
    STY SndPtr                  ; 8EDA
    LDA SndPeriodHistIndex,X    ; 8EDC
    CPX #$01                    ; 8EDF
    BNE B154_8EE5               ; 8EE1
    ORA #$04                    ; 8EE3
B154_8EE5:
    TAY                         ; 8EE5
    LDA SndPeriod+1             ; 8EE6
    STA SndPeriodHistHi,Y       ; 8EE8
    LDA SndPeriod               ; 8EEB
    STA SndPeriodHistLo,Y       ; 8EED
    LDA SndEchoMode,X           ; 8EF0
    AND #$40                    ; 8EF3
    BEQ B154_8F12               ; 8EF5
    LDA SndEchoMode,X           ; 8EF7
    AND #$BF                    ; 8EFA
    STA SndEchoMode,X           ; 8EFC
    LDA #$03                    ; 8EFF
    STA SndScratch              ; 8F01
B154_8F03:
    INY                         ; 8F03
    LDA SndPeriod+1             ; 8F04
    STA SndPeriodHistHi,Y       ; 8F06
    LDA SndPeriod               ; 8F09
    STA SndPeriodHistLo,Y       ; 8F0B
    DEC SndScratch              ; 8F0E
    BNE B154_8F03               ; 8F10
B154_8F12:
    LDY SndPtr                  ; 8F12
    INC SndPeriodHistIndex,X    ; 8F14
    LDA SndPeriodHistIndex,X    ; 8F17
    AND #$03                    ; 8F1A
    STA SndPeriodHistIndex,X    ; 8F1C
    RTS                         ; 8F1F
ApplyPeriodOffset:
; adds the channel's pitch offset $0586,X to the period in $FC/$FD
    LDA SndPeriodOffset,X       ; 8F20
    STA SndPtr                  ; 8F23
    BEQ B154_8F38               ; 8F25
    BPL B154_8F39               ; 8F27
    AND #$7F                    ; 8F29
    STA SndPtr                  ; 8F2B
    LDA SndPeriod               ; 8F2D
    CLC                         ; 8F2F
    ADC SndPtr                  ; 8F30
    STA SndPeriod               ; 8F32
    BCC B154_8F38               ; 8F34
    INC SndPeriod+1             ; 8F36
B154_8F38:
    RTS                         ; 8F38
B154_8F39:
    LDA SndPeriod               ; 8F39
    SEC                         ; 8F3B
    SBC SndPtr                  ; 8F3C
    STA SndPeriod               ; 8F3E
    BCS B154_8F44               ; 8F40
    DEC SndPeriod+1             ; 8F42
B154_8F44:
    RTS                         ; 8F44
B154_8F45:
    JSR AdvanceChannelPointer   ; 8F45
    DEY                         ; 8F48
    JMP PlayDrumNote            ; 8F49
SetNoteLengthFromStream:
; low nibble of the data byte at ($F0),Y, then SetNoteLength
    LDA (SndStreamPtr),Y        ; 8F4C
    AND #$0F                    ; 8F4E
SetNoteLength:
; note length $0501,X = A times the channel tempo $050D,X; sets the release point $05A1,X
    STA SndPtr                  ; 8F50
    BEQ B154_8F61               ; 8F52
    LDA SndChanTempo,X          ; 8F54
B154_8F57:
    CLC                         ; 8F57
    ADC SndChanTempo,X          ; 8F58
    DEC SndPtr                  ; 8F5B
    BNE B154_8F57               ; 8F5D
    BEQ B154_8F64               ; 8F5F
B154_8F61:
    LDA SndChanTempo,X          ; 8F61
B154_8F64:
    STA SndNoteTimer,X          ; 8F64
    CPX #$02                    ; 8F67
    BCS B154_8F86               ; 8F69
    LDA SndChanMode,X           ; 8F6B
    AND #$10                    ; 8F6E
    BEQ B154_8F86               ; 8F70
    LDA SndPitchEnvDelaySet,X   ; 8F72
    STA SndPitchEnvDelay,X      ; 8F75
    INC SndPitchEnvDelay,X      ; 8F78
    LDA #$00                    ; 8F7B
    STA SndPitchEnvStep,X       ; 8F7D
    STA SndPitchEnvLoopCount,X  ; 8F80
    STA SndPitchEnvLoopStep,X   ; 8F83
B154_8F86:
    CPX #$02                    ; 8F86
    BEQ B154_8F9C               ; 8F88
    CPX #$03                    ; 8F8A
    BEQ B154_8F45               ; 8F8C
    LDA SndReleaseFraction,X    ; 8F8E
    JSR ScaleNoteLength         ; 8F91
    STA SndReleaseTime,X        ; 8F94
    LDA #$01                    ; 8F97
    STA SndFadeTimer,X          ; 8F99
B154_8F9C:
    RTS                         ; 8F9C
ScaleNoteLength:
; ($0501,X * (A & $0F)) / 16 into A
    AND #$0F                    ; 8F9D
    STA SndPtr                  ; 8F9F
    LDA #$00                    ; 8FA1
    STA SndScratch              ; 8FA3
    STA SndScratch+1            ; 8FA5
B154_8FA7:
    DEC SndPtr                  ; 8FA7
    BMI B154_8FB9               ; 8FA9
    CLC                         ; 8FAB
    LDA SndNoteTimer,X          ; 8FAC
    ADC SndScratch              ; 8FAF
    STA SndScratch              ; 8FB1
    BCC B154_8FA7               ; 8FB3
    INC SndScratch+1            ; 8FB5
    BNE B154_8FA7               ; 8FB7
B154_8FB9:
    ASL A                       ; 8FB9
    ROL SndScratch+1            ; 8FBA
    ASL A                       ; 8FBC
    ROL SndScratch+1            ; 8FBD
    ASL A                       ; 8FBF
    ROL SndScratch+1            ; 8FC0
    ASL A                       ; 8FC2
    ROL SndScratch+1            ; 8FC3
    LDA SndScratch+1            ; 8FC5
    RTS                         ; 8FC7
GetChannelRegOffset:
; X = APU register offset of channel X (table $946F); carry set if channel 0 is overridden ($050B != 0)
    PHA                         ; 8FC8
    CPX #$00                    ; 8FC9
    BEQ B154_8FD4               ; 8FCB
B154_8FCD:
    CLC                         ; 8FCD
B154_8FCE:
    LDA B154_946F,X             ; 8FCE
    TAX                         ; 8FD1
    PLA                         ; 8FD2
    RTS                         ; 8FD3
B154_8FD4:
    LDA SndChanSound+4          ; 8FD4
    BEQ B154_8FCD               ; 8FD7
    SEC                         ; 8FD9
    BNE B154_8FCE               ; 8FDA
B154_8FDC:
    JSR SetNoteLength           ; 8FDC
    LDA #$00                    ; 8FDF
    CPX #$02                    ; 8FE1
    BNE B154_8FEB               ; 8FE3
    JSR SilenceTriangle         ; 8FE5
    JMP B154_8FF8               ; 8FE8
B154_8FEB:
    LDA #$30                    ; 8FEB
    JSR GetChannelRegOffset     ; 8FED
    BCS B154_8FF8               ; 8FF0
    STA SQ1_VOL,X               ; 8FF2
    JSR ApuWriteDelay           ; 8FF5
B154_8FF8:
    LDX SndCurChannel           ; 8FF8
    LDA SndChanFlags,X          ; 8FFB
    ORA #$40                    ; 8FFE
    STA SndChanFlags,X          ; 9000
    JMP AdvanceChannelPointer   ; 9003
B154_9006:
; data region $2A9006-$2A909A (code): bank 154 $9006-$909B: entries 1, 2 of sound driver command-group table at $9489: index (command & $30) >> 3 = 0,2,4,6 (code at $8B66), 4 words, JMP ($00F2); entry 2 of sound driver command handler table at $909B: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $9083 subtracts 6 and doubles), 10 words, JMP ($00F2)
    STA SndChanTempo,X          ; 9006
    INY                         ; 9009
    LDA (SndStreamPtr),Y        ; 900A
    CPX #$02                    ; 900C
    BEQ B154_9065               ; 900E
    AND #$F0                    ; 9010
    STA SndChanDuty,X           ; 9012
    LDA (SndStreamPtr),Y        ; 9015
    AND #$0F                    ; 9017
    STA SndNoteLevel,X          ; 9019
    INY                         ; 901C
    LDA (SndStreamPtr),Y        ; 901D
    AND #$40                    ; 901F
    BNE B154_9028               ; 9021
    LDA (SndStreamPtr),Y        ; 9023
    JMP B154_9034               ; 9025
B154_9028:
    LDA SndChanMode,X           ; 9028
    ORA #$80                    ; 902B
    STA SndChanMode,X           ; 902D
    LDA (SndStreamPtr),Y        ; 9030
    AND #$BF                    ; 9032
B154_9034:
    STA SndVolEnvelope,X        ; 9034
    BPL B154_903D               ; 9037
    LDA #$00                    ; 9039
    BEQ B154_9040               ; 903B
B154_903D:
    LDA SndNoteLevel,X          ; 903D
B154_9040:
    STA SndVolumeLimit,X        ; 9040
    INY                         ; 9043
B154_9044:
    LDA (SndStreamPtr),Y        ; 9044
    AND #$0F                    ; 9046
    STA SndReleaseFraction,X    ; 9048
    LDA (SndStreamPtr),Y        ; 904B
    LSR A                       ; 904D
    LSR A                       ; 904E
    LSR A                       ; 904F
    LSR A                       ; 9050
    STA SndFadeRate,X           ; 9051
    LDA SndFadeRate,X           ; 9054
    BNE B154_905E               ; 9057
    LDA #$01                    ; 9059
    STA SndFadeRate,X           ; 905B
B154_905E:
    STA SndFadeTimer,X          ; 905E
    INY                         ; 9061
    JMP ParseCommandsFormat0    ; 9062
B154_9065:
    STA SndNoteLevel+2          ; 9065
    INY                         ; 9068
    JMP ParseCommandsFormat0    ; 9069
B154_906C:
    STA SndPtr                  ; 906C
    LDA SndChanMode,X           ; 906E
    AND #$7F                    ; 9071
    STA SndChanMode,X           ; 9073
    LDA SndPtr                  ; 9076
    CMP #$06                    ; 9078
    BCS B154_9083               ; 907A
    STA SndOctave,X             ; 907C
    INY                         ; 907F
    JMP ParseCommandsFormat0    ; 9080
B154_9083:
    AND #$0F                    ; 9083
    SEC                         ; 9085
    SBC #$06                    ; 9086
    ASL A                       ; 9088
    TAX                         ; 9089
    LDA B154_909B,X             ; 908A
    STA SndPtr                  ; 908D
    INX                         ; 908F
    LDA B154_909B,X             ; 9090
    STA SndPtr+1                ; 9093
    LDX SndCurChannel           ; 9095
    JMP (SndPtr)                ; 9098
B154_909B:
; data region $2A909B-$2A90AE (table): bank 154: sound driver command handler table at $909B: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $9083 subtracts 6 and doubles), 10 words, JMP ($00F2)
    .addr B154_90AF             ; 909B
    .addr B154_90C6             ; 909D
    .addr B154_90D8             ; 909F
    .addr B154_90DC             ; 90A1
    .addr B154_910E             ; 90A3
    .addr B154_9121             ; 90A5
    .addr B154_9171             ; 90A7
    .addr B154_91A1             ; 90A9
    .addr B154_91AE             ; 90AB
    .addr B154_91A1             ; 90AD
B154_90AF:
; data region $2A90AF-$2A91BC (code): bank 154 $90AF-$91BD: entries 0, 1, 2, 3, 4, 5, 6, 8 of sound driver command handler table at $909B: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $9083 subtracts 6 and doubles), 10 words, JMP ($00F2)
    INY                         ; 90AF
    LDA (SndStreamPtr),Y        ; 90B0
    STA SndChanTempo,X          ; 90B2
    LDA SndChanMode,X           ; 90B5
    BPL B154_90C2               ; 90B8
    LDA SndChanTempo,X          ; 90BA
    AND #$0F                    ; 90BD
    STA SndChanTempo,X          ; 90BF
B154_90C2:
    INY                         ; 90C2
    JMP ParseCommandsFormat0    ; 90C3
B154_90C6:
    INY                         ; 90C6
    LDA (SndStreamPtr),Y        ; 90C7
    STA SndVolEnvelope,X        ; 90C9
    LDA SndChanMode,X           ; 90CC
    AND #$7F                    ; 90CF
    STA SndChanMode,X           ; 90D1
    INY                         ; 90D4
    JMP ParseCommandsFormat0    ; 90D5
B154_90D8:
    INY                         ; 90D8
    JMP B154_9044               ; 90D9
B154_90DC:
    INY                         ; 90DC
    LDA (SndStreamPtr),Y        ; 90DD
    BEQ B154_90F6               ; 90DF
    AND #$0F                    ; 90E1
    BEQ B154_9106               ; 90E3
    LDA (SndStreamPtr),Y        ; 90E5
    STA SndAltDuty,X            ; 90E7
    LDA SndChanMode,X           ; 90EA
    ORA #$20                    ; 90ED
    STA SndChanMode,X           ; 90EF
B154_90F2:
    INY                         ; 90F2
    JMP ParseCommandsFormat0    ; 90F3
B154_90F6:
    LDA SndChanMode,X           ; 90F6
    AND #$DF                    ; 90F9
    STA SndChanMode,X           ; 90FB
    LDA #$00                    ; 90FE
    STA SndAltDuty,X            ; 9100
    JMP B154_90F2               ; 9103
B154_9106:
    LDA (SndStreamPtr),Y        ; 9106
    STA SndChanDuty,X           ; 9108
    JMP B154_90F2               ; 910B
B154_910E:
    INY                         ; 910E
    LDA (SndStreamPtr),Y        ; 910F
    BMI B154_911B               ; 9111
    ASL A                       ; 9113
B154_9114:
    STA SndTranspose,X          ; 9114
    INY                         ; 9117
    JMP ParseCommandsFormat0    ; 9118
B154_911B:
    ASL A                       ; 911B
    ORA #$80                    ; 911C
    JMP B154_9114               ; 911E
B154_9121:
    INY                         ; 9121
    LDA (SndStreamPtr),Y        ; 9122
    BEQ B154_9165               ; 9124
    SEC                         ; 9126
    SBC #$50                    ; 9127
    STA SndPitchEnvelope,X      ; 9129
    LDA SndChanMode,X           ; 912C
    ORA #$10                    ; 912F
    STA SndChanMode,X           ; 9131
    INY                         ; 9134
    LDA (SndStreamPtr),Y        ; 9135
    AND #$F0                    ; 9137
    LSR A                       ; 9139
    LSR A                       ; 913A
    LSR A                       ; 913B
    LSR A                       ; 913C
    CMP #$00                    ; 913D
    BEQ B154_9157               ; 913F
    STA SndPtr                  ; 9141
    DEC SndPtr                  ; 9143
    BEQ B154_9154               ; 9145
    LDA SndChanTempo,X          ; 9147
    CLC                         ; 914A
B154_914B:
    ADC SndChanTempo,X          ; 914B
    DEC SndPtr                  ; 914E
    BNE B154_914B               ; 9150
    BEQ B154_9157               ; 9152
B154_9154:
    LDA SndChanTempo,X          ; 9154
B154_9157:
    STA SndPitchEnvDelaySet,X   ; 9157
    LDA (SndStreamPtr),Y        ; 915A
    AND #$0F                    ; 915C
    STA SndPitchEnvScale,X      ; 915E
    INY                         ; 9161
    JMP ParseCommandsFormat0    ; 9162
B154_9165:
    LDA SndChanMode,X           ; 9165
    AND #$EF                    ; 9168
    STA SndChanMode,X           ; 916A
    INY                         ; 916D
    JMP ParseCommandsFormat0    ; 916E
B154_9171:
    INY                         ; 9171
    LDA SndChanMode,X           ; 9172
    BPL B154_917F               ; 9175
    LDA (SndStreamPtr),Y        ; 9177
    AND #$0F                    ; 9179
    BEQ B154_919A               ; 917B
    BNE B154_9183               ; 917D
B154_917F:
    LDA (SndStreamPtr),Y        ; 917F
    BEQ B154_919A               ; 9181
B154_9183:
    CMP #$04                    ; 9183
    BCC B154_918C               ; 9185
    SEC                         ; 9187
    SBC #$03                    ; 9188
    ORA #$10                    ; 918A
B154_918C:
    ORA #$40                    ; 918C
    STA SndEchoMode,X           ; 918E
    LDA #$00                    ; 9191
    STA SndPeriodHistIndex,X    ; 9193
B154_9196:
    INY                         ; 9196
    JMP ParseCommandsFormat0    ; 9197
B154_919A:
    LDA #$80                    ; 919A
    STA SndEchoMode,X           ; 919C
    BNE B154_9196               ; 919F
B154_91A1:
    INY                         ; 91A1
    LDA (SndStreamPtr),Y        ; 91A2
    STA SndPeriodOffset,X       ; 91A4
    LDA SndChanFlags,X          ; 91A7
    INY                         ; 91AA
    JMP ParseCommandsFormat0    ; 91AB
B154_91AE:
    INY                         ; 91AE
    LDA (SndStreamPtr),Y        ; 91AF
    STA SndFrameDivider         ; 91B1
    LDA #$00                    ; 91B4
    STA $0570                   ; 91B6
    INY                         ; 91B9
    JMP ParseCommandsFormat0    ; 91BA
B154_91BD:
    LDA SndLoopStartLo,X        ; 91BD
    STA SndStreamLo,X           ; 91C0
    LDA SndLoopStartHi,X        ; 91C3
    STA SndStreamHi,X           ; 91C6
    JMP B154_91FF               ; 91C9
B154_91CC:
    INY                         ; 91CC
    LDA (SndStreamPtr),Y        ; 91CD
    CMP #$FF                    ; 91CF
    BNE B154_91F5               ; 91D1
    INY                         ; 91D3
; data region $2A91D4-$2A91E8 (code): bank 154 $91D4-$91E9: reached from the not-taken side of BNE $91D1
    LDA (SndStreamPtr),Y        ; 91D4
    STA SndStreamLo,X           ; 91D6
    STA SndPtr                  ; 91D9
    INY                         ; 91DB
    LDA (SndStreamPtr),Y        ; 91DC
    STA SndStreamHi,X           ; 91DE
    STA SndStreamPtr+1          ; 91E1
    LDA SndPtr                  ; 91E3
    STA SndStreamPtr            ; 91E5
    LDY #$00                    ; 91E7
B154_91E9:
    LDA SndChanFlags,X          ; 91E9
    LSR A                       ; 91EC
    BCS B154_91F2               ; 91ED
    JMP ParseCommandsFormat0    ; 91EF
B154_91F2:
    JMP ParseCommandsFormat1    ; 91F2
B154_91F5:
    INC SndLoopCount,X          ; 91F5
    CMP SndLoopCount,X          ; 91F8
    BEQ B154_920D               ; 91FB
    BCS B154_91BD               ; 91FD
B154_91FF:
    LDY #$00                    ; 91FF
    LDA SndStreamLo,X           ; 9201
    STA SndStreamPtr            ; 9204
    LDA SndStreamHi,X           ; 9206
    STA SndStreamPtr+1          ; 9209
    BNE B154_91E9               ; 920B
B154_920D:
    LDA #$00                    ; 920D
    STA SndLoopCount,X          ; 920F
    LDA SndChanFlags,X          ; 9212
    AND #$F7                    ; 9215
    STA SndChanFlags,X          ; 9217
    INY                         ; 921A
    TYA                         ; 921B
    CLC                         ; 921C
    ADC SndStreamPtr            ; 921D
    STA SndStreamPtr            ; 921F
    LDA #$00                    ; 9221
    TAY                         ; 9223
    ADC SndStreamPtr+1          ; 9224
    STA SndStreamPtr+1          ; 9226
    LDA SndChanFlags,X          ; 9228
    LSR A                       ; 922B
    BCS B154_9231               ; 922C
    JMP ParseCommandsFormat0    ; 922E
B154_9231:
    LDA SndChanFlags,X          ; 9231
    AND #$FB                    ; 9234
    STA SndChanFlags,X          ; 9236
    JMP ParseCommandsFormat1    ; 9239
RunFlowCommand:
; commands $FB-$FF of the channel data: loop start/repeat, call/return, end
    CMP #$0E                    ; 923C
    BEQ B154_91CC               ; 923E
    BCC B154_9245               ; 9240
    JMP B154_92C1               ; 9242
B154_9245:
    CMP #$0D                    ; 9245
    BEQ B154_9282               ; 9247
    CMP #$0C                    ; 9249
    BEQ B154_9276               ; 924B
    CMP #$0B                    ; 924D
    BEQ B154_925C               ; 924F
    LDA (SndStreamPtr),Y        ; 9251
    AND #$0F                    ; 9253
    STA SndVolumeLimit,X        ; 9255
    INY                         ; 9258
    JMP ParseCommandsFormat0    ; 9259
B154_925C:
    INY                         ; 925C
    TYA                         ; 925D
    CLC                         ; 925E
    ADC SndStreamPtr            ; 925F
    STA SndLoopStartLo,X        ; 9261
    LDA #$00                    ; 9264
    ADC SndStreamPtr+1          ; 9266
    STA SndLoopStartHi,X        ; 9268
    LDA SndChanFlags,X          ; 926B
    ORA #$08                    ; 926E
    STA SndChanFlags,X          ; 9270
    JMP ParseChannelStream      ; 9273
B154_9276:
    INY                         ; 9276
    LDA SndChanFlags,X          ; 9277
    AND #$DF                    ; 927A
    STA SndChanFlags,X          ; 927C
    JMP ParseChannelStream      ; 927F
B154_9282:
    LDA SndChanFlags,X          ; 9282
    AND #$20                    ; 9285
    BEQ B154_928C               ; 9287
    JMP B154_92AA               ; 9289
B154_928C:
    JSR JumpChannelPointer      ; 928C
    INY                         ; 928F
    TYA                         ; 9290
    CLC                         ; 9291
    ADC SndStreamPtr            ; 9292
    STA SndReturnLo,X           ; 9294
    LDA #$00                    ; 9297
    TAY                         ; 9299
    ADC SndStreamPtr+1          ; 929A
    STA SndReturnHi,X           ; 929C
    LDA SndChanFlags,X          ; 929F
    ORA #$20                    ; 92A2
    STA SndChanFlags,X          ; 92A4
    JMP B154_91FF               ; 92A7
B154_92AA:
    LDA SndReturnLo,X           ; 92AA
    STA SndStreamPtr            ; 92AD
    LDA SndReturnHi,X           ; 92AF
    STA SndStreamPtr+1          ; 92B2
    LDA SndChanFlags,X          ; 92B4
    AND #$DF                    ; 92B7
    STA SndChanFlags,X          ; 92B9
    LDY #$00                    ; 92BC
    JMP ParseChannelStream      ; 92BE
B154_92C1:
    LDA SndChanSound,X          ; 92C1
    STA SndScratch              ; 92C4
    LDA #$00                    ; 92C6
    STA SndChanSound,X          ; 92C8
    TXA                         ; 92CB
    ASL A                       ; 92CC
    TAX                         ; 92CD
    LDA B154_947D,X             ; 92CE
    STA SndPtr                  ; 92D1
    INX                         ; 92D3
    LDA B154_947D,X             ; 92D4
    STA SndPtr+1                ; 92D7
    LDX SndCurChannel           ; 92D9
    JMP (SndPtr)                ; 92DC
B154_92DF:
    LDA #$30                    ; 92DF
    JSR GetChannelRegOffset     ; 92E1
    BCS B154_92EC               ; 92E4
    STA SQ1_VOL,X               ; 92E6
    JSR ApuWriteDelay           ; 92E9
B154_92EC:
    LDX SndCurChannel           ; 92EC
    RTS                         ; 92EF
SilenceTriangle:
; $4015 = $0B then $0F, triangle linear counter 0
    LDA #$0B                    ; 92F0
    STA SND_CHN                 ; 92F2
    LDA #$00                    ; 92F5
    STA TRI_LINEAR              ; 92F7
    LDA #$0F                    ; 92FA
    STA SND_CHN                 ; 92FC
    RTS                         ; 92FF
B154_9300:
    LDX SndCurRegOffset         ; 9300
    LDA #$30                    ; 9303
    STA SQ1_VOL,X               ; 9305
    JSR ApuWriteDelay           ; 9308
    LDA #$7F                    ; 930B
    STA SQ1_SWEEP,X             ; 930D
    JSR ApuWriteDelay           ; 9310
    LDA SndChanFlags+4          ; 9313
    AND #$F9                    ; 9316
    STA SndChanFlags+4          ; 9318
    STX SndStoppedReg           ; 931B
    LDA SndChanSound,X          ; 931E
    BEQ B154_9329               ; 9321
    LDY SndCurRegOffset         ; 9323
    JSR RestoreChannelVolume    ; 9326
B154_9329:
    LDX SndCurChannel           ; 9329
    RTS                         ; 932C
B154_932D:
; data region $2A932D-$2A932D (code): bank 154 $932D: first byte (LDA opcode) of the noise channel's end routine (LDA #$30 / STA $400C / JSR $9353 / RTS): entry 3 (word $932D at $9483) of the per-channel end-routine table $947D, which the end-of-sound code reads at $92CE/$92D4 with X = channel * 2 (TXA / ASL A / TAX at $92CB) and enters with JMP ($00F2) at $92DC when the sound on channel 3 (noise) ends; the read flag in the log is only the discarded read after the RTS at $932C; the rest is noted at $932E
    LDA #$30                    ; 932D
    STA NOISE_VOL               ; 932F
    JSR ApuWriteDelay           ; 9332
    RTS                         ; 9335
AdvanceChannelPointer:
; channel stream pointer $0525/$052B,X = ($F0) + Y + 1
    INY                         ; 9336
    TYA                         ; 9337
    CLC                         ; 9338
    ADC SndStreamPtr            ; 9339
    STA SndStreamLo,X           ; 933B
    LDA #$00                    ; 933E
    ADC SndStreamPtr+1          ; 9340
    STA SndStreamHi,X           ; 9342
    RTS                         ; 9345
JumpChannelPointer:
; channel stream pointer $0525/$052B,X = word read from ($F0),Y+1
    INY                         ; 9346
    LDA (SndStreamPtr),Y        ; 9347
    STA SndStreamLo,X           ; 9349
    INY                         ; 934C
    LDA (SndStreamPtr),Y        ; 934D
    STA SndStreamHi,X           ; 934F
    RTS                         ; 9352
ApuWriteDelay:
; ten NOPs and RTS, called after every APU register write
    NOP                         ; 9353
    NOP                         ; 9354
    NOP                         ; 9355
    NOP                         ; 9356
    NOP                         ; 9357
    NOP                         ; 9358
    NOP                         ; 9359
    NOP                         ; 935A
    NOP                         ; 935B
    NOP                         ; 935C
    RTS                         ; 935D
UpdateSound:
; NMI entry: power checks, starts the sound in $05CD ($FE: stop all), then UpdateSoundChannels
    JSR CheckPowerInputs        ; 935E
    LDA SndRequest              ; 9361
    CMP #$FF                    ; 9364
    BEQ B154_9374               ; 9366
    CMP #$FE                    ; 9368
    BEQ B154_9378               ; 936A
    JSR PlayRequestedSound      ; 936C
    LDA #$FF                    ; 936F
    STA SndRequest              ; 9371
B154_9374:
    JSR UpdateSoundChannels     ; 9374
    RTS                         ; 9377
B154_9378:
    LDA #$00                    ; 9378
    STA SndChanSound            ; 937A
    STA SndChanSound+1          ; 937D
    STA SndChanSound+2          ; 9380
    STA SndChanSound+3          ; 9383
    STA SndChanSound+4          ; 9386
    STA SndChanSound+5          ; 9389
    JSR SilenceSoundChannels    ; 938C
    JSR UpdateSoundChannels     ; 938F
    LDA #$FF                    ; 9392
    STA SndRequest              ; 9394
    RTS                         ; 9397
PlayRequestedSound:
; sound number = table $9744 indexed by $05CD, then StartSound
    LDY SndRequest              ; 9398
    LDA B154_9744,Y             ; 939B
    JSR StartSound              ; 939E
    RTS                         ; 93A1
PlayDrumSound:
; drum sound below $37 for the noise-channel note (PlayDrumNote): saved, SelectSoundStubY with $3D (result unused), then the sound is started like any other sound
    STA SndDrumSound            ; 93A2
    LDA #$3D                    ; 93A5
    JSR SelectSoundStubY        ; 93A7
    LDA SndDrumSound            ; 93AA
    JSR StartSound              ; 93AD
    TAY                         ; 93B0
    LDA #$07                    ; 93B1
    RTS                         ; 93B3
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; UpdateSoundChannel reloads A right after the call
    LDY #$31                    ; 93B4
    CMP #$32                    ; 93B6
    BEQ B154_93C0               ; 93B8
    CMP #$36                    ; 93BA
    BEQ B154_93C0               ; 93BC
    LDY #$3D                    ; 93BE
B154_93C0:
    LDA #$07                    ; 93C0
    RTS                         ; 93C2
CheckPowerInputs:
; CheckPowerSwitch then CheckIdlePowerOff
    JSR CheckPowerSwitch        ; 93C3
    JSR CheckIdlePowerOff       ; 93C6
    RTS                         ; 93C9
CheckPowerSwitch:
; watches $412C bit 7 against $0FF0; on a change it can jump to ReturnToMenu
    LDA PowerSwitchState        ; 93CA
    EOR VT_412C                 ; 93CD
    AND #$80                    ; 93D0
    BEQ B154_9408               ; 93D2
    LDA VT_412C                 ; 93D4
    AND #$80                    ; 93D7
    STA PowerSwitchState        ; 93D9
    LDA PowerSwitchState        ; 93DC
    AND #$80                    ; 93DF
    BNE B154_9402               ; 93E1
    LDA PowerPressTime          ; 93E3
    CMP PowerShortPress         ; 93E6
    BCS B154_93EE               ; 93E9
    JMP ReturnToMenu            ; 93EB
B154_93EE:
    LDA #$04                    ; 93EE
    STA VT_411C                 ; 93F0
    LDA #$00                    ; 93F3
    STA WarmBootSignature       ; 93F5
    STA WarmBootSignature+1     ; 93F8
    STA WarmBootSignature+2     ; 93FB
    STA WarmBootSignature+3     ; 93FE
    RTS                         ; 9401
B154_9402:
    LDA #$00                    ; 9402
    STA PowerPressTime          ; 9404
    RTS                         ; 9407
B154_9408:
    LDA PowerSwitchState        ; 9408
    BEQ B154_9417               ; 940B
    LDA PowerPressTime          ; 940D
    CMP #$FF                    ; 9410
    BEQ B154_9417               ; 9412
    INC PowerPressTime          ; 9414
B154_9417:
    RTS                         ; 9417
CheckIdlePowerOff:
; counts frames with no button held in $0FF2/$0FF3; at the limit $0FF6/$0FF7 writes 4 to $411C
    LDA VT_412C                 ; 9418
    AND #$80                    ; 941B
    BNE B154_9462               ; 941D
    LDA PadHeld                 ; 941F
    BEQ B154_942C               ; 9421
    LDA #$00                    ; 9423
    STA IdleTimer               ; 9425
    STA IdleTimer+1             ; 9428
    RTS                         ; 942B
B154_942C:
    LDA IdleTimer               ; 942C
    CLC                         ; 942F
    ADC #$01                    ; 9430
    STA IdleTimer               ; 9432
    LDA IdleTimer+1             ; 9435
    ADC #$00                    ; 9438
    STA IdleTimer+1             ; 943A
    LDA IdleTimer+1             ; 943D
    CMP IdleLimit+1             ; 9440
    BCC B154_9462               ; 9443
    BNE B154_944F               ; 9445
    LDA IdleTimer               ; 9447
    CMP IdleLimit               ; 944A
    BCC B154_9462               ; 944D
B154_944F:
    LDA #$04                    ; 944F
    STA VT_411C                 ; 9451
    LDA #$00                    ; 9454
    STA WarmBootSignature       ; 9456
    STA WarmBootSignature+1     ; 9459
    STA WarmBootSignature+2     ; 945C
    STA WarmBootSignature+3     ; 945F
B154_9462:
    RTS                         ; 9462
B154_9463:
; data region $2A9463-$2A9463 (table): bank 154 $9463: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $9463, read by LDA $9463,X at $8BD0 in the noise-channel note routine $8BB5 with X = the high nibble of the stream byte (four LSR at $8BB7, TAX at $8BCA; nibble $F returns at $8BC4 and $C at $8BC9, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $93A2 at $8BDA starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $9462 sets it too; entries 1-11 are noted at $9464
    .byte $01
; data region $2A9464-$2A946E (table): bank 154: byte table read at $8BD1 with X = command >> 4 (values $F and $C branch away before), entries 0-11 here (13-14 fall in the next table)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B154_946F:
    .byte $00,$04,$08,$0C,$00,$0C
B154_9475:
    .addr StepVolumeEnvelope    ; 9475
    .addr B154_899D             ; 9477
    .addr B154_89B1             ; 9479
    .addr B154_8A02             ; 947B
B154_947D:
; data region $2A947D-$2A9484 (table): per-channel end-routine table $947D, entries 0-3 (channels 0-3: $92DF, $92DF, SilenceTriangle, $932D), read at $92CE/$92D4 with X = channel * 2 when a channel's stream ends; the recordings only reached entries 4 and 5
    .addr B154_92DF             ; 947D
    .addr B154_92DF             ; 947F
    .addr SilenceTriangle       ; 9481
    .addr B154_932D             ; 9483
    .addr B154_9300             ; 9485
    .addr B154_92DF             ; 9487
B154_9489:
; data region $2A9489-$2A9490 (table): bank 154: sound driver command-group table at $9489: index (command & $30) >> 3 = 0,2,4,6 (code at $8B66), 4 words, JMP ($00F2)
    .addr B154_8FDC             ; 9489
    .addr B154_9006             ; 948B
    .addr B154_906C             ; 948D
    .addr RunFlowCommand        ; 948F
B154_9491:
; data region $2A9491-$2A94D8 (table): bank 154: note period words, 36 decreasing values ($9491-$94D8); read at $8DC6 (base $9491, notes transposed down) and $8E2B (base $94A9: note number * 2 + transposition)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B154_94A9:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B154_94D9:
; data region $2A94D9-$2A94EC (sound): sound headers and stream data at $94D9 read by the driver (StartSound $86ED, pointer table $9774) for sound $01 $02 $03 $04 $05 (drum sound, played by the noise channel through the drum table; no request leads to it): traced by starting each sound of the pointer table in the 6502 of tools/musiclist.py (up to 4000 frames)
    .byte $00,$05
    .addr B154_9727             ; 94DB
B154_94DD:
    .byte $00,$05
    .addr B154_9727             ; 94DF
B154_94E1:
    .byte $00,$05
    .addr B154_972D             ; 94E3
B154_94E5:
    .byte $00,$05
    .addr B154_973A             ; 94E7
B154_94E9:
    .byte $00,$05
    .addr B154_973A             ; 94EB
B154_94ED:
; data region $2A94ED-$2A954E (table): bank 154: envelope pointer table read by StepVolumeEnvelope at $88F1 (envelope number * 2), 49 words, ending where the first record ($954F) starts
    .addr B154_954F             ; 94ED
    .addr B154_9555             ; 94EF
    .addr B154_955B             ; 94F1
    .addr B154_9561             ; 94F3
    .addr B154_9567             ; 94F5
    .addr B154_956E             ; 94F7
    .addr B154_9574             ; 94F9
    .addr B154_957A             ; 94FB
    .addr B154_9580             ; 94FD
    .addr B154_9587             ; 94FF
    .addr B154_958B             ; 9501
    .addr B154_9591             ; 9503
    .addr B154_9597             ; 9505
    .addr B154_95A1             ; 9507
    .addr B154_95A7             ; 9509
    .addr B154_95AD             ; 950B
    .addr B154_95B2             ; 950D
    .addr B154_95B9             ; 950F
    .addr B154_95C0             ; 9511
    .addr B154_95C6             ; 9513
    .addr B154_95CB             ; 9515
    .addr B154_95D1             ; 9517
    .addr B154_95D8             ; 9519
    .addr B154_95DE             ; 951B
    .addr B154_95E5             ; 951D
    .addr B154_95EB             ; 951F
    .addr B154_95F4             ; 9521
    .addr B154_95F9             ; 9523
    .addr B154_9600             ; 9525
    .addr B154_9606             ; 9527
    .addr B154_960D             ; 9529
    .addr B154_9613             ; 952B
    .addr B154_9619             ; 952D
    .addr B154_9622             ; 952F
    .addr B154_962A             ; 9531
    .addr B154_9630             ; 9533
    .addr B154_9635             ; 9535
    .addr B154_963B             ; 9537
    .addr B154_9642             ; 9539
    .addr B154_9649             ; 953B
    .addr B154_964F             ; 953D
    .addr B154_9656             ; 953F
    .addr B154_9665             ; 9541
    .addr B154_9674             ; 9543
    .addr B154_9683             ; 9545
    .addr B154_9692             ; 9547
    .addr B154_9697             ; 9549
    .addr B154_9698             ; 954B
    .addr B154_96A8             ; 954D
B154_954F:
; data region $2A954F-$2A96B6 (sound): bank 154: envelope records pointed to by the envelope pointer table at $94ED (bytes read through ($F2),Y by StepVolumeEnvelope; each record ends with $FF or with $FE and its loop-count byte)
    .byte $14,$25,$34,$30,$11,$FF
B154_9555:
    .byte $16,$25,$34,$30,$11,$FF
B154_955B:
    .byte $15,$16,$15,$14,$13,$FF
B154_9561:
    .byte $14,$25,$34,$43,$52,$FF
B154_9567:
    .byte $18,$17,$16,$15,$14,$13,$FF
B154_956E:
    .byte $14,$25,$36,$35,$34,$FF
B154_9574:
    .byte $17,$28,$37,$30,$12,$FF
B154_957A:
    .byte $17,$16,$15,$14,$13,$FF
B154_9580:
    .byte $14,$15,$16,$15,$14,$13,$FF
B154_9587:
    .byte $16,$25,$34,$FF
B154_958B:
    .byte $16,$15,$34,$43,$52,$FF
B154_9591:
    .byte $14,$14,$34,$43,$52,$FF
B154_9597:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B154_95A1:
    .byte $16,$15,$34,$43,$52,$FF
B154_95A7:
    .byte $1A,$24,$23,$12,$11,$FF
B154_95AD:
    .byte $19,$25,$34,$43,$FF
B154_95B2:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B154_95B9:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B154_95C0:
    .byte $16,$15,$24,$33,$43,$FF
B154_95C6:
    .byte $17,$15,$14,$43,$FF
B154_95CB:
    .byte $1B,$16,$25,$34,$43,$FF
B154_95D1:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B154_95D8:
    .byte $19,$16,$25,$34,$43,$FF
B154_95DE:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B154_95E5:
    .byte $16,$16,$15,$14,$13,$FF
B154_95EB:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B154_95F4:
    .byte $18,$35,$24,$13,$FF
B154_95F9:
    .byte $17,$16,$35,$34,$33,$12,$FF
B154_9600:
    .byte $15,$16,$15,$14,$13,$FF
B154_9606:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B154_960D:
    .byte $1A,$18,$17,$16,$15,$FF
B154_9613:
    .byte $18,$16,$25,$34,$43,$FF
B154_9619:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B154_9622:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B154_962A:
    .byte $16,$15,$24,$33,$42,$FF
B154_9630:
    .byte $14,$25,$34,$43,$FF
B154_9635:
    .byte $15,$27,$16,$15,$14,$FF
B154_963B:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B154_9642:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B154_9649:
    .byte $14,$16,$15,$14,$13,$FF
B154_964F:
    .byte $14,$14,$35,$44,$53,$42,$FF
B154_9656:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B154_9665:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B154_9674:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B154_9683:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B154_9692:
    .byte $FB,$10,$17,$FE,$FF
B154_9697:
    .byte $FF
B154_9698:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B154_96A8:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B154_96B7:
; data region $2A96B7-$2A96BA (unused): entry 0 of the DMC sample table $96B7 (4 bytes for $4010-$4013): PlayDmcSample indexes it with sound - $35 (sounds $37 and up, so 2 or more) or with drum note + SndDrumKitOffset, and a sum of 0 falls through into PlayDmcSample as sound 0 (BNE at $8C0D; $00 - $35 gives index $2C), so index 0 is never formed
    .byte $0F
B154_96B8:
    .byte $00
B154_96B9:
    .byte $05
B154_96BA:
    .byte $20
; data region $2A96BB-$2A96C4 (table): entries 1-2 and the first two bytes of entry 3 of the DMC sample table $96B7, read by PlayDmcSample at $8C20-$8C32 with X = index * 4: index 2 for sound $37 (A - $35), or a drum note's nibble + SndDrumKitOffset ($0584: 0 until a kit command sets 3, $0F or $1B at $8BED-$8C01); never read in recorded play
    .byte $0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00,$14
    .byte $0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C
    .byte $0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C
    .byte $0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C
    .byte $0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F,$2C
    .byte $0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50,$2C
    .byte $0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B154_9727:
    .byte $01,$45,$24,$21,$11,$FF
B154_972D:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B154_973A:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B154_9744:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E
; data region $2A975D-$2A9773 (unused): bank 154 $975D-$9773: entries $19-$2F (sound numbers $0F-$25, continuing the table's sequence) of the 48-byte sound request table $9744, read only by PlayRequestedSound $9398 (LDA $9744,Y with Y = SndRequest $05CD): the game stores only LDA #$11/#$12/#$15 to $05CD (bank 155 $B099-$B2C9, bank 156 $CC57 and $D44D-$D5F8) and #$FE/#$FF, which UpdateSound $9364-$936A handles before the table read; the one computed store, the period-history ring of RecordPeriodHistory (STA $05C9,Y at $8EE8/$8F06, Y = 4 lands on $05CD), runs only while SndEchoMode $05BB,X has bit 7 clear, StartSoundTracks sets it to $80 ($8773) when a track starts on channel 0 or 1, and it is cleared only by the stream command handler $9171 or by stray indexed stores of StartSoundTracks for sound $2C (its pointer $9401 points into driver code, so the channel numbers it reads are code bytes; sound $2C is request 4, which the game never makes): starting each of the driver's $37 sounds in the 6502 of tools/musiclist.py for 4000 frames never ran $9171 or $8EDA; no operand, word or immediate pair names $975D-$9773 and no recording reads them
    .byte $0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E
    .byte $1F,$20,$21,$22,$23,$24,$25
B154_9774:
; data region $2A9774-$2A9775 (unused): bank 154 $9774-$9775: entry 0 ($0000) of the sound pointer table $9774, read by StartSound at $870A/$8710 with sound number * 2: sound 0 is never started, as StartSound is called only from PlayRequestedSound $939E (A = a request table value, $06-$37) and PlayDrumSound $93AD (A = a drum table $9463 value from PlayDrumNote, $01-$05 or $04/$08), and DMC kit notes go to PlayDmcSample; no recording reads these bytes
    .byte $00,$00
; data region $2A9776-$2A977F (sound): sound pointer table entries at $9776 read by the driver (StartSound $86ED, pointer table $9774) for sound $01 $02 $03 $04 $05 (drum sound, played by the noise channel through the drum table; no request leads to it): traced by starting each sound of the pointer table in the 6502 of tools/musiclist.py (up to 4000 frames)
    .addr B154_94D9             ; 9776
    .addr B154_94DD             ; 9778
    .addr B154_94E1             ; 977A
    .addr B154_94E5             ; 977C
    .addr B154_94E9             ; 977E
    .addr B154_9B0C             ; 9780
    .addr B154_9B1A             ; 9782
    .addr B154_9B32             ; 9784
    .addr B154_9B57             ; 9786
    .addr B154_9B98             ; 9788
    .addr B154_9C06             ; 978A
    .addr B154_9C25             ; 978C
    .addr B154_9C4E             ; 978E
    .addr B154_9CC4             ; 9790
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00
    .addr B154_97C8             ; 97C4
    .addr B154_99F6             ; 97C6
B154_97C8:
    .byte $02,$00
    .addr B154_97D2             ; 97CA
    .byte $01
    .addr B154_9894             ; 97CD
    .byte $02
    .addr B154_994C             ; 97D0
B154_97D2:
    .byte $E9,$30,$EA,$05,$D5,$B1,$17,$72,$E4,$71,$71,$E3,$01,$71,$E4,$71
    .byte $71,$E3,$21,$71,$E4,$71,$71,$71,$71,$E3,$51,$41,$21,$E2,$21,$E4
    .byte $91,$91,$E3,$21,$C1,$E4,$91,$91,$E3,$51,$C1,$E4,$91,$91,$E3,$51
    .byte $51,$41,$21,$01,$C1,$C1,$E5,$71,$C1,$81,$C1,$91,$C1,$A1,$C1,$71
    .byte $C1,$81,$C1,$91,$C1,$A1,$C1,$E4,$21,$C1,$31,$C1,$41,$C1,$51,$C1
    .byte $21,$C1,$31,$C1,$41,$C1,$51,$E3,$51,$C1,$21,$C1,$E4,$B1,$C1,$71
    .byte $C1,$E3,$71,$C1,$51,$C1,$21,$C1,$E4,$B1,$C1,$E3,$B1,$C1,$71,$C1
    .byte $51,$C1,$21,$C1,$03,$C3,$E2,$03,$C3,$C1,$E5,$71,$C1,$81,$C1,$91
    .byte $C1,$A1,$C1,$71,$C1,$81,$C1,$91,$C1,$A1,$C1,$E4,$21,$C1,$31,$C1
    .byte $41,$C1,$51,$C1,$21,$C1,$31,$C1,$41,$C1,$51,$E3,$51,$C1,$21,$C1
    .byte $E4,$B1,$C1,$71,$C1,$E3,$71,$C1,$51,$C1,$21,$C1,$E4,$B1,$C1,$E3
    .byte $B1,$C1,$71,$C1,$51,$C1,$21,$C1,$03,$C3,$E2,$03,$C3,$FE,$FF
    .addr B154_97D2             ; 9891
; data region $2A9893-$2A9893 (unused): $FD byte after the closing $FE $FF $97D2 jump of a song stream: the driver jumps before reaching it (the same $FD follows the streams ending at $9949, $99F3, $9A53, $9ABF and $9B09)
    .byte $FD
B154_9894:
    .byte $EA,$05,$D5,$B1,$17,$72,$E4,$01,$71,$41,$71,$21,$71,$21,$71,$21
    .byte $71,$B1,$71,$21,$41,$51,$71,$21,$91,$51,$91,$21,$91,$51,$91,$21
    .byte $51,$91,$51,$41,$21,$01,$41,$01,$21,$01,$71,$01,$51,$01,$71,$01
    .byte $21,$01,$41,$01,$51,$01,$71,$21,$51,$21,$71,$21,$91,$21,$51,$21
    .byte $21,$21,$C1,$41,$C1,$51,$C1,$21,$71,$21,$71,$21,$71,$21,$71,$21
    .byte $51,$21,$51,$21,$51,$21,$51,$21,$21,$21,$21,$21,$21,$21,$21,$01
    .byte $21,$41,$71,$91,$E3,$01,$21,$41,$71,$C1,$71,$C1,$71,$C1,$71,$C1
    .byte $E2,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$E3,$51,$C1,$51,$C1,$51,$C1
    .byte $51,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$51,$21,$E4,$B1,$71,$E3
    .byte $51,$21,$E4,$B1,$71,$E3,$71,$51,$21,$E4,$B1,$E3,$71,$51,$21,$E4
    .byte $B1,$E3,$B1,$71,$51,$21,$B1,$71,$51,$21,$01,$41,$71,$41,$01,$41
    .byte $71,$E2,$01,$FE,$FF
    .addr B154_9894             ; 9949
; data region $2A994B-$2A994B (unused): $FD byte after the closing $FE $FF $9894 jump of a song stream: the driver jumps before reaching it
    .byte $FD
B154_994C:
    .byte $EA,$05,$D5,$02,$E3,$01,$C1,$71,$C1,$21,$C1,$71,$C1,$21,$C1,$21
    .byte $C1,$51,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$21,$21,$C1,$41,$C1,$51
    .byte $C1,$41,$C1,$01,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$01,$C1,$01
    .byte $C1,$01,$C1,$01,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$01,$C1,$41
    .byte $C1,$21,$C1,$C1,$41,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$71,$C1,$71
    .byte $C1,$71,$C1,$71,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$71,$C1,$71
    .byte $C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$C1,$71,$21,$C1,$21
    .byte $C1,$21,$C1,$C1,$21,$71,$C1,$71,$71,$71,$C1,$C1,$71,$01,$C1,$01
    .byte $01,$01,$01,$01,$01,$FE,$FF
    .addr B154_994C             ; 99F3
; data region $2A99F5-$2A99F5 (unused): $FD byte after the closing $FE $FF $994C jump of a song stream: the driver jumps before reaching it
    .byte $FD
B154_99F6:
    .byte $02,$00
    .addr B154_9A00             ; 99F8
    .byte $01
    .addr B154_9A56             ; 99FB
    .byte $02
    .addr B154_9AC2             ; 99FE
B154_9A00:
    .byte $E9,$30,$EA,$03,$D6,$70,$02,$12,$E3,$40,$72,$90,$E2,$02,$E3,$40
    .byte $72,$90,$E2,$02,$E3,$91,$51,$41,$21,$55,$21,$E4,$B0,$E3,$42,$40
    .byte $72,$E4,$B0,$E3,$42,$40,$72,$41,$21,$01,$E4,$B1,$E3,$07,$00,$92
    .byte $90,$52,$51,$C1,$01,$C1,$E4,$70,$E3,$42,$40,$02,$21,$C1,$E4,$71
    .byte $C1,$E3,$00,$92,$90,$52,$50,$22,$73,$E4,$70,$E3,$42,$40,$02,$23
    .byte $03,$FE,$FF
    .addr B154_9A00             ; 9A53
; data region $2A9A55-$2A9A55 (unused): $FD byte after the closing $FE $FF $9A00 jump of a song stream: the driver jumps before reaching it
    .byte $FD
B154_9A56:
    .byte $EA,$03,$D6,$B1,$17,$72,$E4,$00,$70,$40,$70,$00,$90,$50,$90,$00
    .byte $70,$40,$70,$00,$90,$50,$90,$21,$91,$71,$51,$51,$21,$71,$21,$70
    .byte $E3,$40,$E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$E3,$40
    .byte $E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$70,$70,$70,$20
    .byte $20,$70,$70,$01,$41,$71,$41,$01,$91,$51,$91,$01,$91,$51,$91,$01
    .byte $71,$41,$71,$71,$41,$01,$71,$01,$91,$51,$91,$21,$51,$21,$71,$01
    .byte $71,$41,$71,$71,$41,$01,$41,$FE,$FF
    .addr B154_9A56             ; 9ABF
; data region $2A9AC1-$2A9AC1 (unused): $FD byte after the closing $FE $FF $9A56 jump of a song stream: the driver jumps before reaching it
    .byte $FD
B154_9AC2:
    .byte $EA,$03,$D6,$02,$E3,$01,$C1,$91,$C1,$01,$C1,$51,$C1,$91,$51,$41
    .byte $21,$21,$91,$51,$91,$41,$C1,$41,$C1,$71,$C1,$41,$C1,$01,$C1,$41
    .byte $C1,$01,$C1,$01,$01,$01,$C1,$91,$C1,$51,$C1,$91,$C1,$41,$C1,$01
    .byte $C1,$71,$C1,$01,$C1,$01,$91,$51,$91,$51,$C1,$21,$C1,$01,$C1,$71
    .byte $C1,$01,$C1,$01,$01,$FE,$FF
    .addr B154_9AC2             ; 9B09
; data region $2A9B0B-$2A9B0B (unused): $FD byte after the closing $FE $FF $9AC2 jump of a song stream: the driver jumps before reaching it
    .byte $FD
B154_9B0C:
    .byte $00,$04
    .addr B154_9B10             ; 9B0E
B154_9B10:
    .byte $08,$50,$8B,$00,$00,$51,$05,$60,$52,$FF
B154_9B1A:
    .byte $00,$04
    .addr B154_9B1E             ; 9B1C
B154_9B1E:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B154_9B32:
    .byte $00,$05
    .addr B154_9B36             ; 9B34
B154_9B36:
    .byte $01,$FB,$EE,$EF,$FE,$02,$01,$EF,$F8,$EF,$F8,$EF,$EC,$EB,$EB,$EB
    .byte $EB,$02,$DB,$CD,$BC,$AB,$9B,$BB,$7B,$6B,$03,$5B,$4B,$3C,$2C,$1B
    .byte $FF
B154_9B57:
    .byte $00,$04
    .addr B154_9B5B             ; 9B59
B154_9B5B:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B154_9B98:
    .byte $01,$04
    .addr B154_9B9F             ; 9B9A
    .byte $05
    .addr B154_9BF0             ; 9B9D
B154_9B9F:
    .byte $03,$F0,$81,$F0,$FE,$70,$FE,$30,$02,$30,$00,$02,$30,$83,$F0,$8E
    .byte $F0,$97,$F0,$9B,$F0,$AD,$F0,$AD,$F0,$B7,$F0,$CD,$F0,$D9,$F0,$F4
    .byte $E1,$02,$E1,$21,$E1,$32,$E1,$57,$D1,$68,$D1,$97,$D1,$AF,$D1,$E4
    .byte $C2,$01,$C2,$3F,$C2,$61,$C2,$AB,$B2,$D3,$B3,$2B,$B3,$5B,$B3,$C4
    .byte $B3,$FA,$B4,$76,$B4,$BA,$B5,$4E,$B5,$9E,$B6,$4E,$B6,$AE,$B6,$AE
    .byte $FF
B154_9BF0:
    .byte $03,$5C,$46,$33,$02,$00,$04,$52,$53,$54,$55,$56,$57,$68,$69,$6A
    .byte $6B,$7C,$7D,$7E,$7F,$FF
B154_9C06:
    .byte $00,$04
    .addr B154_9C0A             ; 9C08
B154_9C0A:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B154_9C25:
    .byte $01,$04
    .addr B154_9C2C             ; 9C27
    .byte $05
    .addr B154_9C37             ; 9C2A
B154_9C2C:
    .byte $02,$B0,$84,$50,$0A,$02,$30,$84,$50,$00,$FF
B154_9C37:
    .byte $01,$EC,$02,$CF,$B9,$AF,$01,$99,$BF,$02,$79,$6F,$03,$59,$4F,$39
    .byte $2F,$03,$29,$1F,$19,$1F,$FF
B154_9C4E:
    .byte $01,$04
    .addr B154_9C55             ; 9C50
    .byte $05
    .addr B154_9C85             ; 9C53
B154_9C55:
    .byte $01,$70,$A2,$FB,$F3,$BA,$83,$97,$53,$37,$23,$17,$FE,$18,$FB,$B3
    .byte $8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FB,$73,$8A,$33,$37,$23,$27
    .byte $13,$27,$FE,$03,$FB,$43,$8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FF
B154_9C85:
    .byte $02,$FB,$6E,$5E,$FE,$03,$02,$FB,$EA,$EF,$FE,$02,$0A,$EE,$01,$EF
    .byte $02,$FB,$EA,$EF,$FE,$04,$0A,$ED,$01,$EF,$0A,$ED,$ED,$03,$FB,$E9
    .byte $EF,$FE,$04,$0A,$ED,$01,$EF,$03,$EA,$EF,$0A,$ED,$01,$EF,$07,$EC
    .byte $EB,$DB,$CB,$BB,$AB,$9B,$8B,$7B,$6B,$5C,$4B,$3B,$2C,$1C,$FF
B154_9CC4:
    .byte $00,$04
    .addr B154_9CC8             ; 9CC6
B154_9CC8:
    .byte $03,$33,$83,$64,$33,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$00
    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
