; Leap -- bank $096, file $12C000-$12DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1584, graphics 0, untouched 6608
.segment "BANK_096"

    .byte $0C
; data region $12C001-$12C06E (table): frame pointer table at $8001 (bank 096, 55 entries up to the first record), read by DrawObject/DrawSpriteByIndex
    .byte $6F,$80,$9B,$80,$C7,$80,$F3,$80,$1F,$81,$4B,$81,$77,$81,$A3,$81
    .byte $CF,$81,$FB,$81,$27,$82,$53,$82,$7F,$82,$AB,$82,$D7,$82,$03,$83
    .byte $2F,$83,$5B,$83,$87,$83,$B3,$83,$DF,$83,$0B,$84,$37,$84,$63,$84
    .byte $8F,$84,$BB,$84,$E7,$84,$13,$85,$3F,$85,$6B,$85,$97,$85,$C3,$85
    .byte $2F,$86,$5B,$86,$87,$86,$CB,$86,$F7,$86,$23,$87,$4F,$87,$D3,$87
    .byte $FF,$87,$5B,$88,$B7,$88,$13,$89,$6F,$89,$0B,$8A,$2F,$8A,$53,$8A
    .byte $77,$8A,$9B,$8A,$BF,$8A,$E3,$8A,$07,$8B,$2B,$8B,$4F,$8B,$00,$00
    .byte $00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08
    .byte $06,$06,$E9,$F8,$00,$01,$E9,$00,$01,$01,$F1,$F8,$02,$01,$F1,$00
    .byte $03,$01,$F9,$F8,$04,$01,$F9,$00,$05,$01,$06,$00,$00,$00,$FF,$85
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$0A,$06,$E9,$F8
    .byte $00,$01,$E9,$00,$01,$01,$F1,$F8,$06,$01,$F1,$00,$07,$01,$F9,$F8
    .byte $08,$01,$F9,$00,$09,$01,$0A,$00,$00,$00,$FF,$85,$00,$00,$00,$00
    .byte $02,$04,$00,$04,$17,$08,$01,$08,$0E,$06,$E9,$F8,$00,$01,$E9,$00
    .byte $01,$01,$F1,$F8,$0A,$01,$F1,$00,$0B,$01,$F9,$F8,$0C,$01,$F9,$00
    .byte $0D,$01,$0E,$00,$00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04
    .byte $17,$08,$01,$08,$10,$06,$E9,$F8,$00,$01,$E9,$00,$01,$01,$F1,$F8
    .byte $06,$01,$F1,$00,$07,$01,$F9,$F8,$0E,$01,$F9,$00,$0F,$01,$10,$00
    .byte $00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08
    .byte $10,$06,$E9,$F8,$01,$41,$E9,$00,$00,$41,$F1,$F8,$03,$41,$F1,$00
    .byte $02,$41,$F9,$F8,$05,$41,$F9,$00,$04,$41,$10,$00,$00,$00,$FF,$85
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$10,$06,$E9,$F8
    .byte $01,$41,$E9,$00,$00,$41,$F1,$F8,$07,$41,$F1,$00,$06,$41,$F9,$F8
    .byte $09,$41,$F9,$00,$08,$41,$10,$00,$00,$00,$FF,$85,$00,$00,$00,$00
    .byte $02,$04,$00,$04,$17,$08,$01,$08,$10,$06,$E9,$F8,$01,$41,$E9,$00
    .byte $00,$41,$F1,$F8,$0B,$41,$F1,$00,$0A,$41,$F9,$F8,$0D,$41,$F9,$00
    .byte $0C,$41,$10,$00,$00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04
    .byte $17,$08,$01,$08,$10,$06,$E9,$F8,$01,$41,$E9,$00,$00,$41,$F1,$F8
    .byte $07,$41,$F1,$00,$06,$41,$F9,$F8,$0F,$41,$F9,$00,$0E,$41,$10,$00
    .byte $00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08
    .byte $16,$06,$E9,$F8,$10,$01,$E9,$00,$11,$01,$F1,$F8,$12,$01,$F1,$00
    .byte $13,$01,$F9,$F8,$14,$01,$F9,$00,$15,$01,$16,$00,$00,$00,$FF,$85
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$1A,$06,$E9,$F8
    .byte $10,$01,$E9,$00,$11,$01,$F1,$F8,$16,$01,$F1,$00,$17,$01,$F9,$F8
    .byte $18,$01,$F9,$00,$19,$01,$1A,$00,$00,$00,$FF,$85,$00,$00,$00,$00
    .byte $02,$04,$00,$04,$17,$08,$01,$08,$1E,$06,$E9,$F8,$00,$01,$E9,$00
    .byte $01,$01,$F1,$F8,$1A,$01,$F1,$00,$1B,$01,$F9,$F8,$1C,$01,$F9,$00
    .byte $1D,$01,$1E,$00,$00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04
    .byte $17,$08,$01,$08,$1E,$06,$E9,$F8,$01,$41,$E9,$00,$00,$41,$F1,$F8
    .byte $1B,$41,$F1,$00,$1A,$41,$F9,$F8,$1D,$41,$F9,$00,$1C,$41,$1E,$00
    .byte $00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08
    .byte $22,$06,$E9,$F8,$00,$01,$E9,$00,$01,$01,$F1,$F8,$1E,$01,$F1,$00
    .byte $1F,$01,$F9,$F8,$20,$01,$F9,$00,$21,$01,$22,$00,$00,$00,$FF,$85
    .byte $00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$22,$06,$E9,$F8
    .byte $01,$41,$E9,$00,$00,$41,$F1,$F8,$1F,$41,$F1,$00,$1E,$41,$F9,$F8
    .byte $21,$41,$F9,$00,$20,$41,$22,$00,$00,$00,$FF,$85,$00,$00,$00,$00
    .byte $02,$04,$00,$04,$17,$08,$01,$08,$22,$06,$E9,$F8,$11,$41,$E9,$00
    .byte $10,$41,$F1,$F8,$13,$41,$F1,$00,$12,$41,$F9,$F8,$15,$41,$F9,$00
    .byte $14,$41,$22,$00,$00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04
    .byte $17,$08,$01,$08,$22,$06,$E9,$F8,$11,$41,$E9,$00,$10,$41,$F1,$F8
    .byte $17,$41,$F1,$00,$16,$41,$F9,$F8,$19,$41,$F9,$00,$18,$41
