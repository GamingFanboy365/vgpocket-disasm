; Sky Fighter -- bank $0AC, file $158000-$159FFF, CPU $8000-$9FFF
; code 3409 bytes, CPU data 1271, graphics 0, untouched 4895
.segment "BANK_0AC"

    .byte $0C
B0AC_8001:
; data region $158001-$1580CC (table): frame pointer table at $8001 (bank 0AC, 102 entries up to the first record), read by DrawObject/DrawSpriteByIndex
    .addr B0AC_80CD             ; 8001
    .addr B0AC_80E9             ; 8003
    .addr B0AC_8105             ; 8005
    .addr B0AC_8121             ; 8007
    .addr B0AC_813D             ; 8009
    .addr B0AC_8159             ; 800B
    .addr B0AC_8175             ; 800D
    .addr B0AC_8191             ; 800F
    .addr B0AC_81AD             ; 8011
    .addr B0AC_81C9             ; 8013
    .addr B0AC_81E5             ; 8015
    .addr B0AC_8201             ; 8017
    .addr B0AC_821D             ; 8019
    .addr B0AC_8235             ; 801B
    .addr B0AC_824D             ; 801D
    .addr B0AC_8269             ; 801F
    .addr B0AC_8285             ; 8021
    .addr B0AC_82A1             ; 8023
    .addr B0AC_82BD             ; 8025
    .addr B0AC_82D9             ; 8027
    .addr B0AC_82F5             ; 8029
    .addr B0AC_8311             ; 802B
    .addr B0AC_832D             ; 802D
    .addr B0AC_8349             ; 802F
    .addr B0AC_8365             ; 8031
    .addr B0AC_8381             ; 8033
    .addr B0AC_839D             ; 8035
    .addr B0AC_83B9             ; 8037
    .addr B0AC_83D5             ; 8039
    .addr B0AC_83F1             ; 803B
    .addr B0AC_840D             ; 803D
    .addr B0AC_8425             ; 803F
    .addr B0AC_843D             ; 8041
    .addr B0AC_8459             ; 8043
    .addr B0AC_8475             ; 8045
    .addr B0AC_8491             ; 8047
    .addr B0AC_84AD             ; 8049
    .addr B0AC_84D9             ; 804B
    .addr B0AC_8505             ; 804D
    .addr B0AC_8531             ; 804F
    .addr B0AC_8565             ; 8051
    .addr B0AC_8581             ; 8053
    .addr B0AC_859D             ; 8055
    .addr B0AC_85B9             ; 8057
    .addr B0AC_85D5             ; 8059
    .addr B0AC_85F1             ; 805B
    .addr B0AC_860D             ; 805D
    .addr B0AC_8629             ; 805F
    .addr B0AC_8645             ; 8061
    .addr B0AC_8661             ; 8063
    .addr B0AC_867D             ; 8065
    .addr B0AC_8699             ; 8067
    .addr B0AC_86B5             ; 8069
    .addr B0AC_86D1             ; 806B
    .addr B0AC_86ED             ; 806D
    .addr B0AC_8709             ; 806F
    .addr B0AC_8725             ; 8071
    .addr B0AC_8741             ; 8073
    .addr B0AC_875D             ; 8075
    .addr B0AC_8779             ; 8077
    .addr B0AC_8795             ; 8079
    .addr B0AC_87B1             ; 807B
    .addr B0AC_87CD             ; 807D
    .addr B0AC_87E9             ; 807F
    .addr B0AC_8805             ; 8081
    .addr B0AC_8821             ; 8083
    .addr B0AC_883D             ; 8085
    .addr B0AC_8859             ; 8087
    .addr B0AC_8875             ; 8089
    .addr B0AC_8891             ; 808B
    .addr B0AC_88AD             ; 808D
    .addr B0AC_88C9             ; 808F
    .addr B0AC_88E5             ; 8091
    .addr B0AC_8901             ; 8093
    .addr B0AC_891D             ; 8095
    .addr B0AC_8935             ; 8097
    .addr B0AC_894D             ; 8099
    .addr B0AC_8965             ; 809B
    .addr B0AC_897D             ; 809D
    .addr B0AC_8995             ; 809F
    .addr B0AC_89AD             ; 80A1
    .addr B0AC_89C5             ; 80A3
    .addr B0AC_89DD             ; 80A5
    .addr B0AC_89F5             ; 80A7
    .addr B0AC_8A0D             ; 80A9
    .addr B0AC_8A29             ; 80AB
    .addr B0AC_8A45             ; 80AD
    .addr B0AC_8A61             ; 80AF
    .addr B0AC_8A7D             ; 80B1
    .addr B0AC_8A95             ; 80B3
    .addr B0AC_8AAD             ; 80B5
    .addr B0AC_8AC5             ; 80B7
    .addr B0AC_8B21             ; 80B9
    .addr B0AC_8B75             ; 80BB
    .addr B0AC_8BD1             ; 80BD
    .addr B0AC_8C25             ; 80BF
    .addr B0AC_8C81             ; 80C1
    .addr B0AC_8CDD             ; 80C3
    .addr B0AC_8D39             ; 80C5
    .addr B0AC_8D95             ; 80C7
    .addr B0AC_8DF1             ; 80C9
    .addr B0AC_8E1D             ; 80CB
