; Bird Craze -- bank $165, file $2CA000-$2CBFFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 1750, graphics 0, untouched 4496
.segment "BANK_165"

; data region $2CA000-$2CA000 (unused): bank number byte: the first byte of each of the module's last banks holds that bank's index in the module ($165: 5, $166: 6, $167: 7; Fungi's bank $02F holds 15 and the other games built this way do the same); no instruction or recording reads $8000/$C000/$E000 of these banks; the sprite frame table follows at $8001
    .byte $05
B165_8001:
    .addr B165_804B             ; 8001
    .addr B165_8067             ; 8003
    .addr B165_8083             ; 8005
    .addr B165_809F             ; 8007
    .addr B165_80BB             ; 8009
    .addr B165_80D7             ; 800B
    .addr B165_80F3             ; 800D
    .addr B165_810F             ; 800F
    .addr B165_812B             ; 8011
    .addr B165_8147             ; 8013
    .addr B165_8163             ; 8015
    .addr B165_8187             ; 8017
    .addr B165_81AB             ; 8019
    .addr B165_81E3             ; 801B
    .addr B165_821B             ; 801D
    .addr B165_8253             ; 801F
    .addr B165_828B             ; 8021
    .addr B165_82BF             ; 8023
    .addr B165_82F3             ; 8025
    .addr B165_831F             ; 8027
    .addr B165_8353             ; 8029
    .addr B165_8387             ; 802B
; data region $2CA02D-$2CA04A (table): sprite frame pointer table at $8001 of this bank, 37 words up to the first frame record, read by DrawSpriteRecord $F975 callers with the frame number
    .addr B165_83C3             ; 802D
    .addr B165_8417             ; 802F
    .addr B165_844B             ; 8031
    .addr B165_846F             ; 8033
    .addr B165_84AB             ; 8035
    .addr B165_84C7             ; 8037
    .addr B165_84E3             ; 8039
    .addr B165_84FF             ; 803B
    .addr B165_851B             ; 803D
    .addr B165_8537             ; 803F
    .addr B165_856B             ; 8041
    .addr B165_858F             ; 8043
    .addr B165_85B3             ; 8045
    .addr B165_85D7             ; 8047
    .addr B165_85FB             ; 8049
B165_804B:
; data region $2CA04B-$2CA05D (unused): frame record header bytes +$00-$12 of frame 0 (pointer $804B in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 804D
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$B6,$02
    .byte $F8,$FC,$00,$00,$00,$FC,$01,$00
B165_8067:
; data region $2CA067-$2CA079 (unused): frame record header bytes +$00-$12 of frame 1 (pointer $8067 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 8069
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$B6,$02
    .byte $F8,$FC,$02,$00,$00,$FC,$03,$00
B165_8083:
; data region $2CA083-$2CA095 (unused): frame record header bytes +$00-$12 of frame 2 (pointer $8083 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 8085
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$B6,$02
    .byte $F8,$FC,$04,$00,$00,$FC,$05,$00
B165_809F:
    .byte $00,$00
    .addr B165_8643             ; 80A1
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$B6,$02
    .byte $F8,$FC,$06,$00,$00,$FC,$07,$00
B165_80BB:
; data region $2CA0BB-$2CA0CD (unused): frame record header bytes +$00-$12 of frame 4 (pointer $80BB in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 80BD
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$B6,$02
    .byte $F8,$FC,$08,$00,$00,$FC,$09,$00
B165_80D7:
; data region $2CA0D7-$2CA0E9 (unused): frame record header bytes +$00-$12 of frame 5 (pointer $80D7 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 80D9
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$B6,$02
    .byte $F8,$FC,$0A,$00,$00,$FC,$0B,$00
B165_80F3:
; data region $2CA0F3-$2CA0FF (unused): frame record header bytes +$00-$0C of frame 6 (pointer $80F3 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 80F5
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04
B165_8101:
    .byte $08
B165_8102:
    .byte $04,$08,$04,$B6,$02,$F8,$FC,$0C,$00,$00,$FC,$0D,$00
B165_810F:
    .byte $00,$00
    .addr B165_8643             ; 8111
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$B6,$02
    .byte $F8,$FC,$06,$00,$00,$FC,$0E,$00
B165_812B:
; data region $2CA12B-$2CA13D (unused): frame record header bytes +$00-$12 of frame 8 (pointer $812B in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 812D
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$B6,$02
    .byte $F8,$FC,$0F,$00,$00,$FC,$10,$00
B165_8147:
; data region $2CA147-$2CA159 (unused): frame record header bytes +$00-$12 of frame 9 (pointer $8147 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 8149
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$B6,$02
    .byte $F8,$FC,$0F,$00,$00,$FC,$11,$00
B165_8163:
; data region $2CA163-$2CA175 (unused): frame record header bytes +$00-$12 of frame 10 (pointer $8163 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 8165
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04
    .byte $F8,$F8,$12,$00,$F8,$00,$13,$00,$00,$F8,$14,$00,$00,$00,$15,$00
B165_8187:
; data region $2CA187-$2CA199 (unused): frame record header bytes +$00-$12 of frame 11 (pointer $8187 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 8189
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04
    .byte $F8,$F8,$16,$00,$F8,$00,$17,$00,$00,$F8,$18,$00,$00,$00,$19,$00
B165_81AB:
; data region $2CA1AB-$2CA1BD (unused): frame record header bytes +$00-$12 of frame 12 (pointer $81AB in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 81AD
    .byte $00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$B6,$09
    .byte $F4,$F4,$1A,$00,$F4,$FC,$1B,$00,$F4,$04,$1C,$00,$FC,$F4,$1D,$00
    .byte $FC,$FC,$1E,$00,$FC,$04,$1F,$00,$04,$F4,$20,$00,$04,$FC,$21,$00
    .byte $04,$04,$22,$00
B165_81E3:
; data region $2CA1E3-$2CA1F0 (unused): frame record header bytes +$00-$0D of frame 13 (pointer $81E3 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 81E5
    .byte $00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$B6,$09
    .byte $F4,$F4,$23,$00,$F4,$FC,$24,$00,$F4,$04,$25,$00,$FC,$F4,$26,$00
    .byte $FC,$FC,$27,$00,$FC,$04,$28,$00,$04,$F4,$29,$00,$04,$FC,$2A,$00
    .byte $04,$04,$2B,$00
B165_821B:
    .byte $00,$00
    .addr B165_8643             ; 821D
    .byte $00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$B6,$09
    .byte $F4,$F4,$2C,$00,$F4,$FC,$2D,$00,$F4,$04,$2E,$00,$FC,$F4,$2F,$00
    .byte $FC,$FC,$30,$00,$FC,$04,$31,$00,$04,$F4,$32,$00,$04,$FC,$33,$00
    .byte $04,$04,$34,$00
B165_8253:
; data region $2CA253-$2CA265 (unused): frame record header bytes +$00-$12 of frame 15 (pointer $8253 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 8255
    .byte $00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$B6,$09
    .byte $F4,$F4,$35,$00,$F4,$FC,$36,$00,$F4,$04,$25,$00,$FC,$F4,$37,$00
    .byte $FC,$FC,$38,$00,$FC,$04,$28,$00,$04,$F4,$39,$00,$04,$FC,$3A,$00
    .byte $04,$04,$2B,$00
B165_828B:
; data region $2CA28B-$2CA29D (unused): frame record header bytes +$00-$12 of frame 16 (pointer $828B in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 828D
    .byte $00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$B6,$08
    .byte $F4,$F4,$3B,$00,$F4,$FC,$3C,$00,$F4,$04,$3D,$00,$FC,$F4,$3E,$00
    .byte $FC,$04,$3F,$00,$04,$F4,$00,$04,$04,$FC,$01,$04,$04,$04,$02,$04
B165_82BF:
; data region $2CA2BF-$2CA2D1 (unused): frame record header bytes +$00-$12 of frame 17 (pointer $82BF in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 82C1
    .byte $00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$B6,$08
    .byte $F4,$F4,$03,$04,$F4,$FC,$04,$04,$F4,$04,$05,$04,$FC,$F4,$06,$04
    .byte $FC,$04,$07,$04,$04,$F4,$08,$04,$04,$FC,$09,$04,$04,$04,$0A,$04
B165_82F3:
; data region $2CA2F3-$2CA2FF (unused): frame record header bytes +$00-$0C of frame 18 (pointer $82F3 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 82F5
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$B6,$06
    .byte $F8,$F4,$0B,$04,$F8,$FC,$0C,$04,$F8,$04,$0D,$04,$00,$F4,$0E,$04
    .byte $00,$FC,$0F,$04,$00,$04,$10,$04
B165_831F:
; data region $2CA31F-$2CA331 (unused): frame record header bytes +$00-$12 of frame 19 (pointer $831F in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 8321
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$B6,$08
    .byte $F8,$F0,$11,$04,$F8,$F8,$12,$04,$F8,$00,$13,$04,$F8,$08,$14,$04
    .byte $00,$F0,$15,$04,$00,$F8,$16,$04,$00,$00,$17,$04,$00,$08,$18,$04
B165_8353:
; data region $2CA353-$2CA365 (unused): frame record header bytes +$00-$12 of frame 20 (pointer $8353 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 8355
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$B6,$08
    .byte $F8,$F0,$19,$04,$F8,$F8,$1A,$04,$F8,$00,$1B,$04,$F8,$08,$1C,$04
    .byte $00,$F0,$1D,$04,$00,$F8,$1E,$04,$00,$00,$1F,$04,$00,$08,$20,$04
B165_8387:
; data region $2CA387-$2CA399 (unused): frame record header bytes +$00-$12 of frame 21 (pointer $8387 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 8389
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$B6,$0A
    .byte $F8,$EC,$21,$04,$F8,$F4,$22,$04,$F8,$FC,$23,$04,$F8,$04,$24,$04
    .byte $F8,$0C,$25,$04,$00,$EC,$26,$04,$00,$F4,$27,$04,$00,$FC,$28,$04
    .byte $00,$04,$29,$04,$00,$0C,$2A,$04
B165_83C3:
; data region $2CA3C3-$2CA3D5 (unused): frame record header bytes +$00-$12 of frame 22 (pointer $83C3 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 83C5
    .byte $00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$B6
; data region $2CA3D6-$2CA416 (sprite): frame 22 (pointer $83C3): sprite count at +$13 and 16 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $10,$F8,$E0,$2B,$04,$F8,$E8,$2C,$04,$F8,$F0,$2D,$04,$F8,$F8,$2E
    .byte $04,$F8,$00,$2F,$04,$F8,$08,$30,$04,$F8,$10,$31,$04,$F8,$18,$32
    .byte $04,$00,$E0,$33,$04,$00,$E8,$34,$04,$00,$F0,$35,$04,$00,$F8,$36
    .byte $04,$00,$00,$37,$04,$00,$08,$38,$04,$00,$10,$39,$04,$00,$18,$3A
    .byte $04
B165_8417:
    .byte $00,$00
    .addr B165_8643             ; 8419
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$B6
; data region $2CA42A-$2CA44A (sprite): frame 23 (pointer $8417): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $08,$F8,$F0,$3B,$04,$F8,$F8,$3C,$04,$F8,$00,$3D,$04,$F8,$08,$3E
    .byte $04,$00,$F0,$3F,$04,$00,$F8,$00,$08,$00,$00,$01,$08,$00,$08,$02
    .byte $08
B165_844B:
; data region $2CA44B-$2CA45D (unused): frame record header bytes +$00-$12 of frame 24 (pointer $844B in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 844D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04
    .byte $F8,$F8,$03,$08,$F8,$00,$04,$08,$00,$F8,$05,$08,$00,$00,$06,$08
B165_846F:
; data region $2CA46F-$2CA481 (unused): frame record header bytes +$00-$12 of frame 25 (pointer $846F in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 8471
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$B6,$0A
    .byte $F8,$EC,$07,$08,$F8,$F4,$08,$08,$F8,$FC,$09,$08,$F8,$04,$0A,$08
    .byte $F8,$0C,$0B,$08,$00,$EC,$0C,$08,$00,$F4,$0D,$08,$00,$FC,$0E,$08
    .byte $00,$04,$0F,$08,$00,$0C,$10,$08
B165_84AB:
; data region $2CA4AB-$2CA4BD (unused): frame record header bytes +$00-$12 of frame 26 (pointer $84AB in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 84AD
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$B6,$02
    .byte $F8,$FC,$11,$08,$00,$FC,$12,$08
B165_84C7:
; data region $2CA4C7-$2CA4D9 (unused): frame record header bytes +$00-$12 of frame 27 (pointer $84C7 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 84C9
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$B6
; data region $2CA4DA-$2CA4E2 (sprite): frame 27 (pointer $84C7): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$13,$08,$00,$FC,$14,$08
B165_84E3:
; data region $2CA4E3-$2CA4F5 (unused): frame record header bytes +$00-$12 of frame 28 (pointer $84E3 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 84E5
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$B6
; data region $2CA4F6-$2CA4FE (sprite): frame 28 (pointer $84E3): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$15,$08,$00,$FC,$16,$08
B165_84FF:
; data region $2CA4FF-$2CA511 (unused): frame record header bytes +$00-$12 of frame 29 (pointer $84FF in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 8501
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$B6
; data region $2CA512-$2CA51A (sprite): frame 29 (pointer $84FF): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$17,$08,$00,$FC,$18,$08
B165_851B:
; data region $2CA51B-$2CA52D (unused): frame record header bytes +$00-$12 of frame 30 (pointer $851B in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 851D
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$B6
; data region $2CA52E-$2CA536 (sprite): frame 30 (pointer $851B): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $02,$F8,$FC,$19,$08,$00,$FC,$1A,$08
B165_8537:
; data region $2CA537-$2CA549 (unused): frame record header bytes +$00-$12 of frame 31 (pointer $8537 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 8539
    .byte $00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$B6,$08
    .byte $F4,$FC,$1B,$08,$F4,$04,$1C,$08,$FC,$F4,$1D,$08,$FC,$FC,$1E,$08
    .byte $FC,$04,$1F,$08,$04,$F4,$20,$08,$04,$FC,$21,$08,$04,$04,$22,$08
B165_856B:
; data region $2CA56B-$2CA57D (unused): frame record header bytes +$00-$12 of frame 32 (pointer $856B in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 856D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04
    .byte $F8,$F8,$23,$08,$F8,$00,$24,$08,$00,$F8,$25,$08,$00,$00,$26,$08
B165_858F:
; data region $2CA58F-$2CA5A1 (unused): frame record header bytes +$00-$12 of frame 33 (pointer $858F in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 8591
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04
    .byte $F8,$F8,$27,$08,$F8,$00,$28,$08,$00,$F8,$29,$08,$00,$00,$2A,$08
B165_85B3:
; data region $2CA5B3-$2CA5C5 (unused): frame record header bytes +$00-$12 of frame 34 (pointer $85B3 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 85B5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04
    .byte $F8,$F8,$28,$48,$F8,$00,$27,$48,$00,$F8,$2A,$48,$00,$00,$29,$48
B165_85D7:
; data region $2CA5D7-$2CA5E9 (unused): frame record header bytes +$00-$12 of frame 35 (pointer $85D7 in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 85D9
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04
    .byte $F8,$F8,$24,$48,$F8,$00,$23,$48,$00,$F8,$26,$48,$00,$00,$25,$48
B165_85FB:
; data region $2CA5FB-$2CA60D (unused): frame record header bytes +$00-$12 of frame 36 (pointer $85FB in the frame table at $8001): CHR word, palette pointer $8643, hitbox bytes +$0A-$11; DrawSpriteRecord ($F975) starts at +$13, and DrawObject ($F7EA, the only reader of +$00-$12, through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox) is called only from DrawObjects ($F77A), which nothing calls (no JSR/JMP or pointer to $F77A in the code banks); no recording read a header in this bank
    .byte $00,$00
    .addr B165_8643             ; 85FD
    .byte $00,$00,$00,$00,$00,$00,$08,$1C,$08,$1C,$08,$1C,$08,$1C,$B6
; data region $2CA60E-$2CA642 (sprite): frame 36 (pointer $85FB): sprite count at +$13 and 13 four-byte sprite entries, read by DrawSpriteRecord $F975 (LDY #$13)
    .byte $0D,$F8,$E4,$30,$04,$F8,$EC,$2B,$08,$F8,$F4,$2C,$08,$F8,$FC,$2D
    .byte $08,$F8,$04,$2E,$08,$F8,$0C,$2F,$08,$F8,$14,$30,$08,$00,$E4,$38
    .byte $04,$00,$EC,$31,$08,$00,$F4,$32,$08,$00,$FC,$33,$08,$00,$04,$34
    .byte $08,$00,$0C,$35,$08
B165_8643:
    .byte $09,$0E,$20,$16,$27,$38,$00,$3D,$10,$28,$18,$08,$25,$06,$07,$37
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
StopAllSounds:
; clears the six channels' sound numbers, then SilenceAPU
    LDA #$00                    ; 8683
    STX SndPtr                  ; 8685
    TAX                         ; 8687
B165_8688:
    STA SndChanSound,X          ; 8688
    INX                         ; 868B
    CPX #$06                    ; 868C
    BCC B165_8688               ; 868E
    STA SndFrameDivider         ; 8690
    LDX SndPtr                  ; 8693
SilenceAPU:
; SND_CHN, triangle off, volume $30 on both squares and the noise, sweep $7F
    LDA #$0B                    ; 8695
    STA SND_CHN                 ; 8697
    LDA #$00                    ; 869A
    STA TRI_LINEAR              ; 869C
    LDA #$0F                    ; 869F
    STA SND_CHN                 ; 86A1
    LDA #$30                    ; 86A4
    STA SQ1_VOL                 ; 86A6
    JSR SoundRegisterDelay      ; 86A9
    STA SQ2_VOL                 ; 86AC
    JSR SoundRegisterDelay      ; 86AF
    STA NOISE_VOL               ; 86B2
    JSR SoundRegisterDelay      ; 86B5
    LDA #$7F                    ; 86B8
    JSR SoundRegisterDelay      ; 86BA
    STA SQ1_SWEEP               ; 86BD
    JSR SoundRegisterDelay      ; 86C0
    STA SQ2_SWEEP               ; 86C3
    RTS                         ; 86C6
StartSound:
; sound number A ($28 and up first StopAllSounds): for each channel in its header whose current sound number is not higher, sets the stream pointer and resets the channel state
    STA SndCurSound             ; 86C7
    CMP #$37                    ; 86CA
    BCC B165_86D1               ; 86CC
    JMP PlayDmcSample           ; 86CE
B165_86D1:
    CMP #$28                    ; 86D1
    BCC B165_86D8               ; 86D3
    JSR StopAllSounds           ; 86D5
B165_86D8:
    JMP StartSoundTracks        ; 86D8
StartSoundTracks:
; sound driver: the sound's track list from a pointer table; each track whose sound outranks the channel's current one gets the channel (same code as StartSoundTracks in other games)
    STX SndScratch              ; 86DB
    STY SndScratch+1            ; 86DD
    LDA SndCurSound             ; 86DF
    ASL A                       ; 86E2
    TAY                         ; 86E3
    LDA B165_974E,Y             ; 86E4
    STA SndHeaderPtr            ; 86E7
    INY                         ; 86E9
    LDA B165_974E,Y             ; 86EA
    STA SndHeaderPtr+1          ; 86ED
    LDY #$00                    ; 86EF
    LDA (SndHeaderPtr),Y        ; 86F1
    STA SndTrackCount           ; 86F3
B165_86F5:
    INY                         ; 86F5
    LDA (SndHeaderPtr),Y        ; 86F6
    TAX                         ; 86F8
    LDA SndCurSound             ; 86F9
    CMP SndChanSound,X          ; 86FC
    BCS B165_8706               ; 86FF
    INY                         ; 8701
    INY                         ; 8702
    JMP B165_876C               ; 8703
B165_8706:
    INY                         ; 8706
    LDA (SndHeaderPtr),Y        ; 8707
    STA SndStreamLo,X           ; 8709
    STA SndTrackPtr             ; 870C
    INY                         ; 870E
    LDA (SndHeaderPtr),Y        ; 870F
    STA SndStreamHi,X           ; 8711
    STA SndTrackPtr+1           ; 8714
    LDA #$00                    ; 8716
    STA SndLoopCount,X          ; 8718
    LDA #$01                    ; 871B
    STA SndNoteTimer,X          ; 871D
    CPX #$03                    ; 8720
    BEQ B165_8750               ; 8722
    LDA #$F8                    ; 8724
    STA SndPeriodHiLast,X       ; 8726
    CPX #$05                    ; 8729
    BEQ B165_8750               ; 872B
    LDA #$00                    ; 872D
    STA SndChanMode,X           ; 872F
    STA SndVolumeLimit,X        ; 8732
    STA SndPeriodOffset,X       ; 8735
    CPX #$04                    ; 8738
    BEQ B165_8750               ; 873A
    STA SndTranspose,X          ; 873C
    CPX #$02                    ; 873F
    BEQ B165_8750               ; 8741
    STA SndAltDuty,X            ; 8743
    LDA #$01                    ; 8746
    STA SndPitchEnvDelay,X      ; 8748
    LDA #$80                    ; 874B
    STA SndEchoMode,X           ; 874D
B165_8750:
    STY SndPtr                  ; 8750
    LDY #$00                    ; 8752
    LDA (SndTrackPtr),Y         ; 8754
    INY                         ; 8756
    CMP #$10                    ; 8757
    BCC B165_8760               ; 8759
    CPX #$04                    ; 875B
    BEQ B165_8760               ; 875D
    DEY                         ; 875F
B165_8760:
    TYA                         ; 8760
    STA SndChanFlags,X          ; 8761
    LDY SndPtr                  ; 8764
    LDA SndCurSound             ; 8766
    STA SndChanSound,X          ; 8769
B165_876C:
    DEC SndTrackCount           ; 876C
    BMI B165_8773               ; 876E
    JMP B165_86F5               ; 8770
B165_8773:
    LDX SndScratch              ; 8773
    LDY SndScratch+1            ; 8775
    RTS                         ; 8777
; data region $2CA778-$2CA778 (unused): bank 165 $8778: first byte (STA opcode) of the sound driver's mute routine at $8778 (STA $055D / CMP #$00 / BEQ $8782 / JMP $8695 / LDA $050B / BNE $8793 / LDA $0507 / BEQ $8793 / LDX #$00 / LDY #$00 / JSR $879E / RTS; the rest is noted at $8779); its only caller is the JSR $8778 at $87E2 in the sound driver's frame-divider entry $87C4 (LDA $056A / BEQ / INC ... RTS, then at $87DA the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 160-167 gives $87C4 or $87DA (the live driver enters at $87E5, the instruction after that JSR), and none gives an address inside the routine; the read flag in the log is only the discarded read after the RTS at $8777
    .byte $8D
; data region $2CA779-$2CA793 (unused): code: ApplySoundMute (STA $055D / CMP #0 / BEQ / JMP $8695 / ... JSR RestoreMusicChannel $879E / RTS), the same code as ApplySoundMute in Fungi (file $0580F6); its only caller is the JSR $8778 at $87E2 in the uncalled entry at $87C4
    .byte $5D,$05,$C9,$00,$F0,$03,$4C,$95,$86,$AD,$0B,$05,$D0,$0C,$AD,$07
    .byte $05,$F0,$07,$A2,$00,$A0,$00,$20,$9E,$87,$60
B165_8794:
; data region $2CA794-$2CA7C3 (code): code reachable from executed code but not decoded: BNE at $87A6, reached by entry of the sound driver jump table read by the code at $92A5
    LDA #$30                    ; 8794
    STA SQ1_VOL,X               ; 8796
    JSR SoundRegisterDelay      ; 8799
    BNE B165_87B0               ; 879C
RestoreMusicChannel:
; sound driver: when an effect channel ends, rewrites the music channel's volume and period registers unless it is resting (same code as RestoreMusicChannel in other games)
    LDA SndChanFlags,X          ; 879E
    AND #$41                    ; 87A1
    ORA SndMuteFlag             ; 87A3
    BNE B165_8794               ; 87A6
    LDA SndChanVolume,X         ; 87A8
    JSR ApplyChannelVolume      ; 87AB
    LDX #$00                    ; 87AE
B165_87B0:
    LDA SndPeriodLoLast,X       ; 87B0
    STA SQ1_LO,Y                ; 87B3
    JSR SoundRegisterDelay      ; 87B6
    LDA SndPeriodHiLast,X       ; 87B9
    ORA #$08                    ; 87BC
    STA SQ1_HI,Y                ; 87BE
    JMP SoundRegisterDelay      ; 87C1
; data region $2CA7C4-$2CA7E4 (unused): code: the sound driver's frame-divider entry (LDA $056A / BEQ / INC $0570 ... RTS, then the mute check with JSR $8778) that falls into UpdateSoundChannels $87E5, the same code as the never-run library entry at $8142 in Fungi (file $058142); no JSR/JMP or pointer to $87C4 in the module's banks (the NMI calls UpdateSound)
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$78
    .byte $87
UpdateSoundChannels:
; UpdateSoundChannel for each of the six channels that has a sound number
    LDX #$00                    ; 87E5
    LDY #$00                    ; 87E7
B165_87E9:
    STX SndCurChannel           ; 87E9
    STY SndCurRegOffset         ; 87EC
    LDA SndChanSound,X          ; 87EF
    BEQ B165_87F7               ; 87F2
    JSR UpdateSoundChannel      ; 87F4
B165_87F7:
    INX                         ; 87F7
    CPX #$06                    ; 87F8
    BEQ B165_8803               ; 87FA
    LDA B165_9449,X             ; 87FC
    TAY                         ; 87FF
    JMP B165_87E9               ; 8800
B165_8803:
    RTS                         ; 8803
UpdateSoundChannel:
; counts down the channel's note time; at zero runs its stream (RunSoundStream), otherwise steps the envelope
    JSR SelectSoundStubY        ; 8804
    LDA SndMuteFlag             ; 8807
    BEQ B165_8813               ; 880A
    LDA SndChanSound,X          ; 880C
    CMP #$27                    ; 880F
    BNE B165_8803               ; 8811
B165_8813:
    DEC SndNoteTimer,X          ; 8813
    BNE B165_882A               ; 8816
    LDY #$00                    ; 8818
    LDA SndStreamLo,X           ; 881A
    STA SndStreamPtr            ; 881D
    LDA SndStreamHi,X           ; 881F
    STA SndStreamPtr+1          ; 8822
    LDA SndChanFlags,X          ; 8824
    JMP RunSoundStream          ; 8827
B165_882A:
    CPX #$02                    ; 882A
    BEQ B165_889F               ; 882C
    BCS B165_8803               ; 882E
    LDA SndChanFlags,X          ; 8830
    AND #$41                    ; 8833
    BNE B165_8803               ; 8835
    LDA SndEchoMode,X           ; 8837
    BMI B165_8860               ; 883A
    LDA SndChanTempo,X          ; 883C
; data region $2CA83F-$2CA83F (code): code reachable from executed code but not decoded: BMI fall-through at $883A
    STA SndPtr                  ; 883F
; data region $2CA841-$2CA85F (code): code reachable from executed code but not decoded: STA fall-through at $883F, reached by BMI fall-through at $883A
    LDA SndEchoMode,X           ; 8841
    AND #$10                    ; 8844
    BEQ B165_884D               ; 8846
    LDA SndPtr                  ; 8848
    ASL A                       ; 884A
    STA SndPtr                  ; 884B
B165_884D:
    LDA SndNoteTimer,X          ; 884D
B165_8850:
    SEC                         ; 8850
    SBC SndPtr                  ; 8851
    BEQ B165_888F               ; 8853
    BCS B165_8850               ; 8855
B165_8857:
    LDA SndChanFlags,X          ; 8857
    AND #$06                    ; 885A
    CMP #$06                    ; 885C
    BEQ B165_886F               ; 885E
B165_8860:
    LDA SndChanMode,X           ; 8860
    AND #$10                    ; 8863
    BEQ B165_886F               ; 8865
    DEC SndPitchEnvDelay,X      ; 8867
    BNE B165_886F               ; 886A
    INC SndPitchEnvDelay,X      ; 886C
B165_886F:
    DEC SndVolEnvDelay,X        ; 886F
    BNE B165_888E               ; 8872
    INC SndVolEnvDelay,X        ; 8874
    JSR CheckNoteRelease        ; 8877
    LDA SndChanFlags,X          ; 887A
    AND #$06                    ; 887D
    TAY                         ; 887F
    LDA B165_944F,Y             ; 8880
    STA SndPtr                  ; 8883
    INY                         ; 8885
    LDA B165_944F,Y             ; 8886
    STA SndPtr+1                ; 8889
    JMP (SndPtr)                ; 888B
B165_888E:
    RTS                         ; 888E
B165_888F:
; data region $2CA88F-$2CA88F (code): bank 165 $888F: first byte (LDA opcode) of LDA $0591,X / STA $FC / LDA $0594,X / STA $FD / JSR $8EB4 / JMP $8857, the target of BEQ $888F at $8853 in the sound channel update: on the not-taken side of the BMI at $883A (LDA $05BB,X there; always taken in the recordings) the code LDA $0501,X / SEC / SBC $F2 / BEQ $888F branches here when the two are equal; the read flag in the log is only the discarded read after the RTS at $888E; the rest is noted at $8890
    LDA SndNotePeriodLo,X       ; 888F
    STA SndPeriod               ; 8892
    LDA SndNotePeriodHi,X       ; 8894
    STA SndPeriod+1             ; 8897
    JSR StorePeriodHistory      ; 8899
    JMP B165_8857               ; 889C
B165_889F:
    INC SndTriangleTick         ; 889F
    LDA SndTriangleTick         ; 88A2
    AND #$40                    ; 88A5
    BNE B165_88CA               ; 88A7
    LDA SndTriangleTick         ; 88A9
    AND #$0F                    ; 88AC
    BNE B165_88CA               ; 88AE
    LDA SndNoteLevel,X          ; 88B0
    BEQ B165_88CA               ; 88B3
    CMP #$80                    ; 88B5
    BCS B165_88CA               ; 88B7
    LDA SndTriLinear            ; 88B9
    SEC                         ; 88BC
    SBC #$40                    ; 88BD
    BCC B165_88CA               ; 88BF
    STA SndTriLinear            ; 88C1
    STA TRI_LINEAR              ; 88C4
    JSR SoundRegisterDelay      ; 88C7
B165_88CA:
    RTS                         ; 88CA
StepVolumeEnvelope:
; reads the channel's envelope from a table (commands $FB-$FF loop it) and sets the volume
    LDA SndVolEnvelope,X        ; 88CB
    ASL A                       ; 88CE
    TAY                         ; 88CF
    LDA B165_94C7,Y             ; 88D0
    STA SndPtr                  ; 88D3
    INY                         ; 88D5
    LDA B165_94C7,Y             ; 88D6
    STA SndPtr+1                ; 88D9
B165_88DB:
    LDA SndVolEnvStep,X         ; 88DB
    TAY                         ; 88DE
    LDA (SndPtr),Y              ; 88DF
    CMP #$FB                    ; 88E1
    BCS B165_8940               ; 88E3
    CMP #$10                    ; 88E5
    BCC B165_88F0               ; 88E7
    LSR A                       ; 88E9
    LSR A                       ; 88EA
    LSR A                       ; 88EB
    LSR A                       ; 88EC
    STA SndVolEnvDelay,X        ; 88ED
B165_88F0:
    INC SndVolEnvStep,X         ; 88F0
    LDA (SndPtr),Y              ; 88F3
    AND #$0F                    ; 88F5
    BEQ SetChannelVolume        ; 88F7
    SEC                         ; 88F9
    SBC SndVolumeDrop,X         ; 88FA
    BCC B165_8903               ; 88FD
    BEQ B165_8903               ; 88FF
    BNE SetChannelVolume        ; 8901
B165_8903:
    LDA #$01                    ; 8903
SetChannelVolume:
; stores A as the channel volume, then ApplyChannelVolume
    STA SndChanVolume,X         ; 8905
ApplyChannelVolume:
; volume minus the channel's attenuation, ORed with its duty bits, written to its volume register
    ORA SndChanVolume,X         ; 8908
    BEQ B165_8915               ; 890B
    SEC                         ; 890D
    SBC SndVolumeLimit,X        ; 890E
    BCC B165_8932               ; 8911
    BEQ B165_8932               ; 8913
B165_8915:
    STA SndPtr                  ; 8915
    LDA SndChanMode,X           ; 8917
    AND #$20                    ; 891A
    BNE B165_8936               ; 891C
    LDA SndPtr                  ; 891E
    ORA SndChanDuty,X           ; 8920
B165_8923:
    JSR GetChannelRegister      ; 8923
    BCS B165_892E               ; 8926
    STA SQ1_VOL,X               ; 8928
    JSR SoundRegisterDelay      ; 892B
B165_892E:
    LDX SndCurChannel           ; 892E
    RTS                         ; 8931
B165_8932:
    LDA #$01                    ; 8932
    BNE B165_8915               ; 8934
B165_8936:
    LDA SndAltDuty,X            ; 8936
    AND #$F0                    ; 8939
    ORA SndPtr                  ; 893B
    JMP B165_8923               ; 893D
B165_8940:
    CMP #$FE                    ; 8940
    BEQ B165_8952               ; 8942
    BCS B165_89C5               ; 8944
    INC SndVolEnvStep,X         ; 8946
    LDA SndVolEnvStep,X         ; 8949
    STA SndVolEnvLoopStep,X     ; 894C
    JMP B165_88DB               ; 894F
B165_8952:
    INY                         ; 8952
    INC SndVolEnvLoopCount,X    ; 8953
    LDA (SndPtr),Y              ; 8956
    CMP SndVolEnvLoopCount,X    ; 8958
    BNE B165_896E               ; 895B
    LDA #$00                    ; 895D
    STA SndVolEnvLoopCount,X    ; 895F
    STA SndVolEnvLoopStep,X     ; 8962
    INC SndVolEnvStep,X         ; 8965
    INC SndVolEnvStep,X         ; 8968
    JMP B165_88DB               ; 896B
B165_896E:
    LDA SndVolEnvLoopStep,X     ; 896E
    STA SndVolEnvStep,X         ; 8971
    JMP B165_88DB               ; 8974
B165_8977:
; data region $2CA977-$2CA98A (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $887D
    DEC SndVolEnvStep,X         ; 8977
    BMI B165_89C5               ; 897A
    DEC SndChanVolume,X         ; 897C
    BMI B165_8987               ; 897F
    LDA SndChanVolume,X         ; 8981
    JMP SetChannelVolume        ; 8984
B165_8987:
    INC SndChanVolume,X         ; 8987
    RTS                         ; 898A
B165_898B:
    LDA SndChanFlags,X          ; 898B
    AND #$02                    ; 898E
    BNE B165_89DC               ; 8990
CheckNoteRelease:
; when the note time left drops below the release time, sets the release bits of the channel flags
    LDA SndChanFlags,X          ; 8992
    AND #$06                    ; 8995
    CMP #$06                    ; 8997
    BEQ B165_89CF               ; 8999
    LDA SndNoteTimer,X          ; 899B
    CMP SndReleaseTime,X        ; 899E
    BCS B165_89CF               ; 89A1
    LDA SndChanFlags,X          ; 89A3
    ORA #$06                    ; 89A6
    STA SndChanFlags,X          ; 89A8
    LDA SndAltDuty,X            ; 89AB
    AND #$0C                    ; 89AE
    BNE B165_89D0               ; 89B0
    JMP SetAltDutyFlagFromBit1  ; 89B2
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel flags when bit 1 of the channel's envelope byte is set (same code as SetAltDutyFlagFromBit1 in other games)
    LDA SndAltDuty,X            ; 89B5
    AND #$02                    ; 89B8
    BEQ B165_89C4               ; 89BA
    LDA SndChanMode,X           ; 89BC
    ORA #$20                    ; 89BF
    STA SndChanMode,X           ; 89C1
B165_89C4:
    RTS                         ; 89C4
B165_89C5:
    LDA SndChanFlags,X          ; 89C5
    ORA #$04                    ; 89C8
    AND #$FD                    ; 89CA
    STA SndChanFlags,X          ; 89CC
B165_89CF:
    RTS                         ; 89CF
B165_89D0:
    LSR A                       ; 89D0
    LSR A                       ; 89D1
    STA SndPtr                  ; 89D2
    JSR SetAltDutyFlagFromBit1  ; 89D4
    LDA SndPtr                  ; 89D7
    JMP SetChannelVolume        ; 89D9
B165_89DC:
    LDA SndEchoMode,X           ; 89DC
    BMI B165_8A0B               ; 89DF
    STY SndPtr                  ; 89E1
    LDA SndEchoMode,X           ; 89E3
    AND #$0F                    ; 89E6
    STA SndScratch              ; 89E8
    LDA SndPeriodHistIndex,X    ; 89EA
    SEC                         ; 89ED
    SBC #$01                    ; 89EE
    AND #$03                    ; 89F0
    SEC                         ; 89F2
    SBC SndScratch              ; 89F3
    AND #$03                    ; 89F5
    CPX #$01                    ; 89F7
    BNE B165_89FD               ; 89F9
    ORA #$04                    ; 89FB
B165_89FD:
    TAY                         ; 89FD
    LDA SndPeriodHistLo,Y       ; 89FE
    STA SndPeriod               ; 8A01
    LDA SndPeriodHistHi,Y       ; 8A03
    STA SndPeriod+1             ; 8A06
    JSR WritePeriodRegisters    ; 8A08
B165_8A0B:
    LDA SndAltDuty,X            ; 8A0B
    AND #$0C                    ; 8A0E
    BNE B165_89CF               ; 8A10
    LDA SndVolEnvelope,X        ; 8A12
    BMI B165_8A3C               ; 8A15
    LDA SndVolEnvStep,X         ; 8A17
    BMI B165_8A3C               ; 8A1A
    DEC SndFadeTimer,X          ; 8A1C
    BEQ B165_8A24               ; 8A1F
    JMP StepVolumeEnvelope      ; 8A21
B165_8A24:
    INC SndVolumeDrop,X         ; 8A24
    LDA SndVolumeDrop,X         ; 8A27
    CMP #$10                    ; 8A2A
    BCC B165_8A33               ; 8A2C
    LDA #$0F                    ; 8A2E
    STA SndVolumeDrop,X         ; 8A30
B165_8A33:
    LDA SndFadeRate,X           ; 8A33
    STA SndFadeTimer,X          ; 8A36
    JMP StepVolumeEnvelope      ; 8A39
B165_8A3C:
    DEC SndFadeTimer,X          ; 8A3C
    BNE B165_89CF               ; 8A3F
    LDA SndFadeRate,X           ; 8A41
    STA SndFadeTimer,X          ; 8A44
    DEC SndChanVolume,X         ; 8A47
    BMI B165_8A55               ; 8A4A
    LDA #$01                    ; 8A4C
    CMP SndChanVolume,X         ; 8A4E
    BEQ B165_8A55               ; 8A51
    BCS B165_8A5B               ; 8A53
B165_8A55:
    LDA SndChanVolume,X         ; 8A55
    JMP ApplyChannelVolume      ; 8A58
B165_8A5B:
    INC SndChanVolume,X         ; 8A5B
    RTS                         ; 8A5E
UpdatePitchEnvelope:
; sound driver: next step of the channel's pitch envelope, scaled (ScalePitchStep), added to or subtracted from the period (same code as UpdatePitchEnvelope in other games)
    LDA SndPitchEnvelope,X      ; 8A5F
    ASL A                       ; 8A62
    TAY                         ; 8A63
    LDA B165_94C7,Y             ; 8A64
    STA SndPtr                  ; 8A67
    INY                         ; 8A69
    LDA B165_94C7,Y             ; 8A6A
    STA SndPtr+1                ; 8A6D
    LDA SndPitchEnvStep,X       ; 8A6F
    TAY                         ; 8A72
    LDA (SndPtr),Y              ; 8A73
    CMP #$FB                    ; 8A75
    BCS B165_8AEB               ; 8A77
    CMP #$10                    ; 8A79
    BCC B165_8A84               ; 8A7B
    LSR A                       ; 8A7D
    LSR A                       ; 8A7E
    LSR A                       ; 8A7F
    LSR A                       ; 8A80
    STA SndPitchEnvDelay,X      ; 8A81
B165_8A84:
    INC SndPitchEnvStep,X       ; 8A84
    LDA (SndPtr),Y              ; 8A87
    AND #$0F                    ; 8A89
    STA SndPtr                  ; 8A8B
    CMP #$08                    ; 8A8D
    BCS B165_8A98               ; 8A8F
    JSR ScalePitchStep          ; 8A91
    JSR AddPitchStep            ; 8A94
    RTS                         ; 8A97
B165_8A98:
    LDA #$10                    ; 8A98
    SEC                         ; 8A9A
    SBC SndPtr                  ; 8A9B
    STA SndPtr                  ; 8A9D
    JSR ScalePitchStep          ; 8A9F
    JSR SubtractPitchStep       ; 8AA2
    RTS                         ; 8AA5
ScalePitchStep:
; sound driver: the step value times the channel's pitch-step scale, by repeated addition (same code as ScalePitchStep in other games)
    LDA SndPitchEnvScale,X      ; 8AA6
    TAX                         ; 8AA9
    LDA SndPtr                  ; 8AAA
B165_8AAC:
    DEX                         ; 8AAC
    BEQ B165_8AB5               ; 8AAD
    CLC                         ; 8AAF
    ADC SndPtr                  ; 8AB0
    JMP B165_8AAC               ; 8AB2
B165_8AB5:
    LDX SndCurChannel           ; 8AB5
    STA SndPtr                  ; 8AB8
    RTS                         ; 8ABA
AddPitchStep:
; sound driver: period work bytes = the channel's base period + A (same code as AddPitchStep in other games)
    CLC                         ; 8ABB
    ADC SndNotePeriodLo,X       ; 8ABC
    STA SndPeriod               ; 8ABF
    BCC B165_8ACB               ; 8AC1
    LDA SndNotePeriodHi,X       ; 8AC3
    STA SndPeriod+1             ; 8AC6
    INC SndPeriod+1             ; 8AC8
    RTS                         ; 8ACA
B165_8ACB:
    LDA SndNotePeriodHi,X       ; 8ACB
    STA SndPeriod+1             ; 8ACE
    RTS                         ; 8AD0
SubtractPitchStep:
; sound driver: period work bytes = the channel's base period minus the step value (same code as SubtractPitchStep in other games)
    LDA SndNotePeriodLo,X       ; 8AD1
    SEC                         ; 8AD4
    SBC SndPtr                  ; 8AD5
    BCS B165_8AE3               ; 8AD7
    STA SndPeriod               ; 8AD9
    LDA SndNotePeriodHi,X       ; 8ADB
    STA SndPeriod+1             ; 8ADE
    DEC SndPeriod+1             ; 8AE0
    RTS                         ; 8AE2
B165_8AE3:
    STA SndPeriod               ; 8AE3
    LDA SndNotePeriodHi,X       ; 8AE5
    STA SndPeriod+1             ; 8AE8
    RTS                         ; 8AEA
B165_8AEB:
    CMP #$FE                    ; 8AEB
    BEQ B165_8AFD               ; 8AED
    BCS B165_8B22               ; 8AEF
    INC SndPitchEnvStep,X       ; 8AF1
    LDA SndPitchEnvStep,X       ; 8AF4
    STA SndPitchEnvLoopStep,X   ; 8AF7
    JMP UpdatePitchEnvelope     ; 8AFA
B165_8AFD:
    INY                         ; 8AFD
    INC SndPitchEnvLoopCount,X  ; 8AFE
    LDA (SndPtr),Y              ; 8B01
    CMP SndPitchEnvLoopCount,X  ; 8B03
    BNE B165_8B19               ; 8B06
    LDA #$00                    ; 8B08
    STA SndPitchEnvLoopCount,X  ; 8B0A
    STA SndPitchEnvLoopStep,X   ; 8B0D
    INC SndPitchEnvStep,X       ; 8B10
    INC SndPitchEnvStep,X       ; 8B13
    JMP UpdatePitchEnvelope     ; 8B16
B165_8B19:
    LDA SndPitchEnvLoopStep,X   ; 8B19
    STA SndPitchEnvStep,X       ; 8B1C
    JMP UpdatePitchEnvelope     ; 8B1F
B165_8B22:
    LDA #$FF                    ; 8B22
    STA SndPitchEnvDelay,X      ; 8B24
    RTS                         ; 8B27
RunSoundStream:
; bit 0 of the channel flags picks one of two command parsers for the stream
    LSR A                       ; 8B28
    BCC ParseCommandsFormat0    ; 8B29
    JMP ParseCommandsFormat1    ; 8B2B
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a table, other bytes are notes (same code as ParseCommandsFormat0 in other games)
    LDA SndCurChannel           ; 8B2E
    CMP #$03                    ; 8B31
    BEQ B165_8B5B               ; 8B33
    LDA (SndStreamPtr),Y        ; 8B35
    AND #$F0                    ; 8B37
    CMP #$C0                    ; 8B39
    BCS B165_8B40               ; 8B3B
    JMP StartNote               ; 8B3D
B165_8B40:
    AND #$30                    ; 8B40
    LSR A                       ; 8B42
    LSR A                       ; 8B43
    LSR A                       ; 8B44
    TAX                         ; 8B45
    LDA B165_9463,X             ; 8B46
    STA SndPtr                  ; 8B49
    INX                         ; 8B4B
    LDA B165_9463,X             ; 8B4C
    STA SndPtr+1                ; 8B4F
    LDX SndCurChannel           ; 8B51
    LDA (SndStreamPtr),Y        ; 8B54
    AND #$0F                    ; 8B56
    JMP (SndPtr)                ; 8B58
B165_8B5B:
    LDA (SndStreamPtr),Y        ; 8B5B
    AND #$F0                    ; 8B5D
    CMP #$F0                    ; 8B5F
    BNE B165_8B71               ; 8B61
    LDA (SndStreamPtr),Y        ; 8B63
    AND #$0F                    ; 8B65
    CMP #$0B                    ; 8B67
    BCS B165_8B6E               ; 8B69
    JMP SetNoteDuration         ; 8B6B
B165_8B6E:
    JMP RunStreamControl        ; 8B6E
B165_8B71:
    CMP #$E0                    ; 8B71
    BEQ B165_8BB7               ; 8B73
    CMP #$D0                    ; 8B75
    BEQ B165_8B7C               ; 8B77
    JMP SetNoteDuration         ; 8B79
B165_8B7C:
    LDA (SndStreamPtr),Y        ; 8B7C
    AND #$0F                    ; 8B7E
    STA SndChanTempo,X          ; 8B80
    LDA SndChanFlags,X          ; 8B83
    AND #$7F                    ; 8B86
    STA SndChanFlags,X          ; 8B88
    INY                         ; 8B8B
    JMP B165_8B5B               ; 8B8C
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA (SndStreamPtr),Y        ; 8B8F
    LSR A                       ; 8B91
    LSR A                       ; 8B92
    LSR A                       ; 8B93
    LSR A                       ; 8B94
    CMP #$0F                    ; 8B95
    BNE B165_8B9F               ; 8B97
    LDA #$0F                    ; 8B99
    STA SND_CHN                 ; 8B9B
    RTS                         ; 8B9E
B165_8B9F:
    CMP #$0C                    ; 8B9F
    BNE B165_8BA4               ; 8BA1
    RTS                         ; 8BA3
B165_8BA4:
    TAX                         ; 8BA4
    LDA SndChanFlags+3          ; 8BA5
    BMI B165_8BE2               ; 8BA8
    LDA B165_943D,X             ; 8BAA
    LDX SndCurChannel           ; 8BAD
    CMP #$37                    ; 8BB0
    BCS PlayDmcSample           ; 8BB2
    JMP PlayDrumSound           ; 8BB4
B165_8BB7:
    LDA SndChanFlags,X          ; 8BB7
    ORA #$80                    ; 8BBA
    STA SndChanFlags,X          ; 8BBC
    LDA (SndStreamPtr),Y        ; 8BBF
    AND #$0F                    ; 8BC1
    CMP #$04                    ; 8BC3
    BNE B165_8BD0               ; 8BC5
    LDA #$03                    ; 8BC7
    STA SndDrumKitOffset        ; 8BC9
B165_8BCC:
    INY                         ; 8BCC
    JMP B165_8B5B               ; 8BCD
B165_8BD0:
    CMP #$03                    ; 8BD0
    BNE B165_8BD9               ; 8BD2
    LDA #$0F                    ; 8BD4
    STA SndDrumKitOffset        ; 8BD6
B165_8BD9:
    BNE B165_8BCC               ; 8BD9
    LDA #$1B                    ; 8BDB
    STA SndDrumKitOffset        ; 8BDD
    BNE B165_8BCC               ; 8BE0
B165_8BE2:
    TXA                         ; 8BE2
    CLC                         ; 8BE3
    ADC SndDrumKitOffset        ; 8BE4
    BNE B165_8BF2               ; 8BE7
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 8BE9
    SBC #$35                    ; 8BEA
    STA SndCurSound             ; 8BEC
    LDA SndCurSound             ; 8BEF
B165_8BF2:
    ASL A                       ; 8BF2
    ASL A                       ; 8BF3
    TAX                         ; 8BF4
    LDA #$0F                    ; 8BF5
    STA SND_CHN                 ; 8BF7
    LDA B165_9691,X             ; 8BFA
    STA DMC_FREQ                ; 8BFD
    LDA B165_9692,X             ; 8C00
    STA DMC_RAW                 ; 8C03
    LDA B165_9693,X             ; 8C06
    STA DMC_START               ; 8C09
    LDA B165_9694,X             ; 8C0C
    STA DMC_LEN                 ; 8C0F
    LDA #$1F                    ; 8C12
    STA SND_CHN                 ; 8C14
    LDX #$03                    ; 8C17
    RTS                         ; 8C19
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA notes, $FB-$FF flow commands, high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games)
    LDA (SndStreamPtr),Y        ; 8C1A
    CMP #$E6                    ; 8C1C
    BCS B165_8C23               ; 8C1E
    JMP B165_8C38               ; 8C20
B165_8C23:
    CMP #$F0                    ; 8C23
    BCC B165_8C34               ; 8C25
    AND #$0F                    ; 8C27
    CMP #$0B                    ; 8C29
    BCC B165_8C30               ; 8C2B
    JMP RunStreamControl        ; 8C2D
B165_8C30:
    LDA (SndStreamPtr),Y        ; 8C30
    BNE B165_8C38               ; 8C32
B165_8C34:
    CPX #$05                    ; 8C34
    BEQ B165_8C38               ; 8C36
B165_8C38:
    AND #$F0                    ; 8C38
    CMP #$00                    ; 8C3A
    BNE B165_8CB1               ; 8C3C
    LDA (SndStreamPtr),Y        ; 8C3E
    AND #$0F                    ; 8C40
    BNE B165_8C47               ; 8C42
    JMP B165_8CB1               ; 8C44
B165_8C47:
    STA SndChanTempo,X          ; 8C47
    LDA SndChanFlags,X          ; 8C4A
    AND #$F9                    ; 8C4D
    STA SndChanFlags,X          ; 8C4F
    INY                         ; 8C52
    LDA (SndStreamPtr),Y        ; 8C53
    CPX #$02                    ; 8C55
    BEQ B165_8C9F               ; 8C57
    CPX #$05                    ; 8C59
    BNE B165_8C65               ; 8C5B
    LDA #$30                    ; 8C5D
    STA SndChanDuty,X           ; 8C5F
    JMP B165_8CA9               ; 8C62
B165_8C65:
    STA SndChanDuty,X           ; 8C65
    INY                         ; 8C68
    LDA (SndStreamPtr),Y        ; 8C69
    CMP #$88                    ; 8C6B
    BEQ B165_8C92               ; 8C6D
    LDA SndChanFlags,X          ; 8C6F
    ORA #$80                    ; 8C72
    STA SndChanFlags,X          ; 8C74
    LDA (SndStreamPtr),Y        ; 8C77
B165_8C79:
    CPX #$04                    ; 8C79
    BNE B165_8C80               ; 8C7B
    STA SndSweepCh4             ; 8C7D
B165_8C80:
    JSR GetChannelRegister      ; 8C80
    BCS B165_8C8B               ; 8C83
    STA SQ1_SWEEP,X             ; 8C85
    JSR SoundRegisterDelay      ; 8C88
B165_8C8B:
    LDX SndCurChannel           ; 8C8B
    INY                         ; 8C8E
B165_8C8F:
    JMP ParseCommandsFormat1    ; 8C8F
B165_8C92:
    LDA SndChanFlags,X          ; 8C92
    AND #$7F                    ; 8C95
    STA SndChanFlags,X          ; 8C97
    LDA #$7F                    ; 8C9A
    JMP B165_8C79               ; 8C9C
B165_8C9F:
    STA TRI_LINEAR              ; 8C9F
    JSR SoundRegisterDelay      ; 8CA2
    INY                         ; 8CA5
    JMP ParseCommandsFormat1    ; 8CA6
B165_8CA9:
    CMP #$00                    ; 8CA9
    BNE B165_8C8F               ; 8CAB
    INY                         ; 8CAD
    JMP ParseCommandsFormat1    ; 8CAE
B165_8CB1:
    CPX #$05                    ; 8CB1
    BNE B165_8CBC               ; 8CB3
    LDA (SndStreamPtr),Y        ; 8CB5
    CMP #$10                    ; 8CB7
    BNE B165_8CBC               ; 8CB9
    INY                         ; 8CBB
B165_8CBC:
    LDA SndChanTempo,X          ; 8CBC
    STA SndNoteTimer,X          ; 8CBF
    LDA (SndStreamPtr),Y        ; 8CC2
    CPX #$02                    ; 8CC4
    BEQ B165_8CEB               ; 8CC6
    LSR A                       ; 8CC8
    LSR A                       ; 8CC9
    LSR A                       ; 8CCA
    LSR A                       ; 8CCB
    STA SndNoteLevel,X          ; 8CCC
    CPX #$05                    ; 8CCF
    BEQ B165_8CDD               ; 8CD1
    LDA SndChanDuty,X           ; 8CD3
    AND #$10                    ; 8CD6
    BEQ B165_8D07               ; 8CD8
    LDA SndNoteLevel,X          ; 8CDA
B165_8CDD:
    ORA SndChanDuty,X           ; 8CDD
B165_8CE0:
    JSR GetChannelRegister      ; 8CE0
    BCS B165_8CEB               ; 8CE3
    STA SQ1_VOL,X               ; 8CE5
    JSR SoundRegisterDelay      ; 8CE8
B165_8CEB:
    LDX SndCurChannel           ; 8CEB
    LDA (SndStreamPtr),Y        ; 8CEE
    AND #$0F                    ; 8CF0
    CPX #$05                    ; 8CF2
    BEQ B165_8CFF               ; 8CF4
    STA SndPeriod+1             ; 8CF6
    LDA (SndStreamPtr),Y        ; 8CF8
    BEQ B165_8CFF               ; 8CFA
    INY                         ; 8CFC
    LDA (SndStreamPtr),Y        ; 8CFD
B165_8CFF:
    STA SndPeriod               ; 8CFF
    JSR WriteChannelPeriod      ; 8D01
    JMP SaveStreamPointer       ; 8D04
B165_8D07:
    LDA SndChanDuty,X           ; 8D07
    JMP B165_8CE0               ; 8D0A
StartTriangleNote:
; sound driver: triangle linear counter from the channel setting and the command's low nibble (same code as StartTriangleNote in other games)
    LDA (SndStreamPtr),Y        ; 8D0D
    AND #$0F                    ; 8D0F
    TAX                         ; 8D11
    INX                         ; 8D12
    LDA #$00                    ; 8D13
    STA SndTriangleTick         ; 8D15
    LDA SndNoteLevel+2          ; 8D18
    STA SndPtr                  ; 8D1B
    BEQ B165_8D36               ; 8D1D
    CMP #$80                    ; 8D1F
    BCS B165_8D4D               ; 8D21
    INC SndPtr                  ; 8D23
    LDA SndPtr                  ; 8D25
B165_8D27:
    DEX                         ; 8D27
    BEQ B165_8D32               ; 8D28
    CLC                         ; 8D2A
    ADC SndPtr                  ; 8D2B
    BCS B165_8D36               ; 8D2D
    JMP B165_8D27               ; 8D2F
B165_8D32:
    CMP #$80                    ; 8D32
    BCC B165_8D38               ; 8D34
B165_8D36:
    LDA #$90                    ; 8D36
B165_8D38:
    STA TRI_LINEAR              ; 8D38
    JSR SoundRegisterDelay      ; 8D3B
    STA SndTriLinear            ; 8D3E
    LDX SndCurChannel           ; 8D41
    LDA SndChanMode,X           ; 8D44
    BPL B165_8D4A               ; 8D47
    RTS                         ; 8D49
B165_8D4A:
    JMP SetNotePeriod           ; 8D4A
B165_8D4D:
    SEC                         ; 8D4D
    SBC #$80                    ; 8D4E
    JMP B165_8D38               ; 8D50
B165_8D53:
    LDA #$01                    ; 8D53
    STA SndVolEnvDelay,X        ; 8D55
    LDA SndNoteLevel,X          ; 8D58
    JSR SetChannelVolume        ; 8D5B
    LDA SndVolEnvelope,X        ; 8D5E
    AND #$0F                    ; 8D61
    STA SndVolEnvStep,X         ; 8D63
    LDA SndChanFlags,X          ; 8D66
    AND #$BB                    ; 8D69
    ORA #$02                    ; 8D6B
    STA SndChanFlags,X          ; 8D6D
    LDA SndChanMode,X           ; 8D70
    AND #$DF                    ; 8D73
    STA SndChanMode,X           ; 8D75
    JMP SetNotePeriod           ; 8D78
SetAltDutyFlagFromBit0:
; sound driver: bit 5 of the channel flags = bit 0 of the channel's envelope byte (same code as SetAltDutyFlagFromBit0 in other games)
    LDA SndChanMode,X           ; 8D7B
    AND #$DF                    ; 8D7E
    STA SndChanMode,X           ; 8D80
    LDA SndAltDuty,X            ; 8D83
    LSR A                       ; 8D86
    BCC B165_8D91               ; 8D87
    LDA SndChanMode,X           ; 8D89
    ORA #$20                    ; 8D8C
    STA SndChanMode,X           ; 8D8E
B165_8D91:
    RTS                         ; 8D91
B165_8D92:
    AND #$7F                    ; 8D92
    STA SndScratch              ; 8D94
    TXA                         ; 8D96
    SEC                         ; 8D97
    SBC SndScratch              ; 8D98
    BCS B165_8E04               ; 8D9A
    SEC                         ; 8D9C
    SBC #$E8                    ; 8D9D
    TAX                         ; 8D9F
    LDA B165_946B,X             ; 8DA0
    STA SndPeriod               ; 8DA3
    INX                         ; 8DA5
    LDA B165_946B,X             ; 8DA6
    STA SndPeriod+1             ; 8DA9
    JMP B165_8E10               ; 8DAB
StartNote:
; note command: duration (SetNoteDuration), envelope restart, period from the note table shifted by the octave, written by WriteChannelPeriod
    JSR SetNoteDuration         ; 8DAE
    CPX #$02                    ; 8DB1
    BNE B165_8DB8               ; 8DB3
    JMP StartTriangleNote       ; 8DB5
B165_8DB8:
    JSR SetAltDutyFlagFromBit0  ; 8DB8
    LDA SndVolEnvelope,X        ; 8DBB
    BMI B165_8D53               ; 8DBE
    LDA #$00                    ; 8DC0
    STA SndVolumeDrop,X         ; 8DC2
    STA SndVolEnvStep,X         ; 8DC5
    STA SndVolEnvLoopStep,X     ; 8DC8
    STA SndVolEnvLoopCount,X    ; 8DCB
    STA SndVolEnvDelay,X        ; 8DCE
    INC SndVolEnvDelay,X        ; 8DD1
    STY SndScratch              ; 8DD4
    JSR StepVolumeEnvelope      ; 8DD6
    LDY SndScratch              ; 8DD9
    LDA SndChanFlags,X          ; 8DDB
    AND #$B9                    ; 8DDE
    STA SndChanFlags,X          ; 8DE0
    LDA SndChanMode,X           ; 8DE3
    AND #$DF                    ; 8DE6
    STA SndChanMode,X           ; 8DE8
SetNotePeriod:
; sound driver: period from the note table (high nibble of the command, transposed, octave shift) to the channel and the APU (same code as SetNotePeriod in other games)
    LDA (SndStreamPtr),Y        ; 8DEB
    AND #$F0                    ; 8DED
    LSR A                       ; 8DEF
    LSR A                       ; 8DF0
    LSR A                       ; 8DF1
    TAX                         ; 8DF2
    TYA                         ; 8DF3
    PHA                         ; 8DF4
    LDY SndCurChannel           ; 8DF5
    LDA SndTranspose,Y          ; 8DF8
    BEQ B165_8E05               ; 8DFB
    BMI B165_8D92               ; 8DFD
    TXA                         ; 8DFF
    CLC                         ; 8E00
    ADC SndTranspose,Y          ; 8E01
B165_8E04:
    TAX                         ; 8E04
B165_8E05:
    LDA B165_9483,X             ; 8E05
    STA SndPeriod               ; 8E08
    INX                         ; 8E0A
    LDA B165_9483,X             ; 8E0B
    STA SndPeriod+1             ; 8E0E
B165_8E10:
    PLA                         ; 8E10
    TAY                         ; 8E11
    LDX SndCurChannel           ; 8E12
    LDA SndOctave,X             ; 8E15
    TAX                         ; 8E18
B165_8E19:
    CPX #$05                    ; 8E19
    BEQ B165_8E24               ; 8E1B
    LSR SndPeriod+1             ; 8E1D
    ROR SndPeriod               ; 8E1F
    INX                         ; 8E21
    BNE B165_8E19               ; 8E22
B165_8E24:
    LDX SndCurChannel           ; 8E24
    LDA SndPeriod               ; 8E27
    STA SndNotePeriodLo,X       ; 8E29
    LDA SndPeriod+1             ; 8E2C
    STA SndNotePeriodHi,X       ; 8E2E
    CPX #$02                    ; 8E31
    BEQ B165_8E50               ; 8E33
    LDA SndEchoMode,X           ; 8E35
    BMI B165_8E3D               ; 8E38
    JSR StorePeriodHistory      ; 8E3A
B165_8E3D:
    LDA SndChanMode,X           ; 8E3D
    AND #$10                    ; 8E40
    BEQ B165_8E50               ; 8E42
    LDA SndPitchEnvDelaySet,X   ; 8E44
    BNE B165_8E50               ; 8E47
    TYA                         ; 8E49
    PHA                         ; 8E4A
    JSR UpdatePitchEnvelope     ; 8E4B
    PLA                         ; 8E4E
    TAY                         ; 8E4F
B165_8E50:
    JSR WriteChannelPeriod      ; 8E50
    JMP SaveStreamPointer       ; 8E53
WriteChannelPeriod:
; period to the channel's period registers (the high byte only when it changed)
    CPX #$05                    ; 8E56
    BEQ WritePeriodRegisters    ; 8E58
    JSR ApplyPitchOffset        ; 8E5A
    CPX #$02                    ; 8E5D
    BEQ WritePeriodRegisters    ; 8E5F
    LDA SndChanMode,X           ; 8E61
    AND #$10                    ; 8E64
    BEQ B165_8E70               ; 8E66
    LDA SndPitchEnvDelay,X      ; 8E68
    CMP #$FF                    ; 8E6B
    BNE B165_8E70               ; 8E6D
    RTS                         ; 8E6F
B165_8E70:
    LDA SndPeriod+1             ; 8E70
    CMP SndPeriodHiLast,X       ; 8E72
    BNE B165_8E89               ; 8E75
    LDA SndChanFlags,X          ; 8E77
    AND #$81                    ; 8E7A
    CMP #$81                    ; 8E7C
    BEQ WritePeriodRegisters    ; 8E7E
    LDA SndChanDuty,X           ; 8E80
    AND #$10                    ; 8E83
    BNE B165_8E99               ; 8E85
WritePeriodRegisters:
; sound driver: the channel's period (high byte with $08, low byte) to its APU timer registers, keeping copies, without the checks of WriteChannelPeriod (its second entry); used by the period-history replay
    LDA SndPeriod+1             ; 8E87
B165_8E89:
    STA SndPeriodHiLast,X       ; 8E89
    ORA #$08                    ; 8E8C
    JSR GetChannelRegister      ; 8E8E
    BCS B165_8E99               ; 8E91
    STA SQ1_HI,X                ; 8E93
    JSR SoundRegisterDelay      ; 8E96
B165_8E99:
    LDA SndPeriod               ; 8E99
    LDX SndCurChannel           ; 8E9B
    CPX #$02                    ; 8E9E
    BCS B165_8EA5               ; 8EA0
    STA SndPeriodLoLast,X       ; 8EA2
B165_8EA5:
    JSR GetChannelRegister      ; 8EA5
    BCS B165_8EB0               ; 8EA8
    STA SQ1_LO,X                ; 8EAA
    JSR SoundRegisterDelay      ; 8EAD
B165_8EB0:
    LDX SndCurChannel           ; 8EB0
    RTS                         ; 8EB3
StorePeriodHistory:
; sound driver: the period into the channel's 4-entry history ring (same code as StorePeriodHistory in other games)
    STY SndPtr                  ; 8EB4
    LDA SndPeriodHistIndex,X    ; 8EB6
    CPX #$01                    ; 8EB9
    BNE B165_8EBF               ; 8EBB
    ORA #$04                    ; 8EBD
B165_8EBF:
    TAY                         ; 8EBF
    LDA SndPeriod+1             ; 8EC0
    STA SndPeriodHistHi,Y       ; 8EC2
    LDA SndPeriod               ; 8EC5
    STA SndPeriodHistLo,Y       ; 8EC7
    LDA SndEchoMode,X           ; 8ECA
    AND #$40                    ; 8ECD
    BEQ B165_8EEC               ; 8ECF
    LDA SndEchoMode,X           ; 8ED1
    AND #$BF                    ; 8ED4
    STA SndEchoMode,X           ; 8ED6
    LDA #$03                    ; 8ED9
    STA SndScratch              ; 8EDB
B165_8EDD:
    INY                         ; 8EDD
    LDA SndPeriod+1             ; 8EDE
    STA SndPeriodHistHi,Y       ; 8EE0
    LDA SndPeriod               ; 8EE3
    STA SndPeriodHistLo,Y       ; 8EE5
    DEC SndScratch              ; 8EE8
    BNE B165_8EDD               ; 8EEA
B165_8EEC:
    LDY SndPtr                  ; 8EEC
    INC SndPeriodHistIndex,X    ; 8EEE
    LDA SndPeriodHistIndex,X    ; 8EF1
    AND #$03                    ; 8EF4
    STA SndPeriodHistIndex,X    ; 8EF6
    RTS                         ; 8EF9
ApplyPitchOffset:
; adds the channel's pitch offset (bit 7 picks the direction) to the period being written
    LDA SndPeriodOffset,X       ; 8EFA
    STA SndPtr                  ; 8EFD
    BEQ B165_8F12               ; 8EFF
    BPL B165_8F13               ; 8F01
    AND #$7F                    ; 8F03
    STA SndPtr                  ; 8F05
    LDA SndPeriod               ; 8F07
    CLC                         ; 8F09
    ADC SndPtr                  ; 8F0A
    STA SndPeriod               ; 8F0C
    BCC B165_8F12               ; 8F0E
    INC SndPeriod+1             ; 8F10
B165_8F12:
    RTS                         ; 8F12
B165_8F13:
    LDA SndPeriod               ; 8F13
    SEC                         ; 8F15
    SBC SndPtr                  ; 8F16
    STA SndPeriod               ; 8F18
    BCS B165_8F1E               ; 8F1A
    DEC SndPeriod+1             ; 8F1C
B165_8F1E:
    RTS                         ; 8F1E
B165_8F1F:
    JSR SaveStreamPointer       ; 8F1F
    DEY                         ; 8F22
    JMP PlayDrumNote            ; 8F23
SetNoteDuration:
; note time = the channel's base length times the command's low nibble; sets the release time
    LDA (SndStreamPtr),Y        ; 8F26
    AND #$0F                    ; 8F28
SetNoteLength:
; sound driver: note length = the channel's base length times A, plus the release point for the squares (same code as SetNoteLength in other games)
    STA SndPtr                  ; 8F2A
    BEQ B165_8F3B               ; 8F2C
    LDA SndChanTempo,X          ; 8F2E
B165_8F31:
    CLC                         ; 8F31
    ADC SndChanTempo,X          ; 8F32
    DEC SndPtr                  ; 8F35
    BNE B165_8F31               ; 8F37
    BEQ B165_8F3E               ; 8F39
B165_8F3B:
    LDA SndChanTempo,X          ; 8F3B
B165_8F3E:
    STA SndNoteTimer,X          ; 8F3E
    CPX #$02                    ; 8F41
    BCS B165_8F60               ; 8F43
    LDA SndChanMode,X           ; 8F45
    AND #$10                    ; 8F48
    BEQ B165_8F60               ; 8F4A
    LDA SndPitchEnvDelaySet,X   ; 8F4C
    STA SndPitchEnvDelay,X      ; 8F4F
    INC SndPitchEnvDelay,X      ; 8F52
    LDA #$00                    ; 8F55
    STA SndPitchEnvStep,X       ; 8F57
    STA SndPitchEnvLoopCount,X  ; 8F5A
    STA SndPitchEnvLoopStep,X   ; 8F5D
B165_8F60:
    CPX #$02                    ; 8F60
    BEQ B165_8F76               ; 8F62
    CPX #$03                    ; 8F64
    BEQ B165_8F1F               ; 8F66
    LDA SndReleaseFraction,X    ; 8F68
    JSR ScaleNoteTime           ; 8F6B
    STA SndReleaseTime,X        ; 8F6E
    LDA #$01                    ; 8F71
    STA SndFadeTimer,X          ; 8F73
B165_8F76:
    RTS                         ; 8F76
ScaleNoteTime:
; (note time times the low nibble of A) divided by 16
    AND #$0F                    ; 8F77
    STA SndPtr                  ; 8F79
    LDA #$00                    ; 8F7B
    STA SndScratch              ; 8F7D
    STA SndScratch+1            ; 8F7F
B165_8F81:
    DEC SndPtr                  ; 8F81
    BMI B165_8F93               ; 8F83
    CLC                         ; 8F85
    LDA SndNoteTimer,X          ; 8F86
    ADC SndScratch              ; 8F89
    STA SndScratch              ; 8F8B
    BCC B165_8F81               ; 8F8D
    INC SndScratch+1            ; 8F8F
    BNE B165_8F81               ; 8F91
B165_8F93:
    ASL A                       ; 8F93
    ROL SndScratch+1            ; 8F94
    ASL A                       ; 8F96
    ROL SndScratch+1            ; 8F97
    ASL A                       ; 8F99
    ROL SndScratch+1            ; 8F9A
    ASL A                       ; 8F9C
    ROL SndScratch+1            ; 8F9D
    LDA SndScratch+1            ; 8F9F
    RTS                         ; 8FA1
GetChannelRegister:
; X = APU register offset of channel X (from a table); carry set when channel 0 is overridden by channel 4
    PHA                         ; 8FA2
    CPX #$00                    ; 8FA3
    BEQ B165_8FAE               ; 8FA5
B165_8FA7:
    CLC                         ; 8FA7
B165_8FA8:
    LDA B165_9449,X             ; 8FA8
    TAX                         ; 8FAB
    PLA                         ; 8FAC
    RTS                         ; 8FAD
B165_8FAE:
    LDA SndChanSound+4          ; 8FAE
    BEQ B165_8FA7               ; 8FB1
    SEC                         ; 8FB3
    BNE B165_8FA8               ; 8FB4
B165_8FB6:
    JSR SetNoteLength           ; 8FB6
    LDA #$00                    ; 8FB9
    CPX #$02                    ; 8FBB
    BNE B165_8FC5               ; 8FBD
    JSR SilenceTriangle         ; 8FBF
    JMP B165_8FD2               ; 8FC2
B165_8FC5:
    LDA #$30                    ; 8FC5
    JSR GetChannelRegister      ; 8FC7
    BCS B165_8FD2               ; 8FCA
    STA SQ1_VOL,X               ; 8FCC
    JSR SoundRegisterDelay      ; 8FCF
B165_8FD2:
    LDX SndCurChannel           ; 8FD2
    LDA SndChanFlags,X          ; 8FD5
    ORA #$40                    ; 8FD8
    STA SndChanFlags,X          ; 8FDA
    JMP SaveStreamPointer       ; 8FDD
B165_8FE0:
    STA SndChanTempo,X          ; 8FE0
    INY                         ; 8FE3
    LDA (SndStreamPtr),Y        ; 8FE4
    CPX #$02                    ; 8FE6
    BEQ B165_903F               ; 8FE8
    AND #$F0                    ; 8FEA
    STA SndChanDuty,X           ; 8FEC
    LDA (SndStreamPtr),Y        ; 8FEF
    AND #$0F                    ; 8FF1
    STA SndNoteLevel,X          ; 8FF3
    INY                         ; 8FF6
    LDA (SndStreamPtr),Y        ; 8FF7
    AND #$40                    ; 8FF9
    BNE B165_9002               ; 8FFB
    LDA (SndStreamPtr),Y        ; 8FFD
    JMP B165_900E               ; 8FFF
B165_9002:
    LDA SndChanMode,X           ; 9002
    ORA #$80                    ; 9005
    STA SndChanMode,X           ; 9007
    LDA (SndStreamPtr),Y        ; 900A
    AND #$BF                    ; 900C
B165_900E:
    STA SndVolEnvelope,X        ; 900E
    BPL B165_9017               ; 9011
    LDA #$00                    ; 9013
    BEQ B165_901A               ; 9015
B165_9017:
    LDA SndNoteLevel,X          ; 9017
B165_901A:
    STA SndVolumeLimit,X        ; 901A
    INY                         ; 901D
B165_901E:
    LDA (SndStreamPtr),Y        ; 901E
    AND #$0F                    ; 9020
    STA SndReleaseFraction,X    ; 9022
    LDA (SndStreamPtr),Y        ; 9025
    LSR A                       ; 9027
    LSR A                       ; 9028
    LSR A                       ; 9029
    LSR A                       ; 902A
    STA SndFadeRate,X           ; 902B
    LDA SndFadeRate,X           ; 902E
    BNE B165_9038               ; 9031
    LDA #$01                    ; 9033
    STA SndFadeRate,X           ; 9035
B165_9038:
    STA SndFadeTimer,X          ; 9038
    INY                         ; 903B
    JMP ParseCommandsFormat0    ; 903C
B165_903F:
    STA SndNoteLevel+2          ; 903F
    INY                         ; 9042
    JMP ParseCommandsFormat0    ; 9043
B165_9046:
    STA SndPtr                  ; 9046
    LDA SndChanMode,X           ; 9048
    AND #$7F                    ; 904B
    STA SndChanMode,X           ; 904D
    LDA SndPtr                  ; 9050
    CMP #$06                    ; 9052
    BCS B165_905D               ; 9054
    STA SndOctave,X             ; 9056
    INY                         ; 9059
    JMP ParseCommandsFormat0    ; 905A
B165_905D:
    AND #$0F                    ; 905D
    SEC                         ; 905F
    SBC #$06                    ; 9060
    ASL A                       ; 9062
    TAX                         ; 9063
    LDA B165_9075,X             ; 9064
    STA SndPtr                  ; 9067
    INX                         ; 9069
    LDA B165_9075,X             ; 906A
    STA SndPtr+1                ; 906D
    LDX SndCurChannel           ; 906F
    JMP (SndPtr)                ; 9072
B165_9075:
; data region $2CB075-$2CB088 (table): sound command jump table: 10 words, index (command & $0F) - 6 for $E6-$EF (code at $905D)
    .addr B165_9089             ; 9075
    .addr B165_90A0             ; 9077
    .addr B165_90B2             ; 9079
    .addr B165_90B6             ; 907B
    .addr B165_90E8             ; 907D
    .addr B165_90FB             ; 907F
    .addr B165_914B             ; 9081
    .addr B165_917B             ; 9083
    .addr B165_9188             ; 9085
    .addr B165_917B             ; 9087
B165_9089:
; data region $2CB089-$2CB0B5 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $905D
    INY                         ; 9089
    LDA (SndStreamPtr),Y        ; 908A
    STA SndChanTempo,X          ; 908C
    LDA SndChanMode,X           ; 908F
    BPL B165_909C               ; 9092
    LDA SndChanTempo,X          ; 9094
    AND #$0F                    ; 9097
    STA SndChanTempo,X          ; 9099
B165_909C:
    INY                         ; 909C
    JMP ParseCommandsFormat0    ; 909D
B165_90A0:
    INY                         ; 90A0
    LDA (SndStreamPtr),Y        ; 90A1
    STA SndVolEnvelope,X        ; 90A3
    LDA SndChanMode,X           ; 90A6
    AND #$7F                    ; 90A9
    STA SndChanMode,X           ; 90AB
    INY                         ; 90AE
    JMP ParseCommandsFormat0    ; 90AF
B165_90B2:
    INY                         ; 90B2
    JMP B165_901E               ; 90B3
B165_90B6:
    INY                         ; 90B6
    LDA (SndStreamPtr),Y        ; 90B7
    BEQ B165_90D0               ; 90B9
    AND #$0F                    ; 90BB
    BEQ B165_90E0               ; 90BD
    LDA (SndStreamPtr),Y        ; 90BF
    STA SndAltDuty,X            ; 90C1
    LDA SndChanMode,X           ; 90C4
    ORA #$20                    ; 90C7
    STA SndChanMode,X           ; 90C9
B165_90CC:
    INY                         ; 90CC
    JMP ParseCommandsFormat0    ; 90CD
B165_90D0:
    LDA SndChanMode,X           ; 90D0
    AND #$DF                    ; 90D3
    STA SndChanMode,X           ; 90D5
    LDA #$00                    ; 90D8
    STA SndAltDuty,X            ; 90DA
    JMP B165_90CC               ; 90DD
B165_90E0:
    LDA (SndStreamPtr),Y        ; 90E0
    STA SndChanDuty,X           ; 90E2
    JMP B165_90CC               ; 90E5
B165_90E8:
    INY                         ; 90E8
    LDA (SndStreamPtr),Y        ; 90E9
    BMI B165_90F5               ; 90EB
    ASL A                       ; 90ED
B165_90EE:
    STA SndTranspose,X          ; 90EE
    INY                         ; 90F1
    JMP ParseCommandsFormat0    ; 90F2
B165_90F5:
    ASL A                       ; 90F5
    ORA #$80                    ; 90F6
    JMP B165_90EE               ; 90F8
B165_90FB:
; data region $2CB0FB-$2CB196 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $905D
    INY                         ; 90FB
    LDA (SndStreamPtr),Y        ; 90FC
    BEQ B165_913F               ; 90FE
    SEC                         ; 9100
    SBC #$50                    ; 9101
    STA SndPitchEnvelope,X      ; 9103
    LDA SndChanMode,X           ; 9106
    ORA #$10                    ; 9109
    STA SndChanMode,X           ; 910B
    INY                         ; 910E
    LDA (SndStreamPtr),Y        ; 910F
    AND #$F0                    ; 9111
    LSR A                       ; 9113
    LSR A                       ; 9114
    LSR A                       ; 9115
    LSR A                       ; 9116
    CMP #$00                    ; 9117
    BEQ B165_9131               ; 9119
    STA SndPtr                  ; 911B
    DEC SndPtr                  ; 911D
    BEQ B165_912E               ; 911F
    LDA SndChanTempo,X          ; 9121
    CLC                         ; 9124
B165_9125:
    ADC SndChanTempo,X          ; 9125
    DEC SndPtr                  ; 9128
    BNE B165_9125               ; 912A
    BEQ B165_9131               ; 912C
B165_912E:
    LDA SndChanTempo,X          ; 912E
B165_9131:
    STA SndPitchEnvDelaySet,X   ; 9131
    LDA (SndStreamPtr),Y        ; 9134
    AND #$0F                    ; 9136
    STA SndPitchEnvScale,X      ; 9138
    INY                         ; 913B
    JMP ParseCommandsFormat0    ; 913C
B165_913F:
    LDA SndChanMode,X           ; 913F
    AND #$EF                    ; 9142
    STA SndChanMode,X           ; 9144
    INY                         ; 9147
    JMP ParseCommandsFormat0    ; 9148
B165_914B:
    INY                         ; 914B
    LDA SndChanMode,X           ; 914C
    BPL B165_9159               ; 914F
    LDA (SndStreamPtr),Y        ; 9151
    AND #$0F                    ; 9153
    BEQ B165_9174               ; 9155
    BNE B165_915D               ; 9157
B165_9159:
    LDA (SndStreamPtr),Y        ; 9159
    BEQ B165_9174               ; 915B
B165_915D:
    CMP #$04                    ; 915D
    BCC B165_9166               ; 915F
    SEC                         ; 9161
    SBC #$03                    ; 9162
    ORA #$10                    ; 9164
B165_9166:
    ORA #$40                    ; 9166
    STA SndEchoMode,X           ; 9168
    LDA #$00                    ; 916B
    STA SndPeriodHistIndex,X    ; 916D
B165_9170:
    INY                         ; 9170
    JMP ParseCommandsFormat0    ; 9171
B165_9174:
    LDA #$80                    ; 9174
    STA SndEchoMode,X           ; 9176
    BNE B165_9170               ; 9179
B165_917B:
    INY                         ; 917B
    LDA (SndStreamPtr),Y        ; 917C
    STA SndPeriodOffset,X       ; 917E
    LDA SndChanFlags,X          ; 9181
    INY                         ; 9184
    JMP ParseCommandsFormat0    ; 9185
B165_9188:
    INY                         ; 9188
    LDA (SndStreamPtr),Y        ; 9189
    STA SndFrameDivider         ; 918B
    LDA #$00                    ; 918E
    STA SndFrameDivCount        ; 9190
    INY                         ; 9193
    JMP ParseCommandsFormat0    ; 9194
B165_9197:
    LDA SndLoopStartLo,X        ; 9197
    STA SndStreamLo,X           ; 919A
    LDA SndLoopStartHi,X        ; 919D
    STA SndStreamHi,X           ; 91A0
    JMP B165_91D9               ; 91A3
B165_91A6:
    INY                         ; 91A6
    LDA (SndStreamPtr),Y        ; 91A7
    CMP #$FF                    ; 91A9
    BNE B165_91CF               ; 91AB
    INY                         ; 91AD
    LDA (SndStreamPtr),Y        ; 91AE
    STA SndStreamLo,X           ; 91B0
    STA SndPtr                  ; 91B3
    INY                         ; 91B5
    LDA (SndStreamPtr),Y        ; 91B6
    STA SndStreamHi,X           ; 91B8
    STA SndStreamPtr+1          ; 91BB
    LDA SndPtr                  ; 91BD
    STA SndStreamPtr            ; 91BF
    LDY #$00                    ; 91C1
B165_91C3:
    LDA SndChanFlags,X          ; 91C3
    LSR A                       ; 91C6
    BCS B165_91CC               ; 91C7
    JMP ParseCommandsFormat0    ; 91C9
B165_91CC:
    JMP ParseCommandsFormat1    ; 91CC
B165_91CF:
    INC SndLoopCount,X          ; 91CF
    CMP SndLoopCount,X          ; 91D2
    BEQ B165_91E7               ; 91D5
    BCS B165_9197               ; 91D7
B165_91D9:
    LDY #$00                    ; 91D9
    LDA SndStreamLo,X           ; 91DB
    STA SndStreamPtr            ; 91DE
    LDA SndStreamHi,X           ; 91E0
    STA SndStreamPtr+1          ; 91E3
    BNE B165_91C3               ; 91E5
B165_91E7:
    LDA #$00                    ; 91E7
    STA SndLoopCount,X          ; 91E9
    LDA SndChanFlags,X          ; 91EC
    AND #$F7                    ; 91EF
    STA SndChanFlags,X          ; 91F1
    INY                         ; 91F4
    TYA                         ; 91F5
    CLC                         ; 91F6
    ADC SndStreamPtr            ; 91F7
    STA SndStreamPtr            ; 91F9
    LDA #$00                    ; 91FB
    TAY                         ; 91FD
    ADC SndStreamPtr+1          ; 91FE
    STA SndStreamPtr+1          ; 9200
    LDA SndChanFlags,X          ; 9202
    LSR A                       ; 9205
    BCS B165_920B               ; 9206
    JMP ParseCommandsFormat0    ; 9208
B165_920B:
    LDA SndChanFlags,X          ; 920B
    AND #$FB                    ; 920E
    STA SndChanFlags,X          ; 9210
    JMP ParseCommandsFormat1    ; 9213
RunStreamControl:
; stream commands $FB-$FF: loop start/count, call, return, end
    CMP #$0E                    ; 9216
    BEQ B165_91A6               ; 9218
    BCC B165_921F               ; 921A
    JMP EndSoundChannel         ; 921C
B165_921F:
    CMP #$0D                    ; 921F
    BEQ B165_925C               ; 9221
    CMP #$0C                    ; 9223
    BEQ B165_9250               ; 9225
    CMP #$0B                    ; 9227
    BEQ B165_9236               ; 9229
    LDA (SndStreamPtr),Y        ; 922B
    AND #$0F                    ; 922D
    STA SndVolumeLimit,X        ; 922F
    INY                         ; 9232
    JMP ParseCommandsFormat0    ; 9233
B165_9236:
    INY                         ; 9236
    TYA                         ; 9237
    CLC                         ; 9238
    ADC SndStreamPtr            ; 9239
    STA SndLoopStartLo,X        ; 923B
    LDA #$00                    ; 923E
    ADC SndStreamPtr+1          ; 9240
    STA SndLoopStartHi,X        ; 9242
    LDA SndChanFlags,X          ; 9245
    ORA #$08                    ; 9248
    STA SndChanFlags,X          ; 924A
    JMP RunSoundStream          ; 924D
B165_9250:
    INY                         ; 9250
    LDA SndChanFlags,X          ; 9251
    AND #$DF                    ; 9254
    STA SndChanFlags,X          ; 9256
    JMP RunSoundStream          ; 9259
B165_925C:
    LDA SndChanFlags,X          ; 925C
    AND #$20                    ; 925F
    BEQ B165_9266               ; 9261
    JMP B165_9284               ; 9263
B165_9266:
    JSR ReadStreamPointer       ; 9266
    INY                         ; 9269
    TYA                         ; 926A
    CLC                         ; 926B
    ADC SndStreamPtr            ; 926C
    STA SndReturnLo,X           ; 926E
    LDA #$00                    ; 9271
    TAY                         ; 9273
    ADC SndStreamPtr+1          ; 9274
    STA SndReturnHi,X           ; 9276
    LDA SndChanFlags,X          ; 9279
    ORA #$20                    ; 927C
    STA SndChanFlags,X          ; 927E
    JMP B165_91D9               ; 9281
B165_9284:
    LDA SndReturnLo,X           ; 9284
    STA SndStreamPtr            ; 9287
    LDA SndReturnHi,X           ; 9289
    STA SndStreamPtr+1          ; 928C
    LDA SndChanFlags,X          ; 928E
    AND #$DF                    ; 9291
    STA SndChanFlags,X          ; 9293
    LDY #$00                    ; 9296
    JMP RunSoundStream          ; 9298
EndSoundChannel:
; clears the channel's sound number and jumps through its end-handler table
    LDA SndChanSound,X          ; 929B
    STA SndScratch              ; 929E
    LDA #$00                    ; 92A0
    STA SndChanSound,X          ; 92A2
    TXA                         ; 92A5
    ASL A                       ; 92A6
    TAX                         ; 92A7
    LDA B165_9457,X             ; 92A8
    STA SndPtr                  ; 92AB
    INX                         ; 92AD
    LDA B165_9457,X             ; 92AE
    STA SndPtr+1                ; 92B1
    LDX SndCurChannel           ; 92B3
    JMP (SndPtr)                ; 92B6
B165_92B9:
    LDA #$30                    ; 92B9
    JSR GetChannelRegister      ; 92BB
    BCS B165_92C6               ; 92BE
    STA SQ1_VOL,X               ; 92C0
    JSR SoundRegisterDelay      ; 92C3
B165_92C6:
    LDX SndCurChannel           ; 92C6
    RTS                         ; 92C9
SilenceTriangle:
; SND_CHN $0B, triangle linear counter 0, SND_CHN $0F
    LDA #$0B                    ; 92CA
    STA SND_CHN                 ; 92CC
    LDA #$00                    ; 92CF
    STA TRI_LINEAR              ; 92D1
    LDA #$0F                    ; 92D4
    STA SND_CHN                 ; 92D6
    RTS                         ; 92D9
B165_92DA:
    LDX SndCurRegOffset         ; 92DA
    LDA #$30                    ; 92DD
    STA SQ1_VOL,X               ; 92DF
    JSR SoundRegisterDelay      ; 92E2
    LDA #$7F                    ; 92E5
    STA SQ1_SWEEP,X             ; 92E7
    JSR SoundRegisterDelay      ; 92EA
    LDA SndChanFlags+4          ; 92ED
    AND #$F9                    ; 92F0
    STA SndChanFlags+4          ; 92F2
    STX SndStoppedReg           ; 92F5
    LDA SndChanSound,X          ; 92F8
    BEQ B165_9303               ; 92FB
    LDY SndCurRegOffset         ; 92FD
    JSR RestoreMusicChannel     ; 9300
B165_9303:
    LDX SndCurChannel           ; 9303
    RTS                         ; 9306
B165_9307:
; data region $2CB307-$2CB30F (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $92A5
    LDA #$30                    ; 9307
    STA NOISE_VOL               ; 9309
    JSR SoundRegisterDelay      ; 930C
    RTS                         ; 930F
SaveStreamPointer:
; stores the stream position + Y + 1 as the channel's stream pointer
    INY                         ; 9310
    TYA                         ; 9311
    CLC                         ; 9312
    ADC SndStreamPtr            ; 9313
    STA SndStreamLo,X           ; 9315
    LDA #$00                    ; 9318
    ADC SndStreamPtr+1          ; 931A
    STA SndStreamHi,X           ; 931C
    RTS                         ; 931F
ReadStreamPointer:
; the next two stream bytes become the channel's stream pointer
    INY                         ; 9320
    LDA (SndStreamPtr),Y        ; 9321
    STA SndStreamLo,X           ; 9323
    INY                         ; 9326
    LDA (SndStreamPtr),Y        ; 9327
    STA SndStreamHi,X           ; 9329
    RTS                         ; 932C
SoundRegisterDelay:
; ten NOPs; called after every APU register write
    NOP                         ; 932D
    NOP                         ; 932E
    NOP                         ; 932F
    NOP                         ; 9330
    NOP                         ; 9331
    NOP                         ; 9332
    NOP                         ; 9333
    NOP                         ; 9334
    NOP                         ; 9335
    NOP                         ; 9336
    RTS                         ; 9337
UpdateSound:
; called by the NMI: CheckPowerAndIdle, then the sound request ($FF none, $FE stop all, otherwise StartSoundRequest), then UpdateSoundChannels
    JSR CheckPowerAndIdle       ; 9338
    LDA SndRequest              ; 933B
    CMP #$FF                    ; 933E
    BEQ B165_934E               ; 9340
    CMP #$FE                    ; 9342
    BEQ B165_9352               ; 9344
    JSR StartSoundRequest       ; 9346
    LDA #$FF                    ; 9349
    STA SndRequest              ; 934B
B165_934E:
    JSR UpdateSoundChannels     ; 934E
    RTS                         ; 9351
B165_9352:
    LDA #$00                    ; 9352
    STA SndChanSound            ; 9354
    STA SndChanSound+1          ; 9357
    STA SndChanSound+2          ; 935A
    STA SndChanSound+3          ; 935D
    STA SndChanSound+4          ; 9360
    STA SndChanSound+5          ; 9363
    JSR SilenceAPU              ; 9366
    JSR UpdateSoundChannels     ; 9369
    LDA #$FF                    ; 936C
    STA SndRequest              ; 936E
    RTS                         ; 9371
StartSoundRequest:
; the sound request through a table to StartSound
    LDY SndRequest              ; 9372
    LDA B165_971E,Y             ; 9375
    JSR StartSound              ; 9378
    RTS                         ; 937B
PlayDrumSound:
; sound driver: drum played as a sound effect: number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; Smart Monkey bank 0EC $8CFA
    STA SndPeriodHistHi+2       ; 937C
    LDA #$3D                    ; 937F
    JSR SelectSoundStubY        ; 9381
    LDA SndPeriodHistHi+2       ; 9384
    JSR StartSound              ; 9387
    TAY                         ; 938A
    LDA #$07                    ; 938B
    RTS                         ; 938D
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7 (same code as SelectSoundStubY in other games)
    LDY #$31                    ; 938E
    CMP #$32                    ; 9390
    BEQ B165_939A               ; 9392
    CMP #$36                    ; 9394
    BEQ B165_939A               ; 9396
    LDY #$3D                    ; 9398
B165_939A:
    LDA #$07                    ; 939A
    RTS                         ; 939C
CheckPowerAndIdle:
; CheckPowerButton then CheckIdlePowerOff
    JSR CheckPowerButton        ; 939D
    JSR CheckIdlePowerOff       ; 93A0
    RTS                         ; 93A3
CheckPowerButton:
; on a change of $412C bit 7: a short press jumps to ReturnToMenu, a hold of $0FF4 frames writes $411C (power off) and clears the signature $0FFC-$0FFF
    LDA PowerSwitchState        ; 93A4
    EOR VT_412C                 ; 93A7
    AND #$80                    ; 93AA
    BEQ B165_93E2               ; 93AC
    LDA VT_412C                 ; 93AE
    AND #$80                    ; 93B1
    STA PowerSwitchState        ; 93B3
    LDA PowerSwitchState        ; 93B6
    AND #$80                    ; 93B9
    BNE B165_93DC               ; 93BB
    LDA PowerPressTime          ; 93BD
    CMP PowerShortPress         ; 93C0
    BCS B165_93C8               ; 93C3
    JMP ReturnToMenu            ; 93C5
B165_93C8:
    LDA #$04                    ; 93C8
    STA VT_411C                 ; 93CA
    LDA #$00                    ; 93CD
    STA WarmBootSignature       ; 93CF
    STA WarmBootSignature+1     ; 93D2
    STA WarmBootSignature+2     ; 93D5
    STA WarmBootSignature+3     ; 93D8
    RTS                         ; 93DB
B165_93DC:
    LDA #$00                    ; 93DC
    STA PowerPressTime          ; 93DE
    RTS                         ; 93E1
B165_93E2:
    LDA PowerSwitchState        ; 93E2
    BEQ B165_93F1               ; 93E5
    LDA PowerPressTime          ; 93E7
    CMP #$FF                    ; 93EA
    BEQ B165_93F1               ; 93EC
    INC PowerPressTime          ; 93EE
B165_93F1:
    RTS                         ; 93F1
CheckIdlePowerOff:
; idle counter $0FF2/$0FF3 reset by any held button; past $0FF6/$0FF7 writes $411C (power off) and clears the signature
    LDA VT_412C                 ; 93F2
    AND #$80                    ; 93F5
    BNE B165_943C               ; 93F7
    LDA PadHeld                 ; 93F9
    BEQ B165_9406               ; 93FB
    LDA #$00                    ; 93FD
    STA IdleTimer               ; 93FF
    STA IdleTimer+1             ; 9402
    RTS                         ; 9405
B165_9406:
    LDA IdleTimer               ; 9406
    CLC                         ; 9409
    ADC #$01                    ; 940A
    STA IdleTimer               ; 940C
    LDA IdleTimer+1             ; 940F
    ADC #$00                    ; 9412
    STA IdleTimer+1             ; 9414
    LDA IdleTimer+1             ; 9417
    CMP IdleLimit+1             ; 941A
    BCC B165_943C               ; 941D
    BNE B165_9429               ; 941F
    LDA IdleTimer               ; 9421
    CMP IdleLimit               ; 9424
    BCC B165_943C               ; 9427
B165_9429:
    LDA #$04                    ; 9429
    STA VT_411C                 ; 942B
    LDA #$00                    ; 942E
    STA WarmBootSignature       ; 9430
    STA WarmBootSignature+1     ; 9433
    STA WarmBootSignature+2     ; 9436
    STA WarmBootSignature+3     ; 9439
B165_943C:
    RTS                         ; 943C
B165_943D:
; data region $2CB43D-$2CB43D (table): bank 165 $943D: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $943D, read by LDA $943D,X at $8BAA in the noise-channel note routine $8B8F with X = the high nibble of the stream byte (four LSR at $8B91, TAX at $8BA4; nibble $F returns at $8B9E and $C at $8BA3, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $937C at $8BB4 starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $943C sets it too; entries 1-11 are noted at $943E
    .byte $01
; data region $2CB43E-$2CB448 (table): noise-note to sound number table, 12 entries indexed by the note nibble (LDA $943D,X at $8BAA)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B165_9449:
    .byte $00,$04,$08,$0C,$00,$0C
B165_944F:
    .addr StepVolumeEnvelope    ; 944F
; data region $2CB451-$2CB452 (table): sound jump table, 4 words indexed by channel flags & $06 (code at $887D)
    .addr B165_8977             ; 9451
    .addr B165_898B             ; 9453
    .addr B165_89DC             ; 9455
B165_9457:
; data region $2CB457-$2CB460 (table): sound jump table, one word per channel 0-5 (code at $92A5)
    .addr B165_92B9             ; 9457
    .addr B165_92B9             ; 9459
    .addr SilenceTriangle       ; 945B
    .addr B165_9307             ; 945D
    .addr B165_92DA             ; 945F
    .addr B165_92B9             ; 9461
B165_9463:
    .addr B165_8FB6             ; 9463
    .addr B165_8FE0             ; 9465
    .addr B165_9046             ; 9467
    .addr RunStreamControl      ; 9469
B165_946B:
; data region $2CB46B-$2CB4B2 (table): note period table, 36 words: read at $8E05 (base $9483, note*2 + transpose) and at $8DA0 (negative transpose, base $946B)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B165_9483:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B165_94B3:
; data region $2CB4B3-$2CB4B6 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $974E and read by StartSound $86C7
    .byte $00,$05
    .addr B165_9701             ; 94B5
B165_94B7:
; data region $2CB4B7-$2CB4BA (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $974E and read by StartSound $86C7
    .byte $00,$05
    .addr B165_9701             ; 94B9
B165_94BB:
; data region $2CB4BB-$2CB4BE (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $974E and read by StartSound $86C7
    .byte $00,$05
    .addr B165_9707             ; 94BD
B165_94BF:
; data region $2CB4BF-$2CB4C2 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $974E and read by StartSound $86C7
    .byte $00,$05
    .addr B165_9714             ; 94C1
B165_94C3:
; data region $2CB4C3-$2CB4C6 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $974E and read by StartSound $86C7
    .byte $00,$05
    .addr B165_9714             ; 94C5
B165_94C7:
; data region $2CB4C7-$2CB690 (table): envelope pointer table ($94C7, 49 words, up to the first record) and the envelope records they point at, read through ($F2),Y by the volume envelope code at $88CB and the pitch envelope code at $8A5F; each record ends with $FF or $FE count
    .addr B165_9529             ; 94C7
    .addr B165_952F             ; 94C9
    .addr B165_9535             ; 94CB
    .addr B165_953B             ; 94CD
    .addr B165_9541             ; 94CF
    .addr B165_9548             ; 94D1
    .addr B165_954E             ; 94D3
    .addr B165_9554             ; 94D5
    .addr B165_955A             ; 94D7
    .addr B165_9561             ; 94D9
    .addr B165_9565             ; 94DB
    .addr B165_956B             ; 94DD
    .addr B165_9571             ; 94DF
    .addr B165_957B             ; 94E1
    .addr B165_9581             ; 94E3
    .addr B165_9587             ; 94E5
    .addr B165_958C             ; 94E7
    .addr B165_9593             ; 94E9
    .addr B165_959A             ; 94EB
    .addr B165_95A0             ; 94ED
    .addr B165_95A5             ; 94EF
    .addr B165_95AB             ; 94F1
    .addr B165_95B2             ; 94F3
    .addr B165_95B8             ; 94F5
    .addr B165_95BF             ; 94F7
    .addr B165_95C5             ; 94F9
    .addr B165_95CE             ; 94FB
    .addr B165_95D3             ; 94FD
    .addr B165_95DA             ; 94FF
    .addr B165_95E0             ; 9501
    .addr B165_95E7             ; 9503
    .addr B165_95ED             ; 9505
    .addr B165_95F3             ; 9507
    .addr B165_95FC             ; 9509
    .addr B165_9604             ; 950B
    .addr B165_960A             ; 950D
    .addr B165_960F             ; 950F
    .addr B165_9615             ; 9511
    .addr B165_961C             ; 9513
    .addr B165_9623             ; 9515
    .addr B165_9629             ; 9517
    .addr B165_9630             ; 9519
    .addr B165_963F             ; 951B
    .addr B165_964E             ; 951D
    .addr B165_965D             ; 951F
    .addr B165_966C             ; 9521
    .addr B165_9671             ; 9523
    .addr B165_9672             ; 9525
    .addr B165_9682             ; 9527
B165_9529:
    .byte $14,$25,$34,$30,$11,$FF
B165_952F:
    .byte $16,$25,$34,$30,$11,$FF
B165_9535:
    .byte $15,$16,$15,$14,$13,$FF
B165_953B:
    .byte $14,$25,$34,$43,$52,$FF
B165_9541:
    .byte $18,$17,$16,$15,$14,$13,$FF
B165_9548:
    .byte $14,$25,$36,$35,$34,$FF
B165_954E:
    .byte $17,$28,$37,$30,$12,$FF
B165_9554:
    .byte $17,$16,$15,$14,$13,$FF
B165_955A:
    .byte $14,$15,$16,$15,$14,$13,$FF
B165_9561:
    .byte $16,$25,$34,$FF
B165_9565:
    .byte $16,$15,$34,$43,$52,$FF
B165_956B:
    .byte $14,$14,$34,$43,$52,$FF
B165_9571:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B165_957B:
    .byte $16,$15,$34,$43,$52,$FF
B165_9581:
    .byte $1A,$24,$23,$12,$11,$FF
B165_9587:
    .byte $19,$25,$34,$43,$FF
B165_958C:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B165_9593:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B165_959A:
    .byte $16,$15,$24,$33,$43,$FF
B165_95A0:
    .byte $17,$15,$14,$43,$FF
B165_95A5:
    .byte $1B,$16,$25,$34,$43,$FF
B165_95AB:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B165_95B2:
    .byte $19,$16,$25,$34,$43,$FF
B165_95B8:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B165_95BF:
    .byte $16,$16,$15,$14,$13,$FF
B165_95C5:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B165_95CE:
    .byte $18,$35,$24,$13,$FF
B165_95D3:
    .byte $17,$16,$35,$34,$33,$12,$FF
B165_95DA:
    .byte $15,$16,$15,$14,$13,$FF
B165_95E0:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B165_95E7:
    .byte $1A,$18,$17,$16,$15,$FF
B165_95ED:
    .byte $18,$16,$25,$34,$43,$FF
B165_95F3:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B165_95FC:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B165_9604:
    .byte $16,$15,$24,$33,$42,$FF
B165_960A:
    .byte $14,$25,$34,$43,$FF
B165_960F:
    .byte $15,$27,$16,$15,$14,$FF
B165_9615:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B165_961C:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B165_9623:
    .byte $14,$16,$15,$14,$13,$FF
B165_9629:
    .byte $14,$14,$35,$44,$53,$42,$FF
B165_9630:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B165_963F:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B165_964E:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B165_965D:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B165_966C:
    .byte $FB,$10,$17,$FE,$FF
B165_9671:
    .byte $FF
B165_9672:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B165_9682:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B165_9691:
; data region $2CB691-$2CB6FF (table): DMC sample table, 4 bytes ($4010-$4013) per entry, read at $8BFA with index sound - $35 (sounds $37 and up) or note + $0584; 28 entries up to the stream data that follows
    .byte $0F
B165_9692:
    .byte $00
B165_9693:
    .byte $05
B165_9694:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B165_9701:
; data region $2CB701-$2CB71D (sound): three channel-5 (DMC) streams at $9701, $9707 and $9714, each ending $FF, pointed at by the sound headers $94B3-$94C5 (sounds 1-5), the drum sounds that PlayDrumSound starts for noise-channel notes 0-4 through the drum table at $943D (no request-table entry gives them); the stream parser reads them when such a drum note plays, which no recording did
    .byte $01,$45,$24,$21,$11,$FF
B165_9707:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B165_9714:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B165_971E:
    .byte $28
; data region $2CB71F-$2CB74D (table): sound request table: request $05CD (or the game's own request byte) -> sound number, read by LDA $971E,Y at $9375; 48 entries up to the sound pointer table
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06
    .byte $07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16
    .byte $17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B165_974E:
; data region $2CB74E-$2CB79D (table): sound pointer table, 41 words up to the first sound header (StartSound takes sounds below $37; LDA $974E,Y at $86E4)
    .byte $00,$00
    .addr B165_94B3             ; 9750
    .addr B165_94B7             ; 9752
    .addr B165_94BB             ; 9754
    .addr B165_94BF             ; 9756
    .addr B165_94C3             ; 9758
    .addr B165_9939             ; 975A
    .addr B165_9962             ; 975C
    .addr B165_99D0             ; 975E
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr B165_97A0             ; 979E
B165_97A0:
    .byte $02,$00
    .addr B165_97AA             ; 97A2
    .byte $01
    .addr B165_9843             ; 97A5
    .byte $02
    .addr B165_98BF             ; 97A8
B165_97AA:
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
    .addr B165_97AA             ; 9840
; data region $2CB842-$2CB842 (unused): a $FD byte after the closing $FE $FF jump (to $97AA) of the stream at $97AA: the jump is always taken, so the stream parser never reads it; the streams at $9843 and $98BF end the same way
    .byte $FD
B165_9843:
    .byte $EA,$05,$D5,$B1,$17,$72,$C1,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$C1,$41,$C1,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$51,$E3,$01,$E4
    .byte $01,$E3,$01,$E4,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$91,$C1,$91,$C1
    .byte $91,$E3,$41,$01,$41,$E4,$91,$E3,$41,$01,$41,$E4,$91,$C1,$41,$C1
    .byte $41,$C1,$41,$C1,$41,$C1,$41,$FE,$FF
    .addr B165_9843             ; 98BC
; data region $2CB8BE-$2CB8BE (unused): a $FD byte after the closing $FE $FF jump (to $9843) of the stream at $9843, never read because the jump is always taken
    .byte $FD
B165_98BF:
    .byte $EA,$05,$D5,$02,$C1,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3
    .byte $41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3
    .byte $41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3
    .byte $41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$C1
    .byte $41,$C1,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$51,$E3,$01,$E4,$01,$E3
    .byte $01,$E4,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$91,$C1,$91,$C1,$91,$E3
    .byte $41,$01,$41,$E4,$91,$E3,$41,$01,$41,$E4,$91,$C1,$41,$C1,$41,$C1
    .byte $41,$C1,$41,$C1,$41,$FE,$FF
    .addr B165_98BF             ; 9936
; data region $2CB938-$2CB938 (unused): a $FD byte after the closing $FE $FF jump (to $98BF) of the stream at $98BF, never read because the jump is always taken
    .byte $FD
B165_9939:
; data region $2CB939-$2CB93F (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $974E and read by StartSound $86C7
    .byte $01,$04
    .addr B165_9940             ; 993B
    .byte $05
    .addr B165_994B             ; 993E
B165_9940:
    .byte $02,$B0,$84,$50,$0A,$02,$30,$84,$50,$00,$FF
B165_994B:
    .byte $01,$EC,$02,$CF,$B9,$AF,$01,$99,$BF,$02,$79,$6F,$03,$59,$4F,$39
    .byte $2F,$03,$29,$1F,$19,$1F,$FF
B165_9962:
; data region $2CB962-$2CB968 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $974E and read by StartSound $86C7
    .byte $01,$04
    .addr B165_9969             ; 9964
    .byte $05
    .addr B165_99BA             ; 9967
B165_9969:
    .byte $03,$F0,$81,$F0,$FE,$70,$FE,$30,$02,$30,$00,$02,$30,$83,$F0,$8E
    .byte $F0,$97,$F0,$9B,$F0,$AD,$F0,$AD,$F0,$B7,$F0,$CD,$F0,$D9,$F0,$F4
    .byte $E1,$02,$E1,$21,$E1,$32,$E1,$57,$D1,$68,$D1,$97,$D1,$AF,$D1,$E4
    .byte $C2,$01,$C2,$3F,$C2,$61,$C2,$AB,$B2,$D3,$B3,$2B,$B3,$5B,$B3,$C4
    .byte $B3,$FA,$B4,$76,$B4,$BA,$B5,$4E,$B5,$9E,$B6,$4E,$B6,$AE,$B6,$AE
    .byte $FF
B165_99BA:
    .byte $03,$5C,$46,$33,$02,$00,$04,$52,$53,$54,$55,$56,$57,$68,$69,$6A
    .byte $6B,$7C,$7D,$7E,$7F,$FF
B165_99D0:
    .byte $00,$05
    .addr B165_99D4             ; 99D2
B165_99D4:
    .incbin "baserom.bin", $2CB9D4, $062C   ; 2% read by CPU
