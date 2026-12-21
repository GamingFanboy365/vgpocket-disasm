; Smart Monkey -- bank $0E0, file $1C0000-$1C1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 908, graphics 72, untouched 7238
.segment "BANK_0E0"

    .byte $00
B0E0_8001:
    .addr B0E0_80B1             ; 8001
    .addr B0E0_80C9             ; 8003
    .addr B0E0_80ED             ; 8005
    .addr B0E0_8111             ; 8007
    .addr B0E0_8135             ; 8009
    .addr B0E0_8151             ; 800B
    .addr B0E0_816D             ; 800D
    .addr B0E0_8189             ; 800F
    .addr B0E0_81A5             ; 8011
    .addr B0E0_81C1             ; 8013
    .addr B0E0_81DD             ; 8015
    .addr B0E0_81F9             ; 8017
    .addr B0E0_8215             ; 8019
    .addr B0E0_8239             ; 801B
    .addr B0E0_825D             ; 801D
    .addr B0E0_8281             ; 801F
    .addr B0E0_82A5             ; 8021
    .addr B0E0_82C9             ; 8023
    .addr B0E0_82ED             ; 8025
    .addr B0E0_8311             ; 8027
    .addr B0E0_8335             ; 8029
    .addr B0E0_8359             ; 802B
    .addr B0E0_837D             ; 802D
    .addr B0E0_83A1             ; 802F
    .addr B0E0_83C5             ; 8031
    .addr B0E0_83E1             ; 8033
    .addr B0E0_83FD             ; 8035
    .addr B0E0_8419             ; 8037
    .addr B0E0_8435             ; 8039
    .addr B0E0_8459             ; 803B
    .addr B0E0_847D             ; 803D
    .addr B0E0_8499             ; 803F
    .addr B0E0_84B5             ; 8041
    .addr B0E0_84D1             ; 8043
    .addr B0E0_84ED             ; 8045
    .addr B0E0_8509             ; 8047
    .addr B0E0_8525             ; 8049
    .addr B0E0_8549             ; 804B
    .addr B0E0_856D             ; 804D
    .addr B0E0_8591             ; 804F
    .addr B0E0_85B5             ; 8051
    .addr B0E0_85D9             ; 8053
    .addr B0E0_85FD             ; 8055
    .addr B0E0_8615             ; 8057
    .addr B0E0_862D             ; 8059
    .addr B0E0_8649             ; 805B
    .addr B0E0_8665             ; 805D
    .addr B0E0_8681             ; 805F
    .addr B0E0_869D             ; 8061
    .addr B0E0_86C1             ; 8063
    .addr B0E0_86E5             ; 8065
    .addr B0E0_8701             ; 8067
    .addr B0E0_871D             ; 8069
    .addr B0E0_8739             ; 806B
    .addr B0E0_8755             ; 806D
    .addr B0E0_8779             ; 806F
    .addr B0E0_879D             ; 8071
    .addr B0E0_87C1             ; 8073
    .addr B0E0_87E5             ; 8075
    .addr B0E0_8809             ; 8077
    .addr B0E0_882D             ; 8079
    .addr B0E0_8845             ; 807B
    .addr B0E0_885D             ; 807D
    .addr B0E0_8875             ; 807F
    .addr B0E0_888D             ; 8081
    .addr B0E0_88A5             ; 8083
    .addr B0E0_88BD             ; 8085
    .addr B0E0_88D5             ; 8087
    .addr B0E0_88ED             ; 8089
    .addr B0E0_8905             ; 808B
    .addr B0E0_891D             ; 808D
    .addr B0E0_8939             ; 808F
    .addr B0E0_8955             ; 8091
    .addr B0E0_8971             ; 8093
    .addr B0E0_8995             ; 8095
    .addr B0E0_89B9             ; 8097
    .addr B0E0_89DD             ; 8099
    .addr B0E0_8A01             ; 809B
    .addr B0E0_8A25             ; 809D
    .addr B0E0_8A49             ; 809F
    .addr B0E0_8A6D             ; 80A1
    .addr B0E0_8A91             ; 80A3
    .addr B0E0_8AB5             ; 80A5
    .addr B0E0_8AD9             ; 80A7
    .addr B0E0_8B01             ; 80A9
    .addr B0E0_8B25             ; 80AB
    .addr B0E0_8B49             ; 80AD
    .addr B0E0_8B75             ; 80AF
