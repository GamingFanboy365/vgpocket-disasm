; Fire Fight -- bank $061, file $0C2000-$0C3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3576, graphics 0, untouched 4616
.segment "BANK_061"

    .byte $02
B061_8001:
; data region $0C2001-$0C2120 (table): frame pointer table at $8001 (bank 061, 144 entries up to the first record), read by DrawObject/DrawSpriteByIndex
    .addr B061_8121             ; 8001
    .addr B061_81B5             ; 8003
    .addr B061_81E9             ; 8005
    .addr B061_821D             ; 8007
    .addr B061_8249             ; 8009
    .addr B061_82B5             ; 800B
    .addr B061_82D9             ; 800D
    .addr B061_82FD             ; 800F
    .addr B061_8321             ; 8011
    .addr B061_8345             ; 8013
    .addr B061_836D             ; 8015
    .addr B061_8395             ; 8017
    .addr B061_83BD             ; 8019
    .addr B061_83E5             ; 801B
    .addr B061_8401             ; 801D
    .addr B061_841D             ; 801F
    .addr B061_8439             ; 8021
    .addr B061_8451             ; 8023
    .addr B061_8479             ; 8025
    .addr B061_8491             ; 8027
    .addr B061_84A9             ; 8029
    .addr B061_84C5             ; 802B
    .addr B061_84E1             ; 802D
    .addr B061_853D             ; 802F
    .addr B061_8559             ; 8031
    .addr B061_8575             ; 8033
    .addr B061_8591             ; 8035
    .addr B061_85AD             ; 8037
    .addr B061_85C9             ; 8039
    .addr B061_85E5             ; 803B
    .addr B061_8601             ; 803D
    .addr B061_861D             ; 803F
    .addr B061_8639             ; 8041
    .addr B061_8655             ; 8043
    .addr B061_8671             ; 8045
    .addr B061_868D             ; 8047
    .addr B061_86A9             ; 8049
    .addr B061_86CD             ; 804B
    .addr B061_86F9             ; 804D
    .addr B061_8765             ; 804F
    .addr B061_8781             ; 8051
    .addr B061_8799             ; 8053
    .addr B061_87B5             ; 8055
    .addr B061_87D1             ; 8057
    .addr B061_87ED             ; 8059
    .addr B061_8809             ; 805B
    .addr B061_8825             ; 805D
    .addr B061_8841             ; 805F
    .addr B061_885D             ; 8061
    .addr B061_8879             ; 8063
    .addr B061_88A5             ; 8065
    .addr B061_88D1             ; 8067
    .addr B061_88FD             ; 8069
    .addr B061_8969             ; 806B
    .addr B061_8981             ; 806D
    .addr B061_8999             ; 806F
    .addr B061_89B5             ; 8071
    .addr B061_89D1             ; 8073
    .addr B061_89E9             ; 8075
    .addr B061_8A01             ; 8077
    .addr B061_8A1D             ; 8079
    .addr B061_8A39             ; 807B
    .addr B061_8A51             ; 807D
    .addr B061_8A69             ; 807F
    .addr B061_8A85             ; 8081
    .addr B061_8AE1             ; 8083
    .addr B061_8AF9             ; 8085
    .addr B061_8B11             ; 8087
    .addr B061_8B2D             ; 8089
    .addr B061_8B49             ; 808B
    .addr B061_8B61             ; 808D
    .addr B061_8B79             ; 808F
    .addr B061_8B95             ; 8091
    .addr B061_8BB1             ; 8093
    .addr B061_8BC9             ; 8095
    .addr B061_8BE1             ; 8097
    .addr B061_8BFD             ; 8099
    .addr B061_8C59             ; 809B
    .addr B061_8C71             ; 809D
    .addr B061_8C89             ; 809F
    .addr B061_8CA5             ; 80A1
    .addr B061_8CC1             ; 80A3
    .addr B061_8CD9             ; 80A5
    .addr B061_8CF1             ; 80A7
    .addr B061_8D0D             ; 80A9
    .addr B061_8D29             ; 80AB
    .addr B061_8D41             ; 80AD
    .addr B061_8D59             ; 80AF
    .addr B061_8D75             ; 80B1
    .addr B061_8DD1             ; 80B3
    .addr B061_8DE9             ; 80B5
    .addr B061_8E01             ; 80B7
    .addr B061_8E1D             ; 80B9
    .addr B061_8E39             ; 80BB
    .addr B061_8E51             ; 80BD
    .addr B061_8E69             ; 80BF
    .addr B061_8E85             ; 80C1
    .addr B061_8EA1             ; 80C3
    .addr B061_8EB9             ; 80C5
    .addr B061_8ED1             ; 80C7
    .addr B061_8EED             ; 80C9
    .addr B061_8F49             ; 80CB
    .addr B061_8F61             ; 80CD
    .addr B061_8F7D             ; 80CF
    .addr B061_8F99             ; 80D1
    .addr B061_8FC5             ; 80D3
    .addr B061_8FE9             ; 80D5
    .addr B061_900D             ; 80D7
    .addr B061_9051             ; 80D9
    .addr B061_90A5             ; 80DB
    .addr B061_9129             ; 80DD
    .addr B061_91FD             ; 80DF
    .addr B061_9215             ; 80E1
    .addr B061_922D             ; 80E3
    .addr B061_9245             ; 80E5
    .addr B061_925D             ; 80E7
    .addr B061_9275             ; 80E9
    .addr B061_928D             ; 80EB
    .addr B061_92A5             ; 80ED
    .addr B061_92BD             ; 80EF
    .addr B061_92D5             ; 80F1
    .addr B061_92ED             ; 80F3
    .addr B061_9339             ; 80F5
    .addr B061_9351             ; 80F7
    .addr B061_9369             ; 80F9
    .addr B061_9381             ; 80FB
    .addr B061_9399             ; 80FD
    .addr B061_93B1             ; 80FF
    .addr B061_93C9             ; 8101
    .addr B061_93E1             ; 8103
    .addr B061_93F9             ; 8105
    .addr B061_9411             ; 8107
    .addr B061_9469             ; 8109
    .addr B061_948D             ; 810B
    .addr B061_94B1             ; 810D
    .addr B061_94D5             ; 810F
    .addr B061_94F9             ; 8111
    .addr B061_951D             ; 8113
    .addr B061_9541             ; 8115
    .addr B061_9565             ; 8117
    .addr B061_9589             ; 8119
    .addr B061_95AD             ; 811B
    .addr B061_9621             ; 811D
    .addr B061_966D             ; 811F
B061_8121:
    .byte $00,$00
    .addr B061_8175             ; 8123
    .byte $00,$00,$00,$00,$00,$00,$10,$20,$10,$20,$10,$20,$10,$20,$0F,$10
    .byte $F0,$E0,$01,$00,$F0,$E8,$03,$00,$F0,$F0,$05,$00,$F0,$F8,$07,$00
    .byte $F0,$00,$09,$00,$F0,$08,$0B,$00,$F0,$10,$0D,$00,$F0,$18,$0F,$00
    .byte $00,$E0,$11,$00,$00,$E8,$13,$00,$00,$F0,$15,$00,$00,$F8,$17,$00
    .byte $00,$00,$19,$00,$00,$08,$11,$00,$00,$10,$1B,$00,$00,$18,$1D,$00
