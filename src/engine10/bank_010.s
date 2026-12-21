; Shared engine (10 games) -- bank $010, file $020000-$021FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 5261, graphics 28, untouched 2903
.segment "BANK_010"

Bank010 = *                  ; bank start, for the .assert lines below
    .byte $00
    .assert * - Bank010 = SpriteFrames - $8000, error, "SpriteFrames must stay at $8001: code reads it there in every bank mapped at $8000 (data/banks)"
    .addr B010_80C5             ; 8001
    .addr B010_8111             ; 8003
    .addr B010_815D             ; 8005
    .addr B010_81A9             ; 8007
    .addr B010_81F5             ; 8009
    .addr B010_823D             ; 800B
    .addr B010_8289             ; 800D
    .addr B010_82D5             ; 800F
    .addr B010_831D             ; 8011
    .addr B010_8369             ; 8013
    .addr B010_83B5             ; 8015
    .addr B010_8401             ; 8017
    .addr B010_844D             ; 8019
    .addr B010_8495             ; 801B
    .addr B010_84E1             ; 801D
    .addr B010_852D             ; 801F
    .addr B010_8585             ; 8021
    .addr B010_85C1             ; 8023
    .addr B010_85F1             ; 8025
    .addr B010_8621             ; 8027
    .addr B010_8645             ; 8029
    .addr B010_8669             ; 802B
    .addr B010_8689             ; 802D
    .addr B010_86A9             ; 802F
    .addr B010_86C1             ; 8031
    .addr B010_86D9             ; 8033
    .addr B010_86F1             ; 8035
    .addr B010_8709             ; 8037
    .addr B010_8731             ; 8039
    .addr B010_877D             ; 803B
    .addr B010_87B9             ; 803D
    .addr B010_87E9             ; 803F
    .addr B010_8815             ; 8041
    .addr B010_8841             ; 8043
    .addr B010_8865             ; 8045
    .addr B010_8889             ; 8047
    .addr B010_88A9             ; 8049
    .addr B010_88C5             ; 804B
    .addr B010_88E1             ; 804D
    .addr B010_890D             ; 804F
    .addr B010_8961             ; 8051
    .addr B010_89B5             ; 8053
    .addr B010_8A09             ; 8055
    .addr B010_8A5D             ; 8057
    .addr B010_8A91             ; 8059
    .addr B010_8AC5             ; 805B
    .addr B010_8AF9             ; 805D
    .addr B010_8B2D             ; 805F
    .addr B010_8B61             ; 8061
    .addr B010_8B95             ; 8063
    .addr B010_8BBD             ; 8065
    .addr B010_8C01             ; 8067
    .addr B010_8C29             ; 8069
    .addr B010_8C6D             ; 806B
    .addr B010_8CB1             ; 806D
    .addr B010_8CF5             ; 806F
    .addr B010_8D19             ; 8071
    .addr B010_8D3D             ; 8073
    .addr B010_8D61             ; 8075
    .addr B010_8D85             ; 8077
    .addr B010_8DA5             ; 8079
    .addr B010_8DC1             ; 807B
    .addr B010_8DDD             ; 807D
    .addr B010_8E09             ; 807F
    .addr B010_8E35             ; 8081
    .addr B010_8E61             ; 8083
    .addr B010_8E85             ; 8085
    .byte $91,$06,$C1,$06,$15,$8F,$39,$8F,$5D,$8F
    .addr B010_8FA9             ; 8091
    .byte $D1,$8F,$25,$90
    .addr B010_9049             ; 8097
    .addr B010_907D             ; 8099
    .addr B010_90A5             ; 809B
    .addr B010_90D1             ; 809D
    .addr B010_90F1             ; 809F
    .addr B010_910D             ; 80A1
    .addr B010_915D             ; 80A3
    .addr B010_9175             ; 80A5
    .addr B010_91A9             ; 80A7
    .byte $D1,$91,$F1,$91
    .addr B010_9215             ; 80AD
    .addr B010_9249             ; 80AF
    .addr B010_9261             ; 80B1
    .addr B010_9279             ; 80B3
    .byte $91,$92,$A9,$92,$C1,$92,$D9,$92
    .addr B010_92F1             ; 80BD
    .addr B010_9309             ; 80BF
    .addr B010_9321             ; 80C1
    .addr B010_9339             ; 80C3
B010_80C5:
    .byte $80,$00
    .addr B010_8575             ; 80C7
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$16,$01,$12,$1C,$0E
    .byte $C1,$FA,$01,$00,$C1,$02,$03,$00,$D1,$F2,$05,$00,$D1,$FA,$07,$00
    .byte $D1,$02,$09,$00,$D1,$0A,$0B,$00,$E1,$F2,$0D,$00,$E1,$FA,$0F,$00
    .byte $E1,$02,$11,$00,$E1,$0A,$13,$00,$F1,$F2,$15,$00,$F1,$FA,$17,$00
    .byte $F1,$02,$19,$00,$F1,$0A,$1B,$00
B010_8111:
    .byte $9C,$00
    .addr B010_8575             ; 8113
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$19,$01,$0F,$38,$0E
    .byte $C1,$F7,$1D,$00,$C1,$FF,$1F,$00,$D1,$EF,$21,$00,$D1,$F7,$23,$00
    .byte $D1,$FF,$25,$00,$D1,$07,$27,$00,$E1,$EF,$29,$00,$E1,$F7,$2B,$00
    .byte $E1,$FF,$2D,$00,$E1,$07,$2F,$00,$F1,$EF,$31,$00,$F1,$F7,$33,$00
    .byte $F1,$FF,$35,$00,$F1,$07,$37,$00
B010_815D:
    .byte $C0,$00
    .addr B010_8575             ; 815F
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$16,$01,$12,$1A,$0E
    .byte $C1,$FA,$01,$00,$C1,$02,$01,$40,$D1,$F2,$03,$00,$D1,$FA,$05,$00
    .byte $D1,$02,$07,$00,$D1,$0A,$09,$00,$E1,$F2,$0B,$00,$E1,$FA,$0D,$00
    .byte $E1,$02,$0F,$00,$E1,$0A,$11,$00,$F1,$F2,$13,$00,$F1,$FA,$15,$00
    .byte $F1,$02,$17,$00,$F1,$0A,$19,$00
B010_81A9:
    .byte $DA,$00
    .addr B010_8575             ; 81AB
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$16,$01,$12,$34,$0E
    .byte $C1,$FA,$1B,$00,$C1,$02,$1B,$40,$D1,$F2,$1D,$00,$D1,$FA,$1F,$00
    .byte $D1,$02,$21,$00,$D1,$0A,$23,$00,$E1,$F2,$25,$00,$E1,$FA,$27,$00
    .byte $E1,$02,$29,$00,$E1,$0A,$2B,$00,$F1,$F2,$2D,$00,$F1,$FA,$2F,$00
    .byte $F1,$02,$31,$00,$F1,$0A,$33,$00
B010_81F5:
    .byte $00,$01
    .addr B010_8575             ; 81F7
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$0C,$01,$1C,$1A,$0D
    .byte $C1,$04,$01,$00,$D1,$F4,$03,$00,$D1,$FC,$05,$00,$D1,$04,$07,$00
    .byte $D1,$0C,$09,$00,$E1,$F4,$0B,$00,$E1,$FC,$0D,$00,$E1,$04,$0F,$00
    .byte $E1,$0C,$11,$00,$F1,$F4,$13,$00,$F1,$FC,$15,$00,$F1,$04,$17,$00
    .byte $F1,$0C,$19,$00
