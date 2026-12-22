; Road Race -- bank $0BC, file $178000-$179FFF, CPU $8000-$9FFF
; code 2911 bytes, CPU data 1457, graphics 3680, untouched 2644
.segment "BANK_0BC"

    .byte $0C
B0BC_8001:
; data region $178001-$178078 (table): frame pointer table at $8001 (bank 0BC, 60 entries up to the first record), read by DrawObject/DrawSpriteByIndex
    .addr B0BC_8079             ; 8001
    .addr B0BC_8095             ; 8003
    .addr B0BC_80C1             ; 8005
    .addr B0BC_80F5             ; 8007
    .addr B0BC_8119             ; 8009
    .addr B0BC_813D             ; 800B
    .addr B0BC_8159             ; 800D
    .addr B0BC_8175             ; 800F
    .addr B0BC_8191             ; 8011
    .addr B0BC_81AD             ; 8013
    .addr B0BC_81C9             ; 8015
    .addr B0BC_81E5             ; 8017
    .addr B0BC_8201             ; 8019
    .addr B0BC_821D             ; 801B
    .addr B0BC_8239             ; 801D
    .addr B0BC_8255             ; 801F
    .addr B0BC_8271             ; 8021
    .addr B0BC_828D             ; 8023
    .addr B0BC_82A9             ; 8025
    .addr B0BC_82CD             ; 8027
    .addr B0BC_82F1             ; 8029
    .addr B0BC_8315             ; 802B
    .addr B0BC_8339             ; 802D
    .addr B0BC_8355             ; 802F
    .addr B0BC_8371             ; 8031
    .addr B0BC_838D             ; 8033
    .addr B0BC_83A9             ; 8035
    .addr B0BC_83C5             ; 8037
    .addr B0BC_83E1             ; 8039
    .addr B0BC_83FD             ; 803B
    .addr B0BC_8415             ; 803D
    .addr B0BC_842D             ; 803F
    .addr B0BC_8445             ; 8041
    .addr B0BC_845D             ; 8043
    .addr B0BC_8475             ; 8045
    .addr B0BC_848D             ; 8047
    .addr B0BC_84A5             ; 8049
    .addr B0BC_84BD             ; 804B
    .addr B0BC_84D5             ; 804D
    .addr B0BC_84ED             ; 804F
    .addr B0BC_8515             ; 8051
    .addr B0BC_853D             ; 8053
    .addr B0BC_8555             ; 8055
    .addr B0BC_856D             ; 8057
    .addr B0BC_8585             ; 8059
    .addr B0BC_859D             ; 805B
    .addr B0BC_85B5             ; 805D
    .addr B0BC_85CD             ; 805F
    .addr B0BC_85E5             ; 8061
    .addr B0BC_85FD             ; 8063
    .addr B0BC_8615             ; 8065
    .addr B0BC_862D             ; 8067
    .addr B0BC_8659             ; 8069
    .addr B0BC_8685             ; 806B
    .addr B0BC_86B1             ; 806D
    .addr B0BC_86DD             ; 806F
    .addr B0BC_8711             ; 8071
    .addr B0BC_8729             ; 8073
    .addr B0BC_8745             ; 8075
    .addr B0BC_8761             ; 8077
B0BC_8079:
; data region $178079-$17808A (sprite): frame record $8079 (entry 0) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 807B
    .byte $00,$00,$00,$00,$00,$00,$07,$08,$09,$08,$07,$08,$09,$08