; data region $12C32F-$12C340 (sprite): frame record $832F (entry 16) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $22,$00,$00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04,$17,$08
    .byte $01,$08,$28
; data region $12C342-$12C35A (sprite): frame record $832F (entry 16) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$E9,$F8,$22,$01,$E9,$00,$23,$01,$F1,$F8,$24,$01,$F1,$00,$25
    .byte $01,$F9,$F8,$26,$01,$F9,$00,$27,$01,$28,$00,$00,$00,$FF,$85,$00
    .byte $00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$2C,$06,$E9,$F8,$22
    .byte $01,$E9,$00,$23,$01,$F1,$F8,$28,$01,$F1,$00,$29,$01,$F9,$F8,$2A
    .byte $01,$F9,$00,$2B,$01
; data region $12C387-$12C398 (sprite): frame record $8387 (entry 18) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $2C,$00,$00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04,$17,$08
    .byte $01,$08,$30
; data region $12C39A-$12C3B2 (sprite): frame record $8387 (entry 18) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$E9,$F8,$22,$01,$E9,$00,$23,$01,$F1,$F8,$2C,$01,$F1,$00,$2D
    .byte $01,$F9,$F8,$2E,$01,$F9,$00,$2F,$01,$30,$00,$00,$00,$FF,$85,$00
    .byte $00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$32,$06,$E9,$F8,$22
    .byte $01,$E9,$00,$23,$01,$F1,$F8,$28,$01,$F1,$00,$29,$01,$F9,$F8,$30
    .byte $01,$F9,$00,$31,$01
; data region $12C3DF-$12C3F0 (sprite): frame record $83DF (entry 20) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $32,$00,$00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04,$17,$08
    .byte $01,$08,$32
; data region $12C3F2-$12C40A (sprite): frame record $83DF (entry 20) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$E9,$F8,$23,$41,$E9,$00,$22,$41,$F1,$F8,$25,$41,$F1,$00,$24
    .byte $41,$F9,$F8,$27,$41,$F9,$00,$26,$41,$32,$00,$00,$00,$FF,$85,$00
    .byte $00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$32,$06,$E9,$F8,$23
    .byte $41,$E9,$00,$22,$41,$F1,$F8,$29,$41,$F1,$00,$28,$41,$F9,$F8,$2B
    .byte $41,$F9,$00,$2A,$41