B061_8175:
; data region $0C2175-$0C2175 (unused): byte +0 ($2C) of the palette record $8175 (palette pointer of frame record $8121): SetObjectPalettes ($F6B0-$F6B4: LDY #$00, INY before the first LDA ($00),Y) starts reading at +1, so +0 is never read
    .byte $2C,$0E,$20,$16,$2C,$0E,$21,$37,$2C,$0E,$2A,$37,$2C,$27,$16,$06
; data region $0C2185-$0C21B4 (other): $2C fill: bytes +$10..+$3F of the 64-byte palette record $8175 (SetObjectPalettes reads only +1..+$0F; the record is padded to 64 bytes with this value, like the other palette records of this bank)
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
B061_81B5:
    .byte $40,$00
    .addr B061_8275             ; 81B7
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10,$1C,$08
    .byte $F0,$F0,$01,$00,$F0,$F8,$03,$00,$F0,$00,$05,$00,$F0,$08,$07,$00
    .byte $00,$F0,$09,$00,$00,$F8,$0B,$00,$00,$00,$0D,$00,$00,$08,$0F,$00
B061_81E9:
    .byte $40,$00
    .addr B061_8275             ; 81EB
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10,$1C,$08
    .byte $F0,$F0,$11,$00,$F0,$F8,$13,$00,$F0,$00,$15,$00,$F0,$08,$17,$00
    .byte $00,$F0,$19,$00,$00,$F8,$1B,$00,$00,$00,$1D,$00,$00,$08,$1F,$00
B061_821D:
; data region $0C221D-$0C222E (sprite): frame record $821D (entry 3) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$00
    .addr B061_8275             ; 821F
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C,$1C
; data region $0C2230-$0C2248 (sprite): frame record $821D (entry 3) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$F0,$F4,$21,$00,$F0,$FC,$23,$00,$F0,$04,$25,$00,$00,$F4,$27
    .byte $00,$00,$FC,$29,$00,$00,$04,$2B,$00
B061_8249:
; data region $0C2249-$0C225A (sprite): frame record $8249 (entry 4) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$00
    .addr B061_8275             ; 824B
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $0C225B-$0C225B (unused): byte +$12 ($1C) of frame record $8249 (entry 4 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1C
; data region $0C225C-$0C2274 (sprite): frame record $8249 (entry 4) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$F0,$F4,$2D,$00,$F0,$FC,$2F,$00,$F0,$04,$31,$00,$00,$F4,$33
    .byte $00,$00,$FC,$35,$00,$00,$04,$37,$00
B061_8275:
; data region $0C2275-$0C2275 (unused): byte +0 ($2C) of the palette record $8275 (palette pointer of the 4 frame records $81B5-$8249): SetObjectPalettes ($F6B0-$F6B4: LDY #$00, INY before the first LDA ($00),Y) starts reading at +1, so +0 is never read
    .byte $2C,$0E,$20,$16,$2C,$0E,$21,$37,$2C,$0E,$2A,$37,$2C,$27,$16,$06
; data region $0C2285-$0C22B4 (other): $2C fill: bytes +$10..+$3F of the 64-byte palette record $8275 (SetObjectPalettes reads only +1..+$0F; the record is padded to 64 bytes with this value, like the other palette records of this bank)
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
B061_82B5:
    .byte $80,$00
    .addr B061_84FD             ; 82B7
    .byte $00,$00,$00,$00,$00,$00,$02,$08,$06,$08,$08,$10,$08,$10,$18,$04
    .byte $F8,$F0,$01,$00,$F8,$F8,$03,$00,$F8,$00,$03,$40,$F8,$08,$05,$00
B061_82D9:
; data region $0C22D9-$0C22EA (sprite): frame record $82D9 (entry 6) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00
    .addr B061_84FD             ; 82DB
    .byte $00,$00,$00,$00,$00,$00,$02,$08,$06,$08,$08,$10,$08,$10
; data region $0C22EB-$0C22EB (unused): byte +$12 ($18) of frame record $82D9 (entry 6 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18,$04,$F8,$F0,$07,$00,$F8,$F8,$03,$00,$F8,$00,$03,$40,$F8,$08
    .byte $07,$40
B061_82FD:
    .byte $80,$00
    .addr B061_84FD             ; 82FF
    .byte $00,$00,$00,$00,$00,$00,$02,$08,$06,$08,$08,$10,$08,$10,$18,$04
    .byte $F8,$F0,$07,$00,$F8,$F8,$09,$00,$F8,$00,$09,$40,$F8,$08,$07,$40
B061_8321:
; data region $0C2321-$0C2332 (sprite): frame record $8321 (entry 8) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00
    .addr B061_84FD             ; 8323
    .byte $00,$00,$00,$00,$00,$00,$02,$08,$06,$08,$08,$10,$08,$10
; data region $0C2333-$0C2333 (unused): byte +$12 ($18) of frame record $8321 (entry 8 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18,$04,$F8,$F0,$01,$00,$F8,$F8,$09,$80,$F8,$00,$09,$C0,$F8,$08
    .byte $05,$00
B061_8345:
    .byte $80,$00
    .addr B061_84FD             ; 8347
    .byte $00,$00,$00,$00,$00,$00,$02,$0C,$06,$0C,$08,$14,$08,$14,$18,$05
    .byte $F8,$EC,$01,$00,$F8,$F4,$03,$00,$F8,$FC,$0B,$00,$F8,$04,$03,$40
    .byte $F8,$0C,$05,$00
B061_836D:
; data region $0C236D-$0C237E (sprite): frame record $836D (entry 10) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00
    .addr B061_84FD             ; 836F
    .byte $00,$00,$00,$00,$00,$00,$02,$0C,$06,$0C,$08,$14,$08,$14
; data region $0C237F-$0C237F (unused): byte +$12 ($18) of frame record $836D (entry 10 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18,$05,$F8,$EC,$07,$00,$F8,$F4,$03,$00,$F8,$FC,$0B,$00,$F8,$04
    .byte $03,$40,$F8,$0C,$07,$40
B061_8395:
    .byte $80,$00
    .addr B061_84FD             ; 8397
    .byte $00,$00,$00,$00,$00,$00,$02,$0C,$06,$0C,$08,$14,$08,$14,$18,$05
    .byte $F8,$EC,$07,$00,$F8,$F4,$0D,$00,$F8,$FC,$0F,$00,$F8,$04,$0D,$40
    .byte $F8,$0C,$07,$40
B061_83BD:
; data region $0C23BD-$0C23CE (sprite): frame record $83BD (entry 12) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00
    .addr B061_84FD             ; 83BF
    .byte $00,$00,$00,$00,$00,$00,$02,$0C,$06,$0C,$08,$14,$08,$14
; data region $0C23CF-$0C23CF (unused): byte +$12 ($18) of frame record $83BD (entry 12 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18,$05,$F8,$EC,$01,$00,$F8,$F4,$11,$00,$F8,$FC,$13,$00,$F8,$04
    .byte $11,$40,$F8,$0C,$05,$00
B061_83E5:
    .byte $80,$00
    .addr B061_84FD             ; 83E7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$18,$02
    .byte $F8,$F8,$15,$00,$F8,$00,$15,$40
B061_8401:
; data region $0C2401-$0C2412 (sprite): frame record $8401 (entry 14) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00
    .addr B061_84FD             ; 8403
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2413-$0C2413 (unused): byte +$12 ($18) of frame record $8401 (entry 14 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18,$02,$F8,$F8,$17,$00,$F8,$00,$17,$40
B061_841D:
    .byte $80,$00
    .addr B061_84FD             ; 841F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$18,$02
    .byte $F8,$F8,$19,$00,$F8,$00,$19,$40
B061_8439:
    .byte $80,$00
    .addr B061_84FD             ; 843B
    .byte $00,$00,$00,$00,$00,$00,$03,$03,$0D,$05,$03,$03,$0D,$05,$18,$01
    .byte $FD,$FD,$1B,$00
B061_8451:
    .byte $80,$00
    .addr B061_84FD             ; 8453
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$18,$05
    .byte $F8,$EC,$1D,$00,$F8,$F4,$1F,$00,$F8,$FC,$21,$00,$F8,$04,$23,$00
    .byte $F8,$0C,$25,$00
B061_8479:
; data region $0C2479-$0C248A (sprite): frame record $8479 (entry 18) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00
    .addr B061_84FD             ; 847B
    .byte $00,$00,$00,$00,$00,$00,$03,$03,$0D,$05,$03,$03,$0D,$05
; data region $0C248B-$0C248B (unused): byte +$12 ($18) of frame record $8479 (entry 18 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18
; data region $0C248C-$0C2490 (sprite): frame record $8479 (entry 18) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$FD,$FD,$27,$00
B061_8491:
; data region $0C2491-$0C24A2 (sprite): frame record $8491 (entry 19) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00
    .addr B061_84FD             ; 8493
    .byte $00,$00,$00,$00,$00,$00,$03,$03,$0D,$05,$03,$03,$0D,$05
; data region $0C24A3-$0C24A3 (unused): byte +$12 ($18) of frame record $8491 (entry 19 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18
; data region $0C24A4-$0C24A8 (sprite): frame record $8491 (entry 19) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$FD,$FD,$27,$40
B061_84A9:
; data region $0C24A9-$0C24BA (sprite): frame record $84A9 (entry 20) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00
    .addr B061_84FD             ; 84AB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C24BB-$0C24BB (unused): byte +$12 ($18) of frame record $84A9 (entry 20 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18
; data region $0C24BC-$0C24C4 (sprite): frame record $84A9 (entry 20) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$29,$00,$F8,$00,$29,$40
B061_84C5:
; data region $0C24C5-$0C24D6 (sprite): frame record $84C5 (entry 21) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00
    .addr B061_84FD             ; 84C7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C24D7-$0C24D7 (unused): byte +$12 ($18) of frame record $84C5 (entry 21 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18
; data region $0C24D8-$0C24E0 (sprite): frame record $84C5 (entry 21) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$2B,$00,$F8,$00,$2B,$40
B061_84E1:
; data region $0C24E1-$0C24F2 (sprite): frame record $84E1 (entry 22) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$00
    .addr B061_84FD             ; 84E3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C24F3-$0C24F3 (unused): byte +$12 ($18) of frame record $84E1 (entry 22 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $18
; data region $0C24F4-$0C24FC (sprite): frame record $84E1 (entry 22) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$2D,$00,$F8,$00,$2F,$00
B061_84FD:
; data region $0C24FD-$0C24FD (unused): byte +0 ($2C) of the palette record $84FD (palette pointer of the 18 frame records $82B5-$84E1): SetObjectPalettes ($F6B0-$F6B4: LDY #$00, INY before the first LDA ($00),Y) starts reading at +1, so +0 is never read
    .byte $2C,$0E,$20,$16,$2C,$0E,$21,$37,$2C,$0E,$2A,$37,$2C,$27,$16,$06
; data region $0C250D-$0C253C (other): $2C fill: bytes +$10..+$3F of the 64-byte palette record $84FD (SetObjectPalettes reads only +1..+$0F; the record is padded to 64 bytes with this value, like the other palette records of this bank)
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
B061_853D:
    .byte $C0,$00
    .addr B061_8725             ; 853F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$19,$02
    .byte $F8,$F8,$01,$00,$F8,$00,$03,$00
B061_8559:
; data region $0C2559-$0C256A (sprite): frame record $8559 (entry 24) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00
    .addr B061_8725             ; 855B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C256B-$0C256B (unused): byte +$12 ($19) of frame record $8559 (entry 24 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $19,$02,$F8,$F8,$05,$00,$F8,$00,$07,$00
B061_8575:
    .byte $C0,$00
    .addr B061_8725             ; 8577
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$19,$02
    .byte $F8,$F8,$07,$40,$F8,$00,$05,$40
B061_8591:
; data region $0C2591-$0C25A2 (sprite): frame record $8591 (entry 26) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00
    .addr B061_8725             ; 8593
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C25A3-$0C25A3 (unused): byte +$12 ($19) of frame record $8591 (entry 26 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $19,$02,$F8,$F8,$03,$40,$F8,$00,$01,$40
B061_85AD:
    .byte $C0,$00
    .addr B061_8725             ; 85AF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$19,$02
    .byte $F8,$F8,$09,$00,$F8,$00,$0B,$00
B061_85C9:
    .byte $C0,$00
    .addr B061_8725             ; 85CB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$19,$02
    .byte $F8,$F8,$0D,$00,$F8,$00,$0F,$00
B061_85E5:
    .byte $C0,$00
    .addr B061_8725             ; 85E7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$19,$02
    .byte $F8,$F8,$11,$00,$F8,$00,$13,$00
B061_8601:
; data region $0C2601-$0C2612 (sprite): frame record $8601 (entry 30) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00
    .addr B061_8725             ; 8603
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$19
; data region $0C2614-$0C261C (sprite): frame record $8601 (entry 30) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$15,$00,$F8,$00,$17,$00
B061_861D:
    .byte $C0,$00
    .addr B061_8725             ; 861F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$19,$02
    .byte $F8,$F8,$19,$00,$F8,$00,$1B,$00
B061_8639:
; data region $0C2639-$0C264A (sprite): frame record $8639 (entry 32) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00
    .addr B061_8725             ; 863B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C264B-$0C264B (unused): byte +$12 ($19) of frame record $8639 (entry 32 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $19,$02,$F8,$F8,$1D,$00,$F8,$00,$1F,$00
B061_8655:
; data region $0C2655-$0C2666 (sprite): frame record $8655 (entry 33) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00
    .addr B061_8725             ; 8657
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$19
; data region $0C2668-$0C2670 (sprite): frame record $8655 (entry 33) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$21,$00,$F8,$00,$23,$00
B061_8671:
; data region $0C2671-$0C2682 (sprite): frame record $8671 (entry 34) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00
    .addr B061_8725             ; 8673
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2683-$0C2683 (unused): byte +$12 ($19) of frame record $8671 (entry 34 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $19
; data region $0C2684-$0C268C (sprite): frame record $8671 (entry 34) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$25,$00,$F8,$00,$27,$00
B061_868D:
    .byte $C0,$00
    .addr B061_8725             ; 868F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$19,$02
    .byte $F8,$F8,$29,$00,$F8,$00,$29,$40
B061_86A9:
; data region $0C26A9-$0C26BA (sprite): frame record $86A9 (entry 36) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00
    .addr B061_8725             ; 86AB
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10
; data region $0C26BB-$0C26BB (unused): byte +$12 ($19) of frame record $86A9 (entry 36 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $19
; data region $0C26BC-$0C26CC (sprite): frame record $86A9 (entry 36) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F0,$2B,$00,$F8,$F8,$2D,$00,$F8,$00,$2D,$00,$F8,$08,$2B
    .byte $40
B061_86CD:
; data region $0C26CD-$0C26DE (sprite): frame record $86CD (entry 37) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00
    .addr B061_8725             ; 86CF
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $0C26DF-$0C26DF (unused): byte +$12 ($19) of frame record $86CD (entry 37 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $19
; data region $0C26E0-$0C26F8 (sprite): frame record $86CD (entry 37) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$F0,$F4,$2F,$00,$F0,$FC,$2F,$00,$F0,$04,$31,$00,$00,$F4,$2F
    .byte $00,$00,$FC,$2F,$00,$00,$04,$31,$00
B061_86F9:
; data region $0C26F9-$0C270A (sprite): frame record $86F9 (entry 38) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00
    .addr B061_8725             ; 86FB
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $0C270B-$0C270B (unused): byte +$12 ($19) of frame record $86F9 (entry 38 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $19
; data region $0C270C-$0C2724 (sprite): frame record $86F9 (entry 38) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$F0,$F4,$31,$40,$F0,$FC,$2F,$40,$F0,$04,$2F,$40,$00,$F4,$31
    .byte $40,$00,$FC,$2F,$40,$00,$04,$2F,$40
B061_8725:
; data region $0C2725-$0C2725 (unused): byte +0 ($2C) of the palette record $8725 (palette pointer of the 16 frame records $853D-$86F9): SetObjectPalettes ($F6B0-$F6B4: LDY #$00, INY before the first LDA ($00),Y) starts reading at +1, so +0 is never read
    .byte $2C,$0E,$20,$16,$2C,$0E,$21,$37,$2C,$0E,$2A,$37,$2C,$27,$16,$06
; data region $0C2735-$0C2764 (other): $2C fill: bytes +$10..+$3F of the 64-byte palette record $8725 (SetObjectPalettes reads only +1..+$0F; the record is padded to 64 bytes with this value, like the other palette records of this bank)
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
B061_8765:
    .byte $00,$01
    .addr B061_8929             ; 8767
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$1E,$02
    .byte $F8,$F8,$01,$00,$F8,$00,$01,$C0
B061_8781:
    .byte $00,$01
    .addr B061_8929             ; 8783
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$1E,$01
    .byte $F8,$FC,$03,$00
B061_8799:
; data region $0C2799-$0C27AA (sprite): frame record $8799 (entry 41) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$01
    .addr B061_8929             ; 879B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C27AB-$0C27AB (unused): byte +$12 ($1E) of frame record $8799 (entry 41 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1E,$02,$F8,$F8,$05,$00,$F8,$00,$07,$00
B061_87B5:
; data region $0C27B5-$0C27C6 (sprite): frame record $87B5 (entry 42) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$01
    .addr B061_8929             ; 87B7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C27C7-$0C27C7 (unused): byte +$12 ($1E) of frame record $87B5 (entry 42 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1E,$02,$F8,$F8,$09,$00,$F8,$00,$0B,$00
B061_87D1:
    .byte $00,$01
    .addr B061_8929             ; 87D3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$1E,$02
    .byte $F8,$F8,$0D,$00,$F8,$00,$0F,$00
B061_87ED:
; data region $0C27ED-$0C27FE (sprite): frame record $87ED (entry 44) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$01
    .addr B061_8929             ; 87EF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C27FF-$0C27FF (unused): byte +$12 ($1E) of frame record $87ED (entry 44 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1E,$02,$F8,$F8,$11,$00,$F8,$00,$13,$00
B061_8809:
; data region $0C2809-$0C281A (sprite): frame record $8809 (entry 45) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$01
    .addr B061_8929             ; 880B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$1E,$02
    .byte $F8,$F8,$15,$00,$F8,$00,$17,$00
B061_8825:
    .byte $00,$01
    .addr B061_8929             ; 8827
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$1E,$02
    .byte $F8,$F8,$19,$00,$F8,$00,$1B,$00
B061_8841:
; data region $0C2841-$0C2852 (sprite): frame record $8841 (entry 47) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$01
    .addr B061_8929             ; 8843
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2853-$0C2853 (unused): byte +$12 ($1E) of frame record $8841 (entry 47 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1E,$02,$F8,$F8,$1D,$00,$F8,$00,$1F,$00
B061_885D:
; data region $0C285D-$0C286E (sprite): frame record $885D (entry 48) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$01
    .addr B061_8929             ; 885F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C286F-$0C286F (unused): byte +$12 ($1E) of frame record $885D (entry 48 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1E,$02,$F8,$F8,$21,$00,$F8,$00,$23,$00
B061_8879:
; data region $0C2879-$0C288A (sprite): frame record $8879 (entry 49) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$01
    .addr B061_8929             ; 887B
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C,$1E
; data region $0C288C-$0C28A4 (sprite): frame record $8879 (entry 49) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$F0,$F4,$25,$00,$F0,$FC,$27,$00,$F0,$04,$29,$00,$00,$F4,$2B
    .byte $00,$00,$FC,$2D,$00,$00,$04,$2F,$00
B061_88A5:
; data region $0C28A5-$0C28B6 (sprite): frame record $88A5 (entry 50) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$01
    .addr B061_8929             ; 88A7
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $0C28B7-$0C28B7 (unused): byte +$12 ($1E) of frame record $88A5 (entry 50 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1E
; data region $0C28B8-$0C28D0 (sprite): frame record $88A5 (entry 50) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$F0,$F4,$31,$00,$F0,$FC,$33,$00,$F0,$04,$35,$00,$00,$F4,$2B
    .byte $00,$00,$FC,$2D,$00,$00,$04,$2F,$00
B061_88D1:
; data region $0C28D1-$0C28E2 (sprite): frame record $88D1 (entry 51) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$01
    .addr B061_8929             ; 88D3
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $0C28E3-$0C28E3 (unused): byte +$12 ($1E) of frame record $88D1 (entry 51 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1E
; data region $0C28E4-$0C28FC (sprite): frame record $88D1 (entry 51) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$F0,$F4,$31,$00,$F0,$FC,$33,$00,$F0,$04,$35,$00,$00,$F4,$37
    .byte $00,$00,$FC,$39,$00,$00,$04,$3B,$00
B061_88FD:
; data region $0C28FD-$0C290E (sprite): frame record $88FD (entry 52) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$01
    .addr B061_8929             ; 88FF
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$10,$0C,$10,$0C,$10,$0C
; data region $0C290F-$0C290F (unused): byte +$12 ($1E) of frame record $88FD (entry 52 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1E
; data region $0C2910-$0C2928 (sprite): frame record $88FD (entry 52) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$F0,$F4,$25,$00,$F0,$FC,$27,$00,$F0,$04,$29,$00,$00,$F4,$37
    .byte $00,$00,$FC,$39,$00,$00,$04,$3B,$00
B061_8929:
; data region $0C2929-$0C2929 (unused): byte +0 ($2C) of the palette record $8929 (palette pointer of the 14 frame records $8765-$88FD): SetObjectPalettes ($F6B0-$F6B4: LDY #$00, INY before the first LDA ($00),Y) starts reading at +1, so +0 is never read
    .byte $2C,$0E,$20,$16,$2C,$0E,$21,$37,$2C,$0E,$2A,$37,$2C,$27,$16,$06
; data region $0C2939-$0C2968 (other): $2C fill: bytes +$10..+$3F of the 64-byte palette record $8929 (SetObjectPalettes reads only +1..+$0F; the record is padded to 64 bytes with this value, like the other palette records of this bank)
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
B061_8969:
; data region $0C2969-$0C297A (sprite): frame record $8969 (entry 53) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01
    .addr B061_8AA1             ; 896B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0D
; data region $0C297C-$0C2980 (sprite): frame record $8969 (entry 53) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8981:
; data region $0C2981-$0C2992 (sprite): frame record $8981 (entry 54) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01
    .addr B061_8AA1             ; 8983
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2993-$0C2993 (unused): byte +$12 ($0D) of frame record $8981 (entry 54 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0D
; data region $0C2994-$0C2998 (sprite): frame record $8981 (entry 54) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8999:
; data region $0C2999-$0C29AA (sprite): frame record $8999 (entry 55) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01
    .addr B061_8AA1             ; 899B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0D
; data region $0C29AC-$0C29B4 (sprite): frame record $8999 (entry 55) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$03,$00,$F8,$00,$05,$00
B061_89B5:
; data region $0C29B5-$0C29C6 (sprite): frame record $89B5 (entry 56) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01
    .addr B061_8AA1             ; 89B7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C29C7-$0C29C7 (unused): byte +$12 ($0D) of frame record $89B5 (entry 56 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0D
; data region $0C29C8-$0C29D0 (sprite): frame record $89B5 (entry 56) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$07,$00,$F8,$00,$09,$00
B061_89D1:
; data region $0C29D1-$0C29E2 (sprite): frame record $89D1 (entry 57) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01
    .addr B061_8AA1             ; 89D3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0D
; data region $0C29E4-$0C29E8 (sprite): frame record $89D1 (entry 57) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_89E9:
; data region $0C29E9-$0C29FA (sprite): frame record $89E9 (entry 58) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01
    .addr B061_8AA1             ; 89EB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C29FB-$0C29FB (unused): byte +$12 ($0D) of frame record $89E9 (entry 58 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0D
; data region $0C29FC-$0C2A00 (sprite): frame record $89E9 (entry 58) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8A01:
; data region $0C2A01-$0C2A12 (sprite): frame record $8A01 (entry 59) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01
    .addr B061_8AA1             ; 8A03
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0D
; data region $0C2A14-$0C2A1C (sprite): frame record $8A01 (entry 59) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0B,$00,$F8,$00,$0D,$00
B061_8A1D:
; data region $0C2A1D-$0C2A2E (sprite): frame record $8A1D (entry 60) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01
    .addr B061_8AA1             ; 8A1F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2A2F-$0C2A2F (unused): byte +$12 ($0D) of frame record $8A1D (entry 60 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0D
; data region $0C2A30-$0C2A38 (sprite): frame record $8A1D (entry 60) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0F,$00,$F8,$00,$11,$00
B061_8A39:
; data region $0C2A39-$0C2A4A (sprite): frame record $8A39 (entry 61) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01
    .addr B061_8AA1             ; 8A3B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0D
; data region $0C2A4C-$0C2A50 (sprite): frame record $8A39 (entry 61) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8A51:
; data region $0C2A51-$0C2A62 (sprite): frame record $8A51 (entry 62) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01
    .addr B061_8AA1             ; 8A53
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2A63-$0C2A63 (unused): byte +$12 ($0D) of frame record $8A51 (entry 62 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0D
; data region $0C2A64-$0C2A68 (sprite): frame record $8A51 (entry 62) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8A69:
; data region $0C2A69-$0C2A7A (sprite): frame record $8A69 (entry 63) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01
    .addr B061_8AA1             ; 8A6B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0D
; data region $0C2A7C-$0C2A84 (sprite): frame record $8A69 (entry 63) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$13,$00,$F8,$00,$15,$00
B061_8A85:
; data region $0C2A85-$0C2A96 (sprite): frame record $8A85 (entry 64) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$01
    .addr B061_8AA1             ; 8A87
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2A97-$0C2A97 (unused): byte +$12 ($0D) of frame record $8A85 (entry 64 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0D
; data region $0C2A98-$0C2AA0 (sprite): frame record $8A85 (entry 64) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$17,$00,$F8,$00,$19,$00
B061_8AA1:
; data region $0C2AA1-$0C2AA1 (unused): byte +0 ($2C) of the palette record $8AA1 (palette pointer of the 12 frame records $8969-$8A85): SetObjectPalettes ($F6B0-$F6B4: LDY #$00, INY before the first LDA ($00),Y) starts reading at +1, so +0 is never read
    .byte $2C
; data region $0C2AA2-$0C2AAE (palette): sprite palette at $8AA1 (bytes +1..+$0D) from frame record $8969, read by SetObjectPalettes
    .byte $0E,$20,$16,$2C,$0E,$21,$37,$2C,$0E,$2A,$37,$2C,$27,$16,$06
; data region $0C2AB1-$0C2AE0 (other): $2C fill: bytes +$10..+$3F of the 64-byte palette record $8AA1 (SetObjectPalettes reads only +1..+$0F; the record is padded to 64 bytes with this value, like the other palette records of this bank)
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
B061_8AE1:
; data region $0C2AE1-$0C2AF2 (sprite): frame record $8AE1 (entry 65) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$01
    .addr B061_8C19             ; 8AE3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0D
; data region $0C2AF4-$0C2AF8 (sprite): frame record $8AE1 (entry 65) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8AF9:
; data region $0C2AF9-$0C2B0A (sprite): frame record $8AF9 (entry 66) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$01
    .addr B061_8C19             ; 8AFB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2B0B-$0C2B0B (unused): byte +$12 ($0D) of frame record $8AF9 (entry 66 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0D
; data region $0C2B0C-$0C2B10 (sprite): frame record $8AF9 (entry 66) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8B11:
; data region $0C2B11-$0C2B22 (sprite): frame record $8B11 (entry 67) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$01
    .addr B061_8C19             ; 8B13
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0D
; data region $0C2B24-$0C2B2C (sprite): frame record $8B11 (entry 67) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$03,$00,$F8,$00,$05,$00
B061_8B2D:
; data region $0C2B2D-$0C2B3E (sprite): frame record $8B2D (entry 68) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$01
    .addr B061_8C19             ; 8B2F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2B3F-$0C2B3F (unused): byte +$12 ($0D) of frame record $8B2D (entry 68 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0D
; data region $0C2B40-$0C2B48 (sprite): frame record $8B2D (entry 68) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$07,$00,$F8,$00,$09,$00
B061_8B49:
; data region $0C2B49-$0C2B5A (sprite): frame record $8B49 (entry 69) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$01
    .addr B061_8C19             ; 8B4B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0D
; data region $0C2B5C-$0C2B60 (sprite): frame record $8B49 (entry 69) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8B61:
; data region $0C2B61-$0C2B72 (sprite): frame record $8B61 (entry 70) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$01
    .addr B061_8C19             ; 8B63
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2B73-$0C2B73 (unused): byte +$12 ($0D) of frame record $8B61 (entry 70 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0D
; data region $0C2B74-$0C2B78 (sprite): frame record $8B61 (entry 70) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8B79:
; data region $0C2B79-$0C2B8A (sprite): frame record $8B79 (entry 71) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$01
    .addr B061_8C19             ; 8B7B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0D
; data region $0C2B8C-$0C2B94 (sprite): frame record $8B79 (entry 71) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0B,$00,$F8,$00,$0D,$00
B061_8B95:
; data region $0C2B95-$0C2BA6 (sprite): frame record $8B95 (entry 72) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$01
    .addr B061_8C19             ; 8B97
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2BA7-$0C2BA7 (unused): byte +$12 ($0D) of frame record $8B95 (entry 72 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0D
; data region $0C2BA8-$0C2BB0 (sprite): frame record $8B95 (entry 72) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0F,$00,$F8,$00,$11,$00
B061_8BB1:
; data region $0C2BB1-$0C2BC2 (sprite): frame record $8BB1 (entry 73) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$01
    .addr B061_8C19             ; 8BB3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0D
; data region $0C2BC4-$0C2BC8 (sprite): frame record $8BB1 (entry 73) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8BC9:
; data region $0C2BC9-$0C2BDA (sprite): frame record $8BC9 (entry 74) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$01
    .addr B061_8C19             ; 8BCB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2BDB-$0C2BDB (unused): byte +$12 ($0D) of frame record $8BC9 (entry 74 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0D
; data region $0C2BDC-$0C2BE0 (sprite): frame record $8BC9 (entry 74) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8BE1:
; data region $0C2BE1-$0C2BF2 (sprite): frame record $8BE1 (entry 75) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$01
    .addr B061_8C19             ; 8BE3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0D
; data region $0C2BF4-$0C2BFC (sprite): frame record $8BE1 (entry 75) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$13,$00,$F8,$00,$15,$00
B061_8BFD:
; data region $0C2BFD-$0C2C0E (sprite): frame record $8BFD (entry 76) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$01
    .addr B061_8C19             ; 8BFF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2C0F-$0C2C0F (unused): byte +$12 ($0D) of frame record $8BFD (entry 76 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0D
; data region $0C2C10-$0C2C18 (sprite): frame record $8BFD (entry 76) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$17,$00,$F8,$00,$19,$00
B061_8C19:
; data region $0C2C19-$0C2C19 (unused): byte +0 ($2C) of the palette record $8C19 (palette pointer of the 12 frame records $8AE1-$8BFD): SetObjectPalettes ($F6B0-$F6B4: LDY #$00, INY before the first LDA ($00),Y) starts reading at +1, so +0 is never read
    .byte $2C
; data region $0C2C1A-$0C2C26 (palette): sprite palette at $8C19 (bytes +1..+$0D) from frame record $8AE1, read by SetObjectPalettes
    .byte $0E,$20,$16,$2C,$0E,$21,$37,$2C,$0E,$2A,$37,$2C,$27,$16,$06
; data region $0C2C29-$0C2C58 (other): $2C fill: bytes +$10..+$3F of the 64-byte palette record $8C19 (SetObjectPalettes reads only +1..+$0F; the record is padded to 64 bytes with this value, like the other palette records of this bank)
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
B061_8C59:
; data region $0C2C59-$0C2C6A (sprite): frame record $8C59 (entry 77) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$01
    .addr B061_8D91             ; 8C5B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0B
; data region $0C2C6C-$0C2C70 (sprite): frame record $8C59 (entry 77) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8C71:
; data region $0C2C71-$0C2C82 (sprite): frame record $8C71 (entry 78) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$01
    .addr B061_8D91             ; 8C73
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2C83-$0C2C83 (unused): byte +$12 ($0B) of frame record $8C71 (entry 78 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0B
; data region $0C2C84-$0C2C88 (sprite): frame record $8C71 (entry 78) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8C89:
; data region $0C2C89-$0C2C9A (sprite): frame record $8C89 (entry 79) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$01
    .addr B061_8D91             ; 8C8B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0B
; data region $0C2C9C-$0C2CA4 (sprite): frame record $8C89 (entry 79) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$03,$00,$F8,$00,$05,$00
B061_8CA5:
; data region $0C2CA5-$0C2CB6 (sprite): frame record $8CA5 (entry 80) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$01
    .addr B061_8D91             ; 8CA7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2CB7-$0C2CB7 (unused): byte +$12 ($0B) of frame record $8CA5 (entry 80 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0B
; data region $0C2CB8-$0C2CC0 (sprite): frame record $8CA5 (entry 80) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$07,$00,$F8,$00,$09,$00
B061_8CC1:
; data region $0C2CC1-$0C2CD2 (sprite): frame record $8CC1 (entry 81) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$01
    .addr B061_8D91             ; 8CC3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0B
; data region $0C2CD4-$0C2CD8 (sprite): frame record $8CC1 (entry 81) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8CD9:
; data region $0C2CD9-$0C2CEA (sprite): frame record $8CD9 (entry 82) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$01
    .addr B061_8D91             ; 8CDB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2CEB-$0C2CEB (unused): byte +$12 ($0B) of frame record $8CD9 (entry 82 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0B
; data region $0C2CEC-$0C2CF0 (sprite): frame record $8CD9 (entry 82) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8CF1:
; data region $0C2CF1-$0C2D02 (sprite): frame record $8CF1 (entry 83) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$01
    .addr B061_8D91             ; 8CF3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0B
; data region $0C2D04-$0C2D0C (sprite): frame record $8CF1 (entry 83) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0B,$00,$F8,$00,$0B,$40
B061_8D0D:
; data region $0C2D0D-$0C2D1E (sprite): frame record $8D0D (entry 84) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$01
    .addr B061_8D91             ; 8D0F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2D1F-$0C2D1F (unused): byte +$12 ($0B) of frame record $8D0D (entry 84 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0B
; data region $0C2D20-$0C2D28 (sprite): frame record $8D0D (entry 84) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0D,$00,$F8,$00,$0F,$00
B061_8D29:
; data region $0C2D29-$0C2D3A (sprite): frame record $8D29 (entry 85) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$01
    .addr B061_8D91             ; 8D2B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0B
; data region $0C2D3C-$0C2D40 (sprite): frame record $8D29 (entry 85) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8D41:
; data region $0C2D41-$0C2D52 (sprite): frame record $8D41 (entry 86) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$01
    .addr B061_8D91             ; 8D43
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2D53-$0C2D53 (unused): byte +$12 ($0B) of frame record $8D41 (entry 86 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0B
; data region $0C2D54-$0C2D58 (sprite): frame record $8D41 (entry 86) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8D59:
; data region $0C2D59-$0C2D6A (sprite): frame record $8D59 (entry 87) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$01
    .addr B061_8D91             ; 8D5B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0B
; data region $0C2D6C-$0C2D74 (sprite): frame record $8D59 (entry 87) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$11,$00,$F8,$00,$13,$00
B061_8D75:
; data region $0C2D75-$0C2D86 (sprite): frame record $8D75 (entry 88) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$01
    .addr B061_8D91             ; 8D77
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2D87-$0C2D87 (unused): byte +$12 ($0B) of frame record $8D75 (entry 88 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0B
; data region $0C2D88-$0C2D90 (sprite): frame record $8D75 (entry 88) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F8,$F8,$15,$00,$F8,$00,$15,$40
B061_8D91:
; data region $0C2D91-$0C2D91 (unused): byte +0 ($2C) of the palette record $8D91 (palette pointer of the 12 frame records $8C59-$8D75): SetObjectPalettes ($F6B0-$F6B4: LDY #$00, INY before the first LDA ($00),Y) starts reading at +1, so +0 is never read
    .byte $2C
; data region $0C2D92-$0C2D9E (palette): sprite palette at $8D91 (bytes +1..+$0D) from frame record $8C59, read by SetObjectPalettes
    .byte $0E,$20,$16,$2C,$0E,$21,$37,$2C,$0E,$2A,$37,$2C,$27,$16,$06
; data region $0C2DA1-$0C2DD0 (other): $2C fill: bytes +$10..+$3F of the 64-byte palette record $8D91 (SetObjectPalettes reads only +1..+$0F; the record is padded to 64 bytes with this value, like the other palette records of this bank)
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
B061_8DD1:
    .byte $00,$02
    .addr B061_8F09             ; 8DD3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$01
    .byte $F8,$00,$01,$00
B061_8DE9:
; data region $0C2DE9-$0C2DFA (sprite): frame record $8DE9 (entry 90) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$02
    .addr B061_8F09             ; 8DEB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2DFB-$0C2DFB (unused): byte +$12 ($0C) of frame record $8DE9 (entry 90 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0C
; data region $0C2DFC-$0C2E00 (sprite): frame record $8DE9 (entry 90) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8E01:
    .byte $00,$02
    .addr B061_8F09             ; 8E03
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$02
    .byte $F8,$F8,$03,$00,$F8,$00,$05,$00
B061_8E1D:
; data region $0C2E1D-$0C2E2E (sprite): frame record $8E1D (entry 92) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$02
    .addr B061_8F09             ; 8E1F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2E2F-$0C2E2F (unused): byte +$12 ($0C) of frame record $8E1D (entry 92 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0C,$02,$F8,$F8,$07,$00,$F8,$00,$07,$40
B061_8E39:
    .byte $00,$02
    .addr B061_8F09             ; 8E3B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$01
    .byte $F8,$00,$01,$00
B061_8E51:
; data region $0C2E51-$0C2E62 (sprite): frame record $8E51 (entry 94) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$02
    .addr B061_8F09             ; 8E53
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2E63-$0C2E63 (unused): byte +$12 ($0C) of frame record $8E51 (entry 94 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0C
; data region $0C2E64-$0C2E68 (sprite): frame record $8E51 (entry 94) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8E69:
    .byte $00,$02
    .addr B061_8F09             ; 8E6B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$02
    .byte $F8,$F8,$09,$00,$F8,$00,$0B,$00
B061_8E85:
; data region $0C2E85-$0C2E96 (sprite): frame record $8E85 (entry 96) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$02
    .addr B061_8F09             ; 8E87
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2E97-$0C2E97 (unused): byte +$12 ($0C) of frame record $8E85 (entry 96 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0C,$02,$F8,$F8,$0D,$00,$F8,$00,$0F,$00
B061_8EA1:
    .byte $00,$02
    .addr B061_8F09             ; 8EA3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$01
    .byte $F8,$00,$01,$00
B061_8EB9:
; data region $0C2EB9-$0C2ECA (sprite): frame record $8EB9 (entry 98) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$02
    .addr B061_8F09             ; 8EBB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2ECB-$0C2ECB (unused): byte +$12 ($0C) of frame record $8EB9 (entry 98 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0C
; data region $0C2ECC-$0C2ED0 (sprite): frame record $8EB9 (entry 98) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$00,$01,$00
B061_8ED1:
    .byte $00,$02
    .addr B061_8F09             ; 8ED3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$02
    .byte $F8,$F8,$11,$00,$F8,$00,$13,$00
B061_8EED:
; data region $0C2EED-$0C2EFE (sprite): frame record $8EED (entry 100) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$02
    .addr B061_8F09             ; 8EEF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $0C2EFF-$0C2EFF (unused): byte +$12 ($0C) of frame record $8EED (entry 100 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0C,$02,$F8,$F8,$15,$00,$F8,$00,$17,$00
B061_8F09:
    .byte $2C,$0E,$20,$16,$2C,$0E,$21,$37,$2C,$0E,$2A,$37,$2C,$27,$16,$06
; data region $0C2F19-$0C2F48 (other): $2C fill: bytes +$10..+$3F of the 64-byte palette record $8F09 (SetObjectPalettes reads only +1..+$0F; the record is padded to 64 bytes with this value, like the other palette records of this bank)
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
B061_8F49:
; data region $0C2F49-$0C2F5A (sprite): frame record $8F49 (entry 101) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$02
    .addr B061_91BD             ; 8F4B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$0A
; data region $0C2F5C-$0C2F60 (sprite): frame record $8F49 (entry 101) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$01,$00
B061_8F61:
; data region $0C2F61-$0C2F72 (sprite): frame record $8F61 (entry 102) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$02
    .addr B061_91BD             ; 8F63
    .byte $00,$00,$00,$00,$00,$00,$07,$07,$09,$09,$07,$07,$09,$09,$0A
; data region $0C2F74-$0C2F7C (sprite): frame record $8F61 (entry 102) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F9,$F9,$03,$00,$F9,$01,$03,$40
B061_8F7D:
; data region $0C2F7D-$0C2F8E (sprite): frame record $8F7D (entry 103) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$02
    .addr B061_91BD             ; 8F7F
    .byte $00,$00,$00,$00,$00,$00,$07,$07,$09,$09,$07,$07,$09,$09
; data region $0C2F8F-$0C2F8F (unused): byte +$12 ($0A) of frame record $8F7D (entry 103 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0A
; data region $0C2F90-$0C2F98 (sprite): frame record $8F7D (entry 103) +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord
    .byte $02,$F9,$F9,$05,$00,$F9,$01,$05,$40
B061_8F99:
; data region $0C2F99-$0C2FAA (sprite): frame record $8F99 (entry 104) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$02
    .addr B061_91BD             ; 8F9B
    .byte $00,$00,$00,$00,$00,$00,$0B,$0B,$15,$0D,$0B,$0B,$15,$0D
; data region $0C2FAB-$0C2FAB (unused): byte +$12 ($0A) of frame record $8F99 (entry 104 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0A
; data region $0C2FAC-$0C2FC4 (sprite): frame record $8F99 (entry 104) +$13 count 6 and 6 sprite entries, read by DrawSpriteRecord
    .byte $06,$F5,$F5,$07,$00,$F5,$FD,$09,$00,$F5,$05,$0B,$00,$05,$F5,$0D
    .byte $00,$05,$FD,$0F,$00,$05,$05,$11,$00
B061_8FC5:
; data region $0C2FC5-$0C2FD6 (sprite): frame record $8FC5 (entry 105) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$02
    .addr B061_91BD             ; 8FC7
    .byte $00,$00,$00,$00,$00,$00,$1B,$1B,$25,$1D,$1B,$1B,$25,$1D
; data region $0C2FD7-$0C2FD7 (unused): byte +$12 ($0A) of frame record $8FC5 (entry 105 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0A
; data region $0C2FD8-$0C2FE8 (sprite): frame record $8FC5 (entry 105) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F5,$F5,$13,$00,$F5,$FD,$13,$80,$F5,$05,$13,$00,$05,$FD,$13
    .byte $80
B061_8FE9:
; data region $0C2FE9-$0C2FFA (sprite): frame record $8FE9 (entry 106) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$02
    .addr B061_91BD             ; 8FEB
    .byte $00,$00,$00,$00,$00,$00,$1B,$1B,$25,$1D,$1B,$1B,$25,$1D
; data region $0C2FFB-$0C2FFB (unused): byte +$12 ($0A) of frame record $8FE9 (entry 106 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0A
; data region $0C2FFC-$0C300C (sprite): frame record $8FE9 (entry 106) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F5,$F5,$13,$80,$F5,$05,$13,$80,$05,$F5,$13,$80,$05,$05,$13
    .byte $80
B061_900D:
; data region $0C300D-$0C301E (sprite): frame record $900D (entry 107) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$02
    .addr B061_91BD             ; 900F
    .byte $00,$00,$00,$00,$00,$00,$1B,$1B,$25,$1D,$1B,$1B,$25,$1D,$0A
; data region $0C3020-$0C3050 (sprite): frame record $900D (entry 107) +$13 count 12 and 12 sprite entries, read by DrawSpriteRecord
    .byte $0C,$E5,$ED,$13,$00,$E5,$FD,$13,$00,$E5,$0D,$13,$00,$F5,$ED,$13
    .byte $00,$F5,$F5,$13,$80,$F5,$05,$13,$80,$F5,$0D,$13,$00,$05,$ED,$13
    .byte $00,$05,$F5,$13,$80,$05,$FD,$13,$00,$05,$05,$13,$80,$05,$0D,$13
    .byte $00
B061_9051:
; data region $0C3051-$0C3062 (sprite): frame record $9051 (entry 108) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$02
    .addr B061_91BD             ; 9053
    .byte $00,$00,$00,$00,$00,$00,$1B,$1B,$25,$1D,$1B,$1B,$25,$1D
; data region $0C3063-$0C3063 (unused): byte +$12 ($0A) of frame record $9051 (entry 108 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0A
; data region $0C3064-$0C30A4 (sprite): frame record $9051 (entry 108) +$13 count 16 and 16 sprite entries, read by DrawSpriteRecord
    .byte $10,$E5,$ED,$13,$00,$E5,$F5,$13,$80,$E5,$FD,$13,$00,$E5,$05,$13
    .byte $80,$E5,$0D,$13,$00,$F5,$E5,$13,$80,$F5,$ED,$13,$00,$F5,$0D,$13
    .byte $00,$F5,$15,$13,$80,$05,$E5,$13,$80,$05,$ED,$13,$00,$05,$FD,$13
    .byte $00,$05,$0D,$13,$00,$05,$15,$13,$80,$15,$F5,$13,$80,$15,$05,$13
    .byte $80
B061_90A5:
; data region $0C30A5-$0C30B6 (sprite): frame record $90A5 (entry 109) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$02
    .addr B061_91BD             ; 90A7
    .byte $00,$00,$00,$00,$00,$00,$23,$23,$2D,$25,$23,$23,$2D,$25
; data region $0C30B7-$0C30B7 (unused): byte +$12 ($0A) of frame record $90A5 (entry 109 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0A
; data region $0C30B8-$0C3128 (sprite): frame record $90A5 (entry 109) +$13 count 28 and 28 sprite entries, read by DrawSpriteRecord
    .byte $1C,$DD,$E5,$13,$00,$DD,$ED,$13,$80,$DD,$F5,$13,$00,$DD,$FD,$13
    .byte $80,$DD,$05,$13,$00,$DD,$0D,$13,$80,$DD,$15,$13,$00,$ED,$DD,$13
    .byte $80,$ED,$E5,$13,$00,$ED,$ED,$13,$80,$ED,$0D,$13,$80,$ED,$15,$13
    .byte $00,$ED,$1D,$13,$80,$FD,$DD,$13,$80,$FD,$E5,$13,$00,$FD,$15,$13
    .byte $00,$FD,$1D,$13,$80,$0D,$DD,$13,$80,$0D,$E5,$13,$00,$0D,$ED,$13
    .byte $80,$0D,$F5,$13,$00,$0D,$05,$13,$00,$0D,$0D,$13,$80,$0D,$15,$13
    .byte $00,$0D,$1D,$13,$80,$1D,$ED,$13,$80,$1D,$FD,$13,$80,$1D,$0D,$13
    .byte $80
B061_9129:
; data region $0C3129-$0C313A (sprite): frame record $9129 (entry 110) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $40,$02
    .addr B061_91BD             ; 912B
    .byte $00,$00,$00,$00,$00,$00,$2B,$2B,$35,$2D,$2B,$2B,$35,$2D
; data region $0C313B-$0C313B (unused): byte +$12 ($0A) of frame record $9129 (entry 110 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $0A
; data region $0C313C-$0C31BC (sprite): frame record $9129 (entry 110) +$13 count 32 and 32 sprite entries, read by DrawSpriteRecord
    .byte $20,$D5,$DD,$13,$00,$D5,$E5,$13,$80,$D5,$ED,$13,$00,$D5,$F5,$13
    .byte $80,$D5,$05,$13,$80,$D5,$0D,$13,$00,$D5,$15,$13,$80,$D5,$1D,$13
    .byte $00,$E5,$D5,$13,$80,$E5,$DD,$13,$00,$E5,$E5,$13,$80,$E5,$15,$13
    .byte $80,$E5,$1D,$13,$00,$E5,$25,$13,$80,$F5,$D5,$13,$80,$F5,$25,$13
    .byte $80,$05,$D5,$13,$80,$05,$DD,$13,$00,$05,$1D,$13,$00,$05,$25,$13
    .byte $80,$15,$D5,$13,$80,$15,$DD,$13,$00,$15,$E5,$13,$80,$15,$ED,$13
    .byte $00,$15,$0D,$13,$00,$15,$15,$13,$80,$15,$1D,$13,$00,$15,$25,$13
    .byte $80,$25,$E5,$13,$80,$25,$F5,$13,$80,$25,$05,$13,$80,$25,$15,$13
    .byte $80
B061_91BD:
; data region $0C31BD-$0C31BD (unused): byte +0 ($2C) of the palette record $91BD (palette pointer of the 10 frame records $8F49-$9129): SetObjectPalettes ($F6B0-$F6B4: LDY #$00, INY before the first LDA ($00),Y) starts reading at +1, so +0 is never read
    .byte $2C
; data region $0C31BE-$0C31CA (palette): sprite palette at $91BD (bytes +1..+$0D) from frame record $8F49, read by SetObjectPalettes
    .byte $0E,$20,$16,$2C,$0E,$21,$37,$2C,$0E,$2A,$37,$2C,$27,$16,$06
; data region $0C31CD-$0C31FC (other): $2C fill: bytes +$10..+$3F of the 64-byte palette record $91BD (SetObjectPalettes reads only +1..+$0F; the record is padded to 64 bytes with this value, like the other palette records of this bank)
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
B061_91FD:
; data region $0C31FD-$0C320E (sprite): frame record $91FD (entry 111) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 91FF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$1D
; data region $0C3210-$0C3214 (sprite): frame record $91FD (entry 111) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$01,$00
B061_9215:
; data region $0C3215-$0C3226 (sprite): frame record $9215 (entry 112) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 9217
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$1D
; data region $0C3228-$0C322C (sprite): frame record $9215 (entry 112) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$03,$00
B061_922D:
; data region $0C322D-$0C323E (sprite): frame record $922D (entry 113) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 922F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C323F-$0C323F (unused): byte +$12 ($1D) of frame record $922D (entry 113 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C3240-$0C3244 (sprite): frame record $922D (entry 113) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$05,$00
B061_9245:
; data region $0C3245-$0C3256 (sprite): frame record $9245 (entry 114) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 9247
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C3257-$0C3257 (unused): byte +$12 ($1D) of frame record $9245 (entry 114 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C3258-$0C325C (sprite): frame record $9245 (entry 114) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$07,$00
B061_925D:
; data region $0C325D-$0C326E (sprite): frame record $925D (entry 115) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 925F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C326F-$0C326F (unused): byte +$12 ($1D) of frame record $925D (entry 115 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C3270-$0C3274 (sprite): frame record $925D (entry 115) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$09,$00
B061_9275:
; data region $0C3275-$0C3286 (sprite): frame record $9275 (entry 116) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 9277
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C3287-$0C3287 (unused): byte +$12 ($1D) of frame record $9275 (entry 116 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C3288-$0C328C (sprite): frame record $9275 (entry 116) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$0B,$00
B061_928D:
; data region $0C328D-$0C329E (sprite): frame record $928D (entry 117) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 928F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C329F-$0C329F (unused): byte +$12 ($1D) of frame record $928D (entry 117 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C32A0-$0C32A4 (sprite): frame record $928D (entry 117) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$0D,$00
B061_92A5:
; data region $0C32A5-$0C32B6 (sprite): frame record $92A5 (entry 118) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 92A7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C32B7-$0C32B7 (unused): byte +$12 ($1D) of frame record $92A5 (entry 118 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C32B8-$0C32BC (sprite): frame record $92A5 (entry 118) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$0F,$00
B061_92BD:
; data region $0C32BD-$0C32CE (sprite): frame record $92BD (entry 119) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 92BF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C32CF-$0C32CF (unused): byte +$12 ($1D) of frame record $92BD (entry 119 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C32D0-$0C32D4 (sprite): frame record $92BD (entry 119) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$11,$00
B061_92D5:
; data region $0C32D5-$0C32E6 (sprite): frame record $92D5 (entry 120) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 92D7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C32E7-$0C32E7 (unused): byte +$12 ($1D) of frame record $92D5 (entry 120 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C32E8-$0C32EC (sprite): frame record $92D5 (entry 120) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$13,$00
B061_92ED:
; data region $0C32ED-$0C32FE (sprite): frame record $92ED (entry 121) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 92EF
    .byte $00,$00,$00,$00,$00,$00,$18,$14,$18,$14,$18,$14,$18,$14,$1D
; data region $0C3300-$0C3338 (sprite): frame record $92ED (entry 121) +$13 count 14 and 14 sprite entries, read by DrawSpriteRecord
    .byte $0E,$E8,$EC,$15,$00,$E8,$F4,$17,$00,$E8,$FC,$19,$00,$E8,$04,$1B
    .byte $00,$E8,$0C,$1D,$00,$F8,$EC,$1F,$00,$F8,$F4,$21,$00,$F8,$FC,$23
    .byte $00,$F8,$04,$17,$00,$F8,$0C,$1B,$00,$08,$F4,$25,$00,$08,$FC,$27
    .byte $00,$08,$04,$29,$00,$08,$0C,$29,$00
B061_9339:
; data region $0C3339-$0C334A (sprite): frame record $9339 (entry 122) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 933B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$1D
; data region $0C334C-$0C3350 (sprite): frame record $9339 (entry 122) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$29,$00
B061_9351:
; data region $0C3351-$0C3362 (sprite): frame record $9351 (entry 123) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 9353
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C3363-$0C3363 (unused): byte +$12 ($1D) of frame record $9351 (entry 123 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C3364-$0C3368 (sprite): frame record $9351 (entry 123) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$27,$00
B061_9369:
; data region $0C3369-$0C337A (sprite): frame record $9369 (entry 124) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 936B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C337B-$0C337B (unused): byte +$12 ($1D) of frame record $9369 (entry 124 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C337C-$0C3380 (sprite): frame record $9369 (entry 124) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$2B,$00
B061_9381:
; data region $0C3381-$0C3392 (sprite): frame record $9381 (entry 125) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 9383
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C3393-$0C3393 (unused): byte +$12 ($1D) of frame record $9381 (entry 125 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C3394-$0C3398 (sprite): frame record $9381 (entry 125) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$2D,$00
B061_9399:
; data region $0C3399-$0C33AA (sprite): frame record $9399 (entry 126) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 939B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C33AB-$0C33AB (unused): byte +$12 ($1D) of frame record $9399 (entry 126 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C33AC-$0C33B0 (sprite): frame record $9399 (entry 126) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$2F,$00
B061_93B1:
; data region $0C33B1-$0C33C2 (sprite): frame record $93B1 (entry 127) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 93B3
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C33C3-$0C33C3 (unused): byte +$12 ($1D) of frame record $93B1 (entry 127 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C33C4-$0C33C8 (sprite): frame record $93B1 (entry 127) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$31,$00
B061_93C9:
; data region $0C33C9-$0C33DA (sprite): frame record $93C9 (entry 128) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 93CB
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C33DB-$0C33DB (unused): byte +$12 ($1D) of frame record $93C9 (entry 128 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C33DC-$0C33E0 (sprite): frame record $93C9 (entry 128) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$33,$00
B061_93E1:
; data region $0C33E1-$0C33F2 (sprite): frame record $93E1 (entry 129) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 93E3
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C33F3-$0C33F3 (unused): byte +$12 ($1D) of frame record $93E1 (entry 129 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C33F4-$0C33F8 (sprite): frame record $93E1 (entry 129) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$35,$00
B061_93F9:
; data region $0C33F9-$0C340A (sprite): frame record $93F9 (entry 130) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 93FB
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$1D
; data region $0C340C-$0C3410 (sprite): frame record $93F9 (entry 130) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$37,$00
B061_9411:
; data region $0C3411-$0C3422 (sprite): frame record $9411 (entry 131) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $80,$02
    .addr B061_9429             ; 9413
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $0C3423-$0C3423 (unused): byte +$12 ($1D) of frame record $9411 (entry 131 of the frame table $8001): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F741 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $1D
; data region $0C3424-$0C3428 (sprite): frame record $9411 (entry 131) +$13 count 1 and 1 sprite entries, read by DrawSpriteRecord
    .byte $01,$F8,$FC,$39,$00
B061_9429:
; data region $0C3429-$0C3429 (unused): byte +0 ($2C) of the palette record $9429 (palette pointer of the 21 frame records $91FD-$9411): SetObjectPalettes ($F6B0-$F6B4: LDY #$00, INY before the first LDA ($00),Y) starts reading at +1, so +0 is never read
    .byte $2C
; data region $0C342A-$0C3436 (palette): sprite palette at $9429 (bytes +1..+$0D) from frame record $91FD, read by SetObjectPalettes
    .byte $0E,$20,$16,$2C,$0E,$21,$37,$2C,$0E,$2A,$37,$2C,$27,$16,$06
; data region $0C3439-$0C3468 (other): $2C fill: bytes +$10..+$3F of the 64-byte palette record $9429 (SetObjectPalettes reads only +1..+$0F; the record is padded to 64 bytes with this value, like the other palette records of this bank)
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
B061_9469:
    .byte $C0,$02
    .addr B061_95E1             ; 946B
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1A,$04
    .byte $F0,$F8,$01,$00,$F0,$00,$03,$00,$00,$F8,$05,$00,$00,$00,$07,$00
B061_948D:
; data region $0C348D-$0C349E (sprite): frame record $948D (entry 133) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$02
    .addr B061_95E1             ; 948F
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1A
; data region $0C34A0-$0C34B0 (sprite): frame record $948D (entry 133) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F0,$F8,$09,$00,$F0,$00,$0B,$00,$00,$F8,$0D,$00,$00,$00,$0F
    .byte $00
B061_94B1:
; data region $0C34B1-$0C34C2 (sprite): frame record $94B1 (entry 134) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$02
    .addr B061_95E1             ; 94B3
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1A
; data region $0C34C4-$0C34D4 (sprite): frame record $94B1 (entry 134) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F0,$F8,$11,$00,$F0,$00,$13,$00,$00,$F8,$0D,$00,$00,$00,$0F
    .byte $00
B061_94D5:
; data region $0C34D5-$0C34E6 (sprite): frame record $94D5 (entry 135) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$02
    .addr B061_95E1             ; 94D7
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1A
; data region $0C34E8-$0C34F8 (sprite): frame record $94D5 (entry 135) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F0,$F8,$15,$00,$F0,$00,$17,$00,$00,$F8,$19,$00,$00,$00,$07
    .byte $00
B061_94F9:
; data region $0C34F9-$0C350A (sprite): frame record $94F9 (entry 136) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$02
    .addr B061_95E1             ; 94FB
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1A
; data region $0C350C-$0C351C (sprite): frame record $94F9 (entry 136) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F0,$F8,$1B,$00,$F0,$00,$1D,$00,$00,$F8,$0D,$00,$00,$00,$0F
    .byte $00
B061_951D:
; data region $0C351D-$0C352E (sprite): frame record $951D (entry 137) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$02
    .addr B061_95E1             ; 951F
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1A
; data region $0C3530-$0C3540 (sprite): frame record $951D (entry 137) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F0,$F8,$1F,$00,$F0,$00,$21,$00,$00,$F8,$0D,$00,$00,$00,$0F
    .byte $00
B061_9541:
; data region $0C3541-$0C3552 (sprite): frame record $9541 (entry 138) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$02
    .addr B061_95E1             ; 9543
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1A
; data region $0C3554-$0C3564 (sprite): frame record $9541 (entry 138) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F0,$F8,$23,$00,$F0,$00,$25,$00,$00,$F8,$27,$00,$00,$00,$29
    .byte $00
B061_9565:
; data region $0C3565-$0C3576 (sprite): frame record $9565 (entry 139) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$02
    .addr B061_95E1             ; 9567
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1A
; data region $0C3578-$0C3588 (sprite): frame record $9565 (entry 139) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F0,$F8,$2B,$00,$F0,$00,$13,$00,$00,$F8,$0D,$00,$00,$00,$0F
    .byte $00
B061_9589:
; data region $0C3589-$0C359A (sprite): frame record $9589 (entry 140) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$02
    .addr B061_95E1             ; 958B
    .byte $00,$00,$00,$00,$00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1A
; data region $0C359C-$0C35AC (sprite): frame record $9589 (entry 140) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F0,$F8,$2D,$00,$F0,$00,$2F,$00,$00,$F8,$0D,$00,$00,$00,$0F
    .byte $00
B061_95AD:
; data region $0C35AD-$0C35BE (sprite): frame record $95AD (entry 141) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$02
    .addr B061_95E1             ; 95AF
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10,$1A
; data region $0C35C0-$0C35E0 (sprite): frame record $95AD (entry 141) +$13 count 8 and 8 sprite entries, read by DrawSpriteRecord
    .byte $08,$F0,$F0,$01,$00,$F0,$F8,$03,$00,$F0,$00,$31,$00,$F0,$08,$33
    .byte $00,$00,$F0,$05,$00,$00,$F8,$07,$00,$00,$00,$0D,$00,$00,$08,$0F
    .byte $00
B061_95E1:
; data region $0C35E1-$0C35E1 (unused): byte +0 ($2C) of the palette record $95E1 (palette pointer of the 10 frame records $9469-$95AD): SetObjectPalettes ($F6B0-$F6B4: LDY #$00, INY before the first LDA ($00),Y) starts reading at +1, so +0 is never read
    .byte $2C,$0E,$20,$16,$2C,$0E,$21,$37,$2C,$0E,$2A,$37,$2C,$27,$16,$06
; data region $0C35F1-$0C3600 (other): $2C fill: bytes +$10..+$1F of the 64-byte palette record $95E1 (SetObjectPalettes reads only +1..+$0F; the other palette records of this bank are padded to 64 bytes with $2C)
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
; data region $0C3601-$0C3620 (other): $0E fill: bytes +$20..+$3F of the 64-byte palette record $95E1 (SetObjectPalettes reads only +1..+$0F), up to the frame record $9621
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B061_9621:
    .byte $00,$03
    .addr B061_96B9             ; 9623
    .byte $00,$00,$00,$00,$00,$00,$10,$1C,$10,$1C,$10,$1C,$10,$1C,$1B,$0E
    .byte $F0,$E4,$01,$00,$F0,$EC,$03,$00,$F0,$F4,$05,$00,$F0,$FC,$07,$00
    .byte $F0,$04,$09,$00,$F0,$0C,$0B,$00,$F0,$14,$0D,$00,$00,$E4,$0F,$00
    .byte $00,$EC,$11,$00,$00,$F4,$13,$00,$00,$FC,$15,$00,$00,$04,$17,$00
    .byte $00,$0C,$19,$00,$00,$14,$1B,$00
B061_966D:
    .byte $00,$03
    .addr B061_96B9             ; 966F
    .byte $00,$00,$00,$00,$00,$00,$10,$1C,$10,$1C,$10,$1C,$10,$1C,$1B,$0E
    .byte $F0,$E4,$1D,$00,$F0,$EC,$1F,$00,$F0,$F4,$21,$00,$F0,$FC,$23,$00
    .byte $F0,$04,$25,$00,$F0,$0C,$27,$00,$F0,$14,$29,$00,$00,$E4,$0F,$00
    .byte $00,$EC,$2B,$00,$00,$F4,$2D,$00,$00,$FC,$2F,$00,$00,$04,$31,$00
    .byte $00,$0C,$33,$00,$00,$14,$35,$00
B061_96B9:
; data region $0C36B9-$0C36B9 (unused): byte +0 ($2C) of the palette record $96B9 (palette pointer of the 2 frame records $9621-$966D): SetObjectPalettes ($F6B0-$F6B4: LDY #$00, INY before the first LDA ($00),Y) starts reading at +1, so +0 is never read
    .byte $2C,$0E,$20,$16,$2C,$0E,$21,$37,$2C,$0E,$2A,$37,$2C,$27,$16,$06
; data region $0C36C9-$0C36F8 (other): $2C fill: bytes +$10..+$3F of the 64-byte palette record $96B9 (SetObjectPalettes reads only +1..+$0F; the record is padded to 64 bytes with this value, like the other palette records of this bank)
    .incbin "baserom.bin", $0C36C9, $0937   ; never accessed in recorded play