B0E0_80B1:
; data region $1C00B1-$1C00C3 (unused): bank 0E0 $80B1-$80C3: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $00 ($80B1) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 80B3
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$DB,$01
    .byte $F8,$FC,$01,$00
B0E0_80C9:
; data region $1C00C9-$1C00DB (unused): bank 0E0 $80C9-$80DB: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $01 ($80C9) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 80CB
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$03,$00,$F0,$00,$05,$00,$00,$F8,$07,$00,$00,$00,$09,$00
B0E0_80ED:
; data region $1C00ED-$1C00FF (unused): bank 0E0 $80ED-$80FF: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $02 ($80ED) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 80EF
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
B0E0_8101:
    .byte $F0
B0E0_8102:
    .byte $F8,$03,$00,$F0,$00,$05,$00,$00,$F8,$0B,$00,$00,$00,$0D,$00
B0E0_8111:
; data region $1C0111-$1C0123 (unused): bank 0E0 $8111-$8123: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $03 ($8111) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8113
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$0F,$00,$F0,$00,$11,$00,$00,$F8,$13,$00,$00,$00,$15,$00
B0E0_8135:
; data region $1C0135-$1C0147 (unused): bank 0E0 $8135-$8147: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $04 ($8135) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8137
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$17,$00,$F8,$00,$19,$00
B0E0_8151:
; data region $1C0151-$1C0163 (unused): bank 0E0 $8151-$8163: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $05 ($8151) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8153
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$1B,$00,$F8,$00,$1D,$00
B0E0_816D:
; data region $1C016D-$1C0188 (unused): bank 0E0 $816D-$8188: sprite record $06 ($816D) of the $8001 table (header, count and 4-byte sprite entries), which no code draws: DrawSpriteAt (the only drawer) gets its number from immediates and sprite variables whose values are all known (0-5, 7-8, $0C-$16, $18-$21, $26-$2F, $32-$35, $3A-$3B, $48, $51-$57; the stepped ones wrap by CMP: fox $0C-$0E, $14-$15, $28-$29, rope holder 7-8, rock $1E-$21, risers $32-$35, walker $3A-$3B and $51-$52, victory $56-$57)
    .byte $00,$00
    .addr B0E0_8BA1             ; 816F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$1F,$00,$F8,$00,$21,$00
B0E0_8189:
; data region $1C0189-$1C019B (unused): bank 0E0 $8189-$819B: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $07 ($8189) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 818B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$23,$00,$F8,$00,$25,$00
B0E0_81A5:
; data region $1C01A5-$1C01B7 (unused): bank 0E0 $81A5-$81B7: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $08 ($81A5) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 81A7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$27,$00,$F8,$00,$29,$00
B0E0_81C1:
; data region $1C01C1-$1C01F8 (unused): bank 0E0 $81C1-$81F8: sprite records $09 ($81C1), $0A ($81DD) of the $8001 table (header, count and 4-byte sprite entries), which no code draws: DrawSpriteAt (the only drawer) gets its number from immediates and sprite variables whose values are all known (0-5, 7-8, $0C-$16, $18-$21, $26-$2F, $32-$35, $3A-$3B, $48, $51-$57; the stepped ones wrap by CMP: fox $0C-$0E, $14-$15, $28-$29, rope holder 7-8, rock $1E-$21, risers $32-$35, walker $3A-$3B and $51-$52, victory $56-$57)
    .byte $00,$00
    .addr B0E0_8BA1             ; 81C3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$2B,$00,$F8,$00,$2D,$00
B0E0_81DD:
    .byte $00,$00
    .addr B0E0_8BA1             ; 81DF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$2F,$00,$F8,$00,$31,$00