; data region $12C437-$12C448 (sprite): frame record $8437 (entry 22) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $32,$00,$00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04,$17,$08
    .byte $01,$08,$32
; data region $12C44A-$12C462 (sprite): frame record $8437 (entry 22) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$E9,$F8,$23,$41,$E9,$00,$22,$41,$F1,$F8,$2D,$41,$F1,$00,$2C
    .byte $41,$F9,$F8,$2F,$41,$F9,$00,$2E,$41,$32,$00,$00,$00,$FF,$85,$00
    .byte $00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$32,$06,$E9,$F8,$23
    .byte $41,$E9,$00,$22,$41,$F1,$F8,$29,$41,$F1,$00,$28,$41,$F9,$F8,$31
    .byte $41,$F9,$00,$30,$41
; data region $12C48F-$12C4A0 (sprite): frame record $848F (entry 24) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $32,$00,$00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04,$17,$08
    .byte $01,$08,$38
; data region $12C4A2-$12C4BA (sprite): frame record $848F (entry 24) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$E9,$F8,$32,$01,$E9,$00,$33,$01,$F1,$F8,$34,$01,$F1,$00,$35
    .byte $01,$F9,$F8,$36,$01,$F9,$00,$37,$01,$38,$00,$00,$00,$FF,$85,$00
    .byte $00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$3C,$06,$E9,$F8,$32
    .byte $01,$E9,$00,$33,$01,$F1,$F8,$38,$01,$F1,$00,$39,$01,$F9,$F8,$3A
    .byte $01,$F9,$00,$3B,$01,$40,$00,$00,$00,$FF,$85,$00,$00,$00,$00,$02
    .byte $04,$00,$04,$17,$08,$01,$08,$06,$06,$E9,$F8,$00,$01,$E9,$00,$01
    .byte $01,$F1,$F8,$02,$01,$F1,$00,$03,$01,$F9,$F8,$04,$01,$F9,$00,$05
    .byte $01,$46,$00,$00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04,$17
    .byte $08,$01,$08,$06,$06,$E9,$F8,$01,$41,$E9,$00,$00,$41,$F1,$F8,$03
    .byte $41,$F1,$00,$02,$41,$F9,$F8,$05,$41,$F9,$00,$04,$41,$46,$00,$00
    .byte $00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$0A
    .byte $06,$E9,$F8,$00,$01,$E9,$00,$01,$01,$F1,$F8,$06,$01,$F1,$00,$07
    .byte $01,$F9,$F8,$08,$01,$F9,$00,$09,$01,$4A,$00,$00,$00,$FF,$85,$00
    .byte $00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$0A,$06,$E9,$F8,$01
    .byte $41,$E9,$00,$00,$41,$F1,$F8,$07,$41,$F1,$00,$06,$41,$F9,$F8,$09
    .byte $41,$F9,$00,$08,$41
; data region $12C597-$12C5A8 (sprite): frame record $8597 (entry 30) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $4A,$00,$00,$00,$FF,$85,$00,$00,$00,$00,$02,$04,$00,$04,$17,$08
    .byte $01,$08,$10
; data region $12C5AA-$12C5C2 (sprite): frame record $8597 (entry 30) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$E9,$F8,$0A,$01,$E9,$00,$0B,$01,$F1,$F8,$0C,$01,$F1,$00,$0D
    .byte $01,$F9,$F8,$0E,$01,$F9,$00,$0F,$01,$50,$00,$00,$00,$FF,$85,$00
    .byte $00,$00,$00,$02,$04,$00,$04,$17,$08,$01,$08,$14,$06,$E9,$F8,$0A
    .byte $01,$E9,$00,$0B,$01,$F1,$F8,$10,$01,$F1,$00,$11,$01,$F9,$F8,$12
    .byte $01,$F9,$00,$13,$01,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$03,$0E,$2A,$20,$27,$08,$16,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E
