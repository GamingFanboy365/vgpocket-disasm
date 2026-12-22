; Patch'n Go -- bank $16D, file $2DA000-$2DBFFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 1811, graphics 0, untouched 4336
.segment "BANK_16D"

    .byte $05
B16D_8001:
    .addr B16D_807F             ; 8001
    .addr B16D_80AB             ; 8003
    .addr B16D_80D7             ; 8005
    .addr B16D_8103             ; 8007
    .addr B16D_812F             ; 8009
    .addr B16D_815B             ; 800B
    .addr B16D_8187             ; 800D
    .addr B16D_81B3             ; 800F
    .addr B16D_81DF             ; 8011
    .addr B16D_820B             ; 8013
    .addr B16D_8237             ; 8015
    .addr B16D_8263             ; 8017
    .addr B16D_8293             ; 8019
    .addr B16D_82BF             ; 801B
    .addr B16D_82EB             ; 801D
    .addr B16D_8317             ; 801F
    .addr B16D_8343             ; 8021
    .addr B16D_836F             ; 8023
    .addr B16D_839B             ; 8025
    .addr B16D_83C7             ; 8027
    .addr B16D_83F3             ; 8029
    .addr B16D_841F             ; 802B
; data region $2DA02D-$2DA07E (table): sprite frame pointer table at $8001 of this bank, 63 words up to the first frame record, read by DrawSpriteRecord $FB68 callers with the frame number
    .addr B16D_844B             ; 802D
    .addr B16D_8477             ; 802F
    .addr B16D_84A3             ; 8031
    .addr B16D_84C3             ; 8033
    .addr B16D_84DF             ; 8035
    .addr B16D_84FF             ; 8037
    .addr B16D_851F             ; 8039
    .addr B16D_854B             ; 803B
    .addr B16D_8577             ; 803D
    .addr B16D_8597             ; 803F
    .addr B16D_85B7             ; 8041
    .addr B16D_85E3             ; 8043
    .addr B16D_860F             ; 8045
    .addr B16D_8627             ; 8047
    .addr B16D_863F             ; 8049
    .addr B16D_8657             ; 804B
    .addr B16D_866F             ; 804D
    .addr B16D_8687             ; 804F
    .addr B16D_869F             ; 8051
    .addr B16D_86B7             ; 8053
    .addr B16D_86CF             ; 8055
    .addr B16D_86E7             ; 8057
    .addr B16D_86FF             ; 8059
    .addr B16D_8717             ; 805B
    .addr B16D_874B             ; 805D
    .addr B16D_877F             ; 805F
    .addr B16D_87C3             ; 8061
    .addr B16D_8817             ; 8063
    .addr B16D_882F             ; 8065
    .addr B16D_8847             ; 8067
    .addr B16D_888B             ; 8069
    .addr B16D_88A7             ; 806B
    .addr B16D_88C3             ; 806D
    .addr B16D_88DF             ; 806F
    .addr B16D_88FB             ; 8071
    .addr B16D_8917             ; 8073
    .addr B16D_895B             ; 8075
    .addr B16D_89AF             ; 8077
    .addr B16D_89DB             ; 8079
    .addr B16D_8A0B             ; 807B
    .addr B16D_8A2B             ; 807D
B16D_807F:
; data region $2DA07F-$2DA091 (unused): frame 0 (pointer $807F) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8081
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$00,$00,$F4,$00,$01,$00,$FC,$F8,$02,$00,$FC,$00,$03,$00
    .byte $04,$F8,$04,$00,$04,$00,$05,$00
B16D_80AB:
; data region $2DA0AB-$2DA0BD (unused): frame 1 (pointer $80AB) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 80AD
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$00,$00,$F4,$00,$01,$00,$FC,$F8,$06,$00,$FC,$00,$07,$00
    .byte $04,$F8,$08,$00,$04,$00,$09,$00
B16D_80D7:
    .byte $00,$00
    .addr B16D_8A47             ; 80D9
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$0A,$00,$F4,$00,$0B,$00,$FC,$F8,$0C,$00,$FC,$00,$0D,$00
    .byte $04,$F8,$0E,$00,$04,$00
B16D_8101:
    .byte $0F
B16D_8102:
    .byte $00
B16D_8103:
    .byte $00,$00
    .addr B16D_8A47             ; 8105
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$0A,$00,$F4,$00,$0B,$00,$FC,$F8,$10,$00,$FC,$00,$11,$00
    .byte $04,$F8,$12,$00,$04,$00,$13,$00
B16D_812F:
    .byte $00,$00
    .addr B16D_8A47             ; 8131
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$0A,$00,$F4,$00,$0B,$00,$FC,$F8,$14,$00,$FC,$00,$15,$00
    .byte $04,$F8,$16,$00,$04,$00,$17,$00
B16D_815B:
; data region $2DA15B-$2DA16D (unused): frame 5 (pointer $815B) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 815D
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$0B,$40,$F4,$00,$0A,$40,$FC,$F8,$15,$40,$FC,$00,$14,$40
    .byte $04,$F8,$17,$40,$04,$00,$16,$40
B16D_8187:
; data region $2DA187-$2DA199 (unused): frame 6 (pointer $8187) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8189
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$0B,$40,$F4,$00,$0A,$40,$FC,$F8,$11,$40,$FC,$00,$10,$40
    .byte $04,$F8,$13,$40,$04,$00,$12,$40
B16D_81B3:
; data region $2DA1B3-$2DA1C5 (unused): frame 7 (pointer $81B3) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 81B5
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$0B,$40,$F4,$00,$0A,$40,$FC,$F8,$0D,$40,$FC,$00,$0C,$40
    .byte $04,$F8,$0F,$40,$04,$00,$0E,$40
B16D_81DF:
    .byte $00,$00
    .addr B16D_8A47             ; 81E1
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$18,$00,$F4,$00,$19,$00,$FC,$F8,$1A,$00,$FC,$00,$1B,$00
    .byte $04,$F8,$1C,$00,$04,$00,$1D,$00
B16D_820B:
    .byte $00,$00
    .addr B16D_8A47             ; 820D
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$18,$00,$F4,$00,$19,$00,$FC,$F8,$1E,$00,$FC,$00,$1F,$00
    .byte $04,$F8,$20,$00,$04,$00,$21,$00
B16D_8237:
; data region $2DA237-$2DA249 (unused): frame 10 (pointer $8237) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$0B/$0C/$05/$0C/$0B/$0C/$05, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8239
    .byte $00,$00,$00,$00,$00,$00,$0C,$0B,$0C,$05,$0C,$0B,$0C,$05,$D9,$06
    .byte $F4,$F5,$22,$00,$F4,$FD,$23,$00,$FC,$F5,$24,$00,$FC,$FD,$25,$00
    .byte $04,$F5,$26,$00,$04,$FD,$27,$00
B16D_8263:
; data region $2DA263-$2DA275 (unused): frame 11 (pointer $8263) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$11/$0C/$07/$0C/$11/$0C/$07, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8265
    .byte $00,$00,$00,$00,$00,$00,$0C,$11,$0C,$07,$0C,$11,$0C,$07,$D9,$07
    .byte $F4,$F7,$28,$00,$F4,$FF,$29,$00,$FC,$F7,$2A,$00,$FC,$FF,$2B,$00
    .byte $04,$EF,$2C,$00,$04,$F7,$2D,$00,$04,$FF,$2E,$00
B16D_8293:
; data region $2DA293-$2DA2A5 (unused): frame 12 (pointer $8293) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8295
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$2F,$00,$F4,$00,$30,$00,$FC,$F8,$31,$00,$FC,$00,$32,$00
    .byte $04,$F8,$33,$00,$04,$00,$34,$00
B16D_82BF:
; data region $2DA2BF-$2DA2D1 (unused): frame 13 (pointer $82BF) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 82C1
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$30,$40,$F4,$00,$2F,$40,$FC,$F8,$32,$40,$FC,$00,$31,$40
    .byte $04,$F8,$34,$40,$04,$00,$33,$40
B16D_82EB:
    .byte $00,$00
    .addr B16D_8A47             ; 82ED
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$35,$00,$F4,$00,$36,$00,$FC,$F8,$37,$00,$FC,$00,$38,$00
    .byte $04,$F8,$39,$00,$04,$00,$3A,$00
B16D_8317:
    .byte $00,$00
    .addr B16D_8A47             ; 8319
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$35,$00,$F4,$00,$36,$00,$FC,$F8,$3B,$00,$FC,$00,$3C,$00
    .byte $04,$F8,$3D,$00,$04,$00,$3E,$00
B16D_8343:
    .byte $00,$00
    .addr B16D_8A47             ; 8345
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$35,$00,$F4,$00,$36,$00,$FC,$F8,$3F,$00,$FC,$00,$00,$04
    .byte $04,$F8,$01,$04,$04,$00,$02,$04
B16D_836F:
; data region $2DA36F-$2DA381 (unused): frame 17 (pointer $836F) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8371
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$36,$40,$F4,$00,$35,$40,$FC,$F8,$00,$44,$FC,$00,$3F,$40
    .byte $04,$F8,$02,$44,$04,$00,$01,$44
B16D_839B:
; data region $2DA39B-$2DA3AD (unused): frame 18 (pointer $839B) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 839D
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$36,$40,$F4,$00,$35,$40,$FC,$F8,$3C,$40,$FC,$00,$3B,$40
    .byte $04,$F8,$3E,$40,$04,$00,$3D,$40
B16D_83C7:
; data region $2DA3C7-$2DA3D9 (unused): frame 19 (pointer $83C7) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 83C9
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$36,$40,$F4,$00,$35,$40,$FC,$F8,$38,$40,$FC,$00,$37,$40
    .byte $04,$F8,$3A,$40,$04,$00,$39,$40
B16D_83F3:
; data region $2DA3F3-$2DA405 (unused): frame 20 (pointer $83F3) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 83F5
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$03,$04,$F4,$00,$03,$44,$FC,$F8,$04,$04,$FC,$00,$05,$04
    .byte $04,$F8,$06,$04,$04,$00,$07,$04
B16D_841F:
; data region $2DA41F-$2DA431 (unused): frame 21 (pointer $841F) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8421
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9,$06
    .byte $F4,$F8,$03,$04,$F4,$00,$03,$44,$FC,$F8,$05,$44,$FC,$00,$04,$44
    .byte $04,$F8,$07,$44,$04,$00,$06,$44
B16D_844B:
; data region $2DA44B-$2DA45D (unused): frame 22 (pointer $844B) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 844D
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9
; data region $2DA45E-$2DA476 (sprite): frame 22 (pointer $844B): sprite count at +$13 and 6 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $06,$F4,$F8,$08,$04,$F4,$00,$08,$44,$FC,$F8,$09,$04,$FC,$00,$0A
    .byte $04,$04,$F8,$0B,$04,$04,$00,$0C,$04
B16D_8477:
; data region $2DA477-$2DA489 (unused): frame 23 (pointer $8477) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8479
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9
; data region $2DA48A-$2DA4A2 (sprite): frame 23 (pointer $8477): sprite count at +$13 and 6 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $06,$F4,$F8,$0D,$04,$F4,$00,$0D,$44,$FC,$F8,$0E,$04,$FC,$00,$0F
    .byte $04,$04,$F8,$10,$04,$04,$00,$11,$04
B16D_84A3:
; data region $2DA4A3-$2DA4B5 (unused): frame 24 (pointer $84A3) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$04/$0C/$04/$0C/$04/$0C/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 84A5
    .byte $00,$00,$00,$00,$00,$00,$0C,$04,$0C,$04,$0C,$04,$0C,$04,$D9,$03
    .byte $F4,$FC,$12,$04,$FC,$FC,$13,$04,$04,$FC,$14,$04
B16D_84C3:
; data region $2DA4C3-$2DA4D5 (unused): frame 25 (pointer $84C3) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 84C5
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$D9,$02
    .byte $F8,$FC,$15,$04,$00,$FC,$16,$04
B16D_84DF:
; data region $2DA4DF-$2DA4F1 (unused): frame 26 (pointer $84DF) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$04/$0C/$04/$0C/$04/$0C/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 84E1
    .byte $00,$00,$00,$00,$00,$00,$0C,$04,$0C,$04,$0C,$04,$0C,$04,$D9
; data region $2DA4F2-$2DA4FE (sprite): frame 26 (pointer $84DF): sprite count at +$13 and 3 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $03,$F4,$FC,$17,$04,$FC,$FC,$18,$04,$04,$FC,$19,$04
B16D_84FF:
; data region $2DA4FF-$2DA511 (unused): frame 27 (pointer $84FF) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$04/$0C/$04/$0C/$04/$0C/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8501
    .byte $00,$00,$00,$00,$00,$00,$0C,$04,$0C,$04,$0C,$04,$0C,$04,$D9,$03
    .byte $F4,$FC,$1A,$04,$FC,$FC,$1B,$04,$04,$FC,$1C,$04
B16D_851F:
; data region $2DA51F-$2DA531 (unused): frame 28 (pointer $851F) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8521
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9
; data region $2DA532-$2DA54A (sprite): frame 28 (pointer $851F): sprite count at +$13 and 6 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $06,$F4,$F8,$1D,$04,$F4,$00,$1E,$04,$FC,$F8,$1F,$04,$FC,$00,$20
    .byte $04,$04,$F8,$21,$04,$04,$00,$22,$04
B16D_854B:
; data region $2DA54B-$2DA55D (unused): frame 29 (pointer $854B) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 854D
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9
; data region $2DA55E-$2DA576 (sprite): frame 29 (pointer $854B): sprite count at +$13 and 6 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $06,$F4,$F8,$23,$04,$F4,$00,$1D,$44,$FC,$F8,$20,$44,$FC,$00,$1F
    .byte $44,$04,$F8,$22,$44,$04,$00,$21,$44
B16D_8577:
; data region $2DA577-$2DA589 (unused): frame 30 (pointer $8577) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$04/$0C/$04/$0C/$04/$0C/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8579
    .byte $00,$00,$00,$00,$00,$00,$0C,$04,$0C,$04,$0C,$04,$0C,$04,$D9
; data region $2DA58A-$2DA596 (sprite): frame 30 (pointer $8577): sprite count at +$13 and 3 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $03,$F4,$FC,$24,$04,$FC,$FC,$25,$04,$04,$FC,$26,$04
B16D_8597:
; data region $2DA597-$2DA5A9 (unused): frame 31 (pointer $8597) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$04/$0C/$04/$0C/$04/$0C/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8599
    .byte $00,$00,$00,$00,$00,$00,$0C,$04,$0C,$04,$0C,$04,$0C,$04,$D9,$03
    .byte $F4,$FC,$27,$04,$FC,$FC,$25,$44,$04,$FC,$26,$44
B16D_85B7:
; data region $2DA5B7-$2DA5C9 (unused): frame 32 (pointer $85B7) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 85B9
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9
; data region $2DA5CA-$2DA5E2 (sprite): frame 32 (pointer $85B7): sprite count at +$13 and 6 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $06,$F4,$F8,$28,$04,$F4,$00,$29,$04,$FC,$F8,$2A,$04,$FC,$00,$2B
    .byte $04,$04,$F8,$2C,$04,$04,$00,$2D,$04
B16D_85E3:
; data region $2DA5E3-$2DA5F5 (unused): frame 33 (pointer $85E3) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$08/$0C/$08/$0C/$08/$0C/$08, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 85E5
    .byte $00,$00,$00,$00,$00,$00,$0C,$08,$0C,$08,$0C,$08,$0C,$08,$D9
; data region $2DA5F6-$2DA60E (sprite): frame 33 (pointer $85E3): sprite count at +$13 and 6 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $06,$F4,$F8,$2E,$04,$F4,$00,$28,$44,$FC,$F8,$2B,$44,$FC,$00,$2A
    .byte $44,$04,$F8,$2D,$44,$04,$00,$2C,$44
