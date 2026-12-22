; Leap -- bank $096, file $12C000-$12DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2079, graphics 0, untouched 6113
.segment "BANK_096"

    .byte $0C
B096_8001:
; data region $12C001-$12C06E (table): frame pointer table at $8001 (bank 096, 55 entries up to the first record), read by DrawObject/DrawSpriteByIndex
    .addr B096_806F             ; 8001
    .addr B096_809B             ; 8003
    .addr B096_80C7             ; 8005
    .addr B096_80F3             ; 8007
    .addr B096_811F             ; 8009
    .addr B096_814B             ; 800B
    .addr B096_8177             ; 800D
    .addr B096_81A3             ; 800F
    .addr B096_81CF             ; 8011
    .addr B096_81FB             ; 8013
    .addr B096_8227             ; 8015
    .addr B096_8253             ; 8017
    .addr B096_827F             ; 8019
    .addr B096_82AB             ; 801B
    .addr B096_82D7             ; 801D
    .addr B096_8303             ; 801F
    .addr B096_832F             ; 8021
    .addr B096_835B             ; 8023
    .addr B096_8387             ; 8025
    .addr B096_83B3             ; 8027
    .addr B096_83DF             ; 8029
    .addr B096_840B             ; 802B
    .addr B096_8437             ; 802D
    .addr B096_8463             ; 802F
    .addr B096_848F             ; 8031
    .addr B096_84BB             ; 8033
    .addr B096_84E7             ; 8035
    .addr B096_8513             ; 8037
    .addr B096_853F             ; 8039
    .addr B096_856B             ; 803B
    .addr B096_8597             ; 803D
    .addr B096_85C3             ; 803F
    .addr B096_862F             ; 8041
    .addr B096_865B             ; 8043
    .addr B096_8687             ; 8045
    .addr B096_86CB             ; 8047
    .addr B096_86F7             ; 8049
    .addr B096_8723             ; 804B
    .addr B096_874F             ; 804D
    .addr B096_87D3             ; 804F
    .addr B096_87FF             ; 8051
    .addr B096_885B             ; 8053
    .addr B096_88B7             ; 8055
    .addr B096_8913             ; 8057
    .addr B096_896F             ; 8059
    .addr B096_8A0B             ; 805B
    .addr B096_8A2F             ; 805D
    .addr B096_8A53             ; 805F
    .addr B096_8A77             ; 8061
    .addr B096_8A9B             ; 8063
    .addr B096_8ABF             ; 8065
    .addr B096_8AE3             ; 8067
    .addr B096_8B07             ; 8069
    .addr B096_8B2B             ; 806B
    .addr B096_8B4F             ; 806D
B096_806F:
    .byte $00,$00,$00,$00
    .addr B096_85FF             ; 8073
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$06,$06,$E9,$F8
    .byte $00,$01,$E9,$00,$01,$01,$F1,$F8,$02,$01,$F1,$00,$03,$01,$F9,$F8
    .byte $04,$01,$F9,$00,$05,$01
B096_809B:
    .byte $06,$00,$00,$00
    .addr B096_85FF             ; 809F
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$0A,$06,$E9,$F8
    .byte $00,$01,$E9,$00,$01,$01,$F1,$F8,$06,$01,$F1,$00,$07,$01,$F9,$F8
    .byte $08,$01,$F9,$00,$09,$01
B096_80C7:
    .byte $0A,$00,$00,$00
    .addr B096_85FF             ; 80CB
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$0E,$06,$E9,$F8
    .byte $00,$01,$E9,$00,$01,$01,$F1,$F8,$0A,$01,$F1,$00,$0B,$01,$F9,$F8
    .byte $0C,$01,$F9,$00,$0D,$01
B096_80F3:
    .byte $0E,$00,$00,$00
    .addr B096_85FF             ; 80F7
    .byte $00,$00,$00,$00,$02,$04,$00,$04
B096_8101:
    .byte $17
B096_8102:
    .byte $08,$01,$08,$10,$06,$E9,$F8,$00,$01,$E9,$00,$01,$01,$F1,$F8,$06
    .byte $01,$F1,$00,$07,$01,$F9,$F8,$0E,$01,$F9,$00,$0F,$01
B096_811F:
    .byte $10,$00,$00,$00
    .addr B096_85FF             ; 8123
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$10,$06,$E9,$F8
    .byte $01,$41,$E9,$00,$00,$41,$F1,$F8,$03,$41,$F1,$00,$02,$41,$F9,$F8
    .byte $05,$41,$F9,$00,$04,$41