; data region $12C62F-$12C640 (sprite): frame record $862F (entry 32) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00,$93,$87,$00,$00,$00,$00,$00,$00,$04,$16,$02,$17,$0E,$18
    .byte $02,$18,$24,$06,$FA,$E8,$00,$00,$FA,$F0,$01,$00,$FA,$F8,$02,$00
    .byte $FA,$00,$00,$00,$FA,$08,$01,$00,$FA,$10,$02,$00,$80,$00,$93,$87
    .byte $00,$00,$00,$00,$00,$00,$04,$16,$02,$17,$0E,$18,$02,$18,$24,$06
    .byte $FA,$E8,$03,$00,$FA,$F0,$04,$00,$FA,$F8,$05,$00,$FA,$00,$06,$00
    .byte $FA,$08,$07,$00,$FA,$10,$08,$00
; data region $12C687-$12C698 (sprite): frame record $8687 (entry 34) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00,$93,$87,$00,$00,$00,$00,$00,$00,$09,$16,$02,$17,$0E,$18
    .byte $02,$18,$24,$0C,$F2,$E8,$09,$00,$F2,$F0,$0A,$00,$F2,$F8,$0B,$00
    .byte $F2,$00,$09,$00,$F2,$08,$0A,$00,$F2,$10,$0C,$00,$FA,$E8,$0D,$00
    .byte $FA,$F0,$0E,$00,$FA,$F8,$0F,$00,$FA,$00,$10,$00,$FA,$08,$0E,$00
    .byte $FA,$10,$0F,$00
; data region $12C6CB-$12C6DC (sprite): frame record $86CB (entry 35) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00,$93,$87,$00,$00,$00,$00,$00,$00,$00,$16,$05,$18,$00,$18
    .byte $08,$18,$24,$06,$00,$E8,$11,$00,$00,$F0,$12,$00,$00,$F8,$13,$00
    .byte $00,$00,$14,$00,$00,$08,$12,$00,$00,$10,$15,$00
; data region $12C6F7-$12C708 (sprite): frame record $86F7 (entry 36) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00,$93,$87,$00,$00,$00,$00,$00,$00,$00,$16,$05,$18,$00,$18
    .byte $08,$18,$24,$06,$00,$E8,$16,$00,$00,$F0,$12,$40,$00,$F8,$17,$00
    .byte $00,$00,$18,$00,$00,$08,$12,$40,$00,$10,$19,$00,$80,$00,$93,$87
    .byte $00,$00,$00,$00,$00,$00,$00,$16,$05,$18,$00,$18,$08,$18,$24,$06
    .byte $00,$E8,$1A,$00,$00,$F0,$1B,$00,$00,$F8,$1C,$00,$00,$00,$1D,$00
    .byte $00,$08,$1B,$00,$00,$10,$1E,$00,$80,$00,$93,$87,$00,$00,$00,$00
    .byte $00,$00,$00,$16,$05,$17,$08,$18,$08,$18,$24,$0C,$F8,$E8,$1F,$00
    .byte $F8,$F0,$1F,$00,$F8,$F8,$1F,$00,$F8,$00,$1F,$00,$F8,$08,$1F,$00
    .byte $F8,$10,$1F,$00,$00,$E8,$20,$00,$00,$F0,$21,$00,$00,$F8,$22,$00
    .byte $00,$00,$22,$00,$00,$08,$22,$00,$00,$10,$23,$00,$03,$1D,$2D,$10
    .byte $00,$18,$3D,$20,$2A,$32,$3B,$33,$0E,$08,$38,$37,$03,$0B,$29,$20
    .byte $0E,$27,$08,$16,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$C0,$00,$CB,$89
    .byte $00,$00,$00,$00,$00,$00,$00,$16,$08,$17,$08,$18,$10,$18,$06,$06
    .byte $00,$E8,$00,$00,$00,$F0,$01,$00,$00,$F8,$02,$00,$00,$00,$03,$00
    .byte $00,$08,$04,$00,$00,$10,$05,$00
; data region $12C7FF-$12C810 (sprite): frame record $87FF (entry 40) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C6,$00,$CB,$89,$00,$00,$00,$00,$00,$00,$00,$16,$08,$17,$08,$18
    .byte $10,$18,$18