B16D_860F:
; data region $2DA60F-$2DA611 (unused): frame 34 (pointer $860F) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $04/$04/$04/$04/$04/$04/$04/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8611
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$D9,$01
    .byte $FC,$FC,$2F,$04
B16D_8627:
; data region $2DA627-$2DA639 (unused): frame 35 (pointer $8627) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $04/$04/$04/$04/$04/$04/$04/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8629
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$D9,$01
    .byte $FC,$FC,$30,$04
B16D_863F:
; data region $2DA63F-$2DA651 (unused): frame 36 (pointer $863F) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $04/$04/$04/$04/$04/$04/$04/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8641
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$D9,$01
    .byte $FC,$FC,$31,$04
B16D_8657:
; data region $2DA657-$2DA669 (unused): frame 37 (pointer $8657) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $04/$04/$04/$04/$04/$04/$04/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8659
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$D9,$01
    .byte $FC,$FC,$32,$04
B16D_866F:
; data region $2DA66F-$2DA681 (unused): frame 38 (pointer $866F) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $04/$04/$04/$04/$04/$04/$04/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8671
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$D9,$01
    .byte $FC,$FC,$33,$04
B16D_8687:
; data region $2DA687-$2DA699 (unused): frame 39 (pointer $8687) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $04/$04/$04/$04/$04/$04/$04/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8689
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$D9,$01
    .byte $FC,$FC,$34,$04
B16D_869F:
; data region $2DA69F-$2DA6B1 (unused): frame 40 (pointer $869F) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $04/$04/$04/$04/$04/$04/$04/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 86A1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$D9,$01
    .byte $FC,$FC,$35,$04
B16D_86B7:
; data region $2DA6B7-$2DA6C9 (unused): frame 41 (pointer $86B7) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $04/$04/$04/$04/$04/$04/$04/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 86B9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$D9,$01
    .byte $FC,$FC,$36,$04
B16D_86CF:
; data region $2DA6CF-$2DA6E1 (unused): frame 42 (pointer $86CF) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $04/$04/$04/$04/$04/$04/$04/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 86D1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$D9,$01
    .byte $FC,$FC,$37,$04
B16D_86E7:
; data region $2DA6E7-$2DA6F9 (unused): frame 43 (pointer $86E7) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $04/$04/$04/$04/$04/$04/$04/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 86E9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$D9,$01
    .byte $FC,$FC,$38,$04
B16D_86FF:
; data region $2DA6FF-$2DA711 (unused): frame 44 (pointer $86FF) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $04/$04/$04/$04/$04/$04/$04/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8701
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$D9,$01
    .byte $FC,$FC,$39,$04
B16D_8717:
; data region $2DA717-$2DA729 (unused): frame 45 (pointer $8717) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $08/$10/$08/$10/$08/$10/$08/$10, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8719
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$D9
; data region $2DA72A-$2DA74A (sprite): frame 45 (pointer $8717): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $08,$F8,$F0,$3A,$04,$F8,$F8,$3B,$04,$F8,$00,$3C,$04,$F8,$08,$3D
    .byte $04,$00,$F0,$3E,$04,$00,$F8,$3F,$04,$00,$00,$00,$08,$00,$08,$01
    .byte $08
B16D_874B:
; data region $2DA74B-$2DA75D (unused): frame 46 (pointer $874B) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $08/$10/$08/$10/$08/$10/$08/$10, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 874D
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$D9
; data region $2DA75E-$2DA77E (sprite): frame 46 (pointer $874B): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $08,$F8,$F0,$02,$08,$F8,$F8,$03,$08,$F8,$00,$04,$08,$F8,$08,$05
    .byte $08,$00,$F0,$06,$08,$00,$F8,$07,$08,$00,$00,$08,$08,$00,$08,$09
    .byte $08
B16D_877F:
; data region $2DA77F-$2DA791 (unused): frame 47 (pointer $877F) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $08/$18/$08/$18/$08/$18/$08/$18, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8781
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18,$D9
; data region $2DA792-$2DA7C2 (sprite): frame 47 (pointer $877F): sprite count at +$13 and 12 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $0C,$F8,$E8,$0A,$08,$F8,$F0,$0B,$08,$F8,$F8,$0C,$08,$F8,$00,$0D
    .byte $08,$F8,$08,$0E,$08,$F8,$10,$0F,$08,$00,$E8,$10,$08,$00,$F0,$11
    .byte $08,$00,$F8,$12,$08,$00,$00,$13,$08,$00,$08,$14,$08,$00,$10,$15
    .byte $08
B16D_87C3:
; data region $2DA7C3-$2DA7D5 (unused): frame 48 (pointer $87C3) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $08/$20/$08/$20/$08/$20/$08/$20, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 87C5
    .byte $00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$D9
; data region $2DA7D6-$2DA816 (sprite): frame 48 (pointer $87C3): sprite count at +$13 and 16 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $10,$F8,$E0,$16,$08,$F8,$E8,$17,$08,$F8,$F0,$18,$08,$F8,$F8,$19
    .byte $08,$F8,$00,$1A,$08,$F8,$08,$1B,$08,$F8,$10,$1C,$08,$F8,$18,$1D
    .byte $08,$00,$E0,$1E,$08,$00,$E8,$1F,$08,$00,$F0,$20,$08,$00,$F8,$21
    .byte $08,$00,$00,$22,$08,$00,$08,$23,$08,$00,$10,$24,$08,$00,$18,$25
    .byte $08
B16D_8817:
; data region $2DA817-$2DA829 (unused): frame 49 (pointer $8817) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $04/$04/$04/$04/$04/$04/$04/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8819
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$D9
; data region $2DA82A-$2DA82E (sprite): frame 49 (pointer $8817): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $01,$FC,$FC,$26,$08
B16D_882F:
; data region $2DA82F-$2DA841 (unused): frame 50 (pointer $882F) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $04/$04/$04/$04/$04/$04/$04/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8831
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$D9
; data region $2DA842-$2DA846 (sprite): frame 50 (pointer $882F): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $01,$FC,$FC,$27,$08
B16D_8847:
; data region $2DA847-$2DA859 (unused): frame 51 (pointer $8847) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $08/$18/$08/$18/$08/$18/$08/$18, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8849
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18,$D9
; data region $2DA85A-$2DA88A (sprite): frame 51 (pointer $8847): sprite count at +$13 and 12 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $0C,$F8,$E8,$28,$08,$F8,$F0,$29,$08,$F8,$F8,$2A,$08,$F8,$00,$2B
    .byte $08,$F8,$08,$2C,$08,$F8,$10,$2D,$08,$00,$E8,$2E,$08,$00,$F0,$2F
    .byte $08,$00,$F8,$30,$08,$00,$00,$31,$08,$00,$08,$32,$08,$00,$10,$33
    .byte $08
B16D_888B:
; data region $2DA88B-$2DA89D (unused): frame 52 (pointer $888B) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 888D
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$D9
; data region $2DA89E-$2DA8A6 (sprite): frame 52 (pointer $888B): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $02,$F8,$FC,$34,$08,$00,$FC,$35,$08
B16D_88A7:
; data region $2DA8A7-$2DA8B9 (unused): frame 53 (pointer $88A7) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 88A9
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$D9
; data region $2DA8BA-$2DA8C2 (sprite): frame 53 (pointer $88A7): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $02,$F8,$FC,$36,$08,$00,$FC,$37,$08
B16D_88C3:
; data region $2DA8C3-$2DA8D5 (unused): frame 54 (pointer $88C3) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 88C5
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$D9
; data region $2DA8D6-$2DA8DE (sprite): frame 54 (pointer $88C3): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $02,$F8,$FC,$38,$08,$00,$FC,$39,$08
B16D_88DF:
; data region $2DA8DF-$2DA8F1 (unused): frame 55 (pointer $88DF) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 88E1
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$D9
; data region $2DA8F2-$2DA8FA (sprite): frame 55 (pointer $88DF): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $02,$F8,$FC,$3A,$08,$00,$FC,$3B,$08
B16D_88FB:
; data region $2DA8FB-$2DA90D (unused): frame 56 (pointer $88FB) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 88FD
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$D9
; data region $2DA90E-$2DA916 (sprite): frame 56 (pointer $88FB): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $02,$F8,$FC,$3C,$08,$00,$FC,$3D,$08
B16D_8917:
; data region $2DA917-$2DA929 (unused): frame 57 (pointer $8917) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $08/$18/$08/$18/$08/$18/$08/$18, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8919
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18,$D9,$0C
    .byte $F8,$E8,$3E,$08,$F8,$F0,$3F,$08,$F8,$F8,$00,$0C,$F8,$00,$01,$0C
    .byte $F8,$08,$02,$0C,$F8,$10,$03,$0C,$00,$E8,$04,$0C,$00,$F0,$05,$0C
    .byte $00,$F8,$06,$0C,$00,$00,$07,$0C,$00,$08,$08,$0C,$00,$10,$33,$08
B16D_895B:
; data region $2DA95B-$2DA96D (unused): frame 58 (pointer $895B) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $08/$20/$08/$20/$08/$20/$08/$20, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 895D
    .byte $00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$D9
; data region $2DA96E-$2DA9AE (sprite): frame 58 (pointer $895B): sprite count at +$13 and 16 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $10,$F8,$E0,$09,$0C,$F8,$E8,$0A,$0C,$F8,$F0,$0B,$0C,$F8,$F8,$0C
    .byte $0C,$F8,$00,$0D,$0C,$F8,$08,$0E,$0C,$F8,$10,$0F,$0C,$F8,$18,$10
    .byte $0C,$00,$E0,$11,$0C,$00,$E8,$12,$0C,$00,$F0,$13,$0C,$00,$F8,$14
    .byte $0C,$00,$00,$15,$0C,$00,$08,$16,$0C,$00,$10,$17,$0C,$00,$18,$18
    .byte $0C
B16D_89AF:
; data region $2DA9AF-$2DA9C1 (unused): frame 59 (pointer $89AF) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$04/$0C/$0C/$0C/$04/$0C/$0C, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 89B1
    .byte $00,$00,$00,$00,$00,$00,$0C,$04,$0C,$0C,$0C,$04,$0C,$0C,$D9
; data region $2DA9C2-$2DA9DA (sprite): frame 59 (pointer $89AF): sprite count at +$13 and 6 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $06,$F4,$FC,$23,$40,$F4,$04,$22,$40,$FC,$FC,$25,$40,$FC,$04,$24
    .byte $40,$04,$FC,$27,$40,$04,$04,$26,$40
B16D_89DB:
; data region $2DA9DB-$2DA9ED (unused): frame 60 (pointer $89DB) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $0C/$06/$0C/$12/$0C/$06/$0C/$12, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 89DD
    .byte $00,$00,$00,$00,$00,$00,$0C,$06,$0C,$12,$0C,$06,$0C,$12,$D9
; data region $2DA9EE-$2DAA0A (sprite): frame 60 (pointer $89DB): sprite count at +$13 and 7 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $07,$F4,$FA,$29,$40,$F4,$02,$28,$40,$FC,$FA,$2B,$40,$FC,$02,$2A
    .byte $40,$04,$FA,$2E,$40,$04,$02,$2D,$40,$04,$0A,$2C,$40
B16D_8A0B:
; data region $2DAA0B-$2DAA1D (unused): frame 61 (pointer $8A0B) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $08/$04/$10/$04/$08/$04/$10/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8A0D
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$10,$04,$08,$04,$10,$04,$D9
; data region $2DAA1E-$2DAA2A (sprite): frame 61 (pointer $8A0B): sprite count at +$13 and 3 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $03,$F8,$FC,$12,$44,$00,$FC,$13,$44,$08,$FC,$14,$44
B16D_8A2B:
; data region $2DAA2B-$2DAA3D (unused): frame 62 (pointer $8A2B) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $8A47/$0000/$0000/$0000, hitbox bytes $03/$04/$0D/$04/$03/$04/$0D/$04, +$12 = $D9 (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 168-16F): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B16D_8A47             ; 8A2D
    .byte $00,$00,$00,$00,$00,$00,$03,$04,$0D,$04,$03,$04,$0D,$04,$D9
; data region $2DAA3E-$2DAA46 (sprite): frame 62 (pointer $8A2B): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $02,$FD,$FC,$15,$44,$05,$FC,$16,$44
B16D_8A47:
    .byte $2A,$0E,$3D,$3C,$10,$00,$18,$27,$07,$17,$08,$03,$12,$15,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
StopAllSound:
; clears the six channel priorities $0507-$050C and $056A, then SilenceApu
    LDA #$00                    ; 8A87
    STX SndPtr                  ; 8A89
    TAX                         ; 8A8B
B16D_8A8C:
    STA SndChanSound,X          ; 8A8C
    INX                         ; 8A8F
    CPX #$06                    ; 8A90
    BCC B16D_8A8C               ; 8A92
    STA SndFrameDivider         ; 8A94
    LDX SndPtr                  ; 8A97
SilenceApu:
; triangle linear 0, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; 8A99
    STA SND_CHN                 ; 8A9B
    LDA #$00                    ; 8A9E
    STA TRI_LINEAR              ; 8AA0
    LDA #$0F                    ; 8AA3
    STA SND_CHN                 ; 8AA5
    LDA #$30                    ; 8AA8
    STA SQ1_VOL                 ; 8AAA
    JSR ApuWriteDelay           ; 8AAD
    STA SQ2_VOL                 ; 8AB0
    JSR ApuWriteDelay           ; 8AB3
    STA NOISE_VOL               ; 8AB6
    JSR ApuWriteDelay           ; 8AB9
    LDA #$7F                    ; 8ABC
    JSR ApuWriteDelay           ; 8ABE
    STA SQ1_SWEEP               ; 8AC1
    JSR ApuWriteDelay           ; 8AC4
    STA SQ2_SWEEP               ; 8AC7
    RTS                         ; 8ACA
StartSound:
; A = sound: for each channel in its header whose priority $0507,X is not higher, sets the stream pointer $0525/$052B and resets the channel
    STA SndCurSound             ; 8ACB
    CMP #$37                    ; 8ACE
    BCC B16D_8AD5               ; 8AD0
    JMP PlayDmcSample           ; 8AD2
B16D_8AD5:
    CMP #$28                    ; 8AD5
    BCC B16D_8ADC               ; 8AD7
    JSR StopAllSound            ; 8AD9
B16D_8ADC:
    JMP StartSoundTracks        ; 8ADC
StartSoundTracks:
; sound $055E through the table at $9B52: for each channel in its header that the sound outranks ($0507,X), sets the data pointer $0525/$052B and resets the channel (StartSound runs into it through a JMP to the next address, $8ADC)
    STX SndScratch              ; 8ADF
    STY SndScratch+1            ; 8AE1
    LDA SndCurSound             ; 8AE3
    ASL A                       ; 8AE6
    TAY                         ; 8AE7
    LDA B16D_9B52,Y             ; 8AE8
    STA SndHeaderPtr            ; 8AEB
    INY                         ; 8AED
    LDA B16D_9B52,Y             ; 8AEE
    STA SndHeaderPtr+1          ; 8AF1
    LDY #$00                    ; 8AF3
    LDA (SndHeaderPtr),Y        ; 8AF5
    STA SndTrackCount           ; 8AF7
B16D_8AF9:
    INY                         ; 8AF9
    LDA (SndHeaderPtr),Y        ; 8AFA
    TAX                         ; 8AFC
    LDA SndCurSound             ; 8AFD
    CMP SndChanSound,X          ; 8B00
    BCS B16D_8B0A               ; 8B03
    INY                         ; 8B05
    INY                         ; 8B06
    JMP B16D_8B70               ; 8B07