B0E0_81F9:
; data region $1C01F9-$1C0214 (unused): bank 0E0 $81F9-$8214: sprite record $0B ($81F9) of the $8001 table (header, count 2 at $820C and two 4-byte sprite entries), which no code draws: sprite $0B is not among the numbers DrawSpriteAt gets (see $1C016D); the recorded reads at $8200-$8210 are page-crossing dummy reads of DrawSpriteRecord's LDA ($04),Y ($FBC5 on) for record $12 at $82ED, whose count and entries lie at $8300-$8310
    .byte $00,$00
    .addr B0E0_8BA1             ; 81FB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$33,$00,$F8,$00,$35,$00
B0E0_8215:
; data region $1C0215-$1C0227 (unused): bank 0E0 $8215-$8227: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $0C ($8215) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8217
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$37,$00,$F0,$00,$39,$00,$00,$F8,$3B,$00,$00,$00,$3D,$00
B0E0_8239:
; data region $1C0239-$1C024B (unused): bank 0E0 $8239-$824B: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $0D ($8239) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 823B
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$3F,$00,$F0,$00,$01,$04,$00,$F8,$03,$04,$00,$00,$3D,$00
B0E0_825D:
; data region $1C025D-$1C026F (unused): bank 0E0 $825D-$826F: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $0E ($825D) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 825F
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$05,$04,$F0,$00,$07,$04,$00,$F8,$09,$04,$00,$00,$0B,$04
B0E0_8281:
; data region $1C0281-$1C0293 (unused): bank 0E0 $8281-$8293: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $0F ($8281) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8283
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$0D,$04,$F0,$00,$0F,$04,$00,$F8,$11,$04,$00,$00,$13,$04
B0E0_82A5:
; data region $1C02A5-$1C02B7 (unused): bank 0E0 $82A5-$82B7: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $10 ($82A5) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 82A7
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$15,$04,$F0,$00,$17,$04,$00,$F8,$19,$04,$00,$00,$1B,$04
B0E0_82C9:
; data region $1C02C9-$1C02DB (unused): bank 0E0 $82C9-$82DB: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $11 ($82C9) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 82CB
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$1D,$04,$F0,$00,$1F,$04,$00,$F8,$21,$04,$00,$00,$23,$04
B0E0_82ED:
; data region $1C02ED-$1C02FF (unused): bank 0E0 $82ED-$82FF: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $12 ($82ED) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 82EF
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$25,$04,$F0,$00,$27,$04,$00,$F8,$21,$04,$00,$00,$23,$04
B0E0_8311:
    .byte $00,$00
    .addr B0E0_8BA1             ; 8313
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$29,$04,$F0,$00,$2B,$04,$00,$F8,$2D,$04,$00,$00,$2F,$04
B0E0_8335:
; data region $1C0335-$1C0347 (unused): bank 0E0 $8335-$8347: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $14 ($8335) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8337
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$31,$04,$F0,$00,$33,$04,$00,$F8,$35,$04,$00,$00,$37,$04
B0E0_8359:
; data region $1C0359-$1C036B (unused): bank 0E0 $8359-$836B: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $15 ($8359) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 835B
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$39,$04,$F0,$00,$3B,$04,$00,$F8,$3D,$04,$00,$00,$3F,$04
B0E0_837D:
; data region $1C037D-$1C038F (unused): bank 0E0 $837D-$838F: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $16 ($837D) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 837F
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$01,$08,$F0,$00,$03,$08,$00,$F8,$05,$08,$00,$00,$07,$08
B0E0_83A1:
; data region $1C03A1-$1C03C4 (unused): bank 0E0 $83A1-$83C4: sprite record $17 ($83A1) of the $8001 table (header, count and 4-byte sprite entries), which no code draws: DrawSpriteAt (the only drawer) gets its number from immediates and sprite variables whose values are all known (0-5, 7-8, $0C-$16, $18-$21, $26-$2F, $32-$35, $3A-$3B, $48, $51-$57; the stepped ones wrap by CMP: fox $0C-$0E, $14-$15, $28-$29, rope holder 7-8, rock $1E-$21, risers $32-$35, walker $3A-$3B and $51-$52, victory $56-$57)
    .byte $00,$00
    .addr B0E0_8BA1             ; 83A3
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$03,$48,$F0,$00,$01,$48,$00,$F8,$07,$48,$00,$00,$05,$48
B0E0_83C5:
; data region $1C03C5-$1C03D7 (unused): bank 0E0 $83C5-$83D7: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $18 ($83C5) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 83C7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$09,$08,$F8,$00,$0B,$08
B0E0_83E1:
    .byte $00,$00
    .addr B0E0_8BA1             ; 83E3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$0D,$08,$F8,$00,$0F,$08