B096_814B:
    .byte $10,$00,$00,$00
    .addr B096_85FF             ; 814F
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$10,$06,$E9,$F8
    .byte $01,$41,$E9,$00,$00,$41,$F1,$F8,$07,$41,$F1,$00,$06,$41,$F9,$F8
    .byte $09,$41,$F9,$00,$08,$41
B096_8177:
    .byte $10,$00,$00,$00
    .addr B096_85FF             ; 817B
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$10,$06,$E9,$F8
    .byte $01,$41,$E9,$00,$00,$41,$F1,$F8,$0B,$41,$F1,$00,$0A,$41,$F9,$F8
    .byte $0D,$41,$F9,$00,$0C,$41
B096_81A3:
    .byte $10,$00,$00,$00
    .addr B096_85FF             ; 81A7
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$10,$06,$E9,$F8
    .byte $01,$41,$E9,$00,$00,$41,$F1,$F8,$07,$41,$F1,$00,$06,$41,$F9,$F8
    .byte $0F,$41,$F9,$00,$0E,$41
B096_81CF:
    .byte $10,$00,$00,$00
    .addr B096_85FF             ; 81D3
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$16,$06,$E9,$F8
    .byte $10,$01,$E9,$00,$11,$01,$F1,$F8,$12,$01,$F1,$00,$13,$01,$F9,$F8
    .byte $14,$01,$F9,$00,$15,$01
B096_81FB:
    .byte $16,$00,$00,$00
    .addr B096_85FF             ; 81FF
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$1A,$06,$E9,$F8
    .byte $10,$01,$E9,$00,$11,$01,$F1,$F8,$16,$01,$F1,$00,$17,$01,$F9,$F8
    .byte $18,$01,$F9,$00,$19,$01
B096_8227:
    .byte $1A,$00,$00,$00
    .addr B096_85FF             ; 822B
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$1E,$06,$E9,$F8
    .byte $00,$01,$E9,$00,$01,$01,$F1,$F8,$1A,$01,$F1,$00,$1B,$01,$F9,$F8
    .byte $1C,$01,$F9,$00,$1D,$01
B096_8253:
    .byte $1E,$00,$00,$00
    .addr B096_85FF             ; 8257
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$1E,$06,$E9,$F8
    .byte $01,$41,$E9,$00,$00,$41,$F1,$F8,$1B,$41,$F1,$00,$1A,$41,$F9,$F8
    .byte $1D,$41,$F9,$00,$1C,$41
B096_827F:
    .byte $1E,$00,$00,$00
    .addr B096_85FF             ; 8283
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$22,$06,$E9,$F8
    .byte $00,$01,$E9,$00,$01,$01,$F1,$F8,$1E,$01,$F1,$00,$1F,$01,$F9,$F8
    .byte $20,$01,$F9,$00,$21,$01
B096_82AB:
    .byte $22,$00,$00,$00
    .addr B096_85FF             ; 82AF
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$22,$06,$E9,$F8
    .byte $01,$41,$E9,$00,$00,$41,$F1,$F8,$1F,$41,$F1,$00,$1E,$41,$F9,$F8
    .byte $21,$41,$F9,$00,$20,$41
B096_82D7:
    .byte $22,$00,$00,$00
    .addr B096_85FF             ; 82DB
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$22,$06,$E9,$F8
    .byte $11,$41,$E9,$00,$10,$41,$F1,$F8,$13,$41,$F1,$00,$12,$41,$F9,$F8
    .byte $15,$41,$F9,$00,$14,$41
B096_8303:
    .byte $22,$00,$00,$00
    .addr B096_85FF             ; 8307
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$22,$06,$E9,$F8
    .byte $11,$41,$E9,$00,$10,$41,$F1,$F8,$17,$41,$F1,$00,$16,$41,$F9,$F8
    .byte $19,$41,$F9,$00,$18,$41
