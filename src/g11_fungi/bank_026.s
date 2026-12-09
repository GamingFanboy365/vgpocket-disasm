; Fungi -- bank $026, file $04C000-$04DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 670, graphics 0, untouched 7522
.segment "BANK_026"

    .byte $06,$67,$80,$8B,$80,$AF,$80,$D3,$80,$F7,$80,$1B,$81,$3F,$81,$63
    .byte $81,$87,$81,$AB,$81,$CF,$81,$F3,$81,$17,$82,$33,$82,$4F,$82,$6B
    .byte $82,$87,$82,$A3,$82,$BF,$82,$DB,$82,$F7,$82,$13,$83,$2F,$83,$4B
    .byte $83
; data region $04C031-$04C032 (table): bank 026 $8001: sprite pointer 24, read by DrawSpriteByIndex ($FCB6) for level digit 2 (DrawLevelNumber via $C09D)
    .byte $67,$83
; data region $04C033-$04C034 (table): bank 026 $8001: sprite pointer 25, read by DrawSpriteByIndex ($FCB6) for level digit 3 (DrawLevelNumber via $C09D)
    .byte $83,$83
; data region $04C035-$04C036 (table): bank 026 $8001: sprite pointer 26, read by DrawSpriteByIndex ($FCB6) for level digit 4 (DrawLevelNumber via $C09D)
    .byte $9F,$83
; data region $04C037-$04C038 (table): bank 026 $8001: sprite pointer 27, read by DrawSpriteByIndex ($FCB6) for level digit 5 (DrawLevelNumber via $C09D)
    .byte $BB,$83
; data region $04C039-$04C03A (table): bank 026 $8001: sprite pointer 28, read by DrawSpriteByIndex ($FCB6) for level digit 6 (DrawLevelNumber via $C09D)
    .byte $D7,$83
; data region $04C03B-$04C03C (table): bank 026 $8001: sprite pointer 29, read by DrawSpriteByIndex ($FCB6) for level digit 7 (DrawLevelNumber via $C09D)
    .byte $F3,$83
; data region $04C03D-$04C03E (table): bank 026 $8001: sprite pointer 30, read by DrawSpriteByIndex ($FCB6) for level digit 8 (DrawLevelNumber via $C09D)
    .byte $0F,$84
; data region $04C03F-$04C040 (table): bank 026 $8001: sprite pointer 31, read by DrawSpriteByIndex ($FCB6) for level digit 9 (DrawLevelNumber via $C09D)
    .byte $2B,$84,$47,$84,$5F,$84,$77,$84,$8F,$84,$A7,$84,$BF,$84,$D7,$84
    .byte $EF,$84,$07,$85
; data region $04C053-$04C054 (table): bank 026 $8001: sprite pointer 41, read by DrawSpriteByIndex ($FCB6) for score digit 9 (DrawScore via $C0A7)
    .byte $1F,$85,$37,$85
; data region $04C057-$04C058 (table): bank 026 $8001: sprite pointer 43, read by DrawSpriteByIndex ($FCB6) for moving cell type 6, odd step (sprite $2B set at $D047)
    .byte $5B,$85
; data region $04C059-$04C05A (table): bank 026 $8001: sprite pointer 44, read by DrawSpriteByIndex ($FCB6) for moving cell type 6, even step (sprite $2C set at $D04F)
    .byte $7F,$85
; data region $04C05B-$04C05C (table): bank 026 $8001: sprite pointer 45, read by DrawSpriteByIndex ($FCB6) for pushed cell type $0B (sprite $2D set at $D7B7)
    .byte $A3,$85
; data region $04C05D-$04C05E (table): bank 026 $8001: sprite pointer 46, read by DrawSpriteByIndex ($FCB6) for pushed cell type 7 (sprite $2E set at $D7AB)
    .byte $C7,$85,$EB,$85