B16D_8B0A:
    INY                         ; 8B0A
    LDA (SndHeaderPtr),Y        ; 8B0B
    STA SndStreamLo,X           ; 8B0D
    STA SndTrackPtr             ; 8B10
    INY                         ; 8B12
    LDA (SndHeaderPtr),Y        ; 8B13
    STA SndStreamHi,X           ; 8B15
    STA SndTrackPtr+1           ; 8B18
    LDA #$00                    ; 8B1A
    STA SndLoopCount,X          ; 8B1C
    LDA #$01                    ; 8B1F
    STA SndNoteTimer,X          ; 8B21
    CPX #$03                    ; 8B24
    BEQ B16D_8B54               ; 8B26
    LDA #$F8                    ; 8B28
    STA SndPeriodHiLast,X       ; 8B2A
    CPX #$05                    ; 8B2D
    BEQ B16D_8B54               ; 8B2F
    LDA #$00                    ; 8B31
    STA SndChanMode,X           ; 8B33
    STA SndVolumeLimit,X        ; 8B36
    STA SndPeriodOffset,X       ; 8B39
    CPX #$04                    ; 8B3C
    BEQ B16D_8B54               ; 8B3E
    STA SndTranspose,X          ; 8B40
    CPX #$02                    ; 8B43
    BEQ B16D_8B54               ; 8B45
    STA SndAltDuty,X            ; 8B47
    LDA #$01                    ; 8B4A
    STA SndPitchEnvDelay,X      ; 8B4C
    LDA #$80                    ; 8B4F
    STA SndEchoMode,X           ; 8B51
B16D_8B54:
    STY SndPtr                  ; 8B54
    LDY #$00                    ; 8B56
    LDA (SndTrackPtr),Y         ; 8B58
    INY                         ; 8B5A
    CMP #$10                    ; 8B5B
    BCC B16D_8B64               ; 8B5D
    CPX #$04                    ; 8B5F
    BEQ B16D_8B64               ; 8B61
    DEY                         ; 8B63
B16D_8B64:
    TYA                         ; 8B64
    STA SndChanFlags,X          ; 8B65
    LDY SndPtr                  ; 8B68
    LDA SndCurSound             ; 8B6A
    STA SndChanSound,X          ; 8B6D
B16D_8B70:
    DEC SndTrackCount           ; 8B70
    BMI B16D_8B77               ; 8B72
    JMP B16D_8AF9               ; 8B74
B16D_8B77:
    LDX SndScratch              ; 8B77
    LDY SndScratch+1            ; 8B79
    RTS                         ; 8B7B
