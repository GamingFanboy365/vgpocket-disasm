; Chuck Holes -- bank $140, file $280000-$281FFF, CPU $8000-$9FFF
; code 3431 bytes, CPU data 1747, graphics 72, untouched 4420
.segment "BANK_140"

    .byte $00
B140_8001:
    .addr B140_804D             ; 8001
    .addr B140_8069             ; 8003
    .addr B140_8085             ; 8005
    .addr B140_80A1             ; 8007
    .addr B140_80BD             ; 8009
    .addr B140_80D9             ; 800B
    .addr B140_80F5             ; 800D
    .addr B140_8111             ; 800F
    .addr B140_812D             ; 8011
    .addr B140_8149             ; 8013
    .addr B140_8165             ; 8015
    .addr B140_8181             ; 8017
    .addr B140_819D             ; 8019
    .addr B140_81B9             ; 801B
    .addr B140_8215             ; 801D
    .addr B140_823D             ; 801F
; data region $280021-$280022 (table): bank 140: sprite record pointer table read by DrawSpriteByIndex/DrawObject ($8001 + sprite number * 2) with this bank at $8000, 38 words up to the first record at $804D (other entries read in recorded play)
    .addr B140_825D             ; 8021
    .addr B140_8289             ; 8023
    .addr B140_82A5             ; 8025
    .addr B140_82C1             ; 8027
    .addr B140_82DD             ; 8029
    .addr B140_82F9             ; 802B
; data region $28002D-$280030 (table): bank 140: sprite record pointer table read by DrawSpriteByIndex/DrawObject ($8001 + sprite number * 2) with this bank at $8000, 38 words up to the first record at $804D (other entries read in recorded play)
    .addr B140_8315             ; 802D
    .addr B140_8331             ; 802F
    .addr B140_838D             ; 8031
    .addr B140_83A9             ; 8033
    .addr B140_83C5             ; 8035
    .addr B140_83E1             ; 8037
    .addr B140_83FD             ; 8039
    .addr B140_8419             ; 803B
; data region $28003D-$28003F (table): bank 140: sprite record pointer table read by DrawSpriteByIndex/DrawObject ($8001 + sprite number * 2) with this bank at $8000, 38 words up to the first record at $804D (other entries read in recorded play)
    .addr B140_8435             ; 803D
    .addr B140_8451             ; 803F
    .addr B140_846D             ; 8041
    .addr B140_8489             ; 8043
; data region $280045-$28004C (table): bank 140: sprite record pointer table read by DrawSpriteByIndex/DrawObject ($8001 + sprite number * 2) with this bank at $8000, 38 words up to the first record at $804D (other entries read in recorded play)
    .addr B140_84A5             ; 8045
    .addr B140_84C1             ; 8047
    .addr B140_84DD             ; 8049
    .addr B140_84F9             ; 804B
