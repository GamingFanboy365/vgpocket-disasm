; Space Shooter -- bank $14D, file $29A000-$29BFFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 785, graphics 4, untouched 6403
.segment "BANK_14D"

; data region $29A000-$29A000 (unused): bank 14D $8000: bank number byte $05 (the bank's index in the module); never read in the recordings and no instruction has it as operand (the frame pointer table starts at $8001)
    .byte $05
B14D_8001:
    .addr B14D_803B             ; 8001
    .addr B14D_806B             ; 8003
    .byte $9B,$80,$C3,$80,$DB,$80
; data region $29A00B-$29A01A (table): sprite frame pointer table at $8001 of bank 14D (DrawSpriteByIndex $FA8E, LDA $8001,Y with frame*2): the words of frames 5-12, the score digits 2-9 that UpdateScore $CEC2-$CEFB takes from the digit table $D02F (digit 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD)
    .byte $F3,$80,$0B,$81,$23,$81,$3B,$81,$53,$81,$6B,$81,$83,$81,$9B,$81
    .byte $B3,$81,$CB,$81,$E3,$81,$FB,$81,$13,$82,$2B,$82,$43,$82,$8F,$82
    .byte $AB,$82,$CF,$82,$0B,$83
; data region $29A031-$29A032 (table): sprite frame pointer table at $8001 of bank 14D (DrawSpriteByIndex $FA8E): word of frame $18, drawn at $C2C9 (LDA #$18 / DrawSpriteAt) once area $0601 reaches 3 after the last area (CMP #$03 at $C2A8)
    .byte $5F,$83,$A3,$83,$D7,$83,$0F,$84,$47,$84
B14D_803B:
; data region $29A03B-$29A04D (unused): bank 14D: frame 0 (pointer $803B) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C
    .byte $0C,$0C,$73,$07,$F4,$FC,$00,$00,$FC,$F4,$01,$00,$FC,$FC,$02,$00
    .byte $FC,$04,$03,$00,$04,$F4,$04,$00,$04,$FC,$05,$00,$04,$04,$06,$00
B14D_806B:
; data region $29A06B-$29A07D (unused): bank 14D: frame 1 (pointer $806B) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C
    .byte $0C,$0C,$73,$07,$F4,$FC,$07,$00,$FC,$F4,$08,$00,$FC,$FC,$02,$00
    .byte $FC,$04,$09,$00,$04,$F4,$0A,$00,$04,$FC,$05,$00,$04,$04,$0B,$00
; data region $29A09B-$29A0AD (unused): bank 14D: frame 2 (pointer $809B) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$14,$04,$14,$04,$14
    .byte $04,$14,$73
; data region $29A0AE-$29A0C0 (unused): sprite list of frame 2 ($809B: count 5 and 4-byte sprite entries) of the frame table $8001; no DrawSpriteAt/DrawSpriteByIndex ($E496) caller draws frame 2: the callers use frames $00, $01, $03 ($CEB9), digits $03-$0C ($D02F), shots $0D-$0F by AreaNumber 0-2 ($D043), $10-$11, $12, $14-$18 and explosion frames $19-$1C, and DrawObjects ($F77A) has no caller
    .byte $05,$FC,$EC,$0C,$00,$FC,$F4,$0C,$00,$FC,$FC,$0C,$00,$FC,$04,$0C
    .byte $00,$FC,$0C,$0C,$00,$00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$73,$01,$FC,$FC,$0C,$00
; data region $29A0DB-$29A0ED (unused): bank 14D: frame 4 (pointer $80DB) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$73,$01,$FC,$FC,$0D,$00
; data region $29A0F3-$29A105 (unused): bank 14D: frame 5 (pointer $80F3) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04
B14D_8101:
    .byte $04
B14D_8102:
    .byte $04,$04,$04,$73
; data region $29A106-$29A10A (sprite): frame 5 (pointer $80F3): sprite count at +$13 and 1 four-byte sprite entry, read by DrawSpriteRecord $F975 (LDY #$13); frame of score digit 2 (digit table $D02F, UpdateScore $CEC2)
    .byte $01,$FC,$FC,$0E,$00
; data region $29A10B-$29A10D (unused): bank 14D: frame 6 (pointer $810B) header +$0..+$2 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00
; data region $29A113-$29A11D (unused): bank 14D: frame 6 (pointer $810B) header +$8..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$73
; data region $29A11E-$29A122 (sprite): frame 6 (pointer $810B): sprite count at +$13 and 1 four-byte sprite entry, read by DrawSpriteRecord $F975 (LDY #$13); frame of score digit 3 (digit table $D02F, UpdateScore $CEC2)
    .byte $01,$FC,$FC,$0F,$00
; data region $29A123-$29A135 (unused): bank 14D: frame 7 (pointer $8123) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$73
; data region $29A136-$29A13A (sprite): frame 7 (pointer $8123): sprite count at +$13 and 1 four-byte sprite entry, read by DrawSpriteRecord $F975 (LDY #$13); frame of score digit 4 (digit table $D02F, UpdateScore $CEC2)
    .byte $01,$FC,$FC,$10,$00
; data region $29A13B-$29A14D (unused): bank 14D: frame 8 (pointer $813B) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$73
; data region $29A14E-$29A152 (sprite): frame 8 (pointer $813B): sprite count at +$13 and 1 four-byte sprite entry, read by DrawSpriteRecord $F975 (LDY #$13); frame of score digit 5 (digit table $D02F, UpdateScore $CEC2)
    .byte $01,$FC,$FC,$11,$00
; data region $29A153-$29A165 (unused): bank 14D: frame 9 (pointer $8153) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$73
; data region $29A166-$29A16A (sprite): frame 9 (pointer $8153): sprite count at +$13 and 1 four-byte sprite entry, read by DrawSpriteRecord $F975 (LDY #$13); frame of score digit 6 (digit table $D02F, UpdateScore $CEC2)
    .byte $01,$FC,$FC,$12,$00
; data region $29A16B-$29A17D (unused): bank 14D: frame 10 (pointer $816B) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$73
; data region $29A17E-$29A182 (sprite): frame 10 (pointer $816B): sprite count at +$13 and 1 four-byte sprite entry, read by DrawSpriteRecord $F975 (LDY #$13); frame of score digit 7 (digit table $D02F, UpdateScore $CEC2)
    .byte $01,$FC,$FC,$13,$00
; data region $29A183-$29A195 (unused): bank 14D: frame 11 (pointer $8183) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$73
; data region $29A196-$29A19A (sprite): frame 11 (pointer $8183): sprite count at +$13 and 1 four-byte sprite entry, read by DrawSpriteRecord $F975 (LDY #$13); frame of score digit 8 (digit table $D02F, UpdateScore $CEC2)
    .byte $01,$FC,$FC,$14,$00
; data region $29A19B-$29A1AD (unused): bank 14D: frame 12 (pointer $819B) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$73
; data region $29A1AE-$29A1B2 (sprite): frame 12 (pointer $819B): sprite count at +$13 and 1 four-byte sprite entry, read by DrawSpriteRecord $F975 (LDY #$13); frame of score digit 9 (digit table $D02F, UpdateScore $CEC2)
    .byte $01,$FC,$FC,$12,$C0
; data region $29A1B3-$29A1C5 (unused): bank 14D: frame 13 (pointer $81B3) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$73,$01,$FC,$FC,$15,$00
; data region $29A1CB-$29A1DD (unused): bank 14D: frame 14 (pointer $81CB) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$73,$01,$FC,$FC,$16,$00
; data region $29A1E3-$29A1F5 (unused): bank 14D: frame 15 (pointer $81E3) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$73,$01,$FC,$FC,$17,$00
; data region $29A1FB-$29A1FF (unused): bank 14D: frame 16 (pointer $81FB) header +$0..+$4 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$73,$01,$FC,$FC,$18,$00
; data region $29A213-$29A225 (unused): bank 14D: frame 17 (pointer $8213) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$73,$01,$FC,$FC,$18,$40
; data region $29A22B-$29A23D (unused): bank 14D: frame 18 (pointer $822B) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$73,$01,$FC,$FC,$19,$00
; data region $29A243-$29A255 (unused): bank 14D: frame 19 (pointer $8243) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$08,$1C,$08,$1C,$08,$1C
    .byte $08,$1C,$73
; data region $29A256-$29A28E (unused): sprite list of frame $13 ($8243: count 14 and its 4-byte sprite entries), same check as frame 2: no caller draws frame $13
    .byte $0E,$F8,$E4,$1A,$00,$F8,$EC,$1B,$00,$F8,$F4,$1C,$00,$F8,$FC,$1D
    .byte $00,$F8,$04,$1E,$00,$F8,$0C,$1F,$00,$F8,$14,$20,$00,$00,$E4,$21
    .byte $00,$00,$EC,$22,$00,$00,$F4,$23,$00,$00,$FC,$24,$00,$00,$04,$25
    .byte $00,$00,$0C,$26,$00,$00,$14,$27,$00
; data region $29A28F-$29A2A1 (unused): bank 14D: frame 20 (pointer $828F) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
    .byte $08,$04,$73,$02,$F8,$FC,$28,$00,$00,$FC,$29,$00
; data region $29A2AB-$29A2BD (unused): bank 14D: frame 21 (pointer $82AB) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$73,$04,$F8,$F8,$2A,$00,$F8,$00,$2B,$00,$00,$F8,$2C,$00
    .byte $00,$00,$2D,$00
; data region $29A2CF-$29A2E1 (unused): bank 14D: frame 22 (pointer $82CF) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14
    .byte $08,$14,$73,$0A,$F8,$EC,$2E,$00,$F8,$F4,$2F,$00,$F8,$FC,$30,$00
    .byte $F8,$04,$31,$00,$F8,$0C,$32,$00,$00,$EC,$33,$00,$00,$F4,$34,$00
    .byte $00,$FC,$35,$00,$00,$04,$36,$00,$00,$0C,$37,$00,$00,$00,$7F,$84
    .byte $00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$73,$10
    .byte $F8,$E0,$38,$00,$F8,$E8,$39,$00,$F8,$F0,$3A,$00,$F8,$F8,$3B,$00
    .byte $F8,$00,$3C,$00,$F8,$08,$3D,$00,$F8,$10,$3B,$00,$F8,$18,$3E,$00
    .byte $00,$E0,$3F,$00,$00,$E8,$00,$04,$00,$F0,$01,$04,$00,$F8,$02,$04
    .byte $00,$00,$03,$04,$00,$08,$04,$04,$00,$10,$05,$04,$00,$18,$06,$04
; data region $29A35F-$29A371 (unused): bank 14D: frame 24 (pointer $835F) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18
    .byte $08,$18,$73
; data region $29A372-$29A3A2 (sprite): frame $18 (pointer $835F): sprite count 12 at +$13 and 12 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13); drawn at $C2C9 after the last area (CMP #$03 at $C2A8)
    .byte $0C,$F8,$E8,$07,$04,$F8,$F0,$08,$04,$F8,$F8,$09,$04,$F8,$00,$0A
    .byte $04,$F8,$08,$0B,$04,$F8,$10,$0C,$04,$00,$E8,$0D,$04,$00,$F0,$0E
    .byte $04,$00,$F8,$0F,$04,$00,$00,$10,$04,$00,$08,$11,$04,$00,$10,$12
    .byte $04
; data region $29A3A3-$29A3B5 (unused): bank 14D: frame 25 (pointer $83A3) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C
    .byte $0C,$0C,$73,$08,$F4,$FC,$13,$04,$F4,$04,$14,$04,$FC,$F4,$15,$04
    .byte $FC,$FC,$16,$04,$FC,$04,$17,$04,$04,$F4,$04,$00,$04,$FC,$18,$04
    .byte $04,$04,$06,$00
; data region $29A3D7-$29A3E9 (unused): bank 14D: frame 26 (pointer $83D7) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C
    .byte $0C,$0C,$73,$09,$F4,$F4,$19,$04,$F4,$FC,$1A,$04,$F4,$04,$14,$04
    .byte $FC,$F4,$1B,$04,$FC,$FC,$1C,$04,$FC,$04,$1D,$04,$04,$F4,$1E,$04
    .byte $04,$FC,$1F,$04,$04,$04,$20,$04
; data region $29A40F-$29A421 (unused): bank 14D: frame 27 (pointer $840F) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C
    .byte $0C,$0C,$73,$09,$F4,$F4,$21,$04,$F4,$FC,$22,$04,$F4,$04,$23,$04
    .byte $FC,$F4,$24,$04,$FC,$FC,$25,$04,$FC,$04,$26,$04,$04,$F4,$27,$04
    .byte $04,$FC,$28,$04,$04,$04,$29,$04
; data region $29A447-$29A459 (unused): bank 14D: frame 28 (pointer $8447) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer from $8001 + 2 * frame at $F7EF/$F7F4), and its caller DrawObjects $F77A has no caller (no JSR/JMP, word or immediate pair for it in banks 148-14F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$7F,$84,$00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C
    .byte $0C,$0C,$73,$09,$F4,$F4,$2A,$04,$F4,$FC,$2B,$04,$F4,$04,$2C,$04
    .byte $FC,$F4,$2D,$04,$FC,$FC,$2E,$04,$FC,$04,$2F,$04,$04,$F4,$30,$04
    .byte $04,$FC,$31,$04,$04,$04,$32,$04
B14D_847F:
    .byte $2D,$11,$31,$0E,$17,$27,$38,$00,$09,$1A,$29,$32,$02,$16,$35,$25
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
StopAllSounds:
; sound driver: clears the sound number of all six channels, then falls into SilenceApu (same code as StopAllSounds in other games)
    LDA #$00                    ; 84BF
    STX SndPtr                  ; 84C1
    TAX                         ; 84C3
B14D_84C4:
    STA SndChanSound,X          ; 84C4
    INX                         ; 84C7
    CPX #$06                    ; 84C8
    BCC B14D_84C4               ; 84CA
    STA SndFrameDivider         ; 84CC
    LDX SndPtr                  ; 84CF
SilenceApu:
; triangle off and on, square/noise volume $30, sweeps $7F (ApuWriteDelay after each write)
    LDA #$0B                    ; 84D1
    STA SND_CHN                 ; 84D3
    LDA #$00                    ; 84D6
    STA TRI_LINEAR              ; 84D8
    LDA #$0F                    ; 84DB
    STA SND_CHN                 ; 84DD
    LDA #$30                    ; 84E0
    STA SQ1_VOL                 ; 84E2
    JSR ApuWriteDelay           ; 84E5
    STA SQ2_VOL                 ; 84E8
    JSR ApuWriteDelay           ; 84EB
    STA NOISE_VOL               ; 84EE
    JSR ApuWriteDelay           ; 84F1
    LDA #$7F                    ; 84F4
    JSR ApuWriteDelay           ; 84F6
    STA SQ1_SWEEP               ; 84F9
    JSR ApuWriteDelay           ; 84FC
    STA SQ2_SWEEP               ; 84FF
    RTS                         ; 8502
PlaySound:
; A = sound number: kept in RAM; >= $37 goes elsewhere, >= $28 StopAllSounds first; then StartSoundTracks
    STA SndCurSound             ; 8503
    CMP #$37                    ; 8506
    BCC B14D_850D               ; 8508
    JMP PlayDmcSample           ; 850A
B14D_850D:
    CMP #$28                    ; 850D
    BCC B14D_8514               ; 850F
    JSR StopAllSounds           ; 8511
B14D_8514:
    JMP StartSoundTracks        ; 8514
StartSoundTracks:
; the sound's track list from a pointer table: for each track, if the sound outranks the channel's current one, set the channel's data pointer and reset its state
    STX SndScratch              ; 8517
    STY SndScratch+1            ; 8519
    LDA SndCurSound             ; 851B
    ASL A                       ; 851E
    TAY                         ; 851F
    LDA B14D_958A,Y             ; 8520
    STA SndHeaderPtr            ; 8523
    INY                         ; 8525
    LDA B14D_958A,Y             ; 8526
    STA SndHeaderPtr+1          ; 8529
    LDY #$00                    ; 852B
    LDA (SndHeaderPtr),Y        ; 852D
    STA SndTrackCount           ; 852F
B14D_8531:
    INY                         ; 8531
    LDA (SndHeaderPtr),Y        ; 8532
    TAX                         ; 8534
    LDA SndCurSound             ; 8535
    CMP SndChanSound,X          ; 8538
    BCS B14D_8542               ; 853B
    INY                         ; 853D
    INY                         ; 853E
    JMP B14D_85A8               ; 853F
B14D_8542:
    INY                         ; 8542
    LDA (SndHeaderPtr),Y        ; 8543
    STA SndStreamLo,X           ; 8545
    STA SndTrackPtr             ; 8548
    INY                         ; 854A
    LDA (SndHeaderPtr),Y        ; 854B
    STA SndStreamHi,X           ; 854D
    STA SndTrackPtr+1           ; 8550
    LDA #$00                    ; 8552
    STA SndLoopCount,X          ; 8554
    LDA #$01                    ; 8557
    STA SndNoteTimer,X          ; 8559
    CPX #$03                    ; 855C
    BEQ B14D_858C               ; 855E
    LDA #$F8                    ; 8560
    STA SndPeriodHiLast,X       ; 8562
    CPX #$05                    ; 8565
    BEQ B14D_858C               ; 8567
    LDA #$00                    ; 8569
    STA SndChanMode,X           ; 856B
    STA SndVolumeLimit,X        ; 856E
    STA SndPeriodOffset,X       ; 8571
    CPX #$04                    ; 8574
    BEQ B14D_858C               ; 8576
    STA SndTranspose,X          ; 8578
    CPX #$02                    ; 857B
    BEQ B14D_858C               ; 857D
    STA SndAltDuty,X            ; 857F
    LDA #$01                    ; 8582
    STA SndPitchEnvDelay,X      ; 8584
    LDA #$80                    ; 8587
    STA SndEchoMode,X           ; 8589
B14D_858C:
    STY SndPtr                  ; 858C
    LDY #$00                    ; 858E
    LDA (SndTrackPtr),Y         ; 8590
    INY                         ; 8592
    CMP #$10                    ; 8593
    BCC B14D_859C               ; 8595
    CPX #$04                    ; 8597
    BEQ B14D_859C               ; 8599
    DEY                         ; 859B
B14D_859C:
    TYA                         ; 859C
    STA SndChanFlags,X          ; 859D
    LDY SndPtr                  ; 85A0
    LDA SndCurSound             ; 85A2
    STA SndChanSound,X          ; 85A5
B14D_85A8:
    DEC SndTrackCount           ; 85A8
    BMI B14D_85AF               ; 85AA
    JMP B14D_8531               ; 85AC
B14D_85AF:
    LDX SndScratch              ; 85AF
    LDY SndScratch+1            ; 85B1
    RTS                         ; 85B3
; data region $29A5B4-$29A5B4 (unused): bank 14D $85B4: first byte (STA opcode) of the sound driver's mute routine at $85B4 (STA $055D / CMP #$00 / BEQ $85BE / JMP $84D1 / LDA $050B / BNE $85CF / LDA $0507 / BEQ $85CF / LDX #$00 / LDY #$00 / JSR $85DA / RTS; the rest is noted at $85B5); its only caller is the JSR $85B4 at $861E in the sound driver's frame-divider entry $8600 (LDA $056A / BEQ / INC ... RTS, then at $8616 the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 148-14F gives $8600 or $8616 (the live driver enters at $8621, the instruction after that JSR), and none gives an address inside the routine (not counted: the byte pairs at 149:$8BC7, 149:$8BC9, 149:$8C41, 149:$8C67, 149:$8C8B, 4 more: in another bank mapped at the same address range, so it cannot point into this bank); the read flag in the log is only the discarded read after the RTS at $85B3
    .byte $8D
; data region $29A5B5-$29A5CF (unused): code: ApplySoundMute $85B4 of the sound driver (from its second byte; $85B4 is the dummy read after the RTS at $85B3; the same code as Leap $80F6-$8111): its only caller is the JSR at $861E inside the never-run library entry $8600
    .byte $5D,$05,$C9,$00,$F0,$03,$4C,$D1,$84,$AD,$0B,$05,$D0,$0C,$AD,$07
    .byte $05,$F0,$07,$A2,$00,$A0,$00,$20,$DA,$85,$60
B14D_85D0:
    LDA #$30                    ; 85D0
    STA SQ1_VOL,X               ; 85D2
    JSR ApuWriteDelay           ; 85D5
    BNE B14D_85EC               ; 85D8
RestoreMusicChannel:
; sound driver: when an effect channel ends, rewrites the music channel's volume and period registers unless it is resting (same code as RestoreMusicChannel in other games)
    LDA SndChanFlags,X          ; 85DA
    AND #$41                    ; 85DD
    ORA SndMuteFlag             ; 85DF
    BNE B14D_85D0               ; 85E2
    LDA SndChanVolume,X         ; 85E4
    JSR RefreshChannelVolume    ; 85E7
    LDX #$00                    ; 85EA
B14D_85EC:
    LDA SndPeriodLoLast,X       ; 85EC
    STA SQ1_LO,Y                ; 85EF
    JSR ApuWriteDelay           ; 85F2
    LDA SndPeriodHiLast,X       ; 85F5
    ORA #$08                    ; 85F8
    STA SQ1_HI,Y                ; 85FA
    JMP ApuWriteDelay           ; 85FD
; data region $29A600-$29A620 (unused): code: the sound driver's frame-divider entry $8600 (LDA $056A / BEQ / INC $0570 ... RTS, then the mute check with JSR $85B4), the same code as the never-run library entry at $8142 in Fungi and Leap; no JSR/JMP operand or pointer for $8600 in banks 148-14F (its word matches are not JSR/JMP operands)
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$B4
    .byte $85
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for each channel that has a sound
    LDX #$00                    ; 8621
    LDY #$00                    ; 8623
B14D_8625:
    STX SndCurChannel           ; 8625
    STY SndCurRegOffset         ; 8628
    LDA SndChanSound,X          ; 862B
    BEQ B14D_8633               ; 862E
    JSR UpdateSoundChannel      ; 8630
B14D_8633:
    INX                         ; 8633
    CPX #$06                    ; 8634
    BEQ B14D_863F               ; 8636
    LDA B14D_9285,X             ; 8638
    TAY                         ; 863B
    JMP B14D_8625               ; 863C
B14D_863F:
    RTS                         ; 863F
UpdateSoundChannel:
; count down the channel's note timer and read its next commands, or run its envelope
    JSR SelectSoundStubY        ; 8640
    LDA SndMuteFlag             ; 8643
    BEQ B14D_864F               ; 8646
    LDA SndChanSound,X          ; 8648
    CMP #$27                    ; 864B
    BNE B14D_863F               ; 864D
B14D_864F:
    DEC SndNoteTimer,X          ; 864F
    BNE B14D_8666               ; 8652
    LDY #$00                    ; 8654
    LDA SndStreamLo,X           ; 8656
    STA SndStreamPtr            ; 8659
    LDA SndStreamHi,X           ; 865B
    STA SndStreamPtr+1          ; 865E
    LDA SndChanFlags,X          ; 8660
    JMP RunSoundStream          ; 8663
B14D_8666:
    CPX #$02                    ; 8666
    BEQ B14D_86DB               ; 8668
    BCS B14D_863F               ; 866A
    LDA SndChanFlags,X          ; 866C
    AND #$41                    ; 866F
    BNE B14D_863F               ; 8671
    LDA SndEchoMode,X           ; 8673
    BMI B14D_869C               ; 8676
    LDA SndChanTempo,X          ; 8678
    STA SndPtr                  ; 867B
    LDA SndEchoMode,X           ; 867D
    AND #$10                    ; 8680
    BEQ B14D_8689               ; 8682
    LDA SndPtr                  ; 8684
    ASL A                       ; 8686
    STA SndPtr                  ; 8687
B14D_8689:
    LDA SndNoteTimer,X          ; 8689
B14D_868C:
    SEC                         ; 868C
    SBC SndPtr                  ; 868D
    BEQ B14D_86CB               ; 868F
    BCS B14D_868C               ; 8691
B14D_8693:
    LDA SndChanFlags,X          ; 8693
    AND #$06                    ; 8696
    CMP #$06                    ; 8698
    BEQ B14D_86AB               ; 869A
B14D_869C:
    LDA SndChanMode,X           ; 869C
    AND #$10                    ; 869F
    BEQ B14D_86AB               ; 86A1
    DEC SndPitchEnvDelay,X      ; 86A3
    BNE B14D_86AB               ; 86A6
    INC SndPitchEnvDelay,X      ; 86A8
B14D_86AB:
    DEC SndVolEnvDelay,X        ; 86AB
    BNE B14D_86CA               ; 86AE
    INC SndVolEnvDelay,X        ; 86B0
    JSR CheckNoteRelease        ; 86B3
    LDA SndChanFlags,X          ; 86B6
    AND #$06                    ; 86B9
    TAY                         ; 86BB
    LDA B14D_928B,Y             ; 86BC
    STA SndPtr                  ; 86BF
    INY                         ; 86C1
    LDA B14D_928B,Y             ; 86C2
    STA SndPtr+1                ; 86C5
    JMP (SndPtr)                ; 86C7
B14D_86CA:
    RTS                         ; 86CA
B14D_86CB:
    LDA SndNotePeriodLo,X       ; 86CB
    STA SndPeriod               ; 86CE
    LDA SndNotePeriodHi,X       ; 86D0
    STA SndPeriod+1             ; 86D3
    JSR StorePeriodHistory      ; 86D5
    JMP B14D_8693               ; 86D8
B14D_86DB:
    INC SndTriangleTick         ; 86DB
    LDA SndTriangleTick         ; 86DE
    AND #$40                    ; 86E1
    BNE B14D_8706               ; 86E3
    LDA SndTriangleTick         ; 86E5
    AND #$0F                    ; 86E8
    BNE B14D_8706               ; 86EA
    LDA SndNoteLevel,X          ; 86EC
    BEQ B14D_8706               ; 86EF
    CMP #$80                    ; 86F1
    BCS B14D_8706               ; 86F3
    LDA SndTriLinear            ; 86F5
    SEC                         ; 86F8
    SBC #$40                    ; 86F9
    BCC B14D_8706               ; 86FB
    STA SndTriLinear            ; 86FD
    STA TRI_LINEAR              ; 8700
    JSR ApuWriteDelay           ; 8703
B14D_8706:
    RTS                         ; 8706
StepVolumeEnvelope:
; envelope table entry for the channel: duration in the high nibble, volume in the low, $FE loops; volume | duty to the channel's volume register
    LDA SndVolEnvelope,X        ; 8707
    ASL A                       ; 870A
    TAY                         ; 870B
    LDA B14D_9303,Y             ; 870C
    STA SndPtr                  ; 870F
    INY                         ; 8711
    LDA B14D_9303,Y             ; 8712
    STA SndPtr+1                ; 8715
B14D_8717:
    LDA SndVolEnvStep,X         ; 8717
    TAY                         ; 871A
    LDA (SndPtr),Y              ; 871B
    CMP #$FB                    ; 871D
    BCS B14D_877C               ; 871F
    CMP #$10                    ; 8721
    BCC B14D_872C               ; 8723
    LSR A                       ; 8725
    LSR A                       ; 8726
    LSR A                       ; 8727
    LSR A                       ; 8728
    STA SndVolEnvDelay,X        ; 8729
B14D_872C:
    INC SndVolEnvStep,X         ; 872C
    LDA (SndPtr),Y              ; 872F
    AND #$0F                    ; 8731
    BEQ SetChannelVolume        ; 8733
    SEC                         ; 8735
    SBC SndVolumeDrop,X         ; 8736
    BCC B14D_873F               ; 8739
    BEQ B14D_873F               ; 873B
    BNE SetChannelVolume        ; 873D
B14D_873F:
    LDA #$01                    ; 873F
SetChannelVolume:
; sound driver: A stored as the channel volume, then falls into RefreshChannelVolume (same code as SetChannelVolume in other games)
    STA SndChanVolume,X         ; 8741
RefreshChannelVolume:
; sound driver: channel volume less its fade, ORed with the duty, to the channel's volume register unless the channel is taken over (same code as RefreshChannelVolume in other games)
    ORA SndChanVolume,X         ; 8744
    BEQ B14D_8751               ; 8747
    SEC                         ; 8749
    SBC SndVolumeLimit,X        ; 874A
    BCC B14D_876E               ; 874D
    BEQ B14D_876E               ; 874F
B14D_8751:
    STA SndPtr                  ; 8751
    LDA SndChanMode,X           ; 8753
    AND #$20                    ; 8756
    BNE B14D_8772               ; 8758
    LDA SndPtr                  ; 875A
    ORA SndChanDuty,X           ; 875C
B14D_875F:
    JSR GetChannelRegOffset     ; 875F
    BCS B14D_876A               ; 8762
    STA SQ1_VOL,X               ; 8764
    JSR ApuWriteDelay           ; 8767
B14D_876A:
    LDX SndCurChannel           ; 876A
    RTS                         ; 876D
B14D_876E:
    LDA #$01                    ; 876E
    BNE B14D_8751               ; 8770
B14D_8772:
    LDA SndAltDuty,X            ; 8772
    AND #$F0                    ; 8775
    ORA SndPtr                  ; 8777
    JMP B14D_875F               ; 8779
B14D_877C:
    CMP #$FE                    ; 877C
    BEQ B14D_878E               ; 877E
    BCS B14D_8801               ; 8780
    INC SndVolEnvStep,X         ; 8782
    LDA SndVolEnvStep,X         ; 8785
    STA SndVolEnvLoopStep,X     ; 8788
    JMP B14D_8717               ; 878B
B14D_878E:
    INY                         ; 878E
    INC SndVolEnvLoopCount,X    ; 878F
    LDA (SndPtr),Y              ; 8792
    CMP SndVolEnvLoopCount,X    ; 8794
    BNE B14D_87AA               ; 8797
    LDA #$00                    ; 8799
    STA SndVolEnvLoopCount,X    ; 879B
    STA SndVolEnvLoopStep,X     ; 879E
    INC SndVolEnvStep,X         ; 87A1
    INC SndVolEnvStep,X         ; 87A4
    JMP B14D_8717               ; 87A7
B14D_87AA:
    LDA SndVolEnvLoopStep,X     ; 87AA
    STA SndVolEnvStep,X         ; 87AD
    JMP B14D_8717               ; 87B0
B14D_87B3:
; data region $29A7B3-$29A7CD (code): sound driver code, reached from the jump tables at $928B, $9293, $929F, $8EB1 or from decoded driver code by branches and calls
    DEC SndVolEnvStep,X         ; 87B3
    BMI B14D_8801               ; 87B6
    DEC SndChanVolume,X         ; 87B8
    BMI B14D_87C3               ; 87BB
    LDA SndChanVolume,X         ; 87BD
    JMP SetChannelVolume        ; 87C0
B14D_87C3:
    INC SndChanVolume,X         ; 87C3
    RTS                         ; 87C6
B14D_87C7:
    LDA SndChanFlags,X          ; 87C7
    AND #$02                    ; 87CA
    BNE B14D_8818               ; 87CC
CheckNoteRelease:
; sound driver: when the note time left drops below the release point, sets the release bits of the channel flags (same code as CheckNoteRelease in other games)
    LDA SndChanFlags,X          ; 87CE
    AND #$06                    ; 87D1
    CMP #$06                    ; 87D3
    BEQ B14D_880B               ; 87D5
    LDA SndNoteTimer,X          ; 87D7
    CMP SndReleaseTime,X        ; 87DA
    BCS B14D_880B               ; 87DD
    LDA SndChanFlags,X          ; 87DF
    ORA #$06                    ; 87E2
    STA SndChanFlags,X          ; 87E4
    LDA SndAltDuty,X            ; 87E7
    AND #$0C                    ; 87EA
    BNE B14D_880C               ; 87EC
    JMP SetAltDutyFlagFromBit1  ; 87EE
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel flags when bit 1 of the channel's envelope byte is set (same code as SetAltDutyFlagFromBit1 in other games)
    LDA SndAltDuty,X            ; 87F1
    AND #$02                    ; 87F4
    BEQ B14D_8800               ; 87F6
    LDA SndChanMode,X           ; 87F8
    ORA #$20                    ; 87FB
    STA SndChanMode,X           ; 87FD
B14D_8800:
    RTS                         ; 8800
B14D_8801:
    LDA SndChanFlags,X          ; 8801
    ORA #$04                    ; 8804
    AND #$FD                    ; 8806
    STA SndChanFlags,X          ; 8808
B14D_880B:
    RTS                         ; 880B
B14D_880C:
    LSR A                       ; 880C
    LSR A                       ; 880D
    STA SndPtr                  ; 880E
    JSR SetAltDutyFlagFromBit1  ; 8810
    LDA SndPtr                  ; 8813
    JMP SetChannelVolume        ; 8815
B14D_8818:
; data region $29A818-$29A89A (code): sound driver code, reached from the jump tables at $928B, $9293, $929F, $8EB1 or from decoded driver code by branches and calls
    LDA SndEchoMode,X           ; 8818
    BMI B14D_8847               ; 881B
    STY SndPtr                  ; 881D
    LDA SndEchoMode,X           ; 881F
    AND #$0F                    ; 8822
    STA SndScratch              ; 8824
    LDA SndPeriodHistIndex,X    ; 8826
    SEC                         ; 8829
    SBC #$01                    ; 882A
    AND #$03                    ; 882C
    SEC                         ; 882E
    SBC SndScratch              ; 882F
    AND #$03                    ; 8831
    CPX #$01                    ; 8833
    BNE B14D_8839               ; 8835
    ORA #$04                    ; 8837
B14D_8839:
    TAY                         ; 8839
    LDA SndPeriodHistLo,Y       ; 883A
    STA SndPeriod               ; 883D
    LDA SndPeriodHistHi,Y       ; 883F
    STA SndPeriod+1             ; 8842
    JSR WriteChannelPeriodRegs  ; 8844
B14D_8847:
    LDA SndAltDuty,X            ; 8847
    AND #$0C                    ; 884A
    BNE B14D_880B               ; 884C
    LDA SndVolEnvelope,X        ; 884E
    BMI B14D_8878               ; 8851
    LDA SndVolEnvStep,X         ; 8853
    BMI B14D_8878               ; 8856
    DEC SndFadeTimer,X          ; 8858
    BEQ B14D_8860               ; 885B
    JMP StepVolumeEnvelope      ; 885D
B14D_8860:
    INC SndVolumeDrop,X         ; 8860
    LDA SndVolumeDrop,X         ; 8863
    CMP #$10                    ; 8866
    BCC B14D_886F               ; 8868
    LDA #$0F                    ; 886A
    STA SndVolumeDrop,X         ; 886C
B14D_886F:
    LDA SndFadeRate,X           ; 886F
    STA SndFadeTimer,X          ; 8872
    JMP StepVolumeEnvelope      ; 8875
B14D_8878:
    DEC SndFadeTimer,X          ; 8878
    BNE B14D_880B               ; 887B
    LDA SndFadeRate,X           ; 887D
    STA SndFadeTimer,X          ; 8880
    DEC SndChanVolume,X         ; 8883
    BMI B14D_8891               ; 8886
    LDA #$01                    ; 8888
    CMP SndChanVolume,X         ; 888A
    BEQ B14D_8891               ; 888D
    BCS B14D_8897               ; 888F
B14D_8891:
    LDA SndChanVolume,X         ; 8891
    JMP RefreshChannelVolume    ; 8894
B14D_8897:
    INC SndChanVolume,X         ; 8897
    RTS                         ; 889A
UpdatePitchEnvelope:
; sound driver: next step of the channel's pitch envelope, scaled (ScalePitchStep), added to or subtracted from the period (same code as UpdatePitchEnvelope in other games)
    LDA SndPitchEnvelope,X      ; 889B
    ASL A                       ; 889E
    TAY                         ; 889F
    LDA B14D_9303,Y             ; 88A0
    STA SndPtr                  ; 88A3
    INY                         ; 88A5
    LDA B14D_9303,Y             ; 88A6
    STA SndPtr+1                ; 88A9
    LDA SndPitchEnvStep,X       ; 88AB
    TAY                         ; 88AE
    LDA (SndPtr),Y              ; 88AF
    CMP #$FB                    ; 88B1
    BCS B14D_8927               ; 88B3
    CMP #$10                    ; 88B5
    BCC B14D_88C0               ; 88B7
    LSR A                       ; 88B9
    LSR A                       ; 88BA
    LSR A                       ; 88BB
    LSR A                       ; 88BC
    STA SndPitchEnvDelay,X      ; 88BD
B14D_88C0:
    INC SndPitchEnvStep,X       ; 88C0
    LDA (SndPtr),Y              ; 88C3
    AND #$0F                    ; 88C5
    STA SndPtr                  ; 88C7
    CMP #$08                    ; 88C9
    BCS B14D_88D4               ; 88CB
    JSR ScalePitchStep          ; 88CD
    JSR AddPitchStep            ; 88D0
    RTS                         ; 88D3
B14D_88D4:
    LDA #$10                    ; 88D4
    SEC                         ; 88D6
    SBC SndPtr                  ; 88D7
    STA SndPtr                  ; 88D9
    JSR ScalePitchStep          ; 88DB
    JSR SubtractPitchStep       ; 88DE
    RTS                         ; 88E1
ScalePitchStep:
; sound driver: the step value times the channel's pitch-step scale, by repeated addition (same code as ScalePitchStep in other games)
    LDA SndPitchEnvScale,X      ; 88E2
    TAX                         ; 88E5
    LDA SndPtr                  ; 88E6
B14D_88E8:
    DEX                         ; 88E8
    BEQ B14D_88F1               ; 88E9
    CLC                         ; 88EB
    ADC SndPtr                  ; 88EC
    JMP B14D_88E8               ; 88EE
B14D_88F1:
    LDX SndCurChannel           ; 88F1
    STA SndPtr                  ; 88F4
    RTS                         ; 88F6
AddPitchStep:
; sound driver: period work bytes = the channel's base period + A (same code as AddPitchStep in other games)
    CLC                         ; 88F7
    ADC SndNotePeriodLo,X       ; 88F8
    STA SndPeriod               ; 88FB
    BCC B14D_8907               ; 88FD
    LDA SndNotePeriodHi,X       ; 88FF
    STA SndPeriod+1             ; 8902
    INC SndPeriod+1             ; 8904
    RTS                         ; 8906
B14D_8907:
    LDA SndNotePeriodHi,X       ; 8907
    STA SndPeriod+1             ; 890A
    RTS                         ; 890C
SubtractPitchStep:
; sound driver: period work bytes = the channel's base period minus the step value (same code as SubtractPitchStep in other games)
    LDA SndNotePeriodLo,X       ; 890D
    SEC                         ; 8910
    SBC SndPtr                  ; 8911
    BCS B14D_891F               ; 8913
    STA SndPeriod               ; 8915
    LDA SndNotePeriodHi,X       ; 8917
    STA SndPeriod+1             ; 891A
    DEC SndPeriod+1             ; 891C
    RTS                         ; 891E
B14D_891F:
    STA SndPeriod               ; 891F
    LDA SndNotePeriodHi,X       ; 8921
    STA SndPeriod+1             ; 8924
    RTS                         ; 8926
B14D_8927:
    CMP #$FE                    ; 8927
    BEQ B14D_8939               ; 8929
    BCS B14D_895E               ; 892B
    INC SndPitchEnvStep,X       ; 892D
    LDA SndPitchEnvStep,X       ; 8930
    STA SndPitchEnvLoopStep,X   ; 8933
    JMP UpdatePitchEnvelope     ; 8936
B14D_8939:
    INY                         ; 8939
    INC SndPitchEnvLoopCount,X  ; 893A
    LDA (SndPtr),Y              ; 893D
    CMP SndPitchEnvLoopCount,X  ; 893F
    BNE B14D_8955               ; 8942
    LDA #$00                    ; 8944
    STA SndPitchEnvLoopCount,X  ; 8946
    STA SndPitchEnvLoopStep,X   ; 8949
    INC SndPitchEnvStep,X       ; 894C
    INC SndPitchEnvStep,X       ; 894F
    JMP UpdatePitchEnvelope     ; 8952
B14D_8955:
    LDA SndPitchEnvLoopStep,X   ; 8955
    STA SndPitchEnvStep,X       ; 8958
    JMP UpdatePitchEnvelope     ; 895B
B14D_895E:
    LDA #$FF                    ; 895E
    STA SndPitchEnvDelay,X      ; 8960
    RTS                         ; 8963
RunSoundStream:
; A = channel flags: bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0
    LSR A                       ; 8964
    BCC ParseCommandsFormat0    ; 8965
    JMP ParseCommandsFormat1    ; 8967
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a table, other bytes are notes (same code as ParseCommandsFormat0 in other games)
    LDA SndCurChannel           ; 896A
    CMP #$03                    ; 896D
    BEQ B14D_8997               ; 896F
    LDA (SndStreamPtr),Y        ; 8971
    AND #$F0                    ; 8973
    CMP #$C0                    ; 8975
    BCS B14D_897C               ; 8977
    JMP StartNote               ; 8979
B14D_897C:
    AND #$30                    ; 897C
    LSR A                       ; 897E
    LSR A                       ; 897F
    LSR A                       ; 8980
    TAX                         ; 8981
    LDA B14D_929F,X             ; 8982
    STA SndPtr                  ; 8985
    INX                         ; 8987
    LDA B14D_929F,X             ; 8988
    STA SndPtr+1                ; 898B
    LDX SndCurChannel           ; 898D
    LDA (SndStreamPtr),Y        ; 8990
    AND #$0F                    ; 8992
    JMP (SndPtr)                ; 8994
B14D_8997:
    LDA (SndStreamPtr),Y        ; 8997
    AND #$F0                    ; 8999
    CMP #$F0                    ; 899B
    BNE B14D_89AD               ; 899D
    LDA (SndStreamPtr),Y        ; 899F
    AND #$0F                    ; 89A1
    CMP #$0B                    ; 89A3
    BCS B14D_89AA               ; 89A5
    JMP SetNoteLengthFromCommand; 89A7
B14D_89AA:
    JMP RunStreamControl        ; 89AA
B14D_89AD:
    CMP #$E0                    ; 89AD
    BEQ B14D_89F3               ; 89AF
    CMP #$D0                    ; 89B1
    BEQ B14D_89B8               ; 89B3
    JMP SetNoteLengthFromCommand; 89B5
B14D_89B8:
    LDA (SndStreamPtr),Y        ; 89B8
    AND #$0F                    ; 89BA
    STA SndChanTempo,X          ; 89BC
    LDA SndChanFlags,X          ; 89BF
    AND #$7F                    ; 89C2
    STA SndChanFlags,X          ; 89C4
    INY                         ; 89C7
    JMP B14D_8997               ; 89C8
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; 89CB
    LSR A                       ; 89CD
    LSR A                       ; 89CE
    LSR A                       ; 89CF
    LSR A                       ; 89D0
    CMP #$0F                    ; 89D1
    BNE B14D_89DB               ; 89D3
    LDA #$0F                    ; 89D5
    STA SND_CHN                 ; 89D7
    RTS                         ; 89DA
B14D_89DB:
    CMP #$0C                    ; 89DB
    BNE B14D_89E0               ; 89DD
    RTS                         ; 89DF
B14D_89E0:
    TAX                         ; 89E0
    LDA SndChanFlags+3          ; 89E1
    BMI B14D_8A1E               ; 89E4
    LDA B14D_9279,X             ; 89E6
    LDX SndCurChannel           ; 89E9
    CMP #$37                    ; 89EC
    BCS PlayDmcSample           ; 89EE
    JMP PlayDrumSound           ; 89F0
B14D_89F3:
    LDA SndChanFlags,X          ; 89F3
    ORA #$80                    ; 89F6
    STA SndChanFlags,X          ; 89F8
    LDA (SndStreamPtr),Y        ; 89FB
    AND #$0F                    ; 89FD
    CMP #$04                    ; 89FF
    BNE B14D_8A0C               ; 8A01
    LDA #$03                    ; 8A03
    STA SndDrumKitOffset        ; 8A05
B14D_8A08:
    INY                         ; 8A08
    JMP B14D_8997               ; 8A09
B14D_8A0C:
    CMP #$03                    ; 8A0C
    BNE B14D_8A15               ; 8A0E
    LDA #$0F                    ; 8A10
    STA SndDrumKitOffset        ; 8A12
B14D_8A15:
    BNE B14D_8A08               ; 8A15
    LDA #$1B                    ; 8A17
    STA SndDrumKitOffset        ; 8A19
    BNE B14D_8A08               ; 8A1C
B14D_8A1E:
    TXA                         ; 8A1E
    CLC                         ; 8A1F
    ADC SndDrumKitOffset        ; 8A20
    BNE B14D_8A2E               ; 8A23
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 8A25
    SBC #$35                    ; 8A26
    STA SndCurSound             ; 8A28
    LDA SndCurSound             ; 8A2B
B14D_8A2E:
    ASL A                       ; 8A2E
    ASL A                       ; 8A2F
    TAX                         ; 8A30
    LDA #$0F                    ; 8A31
    STA SND_CHN                 ; 8A33
    LDA B14D_94CD,X             ; 8A36
    STA DMC_FREQ                ; 8A39
    LDA B14D_94CE,X             ; 8A3C
    STA DMC_RAW                 ; 8A3F
    LDA B14D_94CF,X             ; 8A42
    STA DMC_START               ; 8A45
    LDA B14D_94D0,X             ; 8A48
    STA DMC_LEN                 ; 8A4B
    LDA #$1F                    ; 8A4E
    STA SND_CHN                 ; 8A50
    LDX #$03                    ; 8A53
    RTS                         ; 8A55
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA notes, $FB-$FF flow commands, high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games)
    LDA (SndStreamPtr),Y        ; 8A56
    CMP #$E6                    ; 8A58
    BCS B14D_8A5F               ; 8A5A
    JMP B14D_8A74               ; 8A5C
B14D_8A5F:
    CMP #$F0                    ; 8A5F
    BCC B14D_8A70               ; 8A61
    AND #$0F                    ; 8A63
    CMP #$0B                    ; 8A65
    BCC B14D_8A6C               ; 8A67
    JMP RunStreamControl        ; 8A69
B14D_8A6C:
    LDA (SndStreamPtr),Y        ; 8A6C
    BNE B14D_8A74               ; 8A6E
B14D_8A70:
    CPX #$05                    ; 8A70
    BEQ B14D_8A74               ; 8A72
B14D_8A74:
    AND #$F0                    ; 8A74
    CMP #$00                    ; 8A76
    BNE B14D_8AED               ; 8A78
    LDA (SndStreamPtr),Y        ; 8A7A
    AND #$0F                    ; 8A7C
    BNE B14D_8A83               ; 8A7E
    JMP B14D_8AED               ; 8A80
B14D_8A83:
    STA SndChanTempo,X          ; 8A83
    LDA SndChanFlags,X          ; 8A86
    AND #$F9                    ; 8A89
    STA SndChanFlags,X          ; 8A8B
    INY                         ; 8A8E
    LDA (SndStreamPtr),Y        ; 8A8F
    CPX #$02                    ; 8A91
    BEQ B14D_8ADB               ; 8A93
    CPX #$05                    ; 8A95
    BNE B14D_8AA1               ; 8A97
    LDA #$30                    ; 8A99
    STA SndChanDuty,X           ; 8A9B
    JMP B14D_8AE5               ; 8A9E
B14D_8AA1:
    STA SndChanDuty,X           ; 8AA1
    INY                         ; 8AA4
    LDA (SndStreamPtr),Y        ; 8AA5
    CMP #$88                    ; 8AA7
    BEQ B14D_8ACE               ; 8AA9
    LDA SndChanFlags,X          ; 8AAB
    ORA #$80                    ; 8AAE
    STA SndChanFlags,X          ; 8AB0
    LDA (SndStreamPtr),Y        ; 8AB3
B14D_8AB5:
    CPX #$04                    ; 8AB5
    BNE B14D_8ABC               ; 8AB7
    STA SndSweepCh4             ; 8AB9
B14D_8ABC:
    JSR GetChannelRegOffset     ; 8ABC
    BCS B14D_8AC7               ; 8ABF
    STA SQ1_SWEEP,X             ; 8AC1
    JSR ApuWriteDelay           ; 8AC4
B14D_8AC7:
    LDX SndCurChannel           ; 8AC7
    INY                         ; 8ACA
B14D_8ACB:
    JMP ParseCommandsFormat1    ; 8ACB
B14D_8ACE:
    LDA SndChanFlags,X          ; 8ACE
    AND #$7F                    ; 8AD1
    STA SndChanFlags,X          ; 8AD3
    LDA #$7F                    ; 8AD6
    JMP B14D_8AB5               ; 8AD8
B14D_8ADB:
    STA TRI_LINEAR              ; 8ADB
    JSR ApuWriteDelay           ; 8ADE
    INY                         ; 8AE1
    JMP ParseCommandsFormat1    ; 8AE2
B14D_8AE5:
    CMP #$00                    ; 8AE5
    BNE B14D_8ACB               ; 8AE7
    INY                         ; 8AE9
    JMP ParseCommandsFormat1    ; 8AEA
B14D_8AED:
    CPX #$05                    ; 8AED
    BNE B14D_8AF8               ; 8AEF
    LDA (SndStreamPtr),Y        ; 8AF1
    CMP #$10                    ; 8AF3
    BNE B14D_8AF8               ; 8AF5
    INY                         ; 8AF7
B14D_8AF8:
    LDA SndChanTempo,X          ; 8AF8
    STA SndNoteTimer,X          ; 8AFB
    LDA (SndStreamPtr),Y        ; 8AFE
    CPX #$02                    ; 8B00
    BEQ B14D_8B27               ; 8B02
    LSR A                       ; 8B04
    LSR A                       ; 8B05
    LSR A                       ; 8B06
    LSR A                       ; 8B07
    STA SndNoteLevel,X          ; 8B08
    CPX #$05                    ; 8B0B
    BEQ B14D_8B19               ; 8B0D
    LDA SndChanDuty,X           ; 8B0F
    AND #$10                    ; 8B12
    BEQ B14D_8B43               ; 8B14
    LDA SndNoteLevel,X          ; 8B16
B14D_8B19:
    ORA SndChanDuty,X           ; 8B19
B14D_8B1C:
    JSR GetChannelRegOffset     ; 8B1C
    BCS B14D_8B27               ; 8B1F
    STA SQ1_VOL,X               ; 8B21
    JSR ApuWriteDelay           ; 8B24
B14D_8B27:
    LDX SndCurChannel           ; 8B27
    LDA (SndStreamPtr),Y        ; 8B2A
    AND #$0F                    ; 8B2C
    CPX #$05                    ; 8B2E
    BEQ B14D_8B3B               ; 8B30
    STA SndPeriod+1             ; 8B32
    LDA (SndStreamPtr),Y        ; 8B34
    BEQ B14D_8B3B               ; 8B36
    INY                         ; 8B38
    LDA (SndStreamPtr),Y        ; 8B39
B14D_8B3B:
    STA SndPeriod               ; 8B3B
    JSR WriteChannelPeriod      ; 8B3D
    JMP SetTrackPointerAfterY   ; 8B40
B14D_8B43:
    LDA SndChanDuty,X           ; 8B43
    JMP B14D_8B1C               ; 8B46
StartTriangleNote:
; sound driver: triangle linear counter from the channel setting and the command's low nibble (same code as StartTriangleNote in other games)
    LDA (SndStreamPtr),Y        ; 8B49
    AND #$0F                    ; 8B4B
    TAX                         ; 8B4D
    INX                         ; 8B4E
    LDA #$00                    ; 8B4F
    STA SndTriangleTick         ; 8B51
    LDA SndNoteLevel+2          ; 8B54
    STA SndPtr                  ; 8B57
    BEQ B14D_8B72               ; 8B59
    CMP #$80                    ; 8B5B
    BCS B14D_8B89               ; 8B5D
    INC SndPtr                  ; 8B5F
    LDA SndPtr                  ; 8B61
B14D_8B63:
    DEX                         ; 8B63
    BEQ B14D_8B6E               ; 8B64
    CLC                         ; 8B66
    ADC SndPtr                  ; 8B67
    BCS B14D_8B72               ; 8B69
    JMP B14D_8B63               ; 8B6B
B14D_8B6E:
    CMP #$80                    ; 8B6E
    BCC B14D_8B74               ; 8B70
B14D_8B72:
    LDA #$90                    ; 8B72
B14D_8B74:
    STA TRI_LINEAR              ; 8B74
    JSR ApuWriteDelay           ; 8B77
    STA SndTriLinear            ; 8B7A
    LDX SndCurChannel           ; 8B7D
    LDA SndChanMode,X           ; 8B80
    BPL B14D_8B86               ; 8B83
    RTS                         ; 8B85
B14D_8B86:
    JMP SetNotePeriod           ; 8B86
B14D_8B89:
    SEC                         ; 8B89
    SBC #$80                    ; 8B8A
    JMP B14D_8B74               ; 8B8C
B14D_8B8F:
    LDA #$01                    ; 8B8F
    STA SndVolEnvDelay,X        ; 8B91
    LDA SndNoteLevel,X          ; 8B94
    JSR SetChannelVolume        ; 8B97
    LDA SndVolEnvelope,X        ; 8B9A
    AND #$0F                    ; 8B9D
    STA SndVolEnvStep,X         ; 8B9F
    LDA SndChanFlags,X          ; 8BA2
    AND #$BB                    ; 8BA5
    ORA #$02                    ; 8BA7
    STA SndChanFlags,X          ; 8BA9
    LDA SndChanMode,X           ; 8BAC
    AND #$DF                    ; 8BAF
    STA SndChanMode,X           ; 8BB1
    JMP SetNotePeriod           ; 8BB4
SetAltDutyFlagFromBit0:
; sound driver: bit 5 of the channel flags = bit 0 of the channel's envelope byte (same code as SetAltDutyFlagFromBit0 in other games)
    LDA SndChanMode,X           ; 8BB7
    AND #$DF                    ; 8BBA
    STA SndChanMode,X           ; 8BBC
    LDA SndAltDuty,X            ; 8BBF
    LSR A                       ; 8BC2
    BCC B14D_8BCD               ; 8BC3
    LDA SndChanMode,X           ; 8BC5
    ORA #$20                    ; 8BC8
    STA SndChanMode,X           ; 8BCA
B14D_8BCD:
    RTS                         ; 8BCD
B14D_8BCE:
    AND #$7F                    ; 8BCE
    STA SndScratch              ; 8BD0
    TXA                         ; 8BD2
    SEC                         ; 8BD3
    SBC SndScratch              ; 8BD4
    BCS B14D_8C40               ; 8BD6
    SEC                         ; 8BD8
    SBC #$E8                    ; 8BD9
    TAX                         ; 8BDB
    LDA B14D_92A7,X             ; 8BDC
    STA SndPeriod               ; 8BDF
    INX                         ; 8BE1
    LDA B14D_92A7,X             ; 8BE2
    STA SndPeriod+1             ; 8BE5
    JMP B14D_8C4C               ; 8BE7
StartNote:
; sound driver: note command: length, envelope restart, period from the note table, WriteChannelPeriod (same code as StartNote in other games)
    JSR SetNoteLengthFromCommand; 8BEA
    CPX #$02                    ; 8BED
    BNE B14D_8BF4               ; 8BEF
    JMP StartTriangleNote       ; 8BF1
B14D_8BF4:
    JSR SetAltDutyFlagFromBit0  ; 8BF4
    LDA SndVolEnvelope,X        ; 8BF7
    BMI B14D_8B8F               ; 8BFA
    LDA #$00                    ; 8BFC
    STA SndVolumeDrop,X         ; 8BFE
    STA SndVolEnvStep,X         ; 8C01
    STA SndVolEnvLoopStep,X     ; 8C04
    STA SndVolEnvLoopCount,X    ; 8C07
    STA SndVolEnvDelay,X        ; 8C0A
    INC SndVolEnvDelay,X        ; 8C0D
    STY SndScratch              ; 8C10
    JSR StepVolumeEnvelope      ; 8C12
    LDY SndScratch              ; 8C15
    LDA SndChanFlags,X          ; 8C17
    AND #$B9                    ; 8C1A
    STA SndChanFlags,X          ; 8C1C
    LDA SndChanMode,X           ; 8C1F
    AND #$DF                    ; 8C22
    STA SndChanMode,X           ; 8C24
SetNotePeriod:
; sound driver: period from the note table (high nibble of the command, transposed, octave shift) to the channel and the APU (same code as SetNotePeriod in other games)
    LDA (SndStreamPtr),Y        ; 8C27
    AND #$F0                    ; 8C29
    LSR A                       ; 8C2B
    LSR A                       ; 8C2C
    LSR A                       ; 8C2D
    TAX                         ; 8C2E
    TYA                         ; 8C2F
    PHA                         ; 8C30
    LDY SndCurChannel           ; 8C31
    LDA SndTranspose,Y          ; 8C34
    BEQ B14D_8C41               ; 8C37
    BMI B14D_8BCE               ; 8C39
    TXA                         ; 8C3B
    CLC                         ; 8C3C
    ADC SndTranspose,Y          ; 8C3D
B14D_8C40:
    TAX                         ; 8C40
B14D_8C41:
    LDA B14D_92BF,X             ; 8C41
    STA SndPeriod               ; 8C44
    INX                         ; 8C46
    LDA B14D_92BF,X             ; 8C47
    STA SndPeriod+1             ; 8C4A
B14D_8C4C:
    PLA                         ; 8C4C
    TAY                         ; 8C4D
    LDX SndCurChannel           ; 8C4E
    LDA SndOctave,X             ; 8C51
    TAX                         ; 8C54
B14D_8C55:
    CPX #$05                    ; 8C55
    BEQ B14D_8C60               ; 8C57
    LSR SndPeriod+1             ; 8C59
    ROR SndPeriod               ; 8C5B
    INX                         ; 8C5D
    BNE B14D_8C55               ; 8C5E
B14D_8C60:
    LDX SndCurChannel           ; 8C60
    LDA SndPeriod               ; 8C63
    STA SndNotePeriodLo,X       ; 8C65
    LDA SndPeriod+1             ; 8C68
    STA SndNotePeriodHi,X       ; 8C6A
    CPX #$02                    ; 8C6D
    BEQ B14D_8C8C               ; 8C6F
    LDA SndEchoMode,X           ; 8C71
    BMI B14D_8C79               ; 8C74
    JSR StorePeriodHistory      ; 8C76
B14D_8C79:
    LDA SndChanMode,X           ; 8C79
    AND #$10                    ; 8C7C
    BEQ B14D_8C8C               ; 8C7E
    LDA SndPitchEnvDelaySet,X   ; 8C80
    BNE B14D_8C8C               ; 8C83
    TYA                         ; 8C85
    PHA                         ; 8C86
    JSR UpdatePitchEnvelope     ; 8C87
    PLA                         ; 8C8A
    TAY                         ; 8C8B
B14D_8C8C:
    JSR WriteChannelPeriod      ; 8C8C
    JMP SetTrackPointerAfterY   ; 8C8F
WriteChannelPeriod:
; sound driver: the channel's period to its APU timer registers, the high byte only when it changed (same code as WriteChannelPeriod in other games)
    CPX #$05                    ; 8C92
    BEQ WriteChannelPeriodRegs  ; 8C94
    JSR ApplyPeriodOffset       ; 8C96
    CPX #$02                    ; 8C99
    BEQ WriteChannelPeriodRegs  ; 8C9B
    LDA SndChanMode,X           ; 8C9D
    AND #$10                    ; 8CA0
    BEQ B14D_8CAC               ; 8CA2
    LDA SndPitchEnvDelay,X      ; 8CA4
    CMP #$FF                    ; 8CA7
    BNE B14D_8CAC               ; 8CA9
    RTS                         ; 8CAB
B14D_8CAC:
    LDA SndPeriod+1             ; 8CAC
    CMP SndPeriodHiLast,X       ; 8CAE
    BNE B14D_8CC5               ; 8CB1
    LDA SndChanFlags,X          ; 8CB3
    AND #$81                    ; 8CB6
    CMP #$81                    ; 8CB8
    BEQ WriteChannelPeriodRegs  ; 8CBA
    LDA SndChanDuty,X           ; 8CBC
    AND #$10                    ; 8CBF
    BNE B14D_8CD5               ; 8CC1
WriteChannelPeriodRegs:
; sound driver: the second half of WriteChannelPeriod without the offset and the unchanged-high-byte test; also called with a period from the period history
    LDA SndPeriod+1             ; 8CC3
B14D_8CC5:
    STA SndPeriodHiLast,X       ; 8CC5
    ORA #$08                    ; 8CC8
    JSR GetChannelRegOffset     ; 8CCA
    BCS B14D_8CD5               ; 8CCD
    STA SQ1_HI,X                ; 8CCF
    JSR ApuWriteDelay           ; 8CD2
B14D_8CD5:
    LDA SndPeriod               ; 8CD5
    LDX SndCurChannel           ; 8CD7
    CPX #$02                    ; 8CDA
    BCS B14D_8CE1               ; 8CDC
    STA SndPeriodLoLast,X       ; 8CDE
B14D_8CE1:
    JSR GetChannelRegOffset     ; 8CE1
    BCS B14D_8CEC               ; 8CE4
    STA SQ1_LO,X                ; 8CE6
    JSR ApuWriteDelay           ; 8CE9
B14D_8CEC:
    LDX SndCurChannel           ; 8CEC
    RTS                         ; 8CEF
StorePeriodHistory:
; sound driver: the period into the channel's 4-entry history ring (same code as StorePeriodHistory in other games)
    STY SndPtr                  ; 8CF0
    LDA SndPeriodHistIndex,X    ; 8CF2
    CPX #$01                    ; 8CF5
    BNE B14D_8CFB               ; 8CF7
    ORA #$04                    ; 8CF9
B14D_8CFB:
    TAY                         ; 8CFB
    LDA SndPeriod+1             ; 8CFC
    STA SndPeriodHistHi,Y       ; 8CFE
    LDA SndPeriod               ; 8D01
    STA SndPeriodHistLo,Y       ; 8D03
    LDA SndEchoMode,X           ; 8D06
    AND #$40                    ; 8D09
    BEQ B14D_8D28               ; 8D0B
    LDA SndEchoMode,X           ; 8D0D
    AND #$BF                    ; 8D10
    STA SndEchoMode,X           ; 8D12
    LDA #$03                    ; 8D15
    STA SndScratch              ; 8D17
B14D_8D19:
    INY                         ; 8D19
    LDA SndPeriod+1             ; 8D1A
    STA SndPeriodHistHi,Y       ; 8D1C
    LDA SndPeriod               ; 8D1F
    STA SndPeriodHistLo,Y       ; 8D21
    DEC SndScratch              ; 8D24
    BNE B14D_8D19               ; 8D26
B14D_8D28:
    LDY SndPtr                  ; 8D28
    INC SndPeriodHistIndex,X    ; 8D2A
    LDA SndPeriodHistIndex,X    ; 8D2D
    AND #$03                    ; 8D30
    STA SndPeriodHistIndex,X    ; 8D32
    RTS                         ; 8D35
ApplyPeriodOffset:
; sound driver: adds the channel's signed pitch offset to the period (same code as ApplyPeriodOffset in other games)
    LDA SndPeriodOffset,X       ; 8D36
    STA SndPtr                  ; 8D39
    BEQ B14D_8D4E               ; 8D3B
    BPL B14D_8D4F               ; 8D3D
    AND #$7F                    ; 8D3F
    STA SndPtr                  ; 8D41
    LDA SndPeriod               ; 8D43
    CLC                         ; 8D45
    ADC SndPtr                  ; 8D46
    STA SndPeriod               ; 8D48
    BCC B14D_8D4E               ; 8D4A
    INC SndPeriod+1             ; 8D4C
B14D_8D4E:
    RTS                         ; 8D4E
B14D_8D4F:
    LDA SndPeriod               ; 8D4F
    SEC                         ; 8D51
    SBC SndPtr                  ; 8D52
    STA SndPeriod               ; 8D54
    BCS B14D_8D5A               ; 8D56
    DEC SndPeriod+1             ; 8D58
B14D_8D5A:
    RTS                         ; 8D5A
B14D_8D5B:
    JSR SetTrackPointerAfterY   ; 8D5B
    DEY                         ; 8D5E
    JMP PlayDrumNote            ; 8D5F
SetNoteLengthFromCommand:
; low nibble of the current command byte times the channel's base length -> note timer
    LDA (SndStreamPtr),Y        ; 8D62
    AND #$0F                    ; 8D64
SetNoteLength:
; sound driver: note length = the channel's base length times A, plus the release point for the squares (same code as SetNoteLength in other games)
    STA SndPtr                  ; 8D66
    BEQ B14D_8D77               ; 8D68
    LDA SndChanTempo,X          ; 8D6A
B14D_8D6D:
    CLC                         ; 8D6D
    ADC SndChanTempo,X          ; 8D6E
    DEC SndPtr                  ; 8D71
    BNE B14D_8D6D               ; 8D73
    BEQ B14D_8D7A               ; 8D75
B14D_8D77:
    LDA SndChanTempo,X          ; 8D77
B14D_8D7A:
    STA SndNoteTimer,X          ; 8D7A
    CPX #$02                    ; 8D7D
    BCS B14D_8D9C               ; 8D7F
    LDA SndChanMode,X           ; 8D81
    AND #$10                    ; 8D84
    BEQ B14D_8D9C               ; 8D86
    LDA SndPitchEnvDelaySet,X   ; 8D88
    STA SndPitchEnvDelay,X      ; 8D8B
    INC SndPitchEnvDelay,X      ; 8D8E
    LDA #$00                    ; 8D91
    STA SndPitchEnvStep,X       ; 8D93
    STA SndPitchEnvLoopCount,X  ; 8D96
    STA SndPitchEnvLoopStep,X   ; 8D99
B14D_8D9C:
    CPX #$02                    ; 8D9C
    BEQ B14D_8DB2               ; 8D9E
    CPX #$03                    ; 8DA0
    BEQ B14D_8D5B               ; 8DA2
    LDA SndReleaseFraction,X    ; 8DA4
    JSR ScaleNoteLength         ; 8DA7
    STA SndReleaseTime,X        ; 8DAA
    LDA #$01                    ; 8DAD
    STA SndFadeTimer,X          ; 8DAF
B14D_8DB2:
    RTS                         ; 8DB2
ScaleNoteLength:
; A & $0F times the note timer, divided by 16
    AND #$0F                    ; 8DB3
    STA SndPtr                  ; 8DB5
    LDA #$00                    ; 8DB7
    STA SndScratch              ; 8DB9
    STA SndScratch+1            ; 8DBB
B14D_8DBD:
    DEC SndPtr                  ; 8DBD
    BMI B14D_8DCF               ; 8DBF
    CLC                         ; 8DC1
    LDA SndNoteTimer,X          ; 8DC2
    ADC SndScratch              ; 8DC5
    STA SndScratch              ; 8DC7
    BCC B14D_8DBD               ; 8DC9
    INC SndScratch+1            ; 8DCB
    BNE B14D_8DBD               ; 8DCD
B14D_8DCF:
    ASL A                       ; 8DCF
    ROL SndScratch+1            ; 8DD0
    ASL A                       ; 8DD2
    ROL SndScratch+1            ; 8DD3
    ASL A                       ; 8DD5
    ROL SndScratch+1            ; 8DD6
    ASL A                       ; 8DD8
    ROL SndScratch+1            ; 8DD9
    LDA SndScratch+1            ; 8DDB
    RTS                         ; 8DDD
GetChannelRegOffset:
; X = channel -> APU register offset from a table (0,4,8,C,0,C); always returns with carry clear
    PHA                         ; 8DDE
    CPX #$00                    ; 8DDF
    BEQ B14D_8DEA               ; 8DE1
B14D_8DE3:
    CLC                         ; 8DE3
B14D_8DE4:
    LDA B14D_9285,X             ; 8DE4
    TAX                         ; 8DE7
    PLA                         ; 8DE8
    RTS                         ; 8DE9
B14D_8DEA:
    LDA SndChanSound+4          ; 8DEA
    BEQ B14D_8DE3               ; 8DED
    SEC                         ; 8DEF
    BNE B14D_8DE4               ; 8DF0
B14D_8DF2:
    JSR SetNoteLength           ; 8DF2
    LDA #$00                    ; 8DF5
    CPX #$02                    ; 8DF7
    BNE B14D_8E01               ; 8DF9
    JSR SilenceTriangle         ; 8DFB
    JMP B14D_8E0E               ; 8DFE
B14D_8E01:
    LDA #$30                    ; 8E01
    JSR GetChannelRegOffset     ; 8E03
    BCS B14D_8E0E               ; 8E06
    STA SQ1_VOL,X               ; 8E08
    JSR ApuWriteDelay           ; 8E0B
B14D_8E0E:
    LDX SndCurChannel           ; 8E0E
    LDA SndChanFlags,X          ; 8E11
    ORA #$40                    ; 8E14
    STA SndChanFlags,X          ; 8E16
    JMP SetTrackPointerAfterY   ; 8E19
B14D_8E1C:
; data region $29AE1C-$29AEB0 (code): sound driver code, reached from the jump tables at $928B, $9293, $929F, $8EB1 or from decoded driver code by branches and calls
    STA SndChanTempo,X          ; 8E1C
    INY                         ; 8E1F
    LDA (SndStreamPtr),Y        ; 8E20
    CPX #$02                    ; 8E22
    BEQ B14D_8E7B               ; 8E24
    AND #$F0                    ; 8E26
    STA SndChanDuty,X           ; 8E28
    LDA (SndStreamPtr),Y        ; 8E2B
    AND #$0F                    ; 8E2D
    STA SndNoteLevel,X          ; 8E2F
    INY                         ; 8E32
    LDA (SndStreamPtr),Y        ; 8E33
    AND #$40                    ; 8E35
    BNE B14D_8E3E               ; 8E37
    LDA (SndStreamPtr),Y        ; 8E39
    JMP B14D_8E4A               ; 8E3B
B14D_8E3E:
    LDA SndChanMode,X           ; 8E3E
    ORA #$80                    ; 8E41
    STA SndChanMode,X           ; 8E43
    LDA (SndStreamPtr),Y        ; 8E46
    AND #$BF                    ; 8E48
B14D_8E4A:
    STA SndVolEnvelope,X        ; 8E4A
    BPL B14D_8E53               ; 8E4D
    LDA #$00                    ; 8E4F
    BEQ B14D_8E56               ; 8E51
B14D_8E53:
    LDA SndNoteLevel,X          ; 8E53
B14D_8E56:
    STA SndVolumeLimit,X        ; 8E56
    INY                         ; 8E59
B14D_8E5A:
    LDA (SndStreamPtr),Y        ; 8E5A
    AND #$0F                    ; 8E5C
    STA SndReleaseFraction,X    ; 8E5E
    LDA (SndStreamPtr),Y        ; 8E61
    LSR A                       ; 8E63
    LSR A                       ; 8E64
    LSR A                       ; 8E65
    LSR A                       ; 8E66
    STA SndFadeRate,X           ; 8E67
    LDA SndFadeRate,X           ; 8E6A
    BNE B14D_8E74               ; 8E6D
    LDA #$01                    ; 8E6F
    STA SndFadeRate,X           ; 8E71
B14D_8E74:
    STA SndFadeTimer,X          ; 8E74
    INY                         ; 8E77
    JMP ParseCommandsFormat0    ; 8E78
B14D_8E7B:
    STA SndNoteLevel+2          ; 8E7B
    INY                         ; 8E7E
    JMP ParseCommandsFormat0    ; 8E7F
B14D_8E82:
    STA SndPtr                  ; 8E82
    LDA SndChanMode,X           ; 8E84
    AND #$7F                    ; 8E87
    STA SndChanMode,X           ; 8E89
    LDA SndPtr                  ; 8E8C
    CMP #$06                    ; 8E8E
    BCS B14D_8E99               ; 8E90
    STA SndOctave,X             ; 8E92
    INY                         ; 8E95
    JMP ParseCommandsFormat0    ; 8E96
B14D_8E99:
    AND #$0F                    ; 8E99
    SEC                         ; 8E9B
    SBC #$06                    ; 8E9C
    ASL A                       ; 8E9E
    TAX                         ; 8E9F
    LDA B14D_8EB1,X             ; 8EA0
    STA SndPtr                  ; 8EA3
    INX                         ; 8EA5
    LDA B14D_8EB1,X             ; 8EA6
    STA SndPtr+1                ; 8EA9
    LDX SndCurChannel           ; 8EAB
    JMP (SndPtr)                ; 8EAE
B14D_8EB1:
; data region $29AEB1-$29AEC4 (table): jump table of commands $E6-$EF, 10 words, read at $8EA0 with (low nibble - 6) * 2
    .addr B14D_8EC5             ; 8EB1
    .addr B14D_8EDC             ; 8EB3
    .addr B14D_8EEE             ; 8EB5
    .addr B14D_8EF2             ; 8EB7
    .addr B14D_8F24             ; 8EB9
    .addr B14D_8F37             ; 8EBB
    .addr B14D_8F87             ; 8EBD
    .addr B14D_8FB7             ; 8EBF
    .addr B14D_8FC4             ; 8EC1
    .addr B14D_8FB7             ; 8EC3
B14D_8EC5:
; data region $29AEC5-$29AFD2 (code): sound driver code, reached from the jump tables at $928B, $9293, $929F, $8EB1 or from decoded driver code by branches and calls
    INY                         ; 8EC5
    LDA (SndStreamPtr),Y        ; 8EC6
    STA SndChanTempo,X          ; 8EC8
    LDA SndChanMode,X           ; 8ECB
    BPL B14D_8ED8               ; 8ECE
    LDA SndChanTempo,X          ; 8ED0
    AND #$0F                    ; 8ED3
    STA SndChanTempo,X          ; 8ED5
B14D_8ED8:
    INY                         ; 8ED8
    JMP ParseCommandsFormat0    ; 8ED9
B14D_8EDC:
    INY                         ; 8EDC
    LDA (SndStreamPtr),Y        ; 8EDD
    STA SndVolEnvelope,X        ; 8EDF
    LDA SndChanMode,X           ; 8EE2
    AND #$7F                    ; 8EE5
    STA SndChanMode,X           ; 8EE7
    INY                         ; 8EEA
    JMP ParseCommandsFormat0    ; 8EEB
B14D_8EEE:
    INY                         ; 8EEE
    JMP B14D_8E5A               ; 8EEF
B14D_8EF2:
    INY                         ; 8EF2
    LDA (SndStreamPtr),Y        ; 8EF3
    BEQ B14D_8F0C               ; 8EF5
    AND #$0F                    ; 8EF7
    BEQ B14D_8F1C               ; 8EF9
    LDA (SndStreamPtr),Y        ; 8EFB
    STA SndAltDuty,X            ; 8EFD
    LDA SndChanMode,X           ; 8F00
    ORA #$20                    ; 8F03
    STA SndChanMode,X           ; 8F05
B14D_8F08:
    INY                         ; 8F08
    JMP ParseCommandsFormat0    ; 8F09
B14D_8F0C:
    LDA SndChanMode,X           ; 8F0C
    AND #$DF                    ; 8F0F
    STA SndChanMode,X           ; 8F11
    LDA #$00                    ; 8F14
    STA SndAltDuty,X            ; 8F16
    JMP B14D_8F08               ; 8F19
B14D_8F1C:
    LDA (SndStreamPtr),Y        ; 8F1C
    STA SndChanDuty,X           ; 8F1E
    JMP B14D_8F08               ; 8F21
B14D_8F24:
    INY                         ; 8F24
    LDA (SndStreamPtr),Y        ; 8F25
    BMI B14D_8F31               ; 8F27
    ASL A                       ; 8F29
B14D_8F2A:
    STA SndTranspose,X          ; 8F2A
    INY                         ; 8F2D
    JMP ParseCommandsFormat0    ; 8F2E
B14D_8F31:
    ASL A                       ; 8F31
    ORA #$80                    ; 8F32
    JMP B14D_8F2A               ; 8F34
B14D_8F37:
    INY                         ; 8F37
    LDA (SndStreamPtr),Y        ; 8F38
    BEQ B14D_8F7B               ; 8F3A
    SEC                         ; 8F3C
    SBC #$50                    ; 8F3D
    STA SndPitchEnvelope,X      ; 8F3F
    LDA SndChanMode,X           ; 8F42
    ORA #$10                    ; 8F45
    STA SndChanMode,X           ; 8F47
    INY                         ; 8F4A
    LDA (SndStreamPtr),Y        ; 8F4B
    AND #$F0                    ; 8F4D
    LSR A                       ; 8F4F
    LSR A                       ; 8F50
    LSR A                       ; 8F51
    LSR A                       ; 8F52
    CMP #$00                    ; 8F53
    BEQ B14D_8F6D               ; 8F55
    STA SndPtr                  ; 8F57
    DEC SndPtr                  ; 8F59
    BEQ B14D_8F6A               ; 8F5B
    LDA SndChanTempo,X          ; 8F5D
    CLC                         ; 8F60
B14D_8F61:
    ADC SndChanTempo,X          ; 8F61
    DEC SndPtr                  ; 8F64
    BNE B14D_8F61               ; 8F66
    BEQ B14D_8F6D               ; 8F68
B14D_8F6A:
    LDA SndChanTempo,X          ; 8F6A
B14D_8F6D:
    STA SndPitchEnvDelaySet,X   ; 8F6D
    LDA (SndStreamPtr),Y        ; 8F70
    AND #$0F                    ; 8F72
    STA SndPitchEnvScale,X      ; 8F74
    INY                         ; 8F77
    JMP ParseCommandsFormat0    ; 8F78
B14D_8F7B:
    LDA SndChanMode,X           ; 8F7B
    AND #$EF                    ; 8F7E
    STA SndChanMode,X           ; 8F80
    INY                         ; 8F83
    JMP ParseCommandsFormat0    ; 8F84
B14D_8F87:
    INY                         ; 8F87
    LDA SndChanMode,X           ; 8F88
    BPL B14D_8F95               ; 8F8B
    LDA (SndStreamPtr),Y        ; 8F8D
    AND #$0F                    ; 8F8F
    BEQ B14D_8FB0               ; 8F91
    BNE B14D_8F99               ; 8F93
B14D_8F95:
    LDA (SndStreamPtr),Y        ; 8F95
    BEQ B14D_8FB0               ; 8F97
B14D_8F99:
    CMP #$04                    ; 8F99
    BCC B14D_8FA2               ; 8F9B
    SEC                         ; 8F9D
    SBC #$03                    ; 8F9E
    ORA #$10                    ; 8FA0
B14D_8FA2:
    ORA #$40                    ; 8FA2
    STA SndEchoMode,X           ; 8FA4
    LDA #$00                    ; 8FA7
    STA SndPeriodHistIndex,X    ; 8FA9
B14D_8FAC:
    INY                         ; 8FAC
    JMP ParseCommandsFormat0    ; 8FAD
B14D_8FB0:
    LDA #$80                    ; 8FB0
    STA SndEchoMode,X           ; 8FB2
    BNE B14D_8FAC               ; 8FB5
B14D_8FB7:
    INY                         ; 8FB7
    LDA (SndStreamPtr),Y        ; 8FB8
    STA SndPeriodOffset,X       ; 8FBA
    LDA SndChanFlags,X          ; 8FBD
    INY                         ; 8FC0
    JMP ParseCommandsFormat0    ; 8FC1
B14D_8FC4:
    INY                         ; 8FC4
    LDA (SndStreamPtr),Y        ; 8FC5
    STA SndFrameDivider         ; 8FC7
    LDA #$00                    ; 8FCA
    STA SndFrameDivCount        ; 8FCC
    INY                         ; 8FCF
    JMP ParseCommandsFormat0    ; 8FD0
B14D_8FD3:
    LDA SndLoopStartLo,X        ; 8FD3
    STA SndStreamLo,X           ; 8FD6
    LDA SndLoopStartHi,X        ; 8FD9
    STA SndStreamHi,X           ; 8FDC
    JMP B14D_9015               ; 8FDF
B14D_8FE2:
    INY                         ; 8FE2
    LDA (SndStreamPtr),Y        ; 8FE3
    CMP #$FF                    ; 8FE5
    BNE B14D_900B               ; 8FE7
    INY                         ; 8FE9
    LDA (SndStreamPtr),Y        ; 8FEA
    STA SndStreamLo,X           ; 8FEC
    STA SndPtr                  ; 8FEF
    INY                         ; 8FF1
    LDA (SndStreamPtr),Y        ; 8FF2
    STA SndStreamHi,X           ; 8FF4
    STA SndStreamPtr+1          ; 8FF7
    LDA SndPtr                  ; 8FF9
    STA SndStreamPtr            ; 8FFB
    LDY #$00                    ; 8FFD
B14D_8FFF:
    LDA SndChanFlags,X          ; 8FFF
    LSR A                       ; 9002
    BCS B14D_9008               ; 9003
    JMP ParseCommandsFormat0    ; 9005
B14D_9008:
    JMP ParseCommandsFormat1    ; 9008
B14D_900B:
    INC SndLoopCount,X          ; 900B
    CMP SndLoopCount,X          ; 900E
    BEQ B14D_9023               ; 9011
    BCS B14D_8FD3               ; 9013
B14D_9015:
    LDY #$00                    ; 9015
    LDA SndStreamLo,X           ; 9017
    STA SndStreamPtr            ; 901A
    LDA SndStreamHi,X           ; 901C
    STA SndStreamPtr+1          ; 901F
    BNE B14D_8FFF               ; 9021
B14D_9023:
    LDA #$00                    ; 9023
    STA SndLoopCount,X          ; 9025
    LDA SndChanFlags,X          ; 9028
    AND #$F7                    ; 902B
    STA SndChanFlags,X          ; 902D
    INY                         ; 9030
    TYA                         ; 9031
    CLC                         ; 9032
    ADC SndStreamPtr            ; 9033
    STA SndStreamPtr            ; 9035
    LDA #$00                    ; 9037
    TAY                         ; 9039
    ADC SndStreamPtr+1          ; 903A
    STA SndStreamPtr+1          ; 903C
    LDA SndChanFlags,X          ; 903E
    LSR A                       ; 9041
    BCS B14D_9047               ; 9042
    JMP ParseCommandsFormat0    ; 9044
B14D_9047:
    LDA SndChanFlags,X          ; 9047
    AND #$FB                    ; 904A
    STA SndChanFlags,X          ; 904C
    JMP ParseCommandsFormat1    ; 904F
RunStreamControl:
; sound driver: stream commands $FB-$FF: loop start/count, call, return, end (same code as RunStreamControl in other games)
    CMP #$0E                    ; 9052
    BEQ B14D_8FE2               ; 9054
    BCC B14D_905B               ; 9056
    JMP EndChannelTrack         ; 9058
B14D_905B:
    CMP #$0D                    ; 905B
    BEQ B14D_9098               ; 905D
    CMP #$0C                    ; 905F
    BEQ B14D_908C               ; 9061
    CMP #$0B                    ; 9063
    BEQ B14D_9072               ; 9065
    LDA (SndStreamPtr),Y        ; 9067
    AND #$0F                    ; 9069
    STA SndVolumeLimit,X        ; 906B
    INY                         ; 906E
    JMP ParseCommandsFormat0    ; 906F
B14D_9072:
    INY                         ; 9072
    TYA                         ; 9073
    CLC                         ; 9074
    ADC SndStreamPtr            ; 9075
    STA SndLoopStartLo,X        ; 9077
    LDA #$00                    ; 907A
    ADC SndStreamPtr+1          ; 907C
    STA SndLoopStartHi,X        ; 907E
    LDA SndChanFlags,X          ; 9081
    ORA #$08                    ; 9084
    STA SndChanFlags,X          ; 9086
    JMP RunSoundStream          ; 9089
B14D_908C:
    INY                         ; 908C
    LDA SndChanFlags,X          ; 908D
    AND #$DF                    ; 9090
    STA SndChanFlags,X          ; 9092
    JMP RunSoundStream          ; 9095
B14D_9098:
    LDA SndChanFlags,X          ; 9098
    AND #$20                    ; 909B
    BEQ B14D_90A2               ; 909D
    JMP B14D_90C0               ; 909F
B14D_90A2:
    JSR ReadTrackJumpPointer    ; 90A2
    INY                         ; 90A5
    TYA                         ; 90A6
    CLC                         ; 90A7
    ADC SndStreamPtr            ; 90A8
    STA SndReturnLo,X           ; 90AA
    LDA #$00                    ; 90AD
    TAY                         ; 90AF
    ADC SndStreamPtr+1          ; 90B0
    STA SndReturnHi,X           ; 90B2
    LDA SndChanFlags,X          ; 90B5
    ORA #$20                    ; 90B8
    STA SndChanFlags,X          ; 90BA
    JMP B14D_9015               ; 90BD
B14D_90C0:
    LDA SndReturnLo,X           ; 90C0
    STA SndStreamPtr            ; 90C3
    LDA SndReturnHi,X           ; 90C5
    STA SndStreamPtr+1          ; 90C8
    LDA SndChanFlags,X          ; 90CA
    AND #$DF                    ; 90CD
    STA SndChanFlags,X          ; 90CF
; data region $29B0D2-$29B0D6 (code): code that decoded code at $90CF (bank 14D) branches, falls or calls into; not decoded by disasm.py
    LDY #$00                    ; 90D2
    JMP RunSoundStream          ; 90D4
EndChannelTrack:
; clear the channel's sound number and jump to its end routine from a table
    LDA SndChanSound,X          ; 90D7
    STA SndScratch              ; 90DA
    LDA #$00                    ; 90DC
    STA SndChanSound,X          ; 90DE
    TXA                         ; 90E1
    ASL A                       ; 90E2
    TAX                         ; 90E3
    LDA B14D_9293,X             ; 90E4
    STA SndPtr                  ; 90E7
    INX                         ; 90E9
    LDA B14D_9293,X             ; 90EA
    STA SndPtr+1                ; 90ED
    LDX SndCurChannel           ; 90EF
    JMP (SndPtr)                ; 90F2
B14D_90F5:
    LDA #$30                    ; 90F5
    JSR GetChannelRegOffset     ; 90F7
    BCS B14D_9102               ; 90FA
    STA SQ1_VOL,X               ; 90FC
    JSR ApuWriteDelay           ; 90FF
B14D_9102:
    LDX SndCurChannel           ; 9102
    RTS                         ; 9105
SilenceTriangle:
; $4015 = $0B, $4008 = 0, $4015 = $0F
    LDA #$0B                    ; 9106
    STA SND_CHN                 ; 9108
    LDA #$00                    ; 910B
    STA TRI_LINEAR              ; 910D
    LDA #$0F                    ; 9110
    STA SND_CHN                 ; 9112
    RTS                         ; 9115
B14D_9116:
    LDX SndCurRegOffset         ; 9116
    LDA #$30                    ; 9119
    STA SQ1_VOL,X               ; 911B
    JSR ApuWriteDelay           ; 911E
    LDA #$7F                    ; 9121
    STA SQ1_SWEEP,X             ; 9123
    JSR ApuWriteDelay           ; 9126
    LDA SndChanFlags+4          ; 9129
    AND #$F9                    ; 912C
    STA SndChanFlags+4          ; 912E
    STX SndStoppedReg           ; 9131
    LDA SndChanSound,X          ; 9134
    BEQ B14D_913F               ; 9137
    LDY SndCurRegOffset         ; 9139
    JSR RestoreMusicChannel     ; 913C
B14D_913F:
    LDX SndCurChannel           ; 913F
    RTS                         ; 9142
B14D_9143:
; data region $29B143-$29B143 (code): bank 14D $9143: first byte (LDA opcode) of the noise channel's end routine (LDA #$30 / STA $400C / JSR $9169 / RTS): entry 3 (word $9143 at $9299) of the per-channel end-routine table $9293, which the end-of-sound code reads at $90E4/$90EA with X = channel * 2 (TXA / ASL A / TAX at $90E1) and enters with JMP ($00F2) at $90F2 when the sound on channel 3 (noise) ends; the read flag in the log is only the discarded read after the RTS at $9142; the rest is noted at $9144
    LDA #$30                    ; 9143
    STA NOISE_VOL               ; 9145
    JSR ApuWriteDelay           ; 9148
    RTS                         ; 914B
SetTrackPointerAfterY:
; channel data pointer = command pointer + Y + 1
    INY                         ; 914C
    TYA                         ; 914D
    CLC                         ; 914E
    ADC SndStreamPtr            ; 914F
    STA SndStreamLo,X           ; 9151
    LDA #$00                    ; 9154
    ADC SndStreamPtr+1          ; 9156
    STA SndStreamHi,X           ; 9158
    RTS                         ; 915B
ReadTrackJumpPointer:
; channel data pointer = the word at command pointer + Y + 1
    INY                         ; 915C
    LDA (SndStreamPtr),Y        ; 915D
    STA SndStreamLo,X           ; 915F
    INY                         ; 9162
    LDA (SndStreamPtr),Y        ; 9163
    STA SndStreamHi,X           ; 9165
    RTS                         ; 9168
ApuWriteDelay:
; ten NOPs; called after APU register writes
    NOP                         ; 9169
    NOP                         ; 916A
    NOP                         ; 916B
    NOP                         ; 916C
    NOP                         ; 916D
    NOP                         ; 916E
    NOP                         ; 916F
    NOP                         ; 9170
    NOP                         ; 9171
    NOP                         ; 9172
    RTS                         ; 9173
UpdateSound:
; sound driver entry, called from the NMI: UpdatePowerControls; sound request byte ($FF none, $FE stop all, else PlayRequestedSound); UpdateSoundChannels
    JSR UpdatePowerControls     ; 9174
    LDA SndRequest              ; 9177
    CMP #$FF                    ; 917A
    BEQ B14D_918A               ; 917C
    CMP #$FE                    ; 917E
    BEQ B14D_918E               ; 9180
    JSR PlayRequestedSound      ; 9182
    LDA #$FF                    ; 9185
    STA SndRequest              ; 9187
B14D_918A:
    JSR UpdateSoundChannels     ; 918A
    RTS                         ; 918D
B14D_918E:
    LDA #$00                    ; 918E
    STA SndChanSound            ; 9190
    STA SndChanSound+1          ; 9193
    STA SndChanSound+2          ; 9196
    STA SndChanSound+3          ; 9199
    STA SndChanSound+4          ; 919C
    STA SndChanSound+5          ; 919F
    JSR SilenceApu              ; 91A2
    JSR UpdateSoundChannels     ; 91A5
    LDA #$FF                    ; 91A8
    STA SndRequest              ; 91AA
    RTS                         ; 91AD
PlayRequestedSound:
; sound number from a table indexed by the request byte, then PlaySound
    LDY SndRequest              ; 91AE
    LDA B14D_955A,Y             ; 91B1
    JSR PlaySound               ; 91B4
    RTS                         ; 91B7
PlayDrumSound:
; drum sound below $37 for the noise-channel note (PlayDrumNote): saved, SelectSoundStubY with $3D (result unused), then the sound is started like any other sound
    STA SndPeriodHistHi+2       ; 91B8
    LDA #$3D                    ; 91BB
    JSR SelectSoundStubY        ; 91BD
    LDA SndPeriodHistHi+2       ; 91C0
    JSR PlaySound               ; 91C3
    TAY                         ; 91C6
    LDA #$07                    ; 91C7
    RTS                         ; 91C9
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7 (same code as SelectSoundStubY in other games)
    LDY #$31                    ; 91CA
    CMP #$32                    ; 91CC
    BEQ B14D_91D6               ; 91CE
    CMP #$36                    ; 91D0
    BEQ B14D_91D6               ; 91D2
    LDY #$3D                    ; 91D4
B14D_91D6:
    LDA #$07                    ; 91D6
    RTS                         ; 91D8
UpdatePowerControls:
; CheckPowerSwitch, UpdateAutoPowerOff (called first by UpdateSound)
    JSR CheckPowerSwitch        ; 91D9
    JSR UpdateAutoPowerOff      ; 91DC
    RTS                         ; 91DF
CheckPowerSwitch:
; when $412C bit 7 changes: a short press (counter $0FF1 < $0FF4) jumps to ReturnToMenu, a long one writes $04 to $411C and clears the warm-boot signature
    LDA PowerSwitchState        ; 91E0
    EOR VT_412C                 ; 91E3
    AND #$80                    ; 91E6
    BEQ B14D_921E               ; 91E8
    LDA VT_412C                 ; 91EA
    AND #$80                    ; 91ED
    STA PowerSwitchState        ; 91EF
    LDA PowerSwitchState        ; 91F2
    AND #$80                    ; 91F5
    BNE B14D_9218               ; 91F7
    LDA PowerPressTime          ; 91F9
    CMP PowerShortPress         ; 91FC
    BCS B14D_9204               ; 91FF
    JMP ReturnToMenu            ; 9201
B14D_9204:
    LDA #$04                    ; 9204
    STA VT_411C                 ; 9206
    LDA #$00                    ; 9209
    STA WarmBootSignature       ; 920B
    STA WarmBootSignature+1     ; 920E
    STA WarmBootSignature+2     ; 9211
    STA WarmBootSignature+3     ; 9214
    RTS                         ; 9217
B14D_9218:
    LDA #$00                    ; 9218
    STA PowerPressTime          ; 921A
    RTS                         ; 921D
B14D_921E:
    LDA PowerSwitchState        ; 921E
    BEQ B14D_922D               ; 9221
    LDA PowerPressTime          ; 9223
    CMP #$FF                    ; 9226
    BEQ B14D_922D               ; 9228
    INC PowerPressTime          ; 922A
B14D_922D:
    RTS                         ; 922D
UpdateAutoPowerOff:
; idle counter $0FF2/$0FF3: reset while a button is held, else +1; past $0FF6/$0FF7 write $04 to $411C and clear the warm-boot signature
    LDA VT_412C                 ; 922E
    AND #$80                    ; 9231
    BNE B14D_9278               ; 9233
    LDA PadHeld                 ; 9235
    BEQ B14D_9242               ; 9237
    LDA #$00                    ; 9239
    STA IdleTimer               ; 923B
    STA IdleTimer+1             ; 923E
    RTS                         ; 9241
B14D_9242:
    LDA IdleTimer               ; 9242
    CLC                         ; 9245
    ADC #$01                    ; 9246
    STA IdleTimer               ; 9248
    LDA IdleTimer+1             ; 924B
    ADC #$00                    ; 924E
    STA IdleTimer+1             ; 9250
    LDA IdleTimer+1             ; 9253
    CMP IdleLimit+1             ; 9256
    BCC B14D_9278               ; 9259
    BNE B14D_9265               ; 925B
    LDA IdleTimer               ; 925D
    CMP IdleLimit               ; 9260
    BCC B14D_9278               ; 9263
B14D_9265:
    LDA #$04                    ; 9265
    STA VT_411C                 ; 9267
    LDA #$00                    ; 926A
    STA WarmBootSignature       ; 926C
    STA WarmBootSignature+1     ; 926F
    STA WarmBootSignature+2     ; 9272
    STA WarmBootSignature+3     ; 9275
B14D_9278:
    RTS                         ; 9278
B14D_9279:
; data region $29B279-$29B279 (table): bank 14D $9279: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $9279, read by LDA $9279,X at $89E6 in the noise-channel note routine $89CB with X = the high nibble of the stream byte (four LSR at $89CD, TAX at $89E0; nibble $F returns at $89DA and $C at $89DF, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $91B8 at $89F0 starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $9278 sets it too; entries 1-11 are noted at $927A
    .byte $01
; data region $29B27A-$29B284 (table): drum sound numbers for noise-channel notes 0-B, read at $89E6
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B14D_9285:
; data region $29B285-$29B285 (table): APU register offset per channel, 6 entries, read at $8638 with the channel number 0-5
    .byte $00,$04,$08,$0C,$00,$0C
B14D_928B:
; data region $29B28B-$29B292 (table): jump table, 4 words, read at $86BC with $0C65-flags & 6
    .addr StepVolumeEnvelope    ; 928B
    .addr B14D_87B3             ; 928D
    .addr B14D_87C7             ; 928F
    .addr B14D_8818             ; 9291
B14D_9293:
; data region $29B293-$29B29A (table): per-channel end-of-sound jump table, 6 words, read at $90E4 with channel*2
    .addr B14D_90F5             ; 9293
    .addr B14D_90F5             ; 9295
    .addr SilenceTriangle       ; 9297
    .addr B14D_9143             ; 9299
    .addr B14D_9116             ; 929B
    .addr B14D_90F5             ; 929D
B14D_929F:
; data region $29B29F-$29B2A6 (table): command jump table ($C0/$D0/$E0/$F0 commands), 4 words, read at $8982 with (byte & $30) >> 3
    .addr B14D_8DF2             ; 929F
    .addr B14D_8E1C             ; 92A1
    .addr B14D_8E82             ; 92A3
    .addr RunStreamControl      ; 92A5
B14D_92A7:
; data region $29B2A7-$29B2EE (table): note period table: $8BDC reads it at $92A7 (note*2 - transpose + 24) and $8C41 at $92BF (note*2 + transpose 0-24)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B14D_92BF:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B14D_92EF:
; data region $29B2EF-$29B302 (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $958A, $37 entries, CMP #$37 at $8506)
    .byte $00,$05
    .addr B14D_953D             ; 92F1
B14D_92F3:
    .byte $00,$05
    .addr B14D_953D             ; 92F5
B14D_92F7:
    .byte $00,$05
    .addr B14D_9543             ; 92F9
B14D_92FB:
    .byte $00,$05
    .addr B14D_9550             ; 92FD
B14D_92FF:
    .byte $00,$05
    .addr B14D_9550             ; 9301
B14D_9303:
; data region $29B303-$29B364 (table): volume envelope pointer table, 49 words up to the first envelope, read at $870C with the envelope number from a $Dx command
    .addr B14D_9365             ; 9303
    .addr B14D_936B             ; 9305
    .addr B14D_9371             ; 9307
    .addr B14D_9377             ; 9309
    .addr B14D_937D             ; 930B
    .addr B14D_9384             ; 930D
    .addr B14D_938A             ; 930F
    .addr B14D_9390             ; 9311
    .addr B14D_9396             ; 9313
    .addr B14D_939D             ; 9315
    .addr B14D_93A1             ; 9317
    .addr B14D_93A7             ; 9319
    .addr B14D_93AD             ; 931B
    .addr B14D_93B7             ; 931D
    .addr B14D_93BD             ; 931F
    .addr B14D_93C3             ; 9321
    .addr B14D_93C8             ; 9323
    .addr B14D_93CF             ; 9325
    .addr B14D_93D6             ; 9327
    .addr B14D_93DC             ; 9329
    .addr B14D_93E1             ; 932B
    .addr B14D_93E7             ; 932D
    .addr B14D_93EE             ; 932F
    .addr B14D_93F4             ; 9331
    .addr B14D_93FB             ; 9333
    .addr B14D_9401             ; 9335
    .addr B14D_940A             ; 9337
    .addr B14D_940F             ; 9339
    .addr B14D_9416             ; 933B
    .addr B14D_941C             ; 933D
    .addr B14D_9423             ; 933F
    .addr B14D_9429             ; 9341
    .addr B14D_942F             ; 9343
    .addr B14D_9438             ; 9345
    .addr B14D_9440             ; 9347
    .addr B14D_9446             ; 9349
    .addr B14D_944B             ; 934B
    .addr B14D_9451             ; 934D
    .addr B14D_9458             ; 934F
    .addr B14D_945F             ; 9351
    .addr B14D_9465             ; 9353
    .addr B14D_946C             ; 9355
    .addr B14D_947B             ; 9357
    .addr B14D_948A             ; 9359
    .addr B14D_9499             ; 935B
    .addr B14D_94A8             ; 935D
    .addr B14D_94AD             ; 935F
    .addr B14D_94AE             ; 9361
    .addr B14D_94BE             ; 9363
B14D_9365:
; data region $29B365-$29B4CC (table): volume envelopes (each runs to $FF, or to $FE and its repeat count) pointed to by the 49 entries of the table at $9303, read by StepVolumeEnvelope $8707
    .byte $14,$25,$34,$30,$11,$FF
B14D_936B:
    .byte $16,$25,$34,$30,$11,$FF
B14D_9371:
    .byte $15,$16,$15,$14,$13,$FF
B14D_9377:
    .byte $14,$25,$34,$43,$52,$FF
B14D_937D:
    .byte $18,$17,$16,$15,$14,$13,$FF
B14D_9384:
    .byte $14,$25,$36,$35,$34,$FF
B14D_938A:
    .byte $17,$28,$37,$30,$12,$FF
B14D_9390:
    .byte $17,$16,$15,$14,$13,$FF
B14D_9396:
    .byte $14,$15,$16,$15,$14,$13,$FF
B14D_939D:
    .byte $16,$25,$34,$FF
B14D_93A1:
    .byte $16,$15,$34,$43,$52,$FF
B14D_93A7:
    .byte $14,$14,$34,$43,$52,$FF
B14D_93AD:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B14D_93B7:
    .byte $16,$15,$34,$43,$52,$FF
B14D_93BD:
    .byte $1A,$24,$23,$12,$11,$FF
B14D_93C3:
    .byte $19,$25,$34,$43,$FF
B14D_93C8:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B14D_93CF:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B14D_93D6:
    .byte $16,$15,$24,$33,$43,$FF
B14D_93DC:
    .byte $17,$15,$14,$43,$FF
B14D_93E1:
    .byte $1B,$16,$25,$34,$43,$FF
B14D_93E7:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B14D_93EE:
    .byte $19,$16,$25,$34,$43,$FF
B14D_93F4:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B14D_93FB:
    .byte $16,$16,$15,$14,$13,$FF
B14D_9401:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B14D_940A:
    .byte $18,$35,$24,$13,$FF
B14D_940F:
    .byte $17,$16,$35,$34,$33,$12,$FF
B14D_9416:
    .byte $15,$16,$15,$14,$13,$FF
B14D_941C:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B14D_9423:
    .byte $1A,$18,$17,$16,$15,$FF
B14D_9429:
    .byte $18,$16,$25,$34,$43,$FF
B14D_942F:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B14D_9438:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B14D_9440:
    .byte $16,$15,$24,$33,$42,$FF
B14D_9446:
    .byte $14,$25,$34,$43,$FF
B14D_944B:
    .byte $15,$27,$16,$15,$14,$FF
B14D_9451:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B14D_9458:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B14D_945F:
    .byte $14,$16,$15,$14,$13,$FF
B14D_9465:
    .byte $14,$14,$35,$44,$53,$42,$FF
B14D_946C:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B14D_947B:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B14D_948A:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B14D_9499:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B14D_94A8:
    .byte $FB,$10,$17,$FE,$FF
B14D_94AD:
    .byte $FF
B14D_94AE:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B14D_94BE:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B14D_94CD:
; data region $29B4CD-$29B53C (table): DMC sample table, 28 entries of 4 bytes for $4010-$4013, read at $8A36; index = noise note + $0CD6 (3, $0F or $1B), up to $26
    .byte $0F
B14D_94CE:
    .byte $00
B14D_94CF:
    .byte $05
B14D_94D0:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B14D_953D:
; data region $29B53D-$29B559 (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $958A, $37 entries, CMP #$37 at $8506)
    .byte $01,$45,$24,$21,$11,$FF
B14D_9543:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B14D_9550:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B14D_955A:
; data region $29B55A-$29B589 (table): sound request table, 48 bytes up to the pointer table, read at $91B1 with the request number ($05CD)
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B14D_958A:
; data region $29B58A-$29B5F7 (table): sound pointer table, $37 words (CMP #$37 at $8506), read at $8520
    .byte $00,$00
    .addr B14D_92EF             ; 958C
    .addr B14D_92F3             ; 958E
    .addr B14D_92F7             ; 9590
    .addr B14D_92FB             ; 9592
    .addr B14D_92FF             ; 9594
    .addr B14D_9701             ; 9596
    .addr B14D_9723             ; 9598
    .addr B14D_9764             ; 959A
    .addr B14D_970B             ; 959C
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr B14D_95DE             ; 95DA
    .byte $00,$00
B14D_95DE:
    .byte $02,$00
    .addr B14D_95E8             ; 95E0
    .byte $01
    .addr B14D_964E             ; 95E3
    .byte $02
    .addr B14D_96B7             ; 95E6
B14D_95E8:
    .byte $E9,$30,$EA,$02,$D6,$B1,$17,$72,$E3,$70,$50,$40,$20,$01,$01,$E4
; data region $29B5F8-$29B64C (sound): sound data read by the driver for sound $28* (pointer table $958A, $37 entries, CMP #$37 at $8506)
    .byte $B1,$B1,$A1,$C1,$E3,$70,$50,$40,$20,$01,$01,$E4,$B1,$B1,$A1,$C1
    .byte $E3,$90,$70,$50,$40,$21,$21,$90,$70,$50,$40,$21,$C1,$70,$50,$40
    .byte $20,$0B,$E4,$90,$B0,$E3,$00,$20,$40,$20,$00,$E4,$B0,$90,$B0,$E3
    .byte $00,$20,$40,$20,$00,$E4,$B0,$E3,$20,$40,$50,$70,$90,$70,$50,$40
    .byte $20,$40,$50,$70,$90,$70,$50,$40,$21,$01,$E4,$B1,$91,$73,$E3,$23
    .byte $0F,$FE,$FF
    .addr B14D_95E8             ; 964B
; data region $29B64D-$29B64D (unused): $FD byte (the driver's call/return command) at $964D right after the stream command FE FF $95E8 (jump) that ends the stream before it: the driver reloads the stream pointer on FE FF, so the parser never reaches this byte
    .byte $FD
B14D_964E:
; data region $29B64E-$29B6B5 (sound): sound data read by the driver for sound $28* (pointer table $958A, $37 entries, CMP #$37 at $8506)
    .byte $EA,$02,$D6,$B1,$17,$72,$E4,$71,$71,$E3,$00,$20,$41,$E4,$71,$71
    .byte $50,$40,$21,$71,$71,$E3,$00,$20,$41,$E4,$71,$71,$E3,$50,$40,$21
    .byte $21,$51,$20,$50,$90,$50,$51,$21,$E4,$71,$E3,$21,$21,$71,$01,$41
    .byte $71,$E2,$01,$E3,$71,$41,$E4,$91,$E3,$41,$91,$41,$E4,$91,$E3,$41
    .byte $91,$41,$E4,$91,$E3,$21,$51,$21,$E4,$91,$E3,$21,$51,$21,$E4,$71
    .byte $E3,$01,$41,$01,$E4,$71,$B1,$E3,$21,$E4,$B1,$E3,$01,$71,$41,$71
    .byte $01,$71,$41,$71,$FE,$FF
    .addr B14D_964E             ; 96B4
; data region $29B6B6-$29B6B6 (unused): $FD byte (the driver's call/return command) at $96B6 right after the stream command FE FF $964E (jump) that ends the stream before it: the driver reloads the stream pointer on FE FF, so the parser never reaches this byte
    .byte $FD
B14D_96B7:
; data region $29B6B7-$29B6FF (sound): sound data read by the driver for sound $28* (pointer table $958A, $37 entries, CMP #$37 at $8506)
    .byte $EA,$02,$D6,$02,$E3,$01,$C1,$C1,$01,$01,$C1,$C1,$21,$01,$C1,$01
    .byte $C1,$01,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$C1,$C1,$21,$21,$C1,$01
    .byte $C1,$41,$C1,$01,$C1,$41,$C1,$C1,$41,$41,$C1,$C1,$91,$21,$C1,$C1
    .byte $21,$21,$C1,$51,$C1,$01,$C1,$41,$C1,$21,$C1,$C1,$71,$01,$C1,$71
    .byte $C1,$01,$C1,$71,$71,$FE,$FF
    .addr B14D_96B7             ; 96FE
; data region $29B700-$29B700 (unused): $FD byte (the driver's call/return command) at $9700 right after the stream command FE FF $96B7 (jump) that ends the stream before it: the driver reloads the stream pointer on FE FF, so the parser never reaches this byte
    .byte $FD
B14D_9701:
    .byte $00,$04
    .addr B14D_9705             ; 9703
B14D_9705:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B14D_970B:
    .byte $00,$04
    .addr B14D_970F             ; 970D
B14D_970F:
    .byte $08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B14D_9723:
    .byte $00,$04
    .addr B14D_9727             ; 9725
B14D_9727:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B14D_9764:
    .byte $00,$05
    .addr B14D_9768             ; 9766
B14D_9768:
    .incbin "baserom.bin", $29B768, $0898   ; 1% read by CPU