B0E0_83FD:
    .byte $00,$00
    .addr B0E0_8BA1             ; 83FF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$11,$08,$F8,$00,$13,$08
B0E0_8419:
; data region $1C0419-$1C042B (unused): bank 0E0 $8419-$842B: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $1B ($8419) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 841B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$15,$08,$F8,$00,$17,$08
B0E0_8435:
; data region $1C0435-$1C0447 (unused): bank 0E0 $8435-$8447: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $1C ($8435) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8437
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$19,$08,$F0,$00,$1B,$08,$00,$F8,$1D,$08,$00,$00,$1F,$08
B0E0_8459:
; data region $1C0459-$1C046B (unused): bank 0E0 $8459-$846B: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $1D ($8459) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 845B
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$21,$08,$F0,$00,$23,$08,$00,$F8,$25,$08,$00,$00,$1F,$08
B0E0_847D:
; data region $1C047D-$1C048F (unused): bank 0E0 $847D-$848F: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $1E ($847D) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 847F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$27,$08,$F8,$00,$29,$08
B0E0_8499:
; data region $1C0499-$1C04AB (unused): bank 0E0 $8499-$84AB: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $1F ($8499) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 849B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$2B,$08,$F8,$00,$2D,$08
B0E0_84B5:
; data region $1C04B5-$1C04C7 (unused): bank 0E0 $84B5-$84C7: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $20 ($84B5) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 84B7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$29,$C8,$F8,$00,$27,$C8
B0E0_84D1:
; data region $1C04D1-$1C04E3 (unused): bank 0E0 $84D1-$84E3: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $21 ($84D1) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 84D3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$2D,$C8,$F8,$00,$2B,$C8
B0E0_84ED:
; data region $1C04ED-$1C050F (unused): bank 0E0 $84ED-$850F: sprite records $22 ($84ED), $23 ($8509) of the $8001 table (header, count and 4-byte sprite entries), which no code draws: DrawSpriteAt (the only drawer) gets its number from immediates and sprite variables whose values are all known (0-5, 7-8, $0C-$16, $18-$21, $26-$2F, $32-$35, $3A-$3B, $48, $51-$57; the stepped ones wrap by CMP: fox $0C-$0E, $14-$15, $28-$29, rope holder 7-8, rock $1E-$21, risers $32-$35, walker $3A-$3B and $51-$52, victory $56-$57); $22 is stored in TitleCursorSprite only by the routine at $C2C9, which nothing calls, so the title cursor is drawn as sprite 0 (RAM cleared at $FDF9)
    .byte $00,$00
    .addr B0E0_8BA1             ; 84EF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$2F,$08,$F8,$00,$31,$08
B0E0_8509:
    .byte $00,$00
    .addr B0E0_8BA1             ; 850B
    .byte $00,$00,$00,$00,$00,$00,$08,$08
; data region $1C0515-$1C056C (unused): bank 0E0 $8515-$856C: sprite records $23 ($8509), $24 ($8525), $25 ($8549) of the $8001 table (header, count and 4-byte sprite entries), which no code draws: DrawSpriteAt (the only drawer) gets its number from immediates and sprite variables whose values are all known (0-5, 7-8, $0C-$16, $18-$21, $26-$2F, $32-$35, $3A-$3B, $48, $51-$57; the stepped ones wrap by CMP: fox $0C-$0E, $14-$15, $28-$29, rope holder 7-8, rock $1E-$21, risers $32-$35, walker $3A-$3B and $51-$52, victory $56-$57)
    .byte $08,$08,$08,$08,$08,$08,$DB,$02,$F8,$F8,$33,$08,$F8,$00,$35,$08