; data region $12C812-$12C85A (sprite): frame record $87FF (entry 40) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$F8,$E8,$06,$00,$F8,$F0,$07,$00,$F8,$F8,$08,$00,$F8,$00,$09
    .byte $00,$F8,$08,$0A,$00,$F8,$10,$0B,$00,$00,$E8,$0C,$00,$00,$F0,$0D
    .byte $00,$00,$F8,$0E,$00,$00,$00,$0F,$00,$00,$08,$10,$00,$00,$10,$11
    .byte $00,$08,$E8,$12,$00,$08,$F0,$13,$00,$08,$F8,$14,$00,$08,$00,$15
    .byte $00,$08,$08,$16,$00,$08,$10,$17,$00
; data region $12C85B-$12C86C (sprite): frame record $885B (entry 41) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $D8,$00,$CB,$89,$00,$00,$00,$00,$00,$00,$00,$16,$08,$17,$08,$18
    .byte $10,$18,$2A
; data region $12C86E-$12C8B6 (sprite): frame record $885B (entry 41) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$F8,$E8,$18,$00,$F8,$F0,$19,$00,$F8,$F8,$1A,$00,$F8,$00,$1B
    .byte $00,$F8,$08,$1C,$00,$F8,$10,$1D,$00,$00,$E8,$1E,$00,$00,$F0,$1F
    .byte $00,$00,$F8,$20,$00,$00,$00,$21,$00,$00,$08,$22,$00,$00,$10,$23
    .byte $00,$08,$E8,$24,$00,$08,$F0,$25,$00,$08,$F8,$26,$00,$08,$00,$27
    .byte $00,$08,$08,$28,$00,$08,$10,$29,$00
; data region $12C8B7-$12C8C8 (sprite): frame record $88B7 (entry 42) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $EA,$00,$CB,$89,$00,$00,$00,$00,$00,$00,$00,$16,$08,$17,$08,$18
    .byte $10,$18,$3C
; data region $12C8CA-$12C912 (sprite): frame record $88B7 (entry 42) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$F8,$E8,$2A,$00,$F8,$F0,$2B,$00,$F8,$F8,$2C,$00,$F8,$00,$2D
    .byte $00,$F8,$08,$2E,$00,$F8,$10,$2F,$00,$00,$E8,$30,$00,$00,$F0,$31
    .byte $00,$00,$F8,$32,$00,$00,$00,$33,$00,$00,$08,$34,$00,$00,$10,$35
    .byte $00,$08,$E8,$36,$00,$08,$F0,$37,$00,$08,$F8,$38,$00,$08,$00,$39
    .byte $00,$08,$08,$3A,$00,$08,$10,$3B,$00
; data region $12C913-$12C924 (sprite): frame record $8913 (entry 43) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$01,$CB,$89,$00,$00,$00,$00,$00,$00,$00,$16,$08,$17,$08,$18
    .byte $10,$18,$12
; data region $12C926-$12C96E (sprite): frame record $8913 (entry 43) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$F8,$E8,$00,$00,$F8,$F0,$01,$00,$F8,$F8,$02,$00,$F8,$00,$03
    .byte $00,$F8,$08,$04,$00,$F8,$10,$05,$00,$00,$E8,$06,$00,$00,$F0,$07
    .byte $00,$00,$F8,$08,$00,$00,$00,$09,$00,$00,$08,$0A,$00,$00,$10,$0B
    .byte $00,$08,$E8,$0C,$00,$08,$F0,$0D,$00,$08,$F8,$0E,$00,$08,$00,$0F
    .byte $00,$08,$08,$10,$00,$08,$10,$11,$00
; data region $12C96F-$12C980 (sprite): frame record $896F (entry 44) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $12,$01,$CB,$89,$00,$00,$00,$00,$00,$00,$00,$16,$08,$17,$08,$18
    .byte $10,$18,$24
