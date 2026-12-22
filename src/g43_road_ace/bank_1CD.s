; Road Ace -- bank $1CD, file $39A000-$39BFFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 1785, graphics 0, untouched 4366
.segment "BANK_1CD"

    .byte $05
B1CD_8001:
    .addr B1CD_8041             ; 8001
    .addr B1CD_8061             ; 8003
    .addr B1CD_8081             ; 8005
    .addr B1CD_80A1             ; 8007
    .addr B1CD_80C1             ; 8009
    .addr B1CD_80E1             ; 800B
    .addr B1CD_8101             ; 800D
    .addr B1CD_8121             ; 800F
; data region $39A011-$39A038 (table): sprite frame pointer table at $8001 of this bank, 32 words up to the first frame record, read by DrawSpriteRecord $FB68 callers with the frame number
    .addr B1CD_8141             ; 8011
    .addr B1CD_8161             ; 8013
    .addr B1CD_8181             ; 8015
    .addr B1CD_81A1             ; 8017
    .addr B1CD_81C5             ; 8019
    .addr B1CD_81E9             ; 801B
    .addr B1CD_8201             ; 801D
    .addr B1CD_8219             ; 801F
    .addr B1CD_8231             ; 8021
    .addr B1CD_8249             ; 8023
    .addr B1CD_8261             ; 8025
    .addr B1CD_8279             ; 8027
    .addr B1CD_8291             ; 8029
    .addr B1CD_82A9             ; 802B
    .addr B1CD_82C1             ; 802D
    .addr B1CD_82D9             ; 802F
    .addr B1CD_82F1             ; 8031
    .addr B1CD_8309             ; 8033
    .addr B1CD_8321             ; 8035
    .addr B1CD_8339             ; 8037
    .addr B1CD_8361             ; 8039
    .addr B1CD_8385             ; 803B
    .addr B1CD_83AD             ; 803D
    .addr B1CD_83D1             ; 803F
B1CD_8041:
; data region $39A041-$39A053 (unused): frame 0 (pointer $8041) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $0B/$12/$05/$06/$0B/$12/$05/$06, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 8043
    .byte $00,$00,$00,$00,$00,$00,$0B,$12,$05,$06,$0B,$12,$05,$06,$4C,$03
    .byte $F5,$EE,$01,$00,$F5,$F6,$03,$00,$F5,$FE,$05,$00
B1CD_8061:
; data region $39A061-$39A073 (unused): frame 1 (pointer $8061) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $0B/$12/$05/$06/$0B/$12/$05/$06, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 8063
    .byte $00,$00,$00,$00,$00,$00,$0B,$12,$05,$06,$0B,$12,$05,$06,$4C,$03
    .byte $F5,$EE,$07,$00,$F5,$F6,$09,$00,$F5,$FE,$0B,$00
B1CD_8081:
; data region $39A081-$39A093 (unused): frame 2 (pointer $8081) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $0B/$12/$05/$06/$0B/$12/$05/$06, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 8083
    .byte $00,$00,$00,$00,$00,$00,$0B,$12,$05,$06,$0B,$12,$05,$06,$4C,$03
    .byte $F5,$EE,$0D,$00,$F5,$F6,$09,$00,$F5,$FE,$0F,$00
B1CD_80A1:
; data region $39A0A1-$39A0B3 (unused): frame 3 (pointer $80A1) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $0B/$12/$05/$06/$0B/$12/$05/$06, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 80A3
    .byte $00,$00,$00,$00,$00,$00,$0B,$12,$05,$06,$0B,$12,$05,$06,$4C,$03
    .byte $F5,$EE,$11,$00,$F5,$F6,$13,$00,$F5,$FE,$15,$00
B1CD_80C1:
; data region $39A0C1-$39A0D3 (unused): frame 4 (pointer $80C1) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $0A/$13/$06/$05/$0A/$13/$06/$05, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 80C3
    .byte $00,$00,$00,$00,$00,$00,$0A,$13,$06,$05,$0A,$13,$06,$05,$4C,$03
    .byte $F6,$ED,$17,$00,$F6,$F5,$19,$00,$F6,$FD,$1B,$00
B1CD_80E1:
; data region $39A0E1-$39A0F3 (unused): frame 5 (pointer $80E1) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $0A/$13/$06/$05/$0A/$13/$06/$05, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 80E3
    .byte $00,$00,$00,$00,$00,$00,$0A,$13,$06,$05,$0A,$13,$06,$05,$4C,$03
    .byte $F6,$ED,$1D,$00,$F6,$F5,$1F,$00,$F6,$FD,$21,$00
B1CD_8101:
; data region $39A101-$39A113 (unused): frame 6 (pointer $8101) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$13/$08/$05/$08/$13/$08/$05, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00
B1CD_8102:
    .byte $00
    .addr B1CD_83F5             ; 8103
    .byte $00,$00,$00,$00,$00,$00,$08,$13,$08,$05,$08,$13,$08,$05,$4C,$03
    .byte $F8,$ED,$23,$00,$F8,$F5,$25,$00,$F8,$FD,$27,$00
B1CD_8121:
; data region $39A121-$39A133 (unused): frame 7 (pointer $8121) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $06/$13/$0A/$05/$06/$13/$0A/$05, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 8123
    .byte $00,$00,$00,$00,$00,$00,$06,$13,$0A,$05,$06,$13,$0A,$05,$4C,$03
    .byte $FA,$ED,$29,$00,$FA,$F5,$2B,$00,$FA,$FD,$2D,$00
B1CD_8141:
; data region $39A141-$39A153 (unused): frame 8 (pointer $8141) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $06/$12/$0A/$06/$06/$12/$0A/$06, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 8143
    .byte $00,$00,$00,$00,$00,$00,$06,$12,$0A,$06,$06,$12,$0A,$06,$4C
; data region $39A154-$39A160 (sprite): frame 8 (pointer $8141): sprite count at +$13 and 3 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $03,$FA,$EE,$2F,$00,$FA,$F6,$31,$00,$FA,$FE,$33,$00
B1CD_8161:
; data region $39A161-$39A173 (unused): frame 9 (pointer $8161) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $0C/$10/$04/$08/$0C/$10/$04/$08, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 8163
    .byte $00,$00,$00,$00,$00,$00,$0C,$10,$04,$08,$0C,$10,$04,$08,$4C,$03
    .byte $F4,$F0,$35,$00,$F4,$F8,$37,$00,$F4,$00,$39,$00
B1CD_8181:
; data region $39A181-$39A193 (unused): frame 10 (pointer $8181) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $0C/$10/$04/$08/$0C/$10/$04/$08, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 8183
    .byte $00,$00,$00,$00,$00,$00,$0C,$10,$04,$08,$0C,$10,$04,$08,$4C,$03
    .byte $F4,$F0,$3B,$00,$F4,$F8,$3D,$00,$F4,$00,$3F,$00
B1CD_81A1:
; data region $39A1A1-$39A1B3 (unused): frame 11 (pointer $81A1) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$10/$08/$10/$08/$10/$08/$10, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 81A3
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$4C,$04
    .byte $F8,$F0,$41,$00,$F8,$F8,$43,$00,$F8,$00,$45,$00,$F8,$08,$47,$00
B1CD_81C5:
; data region $39A1C5-$39A1D7 (unused): frame 12 (pointer $81C5) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$10/$08/$10/$08/$10/$08/$10, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 81C7
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$4C
; data region $39A1D8-$39A1E8 (sprite): frame 12 (pointer $81C5): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $04,$F8,$F0,$49,$00,$F8,$F8,$4B,$00,$F8,$00,$4D,$00,$F8,$08,$4F
    .byte $00
B1CD_81E9:
; data region $39A1E9-$39A1FB (unused): frame 13 (pointer $81E9) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 81EB
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$4C,$01
    .byte $F8,$FC,$51,$00
B1CD_8201:
; data region $39A201-$39A203 (unused): frame 14 (pointer $8201) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 8203
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$4C,$01
    .byte $F8,$FC,$53,$00
B1CD_8219:
; data region $39A219-$39A22B (unused): frame 15 (pointer $8219) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 821B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$4C,$01
    .byte $F8,$FC,$55,$00
B1CD_8231:
; data region $39A231-$39A243 (unused): frame 16 (pointer $8231) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 8233
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$4C,$01
    .byte $F8,$FC,$57,$00
B1CD_8249:
; data region $39A249-$39A25B (unused): frame 17 (pointer $8249) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 824B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$4C,$01
    .byte $F8,$FC,$59,$00
B1CD_8261:
; data region $39A261-$39A273 (unused): frame 18 (pointer $8261) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 8263
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$4C,$01
    .byte $F8,$FC,$5B,$00
B1CD_8279:
; data region $39A279-$39A28B (unused): frame 19 (pointer $8279) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 827B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$4C,$01
    .byte $F8,$FC,$5D,$00
B1CD_8291:
; data region $39A291-$39A2A3 (unused): frame 20 (pointer $8291) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 8293
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$4C,$01
    .byte $F8,$FC,$5F,$00
B1CD_82A9:
; data region $39A2A9-$39A2BB (unused): frame 21 (pointer $82A9) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 82AB
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$4C,$01
    .byte $F8,$FC,$61,$00
B1CD_82C1:
; data region $39A2C1-$39A2D3 (unused): frame 22 (pointer $82C1) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$04/$08/$04/$08/$04/$08/$04, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 82C3
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$4C,$01
    .byte $F8,$FC,$63,$00
B1CD_82D9:
; data region $39A2D9-$39A2EB (unused): frame 23 (pointer $82D9) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $03/$03/$0D/$05/$03/$03/$0D/$05, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 82DB
    .byte $00,$00,$00,$00,$00,$00,$03,$03,$0D,$05,$03,$03,$0D,$05,$4C,$01
    .byte $FD,$FD,$65,$00
B1CD_82F1:
; data region $39A2F1-$39A2FF (unused): frame 24 (pointer $82F1) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $03/$03/$0D/$05/$03/$03/$0D/$05, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 82F3
    .byte $00,$00,$00,$00,$00,$00,$03,$03,$0D,$05,$03,$03,$0D,$05,$4C,$01
    .byte $FD,$FD,$67,$00
B1CD_8309:
    .byte $00,$00
    .addr B1CD_83F5             ; 830B
    .byte $00,$00,$00,$00,$00,$00,$03,$03,$0D,$05,$03,$03,$0D,$05,$4C,$01
    .byte $FD,$FD,$69,$00
B1CD_8321:
    .byte $00,$00
    .addr B1CD_83F5             ; 8323
    .byte $00,$00,$00,$00,$00,$00,$03,$04,$0D,$04,$03,$04,$0D,$04,$4C,$01
    .byte $FD,$FC,$6B,$00
B1CD_8339:
; data region $39A339-$39A34B (unused): frame 27 (pointer $8339) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$14/$08/$14/$08/$14/$08/$14, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 833B
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$4C
; data region $39A34C-$39A360 (sprite): frame 27 (pointer $8339): sprite count at +$13 and 5 four-byte sprite entries, read by DrawSpriteRecord $FB68 (LDY #$13)
    .byte $05,$F8,$EC,$6D,$00,$F8,$F4,$6F,$00,$F8,$FC,$71,$00,$F8,$04,$73
    .byte $00,$F8,$0C,$75,$00
B1CD_8361:
; data region $39A361-$39A373 (unused): frame 28 (pointer $8361) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$10/$08/$10/$08/$10/$08/$10, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 8363
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$4C,$04
    .byte $F8,$F0,$77,$00,$F8,$F8,$79,$00,$F8,$00,$7B,$00,$F8,$08,$7D,$00
B1CD_8385:
; data region $39A385-$39A397 (unused): frame 29 (pointer $8385) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$14/$08/$14/$08/$14/$08/$14, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 8387
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$4C,$05
    .byte $F8,$EC,$7F,$00,$F8,$F4,$81,$00,$F8,$FC,$83,$00,$F8,$04,$85,$00
    .byte $F8,$0C,$87,$00
B1CD_83AD:
; data region $39A3AD-$39A3BF (unused): frame 30 (pointer $83AD) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$10/$08/$10/$08/$10/$08/$10, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 83AF
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$4C,$04
    .byte $F8,$F0,$89,$00,$F8,$F8,$8B,$00,$F8,$00,$8D,$00,$F8,$08,$8F,$00
B1CD_83D1:
; data region $39A3D1-$39A3E3 (unused): frame 31 (pointer $83D1) header +0..+$12 in the kernel frame-record format: CHR address $0000, palette pointers $83F5/$0000/$0000/$0000, hitbox bytes $08/$10/$08/$10/$08/$10/$08/$10, +$12 = $4C (the same values as the other frames of this table); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox), and its caller DrawObjects $F96D has no caller (no JSR/JMP, word or immediate pair for it in banks 1C8-1CF): the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B1CD_83F5             ; 83D3
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$4C,$04
    .byte $F8,$F0,$91,$00,$F8,$F8,$93,$00,$F8,$00,$95,$00,$F8,$08,$97,$00
B1CD_83F5:
    .byte $09,$16,$2D,$27,$10,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
StopAllSounds:
; clear the sound number of all six channels, then SilenceApu
    LDA #$00                    ; 8435
    STX SndPtr                  ; 8437
    TAX                         ; 8439
B1CD_843A:
    STA SndChanSound,X          ; 843A
    INX                         ; 843D
    CPX #$06                    ; 843E
    BCC B1CD_843A               ; 8440
    STA SndFrameDivider         ; 8442
    LDX SndPtr                  ; 8445
SilenceApu:
; triangle off and on, square/noise volume $30, sweeps $7F (ApuWriteDelay after each write)
    LDA #$0B                    ; 8447
    STA SND_CHN                 ; 8449
    LDA #$00                    ; 844C
    STA TRI_LINEAR              ; 844E
    LDA #$0F                    ; 8451
    STA SND_CHN                 ; 8453
    LDA #$30                    ; 8456
    STA SQ1_VOL                 ; 8458
    JSR ApuWriteDelay           ; 845B
    STA SQ2_VOL                 ; 845E
    JSR ApuWriteDelay           ; 8461
    STA NOISE_VOL               ; 8464
    JSR ApuWriteDelay           ; 8467
    LDA #$7F                    ; 846A
    JSR ApuWriteDelay           ; 846C
    STA SQ1_SWEEP               ; 846F
    JSR ApuWriteDelay           ; 8472
    STA SQ2_SWEEP               ; 8475
    RTS                         ; 8478
PlaySound:
; A = sound number: kept in RAM; >= $37 goes elsewhere, >= $28 StopAllSounds first; then StartSoundTracks
    STA SndCurSound             ; 8479
    CMP #$37                    ; 847C
    BCC B1CD_8483               ; 847E
    JMP PlayDmcSample           ; 8480
B1CD_8483:
    CMP #$28                    ; 8483
    BCC B1CD_848A               ; 8485
    JSR StopAllSounds           ; 8487
B1CD_848A:
    JMP StartSoundTracks        ; 848A