B0E0_8525:
    .byte $00,$00
    .addr B0E0_8BA1             ; 8527
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$37,$08,$F0,$00,$39,$08,$00,$F8,$3B,$08,$00,$00,$3D,$08
B0E0_8549:
    .byte $00,$00
    .addr B0E0_8BA1             ; 854B
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$3F,$08,$F0,$00,$01,$0C,$00,$F8,$03,$0C,$00,$00,$05,$0C
B0E0_856D:
; data region $1C056D-$1C057F (unused): bank 0E0 $856D-$857F: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $26 ($856D) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 856F
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$07,$0C,$F0,$00,$09,$0C,$00,$F8,$0B,$0C,$00,$00,$0D,$0C
B0E0_8591:
; data region $1C0591-$1C05A3 (unused): bank 0E0 $8591-$85A3: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $27 ($8591) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8593
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$0F,$0C,$F0,$00,$11,$0C,$00,$F8,$13,$0C,$00,$00,$15,$0C
B0E0_85B5:
; data region $1C05B5-$1C05C7 (unused): bank 0E0 $85B5-$85C7: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $28 ($85B5) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 85B7
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$3B,$44,$F0,$00,$39,$44,$00,$F8,$3F,$44,$00,$00,$3D,$44
B0E0_85D9:
; data region $1C05D9-$1C05EB (unused): bank 0E0 $85D9-$85EB: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $29 ($85D9) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 85DB
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$33,$44,$F0,$00,$31,$44,$00,$F8,$37,$44,$00,$00,$35,$44
B0E0_85FD:
; data region $1C05FD-$1C05FF (unused): bank 0E0 $85FD-$85FF: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $2A ($85FD) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 85FF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$DB,$01
    .byte $F8,$FC,$17,$0C
B0E0_8615:
; data region $1C0615-$1C0627 (unused): bank 0E0 $8615-$8627: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $2B ($8615) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8617
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$DB,$01
    .byte $F8,$FC,$19,$0C
B0E0_862D:
; data region $1C062D-$1C063F (unused): bank 0E0 $862D-$863F: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $2C ($862D) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 862F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$1B,$0C,$F8,$00,$1D,$0C
B0E0_8649:
; data region $1C0649-$1C065B (unused): bank 0E0 $8649-$865B: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $2D ($8649) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 864B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$1F,$0C,$F8,$00,$21,$0C
B0E0_8665:
; data region $1C0665-$1C0677 (unused): bank 0E0 $8665-$8677: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $2E ($8665) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8667
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$23,$0C,$F8,$00,$21,$0C
B0E0_8681:
; data region $1C0681-$1C0693 (unused): bank 0E0 $8681-$8693: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $2F ($8681) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8683
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB
; data region $1C0694-$1C069C (sprite): bank 0E0 $8694-$869C: sprite count and entries of sprite record $2F ($8681), read by DrawSpriteRecord when DrawSpriteAt draws that sprite number: ComboSprite $2F and $48 (SetComboPointsSprite), not reached in the recordings
    .byte $02,$F8,$F8,$25,$0C,$F8,$00,$21,$0C
