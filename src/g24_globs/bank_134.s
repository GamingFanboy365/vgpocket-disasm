; Globs -- bank $134, file $268000-$269FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 185, graphics 0, untouched 8007
.segment "BANK_134"

; data region $268000-$268000 (unused): bank 134 $8000: bank number byte $04 (the bank's place in the module, the value Globs stores in Addr8000Bank for this bank, LDA #$04 / STA Addr8000Bank at $C166; MapRom8000 writes it unchanged), like $05 at 135:$8000, $06 at 136:$C000 and $07 at 137:$E000; the frame table starts at $8001 and no instruction operand reads $8000
    .byte $04
B134_8001:
    .addr B134_8061             ; 8001
; data region $268003-$268060 (table): sprite frame pointer table at $8001 of this bank, 48 words up to the first frame record, read by DrawSpriteRecord $F975 callers with the frame number
    .addr B134_8079             ; 8003
    .addr B134_8091             ; 8005
    .addr B134_80A9             ; 8007
    .addr B134_80C1             ; 8009
    .addr B134_80D9             ; 800B
    .addr B134_80F1             ; 800D
    .addr B134_8109             ; 800F
    .addr B134_8121             ; 8011
    .addr B134_8139             ; 8013
    .addr B134_8151             ; 8015
    .addr B134_8169             ; 8017
    .addr B134_8181             ; 8019
    .addr B134_8199             ; 801B
    .addr B134_81B1             ; 801D
    .addr B134_81C9             ; 801F
    .addr B134_81E1             ; 8021
    .addr B134_81F9             ; 8023
    .addr B134_8211             ; 8025
    .addr B134_8229             ; 8027
    .addr B134_8241             ; 8029
    .addr B134_8259             ; 802B
    .addr B134_8271             ; 802D
    .addr B134_8289             ; 802F
    .addr B134_82A1             ; 8031
    .addr B134_82B9             ; 8033
    .addr B134_82D1             ; 8035
    .addr B134_82E9             ; 8037
    .addr B134_8301             ; 8039
    .addr B134_8319             ; 803B
    .addr B134_8331             ; 803D
    .addr B134_8349             ; 803F
    .addr B134_8361             ; 8041
    .addr B134_8379             ; 8043
    .addr B134_8391             ; 8045
    .addr B134_83C5             ; 8047
    .addr B134_83ED             ; 8049
    .addr B134_8411             ; 804B
    .addr B134_844D             ; 804D
    .addr B134_8469             ; 804F
    .addr B134_8485             ; 8051
    .addr B134_84A1             ; 8053
    .addr B134_84BD             ; 8055
    .addr B134_84D9             ; 8057
    .addr B134_84F5             ; 8059
    .addr B134_8511             ; 805B
    .addr B134_852D             ; 805D
    .addr B134_8549             ; 805F
B134_8061:
; data region $268061-$268073 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8061 (frame 0 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8063
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A,$01
    .byte $FC,$FC,$00,$00
B134_8079:
; data region $268079-$26808B (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8079 (frame 1 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 807B
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $26808C-$268090 (sprite): frame 1 (pointer $8079): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$01,$00
B134_8091:
; data region $268091-$2680A3 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8091 (frame 2 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8093
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $2680A4-$2680A8 (sprite): frame 2 (pointer $8091): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$00,$C0
B134_80A9:
; data region $2680A9-$2680BB (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $80A9 (frame 3 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 80AB
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $2680BC-$2680C0 (sprite): frame 3 (pointer $80A9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$01,$C0
B134_80C1:
; data region $2680C1-$2680D3 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $80C1 (frame 4 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 80C3
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A,$01
    .byte $FC,$FC,$02,$00
B134_80D9:
; data region $2680D9-$2680EB (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $80D9 (frame 5 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 80DB
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $2680EC-$2680F0 (sprite): frame 5 (pointer $80D9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$03,$00
B134_80F1:
; data region $2680F1-$268103 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $80F1 (frame 6 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 80F3
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
B134_8101:
    .byte $04
B134_8102:
    .byte $04,$3A
; data region $268104-$268108 (sprite): frame 6 (pointer $80F1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$02,$C0
B134_8109:
; data region $268109-$26811B (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8109 (frame 7 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 810B
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $26811C-$268120 (sprite): frame 7 (pointer $8109): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$03,$C0
B134_8121:
; data region $268121-$268133 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8121 (frame 8 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8123
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A,$01
    .byte $FC,$FC,$04,$00
B134_8139:
; data region $268139-$26814B (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8139 (frame 9 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 813B
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $26814C-$268150 (sprite): frame 9 (pointer $8139): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$05,$00
B134_8151:
; data region $268151-$268163 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8151 (frame 10 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8153
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $268164-$268168 (sprite): frame 10 (pointer $8151): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$04,$C0
B134_8169:
; data region $268169-$26817B (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8169 (frame 11 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 816B
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $26817C-$268180 (sprite): frame 11 (pointer $8169): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$05,$C0
B134_8181:
; data region $268181-$268193 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8181 (frame 12 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8183
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $268194-$268198 (sprite): frame 12 (pointer $8181): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$06,$00
B134_8199:
; data region $268199-$2681AB (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8199 (frame 13 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 819B
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $2681AC-$2681B0 (sprite): frame 13 (pointer $8199): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$07,$00
B134_81B1:
; data region $2681B1-$2681C3 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $81B1 (frame 14 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 81B3
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $2681C4-$2681C8 (sprite): frame 14 (pointer $81B1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$06,$C0
B134_81C9:
; data region $2681C9-$2681DB (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $81C9 (frame 15 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 81CB
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $2681DC-$2681E0 (sprite): frame 15 (pointer $81C9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$07,$C0
B134_81E1:
; data region $2681E1-$2681F3 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $81E1 (frame 16 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 81E3
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $2681F4-$2681F8 (sprite): frame 16 (pointer $81E1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$08,$00
B134_81F9:
; data region $2681F9-$26820B (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $81F9 (frame 17 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 81FB
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $26820C-$268210 (sprite): frame 17 (pointer $81F9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$09,$00
B134_8211:
; data region $268211-$268223 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8211 (frame 18 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8213
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $268224-$268228 (sprite): frame 18 (pointer $8211): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$08,$C0
B134_8229:
; data region $268229-$26823B (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8229 (frame 19 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 822B
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $26823C-$268240 (sprite): frame 19 (pointer $8229): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$09,$C0
B134_8241:
; data region $268241-$268253 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8241 (frame 20 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8243
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $268254-$268258 (sprite): frame 20 (pointer $8241): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0A,$00
B134_8259:
; data region $268259-$26826B (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8259 (frame 21 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 825B
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $26826C-$268270 (sprite): frame 21 (pointer $8259): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0B,$00
B134_8271:
; data region $268271-$268283 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8271 (frame 22 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8273
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $268284-$268288 (sprite): frame 22 (pointer $8271): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0A,$C0
B134_8289:
; data region $268289-$26829B (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8289 (frame 23 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 828B
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $26829C-$2682A0 (sprite): frame 23 (pointer $8289): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0B,$C0
B134_82A1:
; data region $2682A1-$2682B3 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $82A1 (frame 24 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 82A3
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $2682B4-$2682B8 (sprite): frame 24 (pointer $82A1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0C,$00
B134_82B9:
; data region $2682B9-$2682CB (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $82B9 (frame 25 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 82BB
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $2682CC-$2682D0 (sprite): frame 25 (pointer $82B9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0D,$00
B134_82D1:
; data region $2682D1-$2682E3 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $82D1 (frame 26 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 82D3
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $2682E4-$2682E8 (sprite): frame 26 (pointer $82D1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0E,$00
B134_82E9:
; data region $2682E9-$2682FB (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $82E9 (frame 27 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 82EB
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $2682FC-$268300 (sprite): frame 27 (pointer $82E9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$0F,$00
B134_8301:
; data region $268301-$268313 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8301 (frame 28 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8303
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $268314-$268318 (sprite): frame 28 (pointer $8301): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$10,$00
B134_8319:
; data region $268319-$26832B (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8319 (frame 29 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 831B
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $26832C-$268330 (sprite): frame 29 (pointer $8319): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$11,$00
B134_8331:
; data region $268331-$268343 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8331 (frame 30 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8333
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $268344-$268348 (sprite): frame 30 (pointer $8331): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$12,$00
B134_8349:
; data region $268349-$26835B (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8349 (frame 31 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 834B
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $26835C-$268360 (sprite): frame 31 (pointer $8349): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$13,$00
B134_8361:
; data region $268361-$268373 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8361 (frame 32 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8363
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $268374-$268378 (sprite): frame 32 (pointer $8361): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$14,$00
B134_8379:
; data region $268379-$26838B (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8379 (frame 33 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 837B
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$3A
; data region $26838C-$268390 (sprite): frame 33 (pointer $8379): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $01,$FC,$FC,$15,$00
B134_8391:
; data region $268391-$2683A3 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8391 (frame 34 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8393
    .byte $00,$00,$00,$00,$00,$00,$04,$24,$04,$24,$04,$24,$04,$24,$3A,$08
    .byte $FC,$DC,$16,$00,$FC,$E4,$17,$00,$FC,$EC,$18,$00,$FC,$F4,$19,$00
    .byte $FC,$04,$1A,$00,$FC,$0C,$1B,$00,$FC,$14,$19,$00,$FC,$1C,$1C,$00
B134_83C5:
; data region $2683C5-$2683D7 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $83C5 (frame 35 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 83C7
    .byte $00,$00,$00,$00,$00,$00,$04,$14,$04,$14,$04,$14,$04,$14,$3A
; data region $2683D8-$2683EC (sprite): frame 35 (pointer $83C5): sprite count at +$13 and 5 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $05,$FC,$EC,$1D,$00,$FC,$F4,$17,$00,$FC,$FC,$1E,$00,$FC,$04,$1F
    .byte $00,$FC,$0C,$19,$00
B134_83ED:
; data region $2683ED-$2683FF (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $83ED (frame 36 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 83EF
    .byte $00,$00,$00,$00,$00,$00,$04,$10,$04,$10,$04,$10,$04,$10,$3A
; data region $268400-$268410 (sprite): frame 36 (pointer $83ED): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $04,$FC,$F0,$1D,$00,$FC,$F8,$17,$00,$FC,$00,$1F,$00,$FC,$08,$1F
    .byte $00
B134_8411:
; data region $268411-$268423 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8411 (frame 37 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8413
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$3A,$0A
    .byte $F8,$EC,$20,$00,$F8,$F4,$21,$00,$F8,$FC,$22,$00,$F8,$04,$21,$00
    .byte $F8,$0C,$20,$00,$00,$EC,$23,$00,$00,$F4,$24,$00,$00,$FC,$25,$00
    .byte $00,$04,$24,$00,$00,$0C,$23,$00
B134_844D:
; data region $26844D-$26845F (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $844D (frame 38 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 844F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $268460-$268468 (sprite): frame 38 (pointer $844D): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$26,$00,$00,$FC,$27,$00
B134_8469:
; data region $268469-$26847B (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8469 (frame 39 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 846B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A,$02
    .byte $F8,$FC,$28,$00,$00,$FC,$29,$00
B134_8485:
; data region $268485-$268497 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8485 (frame 40 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8487
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A,$02
    .byte $F8,$FC,$2A,$00,$00,$FC,$2B,$00
B134_84A1:
; data region $2684A1-$2684B3 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $84A1 (frame 41 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 84A3
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $2684B4-$2684BC (sprite): frame 41 (pointer $84A1): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$2C,$00,$00,$FC,$2D,$00
B134_84BD:
; data region $2684BD-$2684CF (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $84BD (frame 42 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 84BF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $2684D0-$2684D8 (sprite): frame 42 (pointer $84BD): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$2E,$00,$00,$FC,$2F,$00
B134_84D9:
; data region $2684D9-$2684EB (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $84D9 (frame 43 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 84DB
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $2684EC-$2684F4 (sprite): frame 43 (pointer $84D9): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$30,$00,$00,$FC,$31,$00
B134_84F5:
; data region $2684F5-$268507 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $84F5 (frame 44 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 84F7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $268508-$268510 (sprite): frame 44 (pointer $84F5): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$32,$00,$00,$FC,$33,$00
B134_8511:
; data region $268511-$268523 (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8511 (frame 45 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 8513
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $268524-$26852C (sprite): frame 45 (pointer $8511): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$34,$00,$00,$FC,$35,$00
B134_852D:
; data region $26852D-$26853F (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $852D (frame 46 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 852F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $268540-$268548 (sprite): frame 46 (pointer $852D): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$36,$00,$00,$FC,$37,$00
B134_8549:
; data region $268549-$26855B (unused): header (+0..+$12: CHR word, four palette pointers, hitbox, last byte) of frame record $8549 (frame 47 of the 48-word table at $8001): Globs draws frames only with DrawSpriteAt ($E496) -> DrawSpriteByIndex ($FA8E) -> DrawSpriteRecord ($F975), which starts at the sprite count at +$13; the header readers SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox are called only from DrawObject ($F7EA), which only DrawObjects ($F77A) calls, and nothing calls DrawObjects (no JSR/JMP operand or word for $F77A in banks 134-137)
    .byte $00,$00
    .addr B134_8565             ; 854B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$3A
; data region $26855C-$268564 (sprite): frame 47 (pointer $8549): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$38,$00,$00,$FC,$39,$00
B134_8565:
    .incbin "baserom.bin", $268565, $1A9B   ; 0% read by CPU
