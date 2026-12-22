; Sky Mission -- bank $1DC, file $3B8000-$3B9FFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 2405, graphics 0, untouched 3783
.segment "BANK_1DC"

; data region $3B8000-$3B8000 (unused): bank 1DC $8000: bank number byte $04 (the bank's index in the module, as in the module's other banks); never read in the recordings and no instruction has it as operand
    .byte $04
B1DC_8001:
    .addr B1DC_808D             ; 8001
    .addr B1DC_80A9             ; 8003
    .addr B1DC_80C5             ; 8005
    .addr B1DC_80E1             ; 8007
    .addr B1DC_80FD             ; 8009
    .addr B1DC_8119             ; 800B
    .addr B1DC_8135             ; 800D
    .addr B1DC_8151             ; 800F
    .addr B1DC_816D             ; 8011
    .addr B1DC_8185             ; 8013
    .addr B1DC_819D             ; 8015
    .addr B1DC_81B5             ; 8017
; data region $3B8019-$3B8026 (table): bank 1DC: sprite record pointer table read by DrawSpriteByIndex/DrawObject ($8001 + sprite number * 2) with this bank at $8000, 70 words up to the first record at $808D (other entries read in recorded play)
    .addr B1DC_81CD             ; 8019
    .addr B1DC_81E5             ; 801B
    .addr B1DC_81FD             ; 801D
    .addr B1DC_8215             ; 801F
    .addr B1DC_822D             ; 8021
    .addr B1DC_8245             ; 8023
    .addr B1DC_825D             ; 8025
    .addr B1DC_8275             ; 8027
    .addr B1DC_828D             ; 8029
    .addr B1DC_82A9             ; 802B
    .addr B1DC_82C5             ; 802D
    .addr B1DC_82E1             ; 802F
    .addr B1DC_82FD             ; 8031
    .addr B1DC_8319             ; 8033
    .addr B1DC_8335             ; 8035
    .addr B1DC_8351             ; 8037
    .addr B1DC_836D             ; 8039
    .addr B1DC_8389             ; 803B
    .addr B1DC_83A5             ; 803D
    .addr B1DC_83C1             ; 803F
    .addr B1DC_83DD             ; 8041
    .addr B1DC_83F9             ; 8043
    .addr B1DC_8415             ; 8045
    .addr B1DC_8431             ; 8047
    .addr B1DC_844D             ; 8049
    .addr B1DC_8479             ; 804B
    .addr B1DC_849D             ; 804D
    .addr B1DC_84C1             ; 804F
    .addr B1DC_84DD             ; 8051
    .addr B1DC_84F9             ; 8053
    .addr B1DC_8521             ; 8055
    .addr B1DC_8549             ; 8057
    .addr B1DC_8571             ; 8059
    .addr B1DC_8599             ; 805B
    .addr B1DC_85C5             ; 805D
    .addr B1DC_85ED             ; 805F
    .addr B1DC_8619             ; 8061
    .addr B1DC_8635             ; 8063
    .addr B1DC_8651             ; 8065
    .addr B1DC_866D             ; 8067
    .addr B1DC_8689             ; 8069
    .addr B1DC_86A5             ; 806B
    .addr B1DC_86C1             ; 806D
    .addr B1DC_86DD             ; 806F
    .addr B1DC_86F9             ; 8071
    .addr B1DC_8715             ; 8073
    .addr B1DC_8731             ; 8075
    .addr B1DC_874D             ; 8077
    .addr B1DC_8769             ; 8079
    .addr B1DC_8785             ; 807B
    .addr B1DC_87A1             ; 807D
    .addr B1DC_87BD             ; 807F
    .addr B1DC_87D9             ; 8081
    .addr B1DC_8801             ; 8083
    .addr B1DC_882D             ; 8085
    .addr B1DC_8855             ; 8087
; data region $3B8089-$3B808C (table): bank 1DC: sprite record pointer table read by DrawSpriteByIndex/DrawObject ($8001 + sprite number * 2) with this bank at $8000, 70 words up to the first record at $808D (other entries read in recorded play)
    .addr B1DC_8881             ; 8089
    .addr B1DC_889D             ; 808B
B1DC_808D:
; data region $3B808D-$3B809E (table): bank 1DC: sprite record at $808D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 808F
    .byte $00,$00,$00,$00,$00,$00,$0F,$07,$01,$09,$0F,$07,$01,$09