B0E0_869D:
; data region $1C069D-$1C06E4 (unused): bank 0E0 $869D-$86E4: sprite records $30 ($869D), $31 ($86C1) of the $8001 table (header, count and 4-byte sprite entries), which no code draws: DrawSpriteAt (the only drawer) gets its number from immediates and sprite variables whose values are all known (0-5, 7-8, $0C-$16, $18-$21, $26-$2F, $32-$35, $3A-$3B, $48, $51-$57; the stepped ones wrap by CMP: fox $0C-$0E, $14-$15, $28-$29, rope holder 7-8, rock $1E-$21, risers $32-$35, walker $3A-$3B and $51-$52, victory $56-$57)
    .byte $00,$00
    .addr B0E0_8BA1             ; 869F
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$27,$0C,$F0,$00,$29,$0C,$00,$F8,$1D,$08,$00,$00,$2B,$0C
B0E0_86C1:
    .byte $00,$00
    .addr B0E0_8BA1             ; 86C3
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$2D,$0C,$F0,$00,$2F,$0C,$00,$F8,$25,$08,$00,$00,$2B,$0C
B0E0_86E5:
; data region $1C06E5-$1C06F7 (unused): bank 0E0 $86E5-$86F7: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $32 ($86E5) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 86E7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$31,$0C,$F8,$00,$33,$0C
B0E0_8701:
    .byte $00,$00
    .addr B0E0_8BA1             ; 8703
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$35,$0C,$F8,$00,$37,$0C
B0E0_871D:
; data region $1C071D-$1C072F (unused): bank 0E0 $871D-$872F: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $34 ($871D) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 871F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$39,$0C,$F8,$00,$3B,$0C
B0E0_8739:
; data region $1C0739-$1C074B (unused): bank 0E0 $8739-$874B: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $35 ($8739) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 873B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$3D,$0C,$F8,$00,$3F,$0C
B0E0_8755:
; data region $1C0755-$1C07E4 (unused): bank 0E0 $8755-$87E4: sprite records $36 ($8755), $37 ($8779), $38 ($879D), $39 ($87C1) of the $8001 table (header, count and 4-byte sprite entries), which no code draws: DrawSpriteAt (the only drawer) gets its number from immediates and sprite variables whose values are all known (0-5, 7-8, $0C-$16, $18-$21, $26-$2F, $32-$35, $3A-$3B, $48, $51-$57; the stepped ones wrap by CMP: fox $0C-$0E, $14-$15, $28-$29, rope holder 7-8, rock $1E-$21, risers $32-$35, walker $3A-$3B and $51-$52, victory $56-$57)
    .byte $00,$00
    .addr B0E0_8BA1             ; 8757
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$01,$10,$F0,$00,$03,$10,$00,$F8,$05,$10,$00,$00,$07,$10
B0E0_8779:
    .byte $00,$00
    .addr B0E0_8BA1             ; 877B
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$09,$10,$F0,$00,$0B,$10,$00,$F8,$0D,$10,$00,$00,$0F,$10
B0E0_879D:
    .byte $00,$00
    .addr B0E0_8BA1             ; 879F
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$11,$10,$F0,$00,$13,$10,$00,$F8,$15,$10,$00,$00,$17,$10
B0E0_87C1:
    .byte $00,$00
    .addr B0E0_8BA1             ; 87C3
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$19,$10,$F0,$00,$1B,$10,$00,$F8,$1D,$10,$00,$00,$1F,$10
B0E0_87E5:
; data region $1C07E5-$1C07F7 (unused): bank 0E0 $87E5-$87F7: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $3A ($87E5) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 87E7
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$21,$10,$F0,$00,$23,$10,$00,$F8,$25,$10,$00,$00,$27,$10
B0E0_8809:
; data region $1C0809-$1C081B (unused): bank 0E0 $8809-$881B: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $3B ($8809) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 880B
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$29,$10,$F0,$00,$2B,$10,$00,$F8,$2D,$10,$00,$00,$2F,$10
B0E0_882D:
; data region $1C082D-$1C0954 (unused): bank 0E0 $882D-$8954: sprite records $3C ($882D), $3D ($8845), $3E ($885D), $3F ($8875), $40 ($888D), $41 ($88A5), $42 ($88BD), $43 ($88D5), $44 ($88ED), $45 ($8905), $46 ($891D), $47 ($8939) of the $8001 table (header, count and 4-byte sprite entries), which no code draws: DrawSpriteAt (the only drawer) gets its number from immediates and sprite variables whose values are all known (0-5, 7-8, $0C-$16, $18-$21, $26-$2F, $32-$35, $3A-$3B, $48, $51-$57; the stepped ones wrap by CMP: fox $0C-$0E, $14-$15, $28-$29, rope holder 7-8, rock $1E-$21, risers $32-$35, walker $3A-$3B and $51-$52, victory $56-$57)
    .byte $00,$00
    .addr B0E0_8BA1             ; 882F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$DB,$01
    .byte $F8,$FC,$31,$10
B0E0_8845:
    .byte $00,$00
    .addr B0E0_8BA1             ; 8847
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$DB,$01
    .byte $F8,$FC,$33,$10
B0E0_885D:
    .byte $00,$00
    .addr B0E0_8BA1             ; 885F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$DB,$01
    .byte $F8,$FC,$35,$10