; data region $2DAB7C-$2DAB7C (unused): bank 16D $8B7C: first byte (STA opcode) of the sound driver's mute routine at $8B7C (STA $055D / CMP #$00 / BEQ $8B86 / JMP $8A99 / LDA $050B / BNE $8B97 / LDA $0507 / BEQ $8B97 / LDX #$00 / LDY #$00 / JSR $8BA2 / RTS; the rest is noted at $8B7D); its only caller is the JSR $8B7C at $8BE6 in the sound driver's frame-divider entry $8BC8 (LDA $056A / BEQ / INC ... RTS, then at $8BDE the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 168-16F gives $8BC8 or $8BDE (the live driver enters at $8BE9, the instruction after that JSR), and none gives an address inside the routine; the read flag in the log is only the discarded read after the RTS at $8B7B
    .byte $8D
; data region $2DAB7D-$2DAB97 (unused): rest of the sound driver routine at $8B7C (its first byte is identified): STA $055D, CMP #0, BEQ, JMP SilenceApu $8A99, else unless channel 0 is busy RestoreChannelVolume for channel 0, RTS; the same code as ApplySoundMute in Fungi ($02C:$80F6, which names it); its only caller is the JSR at $8BE6 inside the unused routine at $8BC8 (no other operand, word or immediate pair for $8B7C in banks 168-16F)
    .byte $5D,$05,$C9,$00,$F0,$03,$4C,$99,$8A,$AD,$0B,$05,$D0,$0C,$AD,$07
    .byte $05,$F0,$07,$A2,$00,$A0,$00,$20,$A2,$8B,$60
B16D_8B98:
; data region $2DAB98-$2DABC7 (code): code reachable from executed code but not decoded: BNE at $8BAA, reached by entry of the sound driver jump table read by the code at $96A9
    LDA #$30                    ; 8B98
    STA SQ1_VOL,X               ; 8B9A
    JSR ApuWriteDelay           ; 8B9D
    BNE B16D_8BB4               ; 8BA0
RestoreChannelVolume:
; volume $30 if the channel is resting or muted ($0513,X & $41, $0569), else RefreshChannelVolume, then rewrites the square-1 period from $05A9/$0555
    LDA SndChanFlags,X          ; 8BA2
    AND #$41                    ; 8BA5
    ORA SndMuteFlag             ; 8BA7
    BNE B16D_8B98               ; 8BAA
    LDA SndChanVolume,X         ; 8BAC
    JSR RefreshChannelVolume    ; 8BAF
    LDX #$00                    ; 8BB2
B16D_8BB4:
    LDA SndPeriodLoLast,X       ; 8BB4
    STA SQ1_LO,Y                ; 8BB7
    JSR ApuWriteDelay           ; 8BBA
    LDA SndPeriodHiLast,X       ; 8BBD
    ORA #$08                    ; 8BC0
    STA SQ1_HI,Y                ; 8BC2
    JMP ApuWriteDelay           ; 8BC5
; data region $2DABC8-$2DABE8 (unused): sound driver entry that nothing calls: frame divider ($056A, counter $0570: returns on all but every $056A-th frame), then ApplySoundMute $8B7C when the mute request $0500 differs from $0569, then runs into UpdateSoundChannels $8BE9; the same code as the library code at $02C:$8142 in Fungi; UpdateSound calls UpdateSoundChannels directly, and no operand, word or immediate pair in banks 168-16F gives $8BC8
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$7C
    .byte $8B
UpdateSoundChannels:
; for the 6 channels with a priority set, UpdateSoundChannel
    LDX #$00                    ; 8BE9
    LDY #$00                    ; 8BEB
B16D_8BED:
    STX SndCurChannel           ; 8BED
    STY SndCurRegOffset         ; 8BF0
    LDA SndChanSound,X          ; 8BF3
    BEQ B16D_8BFB               ; 8BF6
    JSR UpdateSoundChannel      ; 8BF8
B16D_8BFB:
    INX                         ; 8BFB
    CPX #$06                    ; 8BFC
    BEQ B16D_8C07               ; 8BFE
    LDA B16D_984D,X             ; 8C00
    TAY                         ; 8C03
    JMP B16D_8BED               ; 8C04
B16D_8C07:
    RTS                         ; 8C07
UpdateSoundChannel:
; counts down note length $0501,X; at 0 reads the channel stream ($0525/$052B), else runs the envelope
    JSR SelectSoundStubY        ; 8C08
    LDA SndMuteFlag             ; 8C0B
    BEQ B16D_8C17               ; 8C0E
    LDA SndChanSound,X          ; 8C10
    CMP #$27                    ; 8C13
    BNE B16D_8C07               ; 8C15
B16D_8C17:
    DEC SndNoteTimer,X          ; 8C17
    BNE B16D_8C2E               ; 8C1A
    LDY #$00                    ; 8C1C
    LDA SndStreamLo,X           ; 8C1E
    STA SndStreamPtr            ; 8C21
    LDA SndStreamHi,X           ; 8C23
    STA SndStreamPtr+1          ; 8C26
    LDA SndChanFlags,X          ; 8C28
    JMP ReadChannelCommands     ; 8C2B
B16D_8C2E:
    CPX #$02                    ; 8C2E
    BEQ B16D_8CA3               ; 8C30
    BCS B16D_8C07               ; 8C32
    LDA SndChanFlags,X          ; 8C34
    AND #$41                    ; 8C37
    BNE B16D_8C07               ; 8C39
    LDA SndEchoMode,X           ; 8C3B
    BMI B16D_8C64               ; 8C3E
    LDA SndChanTempo,X          ; 8C40
; data region $2DAC43-$2DAC43 (code): code reachable from executed code but not decoded: BMI fall-through at $8C3E
    STA SndPtr                  ; 8C43
; data region $2DAC45-$2DAC63 (code): code reachable from executed code but not decoded: STA fall-through at $8C43, reached by BMI fall-through at $8C3E
    LDA SndEchoMode,X           ; 8C45
    AND #$10                    ; 8C48
    BEQ B16D_8C51               ; 8C4A
    LDA SndPtr                  ; 8C4C
    ASL A                       ; 8C4E
    STA SndPtr                  ; 8C4F
B16D_8C51:
    LDA SndNoteTimer,X          ; 8C51
B16D_8C54:
    SEC                         ; 8C54
    SBC SndPtr                  ; 8C55
    BEQ B16D_8C93               ; 8C57
    BCS B16D_8C54               ; 8C59
B16D_8C5B:
    LDA SndChanFlags,X          ; 8C5B
    AND #$06                    ; 8C5E
    CMP #$06                    ; 8C60
    BEQ B16D_8C73               ; 8C62
B16D_8C64:
    LDA SndChanMode,X           ; 8C64
    AND #$10                    ; 8C67
    BEQ B16D_8C73               ; 8C69
    DEC SndPitchEnvDelay,X      ; 8C6B
    BNE B16D_8C73               ; 8C6E
    INC SndPitchEnvDelay,X      ; 8C70
B16D_8C73:
    DEC SndVolEnvDelay,X        ; 8C73
    BNE B16D_8C92               ; 8C76
    INC SndVolEnvDelay,X        ; 8C78
    JSR CheckNoteRelease        ; 8C7B
    LDA SndChanFlags,X          ; 8C7E
    AND #$06                    ; 8C81
    TAY                         ; 8C83
    LDA B16D_9853,Y             ; 8C84
    STA SndPtr                  ; 8C87
    INY                         ; 8C89
    LDA B16D_9853,Y             ; 8C8A
    STA SndPtr+1                ; 8C8D
    JMP (SndPtr)                ; 8C8F
B16D_8C92:
    RTS                         ; 8C92
B16D_8C93:
; data region $2DAC93-$2DAC93 (code): bank 16D $8C93: first byte (LDA opcode) of LDA $0591,X / STA $FC / LDA $0594,X / STA $FD / JSR $92B8 / JMP $8C5B, the target of BEQ $8C93 at $8C57 in the sound channel update: on the not-taken side of the BMI at $8C3E (LDA $05BB,X there; always taken in the recordings) the code LDA $0501,X / SEC / SBC $F2 / BEQ $8C93 branches here when the two are equal; the read flag in the log is only the discarded read after the RTS at $8C92; the rest is noted at $8C94
    LDA SndNotePeriodLo,X       ; 8C93
    STA SndPeriod               ; 8C96
    LDA SndNotePeriodHi,X       ; 8C98
    STA SndPeriod+1             ; 8C9B
    JSR StorePeriodHistory      ; 8C9D
    JMP B16D_8C5B               ; 8CA0
B16D_8CA3:
    INC SndTriangleTick         ; 8CA3
    LDA SndTriangleTick         ; 8CA6
    AND #$40                    ; 8CA9
    BNE B16D_8CCE               ; 8CAB
    LDA SndTriangleTick         ; 8CAD
    AND #$0F                    ; 8CB0
    BNE B16D_8CCE               ; 8CB2
    LDA SndNoteLevel,X          ; 8CB4
    BEQ B16D_8CCE               ; 8CB7
    CMP #$80                    ; 8CB9
    BCS B16D_8CCE               ; 8CBB
    LDA SndTriLinear            ; 8CBD
    SEC                         ; 8CC0
    SBC #$40                    ; 8CC1
    BCC B16D_8CCE               ; 8CC3
    STA SndTriLinear            ; 8CC5
    STA TRI_LINEAR              ; 8CC8
    JSR ApuWriteDelay           ; 8CCB
B16D_8CCE:
    RTS                         ; 8CCE
StepVolumeEnvelope:
; volume envelope $0597,X (pointer table) at step $059B,X to the channel volume
    LDA SndVolEnvelope,X        ; 8CCF
    ASL A                       ; 8CD2
    TAY                         ; 8CD3
    LDA B16D_98CB,Y             ; 8CD4
    STA SndPtr                  ; 8CD7
    INY                         ; 8CD9
    LDA B16D_98CB,Y             ; 8CDA
    STA SndPtr+1                ; 8CDD
B16D_8CDF:
    LDA SndVolEnvStep,X         ; 8CDF
    TAY                         ; 8CE2
    LDA (SndPtr),Y              ; 8CE3
    CMP #$FB                    ; 8CE5
    BCS B16D_8D44               ; 8CE7
    CMP #$10                    ; 8CE9
    BCC B16D_8CF4               ; 8CEB
    LSR A                       ; 8CED
    LSR A                       ; 8CEE
    LSR A                       ; 8CEF
    LSR A                       ; 8CF0
    STA SndVolEnvDelay,X        ; 8CF1
B16D_8CF4:
    INC SndVolEnvStep,X         ; 8CF4
    LDA (SndPtr),Y              ; 8CF7
    AND #$0F                    ; 8CF9
    BEQ SetChannelVolume        ; 8CFB
    SEC                         ; 8CFD
    SBC SndVolumeDrop,X         ; 8CFE
    BCC B16D_8D07               ; 8D01
    BEQ B16D_8D07               ; 8D03
    BNE SetChannelVolume        ; 8D05
B16D_8D07:
    LDA #$01                    ; 8D07
SetChannelVolume:
; A to the channel volume $055B,X, then RefreshChannelVolume
    STA SndChanVolume,X         ; 8D09
RefreshChannelVolume:
; volume $055B,X limited by $056D,X, ORed with the duty $0567,X and written to SQ1_VOL+X
    ORA SndChanVolume,X         ; 8D0C
    BEQ B16D_8D19               ; 8D0F
    SEC                         ; 8D11
    SBC SndVolumeLimit,X        ; 8D12
    BCC B16D_8D36               ; 8D15
    BEQ B16D_8D36               ; 8D17
B16D_8D19:
    STA SndPtr                  ; 8D19
    LDA SndChanMode,X           ; 8D1B
    AND #$20                    ; 8D1E
    BNE B16D_8D3A               ; 8D20
    LDA SndPtr                  ; 8D22
    ORA SndChanDuty,X           ; 8D24
B16D_8D27:
    JSR GetChannelRegOffset     ; 8D27
    BCS B16D_8D32               ; 8D2A
    STA SQ1_VOL,X               ; 8D2C
    JSR ApuWriteDelay           ; 8D2F
B16D_8D32:
    LDX SndCurChannel           ; 8D32
    RTS                         ; 8D35
B16D_8D36:
    LDA #$01                    ; 8D36
    BNE B16D_8D19               ; 8D38
B16D_8D3A:
    LDA SndAltDuty,X            ; 8D3A
    AND #$F0                    ; 8D3D
    ORA SndPtr                  ; 8D3F
    JMP B16D_8D27               ; 8D41
B16D_8D44:
    CMP #$FE                    ; 8D44
    BEQ B16D_8D56               ; 8D46
    BCS B16D_8DC9               ; 8D48
    INC SndVolEnvStep,X         ; 8D4A
    LDA SndVolEnvStep,X         ; 8D4D
    STA SndVolEnvLoopStep,X     ; 8D50
    JMP B16D_8CDF               ; 8D53
B16D_8D56:
    INY                         ; 8D56
    INC SndVolEnvLoopCount,X    ; 8D57
    LDA (SndPtr),Y              ; 8D5A
    CMP SndVolEnvLoopCount,X    ; 8D5C
    BNE B16D_8D72               ; 8D5F
    LDA #$00                    ; 8D61
    STA SndVolEnvLoopCount,X    ; 8D63
    STA SndVolEnvLoopStep,X     ; 8D66
    INC SndVolEnvStep,X         ; 8D69
    INC SndVolEnvStep,X         ; 8D6C
    JMP B16D_8CDF               ; 8D6F
B16D_8D72:
    LDA SndVolEnvLoopStep,X     ; 8D72
    STA SndVolEnvStep,X         ; 8D75
    JMP B16D_8CDF               ; 8D78
B16D_8D7B:
; data region $2DAD7B-$2DAD8E (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $8C81
    DEC SndVolEnvStep,X         ; 8D7B
    BMI B16D_8DC9               ; 8D7E
    DEC SndChanVolume,X         ; 8D80
    BMI B16D_8D8B               ; 8D83
    LDA SndChanVolume,X         ; 8D85
    JMP SetChannelVolume        ; 8D88
B16D_8D8B:
    INC SndChanVolume,X         ; 8D8B
    RTS                         ; 8D8E
B16D_8D8F:
    LDA SndChanFlags,X          ; 8D8F
    AND #$02                    ; 8D92
    BNE B16D_8DE0               ; 8D94
CheckNoteRelease:
; once the time left $0501,X falls below $05A1,X, sets the release bits in $0513,X
    LDA SndChanFlags,X          ; 8D96
    AND #$06                    ; 8D99
    CMP #$06                    ; 8D9B
    BEQ B16D_8DD3               ; 8D9D
    LDA SndNoteTimer,X          ; 8D9F
    CMP SndReleaseTime,X        ; 8DA2
    BCS B16D_8DD3               ; 8DA5
    LDA SndChanFlags,X          ; 8DA7
    ORA #$06                    ; 8DAA
    STA SndChanFlags,X          ; 8DAC
    LDA SndAltDuty,X            ; 8DAF
    AND #$0C                    ; 8DB2
    BNE B16D_8DD4               ; 8DB4
    JMP SetAltDutyFlagFromBit1  ; 8DB6
SetAltDutyFlagFromBit1:
; sets $0572,X bit 5 when bit 1 of $05B9,X is set
    LDA SndAltDuty,X            ; 8DB9
    AND #$02                    ; 8DBC
    BEQ B16D_8DC8               ; 8DBE
    LDA SndChanMode,X           ; 8DC0
    ORA #$20                    ; 8DC3
    STA SndChanMode,X           ; 8DC5
B16D_8DC8:
    RTS                         ; 8DC8
B16D_8DC9:
    LDA SndChanFlags,X          ; 8DC9
    ORA #$04                    ; 8DCC
    AND #$FD                    ; 8DCE
    STA SndChanFlags,X          ; 8DD0
B16D_8DD3:
    RTS                         ; 8DD3
B16D_8DD4:
    LSR A                       ; 8DD4
    LSR A                       ; 8DD5
    STA SndPtr                  ; 8DD6
    JSR SetAltDutyFlagFromBit1  ; 8DD8
    LDA SndPtr                  ; 8DDB
    JMP SetChannelVolume        ; 8DDD
B16D_8DE0:
    LDA SndEchoMode,X           ; 8DE0
    BMI B16D_8E0F               ; 8DE3
    STY SndPtr                  ; 8DE5
    LDA SndEchoMode,X           ; 8DE7
    AND #$0F                    ; 8DEA
    STA SndScratch              ; 8DEC
    LDA SndPeriodHistIndex,X    ; 8DEE
    SEC                         ; 8DF1
    SBC #$01                    ; 8DF2
    AND #$03                    ; 8DF4
    SEC                         ; 8DF6
    SBC SndScratch              ; 8DF7
    AND #$03                    ; 8DF9
    CPX #$01                    ; 8DFB
    BNE B16D_8E01               ; 8DFD
    ORA #$04                    ; 8DFF
B16D_8E01:
    TAY                         ; 8E01
    LDA SndPeriodHistLo,Y       ; 8E02
    STA SndPeriod               ; 8E05
    LDA SndPeriodHistHi,Y       ; 8E07
    STA SndPeriod+1             ; 8E0A
    JSR WriteChannelPeriodRegs  ; 8E0C
B16D_8E0F:
    LDA SndAltDuty,X            ; 8E0F
    AND #$0C                    ; 8E12
    BNE B16D_8DD3               ; 8E14
    LDA SndVolEnvelope,X        ; 8E16
    BMI B16D_8E40               ; 8E19
    LDA SndVolEnvStep,X         ; 8E1B
    BMI B16D_8E40               ; 8E1E
    DEC SndFadeTimer,X          ; 8E20
    BEQ B16D_8E28               ; 8E23
    JMP StepVolumeEnvelope      ; 8E25
B16D_8E28:
    INC SndVolumeDrop,X         ; 8E28
    LDA SndVolumeDrop,X         ; 8E2B
    CMP #$10                    ; 8E2E
    BCC B16D_8E37               ; 8E30
    LDA #$0F                    ; 8E32
    STA SndVolumeDrop,X         ; 8E34
B16D_8E37:
    LDA SndFadeRate,X           ; 8E37
    STA SndFadeTimer,X          ; 8E3A
    JMP StepVolumeEnvelope      ; 8E3D
B16D_8E40:
    DEC SndFadeTimer,X          ; 8E40
    BNE B16D_8DD3               ; 8E43
    LDA SndFadeRate,X           ; 8E45
    STA SndFadeTimer,X          ; 8E48
    DEC SndChanVolume,X         ; 8E4B
    BMI B16D_8E59               ; 8E4E
    LDA #$01                    ; 8E50
    CMP SndChanVolume,X         ; 8E52
    BEQ B16D_8E59               ; 8E55
    BCS B16D_8E5F               ; 8E57
B16D_8E59:
    LDA SndChanVolume,X         ; 8E59
    JMP RefreshChannelVolume    ; 8E5C
B16D_8E5F:
    INC SndChanVolume,X         ; 8E5F
    RTS                         ; 8E62
UpdatePitchEnvelope:
; pitch envelope $05B1,X (table $98CB) at step $05B3,X, scaled by $05AF,X (ScalePitchStep), added to or subtracted from the period $0591/$0594,X
    LDA SndPitchEnvelope,X      ; 8E63
    ASL A                       ; 8E66
    TAY                         ; 8E67
    LDA B16D_98CB,Y             ; 8E68
    STA SndPtr                  ; 8E6B
    INY                         ; 8E6D
    LDA B16D_98CB,Y             ; 8E6E
    STA SndPtr+1                ; 8E71
    LDA SndPitchEnvStep,X       ; 8E73
    TAY                         ; 8E76
    LDA (SndPtr),Y              ; 8E77
    CMP #$FB                    ; 8E79
    BCS B16D_8EEF               ; 8E7B
    CMP #$10                    ; 8E7D
    BCC B16D_8E88               ; 8E7F
    LSR A                       ; 8E81
    LSR A                       ; 8E82
    LSR A                       ; 8E83
    LSR A                       ; 8E84
    STA SndPitchEnvDelay,X      ; 8E85
B16D_8E88:
    INC SndPitchEnvStep,X       ; 8E88
    LDA (SndPtr),Y              ; 8E8B
    AND #$0F                    ; 8E8D
    STA SndPtr                  ; 8E8F
    CMP #$08                    ; 8E91
    BCS B16D_8E9C               ; 8E93
    JSR ScalePitchStep          ; 8E95
    JSR AddPitchStep            ; 8E98
    RTS                         ; 8E9B
B16D_8E9C:
    LDA #$10                    ; 8E9C
    SEC                         ; 8E9E
    SBC SndPtr                  ; 8E9F
    STA SndPtr                  ; 8EA1
    JSR ScalePitchStep          ; 8EA3
    JSR SubtractPitchStep       ; 8EA6
    RTS                         ; 8EA9
ScalePitchStep:
; $F2 = $F2 times $05AF,X
    LDA SndPitchEnvScale,X      ; 8EAA
    TAX                         ; 8EAD
    LDA SndPtr                  ; 8EAE
B16D_8EB0:
    DEX                         ; 8EB0
    BEQ B16D_8EB9               ; 8EB1
    CLC                         ; 8EB3
    ADC SndPtr                  ; 8EB4
    JMP B16D_8EB0               ; 8EB6
B16D_8EB9:
    LDX SndCurChannel           ; 8EB9
    STA SndPtr                  ; 8EBC
    RTS                         ; 8EBE
AddPitchStep:
; $FC/$FD = period $0591/$0594,X + A
    CLC                         ; 8EBF
    ADC SndNotePeriodLo,X       ; 8EC0
    STA SndPeriod               ; 8EC3
    BCC B16D_8ECF               ; 8EC5
    LDA SndNotePeriodHi,X       ; 8EC7
    STA SndPeriod+1             ; 8ECA
    INC SndPeriod+1             ; 8ECC
    RTS                         ; 8ECE
B16D_8ECF:
    LDA SndNotePeriodHi,X       ; 8ECF
    STA SndPeriod+1             ; 8ED2
    RTS                         ; 8ED4
SubtractPitchStep:
; $FC/$FD = period $0591/$0594,X - $F2
    LDA SndNotePeriodLo,X       ; 8ED5
    SEC                         ; 8ED8
    SBC SndPtr                  ; 8ED9
    BCS B16D_8EE7               ; 8EDB
    STA SndPeriod               ; 8EDD
    LDA SndNotePeriodHi,X       ; 8EDF
    STA SndPeriod+1             ; 8EE2
    DEC SndPeriod+1             ; 8EE4
    RTS                         ; 8EE6
B16D_8EE7:
    STA SndPeriod               ; 8EE7
    LDA SndNotePeriodHi,X       ; 8EE9
    STA SndPeriod+1             ; 8EEC
    RTS                         ; 8EEE
B16D_8EEF:
    CMP #$FE                    ; 8EEF
    BEQ B16D_8F01               ; 8EF1
    BCS B16D_8F26               ; 8EF3
    INC SndPitchEnvStep,X       ; 8EF5
    LDA SndPitchEnvStep,X       ; 8EF8
    STA SndPitchEnvLoopStep,X   ; 8EFB
    JMP UpdatePitchEnvelope     ; 8EFE
B16D_8F01:
    INY                         ; 8F01
    INC SndPitchEnvLoopCount,X  ; 8F02
    LDA (SndPtr),Y              ; 8F05
    CMP SndPitchEnvLoopCount,X  ; 8F07
    BNE B16D_8F1D               ; 8F0A
    LDA #$00                    ; 8F0C
    STA SndPitchEnvLoopCount,X  ; 8F0E
    STA SndPitchEnvLoopStep,X   ; 8F11
    INC SndPitchEnvStep,X       ; 8F14
    INC SndPitchEnvStep,X       ; 8F17
    JMP UpdatePitchEnvelope     ; 8F1A
B16D_8F1D:
    LDA SndPitchEnvLoopStep,X   ; 8F1D
    STA SndPitchEnvStep,X       ; 8F20
    JMP UpdatePitchEnvelope     ; 8F23
B16D_8F26:
    LDA #$FF                    ; 8F26
    STA SndPitchEnvDelay,X      ; 8F28
    RTS                         ; 8F2B
ReadChannelCommands:
; channel flags $0513,X bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0; data at ($F0),Y
    LSR A                       ; 8F2C
    BCC ParseCommandsFormat0    ; 8F2D
    JMP ParseCommandsFormat1    ; 8F2F
ParseCommandsFormat0:
; channel data with $0513 bit 0 clear: $C0-$FF commands through the pointer table at $9867, other bytes are notes (StartChannelNote)
    LDA SndCurChannel           ; 8F32
    CMP #$03                    ; 8F35
    BEQ B16D_8F5F               ; 8F37
    LDA (SndStreamPtr),Y        ; 8F39
    AND #$F0                    ; 8F3B
    CMP #$C0                    ; 8F3D
    BCS B16D_8F44               ; 8F3F
    JMP StartChannelNote        ; 8F41
B16D_8F44:
    AND #$30                    ; 8F44
    LSR A                       ; 8F46
    LSR A                       ; 8F47
    LSR A                       ; 8F48
    TAX                         ; 8F49
    LDA B16D_9867,X             ; 8F4A
    STA SndPtr                  ; 8F4D
    INX                         ; 8F4F
    LDA B16D_9867,X             ; 8F50
    STA SndPtr+1                ; 8F53
    LDX SndCurChannel           ; 8F55
    LDA (SndStreamPtr),Y        ; 8F58
    AND #$0F                    ; 8F5A
    JMP (SndPtr)                ; 8F5C
B16D_8F5F:
    LDA (SndStreamPtr),Y        ; 8F5F
    AND #$F0                    ; 8F61
    CMP #$F0                    ; 8F63
    BNE B16D_8F75               ; 8F65
    LDA (SndStreamPtr),Y        ; 8F67
    AND #$0F                    ; 8F69
    CMP #$0B                    ; 8F6B
    BCS B16D_8F72               ; 8F6D
    JMP SetNoteLengthFromStream ; 8F6F
B16D_8F72:
    JMP RunChannelFlowCommand   ; 8F72
B16D_8F75:
    CMP #$E0                    ; 8F75
    BEQ B16D_8FBB               ; 8F77
    CMP #$D0                    ; 8F79
    BEQ B16D_8F80               ; 8F7B
    JMP SetNoteLengthFromStream ; 8F7D
B16D_8F80:
    LDA (SndStreamPtr),Y        ; 8F80
    AND #$0F                    ; 8F82
    STA SndChanTempo,X          ; 8F84
    LDA SndChanFlags,X          ; 8F87
    AND #$7F                    ; 8F8A
    STA SndChanFlags,X          ; 8F8C
    INY                         ; 8F8F
    JMP B16D_8F5F               ; 8F90
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; 8F93
    LSR A                       ; 8F95
    LSR A                       ; 8F96
    LSR A                       ; 8F97
    LSR A                       ; 8F98
    CMP #$0F                    ; 8F99
    BNE B16D_8FA3               ; 8F9B
    LDA #$0F                    ; 8F9D
    STA SND_CHN                 ; 8F9F
    RTS                         ; 8FA2
B16D_8FA3:
    CMP #$0C                    ; 8FA3
    BNE B16D_8FA8               ; 8FA5
    RTS                         ; 8FA7
B16D_8FA8:
    TAX                         ; 8FA8
    LDA SndChanFlags+3          ; 8FA9
    BMI B16D_8FE6               ; 8FAC
    LDA B16D_9841,X             ; 8FAE
    LDX SndCurChannel           ; 8FB1
    CMP #$37                    ; 8FB4
    BCS PlayDmcSample           ; 8FB6
    JMP PlayDrumSound           ; 8FB8
B16D_8FBB:
    LDA SndChanFlags,X          ; 8FBB
    ORA #$80                    ; 8FBE
    STA SndChanFlags,X          ; 8FC0
    LDA (SndStreamPtr),Y        ; 8FC3
    AND #$0F                    ; 8FC5
    CMP #$04                    ; 8FC7
    BNE B16D_8FD4               ; 8FC9
    LDA #$03                    ; 8FCB
    STA SndDrumKitOffset        ; 8FCD
B16D_8FD0:
    INY                         ; 8FD0
    JMP B16D_8F5F               ; 8FD1
B16D_8FD4:
    CMP #$03                    ; 8FD4
    BNE B16D_8FDD               ; 8FD6
    LDA #$0F                    ; 8FD8
    STA SndDrumKitOffset        ; 8FDA
B16D_8FDD:
    BNE B16D_8FD0               ; 8FDD
    LDA #$1B                    ; 8FDF
    STA SndDrumKitOffset        ; 8FE1
    BNE B16D_8FD0               ; 8FE4
B16D_8FE6:
    TXA                         ; 8FE6
    CLC                         ; 8FE7
    ADC SndDrumKitOffset        ; 8FE8
    BNE B16D_8FF6               ; 8FEB
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 8FED
    SBC #$35                    ; 8FEE
    STA SndCurSound             ; 8FF0
    LDA SndCurSound             ; 8FF3
B16D_8FF6:
    ASL A                       ; 8FF6
    ASL A                       ; 8FF7
    TAX                         ; 8FF8
    LDA #$0F                    ; 8FF9
    STA SND_CHN                 ; 8FFB
    LDA B16D_9A95,X             ; 8FFE
; data region $2DB001-$2DB002 (code): code reachable from executed code but not decoded: LDA fall-through at $8FFE, reached by BCC fall-through at $8AD0
    STA DMC_FREQ                ; 9001
; data region $2DB004-$2DB01D (code): code reachable from executed code but not decoded: STA fall-through at $9001, reached by BCC fall-through at $8AD0
    LDA B16D_9A96,X             ; 9004
    STA DMC_RAW                 ; 9007
    LDA B16D_9A97,X             ; 900A
    STA DMC_START               ; 900D
    LDA B16D_9A98,X             ; 9010
    STA DMC_LEN                 ; 9013
    LDA #$1F                    ; 9016
    STA SND_CHN                 ; 9018
    LDX #$03                    ; 901B
    RTS                         ; 901D
ParseCommandsFormat1:
; channel data with $0513 bit 0 set: $F0-$FA notes, $FB-$FF flow commands (RunChannelFlowCommand), high nibble 0 sets length/duty/sweep
    LDA (SndStreamPtr),Y        ; 901E
    CMP #$E6                    ; 9020
    BCS B16D_9027               ; 9022
    JMP B16D_903C               ; 9024
B16D_9027:
    CMP #$F0                    ; 9027
    BCC B16D_9038               ; 9029
    AND #$0F                    ; 902B
    CMP #$0B                    ; 902D
    BCC B16D_9034               ; 902F
    JMP RunChannelFlowCommand   ; 9031
B16D_9034:
    LDA (SndStreamPtr),Y        ; 9034
    BNE B16D_903C               ; 9036
B16D_9038:
    CPX #$05                    ; 9038
    BEQ B16D_903C               ; 903A
B16D_903C:
    AND #$F0                    ; 903C
    CMP #$00                    ; 903E
    BNE B16D_90B5               ; 9040
    LDA (SndStreamPtr),Y        ; 9042
    AND #$0F                    ; 9044
    BNE B16D_904B               ; 9046
    JMP B16D_90B5               ; 9048
B16D_904B:
    STA SndChanTempo,X          ; 904B
    LDA SndChanFlags,X          ; 904E
    AND #$F9                    ; 9051
    STA SndChanFlags,X          ; 9053
    INY                         ; 9056
    LDA (SndStreamPtr),Y        ; 9057
    CPX #$02                    ; 9059
    BEQ B16D_90A3               ; 905B
    CPX #$05                    ; 905D
    BNE B16D_9069               ; 905F
    LDA #$30                    ; 9061
    STA SndChanDuty,X           ; 9063
    JMP B16D_90AD               ; 9066
B16D_9069:
    STA SndChanDuty,X           ; 9069
    INY                         ; 906C
    LDA (SndStreamPtr),Y        ; 906D
    CMP #$88                    ; 906F
    BEQ B16D_9096               ; 9071
    LDA SndChanFlags,X          ; 9073
    ORA #$80                    ; 9076
    STA SndChanFlags,X          ; 9078
    LDA (SndStreamPtr),Y        ; 907B
B16D_907D:
    CPX #$04                    ; 907D
    BNE B16D_9084               ; 907F
    STA SndSweepCh4             ; 9081
B16D_9084:
    JSR GetChannelRegOffset     ; 9084
    BCS B16D_908F               ; 9087
    STA SQ1_SWEEP,X             ; 9089
    JSR ApuWriteDelay           ; 908C
B16D_908F:
    LDX SndCurChannel           ; 908F
    INY                         ; 9092
B16D_9093:
    JMP ParseCommandsFormat1    ; 9093
B16D_9096:
    LDA SndChanFlags,X          ; 9096
    AND #$7F                    ; 9099
    STA SndChanFlags,X          ; 909B
    LDA #$7F                    ; 909E
    JMP B16D_907D               ; 90A0
B16D_90A3:
    STA TRI_LINEAR              ; 90A3
    JSR ApuWriteDelay           ; 90A6
    INY                         ; 90A9
    JMP ParseCommandsFormat1    ; 90AA
B16D_90AD:
    CMP #$00                    ; 90AD
    BNE B16D_9093               ; 90AF
    INY                         ; 90B1
    JMP ParseCommandsFormat1    ; 90B2
B16D_90B5:
    CPX #$05                    ; 90B5
    BNE B16D_90C0               ; 90B7
    LDA (SndStreamPtr),Y        ; 90B9
    CMP #$10                    ; 90BB
    BNE B16D_90C0               ; 90BD
    INY                         ; 90BF
B16D_90C0:
    LDA SndChanTempo,X          ; 90C0
    STA SndNoteTimer,X          ; 90C3
    LDA (SndStreamPtr),Y        ; 90C6
    CPX #$02                    ; 90C8
    BEQ B16D_90EF               ; 90CA
    LSR A                       ; 90CC
    LSR A                       ; 90CD
    LSR A                       ; 90CE
    LSR A                       ; 90CF
    STA SndNoteLevel,X          ; 90D0
    CPX #$05                    ; 90D3
    BEQ B16D_90E1               ; 90D5
    LDA SndChanDuty,X           ; 90D7
    AND #$10                    ; 90DA
    BEQ B16D_910B               ; 90DC
    LDA SndNoteLevel,X          ; 90DE
B16D_90E1:
    ORA SndChanDuty,X           ; 90E1
B16D_90E4:
    JSR GetChannelRegOffset     ; 90E4
    BCS B16D_90EF               ; 90E7
    STA SQ1_VOL,X               ; 90E9
    JSR ApuWriteDelay           ; 90EC
B16D_90EF:
    LDX SndCurChannel           ; 90EF
    LDA (SndStreamPtr),Y        ; 90F2
    AND #$0F                    ; 90F4
    CPX #$05                    ; 90F6
    BEQ B16D_9103               ; 90F8
    STA SndPeriod+1             ; 90FA
    LDA (SndStreamPtr),Y        ; 90FC
    BEQ B16D_9103               ; 90FE
    INY                         ; 9100
    LDA (SndStreamPtr),Y        ; 9101
B16D_9103:
    STA SndPeriod               ; 9103
    JSR WriteChannelPeriod      ; 9105
    JMP SaveChannelStreamPos    ; 9108
B16D_910B:
    LDA SndChanDuty,X           ; 910B
    JMP B16D_90E4               ; 910E
StartTriangleNote:
; triangle (channel 2) note: linear counter from $0563 and the command's low nibble
    LDA (SndStreamPtr),Y        ; 9111
    AND #$0F                    ; 9113
    TAX                         ; 9115
    INX                         ; 9116
    LDA #$00                    ; 9117
    STA SndTriangleTick         ; 9119
    LDA SndNoteLevel+2          ; 911C
    STA SndPtr                  ; 911F
    BEQ B16D_913A               ; 9121
    CMP #$80                    ; 9123
    BCS B16D_9151               ; 9125
    INC SndPtr                  ; 9127
    LDA SndPtr                  ; 9129
B16D_912B:
    DEX                         ; 912B
    BEQ B16D_9136               ; 912C
    CLC                         ; 912E
    ADC SndPtr                  ; 912F
    BCS B16D_913A               ; 9131
    JMP B16D_912B               ; 9133
B16D_9136:
    CMP #$80                    ; 9136
    BCC B16D_913C               ; 9138
B16D_913A:
    LDA #$90                    ; 913A
B16D_913C:
    STA TRI_LINEAR              ; 913C
    JSR ApuWriteDelay           ; 913F
    STA SndTriLinear            ; 9142
    LDX SndCurChannel           ; 9145
    LDA SndChanMode,X           ; 9148
    BPL B16D_914E               ; 914B
    RTS                         ; 914D
B16D_914E:
    JMP SetNotePeriod           ; 914E
B16D_9151:
    SEC                         ; 9151
    SBC #$80                    ; 9152
    JMP B16D_913C               ; 9154
B16D_9157:
    LDA #$01                    ; 9157
    STA SndVolEnvDelay,X        ; 9159
    LDA SndNoteLevel,X          ; 915C
    JSR SetChannelVolume        ; 915F
    LDA SndVolEnvelope,X        ; 9162
    AND #$0F                    ; 9165
    STA SndVolEnvStep,X         ; 9167
    LDA SndChanFlags,X          ; 916A
    AND #$BB                    ; 916D
    ORA #$02                    ; 916F
    STA SndChanFlags,X          ; 9171
    LDA SndChanMode,X           ; 9174
    AND #$DF                    ; 9177
    STA SndChanMode,X           ; 9179
    JMP SetNotePeriod           ; 917C
SetAltDutyFlagFromBit0:
; $0572,X bit 5 = bit 0 of $05B9,X
    LDA SndChanMode,X           ; 917F
    AND #$DF                    ; 9182
    STA SndChanMode,X           ; 9184
    LDA SndAltDuty,X            ; 9187
    LSR A                       ; 918A
    BCC B16D_9195               ; 918B
    LDA SndChanMode,X           ; 918D
    ORA #$20                    ; 9190
    STA SndChanMode,X           ; 9192
B16D_9195:
    RTS                         ; 9195
B16D_9196:
    AND #$7F                    ; 9196
    STA SndScratch              ; 9198
    TXA                         ; 919A
    SEC                         ; 919B
    SBC SndScratch              ; 919C
    BCS B16D_9208               ; 919E
    SEC                         ; 91A0
    SBC #$E8                    ; 91A1
    TAX                         ; 91A3
    LDA B16D_986F,X             ; 91A4
    STA SndPeriod               ; 91A7
    INX                         ; 91A9
    LDA B16D_986F,X             ; 91AA
    STA SndPeriod+1             ; 91AD
    JMP B16D_9214               ; 91AF
StartChannelNote:
; note command: length (SetNoteLengthFromStream), envelopes reset, then SetNotePeriod; channel 2 goes to StartTriangleNote
    JSR SetNoteLengthFromStream ; 91B2
    CPX #$02                    ; 91B5
    BNE B16D_91BC               ; 91B7
    JMP StartTriangleNote       ; 91B9
B16D_91BC:
    JSR SetAltDutyFlagFromBit0  ; 91BC
    LDA SndVolEnvelope,X        ; 91BF
    BMI B16D_9157               ; 91C2
    LDA #$00                    ; 91C4
    STA SndVolumeDrop,X         ; 91C6
    STA SndVolEnvStep,X         ; 91C9
    STA SndVolEnvLoopStep,X     ; 91CC
    STA SndVolEnvLoopCount,X    ; 91CF
    STA SndVolEnvDelay,X        ; 91D2
    INC SndVolEnvDelay,X        ; 91D5
    STY SndScratch              ; 91D8
    JSR StepVolumeEnvelope      ; 91DA
    LDY SndScratch              ; 91DD
    LDA SndChanFlags,X          ; 91DF
    AND #$B9                    ; 91E2
    STA SndChanFlags,X          ; 91E4
    LDA SndChanMode,X           ; 91E7
    AND #$DF                    ; 91EA
    STA SndChanMode,X           ; 91EC
SetNotePeriod:
; period from the note table (high nibble of the command, transposed by $058E,X) to $0591/$0594,X and the APU
    LDA (SndStreamPtr),Y        ; 91EF
    AND #$F0                    ; 91F1
    LSR A                       ; 91F3
    LSR A                       ; 91F4
    LSR A                       ; 91F5
    TAX                         ; 91F6
    TYA                         ; 91F7
    PHA                         ; 91F8
    LDY SndCurChannel           ; 91F9
    LDA SndTranspose,Y          ; 91FC
    BEQ B16D_9209               ; 91FF
    BMI B16D_9196               ; 9201
    TXA                         ; 9203
    CLC                         ; 9204
    ADC SndTranspose,Y          ; 9205
B16D_9208:
    TAX                         ; 9208
B16D_9209:
    LDA B16D_9887,X             ; 9209
    STA SndPeriod               ; 920C
    INX                         ; 920E
    LDA B16D_9887,X             ; 920F
    STA SndPeriod+1             ; 9212
B16D_9214:
    PLA                         ; 9214
    TAY                         ; 9215
    LDX SndCurChannel           ; 9216
    LDA SndOctave,X             ; 9219
    TAX                         ; 921C
B16D_921D:
    CPX #$05                    ; 921D
    BEQ B16D_9228               ; 921F
    LSR SndPeriod+1             ; 9221
    ROR SndPeriod               ; 9223
    INX                         ; 9225
    BNE B16D_921D               ; 9226
B16D_9228:
    LDX SndCurChannel           ; 9228
    LDA SndPeriod               ; 922B
    STA SndNotePeriodLo,X       ; 922D
    LDA SndPeriod+1             ; 9230
    STA SndNotePeriodHi,X       ; 9232
    CPX #$02                    ; 9235
    BEQ B16D_9254               ; 9237
    LDA SndEchoMode,X           ; 9239
    BMI B16D_9241               ; 923C
    JSR StorePeriodHistory      ; 923E
B16D_9241:
    LDA SndChanMode,X           ; 9241
    AND #$10                    ; 9244
    BEQ B16D_9254               ; 9246
    LDA SndPitchEnvDelaySet,X   ; 9248
    BNE B16D_9254               ; 924B
    TYA                         ; 924D
    PHA                         ; 924E
    JSR UpdatePitchEnvelope     ; 924F
    PLA                         ; 9252
    TAY                         ; 9253
B16D_9254:
    JSR WriteChannelPeriod      ; 9254
    JMP SaveChannelStreamPos    ; 9257
WriteChannelPeriod:
; period $FC/$FD plus ApplyPeriodOffset to the channel's SQ1_LO/SQ1_HI+X; skips the high byte when unchanged ($0555,X)
    CPX #$05                    ; 925A
    BEQ WriteChannelPeriodRegs  ; 925C
    JSR ApplyPeriodOffset       ; 925E
    CPX #$02                    ; 9261
    BEQ WriteChannelPeriodRegs  ; 9263
    LDA SndChanMode,X           ; 9265
    AND #$10                    ; 9268
    BEQ B16D_9274               ; 926A
    LDA SndPitchEnvDelay,X      ; 926C
    CMP #$FF                    ; 926F
    BNE B16D_9274               ; 9271
    RTS                         ; 9273
B16D_9274:
    LDA SndPeriod+1             ; 9274
    CMP SndPeriodHiLast,X       ; 9276
    BNE B16D_928D               ; 9279
    LDA SndChanFlags,X          ; 927B
    AND #$81                    ; 927E
    CMP #$81                    ; 9280
    BEQ WriteChannelPeriodRegs  ; 9282
    LDA SndChanDuty,X           ; 9284
    AND #$10                    ; 9287
    BNE B16D_929D               ; 9289
WriteChannelPeriodRegs:
; the second half of WriteChannelPeriod without the offset and the unchanged-high-byte test: $FD to $0555,X and SQ1_HI+X, $FC to SQ1_LO+X
    LDA SndPeriod+1             ; 928B
B16D_928D:
    STA SndPeriodHiLast,X       ; 928D
    ORA #$08                    ; 9290
    JSR GetChannelRegOffset     ; 9292
    BCS B16D_929D               ; 9295
    STA SQ1_HI,X                ; 9297
    JSR ApuWriteDelay           ; 929A
B16D_929D:
    LDA SndPeriod               ; 929D
    LDX SndCurChannel           ; 929F
    CPX #$02                    ; 92A2
    BCS B16D_92A9               ; 92A4
    STA SndPeriodLoLast,X       ; 92A6
B16D_92A9:
    JSR GetChannelRegOffset     ; 92A9
    BCS B16D_92B4               ; 92AC
    STA SQ1_LO,X                ; 92AE
    JSR ApuWriteDelay           ; 92B1
B16D_92B4:
    LDX SndCurChannel           ; 92B4
    RTS                         ; 92B7
StorePeriodHistory:
; $FC/$FD into a 4-entry ring at $05C1/$05C9 (index $05BD,X; channel 1 uses the second half)
    STY SndPtr                  ; 92B8
    LDA SndPeriodHistIndex,X    ; 92BA
    CPX #$01                    ; 92BD
    BNE B16D_92C3               ; 92BF
    ORA #$04                    ; 92C1
B16D_92C3:
    TAY                         ; 92C3
    LDA SndPeriod+1             ; 92C4
    STA SndPeriodHistHi,Y       ; 92C6
    LDA SndPeriod               ; 92C9
    STA SndPeriodHistLo,Y       ; 92CB
    LDA SndEchoMode,X           ; 92CE
    AND #$40                    ; 92D1
    BEQ B16D_92F0               ; 92D3
    LDA SndEchoMode,X           ; 92D5
    AND #$BF                    ; 92D8
    STA SndEchoMode,X           ; 92DA
    LDA #$03                    ; 92DD
    STA SndScratch              ; 92DF
B16D_92E1:
    INY                         ; 92E1
    LDA SndPeriod+1             ; 92E2
    STA SndPeriodHistHi,Y       ; 92E4
    LDA SndPeriod               ; 92E7
    STA SndPeriodHistLo,Y       ; 92E9
    DEC SndScratch              ; 92EC
    BNE B16D_92E1               ; 92EE
B16D_92F0:
    LDY SndPtr                  ; 92F0
    INC SndPeriodHistIndex,X    ; 92F2
    LDA SndPeriodHistIndex,X    ; 92F5
    AND #$03                    ; 92F8
    STA SndPeriodHistIndex,X    ; 92FA
    RTS                         ; 92FD
ApplyPeriodOffset:
; adds the channel's signed offset $0586,X to the period $FC/$FD
    LDA SndPeriodOffset,X       ; 92FE
    STA SndPtr                  ; 9301
    BEQ B16D_9316               ; 9303
    BPL B16D_9317               ; 9305
    AND #$7F                    ; 9307
    STA SndPtr                  ; 9309
    LDA SndPeriod               ; 930B
    CLC                         ; 930D
    ADC SndPtr                  ; 930E
    STA SndPeriod               ; 9310
    BCC B16D_9316               ; 9312
    INC SndPeriod+1             ; 9314
B16D_9316:
    RTS                         ; 9316
B16D_9317:
    LDA SndPeriod               ; 9317
    SEC                         ; 9319
    SBC SndPtr                  ; 931A
    STA SndPeriod               ; 931C
    BCS B16D_9322               ; 931E
    DEC SndPeriod+1             ; 9320
B16D_9322:
    RTS                         ; 9322
B16D_9323:
    JSR SaveChannelStreamPos    ; 9323
    DEY                         ; 9326
    JMP PlayDrumNote            ; 9327
SetNoteLengthFromStream:
; low nibble of the stream byte times $050D,X -> note length $0501,X
    LDA (SndStreamPtr),Y        ; 932A
    AND #$0F                    ; 932C
SetNoteLength:
; note length $0501,X = A times the channel tempo $050D,X; sets the release point $05A1,X
    STA SndPtr                  ; 932E
    BEQ B16D_933F               ; 9330
    LDA SndChanTempo,X          ; 9332
B16D_9335:
    CLC                         ; 9335
    ADC SndChanTempo,X          ; 9336
    DEC SndPtr                  ; 9339
    BNE B16D_9335               ; 933B
    BEQ B16D_9342               ; 933D
B16D_933F:
    LDA SndChanTempo,X          ; 933F
B16D_9342:
    STA SndNoteTimer,X          ; 9342
    CPX #$02                    ; 9345
    BCS B16D_9364               ; 9347
    LDA SndChanMode,X           ; 9349
    AND #$10                    ; 934C
    BEQ B16D_9364               ; 934E
    LDA SndPitchEnvDelaySet,X   ; 9350
    STA SndPitchEnvDelay,X      ; 9353
    INC SndPitchEnvDelay,X      ; 9356
    LDA #$00                    ; 9359
    STA SndPitchEnvStep,X       ; 935B
    STA SndPitchEnvLoopCount,X  ; 935E
    STA SndPitchEnvLoopStep,X   ; 9361
B16D_9364:
    CPX #$02                    ; 9364
    BEQ B16D_937A               ; 9366
    CPX #$03                    ; 9368
    BEQ B16D_9323               ; 936A
    LDA SndReleaseFraction,X    ; 936C
    JSR ScaleNoteLength         ; 936F
    STA SndReleaseTime,X        ; 9372
    LDA #$01                    ; 9375
    STA SndFadeTimer,X          ; 9377
B16D_937A:
    RTS                         ; 937A
ScaleNoteLength:
; length $0501,X times the low nibble of A, divided by 16
    AND #$0F                    ; 937B
    STA SndPtr                  ; 937D
    LDA #$00                    ; 937F
    STA SndScratch              ; 9381
    STA SndScratch+1            ; 9383
B16D_9385:
    DEC SndPtr                  ; 9385
    BMI B16D_9397               ; 9387
    CLC                         ; 9389
    LDA SndNoteTimer,X          ; 938A
    ADC SndScratch              ; 938D
    STA SndScratch              ; 938F
    BCC B16D_9385               ; 9391
    INC SndScratch+1            ; 9393
    BNE B16D_9385               ; 9395
B16D_9397:
    ASL A                       ; 9397
    ROL SndScratch+1            ; 9398
    ASL A                       ; 939A
    ROL SndScratch+1            ; 939B
    ASL A                       ; 939D
    ROL SndScratch+1            ; 939E
    ASL A                       ; 93A0
    ROL SndScratch+1            ; 93A1
    LDA SndScratch+1            ; 93A3
    RTS                         ; 93A5
GetChannelRegOffset:
; X = channel -> APU register offset from a table; carry set for channel 0 while $050B is busy
    PHA                         ; 93A6
    CPX #$00                    ; 93A7
    BEQ B16D_93B2               ; 93A9
B16D_93AB:
    CLC                         ; 93AB
B16D_93AC:
    LDA B16D_984D,X             ; 93AC
    TAX                         ; 93AF
    PLA                         ; 93B0
    RTS                         ; 93B1
B16D_93B2:
    LDA SndChanSound+4          ; 93B2
    BEQ B16D_93AB               ; 93B5
    SEC                         ; 93B7
    BNE B16D_93AC               ; 93B8
B16D_93BA:
    JSR SetNoteLength           ; 93BA
    LDA #$00                    ; 93BD
    CPX #$02                    ; 93BF
    BNE B16D_93C9               ; 93C1
    JSR SilenceTriangle         ; 93C3
    JMP B16D_93D6               ; 93C6
B16D_93C9:
    LDA #$30                    ; 93C9
    JSR GetChannelRegOffset     ; 93CB
    BCS B16D_93D6               ; 93CE
    STA SQ1_VOL,X               ; 93D0
    JSR ApuWriteDelay           ; 93D3
B16D_93D6:
    LDX SndCurChannel           ; 93D6
    LDA SndChanFlags,X          ; 93D9
    ORA #$40                    ; 93DC
    STA SndChanFlags,X          ; 93DE
    JMP SaveChannelStreamPos    ; 93E1
B16D_93E4:
    STA SndChanTempo,X          ; 93E4
    INY                         ; 93E7
    LDA (SndStreamPtr),Y        ; 93E8
    CPX #$02                    ; 93EA
    BEQ B16D_9443               ; 93EC
    AND #$F0                    ; 93EE
    STA SndChanDuty,X           ; 93F0
    LDA (SndStreamPtr),Y        ; 93F3
    AND #$0F                    ; 93F5
    STA SndNoteLevel,X          ; 93F7
    INY                         ; 93FA
    LDA (SndStreamPtr),Y        ; 93FB
    AND #$40                    ; 93FD
    BNE B16D_9406               ; 93FF
    LDA (SndStreamPtr),Y        ; 9401
    JMP B16D_9412               ; 9403
B16D_9406:
    LDA SndChanMode,X           ; 9406
    ORA #$80                    ; 9409
    STA SndChanMode,X           ; 940B
    LDA (SndStreamPtr),Y        ; 940E
    AND #$BF                    ; 9410
B16D_9412:
    STA SndVolEnvelope,X        ; 9412
    BPL B16D_941B               ; 9415
    LDA #$00                    ; 9417
    BEQ B16D_941E               ; 9419
B16D_941B:
    LDA SndNoteLevel,X          ; 941B
B16D_941E:
    STA SndVolumeLimit,X        ; 941E
    INY                         ; 9421
B16D_9422:
    LDA (SndStreamPtr),Y        ; 9422
    AND #$0F                    ; 9424
    STA SndReleaseFraction,X    ; 9426
    LDA (SndStreamPtr),Y        ; 9429
    LSR A                       ; 942B
    LSR A                       ; 942C
    LSR A                       ; 942D
    LSR A                       ; 942E
    STA SndFadeRate,X           ; 942F
    LDA SndFadeRate,X           ; 9432
    BNE B16D_943C               ; 9435
    LDA #$01                    ; 9437
    STA SndFadeRate,X           ; 9439
B16D_943C:
    STA SndFadeTimer,X          ; 943C
    INY                         ; 943F
    JMP ParseCommandsFormat0    ; 9440
B16D_9443:
    STA SndNoteLevel+2          ; 9443
    INY                         ; 9446
    JMP ParseCommandsFormat0    ; 9447
B16D_944A:
    STA SndPtr                  ; 944A
    LDA SndChanMode,X           ; 944C
    AND #$7F                    ; 944F
    STA SndChanMode,X           ; 9451
    LDA SndPtr                  ; 9454
    CMP #$06                    ; 9456
    BCS B16D_9461               ; 9458
    STA SndOctave,X             ; 945A
    INY                         ; 945D
    JMP ParseCommandsFormat0    ; 945E
B16D_9461:
    AND #$0F                    ; 9461
    SEC                         ; 9463
    SBC #$06                    ; 9464
    ASL A                       ; 9466
    TAX                         ; 9467
    LDA B16D_9479,X             ; 9468
    STA SndPtr                  ; 946B
    INX                         ; 946D
    LDA B16D_9479,X             ; 946E
    STA SndPtr+1                ; 9471
    LDX SndCurChannel           ; 9473
    JMP (SndPtr)                ; 9476
B16D_9479:
; data region $2DB479-$2DB48C (table): sound command jump table: 10 words, index (command & $0F) - 6 for $E6-$EF (code at $9461)
    .addr B16D_948D             ; 9479
    .addr B16D_94A4             ; 947B
    .addr B16D_94B6             ; 947D
    .addr B16D_94BA             ; 947F
    .addr B16D_94EC             ; 9481
    .addr B16D_94FF             ; 9483
    .addr B16D_954F             ; 9485
    .addr B16D_957F             ; 9487
    .addr B16D_958C             ; 9489
    .addr B16D_957F             ; 948B
B16D_948D:
; data region $2DB48D-$2DB4B9 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $9461
    INY                         ; 948D
    LDA (SndStreamPtr),Y        ; 948E
    STA SndChanTempo,X          ; 9490
    LDA SndChanMode,X           ; 9493
    BPL B16D_94A0               ; 9496
    LDA SndChanTempo,X          ; 9498
    AND #$0F                    ; 949B
    STA SndChanTempo,X          ; 949D
B16D_94A0:
    INY                         ; 94A0
    JMP ParseCommandsFormat0    ; 94A1
B16D_94A4:
    INY                         ; 94A4
    LDA (SndStreamPtr),Y        ; 94A5
    STA SndVolEnvelope,X        ; 94A7
    LDA SndChanMode,X           ; 94AA
    AND #$7F                    ; 94AD
    STA SndChanMode,X           ; 94AF
    INY                         ; 94B2
    JMP ParseCommandsFormat0    ; 94B3
B16D_94B6:
    INY                         ; 94B6
    JMP B16D_9422               ; 94B7
B16D_94BA:
    INY                         ; 94BA
    LDA (SndStreamPtr),Y        ; 94BB
    BEQ B16D_94D4               ; 94BD
    AND #$0F                    ; 94BF
    BEQ B16D_94E4               ; 94C1
    LDA (SndStreamPtr),Y        ; 94C3
    STA SndAltDuty,X            ; 94C5
    LDA SndChanMode,X           ; 94C8
    ORA #$20                    ; 94CB
    STA SndChanMode,X           ; 94CD
B16D_94D0:
    INY                         ; 94D0
    JMP ParseCommandsFormat0    ; 94D1
B16D_94D4:
    LDA SndChanMode,X           ; 94D4
    AND #$DF                    ; 94D7
    STA SndChanMode,X           ; 94D9
    LDA #$00                    ; 94DC
    STA SndAltDuty,X            ; 94DE
    JMP B16D_94D0               ; 94E1
B16D_94E4:
    LDA (SndStreamPtr),Y        ; 94E4
    STA SndChanDuty,X           ; 94E6
    JMP B16D_94D0               ; 94E9
B16D_94EC:
    INY                         ; 94EC
    LDA (SndStreamPtr),Y        ; 94ED
    BMI B16D_94F9               ; 94EF
    ASL A                       ; 94F1
B16D_94F2:
    STA SndTranspose,X          ; 94F2
    INY                         ; 94F5
    JMP ParseCommandsFormat0    ; 94F6
B16D_94F9:
    ASL A                       ; 94F9
    ORA #$80                    ; 94FA
    JMP B16D_94F2               ; 94FC
B16D_94FF:
; data region $2DB4FF-$2DB59A (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $9461
    INY                         ; 94FF
    LDA (SndStreamPtr),Y        ; 9500
    BEQ B16D_9543               ; 9502
    SEC                         ; 9504
    SBC #$50                    ; 9505
    STA SndPitchEnvelope,X      ; 9507
    LDA SndChanMode,X           ; 950A
    ORA #$10                    ; 950D
    STA SndChanMode,X           ; 950F
    INY                         ; 9512
    LDA (SndStreamPtr),Y        ; 9513
    AND #$F0                    ; 9515
    LSR A                       ; 9517
    LSR A                       ; 9518
    LSR A                       ; 9519
    LSR A                       ; 951A
    CMP #$00                    ; 951B
    BEQ B16D_9535               ; 951D
    STA SndPtr                  ; 951F
    DEC SndPtr                  ; 9521
    BEQ B16D_9532               ; 9523
    LDA SndChanTempo,X          ; 9525
    CLC                         ; 9528
B16D_9529:
    ADC SndChanTempo,X          ; 9529
    DEC SndPtr                  ; 952C
    BNE B16D_9529               ; 952E
    BEQ B16D_9535               ; 9530
B16D_9532:
    LDA SndChanTempo,X          ; 9532
B16D_9535:
    STA SndPitchEnvDelaySet,X   ; 9535
    LDA (SndStreamPtr),Y        ; 9538
    AND #$0F                    ; 953A
    STA SndPitchEnvScale,X      ; 953C
    INY                         ; 953F
    JMP ParseCommandsFormat0    ; 9540
B16D_9543:
    LDA SndChanMode,X           ; 9543
    AND #$EF                    ; 9546
    STA SndChanMode,X           ; 9548
    INY                         ; 954B
    JMP ParseCommandsFormat0    ; 954C
B16D_954F:
    INY                         ; 954F
    LDA SndChanMode,X           ; 9550
    BPL B16D_955D               ; 9553
    LDA (SndStreamPtr),Y        ; 9555
    AND #$0F                    ; 9557
    BEQ B16D_9578               ; 9559
    BNE B16D_9561               ; 955B
B16D_955D:
    LDA (SndStreamPtr),Y        ; 955D
    BEQ B16D_9578               ; 955F
B16D_9561:
    CMP #$04                    ; 9561
    BCC B16D_956A               ; 9563
    SEC                         ; 9565
    SBC #$03                    ; 9566
    ORA #$10                    ; 9568
B16D_956A:
    ORA #$40                    ; 956A
    STA SndEchoMode,X           ; 956C
    LDA #$00                    ; 956F
    STA SndPeriodHistIndex,X    ; 9571
B16D_9574:
    INY                         ; 9574
    JMP ParseCommandsFormat0    ; 9575
B16D_9578:
    LDA #$80                    ; 9578
    STA SndEchoMode,X           ; 957A
    BNE B16D_9574               ; 957D
B16D_957F:
    INY                         ; 957F
    LDA (SndStreamPtr),Y        ; 9580
    STA SndPeriodOffset,X       ; 9582
    LDA SndChanFlags,X          ; 9585
    INY                         ; 9588
    JMP ParseCommandsFormat0    ; 9589
B16D_958C:
    INY                         ; 958C
    LDA (SndStreamPtr),Y        ; 958D
    STA SndFrameDivider         ; 958F
    LDA #$00                    ; 9592
    STA SndFrameDivCount        ; 9594
    INY                         ; 9597
    JMP ParseCommandsFormat0    ; 9598
B16D_959B:
    LDA SndLoopStartLo,X        ; 959B
    STA SndStreamLo,X           ; 959E
    LDA SndLoopStartHi,X        ; 95A1
    STA SndStreamHi,X           ; 95A4
    JMP B16D_95DD               ; 95A7
B16D_95AA:
    INY                         ; 95AA
    LDA (SndStreamPtr),Y        ; 95AB
    CMP #$FF                    ; 95AD
    BNE B16D_95D3               ; 95AF
    INY                         ; 95B1
    LDA (SndStreamPtr),Y        ; 95B2
    STA SndStreamLo,X           ; 95B4
    STA SndPtr                  ; 95B7
    INY                         ; 95B9
    LDA (SndStreamPtr),Y        ; 95BA
    STA SndStreamHi,X           ; 95BC
    STA SndStreamPtr+1          ; 95BF
    LDA SndPtr                  ; 95C1
    STA SndStreamPtr            ; 95C3
    LDY #$00                    ; 95C5
B16D_95C7:
    LDA SndChanFlags,X          ; 95C7
    LSR A                       ; 95CA
    BCS B16D_95D0               ; 95CB
    JMP ParseCommandsFormat0    ; 95CD
B16D_95D0:
    JMP ParseCommandsFormat1    ; 95D0
B16D_95D3:
    INC SndLoopCount,X          ; 95D3
    CMP SndLoopCount,X          ; 95D6
    BEQ B16D_95EB               ; 95D9
    BCS B16D_959B               ; 95DB
B16D_95DD:
    LDY #$00                    ; 95DD
    LDA SndStreamLo,X           ; 95DF
    STA SndStreamPtr            ; 95E2
    LDA SndStreamHi,X           ; 95E4
    STA SndStreamPtr+1          ; 95E7
    BNE B16D_95C7               ; 95E9
B16D_95EB:
    LDA #$00                    ; 95EB
    STA SndLoopCount,X          ; 95ED
    LDA SndChanFlags,X          ; 95F0
    AND #$F7                    ; 95F3
    STA SndChanFlags,X          ; 95F5
    INY                         ; 95F8
    TYA                         ; 95F9
    CLC                         ; 95FA
    ADC SndStreamPtr            ; 95FB
    STA SndStreamPtr            ; 95FD
    LDA #$00                    ; 95FF
    TAY                         ; 9601
    ADC SndStreamPtr+1          ; 9602
    STA SndStreamPtr+1          ; 9604
    LDA SndChanFlags,X          ; 9606
    LSR A                       ; 9609
    BCS B16D_960F               ; 960A
    JMP ParseCommandsFormat0    ; 960C
B16D_960F:
    LDA SndChanFlags,X          ; 960F
    AND #$FB                    ; 9612
    STA SndChanFlags,X          ; 9614
    JMP ParseCommandsFormat1    ; 9617
RunChannelFlowCommand:
; commands $FB-$FF of the channel data: loop start/repeat, call/return, end (EndChannelSound)
    CMP #$0E                    ; 961A
    BEQ B16D_95AA               ; 961C
    BCC B16D_9623               ; 961E
    JMP EndChannelSound         ; 9620
B16D_9623:
    CMP #$0D                    ; 9623
    BEQ B16D_9660               ; 9625
    CMP #$0C                    ; 9627
    BEQ B16D_9654               ; 9629
    CMP #$0B                    ; 962B
    BEQ B16D_963A               ; 962D
    LDA (SndStreamPtr),Y        ; 962F
    AND #$0F                    ; 9631
    STA SndVolumeLimit,X        ; 9633
    INY                         ; 9636
    JMP ParseCommandsFormat0    ; 9637
B16D_963A:
    INY                         ; 963A
    TYA                         ; 963B
    CLC                         ; 963C
    ADC SndStreamPtr            ; 963D
    STA SndLoopStartLo,X        ; 963F
    LDA #$00                    ; 9642
    ADC SndStreamPtr+1          ; 9644
    STA SndLoopStartHi,X        ; 9646
    LDA SndChanFlags,X          ; 9649
    ORA #$08                    ; 964C
    STA SndChanFlags,X          ; 964E
    JMP ReadChannelCommands     ; 9651
B16D_9654:
    INY                         ; 9654
    LDA SndChanFlags,X          ; 9655
    AND #$DF                    ; 9658
    STA SndChanFlags,X          ; 965A
    JMP ReadChannelCommands     ; 965D
B16D_9660:
    LDA SndChanFlags,X          ; 9660
    AND #$20                    ; 9663
    BEQ B16D_966A               ; 9665
    JMP B16D_9688               ; 9667
B16D_966A:
    JSR ReadChannelStreamPtr    ; 966A
    INY                         ; 966D
    TYA                         ; 966E
    CLC                         ; 966F
    ADC SndStreamPtr            ; 9670
    STA SndReturnLo,X           ; 9672
    LDA #$00                    ; 9675
    TAY                         ; 9677
    ADC SndStreamPtr+1          ; 9678
    STA SndReturnHi,X           ; 967A
    LDA SndChanFlags,X          ; 967D
    ORA #$20                    ; 9680
    STA SndChanFlags,X          ; 9682
    JMP B16D_95DD               ; 9685
B16D_9688:
    LDA SndReturnLo,X           ; 9688
    STA SndStreamPtr            ; 968B
    LDA SndReturnHi,X           ; 968D
    STA SndStreamPtr+1          ; 9690
    LDA SndChanFlags,X          ; 9692
    AND #$DF                    ; 9695
    STA SndChanFlags,X          ; 9697
    LDY #$00                    ; 969A
    JMP ReadChannelCommands     ; 969C
EndChannelSound:
; clears the channel's sound $0507,X and jumps to its stop handler from a pointer table
    LDA SndChanSound,X          ; 969F
    STA SndScratch              ; 96A2
    LDA #$00                    ; 96A4
    STA SndChanSound,X          ; 96A6
    TXA                         ; 96A9
    ASL A                       ; 96AA
    TAX                         ; 96AB
    LDA B16D_985B,X             ; 96AC
    STA SndPtr                  ; 96AF
    INX                         ; 96B1
    LDA B16D_985B,X             ; 96B2
    STA SndPtr+1                ; 96B5
    LDX SndCurChannel           ; 96B7
    JMP (SndPtr)                ; 96BA
B16D_96BD:
    LDA #$30                    ; 96BD
    JSR GetChannelRegOffset     ; 96BF
    BCS B16D_96CA               ; 96C2
    STA SQ1_VOL,X               ; 96C4
    JSR ApuWriteDelay           ; 96C7
B16D_96CA:
    LDX SndCurChannel           ; 96CA
    RTS                         ; 96CD
SilenceTriangle:
; $4015 = $0B, triangle linear 0, $4015 = $0F
    LDA #$0B                    ; 96CE
    STA SND_CHN                 ; 96D0
    LDA #$00                    ; 96D3
    STA TRI_LINEAR              ; 96D5
    LDA #$0F                    ; 96D8
    STA SND_CHN                 ; 96DA
    RTS                         ; 96DD
B16D_96DE:
    LDX SndCurRegOffset         ; 96DE
    LDA #$30                    ; 96E1
    STA SQ1_VOL,X               ; 96E3
    JSR ApuWriteDelay           ; 96E6
    LDA #$7F                    ; 96E9
    STA SQ1_SWEEP,X             ; 96EB
    JSR ApuWriteDelay           ; 96EE
    LDA SndChanFlags+4          ; 96F1
    AND #$F9                    ; 96F4
    STA SndChanFlags+4          ; 96F6
    STX SndStoppedReg           ; 96F9
    LDA SndChanSound,X          ; 96FC
    BEQ B16D_9707               ; 96FF
    LDY SndCurRegOffset         ; 9701
    JSR RestoreChannelVolume    ; 9704
B16D_9707:
    LDX SndCurChannel           ; 9707
    RTS                         ; 970A
B16D_970B:
    LDA #$30                    ; 970B
    STA NOISE_VOL               ; 970D
    JSR ApuWriteDelay           ; 9710
    RTS                         ; 9713
SaveChannelStreamPos:
; ($F0)+Y+1 -> stream pointer $0525/$052B,X
    INY                         ; 9714
    TYA                         ; 9715
    CLC                         ; 9716
    ADC SndStreamPtr            ; 9717
    STA SndStreamLo,X           ; 9719
    LDA #$00                    ; 971C
    ADC SndStreamPtr+1          ; 971E
    STA SndStreamHi,X           ; 9720
    RTS                         ; 9723
ReadChannelStreamPtr:
; next two stream bytes -> stream pointer $0525/$052B,X
    INY                         ; 9724
    LDA (SndStreamPtr),Y        ; 9725
    STA SndStreamLo,X           ; 9727
    INY                         ; 972A
    LDA (SndStreamPtr),Y        ; 972B
    STA SndStreamHi,X           ; 972D
    RTS                         ; 9730
ApuWriteDelay:
; ten NOPs and RTS, called after every APU register write
    NOP                         ; 9731
    NOP                         ; 9732
    NOP                         ; 9733
    NOP                         ; 9734
    NOP                         ; 9735
    NOP                         ; 9736
    NOP                         ; 9737
    NOP                         ; 9738
    NOP                         ; 9739
    NOP                         ; 973A
    RTS                         ; 973B
UpdateSound:
; sound request $05CD: $FF none, $FE stop all channels, else StartRequestedSound; then UpdateSoundChannels
    JSR CheckPowerAndIdle       ; 973C
    LDA SndRequest              ; 973F
    CMP #$FF                    ; 9742
    BEQ B16D_9752               ; 9744
    CMP #$FE                    ; 9746
    BEQ B16D_9756               ; 9748
    JSR StartRequestedSound     ; 974A
    LDA #$FF                    ; 974D
    STA SndRequest              ; 974F
B16D_9752:
    JSR UpdateSoundChannels     ; 9752
    RTS                         ; 9755
B16D_9756:
    LDA #$00                    ; 9756
    STA SndChanSound            ; 9758
    STA SndChanSound+1          ; 975B
    STA SndChanSound+2          ; 975E
    STA SndChanSound+3          ; 9761
    STA SndChanSound+4          ; 9764
    STA SndChanSound+5          ; 9767
    JSR SilenceApu              ; 976A
    JSR UpdateSoundChannels     ; 976D
    LDA #$FF                    ; 9770
    STA SndRequest              ; 9772
    RTS                         ; 9775
StartRequestedSound:
; StartSound with the table entry for request $05CD
    LDY SndRequest              ; 9776
    LDA B16D_9B22,Y             ; 9779
    JSR StartSound              ; 977C
    RTS                         ; 977F
PlayDrumSound:
; drum sound below $37 for the noise-channel note (PlayDrumNote): saved, SelectSoundStubY with $3D (result unused), then the sound is started like any other sound
    STA SndDrumSound            ; 9780
    LDA #$3D                    ; 9783
    JSR SelectSoundStubY        ; 9785
    LDA SndDrumSound            ; 9788
    JSR StartSound              ; 978B
    TAY                         ; 978E
    LDA #$07                    ; 978F
    RTS                         ; 9791
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7
    LDY #$31                    ; 9792
    CMP #$32                    ; 9794
    BEQ B16D_979E               ; 9796
    CMP #$36                    ; 9798
    BEQ B16D_979E               ; 979A
    LDY #$3D                    ; 979C
B16D_979E:
    LDA #$07                    ; 979E
    RTS                         ; 97A0
CheckPowerAndIdle:
; CheckPowerSwitch then the idle power-off counter
    JSR CheckPowerSwitch        ; 97A1
    JSR UpdateIdleTimer         ; 97A4
    RTS                         ; 97A7
CheckPowerSwitch:
; $412C bit 7 against $0FF0: on a change writes 4 to $411C and clears the warm-boot signature $0FFC-$0FFF, or jumps to ReturnToMenu while $0FF1 < $0FF4
    LDA PowerSwitchState        ; 97A8
    EOR VT_412C                 ; 97AB
    AND #$80                    ; 97AE
    BEQ B16D_97E6               ; 97B0
    LDA VT_412C                 ; 97B2
    AND #$80                    ; 97B5
    STA PowerSwitchState        ; 97B7
    LDA PowerSwitchState        ; 97BA
    AND #$80                    ; 97BD
    BNE B16D_97E0               ; 97BF
    LDA PowerPressTime          ; 97C1
    CMP PowerShortPress         ; 97C4
    BCS B16D_97CC               ; 97C7
    JMP ReturnToMenu            ; 97C9
B16D_97CC:
    LDA #$04                    ; 97CC
    STA VT_411C                 ; 97CE
    LDA #$00                    ; 97D1
    STA WarmBootSignature       ; 97D3
    STA WarmBootSignature+1     ; 97D6
    STA WarmBootSignature+2     ; 97D9
    STA WarmBootSignature+3     ; 97DC
    RTS                         ; 97DF
B16D_97E0:
    LDA #$00                    ; 97E0
    STA PowerPressTime          ; 97E2
    RTS                         ; 97E5
B16D_97E6:
    LDA PowerSwitchState        ; 97E6
    BEQ B16D_97F5               ; 97E9
    LDA PowerPressTime          ; 97EB
    CMP #$FF                    ; 97EE
    BEQ B16D_97F5               ; 97F0
    INC PowerPressTime          ; 97F2
B16D_97F5:
    RTS                         ; 97F5
UpdateIdleTimer:
; unless $412C bit 7 is set, clears $0FF2/$0FF3 when a button is held, else counts it up and compares with $0FF7
    LDA VT_412C                 ; 97F6
    AND #$80                    ; 97F9
    BNE B16D_9840               ; 97FB
    LDA PadHeld                 ; 97FD
    BEQ B16D_980A               ; 97FF
    LDA #$00                    ; 9801
    STA IdleTimer               ; 9803
    STA IdleTimer+1             ; 9806
    RTS                         ; 9809
B16D_980A:
    LDA IdleTimer               ; 980A
    CLC                         ; 980D
    ADC #$01                    ; 980E
    STA IdleTimer               ; 9810
    LDA IdleTimer+1             ; 9813
    ADC #$00                    ; 9816
    STA IdleTimer+1             ; 9818
    LDA IdleTimer+1             ; 981B
    CMP IdleLimit+1             ; 981E
    BCC B16D_9840               ; 9821
    BNE B16D_982D               ; 9823
    LDA IdleTimer               ; 9825
    CMP IdleLimit               ; 9828
    BCC B16D_9840               ; 982B
B16D_982D:
    LDA #$04                    ; 982D
    STA VT_411C                 ; 982F
    LDA #$00                    ; 9832
    STA WarmBootSignature       ; 9834
    STA WarmBootSignature+1     ; 9837
    STA WarmBootSignature+2     ; 983A
    STA WarmBootSignature+3     ; 983D
B16D_9840:
    RTS                         ; 9840
B16D_9841:
; data region $2DB841-$2DB841 (table): bank 16D $9841: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $9841, read by LDA $9841,X at $8FAE in the noise-channel note routine $8F93 with X = the high nibble of the stream byte (four LSR at $8F95, TAX at $8FA8; nibble $F returns at $8FA2 and $C at $8FA7, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $9780 at $8FB8 starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $9840 sets it too; entries 1-11 are noted at $9842
    .byte $01
; data region $2DB842-$2DB84C (table): noise-note to sound number table, 12 entries indexed by the note nibble (LDA $9841,X at $8FAE)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B16D_984D:
    .byte $00,$04,$08,$0C,$00,$0C
B16D_9853:
    .addr StepVolumeEnvelope    ; 9853
; data region $2DB855-$2DB856 (table): sound jump table, 4 words indexed by channel flags & $06 (code at $8C81)
    .addr B16D_8D7B             ; 9855
    .addr B16D_8D8F             ; 9857
    .addr B16D_8DE0             ; 9859
B16D_985B:
; data region $2DB85B-$2DB864 (table): sound jump table, one word per channel 0-5 (code at $96A9)
    .addr B16D_96BD             ; 985B
    .addr B16D_96BD             ; 985D
    .addr SilenceTriangle       ; 985F
    .addr B16D_970B             ; 9861
    .addr B16D_96DE             ; 9863
    .addr B16D_96BD             ; 9865
B16D_9867:
    .addr B16D_93BA             ; 9867
    .addr B16D_93E4             ; 9869
    .addr B16D_944A             ; 986B
    .addr RunChannelFlowCommand ; 986D
B16D_986F:
; data region $2DB86F-$2DB8B6 (table): note period table, 36 words: read at $9209 (base $9887, note*2 + transpose) and at $91A4 (negative transpose, base $986F)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B16D_9887:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B16D_98B7:
; data region $2DB8B7-$2DB8BA (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9B52 and read by StartSound $8ACB
    .byte $00,$05
    .addr B16D_9B05             ; 98B9
B16D_98BB:
; data region $2DB8BB-$2DB8BE (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9B52 and read by StartSound $8ACB
    .byte $00,$05
    .addr B16D_9B05             ; 98BD
B16D_98BF:
; data region $2DB8BF-$2DB8C2 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9B52 and read by StartSound $8ACB
    .byte $00,$05
    .addr B16D_9B0B             ; 98C1
B16D_98C3:
; data region $2DB8C3-$2DB8C6 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9B52 and read by StartSound $8ACB
    .byte $00,$05
    .addr B16D_9B18             ; 98C5
B16D_98C7:
; data region $2DB8C7-$2DB8CA (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9B52 and read by StartSound $8ACB
    .byte $00,$05
    .addr B16D_9B18             ; 98C9
B16D_98CB:
; data region $2DB8CB-$2DBA94 (table): envelope pointer table ($98CB, 49 words, up to the first record) and the envelope records they point at, read through ($F2),Y by the volume envelope code at $8CCF and the pitch envelope code at $8E63; each record ends with $FF or $FE count
    .addr B16D_992D             ; 98CB
    .addr B16D_9933             ; 98CD
    .addr B16D_9939             ; 98CF
    .addr B16D_993F             ; 98D1
    .addr B16D_9945             ; 98D3
    .addr B16D_994C             ; 98D5
    .addr B16D_9952             ; 98D7
    .addr B16D_9958             ; 98D9
    .addr B16D_995E             ; 98DB
    .addr B16D_9965             ; 98DD
    .addr B16D_9969             ; 98DF
    .addr B16D_996F             ; 98E1
    .addr B16D_9975             ; 98E3
    .addr B16D_997F             ; 98E5
    .addr B16D_9985             ; 98E7
    .addr B16D_998B             ; 98E9
    .addr B16D_9990             ; 98EB
    .addr B16D_9997             ; 98ED
    .addr B16D_999E             ; 98EF
    .addr B16D_99A4             ; 98F1
    .addr B16D_99A9             ; 98F3
    .addr B16D_99AF             ; 98F5
    .addr B16D_99B6             ; 98F7
    .addr B16D_99BC             ; 98F9
    .addr B16D_99C3             ; 98FB
    .addr B16D_99C9             ; 98FD
    .addr B16D_99D2             ; 98FF
    .addr B16D_99D7             ; 9901
    .addr B16D_99DE             ; 9903
    .addr B16D_99E4             ; 9905
    .addr B16D_99EB             ; 9907
    .addr B16D_99F1             ; 9909
    .addr B16D_99F7             ; 990B
    .addr B16D_9A00             ; 990D
    .addr B16D_9A08             ; 990F
    .addr B16D_9A0E             ; 9911
    .addr B16D_9A13             ; 9913
    .addr B16D_9A19             ; 9915
    .addr B16D_9A20             ; 9917
    .addr B16D_9A27             ; 9919
    .addr B16D_9A2D             ; 991B
    .addr B16D_9A34             ; 991D
    .addr B16D_9A43             ; 991F
    .addr B16D_9A52             ; 9921
    .addr B16D_9A61             ; 9923
    .addr B16D_9A70             ; 9925
    .addr B16D_9A75             ; 9927
    .addr B16D_9A76             ; 9929
    .addr B16D_9A86             ; 992B
B16D_992D:
    .byte $14,$25,$34,$30,$11,$FF
B16D_9933:
    .byte $16,$25,$34,$30,$11,$FF
B16D_9939:
    .byte $15,$16,$15,$14,$13,$FF
B16D_993F:
    .byte $14,$25,$34,$43,$52,$FF
B16D_9945:
    .byte $18,$17,$16,$15,$14,$13,$FF
B16D_994C:
    .byte $14,$25,$36,$35,$34,$FF
B16D_9952:
    .byte $17,$28,$37,$30,$12,$FF
B16D_9958:
    .byte $17,$16,$15,$14,$13,$FF
B16D_995E:
    .byte $14,$15,$16,$15,$14,$13,$FF
B16D_9965:
    .byte $16,$25,$34,$FF
B16D_9969:
    .byte $16,$15,$34,$43,$52,$FF
B16D_996F:
    .byte $14,$14,$34,$43,$52,$FF
B16D_9975:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B16D_997F:
    .byte $16,$15,$34,$43,$52,$FF
B16D_9985:
    .byte $1A,$24,$23,$12,$11,$FF
B16D_998B:
    .byte $19,$25,$34,$43,$FF
B16D_9990:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B16D_9997:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B16D_999E:
    .byte $16,$15,$24,$33,$43,$FF
B16D_99A4:
    .byte $17,$15,$14,$43,$FF
B16D_99A9:
    .byte $1B,$16,$25,$34,$43,$FF
B16D_99AF:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B16D_99B6:
    .byte $19,$16,$25,$34,$43,$FF
B16D_99BC:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B16D_99C3:
    .byte $16,$16,$15,$14,$13,$FF
B16D_99C9:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B16D_99D2:
    .byte $18,$35,$24,$13,$FF
B16D_99D7:
    .byte $17,$16,$35,$34,$33,$12,$FF
B16D_99DE:
    .byte $15,$16,$15,$14,$13,$FF
B16D_99E4:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B16D_99EB:
    .byte $1A,$18,$17,$16,$15,$FF
B16D_99F1:
    .byte $18,$16,$25,$34,$43,$FF
B16D_99F7:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B16D_9A00:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B16D_9A08:
    .byte $16,$15,$24,$33,$42,$FF
B16D_9A0E:
    .byte $14,$25,$34,$43,$FF
B16D_9A13:
    .byte $15,$27,$16,$15,$14,$FF
B16D_9A19:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B16D_9A20:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B16D_9A27:
    .byte $14,$16,$15,$14,$13,$FF
B16D_9A2D:
    .byte $14,$14,$35,$44,$53,$42,$FF
B16D_9A34:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B16D_9A43:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B16D_9A52:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B16D_9A61:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B16D_9A70:
    .byte $FB,$10,$17,$FE,$FF
B16D_9A75:
    .byte $FF
B16D_9A76:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B16D_9A86:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B16D_9A95:
; data region $2DBA95-$2DBB04 (table): DMC sample table, 4 bytes ($4010-$4013) per entry, read at $8FFE with index sound - $35 (sounds $37 and up) or note + $0584; 28 entries up to the stream data that follows
    .byte $0F
B16D_9A96:
    .byte $00
B16D_9A97:
    .byte $05
B16D_9A98:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B16D_9B05:
; data region $2DBB05-$2DBB21 (sound): channel streams of the drum sounds 1-5: the one-channel sound headers $98B7-$98C9 (sound pointer table $9B52 entries 1-5, read by StartSound) point at $9B05, $9B05, $9B0B, $9B18, $9B18; three streams of note bytes each ended by $FF (end), read by the stream parser ReadChannelCommands when PlayDrumNote/PlayDrumSound starts one (noise-note table $9842)
    .byte $01,$45,$24,$21,$11,$FF
B16D_9B0B:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B16D_9B18:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B16D_9B22:
    .byte $28
; data region $2DBB23-$2DBB51 (table): sound request table: request $05CD (or the game's own request byte) -> sound number, read by LDA $9B22,Y at $9779; 48 entries up to the sound pointer table
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06
    .byte $07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16
    .byte $17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B16D_9B52:
; data region $2DBB52-$2DBBA1 (table): sound pointer table, 41 words up to the first sound header (StartSound takes sounds below $37; LDA $9B52,Y at $8AE8)
    .byte $00,$00
    .addr B16D_98B7             ; 9B54
    .addr B16D_98BB             ; 9B56
    .addr B16D_98BF             ; 9B58
    .addr B16D_98C3             ; 9B5A
    .addr B16D_98C7             ; 9B5C
    .addr B16D_9D2F             ; 9B5E
    .addr B16D_9DA5             ; 9B60
    .addr B16D_9DC2             ; 9B62
    .addr B16D_9DD0             ; 9B64
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr B16D_9BA4             ; 9BA2
B16D_9BA4:
    .byte $02,$00
    .addr B16D_9BAE             ; 9BA6
    .byte $01
    .addr B16D_9C4A             ; 9BA9
    .byte $02
    .addr B16D_9CC5             ; 9BAC
B16D_9BAE:
    .byte $E9,$30,$EA,$04,$D6,$B1,$17,$72,$E4,$91,$E3,$01,$41,$01,$41,$C1
    .byte $01,$E4,$B1,$91,$E3,$01,$41,$01,$41,$C1,$01,$E4,$B1,$91,$E3,$21
    .byte $51,$E4,$91,$E3,$51,$C1,$41,$21,$E4,$91,$E3,$21,$51,$E4,$91,$E3
    .byte $51,$C1,$41,$21,$41,$83,$81,$41,$B3,$B1,$E2,$01,$01,$E3,$B1,$B1
    .byte $91,$91,$81,$81,$50,$50,$40,$20,$50,$50,$40,$20,$40,$20,$00,$E4
    .byte $B0,$E3,$40,$20,$00,$E4,$B0,$9F,$40,$90,$E3,$00,$E4,$90,$40,$90
    .byte $E3,$00,$E4,$90,$E3,$40,$E4,$B0,$E3,$20,$E4,$B0,$E3,$40,$E4,$B0
    .byte $E3,$20,$E4,$B0,$90,$E3,$00,$90,$00,$E4,$90,$E3,$00,$90,$00,$50
    .byte $20,$40,$50,$80,$90,$40,$00,$21,$01,$E4,$B1,$91,$E3,$51,$41,$21
    .byte $01,$E4,$B1,$91,$81,$C1,$97,$FE,$FF
    .addr B16D_9BAE             ; 9C47
; data region $2DBC49-$2DBC49 (unused): $FD byte (the driver's call/return command) after the stream command FE FF $9BAE (jump) that ends the stream before it: RunChannelFlowCommand ($95AA) reloads the stream pointer on FE FF, so the parser never reaches this byte; the same FE FF/FD ending as the other streams of this bank
    .byte $FD
B16D_9C4A:
    .byte $EA,$04,$D6,$B1,$17,$72,$E3,$91,$43,$91,$41,$01,$C1,$41,$91,$43
    .byte $91,$41,$01,$C1,$41,$21,$53,$91,$91,$71,$71,$51,$41,$51,$C1,$51
    .byte $21,$C1,$01,$21,$E4,$41,$B1,$41,$B1,$41,$B1,$41,$B1,$00,$C0,$40
    .byte $20,$70,$C0,$40,$20,$90,$C0,$40,$20,$41,$B1,$E3,$21,$01,$21,$01
    .byte $41,$01,$41,$01,$E4,$91,$E3,$01,$41,$91,$01,$41,$91,$E2,$01,$E3
    .byte $42,$40,$02,$00,$72,$70,$42,$70,$E4,$91,$E3,$01,$41,$91,$21,$01
    .byte $41,$01,$21,$01,$E4,$B1,$91,$E3,$91,$71,$51,$41,$E4,$41,$81,$B1
    .byte $81,$91,$E3,$01,$41,$91,$FE,$FF
    .addr B16D_9C4A             ; 9CC2
; data region $2DBCC4-$2DBCC4 (unused): $FD byte (the driver's call/return command) after the stream command FE FF $9C4A (jump) that ends the stream before it: RunChannelFlowCommand ($95AA) reloads the stream pointer on FE FF, so the parser never reaches this byte; the same FE FF/FD ending as the other streams of this bank
    .byte $FD
B16D_9CC5:
    .byte $EA,$04,$D6,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$C1,$41,$41,$C1,$41,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$21,$C1,$21,$C1,$41,$C1,$C1,$41,$01,$C1,$41
    .byte $C1,$91,$C1,$01,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41
    .byte $C1,$21,$C1,$21,$C1,$21,$C1,$41,$C1,$21,$C1,$21,$C1,$41,$C1,$41
    .byte $C1,$91,$C1,$91,$C1,$FE,$FF
    .addr B16D_9CC5             ; 9D2C
; data region $2DBD2E-$2DBD2E (unused): $FD byte (the driver's call/return command) after the stream command FE FF $9CC5 (jump) that ends the stream before it: RunChannelFlowCommand ($95AA) reloads the stream pointer on FE FF, so the parser never reaches this byte; the same FE FF/FD ending as the other streams of this bank
    .byte $FD
B16D_9D2F:
; data region $2DBD2F-$2DBD35 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9B52 and read by StartSound $8ACB
    .byte $01,$04
    .addr B16D_9D36             ; 9D31
    .byte $05
    .addr B16D_9D66             ; 9D34
B16D_9D36:
    .byte $01,$70,$A2,$FB,$F3,$BA,$83,$97,$53,$37,$23,$17,$FE,$18,$FB,$B3
    .byte $8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FB,$73,$8A,$33,$37,$23,$27
    .byte $13,$27,$FE,$03,$FB,$43,$8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FF
B16D_9D66:
    .byte $02,$FB,$6E,$5E,$FE,$03,$02,$FB,$EA,$EF,$FE,$02,$0A,$EE,$01,$EF
    .byte $02,$FB,$EA,$EF,$FE,$04,$0A,$ED,$01,$EF,$0A,$ED,$ED,$03,$FB,$E9
    .byte $EF,$FE,$04,$0A,$ED,$01,$EF,$03,$EA,$EF,$0A,$ED,$01,$EF,$07,$EC
    .byte $EB,$DB,$CB,$BB,$AB,$9B,$8B,$7B,$6B,$5C,$4B,$3B,$2C,$1C,$FF
B16D_9DA5:
    .byte $00,$05
    .addr B16D_9DA9             ; 9DA7
B16D_9DA9:
    .byte $08,$43,$63,$93,$C3,$E3,$E3,$D3,$C3,$B3,$A3,$93,$83,$73,$73,$63
    .byte $53,$43,$33,$23,$23,$23,$03,$FF
; data region $2DBDC1-$2DBDC1 (unused): $FD byte (the driver's call/return command) after the $FF that ends the stream before it (EndChannelSound at $9620): the parser stops at the $FF and never reads it
    .byte $FD
B16D_9DC2:
; data region $2DBDC2-$2DBDC5 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9B52 and read by StartSound $8ACB
    .byte $00,$04
    .addr B16D_9DC6             ; 9DC4
B16D_9DC6:
    .byte $08,$50,$8B,$00,$00,$51,$05,$60,$52,$FF
B16D_9DD0:
    .byte $00,$05
    .addr B16D_9DD4             ; 9DD2
B16D_9DD4:
    .byte $01,$FB,$EE,$EF,$FE,$02,$01,$EF,$F8,$EF,$F8,$EF,$EC,$EB,$EB,$EB
    .byte $EB,$02,$DB,$CD,$BC,$AB,$9B,$BB,$7B,$6B,$03,$5B,$4B,$3C,$2C,$1B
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