B140_804D:
; data region $28004D-$28005E (table): bank 140: sprite record at $804D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B140_81D5             ; 804F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $28005F-$28005F (unused): bank 140 $805F: byte +$12 of the frame record at $804D (entry $00 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $14,$02,$F8,$F8,$01,$00,$F8,$00,$03,$00
B140_8069:
; data region $280069-$28007A (table): bank 140: sprite record at $8069 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B140_81D5             ; 806B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $28007B-$28007B (unused): bank 140 $807B: byte +$12 of the frame record at $8069 (entry $01 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $14,$02,$F8,$F8,$05,$00,$F8,$00,$07,$00
B140_8085:
; data region $280085-$280096 (table): bank 140: sprite record at $8085 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B140_81D5             ; 8087
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $280097-$280097 (unused): bank 140 $8097: byte +$12 of the frame record at $8085 (entry $02 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $14,$02,$F8,$F8,$07,$40,$F8,$00,$05,$40
B140_80A1:
; data region $2800A1-$2800B2 (table): bank 140: sprite record at $80A1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B140_81D5             ; 80A3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $2800B3-$2800B3 (unused): bank 140 $80B3: byte +$12 of the frame record at $80A1 (entry $03 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $14,$02,$F8,$F8,$03,$40,$F8,$00,$01,$40
B140_80BD:
    .byte $00,$00
    .addr B140_81D5             ; 80BF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$14,$02
    .byte $F8,$F8,$09,$00,$F8,$00,$0B,$00
B140_80D9:
; data region $2800D9-$2800EA (table): bank 140: sprite record at $80D9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B140_81D5             ; 80DB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $2800EB-$2800EB (unused): bank 140 $80EB: byte +$12 of the frame record at $80D9 (entry $05 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $14,$02,$F8,$F8,$0B,$40,$F8,$00,$09,$40
B140_80F5:
; data region $2800F5-$280106 (table): bank 140: sprite record at $80F5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B140_81D5             ; 80F7
    .byte $00,$00,$00,$00,$00,$00,$08,$08
B140_8101:
    .byte $08
B140_8102:
    .byte $08,$08,$08,$08,$08
; data region $280107-$280107 (unused): bank 140 $8107: byte +$12 of the frame record at $80F5 (entry $06 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $14,$02,$F8,$F8,$0D,$00,$F8,$00,$0F,$00
B140_8111:
; data region $280111-$280122 (table): bank 140: sprite record at $8111 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B140_81D5             ; 8113
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $280123-$280123 (unused): bank 140 $8123: byte +$12 of the frame record at $8111 (entry $07 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $14,$02,$F8,$F8,$0F,$40,$F8,$00,$0D,$40
B140_812D:
    .byte $00,$00
    .addr B140_81D5             ; 812F
    .byte $00,$00,$00,$00,$00,$00,$06,$06,$06,$06,$08,$08,$08,$08,$14,$02
    .byte $F8,$F8,$11,$00,$F8,$00,$13,$00
B140_8149:
; data region $280149-$28015A (table): bank 140: sprite record at $8149 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B140_81D5             ; 814B
    .byte $00,$00,$00,$00,$00,$00,$06,$06,$06,$06,$08,$08,$08,$08
; data region $28015B-$28015B (unused): bank 140 $815B: byte +$12 of the frame record at $8149 (entry $09 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $14,$02,$F8,$F8,$15,$00,$F8,$00,$17,$00
B140_8165:
; data region $280165-$280176 (table): bank 140: sprite record at $8165 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B140_81D5             ; 8167
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $280177-$280177 (unused): bank 140 $8177: byte +$12 of the frame record at $8165 (entry $0A of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $14,$02,$F8,$F8,$19,$00,$F8,$00,$1B,$00
B140_8181:
    .byte $00,$00
    .addr B140_81D5             ; 8183
    .byte $00,$00,$00,$00,$00,$00,$06,$06,$06,$06,$08,$08,$08,$08,$14,$02
    .byte $F8,$F8,$1D,$00,$F8,$00,$1F,$00
B140_819D:
; data region $28019D-$2801AE (table): bank 140: sprite record at $819D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B140_81D5             ; 819F
    .byte $00,$00,$00,$00,$00,$00,$06,$06,$06,$06,$08,$08,$08,$08
; data region $2801AF-$2801AF (unused): bank 140 $81AF: byte +$12 of the frame record at $819D (entry $0C of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $14,$02,$F8,$F8,$21,$00,$F8,$00,$23,$00
B140_81B9:
    .byte $00,$00
    .addr B140_81D5             ; 81BB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$14,$02
    .byte $F8,$F8,$25,$00,$F8,$00,$27,$00
B140_81D5:
; data region $2801D5-$2801D5 (palette): bank 140: colour 0 of the 16-colour sprite palette at $81D5 that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $14,$27,$38,$18,$0E,$06,$16,$20,$1C,$21,$2C,$0B,$1A,$2A,$29,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B140_8215:
    .byte $40,$00
    .addr B140_834D             ; 8217
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$18,$05
    .byte $F8,$EC,$01,$00,$F8,$F4,$03,$00,$F8,$FC,$05,$00,$F8,$04,$07,$00
    .byte $F8,$0C,$09,$00
B140_823D:
; data region $28023D-$28024E (table): bank 140: sprite record at $823D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$00
    .addr B140_834D             ; 823F
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C
; data region $28024F-$28024F (unused): bank 140 $824F: byte +$12 of the frame record at $823D (entry $0F of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $18,$03,$F8,$F4,$0B,$00,$F8,$FC,$0D,$00,$F8,$04,$0F,$00
B140_825D:
; data region $28025D-$28026E (table): bank 140: sprite record at $825D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$00
    .addr B140_834D             ; 825F
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18,$18
; data region $280270-$280288 (sprite): bank 140: sprite record at $825D (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by DrawSpriteRecord
    .byte $06,$F8,$E8,$11,$00,$F8,$F0,$13,$00,$F8,$F8,$15,$00,$F8,$00,$17
    .byte $00,$F8,$08,$19,$00,$F8,$10,$1B,$00
B140_8289:
    .byte $40,$00
    .addr B140_834D             ; 828B
    .byte $00,$00,$00,$00,$00,$00,$06,$06,$06,$06,$08,$08,$08,$08,$18,$02
    .byte $F8,$F8,$1D,$00,$F8,$00,$1F,$00
B140_82A5:
; data region $2802A5-$2802B6 (table): bank 140: sprite record at $82A5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$00
    .addr B140_834D             ; 82A7
    .byte $00,$00,$00,$00,$00,$00,$06,$06,$06,$06,$08,$08,$08,$08
; data region $2802B7-$2802B7 (unused): bank 140 $82B7: byte +$12 of the frame record at $82A5 (entry $12 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $18,$02,$F8,$F8,$21,$00,$F8,$00,$23,$00
B140_82C1:
; data region $2802C1-$2802D2 (table): bank 140: sprite record at $82C1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$00
    .addr B140_834D             ; 82C3
    .byte $00,$00,$00,$00,$00,$00,$06,$06,$06,$06,$08,$08,$08,$08
; data region $2802D3-$2802D3 (unused): bank 140 $82D3: byte +$12 of the frame record at $82C1 (entry $13 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $18,$02,$F8,$F8,$25,$00,$F8,$00,$27,$00
B140_82DD:
    .byte $40,$00
    .addr B140_834D             ; 82DF
    .byte $00,$00,$00,$00,$00,$00,$06,$06,$06,$06,$08,$08,$08,$08,$18,$02
    .byte $F8,$F8,$21,$80,$F8,$00,$23,$80
B140_82F9:
; data region $2802F9-$28030A (table): bank 140: sprite record at $82F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$00
    .addr B140_834D             ; 82FB
    .byte $00,$00,$00,$00,$00,$00,$06,$06,$06,$06,$08,$08,$08,$08
; data region $28030B-$28030B (unused): bank 140 $830B: byte +$12 of the frame record at $82F9 (entry $15 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $18,$02,$F8,$F8,$25,$80,$F8,$00,$27,$80
B140_8315:
    .byte $40,$00
    .addr B140_834D             ; 8317
; data region $280319-$280326 (table): bank 140: sprite record at $8315 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $280327-$280327 (unused): bank 140 $8327: byte +$12 of the frame record at $8315 (entry $16 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $18
; data region $280328-$280330 (sprite): bank 140: sprite record at $8315 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$29,$00,$F8,$00,$2B,$00
B140_8331:
; data region $280331-$280342 (table): bank 140: sprite record at $8331 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $40,$00
    .addr B140_834D             ; 8333
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $280343-$280343 (unused): bank 140 $8343: byte +$12 of the frame record at $8331 (entry $17 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $18
; data region $280344-$28034C (sprite): bank 140: sprite record at $8331 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$2D,$00,$F8,$00,$2F,$00
B140_834D:
; data region $28034D-$28034D (palette): bank 140: colour 0 of the 16-colour sprite palette at $834D that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $14,$27,$38,$18,$0E,$06,$16,$20,$1C,$21,$2C,$0B,$1A,$2A,$29,$0E
; data region $28035D-$28038C (unused): bank 140 $835D-$838C: colours of palettes 2-4 of the 64-byte sprite palette block at $834D (all $0E, black); frame records point only to its first palette $834D (no palette pointer +2-+9 of any record gives $835D/$836D/$837D)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B140_838D:
    .byte $80,$00
    .addr B140_8515             ; 838F
    .byte $00,$00,$00,$00,$00,$00,$03,$06,$06,$06,$08,$08,$08,$08,$12,$02
    .byte $F8,$F8,$01,$00,$F8,$00,$03,$00
B140_83A9:
; data region $2803A9-$2803BA (table): bank 140: sprite record at $83A9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00
    .addr B140_8515             ; 83AB
    .byte $00,$00,$00,$00,$00,$00,$03,$06,$06,$06,$08,$08,$08,$08
; data region $2803BB-$2803BB (unused): bank 140 $83BB: byte +$12 of the frame record at $83A9 (entry $19 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $12,$02,$F8,$F8,$05,$00,$F8,$00,$07,$00
B140_83C5:
; data region $2803C5-$2803D6 (table): bank 140: sprite record at $83C5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00
    .addr B140_8515             ; 83C7
    .byte $00,$00,$00,$00,$00,$00,$03,$06,$06,$06,$08,$08,$08,$08
; data region $2803D7-$2803D7 (unused): bank 140 $83D7: byte +$12 of the frame record at $83C5 (entry $1A of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $12,$02,$F8,$F8,$09,$00,$F8,$00,$0B,$00
B140_83E1:
; data region $2803E1-$2803F2 (table): bank 140: sprite record at $83E1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00
    .addr B140_8515             ; 83E3
    .byte $00,$00,$00,$00,$00,$00,$03,$06,$06,$06,$08,$08,$08,$08
; data region $2803F3-$2803F3 (unused): bank 140 $83F3: byte +$12 of the frame record at $83E1 (entry $1B of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $12,$02,$F8,$F8,$03,$40,$F8,$00,$01,$40
B140_83FD:
; data region $2803FD-$28040E (table): bank 140: sprite record at $83FD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00
    .addr B140_8515             ; 83FF
    .byte $00,$00,$00,$00,$00,$00,$03,$06,$06,$06,$08,$08,$08,$08
; data region $28040F-$28040F (unused): bank 140 $840F: byte +$12 of the frame record at $83FD (entry $1C of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $12,$02,$F8,$F8,$07,$40,$F8,$00,$05,$40
B140_8419:
; data region $280419-$28042A (table): bank 140: sprite record at $8419 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00
    .addr B140_8515             ; 841B
    .byte $00,$00,$00,$00,$00,$00,$03,$06,$06,$06,$08,$08,$08,$08
; data region $28042B-$28042B (unused): bank 140 $842B: byte +$12 of the frame record at $8419 (entry $1D of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $12,$02,$F8,$F8,$0B,$40,$F8,$00,$09,$40
B140_8435:
; data region $280435-$280446 (table): bank 140: sprite record at $8435 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00
    .addr B140_8515             ; 8437
    .byte $00,$00,$00,$00,$00,$00,$06,$05,$06,$03,$08,$08,$08,$08
; data region $280447-$280447 (unused): bank 140 $8447: byte +$12 of the frame record at $8435 (entry $1E of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $12
; data region $280448-$280450 (sprite): bank 140: sprite record at $8435 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0D,$00,$F8,$00,$0F,$00
B140_8451:
; data region $280451-$280462 (table): bank 140: sprite record at $8451 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00
    .addr B140_8515             ; 8453
    .byte $00,$00,$00,$00,$00,$00,$06,$05,$06,$03,$08,$08,$08,$08
; data region $280463-$280463 (unused): bank 140 $8463: byte +$12 of the frame record at $8451 (entry $1F of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $12
; data region $280464-$28046C (sprite): bank 140: sprite record at $8451 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$11,$00,$F8,$00,$13,$00
B140_846D:
; data region $28046D-$28047E (table): bank 140: sprite record at $846D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00
    .addr B140_8515             ; 846F
    .byte $00,$00,$00,$00,$00,$00,$06,$05,$06,$03,$08,$08,$08,$08
; data region $28047F-$28047F (unused): bank 140 $847F: byte +$12 of the frame record at $846D (entry $20 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $12,$02,$F8,$F8,$0D,$80,$F8,$00,$0F,$80
B140_8489:
; data region $280489-$28049A (table): bank 140: sprite record at $8489 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00
    .addr B140_8515             ; 848B
    .byte $00,$00,$00,$00,$00,$00,$06,$05,$06,$03,$08,$08,$08,$08
; data region $28049B-$28049B (unused): bank 140 $849B: byte +$12 of the frame record at $8489 (entry $21 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $12,$02,$F8,$F8,$11,$80,$F8,$00,$13,$80
B140_84A5:
; data region $2804A5-$2804B6 (table): bank 140: sprite record at $84A5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00
    .addr B140_8515             ; 84A7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $2804B7-$2804B7 (unused): bank 140 $84B7: byte +$12 of the frame record at $84A5 (entry $22 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $12
; data region $2804B8-$2804C0 (sprite): bank 140: sprite record at $84A5 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$15,$00,$F8,$00,$17,$00
B140_84C1:
; data region $2804C1-$2804D2 (table): bank 140: sprite record at $84C1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00
    .addr B140_8515             ; 84C3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $2804D3-$2804D3 (unused): bank 140 $84D3: byte +$12 of the frame record at $84C1 (entry $23 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $12
; data region $2804D4-$2804DC (sprite): bank 140: sprite record at $84C1 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$19,$00,$F8,$00,$1B,$00
B140_84DD:
; data region $2804DD-$2804EE (table): bank 140: sprite record at $84DD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00
    .addr B140_8515             ; 84DF
    .byte $00,$00,$00,$00,$00,$00,$06,$06,$06,$06,$08,$08,$08,$08
; data region $2804EF-$2804EF (unused): bank 140 $84EF: byte +$12 of the frame record at $84DD (entry $24 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $12
; data region $2804F0-$2804F8 (sprite): bank 140: sprite record at $84DD (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$1D,$00,$F8,$00,$1F,$00
B140_84F9:
; data region $2804F9-$28050A (table): bank 140: sprite record at $84F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00
    .addr B140_8515             ; 84FB
    .byte $00,$00,$00,$00,$00,$00,$06,$06,$06,$06,$08,$08,$08,$08
; data region $28050B-$28050B (unused): bank 140 $850B: byte +$12 of the frame record at $84F9 (entry $25 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F7A0)
    .byte $12
; data region $28050C-$280514 (sprite): bank 140: sprite record at $84F9 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$21,$00,$F8,$00,$23,$00
B140_8515:
; data region $280515-$280515 (palette): bank 140: colour 0 of the 16-colour sprite palette at $8515 that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $14,$27,$38,$18,$0E,$06,$16,$20,$1C,$21,$2C,$0B,$1A,$2A,$29,$0E
; data region $280525-$28053F (unused): bank 140 $8525-$853F: colours of palettes 2 and 3 of the 64-byte sprite palette block at $8515 (all $0E, black); frame records point only to its first palette $8515 (the rest of the block is identified)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
StopAllSoundChannels:
; clears the six channel flags, then SilenceApu
    LDA #$00                    ; 8555
    STX SndPtr                  ; 8557
    TAX                         ; 8559
B140_855A:
    STA SndChanSound,X          ; 855A
    INX                         ; 855D
    CPX #$06                    ; 855E
    BCC B140_855A               ; 8560
    STA SndFrameDivider         ; 8562
    LDX SndPtr                  ; 8565
SilenceApu:
; SND_CHN, triangle off, volume $30 on the squares and noise, sweep $7F
    LDA #$0B                    ; 8567
    STA SND_CHN                 ; 8569
    LDA #$00                    ; 856C
    STA TRI_LINEAR              ; 856E
    LDA #$0F                    ; 8571
    STA SND_CHN                 ; 8573
    LDA #$30                    ; 8576
    STA SQ1_VOL                 ; 8578
    JSR SoundDelay              ; 857B
    STA SQ2_VOL                 ; 857E
    JSR SoundDelay              ; 8581
    STA NOISE_VOL               ; 8584
    JSR SoundDelay              ; 8587
    LDA #$7F                    ; 858A
    JSR SoundDelay              ; 858C
    STA SQ1_SWEEP               ; 858F
    JSR SoundDelay              ; 8592
    STA SQ2_SWEEP               ; 8595
    RTS                         ; 8598
PlaySound:
; A = sound number; numbers from $37 take another path
    STA SndCurSound             ; 8599
    CMP #$37                    ; 859C
    BCC B140_85A3               ; 859E
    JMP PlayDmcSample           ; 85A0
B140_85A3:
    CMP #$28                    ; 85A3
    BCC B140_85AA               ; 85A5
    JSR StopAllSoundChannels    ; 85A7
B140_85AA:
    JMP B140_85AD               ; 85AA
B140_85AD:
    STX SndScratch              ; 85AD
    STY SndScratch+1            ; 85AF
    LDA SndCurSound             ; 85B1
    ASL A                       ; 85B4
    TAY                         ; 85B5
    LDA B140_9620,Y             ; 85B6
    STA SndHeaderPtr            ; 85B9
    INY                         ; 85BB
    LDA B140_9620,Y             ; 85BC
    STA SndHeaderPtr+1          ; 85BF
    LDY #$00                    ; 85C1
    LDA (SndHeaderPtr),Y        ; 85C3
    STA SndTrackCount           ; 85C5
B140_85C7:
    INY                         ; 85C7
    LDA (SndHeaderPtr),Y        ; 85C8
    TAX                         ; 85CA
    LDA SndCurSound             ; 85CB
    CMP SndChanSound,X          ; 85CE
    BCS B140_85D8               ; 85D1
    INY                         ; 85D3
    INY                         ; 85D4
    JMP B140_863E               ; 85D5
B140_85D8:
    INY                         ; 85D8
    LDA (SndHeaderPtr),Y        ; 85D9
    STA SndStreamLo,X           ; 85DB
    STA SndTrackPtr             ; 85DE
    INY                         ; 85E0
    LDA (SndHeaderPtr),Y        ; 85E1
    STA SndStreamHi,X           ; 85E3
    STA SndTrackPtr+1           ; 85E6
    LDA #$00                    ; 85E8
    STA SndLoopCount,X          ; 85EA
    LDA #$01                    ; 85ED
    STA SndNoteTimer,X          ; 85EF
    CPX #$03                    ; 85F2
    BEQ B140_8622               ; 85F4
    LDA #$F8                    ; 85F6
    STA SndPeriodHiLast,X       ; 85F8
    CPX #$05                    ; 85FB
    BEQ B140_8622               ; 85FD
    LDA #$00                    ; 85FF
    STA SndChanMode,X           ; 8601
    STA SndVolumeLimit,X        ; 8604
    STA SndPeriodOffset,X       ; 8607
    CPX #$04                    ; 860A
    BEQ B140_8622               ; 860C
    STA SndTranspose,X          ; 860E
    CPX #$02                    ; 8611
    BEQ B140_8622               ; 8613
    STA SndAltDuty,X            ; 8615
    LDA #$01                    ; 8618
    STA SndPitchEnvDelay,X      ; 861A
    LDA #$80                    ; 861D
    STA SndEchoMode,X           ; 861F
B140_8622:
    STY SndPtr                  ; 8622
    LDY #$00                    ; 8624
    LDA (SndTrackPtr),Y         ; 8626
    INY                         ; 8628
    CMP #$10                    ; 8629
    BCC B140_8632               ; 862B
    CPX #$04                    ; 862D
    BEQ B140_8632               ; 862F
    DEY                         ; 8631
B140_8632:
    TYA                         ; 8632
    STA SndChanFlags,X          ; 8633
    LDY SndPtr                  ; 8636
    LDA SndCurSound             ; 8638
    STA SndChanSound,X          ; 863B
B140_863E:
    DEC SndTrackCount           ; 863E
    BMI B140_8645               ; 8640
    JMP B140_85C7               ; 8642
B140_8645:
    LDX SndScratch              ; 8645
    LDY SndScratch+1            ; 8647
    RTS                         ; 8649
; data region $28064A-$28064A (unused): bank 140 $864A: opcode byte ($8D) of STA $0EEF, the first instruction of the never-run sound driver routine $864A (the mute/unmute step), the rest of which is noted at $864B; its only caller is JSR $864A at $86B4 inside the sound driver entry $8696-$86B6 that nothing calls (noted at $8696): no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 140-147 gives $864A anywhere else and no branch targets it (the pair at $86B5 is that JSR operand); its only flag in the recordings is the discarded read after the RTS at $8649
    .byte $8D
; data region $28064B-$280665 (unused): bank 140 $864B-$8665: the rest of the sound driver routine at $864A (STA $0EEF, CMP #0, BEQ, JMP $8567, else unless channel 0 is busy JSR RestoreChannelRegisters $8670 for channel 0, RTS), the same code as ApplySoundMute in Fun Moves ($0FD:$80F6); its only caller is the JSR $864A at $86B4 inside the uncalled entry at $8696
    .byte $EF,$0E,$C9,$00,$F0,$03,$4C,$67,$85,$AD,$9D,$0E,$D0,$0C,$AD,$99
    .byte $0E,$F0,$07,$A2,$00,$A0,$00,$20,$70,$86,$60
B140_8666:
    LDA #$30                    ; 8666
    STA SQ1_VOL,X               ; 8668
    JSR SoundDelay              ; 866B
    BNE B140_8682               ; 866E
RestoreChannelRegisters:
; unless the channel is held ($0EA5 & $41, $0EFB): WriteChannelVolume, then the saved period $0F3B/$0EE7 back to SQ1_LO/HI,Y
    LDA SndChanFlags,X          ; 8670
    AND #$41                    ; 8673
    ORA SndMuteFlag             ; 8675
    BNE B140_8666               ; 8678
    LDA SndChanVolume,X         ; 867A
    JSR WriteChannelVolume      ; 867D
    LDX #$00                    ; 8680
B140_8682:
    LDA SndPeriodLoLast,X       ; 8682
    STA SQ1_LO,Y                ; 8685
    JSR SoundDelay              ; 8688
    LDA SndPeriodHiLast,X       ; 868B
    ORA #$08                    ; 868E
    STA SQ1_HI,Y                ; 8690
    JMP SoundDelay              ; 8693
; data region $280696-$2806B6 (unused): bank 140 $8696-$86B6: sound driver entry that nothing calls: frame divider ($0EFC, counter $0F02), then the mute check with JSR $864A when $0E92 differs from $0EFB, then runs into UpdateSoundChannels $86B7; the same library code as the never-run entry at $8142 in Fun Moves; UpdateSound ($920A) calls UpdateSoundChannels directly, and no JSR/JMP operand, word or immediate pair gives $8696
    .byte $AD,$FC,$0E,$F0,$11,$EE,$02,$0F,$AD,$02,$0F,$CD,$FC,$0E,$D0,$06
    .byte $A9,$00,$8D,$02,$0F,$60,$AD,$92,$0E,$CD,$FB,$0E,$F0,$03,$20,$4A
    .byte $86
UpdateSoundChannels:
; for each of the six channels whose flag is set: UpdateSoundChannel
    LDX #$00                    ; 86B7
    LDY #$00                    ; 86B9
B140_86BB:
    STX SndCurChannel           ; 86BB
    STY SndCurRegOffset         ; 86BE
    LDA SndChanSound,X          ; 86C1
    BEQ B140_86C9               ; 86C4
    JSR UpdateSoundChannel      ; 86C6
B140_86C9:
    INX                         ; 86C9
    CPX #$06                    ; 86CA
    BEQ B140_86D5               ; 86CC
    LDA B140_931B,X             ; 86CE
    TAY                         ; 86D1
    JMP B140_86BB               ; 86D2
B140_86D5:
    RTS                         ; 86D5
UpdateSoundChannel:
; one channel of the sound driver
    JSR SelectSoundStubY        ; 86D6
    LDA SndMuteFlag             ; 86D9
    BEQ B140_86E5               ; 86DC
    LDA SndChanSound,X          ; 86DE
    CMP #$27                    ; 86E1
    BNE B140_86D5               ; 86E3
B140_86E5:
    DEC SndNoteTimer,X          ; 86E5
    BNE B140_86FC               ; 86E8
    LDY #$00                    ; 86EA
    LDA SndStreamLo,X           ; 86EC
    STA SndStreamPtr            ; 86EF
    LDA SndStreamHi,X           ; 86F1
    STA SndStreamPtr+1          ; 86F4
    LDA SndChanFlags,X          ; 86F6
    JMP RunSoundStream          ; 86F9
B140_86FC:
    CPX #$02                    ; 86FC
    BEQ B140_8771               ; 86FE
    BCS B140_86D5               ; 8700
    LDA SndChanFlags,X          ; 8702
    AND #$41                    ; 8705
    BNE B140_86D5               ; 8707
    LDA SndEchoMode,X           ; 8709
    BMI B140_8732               ; 870C
    LDA SndChanTempo,X          ; 870E
; data region $280711-$280731 (code): code that decoded code at $870E (bank 140) branches, falls or calls into; not decoded by disasm.py
    STA SndPtr                  ; 8711
    LDA SndEchoMode,X           ; 8713
    AND #$10                    ; 8716
    BEQ B140_871F               ; 8718
    LDA SndPtr                  ; 871A
    ASL A                       ; 871C
    STA SndPtr                  ; 871D
B140_871F:
    LDA SndNoteTimer,X          ; 871F
B140_8722:
    SEC                         ; 8722
    SBC SndPtr                  ; 8723
    BEQ B140_8761               ; 8725
    BCS B140_8722               ; 8727
B140_8729:
    LDA SndChanFlags,X          ; 8729
    AND #$06                    ; 872C
    CMP #$06                    ; 872E
    BEQ B140_8741               ; 8730
B140_8732:
    LDA SndChanMode,X           ; 8732
    AND #$10                    ; 8735
    BEQ B140_8741               ; 8737
    DEC SndPitchEnvDelay,X      ; 8739
    BNE B140_8741               ; 873C
    INC SndPitchEnvDelay,X      ; 873E
B140_8741:
    DEC SndVolEnvDelay,X        ; 8741
    BNE B140_8760               ; 8744
    INC SndVolEnvDelay,X        ; 8746
    JSR CheckNoteRelease        ; 8749
    LDA SndChanFlags,X          ; 874C
    AND #$06                    ; 874F
    TAY                         ; 8751
    LDA B140_9321,Y             ; 8752
    STA SndPtr                  ; 8755
    INY                         ; 8757
    LDA B140_9321,Y             ; 8758
    STA SndPtr+1                ; 875B
    JMP (SndPtr)                ; 875D
B140_8760:
    RTS                         ; 8760
B140_8761:
; data region $280761-$280761 (code): bank 140 $8761: opcode byte of LDA $0F23,X at $8761, the first instruction of the sound driver code $8761 (LDA $0F23,X, STA $9E, ...; the rest is noted at $8762), reached by BEQ $8761 at $8725 in the driver code noted at $8711; not executed in the recordings: $8761 is flagged only by the discarded read after the RTS at $8760
    LDA SndNotePeriodLo,X       ; 8761
    STA SndPeriod               ; 8764
    LDA SndNotePeriodHi,X       ; 8766
    STA SndPeriod+1             ; 8769
    JSR RecordPeriodHistory     ; 876B
    JMP B140_8729               ; 876E
B140_8771:
    INC SndTriangleTick         ; 8771
    LDA SndTriangleTick         ; 8774
    AND #$40                    ; 8777
    BNE B140_879C               ; 8779
    LDA SndTriangleTick         ; 877B
    AND #$0F                    ; 877E
    BNE B140_879C               ; 8780
    LDA SndNoteLevel,X          ; 8782
    BEQ B140_879C               ; 8785
    CMP #$80                    ; 8787
    BCS B140_879C               ; 8789
    LDA SndTriLinear            ; 878B
    SEC                         ; 878E
    SBC #$40                    ; 878F
    BCC B140_879C               ; 8791
    STA SndTriLinear            ; 8793
    STA TRI_LINEAR              ; 8796
    JSR SoundDelay              ; 8799
B140_879C:
    RTS                         ; 879C
StartVolumeEnvelope:
; picks the channel's envelope from a pointer table and steps it
    LDA SndVolEnvelope,X        ; 879D
    ASL A                       ; 87A0
    TAY                         ; 87A1
    LDA B140_9399,Y             ; 87A2
    STA SndPtr                  ; 87A5
    INY                         ; 87A7
    LDA B140_9399,Y             ; 87A8
    STA SndPtr+1                ; 87AB
B140_87AD:
    LDA SndVolEnvStep,X         ; 87AD
    TAY                         ; 87B0
    LDA (SndPtr),Y              ; 87B1
    CMP #$FB                    ; 87B3
    BCS B140_8812               ; 87B5
    CMP #$10                    ; 87B7
    BCC B140_87C2               ; 87B9
    LSR A                       ; 87BB
    LSR A                       ; 87BC
    LSR A                       ; 87BD
    LSR A                       ; 87BE
    STA SndVolEnvDelay,X        ; 87BF
B140_87C2:
    INC SndVolEnvStep,X         ; 87C2
    LDA (SndPtr),Y              ; 87C5
    AND #$0F                    ; 87C7
    BEQ SetChannelVolume        ; 87C9
    SEC                         ; 87CB
    SBC SndVolumeDrop,X         ; 87CC
    BCC B140_87D5               ; 87CF
    BEQ B140_87D5               ; 87D1
    BNE SetChannelVolume        ; 87D3
B140_87D5:
    .byte $A9,$01
SetChannelVolume:
; stores A as the channel volume $0EED,X, then WriteChannelVolume
    STA SndChanVolume,X         ; 87D7
WriteChannelVolume:
; volume $0EED,X less $0EFF,X (at least 1), ORed with duty $0EF9,X, to SQ1_VOL,X of the channel
    ORA SndChanVolume,X         ; 87DA
    BEQ B140_87E7               ; 87DD
    SEC                         ; 87DF
    SBC SndVolumeLimit,X        ; 87E0
    BCC B140_8804               ; 87E3
    BEQ B140_8804               ; 87E5
B140_87E7:
    STA SndPtr                  ; 87E7
    LDA SndChanMode,X           ; 87E9
    AND #$20                    ; 87EC
    BNE B140_8808               ; 87EE
    LDA SndPtr                  ; 87F0
    ORA SndChanDuty,X           ; 87F2
B140_87F5:
    JSR GetChannelApuOffset     ; 87F5
    BCS B140_8800               ; 87F8
    STA SQ1_VOL,X               ; 87FA
    JSR SoundDelay              ; 87FD
B140_8800:
    LDX SndCurChannel           ; 8800
    RTS                         ; 8803
B140_8804:
    LDA #$01                    ; 8804
    BNE B140_87E7               ; 8806
B140_8808:
    LDA SndAltDuty,X            ; 8808
    AND #$F0                    ; 880B
    ORA SndPtr                  ; 880D
    JMP B140_87F5               ; 880F
B140_8812:
    CMP #$FE                    ; 8812
    BEQ B140_8824               ; 8814
    BCS B140_8897               ; 8816
    INC SndVolEnvStep,X         ; 8818
    LDA SndVolEnvStep,X         ; 881B
    STA SndVolEnvLoopStep,X     ; 881E
    JMP B140_87AD               ; 8821
B140_8824:
    INY                         ; 8824
    INC SndVolEnvLoopCount,X    ; 8825
    LDA (SndPtr),Y              ; 8828
    CMP SndVolEnvLoopCount,X    ; 882A
    BNE B140_8840               ; 882D
    LDA #$00                    ; 882F
    STA SndVolEnvLoopCount,X    ; 8831
    STA SndVolEnvLoopStep,X     ; 8834
    INC SndVolEnvStep,X         ; 8837
    INC SndVolEnvStep,X         ; 883A
    JMP B140_87AD               ; 883D
B140_8840:
    LDA SndVolEnvLoopStep,X     ; 8840
    STA SndVolEnvStep,X         ; 8843
    JMP B140_87AD               ; 8846
B140_8849:
; data region $280849-$28085C (code): sound driver code, reached from the jump tables at $9321, $9329, $9335, $8F47 or from decoded driver code by branches and calls
    DEC SndVolEnvStep,X         ; 8849
    BMI B140_8897               ; 884C
    DEC SndChanVolume,X         ; 884E
    BMI B140_8859               ; 8851
    LDA SndChanVolume,X         ; 8853
    JMP SetChannelVolume        ; 8856
B140_8859:
    INC SndChanVolume,X         ; 8859
    RTS                         ; 885C
B140_885D:
    LDA SndChanFlags,X          ; 885D
    AND #$02                    ; 8860
    BNE B140_88AE               ; 8862
CheckNoteRelease:
; when the note time $0E93,X drops below the release point $0F33,X, sets $0EA5 bits 1-2 and may set a release volume
    LDA SndChanFlags,X          ; 8864
    AND #$06                    ; 8867
    CMP #$06                    ; 8869
    BEQ B140_88A1               ; 886B
    LDA SndNoteTimer,X          ; 886D
    CMP SndReleaseTime,X        ; 8870
    BCS B140_88A1               ; 8873
    LDA SndChanFlags,X          ; 8875
    ORA #$06                    ; 8878
    STA SndChanFlags,X          ; 887A
    LDA SndAltDuty,X            ; 887D
    AND #$0C                    ; 8880
    BNE B140_88A2               ; 8882
    JMP SelectReleaseVolumeFlags; 8884
SelectReleaseVolumeFlags:
; at the release: sets $0F04 bit 5 if bit 1 of $0F4B is set
    LDA SndAltDuty,X            ; 8887
    AND #$02                    ; 888A
    BEQ B140_8896               ; 888C
    LDA SndChanMode,X           ; 888E
    ORA #$20                    ; 8891
    STA SndChanMode,X           ; 8893
B140_8896:
    RTS                         ; 8896
B140_8897:
    LDA SndChanFlags,X          ; 8897
    ORA #$04                    ; 889A
    AND #$FD                    ; 889C
    STA SndChanFlags,X          ; 889E
B140_88A1:
    RTS                         ; 88A1
B140_88A2:
    LSR A                       ; 88A2
    LSR A                       ; 88A3
    STA SndPtr                  ; 88A4
    JSR SelectReleaseVolumeFlags; 88A6
    LDA SndPtr                  ; 88A9
    JMP SetChannelVolume        ; 88AB
B140_88AE:
    LDA SndEchoMode,X           ; 88AE
    BMI B140_88DD               ; 88B1
    STY SndPtr                  ; 88B3
    LDA SndEchoMode,X           ; 88B5
    AND #$0F                    ; 88B8
    STA SndScratch              ; 88BA
    LDA SndPeriodHistIndex,X    ; 88BC
    SEC                         ; 88BF
    SBC #$01                    ; 88C0
    AND #$03                    ; 88C2
    SEC                         ; 88C4
    SBC SndScratch              ; 88C5
    AND #$03                    ; 88C7
    CPX #$01                    ; 88C9
    BNE B140_88CF               ; 88CB
    ORA #$04                    ; 88CD
B140_88CF:
    TAY                         ; 88CF
    LDA SndPeriodHistLo,Y       ; 88D0
    STA SndPeriod               ; 88D3
    LDA SndPeriodHistHi,Y       ; 88D5
    STA SndPeriod+1             ; 88D8
    JSR WritePeriodRegisters    ; 88DA
B140_88DD:
    LDA SndAltDuty,X            ; 88DD
    AND #$0C                    ; 88E0
    BNE B140_88A1               ; 88E2
    LDA SndVolEnvelope,X        ; 88E4
    BMI B140_890E               ; 88E7
    LDA SndVolEnvStep,X         ; 88E9
    BMI B140_890E               ; 88EC
    DEC SndFadeTimer,X          ; 88EE
    BEQ B140_88F6               ; 88F1
    JMP StartVolumeEnvelope     ; 88F3
B140_88F6:
    INC SndVolumeDrop,X         ; 88F6
    LDA SndVolumeDrop,X         ; 88F9
    CMP #$10                    ; 88FC
    BCC B140_8905               ; 88FE
    LDA #$0F                    ; 8900
    STA SndVolumeDrop,X         ; 8902
B140_8905:
    LDA SndFadeRate,X           ; 8905
    STA SndFadeTimer,X          ; 8908
    JMP StartVolumeEnvelope     ; 890B
B140_890E:
    DEC SndFadeTimer,X          ; 890E
    BNE B140_88A1               ; 8911
    LDA SndFadeRate,X           ; 8913
    STA SndFadeTimer,X          ; 8916
    DEC SndChanVolume,X         ; 8919
    BMI B140_8927               ; 891C
    LDA #$01                    ; 891E
    CMP SndChanVolume,X         ; 8920
    BEQ B140_8927               ; 8923
    BCS B140_892D               ; 8925
B140_8927:
    LDA SndChanVolume,X         ; 8927
    JMP WriteChannelVolume      ; 892A
B140_892D:
    INC SndChanVolume,X         ; 892D
    RTS                         ; 8930
StepPitchEnvelope:
; pitch-envelope table $9399 (index $0F43,X, position $0F45,X): step * $0F41,X added to or taken from the base period; $FB-$FF loop/end codes
    LDA SndPitchEnvelope,X      ; 8931
    ASL A                       ; 8934
    TAY                         ; 8935
    LDA B140_9399,Y             ; 8936
    STA SndPtr                  ; 8939
    INY                         ; 893B
    LDA B140_9399,Y             ; 893C
    STA SndPtr+1                ; 893F
    LDA SndPitchEnvStep,X       ; 8941
    TAY                         ; 8944
    LDA (SndPtr),Y              ; 8945
    CMP #$FB                    ; 8947
    BCS B140_89BD               ; 8949
    CMP #$10                    ; 894B
    BCC B140_8956               ; 894D
    LSR A                       ; 894F
    LSR A                       ; 8950
    LSR A                       ; 8951
    LSR A                       ; 8952
    STA SndPitchEnvDelay,X      ; 8953
B140_8956:
    INC SndPitchEnvStep,X       ; 8956
    LDA (SndPtr),Y              ; 8959
    AND #$0F                    ; 895B
    STA SndPtr                  ; 895D
    CMP #$08                    ; 895F
    BCS B140_896A               ; 8961
    JSR ScalePitchStep          ; 8963
    JSR AddToBasePeriod         ; 8966
    RTS                         ; 8969
B140_896A:
    LDA #$10                    ; 896A
    SEC                         ; 896C
    SBC SndPtr                  ; 896D
    STA SndPtr                  ; 896F
    JSR ScalePitchStep          ; 8971
    JSR SubtractFromBasePeriod  ; 8974
    RTS                         ; 8977
ScalePitchStep:
; $94 = $94 * $0F41,X by repeated addition
    LDA SndPitchEnvScale,X      ; 8978
    TAX                         ; 897B
    LDA SndPtr                  ; 897C
B140_897E:
    DEX                         ; 897E
    BEQ B140_8987               ; 897F
    CLC                         ; 8981
    ADC SndPtr                  ; 8982
    JMP B140_897E               ; 8984
B140_8987:
    LDX SndCurChannel           ; 8987
    STA SndPtr                  ; 898A
    RTS                         ; 898C
AddToBasePeriod:
; $9E/$9F = base period $0F23/$0F26,X + A
    CLC                         ; 898D
    ADC SndNotePeriodLo,X       ; 898E
    STA SndPeriod               ; 8991
    BCC B140_899D               ; 8993
    LDA SndNotePeriodHi,X       ; 8995
    STA SndPeriod+1             ; 8998
    INC SndPeriod+1             ; 899A
    RTS                         ; 899C
B140_899D:
    LDA SndNotePeriodHi,X       ; 899D
    STA SndPeriod+1             ; 89A0
    RTS                         ; 89A2
SubtractFromBasePeriod:
; $9E/$9F = base period $0F23/$0F26,X - $94
    LDA SndNotePeriodLo,X       ; 89A3
    SEC                         ; 89A6
    SBC SndPtr                  ; 89A7
    BCS B140_89B5               ; 89A9
    STA SndPeriod               ; 89AB
    LDA SndNotePeriodHi,X       ; 89AD
    STA SndPeriod+1             ; 89B0
    DEC SndPeriod+1             ; 89B2
    RTS                         ; 89B4
B140_89B5:
    STA SndPeriod               ; 89B5
    LDA SndNotePeriodHi,X       ; 89B7
    STA SndPeriod+1             ; 89BA
    RTS                         ; 89BC
B140_89BD:
    CMP #$FE                    ; 89BD
    BEQ B140_89CF               ; 89BF
    BCS B140_89F4               ; 89C1
    INC SndPitchEnvStep,X       ; 89C3
    LDA SndPitchEnvStep,X       ; 89C6
    STA SndPitchEnvLoopStep,X   ; 89C9
    JMP StepPitchEnvelope       ; 89CC
B140_89CF:
    INY                         ; 89CF
    INC SndPitchEnvLoopCount,X  ; 89D0
    LDA (SndPtr),Y              ; 89D3
    CMP SndPitchEnvLoopCount,X  ; 89D5
    BNE B140_89EB               ; 89D8
    LDA #$00                    ; 89DA
    STA SndPitchEnvLoopCount,X  ; 89DC
    STA SndPitchEnvLoopStep,X   ; 89DF
    INC SndPitchEnvStep,X       ; 89E2
    INC SndPitchEnvStep,X       ; 89E5
    JMP StepPitchEnvelope       ; 89E8
B140_89EB:
    LDA SndPitchEnvLoopStep,X   ; 89EB
    STA SndPitchEnvStep,X       ; 89EE
    JMP StepPitchEnvelope       ; 89F1
B140_89F4:
    LDA #$FF                    ; 89F4
    STA SndPitchEnvDelay,X      ; 89F6
    RTS                         ; 89F9
RunSoundStream:
; sound driver: bit 0 of the channel flags (in A) picks ParseCommandsFormat1 or ParseCommandsFormat0 for the data at ($F0),Y (same code as RunSoundStream in the menu and other games); Smart Monkey bank 0EC $84A6
    LSR A                       ; 89FA
    BCC ParseCommandsFormat0    ; 89FB
    JMP ParseCommandsFormat1    ; 89FD
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a four-word pointer table, other bytes are notes (StartNote); the noise channel has its own $Dx/$Ex/$Fx decoding (same code as ParseCommandsFormat0 in other games); Smart Monkey bank 0EC $84AC
    LDA SndCurChannel           ; 8A00
    CMP #$03                    ; 8A03
    BEQ B140_8A2D               ; 8A05
    LDA (SndStreamPtr),Y        ; 8A07
    AND #$F0                    ; 8A09
    CMP #$C0                    ; 8A0B
    BCS B140_8A12               ; 8A0D
    JMP StartNote               ; 8A0F
B140_8A12:
    AND #$30                    ; 8A12
    LSR A                       ; 8A14
    LSR A                       ; 8A15
    LSR A                       ; 8A16
    TAX                         ; 8A17
    LDA B140_9335,X             ; 8A18
    STA SndPtr                  ; 8A1B
    INX                         ; 8A1D
    LDA B140_9335,X             ; 8A1E
    STA SndPtr+1                ; 8A21
    LDX SndCurChannel           ; 8A23
    LDA (SndStreamPtr),Y        ; 8A26
    AND #$0F                    ; 8A28
    JMP (SndPtr)                ; 8A2A
B140_8A2D:
    LDA (SndStreamPtr),Y        ; 8A2D
    AND #$F0                    ; 8A2F
    CMP #$F0                    ; 8A31
    BNE B140_8A43               ; 8A33
    LDA (SndStreamPtr),Y        ; 8A35
    AND #$0F                    ; 8A37
    CMP #$0B                    ; 8A39
    BCS B140_8A40               ; 8A3B
    JMP SetNoteLengthFromStream ; 8A3D
B140_8A40:
    JMP RunStreamControl        ; 8A40
B140_8A43:
    CMP #$E0                    ; 8A43
    BEQ B140_8A89               ; 8A45
    CMP #$D0                    ; 8A47
    BEQ B140_8A4E               ; 8A49
    JMP SetNoteLengthFromStream ; 8A4B
B140_8A4E:
    LDA (SndStreamPtr),Y        ; 8A4E
    AND #$0F                    ; 8A50
    STA SndChanTempo,X          ; 8A52
    LDA SndChanFlags,X          ; 8A55
    AND #$7F                    ; 8A58
    STA SndChanFlags,X          ; 8A5A
    INY                         ; 8A5D
    JMP B140_8A2D               ; 8A5E
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA (SndStreamPtr),Y        ; 8A61
    LSR A                       ; 8A63
    LSR A                       ; 8A64
    LSR A                       ; 8A65
    LSR A                       ; 8A66
    CMP #$0F                    ; 8A67
    BNE B140_8A71               ; 8A69
    LDA #$0F                    ; 8A6B
    STA SND_CHN                 ; 8A6D
    RTS                         ; 8A70
B140_8A71:
    CMP #$0C                    ; 8A71
    BNE B140_8A76               ; 8A73
    RTS                         ; 8A75
B140_8A76:
    TAX                         ; 8A76
    LDA SndChanFlags+3          ; 8A77
    BMI B140_8AB4               ; 8A7A
    LDA B140_930F,X             ; 8A7C
    LDX SndCurChannel           ; 8A7F
    CMP #$37                    ; 8A82
    BCS PlayDmcSample           ; 8A84
    JMP PlayDrumSound           ; 8A86
B140_8A89:
    LDA SndChanFlags,X          ; 8A89
    ORA #$80                    ; 8A8C
    STA SndChanFlags,X          ; 8A8E
    LDA (SndStreamPtr),Y        ; 8A91
    AND #$0F                    ; 8A93
    CMP #$04                    ; 8A95
    BNE B140_8AA2               ; 8A97
    LDA #$03                    ; 8A99
    STA SndDrumKitOffset        ; 8A9B
B140_8A9E:
    INY                         ; 8A9E
    JMP B140_8A2D               ; 8A9F
B140_8AA2:
    CMP #$03                    ; 8AA2
    BNE B140_8AAB               ; 8AA4
    LDA #$0F                    ; 8AA6
    STA SndDrumKitOffset        ; 8AA8
B140_8AAB:
    BNE B140_8A9E               ; 8AAB
    LDA #$1B                    ; 8AAD
    STA SndDrumKitOffset        ; 8AAF
    BNE B140_8A9E               ; 8AB2
B140_8AB4:
    TXA                         ; 8AB4
    CLC                         ; 8AB5
    ADC SndDrumKitOffset        ; 8AB6
    BNE B140_8AC4               ; 8AB9
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 8ABB
    SBC #$35                    ; 8ABC
    STA SndCurSound             ; 8ABE
    LDA SndCurSound             ; 8AC1
B140_8AC4:
    ASL A                       ; 8AC4
    ASL A                       ; 8AC5
    TAX                         ; 8AC6
    LDA #$0F                    ; 8AC7
    STA SND_CHN                 ; 8AC9
    LDA B140_9563,X             ; 8ACC
    STA DMC_FREQ                ; 8ACF
    LDA B140_9564,X             ; 8AD2
    STA DMC_RAW                 ; 8AD5
    LDA B140_9565,X             ; 8AD8
    STA DMC_START               ; 8ADB
    LDA B140_9566,X             ; 8ADE
    STA DMC_LEN                 ; 8AE1
    LDA #$1F                    ; 8AE4
    STA SND_CHN                 ; 8AE6
    LDX #$03                    ; 8AE9
    RTS                         ; 8AEB
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA note lengths, $FB-$FF flow commands (RunStreamControl), high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games); Smart Monkey bank 0EC $8598
    LDA (SndStreamPtr),Y        ; 8AEC
    CMP #$E6                    ; 8AEE
    BCS B140_8AF5               ; 8AF0
    JMP B140_8B0A               ; 8AF2
B140_8AF5:
    CMP #$F0                    ; 8AF5
    BCC B140_8B06               ; 8AF7
    AND #$0F                    ; 8AF9
    CMP #$0B                    ; 8AFB
    BCC B140_8B02               ; 8AFD
    JMP RunStreamControl        ; 8AFF
B140_8B02:
    LDA (SndStreamPtr),Y        ; 8B02
    BNE B140_8B0A               ; 8B04
B140_8B06:
    CPX #$05                    ; 8B06
    BEQ B140_8B0A               ; 8B08
B140_8B0A:
    AND #$F0                    ; 8B0A
    CMP #$00                    ; 8B0C
    BNE B140_8B83               ; 8B0E
    LDA (SndStreamPtr),Y        ; 8B10
    AND #$0F                    ; 8B12
    BNE B140_8B19               ; 8B14
    JMP B140_8B83               ; 8B16
B140_8B19:
    STA SndChanTempo,X          ; 8B19
    LDA SndChanFlags,X          ; 8B1C
    AND #$F9                    ; 8B1F
    STA SndChanFlags,X          ; 8B21
    INY                         ; 8B24
    LDA (SndStreamPtr),Y        ; 8B25
    CPX #$02                    ; 8B27
    BEQ B140_8B71               ; 8B29
    CPX #$05                    ; 8B2B
    BNE B140_8B37               ; 8B2D
    LDA #$30                    ; 8B2F
    STA SndChanDuty,X           ; 8B31
    JMP B140_8B7B               ; 8B34
B140_8B37:
    STA SndChanDuty,X           ; 8B37
    INY                         ; 8B3A
    LDA (SndStreamPtr),Y        ; 8B3B
    CMP #$88                    ; 8B3D
    BEQ B140_8B64               ; 8B3F
    LDA SndChanFlags,X          ; 8B41
    ORA #$80                    ; 8B44
    STA SndChanFlags,X          ; 8B46
    LDA (SndStreamPtr),Y        ; 8B49
B140_8B4B:
    CPX #$04                    ; 8B4B
    BNE B140_8B52               ; 8B4D
    STA SndSweepCh4             ; 8B4F
B140_8B52:
    JSR GetChannelApuOffset     ; 8B52
    BCS B140_8B5D               ; 8B55
    STA SQ1_SWEEP,X             ; 8B57
    JSR SoundDelay              ; 8B5A
B140_8B5D:
    LDX SndCurChannel           ; 8B5D
    INY                         ; 8B60
B140_8B61:
    JMP ParseCommandsFormat1    ; 8B61
B140_8B64:
    LDA SndChanFlags,X          ; 8B64
    AND #$7F                    ; 8B67
    STA SndChanFlags,X          ; 8B69
    LDA #$7F                    ; 8B6C
    JMP B140_8B4B               ; 8B6E
B140_8B71:
    STA TRI_LINEAR              ; 8B71
    JSR SoundDelay              ; 8B74
    INY                         ; 8B77
    JMP ParseCommandsFormat1    ; 8B78
B140_8B7B:
    CMP #$00                    ; 8B7B
    BNE B140_8B61               ; 8B7D
    INY                         ; 8B7F
    JMP ParseCommandsFormat1    ; 8B80
B140_8B83:
    CPX #$05                    ; 8B83
    BNE B140_8B8E               ; 8B85
    LDA (SndStreamPtr),Y        ; 8B87
    CMP #$10                    ; 8B89
    BNE B140_8B8E               ; 8B8B
    INY                         ; 8B8D
B140_8B8E:
    LDA SndChanTempo,X          ; 8B8E
    STA SndNoteTimer,X          ; 8B91
    LDA (SndStreamPtr),Y        ; 8B94
    CPX #$02                    ; 8B96
    BEQ B140_8BBD               ; 8B98
    LSR A                       ; 8B9A
    LSR A                       ; 8B9B
    LSR A                       ; 8B9C
    LSR A                       ; 8B9D
    STA SndNoteLevel,X          ; 8B9E
    CPX #$05                    ; 8BA1
    BEQ B140_8BAF               ; 8BA3
    LDA SndChanDuty,X           ; 8BA5
    AND #$10                    ; 8BA8
    BEQ B140_8BD9               ; 8BAA
    LDA SndNoteLevel,X          ; 8BAC
B140_8BAF:
    ORA SndChanDuty,X           ; 8BAF
B140_8BB2:
    JSR GetChannelApuOffset     ; 8BB2
    BCS B140_8BBD               ; 8BB5
    STA SQ1_VOL,X               ; 8BB7
    JSR SoundDelay              ; 8BBA
B140_8BBD:
    LDX SndCurChannel           ; 8BBD
    LDA (SndStreamPtr),Y        ; 8BC0
    AND #$0F                    ; 8BC2
    CPX #$05                    ; 8BC4
    BEQ B140_8BD1               ; 8BC6
    STA SndPeriod+1             ; 8BC8
    LDA (SndStreamPtr),Y        ; 8BCA
    BEQ B140_8BD1               ; 8BCC
    INY                         ; 8BCE
    LDA (SndStreamPtr),Y        ; 8BCF
B140_8BD1:
    STA SndPeriod               ; 8BD1
    JSR WriteChannelPeriod      ; 8BD3
    JMP SaveChannelReadPointer  ; 8BD6
B140_8BD9:
    LDA SndChanDuty,X           ; 8BD9
    JMP B140_8BB2               ; 8BDC
B140_8BDF:
    LDA (SndStreamPtr),Y        ; 8BDF
    AND #$0F                    ; 8BE1
    TAX                         ; 8BE3
    INX                         ; 8BE4
    LDA #$00                    ; 8BE5
    STA SndTriangleTick         ; 8BE7
    LDA SndNoteLevel+2          ; 8BEA
    STA SndPtr                  ; 8BED
    BEQ B140_8C08               ; 8BEF
    CMP #$80                    ; 8BF1
    BCS B140_8C1F               ; 8BF3
    INC SndPtr                  ; 8BF5
    LDA SndPtr                  ; 8BF7
B140_8BF9:
    DEX                         ; 8BF9
    BEQ B140_8C04               ; 8BFA
    CLC                         ; 8BFC
    ADC SndPtr                  ; 8BFD
    BCS B140_8C08               ; 8BFF
    JMP B140_8BF9               ; 8C01
B140_8C04:
    CMP #$80                    ; 8C04
    BCC B140_8C0A               ; 8C06
B140_8C08:
    LDA #$90                    ; 8C08
B140_8C0A:
    STA TRI_LINEAR              ; 8C0A
    JSR SoundDelay              ; 8C0D
    STA SndTriLinear            ; 8C10
    LDX SndCurChannel           ; 8C13
    LDA SndChanMode,X           ; 8C16
    BPL B140_8C1C               ; 8C19
    RTS                         ; 8C1B
B140_8C1C:
    JMP B140_8CBD               ; 8C1C
B140_8C1F:
    SEC                         ; 8C1F
    SBC #$80                    ; 8C20
    JMP B140_8C0A               ; 8C22
B140_8C25:
    LDA #$01                    ; 8C25
    STA SndVolEnvDelay,X        ; 8C27
    LDA SndNoteLevel,X          ; 8C2A
    JSR SetChannelVolume        ; 8C2D
    LDA SndVolEnvelope,X        ; 8C30
    AND #$0F                    ; 8C33
    STA SndVolEnvStep,X         ; 8C35
    LDA SndChanFlags,X          ; 8C38
    AND #$BB                    ; 8C3B
    ORA #$02                    ; 8C3D
    STA SndChanFlags,X          ; 8C3F
    LDA SndChanMode,X           ; 8C42
    AND #$DF                    ; 8C45
    STA SndChanMode,X           ; 8C47
    JMP B140_8CBD               ; 8C4A
SelectNoteVolumeFlags:
; at a note start: channel flag $0F04 bit 5 (WriteChannelVolume then takes the high nibble of $0F4B instead of $0EF9) = bit 0 of $0F4B
    LDA SndChanMode,X           ; 8C4D
    AND #$DF                    ; 8C50
    STA SndChanMode,X           ; 8C52
    LDA SndAltDuty,X            ; 8C55
    LSR A                       ; 8C58
    BCC B140_8C63               ; 8C59
    LDA SndChanMode,X           ; 8C5B
    ORA #$20                    ; 8C5E
    STA SndChanMode,X           ; 8C60
B140_8C63:
    RTS                         ; 8C63
B140_8C64:
    AND #$7F                    ; 8C64
    STA SndScratch              ; 8C66
    TXA                         ; 8C68
    SEC                         ; 8C69
    SBC SndScratch              ; 8C6A
    BCS B140_8CD6               ; 8C6C
    SEC                         ; 8C6E
    SBC #$E8                    ; 8C6F
    TAX                         ; 8C71
    LDA B140_933D,X             ; 8C72
    STA SndPeriod               ; 8C75
    INX                         ; 8C77
    LDA B140_933D,X             ; 8C78
    STA SndPeriod+1             ; 8C7B
    JMP B140_8CE2               ; 8C7D
StartNote:
; sound driver: note byte: SetNoteLengthFromStream; the triangle channel (2) goes to its own path, else SelectNoteVolumeFlags and the envelopes restart; then the period (same code as StartNote in other games); Smart Monkey bank 0EC $872C
    JSR SetNoteLengthFromStream ; 8C80
    CPX #$02                    ; 8C83
    BNE B140_8C8A               ; 8C85
    JMP B140_8BDF               ; 8C87
B140_8C8A:
    JSR SelectNoteVolumeFlags   ; 8C8A
    LDA SndVolEnvelope,X        ; 8C8D
    BMI B140_8C25               ; 8C90
    LDA #$00                    ; 8C92
    STA SndVolumeDrop,X         ; 8C94
    STA SndVolEnvStep,X         ; 8C97
    STA SndVolEnvLoopStep,X     ; 8C9A
    STA SndVolEnvLoopCount,X    ; 8C9D
    STA SndVolEnvDelay,X        ; 8CA0
    INC SndVolEnvDelay,X        ; 8CA3
    STY SndScratch              ; 8CA6
    JSR StartVolumeEnvelope     ; 8CA8
    LDY SndScratch              ; 8CAB
    LDA SndChanFlags,X          ; 8CAD
    AND #$B9                    ; 8CB0
    STA SndChanFlags,X          ; 8CB2
    LDA SndChanMode,X           ; 8CB5
    AND #$DF                    ; 8CB8
    STA SndChanMode,X           ; 8CBA
B140_8CBD:
    LDA (SndStreamPtr),Y        ; 8CBD
    AND #$F0                    ; 8CBF
    LSR A                       ; 8CC1
    LSR A                       ; 8CC2
    LSR A                       ; 8CC3
    TAX                         ; 8CC4
    TYA                         ; 8CC5
    PHA                         ; 8CC6
    LDY SndCurChannel           ; 8CC7
    LDA SndTranspose,Y          ; 8CCA
    BEQ B140_8CD7               ; 8CCD
    BMI B140_8C64               ; 8CCF
    TXA                         ; 8CD1
    CLC                         ; 8CD2
    ADC SndTranspose,Y          ; 8CD3
B140_8CD6:
    TAX                         ; 8CD6
B140_8CD7:
    LDA B140_9355,X             ; 8CD7
    STA SndPeriod               ; 8CDA
    INX                         ; 8CDC
    LDA B140_9355,X             ; 8CDD
    STA SndPeriod+1             ; 8CE0
B140_8CE2:
    PLA                         ; 8CE2
    TAY                         ; 8CE3
    LDX SndCurChannel           ; 8CE4
    LDA SndOctave,X             ; 8CE7
    TAX                         ; 8CEA
B140_8CEB:
    CPX #$05                    ; 8CEB
    BEQ B140_8CF6               ; 8CED
    LSR SndPeriod+1             ; 8CEF
    ROR SndPeriod               ; 8CF1
    INX                         ; 8CF3
    BNE B140_8CEB               ; 8CF4
B140_8CF6:
    LDX SndCurChannel           ; 8CF6
    LDA SndPeriod               ; 8CF9
    STA SndNotePeriodLo,X       ; 8CFB
    LDA SndPeriod+1             ; 8CFE
    STA SndNotePeriodHi,X       ; 8D00
    CPX #$02                    ; 8D03
    BEQ B140_8D22               ; 8D05
    LDA SndEchoMode,X           ; 8D07
    BMI B140_8D0F               ; 8D0A
    JSR RecordPeriodHistory     ; 8D0C
B140_8D0F:
    LDA SndChanMode,X           ; 8D0F
    AND #$10                    ; 8D12
    BEQ B140_8D22               ; 8D14
    LDA SndPitchEnvDelaySet,X   ; 8D16
    BNE B140_8D22               ; 8D19
    TYA                         ; 8D1B
    PHA                         ; 8D1C
    JSR StepPitchEnvelope       ; 8D1D
    PLA                         ; 8D20
    TAY                         ; 8D21
B140_8D22:
    JSR WriteChannelPeriod      ; 8D22
    JMP SaveChannelReadPointer  ; 8D25
WriteChannelPeriod:
; ApplyPeriodOffset, then period $9F (with length bit $08, only on a change) and $9E to SQ1_HI/LO of the channel
    CPX #$05                    ; 8D28
    BEQ WritePeriodRegisters    ; 8D2A
    JSR ApplyPeriodOffset       ; 8D2C
    CPX #$02                    ; 8D2F
    BEQ WritePeriodRegisters    ; 8D31
    LDA SndChanMode,X           ; 8D33
    AND #$10                    ; 8D36
    BEQ B140_8D42               ; 8D38
    LDA SndPitchEnvDelay,X      ; 8D3A
    CMP #$FF                    ; 8D3D
    BNE B140_8D42               ; 8D3F
    RTS                         ; 8D41
B140_8D42:
    LDA SndPeriod+1             ; 8D42
    CMP SndPeriodHiLast,X       ; 8D44
    BNE B140_8D5B               ; 8D47
    LDA SndChanFlags,X          ; 8D49
    AND #$81                    ; 8D4C
    CMP #$81                    ; 8D4E
    BEQ WritePeriodRegisters    ; 8D50
    LDA SndChanDuty,X           ; 8D52
    AND #$10                    ; 8D55
    BNE B140_8D6B               ; 8D57
WritePeriodRegisters:
; entry inside WriteChannelPeriod that skips the change test: $9F (| $08) to SQ1_HI, $9E to SQ1_LO of the channel; used to replay a period from the history ring
    LDA SndPeriod+1             ; 8D59
B140_8D5B:
    STA SndPeriodHiLast,X       ; 8D5B
    ORA #$08                    ; 8D5E
    JSR GetChannelApuOffset     ; 8D60
    BCS B140_8D6B               ; 8D63
    STA SQ1_HI,X                ; 8D65
    JSR SoundDelay              ; 8D68
B140_8D6B:
    LDA SndPeriod               ; 8D6B
    LDX SndCurChannel           ; 8D6D
    CPX #$02                    ; 8D70
    BCS B140_8D77               ; 8D72
    STA SndPeriodLoLast,X       ; 8D74
B140_8D77:
    JSR GetChannelApuOffset     ; 8D77
    BCS B140_8D82               ; 8D7A
    STA SQ1_LO,X                ; 8D7C
    JSR SoundDelay              ; 8D7F
B140_8D82:
    LDX SndCurChannel           ; 8D82
    RTS                         ; 8D85
RecordPeriodHistory:
; stores the period $9E/$9F in the channel's 4-entry ring $0F53/$0F5B (index $0F4F,X, channel 1 at +4; all four when $0F4D,X bit 6 is set, which it clears), index + 1 mod 4
    STY SndPtr                  ; 8D86
    LDA SndPeriodHistIndex,X    ; 8D88
    CPX #$01                    ; 8D8B
    BNE B140_8D91               ; 8D8D
    ORA #$04                    ; 8D8F
B140_8D91:
    TAY                         ; 8D91
    LDA SndPeriod+1             ; 8D92
    STA SndPeriodHistHi,Y       ; 8D94
    LDA SndPeriod               ; 8D97
    STA SndPeriodHistLo,Y       ; 8D99
    LDA SndEchoMode,X           ; 8D9C
    AND #$40                    ; 8D9F
    BEQ B140_8DBE               ; 8DA1
    LDA SndEchoMode,X           ; 8DA3
    AND #$BF                    ; 8DA6
    STA SndEchoMode,X           ; 8DA8
    LDA #$03                    ; 8DAB
    STA SndScratch              ; 8DAD
B140_8DAF:
    INY                         ; 8DAF
    LDA SndPeriod+1             ; 8DB0
    STA SndPeriodHistHi,Y       ; 8DB2
    LDA SndPeriod               ; 8DB5
    STA SndPeriodHistLo,Y       ; 8DB7
    DEC SndScratch              ; 8DBA
    BNE B140_8DAF               ; 8DBC
B140_8DBE:
    LDY SndPtr                  ; 8DBE
    INC SndPeriodHistIndex,X    ; 8DC0
    LDA SndPeriodHistIndex,X    ; 8DC3
    AND #$03                    ; 8DC6
    STA SndPeriodHistIndex,X    ; 8DC8
    RTS                         ; 8DCB
ApplyPeriodOffset:
; period $9E/$9F plus ($0F18,X & $7F) when bit 7 is set, minus $0F18,X when it is clear
    LDA SndPeriodOffset,X       ; 8DCC
    STA SndPtr                  ; 8DCF
    BEQ B140_8DE4               ; 8DD1
    BPL B140_8DE5               ; 8DD3
    AND #$7F                    ; 8DD5
    STA SndPtr                  ; 8DD7
    LDA SndPeriod               ; 8DD9
    CLC                         ; 8DDB
    ADC SndPtr                  ; 8DDC
    STA SndPeriod               ; 8DDE
    BCC B140_8DE4               ; 8DE0
    INC SndPeriod+1             ; 8DE2
B140_8DE4:
    RTS                         ; 8DE4
B140_8DE5:
    LDA SndPeriod               ; 8DE5
    SEC                         ; 8DE7
    SBC SndPtr                  ; 8DE8
    STA SndPeriod               ; 8DEA
    BCS B140_8DF0               ; 8DEC
    DEC SndPeriod+1             ; 8DEE
B140_8DF0:
    RTS                         ; 8DF0
B140_8DF1:
    JSR SaveChannelReadPointer  ; 8DF1
    DEY                         ; 8DF4
    JMP PlayDrumNote            ; 8DF5
SetNoteLengthFromStream:
; low nibble of the stream byte ($92),Y, then SetNoteLength
    LDA (SndStreamPtr),Y        ; 8DF8
    AND #$0F                    ; 8DFA
SetNoteLength:
; note time $0E93,X = tempo $0E9F,X * (A + 1); release point $0F33,X by ScaleNoteLength
    STA SndPtr                  ; 8DFC
    BEQ B140_8E0D               ; 8DFE
    LDA SndChanTempo,X          ; 8E00
B140_8E03:
    CLC                         ; 8E03
    ADC SndChanTempo,X          ; 8E04
    DEC SndPtr                  ; 8E07
    BNE B140_8E03               ; 8E09
    BEQ B140_8E10               ; 8E0B
B140_8E0D:
    LDA SndChanTempo,X          ; 8E0D
B140_8E10:
    STA SndNoteTimer,X          ; 8E10
    CPX #$02                    ; 8E13
    BCS B140_8E32               ; 8E15
    LDA SndChanMode,X           ; 8E17
    AND #$10                    ; 8E1A
    BEQ B140_8E32               ; 8E1C
    LDA SndPitchEnvDelaySet,X   ; 8E1E
    STA SndPitchEnvDelay,X      ; 8E21
    INC SndPitchEnvDelay,X      ; 8E24
    LDA #$00                    ; 8E27
    STA SndPitchEnvStep,X       ; 8E29
    STA SndPitchEnvLoopCount,X  ; 8E2C
    STA SndPitchEnvLoopStep,X   ; 8E2F
B140_8E32:
    CPX #$02                    ; 8E32
    BEQ B140_8E48               ; 8E34
    CPX #$03                    ; 8E36
    BEQ B140_8DF1               ; 8E38
    LDA SndReleaseFraction,X    ; 8E3A
    JSR ScaleNoteLength         ; 8E3D
    STA SndReleaseTime,X        ; 8E40
    LDA #$01                    ; 8E43
    STA SndFadeTimer,X          ; 8E45
B140_8E48:
    RTS                         ; 8E48
ScaleNoteLength:
; note time $0E93,X * (A & $0F) / 16
    AND #$0F                    ; 8E49
    STA SndPtr                  ; 8E4B
    LDA #$00                    ; 8E4D
    STA SndScratch              ; 8E4F
    STA SndScratch+1            ; 8E51
B140_8E53:
    DEC SndPtr                  ; 8E53
    BMI B140_8E65               ; 8E55
    CLC                         ; 8E57
    LDA SndNoteTimer,X          ; 8E58
    ADC SndScratch              ; 8E5B
    STA SndScratch              ; 8E5D
    BCC B140_8E53               ; 8E5F
    INC SndScratch+1            ; 8E61
    BNE B140_8E53               ; 8E63
B140_8E65:
    ASL A                       ; 8E65
    ROL SndScratch+1            ; 8E66
    ASL A                       ; 8E68
    ROL SndScratch+1            ; 8E69
    ASL A                       ; 8E6B
    ROL SndScratch+1            ; 8E6C
    ASL A                       ; 8E6E
    ROL SndScratch+1            ; 8E6F
    LDA SndScratch+1            ; 8E71
    RTS                         ; 8E73
GetChannelApuOffset:
; X = APU register offset of channel X (0,4,8,C,0,C); carry set for channel 0 while channel 4 plays
    PHA                         ; 8E74
    CPX #$00                    ; 8E75
    BEQ B140_8E80               ; 8E77
B140_8E79:
    CLC                         ; 8E79
B140_8E7A:
    LDA B140_931B,X             ; 8E7A
    TAX                         ; 8E7D
    PLA                         ; 8E7E
    RTS                         ; 8E7F
B140_8E80:
    LDA SndChanSound+4          ; 8E80
    BEQ B140_8E79               ; 8E83
    SEC                         ; 8E85
    BNE B140_8E7A               ; 8E86
B140_8E88:
    JSR SetNoteLength           ; 8E88
    LDA #$00                    ; 8E8B
    CPX #$02                    ; 8E8D
    BNE B140_8E97               ; 8E8F
    JSR SilenceTriangle         ; 8E91
    JMP B140_8EA4               ; 8E94
B140_8E97:
    LDA #$30                    ; 8E97
    JSR GetChannelApuOffset     ; 8E99
    BCS B140_8EA4               ; 8E9C
    STA SQ1_VOL,X               ; 8E9E
    JSR SoundDelay              ; 8EA1
B140_8EA4:
    LDX SndCurChannel           ; 8EA4
    LDA SndChanFlags,X          ; 8EA7
    ORA #$40                    ; 8EAA
    STA SndChanFlags,X          ; 8EAC
    JMP SaveChannelReadPointer  ; 8EAF
B140_8EB2:
    STA SndChanTempo,X          ; 8EB2
    INY                         ; 8EB5
    LDA (SndStreamPtr),Y        ; 8EB6
    CPX #$02                    ; 8EB8
    BEQ B140_8F11               ; 8EBA
    AND #$F0                    ; 8EBC
    STA SndChanDuty,X           ; 8EBE
    LDA (SndStreamPtr),Y        ; 8EC1
    AND #$0F                    ; 8EC3
    STA SndNoteLevel,X          ; 8EC5
    INY                         ; 8EC8
    LDA (SndStreamPtr),Y        ; 8EC9
    AND #$40                    ; 8ECB
    BNE B140_8ED4               ; 8ECD
    LDA (SndStreamPtr),Y        ; 8ECF
    JMP B140_8EE0               ; 8ED1
B140_8ED4:
    LDA SndChanMode,X           ; 8ED4
    ORA #$80                    ; 8ED7
    STA SndChanMode,X           ; 8ED9
    LDA (SndStreamPtr),Y        ; 8EDC
    AND #$BF                    ; 8EDE
B140_8EE0:
    STA SndVolEnvelope,X        ; 8EE0
    BPL B140_8EE9               ; 8EE3
    LDA #$00                    ; 8EE5
    BEQ B140_8EEC               ; 8EE7
B140_8EE9:
    LDA SndNoteLevel,X          ; 8EE9
B140_8EEC:
    STA SndVolumeLimit,X        ; 8EEC
    INY                         ; 8EEF
B140_8EF0:
    LDA (SndStreamPtr),Y        ; 8EF0
    AND #$0F                    ; 8EF2
    STA SndReleaseFraction,X    ; 8EF4
    LDA (SndStreamPtr),Y        ; 8EF7
    LSR A                       ; 8EF9
    LSR A                       ; 8EFA
    LSR A                       ; 8EFB
    LSR A                       ; 8EFC
    STA SndFadeRate,X           ; 8EFD
    LDA SndFadeRate,X           ; 8F00
    BNE B140_8F0A               ; 8F03
    LDA #$01                    ; 8F05
    STA SndFadeRate,X           ; 8F07
B140_8F0A:
    STA SndFadeTimer,X          ; 8F0A
    INY                         ; 8F0D
    JMP ParseCommandsFormat0    ; 8F0E
B140_8F11:
    STA SndNoteLevel+2          ; 8F11
    INY                         ; 8F14
    JMP ParseCommandsFormat0    ; 8F15
B140_8F18:
    STA SndPtr                  ; 8F18
    LDA SndChanMode,X           ; 8F1A
    AND #$7F                    ; 8F1D
    STA SndChanMode,X           ; 8F1F
    LDA SndPtr                  ; 8F22
    CMP #$06                    ; 8F24
    BCS B140_8F2F               ; 8F26
    STA SndOctave,X             ; 8F28
    INY                         ; 8F2B
    JMP ParseCommandsFormat0    ; 8F2C
B140_8F2F:
    AND #$0F                    ; 8F2F
    SEC                         ; 8F31
    SBC #$06                    ; 8F32
    ASL A                       ; 8F34
    TAX                         ; 8F35
    LDA B140_8F47,X             ; 8F36
    STA SndPtr                  ; 8F39
    INX                         ; 8F3B
    LDA B140_8F47,X             ; 8F3C
    STA SndPtr+1                ; 8F3F
    LDX SndCurChannel           ; 8F41
    JMP (SndPtr)                ; 8F44
B140_8F47:
; data region $280F47-$280F5A (table): jump table of commands $E6-$EF, 10 words, read at $8F36 with (low nibble - 6) * 2
    .addr B140_8F5B             ; 8F47
    .addr B140_8F72             ; 8F49
    .addr B140_8F84             ; 8F4B
    .addr B140_8F88             ; 8F4D
    .addr B140_8FBA             ; 8F4F
    .addr B140_8FCD             ; 8F51
    .addr B140_901D             ; 8F53
    .addr B140_904D             ; 8F55
    .addr B140_905A             ; 8F57
    .addr B140_904D             ; 8F59
B140_8F5B:
; data region $280F5B-$280F87 (code): sound driver code, reached from the jump tables at $9321, $9329, $9335, $8F47 or from decoded driver code by branches and calls
    INY                         ; 8F5B
    LDA (SndStreamPtr),Y        ; 8F5C
    STA SndChanTempo,X          ; 8F5E
    LDA SndChanMode,X           ; 8F61
    BPL B140_8F6E               ; 8F64
    LDA SndChanTempo,X          ; 8F66
    AND #$0F                    ; 8F69
    STA SndChanTempo,X          ; 8F6B
B140_8F6E:
    INY                         ; 8F6E
    JMP ParseCommandsFormat0    ; 8F6F
B140_8F72:
    INY                         ; 8F72
    LDA (SndStreamPtr),Y        ; 8F73
    STA SndVolEnvelope,X        ; 8F75
    LDA SndChanMode,X           ; 8F78
    AND #$7F                    ; 8F7B
    STA SndChanMode,X           ; 8F7D
    INY                         ; 8F80
    JMP ParseCommandsFormat0    ; 8F81
B140_8F84:
    INY                         ; 8F84
    JMP B140_8EF0               ; 8F85
B140_8F88:
    INY                         ; 8F88
    LDA (SndStreamPtr),Y        ; 8F89
    BEQ B140_8FA2               ; 8F8B
    AND #$0F                    ; 8F8D
    BEQ B140_8FB2               ; 8F8F
    LDA (SndStreamPtr),Y        ; 8F91
    STA SndAltDuty,X            ; 8F93
    LDA SndChanMode,X           ; 8F96
    ORA #$20                    ; 8F99
    STA SndChanMode,X           ; 8F9B
B140_8F9E:
    INY                         ; 8F9E
    JMP ParseCommandsFormat0    ; 8F9F
B140_8FA2:
    LDA SndChanMode,X           ; 8FA2
    AND #$DF                    ; 8FA5
    STA SndChanMode,X           ; 8FA7
    LDA #$00                    ; 8FAA
    STA SndAltDuty,X            ; 8FAC
    JMP B140_8F9E               ; 8FAF
B140_8FB2:
    LDA (SndStreamPtr),Y        ; 8FB2
    STA SndChanDuty,X           ; 8FB4
    JMP B140_8F9E               ; 8FB7
B140_8FBA:
    INY                         ; 8FBA
    LDA (SndStreamPtr),Y        ; 8FBB
    BMI B140_8FC7               ; 8FBD
    ASL A                       ; 8FBF
B140_8FC0:
    STA SndTranspose,X          ; 8FC0
    INY                         ; 8FC3
    JMP ParseCommandsFormat0    ; 8FC4
B140_8FC7:
    ASL A                       ; 8FC7
    ORA #$80                    ; 8FC8
    JMP B140_8FC0               ; 8FCA
B140_8FCD:
; data region $280FCD-$281068 (code): sound driver code, reached from the jump tables at $9321, $9329, $9335, $8F47 or from decoded driver code by branches and calls
    INY                         ; 8FCD
    LDA (SndStreamPtr),Y        ; 8FCE
    BEQ B140_9011               ; 8FD0
    SEC                         ; 8FD2
    SBC #$50                    ; 8FD3
    STA SndPitchEnvelope,X      ; 8FD5
    LDA SndChanMode,X           ; 8FD8
    ORA #$10                    ; 8FDB
    STA SndChanMode,X           ; 8FDD
    INY                         ; 8FE0
    LDA (SndStreamPtr),Y        ; 8FE1
    AND #$F0                    ; 8FE3
    LSR A                       ; 8FE5
    LSR A                       ; 8FE6
    LSR A                       ; 8FE7
    LSR A                       ; 8FE8
    CMP #$00                    ; 8FE9
    BEQ B140_9003               ; 8FEB
    STA SndPtr                  ; 8FED
    DEC SndPtr                  ; 8FEF
    BEQ B140_9000               ; 8FF1
    LDA SndChanTempo,X          ; 8FF3
    CLC                         ; 8FF6
B140_8FF7:
    ADC SndChanTempo,X          ; 8FF7
    DEC SndPtr                  ; 8FFA
    BNE B140_8FF7               ; 8FFC
    BEQ B140_9003               ; 8FFE
B140_9000:
    LDA SndChanTempo,X          ; 9000
B140_9003:
    STA SndPitchEnvDelaySet,X   ; 9003
    LDA (SndStreamPtr),Y        ; 9006
    AND #$0F                    ; 9008
    STA SndPitchEnvScale,X      ; 900A
    INY                         ; 900D
    JMP ParseCommandsFormat0    ; 900E
B140_9011:
    LDA SndChanMode,X           ; 9011
    AND #$EF                    ; 9014
    STA SndChanMode,X           ; 9016
    INY                         ; 9019
    JMP ParseCommandsFormat0    ; 901A
B140_901D:
    INY                         ; 901D
    LDA SndChanMode,X           ; 901E
    BPL B140_902B               ; 9021
    LDA (SndStreamPtr),Y        ; 9023
    AND #$0F                    ; 9025
    BEQ B140_9046               ; 9027
    BNE B140_902F               ; 9029
B140_902B:
    LDA (SndStreamPtr),Y        ; 902B
    BEQ B140_9046               ; 902D
B140_902F:
    CMP #$04                    ; 902F
    BCC B140_9038               ; 9031
    SEC                         ; 9033
    SBC #$03                    ; 9034
    ORA #$10                    ; 9036
B140_9038:
    ORA #$40                    ; 9038
    STA SndEchoMode,X           ; 903A
    LDA #$00                    ; 903D
    STA SndPeriodHistIndex,X    ; 903F
B140_9042:
    INY                         ; 9042
    JMP ParseCommandsFormat0    ; 9043
B140_9046:
    LDA #$80                    ; 9046
    STA SndEchoMode,X           ; 9048
    BNE B140_9042               ; 904B
B140_904D:
    INY                         ; 904D
    LDA (SndStreamPtr),Y        ; 904E
    STA SndPeriodOffset,X       ; 9050
    LDA SndChanFlags,X          ; 9053
    INY                         ; 9056
    JMP ParseCommandsFormat0    ; 9057
B140_905A:
    INY                         ; 905A
    LDA (SndStreamPtr),Y        ; 905B
    STA SndFrameDivider         ; 905D
    LDA #$00                    ; 9060
    STA $0F02                   ; 9062
    INY                         ; 9065
    JMP ParseCommandsFormat0    ; 9066
B140_9069:
    LDA SndLoopStartLo,X        ; 9069
    STA SndStreamLo,X           ; 906C
    LDA SndLoopStartHi,X        ; 906F
    STA SndStreamHi,X           ; 9072
    JMP B140_90AB               ; 9075
B140_9078:
    INY                         ; 9078
    LDA (SndStreamPtr),Y        ; 9079
    CMP #$FF                    ; 907B
    BNE B140_90A1               ; 907D
    INY                         ; 907F
    LDA (SndStreamPtr),Y        ; 9080
    STA SndStreamLo,X           ; 9082
    STA SndPtr                  ; 9085
    INY                         ; 9087
    LDA (SndStreamPtr),Y        ; 9088
    STA SndStreamHi,X           ; 908A
    STA SndStreamPtr+1          ; 908D
    LDA SndPtr                  ; 908F
    STA SndStreamPtr            ; 9091
    LDY #$00                    ; 9093
B140_9095:
    LDA SndChanFlags,X          ; 9095
    LSR A                       ; 9098
    BCS B140_909E               ; 9099
    JMP ParseCommandsFormat0    ; 909B
B140_909E:
    JMP ParseCommandsFormat1    ; 909E
B140_90A1:
    INC SndLoopCount,X          ; 90A1
    CMP SndLoopCount,X          ; 90A4
    BEQ B140_90B9               ; 90A7
    BCS B140_9069               ; 90A9
B140_90AB:
    LDY #$00                    ; 90AB
    LDA SndStreamLo,X           ; 90AD
    STA SndStreamPtr            ; 90B0
    LDA SndStreamHi,X           ; 90B2
    STA SndStreamPtr+1          ; 90B5
    BNE B140_9095               ; 90B7
B140_90B9:
    LDA #$00                    ; 90B9
    STA SndLoopCount,X          ; 90BB
    LDA SndChanFlags,X          ; 90BE
    AND #$F7                    ; 90C1
    STA SndChanFlags,X          ; 90C3
    INY                         ; 90C6
    TYA                         ; 90C7
    CLC                         ; 90C8
    ADC SndStreamPtr            ; 90C9
    STA SndStreamPtr            ; 90CB
    LDA #$00                    ; 90CD
    TAY                         ; 90CF
    ADC SndStreamPtr+1          ; 90D0
    STA SndStreamPtr+1          ; 90D2
    LDA SndChanFlags,X          ; 90D4
    LSR A                       ; 90D7
    BCS B140_90DD               ; 90D8
    JMP ParseCommandsFormat0    ; 90DA
B140_90DD:
    LDA SndChanFlags,X          ; 90DD
    AND #$FB                    ; 90E0
    STA SndChanFlags,X          ; 90E2
    JMP ParseCommandsFormat1    ; 90E5
RunStreamControl:
; sound driver: control commands $xB set loop point, $xC clear call flag, $xD call/return, $xE repeat or jump, $xF end (same code as RunStreamControl in the menu and other games); Smart Monkey bank 0EC $8B94
    CMP #$0E                    ; 90E8
    BEQ B140_9078               ; 90EA
    BCC B140_90F1               ; 90EC
    JMP B140_916D               ; 90EE
B140_90F1:
    CMP #$0D                    ; 90F1
    BEQ B140_912E               ; 90F3
    CMP #$0C                    ; 90F5
    BEQ B140_9122               ; 90F7
    CMP #$0B                    ; 90F9
    BEQ B140_9108               ; 90FB
    LDA (SndStreamPtr),Y        ; 90FD
    AND #$0F                    ; 90FF
    STA SndVolumeLimit,X        ; 9101
    INY                         ; 9104
    JMP ParseCommandsFormat0    ; 9105
B140_9108:
    INY                         ; 9108
    TYA                         ; 9109
    CLC                         ; 910A
    ADC SndStreamPtr            ; 910B
    STA SndLoopStartLo,X        ; 910D
    LDA #$00                    ; 9110
    ADC SndStreamPtr+1          ; 9112
    STA SndLoopStartHi,X        ; 9114
    LDA SndChanFlags,X          ; 9117
    ORA #$08                    ; 911A
    STA SndChanFlags,X          ; 911C
    JMP RunSoundStream          ; 911F
B140_9122:
    INY                         ; 9122
    LDA SndChanFlags,X          ; 9123
    AND #$DF                    ; 9126
    STA SndChanFlags,X          ; 9128
    JMP RunSoundStream          ; 912B
B140_912E:
    LDA SndChanFlags,X          ; 912E
    AND #$20                    ; 9131
    BEQ B140_9138               ; 9133
    JMP B140_9156               ; 9135
B140_9138:
    JSR LoadChannelReadPointer  ; 9138
    INY                         ; 913B
    TYA                         ; 913C
    CLC                         ; 913D
    ADC SndStreamPtr            ; 913E
    STA SndReturnLo,X           ; 9140
    LDA #$00                    ; 9143
    TAY                         ; 9145
    ADC SndStreamPtr+1          ; 9146
    STA SndReturnHi,X           ; 9148
    LDA SndChanFlags,X          ; 914B
    ORA #$20                    ; 914E
    STA SndChanFlags,X          ; 9150
    JMP B140_90AB               ; 9153
B140_9156:
    LDA SndReturnLo,X           ; 9156
    STA SndStreamPtr            ; 9159
    LDA SndReturnHi,X           ; 915B
    STA SndStreamPtr+1          ; 915E
    LDA SndChanFlags,X          ; 9160
    AND #$DF                    ; 9163
    STA SndChanFlags,X          ; 9165
    LDY #$00                    ; 9168
    JMP RunSoundStream          ; 916A
B140_916D:
    LDA SndChanSound,X          ; 916D
    STA SndScratch              ; 9170
    LDA #$00                    ; 9172
    STA SndChanSound,X          ; 9174
    TXA                         ; 9177
    ASL A                       ; 9178
    TAX                         ; 9179
    LDA B140_9329,X             ; 917A
    STA SndPtr                  ; 917D
    INX                         ; 917F
    LDA B140_9329,X             ; 9180
    STA SndPtr+1                ; 9183
    LDX SndCurChannel           ; 9185
    JMP (SndPtr)                ; 9188
B140_918B:
    LDA #$30                    ; 918B
    JSR GetChannelApuOffset     ; 918D
    BCS B140_9198               ; 9190
    STA SQ1_VOL,X               ; 9192
    JSR SoundDelay              ; 9195
B140_9198:
    LDX SndCurChannel           ; 9198
    RTS                         ; 919B
SilenceTriangle:
; SND_CHN $0B, TRI_LINEAR 0, SND_CHN $0F
    LDA #$0B                    ; 919C
    STA SND_CHN                 ; 919E
    LDA #$00                    ; 91A1
    STA TRI_LINEAR              ; 91A3
    LDA #$0F                    ; 91A6
    STA SND_CHN                 ; 91A8
    RTS                         ; 91AB
B140_91AC:
    LDX SndCurRegOffset         ; 91AC
    LDA #$30                    ; 91AF
    STA SQ1_VOL,X               ; 91B1
    JSR SoundDelay              ; 91B4
    LDA #$7F                    ; 91B7
    STA SQ1_SWEEP,X             ; 91B9
    JSR SoundDelay              ; 91BC
    LDA SndChanFlags+4          ; 91BF
    AND #$F9                    ; 91C2
    STA SndChanFlags+4          ; 91C4
    STX SndStoppedReg           ; 91C7
    LDA SndChanSound,X          ; 91CA
    BEQ B140_91D5               ; 91CD
    LDY SndCurRegOffset         ; 91CF
    JSR RestoreChannelRegisters ; 91D2
B140_91D5:
    LDX SndCurChannel           ; 91D5
    RTS                         ; 91D8
B140_91D9:
; data region $2811D9-$2811D9 (code): bank 140 $91D9: opcode byte of LDA #$30, the first instruction of the sound driver handler $91D9 (LDA #$30, STA $400C, JSR $91FF, RTS: noise volume off; the rest is noted at $91DA); the handler is entry 3 (word at $932F) of the per-channel end-of-sound jump table $9329, read by LDA $9329,X at $917A/$9180 with X = channel * 2 and entered by JMP ($0094) at $9188 when the sound on channel 3 (noise) ends; not reached in the recordings: its only flag in the recordings is the discarded read after the RTS at $91D8
    LDA #$30                    ; 91D9
    STA NOISE_VOL               ; 91DB
    JSR SoundDelay              ; 91DE
    RTS                         ; 91E1
SaveChannelReadPointer:
; stores the channel's data pointer ($92)+Y+1
    INY                         ; 91E2
    TYA                         ; 91E3
    CLC                         ; 91E4
    ADC SndStreamPtr            ; 91E5
    STA SndStreamLo,X           ; 91E7
    LDA #$00                    ; 91EA
    ADC SndStreamPtr+1          ; 91EC
    STA SndStreamHi,X           ; 91EE
    RTS                         ; 91F1
LoadChannelReadPointer:
; the next two stream bytes ($92),Y+1/+2 as the channel's data pointer $0EB7/$0EBD
    INY                         ; 91F2
    LDA (SndStreamPtr),Y        ; 91F3
    STA SndStreamLo,X           ; 91F5
    INY                         ; 91F8
    LDA (SndStreamPtr),Y        ; 91F9
    STA SndStreamHi,X           ; 91FB
    RTS                         ; 91FE
SoundDelay:
; ten NOPs between APU writes
    NOP                         ; 91FF
    NOP                         ; 9200
    NOP                         ; 9201
    NOP                         ; 9202
    NOP                         ; 9203
    NOP                         ; 9204
    NOP                         ; 9205
    NOP                         ; 9206
    NOP                         ; 9207
    NOP                         ; 9208
    RTS                         ; 9209
UpdateSound:
; sound driver entry, called by the NMI with this bank at $8000: CheckPowerOff, starts the requested sound ($FE stops all), UpdateSoundChannels
    JSR CheckPowerOff           ; 920A
    LDA SndRequest              ; 920D
    CMP #$FF                    ; 9210
    BEQ B140_9220               ; 9212
    CMP #$FE                    ; 9214
    BEQ B140_9224               ; 9216
    JSR StartRequestedSound     ; 9218
    LDA #$FF                    ; 921B
    STA SndRequest              ; 921D
B140_9220:
    JSR UpdateSoundChannels     ; 9220
    RTS                         ; 9223
B140_9224:
    LDA #$00                    ; 9224
    STA SndChanSound            ; 9226
    STA SndChanSound+1          ; 9229
    STA SndChanSound+2          ; 922C
    STA SndChanSound+3          ; 922F
    STA SndChanSound+4          ; 9232
    STA SndChanSound+5          ; 9235
    JSR SilenceApu              ; 9238
    JSR UpdateSoundChannels     ; 923B
    LDA #$FF                    ; 923E
    STA SndRequest              ; 9240
    RTS                         ; 9243
StartRequestedSound:
; the request byte through the sound number table, PlaySound
    LDY SndRequest              ; 9244
    LDA B140_95F0,Y             ; 9247
    JSR PlaySound               ; 924A
    RTS                         ; 924D
PlayDrumSound:
; sound driver: drum played as a sound effect: number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; Smart Monkey bank 0EC $8CFA
    STA SndPeriodHistHi+2       ; 924E
    LDA #$3D                    ; 9251
    JSR SelectSoundStubY        ; 9253
    LDA SndPeriodHistHi+2       ; 9256
    JSR PlaySound               ; 9259
    TAY                         ; 925C
    LDA #$07                    ; 925D
    RTS                         ; 925F
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; called first thing by UpdateSoundChannel, which reloads A
    LDY #$31                    ; 9260
    CMP #$32                    ; 9262
    BEQ B140_926C               ; 9264
    CMP #$36                    ; 9266
    BEQ B140_926C               ; 9268
    LDY #$3D                    ; 926A
B140_926C:
    LDA #$07                    ; 926C
    RTS                         ; 926E
CheckPowerOff:
; CheckPowerInput, then CountIdleForPowerOff
    JSR CheckPowerInput         ; 926F
    JSR CountIdleForPowerOff    ; 9272
    RTS                         ; 9275
CheckPowerInput:
; $412C bit 7 against $0FF0: on a change, writes 4 to $411C and spoils the warm-boot signature $0FFC-$0FFF (power off), or jumps to ReturnToMenu while $0FF1 < $0FF4
    LDA PowerSwitchState        ; 9276
    EOR VT_412C                 ; 9279
    AND #$80                    ; 927C
    BEQ B140_92B4               ; 927E
    LDA VT_412C                 ; 9280
    AND #$80                    ; 9283
    STA PowerSwitchState        ; 9285
    LDA PowerSwitchState        ; 9288
    AND #$80                    ; 928B
    BNE B140_92AE               ; 928D
    LDA PowerPressTime          ; 928F
    CMP PowerShortPress         ; 9292
    BCS B140_929A               ; 9295
    JMP ReturnToMenu            ; 9297
B140_929A:
    LDA #$04                    ; 929A
    STA VT_411C                 ; 929C
    LDA #$00                    ; 929F
    STA WarmBootSignature       ; 92A1
    STA WarmBootSignature+1     ; 92A4
    STA WarmBootSignature+2     ; 92A7
    STA WarmBootSignature+3     ; 92AA
    RTS                         ; 92AD
B140_92AE:
    LDA #$00                    ; 92AE
    STA PowerPressTime          ; 92B0
    RTS                         ; 92B3
B140_92B4:
    LDA PowerSwitchState        ; 92B4
    BEQ B140_92C3               ; 92B7
    LDA PowerPressTime          ; 92B9
    CMP #$FF                    ; 92BC
    BEQ B140_92C3               ; 92BE
    INC PowerPressTime          ; 92C0
B140_92C3:
    RTS                         ; 92C3
CountIdleForPowerOff:
; counts frames without a held button in $0FF2/$0FF3; when they reach $0FF6/$0FF7, writes 4 to $411C and spoils the signature
    LDA VT_412C                 ; 92C4
    AND #$80                    ; 92C7
    BNE B140_930E               ; 92C9
    LDA PadHeld                 ; 92CB
    BEQ B140_92D8               ; 92CD
    LDA #$00                    ; 92CF
    STA IdleTimer               ; 92D1
    STA IdleTimer+1             ; 92D4
    RTS                         ; 92D7
B140_92D8:
    LDA IdleTimer               ; 92D8
    CLC                         ; 92DB
    ADC #$01                    ; 92DC
    STA IdleTimer               ; 92DE
    LDA IdleTimer+1             ; 92E1
    ADC #$00                    ; 92E4
    STA IdleTimer+1             ; 92E6
    LDA IdleTimer+1             ; 92E9
    CMP IdleLimit+1             ; 92EC
    BCC B140_930E               ; 92EF
    BNE B140_92FB               ; 92F1
    LDA IdleTimer               ; 92F3
    CMP IdleLimit               ; 92F6
    BCC B140_930E               ; 92F9
B140_92FB:
    LDA #$04                    ; 92FB
    STA VT_411C                 ; 92FD
    LDA #$00                    ; 9300
    STA WarmBootSignature       ; 9302
    STA WarmBootSignature+1     ; 9305
    STA WarmBootSignature+2     ; 9308
    STA WarmBootSignature+3     ; 930B
B140_930E:
    RTS                         ; 930E
B140_930F:
; data region $28130F-$28130F (table): bank 140 $930F: entry 0 (sound $01, for noise-channel note 0) of the 12-byte drum sound table $930F-$931A, read by LDA $930F,X at $8A7C in the drum-note code with X = the high nibble of the note byte (four LSR before it; nibbles $0F and $0C return before the read); entries 1-$B are noted at $9310; the drum-note code did not run in the recordings: its only flag in the recordings is the discarded read after the RTS at $930E
    .byte $01
; data region $281310-$28131A (table): drum sound numbers for noise-channel notes 0-B, read at $8A7C
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B140_931B:
    .byte $00,$04,$08,$0C,$00,$0C
B140_9321:
    .addr StartVolumeEnvelope   ; 9321
; data region $281323-$281324 (table): jump table, 4 words, read at $8752 with $0C65-flags & 6
    .addr B140_8849             ; 9323
    .addr B140_885D             ; 9325
    .addr B140_88AE             ; 9327
B140_9329:
; data region $281329-$281330 (table): per-channel end-of-sound jump table, 6 words, read at $917A with channel*2
    .addr B140_918B             ; 9329
    .addr B140_918B             ; 932B
    .addr SilenceTriangle       ; 932D
    .addr B140_91D9             ; 932F
    .addr B140_91AC             ; 9331
    .addr B140_918B             ; 9333
B140_9335:
    .addr B140_8E88             ; 9335
    .addr B140_8EB2             ; 9337
    .addr B140_8F18             ; 9339
    .addr RunStreamControl      ; 933B
B140_933D:
; data region $28133D-$28135A (table): note period table: $8C72 reads it at $933D (note*2 - transpose + 24) and $8CD7 at $9355 (note*2 + transpose 0-24)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B140_9355:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02
; data region $281377-$281384 (table): note period table: $8C72 reads it at $933D (note*2 - transpose + 24) and $8CD7 at $9355 (note*2 + transpose 0-24)
    .byte $81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B140_9385:
; data region $281385-$281398 (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $9620, $37 entries, CMP #$37 at $859C)
    .byte $00,$05
    .addr B140_95D3             ; 9387
B140_9389:
    .byte $00,$05
    .addr B140_95D3             ; 938B
B140_938D:
    .byte $00,$05
    .addr B140_95D9             ; 938F
B140_9391:
    .byte $00,$05
    .addr B140_95E6             ; 9393
B140_9395:
    .byte $00,$05
    .addr B140_95E6             ; 9397
B140_9399:
; data region $281399-$2813FA (table): volume envelope pointer table, 49 words up to the first envelope, read at $87A2 with the envelope number from a $Dx command
    .addr B140_93FB             ; 9399
    .addr B140_9401             ; 939B
    .addr B140_9407             ; 939D
    .addr B140_940D             ; 939F
    .addr B140_9413             ; 93A1
    .addr B140_941A             ; 93A3
    .addr B140_9420             ; 93A5
    .addr B140_9426             ; 93A7
    .addr B140_942C             ; 93A9
    .addr B140_9433             ; 93AB
    .addr B140_9437             ; 93AD
    .addr B140_943D             ; 93AF
    .addr B140_9443             ; 93B1
    .addr B140_944D             ; 93B3
    .addr B140_9453             ; 93B5
    .addr B140_9459             ; 93B7
    .addr B140_945E             ; 93B9
    .addr B140_9465             ; 93BB
    .addr B140_946C             ; 93BD
    .addr B140_9472             ; 93BF
    .addr B140_9477             ; 93C1
    .addr B140_947D             ; 93C3
    .addr B140_9484             ; 93C5
    .addr B140_948A             ; 93C7
    .addr B140_9491             ; 93C9
    .addr B140_9497             ; 93CB
    .addr B140_94A0             ; 93CD
    .addr B140_94A5             ; 93CF
    .addr B140_94AC             ; 93D1
    .addr B140_94B2             ; 93D3
    .addr B140_94B9             ; 93D5
    .addr B140_94BF             ; 93D7
    .addr B140_94C5             ; 93D9
    .addr B140_94CE             ; 93DB
    .addr B140_94D6             ; 93DD
    .addr B140_94DC             ; 93DF
    .addr B140_94E1             ; 93E1
    .addr B140_94E7             ; 93E3
    .addr B140_94EE             ; 93E5
    .addr B140_94F5             ; 93E7
    .addr B140_94FB             ; 93E9
    .addr B140_9502             ; 93EB
    .addr B140_9511             ; 93ED
    .addr B140_9520             ; 93EF
    .addr B140_952F             ; 93F1
    .addr B140_953E             ; 93F3
    .addr B140_9543             ; 93F5
    .addr B140_9544             ; 93F7
    .addr B140_9554             ; 93F9
B140_93FB:
; data region $2813FB-$281562 (table): volume envelopes (each runs to $FF, or to $FE and its repeat count) pointed to by the 49 entries of the table at $9399, read by StepVolumeEnvelope $879D
    .byte $14,$25,$34,$30,$11,$FF
B140_9401:
    .byte $16,$25,$34,$30,$11,$FF
B140_9407:
    .byte $15,$16,$15,$14,$13,$FF
B140_940D:
    .byte $14,$25,$34,$43,$52,$FF
B140_9413:
    .byte $18,$17,$16,$15,$14,$13,$FF
B140_941A:
    .byte $14,$25,$36,$35,$34,$FF
B140_9420:
    .byte $17,$28,$37,$30,$12,$FF
B140_9426:
    .byte $17,$16,$15,$14,$13,$FF
B140_942C:
    .byte $14,$15,$16,$15,$14,$13,$FF
B140_9433:
    .byte $16,$25,$34,$FF
B140_9437:
    .byte $16,$15,$34,$43,$52,$FF
B140_943D:
    .byte $14,$14,$34,$43,$52,$FF
B140_9443:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B140_944D:
    .byte $16,$15,$34,$43,$52,$FF
B140_9453:
    .byte $1A,$24,$23,$12,$11,$FF
B140_9459:
    .byte $19,$25,$34,$43,$FF
B140_945E:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B140_9465:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B140_946C:
    .byte $16,$15,$24,$33,$43,$FF
B140_9472:
    .byte $17,$15,$14,$43,$FF
B140_9477:
    .byte $1B,$16,$25,$34,$43,$FF
B140_947D:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B140_9484:
    .byte $19,$16,$25,$34,$43,$FF
B140_948A:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B140_9491:
    .byte $16,$16,$15,$14,$13,$FF
B140_9497:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B140_94A0:
    .byte $18,$35,$24,$13,$FF
B140_94A5:
    .byte $17,$16,$35,$34,$33,$12,$FF
B140_94AC:
    .byte $15,$16,$15,$14,$13,$FF
B140_94B2:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B140_94B9:
    .byte $1A,$18,$17,$16,$15,$FF
B140_94BF:
    .byte $18,$16,$25,$34,$43,$FF
B140_94C5:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B140_94CE:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B140_94D6:
    .byte $16,$15,$24,$33,$42,$FF
B140_94DC:
    .byte $14,$25,$34,$43,$FF
B140_94E1:
    .byte $15,$27,$16,$15,$14,$FF
B140_94E7:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B140_94EE:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B140_94F5:
    .byte $14,$16,$15,$14,$13,$FF
B140_94FB:
    .byte $14,$14,$35,$44,$53,$42,$FF
B140_9502:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B140_9511:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B140_9520:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B140_952F:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B140_953E:
    .byte $FB,$10,$17,$FE,$FF
B140_9543:
    .byte $FF
B140_9544:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B140_9554:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B140_9563:
; data region $281563-$2815D2 (table): DMC sample table, 28 entries of 4 bytes for $4010-$4013, read at $8ACC; index = noise note + $0CD6 (3, $0F or $1B), up to $26
    .byte $0F
B140_9564:
    .byte $00
B140_9565:
    .byte $05
B140_9566:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B140_95D3:
; data region $2815D3-$2815EF (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $9620, $37 entries, CMP #$37 at $859C)
    .byte $01,$45,$24,$21,$11,$FF
B140_95D9:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B140_95E6:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B140_95F0:
    .byte $28,$29
; data region $2815F2-$28161F (table): sound request table, 48 bytes up to the pointer table, read at $9247 with the request number ($0F5F)
    .byte $2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06,$07
    .byte $08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17
    .byte $18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B140_9620:
; data region $281620-$28162B (table): sound pointer table, $37 words (CMP #$37 at $859C), read at $85B6
    .byte $00,$00
    .addr B140_9385             ; 9622
    .addr B140_9389             ; 9624
    .addr B140_938D             ; 9626
    .addr B140_9391             ; 9628
    .addr B140_9395             ; 962A
    .addr B140_99B7             ; 962C
    .addr B140_9976             ; 962E
    .addr B140_999F             ; 9630
    .addr B140_99C5             ; 9632
    .addr B140_99EA             ; 9634
    .addr B140_99FE             ; 9636
    .addr B140_9A08             ; 9638
    .addr B140_9A27             ; 963A
    .addr B140_9A40             ; 963C
    .addr B140_9A56             ; 963E
    .addr B140_9A5E             ; 9640
    .addr B140_9A9F             ; 9642
    .addr B140_9AB7             ; 9644
; data region $281646-$28167D (table): sound pointer table, $37 words (CMP #$37 at $859C), read at $85B6
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr B140_967E             ; 9670
    .addr B140_97C5             ; 9672
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B140_967E:
    .byte $02,$00
    .addr B140_9688             ; 9680
    .byte $01
    .addr B140_970F             ; 9683
    .byte $02
    .addr B140_976B             ; 9686
B140_9688:
    .byte $E9,$30,$EA,$05,$D7,$B1,$17,$72,$E3,$42,$40,$91,$41,$72,$50,$43
    .byte $22,$20,$91,$21,$52,$40,$23,$E4,$B1,$B1,$B1,$E3,$01,$E4,$B1,$91
    .byte $91,$71,$9F,$90,$E3,$00,$40,$90,$E4,$90,$E3,$00,$40,$90,$E4,$90
    .byte $E3,$00,$40,$90,$E4,$90,$E3,$00,$40,$90,$E4,$90,$E3,$20,$50,$90
    .byte $E4,$90,$E3,$20,$50,$90,$E4,$90,$E3,$20,$50,$90,$E4,$90,$E3,$20
    .byte $50,$90,$E4,$40,$70,$B0,$E3,$40,$E4,$40,$70,$B0,$E3,$40,$E4,$40
    .byte $70,$B0,$E3,$40,$E4,$40,$70,$B0,$E3,$40,$93,$43,$03,$E4,$93,$E3
    .byte $20,$40,$51,$00,$20,$41,$E4,$B0,$E3,$00,$41,$E4,$B0,$E3,$00,$41
    .byte $E4,$9F,$FE,$FF
    .addr B140_9688             ; 970C
; data region $28170E-$28170E (sound): bank 140 $970E: a $FD byte after the loop command ($FE $FF -> $9688) that ends a channel stream; the driver always jumps back and never reads it
    .byte $FD
B140_970F:
    .byte $EA,$05,$D7,$B1,$17,$72,$E4,$41,$91,$41,$91,$41,$91,$41,$91,$21
    .byte $91,$21,$91,$21,$91,$21,$91,$41,$71,$41,$71,$71,$41,$41,$71,$01
    .byte $41,$91,$01,$41,$91,$01,$41,$01,$41,$91,$41,$01,$41,$91,$41,$21
    .byte $51,$91,$51,$21,$51,$91,$51,$41,$71,$B1,$71,$41,$71,$B1,$71,$91
    .byte $41,$01,$91,$41,$01,$91,$41,$21,$51,$41,$91,$41,$71,$41,$71,$91
    .byte $41,$01,$91,$91,$41,$01,$91,$FE,$FF
    .addr B140_970F             ; 9768
; data region $28176A-$28176A (sound): bank 140 $976A: a $FD byte after the loop command ($FE $FF -> $970F) that ends a channel stream; the driver always jumps back and never reads it
    .byte $FD
B140_976B:
    .byte $EA,$05,$D7,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$01,$C1,$01
    .byte $C1,$01,$C1,$01,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $C1,$21,$C1,$C1,$21,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$21,$C1,$C1,$21,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$FE,$FF
    .addr B140_976B             ; 97C2
; data region $2817C4-$2817C4 (sound): bank 140 $97C4: a $FD byte after the loop command ($FE $FF -> $976B), never reached by the driver
    .byte $FD
B140_97C5:
    .byte $01,$00
    .addr B140_97CF             ; 97C7
    .byte $01
    .addr B140_9851             ; 97CA
; data region $2817CC-$2817CE (unused): bank 140 $97CC-$97CE: a third track entry (channel 2, stream $98EA) in the header of sound $29 at $97C5 (pointer table $9620 entry $29); the header's track count byte is 1, and StartSound ($85C1-$8642) reads count + 1 = 2 entries (channel 0 $97CF, channel 1 $9851), so this one is never read
    .byte $02,$EA,$98
B140_97CF:
    .byte $E9,$30,$EA,$03,$D5,$B6,$17,$72,$E3,$01,$01,$41,$41,$71,$71,$41
    .byte $41,$03,$E4,$91,$77,$71,$E3,$01,$01,$51,$51,$91,$91,$51,$73,$41
    .byte $77,$71,$E2,$01,$E3,$93,$E2,$01,$E3,$21,$31,$41,$51,$71,$E4,$B3
    .byte $E3,$71,$21,$E4,$B3,$E3,$21,$E4,$21,$21,$71,$71,$B1,$B1,$E3,$21
    .byte $21,$0F,$EA,$04,$01,$01,$41,$41,$71,$71,$41,$41,$03,$E4,$91,$77
    .byte $71,$E3,$01,$01,$51,$51,$91,$91,$51,$73,$41,$77,$71,$E2,$01,$E3
    .byte $93,$E2,$01,$E3,$21,$31,$41,$51,$71,$E4,$B3,$E3,$71,$21,$E4,$B3
    .byte $E3,$21,$E4,$21,$21,$71,$71,$B1,$B1,$E3,$21,$21,$0F,$FE,$FF
    .addr B140_97CF             ; 984E
; data region $281850-$281850 (sound): bank 140 $9850: a $FD byte after the loop command ($FE $FF -> $97CF), never reached by the driver
    .byte $FD
B140_9851:
    .byte $EA,$03,$D5,$B6,$17,$72,$E4,$01,$71,$41,$71,$01,$71,$41,$71,$01
    .byte $41,$71,$41,$01,$41,$71,$E3,$01,$E4,$01,$91,$51,$91,$01,$91,$51
    .byte $91,$01,$71,$41,$71,$01,$71,$41,$71,$51,$51,$91,$91,$51,$51,$91
    .byte $91,$21,$21,$71,$71,$21,$21,$71,$71,$21,$71,$B1,$E3,$21,$71,$21
    .byte $E4,$B1,$71,$01,$41,$71,$E3,$01,$41,$71,$41,$01,$EA,$04,$E4,$01
    .byte $71,$41,$71,$01,$71,$41,$71,$01,$41,$71,$41,$01,$41,$71,$E3,$01
    .byte $E4,$01,$91,$51,$91,$01,$91,$51,$91,$01,$71,$41,$71,$01,$71,$41
    .byte $71,$51,$51,$91,$91,$51,$51,$91,$91,$21,$21,$71,$71,$21,$21,$71
    .byte $71,$21,$71,$B1,$E3,$21,$71,$21,$E4,$B1,$71,$01,$41,$71,$E3,$01
    .byte $41,$71,$41,$01,$FE,$FF
    .addr B140_9851             ; 98E7
; data region $2818E9-$2818E9 (sound): bank 140 $98E9: a $FD byte after the loop command ($FE $FF -> $9851), never reached by the driver
    .byte $FD
B140_98EA:
; data region $2818EA-$2818FF (unused): bank 140 $98EA-$98FF: the start of a channel-2 (triangle) music stream for sound $29 (note bytes $E3/$01/$C1 ... like the streams before it), named only by the header entry at $97CC that the track count leaves out (see $2817CC), so the driver never plays it; it runs to the loop command $FE $FF -> $98EA at $9970 and its closing $FD at $9975
    .byte $EA,$03,$D5,$02,$E3,$01,$C1,$01,$C1,$01,$C1,$C1,$01,$41,$C1,$C1
    .byte $41,$41,$C1,$41,$C1,$51,$C1,$51,$C1,$51,$C1,$C1,$51
; data region $281907-$281975 (unused): bank 140 $9907-$9975: the rest of the never-played channel-2 stream $98EA of sound $29 (see $2818EA), up to its loop command back to $98EA and the closing $FD; $9900-$9906 are identified as copies
    .byte $01,$C1,$01,$C1,$01,$C1,$01,$01,$51,$C1,$01,$C1,$51,$C1,$C1,$51
    .byte $71,$C1,$21,$C1,$71,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$C1,$71
    .byte $01,$C1,$01,$01,$01,$C1,$01,$01,$EA,$04,$01,$C1,$01,$C1,$01,$C1
    .byte $C1,$01,$41,$C1,$C1,$41,$41,$C1,$41,$C1,$51,$C1,$51,$C1,$51,$C1
    .byte $C1,$51,$01,$C1,$01,$C1,$01,$C1,$01,$01,$51,$C1,$01,$C1,$51,$C1
    .byte $C1,$51,$71,$C1,$21,$C1,$71,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1
    .byte $C1,$71,$01,$C1,$01,$01,$01,$C1,$01,$01,$FE,$FF
    .addr B140_98EA             ; 9973
    .byte $FD
B140_9976:
    .byte $01,$04
    .addr B140_997D             ; 9978
    .byte $05
    .addr B140_9988             ; 997B
B140_997D:
    .byte $02,$B0,$84,$50,$0A,$02,$30,$84,$50,$00,$FF
B140_9988:
    .byte $01,$EC,$02,$CF,$B9,$AF,$01,$99,$BF,$02,$79,$6F,$03,$59,$4F,$39
    .byte $2F,$03,$29,$1F,$19,$1F,$FF
B140_999F:
    .byte $00,$04
    .addr B140_99A3             ; 99A1
B140_99A3:
    .byte $08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B140_99B7:
    .byte $00,$04
    .addr B140_99BB             ; 99B9
B140_99BB:
    .byte $08,$50,$8B,$00,$00,$51,$05,$60,$52,$FF
B140_99C5:
    .byte $00,$05
    .addr B140_99C9             ; 99C7
B140_99C9:
    .byte $01,$FB,$EE,$EF,$FE,$02,$01,$EF,$F8,$EF,$F8,$EF,$EC,$EB,$EB,$EB
    .byte $EB,$02,$DB,$CD,$BC,$AB,$9B,$BB,$7B,$6B,$03,$5B,$4B,$3C,$2C,$1B
    .byte $FF
B140_99EA:
    .byte $00,$04
    .addr B140_99EE             ; 99EC
B140_99EE:
    .byte $01,$70,$A2,$F3,$BA,$83,$97,$53,$37,$23,$17,$00,$33,$03,$32,$FF
B140_99FE:
    .byte $00,$04
    .addr B140_9A02             ; 9A00
B140_9A02:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B140_9A08:
    .byte $00,$05
    .addr B140_9A0C             ; 9A0A
B140_9A0C:
    .byte $03,$EA,$EF,$0A,$ED,$01,$EF,$05,$ED,$ED,$EE,$ED,$EE,$ED,$EE,$ED
    .byte $9E,$8D,$7E,$6D,$5E,$4D,$3E,$2D,$1E,$1D,$FF
B140_9A27:
    .byte $01,$04
    .addr B140_9A2E             ; 9A29
    .byte $05
    .addr B140_9A3A             ; 9A2C
B140_9A2E:
    .byte $01,$70,$A2,$F3,$BA,$83,$97,$53,$37,$23,$17,$FF
B140_9A3A:
    .byte $01,$AC,$00,$03,$32,$FF
B140_9A40:
    .byte $00,$05
    .addr B140_9A44             ; 9A42
B140_9A44:
    .byte $01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD,$BC,$EF,$EF,$EE
    .byte $EF,$FF
B140_9A56:
    .byte $00,$05
    .addr B140_9A5A             ; 9A58
B140_9A5A:
    .byte $02,$8E,$7E,$FF
B140_9A5E:
    .byte $00,$04
    .addr B140_9A62             ; 9A60
B140_9A62:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B140_9A9F:
    .byte $00,$04
    .addr B140_9AA3             ; 9AA1
B140_9AA3:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B140_9AB7:
    .byte $01,$04
    .addr B140_9ABE             ; 9AB9
    .byte $05
    .addr B140_9ACF             ; 9ABC
B140_9ABE:
    .byte $01,$30,$88,$40,$F0,$00,$00,$00,$00,$01,$F0,$88,$20,$0A,$10,$0B
    .byte $FF
B140_9ACF:
    .incbin "baserom.bin", $281ACF, $0531   ; 0% read by CPU