B0E0_8875:
    .byte $00,$00
    .addr B0E0_8BA1             ; 8877
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$DB,$01
    .byte $F8,$FC,$37,$10
B0E0_888D:
    .byte $00,$00
    .addr B0E0_8BA1             ; 888F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$DB,$01
    .byte $F8,$FC,$39,$10
B0E0_88A5:
    .byte $00,$00
    .addr B0E0_8BA1             ; 88A7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$DB,$01
    .byte $F8,$FC,$3B,$10
B0E0_88BD:
    .byte $00,$00
    .addr B0E0_8BA1             ; 88BF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$DB,$01
    .byte $F8,$FC,$3D,$10
B0E0_88D5:
    .byte $00,$00
    .addr B0E0_8BA1             ; 88D7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$DB,$01
    .byte $F8,$FC,$3F,$10
B0E0_88ED:
    .byte $00,$00
    .addr B0E0_8BA1             ; 88EF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$DB,$01
    .byte $F8,$FC,$01,$14
B0E0_8905:
    .byte $00,$00
    .addr B0E0_8BA1             ; 8907
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$DB,$01
    .byte $F8,$FC,$03,$14
B0E0_891D:
    .byte $00,$00
    .addr B0E0_8BA1             ; 891F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$05,$14,$F8,$00,$07,$14
B0E0_8939:
    .byte $00,$00
    .addr B0E0_8BA1             ; 893B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB,$02
    .byte $F8,$F8,$09,$14,$F8,$00,$0B,$14
B0E0_8955:
; data region $1C0955-$1C0967 (unused): bank 0E0 $8955-$8967: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $48 ($8955) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8957
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$DB
; data region $1C0968-$1C096F (sprite): bank 0E0 $8968-$896F: sprite count and entries of sprite record $48 ($8955), read by DrawSpriteRecord when DrawSpriteAt draws that sprite number: ComboSprite $2F and $48 (SetComboPointsSprite), not reached in the recordings
    .byte $02,$F8,$F8,$0D,$14,$F8,$00,$21,$0C
B0E0_8971:
    .byte $00,$00
    .addr B0E0_8BA1             ; 8973
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$0F
; data region $1C0988-$1C09FF (unused): bank 0E0 $8988-$89FF: sprite records $49 ($8971), $4A ($8995), $4B ($89B9), $4C ($89DD) of the $8001 table (header, count and 4-byte sprite entries), which no code draws: DrawSpriteAt (the only drawer) gets its number from immediates and sprite variables whose values are all known (0-5, 7-8, $0C-$16, $18-$21, $26-$2F, $32-$35, $3A-$3B, $48, $51-$57; the stepped ones wrap by CMP: fox $0C-$0E, $14-$15, $28-$29, rope holder 7-8, rock $1E-$21, risers $32-$35, walker $3A-$3B and $51-$52, victory $56-$57)
    .byte $14,$F0,$00,$11,$14,$00,$F8,$13,$14,$00,$00,$15,$14
