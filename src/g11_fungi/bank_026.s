; Fungi -- bank $026, file $04C000-$04DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 933, graphics 0, untouched 7259
.segment "BANK_026"

; data region $04C000-$04C000 (unused): bank 026 $8000: bank ID byte, the bank's number in the game's numbering ($06; the code maps this bank with LDA #$06 / STA Addr8000Bank, e.g. at $CB26); nothing reads it
    .byte $06
B026_8001:
    .addr B026_8067             ; 8001
    .addr B026_808B             ; 8003
    .addr B026_80AF             ; 8005
    .addr B026_80D3             ; 8007
    .addr B026_80F7             ; 8009
    .addr B026_811B             ; 800B
    .addr B026_813F             ; 800D
    .addr B026_8163             ; 800F
    .addr B026_8187             ; 8011
    .addr B026_81AB             ; 8013
    .addr B026_81CF             ; 8015
    .addr B026_81F3             ; 8017
    .addr B026_8217             ; 8019
    .addr B026_8233             ; 801B
    .addr B026_824F             ; 801D
    .addr B026_826B             ; 801F
    .addr B026_8287             ; 8021
    .addr B026_82A3             ; 8023
    .addr B026_82BF             ; 8025
    .addr B026_82DB             ; 8027
    .addr B026_82F7             ; 8029
    .addr B026_8313             ; 802B
    .addr B026_832F             ; 802D
    .addr B026_834B             ; 802F
; data region $04C031-$04C032 (table): bank 026 $8001: sprite pointer 24, read by DrawSpriteByIndex ($FCB6) for level digit 2 (DrawLevelNumber via $C09D)
    .addr B026_8367             ; 8031
; data region $04C033-$04C034 (table): bank 026 $8001: sprite pointer 25, read by DrawSpriteByIndex ($FCB6) for level digit 3 (DrawLevelNumber via $C09D)
    .addr B026_8383             ; 8033
; data region $04C035-$04C036 (table): bank 026 $8001: sprite pointer 26, read by DrawSpriteByIndex ($FCB6) for level digit 4 (DrawLevelNumber via $C09D)
    .addr B026_839F             ; 8035
; data region $04C037-$04C038 (table): bank 026 $8001: sprite pointer 27, read by DrawSpriteByIndex ($FCB6) for level digit 5 (DrawLevelNumber via $C09D)
    .addr B026_83BB             ; 8037
; data region $04C039-$04C03A (table): bank 026 $8001: sprite pointer 28, read by DrawSpriteByIndex ($FCB6) for level digit 6 (DrawLevelNumber via $C09D)
    .addr B026_83D7             ; 8039
; data region $04C03B-$04C03C (table): bank 026 $8001: sprite pointer 29, read by DrawSpriteByIndex ($FCB6) for level digit 7 (DrawLevelNumber via $C09D)
    .addr B026_83F3             ; 803B
; data region $04C03D-$04C03E (table): bank 026 $8001: sprite pointer 30, read by DrawSpriteByIndex ($FCB6) for level digit 8 (DrawLevelNumber via $C09D)
    .addr B026_840F             ; 803D
; data region $04C03F-$04C040 (table): bank 026 $8001: sprite pointer 31, read by DrawSpriteByIndex ($FCB6) for level digit 9 (DrawLevelNumber via $C09D)
    .addr B026_842B             ; 803F
    .addr B026_8447             ; 8041
    .addr B026_845F             ; 8043
    .addr B026_8477             ; 8045
    .addr B026_848F             ; 8047
    .addr B026_84A7             ; 8049
    .addr B026_84BF             ; 804B
    .addr B026_84D7             ; 804D
    .addr B026_84EF             ; 804F
    .addr B026_8507             ; 8051
; data region $04C053-$04C054 (table): bank 026 $8001: sprite pointer 41, read by DrawSpriteByIndex ($FCB6) for score digit 9 (DrawScore via $C0A7)
    .addr B026_851F             ; 8053
    .addr B026_8537             ; 8055
; data region $04C057-$04C058 (table): bank 026 $8001: sprite pointer 43, read by DrawSpriteByIndex ($FCB6) for moving cell type 6, odd step (sprite $2B set at $D047)
    .addr B026_855B             ; 8057
; data region $04C059-$04C05A (table): bank 026 $8001: sprite pointer 44, read by DrawSpriteByIndex ($FCB6) for moving cell type 6, even step (sprite $2C set at $D04F)
    .addr B026_857F             ; 8059
; data region $04C05B-$04C05C (table): bank 026 $8001: sprite pointer 45, read by DrawSpriteByIndex ($FCB6) for pushed cell type $0B (sprite $2D set at $D7B7)
    .addr B026_85A3             ; 805B
; data region $04C05D-$04C05E (table): bank 026 $8001: sprite pointer 46, read by DrawSpriteByIndex ($FCB6) for pushed cell type 7 (sprite $2E set at $D7AB)
    .addr B026_85C7             ; 805D
    .addr B026_85EB             ; 805F
; data region $04C061-$04C062 (table): bank 026 $8001: sprite pointer 48, read by DrawSpriteByIndex ($FCB6) for level complete (LDA #$30 before JSR DrawSpriteAt in the $A241 code, called at $CC0D)
    .addr B026_863F             ; 8061
; data region $04C063-$04C064 (table): bank 026 $8001: sprite pointer 49, read by DrawSpriteByIndex ($FCB6) for all levels done (LDA #$31 in the $A29B code, called at $CC16)
    .addr B026_8673             ; 8063
    .addr B026_86BF             ; 8065
B026_8067:
; data region $04C067-$04C079 (unused): bank 026 $8067-$8079: header bytes +$0..+$12 of frame record 0 at $8067 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8069
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$00,$00,$F8,$00,$00,$40,$00,$F8,$01,$00,$00,$00,$02,$00
B026_808B:
; data region $04C08B-$04C09D (unused): bank 026 $808B-$809D: header bytes +$0..+$12 of frame record 1 at $808B (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 808D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$00,$00,$F8,$00,$00,$40,$00,$F8,$03,$00,$00,$00,$03,$40
B026_80AF:
; data region $04C0AF-$04C0C1 (unused): bank 026 $80AF-$80C1: header bytes +$0..+$12 of frame record 2 at $80AF (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 80B1
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$00,$00,$F8,$00,$00,$40,$00,$F8,$02,$40,$00,$00,$01,$40
B026_80D3:
; data region $04C0D3-$04C0E5 (unused): bank 026 $80D3-$80E5: header bytes +$0..+$12 of frame record 3 at $80D3 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 80D5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00,$00,$00,$07,$00
B026_80F7:
; data region $04C0F7-$04C105 (unused): bank 026 $80F7-$8105: header bytes +$0..+$E of frame record 4 at $80F7 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 80F9
    .byte $00,$00,$00,$00,$00,$00
B026_8101:
    .byte $08
B026_8102:
    .byte $08,$08,$08,$08,$08,$08,$08,$6D,$04,$F8,$F8,$04,$00,$F8,$00,$05
    .byte $00,$00,$F8,$08,$00,$00,$00,$09,$00
B026_811B:
; data region $04C11B-$04C12D (unused): bank 026 $811B-$812D: header bytes +$0..+$12 of frame record 5 at $811B (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 811D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$05,$40,$F8,$00,$04,$40,$00,$F8,$07,$40,$00,$00,$06,$40
B026_813F:
; data region $04C13F-$04C151 (unused): bank 026 $813F-$8151: header bytes +$0..+$12 of frame record 6 at $813F (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8141
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$0A,$00,$F8,$00,$0B,$00,$00,$F8,$0C,$00,$00,$00,$0D,$00
B026_8163:
; data region $04C163-$04C175 (unused): bank 026 $8163-$8175: header bytes +$0..+$12 of frame record 7 at $8163 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8165
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$0E,$00,$F8,$00,$0F,$00,$00,$F8,$10,$00,$00,$00,$11,$00
B026_8187:
; data region $04C187-$04C199 (unused): bank 026 $8187-$8199: header bytes +$0..+$12 of frame record 8 at $8187 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8189
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$12,$00,$F8,$00,$13,$00,$00,$F8,$14,$00,$00,$00,$15,$00
B026_81AB:
; data region $04C1AB-$04C1BD (unused): bank 026 $81AB-$81BD: header bytes +$0..+$12 of frame record 9 at $81AB (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 81AD
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$13,$40,$F8,$00,$12,$40,$00,$F8,$15,$40,$00,$00,$14,$40
B026_81CF:
; data region $04C1CF-$04C1E1 (unused): bank 026 $81CF-$81E1: header bytes +$0..+$12 of frame record 10 at $81CF (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 81D1
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$0F,$40,$F8,$00,$0E,$40,$00,$F8,$11,$40,$00,$00,$10,$40
B026_81F3:
; data region $04C1F3-$04C205 (unused): bank 026 $81F3-$8205: header bytes +$0..+$12 of frame record 11 at $81F3 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 81F5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$0B,$40,$F8,$00,$0A,$40,$00,$F8,$0D,$40,$00,$00,$0C,$40
B026_8217:
; data region $04C217-$04C229 (unused): bank 026 $8217-$8229: header bytes +$0..+$12 of frame record 12 at $8217 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8219
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$16,$00,$00,$FC,$17,$00
B026_8233:
; data region $04C233-$04C245 (unused): bank 026 $8233-$8245: header bytes +$0..+$12 of frame record 13 at $8233 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8235
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$18,$00,$00,$FC,$19,$00
B026_824F:
; data region $04C24F-$04C261 (unused): bank 026 $824F-$8261: header bytes +$0..+$12 of frame record 14 at $824F (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8251
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$1A,$00,$00,$FC,$1B,$00
B026_826B:
; data region $04C26B-$04C27D (unused): bank 026 $826B-$827D: header bytes +$0..+$12 of frame record 15 at $826B (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 826D
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$1A,$00,$00,$FC,$1C,$00
B026_8287:
; data region $04C287-$04C299 (unused): bank 026 $8287-$8299: header bytes +$0..+$12 of frame record 16 at $8287 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8289
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$1D,$00,$00,$FC,$1E,$00
B026_82A3:
; data region $04C2A3-$04C2B5 (unused): bank 026 $82A3-$82B5: header bytes +$0..+$12 of frame record 17 at $82A3 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 82A5
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$1F,$00,$00,$FC,$1C,$00
B026_82BF:
; data region $04C2BF-$04C2D1 (unused): bank 026 $82BF-$82D1: header bytes +$0..+$12 of frame record 18 at $82BF (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 82C1
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$1F,$00,$00,$FC,$20,$00
B026_82DB:
; data region $04C2DB-$04C2ED (unused): bank 026 $82DB-$82ED: header bytes +$0..+$12 of frame record 19 at $82DB (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 82DD
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$1A,$00,$00,$FC,$19,$00
B026_82F7:
; data region $04C2F7-$04C309 (unused): bank 026 $82F7-$8309: header bytes +$0..+$12 of frame record 20 at $82F7 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 82F9
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$16,$00,$00,$FC,$20,$00
B026_8313:
; data region $04C313-$04C325 (unused): bank 026 $8313-$8325: header bytes +$0..+$12 of frame record 21 at $8313 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8315
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$16,$00,$00,$FC,$1C,$00
B026_832F:
; data region $04C32F-$04C341 (unused): bank 026 $832F-$8341: header bytes +$0..+$12 of frame record 22 at $832F (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8331
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$21,$00,$00,$FC,$22,$00
B026_834B:
; data region $04C34B-$04C35D (unused): bank 026 $834B-$835D: header bytes +$0..+$12 of frame record 23 at $834B (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 834D
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$23,$00,$00,$FC,$24,$00
B026_8367:
; data region $04C367-$04C379 (unused): bank 026 $8367-$8379: header bytes +$0..+$12 of frame record 24 at $8367 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8369
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C37A-$04C382 (sprite): bank 026 $8367: sprite 24 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 2 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$25,$00,$00,$FC,$26,$00
B026_8383:
; data region $04C383-$04C395 (unused): bank 026 $8383-$8395: header bytes +$0..+$12 of frame record 25 at $8383 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8385
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C396-$04C39E (sprite): bank 026 $8383: sprite 25 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 3 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$27,$00,$00,$FC,$28,$00
B026_839F:
; data region $04C39F-$04C3B1 (unused): bank 026 $839F-$83B1: header bytes +$0..+$12 of frame record 26 at $839F (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 83A1
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C3B2-$04C3BA (sprite): bank 026 $839F: sprite 26 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 4 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$29,$00,$00,$FC,$2A,$00
B026_83BB:
; data region $04C3BB-$04C3CD (unused): bank 026 $83BB-$83CD: header bytes +$0..+$12 of frame record 27 at $83BB (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 83BD
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C3CE-$04C3D6 (sprite): bank 026 $83BB: sprite 27 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 5 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$2B,$00,$00,$FC,$2C,$00
B026_83D7:
; data region $04C3D7-$04C3E9 (unused): bank 026 $83D7-$83E9: header bytes +$0..+$12 of frame record 28 at $83D7 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 83D9
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C3EA-$04C3EE (sprite): bank 026 $83D7: sprite 28 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 6 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$2D,$00,$00,$FC,$22,$00
B026_83F3:
; data region $04C3F3-$04C405 (unused): bank 026 $83F3-$8405: header bytes +$0..+$12 of the header of frame record 29 at $83F3; Fungi draws only through DrawSpriteRecord, which starts at +$13
    .byte $00,$00
    .addr B026_86F3             ; 83F5
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC
; data region $04C409-$04C40E (sprite): bank 026 $83F3: sprite 29 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 7 (DrawLevelNumber via $C09D)
    .byte $2E,$00,$00,$FC,$2F,$00
B026_840F:
; data region $04C40F-$04C421 (unused): bank 026 $840F-$8421: header bytes +$0..+$12 of frame record 30 at $840F (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8411
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C422-$04C426 (sprite): bank 026 $840F: sprite 30 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 8 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$30,$00,$00,$FC,$22,$00
B026_842B:
; data region $04C42B-$04C43D (unused): bank 026 $842B-$843D: header bytes +$0..+$12 of the header of frame record 31 at $842B; Fungi draws only through DrawSpriteRecord, which starts at +$13
    .byte $00,$00
    .addr B026_86F3             ; 842D
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC
; data region $04C441-$04C446 (sprite): bank 026 $842B: sprite 31 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 9 (DrawLevelNumber via $C09D)
    .byte $31,$00,$00,$FC,$2C,$00
B026_8447:
; data region $04C447-$04C459 (unused): bank 026 $8447-$8459: header bytes +$0..+$12 of frame record 32 at $8447 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8449
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$32,$00
B026_845F:
; data region $04C45F-$04C471 (unused): bank 026 $845F-$8471: header bytes +$0..+$12 of frame record 33 at $845F (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8461
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$33,$00
B026_8477:
; data region $04C477-$04C489 (unused): bank 026 $8477-$8489: header bytes +$0..+$12 of frame record 34 at $8477 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8479
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$34,$00
B026_848F:
; data region $04C48F-$04C4A1 (unused): bank 026 $848F-$84A1: header bytes +$0..+$12 of frame record 35 at $848F (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8491
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$35,$00
B026_84A7:
; data region $04C4A7-$04C4B9 (unused): bank 026 $84A7-$84B9: header bytes +$0..+$12 of frame record 36 at $84A7 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 84A9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$36,$00
B026_84BF:
; data region $04C4BF-$04C4D1 (unused): bank 026 $84BF-$84D1: header bytes +$0..+$12 of frame record 37 at $84BF (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 84C1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$37,$00
B026_84D7:
; data region $04C4D7-$04C4E9 (unused): bank 026 $84D7-$84E9: header bytes +$0..+$12 of frame record 38 at $84D7 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 84D9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$38,$00
B026_84EF:
; data region $04C4EF-$04C4FF (unused): bank 026 $84EF-$84FF: header bytes +$0..+$10 of frame record 39 at $84EF (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 84F1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$39,$00
B026_8507:
    .byte $00,$00
    .addr B026_86F3             ; 8509
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$3A,$00
B026_851F:
    .byte $00,$00
    .addr B026_86F3             ; 8521
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$3B,$00
B026_8537:
    .byte $00,$00
    .addr B026_86F3             ; 8539
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$3C,$00,$F8,$00,$3D,$00,$00,$F8,$3E,$00,$00,$00,$3F,$00
B026_855B:
; data region $04C55B-$04C56D (unused): bank 026 $855B-$856D: header bytes +$0..+$12 of frame record 43 at $855B (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 855D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D
; data region $04C56E-$04C57E (sprite): bank 026 $855B: sprite 43 record +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord ($FB9D) for moving cell type 6, odd step (sprite $2B set at $D047)
    .byte $04,$F8,$F8,$00,$04,$F8,$00,$01,$04,$00,$F8,$02,$04,$00,$00,$03
    .byte $04
B026_857F:
; data region $04C57F-$04C591 (unused): bank 026 $857F-$8591: header bytes +$0..+$12 of frame record 44 at $857F (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8581
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D
; data region $04C592-$04C5A2 (sprite): bank 026 $857F: sprite 44 record +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord ($FB9D) for moving cell type 6, even step (sprite $2C set at $D04F)
    .byte $04,$F8,$F8,$04,$04,$F8,$00,$05,$04,$00,$F8,$02,$04,$00,$00,$03
    .byte $04
B026_85A3:
; data region $04C5A3-$04C5B5 (unused): bank 026 $85A3-$85B5: header bytes +$0..+$12 of frame record 45 at $85A3 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 85A5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D
; data region $04C5B6-$04C5C6 (sprite): bank 026 $85A3: sprite 45 record +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord ($FB9D) for pushed cell type $0B (sprite $2D set at $D7B7)
    .byte $04,$F8,$F8,$06,$04,$F8,$00,$07,$04,$00,$F8,$08,$04,$00,$00,$09
    .byte $04
B026_85C7:
; data region $04C5C7-$04C5D9 (unused): bank 026 $85C7-$85D9: header bytes +$0..+$12 of frame record 46 at $85C7 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 85C9
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D
; data region $04C5DA-$04C5EA (sprite): bank 026 $85C7: sprite 46 record +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord ($FB9D) for pushed cell type 7 (sprite $2E set at $D7AB)
    .byte $04,$F8,$F8,$0A,$04,$F8,$00,$0B,$04,$00,$F8,$0C,$04,$00,$00,$0D
    .byte $04
B026_85EB:
; data region $04C5EB-$04C5FD (unused): bank 026 $85EB-$85FD: header bytes +$0..+$12 of frame record 47 at $85EB (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 85ED
    .byte $00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$6D,$10
    .byte $F8,$E0,$0E,$04,$F8,$E8,$0F,$04,$F8,$F0,$10,$04,$F8,$F8,$11,$04
    .byte $F8,$00,$12,$04,$F8,$08,$13,$04,$F8,$10,$11,$04,$F8,$18,$14,$04
    .byte $00,$E0,$15,$04,$00,$E8,$16,$04,$00,$F0,$17,$04,$00,$F8,$18,$04
    .byte $00,$00,$19,$04,$00,$08,$1A,$04,$00,$10,$18,$04,$00,$18,$1B,$04
B026_863F:
; data region $04C63F-$04C651 (unused): bank 026 $863F-$8651: header bytes +$0..+$12 of frame record 48 at $863F (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8641
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$6D
; data region $04C652-$04C672 (sprite): bank 026 $863F: sprite 48 record +$13 count 8 and 8 sprite entries, read by DrawSpriteRecord ($FB9D) for level complete (LDA #$30 before JSR DrawSpriteAt in the $A241 code, called at $CC0D)
    .byte $08,$F8,$F0,$14,$04,$F8,$F8,$0F,$04,$F8,$00,$1C,$04,$F8,$08,$1C
    .byte $04,$00,$F0,$1D,$04,$00,$F8,$16,$04,$00,$00,$1E,$04,$00,$08,$1E
    .byte $04
B026_8673:
; data region $04C673-$04C685 (unused): bank 026 $8673-$8685: header bytes +$0..+$12 of frame record 49 at $8673 (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 8675
    .byte $00,$00,$00,$00,$00,$00,$08,$1C,$08,$1C,$08,$1C,$08,$1C,$6D
; data region $04C686-$04C6BE (sprite): bank 026 $8673: sprite 49 record +$13 count 14 and 14 sprite entries, read by DrawSpriteRecord ($FB9D) for all levels done (LDA #$31 in the $A29B code, called at $CC16)
    .byte $0E,$F8,$E4,$13,$04,$F8,$EC,$1F,$04,$F8,$F4,$20,$04,$F8,$FC,$21
    .byte $04,$F8,$04,$12,$04,$F8,$0C,$14,$04,$F8,$14,$22,$04,$00,$E4,$1A
    .byte $04,$00,$EC,$23,$04,$00,$F4,$24,$04,$00,$FC,$25,$04,$00,$04,$19
    .byte $04,$00,$0C,$1B,$04,$00,$14,$26,$04
B026_86BF:
; data region $04C6BF-$04C6D1 (unused): bank 026 $86BF-$86D1: header bytes +$0..+$12 of frame record 50 at $86BF (kernel frame-record format: +0/+1 CHR bank word, +2..+9 palette pointers, +$0A..+$11 hitbox, +$12); Fungi draws only through DrawSpriteAt/DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13 (LDY #$13 at $FB9D), and never calls DrawObjects ($F9A2), the only reader of the header
    .byte $00,$00
    .addr B026_86F3             ; 86C1
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$6D,$08
    .byte $F8,$F0,$27,$04,$F8,$F8,$0F,$04,$F8,$00,$28,$04,$F8,$08,$29,$04
    .byte $00,$F0,$2A,$04,$00,$F8,$16,$04,$00,$00,$2B,$04,$00,$08,$2C,$04
B026_86F3:
    .incbin "baserom.bin", $04C6F3, $190D   ; 0% read by CPU