StartSoundTracks:
; the sound's track list from a pointer table: for each track, if the sound outranks the channel's current one, set the channel's data pointer and reset its state
    STX SndScratch              ; 848D
    STY SndScratch+1            ; 848F
    LDA SndCurSound             ; 8491
    ASL A                       ; 8494
    TAY                         ; 8495
    LDA B1CD_9500,Y             ; 8496
    STA SndHeaderPtr            ; 8499
    INY                         ; 849B
    LDA B1CD_9500,Y             ; 849C
    STA SndHeaderPtr+1          ; 849F
    LDY #$00                    ; 84A1
    LDA (SndHeaderPtr),Y        ; 84A3
    STA SndTrackCount           ; 84A5
B1CD_84A7:
    INY                         ; 84A7
    LDA (SndHeaderPtr),Y        ; 84A8
    TAX                         ; 84AA
    LDA SndCurSound             ; 84AB
    CMP SndChanSound,X          ; 84AE
    BCS B1CD_84B8               ; 84B1
    INY                         ; 84B3
    INY                         ; 84B4
    JMP B1CD_851E               ; 84B5
B1CD_84B8:
    INY                         ; 84B8
    LDA (SndHeaderPtr),Y        ; 84B9
    STA SndStreamLo,X           ; 84BB
    STA SndTrackPtr             ; 84BE
    INY                         ; 84C0
    LDA (SndHeaderPtr),Y        ; 84C1
    STA SndStreamHi,X           ; 84C3
    STA SndTrackPtr+1           ; 84C6
    LDA #$00                    ; 84C8
    STA SndLoopCount,X          ; 84CA
    LDA #$01                    ; 84CD
    STA SndNoteTimer,X          ; 84CF
    CPX #$03                    ; 84D2
    BEQ B1CD_8502               ; 84D4
    LDA #$F8                    ; 84D6
    STA SndPeriodHiLast,X       ; 84D8
    CPX #$05                    ; 84DB
    BEQ B1CD_8502               ; 84DD
    LDA #$00                    ; 84DF
    STA SndChanMode,X           ; 84E1
    STA SndVolumeLimit,X        ; 84E4
    STA SndPeriodOffset,X       ; 84E7
    CPX #$04                    ; 84EA
    BEQ B1CD_8502               ; 84EC
    STA SndTranspose,X          ; 84EE
    CPX #$02                    ; 84F1
    BEQ B1CD_8502               ; 84F3
    STA SndAltDuty,X            ; 84F5
    LDA #$01                    ; 84F8
    STA SndPitchEnvDelay,X      ; 84FA
    LDA #$80                    ; 84FD
    STA SndEchoMode,X           ; 84FF
B1CD_8502:
    STY SndPtr                  ; 8502
    LDY #$00                    ; 8504
    LDA (SndTrackPtr),Y         ; 8506
    INY                         ; 8508
    CMP #$10                    ; 8509
    BCC B1CD_8512               ; 850B
    CPX #$04                    ; 850D
    BEQ B1CD_8512               ; 850F
    DEY                         ; 8511
B1CD_8512:
    TYA                         ; 8512
    STA SndChanFlags,X          ; 8513
    LDY SndPtr                  ; 8516
    LDA SndCurSound             ; 8518
    STA SndChanSound,X          ; 851B
B1CD_851E:
    DEC SndTrackCount           ; 851E
    BMI B1CD_8525               ; 8520
    JMP B1CD_84A7               ; 8522
B1CD_8525:
    LDX SndScratch              ; 8525
    LDY SndScratch+1            ; 8527
    RTS                         ; 8529