B0E0_8995:
    .byte $00,$00
    .addr B0E0_8BA1             ; 8997
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$17,$14,$F0,$00,$19,$14,$00,$F8,$13,$14,$00,$00,$15,$14
B0E0_89B9:
    .byte $00,$00
    .addr B0E0_8BA1             ; 89BB
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$1B,$14,$F0,$00,$1D,$14,$00,$F8,$1F,$14,$00,$00,$21,$14
B0E0_89DD:
    .byte $00,$00
    .addr B0E0_8BA1             ; 89DF
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$23,$14,$F0,$00,$25,$14,$00,$F8,$27,$14,$00,$00,$29,$14
B0E0_8A01:
; data region $1C0A01-$1C0A90 (unused): bank 0E0 $8A01-$8A90: sprite records $4D ($8A01), $4E ($8A25), $4F ($8A49), $50 ($8A6D) of the $8001 table (header, count and 4-byte sprite entries), which no code draws: DrawSpriteAt (the only drawer) gets its number from immediates and sprite variables whose values are all known (0-5, 7-8, $0C-$16, $18-$21, $26-$2F, $32-$35, $3A-$3B, $48, $51-$57; the stepped ones wrap by CMP: fox $0C-$0E, $14-$15, $28-$29, rope holder 7-8, rock $1E-$21, risers $32-$35, walker $3A-$3B and $51-$52, victory $56-$57)
    .byte $00,$00
    .addr B0E0_8BA1             ; 8A03
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$2B,$14,$F0,$00,$2D,$14,$00,$F8,$2F,$14,$00,$00,$31,$14
B0E0_8A25:
    .byte $00,$00
    .addr B0E0_8BA1             ; 8A27
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$33,$14,$F0,$00,$35,$14,$00,$F8,$37,$14,$00,$00,$39,$14
B0E0_8A49:
    .byte $00,$00
    .addr B0E0_8BA1             ; 8A4B
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$3B,$14,$F0,$00,$3D,$14,$00,$F8,$37,$14,$00,$00,$39,$14
B0E0_8A6D:
    .byte $00,$00
    .addr B0E0_8BA1             ; 8A6F
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$3F,$14,$F0,$00,$01,$18,$00,$F8,$03,$18,$00,$00,$05,$18
B0E0_8A91:
; data region $1C0A91-$1C0AA3 (unused): bank 0E0 $8A91-$8AA3: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $51 ($8A91) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8A93
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$2B,$50,$F0,$00,$29,$50,$00,$F8,$2F,$50,$00,$00,$2D,$50
B0E0_8AB5:
; data region $1C0AB5-$1C0AC7 (unused): bank 0E0 $8AB5-$8AC7: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $52 ($8AB5) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8AB7
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$DB,$04
    .byte $F0,$F8,$23,$50,$F0,$00,$21,$50,$00,$F8,$27,$50,$00,$00,$25,$50
B0E0_8AD9:
; data region $1C0AD9-$1C0AEB (unused): bank 0E0 $8AD9-$8AEB: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $53 ($8AD9) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8ADB
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18,$DB,$05
    .byte $F8,$E8,$07,$18,$F8,$F0,$09,$18,$F8,$F8,$0B,$18,$F8,$00,$0D,$18
    .byte $F8,$08,$0F,$18
B0E0_8B01:
; data region $1C0B01-$1C0B13 (unused): bank 0E0 $8B01-$8B13: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $54 ($8B01) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8B03
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$DB,$04
    .byte $F8,$F0,$11,$18,$F8,$F8,$13,$18,$F8,$00,$15,$18,$F8,$08,$17,$18
B0E0_8B25:
; data region $1C0B25-$1C0B37 (unused): bank 0E0 $8B25-$8B37: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $55 ($8B25) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8B27
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$DB,$04
    .byte $F8,$F0,$19,$18,$F8,$F8,$1B,$18,$F8,$00,$17,$18,$F8,$08,$1D,$18
B0E0_8B49:
; data region $1C0B49-$1C0B5B (unused): bank 0E0 $8B49-$8B5B: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $56 ($8B49) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8B4B
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18,$DB,$06
    .byte $F8,$E8,$1F,$18,$F8,$F0,$21,$18,$F8,$F8,$23,$18,$F8,$00,$25,$18
    .byte $F8,$08,$27,$18,$F8,$10,$29,$18
B0E0_8B75:
; data region $1C0B75-$1C0B87 (unused): bank 0E0 $8B75-$8B87: header bytes (+0-+$12: CHR address, palette pointers, hitbox) of sprite record $57 ($8B75) of the $8001 table; Smart Monkey draws its sprites only with DrawSpriteAt/DrawSpriteByIndex ($FCDC), whose DrawSpriteRecord starts at the count +$13; DrawObject ($FA38, the only reader of +0-+$11) runs only from DrawObjects ($F9C8), which nothing calls
    .byte $00,$00
    .addr B0E0_8BA1             ; 8B77
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18,$DB,$06
    .byte $F8,$E8,$2B,$18,$F8,$F0,$2D,$18,$F8,$F8,$2F,$18,$F8,$00,$31,$18
    .byte $F8,$08,$33,$18,$F8,$10,$35,$18
B0E0_8BA1:
    .incbin "baserom.bin", $1C0BA1, $145F   ; 0% drawn as graphics, 1% read by CPU