; data region $3B809F-$3B809F (unused): byte +$12 of sprite record $808D (entry 0 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F1,$F9,$01,$00,$F1,$01,$03,$00
B1DC_80A9:
; data region $3B80A9-$3B80BA (table): bank 1DC: sprite record at $80A9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 80AB
    .byte $00,$00,$00,$00,$00,$00,$0F,$07,$01,$09,$0F,$07,$01,$09
; data region $3B80BB-$3B80BB (unused): byte +$12 of sprite record $80A9 (entry 1 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F1,$F9,$05,$00,$F1,$01,$07,$00
B1DC_80C5:
; data region $3B80C5-$3B80D6 (table): bank 1DC: sprite record at $80C5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 80C7
    .byte $00,$00,$00,$00,$00,$00,$0C,$07,$04,$09,$0C,$07,$04,$09
; data region $3B80D7-$3B80D7 (unused): byte +$12 of sprite record $80C5 (entry 2 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F4,$F9,$09,$00,$F4,$01,$0B,$00
B1DC_80E1:
; data region $3B80E1-$3B80F2 (table): bank 1DC: sprite record at $80E1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 80E3
    .byte $00,$00,$00,$00,$00,$00,$0C,$07,$04,$09,$0C,$07,$04,$09
; data region $3B80F3-$3B80F3 (unused): byte +$12 of sprite record $80E1 (entry 3 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F4,$F9,$0D,$00,$F4,$01,$0F,$00
B1DC_80FD:
; data region $3B80FD-$3B810E (table): bank 1DC: sprite record at $80FD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 80FF
B1DC_8101:
    .byte $00
B1DC_8102:
    .byte $00,$00,$00,$00,$00,$0F,$07,$01,$09,$0F,$07,$01,$09
; data region $3B810F-$3B810F (unused): byte +$12 of sprite record $80FD (entry 4 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F1,$F9,$03,$40,$F1,$01,$01,$40
B1DC_8119:
; data region $3B8119-$3B812A (table): bank 1DC: sprite record at $8119 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 811B
    .byte $00,$00,$00,$00,$00,$00,$0F,$07,$01,$09,$0F,$07,$01,$09
; data region $3B812B-$3B812B (unused): byte +$12 of sprite record $8119 (entry 5 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F1,$F9,$07,$40,$F1,$01,$11,$00
B1DC_8135:
; data region $3B8135-$3B8146 (table): bank 1DC: sprite record at $8135 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8137
    .byte $00,$00,$00,$00,$00,$00,$0F,$07,$01,$09,$0F,$07,$01,$09
; data region $3B8147-$3B8147 (unused): byte +$12 of sprite record $8135 (entry 6 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F1,$F9,$0B,$C0,$F1,$01,$09,$C0
B1DC_8151:
; data region $3B8151-$3B8162 (table): bank 1DC: sprite record at $8151 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8153
    .byte $00,$00,$00,$00,$00,$00,$0F,$07,$01,$09,$0F,$07,$01,$09
; data region $3B8163-$3B8163 (unused): byte +$12 of sprite record $8151 (entry 7 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F1,$F9,$0F,$C0,$F1,$01,$0D,$C0
B1DC_816D:
; data region $3B816D-$3B817E (table): bank 1DC: sprite record at $816D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 816F
    .byte $00,$00,$00,$00,$00,$00,$04,$03,$0C,$0D,$04,$03,$0C,$0D
; data region $3B817F-$3B817F (unused): byte +$12 of sprite record $816D (entry 8 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$01,$FC,$FD,$13,$00
B1DC_8185:
; data region $3B8185-$3B8196 (table): bank 1DC: sprite record at $8185 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8187
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3B8197-$3B8197 (unused): byte +$12 of sprite record $8185 (entry 9 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78
; data region $3B8198-$3B819C (sprite): bank 1DC: sprite record at $8185 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$15,$00
B1DC_819D:
; data region $3B819D-$3B81AE (table): bank 1DC: sprite record at $819D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 819F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3B81AF-$3B81AF (unused): byte +$12 of sprite record $819D (entry 10 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78
; data region $3B81B0-$3B81B4 (sprite): bank 1DC: sprite record at $819D (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$17,$00
B1DC_81B5:
; data region $3B81B5-$3B81C6 (table): bank 1DC: sprite record at $81B5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 81B7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3B81C7-$3B81C7 (unused): byte +$12 of sprite record $81B5 (entry 11 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78
; data region $3B81C8-$3B81CC (sprite): bank 1DC: sprite record at $81B5 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$19,$00
B1DC_81CD:
; data region $3B81CD-$3B81DE (table): bank 1DC: sprite record at $81CD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 81CF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3B81DF-$3B81DF (unused): byte +$12 of sprite record $81CD (entry 12 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78
; data region $3B81E0-$3B81E4 (sprite): bank 1DC: sprite record at $81CD (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$1B,$00
B1DC_81E5:
; data region $3B81E5-$3B81F6 (table): bank 1DC: sprite record at $81E5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 81E7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3B81F7-$3B81F7 (unused): byte +$12 of sprite record $81E5 (entry 13 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78
; data region $3B81F8-$3B81FC (sprite): bank 1DC: sprite record at $81E5 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$1D,$00
B1DC_81FD:
; data region $3B81FD-$3B820E (table): bank 1DC: sprite record at $81FD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 81FF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3B820F-$3B820F (unused): byte +$12 of sprite record $81FD (entry 14 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$01,$F8,$FC,$1F,$00
B1DC_8215:
    .byte $00,$00
    .addr B1DC_88CD             ; 8217
; data region $3B8219-$3B8226 (table): bank 1DC: sprite record at $8215 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3B8227-$3B8227 (unused): byte +$12 of sprite record $8215 (entry 15 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78
; data region $3B8228-$3B822C (sprite): bank 1DC: sprite record at $8215 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$21,$00
B1DC_822D:
; data region $3B822D-$3B823E (table): bank 1DC: sprite record at $822D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 822F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3B823F-$3B823F (unused): byte +$12 of sprite record $822D (entry 16 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78
; data region $3B8240-$3B8244 (sprite): bank 1DC: sprite record at $822D (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$23,$00
B1DC_8245:
; data region $3B8245-$3B8256 (table): bank 1DC: sprite record at $8245 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8247
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3B8257-$3B8257 (unused): byte +$12 of sprite record $8245 (entry 17 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78
; data region $3B8258-$3B825C (sprite): bank 1DC: sprite record at $8245 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$25,$00
B1DC_825D:
; data region $3B825D-$3B826E (table): bank 1DC: sprite record at $825D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 825F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3B826F-$3B826F (unused): byte +$12 of sprite record $825D (entry 18 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78
; data region $3B8270-$3B8274 (sprite): bank 1DC: sprite record at $825D (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$27,$00
B1DC_8275:
; data region $3B8275-$3B8286 (table): bank 1DC: sprite record at $8275 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8277
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $3B8287-$3B8287 (unused): byte +$12 of sprite record $8275 (entry 19 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$01,$F8,$FC,$29,$00
B1DC_828D:
; data region $3B828D-$3B829E (table): bank 1DC: sprite record at $828D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 828F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B829F-$3B829F (unused): byte +$12 of sprite record $828D (entry 20 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$2B,$00,$F8,$00,$2D,$00
B1DC_82A9:
; data region $3B82A9-$3B82BA (table): bank 1DC: sprite record at $82A9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 82AB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B82BB-$3B82BB (unused): byte +$12 of sprite record $82A9 (entry 21 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$2F,$00,$F8,$00,$31,$00
B1DC_82C5:
; data region $3B82C5-$3B82D6 (table): bank 1DC: sprite record at $82C5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 82C7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B82D7-$3B82D7 (unused): byte +$12 of sprite record $82C5 (entry 22 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$2D,$C0,$F8,$00,$2B,$C0
B1DC_82E1:
; data region $3B82E1-$3B82F2 (table): bank 1DC: sprite record at $82E1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 82E3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B82F3-$3B82F3 (unused): byte +$12 of sprite record $82E1 (entry 23 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$31,$C0,$F8,$00,$2F,$C0
B1DC_82FD:
; data region $3B82FD-$3B830B (table): bank 1DC: sprite record at $82FD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 82FF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$78,$02
    .byte $F8,$F8,$33,$00,$F8,$00,$35,$00
B1DC_8319:
; data region $3B8319-$3B832A (table): bank 1DC: sprite record at $8319 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 831B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B832B-$3B832B (unused): byte +$12 of sprite record $8319 (entry 25 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$37,$00,$F8,$00,$39,$00
B1DC_8335:
; data region $3B8335-$3B8346 (table): bank 1DC: sprite record at $8335 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8337
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B8347-$3B8347 (unused): byte +$12 of sprite record $8335 (entry 26 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$3B,$00,$F8,$00,$3D,$00
B1DC_8351:
; data region $3B8351-$3B8362 (table): bank 1DC: sprite record at $8351 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8353
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B8363-$3B8363 (unused): byte +$12 of sprite record $8351 (entry 27 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$3B,$00,$F8,$00,$3D,$00
B1DC_836D:
; data region $3B836D-$3B837E (table): bank 1DC: sprite record at $836D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 836F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B837F-$3B837F (unused): byte +$12 of sprite record $836D (entry 28 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$3F,$00,$F8,$00,$01,$04
B1DC_8389:
; data region $3B8389-$3B839A (table): bank 1DC: sprite record at $8389 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 838B
    .byte $00,$00,$00,$00,$00,$00,$07,$08,$09,$08,$07,$08,$09,$08
; data region $3B839B-$3B839B (unused): byte +$12 of sprite record $8389 (entry 29 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F9,$F8,$03,$04,$F9,$00,$03,$44
B1DC_83A5:
; data region $3B83A5-$3B83B6 (table): bank 1DC: sprite record at $83A5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 83A7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B83B7-$3B83B7 (unused): byte +$12 of sprite record $83A5 (entry 30 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$05,$04,$F8,$00,$07,$04
B1DC_83C1:
; data region $3B83C1-$3B83D2 (table): bank 1DC: sprite record at $83C1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 83C3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B83D3-$3B83D3 (unused): byte +$12 of sprite record $83C1 (entry 31 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$09,$04,$F8,$00,$0B,$04
B1DC_83DD:
; data region $3B83DD-$3B83EE (table): bank 1DC: sprite record at $83DD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 83DF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B83EF-$3B83EF (unused): byte +$12 of sprite record $83DD (entry 32 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$0D,$04,$F8,$00,$0F,$04
B1DC_83F9:
; data region $3B83F9-$3B840A (table): bank 1DC: sprite record at $83F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 83FB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B840B-$3B840B (unused): byte +$12 of sprite record $83F9 (entry 33 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$11,$04,$F8,$00,$13,$04
B1DC_8415:
    .byte $00,$00
    .addr B1DC_88CD             ; 8417
    .byte $00,$00,$00,$00,$00,$00,$08,$08
; data region $3B8421-$3B8426 (table): bank 1DC: sprite record at $8415 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $08,$08,$08,$08,$08,$08
; data region $3B8427-$3B8427 (unused): byte +$12 of sprite record $8415 (entry 34 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$15,$04,$F8,$00,$17,$04
B1DC_8431:
; data region $3B8431-$3B8442 (table): bank 1DC: sprite record at $8431 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8433
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B8443-$3B8443 (unused): byte +$12 of sprite record $8431 (entry 35 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$19,$04,$F8,$00,$1B,$04
B1DC_844D:
; data region $3B844D-$3B845E (table): bank 1DC: sprite record at $844D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 844F
    .byte $00,$00,$00,$00,$00,$00,$0B,$07,$25,$09,$0B,$07,$25,$09
; data region $3B845F-$3B845F (unused): byte +$12 of sprite record $844D (entry 36 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$06,$F5,$F9,$1D,$04,$F5,$01,$1F,$04,$05,$F9,$21,$04,$05,$01
    .byte $23,$04,$15,$F9,$25,$04,$15,$01,$27,$04
B1DC_8479:
; data region $3B8479-$3B848A (table): bank 1DC: sprite record at $8479 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 847B
    .byte $00,$00,$00,$00,$00,$00,$0B,$07,$15,$09,$0B,$07,$15,$09
; data region $3B848B-$3B848B (unused): byte +$12 of sprite record $8479 (entry 37 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$04,$F5,$F9,$1D,$04,$F5,$01,$1F,$04,$05,$F9,$29,$04,$05,$01
    .byte $2B,$04
B1DC_849D:
; data region $3B849D-$3B84AE (table): bank 1DC: sprite record at $849D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 849F
    .byte $00,$00,$00,$00,$00,$00,$0B,$07,$15,$09,$0B,$07,$15,$09
; data region $3B84AF-$3B84AF (unused): byte +$12 of sprite record $849D (entry 38 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$04,$F5,$F9,$1D,$04,$F5,$01,$1F,$04,$05,$F9,$2D,$04,$05,$01
    .byte $2F,$04
B1DC_84C1:
; data region $3B84C1-$3B84D2 (table): bank 1DC: sprite record at $84C1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 84C3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B84D3-$3B84D3 (unused): byte +$12 of sprite record $84C1 (entry 39 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$31,$04,$F8,$00,$33,$04
B1DC_84DD:
; data region $3B84DD-$3B84EE (table): bank 1DC: sprite record at $84DD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 84DF
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C
; data region $3B84EF-$3B84EF (unused): byte +$12 of sprite record $84DD (entry 40 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F4,$35,$04,$F8,$04,$35,$44
B1DC_84F9:
; data region $3B84F9-$3B84FF (table): bank 1DC: sprite record at $84F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 84FB
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$78,$05
    .byte $F8,$EC,$37,$04,$F8,$F4,$39,$04,$F8,$FC,$3B,$04,$F8,$04,$3D,$04
    .byte $F8,$0C,$3F,$04
B1DC_8521:
; data region $3B8521-$3B8532 (table): bank 1DC: sprite record at $8521 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8523
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14
; data region $3B8533-$3B8533 (unused): byte +$12 of sprite record $8521 (entry 42 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$05,$F8,$EC,$01,$08,$F8,$F4,$03,$08,$F8,$FC,$05,$08,$F8,$04
    .byte $07,$08,$F8,$0C,$09,$08
B1DC_8549:
; data region $3B8549-$3B855A (table): bank 1DC: sprite record at $8549 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 854B
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14
; data region $3B855B-$3B855B (unused): byte +$12 of sprite record $8549 (entry 43 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$05,$F8,$EC,$0B,$08,$F8,$F4,$0D,$08,$F8,$FC,$0F,$08,$F8,$04
    .byte $11,$08,$F8,$0C,$3F,$04
B1DC_8571:
; data region $3B8571-$3B8582 (table): bank 1DC: sprite record at $8571 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8573
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $3B8583-$3B8583 (unused): byte +$12 of sprite record $8571 (entry 44 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$05,$F0,$FC,$13,$08,$F0,$04,$15,$08,$00,$F4,$17,$08,$00,$FC
    .byte $19,$08,$00,$04,$1B,$08
B1DC_8599:
; data region $3B8599-$3B85AA (table): bank 1DC: sprite record at $8599 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 859B
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $3B85AB-$3B85AB (unused): byte +$12 of sprite record $8599 (entry 45 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$06,$F0,$F4,$1D,$08,$F0,$FC,$1F,$08,$F0,$04,$21,$08,$00,$F4
    .byte $23,$08,$00,$FC,$25,$08,$00,$04,$27,$08
B1DC_85C5:
; data region $3B85C5-$3B85D6 (table): bank 1DC: sprite record at $85C5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 85C7
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $3B85D7-$3B85D7 (unused): byte +$12 of sprite record $85C5 (entry 46 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$05,$F0,$FC,$29,$08,$F0,$04,$2B,$08,$00,$F4,$2D,$08,$00,$FC
    .byte $2F,$08,$00,$04,$31,$08
B1DC_85ED:
; data region $3B85ED-$3B85FE (table): bank 1DC: sprite record at $85ED header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 85EF
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $3B85FF-$3B85FF (unused): byte +$12 of sprite record $85ED (entry 47 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$06,$F0,$F4,$33,$08,$F0,$FC,$35,$08,$F0,$04,$37,$08,$00,$F4
    .byte $39,$08,$00,$FC,$3B,$08,$00,$04,$3D,$08
B1DC_8619:
; data region $3B8619-$3B862A (table): bank 1DC: sprite record at $8619 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 861B
    .byte $00,$00,$00,$00,$00,$00,$0F,$07,$01,$09,$0F,$07,$01,$09
; data region $3B862B-$3B862B (unused): byte +$12 of sprite record $8619 (entry 48 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F1,$F9,$3F,$08,$F1,$01,$01,$0C
B1DC_8635:
; data region $3B8635-$3B8646 (table): bank 1DC: sprite record at $8635 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8637
    .byte $00,$00,$00,$00,$00,$00,$0F,$07,$01,$09,$0F,$07,$01,$09
; data region $3B8647-$3B8647 (unused): byte +$12 of sprite record $8635 (entry 49 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F1,$F9,$05,$00,$F1,$01,$07,$00
B1DC_8651:
; data region $3B8651-$3B8662 (table): bank 1DC: sprite record at $8651 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8653
    .byte $00,$00,$00,$00,$00,$00,$0C,$07,$04,$09,$0C,$07,$04,$09
; data region $3B8663-$3B8663 (unused): byte +$12 of sprite record $8651 (entry 50 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F4,$F9,$0D,$00,$F4,$01,$0F,$00
B1DC_866D:
; data region $3B866D-$3B867E (table): bank 1DC: sprite record at $866D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 866F
    .byte $00,$00,$00,$00,$00,$00,$0C,$07,$04,$09,$0C,$07,$04,$09
; data region $3B867F-$3B867F (unused): byte +$12 of sprite record $866D (entry 51 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F4,$F9,$03,$0C,$F4,$01,$05,$0C
B1DC_8689:
; data region $3B8689-$3B869A (table): bank 1DC: sprite record at $8689 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 868B
    .byte $00,$00,$00,$00,$00,$00,$0F,$07,$01,$09,$0F,$07,$01,$09
; data region $3B869B-$3B869B (unused): byte +$12 of sprite record $8689 (entry 52 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F1,$F9,$01,$4C,$F1,$01,$3F,$48
B1DC_86A5:
; data region $3B86A5-$3B86B6 (table): bank 1DC: sprite record at $86A5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 86A7
    .byte $00,$00,$00,$00,$00,$00,$0F,$07,$01,$09,$0F,$07,$01,$09
; data region $3B86B7-$3B86B7 (unused): byte +$12 of sprite record $86A5 (entry 53 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F1,$F9,$07,$40,$F1,$01,$11,$00
B1DC_86C1:
; data region $3B86C1-$3B86D2 (table): bank 1DC: sprite record at $86C1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 86C3
    .byte $00,$00,$00,$00,$00,$00,$0F,$07,$01,$09,$0F,$07,$01,$09
; data region $3B86D3-$3B86D3 (unused): byte +$12 of sprite record $86C1 (entry 54 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F1,$F9,$07,$0C,$F1,$01,$09,$0C
B1DC_86DD:
; data region $3B86DD-$3B86EE (table): bank 1DC: sprite record at $86DD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 86DF
    .byte $00,$00,$00,$00,$00,$00,$0F,$07,$01,$09,$0F,$07,$01,$09
; data region $3B86EF-$3B86EF (unused): byte +$12 of sprite record $86DD (entry 55 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F1,$F9,$0F,$C0,$F1,$01,$0D,$C0
B1DC_86F9:
; data region $3B86F9-$3B86FF (table): bank 1DC: sprite record at $86F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 86FB
    .byte $00,$00,$00,$00
; data region $3B8701-$3B870A (table): bank 1DC: sprite record at $86F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$03,$07,$0D,$09,$03,$07,$0D,$09
; data region $3B870B-$3B870B (unused): byte +$12 of sprite record $86F9 (entry 56 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$FD,$F9,$0B,$0C,$FD,$01,$0D,$0C
B1DC_8715:
; data region $3B8715-$3B8726 (table): bank 1DC: sprite record at $8715 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8717
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B8727-$3B8727 (unused): byte +$12 of sprite record $8715 (entry 57 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$0F,$0C,$F8,$00,$11,$0C
B1DC_8731:
; data region $3B8731-$3B8742 (table): bank 1DC: sprite record at $8731 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8733
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B8743-$3B8743 (unused): byte +$12 of sprite record $8731 (entry 58 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$01,$C4,$F8,$00,$3F,$C0
B1DC_874D:
; data region $3B874D-$3B875E (table): bank 1DC: sprite record at $874D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 874F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B875F-$3B875F (unused): byte +$12 of sprite record $874D (entry 59 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$11,$CC,$F8,$00,$0F,$CC
B1DC_8769:
; data region $3B8769-$3B877A (table): bank 1DC: sprite record at $8769 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 876B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B877B-$3B877B (unused): byte +$12 of sprite record $8769 (entry 60 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$35,$40,$F8,$00,$33,$40
B1DC_8785:
; data region $3B8785-$3B8796 (table): bank 1DC: sprite record at $8785 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8787
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B8797-$3B8797 (unused): byte +$12 of sprite record $8785 (entry 61 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$39,$40,$F8,$00,$37,$40
B1DC_87A1:
; data region $3B87A1-$3B87B2 (table): bank 1DC: sprite record at $87A1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 87A3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B87B3-$3B87B3 (unused): byte +$12 of sprite record $87A1 (entry 62 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$3D,$40,$F8,$00,$3B,$40
B1DC_87BD:
; data region $3B87BD-$3B87CE (table): bank 1DC: sprite record at $87BD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 87BF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B87CF-$3B87CF (unused): byte +$12 of sprite record $87BD (entry 63 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$02,$F8,$F8,$3D,$40,$F8,$00,$3B,$40
B1DC_87D9:
; data region $3B87D9-$3B87EA (table): bank 1DC: sprite record at $87D9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 87DB
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $3B87EB-$3B87EB (unused): byte +$12 of sprite record $87D9 (entry 64 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$05,$F0,$F4,$15,$48,$F0,$FC,$13,$48,$00,$F4,$1B,$48,$00,$FC
    .byte $19,$48,$00,$04,$17,$48
B1DC_8801:
    .byte $00,$00
    .addr B1DC_88CD             ; 8803
    .byte $00,$00,$00,$00,$00,$00,$10,$0C
; data region $3B880D-$3B8812 (table): bank 1DC: sprite record at $8801 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $10,$0C,$10,$0C,$10,$0C
; data region $3B8813-$3B8813 (unused): byte +$12 of sprite record $8801 (entry 65 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$06,$F0,$F4,$13,$0C,$F0,$FC,$15,$0C,$F0,$04,$17,$0C,$00,$F4
    .byte $19,$0C,$00,$FC,$1B,$0C,$00,$04,$1D,$0C
B1DC_882D:
; data region $3B882D-$3B883E (table): bank 1DC: sprite record at $882D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 882F
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $3B883F-$3B883F (unused): byte +$12 of sprite record $882D (entry 66 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$05,$F0,$F4,$2B,$48,$F0,$FC,$29,$48,$00,$F4,$31,$48,$00,$FC
    .byte $2F,$48,$00,$04,$2D,$48
B1DC_8855:
; data region $3B8855-$3B8866 (table): bank 1DC: sprite record at $8855 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8857
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $3B8867-$3B8867 (unused): byte +$12 of sprite record $8855 (entry 67 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78,$06,$F0,$F4,$37,$48,$F0,$FC,$35,$48,$F0,$04,$33,$48,$00,$F4
    .byte $3D,$48,$00,$FC,$3B,$48,$00,$04,$39,$48
B1DC_8881:
; data region $3B8881-$3B8892 (table): bank 1DC: sprite record at $8881 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 8883
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3B8893-$3B8893 (unused): byte +$12 of sprite record $8881 (entry 68 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78
; data region $3B8894-$3B889C (sprite): bank 1DC: sprite record at $8881 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$1F,$0C,$F8,$00,$21,$0C
B1DC_889D:
; data region $3B889D-$3B88AE (table): bank 1DC: sprite record at $889D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00
    .addr B1DC_88CD             ; 889F
    .byte $00,$00,$00,$00,$00,$00,$08,$1C,$08,$1C,$08,$1C,$08,$1C
; data region $3B88AF-$3B88AF (unused): byte +$12 of sprite record $889D (entry 69 of the $8001 pointer table, bank 1DC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $78
; data region $3B88B0-$3B88CC (sprite): bank 1DC: sprite record at $889D (pointer table at $8001): count byte at +$13 and 7 4-byte sprite entries, read by DrawSpriteRecord
    .byte $07,$F8,$E4,$23,$0C,$F8,$EC,$25,$0C,$F8,$F4,$27,$0C,$F8,$FC,$29
    .byte $0C,$F8,$04,$2B,$0C,$F8,$0C,$2D,$0C,$F8,$14,$2F,$0C
B1DC_88CD:
    .byte $03,$17,$18,$20,$37,$09,$16,$2D,$25,$27,$11,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
StopAllChannels:
; clears the six channels' sound numbers $0507-$050C and $056A (X kept in $F2), then falls into SilenceApu
    LDA #$00                    ; 890D
    STX SndPtr                  ; 890F
    TAX                         ; 8911
B1DC_8912:
    STA SndChanSound,X          ; 8912
    INX                         ; 8915
    CPX #$06                    ; 8916
    BCC B1DC_8912               ; 8918
    STA SndFrameDivider         ; 891A
    LDX SndPtr                  ; 891D
SilenceApu:
; SND_CHN, triangle off, volume $30 on the squares and noise, sweep $7F
    LDA #$0B                    ; 891F
    STA SND_CHN                 ; 8921
    LDA #$00                    ; 8924
    STA TRI_LINEAR              ; 8926
    LDA #$0F                    ; 8929
    STA SND_CHN                 ; 892B
    LDA #$30                    ; 892E
    STA SQ1_VOL                 ; 8930
    JSR SoundDelay              ; 8933
    STA SQ2_VOL                 ; 8936
    JSR SoundDelay              ; 8939
    STA NOISE_VOL               ; 893C
    JSR SoundDelay              ; 893F
    LDA #$7F                    ; 8942
    JSR SoundDelay              ; 8944
    STA SQ1_SWEEP               ; 8947
    JSR SoundDelay              ; 894A
    STA SQ2_SWEEP               ; 894D
    RTS                         ; 8950
PlaySound:
; A = sound number; numbers from $37 take another path
    STA SndCurSound             ; 8951
    CMP #$37                    ; 8954
    BCC B1DC_895B               ; 8956
    JMP PlayDmcSample           ; 8958
B1DC_895B:
    CMP #$28                    ; 895B
    BCC B1DC_8962               ; 895D
    JSR StopAllChannels         ; 895F
B1DC_8962:
    JMP B1DC_8965               ; 8962
B1DC_8965:
    STX SndScratch              ; 8965
    STY SndScratch+1            ; 8967
    LDA SndCurSound             ; 8969
    ASL A                       ; 896C
    TAY                         ; 896D
    LDA B1DC_99D8,Y             ; 896E
    STA SndHeaderPtr            ; 8971
    INY                         ; 8973
    LDA B1DC_99D8,Y             ; 8974
    STA SndHeaderPtr+1          ; 8977
    LDY #$00                    ; 8979
    LDA (SndHeaderPtr),Y        ; 897B
    STA SndTrackCount           ; 897D
B1DC_897F:
    INY                         ; 897F
    LDA (SndHeaderPtr),Y        ; 8980
    TAX                         ; 8982
    LDA SndCurSound             ; 8983
    CMP SndChanSound,X          ; 8986
    BCS B1DC_8990               ; 8989
    INY                         ; 898B
    INY                         ; 898C
    JMP B1DC_89F6               ; 898D
B1DC_8990:
    INY                         ; 8990
    LDA (SndHeaderPtr),Y        ; 8991
    STA SndStreamLo,X           ; 8993
    STA SndTrackPtr             ; 8996
    INY                         ; 8998
    LDA (SndHeaderPtr),Y        ; 8999
    STA SndStreamHi,X           ; 899B
    STA SndTrackPtr+1           ; 899E
    LDA #$00                    ; 89A0
    STA SndLoopCount,X          ; 89A2
    LDA #$01                    ; 89A5
    STA SndNoteTimer,X          ; 89A7
    CPX #$03                    ; 89AA
    BEQ B1DC_89DA               ; 89AC
    LDA #$F8                    ; 89AE
    STA SndPeriodHiLast,X       ; 89B0
    CPX #$05                    ; 89B3
    BEQ B1DC_89DA               ; 89B5
    LDA #$00                    ; 89B7
    STA SndChanMode,X           ; 89B9
    STA SndVolumeLimit,X        ; 89BC
    STA SndPeriodOffset,X       ; 89BF
    CPX #$04                    ; 89C2
    BEQ B1DC_89DA               ; 89C4
    STA SndTranspose,X          ; 89C6
    CPX #$02                    ; 89C9
    BEQ B1DC_89DA               ; 89CB
    STA SndAltDuty,X            ; 89CD
    LDA #$01                    ; 89D0
    STA SndPitchEnvDelay,X      ; 89D2
    LDA #$80                    ; 89D5
    STA SndEchoMode,X           ; 89D7
B1DC_89DA:
    STY SndPtr                  ; 89DA
    LDY #$00                    ; 89DC
    LDA (SndTrackPtr),Y         ; 89DE
    INY                         ; 89E0
    CMP #$10                    ; 89E1
    BCC B1DC_89EA               ; 89E3
    CPX #$04                    ; 89E5
    BEQ B1DC_89EA               ; 89E7
    DEY                         ; 89E9
B1DC_89EA:
    TYA                         ; 89EA
    STA SndChanFlags,X          ; 89EB
    LDY SndPtr                  ; 89EE
    LDA SndCurSound             ; 89F0
    STA SndChanSound,X          ; 89F3
B1DC_89F6:
    DEC SndTrackCount           ; 89F6
    BMI B1DC_89FD               ; 89F8
    JMP B1DC_897F               ; 89FA
B1DC_89FD:
    LDX SndScratch              ; 89FD
    LDY SndScratch+1            ; 89FF
    RTS                         ; 8A01
; data region $3B8A02-$3B8A18 (unused): bank 1DC $8A02-$8A18: the sound driver's mute routine at $8A02 up to the opcode of its LDY #$00 (STA $055D / CMP #$00 / BEQ $8A0C / JMP $891F / LDA $050B / BNE $8A1D / LDA $0507 / BEQ $8A1D / LDX #$00 / LDY #$00 / JSR $8A28 / RTS; the last 5 bytes are noted at $8A19); its only caller is the JSR $8A02 at $8A6C in the sound driver's frame-divider entry $8A4E (LDA $056A / BEQ / INC ... RTS, then at $8A64 the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 1D8-1DF gives $8A4E or $8A64 (the live driver enters at $8A6F, the instruction after that JSR), and none gives an address inside the routine (not counted: the byte pair at 1DB:$8E10: in another bank mapped at the same address range, so it cannot point into this bank; the byte pair at 1DF:$F090: a two-byte instruction); the two read flags in the log are the discarded read after the RTS at $8A01 ($8A02) and the discarded read of the page-crossing BNE at $8AFC ($8A18, the LDY opcode)
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$1F,$89,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0
; data region $3B8A19-$3B8A1D (unused): code: end of the sound driver's mute routine at $8A02 (LDY #0 operand, JSR, RTS; Leap $80F6-$8111 has the same code), whose only caller is the JSR at $8A6C inside the never-run entry $8A4E
    .byte $00,$20,$28,$8A,$60
B1DC_8A1E:
; data region $3B8A1E-$3B8A4D (code): sound driver code, reached from the jump tables at $96D9, $96E1, $96ED, $92FF or from decoded driver code by branches and calls
    LDA #$30                    ; 8A1E
    STA SQ1_VOL,X               ; 8A20
    JSR SoundDelay              ; 8A23
    BNE B1DC_8A3A               ; 8A26
RestoreChannelVolume:
; (called from $958A) volume $30 if the channel is resting or muted ($0513,X & $41, $0569), else its volume $055B,X through the write part of SetChannelVolume ($8B92); then the period $05A9/$0555 (X = 0) to the square registers at Y
    LDA SndChanFlags,X          ; 8A28
    AND #$41                    ; 8A2B
    ORA SndMuteFlag             ; 8A2D
    BNE B1DC_8A1E               ; 8A30
    LDA SndChanVolume,X         ; 8A32
    JSR RefreshChannelVolume    ; 8A35
    LDX #$00                    ; 8A38
B1DC_8A3A:
    LDA SndPeriodLoLast,X       ; 8A3A
    STA SQ1_LO,Y                ; 8A3D
    JSR SoundDelay              ; 8A40
    LDA SndPeriodHiLast,X       ; 8A43
    ORA #$08                    ; 8A46
    STA SQ1_HI,Y                ; 8A48
    JMP SoundDelay              ; 8A4B
; data region $3B8A4E-$3B8A6E (unused): code: the sound driver's frame-divider entry $8A4E (LDA $056A / BEQ / INC $0570 ... RTS, then the mute check with JSR $8A02), the same code as the never-run library entry at $8142 in Fungi and Leap; no JSR/JMP operand or pointer for $8A4E in banks 1D8-1DF
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$02
    .byte $8A
UpdateSoundChannels:
; for each of the six channels whose flag is set: UpdateSoundChannel
    LDX #$00                    ; 8A6F
    LDY #$00                    ; 8A71
B1DC_8A73:
    STX SndCurChannel           ; 8A73
    STY SndCurRegOffset         ; 8A76
    LDA SndChanSound,X          ; 8A79
    BEQ B1DC_8A81               ; 8A7C
    JSR UpdateSoundChannel      ; 8A7E
B1DC_8A81:
    INX                         ; 8A81
    CPX #$06                    ; 8A82
    BEQ B1DC_8A8D               ; 8A84
    LDA B1DC_96D3,X             ; 8A86
    TAY                         ; 8A89
    JMP B1DC_8A73               ; 8A8A
B1DC_8A8D:
    RTS                         ; 8A8D
UpdateSoundChannel:
; one channel of the sound driver
    JSR SelectSoundStubY        ; 8A8E
    LDA SndMuteFlag             ; 8A91
    BEQ B1DC_8A9D               ; 8A94
    LDA SndChanSound,X          ; 8A96
    CMP #$27                    ; 8A99
    BNE B1DC_8A8D               ; 8A9B
B1DC_8A9D:
    DEC SndNoteTimer,X          ; 8A9D
    BNE B1DC_8AB4               ; 8AA0
    LDY #$00                    ; 8AA2
    LDA SndStreamLo,X           ; 8AA4
    STA SndStreamPtr            ; 8AA7
    LDA SndStreamHi,X           ; 8AA9
    STA SndStreamPtr+1          ; 8AAC
    LDA SndChanFlags,X          ; 8AAE
    JMP ParseChannelStream      ; 8AB1
B1DC_8AB4:
    CPX #$02                    ; 8AB4
    BEQ B1DC_8B29               ; 8AB6
    BCS B1DC_8A8D               ; 8AB8
    LDA SndChanFlags,X          ; 8ABA
    AND #$41                    ; 8ABD
    BNE B1DC_8A8D               ; 8ABF
    LDA SndEchoMode,X           ; 8AC1
    BMI B1DC_8AEA               ; 8AC4
    LDA SndChanTempo,X          ; 8AC6
    STA SndPtr                  ; 8AC9
    LDA SndEchoMode,X           ; 8ACB
    AND #$10                    ; 8ACE
    BEQ B1DC_8AD7               ; 8AD0
    LDA SndPtr                  ; 8AD2
    ASL A                       ; 8AD4
    STA SndPtr                  ; 8AD5
B1DC_8AD7:
    LDA SndNoteTimer,X          ; 8AD7
B1DC_8ADA:
    SEC                         ; 8ADA
    SBC SndPtr                  ; 8ADB
    BEQ B1DC_8B19               ; 8ADD
    BCS B1DC_8ADA               ; 8ADF
B1DC_8AE1:
    LDA SndChanFlags,X          ; 8AE1
    AND #$06                    ; 8AE4
    CMP #$06                    ; 8AE6
    BEQ B1DC_8AF9               ; 8AE8
B1DC_8AEA:
    LDA SndChanMode,X           ; 8AEA
    AND #$10                    ; 8AED
    BEQ B1DC_8AF9               ; 8AEF
    DEC SndPitchEnvDelay,X      ; 8AF1
    BNE B1DC_8AF9               ; 8AF4
    INC SndPitchEnvDelay,X      ; 8AF6
B1DC_8AF9:
    DEC SndVolEnvDelay,X        ; 8AF9
    BNE B1DC_8B18               ; 8AFC
    INC SndVolEnvDelay,X        ; 8AFE
    JSR CheckNoteRelease        ; 8B01
    LDA SndChanFlags,X          ; 8B04
    AND #$06                    ; 8B07
    TAY                         ; 8B09
    LDA B1DC_96D9,Y             ; 8B0A
    STA SndPtr                  ; 8B0D
    INY                         ; 8B0F
    LDA B1DC_96D9,Y             ; 8B10
    STA SndPtr+1                ; 8B13
    JMP (SndPtr)                ; 8B15
B1DC_8B18:
    RTS                         ; 8B18
B1DC_8B19:
    LDA SndNotePeriodLo,X       ; 8B19
    STA SndPeriod               ; 8B1C
    LDA SndNotePeriodHi,X       ; 8B1E
    STA SndPeriod+1             ; 8B21
    JSR RecordPeriodHistory     ; 8B23
    JMP B1DC_8AE1               ; 8B26
B1DC_8B29:
    INC SndTriangleTick         ; 8B29
    LDA SndTriangleTick         ; 8B2C
    AND #$40                    ; 8B2F
    BNE B1DC_8B54               ; 8B31
    LDA SndTriangleTick         ; 8B33
    AND #$0F                    ; 8B36
    BNE B1DC_8B54               ; 8B38
    LDA SndNoteLevel,X          ; 8B3A
    BEQ B1DC_8B54               ; 8B3D
    CMP #$80                    ; 8B3F
    BCS B1DC_8B54               ; 8B41
    LDA SndTriLinear            ; 8B43
    SEC                         ; 8B46
    SBC #$40                    ; 8B47
    BCC B1DC_8B54               ; 8B49
    STA SndTriLinear            ; 8B4B
; data region $3B8B4E-$3B8B53 (code): sound driver code, reached from the jump tables at $96D9, $96E1, $96ED, $92FF or from decoded driver code by branches and calls
    STA TRI_LINEAR              ; 8B4E
    JSR SoundDelay              ; 8B51
B1DC_8B54:
    RTS                         ; 8B54
StartVolumeEnvelope:
; picks the channel's envelope from a pointer table and steps it
    LDA SndVolEnvelope,X        ; 8B55
    ASL A                       ; 8B58
    TAY                         ; 8B59
    LDA B1DC_9751,Y             ; 8B5A
    STA SndPtr                  ; 8B5D
    INY                         ; 8B5F
    LDA B1DC_9751,Y             ; 8B60
    STA SndPtr+1                ; 8B63
B1DC_8B65:
    LDA SndVolEnvStep,X         ; 8B65
    TAY                         ; 8B68
    LDA (SndPtr),Y              ; 8B69
    CMP #$FB                    ; 8B6B
    BCS B1DC_8BCA               ; 8B6D
    CMP #$10                    ; 8B6F
    BCC B1DC_8B7A               ; 8B71
    LSR A                       ; 8B73
    LSR A                       ; 8B74
    LSR A                       ; 8B75
    LSR A                       ; 8B76
    STA SndVolEnvDelay,X        ; 8B77
B1DC_8B7A:
    INC SndVolEnvStep,X         ; 8B7A
    LDA (SndPtr),Y              ; 8B7D
    AND #$0F                    ; 8B7F
    BEQ SetChannelVolume        ; 8B81
    SEC                         ; 8B83
    SBC SndVolumeDrop,X         ; 8B84
    BCC B1DC_8B8D               ; 8B87
    BEQ B1DC_8B8D               ; 8B89
    BNE SetChannelVolume        ; 8B8B
B1DC_8B8D:
    LDA #$01                    ; 8B8D
SetChannelVolume:
; stores A in the channel volume $055B,X, then the volume less $056D,X ORed with duty $0567,X to $4000,X
    STA SndChanVolume,X         ; 8B8F
RefreshChannelVolume:
; A ORed with the channel volume $055B,X, less $056D,X (at least 1), ORed with duty $0567,X (or the high nibble of $05B9,X when $0572,X bit 5 is set) to SQ1_VOL+X; the write part of SetChannelVolume
    ORA SndChanVolume,X         ; 8B92
    BEQ B1DC_8B9F               ; 8B95
    SEC                         ; 8B97
    SBC SndVolumeLimit,X        ; 8B98
    BCC B1DC_8BBC               ; 8B9B
    BEQ B1DC_8BBC               ; 8B9D
B1DC_8B9F:
    STA SndPtr                  ; 8B9F
    LDA SndChanMode,X           ; 8BA1
    AND #$20                    ; 8BA4
    BNE B1DC_8BC0               ; 8BA6
    LDA SndPtr                  ; 8BA8
    ORA SndChanDuty,X           ; 8BAA
B1DC_8BAD:
    JSR GetChannelApuOffset     ; 8BAD
    BCS B1DC_8BB8               ; 8BB0
    STA SQ1_VOL,X               ; 8BB2
    JSR SoundDelay              ; 8BB5
B1DC_8BB8:
    LDX SndCurChannel           ; 8BB8
    RTS                         ; 8BBB
B1DC_8BBC:
    LDA #$01                    ; 8BBC
    BNE B1DC_8B9F               ; 8BBE
B1DC_8BC0:
    LDA SndAltDuty,X            ; 8BC0
    AND #$F0                    ; 8BC3
    ORA SndPtr                  ; 8BC5
    JMP B1DC_8BAD               ; 8BC7
B1DC_8BCA:
    CMP #$FE                    ; 8BCA
    BEQ B1DC_8BDC               ; 8BCC
    BCS B1DC_8C4F               ; 8BCE
    INC SndVolEnvStep,X         ; 8BD0
    LDA SndVolEnvStep,X         ; 8BD3
    STA SndVolEnvLoopStep,X     ; 8BD6
    JMP B1DC_8B65               ; 8BD9
B1DC_8BDC:
    INY                         ; 8BDC
    INC SndVolEnvLoopCount,X    ; 8BDD
    LDA (SndPtr),Y              ; 8BE0
    CMP SndVolEnvLoopCount,X    ; 8BE2
    BNE B1DC_8BF8               ; 8BE5
    LDA #$00                    ; 8BE7
    STA SndVolEnvLoopCount,X    ; 8BE9
    STA SndVolEnvLoopStep,X     ; 8BEC
    INC SndVolEnvStep,X         ; 8BEF
    INC SndVolEnvStep,X         ; 8BF2
    JMP B1DC_8B65               ; 8BF5
B1DC_8BF8:
    LDA SndVolEnvLoopStep,X     ; 8BF8
    STA SndVolEnvStep,X         ; 8BFB
    JMP B1DC_8B65               ; 8BFE
B1DC_8C01:
; data region $3B8C01-$3B8C14 (code): sound driver code, reached from the jump tables at $96D9, $96E1, $96ED, $92FF or from decoded driver code by branches and calls
    DEC SndVolEnvStep,X         ; 8C01
    BMI B1DC_8C4F               ; 8C04
    DEC SndChanVolume,X         ; 8C06
    BMI B1DC_8C11               ; 8C09
    LDA SndChanVolume,X         ; 8C0B
    JMP SetChannelVolume        ; 8C0E
B1DC_8C11:
    INC SndChanVolume,X         ; 8C11
    RTS                         ; 8C14
B1DC_8C15:
    LDA SndChanFlags,X          ; 8C15
    AND #$02                    ; 8C18
    BNE B1DC_8C66               ; 8C1A
CheckNoteRelease:
; unless already released ($0513 bits 1-2): when the note length $0501,X drops below $05A1,X sets bits 1-2; with $05B9 bits 2-3 set, SetChannelVolume with them
    LDA SndChanFlags,X          ; 8C1C
    AND #$06                    ; 8C1F
    CMP #$06                    ; 8C21
    BEQ B1DC_8C59               ; 8C23
    LDA SndNoteTimer,X          ; 8C25
    CMP SndReleaseTime,X        ; 8C28
    BCS B1DC_8C59               ; 8C2B
    LDA SndChanFlags,X          ; 8C2D
    ORA #$06                    ; 8C30
    STA SndChanFlags,X          ; 8C32
    LDA SndAltDuty,X            ; 8C35
    AND #$0C                    ; 8C38
    BNE B1DC_8C5A               ; 8C3A
    JMP SetAltDutyFlagFromBit1  ; 8C3C
SetAltDutyFlagFromBit1:
; sets $0572,X bit 5 when bit 1 of $05B9,X is set
    LDA SndAltDuty,X            ; 8C3F
    AND #$02                    ; 8C42
    BEQ B1DC_8C4E               ; 8C44
    LDA SndChanMode,X           ; 8C46
    ORA #$20                    ; 8C49
    STA SndChanMode,X           ; 8C4B
B1DC_8C4E:
    RTS                         ; 8C4E
B1DC_8C4F:
    LDA SndChanFlags,X          ; 8C4F
    ORA #$04                    ; 8C52
    AND #$FD                    ; 8C54
    STA SndChanFlags,X          ; 8C56
B1DC_8C59:
    RTS                         ; 8C59
B1DC_8C5A:
    LSR A                       ; 8C5A
    LSR A                       ; 8C5B
    STA SndPtr                  ; 8C5C
    JSR SetAltDutyFlagFromBit1  ; 8C5E
    LDA SndPtr                  ; 8C61
    JMP SetChannelVolume        ; 8C63
B1DC_8C66:
    LDA SndEchoMode,X           ; 8C66
    BMI B1DC_8C95               ; 8C69
    STY SndPtr                  ; 8C6B
    LDA SndEchoMode,X           ; 8C6D
    AND #$0F                    ; 8C70
    STA SndScratch              ; 8C72
    LDA SndPeriodHistIndex,X    ; 8C74
    SEC                         ; 8C77
    SBC #$01                    ; 8C78
    AND #$03                    ; 8C7A
    SEC                         ; 8C7C
    SBC SndScratch              ; 8C7D
    AND #$03                    ; 8C7F
    CPX #$01                    ; 8C81
    BNE B1DC_8C87               ; 8C83
    ORA #$04                    ; 8C85
B1DC_8C87:
    TAY                         ; 8C87
    LDA SndPeriodHistLo,Y       ; 8C88
    STA SndPeriod               ; 8C8B
    LDA SndPeriodHistHi,Y       ; 8C8D
    STA SndPeriod+1             ; 8C90
    JSR WriteFullChannelPeriod  ; 8C92
B1DC_8C95:
    LDA SndAltDuty,X            ; 8C95
    AND #$0C                    ; 8C98
    BNE B1DC_8C59               ; 8C9A
    LDA SndVolEnvelope,X        ; 8C9C
    BMI B1DC_8CC6               ; 8C9F
    LDA SndVolEnvStep,X         ; 8CA1
    BMI B1DC_8CC6               ; 8CA4
    DEC SndFadeTimer,X          ; 8CA6
    BEQ B1DC_8CAE               ; 8CA9
    JMP StartVolumeEnvelope     ; 8CAB
B1DC_8CAE:
    INC SndVolumeDrop,X         ; 8CAE
    LDA SndVolumeDrop,X         ; 8CB1
    CMP #$10                    ; 8CB4
    BCC B1DC_8CBD               ; 8CB6
    LDA #$0F                    ; 8CB8
    STA SndVolumeDrop,X         ; 8CBA
B1DC_8CBD:
    LDA SndFadeRate,X           ; 8CBD
    STA SndFadeTimer,X          ; 8CC0
    JMP StartVolumeEnvelope     ; 8CC3
B1DC_8CC6:
    DEC SndFadeTimer,X          ; 8CC6
    BNE B1DC_8C59               ; 8CC9
    LDA SndFadeRate,X           ; 8CCB
    STA SndFadeTimer,X          ; 8CCE
    DEC SndChanVolume,X         ; 8CD1
    BMI B1DC_8CDF               ; 8CD4
    LDA #$01                    ; 8CD6
    CMP SndChanVolume,X         ; 8CD8
    BEQ B1DC_8CDF               ; 8CDB
    BCS B1DC_8CE5               ; 8CDD
B1DC_8CDF:
    LDA SndChanVolume,X         ; 8CDF
    JMP RefreshChannelVolume    ; 8CE2
B1DC_8CE5:
    INC SndChanVolume,X         ; 8CE5
    RTS                         ; 8CE8
StepPitchEnvelope:
; reads the pitch-envelope table $9751 (index $05B1,X, position $05B3,X): step * $05AF,X added to or taken from the base period; $FB-$FF loop/end codes
    LDA SndPitchEnvelope,X      ; 8CE9
    ASL A                       ; 8CEC
    TAY                         ; 8CED
    LDA B1DC_9751,Y             ; 8CEE
    STA SndPtr                  ; 8CF1
    INY                         ; 8CF3
    LDA B1DC_9751,Y             ; 8CF4
    STA SndPtr+1                ; 8CF7
    LDA SndPitchEnvStep,X       ; 8CF9
    TAY                         ; 8CFC
    LDA (SndPtr),Y              ; 8CFD
    CMP #$FB                    ; 8CFF
    BCS B1DC_8D75               ; 8D01
    CMP #$10                    ; 8D03
    BCC B1DC_8D0E               ; 8D05
    LSR A                       ; 8D07
    LSR A                       ; 8D08
    LSR A                       ; 8D09
    LSR A                       ; 8D0A
    STA SndPitchEnvDelay,X      ; 8D0B
B1DC_8D0E:
    INC SndPitchEnvStep,X       ; 8D0E
    LDA (SndPtr),Y              ; 8D11
    AND #$0F                    ; 8D13
    STA SndPtr                  ; 8D15
    CMP #$08                    ; 8D17
    BCS B1DC_8D22               ; 8D19
    JSR ScalePitchStep          ; 8D1B
    JSR AddToBasePeriod         ; 8D1E
    RTS                         ; 8D21
B1DC_8D22:
    LDA #$10                    ; 8D22
    SEC                         ; 8D24
    SBC SndPtr                  ; 8D25
    STA SndPtr                  ; 8D27
    JSR ScalePitchStep          ; 8D29
    JSR SubtractFromBasePeriod  ; 8D2C
    RTS                         ; 8D2F
ScalePitchStep:
; $F2 = $F2 * $05AF,X by repeated addition
    LDA SndPitchEnvScale,X      ; 8D30
    TAX                         ; 8D33
    LDA SndPtr                  ; 8D34
B1DC_8D36:
    DEX                         ; 8D36
    BEQ B1DC_8D3F               ; 8D37
    CLC                         ; 8D39
    ADC SndPtr                  ; 8D3A
    JMP B1DC_8D36               ; 8D3C
B1DC_8D3F:
    LDX SndCurChannel           ; 8D3F
    STA SndPtr                  ; 8D42
    RTS                         ; 8D44
AddToBasePeriod:
; $FC/$FD = base period $0591/$0594,X + A
    CLC                         ; 8D45
    ADC SndNotePeriodLo,X       ; 8D46
    STA SndPeriod               ; 8D49
    BCC B1DC_8D55               ; 8D4B
    LDA SndNotePeriodHi,X       ; 8D4D
    STA SndPeriod+1             ; 8D50
    INC SndPeriod+1             ; 8D52
    RTS                         ; 8D54
B1DC_8D55:
    LDA SndNotePeriodHi,X       ; 8D55
    STA SndPeriod+1             ; 8D58
    RTS                         ; 8D5A
SubtractFromBasePeriod:
; $FC/$FD = base period $0591/$0594,X - $F2
    LDA SndNotePeriodLo,X       ; 8D5B
    SEC                         ; 8D5E
    SBC SndPtr                  ; 8D5F
    BCS B1DC_8D6D               ; 8D61
    STA SndPeriod               ; 8D63
    LDA SndNotePeriodHi,X       ; 8D65
    STA SndPeriod+1             ; 8D68
    DEC SndPeriod+1             ; 8D6A
    RTS                         ; 8D6C
B1DC_8D6D:
    STA SndPeriod               ; 8D6D
    LDA SndNotePeriodHi,X       ; 8D6F
    STA SndPeriod+1             ; 8D72
    RTS                         ; 8D74
B1DC_8D75:
    CMP #$FE                    ; 8D75
    BEQ B1DC_8D87               ; 8D77
    BCS B1DC_8DAC               ; 8D79
    INC SndPitchEnvStep,X       ; 8D7B
    LDA SndPitchEnvStep,X       ; 8D7E
    STA SndPitchEnvLoopStep,X   ; 8D81
    JMP StepPitchEnvelope       ; 8D84
B1DC_8D87:
    INY                         ; 8D87
    INC SndPitchEnvLoopCount,X  ; 8D88
    LDA (SndPtr),Y              ; 8D8B
    CMP SndPitchEnvLoopCount,X  ; 8D8D
    BNE B1DC_8DA3               ; 8D90
    LDA #$00                    ; 8D92
    STA SndPitchEnvLoopCount,X  ; 8D94
    STA SndPitchEnvLoopStep,X   ; 8D97
    INC SndPitchEnvStep,X       ; 8D9A
    INC SndPitchEnvStep,X       ; 8D9D
    JMP StepPitchEnvelope       ; 8DA0
B1DC_8DA3:
    LDA SndPitchEnvLoopStep,X   ; 8DA3
    STA SndPitchEnvStep,X       ; 8DA6
    JMP StepPitchEnvelope       ; 8DA9
B1DC_8DAC:
    LDA #$FF                    ; 8DAC
    STA SndPitchEnvDelay,X      ; 8DAE
    RTS                         ; 8DB1
ParseChannelStream:
; reached by JMP from UpdateSoundChannel and the command handlers: data byte at ($F0),Y, $C0 and up dispatched through the pointer table $96ED, others handled as notes ($9038)
    LSR A                       ; 8DB2
    BCC ParseCommandsFormat0    ; 8DB3
    JMP ParseCommandsFormat1    ; 8DB5
ParseCommandsFormat0:
; channel data with flag bit 0 clear (JMP target): $C0-$FF commands through a four-entry pointer table, other bytes are notes (StartNote); the noise channel has its own decoding
    LDA SndCurChannel           ; 8DB8
    CMP #$03                    ; 8DBB
    BEQ B1DC_8DE5               ; 8DBD
    LDA (SndStreamPtr),Y        ; 8DBF
    AND #$F0                    ; 8DC1
    CMP #$C0                    ; 8DC3
    BCS B1DC_8DCA               ; 8DC5
    JMP StartNote               ; 8DC7
B1DC_8DCA:
    AND #$30                    ; 8DCA
    LSR A                       ; 8DCC
    LSR A                       ; 8DCD
    LSR A                       ; 8DCE
    TAX                         ; 8DCF
    LDA B1DC_96ED,X             ; 8DD0
    STA SndPtr                  ; 8DD3
    INX                         ; 8DD5
    LDA B1DC_96ED,X             ; 8DD6
    STA SndPtr+1                ; 8DD9
    LDX SndCurChannel           ; 8DDB
    LDA (SndStreamPtr),Y        ; 8DDE
    AND #$0F                    ; 8DE0
    JMP (SndPtr)                ; 8DE2
B1DC_8DE5:
    LDA (SndStreamPtr),Y        ; 8DE5
    AND #$F0                    ; 8DE7
    CMP #$F0                    ; 8DE9
    BNE B1DC_8DFB               ; 8DEB
    LDA (SndStreamPtr),Y        ; 8DED
    AND #$0F                    ; 8DEF
    CMP #$0B                    ; 8DF1
    BCS B1DC_8DF8               ; 8DF3
    JMP SetNoteLengthFromStream ; 8DF5
B1DC_8DF8:
    JMP RunFlowCommand          ; 8DF8
B1DC_8DFB:
    CMP #$E0                    ; 8DFB
    BEQ B1DC_8E41               ; 8DFD
    CMP #$D0                    ; 8DFF
    BEQ B1DC_8E06               ; 8E01
    JMP SetNoteLengthFromStream ; 8E03
B1DC_8E06:
    LDA (SndStreamPtr),Y        ; 8E06
    AND #$0F                    ; 8E08
    STA SndChanTempo,X          ; 8E0A
    LDA SndChanFlags,X          ; 8E0D
    AND #$7F                    ; 8E10
    STA SndChanFlags,X          ; 8E12
    INY                         ; 8E15
    JMP B1DC_8DE5               ; 8E16
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; 8E19
    LSR A                       ; 8E1B
    LSR A                       ; 8E1C
    LSR A                       ; 8E1D
    LSR A                       ; 8E1E
    CMP #$0F                    ; 8E1F
    BNE B1DC_8E29               ; 8E21
    LDA #$0F                    ; 8E23
    STA SND_CHN                 ; 8E25
    RTS                         ; 8E28
B1DC_8E29:
    CMP #$0C                    ; 8E29
    BNE B1DC_8E2E               ; 8E2B
    RTS                         ; 8E2D
B1DC_8E2E:
    TAX                         ; 8E2E
    LDA SndChanFlags+3          ; 8E2F
    BMI B1DC_8E6C               ; 8E32
    LDA B1DC_96C7,X             ; 8E34
    LDX SndCurChannel           ; 8E37
; data region $3B8E3A-$3B8E3F (code): sound driver code, reached from the jump tables at $96D9, $96E1, $96ED, $92FF or from decoded driver code by branches and calls
    CMP #$37                    ; 8E3A
    BCS PlayDmcSample           ; 8E3C
    JMP PlayDrumSound           ; 8E3E
B1DC_8E41:
    LDA SndChanFlags,X          ; 8E41
    ORA #$80                    ; 8E44
    STA SndChanFlags,X          ; 8E46
    LDA (SndStreamPtr),Y        ; 8E49
    AND #$0F                    ; 8E4B
    CMP #$04                    ; 8E4D
    BNE B1DC_8E5A               ; 8E4F
    LDA #$03                    ; 8E51
    STA SndDrumKitOffset        ; 8E53
B1DC_8E56:
    INY                         ; 8E56
    JMP B1DC_8DE5               ; 8E57
B1DC_8E5A:
    CMP #$03                    ; 8E5A
    BNE B1DC_8E63               ; 8E5C
    LDA #$0F                    ; 8E5E
    STA SndDrumKitOffset        ; 8E60
B1DC_8E63:
    BNE B1DC_8E56               ; 8E63
    LDA #$1B                    ; 8E65
    STA SndDrumKitOffset        ; 8E67
    BNE B1DC_8E56               ; 8E6A
B1DC_8E6C:
    TXA                         ; 8E6C
    CLC                         ; 8E6D
    ADC SndDrumKitOffset        ; 8E6E
    BNE B1DC_8E7C               ; 8E71
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 8E73
    SBC #$35                    ; 8E74
    STA SndCurSound             ; 8E76
    LDA SndCurSound             ; 8E79
B1DC_8E7C:
    ASL A                       ; 8E7C
    ASL A                       ; 8E7D
    TAX                         ; 8E7E
    LDA #$0F                    ; 8E7F
    STA SND_CHN                 ; 8E81
    LDA B1DC_991B,X             ; 8E84
    STA DMC_FREQ                ; 8E87
    LDA B1DC_991C,X             ; 8E8A
    STA DMC_RAW                 ; 8E8D
    LDA B1DC_991D,X             ; 8E90
    STA DMC_START               ; 8E93
    LDA B1DC_991E,X             ; 8E96
    STA DMC_LEN                 ; 8E99
    LDA #$1F                    ; 8E9C
    STA SND_CHN                 ; 8E9E
    LDX #$03                    ; 8EA1
    RTS                         ; 8EA3
ParseCommandsFormat1:
; channel data with flag bit 0 set (JMP target): $F0-$FA notes, $FB-$FF flow commands (RunFlowCommand), high nibble 0 sets length/duty/sweep
    LDA (SndStreamPtr),Y        ; 8EA4
    CMP #$E6                    ; 8EA6
    BCS B1DC_8EAD               ; 8EA8
    JMP B1DC_8EC2               ; 8EAA
B1DC_8EAD:
    CMP #$F0                    ; 8EAD
    BCC B1DC_8EBE               ; 8EAF
    AND #$0F                    ; 8EB1
    CMP #$0B                    ; 8EB3
    BCC B1DC_8EBA               ; 8EB5
    JMP RunFlowCommand          ; 8EB7
B1DC_8EBA:
    LDA (SndStreamPtr),Y        ; 8EBA
    BNE B1DC_8EC2               ; 8EBC
B1DC_8EBE:
    CPX #$05                    ; 8EBE
    BEQ B1DC_8EC2               ; 8EC0
B1DC_8EC2:
    AND #$F0                    ; 8EC2
    CMP #$00                    ; 8EC4
    BNE B1DC_8F3B               ; 8EC6
    LDA (SndStreamPtr),Y        ; 8EC8
    AND #$0F                    ; 8ECA
    BNE B1DC_8ED1               ; 8ECC
    JMP B1DC_8F3B               ; 8ECE
B1DC_8ED1:
    STA SndChanTempo,X          ; 8ED1
    LDA SndChanFlags,X          ; 8ED4
    AND #$F9                    ; 8ED7
    STA SndChanFlags,X          ; 8ED9
    INY                         ; 8EDC
    LDA (SndStreamPtr),Y        ; 8EDD
    CPX #$02                    ; 8EDF
    BEQ B1DC_8F29               ; 8EE1
    CPX #$05                    ; 8EE3
    BNE B1DC_8EEF               ; 8EE5
    LDA #$30                    ; 8EE7
    STA SndChanDuty,X           ; 8EE9
    JMP B1DC_8F33               ; 8EEC
B1DC_8EEF:
    STA SndChanDuty,X           ; 8EEF
    INY                         ; 8EF2
    LDA (SndStreamPtr),Y        ; 8EF3
    CMP #$88                    ; 8EF5
    BEQ B1DC_8F1C               ; 8EF7
    LDA SndChanFlags,X          ; 8EF9
    ORA #$80                    ; 8EFC
    STA SndChanFlags,X          ; 8EFE
    LDA (SndStreamPtr),Y        ; 8F01
B1DC_8F03:
    CPX #$04                    ; 8F03
    BNE B1DC_8F0A               ; 8F05
    STA SndSweepCh4             ; 8F07
B1DC_8F0A:
    JSR GetChannelApuOffset     ; 8F0A
    BCS B1DC_8F15               ; 8F0D
    STA SQ1_SWEEP,X             ; 8F0F
    JSR SoundDelay              ; 8F12
B1DC_8F15:
    LDX SndCurChannel           ; 8F15
    INY                         ; 8F18
B1DC_8F19:
    JMP ParseCommandsFormat1    ; 8F19
B1DC_8F1C:
    LDA SndChanFlags,X          ; 8F1C
    AND #$7F                    ; 8F1F
    STA SndChanFlags,X          ; 8F21
    LDA #$7F                    ; 8F24
    JMP B1DC_8F03               ; 8F26
B1DC_8F29:
    STA TRI_LINEAR              ; 8F29
    JSR SoundDelay              ; 8F2C
    INY                         ; 8F2F
    JMP ParseCommandsFormat1    ; 8F30
B1DC_8F33:
    CMP #$00                    ; 8F33
    BNE B1DC_8F19               ; 8F35
    INY                         ; 8F37
    JMP ParseCommandsFormat1    ; 8F38
B1DC_8F3B:
    CPX #$05                    ; 8F3B
    BNE B1DC_8F46               ; 8F3D
    LDA (SndStreamPtr),Y        ; 8F3F
    CMP #$10                    ; 8F41
    BNE B1DC_8F46               ; 8F43
    INY                         ; 8F45
B1DC_8F46:
    LDA SndChanTempo,X          ; 8F46
    STA SndNoteTimer,X          ; 8F49
    LDA (SndStreamPtr),Y        ; 8F4C
    CPX #$02                    ; 8F4E
    BEQ B1DC_8F75               ; 8F50
    LSR A                       ; 8F52
    LSR A                       ; 8F53
    LSR A                       ; 8F54
    LSR A                       ; 8F55
    STA SndNoteLevel,X          ; 8F56
    CPX #$05                    ; 8F59
    BEQ B1DC_8F67               ; 8F5B
    LDA SndChanDuty,X           ; 8F5D
    AND #$10                    ; 8F60
    BEQ B1DC_8F91               ; 8F62
    LDA SndNoteLevel,X          ; 8F64
B1DC_8F67:
    ORA SndChanDuty,X           ; 8F67
B1DC_8F6A:
    JSR GetChannelApuOffset     ; 8F6A
    BCS B1DC_8F75               ; 8F6D
    STA SQ1_VOL,X               ; 8F6F
    JSR SoundDelay              ; 8F72
B1DC_8F75:
    LDX SndCurChannel           ; 8F75
    LDA (SndStreamPtr),Y        ; 8F78
    AND #$0F                    ; 8F7A
    CPX #$05                    ; 8F7C
    BEQ B1DC_8F89               ; 8F7E
    STA SndPeriod+1             ; 8F80
    LDA (SndStreamPtr),Y        ; 8F82
    BEQ B1DC_8F89               ; 8F84
    INY                         ; 8F86
    LDA (SndStreamPtr),Y        ; 8F87
B1DC_8F89:
    STA SndPeriod               ; 8F89
    JSR WriteChannelPeriod      ; 8F8B
    JMP SaveChannelReadPointer  ; 8F8E
B1DC_8F91:
    LDA SndChanDuty,X           ; 8F91
    JMP B1DC_8F6A               ; 8F94
StartTriangleNote:
; triangle note (reached by JMP from StartNote for channel 2): linear counter from the channel setting times the low nibble + 1 ($90 on overflow) to TRI_LINEAR, then the period as StartNote (same code as StartTriangleNote in other games)
    LDA (SndStreamPtr),Y        ; 8F97
    AND #$0F                    ; 8F99
    TAX                         ; 8F9B
    INX                         ; 8F9C
    LDA #$00                    ; 8F9D
    STA SndTriangleTick         ; 8F9F
    LDA SndNoteLevel+2          ; 8FA2
    STA SndPtr                  ; 8FA5
    BEQ B1DC_8FC0               ; 8FA7
    CMP #$80                    ; 8FA9
    BCS B1DC_8FD7               ; 8FAB
    INC SndPtr                  ; 8FAD
    LDA SndPtr                  ; 8FAF
B1DC_8FB1:
    DEX                         ; 8FB1
    BEQ B1DC_8FBC               ; 8FB2
    CLC                         ; 8FB4
    ADC SndPtr                  ; 8FB5
    BCS B1DC_8FC0               ; 8FB7
    JMP B1DC_8FB1               ; 8FB9
B1DC_8FBC:
    CMP #$80                    ; 8FBC
    BCC B1DC_8FC2               ; 8FBE
B1DC_8FC0:
    LDA #$90                    ; 8FC0
B1DC_8FC2:
    STA TRI_LINEAR              ; 8FC2
    JSR SoundDelay              ; 8FC5
    STA SndTriLinear            ; 8FC8
    LDX SndCurChannel           ; 8FCB
    LDA SndChanMode,X           ; 8FCE
    BPL B1DC_8FD4               ; 8FD1
    RTS                         ; 8FD3
B1DC_8FD4:
    JMP B1DC_9075               ; 8FD4
B1DC_8FD7:
    SEC                         ; 8FD7
    SBC #$80                    ; 8FD8
    JMP B1DC_8FC2               ; 8FDA
B1DC_8FDD:
    LDA #$01                    ; 8FDD
    STA SndVolEnvDelay,X        ; 8FDF
    LDA SndNoteLevel,X          ; 8FE2
    JSR SetChannelVolume        ; 8FE5
    LDA SndVolEnvelope,X        ; 8FE8
    AND #$0F                    ; 8FEB
    STA SndVolEnvStep,X         ; 8FED
    LDA SndChanFlags,X          ; 8FF0
    AND #$BB                    ; 8FF3
    ORA #$02                    ; 8FF5
    STA SndChanFlags,X          ; 8FF7
    LDA SndChanMode,X           ; 8FFA
    AND #$DF                    ; 8FFD
    STA SndChanMode,X           ; 8FFF
    JMP B1DC_9075               ; 9002
SetAltDutyFlagFromBit0:
; $0572,X bit 5 = bit 0 of $05B9,X (with bit 5 set the volume write uses the high nibble of $05B9,X instead of the duty)
    LDA SndChanMode,X           ; 9005
    AND #$DF                    ; 9008
    STA SndChanMode,X           ; 900A
    LDA SndAltDuty,X            ; 900D
    LSR A                       ; 9010
    BCC B1DC_901B               ; 9011
    LDA SndChanMode,X           ; 9013
    ORA #$20                    ; 9016
    STA SndChanMode,X           ; 9018
B1DC_901B:
    RTS                         ; 901B
B1DC_901C:
    AND #$7F                    ; 901C
    STA SndScratch              ; 901E
    TXA                         ; 9020
    SEC                         ; 9021
    SBC SndScratch              ; 9022
    BCS B1DC_908E               ; 9024
    SEC                         ; 9026
    SBC #$E8                    ; 9027
    TAX                         ; 9029
    LDA B1DC_96F5,X             ; 902A
    STA SndPeriod               ; 902D
    INX                         ; 902F
    LDA B1DC_96F5,X             ; 9030
    STA SndPeriod+1             ; 9033
    JMP B1DC_909A               ; 9035
StartNote:
; note command (reached by JMP from the command parser): length from the low nibble, envelope restart, period from the note table by the high nibble, WriteChannelPeriod (same code as StartNote in other games)
    JSR SetNoteLengthFromStream ; 9038
    CPX #$02                    ; 903B
    BNE B1DC_9042               ; 903D
    JMP StartTriangleNote       ; 903F
B1DC_9042:
    JSR SetAltDutyFlagFromBit0  ; 9042
    LDA SndVolEnvelope,X        ; 9045
    BMI B1DC_8FDD               ; 9048
    LDA #$00                    ; 904A
    STA SndVolumeDrop,X         ; 904C
    STA SndVolEnvStep,X         ; 904F
    STA SndVolEnvLoopStep,X     ; 9052
    STA SndVolEnvLoopCount,X    ; 9055
    STA SndVolEnvDelay,X        ; 9058
    INC SndVolEnvDelay,X        ; 905B
    STY SndScratch              ; 905E
    JSR StartVolumeEnvelope     ; 9060
    LDY SndScratch              ; 9063
    LDA SndChanFlags,X          ; 9065
    AND #$B9                    ; 9068
    STA SndChanFlags,X          ; 906A
    LDA SndChanMode,X           ; 906D
    AND #$DF                    ; 9070
    STA SndChanMode,X           ; 9072
B1DC_9075:
    LDA (SndStreamPtr),Y        ; 9075
    AND #$F0                    ; 9077
    LSR A                       ; 9079
    LSR A                       ; 907A
    LSR A                       ; 907B
    TAX                         ; 907C
    TYA                         ; 907D
    PHA                         ; 907E
    LDY SndCurChannel           ; 907F
    LDA SndTranspose,Y          ; 9082
    BEQ B1DC_908F               ; 9085
    BMI B1DC_901C               ; 9087
    TXA                         ; 9089
    CLC                         ; 908A
    ADC SndTranspose,Y          ; 908B
B1DC_908E:
    TAX                         ; 908E
B1DC_908F:
    LDA B1DC_970D,X             ; 908F
    STA SndPeriod               ; 9092
    INX                         ; 9094
    LDA B1DC_970D,X             ; 9095
    STA SndPeriod+1             ; 9098
B1DC_909A:
    PLA                         ; 909A
    TAY                         ; 909B
    LDX SndCurChannel           ; 909C
    LDA SndOctave,X             ; 909F
    TAX                         ; 90A2
B1DC_90A3:
    CPX #$05                    ; 90A3
    BEQ B1DC_90AE               ; 90A5
    LSR SndPeriod+1             ; 90A7
    ROR SndPeriod               ; 90A9
    INX                         ; 90AB
    BNE B1DC_90A3               ; 90AC
B1DC_90AE:
    LDX SndCurChannel           ; 90AE
    LDA SndPeriod               ; 90B1
    STA SndNotePeriodLo,X       ; 90B3
    LDA SndPeriod+1             ; 90B6
    STA SndNotePeriodHi,X       ; 90B8
    CPX #$02                    ; 90BB
    BEQ B1DC_90DA               ; 90BD
    LDA SndEchoMode,X           ; 90BF
    BMI B1DC_90C7               ; 90C2
    JSR RecordPeriodHistory     ; 90C4
B1DC_90C7:
    LDA SndChanMode,X           ; 90C7
    AND #$10                    ; 90CA
    BEQ B1DC_90DA               ; 90CC
    LDA SndPitchEnvDelaySet,X   ; 90CE
    BNE B1DC_90DA               ; 90D1
    TYA                         ; 90D3
    PHA                         ; 90D4
    JSR StepPitchEnvelope       ; 90D5
    PLA                         ; 90D8
    TAY                         ; 90D9
B1DC_90DA:
    JSR WriteChannelPeriod      ; 90DA
    JMP SaveChannelReadPointer  ; 90DD
WriteChannelPeriod:
; ApplyPeriodOffset, then writes the period in $FC/$FD to the channel's $4002/$4003
    CPX #$05                    ; 90E0
    BEQ WriteFullChannelPeriod  ; 90E2
    JSR ApplyPeriodOffset       ; 90E4
    CPX #$02                    ; 90E7
    BEQ WriteFullChannelPeriod  ; 90E9
    LDA SndChanMode,X           ; 90EB
    AND #$10                    ; 90EE
    BEQ B1DC_90FA               ; 90F0
    LDA SndPitchEnvDelay,X      ; 90F2
    CMP #$FF                    ; 90F5
    BNE B1DC_90FA               ; 90F7
    RTS                         ; 90F9
B1DC_90FA:
    LDA SndPeriod+1             ; 90FA
    CMP SndPeriodHiLast,X       ; 90FC
    BNE B1DC_9113               ; 90FF
    LDA SndChanFlags,X          ; 9101
    AND #$81                    ; 9104
    CMP #$81                    ; 9106
    BEQ WriteFullChannelPeriod  ; 9108
    LDA SndChanDuty,X           ; 910A
    AND #$10                    ; 910D
    BNE B1DC_9123               ; 910F
WriteFullChannelPeriod:
; entry of WriteChannelPeriod that always writes the high byte: $FD to $0555,X and the channel's $4003, then $FC to $4002 (low byte kept in $05A9 for the squares)
    LDA SndPeriod+1             ; 9111
B1DC_9113:
    STA SndPeriodHiLast,X       ; 9113
    ORA #$08                    ; 9116
    JSR GetChannelApuOffset     ; 9118
    BCS B1DC_9123               ; 911B
    STA SQ1_HI,X                ; 911D
    JSR SoundDelay              ; 9120
B1DC_9123:
    LDA SndPeriod               ; 9123
    LDX SndCurChannel           ; 9125
    CPX #$02                    ; 9128
    BCS B1DC_912F               ; 912A
    STA SndPeriodLoLast,X       ; 912C
B1DC_912F:
    JSR GetChannelApuOffset     ; 912F
    BCS B1DC_913A               ; 9132
    STA SQ1_LO,X                ; 9134
    JSR SoundDelay              ; 9137
B1DC_913A:
    LDX SndCurChannel           ; 913A
    RTS                         ; 913D
RecordPeriodHistory:
; stores the period $FC/$FD in the channel's 4-entry ring $05C1/$05C9 (index $05BD,X, channel 1 at +4; all four entries when $05BB,X bit 6 is set, which it clears), index + 1 mod 4
    STY SndPtr                  ; 913E
    LDA SndPeriodHistIndex,X    ; 9140
    CPX #$01                    ; 9143
    BNE B1DC_9149               ; 9145
    ORA #$04                    ; 9147
B1DC_9149:
    TAY                         ; 9149
    LDA SndPeriod+1             ; 914A
    STA SndPeriodHistHi,Y       ; 914C
    LDA SndPeriod               ; 914F
    STA SndPeriodHistLo,Y       ; 9151
    LDA SndEchoMode,X           ; 9154
    AND #$40                    ; 9157
    BEQ B1DC_9176               ; 9159
    LDA SndEchoMode,X           ; 915B
    AND #$BF                    ; 915E
    STA SndEchoMode,X           ; 9160
    LDA #$03                    ; 9163
    STA SndScratch              ; 9165
B1DC_9167:
    INY                         ; 9167
    LDA SndPeriod+1             ; 9168
    STA SndPeriodHistHi,Y       ; 916A
    LDA SndPeriod               ; 916D
    STA SndPeriodHistLo,Y       ; 916F
    DEC SndScratch              ; 9172
    BNE B1DC_9167               ; 9174
B1DC_9176:
    LDY SndPtr                  ; 9176
    INC SndPeriodHistIndex,X    ; 9178
    LDA SndPeriodHistIndex,X    ; 917B
    AND #$03                    ; 917E
    STA SndPeriodHistIndex,X    ; 9180
    RTS                         ; 9183
ApplyPeriodOffset:
; adds the channel's pitch offset $0586,X to the period in $FC/$FD
    LDA SndPeriodOffset,X       ; 9184
    STA SndPtr                  ; 9187
    BEQ B1DC_919C               ; 9189
    BPL B1DC_919D               ; 918B
    AND #$7F                    ; 918D
    STA SndPtr                  ; 918F
    LDA SndPeriod               ; 9191
    CLC                         ; 9193
    ADC SndPtr                  ; 9194
    STA SndPeriod               ; 9196
    BCC B1DC_919C               ; 9198
    INC SndPeriod+1             ; 919A
B1DC_919C:
    RTS                         ; 919C
B1DC_919D:
    LDA SndPeriod               ; 919D
    SEC                         ; 919F
    SBC SndPtr                  ; 91A0
    STA SndPeriod               ; 91A2
    BCS B1DC_91A8               ; 91A4
    DEC SndPeriod+1             ; 91A6
B1DC_91A8:
    RTS                         ; 91A8
B1DC_91A9:
    JSR SaveChannelReadPointer  ; 91A9
    DEY                         ; 91AC
    JMP PlayDrumNote            ; 91AD
SetNoteLengthFromStream:
; low nibble of the data byte at ($F0),Y, then SetNoteLength
    LDA (SndStreamPtr),Y        ; 91B0
    AND #$0F                    ; 91B2
SetNoteLength:
; note length $0501,X = A times the channel tempo $050D,X
    STA SndPtr                  ; 91B4
    BEQ B1DC_91C5               ; 91B6
    LDA SndChanTempo,X          ; 91B8
B1DC_91BB:
    CLC                         ; 91BB
    ADC SndChanTempo,X          ; 91BC
    DEC SndPtr                  ; 91BF
    BNE B1DC_91BB               ; 91C1
    BEQ B1DC_91C8               ; 91C3
B1DC_91C5:
    LDA SndChanTempo,X          ; 91C5
B1DC_91C8:
    STA SndNoteTimer,X          ; 91C8
    CPX #$02                    ; 91CB
    BCS B1DC_91EA               ; 91CD
    LDA SndChanMode,X           ; 91CF
    AND #$10                    ; 91D2
    BEQ B1DC_91EA               ; 91D4
    LDA SndPitchEnvDelaySet,X   ; 91D6
    STA SndPitchEnvDelay,X      ; 91D9
    INC SndPitchEnvDelay,X      ; 91DC
    LDA #$00                    ; 91DF
    STA SndPitchEnvStep,X       ; 91E1
    STA SndPitchEnvLoopCount,X  ; 91E4
    STA SndPitchEnvLoopStep,X   ; 91E7
B1DC_91EA:
    CPX #$02                    ; 91EA
    BEQ B1DC_9200               ; 91EC
    CPX #$03                    ; 91EE
    BEQ B1DC_91A9               ; 91F0
    LDA SndReleaseFraction,X    ; 91F2
    JSR ScaleNoteLength         ; 91F5
    STA SndReleaseTime,X        ; 91F8
    LDA #$01                    ; 91FB
    STA SndFadeTimer,X          ; 91FD
B1DC_9200:
    RTS                         ; 9200
ScaleNoteLength:
; ($0501,X * (A & $0F)) / 16
    AND #$0F                    ; 9201
    STA SndPtr                  ; 9203
    LDA #$00                    ; 9205
    STA SndScratch              ; 9207
    STA SndScratch+1            ; 9209
B1DC_920B:
    DEC SndPtr                  ; 920B
    BMI B1DC_921D               ; 920D
    CLC                         ; 920F
    LDA SndNoteTimer,X          ; 9210
    ADC SndScratch              ; 9213
    STA SndScratch              ; 9215
    BCC B1DC_920B               ; 9217
    INC SndScratch+1            ; 9219
    BNE B1DC_920B               ; 921B
B1DC_921D:
    ASL A                       ; 921D
    ROL SndScratch+1            ; 921E
    ASL A                       ; 9220
    ROL SndScratch+1            ; 9221
    ASL A                       ; 9223
    ROL SndScratch+1            ; 9224
    ASL A                       ; 9226
    ROL SndScratch+1            ; 9227
    LDA SndScratch+1            ; 9229
    RTS                         ; 922B
GetChannelApuOffset:
; X = APU register offset of channel X (0,4,8,C,0,C); carry set for channel 0 while channel 4 plays
    PHA                         ; 922C
    CPX #$00                    ; 922D
    BEQ B1DC_9238               ; 922F
B1DC_9231:
    CLC                         ; 9231
B1DC_9232:
    LDA B1DC_96D3,X             ; 9232
    TAX                         ; 9235
    PLA                         ; 9236
    RTS                         ; 9237
B1DC_9238:
    LDA SndChanSound+4          ; 9238
    BEQ B1DC_9231               ; 923B
    SEC                         ; 923D
    BNE B1DC_9232               ; 923E
B1DC_9240:
    JSR SetNoteLength           ; 9240
    LDA #$00                    ; 9243
    CPX #$02                    ; 9245
    BNE B1DC_924F               ; 9247
    JSR SilenceTriangle         ; 9249
    JMP B1DC_925C               ; 924C
B1DC_924F:
    LDA #$30                    ; 924F
    JSR GetChannelApuOffset     ; 9251
    BCS B1DC_925C               ; 9254
    STA SQ1_VOL,X               ; 9256
    JSR SoundDelay              ; 9259
B1DC_925C:
    LDX SndCurChannel           ; 925C
    LDA SndChanFlags,X          ; 925F
    ORA #$40                    ; 9262
    STA SndChanFlags,X          ; 9264
    JMP SaveChannelReadPointer  ; 9267
B1DC_926A:
    STA SndChanTempo,X          ; 926A
    INY                         ; 926D
    LDA (SndStreamPtr),Y        ; 926E
    CPX #$02                    ; 9270
    BEQ B1DC_92C9               ; 9272
    AND #$F0                    ; 9274
    STA SndChanDuty,X           ; 9276
    LDA (SndStreamPtr),Y        ; 9279
    AND #$0F                    ; 927B
    STA SndNoteLevel,X          ; 927D
    INY                         ; 9280
    LDA (SndStreamPtr),Y        ; 9281
    AND #$40                    ; 9283
    BNE B1DC_928C               ; 9285
    LDA (SndStreamPtr),Y        ; 9287
    JMP B1DC_9298               ; 9289
B1DC_928C:
    LDA SndChanMode,X           ; 928C
    ORA #$80                    ; 928F
    STA SndChanMode,X           ; 9291
    LDA (SndStreamPtr),Y        ; 9294
    AND #$BF                    ; 9296
B1DC_9298:
    STA SndVolEnvelope,X        ; 9298
    BPL B1DC_92A1               ; 929B
    LDA #$00                    ; 929D
    BEQ B1DC_92A4               ; 929F
B1DC_92A1:
    LDA SndNoteLevel,X          ; 92A1
B1DC_92A4:
    STA SndVolumeLimit,X        ; 92A4
    INY                         ; 92A7
B1DC_92A8:
    LDA (SndStreamPtr),Y        ; 92A8
    AND #$0F                    ; 92AA
    STA SndReleaseFraction,X    ; 92AC
    LDA (SndStreamPtr),Y        ; 92AF
    LSR A                       ; 92B1
    LSR A                       ; 92B2
    LSR A                       ; 92B3
    LSR A                       ; 92B4
    STA SndFadeRate,X           ; 92B5
    LDA SndFadeRate,X           ; 92B8
    BNE B1DC_92C2               ; 92BB
    LDA #$01                    ; 92BD
    STA SndFadeRate,X           ; 92BF
B1DC_92C2:
    STA SndFadeTimer,X          ; 92C2
    INY                         ; 92C5
    JMP ParseCommandsFormat0    ; 92C6
B1DC_92C9:
    STA SndNoteLevel+2          ; 92C9
    INY                         ; 92CC
    JMP ParseCommandsFormat0    ; 92CD
B1DC_92D0:
    STA SndPtr                  ; 92D0
    LDA SndChanMode,X           ; 92D2
    AND #$7F                    ; 92D5
    STA SndChanMode,X           ; 92D7
    LDA SndPtr                  ; 92DA
    CMP #$06                    ; 92DC
    BCS B1DC_92E7               ; 92DE
    STA SndOctave,X             ; 92E0
    INY                         ; 92E3
    JMP ParseCommandsFormat0    ; 92E4
B1DC_92E7:
    AND #$0F                    ; 92E7
    SEC                         ; 92E9
    SBC #$06                    ; 92EA
    ASL A                       ; 92EC
    TAX                         ; 92ED
    LDA B1DC_92FF,X             ; 92EE
    STA SndPtr                  ; 92F1
    INX                         ; 92F3
    LDA B1DC_92FF,X             ; 92F4
    STA SndPtr+1                ; 92F7
    LDX SndCurChannel           ; 92F9
    JMP (SndPtr)                ; 92FC
B1DC_92FF:
; data region $3B92FF-$3B9312 (table): jump table of commands $E6-$EF, 10 words, read at $92EE with (low nibble - 6) * 2
    .addr B1DC_9313             ; 92FF
    .addr B1DC_932A             ; 9301
    .addr B1DC_933C             ; 9303
    .addr B1DC_9340             ; 9305
    .addr B1DC_9372             ; 9307
    .addr B1DC_9385             ; 9309
    .addr B1DC_93D5             ; 930B
    .addr B1DC_9405             ; 930D
    .addr B1DC_9412             ; 930F
    .addr B1DC_9405             ; 9311
B1DC_9313:
; data region $3B9313-$3B933F (code): sound driver code, reached from the jump tables at $96D9, $96E1, $96ED, $92FF or from decoded driver code by branches and calls
    INY                         ; 9313
    LDA (SndStreamPtr),Y        ; 9314
    STA SndChanTempo,X          ; 9316
    LDA SndChanMode,X           ; 9319
    BPL B1DC_9326               ; 931C
    LDA SndChanTempo,X          ; 931E
    AND #$0F                    ; 9321
    STA SndChanTempo,X          ; 9323
B1DC_9326:
    INY                         ; 9326
    JMP ParseCommandsFormat0    ; 9327
B1DC_932A:
    INY                         ; 932A
    LDA (SndStreamPtr),Y        ; 932B
    STA SndVolEnvelope,X        ; 932D
    LDA SndChanMode,X           ; 9330
    AND #$7F                    ; 9333
    STA SndChanMode,X           ; 9335
    INY                         ; 9338
    JMP ParseCommandsFormat0    ; 9339
B1DC_933C:
    INY                         ; 933C
    JMP B1DC_92A8               ; 933D
B1DC_9340:
    INY                         ; 9340
    LDA (SndStreamPtr),Y        ; 9341
    BEQ B1DC_935A               ; 9343
    AND #$0F                    ; 9345
    BEQ B1DC_936A               ; 9347
    LDA (SndStreamPtr),Y        ; 9349
    STA SndAltDuty,X            ; 934B
    LDA SndChanMode,X           ; 934E
    ORA #$20                    ; 9351
    STA SndChanMode,X           ; 9353
B1DC_9356:
    INY                         ; 9356
    JMP ParseCommandsFormat0    ; 9357
B1DC_935A:
    LDA SndChanMode,X           ; 935A
    AND #$DF                    ; 935D
    STA SndChanMode,X           ; 935F
    LDA #$00                    ; 9362
    STA SndAltDuty,X            ; 9364
    JMP B1DC_9356               ; 9367
B1DC_936A:
    LDA (SndStreamPtr),Y        ; 936A
    STA SndChanDuty,X           ; 936C
    JMP B1DC_9356               ; 936F
B1DC_9372:
    INY                         ; 9372
    LDA (SndStreamPtr),Y        ; 9373
    BMI B1DC_937F               ; 9375
    ASL A                       ; 9377
B1DC_9378:
    STA SndTranspose,X          ; 9378
    INY                         ; 937B
    JMP ParseCommandsFormat0    ; 937C
B1DC_937F:
    ASL A                       ; 937F
    ORA #$80                    ; 9380
    JMP B1DC_9378               ; 9382
B1DC_9385:
; data region $3B9385-$3B9420 (code): sound driver code, reached from the jump tables at $96D9, $96E1, $96ED, $92FF or from decoded driver code by branches and calls
    INY                         ; 9385
    LDA (SndStreamPtr),Y        ; 9386
    BEQ B1DC_93C9               ; 9388
    SEC                         ; 938A
    SBC #$50                    ; 938B
    STA SndPitchEnvelope,X      ; 938D
    LDA SndChanMode,X           ; 9390
    ORA #$10                    ; 9393
    STA SndChanMode,X           ; 9395
    INY                         ; 9398
    LDA (SndStreamPtr),Y        ; 9399
    AND #$F0                    ; 939B
    LSR A                       ; 939D
    LSR A                       ; 939E
    LSR A                       ; 939F
    LSR A                       ; 93A0
    CMP #$00                    ; 93A1
    BEQ B1DC_93BB               ; 93A3
    STA SndPtr                  ; 93A5
    DEC SndPtr                  ; 93A7
    BEQ B1DC_93B8               ; 93A9
    LDA SndChanTempo,X          ; 93AB
    CLC                         ; 93AE
B1DC_93AF:
    ADC SndChanTempo,X          ; 93AF
    DEC SndPtr                  ; 93B2
    BNE B1DC_93AF               ; 93B4
    BEQ B1DC_93BB               ; 93B6
B1DC_93B8:
    LDA SndChanTempo,X          ; 93B8
B1DC_93BB:
    STA SndPitchEnvDelaySet,X   ; 93BB
    LDA (SndStreamPtr),Y        ; 93BE
    AND #$0F                    ; 93C0
    STA SndPitchEnvScale,X      ; 93C2
    INY                         ; 93C5
    JMP ParseCommandsFormat0    ; 93C6
B1DC_93C9:
    LDA SndChanMode,X           ; 93C9
    AND #$EF                    ; 93CC
    STA SndChanMode,X           ; 93CE
    INY                         ; 93D1
    JMP ParseCommandsFormat0    ; 93D2
B1DC_93D5:
    INY                         ; 93D5
    LDA SndChanMode,X           ; 93D6
    BPL B1DC_93E3               ; 93D9
    LDA (SndStreamPtr),Y        ; 93DB
    AND #$0F                    ; 93DD
    BEQ B1DC_93FE               ; 93DF
    BNE B1DC_93E7               ; 93E1
B1DC_93E3:
    LDA (SndStreamPtr),Y        ; 93E3
    BEQ B1DC_93FE               ; 93E5
B1DC_93E7:
    CMP #$04                    ; 93E7
    BCC B1DC_93F0               ; 93E9
    SEC                         ; 93EB
    SBC #$03                    ; 93EC
    ORA #$10                    ; 93EE
B1DC_93F0:
    ORA #$40                    ; 93F0
    STA SndEchoMode,X           ; 93F2
    LDA #$00                    ; 93F5
    STA SndPeriodHistIndex,X    ; 93F7
B1DC_93FA:
    INY                         ; 93FA
    JMP ParseCommandsFormat0    ; 93FB
B1DC_93FE:
    LDA #$80                    ; 93FE
    STA SndEchoMode,X           ; 9400
    BNE B1DC_93FA               ; 9403
B1DC_9405:
    INY                         ; 9405
    LDA (SndStreamPtr),Y        ; 9406
    STA SndPeriodOffset,X       ; 9408
    LDA SndChanFlags,X          ; 940B
    INY                         ; 940E
    JMP ParseCommandsFormat0    ; 940F
B1DC_9412:
    INY                         ; 9412
    LDA (SndStreamPtr),Y        ; 9413
    STA SndFrameDivider         ; 9415
    LDA #$00                    ; 9418
    STA SndFrameDivCount        ; 941A
    INY                         ; 941D
    JMP ParseCommandsFormat0    ; 941E
B1DC_9421:
    LDA SndLoopStartLo,X        ; 9421
    STA SndStreamLo,X           ; 9424
    LDA SndLoopStartHi,X        ; 9427
    STA SndStreamHi,X           ; 942A
    JMP B1DC_9463               ; 942D
B1DC_9430:
    INY                         ; 9430
    LDA (SndStreamPtr),Y        ; 9431
    CMP #$FF                    ; 9433
    BNE B1DC_9459               ; 9435
    INY                         ; 9437
    LDA (SndStreamPtr),Y        ; 9438
    STA SndStreamLo,X           ; 943A
    STA SndPtr                  ; 943D
    INY                         ; 943F
    LDA (SndStreamPtr),Y        ; 9440
    STA SndStreamHi,X           ; 9442
    STA SndStreamPtr+1          ; 9445
    LDA SndPtr                  ; 9447
    STA SndStreamPtr            ; 9449
    LDY #$00                    ; 944B
B1DC_944D:
    LDA SndChanFlags,X          ; 944D
    LSR A                       ; 9450
    BCS B1DC_9456               ; 9451
    JMP ParseCommandsFormat0    ; 9453
B1DC_9456:
    JMP ParseCommandsFormat1    ; 9456
B1DC_9459:
    INC SndLoopCount,X          ; 9459
    CMP SndLoopCount,X          ; 945C
    BEQ B1DC_9471               ; 945F
    BCS B1DC_9421               ; 9461
B1DC_9463:
    LDY #$00                    ; 9463
    LDA SndStreamLo,X           ; 9465
    STA SndStreamPtr            ; 9468
    LDA SndStreamHi,X           ; 946A
    STA SndStreamPtr+1          ; 946D
    BNE B1DC_944D               ; 946F
B1DC_9471:
    LDA #$00                    ; 9471
    STA SndLoopCount,X          ; 9473
    LDA SndChanFlags,X          ; 9476
    AND #$F7                    ; 9479
    STA SndChanFlags,X          ; 947B
    INY                         ; 947E
    TYA                         ; 947F
    CLC                         ; 9480
    ADC SndStreamPtr            ; 9481
    STA SndStreamPtr            ; 9483
    LDA #$00                    ; 9485
    TAY                         ; 9487
    ADC SndStreamPtr+1          ; 9488
    STA SndStreamPtr+1          ; 948A
    LDA SndChanFlags,X          ; 948C
    LSR A                       ; 948F
    BCS B1DC_9495               ; 9490
    JMP ParseCommandsFormat0    ; 9492
B1DC_9495:
    LDA SndChanFlags,X          ; 9495
    AND #$FB                    ; 9498
    STA SndChanFlags,X          ; 949A
    JMP ParseCommandsFormat1    ; 949D
RunFlowCommand:
; flow command (JMP target): low nibble $B set loop point, $C clear call flag, $D call/return, $E repeat or jump, $F end (EndChannelSound)
    CMP #$0E                    ; 94A0
    BEQ B1DC_9430               ; 94A2
    BCC B1DC_94A9               ; 94A4
    JMP EndChannelSound         ; 94A6
B1DC_94A9:
    CMP #$0D                    ; 94A9
    BEQ B1DC_94E6               ; 94AB
    CMP #$0C                    ; 94AD
    BEQ B1DC_94DA               ; 94AF
    CMP #$0B                    ; 94B1
    BEQ B1DC_94C0               ; 94B3
    LDA (SndStreamPtr),Y        ; 94B5
    AND #$0F                    ; 94B7
    STA SndVolumeLimit,X        ; 94B9
    INY                         ; 94BC
    JMP ParseCommandsFormat0    ; 94BD
B1DC_94C0:
    INY                         ; 94C0
    TYA                         ; 94C1
    CLC                         ; 94C2
    ADC SndStreamPtr            ; 94C3
    STA SndLoopStartLo,X        ; 94C5
    LDA #$00                    ; 94C8
    ADC SndStreamPtr+1          ; 94CA
    STA SndLoopStartHi,X        ; 94CC
    LDA SndChanFlags,X          ; 94CF
    ORA #$08                    ; 94D2
    STA SndChanFlags,X          ; 94D4
    JMP ParseChannelStream      ; 94D7
B1DC_94DA:
    INY                         ; 94DA
    LDA SndChanFlags,X          ; 94DB
    AND #$DF                    ; 94DE
    STA SndChanFlags,X          ; 94E0
    JMP ParseChannelStream      ; 94E3
B1DC_94E6:
    LDA SndChanFlags,X          ; 94E6
    AND #$20                    ; 94E9
    BEQ B1DC_94F0               ; 94EB
    JMP B1DC_950E               ; 94ED
B1DC_94F0:
    JSR JumpChannelPointer      ; 94F0
    INY                         ; 94F3
    TYA                         ; 94F4
    CLC                         ; 94F5
    ADC SndStreamPtr            ; 94F6
    STA SndReturnLo,X           ; 94F8
    LDA #$00                    ; 94FB
    TAY                         ; 94FD
    ADC SndStreamPtr+1          ; 94FE
    STA SndReturnHi,X           ; 9500
    LDA SndChanFlags,X          ; 9503
    ORA #$20                    ; 9506
    STA SndChanFlags,X          ; 9508
    JMP B1DC_9463               ; 950B
B1DC_950E:
    LDA SndReturnLo,X           ; 950E
    STA SndStreamPtr            ; 9511
    LDA SndReturnHi,X           ; 9513
    STA SndStreamPtr+1          ; 9516
    LDA SndChanFlags,X          ; 9518
    AND #$DF                    ; 951B
    STA SndChanFlags,X          ; 951D
    LDY #$00                    ; 9520
    JMP ParseChannelStream      ; 9522
EndChannelSound:
; clears the channel sound number and jumps through the per-channel stop table (JMP target of RunFlowCommand)
    LDA SndChanSound,X          ; 9525
    STA SndScratch              ; 9528
    LDA #$00                    ; 952A
    STA SndChanSound,X          ; 952C
    TXA                         ; 952F
    ASL A                       ; 9530
    TAX                         ; 9531
    LDA B1DC_96E1,X             ; 9532
    STA SndPtr                  ; 9535
    INX                         ; 9537
    LDA B1DC_96E1,X             ; 9538
    STA SndPtr+1                ; 953B
    LDX SndCurChannel           ; 953D
    JMP (SndPtr)                ; 9540
B1DC_9543:
    LDA #$30                    ; 9543
    JSR GetChannelApuOffset     ; 9545
    BCS B1DC_9550               ; 9548
    STA SQ1_VOL,X               ; 954A
    JSR SoundDelay              ; 954D
B1DC_9550:
    LDX SndCurChannel           ; 9550
    RTS                         ; 9553
SilenceTriangle:
; SND_CHN = $0B, triangle linear counter 0, SND_CHN = $0F
    LDA #$0B                    ; 9554
    STA SND_CHN                 ; 9556
    LDA #$00                    ; 9559
    STA TRI_LINEAR              ; 955B
    LDA #$0F                    ; 955E
    STA SND_CHN                 ; 9560
    RTS                         ; 9563
B1DC_9564:
    LDX SndCurRegOffset         ; 9564
    LDA #$30                    ; 9567
    STA SQ1_VOL,X               ; 9569
    JSR SoundDelay              ; 956C
    LDA #$7F                    ; 956F
    STA SQ1_SWEEP,X             ; 9571
    JSR SoundDelay              ; 9574
    LDA SndChanFlags+4          ; 9577
    AND #$F9                    ; 957A
    STA SndChanFlags+4          ; 957C
    STX SndStoppedReg           ; 957F
    LDA SndChanSound,X          ; 9582
    BEQ B1DC_958D               ; 9585
    LDY SndCurRegOffset         ; 9587
    JSR RestoreChannelVolume    ; 958A
B1DC_958D:
    LDX SndCurChannel           ; 958D
    RTS                         ; 9590
B1DC_9591:
; data region $3B9591-$3B9591 (code): bank 1DC $9591: first byte (LDA opcode) of the noise channel's end routine (LDA #$30 / STA $400C / JSR $95B7 / RTS): entry 3 (word $9591 at $96E7) of the per-channel end-routine table $96E1, which the end-of-sound code reads at $9532/$9538 with X = channel * 2 (TXA / ASL A / TAX at $952F) and enters with JMP ($00F2) at $9540 when the sound on channel 3 (noise) ends; the read flag in the log is only the discarded read after the RTS at $9590; the rest is noted at $9592
    LDA #$30                    ; 9591
    STA NOISE_VOL               ; 9593
    JSR SoundDelay              ; 9596
    RTS                         ; 9599
SaveChannelReadPointer:
; stores the channel's data pointer ($92)+Y+1
    INY                         ; 959A
    TYA                         ; 959B
    CLC                         ; 959C
    ADC SndStreamPtr            ; 959D
    STA SndStreamLo,X           ; 959F
    LDA #$00                    ; 95A2
    ADC SndStreamPtr+1          ; 95A4
    STA SndStreamHi,X           ; 95A6
    RTS                         ; 95A9
JumpChannelPointer:
; channel stream pointer $0525/$052B,X = word read from ($F0),Y+1
    INY                         ; 95AA
    LDA (SndStreamPtr),Y        ; 95AB
    STA SndStreamLo,X           ; 95AD
    INY                         ; 95B0
    LDA (SndStreamPtr),Y        ; 95B1
    STA SndStreamHi,X           ; 95B3
    RTS                         ; 95B6
SoundDelay:
; ten NOPs between APU writes
    NOP                         ; 95B7
    NOP                         ; 95B8
    NOP                         ; 95B9
    NOP                         ; 95BA
    NOP                         ; 95BB
    NOP                         ; 95BC
    NOP                         ; 95BD
    NOP                         ; 95BE
    NOP                         ; 95BF
    NOP                         ; 95C0
    RTS                         ; 95C1
UpdateSound:
; sound driver entry, called by the NMI with this bank at $8000: CheckPowerOff, starts the requested sound ($FE stops all), UpdateSoundChannels
    JSR CheckPowerOff           ; 95C2
    LDA SndRequest              ; 95C5
    CMP #$FF                    ; 95C8
    BEQ B1DC_95D8               ; 95CA
    CMP #$FE                    ; 95CC
    BEQ B1DC_95DC               ; 95CE
    JSR StartRequestedSound     ; 95D0
    LDA #$FF                    ; 95D3
    STA SndRequest              ; 95D5
B1DC_95D8:
    JSR UpdateSoundChannels     ; 95D8
    RTS                         ; 95DB
B1DC_95DC:
    LDA #$00                    ; 95DC
    STA SndChanSound            ; 95DE
    STA SndChanSound+1          ; 95E1
    STA SndChanSound+2          ; 95E4
    STA SndChanSound+3          ; 95E7
    STA SndChanSound+4          ; 95EA
    STA SndChanSound+5          ; 95ED
    JSR SilenceApu              ; 95F0
    JSR UpdateSoundChannels     ; 95F3
    LDA #$FF                    ; 95F6
    STA SndRequest              ; 95F8
    RTS                         ; 95FB
StartRequestedSound:
; the request byte through the sound number table, PlaySound
    LDY SndRequest              ; 95FC
    LDA B1DC_99A8,Y             ; 95FF
    JSR PlaySound               ; 9602
    RTS                         ; 9605
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then PlaySound with the number; Y = result, A = 7; no song of this game has such a note
; data region $3B9606-$3B9606 (code): bank 1DC $9606: first byte (STA opcode) of the drum-sound routine at $9606 (STA $05CB / LDA #$3D / JSR $9618 / LDA $05CB / JSR $8951 / TAY / LDA #$07 / RTS), the target of JMP $9606 at $8E3E in the noise-channel note routine: taken for a drum-table value below $37 (CMP #$37 / BCS at $8E3A), i.e. table entries 0-4 ($01-$05); the read flag in the log is only the discarded read after the RTS at $9605; the rest is noted at $9607
    STA SndPeriodHistHi+2       ; 9606
    LDA #$3D                    ; 9609
    JSR SelectSoundStubY        ; 960B
    LDA SndPeriodHistHi+2       ; 960E
    JSR PlaySound               ; 9611
    TAY                         ; 9614
    LDA #$07                    ; 9615
    RTS                         ; 9617
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; UpdateSoundChannel reloads A right after the call
    LDY #$31                    ; 9618
    CMP #$32                    ; 961A
    BEQ B1DC_9624               ; 961C
    CMP #$36                    ; 961E
    BEQ B1DC_9624               ; 9620
    LDY #$3D                    ; 9622
B1DC_9624:
    LDA #$07                    ; 9624
    RTS                         ; 9626
CheckPowerOff:
; CheckPowerInput, then CountIdleForPowerOff
    JSR CheckPowerInput         ; 9627
    JSR CountIdleForPowerOff    ; 962A
    RTS                         ; 962D
CheckPowerInput:
; $412C bit 7 against $0FF0: on a change, writes 4 to $411C and spoils the warm-boot signature $0FFC-$0FFF (power off), or jumps to ReturnToMenu while $0FF1 < $0FF4
    LDA PowerSwitchState        ; 962E
    EOR VT_412C                 ; 9631
    AND #$80                    ; 9634
    BEQ B1DC_966C               ; 9636
    LDA VT_412C                 ; 9638
    AND #$80                    ; 963B
    STA PowerSwitchState        ; 963D
    LDA PowerSwitchState        ; 9640
    AND #$80                    ; 9643
    BNE B1DC_9666               ; 9645
    LDA PowerPressTime          ; 9647
    CMP PowerShortPress         ; 964A
    BCS B1DC_9652               ; 964D
    JMP ReturnToMenu            ; 964F
B1DC_9652:
    LDA #$04                    ; 9652
    STA VT_411C                 ; 9654
    LDA #$00                    ; 9657
    STA WarmBootSignature       ; 9659
    STA WarmBootSignature+1     ; 965C
    STA WarmBootSignature+2     ; 965F
    STA WarmBootSignature+3     ; 9662
    RTS                         ; 9665
B1DC_9666:
    LDA #$00                    ; 9666
    STA PowerPressTime          ; 9668
    RTS                         ; 966B
B1DC_966C:
    LDA PowerSwitchState        ; 966C
    BEQ B1DC_967B               ; 966F
    LDA PowerPressTime          ; 9671
    CMP #$FF                    ; 9674
    BEQ B1DC_967B               ; 9676
    INC PowerPressTime          ; 9678
B1DC_967B:
    RTS                         ; 967B
CountIdleForPowerOff:
; counts frames without a held button in $0FF2/$0FF3; when they reach $0FF6/$0FF7, writes 4 to $411C and spoils the signature
    LDA VT_412C                 ; 967C
    AND #$80                    ; 967F
    BNE B1DC_96C6               ; 9681
    LDA PadHeld                 ; 9683
    BEQ B1DC_9690               ; 9685
    LDA #$00                    ; 9687
    STA IdleTimer               ; 9689
    STA IdleTimer+1             ; 968C
    RTS                         ; 968F
B1DC_9690:
    LDA IdleTimer               ; 9690
    CLC                         ; 9693
    ADC #$01                    ; 9694
    STA IdleTimer               ; 9696
    LDA IdleTimer+1             ; 9699
    ADC #$00                    ; 969C
    STA IdleTimer+1             ; 969E
    LDA IdleTimer+1             ; 96A1
    CMP IdleLimit+1             ; 96A4
    BCC B1DC_96C6               ; 96A7
    BNE B1DC_96B3               ; 96A9
    LDA IdleTimer               ; 96AB
    CMP IdleLimit               ; 96AE
    BCC B1DC_96C6               ; 96B1
B1DC_96B3:
    LDA #$04                    ; 96B3
    STA VT_411C                 ; 96B5
    LDA #$00                    ; 96B8
    STA WarmBootSignature       ; 96BA
    STA WarmBootSignature+1     ; 96BD
    STA WarmBootSignature+2     ; 96C0
    STA WarmBootSignature+3     ; 96C3
B1DC_96C6:
    RTS                         ; 96C6
B1DC_96C7:
; data region $3B96C7-$3B96C7 (table): bank 1DC $96C7: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $96C7, read by LDA $96C7,X at $8E34 in the noise-channel note routine $8E19 with X = the high nibble of the stream byte (four LSR at $8E1B, TAX at $8E2E; nibble $F returns at $8E28 and $C at $8E2D, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $9606 at $8E3E starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $96C6 sets it too; entries 1-11 are noted at $96C8
    .byte $01
; data region $3B96C8-$3B96D2 (table): drum sound numbers for noise-channel notes 0-B, read at $8E34
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1DC_96D3:
    .byte $00,$04,$08,$0C,$00,$0C
B1DC_96D9:
    .addr StartVolumeEnvelope   ; 96D9
; data region $3B96DB-$3B96DC (table): jump table, 4 words, read at $8B0A with $0C65-flags & 6
    .addr B1DC_8C01             ; 96DB
    .addr B1DC_8C15             ; 96DD
    .addr B1DC_8C66             ; 96DF
B1DC_96E1:
; data region $3B96E1-$3B96E8 (table): per-channel end-of-sound jump table, 6 words, read at $9532 with channel*2
    .addr B1DC_9543             ; 96E1
    .addr B1DC_9543             ; 96E3
    .addr SilenceTriangle       ; 96E5
    .addr B1DC_9591             ; 96E7
    .addr B1DC_9564             ; 96E9
    .addr B1DC_9543             ; 96EB
B1DC_96ED:
    .addr B1DC_9240             ; 96ED
    .addr B1DC_926A             ; 96EF
    .addr B1DC_92D0             ; 96F1
; data region $3B96F3-$3B96F4 (table): command jump table ($C0/$D0/$E0/$F0 commands), 4 words, read at $8DD0 with (byte & $30) >> 3
    .addr RunFlowCommand        ; 96F3
B1DC_96F5:
; data region $3B96F5-$3B970C (table): note period table: $902A reads it at $96F5 (note*2 - transpose + 24) and $908F at $970D (note*2 + transpose 0-24)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1DC_970D:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02
; data region $3B972B-$3B973C (table): note period table: $902A reads it at $96F5 (note*2 - transpose + 24) and $908F at $970D (note*2 + transpose 0-24)
    .byte $CF,$02,$A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01
    .byte $C5,$01
B1DC_973D:
; data region $3B973D-$3B9750 (sound): bank 1DC: sound data of the drum sounds 1-5 (the drum table at $96C8 maps noise-channel notes to them), read by the sound driver; found by running the driver's own code (StartSound, then UpdateSoundChannels once per frame) on each
    .byte $00,$05
    .addr B1DC_998B             ; 973F
B1DC_9741:
    .byte $00,$05
    .addr B1DC_998B             ; 9743
B1DC_9745:
    .byte $00,$05
    .addr B1DC_9991             ; 9747
B1DC_9749:
    .byte $00,$05
    .addr B1DC_999E             ; 974B
B1DC_974D:
    .byte $00,$05
    .addr B1DC_999E             ; 974F
B1DC_9751:
; data region $3B9751-$3B97B2 (table): volume envelope pointer table, 49 words up to the first envelope, read at $8B5A with the envelope number from a $Dx command
    .addr B1DC_97B3             ; 9751
    .addr B1DC_97B9             ; 9753
    .addr B1DC_97BF             ; 9755
    .addr B1DC_97C5             ; 9757
    .addr B1DC_97CB             ; 9759
    .addr B1DC_97D2             ; 975B
    .addr B1DC_97D8             ; 975D
    .addr B1DC_97DE             ; 975F
    .addr B1DC_97E4             ; 9761
    .addr B1DC_97EB             ; 9763
    .addr B1DC_97EF             ; 9765
    .addr B1DC_97F5             ; 9767
    .addr B1DC_97FB             ; 9769
    .addr B1DC_9805             ; 976B
    .addr B1DC_980B             ; 976D
    .addr B1DC_9811             ; 976F
    .addr B1DC_9816             ; 9771
    .addr B1DC_981D             ; 9773
    .addr B1DC_9824             ; 9775
    .addr B1DC_982A             ; 9777
    .addr B1DC_982F             ; 9779
    .addr B1DC_9835             ; 977B
    .addr B1DC_983C             ; 977D
    .addr B1DC_9842             ; 977F
    .addr B1DC_9849             ; 9781
    .addr B1DC_984F             ; 9783
    .addr B1DC_9858             ; 9785
    .addr B1DC_985D             ; 9787
    .addr B1DC_9864             ; 9789
    .addr B1DC_986A             ; 978B
    .addr B1DC_9871             ; 978D
    .addr B1DC_9877             ; 978F
    .addr B1DC_987D             ; 9791
    .addr B1DC_9886             ; 9793
    .addr B1DC_988E             ; 9795
    .addr B1DC_9894             ; 9797
    .addr B1DC_9899             ; 9799
    .addr B1DC_989F             ; 979B
    .addr B1DC_98A6             ; 979D
    .addr B1DC_98AD             ; 979F
    .addr B1DC_98B3             ; 97A1
    .addr B1DC_98BA             ; 97A3
    .addr B1DC_98C9             ; 97A5
    .addr B1DC_98D8             ; 97A7
    .addr B1DC_98E7             ; 97A9
    .addr B1DC_98F6             ; 97AB
    .addr B1DC_98FB             ; 97AD
    .addr B1DC_98FC             ; 97AF
    .addr B1DC_990C             ; 97B1
B1DC_97B3:
; data region $3B97B3-$3B98AB (table): volume envelopes (each runs to $FF, or to $FE and its repeat count) pointed to by the 49 entries of the table at $9751, read by StepVolumeEnvelope $8B55
    .byte $14,$25,$34,$30,$11,$FF
B1DC_97B9:
    .byte $16,$25,$34,$30,$11,$FF
B1DC_97BF:
    .byte $15,$16,$15,$14,$13,$FF
B1DC_97C5:
    .byte $14,$25,$34,$43,$52,$FF
B1DC_97CB:
    .byte $18,$17,$16,$15,$14,$13,$FF
B1DC_97D2:
    .byte $14,$25,$36,$35,$34,$FF
B1DC_97D8:
    .byte $17,$28,$37,$30,$12,$FF
B1DC_97DE:
    .byte $17,$16,$15,$14,$13,$FF
B1DC_97E4:
    .byte $14,$15,$16,$15,$14,$13,$FF
B1DC_97EB:
    .byte $16,$25,$34,$FF
B1DC_97EF:
    .byte $16,$15,$34,$43,$52,$FF
B1DC_97F5:
    .byte $14,$14,$34,$43,$52,$FF
B1DC_97FB:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B1DC_9805:
    .byte $16,$15,$34,$43,$52,$FF
B1DC_980B:
    .byte $1A,$24,$23,$12,$11,$FF
B1DC_9811:
    .byte $19,$25,$34,$43,$FF
B1DC_9816:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B1DC_981D:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B1DC_9824:
    .byte $16,$15,$24,$33,$43,$FF
B1DC_982A:
    .byte $17,$15,$14,$43,$FF
B1DC_982F:
    .byte $1B,$16,$25,$34,$43,$FF
B1DC_9835:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B1DC_983C:
    .byte $19,$16,$25,$34,$43,$FF
B1DC_9842:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1DC_9849:
    .byte $16,$16,$15,$14,$13,$FF
B1DC_984F:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B1DC_9858:
    .byte $18,$35,$24,$13,$FF
B1DC_985D:
    .byte $17,$16,$35,$34,$33,$12,$FF
B1DC_9864:
    .byte $15,$16,$15,$14,$13,$FF
B1DC_986A:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1DC_9871:
    .byte $1A,$18,$17,$16,$15,$FF
B1DC_9877:
    .byte $18,$16,$25,$34,$43,$FF
B1DC_987D:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B1DC_9886:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B1DC_988E:
    .byte $16,$15,$24,$33,$42,$FF
B1DC_9894:
    .byte $14,$25,$34,$43,$FF
B1DC_9899:
    .byte $15,$27,$16,$15,$14,$FF
B1DC_989F:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B1DC_98A6:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B1DC_98AD:
    .byte $14,$16,$15,$14,$13,$FF
B1DC_98B3:
    .byte $14,$14,$35,$44,$53,$42,$FF
B1DC_98BA:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1DC_98C9:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1DC_98D8:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1DC_98E7:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B1DC_98F6:
    .byte $FB,$10,$17,$FE,$FF
B1DC_98FB:
    .byte $FF
B1DC_98FC:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1DC_990C:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1DC_991B:
    .byte $0F
B1DC_991C:
    .byte $00
B1DC_991D:
    .byte $05
B1DC_991E:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
; data region $3B992E-$3B998A (table): DMC sample table, 28 entries of 4 bytes for $4010-$4013, read at $8E84; index = noise note + $0CD6 (3, $0F or $1B), up to $26
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B1DC_998B:
; data region $3B998B-$3B99A7 (sound): bank 1DC: sound data of the drum sounds 1-5 (the drum table at $96C8 maps noise-channel notes to them), read by the sound driver; found by running the driver's own code (StartSound, then UpdateSoundChannels once per frame) on each
    .byte $01,$45,$24,$21,$11,$FF
B1DC_9991:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B1DC_999E:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1DC_99A8:
    .byte $28,$29,$2A
; data region $3B99AB-$3B99D7 (table): sound request table, 48 bytes up to the pointer table, read at $95FF with the request number ($05CD)
    .byte $2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06,$07,$08
    .byte $09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17,$18
    .byte $19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1DC_99D8:
; data region $3B99D8-$3B9A27 (table): sound pointer table, $37 words (CMP #$37 at $8954), read at $896E
    .byte $00,$00
    .addr B1DC_973D             ; 99DA
    .addr B1DC_9741             ; 99DC
    .addr B1DC_9745             ; 99DE
    .addr B1DC_9749             ; 99E0
    .addr B1DC_974D             ; 99E2
    .addr B1DC_9EA6             ; 99E4
    .addr B1DC_9EBB             ; 99E6
    .addr B1DC_9EE0             ; 99E8
    .addr B1DC_9EE8             ; 99EA
    .addr B1DC_9F00             ; 99EC
    .addr B1DC_9F17             ; 99EE
    .addr B1DC_9F27             ; 99F0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00
    .addr B1DC_9B96             ; 9A28
    .addr B1DC_9A2E             ; 9A2A
    .addr B1DC_9CB9             ; 9A2C
B1DC_9A2E:
    .byte $02,$00
    .addr B1DC_9A38             ; 9A30
    .byte $01
    .addr B1DC_9AAC             ; 9A33
    .byte $02
    .addr B1DC_9B20             ; 9A36
B1DC_9A38:
    .byte $E9,$30,$EA,$03,$D5,$B1,$17,$72,$E3,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$21,$21,$21,$21,$21,$21,$21,$21,$41,$41,$41,$41,$41,$41,$41
    .byte $41,$51,$51,$71,$51,$41,$41,$51,$41,$21,$21,$91,$21,$21,$21,$91
    .byte $21,$41,$41,$B1,$41,$41,$41,$B1,$41,$E2,$01,$E3,$B1,$A1,$91,$81
    .byte $71,$61,$51,$E2,$21,$11,$01,$E3,$B1,$A1,$91,$81,$71,$21,$E2,$21
    .byte $21,$01,$E3,$21,$21,$B1,$91,$41,$41,$E2,$01,$E3,$41,$41,$41,$B1
    .byte $41,$21,$51,$91,$C1,$01,$51,$91,$C1,$E4,$B1,$E3,$21,$73,$07,$FE
    .byte $FF
    .addr B1DC_9A38             ; 9AA9
; data region $3B9AAB-$3B9AAB (unused): $FD byte (the driver's call/return command) at $9AAB, right after the stream command FE FF $9A38 (jump) that ends the stream before it: the driver reloads the stream pointer on FE FF, so the parser never reaches this byte
    .byte $FD
B1DC_9AAC:
    .byte $EA,$03,$D5,$B1,$17,$72,$E3,$01,$C1,$41,$C1,$51,$C1,$91,$C1,$21
    .byte $C1,$21,$C1,$E4,$B1,$C1,$E3,$71,$C1,$41,$01,$41,$01,$E4,$71,$E3
    .byte $01,$41,$01,$21,$21,$41,$21,$01,$01,$21,$01,$21,$91,$51,$91,$21
    .byte $91,$51,$91,$E4,$B1,$E3,$71,$41,$71,$E4,$B1,$E3,$71,$41,$71,$01
    .byte $C1,$01,$C1,$01,$C1,$01,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$21
    .byte $C1,$21,$21,$21,$C1,$C1,$41,$01,$C1,$41,$C1,$41,$C1,$71,$C1,$21
    .byte $C1,$C1,$51,$01,$C1,$C1,$51,$21,$C1,$71,$71,$01,$C1,$41,$71,$FE
    .byte $FF
    .addr B1DC_9AAC             ; 9B1D
; data region $3B9B1F-$3B9B1F (unused): $FD byte (the driver's call/return command) at $9B1F, right after the stream command FE FF $9AAC (jump) that ends the stream before it: the driver reloads the stream pointer on FE FF, so the parser never reaches this byte
    .byte $FD
B1DC_9B20:
    .byte $EA,$03,$D5,$02,$E3,$01,$C1,$41,$C1,$51,$C1,$91,$C1,$21,$C1,$21
    .byte $C1,$E4,$B1,$C1,$E3,$71,$C1,$01,$C1,$C1,$41,$01,$C1,$C1,$01,$21
    .byte $21,$C1,$21,$01,$01,$C1,$01,$21,$C1,$51,$91,$21,$C1,$51,$91,$E4
    .byte $B1,$C1,$E3,$41,$C1,$E4,$B1,$C1,$E3,$41,$C1,$01,$C1,$01,$C1,$01
    .byte $C1,$C1,$01,$E4,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$E3,$21,$E4
    .byte $B1,$E3,$71,$51,$21,$71,$41,$01,$71,$41,$71,$E4,$B1,$E3,$71,$41
    .byte $71,$21,$91,$51,$91,$01,$91,$51,$91,$21,$21,$71,$71,$01,$71,$41
    .byte $71,$FE,$FF
    .addr B1DC_9B20             ; 9B93
; data region $3B9B95-$3B9B95 (unused): $FD byte (the driver's call/return command) at $9B95, right after the stream command FE FF $9B20 (jump) that ends the stream before it: the driver reloads the stream pointer on FE FF, so the parser never reaches this byte
    .byte $FD
B1DC_9B96:
    .byte $02,$00
    .addr B1DC_9BA0             ; 9B98
    .byte $01
    .addr B1DC_9C06             ; 9B9B
    .byte $02
    .addr B1DC_9C6F             ; 9B9E
B1DC_9BA0:
    .byte $E9,$30,$EA,$02,$D6,$B1,$17,$72,$E3,$70,$50,$40,$20,$01,$01,$E4
    .byte $B1,$B1,$A1,$C1,$E3,$70,$50,$40,$20,$01,$01,$E4,$B1,$B1,$A1,$C1
    .byte $E3,$90,$70,$50,$40,$21,$21,$90,$70,$50,$40,$21,$C1,$70,$50,$40
    .byte $20,$0B,$E4,$90,$B0,$E3,$00,$20,$40,$20,$00,$E4,$B0,$90,$B0,$E3
    .byte $00,$20,$40,$20,$00,$E4,$B0,$E3,$20,$40,$50,$70,$90,$70,$50,$40
    .byte $20,$40,$50,$70,$90,$70,$50,$40,$21,$01,$E4,$B1,$91,$73,$E3,$23
    .byte $0F,$FE,$FF
    .addr B1DC_9BA0             ; 9C03
; data region $3B9C05-$3B9C05 (unused): $FD byte (the driver's call/return command) at $9C05, right after the stream command FE FF $9BA0 (jump) that ends the stream before it: the driver reloads the stream pointer on FE FF, so the parser never reaches this byte
    .byte $FD
B1DC_9C06:
    .byte $EA,$02,$D6,$B1,$17,$72,$E4,$71,$71,$E3,$00,$20,$41,$E4,$71,$71
    .byte $50,$40,$21,$71,$71,$E3,$00,$20,$41,$E4,$71,$71,$E3,$50,$40,$21
    .byte $21,$51,$20,$50,$90,$50,$51,$21,$E4,$71,$E3,$21,$21,$71,$01,$41
    .byte $71,$E2,$01,$E3,$71,$41,$E4,$91,$E3,$41,$91,$41,$E4,$91,$E3,$41
    .byte $91,$41,$E4,$91,$E3,$21,$51,$21,$E4,$91,$E3,$21,$51,$21,$E4,$71
    .byte $E3,$01,$41,$01,$E4,$71,$B1,$E3,$21,$E4,$B1,$E3,$01,$71,$41,$71
    .byte $01,$71,$41,$71,$FE,$FF
    .addr B1DC_9C06             ; 9C6C
; data region $3B9C6E-$3B9C6E (unused): $FD byte (the driver's call/return command) at $9C6E, right after the stream command FE FF $9C06 (jump) that ends the stream before it: the driver reloads the stream pointer on FE FF, so the parser never reaches this byte
    .byte $FD
B1DC_9C6F:
    .byte $EA,$02,$D6,$02,$E3,$01,$C1,$C1,$01,$01,$C1,$C1,$21,$01,$C1,$01
    .byte $C1,$01,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$C1,$C1,$21,$21,$C1,$01
    .byte $C1,$41,$C1,$01,$C1,$41,$C1,$C1,$41,$41,$C1,$C1,$91,$21,$C1,$C1
    .byte $21,$21,$C1,$51,$C1,$01,$C1,$41,$C1,$21,$C1,$C1,$71,$01,$C1,$71
    .byte $C1,$01,$C1,$71,$71,$FE,$FF
    .addr B1DC_9C6F             ; 9CB6
; data region $3B9CB8-$3B9CB8 (unused): $FD byte (the driver's call/return command) at $9CB8, right after the stream command FE FF $9C6F (jump) that ends the stream before it: the driver reloads the stream pointer on FE FF, so the parser never reaches this byte
    .byte $FD
B1DC_9CB9:
    .byte $02,$00
    .addr B1DC_9CC3             ; 9CBB
    .byte $01
    .addr B1DC_9D75             ; 9CBE
    .byte $02
    .addr B1DC_9E14             ; 9CC1
B1DC_9CC3:
    .byte $E9,$30,$EA,$03,$D5,$70,$02,$12,$E3,$02,$00,$01,$41,$73,$E4,$70
    .byte $90,$B1,$E3,$02,$00,$01,$41,$77,$52,$50,$51,$91,$E2,$03,$E3,$00
    .byte $50,$91,$52,$50,$51,$91,$E2,$07,$22,$20,$22,$E3,$B0,$B1,$71,$51
    .byte $21,$E4,$72,$70,$E3,$71,$51,$71,$51,$21,$E4,$B1,$70,$90,$B0,$E3
    .byte $00,$E4,$90,$B0,$E3,$00,$20,$E4,$70,$90,$B0,$E3,$00,$E4,$90,$B0
    .byte $E3,$00,$20,$E4,$72,$70,$E3,$70,$50,$40,$20,$07,$42,$40,$41,$01
    .byte $E4,$B3,$93,$E3,$52,$50,$51,$21,$E4,$B7,$E3,$92,$90,$91,$71,$51
    .byte $41,$21,$01,$E4,$70,$90,$B0,$E3,$00,$E4,$B0,$E3,$00,$20,$70,$07
    .byte $42,$40,$41,$01,$E4,$B3,$93,$E3,$52,$50,$51,$21,$E4,$B7,$E3,$92
    .byte $90,$91,$71,$51,$41,$21,$01,$E4,$70,$90,$B0,$E3,$00,$E4,$B0,$E3
    .byte $00,$20,$40,$20,$40,$50,$70,$50,$70,$90,$B0,$E2,$0F,$FE,$FF
    .addr B1DC_9CC3             ; 9D72
; data region $3B9D74-$3B9D74 (unused): $FD byte (the driver's call/return command) at $9D74, right after the stream command FE FF $9CC3 (jump) that ends the stream before it: the driver reloads the stream pointer on FE FF, so the parser never reaches this byte
    .byte $FD
B1DC_9D75:
    .byte $EA,$03,$D5,$B1,$17,$72,$E4,$01,$71,$41,$71,$01,$71,$41,$71,$01
    .byte $71,$41,$71,$01,$71,$41,$71,$01,$91,$51,$91,$01,$91,$51,$91,$01
    .byte $91,$51,$91,$01,$91,$51,$91,$21,$71,$B1,$71,$21,$71,$B1,$71,$21
    .byte $71,$B1,$71,$21,$71,$B1,$71,$21,$21,$41,$41,$71,$71,$E3,$41,$41
    .byte $E4,$71,$71,$E3,$71,$21,$01,$71,$41,$71,$E4,$01,$91,$41,$91,$01
    .byte $91,$41,$91,$51,$51,$21,$21,$71,$71,$21,$21,$01,$91,$51,$41,$91
    .byte $71,$51,$41,$71,$71,$71,$71,$01,$71,$41,$71,$01,$41,$91,$41,$01
    .byte $41,$91,$41,$E3,$52,$50,$51,$21,$E4,$21,$71,$B1,$71,$E3,$92,$90
    .byte $91,$71,$51,$41,$21,$01,$E4,$21,$71,$21,$71,$71,$21,$21,$71,$01
    .byte $41,$71,$E3,$01,$E4,$01,$41,$71,$E3,$01,$FE,$FF
    .addr B1DC_9D75             ; 9E11
; data region $3B9E13-$3B9E13 (unused): $FD byte (the driver's call/return command) at $9E13, right after the stream command FE FF $9D75 (jump) that ends the stream before it: the driver reloads the stream pointer on FE FF, so the parser never reaches this byte
    .byte $FD
B1DC_9E14:
    .byte $EA,$03,$D5,$02,$E3,$01,$C1,$01,$C1,$41,$C1,$01,$C1,$01,$01,$41
    .byte $C1,$71,$C1,$41,$C1,$51,$51,$51,$C1,$01,$C1,$91,$C1,$01,$C1,$91
    .byte $C1,$51,$C1,$91,$C1,$21,$C1,$71,$C1,$21,$C1,$71,$C1,$21,$21,$71
    .byte $C1,$71,$C1,$71,$C1,$21,$C1,$41,$C1,$21,$C1,$41,$C1,$21,$21,$21
    .byte $71,$01,$C1,$71,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $C1,$21,$C1,$C1,$21,$41,$41,$41,$C1,$21,$C1,$21,$C1,$21,$C1,$71
    .byte $C1,$01,$01,$01,$C1,$01,$01,$01,$C1,$41,$C1,$41,$41,$51,$51,$21
    .byte $C1,$21,$C1,$21,$21,$51,$C1,$51,$41,$51,$C1,$21,$C1,$21,$C1,$41
    .byte $C1,$21,$C1,$71,$C1,$01,$C1,$01,$C1,$01,$01,$01,$01,$FE,$FF
    .addr B1DC_9E14             ; 9EA3
; data region $3B9EA5-$3B9EA5 (unused): $FD byte (the driver's call/return command) at $9EA5, right after the stream command FE FF $9E14 (jump) that ends the stream before it: the driver reloads the stream pointer on FE FF, so the parser never reaches this byte
    .byte $FD
B1DC_9EA6:
    .byte $00,$04
    .addr B1DC_9EAA             ; 9EA8
B1DC_9EAA:
    .byte $03,$33,$83,$64,$33,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$00
    .byte $FF
B1DC_9EBB:
    .byte $00,$05
    .addr B1DC_9EBF             ; 9EBD
B1DC_9EBF:
    .byte $01,$FB,$EE,$EF,$FE,$02,$01,$EF,$F8,$EF,$F8,$EF,$EC,$EB,$EB,$EB
    .byte $EB,$02,$DB,$CD,$BC,$AB,$9B,$BB,$7B,$6B,$03,$5B,$4B,$3C,$2C,$1B
    .byte $FF
B1DC_9EE0:
    .byte $00,$05
    .addr B1DC_9EE4             ; 9EE2
B1DC_9EE4:
    .byte $02,$8E,$7E,$FF
B1DC_9EE8:
    .byte $00,$04
    .addr B1DC_9EEC             ; 9EEA
B1DC_9EEC:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B1DC_9F00:
    .byte $00,$04
    .addr B1DC_9F04             ; 9F02
B1DC_9F04:
    .byte $08,$B0,$83,$00,$00,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$FF
B1DC_9F17:
    .byte $00,$05
    .addr B1DC_9F1B             ; 9F19
B1DC_9F1B:
    .byte $01,$ED,$EE,$EF,$EF,$03,$FB,$EF,$EC,$FE,$04,$FF
B1DC_9F27:
    .byte $00,$05
    .addr B1DC_9F2B             ; 9F29
B1DC_9F2B:
    .byte $01,$4E,$6E,$9E,$CE,$EE,$EE,$DE,$CE,$BE,$AE,$9E,$8E,$7E,$7E,$6E
    .byte $5E,$4E,$3E,$2E,$2E,$2E,$06,$FF
; data region $3B9F43-$3B9F43 (unused): $FD byte at $9F43 right after the $FF end of the last sound stream in bank 1DC: the driver stops the track on $FF, so the parser never reaches it
    .byte $FD
; data region $3B9F44-$3B9FFF (other): $00 fill at the end of bank 1DC after the last sound stream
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