; data region $39A52A-$39A52A (unused): bank 1CD $852A: first byte (STA opcode) of the sound driver's mute routine at $852A (STA $055D / CMP #$00 / BEQ $8534 / JMP $8447 / LDA $050B / BNE $8545 / LDA $0507 / BEQ $8545 / LDX #$00 / LDY #$00 / JSR $8550 / RTS; the rest is noted at $852B); its only caller is the JSR $852A at $8594 in the sound driver's frame-divider entry $8576 (LDA $056A / BEQ / INC ... RTS, then at $858C the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 1C8-1CF gives $8576 or $858C (the live driver enters at $8597, the instruction after that JSR), and none gives an address inside the routine (not counted: the byte pairs at 1CF:$F868, 1CF:$F86D, 1CF:$F8A8, 1CF:$F8AD, 1CF:$F8E9, 10 more: a zero-page operand and the next opcode); the read flag in the log is only the discarded read after the RTS at $8529
    .byte $8D
; data region $39A52B-$39A545 (unused): rest of the sound driver routine at $852A (its first byte is identified): STA $055D, CMP #0, BEQ, JMP SilenceApu $8447, else unless channel 0 is busy JSR RestoreMusicChannel $8550 for channel 0, RTS; the same code as ApplySoundMute in Fungi ($02C:$80F6) and $8B7C in Patch'n Go; its only caller is the JSR at $8594 inside the unused routine at $8576 (no other operand, word or immediate pair for $852A in banks 1C8-1CF)
    .byte $5D,$05,$C9,$00,$F0,$03,$4C,$47,$84,$AD,$0B,$05,$D0,$0C,$AD,$07
    .byte $05,$F0,$07,$A2,$00,$A0,$00,$20,$50,$85,$60
B1CD_8546:
    LDA #$30                    ; 8546
    STA SQ1_VOL,X               ; 8548
    JSR ApuWriteDelay           ; 854B
    BNE B1CD_8562               ; 854E
RestoreMusicChannel:
; sound driver: when an effect channel ends, rewrites the music channel's volume and period registers unless it is resting (same code as RestoreMusicChannel in other games)
    LDA SndChanFlags,X          ; 8550
    AND #$41                    ; 8553
    ORA SndMuteFlag             ; 8555
    BNE B1CD_8546               ; 8558
    LDA SndChanVolume,X         ; 855A
    JSR RefreshChannelVolume    ; 855D
    LDX #$00                    ; 8560
B1CD_8562:
    LDA SndPeriodLoLast,X       ; 8562
    STA SQ1_LO,Y                ; 8565
    JSR ApuWriteDelay           ; 8568
    LDA SndPeriodHiLast,X       ; 856B
    ORA #$08                    ; 856E
    STA SQ1_HI,Y                ; 8570
    JMP ApuWriteDelay           ; 8573
; data region $39A576-$39A596 (unused): sound driver entry that nothing calls: frame divider ($056A, counter $0570: returns on all but every $056A-th frame), then the mute routine $852A when the mute request $0500 differs from $0569, then runs into UpdateSoundChannels $8597; the same code as the library code at $02C:$8142 in Fungi; UpdateSound calls UpdateSoundChannels directly, and no operand, word or immediate pair in banks 1C8-1CF gives $8576
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$2A
    .byte $85
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for each channel that has a sound
    LDX #$00                    ; 8597
    LDY #$00                    ; 8599
B1CD_859B:
    STX SndCurChannel           ; 859B
    STY SndCurRegOffset         ; 859E
    LDA SndChanSound,X          ; 85A1
    BEQ B1CD_85A9               ; 85A4
    JSR UpdateSoundChannel      ; 85A6
B1CD_85A9:
    INX                         ; 85A9
    CPX #$06                    ; 85AA
    BEQ B1CD_85B5               ; 85AC
    LDA B1CD_91FB,X             ; 85AE
    TAY                         ; 85B1
    JMP B1CD_859B               ; 85B2
B1CD_85B5:
    RTS                         ; 85B5
UpdateSoundChannel:
; count down the channel's note timer and read its next commands, or run its envelope
    JSR SelectSoundStubY        ; 85B6
    LDA SndMuteFlag             ; 85B9
    BEQ B1CD_85C5               ; 85BC
    LDA SndChanSound,X          ; 85BE
    CMP #$27                    ; 85C1
    BNE B1CD_85B5               ; 85C3
B1CD_85C5:
    DEC SndNoteTimer,X          ; 85C5
    BNE B1CD_85DC               ; 85C8
    LDY #$00                    ; 85CA
    LDA SndStreamLo,X           ; 85CC
    STA SndStreamPtr            ; 85CF
    LDA SndStreamHi,X           ; 85D1
    STA SndStreamPtr+1          ; 85D4
    LDA SndChanFlags,X          ; 85D6
    JMP RunSoundStream          ; 85D9
B1CD_85DC:
    CPX #$02                    ; 85DC
    BEQ B1CD_8651               ; 85DE
    BCS B1CD_85B5               ; 85E0
    LDA SndChanFlags,X          ; 85E2
    AND #$41                    ; 85E5
    BNE B1CD_85B5               ; 85E7
    LDA SndEchoMode,X           ; 85E9
    BMI B1CD_8612               ; 85EC
    LDA SndChanTempo,X          ; 85EE
    STA SndPtr                  ; 85F1
    LDA SndEchoMode,X           ; 85F3
    AND #$10                    ; 85F6
    BEQ B1CD_85FF               ; 85F8
    LDA SndPtr                  ; 85FA
    ASL A                       ; 85FC
    STA SndPtr                  ; 85FD
B1CD_85FF:
    LDA SndNoteTimer,X          ; 85FF
B1CD_8602:
    SEC                         ; 8602
    SBC SndPtr                  ; 8603
    BEQ B1CD_8641               ; 8605
    BCS B1CD_8602               ; 8607
B1CD_8609:
    LDA SndChanFlags,X          ; 8609
    AND #$06                    ; 860C
    CMP #$06                    ; 860E
    BEQ B1CD_8621               ; 8610
B1CD_8612:
    LDA SndChanMode,X           ; 8612
    AND #$10                    ; 8615
    BEQ B1CD_8621               ; 8617
    DEC SndPitchEnvDelay,X      ; 8619
    BNE B1CD_8621               ; 861C
    INC SndPitchEnvDelay,X      ; 861E
B1CD_8621:
    DEC SndVolEnvDelay,X        ; 8621
    BNE B1CD_8640               ; 8624
    INC SndVolEnvDelay,X        ; 8626
    JSR CheckNoteRelease        ; 8629
    LDA SndChanFlags,X          ; 862C
    AND #$06                    ; 862F
    TAY                         ; 8631
    LDA B1CD_9201,Y             ; 8632
    STA SndPtr                  ; 8635
    INY                         ; 8637
    LDA B1CD_9201,Y             ; 8638
    STA SndPtr+1                ; 863B
    JMP (SndPtr)                ; 863D
B1CD_8640:
    RTS                         ; 8640
B1CD_8641:
    LDA SndNotePeriodLo,X       ; 8641
    STA SndPeriod               ; 8644
    LDA SndNotePeriodHi,X       ; 8646
    STA SndPeriod+1             ; 8649
    JSR StorePeriodHistory      ; 864B
    JMP B1CD_8609               ; 864E
B1CD_8651:
    INC SndTriangleTick         ; 8651
    LDA SndTriangleTick         ; 8654
    AND #$40                    ; 8657
    BNE B1CD_867C               ; 8659
    LDA SndTriangleTick         ; 865B
    AND #$0F                    ; 865E
    BNE B1CD_867C               ; 8660
    LDA SndNoteLevel,X          ; 8662
    BEQ B1CD_867C               ; 8665
    CMP #$80                    ; 8667
    BCS B1CD_867C               ; 8669
    LDA SndTriLinear            ; 866B
    SEC                         ; 866E
    SBC #$40                    ; 866F
    BCC B1CD_867C               ; 8671
    STA SndTriLinear            ; 8673
; data region $39A676-$39A676 (code): code reachable from executed code but not decoded: BCC fall-through at $8671
    STA TRI_LINEAR              ; 8676
    JSR ApuWriteDelay           ; 8679
B1CD_867C:
    RTS                         ; 867C
StepVolumeEnvelope:
; envelope table entry for the channel: duration in the high nibble, volume in the low, $FE loops; volume | duty to the channel's volume register
    LDA SndVolEnvelope,X        ; 867D
    ASL A                       ; 8680
    TAY                         ; 8681
    LDA B1CD_9279,Y             ; 8682
    STA SndPtr                  ; 8685
    INY                         ; 8687
    LDA B1CD_9279,Y             ; 8688
    STA SndPtr+1                ; 868B
B1CD_868D:
    LDA SndVolEnvStep,X         ; 868D
    TAY                         ; 8690
    LDA (SndPtr),Y              ; 8691
    CMP #$FB                    ; 8693
    BCS B1CD_86F2               ; 8695
    CMP #$10                    ; 8697
    BCC B1CD_86A2               ; 8699
    LSR A                       ; 869B
    LSR A                       ; 869C
    LSR A                       ; 869D
    LSR A                       ; 869E
    STA SndVolEnvDelay,X        ; 869F
B1CD_86A2:
    INC SndVolEnvStep,X         ; 86A2
    LDA (SndPtr),Y              ; 86A5
    AND #$0F                    ; 86A7
    BEQ SetChannelVolume        ; 86A9
    SEC                         ; 86AB
    SBC SndVolumeDrop,X         ; 86AC
    BCC B1CD_86B5               ; 86AF
    BEQ B1CD_86B5               ; 86B1
    BNE SetChannelVolume        ; 86B3
B1CD_86B5:
    LDA #$01                    ; 86B5
SetChannelVolume:
; sound driver: A stored as the channel volume, then falls into RefreshChannelVolume (same code as SetChannelVolume in other games)
    STA SndChanVolume,X         ; 86B7
RefreshChannelVolume:
; sound driver: channel volume less its fade, ORed with the duty, to the channel's volume register unless the channel is taken over (same code as RefreshChannelVolume in other games)
    ORA SndChanVolume,X         ; 86BA
    BEQ B1CD_86C7               ; 86BD
    SEC                         ; 86BF
    SBC SndVolumeLimit,X        ; 86C0
    BCC B1CD_86E4               ; 86C3
    BEQ B1CD_86E4               ; 86C5
B1CD_86C7:
    STA SndPtr                  ; 86C7
    LDA SndChanMode,X           ; 86C9
    AND #$20                    ; 86CC
    BNE B1CD_86E8               ; 86CE
    LDA SndPtr                  ; 86D0
    ORA SndChanDuty,X           ; 86D2
B1CD_86D5:
    JSR GetChannelRegOffset     ; 86D5
    BCS B1CD_86E0               ; 86D8
    STA SQ1_VOL,X               ; 86DA
    JSR ApuWriteDelay           ; 86DD
B1CD_86E0:
    LDX SndCurChannel           ; 86E0
    RTS                         ; 86E3
B1CD_86E4:
    LDA #$01                    ; 86E4
    BNE B1CD_86C7               ; 86E6
B1CD_86E8:
    LDA SndAltDuty,X            ; 86E8
    AND #$F0                    ; 86EB
    ORA SndPtr                  ; 86ED
    JMP B1CD_86D5               ; 86EF
B1CD_86F2:
    CMP #$FE                    ; 86F2
    BEQ B1CD_8704               ; 86F4
    BCS B1CD_8777               ; 86F6
    INC SndVolEnvStep,X         ; 86F8
    LDA SndVolEnvStep,X         ; 86FB
    STA SndVolEnvLoopStep,X     ; 86FE
    JMP B1CD_868D               ; 8701
B1CD_8704:
    INY                         ; 8704
    INC SndVolEnvLoopCount,X    ; 8705
    LDA (SndPtr),Y              ; 8708
    CMP SndVolEnvLoopCount,X    ; 870A
    BNE B1CD_8720               ; 870D
    LDA #$00                    ; 870F
    STA SndVolEnvLoopCount,X    ; 8711
    STA SndVolEnvLoopStep,X     ; 8714
    INC SndVolEnvStep,X         ; 8717
    INC SndVolEnvStep,X         ; 871A
    JMP B1CD_868D               ; 871D
B1CD_8720:
    LDA SndVolEnvLoopStep,X     ; 8720
    STA SndVolEnvStep,X         ; 8723
    JMP B1CD_868D               ; 8726
B1CD_8729:
; data region $39A729-$39A73C (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $862F
    DEC SndVolEnvStep,X         ; 8729
    BMI B1CD_8777               ; 872C
    DEC SndChanVolume,X         ; 872E
    BMI B1CD_8739               ; 8731
    LDA SndChanVolume,X         ; 8733
    JMP SetChannelVolume        ; 8736
B1CD_8739:
    INC SndChanVolume,X         ; 8739
    RTS                         ; 873C
B1CD_873D:
    LDA SndChanFlags,X          ; 873D
    AND #$02                    ; 8740
    BNE B1CD_878E               ; 8742
CheckNoteRelease:
; sound driver: when the note time left drops below the release point, sets the release bits of the channel flags (same code as CheckNoteRelease in other games)
    LDA SndChanFlags,X          ; 8744
    AND #$06                    ; 8747
    CMP #$06                    ; 8749
    BEQ B1CD_8781               ; 874B
    LDA SndNoteTimer,X          ; 874D
    CMP SndReleaseTime,X        ; 8750
    BCS B1CD_8781               ; 8753
    LDA SndChanFlags,X          ; 8755
    ORA #$06                    ; 8758
    STA SndChanFlags,X          ; 875A
    LDA SndAltDuty,X            ; 875D
    AND #$0C                    ; 8760
    BNE B1CD_8782               ; 8762
    JMP SetAltDutyFlagFromBit1  ; 8764
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel flags when bit 1 of the channel's envelope byte is set (same code as SetAltDutyFlagFromBit1 in other games)
    LDA SndAltDuty,X            ; 8767
    AND #$02                    ; 876A
    BEQ B1CD_8776               ; 876C
    LDA SndChanMode,X           ; 876E
    ORA #$20                    ; 8771
    STA SndChanMode,X           ; 8773
B1CD_8776:
    RTS                         ; 8776
B1CD_8777:
    LDA SndChanFlags,X          ; 8777
    ORA #$04                    ; 877A
    AND #$FD                    ; 877C
    STA SndChanFlags,X          ; 877E
B1CD_8781:
    RTS                         ; 8781
B1CD_8782:
    LSR A                       ; 8782
    LSR A                       ; 8783
    STA SndPtr                  ; 8784
    JSR SetAltDutyFlagFromBit1  ; 8786
    LDA SndPtr                  ; 8789
    JMP SetChannelVolume        ; 878B
B1CD_878E:
    LDA SndEchoMode,X           ; 878E
    BMI B1CD_87BD               ; 8791
    STY SndPtr                  ; 8793
    LDA SndEchoMode,X           ; 8795
    AND #$0F                    ; 8798
    STA SndScratch              ; 879A
    LDA SndPeriodHistIndex,X    ; 879C
    SEC                         ; 879F
    SBC #$01                    ; 87A0
    AND #$03                    ; 87A2
    SEC                         ; 87A4
    SBC SndScratch              ; 87A5
    AND #$03                    ; 87A7
    CPX #$01                    ; 87A9
    BNE B1CD_87AF               ; 87AB
    ORA #$04                    ; 87AD
B1CD_87AF:
    TAY                         ; 87AF
    LDA SndPeriodHistLo,Y       ; 87B0
    STA SndPeriod               ; 87B3
    LDA SndPeriodHistHi,Y       ; 87B5
    STA SndPeriod+1             ; 87B8
    JSR WritePeriodRegisters    ; 87BA
B1CD_87BD:
    LDA SndAltDuty,X            ; 87BD
    AND #$0C                    ; 87C0
    BNE B1CD_8781               ; 87C2
    LDA SndVolEnvelope,X        ; 87C4
    BMI B1CD_87EE               ; 87C7
    LDA SndVolEnvStep,X         ; 87C9
    BMI B1CD_87EE               ; 87CC
    DEC SndFadeTimer,X          ; 87CE
    BEQ B1CD_87D6               ; 87D1
    JMP StepVolumeEnvelope      ; 87D3
B1CD_87D6:
    INC SndVolumeDrop,X         ; 87D6
    LDA SndVolumeDrop,X         ; 87D9
    CMP #$10                    ; 87DC
    BCC B1CD_87E5               ; 87DE
    LDA #$0F                    ; 87E0
    STA SndVolumeDrop,X         ; 87E2
B1CD_87E5:
    LDA SndFadeRate,X           ; 87E5
    STA SndFadeTimer,X          ; 87E8
    JMP StepVolumeEnvelope      ; 87EB
B1CD_87EE:
    DEC SndFadeTimer,X          ; 87EE
    BNE B1CD_8781               ; 87F1
    LDA SndFadeRate,X           ; 87F3
    STA SndFadeTimer,X          ; 87F6
    DEC SndChanVolume,X         ; 87F9
    BMI B1CD_8807               ; 87FC
    LDA #$01                    ; 87FE
    CMP SndChanVolume,X         ; 8800
    BEQ B1CD_8807               ; 8803
    BCS B1CD_880D               ; 8805
B1CD_8807:
    LDA SndChanVolume,X         ; 8807
    JMP RefreshChannelVolume    ; 880A
B1CD_880D:
    INC SndChanVolume,X         ; 880D
    RTS                         ; 8810
UpdatePitchEnvelope:
; sound driver: next step of the channel's pitch envelope, scaled (ScalePitchStep), added to or subtracted from the period (same code as UpdatePitchEnvelope in other games)
    LDA SndPitchEnvelope,X      ; 8811
    ASL A                       ; 8814
    TAY                         ; 8815
    LDA B1CD_9279,Y             ; 8816
    STA SndPtr                  ; 8819
    INY                         ; 881B
    LDA B1CD_9279,Y             ; 881C
    STA SndPtr+1                ; 881F
    LDA SndPitchEnvStep,X       ; 8821
    TAY                         ; 8824
    LDA (SndPtr),Y              ; 8825
    CMP #$FB                    ; 8827
    BCS B1CD_889D               ; 8829
    CMP #$10                    ; 882B
    BCC B1CD_8836               ; 882D
    LSR A                       ; 882F
    LSR A                       ; 8830
    LSR A                       ; 8831
    LSR A                       ; 8832
    STA SndPitchEnvDelay,X      ; 8833
B1CD_8836:
    INC SndPitchEnvStep,X       ; 8836
    LDA (SndPtr),Y              ; 8839
    AND #$0F                    ; 883B
    STA SndPtr                  ; 883D
    CMP #$08                    ; 883F
    BCS B1CD_884A               ; 8841
    JSR ScalePitchStep          ; 8843
    JSR AddPitchStep            ; 8846
    RTS                         ; 8849
B1CD_884A:
    LDA #$10                    ; 884A
    SEC                         ; 884C
    SBC SndPtr                  ; 884D
    STA SndPtr                  ; 884F
    JSR ScalePitchStep          ; 8851
    JSR SubtractPitchStep       ; 8854
    RTS                         ; 8857
ScalePitchStep:
; sound driver: the step value times the channel's pitch-step scale, by repeated addition (same code as ScalePitchStep in other games)
    LDA SndPitchEnvScale,X      ; 8858
    TAX                         ; 885B
    LDA SndPtr                  ; 885C
B1CD_885E:
    DEX                         ; 885E
    BEQ B1CD_8867               ; 885F
    CLC                         ; 8861
    ADC SndPtr                  ; 8862
    JMP B1CD_885E               ; 8864
B1CD_8867:
    LDX SndCurChannel           ; 8867
    STA SndPtr                  ; 886A
    RTS                         ; 886C
AddPitchStep:
; sound driver: period work bytes = the channel's base period + A (same code as AddPitchStep in other games)
    CLC                         ; 886D
    ADC SndNotePeriodLo,X       ; 886E
    STA SndPeriod               ; 8871
    BCC B1CD_887D               ; 8873
    LDA SndNotePeriodHi,X       ; 8875
    STA SndPeriod+1             ; 8878
    INC SndPeriod+1             ; 887A
    RTS                         ; 887C
B1CD_887D:
    LDA SndNotePeriodHi,X       ; 887D
    STA SndPeriod+1             ; 8880
    RTS                         ; 8882
SubtractPitchStep:
; sound driver: period work bytes = the channel's base period minus the step value (same code as SubtractPitchStep in other games)
    LDA SndNotePeriodLo,X       ; 8883
    SEC                         ; 8886
    SBC SndPtr                  ; 8887
    BCS B1CD_8895               ; 8889
    STA SndPeriod               ; 888B
    LDA SndNotePeriodHi,X       ; 888D
    STA SndPeriod+1             ; 8890
    DEC SndPeriod+1             ; 8892
    RTS                         ; 8894
B1CD_8895:
    STA SndPeriod               ; 8895
    LDA SndNotePeriodHi,X       ; 8897
    STA SndPeriod+1             ; 889A
    RTS                         ; 889C
B1CD_889D:
    CMP #$FE                    ; 889D
    BEQ B1CD_88AF               ; 889F
    BCS B1CD_88D4               ; 88A1
    INC SndPitchEnvStep,X       ; 88A3
    LDA SndPitchEnvStep,X       ; 88A6
    STA SndPitchEnvLoopStep,X   ; 88A9
    JMP UpdatePitchEnvelope     ; 88AC
B1CD_88AF:
    INY                         ; 88AF
    INC SndPitchEnvLoopCount,X  ; 88B0
    LDA (SndPtr),Y              ; 88B3
    CMP SndPitchEnvLoopCount,X  ; 88B5
    BNE B1CD_88CB               ; 88B8
    LDA #$00                    ; 88BA
    STA SndPitchEnvLoopCount,X  ; 88BC
    STA SndPitchEnvLoopStep,X   ; 88BF
    INC SndPitchEnvStep,X       ; 88C2
    INC SndPitchEnvStep,X       ; 88C5
    JMP UpdatePitchEnvelope     ; 88C8
B1CD_88CB:
    LDA SndPitchEnvLoopStep,X   ; 88CB
    STA SndPitchEnvStep,X       ; 88CE
    JMP UpdatePitchEnvelope     ; 88D1
B1CD_88D4:
    LDA #$FF                    ; 88D4
    STA SndPitchEnvDelay,X      ; 88D6
    RTS                         ; 88D9
RunSoundStream:
; A = channel flags: bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0
    LSR A                       ; 88DA
    BCC ParseCommandsFormat0    ; 88DB
    JMP ParseCommandsFormat1    ; 88DD
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a table, other bytes are notes (same code as ParseCommandsFormat0 in other games)
    LDA SndCurChannel           ; 88E0
    CMP #$03                    ; 88E3
    BEQ B1CD_890D               ; 88E5
    LDA (SndStreamPtr),Y        ; 88E7
    AND #$F0                    ; 88E9
    CMP #$C0                    ; 88EB
    BCS B1CD_88F2               ; 88ED
    JMP StartNote               ; 88EF
B1CD_88F2:
    AND #$30                    ; 88F2
    LSR A                       ; 88F4
    LSR A                       ; 88F5
    LSR A                       ; 88F6
    TAX                         ; 88F7
    LDA B1CD_9215,X             ; 88F8
    STA SndPtr                  ; 88FB
    INX                         ; 88FD
    LDA B1CD_9215,X             ; 88FE
    STA SndPtr+1                ; 8901
    LDX SndCurChannel           ; 8903
    LDA (SndStreamPtr),Y        ; 8906
    AND #$0F                    ; 8908
    JMP (SndPtr)                ; 890A
B1CD_890D:
    LDA (SndStreamPtr),Y        ; 890D
    AND #$F0                    ; 890F
    CMP #$F0                    ; 8911
    BNE B1CD_8923               ; 8913
    LDA (SndStreamPtr),Y        ; 8915
    AND #$0F                    ; 8917
    CMP #$0B                    ; 8919
    BCS B1CD_8920               ; 891B
    JMP SetNoteLengthFromCommand; 891D
B1CD_8920:
    JMP RunStreamControl        ; 8920
B1CD_8923:
    CMP #$E0                    ; 8923
    BEQ B1CD_8969               ; 8925
    CMP #$D0                    ; 8927
    BEQ B1CD_892E               ; 8929
    JMP SetNoteLengthFromCommand; 892B
B1CD_892E:
    LDA (SndStreamPtr),Y        ; 892E
    AND #$0F                    ; 8930
    STA SndChanTempo,X          ; 8932
    LDA SndChanFlags,X          ; 8935
    AND #$7F                    ; 8938
    STA SndChanFlags,X          ; 893A
    INY                         ; 893D
    JMP B1CD_890D               ; 893E
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; 8941
    LSR A                       ; 8943
    LSR A                       ; 8944
    LSR A                       ; 8945
    LSR A                       ; 8946
    CMP #$0F                    ; 8947
    BNE B1CD_8951               ; 8949
    LDA #$0F                    ; 894B
    STA SND_CHN                 ; 894D
    RTS                         ; 8950
B1CD_8951:
    CMP #$0C                    ; 8951
    BNE B1CD_8956               ; 8953
    RTS                         ; 8955
B1CD_8956:
    TAX                         ; 8956
    LDA SndChanFlags+3          ; 8957
    BMI B1CD_8994               ; 895A
    LDA B1CD_91EF,X             ; 895C
    LDX SndCurChannel           ; 895F
; data region $39A962-$39A962 (code): code reachable from executed code but not decoded: LDX fall-through at $895F, reached by BEQ at $8D18
    CMP #$37                    ; 8962
; data region $39A964-$39A968 (code): code reachable from executed code but not decoded: CMP fall-through at $8962, reached by BEQ at $8D18
    BCS PlayDmcSample           ; 8964
    JMP PlayDrumSound           ; 8966
B1CD_8969:
    LDA SndChanFlags,X          ; 8969
    ORA #$80                    ; 896C
    STA SndChanFlags,X          ; 896E
    LDA (SndStreamPtr),Y        ; 8971
    AND #$0F                    ; 8973
    CMP #$04                    ; 8975
    BNE B1CD_8982               ; 8977
    LDA #$03                    ; 8979
    STA SndDrumKitOffset        ; 897B
B1CD_897E:
    INY                         ; 897E
    JMP B1CD_890D               ; 897F
B1CD_8982:
    CMP #$03                    ; 8982
    BNE B1CD_898B               ; 8984
    LDA #$0F                    ; 8986
    STA SndDrumKitOffset        ; 8988
B1CD_898B:
    BNE B1CD_897E               ; 898B
    LDA #$1B                    ; 898D
    STA SndDrumKitOffset        ; 898F
    BNE B1CD_897E               ; 8992
B1CD_8994:
    TXA                         ; 8994
    CLC                         ; 8995
    ADC SndDrumKitOffset        ; 8996
    BNE B1CD_89A4               ; 8999
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 899B
    SBC #$35                    ; 899C
    STA SndCurSound             ; 899E
    LDA SndCurSound             ; 89A1
B1CD_89A4:
    ASL A                       ; 89A4
    ASL A                       ; 89A5
    TAX                         ; 89A6
    LDA #$0F                    ; 89A7
    STA SND_CHN                 ; 89A9
    LDA B1CD_9443,X             ; 89AC
    STA DMC_FREQ                ; 89AF
    LDA B1CD_9444,X             ; 89B2
    STA DMC_RAW                 ; 89B5
    LDA B1CD_9445,X             ; 89B8
    STA DMC_START               ; 89BB
    LDA B1CD_9446,X             ; 89BE
    STA DMC_LEN                 ; 89C1
    LDA #$1F                    ; 89C4
    STA SND_CHN                 ; 89C6
    LDX #$03                    ; 89C9
    RTS                         ; 89CB
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA notes, $FB-$FF flow commands, high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games)
    LDA (SndStreamPtr),Y        ; 89CC
    CMP #$E6                    ; 89CE
    BCS B1CD_89D5               ; 89D0
    JMP B1CD_89EA               ; 89D2
B1CD_89D5:
    CMP #$F0                    ; 89D5
    BCC B1CD_89E6               ; 89D7
    AND #$0F                    ; 89D9
    CMP #$0B                    ; 89DB
    BCC B1CD_89E2               ; 89DD
    JMP RunStreamControl        ; 89DF
B1CD_89E2:
    LDA (SndStreamPtr),Y        ; 89E2
    BNE B1CD_89EA               ; 89E4
B1CD_89E6:
    CPX #$05                    ; 89E6
    BEQ B1CD_89EA               ; 89E8
B1CD_89EA:
    AND #$F0                    ; 89EA
    CMP #$00                    ; 89EC
    BNE B1CD_8A63               ; 89EE
    LDA (SndStreamPtr),Y        ; 89F0
    AND #$0F                    ; 89F2
    BNE B1CD_89F9               ; 89F4
    JMP B1CD_8A63               ; 89F6
B1CD_89F9:
    STA SndChanTempo,X          ; 89F9
    LDA SndChanFlags,X          ; 89FC
    AND #$F9                    ; 89FF
    STA SndChanFlags,X          ; 8A01
    INY                         ; 8A04
    LDA (SndStreamPtr),Y        ; 8A05
    CPX #$02                    ; 8A07
    BEQ B1CD_8A51               ; 8A09
    CPX #$05                    ; 8A0B
    BNE B1CD_8A17               ; 8A0D
    LDA #$30                    ; 8A0F
    STA SndChanDuty,X           ; 8A11
    JMP B1CD_8A5B               ; 8A14
B1CD_8A17:
    STA SndChanDuty,X           ; 8A17
    INY                         ; 8A1A
    LDA (SndStreamPtr),Y        ; 8A1B
    CMP #$88                    ; 8A1D
    BEQ B1CD_8A44               ; 8A1F
    LDA SndChanFlags,X          ; 8A21
    ORA #$80                    ; 8A24
    STA SndChanFlags,X          ; 8A26
    LDA (SndStreamPtr),Y        ; 8A29
B1CD_8A2B:
    CPX #$04                    ; 8A2B
    BNE B1CD_8A32               ; 8A2D
    STA SndSweepCh4             ; 8A2F
B1CD_8A32:
    JSR GetChannelRegOffset     ; 8A32
    BCS B1CD_8A3D               ; 8A35
    STA SQ1_SWEEP,X             ; 8A37
    JSR ApuWriteDelay           ; 8A3A
B1CD_8A3D:
    LDX SndCurChannel           ; 8A3D
    INY                         ; 8A40
B1CD_8A41:
    JMP ParseCommandsFormat1    ; 8A41
B1CD_8A44:
    LDA SndChanFlags,X          ; 8A44
    AND #$7F                    ; 8A47
    STA SndChanFlags,X          ; 8A49
    LDA #$7F                    ; 8A4C
    JMP B1CD_8A2B               ; 8A4E
B1CD_8A51:
    STA TRI_LINEAR              ; 8A51
    JSR ApuWriteDelay           ; 8A54
    INY                         ; 8A57
    JMP ParseCommandsFormat1    ; 8A58
B1CD_8A5B:
    CMP #$00                    ; 8A5B
    BNE B1CD_8A41               ; 8A5D
    INY                         ; 8A5F
    JMP ParseCommandsFormat1    ; 8A60
B1CD_8A63:
    CPX #$05                    ; 8A63
    BNE B1CD_8A6E               ; 8A65
    LDA (SndStreamPtr),Y        ; 8A67
    CMP #$10                    ; 8A69
    BNE B1CD_8A6E               ; 8A6B
    INY                         ; 8A6D
B1CD_8A6E:
    LDA SndChanTempo,X          ; 8A6E
    STA SndNoteTimer,X          ; 8A71
    LDA (SndStreamPtr),Y        ; 8A74
    CPX #$02                    ; 8A76
    BEQ B1CD_8A9D               ; 8A78
    LSR A                       ; 8A7A
    LSR A                       ; 8A7B
    LSR A                       ; 8A7C
    LSR A                       ; 8A7D
    STA SndNoteLevel,X          ; 8A7E
    CPX #$05                    ; 8A81
    BEQ B1CD_8A8F               ; 8A83
    LDA SndChanDuty,X           ; 8A85
    AND #$10                    ; 8A88
    BEQ B1CD_8AB9               ; 8A8A
    LDA SndNoteLevel,X          ; 8A8C
B1CD_8A8F:
    ORA SndChanDuty,X           ; 8A8F
B1CD_8A92:
    JSR GetChannelRegOffset     ; 8A92
    BCS B1CD_8A9D               ; 8A95
    STA SQ1_VOL,X               ; 8A97
    JSR ApuWriteDelay           ; 8A9A
B1CD_8A9D:
    LDX SndCurChannel           ; 8A9D
    LDA (SndStreamPtr),Y        ; 8AA0
    AND #$0F                    ; 8AA2
    CPX #$05                    ; 8AA4
    BEQ B1CD_8AB1               ; 8AA6
    STA SndPeriod+1             ; 8AA8
    LDA (SndStreamPtr),Y        ; 8AAA
    BEQ B1CD_8AB1               ; 8AAC
    INY                         ; 8AAE
    LDA (SndStreamPtr),Y        ; 8AAF
B1CD_8AB1:
    STA SndPeriod               ; 8AB1
    JSR WriteChannelPeriod      ; 8AB3
    JMP SetTrackPointerAfterY   ; 8AB6
B1CD_8AB9:
    LDA SndChanDuty,X           ; 8AB9
    JMP B1CD_8A92               ; 8ABC
StartTriangleNote:
; sound driver: triangle linear counter from the channel setting and the command's low nibble (same code as StartTriangleNote in other games)
    LDA (SndStreamPtr),Y        ; 8ABF
    AND #$0F                    ; 8AC1
    TAX                         ; 8AC3
    INX                         ; 8AC4
    LDA #$00                    ; 8AC5
    STA SndTriangleTick         ; 8AC7
    LDA SndNoteLevel+2          ; 8ACA
    STA SndPtr                  ; 8ACD
    BEQ B1CD_8AE8               ; 8ACF
    CMP #$80                    ; 8AD1
    BCS B1CD_8AFF               ; 8AD3
    INC SndPtr                  ; 8AD5
    LDA SndPtr                  ; 8AD7
B1CD_8AD9:
    DEX                         ; 8AD9
    BEQ B1CD_8AE4               ; 8ADA
    CLC                         ; 8ADC
    ADC SndPtr                  ; 8ADD
    BCS B1CD_8AE8               ; 8ADF
    JMP B1CD_8AD9               ; 8AE1
B1CD_8AE4:
    CMP #$80                    ; 8AE4
    BCC B1CD_8AEA               ; 8AE6
B1CD_8AE8:
    LDA #$90                    ; 8AE8
B1CD_8AEA:
    STA TRI_LINEAR              ; 8AEA
    JSR ApuWriteDelay           ; 8AED
    STA SndTriLinear            ; 8AF0
    LDX SndCurChannel           ; 8AF3
    LDA SndChanMode,X           ; 8AF6
    BPL B1CD_8AFC               ; 8AF9
    RTS                         ; 8AFB
B1CD_8AFC:
    JMP SetNotePeriod           ; 8AFC
B1CD_8AFF:
    SEC                         ; 8AFF
    SBC #$80                    ; 8B00
; data region $39AB02-$39AB02 (code): bank 1CD $8B02: opcode of JMP $8AEA at $8B02 in the sound driver, straight-line code after SBC #$80 at $8B00 (decoded code); not run in the recordings; the read flag in the log is only the discarded read of the page-crossing BEQ at $8BE5; the bytes after it are noted at $8B03
    JMP B1CD_8AEA               ; 8B02
B1CD_8B05:
    LDA #$01                    ; 8B05
    STA SndVolEnvDelay,X        ; 8B07
    LDA SndNoteLevel,X          ; 8B0A
    JSR SetChannelVolume        ; 8B0D
    LDA SndVolEnvelope,X        ; 8B10
    AND #$0F                    ; 8B13
    STA SndVolEnvStep,X         ; 8B15
    LDA SndChanFlags,X          ; 8B18
    AND #$BB                    ; 8B1B
    ORA #$02                    ; 8B1D
    STA SndChanFlags,X          ; 8B1F
    LDA SndChanMode,X           ; 8B22
    AND #$DF                    ; 8B25
    STA SndChanMode,X           ; 8B27
    JMP SetNotePeriod           ; 8B2A
SetAltDutyFlagFromBit0:
; sound driver: bit 5 of the channel flags = bit 0 of the channel's envelope byte (same code as SetAltDutyFlagFromBit0 in other games)
    LDA SndChanMode,X           ; 8B2D
    AND #$DF                    ; 8B30
    STA SndChanMode,X           ; 8B32
    LDA SndAltDuty,X            ; 8B35
    LSR A                       ; 8B38
    BCC B1CD_8B43               ; 8B39
    LDA SndChanMode,X           ; 8B3B
    ORA #$20                    ; 8B3E
    STA SndChanMode,X           ; 8B40
B1CD_8B43:
    RTS                         ; 8B43
B1CD_8B44:
    AND #$7F                    ; 8B44
    STA SndScratch              ; 8B46
    TXA                         ; 8B48
    SEC                         ; 8B49
    SBC SndScratch              ; 8B4A
    BCS B1CD_8BB6               ; 8B4C
    SEC                         ; 8B4E
    SBC #$E8                    ; 8B4F
    TAX                         ; 8B51
    LDA B1CD_921D,X             ; 8B52
    STA SndPeriod               ; 8B55
    INX                         ; 8B57
    LDA B1CD_921D,X             ; 8B58
    STA SndPeriod+1             ; 8B5B
    JMP B1CD_8BC2               ; 8B5D
StartNote:
; sound driver: note command: length, envelope restart, period from the note table, WriteChannelPeriod (same code as StartNote in other games)
    JSR SetNoteLengthFromCommand; 8B60
    CPX #$02                    ; 8B63
    BNE B1CD_8B6A               ; 8B65
    JMP StartTriangleNote       ; 8B67
B1CD_8B6A:
    JSR SetAltDutyFlagFromBit0  ; 8B6A
    LDA SndVolEnvelope,X        ; 8B6D
    BMI B1CD_8B05               ; 8B70
    LDA #$00                    ; 8B72
    STA SndVolumeDrop,X         ; 8B74
    STA SndVolEnvStep,X         ; 8B77
    STA SndVolEnvLoopStep,X     ; 8B7A
    STA SndVolEnvLoopCount,X    ; 8B7D
    STA SndVolEnvDelay,X        ; 8B80
    INC SndVolEnvDelay,X        ; 8B83
    STY SndScratch              ; 8B86
    JSR StepVolumeEnvelope      ; 8B88
    LDY SndScratch              ; 8B8B
    LDA SndChanFlags,X          ; 8B8D
    AND #$B9                    ; 8B90
    STA SndChanFlags,X          ; 8B92
    LDA SndChanMode,X           ; 8B95
    AND #$DF                    ; 8B98
    STA SndChanMode,X           ; 8B9A
SetNotePeriod:
; sound driver: period from the note table (high nibble of the command, transposed, octave shift) to the channel and the APU (same code as SetNotePeriod in other games)
    LDA (SndStreamPtr),Y        ; 8B9D
    AND #$F0                    ; 8B9F
    LSR A                       ; 8BA1
    LSR A                       ; 8BA2
    LSR A                       ; 8BA3
    TAX                         ; 8BA4
    TYA                         ; 8BA5
    PHA                         ; 8BA6
    LDY SndCurChannel           ; 8BA7
    LDA SndTranspose,Y          ; 8BAA
    BEQ B1CD_8BB7               ; 8BAD
    BMI B1CD_8B44               ; 8BAF
    TXA                         ; 8BB1
    CLC                         ; 8BB2
    ADC SndTranspose,Y          ; 8BB3
B1CD_8BB6:
    TAX                         ; 8BB6
B1CD_8BB7:
    LDA B1CD_9235,X             ; 8BB7
    STA SndPeriod               ; 8BBA
    INX                         ; 8BBC
    LDA B1CD_9235,X             ; 8BBD
    STA SndPeriod+1             ; 8BC0
B1CD_8BC2:
    PLA                         ; 8BC2
    TAY                         ; 8BC3
    LDX SndCurChannel           ; 8BC4
    LDA SndOctave,X             ; 8BC7
    TAX                         ; 8BCA
B1CD_8BCB:
    CPX #$05                    ; 8BCB
    BEQ B1CD_8BD6               ; 8BCD
    LSR SndPeriod+1             ; 8BCF
    ROR SndPeriod               ; 8BD1
    INX                         ; 8BD3
    BNE B1CD_8BCB               ; 8BD4
B1CD_8BD6:
    LDX SndCurChannel           ; 8BD6
    LDA SndPeriod               ; 8BD9
    STA SndNotePeriodLo,X       ; 8BDB
    LDA SndPeriod+1             ; 8BDE
    STA SndNotePeriodHi,X       ; 8BE0
    CPX #$02                    ; 8BE3
    BEQ B1CD_8C02               ; 8BE5
    LDA SndEchoMode,X           ; 8BE7
    BMI B1CD_8BEF               ; 8BEA
    JSR StorePeriodHistory      ; 8BEC
B1CD_8BEF:
    LDA SndChanMode,X           ; 8BEF
    AND #$10                    ; 8BF2
    BEQ B1CD_8C02               ; 8BF4
    LDA SndPitchEnvDelaySet,X   ; 8BF6
    BNE B1CD_8C02               ; 8BF9
    TYA                         ; 8BFB
    PHA                         ; 8BFC
    JSR UpdatePitchEnvelope     ; 8BFD
    PLA                         ; 8C00
    TAY                         ; 8C01
B1CD_8C02:
    JSR WriteChannelPeriod      ; 8C02
    JMP SetTrackPointerAfterY   ; 8C05
WriteChannelPeriod:
; sound driver: the channel's period to its APU timer registers, the high byte only when it changed (same code as WriteChannelPeriod in other games)
    CPX #$05                    ; 8C08
    BEQ WritePeriodRegisters    ; 8C0A
    JSR ApplyPeriodOffset       ; 8C0C
    CPX #$02                    ; 8C0F
    BEQ WritePeriodRegisters    ; 8C11
    LDA SndChanMode,X           ; 8C13
    AND #$10                    ; 8C16
    BEQ B1CD_8C22               ; 8C18
    LDA SndPitchEnvDelay,X      ; 8C1A
    CMP #$FF                    ; 8C1D
    BNE B1CD_8C22               ; 8C1F
    RTS                         ; 8C21
B1CD_8C22:
    LDA SndPeriod+1             ; 8C22
    CMP SndPeriodHiLast,X       ; 8C24
    BNE B1CD_8C3B               ; 8C27
    LDA SndChanFlags,X          ; 8C29
    AND #$81                    ; 8C2C
    CMP #$81                    ; 8C2E
    BEQ WritePeriodRegisters    ; 8C30
    LDA SndChanDuty,X           ; 8C32
    AND #$10                    ; 8C35
    BNE B1CD_8C4B               ; 8C37
WritePeriodRegisters:
; sound driver: period $FD (with $08, kept in $0555,X) and $FC (kept in $05A9,X for the squares) to the channel's APU timer registers, without the checks of WriteChannelPeriod (second entry of it)
    LDA SndPeriod+1             ; 8C39
B1CD_8C3B:
    STA SndPeriodHiLast,X       ; 8C3B
    ORA #$08                    ; 8C3E
    JSR GetChannelRegOffset     ; 8C40
    BCS B1CD_8C4B               ; 8C43
    STA SQ1_HI,X                ; 8C45
    JSR ApuWriteDelay           ; 8C48
B1CD_8C4B:
    LDA SndPeriod               ; 8C4B
    LDX SndCurChannel           ; 8C4D
    CPX #$02                    ; 8C50
    BCS B1CD_8C57               ; 8C52
    STA SndPeriodLoLast,X       ; 8C54
B1CD_8C57:
    JSR GetChannelRegOffset     ; 8C57
    BCS B1CD_8C62               ; 8C5A
    STA SQ1_LO,X                ; 8C5C
    JSR ApuWriteDelay           ; 8C5F
B1CD_8C62:
    LDX SndCurChannel           ; 8C62
    RTS                         ; 8C65
StorePeriodHistory:
; sound driver: the period into the channel's 4-entry history ring (same code as StorePeriodHistory in other games)
    STY SndPtr                  ; 8C66
    LDA SndPeriodHistIndex,X    ; 8C68
    CPX #$01                    ; 8C6B
    BNE B1CD_8C71               ; 8C6D
    ORA #$04                    ; 8C6F
B1CD_8C71:
    TAY                         ; 8C71
    LDA SndPeriod+1             ; 8C72
    STA SndPeriodHistHi,Y       ; 8C74
    LDA SndPeriod               ; 8C77
    STA SndPeriodHistLo,Y       ; 8C79
    LDA SndEchoMode,X           ; 8C7C
    AND #$40                    ; 8C7F
    BEQ B1CD_8C9E               ; 8C81
    LDA SndEchoMode,X           ; 8C83
    AND #$BF                    ; 8C86
    STA SndEchoMode,X           ; 8C88
    LDA #$03                    ; 8C8B
    STA SndScratch              ; 8C8D
B1CD_8C8F:
    INY                         ; 8C8F
    LDA SndPeriod+1             ; 8C90
    STA SndPeriodHistHi,Y       ; 8C92
    LDA SndPeriod               ; 8C95
    STA SndPeriodHistLo,Y       ; 8C97
    DEC SndScratch              ; 8C9A
    BNE B1CD_8C8F               ; 8C9C
B1CD_8C9E:
    LDY SndPtr                  ; 8C9E
    INC SndPeriodHistIndex,X    ; 8CA0
    LDA SndPeriodHistIndex,X    ; 8CA3
    AND #$03                    ; 8CA6
    STA SndPeriodHistIndex,X    ; 8CA8
    RTS                         ; 8CAB
ApplyPeriodOffset:
; sound driver: adds the channel's signed pitch offset to the period (same code as ApplyPeriodOffset in other games)
    LDA SndPeriodOffset,X       ; 8CAC
    STA SndPtr                  ; 8CAF
    BEQ B1CD_8CC4               ; 8CB1
    BPL B1CD_8CC5               ; 8CB3
    AND #$7F                    ; 8CB5
    STA SndPtr                  ; 8CB7
    LDA SndPeriod               ; 8CB9
    CLC                         ; 8CBB
    ADC SndPtr                  ; 8CBC
    STA SndPeriod               ; 8CBE
    BCC B1CD_8CC4               ; 8CC0
    INC SndPeriod+1             ; 8CC2
B1CD_8CC4:
    RTS                         ; 8CC4
B1CD_8CC5:
    LDA SndPeriod               ; 8CC5
    SEC                         ; 8CC7
    SBC SndPtr                  ; 8CC8
    STA SndPeriod               ; 8CCA
    BCS B1CD_8CD0               ; 8CCC
    DEC SndPeriod+1             ; 8CCE
B1CD_8CD0:
    RTS                         ; 8CD0
B1CD_8CD1:
    JSR SetTrackPointerAfterY   ; 8CD1
    DEY                         ; 8CD4
    JMP PlayDrumNote            ; 8CD5
SetNoteLengthFromCommand:
; low nibble of the current command byte times the channel's base length -> note timer
    LDA (SndStreamPtr),Y        ; 8CD8
    AND #$0F                    ; 8CDA
SetNoteLength:
; sound driver: note length = the channel's base length times A, plus the release point for the squares (same code as SetNoteLength in other games)
    STA SndPtr                  ; 8CDC
    BEQ B1CD_8CED               ; 8CDE
    LDA SndChanTempo,X          ; 8CE0
B1CD_8CE3:
    CLC                         ; 8CE3
    ADC SndChanTempo,X          ; 8CE4
    DEC SndPtr                  ; 8CE7
    BNE B1CD_8CE3               ; 8CE9
    BEQ B1CD_8CF0               ; 8CEB
B1CD_8CED:
    LDA SndChanTempo,X          ; 8CED
B1CD_8CF0:
    STA SndNoteTimer,X          ; 8CF0
    CPX #$02                    ; 8CF3
    BCS B1CD_8D12               ; 8CF5
    LDA SndChanMode,X           ; 8CF7
    AND #$10                    ; 8CFA
    BEQ B1CD_8D12               ; 8CFC
    LDA SndPitchEnvDelaySet,X   ; 8CFE
    STA SndPitchEnvDelay,X      ; 8D01
    INC SndPitchEnvDelay,X      ; 8D04
    LDA #$00                    ; 8D07
    STA SndPitchEnvStep,X       ; 8D09
    STA SndPitchEnvLoopCount,X  ; 8D0C
    STA SndPitchEnvLoopStep,X   ; 8D0F
B1CD_8D12:
    CPX #$02                    ; 8D12
    BEQ B1CD_8D28               ; 8D14
    CPX #$03                    ; 8D16
    BEQ B1CD_8CD1               ; 8D18
    LDA SndReleaseFraction,X    ; 8D1A
    JSR ScaleNoteLength         ; 8D1D
    STA SndReleaseTime,X        ; 8D20
    LDA #$01                    ; 8D23
    STA SndFadeTimer,X          ; 8D25
B1CD_8D28:
    RTS                         ; 8D28
ScaleNoteLength:
; A & $0F times the note timer, divided by 16
    AND #$0F                    ; 8D29
    STA SndPtr                  ; 8D2B
    LDA #$00                    ; 8D2D
    STA SndScratch              ; 8D2F
    STA SndScratch+1            ; 8D31
B1CD_8D33:
    DEC SndPtr                  ; 8D33
    BMI B1CD_8D45               ; 8D35
    CLC                         ; 8D37
    LDA SndNoteTimer,X          ; 8D38
    ADC SndScratch              ; 8D3B
    STA SndScratch              ; 8D3D
    BCC B1CD_8D33               ; 8D3F
    INC SndScratch+1            ; 8D41
    BNE B1CD_8D33               ; 8D43
B1CD_8D45:
    ASL A                       ; 8D45
    ROL SndScratch+1            ; 8D46
    ASL A                       ; 8D48
    ROL SndScratch+1            ; 8D49
    ASL A                       ; 8D4B
    ROL SndScratch+1            ; 8D4C
    ASL A                       ; 8D4E
    ROL SndScratch+1            ; 8D4F
    LDA SndScratch+1            ; 8D51
    RTS                         ; 8D53
GetChannelRegOffset:
; X = channel -> APU register offset from a table (0,4,8,C,0,C); always returns with carry clear
    PHA                         ; 8D54
    CPX #$00                    ; 8D55
    BEQ B1CD_8D60               ; 8D57
B1CD_8D59:
    CLC                         ; 8D59
B1CD_8D5A:
    LDA B1CD_91FB,X             ; 8D5A
    TAX                         ; 8D5D
    PLA                         ; 8D5E
    RTS                         ; 8D5F
B1CD_8D60:
    LDA SndChanSound+4          ; 8D60
    BEQ B1CD_8D59               ; 8D63
    SEC                         ; 8D65
    BNE B1CD_8D5A               ; 8D66
B1CD_8D68:
    JSR SetNoteLength           ; 8D68
    LDA #$00                    ; 8D6B
    CPX #$02                    ; 8D6D
    BNE B1CD_8D77               ; 8D6F
    JSR SilenceTriangle         ; 8D71
    JMP B1CD_8D84               ; 8D74
B1CD_8D77:
    LDA #$30                    ; 8D77
    JSR GetChannelRegOffset     ; 8D79
    BCS B1CD_8D84               ; 8D7C
    STA SQ1_VOL,X               ; 8D7E
    JSR ApuWriteDelay           ; 8D81
B1CD_8D84:
    LDX SndCurChannel           ; 8D84
    LDA SndChanFlags,X          ; 8D87
    ORA #$40                    ; 8D8A
    STA SndChanFlags,X          ; 8D8C
    JMP SetTrackPointerAfterY   ; 8D8F
B1CD_8D92:
    STA SndChanTempo,X          ; 8D92
    INY                         ; 8D95
    LDA (SndStreamPtr),Y        ; 8D96
    CPX #$02                    ; 8D98
    BEQ B1CD_8DF1               ; 8D9A
    AND #$F0                    ; 8D9C
    STA SndChanDuty,X           ; 8D9E
    LDA (SndStreamPtr),Y        ; 8DA1
    AND #$0F                    ; 8DA3
    STA SndNoteLevel,X          ; 8DA5
    INY                         ; 8DA8
    LDA (SndStreamPtr),Y        ; 8DA9
    AND #$40                    ; 8DAB
    BNE B1CD_8DB4               ; 8DAD
    LDA (SndStreamPtr),Y        ; 8DAF
    JMP B1CD_8DC0               ; 8DB1
B1CD_8DB4:
    LDA SndChanMode,X           ; 8DB4
    ORA #$80                    ; 8DB7
    STA SndChanMode,X           ; 8DB9
    LDA (SndStreamPtr),Y        ; 8DBC
    AND #$BF                    ; 8DBE
B1CD_8DC0:
    STA SndVolEnvelope,X        ; 8DC0
    BPL B1CD_8DC9               ; 8DC3
    LDA #$00                    ; 8DC5
    BEQ B1CD_8DCC               ; 8DC7
B1CD_8DC9:
    LDA SndNoteLevel,X          ; 8DC9
B1CD_8DCC:
    STA SndVolumeLimit,X        ; 8DCC
    INY                         ; 8DCF
B1CD_8DD0:
    LDA (SndStreamPtr),Y        ; 8DD0
    AND #$0F                    ; 8DD2
    STA SndReleaseFraction,X    ; 8DD4
    LDA (SndStreamPtr),Y        ; 8DD7
    LSR A                       ; 8DD9
    LSR A                       ; 8DDA
    LSR A                       ; 8DDB
    LSR A                       ; 8DDC
    STA SndFadeRate,X           ; 8DDD
    LDA SndFadeRate,X           ; 8DE0
    BNE B1CD_8DEA               ; 8DE3
    LDA #$01                    ; 8DE5
    STA SndFadeRate,X           ; 8DE7
B1CD_8DEA:
    STA SndFadeTimer,X          ; 8DEA
    INY                         ; 8DED
    JMP ParseCommandsFormat0    ; 8DEE
B1CD_8DF1:
    STA SndNoteLevel+2          ; 8DF1
    INY                         ; 8DF4
    JMP ParseCommandsFormat0    ; 8DF5
B1CD_8DF8:
    STA SndPtr                  ; 8DF8
    LDA SndChanMode,X           ; 8DFA
    AND #$7F                    ; 8DFD
    STA SndChanMode,X           ; 8DFF
    LDA SndPtr                  ; 8E02
    CMP #$06                    ; 8E04
    BCS B1CD_8E0F               ; 8E06
    STA SndOctave,X             ; 8E08
    INY                         ; 8E0B
    JMP ParseCommandsFormat0    ; 8E0C
B1CD_8E0F:
    AND #$0F                    ; 8E0F
    SEC                         ; 8E11
    SBC #$06                    ; 8E12
    ASL A                       ; 8E14
    TAX                         ; 8E15
    LDA B1CD_8E27,X             ; 8E16
    STA SndPtr                  ; 8E19
    INX                         ; 8E1B
    LDA B1CD_8E27,X             ; 8E1C
    STA SndPtr+1                ; 8E1F
    LDX SndCurChannel           ; 8E21
    JMP (SndPtr)                ; 8E24
B1CD_8E27:
; data region $39AE27-$39AE3A (table): sound command jump table: 10 words, index (command & $0F) - 6 for $E6-$EF (code at $8E0F)
    .addr B1CD_8E3B             ; 8E27
    .addr B1CD_8E52             ; 8E29
    .addr B1CD_8E64             ; 8E2B
    .addr B1CD_8E68             ; 8E2D
    .addr B1CD_8E9A             ; 8E2F
    .addr B1CD_8EAD             ; 8E31
    .addr B1CD_8EFD             ; 8E33
    .addr B1CD_8F2D             ; 8E35
    .addr B1CD_8F3A             ; 8E37
    .addr B1CD_8F2D             ; 8E39
B1CD_8E3B:
; data region $39AE3B-$39AE67 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $8E0F
    INY                         ; 8E3B
    LDA (SndStreamPtr),Y        ; 8E3C
    STA SndChanTempo,X          ; 8E3E
    LDA SndChanMode,X           ; 8E41
    BPL B1CD_8E4E               ; 8E44
    LDA SndChanTempo,X          ; 8E46
    AND #$0F                    ; 8E49
    STA SndChanTempo,X          ; 8E4B
B1CD_8E4E:
    INY                         ; 8E4E
    JMP ParseCommandsFormat0    ; 8E4F
B1CD_8E52:
    INY                         ; 8E52
    LDA (SndStreamPtr),Y        ; 8E53
    STA SndVolEnvelope,X        ; 8E55
    LDA SndChanMode,X           ; 8E58
    AND #$7F                    ; 8E5B
    STA SndChanMode,X           ; 8E5D
    INY                         ; 8E60
    JMP ParseCommandsFormat0    ; 8E61
B1CD_8E64:
    INY                         ; 8E64
    JMP B1CD_8DD0               ; 8E65
B1CD_8E68:
    INY                         ; 8E68
    LDA (SndStreamPtr),Y        ; 8E69
    BEQ B1CD_8E82               ; 8E6B
    AND #$0F                    ; 8E6D
    BEQ B1CD_8E92               ; 8E6F
    LDA (SndStreamPtr),Y        ; 8E71
    STA SndAltDuty,X            ; 8E73
    LDA SndChanMode,X           ; 8E76
    ORA #$20                    ; 8E79
    STA SndChanMode,X           ; 8E7B
B1CD_8E7E:
    INY                         ; 8E7E
    JMP ParseCommandsFormat0    ; 8E7F
B1CD_8E82:
    LDA SndChanMode,X           ; 8E82
    AND #$DF                    ; 8E85
    STA SndChanMode,X           ; 8E87
    LDA #$00                    ; 8E8A
    STA SndAltDuty,X            ; 8E8C
    JMP B1CD_8E7E               ; 8E8F
B1CD_8E92:
    LDA (SndStreamPtr),Y        ; 8E92
    STA SndChanDuty,X           ; 8E94
    JMP B1CD_8E7E               ; 8E97
B1CD_8E9A:
    INY                         ; 8E9A
    LDA (SndStreamPtr),Y        ; 8E9B
    BMI B1CD_8EA7               ; 8E9D
    ASL A                       ; 8E9F
B1CD_8EA0:
    STA SndTranspose,X          ; 8EA0
    INY                         ; 8EA3
    JMP ParseCommandsFormat0    ; 8EA4
B1CD_8EA7:
    ASL A                       ; 8EA7
    ORA #$80                    ; 8EA8
    JMP B1CD_8EA0               ; 8EAA
B1CD_8EAD:
; data region $39AEAD-$39AF48 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $8E0F
    INY                         ; 8EAD
    LDA (SndStreamPtr),Y        ; 8EAE
    BEQ B1CD_8EF1               ; 8EB0
    SEC                         ; 8EB2
    SBC #$50                    ; 8EB3
    STA SndPitchEnvelope,X      ; 8EB5
    LDA SndChanMode,X           ; 8EB8
    ORA #$10                    ; 8EBB
    STA SndChanMode,X           ; 8EBD
    INY                         ; 8EC0
    LDA (SndStreamPtr),Y        ; 8EC1
    AND #$F0                    ; 8EC3
    LSR A                       ; 8EC5
    LSR A                       ; 8EC6
    LSR A                       ; 8EC7
    LSR A                       ; 8EC8
    CMP #$00                    ; 8EC9
    BEQ B1CD_8EE3               ; 8ECB
    STA SndPtr                  ; 8ECD
    DEC SndPtr                  ; 8ECF
    BEQ B1CD_8EE0               ; 8ED1
    LDA SndChanTempo,X          ; 8ED3
    CLC                         ; 8ED6
B1CD_8ED7:
    ADC SndChanTempo,X          ; 8ED7
    DEC SndPtr                  ; 8EDA
    BNE B1CD_8ED7               ; 8EDC
    BEQ B1CD_8EE3               ; 8EDE
B1CD_8EE0:
    LDA SndChanTempo,X          ; 8EE0
B1CD_8EE3:
    STA SndPitchEnvDelaySet,X   ; 8EE3
    LDA (SndStreamPtr),Y        ; 8EE6
    AND #$0F                    ; 8EE8
    STA SndPitchEnvScale,X      ; 8EEA
    INY                         ; 8EED
    JMP ParseCommandsFormat0    ; 8EEE
B1CD_8EF1:
    LDA SndChanMode,X           ; 8EF1
    AND #$EF                    ; 8EF4
    STA SndChanMode,X           ; 8EF6
    INY                         ; 8EF9
    JMP ParseCommandsFormat0    ; 8EFA
B1CD_8EFD:
    INY                         ; 8EFD
    LDA SndChanMode,X           ; 8EFE
    BPL B1CD_8F0B               ; 8F01
    LDA (SndStreamPtr),Y        ; 8F03
    AND #$0F                    ; 8F05
    BEQ B1CD_8F26               ; 8F07
    BNE B1CD_8F0F               ; 8F09
B1CD_8F0B:
    LDA (SndStreamPtr),Y        ; 8F0B
    BEQ B1CD_8F26               ; 8F0D
B1CD_8F0F:
    CMP #$04                    ; 8F0F
    BCC B1CD_8F18               ; 8F11
    SEC                         ; 8F13
    SBC #$03                    ; 8F14
    ORA #$10                    ; 8F16
B1CD_8F18:
    ORA #$40                    ; 8F18
    STA SndEchoMode,X           ; 8F1A
    LDA #$00                    ; 8F1D
    STA SndPeriodHistIndex,X    ; 8F1F
B1CD_8F22:
    INY                         ; 8F22
    JMP ParseCommandsFormat0    ; 8F23
B1CD_8F26:
    LDA #$80                    ; 8F26
    STA SndEchoMode,X           ; 8F28
    BNE B1CD_8F22               ; 8F2B
B1CD_8F2D:
    INY                         ; 8F2D
    LDA (SndStreamPtr),Y        ; 8F2E
    STA SndPeriodOffset,X       ; 8F30
    LDA SndChanFlags,X          ; 8F33
    INY                         ; 8F36
    JMP ParseCommandsFormat0    ; 8F37
B1CD_8F3A:
    INY                         ; 8F3A
    LDA (SndStreamPtr),Y        ; 8F3B
    STA SndFrameDivider         ; 8F3D
    LDA #$00                    ; 8F40
    STA SndFrameDivCount        ; 8F42
    INY                         ; 8F45
    JMP ParseCommandsFormat0    ; 8F46
B1CD_8F49:
    LDA SndLoopStartLo,X        ; 8F49
    STA SndStreamLo,X           ; 8F4C
    LDA SndLoopStartHi,X        ; 8F4F
    STA SndStreamHi,X           ; 8F52
    JMP B1CD_8F8B               ; 8F55
B1CD_8F58:
    INY                         ; 8F58
    LDA (SndStreamPtr),Y        ; 8F59
    CMP #$FF                    ; 8F5B
    BNE B1CD_8F81               ; 8F5D
    INY                         ; 8F5F
    LDA (SndStreamPtr),Y        ; 8F60
    STA SndStreamLo,X           ; 8F62
    STA SndPtr                  ; 8F65
    INY                         ; 8F67
    LDA (SndStreamPtr),Y        ; 8F68
    STA SndStreamHi,X           ; 8F6A
    STA SndStreamPtr+1          ; 8F6D
    LDA SndPtr                  ; 8F6F
    STA SndStreamPtr            ; 8F71
    LDY #$00                    ; 8F73
B1CD_8F75:
    LDA SndChanFlags,X          ; 8F75
    LSR A                       ; 8F78
    BCS B1CD_8F7E               ; 8F79
    JMP ParseCommandsFormat0    ; 8F7B
B1CD_8F7E:
    JMP ParseCommandsFormat1    ; 8F7E
B1CD_8F81:
    INC SndLoopCount,X          ; 8F81
    CMP SndLoopCount,X          ; 8F84
    BEQ B1CD_8F99               ; 8F87
    BCS B1CD_8F49               ; 8F89
B1CD_8F8B:
    LDY #$00                    ; 8F8B
    LDA SndStreamLo,X           ; 8F8D
    STA SndStreamPtr            ; 8F90
    LDA SndStreamHi,X           ; 8F92
    STA SndStreamPtr+1          ; 8F95
    BNE B1CD_8F75               ; 8F97
B1CD_8F99:
    LDA #$00                    ; 8F99
    STA SndLoopCount,X          ; 8F9B
    LDA SndChanFlags,X          ; 8F9E
    AND #$F7                    ; 8FA1
    STA SndChanFlags,X          ; 8FA3
    INY                         ; 8FA6
    TYA                         ; 8FA7
    CLC                         ; 8FA8
    ADC SndStreamPtr            ; 8FA9
    STA SndStreamPtr            ; 8FAB
    LDA #$00                    ; 8FAD
    TAY                         ; 8FAF
    ADC SndStreamPtr+1          ; 8FB0
    STA SndStreamPtr+1          ; 8FB2
    LDA SndChanFlags,X          ; 8FB4
    LSR A                       ; 8FB7
    BCS B1CD_8FBD               ; 8FB8
    JMP ParseCommandsFormat0    ; 8FBA
B1CD_8FBD:
    LDA SndChanFlags,X          ; 8FBD
    AND #$FB                    ; 8FC0
    STA SndChanFlags,X          ; 8FC2
    JMP ParseCommandsFormat1    ; 8FC5
RunStreamControl:
; sound driver: stream commands $FB-$FF: loop start/count, call, return, end (same code as RunStreamControl in other games)
    CMP #$0E                    ; 8FC8
    BEQ B1CD_8F58               ; 8FCA
    BCC B1CD_8FD1               ; 8FCC
    JMP EndChannelTrack         ; 8FCE
B1CD_8FD1:
    CMP #$0D                    ; 8FD1
    BEQ B1CD_900E               ; 8FD3
    CMP #$0C                    ; 8FD5
    BEQ B1CD_9002               ; 8FD7
    CMP #$0B                    ; 8FD9
    BEQ B1CD_8FE8               ; 8FDB
    LDA (SndStreamPtr),Y        ; 8FDD
    AND #$0F                    ; 8FDF
    STA SndVolumeLimit,X        ; 8FE1
    INY                         ; 8FE4
    JMP ParseCommandsFormat0    ; 8FE5
B1CD_8FE8:
    INY                         ; 8FE8
    TYA                         ; 8FE9
    CLC                         ; 8FEA
    ADC SndStreamPtr            ; 8FEB
    STA SndLoopStartLo,X        ; 8FED
    LDA #$00                    ; 8FF0
    ADC SndStreamPtr+1          ; 8FF2
    STA SndLoopStartHi,X        ; 8FF4
    LDA SndChanFlags,X          ; 8FF7
    ORA #$08                    ; 8FFA
    STA SndChanFlags,X          ; 8FFC
    JMP RunSoundStream          ; 8FFF
B1CD_9002:
    INY                         ; 9002
; data region $39B003-$39B003 (code): code reachable from executed code but not decoded: INY fall-through at $9002, reached by BEQ at $8FD7
    LDA SndChanFlags,X          ; 9003
    AND #$DF                    ; 9006
    STA SndChanFlags,X          ; 9008
    JMP RunSoundStream          ; 900B
B1CD_900E:
    LDA SndChanFlags,X          ; 900E
    AND #$20                    ; 9011
    BEQ B1CD_9018               ; 9013
    JMP B1CD_9036               ; 9015
B1CD_9018:
    JSR ReadTrackJumpPointer    ; 9018
    INY                         ; 901B
    TYA                         ; 901C
    CLC                         ; 901D
    ADC SndStreamPtr            ; 901E
    STA SndReturnLo,X           ; 9020
    LDA #$00                    ; 9023
    TAY                         ; 9025
    ADC SndStreamPtr+1          ; 9026
    STA SndReturnHi,X           ; 9028
    LDA SndChanFlags,X          ; 902B
    ORA #$20                    ; 902E
    STA SndChanFlags,X          ; 9030
    JMP B1CD_8F8B               ; 9033
B1CD_9036:
    LDA SndReturnLo,X           ; 9036
    STA SndStreamPtr            ; 9039
    LDA SndReturnHi,X           ; 903B
    STA SndStreamPtr+1          ; 903E
    LDA SndChanFlags,X          ; 9040
    AND #$DF                    ; 9043
    STA SndChanFlags,X          ; 9045
    LDY #$00                    ; 9048
    JMP RunSoundStream          ; 904A
EndChannelTrack:
; clear the channel's sound number and jump to its end routine from a table
    LDA SndChanSound,X          ; 904D
    STA SndScratch              ; 9050
    LDA #$00                    ; 9052
    STA SndChanSound,X          ; 9054
    TXA                         ; 9057
    ASL A                       ; 9058
    TAX                         ; 9059
    LDA B1CD_9209,X             ; 905A
    STA SndPtr                  ; 905D
    INX                         ; 905F
    LDA B1CD_9209,X             ; 9060
    STA SndPtr+1                ; 9063
    LDX SndCurChannel           ; 9065
    JMP (SndPtr)                ; 9068
B1CD_906B:
    LDA #$30                    ; 906B
    JSR GetChannelRegOffset     ; 906D
    BCS B1CD_9078               ; 9070
    STA SQ1_VOL,X               ; 9072
    JSR ApuWriteDelay           ; 9075
B1CD_9078:
    LDX SndCurChannel           ; 9078
    RTS                         ; 907B
SilenceTriangle:
; $4015 = $0B, $4008 = 0, $4015 = $0F
    LDA #$0B                    ; 907C
    STA SND_CHN                 ; 907E
    LDA #$00                    ; 9081
    STA TRI_LINEAR              ; 9083
    LDA #$0F                    ; 9086
    STA SND_CHN                 ; 9088
    RTS                         ; 908B
B1CD_908C:
    LDX SndCurRegOffset         ; 908C
    LDA #$30                    ; 908F
    STA SQ1_VOL,X               ; 9091
    JSR ApuWriteDelay           ; 9094
    LDA #$7F                    ; 9097
    STA SQ1_SWEEP,X             ; 9099
    JSR ApuWriteDelay           ; 909C
    LDA SndChanFlags+4          ; 909F
    AND #$F9                    ; 90A2
    STA SndChanFlags+4          ; 90A4
    STX SndStoppedReg           ; 90A7
    LDA SndChanSound,X          ; 90AA
    BEQ B1CD_90B5               ; 90AD
    LDY SndCurRegOffset         ; 90AF
    JSR RestoreMusicChannel     ; 90B2
B1CD_90B5:
    LDX SndCurChannel           ; 90B5
    RTS                         ; 90B8
B1CD_90B9:
; data region $39B0B9-$39B0B9 (code): bank 1CD $90B9: first byte (LDA opcode) of the noise channel's end routine (LDA #$30 / STA $400C / JSR $90DF / RTS): entry 3 (word $90B9 at $920F) of the per-channel end-routine table $9209, which the end-of-sound code reads at $905A/$9060 with X = channel * 2 (TXA / ASL A / TAX at $9057) and enters with JMP ($00F2) at $9068 when the sound on channel 3 (noise) ends; the read flag in the log is only the discarded read after the RTS at $90B8; the rest is noted at $90BA
    LDA #$30                    ; 90B9
    STA NOISE_VOL               ; 90BB
    JSR ApuWriteDelay           ; 90BE
    RTS                         ; 90C1
SetTrackPointerAfterY:
; channel data pointer = command pointer + Y + 1
    INY                         ; 90C2
    TYA                         ; 90C3
    CLC                         ; 90C4
    ADC SndStreamPtr            ; 90C5
    STA SndStreamLo,X           ; 90C7
    LDA #$00                    ; 90CA
    ADC SndStreamPtr+1          ; 90CC
    STA SndStreamHi,X           ; 90CE
    RTS                         ; 90D1
ReadTrackJumpPointer:
; channel data pointer = the word at command pointer + Y + 1
    INY                         ; 90D2
    LDA (SndStreamPtr),Y        ; 90D3
    STA SndStreamLo,X           ; 90D5
    INY                         ; 90D8
    LDA (SndStreamPtr),Y        ; 90D9
    STA SndStreamHi,X           ; 90DB
    RTS                         ; 90DE
ApuWriteDelay:
; ten NOPs; called after APU register writes
    NOP                         ; 90DF
    NOP                         ; 90E0
    NOP                         ; 90E1
    NOP                         ; 90E2
    NOP                         ; 90E3
    NOP                         ; 90E4
    NOP                         ; 90E5
    NOP                         ; 90E6
    NOP                         ; 90E7
    NOP                         ; 90E8
    RTS                         ; 90E9
UpdateSound:
; sound driver entry, called from the NMI: UpdatePowerControls; sound request byte ($FF none, $FE stop all, else PlayRequestedSound); UpdateSoundChannels
    JSR UpdatePowerControls     ; 90EA
    LDA SndRequest              ; 90ED
    CMP #$FF                    ; 90F0
    BEQ B1CD_9100               ; 90F2
    CMP #$FE                    ; 90F4
    BEQ B1CD_9104               ; 90F6
    JSR PlayRequestedSound      ; 90F8
    LDA #$FF                    ; 90FB
    STA SndRequest              ; 90FD
B1CD_9100:
    JSR UpdateSoundChannels     ; 9100
    RTS                         ; 9103
B1CD_9104:
    LDA #$00                    ; 9104
    STA SndChanSound            ; 9106
    STA SndChanSound+1          ; 9109
    STA SndChanSound+2          ; 910C
    STA SndChanSound+3          ; 910F
    STA SndChanSound+4          ; 9112
    STA SndChanSound+5          ; 9115
    JSR SilenceApu              ; 9118
    JSR UpdateSoundChannels     ; 911B
    LDA #$FF                    ; 911E
    STA SndRequest              ; 9120
    RTS                         ; 9123
PlayRequestedSound:
; sound number from a table indexed by the request byte, then PlaySound
    LDY SndRequest              ; 9124
    LDA B1CD_94D0,Y             ; 9127
    JSR PlaySound               ; 912A
    RTS                         ; 912D
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then PlaySound with the number; Y = result, A = 7; no song of this game has such a note
; data region $39B12E-$39B12E (code): bank 1CD $912E: first byte (STA opcode) of the drum-sound routine at $912E (STA $05CB / LDA #$3D / JSR $9140 / LDA $05CB / JSR $8479 / TAY / LDA #$07 / RTS), the target of JMP $912E at $8966 in the noise-channel note routine: taken for a drum-table value below $37 (CMP #$37 / BCS at $8962), i.e. table entries 0-4 ($01-$05); the read flag in the log is only the discarded read after the RTS at $912D; the rest is noted at $912F
    STA SndPeriodHistHi+2       ; 912E
    LDA #$3D                    ; 9131
    JSR SelectSoundStubY        ; 9133
    LDA SndPeriodHistHi+2       ; 9136
    JSR PlaySound               ; 9139
    TAY                         ; 913C
    LDA #$07                    ; 913D
    RTS                         ; 913F
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7 (same code as SelectSoundStubY in other games)
    LDY #$31                    ; 9140
    CMP #$32                    ; 9142
    BEQ B1CD_914C               ; 9144
    CMP #$36                    ; 9146
    BEQ B1CD_914C               ; 9148
    LDY #$3D                    ; 914A
B1CD_914C:
    LDA #$07                    ; 914C
    RTS                         ; 914E
UpdatePowerControls:
; first call of UpdateSound: CheckPowerSwitch then UpdateAutoPowerOff
    JSR CheckPowerSwitch        ; 914F
    JSR UpdateAutoPowerOff      ; 9152
    RTS                         ; 9155
CheckPowerSwitch:
; when $412C bit 7 changes: a short press (counter $0FF1 < $0FF4) jumps to ReturnToMenu, a long one writes $04 to $411C and clears the warm-boot signature
    LDA PowerSwitchState        ; 9156
    EOR VT_412C                 ; 9159
    AND #$80                    ; 915C
    BEQ B1CD_9194               ; 915E
    LDA VT_412C                 ; 9160
    AND #$80                    ; 9163
    STA PowerSwitchState        ; 9165
    LDA PowerSwitchState        ; 9168
    AND #$80                    ; 916B
    BNE B1CD_918E               ; 916D
    LDA PowerPressTime          ; 916F
    CMP PowerShortPress         ; 9172
    BCS B1CD_917A               ; 9175
    JMP ReturnToMenu            ; 9177
B1CD_917A:
    LDA #$04                    ; 917A
    STA VT_411C                 ; 917C
    LDA #$00                    ; 917F
    STA WarmBootSignature       ; 9181
    STA WarmBootSignature+1     ; 9184
    STA WarmBootSignature+2     ; 9187
    STA WarmBootSignature+3     ; 918A
    RTS                         ; 918D
B1CD_918E:
    LDA #$00                    ; 918E
    STA PowerPressTime          ; 9190
    RTS                         ; 9193
B1CD_9194:
    LDA PowerSwitchState        ; 9194
    BEQ B1CD_91A3               ; 9197
    LDA PowerPressTime          ; 9199
    CMP #$FF                    ; 919C
    BEQ B1CD_91A3               ; 919E
    INC PowerPressTime          ; 91A0
B1CD_91A3:
    RTS                         ; 91A3
UpdateAutoPowerOff:
; idle counter $0FF2/$0FF3: reset while a button is held, else +1; past $0FF6/$0FF7 write $04 to $411C and clear the warm-boot signature
    LDA VT_412C                 ; 91A4
    AND #$80                    ; 91A7
    BNE B1CD_91EE               ; 91A9
    LDA PadHeld                 ; 91AB
    BEQ B1CD_91B8               ; 91AD
    LDA #$00                    ; 91AF
    STA IdleTimer               ; 91B1
    STA IdleTimer+1             ; 91B4
    RTS                         ; 91B7
B1CD_91B8:
    LDA IdleTimer               ; 91B8
    CLC                         ; 91BB
    ADC #$01                    ; 91BC
    STA IdleTimer               ; 91BE
    LDA IdleTimer+1             ; 91C1
    ADC #$00                    ; 91C4
    STA IdleTimer+1             ; 91C6
    LDA IdleTimer+1             ; 91C9
    CMP IdleLimit+1             ; 91CC
    BCC B1CD_91EE               ; 91CF
    BNE B1CD_91DB               ; 91D1
    LDA IdleTimer               ; 91D3
    CMP IdleLimit               ; 91D6
    BCC B1CD_91EE               ; 91D9
B1CD_91DB:
    LDA #$04                    ; 91DB
    STA VT_411C                 ; 91DD
    LDA #$00                    ; 91E0
    STA WarmBootSignature       ; 91E2
    STA WarmBootSignature+1     ; 91E5
    STA WarmBootSignature+2     ; 91E8
    STA WarmBootSignature+3     ; 91EB
B1CD_91EE:
    RTS                         ; 91EE
B1CD_91EF:
; data region $39B1EF-$39B1EF (table): bank 1CD $91EF: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $91EF, read by LDA $91EF,X at $895C in the noise-channel note routine $8941 with X = the high nibble of the stream byte (four LSR at $8943, TAX at $8956; nibble $F returns at $8950 and $C at $8955, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $912E at $8966 starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $91EE sets it too; entries 1-11 are noted at $91F0
    .byte $01
; data region $39B1F0-$39B1FA (table): noise-note to sound number table, 12 entries indexed by the note nibble (LDA $91EF,X at $895C)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1CD_91FB:
    .byte $00,$04,$08,$0C,$00,$0C
B1CD_9201:
    .addr StepVolumeEnvelope    ; 9201
; data region $39B203-$39B204 (table): sound jump table, 4 words indexed by channel flags & $06 (code at $862F)
    .addr B1CD_8729             ; 9203
    .addr B1CD_873D             ; 9205
    .addr B1CD_878E             ; 9207
B1CD_9209:
; data region $39B209-$39B210 (table): sound jump table, one word per channel 0-5 (code at $9057)
    .addr B1CD_906B             ; 9209
    .addr B1CD_906B             ; 920B
    .addr SilenceTriangle       ; 920D
    .addr B1CD_90B9             ; 920F
    .addr B1CD_908C             ; 9211
    .addr B1CD_906B             ; 9213
B1CD_9215:
    .addr B1CD_8D68             ; 9215
    .addr B1CD_8D92             ; 9217
    .addr B1CD_8DF8             ; 9219
    .addr RunStreamControl      ; 921B
B1CD_921D:
; data region $39B21D-$39B264 (table): note period table, 36 words: read at $8BB7 (base $9235, note*2 + transpose) and at $8B52 (negative transpose, base $921D)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1CD_9235:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B1CD_9265:
; data region $39B265-$39B268 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9500 and read by StartSound $8479
    .byte $00,$05
    .addr B1CD_94B3             ; 9267
B1CD_9269:
; data region $39B269-$39B26C (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9500 and read by StartSound $8479
    .byte $00,$05
    .addr B1CD_94B3             ; 926B
B1CD_926D:
; data region $39B26D-$39B270 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9500 and read by StartSound $8479
    .byte $00,$05
    .addr B1CD_94B9             ; 926F
B1CD_9271:
; data region $39B271-$39B274 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9500 and read by StartSound $8479
    .byte $00,$05
    .addr B1CD_94C6             ; 9273
B1CD_9275:
; data region $39B275-$39B278 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9500 and read by StartSound $8479
    .byte $00,$05
    .addr B1CD_94C6             ; 9277
B1CD_9279:
; data region $39B279-$39B442 (table): envelope pointer table ($9279, 49 words, up to the first record) and the envelope records they point at, read through ($F2),Y by the volume envelope code at $867D and the pitch envelope code at $8811; each record ends with $FF or $FE count
    .addr B1CD_92DB             ; 9279
    .addr B1CD_92E1             ; 927B
    .addr B1CD_92E7             ; 927D
    .addr B1CD_92ED             ; 927F
    .addr B1CD_92F3             ; 9281
    .addr B1CD_92FA             ; 9283
    .addr B1CD_9300             ; 9285
    .addr B1CD_9306             ; 9287
    .addr B1CD_930C             ; 9289
    .addr B1CD_9313             ; 928B
    .addr B1CD_9317             ; 928D
    .addr B1CD_931D             ; 928F
    .addr B1CD_9323             ; 9291
    .addr B1CD_932D             ; 9293
    .addr B1CD_9333             ; 9295
    .addr B1CD_9339             ; 9297
    .addr B1CD_933E             ; 9299
    .addr B1CD_9345             ; 929B
    .addr B1CD_934C             ; 929D
    .addr B1CD_9352             ; 929F
    .addr B1CD_9357             ; 92A1
    .addr B1CD_935D             ; 92A3
    .addr B1CD_9364             ; 92A5
    .addr B1CD_936A             ; 92A7
    .addr B1CD_9371             ; 92A9
    .addr B1CD_9377             ; 92AB
    .addr B1CD_9380             ; 92AD
    .addr B1CD_9385             ; 92AF
    .addr B1CD_938C             ; 92B1
    .addr B1CD_9392             ; 92B3
    .addr B1CD_9399             ; 92B5
    .addr B1CD_939F             ; 92B7
    .addr B1CD_93A5             ; 92B9
    .addr B1CD_93AE             ; 92BB
    .addr B1CD_93B6             ; 92BD
    .addr B1CD_93BC             ; 92BF
    .addr B1CD_93C1             ; 92C1
    .addr B1CD_93C7             ; 92C3
    .addr B1CD_93CE             ; 92C5
    .addr B1CD_93D5             ; 92C7
    .addr B1CD_93DB             ; 92C9
    .addr B1CD_93E2             ; 92CB
    .addr B1CD_93F1             ; 92CD
    .addr B1CD_9400             ; 92CF
    .addr B1CD_940F             ; 92D1
    .addr B1CD_941E             ; 92D3
    .addr B1CD_9423             ; 92D5
    .addr B1CD_9424             ; 92D7
    .addr B1CD_9434             ; 92D9
B1CD_92DB:
    .byte $14,$25,$34,$30,$11,$FF
B1CD_92E1:
    .byte $16,$25,$34,$30,$11,$FF
B1CD_92E7:
    .byte $15,$16,$15,$14,$13,$FF
B1CD_92ED:
    .byte $14,$25,$34,$43,$52,$FF
B1CD_92F3:
    .byte $18,$17,$16,$15,$14,$13,$FF
B1CD_92FA:
    .byte $14,$25,$36,$35,$34,$FF
B1CD_9300:
    .byte $17,$28,$37,$30,$12,$FF
B1CD_9306:
    .byte $17,$16,$15,$14,$13,$FF
B1CD_930C:
    .byte $14,$15,$16,$15,$14,$13,$FF
B1CD_9313:
    .byte $16,$25,$34,$FF
B1CD_9317:
    .byte $16,$15,$34,$43,$52,$FF
B1CD_931D:
    .byte $14,$14,$34,$43,$52,$FF
B1CD_9323:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B1CD_932D:
    .byte $16,$15,$34,$43,$52,$FF
B1CD_9333:
    .byte $1A,$24,$23,$12,$11,$FF
B1CD_9339:
    .byte $19,$25,$34,$43,$FF
B1CD_933E:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B1CD_9345:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B1CD_934C:
    .byte $16,$15,$24,$33,$43,$FF
B1CD_9352:
    .byte $17,$15,$14,$43,$FF
B1CD_9357:
    .byte $1B,$16,$25,$34,$43,$FF
B1CD_935D:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B1CD_9364:
    .byte $19,$16,$25,$34,$43,$FF
B1CD_936A:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1CD_9371:
    .byte $16,$16,$15,$14,$13,$FF
B1CD_9377:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B1CD_9380:
    .byte $18,$35,$24,$13,$FF
B1CD_9385:
    .byte $17,$16,$35,$34,$33,$12,$FF
B1CD_938C:
    .byte $15,$16,$15,$14,$13,$FF
B1CD_9392:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1CD_9399:
    .byte $1A,$18,$17,$16,$15,$FF
B1CD_939F:
    .byte $18,$16,$25,$34,$43,$FF
B1CD_93A5:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B1CD_93AE:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B1CD_93B6:
    .byte $16,$15,$24,$33,$42,$FF
B1CD_93BC:
    .byte $14,$25,$34,$43,$FF
B1CD_93C1:
    .byte $15,$27,$16,$15,$14,$FF
B1CD_93C7:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B1CD_93CE:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B1CD_93D5:
    .byte $14,$16,$15,$14,$13,$FF
B1CD_93DB:
    .byte $14,$14,$35,$44,$53,$42,$FF
B1CD_93E2:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1CD_93F1:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1CD_9400:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1CD_940F:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B1CD_941E:
    .byte $FB,$10,$17,$FE,$FF
B1CD_9423:
    .byte $FF
B1CD_9424:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1CD_9434:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1CD_9443:
; data region $39B443-$39B4B2 (table): DMC sample table, 4 bytes ($4010-$4013) per entry, read at $89AC with index sound - $35 (sounds $37 and up) or note + $0584; 28 entries up to the stream data that follows
    .byte $0F
B1CD_9444:
    .byte $00
B1CD_9445:
    .byte $05
B1CD_9446:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B1CD_94B3:
; data region $39B4B3-$39B4CF (sound): channel streams of the drum sounds 1-5: the one-channel sound headers $9265-$9277 (sound pointer table $9500 entries 1-5, read by StartSound $8479) point at $94B3, $94B3, $94B9, $94C6, $94C6; three streams of note bytes each ended by $FF (end), read by the stream parser RunSoundStream when PlayDrumNote $8941 starts one (noise-note table $91EF)
    .byte $01,$45,$24,$21,$11,$FF
B1CD_94B9:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B1CD_94C6:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1CD_94D0:
; data region $39B4D0-$39B4FF (table): sound request table: request $05CD (or the game's own request byte) -> sound number, read by LDA $94D0,Y at $9127; 48 entries up to the sound pointer table
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1CD_9500:
; data region $39B500-$39B551 (table): sound pointer table, 43 words up to the first sound header (StartSound takes sounds below $37; LDA $9500,Y at $8496)
    .byte $00,$00
    .addr B1CD_9265             ; 9502
    .addr B1CD_9269             ; 9504
    .addr B1CD_926D             ; 9506
    .addr B1CD_9271             ; 9508
    .addr B1CD_9275             ; 950A
    .addr B1CD_9995             ; 950C
    .addr B1CD_99B4             ; 950E
    .addr B1CD_99C2             ; 9510
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr B1CD_96BE             ; 9550
    .addr B1CD_9556             ; 9552
    .addr B1CD_97E1             ; 9554
B1CD_9556:
    .byte $02,$00
    .addr B1CD_9560             ; 9558
    .byte $01
    .addr B1CD_95D4             ; 955B
    .byte $02
    .addr B1CD_9648             ; 955E
B1CD_9560:
    .byte $E9,$30,$EA,$03,$D5,$B1,$17,$72,$E3,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$21,$21,$21,$21,$21,$21,$21,$21,$41,$41,$41,$41,$41,$41,$41
    .byte $41,$51,$51,$71,$51,$41,$41,$51,$41,$21,$21,$91,$21,$21,$21,$91
    .byte $21,$41,$41,$B1,$41,$41,$41,$B1,$41,$E2,$01,$E3,$B1,$A1,$91,$81
    .byte $71,$61,$51,$E2,$21,$11,$01,$E3,$B1,$A1,$91,$81,$71,$21,$E2,$21
    .byte $21,$01,$E3,$21,$21,$B1,$91,$41,$41,$E2,$01,$E3,$41,$41,$41,$B1
    .byte $41,$21,$51,$91,$C1,$01,$51,$91,$C1,$E4,$B1,$E3,$21,$73,$07,$FE
    .byte $FF
    .addr B1CD_9560             ; 95D1
; data region $39B5D3-$39B5D3 (unused): $FD byte (the driver's call/return command) after the stream command FE FF $9560 (jump) that ends the stream before it: RunStreamControl $8FC8 sends $FE to $8F58, which reloads the stream pointer on FE FF, so the parser never reaches this byte; the same FE FF/FD ending as the other streams of this bank
    .byte $FD
B1CD_95D4:
    .byte $EA,$03,$D5,$B1,$17,$72,$E3,$01,$C1,$41,$C1,$51,$C1,$91,$C1,$21
    .byte $C1,$21,$C1,$E4,$B1,$C1,$E3,$71,$C1,$41,$01,$41,$01,$E4,$71,$E3
    .byte $01,$41,$01,$21,$21,$41,$21,$01,$01,$21,$01,$21,$91,$51,$91,$21
    .byte $91,$51,$91,$E4,$B1,$E3,$71,$41,$71,$E4,$B1,$E3,$71,$41,$71,$01
    .byte $C1,$01,$C1,$01,$C1,$01,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$21
    .byte $C1,$21,$21,$21,$C1,$C1,$41,$01,$C1,$41,$C1,$41,$C1,$71,$C1,$21
    .byte $C1,$C1,$51,$01,$C1,$C1,$51,$21,$C1,$71,$71,$01,$C1,$41,$71,$FE
    .byte $FF
    .addr B1CD_95D4             ; 9645
; data region $39B647-$39B647 (unused): $FD byte (the driver's call/return command) after the stream command FE FF $95D4 (jump) that ends the stream before it: RunStreamControl $8FC8 sends $FE to $8F58, which reloads the stream pointer on FE FF, so the parser never reaches this byte; the same FE FF/FD ending as the other streams of this bank
    .byte $FD
B1CD_9648:
    .byte $EA,$03,$D5,$02,$E3,$01,$C1,$41,$C1,$51,$C1,$91,$C1,$21,$C1,$21
    .byte $C1,$E4,$B1,$C1,$E3,$71,$C1,$01,$C1,$C1,$41,$01,$C1,$C1,$01,$21
    .byte $21,$C1,$21,$01,$01,$C1,$01,$21,$C1,$51,$91,$21,$C1,$51,$91,$E4
    .byte $B1,$C1,$E3,$41,$C1,$E4,$B1,$C1,$E3,$41,$C1,$01,$C1,$01,$C1,$01
    .byte $C1,$C1,$01,$E4,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$E3,$21,$E4
    .byte $B1,$E3,$71,$51,$21,$71,$41,$01,$71,$41,$71,$E4,$B1,$E3,$71,$41
    .byte $71,$21,$91,$51,$91,$01,$91,$51,$91,$21,$21,$71,$71,$01,$71,$41
    .byte $71,$FE,$FF
    .addr B1CD_9648             ; 96BB
; data region $39B6BD-$39B6BD (unused): $FD byte (the driver's call/return command) after the stream command FE FF $9648 (jump) that ends the stream before it: RunStreamControl $8FC8 sends $FE to $8F58, which reloads the stream pointer on FE FF, so the parser never reaches this byte; the same FE FF/FD ending as the other streams of this bank
    .byte $FD
B1CD_96BE:
; data region $39B6BE-$39B6C7 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $9500 and read by StartSound $8479
    .byte $02,$00
    .addr B1CD_96C8             ; 96C0
    .byte $01
    .addr B1CD_972E             ; 96C3
    .byte $02
    .addr B1CD_9797             ; 96C6
B1CD_96C8:
    .byte $E9,$30,$EA,$02,$D6,$B1,$17,$72,$E3,$70,$50,$40,$20,$01,$01,$E4
    .byte $B1,$B1,$A1,$C1,$E3,$70,$50,$40,$20,$01,$01,$E4,$B1,$B1,$A1,$C1
    .byte $E3,$90,$70,$50,$40,$21,$21,$90,$70,$50,$40,$21,$C1,$70,$50,$40
    .byte $20,$0B,$E4,$90,$B0,$E3,$00,$20,$40,$20,$00,$E4,$B0,$90,$B0,$E3
    .byte $00,$20,$40,$20,$00,$E4,$B0,$E3,$20,$40,$50,$70,$90,$70,$50,$40
    .byte $20,$40,$50,$70,$90,$70,$50,$40,$21,$01,$E4,$B1,$91,$73,$E3,$23
    .byte $0F,$FE,$FF
    .addr B1CD_96C8             ; 972B
; data region $39B72D-$39B72D (unused): $FD byte (the driver's call/return command) after the stream command FE FF $96C8 (jump) that ends the stream before it: RunStreamControl $8FC8 sends $FE to $8F58, which reloads the stream pointer on FE FF, so the parser never reaches this byte; the same FE FF/FD ending as the other streams of this bank
    .byte $FD
B1CD_972E:
    .byte $EA,$02,$D6,$B1,$17,$72,$E4,$71,$71,$E3,$00,$20,$41,$E4,$71,$71
    .byte $50,$40,$21,$71,$71,$E3,$00,$20,$41,$E4,$71,$71,$E3,$50,$40,$21
    .byte $21,$51,$20,$50,$90,$50,$51,$21,$E4,$71,$E3,$21,$21,$71,$01,$41
    .byte $71,$E2,$01,$E3,$71,$41,$E4,$91,$E3,$41,$91,$41,$E4,$91,$E3,$41
    .byte $91,$41,$E4,$91,$E3,$21,$51,$21,$E4,$91,$E3,$21,$51,$21,$E4,$71
    .byte $E3,$01,$41,$01,$E4,$71,$B1,$E3,$21,$E4,$B1,$E3,$01,$71,$41,$71
    .byte $01,$71,$41,$71,$FE,$FF
    .addr B1CD_972E             ; 9794
; data region $39B796-$39B796 (unused): $FD byte (the driver's call/return command) after the stream command FE FF $972E (jump) that ends the stream before it: RunStreamControl $8FC8 sends $FE to $8F58, which reloads the stream pointer on FE FF, so the parser never reaches this byte; the same FE FF/FD ending as the other streams of this bank
    .byte $FD
B1CD_9797:
    .byte $EA,$02,$D6,$02,$E3,$01,$C1,$C1,$01,$01,$C1,$C1,$21,$01,$C1,$01
    .byte $C1,$01,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$C1,$C1,$21,$21,$C1,$01
    .byte $C1,$41,$C1,$01,$C1,$41,$C1,$C1,$41,$41,$C1,$C1,$91,$21,$C1,$C1
    .byte $21,$21,$C1,$51,$C1,$01,$C1,$41,$C1,$21,$C1,$C1,$71,$01,$C1,$71
    .byte $C1,$01,$C1,$71,$71,$FE,$FF
    .addr B1CD_9797             ; 97DE
; data region $39B7E0-$39B7E0 (unused): $FD byte (the driver's call/return command) after the stream command FE FF $9797 (jump) that ends the stream before it: RunStreamControl $8FC8 sends $FE to $8F58, which reloads the stream pointer on FE FF, so the parser never reaches this byte; the same FE FF/FD ending as the other streams of this bank
    .byte $FD
B1CD_97E1:
    .byte $02,$00
    .addr B1CD_97EB             ; 97E3
    .byte $01
    .addr B1CD_9871             ; 97E6
    .byte $02
    .addr B1CD_990B             ; 97E9
B1CD_97EB:
    .byte $E9,$30,$EA,$03,$D5,$70,$02,$12,$E3,$41,$41,$91,$C1,$41,$41,$91
    .byte $C1,$41,$31,$21,$01,$E4,$91,$C1,$C3,$B1,$B1,$E3,$71,$C1,$E4,$B1
    .byte $B1,$E3,$71,$C1,$43,$01,$E4,$97,$C1,$E3,$21,$41,$51,$91,$73,$51
    .byte $41,$E4,$B1,$E3,$01,$21,$31,$43,$E4,$43,$E3,$41,$51,$61,$71,$81
    .byte $91,$A1,$B1,$03,$E4,$B1,$97,$C1,$E3,$91,$B1,$E2,$01,$C1,$E3,$B1
    .byte $91,$81,$C1,$B3,$81,$47,$41,$91,$B1,$E2,$01,$C1,$E3,$B1,$91,$81
    .byte $C1,$93,$81,$97,$C1,$51,$21,$91,$C1,$81,$41,$B1,$C1,$E2,$01,$E3
    .byte $B1,$91,$C1,$B1,$91,$81,$C1,$91,$41,$51,$21,$41,$01,$21,$E4,$B1
    .byte $9F,$FE,$FF
    .addr B1CD_97EB             ; 986E
; data region $39B870-$39B870 (unused): $FD byte (the driver's call/return command) after the stream command FE FF $97EB (jump) that ends the stream before it: RunStreamControl $8FC8 sends $FE to $8F58, which reloads the stream pointer on FE FF, so the parser never reaches this byte; the same FE FF/FD ending as the other streams of this bank
    .byte $FD
B1CD_9871:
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
    .addr B1CD_9871             ; 9908
; data region $39B90A-$39B90A (unused): $FD byte (the driver's call/return command) after the stream command FE FF $9871 (jump) that ends the stream before it: RunStreamControl $8FC8 sends $FE to $8F58, which reloads the stream pointer on FE FF, so the parser never reaches this byte; the same FE FF/FD ending as the other streams of this bank
    .byte $FD
B1CD_990B:
    .byte $EA,$03,$D5,$02,$E3,$01,$01,$41,$C1,$01,$01,$41,$C1,$41,$C1,$21
    .byte $C1,$41,$C1,$91,$C1,$41,$41,$71,$C1,$71,$71,$41,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$41,$21,$C1,$51,$C1,$71,$C1,$21,$01,$41,$C1,$C1
    .byte $71,$41,$C1,$41,$41,$41,$C1,$21,$C1,$41,$C1,$51,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$41,$C1,$41,$C1,$41,$C1,$41,$41,$41,$C1,$81
    .byte $C1,$41,$41,$41,$C1,$41,$C1,$41,$C1,$41,$41,$41,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$21,$21,$21,$C1,$41,$41,$41,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$41,$C1,$21,$C1,$41,$C1,$21,$C1,$91,$C1,$C1
    .byte $91,$91,$C1,$91,$91,$FE,$FF
    .addr B1CD_990B             ; 9992
; data region $39B994-$39B994 (unused): $FD byte (the driver's call/return command) after the stream command FE FF $990B (jump) that ends the stream before it: RunStreamControl $8FC8 sends $FE to $8F58, which reloads the stream pointer on FE FF, so the parser never reaches this byte; the same FE FF/FD ending as the other streams of this bank
    .byte $FD
B1CD_9995:
    .byte $00,$05
    .addr B1CD_9999             ; 9997
B1CD_9999:
    .byte $03,$EA,$EF,$0A,$ED,$01,$EF,$05,$ED,$ED,$EE,$ED,$EE,$ED,$EE,$ED
    .byte $9E,$8D,$7E,$6D,$5E,$4D,$3E,$2D,$1E,$1D,$FF
B1CD_99B4:
    .byte $00,$04
    .addr B1CD_99B8             ; 99B6
B1CD_99B8:
    .byte $08,$50,$8B,$00,$00,$51,$05,$60,$52,$FF
B1CD_99C2:
    .byte $00,$04
    .addr B1CD_99C6             ; 99C4
B1CD_99C6:
    .incbin "baserom.bin", $39B9C6, $063A   ; 3% read by CPU