; data region $04C061-$04C062 (table): bank 026 $8001: sprite pointer 48, read by DrawSpriteByIndex ($FCB6) for level complete (LDA #$30 before JSR DrawSpriteAt in the $A241 code, called at $CC0D)
    .byte $3F,$86
; data region $04C063-$04C064 (table): bank 026 $8001: sprite pointer 49, read by DrawSpriteByIndex ($FCB6) for all levels done (LDA #$31 in the $A29B code, called at $CC16)
    .byte $73,$86,$BF,$86,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$6D,$04,$F8,$F8,$00,$00,$F8,$00,$00,$40
    .byte $00,$F8,$01,$00,$00,$00,$02,$00,$00,$00,$F3,$86,$00,$00,$00,$00
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04,$F8,$F8,$00,$00
    .byte $F8,$00,$00,$40,$00,$F8,$03,$00,$00,$00,$03,$40,$00,$00,$F3,$86
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$00,$00,$F8,$00,$00,$40,$00,$F8,$02,$40,$00,$00,$01,$40
    .byte $00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$6D,$04,$F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00
    .byte $00,$00,$07,$00,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$6D,$04,$F8,$F8,$04,$00,$F8,$00,$05,$00
    .byte $00,$F8,$08,$00,$00,$00,$09,$00,$00,$00,$F3,$86,$00,$00,$00,$00
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04,$F8,$F8,$05,$40
    .byte $F8,$00,$04,$40,$00,$F8,$07,$40,$00,$00,$06,$40,$00,$00,$F3,$86
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$0A,$00,$F8,$00,$0B,$00,$00,$F8,$0C,$00,$00,$00,$0D,$00
    .byte $00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$6D,$04,$F8,$F8,$0E,$00,$F8,$00,$0F,$00,$00,$F8,$10,$00
    .byte $00,$00,$11,$00,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$6D,$04,$F8,$F8,$12,$00,$F8,$00,$13,$00
    .byte $00,$F8,$14,$00,$00,$00,$15,$00,$00,$00,$F3,$86,$00,$00,$00,$00
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04,$F8,$F8,$13,$40
    .byte $F8,$00,$12,$40,$00,$F8,$15,$40,$00,$00,$14,$40,$00,$00,$F3,$86
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$0F,$40,$F8,$00,$0E,$40,$00,$F8,$11,$40,$00,$00,$10,$40
    .byte $00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$6D,$04,$F8,$F8,$0B,$40,$F8,$00,$0A,$40,$00,$F8,$0D,$40
    .byte $00,$00,$0C,$40,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$04
    .byte $08,$04,$08,$04,$08,$04,$6D,$02,$F8,$FC,$16,$00,$00,$FC,$17,$00
    .byte $00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
    .byte $08,$04,$6D,$02,$F8,$FC,$18,$00,$00,$FC,$19,$00,$00,$00,$F3,$86
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$1A,$00,$00,$FC,$1B,$00,$00,$00,$F3,$86,$00,$00,$00,$00
    .byte $00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02,$F8,$FC,$1A,$00
    .byte $00,$FC,$1C,$00,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$04
    .byte $08,$04,$08,$04,$08,$04,$6D,$02,$F8,$FC,$1D,$00,$00,$FC,$1E,$00
    .byte $00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
    .byte $08,$04,$6D,$02,$F8,$FC,$1F,$00,$00,$FC,$1C,$00,$00,$00,$F3,$86
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$1F,$00,$00,$FC,$20,$00,$00,$00,$F3,$86,$00,$00,$00,$00
    .byte $00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02,$F8,$FC,$1A,$00
    .byte $00,$FC,$19,$00,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$04
    .byte $08,$04,$08,$04,$08,$04,$6D,$02,$F8,$FC,$16,$00,$00,$FC,$20,$00
    .byte $00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
    .byte $08,$04,$6D,$02,$F8,$FC,$16,$00,$00,$FC,$1C,$00,$00,$00,$F3,$86
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$21,$00,$00,$FC,$22,$00,$00,$00,$F3,$86,$00,$00,$00,$00
    .byte $00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02,$F8,$FC,$23,$00
    .byte $00,$FC,$24,$00,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$04
    .byte $08,$04,$08,$04,$08,$04,$6D
; data region $04C37A-$04C382 (sprite): bank 026 $8367: sprite 24 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 2 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$25,$00,$00,$FC,$26,$00,$00,$00,$F3,$86,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C396-$04C39E (sprite): bank 026 $8383: sprite 25 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 3 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$27,$00,$00,$FC,$28,$00,$00,$00,$F3,$86,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C3B2-$04C3BA (sprite): bank 026 $839F: sprite 26 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 4 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$29,$00,$00,$FC,$2A,$00,$00,$00,$F3,$86,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C3CE-$04C3D6 (sprite): bank 026 $83BB: sprite 27 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 5 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$2B,$00,$00,$FC,$2C,$00,$00,$00,$F3,$86,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C3EA-$04C3EE (sprite): bank 026 $83D7: sprite 28 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 6 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$2D,$00,$00,$FC,$22,$00,$00,$00,$F3,$86,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02,$F8,$FC
; data region $04C409-$04C40E (sprite): bank 026 $83F3: sprite 29 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 7 (DrawLevelNumber via $C09D)
    .byte $2E,$00,$00,$FC,$2F,$00,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00
    .byte $08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C422-$04C426 (sprite): bank 026 $840F: sprite 30 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 8 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$30,$00,$00,$FC,$22,$00,$00,$00,$F3,$86,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02,$F8,$FC
; data region $04C441-$04C446 (sprite): bank 026 $842B: sprite 31 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 9 (DrawLevelNumber via $C09D)
    .byte $31,$00,$00,$FC,$2C,$00,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$6D,$01,$FC,$FC,$32,$00,$00,$00
    .byte $F3,$86,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
    .byte $6D,$01,$FC,$FC,$33,$00,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$6D,$01,$FC,$FC,$34,$00,$00,$00
    .byte $F3,$86,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
    .byte $6D,$01,$FC,$FC,$35,$00,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$6D,$01,$FC,$FC,$36,$00,$00,$00
    .byte $F3,$86,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
    .byte $6D,$01,$FC,$FC,$37,$00,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$6D,$01,$FC,$FC,$38,$00,$00,$00
    .byte $F3,$86,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
    .byte $6D,$01,$FC,$FC,$39,$00,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$6D,$01,$FC,$FC,$3A,$00,$00,$00
    .byte $F3,$86,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
    .byte $6D,$01,$FC,$FC,$3B,$00,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$6D,$04,$F8,$F8,$3C,$00,$F8,$00
    .byte $3D,$00,$00,$F8,$3E,$00,$00,$00,$3F,$00,$00,$00,$F3,$86,$00,$00
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D
; data region $04C56E-$04C57E (sprite): bank 026 $855B: sprite 43 record +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord ($FB9D) for moving cell type 6, odd step (sprite $2B set at $D047)
    .byte $04,$F8,$F8,$00,$04,$F8,$00,$01,$04,$00,$F8,$02,$04,$00,$00,$03
    .byte $04,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$6D
; data region $04C592-$04C5A2 (sprite): bank 026 $857F: sprite 44 record +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord ($FB9D) for moving cell type 6, even step (sprite $2C set at $D04F)
    .byte $04,$F8,$F8,$04,$04,$F8,$00,$05,$04,$00,$F8,$02,$04,$00,$00,$03
    .byte $04,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$6D
; data region $04C5B6-$04C5C6 (sprite): bank 026 $85A3: sprite 45 record +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord ($FB9D) for pushed cell type $0B (sprite $2D set at $D7B7)
    .byte $04,$F8,$F8,$06,$04,$F8,$00,$07,$04,$00,$F8,$08,$04,$00,$00,$09
    .byte $04,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$6D
; data region $04C5DA-$04C5EA (sprite): bank 026 $85C7: sprite 46 record +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord ($FB9D) for pushed cell type 7 (sprite $2E set at $D7AB)
    .byte $04,$F8,$F8,$0A,$04,$F8,$00,$0B,$04,$00,$F8,$0C,$04,$00,$00,$0D
    .byte $04,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08
    .byte $20,$08,$20,$6D,$10,$F8,$E0,$0E,$04,$F8,$E8,$0F,$04,$F8,$F0,$10
    .byte $04,$F8,$F8,$11,$04,$F8,$00,$12,$04,$F8,$08,$13,$04,$F8,$10,$11
    .byte $04,$F8,$18,$14,$04,$00,$E0,$15,$04,$00,$E8,$16,$04,$00,$F0,$17
    .byte $04,$00,$F8,$18,$04,$00,$00,$19,$04,$00,$08,$1A,$04,$00,$10,$18
    .byte $04,$00,$18,$1B,$04,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08
    .byte $10,$08,$10,$08,$10,$08,$10,$6D
; data region $04C652-$04C672 (sprite): bank 026 $863F: sprite 48 record +$13 count 8 and 8 sprite entries, read by DrawSpriteRecord ($FB9D) for level complete (LDA #$30 before JSR DrawSpriteAt in the $A241 code, called at $CC0D)
    .byte $08,$F8,$F0,$14,$04,$F8,$F8,$0F,$04,$F8,$00,$1C,$04,$F8,$08,$1C
    .byte $04,$00,$F0,$1D,$04,$00,$F8,$16,$04,$00,$00,$1E,$04,$00,$08,$1E
    .byte $04,$00,$00,$F3,$86,$00,$00,$00,$00,$00,$00,$08,$1C,$08,$1C,$08
    .byte $1C,$08,$1C,$6D
; data region $04C686-$04C6BE (sprite): bank 026 $8673: sprite 49 record +$13 count 14 and 14 sprite entries, read by DrawSpriteRecord ($FB9D) for all levels done (LDA #$31 in the $A29B code, called at $CC16)
    .incbin "baserom.bin", $04C686, $197A   ; 1% read by CPU