B010_823D:
; data region $02023D-$02024E (sprite): bytes +$00-+$11 of the header of sprite frame 5 of bank 010 (pointer $823D at $800B in SpriteFrames $8001; record decodes as CHR word $011A, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $8289): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $1A,$01
    .addr B010_8575             ; 823F
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$02,$01,$26
; data region $02024F-$02024F (unused): byte +$12 of sprite frame 5 (pointer $823D in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $36
; data region $020250-$020288 (sprite): bytes +$13-+$4B (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 5 of bank 010 (pointer $823D at $800B in SpriteFrames $8001; record decodes as CHR word $011A, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $8289), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $0E,$D1,$06,$1B,$00,$D1,$0E,$1D,$00,$D1,$16,$1F,$00,$D1,$1E,$21
    .byte $00,$E1,$FE,$23,$00,$E1,$06,$25,$00,$E1,$0E,$27,$00,$E1,$16,$29
    .byte $00,$E1,$1E,$2B,$00,$F1,$FE,$2D,$00,$F1,$06,$2F,$00,$F1,$0E,$31
    .byte $00,$F1,$16,$33,$00,$F1,$1E,$35,$00
B010_8289:
; data region $020289-$02029A (sprite): bytes +$00-+$11 of the header of sprite frame 6 of bank 010 (pointer $8289 at $800D in SpriteFrames $8001; record decodes as CHR word $0140, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $82D5): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $40,$01
    .addr B010_8575             ; 828B
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$01,$01,$27
; data region $02029B-$02029B (unused): byte +$12 of sprite frame 6 (pointer $8289 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $1C
; data region $02029C-$0202D4 (sprite): bytes +$13-+$4B (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 6 of bank 010 (pointer $8289 at $800D in SpriteFrames $8001; record decodes as CHR word $0140, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $82D5), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $0E,$D1,$07,$01,$00,$D1,$0F,$03,$00,$D1,$17,$05,$00,$D1,$1F,$07
    .byte $00,$E1,$FF,$09,$00,$E1,$07,$0B,$00,$E1,$0F,$0D,$00,$E1,$17,$0F
    .byte $00,$E1,$1F,$11,$00,$F1,$FF,$13,$00,$F1,$07,$15,$00,$F1,$0F,$17
    .byte $00,$F1,$17,$19,$00,$F1,$1F,$1B,$00
B010_82D5:
; data region $0202D5-$0202E6 (sprite): bytes +$00-+$11 of the header of sprite frame 7 of bank 010 (pointer $82D5 at $800F in SpriteFrames $8001; record decodes as CHR word $015C, palette pointers $8575/$0000/$0000/$0000, 13 pieces, ending at $831D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $5C,$01
    .addr B010_8575             ; 82D7
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$00,$01,$28
; data region $0202E7-$0202E7 (unused): byte +$12 of sprite frame 7 (pointer $82D5 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $36
; data region $0202E8-$02031C (sprite): bytes +$13-+$47 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 7 of bank 010 (pointer $82D5 at $800F in SpriteFrames $8001; record decodes as CHR word $015C, palette pointers $8575/$0000/$0000/$0000, 13 pieces, ending at $831D), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $0D,$D1,$10,$1D,$00,$D1,$18,$1F,$00,$D1,$20,$21,$00,$E1,$00,$23
    .byte $00,$E1,$08,$25,$00,$E1,$10,$27,$00,$E1,$18,$29,$00,$E1,$20,$2B
    .byte $00,$F1,$00,$2D,$00,$F1,$08,$2F,$00,$F1,$10,$31,$00,$F1,$18,$33
    .byte $00,$F1,$20,$35,$00
B010_831D:
; data region $02031D-$02032E (sprite): bytes +$00-+$11 of the header of sprite frame 8 of bank 010 (pointer $831D at $8011 in SpriteFrames $8001; record decodes as CHR word $0180, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $8369): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $80,$01
    .addr B010_8575             ; 831F
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$11,$01,$17
; data region $02032F-$02032F (unused): byte +$12 of sprite frame 8 (pointer $831D in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $1C
; data region $020330-$020368 (sprite): bytes +$13-+$4B (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 8 of bank 010 (pointer $831D at $8011 in SpriteFrames $8001; record decodes as CHR word $0180, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $8369), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $0E,$C1,$F7,$01,$00,$C1,$FF,$03,$00,$D1,$EF,$05,$00,$D1,$F7,$07
    .byte $00,$D1,$FF,$09,$00,$D1,$07,$0B,$00,$E1,$EF,$0D,$00,$E1,$F7,$0F
    .byte $00,$E1,$FF,$11,$00,$E1,$07,$13,$00,$F1,$EF,$15,$00,$F1,$F7,$17
    .byte $00,$F1,$FF,$19,$00,$F1,$07,$1B,$00
B010_8369:
; data region $020369-$02037A (sprite): bytes +$00-+$11 of the header of sprite frame 9 of bank 010 (pointer $8369 at $8013 in SpriteFrames $8001; record decodes as CHR word $019C, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $83B5): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $9C,$01
    .addr B010_8575             ; 836B
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$0E,$01,$1A
; data region $02037B-$02037B (unused): byte +$12 of sprite frame 9 (pointer $8369 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $38
; data region $02037C-$0203B4 (sprite): bytes +$13-+$4B (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 9 of bank 010 (pointer $8369 at $8013 in SpriteFrames $8001; record decodes as CHR word $019C, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $83B5), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $0E,$C1,$FA,$1D,$00,$C1,$02,$1F,$00,$D1,$F2,$21,$00,$D1,$FA,$23
    .byte $00,$D1,$02,$25,$00,$D1,$0A,$27,$00,$E1,$F2,$29,$00,$E1,$FA,$2B
    .byte $00,$E1,$02,$2D,$00,$E1,$0A,$2F,$00,$F1,$F2,$31,$00,$F1,$FA,$33
    .byte $00,$F1,$02,$35,$00,$F1,$0A,$37,$00
B010_83B5:
; data region $0203B5-$0203C6 (sprite): bytes +$00-+$11 of the header of sprite frame 10 of bank 010 (pointer $83B5 at $8015 in SpriteFrames $8001; record decodes as CHR word $01C0, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $8401): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$01
    .addr B010_8575             ; 83B7
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$11,$01,$17
; data region $0203C7-$0203C7 (unused): byte +$12 of sprite frame 10 (pointer $83B5 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $1A
; data region $0203C8-$020400 (sprite): bytes +$13-+$4B (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 10 of bank 010 (pointer $83B5 at $8015 in SpriteFrames $8001; record decodes as CHR word $01C0, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $8401), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $0E,$C1,$F7,$01,$00,$C1,$FF,$01,$40,$D1,$EF,$03,$00,$D1,$F7,$05
    .byte $00,$D1,$FF,$07,$00,$D1,$07,$09,$00,$E1,$EF,$0B,$00,$E1,$F7,$0D
    .byte $00,$E1,$FF,$0F,$00,$E1,$07,$11,$00,$F1,$EF,$13,$00,$F1,$F7,$15
    .byte $00,$F1,$FF,$17,$00,$F1,$07,$19,$00
B010_8401:
; data region $020401-$020412 (sprite): bytes +$00-+$11 of the header of sprite frame 11 of bank 010 (pointer $8401 at $8017 in SpriteFrames $8001; record decodes as CHR word $01DA, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $844D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $DA,$01
    .addr B010_8575             ; 8403
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$11,$01,$17
; data region $020413-$020413 (unused): byte +$12 of sprite frame 11 (pointer $8401 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $34
; data region $020414-$02044C (sprite): bytes +$13-+$4B (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 11 of bank 010 (pointer $8401 at $8017 in SpriteFrames $8001; record decodes as CHR word $01DA, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $844D), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $0E,$C1,$F7,$1B,$00,$C1,$FF,$1B,$40,$D1,$EF,$1D,$00,$D1,$F7,$1F
    .byte $00,$D1,$FF,$21,$00,$D1,$07,$23,$00,$E1,$EF,$25,$00,$E1,$F7,$27
    .byte $00,$E1,$FF,$29,$00,$E1,$07,$2B,$00,$F1,$EF,$2D,$00,$F1,$F7,$2F
    .byte $00,$F1,$FF,$31,$00,$F1,$07,$33,$00
B010_844D:
    .byte $00,$02
    .addr B010_8575             ; 844F
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$1B,$01,$0D,$1A,$0D
    .byte $C1,$F5,$01,$00,$D1,$ED,$03,$00,$D1,$F5,$05,$00,$D1,$FD,$07,$00
    .byte $D1,$05,$09,$00,$E1,$ED,$0B,$00,$E1,$F5,$0D,$00,$E1,$FD,$0F,$00
    .byte $E1,$05,$11,$00,$F1,$ED,$13,$00,$F1,$F5,$15,$00,$F1,$FD,$17,$00
    .byte $F1,$05,$19,$00
B010_8495:
; data region $020495-$0204A6 (sprite): bytes +$00-+$11 of the header of sprite frame 13 of bank 010 (pointer $8495 at $801B in SpriteFrames $8001; record decodes as CHR word $021A, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $84E1): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $1A,$02
    .addr B010_8575             ; 8497
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$25,$01,$03
; data region $0204A7-$0204A7 (unused): byte +$12 of sprite frame 13 (pointer $8495 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $36
; data region $0204A8-$0204E0 (sprite): bytes +$13-+$4B (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 13 of bank 010 (pointer $8495 at $801B in SpriteFrames $8001; record decodes as CHR word $021A, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $84E1), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $0E,$D1,$DB,$1B,$00,$D1,$E3,$1D,$00,$D1,$EB,$1F,$00,$D1,$F3,$21
    .byte $00,$E1,$DB,$23,$00,$E1,$E3,$25,$00,$E1,$EB,$27,$00,$E1,$F3,$29
    .byte $00,$E1,$FB,$2B,$00,$F1,$DB,$2D,$00,$F1,$E3,$2F,$00,$F1,$EB,$31
    .byte $00,$F1,$F3,$33,$00,$F1,$FB,$35,$00
B010_84E1:
; data region $0204E1-$0204F2 (sprite): bytes +$00-+$11 of the header of sprite frame 14 of bank 010 (pointer $84E1 at $801D in SpriteFrames $8001; record decodes as CHR word $0240, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $852D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $40,$02
    .addr B010_8575             ; 84E3
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$26,$01,$02
; data region $0204F3-$0204F3 (unused): byte +$12 of sprite frame 14 (pointer $84E1 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $1C
; data region $0204F4-$020503 (sprite): bytes +$13-+$22 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 14 of bank 010 (pointer $84E1 at $801D in SpriteFrames $8001; record decodes as CHR word $0240, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $852D), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $0E,$D1,$DA,$01,$00,$D1,$E2,$03,$00,$D1,$EA,$05,$00,$D1,$F2,$07
    .byte $00,$E1,$DA,$09,$00,$E1,$E2,$0B,$00,$E1,$EA,$0D,$00,$E1,$F2,$0F
    .byte $00,$E1,$FA,$11,$00,$F1,$DA,$13,$00,$F1,$E2,$15,$00
; data region $020521-$02052C (sprite): bytes +$40-+$4B (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 14 of bank 010 (pointer $84E1 at $801D in SpriteFrames $8001; record decodes as CHR word $0240, palette pointers $8575/$0000/$0000/$0000, 14 pieces, ending at $852D), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $F1,$EA,$17,$00,$F1,$F2,$19,$00,$F1,$FA,$1B,$00
B010_852D:
; data region $02052D-$02053E (sprite): bytes +$00-+$11 of the header of sprite frame 15 of bank 010 (pointer $852D at $801F in SpriteFrames $8001; record decodes as CHR word $025C, palette pointers $8575/$0000/$0000/$0000, 13 pieces, ending at $8575): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $5C,$02
    .addr B010_8575             ; 852F
    .byte $00,$00,$00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$27,$01,$01
; data region $02053F-$02053F (unused): byte +$12 of sprite frame 15 (pointer $852D in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $36
; data region $020540-$020574 (sprite): bytes +$13-+$47 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 15 of bank 010 (pointer $852D at $801F in SpriteFrames $8001; record decodes as CHR word $025C, palette pointers $8575/$0000/$0000/$0000, 13 pieces, ending at $8575), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $0D,$D1,$D9,$1D,$00,$D1,$E1,$1F,$00,$D1,$E9,$21,$00,$E1,$D9,$23
    .byte $00,$E1,$E1,$25,$00,$E1,$E9,$27,$00,$E1,$F1,$29,$00,$E1,$F9,$2B
    .byte $00,$F1,$D9,$2D,$00,$F1,$E1,$2F,$00,$F1,$E9,$31,$00,$F1,$F1,$33
    .byte $00,$F1,$F9,$35,$00
B010_8575:
; data region $020575-$020575 (unused): byte +0 (colour 0) of sprite palette $8575 of bank 010 named by the palette pointers of frame 0 (+$02), frame 1 (+$02), frame 2 (+$02), frame 3 (+$02) and 12 more: SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $11,$0E,$20,$16
; data region $020579-$020584 (unused): bank 010 $8579-$8584: bytes 4-15 of the 16-byte block $8575-$8584 laid out as sprite palette RAM $3F10-$3F1F (palette 0 at $8575, the slots of palettes 1-3 filled with $11); frames 0-15 name $8575 only as palette 0 (pointer +2) and SetObjectPalettes $F354 copies bytes 1-3 of a named palette, so these bytes are never read; no frame record, operand or immediate lo/hi pair names $8579-$8584 (the bank's other palettes follow the same layout: $90C1/$90C5/$90C9/$90CD are named as palettes 0/1/2/3)
    .byte $11,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11
B010_8585:
; data region $020585-$020596 (sprite): bytes +$00-+$11 of the header of sprite frame 16 of bank 010 (pointer $8585 at $8021 in SpriteFrames $8001; record decodes as CHR word $0280, palette pointers $0000/$0000/$0000/$872D, 10 pieces, ending at $85C1): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $80,$02,$00,$00,$00,$00,$00,$00
    .addr B010_872D             ; 858D
    .byte $3F,$0C,$00,$0C,$3F,$12,$01,$0E
; data region $020597-$020597 (unused): byte +$12 of sprite frame 16 (pointer $8585 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $1F,$0A,$C1,$EE,$01,$03,$C1,$F6,$03,$03,$C1,$FE,$05,$03,$C1,$06
    .byte $03,$03,$D1,$EE,$07,$03,$D1,$F6,$09,$03,$D1,$FE,$0B,$03,$D1,$06
    .byte $0D,$03,$E1,$FE,$0F,$03,$F1,$FE,$0F,$03
B010_85C1:
; data region $0205C1-$0205D2 (sprite): bytes +$00-+$11 of the header of sprite frame 17 of bank 010 (pointer $85C1 at $8023 in SpriteFrames $8001; record decodes as CHR word $0280, palette pointers $0000/$0000/$0000/$872D, 7 pieces, ending at $85F1): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $80,$02,$00,$00,$00,$00,$00,$00
    .addr B010_872D             ; 85C9
    .byte $3F,$0C,$00,$0C,$3F,$13,$01,$0D
; data region $0205D3-$0205D3 (unused): byte +$12 of sprite frame 17 (pointer $85C1 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $1F,$07,$D1,$F5,$11,$03,$D1,$FD,$13,$03,$D1,$05,$15,$03,$E1,$F5
    .byte $17,$03,$E1,$FD,$19,$03,$E1,$05,$1B,$03,$F1,$FD,$1D,$03
B010_85F1:
; data region $0205F1-$020602 (sprite): bytes +$00-+$11 of the header of sprite frame 18 of bank 010 (pointer $85F1 at $8025 in SpriteFrames $8001; record decodes as CHR word $0280, palette pointers $0000/$0000/$0000/$872D, 7 pieces, ending at $8621): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $80,$02,$00,$00,$00,$00,$00,$00
    .addr B010_872D             ; 85F9
    .byte $3F,$0C,$00,$0C,$3F,$13,$01,$0D
; data region $020603-$020603 (unused): byte +$12 of sprite frame 18 (pointer $85F1 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $1F,$07,$D1,$F5,$1F,$03,$D1,$FD,$21,$03,$D1,$05,$23,$03,$E1,$F5
    .byte $25,$03,$E1,$FD,$27,$03,$E1,$05,$29,$03,$F1,$FD,$2B,$03
B010_8621:
; data region $020621-$020632 (sprite): bytes +$00-+$11 of the header of sprite frame 19 of bank 010 (pointer $8621 at $8027 in SpriteFrames $8001; record decodes as CHR word $0280, palette pointers $0000/$0000/$0000/$872D, 4 pieces, ending at $8645): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $80,$02,$00,$00,$00,$00,$00,$00
    .addr B010_872D             ; 8629
    .byte $3F,$0C,$00,$0C,$3F,$13,$01,$0D
; data region $020633-$020633 (unused): byte +$12 of sprite frame 19 (pointer $8621 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $1F,$04,$E1,$F5,$2D,$03,$E1,$FD,$2F,$03,$E1,$05,$31,$03,$F1,$FD
    .byte $2B,$03
B010_8645:
; data region $020645-$020656 (sprite): bytes +$00-+$11 of the header of sprite frame 20 of bank 010 (pointer $8645 at $8029 in SpriteFrames $8001; record decodes as CHR word $0280, palette pointers $0000/$0000/$0000/$872D, 4 pieces, ending at $8669): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $80,$02,$00,$00,$00,$00,$00,$00
    .addr B010_872D             ; 864D
    .byte $3F,$0C,$00,$0C,$3F,$13,$01,$0D
; data region $020657-$020657 (unused): byte +$12 of sprite frame 20 (pointer $8645 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $1F,$04,$E1,$F5,$2D,$03,$E1,$FD,$2F,$03,$E1,$05,$31,$03,$F1,$FD
    .byte $2B,$03
B010_8669:
; data region $020669-$02067A (sprite): bytes +$00-+$11 of the header of sprite frame 21 of bank 010 (pointer $8669 at $802B in SpriteFrames $8001; record decodes as CHR word $0280, palette pointers $0000/$0000/$0000/$872D, 3 pieces, ending at $8689): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $80,$02,$00,$00,$00,$00,$00,$00
    .addr B010_872D             ; 8671
    .byte $3F,$00,$00,$01,$3F,$10,$01,$10
; data region $02067B-$02067B (unused): byte +$12 of sprite frame 21 (pointer $8669 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $1F,$03,$E1,$F8,$33,$03,$E1,$00,$35,$03,$F1,$00,$37,$03
B010_8689:
; data region $020689-$02069A (sprite): bytes +$00-+$11 of the header of sprite frame 22 of bank 010 (pointer $8689 at $802D in SpriteFrames $8001; record decodes as CHR word $0280, palette pointers $0000/$0000/$0000/$872D, 3 pieces, ending at $86A9): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $80,$02,$00,$00,$00,$00,$00,$00
    .addr B010_872D             ; 8691
    .byte $3F,$00,$00,$01,$3F,$10,$01,$10
; data region $02069B-$02069B (unused): byte +$12 of sprite frame 22 (pointer $8689 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $1F,$03,$E1,$F8,$33,$03,$E1,$00,$35,$03,$F1,$00,$37,$03
B010_86A9:
; data region $0206A9-$0206BA (sprite): bytes +$00-+$11 of the header of sprite frame 23 of bank 010 (pointer $86A9 at $802F in SpriteFrames $8001; record decodes as CHR word $0280, palette pointers $0000/$0000/$0000/$872D, 1 pieces, ending at $86C1): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $80,$02,$00,$00,$00,$00,$00,$00
    .addr B010_872D             ; 86B1
    .byte $3F,$0C,$00,$0C,$3F,$13,$01,$0D
; data region $0206BB-$0206BB (unused): byte +$12 of sprite frame 23 (pointer $86A9 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $1F,$01,$F1,$FD,$39,$03
B010_86C1:
; data region $0206C1-$0206D2 (sprite): bytes +$00-+$11 of the header of sprite frame 24 of bank 010 (pointer $86C1 at $8031 in SpriteFrames $8001; record decodes as CHR word $0280, palette pointers $0000/$0000/$0000/$872D, 1 pieces, ending at $86D9): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $80,$02,$00,$00,$00,$00,$00,$00
    .addr B010_872D             ; 86C9
    .byte $3F,$0C,$00,$0C,$3F,$13,$01,$0D
; data region $0206D3-$0206D3 (unused): byte +$12 of sprite frame 24 (pointer $86C1 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $1F,$01,$F1,$FD,$39,$03
B010_86D9:
; data region $0206D9-$0206EA (sprite): bytes +$00-+$11 of the header of sprite frame 25 of bank 010 (pointer $86D9 at $8033 in SpriteFrames $8001; record decodes as CHR word $0280, palette pointers $0000/$0000/$0000/$872D, 1 pieces, ending at $86F1): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $80,$02,$00,$00,$00,$00,$00,$00
    .addr B010_872D             ; 86E1
    .byte $3F,$0C,$00,$0C,$3F,$13,$01,$0D
; data region $0206EB-$0206EB (unused): byte +$12 of sprite frame 25 (pointer $86D9 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $1F,$01,$F1,$FD,$39,$03
B010_86F1:
; data region $0206F1-$0206FF (sprite): bytes +$00-+$0E of the header of sprite frame 26 of bank 010 (pointer $86F1 at $8035 in SpriteFrames $8001; record decodes as CHR word $0280, palette pointers $0000/$0000/$0000/$872D, 1 pieces, ending at $8709): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $80,$02,$00,$00,$00,$00,$00,$00
    .addr B010_872D             ; 86F9
    .byte $3F,$0C,$00,$0C,$3F,$13,$01,$0D,$1F,$01,$F1,$FD,$3B,$03
B010_8709:
    .byte $80,$02,$00,$00,$00,$00,$00,$00
    .addr B010_872D             ; 8711
    .byte $3F,$0C,$00,$0C,$3F,$13,$01,$0D,$1F,$01,$F1,$FD,$3D,$03
; data region $020721-$02072C (unused): bank 010 $8721-$872C: bytes 0-11 of the 16-byte block $8721-$8730 laid out as sprite palette RAM $3F10-$3F1F (slots of palettes 0-2 filled with $0E, palette 3 at $872D); frames 16-27 name $872D only as palette 3 (pointer +8) and SetObjectPalettes $F354 copies bytes 1-3 of a named palette; no frame record, operand or immediate lo/hi pair names $8721-$872C
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B010_872D:
; data region $02072D-$02072D (unused): byte +0 (colour 0) of sprite palette $872D of bank 010 named by the palette pointers of frame 16 (+$08), frame 17 (+$08), frame 18 (+$08), frame 19 (+$08) and 8 more: SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $11,$0E,$20,$19
B010_8731:
    .byte $C0,$02,$00,$00
    .addr B010_8901             ; 8735
    .byte $00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$16,$01,$12,$1A,$0E,$C1,$FA
    .byte $01,$01,$C1,$02,$01,$41,$D1,$F2,$03,$01,$D1,$FA,$05,$01,$D1,$02
    .byte $07,$01,$D1,$0A,$09,$01,$E1,$F2,$0B,$01,$E1,$FA,$0D,$01,$E1,$02
    .byte $0F,$01,$E1,$0A,$11,$01,$F1,$F2,$13,$01,$F1,$FA,$15,$01,$F1,$02
    .byte $17,$01,$F1,$0A,$19,$01
B010_877D:
    .byte $DA,$02,$00,$00
    .addr B010_8901             ; 8781
    .byte $00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$16,$01,$12,$2C,$0A,$D1,$FA
    .byte $1B,$01,$D1,$02,$1B,$41,$E1,$F2,$1D,$01,$E1,$FA,$1F,$01,$E1,$02
    .byte $21,$01,$E1,$0A,$23,$01,$F1,$F2,$25,$01,$F1,$FA,$27,$01,$F1,$02
    .byte $29,$01,$F1,$0A,$2B,$01
B010_87B9:
    .byte $EC,$02,$00,$00
    .addr B010_8901             ; 87BD
    .byte $00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$16,$01,$12,$3A,$07,$E1,$F2
    .byte $2D,$01,$E1,$FA,$2F,$01,$E1,$02,$31,$01,$E1,$0A,$33,$01,$F1,$F2
    .byte $35,$01,$F1,$FA,$37,$01,$F1,$02,$39,$01
B010_87E9:
    .byte $00,$03,$00,$00
    .addr B010_8901             ; 87ED
    .byte $00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$16,$01,$12,$0C,$06,$E1,$F2
    .byte $01,$01,$E1,$FA,$03,$01,$E1,$02,$05,$01,$F1,$F2,$07,$01,$F1,$FA
    .byte $09,$01,$F1,$02,$0B,$01
B010_8815:
    .byte $0C,$03,$00,$00
    .addr B010_8901             ; 8819
    .byte $00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$16,$01,$12,$18,$06,$E1,$F2
    .byte $0D,$01,$E1,$FA,$0F,$01,$E1,$02,$11,$01,$F1,$F2,$13,$01,$F1,$FA
    .byte $15,$01,$F1,$02,$17,$01
B010_8841:
    .byte $18,$03,$00,$00
    .addr B010_8901             ; 8845
    .byte $00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$16,$01,$12,$20,$04,$E1,$FA
    .byte $19,$01,$E1,$02,$1B,$01,$F1,$FA,$1D,$01,$F1,$02,$1F,$01
B010_8865:
    .byte $20,$03,$00,$00
    .addr B010_8901             ; 8869
    .byte $00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$16,$01,$12,$28,$04,$E1,$FA
    .byte $21,$01,$E1,$02,$23,$01,$F1,$FA,$25,$01,$F1,$02,$27,$01
B010_8889:
    .byte $28,$03,$00,$00
    .addr B010_8901             ; 888D
    .byte $00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$16,$01,$12,$2E,$03,$E1,$FA
    .byte $29,$01,$F1,$FA,$2B,$01,$F1,$02,$2D,$01
B010_88A9:
    .byte $2E,$03,$00,$00
    .addr B010_8901             ; 88AD
    .byte $00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$16,$01,$12,$32,$02,$F1,$FA
    .byte $2F,$01,$F1,$02,$31,$01
B010_88C5:
    .byte $32,$03,$00,$00
    .addr B010_8901             ; 88C9
    .byte $00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$16,$01,$12,$36,$02,$F1,$FA
    .byte $33,$01,$F1,$02,$35,$01
B010_88E1:
    .byte $36,$03,$00,$00
    .addr B010_8901             ; 88E5
    .byte $00,$00,$00,$00,$07,$0C,$00,$0C,$3F,$16,$01,$12,$3A,$02,$F1,$FA
    .byte $37,$01,$F1,$02,$39,$01,$0E,$0E,$0E,$0E
B010_8901:
    .byte $11,$0E,$20,$19,$0E,$0E,$0E,$0E
; data region $020909-$02090C (unused): bank 010 $8909-$890C: bytes 12-15 of the 16-byte block $88FD-$890C laid out as sprite palette RAM $3F10-$3F1F (palette 1 at $8901, the other slots filled with $0E); frames 28-38 name $8901 only as palette 1 (pointer +4) and SetObjectPalettes $F354 copies bytes 1-3 of it; no frame record, operand or immediate lo/hi pair names $8909-$890C
    .byte $0E,$0E,$0E,$0E
B010_890D:
    .byte $40,$03,$00,$00,$00,$00
    .addr B010_8C21             ; 8913
    .byte $00,$00,$10,$0C,$00,$0C,$10,$20,$10,$20,$20,$10,$F0,$E0,$01,$02
    .byte $F0,$E8,$03,$02,$F0,$F0,$05,$02,$F0,$F8,$07,$02,$F0,$00,$09,$02
    .byte $F0,$08,$0B,$02,$F0,$10,$0D,$02,$F0,$18,$0F,$02,$00,$E0,$11,$02
    .byte $00,$E8,$13,$02,$00,$F0,$15,$02,$00,$F8,$17,$02,$00,$00,$19,$02
    .byte $00,$08,$1B,$02,$00,$10,$1D,$02,$00,$18,$1F,$02
B010_8961:
    .byte $60,$03
    .addr B010_8C19             ; 8963
    .addr B010_8C1D             ; 8965
    .addr B010_8C21             ; 8967
    .byte $00,$00,$10,$0C,$00,$0C,$10,$20,$10,$20,$24,$10,$F0,$E0,$01,$02
    .byte $F0,$E8,$03,$02,$F0,$F0,$05,$02,$F0,$F8,$07,$02,$F0,$00,$09,$02
    .byte $F0,$08,$0B,$02,$F0,$10,$0D,$02,$F0,$18,$0F,$02,$00,$E0,$21,$01
    .byte $00,$E8,$23,$01,$00,$F0,$15,$00,$00,$F8,$17,$02,$00,$00,$19,$02
    .byte $00,$08,$1B,$02,$00,$10,$1D,$02,$00,$18,$1F,$02
B010_89B5:
    .byte $64,$03
    .addr B010_8C19             ; 89B7
    .addr B010_8C1D             ; 89B9
    .addr B010_8C21             ; 89BB
    .byte $00,$00,$10,$0C,$00,$0C,$10,$20,$10,$20,$26,$10,$F0,$E0,$01,$02
    .byte $F0,$E8,$03,$02,$F0,$F0,$05,$02,$F0,$F8,$07,$02,$F0,$00,$09,$02
    .byte $F0,$08,$0B,$02,$F0,$10,$0D,$02,$F0,$18,$0F,$02,$00,$E0,$21,$01
    .byte $00,$E8,$23,$01,$00,$F0,$15,$00,$00,$F8,$25,$01,$00,$00,$19,$01
    .byte $00,$08,$1B,$02,$00,$10,$1D,$02,$00,$18,$1F,$02
B010_8A09:
    .byte $66,$03
    .addr B010_8C19             ; 8A0B
    .addr B010_8C1D             ; 8A0D
    .addr B010_8C21             ; 8A0F
    .byte $00,$00,$10,$0C,$00,$0C,$10,$20,$10,$20,$28,$10,$F0,$E0,$01,$02
    .byte $F0,$E8,$03,$02,$F0,$F0,$05,$02,$F0,$F8,$07,$02,$F0,$00,$09,$02
    .byte $F0,$08,$0B,$02,$F0,$10,$0D,$02,$F0,$18,$0F,$02,$00,$E0,$21,$01
    .byte $00,$E8,$23,$01,$00,$F0,$15,$00,$00,$F8,$25,$01,$00,$00,$19,$01
    .byte $00,$08,$1B,$01,$00,$10,$27,$01,$00,$18,$1F,$01
B010_8A5D:
; data region $020A5D-$020A6E (sprite): bytes +$00-+$11 of the header of sprite frame 43 of bank 010 (pointer $8A5D at $8057 in SpriteFrames $8001; record decodes as CHR word $0368, palette pointers $8C19/$0000/$0000/$0000, 8 pieces, ending at $8A91): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $68,$03
    .addr B010_8C19             ; 8A5F
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$00,$0C,$10,$10,$10,$10
; data region $020A6F-$020A6F (unused): byte +$12 of sprite frame 43 (pointer $8A5D in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $38
; data region $020A70-$020A90 (sprite): bytes +$13-+$33 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 43 of bank 010 (pointer $8A5D at $8057 in SpriteFrames $8001; record decodes as CHR word $0368, palette pointers $8C19/$0000/$0000/$0000, 8 pieces, ending at $8A91), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $08,$F0,$F0,$29,$00,$F0,$F8,$2B,$00,$F0,$00,$2D,$00,$F0,$08,$2F
    .byte $00,$00,$F0,$31,$00,$00,$F8,$33,$00,$00,$00,$35,$00,$00,$08,$37
    .byte $00
B010_8A91:
; data region $020A91-$020AA2 (sprite): bytes +$00-+$11 of the header of sprite frame 44 of bank 010 (pointer $8A91 at $8059 in SpriteFrames $8001; record decodes as CHR word $0378, palette pointers $8C19/$0000/$0000/$0000, 8 pieces, ending at $8AC5): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $78,$03
    .addr B010_8C19             ; 8A93
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$00,$0C,$10,$10,$10,$10
; data region $020AA3-$020AA3 (unused): byte +$12 of sprite frame 44 (pointer $8A91 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $38
; data region $020AA4-$020AC4 (sprite): bytes +$13-+$33 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 44 of bank 010 (pointer $8A91 at $8059 in SpriteFrames $8001; record decodes as CHR word $0378, palette pointers $8C19/$0000/$0000/$0000, 8 pieces, ending at $8AC5), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $08,$F0,$F0,$2F,$40,$F0,$F8,$2D,$40,$F0,$00,$2B,$40,$F0,$08,$29
    .byte $40,$00,$F0,$37,$40,$00,$F8,$35,$40,$00,$00,$33,$00,$00,$08,$31
    .byte $40
B010_8AC5:
; data region $020AC5-$020AD6 (sprite): bytes +$00-+$11 of the header of sprite frame 45 of bank 010 (pointer $8AC5 at $805B in SpriteFrames $8001; record decodes as CHR word $0378, palette pointers $8C19/$0000/$0000/$0000, 8 pieces, ending at $8AF9): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $78,$03
    .addr B010_8C19             ; 8AC7
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$00,$0C,$10,$10,$10,$10
; data region $020AD7-$020AD7 (unused): byte +$12 of sprite frame 45 (pointer $8AC5 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $38
; data region $020AD8-$020AF8 (sprite): bytes +$13-+$33 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 45 of bank 010 (pointer $8AC5 at $805B in SpriteFrames $8001; record decodes as CHR word $0378, palette pointers $8C19/$0000/$0000/$0000, 8 pieces, ending at $8AF9), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $08,$F0,$F0,$29,$00,$F0,$F8,$2B,$00,$F0,$00,$2D,$00,$F0,$08,$2F
    .byte $00,$00,$F0,$31,$00,$00,$F8,$33,$00,$00,$00,$35,$00,$00,$08,$37
    .byte $00
B010_8AF9:
; data region $020AF9-$020B0A (sprite): bytes +$00-+$11 of the header of sprite frame 46 of bank 010 (pointer $8AF9 at $805D in SpriteFrames $8001; record decodes as CHR word $0378, palette pointers $8C19/$0000/$0000/$0000, 8 pieces, ending at $8B2D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $78,$03
    .addr B010_8C19             ; 8AFB
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$00,$0C,$10,$10,$10,$10
; data region $020B0B-$020B0B (unused): byte +$12 of sprite frame 46 (pointer $8AF9 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $38
; data region $020B0C-$020B2C (sprite): bytes +$13-+$33 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 46 of bank 010 (pointer $8AF9 at $805D in SpriteFrames $8001; record decodes as CHR word $0378, palette pointers $8C19/$0000/$0000/$0000, 8 pieces, ending at $8B2D), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $08,$F0,$F0,$2F,$40,$F0,$F8,$2D,$40,$F0,$00,$2B,$40,$F0,$08,$29
    .byte $40,$00,$F0,$37,$40,$00,$F8,$35,$40,$00,$00,$33,$00,$00,$08,$31
    .byte $40
B010_8B2D:
    .byte $80,$03
    .addr B010_8C19             ; 8B2F
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$00,$0C,$08,$20,$08,$20,$10,$08
    .byte $F8,$E0,$01,$00,$F8,$E8,$03,$00,$F8,$F0,$05,$00,$F8,$F8,$07,$00
    .byte $F8,$00,$09,$00,$F8,$08,$0B,$00,$F8,$10,$0D,$00,$F8,$18,$0F,$00
B010_8B61:
    .byte $90,$03
    .addr B010_8C19             ; 8B63
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$00,$0C,$08,$20,$08,$20,$20,$08
    .byte $F8,$E0,$11,$00,$F8,$E8,$13,$00,$F8,$F0,$15,$00,$F8,$F8,$17,$00
    .byte $F8,$00,$19,$00,$F8,$08,$1B,$00,$F8,$10,$1D,$00,$F8,$18,$1F,$00
B010_8B95:
    .byte $A0,$03
    .addr B010_8C19             ; 8B97
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$00,$0C,$08,$14,$08,$14,$28,$05
    .byte $F8,$EC,$21,$00,$F8,$F4,$23,$00,$F8,$FC,$25,$00,$F8,$04,$27,$00
    .byte $F8,$0C,$07,$00
B010_8BBD:
; data region $020BBD-$020BCE (sprite): bytes +$00-+$11 of the header of sprite frame 50 of bank 010 (pointer $8BBD at $8065 in SpriteFrames $8001; record decodes as CHR word $03A8, palette pointers $0000/$0000/$0000/$8C25, 12 pieces, ending at $8C01): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $A8,$03,$00,$00,$00,$00,$00,$00
    .addr B010_8C25             ; 8BC5
    .byte $08,$0C,$00,$0C,$08,$30,$08,$30
; data region $020BCF-$020BCF (unused): byte +$12 of sprite frame 50 (pointer $8BBD in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $2E
; data region $020BD0-$020BFF (sprite): bytes +$13-+$42 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 50 of bank 010 (pointer $8BBD at $8065 in SpriteFrames $8001; record decodes as CHR word $03A8, palette pointers $0000/$0000/$0000/$8C25, 12 pieces, ending at $8C01), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $0C,$F8,$D0,$29,$03,$F8,$D8,$2B,$03,$F8,$E0,$2B,$03,$F8,$E8,$2B
    .byte $03,$F8,$F0,$2B,$03,$F8,$F8,$2B,$03,$F8,$00,$2B,$03,$F8,$08,$2B
    .byte $03,$F8,$10,$2B,$03,$F8,$18,$2B,$03,$F8,$20,$2B,$03,$F8,$28,$2D
    .byte $03
B010_8C01:
    .byte $AE,$03
    .addr B010_8C19             ; 8C03
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$00,$0C,$08,$04,$08,$04,$30,$01
    .byte $F8,$FC,$2F,$00
B010_8C19:
; data region $020C19-$020C19 (unused): byte +0 (colour 0) of sprite palette $8C19 of bank 010 named by the palette pointers of frame 40 (+$02), frame 41 (+$02), frame 42 (+$02), frame 43 (+$02) and 7 more: SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $21,$0E,$20,$16
B010_8C1D:
; data region $020C1D-$020C1D (unused): byte +0 (colour 0) of sprite palette $8C1D of bank 010 named by the palette pointers of frame 40 (+$04), frame 41 (+$04), frame 42 (+$04): SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $21,$0E,$20,$1A
B010_8C21:
; data region $020C21-$020C21 (unused): byte +0 (colour 0) of sprite palette $8C21 of bank 010 named by the palette pointers of frame 39 (+$06), frame 40 (+$06), frame 41 (+$06), frame 42 (+$06): SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $21,$0E,$1C,$16
B010_8C25:
; data region $020C25-$020C25 (unused): byte +0 (colour 0) of sprite palette $8C25 of bank 010 named by the palette pointers of frame 50 (+$08): SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $21
; data region $020C26-$020C28 (palette): colours 1-3 (bytes +1..+3) of sprite palette $8C25 of bank 010 named by the palette pointers of frame 50 (+$08): SetObjectPalettes $F354 copies bytes 1-3 (LDY #$01, LDA ($00),Y x3) to PaletteCopy $10 + 4 * slot + 1..3
    .byte $0E,$38,$08
B010_8C29:
    .byte $C0,$03,$00,$00
    .addr B010_8DFD             ; 8C2D
    .byte $00,$00,$00,$00,$0F,$10,$00,$10,$3F,$18,$01,$18,$14,$0C,$E1,$E8
    .byte $01,$01,$E1,$F0,$03,$01,$E1,$F8,$03,$01,$E1,$00,$05,$01,$E1,$08
    .byte $07,$01,$E1,$10,$09,$01,$F1,$E8,$0B,$01,$F1,$F0,$0D,$01,$F1,$F8
    .byte $0F,$01,$F1,$00,$0F,$01,$F1,$08,$11,$01,$F1,$10,$13,$01
B010_8C6D:
    .byte $D4,$03,$00,$00
    .addr B010_8DFD             ; 8C71
    .byte $00,$00,$00,$00,$0F,$10,$00,$10,$3F,$18,$01,$18,$2C,$0C,$E1,$E8
    .byte $15,$01,$E1,$F0,$17,$01,$E1,$F8,$19,$01,$E1,$00,$1B,$01,$E1,$08
    .byte $1D,$01,$E1,$10,$1F,$01,$F1,$E8,$21,$01,$F1,$F0,$23,$01,$F1,$F8
    .byte $25,$01,$F1,$00,$27,$01,$F1,$08,$29,$01,$F1,$10,$2B,$01
B010_8CB1:
    .byte $EC,$03,$00,$00
    .addr B010_8DFD             ; 8CB5
    .byte $00,$00,$00,$00,$0F,$10,$00,$10,$3F,$18,$01,$18,$3A,$0C,$E1,$E8
    .byte $2D,$01,$E1,$F0,$2F,$01,$E1,$F8,$2F,$01,$E1,$00,$2F,$01,$E1,$08
    .byte $2F,$01,$E1,$10,$2D,$41,$F1,$E8,$31,$01,$F1,$F0,$33,$01,$F1,$F8
    .byte $35,$01,$F1,$00,$37,$01,$F1,$08,$39,$01,$F1,$10,$31,$41
B010_8CF5:
    .byte $00,$04,$00,$00
    .addr B010_8DFD             ; 8CF9
    .byte $00,$00,$00,$00,$0F,$10,$00,$10,$3F,$18,$01,$18,$08,$04,$F1,$F0
    .byte $01,$01,$F1,$F8,$03,$01,$F1,$00,$05,$01,$F1,$08,$07,$01
B010_8D19:
    .byte $08,$04,$00,$00
    .addr B010_8DFD             ; 8D1D
    .byte $00,$00,$00,$00,$0F,$10,$00,$10,$3F,$18,$01,$18,$10,$04,$F1,$F0
    .byte $09,$01,$F1,$F8,$0B,$01,$F1,$00,$0D,$01,$F1,$08,$0F,$01
B010_8D3D:
    .byte $10,$04,$00,$00
    .addr B010_8DFD             ; 8D41
    .byte $00,$00,$00,$00,$0F,$10,$00,$10,$3F,$18,$01,$18,$18,$04,$F1,$F0
    .byte $11,$01,$F1,$F8,$13,$01,$F1,$00,$15,$01,$F1,$08,$17,$01
B010_8D61:
    .byte $18,$04,$00,$00
    .addr B010_8DFD             ; 8D65
    .byte $00,$00,$00,$00,$0F,$10,$00,$10,$3F,$18,$01,$18,$20,$04,$F1,$F0
    .byte $19,$01,$F1,$F8,$1B,$01,$F1,$00,$1D,$01,$F1,$08,$1F,$01
B010_8D85:
    .byte $20,$04,$00,$00
    .addr B010_8DFD             ; 8D89
    .byte $00,$00,$00,$00,$0F,$10,$00,$10,$3F,$18,$01,$18,$26,$03,$F1,$F0
    .byte $21,$01,$F1,$F8,$23,$01,$F1,$00,$25,$01
B010_8DA5:
    .byte $26,$04,$00,$00
    .addr B010_8DFD             ; 8DA9
    .byte $00,$00,$00,$00,$0F,$10,$00,$10,$3F,$18,$01,$18,$2A,$02,$F1,$F8
    .byte $27,$01,$F1,$00,$29,$01
B010_8DC1:
    .byte $2A,$04,$00,$00
    .addr B010_8DFD             ; 8DC5
    .byte $00,$00,$00,$00,$0F,$10,$00,$10,$3F,$18,$01,$18,$2E,$02,$F1,$F8
    .byte $2B,$01,$F1,$00,$2D,$01
B010_8DDD:
    .byte $2E,$04,$00,$00
    .addr B010_8DFD             ; 8DE1
    .byte $00,$00,$00,$00,$0F,$10,$00,$10,$3F,$18,$01,$18,$32,$02,$F1,$F8
    .byte $2F,$01,$F1,$00,$31,$01
; data region $020DF9-$020DFC (unused): bank 010 $8DF9-$8DFC: bytes 0-3 of the 16-byte block $8DF9-$8E08 laid out as sprite palette RAM $3F10-$3F1F (palette 1 at $8DFD, the other slots filled with $10); frames 52-62 name $8DFD only as palette 1 (pointer +4) and SetObjectPalettes $F354 copies bytes 1-3 of it; no frame record, operand or immediate lo/hi pair names $8DF9-$8DFC
    .byte $10,$10,$10,$10
B010_8DFD:
; data region $020DFD-$020DFD (unused): byte +0 (colour 0) of sprite palette $8DFD of bank 010 named by the palette pointers of frame 52 (+$04), frame 53 (+$04), frame 54 (+$04), frame 55 (+$04) and 7 more: SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $26,$0E,$20,$19
; data region $020E01-$020E08 (unused): bank 010 $8E01-$8E08: bytes 8-15 of the 16-byte block $8DF9-$8E08 laid out as sprite palette RAM $3F10-$3F1F (palette 1 at $8DFD, the slots of palettes 2-3 filled with $10); SetObjectPalettes $F354 copies bytes 1-3 of $8DFD only; no frame record, operand or immediate lo/hi pair names $8E01-$8E08 (the immediates $01/$8E at $2B885 are AND #$01 / ORA #$8E in Air War)
    .byte $10,$10,$10,$10,$10,$10,$10,$10
B010_8E09:
    .byte $40,$04
    .addr B010_90C1             ; 8E0B
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$4C,$06
    .byte $F8,$F4,$00,$00,$F8,$FC,$01,$00,$F8,$04,$02,$00,$00,$F4,$03,$00
    .byte $00,$FC,$04,$00,$00,$04,$05,$00
B010_8E35:
; data region $020E35-$020E46 (sprite): bytes +$00-+$11 of the header of sprite frame 64 of bank 010 (pointer $8E35 at $8081 in SpriteFrames $8001; record decodes as CHR word $0440, palette pointers $0000/$90C5/$0000/$0000, 6 pieces, ending at $8E61): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $40,$04,$00,$00
    .addr B010_90C5             ; 8E39
    .byte $00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C
; data region $020E47-$020E47 (unused): byte +$12 of sprite frame 64 (pointer $8E35 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $4C
; data region $020E48-$020E60 (sprite): bytes +$13-+$2B (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 64 of bank 010 (pointer $8E35 at $8081 in SpriteFrames $8001; record decodes as CHR word $0440, palette pointers $0000/$90C5/$0000/$0000, 6 pieces, ending at $8E61), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $06,$F8,$F4,$00,$01,$F8,$FC,$01,$01,$F8,$04,$02,$01,$00,$F4,$03
    .byte $01,$00,$FC,$04,$01,$00,$04,$05,$01
B010_8E61:
    .byte $40,$04
    .addr B010_90C1             ; 8E63
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$4C,$04
    .byte $F8,$F8,$06,$00,$F8,$00,$07,$00,$00,$F8,$08,$00,$00,$00,$09,$00
B010_8E85:
    .byte $40,$04,$00,$00,$00,$00
    .addr B010_90C9             ; 8E8B
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$4C,$04,$F8,$F8,$0A,$02
    .byte $F8,$00,$0B,$02,$00,$F8,$0C,$02,$00,$00,$0D,$02,$40,$04,$C1,$90
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$4C,$0A
    .byte $F8,$EC,$0E,$00,$F8,$F4,$0F,$00,$F8,$FC,$10,$00,$F8,$04,$11,$00
    .byte $F8,$0C,$12,$00,$00,$EC,$13,$00,$00,$F4,$14,$00,$00,$FC,$15,$00
    .byte $00,$04,$16,$00,$00,$0C,$17,$00,$40,$04,$C1,$90,$00,$00,$C9,$90
    .byte $CD,$90,$08,$14,$08,$14,$08,$14,$08,$14,$4C,$07,$F8,$EC,$18,$02
    .byte $F8,$F4,$19,$03,$F8,$04,$1A,$00,$00,$EC,$0E,$00,$00,$F4,$0E,$00
    .byte $00,$04,$0E,$00,$00,$0C,$0E,$00,$40,$04,$00,$00,$00,$00,$00,$00
    .byte $CD,$90,$08,$08,$08,$08,$08,$08,$08,$08,$4C,$04,$F8,$F8,$1B,$03
    .byte $F8,$00,$1C,$03,$00,$F8,$1D,$03,$00,$00,$1E,$03,$40,$04,$00,$00
    .byte $00,$00,$00,$00,$CD,$90,$08,$08,$08,$08,$08,$08,$08,$08,$4C,$04
    .byte $F8,$F8,$1F,$03,$F8,$00,$20,$03,$00,$F8,$21,$03,$00,$00,$22,$03
    .byte $40,$04,$C1,$90,$00,$00,$00,$00,$CD,$90,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$4C,$0E,$F0,$F0,$23,$03,$F0,$F8,$24,$03,$F0,$00,$25,$03
    .byte $F8,$F0,$26,$03,$F8,$F8,$27,$03,$F8,$00,$28,$03,$F8,$08,$29,$03
    .byte $00,$F0,$2A,$03,$00,$F8,$2B,$03,$00,$00,$2C,$03,$00,$08,$2D,$03
    .byte $08,$F8,$2E,$03,$08,$00,$2F,$03,$08,$08,$30,$03
B010_8FA9:
    .byte $40,$04,$00,$00,$00,$00
    .addr B010_90C9             ; 8FAF
    .byte $00,$00,$04,$14,$04,$14,$04,$14,$04,$14,$4C,$05,$FC,$EC,$31,$02
    .byte $FC,$F4,$32,$02,$FC,$FC,$33,$02,$FC,$04,$34,$02,$FC,$0C,$35,$02
; data region $020FD1-$020FDF (sprite): bytes +$00-+$0E of the header of sprite frame 73 of bank 010 (pointer $8FD1 at $8093 in SpriteFrames $8001; record decodes as CHR word $0440, palette pointers $90C1/$0000/$0000/$90CD, 16 pieces, ending at $9025): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $40,$04,$C1,$90,$00,$00,$00,$00,$CD,$90,$08,$24,$08,$24,$08,$24
    .byte $08,$24,$4C,$10,$F8,$DC,$36,$03,$F8,$E4,$37
; data region $020FEC-$020FED (sprite): bytes +$1B-+$1C (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 73 of bank 010 (pointer $8FD1 at $8093 in SpriteFrames $8001; record decodes as CHR word $0440, palette pointers $90C1/$0000/$0000/$90CD, 16 pieces, ending at $9025), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $03,$F8,$EC,$38,$03,$F8,$F4,$39,$03,$F8,$04,$37,$03,$F8,$0C,$3A
; data region $020FFC-$020FFD (sprite): bytes +$2B-+$2C (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 73 of bank 010 (pointer $8FD1 at $8093 in SpriteFrames $8001; record decodes as CHR word $0440, palette pointers $90C1/$0000/$0000/$90CD, 16 pieces, ending at $9025), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $03,$F8,$14,$39
; data region $021000-$021003 (sprite): bytes +$2F-+$32 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 73 of bank 010 (pointer $8FD1 at $8093 in SpriteFrames $8001; record decodes as CHR word $0440, palette pointers $90C1/$0000/$0000/$90CD, 16 pieces, ending at $9025), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $03,$F8,$1C,$3B,$03,$00,$DC,$3C,$03,$00,$E4,$3D,$03
; data region $02100D-$021024 (sprite): bytes +$3C-+$53 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 73 of bank 010 (pointer $8FD1 at $8093 in SpriteFrames $8001; record decodes as CHR word $0440, palette pointers $90C1/$0000/$0000/$90CD, 16 pieces, ending at $9025), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $00,$EC,$3E,$03,$00,$F4,$3F,$03,$00,$04,$40,$03,$00,$0C,$41,$03
    .byte $00,$14,$3F,$03,$00,$1C,$42,$03
; data region $021025-$021036 (sprite): bytes +$00-+$11 of the header of sprite frame 74 of bank 010 (pointer $9025 at $8095 in SpriteFrames $8001; record decodes as CHR word $0440, palette pointers $0000/$0000/$90C9/$0000, 4 pieces, ending at $9049): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $40,$04,$00,$00,$00,$00,$C9,$90,$00,$00,$04,$10,$04,$10,$04,$10
    .byte $04,$10
; data region $021037-$021037 (unused): byte +$12 of sprite frame 74 (pointer $9025 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $4C
; data region $021038-$021048 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 74 of bank 010 (pointer $9025 at $8095 in SpriteFrames $8001; record decodes as CHR word $0440, palette pointers $0000/$0000/$90C9/$0000, 4 pieces, ending at $9049), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$FC,$F0,$43,$02,$FC,$F8,$33,$02,$FC,$00,$44,$02,$FC,$08,$44
    .byte $02
B010_9049:
    .byte $40,$04
    .addr B010_90C1             ; 904B
    .byte $00,$00
    .addr B010_90C9             ; 904F
    .byte $00,$00,$04,$24,$04,$24,$04,$24,$04,$24,$4C,$08,$FC,$DC,$45,$02
    .byte $FC,$E4,$46,$02,$FC,$EC,$47,$02,$FC,$F4,$32,$02,$FC,$04,$48,$02
    .byte $FC,$0C,$49,$02,$FC,$14,$32,$02,$FC,$1C,$31,$02
B010_907D:
    .byte $40,$04,$00,$00,$00,$00
    .addr B010_90C9             ; 9083
    .byte $00,$00,$04,$14,$04,$14,$04,$14,$04,$14,$4C,$05,$FC,$EC,$43,$02
    .byte $FC,$F4,$33,$02,$FC,$FC,$4A,$02,$FC,$04,$44,$02,$FC,$0C,$32,$02
B010_90A5:
    .byte $40,$04,$00,$00,$00,$00
    .addr B010_90C9             ; 90AB
    .byte $00,$00,$04,$08,$04,$08,$04,$08,$04,$08,$4C,$02,$FC,$F8,$4B,$02
    .byte $FC,$00,$48,$02
B010_90C1:
; data region $0210C1-$0210C1 (unused): byte +0 (colour 0) of sprite palette $90C1 of bank 010 named by the palette pointers of frame 63 (+$02), frame 65 (+$02), frame 71 (+$02), frame 73 (+$02) and 1 more: SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $12,$0E,$27,$38
B010_90C5:
; data region $0210C5-$0210C5 (unused): byte +0 (colour 0) of sprite palette $90C5 of bank 010 named by the palette pointers of frame 64 (+$04): SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $12
; data region $0210C6-$0210C8 (palette): colours 1-3 (bytes +1..+3) of sprite palette $90C5 of bank 010 named by the palette pointers of frame 64 (+$04): SetObjectPalettes $F354 copies bytes 1-3 (LDY #$01, LDA ($00),Y x3) to PaletteCopy $10 + 4 * slot + 1..3
    .byte $0E,$00,$32
B010_90C9:
; data region $0210C9-$0210C9 (unused): byte +0 (colour 0) of sprite palette $90C9 of bank 010 named by the palette pointers of frame 66 (+$06), frame 72 (+$06), frame 74 (+$06), frame 75 (+$06) and 2 more: SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $12,$0E,$16,$36
B010_90CD:
; data region $0210CD-$0210CD (unused): byte +0 (colour 0) of sprite palette $90CD of bank 010 named by the palette pointers of frame 69 (+$08), frame 70 (+$08), frame 71 (+$08), frame 73 (+$08): SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $12,$06,$16,$27
B010_90D1:
; data region $0210D1-$0210E2 (sprite): bytes +$00-+$11 of the header of sprite frame 78 of bank 010 (pointer $90D1 at $809D in SpriteFrames $8001; record decodes as CHR word $0600, palette pointers $0000/$0000/$9369/$0000, 3 pieces, ending at $90F1): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $00,$06,$00,$00,$00,$00,$69,$93,$00,$00,$08,$0C,$00,$0C,$08,$0C
    .byte $08,$0C
; data region $0210E3-$0210E3 (unused): byte +$12 of sprite frame 78 (pointer $90D1 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $39,$03,$F8,$F4,$01,$02,$F8,$FC,$03,$02,$F8,$04,$05,$02
B010_90F1:
; data region $0210F1-$021102 (sprite): bytes +$00-+$11 of the header of sprite frame 79 of bank 010 (pointer $90F1 at $809F in SpriteFrames $8001; record decodes as CHR word $0600, palette pointers $0000/$9365/$0000/$0000, 2 pieces, ending at $910D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $00,$06,$00,$00,$65,$93,$00,$00,$00,$00,$08,$08,$00,$08,$08,$08
    .byte $08,$08
; data region $021103-$021103 (unused): byte +$12 of sprite frame 79 (pointer $90F1 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $39,$02,$F8,$F8,$07,$01,$F8,$00,$09,$01
B010_910D:
; data region $02110D-$02111E (sprite): bytes +$00-+$11 of the header of sprite frame 80 of bank 010 (pointer $910D at $80A1 in SpriteFrames $8001; record decodes as CHR word $0600, palette pointers $9361/$9365/$0000/$0000, 15 pieces, ending at $915D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $00,$06,$61,$93,$65,$93,$00,$00,$00,$00,$27,$20,$00,$10,$27,$20
    .byte $09,$10
; data region $02111F-$02111F (unused): byte +$12 of sprite frame 80 (pointer $910D in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $39,$0F,$D9,$E0,$0B,$01,$D9,$E8,$0D,$01,$D9,$F0,$0F,$01,$D9,$F8
    .byte $11,$00,$D9,$00,$13,$00,$E9,$E0,$15,$00,$E9,$E8,$17,$00,$E9,$F0
    .byte $19,$00,$E9,$F8,$1B,$00,$E9,$00,$1D,$00,$E9,$08,$1F,$00,$F9,$F0
    .byte $21,$00,$F9,$F8,$23,$00,$F9,$00,$25,$00,$F9,$08,$27,$00
B010_915D:
; data region $02115D-$02116E (sprite): bytes +$00-+$11 of the header of sprite frame 81 of bank 010 (pointer $915D at $80A3 in SpriteFrames $8001; record decodes as CHR word $0600, palette pointers $9361/$0000/$0000/$0000, 1 pieces, ending at $9175): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $00,$06,$61,$93,$00,$00,$00,$00,$00,$00,$08,$04,$00,$04,$08,$04
    .byte $08,$04
; data region $02116F-$02116F (unused): byte +$12 of sprite frame 81 (pointer $915D in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $39,$01,$F8,$FC,$29,$00
B010_9175:
; data region $021175-$021186 (sprite): bytes +$00-+$11 of the header of sprite frame 82 of bank 010 (pointer $9175 at $80A5 in SpriteFrames $8001; record decodes as CHR word $0600, palette pointers $0000/$0000/$0000/$936D, 8 pieces, ending at $91A9): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $00,$06,$00,$00,$00,$00,$00,$00,$6D,$93,$10,$0B,$00,$15,$10,$0B
    .byte $10,$15
; data region $021187-$021187 (unused): byte +$12 of sprite frame 82 (pointer $9175 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $39,$08,$F0,$F5,$2B,$03,$F0,$FD,$2D,$03,$F0,$05,$2F,$03,$F0,$0D
    .byte $31,$03,$00,$F5,$33,$03,$00,$FD,$35,$03,$00,$05,$37,$03,$00,$0D
    .byte $39,$03
B010_91A9:
; data region $0211A9-$0211BA (sprite): bytes +$00-+$11 of the header of sprite frame 83 of bank 010 (pointer $91A9 at $80A7 in SpriteFrames $8001; record decodes as CHR word $0600, palette pointers $0000/$9365/$0000/$0000, 5 pieces, ending at $91D1): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $00,$06,$00,$00,$65,$93,$00,$00,$00,$00,$08,$14,$00,$14,$08,$14
    .byte $08,$14
; data region $0211BB-$0211BB (unused): byte +$12 of sprite frame 83 (pointer $91A9 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $39,$05,$F8,$EC,$3B,$01,$F8,$F4,$3D,$01,$F8,$FC,$3F,$01,$F8,$04
    .byte $41,$01,$F8,$0C,$43,$01,$00,$06,$00,$00,$65,$93,$00,$00,$00,$00
    .byte $08,$0C,$00,$0C,$08,$0C,$08,$0C,$39,$03,$F8,$F4,$45,$01,$F8,$FC
    .byte $47,$01,$F8,$04,$49,$01,$00,$06,$00,$00,$65,$93,$00,$00,$00,$00
    .byte $08,$10,$00,$10,$08,$10,$08,$10,$39,$04,$F8,$F0,$4B,$01
; data region $021209-$021214 (sprite): bytes +$18-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 85 of bank 010 (pointer $91F1 at $80AB in SpriteFrames $8001; record decodes as CHR word $0600, palette pointers $0000/$9365/$0000/$0000, 4 pieces, ending at $9215), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $F8,$F8,$4D,$01,$F8,$00,$4F,$01,$F8,$08,$51,$01
B010_9215:
; data region $021215-$021226 (sprite): bytes +$00-+$11 of the header of sprite frame 86 of bank 010 (pointer $9215 at $80AD in SpriteFrames $8001; record decodes as CHR word $0600, palette pointers $9361/$9365/$0000/$0000, 8 pieces, ending at $9249): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $00,$06,$61,$93,$65,$93,$00,$00,$00,$00,$08,$24,$00,$24,$08,$24
    .byte $08,$24
; data region $021227-$021227 (unused): byte +$12 of sprite frame 86 (pointer $9215 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $39,$08,$F8,$DC,$53,$01,$F8,$E4,$3F,$01,$F8,$EC,$55,$01,$F8,$F4
    .byte $57,$01,$F8,$04,$4D,$01,$F8,$0C,$59,$01,$F8,$14,$3D,$01,$F8,$1C
    .byte $3B,$01
B010_9249:
; data region $021249-$02125A (sprite): bytes +$00-+$11 of the header of sprite frame 87 of bank 010 (pointer $9249 at $80AF in SpriteFrames $8001; record decodes as CHR word $0600, palette pointers $0000/$9365/$0000/$0000, 1 pieces, ending at $9261): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $00,$06,$00,$00,$65,$93,$00,$00,$00,$00,$08,$04,$00,$04,$08,$04
    .byte $08,$04
; data region $02125B-$02125B (unused): byte +$12 of sprite frame 87 (pointer $9249 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $39,$01,$F8,$FC,$5B,$01
B010_9261:
; data region $021261-$021272 (sprite): bytes +$00-+$11 of the header of sprite frame 88 of bank 010 (pointer $9261 at $80B1 in SpriteFrames $8001; record decodes as CHR word $0600, palette pointers $0000/$9365/$0000/$0000, 1 pieces, ending at $9279): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $00,$06,$00,$00,$65,$93,$00,$00,$00,$00,$08,$04,$00,$04,$08,$04
    .byte $08,$04
; data region $021273-$021273 (unused): byte +$12 of sprite frame 88 (pointer $9261 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $39,$01,$F8,$FC,$5D,$01
B010_9279:
; data region $021279-$02128A (sprite): bytes +$00-+$11 of the header of sprite frame 89 of bank 010 (pointer $9279 at $80B3 in SpriteFrames $8001; record decodes as CHR word $0600, palette pointers $0000/$9365/$0000/$0000, 1 pieces, ending at $9291): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $00,$06,$00,$00,$65,$93,$00,$00,$00,$00,$08,$04,$00,$04,$08,$04
    .byte $08,$04
; data region $02128B-$02128B (unused): byte +$12 of sprite frame 89 (pointer $9279 in the frame table $8001 of bank 010): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $39,$01,$F8,$FC,$5F,$01,$00,$06,$00,$00,$65,$93,$00,$00,$00,$00
    .byte $08,$04,$00,$04,$08,$04,$08,$04,$39,$01,$F8,$FC,$61,$01,$00,$06
    .byte $00,$00,$65,$93,$00,$00,$00,$00,$08,$04,$00,$04,$08,$04,$08,$04
    .byte $39,$01,$F8,$FC,$63,$01,$00,$06,$00,$00,$65,$93,$00,$00,$00,$00
    .byte $08,$04,$00,$04,$08,$04,$08,$04,$39,$01,$F8,$FC,$65,$01,$00,$06
    .byte $00,$00,$65,$93,$00,$00,$00,$00,$08,$04,$00,$04,$08,$04,$08,$04
    .byte $39,$01,$F8,$FC,$67,$01
B010_92F1:
; data region $0212F1-$0212FF (sprite): bytes +$00-+$0E of the header of sprite frame 94 of bank 010 (pointer $92F1 at $80BD in SpriteFrames $8001; record decodes as CHR word $0600, palette pointers $0000/$9365/$0000/$0000, 1 pieces, ending at $9309): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $00,$06,$00,$00,$65,$93,$00,$00,$00,$00,$08,$04,$00,$04,$08,$04
    .byte $08,$04,$39,$01,$F8,$FC,$69,$01
B010_9309:
    .byte $00,$06,$00,$00,$65,$93,$00,$00,$00,$00,$08,$04,$00,$04,$08,$04
    .byte $08,$04,$39,$01,$F8,$FC,$6B,$01
B010_9321:
    .byte $00,$06,$00,$00,$65,$93,$00,$00,$00,$00,$08,$04,$00,$04,$08,$04
    .byte $08,$04,$39,$01,$F8,$FC,$6D,$01
B010_9339:
    .byte $00,$06,$00,$00,$65,$93,$00,$00,$00,$00,$08,$14,$00,$14,$08,$14
    .byte $08,$14,$39,$05,$F8,$EC,$6F,$01,$F8,$F4,$3F,$01,$F8,$FC,$71,$01
    .byte $F8,$04,$4F,$01,$F8,$0C,$3D,$01
B010_9361:
    .byte $31,$20,$22,$0E,$31,$20,$27,$0E,$31,$20,$37,$27,$31,$37,$18,$0E
B010_9371:
    .byte $20,$01,$00,$02,$10,$00,$00,$02,$EF,$00
    .addr B010_93B3             ; 937B
    .byte $F3,$9C
    .addr B010_9FDC             ; 937F
    .addr B010_9387             ; 9381
    .addr B010_93AF             ; 9383
    .byte $AF,$93
B010_9387:
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
B010_93AF:
    .byte $00,$00,$00,$00
B010_93B3:
    .addr B010_93F3             ; 93B3
    .addr B010_94F3             ; 93B5
    .addr B010_95F3             ; 93B7
    .addr B010_96F3             ; 93B9
    .addr B010_97F3             ; 93BB
    .addr B010_98F3             ; 93BD
    .addr B010_99F3             ; 93BF
    .addr B010_9AF3             ; 93C1
    .addr B010_93F3             ; 93C3
    .addr B010_93F3             ; 93C5
    .addr B010_93F3             ; 93C7
    .addr B010_94F3             ; 93C9
    .addr B010_95F3             ; 93CB
    .addr B010_96F3             ; 93CD
    .addr B010_9AF3             ; 93CF
    .addr B010_9AF3             ; 93D1
    .addr B010_9AF3             ; 93D3
    .addr B010_9AF3             ; 93D5
    .addr B010_93F3             ; 93D7
    .addr B010_93F3             ; 93D9
    .addr B010_93F3             ; 93DB
    .addr B010_93F3             ; 93DD
    .addr B010_93F3             ; 93DF
    .addr B010_93F3             ; 93E1
    .addr B010_94F3             ; 93E3
    .addr B010_95F3             ; 93E5
    .addr B010_96F3             ; 93E7
    .addr B010_93F3             ; 93E9
    .addr B010_93F3             ; 93EB
    .addr B010_93F3             ; 93ED
    .addr B010_93F3             ; 93EF
    .addr B010_93F3             ; 93F1
B010_93F3:
    .byte $01,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03
    .byte $04,$01,$05,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03,$06
    .byte $04,$07,$08,$09,$0A,$0B,$02,$02,$02,$02,$02,$02,$0C,$0D,$0E,$0F
    .byte $04,$04,$10,$02,$11,$12,$02,$02,$02,$02,$02,$0A,$0B,$03,$07,$13
    .byte $04,$07,$14,$0C,$09,$02,$02,$02,$02,$02,$09,$11,$12,$15,$07,$16
    .byte $04,$17,$18,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$19,$1A,$13
    .byte $07,$18,$09,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$1B,$06,$1C
    .byte $17,$10,$02,$02,$02,$02,$02,$02,$02,$0A,$0B,$02,$02,$1D,$1E,$1F
    .byte $04,$14,$20,$21,$0C,$02,$02,$02,$02,$11,$12,$02,$02,$03,$22,$16
    .byte $04,$18,$23,$24,$02,$02,$02,$02,$09,$0C,$02,$0A,$0B,$15,$07,$13
    .byte $17,$10,$02,$02,$02,$02,$02,$02,$02,$02,$02,$11,$12,$19,$22,$04
    .byte $04,$14,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$1B,$25,$26
    .byte $04,$27,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$28,$22
    .byte $17,$08,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$29,$2A
    .byte $27,$02,$0C,$02,$02,$02,$02,$0A,$0B,$09,$02,$02,$02,$02,$02,$1B
    .byte $08,$02,$02,$02,$02,$02,$02,$11,$12,$02,$02,$02,$02,$02,$02,$02
B010_94F3:
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $2B,$2C,$2B,$2C,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $2D,$2E,$2D,$2E,$2F,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $30,$31,$30,$31,$32,$33,$02,$02,$02,$02,$02,$02,$02,$02,$0A,$0B
    .byte $34,$35,$36,$37,$38,$32,$2F,$02,$02,$02,$02,$02,$02,$02,$11,$12
    .byte $39,$34,$34,$3A,$3B,$3C,$3D,$3E,$0C,$02,$02,$02,$02,$02,$02,$02
    .byte $3F,$39,$40,$41,$3A,$3B,$42,$43,$20,$21,$02,$02,$02,$02,$02,$02
    .byte $39,$34,$34,$3A,$3B,$40,$44,$45,$23,$24,$09,$02,$02,$02,$02,$02
    .byte $3F,$39,$40,$41,$3A,$46,$47,$48,$49,$09,$02,$02,$02,$02,$02,$02
    .byte $3F,$39,$40,$41,$3A,$3A,$3C,$3D,$3E,$02,$02,$02,$02,$02,$02,$02
    .byte $39,$34,$34,$3A,$3B,$3A,$4A,$4B,$4C,$0C,$02,$02,$02,$02,$0A,$0B
    .byte $3F,$39,$40,$41,$3A,$41,$4A,$4D,$32,$33,$2B,$2C,$2B,$2C,$11,$12
    .byte $3F,$39,$40,$41,$3A,$3F,$39,$3F,$3C,$32,$2D,$2E,$2D,$2E,$2F,$02
    .byte $39,$34,$34,$3A,$3B,$3F,$39,$3F,$4E,$4D,$30,$31,$30,$31,$32,$33
    .byte $3F,$39,$40,$41,$3A,$4F,$3B,$3B,$4F,$3B,$4F,$3B,$4F,$3B,$3C,$32
    .byte $39,$34,$39,$34,$39,$34,$39,$39,$50,$39,$50,$39,$50,$39,$3F,$3C
B010_95F3:
    .byte $3B,$4F,$3B,$4F,$3B,$4F,$3B,$3B,$4F,$3B,$4F,$4A,$4F,$3B,$39,$3B
    .byte $39,$34,$39,$34,$39,$34,$4A,$39,$34,$39,$34,$39,$34,$39,$3F,$39
    .byte $3B,$4F,$3B,$4F,$3B,$4F,$3B,$3B,$4F,$3B,$4F,$3B,$4F,$3B,$39,$3B
    .byte $39,$34,$39,$34,$39,$34,$39,$39,$34,$39,$34,$39,$34,$39,$3F,$51
    .byte $3B,$4F,$3B,$4F,$3B,$4F,$3B,$3B,$4F,$3B,$4F,$3B,$4F,$52,$53,$54
    .byte $3F,$39,$3F,$39,$3F,$39,$3F,$3F,$39,$3F,$39,$46,$46,$47,$48,$55
    .byte $39,$34,$39,$39,$34,$34,$3A,$39,$34,$39,$34,$56,$52,$53,$54,$57
    .byte $3B,$4F,$3B,$3B,$4F,$3B,$4F,$3B,$4F,$3B,$4F,$46,$58,$59,$5A,$02
    .byte $3F,$39,$3F,$3F,$39,$3F,$39,$3F,$39,$3F,$4E,$5B,$5C,$5D,$0A,$0B
    .byte $39,$34,$39,$39,$34,$39,$39,$34,$34,$3A,$5E,$5F,$60,$61,$11,$12
    .byte $3B,$4F,$3B,$4F,$3B,$4F,$3B,$4F,$62,$63,$5F,$64,$65,$09,$02,$02
    .byte $3F,$39,$3F,$39,$3F,$39,$3F,$39,$5B,$5C,$66,$02,$02,$02,$02,$02
    .byte $39,$34,$39,$39,$34,$34,$67,$5E,$5F,$60,$61,$02,$02,$02,$02,$02
    .byte $3B,$4F,$3B,$3B,$4F,$68,$63,$5F,$64,$65,$02,$02,$02,$02,$02,$02
    .byte $3F,$39,$3F,$3F,$4E,$5B,$5C,$66,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $39,$34,$34,$3A,$5E,$5C,$60,$61,$02,$0A,$0B,$02,$02,$02,$02,$02
B010_96F3:
    .byte $3B,$4F,$62,$63,$5F,$64,$65,$02,$02,$11,$12,$09,$02,$02,$02,$02
    .byte $3F,$39,$5B,$69,$66,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$0C
    .byte $6A,$4A,$6B,$6C,$6D,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$20
    .byte $56,$3B,$6E,$6F,$70,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$23
    .byte $46,$46,$47,$48,$49,$0A,$0B,$0C,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $56,$52,$53,$54,$57,$11,$12,$02,$02,$02,$02,$0C,$02,$02,$02,$02
    .byte $46,$58,$59,$5A,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $71,$72,$73,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $74,$75,$76,$02,$02,$02,$02,$02,$02,$02,$0A,$0B,$02,$02,$02,$02
    .byte $77,$78,$79,$02,$02,$02,$02,$02,$0A,$0B,$11,$12,$02,$02,$02,$02
    .byte $74,$7A,$7B,$02,$02,$02,$02,$02,$11,$12,$20,$21,$02,$02,$02,$02
    .byte $53,$54,$57,$02,$02,$02,$02,$02,$02,$02,$23,$24,$02,$02,$02,$02
    .byte $7A,$7B,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $78,$79,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $54,$7C,$0A,$0B,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $7D,$02,$11,$12,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
B010_97F3:
; data region $0217F3-$0219F2 (map): bank 010 $97F3-$99F2: map screens 4 ($97F3) and 5 ($98F3) of map 8 (Air War), entries of screen rows 4 and 5 in the 32-entry screen table $93B3 (header $9371 +10); Air War scrolls map 8 upward without end: AirWarInitScreen starts the camera at screen row $1F ($A08A-$A08E), wave command $23 sets MapSpeedY to $FF ($B3A4; only pause sets it back to 0, $A146) and SubGameNumber bit 7 (set at $A008) makes UpdateMapScroll wrap the screen row ($CCDF-$CCED, $CD13), so every row of the screen table $93B3 is drawn in turn by the edge builders through GetMapMetatile $CA39-$CA44
    .byte $02,$02,$02,$09,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03
    .byte $0A,$0B,$09,$02,$02,$02,$02,$02,$02,$02,$02,$09,$02,$02,$7E,$06
    .byte $11,$12,$02,$02,$02,$02,$02,$02,$02,$02,$0C,$0C,$09,$7F,$80,$0F
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$1B,$06,$13
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$1D,$22,$16
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03,$07,$16
    .byte $02,$02,$02,$02,$02,$02,$02,$20,$21,$02,$02,$02,$0D,$22,$06,$13
    .byte $02,$02,$02,$02,$02,$02,$02,$23,$24,$0C,$02,$02,$03,$07,$1E,$16
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$20,$21,$0D,$22,$07,$16,$16
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$23,$24,$03,$07,$06,$13,$13
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$0D,$22,$07,$16,$07,$16
    .byte $0A,$0B,$02,$02,$02,$02,$02,$02,$02,$02,$03,$07,$13,$13,$06,$13
    .byte $11,$12,$02,$02,$02,$02,$02,$02,$02,$02,$15,$07,$16,$06,$16,$07
    .byte $02,$0C,$09,$02,$02,$02,$02,$02,$20,$21,$81,$22,$13,$06,$13,$04
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$23,$24,$03,$07,$1C,$16,$07,$04
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$0D,$22,$07,$07,$13,$04,$04
B010_98F3:
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$03,$07,$13,$22,$04,$04,$82
    .byte $01,$02,$02,$02,$02,$02,$02,$02,$0D,$22,$07,$16,$25,$26,$82,$13
    .byte $04,$01,$05,$02,$02,$02,$02,$02,$03,$07,$13,$07,$07,$06,$13,$16
    .byte $04,$07,$08,$02,$02,$02,$02,$02,$15,$07,$07,$07,$07,$07,$16,$13
    .byte $04,$04,$10,$09,$0A,$0B,$02,$02,$81,$22,$13,$22,$13,$22,$13,$16
    .byte $04,$04,$01,$02,$11,$12,$02,$02,$1B,$07,$13,$07,$07,$07,$16,$13
    .byte $04,$07,$27,$0C,$09,$02,$02,$02,$1D,$22,$04,$22,$13,$22,$13,$16
    .byte $04,$17,$20,$21,$02,$02,$02,$02,$1B,$25,$26,$13,$07,$07,$16,$13
    .byte $07,$18,$23,$24,$02,$02,$02,$02,$02,$83,$22,$04,$22,$1A,$13,$1C
    .byte $17,$10,$02,$02,$02,$02,$02,$02,$02,$1B,$07,$13,$07,$13,$07,$84
    .byte $04,$14,$0A,$0B,$0C,$09,$02,$02,$02,$1D,$22,$04,$22,$04,$22,$26
    .byte $04,$18,$11,$12,$02,$02,$02,$02,$09,$1B,$25,$26,$26,$13,$22,$04
    .byte $17,$10,$02,$02,$02,$02,$02,$02,$02,$0D,$84,$13,$22,$04,$22,$26
    .byte $04,$14,$02,$02,$02,$02,$02,$02,$02,$03,$26,$04,$26,$13,$26,$26
    .byte $04,$27,$02,$02,$02,$02,$02,$02,$85,$22,$04,$26,$22,$04,$22,$16
    .byte $17,$86,$02,$02,$02,$02,$02,$02,$87,$88,$26,$13,$04,$26,$07,$13
B010_99F3:
; data region $0219F3-$0219FF (map): bank 010 $99F3-$99FF: first 13 metatile numbers of row 0 of map screen 6 ($99F3, screen row 6 of the table $93B3) of map 8; Air War scrolls map 8 upward without end: AirWarInitScreen starts the camera at screen row $1F ($A08A-$A08E), wave command $23 sets MapSpeedY to $FF ($B3A4; only pause sets it back to 0, $A146) and SubGameNumber bit 7 (set at $A008) makes UpdateMapScroll wrap the screen row ($CCDF-$CCED, $CD13), so every row of the screen table $93B3 is drawn in turn by the edge builders through GetMapMetatile $CA39-$CA44
    .byte $07,$08,$0C,$02,$02,$02,$02,$0A,$0B,$15,$26,$04,$26,$22,$22,$04
    .byte $04,$10,$02,$02,$02,$02,$02,$11,$12,$81,$84,$26,$04,$26,$25,$26
    .byte $04,$01,$02,$02,$02,$02,$02,$02,$02,$03,$26,$22,$04,$22,$22,$04
    .byte $07,$27,$02,$02,$02,$02,$02,$02,$02,$15,$04,$25,$26,$04,$26,$26
    .byte $17,$86,$0A,$0B,$02,$02,$02,$02,$02,$81,$26,$22,$22,$26,$04,$26
    .byte $07,$08,$11,$12,$02,$02,$02,$02,$02,$19,$1A,$84,$26,$04,$26,$16
    .byte $04,$10,$02,$02,$02,$02,$02,$02,$02,$89,$15,$26,$22,$26,$04,$13
    .byte $04,$01,$02,$02,$02,$02,$02,$02,$02,$02,$19,$1A,$26,$22,$22,$04
    .byte $07,$27,$02,$02,$02,$02,$02,$02,$02,$02,$89,$15,$22,$26,$25,$26
    .byte $04,$10,$02,$02,$02,$20,$21,$02,$02,$02,$02,$19,$1A,$22,$26,$22
    .byte $07,$08,$02,$02,$02,$23,$24,$09,$02,$02,$02,$89,$15,$26,$22,$22
    .byte $27,$02,$02,$02,$02,$02,$02,$02,$02,$02,$0A,$0B,$19,$1A,$84,$26
    .byte $08,$02,$02,$02,$02,$02,$02,$02,$02,$02,$11,$12,$89,$15,$26,$22
    .byte $02,$20,$21,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$89,$15,$26
    .byte $02,$23,$24,$09,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$89,$15
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
B010_9AF3:
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$20,$21,$20,$21,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$23,$24,$23,$24,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$0A,$0B,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$11,$12,$09,$02,$02,$02,$02
    .byte $02,$02,$02,$0A,$0B,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$11,$12,$09,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$0C,$09,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$0C,$09
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$0A,$0B
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$11,$12
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$0C,$09,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$20,$21,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$23,$24,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $00,$00,$8A,$8B,$8C,$8D,$00,$8E,$8F,$90,$91,$92,$93,$94,$00
; data region $021C02-$021CE2 (unused): bank 010 $9C02-$9CE2: bytes of a ninth 256-byte map screen $9BF3-$9CF2 (16 rows of 16 metatile numbers, the map-screen format GetMapMetatile reads) stored after the eight screens of map 8: the 32-entry screen table $93B3 lists only $93F3-$9AF3, no other word in bank 010 gives $9BF3, and the screen uses metatile 0 and metatiles 138-148, which no listed screen uses; no recording reads these bytes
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
    .byte $00,$00,$00,$00,$00,$00,$01,$02,$07,$08,$00,$03,$04,$09,$0A,$01
    .byte $05,$06,$0B,$0C,$00,$0D,$0E,$11,$12,$02,$09,$0A,$02,$04,$01,$0F
    .byte $10,$13,$14,$02,$14,$10,$10,$14,$02,$15,$0A,$1C,$04,$01,$03,$04
    .byte $1D,$0A,$01,$0A,$09,$1E,$1F,$01,$0A,$09,$20,$21,$01,$16,$17,$22
    .byte $23,$01,$0A,$18,$09,$24,$01,$19,$1A,$13,$14,$02,$1B,$12,$0D,$0E
    .byte $02,$25,$0A,$2A,$2B,$01,$26,$27,$2C,$2D,$01,$28,$29,$2E,$2F,$01
    .byte $11,$12,$30,$31,$02,$32,$33,$36,$37,$00,$0B,$34,$38,$0B,$00,$11
    .byte $35,$0D,$0E,$02,$39,$3A,$39,$3A,$02,$3B,$15,$3E,$3F,$00,$0A,$3C
    .byte $04,$40,$01,$3D,$10,$13,$14,$02,$0A,$0B,$04,$38,$01,$11,$35,$13
    .byte $14,$02,$0A,$41,$09,$24,$01,$0F,$10,$42,$14,$02,$3D,$10,$13,$35
    .byte $02,$43,$44,$47,$48,$01,$45,$46,$49,$4A,$01,$13,$14,$0F,$10,$02
    .byte $4B,$4C,$4F,$50,$01,$4D,$4E,$51,$52,$01,$13,$14,$13,$14,$02,$30
    .byte $31,$53,$54,$02,$55,$1C,$15,$58,$00,$56,$57,$59,$00,$00,$03,$5A
    .byte $09,$03,$01,$5B,$57,$5C,$00,$00,$0A,$09,$5D,$5E,$01,$0A,$09,$5F
    .byte $60,$01,$61,$62,$66,$00,$00,$63,$64,$00,$00,$00,$65,$0A,$67,$68
    .byte $01,$69,$6A,$6F,$6F,$03,$6B,$6C,$6F,$6F,$03,$6D,$6E,$70,$6D,$03
    .byte $65,$0A,$71,$68,$01,$6F,$6F,$6F,$72,$03,$6F,$72,$6F,$73,$03,$6F
    .byte $72,$6F,$6F,$03,$6F,$6F,$72,$6F,$03,$6F,$70,$73,$6F,$03,$6F,$73
    .byte $6F,$6F,$03,$73,$6F,$6F,$6F,$03,$6F,$74,$6F,$6F,$03,$72,$70,$79
    .byte $7A,$03,$75,$76,$7B,$7C,$03,$77,$78,$7D,$7E,$01,$6F,$72,$74,$79
    .byte $03,$6F,$6F,$6F,$74,$03,$72,$6F,$79,$6F,$03,$7F,$00,$82,$83,$03
    .byte $80,$81,$84,$85,$01,$70,$75,$6F,$7B,$03,$86,$87,$88,$89,$01,$6F
    .byte $6F,$74,$79,$03,$74,$8A,$8D,$8E,$03,$00,$8B,$00,$8F,$00,$8C,$03
    .byte $90,$09,$01,$6F,$6F,$6F,$6F,$03,$91,$00,$70,$93,$03,$92,$81,$94
    .byte $95,$01,$6F,$70,$6F,$6F,$03,$96,$73,$7A,$6F,$03,$74,$79,$6F,$73
    .byte $03,$6F,$73,$6F,$72,$03,$97,$98,$98,$99,$03,$6F,$9A,$6F,$9F,$03
    .byte $9B,$9C,$00,$A0,$03,$9D,$9E,$A1,$A2,$03,$8C,$A3,$90,$09,$01,$6F
    .byte $72,$74,$6F,$03,$A4,$03,$A5,$09,$01,$74,$8A,$6F,$A7,$03,$00,$8B
    .byte $00,$A8,$00,$A6,$03,$A9,$09,$01,$6F,$6F,$6F,$AC,$03,$AA,$98,$AD
    .byte $AE,$03,$99,$AB,$AF,$B0,$01,$73,$6F,$6F,$AC,$03,$97,$98,$98,$B3
    .byte $03,$B1,$B2,$AF,$0A,$01,$A3,$09,$09,$03,$01,$7A,$6F,$6F,$6F,$03
    .byte $7A,$6F,$6F,$97,$03,$B1,$B2,$AB,$0A,$01,$A3,$04,$09,$03,$01,$B1
    .byte $AB,$AF,$B0,$01,$73,$6F,$7A,$6F,$03,$6F,$B4,$6F,$6F,$03,$AA,$98
    .byte $B5,$B6,$03,$6F,$73,$74,$79,$03,$6F,$B7,$6F,$BA,$03,$B8,$B9,$BB
    .byte $BC,$03,$AB,$04,$BD,$0A,$01,$6F,$BE,$6F,$C1,$03,$00,$BF,$C2,$C3
    .byte $03,$C0,$03,$C4,$09,$01,$6F,$6F,$6F,$B7,$03,$C5,$C6,$B8,$B9,$03
    .byte $C7,$C8,$C9,$09,$01,$CA,$BA,$6F,$CC,$03,$BB,$BC,$00,$CD,$00,$CB
    .byte $03,$CE,$03,$01,$6F,$CF,$6F,$D2,$03,$00,$D0,$00,$D3,$00,$D1,$09
    .byte $D4,$03,$01,$BB,$D5,$00,$CD,$00,$81,$09,$CE,$03,$01,$A4,$03,$A5
    .byte $0A,$01,$C8,$04,$09,$0A,$01
; data region $021F69-$021FA4 (map): bank 010 $9F69-$9FA4: metatiles 126-137 (5 bytes each: four tiles and the attribute) of the metatile table $9CF3 of map 8 (header +12), read by GetMapMetatile $CA44-$CA7E at $9CF3 + 5 * number; only map screens 4-6 use them (screen rows 4-6, reached as the map scrolls: Air War scrolls map 8 upward without end: AirWarInitScreen starts the camera at screen row $1F ($A08A-$A08E), wave command $23 sets MapSpeedY to $FF ($B3A4; only pause sets it back to 0, $A146) and SubGameNumber bit 7 (set at $A008) makes UpdateMapScroll wrap the screen row ($CCDF-$CCED, $CD13), so every row of the screen table $93B3 is drawn in turn by the edge builders through GetMapMetatile $CA39-$CA44)
    .byte $D6,$D7,$D7,$D8,$00,$0A,$03,$04,$D9,$01,$00,$1A,$13,$14,$02,$DA
    .byte $DB,$DC,$DD,$00,$30,$31,$0D,$0E,$02,$DE,$DF,$5C,$0B,$00,$0F,$10
    .byte $11,$35,$02,$0A,$05,$04,$0B,$01,$1C,$0A,$02,$04,$01,$0A,$38,$04
    .byte $5C,$01,$13,$14,$19,$10,$02,$0A,$5C,$04,$0A,$01
; data region $021FA5-$021FDB (unused): bank 010 $9FA5-$9FDB: metatiles 138-148 of the metatile table $9CF3 of map 8 (5 bytes each, the format GetMapMetatile reads): only the unlisted screen $9BF3 uses these numbers, none of the 32 screens in the table $93B3 does, so they are never read
    .byte $E0,$E1,$00,$00,$03,$00,$E2,$00,$00,$00,$E2,$E2,$00,$00,$00,$E2
    .byte $00,$00,$00,$00,$E3,$E4,$00,$00,$03,$00,$E5,$00,$00,$01,$E6,$E7
    .byte $00,$00,$01,$E8,$E9,$00,$00,$01,$EA,$EB,$00,$00,$01,$EC,$ED,$00
    .byte $00,$01,$EE,$00,$00,$00,$01
B010_9FDC:
    .byte $0E,$1B,$18,$28,$0E,$19,$18,$28,$0E,$2B,$1B,$0A,$0E,$21,$18,$03
    .byte $FF
; data region $021FED-$021FED (unused): bank 010 $9FED-$9FED: second $FF after the empty object list $9FEC of map 8 (map record 8 at $C137: +4/+5 = $9FEC, +6/+7 = $9FED, a word nothing reads): SpawnMapObjects $D121-$D127 returns at the first $FF, so this byte is never read
    .byte $FF
; data region $021FEE-$021FFF (other): bank 010 $9FEE-$9FFF: $00 fill after the object list of map 8 to the end of bank 010
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00
