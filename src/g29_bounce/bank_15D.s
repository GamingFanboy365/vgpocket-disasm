; Bounce -- bank $15D, file $2BA000-$2BBFFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 2025, graphics 0, untouched 4125
.segment "BANK_15D"

    .byte $05
B15D_8001:
    .addr B15D_8057             ; 8001
    .addr B15D_807B             ; 8003
    .addr B15D_809F             ; 8005
    .addr B15D_80C3             ; 8007
    .addr B15D_80E7             ; 8009
    .addr B15D_810B             ; 800B
    .addr B15D_812F             ; 800D
    .addr B15D_8153             ; 800F
    .addr B15D_8177             ; 8011
    .addr B15D_819B             ; 8013
    .addr B15D_81BF             ; 8015
    .addr B15D_81E3             ; 8017
    .addr B15D_8207             ; 8019
    .addr B15D_822B             ; 801B
    .addr B15D_824F             ; 801D
    .addr B15D_8273             ; 801F
; data region $2BA021-$2BA056 (table): sprite frame pointer table at $8001 of this bank, 43 words up to the first frame record, read by DrawSpriteRecord $FBC3 callers with the frame number
    .addr B15D_8297             ; 8021
    .addr B15D_82DB             ; 8023
    .addr B15D_831F             ; 8025
    .addr B15D_835B             ; 8027
    .addr B15D_8397             ; 8029
    .addr B15D_83CB             ; 802B
    .addr B15D_83FF             ; 802D
    .addr B15D_8443             ; 802F
    .addr B15D_8487             ; 8031
    .addr B15D_84C3             ; 8033
    .addr B15D_84FF             ; 8035
    .addr B15D_8533             ; 8037
    .addr B15D_8567             ; 8039
    .addr B15D_8583             ; 803B
    .addr B15D_859F             ; 803D
    .addr B15D_85BB             ; 803F
    .addr B15D_85D7             ; 8041
    .addr B15D_85F3             ; 8043
    .addr B15D_860F             ; 8045
    .addr B15D_862B             ; 8047
    .addr B15D_8647             ; 8049
    .addr B15D_8663             ; 804B
    .addr B15D_867F             ; 804D
    .addr B15D_86A3             ; 804F
    .addr B15D_86C7             ; 8051
    .addr B15D_86EB             ; 8053
    .addr B15D_870F             ; 8055