B096_832F:
; data region $12C32F-$12C340 (sprite): frame record $832F (entry 16) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $22,$00,$00,$00
    .addr B096_85FF             ; 8333
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08
; data region $12C341-$12C341 (unused): byte +$12 of frame record $832F (entry 16 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $28
; data region $12C342-$12C35A (sprite): frame record $832F (entry 16) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$E9,$F8,$22,$01,$E9,$00,$23,$01,$F1,$F8,$24,$01,$F1,$00,$25
    .byte $01,$F9,$F8,$26,$01,$F9,$00,$27,$01
B096_835B:
    .byte $28,$00,$00,$00
    .addr B096_85FF             ; 835F
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$2C,$06,$E9,$F8
    .byte $22,$01,$E9,$00,$23,$01,$F1,$F8,$28,$01,$F1,$00,$29,$01,$F9,$F8
    .byte $2A,$01,$F9,$00,$2B,$01
B096_8387:
; data region $12C387-$12C398 (sprite): frame record $8387 (entry 18) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $2C,$00,$00,$00
    .addr B096_85FF             ; 838B
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08
; data region $12C399-$12C399 (unused): byte +$12 of frame record $8387 (entry 18 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $30
; data region $12C39A-$12C3B2 (sprite): frame record $8387 (entry 18) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$E9,$F8,$22,$01,$E9,$00,$23,$01,$F1,$F8,$2C,$01,$F1,$00,$2D
    .byte $01,$F9,$F8,$2E,$01,$F9,$00,$2F,$01
B096_83B3:
    .byte $30,$00,$00,$00
    .addr B096_85FF             ; 83B7
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$32,$06,$E9,$F8
    .byte $22,$01,$E9,$00,$23,$01,$F1,$F8,$28,$01,$F1,$00,$29,$01,$F9,$F8
    .byte $30,$01,$F9,$00,$31,$01
B096_83DF:
; data region $12C3DF-$12C3F0 (sprite): frame record $83DF (entry 20) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $32,$00,$00,$00
    .addr B096_85FF             ; 83E3
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08
; data region $12C3F1-$12C3F1 (unused): byte +$12 of frame record $83DF (entry 20 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $32
; data region $12C3F2-$12C40A (sprite): frame record $83DF (entry 20) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$E9,$F8,$23,$41,$E9,$00,$22,$41,$F1,$F8,$25,$41,$F1,$00,$24
    .byte $41,$F9,$F8,$27,$41,$F9,$00,$26,$41
B096_840B:
    .byte $32,$00,$00,$00
    .addr B096_85FF             ; 840F
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$32,$06,$E9,$F8
    .byte $23,$41,$E9,$00,$22,$41,$F1,$F8,$29,$41,$F1,$00,$28,$41,$F9,$F8
    .byte $2B,$41,$F9,$00,$2A,$41
B096_8437:
; data region $12C437-$12C448 (sprite): frame record $8437 (entry 22) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $32,$00,$00,$00
    .addr B096_85FF             ; 843B
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08
; data region $12C449-$12C449 (unused): byte +$12 of frame record $8437 (entry 22 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $32
; data region $12C44A-$12C462 (sprite): frame record $8437 (entry 22) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$E9,$F8,$23,$41,$E9,$00,$22,$41,$F1,$F8,$2D,$41,$F1,$00,$2C
    .byte $41,$F9,$F8,$2F,$41,$F9,$00,$2E,$41
B096_8463:
    .byte $32,$00,$00,$00
    .addr B096_85FF             ; 8467
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$32,$06,$E9,$F8
    .byte $23,$41,$E9,$00,$22,$41,$F1,$F8,$29,$41,$F1,$00,$28,$41,$F9,$F8
    .byte $31,$41,$F9,$00,$30,$41
B096_848F:
; data region $12C48F-$12C4A0 (sprite): frame record $848F (entry 24) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $32,$00,$00,$00
    .addr B096_85FF             ; 8493
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08
; data region $12C4A1-$12C4A1 (unused): byte +$12 of frame record $848F (entry 24 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $38
; data region $12C4A2-$12C4BA (sprite): frame record $848F (entry 24) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$E9,$F8,$32,$01,$E9,$00,$33,$01,$F1,$F8,$34,$01,$F1,$00,$35
    .byte $01,$F9,$F8,$36,$01,$F9,$00,$37,$01
B096_84BB:
    .byte $38,$00,$00,$00
    .addr B096_85FF             ; 84BF
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$3C,$06,$E9,$F8
    .byte $32,$01,$E9,$00,$33,$01,$F1,$F8,$38,$01,$F1,$00,$39,$01,$F9,$F8
    .byte $3A,$01,$F9,$00,$3B,$01
B096_84E7:
    .byte $40,$00,$00,$00
    .addr B096_85FF             ; 84EB
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$06,$06,$E9,$F8
    .byte $00,$01,$E9,$00,$01,$01,$F1,$F8,$02,$01,$F1,$00,$03,$01,$F9,$F8
    .byte $04,$01,$F9,$00,$05,$01
B096_8513:
    .byte $46,$00,$00,$00
    .addr B096_85FF             ; 8517
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$06,$06,$E9,$F8
    .byte $01,$41,$E9,$00,$00,$41,$F1,$F8,$03,$41,$F1,$00,$02,$41,$F9,$F8
    .byte $05,$41,$F9,$00,$04,$41
B096_853F:
    .byte $46,$00,$00,$00
    .addr B096_85FF             ; 8543
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$0A,$06,$E9,$F8
    .byte $00,$01,$E9,$00,$01,$01,$F1,$F8,$06,$01,$F1,$00,$07,$01,$F9,$F8
    .byte $08,$01,$F9,$00,$09,$01
B096_856B:
    .byte $4A,$00,$00,$00
    .addr B096_85FF             ; 856F
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$0A,$06,$E9,$F8
    .byte $01,$41,$E9,$00,$00,$41,$F1,$F8,$07,$41,$F1,$00,$06,$41,$F9,$F8
    .byte $09,$41,$F9,$00,$08,$41
B096_8597:
; data region $12C597-$12C5A8 (sprite): frame record $8597 (entry 30) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $4A,$00,$00,$00
    .addr B096_85FF             ; 859B
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08
; data region $12C5A9-$12C5A9 (unused): byte +$12 of frame record $8597 (entry 30 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $10
; data region $12C5AA-$12C5C2 (sprite): frame record $8597 (entry 30) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$E9,$F8,$0A,$01,$E9,$00,$0B,$01,$F1,$F8,$0C,$01,$F1,$00,$0D
    .byte $01,$F9,$F8,$0E,$01,$F9,$00,$0F,$01
B096_85C3:
    .byte $50,$00,$00,$00
    .addr B096_85FF             ; 85C7
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$14,$06,$E9,$F8
    .byte $0A,$01,$E9,$00,$0B,$01,$F1,$F8,$10,$01,$F1,$00,$11,$01,$F9,$F8
    .byte $12,$01,$F9,$00,$13,$01
; data region $12C5EF-$12C5FE (unused): bank 096 $85EF-$85FE: 16 bytes of $0E (the black value that fills the unused colours of the sprite palettes), laid out as a 16-byte palette block in front of the palette $85FF; no frame record points at $85EF (the palette pointers of all 55 frame records are $85FF, $8793, $89CB and $8B83) and no pointer or operand for $85EF is in banks 090-09F (its two word matches are the bytes of AND #$EF / LDA instructions at $BBAF and $E224)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B096_85FF:
; data region $12C5FF-$12C5FF (unused): byte +0 of the sprite palette $85FF that frame records point at: SetObjectPalettes ($F5F1) starts with LDY #$00 / INY before its first LDA ($00),Y, so +0 is never read
    .byte $03,$0E,$2A,$20,$27,$08,$16,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E
; data region $12C623-$12C62E (unused): bank 096 $8623-$862E: the last 12 bytes of the fourth 16-byte block ($861F-$862E) of the sprite palette group $85EF-$862E (four blocks, one per sprite palette; the frame records point only at its second block $85FF), all $0E like the rest of the group's unused blocks; SetObjectPalettes ($F5F1) reads +1..+$0F of the block a record points at, and no frame record or operand points into $860F-$862E; the recorded reads of $860F-$8622 are 6502 dummy reads (LDA ($04),Y at $F6B2-$F6CC of DrawObjectSprites crossing from page $86 to $87 on the frame record $86F7), not uses
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B096_862F:
; data region $12C62F-$12C640 (sprite): frame record $862F (entry 32) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00
    .addr B096_8793             ; 8631
    .byte $00,$00,$00,$00,$00,$00,$04,$16,$02,$17,$0E,$18,$02,$18
; data region $12C641-$12C641 (unused): byte +$12 of frame record $862F (entry 32 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $24,$06,$FA,$E8,$00,$00,$FA,$F0,$01,$00,$FA,$F8,$02,$00,$FA,$00
    .byte $00,$00,$FA,$08,$01,$00,$FA,$10,$02,$00
B096_865B:
    .byte $80,$00
    .addr B096_8793             ; 865D
    .byte $00,$00,$00,$00,$00,$00,$04,$16,$02,$17,$0E,$18,$02,$18,$24,$06
    .byte $FA,$E8,$03,$00,$FA,$F0,$04,$00,$FA,$F8,$05,$00,$FA,$00,$06,$00
    .byte $FA,$08,$07,$00,$FA,$10,$08,$00
B096_8687:
; data region $12C687-$12C698 (sprite): frame record $8687 (entry 34) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00
    .addr B096_8793             ; 8689
    .byte $00,$00,$00,$00,$00,$00,$09,$16,$02,$17,$0E,$18,$02,$18
; data region $12C699-$12C699 (unused): byte +$12 of frame record $8687 (entry 34 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $24,$0C,$F2,$E8,$09,$00,$F2,$F0,$0A,$00,$F2,$F8,$0B,$00,$F2,$00
    .byte $09,$00,$F2,$08,$0A,$00,$F2,$10,$0C,$00,$FA,$E8,$0D,$00,$FA,$F0
    .byte $0E,$00,$FA,$F8,$0F,$00,$FA,$00,$10,$00,$FA,$08,$0E,$00,$FA,$10
    .byte $0F,$00
B096_86CB:
; data region $12C6CB-$12C6DC (sprite): frame record $86CB (entry 35) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00
    .addr B096_8793             ; 86CD
    .byte $00,$00,$00,$00,$00,$00,$00,$16,$05,$18,$00,$18,$08,$18
; data region $12C6DD-$12C6DD (unused): byte +$12 of frame record $86CB (entry 35 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $24,$06,$00,$E8,$11,$00,$00,$F0,$12,$00,$00,$F8,$13,$00,$00,$00
    .byte $14,$00,$00,$08,$12,$00,$00,$10,$15,$00
B096_86F7:
; data region $12C6F7-$12C708 (sprite): frame record $86F7 (entry 36) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00
    .addr B096_8793             ; 86F9
    .byte $00,$00,$00,$00,$00,$00,$00,$16,$05,$18,$00,$18,$08,$18
; data region $12C709-$12C709 (unused): byte +$12 of frame record $86F7 (entry 36 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $24,$06,$00,$E8,$16,$00,$00,$F0,$12,$40,$00,$F8,$17,$00,$00,$00
    .byte $18,$00,$00,$08,$12,$40,$00,$10,$19,$00
B096_8723:
    .byte $80,$00
    .addr B096_8793             ; 8725
    .byte $00,$00,$00,$00,$00,$00,$00,$16,$05,$18,$00,$18,$08,$18,$24,$06
    .byte $00,$E8,$1A,$00,$00,$F0,$1B,$00,$00,$F8,$1C,$00,$00,$00,$1D,$00
    .byte $00,$08,$1B,$00,$00,$10,$1E,$00
B096_874F:
    .byte $80,$00
    .addr B096_8793             ; 8751
    .byte $00,$00,$00,$00,$00,$00,$00,$16,$05,$17,$08,$18,$08,$18,$24,$0C
    .byte $F8,$E8,$1F,$00,$F8,$F0,$1F,$00,$F8,$F8,$1F,$00,$F8,$00,$1F,$00
    .byte $F8,$08,$1F,$00,$F8,$10,$1F,$00,$00,$E8,$20,$00,$00,$F0,$21,$00
    .byte $00,$F8,$22,$00,$00,$00,$22,$00,$00,$08,$22,$00,$00,$10,$23,$00
B096_8793:
; data region $12C793-$12C793 (unused): byte +0 of the sprite palette $8793 that frame records point at: SetObjectPalettes ($F5F1) starts with LDY #$00 / INY before its first LDA ($00),Y, so +0 is never read
    .byte $03,$1D,$2D,$10,$00,$18,$3D,$20,$2A,$32,$3B,$33,$0E,$08,$38,$37
; data region $12C7A3-$12C7A7 (unused): bank 096 $87A3-$87A7: the first 5 bytes of the second 16-byte block $87A3-$87B2 of the sprite palette group $8793-$87D2, the same values as the palette $8B83 (colours $0B $29 $20 $0E $27 ...); the frame records point only at the group's first block $8793 (palette slot 0), SetObjectPalettes ($F5F1) reads +1..+$0F of that block, and no pointer or operand for $87A3 is in banks 090-09F
    .byte $03,$0B,$29,$20,$0E,$27,$08,$16,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B096_87D3:
    .byte $C0,$00
    .addr B096_89CB             ; 87D5
    .byte $00,$00,$00,$00,$00,$00,$00,$16,$08,$17,$08,$18,$10,$18,$06,$06
    .byte $00,$E8,$00,$00,$00,$F0,$01,$00,$00,$F8,$02,$00,$00,$00,$03,$00
    .byte $00,$08,$04,$00,$00,$10,$05,$00
B096_87FF:
; data region $12C7FF-$12C810 (sprite): frame record $87FF (entry 40) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C6,$00
    .addr B096_89CB             ; 8801
    .byte $00,$00,$00,$00,$00,$00,$00,$16,$08,$17,$08,$18,$10,$18
; data region $12C811-$12C811 (unused): byte +$12 of frame record $87FF (entry 40 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $18
; data region $12C812-$12C85A (sprite): frame record $87FF (entry 40) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$F8,$E8,$06,$00,$F8,$F0,$07,$00,$F8,$F8,$08,$00,$F8,$00,$09
    .byte $00,$F8,$08,$0A,$00,$F8,$10,$0B,$00,$00,$E8,$0C,$00,$00,$F0,$0D
    .byte $00,$00,$F8,$0E,$00,$00,$00,$0F,$00,$00,$08,$10,$00,$00,$10,$11
    .byte $00,$08,$E8,$12,$00,$08,$F0,$13,$00,$08,$F8,$14,$00,$08,$00,$15
    .byte $00,$08,$08,$16,$00,$08,$10,$17,$00
B096_885B:
; data region $12C85B-$12C86C (sprite): frame record $885B (entry 41) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $D8,$00
    .addr B096_89CB             ; 885D
    .byte $00,$00,$00,$00,$00,$00,$00,$16,$08,$17,$08,$18,$10,$18
; data region $12C86D-$12C86D (unused): byte +$12 of frame record $885B (entry 41 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $2A
; data region $12C86E-$12C8B6 (sprite): frame record $885B (entry 41) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$F8,$E8,$18,$00,$F8,$F0,$19,$00,$F8,$F8,$1A,$00,$F8,$00,$1B
    .byte $00,$F8,$08,$1C,$00,$F8,$10,$1D,$00,$00,$E8,$1E,$00,$00,$F0,$1F
    .byte $00,$00,$F8,$20,$00,$00,$00,$21,$00,$00,$08,$22,$00,$00,$10,$23
    .byte $00,$08,$E8,$24,$00,$08,$F0,$25,$00,$08,$F8,$26,$00,$08,$00,$27
    .byte $00,$08,$08,$28,$00,$08,$10,$29,$00
B096_88B7:
; data region $12C8B7-$12C8C8 (sprite): frame record $88B7 (entry 42) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $EA,$00
    .addr B096_89CB             ; 88B9
    .byte $00,$00,$00,$00,$00,$00,$00,$16,$08,$17,$08,$18,$10,$18
; data region $12C8C9-$12C8C9 (unused): byte +$12 of frame record $88B7 (entry 42 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $3C
; data region $12C8CA-$12C912 (sprite): frame record $88B7 (entry 42) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$F8,$E8,$2A,$00,$F8,$F0,$2B,$00,$F8,$F8,$2C,$00,$F8,$00,$2D
    .byte $00,$F8,$08,$2E,$00,$F8,$10,$2F,$00,$00,$E8,$30,$00,$00,$F0,$31
    .byte $00,$00,$F8,$32,$00,$00,$00,$33,$00,$00,$08,$34,$00,$00,$10,$35
    .byte $00,$08,$E8,$36,$00,$08,$F0,$37,$00,$08,$F8,$38,$00,$08,$00,$39
    .byte $00,$08,$08,$3A,$00,$08,$10,$3B,$00
B096_8913:
; data region $12C913-$12C924 (sprite): frame record $8913 (entry 43) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$01
    .addr B096_89CB             ; 8915
    .byte $00,$00,$00,$00,$00,$00,$00,$16,$08,$17,$08,$18,$10,$18
; data region $12C925-$12C925 (unused): byte +$12 of frame record $8913 (entry 43 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $12
; data region $12C926-$12C96E (sprite): frame record $8913 (entry 43) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$F8,$E8,$00,$00,$F8,$F0,$01,$00,$F8,$F8,$02,$00,$F8,$00,$03
    .byte $00,$F8,$08,$04,$00,$F8,$10,$05,$00,$00,$E8,$06,$00,$00,$F0,$07
    .byte $00,$00,$F8,$08,$00,$00,$00,$09,$00,$00,$08,$0A,$00,$00,$10,$0B
    .byte $00,$08,$E8,$0C,$00,$08,$F0,$0D,$00,$08,$F8,$0E,$00,$08,$00,$0F
    .byte $00,$08,$08,$10,$00,$08,$10,$11,$00
B096_896F:
; data region $12C96F-$12C980 (sprite): frame record $896F (entry 44) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $12,$01
    .addr B096_89CB             ; 8971
    .byte $00,$00,$00,$00,$00,$00,$00,$16,$08,$17,$08,$18,$10,$18
; data region $12C981-$12C981 (unused): byte +$12 of frame record $896F (entry 44 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $24
; data region $12C982-$12C9CA (sprite): frame record $896F (entry 44) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$F8,$E8,$12,$00,$F8,$F0,$13,$00,$F8,$F8,$14,$00,$F8,$00,$15
    .byte $00,$F8,$08,$16,$00,$F8,$10,$17,$00,$00,$E8,$18,$00,$00,$F0,$19
    .byte $00,$00,$F8,$1A,$00,$00,$00,$1B,$00,$00,$08,$1C,$00,$00,$10,$1D
    .byte $00,$08,$E8,$1E,$00,$08,$F0,$1F,$00,$08,$F8,$20,$00,$08,$00,$21
    .byte $00,$08,$08,$22,$00,$08,$10,$23,$00
B096_89CB:
; data region $12C9CB-$12C9CB (unused): byte +0 of the sprite palette $89CB that frame records point at: SetObjectPalettes ($F5F1) starts with LDY #$00 / INY before its first LDA ($00),Y, so +0 is never read
    .byte $03,$1D,$2D,$10,$00,$18,$3D,$20,$2A,$32,$3B,$33,$0E,$08,$38,$37
; data region $12C9DB-$12C9DF (unused): bank 096 $89DB-$89DF: the first 5 bytes of the second 16-byte block $89DB-$89EA of the sprite palette group $89CB-$8A0A, the same values as the palette $8B83; the frame records point only at the group's first block $89CB (palette slot 0), SetObjectPalettes ($F5F1) reads +1..+$0F of that block, and no pointer or operand for $89DB is in the code and data banks (its only word match is in the x86 leftover bank 099)
    .byte $03,$0B,$29,$20,$0E,$27,$08,$16,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B096_8A0B:
; data region $12CA0B-$12CA1C (sprite): frame record $8A0B (entry 45) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00
    .addr B096_8B83             ; 8A0F
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $12CA1D-$12CA1D (unused): byte +$12 of frame record $8A0B (entry 45 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $28
; data region $12CA1E-$12CA2E (sprite): frame record $8A0B (entry 45) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$00,$01,$F8,$00,$01,$01,$00,$F8,$02,$01,$00,$00,$03
    .byte $01
B096_8A2F:
; data region $12CA2F-$12CA40 (sprite): frame record $8A2F (entry 46) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00
    .addr B096_8B83             ; 8A33
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $12CA41-$12CA41 (unused): byte +$12 of frame record $8A2F (entry 46 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $28
; data region $12CA42-$12CA52 (sprite): frame record $8A2F (entry 46) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$04,$01,$F8,$00,$05,$01,$00,$F8,$06,$01,$00,$00,$07
    .byte $01
B096_8A53:
; data region $12CA53-$12CA64 (sprite): frame record $8A53 (entry 47) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00
    .addr B096_8B83             ; 8A57
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $12CA65-$12CA65 (unused): byte +$12 of frame record $8A53 (entry 47 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $28
; data region $12CA66-$12CA76 (sprite): frame record $8A53 (entry 47) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$08,$01,$F8,$00,$09,$01,$00,$F8,$0A,$01,$00,$00,$0B
    .byte $01
B096_8A77:
; data region $12CA77-$12CA88 (sprite): frame record $8A77 (entry 48) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00
    .addr B096_8B83             ; 8A7B
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $12CA89-$12CA89 (unused): byte +$12 of frame record $8A77 (entry 48 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $28
; data region $12CA8A-$12CA9A (sprite): frame record $8A77 (entry 48) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$0C,$01,$F8,$00,$0D,$01,$00,$F8,$0E,$01,$00,$00,$0F
    .byte $01
B096_8A9B:
; data region $12CA9B-$12CAAC (sprite): frame record $8A9B (entry 49) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00
    .addr B096_8B83             ; 8A9F
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $12CAAD-$12CAAD (unused): byte +$12 of frame record $8A9B (entry 49 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $28
; data region $12CAAE-$12CABE (sprite): frame record $8A9B (entry 49) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$10,$01,$F8,$00,$11,$01,$00,$F8,$12,$01,$00,$00,$13
    .byte $01
B096_8ABF:
; data region $12CABF-$12CAD0 (sprite): frame record $8ABF (entry 50) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00
    .addr B096_8B83             ; 8AC3
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $12CAD1-$12CAD1 (unused): byte +$12 of frame record $8ABF (entry 50 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $28
; data region $12CAD2-$12CAE2 (sprite): frame record $8ABF (entry 50) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$14,$01,$F8,$00,$15,$01,$00,$F8,$16,$01,$00,$00,$17
    .byte $01
B096_8AE3:
; data region $12CAE3-$12CAF4 (sprite): frame record $8AE3 (entry 51) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00
    .addr B096_8B83             ; 8AE7
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $12CAF5-$12CAF5 (unused): byte +$12 of frame record $8AE3 (entry 51 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $28
; data region $12CAF6-$12CB06 (sprite): frame record $8AE3 (entry 51) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$18,$01,$F8,$00,$19,$01,$00,$F8,$1A,$01,$00,$00,$1B
    .byte $01
B096_8B07:
; data region $12CB07-$12CB18 (sprite): frame record $8B07 (entry 52) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00
    .addr B096_8B83             ; 8B0B
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $12CB19-$12CB19 (unused): byte +$12 of frame record $8B07 (entry 52 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $28
; data region $12CB1A-$12CB2A (sprite): frame record $8B07 (entry 52) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$1C,$01,$F8,$00,$1D,$01,$00,$F8,$1E,$01,$00,$00,$1F
    .byte $01
B096_8B2B:
; data region $12CB2B-$12CB3C (sprite): frame record $8B2B (entry 53) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00
    .addr B096_8B83             ; 8B2F
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $12CB3D-$12CB3D (unused): byte +$12 of frame record $8B2B (entry 53 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $28
; data region $12CB3E-$12CB4E (sprite): frame record $8B2B (entry 53) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$20,$01,$F8,$00,$21,$01,$00,$F8,$22,$01,$00,$00,$23
    .byte $01
B096_8B4F:
; data region $12CB4F-$12CB60 (sprite): frame record $8B4F (entry 54) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00
    .addr B096_8B83             ; 8B53
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $12CB61-$12CB61 (unused): byte +$12 of frame record $8B4F (entry 54 of the $8001 pointer table, bank 096): no code reads +$12 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11, DrawObjectSprites starts at +$13 with LDY #$13 at $F6A9)
    .byte $28
; data region $12CB62-$12CB72 (sprite): frame record $8B4F (entry 54) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$24,$01,$F8,$00,$25,$01,$00,$F8,$26,$01,$00,$00,$27
    .byte $01
; data region $12CB73-$12CB82 (unused): bank 096 $8B73-$8B82: a 16-byte sprite palette with the same values as the palettes $8793 and $89CB, stored in front of the palette $8B83; no frame record points at $8B73 (their palette pointers are $85FF, $8793, $89CB and $8B83) and no pointer or operand for $8B73 is in the code and data banks (its only word matches are in the x86 leftover bank 099)
    .byte $03,$1D,$2D,$10,$00,$18,$3D,$20,$2A,$32,$3B,$33,$0E,$08,$38,$37
B096_8B83:
; data region $12CB83-$12CB83 (unused): byte +0 of the sprite palette $8B83 that frame records point at: SetObjectPalettes ($F5F1) starts with LDY #$00 / INY before its first LDA ($00),Y, so +0 is never read
    .byte $03
; data region $12CB84-$12CB90 (palette): sprite palette at $8B83 (bytes +1..+$0D) from frame record $8A0B, read by SetObjectPalettes
    .byte $0B,$29,$20,$0E,$27,$08,$16,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $12CB93-$12CBB2 (unused): bank 096 $8B93-$8BB2: 32 bytes of $0E (the black fill value of the palettes), laid out as two 16-byte palette blocks after the palette $8B83; no frame record points into them and no pointer or operand for $8B93 or $8BA3 is in the code and data banks (one word match, in the x86 leftover bank 099)
    .incbin "baserom.bin", $12CB93, $146D   ; never accessed in recorded play
