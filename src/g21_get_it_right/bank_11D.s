; Get it Right -- bank $11D, file $23A000-$23BFFF, CPU $8000-$9FFF
; code 3389 bytes, CPU data 2938, graphics 0, untouched 3222
.segment "BANK_11D"

; data region $23A000-$23A000 (unused): bank 11D $8000: bank number byte ($0D, the bank's index in the module); the sprite frame table follows at $8001; nothing reads it
    .byte $0D
B11D_8001:
; data region $23A001-$23A040 (table): frame pointer table at $8001 (bank 11D, 32 entries up to the first record), read by DrawObject/DrawSpriteByIndex
    .addr B11D_8041             ; 8001
    .addr B11D_806D             ; 8003
    .addr B11D_8099             ; 8005
    .addr B11D_80C5             ; 8007
    .addr B11D_80F1             ; 8009
    .addr B11D_811D             ; 800B
    .addr B11D_8155             ; 800D
    .addr B11D_818D             ; 800F
    .addr B11D_81C5             ; 8011
    .addr B11D_81FD             ; 8013
    .addr B11D_8235             ; 8015
    .addr B11D_8279             ; 8017
    .addr B11D_82BD             ; 8019
    .addr B11D_8301             ; 801B
    .addr B11D_8345             ; 801D
    .addr B11D_8389             ; 801F
    .addr B11D_83AD             ; 8021
    .addr B11D_83C5             ; 8023
    .addr B11D_83DD             ; 8025
    .addr B11D_83F5             ; 8027
    .addr B11D_840D             ; 8029
    .addr B11D_8425             ; 802B
    .addr B11D_843D             ; 802D
    .addr B11D_8455             ; 802F
    .addr B11D_846D             ; 8031
    .addr B11D_8485             ; 8033
    .addr B11D_849D             ; 8035
    .addr B11D_84B5             ; 8037
    .addr B11D_84CD             ; 8039
    .addr B11D_84E5             ; 803B
    .addr B11D_84FD             ; 803D
    .addr B11D_8521             ; 803F
B11D_8041:
; data region $23A041-$23A052 (sprite): frame record $8041 (entry 0) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 8043
    .byte $00,$00,$00,$00,$00,$00,$08,$0B,$08,$0D,$08,$0B,$08,$0D
; data region $23A053-$23A053 (unused): byte +$12 ($A1) of the frame record at $8041 (frame 0 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$06,$F8,$F5,$00,$00,$F8,$FD,$01,$00,$F8,$05,$02,$00,$00,$F5
    .byte $03,$00,$00,$FD,$04,$00,$00,$05,$05,$00
B11D_806D:
; data region $23A06D-$23A07E (sprite): frame record $806D (entry 1) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 806F
    .byte $00,$00,$00,$00,$00,$00,$08,$0B,$08,$0D,$08,$0B,$08,$0D
; data region $23A07F-$23A07F (unused): byte +$12 ($A1) of the frame record at $806D (frame 1 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$06,$F8,$F5,$06,$00,$F8,$FD,$07,$00,$F8,$05,$08,$00,$00,$F5
    .byte $09,$00,$00,$FD,$0A,$00,$00,$05,$0B,$00
B11D_8099:
; data region $23A099-$23A0AA (sprite): frame record $8099 (entry 2) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 809B
    .byte $00,$00,$00,$00,$00,$00,$08,$0B,$08,$0D,$08,$0B,$08,$0D
; data region $23A0AB-$23A0AB (unused): byte +$12 ($A1) of the frame record at $8099 (frame 2 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$06,$F8,$F5,$0C,$00,$F8,$FD,$0D,$00,$F8,$05,$0E,$00,$00,$F5
    .byte $0F,$00,$00,$FD,$10,$00,$00,$05,$11,$00
B11D_80C5:
; data region $23A0C5-$23A0D6 (sprite): frame record $80C5 (entry 3) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 80C7
    .byte $00,$00,$00,$00,$00,$00,$08,$0B,$08,$0D,$08,$0B,$08,$0D
; data region $23A0D7-$23A0D7 (unused): byte +$12 ($A1) of the frame record at $80C5 (frame 3 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$06,$F8,$F5,$12,$00,$F8,$FD,$13,$00,$F8,$05,$14,$00,$00,$F5
    .byte $15,$00,$00,$FD,$16,$00,$00,$05,$17,$00
B11D_80F1:
; data region $23A0F1-$23A102 (sprite): frame record $80F1 (entry 4) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 80F3
    .byte $00,$00,$00,$00,$00,$00,$08,$0B,$08,$0D,$08,$0B
B11D_8101:
    .byte $08
B11D_8102:
    .byte $0D
; data region $23A103-$23A103 (unused): byte +$12 ($A1) of the frame record at $80F1 (frame 4 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$06,$F8,$F5,$18,$00,$F8,$FD,$19,$00,$F8,$05,$1A,$00,$00,$F5
    .byte $1B,$00,$00,$FD,$1C,$00,$00,$05,$1D,$00
B11D_811D:
    .byte $00,$00
    .addr B11D_8545             ; 811F
    .byte $00,$00,$00,$00,$00,$00,$18,$0B,$08,$0D,$18,$0B,$08,$0D
; data region $23A12F-$23A12F (unused): byte +$12 ($A1) of the frame record at $811D (frame 5 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$09,$F0,$F5,$1E,$00,$F0,$FD,$1F,$00,$F0,$05,$20,$00,$F8,$F5
    .byte $21,$00,$F8,$FD,$22,$00,$F8,$05,$23,$00,$00,$F5,$24,$00,$00,$FD
    .byte $25,$00,$00,$05,$26,$00
B11D_8155:
; data region $23A155-$23A166 (sprite): frame record $8155 (entry 6) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 8157
    .byte $00,$00,$00,$00,$00,$00,$18,$0B,$08,$0D,$18,$0B,$08,$0D
; data region $23A167-$23A167 (unused): byte +$12 ($A1) of the frame record at $8155 (frame 6 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$09,$F0,$F5,$27,$00,$F0,$FD,$28,$00,$F0,$05,$29,$00,$F8,$F5
    .byte $2A,$00,$F8,$FD,$2B,$00,$F8,$05,$2C,$00,$00,$F5,$2D,$00,$00,$FD
    .byte $2E,$00,$00,$05,$2F,$00
B11D_818D:
; data region $23A18D-$23A19E (sprite): frame record $818D (entry 7) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 818F
    .byte $00,$00,$00,$00,$00,$00,$18,$0B,$08,$0D,$18,$0B,$08,$0D
; data region $23A19F-$23A19F (unused): byte +$12 ($A1) of the frame record at $818D (frame 7 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$09,$F0,$F5,$30,$00,$F0,$FD,$31,$00,$F0,$05,$32,$00,$F8,$F5
    .byte $33,$00,$F8,$FD,$34,$00,$F8,$05,$35,$00,$00,$F5,$36,$00,$00,$FD
    .byte $37,$00,$00,$05,$38,$00
B11D_81C5:
; data region $23A1C5-$23A1D6 (sprite): frame record $81C5 (entry 8) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 81C7
    .byte $00,$00,$00,$00,$00,$00,$18,$0B,$08,$0D,$18,$0B,$08,$0D
; data region $23A1D7-$23A1D7 (unused): byte +$12 ($A1) of the frame record at $81C5 (frame 8 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$09,$F0,$F5,$39,$00,$F0,$FD,$3A,$00,$F0,$05,$3B,$00,$F8,$F5
    .byte $3C,$00,$F8,$FD,$3D,$00,$F8,$05,$3E,$00,$00,$F5,$3F,$00,$00,$FD
    .byte $40,$00,$00,$05,$41,$00
B11D_81FD:
; data region $23A1FD-$23A20E (sprite): frame record $81FD (entry 9) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 81FF
    .byte $00,$00,$00,$00,$00,$00,$18,$0B,$08,$0D,$18,$0B,$08,$0D
; data region $23A20F-$23A20F (unused): byte +$12 ($A1) of the frame record at $81FD (frame 9 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$09,$F0,$F5,$42,$00,$F0,$FD,$43,$00,$F0,$05,$44,$00,$F8,$F5
    .byte $45,$00,$F8,$FD,$46,$00,$F8,$05,$47,$00,$00,$F5,$48,$00,$00,$FD
    .byte $49,$00,$00,$05,$4A,$00
B11D_8235:
; data region $23A235-$23A246 (sprite): frame record $8235 (entry 10) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 8237
    .byte $00,$00,$00,$00,$00,$00,$18,$0B,$08,$0D,$18,$0B,$08,$0D
; data region $23A247-$23A247 (unused): byte +$12 ($A1) of the frame record at $8235 (frame 10 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$0C,$E8,$F5,$4B,$00,$E8,$FD,$4C,$00,$E8,$05,$4D,$00,$F0,$F5
    .byte $4E,$00,$F0,$FD,$4F,$00,$F0,$05,$50,$00,$F8,$F5,$51,$00,$F8,$FD
    .byte $52,$00,$F8,$05,$53,$00,$00,$F5,$54,$00,$00,$FD,$55,$00,$00,$05
    .byte $56,$00
B11D_8279:
; data region $23A279-$23A28A (sprite): frame record $8279 (entry 11) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 827B
    .byte $00,$00,$00,$00,$00,$00,$18,$0B,$08,$0D,$18,$0B,$08,$0D
; data region $23A28B-$23A28B (unused): byte +$12 ($A1) of the frame record at $8279 (frame 11 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$0C,$E8,$F5,$57,$00,$E8,$FD,$58,$00,$E8,$05,$59,$00,$F0,$F5
    .byte $5A,$00,$F0,$FD,$5B,$00,$F0,$05,$5C,$00,$F8,$F5,$5D,$00,$F8,$FD
    .byte $5E,$00,$F8,$05,$5F,$00,$00,$F5,$60,$00,$00,$FD,$61,$00,$00,$05
    .byte $62,$00
B11D_82BD:
; data region $23A2BD-$23A2CE (sprite): frame record $82BD (entry 12) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 82BF
    .byte $00,$00,$00,$00,$00,$00,$18,$0B,$08,$0D,$18,$0B,$08,$0D
; data region $23A2CF-$23A2CF (unused): byte +$12 ($A1) of the frame record at $82BD (frame 12 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$0C,$E8,$F5,$63,$00,$E8,$FD,$64,$00,$E8,$05,$65,$00,$F0,$F5
    .byte $66,$00,$F0,$FD,$67,$00,$F0,$05,$68,$00,$F8,$F5,$69,$00,$F8,$FD
    .byte $6A,$00,$F8,$05,$6B,$00,$00,$F5,$6C,$00,$00,$FD,$6D,$00,$00,$05
    .byte $6E,$00
B11D_8301:
; data region $23A301-$23A312 (sprite): frame record $8301 (entry 13) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 8303
    .byte $00,$00,$00,$00,$00,$00,$18,$0B,$08,$0D,$18,$0B,$08,$0D
; data region $23A313-$23A313 (unused): byte +$12 ($A1) of the frame record at $8301 (frame 13 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$0C,$E8,$F5,$6F,$00,$E8,$FD,$70,$00,$E8,$05,$71,$00,$F0,$F5
    .byte $72,$00,$F0,$FD,$73,$00,$F0,$05,$74,$00,$F8,$F5,$75,$00,$F8,$FD
    .byte $76,$00,$F8,$05,$77,$00,$00,$F5,$78,$00,$00,$FD,$79,$00,$00,$05
    .byte $7A,$00
B11D_8345:
; data region $23A345-$23A356 (sprite): frame record $8345 (entry 14) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 8347
    .byte $00,$00,$00,$00,$00,$00,$18,$0B,$08,$0D,$18,$0B,$08,$0D
; data region $23A357-$23A357 (unused): byte +$12 ($A1) of the frame record at $8345 (frame 14 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$0C,$E8,$F5,$7B,$00,$E8,$FD,$7C,$00,$E8,$05,$7D,$00,$F0,$F5
    .byte $7E,$00,$F0,$FD,$7F,$00,$F0,$05,$80,$00,$F8,$F5,$81,$00,$F8,$FD
    .byte $82,$00,$F8,$05,$83,$00,$00,$F5,$84,$00,$00,$FD,$85,$00,$00,$05
    .byte $86,$00
B11D_8389:
; data region $23A389-$23A39A (sprite): frame record $8389 (entry 15) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 838B
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10
; data region $23A39B-$23A39B (unused): byte +$12 ($A1) of the frame record at $8389 (frame 15 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1
; data region $23A39C-$23A3AC (sprite): frame record $8389 (entry 15) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$00,$00,$87,$00,$00,$08,$88,$00,$08,$00,$89,$00,$08,$08,$8A
    .byte $00
B11D_83AD:
; data region $23A3AD-$23A3BE (sprite): frame record $83AD (entry 16) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B11D_8565             ; 83B3
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $23A3BF-$23A3BF (unused): byte +$12 ($A1) of the frame record at $83AD (frame 16 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1
; data region $23A3C0-$23A3C4 (sprite): frame record $83AD (entry 16) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$FC,$FC,$8B,$02
B11D_83C5:
; data region $23A3C5-$23A3D6 (sprite): frame record $83C5 (entry 17) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B11D_8565             ; 83CB
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $23A3D7-$23A3D7 (unused): byte +$12 ($A1) of the frame record at $83C5 (frame 17 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1
; data region $23A3D8-$23A3DC (sprite): frame record $83C5 (entry 17) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$FC,$FC,$8C,$02
B11D_83DD:
; data region $23A3DD-$23A3EE (sprite): frame record $83DD (entry 18) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B11D_8565             ; 83E3
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $23A3EF-$23A3EF (unused): byte +$12 ($A1) of the frame record at $83DD (frame 18 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1
; data region $23A3F0-$23A3F4 (sprite): frame record $83DD (entry 18) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$FC,$FC,$8D,$02
B11D_83F5:
; data region $23A3F5-$23A406 (sprite): frame record $83F5 (entry 19) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B11D_8565             ; 83FB
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $23A407-$23A407 (unused): byte +$12 ($A1) of the frame record at $83F5 (frame 19 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$01,$FC,$FC,$8E,$02
B11D_840D:
; data region $23A40D-$23A41E (sprite): frame record $840D (entry 20) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B11D_8565             ; 8413
    .byte $00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $23A41F-$23A41F (unused): byte +$12 ($A1) of the frame record at $840D (frame 20 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$01,$00,$00,$8F,$02
B11D_8425:
; data region $23A425-$23A436 (sprite): frame record $8425 (entry 21) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B11D_8565             ; 842B
    .byte $00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $23A437-$23A437 (unused): byte +$12 ($A1) of the frame record at $8425 (frame 21 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$01,$00,$00,$90,$02
B11D_843D:
; data region $23A43D-$23A44E (sprite): frame record $843D (entry 22) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B11D_8565             ; 8443
    .byte $00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $23A44F-$23A44F (unused): byte +$12 ($A1) of the frame record at $843D (frame 22 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$01,$00,$00,$91,$02
B11D_8455:
; data region $23A455-$23A466 (sprite): frame record $8455 (entry 23) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B11D_8565             ; 845B
    .byte $00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $23A467-$23A467 (unused): byte +$12 ($A1) of the frame record at $8455 (frame 23 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$01,$00,$00,$92,$02
B11D_846D:
; data region $23A46D-$23A47E (sprite): frame record $846D (entry 24) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B11D_8565             ; 8473
    .byte $00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $23A47F-$23A47F (unused): byte +$12 ($A1) of the frame record at $846D (frame 24 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$01,$00,$00,$93,$02
B11D_8485:
; data region $23A485-$23A496 (sprite): frame record $8485 (entry 25) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B11D_8565             ; 848B
    .byte $00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $23A497-$23A497 (unused): byte +$12 ($A1) of the frame record at $8485 (frame 25 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$01,$00,$00,$94,$02
B11D_849D:
; data region $23A49D-$23A4AE (sprite): frame record $849D (entry 26) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B11D_8565             ; 84A3
    .byte $00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $23A4AF-$23A4AF (unused): byte +$12 ($A1) of the frame record at $849D (frame 26 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$01,$00,$00,$95,$02
B11D_84B5:
; data region $23A4B5-$23A4C6 (sprite): frame record $84B5 (entry 27) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B11D_8565             ; 84BB
    .byte $00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $23A4C7-$23A4C7 (unused): byte +$12 ($A1) of the frame record at $84B5 (frame 27 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$01,$00,$00,$96,$02
B11D_84CD:
; data region $23A4CD-$23A4DE (sprite): frame record $84CD (entry 28) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B11D_8565             ; 84D3
    .byte $00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $23A4DF-$23A4DF (unused): byte +$12 ($A1) of the frame record at $84CD (frame 28 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$01,$00,$00,$97,$02
B11D_84E5:
; data region $23A4E5-$23A4F6 (sprite): frame record $84E5 (entry 29) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B11D_8565             ; 84EB
    .byte $00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $23A4F7-$23A4F7 (unused): byte +$12 ($A1) of the frame record at $84E5 (frame 29 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$01,$00,$00,$98,$02
B11D_84FD:
; data region $23A4FD-$23A50E (sprite): frame record $84FD (entry 30) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 84FF
    .byte $00,$00,$00,$00,$00,$00,$00,$06,$10,$0A,$00,$06,$10,$0A
; data region $23A50F-$23A50F (unused): byte +$12 ($A1) of the frame record at $84FD (frame 30 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$04,$00,$FA,$99,$00,$00,$02,$9A,$00,$08,$FA,$9B,$00,$08,$02
    .byte $9C,$00
B11D_8521:
; data region $23A521-$23A532 (sprite): frame record $8521 (entry 31) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B11D_8545             ; 8523
    .byte $00,$00,$00,$00,$00,$00,$00,$06,$10,$0A,$00,$06,$10,$0A
; data region $23A533-$23A533 (unused): byte +$12 ($A1) of the frame record at $8521 (frame 31 of the table at $8001 in bank 11D): the field between the hitbox bytes +$0A-$11 (SetObjectHitbox $FB0F) and the sprite count +$13 (DrawSpriteRecord $FC63, LDY #$13); no routine of the module reads +$12 of a frame record (no LDY #$12 in its code), and no recording read it
    .byte $A1,$04,$00,$FA,$9D,$00,$00,$02,$9E,$00,$08,$FA,$9F,$00,$08,$02
    .byte $A0,$00
B11D_8545:
    .byte $0E,$03,$11,$21,$26,$09,$19,$2A,$06,$14,$04,$24,$16,$17,$27,$28
    .byte $26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26
B11D_8565:
    .byte $0E,$20,$2D,$37,$38,$00,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26
    .byte $26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26
StopAllSound:
; clears the six channel priorities $0507-$050C and $056A, then SilenceApu
    LDA #$00                    ; 8585
    STX SndPtr                  ; 8587
    TAX                         ; 8589
B11D_858A:
    STA SndChanSound,X          ; 858A
    INX                         ; 858D
    CPX #$06                    ; 858E
    BCC B11D_858A               ; 8590
    STA SndFrameDivider         ; 8592
    LDX SndPtr                  ; 8595
SilenceApu:
; triangle linear 0, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; 8597
    STA SND_CHN                 ; 8599
    LDA #$00                    ; 859C
    STA TRI_LINEAR              ; 859E
    LDA #$0F                    ; 85A1
    STA SND_CHN                 ; 85A3
    LDA #$30                    ; 85A6
    STA SQ1_VOL                 ; 85A8
    JSR ApuWriteDelay           ; 85AB
    STA SQ2_VOL                 ; 85AE
    JSR ApuWriteDelay           ; 85B1
    STA NOISE_VOL               ; 85B4
    JSR ApuWriteDelay           ; 85B7
    LDA #$7F                    ; 85BA
    JSR ApuWriteDelay           ; 85BC
    STA SQ1_SWEEP               ; 85BF
    JSR ApuWriteDelay           ; 85C2
    STA SQ2_SWEEP               ; 85C5
    RTS                         ; 85C8
StartSound:
; A = sound: for each channel in its header whose priority $0507,X is not higher, sets the stream pointer $0525/$052B and resets the channel
    STA SndCurSound             ; 85C9
    CMP #$37                    ; 85CC
    BCC B11D_85D3               ; 85CE
    JMP PlayDmcSample           ; 85D0
B11D_85D3:
    CMP #$28                    ; 85D3
    BCC B11D_85DA               ; 85D5
    JSR StopAllSound            ; 85D7
B11D_85DA:
    JMP B11D_85DD               ; 85DA
B11D_85DD:
    STX SndScratch              ; 85DD
    STY SndScratch+1            ; 85DF
    LDA SndCurSound             ; 85E1
    ASL A                       ; 85E4
    TAY                         ; 85E5
    LDA B11D_9650,Y             ; 85E6
    STA SndHeaderPtr            ; 85E9
    INY                         ; 85EB
    LDA B11D_9650,Y             ; 85EC
    STA SndHeaderPtr+1          ; 85EF
    LDY #$00                    ; 85F1
    LDA (SndHeaderPtr),Y        ; 85F3
    STA SndTrackCount           ; 85F5
B11D_85F7:
    INY                         ; 85F7
    LDA (SndHeaderPtr),Y        ; 85F8
    TAX                         ; 85FA
    LDA SndCurSound             ; 85FB
    CMP SndChanSound,X          ; 85FE
    BCS B11D_8608               ; 8601
    INY                         ; 8603
    INY                         ; 8604
; data region $23A605-$23A605 (code): bank 11D $8605: opcode of JMP $866E at $8605 in the sound start routine, straight-line code after INY at $8604 (decoded code), on the not-taken side of BCS $8608 at $8601 (CMP $0507,X at $85FE: the channel is playing a sound with a higher number, so the new one skips it; never the case in the recordings); the read flag in the log is only the discarded read of the page-crossing BEQ at $86FC; the bytes after it are noted at $8606
    JMP B11D_866E               ; 8605
B11D_8608:
    INY                         ; 8608
    LDA (SndHeaderPtr),Y        ; 8609
    STA SndStreamLo,X           ; 860B
    STA SndTrackPtr             ; 860E
    INY                         ; 8610
    LDA (SndHeaderPtr),Y        ; 8611
    STA SndStreamHi,X           ; 8613
    STA SndTrackPtr+1           ; 8616
    LDA #$00                    ; 8618
    STA SndLoopCount,X          ; 861A
    LDA #$01                    ; 861D
    STA SndNoteTimer,X          ; 861F
    CPX #$03                    ; 8622
    BEQ B11D_8652               ; 8624
    LDA #$F8                    ; 8626
    STA SndPeriodHiLast,X       ; 8628
    CPX #$05                    ; 862B
    BEQ B11D_8652               ; 862D
    LDA #$00                    ; 862F
    STA SndChanMode,X           ; 8631
    STA SndVolumeLimit,X        ; 8634
    STA SndPeriodOffset,X       ; 8637
    CPX #$04                    ; 863A
    BEQ B11D_8652               ; 863C
    STA SndTranspose,X          ; 863E
    CPX #$02                    ; 8641
    BEQ B11D_8652               ; 8643
    STA SndAltDuty,X            ; 8645
    LDA #$01                    ; 8648
    STA SndPitchEnvDelay,X      ; 864A
    LDA #$80                    ; 864D
    STA SndEchoMode,X           ; 864F
B11D_8652:
    STY SndPtr                  ; 8652
    LDY #$00                    ; 8654
    LDA (SndTrackPtr),Y         ; 8656
    INY                         ; 8658
    CMP #$10                    ; 8659
    BCC B11D_8662               ; 865B
    CPX #$04                    ; 865D
    BEQ B11D_8662               ; 865F
    DEY                         ; 8661
B11D_8662:
    TYA                         ; 8662
    STA SndChanFlags,X          ; 8663
    LDY SndPtr                  ; 8666
    LDA SndCurSound             ; 8668
    STA SndChanSound,X          ; 866B
B11D_866E:
    DEC SndTrackCount           ; 866E
    BMI B11D_8675               ; 8670
    JMP B11D_85F7               ; 8672
B11D_8675:
    LDX SndScratch              ; 8675
    LDY SndScratch+1            ; 8677
    RTS                         ; 8679
; data region $23A67A-$23A67A (unused): bank 11D $867A: first byte (STA opcode) of the sound driver's mute routine at $867A (STA $055D / CMP #$00 / BEQ $8684 / JMP $8597 / LDA $050B / BNE $8695 / LDA $0507 / BEQ $8695 / LDX #$00 / LDY #$00 / JSR $86A0 / RTS; the rest is noted at $867B); its only caller is the JSR $867A at $86E4 in the sound driver's frame-divider entry $86C6 (LDA $056A / BEQ / INC ... RTS, then at $86DC the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 110-11F gives $86C6 or $86DC (the live driver enters at $86E7, the instruction after that JSR), and none gives an address inside the routine (not counted: the byte pairs at 114:$9B25, 115:$9B25, 116:$9703: in another bank mapped at the same address range, so it cannot point into this bank; the byte pairs at 11E:$C401, 11E:$C4A9, 11E:$C44B, 11E:$C4DB, 11E:$C6E3: coordinate bytes in the move-path X/Y tables of GetMovePath ($CC4F)); the read flag in the log is only the discarded read after the RTS at $8679
    .byte $8D
; data region $23A67B-$23A695 (unused): code: ApplySoundMute ($867A: STA $055D / CMP #0 / BEQ / JMP $8597 / ... JSR $86A0 / RTS), the same code as ApplySoundMute in Fungi (file $0580F6); its only caller is the JSR $867A at $86E4 in the uncalled entry at $86C6
    .byte $5D,$05,$C9,$00,$F0,$03,$4C,$97,$85,$AD,$0B,$05,$D0,$0C,$AD,$07
    .byte $05,$F0,$07,$A2,$00,$A0,$00,$20,$A0,$86,$60
B11D_8696:
    LDA #$30                    ; 8696
    STA SQ1_VOL,X               ; 8698
    JSR ApuWriteDelay           ; 869B
    BNE B11D_86B2               ; 869E
RestoreChannelVolume:
; volume $30 if the channel is resting or muted ($0513,X & $41, $0569), else RefreshChannelVolume; then the saved period $05A9/$0555 back to SQ1_LO/HI,Y
    LDA SndChanFlags,X          ; 86A0
    AND #$41                    ; 86A3
    ORA SndMuteFlag             ; 86A5
    BNE B11D_8696               ; 86A8
    LDA SndChanVolume,X         ; 86AA
    JSR RefreshChannelVolume    ; 86AD
    LDX #$00                    ; 86B0
B11D_86B2:
    LDA SndPeriodLoLast,X       ; 86B2
    STA SQ1_LO,Y                ; 86B5
    JSR ApuWriteDelay           ; 86B8
    LDA SndPeriodHiLast,X       ; 86BB
    ORA #$08                    ; 86BE
    STA SQ1_HI,Y                ; 86C0
    JMP ApuWriteDelay           ; 86C3
; data region $23A6C6-$23A6E6 (unused): code: the sound driver's frame-divider entry ($86C6: LDA $056A / BEQ / INC $0570 ... RTS, then the mute check with JSR $867A) that falls into the channel update at $86E7, the same code as the never-run entry at $8142 in Fungi; no JSR/JMP or pointer to $86C6 in the module's banks
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$7A
    .byte $86
UpdateSoundChannels:
; for the 6 channels with a priority set, UpdateSoundChannel
    LDX #$00                    ; 86E7
    LDY #$00                    ; 86E9
B11D_86EB:
    STX SndCurChannel           ; 86EB
    STY SndCurRegOffset         ; 86EE
    LDA SndChanSound,X          ; 86F1
    BEQ B11D_86F9               ; 86F4
    JSR UpdateSoundChannel      ; 86F6
B11D_86F9:
    INX                         ; 86F9
    CPX #$06                    ; 86FA
    BEQ B11D_8705               ; 86FC
    LDA B11D_934B,X             ; 86FE
    TAY                         ; 8701
    JMP B11D_86EB               ; 8702
B11D_8705:
    RTS                         ; 8705
UpdateSoundChannel:
; counts down note length $0501,X; at 0 reads the channel stream ($0525/$052B), else runs the envelope
    JSR SelectSoundStubY        ; 8706
    LDA SndMuteFlag             ; 8709
    BEQ B11D_8715               ; 870C
    LDA SndChanSound,X          ; 870E
    CMP #$27                    ; 8711
    BNE B11D_8705               ; 8713
B11D_8715:
    DEC SndNoteTimer,X          ; 8715
    BNE B11D_872C               ; 8718
    LDY #$00                    ; 871A
    LDA SndStreamLo,X           ; 871C
    STA SndStreamPtr            ; 871F
    LDA SndStreamHi,X           ; 8721
    STA SndStreamPtr+1          ; 8724
    LDA SndChanFlags,X          ; 8726
    JMP RunSoundStream          ; 8729
B11D_872C:
    CPX #$02                    ; 872C
    BEQ B11D_87A1               ; 872E
    BCS B11D_8705               ; 8730
    LDA SndChanFlags,X          ; 8732
    AND #$41                    ; 8735
    BNE B11D_8705               ; 8737
    LDA SndEchoMode,X           ; 8739
    BMI B11D_8762               ; 873C
    LDA SndChanTempo,X          ; 873E
    .byte $85,$F2,$BD,$BB,$05,$29,$10,$F0,$05,$A5,$F2,$0A,$85,$F2,$BD,$01
    .byte $05,$38,$E5,$F2,$F0,$3A,$B0,$F9
B11D_8759:
    LDA SndChanFlags,X          ; 8759
    AND #$06                    ; 875C
    CMP #$06                    ; 875E
    BEQ B11D_8771               ; 8760
B11D_8762:
    LDA SndChanMode,X           ; 8762
    AND #$10                    ; 8765
    BEQ B11D_8771               ; 8767
    DEC SndPitchEnvDelay,X      ; 8769
    BNE B11D_8771               ; 876C
    INC SndPitchEnvDelay,X      ; 876E
B11D_8771:
    DEC SndVolEnvDelay,X        ; 8771
    BNE B11D_8790               ; 8774
    INC SndVolEnvDelay,X        ; 8776
    JSR CheckNoteRelease        ; 8779
    LDA SndChanFlags,X          ; 877C
    AND #$06                    ; 877F
    TAY                         ; 8781
    LDA B11D_9351,Y             ; 8782
    STA SndPtr                  ; 8785
    INY                         ; 8787
    LDA B11D_9351,Y             ; 8788
    STA SndPtr+1                ; 878B
    JMP (SndPtr)                ; 878D
B11D_8790:
    RTS                         ; 8790
; data region $23A791-$23A791 (code): bank 11D $8791: first byte (LDA opcode) of LDA $0591,X / STA $FC / LDA $0594,X / STA $FD / JSR $8DB6 / JMP $8759, the target of BEQ $8791 at $8755 in the sound channel update: on the not-taken side of the BMI at $873C (LDA $05BB,X there; always taken in the recordings) the code LDA $0501,X / SEC / SBC $F2 / BEQ $8791 branches here when the two are equal; the read flag in the log is only the discarded read after the RTS at $8790; the rest is noted at $8792
    LDA SndNotePeriodLo,X       ; 8791
    STA SndPeriod               ; 8794
    LDA SndNotePeriodHi,X       ; 8796
    STA SndPeriod+1             ; 8799
    JSR RecordPeriodHistory     ; 879B
    JMP B11D_8759               ; 879E
B11D_87A1:
    INC SndTriangleTick         ; 87A1
    LDA SndTriangleTick         ; 87A4
    AND #$40                    ; 87A7
    BNE B11D_87CC               ; 87A9
    LDA SndTriangleTick         ; 87AB
    AND #$0F                    ; 87AE
    BNE B11D_87CC               ; 87B0
    LDA SndNoteLevel,X          ; 87B2
    BEQ B11D_87CC               ; 87B5
    CMP #$80                    ; 87B7
    BCS B11D_87CC               ; 87B9
    LDA SndTriLinear            ; 87BB
    SEC                         ; 87BE
    SBC #$40                    ; 87BF
    BCC B11D_87CC               ; 87C1
    STA SndTriLinear            ; 87C3
    STA TRI_LINEAR              ; 87C6
    JSR ApuWriteDelay           ; 87C9
B11D_87CC:
    RTS                         ; 87CC
StepVolumeEnvelope:
; envelope table (index $0597,X, position $059B,X): duration and volume steps written with SetChannelVolume
    LDA SndVolEnvelope,X        ; 87CD
    ASL A                       ; 87D0
    TAY                         ; 87D1
    LDA B11D_93C9,Y             ; 87D2
    STA SndPtr                  ; 87D5
    INY                         ; 87D7
    LDA B11D_93C9,Y             ; 87D8
    STA SndPtr+1                ; 87DB
B11D_87DD:
    LDA SndVolEnvStep,X         ; 87DD
    TAY                         ; 87E0
    LDA (SndPtr),Y              ; 87E1
    CMP #$FB                    ; 87E3
    BCS B11D_8842               ; 87E5
    CMP #$10                    ; 87E7
    BCC B11D_87F2               ; 87E9
    LSR A                       ; 87EB
    LSR A                       ; 87EC
    LSR A                       ; 87ED
    LSR A                       ; 87EE
    STA SndVolEnvDelay,X        ; 87EF
B11D_87F2:
    INC SndVolEnvStep,X         ; 87F2
    LDA (SndPtr),Y              ; 87F5
    AND #$0F                    ; 87F7
    BEQ SetChannelVolume        ; 87F9
    SEC                         ; 87FB
    SBC SndVolumeDrop,X         ; 87FC
    BCC B11D_8805               ; 87FF
    BEQ B11D_8805               ; 8801
    BNE SetChannelVolume        ; 8803
B11D_8805:
    LDA #$01                    ; 8805
SetChannelVolume:
; stores A in the channel volume $055B,X, then RefreshChannelVolume
    STA SndChanVolume,X         ; 8807
RefreshChannelVolume:
; volume $055B,X less $056D,X, ORed with duty $0567,X, written to the channel's volume register
    ORA SndChanVolume,X         ; 880A
    BEQ B11D_8817               ; 880D
    SEC                         ; 880F
    SBC SndVolumeLimit,X        ; 8810
    BCC B11D_8834               ; 8813
    BEQ B11D_8834               ; 8815
B11D_8817:
    STA SndPtr                  ; 8817
    LDA SndChanMode,X           ; 8819
    AND #$20                    ; 881C
    BNE B11D_8838               ; 881E
    LDA SndPtr                  ; 8820
    ORA SndChanDuty,X           ; 8822
B11D_8825:
    JSR GetChannelRegOffset     ; 8825
    BCS B11D_8830               ; 8828
    STA SQ1_VOL,X               ; 882A
    JSR ApuWriteDelay           ; 882D
B11D_8830:
    LDX SndCurChannel           ; 8830
    RTS                         ; 8833
B11D_8834:
    LDA #$01                    ; 8834
    BNE B11D_8817               ; 8836
B11D_8838:
    LDA SndAltDuty,X            ; 8838
    AND #$F0                    ; 883B
    ORA SndPtr                  ; 883D
    JMP B11D_8825               ; 883F
B11D_8842:
    CMP #$FE                    ; 8842
    BEQ B11D_8854               ; 8844
    BCS B11D_88C7               ; 8846
    INC SndVolEnvStep,X         ; 8848
    LDA SndVolEnvStep,X         ; 884B
    STA SndVolEnvLoopStep,X     ; 884E
    JMP B11D_87DD               ; 8851
B11D_8854:
    INY                         ; 8854
    INC SndVolEnvLoopCount,X    ; 8855
    LDA (SndPtr),Y              ; 8858
    CMP SndVolEnvLoopCount,X    ; 885A
    BNE B11D_8870               ; 885D
    LDA #$00                    ; 885F
    STA SndVolEnvLoopCount,X    ; 8861
    STA SndVolEnvLoopStep,X     ; 8864
    INC SndVolEnvStep,X         ; 8867
    INC SndVolEnvStep,X         ; 886A
    JMP B11D_87DD               ; 886D
B11D_8870:
    LDA SndVolEnvLoopStep,X     ; 8870
    STA SndVolEnvStep,X         ; 8873
    JMP B11D_87DD               ; 8876
B11D_8879:
; data region $23A879-$23A88C (unused): code: the release handler at $8879 (DEC $059B,X / BMI / DEC $055B,X / ... INC $055B,X / RTS), entry 1 of the jump table at $9351 (LDA $9351,Y at $8782, Y = SndChanFlags AND #$06): it is taken only when bits 1-2 of SndChanFlags are %01, which the driver never sets (they start as 0 at $8663 and are only set to %11 at $88A8, %10 at $88CA-$88CC or %00 at $8B4F)
    .byte $DE,$9B,$05,$30,$49,$DE,$5B,$05,$30,$06,$BD,$5B,$05,$4C,$07,$88
    .byte $FE,$5B,$05,$60
B11D_888D:
    LDA SndChanFlags,X          ; 888D
    AND #$02                    ; 8890
    BNE B11D_88DE               ; 8892
CheckNoteRelease:
; once the note time $0501,X drops below the release point $05A1,X sets bits 1-2 of $0513,X and may pick a release volume
    LDA SndChanFlags,X          ; 8894
    AND #$06                    ; 8897
    CMP #$06                    ; 8899
    BEQ B11D_88D1               ; 889B
    LDA SndNoteTimer,X          ; 889D
    CMP SndReleaseTime,X        ; 88A0
    BCS B11D_88D1               ; 88A3
    LDA SndChanFlags,X          ; 88A5
    ORA #$06                    ; 88A8
    STA SndChanFlags,X          ; 88AA
    LDA SndAltDuty,X            ; 88AD
    AND #$0C                    ; 88B0
    BNE B11D_88D2               ; 88B2
    JMP SelectReleaseVolumeFlags; 88B4
SelectReleaseVolumeFlags:
; at the release: sets $0572,X bit 5 if bit 1 of $05B9,X is set
    LDA SndAltDuty,X            ; 88B7
    AND #$02                    ; 88BA
    BEQ B11D_88C6               ; 88BC
    LDA SndChanMode,X           ; 88BE
    ORA #$20                    ; 88C1
    STA SndChanMode,X           ; 88C3
B11D_88C6:
    RTS                         ; 88C6
B11D_88C7:
    LDA SndChanFlags,X          ; 88C7
    ORA #$04                    ; 88CA
    AND #$FD                    ; 88CC
    STA SndChanFlags,X          ; 88CE
B11D_88D1:
    RTS                         ; 88D1
B11D_88D2:
    LSR A                       ; 88D2
    LSR A                       ; 88D3
    STA SndPtr                  ; 88D4
    JSR SelectReleaseVolumeFlags; 88D6
    LDA SndPtr                  ; 88D9
    JMP SetChannelVolume        ; 88DB
B11D_88DE:
    LDA SndEchoMode,X           ; 88DE
    BMI B11D_890D               ; 88E1
    STY SndPtr                  ; 88E3
    LDA SndEchoMode,X           ; 88E5
    AND #$0F                    ; 88E8
    STA SndScratch              ; 88EA
    LDA SndPeriodHistIndex,X    ; 88EC
    SEC                         ; 88EF
    SBC #$01                    ; 88F0
    AND #$03                    ; 88F2
    SEC                         ; 88F4
    SBC SndScratch              ; 88F5
    AND #$03                    ; 88F7
    CPX #$01                    ; 88F9
    BNE B11D_88FF               ; 88FB
    ORA #$04                    ; 88FD
B11D_88FF:
    TAY                         ; 88FF
    LDA SndPeriodHistLo,Y       ; 8900
    STA SndPeriod               ; 8903
    LDA SndPeriodHistHi,Y       ; 8905
    STA SndPeriod+1             ; 8908
    JSR WritePeriodRegisters    ; 890A
B11D_890D:
    LDA SndAltDuty,X            ; 890D
    AND #$0C                    ; 8910
    BNE B11D_88D1               ; 8912
    LDA SndVolEnvelope,X        ; 8914
    BMI B11D_893E               ; 8917
    LDA SndVolEnvStep,X         ; 8919
    BMI B11D_893E               ; 891C
    DEC SndFadeTimer,X          ; 891E
    BEQ B11D_8926               ; 8921
    JMP StepVolumeEnvelope      ; 8923
B11D_8926:
    INC SndVolumeDrop,X         ; 8926
    LDA SndVolumeDrop,X         ; 8929
    CMP #$10                    ; 892C
    BCC B11D_8935               ; 892E
    LDA #$0F                    ; 8930
    STA SndVolumeDrop,X         ; 8932
B11D_8935:
    LDA SndFadeRate,X           ; 8935
    STA SndFadeTimer,X          ; 8938
    JMP StepVolumeEnvelope      ; 893B
B11D_893E:
    DEC SndFadeTimer,X          ; 893E
    BNE B11D_88D1               ; 8941
    LDA SndFadeRate,X           ; 8943
    STA SndFadeTimer,X          ; 8946
    DEC SndChanVolume,X         ; 8949
    BMI B11D_8957               ; 894C
    LDA #$01                    ; 894E
    CMP SndChanVolume,X         ; 8950
    BEQ B11D_8957               ; 8953
    BCS B11D_895D               ; 8955
B11D_8957:
    LDA SndChanVolume,X         ; 8957
    JMP RefreshChannelVolume    ; 895A
B11D_895D:
    INC SndChanVolume,X         ; 895D
    RTS                         ; 8960
StepPitchEnvelope:
; pitch-envelope table $93C9 (index $05B1,X, position $05B3,X): step * $05AF,X added to or taken from the base period; $FB-$FF loop/end codes
    LDA SndPitchEnvelope,X      ; 8961
    ASL A                       ; 8964
    TAY                         ; 8965
    LDA B11D_93C9,Y             ; 8966
    STA SndPtr                  ; 8969
    INY                         ; 896B
    LDA B11D_93C9,Y             ; 896C
    STA SndPtr+1                ; 896F
    LDA SndPitchEnvStep,X       ; 8971
    TAY                         ; 8974
    LDA (SndPtr),Y              ; 8975
    CMP #$FB                    ; 8977
    BCS B11D_89ED               ; 8979
    CMP #$10                    ; 897B
    BCC B11D_8986               ; 897D
    LSR A                       ; 897F
    LSR A                       ; 8980
    LSR A                       ; 8981
    LSR A                       ; 8982
    STA SndPitchEnvDelay,X      ; 8983
B11D_8986:
    INC SndPitchEnvStep,X       ; 8986
    LDA (SndPtr),Y              ; 8989
    AND #$0F                    ; 898B
    STA SndPtr                  ; 898D
    CMP #$08                    ; 898F
    BCS B11D_899A               ; 8991
    JSR ScalePitchStep          ; 8993
    JSR AddToBasePeriod         ; 8996
    RTS                         ; 8999
B11D_899A:
    LDA #$10                    ; 899A
    SEC                         ; 899C
    SBC SndPtr                  ; 899D
    STA SndPtr                  ; 899F
    JSR ScalePitchStep          ; 89A1
    JSR SubtractFromBasePeriod  ; 89A4
    RTS                         ; 89A7
ScalePitchStep:
; $F2 = $F2 * $05AF,X by repeated addition
    LDA SndPitchEnvScale,X      ; 89A8
    TAX                         ; 89AB
    LDA SndPtr                  ; 89AC
B11D_89AE:
    DEX                         ; 89AE
    BEQ B11D_89B7               ; 89AF
    CLC                         ; 89B1
    ADC SndPtr                  ; 89B2
    JMP B11D_89AE               ; 89B4
B11D_89B7:
    LDX SndCurChannel           ; 89B7
    STA SndPtr                  ; 89BA
    RTS                         ; 89BC
AddToBasePeriod:
; $FC/$FD = base period $0591/$0594,X + A
    CLC                         ; 89BD
    ADC SndNotePeriodLo,X       ; 89BE
    STA SndPeriod               ; 89C1
    BCC B11D_89CD               ; 89C3
    LDA SndNotePeriodHi,X       ; 89C5
    STA SndPeriod+1             ; 89C8
    INC SndPeriod+1             ; 89CA
    RTS                         ; 89CC
B11D_89CD:
    LDA SndNotePeriodHi,X       ; 89CD
    STA SndPeriod+1             ; 89D0
    RTS                         ; 89D2
SubtractFromBasePeriod:
; $FC/$FD = base period $0591/$0594,X - $F2
    LDA SndNotePeriodLo,X       ; 89D3
    SEC                         ; 89D6
    SBC SndPtr                  ; 89D7
    BCS B11D_89E5               ; 89D9
    STA SndPeriod               ; 89DB
    LDA SndNotePeriodHi,X       ; 89DD
    STA SndPeriod+1             ; 89E0
    DEC SndPeriod+1             ; 89E2
    RTS                         ; 89E4
B11D_89E5:
    STA SndPeriod               ; 89E5
    LDA SndNotePeriodHi,X       ; 89E7
    STA SndPeriod+1             ; 89EA
    RTS                         ; 89EC
B11D_89ED:
    CMP #$FE                    ; 89ED
    BEQ B11D_89FF               ; 89EF
    BCS B11D_8A24               ; 89F1
    INC SndPitchEnvStep,X       ; 89F3
    LDA SndPitchEnvStep,X       ; 89F6
    STA SndPitchEnvLoopStep,X   ; 89F9
    JMP StepPitchEnvelope       ; 89FC
B11D_89FF:
    INY                         ; 89FF
    INC SndPitchEnvLoopCount,X  ; 8A00
    LDA (SndPtr),Y              ; 8A03
    CMP SndPitchEnvLoopCount,X  ; 8A05
    BNE B11D_8A1B               ; 8A08
    LDA #$00                    ; 8A0A
    STA SndPitchEnvLoopCount,X  ; 8A0C
    STA SndPitchEnvLoopStep,X   ; 8A0F
    INC SndPitchEnvStep,X       ; 8A12
    INC SndPitchEnvStep,X       ; 8A15
    JMP StepPitchEnvelope       ; 8A18
B11D_8A1B:
    LDA SndPitchEnvLoopStep,X   ; 8A1B
    STA SndPitchEnvStep,X       ; 8A1E
    JMP StepPitchEnvelope       ; 8A21
B11D_8A24:
    LDA #$FF                    ; 8A24
    STA SndPitchEnvDelay,X      ; 8A26
    RTS                         ; 8A29
RunSoundStream:
; sound driver: bit 0 of the channel flags (in A) picks ParseCommandsFormat1 or ParseCommandsFormat0 for the data at ($F0),Y (same code as RunSoundStream in the menu and other games); Smart Monkey bank 0EC $84A6
    LSR A                       ; 8A2A
    BCC ParseCommandsFormat0    ; 8A2B
    JMP ParseCommandsFormat1    ; 8A2D
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a four-word pointer table, other bytes are notes (StartNote); the noise channel has its own $Dx/$Ex/$Fx decoding (same code as ParseCommandsFormat0 in other games); Smart Monkey bank 0EC $84AC
    LDA SndCurChannel           ; 8A30
    CMP #$03                    ; 8A33
    BEQ B11D_8A5D               ; 8A35
    LDA (SndStreamPtr),Y        ; 8A37
    AND #$F0                    ; 8A39
    CMP #$C0                    ; 8A3B
    BCS B11D_8A42               ; 8A3D
    JMP StartNote               ; 8A3F
B11D_8A42:
    AND #$30                    ; 8A42
    LSR A                       ; 8A44
    LSR A                       ; 8A45
    LSR A                       ; 8A46
    TAX                         ; 8A47
    LDA B11D_9365,X             ; 8A48
    STA SndPtr                  ; 8A4B
    INX                         ; 8A4D
    LDA B11D_9365,X             ; 8A4E
    STA SndPtr+1                ; 8A51
    LDX SndCurChannel           ; 8A53
    LDA (SndStreamPtr),Y        ; 8A56
    AND #$0F                    ; 8A58
    JMP (SndPtr)                ; 8A5A
B11D_8A5D:
    LDA (SndStreamPtr),Y        ; 8A5D
    AND #$F0                    ; 8A5F
    CMP #$F0                    ; 8A61
    BNE B11D_8A73               ; 8A63
    LDA (SndStreamPtr),Y        ; 8A65
    AND #$0F                    ; 8A67
    CMP #$0B                    ; 8A69
    BCS B11D_8A70               ; 8A6B
    JMP SetNoteLengthFromStream ; 8A6D
B11D_8A70:
    JMP RunStreamControl        ; 8A70
B11D_8A73:
    CMP #$E0                    ; 8A73
    BEQ B11D_8AB9               ; 8A75
    CMP #$D0                    ; 8A77
    BEQ B11D_8A7E               ; 8A79
    JMP SetNoteLengthFromStream ; 8A7B
B11D_8A7E:
    LDA (SndStreamPtr),Y        ; 8A7E
    AND #$0F                    ; 8A80
    STA SndChanTempo,X          ; 8A82
    LDA SndChanFlags,X          ; 8A85
    AND #$7F                    ; 8A88
    STA SndChanFlags,X          ; 8A8A
    INY                         ; 8A8D
    JMP B11D_8A5D               ; 8A8E
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA (SndStreamPtr),Y        ; 8A91
    LSR A                       ; 8A93
    LSR A                       ; 8A94
    LSR A                       ; 8A95
    LSR A                       ; 8A96
    CMP #$0F                    ; 8A97
    BNE B11D_8AA1               ; 8A99
    LDA #$0F                    ; 8A9B
    STA SND_CHN                 ; 8A9D
    RTS                         ; 8AA0
B11D_8AA1:
    CMP #$0C                    ; 8AA1
    BNE B11D_8AA6               ; 8AA3
    RTS                         ; 8AA5
B11D_8AA6:
    TAX                         ; 8AA6
    LDA SndChanFlags+3          ; 8AA7
    BMI B11D_8AE4               ; 8AAA
    LDA B11D_933F,X             ; 8AAC
    LDX SndCurChannel           ; 8AAF
    CMP #$37                    ; 8AB2
    BCS PlayDmcSample           ; 8AB4
    JMP PlayDrumSound           ; 8AB6
B11D_8AB9:
    LDA SndChanFlags,X          ; 8AB9
    ORA #$80                    ; 8ABC
    STA SndChanFlags,X          ; 8ABE
    LDA (SndStreamPtr),Y        ; 8AC1
    AND #$0F                    ; 8AC3
    CMP #$04                    ; 8AC5
    BNE B11D_8AD2               ; 8AC7
    LDA #$03                    ; 8AC9
    STA SndDrumKitOffset        ; 8ACB
B11D_8ACE:
    INY                         ; 8ACE
    JMP B11D_8A5D               ; 8ACF
B11D_8AD2:
    CMP #$03                    ; 8AD2
    BNE B11D_8ADB               ; 8AD4
    LDA #$0F                    ; 8AD6
    STA SndDrumKitOffset        ; 8AD8
B11D_8ADB:
    BNE B11D_8ACE               ; 8ADB
    LDA #$1B                    ; 8ADD
    STA SndDrumKitOffset        ; 8ADF
    BNE B11D_8ACE               ; 8AE2
B11D_8AE4:
    TXA                         ; 8AE4
    CLC                         ; 8AE5
    ADC SndDrumKitOffset        ; 8AE6
    BNE B11D_8AF4               ; 8AE9
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 8AEB
    SBC #$35                    ; 8AEC
    STA SndCurSound             ; 8AEE
    LDA SndCurSound             ; 8AF1
B11D_8AF4:
    ASL A                       ; 8AF4
    ASL A                       ; 8AF5
    TAX                         ; 8AF6
    LDA #$0F                    ; 8AF7
    STA SND_CHN                 ; 8AF9
    LDA B11D_9593,X             ; 8AFC
; data region $23AAFF-$23AB00 (code): code: STA $4010 (DMC frequency) in PlayDmcSample ($8AEB), which runs for sound numbers $37 and up (JMP at $85D0 in StartSound, BCS at $8AB4 for a noise note whose drum entry at $933F is $37-$3B, BNE at $8AE9 with the drum kit flag); no DMC sample played in the recordings
    STA DMC_FREQ                ; 8AFF
    LDA B11D_9594,X             ; 8B02
    STA DMC_RAW                 ; 8B05
    LDA B11D_9595,X             ; 8B08
    STA DMC_START               ; 8B0B
    LDA B11D_9596,X             ; 8B0E
    STA DMC_LEN                 ; 8B11
    LDA #$1F                    ; 8B14
    STA SND_CHN                 ; 8B16
    LDX #$03                    ; 8B19
    RTS                         ; 8B1B
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA note lengths, $FB-$FF flow commands (RunStreamControl), high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games); Smart Monkey bank 0EC $8598
    LDA (SndStreamPtr),Y        ; 8B1C
    CMP #$E6                    ; 8B1E
    BCS B11D_8B25               ; 8B20
    JMP B11D_8B3A               ; 8B22
B11D_8B25:
    CMP #$F0                    ; 8B25
    BCC B11D_8B36               ; 8B27
    AND #$0F                    ; 8B29
    CMP #$0B                    ; 8B2B
    BCC B11D_8B32               ; 8B2D
    JMP RunStreamControl        ; 8B2F
B11D_8B32:
    LDA (SndStreamPtr),Y        ; 8B32
    BNE B11D_8B3A               ; 8B34
B11D_8B36:
    CPX #$05                    ; 8B36
    BEQ B11D_8B3A               ; 8B38
B11D_8B3A:
    AND #$F0                    ; 8B3A
    CMP #$00                    ; 8B3C
    BNE B11D_8BB3               ; 8B3E
    LDA (SndStreamPtr),Y        ; 8B40
    AND #$0F                    ; 8B42
    BNE B11D_8B49               ; 8B44
    JMP B11D_8BB3               ; 8B46
B11D_8B49:
    STA SndChanTempo,X          ; 8B49
    LDA SndChanFlags,X          ; 8B4C
    AND #$F9                    ; 8B4F
    STA SndChanFlags,X          ; 8B51
    INY                         ; 8B54
    LDA (SndStreamPtr),Y        ; 8B55
    CPX #$02                    ; 8B57
    BEQ B11D_8BA1               ; 8B59
    CPX #$05                    ; 8B5B
    BNE B11D_8B67               ; 8B5D
    LDA #$30                    ; 8B5F
    STA SndChanDuty,X           ; 8B61
    JMP B11D_8BAB               ; 8B64
B11D_8B67:
    STA SndChanDuty,X           ; 8B67
    INY                         ; 8B6A
    LDA (SndStreamPtr),Y        ; 8B6B
    CMP #$88                    ; 8B6D
    BEQ B11D_8B94               ; 8B6F
    LDA SndChanFlags,X          ; 8B71
    ORA #$80                    ; 8B74
    STA SndChanFlags,X          ; 8B76
    LDA (SndStreamPtr),Y        ; 8B79
B11D_8B7B:
    CPX #$04                    ; 8B7B
    BNE B11D_8B82               ; 8B7D
    STA SndSweepCh4             ; 8B7F
B11D_8B82:
    JSR GetChannelRegOffset     ; 8B82
    BCS B11D_8B8D               ; 8B85
    STA SQ1_SWEEP,X             ; 8B87
    JSR ApuWriteDelay           ; 8B8A
B11D_8B8D:
    LDX SndCurChannel           ; 8B8D
    INY                         ; 8B90
B11D_8B91:
    JMP ParseCommandsFormat1    ; 8B91
B11D_8B94:
    LDA SndChanFlags,X          ; 8B94
    AND #$7F                    ; 8B97
    STA SndChanFlags,X          ; 8B99
    LDA #$7F                    ; 8B9C
    JMP B11D_8B7B               ; 8B9E
B11D_8BA1:
    STA TRI_LINEAR              ; 8BA1
    JSR ApuWriteDelay           ; 8BA4
    INY                         ; 8BA7
    JMP ParseCommandsFormat1    ; 8BA8
B11D_8BAB:
    CMP #$00                    ; 8BAB
    BNE B11D_8B91               ; 8BAD
    INY                         ; 8BAF
    JMP ParseCommandsFormat1    ; 8BB0
B11D_8BB3:
    CPX #$05                    ; 8BB3
    BNE B11D_8BBE               ; 8BB5
    LDA (SndStreamPtr),Y        ; 8BB7
    CMP #$10                    ; 8BB9
    BNE B11D_8BBE               ; 8BBB
    INY                         ; 8BBD
B11D_8BBE:
    LDA SndChanTempo,X          ; 8BBE
    STA SndNoteTimer,X          ; 8BC1
    LDA (SndStreamPtr),Y        ; 8BC4
    CPX #$02                    ; 8BC6
    BEQ B11D_8BED               ; 8BC8
    LSR A                       ; 8BCA
    LSR A                       ; 8BCB
    LSR A                       ; 8BCC
    LSR A                       ; 8BCD
    STA SndNoteLevel,X          ; 8BCE
    CPX #$05                    ; 8BD1
    BEQ B11D_8BDF               ; 8BD3
    LDA SndChanDuty,X           ; 8BD5
    AND #$10                    ; 8BD8
    BEQ B11D_8C09               ; 8BDA
    LDA SndNoteLevel,X          ; 8BDC
B11D_8BDF:
    ORA SndChanDuty,X           ; 8BDF
B11D_8BE2:
    JSR GetChannelRegOffset     ; 8BE2
    BCS B11D_8BED               ; 8BE5
    STA SQ1_VOL,X               ; 8BE7
    JSR ApuWriteDelay           ; 8BEA
B11D_8BED:
    LDX SndCurChannel           ; 8BED
    LDA (SndStreamPtr),Y        ; 8BF0
    AND #$0F                    ; 8BF2
    CPX #$05                    ; 8BF4
    BEQ B11D_8C01               ; 8BF6
    STA SndPeriod+1             ; 8BF8
    LDA (SndStreamPtr),Y        ; 8BFA
    BEQ B11D_8C01               ; 8BFC
    INY                         ; 8BFE
    LDA (SndStreamPtr),Y        ; 8BFF
B11D_8C01:
    STA SndPeriod               ; 8C01
    JSR WriteChannelPeriod      ; 8C03
    JMP SaveChannelStreamPos    ; 8C06
B11D_8C09:
    LDA SndChanDuty,X           ; 8C09
    JMP B11D_8BE2               ; 8C0C
B11D_8C0F:
    LDA (SndStreamPtr),Y        ; 8C0F
    AND #$0F                    ; 8C11
    TAX                         ; 8C13
    INX                         ; 8C14
    LDA #$00                    ; 8C15
    STA SndTriangleTick         ; 8C17
    LDA SndNoteLevel+2          ; 8C1A
    STA SndPtr                  ; 8C1D
    BEQ B11D_8C38               ; 8C1F
    CMP #$80                    ; 8C21
    BCS B11D_8C4F               ; 8C23
    INC SndPtr                  ; 8C25
    LDA SndPtr                  ; 8C27
B11D_8C29:
    DEX                         ; 8C29
    BEQ B11D_8C34               ; 8C2A
    CLC                         ; 8C2C
    ADC SndPtr                  ; 8C2D
    BCS B11D_8C38               ; 8C2F
    JMP B11D_8C29               ; 8C31
B11D_8C34:
    CMP #$80                    ; 8C34
    BCC B11D_8C3A               ; 8C36
B11D_8C38:
    LDA #$90                    ; 8C38
B11D_8C3A:
    STA TRI_LINEAR              ; 8C3A
    JSR ApuWriteDelay           ; 8C3D
    STA SndTriLinear            ; 8C40
    LDX SndCurChannel           ; 8C43
    LDA SndChanMode,X           ; 8C46
    BPL B11D_8C4C               ; 8C49
    RTS                         ; 8C4B
B11D_8C4C:
    JMP B11D_8CED               ; 8C4C
B11D_8C4F:
    SEC                         ; 8C4F
    SBC #$80                    ; 8C50
    JMP B11D_8C3A               ; 8C52
B11D_8C55:
    LDA #$01                    ; 8C55
    STA SndVolEnvDelay,X        ; 8C57
    LDA SndNoteLevel,X          ; 8C5A
    JSR SetChannelVolume        ; 8C5D
    LDA SndVolEnvelope,X        ; 8C60
    AND #$0F                    ; 8C63
    STA SndVolEnvStep,X         ; 8C65
    LDA SndChanFlags,X          ; 8C68
    AND #$BB                    ; 8C6B
    ORA #$02                    ; 8C6D
    STA SndChanFlags,X          ; 8C6F
    LDA SndChanMode,X           ; 8C72
    AND #$DF                    ; 8C75
    STA SndChanMode,X           ; 8C77
    JMP B11D_8CED               ; 8C7A
SelectNoteVolumeFlags:
; at a note start: $0572,X bit 5 = bit 0 of $05B9,X (RefreshChannelVolume then uses the high nibble of $05B9,X)
    LDA SndChanMode,X           ; 8C7D
    AND #$DF                    ; 8C80
    STA SndChanMode,X           ; 8C82
    LDA SndAltDuty,X            ; 8C85
    LSR A                       ; 8C88
    BCC B11D_8C93               ; 8C89
    LDA SndChanMode,X           ; 8C8B
    ORA #$20                    ; 8C8E
    STA SndChanMode,X           ; 8C90
B11D_8C93:
    RTS                         ; 8C93
B11D_8C94:
    AND #$7F                    ; 8C94
    STA SndScratch              ; 8C96
    TXA                         ; 8C98
    SEC                         ; 8C99
    SBC SndScratch              ; 8C9A
    BCS B11D_8D06               ; 8C9C
    SEC                         ; 8C9E
    SBC #$E8                    ; 8C9F
    TAX                         ; 8CA1
    LDA B11D_936D,X             ; 8CA2
    STA SndPeriod               ; 8CA5
    INX                         ; 8CA7
    LDA B11D_936D,X             ; 8CA8
    STA SndPeriod+1             ; 8CAB
    JMP B11D_8D12               ; 8CAD
StartNote:
; sound driver: note byte: SetNoteLengthFromStream; the triangle channel (2) goes to its own path, else SelectNoteVolumeFlags and the envelopes restart; then the period (same code as StartNote in other games); Smart Monkey bank 0EC $872C
    JSR SetNoteLengthFromStream ; 8CB0
    CPX #$02                    ; 8CB3
    BNE B11D_8CBA               ; 8CB5
    JMP B11D_8C0F               ; 8CB7
B11D_8CBA:
    JSR SelectNoteVolumeFlags   ; 8CBA
    LDA SndVolEnvelope,X        ; 8CBD
    BMI B11D_8C55               ; 8CC0
    LDA #$00                    ; 8CC2
    STA SndVolumeDrop,X         ; 8CC4
    STA SndVolEnvStep,X         ; 8CC7
    STA SndVolEnvLoopStep,X     ; 8CCA
    STA SndVolEnvLoopCount,X    ; 8CCD
    STA SndVolEnvDelay,X        ; 8CD0
    INC SndVolEnvDelay,X        ; 8CD3
    STY SndScratch              ; 8CD6
    JSR StepVolumeEnvelope      ; 8CD8
    LDY SndScratch              ; 8CDB
    LDA SndChanFlags,X          ; 8CDD
    AND #$B9                    ; 8CE0
    STA SndChanFlags,X          ; 8CE2
    LDA SndChanMode,X           ; 8CE5
    AND #$DF                    ; 8CE8
    STA SndChanMode,X           ; 8CEA
B11D_8CED:
    LDA (SndStreamPtr),Y        ; 8CED
    AND #$F0                    ; 8CEF
    LSR A                       ; 8CF1
    LSR A                       ; 8CF2
    LSR A                       ; 8CF3
    TAX                         ; 8CF4
    TYA                         ; 8CF5
    PHA                         ; 8CF6
    LDY SndCurChannel           ; 8CF7
    LDA SndTranspose,Y          ; 8CFA
    BEQ B11D_8D07               ; 8CFD
    BMI B11D_8C94               ; 8CFF
    TXA                         ; 8D01
    CLC                         ; 8D02
    ADC SndTranspose,Y          ; 8D03
B11D_8D06:
    TAX                         ; 8D06
B11D_8D07:
    LDA B11D_9385,X             ; 8D07
    STA SndPeriod               ; 8D0A
    INX                         ; 8D0C
    LDA B11D_9385,X             ; 8D0D
    STA SndPeriod+1             ; 8D10
B11D_8D12:
    PLA                         ; 8D12
    TAY                         ; 8D13
    LDX SndCurChannel           ; 8D14
    LDA SndOctave,X             ; 8D17
    TAX                         ; 8D1A
B11D_8D1B:
    CPX #$05                    ; 8D1B
    BEQ B11D_8D26               ; 8D1D
    LSR SndPeriod+1             ; 8D1F
    ROR SndPeriod               ; 8D21
    INX                         ; 8D23
    BNE B11D_8D1B               ; 8D24
B11D_8D26:
    LDX SndCurChannel           ; 8D26
    LDA SndPeriod               ; 8D29
    STA SndNotePeriodLo,X       ; 8D2B
    LDA SndPeriod+1             ; 8D2E
    STA SndNotePeriodHi,X       ; 8D30
    CPX #$02                    ; 8D33
    BEQ B11D_8D52               ; 8D35
    LDA SndEchoMode,X           ; 8D37
    BMI B11D_8D3F               ; 8D3A
    JSR RecordPeriodHistory     ; 8D3C
B11D_8D3F:
    LDA SndChanMode,X           ; 8D3F
    AND #$10                    ; 8D42
    BEQ B11D_8D52               ; 8D44
    LDA SndPitchEnvDelaySet,X   ; 8D46
    BNE B11D_8D52               ; 8D49
    TYA                         ; 8D4B
    PHA                         ; 8D4C
    JSR StepPitchEnvelope       ; 8D4D
    PLA                         ; 8D50
    TAY                         ; 8D51
B11D_8D52:
    JSR WriteChannelPeriod      ; 8D52
    JMP SaveChannelStreamPos    ; 8D55
WriteChannelPeriod:
; ApplyPeriodOffset, then the period $FD (with length bit $08, only on a change) and $FC to the channel's SQ1_HI/LO
    CPX #$05                    ; 8D58
    BEQ WritePeriodRegisters    ; 8D5A
    JSR ApplyPeriodOffset       ; 8D5C
    CPX #$02                    ; 8D5F
    BEQ WritePeriodRegisters    ; 8D61
    LDA SndChanMode,X           ; 8D63
    AND #$10                    ; 8D66
    BEQ B11D_8D72               ; 8D68
    LDA SndPitchEnvDelay,X      ; 8D6A
    CMP #$FF                    ; 8D6D
    BNE B11D_8D72               ; 8D6F
    RTS                         ; 8D71
B11D_8D72:
    LDA SndPeriod+1             ; 8D72
    CMP SndPeriodHiLast,X       ; 8D74
    BNE B11D_8D8B               ; 8D77
    LDA SndChanFlags,X          ; 8D79
    AND #$81                    ; 8D7C
    CMP #$81                    ; 8D7E
    BEQ WritePeriodRegisters    ; 8D80
    LDA SndChanDuty,X           ; 8D82
    AND #$10                    ; 8D85
    BNE B11D_8D9B               ; 8D87
WritePeriodRegisters:
; entry inside WriteChannelPeriod that skips the change test: $FD (| $08) and $FC to the channel's period registers
    LDA SndPeriod+1             ; 8D89
B11D_8D8B:
    STA SndPeriodHiLast,X       ; 8D8B
    ORA #$08                    ; 8D8E
    JSR GetChannelRegOffset     ; 8D90
    BCS B11D_8D9B               ; 8D93
    STA SQ1_HI,X                ; 8D95
    JSR ApuWriteDelay           ; 8D98
B11D_8D9B:
    LDA SndPeriod               ; 8D9B
    LDX SndCurChannel           ; 8D9D
    CPX #$02                    ; 8DA0
    BCS B11D_8DA7               ; 8DA2
    STA SndPeriodLoLast,X       ; 8DA4
B11D_8DA7:
    JSR GetChannelRegOffset     ; 8DA7
    BCS B11D_8DB2               ; 8DAA
    STA SQ1_LO,X                ; 8DAC
    JSR ApuWriteDelay           ; 8DAF
B11D_8DB2:
    LDX SndCurChannel           ; 8DB2
    RTS                         ; 8DB5
RecordPeriodHistory:
; stores the period $FC/$FD in the channel's 4-entry ring $05C1/$05C9 (index $05BD,X, channel 1 at +4; all four when $05BB,X bit 6 is set), index + 1 mod 4
    STY SndPtr                  ; 8DB6
    LDA SndPeriodHistIndex,X    ; 8DB8
    CPX #$01                    ; 8DBB
    BNE B11D_8DC1               ; 8DBD
    ORA #$04                    ; 8DBF
B11D_8DC1:
    TAY                         ; 8DC1
    LDA SndPeriod+1             ; 8DC2
    STA SndPeriodHistHi,Y       ; 8DC4
    LDA SndPeriod               ; 8DC7
    STA SndPeriodHistLo,Y       ; 8DC9
    LDA SndEchoMode,X           ; 8DCC
    AND #$40                    ; 8DCF
    BEQ B11D_8DEE               ; 8DD1
    LDA SndEchoMode,X           ; 8DD3
    AND #$BF                    ; 8DD6
    STA SndEchoMode,X           ; 8DD8
    LDA #$03                    ; 8DDB
    STA SndScratch              ; 8DDD
B11D_8DDF:
    INY                         ; 8DDF
    LDA SndPeriod+1             ; 8DE0
    STA SndPeriodHistHi,Y       ; 8DE2
    LDA SndPeriod               ; 8DE5
    STA SndPeriodHistLo,Y       ; 8DE7
    DEC SndScratch              ; 8DEA
    BNE B11D_8DDF               ; 8DEC
B11D_8DEE:
    LDY SndPtr                  ; 8DEE
    INC SndPeriodHistIndex,X    ; 8DF0
    LDA SndPeriodHistIndex,X    ; 8DF3
    AND #$03                    ; 8DF6
    STA SndPeriodHistIndex,X    ; 8DF8
    RTS                         ; 8DFB
ApplyPeriodOffset:
; adds the channel's signed offset $0586,X to the period $FC/$FD
    LDA SndPeriodOffset,X       ; 8DFC
    STA SndPtr                  ; 8DFF
    BEQ B11D_8E14               ; 8E01
    BPL B11D_8E15               ; 8E03
    AND #$7F                    ; 8E05
    STA SndPtr                  ; 8E07
    LDA SndPeriod               ; 8E09
    CLC                         ; 8E0B
    ADC SndPtr                  ; 8E0C
    STA SndPeriod               ; 8E0E
    BCC B11D_8E14               ; 8E10
    INC SndPeriod+1             ; 8E12
B11D_8E14:
    RTS                         ; 8E14
B11D_8E15:
    LDA SndPeriod               ; 8E15
    SEC                         ; 8E17
    SBC SndPtr                  ; 8E18
    STA SndPeriod               ; 8E1A
    BCS B11D_8E20               ; 8E1C
    DEC SndPeriod+1             ; 8E1E
B11D_8E20:
    RTS                         ; 8E20
B11D_8E21:
    JSR SaveChannelStreamPos    ; 8E21
    DEY                         ; 8E24
    JMP PlayDrumNote            ; 8E25
SetNoteLengthFromStream:
; low nibble of the stream byte times $050D,X -> note length $0501,X
    LDA (SndStreamPtr),Y        ; 8E28
    AND #$0F                    ; 8E2A
SetNoteLength:
; note length $0501,X = A times the channel tempo $050D,X (entry after SetNoteLengthFromStream reads the nibble)
    STA SndPtr                  ; 8E2C
    BEQ B11D_8E3D               ; 8E2E
    LDA SndChanTempo,X          ; 8E30
B11D_8E33:
    CLC                         ; 8E33
    ADC SndChanTempo,X          ; 8E34
    DEC SndPtr                  ; 8E37
    BNE B11D_8E33               ; 8E39
    BEQ B11D_8E40               ; 8E3B
B11D_8E3D:
    LDA SndChanTempo,X          ; 8E3D
B11D_8E40:
    STA SndNoteTimer,X          ; 8E40
    CPX #$02                    ; 8E43
    BCS B11D_8E62               ; 8E45
    LDA SndChanMode,X           ; 8E47
    AND #$10                    ; 8E4A
    BEQ B11D_8E62               ; 8E4C
    LDA SndPitchEnvDelaySet,X   ; 8E4E
    STA SndPitchEnvDelay,X      ; 8E51
    INC SndPitchEnvDelay,X      ; 8E54
    LDA #$00                    ; 8E57
    STA SndPitchEnvStep,X       ; 8E59
    STA SndPitchEnvLoopCount,X  ; 8E5C
    STA SndPitchEnvLoopStep,X   ; 8E5F
B11D_8E62:
    CPX #$02                    ; 8E62
    BEQ B11D_8E78               ; 8E64
    CPX #$03                    ; 8E66
    BEQ B11D_8E21               ; 8E68
    LDA SndReleaseFraction,X    ; 8E6A
    JSR ScaleNoteLength         ; 8E6D
    STA SndReleaseTime,X        ; 8E70
    LDA #$01                    ; 8E73
    STA SndFadeTimer,X          ; 8E75
B11D_8E78:
    RTS                         ; 8E78
ScaleNoteLength:
; ($0501,X * (A & $0F)) / 16 into A
    AND #$0F                    ; 8E79
    STA SndPtr                  ; 8E7B
    LDA #$00                    ; 8E7D
    STA SndScratch              ; 8E7F
    STA SndScratch+1            ; 8E81
B11D_8E83:
    DEC SndPtr                  ; 8E83
    BMI B11D_8E95               ; 8E85
    CLC                         ; 8E87
    LDA SndNoteTimer,X          ; 8E88
    ADC SndScratch              ; 8E8B
    STA SndScratch              ; 8E8D
    BCC B11D_8E83               ; 8E8F
    INC SndScratch+1            ; 8E91
    BNE B11D_8E83               ; 8E93
B11D_8E95:
    ASL A                       ; 8E95
    ROL SndScratch+1            ; 8E96
    ASL A                       ; 8E98
    ROL SndScratch+1            ; 8E99
    ASL A                       ; 8E9B
    ROL SndScratch+1            ; 8E9C
    ASL A                       ; 8E9E
    ROL SndScratch+1            ; 8E9F
    LDA SndScratch+1            ; 8EA1
    RTS                         ; 8EA3
GetChannelRegOffset:
; X = channel -> APU register offset from a table; carry set for channel 0 while $050B is busy
    PHA                         ; 8EA4
    CPX #$00                    ; 8EA5
    BEQ B11D_8EB0               ; 8EA7
B11D_8EA9:
    CLC                         ; 8EA9
B11D_8EAA:
    LDA B11D_934B,X             ; 8EAA
    TAX                         ; 8EAD
    PLA                         ; 8EAE
    RTS                         ; 8EAF
B11D_8EB0:
    LDA SndChanSound+4          ; 8EB0
    BEQ B11D_8EA9               ; 8EB3
    SEC                         ; 8EB5
    BNE B11D_8EAA               ; 8EB6
B11D_8EB8:
    JSR SetNoteLength           ; 8EB8
    LDA #$00                    ; 8EBB
    CPX #$02                    ; 8EBD
    BNE B11D_8EC7               ; 8EBF
    JSR SilenceTriangle         ; 8EC1
    JMP B11D_8ED4               ; 8EC4
B11D_8EC7:
    LDA #$30                    ; 8EC7
    JSR GetChannelRegOffset     ; 8EC9
    BCS B11D_8ED4               ; 8ECC
    STA SQ1_VOL,X               ; 8ECE
    JSR ApuWriteDelay           ; 8ED1
B11D_8ED4:
    LDX SndCurChannel           ; 8ED4
    LDA SndChanFlags,X          ; 8ED7
    ORA #$40                    ; 8EDA
    STA SndChanFlags,X          ; 8EDC
    JMP SaveChannelStreamPos    ; 8EDF
B11D_8EE2:
    STA SndChanTempo,X          ; 8EE2
    INY                         ; 8EE5
    LDA (SndStreamPtr),Y        ; 8EE6
    CPX #$02                    ; 8EE8
    BEQ B11D_8F41               ; 8EEA
    AND #$F0                    ; 8EEC
    STA SndChanDuty,X           ; 8EEE
    LDA (SndStreamPtr),Y        ; 8EF1
    AND #$0F                    ; 8EF3
    STA SndNoteLevel,X          ; 8EF5
    INY                         ; 8EF8
    LDA (SndStreamPtr),Y        ; 8EF9
    AND #$40                    ; 8EFB
    BNE B11D_8F04               ; 8EFD
    LDA (SndStreamPtr),Y        ; 8EFF
    JMP B11D_8F10               ; 8F01
B11D_8F04:
    LDA SndChanMode,X           ; 8F04
    ORA #$80                    ; 8F07
    STA SndChanMode,X           ; 8F09
    LDA (SndStreamPtr),Y        ; 8F0C
    AND #$BF                    ; 8F0E
B11D_8F10:
    STA SndVolEnvelope,X        ; 8F10
    BPL B11D_8F19               ; 8F13
    LDA #$00                    ; 8F15
    BEQ B11D_8F1C               ; 8F17
B11D_8F19:
    LDA SndNoteLevel,X          ; 8F19
B11D_8F1C:
    STA SndVolumeLimit,X        ; 8F1C
    INY                         ; 8F1F
B11D_8F20:
    LDA (SndStreamPtr),Y        ; 8F20
    AND #$0F                    ; 8F22
    STA SndReleaseFraction,X    ; 8F24
    LDA (SndStreamPtr),Y        ; 8F27
    LSR A                       ; 8F29
    LSR A                       ; 8F2A
    LSR A                       ; 8F2B
    LSR A                       ; 8F2C
    STA SndFadeRate,X           ; 8F2D
    LDA SndFadeRate,X           ; 8F30
    BNE B11D_8F3A               ; 8F33
    LDA #$01                    ; 8F35
    STA SndFadeRate,X           ; 8F37
B11D_8F3A:
    STA SndFadeTimer,X          ; 8F3A
    INY                         ; 8F3D
    JMP ParseCommandsFormat0    ; 8F3E
B11D_8F41:
    STA SndNoteLevel+2          ; 8F41
    INY                         ; 8F44
    JMP ParseCommandsFormat0    ; 8F45
B11D_8F48:
    STA SndPtr                  ; 8F48
    LDA SndChanMode,X           ; 8F4A
    AND #$7F                    ; 8F4D
    STA SndChanMode,X           ; 8F4F
    LDA SndPtr                  ; 8F52
    CMP #$06                    ; 8F54
    BCS B11D_8F5F               ; 8F56
    STA SndOctave,X             ; 8F58
    INY                         ; 8F5B
    JMP ParseCommandsFormat0    ; 8F5C
B11D_8F5F:
    AND #$0F                    ; 8F5F
    SEC                         ; 8F61
    SBC #$06                    ; 8F62
    ASL A                       ; 8F64
    TAX                         ; 8F65
    LDA B11D_8F77,X             ; 8F66
    STA SndPtr                  ; 8F69
    INX                         ; 8F6B
    LDA B11D_8F77,X             ; 8F6C
    STA SndPtr+1                ; 8F6F
    LDX SndCurChannel           ; 8F71
    JMP (SndPtr)                ; 8F74
B11D_8F77:
; data region $23AF77-$23AF8A (table): sound command jump table at $8F77 (bank 11D), 10 words for $E6-$EF: the $C0-$FF dispatch at $8A42 (table $9365, entry 2 = $8F48 for $Ex) passes the low nibble; values >= 6 index LDA $8F77,X / INX / LDA $8F77,X at $8F66 with (A & $0F - 6) * 2, then JMP ($00F2) at $8F74
    .addr B11D_8F8B             ; 8F77
    .addr B11D_8FA2             ; 8F79
    .addr B11D_8FB4             ; 8F7B
    .addr B11D_8FB8             ; 8F7D
    .addr B11D_8FEA             ; 8F7F
    .addr B11D_8FFD             ; 8F81
    .addr B11D_904D             ; 8F83
    .addr B11D_907D             ; 8F85
    .addr B11D_908A             ; 8F87
    .addr B11D_907D             ; 8F89
B11D_8F8B:
; data region $23AF8B-$23AFB7 (code): sound command handlers for $E6, $E7, $E8 (entries 0-2 of the jump table $8F77, dispatched by JMP ($00F2) at $8F74)
    INY                         ; 8F8B
    LDA (SndStreamPtr),Y        ; 8F8C
    STA SndChanTempo,X          ; 8F8E
    LDA SndChanMode,X           ; 8F91
    BPL B11D_8F9E               ; 8F94
    LDA SndChanTempo,X          ; 8F96
    AND #$0F                    ; 8F99
    STA SndChanTempo,X          ; 8F9B
B11D_8F9E:
    INY                         ; 8F9E
    JMP ParseCommandsFormat0    ; 8F9F
B11D_8FA2:
    INY                         ; 8FA2
    LDA (SndStreamPtr),Y        ; 8FA3
    STA SndVolEnvelope,X        ; 8FA5
    LDA SndChanMode,X           ; 8FA8
    AND #$7F                    ; 8FAB
    STA SndChanMode,X           ; 8FAD
    INY                         ; 8FB0
    JMP ParseCommandsFormat0    ; 8FB1
B11D_8FB4:
    INY                         ; 8FB4
    JMP B11D_8F20               ; 8FB5
B11D_8FB8:
    INY                         ; 8FB8
    LDA (SndStreamPtr),Y        ; 8FB9
    BEQ B11D_8FD2               ; 8FBB
    AND #$0F                    ; 8FBD
    BEQ B11D_8FE2               ; 8FBF
    LDA (SndStreamPtr),Y        ; 8FC1
    STA SndAltDuty,X            ; 8FC3
    LDA SndChanMode,X           ; 8FC6
    ORA #$20                    ; 8FC9
    STA SndChanMode,X           ; 8FCB
B11D_8FCE:
    INY                         ; 8FCE
    JMP ParseCommandsFormat0    ; 8FCF
B11D_8FD2:
    LDA SndChanMode,X           ; 8FD2
    AND #$DF                    ; 8FD5
    STA SndChanMode,X           ; 8FD7
    LDA #$00                    ; 8FDA
    STA SndAltDuty,X            ; 8FDC
    JMP B11D_8FCE               ; 8FDF
B11D_8FE2:
    LDA (SndStreamPtr),Y        ; 8FE2
    STA SndChanDuty,X           ; 8FE4
    JMP B11D_8FCE               ; 8FE7
B11D_8FEA:
    INY                         ; 8FEA
    LDA (SndStreamPtr),Y        ; 8FEB
    BMI B11D_8FF7               ; 8FED
    ASL A                       ; 8FEF
B11D_8FF0:
    STA SndTranspose,X          ; 8FF0
    INY                         ; 8FF3
    JMP ParseCommandsFormat0    ; 8FF4
B11D_8FF7:
    ASL A                       ; 8FF7
    ORA #$80                    ; 8FF8
    JMP B11D_8FF0               ; 8FFA
B11D_8FFD:
; data region $23AFFD-$23B098 (code): sound command handlers for $EB-$EF (entries 5-9 of the jump table $8F77, dispatched by JMP ($00F2) at $8F74)
    INY                         ; 8FFD
    LDA (SndStreamPtr),Y        ; 8FFE
    BEQ B11D_9041               ; 9000
    SEC                         ; 9002
    SBC #$50                    ; 9003
    STA SndPitchEnvelope,X      ; 9005
    LDA SndChanMode,X           ; 9008
    ORA #$10                    ; 900B
    STA SndChanMode,X           ; 900D
    INY                         ; 9010
    LDA (SndStreamPtr),Y        ; 9011
    AND #$F0                    ; 9013
    LSR A                       ; 9015
    LSR A                       ; 9016
    LSR A                       ; 9017
    LSR A                       ; 9018
    CMP #$00                    ; 9019
    BEQ B11D_9033               ; 901B
    STA SndPtr                  ; 901D
    DEC SndPtr                  ; 901F
    BEQ B11D_9030               ; 9021
    LDA SndChanTempo,X          ; 9023
    CLC                         ; 9026
B11D_9027:
    ADC SndChanTempo,X          ; 9027
    DEC SndPtr                  ; 902A
    BNE B11D_9027               ; 902C
    BEQ B11D_9033               ; 902E
B11D_9030:
    LDA SndChanTempo,X          ; 9030
B11D_9033:
    STA SndPitchEnvDelaySet,X   ; 9033
    LDA (SndStreamPtr),Y        ; 9036
    AND #$0F                    ; 9038
    STA SndPitchEnvScale,X      ; 903A
    INY                         ; 903D
    JMP ParseCommandsFormat0    ; 903E
B11D_9041:
    LDA SndChanMode,X           ; 9041
    AND #$EF                    ; 9044
    STA SndChanMode,X           ; 9046
    INY                         ; 9049
    JMP ParseCommandsFormat0    ; 904A
B11D_904D:
    INY                         ; 904D
    LDA SndChanMode,X           ; 904E
    BPL B11D_905B               ; 9051
    LDA (SndStreamPtr),Y        ; 9053
    AND #$0F                    ; 9055
    BEQ B11D_9076               ; 9057
    BNE B11D_905F               ; 9059
B11D_905B:
    LDA (SndStreamPtr),Y        ; 905B
    BEQ B11D_9076               ; 905D
B11D_905F:
    CMP #$04                    ; 905F
    BCC B11D_9068               ; 9061
    SEC                         ; 9063
    SBC #$03                    ; 9064
    ORA #$10                    ; 9066
B11D_9068:
    ORA #$40                    ; 9068
    STA SndEchoMode,X           ; 906A
    LDA #$00                    ; 906D
    STA SndPeriodHistIndex,X    ; 906F
B11D_9072:
    INY                         ; 9072
    JMP ParseCommandsFormat0    ; 9073
B11D_9076:
    LDA #$80                    ; 9076
    STA SndEchoMode,X           ; 9078
    BNE B11D_9072               ; 907B
B11D_907D:
    INY                         ; 907D
    LDA (SndStreamPtr),Y        ; 907E
    STA SndPeriodOffset,X       ; 9080
    LDA SndChanFlags,X          ; 9083
    INY                         ; 9086
    JMP ParseCommandsFormat0    ; 9087
B11D_908A:
    INY                         ; 908A
    LDA (SndStreamPtr),Y        ; 908B
    STA SndFrameDivider         ; 908D
    LDA #$00                    ; 9090
    STA $0570                   ; 9092
    INY                         ; 9095
    JMP ParseCommandsFormat0    ; 9096
B11D_9099:
    LDA SndLoopStartLo,X        ; 9099
    STA SndStreamLo,X           ; 909C
    LDA SndLoopStartHi,X        ; 909F
    STA SndStreamHi,X           ; 90A2
    JMP B11D_90DB               ; 90A5
B11D_90A8:
    INY                         ; 90A8
    LDA (SndStreamPtr),Y        ; 90A9
    CMP #$FF                    ; 90AB
    BNE B11D_90D1               ; 90AD
    INY                         ; 90AF
    LDA (SndStreamPtr),Y        ; 90B0
    STA SndStreamLo,X           ; 90B2
    STA SndPtr                  ; 90B5
    INY                         ; 90B7
    LDA (SndStreamPtr),Y        ; 90B8
    STA SndStreamHi,X           ; 90BA
    STA SndStreamPtr+1          ; 90BD
    LDA SndPtr                  ; 90BF
    STA SndStreamPtr            ; 90C1
    LDY #$00                    ; 90C3
B11D_90C5:
    LDA SndChanFlags,X          ; 90C5
    LSR A                       ; 90C8
    BCS B11D_90CE               ; 90C9
    JMP ParseCommandsFormat0    ; 90CB
B11D_90CE:
    JMP ParseCommandsFormat1    ; 90CE
B11D_90D1:
    INC SndLoopCount,X          ; 90D1
    CMP SndLoopCount,X          ; 90D4
    BEQ B11D_90E9               ; 90D7
    BCS B11D_9099               ; 90D9
B11D_90DB:
    LDY #$00                    ; 90DB
    LDA SndStreamLo,X           ; 90DD
    STA SndStreamPtr            ; 90E0
    LDA SndStreamHi,X           ; 90E2
    STA SndStreamPtr+1          ; 90E5
    BNE B11D_90C5               ; 90E7
B11D_90E9:
    LDA #$00                    ; 90E9
    STA SndLoopCount,X          ; 90EB
    LDA SndChanFlags,X          ; 90EE
    AND #$F7                    ; 90F1
    STA SndChanFlags,X          ; 90F3
    INY                         ; 90F6
    TYA                         ; 90F7
    CLC                         ; 90F8
    ADC SndStreamPtr            ; 90F9
    STA SndStreamPtr            ; 90FB
    LDA #$00                    ; 90FD
    TAY                         ; 90FF
    ADC SndStreamPtr+1          ; 9100
    STA SndStreamPtr+1          ; 9102
    LDA SndChanFlags,X          ; 9104
    LSR A                       ; 9107
    BCS B11D_910D               ; 9108
    JMP ParseCommandsFormat0    ; 910A
B11D_910D:
    LDA SndChanFlags,X          ; 910D
    AND #$FB                    ; 9110
    STA SndChanFlags,X          ; 9112
    JMP ParseCommandsFormat1    ; 9115
RunStreamControl:
; sound driver: control commands $xB set loop point, $xC clear call flag, $xD call/return, $xE repeat or jump, $xF end (same code as RunStreamControl in the menu and other games); Smart Monkey bank 0EC $8B94
    CMP #$0E                    ; 9118
    BEQ B11D_90A8               ; 911A
    BCC B11D_9121               ; 911C
    JMP B11D_919D               ; 911E
B11D_9121:
    CMP #$0D                    ; 9121
    BEQ B11D_915E               ; 9123
    CMP #$0C                    ; 9125
    BEQ B11D_9152               ; 9127
    CMP #$0B                    ; 9129
    BEQ B11D_9138               ; 912B
    LDA (SndStreamPtr),Y        ; 912D
    AND #$0F                    ; 912F
    STA SndVolumeLimit,X        ; 9131
    INY                         ; 9134
    JMP ParseCommandsFormat0    ; 9135
B11D_9138:
    INY                         ; 9138
    TYA                         ; 9139
    CLC                         ; 913A
    ADC SndStreamPtr            ; 913B
    STA SndLoopStartLo,X        ; 913D
    LDA #$00                    ; 9140
    ADC SndStreamPtr+1          ; 9142
    STA SndLoopStartHi,X        ; 9144
    LDA SndChanFlags,X          ; 9147
    ORA #$08                    ; 914A
    STA SndChanFlags,X          ; 914C
    JMP RunSoundStream          ; 914F
B11D_9152:
    INY                         ; 9152
    LDA SndChanFlags,X          ; 9153
    AND #$DF                    ; 9156
    STA SndChanFlags,X          ; 9158
    JMP RunSoundStream          ; 915B
B11D_915E:
    LDA SndChanFlags,X          ; 915E
    AND #$20                    ; 9161
    BEQ B11D_9168               ; 9163
    JMP B11D_9186               ; 9165
B11D_9168:
    JSR ReadChannelStreamPtr    ; 9168
    INY                         ; 916B
    TYA                         ; 916C
    CLC                         ; 916D
    ADC SndStreamPtr            ; 916E
    STA SndReturnLo,X           ; 9170
    LDA #$00                    ; 9173
    TAY                         ; 9175
    ADC SndStreamPtr+1          ; 9176
    STA SndReturnHi,X           ; 9178
    LDA SndChanFlags,X          ; 917B
    ORA #$20                    ; 917E
    STA SndChanFlags,X          ; 9180
    JMP B11D_90DB               ; 9183
B11D_9186:
    LDA SndReturnLo,X           ; 9186
    STA SndStreamPtr            ; 9189
    LDA SndReturnHi,X           ; 918B
    STA SndStreamPtr+1          ; 918E
    LDA SndChanFlags,X          ; 9190
    AND #$DF                    ; 9193
    STA SndChanFlags,X          ; 9195
    LDY #$00                    ; 9198
    JMP RunSoundStream          ; 919A
B11D_919D:
    LDA SndChanSound,X          ; 919D
    STA SndScratch              ; 91A0
    LDA #$00                    ; 91A2
    STA SndChanSound,X          ; 91A4
    TXA                         ; 91A7
    ASL A                       ; 91A8
    TAX                         ; 91A9
    LDA B11D_9359,X             ; 91AA
    STA SndPtr                  ; 91AD
    INX                         ; 91AF
    LDA B11D_9359,X             ; 91B0
    STA SndPtr+1                ; 91B3
    LDX SndCurChannel           ; 91B5
    JMP (SndPtr)                ; 91B8
B11D_91BB:
    LDA #$30                    ; 91BB
    JSR GetChannelRegOffset     ; 91BD
    BCS B11D_91C8               ; 91C0
    STA SQ1_VOL,X               ; 91C2
    JSR ApuWriteDelay           ; 91C5
B11D_91C8:
    LDX SndCurChannel           ; 91C8
    RTS                         ; 91CB
SilenceTriangle:
; $4015 = $0B, triangle linear 0, $4015 = $0F
    LDA #$0B                    ; 91CC
    STA SND_CHN                 ; 91CE
    LDA #$00                    ; 91D1
    STA TRI_LINEAR              ; 91D3
    LDA #$0F                    ; 91D6
    STA SND_CHN                 ; 91D8
    RTS                         ; 91DB
B11D_91DC:
    LDX SndCurRegOffset         ; 91DC
    LDA #$30                    ; 91DF
    STA SQ1_VOL,X               ; 91E1
    JSR ApuWriteDelay           ; 91E4
    LDA #$7F                    ; 91E7
    STA SQ1_SWEEP,X             ; 91E9
    JSR ApuWriteDelay           ; 91EC
    LDA SndChanFlags+4          ; 91EF
    AND #$F9                    ; 91F2
    STA SndChanFlags+4          ; 91F4
    STX SndStoppedReg           ; 91F7
    LDA SndChanSound,X          ; 91FA
    BEQ B11D_9205               ; 91FD
    LDY SndCurRegOffset         ; 91FF
    JSR RestoreChannelVolume    ; 9202
B11D_9205:
    LDX SndCurChannel           ; 9205
    RTS                         ; 9208
B11D_9209:
; data region $23B209-$23B209 (code): bank 11D $9209: first byte (LDA opcode) of the noise channel's end routine (LDA #$30 / STA $400C / JSR $922F / RTS): entry 3 (word $9209 at $935F) of the per-channel end-routine table $9359, which the end-of-sound code reads at $91AA/$91B0 with X = channel * 2 (TXA / ASL A / TAX at $91A7) and enters with JMP ($00F2) at $91B8 when the sound on channel 3 (noise) ends; the read flag in the log is only the discarded read after the RTS at $9208; the rest is noted at $920A
    LDA #$30                    ; 9209
    STA NOISE_VOL               ; 920B
    JSR ApuWriteDelay           ; 920E
    RTS                         ; 9211
SaveChannelStreamPos:
; ($F0)+Y+1 -> stream pointer $0525/$052B,X
    INY                         ; 9212
    TYA                         ; 9213
    CLC                         ; 9214
    ADC SndStreamPtr            ; 9215
    STA SndStreamLo,X           ; 9217
    LDA #$00                    ; 921A
    ADC SndStreamPtr+1          ; 921C
    STA SndStreamHi,X           ; 921E
    RTS                         ; 9221
ReadChannelStreamPtr:
; next two stream bytes -> stream pointer $0525/$052B,X
    INY                         ; 9222
    LDA (SndStreamPtr),Y        ; 9223
    STA SndStreamLo,X           ; 9225
    INY                         ; 9228
    LDA (SndStreamPtr),Y        ; 9229
    STA SndStreamHi,X           ; 922B
    RTS                         ; 922E
ApuWriteDelay:
; ten NOPs and RTS, called after every APU register write
    NOP                         ; 922F
    NOP                         ; 9230
    NOP                         ; 9231
    NOP                         ; 9232
    NOP                         ; 9233
    NOP                         ; 9234
    NOP                         ; 9235
    NOP                         ; 9236
    NOP                         ; 9237
    NOP                         ; 9238
    RTS                         ; 9239
UpdateSound:
; sound request $05CD: $FF none, $FE stop all channels, else StartRequestedSound; then UpdateSoundChannels
    JSR CheckPowerOff           ; 923A
    LDA SndRequest              ; 923D
    CMP #$FF                    ; 9240
    BEQ B11D_9250               ; 9242
    CMP #$FE                    ; 9244
    BEQ B11D_9254               ; 9246
    JSR StartRequestedSound     ; 9248
    LDA #$FF                    ; 924B
    STA SndRequest              ; 924D
B11D_9250:
    JSR UpdateSoundChannels     ; 9250
    RTS                         ; 9253
B11D_9254:
    LDA #$00                    ; 9254
    STA SndChanSound            ; 9256
    STA SndChanSound+1          ; 9259
    STA SndChanSound+2          ; 925C
    STA SndChanSound+3          ; 925F
    STA SndChanSound+4          ; 9262
    STA SndChanSound+5          ; 9265
    JSR SilenceApu              ; 9268
    JSR UpdateSoundChannels     ; 926B
    LDA #$FF                    ; 926E
    STA SndRequest              ; 9270
    RTS                         ; 9273
StartRequestedSound:
; StartSound with the table entry for request $05CD
    LDY SndRequest              ; 9274
    LDA B11D_9620,Y             ; 9277
    JSR StartSound              ; 927A
    RTS                         ; 927D
PlayDrumSound:
; sound driver: drum played as a sound effect: number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; Smart Monkey bank 0EC $8CFA
    STA SndPeriodHistHi+2       ; 927E
    LDA #$3D                    ; 9281
    JSR SelectSoundStubY        ; 9283
    LDA SndPeriodHistHi+2       ; 9286
    JSR StartSound              ; 9289
    TAY                         ; 928C
    LDA #$07                    ; 928D
    RTS                         ; 928F
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; called first thing by UpdateSoundChannel, which reloads A
    LDY #$31                    ; 9290
    CMP #$32                    ; 9292
    BEQ B11D_929C               ; 9294
    CMP #$36                    ; 9296
    BEQ B11D_929C               ; 9298
    LDY #$3D                    ; 929A
B11D_929C:
    LDA #$07                    ; 929C
    RTS                         ; 929E
CheckPowerOff:
; CheckPowerSwitch, then UpdateIdleTimer (first call of UpdateSound)
    JSR CheckPowerSwitch        ; 929F
    JSR UpdateIdleTimer         ; 92A2
    RTS                         ; 92A5
CheckPowerSwitch:
; $412C bit 7 against the last state in $0FF0: on a change, power off or back to the menu
    LDA PowerSwitchState        ; 92A6
    EOR VT_412C                 ; 92A9
    AND #$80                    ; 92AC
    BEQ B11D_92E4               ; 92AE
    LDA VT_412C                 ; 92B0
    AND #$80                    ; 92B3
    STA PowerSwitchState        ; 92B5
    LDA PowerSwitchState        ; 92B8
    AND #$80                    ; 92BB
    BNE B11D_92DE               ; 92BD
    LDA PowerPressTime          ; 92BF
    CMP PowerShortPress         ; 92C2
    BCS B11D_92CA               ; 92C5
    JMP ReturnToMenu            ; 92C7
B11D_92CA:
    LDA #$04                    ; 92CA
    STA VT_411C                 ; 92CC
    LDA #$00                    ; 92CF
    STA WarmBootSignature       ; 92D1
    STA WarmBootSignature+1     ; 92D4
    STA WarmBootSignature+2     ; 92D7
    STA WarmBootSignature+3     ; 92DA
    RTS                         ; 92DD
B11D_92DE:
    LDA #$00                    ; 92DE
    STA PowerPressTime          ; 92E0
    RTS                         ; 92E3
B11D_92E4:
    LDA PowerSwitchState        ; 92E4
    BEQ B11D_92F3               ; 92E7
    LDA PowerPressTime          ; 92E9
    CMP #$FF                    ; 92EC
    BEQ B11D_92F3               ; 92EE
    INC PowerPressTime          ; 92F0
B11D_92F3:
    RTS                         ; 92F3
UpdateIdleTimer:
; unless $412C bit 7 is set, clears $0FF2/$0FF3 when a button is held, else counts it up and compares with $0FF7
    LDA VT_412C                 ; 92F4
    AND #$80                    ; 92F7
    BNE B11D_933E               ; 92F9
    LDA PadHeld                 ; 92FB
    BEQ B11D_9308               ; 92FD
    LDA #$00                    ; 92FF
    STA IdleTimer               ; 9301
    STA IdleTimer+1             ; 9304
    RTS                         ; 9307
B11D_9308:
    LDA IdleTimer               ; 9308
    CLC                         ; 930B
    ADC #$01                    ; 930C
    STA IdleTimer               ; 930E
    LDA IdleTimer+1             ; 9311
    ADC #$00                    ; 9314
    STA IdleTimer+1             ; 9316
    LDA IdleTimer+1             ; 9319
    CMP IdleLimit+1             ; 931C
    BCC B11D_933E               ; 931F
    BNE B11D_932B               ; 9321
    LDA IdleTimer               ; 9323
    CMP IdleLimit               ; 9326
    BCC B11D_933E               ; 9329
B11D_932B:
    LDA #$04                    ; 932B
    STA VT_411C                 ; 932D
    LDA #$00                    ; 9330
    STA WarmBootSignature       ; 9332
    STA WarmBootSignature+1     ; 9335
    STA WarmBootSignature+2     ; 9338
    STA WarmBootSignature+3     ; 933B
B11D_933E:
    RTS                         ; 933E
B11D_933F:
; data region $23B33F-$23B33F (table): bank 11D $933F: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $933F, read by LDA $933F,X at $8AAC in the noise-channel note routine $8A91 with X = the high nibble of the stream byte (four LSR at $8A93, TAX at $8AA6; nibble $F returns at $8AA0 and $C at $8AA5, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $927E at $8AB6 starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $933E sets it too; entries 1-11 are noted at $9340
    .byte $01
; data region $23B340-$23B34A (table): noise-note to sound number table at $933F, 12 entries: LDA $933F,X at $8AAC with X = high nibble of a noise-channel byte (0-B; $C is a rest at $8AA1, $D-$F are commands at $8A5D-$8A77)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B11D_934B:
    .byte $00,$04,$08,$0C,$00,$0C
B11D_9351:
    .addr StepVolumeEnvelope    ; 9351
; data region $23B353-$23B354 (table): sound jump table at $9351, 4 words indexed by channel flags $0513,X & $06 (LDA $9351,Y / INY / LDA $9351,Y at $8782, then JMP ($00F2))
    .addr B11D_8879             ; 9353
    .addr B11D_888D             ; 9355
    .addr B11D_88DE             ; 9357
B11D_9359:
; data region $23B359-$23B360 (table): per-channel end-of-sound jump table at $9359, 6 words for channels 0-5: TXA / ASL / TAX / LDA $9359,X at $91AA
    .addr B11D_91BB             ; 9359
    .addr B11D_91BB             ; 935B
    .addr SilenceTriangle       ; 935D
    .addr B11D_9209             ; 935F
    .addr B11D_91DC             ; 9361
    .addr B11D_91BB             ; 9363
B11D_9365:
    .addr B11D_8EB8             ; 9365
    .addr B11D_8EE2             ; 9367
    .addr B11D_8F48             ; 9369
    .addr RunStreamControl      ; 936B
B11D_936D:
; data region $23B36D-$23B3B4 (table): note period table, 36 words: read at $8D07 (base $9385, note*2 + transpose $058E) and at $8CA2 (negative transpose, base $936D = $9385 - 24), same layout as the note period table of Patch n Go
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B11D_9385:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B11D_93B5:
; data region $23B3B5-$23B3C8 (sound): sound headers of sounds 1-5 (channel count - 1, then channel and stream pointer), pointed at by entries 1-5 of the sound pointer table $9650; sounds 1-5 are the drum sounds that noise notes 0-4 select through the table $933F
    .byte $00,$05
    .addr B11D_9603             ; 93B7
B11D_93B9:
    .byte $00,$05
    .addr B11D_9603             ; 93BB
B11D_93BD:
    .byte $00,$05
    .addr B11D_9609             ; 93BF
B11D_93C1:
    .byte $00,$05
    .addr B11D_9616             ; 93C3
B11D_93C5:
    .byte $00,$05
    .addr B11D_9616             ; 93C7
B11D_93C9:
; data region $23B3C9-$23B523 (table): envelope pointer table ($93C9, 49 words, up to the first record $942B) and the 49 envelope records it points at ($942B-$9592, contiguous, each ending with $FF or $FE count), read by StepVolumeEnvelope $87D2 and StepPitchEnvelope $8966 through ($F2),Y
    .addr B11D_942B             ; 93C9
    .addr B11D_9431             ; 93CB
    .addr B11D_9437             ; 93CD
    .addr B11D_943D             ; 93CF
    .addr B11D_9443             ; 93D1
    .addr B11D_944A             ; 93D3
    .addr B11D_9450             ; 93D5
    .addr B11D_9456             ; 93D7
    .addr B11D_945C             ; 93D9
    .addr B11D_9463             ; 93DB
    .addr B11D_9467             ; 93DD
    .addr B11D_946D             ; 93DF
    .addr B11D_9473             ; 93E1
    .addr B11D_947D             ; 93E3
    .addr B11D_9483             ; 93E5
    .addr B11D_9489             ; 93E7
    .addr B11D_948E             ; 93E9
    .addr B11D_9495             ; 93EB
    .addr B11D_949C             ; 93ED
    .addr B11D_94A2             ; 93EF
    .addr B11D_94A7             ; 93F1
    .addr B11D_94AD             ; 93F3
    .addr B11D_94B4             ; 93F5
    .addr B11D_94BA             ; 93F7
    .addr B11D_94C1             ; 93F9
    .addr B11D_94C7             ; 93FB
    .addr B11D_94D0             ; 93FD
    .addr B11D_94D5             ; 93FF
    .addr B11D_94DC             ; 9401
    .addr B11D_94E2             ; 9403
    .addr B11D_94E9             ; 9405
    .addr B11D_94EF             ; 9407
    .addr B11D_94F5             ; 9409
    .addr B11D_94FE             ; 940B
    .addr B11D_9506             ; 940D
    .addr B11D_950C             ; 940F
    .addr B11D_9511             ; 9411
    .addr B11D_9517             ; 9413
    .addr B11D_951E             ; 9415
    .addr B11D_9525             ; 9417
    .addr B11D_952B             ; 9419
    .addr B11D_9532             ; 941B
    .addr B11D_9541             ; 941D
    .addr B11D_9550             ; 941F
    .addr B11D_955F             ; 9421
    .addr B11D_956E             ; 9423
    .addr B11D_9573             ; 9425
    .addr B11D_9574             ; 9427
    .addr B11D_9584             ; 9429
B11D_942B:
    .byte $14,$25,$34,$30,$11,$FF
B11D_9431:
    .byte $16,$25,$34,$30,$11,$FF
B11D_9437:
    .byte $15,$16,$15,$14,$13,$FF
B11D_943D:
    .byte $14,$25,$34,$43,$52,$FF
B11D_9443:
    .byte $18,$17,$16,$15,$14,$13,$FF
B11D_944A:
    .byte $14,$25,$36,$35,$34,$FF
B11D_9450:
    .byte $17,$28,$37,$30,$12,$FF
B11D_9456:
    .byte $17,$16,$15,$14,$13,$FF
B11D_945C:
    .byte $14,$15,$16,$15,$14,$13,$FF
B11D_9463:
    .byte $16,$25,$34,$FF
B11D_9467:
    .byte $16,$15,$34,$43,$52,$FF
B11D_946D:
    .byte $14,$14,$34,$43,$52,$FF
B11D_9473:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B11D_947D:
    .byte $16,$15,$34,$43,$52,$FF
B11D_9483:
    .byte $1A,$24,$23,$12,$11,$FF
B11D_9489:
    .byte $19,$25,$34,$43,$FF
B11D_948E:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B11D_9495:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B11D_949C:
    .byte $16,$15,$24,$33,$43,$FF
B11D_94A2:
    .byte $17,$15,$14,$43,$FF
B11D_94A7:
    .byte $1B,$16,$25,$34,$43,$FF
B11D_94AD:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B11D_94B4:
    .byte $19,$16,$25,$34,$43,$FF
B11D_94BA:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B11D_94C1:
    .byte $16,$16,$15,$14,$13,$FF
B11D_94C7:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B11D_94D0:
    .byte $18,$35,$24,$13,$FF
B11D_94D5:
    .byte $17,$16,$35,$34,$33,$12,$FF
B11D_94DC:
    .byte $15,$16,$15,$14,$13,$FF
B11D_94E2:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B11D_94E9:
    .byte $1A,$18,$17,$16,$15,$FF
B11D_94EF:
    .byte $18,$16,$25,$34,$43,$FF
B11D_94F5:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B11D_94FE:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B11D_9506:
    .byte $16,$15,$24,$33,$42,$FF
B11D_950C:
    .byte $14,$25,$34,$43,$FF
B11D_9511:
    .byte $15,$27,$16,$15,$14,$FF
B11D_9517:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B11D_951E:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B11D_9525:
    .byte $14,$16,$15,$14,$13,$FF
B11D_952B:
    .byte $14,$14,$35,$44,$53,$42,$FF
B11D_9532:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B11D_9541:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B11D_9550:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B11D_955F:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B11D_956E:
    .byte $FB,$10,$17,$FE,$FF
B11D_9573:
    .byte $FF
B11D_9574:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B11D_9584:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B11D_9593:
    .byte $0F
B11D_9594:
    .byte $00
B11D_9595:
    .byte $05
B11D_9596:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B11D_9603:
    .byte $01,$45,$24,$21,$11,$FF
B11D_9609:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B11D_9616:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B11D_9620:
    .byte $28,$29,$2A,$2B,$2C
; data region $23B625-$23B62E (table): DMC sample table at $9593, 4 bytes ($4010-$4013) per entry, read at $8AFC with X = (noise note 0-B + $0584 (3, $0F or $1B, set at $8AC9-$8ADF)) * 4 or (sound - $35) * 4 for sounds $37-$3B from the table $933F: entries 0-$26; the last entries overlap the request table at $9620
    .byte $2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36
; data region $23B62F-$23B62F (unused): entry 15 ($37, a DMC sample) of the sound request table at $9620, read by LDA $9620,Y at $9277 (StartRequestedSound) with Y = SndRequest; the game only requests 1, 2 and $10-$13 (STA SndRequest at $C7BF, $C7F1, $CA32, $CC4B, $CDD3, $D04D) and $FE (stop, $FEE5)
    .byte $37,$06,$07,$08,$09,$0A,$0B,$0C,$0D
; data region $23B638-$23B64F (unused): entries 24-47 ($0E-$25) of the sound request table at $9620 (LDA $9620,Y at $9277, Y = SndRequest); the game only requests 1, 2 and $10-$13, so these entries are never read
    .byte $0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D
    .byte $1E,$1F,$20,$21,$22,$23,$24,$25
B11D_9650:
; data region $23B650-$23B651 (unused): entry 0 ($0000) of the sound header table at $9650 (LDA $9650,Y / $9651,Y at $85E6/$85EC, Y = 2 * sound number): sound 0 is no sound; no entry of the request table at $9620 or the drum table at $933F gives sound 0
    .byte $00,$00
; data region $23B652-$23B65B (table): sound pointer table at $9650 (LDA $9650,Y in StartSound $85C9), entries 1-5: the drum sounds 1-5 selected by noise notes through the table $933F
    .addr B11D_93B5             ; 9652
    .addr B11D_93B9             ; 9654
    .addr B11D_93BD             ; 9656
    .addr B11D_93C1             ; 9658
    .addr B11D_93C5             ; 965A
    .addr B11D_9DD1             ; 965C
    .addr B11D_9DDB             ; 965E
    .addr B11D_9E7E             ; 9660
    .addr B11D_9DFF             ; 9662
    .addr B11D_9E1E             ; 9664
    .addr B11D_9E36             ; 9666
    .addr B11D_9E4C             ; 9668
    .addr B11D_9E61             ; 966A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
    .addr B11D_9812             ; 96A0
    .addr B11D_96AA             ; 96A2
    .addr B11D_9A4B             ; 96A4
    .addr B11D_9C38             ; 96A6
    .addr B11D_9935             ; 96A8
B11D_96AA:
    .byte $02,$00
    .addr B11D_96B4             ; 96AC
    .byte $01
    .addr B11D_9728             ; 96AF
    .byte $02
    .addr B11D_979C             ; 96B2
B11D_96B4:
    .byte $E9,$30,$EA,$03,$D5,$B1,$17,$72,$E3,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$21,$21,$21,$21,$21,$21,$21,$21,$41,$41,$41,$41,$41,$41,$41
    .byte $41,$51,$51,$71,$51,$41,$41,$51,$41,$21,$21,$91,$21,$21,$21,$91
    .byte $21,$41,$41,$B1,$41,$41,$41,$B1,$41,$E2,$01,$E3,$B1,$A1,$91,$81
    .byte $71,$61,$51,$E2,$21,$11,$01,$E3,$B1,$A1,$91,$81,$71,$21,$E2,$21
    .byte $21,$01,$E3,$21,$21,$B1,$91,$41,$41,$E2,$01,$E3,$41,$41,$41,$B1
    .byte $41,$21,$51,$91,$C1,$01,$51,$91,$C1,$E4,$B1,$E3,$21,$73,$07,$FE
    .byte $FF
    .addr B11D_96B4             ; 9725
; data region $23B727-$23B727 (unused): a $FD byte after the closing $FE $FF jump (to $96B4) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_9728:
    .byte $EA,$03,$D5,$B1,$17,$72,$E3,$01,$C1,$41,$C1,$51,$C1,$91,$C1,$21
    .byte $C1,$21,$C1,$E4,$B1,$C1,$E3,$71,$C1,$41,$01,$41,$01,$E4,$71,$E3
    .byte $01,$41,$01,$21,$21,$41,$21,$01,$01,$21,$01,$21,$91,$51,$91,$21
    .byte $91,$51,$91,$E4,$B1,$E3,$71,$41,$71,$E4,$B1,$E3,$71,$41,$71,$01
    .byte $C1,$01,$C1,$01,$C1,$01,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$21
    .byte $C1,$21,$21,$21,$C1,$C1,$41,$01,$C1,$41,$C1,$41,$C1,$71,$C1,$21
    .byte $C1,$C1,$51,$01,$C1,$C1,$51,$21,$C1,$71,$71,$01,$C1,$41,$71,$FE
    .byte $FF
    .addr B11D_9728             ; 9799
; data region $23B79B-$23B79B (unused): a $FD byte after the closing $FE $FF jump (to $9728) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_979C:
    .byte $EA,$03,$D5,$02,$E3,$01,$C1,$41,$C1,$51,$C1,$91,$C1,$21,$C1,$21
    .byte $C1,$E4,$B1,$C1,$E3,$71,$C1,$01,$C1,$C1,$41,$01,$C1,$C1,$01,$21
    .byte $21,$C1,$21,$01,$01,$C1,$01,$21,$C1,$51,$91,$21,$C1,$51,$91,$E4
    .byte $B1,$C1,$E3,$41,$C1,$E4,$B1,$C1,$E3,$41,$C1,$01,$C1,$01,$C1,$01
    .byte $C1,$C1,$01,$E4,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$E3,$21,$E4
    .byte $B1,$E3,$71,$51,$21,$71,$41,$01,$71,$41,$71,$E4,$B1,$E3,$71,$41
    .byte $71,$21,$91,$51,$91,$01,$91,$51,$91,$21,$21,$71,$71,$01,$71,$41
    .byte $71,$FE,$FF
    .addr B11D_979C             ; 980F
; data region $23B811-$23B811 (unused): a $FD byte after the closing $FE $FF jump (to $979C) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_9812:
    .byte $02,$00
    .addr B11D_981C             ; 9814
    .byte $01
    .addr B11D_9882             ; 9817
    .byte $02
    .addr B11D_98EB             ; 981A
B11D_981C:
    .byte $E9,$30,$EA,$02,$D6,$B1,$17,$72,$E3,$70,$50,$40,$20,$01,$01,$E4
    .byte $B1,$B1,$A1,$C1,$E3,$70,$50,$40,$20,$01,$01,$E4,$B1,$B1,$A1,$C1
    .byte $E3,$90,$70,$50,$40,$21,$21,$90,$70,$50,$40,$21,$C1,$70,$50,$40
    .byte $20,$0B,$E4,$90,$B0,$E3,$00,$20,$40,$20,$00,$E4,$B0,$90,$B0,$E3
    .byte $00,$20,$40,$20,$00,$E4,$B0,$E3,$20,$40,$50,$70,$90,$70,$50,$40
    .byte $20,$40,$50,$70,$90,$70,$50,$40,$21,$01,$E4,$B1,$91,$73,$E3,$23
    .byte $0F,$FE,$FF
    .addr B11D_981C             ; 987F
; data region $23B881-$23B881 (unused): a $FD byte after the closing $FE $FF jump (to $981C) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_9882:
    .byte $EA,$02,$D6,$B1,$17,$72,$E4,$71,$71,$E3,$00,$20,$41,$E4,$71,$71
    .byte $50,$40,$21,$71,$71,$E3,$00,$20,$41,$E4,$71,$71,$E3,$50,$40,$21
    .byte $21,$51,$20,$50,$90,$50,$51,$21,$E4,$71,$E3,$21,$21,$71,$01,$41
    .byte $71,$E2,$01,$E3,$71,$41,$E4,$91,$E3,$41,$91,$41,$E4,$91,$E3,$41
    .byte $91,$41,$E4,$91,$E3,$21,$51,$21,$E4,$91,$E3,$21,$51,$21,$E4,$71
    .byte $E3,$01,$41,$01,$E4,$71,$B1,$E3,$21,$E4,$B1,$E3,$01,$71,$41,$71
    .byte $01,$71,$41,$71,$FE,$FF
    .addr B11D_9882             ; 98E8
; data region $23B8EA-$23B8EA (unused): a $FD byte after the closing $FE $FF jump (to $9882) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_98EB:
    .byte $EA,$02,$D6,$02,$E3,$01,$C1,$C1,$01,$01,$C1,$C1,$21,$01,$C1,$01
    .byte $C1,$01,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$C1,$C1,$21,$21,$C1,$01
    .byte $C1,$41,$C1,$01,$C1,$41,$C1,$C1,$41,$41,$C1,$C1,$91,$21,$C1,$C1
    .byte $21,$21,$C1,$51,$C1,$01,$C1,$41,$C1,$21,$C1,$C1,$71,$01,$C1,$71
    .byte $C1,$01,$C1,$71,$71,$FE,$FF
    .addr B11D_98EB             ; 9932
; data region $23B934-$23B934 (unused): a $FD byte after the closing $FE $FF jump (to $98EB) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_9935:
    .byte $02,$00
    .addr B11D_993F             ; 9937
    .byte $01
    .addr B11D_9995             ; 993A
    .byte $02
    .addr B11D_9A01             ; 993D
B11D_993F:
    .byte $E9,$30,$EA,$03,$D6,$70,$02,$12,$E3,$40,$72,$90,$E2,$02,$E3,$40
    .byte $72,$90,$E2,$02,$E3,$91,$51,$41,$21,$55,$21,$E4,$B0,$E3,$42,$40
    .byte $72,$E4,$B0,$E3,$42,$40,$72,$41,$21,$01,$E4,$B1,$E3,$07,$00,$92
    .byte $90,$52,$51,$C1,$01,$C1,$E4,$70,$E3,$42,$40,$02,$21,$C1,$E4,$71
    .byte $C1,$E3,$00,$92,$90,$52,$50,$22,$73,$E4,$70,$E3,$42,$40,$02,$23
    .byte $03,$FE,$FF
    .addr B11D_993F             ; 9992
; data region $23B994-$23B994 (unused): a $FD byte after the closing $FE $FF jump (to $993F) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_9995:
    .byte $EA,$03,$D6,$B1,$17,$72,$E4,$00,$70,$40,$70,$00,$90,$50,$90,$00
    .byte $70,$40,$70,$00,$90,$50,$90,$21,$91,$71,$51,$51,$21,$71,$21,$70
    .byte $E3,$40,$E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$E3,$40
    .byte $E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$70,$70,$70,$20
    .byte $20,$70,$70,$01,$41,$71,$41,$01,$91,$51,$91,$01,$91,$51,$91,$01
    .byte $71,$41,$71,$71,$41,$01,$71,$01,$91,$51,$91,$21,$51,$21,$71,$01
    .byte $71,$41,$71,$71,$41,$01,$41,$FE,$FF
    .addr B11D_9995             ; 99FE
; data region $23BA00-$23BA00 (unused): a $FD byte after the closing $FE $FF jump (to $9995) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_9A01:
    .byte $EA,$03,$D6,$02,$E3,$01,$C1,$91,$C1,$01,$C1,$51,$C1,$91,$51,$41
    .byte $21,$21,$91,$51,$91,$41,$C1,$41,$C1,$71,$C1,$41,$C1,$01,$C1,$41
    .byte $C1,$01,$C1,$01,$01,$01,$C1,$91,$C1,$51,$C1,$91,$C1,$41,$C1,$01
    .byte $C1,$71,$C1,$01,$C1,$01,$91,$51,$91,$51,$C1,$21,$C1,$01,$C1,$71
    .byte $C1,$01,$C1,$01,$01,$FE,$FF
    .addr B11D_9A01             ; 9A48
; data region $23BA4A-$23BA4A (unused): a $FD byte after the closing $FE $FF jump (to $9A01) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_9A4B:
    .byte $02,$00
    .addr B11D_9A55             ; 9A4D
    .byte $01
    .addr B11D_9B07             ; 9A50
    .byte $02
    .addr B11D_9BA6             ; 9A53
B11D_9A55:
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
    .addr B11D_9A55             ; 9B04
; data region $23BB06-$23BB06 (unused): a $FD byte after the closing $FE $FF jump (to $9A55) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_9B07:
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
    .addr B11D_9B07             ; 9BA3
; data region $23BBA5-$23BBA5 (unused): a $FD byte after the closing $FE $FF jump (to $9B07) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_9BA6:
    .byte $EA,$03,$D5,$02,$E3,$01,$C1,$01,$C1,$41,$C1,$01,$C1,$01,$01,$41
    .byte $C1,$71,$C1,$41,$C1,$51,$51,$51,$C1,$01,$C1,$91,$C1,$01,$C1,$91
    .byte $C1,$51,$C1,$91,$C1,$21,$C1,$71,$C1,$21,$C1,$71,$C1,$21,$21,$71
    .byte $C1,$71,$C1,$71,$C1,$21,$C1,$41,$C1,$21,$C1,$41,$C1,$21,$21,$21
    .byte $71,$01,$C1,$71,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $C1,$21,$C1,$C1,$21,$41,$41,$41,$C1,$21,$C1,$21,$C1,$21,$C1,$71
    .byte $C1,$01,$01,$01,$C1,$01,$01,$01,$C1,$41,$C1,$41,$41,$51,$51,$21
    .byte $C1,$21,$C1,$21,$21,$51,$C1,$51,$41,$51,$C1,$21,$C1,$21,$C1,$41
    .byte $C1,$21,$C1,$71,$C1,$01,$C1,$01,$C1,$01,$01,$01,$01,$FE,$FF
    .addr B11D_9BA6             ; 9C35
; data region $23BC37-$23BC37 (unused): a $FD byte after the closing $FE $FF jump (to $9BA6) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_9C38:
    .byte $02,$00
    .addr B11D_9C42             ; 9C3A
    .byte $01
    .addr B11D_9CDB             ; 9C3D
    .byte $02
    .addr B11D_9D57             ; 9C40
B11D_9C42:
    .byte $E9,$30,$EA,$05,$D5,$70,$02,$12,$E3,$90,$B0,$E2,$11,$E3,$90,$B0
    .byte $E2,$01,$E3,$90,$B0,$E2,$10,$E3,$B0,$90,$B0,$E2,$01,$E3,$90,$B0
    .byte $E2,$10,$E3,$B0,$90,$B0,$E2,$01,$41,$15,$40,$20,$11,$41,$E3,$81
    .byte $E2,$40,$20,$11,$41,$E3,$71,$E2,$40,$20,$11,$41,$E3,$81,$E2,$41
    .byte $E3,$93,$C1,$E2,$00,$E3,$A0,$91,$E2,$00,$E3,$A0,$81,$E2,$00,$E3
    .byte $A0,$90,$A0,$E2,$00,$E3,$A0,$81,$E2,$00,$E3,$B0,$90,$A0,$E2,$00
    .byte $E3,$A0,$81,$E2,$51,$E3,$95,$90,$B0,$E2,$00,$E3,$B0,$E2,$00,$20
    .byte $41,$E3,$90,$B0,$E2,$00,$E3,$B0,$E2,$00,$20,$41,$E3,$90,$B0,$E2
    .byte $00,$E3,$B0,$90,$B0,$E2,$00,$E3,$B0,$E2,$00,$20,$41,$E3,$41,$61
    .byte $81,$91,$81,$91,$FE,$FF
    .addr B11D_9C42             ; 9CD8
; data region $23BCDA-$23BCDA (unused): a $FD byte after the closing $FE $FF jump (to $9C42) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_9CDB:
    .byte $EA,$05,$D5,$B1,$17,$72,$C1,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$C1,$41,$C1,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$51,$E3,$01,$E4
    .byte $01,$E3,$01,$E4,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$91,$C1,$91,$C1
    .byte $91,$E3,$41,$01,$41,$E4,$91,$E3,$41,$01,$41,$E4,$91,$C1,$41,$C1
    .byte $41,$C1,$41,$C1,$41,$C1,$41,$FE,$FF
    .addr B11D_9CDB             ; 9D54
; data region $23BD56-$23BD56 (unused): a $FD byte after the closing $FE $FF jump (to $9CDB) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_9D57:
    .byte $EA,$05,$D5,$02,$C1,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3
    .byte $41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3
    .byte $41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3
    .byte $41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$C1
    .byte $41,$C1,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$51,$E3,$01,$E4,$01,$E3
    .byte $01,$E4,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$91,$C1,$91,$C1,$91,$E3
    .byte $41,$01,$41,$E4,$91,$E3,$41,$01,$41,$E4,$91,$C1,$41,$C1,$41,$C1
    .byte $41,$C1,$41,$C1,$41,$FE,$FF
    .addr B11D_9D57             ; 9DCE
; data region $23BDD0-$23BDD0 (unused): a $FD byte after the closing $FE $FF jump (to $9D57) of the sound stream before it: the jump is always taken, so the stream parser never reads it
    .byte $FD
B11D_9DD1:
    .byte $00,$04
    .addr B11D_9DD5             ; 9DD3
B11D_9DD5:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B11D_9DDB:
    .byte $00,$04
    .addr B11D_9DDF             ; 9DDD
B11D_9DDF:
    .byte $08,$50,$8B,$00,$00,$51,$05,$60,$52,$FF
; data region $23BDE9-$23BDFE (unused): bank 11D $9DE9-$9DFE: a sound header at $9DE9 (1 track: channel 4, stream $9DED) and its stream ($9DED-$9DF7, ending $FF), followed by 7 more stream bytes ending $FF ($9DF8-$9DFE); no entry of the sound header table at $9650 (sounds 0-44) points at $9DE9, and there is no word, immediate pair or operand for it in the module's banks
    .byte $00,$04,$ED,$9D,$02,$A2,$98,$11,$20,$03,$07,$72,$05,$3F,$FF,$52
    .byte $27,$A0,$80,$72,$5D,$FF
B11D_9DFF:
    .byte $00,$04
    .addr B11D_9E03             ; 9E01
B11D_9E03:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B11D_9E1E:
    .byte $00,$04
    .addr B11D_9E22             ; 9E20
B11D_9E22:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B11D_9E36:
    .byte $00,$05
    .addr B11D_9E3A             ; 9E38
B11D_9E3A:
    .byte $01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD,$BC,$EF,$EF,$EE
    .byte $EF,$FF
B11D_9E4C:
    .byte $00,$04
    .addr B11D_9E50             ; 9E4E
B11D_9E50:
    .byte $03,$33,$83,$64,$33,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$00
    .byte $FF
B11D_9E61:
    .byte $00,$05
    .addr B11D_9E65             ; 9E63
B11D_9E65:
    .byte $01,$4E,$6E,$9E,$CE,$EE,$EE,$DE,$CE,$BE,$AE,$9E,$8E,$7E,$7E,$6E
    .byte $5E,$4E,$3E,$2E,$2E,$2E,$06,$FF
; data region $23BE7D-$23BE7D (unused): a $FD byte after the $FF that ends the sound stream at $9E65: the stream parser stops at $FF, so it never reads it
    .byte $FD
B11D_9E7E:
    .byte $00,$04
    .addr B11D_9E82             ; 9E80
B11D_9E82:
    .byte $0F,$A0,$C0,$F0,$EF,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