B15D_8057:
; data region $2BA057-$2BA069 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8057 (frame 0 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8059
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$00,$00,$F8,$00,$01,$00,$00,$F8,$02,$00,$00,$00,$03,$00
B15D_807B:
; data region $2BA07B-$2BA08D (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $807B (frame 1 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 807D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00,$00,$00,$07,$00
B15D_809F:
; data region $2BA09F-$2BA0B1 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $809F (frame 2 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 80A1
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$08,$00,$F8,$00,$09,$00,$00,$F8,$0A,$00,$00,$00,$0B,$00
B15D_80C3:
; data region $2BA0C3-$2BA0D5 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $80C3 (frame 3 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 80C5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$0C,$00,$F8,$00,$0D,$00,$00,$F8,$0E,$00,$00,$00,$0F,$00
B15D_80E7:
; data region $2BA0E7-$2BA0F9 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $80E7 (frame 4 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 80E9
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$10,$00,$F8,$00
B15D_8101:
    .byte $11
B15D_8102:
    .byte $00,$00,$F8,$12,$00,$00,$00,$13,$00
B15D_810B:
; data region $2BA10B-$2BA11D (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $810B (frame 5 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 810D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$14,$00,$F8,$00,$15,$00,$00,$F8,$16,$00,$00,$00,$17,$00
B15D_812F:
; data region $2BA12F-$2BA141 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $812F (frame 6 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8131
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$18,$00,$F8,$00,$19,$00,$00,$F8,$1A,$00,$00,$00,$1B,$00
B15D_8153:
; data region $2BA153-$2BA165 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8153 (frame 7 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8155
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$1C,$00,$F8,$00,$1D,$00,$00,$F8,$1E,$00,$00,$00,$1F,$00
B15D_8177:
; data region $2BA177-$2BA189 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8177 (frame 8 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8179
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$20,$00,$F8,$00,$21,$00,$00,$F8,$22,$00,$00,$00,$23,$00
B15D_819B:
; data region $2BA19B-$2BA1AD (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $819B (frame 9 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 819D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$24,$00,$F8,$00,$25,$00,$00,$F8,$26,$00,$00,$00,$27,$00
B15D_81BF:
; data region $2BA1BF-$2BA1D1 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $81BF (frame 10 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 81C1
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$28,$00,$F8,$00,$29,$00,$00,$F8,$2A,$00,$00,$00,$2B,$00
B15D_81E3:
; data region $2BA1E3-$2BA1F5 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $81E3 (frame 11 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 81E5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$2C,$00,$F8,$00,$2D,$00,$00,$F8,$2E,$00,$00,$00,$2F,$00
B15D_8207:
; data region $2BA207-$2BA219 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8207 (frame 12 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8209
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$30,$00,$F8,$00,$31,$00,$00,$F8,$32,$00,$00,$00,$33,$00
B15D_822B:
; data region $2BA22B-$2BA23D (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $822B (frame 13 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 822D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$34,$00,$F8,$00,$35,$00,$00,$F8,$36,$00,$00,$00,$37,$00
B15D_824F:
; data region $2BA24F-$2BA261 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $824F (frame 14 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8251
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$38,$00,$F8,$00,$39,$00,$00,$F8,$3A,$00,$00,$00,$3B,$00
B15D_8273:
; data region $2BA273-$2BA285 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8273 (frame 15 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8275
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$3C,$00,$F8,$00,$3D,$00,$00,$F8,$3E,$00,$00,$00,$3F,$00
B15D_8297:
; data region $2BA297-$2BA2A9 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8297 (frame 16 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8299
    .byte $00,$00,$00,$00,$00,$00,$01,$00,$0F,$30,$01,$00,$0F,$30,$6C
; data region $2BA2AA-$2BA2DA (sprite): frame 16 (pointer $8297): sprite count at +$13 and 12 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $0C,$FF,$00,$40,$00,$FF,$08,$41,$00,$FF,$10,$41,$00,$FF,$18,$41
    .byte $00,$FF,$20,$41,$00,$FF,$28,$40,$40,$07,$00,$42,$00,$07,$08,$43
    .byte $00,$07,$10,$43,$00,$07,$18,$43,$00,$07,$20,$43,$00,$07,$28,$42
    .byte $40
B15D_82DB:
; data region $2BA2DB-$2BA2ED (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $82DB (frame 17 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 82DD
    .byte $00,$00,$00,$00,$00,$00,$0E,$00,$02,$30,$0E,$00,$02,$30,$6C
; data region $2BA2EE-$2BA31E (sprite): frame 17 (pointer $82DB): sprite count at +$13 and 12 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $0C,$F2,$00,$42,$80,$F2,$08,$43,$80,$F2,$10,$43,$80,$F2,$18,$43
    .byte $80,$F2,$20,$43,$80,$F2,$28,$42,$C0,$FA,$00,$40,$80,$FA,$08,$41
    .byte $80,$FA,$10,$41,$80,$FA,$18,$41,$80,$FA,$20,$41,$80,$FA,$28,$40
    .byte $C0
B15D_831F:
; data region $2BA31F-$2BA331 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $831F (frame 18 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8321
    .byte $00,$00,$00,$00,$00,$00,$01,$00,$0F,$28,$01,$00,$0F,$28,$6C,$0A
    .byte $FF,$00,$40,$00,$FF,$08,$41,$00,$FF,$10,$41,$00,$FF,$18,$41,$00
    .byte $FF,$20,$40,$40,$07,$00,$42,$00,$07,$08,$43,$00,$07,$10,$43,$00
    .byte $07,$18,$43,$00,$07,$20,$42,$40
B15D_835B:
; data region $2BA35B-$2BA36D (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $835B (frame 19 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 835D
    .byte $00,$00,$00,$00,$00,$00,$0F,$00,$01,$28,$0F,$00,$01,$28,$6C,$0A
    .byte $F1,$00,$42,$80,$F1,$08,$43,$80,$F1,$10,$43,$80,$F1,$18,$43,$80
    .byte $F1,$20,$42,$C0,$F9,$00,$40,$80,$F9,$08,$41,$80,$F9,$10,$41,$80
    .byte $F9,$18,$41,$80,$F9,$20,$40,$C0
B15D_8397:
; data region $2BA397-$2BA3A9 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8397 (frame 20 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8399
    .byte $00,$00,$00,$00,$00,$00,$01,$00,$0F,$20,$01,$00,$0F,$20,$6C
; data region $2BA3AA-$2BA3CA (sprite): frame 20 (pointer $8397): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $08,$FF,$00,$40,$00,$FF,$08,$41,$00,$FF,$10,$41,$00,$FF,$18,$40
    .byte $40,$07,$00,$42,$00,$07,$08,$43,$00,$07,$10,$43,$00,$07,$18,$42
    .byte $40
B15D_83CB:
; data region $2BA3CB-$2BA3DD (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $83CB (frame 21 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 83CD
    .byte $00,$00,$00,$00,$00,$00,$0E,$00,$02,$20,$0E,$00,$02,$20,$6C
; data region $2BA3DE-$2BA3FE (sprite): frame 21 (pointer $83CB): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $08,$F2,$00,$42,$80,$F2,$08,$43,$80,$F2,$10,$43,$80,$F2,$18,$42
    .byte $C0,$FA,$00,$40,$80,$FA,$08,$41,$80,$FA,$10,$41,$80,$FA,$18,$40
    .byte $C0
B15D_83FF:
; data region $2BA3FF-$2BA411 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $83FF (frame 22 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8401
    .byte $00,$00,$00,$00,$00,$00,$00,$0E,$30,$02,$00,$0E,$30,$02,$6C
; data region $2BA412-$2BA442 (sprite): frame 22 (pointer $83FF): sprite count at +$13 and 12 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $0C,$00,$F2,$44,$00,$00,$FA,$45,$00,$08,$F2,$46,$00,$08,$FA,$47
    .byte $00,$10,$F2,$46,$00,$10,$FA,$47,$00,$18,$F2,$46,$00,$18,$FA,$47
    .byte $00,$20,$F2,$46,$00,$20,$FA,$47,$00,$28,$F2,$44,$80,$28,$FA,$45
    .byte $80
B15D_8443:
; data region $2BA443-$2BA455 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8443 (frame 23 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8445
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$30,$0F,$00,$01,$30,$0F,$6C
; data region $2BA456-$2BA486 (sprite): frame 23 (pointer $8443): sprite count at +$13 and 12 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $0C,$00,$FF,$45,$40,$00,$07,$44,$40,$08,$FF,$47,$40,$08,$07,$46
    .byte $40,$10,$FF,$47,$40,$10,$07,$46,$40,$18,$FF,$47,$40,$18,$07,$46
    .byte $40,$20,$FF,$47,$40,$20,$07,$46,$40,$28,$FF,$45,$C0,$28,$07,$44
    .byte $C0
B15D_8487:
; data region $2BA487-$2BA499 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8487 (frame 24 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8489
    .byte $00,$00,$00,$00,$00,$00,$00,$0E,$28,$02,$00,$0E,$28,$02,$6C,$0A
    .byte $00,$F2,$44,$00,$00,$FA,$45,$00,$08,$F2,$46,$00,$08,$FA,$47,$00
    .byte $10,$F2,$46,$00,$10,$FA,$47,$00,$18,$F2,$46,$00,$18,$FA,$47,$00
    .byte $20,$F2,$44,$80,$20,$FA,$45,$80
B15D_84C3:
    .byte $00,$00
    .addr B15D_8733             ; 84C5
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$28,$0F,$00,$01,$28,$0F,$6C,$0A
    .byte $00,$FF,$45,$40,$00,$07,$44,$40,$08,$FF,$47,$40,$08,$07,$46,$40
    .byte $10,$FF,$47,$40,$10,$07,$46,$40,$18,$FF,$47,$40,$18,$07,$46,$40
    .byte $20,$FF,$45,$C0,$20,$07,$44,$C0
B15D_84FF:
; data region $2BA4FF-$2BA511 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $84FF (frame 26 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8501
    .byte $00,$00,$00,$00,$00,$00,$00,$0E,$20,$02,$00,$0E,$20,$02,$6C
; data region $2BA512-$2BA532 (sprite): frame 26 (pointer $84FF): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $08,$00,$F2,$44,$00,$00,$FA,$45,$00,$08,$F2,$46,$00,$08,$FA,$47
    .byte $00,$10,$F2,$46,$00,$10,$FA,$47,$00,$18,$F2,$44,$80,$18,$FA,$45
    .byte $80
B15D_8533:
; data region $2BA533-$2BA545 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8533 (frame 27 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8535
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$20,$0F,$00,$01,$20,$0F,$6C
; data region $2BA546-$2BA566 (sprite): frame 27 (pointer $8533): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $08,$00,$FF,$45,$40,$00,$07,$44,$40,$08,$FF,$47,$40,$08,$07,$46
    .byte $40,$10,$FF,$47,$40,$10,$07,$46,$40,$18,$FF,$45,$C0,$18,$07,$44
    .byte $C0
B15D_8567:
; data region $2BA567-$2BA579 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8567 (frame 28 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8569
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C,$02
    .byte $F8,$FC,$48,$00,$00,$FC,$49,$00
B15D_8583:
; data region $2BA583-$2BA595 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8583 (frame 29 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8585
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C,$02
    .byte $F8,$FC,$4A,$00,$00,$FC,$4B,$00
B15D_859F:
; data region $2BA59F-$2BA5B1 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $859F (frame 30 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 85A1
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C,$02
    .byte $F8,$FC,$4C,$00,$00,$FC,$4D,$00
B15D_85BB:
; data region $2BA5BB-$2BA5CD (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $85BB (frame 31 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 85BD
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C
; data region $2BA5CE-$2BA5D6 (sprite): frame 31 (pointer $85BB): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $02,$F8,$FC,$4C,$00,$00,$FC,$4E,$00
B15D_85D7:
; data region $2BA5D7-$2BA5E9 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $85D7 (frame 32 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 85D9
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C,$02
    .byte $F8,$FC,$4F,$00,$00,$FC,$50,$00
B15D_85F3:
; data region $2BA5F3-$2BA605 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $85F3 (frame 33 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 85F5
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C
; data region $2BA606-$2BA60E (sprite): frame 33 (pointer $85F3): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $02,$F8,$FC,$51,$00,$00,$FC,$52,$00
B15D_860F:
; data region $2BA60F-$2BA621 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $860F (frame 34 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8611
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C,$02
    .byte $F8,$FC,$53,$00,$00,$FC,$49,$00
B15D_862B:
; data region $2BA62B-$2BA63D (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $862B (frame 35 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 862D
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C
; data region $2BA63E-$2BA646 (sprite): frame 35 (pointer $862B): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $02,$F8,$FC,$54,$00,$00,$FC,$55,$00
B15D_8647:
; data region $2BA647-$2BA659 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8647 (frame 36 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8649
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C,$02
    .byte $F8,$FC,$48,$00,$00,$FC,$56,$00
B15D_8663:
; data region $2BA663-$2BA675 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8663 (frame 37 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8665
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C
; data region $2BA676-$2BA67E (sprite): frame 37 (pointer $8663): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $02,$F8,$FC,$48,$00,$00,$FC,$57,$00
B15D_867F:
; data region $2BA67F-$2BA691 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $867F (frame 38 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8681
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04
    .byte $F8,$F8,$58,$00,$F8,$00,$59,$00,$00,$F8,$5A,$00,$00,$00,$5B,$00
B15D_86A3:
; data region $2BA6A3-$2BA6B5 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $86A3 (frame 39 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 86A5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C
; data region $2BA6B6-$2BA6C6 (sprite): frame 39 (pointer $86A3): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $04,$F8,$F8,$5C,$00,$F8,$00,$5D,$00,$00,$F8,$5E,$00,$00,$00,$5F
    .byte $00
B15D_86C7:
; data region $2BA6C7-$2BA6D9 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $86C7 (frame 40 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 86C9
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C
; data region $2BA6DA-$2BA6EA (sprite): frame 40 (pointer $86C7): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $04,$F8,$F8,$60,$00,$F8,$00,$61,$00,$00,$F8,$62,$00,$00,$00,$63
    .byte $00
B15D_86EB:
; data region $2BA6EB-$2BA6FD (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $86EB (frame 41 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 86ED
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C
; data region $2BA6FE-$2BA70E (sprite): frame 41 (pointer $86EB): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $04,$F8,$F8,$64,$00,$F8,$00,$65,$00,$00,$F8,$66,$00,$00,$00,$67
    .byte $00
B15D_870F:
; data region $2BA70F-$2BA721 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $870F (frame 42 of the 43-word table at $8001): Bounce draws frames only with DrawSpriteAt/DrawSpriteByIndex ($FCD9) -> DrawSpriteRecord ($FBC3), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($FA38), which only DrawObjects ($F9C8) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F9C8 in banks 15D-15F)
    .byte $00,$00
    .addr B15D_8733             ; 8711
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C
; data region $2BA722-$2BA732 (sprite): frame 42 (pointer $870F): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $04,$F8,$F8,$68,$00,$F8,$00,$69,$00,$00,$F8,$6A,$00,$00,$00,$6B
    .byte $00
B15D_8733:
    .byte $14,$06,$17,$27,$20,$2A,$1A,$22,$16,$0E,$24,$01,$0B,$1A,$3B,$0E
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
StopAllSounds:
; clear the sound number of all six channels, then SilenceApu
    LDA #$00                    ; 8773
    STX SndPtr                  ; 8775
    TAX                         ; 8777
B15D_8778:
    STA SndChanSound,X          ; 8778
    INX                         ; 877B
    CPX #$06                    ; 877C
    BCC B15D_8778               ; 877E
    STA SndFrameDivider         ; 8780
    LDX SndPtr                  ; 8783
SilenceApu:
; triangle off and on, square/noise volume $30, sweeps $7F (ApuWriteDelay after each write)
    LDA #$0B                    ; 8785
    STA SND_CHN                 ; 8787
    LDA #$00                    ; 878A
    STA TRI_LINEAR              ; 878C
    LDA #$0F                    ; 878F
    STA SND_CHN                 ; 8791
    LDA #$30                    ; 8794
    STA SQ1_VOL                 ; 8796
    JSR ApuWriteDelay           ; 8799
    STA SQ2_VOL                 ; 879C
    JSR ApuWriteDelay           ; 879F
    STA NOISE_VOL               ; 87A2
    JSR ApuWriteDelay           ; 87A5
    LDA #$7F                    ; 87A8
    JSR ApuWriteDelay           ; 87AA
    STA SQ1_SWEEP               ; 87AD
    JSR ApuWriteDelay           ; 87B0
    STA SQ2_SWEEP               ; 87B3
    RTS                         ; 87B6
PlaySound:
; A = sound number: kept in RAM; >= $37 goes elsewhere, >= $28 StopAllSounds first; then StartSoundTracks
    STA SndCurSound             ; 87B7
    CMP #$37                    ; 87BA
    BCC B15D_87C1               ; 87BC
    JMP PlayDmcSample           ; 87BE
B15D_87C1:
    CMP #$28                    ; 87C1
    BCC B15D_87C8               ; 87C3
    JSR StopAllSounds           ; 87C5
B15D_87C8:
    JMP StartSoundTracks        ; 87C8
StartSoundTracks:
; the sound's track list from a pointer table: for each track, if the sound outranks the channel's current one, set the channel's data pointer and reset its state
    STX SndScratch              ; 87CB
    STY SndScratch+1            ; 87CD
    LDA SndCurSound             ; 87CF
    ASL A                       ; 87D2
    TAY                         ; 87D3
    LDA B15D_983E,Y             ; 87D4
    STA SndHeaderPtr            ; 87D7
    INY                         ; 87D9
    LDA B15D_983E,Y             ; 87DA
    STA SndHeaderPtr+1          ; 87DD
    LDY #$00                    ; 87DF
    LDA (SndHeaderPtr),Y        ; 87E1
    STA SndTrackCount           ; 87E3
B15D_87E5:
    INY                         ; 87E5
    LDA (SndHeaderPtr),Y        ; 87E6
    TAX                         ; 87E8
    LDA SndCurSound             ; 87E9
    CMP SndChanSound,X          ; 87EC
    BCS B15D_87F6               ; 87EF
    INY                         ; 87F1
    INY                         ; 87F2
    JMP B15D_885C               ; 87F3
B15D_87F6:
    INY                         ; 87F6
    LDA (SndHeaderPtr),Y        ; 87F7
    STA SndStreamLo,X           ; 87F9
    STA SndTrackPtr             ; 87FC
    INY                         ; 87FE
    LDA (SndHeaderPtr),Y        ; 87FF
    STA SndStreamHi,X           ; 8801
    STA SndTrackPtr+1           ; 8804
    LDA #$00                    ; 8806
    STA SndLoopCount,X          ; 8808
    LDA #$01                    ; 880B
    STA SndNoteTimer,X          ; 880D
    CPX #$03                    ; 8810
    BEQ B15D_8840               ; 8812
    LDA #$F8                    ; 8814
    STA SndPeriodHiLast,X       ; 8816
    CPX #$05                    ; 8819
    BEQ B15D_8840               ; 881B
    LDA #$00                    ; 881D
    STA SndChanMode,X           ; 881F
    STA SndVolumeLimit,X        ; 8822
    STA SndPeriodOffset,X       ; 8825
    CPX #$04                    ; 8828
    BEQ B15D_8840               ; 882A
    STA SndTranspose,X          ; 882C
    CPX #$02                    ; 882F
    BEQ B15D_8840               ; 8831
    STA SndAltDuty,X            ; 8833
    LDA #$01                    ; 8836
    STA SndPitchEnvDelay,X      ; 8838
    LDA #$80                    ; 883B
    STA SndEchoMode,X           ; 883D
B15D_8840:
    STY SndPtr                  ; 8840
    LDY #$00                    ; 8842
    LDA (SndTrackPtr),Y         ; 8844
    INY                         ; 8846
    CMP #$10                    ; 8847
    BCC B15D_8850               ; 8849
    CPX #$04                    ; 884B
    BEQ B15D_8850               ; 884D
    DEY                         ; 884F
B15D_8850:
    TYA                         ; 8850
    STA SndChanFlags,X          ; 8851
    LDY SndPtr                  ; 8854
    LDA SndCurSound             ; 8856
    STA SndChanSound,X          ; 8859
B15D_885C:
    DEC SndTrackCount           ; 885C
    BMI B15D_8863               ; 885E
    JMP B15D_87E5               ; 8860
B15D_8863:
    LDX SndScratch              ; 8863
    LDY SndScratch+1            ; 8865
    RTS                         ; 8867
; data region $2BA868-$2BA868 (unused): bank 15D $8868: the opcode of STA $055D that begins the sound-driver routine at $8868 (ApplySoundMute in other games), which the next line identifies; its only caller is JSR $8868 at $88D2 in the routine at $88B4, which nothing calls (no operand, word or immediate pair in banks 158-15F gives $88B4; the word $8868 occurs only as that JSR operand). Its only read flag is the dummy read after the RTS at $8867
    .byte $8D
; data region $2BA869-$2BA883 (unused): rest of the sound driver routine at $8868 (STA $055D, JMP $8785 when A is not 0, else JSR $888E when $050B = 0 and $0507 is not 0; RTS), called only from $88D2 in the routine at $88B4, which nothing calls (same as Sea Destroyer's $8722)
    .byte $5D,$05,$C9,$00,$F0,$03,$4C,$85,$87,$AD,$0B,$05,$D0,$0C,$AD,$07
    .byte $05,$F0,$07,$A2,$00,$A0,$00,$20,$8E,$88,$60
B15D_8884:
    LDA #$30                    ; 8884
    STA SQ1_VOL,X               ; 8886
    JSR ApuWriteDelay           ; 8889
    BNE B15D_88A0               ; 888C
RestoreMusicChannel:
; sound driver: volume $30 if the channel is muted, else RewriteChannelVolume; then the saved period low/high to the square's timer registers again
    LDA SndChanFlags,X          ; 888E
    AND #$41                    ; 8891
    ORA SndMuteFlag             ; 8893
    BNE B15D_8884               ; 8896
    LDA SndChanVolume,X         ; 8898
    JSR RewriteChannelVolume    ; 889B
    LDX #$00                    ; 889E
B15D_88A0:
    LDA SndPeriodLoLast,X       ; 88A0
    STA SQ1_LO,Y                ; 88A3
    JSR ApuWriteDelay           ; 88A6
    LDA SndPeriodHiLast,X       ; 88A9
    ORA #$08                    ; 88AC
    STA SQ1_HI,Y                ; 88AE
    JMP ApuWriteDelay           ; 88B1
; data region $2BA8B4-$2BA8D4 (unused): sound driver routine at $88B4 that nothing calls: a frame divider on $056A/$0570, then JSR $8868 when $0500 differs from $0569, falling into UpdateSoundChannels ($88D5); decodes cleanly; no JSR/JMP operand, word or immediate pair for it in banks 15D-15F (same as Sea Destroyer's $876E)
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$68
    .byte $88
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for each channel that has a sound
    LDX #$00                    ; 88D5
    LDY #$00                    ; 88D7
B15D_88D9:
    STX SndCurChannel           ; 88D9
    STY SndCurRegOffset         ; 88DC
    LDA SndChanSound,X          ; 88DF
    BEQ B15D_88E7               ; 88E2
    JSR UpdateSoundChannel      ; 88E4
B15D_88E7:
    INX                         ; 88E7
    CPX #$06                    ; 88E8
    BEQ B15D_88F3               ; 88EA
    LDA B15D_9539,X             ; 88EC
    TAY                         ; 88EF
    JMP B15D_88D9               ; 88F0
B15D_88F3:
    RTS                         ; 88F3
UpdateSoundChannel:
; count down the channel's note timer and read its next commands, or run its envelope
    JSR SelectSoundStubY        ; 88F4
    LDA SndMuteFlag             ; 88F7
    BEQ B15D_8903               ; 88FA
    LDA SndChanSound,X          ; 88FC
    CMP #$27                    ; 88FF
    BNE B15D_88F3               ; 8901
B15D_8903:
    DEC SndNoteTimer,X          ; 8903
    BNE B15D_891A               ; 8906
    LDY #$00                    ; 8908
    LDA SndStreamLo,X           ; 890A
    STA SndStreamPtr            ; 890D
    LDA SndStreamHi,X           ; 890F
    STA SndStreamPtr+1          ; 8912
    LDA SndChanFlags,X          ; 8914
    JMP RunSoundStream          ; 8917
B15D_891A:
    CPX #$02                    ; 891A
    BEQ B15D_898F               ; 891C
    BCS B15D_88F3               ; 891E
    LDA SndChanFlags,X          ; 8920
    AND #$41                    ; 8923
    BNE B15D_88F3               ; 8925
    LDA SndEchoMode,X           ; 8927
    BMI B15D_8950               ; 892A
    LDA SndChanTempo,X          ; 892C
; data region $2BA92F-$2BA92F (code): code reachable from executed code but not decoded: BMI fall-through at $892A
    STA SndPtr                  ; 892F
; data region $2BA931-$2BA94F (code): code reachable from executed code but not decoded: STA fall-through at $892F, reached by BMI fall-through at $892A
    LDA SndEchoMode,X           ; 8931
    AND #$10                    ; 8934
    BEQ B15D_893D               ; 8936
    LDA SndPtr                  ; 8938
    ASL A                       ; 893A
    STA SndPtr                  ; 893B
B15D_893D:
    LDA SndNoteTimer,X          ; 893D
B15D_8940:
    SEC                         ; 8940
    SBC SndPtr                  ; 8941
    BEQ B15D_897F               ; 8943
    BCS B15D_8940               ; 8945
B15D_8947:
    LDA SndChanFlags,X          ; 8947
    AND #$06                    ; 894A
    CMP #$06                    ; 894C
    BEQ B15D_895F               ; 894E
B15D_8950:
    LDA SndChanMode,X           ; 8950
    AND #$10                    ; 8953
    BEQ B15D_895F               ; 8955
    DEC SndPitchEnvDelay,X      ; 8957
    BNE B15D_895F               ; 895A
    INC SndPitchEnvDelay,X      ; 895C
B15D_895F:
    DEC SndVolEnvDelay,X        ; 895F
    BNE B15D_897E               ; 8962
    INC SndVolEnvDelay,X        ; 8964
    JSR CheckNoteRelease        ; 8967
    LDA SndChanFlags,X          ; 896A
    AND #$06                    ; 896D
    TAY                         ; 896F
    LDA B15D_953F,Y             ; 8970
    STA SndPtr                  ; 8973
    INY                         ; 8975
    LDA B15D_953F,Y             ; 8976
    STA SndPtr+1                ; 8979
    JMP (SndPtr)                ; 897B
B15D_897E:
    RTS                         ; 897E
B15D_897F:
; data region $2BA97F-$2BA97F (code): bank 15D $897F: the opcode of LDA $0591,X at $897F, the target of BEQ $897F at $8943 (decoded code); the next line holds the rest (to JMP $8947). Its only read flag is the dummy read after the RTS at $897E
    LDA SndNotePeriodLo,X       ; 897F
    STA SndPeriod               ; 8982
    LDA SndNotePeriodHi,X       ; 8984
    STA SndPeriod+1             ; 8987
    JSR StorePeriodHistory      ; 8989
    JMP B15D_8947               ; 898C
B15D_898F:
    INC SndTriangleTick         ; 898F
    LDA SndTriangleTick         ; 8992
    AND #$40                    ; 8995
    BNE B15D_89BA               ; 8997
    LDA SndTriangleTick         ; 8999
    AND #$0F                    ; 899C
    BNE B15D_89BA               ; 899E
    LDA SndNoteLevel,X          ; 89A0
    BEQ B15D_89BA               ; 89A3
    CMP #$80                    ; 89A5
    BCS B15D_89BA               ; 89A7
    LDA SndTriLinear            ; 89A9
    SEC                         ; 89AC
    SBC #$40                    ; 89AD
    BCC B15D_89BA               ; 89AF
    STA SndTriLinear            ; 89B1
    STA TRI_LINEAR              ; 89B4
    JSR ApuWriteDelay           ; 89B7
B15D_89BA:
    RTS                         ; 89BA
StepVolumeEnvelope:
; envelope table entry for the channel: duration in the high nibble, volume in the low, $FE loops; volume | duty to the channel's volume register
    LDA SndVolEnvelope,X        ; 89BB
    ASL A                       ; 89BE
    TAY                         ; 89BF
    LDA B15D_95B7,Y             ; 89C0
    STA SndPtr                  ; 89C3
    INY                         ; 89C5
    LDA B15D_95B7,Y             ; 89C6
    STA SndPtr+1                ; 89C9
B15D_89CB:
    LDA SndVolEnvStep,X         ; 89CB
    TAY                         ; 89CE
    LDA (SndPtr),Y              ; 89CF
    CMP #$FB                    ; 89D1
    BCS B15D_8A30               ; 89D3
    CMP #$10                    ; 89D5
    BCC B15D_89E0               ; 89D7
    LSR A                       ; 89D9
    LSR A                       ; 89DA
    LSR A                       ; 89DB
    LSR A                       ; 89DC
    STA SndVolEnvDelay,X        ; 89DD
B15D_89E0:
    INC SndVolEnvStep,X         ; 89E0
    LDA (SndPtr),Y              ; 89E3
    AND #$0F                    ; 89E5
    BEQ SetChannelVolume        ; 89E7
    SEC                         ; 89E9
    SBC SndVolumeDrop,X         ; 89EA
    BCC B15D_89F3               ; 89ED
    BEQ B15D_89F3               ; 89EF
    BNE SetChannelVolume        ; 89F1
B15D_89F3:
    LDA #$01                    ; 89F3
SetChannelVolume:
; sound driver: A -> the channel's volume byte, then RewriteChannelVolume
    STA SndChanVolume,X         ; 89F5
RewriteChannelVolume:
; sound driver: volume minus attenuation (at least 1), OR duty, to the channel's APU volume register (GetChannelRegOffset, ApuWriteDelay)
    ORA SndChanVolume,X         ; 89F8
    BEQ B15D_8A05               ; 89FB
    SEC                         ; 89FD
    SBC SndVolumeLimit,X        ; 89FE
    BCC B15D_8A22               ; 8A01
    BEQ B15D_8A22               ; 8A03
B15D_8A05:
    STA SndPtr                  ; 8A05
    LDA SndChanMode,X           ; 8A07
    AND #$20                    ; 8A0A
    BNE B15D_8A26               ; 8A0C
    LDA SndPtr                  ; 8A0E
    ORA SndChanDuty,X           ; 8A10
B15D_8A13:
    JSR GetChannelRegOffset     ; 8A13
    BCS B15D_8A1E               ; 8A16
    STA SQ1_VOL,X               ; 8A18
    JSR ApuWriteDelay           ; 8A1B
B15D_8A1E:
    LDX SndCurChannel           ; 8A1E
    RTS                         ; 8A21
B15D_8A22:
    LDA #$01                    ; 8A22
    BNE B15D_8A05               ; 8A24
B15D_8A26:
    LDA SndAltDuty,X            ; 8A26
    AND #$F0                    ; 8A29
    ORA SndPtr                  ; 8A2B
    JMP B15D_8A13               ; 8A2D
B15D_8A30:
    CMP #$FE                    ; 8A30
    BEQ B15D_8A42               ; 8A32
    BCS B15D_8AB5               ; 8A34
    INC SndVolEnvStep,X         ; 8A36
    LDA SndVolEnvStep,X         ; 8A39
    STA SndVolEnvLoopStep,X     ; 8A3C
    JMP B15D_89CB               ; 8A3F
B15D_8A42:
    INY                         ; 8A42
    INC SndVolEnvLoopCount,X    ; 8A43
    LDA (SndPtr),Y              ; 8A46
    CMP SndVolEnvLoopCount,X    ; 8A48
    BNE B15D_8A5E               ; 8A4B
    LDA #$00                    ; 8A4D
    STA SndVolEnvLoopCount,X    ; 8A4F
    STA SndVolEnvLoopStep,X     ; 8A52
    INC SndVolEnvStep,X         ; 8A55
    INC SndVolEnvStep,X         ; 8A58
    JMP B15D_89CB               ; 8A5B
B15D_8A5E:
    LDA SndVolEnvLoopStep,X     ; 8A5E
    STA SndVolEnvStep,X         ; 8A61
    JMP B15D_89CB               ; 8A64
B15D_8A67:
; data region $2BAA67-$2BAA7A (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $896D
    DEC SndVolEnvStep,X         ; 8A67
    BMI B15D_8AB5               ; 8A6A
    DEC SndChanVolume,X         ; 8A6C
    BMI B15D_8A77               ; 8A6F
    LDA SndChanVolume,X         ; 8A71
    JMP SetChannelVolume        ; 8A74
B15D_8A77:
    INC SndChanVolume,X         ; 8A77
    RTS                         ; 8A7A
B15D_8A7B:
    LDA SndChanFlags,X          ; 8A7B
    AND #$02                    ; 8A7E
    BNE B15D_8ACC               ; 8A80
CheckNoteRelease:
; sound driver: once the note time left drops below the channel's release point, sets release bits 1-2 of the channel flags
    LDA SndChanFlags,X          ; 8A82
    AND #$06                    ; 8A85
    CMP #$06                    ; 8A87
    BEQ B15D_8ABF               ; 8A89
    LDA SndNoteTimer,X          ; 8A8B
    CMP SndReleaseTime,X        ; 8A8E
    BCS B15D_8ABF               ; 8A91
    LDA SndChanFlags,X          ; 8A93
    ORA #$06                    ; 8A96
    STA SndChanFlags,X          ; 8A98
    LDA SndAltDuty,X            ; 8A9B
    AND #$0C                    ; 8A9E
    BNE B15D_8AC0               ; 8AA0
    JMP SetAltDutyFlagFromBit1  ; 8AA2
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel's mode byte when bit 1 of its release setting is set
    LDA SndAltDuty,X            ; 8AA5
    AND #$02                    ; 8AA8
    BEQ B15D_8AB4               ; 8AAA
    LDA SndChanMode,X           ; 8AAC
    ORA #$20                    ; 8AAF
    STA SndChanMode,X           ; 8AB1
B15D_8AB4:
    RTS                         ; 8AB4
B15D_8AB5:
    LDA SndChanFlags,X          ; 8AB5
    ORA #$04                    ; 8AB8
    AND #$FD                    ; 8ABA
    STA SndChanFlags,X          ; 8ABC
B15D_8ABF:
    RTS                         ; 8ABF
B15D_8AC0:
    LSR A                       ; 8AC0
    LSR A                       ; 8AC1
    STA SndPtr                  ; 8AC2
    JSR SetAltDutyFlagFromBit1  ; 8AC4
    LDA SndPtr                  ; 8AC7
    JMP SetChannelVolume        ; 8AC9
B15D_8ACC:
    LDA SndEchoMode,X           ; 8ACC
    BMI B15D_8AFB               ; 8ACF
    STY SndPtr                  ; 8AD1
    LDA SndEchoMode,X           ; 8AD3
    AND #$0F                    ; 8AD6
    STA SndScratch              ; 8AD8
    LDA SndPeriodHistIndex,X    ; 8ADA
    SEC                         ; 8ADD
    SBC #$01                    ; 8ADE
    AND #$03                    ; 8AE0
    SEC                         ; 8AE2
    SBC SndScratch              ; 8AE3
    AND #$03                    ; 8AE5
    CPX #$01                    ; 8AE7
    BNE B15D_8AED               ; 8AE9
    ORA #$04                    ; 8AEB
B15D_8AED:
    TAY                         ; 8AED
    LDA SndPeriodHistLo,Y       ; 8AEE
    STA SndPeriod               ; 8AF1
    LDA SndPeriodHistHi,Y       ; 8AF3
    STA SndPeriod+1             ; 8AF6
    JSR ForceWriteChannelPeriod ; 8AF8
B15D_8AFB:
    LDA SndAltDuty,X            ; 8AFB
    AND #$0C                    ; 8AFE
    BNE B15D_8ABF               ; 8B00
    LDA SndVolEnvelope,X        ; 8B02
    BMI B15D_8B2C               ; 8B05
    LDA SndVolEnvStep,X         ; 8B07
    BMI B15D_8B2C               ; 8B0A
    DEC SndFadeTimer,X          ; 8B0C
    BEQ B15D_8B14               ; 8B0F
    JMP StepVolumeEnvelope      ; 8B11
B15D_8B14:
    INC SndVolumeDrop,X         ; 8B14
    LDA SndVolumeDrop,X         ; 8B17
    CMP #$10                    ; 8B1A
    BCC B15D_8B23               ; 8B1C
    LDA #$0F                    ; 8B1E
    STA SndVolumeDrop,X         ; 8B20
B15D_8B23:
    LDA SndFadeRate,X           ; 8B23
    STA SndFadeTimer,X          ; 8B26
    JMP StepVolumeEnvelope      ; 8B29
B15D_8B2C:
    DEC SndFadeTimer,X          ; 8B2C
    BNE B15D_8ABF               ; 8B2F
    LDA SndFadeRate,X           ; 8B31
    STA SndFadeTimer,X          ; 8B34
    DEC SndChanVolume,X         ; 8B37
    BMI B15D_8B45               ; 8B3A
    LDA #$01                    ; 8B3C
    CMP SndChanVolume,X         ; 8B3E
    BEQ B15D_8B45               ; 8B41
    BCS B15D_8B4B               ; 8B43
B15D_8B45:
    LDA SndChanVolume,X         ; 8B45
    JMP RewriteChannelVolume    ; 8B48
B15D_8B4B:
    INC SndChanVolume,X         ; 8B4B
    RTS                         ; 8B4E
StepPitchEnvelope:
; sound driver: next entry of the channel's pitch envelope (same table and loop codes as the volume one); low nibble 0-7 adds, 8-15 subtracts a scaled step from the base period
    LDA SndPitchEnvelope,X      ; 8B4F
    ASL A                       ; 8B52
    TAY                         ; 8B53
    LDA B15D_95B7,Y             ; 8B54
    STA SndPtr                  ; 8B57
    INY                         ; 8B59
    LDA B15D_95B7,Y             ; 8B5A
    STA SndPtr+1                ; 8B5D
    LDA SndPitchEnvStep,X       ; 8B5F
    TAY                         ; 8B62
    LDA (SndPtr),Y              ; 8B63
    CMP #$FB                    ; 8B65
    BCS B15D_8BDB               ; 8B67
    CMP #$10                    ; 8B69
    BCC B15D_8B74               ; 8B6B
    LSR A                       ; 8B6D
    LSR A                       ; 8B6E
    LSR A                       ; 8B6F
    LSR A                       ; 8B70
    STA SndPitchEnvDelay,X      ; 8B71
B15D_8B74:
    INC SndPitchEnvStep,X       ; 8B74
    LDA (SndPtr),Y              ; 8B77
    AND #$0F                    ; 8B79
    STA SndPtr                  ; 8B7B
    CMP #$08                    ; 8B7D
    BCS B15D_8B88               ; 8B7F
    JSR ScalePitchStep          ; 8B81
    JSR AddPitchStep            ; 8B84
    RTS                         ; 8B87
B15D_8B88:
    LDA #$10                    ; 8B88
    SEC                         ; 8B8A
    SBC SndPtr                  ; 8B8B
    STA SndPtr                  ; 8B8D
    JSR ScalePitchStep          ; 8B8F
    JSR SubtractPitchStep       ; 8B92
    RTS                         ; 8B95
ScalePitchStep:
; sound driver: the step in the temp byte times the channel's pitch multiplier (repeated addition)
    LDA SndPitchEnvScale,X      ; 8B96
    TAX                         ; 8B99
    LDA SndPtr                  ; 8B9A
B15D_8B9C:
    DEX                         ; 8B9C
    BEQ B15D_8BA5               ; 8B9D
    CLC                         ; 8B9F
    ADC SndPtr                  ; 8BA0
    JMP B15D_8B9C               ; 8BA2
B15D_8BA5:
    LDX SndCurChannel           ; 8BA5
    STA SndPtr                  ; 8BA8
    RTS                         ; 8BAA
AddPitchStep:
; sound driver: period temp = channel base period + A (16-bit)
    CLC                         ; 8BAB
    ADC SndNotePeriodLo,X       ; 8BAC
    STA SndPeriod               ; 8BAF
    BCC B15D_8BBB               ; 8BB1
    LDA SndNotePeriodHi,X       ; 8BB3
    STA SndPeriod+1             ; 8BB6
    INC SndPeriod+1             ; 8BB8
    RTS                         ; 8BBA
B15D_8BBB:
    LDA SndNotePeriodHi,X       ; 8BBB
    STA SndPeriod+1             ; 8BBE
    RTS                         ; 8BC0
SubtractPitchStep:
; sound driver: period temp = channel base period - step (16-bit)
    LDA SndNotePeriodLo,X       ; 8BC1
    SEC                         ; 8BC4
    SBC SndPtr                  ; 8BC5
    BCS B15D_8BD3               ; 8BC7
    STA SndPeriod               ; 8BC9
    LDA SndNotePeriodHi,X       ; 8BCB
    STA SndPeriod+1             ; 8BCE
    DEC SndPeriod+1             ; 8BD0
    RTS                         ; 8BD2
B15D_8BD3:
    STA SndPeriod               ; 8BD3
    LDA SndNotePeriodHi,X       ; 8BD5
    STA SndPeriod+1             ; 8BD8
    RTS                         ; 8BDA
B15D_8BDB:
    CMP #$FE                    ; 8BDB
    BEQ B15D_8BED               ; 8BDD
    BCS B15D_8C12               ; 8BDF
    INC SndPitchEnvStep,X       ; 8BE1
    LDA SndPitchEnvStep,X       ; 8BE4
    STA SndPitchEnvLoopStep,X   ; 8BE7
    JMP StepPitchEnvelope       ; 8BEA
B15D_8BED:
    INY                         ; 8BED
    INC SndPitchEnvLoopCount,X  ; 8BEE
    LDA (SndPtr),Y              ; 8BF1
    CMP SndPitchEnvLoopCount,X  ; 8BF3
    BNE B15D_8C09               ; 8BF6
    LDA #$00                    ; 8BF8
    STA SndPitchEnvLoopCount,X  ; 8BFA
    STA SndPitchEnvLoopStep,X   ; 8BFD
    INC SndPitchEnvStep,X       ; 8C00
    INC SndPitchEnvStep,X       ; 8C03
    JMP StepPitchEnvelope       ; 8C06
B15D_8C09:
    LDA SndPitchEnvLoopStep,X   ; 8C09
    STA SndPitchEnvStep,X       ; 8C0C
    JMP StepPitchEnvelope       ; 8C0F
B15D_8C12:
    LDA #$FF                    ; 8C12
    STA SndPitchEnvDelay,X      ; 8C14
    RTS                         ; 8C17
RunSoundStream:
; sound driver: bit 0 of the channel flags (in A) picks ParseCommandsFormat1 or ParseCommandsFormat0
    LSR A                       ; 8C18
    BCC ParseCommandsFormat0    ; 8C19
    JMP ParseCommandsFormat1    ; 8C1B
ParseCommandsFormat0:
; sound driver: channel data with flag bit 0 clear: $C0-$FF commands through a jump table, other bytes are notes (StartNote); channel 3 has its own $Dx/$Ex/$Fx set
    LDA SndCurChannel           ; 8C1E
    CMP #$03                    ; 8C21
    BEQ B15D_8C4B               ; 8C23
    LDA (SndStreamPtr),Y        ; 8C25
    AND #$F0                    ; 8C27
    CMP #$C0                    ; 8C29
    BCS B15D_8C30               ; 8C2B
    JMP StartNote               ; 8C2D
B15D_8C30:
    AND #$30                    ; 8C30
    LSR A                       ; 8C32
    LSR A                       ; 8C33
    LSR A                       ; 8C34
    TAX                         ; 8C35
    LDA B15D_9553,X             ; 8C36
    STA SndPtr                  ; 8C39
    INX                         ; 8C3B
    LDA B15D_9553,X             ; 8C3C
    STA SndPtr+1                ; 8C3F
    LDX SndCurChannel           ; 8C41
    LDA (SndStreamPtr),Y        ; 8C44
    AND #$0F                    ; 8C46
    JMP (SndPtr)                ; 8C48
B15D_8C4B:
    LDA (SndStreamPtr),Y        ; 8C4B
    AND #$F0                    ; 8C4D
    CMP #$F0                    ; 8C4F
    BNE B15D_8C61               ; 8C51
    LDA (SndStreamPtr),Y        ; 8C53
    AND #$0F                    ; 8C55
    CMP #$0B                    ; 8C57
    BCS B15D_8C5E               ; 8C59
    JMP SetNoteLengthFromCommand; 8C5B
B15D_8C5E:
    JMP RunStreamControl        ; 8C5E
B15D_8C61:
    CMP #$E0                    ; 8C61
    BEQ B15D_8CA7               ; 8C63
    CMP #$D0                    ; 8C65
    BEQ B15D_8C6C               ; 8C67
    JMP SetNoteLengthFromCommand; 8C69
B15D_8C6C:
    LDA (SndStreamPtr),Y        ; 8C6C
    AND #$0F                    ; 8C6E
    STA SndChanTempo,X          ; 8C70
    LDA SndChanFlags,X          ; 8C73
    AND #$7F                    ; 8C76
    STA SndChanFlags,X          ; 8C78
    INY                         ; 8C7B
    JMP B15D_8C4B               ; 8C7C
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA (SndStreamPtr),Y        ; 8C7F
    LSR A                       ; 8C81
    LSR A                       ; 8C82
    LSR A                       ; 8C83
    LSR A                       ; 8C84
    CMP #$0F                    ; 8C85
    BNE B15D_8C8F               ; 8C87
    LDA #$0F                    ; 8C89
    STA SND_CHN                 ; 8C8B
    RTS                         ; 8C8E
B15D_8C8F:
    CMP #$0C                    ; 8C8F
    BNE B15D_8C94               ; 8C91
    RTS                         ; 8C93
B15D_8C94:
    TAX                         ; 8C94
    LDA SndChanFlags+3          ; 8C95
    BMI B15D_8CD2               ; 8C98
    LDA B15D_952D,X             ; 8C9A
    LDX SndCurChannel           ; 8C9D
    CMP #$37                    ; 8CA0
    BCS PlayDmcSample           ; 8CA2
    JMP PlayDrumSound           ; 8CA4
B15D_8CA7:
    LDA SndChanFlags,X          ; 8CA7
    ORA #$80                    ; 8CAA
    STA SndChanFlags,X          ; 8CAC
    LDA (SndStreamPtr),Y        ; 8CAF
    AND #$0F                    ; 8CB1
    CMP #$04                    ; 8CB3
    BNE B15D_8CC0               ; 8CB5
    LDA #$03                    ; 8CB7
    STA SndDrumKitOffset        ; 8CB9
B15D_8CBC:
    INY                         ; 8CBC
    JMP B15D_8C4B               ; 8CBD
B15D_8CC0:
    CMP #$03                    ; 8CC0
    BNE B15D_8CC9               ; 8CC2
    LDA #$0F                    ; 8CC4
    STA SndDrumKitOffset        ; 8CC6
B15D_8CC9:
    BNE B15D_8CBC               ; 8CC9
    LDA #$1B                    ; 8CCB
    STA SndDrumKitOffset        ; 8CCD
    BNE B15D_8CBC               ; 8CD0
B15D_8CD2:
    TXA                         ; 8CD2
    CLC                         ; 8CD3
    ADC SndDrumKitOffset        ; 8CD4
    BNE B15D_8CE2               ; 8CD7
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 8CD9
    SBC #$35                    ; 8CDA
    STA SndCurSound             ; 8CDC
    LDA SndCurSound             ; 8CDF
B15D_8CE2:
    ASL A                       ; 8CE2
    ASL A                       ; 8CE3
    TAX                         ; 8CE4
    LDA #$0F                    ; 8CE5
    STA SND_CHN                 ; 8CE7
    LDA B15D_9781,X             ; 8CEA
    STA DMC_FREQ                ; 8CED
    LDA B15D_9782,X             ; 8CF0
    STA DMC_RAW                 ; 8CF3
    LDA B15D_9783,X             ; 8CF6
    STA DMC_START               ; 8CF9
    LDA B15D_9784,X             ; 8CFC
    STA DMC_LEN                 ; 8CFF
    LDA #$1F                    ; 8D02
    STA SND_CHN                 ; 8D04
    LDX #$03                    ; 8D07
    RTS                         ; 8D09
ParseCommandsFormat1:
; sound driver: channel data with flag bit 0 set: $F0-$FA note lengths, $FB-$FF RunStreamControl, high nibble 0 sets length/duty/sweep, other bytes notes
    LDA (SndStreamPtr),Y        ; 8D0A
    CMP #$E6                    ; 8D0C
    BCS B15D_8D13               ; 8D0E
    JMP B15D_8D28               ; 8D10
B15D_8D13:
    CMP #$F0                    ; 8D13
    BCC B15D_8D24               ; 8D15
    AND #$0F                    ; 8D17
    CMP #$0B                    ; 8D19
    BCC B15D_8D20               ; 8D1B
    JMP RunStreamControl        ; 8D1D
B15D_8D20:
    LDA (SndStreamPtr),Y        ; 8D20
    BNE B15D_8D28               ; 8D22
B15D_8D24:
    CPX #$05                    ; 8D24
    BEQ B15D_8D28               ; 8D26
B15D_8D28:
    AND #$F0                    ; 8D28
    CMP #$00                    ; 8D2A
    BNE B15D_8DA1               ; 8D2C
    LDA (SndStreamPtr),Y        ; 8D2E
    AND #$0F                    ; 8D30
    BNE B15D_8D37               ; 8D32
    JMP B15D_8DA1               ; 8D34
B15D_8D37:
    STA SndChanTempo,X          ; 8D37
    LDA SndChanFlags,X          ; 8D3A
    AND #$F9                    ; 8D3D
    STA SndChanFlags,X          ; 8D3F
    INY                         ; 8D42
    LDA (SndStreamPtr),Y        ; 8D43
    CPX #$02                    ; 8D45
    BEQ B15D_8D8F               ; 8D47
    CPX #$05                    ; 8D49
    BNE B15D_8D55               ; 8D4B
    LDA #$30                    ; 8D4D
    STA SndChanDuty,X           ; 8D4F
    JMP B15D_8D99               ; 8D52
B15D_8D55:
    STA SndChanDuty,X           ; 8D55
    INY                         ; 8D58
    LDA (SndStreamPtr),Y        ; 8D59
    CMP #$88                    ; 8D5B
    BEQ B15D_8D82               ; 8D5D
    LDA SndChanFlags,X          ; 8D5F
    ORA #$80                    ; 8D62
    STA SndChanFlags,X          ; 8D64
    LDA (SndStreamPtr),Y        ; 8D67
B15D_8D69:
    CPX #$04                    ; 8D69
    BNE B15D_8D70               ; 8D6B
    STA SndSweepCh4             ; 8D6D
B15D_8D70:
    JSR GetChannelRegOffset     ; 8D70
    BCS B15D_8D7B               ; 8D73
    STA SQ1_SWEEP,X             ; 8D75
    JSR ApuWriteDelay           ; 8D78
B15D_8D7B:
    LDX SndCurChannel           ; 8D7B
    INY                         ; 8D7E
B15D_8D7F:
    JMP ParseCommandsFormat1    ; 8D7F
B15D_8D82:
    LDA SndChanFlags,X          ; 8D82
    AND #$7F                    ; 8D85
    STA SndChanFlags,X          ; 8D87
    LDA #$7F                    ; 8D8A
    JMP B15D_8D69               ; 8D8C
B15D_8D8F:
    STA TRI_LINEAR              ; 8D8F
    JSR ApuWriteDelay           ; 8D92
    INY                         ; 8D95
    JMP ParseCommandsFormat1    ; 8D96
B15D_8D99:
    CMP #$00                    ; 8D99
    BNE B15D_8D7F               ; 8D9B
    INY                         ; 8D9D
    JMP ParseCommandsFormat1    ; 8D9E
B15D_8DA1:
    CPX #$05                    ; 8DA1
    BNE B15D_8DAC               ; 8DA3
    LDA (SndStreamPtr),Y        ; 8DA5
    CMP #$10                    ; 8DA7
    BNE B15D_8DAC               ; 8DA9
    INY                         ; 8DAB
B15D_8DAC:
    LDA SndChanTempo,X          ; 8DAC
    STA SndNoteTimer,X          ; 8DAF
    LDA (SndStreamPtr),Y        ; 8DB2
    CPX #$02                    ; 8DB4
    BEQ B15D_8DDB               ; 8DB6
    LSR A                       ; 8DB8
    LSR A                       ; 8DB9
    LSR A                       ; 8DBA
    LSR A                       ; 8DBB
    STA SndNoteLevel,X          ; 8DBC
    CPX #$05                    ; 8DBF
    BEQ B15D_8DCD               ; 8DC1
    LDA SndChanDuty,X           ; 8DC3
    AND #$10                    ; 8DC6
    BEQ B15D_8DF7               ; 8DC8
    LDA SndNoteLevel,X          ; 8DCA
B15D_8DCD:
    ORA SndChanDuty,X           ; 8DCD
B15D_8DD0:
    JSR GetChannelRegOffset     ; 8DD0
    BCS B15D_8DDB               ; 8DD3
    STA SQ1_VOL,X               ; 8DD5
    JSR ApuWriteDelay           ; 8DD8
B15D_8DDB:
    LDX SndCurChannel           ; 8DDB
    LDA (SndStreamPtr),Y        ; 8DDE
    AND #$0F                    ; 8DE0
    CPX #$05                    ; 8DE2
    BEQ B15D_8DEF               ; 8DE4
    STA SndPeriod+1             ; 8DE6
    LDA (SndStreamPtr),Y        ; 8DE8
    BEQ B15D_8DEF               ; 8DEA
    INY                         ; 8DEC
    LDA (SndStreamPtr),Y        ; 8DED
B15D_8DEF:
    STA SndPeriod               ; 8DEF
    JSR WriteChannelPeriod      ; 8DF1
    JMP SetTrackPointerAfterY   ; 8DF4
B15D_8DF7:
    LDA SndChanDuty,X           ; 8DF7
    JMP B15D_8DD0               ; 8DFA
StartTriangleNote:
; sound driver: triangle linear counter from the command's low nibble times the channel setting (capped) to $4008, then SetNotePeriod
    LDA (SndStreamPtr),Y        ; 8DFD
    AND #$0F                    ; 8DFF
    TAX                         ; 8E01
    INX                         ; 8E02
    LDA #$00                    ; 8E03
    STA SndTriangleTick         ; 8E05
    LDA SndNoteLevel+2          ; 8E08
    STA SndPtr                  ; 8E0B
    BEQ B15D_8E26               ; 8E0D
    CMP #$80                    ; 8E0F
    BCS B15D_8E3D               ; 8E11
    INC SndPtr                  ; 8E13
    LDA SndPtr                  ; 8E15
B15D_8E17:
    DEX                         ; 8E17
    BEQ B15D_8E22               ; 8E18
    CLC                         ; 8E1A
    ADC SndPtr                  ; 8E1B
    BCS B15D_8E26               ; 8E1D
    JMP B15D_8E17               ; 8E1F
B15D_8E22:
    CMP #$80                    ; 8E22
    BCC B15D_8E28               ; 8E24
B15D_8E26:
    LDA #$90                    ; 8E26
B15D_8E28:
    STA TRI_LINEAR              ; 8E28
    JSR ApuWriteDelay           ; 8E2B
    STA SndTriLinear            ; 8E2E
    LDX SndCurChannel           ; 8E31
    LDA SndChanMode,X           ; 8E34
    BPL B15D_8E3A               ; 8E37
    RTS                         ; 8E39
B15D_8E3A:
    JMP SetNotePeriod           ; 8E3A
B15D_8E3D:
    SEC                         ; 8E3D
    SBC #$80                    ; 8E3E
    JMP B15D_8E28               ; 8E40
B15D_8E43:
    LDA #$01                    ; 8E43
    STA SndVolEnvDelay,X        ; 8E45
    LDA SndNoteLevel,X          ; 8E48
    JSR SetChannelVolume        ; 8E4B
    LDA SndVolEnvelope,X        ; 8E4E
    AND #$0F                    ; 8E51
    STA SndVolEnvStep,X         ; 8E53
    LDA SndChanFlags,X          ; 8E56
    AND #$BB                    ; 8E59
    ORA #$02                    ; 8E5B
    STA SndChanFlags,X          ; 8E5D
    LDA SndChanMode,X           ; 8E60
    AND #$DF                    ; 8E63
    STA SndChanMode,X           ; 8E65
    JMP SetNotePeriod           ; 8E68
SetAltDutyFlagFromBit0:
; sound driver: clears bit 5 of the channel's mode byte and sets it again when bit 0 of its release setting is set
    LDA SndChanMode,X           ; 8E6B
    AND #$DF                    ; 8E6E
    STA SndChanMode,X           ; 8E70
    LDA SndAltDuty,X            ; 8E73
    LSR A                       ; 8E76
    BCC B15D_8E81               ; 8E77
    LDA SndChanMode,X           ; 8E79
    ORA #$20                    ; 8E7C
    STA SndChanMode,X           ; 8E7E
B15D_8E81:
    RTS                         ; 8E81
B15D_8E82:
    AND #$7F                    ; 8E82
    STA SndScratch              ; 8E84
    TXA                         ; 8E86
    SEC                         ; 8E87
    SBC SndScratch              ; 8E88
    BCS B15D_8EF4               ; 8E8A
    SEC                         ; 8E8C
    SBC #$E8                    ; 8E8D
    TAX                         ; 8E8F
    LDA B15D_955B,X             ; 8E90
    STA SndPeriod               ; 8E93
    INX                         ; 8E95
    LDA B15D_955B,X             ; 8E96
    STA SndPeriod+1             ; 8E99
    JMP B15D_8F00               ; 8E9B
StartNote:
; sound driver: note byte: SetNoteLengthFromCommand; StartTriangleNote for channel 2, else restart the volume envelope; then SetNotePeriod
    JSR SetNoteLengthFromCommand; 8E9E
    CPX #$02                    ; 8EA1
    BNE B15D_8EA8               ; 8EA3
    JMP StartTriangleNote       ; 8EA5
B15D_8EA8:
    JSR SetAltDutyFlagFromBit0  ; 8EA8
    LDA SndVolEnvelope,X        ; 8EAB
    BMI B15D_8E43               ; 8EAE
    LDA #$00                    ; 8EB0
    STA SndVolumeDrop,X         ; 8EB2
    STA SndVolEnvStep,X         ; 8EB5
    STA SndVolEnvLoopStep,X     ; 8EB8
    STA SndVolEnvLoopCount,X    ; 8EBB
    STA SndVolEnvDelay,X        ; 8EBE
    INC SndVolEnvDelay,X        ; 8EC1
    STY SndScratch              ; 8EC4
    JSR StepVolumeEnvelope      ; 8EC6
    LDY SndScratch              ; 8EC9
    LDA SndChanFlags,X          ; 8ECB
    AND #$B9                    ; 8ECE
    STA SndChanFlags,X          ; 8ED0
    LDA SndChanMode,X           ; 8ED3
    AND #$DF                    ; 8ED6
    STA SndChanMode,X           ; 8ED8
SetNotePeriod:
; sound driver: high nibble of the note byte (+ transpose) indexes the period table, shifted right for the octave; kept as base period, pitch envelope, WriteChannelPeriod, SetTrackPointerAfterY
    LDA (SndStreamPtr),Y        ; 8EDB
    AND #$F0                    ; 8EDD
    LSR A                       ; 8EDF
    LSR A                       ; 8EE0
    LSR A                       ; 8EE1
    TAX                         ; 8EE2
    TYA                         ; 8EE3
    PHA                         ; 8EE4
    LDY SndCurChannel           ; 8EE5
    LDA SndTranspose,Y          ; 8EE8
    BEQ B15D_8EF5               ; 8EEB
    BMI B15D_8E82               ; 8EED
    TXA                         ; 8EEF
    CLC                         ; 8EF0
    ADC SndTranspose,Y          ; 8EF1
B15D_8EF4:
    TAX                         ; 8EF4
B15D_8EF5:
    LDA B15D_9573,X             ; 8EF5
    STA SndPeriod               ; 8EF8
    INX                         ; 8EFA
    LDA B15D_9573,X             ; 8EFB
    STA SndPeriod+1             ; 8EFE
B15D_8F00:
    PLA                         ; 8F00
    TAY                         ; 8F01
    LDX SndCurChannel           ; 8F02
    LDA SndOctave,X             ; 8F05
    TAX                         ; 8F08
B15D_8F09:
    CPX #$05                    ; 8F09
    BEQ B15D_8F14               ; 8F0B
    LSR SndPeriod+1             ; 8F0D
    ROR SndPeriod               ; 8F0F
    INX                         ; 8F11
    BNE B15D_8F09               ; 8F12
B15D_8F14:
    LDX SndCurChannel           ; 8F14
    LDA SndPeriod               ; 8F17
    STA SndNotePeriodLo,X       ; 8F19
    LDA SndPeriod+1             ; 8F1C
    STA SndNotePeriodHi,X       ; 8F1E
    CPX #$02                    ; 8F21
    BEQ B15D_8F40               ; 8F23
    LDA SndEchoMode,X           ; 8F25
    BMI B15D_8F2D               ; 8F28
    JSR StorePeriodHistory      ; 8F2A
B15D_8F2D:
    LDA SndChanMode,X           ; 8F2D
    AND #$10                    ; 8F30
    BEQ B15D_8F40               ; 8F32
    LDA SndPitchEnvDelaySet,X   ; 8F34
    BNE B15D_8F40               ; 8F37
    TYA                         ; 8F39
    PHA                         ; 8F3A
    JSR StepPitchEnvelope       ; 8F3B
    PLA                         ; 8F3E
    TAY                         ; 8F3F
B15D_8F40:
    JSR WriteChannelPeriod      ; 8F40
    JMP SetTrackPointerAfterY   ; 8F43
WriteChannelPeriod:
; sound driver: ApplyPeriodOffset, then the period to the channel's APU timer registers (the high byte only when it changed)
    CPX #$05                    ; 8F46
    BEQ ForceWriteChannelPeriod ; 8F48
    JSR ApplyPeriodOffset       ; 8F4A
    CPX #$02                    ; 8F4D
    BEQ ForceWriteChannelPeriod ; 8F4F
    LDA SndChanMode,X           ; 8F51
    AND #$10                    ; 8F54
    BEQ B15D_8F60               ; 8F56
    LDA SndPitchEnvDelay,X      ; 8F58
    CMP #$FF                    ; 8F5B
    BNE B15D_8F60               ; 8F5D
    RTS                         ; 8F5F
B15D_8F60:
    LDA SndPeriod+1             ; 8F60
    CMP SndPeriodHiLast,X       ; 8F62
    BNE B15D_8F79               ; 8F65
    LDA SndChanFlags,X          ; 8F67
    AND #$81                    ; 8F6A
    CMP #$81                    ; 8F6C
    BEQ ForceWriteChannelPeriod ; 8F6E
    LDA SndChanDuty,X           ; 8F70
    AND #$10                    ; 8F73
    BNE B15D_8F89               ; 8F75
ForceWriteChannelPeriod:
; sound driver: second half of WriteChannelPeriod without the unchanged-high-byte test; called with a period taken from the period history
    LDA SndPeriod+1             ; 8F77
B15D_8F79:
    STA SndPeriodHiLast,X       ; 8F79
    ORA #$08                    ; 8F7C
    JSR GetChannelRegOffset     ; 8F7E
    BCS B15D_8F89               ; 8F81
    STA SQ1_HI,X                ; 8F83
    JSR ApuWriteDelay           ; 8F86
B15D_8F89:
    LDA SndPeriod               ; 8F89
    LDX SndCurChannel           ; 8F8B
    CPX #$02                    ; 8F8E
    BCS B15D_8F95               ; 8F90
    STA SndPeriodLoLast,X       ; 8F92
B15D_8F95:
    JSR GetChannelRegOffset     ; 8F95
    BCS B15D_8FA0               ; 8F98
    STA SQ1_LO,X                ; 8F9A
    JSR ApuWriteDelay           ; 8F9D
B15D_8FA0:
    LDX SndCurChannel           ; 8FA0
    RTS                         ; 8FA3
StorePeriodHistory:
; sound driver: period into the channel's four-entry ring at the current index (all four when flagged), index + 1 mod 4
    STY SndPtr                  ; 8FA4
    LDA SndPeriodHistIndex,X    ; 8FA6
    CPX #$01                    ; 8FA9
    BNE B15D_8FAF               ; 8FAB
    ORA #$04                    ; 8FAD
B15D_8FAF:
    TAY                         ; 8FAF
    LDA SndPeriod+1             ; 8FB0
    STA SndPeriodHistHi,Y       ; 8FB2
    LDA SndPeriod               ; 8FB5
    STA SndPeriodHistLo,Y       ; 8FB7
    LDA SndEchoMode,X           ; 8FBA
    AND #$40                    ; 8FBD
    BEQ B15D_8FDC               ; 8FBF
    LDA SndEchoMode,X           ; 8FC1
    AND #$BF                    ; 8FC4
    STA SndEchoMode,X           ; 8FC6
    LDA #$03                    ; 8FC9
    STA SndScratch              ; 8FCB
B15D_8FCD:
    INY                         ; 8FCD
    LDA SndPeriod+1             ; 8FCE
    STA SndPeriodHistHi,Y       ; 8FD0
    LDA SndPeriod               ; 8FD3
    STA SndPeriodHistLo,Y       ; 8FD5
    DEC SndScratch              ; 8FD8
    BNE B15D_8FCD               ; 8FDA
B15D_8FDC:
    LDY SndPtr                  ; 8FDC
    INC SndPeriodHistIndex,X    ; 8FDE
    LDA SndPeriodHistIndex,X    ; 8FE1
    AND #$03                    ; 8FE4
    STA SndPeriodHistIndex,X    ; 8FE6
    RTS                         ; 8FE9
ApplyPeriodOffset:
; sound driver: adds (offset bit 7 set) or subtracts the channel's fine-tune offset to/from the period temp
    LDA SndPeriodOffset,X       ; 8FEA
    STA SndPtr                  ; 8FED
    BEQ B15D_9002               ; 8FEF
    BPL B15D_9003               ; 8FF1
    AND #$7F                    ; 8FF3
    STA SndPtr                  ; 8FF5
    LDA SndPeriod               ; 8FF7
    CLC                         ; 8FF9
    ADC SndPtr                  ; 8FFA
    STA SndPeriod               ; 8FFC
    BCC B15D_9002               ; 8FFE
    INC SndPeriod+1             ; 9000
B15D_9002:
    RTS                         ; 9002
B15D_9003:
    LDA SndPeriod               ; 9003
    SEC                         ; 9005
    SBC SndPtr                  ; 9006
    STA SndPeriod               ; 9008
    BCS B15D_900E               ; 900A
    DEC SndPeriod+1             ; 900C
B15D_900E:
    RTS                         ; 900E
B15D_900F:
    JSR SetTrackPointerAfterY   ; 900F
    DEY                         ; 9012
    JMP PlayDrumNote            ; 9013
SetNoteLengthFromCommand:
; low nibble of the current command byte times the channel's base length -> note timer
    LDA (SndStreamPtr),Y        ; 9016
    AND #$0F                    ; 9018
SetNoteLength:
; sound driver: note timer = base length times A (A = 0: once); resets the pitch envelope; squares also get the release point (ScaleNoteLength)
    STA SndPtr                  ; 901A
    BEQ B15D_902B               ; 901C
    LDA SndChanTempo,X          ; 901E
B15D_9021:
    CLC                         ; 9021
    ADC SndChanTempo,X          ; 9022
    DEC SndPtr                  ; 9025
    BNE B15D_9021               ; 9027
    BEQ B15D_902E               ; 9029
B15D_902B:
    LDA SndChanTempo,X          ; 902B
B15D_902E:
    STA SndNoteTimer,X          ; 902E
    CPX #$02                    ; 9031
    BCS B15D_9050               ; 9033
    LDA SndChanMode,X           ; 9035
    AND #$10                    ; 9038
    BEQ B15D_9050               ; 903A
    LDA SndPitchEnvDelaySet,X   ; 903C
    STA SndPitchEnvDelay,X      ; 903F
    INC SndPitchEnvDelay,X      ; 9042
    LDA #$00                    ; 9045
    STA SndPitchEnvStep,X       ; 9047
    STA SndPitchEnvLoopCount,X  ; 904A
    STA SndPitchEnvLoopStep,X   ; 904D
B15D_9050:
    CPX #$02                    ; 9050
    BEQ B15D_9066               ; 9052
    CPX #$03                    ; 9054
    BEQ B15D_900F               ; 9056
    LDA SndReleaseFraction,X    ; 9058
    JSR ScaleNoteLength         ; 905B
    STA SndReleaseTime,X        ; 905E
    LDA #$01                    ; 9061
    STA SndFadeTimer,X          ; 9063
B15D_9066:
    RTS                         ; 9066
ScaleNoteLength:
; A & $0F times the note timer, divided by 16
    AND #$0F                    ; 9067
    STA SndPtr                  ; 9069
    LDA #$00                    ; 906B
    STA SndScratch              ; 906D
    STA SndScratch+1            ; 906F
B15D_9071:
    DEC SndPtr                  ; 9071
    BMI B15D_9083               ; 9073
    CLC                         ; 9075
    LDA SndNoteTimer,X          ; 9076
    ADC SndScratch              ; 9079
    STA SndScratch              ; 907B
    BCC B15D_9071               ; 907D
    INC SndScratch+1            ; 907F
    BNE B15D_9071               ; 9081
B15D_9083:
    ASL A                       ; 9083
    ROL SndScratch+1            ; 9084
    ASL A                       ; 9086
    ROL SndScratch+1            ; 9087
    ASL A                       ; 9089
    ROL SndScratch+1            ; 908A
    ASL A                       ; 908C
    ROL SndScratch+1            ; 908D
    LDA SndScratch+1            ; 908F
    RTS                         ; 9091
GetChannelRegOffset:
; X = channel -> APU register offset from a table (0,4,8,C,0,C); always returns with carry clear
    PHA                         ; 9092
    CPX #$00                    ; 9093
    BEQ B15D_909E               ; 9095
B15D_9097:
    CLC                         ; 9097
B15D_9098:
    LDA B15D_9539,X             ; 9098
    TAX                         ; 909B
    PLA                         ; 909C
    RTS                         ; 909D
B15D_909E:
    LDA SndChanSound+4          ; 909E
    BEQ B15D_9097               ; 90A1
    SEC                         ; 90A3
    BNE B15D_9098               ; 90A4
B15D_90A6:
    JSR SetNoteLength           ; 90A6
    LDA #$00                    ; 90A9
    CPX #$02                    ; 90AB
    BNE B15D_90B5               ; 90AD
    JSR SilenceTriangle         ; 90AF
    JMP B15D_90C2               ; 90B2
B15D_90B5:
    LDA #$30                    ; 90B5
    JSR GetChannelRegOffset     ; 90B7
    BCS B15D_90C2               ; 90BA
    STA SQ1_VOL,X               ; 90BC
    JSR ApuWriteDelay           ; 90BF
B15D_90C2:
    LDX SndCurChannel           ; 90C2
    LDA SndChanFlags,X          ; 90C5
    ORA #$40                    ; 90C8
    STA SndChanFlags,X          ; 90CA
    JMP SetTrackPointerAfterY   ; 90CD
B15D_90D0:
    STA SndChanTempo,X          ; 90D0
    INY                         ; 90D3
    LDA (SndStreamPtr),Y        ; 90D4
    CPX #$02                    ; 90D6
    BEQ B15D_912F               ; 90D8
    AND #$F0                    ; 90DA
    STA SndChanDuty,X           ; 90DC
    LDA (SndStreamPtr),Y        ; 90DF
    AND #$0F                    ; 90E1
    STA SndNoteLevel,X          ; 90E3
    INY                         ; 90E6
    LDA (SndStreamPtr),Y        ; 90E7
    AND #$40                    ; 90E9
    BNE B15D_90F2               ; 90EB
    LDA (SndStreamPtr),Y        ; 90ED
    JMP B15D_90FE               ; 90EF
B15D_90F2:
    LDA SndChanMode,X           ; 90F2
    ORA #$80                    ; 90F5
    STA SndChanMode,X           ; 90F7
    LDA (SndStreamPtr),Y        ; 90FA
    AND #$BF                    ; 90FC
B15D_90FE:
    STA SndVolEnvelope,X        ; 90FE
    BPL B15D_9107               ; 9101
    LDA #$00                    ; 9103
    BEQ B15D_910A               ; 9105
B15D_9107:
    LDA SndNoteLevel,X          ; 9107
B15D_910A:
    STA SndVolumeLimit,X        ; 910A
    INY                         ; 910D
B15D_910E:
    LDA (SndStreamPtr),Y        ; 910E
    AND #$0F                    ; 9110
    STA SndReleaseFraction,X    ; 9112
    LDA (SndStreamPtr),Y        ; 9115
    LSR A                       ; 9117
    LSR A                       ; 9118
    LSR A                       ; 9119
    LSR A                       ; 911A
    STA SndFadeRate,X           ; 911B
    LDA SndFadeRate,X           ; 911E
    BNE B15D_9128               ; 9121
    LDA #$01                    ; 9123
    STA SndFadeRate,X           ; 9125
B15D_9128:
    STA SndFadeTimer,X          ; 9128
    INY                         ; 912B
    JMP ParseCommandsFormat0    ; 912C
B15D_912F:
    STA SndNoteLevel+2          ; 912F
    INY                         ; 9132
    JMP ParseCommandsFormat0    ; 9133
B15D_9136:
    STA SndPtr                  ; 9136
    LDA SndChanMode,X           ; 9138
    AND #$7F                    ; 913B
    STA SndChanMode,X           ; 913D
    LDA SndPtr                  ; 9140
    CMP #$06                    ; 9142
    BCS B15D_914D               ; 9144
    STA SndOctave,X             ; 9146
    INY                         ; 9149
    JMP ParseCommandsFormat0    ; 914A
B15D_914D:
    AND #$0F                    ; 914D
    SEC                         ; 914F
    SBC #$06                    ; 9150
    ASL A                       ; 9152
    TAX                         ; 9153
    LDA B15D_9165,X             ; 9154
    STA SndPtr                  ; 9157
    INX                         ; 9159
    LDA B15D_9165,X             ; 915A
    STA SndPtr+1                ; 915D
    LDX SndCurChannel           ; 915F
    JMP (SndPtr)                ; 9162
B15D_9165:
; data region $2BB165-$2BB178 (table): sound command jump table: 10 words, index (command & $0F) - 6 for $E6-$EF (code at $914D)
    .addr B15D_9179             ; 9165
    .addr B15D_9190             ; 9167
    .addr B15D_91A2             ; 9169
    .addr B15D_91A6             ; 916B
    .addr B15D_91D8             ; 916D
    .addr B15D_91EB             ; 916F
    .addr B15D_923B             ; 9171
    .addr B15D_926B             ; 9173
    .addr B15D_9278             ; 9175
    .addr B15D_926B             ; 9177
B15D_9179:
; data region $2BB179-$2BB1A5 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $914D
    INY                         ; 9179
    LDA (SndStreamPtr),Y        ; 917A
    STA SndChanTempo,X          ; 917C
    LDA SndChanMode,X           ; 917F
    BPL B15D_918C               ; 9182
    LDA SndChanTempo,X          ; 9184
    AND #$0F                    ; 9187
    STA SndChanTempo,X          ; 9189
B15D_918C:
    INY                         ; 918C
    JMP ParseCommandsFormat0    ; 918D
B15D_9190:
    INY                         ; 9190
    LDA (SndStreamPtr),Y        ; 9191
    STA SndVolEnvelope,X        ; 9193
    LDA SndChanMode,X           ; 9196
    AND #$7F                    ; 9199
    STA SndChanMode,X           ; 919B
    INY                         ; 919E
    JMP ParseCommandsFormat0    ; 919F
B15D_91A2:
    INY                         ; 91A2
    JMP B15D_910E               ; 91A3
B15D_91A6:
    INY                         ; 91A6
    LDA (SndStreamPtr),Y        ; 91A7
    BEQ B15D_91C0               ; 91A9
    AND #$0F                    ; 91AB
    BEQ B15D_91D0               ; 91AD
    LDA (SndStreamPtr),Y        ; 91AF
    STA SndAltDuty,X            ; 91B1
    LDA SndChanMode,X           ; 91B4
    ORA #$20                    ; 91B7
    STA SndChanMode,X           ; 91B9
B15D_91BC:
    INY                         ; 91BC
    JMP ParseCommandsFormat0    ; 91BD
B15D_91C0:
    LDA SndChanMode,X           ; 91C0
    AND #$DF                    ; 91C3
    STA SndChanMode,X           ; 91C5
    LDA #$00                    ; 91C8
    STA SndAltDuty,X            ; 91CA
    JMP B15D_91BC               ; 91CD
B15D_91D0:
    LDA (SndStreamPtr),Y        ; 91D0
    STA SndChanDuty,X           ; 91D2
    JMP B15D_91BC               ; 91D5
B15D_91D8:
    INY                         ; 91D8
    LDA (SndStreamPtr),Y        ; 91D9
    BMI B15D_91E5               ; 91DB
    ASL A                       ; 91DD
B15D_91DE:
    STA SndTranspose,X          ; 91DE
    INY                         ; 91E1
    JMP ParseCommandsFormat0    ; 91E2
B15D_91E5:
    ASL A                       ; 91E5
    ORA #$80                    ; 91E6
    JMP B15D_91DE               ; 91E8
B15D_91EB:
; data region $2BB1EB-$2BB286 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $914D
    INY                         ; 91EB
    LDA (SndStreamPtr),Y        ; 91EC
    BEQ B15D_922F               ; 91EE
    SEC                         ; 91F0
    SBC #$50                    ; 91F1
    STA SndPitchEnvelope,X      ; 91F3
    LDA SndChanMode,X           ; 91F6
    ORA #$10                    ; 91F9
    STA SndChanMode,X           ; 91FB
    INY                         ; 91FE
    LDA (SndStreamPtr),Y        ; 91FF
    AND #$F0                    ; 9201
    LSR A                       ; 9203
    LSR A                       ; 9204
    LSR A                       ; 9205
    LSR A                       ; 9206
    CMP #$00                    ; 9207
    BEQ B15D_9221               ; 9209
    STA SndPtr                  ; 920B
    DEC SndPtr                  ; 920D
    BEQ B15D_921E               ; 920F
    LDA SndChanTempo,X          ; 9211
    CLC                         ; 9214
B15D_9215:
    ADC SndChanTempo,X          ; 9215
    DEC SndPtr                  ; 9218
    BNE B15D_9215               ; 921A
    BEQ B15D_9221               ; 921C
B15D_921E:
    LDA SndChanTempo,X          ; 921E
B15D_9221:
    STA SndPitchEnvDelaySet,X   ; 9221
    LDA (SndStreamPtr),Y        ; 9224
    AND #$0F                    ; 9226
    STA SndPitchEnvScale,X      ; 9228
    INY                         ; 922B
    JMP ParseCommandsFormat0    ; 922C
B15D_922F:
    LDA SndChanMode,X           ; 922F
    AND #$EF                    ; 9232
    STA SndChanMode,X           ; 9234
    INY                         ; 9237
    JMP ParseCommandsFormat0    ; 9238
B15D_923B:
    INY                         ; 923B
    LDA SndChanMode,X           ; 923C
    BPL B15D_9249               ; 923F
    LDA (SndStreamPtr),Y        ; 9241
    AND #$0F                    ; 9243
    BEQ B15D_9264               ; 9245
    BNE B15D_924D               ; 9247
B15D_9249:
    LDA (SndStreamPtr),Y        ; 9249
    BEQ B15D_9264               ; 924B
B15D_924D:
    CMP #$04                    ; 924D
    BCC B15D_9256               ; 924F
    SEC                         ; 9251
    SBC #$03                    ; 9252
    ORA #$10                    ; 9254
B15D_9256:
    ORA #$40                    ; 9256
    STA SndEchoMode,X           ; 9258
    LDA #$00                    ; 925B
    STA SndPeriodHistIndex,X    ; 925D
B15D_9260:
    INY                         ; 9260
    JMP ParseCommandsFormat0    ; 9261
B15D_9264:
    LDA #$80                    ; 9264
    STA SndEchoMode,X           ; 9266
    BNE B15D_9260               ; 9269
B15D_926B:
    INY                         ; 926B
    LDA (SndStreamPtr),Y        ; 926C
    STA SndPeriodOffset,X       ; 926E
    LDA SndChanFlags,X          ; 9271
    INY                         ; 9274
    JMP ParseCommandsFormat0    ; 9275
B15D_9278:
    INY                         ; 9278
    LDA (SndStreamPtr),Y        ; 9279
    STA SndFrameDivider         ; 927B
    LDA #$00                    ; 927E
    STA SndFrameDivCount        ; 9280
    INY                         ; 9283
    JMP ParseCommandsFormat0    ; 9284
B15D_9287:
    LDA SndLoopStartLo,X        ; 9287
    STA SndStreamLo,X           ; 928A
    LDA SndLoopStartHi,X        ; 928D
    STA SndStreamHi,X           ; 9290
    JMP B15D_92C9               ; 9293
B15D_9296:
    INY                         ; 9296
    LDA (SndStreamPtr),Y        ; 9297
    CMP #$FF                    ; 9299
    BNE B15D_92BF               ; 929B
    INY                         ; 929D
    LDA (SndStreamPtr),Y        ; 929E
    STA SndStreamLo,X           ; 92A0
    STA SndPtr                  ; 92A3
    INY                         ; 92A5
    LDA (SndStreamPtr),Y        ; 92A6
    STA SndStreamHi,X           ; 92A8
    STA SndStreamPtr+1          ; 92AB
    LDA SndPtr                  ; 92AD
    STA SndStreamPtr            ; 92AF
    LDY #$00                    ; 92B1
B15D_92B3:
    LDA SndChanFlags,X          ; 92B3
    LSR A                       ; 92B6
    BCS B15D_92BC               ; 92B7
    JMP ParseCommandsFormat0    ; 92B9
B15D_92BC:
    JMP ParseCommandsFormat1    ; 92BC
B15D_92BF:
    INC SndLoopCount,X          ; 92BF
    CMP SndLoopCount,X          ; 92C2
    BEQ B15D_92D7               ; 92C5
    BCS B15D_9287               ; 92C7
B15D_92C9:
    LDY #$00                    ; 92C9
    LDA SndStreamLo,X           ; 92CB
    STA SndStreamPtr            ; 92CE
    LDA SndStreamHi,X           ; 92D0
    STA SndStreamPtr+1          ; 92D3
    BNE B15D_92B3               ; 92D5
B15D_92D7:
    LDA #$00                    ; 92D7
    STA SndLoopCount,X          ; 92D9
    LDA SndChanFlags,X          ; 92DC
    AND #$F7                    ; 92DF
    STA SndChanFlags,X          ; 92E1
    INY                         ; 92E4
    TYA                         ; 92E5
    CLC                         ; 92E6
    ADC SndStreamPtr            ; 92E7
    STA SndStreamPtr            ; 92E9
    LDA #$00                    ; 92EB
    TAY                         ; 92ED
    ADC SndStreamPtr+1          ; 92EE
    STA SndStreamPtr+1          ; 92F0
    LDA SndChanFlags,X          ; 92F2
    LSR A                       ; 92F5
    BCS B15D_92FB               ; 92F6
    JMP ParseCommandsFormat0    ; 92F8
B15D_92FB:
    LDA SndChanFlags,X          ; 92FB
    AND #$FB                    ; 92FE
    STA SndChanFlags,X          ; 9300
    JMP ParseCommandsFormat1    ; 9303
RunStreamControl:
; sound driver: control commands $xB set loop point, $xC clear call flag, $xD call/return, $xE repeat or jump ($FF + address), $xF end (EndChannelTrack); lower ones set the attenuation
    CMP #$0E                    ; 9306
    BEQ B15D_9296               ; 9308
    BCC B15D_930F               ; 930A
    JMP EndChannelTrack         ; 930C
B15D_930F:
    CMP #$0D                    ; 930F
    BEQ B15D_934C               ; 9311
    CMP #$0C                    ; 9313
    BEQ B15D_9340               ; 9315
    CMP #$0B                    ; 9317
    BEQ B15D_9326               ; 9319
    LDA (SndStreamPtr),Y        ; 931B
    AND #$0F                    ; 931D
    STA SndVolumeLimit,X        ; 931F
    INY                         ; 9322
    JMP ParseCommandsFormat0    ; 9323
B15D_9326:
    INY                         ; 9326
    TYA                         ; 9327
    CLC                         ; 9328
    ADC SndStreamPtr            ; 9329
    STA SndLoopStartLo,X        ; 932B
    LDA #$00                    ; 932E
    ADC SndStreamPtr+1          ; 9330
    STA SndLoopStartHi,X        ; 9332
    LDA SndChanFlags,X          ; 9335
    ORA #$08                    ; 9338
    STA SndChanFlags,X          ; 933A
    JMP RunSoundStream          ; 933D
B15D_9340:
    INY                         ; 9340
    LDA SndChanFlags,X          ; 9341
    AND #$DF                    ; 9344
    STA SndChanFlags,X          ; 9346
    JMP RunSoundStream          ; 9349
B15D_934C:
    LDA SndChanFlags,X          ; 934C
    AND #$20                    ; 934F
    BEQ B15D_9356               ; 9351
    JMP B15D_9374               ; 9353
B15D_9356:
    JSR ReadTrackJumpPointer    ; 9356
    INY                         ; 9359
    TYA                         ; 935A
    CLC                         ; 935B
    ADC SndStreamPtr            ; 935C
    STA SndReturnLo,X           ; 935E
    LDA #$00                    ; 9361
    TAY                         ; 9363
    ADC SndStreamPtr+1          ; 9364
    STA SndReturnHi,X           ; 9366
    LDA SndChanFlags,X          ; 9369
    ORA #$20                    ; 936C
    STA SndChanFlags,X          ; 936E
    JMP B15D_92C9               ; 9371
B15D_9374:
    LDA SndReturnLo,X           ; 9374
    STA SndStreamPtr            ; 9377
    LDA SndReturnHi,X           ; 9379
    STA SndStreamPtr+1          ; 937C
    LDA SndChanFlags,X          ; 937E
    AND #$DF                    ; 9381
    STA SndChanFlags,X          ; 9383
    LDY #$00                    ; 9386
    JMP RunSoundStream          ; 9388
EndChannelTrack:
; clear the channel's sound number and jump to its end routine from a table
    LDA SndChanSound,X          ; 938B
    STA SndScratch              ; 938E
    LDA #$00                    ; 9390
    STA SndChanSound,X          ; 9392
    TXA                         ; 9395
    ASL A                       ; 9396
    TAX                         ; 9397
    LDA B15D_9547,X             ; 9398
    STA SndPtr                  ; 939B
    INX                         ; 939D
    LDA B15D_9547,X             ; 939E
    STA SndPtr+1                ; 93A1
    LDX SndCurChannel           ; 93A3
    JMP (SndPtr)                ; 93A6
B15D_93A9:
    LDA #$30                    ; 93A9
    JSR GetChannelRegOffset     ; 93AB
    BCS B15D_93B6               ; 93AE
    STA SQ1_VOL,X               ; 93B0
    JSR ApuWriteDelay           ; 93B3
B15D_93B6:
    LDX SndCurChannel           ; 93B6
    RTS                         ; 93B9
SilenceTriangle:
; $4015 = $0B, $4008 = 0, $4015 = $0F
    LDA #$0B                    ; 93BA
    STA SND_CHN                 ; 93BC
    LDA #$00                    ; 93BF
    STA TRI_LINEAR              ; 93C1
    LDA #$0F                    ; 93C4
    STA SND_CHN                 ; 93C6
    RTS                         ; 93C9
B15D_93CA:
    LDX SndCurRegOffset         ; 93CA
    LDA #$30                    ; 93CD
    STA SQ1_VOL,X               ; 93CF
    JSR ApuWriteDelay           ; 93D2
    LDA #$7F                    ; 93D5
    STA SQ1_SWEEP,X             ; 93D7
    JSR ApuWriteDelay           ; 93DA
    LDA SndChanFlags+4          ; 93DD
    AND #$F9                    ; 93E0
    STA SndChanFlags+4          ; 93E2
    STX SndStoppedReg           ; 93E5
    LDA SndChanSound,X          ; 93E8
    BEQ B15D_93F3               ; 93EB
    LDY SndCurRegOffset         ; 93ED
    JSR RestoreMusicChannel     ; 93F0
B15D_93F3:
    LDX SndCurChannel           ; 93F3
    RTS                         ; 93F6
B15D_93F7:
; data region $2BB3F7-$2BB3F7 (code): bank 15D $93F7: the opcode of LDA #$30 at $93F7 (LDA #$30 / STA $400C / JSR $941D / RTS, the rest is the next line): entry 3, the noise channel, of the per-channel end-of-sound jump table $9547 (.word $93F7 at $954D), read by LDA $9547,X at $9398/$939E with X = channel * 2. Its only read flag is the dummy read after the RTS at $93F6
    LDA #$30                    ; 93F7
    STA NOISE_VOL               ; 93F9
    JSR ApuWriteDelay           ; 93FC
    RTS                         ; 93FF
SetTrackPointerAfterY:
; channel data pointer = command pointer + Y + 1
    INY                         ; 9400
    TYA                         ; 9401
    CLC                         ; 9402
    ADC SndStreamPtr            ; 9403
    STA SndStreamLo,X           ; 9405
    LDA #$00                    ; 9408
    ADC SndStreamPtr+1          ; 940A
    STA SndStreamHi,X           ; 940C
    RTS                         ; 940F
ReadTrackJumpPointer:
; channel data pointer = the word at command pointer + Y + 1
    INY                         ; 9410
    LDA (SndStreamPtr),Y        ; 9411
    STA SndStreamLo,X           ; 9413
    INY                         ; 9416
    LDA (SndStreamPtr),Y        ; 9417
    STA SndStreamHi,X           ; 9419
    RTS                         ; 941C
ApuWriteDelay:
; ten NOPs; called after APU register writes
    NOP                         ; 941D
    NOP                         ; 941E
    NOP                         ; 941F
    NOP                         ; 9420
    NOP                         ; 9421
    NOP                         ; 9422
    NOP                         ; 9423
    NOP                         ; 9424
    NOP                         ; 9425
    NOP                         ; 9426
    RTS                         ; 9427
UpdateSound:
; sound driver entry, called from the NMI: UpdatePowerControls; sound request byte ($FF none, $FE stop all, else PlayRequestedSound); UpdateSoundChannels
    JSR UpdatePowerControls     ; 9428
    LDA SndRequest              ; 942B
    CMP #$FF                    ; 942E
    BEQ B15D_943E               ; 9430
    CMP #$FE                    ; 9432
    BEQ B15D_9442               ; 9434
    JSR PlayRequestedSound      ; 9436
    LDA #$FF                    ; 9439
    STA SndRequest              ; 943B
B15D_943E:
    JSR UpdateSoundChannels     ; 943E
    RTS                         ; 9441
B15D_9442:
    LDA #$00                    ; 9442
    STA SndChanSound            ; 9444
    STA SndChanSound+1          ; 9447
    STA SndChanSound+2          ; 944A
    STA SndChanSound+3          ; 944D
    STA SndChanSound+4          ; 9450
    STA SndChanSound+5          ; 9453
    JSR SilenceApu              ; 9456
    JSR UpdateSoundChannels     ; 9459
    LDA #$FF                    ; 945C
    STA SndRequest              ; 945E
    RTS                         ; 9461
PlayRequestedSound:
; sound number from a table indexed by the request byte, then PlaySound
    LDY SndRequest              ; 9462
    LDA B15D_980E,Y             ; 9465
    JSR PlaySound               ; 9468
    RTS                         ; 946B
PlayDrumSound:
; sound driver: drum played as a sound effect: number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; Smart Monkey bank 0EC $8CFA
    STA SndPeriodHistHi+2       ; 946C
    LDA #$3D                    ; 946F
    JSR SelectSoundStubY        ; 9471
    LDA SndPeriodHistHi+2       ; 9474
    JSR PlaySound               ; 9477
    TAY                         ; 947A
    LDA #$07                    ; 947B
    RTS                         ; 947D
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7; called first by UpdateSoundChannel
    LDY #$31                    ; 947E
    CMP #$32                    ; 9480
    BEQ B15D_948A               ; 9482
    CMP #$36                    ; 9484
    BEQ B15D_948A               ; 9486
    LDY #$3D                    ; 9488
B15D_948A:
    LDA #$07                    ; 948A
    RTS                         ; 948C
UpdatePowerControls:
; CheckPowerSwitch, UpdateAutoPowerOff (called first by UpdateSound)
    JSR CheckPowerSwitch        ; 948D
    JSR UpdateAutoPowerOff      ; 9490
    RTS                         ; 9493
CheckPowerSwitch:
; when $412C bit 7 changes: a short press (counter $0FF1 < $0FF4) jumps to ReturnToMenu, a long one writes $04 to $411C and clears the warm-boot signature
    LDA PowerSwitchState        ; 9494
    EOR VT_412C                 ; 9497
    AND #$80                    ; 949A
    BEQ B15D_94D2               ; 949C
    LDA VT_412C                 ; 949E
    AND #$80                    ; 94A1
    STA PowerSwitchState        ; 94A3
    LDA PowerSwitchState        ; 94A6
    AND #$80                    ; 94A9
    BNE B15D_94CC               ; 94AB
    LDA PowerPressTime          ; 94AD
    CMP PowerShortPress         ; 94B0
    BCS B15D_94B8               ; 94B3
    JMP ReturnToMenu            ; 94B5
B15D_94B8:
    LDA #$04                    ; 94B8
    STA VT_411C                 ; 94BA
    LDA #$00                    ; 94BD
    STA WarmBootSignature       ; 94BF
    STA WarmBootSignature+1     ; 94C2
    STA WarmBootSignature+2     ; 94C5
    STA WarmBootSignature+3     ; 94C8
    RTS                         ; 94CB
B15D_94CC:
    LDA #$00                    ; 94CC
    STA PowerPressTime          ; 94CE
    RTS                         ; 94D1
B15D_94D2:
    LDA PowerSwitchState        ; 94D2
    BEQ B15D_94E1               ; 94D5
    LDA PowerPressTime          ; 94D7
    CMP #$FF                    ; 94DA
    BEQ B15D_94E1               ; 94DC
    INC PowerPressTime          ; 94DE
B15D_94E1:
    RTS                         ; 94E1
UpdateAutoPowerOff:
; idle counter $0FF2/$0FF3: reset while a button is held, else +1; past $0FF6/$0FF7 write $04 to $411C and clear the warm-boot signature
    LDA VT_412C                 ; 94E2
    AND #$80                    ; 94E5
    BNE B15D_952C               ; 94E7
    LDA PadHeld                 ; 94E9
    BEQ B15D_94F6               ; 94EB
    LDA #$00                    ; 94ED
    STA IdleTimer               ; 94EF
    STA IdleTimer+1             ; 94F2
    RTS                         ; 94F5
B15D_94F6:
    LDA IdleTimer               ; 94F6
    CLC                         ; 94F9
    ADC #$01                    ; 94FA
    STA IdleTimer               ; 94FC
    LDA IdleTimer+1             ; 94FF
    ADC #$00                    ; 9502
    STA IdleTimer+1             ; 9504
    LDA IdleTimer+1             ; 9507
    CMP IdleLimit+1             ; 950A
    BCC B15D_952C               ; 950D
    BNE B15D_9519               ; 950F
    LDA IdleTimer               ; 9511
    CMP IdleLimit               ; 9514
    BCC B15D_952C               ; 9517
B15D_9519:
    LDA #$04                    ; 9519
    STA VT_411C                 ; 951B
    LDA #$00                    ; 951E
    STA WarmBootSignature       ; 9520
    STA WarmBootSignature+1     ; 9523
    STA WarmBootSignature+2     ; 9526
    STA WarmBootSignature+3     ; 9529
B15D_952C:
    RTS                         ; 952C
B15D_952D:
; data region $2BB52D-$2BB52D (table): bank 15D $952D: entry 0 ($01) of the noise-note to sound number table read by LDA $952D,X at $8C9A in PlayDrumNote ($8C7F), X = the high nibble of the noise-channel stream byte (0-$B; $C and $F return before the read); entries 1-$B are the next line. Its only read flag is the dummy read after the RTS at $952C
    .byte $01
; data region $2BB52E-$2BB538 (table): noise-note to sound number table, 12 entries indexed by the note nibble (LDA $952D,X at $8C9A)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B15D_9539:
    .byte $00,$04,$08,$0C,$00,$0C
B15D_953F:
    .addr StepVolumeEnvelope    ; 953F
; data region $2BB541-$2BB542 (table): sound jump table, 4 words indexed by channel flags & $06 (code at $896D)
    .addr B15D_8A67             ; 9541
    .addr B15D_8A7B             ; 9543
    .addr B15D_8ACC             ; 9545
B15D_9547:
; data region $2BB547-$2BB54E (table): sound jump table, one word per channel 0-5 (code at $9395)
    .addr B15D_93A9             ; 9547
    .addr B15D_93A9             ; 9549
    .addr SilenceTriangle       ; 954B
    .addr B15D_93F7             ; 954D
    .addr B15D_93CA             ; 954F
    .addr B15D_93A9             ; 9551
B15D_9553:
    .addr B15D_90A6             ; 9553
    .addr B15D_90D0             ; 9555
    .addr B15D_9136             ; 9557
    .addr RunStreamControl      ; 9559
B15D_955B:
; data region $2BB55B-$2BB5A2 (table): note period table, 36 words: read at $8EF5 (base $9573, note*2 + transpose) and at $8E90 (negative transpose, base $955B)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B15D_9573:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B15D_95A3:
; data region $2BB5A3-$2BB5A6 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$05
    .addr B15D_97F1             ; 95A5
B15D_95A7:
; data region $2BB5A7-$2BB5AA (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$05
    .addr B15D_97F1             ; 95A9
B15D_95AB:
; data region $2BB5AB-$2BB5AE (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$05
    .addr B15D_97F7             ; 95AD
B15D_95AF:
; data region $2BB5AF-$2BB5B2 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$05
    .addr B15D_9804             ; 95B1
B15D_95B3:
; data region $2BB5B3-$2BB5B6 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$05
    .addr B15D_9804             ; 95B5
B15D_95B7:
; data region $2BB5B7-$2BB780 (table): envelope pointer table ($95B7, 49 words, up to the first record) and the envelope records they point at, read through ($F2),Y by the volume envelope code at $89BB and the pitch envelope code at $8B4F; each record ends with $FF or $FE count
    .addr B15D_9619             ; 95B7
    .addr B15D_961F             ; 95B9
    .addr B15D_9625             ; 95BB
    .addr B15D_962B             ; 95BD
    .addr B15D_9631             ; 95BF
    .addr B15D_9638             ; 95C1
    .addr B15D_963E             ; 95C3
    .addr B15D_9644             ; 95C5
    .addr B15D_964A             ; 95C7
    .addr B15D_9651             ; 95C9
    .addr B15D_9655             ; 95CB
    .addr B15D_965B             ; 95CD
    .addr B15D_9661             ; 95CF
    .addr B15D_966B             ; 95D1
    .addr B15D_9671             ; 95D3
    .addr B15D_9677             ; 95D5
    .addr B15D_967C             ; 95D7
    .addr B15D_9683             ; 95D9
    .addr B15D_968A             ; 95DB
    .addr B15D_9690             ; 95DD
    .addr B15D_9695             ; 95DF
    .addr B15D_969B             ; 95E1
    .addr B15D_96A2             ; 95E3
    .addr B15D_96A8             ; 95E5
    .addr B15D_96AF             ; 95E7
    .addr B15D_96B5             ; 95E9
    .addr B15D_96BE             ; 95EB
    .addr B15D_96C3             ; 95ED
    .addr B15D_96CA             ; 95EF
    .addr B15D_96D0             ; 95F1
    .addr B15D_96D7             ; 95F3
    .addr B15D_96DD             ; 95F5
    .addr B15D_96E3             ; 95F7
    .addr B15D_96EC             ; 95F9
    .addr B15D_96F4             ; 95FB
    .addr B15D_96FA             ; 95FD
    .addr B15D_96FF             ; 95FF
    .addr B15D_9705             ; 9601
    .addr B15D_970C             ; 9603
    .addr B15D_9713             ; 9605
    .addr B15D_9719             ; 9607
    .addr B15D_9720             ; 9609
    .addr B15D_972F             ; 960B
    .addr B15D_973E             ; 960D
    .addr B15D_974D             ; 960F
    .addr B15D_975C             ; 9611
    .addr B15D_9761             ; 9613
    .addr B15D_9762             ; 9615
    .addr B15D_9772             ; 9617
B15D_9619:
    .byte $14,$25,$34,$30,$11,$FF
B15D_961F:
    .byte $16,$25,$34,$30,$11,$FF
B15D_9625:
    .byte $15,$16,$15,$14,$13,$FF
B15D_962B:
    .byte $14,$25,$34,$43,$52,$FF
B15D_9631:
    .byte $18,$17,$16,$15,$14,$13,$FF
B15D_9638:
    .byte $14,$25,$36,$35,$34,$FF
B15D_963E:
    .byte $17,$28,$37,$30,$12,$FF
B15D_9644:
    .byte $17,$16,$15,$14,$13,$FF
B15D_964A:
    .byte $14,$15,$16,$15,$14,$13,$FF
B15D_9651:
    .byte $16,$25,$34,$FF
B15D_9655:
    .byte $16,$15,$34,$43,$52,$FF
B15D_965B:
    .byte $14,$14,$34,$43,$52,$FF
B15D_9661:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B15D_966B:
    .byte $16,$15,$34,$43,$52,$FF
B15D_9671:
    .byte $1A,$24,$23,$12,$11,$FF
B15D_9677:
    .byte $19,$25,$34,$43,$FF
B15D_967C:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B15D_9683:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B15D_968A:
    .byte $16,$15,$24,$33,$43,$FF
B15D_9690:
    .byte $17,$15,$14,$43,$FF
B15D_9695:
    .byte $1B,$16,$25,$34,$43,$FF
B15D_969B:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B15D_96A2:
    .byte $19,$16,$25,$34,$43,$FF
B15D_96A8:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B15D_96AF:
    .byte $16,$16,$15,$14,$13,$FF
B15D_96B5:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B15D_96BE:
    .byte $18,$35,$24,$13,$FF
B15D_96C3:
    .byte $17,$16,$35,$34,$33,$12,$FF
B15D_96CA:
    .byte $15,$16,$15,$14,$13,$FF
B15D_96D0:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B15D_96D7:
    .byte $1A,$18,$17,$16,$15,$FF
B15D_96DD:
    .byte $18,$16,$25,$34,$43,$FF
B15D_96E3:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B15D_96EC:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B15D_96F4:
    .byte $16,$15,$24,$33,$42,$FF
B15D_96FA:
    .byte $14,$25,$34,$43,$FF
B15D_96FF:
    .byte $15,$27,$16,$15,$14,$FF
B15D_9705:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B15D_970C:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B15D_9713:
    .byte $14,$16,$15,$14,$13,$FF
B15D_9719:
    .byte $14,$14,$35,$44,$53,$42,$FF
B15D_9720:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B15D_972F:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B15D_973E:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B15D_974D:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B15D_975C:
    .byte $FB,$10,$17,$FE,$FF
B15D_9761:
    .byte $FF
B15D_9762:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B15D_9772:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B15D_9781:
; data region $2BB781-$2BB7F0 (table): DMC sample table, 4 bytes ($4010-$4013) per entry, read at $8CEA with index sound - $35 (sounds $37 and up) or note + $0584; 28 entries up to the stream data that follows
    .byte $0F
B15D_9782:
    .byte $00
B15D_9783:
    .byte $05
B15D_9784:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B15D_97F1:
; data region $2BB7F1-$2BB80D (sound): sound headers and stream data at $97F1 read by the driver (StartSound $87B7, pointer table $983E) for sound $01 $02 $03 $04 $05 (drum sound, played by the noise channel through the drum table; no request leads to it): traced by starting each sound of the pointer table in the 6502 of tools/musiclist.py (up to 4000 frames)
    .byte $01,$45,$24,$21,$11,$FF
B15D_97F7:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B15D_9804:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B15D_980E:
; data region $2BB80E-$2BB83D (table): sound request table: request $05CD (or the game's own request byte) -> sound number, read by LDA $980E,Y at $9465; 48 entries up to the sound pointer table
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B15D_983E:
; data region $2BB83E-$2BB891 (table): sound pointer table, 42 words up to the first sound header (StartSound takes sounds below $37; LDA $983E,Y at $87D4)
    .byte $00,$00
    .addr B15D_95A3             ; 9840
    .addr B15D_95A7             ; 9842
    .addr B15D_95AB             ; 9844
    .addr B15D_95AF             ; 9846
    .addr B15D_95B3             ; 9848
    .addr B15D_9B5C             ; 984A
    .addr B15D_9B66             ; 984C
    .addr B15D_9B74             ; 984E
    .addr B15D_9B8C             ; 9850
    .addr B15D_9BB5             ; 9852
    .addr B15D_9BCD             ; 9854
    .addr B15D_9BD7             ; 9856
    .addr B15D_9C45             ; 9858
    .addr B15D_9CBB             ; 985A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00
    .addr B15D_9892             ; 988E
    .addr B15D_9A46             ; 9890
B15D_9892:
; data region $2BB892-$2BB89B (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $02,$00
    .addr B15D_989C             ; 9894
    .byte $01
    .addr B15D_9922             ; 9897
    .byte $02
    .addr B15D_99BC             ; 989A
B15D_989C:
    .byte $E9,$30,$EA,$03,$D5,$70,$02,$12,$E3,$41,$41,$91,$C1,$41,$41,$91
    .byte $C1,$41,$31,$21,$01,$E4,$91,$C1,$C3,$B1,$B1,$E3,$71,$C1,$E4,$B1
    .byte $B1,$E3,$71,$C1,$43,$01,$E4,$97,$C1,$E3,$21,$41,$51,$91,$73,$51
    .byte $41,$E4,$B1,$E3,$01,$21,$31,$43,$E4,$43,$E3,$41,$51,$61,$71,$81
    .byte $91,$A1,$B1,$03,$E4,$B1,$97,$C1,$E3,$91,$B1,$E2,$01,$C1,$E3,$B1
    .byte $91,$81,$C1,$B3,$81,$47,$41,$91,$B1,$E2,$01,$C1,$E3,$B1,$91,$81
    .byte $C1,$93,$81,$97,$C1,$51,$21,$91,$C1,$81,$41,$B1,$C1,$E2,$01,$E3
    .byte $B1,$91,$C1,$B1,$91,$81,$C1,$91,$41,$51,$21,$41,$01,$21,$E4,$B1
    .byte $9F,$FE,$FF
; data region $2BB91F-$2BB920 (sound): sound headers and stream data at $991F read by the driver (StartSound $87B7, pointer table $983E) for sound $28 (request $00): traced by starting each sound of the pointer table in the 6502 of tools/musiclist.py (up to 4000 frames)
    .addr B15D_989C             ; 991F
; data region $2BB921-$2BB921 (unused): $FD byte after the closing $FE $FF $989C jump of a song stream: the driver jumps before reaching it (the same $FD follows the streams ending at $99B9 and $9A43)
    .byte $FD
B15D_9922:
    .byte $EA,$03,$D5,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$E4,$41,$C1,$21,$41,$91,$41,$01,$41,$41,$B1,$71,$B1,$41
    .byte $B1,$71,$B1,$41,$91,$E3,$01,$E4,$91,$41,$91,$E3,$01,$E4,$91,$21
    .byte $91,$51,$91,$41,$71,$21,$01,$71,$71,$71,$71,$01,$71,$41,$71,$01
    .byte $01,$21,$01,$01,$01,$01,$41,$41,$71,$B1,$91,$01,$91,$41,$91,$41
    .byte $71,$E3,$01,$E4,$91,$B1,$E3,$01,$41,$C1,$E4,$41,$B1,$81,$B1,$41
    .byte $B1,$81,$B1,$41,$71,$E3,$01,$E4,$41,$81,$51,$41,$21,$91,$41,$91
    .byte $41,$91,$41,$01,$41,$21,$51,$91,$51,$41,$81,$B1,$81,$51,$81,$91
    .byte $B1,$21,$41,$51,$81,$91,$51,$41,$21,$41,$C1,$71,$71,$01,$91,$41
    .byte $91,$01,$91,$41,$91,$FE,$FF
; data region $2BB9B9-$2BB9BA (sound): sound headers and stream data at $99B9 read by the driver (StartSound $87B7, pointer table $983E) for sound $28 (request $00): traced by starting each sound of the pointer table in the 6502 of tools/musiclist.py (up to 4000 frames)
    .addr B15D_9922             ; 99B9
; data region $2BB9BB-$2BB9BB (unused): $FD byte after the closing $FE $FF $9922 jump of a song stream: the driver jumps before reaching it
    .byte $FD
B15D_99BC:
    .byte $EA,$03,$D5,$02,$E3,$01,$01,$41,$C1,$01,$01,$41,$C1,$41,$C1,$21
    .byte $C1,$41,$C1,$91,$C1,$41,$41,$71,$C1,$71,$71,$41,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$41,$21,$C1,$51,$C1,$71,$C1,$21,$01,$41,$C1,$C1
    .byte $71,$41,$C1,$41,$41,$41,$C1,$21,$C1,$41,$C1,$51,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$41,$C1,$41,$C1,$41,$C1,$41,$41,$41,$C1,$81
    .byte $C1,$41,$41,$41,$C1,$41,$C1,$41,$C1,$41,$41,$41,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$21,$21,$21,$C1,$41,$41,$41,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$41,$C1,$21,$C1,$41,$C1,$21,$C1,$91,$C1,$C1
    .byte $91,$91,$C1,$91,$91,$FE,$FF
; data region $2BBA43-$2BBA44 (sound): sound headers and stream data at $9A43 read by the driver (StartSound $87B7, pointer table $983E) for sound $28 (request $00): traced by starting each sound of the pointer table in the 6502 of tools/musiclist.py (up to 4000 frames)
    .addr B15D_99BC             ; 9A43
; data region $2BBA45-$2BBA45 (unused): $FD byte after the closing $FE $FF $99BC jump of a song stream: the driver jumps before reaching it
    .byte $FD
B15D_9A46:
    .byte $02,$00
    .addr B15D_9A50             ; 9A48
    .byte $01
    .addr B15D_9AA6             ; 9A4B
    .byte $02
    .addr B15D_9B12             ; 9A4E
B15D_9A50:
    .byte $E9,$30,$EA,$03,$D6,$70,$02,$12,$E3,$40,$72,$90,$E2,$02,$E3,$40
    .byte $72,$90,$E2,$02,$E3,$91,$51,$41,$21,$55,$21,$E4,$B0,$E3,$42,$40
    .byte $72,$E4,$B0,$E3,$42,$40,$72,$41,$21,$01,$E4,$B1,$E3,$07,$00,$92
    .byte $90,$52,$51,$C1,$01,$C1,$E4,$70,$E3,$42,$40,$02,$21,$C1,$E4,$71
    .byte $C1,$E3,$00,$92,$90,$52,$50,$22,$73,$E4,$70,$E3,$42,$40,$02,$23
    .byte $03,$FE,$FF
    .addr B15D_9A50             ; 9AA3
; data region $2BBAA5-$2BBAA5 (unused): $FD byte after the closing $FE $FF $9A50 jump of a song stream: the driver jumps before reaching it (the same $FD follows the streams ending at $9B0F and $9B59)
    .byte $FD
B15D_9AA6:
    .byte $EA,$03,$D6,$B1,$17,$72,$E4,$00,$70,$40,$70,$00,$90,$50,$90,$00
    .byte $70,$40,$70,$00,$90,$50,$90,$21,$91,$71,$51,$51,$21,$71,$21,$70
    .byte $E3,$40,$E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$E3,$40
    .byte $E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$70,$70,$70,$20
    .byte $20,$70,$70,$01,$41,$71,$41,$01,$91,$51,$91,$01,$91,$51,$91,$01
    .byte $71,$41,$71,$71,$41,$01,$71,$01,$91,$51,$91,$21,$51,$21,$71,$01
    .byte $71,$41,$71,$71,$41,$01,$41,$FE,$FF
    .addr B15D_9AA6             ; 9B0F
; data region $2BBB11-$2BBB11 (unused): $FD byte after the closing $FE $FF $9AA6 jump of a song stream: the driver jumps before reaching it
    .byte $FD
B15D_9B12:
    .byte $EA,$03,$D6,$02,$E3,$01,$C1,$91,$C1,$01,$C1,$51,$C1,$91,$51,$41
    .byte $21,$21,$91,$51,$91,$41,$C1,$41,$C1,$71,$C1,$41,$C1,$01,$C1,$41
    .byte $C1,$01,$C1,$01,$01,$01,$C1,$91,$C1,$51,$C1,$91,$C1,$41,$C1,$01
    .byte $C1,$71,$C1,$01,$C1,$01,$91,$51,$91,$51,$C1,$21,$C1,$01,$C1,$71
    .byte $C1,$01,$C1,$01,$01,$FE,$FF
    .addr B15D_9B12             ; 9B59
; data region $2BBB5B-$2BBB5B (unused): $FD byte after the closing $FE $FF $9B12 jump of a song stream: the driver jumps before reaching it
    .byte $FD
B15D_9B5C:
; data region $2BBB5C-$2BBB5F (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$04
    .addr B15D_9B60             ; 9B5E
B15D_9B60:
    .byte $0F,$A0,$C0,$F0,$EF,$FF
B15D_9B66:
; data region $2BBB66-$2BBB69 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$04
    .addr B15D_9B6A             ; 9B68
B15D_9B6A:
    .byte $08,$50,$8B,$00,$00,$51,$05
; data region $2BBB71-$2BBB73 (sound): sound headers and stream data at $9B71 read by the driver (StartSound $87B7, pointer table $983E) for sound $07 (request $11): traced by starting each sound of the pointer table in the 6502 of tools/musiclist.py (up to 4000 frames)
    .byte $60,$52,$FF
B15D_9B74:
; data region $2BBB74-$2BBB77 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$04
    .addr B15D_9B78             ; 9B76
B15D_9B78:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F
; data region $2BBB87-$2BBB8B (sound): sound headers and stream data at $9B87 read by the driver (StartSound $87B7, pointer table $983E) for sound $08 (request $12): traced by starting each sound of the pointer table in the 6502 of tools/musiclist.py (up to 4000 frames)
    .byte $20,$5F,$10,$5F,$FF
B15D_9B8C:
    .byte $01,$04
    .addr B15D_9B93             ; 9B8E
    .byte $05
    .addr B15D_9B9E             ; 9B91
B15D_9B93:
    .byte $02,$B0,$84,$50,$0A,$02,$30,$84,$50,$00,$FF
B15D_9B9E:
    .byte $01,$EC,$02,$CF,$B9,$AF,$01,$99,$BF,$02,$79,$6F,$03,$59,$4F,$39
    .byte $2F,$03,$29,$1F,$19,$1F,$FF
B15D_9BB5:
; data region $2BBBB5-$2BBBB8 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$04
    .addr B15D_9BB9             ; 9BB7
B15D_9BB9:
    .byte $08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F
; data region $2BBBC2-$2BBBCC (sound): sound headers and stream data at $9BC2 read by the driver (StartSound $87B7, pointer table $983E) for sound $0A (request $14): traced by starting each sound of the pointer table in the 6502 of tools/musiclist.py (up to 4000 frames)
    .byte $50,$5F,$40,$5F,$30,$5F,$20,$5F,$10,$5F,$FF
B15D_9BCD:
    .byte $00,$04
    .addr B15D_9BD1             ; 9BCF
B15D_9BD1:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B15D_9BD7:
    .byte $01,$04
    .addr B15D_9BDE             ; 9BD9
    .byte $05
    .addr B15D_9C2F             ; 9BDC
B15D_9BDE:
    .byte $03,$F0,$81,$F0,$FE,$70,$FE,$30,$02,$30,$00,$02,$30,$83,$F0,$8E
    .byte $F0,$97,$F0,$9B,$F0,$AD,$F0,$AD,$F0,$B7,$F0,$CD,$F0,$D9,$F0,$F4
    .byte $E1,$02,$E1,$21,$E1,$32,$E1,$57,$D1,$68,$D1,$97,$D1,$AF,$D1,$E4
    .byte $C2,$01,$C2,$3F,$C2,$61,$C2,$AB,$B2,$D3,$B3,$2B,$B3,$5B,$B3,$C4
    .byte $B3,$FA,$B4,$76,$B4,$BA,$B5,$4E,$B5,$9E,$B6,$4E,$B6,$AE,$B6,$AE
    .byte $FF
B15D_9C2F:
    .byte $03,$5C,$46,$33,$02,$00,$04,$52,$53,$54,$55,$56,$57,$68,$69,$6A
    .byte $6B,$7C,$7D,$7E,$7F,$FF
B15D_9C45:
; data region $2BBC45-$2BBC4B (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $01,$04
    .addr B15D_9C4C             ; 9C47
    .byte $05
    .addr B15D_9C7C             ; 9C4A
B15D_9C4C:
    .byte $01,$70,$A2,$FB,$F3,$BA,$83,$97,$53,$37,$23,$17,$FE,$18,$FB,$B3
    .byte $8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FB,$73,$8A,$33,$37,$23,$27
    .byte $13,$27,$FE,$03,$FB,$43,$8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FF
B15D_9C7C:
    .byte $02,$FB,$6E,$5E,$FE,$03,$02,$FB,$EA,$EF,$FE,$02,$0A,$EE,$01,$EF
    .byte $02,$FB,$EA,$EF,$FE,$04,$0A,$ED,$01,$EF,$0A,$ED,$ED,$03,$FB,$E9
    .byte $EF,$FE,$04,$0A,$ED,$01,$EF,$03,$EA,$EF,$0A,$ED,$01,$EF,$07,$EC
    .byte $EB,$DB
; data region $2BBCAE-$2BBCBA (sound): sound headers and stream data at $9CAE read by the driver (StartSound $87B7, pointer table $983E) for sound $0D (request $17): traced by starting each sound of the pointer table in the 6502 of tools/musiclist.py (up to 4000 frames)
    .byte $CB,$BB,$AB,$9B,$8B,$7B,$6B,$5C,$4B,$3B,$2C,$1C,$FF
B15D_9CBB:
    .byte $00,$04
    .addr B15D_9CBF             ; 9CBD
B15D_9CBF:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF,$00,$00,$00,$00,$00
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
    .byte $00