B0AC_80CD:
; data region $1580CD-$1580DE (sprite): frame record $80CD (entry 0) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 80CF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1580DF-$1580DF (unused): byte +$12 ($2F, the same in every record of this table) of frame record $80CD (entry 0 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$01,$00,$F8,$00,$03,$00
B0AC_80E9:
; data region $1580E9-$1580FA (sprite): frame record $80E9 (entry 1) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 80EB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1580FB-$1580FB (unused): byte +$12 ($2F, the same in every record of this table) of frame record $80E9 (entry 1 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$05,$00
B0AC_8101:
    .byte $F8
B0AC_8102:
    .byte $00,$07,$00
B0AC_8105:
; data region $158105-$158116 (sprite): frame record $8105 (entry 2) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8107
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158117-$158117 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8105 (entry 2 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$09,$00,$F8,$00,$0B,$00
B0AC_8121:
; data region $158121-$158132 (sprite): frame record $8121 (entry 3) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8123
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158133-$158133 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8121 (entry 3 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$0D,$00,$F8,$00,$0F,$00
B0AC_813D:
; data region $15813D-$15814E (sprite): frame record $813D (entry 4) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 813F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $15814F-$15814F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $813D (entry 4 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$11,$00,$F8,$00,$11,$40
B0AC_8159:
; data region $158159-$15816A (sprite): frame record $8159 (entry 5) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 815B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $15816B-$15816B (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8159 (entry 5 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $15816C-$158174 (sprite): frame record $8159 (entry 5) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$13,$00,$F8,$00,$13,$40
B0AC_8175:
; data region $158175-$158186 (sprite): frame record $8175 (entry 6) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8177
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158187-$158187 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8175 (entry 6 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158188-$158190 (sprite): frame record $8175 (entry 6) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$15,$00,$F8,$00,$15,$00
B0AC_8191:
; data region $158191-$1581A2 (sprite): frame record $8191 (entry 7) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8193
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1581A3-$1581A3 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8191 (entry 7 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $1581A4-$1581AC (sprite): frame record $8191 (entry 7) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$17,$00,$F8,$00,$17,$40
B0AC_81AD:
; data region $1581AD-$1581BE (sprite): frame record $81AD (entry 8) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 81AF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1581BF-$1581BF (unused): byte +$12 ($2F, the same in every record of this table) of frame record $81AD (entry 8 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $1581C0-$1581C8 (sprite): frame record $81AD (entry 8) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$19,$00,$F8,$00,$1B,$00
B0AC_81C9:
; data region $1581C9-$1581DA (sprite): frame record $81C9 (entry 9) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 81CB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1581DB-$1581DB (unused): byte +$12 ($2F, the same in every record of this table) of frame record $81C9 (entry 9 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $1581DC-$1581E4 (sprite): frame record $81C9 (entry 9) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$1D,$00,$F8,$00,$1F,$00
B0AC_81E5:
; data region $1581E5-$1581F6 (sprite): frame record $81E5 (entry 10) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 81E7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1581F7-$1581F7 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $81E5 (entry 10 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $1581F8-$158200 (sprite): frame record $81E5 (entry 10) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$21,$00,$F8,$00,$23,$00
B0AC_8201:
; data region $158201-$158212 (sprite): frame record $8201 (entry 11) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8203
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158213-$158213 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8201 (entry 11 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158214-$15821C (sprite): frame record $8201 (entry 11) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$1F,$40,$F8,$00,$1D,$40
B0AC_821D:
; data region $15821D-$15822E (sprite): frame record $821D (entry 12) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 821F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $15822F-$15822F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $821D (entry 12 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$01,$F8,$FC,$25,$00
B0AC_8235:
; data region $158235-$158246 (sprite): frame record $8235 (entry 13) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8237
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $158247-$158247 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8235 (entry 13 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$01,$F8,$FC,$27,$00
B0AC_824D:
; data region $15824D-$15825E (sprite): frame record $824D (entry 14) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 824F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $15825F-$15825F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $824D (entry 14 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158260-$158268 (sprite): frame record $824D (entry 14) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$29,$00,$F8,$00,$2B,$00
B0AC_8269:
; data region $158269-$15827A (sprite): frame record $8269 (entry 15) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 826B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $15827B-$15827B (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8269 (entry 15 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $15827C-$158284 (sprite): frame record $8269 (entry 15) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$2D,$00,$F8,$00,$2F,$00
B0AC_8285:
; data region $158285-$158296 (sprite): frame record $8285 (entry 16) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8287
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158297-$158297 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8285 (entry 16 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158298-$1582A0 (sprite): frame record $8285 (entry 16) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$31,$00,$F8,$00,$33,$00
B0AC_82A1:
; data region $1582A1-$1582B2 (sprite): frame record $82A1 (entry 17) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 82A3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1582B3-$1582B3 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $82A1 (entry 17 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $1582B4-$1582BC (sprite): frame record $82A1 (entry 17) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$35,$00,$F8,$00,$37,$00
B0AC_82BD:
; data region $1582BD-$1582CE (sprite): frame record $82BD (entry 18) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 82BF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1582CF-$1582CF (unused): byte +$12 ($2F, the same in every record of this table) of frame record $82BD (entry 18 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $1582D0-$1582D8 (sprite): frame record $82BD (entry 18) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$39,$00,$F8,$00,$3B,$00
B0AC_82D9:
; data region $1582D9-$1582EA (sprite): frame record $82D9 (entry 19) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 82DB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1582EB-$1582EB (unused): byte +$12 ($2F, the same in every record of this table) of frame record $82D9 (entry 19 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $1582EC-$1582F4 (sprite): frame record $82D9 (entry 19) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$37,$40,$F8,$00,$3D,$00
B0AC_82F5:
; data region $1582F5-$158306 (sprite): frame record $82F5 (entry 20) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 82F7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$2F
; data region $158308-$158310 (sprite): frame record $82F5 (entry 20) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$33,$40,$F8,$00,$31,$40
B0AC_8311:
; data region $158311-$158322 (sprite): frame record $8311 (entry 21) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8313
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158323-$158323 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8311 (entry 21 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158324-$15832C (sprite): frame record $8311 (entry 21) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$37,$C0,$F8,$00,$35,$C0
B0AC_832D:
; data region $15832D-$15833E (sprite): frame record $832D (entry 22) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 832F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $15833F-$15833F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $832D (entry 22 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158340-$158348 (sprite): frame record $832D (entry 22) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$3B,$C0,$F8,$00,$39,$C0
B0AC_8349:
; data region $158349-$15835A (sprite): frame record $8349 (entry 23) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 834B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $15835B-$15835B (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8349 (entry 23 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $15835C-$158364 (sprite): frame record $8349 (entry 23) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$3D,$C0,$F8,$00,$37,$80
B0AC_8365:
; data region $158365-$158376 (sprite): frame record $8365 (entry 24) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8367
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158377-$158377 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8365 (entry 24 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158378-$158380 (sprite): frame record $8365 (entry 24) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$3F,$00,$F8,$00,$01,$04
B0AC_8381:
; data region $158381-$158392 (sprite): frame record $8381 (entry 25) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8383
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158393-$158393 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8381 (entry 25 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158394-$15839C (sprite): frame record $8381 (entry 25) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$03,$04,$F8,$00,$05,$04
B0AC_839D:
; data region $15839D-$1583AE (sprite): frame record $839D (entry 26) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 839F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1583AF-$1583AF (unused): byte +$12 ($2F, the same in every record of this table) of frame record $839D (entry 26 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$07,$04,$F8,$00,$09,$04
B0AC_83B9:
; data region $1583B9-$1583CA (sprite): frame record $83B9 (entry 27) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 83BB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1583CB-$1583CB (unused): byte +$12 ($2F, the same in every record of this table) of frame record $83B9 (entry 27 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$0B,$04,$F8,$00,$0D,$04
B0AC_83D5:
; data region $1583D5-$1583E6 (sprite): frame record $83D5 (entry 28) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 83D7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1583E7-$1583E7 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $83D5 (entry 28 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$0F,$04,$F8,$00,$11,$04
B0AC_83F1:
; data region $1583F1-$158402 (sprite): frame record $83F1 (entry 29) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 83F3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$2F,$02
    .byte $F8,$F8,$13,$04,$F8,$00,$15,$04
B0AC_840D:
; data region $15840D-$15841E (sprite): frame record $840D (entry 30) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 840F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $15841F-$15841F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $840D (entry 30 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158420-$158424 (sprite): frame record $840D (entry 30) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$17,$04
B0AC_8425:
; data region $158425-$158436 (sprite): frame record $8425 (entry 31) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8427
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $158437-$158437 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8425 (entry 31 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158438-$15843C (sprite): frame record $8425 (entry 31) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$19,$04
B0AC_843D:
; data region $15843D-$15844E (sprite): frame record $843D (entry 32) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 843F
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $15844F-$15844F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $843D (entry 32 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F0,$F0,$1B,$04,$F0,$F8,$1D,$04
B0AC_8459:
; data region $158459-$15846A (sprite): frame record $8459 (entry 33) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 845B
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $15846B-$15846B (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8459 (entry 33 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F0,$F0,$1F,$04,$F0,$F8,$21,$04
B0AC_8475:
; data region $158475-$158486 (sprite): frame record $8475 (entry 34) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8477
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $158487-$158487 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8475 (entry 34 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$00,$00,$1B,$04,$00,$08,$1D,$04
B0AC_8491:
; data region $158491-$1584A2 (sprite): frame record $8491 (entry 35) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8493
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $1584A3-$1584A3 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8491 (entry 35 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$00,$00,$1F,$04,$00,$08,$21,$04
B0AC_84AD:
; data region $1584AD-$1584BE (sprite): frame record $84AD (entry 36) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 84AF
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18
; data region $1584BF-$1584BF (unused): byte +$12 ($2F, the same in every record of this table) of frame record $84AD (entry 36 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$06,$F8,$E8,$23,$04,$F8,$F0,$25,$04,$F8,$F8,$27,$04,$F8,$00
    .byte $29,$04,$F8,$08,$2B,$04,$F8,$10,$2D,$04
B0AC_84D9:
; data region $1584D9-$1584EA (sprite): frame record $84D9 (entry 37) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 84DB
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $1584EB-$1584EB (unused): byte +$12 ($2F, the same in every record of this table) of frame record $84D9 (entry 37 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $1584EC-$158504 (sprite): frame record $84D9 (entry 37) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$F0,$F4,$2F,$04,$F0,$FC,$31,$04,$F0,$04,$33,$04,$00,$F4,$35
    .byte $04,$00,$FC,$37,$04,$00,$04,$39,$04
B0AC_8505:
; data region $158505-$158516 (sprite): frame record $8505 (entry 38) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8507
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $158517-$158517 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8505 (entry 38 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158518-$158530 (sprite): frame record $8505 (entry 38) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$F0,$F4,$2F,$04,$F0,$FC,$3B,$04,$F0,$04,$33,$04,$00,$F4,$35
    .byte $04,$00,$FC,$37,$04,$00,$04,$39,$04
B0AC_8531:
; data region $158531-$158542 (sprite): frame record $8531 (entry 39) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8533
    .byte $00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20
; data region $158543-$158543 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8531 (entry 39 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158544-$158564 (sprite): frame record $8531 (entry 39) +$13 count 8 and 8 sprite entries, read by DrawSpriteRecord
    .byte $08,$F8,$E0,$3D,$04,$F8,$E8,$3F,$04,$F8,$F0,$01,$08,$F8,$F8,$03
    .byte $08,$F8,$00,$05,$08,$F8,$08,$07,$08,$F8,$10,$09,$08,$F8,$18,$0B
    .byte $08
B0AC_8565:
; data region $158565-$158576 (sprite): frame record $8565 (entry 40) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8567
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158577-$158577 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8565 (entry 40 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158578-$158580 (sprite): frame record $8565 (entry 40) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0D,$08,$F8,$00,$0F,$08
B0AC_8581:
; data region $158581-$158592 (sprite): frame record $8581 (entry 41) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8583
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158593-$158593 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8581 (entry 41 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$11,$08,$F8,$00,$13,$08
B0AC_859D:
; data region $15859D-$1585AE (sprite): frame record $859D (entry 42) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 859F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1585AF-$1585AF (unused): byte +$12 ($2F, the same in every record of this table) of frame record $859D (entry 42 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $1585B0-$1585B8 (sprite): frame record $859D (entry 42) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$15,$08,$F8,$00,$17,$08
B0AC_85B9:
; data region $1585B9-$1585CA (sprite): frame record $85B9 (entry 43) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 85BB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1585CB-$1585CB (unused): byte +$12 ($2F, the same in every record of this table) of frame record $85B9 (entry 43 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $1585CC-$1585D4 (sprite): frame record $85B9 (entry 43) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$19,$08,$F8,$00,$1B,$08
B0AC_85D5:
; data region $1585D5-$1585E6 (sprite): frame record $85D5 (entry 44) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 85D7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1585E7-$1585E7 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $85D5 (entry 44 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $1585E8-$1585F0 (sprite): frame record $85D5 (entry 44) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$1D,$08,$F8,$00,$1F,$08
B0AC_85F1:
; data region $1585F1-$158602 (sprite): frame record $85F1 (entry 45) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 85F3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$2F
; data region $158604-$15860C (sprite): frame record $85F1 (entry 45) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$21,$08,$F8,$00,$23,$08
B0AC_860D:
; data region $15860D-$15861E (sprite): frame record $860D (entry 46) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 860F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $15861F-$15861F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $860D (entry 46 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158620-$158628 (sprite): frame record $860D (entry 46) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$25,$08,$F8,$00,$27,$08
B0AC_8629:
; data region $158629-$15863A (sprite): frame record $8629 (entry 47) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 862B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $15863B-$15863B (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8629 (entry 47 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $15863C-$158644 (sprite): frame record $8629 (entry 47) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$29,$08,$F8,$00,$2B,$08
B0AC_8645:
; data region $158645-$158656 (sprite): frame record $8645 (entry 48) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8647
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158657-$158657 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8645 (entry 48 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158658-$158660 (sprite): frame record $8645 (entry 48) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$2D,$08,$F8,$00,$2F,$08
B0AC_8661:
; data region $158661-$158672 (sprite): frame record $8661 (entry 49) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8663
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158673-$158673 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8661 (entry 49 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158674-$15867C (sprite): frame record $8661 (entry 49) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$1D,$88,$F8,$00,$1F,$88
B0AC_867D:
; data region $15867D-$15868E (sprite): frame record $867D (entry 50) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 867F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $15868F-$15868F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $867D (entry 50 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158690-$158698 (sprite): frame record $867D (entry 50) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$19,$88,$F8,$00,$1B,$88
B0AC_8699:
; data region $158699-$1586AA (sprite): frame record $8699 (entry 51) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 869B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1586AB-$1586AB (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8699 (entry 51 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $1586AC-$1586B4 (sprite): frame record $8699 (entry 51) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$17,$C8,$F8,$00,$15,$C8
B0AC_86B5:
; data region $1586B5-$1586C6 (sprite): frame record $86B5 (entry 52) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 86B7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1586C7-$1586C7 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $86B5 (entry 52 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $1586C8-$1586D0 (sprite): frame record $86B5 (entry 52) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$31,$08,$F8,$00,$33,$08
B0AC_86D1:
; data region $1586D1-$1586E2 (sprite): frame record $86D1 (entry 53) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 86D3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1586E3-$1586E3 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $86D1 (entry 53 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $1586E4-$1586EC (sprite): frame record $86D1 (entry 53) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$35,$08,$F8,$00,$37,$08
B0AC_86ED:
; data region $1586ED-$1586FE (sprite): frame record $86ED (entry 54) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 86EF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1586FF-$1586FF (unused): byte +$12 ($2F, the same in every record of this table) of frame record $86ED (entry 54 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$39,$08,$F8,$00,$3B,$08
B0AC_8709:
; data region $158709-$15871A (sprite): frame record $8709 (entry 55) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 870B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $15871B-$15871B (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8709 (entry 55 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $15871C-$158724 (sprite): frame record $8709 (entry 55) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$3D,$08,$F8,$00,$3F,$08
B0AC_8725:
; data region $158725-$158736 (sprite): frame record $8725 (entry 56) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8727
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158737-$158737 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8725 (entry 56 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158738-$158740 (sprite): frame record $8725 (entry 56) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$21,$00,$F8,$00,$23,$00
B0AC_8741:
; data region $158741-$158752 (sprite): frame record $8741 (entry 57) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8743
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158753-$158753 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8741 (entry 57 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158754-$15875C (sprite): frame record $8741 (entry 57) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$3F,$48,$F8,$00,$3D,$48
B0AC_875D:
; data region $15875D-$15876E (sprite): frame record $875D (entry 58) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 875F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $15876F-$15876F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $875D (entry 58 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$01,$0C,$F8,$00,$03,$0C
B0AC_8779:
; data region $158779-$15878A (sprite): frame record $8779 (entry 59) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 877B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $15878B-$15878B (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8779 (entry 59 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$05,$0C,$F8,$00,$07,$0C
B0AC_8795:
; data region $158795-$1587A6 (sprite): frame record $8795 (entry 60) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8797
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1587A7-$1587A7 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8795 (entry 60 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$09,$0C,$F8,$00,$0B,$0C
B0AC_87B1:
; data region $1587B1-$1587C2 (sprite): frame record $87B1 (entry 61) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 87B3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1587C3-$1587C3 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $87B1 (entry 61 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$07,$4C,$F8,$00,$0D,$0C
B0AC_87CD:
; data region $1587CD-$1587DE (sprite): frame record $87CD (entry 62) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 87CF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1587DF-$1587DF (unused): byte +$12 ($2F, the same in every record of this table) of frame record $87CD (entry 62 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$03,$4C,$F8,$00,$01,$4C
B0AC_87E9:
; data region $1587E9-$1587FA (sprite): frame record $87E9 (entry 63) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 87EB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1587FB-$1587FB (unused): byte +$12 ($2F, the same in every record of this table) of frame record $87E9 (entry 63 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$07,$CC,$F8,$00,$05,$CC
B0AC_8805:
; data region $158805-$158816 (sprite): frame record $8805 (entry 64) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8807
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158817-$158817 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8805 (entry 64 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$0B,$CC,$F8,$00,$09,$CC
B0AC_8821:
; data region $158821-$158832 (sprite): frame record $8821 (entry 65) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8823
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158833-$158833 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8821 (entry 65 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$0D,$CC,$F8,$00,$07,$8C
B0AC_883D:
; data region $15883D-$15884E (sprite): frame record $883D (entry 66) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 883F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $15884F-$15884F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $883D (entry 66 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$0F,$0C,$F8,$00,$11,$0C
B0AC_8859:
; data region $158859-$15886A (sprite): frame record $8859 (entry 67) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 885B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $15886B-$15886B (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8859 (entry 67 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$13,$0C,$F8,$00,$15,$0C
B0AC_8875:
; data region $158875-$158886 (sprite): frame record $8875 (entry 68) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8877
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158887-$158887 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8875 (entry 68 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$17,$0C,$F8,$00,$19,$0C
B0AC_8891:
; data region $158891-$1588A2 (sprite): frame record $8891 (entry 69) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8893
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1588A3-$1588A3 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8891 (entry 69 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$1B,$0C,$F8,$00,$1D,$0C
B0AC_88AD:
; data region $1588AD-$1588BE (sprite): frame record $88AD (entry 70) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 88AF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1588BF-$1588BF (unused): byte +$12 ($2F, the same in every record of this table) of frame record $88AD (entry 70 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$1F,$0C,$F8,$00,$21,$0C
B0AC_88C9:
; data region $1588C9-$1588DA (sprite): frame record $88C9 (entry 71) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 88CB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1588DB-$1588DB (unused): byte +$12 ($2F, the same in every record of this table) of frame record $88C9 (entry 71 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$23,$0C,$F8,$00,$25,$0C
B0AC_88E5:
; data region $1588E5-$1588F6 (sprite): frame record $88E5 (entry 72) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 88E7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1588F7-$1588F7 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $88E5 (entry 72 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$23,$0C,$F8,$00,$25,$0C
B0AC_8901:
; data region $158901-$158912 (sprite): frame record $8901 (entry 73) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8903
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158913-$158913 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8901 (entry 73 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158914-$15891C (sprite): frame record $8901 (entry 73) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0F,$0C,$F8,$00,$11,$0C
B0AC_891D:
; data region $15891D-$15892E (sprite): frame record $891D (entry 74) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 891F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $15892F-$15892F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $891D (entry 74 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$01,$F8,$FC,$27,$0C
B0AC_8935:
; data region $158935-$158946 (sprite): frame record $8935 (entry 75) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8937
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $158947-$158947 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8935 (entry 75 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$01,$F8,$FC,$29,$0C
B0AC_894D:
; data region $15894D-$15895E (sprite): frame record $894D (entry 76) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 894F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $15895F-$15895F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $894D (entry 76 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$01,$F8,$FC,$2B,$0C
B0AC_8965:
; data region $158965-$158976 (sprite): frame record $8965 (entry 77) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8967
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $158977-$158977 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8965 (entry 77 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$01,$F8,$FC,$2D,$0C
B0AC_897D:
; data region $15897D-$15898E (sprite): frame record $897D (entry 78) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 897F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $15898F-$15898F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $897D (entry 78 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$01,$F8,$FC,$2F,$0C
B0AC_8995:
; data region $158995-$1589A6 (sprite): frame record $8995 (entry 79) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8997
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1589A7-$1589A7 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8995 (entry 79 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$01,$F8,$FC,$31,$0C
B0AC_89AD:
; data region $1589AD-$1589BE (sprite): frame record $89AD (entry 80) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 89AF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1589BF-$1589BF (unused): byte +$12 ($2F, the same in every record of this table) of frame record $89AD (entry 80 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$01,$F8,$FC,$33,$0C
B0AC_89C5:
; data region $1589C5-$1589D6 (sprite): frame record $89C5 (entry 81) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 89C7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1589D7-$1589D7 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $89C5 (entry 81 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$01,$F8,$FC,$35,$0C
B0AC_89DD:
; data region $1589DD-$1589EE (sprite): frame record $89DD (entry 82) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 89DF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1589EF-$1589EF (unused): byte +$12 ($2F, the same in every record of this table) of frame record $89DD (entry 82 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$01,$F8,$FC,$37,$0C
B0AC_89F5:
; data region $1589F5-$158A06 (sprite): frame record $89F5 (entry 83) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 89F7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$2F,$01
    .byte $F8,$FC,$39,$0C
B0AC_8A0D:
; data region $158A0D-$158A1E (sprite): frame record $8A0D (entry 84) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8A0F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$2F,$02
    .byte $F8,$F8,$3B,$0C,$F8,$00,$3D,$0C
B0AC_8A29:
; data region $158A29-$158A3A (sprite): frame record $8A29 (entry 85) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8A2B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158A3B-$158A3B (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8A29 (entry 85 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$3F,$0C,$F8,$00,$01,$10
B0AC_8A45:
; data region $158A45-$158A56 (sprite): frame record $8A45 (entry 86) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8A47
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158A57-$158A57 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8A45 (entry 86 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$03,$10,$F8,$00,$05,$10
B0AC_8A61:
; data region $158A61-$158A72 (sprite): frame record $8A61 (entry 87) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8A63
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $158A73-$158A73 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8A61 (entry 87 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$02,$F8,$F8,$07,$10,$F8,$00,$09,$10
B0AC_8A7D:
; data region $158A7D-$158A8E (sprite): frame record $8A7D (entry 88) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8A7F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $158A8F-$158A8F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8A7D (entry 88 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158A90-$158A94 (sprite): frame record $8A7D (entry 88) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$0B,$10
B0AC_8A95:
; data region $158A95-$158AA6 (sprite): frame record $8A95 (entry 89) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8A97
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $158AA7-$158AA7 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8A95 (entry 89 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158AA8-$158AAC (sprite): frame record $8A95 (entry 89) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$0D,$10
B0AC_8AAD:
; data region $158AAD-$158ABE (sprite): frame record $8AAD (entry 90) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8AAF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $158ABF-$158ABF (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8AAD (entry 90 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158AC0-$158AC4 (sprite): frame record $8AAD (entry 90) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$0F,$10
B0AC_8AC5:
; data region $158AC5-$158AD6 (sprite): frame record $8AC5 (entry 91) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8AC7
    .byte $00,$00,$00,$00,$00,$00,$18,$18,$18,$18,$18,$18,$18,$18
; data region $158AD7-$158AD7 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8AC5 (entry 91 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158AD8-$158B20 (sprite): frame record $8AC5 (entry 91) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$E8,$E8,$11,$10,$E8,$F0,$13,$10,$E8,$F8,$15,$10,$E8,$00,$17
    .byte $10,$E8,$08,$19,$10,$E8,$10,$1B,$10,$F8,$E8,$1D,$10,$F8,$F0,$1F
    .byte $10,$F8,$F8,$21,$10,$F8,$00,$23,$10,$F8,$08,$25,$10,$F8,$10,$27
    .byte $10,$08,$E8,$29,$10,$08,$F0,$2B,$10,$08,$F8,$2D,$10,$08,$00,$2F
    .byte $10,$08,$08,$31,$10,$08,$10,$33,$10
B0AC_8B21:
; data region $158B21-$158B32 (sprite): frame record $8B21 (entry 92) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8B23
    .byte $00,$00,$00,$00,$00,$00,$18,$18,$18,$18,$18,$18,$18,$18
; data region $158B33-$158B33 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8B21 (entry 92 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158B34-$158B74 (sprite): frame record $8B21 (entry 92) +$13 count 16 and 16 sprite entries, read by DrawSpriteRecord
    .byte $10,$E8,$F0,$35,$10,$E8,$F8,$37,$10,$E8,$00,$39,$10,$E8,$08,$35
    .byte $50,$F8,$E8,$3B,$10,$F8,$F0,$3D,$10,$F8,$F8,$3F,$10,$F8,$00,$01
    .byte $14,$F8,$08,$03,$14,$F8,$10,$05,$14,$08,$E8,$07,$14,$08,$F0,$09
    .byte $14,$08,$F8,$0B,$14,$08,$00,$0D,$14,$08,$08,$0F,$14,$08,$10,$11
    .byte $14
B0AC_8B75:
; data region $158B75-$158B86 (sprite): frame record $8B75 (entry 93) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8B77
    .byte $00,$00,$00,$00,$00,$00,$18,$18,$18,$18,$18,$18,$18,$18
; data region $158B87-$158B87 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8B75 (entry 93 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158B88-$158BD0 (sprite): frame record $8B75 (entry 93) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$E8,$E8,$13,$14,$E8,$F0,$15,$14,$E8,$F8,$17,$14,$E8,$00,$19
    .byte $14,$E8,$08,$1B,$14,$E8,$10,$1D,$14,$F8,$E8,$1F,$14,$F8,$F0,$21
    .byte $14,$F8,$F8,$23,$14,$F8,$00,$25,$14,$F8,$08,$27,$14,$F8,$10,$29
    .byte $14,$08,$E8,$2B,$14,$08,$F0,$2D,$14,$08,$F8,$2F,$14,$08,$00,$31
    .byte $14,$08,$08,$2D,$54,$08,$10,$2B,$54
B0AC_8BD1:
; data region $158BD1-$158BE2 (sprite): frame record $8BD1 (entry 94) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8BD3
    .byte $00,$00,$00,$00,$00,$00,$18,$18,$18,$18,$18,$18,$18,$18
; data region $158BE3-$158BE3 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8BD1 (entry 94 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158BE4-$158C24 (sprite): frame record $8BD1 (entry 94) +$13 count 16 and 16 sprite entries, read by DrawSpriteRecord
    .byte $10,$E8,$E8,$33,$14,$E8,$F0,$35,$14,$E8,$F8,$37,$14,$E8,$00,$39
    .byte $14,$E8,$08,$3B,$14,$E8,$10,$3D,$14,$F8,$E8,$3F,$14,$F8,$F0,$01
    .byte $18,$F8,$F8,$03,$18,$F8,$00,$05,$18,$F8,$08,$07,$18,$F8,$10,$09
    .byte $18,$08,$F0,$0B,$18,$08,$F8,$0D,$18,$08,$00,$0F,$18,$08,$08,$11
    .byte $18
B0AC_8C25:
; data region $158C25-$158C36 (sprite): frame record $8C25 (entry 95) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8C27
    .byte $00,$00,$00,$00,$00,$00,$18,$18,$18,$18,$18,$18,$18,$18
; data region $158C37-$158C37 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8C25 (entry 95 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158C38-$158C80 (sprite): frame record $8C25 (entry 95) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$E8,$E8,$13,$18,$E8,$F0,$15,$18,$E8,$F8,$17,$18,$E8,$00,$19
    .byte $18,$E8,$08,$1B,$18,$E8,$10,$1D,$18,$F8,$E8,$1F,$18,$F8,$F0,$21
    .byte $18,$F8,$F8,$23,$18,$F8,$00,$25,$18,$F8,$08,$27,$18,$F8,$10,$29
    .byte $18,$08,$E8,$2B,$18,$08,$F0,$2D,$18,$08,$F8,$2F,$18,$08,$00,$31
    .byte $18,$08,$08,$33,$18,$08,$10,$35,$18
B0AC_8C81:
; data region $158C81-$158C92 (sprite): frame record $8C81 (entry 96) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8C83
    .byte $00,$00,$00,$00,$00,$00,$18,$18,$18,$18,$18,$18,$18,$18
; data region $158C93-$158C93 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8C81 (entry 96 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158C94-$158CDC (sprite): frame record $8C81 (entry 96) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$E8,$E8,$37,$18,$E8,$F0,$39,$18,$E8,$F8,$3B,$18,$E8,$00,$3D
    .byte $18,$E8,$08,$3F,$18,$E8,$10,$01,$1C,$F8,$E8,$03,$1C,$F8,$F0,$05
    .byte $1C,$F8,$F8,$07,$1C,$F8,$00,$09,$1C,$F8,$08,$0B,$1C,$F8,$10,$0D
    .byte $1C,$08,$E8,$0F,$1C,$08,$F0,$11,$1C,$08,$F8,$13,$1C,$08,$00,$15
    .byte $1C,$08,$08,$17,$1C,$08,$10,$19,$1C
B0AC_8CDD:
; data region $158CDD-$158CEE (sprite): frame record $8CDD (entry 97) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8CDF
    .byte $00,$00,$00,$00,$00,$00,$18,$18,$18,$18,$18,$18,$18,$18
; data region $158CEF-$158CEF (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8CDD (entry 97 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158CF0-$158D38 (sprite): frame record $8CDD (entry 97) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$E8,$E8,$1B,$1C,$E8,$F0,$1D,$1C,$E8,$F8,$1F,$1C,$E8,$00,$21
    .byte $1C,$E8,$08,$23,$1C,$E8,$10,$25,$1C,$F8,$E8,$27,$1C,$F8,$F0,$29
    .byte $1C,$F8,$F8,$2B,$1C,$F8,$00,$2D,$1C,$F8,$08,$2F,$1C,$F8,$10,$31
    .byte $1C,$08,$E8,$33,$1C,$08,$F0,$35,$1C,$08,$F8,$37,$1C,$08,$00,$39
    .byte $1C,$08,$08,$3B,$1C,$08,$10,$3D,$1C
B0AC_8D39:
; data region $158D39-$158D4A (sprite): frame record $8D39 (entry 98) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8D3B
    .byte $00,$00,$00,$00,$00,$00,$18,$18,$18,$18,$18,$18,$18,$18
; data region $158D4B-$158D4B (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8D39 (entry 98 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158D4C-$158D94 (sprite): frame record $8D39 (entry 98) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$E8,$E8,$3F,$1C,$E8,$F0,$41,$00,$E8,$F8,$43,$00,$E8,$00,$45
    .byte $00,$E8,$08,$47,$00,$E8,$10,$49,$00,$F8,$E8,$4B,$00,$F8,$F0,$4D
    .byte $00,$F8,$F8,$4F,$00,$F8,$00,$51,$00,$F8,$08,$53,$00,$F8,$10,$55
    .byte $00,$08,$E8,$57,$00,$08,$F0,$59,$00,$08,$F8,$5B,$00,$08,$00,$5D
    .byte $00,$08,$08,$5F,$00,$08,$10,$61,$00
B0AC_8D95:
; data region $158D95-$158DA6 (sprite): frame record $8D95 (entry 99) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8D97
    .byte $00,$00,$00,$00,$00,$00,$18,$18,$18,$18,$18,$18,$18,$18
; data region $158DA7-$158DA7 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8D95 (entry 99 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F
; data region $158DA8-$158DF0 (sprite): frame record $8D95 (entry 99) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$E8,$E8,$63,$00,$E8,$F0,$65,$00,$E8,$F8,$67,$00,$E8,$00,$69
    .byte $00,$E8,$08,$6B,$00,$E8,$10,$6D,$00,$F8,$E8,$6F,$00,$F8,$F0,$71
    .byte $00,$F8,$F8,$73,$00,$F8,$00,$75,$00,$F8,$08,$77,$00,$F8,$10,$79
    .byte $00,$08,$E8,$7B,$00,$08,$F0,$7D,$00,$08,$F8,$7F,$00,$08,$00,$41
    .byte $04,$08,$08,$43,$04,$08,$10,$45,$04
B0AC_8DF1:
; data region $158DF1-$158E02 (sprite): frame record $8DF1 (entry 100) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8DF3
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18
; data region $158E03-$158E03 (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8DF1 (entry 100 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$06,$F8,$E8,$47,$04,$F8,$F0,$49,$04,$F8,$F8,$4B,$04,$F8,$00
    .byte $4D,$04,$F8,$08,$4F,$04,$F8,$10,$51,$04
B0AC_8E1D:
; data region $158E1D-$158E2E (sprite): frame record $8E1D (entry 101) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0AC_8E49             ; 8E1F
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18
; data region $158E2F-$158E2F (unused): byte +$12 ($2F, the same in every record of this table) of frame record $8E1D (entry 101 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($F970 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $2F,$06,$F8,$E8,$53,$04,$F8,$F0,$55,$04,$F8,$F8,$57,$04,$F8,$00
    .byte $59,$04,$F8,$08,$5B,$04,$F8,$10,$5D,$04
B0AC_8E49:
    .byte $01,$3A,$0A,$14,$16,$07,$27,$21,$0E,$11,$18,$28,$20,$00,$10,$2D
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
StopAllChannels:
; clears the sound number of the six channels ($0507-$050C) and $056A, then falls into SilenceApu
    LDA #$00                    ; 8E89
    STX SndPtr                  ; 8E8B
    TAX                         ; 8E8D
B0AC_8E8E:
    STA SndChanSound,X          ; 8E8E
    INX                         ; 8E91
    CPX #$06                    ; 8E92
    BCC B0AC_8E8E               ; 8E94
    STA SndFrameDivider         ; 8E96
    LDX SndPtr                  ; 8E99
SilenceApu:
; $4015 = $0B then $0F, triangle linear 0, square 1/2 and noise volume $30, both sweeps $7F
    LDA #$0B                    ; 8E9B
    STA SND_CHN                 ; 8E9D
    LDA #$00                    ; 8EA0
    STA TRI_LINEAR              ; 8EA2
    LDA #$0F                    ; 8EA5
    STA SND_CHN                 ; 8EA7
    LDA #$30                    ; 8EAA
    STA SQ1_VOL                 ; 8EAC
    JSR DelayAfterApuWrite      ; 8EAF
    STA SQ2_VOL                 ; 8EB2
    JSR DelayAfterApuWrite      ; 8EB5
    STA NOISE_VOL               ; 8EB8
    JSR DelayAfterApuWrite      ; 8EBB
    LDA #$7F                    ; 8EBE
    JSR DelayAfterApuWrite      ; 8EC0
    STA SQ1_SWEEP               ; 8EC3
    JSR DelayAfterApuWrite      ; 8EC6
    STA SQ2_SWEEP               ; 8EC9
    RTS                         ; 8ECC
StartSound:
; A = sound number ($055E); numbers $28 and up stop all channels first; header from the table at $9F54 sets each listed channel's data pointer $0525/$052B if its priority allows
    STA SndCurSound             ; 8ECD
    CMP #$37                    ; 8ED0
    BCC B0AC_8ED7               ; 8ED2
    JMP PlayDmcSample           ; 8ED4
B0AC_8ED7:
    CMP #$28                    ; 8ED7
    BCC B0AC_8EDE               ; 8ED9
    JSR StopAllChannels         ; 8EDB
B0AC_8EDE:
    JMP B0AC_8EE1               ; 8EDE
B0AC_8EE1:
    STX SndScratch              ; 8EE1
    STY SndScratch+1            ; 8EE3
    LDA SndCurSound             ; 8EE5
    ASL A                       ; 8EE8
    TAY                         ; 8EE9
    LDA B0AC_9F54,Y             ; 8EEA
    STA SndHeaderPtr            ; 8EED
    INY                         ; 8EEF
    LDA B0AC_9F54,Y             ; 8EF0
    STA SndHeaderPtr+1          ; 8EF3
    LDY #$00                    ; 8EF5
    LDA (SndHeaderPtr),Y        ; 8EF7
    STA SndTrackCount           ; 8EF9
B0AC_8EFB:
    INY                         ; 8EFB
    LDA (SndHeaderPtr),Y        ; 8EFC
    TAX                         ; 8EFE
    LDA SndCurSound             ; 8EFF
    CMP SndChanSound,X          ; 8F02
    BCS B0AC_8F0C               ; 8F05
    INY                         ; 8F07
    INY                         ; 8F08
    JMP B0AC_8F72               ; 8F09
B0AC_8F0C:
    INY                         ; 8F0C
    LDA (SndHeaderPtr),Y        ; 8F0D
    STA SndStreamLo,X           ; 8F0F
    STA SndTrackPtr             ; 8F12
    INY                         ; 8F14
    LDA (SndHeaderPtr),Y        ; 8F15
    STA SndStreamHi,X           ; 8F17
    STA SndTrackPtr+1           ; 8F1A
    LDA #$00                    ; 8F1C
    STA SndLoopCount,X          ; 8F1E
    LDA #$01                    ; 8F21
    STA SndNoteTimer,X          ; 8F23
    CPX #$03                    ; 8F26
    BEQ B0AC_8F56               ; 8F28
    LDA #$F8                    ; 8F2A
    STA SndPeriodHiLast,X       ; 8F2C
    CPX #$05                    ; 8F2F
    BEQ B0AC_8F56               ; 8F31
    LDA #$00                    ; 8F33
    STA SndChanMode,X           ; 8F35
    STA SndVolumeLimit,X        ; 8F38
    STA SndPeriodOffset,X       ; 8F3B
    CPX #$04                    ; 8F3E
    BEQ B0AC_8F56               ; 8F40
    STA SndTranspose,X          ; 8F42
    CPX #$02                    ; 8F45
    BEQ B0AC_8F56               ; 8F47
    STA SndAltDuty,X            ; 8F49
    LDA #$01                    ; 8F4C
    STA SndPitchEnvDelay,X      ; 8F4E
    LDA #$80                    ; 8F51
    STA SndEchoMode,X           ; 8F53
B0AC_8F56:
    STY SndPtr                  ; 8F56
    LDY #$00                    ; 8F58
    LDA (SndTrackPtr),Y         ; 8F5A
    INY                         ; 8F5C
    CMP #$10                    ; 8F5D
    BCC B0AC_8F66               ; 8F5F
    CPX #$04                    ; 8F61
    BEQ B0AC_8F66               ; 8F63
    DEY                         ; 8F65
B0AC_8F66:
    TYA                         ; 8F66
    STA SndChanFlags,X          ; 8F67
    LDY SndPtr                  ; 8F6A
    LDA SndCurSound             ; 8F6C
    STA SndChanSound,X          ; 8F6F
B0AC_8F72:
    DEC SndTrackCount           ; 8F72
    BMI B0AC_8F79               ; 8F74
    JMP B0AC_8EFB               ; 8F76
B0AC_8F79:
    LDX SndScratch              ; 8F79
    LDY SndScratch+1            ; 8F7B
    RTS                         ; 8F7D
; data region $158F7E-$158F7E (unused): bank 0AC $8F7E: first byte (STA opcode) of the sound driver's mute routine at $8F7E (STA $055D / CMP #$00 / BEQ $8F88 / JMP $8E9B / LDA $050B / BNE $8F99 / LDA $0507 / BEQ $8F99 / LDX #$00 / LDY #$00 / JSR $8FA4 / RTS; the rest is noted at $8F7F); its only caller is the JSR $8F7E at $8FE8 in the sound driver's frame-divider entry $8FCA (LDA $056A / BEQ / INC ... RTS, then at $8FE0 the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 0A0-0AF gives $8FCA or $8FE0 (the live driver enters at $8FEB, the instruction after that JSR), and none gives an address inside the routine (not counted: the byte pair at 0AB:$8A6C: in another bank mapped at the same address range, so it cannot point into this bank); the read flag in the log is only the discarded read after the RTS at $8F7D
    .byte $8D
; data region $158F7F-$158F99 (unused): never-run code inside a routine whose bytes before $8F7F are identified: (operand of STA $055D), CMP #$00, BEQ $8F88, JMP $8E9B, LDA $050B, BNE $8F99, LDA $0507, BEQ $8F99, LDX #$00, LDY #$00, JSR $8FA4, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 0A0-0AF outside this run gives $8F88, and no decoded code branches into it
    .byte $5D,$05,$C9,$00,$F0,$03,$4C,$9B,$8E,$AD,$0B,$05,$D0,$0C,$AD,$07
    .byte $05,$F0,$07,$A2,$00,$A0,$00,$20,$A4,$8F,$60
B0AC_8F9A:
    LDA #$30                    ; 8F9A
    STA SQ1_VOL,X               ; 8F9C
    JSR DelayAfterApuWrite      ; 8F9F
    BNE B0AC_8FB6               ; 8FA2
RewriteSquareRegisters:
; writes a square's volume (WriteChannelVolume) and period ($05A9, $0555) again, or volume $30 if the channel is muted ($0513 & $41 or $0569)
    LDA SndChanFlags,X          ; 8FA4
    AND #$41                    ; 8FA7
    ORA SndMuteFlag             ; 8FA9
    BNE B0AC_8F9A               ; 8FAC
    LDA SndChanVolume,X         ; 8FAE
    JSR WriteChannelVolume      ; 8FB1
    LDX #$00                    ; 8FB4
B0AC_8FB6:
    LDA SndPeriodLoLast,X       ; 8FB6
    STA SQ1_LO,Y                ; 8FB9
    JSR DelayAfterApuWrite      ; 8FBC
    LDA SndPeriodHiLast,X       ; 8FBF
    ORA #$08                    ; 8FC2
    STA SQ1_HI,Y                ; 8FC4
    JMP DelayAfterApuWrite      ; 8FC7
; data region $158FCA-$158FEA (unused): never-run code from $8FCA (after the JMP at $8FC7): LDA $056A, BEQ $8FE0, INC $0570, LDA $0570, CMP $056A, BNE $8FE0, LDA #$00, STA $0570, RTS, LDA $0500, CMP $0569, BEQ $8FEB, JSR $8F7E (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 0A0-0AF outside this run gives its entry points $8FCA, $8FE0 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$7E
    .byte $8F
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for every channel whose sound number $0507,X is not zero; Y = its APU register offset
    LDX #$00                    ; 8FEB
    LDY #$00                    ; 8FED
B0AC_8FEF:
    STX SndCurChannel           ; 8FEF
    STY SndCurRegOffset         ; 8FF2
    LDA SndChanSound,X          ; 8FF5
    BEQ B0AC_8FFD               ; 8FF8
    JSR UpdateSoundChannel      ; 8FFA
B0AC_8FFD:
    INX                         ; 8FFD
    CPX #$06                    ; 8FFE
    BEQ B0AC_9009               ; 9000
    LDA B0AC_9C4F,X             ; 9002
    TAY                         ; 9005
    JMP B0AC_8FEF               ; 9006
B0AC_9009:
    RTS                         ; 9009
UpdateSoundChannel:
; counts down the note length $0501,X; when it runs out reads the next commands from the channel pointer $0525/$052B, else steps the envelope
    JSR SelectSoundStubY        ; 900A
    LDA SndMuteFlag             ; 900D
    BEQ B0AC_9019               ; 9010
    LDA SndChanSound,X          ; 9012
    CMP #$27                    ; 9015
    BNE B0AC_9009               ; 9017
B0AC_9019:
    DEC SndNoteTimer,X          ; 9019
    BNE B0AC_9030               ; 901C
    LDY #$00                    ; 901E
    LDA SndStreamLo,X           ; 9020
    STA SndStreamPtr            ; 9023
    LDA SndStreamHi,X           ; 9025
    STA SndStreamPtr+1          ; 9028
    LDA SndChanFlags,X          ; 902A
    JMP ReadChannelCommands     ; 902D
B0AC_9030:
    CPX #$02                    ; 9030
    BEQ B0AC_90A5               ; 9032
    BCS B0AC_9009               ; 9034
    LDA SndChanFlags,X          ; 9036
    AND #$41                    ; 9039
    BNE B0AC_9009               ; 903B
    LDA SndEchoMode,X           ; 903D
    BMI B0AC_9066               ; 9040
    LDA SndChanTempo,X          ; 9042
    .byte $85,$F2,$BD,$BB,$05,$29,$10,$F0,$05,$A5,$F2,$0A,$85,$F2,$BD,$01
    .byte $05,$38,$E5,$F2,$F0,$3A,$B0,$F9
B0AC_905D:
    LDA SndChanFlags,X          ; 905D
    AND #$06                    ; 9060
    CMP #$06                    ; 9062
    BEQ B0AC_9075               ; 9064
B0AC_9066:
    LDA SndChanMode,X           ; 9066
    AND #$10                    ; 9069
    BEQ B0AC_9075               ; 906B
    DEC SndPitchEnvDelay,X      ; 906D
    BNE B0AC_9075               ; 9070
    INC SndPitchEnvDelay,X      ; 9072
B0AC_9075:
    DEC SndVolEnvDelay,X        ; 9075
    BNE B0AC_9094               ; 9078
    INC SndVolEnvDelay,X        ; 907A
    JSR CheckNoteRelease        ; 907D
    LDA SndChanFlags,X          ; 9080
    AND #$06                    ; 9083
    TAY                         ; 9085
    LDA B0AC_9C55,Y             ; 9086
    STA SndPtr                  ; 9089
    INY                         ; 908B
    LDA B0AC_9C55,Y             ; 908C
    STA SndPtr+1                ; 908F
    JMP (SndPtr)                ; 9091
B0AC_9094:
    RTS                         ; 9094
; data region $159095-$159095 (code): bank 0AC $9095: first byte (LDA opcode) of LDA $0591,X / STA $FC / LDA $0594,X / STA $FD / JSR $96BA / JMP $905D, the target of BEQ $9095 at $9059 in the sound channel update: on the not-taken side of the BMI at $9040 (LDA $05BB,X there; always taken in the recordings) the code LDA $0501,X / SEC / SBC $F2 / BEQ $9095 branches here when the two are equal; the read flag in the log is only the discarded read after the RTS at $9094; the rest is noted at $9096
    LDA SndNotePeriodLo,X       ; 9095
    STA SndPeriod               ; 9098
    LDA SndNotePeriodHi,X       ; 909A
    STA SndPeriod+1             ; 909D
    JSR StorePeriodHistory      ; 909F
    JMP B0AC_905D               ; 90A2
B0AC_90A5:
    INC SndTriangleTick         ; 90A5
    LDA SndTriangleTick         ; 90A8
    AND #$40                    ; 90AB
    BNE B0AC_90D0               ; 90AD
    LDA SndTriangleTick         ; 90AF
    AND #$0F                    ; 90B2
    BNE B0AC_90D0               ; 90B4
    LDA SndNoteLevel,X          ; 90B6
    BEQ B0AC_90D0               ; 90B9
    CMP #$80                    ; 90BB
    BCS B0AC_90D0               ; 90BD
    LDA SndTriLinear            ; 90BF
    SEC                         ; 90C2
    SBC #$40                    ; 90C3
    BCC B0AC_90D0               ; 90C5
    STA SndTriLinear            ; 90C7
    STA TRI_LINEAR              ; 90CA
    JSR DelayAfterApuWrite      ; 90CD
B0AC_90D0:
    RTS                         ; 90D0
StepVolumeEnvelope:
; envelope $0597,X (table at $9CCD), position $059B,X: high nibble = duration $0599, low nibble - fade $05BF = volume; $FB-$FF loop/end codes
    LDA SndVolEnvelope,X        ; 90D1
    ASL A                       ; 90D4
    TAY                         ; 90D5
    LDA B0AC_9CCD,Y             ; 90D6
    STA SndPtr                  ; 90D9
    INY                         ; 90DB
    LDA B0AC_9CCD,Y             ; 90DC
    STA SndPtr+1                ; 90DF
B0AC_90E1:
    LDA SndVolEnvStep,X         ; 90E1
    TAY                         ; 90E4
    LDA (SndPtr),Y              ; 90E5
    CMP #$FB                    ; 90E7
    BCS B0AC_9146               ; 90E9
    CMP #$10                    ; 90EB
    BCC B0AC_90F6               ; 90ED
    LSR A                       ; 90EF
    LSR A                       ; 90F0
    LSR A                       ; 90F1
    LSR A                       ; 90F2
    STA SndVolEnvDelay,X        ; 90F3
B0AC_90F6:
    INC SndVolEnvStep,X         ; 90F6
    LDA (SndPtr),Y              ; 90F9
    AND #$0F                    ; 90FB
    BEQ SetChannelVolume        ; 90FD
    SEC                         ; 90FF
    SBC SndVolumeDrop,X         ; 9100
    BCC B0AC_9109               ; 9103
    BEQ B0AC_9109               ; 9105
    BNE SetChannelVolume        ; 9107
B0AC_9109:
    LDA #$01                    ; 9109
SetChannelVolume:
; A -> $055B,X, then WriteChannelVolume
    STA SndChanVolume,X         ; 910B
WriteChannelVolume:
; volume minus attenuation $056D,X (at least 1), OR duty $0567,X, to the channel's APU volume register
    ORA SndChanVolume,X         ; 910E
    BEQ B0AC_911B               ; 9111
    SEC                         ; 9113
    SBC SndVolumeLimit,X        ; 9114
    BCC B0AC_9138               ; 9117
    BEQ B0AC_9138               ; 9119
B0AC_911B:
    STA SndPtr                  ; 911B
    LDA SndChanMode,X           ; 911D
    AND #$20                    ; 9120
    BNE B0AC_913C               ; 9122
    LDA SndPtr                  ; 9124
    ORA SndChanDuty,X           ; 9126
B0AC_9129:
    JSR GetApuRegOffset         ; 9129
    BCS B0AC_9134               ; 912C
    STA SQ1_VOL,X               ; 912E
    JSR DelayAfterApuWrite      ; 9131
B0AC_9134:
    LDX SndCurChannel           ; 9134
    RTS                         ; 9137
B0AC_9138:
    LDA #$01                    ; 9138
    BNE B0AC_911B               ; 913A
B0AC_913C:
    LDA SndAltDuty,X            ; 913C
    AND #$F0                    ; 913F
    ORA SndPtr                  ; 9141
    JMP B0AC_9129               ; 9143
B0AC_9146:
    CMP #$FE                    ; 9146
    BEQ B0AC_9158               ; 9148
    BCS B0AC_91CB               ; 914A
    INC SndVolEnvStep,X         ; 914C
    LDA SndVolEnvStep,X         ; 914F
    STA SndVolEnvLoopStep,X     ; 9152
    JMP B0AC_90E1               ; 9155
B0AC_9158:
    INY                         ; 9158
    INC SndVolEnvLoopCount,X    ; 9159
    LDA (SndPtr),Y              ; 915C
    CMP SndVolEnvLoopCount,X    ; 915E
    BNE B0AC_9174               ; 9161
    LDA #$00                    ; 9163
    STA SndVolEnvLoopCount,X    ; 9165
    STA SndVolEnvLoopStep,X     ; 9168
    INC SndVolEnvStep,X         ; 916B
    INC SndVolEnvStep,X         ; 916E
    JMP B0AC_90E1               ; 9171
B0AC_9174:
    LDA SndVolEnvLoopStep,X     ; 9174
    STA SndVolEnvStep,X         ; 9177
    JMP B0AC_90E1               ; 917A
B0AC_917D:
; data region $15917D-$159190 (code): sound driver volume-envelope handler at $917D (DEC $059B,X, BMI $91CB, DEC $055B,X, BMI $918D, LDA $055B,X, JMP $910B; INC $055B,X, RTS): entry 1 of the jump table $9C55 (word $917D at $9C57), taken by JMP ($00F2) at $9091 when channel flags $0513,X AND #$06 = 2; not taken in recorded play
    DEC SndVolEnvStep,X         ; 917D
    BMI B0AC_91CB               ; 9180
    DEC SndChanVolume,X         ; 9182
    BMI B0AC_918D               ; 9185
    LDA SndChanVolume,X         ; 9187
    JMP SetChannelVolume        ; 918A
B0AC_918D:
    INC SndChanVolume,X         ; 918D
    RTS                         ; 9190
B0AC_9191:
    LDA SndChanFlags,X          ; 9191
    AND #$02                    ; 9194
    BNE B0AC_91E2               ; 9196
CheckNoteRelease:
; once the note length left $0501,X drops below the release point $05A1,X sets bits 1-2 of the channel flags $0513,X
    LDA SndChanFlags,X          ; 9198
    AND #$06                    ; 919B
    CMP #$06                    ; 919D
    BEQ B0AC_91D5               ; 919F
    LDA SndNoteTimer,X          ; 91A1
    CMP SndReleaseTime,X        ; 91A4
    BCS B0AC_91D5               ; 91A7
    LDA SndChanFlags,X          ; 91A9
    ORA #$06                    ; 91AC
    STA SndChanFlags,X          ; 91AE
    LDA SndAltDuty,X            ; 91B1
    AND #$0C                    ; 91B4
    BNE B0AC_91D6               ; 91B6
    JMP SelectReleaseVolumeFlags; 91B8
SelectReleaseVolumeFlags:
; at the release: sets $0572,X bit 5 when bit 1 of $05B9,X is set (WriteChannelVolume then uses the high nibble of $05B9,X instead of the duty)
    LDA SndAltDuty,X            ; 91BB
    AND #$02                    ; 91BE
    BEQ B0AC_91CA               ; 91C0
    LDA SndChanMode,X           ; 91C2
    ORA #$20                    ; 91C5
    STA SndChanMode,X           ; 91C7
B0AC_91CA:
    RTS                         ; 91CA
B0AC_91CB:
    LDA SndChanFlags,X          ; 91CB
    ORA #$04                    ; 91CE
    AND #$FD                    ; 91D0
    STA SndChanFlags,X          ; 91D2
B0AC_91D5:
    RTS                         ; 91D5
B0AC_91D6:
    LSR A                       ; 91D6
    LSR A                       ; 91D7
    STA SndPtr                  ; 91D8
    JSR SelectReleaseVolumeFlags; 91DA
    LDA SndPtr                  ; 91DD
    JMP SetChannelVolume        ; 91DF
B0AC_91E2:
    LDA SndEchoMode,X           ; 91E2
    BMI B0AC_9211               ; 91E5
    STY SndPtr                  ; 91E7
    LDA SndEchoMode,X           ; 91E9
    AND #$0F                    ; 91EC
    STA SndScratch              ; 91EE
    LDA SndPeriodHistIndex,X    ; 91F0
    SEC                         ; 91F3
    SBC #$01                    ; 91F4
    AND #$03                    ; 91F6
    SEC                         ; 91F8
    SBC SndScratch              ; 91F9
    AND #$03                    ; 91FB
    CPX #$01                    ; 91FD
    BNE B0AC_9203               ; 91FF
    ORA #$04                    ; 9201
B0AC_9203:
    TAY                         ; 9203
    LDA SndPeriodHistLo,Y       ; 9204
    STA SndPeriod               ; 9207
    LDA SndPeriodHistHi,Y       ; 9209
    STA SndPeriod+1             ; 920C
    JSR WriteFullChannelPeriod  ; 920E
B0AC_9211:
    LDA SndAltDuty,X            ; 9211
    AND #$0C                    ; 9214
    BNE B0AC_91D5               ; 9216
    LDA SndVolEnvelope,X        ; 9218
    BMI B0AC_9242               ; 921B
    LDA SndVolEnvStep,X         ; 921D
    BMI B0AC_9242               ; 9220
    DEC SndFadeTimer,X          ; 9222
    BEQ B0AC_922A               ; 9225
    JMP StepVolumeEnvelope      ; 9227
B0AC_922A:
    INC SndVolumeDrop,X         ; 922A
    LDA SndVolumeDrop,X         ; 922D
    CMP #$10                    ; 9230
    BCC B0AC_9239               ; 9232
    LDA #$0F                    ; 9234
    STA SndVolumeDrop,X         ; 9236
B0AC_9239:
    LDA SndFadeRate,X           ; 9239
    STA SndFadeTimer,X          ; 923C
    JMP StepVolumeEnvelope      ; 923F
B0AC_9242:
    DEC SndFadeTimer,X          ; 9242
    BNE B0AC_91D5               ; 9245
    LDA SndFadeRate,X           ; 9247
    STA SndFadeTimer,X          ; 924A
    DEC SndChanVolume,X         ; 924D
    BMI B0AC_925B               ; 9250
    LDA #$01                    ; 9252
    CMP SndChanVolume,X         ; 9254
    BEQ B0AC_925B               ; 9257
    BCS B0AC_9261               ; 9259
B0AC_925B:
    LDA SndChanVolume,X         ; 925B
    JMP WriteChannelVolume      ; 925E
B0AC_9261:
    INC SndChanVolume,X         ; 9261
    RTS                         ; 9264
UpdatePitchEnvelope:
; pitch envelope $05B1,X (table $9CCD) at step $05B3,X: below 8 adds, from 8 subtracts the scaled step to/from the period $0591/$0594 (ScalePitchStep); $FB-$FF loop and end codes
    LDA SndPitchEnvelope,X      ; 9265
    ASL A                       ; 9268
    TAY                         ; 9269
    LDA B0AC_9CCD,Y             ; 926A
    STA SndPtr                  ; 926D
    INY                         ; 926F
    LDA B0AC_9CCD,Y             ; 9270
    STA SndPtr+1                ; 9273
    LDA SndPitchEnvStep,X       ; 9275
    TAY                         ; 9278
    LDA (SndPtr),Y              ; 9279
    CMP #$FB                    ; 927B
    BCS B0AC_92F1               ; 927D
    CMP #$10                    ; 927F
    BCC B0AC_928A               ; 9281
    LSR A                       ; 9283
    LSR A                       ; 9284
    LSR A                       ; 9285
    LSR A                       ; 9286
    STA SndPitchEnvDelay,X      ; 9287
B0AC_928A:
    INC SndPitchEnvStep,X       ; 928A
    LDA (SndPtr),Y              ; 928D
    AND #$0F                    ; 928F
    STA SndPtr                  ; 9291
    CMP #$08                    ; 9293
    BCS B0AC_929E               ; 9295
    JSR ScalePitchStep          ; 9297
    JSR AddPitchStep            ; 929A
    RTS                         ; 929D
B0AC_929E:
    LDA #$10                    ; 929E
    SEC                         ; 92A0
    SBC SndPtr                  ; 92A1
    STA SndPtr                  ; 92A3
    JSR ScalePitchStep          ; 92A5
    JSR SubtractPitchStep       ; 92A8
    RTS                         ; 92AB
ScalePitchStep:
; $F2 = $F2 times $05AF,X by repeated addition; X reloaded from $0558
    LDA SndPitchEnvScale,X      ; 92AC
    TAX                         ; 92AF
    LDA SndPtr                  ; 92B0
B0AC_92B2:
    DEX                         ; 92B2
    BEQ B0AC_92BB               ; 92B3
    CLC                         ; 92B5
    ADC SndPtr                  ; 92B6
    JMP B0AC_92B2               ; 92B8
B0AC_92BB:
    LDX SndCurChannel           ; 92BB
    STA SndPtr                  ; 92BE
    RTS                         ; 92C0
AddPitchStep:
; $FC/$FD = period $0591/$0594,X + A
    CLC                         ; 92C1
    ADC SndNotePeriodLo,X       ; 92C2
    STA SndPeriod               ; 92C5
    BCC B0AC_92D1               ; 92C7
    LDA SndNotePeriodHi,X       ; 92C9
    STA SndPeriod+1             ; 92CC
    INC SndPeriod+1             ; 92CE
    RTS                         ; 92D0
B0AC_92D1:
    LDA SndNotePeriodHi,X       ; 92D1
    STA SndPeriod+1             ; 92D4
    RTS                         ; 92D6
SubtractPitchStep:
; $FC/$FD = period $0591/$0594,X - $F2
    LDA SndNotePeriodLo,X       ; 92D7
    SEC                         ; 92DA
    SBC SndPtr                  ; 92DB
    BCS B0AC_92E9               ; 92DD
    STA SndPeriod               ; 92DF
    LDA SndNotePeriodHi,X       ; 92E1
    STA SndPeriod+1             ; 92E4
    DEC SndPeriod+1             ; 92E6
    RTS                         ; 92E8
B0AC_92E9:
    STA SndPeriod               ; 92E9
    LDA SndNotePeriodHi,X       ; 92EB
    STA SndPeriod+1             ; 92EE
    RTS                         ; 92F0
B0AC_92F1:
    CMP #$FE                    ; 92F1
    BEQ B0AC_9303               ; 92F3
    BCS B0AC_9328               ; 92F5
    INC SndPitchEnvStep,X       ; 92F7
    LDA SndPitchEnvStep,X       ; 92FA
    STA SndPitchEnvLoopStep,X   ; 92FD
    JMP UpdatePitchEnvelope     ; 9300
B0AC_9303:
    INY                         ; 9303
    INC SndPitchEnvLoopCount,X  ; 9304
    LDA (SndPtr),Y              ; 9307
    CMP SndPitchEnvLoopCount,X  ; 9309
    BNE B0AC_931F               ; 930C
    LDA #$00                    ; 930E
    STA SndPitchEnvLoopCount,X  ; 9310
    STA SndPitchEnvLoopStep,X   ; 9313
    INC SndPitchEnvStep,X       ; 9316
    INC SndPitchEnvStep,X       ; 9319
    JMP UpdatePitchEnvelope     ; 931C
B0AC_931F:
    LDA SndPitchEnvLoopStep,X   ; 931F
    STA SndPitchEnvStep,X       ; 9322
    JMP UpdatePitchEnvelope     ; 9325
B0AC_9328:
    LDA #$FF                    ; 9328
    STA SndPitchEnvDelay,X      ; 932A
    RTS                         ; 932D
ReadChannelCommands:
; channel flags $0513,X bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0; data at ($F0),Y
    LSR A                       ; 932E
    BCC ParseCommandsFormat0    ; 932F
    JMP ParseCommandsFormat1    ; 9331
ParseCommandsFormat0:
; channel data with $0513 bit 0 clear: $C0-$FF commands through the table at $9C69, other bytes are notes
    LDA SndCurChannel           ; 9334
    CMP #$03                    ; 9337
    BEQ B0AC_9361               ; 9339
    LDA (SndStreamPtr),Y        ; 933B
    AND #$F0                    ; 933D
    CMP #$C0                    ; 933F
    BCS B0AC_9346               ; 9341
    JMP StartNote               ; 9343
B0AC_9346:
    AND #$30                    ; 9346
    LSR A                       ; 9348
    LSR A                       ; 9349
    LSR A                       ; 934A
    TAX                         ; 934B
    LDA B0AC_9C69,X             ; 934C
    STA SndPtr                  ; 934F
    INX                         ; 9351
    LDA B0AC_9C69,X             ; 9352
    STA SndPtr+1                ; 9355
    LDX SndCurChannel           ; 9357
    LDA (SndStreamPtr),Y        ; 935A
    AND #$0F                    ; 935C
    JMP (SndPtr)                ; 935E
B0AC_9361:
    LDA (SndStreamPtr),Y        ; 9361
    AND #$F0                    ; 9363
    CMP #$F0                    ; 9365
    BNE B0AC_9377               ; 9367
    LDA (SndStreamPtr),Y        ; 9369
    AND #$0F                    ; 936B
    CMP #$0B                    ; 936D
    BCS B0AC_9374               ; 936F
    JMP SetNoteLengthFromData   ; 9371
B0AC_9374:
    JMP RunFlowCommand          ; 9374
B0AC_9377:
    CMP #$E0                    ; 9377
    BEQ B0AC_93BD               ; 9379
    CMP #$D0                    ; 937B
    BEQ B0AC_9382               ; 937D
    JMP SetNoteLengthFromData   ; 937F
B0AC_9382:
    LDA (SndStreamPtr),Y        ; 9382
    AND #$0F                    ; 9384
    STA SndChanTempo,X          ; 9386
    LDA SndChanFlags,X          ; 9389
    AND #$7F                    ; 938C
    STA SndChanFlags,X          ; 938E
    INY                         ; 9391
    JMP B0AC_9361               ; 9392
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA (SndStreamPtr),Y        ; 9395
    LSR A                       ; 9397
    LSR A                       ; 9398
    LSR A                       ; 9399
    LSR A                       ; 939A
    CMP #$0F                    ; 939B
    BNE B0AC_93A5               ; 939D
    LDA #$0F                    ; 939F
    STA SND_CHN                 ; 93A1
    RTS                         ; 93A4
B0AC_93A5:
    CMP #$0C                    ; 93A5
    BNE B0AC_93AA               ; 93A7
    RTS                         ; 93A9
B0AC_93AA:
    TAX                         ; 93AA
    LDA SndChanFlags+3          ; 93AB
    BMI B0AC_93E8               ; 93AE
    LDA B0AC_9C43,X             ; 93B0
    LDX SndCurChannel           ; 93B3
    CMP #$37                    ; 93B6
    BCS PlayDmcSample           ; 93B8
    JMP PlayDrumSound           ; 93BA
B0AC_93BD:
    LDA SndChanFlags,X          ; 93BD
    ORA #$80                    ; 93C0
    STA SndChanFlags,X          ; 93C2
    LDA (SndStreamPtr),Y        ; 93C5
    AND #$0F                    ; 93C7
    CMP #$04                    ; 93C9
    BNE B0AC_93D6               ; 93CB
    LDA #$03                    ; 93CD
    STA SndDrumKitOffset        ; 93CF
B0AC_93D2:
    INY                         ; 93D2
    JMP B0AC_9361               ; 93D3
B0AC_93D6:
    CMP #$03                    ; 93D6
    BNE B0AC_93DF               ; 93D8
    LDA #$0F                    ; 93DA
    STA SndDrumKitOffset        ; 93DC
B0AC_93DF:
    BNE B0AC_93D2               ; 93DF
    LDA #$1B                    ; 93E1
    STA SndDrumKitOffset        ; 93E3
    BNE B0AC_93D2               ; 93E6
B0AC_93E8:
    TXA                         ; 93E8
    CLC                         ; 93E9
    ADC SndDrumKitOffset        ; 93EA
    BNE B0AC_93F8               ; 93ED
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 93EF
    SBC #$35                    ; 93F0
    STA SndCurSound             ; 93F2
    LDA SndCurSound             ; 93F5
B0AC_93F8:
    ASL A                       ; 93F8
    ASL A                       ; 93F9
    TAX                         ; 93FA
    LDA #$0F                    ; 93FB
    STA SND_CHN                 ; 93FD
    LDA B0AC_9E97,X             ; 9400
; data region $159403-$15941F (code): rest of PlayDmcSample ($93EF): STA $4010 and LDA $9E98-$9E9A,X / STA $4011-$4013, SND_CHN $1F, LDX #$03, RTS; reached by JMP PlayDmcSample at $8ED4 (StartSound with a sound number of $37 or more) and BCS at $93B8 (noise-note drums $37-$3B from the table $9C43); not run in recorded play
    STA DMC_FREQ                ; 9403
    LDA B0AC_9E98,X             ; 9406
    STA DMC_RAW                 ; 9409
    LDA B0AC_9E99,X             ; 940C
    STA DMC_START               ; 940F
    LDA B0AC_9E9A,X             ; 9412
    STA DMC_LEN                 ; 9415
    LDA #$1F                    ; 9418
    STA SND_CHN                 ; 941A
    LDX #$03                    ; 941D
    RTS                         ; 941F
ParseCommandsFormat1:
; channel data with $0513 bit 0 set: $F0-$FA notes, $FB-$FF flow commands (RunFlowCommand), high nibble 0 sets length/duty/sweep
    LDA (SndStreamPtr),Y        ; 9420
    CMP #$E6                    ; 9422
    BCS B0AC_9429               ; 9424
    JMP B0AC_943E               ; 9426
B0AC_9429:
    CMP #$F0                    ; 9429
    BCC B0AC_943A               ; 942B
    AND #$0F                    ; 942D
    CMP #$0B                    ; 942F
    BCC B0AC_9436               ; 9431
    JMP RunFlowCommand          ; 9433
B0AC_9436:
    LDA (SndStreamPtr),Y        ; 9436
    BNE B0AC_943E               ; 9438
B0AC_943A:
    CPX #$05                    ; 943A
    BEQ B0AC_943E               ; 943C
B0AC_943E:
    AND #$F0                    ; 943E
    CMP #$00                    ; 9440
    BNE B0AC_94B7               ; 9442
    LDA (SndStreamPtr),Y        ; 9444
    AND #$0F                    ; 9446
    BNE B0AC_944D               ; 9448
    JMP B0AC_94B7               ; 944A
B0AC_944D:
    STA SndChanTempo,X          ; 944D
    LDA SndChanFlags,X          ; 9450
    AND #$F9                    ; 9453
    STA SndChanFlags,X          ; 9455
    INY                         ; 9458
    LDA (SndStreamPtr),Y        ; 9459
    CPX #$02                    ; 945B
    BEQ B0AC_94A5               ; 945D
    CPX #$05                    ; 945F
    BNE B0AC_946B               ; 9461
    LDA #$30                    ; 9463
    STA SndChanDuty,X           ; 9465
    JMP B0AC_94AF               ; 9468
B0AC_946B:
    STA SndChanDuty,X           ; 946B
    INY                         ; 946E
    LDA (SndStreamPtr),Y        ; 946F
    CMP #$88                    ; 9471
    BEQ B0AC_9498               ; 9473
    LDA SndChanFlags,X          ; 9475
    ORA #$80                    ; 9478
    STA SndChanFlags,X          ; 947A
    LDA (SndStreamPtr),Y        ; 947D
B0AC_947F:
    CPX #$04                    ; 947F
    BNE B0AC_9486               ; 9481
    STA SndSweepCh4             ; 9483
B0AC_9486:
    JSR GetApuRegOffset         ; 9486
    BCS B0AC_9491               ; 9489
    STA SQ1_SWEEP,X             ; 948B
    JSR DelayAfterApuWrite      ; 948E
B0AC_9491:
    LDX SndCurChannel           ; 9491
    INY                         ; 9494
B0AC_9495:
    JMP ParseCommandsFormat1    ; 9495
B0AC_9498:
    LDA SndChanFlags,X          ; 9498
    AND #$7F                    ; 949B
    STA SndChanFlags,X          ; 949D
    LDA #$7F                    ; 94A0
    JMP B0AC_947F               ; 94A2
B0AC_94A5:
    STA TRI_LINEAR              ; 94A5
    JSR DelayAfterApuWrite      ; 94A8
    INY                         ; 94AB
    JMP ParseCommandsFormat1    ; 94AC
B0AC_94AF:
    CMP #$00                    ; 94AF
    BNE B0AC_9495               ; 94B1
    INY                         ; 94B3
    JMP ParseCommandsFormat1    ; 94B4
B0AC_94B7:
    CPX #$05                    ; 94B7
    BNE B0AC_94C2               ; 94B9
    LDA (SndStreamPtr),Y        ; 94BB
    CMP #$10                    ; 94BD
    BNE B0AC_94C2               ; 94BF
    INY                         ; 94C1
B0AC_94C2:
    LDA SndChanTempo,X          ; 94C2
    STA SndNoteTimer,X          ; 94C5
    LDA (SndStreamPtr),Y        ; 94C8
    CPX #$02                    ; 94CA
    BEQ B0AC_94F1               ; 94CC
    LSR A                       ; 94CE
    LSR A                       ; 94CF
    LSR A                       ; 94D0
    LSR A                       ; 94D1
    STA SndNoteLevel,X          ; 94D2
    CPX #$05                    ; 94D5
    BEQ B0AC_94E3               ; 94D7
    LDA SndChanDuty,X           ; 94D9
    AND #$10                    ; 94DC
    BEQ B0AC_950D               ; 94DE
    LDA SndNoteLevel,X          ; 94E0
B0AC_94E3:
    ORA SndChanDuty,X           ; 94E3
B0AC_94E6:
    JSR GetApuRegOffset         ; 94E6
    BCS B0AC_94F1               ; 94E9
    STA SQ1_VOL,X               ; 94EB
    JSR DelayAfterApuWrite      ; 94EE
B0AC_94F1:
    LDX SndCurChannel           ; 94F1
    LDA (SndStreamPtr),Y        ; 94F4
    AND #$0F                    ; 94F6
    CPX #$05                    ; 94F8
    BEQ B0AC_9505               ; 94FA
    STA SndPeriod+1             ; 94FC
    LDA (SndStreamPtr),Y        ; 94FE
    BEQ B0AC_9505               ; 9500
    INY                         ; 9502
    LDA (SndStreamPtr),Y        ; 9503
B0AC_9505:
    STA SndPeriod               ; 9505
    JSR WriteChannelPeriod      ; 9507
    JMP AdvanceChannelPointer   ; 950A
B0AC_950D:
    LDA SndChanDuty,X           ; 950D
    JMP B0AC_94E6               ; 9510
StartTriangleNote:
; triangle note (reached by JMP from StartNote for channel 2): linear counter from the channel setting times the low nibble + 1 ($90 on overflow) to TRI_LINEAR, then the period as StartNote (same code as StartTriangleNote in other games)
    LDA (SndStreamPtr),Y        ; 9513
    AND #$0F                    ; 9515
    TAX                         ; 9517
    INX                         ; 9518
    LDA #$00                    ; 9519
    STA SndTriangleTick         ; 951B
    LDA SndNoteLevel+2          ; 951E
    STA SndPtr                  ; 9521
    BEQ B0AC_953C               ; 9523
    CMP #$80                    ; 9525
    BCS B0AC_9553               ; 9527
    INC SndPtr                  ; 9529
    LDA SndPtr                  ; 952B
B0AC_952D:
    DEX                         ; 952D
    BEQ B0AC_9538               ; 952E
    CLC                         ; 9530
    ADC SndPtr                  ; 9531
    BCS B0AC_953C               ; 9533
    JMP B0AC_952D               ; 9535
B0AC_9538:
    CMP #$80                    ; 9538
    BCC B0AC_953E               ; 953A
B0AC_953C:
    LDA #$90                    ; 953C
B0AC_953E:
    STA TRI_LINEAR              ; 953E
    JSR DelayAfterApuWrite      ; 9541
    STA SndTriLinear            ; 9544
    LDX SndCurChannel           ; 9547
    LDA SndChanMode,X           ; 954A
    BPL B0AC_9550               ; 954D
    RTS                         ; 954F
B0AC_9550:
    JMP B0AC_95F1               ; 9550
B0AC_9553:
    SEC                         ; 9553
    SBC #$80                    ; 9554
    JMP B0AC_953E               ; 9556
B0AC_9559:
    LDA #$01                    ; 9559
    STA SndVolEnvDelay,X        ; 955B
    LDA SndNoteLevel,X          ; 955E
    JSR SetChannelVolume        ; 9561
    LDA SndVolEnvelope,X        ; 9564
    AND #$0F                    ; 9567
    STA SndVolEnvStep,X         ; 9569
    LDA SndChanFlags,X          ; 956C
    AND #$BB                    ; 956F
    ORA #$02                    ; 9571
    STA SndChanFlags,X          ; 9573
    LDA SndChanMode,X           ; 9576
    AND #$DF                    ; 9579
    STA SndChanMode,X           ; 957B
    JMP B0AC_95F1               ; 957E
SelectNoteVolumeFlags:
; at a note start: $0572,X bit 5 = bit 0 of $05B9,X
    LDA SndChanMode,X           ; 9581
    AND #$DF                    ; 9584
    STA SndChanMode,X           ; 9586
    LDA SndAltDuty,X            ; 9589
    LSR A                       ; 958C
    BCC B0AC_9597               ; 958D
    LDA SndChanMode,X           ; 958F
    ORA #$20                    ; 9592
    STA SndChanMode,X           ; 9594
B0AC_9597:
    RTS                         ; 9597
B0AC_9598:
    AND #$7F                    ; 9598
    STA SndScratch              ; 959A
    TXA                         ; 959C
    SEC                         ; 959D
    SBC SndScratch              ; 959E
    BCS B0AC_960A               ; 95A0
    SEC                         ; 95A2
    SBC #$E8                    ; 95A3
    TAX                         ; 95A5
    LDA B0AC_9C71,X             ; 95A6
    STA SndPeriod               ; 95A9
    INX                         ; 95AB
    LDA B0AC_9C71,X             ; 95AC
    STA SndPeriod+1             ; 95AF
    JMP B0AC_9616               ; 95B1
StartNote:
; note command (reached by JMP from the command parser): length from the low nibble, envelope restart, period from the note table by the high nibble, WriteChannelPeriod (same code as StartNote in other games)
    JSR SetNoteLengthFromData   ; 95B4
    CPX #$02                    ; 95B7
    BNE B0AC_95BE               ; 95B9
    JMP StartTriangleNote       ; 95BB
B0AC_95BE:
    JSR SelectNoteVolumeFlags   ; 95BE
    LDA SndVolEnvelope,X        ; 95C1
    BMI B0AC_9559               ; 95C4
    LDA #$00                    ; 95C6
    STA SndVolumeDrop,X         ; 95C8
    STA SndVolEnvStep,X         ; 95CB
    STA SndVolEnvLoopStep,X     ; 95CE
    STA SndVolEnvLoopCount,X    ; 95D1
    STA SndVolEnvDelay,X        ; 95D4
    INC SndVolEnvDelay,X        ; 95D7
    STY SndScratch              ; 95DA
    JSR StepVolumeEnvelope      ; 95DC
    LDY SndScratch              ; 95DF
    LDA SndChanFlags,X          ; 95E1
    AND #$B9                    ; 95E4
    STA SndChanFlags,X          ; 95E6
    LDA SndChanMode,X           ; 95E9
    AND #$DF                    ; 95EC
    STA SndChanMode,X           ; 95EE
B0AC_95F1:
    LDA (SndStreamPtr),Y        ; 95F1
    AND #$F0                    ; 95F3
    LSR A                       ; 95F5
    LSR A                       ; 95F6
    LSR A                       ; 95F7
    TAX                         ; 95F8
    TYA                         ; 95F9
    PHA                         ; 95FA
    LDY SndCurChannel           ; 95FB
    LDA SndTranspose,Y          ; 95FE
    BEQ B0AC_960B               ; 9601
    BMI B0AC_9598               ; 9603
    TXA                         ; 9605
    CLC                         ; 9606
    ADC SndTranspose,Y          ; 9607
B0AC_960A:
    TAX                         ; 960A
B0AC_960B:
    LDA B0AC_9C89,X             ; 960B
    STA SndPeriod               ; 960E
    INX                         ; 9610
    LDA B0AC_9C89,X             ; 9611
    STA SndPeriod+1             ; 9614
B0AC_9616:
    PLA                         ; 9616
    TAY                         ; 9617
    LDX SndCurChannel           ; 9618
    LDA SndOctave,X             ; 961B
    TAX                         ; 961E
B0AC_961F:
    CPX #$05                    ; 961F
    BEQ B0AC_962A               ; 9621
    LSR SndPeriod+1             ; 9623
    ROR SndPeriod               ; 9625
    INX                         ; 9627
    BNE B0AC_961F               ; 9628
B0AC_962A:
    LDX SndCurChannel           ; 962A
    LDA SndPeriod               ; 962D
    STA SndNotePeriodLo,X       ; 962F
    LDA SndPeriod+1             ; 9632
    STA SndNotePeriodHi,X       ; 9634
    CPX #$02                    ; 9637
    BEQ B0AC_9656               ; 9639
    LDA SndEchoMode,X           ; 963B
    BMI B0AC_9643               ; 963E
    JSR StorePeriodHistory      ; 9640
B0AC_9643:
    LDA SndChanMode,X           ; 9643
    AND #$10                    ; 9646
    BEQ B0AC_9656               ; 9648
    LDA SndPitchEnvDelaySet,X   ; 964A
    BNE B0AC_9656               ; 964D
    TYA                         ; 964F
    PHA                         ; 9650
    JSR UpdatePitchEnvelope     ; 9651
    PLA                         ; 9654
    TAY                         ; 9655
B0AC_9656:
    JSR WriteChannelPeriod      ; 9656
    JMP AdvanceChannelPointer   ; 9659
WriteChannelPeriod:
; period $FC/$FD to the channel's APU timer registers (high byte only when it changed, $0555,X); keeps the low byte in $05A9,X
    CPX #$05                    ; 965C
    BEQ WriteFullChannelPeriod  ; 965E
    JSR ApplyPeriodOffset       ; 9660
    CPX #$02                    ; 9663
    BEQ WriteFullChannelPeriod  ; 9665
    LDA SndChanMode,X           ; 9667
    AND #$10                    ; 966A
    BEQ B0AC_9676               ; 966C
    LDA SndPitchEnvDelay,X      ; 966E
    CMP #$FF                    ; 9671
    BNE B0AC_9676               ; 9673
    RTS                         ; 9675
B0AC_9676:
    LDA SndPeriod+1             ; 9676
    CMP SndPeriodHiLast,X       ; 9678
    BNE B0AC_968F               ; 967B
    LDA SndChanFlags,X          ; 967D
    AND #$81                    ; 9680
    CMP #$81                    ; 9682
    BEQ WriteFullChannelPeriod  ; 9684
    LDA SndChanDuty,X           ; 9686
    AND #$10                    ; 9689
    BNE B0AC_969F               ; 968B
WriteFullChannelPeriod:
; entry of WriteChannelPeriod that always writes the high byte: $FD to $0555,X and the channel's $4003, then $FC to $4002 (low byte kept in $05A9 for the squares)
    LDA SndPeriod+1             ; 968D
B0AC_968F:
    STA SndPeriodHiLast,X       ; 968F
    ORA #$08                    ; 9692
    JSR GetApuRegOffset         ; 9694
    BCS B0AC_969F               ; 9697
    STA SQ1_HI,X                ; 9699
    JSR DelayAfterApuWrite      ; 969C
B0AC_969F:
    LDA SndPeriod               ; 969F
    LDX SndCurChannel           ; 96A1
    CPX #$02                    ; 96A4
    BCS B0AC_96AB               ; 96A6
    STA SndPeriodLoLast,X       ; 96A8
B0AC_96AB:
    JSR GetApuRegOffset         ; 96AB
    BCS B0AC_96B6               ; 96AE
    STA SQ1_LO,X                ; 96B0
    JSR DelayAfterApuWrite      ; 96B3
B0AC_96B6:
    LDX SndCurChannel           ; 96B6
    RTS                         ; 96B9
StorePeriodHistory:
; $FC/$FD into the channel's 4-entry ring $05C1/$05C9 (index $05BD,X, channel 1 at +4; all entries when $05BB,X bit 6 is set, which it clears); index + 1 mod 4
    STY SndPtr                  ; 96BA
    LDA SndPeriodHistIndex,X    ; 96BC
    CPX #$01                    ; 96BF
    BNE B0AC_96C5               ; 96C1
    ORA #$04                    ; 96C3
B0AC_96C5:
    TAY                         ; 96C5
    LDA SndPeriod+1             ; 96C6
    STA SndPeriodHistHi,Y       ; 96C8
    LDA SndPeriod               ; 96CB
    STA SndPeriodHistLo,Y       ; 96CD
    LDA SndEchoMode,X           ; 96D0
    AND #$40                    ; 96D3
    BEQ B0AC_96F2               ; 96D5
    LDA SndEchoMode,X           ; 96D7
    AND #$BF                    ; 96DA
    STA SndEchoMode,X           ; 96DC
    LDA #$03                    ; 96DF
    STA SndScratch              ; 96E1
B0AC_96E3:
    INY                         ; 96E3
    LDA SndPeriod+1             ; 96E4
    STA SndPeriodHistHi,Y       ; 96E6
    LDA SndPeriod               ; 96E9
    STA SndPeriodHistLo,Y       ; 96EB
    DEC SndScratch              ; 96EE
    BNE B0AC_96E3               ; 96F0
B0AC_96F2:
    LDY SndPtr                  ; 96F2
    INC SndPeriodHistIndex,X    ; 96F4
    LDA SndPeriodHistIndex,X    ; 96F7
    AND #$03                    ; 96FA
    STA SndPeriodHistIndex,X    ; 96FC
    RTS                         ; 96FF
ApplyPeriodOffset:
; adds the channel's pitch offset $0586,X to the period $FC/$FD (bit 7 set: plus the low 7 bits, else minus)
    LDA SndPeriodOffset,X       ; 9700
    STA SndPtr                  ; 9703
    BEQ B0AC_9718               ; 9705
    BPL B0AC_9719               ; 9707
    AND #$7F                    ; 9709
    STA SndPtr                  ; 970B
    LDA SndPeriod               ; 970D
    CLC                         ; 970F
    ADC SndPtr                  ; 9710
    STA SndPeriod               ; 9712
    BCC B0AC_9718               ; 9714
    INC SndPeriod+1             ; 9716
B0AC_9718:
    RTS                         ; 9718
B0AC_9719:
    LDA SndPeriod               ; 9719
    SEC                         ; 971B
    SBC SndPtr                  ; 971C
    STA SndPeriod               ; 971E
    BCS B0AC_9724               ; 9720
    DEC SndPeriod+1             ; 9722
B0AC_9724:
    RTS                         ; 9724
B0AC_9725:
    JSR AdvanceChannelPointer   ; 9725
    DEY                         ; 9728
    JMP PlayDrumNote            ; 9729
SetNoteLengthFromData:
; low nibble of ($F0),Y -> SetNoteLength
    LDA (SndStreamPtr),Y        ; 972C
    AND #$0F                    ; 972E
SetNoteLength:
; $0501,X = base length $050D,X times A (A = 0: once); squares also get the release point $05A1,X (ScaleNoteLength)
    STA SndPtr                  ; 9730
    BEQ B0AC_9741               ; 9732
    LDA SndChanTempo,X          ; 9734
B0AC_9737:
    CLC                         ; 9737
    ADC SndChanTempo,X          ; 9738
    DEC SndPtr                  ; 973B
    BNE B0AC_9737               ; 973D
    BEQ B0AC_9744               ; 973F
B0AC_9741:
    LDA SndChanTempo,X          ; 9741
B0AC_9744:
    STA SndNoteTimer,X          ; 9744
    CPX #$02                    ; 9747
    BCS B0AC_9766               ; 9749
    LDA SndChanMode,X           ; 974B
    AND #$10                    ; 974E
    BEQ B0AC_9766               ; 9750
    LDA SndPitchEnvDelaySet,X   ; 9752
    STA SndPitchEnvDelay,X      ; 9755
    INC SndPitchEnvDelay,X      ; 9758
    LDA #$00                    ; 975B
    STA SndPitchEnvStep,X       ; 975D
    STA SndPitchEnvLoopCount,X  ; 9760
    STA SndPitchEnvLoopStep,X   ; 9763
B0AC_9766:
    CPX #$02                    ; 9766
    BEQ B0AC_977C               ; 9768
    CPX #$03                    ; 976A
    BEQ B0AC_9725               ; 976C
    LDA SndReleaseFraction,X    ; 976E
    JSR ScaleNoteLength         ; 9771
    STA SndReleaseTime,X        ; 9774
    LDA #$01                    ; 9777
    STA SndFadeTimer,X          ; 9779
B0AC_977C:
    RTS                         ; 977C
ScaleNoteLength:
; ($0501,X * (A & $0F)) / 16 -> A
    AND #$0F                    ; 977D
    STA SndPtr                  ; 977F
    LDA #$00                    ; 9781
    STA SndScratch              ; 9783
    STA SndScratch+1            ; 9785
B0AC_9787:
    DEC SndPtr                  ; 9787
    BMI B0AC_9799               ; 9789
    CLC                         ; 978B
    LDA SndNoteTimer,X          ; 978C
    ADC SndScratch              ; 978F
    STA SndScratch              ; 9791
    BCC B0AC_9787               ; 9793
    INC SndScratch+1            ; 9795
    BNE B0AC_9787               ; 9797
B0AC_9799:
    ASL A                       ; 9799
    ROL SndScratch+1            ; 979A
    ASL A                       ; 979C
    ROL SndScratch+1            ; 979D
    ASL A                       ; 979F
    ROL SndScratch+1            ; 97A0
    ASL A                       ; 97A2
    ROL SndScratch+1            ; 97A3
    LDA SndScratch+1            ; 97A5
    RTS                         ; 97A7
GetApuRegOffset:
; X = channel -> APU register offset (table $9C4F: 0,4,8,$C,0,$C); carry set for channel 0 while channel 4 ($050B) plays
    PHA                         ; 97A8
    CPX #$00                    ; 97A9
    BEQ B0AC_97B4               ; 97AB
B0AC_97AD:
    CLC                         ; 97AD
B0AC_97AE:
    LDA B0AC_9C4F,X             ; 97AE
    TAX                         ; 97B1
    PLA                         ; 97B2
    RTS                         ; 97B3
B0AC_97B4:
    LDA SndChanSound+4          ; 97B4
    BEQ B0AC_97AD               ; 97B7
    SEC                         ; 97B9
    BNE B0AC_97AE               ; 97BA
B0AC_97BC:
    JSR SetNoteLength           ; 97BC
    LDA #$00                    ; 97BF
    CPX #$02                    ; 97C1
    BNE B0AC_97CB               ; 97C3
    JSR SilenceTriangle         ; 97C5
    JMP B0AC_97D8               ; 97C8
B0AC_97CB:
    LDA #$30                    ; 97CB
    JSR GetApuRegOffset         ; 97CD
    BCS B0AC_97D8               ; 97D0
    STA SQ1_VOL,X               ; 97D2
    JSR DelayAfterApuWrite      ; 97D5
B0AC_97D8:
    LDX SndCurChannel           ; 97D8
    LDA SndChanFlags,X          ; 97DB
    ORA #$40                    ; 97DE
    STA SndChanFlags,X          ; 97E0
    JMP AdvanceChannelPointer   ; 97E3
B0AC_97E6:
    STA SndChanTempo,X          ; 97E6
    INY                         ; 97E9
    LDA (SndStreamPtr),Y        ; 97EA
    CPX #$02                    ; 97EC
    BEQ B0AC_9845               ; 97EE
    AND #$F0                    ; 97F0
    STA SndChanDuty,X           ; 97F2
    LDA (SndStreamPtr),Y        ; 97F5
    AND #$0F                    ; 97F7
    STA SndNoteLevel,X          ; 97F9
    INY                         ; 97FC
    LDA (SndStreamPtr),Y        ; 97FD
    AND #$40                    ; 97FF
    BNE B0AC_9808               ; 9801
    LDA (SndStreamPtr),Y        ; 9803
    JMP B0AC_9814               ; 9805
B0AC_9808:
    LDA SndChanMode,X           ; 9808
    ORA #$80                    ; 980B
    STA SndChanMode,X           ; 980D
    LDA (SndStreamPtr),Y        ; 9810
    AND #$BF                    ; 9812
B0AC_9814:
    STA SndVolEnvelope,X        ; 9814
    BPL B0AC_981D               ; 9817
    LDA #$00                    ; 9819
    BEQ B0AC_9820               ; 981B
B0AC_981D:
    LDA SndNoteLevel,X          ; 981D
B0AC_9820:
    STA SndVolumeLimit,X        ; 9820
    INY                         ; 9823
B0AC_9824:
    LDA (SndStreamPtr),Y        ; 9824
    AND #$0F                    ; 9826
    STA SndReleaseFraction,X    ; 9828
    LDA (SndStreamPtr),Y        ; 982B
    LSR A                       ; 982D
    LSR A                       ; 982E
    LSR A                       ; 982F
    LSR A                       ; 9830
    STA SndFadeRate,X           ; 9831
    LDA SndFadeRate,X           ; 9834
    BNE B0AC_983E               ; 9837
    LDA #$01                    ; 9839
    STA SndFadeRate,X           ; 983B
B0AC_983E:
    STA SndFadeTimer,X          ; 983E
    INY                         ; 9841
    JMP ParseCommandsFormat0    ; 9842
B0AC_9845:
    STA SndNoteLevel+2          ; 9845
    INY                         ; 9848
    JMP ParseCommandsFormat0    ; 9849
B0AC_984C:
    STA SndPtr                  ; 984C
    LDA SndChanMode,X           ; 984E
    AND #$7F                    ; 9851
    STA SndChanMode,X           ; 9853
    LDA SndPtr                  ; 9856
    CMP #$06                    ; 9858
    BCS B0AC_9863               ; 985A
    STA SndOctave,X             ; 985C
    INY                         ; 985F
    JMP ParseCommandsFormat0    ; 9860
B0AC_9863:
    AND #$0F                    ; 9863
    SEC                         ; 9865
    SBC #$06                    ; 9866
    ASL A                       ; 9868
    TAX                         ; 9869
    LDA B0AC_987B,X             ; 986A
    STA SndPtr                  ; 986D
    INX                         ; 986F
    LDA B0AC_987B,X             ; 9870
    STA SndPtr+1                ; 9873
    LDX SndCurChannel           ; 9875
    JMP (SndPtr)                ; 9878
B0AC_987B:
; data region $15987B-$15988E (table): sound command jump table at $987B (bank 0AC), 10 words for $E6-$EF: the $C0-$FF dispatch at $9346 (table $9C69, entry 2 = $984C for $Ex) passes the low nibble; values >= 6 index the table at $9863-$9878 with (A & $0F - 6) * 2, then JMP ($00F2)
    .addr B0AC_988F             ; 987B
    .addr B0AC_98A6             ; 987D
    .addr B0AC_98B8             ; 987F
    .addr B0AC_98BC             ; 9881
    .addr B0AC_98EE             ; 9883
    .addr B0AC_9901             ; 9885
    .addr B0AC_9951             ; 9887
    .addr B0AC_9981             ; 9889
    .addr B0AC_998E             ; 988B
    .addr B0AC_9981             ; 988D
B0AC_988F:
; data region $15988F-$1598BB (code): sound command handlers for $E6, $E7, $E8 (entries 0-2 of the jump table $987B, dispatched by JMP ($00F2) after the read at $9863)
    INY                         ; 988F
    LDA (SndStreamPtr),Y        ; 9890
    STA SndChanTempo,X          ; 9892
    LDA SndChanMode,X           ; 9895
    BPL B0AC_98A2               ; 9898
    LDA SndChanTempo,X          ; 989A
    AND #$0F                    ; 989D
    STA SndChanTempo,X          ; 989F
B0AC_98A2:
    INY                         ; 98A2
    JMP ParseCommandsFormat0    ; 98A3
B0AC_98A6:
    INY                         ; 98A6
    LDA (SndStreamPtr),Y        ; 98A7
    STA SndVolEnvelope,X        ; 98A9
    LDA SndChanMode,X           ; 98AC
    AND #$7F                    ; 98AF
    STA SndChanMode,X           ; 98B1
    INY                         ; 98B4
    JMP ParseCommandsFormat0    ; 98B5
B0AC_98B8:
    INY                         ; 98B8
    JMP B0AC_9824               ; 98B9
B0AC_98BC:
    INY                         ; 98BC
    LDA (SndStreamPtr),Y        ; 98BD
    BEQ B0AC_98D6               ; 98BF
    AND #$0F                    ; 98C1
    BEQ B0AC_98E6               ; 98C3
    LDA (SndStreamPtr),Y        ; 98C5
    STA SndAltDuty,X            ; 98C7
    LDA SndChanMode,X           ; 98CA
    ORA #$20                    ; 98CD
    STA SndChanMode,X           ; 98CF
B0AC_98D2:
    INY                         ; 98D2
    JMP ParseCommandsFormat0    ; 98D3
B0AC_98D6:
    LDA SndChanMode,X           ; 98D6
    AND #$DF                    ; 98D9
    STA SndChanMode,X           ; 98DB
    LDA #$00                    ; 98DE
    STA SndAltDuty,X            ; 98E0
    JMP B0AC_98D2               ; 98E3
B0AC_98E6:
    LDA (SndStreamPtr),Y        ; 98E6
    STA SndChanDuty,X           ; 98E8
    JMP B0AC_98D2               ; 98EB
B0AC_98EE:
    INY                         ; 98EE
    LDA (SndStreamPtr),Y        ; 98EF
    BMI B0AC_98FB               ; 98F1
    ASL A                       ; 98F3
B0AC_98F4:
    STA SndTranspose,X          ; 98F4
    INY                         ; 98F7
    JMP ParseCommandsFormat0    ; 98F8
B0AC_98FB:
    ASL A                       ; 98FB
    ORA #$80                    ; 98FC
    JMP B0AC_98F4               ; 98FE
B0AC_9901:
; data region $159901-$15999C (code): sound command handlers for $EB-$EF (entries 5-9 of the jump table $987B, dispatched by JMP ($00F2) after the read at $9863)
    INY                         ; 9901
    LDA (SndStreamPtr),Y        ; 9902
    BEQ B0AC_9945               ; 9904
    SEC                         ; 9906
    SBC #$50                    ; 9907
    STA SndPitchEnvelope,X      ; 9909
    LDA SndChanMode,X           ; 990C
    ORA #$10                    ; 990F
    STA SndChanMode,X           ; 9911
    INY                         ; 9914
    LDA (SndStreamPtr),Y        ; 9915
    AND #$F0                    ; 9917
    LSR A                       ; 9919
    LSR A                       ; 991A
    LSR A                       ; 991B
    LSR A                       ; 991C
    CMP #$00                    ; 991D
    BEQ B0AC_9937               ; 991F
    STA SndPtr                  ; 9921
    DEC SndPtr                  ; 9923
    BEQ B0AC_9934               ; 9925
    LDA SndChanTempo,X          ; 9927
    CLC                         ; 992A
B0AC_992B:
    ADC SndChanTempo,X          ; 992B
    DEC SndPtr                  ; 992E
    BNE B0AC_992B               ; 9930
    BEQ B0AC_9937               ; 9932
B0AC_9934:
    LDA SndChanTempo,X          ; 9934
B0AC_9937:
    STA SndPitchEnvDelaySet,X   ; 9937
    LDA (SndStreamPtr),Y        ; 993A
    AND #$0F                    ; 993C
    STA SndPitchEnvScale,X      ; 993E
    INY                         ; 9941
    JMP ParseCommandsFormat0    ; 9942
B0AC_9945:
    LDA SndChanMode,X           ; 9945
    AND #$EF                    ; 9948
    STA SndChanMode,X           ; 994A
    INY                         ; 994D
    JMP ParseCommandsFormat0    ; 994E
B0AC_9951:
    INY                         ; 9951
    LDA SndChanMode,X           ; 9952
    BPL B0AC_995F               ; 9955
    LDA (SndStreamPtr),Y        ; 9957
    AND #$0F                    ; 9959
    BEQ B0AC_997A               ; 995B
    BNE B0AC_9963               ; 995D
B0AC_995F:
    LDA (SndStreamPtr),Y        ; 995F
    BEQ B0AC_997A               ; 9961
B0AC_9963:
    CMP #$04                    ; 9963
    BCC B0AC_996C               ; 9965
    SEC                         ; 9967
    SBC #$03                    ; 9968
    ORA #$10                    ; 996A
B0AC_996C:
    ORA #$40                    ; 996C
    STA SndEchoMode,X           ; 996E
    LDA #$00                    ; 9971
    STA SndPeriodHistIndex,X    ; 9973
B0AC_9976:
    INY                         ; 9976
    JMP ParseCommandsFormat0    ; 9977
B0AC_997A:
    LDA #$80                    ; 997A
    STA SndEchoMode,X           ; 997C
    BNE B0AC_9976               ; 997F
B0AC_9981:
    INY                         ; 9981
    LDA (SndStreamPtr),Y        ; 9982
    STA SndPeriodOffset,X       ; 9984
    LDA SndChanFlags,X          ; 9987
    INY                         ; 998A
    JMP ParseCommandsFormat0    ; 998B
B0AC_998E:
    INY                         ; 998E
    LDA (SndStreamPtr),Y        ; 998F
    STA SndFrameDivider         ; 9991
    LDA #$00                    ; 9994
    STA SndFrameDivCount        ; 9996
    INY                         ; 9999
    JMP ParseCommandsFormat0    ; 999A
B0AC_999D:
    LDA SndLoopStartLo,X        ; 999D
    STA SndStreamLo,X           ; 99A0
    LDA SndLoopStartHi,X        ; 99A3
    STA SndStreamHi,X           ; 99A6
    JMP B0AC_99DF               ; 99A9
B0AC_99AC:
    INY                         ; 99AC
    LDA (SndStreamPtr),Y        ; 99AD
    CMP #$FF                    ; 99AF
    BNE B0AC_99D5               ; 99B1
    INY                         ; 99B3
    LDA (SndStreamPtr),Y        ; 99B4
    STA SndStreamLo,X           ; 99B6
    STA SndPtr                  ; 99B9
    INY                         ; 99BB
    LDA (SndStreamPtr),Y        ; 99BC
    STA SndStreamHi,X           ; 99BE
    STA SndStreamPtr+1          ; 99C1
    LDA SndPtr                  ; 99C3
    STA SndStreamPtr            ; 99C5
    LDY #$00                    ; 99C7
B0AC_99C9:
    LDA SndChanFlags,X          ; 99C9
    LSR A                       ; 99CC
    BCS B0AC_99D2               ; 99CD
    JMP ParseCommandsFormat0    ; 99CF
B0AC_99D2:
    JMP ParseCommandsFormat1    ; 99D2
B0AC_99D5:
    INC SndLoopCount,X          ; 99D5
    CMP SndLoopCount,X          ; 99D8
    BEQ B0AC_99ED               ; 99DB
    BCS B0AC_999D               ; 99DD
B0AC_99DF:
    LDY #$00                    ; 99DF
    LDA SndStreamLo,X           ; 99E1
    STA SndStreamPtr            ; 99E4
    LDA SndStreamHi,X           ; 99E6
    STA SndStreamPtr+1          ; 99E9
    BNE B0AC_99C9               ; 99EB
B0AC_99ED:
    LDA #$00                    ; 99ED
    STA SndLoopCount,X          ; 99EF
    LDA SndChanFlags,X          ; 99F2
    AND #$F7                    ; 99F5
    STA SndChanFlags,X          ; 99F7
    INY                         ; 99FA
    TYA                         ; 99FB
    CLC                         ; 99FC
    ADC SndStreamPtr            ; 99FD
    STA SndStreamPtr            ; 99FF
    LDA #$00                    ; 9A01
    TAY                         ; 9A03
    ADC SndStreamPtr+1          ; 9A04
    STA SndStreamPtr+1          ; 9A06
    LDA SndChanFlags,X          ; 9A08
    LSR A                       ; 9A0B
    BCS B0AC_9A11               ; 9A0C
    JMP ParseCommandsFormat0    ; 9A0E
B0AC_9A11:
    LDA SndChanFlags,X          ; 9A11
    AND #$FB                    ; 9A14
    STA SndChanFlags,X          ; 9A16
    JMP ParseCommandsFormat1    ; 9A19
RunFlowCommand:
; command byte low nibble $B set loop point, $C clear call flag, $D call/return, $E repeat or jump ($FF + address), $F end (EndChannelSound)
    CMP #$0E                    ; 9A1C
    BEQ B0AC_99AC               ; 9A1E
    BCC B0AC_9A25               ; 9A20
    JMP EndChannelSound         ; 9A22
B0AC_9A25:
    CMP #$0D                    ; 9A25
    BEQ B0AC_9A62               ; 9A27
    CMP #$0C                    ; 9A29
    BEQ B0AC_9A56               ; 9A2B
    CMP #$0B                    ; 9A2D
    BEQ B0AC_9A3C               ; 9A2F
    LDA (SndStreamPtr),Y        ; 9A31
    AND #$0F                    ; 9A33
    STA SndVolumeLimit,X        ; 9A35
    INY                         ; 9A38
    JMP ParseCommandsFormat0    ; 9A39
B0AC_9A3C:
    INY                         ; 9A3C
    TYA                         ; 9A3D
    CLC                         ; 9A3E
    ADC SndStreamPtr            ; 9A3F
    STA SndLoopStartLo,X        ; 9A41
    LDA #$00                    ; 9A44
    ADC SndStreamPtr+1          ; 9A46
    STA SndLoopStartHi,X        ; 9A48
    LDA SndChanFlags,X          ; 9A4B
    ORA #$08                    ; 9A4E
    STA SndChanFlags,X          ; 9A50
    JMP ReadChannelCommands     ; 9A53
B0AC_9A56:
    INY                         ; 9A56
    LDA SndChanFlags,X          ; 9A57
    AND #$DF                    ; 9A5A
    STA SndChanFlags,X          ; 9A5C
    JMP ReadChannelCommands     ; 9A5F
B0AC_9A62:
    LDA SndChanFlags,X          ; 9A62
    AND #$20                    ; 9A65
    BEQ B0AC_9A6C               ; 9A67
    JMP B0AC_9A8A               ; 9A69
B0AC_9A6C:
    JSR ReadChannelPointer      ; 9A6C
    INY                         ; 9A6F
    TYA                         ; 9A70
    CLC                         ; 9A71
    ADC SndStreamPtr            ; 9A72
    STA SndReturnLo,X           ; 9A74
    LDA #$00                    ; 9A77
    TAY                         ; 9A79
    ADC SndStreamPtr+1          ; 9A7A
    STA SndReturnHi,X           ; 9A7C
    LDA SndChanFlags,X          ; 9A7F
    ORA #$20                    ; 9A82
    STA SndChanFlags,X          ; 9A84
    JMP B0AC_99DF               ; 9A87
B0AC_9A8A:
    LDA SndReturnLo,X           ; 9A8A
    STA SndStreamPtr            ; 9A8D
    LDA SndReturnHi,X           ; 9A8F
    STA SndStreamPtr+1          ; 9A92
    LDA SndChanFlags,X          ; 9A94
    AND #$DF                    ; 9A97
    STA SndChanFlags,X          ; 9A99
    LDY #$00                    ; 9A9C
    JMP ReadChannelCommands     ; 9A9E
EndChannelSound:
; clears the channel's sound number $0507,X and jumps through the per-channel stop table at $9C5D
    LDA SndChanSound,X          ; 9AA1
    STA SndScratch              ; 9AA4
    LDA #$00                    ; 9AA6
    STA SndChanSound,X          ; 9AA8
    TXA                         ; 9AAB
    ASL A                       ; 9AAC
    TAX                         ; 9AAD
    LDA B0AC_9C5D,X             ; 9AAE
    STA SndPtr                  ; 9AB1
    INX                         ; 9AB3
    LDA B0AC_9C5D,X             ; 9AB4
    STA SndPtr+1                ; 9AB7
    LDX SndCurChannel           ; 9AB9
    JMP (SndPtr)                ; 9ABC
B0AC_9ABF:
    LDA #$30                    ; 9ABF
    JSR GetApuRegOffset         ; 9AC1
    BCS B0AC_9ACC               ; 9AC4
    STA SQ1_VOL,X               ; 9AC6
    JSR DelayAfterApuWrite      ; 9AC9
B0AC_9ACC:
    LDX SndCurChannel           ; 9ACC
    RTS                         ; 9ACF
SilenceTriangle:
; $4015 = $0B, triangle linear counter 0, $4015 = $0F
    LDA #$0B                    ; 9AD0
    STA SND_CHN                 ; 9AD2
    LDA #$00                    ; 9AD5
    STA TRI_LINEAR              ; 9AD7
    LDA #$0F                    ; 9ADA
    STA SND_CHN                 ; 9ADC
    RTS                         ; 9ADF
B0AC_9AE0:
    LDX SndCurRegOffset         ; 9AE0
    LDA #$30                    ; 9AE3
    STA SQ1_VOL,X               ; 9AE5
    JSR DelayAfterApuWrite      ; 9AE8
    LDA #$7F                    ; 9AEB
    STA SQ1_SWEEP,X             ; 9AED
    JSR DelayAfterApuWrite      ; 9AF0
    LDA SndChanFlags+4          ; 9AF3
    AND #$F9                    ; 9AF6
    STA SndChanFlags+4          ; 9AF8
    STX SndStoppedReg           ; 9AFB
    LDA SndChanSound,X          ; 9AFE
    BEQ B0AC_9B09               ; 9B01
    LDY SndCurRegOffset         ; 9B03
    JSR RewriteSquareRegisters  ; 9B06
B0AC_9B09:
    LDX SndCurChannel           ; 9B09
    RTS                         ; 9B0C
B0AC_9B0D:
; data region $159B0D-$159B0D (code): bank 0AC $9B0D: first byte (LDA opcode) of the noise channel's end routine (LDA #$30 / STA $400C / JSR $9B33 / RTS): entry 3 (word $9B0D at $9C63) of the per-channel end-routine table $9C5D, which the end-of-sound code reads at $9AAE/$9AB4 with X = channel * 2 (TXA / ASL A / TAX at $9AAB) and enters with JMP ($00F2) at $9ABC when the sound on channel 3 (noise) ends; the read flag in the log is only the discarded read after the RTS at $9B0C; the rest is noted at $9B0E
    LDA #$30                    ; 9B0D
    STA NOISE_VOL               ; 9B0F
    JSR DelayAfterApuWrite      ; 9B12
    RTS                         ; 9B15
AdvanceChannelPointer:
; channel data pointer $0525/$052B,X = ($F0) + Y + 1
    INY                         ; 9B16
    TYA                         ; 9B17
    CLC                         ; 9B18
    ADC SndStreamPtr            ; 9B19
    STA SndStreamLo,X           ; 9B1B
    LDA #$00                    ; 9B1E
    ADC SndStreamPtr+1          ; 9B20
    STA SndStreamHi,X           ; 9B22
    RTS                         ; 9B25
ReadChannelPointer:
; channel data pointer $0525/$052B,X = the two bytes after ($F0),Y
    INY                         ; 9B26
    LDA (SndStreamPtr),Y        ; 9B27
    STA SndStreamLo,X           ; 9B29
    INY                         ; 9B2C
    LDA (SndStreamPtr),Y        ; 9B2D
    STA SndStreamHi,X           ; 9B2F
    RTS                         ; 9B32
DelayAfterApuWrite:
; ten NOPs and RTS, called after every APU register write
    NOP                         ; 9B33
    NOP                         ; 9B34
    NOP                         ; 9B35
    NOP                         ; 9B36
    NOP                         ; 9B37
    NOP                         ; 9B38
    NOP                         ; 9B39
    NOP                         ; 9B3A
    NOP                         ; 9B3B
    NOP                         ; 9B3C
    RTS                         ; 9B3D
RunSoundDriver:
; once per frame: UpdatePowerControl, then the request in $05CD ($FF none, $FE HandleStopRequest, else PlayRequestedSound) and UpdateSoundChannels
    JSR UpdatePowerControl      ; 9B3E
    LDA SndRequest              ; 9B41
    CMP #$FF                    ; 9B44
    BEQ B0AC_9B54               ; 9B46
    CMP #$FE                    ; 9B48
    BEQ HandleStopRequest       ; 9B4A
    JSR PlayRequestedSound      ; 9B4C
    LDA #$FF                    ; 9B4F
    STA SndRequest              ; 9B51
B0AC_9B54:
    JSR UpdateSoundChannels     ; 9B54
    RTS                         ; 9B57
HandleStopRequest:
; clears the six channel sound numbers, SilenceApu, UpdateSoundChannels, request $05CD = $FF
    LDA #$00                    ; 9B58
    STA SndChanSound            ; 9B5A
    STA SndChanSound+1          ; 9B5D
    STA SndChanSound+2          ; 9B60
    STA SndChanSound+3          ; 9B63
    STA SndChanSound+4          ; 9B66
    STA SndChanSound+5          ; 9B69
    JSR SilenceApu              ; 9B6C
    JSR UpdateSoundChannels     ; 9B6F
    LDA #$FF                    ; 9B72
    STA SndRequest              ; 9B74
    RTS                         ; 9B77
PlayRequestedSound:
; StartSound with the byte at $9F24 + request $05CD
    LDY SndRequest              ; 9B78
    LDA B0AC_9F24,Y             ; 9B7B
    JSR StartSound              ; 9B7E
    RTS                         ; 9B81
PlayDrumSound:
; sound driver: drum played as a sound effect: number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; Smart Monkey bank 0EC $8CFA
    STA SndPeriodHistHi+2       ; 9B82
    LDA #$3D                    ; 9B85
    JSR SelectSoundStubY        ; 9B87
    LDA SndPeriodHistHi+2       ; 9B8A
    JSR StartSound              ; 9B8D
    TAY                         ; 9B90
    LDA #$07                    ; 9B91
    RTS                         ; 9B93
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; UpdateSoundChannel reloads A right after the call
    LDY #$31                    ; 9B94
    CMP #$32                    ; 9B96
    BEQ B0AC_9BA0               ; 9B98
    CMP #$36                    ; 9B9A
    BEQ B0AC_9BA0               ; 9B9C
    LDY #$3D                    ; 9B9E
B0AC_9BA0:
    LDA #$07                    ; 9BA0
    RTS                         ; 9BA2
UpdatePowerControl:
; CheckPowerSwitch, then UpdateAutoPowerOff
    JSR CheckPowerSwitch        ; 9BA3
    JSR UpdateAutoPowerOff      ; 9BA6
    RTS                         ; 9BA9
CheckPowerSwitch:
; acts when $412C bit 7 differs from the copy in $0FF0 (the menu's power input)
    LDA PowerSwitchState        ; 9BAA
    EOR VT_412C                 ; 9BAD
    AND #$80                    ; 9BB0
    BEQ B0AC_9BE8               ; 9BB2
    LDA VT_412C                 ; 9BB4
    AND #$80                    ; 9BB7
    STA PowerSwitchState        ; 9BB9
    LDA PowerSwitchState        ; 9BBC
    AND #$80                    ; 9BBF
    BNE B0AC_9BE2               ; 9BC1
    LDA PowerPressTime          ; 9BC3
    CMP PowerShortPress         ; 9BC6
    BCS B0AC_9BCE               ; 9BC9
    JMP ReturnToMenu            ; 9BCB
B0AC_9BCE:
    LDA #$04                    ; 9BCE
    STA VT_411C                 ; 9BD0
    LDA #$00                    ; 9BD3
    STA WarmBootSignature       ; 9BD5
    STA WarmBootSignature+1     ; 9BD8
    STA WarmBootSignature+2     ; 9BDB
    STA WarmBootSignature+3     ; 9BDE
    RTS                         ; 9BE1
B0AC_9BE2:
    LDA #$00                    ; 9BE2
    STA PowerPressTime          ; 9BE4
    RTS                         ; 9BE7
B0AC_9BE8:
    LDA PowerSwitchState        ; 9BE8
    BEQ B0AC_9BF7               ; 9BEB
    LDA PowerPressTime          ; 9BED
    CMP #$FF                    ; 9BF0
    BEQ B0AC_9BF7               ; 9BF2
    INC PowerPressTime          ; 9BF4
B0AC_9BF7:
    RTS                         ; 9BF7
UpdateAutoPowerOff:
; while $412C bit 7 is clear: any held button (PadHeld) resets the idle counter $0FF2/$0FF3, else counts it up and compares it with $0FF6/$0FF7 (then $411C = 4, warm-boot signature cleared)
    LDA VT_412C                 ; 9BF8
    AND #$80                    ; 9BFB
    BNE B0AC_9C42               ; 9BFD
    LDA PadHeld                 ; 9BFF
    BEQ B0AC_9C0C               ; 9C01
    LDA #$00                    ; 9C03
    STA IdleTimer               ; 9C05
    STA IdleTimer+1             ; 9C08
    RTS                         ; 9C0B
B0AC_9C0C:
    LDA IdleTimer               ; 9C0C
    CLC                         ; 9C0F
    ADC #$01                    ; 9C10
    STA IdleTimer               ; 9C12
    LDA IdleTimer+1             ; 9C15
    ADC #$00                    ; 9C18
    STA IdleTimer+1             ; 9C1A
    LDA IdleTimer+1             ; 9C1D
    CMP IdleLimit+1             ; 9C20
    BCC B0AC_9C42               ; 9C23
    BNE B0AC_9C2F               ; 9C25
    LDA IdleTimer               ; 9C27
    CMP IdleLimit               ; 9C2A
    BCC B0AC_9C42               ; 9C2D
B0AC_9C2F:
    LDA #$04                    ; 9C2F
    STA VT_411C                 ; 9C31
    LDA #$00                    ; 9C34
    STA WarmBootSignature       ; 9C36
    STA WarmBootSignature+1     ; 9C39
    STA WarmBootSignature+2     ; 9C3C
    STA WarmBootSignature+3     ; 9C3F
B0AC_9C42:
    RTS                         ; 9C42
B0AC_9C43:
; data region $159C43-$159C43 (table): bank 0AC $9C43: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $9C43, read by LDA $9C43,X at $93B0 in the noise-channel note routine $9395 with X = the high nibble of the stream byte (four LSR at $9397, TAX at $93AA; nibble $F returns at $93A4 and $C at $93A9, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $9B82 at $93BA starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $9C42 sets it too; entries 1-11 are noted at $9C44
    .byte $01
; data region $159C44-$159C4E (table): noise-note to sound number table at $9C43 (bank 0AC), 12 entries: LDA $9C43,X at $93B0 with X = high nibble of a noise-channel byte (0-B; $C is a rest, $D-$F are commands); same driver and layout as Get It Right ($933F)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B0AC_9C4F:
    .byte $00,$04,$08,$0C,$00,$0C
B0AC_9C55:
    .addr StepVolumeEnvelope    ; 9C55
; data region $159C57-$159C58 (table): sound jump table at $9C55, 4 words indexed by channel flags $0513,X & $06 (read at $9086, then JMP ($00F2))
    .addr B0AC_917D             ; 9C57
    .addr B0AC_9191             ; 9C59
    .addr B0AC_91E2             ; 9C5B
B0AC_9C5D:
; data region $159C5D-$159C64 (table): per-channel end-of-sound jump table at $9C5D, 6 words for channels 0-5 (channel*2, read at $9AAE)
    .addr B0AC_9ABF             ; 9C5D
    .addr B0AC_9ABF             ; 9C5F
    .addr SilenceTriangle       ; 9C61
    .addr B0AC_9B0D             ; 9C63
    .addr B0AC_9AE0             ; 9C65
    .addr B0AC_9ABF             ; 9C67
B0AC_9C69:
    .addr B0AC_97BC             ; 9C69
    .addr B0AC_97E6             ; 9C6B
    .addr B0AC_984C             ; 9C6D
    .addr RunFlowCommand        ; 9C6F
B0AC_9C71:
; data region $159C71-$159CB8 (table): note period table, 36 words: read at $960B (base $9C89, note*2 + transpose) and at $95A6 (negative transpose, base $9C71)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B0AC_9C89:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B0AC_9CB9:
; data region $159CB9-$159CCC (sound): sound headers of sounds 1-5 (channel count - 1, then channel and stream pointer), pointed at by entries 1-5 of the sound pointer table $9F54; the drum sounds that noise notes 0-4 select through the table $9C43
    .byte $00,$05
    .addr B0AC_9F07             ; 9CBB
B0AC_9CBD:
    .byte $00,$05
    .addr B0AC_9F07             ; 9CBF
B0AC_9CC1:
    .byte $00,$05
    .addr B0AC_9F0D             ; 9CC3
B0AC_9CC5:
    .byte $00,$05
    .addr B0AC_9F1A             ; 9CC7
B0AC_9CC9:
    .byte $00,$05
    .addr B0AC_9F1A             ; 9CCB
B0AC_9CCD:
; data region $159CCD-$159E27 (table): envelope pointer table ($9CCD, 49 words, up to the first record) and the 49 envelope records it points at (contiguous up to $9E96, each ending with $FF or $FE count), read through ($F2),Y by the volume and pitch envelope code ($90D6)
    .addr B0AC_9D2F             ; 9CCD
    .addr B0AC_9D35             ; 9CCF
    .addr B0AC_9D3B             ; 9CD1
    .addr B0AC_9D41             ; 9CD3
    .addr B0AC_9D47             ; 9CD5
    .addr B0AC_9D4E             ; 9CD7
    .addr B0AC_9D54             ; 9CD9
    .addr B0AC_9D5A             ; 9CDB
    .addr B0AC_9D60             ; 9CDD
    .addr B0AC_9D67             ; 9CDF
    .addr B0AC_9D6B             ; 9CE1
    .addr B0AC_9D71             ; 9CE3
    .addr B0AC_9D77             ; 9CE5
    .addr B0AC_9D81             ; 9CE7
    .addr B0AC_9D87             ; 9CE9
    .addr B0AC_9D8D             ; 9CEB
    .addr B0AC_9D92             ; 9CED
    .addr B0AC_9D99             ; 9CEF
    .addr B0AC_9DA0             ; 9CF1
    .addr B0AC_9DA6             ; 9CF3
    .addr B0AC_9DAB             ; 9CF5
    .addr B0AC_9DB1             ; 9CF7
    .addr B0AC_9DB8             ; 9CF9
    .addr B0AC_9DBE             ; 9CFB
    .addr B0AC_9DC5             ; 9CFD
    .addr B0AC_9DCB             ; 9CFF
    .addr B0AC_9DD4             ; 9D01
    .addr B0AC_9DD9             ; 9D03
    .addr B0AC_9DE0             ; 9D05
    .addr B0AC_9DE6             ; 9D07
    .addr B0AC_9DED             ; 9D09
    .addr B0AC_9DF3             ; 9D0B
    .addr B0AC_9DF9             ; 9D0D
    .addr B0AC_9E02             ; 9D0F
    .addr B0AC_9E0A             ; 9D11
    .addr B0AC_9E10             ; 9D13
    .addr B0AC_9E15             ; 9D15
    .addr B0AC_9E1B             ; 9D17
    .addr B0AC_9E22             ; 9D19
    .addr B0AC_9E29             ; 9D1B
    .addr B0AC_9E2F             ; 9D1D
    .addr B0AC_9E36             ; 9D1F
    .addr B0AC_9E45             ; 9D21
    .addr B0AC_9E54             ; 9D23
    .addr B0AC_9E63             ; 9D25
    .addr B0AC_9E72             ; 9D27
    .addr B0AC_9E77             ; 9D29
    .addr B0AC_9E78             ; 9D2B
    .addr B0AC_9E88             ; 9D2D
B0AC_9D2F:
    .byte $14,$25,$34,$30,$11,$FF
B0AC_9D35:
    .byte $16,$25,$34,$30,$11,$FF
B0AC_9D3B:
    .byte $15,$16,$15,$14,$13,$FF
B0AC_9D41:
    .byte $14,$25,$34,$43,$52,$FF
B0AC_9D47:
    .byte $18,$17,$16,$15,$14,$13,$FF
B0AC_9D4E:
    .byte $14,$25,$36,$35,$34,$FF
B0AC_9D54:
    .byte $17,$28,$37,$30,$12,$FF
B0AC_9D5A:
    .byte $17,$16,$15,$14,$13,$FF
B0AC_9D60:
    .byte $14,$15,$16,$15,$14,$13,$FF
B0AC_9D67:
    .byte $16,$25,$34,$FF
B0AC_9D6B:
    .byte $16,$15,$34,$43,$52,$FF
B0AC_9D71:
    .byte $14,$14,$34,$43,$52,$FF
B0AC_9D77:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B0AC_9D81:
    .byte $16,$15,$34,$43,$52,$FF
B0AC_9D87:
    .byte $1A,$24,$23,$12,$11,$FF
B0AC_9D8D:
    .byte $19,$25,$34,$43,$FF
B0AC_9D92:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B0AC_9D99:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B0AC_9DA0:
    .byte $16,$15,$24,$33,$43,$FF
B0AC_9DA6:
    .byte $17,$15,$14,$43,$FF
B0AC_9DAB:
    .byte $1B,$16,$25,$34,$43,$FF
B0AC_9DB1:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B0AC_9DB8:
    .byte $19,$16,$25,$34,$43,$FF
B0AC_9DBE:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B0AC_9DC5:
    .byte $16,$16,$15,$14,$13,$FF
B0AC_9DCB:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B0AC_9DD4:
    .byte $18,$35,$24,$13,$FF
B0AC_9DD9:
    .byte $17,$16,$35,$34,$33,$12,$FF
B0AC_9DE0:
    .byte $15,$16,$15,$14,$13,$FF
B0AC_9DE6:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B0AC_9DED:
    .byte $1A,$18,$17,$16,$15,$FF
B0AC_9DF3:
    .byte $18,$16,$25,$34,$43,$FF
B0AC_9DF9:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B0AC_9E02:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B0AC_9E0A:
    .byte $16,$15,$24,$33,$42,$FF
B0AC_9E10:
    .byte $14,$25,$34,$43,$FF
B0AC_9E15:
    .byte $15,$27,$16,$15,$14,$FF
B0AC_9E1B:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B0AC_9E22:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B0AC_9E29:
    .byte $14,$16,$15,$14,$13,$FF
B0AC_9E2F:
    .byte $14,$14,$35,$44,$53,$42,$FF
B0AC_9E36:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B0AC_9E45:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B0AC_9E54:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B0AC_9E63:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B0AC_9E72:
    .byte $FB,$10,$17,$FE,$FF
B0AC_9E77:
    .byte $FF
B0AC_9E78:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B0AC_9E88:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B0AC_9E97:
    .byte $0F
B0AC_9E98:
    .byte $00
B0AC_9E99:
    .byte $05
B0AC_9E9A:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B0AC_9F07:
    .byte $01,$45,$24,$21,$11,$FF
B0AC_9F0D:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B0AC_9F1A:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B0AC_9F24:
    .byte $28
; data region $159F25-$159F32 (table): DMC sample table at $9E97, 4 bytes ($4010-$4013) per entry, read at $9400 with X = (noise note 0-B + $0584 (3, $0F or $1B)) * 4 or (sound - $35) * 4 for sounds $37-$3B: entries 0-$26; the last entries overlap the request table at $9F24
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36
; data region $159F33-$159F33 (unused): entry $0F (sound $37) of the request-to-sound table $9F24 read by PlayRequestedSound (LDA $9F24,Y at $9B7B, Y = SndRequest $05CD): the game only writes requests $00, $10, $12-$15 (LDA #/STA $05CD at $A298-$C70D) and $FE/$FF
    .byte $37,$06,$07,$08,$09,$0A,$0B
; data region $159F3A-$159F53 (unused): entries $16-$2F (sounds $0C-$25) of the request-to-sound table $9F24: never requested (requests written are $00, $10, $12-$15); the sound pointer table entries for sounds $0C-$27 are $0000
    .byte $0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B
    .byte $1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B0AC_9F54:
; data region $159F54-$159F55 (unused): entry 0 ($0000) of the sound pointer table $9F54 (read at $8EEA/$8EF0 in StartSound with sound*2): sound 0 is never started (the request table holds $06-$37 and the drum table $9C43 holds $01-$05 and $37-$3B)
    .byte $00,$00
; data region $159F56-$159F5F (table): sound pointer table at $9F54 (read at $8EEA in StartSound), entries 1-5: the drum sounds selected by noise notes through the table $9C43
    .addr B0AC_9CB9             ; 9F56
    .addr B0AC_9CBD             ; 9F58
    .addr B0AC_9CC1             ; 9F5A
    .addr B0AC_9CC5             ; 9F5C
    .addr B0AC_9CC9             ; 9F5E
    .addr LFD83                 ; 9F60
    .addr LFDA1                 ; 9F62
    .addr LFDB9                 ; 9F64
    .addr LFD99                 ; 9F66
    .addr LFF6F                 ; 9F68
    .addr LFE2F                 ; 9F6A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr LFE4E                 ; 9FA4
; data region $159FA6-$159FCB (unused): entries $29-$3B ($0000 words) of the sound pointer table $9F54: sounds $29-$36 are never started (only request 0 gives a sound of $28 or more below $37) and StartSound sends $37 and up to PlayDmcSample before reading the table
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00
; data region $159FCC-$159FFF (other): $00 fill after the sound pointer table to the end of bank 0AC (52 bytes)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
