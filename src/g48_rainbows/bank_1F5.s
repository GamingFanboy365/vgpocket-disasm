; Rainbows -- bank $1F5, file $3EA000-$3EBFFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 1751, graphics 0, untouched 4644
.segment "BANK_1F5"

    .byte $05
B1F5_8001:
    .addr B1F5_8079             ; 8001
    .addr B1F5_80C1             ; 8003
    .addr B1F5_8105             ; 8005
    .addr B1F5_8149             ; 8007
    .addr B1F5_8189             ; 8009
    .addr B1F5_81C9             ; 800B
    .addr B1F5_8205             ; 800D
    .addr B1F5_8241             ; 800F
    .addr B1F5_8279             ; 8011
    .addr B1F5_82B1             ; 8013
    .addr B1F5_82E5             ; 8015
    .addr B1F5_8319             ; 8017
    .addr B1F5_8349             ; 8019
    .addr B1F5_8379             ; 801B
    .addr B1F5_83A5             ; 801D
    .addr B1F5_83D1             ; 801F
    .addr B1F5_83F9             ; 8021
    .addr B1F5_8421             ; 8023
    .addr B1F5_8445             ; 8025
    .addr B1F5_8469             ; 8027
    .addr B1F5_8489             ; 8029
    .addr B1F5_84A9             ; 802B
    .addr B1F5_84C5             ; 802D
    .addr B1F5_84E1             ; 802F
; data region $3EA031-$3EA078 (table): bank 1F5: sprite record pointer table read by DrawSpriteByIndex ($8001 + index * 2) with this bank at $8000, 60 words up to the first record at $8079 (some entries read in recorded play)
    .addr B1F5_84F9             ; 8031
    .addr B1F5_8511             ; 8033
    .addr B1F5_8535             ; 8035
    .addr B1F5_8569             ; 8037
    .addr B1F5_85AD             ; 8039
    .addr B1F5_862D             ; 803B
    .addr B1F5_8659             ; 803D
    .addr B1F5_8681             ; 803F
    .addr B1F5_8699             ; 8041
    .addr B1F5_86B1             ; 8043
    .addr B1F5_86C9             ; 8045
    .addr B1F5_86E1             ; 8047
    .addr B1F5_86F9             ; 8049
    .addr B1F5_8711             ; 804B
    .addr B1F5_8731             ; 804D
    .addr B1F5_8755             ; 804F
    .addr B1F5_8779             ; 8051
    .addr B1F5_87A1             ; 8053
    .addr B1F5_87D5             ; 8055
    .addr B1F5_87F9             ; 8057
    .addr B1F5_881D             ; 8059
    .addr B1F5_883D             ; 805B
    .addr B1F5_885D             ; 805D
    .addr B1F5_887D             ; 805F
    .addr B1F5_889D             ; 8061
    .addr B1F5_88B5             ; 8063
    .addr B1F5_88CD             ; 8065
    .addr B1F5_88E5             ; 8067
    .addr B1F5_88FD             ; 8069
    .addr B1F5_8915             ; 806B
    .addr B1F5_892D             ; 806D
    .addr B1F5_8945             ; 806F
    .addr B1F5_895D             ; 8071
    .addr B1F5_8975             ; 8073
    .addr B1F5_898D             ; 8075
    .addr B1F5_89BD             ; 8077
B1F5_8079:
; data region $3EA079-$3EA08A (table): bank 1F5: sprite record at $8079 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 807B
    .byte $00,$00,$00,$00,$00,$00,$C0,$04,$10,$04,$C0,$04,$10,$04