; data region $17808B-$17808B (unused): byte +$12 of frame record $8079 (entry 0 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$02,$F9,$F8,$01,$00,$F9,$00,$03,$00
B0BC_8095:
; data region $178095-$1780A6 (sprite): frame record $8095 (entry 1) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8097
    .byte $00,$00,$00,$00,$00,$00,$0B,$0C,$15,$0C,$0B,$0C,$15,$0C,$94,$06
    .byte $F5,$F4,$05,$00,$F5,$FC,$07,$00,$F5,$04,$09,$00,$05,$F4,$0B,$00
    .byte $05,$FC,$0D,$00,$05,$04,$0F,$00
B0BC_80C1:
; data region $1780C1-$1780D2 (sprite): frame record $80C1 (entry 2) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 80C3
    .byte $00,$00,$00,$00,$00,$00,$0F,$FB,$11,$0B,$0F,$10,$11,$10
; data region $1780D3-$1780D3 (unused): byte +$12 of frame record $80C1 (entry 2 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$08,$F1,$F0,$11,$00,$F1,$F8,$13,$00,$F1,$00,$15,$00,$F1,$08
    .byte $17,$00,$01,$F0,$19,$00,$01,$F8,$1B,$00,$01,$00,$1D,$00,$01,$08
    .byte $1F,$00
B0BC_80F5:
; data region $1780F5-$178106 (sprite): frame record $80F5 (entry 3) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 80F7
    .byte $00,$00,$00,$00,$00,$00,$10,$08
B0BC_8101:
    .byte $10
B0BC_8102:
    .byte $08,$10,$08,$10,$08,$94,$04,$F0,$F8,$21,$00,$F0,$00,$23,$00,$00
    .byte $F8,$25,$00,$00,$00,$27,$00
B0BC_8119:
; data region $178119-$17812A (sprite): frame record $8119 (entry 4) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 811B
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08
; data region $17812B-$17812B (unused): byte +$12 of frame record $8119 (entry 4 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $17812C-$17813C (sprite): frame record $8119 (entry 4) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F0,$F8,$29,$00,$F0,$00,$2B,$00,$00,$F8,$2D,$00,$00,$00,$2F
    .byte $00
B0BC_813D:
; data region $17813D-$17814E (sprite): frame record $813D (entry 5) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 813F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $17814F-$17814F (unused): byte +$12 of frame record $813D (entry 5 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $178150-$178158 (sprite): frame record $813D (entry 5) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$31,$00,$F8,$00,$33,$00
B0BC_8159:
; data region $178159-$17816A (sprite): frame record $8159 (entry 6) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 815B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $17816B-$17816B (unused): byte +$12 of frame record $8159 (entry 6 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$02,$F8,$F8,$35,$00,$F8,$00,$37,$00
B0BC_8175:
; data region $178175-$178186 (sprite): frame record $8175 (entry 7) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8177
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $178187-$178187 (unused): byte +$12 of frame record $8175 (entry 7 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $178188-$178190 (sprite): frame record $8175 (entry 7) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$35,$00,$F8,$00,$37,$00
B0BC_8191:
; data region $178191-$1781A2 (sprite): frame record $8191 (entry 8) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8193
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1781A3-$1781A3 (unused): byte +$12 of frame record $8191 (entry 8 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$02,$F8,$F8,$39,$00,$F8,$00,$3B,$00
B0BC_81AD:
; data region $1781AD-$1781BE (sprite): frame record $81AD (entry 9) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 81AF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1781BF-$1781BF (unused): byte +$12 of frame record $81AD (entry 9 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$02,$F8,$F8,$3D,$00,$F8,$00,$3F,$00
B0BC_81C9:
; data region $1781C9-$1781DA (sprite): frame record $81C9 (entry 10) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 81CB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1781DB-$1781DB (unused): byte +$12 of frame record $81C9 (entry 10 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$02,$F8,$F8,$01,$04,$F8,$00,$03,$04
B0BC_81E5:
; data region $1781E5-$1781F6 (sprite): frame record $81E5 (entry 11) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 81E7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1781F7-$1781F7 (unused): byte +$12 of frame record $81E5 (entry 11 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$02,$F8,$F8,$05,$04,$F8,$00,$07,$04
B0BC_8201:
; data region $178201-$178212 (sprite): frame record $8201 (entry 12) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8203
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$94
; data region $178214-$17821C (sprite): frame record $8201 (entry 12) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$09,$04,$F8,$00,$0B,$04
B0BC_821D:
; data region $17821D-$17822E (sprite): frame record $821D (entry 13) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 821F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$94,$02
    .byte $F8,$F8,$31,$00,$F8,$00,$33,$00
B0BC_8239:
; data region $178239-$17824A (sprite): frame record $8239 (entry 14) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 823B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $17824B-$17824B (unused): byte +$12 of frame record $8239 (entry 14 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$02,$F8,$F8,$0D,$04,$F8,$00,$0F,$04
B0BC_8255:
; data region $178255-$178266 (sprite): frame record $8255 (entry 15) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8257
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $178267-$178267 (unused): byte +$12 of frame record $8255 (entry 15 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$02,$F8,$F8,$11,$04,$F8,$00,$13,$04
B0BC_8271:
; data region $178271-$178282 (sprite): frame record $8271 (entry 16) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8273
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $178283-$178283 (unused): byte +$12 of frame record $8271 (entry 16 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $178284-$17828C (sprite): frame record $8271 (entry 16) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$15,$04,$F8,$00,$17,$04
B0BC_828D:
; data region $17828D-$17829E (sprite): frame record $828D (entry 17) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 828F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $17829F-$17829F (unused): byte +$12 of frame record $828D (entry 17 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $1782A0-$1782A8 (sprite): frame record $828D (entry 17) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0D,$04,$F8,$00,$0F,$04
B0BC_82A9:
; data region $1782A9-$1782BA (sprite): frame record $82A9 (entry 18) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 82AB
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08
; data region $1782BB-$1782BB (unused): byte +$12 of frame record $82A9 (entry 18 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$04,$F0,$F8,$19,$04,$F0,$00,$1B,$04,$00,$F8,$1D,$04,$00,$00
    .byte $1F,$04
B0BC_82CD:
; data region $1782CD-$1782DE (sprite): frame record $82CD (entry 19) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 82CF
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08
; data region $1782DF-$1782DF (unused): byte +$12 of frame record $82CD (entry 19 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $1782E0-$1782F0 (sprite): frame record $82CD (entry 19) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F0,$F8,$21,$04,$F0,$00,$23,$04,$00,$F8,$25,$04,$00,$00,$27
    .byte $04
B0BC_82F1:
; data region $1782F1-$178302 (sprite): frame record $82F1 (entry 20) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 82F3
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$14,$08,$0C,$08,$14,$08
; data region $178303-$178303 (unused): byte +$12 of frame record $82F1 (entry 20 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $178304-$178314 (sprite): frame record $82F1 (entry 20) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F4,$F8,$29,$04,$F4,$00,$2B,$04,$04,$F8,$2D,$04,$04,$00,$2F
    .byte $04
B0BC_8315:
; data region $178315-$178326 (sprite): frame record $8315 (entry 21) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8317
    .byte $00,$00,$00,$00,$00,$00,$0C,$07,$14,$09,$0C,$07,$14,$09
; data region $178327-$178327 (unused): byte +$12 of frame record $8315 (entry 21 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$04,$F4,$F9,$31,$04,$F4,$01,$33,$04,$04,$F9,$35,$04,$04,$01
    .byte $37,$04
B0BC_8339:
; data region $178339-$17834A (sprite): frame record $8339 (entry 22) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 833B
    .byte $00,$00,$00,$00,$00,$00,$08,$FF,$08,$02,$08,$08,$08,$08
; data region $17834B-$17834B (unused): byte +$12 of frame record $8339 (entry 22 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $17834C-$178354 (sprite): frame record $8339 (entry 22) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$39,$04,$F8,$00,$3B,$04
B0BC_8355:
; data region $178355-$178366 (sprite): frame record $8355 (entry 23) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8357
    .byte $00,$00,$00,$00,$00,$00,$08,$FF,$08,$02,$08,$08,$08,$08
; data region $178367-$178367 (unused): byte +$12 of frame record $8355 (entry 23 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$02,$F8,$F8,$3D,$04,$F8,$00,$3F,$04
B0BC_8371:
; data region $178371-$178382 (sprite): frame record $8371 (entry 24) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8373
    .byte $00,$00,$00,$00,$00,$00,$08,$FF,$08,$02,$08,$08,$08,$08
; data region $178383-$178383 (unused): byte +$12 of frame record $8371 (entry 24 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$02,$F8,$F8,$01,$08,$F8,$00,$03,$08
B0BC_838D:
; data region $17838D-$17839E (sprite): frame record $838D (entry 25) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 838F
    .byte $00,$00,$00,$00,$00,$00,$08,$FF,$08,$02,$08,$08,$08,$08
; data region $17839F-$17839F (unused): byte +$12 of frame record $838D (entry 25 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$02,$F8,$F8,$05,$08,$F8,$00,$07,$08
B0BC_83A9:
; data region $1783A9-$1783BA (sprite): frame record $83A9 (entry 26) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 83AB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1783BB-$1783BB (unused): byte +$12 of frame record $83A9 (entry 26 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$02,$F8,$F8,$09,$08,$F8,$00,$0B,$08
B0BC_83C5:
; data region $1783C5-$1783D6 (sprite): frame record $83C5 (entry 27) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 83C7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1783D7-$1783D7 (unused): byte +$12 of frame record $83C5 (entry 27 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $1783D8-$1783E0 (sprite): frame record $83C5 (entry 27) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0D,$08,$F8,$00,$0F,$08
B0BC_83E1:
; data region $1783E1-$1783F2 (sprite): frame record $83E1 (entry 28) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 83E3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1783F3-$1783F3 (unused): byte +$12 of frame record $83E1 (entry 28 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$02,$F8,$F8,$11,$08,$F8,$00,$13,$08
B0BC_83FD:
; data region $1783FD-$17840E (sprite): frame record $83FD (entry 29) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 83FF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$94,$01
    .byte $F8,$FC,$15,$08
B0BC_8415:
; data region $178415-$178426 (sprite): frame record $8415 (entry 30) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8417
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $178427-$178427 (unused): byte +$12 of frame record $8415 (entry 30 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$01,$F8,$FC,$17,$08
B0BC_842D:
; data region $17842D-$17843E (sprite): frame record $842D (entry 31) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 842F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $17843F-$17843F (unused): byte +$12 of frame record $842D (entry 31 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$01,$F8,$FC,$19,$08
B0BC_8445:
; data region $178445-$178456 (sprite): frame record $8445 (entry 32) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8447
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$94,$01
    .byte $F8,$FC,$1B,$08
B0BC_845D:
    .byte $00,$00
    .addr B0BC_8791             ; 845F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$94,$01
    .byte $F8,$FC,$1D,$08
B0BC_8475:
; data region $178475-$178486 (sprite): frame record $8475 (entry 34) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8477
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $178487-$178487 (unused): byte +$12 of frame record $8475 (entry 34 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$01,$F8,$FC,$1F,$08
B0BC_848D:
; data region $17848D-$17849E (sprite): frame record $848D (entry 35) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 848F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$94,$01
    .byte $F8,$FC,$21,$08
B0BC_84A5:
; data region $1784A5-$1784B6 (sprite): frame record $84A5 (entry 36) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 84A7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1784B7-$1784B7 (unused): byte +$12 of frame record $84A5 (entry 36 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$01,$F8,$FC,$23,$08
B0BC_84BD:
; data region $1784BD-$1784CE (sprite): frame record $84BD (entry 37) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 84BF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1784CF-$1784CF (unused): byte +$12 of frame record $84BD (entry 37 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$01,$F8,$FC,$25,$08
B0BC_84D5:
; data region $1784D5-$1784E6 (sprite): frame record $84D5 (entry 38) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 84D7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1784E7-$1784E7 (unused): byte +$12 of frame record $84D5 (entry 38 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$01,$F8,$FC,$27,$08
B0BC_84ED:
; data region $1784ED-$1784FE (sprite): frame record $84ED (entry 39) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 84EF
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14
; data region $1784FF-$1784FF (unused): byte +$12 of frame record $84ED (entry 39 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$05,$F8,$EC,$29,$08,$F8,$F4,$2B,$08,$F8,$FC,$2D,$08,$F8,$04
    .byte $2F,$08,$F8,$0C,$31,$08
B0BC_8515:
; data region $178515-$178526 (sprite): frame record $8515 (entry 40) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8517
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14
; data region $178527-$178527 (unused): byte +$12 of frame record $8515 (entry 40 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $178528-$17853C (sprite): frame record $8515 (entry 40) +$13 count 5 and 5 sprite entries, read by DrawSpriteRecord
    .byte $05,$F8,$EC,$33,$08,$F8,$F4,$35,$08,$F8,$FC,$37,$08,$F8,$04,$39
    .byte $08,$F8,$0C,$3B,$08
B0BC_853D:
; data region $17853D-$17854E (sprite): frame record $853D (entry 41) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 853F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $17854F-$17854F (unused): byte +$12 of frame record $853D (entry 41 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$01,$F8,$FC,$3D,$08
B0BC_8555:
; data region $178555-$178566 (sprite): frame record $8555 (entry 42) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8557
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$94,$01
    .byte $F8,$FC,$3F,$08
B0BC_856D:
    .byte $00,$00
    .addr B0BC_8791             ; 856F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$94,$01
    .byte $F8,$FC,$01,$0C
B0BC_8585:
    .byte $00,$00
    .addr B0BC_8791             ; 8587
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$94,$01
    .byte $F8,$FC,$03,$0C
B0BC_859D:
    .byte $00,$00
    .addr B0BC_8791             ; 859F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$94,$01
    .byte $F8,$FC,$05,$0C
B0BC_85B5:
; data region $1785B5-$1785C6 (sprite): frame record $85B5 (entry 46) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 85B7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1785C7-$1785C7 (unused): byte +$12 of frame record $85B5 (entry 46 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $1785C8-$1785CC (sprite): frame record $85B5 (entry 46) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$07,$0C
B0BC_85CD:
; data region $1785CD-$1785DE (sprite): frame record $85CD (entry 47) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 85CF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1785DF-$1785DF (unused): byte +$12 of frame record $85CD (entry 47 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $1785E0-$1785E4 (sprite): frame record $85CD (entry 47) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$09,$0C
B0BC_85E5:
; data region $1785E5-$1785F6 (sprite): frame record $85E5 (entry 48) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 85E7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1785F7-$1785F7 (unused): byte +$12 of frame record $85E5 (entry 48 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $1785F8-$1785FC (sprite): frame record $85E5 (entry 48) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$0B,$0C
B0BC_85FD:
; data region $1785FD-$17860E (sprite): frame record $85FD (entry 49) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 85FF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$94
; data region $178610-$178614 (sprite): frame record $85FD (entry 49) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$0D,$0C
B0BC_8615:
; data region $178615-$178626 (sprite): frame record $8615 (entry 50) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8617
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $178627-$178627 (unused): byte +$12 of frame record $8615 (entry 50 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $178628-$17862C (sprite): frame record $8615 (entry 50) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$0F,$0C
B0BC_862D:
; data region $17862D-$17863E (sprite): frame record $862D (entry 51) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 862F
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18
; data region $17863F-$17863F (unused): byte +$12 of frame record $862D (entry 51 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$06,$F8,$E8,$11,$0C,$F8,$F0,$13,$0C,$F8,$F8,$15,$0C,$F8,$00
    .byte $17,$0C,$F8,$08,$19,$0C,$F8,$10,$1B,$0C
B0BC_8659:
; data region $178659-$17866A (sprite): frame record $8659 (entry 52) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 865B
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18
; data region $17866B-$17866B (unused): byte +$12 of frame record $8659 (entry 52 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $17866C-$178684 (sprite): frame record $8659 (entry 52) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$F8,$E8,$1D,$0C,$F8,$F0,$1F,$0C,$F8,$F8,$21,$0C,$F8,$00,$23
    .byte $0C,$F8,$08,$25,$0C,$F8,$10,$27,$0C
B0BC_8685:
; data region $178685-$178696 (sprite): frame record $8685 (entry 53) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8687
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18,$94,$06
    .byte $F8,$E8,$29,$0C,$F8,$F0,$2B,$0C,$F8,$F8,$2D,$0C,$F8,$00,$2F,$0C
    .byte $F8,$08,$31,$0C,$F8,$10,$33,$0C
B0BC_86B1:
    .byte $00,$00
    .addr B0BC_8791             ; 86B3
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18,$94,$06
    .byte $F8,$E8,$35,$0C,$F8,$F0,$37,$0C,$F8,$F8,$39,$0C,$F8,$00,$3B,$0C
    .byte $F8,$08,$3D,$0C,$F8,$10,$3F,$0C
B0BC_86DD:
; data region $1786DD-$1786EE (sprite): frame record $86DD (entry 55) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 86DF
    .byte $00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20
; data region $1786EF-$1786EF (unused): byte +$12 of frame record $86DD (entry 55 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $1786F0-$178710 (sprite): frame record $86DD (entry 55) +$13 count 8 and 8 sprite entries, read by DrawSpriteRecord
    .byte $08,$F8,$E0,$01,$10,$F8,$E8,$03,$10,$F8,$F0,$05,$10,$F8,$F8,$07
    .byte $10,$F8,$00,$09,$10,$F8,$08,$0B,$10,$F8,$10,$0D,$10,$F8,$18,$0F
    .byte $10
B0BC_8711:
; data region $178711-$178722 (sprite): frame record $8711 (entry 56) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8713
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $178723-$178723 (unused): byte +$12 of frame record $8711 (entry 56 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$01,$F8,$FC,$11,$10
B0BC_8729:
; data region $178729-$17873A (sprite): frame record $8729 (entry 57) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 872B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $17873B-$17873B (unused): byte +$12 of frame record $8729 (entry 57 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94,$02,$F8,$F8,$13,$10,$F8,$00,$15,$10
B0BC_8745:
; data region $178745-$178756 (sprite): frame record $8745 (entry 58) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8747
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $178757-$178757 (unused): byte +$12 of frame record $8745 (entry 58 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $178758-$178760 (sprite): frame record $8745 (entry 58) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$17,$10,$F8,$00,$19,$10
B0BC_8761:
; data region $178761-$178772 (sprite): frame record $8761 (entry 59) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00
    .addr B0BC_8791             ; 8763
    .byte $00,$00,$00,$00,$00,$00,$08,$1C,$08,$1C,$08,$1C,$08,$1C
; data region $178773-$178773 (unused): byte +$12 of frame record $8761 (entry 59 of the $8001 pointer table, bank 0BC): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawSpriteRecord starts at +$13)
    .byte $94
; data region $178774-$178790 (sprite): frame record $8761 (entry 59) +$13 count 7 and 7 sprite entries, read by DrawSpriteRecord
    .byte $07,$F8,$E4,$1B,$10,$F8,$EC,$1D,$10,$F8,$F4,$1F,$10,$F8,$FC,$21
    .byte $10,$F8,$04,$23,$10,$F8,$0C,$25,$10,$F8,$14,$27,$10
B0BC_8791:
    .byte $00,$2A,$0A,$08,$17,$14,$16,$38,$0E,$0E,$03,$28,$20,$11,$27,$31
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
StopAllChannels:
; clears the channel sound numbers $0507-$050C and $056A, then SilenceApu
    LDA #$00                    ; 87D1
    STX SndPtr                  ; 87D3
    TAX                         ; 87D5
B0BC_87D6:
    STA SndChanSound,X          ; 87D6
    INX                         ; 87D9
    CPX #$06                    ; 87DA
    BCC B0BC_87D6               ; 87DC
    STA SndFrameDivider         ; 87DE
    LDX SndPtr                  ; 87E1
SilenceApu:
; triangle off, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; 87E3
    STA SND_CHN                 ; 87E5
    LDA #$00                    ; 87E8
    STA TRI_LINEAR              ; 87EA
    LDA #$0F                    ; 87ED
    STA SND_CHN                 ; 87EF
    LDA #$30                    ; 87F2
    STA SQ1_VOL                 ; 87F4
    JSR ApuWriteDelay           ; 87F7
    STA SQ2_VOL                 ; 87FA
    JSR ApuWriteDelay           ; 87FD
    STA NOISE_VOL               ; 8800
    JSR ApuWriteDelay           ; 8803
    LDA #$7F                    ; 8806
    JSR ApuWriteDelay           ; 8808
    STA SQ1_SWEEP               ; 880B
    JSR ApuWriteDelay           ; 880E
    STA SQ2_SWEEP               ; 8811
    RTS                         ; 8814
StartSound:
; A = sound number ($055E); $37+ goes to the DMC sample path, $28+ stops all channels first; per-channel data pointers $0525/$052B from the sound's header, if its number is not below the channel's current one ($0507,X)
    STA SndCurSound             ; 8815
    CMP #$37                    ; 8818
    BCC B0BC_881F               ; 881A
    JMP PlayDmcSample           ; 881C
B0BC_881F:
    CMP #$28                    ; 881F
    BCC B0BC_8826               ; 8821
    JSR StopAllChannels         ; 8823
B0BC_8826:
    JMP B0BC_8829               ; 8826
B0BC_8829:
    STX SndScratch              ; 8829
    STY SndScratch+1            ; 882B
    LDA SndCurSound             ; 882D
    ASL A                       ; 8830
    TAY                         ; 8831
    LDA B0BC_989C,Y             ; 8832
    STA SndHeaderPtr            ; 8835
    INY                         ; 8837
    LDA B0BC_989C,Y             ; 8838
    STA SndHeaderPtr+1          ; 883B
    LDY #$00                    ; 883D
    LDA (SndHeaderPtr),Y        ; 883F
    STA SndTrackCount           ; 8841
B0BC_8843:
    INY                         ; 8843
    LDA (SndHeaderPtr),Y        ; 8844
    TAX                         ; 8846
    LDA SndCurSound             ; 8847
    CMP SndChanSound,X          ; 884A
    BCS B0BC_8854               ; 884D
    INY                         ; 884F
    INY                         ; 8850
    JMP B0BC_88BA               ; 8851
B0BC_8854:
    INY                         ; 8854
    LDA (SndHeaderPtr),Y        ; 8855
    STA SndStreamLo,X           ; 8857
    STA SndTrackPtr             ; 885A
    INY                         ; 885C
    LDA (SndHeaderPtr),Y        ; 885D
    STA SndStreamHi,X           ; 885F
    STA SndTrackPtr+1           ; 8862
    LDA #$00                    ; 8864
    STA SndLoopCount,X          ; 8866
    LDA #$01                    ; 8869
    STA SndNoteTimer,X          ; 886B
    CPX #$03                    ; 886E
    BEQ B0BC_889E               ; 8870
    LDA #$F8                    ; 8872
    STA SndPeriodHiLast,X       ; 8874
    CPX #$05                    ; 8877
    BEQ B0BC_889E               ; 8879
    LDA #$00                    ; 887B
    STA SndChanMode,X           ; 887D
    STA SndVolumeLimit,X        ; 8880
    STA SndPeriodOffset,X       ; 8883
    CPX #$04                    ; 8886
    BEQ B0BC_889E               ; 8888
    STA SndTranspose,X          ; 888A
    CPX #$02                    ; 888D
    BEQ B0BC_889E               ; 888F
    STA SndAltDuty,X            ; 8891
    LDA #$01                    ; 8894
    STA SndPitchEnvDelay,X      ; 8896
    LDA #$80                    ; 8899
    STA SndEchoMode,X           ; 889B
B0BC_889E:
    STY SndPtr                  ; 889E
    LDY #$00                    ; 88A0
    LDA (SndTrackPtr),Y         ; 88A2
    INY                         ; 88A4
    CMP #$10                    ; 88A5
    BCC B0BC_88AE               ; 88A7
    CPX #$04                    ; 88A9
    BEQ B0BC_88AE               ; 88AB
    DEY                         ; 88AD
B0BC_88AE:
    TYA                         ; 88AE
    STA SndChanFlags,X          ; 88AF
    LDY SndPtr                  ; 88B2
    LDA SndCurSound             ; 88B4
    STA SndChanSound,X          ; 88B7
B0BC_88BA:
    DEC SndTrackCount           ; 88BA
    BMI B0BC_88C1               ; 88BC
    JMP B0BC_8843               ; 88BE
B0BC_88C1:
    LDX SndScratch              ; 88C1
    LDY SndScratch+1            ; 88C3
    RTS                         ; 88C5
; data region $1788C6-$1788C6 (unused): bank 0BC $88C6: first byte (STA opcode) of the sound driver's mute routine at $88C6 (STA $055D / CMP #$00 / BEQ $88D0 / JMP $87E3 / LDA $050B / BNE $88E1 / LDA $0507 / BEQ $88E1 / LDX #$00 / LDY #$00 / JSR $88EC / RTS; the rest is noted at $88C7); its only caller is the JSR $88C6 at $8930 in the sound driver's frame-divider entry $8912 (LDA $056A / BEQ / INC ... RTS, then at $8928 the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 0B0-0BF gives $8912 or $8928 (the live driver enters at $8933, the instruction after that JSR), and none gives an address inside the routine; the read flag in the log is only the discarded read after the RTS at $88C5
    .byte $8D
; data region $1788C7-$1788E1 (unused): code: ApplySoundMute $88C6 of the sound driver (from its second byte; the same code as Leap $80F6-$8111): its only caller is the JSR at $8930 inside the never-run library entry $8912
    .byte $5D,$05,$C9,$00,$F0,$03,$4C,$E3,$87,$AD,$0B,$05,$D0,$0C,$AD,$07
    .byte $05,$F0,$07,$A2,$00,$A0,$00,$20,$EC,$88,$60
B0BC_88E2:
    LDA #$30                    ; 88E2
    STA SQ1_VOL,X               ; 88E4
    JSR ApuWriteDelay           ; 88E7
    BNE B0BC_88FE               ; 88EA
RestoreMusicChannel:
; after the square-1 effect channel stops: rewrites channel 0's volume and period registers unless it is resting ($0513 & $41, $0569)
    LDA SndChanFlags,X          ; 88EC
    AND #$41                    ; 88EF
    ORA SndMuteFlag             ; 88F1
    BNE B0BC_88E2               ; 88F4
    LDA SndChanVolume,X         ; 88F6
    JSR RewriteChannelVolume    ; 88F9
    LDX #$00                    ; 88FC
B0BC_88FE:
    LDA SndPeriodLoLast,X       ; 88FE
    STA SQ1_LO,Y                ; 8901
    JSR ApuWriteDelay           ; 8904
    LDA SndPeriodHiLast,X       ; 8907
    ORA #$08                    ; 890A
    STA SQ1_HI,Y                ; 890C
    JMP ApuWriteDelay           ; 890F
; data region $178912-$178917 (unused): code: start of the sound driver's frame-divider entry $8912 (LDA $056A / BEQ / INC $0570 ...), the same code as the never-run library entry at $8142 in Fungi and Leap; no JSR/JMP operand or pointer for $8912 in banks 0B0-0BF
    .byte $AD,$6A,$05,$F0,$11,$EE
; data region $178918-$178918 (unused): bank 0BC $8918: low operand byte of INC $0570 at $8917 in the sound driver's frame-divider entry $8912 (LDA $056A / BEQ $8928 / INC $0570 / LDA $0570 / CMP $056A / BNE / LDA #$00 / STA $0570 / RTS, then the mute check and JSR $88C6 at $8930), which nothing reaches: no JSR/JMP operand or branch from outside gives an instruction address in $8912-$8932, and no pointer word or lo/hi immediate pair in banks 0B0-0BF gives its entry $8912 (the live driver enters at $8933); the read flag in the log is only the discarded read of the page-crossing BNE at $89F5; the bytes around it are noted at $8912 and $8919
    .byte $70
; data region $178919-$17891F (unused): code: middle of the never-run sound driver entry $8912 (see $8912)
    .byte $05,$AD,$70,$05,$CD,$6A,$05,$D0,$06,$A9,$00,$8D,$70,$05,$60,$AD
    .byte $00,$05,$CD,$69,$05,$F0,$03,$20,$C6,$88
UpdateSoundChannels:
; UpdateSoundChannel for each of the 6 channels whose $0507,X is not 0
    LDX #$00                    ; 8933
    LDY #$00                    ; 8935
B0BC_8937:
    STX SndCurChannel           ; 8937
    STY SndCurRegOffset         ; 893A
    LDA SndChanSound,X          ; 893D
    BEQ B0BC_8945               ; 8940
    JSR UpdateSoundChannel      ; 8942
B0BC_8945:
    INX                         ; 8945
    CPX #$06                    ; 8946
    BEQ B0BC_8951               ; 8948
    LDA B0BC_9597,X             ; 894A
    TAY                         ; 894D
    JMP B0BC_8937               ; 894E
B0BC_8951:
    RTS                         ; 8951
UpdateSoundChannel:
; counts down the note length $0501,X; at 0 reads the next command from ($0525/$052B,X)
    JSR SelectSoundStubY        ; 8952
    LDA SndMuteFlag             ; 8955
    BEQ B0BC_8961               ; 8958
    LDA SndChanSound,X          ; 895A
    CMP #$27                    ; 895D
    BNE B0BC_8951               ; 895F
B0BC_8961:
    DEC SndNoteTimer,X          ; 8961
    BNE B0BC_8978               ; 8964
    LDY #$00                    ; 8966
    LDA SndStreamLo,X           ; 8968
    STA SndStreamPtr            ; 896B
    LDA SndStreamHi,X           ; 896D
    STA SndStreamPtr+1          ; 8970
    LDA SndChanFlags,X          ; 8972
    JMP ReadChannelCommand      ; 8975
B0BC_8978:
    CPX #$02                    ; 8978
    BEQ B0BC_89ED               ; 897A
    BCS B0BC_8951               ; 897C
    LDA SndChanFlags,X          ; 897E
    AND #$41                    ; 8981
    BNE B0BC_8951               ; 8983
    LDA SndEchoMode,X           ; 8985
    BMI B0BC_89AE               ; 8988
    LDA SndChanTempo,X          ; 898A
    STA SndPtr                  ; 898D
    LDA SndEchoMode,X           ; 898F
    AND #$10                    ; 8992
    BEQ B0BC_899B               ; 8994
    LDA SndPtr                  ; 8996
    ASL A                       ; 8998
    STA SndPtr                  ; 8999
B0BC_899B:
    LDA SndNoteTimer,X          ; 899B
B0BC_899E:
    SEC                         ; 899E
    SBC SndPtr                  ; 899F
    BEQ B0BC_89DD               ; 89A1
    BCS B0BC_899E               ; 89A3
B0BC_89A5:
    LDA SndChanFlags,X          ; 89A5
    AND #$06                    ; 89A8
    CMP #$06                    ; 89AA
    BEQ B0BC_89BD               ; 89AC
B0BC_89AE:
    LDA SndChanMode,X           ; 89AE
    AND #$10                    ; 89B1
    BEQ B0BC_89BD               ; 89B3
    DEC SndPitchEnvDelay,X      ; 89B5
    BNE B0BC_89BD               ; 89B8
    INC SndPitchEnvDelay,X      ; 89BA
B0BC_89BD:
    DEC SndVolEnvDelay,X        ; 89BD
    BNE B0BC_89DC               ; 89C0
    INC SndVolEnvDelay,X        ; 89C2
    JSR CheckNoteRelease        ; 89C5
    LDA SndChanFlags,X          ; 89C8
    AND #$06                    ; 89CB
    TAY                         ; 89CD
    LDA B0BC_959D,Y             ; 89CE
    STA SndPtr                  ; 89D1
    INY                         ; 89D3
    LDA B0BC_959D,Y             ; 89D4
    STA SndPtr+1                ; 89D7
    JMP (SndPtr)                ; 89D9
B0BC_89DC:
    RTS                         ; 89DC
B0BC_89DD:
    LDA SndNotePeriodLo,X       ; 89DD
    STA SndPeriod               ; 89E0
    LDA SndNotePeriodHi,X       ; 89E2
    STA SndPeriod+1             ; 89E5
    JSR RecordPeriodHistory     ; 89E7
    JMP B0BC_89A5               ; 89EA
B0BC_89ED:
    INC SndTriangleTick         ; 89ED
    LDA SndTriangleTick         ; 89F0
    AND #$40                    ; 89F3
    BNE B0BC_8A18               ; 89F5
    LDA SndTriangleTick         ; 89F7
    AND #$0F                    ; 89FA
    BNE B0BC_8A18               ; 89FC
    LDA SndNoteLevel,X          ; 89FE
    BEQ B0BC_8A18               ; 8A01
    CMP #$80                    ; 8A03
    BCS B0BC_8A18               ; 8A05
    LDA SndTriLinear            ; 8A07
    SEC                         ; 8A0A
    SBC #$40                    ; 8A0B
    BCC B0BC_8A18               ; 8A0D
    STA SndTriLinear            ; 8A0F
    .byte $8D,$08,$40,$20,$7B,$94
B0BC_8A18:
    RTS                         ; 8A18
UpdateVolumeEnvelope:
; volume envelope $0597,X (pointer table) step $059B,X to the channel volume
    LDA SndVolEnvelope,X        ; 8A19
    ASL A                       ; 8A1C
    TAY                         ; 8A1D
    LDA B0BC_9615,Y             ; 8A1E
    STA SndPtr                  ; 8A21
    INY                         ; 8A23
    LDA B0BC_9615,Y             ; 8A24
    STA SndPtr+1                ; 8A27
B0BC_8A29:
    LDA SndVolEnvStep,X         ; 8A29
    TAY                         ; 8A2C
    LDA (SndPtr),Y              ; 8A2D
    CMP #$FB                    ; 8A2F
    BCS B0BC_8A8E               ; 8A31
    CMP #$10                    ; 8A33
    BCC B0BC_8A3E               ; 8A35
    LSR A                       ; 8A37
    LSR A                       ; 8A38
    LSR A                       ; 8A39
    LSR A                       ; 8A3A
    STA SndVolEnvDelay,X        ; 8A3B
B0BC_8A3E:
    INC SndVolEnvStep,X         ; 8A3E
    LDA (SndPtr),Y              ; 8A41
    AND #$0F                    ; 8A43
    BEQ WriteChannelVolume      ; 8A45
    SEC                         ; 8A47
    SBC SndVolumeDrop,X         ; 8A48
    BCC B0BC_8A51               ; 8A4B
    BEQ B0BC_8A51               ; 8A4D
    BNE WriteChannelVolume      ; 8A4F
B0BC_8A51:
    LDA #$01                    ; 8A51
WriteChannelVolume:
; A to $055B,X, limited by $056D,X, ORed with $0567,X duty and written to SQ1_VOL+X
    STA SndChanVolume,X         ; 8A53
RewriteChannelVolume:
; A ORed with the level $055B,X, limited by $056D,X, with duty $0567,X to SQ1_VOL+X
    ORA SndChanVolume,X         ; 8A56
    BEQ B0BC_8A63               ; 8A59
    SEC                         ; 8A5B
    SBC SndVolumeLimit,X        ; 8A5C
    BCC B0BC_8A80               ; 8A5F
    BEQ B0BC_8A80               ; 8A61
B0BC_8A63:
    STA SndPtr                  ; 8A63
    LDA SndChanMode,X           ; 8A65
    AND #$20                    ; 8A68
    BNE B0BC_8A84               ; 8A6A
    LDA SndPtr                  ; 8A6C
    ORA SndChanDuty,X           ; 8A6E
B0BC_8A71:
    JSR GetChannelApuOffset     ; 8A71
    BCS B0BC_8A7C               ; 8A74
    STA SQ1_VOL,X               ; 8A76
    JSR ApuWriteDelay           ; 8A79
B0BC_8A7C:
    LDX SndCurChannel           ; 8A7C
    RTS                         ; 8A7F
B0BC_8A80:
    .byte $A9,$01,$D0,$DF
B0BC_8A84:
    LDA SndAltDuty,X            ; 8A84
    AND #$F0                    ; 8A87
    ORA SndPtr                  ; 8A89
    JMP B0BC_8A71               ; 8A8B
B0BC_8A8E:
    CMP #$FE                    ; 8A8E
    BEQ B0BC_8AA0               ; 8A90
    BCS B0BC_8B13               ; 8A92
    INC SndVolEnvStep,X         ; 8A94
    LDA SndVolEnvStep,X         ; 8A97
    STA SndVolEnvLoopStep,X     ; 8A9A
    JMP B0BC_8A29               ; 8A9D
B0BC_8AA0:
    INY                         ; 8AA0
    INC SndVolEnvLoopCount,X    ; 8AA1
    LDA (SndPtr),Y              ; 8AA4
    CMP SndVolEnvLoopCount,X    ; 8AA6
    BNE B0BC_8ABC               ; 8AA9
    LDA #$00                    ; 8AAB
    STA SndVolEnvLoopCount,X    ; 8AAD
    STA SndVolEnvLoopStep,X     ; 8AB0
    INC SndVolEnvStep,X         ; 8AB3
    INC SndVolEnvStep,X         ; 8AB6
    JMP B0BC_8A29               ; 8AB9
B0BC_8ABC:
    LDA SndVolEnvLoopStep,X     ; 8ABC
    STA SndVolEnvStep,X         ; 8ABF
    JMP B0BC_8A29               ; 8AC2
B0BC_8AC5:
; data region $178AC5-$178ACF (code): sound driver routine $8AC5, entry 1 of the jump table $959D read at $89CE (flags AND #6), the same place as $82F5 in Leap and Fungi
    DEC SndVolEnvStep,X         ; 8AC5
    BMI B0BC_8B13               ; 8AC8
    DEC SndChanVolume,X         ; 8ACA
    BMI B0BC_8AD5               ; 8ACD
    LDA SndChanVolume,X         ; 8ACF
    JMP WriteChannelVolume      ; 8AD2
B0BC_8AD5:
    INC SndChanVolume,X         ; 8AD5
    RTS                         ; 8AD8
B0BC_8AD9:
    LDA SndChanFlags,X          ; 8AD9
    AND #$02                    ; 8ADC
    BNE B0BC_8B2A               ; 8ADE
CheckNoteRelease:
; once the time left $0501,X falls below $05A1,X, sets the release bits (6) in $0513,X
    LDA SndChanFlags,X          ; 8AE0
    AND #$06                    ; 8AE3
    CMP #$06                    ; 8AE5
    BEQ B0BC_8B1D               ; 8AE7
    LDA SndNoteTimer,X          ; 8AE9
    CMP SndReleaseTime,X        ; 8AEC
    BCS B0BC_8B1D               ; 8AEF
    LDA SndChanFlags,X          ; 8AF1
    ORA #$06                    ; 8AF4
    STA SndChanFlags,X          ; 8AF6
    LDA SndAltDuty,X            ; 8AF9
    AND #$0C                    ; 8AFC
    BNE B0BC_8B1E               ; 8AFE
    JMP SelectReleaseVolumeFlags; 8B00
SelectReleaseVolumeFlags:
; at the release: sets $0572,X bit 5 if bit 1 of $05B9,X is set
    LDA SndAltDuty,X            ; 8B03
    AND #$02                    ; 8B06
    BEQ B0BC_8B12               ; 8B08
    .byte $BD,$72,$05,$09,$20,$9D
; data region $178B10-$178B11 (code): sound driver: the operand of STA $0572,X at $8B0F, the fall-through of BEQ $8B12 at $8B08 (LDA $0572,X / ORA #$20 / STA $0572,X), not decoded by disasm.py
    .byte $72,$05
B0BC_8B12:
    RTS                         ; 8B12
B0BC_8B13:
    LDA SndChanFlags,X          ; 8B13
    ORA #$04                    ; 8B16
    AND #$FD                    ; 8B18
    STA SndChanFlags,X          ; 8B1A
B0BC_8B1D:
    RTS                         ; 8B1D
B0BC_8B1E:
    LSR A                       ; 8B1E
    LSR A                       ; 8B1F
    STA SndPtr                  ; 8B20
    JSR SelectReleaseVolumeFlags; 8B22
    LDA SndPtr                  ; 8B25
    JMP WriteChannelVolume      ; 8B27
B0BC_8B2A:
    LDA SndEchoMode,X           ; 8B2A
    BMI B0BC_8B59               ; 8B2D
    STY SndPtr                  ; 8B2F
    LDA SndEchoMode,X           ; 8B31
    AND #$0F                    ; 8B34
    STA SndScratch              ; 8B36
    LDA SndPeriodHistIndex,X    ; 8B38
    SEC                         ; 8B3B
    SBC #$01                    ; 8B3C
    AND #$03                    ; 8B3E
    SEC                         ; 8B40
    SBC SndScratch              ; 8B41
    AND #$03                    ; 8B43
    CPX #$01                    ; 8B45
    BNE B0BC_8B4B               ; 8B47
    ORA #$04                    ; 8B49
B0BC_8B4B:
    TAY                         ; 8B4B
    LDA SndPeriodHistLo,Y       ; 8B4C
    STA SndPeriod               ; 8B4F
    LDA SndPeriodHistHi,Y       ; 8B51
    STA SndPeriod+1             ; 8B54
    JSR WritePeriodRegisters    ; 8B56
B0BC_8B59:
    LDA SndAltDuty,X            ; 8B59
    AND #$0C                    ; 8B5C
    BNE B0BC_8B1D               ; 8B5E
    LDA SndVolEnvelope,X        ; 8B60
    BMI B0BC_8B8A               ; 8B63
    LDA SndVolEnvStep,X         ; 8B65
    BMI B0BC_8B8A               ; 8B68
    DEC SndFadeTimer,X          ; 8B6A
    BEQ B0BC_8B72               ; 8B6D
    .byte $4C,$19,$8A
B0BC_8B72:
    INC SndVolumeDrop,X         ; 8B72
    LDA SndVolumeDrop,X         ; 8B75
    CMP #$10                    ; 8B78
    BCC B0BC_8B81               ; 8B7A
    .byte $A9,$0F,$9D,$BF,$05
B0BC_8B81:
    LDA SndFadeRate,X           ; 8B81
    STA SndFadeTimer,X          ; 8B84
    JMP UpdateVolumeEnvelope    ; 8B87
B0BC_8B8A:
    DEC SndFadeTimer,X          ; 8B8A
    BNE B0BC_8B1D               ; 8B8D
    LDA SndFadeRate,X           ; 8B8F
    STA SndFadeTimer,X          ; 8B92
    DEC SndChanVolume,X         ; 8B95
    BMI B0BC_8BA3               ; 8B98
    LDA #$01                    ; 8B9A
    CMP SndChanVolume,X         ; 8B9C
    BEQ B0BC_8BA3               ; 8B9F
    BCS B0BC_8BA9               ; 8BA1
B0BC_8BA3:
    LDA SndChanVolume,X         ; 8BA3
    JMP RewriteChannelVolume    ; 8BA6
B0BC_8BA9:
    INC SndChanVolume,X         ; 8BA9
    RTS                         ; 8BAC
StepPitchEnvelope:
; pitch-envelope table $9615 (index $05B1,X, position $05B3,X): step * $05AF,X added to or taken from the base period; $FB-$FF loop/end codes
    LDA SndPitchEnvelope,X      ; 8BAD
    ASL A                       ; 8BB0
    TAY                         ; 8BB1
    LDA B0BC_9615,Y             ; 8BB2
    STA SndPtr                  ; 8BB5
    INY                         ; 8BB7
    LDA B0BC_9615,Y             ; 8BB8
    STA SndPtr+1                ; 8BBB
    LDA SndPitchEnvStep,X       ; 8BBD
    TAY                         ; 8BC0
    LDA (SndPtr),Y              ; 8BC1
    CMP #$FB                    ; 8BC3
    BCS B0BC_8C39               ; 8BC5
    CMP #$10                    ; 8BC7
    BCC B0BC_8BD2               ; 8BC9
    LSR A                       ; 8BCB
    LSR A                       ; 8BCC
    LSR A                       ; 8BCD
    LSR A                       ; 8BCE
    STA SndPitchEnvDelay,X      ; 8BCF
B0BC_8BD2:
    INC SndPitchEnvStep,X       ; 8BD2
    LDA (SndPtr),Y              ; 8BD5
    AND #$0F                    ; 8BD7
    STA SndPtr                  ; 8BD9
    CMP #$08                    ; 8BDB
    BCS B0BC_8BE6               ; 8BDD
    JSR ScalePitchStep          ; 8BDF
    JSR AddToBasePeriod         ; 8BE2
    RTS                         ; 8BE5
B0BC_8BE6:
    LDA #$10                    ; 8BE6
    SEC                         ; 8BE8
    SBC SndPtr                  ; 8BE9
    STA SndPtr                  ; 8BEB
    JSR ScalePitchStep          ; 8BED
    JSR SubtractFromBasePeriod  ; 8BF0
    RTS                         ; 8BF3
ScalePitchStep:
; $F2 = $F2 * $05AF,X by repeated addition
    LDA SndPitchEnvScale,X      ; 8BF4
    TAX                         ; 8BF7
    LDA SndPtr                  ; 8BF8
B0BC_8BFA:
    DEX                         ; 8BFA
    BEQ B0BC_8C03               ; 8BFB
    CLC                         ; 8BFD
    ADC SndPtr                  ; 8BFE
    JMP B0BC_8BFA               ; 8C00
B0BC_8C03:
    LDX SndCurChannel           ; 8C03
    STA SndPtr                  ; 8C06
    RTS                         ; 8C08
AddToBasePeriod:
; $FC/$FD = base period $0591/$0594,X + A
    CLC                         ; 8C09
    ADC SndNotePeriodLo,X       ; 8C0A
    STA SndPeriod               ; 8C0D
    BCC B0BC_8C19               ; 8C0F
    LDA SndNotePeriodHi,X       ; 8C11
    STA SndPeriod+1             ; 8C14
    INC SndPeriod+1             ; 8C16
    RTS                         ; 8C18
B0BC_8C19:
    LDA SndNotePeriodHi,X       ; 8C19
    STA SndPeriod+1             ; 8C1C
    RTS                         ; 8C1E
SubtractFromBasePeriod:
; $FC/$FD = base period $0591/$0594,X - $F2
    LDA SndNotePeriodLo,X       ; 8C1F
    SEC                         ; 8C22
    SBC SndPtr                  ; 8C23
    BCS B0BC_8C31               ; 8C25
    STA SndPeriod               ; 8C27
    LDA SndNotePeriodHi,X       ; 8C29
    STA SndPeriod+1             ; 8C2C
    DEC SndPeriod+1             ; 8C2E
    RTS                         ; 8C30
B0BC_8C31:
    STA SndPeriod               ; 8C31
    LDA SndNotePeriodHi,X       ; 8C33
    STA SndPeriod+1             ; 8C36
    RTS                         ; 8C38
B0BC_8C39:
    CMP #$FE                    ; 8C39
    BEQ B0BC_8C4B               ; 8C3B
    BCS B0BC_8C70               ; 8C3D
    INC SndPitchEnvStep,X       ; 8C3F
    LDA SndPitchEnvStep,X       ; 8C42
    STA SndPitchEnvLoopStep,X   ; 8C45
    JMP StepPitchEnvelope       ; 8C48
B0BC_8C4B:
    INY                         ; 8C4B
    INC SndPitchEnvLoopCount,X  ; 8C4C
    LDA (SndPtr),Y              ; 8C4F
    CMP SndPitchEnvLoopCount,X  ; 8C51
    BNE B0BC_8C67               ; 8C54
    LDA #$00                    ; 8C56
    STA SndPitchEnvLoopCount,X  ; 8C58
    STA SndPitchEnvLoopStep,X   ; 8C5B
    INC SndPitchEnvStep,X       ; 8C5E
    INC SndPitchEnvStep,X       ; 8C61
    JMP StepPitchEnvelope       ; 8C64
B0BC_8C67:
    LDA SndPitchEnvLoopStep,X   ; 8C67
    STA SndPitchEnvStep,X       ; 8C6A
    JMP StepPitchEnvelope       ; 8C6D
B0BC_8C70:
    LDA #$FF                    ; 8C70
    STA SndPitchEnvDelay,X      ; 8C72
    RTS                         ; 8C75
ReadChannelCommand:
; dispatches the command byte at ($F0),Y: notes, $C0-$F0 commands through a pointer table, flow commands
    LSR A                       ; 8C76
    BCC ParseCommandsFormat0    ; 8C77
    JMP ParseCommandsFormat1    ; 8C79
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a four-word pointer table, other bytes are notes (StartNote); the noise channel has its own $Dx/$Ex/$Fx decoding (same code as ParseCommandsFormat0 in other games); Smart Monkey bank 0EC $84AC
    LDA SndCurChannel           ; 8C7C
    CMP #$03                    ; 8C7F
    BEQ B0BC_8CA9               ; 8C81
    LDA (SndStreamPtr),Y        ; 8C83
    AND #$F0                    ; 8C85
    CMP #$C0                    ; 8C87
    BCS B0BC_8C8E               ; 8C89
    JMP StartChannelNote        ; 8C8B
B0BC_8C8E:
    AND #$30                    ; 8C8E
    LSR A                       ; 8C90
    LSR A                       ; 8C91
    LSR A                       ; 8C92
    TAX                         ; 8C93
    LDA B0BC_95B1,X             ; 8C94
    STA SndPtr                  ; 8C97
    INX                         ; 8C99
    LDA B0BC_95B1,X             ; 8C9A
    STA SndPtr+1                ; 8C9D
    LDX SndCurChannel           ; 8C9F
    LDA (SndStreamPtr),Y        ; 8CA2
    AND #$0F                    ; 8CA4
    JMP (SndPtr)                ; 8CA6
B0BC_8CA9:
    LDA (SndStreamPtr),Y        ; 8CA9
    AND #$F0                    ; 8CAB
    CMP #$F0                    ; 8CAD
    BNE B0BC_8CBF               ; 8CAF
    LDA (SndStreamPtr),Y        ; 8CB1
    AND #$0F                    ; 8CB3
    CMP #$0B                    ; 8CB5
    BCS B0BC_8CBC               ; 8CB7
    JMP SetNoteLength           ; 8CB9
B0BC_8CBC:
    JMP RunChannelFlowCommand   ; 8CBC
B0BC_8CBF:
    CMP #$E0                    ; 8CBF
    BEQ B0BC_8D05               ; 8CC1
    CMP #$D0                    ; 8CC3
    BEQ B0BC_8CCA               ; 8CC5
    JMP SetNoteLength           ; 8CC7
B0BC_8CCA:
    LDA (SndStreamPtr),Y        ; 8CCA
    AND #$0F                    ; 8CCC
    STA SndChanTempo,X          ; 8CCE
    LDA SndChanFlags,X          ; 8CD1
    AND #$7F                    ; 8CD4
    STA SndChanFlags,X          ; 8CD6
    INY                         ; 8CD9
    JMP B0BC_8CA9               ; 8CDA
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA (SndStreamPtr),Y        ; 8CDD
    LSR A                       ; 8CDF
    LSR A                       ; 8CE0
    LSR A                       ; 8CE1
    LSR A                       ; 8CE2
    CMP #$0F                    ; 8CE3
    BNE B0BC_8CED               ; 8CE5
    LDA #$0F                    ; 8CE7
    STA SND_CHN                 ; 8CE9
    RTS                         ; 8CEC
B0BC_8CED:
    CMP #$0C                    ; 8CED
    BNE B0BC_8CF2               ; 8CEF
    RTS                         ; 8CF1
B0BC_8CF2:
    TAX                         ; 8CF2
    LDA SndChanFlags+3          ; 8CF3
    BMI B0BC_8D30               ; 8CF6
    LDA B0BC_958B,X             ; 8CF8
    LDX SndCurChannel           ; 8CFB
    CMP #$37                    ; 8CFE
    BCS PlayDmcSample           ; 8D00
    JMP PlayDrumSound           ; 8D02
B0BC_8D05:
    LDA SndChanFlags,X          ; 8D05
    ORA #$80                    ; 8D08
    STA SndChanFlags,X          ; 8D0A
    LDA (SndStreamPtr),Y        ; 8D0D
    AND #$0F                    ; 8D0F
    CMP #$04                    ; 8D11
    BNE B0BC_8D1E               ; 8D13
    LDA #$03                    ; 8D15
    STA SndDrumKitOffset        ; 8D17
B0BC_8D1A:
    INY                         ; 8D1A
    JMP B0BC_8CA9               ; 8D1B
B0BC_8D1E:
    CMP #$03                    ; 8D1E
    BNE B0BC_8D27               ; 8D20
    LDA #$0F                    ; 8D22
    STA SndDrumKitOffset        ; 8D24
B0BC_8D27:
    BNE B0BC_8D1A               ; 8D27
    LDA #$1B                    ; 8D29
    STA SndDrumKitOffset        ; 8D2B
    BNE B0BC_8D1A               ; 8D2E
B0BC_8D30:
    TXA                         ; 8D30
    CLC                         ; 8D31
    ADC SndDrumKitOffset        ; 8D32
    BNE B0BC_8D40               ; 8D35
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 8D37
    SBC #$35                    ; 8D38
    STA SndCurSound             ; 8D3A
    LDA SndCurSound             ; 8D3D
B0BC_8D40:
    ASL A                       ; 8D40
    ASL A                       ; 8D41
    TAX                         ; 8D42
    LDA #$0F                    ; 8D43
    STA SND_CHN                 ; 8D45
    LDA B0BC_97DF,X             ; 8D48
    STA DMC_FREQ                ; 8D4B
    LDA B0BC_97E0,X             ; 8D4E
    STA DMC_RAW                 ; 8D51
    LDA B0BC_97E1,X             ; 8D54
    STA DMC_START               ; 8D57
    LDA B0BC_97E2,X             ; 8D5A
    STA DMC_LEN                 ; 8D5D
    LDA #$1F                    ; 8D60
    STA SND_CHN                 ; 8D62
    LDX #$03                    ; 8D65
    RTS                         ; 8D67
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA note lengths, $FB-$FF flow commands (RunStreamControl), high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games); Smart Monkey bank 0EC $8598
    LDA (SndStreamPtr),Y        ; 8D68
    CMP #$E6                    ; 8D6A
    BCS B0BC_8D71               ; 8D6C
    JMP B0BC_8D86               ; 8D6E
B0BC_8D71:
    CMP #$F0                    ; 8D71
    BCC B0BC_8D82               ; 8D73
    AND #$0F                    ; 8D75
    CMP #$0B                    ; 8D77
    BCC B0BC_8D7E               ; 8D79
    JMP RunChannelFlowCommand   ; 8D7B
B0BC_8D7E:
    LDA (SndStreamPtr),Y        ; 8D7E
    BNE B0BC_8D86               ; 8D80
B0BC_8D82:
    CPX #$05                    ; 8D82
    BEQ B0BC_8D86               ; 8D84
B0BC_8D86:
    AND #$F0                    ; 8D86
    CMP #$00                    ; 8D88
    BNE B0BC_8DFF               ; 8D8A
    LDA (SndStreamPtr),Y        ; 8D8C
    AND #$0F                    ; 8D8E
    BNE B0BC_8D95               ; 8D90
    JMP B0BC_8DFF               ; 8D92
B0BC_8D95:
    STA SndChanTempo,X          ; 8D95
    LDA SndChanFlags,X          ; 8D98
    AND #$F9                    ; 8D9B
    STA SndChanFlags,X          ; 8D9D
    INY                         ; 8DA0
    LDA (SndStreamPtr),Y        ; 8DA1
    CPX #$02                    ; 8DA3
    BEQ B0BC_8DED               ; 8DA5
    CPX #$05                    ; 8DA7
    BNE B0BC_8DB3               ; 8DA9
    LDA #$30                    ; 8DAB
    STA SndChanDuty,X           ; 8DAD
    JMP B0BC_8DF7               ; 8DB0
B0BC_8DB3:
    STA SndChanDuty,X           ; 8DB3
    INY                         ; 8DB6
    LDA (SndStreamPtr),Y        ; 8DB7
    CMP #$88                    ; 8DB9
    BEQ B0BC_8DE0               ; 8DBB
    LDA SndChanFlags,X          ; 8DBD
    ORA #$80                    ; 8DC0
    STA SndChanFlags,X          ; 8DC2
    LDA (SndStreamPtr),Y        ; 8DC5
B0BC_8DC7:
    CPX #$04                    ; 8DC7
    BNE B0BC_8DCE               ; 8DC9
    STA SndSweepCh4             ; 8DCB
B0BC_8DCE:
    JSR GetChannelApuOffset     ; 8DCE
    BCS B0BC_8DD9               ; 8DD1
    STA SQ1_SWEEP,X             ; 8DD3
    JSR ApuWriteDelay           ; 8DD6
B0BC_8DD9:
    LDX SndCurChannel           ; 8DD9
    INY                         ; 8DDC
B0BC_8DDD:
    JMP ParseCommandsFormat1    ; 8DDD
B0BC_8DE0:
    LDA SndChanFlags,X          ; 8DE0
    AND #$7F                    ; 8DE3
    STA SndChanFlags,X          ; 8DE5
    LDA #$7F                    ; 8DE8
    JMP B0BC_8DC7               ; 8DEA
B0BC_8DED:
    STA TRI_LINEAR              ; 8DED
    JSR ApuWriteDelay           ; 8DF0
    INY                         ; 8DF3
    JMP ParseCommandsFormat1    ; 8DF4
B0BC_8DF7:
    CMP #$00                    ; 8DF7
    BNE B0BC_8DDD               ; 8DF9
    INY                         ; 8DFB
    JMP ParseCommandsFormat1    ; 8DFC
B0BC_8DFF:
    CPX #$05                    ; 8DFF
    BNE B0BC_8E0A               ; 8E01
    LDA (SndStreamPtr),Y        ; 8E03
    CMP #$10                    ; 8E05
    BNE B0BC_8E0A               ; 8E07
    INY                         ; 8E09
B0BC_8E0A:
    LDA SndChanTempo,X          ; 8E0A
    STA SndNoteTimer,X          ; 8E0D
    LDA (SndStreamPtr),Y        ; 8E10
    CPX #$02                    ; 8E12
    BEQ B0BC_8E39               ; 8E14
    LSR A                       ; 8E16
    LSR A                       ; 8E17
    LSR A                       ; 8E18
    LSR A                       ; 8E19
    STA SndNoteLevel,X          ; 8E1A
    CPX #$05                    ; 8E1D
    BEQ B0BC_8E2B               ; 8E1F
    LDA SndChanDuty,X           ; 8E21
    AND #$10                    ; 8E24
    BEQ B0BC_8E55               ; 8E26
    LDA SndNoteLevel,X          ; 8E28
B0BC_8E2B:
    ORA SndChanDuty,X           ; 8E2B
B0BC_8E2E:
    JSR GetChannelApuOffset     ; 8E2E
    BCS B0BC_8E39               ; 8E31
    STA SQ1_VOL,X               ; 8E33
    JSR ApuWriteDelay           ; 8E36
B0BC_8E39:
    LDX SndCurChannel           ; 8E39
    LDA (SndStreamPtr),Y        ; 8E3C
    AND #$0F                    ; 8E3E
    CPX #$05                    ; 8E40
    BEQ B0BC_8E4D               ; 8E42
    STA SndPeriod+1             ; 8E44
    LDA (SndStreamPtr),Y        ; 8E46
    BEQ B0BC_8E4D               ; 8E48
    INY                         ; 8E4A
    LDA (SndStreamPtr),Y        ; 8E4B
B0BC_8E4D:
    STA SndPeriod               ; 8E4D
    JSR WriteChannelPeriod      ; 8E4F
    JMP SaveChannelPointer      ; 8E52
B0BC_8E55:
    LDA SndChanDuty,X           ; 8E55
    JMP B0BC_8E2E               ; 8E58
StartTriangleNote:
; triangle linear counter from $0563 and the command's low nibble
    LDA (SndStreamPtr),Y        ; 8E5B
    AND #$0F                    ; 8E5D
    TAX                         ; 8E5F
    INX                         ; 8E60
    LDA #$00                    ; 8E61
    STA SndTriangleTick         ; 8E63
    LDA SndNoteLevel+2          ; 8E66
    STA SndPtr                  ; 8E69
    BEQ B0BC_8E84               ; 8E6B
    CMP #$80                    ; 8E6D
    BCS B0BC_8E9B               ; 8E6F
    INC SndPtr                  ; 8E71
    LDA SndPtr                  ; 8E73
B0BC_8E75:
    DEX                         ; 8E75
    BEQ B0BC_8E80               ; 8E76
    CLC                         ; 8E78
    ADC SndPtr                  ; 8E79
    BCS B0BC_8E84               ; 8E7B
    JMP B0BC_8E75               ; 8E7D
B0BC_8E80:
    CMP #$80                    ; 8E80
    BCC B0BC_8E86               ; 8E82
B0BC_8E84:
    LDA #$90                    ; 8E84
B0BC_8E86:
    STA TRI_LINEAR              ; 8E86
    JSR ApuWriteDelay           ; 8E89
    STA SndTriLinear            ; 8E8C
    LDX SndCurChannel           ; 8E8F
    LDA SndChanMode,X           ; 8E92
    BPL B0BC_8E98               ; 8E95
    RTS                         ; 8E97
B0BC_8E98:
    JMP SetNotePeriod           ; 8E98
B0BC_8E9B:
    SEC                         ; 8E9B
    SBC #$80                    ; 8E9C
    JMP B0BC_8E86               ; 8E9E
B0BC_8EA1:
    LDA #$01                    ; 8EA1
    STA SndVolEnvDelay,X        ; 8EA3
    LDA SndNoteLevel,X          ; 8EA6
    JSR WriteChannelVolume      ; 8EA9
    LDA SndVolEnvelope,X        ; 8EAC
    AND #$0F                    ; 8EAF
    STA SndVolEnvStep,X         ; 8EB1
    LDA SndChanFlags,X          ; 8EB4
    AND #$BB                    ; 8EB7
    ORA #$02                    ; 8EB9
    STA SndChanFlags,X          ; 8EBB
    LDA SndChanMode,X           ; 8EBE
    AND #$DF                    ; 8EC1
    STA SndChanMode,X           ; 8EC3
    JMP SetNotePeriod           ; 8EC6
SelectNoteVolumeFlags:
; at a note start: $0572,X bit 5 = bit 0 of $05B9,X
    LDA SndChanMode,X           ; 8EC9
    AND #$DF                    ; 8ECC
    STA SndChanMode,X           ; 8ECE
    LDA SndAltDuty,X            ; 8ED1
    LSR A                       ; 8ED4
    BCC B0BC_8EDF               ; 8ED5
    LDA SndChanMode,X           ; 8ED7
    ORA #$20                    ; 8EDA
    STA SndChanMode,X           ; 8EDC
B0BC_8EDF:
    RTS                         ; 8EDF
B0BC_8EE0:
    AND #$7F                    ; 8EE0
    STA SndScratch              ; 8EE2
    TXA                         ; 8EE4
    SEC                         ; 8EE5
    SBC SndScratch              ; 8EE6
    BCS B0BC_8F52               ; 8EE8
    SEC                         ; 8EEA
    SBC #$E8                    ; 8EEB
    TAX                         ; 8EED
    LDA B0BC_95B9,X             ; 8EEE
    STA SndPeriod               ; 8EF1
    INX                         ; 8EF3
    LDA B0BC_95B9,X             ; 8EF4
    STA SndPeriod+1             ; 8EF7
    JMP B0BC_8F5E               ; 8EF9
StartChannelNote:
; note command: length, envelopes, then SetNotePeriod
    JSR SetNoteLength           ; 8EFC
    CPX #$02                    ; 8EFF
    BNE B0BC_8F06               ; 8F01
    JMP StartTriangleNote       ; 8F03
B0BC_8F06:
    JSR SelectNoteVolumeFlags   ; 8F06
    LDA SndVolEnvelope,X        ; 8F09
    BMI B0BC_8EA1               ; 8F0C
    LDA #$00                    ; 8F0E
    STA SndVolumeDrop,X         ; 8F10
    STA SndVolEnvStep,X         ; 8F13
    STA SndVolEnvLoopStep,X     ; 8F16
    STA SndVolEnvLoopCount,X    ; 8F19
    STA SndVolEnvDelay,X        ; 8F1C
    INC SndVolEnvDelay,X        ; 8F1F
    STY SndScratch              ; 8F22
    JSR UpdateVolumeEnvelope    ; 8F24
    LDY SndScratch              ; 8F27
    LDA SndChanFlags,X          ; 8F29
    AND #$B9                    ; 8F2C
    STA SndChanFlags,X          ; 8F2E
    LDA SndChanMode,X           ; 8F31
    AND #$DF                    ; 8F34
    STA SndChanMode,X           ; 8F36
SetNotePeriod:
; period from the note table (high nibble of the command, transposed by $058E,X, octave shift $058B,X) to $0591/$0594,X and the APU
    LDA (SndStreamPtr),Y        ; 8F39
    AND #$F0                    ; 8F3B
    LSR A                       ; 8F3D
    LSR A                       ; 8F3E
    LSR A                       ; 8F3F
    TAX                         ; 8F40
    TYA                         ; 8F41
    PHA                         ; 8F42
    LDY SndCurChannel           ; 8F43
    LDA SndTranspose,Y          ; 8F46
    BEQ B0BC_8F53               ; 8F49
    BMI B0BC_8EE0               ; 8F4B
    TXA                         ; 8F4D
    CLC                         ; 8F4E
    ADC SndTranspose,Y          ; 8F4F
B0BC_8F52:
    TAX                         ; 8F52
B0BC_8F53:
    LDA B0BC_95D1,X             ; 8F53
    STA SndPeriod               ; 8F56
    INX                         ; 8F58
    LDA B0BC_95D1,X             ; 8F59
    STA SndPeriod+1             ; 8F5C
B0BC_8F5E:
    PLA                         ; 8F5E
    TAY                         ; 8F5F
    LDX SndCurChannel           ; 8F60
    LDA SndOctave,X             ; 8F63
    TAX                         ; 8F66
B0BC_8F67:
    CPX #$05                    ; 8F67
    BEQ B0BC_8F72               ; 8F69
    LSR SndPeriod+1             ; 8F6B
    ROR SndPeriod               ; 8F6D
    INX                         ; 8F6F
    BNE B0BC_8F67               ; 8F70
B0BC_8F72:
    LDX SndCurChannel           ; 8F72
    LDA SndPeriod               ; 8F75
    STA SndNotePeriodLo,X       ; 8F77
    LDA SndPeriod+1             ; 8F7A
    STA SndNotePeriodHi,X       ; 8F7C
    CPX #$02                    ; 8F7F
    BEQ B0BC_8F9E               ; 8F81
    LDA SndEchoMode,X           ; 8F83
    BMI B0BC_8F8B               ; 8F86
    JSR RecordPeriodHistory     ; 8F88
B0BC_8F8B:
    LDA SndChanMode,X           ; 8F8B
    AND #$10                    ; 8F8E
    BEQ B0BC_8F9E               ; 8F90
    LDA SndPitchEnvDelaySet,X   ; 8F92
    BNE B0BC_8F9E               ; 8F95
    TYA                         ; 8F97
    PHA                         ; 8F98
    JSR StepPitchEnvelope       ; 8F99
    PLA                         ; 8F9C
    TAY                         ; 8F9D
B0BC_8F9E:
    JSR WriteChannelPeriod      ; 8F9E
    JMP SaveChannelPointer      ; 8FA1
WriteChannelPeriod:
; $FC/$FD to SQ1_LO/SQ1_HI+X (high byte cached in $0555,X)
    CPX #$05                    ; 8FA4
    BEQ WritePeriodRegisters    ; 8FA6
    JSR ApplyPeriodOffset       ; 8FA8
    CPX #$02                    ; 8FAB
    BEQ WritePeriodRegisters    ; 8FAD
    LDA SndChanMode,X           ; 8FAF
    AND #$10                    ; 8FB2
    BEQ B0BC_8FBE               ; 8FB4
    LDA SndPitchEnvDelay,X      ; 8FB6
    CMP #$FF                    ; 8FB9
    BNE B0BC_8FBE               ; 8FBB
    RTS                         ; 8FBD
B0BC_8FBE:
    LDA SndPeriod+1             ; 8FBE
    CMP SndPeriodHiLast,X       ; 8FC0
    BNE B0BC_8FD7               ; 8FC3
    LDA SndChanFlags,X          ; 8FC5
    AND #$81                    ; 8FC8
    CMP #$81                    ; 8FCA
    BEQ WritePeriodRegisters    ; 8FCC
    LDA SndChanDuty,X           ; 8FCE
    AND #$10                    ; 8FD1
    BNE B0BC_8FE7               ; 8FD3
WritePeriodRegisters:
; entry inside WriteChannelPeriod that skips the change test: $FD (| $08) to SQ1_HI and $FC to SQ1_LO of the channel
    LDA SndPeriod+1             ; 8FD5
B0BC_8FD7:
    STA SndPeriodHiLast,X       ; 8FD7
    ORA #$08                    ; 8FDA
    JSR GetChannelApuOffset     ; 8FDC
    BCS B0BC_8FE7               ; 8FDF
    STA SQ1_HI,X                ; 8FE1
    JSR ApuWriteDelay           ; 8FE4
B0BC_8FE7:
    LDA SndPeriod               ; 8FE7
    LDX SndCurChannel           ; 8FE9
    CPX #$02                    ; 8FEC
    BCS B0BC_8FF3               ; 8FEE
    STA SndPeriodLoLast,X       ; 8FF0
B0BC_8FF3:
    JSR GetChannelApuOffset     ; 8FF3
    BCS B0BC_8FFE               ; 8FF6
    STA SQ1_LO,X                ; 8FF8
    JSR ApuWriteDelay           ; 8FFB
B0BC_8FFE:
    LDX SndCurChannel           ; 8FFE
    RTS                         ; 9001
RecordPeriodHistory:
; called twice but left as data bytes: stores $FC/$FD in the ring $05C1/$05C9 (index $05BD,X), as RecordPeriodHistory in the other drivers
    .byte $84,$F2,$BD,$BD,$05,$E0,$01,$D0,$02,$09,$04,$A8,$A5,$FD,$99,$C9
    .byte $05,$A5,$FC,$99,$C1,$05,$BD,$BB,$05,$29,$40,$F0,$1B,$BD,$BB,$05
    .byte $29,$BF,$9D,$BB,$05,$A9,$03,$85,$F4,$C8,$A5,$FD,$99,$C9,$05,$A5
    .byte $FC,$99,$C1,$05,$C6,$F4,$D0,$F1,$A4,$F2,$FE,$BD,$05,$BD,$BD,$05
    .byte $29,$03,$9D,$BD,$05,$60
ApplyPeriodOffset:
; adds the channel's signed offset $0586,X to the period $FC/$FD
    LDA SndPeriodOffset,X       ; 9048
    STA SndPtr                  ; 904B
    BEQ B0BC_9060               ; 904D
    .byte $10,$10,$29,$7F,$85,$F2,$A5,$FC,$18,$65,$F2,$85,$FC,$90,$02,$E6
    .byte $FD
B0BC_9060:
    RTS                         ; 9060
    .byte $A5,$FC,$38,$E5,$F2,$85,$FC,$B0,$02,$C6,$FD,$60
B0BC_906D:
    JSR SaveChannelPointer      ; 906D
    DEY                         ; 9070
    JMP PlayDrumNote            ; 9071
SetNoteLength:
; length $0501,X = $050D,X times the low nibble of the command; restarts the pitch envelope
    LDA (SndStreamPtr),Y        ; 9074
    AND #$0F                    ; 9076
SetNoteLengthA:
; SetNoteLength with the multiplier in A
    STA SndPtr                  ; 9078
    BEQ B0BC_9089               ; 907A
    LDA SndChanTempo,X          ; 907C
B0BC_907F:
    CLC                         ; 907F
    ADC SndChanTempo,X          ; 9080
    DEC SndPtr                  ; 9083
    BNE B0BC_907F               ; 9085
    BEQ B0BC_908C               ; 9087
B0BC_9089:
    LDA SndChanTempo,X          ; 9089
B0BC_908C:
    STA SndNoteTimer,X          ; 908C
    CPX #$02                    ; 908F
    BCS B0BC_90AE               ; 9091
    LDA SndChanMode,X           ; 9093
    AND #$10                    ; 9096
    BEQ B0BC_90AE               ; 9098
    .byte $BD,$AB,$05,$9D,$AD,$05,$FE,$AD,$05,$A9,$00,$9D,$B3,$05,$9D,$B7
    .byte $05,$9D,$B5,$05
B0BC_90AE:
    CPX #$02                    ; 90AE
    BEQ B0BC_90C4               ; 90B0
    CPX #$03                    ; 90B2
    BEQ B0BC_906D               ; 90B4
    LDA SndReleaseFraction,X    ; 90B6
    JSR ScaleNoteLength         ; 90B9
    STA SndReleaseTime,X        ; 90BC
    LDA #$01                    ; 90BF
    STA SndFadeTimer,X          ; 90C1
B0BC_90C4:
    RTS                         ; 90C4
ScaleNoteLength:
; length $0501,X times the low nibble of A, divided by 16
    AND #$0F                    ; 90C5
    STA SndPtr                  ; 90C7
    LDA #$00                    ; 90C9
    STA SndScratch              ; 90CB
    STA SndScratch+1            ; 90CD
B0BC_90CF:
    DEC SndPtr                  ; 90CF
    BMI B0BC_90E1               ; 90D1
    CLC                         ; 90D3
    LDA SndNoteTimer,X          ; 90D4
    ADC SndScratch              ; 90D7
    STA SndScratch              ; 90D9
    BCC B0BC_90CF               ; 90DB
    .byte $E6,$F5,$D0,$EE
B0BC_90E1:
    ASL A                       ; 90E1
    ROL SndScratch+1            ; 90E2
    ASL A                       ; 90E4
    ROL SndScratch+1            ; 90E5
    ASL A                       ; 90E7
    ROL SndScratch+1            ; 90E8
    ASL A                       ; 90EA
    ROL SndScratch+1            ; 90EB
    LDA SndScratch+1            ; 90ED
    RTS                         ; 90EF
GetChannelApuOffset:
; X = channel -> APU register offset (table: 0,4,8,$C,0,$C); carry set (skip the write) for channel 0 while channel 4 ($050B) plays
    PHA                         ; 90F0
    CPX #$00                    ; 90F1
    BEQ B0BC_90FC               ; 90F3
B0BC_90F5:
    CLC                         ; 90F5
B0BC_90F6:
    LDA B0BC_9597,X             ; 90F6
    TAX                         ; 90F9
    PLA                         ; 90FA
    RTS                         ; 90FB
B0BC_90FC:
    LDA SndChanSound+4          ; 90FC
    BEQ B0BC_90F5               ; 90FF
    SEC                         ; 9101
    BNE B0BC_90F6               ; 9102
B0BC_9104:
    JSR SetNoteLengthA          ; 9104
    LDA #$00                    ; 9107
    CPX #$02                    ; 9109
    BNE B0BC_9113               ; 910B
    JSR SilenceTriangle         ; 910D
    JMP B0BC_9120               ; 9110
B0BC_9113:
    LDA #$30                    ; 9113
    JSR GetChannelApuOffset     ; 9115
    BCS B0BC_9120               ; 9118
    STA SQ1_VOL,X               ; 911A
    JSR ApuWriteDelay           ; 911D
B0BC_9120:
    LDX SndCurChannel           ; 9120
    LDA SndChanFlags,X          ; 9123
    ORA #$40                    ; 9126
    STA SndChanFlags,X          ; 9128
    JMP SaveChannelPointer      ; 912B
B0BC_912E:
    STA SndChanTempo,X          ; 912E
    INY                         ; 9131
    LDA (SndStreamPtr),Y        ; 9132
    CPX #$02                    ; 9134
    BEQ B0BC_918D               ; 9136
    AND #$F0                    ; 9138
    STA SndChanDuty,X           ; 913A
    LDA (SndStreamPtr),Y        ; 913D
    AND #$0F                    ; 913F
    STA SndNoteLevel,X          ; 9141
    INY                         ; 9144
    LDA (SndStreamPtr),Y        ; 9145
    AND #$40                    ; 9147
    BNE B0BC_9150               ; 9149
    LDA (SndStreamPtr),Y        ; 914B
    JMP B0BC_915C               ; 914D
B0BC_9150:
    LDA SndChanMode,X           ; 9150
    ORA #$80                    ; 9153
    STA SndChanMode,X           ; 9155
    LDA (SndStreamPtr),Y        ; 9158
    AND #$BF                    ; 915A
B0BC_915C:
    STA SndVolEnvelope,X        ; 915C
    BPL B0BC_9165               ; 915F
    .byte $A9,$00,$F0,$03
B0BC_9165:
    LDA SndNoteLevel,X          ; 9165
    STA SndVolumeLimit,X        ; 9168
    INY                         ; 916B
    LDA (SndStreamPtr),Y        ; 916C
    AND #$0F                    ; 916E
    STA SndReleaseFraction,X    ; 9170
    LDA (SndStreamPtr),Y        ; 9173
    LSR A                       ; 9175
    LSR A                       ; 9176
    LSR A                       ; 9177
    LSR A                       ; 9178
    STA SndFadeRate,X           ; 9179
    LDA SndFadeRate,X           ; 917C
    BNE B0BC_9186               ; 917F
    .byte $A9,$01,$9D,$A5,$05
B0BC_9186:
    STA SndFadeTimer,X          ; 9186
    INY                         ; 9189
    JMP ParseCommandsFormat0    ; 918A
B0BC_918D:
    STA SndNoteLevel+2          ; 918D
    INY                         ; 9190
    JMP ParseCommandsFormat0    ; 9191
B0BC_9194:
    STA SndPtr                  ; 9194
    LDA SndChanMode,X           ; 9196
    AND #$7F                    ; 9199
    STA SndChanMode,X           ; 919B
    LDA SndPtr                  ; 919E
    CMP #$06                    ; 91A0
    BCS B0BC_91AB               ; 91A2
    STA SndOctave,X             ; 91A4
    INY                         ; 91A7
    JMP ParseCommandsFormat0    ; 91A8
B0BC_91AB:
    AND #$0F                    ; 91AB
    SEC                         ; 91AD
    SBC #$06                    ; 91AE
    ASL A                       ; 91B0
    TAX                         ; 91B1
    LDA B0BC_91C3,X             ; 91B2
    STA SndPtr                  ; 91B5
    INX                         ; 91B7
    LDA B0BC_91C3,X             ; 91B8
    STA SndPtr+1                ; 91BB
    LDX SndCurChannel           ; 91BD
    JMP (SndPtr)                ; 91C0
B0BC_91C3:
    .addr B0BC_91D7             ; 91C3
    .addr B0BC_91EE             ; 91C5
    .addr B0BC_9200             ; 91C7
    .addr B0BC_9204             ; 91C9
    .addr B0BC_9236             ; 91CB
    .addr B0BC_9249             ; 91CD
    .addr B0BC_9299             ; 91CF
    .addr B0BC_92C9             ; 91D1
    .addr B0BC_92D6             ; 91D3
    .addr B0BC_92C9             ; 91D5
B0BC_91D7:
    .byte $C8,$B1,$F0,$9D,$0D,$05,$BD,$72,$05,$10,$08,$BD,$0D,$05,$29,$0F
    .byte $9D,$0D,$05,$C8,$4C,$7C,$8C
B0BC_91EE:
    .byte $C8,$B1,$F0,$9D,$97,$05,$BD,$72,$05,$29,$7F,$9D,$72,$05,$C8,$4C
    .byte $7C,$8C
B0BC_9200:
    .byte $C8,$4C,$6C,$91
B0BC_9204:
    INY                         ; 9204
    LDA (SndStreamPtr),Y        ; 9205
    BEQ B0BC_921E               ; 9207
    AND #$0F                    ; 9209
    BEQ B0BC_922E               ; 920B
    .byte $B1,$F0,$9D,$B9,$05,$BD,$72,$05,$09,$20,$9D,$72,$05
B0BC_921A:
    INY                         ; 921A
    JMP ParseCommandsFormat0    ; 921B
B0BC_921E:
    LDA SndChanMode,X           ; 921E
    AND #$DF                    ; 9221
    STA SndChanMode,X           ; 9223
    LDA #$00                    ; 9226
    STA SndAltDuty,X            ; 9228
    JMP B0BC_921A               ; 922B
B0BC_922E:
    LDA (SndStreamPtr),Y        ; 922E
    STA SndChanDuty,X           ; 9230
    JMP B0BC_921A               ; 9233
B0BC_9236:
    INY                         ; 9236
    LDA (SndStreamPtr),Y        ; 9237
    BMI B0BC_9243               ; 9239
    ASL A                       ; 923B
B0BC_923C:
    STA SndTranspose,X          ; 923C
    INY                         ; 923F
    JMP ParseCommandsFormat0    ; 9240
B0BC_9243:
    ASL A                       ; 9243
    ORA #$80                    ; 9244
    JMP B0BC_923C               ; 9246
B0BC_9249:
    .byte $C8,$B1,$F0,$F0,$3F,$38,$E9,$50,$9D,$B1,$05,$BD,$72,$05,$09,$10
    .byte $9D,$72,$05,$C8,$B1,$F0,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$F2,$C6,$F2,$F0,$0D,$BD,$0D,$05,$18,$7D,$0D,$05,$C6,$F2,$D0
    .byte $F9,$F0,$03,$BD,$0D,$05,$9D,$AB,$05,$B1,$F0,$29,$0F,$9D,$AF,$05
    .byte $C8,$4C,$7C,$8C,$BD,$72,$05,$29,$EF,$9D,$72,$05,$C8,$4C,$7C,$8C
B0BC_9299:
    .byte $C8,$BD,$72,$05,$10,$08,$B1,$F0,$29,$0F,$F0,$1D,$D0,$04,$B1,$F0
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$BB,$05
    .byte $A9,$00,$9D,$BD,$05,$C8,$4C,$7C,$8C,$A9,$80,$9D,$BB,$05,$D0,$F5
B0BC_92C9:
    .byte $C8,$B1,$F0,$9D,$86,$05,$BD,$13,$05,$C8,$4C,$7C,$8C
B0BC_92D6:
    .byte $C8,$B1,$F0,$8D,$6A,$05,$A9,$00,$8D,$70,$05,$C8,$4C,$7C,$8C
B0BC_92E5:
    LDA SndLoopStartLo,X        ; 92E5
    STA SndStreamLo,X           ; 92E8
    LDA SndLoopStartHi,X        ; 92EB
    STA SndStreamHi,X           ; 92EE
    JMP B0BC_9327               ; 92F1
B0BC_92F4:
    INY                         ; 92F4
    LDA (SndStreamPtr),Y        ; 92F5
    CMP #$FF                    ; 92F7
    BNE B0BC_931D               ; 92F9
    INY                         ; 92FB
    LDA (SndStreamPtr),Y        ; 92FC
    STA SndStreamLo,X           ; 92FE
    STA SndPtr                  ; 9301
    INY                         ; 9303
    LDA (SndStreamPtr),Y        ; 9304
    STA SndStreamHi,X           ; 9306
    STA SndStreamPtr+1          ; 9309
    LDA SndPtr                  ; 930B
    STA SndStreamPtr            ; 930D
    LDY #$00                    ; 930F
B0BC_9311:
    LDA SndChanFlags,X          ; 9311
    LSR A                       ; 9314
    BCS B0BC_931A               ; 9315
    JMP ParseCommandsFormat0    ; 9317
B0BC_931A:
    JMP ParseCommandsFormat1    ; 931A
B0BC_931D:
    INC SndLoopCount,X          ; 931D
    CMP SndLoopCount,X          ; 9320
    BEQ B0BC_9335               ; 9323
    BCS B0BC_92E5               ; 9325
B0BC_9327:
    LDY #$00                    ; 9327
    LDA SndStreamLo,X           ; 9329
    STA SndStreamPtr            ; 932C
    LDA SndStreamHi,X           ; 932E
    STA SndStreamPtr+1          ; 9331
    BNE B0BC_9311               ; 9333
B0BC_9335:
    LDA #$00                    ; 9335
    STA SndLoopCount,X          ; 9337
    LDA SndChanFlags,X          ; 933A
    AND #$F7                    ; 933D
    STA SndChanFlags,X          ; 933F
    INY                         ; 9342
    TYA                         ; 9343
    CLC                         ; 9344
    ADC SndStreamPtr            ; 9345
    STA SndStreamPtr            ; 9347
    LDA #$00                    ; 9349
    TAY                         ; 934B
    ADC SndStreamPtr+1          ; 934C
    STA SndStreamPtr+1          ; 934E
    LDA SndChanFlags,X          ; 9350
    LSR A                       ; 9353
    BCS B0BC_9359               ; 9354
    .byte $4C,$7C,$8C
B0BC_9359:
    LDA SndChanFlags,X          ; 9359
    AND #$FB                    ; 935C
    STA SndChanFlags,X          ; 935E
    JMP ParseCommandsFormat1    ; 9361
RunChannelFlowCommand:
; commands $FB-$FF: loop start/repeat, call/return, end
    CMP #$0E                    ; 9364
    BEQ B0BC_92F4               ; 9366
    BCC B0BC_936D               ; 9368
    JMP EndChannelSound         ; 936A
B0BC_936D:
    CMP #$0D                    ; 936D
    BEQ B0BC_93AA               ; 936F
    CMP #$0C                    ; 9371
    BEQ B0BC_939E               ; 9373
    CMP #$0B                    ; 9375
    BEQ B0BC_9384               ; 9377
    .byte $B1,$F0,$29,$0F,$9D,$6D,$05,$C8,$4C,$7C,$8C
B0BC_9384:
    INY                         ; 9384
    TYA                         ; 9385
    CLC                         ; 9386
    ADC SndStreamPtr            ; 9387
    STA SndLoopStartLo,X        ; 9389
    LDA #$00                    ; 938C
    ADC SndStreamPtr+1          ; 938E
    STA SndLoopStartHi,X        ; 9390
    LDA SndChanFlags,X          ; 9393
    ORA #$08                    ; 9396
    STA SndChanFlags,X          ; 9398
    JMP ReadChannelCommand      ; 939B
B0BC_939E:
    INY                         ; 939E
    LDA SndChanFlags,X          ; 939F
    AND #$DF                    ; 93A2
    STA SndChanFlags,X          ; 93A4
    JMP ReadChannelCommand      ; 93A7
B0BC_93AA:
    LDA SndChanFlags,X          ; 93AA
    AND #$20                    ; 93AD
    BEQ B0BC_93B4               ; 93AF
    JMP B0BC_93D2               ; 93B1
B0BC_93B4:
    JSR LoadChannelPointer      ; 93B4
    INY                         ; 93B7
    TYA                         ; 93B8
    CLC                         ; 93B9
    ADC SndStreamPtr            ; 93BA
    STA SndReturnLo,X           ; 93BC
    LDA #$00                    ; 93BF
    TAY                         ; 93C1
    ADC SndStreamPtr+1          ; 93C2
    STA SndReturnHi,X           ; 93C4
    LDA SndChanFlags,X          ; 93C7
    ORA #$20                    ; 93CA
    STA SndChanFlags,X          ; 93CC
    JMP B0BC_9327               ; 93CF
B0BC_93D2:
    LDA SndReturnLo,X           ; 93D2
    STA SndStreamPtr            ; 93D5
    LDA SndReturnHi,X           ; 93D7
    STA SndStreamPtr+1          ; 93DA
    LDA SndChanFlags,X          ; 93DC
    AND #$DF                    ; 93DF
    STA SndChanFlags,X          ; 93E1
    .byte $A0,$00,$4C,$76,$8C
EndChannelSound:
; clears $0507,X and jumps to the channel's stop handler (table)
    LDA SndChanSound,X          ; 93E9
    STA SndScratch              ; 93EC
    LDA #$00                    ; 93EE
    STA SndChanSound,X          ; 93F0
    TXA                         ; 93F3
    ASL A                       ; 93F4
    TAX                         ; 93F5
    LDA B0BC_95A5,X             ; 93F6
    STA SndPtr                  ; 93F9
    INX                         ; 93FB
    LDA B0BC_95A5,X             ; 93FC
    STA SndPtr+1                ; 93FF
    LDX SndCurChannel           ; 9401
    JMP (SndPtr)                ; 9404
B0BC_9407:
    LDA #$30                    ; 9407
    JSR GetChannelApuOffset     ; 9409
    BCS B0BC_9414               ; 940C
    STA SQ1_VOL,X               ; 940E
    JSR ApuWriteDelay           ; 9411
B0BC_9414:
    LDX SndCurChannel           ; 9414
    RTS                         ; 9417
SilenceTriangle:
; $4015 = $0B, linear counter 0, $4015 = $0F
    LDA #$0B                    ; 9418
    STA SND_CHN                 ; 941A
    LDA #$00                    ; 941D
    STA TRI_LINEAR              ; 941F
    LDA #$0F                    ; 9422
    STA SND_CHN                 ; 9424
    RTS                         ; 9427
B0BC_9428:
    LDX SndCurRegOffset         ; 9428
    LDA #$30                    ; 942B
    STA SQ1_VOL,X               ; 942D
    JSR ApuWriteDelay           ; 9430
    LDA #$7F                    ; 9433
    STA SQ1_SWEEP,X             ; 9435
    JSR ApuWriteDelay           ; 9438
    LDA SndChanFlags+4          ; 943B
    AND #$F9                    ; 943E
    STA SndChanFlags+4          ; 9440
    STX SndStoppedReg           ; 9443
    LDA SndChanSound,X          ; 9446
    BEQ B0BC_9451               ; 9449
    LDY SndCurRegOffset         ; 944B
    JSR RestoreMusicChannel     ; 944E
B0BC_9451:
    LDX SndCurChannel           ; 9451
    RTS                         ; 9454
B0BC_9455:
    .byte $A9,$30,$8D,$0C,$40,$20,$7B,$94,$60
SaveChannelPointer:
; ($F0)+Y+1 to the channel data pointer $0525/$052B,X
    INY                         ; 945E
    TYA                         ; 945F
    CLC                         ; 9460
    ADC SndStreamPtr            ; 9461
    STA SndStreamLo,X           ; 9463
    LDA #$00                    ; 9466
    ADC SndStreamPtr+1          ; 9468
    STA SndStreamHi,X           ; 946A
    RTS                         ; 946D
LoadChannelPointer:
; the next two data bytes become the channel data pointer $0525/$052B,X
    .byte $C8,$B1,$F0,$9D,$25,$05,$C8,$B1,$F0,$9D,$2B,$05,$60
ApuWriteDelay:
; ten NOPs, called after each APU register write
    NOP                         ; 947B
    NOP                         ; 947C
    NOP                         ; 947D
    NOP                         ; 947E
    NOP                         ; 947F
    NOP                         ; 9480
    NOP                         ; 9481
    NOP                         ; 9482
    NOP                         ; 9483
    NOP                         ; 9484
    RTS                         ; 9485
RunSoundDriver:
; called by the NMI with the sound bank at $8000: power/idle checks, then sound request $05CD ($FF none, $FE stop all, else start it) and every channel update
    JSR CheckPowerAndIdle       ; 9486
    LDA SndRequest              ; 9489
    CMP #$FF                    ; 948C
    BEQ B0BC_949C               ; 948E
    CMP #$FE                    ; 9490
    BEQ B0BC_94A0               ; 9492
    JSR PlayQueuedSound         ; 9494
    LDA #$FF                    ; 9497
    STA SndRequest              ; 9499
B0BC_949C:
    JSR UpdateSoundChannels     ; 949C
    RTS                         ; 949F
B0BC_94A0:
    LDA #$00                    ; 94A0
    STA SndChanSound            ; 94A2
    STA SndChanSound+1          ; 94A5
    STA SndChanSound+2          ; 94A8
    STA SndChanSound+3          ; 94AB
    STA SndChanSound+4          ; 94AE
    STA SndChanSound+5          ; 94B1
    JSR SilenceApu              ; 94B4
    JSR UpdateSoundChannels     ; 94B7
    LDA #$FF                    ; 94BA
    STA SndRequest              ; 94BC
    RTS                         ; 94BF
PlayQueuedSound:
; sound number from table[$05CD] to StartSound
    LDY SndRequest              ; 94C0
    LDA B0BC_986C,Y             ; 94C3
    JSR StartSound              ; 94C6
    RTS                         ; 94C9
PlayDrumSound:
; sound driver: drum played as a sound effect: number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; Smart Monkey bank 0EC $8CFA
    .byte $8D,$CB,$05,$A9,$3D,$20,$DC,$94,$AD,$CB,$05,$20,$15,$88,$A8,$A9
    .byte $07,$60
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; called first thing by the channel update, which reloads A
    LDY #$31                    ; 94DC
    CMP #$32                    ; 94DE
    BEQ B0BC_94E8               ; 94E0
    CMP #$36                    ; 94E2
    BEQ B0BC_94E8               ; 94E4
    LDY #$3D                    ; 94E6
B0BC_94E8:
    LDA #$07                    ; 94E8
    RTS                         ; 94EA
CheckPowerAndIdle:
; calls CheckPowerSwitch and UpdateIdleCounter
    JSR CheckPowerSwitch        ; 94EB
    JSR UpdateIdleCounter       ; 94EE
    RTS                         ; 94F1
CheckPowerSwitch:
; compares $412C bit 7 with the last state in $0FF0
    LDA PowerSwitchState        ; 94F2
    EOR VT_412C                 ; 94F5
    AND #$80                    ; 94F8
    BEQ B0BC_9530               ; 94FA
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$1F,$AD
    .byte $F1,$0F,$CD,$F4,$0F,$B0,$03,$4C,$E5,$FC,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F,$60,$A9,$00
    .byte $8D,$F1,$0F,$60
B0BC_9530:
    LDA PowerSwitchState        ; 9530
    BEQ B0BC_953F               ; 9533
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
B0BC_953F:
    RTS                         ; 953F
UpdateIdleCounter:
; $0FF2/$0FF3 cleared by any held button (PadHeld), else +1 and compared with $0FF7
    LDA VT_412C                 ; 9540
    AND #$80                    ; 9543
    BNE B0BC_958A               ; 9545
    LDA PadHeld                 ; 9547
    BEQ B0BC_9554               ; 9549
    LDA #$00                    ; 954B
    STA IdleTimer               ; 954D
    STA IdleTimer+1             ; 9550
    RTS                         ; 9553
B0BC_9554:
    LDA IdleTimer               ; 9554
    CLC                         ; 9557
    ADC #$01                    ; 9558
    STA IdleTimer               ; 955A
    LDA IdleTimer+1             ; 955D
    ADC #$00                    ; 9560
    STA IdleTimer+1             ; 9562
    LDA IdleTimer+1             ; 9565
    CMP IdleLimit+1             ; 9568
    BCC B0BC_958A               ; 956B
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$13,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F
B0BC_958A:
    RTS                         ; 958A
B0BC_958B:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B0BC_9597:
    .byte $00,$04,$08,$0C,$00,$0C
B0BC_959D:
    .addr UpdateVolumeEnvelope  ; 959D
    .addr B0BC_8AC5             ; 959F
    .addr B0BC_8AD9             ; 95A1
    .addr B0BC_8B2A             ; 95A3
B0BC_95A5:
    .addr B0BC_9407             ; 95A5
    .addr B0BC_9407             ; 95A7
    .addr SilenceTriangle       ; 95A9
    .addr B0BC_9455             ; 95AB
    .addr B0BC_9428             ; 95AD
    .addr B0BC_9407             ; 95AF
B0BC_95B1:
    .addr B0BC_9104             ; 95B1
    .addr B0BC_912E             ; 95B3
    .addr B0BC_9194             ; 95B5
    .addr RunChannelFlowCommand ; 95B7
B0BC_95B9:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B0BC_95D1:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B0BC_9601:
    .byte $00,$05
    .addr B0BC_984F             ; 9603
B0BC_9605:
    .byte $00,$05
    .addr B0BC_984F             ; 9607
B0BC_9609:
    .byte $00,$05
    .addr B0BC_9855             ; 960B
B0BC_960D:
    .byte $00,$05
    .addr B0BC_9862             ; 960F
B0BC_9611:
    .byte $00,$05
    .addr B0BC_9862             ; 9613
B0BC_9615:
    .addr B0BC_9677             ; 9615
    .addr B0BC_967D             ; 9617
    .addr B0BC_9683             ; 9619
    .addr B0BC_9689             ; 961B
    .addr B0BC_968F             ; 961D
    .addr B0BC_9696             ; 961F
    .addr B0BC_969C             ; 9621
    .addr B0BC_96A2             ; 9623
    .addr B0BC_96A8             ; 9625
    .addr B0BC_96AF             ; 9627
    .addr B0BC_96B3             ; 9629
    .addr B0BC_96B9             ; 962B
    .addr B0BC_96BF             ; 962D
    .addr B0BC_96C9             ; 962F
    .addr B0BC_96CF             ; 9631
    .addr B0BC_96D5             ; 9633
    .addr B0BC_96DA             ; 9635
    .addr B0BC_96E1             ; 9637
    .addr B0BC_96E8             ; 9639
    .addr B0BC_96EE             ; 963B
    .addr B0BC_96F3             ; 963D
    .addr B0BC_96F9             ; 963F
    .addr B0BC_9700             ; 9641
    .addr B0BC_9706             ; 9643
    .addr B0BC_970D             ; 9645
    .addr B0BC_9713             ; 9647
    .addr B0BC_971C             ; 9649
    .addr B0BC_9721             ; 964B
    .addr B0BC_9728             ; 964D
    .addr B0BC_972E             ; 964F
    .addr B0BC_9735             ; 9651
    .addr B0BC_973B             ; 9653
    .addr B0BC_9741             ; 9655
    .addr B0BC_974A             ; 9657
    .addr B0BC_9752             ; 9659
    .addr B0BC_9758             ; 965B
    .addr B0BC_975D             ; 965D
    .addr B0BC_9763             ; 965F
    .addr B0BC_976A             ; 9661
    .addr B0BC_9771             ; 9663
    .addr B0BC_9777             ; 9665
    .addr B0BC_977E             ; 9667
    .addr B0BC_978D             ; 9669
    .addr B0BC_979C             ; 966B
    .addr B0BC_97AB             ; 966D
    .addr B0BC_97BA             ; 966F
    .addr B0BC_97BF             ; 9671
    .addr B0BC_97C0             ; 9673
    .addr B0BC_97D0             ; 9675
B0BC_9677:
    .byte $14,$25,$34,$30,$11,$FF
B0BC_967D:
    .byte $16,$25,$34,$30,$11,$FF
B0BC_9683:
    .byte $15,$16,$15,$14,$13,$FF
B0BC_9689:
    .byte $14,$25,$34,$43,$52,$FF
B0BC_968F:
    .byte $18,$17,$16,$15,$14,$13,$FF
B0BC_9696:
    .byte $14,$25,$36,$35,$34,$FF
B0BC_969C:
    .byte $17,$28,$37,$30,$12,$FF
B0BC_96A2:
    .byte $17,$16,$15,$14,$13,$FF
B0BC_96A8:
    .byte $14,$15,$16,$15,$14,$13,$FF
B0BC_96AF:
    .byte $16,$25,$34,$FF
B0BC_96B3:
    .byte $16,$15,$34,$43,$52,$FF
B0BC_96B9:
    .byte $14,$14,$34,$43,$52,$FF
B0BC_96BF:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B0BC_96C9:
    .byte $16,$15,$34,$43,$52,$FF
B0BC_96CF:
    .byte $1A,$24,$23,$12,$11,$FF
B0BC_96D5:
    .byte $19,$25,$34,$43,$FF
B0BC_96DA:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B0BC_96E1:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B0BC_96E8:
    .byte $16,$15,$24,$33,$43,$FF
B0BC_96EE:
    .byte $17,$15,$14,$43,$FF
B0BC_96F3:
    .byte $1B,$16,$25,$34,$43,$FF
B0BC_96F9:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B0BC_9700:
    .byte $19,$16,$25,$34,$43,$FF
B0BC_9706:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B0BC_970D:
    .byte $16,$16,$15,$14,$13,$FF
B0BC_9713:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B0BC_971C:
    .byte $18,$35,$24,$13,$FF
B0BC_9721:
    .byte $17,$16,$35,$34,$33,$12,$FF
B0BC_9728:
    .byte $15,$16,$15,$14,$13,$FF
B0BC_972E:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B0BC_9735:
    .byte $1A,$18,$17,$16,$15,$FF
B0BC_973B:
    .byte $18,$16,$25,$34,$43,$FF
B0BC_9741:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B0BC_974A:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B0BC_9752:
    .byte $16,$15,$24,$33,$42,$FF
B0BC_9758:
    .byte $14,$25,$34,$43,$FF
B0BC_975D:
    .byte $15,$27,$16,$15,$14,$FF
B0BC_9763:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B0BC_976A:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B0BC_9771:
    .byte $14,$16,$15,$14,$13,$FF
B0BC_9777:
    .byte $14,$14,$35,$44,$53,$42,$FF
B0BC_977E:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B0BC_978D:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B0BC_979C:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B0BC_97AB:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B0BC_97BA:
    .byte $FB,$10,$17,$FE,$FF
B0BC_97BF:
    .byte $FF
B0BC_97C0:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B0BC_97D0:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B0BC_97DF:
    .byte $0F
B0BC_97E0:
    .byte $00
B0BC_97E1:
    .byte $05
B0BC_97E2:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B0BC_984F:
    .byte $01,$45,$24,$21,$11,$FF
B0BC_9855:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B0BC_9862:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B0BC_986C:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B0BC_989C:
    .byte $00,$00
    .addr B0BC_9601             ; 989E
    .addr B0BC_9605             ; 98A0
    .addr B0BC_9609             ; 98A2
    .addr B0BC_960D             ; 98A4
    .addr B0BC_9611             ; 98A6
    .addr B0BC_9A04             ; 98A8
    .addr B0BC_9A1A             ; 98AA
    .addr B0BC_9A3F             ; 98AC
    .addr B0BC_9A57             ; 98AE
    .addr B0BC_9ACD             ; 98B0
    .addr B0BC_9AEC             ; 98B2
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B0BC_98EE             ; 98EC
B0BC_98EE:
    .byte $02,$00
    .addr B0BC_98F8             ; 98F0
    .byte $01
    .addr B0BC_994E             ; 98F3
    .byte $02
    .addr B0BC_99BA             ; 98F6
B0BC_98F8:
    .byte $E9,$30,$EA,$03,$D6,$70,$02,$12,$E3,$40,$72,$90,$E2,$02,$E3,$40
    .byte $72,$90,$E2,$02,$E3,$91,$51,$41,$21,$55,$21,$E4,$B0,$E3,$42,$40
    .byte $72,$E4,$B0,$E3,$42,$40,$72,$41,$21,$01,$E4,$B1,$E3,$07,$00,$92
    .byte $90,$52,$51,$C1,$01,$C1,$E4,$70,$E3,$42,$40,$02,$21,$C1,$E4,$71
    .byte $C1,$E3,$00,$92,$90,$52,$50,$22,$73,$E4,$70,$E3,$42,$40,$02,$23
    .byte $03,$FE,$FF
    .addr B0BC_98F8             ; 994B
    .byte $FD
B0BC_994E:
    .byte $EA,$03,$D6,$B1,$17,$72,$E4,$00,$70,$40,$70,$00,$90,$50,$90,$00
    .byte $70,$40,$70,$00,$90,$50,$90,$21,$91,$71,$51,$51,$21,$71,$21,$70
    .byte $E3,$40,$E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$E3,$40
    .byte $E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$70,$70,$70,$20
    .byte $20,$70,$70,$01,$41,$71,$41,$01,$91,$51,$91,$01,$91,$51,$91,$01
    .byte $71,$41,$71,$71,$41,$01,$71,$01,$91,$51,$91,$21,$51,$21,$71,$01
    .byte $71,$41,$71,$71,$41,$01,$41,$FE,$FF
    .addr B0BC_994E             ; 99B7
    .byte $FD
B0BC_99BA:
    .byte $EA,$03,$D6,$02,$E3,$01,$C1,$91,$C1,$01,$C1,$51,$C1,$91,$51,$41
    .byte $21,$21,$91,$51,$91,$41,$C1,$41,$C1,$71,$C1,$41,$C1,$01,$C1,$41
    .byte $C1,$01,$C1,$01,$01,$01,$C1,$91,$C1,$51,$C1,$91,$C1,$41,$C1,$01
    .byte $C1,$71,$C1,$01,$C1,$01,$91,$51,$91,$51,$C1,$21,$C1,$01,$C1,$71
    .byte $C1,$01,$C1,$01,$01,$FE,$FF
    .addr B0BC_99BA             ; 9A01
    .byte $FD
B0BC_9A04:
    .byte $00,$05
    .addr B0BC_9A08             ; 9A06
B0BC_9A08:
    .byte $01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD,$BC,$EF,$EF,$EE
    .byte $EF,$FF
B0BC_9A1A:
    .byte $00,$05
    .addr B0BC_9A1E             ; 9A1C
B0BC_9A1E:
    .byte $01,$FB,$EE,$EF,$FE,$02,$01,$EF,$F8,$EF,$F8,$EF,$EC,$EB,$EB,$EB
    .byte $EB,$02,$DB,$CD,$BC,$AB,$9B,$BB,$7B,$6B,$03,$5B,$4B,$3C,$2C,$1B
    .byte $FF
B0BC_9A3F:
    .byte $00,$04
    .addr B0BC_9A43             ; 9A41
B0BC_9A43:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B0BC_9A57:
    .byte $01,$04
    .addr B0BC_9A5E             ; 9A59
    .byte $05
    .addr B0BC_9A8E             ; 9A5C
B0BC_9A5E:
    .byte $01,$70,$A2,$FB,$F3,$BA,$83,$97,$53,$37,$23,$17,$FE,$18,$FB,$B3
    .byte $8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FB,$73,$8A,$33,$37,$23,$27
    .byte $13,$27,$FE,$03,$FB,$43,$8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FF
B0BC_9A8E:
    .byte $02,$FB,$6E,$5E,$FE,$03,$02,$FB,$EA,$EF,$FE,$02,$0A,$EE,$01,$EF
    .byte $02,$FB,$EA,$EF,$FE,$04,$0A,$ED,$01,$EF,$0A,$ED,$ED,$03,$FB,$E9
    .byte $EF,$FE,$04,$0A,$ED,$01,$EF,$03,$EA,$EF,$0A,$ED
; data region $179ABA-$179ABF (sound): bytes $9ABA-$9ABF of the stream $9A8E (second channel of sound 9: header $9A57, entry 9 of the sound pointer table $989C), read by the sound driver up to the stream's $FF end at $9ACC; sound 9 is requested as $13 at $C88C (LDA #$13 / STA SndRequest); checked with the tools/musiclist.py interpreter, which reads these bytes and ends the sound after 236 frames
    .byte $01,$EF,$07,$EC,$EB,$DB,$CB,$BB,$AB,$9B,$8B,$7B,$6B,$5C,$4B,$3B
    .byte $2C,$1C,$FF
B0BC_9ACD:
    .byte $00,$04
    .addr B0BC_9AD1             ; 9ACF
B0BC_9AD1:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B0BC_9AEC:
    .byte $00,$04
    .addr B0BC_9AF0             ; 9AEE
B0BC_9AF0:
    .incbin "baserom.bin", $179AF0, $0510   ; 20% drawn as graphics, 0% read by CPU