; data region $12C982-$12C9CA (sprite): frame record $896F (entry 44) +$13 count 18 and 18 sprite entries, read by DrawSpriteRecord
    .byte $12,$F8,$E8,$12,$00,$F8,$F0,$13,$00,$F8,$F8,$14,$00,$F8,$00,$15
    .byte $00,$F8,$08,$16,$00,$F8,$10,$17,$00,$00,$E8,$18,$00,$00,$F0,$19
    .byte $00,$00,$F8,$1A,$00,$00,$00,$1B,$00,$00,$08,$1C,$00,$00,$10,$1D
    .byte $00,$08,$E8,$1E,$00,$08,$F0,$1F,$00,$08,$F8,$20,$00,$08,$00,$21
    .byte $00,$08,$08,$22,$00,$08,$10,$23,$00,$03,$1D,$2D,$10,$00,$18,$3D
    .byte $20,$2A,$32,$3B,$33,$0E,$08,$38,$37,$03,$0B,$29,$20,$0E,$27,$08
    .byte $16,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $12CA0B-$12CA1C (sprite): frame record $8A0B (entry 45) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00,$83,$8B,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$28
; data region $12CA1E-$12CA2E (sprite): frame record $8A0B (entry 45) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$00,$01,$F8,$00,$01,$01,$00,$F8,$02,$01,$00,$00,$03
    .byte $01
; data region $12CA2F-$12CA40 (sprite): frame record $8A2F (entry 46) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00,$83,$8B,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$28
; data region $12CA42-$12CA52 (sprite): frame record $8A2F (entry 46) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$04,$01,$F8,$00,$05,$01,$00,$F8,$06,$01,$00,$00,$07
    .byte $01
; data region $12CA53-$12CA64 (sprite): frame record $8A53 (entry 47) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00,$83,$8B,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$28
; data region $12CA66-$12CA76 (sprite): frame record $8A53 (entry 47) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$08,$01,$F8,$00,$09,$01,$00,$F8,$0A,$01,$00,$00,$0B
    .byte $01
; data region $12CA77-$12CA88 (sprite): frame record $8A77 (entry 48) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00,$83,$8B,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$28
; data region $12CA8A-$12CA9A (sprite): frame record $8A77 (entry 48) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$0C,$01,$F8,$00,$0D,$01,$00,$F8,$0E,$01,$00,$00,$0F
    .byte $01
; data region $12CA9B-$12CAAC (sprite): frame record $8A9B (entry 49) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00,$83,$8B,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$28
; data region $12CAAE-$12CABE (sprite): frame record $8A9B (entry 49) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$10,$01,$F8,$00,$11,$01,$00,$F8,$12,$01,$00,$00,$13
    .byte $01
; data region $12CABF-$12CAD0 (sprite): frame record $8ABF (entry 50) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00,$83,$8B,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$28
; data region $12CAD2-$12CAE2 (sprite): frame record $8ABF (entry 50) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$14,$01,$F8,$00,$15,$01,$00,$F8,$16,$01,$00,$00,$17
    .byte $01
; data region $12CAE3-$12CAF4 (sprite): frame record $8AE3 (entry 51) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00,$83,$8B,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$28
; data region $12CAF6-$12CB06 (sprite): frame record $8AE3 (entry 51) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$18,$01,$F8,$00,$19,$01,$00,$F8,$1A,$01,$00,$00,$1B
    .byte $01
; data region $12CB07-$12CB18 (sprite): frame record $8B07 (entry 52) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00,$83,$8B,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$28
; data region $12CB1A-$12CB2A (sprite): frame record $8B07 (entry 52) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$1C,$01,$F8,$00,$1D,$01,$00,$F8,$1E,$01,$00,$00,$1F
    .byte $01
; data region $12CB2B-$12CB3C (sprite): frame record $8B2B (entry 53) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00,$83,$8B,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$28
; data region $12CB3E-$12CB4E (sprite): frame record $8B2B (entry 53) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$20,$01,$F8,$00,$21,$01,$00,$F8,$22,$01,$00,$00,$23
    .byte $01
; data region $12CB4F-$12CB60 (sprite): frame record $8B4F (entry 54) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01,$00,$00,$83,$8B,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$28
; data region $12CB62-$12CB72 (sprite): frame record $8B4F (entry 54) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F8,$24,$01,$F8,$00,$25,$01,$00,$F8,$26,$01,$00,$00,$27
    .byte $01,$03,$1D,$2D,$10,$00,$18,$3D,$20,$2A,$32,$3B,$33,$0E,$08,$38
    .byte $37,$03
; data region $12CB84-$12CB90 (palette): sprite palette at $8B83 (bytes +1..+$0D) from frame record $8A0B, read by SetObjectPalettes
    .incbin "baserom.bin", $12CB84, $147C   ; never accessed in recorded play