; data region $3EA08B-$3EA08B (unused): byte +$12 of the frame record at $8079 (frame 0 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$0D,$40,$FC,$01,$00,$50,$FC,$01,$00,$60,$FC,$01,$00,$70,$FC
    .byte $01,$00,$80,$FC,$01,$00,$90,$FC,$01,$00,$A0,$FC,$01,$00,$B0,$FC
    .byte $01,$00,$C0,$FC,$01,$00,$D0,$FC,$01,$00,$E0,$FC,$01,$00,$F0,$FC
    .byte $01,$00,$00,$FC,$03,$00
B1F5_80C1:
; data region $3EA0C1-$3EA0D2 (table): bank 1F5: sprite record at $80C1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 80C3
    .byte $00,$00,$00,$00,$00,$00,$B8,$04,$08,$04,$B8,$04,$08,$04
; data region $3EA0D3-$3EA0D3 (unused): byte +$12 of the frame record at $80C1 (frame 1 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$0C,$48,$FC,$01,$00,$58,$FC,$01,$00,$68,$FC,$01,$00,$78,$FC
    .byte $01,$00,$88,$FC,$01,$00,$98,$FC,$01,$00,$A8,$FC,$01,$00,$B8,$FC
    .byte $01,$00,$C8,$FC,$01,$00,$D8,$FC,$01,$00,$E8,$FC,$01,$00
B1F5_8101:
    .byte $F8
B1F5_8102:
    .byte $FC,$05,$00
B1F5_8105:
; data region $3EA105-$3EA116 (table): bank 1F5: sprite record at $8105 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 8107
    .byte $00,$00,$00,$00,$00,$00,$B0,$04,$10,$04,$B0,$04,$10,$04
; data region $3EA117-$3EA117 (unused): byte +$12 of the frame record at $8105 (frame 2 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$0C,$50,$FC,$01,$00,$60,$FC,$01,$00,$70,$FC,$01,$00,$80,$FC
    .byte $01,$00,$90,$FC,$01,$00,$A0,$FC,$01,$00,$B0,$FC,$01,$00,$C0,$FC
    .byte $01,$00,$D0,$FC,$01,$00,$E0,$FC,$01,$00,$F0,$FC,$01,$00,$00,$FC
    .byte $03,$00
B1F5_8149:
; data region $3EA149-$3EA15A (table): bank 1F5: sprite record at $8149 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 814B
    .byte $00,$00,$00,$00,$00,$00,$A8,$04,$08,$04,$A8,$04,$08,$04
; data region $3EA15B-$3EA15B (unused): byte +$12 of the frame record at $8149 (frame 3 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$0B,$58,$FC,$01,$00,$68,$FC,$01,$00,$78,$FC,$01,$00,$88,$FC
    .byte $01,$00,$98,$FC,$01,$00,$A8,$FC,$01,$00,$B8,$FC,$01,$00,$C8,$FC
    .byte $01,$00,$D8,$FC,$01,$00,$E8,$FC,$01,$00,$F8,$FC,$05,$00
B1F5_8189:
; data region $3EA189-$3EA19A (table): bank 1F5: sprite record at $8189 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 818B
    .byte $00,$00,$00,$00,$00,$00,$A0,$04,$10,$04,$A0,$04,$10,$04
; data region $3EA19B-$3EA19B (unused): byte +$12 of the frame record at $8189 (frame 4 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$0B,$60,$FC,$01,$00,$70,$FC,$01,$00,$80,$FC,$01,$00,$90,$FC
    .byte $01,$00,$A0,$FC,$01,$00,$B0,$FC,$01,$00,$C0,$FC,$01,$00,$D0,$FC
    .byte $01,$00,$E0,$FC,$01,$00,$F0,$FC,$01,$00,$00,$FC,$03,$00
B1F5_81C9:
; data region $3EA1C9-$3EA1DA (table): bank 1F5: sprite record at $81C9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 81CB
    .byte $00,$00,$00,$00,$00,$00,$98,$04,$08,$04,$98,$04,$08,$04
; data region $3EA1DB-$3EA1DB (unused): byte +$12 of the frame record at $81C9 (frame 5 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$0A,$68,$FC,$01,$00,$78,$FC,$01,$00,$88,$FC,$01,$00,$98,$FC
    .byte $01,$00,$A8,$FC,$01,$00,$B8,$FC,$01,$00,$C8,$FC,$01,$00,$D8,$FC
    .byte $01,$00,$E8,$FC,$01,$00,$F8,$FC,$05,$00
B1F5_8205:
    .byte $00,$00
    .addr B1F5_89D5             ; 8207
    .byte $00,$00,$00,$00,$00,$00,$90,$04,$10,$04,$90,$04,$10,$04
; data region $3EA217-$3EA217 (unused): byte +$12 of the frame record at $8205 (frame 6 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$0A,$70,$FC,$01,$00,$80,$FC,$01,$00,$90,$FC,$01,$00,$A0,$FC
    .byte $01,$00,$B0,$FC,$01,$00,$C0,$FC,$01,$00,$D0,$FC,$01,$00,$E0,$FC
    .byte $01,$00,$F0,$FC,$01,$00,$00,$FC,$03,$00
B1F5_8241:
; data region $3EA241-$3EA252 (table): bank 1F5: sprite record at $8241 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 8243
    .byte $00,$00,$00,$00,$00,$00,$88,$04,$08,$04,$88,$04,$08,$04
; data region $3EA253-$3EA253 (unused): byte +$12 of the frame record at $8241 (frame 7 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$09,$78,$FC,$01,$00,$88,$FC,$01,$00,$98,$FC,$01,$00,$A8,$FC
    .byte $01,$00,$B8,$FC,$01,$00,$C8,$FC,$01,$00,$D8,$FC,$01,$00,$E8,$FC
    .byte $01,$00,$F8,$FC,$05,$00
B1F5_8279:
; data region $3EA279-$3EA28A (table): bank 1F5: sprite record at $8279 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 827B
    .byte $00,$00,$00,$00,$00,$00,$80,$04,$10,$04,$80,$04,$10,$04
; data region $3EA28B-$3EA28B (unused): byte +$12 of the frame record at $8279 (frame 8 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$09,$80,$FC,$01,$00,$90,$FC,$01,$00,$A0,$FC,$01,$00,$B0,$FC
    .byte $01,$00,$C0,$FC,$01,$00,$D0,$FC,$01,$00,$E0,$FC,$01,$00,$F0,$FC
    .byte $01,$00,$00,$FC,$03,$00
B1F5_82B1:
; data region $3EA2B1-$3EA2C2 (table): bank 1F5: sprite record at $82B1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 82B3
    .byte $00,$00,$00,$00,$00,$00,$78,$04,$08,$04,$78,$04,$08,$04
; data region $3EA2C3-$3EA2C3 (unused): byte +$12 of the frame record at $82B1 (frame 9 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$08,$88,$FC,$01,$00,$98,$FC,$01,$00,$A8,$FC,$01,$00,$B8,$FC
    .byte $01,$00,$C8,$FC,$01,$00,$D8,$FC,$01,$00,$E8,$FC,$01,$00,$F8,$FC
    .byte $05,$00
B1F5_82E5:
; data region $3EA2E5-$3EA2F6 (table): bank 1F5: sprite record at $82E5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 82E7
    .byte $00,$00,$00,$00,$00,$00,$70,$04,$10,$04,$70,$04,$10,$04
; data region $3EA2F7-$3EA2F7 (unused): byte +$12 of the frame record at $82E5 (frame 10 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$08,$90,$FC,$01,$00,$A0,$FC,$01,$00,$B0,$FC,$01,$00,$C0,$FC
    .byte $01,$00,$D0,$FC,$01,$00,$E0,$FC,$01,$00,$F0,$FC,$01,$00,$00,$FC
    .byte $03,$00
B1F5_8319:
    .byte $00,$00
    .addr B1F5_89D5             ; 831B
    .byte $00,$00,$00,$00
; data region $3EA321-$3EA32A (table): bank 1F5: sprite record at $8319 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$68,$04,$08,$04,$68,$04,$08,$04
; data region $3EA32B-$3EA32B (unused): byte +$12 of the frame record at $8319 (frame 11 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$07,$98,$FC,$01,$00,$A8,$FC,$01,$00,$B8,$FC,$01,$00,$C8,$FC
    .byte $01,$00,$D8,$FC,$01,$00,$E8,$FC,$01,$00,$F8,$FC,$05,$00
B1F5_8349:
; data region $3EA349-$3EA35A (table): bank 1F5: sprite record at $8349 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 834B
    .byte $00,$00,$00,$00,$00,$00,$60,$04,$10,$04,$60,$04,$10,$04
; data region $3EA35B-$3EA35B (unused): byte +$12 of the frame record at $8349 (frame 12 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$07,$A0,$FC,$01,$00,$B0,$FC,$01,$00,$C0,$FC,$01,$00,$D0,$FC
    .byte $01,$00,$E0,$FC,$01,$00,$F0,$FC,$01,$00,$00,$FC,$03,$00
B1F5_8379:
; data region $3EA379-$3EA38A (table): bank 1F5: sprite record at $8379 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 837B
    .byte $00,$00,$00,$00,$00,$00,$58,$04,$08,$04,$58,$04,$08,$04
; data region $3EA38B-$3EA38B (unused): byte +$12 of the frame record at $8379 (frame 13 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$06,$A8,$FC,$01,$00,$B8,$FC,$01,$00,$C8,$FC,$01,$00,$D8,$FC
    .byte $01,$00,$E8,$FC,$01,$00,$F8,$FC,$05,$00
B1F5_83A5:
; data region $3EA3A5-$3EA3B6 (table): bank 1F5: sprite record at $83A5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 83A7
    .byte $00,$00,$00,$00,$00,$00,$50,$04,$10,$04,$50,$04,$10,$04
; data region $3EA3B7-$3EA3B7 (unused): byte +$12 of the frame record at $83A5 (frame 14 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$06,$B0,$FC,$01,$00,$C0,$FC,$01,$00,$D0,$FC,$01,$00,$E0,$FC
    .byte $01,$00,$F0,$FC,$01,$00,$00,$FC,$03,$00
B1F5_83D1:
; data region $3EA3D1-$3EA3E2 (table): bank 1F5: sprite record at $83D1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 83D3
    .byte $00,$00,$00,$00,$00,$00,$48,$04,$08,$04,$48,$04,$08,$04
; data region $3EA3E3-$3EA3E3 (unused): byte +$12 of the frame record at $83D1 (frame 15 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$05,$B8,$FC,$01,$00,$C8,$FC,$01,$00,$D8,$FC,$01,$00,$E8,$FC
    .byte $01,$00,$F8,$FC,$05,$00
B1F5_83F9:
; data region $3EA3F9-$3EA40A (table): bank 1F5: sprite record at $83F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 83FB
    .byte $00,$00,$00,$00,$00,$00,$40,$04,$10,$04,$40,$04,$10,$04
; data region $3EA40B-$3EA40B (unused): byte +$12 of the frame record at $83F9 (frame 16 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$05,$C0,$FC,$01,$00,$D0,$FC,$01,$00,$E0,$FC,$01,$00,$F0,$FC
    .byte $01,$00,$00,$FC,$03,$00
B1F5_8421:
; data region $3EA421-$3EA432 (table): bank 1F5: sprite record at $8421 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 8423
    .byte $00,$00,$00,$00,$00,$00,$38,$04,$08,$04,$38,$04,$08,$04
; data region $3EA433-$3EA433 (unused): byte +$12 of the frame record at $8421 (frame 17 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$04,$C8,$FC,$01,$00,$D8,$FC,$01,$00,$E8,$FC,$01,$00,$F8,$FC
    .byte $05,$00
B1F5_8445:
; data region $3EA445-$3EA456 (table): bank 1F5: sprite record at $8445 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 8447
    .byte $00,$00,$00,$00,$00,$00,$30,$04,$10,$04,$30,$04,$10,$04
; data region $3EA457-$3EA457 (unused): byte +$12 of the frame record at $8445 (frame 18 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$04,$D0,$FC,$01,$00,$E0,$FC,$01,$00,$F0,$FC,$01,$00,$00,$FC
    .byte $03,$00
B1F5_8469:
; data region $3EA469-$3EA47A (table): bank 1F5: sprite record at $8469 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 846B
    .byte $00,$00,$00,$00,$00,$00,$28,$04,$08,$04,$28,$04,$08,$04
; data region $3EA47B-$3EA47B (unused): byte +$12 of the frame record at $8469 (frame 19 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$03,$D8,$FC,$01,$00,$E8,$FC,$01,$00,$F8,$FC,$05,$00
B1F5_8489:
; data region $3EA489-$3EA49A (table): bank 1F5: sprite record at $8489 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 848B
    .byte $00,$00,$00,$00,$00,$00,$20,$04,$10,$04,$20,$04,$10,$04
; data region $3EA49B-$3EA49B (unused): byte +$12 of the frame record at $8489 (frame 20 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$03,$E0,$FC,$01,$00,$F0,$FC,$01,$00,$00,$FC,$03,$00
B1F5_84A9:
; data region $3EA4A9-$3EA4BA (table): bank 1F5: sprite record at $84A9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 84AB
    .byte $00,$00,$00,$00,$00,$00,$18,$04,$08,$04,$18,$04,$08,$04
; data region $3EA4BB-$3EA4BB (unused): byte +$12 of the frame record at $84A9 (frame 21 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$02,$E8,$FC,$01,$00,$F8,$FC,$05,$00
B1F5_84C5:
; data region $3EA4C5-$3EA4D6 (table): bank 1F5: sprite record at $84C5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 84C7
    .byte $00,$00,$00,$00,$00,$00,$10,$04,$10,$04,$10,$04,$10,$04
; data region $3EA4D7-$3EA4D7 (unused): byte +$12 of the frame record at $84C5 (frame 22 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$02,$F0,$FC,$01,$00,$00,$FC,$03,$00
B1F5_84E1:
; data region $3EA4E1-$3EA4F2 (table): bank 1F5: sprite record at $84E1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 84E3
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA4F3-$3EA4F3 (unused): byte +$12 of the frame record at $84E1 (frame 23 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$01,$F8,$FC,$05,$00
B1F5_84F9:
; data region $3EA4F9-$3EA4FF (table): bank 1F5: sprite record at $84F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 84FB
    .byte $00,$00,$00,$00,$00,$00,$00,$04,$10,$04,$00,$04,$10,$04
; data region $3EA50B-$3EA50B (unused): byte +$12 of the frame record at $84F9 (frame 24 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$01,$00,$FC,$03,$00
B1F5_8511:
    .byte $00,$00
    .addr B1F5_89D5             ; 8513
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08
; data region $3EA523-$3EA523 (unused): byte +$12 of the frame record at $8511 (frame 25 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$04,$F0,$F8,$07,$00,$F0,$00,$09,$00,$00,$F8,$0B,$00,$00,$00
    .byte $0D,$00
B1F5_8535:
; data region $3EA535-$3EA546 (table): bank 1F5: sprite record at $8535 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 8537
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $3EA547-$3EA547 (unused): byte +$12 of the frame record at $8535 (frame 26 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$08,$F0,$F0,$0F,$00,$F0,$F8,$11,$00,$F0,$00,$13,$00,$F0,$08
    .byte $15,$00,$00,$F0,$17,$00,$00,$F8,$19,$00,$00,$00,$1B,$00,$00,$08
    .byte $1D,$00
B1F5_8569:
; data region $3EA569-$3EA57A (table): bank 1F5: sprite record at $8569 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 856B
    .byte $00,$00,$00,$00,$00,$00,$10,$18,$10,$18,$10,$18,$10,$18
; data region $3EA57B-$3EA57B (unused): byte +$12 of the frame record at $8569 (frame 27 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$0C,$F0,$E8,$1F,$00,$F0,$F0,$21,$00,$F0,$F8,$23,$00,$F0,$00
    .byte $25,$00,$F0,$08,$27,$00,$F0,$10,$29,$00,$00,$E8,$2B,$00,$00,$F0
    .byte $2D,$00,$00,$F8,$2F,$00,$00,$00,$31,$00,$00,$08,$33,$00,$00,$10
    .byte $35,$00
B1F5_85AD:
; data region $3EA5AD-$3EA5BE (table): bank 1F5: sprite record at $85AD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 85AF
    .byte $00,$00,$00,$00,$00,$00,$20,$20,$20,$20,$20,$20,$20,$20
; data region $3EA5BF-$3EA5BF (unused): byte +$12 of the frame record at $85AD (frame 28 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$1B,$E0,$E0,$37,$00,$E0,$E8,$39,$00,$E0,$F0,$3B,$00,$E0,$F8
    .byte $3D,$00,$E0,$00,$3F,$00,$E0,$08,$01,$04,$E0,$10,$03,$04,$F0,$E0
    .byte $05,$04,$F0,$E8,$07,$04,$F0,$F0,$09,$04,$F0,$F8,$0B,$04,$F0,$00
    .byte $0D,$04,$F0,$08,$0F,$04,$F0,$10,$11,$04,$F0,$18,$13,$04,$00,$E0
    .byte $15,$04,$00,$E8,$17,$04,$00,$F0,$19,$04,$00,$F8,$1B,$04,$00,$00
    .byte $1D,$04,$00,$08,$1F,$04,$00,$10,$21,$04,$10,$E8,$23,$04,$10,$F0
    .byte $25,$04,$10,$F8,$27,$04,$10,$00,$29,$04,$10,$08,$2B,$04
B1F5_862D:
; data region $3EA62D-$3EA63E (table): bank 1F5: sprite record at $862D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 862F
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $3EA63F-$3EA63F (unused): byte +$12 of the frame record at $862D (frame 29 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$06,$F0,$F4,$2D,$04,$F0,$FC,$2F,$04,$F0,$04,$31,$04,$00,$F4
    .byte $33,$04,$00,$FC,$35,$04,$00,$04,$37,$04
B1F5_8659:
; data region $3EA659-$3EA66A (table): bank 1F5: sprite record at $8659 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 865B
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14
; data region $3EA66B-$3EA66B (unused): byte +$12 of the frame record at $8659 (frame 30 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$05,$F8,$EC,$39,$04,$F8,$F4,$3B,$04,$F8,$FC,$3D,$04,$F8,$04
    .byte $3F,$04,$F8,$0C,$01,$08
B1F5_8681:
; data region $3EA681-$3EA692 (table): bank 1F5: sprite record at $8681 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 8683
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA693-$3EA693 (unused): byte +$12 of the frame record at $8681 (frame 31 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$01,$F8,$FC,$03,$08
B1F5_8699:
; data region $3EA699-$3EA6AA (table): bank 1F5: sprite record at $8699 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 869B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA6AB-$3EA6AB (unused): byte +$12 of the frame record at $8699 (frame 32 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA6AC-$3EA6B0 (sprite): bank 1F5: sprite record at $8699 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$F8,$FC,$05,$08
B1F5_86B1:
; data region $3EA6B1-$3EA6C2 (table): bank 1F5: sprite record at $86B1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 86B3
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA6C3-$3EA6C3 (unused): byte +$12 of the frame record at $86B1 (frame 33 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA6C4-$3EA6C8 (sprite): bank 1F5: sprite record at $86B1 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$F8,$FC,$07,$08
B1F5_86C9:
; data region $3EA6C9-$3EA6DA (table): bank 1F5: sprite record at $86C9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 86CB
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA6DB-$3EA6DB (unused): byte +$12 of the frame record at $86C9 (frame 34 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA6DC-$3EA6E0 (sprite): bank 1F5: sprite record at $86C9 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$F8,$FC,$09,$08
B1F5_86E1:
; data region $3EA6E1-$3EA6F2 (table): bank 1F5: sprite record at $86E1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 86E3
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA6F3-$3EA6F3 (unused): byte +$12 of the frame record at $86E1 (frame 35 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA6F4-$3EA6F8 (sprite): bank 1F5: sprite record at $86E1 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$F8,$FC,$0B,$08
B1F5_86F9:
; data region $3EA6F9-$3EA70A (table): bank 1F5: sprite record at $86F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 86FB
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA70B-$3EA70B (unused): byte +$12 of the frame record at $86F9 (frame 36 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA70C-$3EA710 (sprite): bank 1F5: sprite record at $86F9 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$F8,$FC,$0D,$08
B1F5_8711:
; data region $3EA711-$3EA722 (table): bank 1F5: sprite record at $8711 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 8713
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C
; data region $3EA723-$3EA723 (unused): byte +$12 of the frame record at $8711 (frame 37 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$03,$F8,$F4,$0F,$08,$F8,$FC,$11,$08,$F8,$04,$13,$08
B1F5_8731:
; data region $3EA731-$3EA742 (table): bank 1F5: sprite record at $8731 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 8733
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10
; data region $3EA743-$3EA743 (unused): byte +$12 of the frame record at $8731 (frame 38 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$04,$F8,$F0,$15,$08,$F8,$F8,$17,$08,$F8,$00,$19,$08,$F8,$08
    .byte $1B,$08
B1F5_8755:
; data region $3EA755-$3EA766 (table): bank 1F5: sprite record at $8755 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 8757
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10
; data region $3EA767-$3EA767 (unused): byte +$12 of the frame record at $8755 (frame 39 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$04,$F8,$F0,$1D,$08,$F8,$F8,$1F,$08,$F8,$00,$21,$08,$F8,$08
    .byte $23,$08
B1F5_8779:
; data region $3EA779-$3EA78A (table): bank 1F5: sprite record at $8779 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 877B
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14
; data region $3EA78B-$3EA78B (unused): byte +$12 of the frame record at $8779 (frame 40 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA78C-$3EA7A0 (sprite): bank 1F5: sprite record at $8779 (pointer table at $8001): count byte at +$13 and 5 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $05,$F8,$EC,$25,$08,$F8,$F4,$27,$08,$F8,$FC,$29,$08,$F8,$04,$2B
    .byte $08,$F8,$0C,$2D,$08
B1F5_87A1:
; data region $3EA7A1-$3EA7B2 (table): bank 1F5: sprite record at $87A1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 87A3
    .byte $00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20
; data region $3EA7B3-$3EA7B3 (unused): byte +$12 of the frame record at $87A1 (frame 41 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA7B4-$3EA7D4 (sprite): bank 1F5: sprite record at $87A1 (pointer table at $8001): count byte at +$13 and 8 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $08,$F8,$E0,$2F,$08,$F8,$E8,$31,$08,$F8,$F0,$33,$08,$F8,$F8,$35
    .byte $08,$F8,$00,$37,$08,$F8,$08,$39,$08,$F8,$10,$3B,$08,$F8,$18,$3D
    .byte $08
B1F5_87D5:
; data region $3EA7D5-$3EA7E6 (table): bank 1F5: sprite record at $87D5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 87D7
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10
; data region $3EA7E7-$3EA7E7 (unused): byte +$12 of the frame record at $87D5 (frame 42 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA7E8-$3EA7F8 (sprite): bank 1F5: sprite record at $87D5 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F0,$3F,$08,$F8,$F8,$01,$0C,$F8,$00,$03,$0C,$F8,$08,$05
    .byte $0C
B1F5_87F9:
; data region $3EA7F9-$3EA80A (table): bank 1F5: sprite record at $87F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 87FB
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10
; data region $3EA80B-$3EA80B (unused): byte +$12 of the frame record at $87F9 (frame 43 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA80C-$3EA81C (sprite): bank 1F5: sprite record at $87F9 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F0,$07,$0C,$F8,$F8,$09,$0C,$F8,$00,$39,$04,$F8,$08,$0B
    .byte $0C
B1F5_881D:
; data region $3EA81D-$3EA82E (table): bank 1F5: sprite record at $881D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 881F
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C
; data region $3EA82F-$3EA82F (unused): byte +$12 of the frame record at $881D (frame 44 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$03,$F8,$F4,$0D,$0C,$F8,$FC,$0F,$0C,$F8,$04,$0D,$4C
B1F5_883D:
; data region $3EA83D-$3EA84E (table): bank 1F5: sprite record at $883D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 883F
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C
; data region $3EA84F-$3EA84F (unused): byte +$12 of the frame record at $883D (frame 45 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$03,$F8,$F4,$11,$0C,$F8,$FC,$13,$0C,$F8,$04,$15,$0C
B1F5_885D:
; data region $3EA85D-$3EA86E (table): bank 1F5: sprite record at $885D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 885F
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C
; data region $3EA86F-$3EA86F (unused): byte +$12 of the frame record at $885D (frame 46 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$03,$F8,$F4,$0D,$8C,$F8,$FC,$0F,$8C,$F8,$04,$0D,$CC
B1F5_887D:
; data region $3EA87D-$3EA88E (table): bank 1F5: sprite record at $887D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 887F
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C
; data region $3EA88F-$3EA88F (unused): byte +$12 of the frame record at $887D (frame 47 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA890-$3EA89C (sprite): bank 1F5: sprite record at $887D (pointer table at $8001): count byte at +$13 and 3 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $03,$F8,$F4,$15,$4C,$F8,$FC,$13,$4C,$F8,$04,$11,$4C
B1F5_889D:
; data region $3EA89D-$3EA8AE (table): bank 1F5: sprite record at $889D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 889F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA8AF-$3EA8AF (unused): byte +$12 of the frame record at $889D (frame 48 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA8B0-$3EA8B4 (sprite): bank 1F5: sprite record at $889D (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$F8,$FC,$17,$0C
B1F5_88B5:
; data region $3EA8B5-$3EA8C6 (table): bank 1F5: sprite record at $88B5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 88B7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA8C7-$3EA8C7 (unused): byte +$12 of the frame record at $88B5 (frame 49 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA8C8-$3EA8CC (sprite): bank 1F5: sprite record at $88B5 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$F8,$FC,$19,$0C
B1F5_88CD:
; data region $3EA8CD-$3EA8DE (table): bank 1F5: sprite record at $88CD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 88CF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA8DF-$3EA8DF (unused): byte +$12 of the frame record at $88CD (frame 50 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA8E0-$3EA8E4 (sprite): bank 1F5: sprite record at $88CD (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$F8,$FC,$1B,$0C
B1F5_88E5:
; data region $3EA8E5-$3EA8F6 (table): bank 1F5: sprite record at $88E5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 88E7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA8F7-$3EA8F7 (unused): byte +$12 of the frame record at $88E5 (frame 51 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA8F8-$3EA8FC (sprite): bank 1F5: sprite record at $88E5 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$F8,$FC,$1D,$0C
B1F5_88FD:
; data region $3EA8FD-$3EA8FF (table): bank 1F5: sprite record at $88FD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 88FF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA90F-$3EA90F (unused): byte +$12 of the frame record at $88FD (frame 52 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B,$01,$F8,$FC,$1F,$0C
B1F5_8915:
; data region $3EA915-$3EA926 (table): bank 1F5: sprite record at $8915 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 8917
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA927-$3EA927 (unused): byte +$12 of the frame record at $8915 (frame 53 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA928-$3EA92C (sprite): bank 1F5: sprite record at $8915 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$F8,$FC,$21,$0C
B1F5_892D:
; data region $3EA92D-$3EA93E (table): bank 1F5: sprite record at $892D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 892F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA93F-$3EA93F (unused): byte +$12 of the frame record at $892D (frame 54 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA940-$3EA944 (sprite): bank 1F5: sprite record at $892D (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$F8,$FC,$23,$0C
B1F5_8945:
; data region $3EA945-$3EA956 (table): bank 1F5: sprite record at $8945 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 8947
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA957-$3EA957 (unused): byte +$12 of the frame record at $8945 (frame 55 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA958-$3EA95C (sprite): bank 1F5: sprite record at $8945 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$F8,$FC,$25,$0C
B1F5_895D:
; data region $3EA95D-$3EA96E (table): bank 1F5: sprite record at $895D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 895F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA96F-$3EA96F (unused): byte +$12 of the frame record at $895D (frame 56 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA970-$3EA974 (sprite): bank 1F5: sprite record at $895D (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$F8,$FC,$27,$0C
B1F5_8975:
; data region $3EA975-$3EA986 (table): bank 1F5: sprite record at $8975 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 8977
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3EA987-$3EA987 (unused): byte +$12 of the frame record at $8975 (frame 57 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA988-$3EA98C (sprite): bank 1F5: sprite record at $8975 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$F8,$FC,$29,$0C
B1F5_898D:
; data region $3EA98D-$3EA99E (table): bank 1F5: sprite record at $898D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 898F
    .byte $00,$00,$00,$00,$00,$00,$08,$1C,$08,$1C,$08,$1C,$08,$1C
; data region $3EA99F-$3EA99F (unused): byte +$12 of the frame record at $898D (frame 58 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA9A0-$3EA9BC (sprite): bank 1F5: sprite record at $898D (pointer table at $8001): count byte at +$13 and 7 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $07,$F8,$E4,$39,$08,$F8,$EC,$2B,$0C,$F8,$F4,$2D,$0C,$F8,$FC,$2F
    .byte $0C,$F8,$04,$31,$0C,$F8,$0C,$33,$0C,$F8,$14,$35,$0C
B1F5_89BD:
; data region $3EA9BD-$3EA9CE (table): bank 1F5: sprite record at $89BD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B1F5_89D5             ; 89BF
    .byte $00,$00,$00,$00,$00,$00,$00,$04,$10,$04,$00,$04,$10,$04
; data region $3EA9CF-$3EA9CF (unused): byte +$12 of the frame record at $89BD (frame 59 of the table at $8001), $7B in every record of this bank: the field between the hitbox bytes +$0A-$11 (SetObjectHitbox) and the sprite count +$13 (DrawSpriteRecord); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $7B
; data region $3EA9D0-$3EA9D4 (sprite): bank 1F5: sprite record at $89BD (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$00,$FC,$05,$00
B1F5_89D5:
    .byte $09,$15,$03,$2A,$27,$17,$16,$35,$23,$0E,$07,$20,$06,$0B,$28,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
StopAllSounds:
; clears the six channels' sound numbers, then SilenceAPU
    LDA #$00                    ; 8A15
    STX SndPtr                  ; 8A17
    TAX                         ; 8A19
B1F5_8A1A:
    STA SndChanSound,X          ; 8A1A
    INX                         ; 8A1D
    CPX #$06                    ; 8A1E
    BCC B1F5_8A1A               ; 8A20
    STA SndFrameDivider         ; 8A22
    LDX SndPtr                  ; 8A25
SilenceAPU:
; SND_CHN, triangle off, volume $30 on both squares and the noise, sweep $7F
    LDA #$0B                    ; 8A27
    STA SND_CHN                 ; 8A29
    LDA #$00                    ; 8A2C
    STA TRI_LINEAR              ; 8A2E
    LDA #$0F                    ; 8A31
    STA SND_CHN                 ; 8A33
    LDA #$30                    ; 8A36
    STA SQ1_VOL                 ; 8A38
    JSR SoundRegisterDelay      ; 8A3B
    STA SQ2_VOL                 ; 8A3E
    JSR SoundRegisterDelay      ; 8A41
    STA NOISE_VOL               ; 8A44
    JSR SoundRegisterDelay      ; 8A47
    LDA #$7F                    ; 8A4A
    JSR SoundRegisterDelay      ; 8A4C
    STA SQ1_SWEEP               ; 8A4F
    JSR SoundRegisterDelay      ; 8A52
    STA SQ2_SWEEP               ; 8A55
    RTS                         ; 8A58
StartSound:
; sound number A ($28 and up first StopAllSounds): for each channel in its header whose current sound number is not higher, sets the stream pointer and resets the channel state
    STA SndCurSound             ; 8A59
    CMP #$37                    ; 8A5C
    BCC B1F5_8A63               ; 8A5E
    JMP PlayDmcSample           ; 8A60
B1F5_8A63:
    CMP #$28                    ; 8A63
    BCC B1F5_8A6A               ; 8A65
    JSR StopAllSounds           ; 8A67
B1F5_8A6A:
    JMP StartSoundTracks        ; 8A6A
StartSoundTracks:
; sound driver: the sound's track list from a pointer table; each track whose sound outranks the channel's current one gets the channel (same code as StartSoundTracks in other games)
    STX SndScratch              ; 8A6D
    STY SndScratch+1            ; 8A6F
    LDA SndCurSound             ; 8A71
    ASL A                       ; 8A74
    TAY                         ; 8A75
    LDA B1F5_9AE0,Y             ; 8A76
    STA SndHeaderPtr            ; 8A79
    INY                         ; 8A7B
    LDA B1F5_9AE0,Y             ; 8A7C
    STA SndHeaderPtr+1          ; 8A7F
    LDY #$00                    ; 8A81
    LDA (SndHeaderPtr),Y        ; 8A83
    STA SndTrackCount           ; 8A85
B1F5_8A87:
    INY                         ; 8A87
    LDA (SndHeaderPtr),Y        ; 8A88
    TAX                         ; 8A8A
    LDA SndCurSound             ; 8A8B
    CMP SndChanSound,X          ; 8A8E
    BCS B1F5_8A98               ; 8A91
    INY                         ; 8A93
; data region $3EAA94-$3EAA97 (code): bank 1F5 $8A94-$8A98: reached from the not-taken side of BCS $8A91
    INY                         ; 8A94
    JMP B1F5_8AFE               ; 8A95
B1F5_8A98:
    INY                         ; 8A98
    LDA (SndHeaderPtr),Y        ; 8A99
    STA SndStreamLo,X           ; 8A9B
    STA SndTrackPtr             ; 8A9E
    INY                         ; 8AA0
    LDA (SndHeaderPtr),Y        ; 8AA1
    STA SndStreamHi,X           ; 8AA3
    STA SndTrackPtr+1           ; 8AA6
    LDA #$00                    ; 8AA8
    STA SndLoopCount,X          ; 8AAA
    LDA #$01                    ; 8AAD
    STA SndNoteTimer,X          ; 8AAF
    CPX #$03                    ; 8AB2
    BEQ B1F5_8AE2               ; 8AB4
    LDA #$F8                    ; 8AB6
    STA SndPeriodHiLast,X       ; 8AB8
    CPX #$05                    ; 8ABB
    BEQ B1F5_8AE2               ; 8ABD
    LDA #$00                    ; 8ABF
    STA SndChanMode,X           ; 8AC1
    STA SndVolumeLimit,X        ; 8AC4
    STA SndPeriodOffset,X       ; 8AC7
    CPX #$04                    ; 8ACA
    BEQ B1F5_8AE2               ; 8ACC
    STA SndTranspose,X          ; 8ACE
    CPX #$02                    ; 8AD1
    BEQ B1F5_8AE2               ; 8AD3
    STA SndAltDuty,X            ; 8AD5
    LDA #$01                    ; 8AD8
    STA SndPitchEnvDelay,X      ; 8ADA
    LDA #$80                    ; 8ADD
    STA SndEchoMode,X           ; 8ADF
B1F5_8AE2:
    STY SndPtr                  ; 8AE2
    LDY #$00                    ; 8AE4
    LDA (SndTrackPtr),Y         ; 8AE6
    INY                         ; 8AE8
    CMP #$10                    ; 8AE9
    BCC B1F5_8AF2               ; 8AEB
    CPX #$04                    ; 8AED
    BEQ B1F5_8AF2               ; 8AEF
    DEY                         ; 8AF1
B1F5_8AF2:
    TYA                         ; 8AF2
    STA SndChanFlags,X          ; 8AF3
    LDY SndPtr                  ; 8AF6
    LDA SndCurSound             ; 8AF8
    STA SndChanSound,X          ; 8AFB
B1F5_8AFE:
    DEC SndTrackCount           ; 8AFE
    BMI B1F5_8B05               ; 8B00
    JMP B1F5_8A87               ; 8B02
B1F5_8B05:
    LDX SndScratch              ; 8B05
    LDY SndScratch+1            ; 8B07
    RTS                         ; 8B09
; data region $3EAB0A-$3EAB0A (unused): bank 1F5 $8B0A: first byte (STA opcode) of the sound driver's mute routine at $8B0A (STA $055D / CMP #$00 / BEQ $8B14 / JMP $8A27 / LDA $050B / BNE $8B25 / LDA $0507 / BEQ $8B25 / LDX #$00 / LDY #$00 / JSR $8B30 / RTS; the rest is noted at $8B0B); its only caller is the JSR $8B0A at $8B74 in the sound driver's frame-divider entry $8B56 (LDA $056A / BEQ / INC ... RTS, then at $8B6C the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 1F0-1F7 gives $8B56 or $8B6C (the live driver enters at $8B77, the instruction after that JSR), and none gives an address inside the routine; the read flag in the log is only the discarded read after the RTS at $8B09
    .byte $8D
; data region $3EAB0B-$3EAB25 (unused): code: ApplySoundMute ($8B0A: STA $055D / CMP #0 / BEQ / JMP $8A27 / ... JSR $8B30 / RTS), the same code as ApplySoundMute in Fungi (file $0580F6) and Bird Craze ($2CA779); its only caller is the JSR $8B0A at $8B74 in the uncalled entry at $8B56
    .byte $5D,$05,$C9,$00,$F0,$03,$4C,$27,$8A,$AD,$0B,$05,$D0,$0C,$AD,$07
    .byte $05,$F0,$07,$A2,$00,$A0,$00,$20,$30,$8B,$60
B1F5_8B26:
    LDA #$30                    ; 8B26
    STA SQ1_VOL,X               ; 8B28
    JSR SoundRegisterDelay      ; 8B2B
    BNE B1F5_8B42               ; 8B2E
RestoreMusicChannel:
; sound driver: when an effect channel ends, rewrites the music channel's volume and period registers unless it is resting (same code as RestoreMusicChannel in other games)
    LDA SndChanFlags,X          ; 8B30
    AND #$41                    ; 8B33
    ORA SndMuteFlag             ; 8B35
    BNE B1F5_8B26               ; 8B38
    LDA SndChanVolume,X         ; 8B3A
    JSR ApplyChannelVolume      ; 8B3D
    LDX #$00                    ; 8B40
B1F5_8B42:
    LDA SndPeriodLoLast,X       ; 8B42
    STA SQ1_LO,Y                ; 8B45
    JSR SoundRegisterDelay      ; 8B48
    LDA SndPeriodHiLast,X       ; 8B4B
    ORA #$08                    ; 8B4E
    STA SQ1_HI,Y                ; 8B50
    JMP SoundRegisterDelay      ; 8B53
; data region $3EAB56-$3EAB76 (unused): code: the sound driver's frame-divider entry ($8B56: LDA $056A / BEQ / INC $0570 ... RTS, then the mute check with JSR $8B0A) that falls into the channel update at $8B77, the same code as the never-run entry at $8142 in Fungi and $87C4 in Bird Craze; no JSR/JMP or pointer to $8B56 in the module's banks
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$0A
    .byte $8B
UpdateSoundChannels:
; UpdateSoundChannel for each of the six channels that has a sound number
    LDX #$00                    ; 8B77
    LDY #$00                    ; 8B79
B1F5_8B7B:
    STX SndCurChannel           ; 8B7B
    STY SndCurRegOffset         ; 8B7E
    LDA SndChanSound,X          ; 8B81
    BEQ B1F5_8B89               ; 8B84
    JSR UpdateSoundChannel      ; 8B86
B1F5_8B89:
    INX                         ; 8B89
    CPX #$06                    ; 8B8A
    BEQ B1F5_8B95               ; 8B8C
    LDA B1F5_97DB,X             ; 8B8E
    TAY                         ; 8B91
    JMP B1F5_8B7B               ; 8B92
B1F5_8B95:
    RTS                         ; 8B95
UpdateSoundChannel:
; counts down the channel's note time; at zero runs its stream (RunSoundStream), otherwise steps the envelope
    JSR SelectSoundStubY        ; 8B96
    LDA SndMuteFlag             ; 8B99
    BEQ B1F5_8BA5               ; 8B9C
    LDA SndChanSound,X          ; 8B9E
    CMP #$27                    ; 8BA1
    BNE B1F5_8B95               ; 8BA3
B1F5_8BA5:
    DEC SndNoteTimer,X          ; 8BA5
    BNE B1F5_8BBC               ; 8BA8
    LDY #$00                    ; 8BAA
    LDA SndStreamLo,X           ; 8BAC
    STA SndStreamPtr            ; 8BAF
    LDA SndStreamHi,X           ; 8BB1
    STA SndStreamPtr+1          ; 8BB4
    LDA SndChanFlags,X          ; 8BB6
    JMP RunSoundStream          ; 8BB9
B1F5_8BBC:
    CPX #$02                    ; 8BBC
    BEQ B1F5_8C31               ; 8BBE
    BCS B1F5_8B95               ; 8BC0
    LDA SndChanFlags,X          ; 8BC2
    AND #$41                    ; 8BC5
    BNE B1F5_8B95               ; 8BC7
    LDA SndEchoMode,X           ; 8BC9
    BMI B1F5_8BF2               ; 8BCC
    LDA SndChanTempo,X          ; 8BCE
    STA SndPtr                  ; 8BD1
    LDA SndEchoMode,X           ; 8BD3
    AND #$10                    ; 8BD6
    BEQ B1F5_8BDF               ; 8BD8
    LDA SndPtr                  ; 8BDA
    ASL A                       ; 8BDC
    STA SndPtr                  ; 8BDD
B1F5_8BDF:
    LDA SndNoteTimer,X          ; 8BDF
B1F5_8BE2:
    SEC                         ; 8BE2
    SBC SndPtr                  ; 8BE3
    BEQ B1F5_8C21               ; 8BE5
    BCS B1F5_8BE2               ; 8BE7
B1F5_8BE9:
    LDA SndChanFlags,X          ; 8BE9
    AND #$06                    ; 8BEC
    CMP #$06                    ; 8BEE
    BEQ B1F5_8C01               ; 8BF0
B1F5_8BF2:
    LDA SndChanMode,X           ; 8BF2
    AND #$10                    ; 8BF5
    BEQ B1F5_8C01               ; 8BF7
    DEC SndPitchEnvDelay,X      ; 8BF9
    BNE B1F5_8C01               ; 8BFC
    INC SndPitchEnvDelay,X      ; 8BFE
B1F5_8C01:
    DEC SndVolEnvDelay,X        ; 8C01
    BNE B1F5_8C20               ; 8C04
    INC SndVolEnvDelay,X        ; 8C06
    JSR CheckNoteRelease        ; 8C09
    LDA SndChanFlags,X          ; 8C0C
    AND #$06                    ; 8C0F
    TAY                         ; 8C11
    LDA B1F5_97E1,Y             ; 8C12
    STA SndPtr                  ; 8C15
    INY                         ; 8C17
    LDA B1F5_97E1,Y             ; 8C18
    STA SndPtr+1                ; 8C1B
    JMP (SndPtr)                ; 8C1D
B1F5_8C20:
    RTS                         ; 8C20
B1F5_8C21:
    LDA SndNotePeriodLo,X       ; 8C21
    STA SndPeriod               ; 8C24
    LDA SndNotePeriodHi,X       ; 8C26
    STA SndPeriod+1             ; 8C29
    JSR StorePeriodHistory      ; 8C2B
    JMP B1F5_8BE9               ; 8C2E
B1F5_8C31:
    INC SndTriangleTick         ; 8C31
    LDA SndTriangleTick         ; 8C34
    AND #$40                    ; 8C37
    BNE B1F5_8C5C               ; 8C39
    LDA SndTriangleTick         ; 8C3B
    AND #$0F                    ; 8C3E
    BNE B1F5_8C5C               ; 8C40
    LDA SndNoteLevel,X          ; 8C42
    BEQ B1F5_8C5C               ; 8C45
    CMP #$80                    ; 8C47
    BCS B1F5_8C5C               ; 8C49
    LDA SndTriLinear            ; 8C4B
    SEC                         ; 8C4E
    SBC #$40                    ; 8C4F
    BCC B1F5_8C5C               ; 8C51
    STA SndTriLinear            ; 8C53
    STA TRI_LINEAR              ; 8C56
    JSR SoundRegisterDelay      ; 8C59
B1F5_8C5C:
    RTS                         ; 8C5C
StepVolumeEnvelope:
; reads the channel's envelope from a table (commands $FB-$FF loop it) and sets the volume
    LDA SndVolEnvelope,X        ; 8C5D
    ASL A                       ; 8C60
    TAY                         ; 8C61
    LDA B1F5_9859,Y             ; 8C62
    STA SndPtr                  ; 8C65
    INY                         ; 8C67
    LDA B1F5_9859,Y             ; 8C68
    STA SndPtr+1                ; 8C6B
B1F5_8C6D:
    LDA SndVolEnvStep,X         ; 8C6D
    TAY                         ; 8C70
    LDA (SndPtr),Y              ; 8C71
    CMP #$FB                    ; 8C73
    BCS B1F5_8CD2               ; 8C75
    CMP #$10                    ; 8C77
    BCC B1F5_8C82               ; 8C79
    LSR A                       ; 8C7B
    LSR A                       ; 8C7C
    LSR A                       ; 8C7D
    LSR A                       ; 8C7E
    STA SndVolEnvDelay,X        ; 8C7F
B1F5_8C82:
    INC SndVolEnvStep,X         ; 8C82
    LDA (SndPtr),Y              ; 8C85
    AND #$0F                    ; 8C87
    BEQ SetChannelVolume        ; 8C89
    SEC                         ; 8C8B
    SBC SndVolumeDrop,X         ; 8C8C
    BCC B1F5_8C95               ; 8C8F
    BEQ B1F5_8C95               ; 8C91
    BNE SetChannelVolume        ; 8C93
B1F5_8C95:
    LDA #$01                    ; 8C95
SetChannelVolume:
; stores A as the channel volume, then ApplyChannelVolume
    STA SndChanVolume,X         ; 8C97
ApplyChannelVolume:
; volume minus the channel's attenuation, ORed with its duty bits, written to its volume register
    ORA SndChanVolume,X         ; 8C9A
    BEQ B1F5_8CA7               ; 8C9D
    SEC                         ; 8C9F
    SBC SndVolumeLimit,X        ; 8CA0
    BCC B1F5_8CC4               ; 8CA3
    BEQ B1F5_8CC4               ; 8CA5
B1F5_8CA7:
    STA SndPtr                  ; 8CA7
    LDA SndChanMode,X           ; 8CA9
    AND #$20                    ; 8CAC
    BNE B1F5_8CC8               ; 8CAE
    LDA SndPtr                  ; 8CB0
    ORA SndChanDuty,X           ; 8CB2
B1F5_8CB5:
    JSR GetChannelRegister      ; 8CB5
    BCS B1F5_8CC0               ; 8CB8
    STA SQ1_VOL,X               ; 8CBA
    JSR SoundRegisterDelay      ; 8CBD
B1F5_8CC0:
    LDX SndCurChannel           ; 8CC0
    RTS                         ; 8CC3
B1F5_8CC4:
    LDA #$01                    ; 8CC4
    BNE B1F5_8CA7               ; 8CC6
B1F5_8CC8:
    LDA SndAltDuty,X            ; 8CC8
    AND #$F0                    ; 8CCB
    ORA SndPtr                  ; 8CCD
    JMP B1F5_8CB5               ; 8CCF
B1F5_8CD2:
    CMP #$FE                    ; 8CD2
    BEQ B1F5_8CE4               ; 8CD4
    BCS B1F5_8D57               ; 8CD6
    INC SndVolEnvStep,X         ; 8CD8
    LDA SndVolEnvStep,X         ; 8CDB
    STA SndVolEnvLoopStep,X     ; 8CDE
    JMP B1F5_8C6D               ; 8CE1
B1F5_8CE4:
    INY                         ; 8CE4
    INC SndVolEnvLoopCount,X    ; 8CE5
    LDA (SndPtr),Y              ; 8CE8
    CMP SndVolEnvLoopCount,X    ; 8CEA
    BNE B1F5_8D00               ; 8CED
    LDA #$00                    ; 8CEF
    STA SndVolEnvLoopCount,X    ; 8CF1
    STA SndVolEnvLoopStep,X     ; 8CF4
    INC SndVolEnvStep,X         ; 8CF7
    INC SndVolEnvStep,X         ; 8CFA
    JMP B1F5_8C6D               ; 8CFD
B1F5_8D00:
    LDA SndVolEnvLoopStep,X     ; 8D00
    STA SndVolEnvStep,X         ; 8D03
    JMP B1F5_8C6D               ; 8D06
B1F5_8D09:
; data region $3EAD09-$3EAD1C (code): sound driver code, reached from the jump tables at $97E1, $97E9, $97F5, $9407 or from decoded driver code by branches and calls
    DEC SndVolEnvStep,X         ; 8D09
    BMI B1F5_8D57               ; 8D0C
    DEC SndChanVolume,X         ; 8D0E
    BMI B1F5_8D19               ; 8D11
    LDA SndChanVolume,X         ; 8D13
    JMP SetChannelVolume        ; 8D16
B1F5_8D19:
    INC SndChanVolume,X         ; 8D19
    RTS                         ; 8D1C
B1F5_8D1D:
    LDA SndChanFlags,X          ; 8D1D
    AND #$02                    ; 8D20
    BNE B1F5_8D6E               ; 8D22
CheckNoteRelease:
; when the note time left drops below the release time, sets the release bits of the channel flags
    LDA SndChanFlags,X          ; 8D24
    AND #$06                    ; 8D27
    CMP #$06                    ; 8D29
    BEQ B1F5_8D61               ; 8D2B
    LDA SndNoteTimer,X          ; 8D2D
    CMP SndReleaseTime,X        ; 8D30
    BCS B1F5_8D61               ; 8D33
    LDA SndChanFlags,X          ; 8D35
    ORA #$06                    ; 8D38
    STA SndChanFlags,X          ; 8D3A
    LDA SndAltDuty,X            ; 8D3D
    AND #$0C                    ; 8D40
    BNE B1F5_8D62               ; 8D42
    JMP SetAltDutyFlagFromBit1  ; 8D44
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel flags when bit 1 of the channel's envelope byte is set (same code as SetAltDutyFlagFromBit1 in other games)
    LDA SndAltDuty,X            ; 8D47
    AND #$02                    ; 8D4A
    BEQ B1F5_8D56               ; 8D4C
    LDA SndChanMode,X           ; 8D4E
    ORA #$20                    ; 8D51
    STA SndChanMode,X           ; 8D53
B1F5_8D56:
    RTS                         ; 8D56
B1F5_8D57:
    LDA SndChanFlags,X          ; 8D57
    ORA #$04                    ; 8D5A
    AND #$FD                    ; 8D5C
    STA SndChanFlags,X          ; 8D5E
B1F5_8D61:
    RTS                         ; 8D61
B1F5_8D62:
    LSR A                       ; 8D62
    LSR A                       ; 8D63
    STA SndPtr                  ; 8D64
    JSR SetAltDutyFlagFromBit1  ; 8D66
    LDA SndPtr                  ; 8D69
    JMP SetChannelVolume        ; 8D6B
B1F5_8D6E:
    LDA SndEchoMode,X           ; 8D6E
    BMI B1F5_8D9D               ; 8D71
    STY SndPtr                  ; 8D73
    LDA SndEchoMode,X           ; 8D75
    AND #$0F                    ; 8D78
    STA SndScratch              ; 8D7A
    LDA SndPeriodHistIndex,X    ; 8D7C
    SEC                         ; 8D7F
    SBC #$01                    ; 8D80
    AND #$03                    ; 8D82
    SEC                         ; 8D84
    SBC SndScratch              ; 8D85
    AND #$03                    ; 8D87
    CPX #$01                    ; 8D89
    BNE B1F5_8D8F               ; 8D8B
    ORA #$04                    ; 8D8D
B1F5_8D8F:
    TAY                         ; 8D8F
    LDA SndPeriodHistLo,Y       ; 8D90
    STA SndPeriod               ; 8D93
    LDA SndPeriodHistHi,Y       ; 8D95
    STA SndPeriod+1             ; 8D98
    JSR WritePeriodRegisters    ; 8D9A
B1F5_8D9D:
    LDA SndAltDuty,X            ; 8D9D
    AND #$0C                    ; 8DA0
    BNE B1F5_8D61               ; 8DA2
    LDA SndVolEnvelope,X        ; 8DA4
    BMI B1F5_8DCE               ; 8DA7
    LDA SndVolEnvStep,X         ; 8DA9
    BMI B1F5_8DCE               ; 8DAC
    DEC SndFadeTimer,X          ; 8DAE
    BEQ B1F5_8DB6               ; 8DB1
    JMP StepVolumeEnvelope      ; 8DB3
B1F5_8DB6:
    INC SndVolumeDrop,X         ; 8DB6
    LDA SndVolumeDrop,X         ; 8DB9
    CMP #$10                    ; 8DBC
    BCC B1F5_8DC5               ; 8DBE
    LDA #$0F                    ; 8DC0
    STA SndVolumeDrop,X         ; 8DC2
B1F5_8DC5:
    LDA SndFadeRate,X           ; 8DC5
    STA SndFadeTimer,X          ; 8DC8
    JMP StepVolumeEnvelope      ; 8DCB
B1F5_8DCE:
    DEC SndFadeTimer,X          ; 8DCE
    BNE B1F5_8D61               ; 8DD1
    LDA SndFadeRate,X           ; 8DD3
    STA SndFadeTimer,X          ; 8DD6
    DEC SndChanVolume,X         ; 8DD9
    BMI B1F5_8DE7               ; 8DDC
    LDA #$01                    ; 8DDE
    CMP SndChanVolume,X         ; 8DE0
    BEQ B1F5_8DE7               ; 8DE3
    BCS B1F5_8DED               ; 8DE5
B1F5_8DE7:
    LDA SndChanVolume,X         ; 8DE7
    JMP ApplyChannelVolume      ; 8DEA
B1F5_8DED:
    INC SndChanVolume,X         ; 8DED
    RTS                         ; 8DF0
UpdatePitchEnvelope:
; sound driver: next step of the channel's pitch envelope, scaled (ScalePitchStep), added to or subtracted from the period (same code as UpdatePitchEnvelope in other games)
; data region $3EADF1-$3EAEB9 (code): bank 1F5 $8DF1-$8EBA: reached from the not-taken side of BEQ $91D4
    LDA SndPitchEnvelope,X      ; 8DF1
    ASL A                       ; 8DF4
    TAY                         ; 8DF5
    LDA B1F5_9859,Y             ; 8DF6
    STA SndPtr                  ; 8DF9
    INY                         ; 8DFB
    LDA B1F5_9859,Y             ; 8DFC
    STA SndPtr+1                ; 8DFF
    LDA SndPitchEnvStep,X       ; 8E01
    TAY                         ; 8E04
    LDA (SndPtr),Y              ; 8E05
    CMP #$FB                    ; 8E07
    BCS B1F5_8E7D               ; 8E09
    CMP #$10                    ; 8E0B
    BCC B1F5_8E16               ; 8E0D
    LSR A                       ; 8E0F
    LSR A                       ; 8E10
    LSR A                       ; 8E11
    LSR A                       ; 8E12
    STA SndPitchEnvDelay,X      ; 8E13
B1F5_8E16:
    INC SndPitchEnvStep,X       ; 8E16
    LDA (SndPtr),Y              ; 8E19
    AND #$0F                    ; 8E1B
    STA SndPtr                  ; 8E1D
    CMP #$08                    ; 8E1F
    BCS B1F5_8E2A               ; 8E21
    JSR ScalePitchStep          ; 8E23
    JSR AddPitchStep            ; 8E26
    RTS                         ; 8E29
B1F5_8E2A:
    LDA #$10                    ; 8E2A
    SEC                         ; 8E2C
    SBC SndPtr                  ; 8E2D
    STA SndPtr                  ; 8E2F
    JSR ScalePitchStep          ; 8E31
    JSR SubtractPitchStep       ; 8E34
    RTS                         ; 8E37
ScalePitchStep:
; sound driver: the step value times the channel's pitch-step scale, by repeated addition (same code as ScalePitchStep in other games)
    LDA SndPitchEnvScale,X      ; 8E38
    TAX                         ; 8E3B
    LDA SndPtr                  ; 8E3C
B1F5_8E3E:
    DEX                         ; 8E3E
    BEQ B1F5_8E47               ; 8E3F
    CLC                         ; 8E41
    ADC SndPtr                  ; 8E42
    JMP B1F5_8E3E               ; 8E44
B1F5_8E47:
    LDX SndCurChannel           ; 8E47
    STA SndPtr                  ; 8E4A
    RTS                         ; 8E4C
AddPitchStep:
; sound driver: period work bytes = the channel's base period + A (same code as AddPitchStep in other games)
    CLC                         ; 8E4D
    ADC SndNotePeriodLo,X       ; 8E4E
    STA SndPeriod               ; 8E51
    BCC B1F5_8E5D               ; 8E53
    LDA SndNotePeriodHi,X       ; 8E55
    STA SndPeriod+1             ; 8E58
    INC SndPeriod+1             ; 8E5A
    RTS                         ; 8E5C
B1F5_8E5D:
    LDA SndNotePeriodHi,X       ; 8E5D
    STA SndPeriod+1             ; 8E60
    RTS                         ; 8E62
SubtractPitchStep:
; sound driver: period work bytes = the channel's base period minus the step value (same code as SubtractPitchStep in other games)
    LDA SndNotePeriodLo,X       ; 8E63
    SEC                         ; 8E66
    SBC SndPtr                  ; 8E67
    BCS B1F5_8E75               ; 8E69
    STA SndPeriod               ; 8E6B
    LDA SndNotePeriodHi,X       ; 8E6D
    STA SndPeriod+1             ; 8E70
    DEC SndPeriod+1             ; 8E72
    RTS                         ; 8E74
B1F5_8E75:
    STA SndPeriod               ; 8E75
    LDA SndNotePeriodHi,X       ; 8E77
    STA SndPeriod+1             ; 8E7A
    RTS                         ; 8E7C
B1F5_8E7D:
    CMP #$FE                    ; 8E7D
    BEQ B1F5_8E8F               ; 8E7F
    BCS B1F5_8EB4               ; 8E81
    INC SndPitchEnvStep,X       ; 8E83
    LDA SndPitchEnvStep,X       ; 8E86
    STA SndPitchEnvLoopStep,X   ; 8E89
    JMP UpdatePitchEnvelope     ; 8E8C
B1F5_8E8F:
    INY                         ; 8E8F
    INC SndPitchEnvLoopCount,X  ; 8E90
    LDA (SndPtr),Y              ; 8E93
    CMP SndPitchEnvLoopCount,X  ; 8E95
    BNE B1F5_8EAB               ; 8E98
    LDA #$00                    ; 8E9A
    STA SndPitchEnvLoopCount,X  ; 8E9C
    STA SndPitchEnvLoopStep,X   ; 8E9F
    INC SndPitchEnvStep,X       ; 8EA2
    INC SndPitchEnvStep,X       ; 8EA5
    JMP UpdatePitchEnvelope     ; 8EA8
B1F5_8EAB:
    LDA SndPitchEnvLoopStep,X   ; 8EAB
    STA SndPitchEnvStep,X       ; 8EAE
    JMP UpdatePitchEnvelope     ; 8EB1
B1F5_8EB4:
    LDA #$FF                    ; 8EB4
    STA SndPitchEnvDelay,X      ; 8EB6
    RTS                         ; 8EB9
RunSoundStream:
; bit 0 of the channel flags picks one of two command parsers for the stream
    LSR A                       ; 8EBA
    BCC ParseCommandsFormat0    ; 8EBB
    JMP ParseCommandsFormat1    ; 8EBD
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a table, other bytes are notes (same code as ParseCommandsFormat0 in other games)
    LDA SndCurChannel           ; 8EC0
    CMP #$03                    ; 8EC3
    BEQ B1F5_8EED               ; 8EC5
    LDA (SndStreamPtr),Y        ; 8EC7
    AND #$F0                    ; 8EC9
    CMP #$C0                    ; 8ECB
    BCS B1F5_8ED2               ; 8ECD
    JMP StartNote               ; 8ECF
B1F5_8ED2:
    AND #$30                    ; 8ED2
    LSR A                       ; 8ED4
    LSR A                       ; 8ED5
    LSR A                       ; 8ED6
    TAX                         ; 8ED7
    LDA B1F5_97F5,X             ; 8ED8
    STA SndPtr                  ; 8EDB
    INX                         ; 8EDD
    LDA B1F5_97F5,X             ; 8EDE
    STA SndPtr+1                ; 8EE1
    LDX SndCurChannel           ; 8EE3
    LDA (SndStreamPtr),Y        ; 8EE6
    AND #$0F                    ; 8EE8
    JMP (SndPtr)                ; 8EEA
B1F5_8EED:
    LDA (SndStreamPtr),Y        ; 8EED
    AND #$F0                    ; 8EEF
    CMP #$F0                    ; 8EF1
    BNE B1F5_8F03               ; 8EF3
    LDA (SndStreamPtr),Y        ; 8EF5
    AND #$0F                    ; 8EF7
    CMP #$0B                    ; 8EF9
    BCS B1F5_8F00               ; 8EFB
    JMP SetNoteDuration         ; 8EFD
B1F5_8F00:
    JMP RunStreamControl        ; 8F00
B1F5_8F03:
    CMP #$E0                    ; 8F03
    BEQ B1F5_8F49               ; 8F05
    CMP #$D0                    ; 8F07
    BEQ B1F5_8F0E               ; 8F09
    JMP SetNoteDuration         ; 8F0B
B1F5_8F0E:
    LDA (SndStreamPtr),Y        ; 8F0E
    AND #$0F                    ; 8F10
    STA SndChanTempo,X          ; 8F12
    LDA SndChanFlags,X          ; 8F15
    AND #$7F                    ; 8F18
    STA SndChanFlags,X          ; 8F1A
    INY                         ; 8F1D
    JMP B1F5_8EED               ; 8F1E
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; 8F21
    LSR A                       ; 8F23
    LSR A                       ; 8F24
    LSR A                       ; 8F25
    LSR A                       ; 8F26
    CMP #$0F                    ; 8F27
    BNE B1F5_8F31               ; 8F29
    LDA #$0F                    ; 8F2B
    STA SND_CHN                 ; 8F2D
    RTS                         ; 8F30
B1F5_8F31:
    CMP #$0C                    ; 8F31
    BNE B1F5_8F36               ; 8F33
    RTS                         ; 8F35
B1F5_8F36:
    TAX                         ; 8F36
    LDA SndChanFlags+3          ; 8F37
    BMI B1F5_8F74               ; 8F3A
    LDA B1F5_97CF,X             ; 8F3C
    LDX SndCurChannel           ; 8F3F
; data region $3EAF42-$3EAF48 (code): bank 1F5 $8F42-$8F49: reached from the fall-through of LDX $8F3F
    CMP #$37                    ; 8F42
    BCS PlayDmcSample           ; 8F44
    JMP PlayDrumSound           ; 8F46
B1F5_8F49:
    LDA SndChanFlags,X          ; 8F49
    ORA #$80                    ; 8F4C
    STA SndChanFlags,X          ; 8F4E
    LDA (SndStreamPtr),Y        ; 8F51
    AND #$0F                    ; 8F53
    CMP #$04                    ; 8F55
    BNE B1F5_8F62               ; 8F57
    LDA #$03                    ; 8F59
    STA SndDrumKitOffset        ; 8F5B
B1F5_8F5E:
    INY                         ; 8F5E
    JMP B1F5_8EED               ; 8F5F
B1F5_8F62:
    CMP #$03                    ; 8F62
    BNE B1F5_8F6B               ; 8F64
    LDA #$0F                    ; 8F66
    STA SndDrumKitOffset        ; 8F68
B1F5_8F6B:
    BNE B1F5_8F5E               ; 8F6B
    LDA #$1B                    ; 8F6D
    STA SndDrumKitOffset        ; 8F6F
    BNE B1F5_8F5E               ; 8F72
B1F5_8F74:
    TXA                         ; 8F74
    CLC                         ; 8F75
    ADC SndDrumKitOffset        ; 8F76
    BNE B1F5_8F84               ; 8F79
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 8F7B
    SBC #$35                    ; 8F7C
    STA SndCurSound             ; 8F7E
    LDA SndCurSound             ; 8F81
B1F5_8F84:
    ASL A                       ; 8F84
    ASL A                       ; 8F85
    TAX                         ; 8F86
    LDA #$0F                    ; 8F87
    STA SND_CHN                 ; 8F89
    LDA B1F5_9A23,X             ; 8F8C
    STA DMC_FREQ                ; 8F8F
    LDA B1F5_9A24,X             ; 8F92
    STA DMC_RAW                 ; 8F95
    LDA B1F5_9A25,X             ; 8F98
    STA DMC_START               ; 8F9B
    LDA B1F5_9A26,X             ; 8F9E
    STA DMC_LEN                 ; 8FA1
    LDA #$1F                    ; 8FA4
    STA SND_CHN                 ; 8FA6
    LDX #$03                    ; 8FA9
    RTS                         ; 8FAB
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA notes, $FB-$FF flow commands, high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games)
    LDA (SndStreamPtr),Y        ; 8FAC
    CMP #$E6                    ; 8FAE
    BCS B1F5_8FB5               ; 8FB0
    JMP B1F5_8FCA               ; 8FB2
B1F5_8FB5:
    CMP #$F0                    ; 8FB5
    BCC B1F5_8FC6               ; 8FB7
    AND #$0F                    ; 8FB9
    CMP #$0B                    ; 8FBB
    BCC B1F5_8FC2               ; 8FBD
    JMP RunStreamControl        ; 8FBF
B1F5_8FC2:
    LDA (SndStreamPtr),Y        ; 8FC2
    BNE B1F5_8FCA               ; 8FC4
B1F5_8FC6:
    CPX #$05                    ; 8FC6
    BEQ B1F5_8FCA               ; 8FC8
B1F5_8FCA:
    AND #$F0                    ; 8FCA
    CMP #$00                    ; 8FCC
    BNE B1F5_9043               ; 8FCE
    LDA (SndStreamPtr),Y        ; 8FD0
    AND #$0F                    ; 8FD2
    BNE B1F5_8FD9               ; 8FD4
    JMP B1F5_9043               ; 8FD6
B1F5_8FD9:
    STA SndChanTempo,X          ; 8FD9
    LDA SndChanFlags,X          ; 8FDC
    AND #$F9                    ; 8FDF
    STA SndChanFlags,X          ; 8FE1
    INY                         ; 8FE4
    LDA (SndStreamPtr),Y        ; 8FE5
    CPX #$02                    ; 8FE7
    BEQ B1F5_9031               ; 8FE9
    CPX #$05                    ; 8FEB
    BNE B1F5_8FF7               ; 8FED
    LDA #$30                    ; 8FEF
    STA SndChanDuty,X           ; 8FF1
    JMP B1F5_903B               ; 8FF4
B1F5_8FF7:
    STA SndChanDuty,X           ; 8FF7
    INY                         ; 8FFA
    LDA (SndStreamPtr),Y        ; 8FFB
    CMP #$88                    ; 8FFD
    BEQ B1F5_9024               ; 8FFF
    LDA SndChanFlags,X          ; 9001
    ORA #$80                    ; 9004
    STA SndChanFlags,X          ; 9006
    LDA (SndStreamPtr),Y        ; 9009
B1F5_900B:
    CPX #$04                    ; 900B
    BNE B1F5_9012               ; 900D
    STA SndSweepCh4             ; 900F
B1F5_9012:
    JSR GetChannelRegister      ; 9012
    BCS B1F5_901D               ; 9015
    STA SQ1_SWEEP,X             ; 9017
    JSR SoundRegisterDelay      ; 901A
B1F5_901D:
    LDX SndCurChannel           ; 901D
    INY                         ; 9020
B1F5_9021:
    JMP ParseCommandsFormat1    ; 9021
B1F5_9024:
    LDA SndChanFlags,X          ; 9024
    AND #$7F                    ; 9027
    STA SndChanFlags,X          ; 9029
    LDA #$7F                    ; 902C
    JMP B1F5_900B               ; 902E
B1F5_9031:
    STA TRI_LINEAR              ; 9031
    JSR SoundRegisterDelay      ; 9034
    INY                         ; 9037
    JMP ParseCommandsFormat1    ; 9038
B1F5_903B:
; data region $3EB03B-$3EB042 (code): bank 1F5 $903B-$9043: reached from the not-taken side of BNE $8FED
    CMP #$00                    ; 903B
    BNE B1F5_9021               ; 903D
    INY                         ; 903F
    JMP ParseCommandsFormat1    ; 9040
B1F5_9043:
    CPX #$05                    ; 9043
    BNE B1F5_904E               ; 9045
    LDA (SndStreamPtr),Y        ; 9047
    CMP #$10                    ; 9049
    BNE B1F5_904E               ; 904B
    INY                         ; 904D
B1F5_904E:
    LDA SndChanTempo,X          ; 904E
    STA SndNoteTimer,X          ; 9051
    LDA (SndStreamPtr),Y        ; 9054
    CPX #$02                    ; 9056
    BEQ B1F5_907D               ; 9058
    LSR A                       ; 905A
    LSR A                       ; 905B
    LSR A                       ; 905C
    LSR A                       ; 905D
    STA SndNoteLevel,X          ; 905E
    CPX #$05                    ; 9061
    BEQ B1F5_906F               ; 9063
    LDA SndChanDuty,X           ; 9065
    AND #$10                    ; 9068
    BEQ B1F5_9099               ; 906A
    LDA SndNoteLevel,X          ; 906C
B1F5_906F:
    ORA SndChanDuty,X           ; 906F
B1F5_9072:
    JSR GetChannelRegister      ; 9072
    BCS B1F5_907D               ; 9075
    STA SQ1_VOL,X               ; 9077
    JSR SoundRegisterDelay      ; 907A
B1F5_907D:
    LDX SndCurChannel           ; 907D
    LDA (SndStreamPtr),Y        ; 9080
    AND #$0F                    ; 9082
    CPX #$05                    ; 9084
    BEQ B1F5_9091               ; 9086
    STA SndPeriod+1             ; 9088
    LDA (SndStreamPtr),Y        ; 908A
    BEQ B1F5_9091               ; 908C
    INY                         ; 908E
    LDA (SndStreamPtr),Y        ; 908F
B1F5_9091:
    STA SndPeriod               ; 9091
    JSR WriteChannelPeriod      ; 9093
    JMP SaveStreamPointer       ; 9096
B1F5_9099:
    LDA SndChanDuty,X           ; 9099
    JMP B1F5_9072               ; 909C
StartTriangleNote:
; sound driver: triangle linear counter from the channel setting and the command's low nibble (same code as StartTriangleNote in other games)
    LDA (SndStreamPtr),Y        ; 909F
    AND #$0F                    ; 90A1
    TAX                         ; 90A3
    INX                         ; 90A4
    LDA #$00                    ; 90A5
    STA SndTriangleTick         ; 90A7
    LDA SndNoteLevel+2          ; 90AA
    STA SndPtr                  ; 90AD
    BEQ B1F5_90C8               ; 90AF
    CMP #$80                    ; 90B1
    BCS B1F5_90DF               ; 90B3
    INC SndPtr                  ; 90B5
    LDA SndPtr                  ; 90B7
B1F5_90B9:
    DEX                         ; 90B9
    BEQ B1F5_90C4               ; 90BA
    CLC                         ; 90BC
    ADC SndPtr                  ; 90BD
    BCS B1F5_90C8               ; 90BF
    JMP B1F5_90B9               ; 90C1
B1F5_90C4:
    CMP #$80                    ; 90C4
    BCC B1F5_90CA               ; 90C6
B1F5_90C8:
    LDA #$90                    ; 90C8
B1F5_90CA:
    STA TRI_LINEAR              ; 90CA
    JSR SoundRegisterDelay      ; 90CD
    STA SndTriLinear            ; 90D0
    LDX SndCurChannel           ; 90D3
    LDA SndChanMode,X           ; 90D6
    BPL B1F5_90DC               ; 90D9
    RTS                         ; 90DB
B1F5_90DC:
    JMP SetNotePeriod           ; 90DC
B1F5_90DF:
    SEC                         ; 90DF
    SBC #$80                    ; 90E0
    JMP B1F5_90CA               ; 90E2
B1F5_90E5:
    LDA #$01                    ; 90E5
    STA SndVolEnvDelay,X        ; 90E7
    LDA SndNoteLevel,X          ; 90EA
    JSR SetChannelVolume        ; 90ED
    LDA SndVolEnvelope,X        ; 90F0
    AND #$0F                    ; 90F3
    STA SndVolEnvStep,X         ; 90F5
    LDA SndChanFlags,X          ; 90F8
    AND #$BB                    ; 90FB
    ORA #$02                    ; 90FD
    STA SndChanFlags,X          ; 90FF
; data region $3EB102-$3EB102 (code): bank 1F5 $9102: opcode of LDA $0572,X at $9102 in the sound driver, straight-line code after STA $0513,X at $90FF (decoded code); not run in the recordings; the read flag in the log is only the discarded read of the page-crossing BEQ at $91F8; the bytes after it are noted at $9103
    LDA SndChanMode,X           ; 9102
    AND #$DF                    ; 9105
    STA SndChanMode,X           ; 9107
    JMP SetNotePeriod           ; 910A
SetAltDutyFlagFromBit0:
; sound driver: bit 5 of the channel flags = bit 0 of the channel's envelope byte (same code as SetAltDutyFlagFromBit0 in other games)
    LDA SndChanMode,X           ; 910D
    AND #$DF                    ; 9110
    STA SndChanMode,X           ; 9112
    LDA SndAltDuty,X            ; 9115
    LSR A                       ; 9118
    BCC B1F5_9123               ; 9119
    LDA SndChanMode,X           ; 911B
    ORA #$20                    ; 911E
    STA SndChanMode,X           ; 9120
B1F5_9123:
    RTS                         ; 9123
B1F5_9124:
    AND #$7F                    ; 9124
    STA SndScratch              ; 9126
    TXA                         ; 9128
    SEC                         ; 9129
    SBC SndScratch              ; 912A
    BCS B1F5_9196               ; 912C
    SEC                         ; 912E
    SBC #$E8                    ; 912F
    TAX                         ; 9131
    LDA B1F5_97FD,X             ; 9132
    STA SndPeriod               ; 9135
    INX                         ; 9137
    LDA B1F5_97FD,X             ; 9138
    STA SndPeriod+1             ; 913B
    JMP B1F5_91A2               ; 913D
StartNote:
; note command: duration (SetNoteDuration), envelope restart, period from the note table shifted by the octave, written by WriteChannelPeriod
    JSR SetNoteDuration         ; 9140
    CPX #$02                    ; 9143
    BNE B1F5_914A               ; 9145
    JMP StartTriangleNote       ; 9147
B1F5_914A:
    JSR SetAltDutyFlagFromBit0  ; 914A
    LDA SndVolEnvelope,X        ; 914D
    BMI B1F5_90E5               ; 9150
    LDA #$00                    ; 9152
    STA SndVolumeDrop,X         ; 9154
    STA SndVolEnvStep,X         ; 9157
    STA SndVolEnvLoopStep,X     ; 915A
    STA SndVolEnvLoopCount,X    ; 915D
    STA SndVolEnvDelay,X        ; 9160
    INC SndVolEnvDelay,X        ; 9163
    STY SndScratch              ; 9166
    JSR StepVolumeEnvelope      ; 9168
    LDY SndScratch              ; 916B
    LDA SndChanFlags,X          ; 916D
    AND #$B9                    ; 9170
    STA SndChanFlags,X          ; 9172
    LDA SndChanMode,X           ; 9175
    AND #$DF                    ; 9178
    STA SndChanMode,X           ; 917A
SetNotePeriod:
; sound driver: period from the note table (high nibble of the command, transposed, octave shift) to the channel and the APU (same code as SetNotePeriod in other games)
    LDA (SndStreamPtr),Y        ; 917D
    AND #$F0                    ; 917F
    LSR A                       ; 9181
    LSR A                       ; 9182
    LSR A                       ; 9183
    TAX                         ; 9184
    TYA                         ; 9185
    PHA                         ; 9186
    LDY SndCurChannel           ; 9187
    LDA SndTranspose,Y          ; 918A
    BEQ B1F5_9197               ; 918D
    BMI B1F5_9124               ; 918F
    TXA                         ; 9191
    CLC                         ; 9192
    ADC SndTranspose,Y          ; 9193
B1F5_9196:
    TAX                         ; 9196
B1F5_9197:
    LDA B1F5_9815,X             ; 9197
    STA SndPeriod               ; 919A
    INX                         ; 919C
    LDA B1F5_9815,X             ; 919D
    STA SndPeriod+1             ; 91A0
B1F5_91A2:
    PLA                         ; 91A2
    TAY                         ; 91A3
    LDX SndCurChannel           ; 91A4
    LDA SndOctave,X             ; 91A7
    TAX                         ; 91AA
B1F5_91AB:
    CPX #$05                    ; 91AB
    BEQ B1F5_91B6               ; 91AD
    LSR SndPeriod+1             ; 91AF
    ROR SndPeriod               ; 91B1
    INX                         ; 91B3
    BNE B1F5_91AB               ; 91B4
B1F5_91B6:
    LDX SndCurChannel           ; 91B6
    LDA SndPeriod               ; 91B9
    STA SndNotePeriodLo,X       ; 91BB
    LDA SndPeriod+1             ; 91BE
    STA SndNotePeriodHi,X       ; 91C0
    CPX #$02                    ; 91C3
    BEQ B1F5_91E2               ; 91C5
    LDA SndEchoMode,X           ; 91C7
    BMI B1F5_91CF               ; 91CA
    JSR StorePeriodHistory      ; 91CC
B1F5_91CF:
    LDA SndChanMode,X           ; 91CF
    AND #$10                    ; 91D2
    BEQ B1F5_91E2               ; 91D4
    LDA SndPitchEnvDelaySet,X   ; 91D6
    BNE B1F5_91E2               ; 91D9
    TYA                         ; 91DB
    PHA                         ; 91DC
    JSR UpdatePitchEnvelope     ; 91DD
    PLA                         ; 91E0
    TAY                         ; 91E1
B1F5_91E2:
    JSR WriteChannelPeriod      ; 91E2
    JMP SaveStreamPointer       ; 91E5
WriteChannelPeriod:
; period to the channel's period registers (the high byte only when it changed)
    CPX #$05                    ; 91E8
    BEQ WritePeriodRegisters    ; 91EA
    JSR ApplyPitchOffset        ; 91EC
    CPX #$02                    ; 91EF
    BEQ WritePeriodRegisters    ; 91F1
    LDA SndChanMode,X           ; 91F3
    AND #$10                    ; 91F6
    BEQ B1F5_9202               ; 91F8
    LDA SndPitchEnvDelay,X      ; 91FA
    CMP #$FF                    ; 91FD
    BNE B1F5_9202               ; 91FF
    RTS                         ; 9201
B1F5_9202:
    LDA SndPeriod+1             ; 9202
    CMP SndPeriodHiLast,X       ; 9204
    BNE B1F5_921B               ; 9207
    LDA SndChanFlags,X          ; 9209
    AND #$81                    ; 920C
    CMP #$81                    ; 920E
    BEQ WritePeriodRegisters    ; 9210
    LDA SndChanDuty,X           ; 9212
    AND #$10                    ; 9215
    BNE B1F5_922B               ; 9217
WritePeriodRegisters:
; sound driver: the channel's period (high byte with $08, low byte) to its APU timer registers, keeping copies, without the checks of WriteChannelPeriod (its second entry); used by the period-history replay
    LDA SndPeriod+1             ; 9219
B1F5_921B:
    STA SndPeriodHiLast,X       ; 921B
    ORA #$08                    ; 921E
    JSR GetChannelRegister      ; 9220
    BCS B1F5_922B               ; 9223
    STA SQ1_HI,X                ; 9225
    JSR SoundRegisterDelay      ; 9228
B1F5_922B:
    LDA SndPeriod               ; 922B
    LDX SndCurChannel           ; 922D
    CPX #$02                    ; 9230
    BCS B1F5_9237               ; 9232
    STA SndPeriodLoLast,X       ; 9234
B1F5_9237:
    JSR GetChannelRegister      ; 9237
    BCS B1F5_9242               ; 923A
    STA SQ1_LO,X                ; 923C
    JSR SoundRegisterDelay      ; 923F
B1F5_9242:
    LDX SndCurChannel           ; 9242
    RTS                         ; 9245
StorePeriodHistory:
; sound driver: the period into the channel's 4-entry history ring (same code as StorePeriodHistory in other games)
    STY SndPtr                  ; 9246
    LDA SndPeriodHistIndex,X    ; 9248
    CPX #$01                    ; 924B
    BNE B1F5_9251               ; 924D
    ORA #$04                    ; 924F
B1F5_9251:
    TAY                         ; 9251
    LDA SndPeriod+1             ; 9252
    STA SndPeriodHistHi,Y       ; 9254
    LDA SndPeriod               ; 9257
    STA SndPeriodHistLo,Y       ; 9259
    LDA SndEchoMode,X           ; 925C
    AND #$40                    ; 925F
    BEQ B1F5_927E               ; 9261
    LDA SndEchoMode,X           ; 9263
    AND #$BF                    ; 9266
    STA SndEchoMode,X           ; 9268
    LDA #$03                    ; 926B
    STA SndScratch              ; 926D
B1F5_926F:
    INY                         ; 926F
    LDA SndPeriod+1             ; 9270
    STA SndPeriodHistHi,Y       ; 9272
    LDA SndPeriod               ; 9275
    STA SndPeriodHistLo,Y       ; 9277
    DEC SndScratch              ; 927A
    BNE B1F5_926F               ; 927C
B1F5_927E:
    LDY SndPtr                  ; 927E
    INC SndPeriodHistIndex,X    ; 9280
    LDA SndPeriodHistIndex,X    ; 9283
    AND #$03                    ; 9286
    STA SndPeriodHistIndex,X    ; 9288
    RTS                         ; 928B
ApplyPitchOffset:
; adds the channel's pitch offset (bit 7 picks the direction) to the period being written
    LDA SndPeriodOffset,X       ; 928C
    STA SndPtr                  ; 928F
    BEQ B1F5_92A4               ; 9291
    BPL B1F5_92A5               ; 9293
    AND #$7F                    ; 9295
    STA SndPtr                  ; 9297
    LDA SndPeriod               ; 9299
    CLC                         ; 929B
    ADC SndPtr                  ; 929C
    STA SndPeriod               ; 929E
    BCC B1F5_92A4               ; 92A0
    INC SndPeriod+1             ; 92A2
B1F5_92A4:
    RTS                         ; 92A4
B1F5_92A5:
    LDA SndPeriod               ; 92A5
    SEC                         ; 92A7
    SBC SndPtr                  ; 92A8
    STA SndPeriod               ; 92AA
    BCS B1F5_92B0               ; 92AC
    DEC SndPeriod+1             ; 92AE
B1F5_92B0:
    RTS                         ; 92B0
B1F5_92B1:
    JSR SaveStreamPointer       ; 92B1
    DEY                         ; 92B4
    JMP PlayDrumNote            ; 92B5
SetNoteDuration:
; note time = the channel's base length times the command's low nibble; sets the release time
    LDA (SndStreamPtr),Y        ; 92B8
    AND #$0F                    ; 92BA
SetNoteLength:
; sound driver: note length = the channel's base length times A, plus the release point for the squares (same code as SetNoteLength in other games)
    STA SndPtr                  ; 92BC
    BEQ B1F5_92CD               ; 92BE
    LDA SndChanTempo,X          ; 92C0
B1F5_92C3:
    CLC                         ; 92C3
    ADC SndChanTempo,X          ; 92C4
    DEC SndPtr                  ; 92C7
    BNE B1F5_92C3               ; 92C9
    BEQ B1F5_92D0               ; 92CB
B1F5_92CD:
    LDA SndChanTempo,X          ; 92CD
B1F5_92D0:
    STA SndNoteTimer,X          ; 92D0
    CPX #$02                    ; 92D3
    BCS B1F5_92F2               ; 92D5
    LDA SndChanMode,X           ; 92D7
    AND #$10                    ; 92DA
    BEQ B1F5_92F2               ; 92DC
    LDA SndPitchEnvDelaySet,X   ; 92DE
    STA SndPitchEnvDelay,X      ; 92E1
    INC SndPitchEnvDelay,X      ; 92E4
    LDA #$00                    ; 92E7
    STA SndPitchEnvStep,X       ; 92E9
    STA SndPitchEnvLoopCount,X  ; 92EC
    STA SndPitchEnvLoopStep,X   ; 92EF
B1F5_92F2:
    CPX #$02                    ; 92F2
    BEQ B1F5_9308               ; 92F4
    CPX #$03                    ; 92F6
    BEQ B1F5_92B1               ; 92F8
    LDA SndReleaseFraction,X    ; 92FA
    JSR ScaleNoteTime           ; 92FD
    STA SndReleaseTime,X        ; 9300
    LDA #$01                    ; 9303
    STA SndFadeTimer,X          ; 9305
B1F5_9308:
    RTS                         ; 9308
ScaleNoteTime:
; (note time times the low nibble of A) divided by 16
    AND #$0F                    ; 9309
    STA SndPtr                  ; 930B
    LDA #$00                    ; 930D
    STA SndScratch              ; 930F
    STA SndScratch+1            ; 9311
B1F5_9313:
    DEC SndPtr                  ; 9313
    BMI B1F5_9325               ; 9315
    CLC                         ; 9317
    LDA SndNoteTimer,X          ; 9318
    ADC SndScratch              ; 931B
    STA SndScratch              ; 931D
    BCC B1F5_9313               ; 931F
    INC SndScratch+1            ; 9321
    BNE B1F5_9313               ; 9323
B1F5_9325:
    ASL A                       ; 9325
    ROL SndScratch+1            ; 9326
    ASL A                       ; 9328
    ROL SndScratch+1            ; 9329
    ASL A                       ; 932B
    ROL SndScratch+1            ; 932C
    ASL A                       ; 932E
    ROL SndScratch+1            ; 932F
    LDA SndScratch+1            ; 9331
    RTS                         ; 9333
GetChannelRegister:
; X = APU register offset of channel X (from a table); carry set when channel 0 is overridden by channel 4
    PHA                         ; 9334
    CPX #$00                    ; 9335
    BEQ B1F5_9340               ; 9337
B1F5_9339:
    CLC                         ; 9339
B1F5_933A:
    LDA B1F5_97DB,X             ; 933A
    TAX                         ; 933D
    PLA                         ; 933E
    RTS                         ; 933F
B1F5_9340:
    LDA SndChanSound+4          ; 9340
    BEQ B1F5_9339               ; 9343
    SEC                         ; 9345
    BNE B1F5_933A               ; 9346
B1F5_9348:
    JSR SetNoteLength           ; 9348
    LDA #$00                    ; 934B
    CPX #$02                    ; 934D
    BNE B1F5_9357               ; 934F
    JSR SilenceTriangle         ; 9351
    JMP B1F5_9364               ; 9354
B1F5_9357:
    LDA #$30                    ; 9357
    JSR GetChannelRegister      ; 9359
    BCS B1F5_9364               ; 935C
    STA SQ1_VOL,X               ; 935E
    JSR SoundRegisterDelay      ; 9361
B1F5_9364:
    LDX SndCurChannel           ; 9364
    LDA SndChanFlags,X          ; 9367
    ORA #$40                    ; 936A
    STA SndChanFlags,X          ; 936C
    JMP SaveStreamPointer       ; 936F
B1F5_9372:
    STA SndChanTempo,X          ; 9372
    INY                         ; 9375
    LDA (SndStreamPtr),Y        ; 9376
    CPX #$02                    ; 9378
    BEQ B1F5_93D1               ; 937A
    AND #$F0                    ; 937C
    STA SndChanDuty,X           ; 937E
    LDA (SndStreamPtr),Y        ; 9381
    AND #$0F                    ; 9383
    STA SndNoteLevel,X          ; 9385
    INY                         ; 9388
    LDA (SndStreamPtr),Y        ; 9389
    AND #$40                    ; 938B
    BNE B1F5_9394               ; 938D
    LDA (SndStreamPtr),Y        ; 938F
    JMP B1F5_93A0               ; 9391
B1F5_9394:
    LDA SndChanMode,X           ; 9394
    ORA #$80                    ; 9397
    STA SndChanMode,X           ; 9399
    LDA (SndStreamPtr),Y        ; 939C
    AND #$BF                    ; 939E
B1F5_93A0:
    STA SndVolEnvelope,X        ; 93A0
    BPL B1F5_93A9               ; 93A3
    LDA #$00                    ; 93A5
    BEQ B1F5_93AC               ; 93A7
B1F5_93A9:
    LDA SndNoteLevel,X          ; 93A9
B1F5_93AC:
    STA SndVolumeLimit,X        ; 93AC
    INY                         ; 93AF
B1F5_93B0:
    LDA (SndStreamPtr),Y        ; 93B0
    AND #$0F                    ; 93B2
    STA SndReleaseFraction,X    ; 93B4
    LDA (SndStreamPtr),Y        ; 93B7
    LSR A                       ; 93B9
    LSR A                       ; 93BA
    LSR A                       ; 93BB
    LSR A                       ; 93BC
    STA SndFadeRate,X           ; 93BD
    LDA SndFadeRate,X           ; 93C0
    BNE B1F5_93CA               ; 93C3
    LDA #$01                    ; 93C5
    STA SndFadeRate,X           ; 93C7
B1F5_93CA:
    STA SndFadeTimer,X          ; 93CA
    INY                         ; 93CD
    JMP ParseCommandsFormat0    ; 93CE
B1F5_93D1:
    STA SndNoteLevel+2          ; 93D1
    INY                         ; 93D4
    JMP ParseCommandsFormat0    ; 93D5
B1F5_93D8:
    STA SndPtr                  ; 93D8
    LDA SndChanMode,X           ; 93DA
    AND #$7F                    ; 93DD
    STA SndChanMode,X           ; 93DF
    LDA SndPtr                  ; 93E2
    CMP #$06                    ; 93E4
    BCS B1F5_93EF               ; 93E6
    STA SndOctave,X             ; 93E8
    INY                         ; 93EB
    JMP ParseCommandsFormat0    ; 93EC
B1F5_93EF:
    AND #$0F                    ; 93EF
    SEC                         ; 93F1
    SBC #$06                    ; 93F2
    ASL A                       ; 93F4
    TAX                         ; 93F5
    LDA B1F5_9407,X             ; 93F6
    STA SndPtr                  ; 93F9
    INX                         ; 93FB
    LDA B1F5_9407,X             ; 93FC
    STA SndPtr+1                ; 93FF
    LDX SndCurChannel           ; 9401
    JMP (SndPtr)                ; 9404
B1F5_9407:
; data region $3EB407-$3EB41A (table): bank 1F5: sound driver command handler table at $9407: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $93EF subtracts 6 and doubles), 10 words, JMP ($00F2)
    .addr B1F5_941B             ; 9407
    .addr B1F5_9432             ; 9409
    .addr B1F5_9444             ; 940B
    .addr B1F5_9448             ; 940D
    .addr B1F5_947A             ; 940F
    .addr B1F5_948D             ; 9411
    .addr B1F5_94DD             ; 9413
    .addr B1F5_950D             ; 9415
    .addr B1F5_951A             ; 9417
    .addr B1F5_950D             ; 9419
B1F5_941B:
; data region $3EB41B-$3EB447 (code): bank 1F5 $941B-$9448: entries 0, 1, 2 of sound driver command handler table at $9407: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $93EF subtracts 6 and doubles), 10 words, JMP ($00F2)
    INY                         ; 941B
    LDA (SndStreamPtr),Y        ; 941C
    STA SndChanTempo,X          ; 941E
    LDA SndChanMode,X           ; 9421
    BPL B1F5_942E               ; 9424
    LDA SndChanTempo,X          ; 9426
    AND #$0F                    ; 9429
    STA SndChanTempo,X          ; 942B
B1F5_942E:
    INY                         ; 942E
    JMP ParseCommandsFormat0    ; 942F
B1F5_9432:
    INY                         ; 9432
    LDA (SndStreamPtr),Y        ; 9433
    STA SndVolEnvelope,X        ; 9435
    LDA SndChanMode,X           ; 9438
    AND #$7F                    ; 943B
    STA SndChanMode,X           ; 943D
    INY                         ; 9440
    JMP ParseCommandsFormat0    ; 9441
B1F5_9444:
    INY                         ; 9444
    JMP B1F5_93B0               ; 9445
B1F5_9448:
    INY                         ; 9448
    LDA (SndStreamPtr),Y        ; 9449
    BEQ B1F5_9462               ; 944B
    AND #$0F                    ; 944D
    BEQ B1F5_9472               ; 944F
    LDA (SndStreamPtr),Y        ; 9451
    STA SndAltDuty,X            ; 9453
    LDA SndChanMode,X           ; 9456
    ORA #$20                    ; 9459
    STA SndChanMode,X           ; 945B
B1F5_945E:
    INY                         ; 945E
    JMP ParseCommandsFormat0    ; 945F
B1F5_9462:
    LDA SndChanMode,X           ; 9462
    AND #$DF                    ; 9465
    STA SndChanMode,X           ; 9467
    LDA #$00                    ; 946A
    STA SndAltDuty,X            ; 946C
    JMP B1F5_945E               ; 946F
B1F5_9472:
    LDA (SndStreamPtr),Y        ; 9472
    STA SndChanDuty,X           ; 9474
    JMP B1F5_945E               ; 9477
B1F5_947A:
    INY                         ; 947A
    LDA (SndStreamPtr),Y        ; 947B
    BMI B1F5_9487               ; 947D
    ASL A                       ; 947F
B1F5_9480:
    STA SndTranspose,X          ; 9480
    INY                         ; 9483
    JMP ParseCommandsFormat0    ; 9484
B1F5_9487:
    ASL A                       ; 9487
    ORA #$80                    ; 9488
    JMP B1F5_9480               ; 948A
B1F5_948D:
; data region $3EB48D-$3EB528 (code): bank 1F5 $948D-$9529: entries 5, 6, 8 of sound driver command handler table at $9407: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $93EF subtracts 6 and doubles), 10 words, JMP ($00F2)
    INY                         ; 948D
    LDA (SndStreamPtr),Y        ; 948E
    BEQ B1F5_94D1               ; 9490
    SEC                         ; 9492
    SBC #$50                    ; 9493
    STA SndPitchEnvelope,X      ; 9495
    LDA SndChanMode,X           ; 9498
    ORA #$10                    ; 949B
    STA SndChanMode,X           ; 949D
    INY                         ; 94A0
    LDA (SndStreamPtr),Y        ; 94A1
    AND #$F0                    ; 94A3
    LSR A                       ; 94A5
    LSR A                       ; 94A6
    LSR A                       ; 94A7
    LSR A                       ; 94A8
    CMP #$00                    ; 94A9
    BEQ B1F5_94C3               ; 94AB
    STA SndPtr                  ; 94AD
    DEC SndPtr                  ; 94AF
    BEQ B1F5_94C0               ; 94B1
    LDA SndChanTempo,X          ; 94B3
    CLC                         ; 94B6
B1F5_94B7:
    ADC SndChanTempo,X          ; 94B7
    DEC SndPtr                  ; 94BA
    BNE B1F5_94B7               ; 94BC
    BEQ B1F5_94C3               ; 94BE
B1F5_94C0:
    LDA SndChanTempo,X          ; 94C0
B1F5_94C3:
    STA SndPitchEnvDelaySet,X   ; 94C3
    LDA (SndStreamPtr),Y        ; 94C6
    AND #$0F                    ; 94C8
    STA SndPitchEnvScale,X      ; 94CA
    INY                         ; 94CD
    JMP ParseCommandsFormat0    ; 94CE
B1F5_94D1:
    LDA SndChanMode,X           ; 94D1
    AND #$EF                    ; 94D4
    STA SndChanMode,X           ; 94D6
    INY                         ; 94D9
    JMP ParseCommandsFormat0    ; 94DA
B1F5_94DD:
    INY                         ; 94DD
    LDA SndChanMode,X           ; 94DE
    BPL B1F5_94EB               ; 94E1
    LDA (SndStreamPtr),Y        ; 94E3
    AND #$0F                    ; 94E5
    BEQ B1F5_9506               ; 94E7
    BNE B1F5_94EF               ; 94E9
B1F5_94EB:
    LDA (SndStreamPtr),Y        ; 94EB
    BEQ B1F5_9506               ; 94ED
B1F5_94EF:
    CMP #$04                    ; 94EF
    BCC B1F5_94F8               ; 94F1
    SEC                         ; 94F3
    SBC #$03                    ; 94F4
    ORA #$10                    ; 94F6
B1F5_94F8:
    ORA #$40                    ; 94F8
    STA SndEchoMode,X           ; 94FA
    LDA #$00                    ; 94FD
    STA SndPeriodHistIndex,X    ; 94FF
B1F5_9502:
    INY                         ; 9502
    JMP ParseCommandsFormat0    ; 9503
B1F5_9506:
    LDA #$80                    ; 9506
    STA SndEchoMode,X           ; 9508
    BNE B1F5_9502               ; 950B
B1F5_950D:
    INY                         ; 950D
    LDA (SndStreamPtr),Y        ; 950E
    STA SndPeriodOffset,X       ; 9510
    LDA SndChanFlags,X          ; 9513
    INY                         ; 9516
    JMP ParseCommandsFormat0    ; 9517
B1F5_951A:
    INY                         ; 951A
    LDA (SndStreamPtr),Y        ; 951B
    STA SndFrameDivider         ; 951D
    LDA #$00                    ; 9520
    STA SndFrameDivCount        ; 9522
    INY                         ; 9525
    JMP ParseCommandsFormat0    ; 9526
B1F5_9529:
    LDA SndLoopStartLo,X        ; 9529
    STA SndStreamLo,X           ; 952C
    LDA SndLoopStartHi,X        ; 952F
    STA SndStreamHi,X           ; 9532
    JMP B1F5_956B               ; 9535
B1F5_9538:
    INY                         ; 9538
    LDA (SndStreamPtr),Y        ; 9539
    CMP #$FF                    ; 953B
    BNE B1F5_9561               ; 953D
    INY                         ; 953F
    LDA (SndStreamPtr),Y        ; 9540
    STA SndStreamLo,X           ; 9542
    STA SndPtr                  ; 9545
    INY                         ; 9547
    LDA (SndStreamPtr),Y        ; 9548
    STA SndStreamHi,X           ; 954A
    STA SndStreamPtr+1          ; 954D
    LDA SndPtr                  ; 954F
    STA SndStreamPtr            ; 9551
    LDY #$00                    ; 9553
B1F5_9555:
    LDA SndChanFlags,X          ; 9555
    LSR A                       ; 9558
    BCS B1F5_955E               ; 9559
    JMP ParseCommandsFormat0    ; 955B
B1F5_955E:
    JMP ParseCommandsFormat1    ; 955E
B1F5_9561:
    INC SndLoopCount,X          ; 9561
    CMP SndLoopCount,X          ; 9564
    BEQ B1F5_9579               ; 9567
    BCS B1F5_9529               ; 9569
B1F5_956B:
    LDY #$00                    ; 956B
    LDA SndStreamLo,X           ; 956D
    STA SndStreamPtr            ; 9570
    LDA SndStreamHi,X           ; 9572
    STA SndStreamPtr+1          ; 9575
    BNE B1F5_9555               ; 9577
B1F5_9579:
    LDA #$00                    ; 9579
    STA SndLoopCount,X          ; 957B
    LDA SndChanFlags,X          ; 957E
    AND #$F7                    ; 9581
    STA SndChanFlags,X          ; 9583
    INY                         ; 9586
    TYA                         ; 9587
    CLC                         ; 9588
    ADC SndStreamPtr            ; 9589
    STA SndStreamPtr            ; 958B
    LDA #$00                    ; 958D
    TAY                         ; 958F
    ADC SndStreamPtr+1          ; 9590
    STA SndStreamPtr+1          ; 9592
    LDA SndChanFlags,X          ; 9594
    LSR A                       ; 9597
    BCS B1F5_959D               ; 9598
    JMP ParseCommandsFormat0    ; 959A
B1F5_959D:
    LDA SndChanFlags,X          ; 959D
    AND #$FB                    ; 95A0
    STA SndChanFlags,X          ; 95A2
    JMP ParseCommandsFormat1    ; 95A5
RunStreamControl:
; stream commands $FB-$FF: loop start/count, call, return, end
    CMP #$0E                    ; 95A8
    BEQ B1F5_9538               ; 95AA
    BCC B1F5_95B1               ; 95AC
    JMP EndSoundChannel         ; 95AE
B1F5_95B1:
    CMP #$0D                    ; 95B1
    BEQ B1F5_95EE               ; 95B3
    CMP #$0C                    ; 95B5
    BEQ B1F5_95E2               ; 95B7
    CMP #$0B                    ; 95B9
    BEQ B1F5_95C8               ; 95BB
    LDA (SndStreamPtr),Y        ; 95BD
    AND #$0F                    ; 95BF
    STA SndVolumeLimit,X        ; 95C1
    INY                         ; 95C4
    JMP ParseCommandsFormat0    ; 95C5
B1F5_95C8:
    INY                         ; 95C8
    TYA                         ; 95C9
    CLC                         ; 95CA
    ADC SndStreamPtr            ; 95CB
    STA SndLoopStartLo,X        ; 95CD
    LDA #$00                    ; 95D0
    ADC SndStreamPtr+1          ; 95D2
    STA SndLoopStartHi,X        ; 95D4
    LDA SndChanFlags,X          ; 95D7
    ORA #$08                    ; 95DA
    STA SndChanFlags,X          ; 95DC
    JMP RunSoundStream          ; 95DF
B1F5_95E2:
    INY                         ; 95E2
    LDA SndChanFlags,X          ; 95E3
    AND #$DF                    ; 95E6
    STA SndChanFlags,X          ; 95E8
    JMP RunSoundStream          ; 95EB
B1F5_95EE:
    LDA SndChanFlags,X          ; 95EE
    AND #$20                    ; 95F1
    BEQ B1F5_95F8               ; 95F3
    JMP B1F5_9616               ; 95F5
B1F5_95F8:
    JSR ReadStreamPointer       ; 95F8
    INY                         ; 95FB
    TYA                         ; 95FC
    CLC                         ; 95FD
    ADC SndStreamPtr            ; 95FE
    STA SndReturnLo,X           ; 9600
    LDA #$00                    ; 9603
    TAY                         ; 9605
    ADC SndStreamPtr+1          ; 9606
    STA SndReturnHi,X           ; 9608
    LDA SndChanFlags,X          ; 960B
    ORA #$20                    ; 960E
    STA SndChanFlags,X          ; 9610
    JMP B1F5_956B               ; 9613
B1F5_9616:
    LDA SndReturnLo,X           ; 9616
    STA SndStreamPtr            ; 9619
    LDA SndReturnHi,X           ; 961B
    STA SndStreamPtr+1          ; 961E
    LDA SndChanFlags,X          ; 9620
    AND #$DF                    ; 9623
    STA SndChanFlags,X          ; 9625
    LDY #$00                    ; 9628
    JMP RunSoundStream          ; 962A
EndSoundChannel:
; clears the channel's sound number and jumps through its end-handler table
    LDA SndChanSound,X          ; 962D
    STA SndScratch              ; 9630
    LDA #$00                    ; 9632
    STA SndChanSound,X          ; 9634
    TXA                         ; 9637
    ASL A                       ; 9638
    TAX                         ; 9639
    LDA B1F5_97E9,X             ; 963A
    STA SndPtr                  ; 963D
    INX                         ; 963F
    LDA B1F5_97E9,X             ; 9640
    STA SndPtr+1                ; 9643
    LDX SndCurChannel           ; 9645
    JMP (SndPtr)                ; 9648
B1F5_964B:
; data region $3EB64B-$3EB656 (code): sound driver code, reached from the jump tables at $97E1, $97E9, $97F5, $9407 or from decoded driver code by branches and calls
    LDA #$30                    ; 964B
    JSR GetChannelRegister      ; 964D
    BCS B1F5_9658               ; 9650
    STA SQ1_VOL,X               ; 9652
    JSR SoundRegisterDelay      ; 9655
B1F5_9658:
    LDX SndCurChannel           ; 9658
    RTS                         ; 965B
SilenceTriangle:
; SND_CHN $0B, triangle linear counter 0, SND_CHN $0F
    LDA #$0B                    ; 965C
    STA SND_CHN                 ; 965E
    LDA #$00                    ; 9661
    STA TRI_LINEAR              ; 9663
    LDA #$0F                    ; 9666
    STA SND_CHN                 ; 9668
    RTS                         ; 966B
B1F5_966C:
    LDX SndCurRegOffset         ; 966C
    LDA #$30                    ; 966F
    STA SQ1_VOL,X               ; 9671
    JSR SoundRegisterDelay      ; 9674
    LDA #$7F                    ; 9677
    STA SQ1_SWEEP,X             ; 9679
    JSR SoundRegisterDelay      ; 967C
    LDA SndChanFlags+4          ; 967F
    AND #$F9                    ; 9682
    STA SndChanFlags+4          ; 9684
    STX SndStoppedReg           ; 9687
    LDA SndChanSound,X          ; 968A
    BEQ B1F5_9695               ; 968D
    LDY SndCurRegOffset         ; 968F
    JSR RestoreMusicChannel     ; 9692
B1F5_9695:
    LDX SndCurChannel           ; 9695
    RTS                         ; 9698
B1F5_9699:
; data region $3EB699-$3EB699 (code): bank 1F5 $9699: first byte (LDA opcode) of the noise channel's end routine (LDA #$30 / STA $400C / JSR $96BF / RTS): entry 3 (word $9699 at $97EF) of the per-channel end-routine table $97E9, which the end-of-sound code reads at $963A/$9640 with X = channel * 2 (TXA / ASL A / TAX at $9637) and enters with JMP ($00F2) at $9648 when the sound on channel 3 (noise) ends; the read flag in the log is only the discarded read after the RTS at $9698; the rest is noted at $969A
    LDA #$30                    ; 9699
    STA NOISE_VOL               ; 969B
    JSR SoundRegisterDelay      ; 969E
    RTS                         ; 96A1
SaveStreamPointer:
; stores the stream position + Y + 1 as the channel's stream pointer
    INY                         ; 96A2
    TYA                         ; 96A3
    CLC                         ; 96A4
    ADC SndStreamPtr            ; 96A5
    STA SndStreamLo,X           ; 96A7
    LDA #$00                    ; 96AA
    ADC SndStreamPtr+1          ; 96AC
    STA SndStreamHi,X           ; 96AE
    RTS                         ; 96B1
ReadStreamPointer:
; the next two stream bytes become the channel's stream pointer
    INY                         ; 96B2
    LDA (SndStreamPtr),Y        ; 96B3
    STA SndStreamLo,X           ; 96B5
    INY                         ; 96B8
    LDA (SndStreamPtr),Y        ; 96B9
    STA SndStreamHi,X           ; 96BB
    RTS                         ; 96BE
SoundRegisterDelay:
; ten NOPs; called after every APU register write
    NOP                         ; 96BF
    NOP                         ; 96C0
    NOP                         ; 96C1
    NOP                         ; 96C2
    NOP                         ; 96C3
    NOP                         ; 96C4
    NOP                         ; 96C5
    NOP                         ; 96C6
    NOP                         ; 96C7
    NOP                         ; 96C8
    RTS                         ; 96C9
UpdateSound:
; called by the NMI: CheckPowerAndIdle, then the sound request ($FF none, $FE stop all, otherwise StartSoundRequest), then UpdateSoundChannels
    JSR CheckPowerAndIdle       ; 96CA
    LDA SndRequest              ; 96CD
    CMP #$FF                    ; 96D0
    BEQ B1F5_96E0               ; 96D2
    CMP #$FE                    ; 96D4
    BEQ B1F5_96E4               ; 96D6
    JSR StartSoundRequest       ; 96D8
    LDA #$FF                    ; 96DB
    STA SndRequest              ; 96DD
B1F5_96E0:
    JSR UpdateSoundChannels     ; 96E0
    RTS                         ; 96E3
B1F5_96E4:
    LDA #$00                    ; 96E4
    STA SndChanSound            ; 96E6
    STA SndChanSound+1          ; 96E9
    STA SndChanSound+2          ; 96EC
    STA SndChanSound+3          ; 96EF
    STA SndChanSound+4          ; 96F2
    STA SndChanSound+5          ; 96F5
    JSR SilenceAPU              ; 96F8
    JSR UpdateSoundChannels     ; 96FB
    LDA #$FF                    ; 96FE
    STA SndRequest              ; 9700
    RTS                         ; 9703
StartSoundRequest:
; the sound request through a table to StartSound
    LDY SndRequest              ; 9704
    LDA B1F5_9AB0,Y             ; 9707
    JSR StartSound              ; 970A
    RTS                         ; 970D
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; no song of this game has such a note
; data region $3EB70E-$3EB70E (code): bank 1F5 $970E: first byte (STA opcode) of the drum-sound routine at $970E (STA $05CB / LDA #$3D / JSR $9720 / LDA $05CB / JSR $8A59 / TAY / LDA #$07 / RTS), the target of JMP $970E at $8F46 in the noise-channel note routine: taken for a drum-table value below $37 (CMP #$37 / BCS at $8F42), i.e. table entries 0-4 ($01-$05); the read flag in the log is only the discarded read after the RTS at $970D; the rest is noted at $970F
    STA SndPeriodHistHi+2       ; 970E
    LDA #$3D                    ; 9711
    JSR SelectSoundStubY        ; 9713
    LDA SndPeriodHistHi+2       ; 9716
    JSR StartSound              ; 9719
    TAY                         ; 971C
    LDA #$07                    ; 971D
    RTS                         ; 971F
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7 (same code as SelectSoundStubY in other games)
    LDY #$31                    ; 9720
    CMP #$32                    ; 9722
    BEQ B1F5_972C               ; 9724
    CMP #$36                    ; 9726
    BEQ B1F5_972C               ; 9728
    LDY #$3D                    ; 972A
B1F5_972C:
    LDA #$07                    ; 972C
    RTS                         ; 972E
CheckPowerAndIdle:
; CheckPowerButton then CheckIdlePowerOff
    JSR CheckPowerButton        ; 972F
    JSR CheckIdlePowerOff       ; 9732
    RTS                         ; 9735
CheckPowerButton:
; on a change of $412C bit 7: a short press jumps to ReturnToMenu, a hold of $0FF4 frames writes $411C (power off) and clears the signature $0FFC-$0FFF
    LDA PowerSwitchState        ; 9736
    EOR VT_412C                 ; 9739
    AND #$80                    ; 973C
    BEQ B1F5_9774               ; 973E
    LDA VT_412C                 ; 9740
    AND #$80                    ; 9743
    STA PowerSwitchState        ; 9745
    LDA PowerSwitchState        ; 9748
    AND #$80                    ; 974B
    BNE B1F5_976E               ; 974D
    LDA PowerPressTime          ; 974F
    CMP PowerShortPress         ; 9752
    BCS B1F5_975A               ; 9755
    JMP ReturnToMenu            ; 9757
B1F5_975A:
    LDA #$04                    ; 975A
    STA VT_411C                 ; 975C
    LDA #$00                    ; 975F
    STA WarmBootSignature       ; 9761
    STA WarmBootSignature+1     ; 9764
    STA WarmBootSignature+2     ; 9767
    STA WarmBootSignature+3     ; 976A
    RTS                         ; 976D
B1F5_976E:
    LDA #$00                    ; 976E
    STA PowerPressTime          ; 9770
    RTS                         ; 9773
B1F5_9774:
    LDA PowerSwitchState        ; 9774
    BEQ B1F5_9783               ; 9777
    LDA PowerPressTime          ; 9779
    CMP #$FF                    ; 977C
    BEQ B1F5_9783               ; 977E
    INC PowerPressTime          ; 9780
B1F5_9783:
    RTS                         ; 9783
CheckIdlePowerOff:
; idle counter $0FF2/$0FF3 reset by any held button; past $0FF6/$0FF7 writes $411C (power off) and clears the signature
    LDA VT_412C                 ; 9784
    AND #$80                    ; 9787
    BNE B1F5_97CE               ; 9789
    LDA PadHeld                 ; 978B
    BEQ B1F5_9798               ; 978D
    LDA #$00                    ; 978F
    STA IdleTimer               ; 9791
    STA IdleTimer+1             ; 9794
    RTS                         ; 9797
B1F5_9798:
    LDA IdleTimer               ; 9798
    CLC                         ; 979B
    ADC #$01                    ; 979C
    STA IdleTimer               ; 979E
    LDA IdleTimer+1             ; 97A1
    ADC #$00                    ; 97A4
    STA IdleTimer+1             ; 97A6
    LDA IdleTimer+1             ; 97A9
    CMP IdleLimit+1             ; 97AC
    BCC B1F5_97CE               ; 97AF
    BNE B1F5_97BB               ; 97B1
    LDA IdleTimer               ; 97B3
    CMP IdleLimit               ; 97B6
    BCC B1F5_97CE               ; 97B9
B1F5_97BB:
    LDA #$04                    ; 97BB
    STA VT_411C                 ; 97BD
    LDA #$00                    ; 97C0
    STA WarmBootSignature       ; 97C2
    STA WarmBootSignature+1     ; 97C5
    STA WarmBootSignature+2     ; 97C8
    STA WarmBootSignature+3     ; 97CB
B1F5_97CE:
    RTS                         ; 97CE
B1F5_97CF:
; data region $3EB7CF-$3EB7CF (table): bank 1F5 $97CF: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $97CF, read by LDA $97CF,X at $8F3C in the noise-channel note routine $8F21 with X = the high nibble of the stream byte (four LSR at $8F23, TAX at $8F36; nibble $F returns at $8F30 and $C at $8F35, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $970E at $8F46 starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $97CE sets it too; entries 1-11 are noted at $97D0
    .byte $01
; data region $3EB7D0-$3EB7DA (table): bank 1F5: byte table read at $8F3D with X = command >> 4 (values $F and $C branch away before), entries 0-11 here (13-14 fall in the next table)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1F5_97DB:
    .byte $00,$04,$08,$0C,$00,$0C
B1F5_97E1:
    .addr StepVolumeEnvelope    ; 97E1
; data region $3EB7E3-$3EB7E4 (table): jump table, 4 words, read at $8C12 with $0C65-flags & 6
    .addr B1F5_8D09             ; 97E3
    .addr B1F5_8D1D             ; 97E5
    .addr B1F5_8D6E             ; 97E7
B1F5_97E9:
; data region $3EB7E9-$3EB7F4 (table): per-channel end-of-sound jump table, 6 words, read at $963A with channel*2
    .addr B1F5_964B             ; 97E9
    .addr B1F5_964B             ; 97EB
    .addr SilenceTriangle       ; 97ED
    .addr B1F5_9699             ; 97EF
    .addr B1F5_966C             ; 97F1
    .addr B1F5_964B             ; 97F3
B1F5_97F5:
    .addr B1F5_9348             ; 97F5
    .addr B1F5_9372             ; 97F7
    .addr B1F5_93D8             ; 97F9
    .addr RunStreamControl      ; 97FB
B1F5_97FD:
; data region $3EB7FD-$3EB844 (table): bank 1F5: note period words, 36 decreasing values ($97FD-$9844); read at $9132 (base $97FD, notes transposed down) and $9197 (base $9815: note number * 2 + transposition)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1F5_9815:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B1F5_9845:
; data region $3EB845-$3EB858 (sound): sound data of the drum sounds 1-5 (the driver's drum table maps noise-channel notes to them), read by the sound driver; found by running the driver's own code (StartSound, then UpdateSoundChannels once per frame) on each
    .byte $00,$05
    .addr B1F5_9A93             ; 9847
B1F5_9849:
    .byte $00,$05
    .addr B1F5_9A93             ; 984B
B1F5_984D:
    .byte $00,$05
    .addr B1F5_9A99             ; 984F
B1F5_9851:
    .byte $00,$05
    .addr B1F5_9AA6             ; 9853
B1F5_9855:
    .byte $00,$05
    .addr B1F5_9AA6             ; 9857
B1F5_9859:
; data region $3EB859-$3EB8BA (table): bank 1F5: envelope pointer table read by StepVolumeEnvelope at $8C5D (envelope number * 2), 49 words, ending where the first record ($98BB) starts
    .addr B1F5_98BB             ; 9859
    .addr B1F5_98C1             ; 985B
    .addr B1F5_98C7             ; 985D
    .addr B1F5_98CD             ; 985F
    .addr B1F5_98D3             ; 9861
    .addr B1F5_98DA             ; 9863
    .addr B1F5_98E0             ; 9865
    .addr B1F5_98E6             ; 9867
    .addr B1F5_98EC             ; 9869
    .addr B1F5_98F3             ; 986B
    .addr B1F5_98F7             ; 986D
    .addr B1F5_98FD             ; 986F
    .addr B1F5_9903             ; 9871
    .addr B1F5_990D             ; 9873
    .addr B1F5_9913             ; 9875
    .addr B1F5_9919             ; 9877
    .addr B1F5_991E             ; 9879
    .addr B1F5_9925             ; 987B
    .addr B1F5_992C             ; 987D
    .addr B1F5_9932             ; 987F
    .addr B1F5_9937             ; 9881
    .addr B1F5_993D             ; 9883
    .addr B1F5_9944             ; 9885
    .addr B1F5_994A             ; 9887
    .addr B1F5_9951             ; 9889
    .addr B1F5_9957             ; 988B
    .addr B1F5_9960             ; 988D
    .addr B1F5_9965             ; 988F
    .addr B1F5_996C             ; 9891
    .addr B1F5_9972             ; 9893
    .addr B1F5_9979             ; 9895
    .addr B1F5_997F             ; 9897
    .addr B1F5_9985             ; 9899
    .addr B1F5_998E             ; 989B
    .addr B1F5_9996             ; 989D
    .addr B1F5_999C             ; 989F
    .addr B1F5_99A1             ; 98A1
    .addr B1F5_99A7             ; 98A3
    .addr B1F5_99AE             ; 98A5
    .addr B1F5_99B5             ; 98A7
    .addr B1F5_99BB             ; 98A9
    .addr B1F5_99C2             ; 98AB
    .addr B1F5_99D1             ; 98AD
    .addr B1F5_99E0             ; 98AF
    .addr B1F5_99EF             ; 98B1
    .addr B1F5_99FE             ; 98B3
    .addr B1F5_9A03             ; 98B5
    .addr B1F5_9A04             ; 98B7
    .addr B1F5_9A14             ; 98B9
B1F5_98BB:
; data region $3EB8BB-$3EBA22 (sound): bank 1F5: envelope records pointed to by the envelope pointer table at $9859 (bytes read through ($F2),Y by StepVolumeEnvelope; each record ends with $FF or with $FE and its loop-count byte)
    .byte $14,$25,$34,$30,$11,$FF
B1F5_98C1:
    .byte $16,$25,$34,$30,$11,$FF
B1F5_98C7:
    .byte $15,$16,$15,$14,$13,$FF
B1F5_98CD:
    .byte $14,$25,$34,$43,$52,$FF
B1F5_98D3:
    .byte $18,$17,$16,$15,$14,$13,$FF
B1F5_98DA:
    .byte $14,$25,$36,$35,$34,$FF
B1F5_98E0:
    .byte $17,$28,$37,$30,$12,$FF
B1F5_98E6:
    .byte $17,$16,$15,$14,$13,$FF
B1F5_98EC:
    .byte $14,$15,$16,$15,$14,$13,$FF
B1F5_98F3:
    .byte $16,$25,$34,$FF
B1F5_98F7:
    .byte $16,$15,$34,$43,$52,$FF
B1F5_98FD:
    .byte $14,$14,$34,$43,$52,$FF
B1F5_9903:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B1F5_990D:
    .byte $16,$15,$34,$43,$52,$FF
B1F5_9913:
    .byte $1A,$24,$23,$12,$11,$FF
B1F5_9919:
    .byte $19,$25,$34,$43,$FF
B1F5_991E:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B1F5_9925:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B1F5_992C:
    .byte $16,$15,$24,$33,$43,$FF
B1F5_9932:
    .byte $17,$15,$14,$43,$FF
B1F5_9937:
    .byte $1B,$16,$25,$34,$43,$FF
B1F5_993D:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B1F5_9944:
    .byte $19,$16,$25,$34,$43,$FF
B1F5_994A:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1F5_9951:
    .byte $16,$16,$15,$14,$13,$FF
B1F5_9957:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B1F5_9960:
    .byte $18,$35,$24,$13,$FF
B1F5_9965:
    .byte $17,$16,$35,$34,$33,$12,$FF
B1F5_996C:
    .byte $15,$16,$15,$14,$13,$FF
B1F5_9972:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1F5_9979:
    .byte $1A,$18,$17,$16,$15,$FF
B1F5_997F:
    .byte $18,$16,$25,$34,$43,$FF
B1F5_9985:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B1F5_998E:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B1F5_9996:
    .byte $16,$15,$24,$33,$42,$FF
B1F5_999C:
    .byte $14,$25,$34,$43,$FF
B1F5_99A1:
    .byte $15,$27,$16,$15,$14,$FF
B1F5_99A7:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B1F5_99AE:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B1F5_99B5:
    .byte $14,$16,$15,$14,$13,$FF
B1F5_99BB:
    .byte $14,$14,$35,$44,$53,$42,$FF
B1F5_99C2:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1F5_99D1:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1F5_99E0:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1F5_99EF:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B1F5_99FE:
    .byte $FB,$10,$17,$FE,$FF
B1F5_9A03:
    .byte $FF
B1F5_9A04:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1F5_9A14:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1F5_9A23:
; data region $3EBA23-$3EBA2F (table): DMC sample table, 28 entries of 4 bytes for $4010-$4013, read at $8F8C; index = noise note + $0CD6 (3, $0F or $1B), up to $26
    .byte $0F
B1F5_9A24:
    .byte $00
B1F5_9A25:
    .byte $05
B1F5_9A26:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B1F5_9A93:
    .byte $01,$45,$24,$21,$11,$FF
B1F5_9A99:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B1F5_9AA6:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1F5_9AB0:
    .byte $28
; data region $3EBAB1-$3EBADF (table): sound request table, 48 bytes up to the pointer table, read at $9707 with the request number ($05CD)
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06
    .byte $07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16
    .byte $17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1F5_9AE0:
; data region $3EBAE0-$3EBB2F (table): sound pointer table, $37 words (CMP #$37 at $8A5C), read at $8A76
    .byte $00,$00
    .addr B1F5_9845             ; 9AE2
    .addr B1F5_9849             ; 9AE4
    .addr B1F5_984D             ; 9AE6
    .addr B1F5_9851             ; 9AE8
    .addr B1F5_9855             ; 9AEA
    .addr B1F5_9C43             ; 9AEC
    .addr B1F5_9C2B             ; 9AEE
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr B1F5_9B32             ; 9B30
B1F5_9B32:
    .byte $02,$00
    .addr B1F5_9B3C             ; 9B34
    .byte $01
    .addr B1F5_9B7E             ; 9B37
    .byte $02
    .addr B1F5_9BDF             ; 9B3A
B1F5_9B3C:
    .byte $E9,$30,$EA,$04,$D5,$B1,$17,$72,$E4,$91,$E3,$01,$41,$03,$E4,$91
    .byte $E3,$41,$01,$E4,$91,$E3,$21,$51,$23,$E4,$91,$E3,$51,$21,$41,$71
    .byte $B1,$73,$41,$B1,$71,$93,$93,$93,$93,$B1,$91,$71,$B1,$B7,$91,$41
    .byte $01,$91,$97,$51,$21,$91,$51,$41,$21,$E4,$B1,$71,$9F,$FE,$FF
    .addr B1F5_9B3C             ; 9B7B
; data region $3EBB7D-$3EBB7D (unused): a $FD byte after the closing $FE $FF jump (to $9B3C) of the stream before it: the jump is always taken, so the stream parser never reads it (the streams ending at $9BDD and $9C29 end the same way)
    .byte $FD
B1F5_9B7E:
    .byte $EA,$04,$D5,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$21,$91,$51,$91,$21,$91,$51,$91,$E4,$B1,$E3,$71,$41,$71
    .byte $E4,$B1,$E3,$71,$41,$71,$E4,$91,$E3,$01,$41,$91,$01,$41,$91,$E2
    .byte $01,$41,$E3,$B1,$71,$41,$71,$41,$E4,$B1,$71,$E2,$41,$01,$E3,$91
    .byte $41,$91,$41,$01,$E4,$91,$E2,$21,$E3,$91,$51,$21,$B1,$71,$41,$E4
    .byte $B1,$91,$E3,$01,$41,$91,$E4,$91,$E3,$01,$41,$91,$FE,$FF
    .addr B1F5_9B7E             ; 9BDC
; data region $3EBBDE-$3EBBDE (unused): a $FD byte after the closing $FE $FF jump (to $9B7E) of the stream before it, never read because the jump is always taken
    .byte $FD
B1F5_9BDF:
    .byte $EA,$04,$D5,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$C1
    .byte $41,$41,$C1,$C1,$41,$41,$C1,$C1,$41,$41,$C1,$41,$41,$41,$41,$C1
    .byte $41,$41,$41,$C1,$41,$21,$21,$C1,$21,$41,$41,$C1,$41,$E4,$91,$C1
    .byte $E3,$01,$C1,$41,$C1,$91,$C1,$FE,$FF
    .addr B1F5_9BDF             ; 9C28
; data region $3EBC2A-$3EBC2A (unused): a $FD byte after the closing $FE $FF jump (to $9BDF) of the stream before it, never read because the jump is always taken
    .byte $FD
B1F5_9C2B:
    .byte $00,$04
    .addr B1F5_9C2F             ; 9C2D
B1F5_9C2F:
    .byte $08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B1F5_9C43:
    .byte $00,$04
    .addr B1F5_9C47             ; 9C45
B1F5_9C47:
    .byte $0F,$10,$AA,$F0,$EF,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
