; Shared engine (10 games) -- bank $017, file $02E000-$02FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 5065, graphics 0, untouched 3127
.segment "BANK_017"

Bank017 = *                  ; bank start, for the .assert lines below
    .byte $07
    .assert * - Bank017 = SpriteFrames - $8000, error, "SpriteFrames must stay at $8001: code reads it there in every bank mapped at $8000 (data/banks)"
    .addr B017_80A5             ; 8001
    .addr B017_80C9             ; 8003
    .addr B017_80ED             ; 8005
    .addr B017_8111             ; 8007
    .addr B017_8135             ; 8009
    .addr B017_8159             ; 800B
    .addr B017_817D             ; 800D
    .addr B017_81A1             ; 800F
    .addr B017_81C5             ; 8011
    .addr B017_81E9             ; 8013
    .addr B017_820D             ; 8015
    .addr B017_8231             ; 8017
    .addr B017_8255             ; 8019
    .addr B017_8279             ; 801B
    .addr B017_829D             ; 801D
    .addr B017_82C1             ; 801F
    .addr B017_82E5             ; 8021
    .addr B017_8309             ; 8023
    .addr B017_832D             ; 8025
    .addr B017_8351             ; 8027
    .addr B017_8375             ; 8029
    .addr B017_8399             ; 802B
    .addr B017_83BD             ; 802D
    .addr B017_83E1             ; 802F
    .addr B017_8405             ; 8031
    .addr B017_8429             ; 8033
    .addr B017_8449             ; 8035
    .addr B017_846D             ; 8037
    .addr B017_848D             ; 8039
    .addr B017_84B1             ; 803B
    .addr B017_84D1             ; 803D
    .addr B017_84F5             ; 803F
    .addr B017_8515             ; 8041
    .addr B017_8539             ; 8043
    .addr B017_855D             ; 8045
    .addr B017_8581             ; 8047
    .addr B017_85A5             ; 8049
    .addr B017_85C9             ; 804B
    .addr B017_85ED             ; 804D
    .addr B017_8611             ; 804F
    .addr B017_8635             ; 8051
    .addr B017_8691             ; 8053
    .addr B017_86FD             ; 8055
    .addr B017_876D             ; 8057
    .addr B017_87C9             ; 8059
    .addr B017_8835             ; 805B
    .addr B017_88A5             ; 805D
    .addr B017_8901             ; 805F
    .addr B017_896D             ; 8061
    .addr B017_89DD             ; 8063
    .addr B017_8A39             ; 8065
    .addr B017_8AA5             ; 8067
    .addr B017_8B15             ; 8069
    .addr B017_8B3D             ; 806B
    .addr B017_8B55             ; 806D
    .addr B017_8B6D             ; 806F
    .addr B017_8B85             ; 8071
    .addr B017_8B9D             ; 8073
    .addr B017_8BB5             ; 8075
    .addr B017_8BCD             ; 8077
    .addr B017_8BE5             ; 8079
    .addr B017_8BFD             ; 807B
    .addr B017_8C15             ; 807D
    .addr B017_8C2D             ; 807F
    .addr B017_8C61             ; 8081
    .addr B017_8C8D             ; 8083
    .addr B017_8CB5             ; 8085
    .addr B017_8CE5             ; 8087
    .addr B017_8D29             ; 8089
    .addr B017_8D45             ; 808B
    .addr B017_8D61             ; 808D
    .addr B017_8D7D             ; 808F
    .addr B017_8D9D             ; 8091
    .addr B017_8DB9             ; 8093
    .addr B017_8DD1             ; 8095
    .byte $50,$06
    .addr B017_8E39             ; 8099
    .addr B017_8E61             ; 809B
    .addr B017_8E85             ; 809D
    .addr B017_8EA5             ; 809F
    .addr B017_8EC9             ; 80A1
    .addr B017_8EED             ; 80A3
B017_80A5:
; data region $02E0A5-$02E0B6 (sprite): bytes +$00-+$11 of the header of sprite frame 0 of bank 017 (pointer $80A5 at $8001 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $80C9): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 80A7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E0B7-$02E0B7 (unused): byte +$12 of sprite frame 0 (pointer $80A5 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$04,$F8,$F8,$00,$00,$F8,$00,$01,$00,$00,$F8,$02,$00,$00,$00
    .byte $03,$00
B017_80C9:
; data region $02E0C9-$02E0DA (sprite): bytes +$00-+$11 of the header of sprite frame 1 of bank 017 (pointer $80C9 at $8003 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $80ED): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 80CB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E0DB-$02E0DB (unused): byte +$12 of sprite frame 1 (pointer $80C9 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$04,$F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00,$00,$00
    .byte $07,$00
B017_80ED:
; data region $02E0ED-$02E0FE (sprite): bytes +$00-+$11 of the header of sprite frame 2 of bank 017 (pointer $80ED at $8005 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $8111): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 80EF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E0FF-$02E0FF (unused): byte +$12 of sprite frame 2 (pointer $80ED in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$04,$F8,$F8,$08,$00,$F8,$00,$09,$00,$00,$F8,$0A,$00,$00,$00
    .byte $0B,$00
B017_8111:
; data region $02E111-$02E122 (sprite): bytes +$00-+$11 of the header of sprite frame 3 of bank 017 (pointer $8111 at $8007 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $8135): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8113
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E123-$02E123 (unused): byte +$12 of sprite frame 3 (pointer $8111 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$04,$F8,$F8,$0C,$00,$F8,$00,$0D,$00,$00,$F8,$0E,$00,$00,$00
    .byte $0F,$00
B017_8135:
; data region $02E135-$02E146 (sprite): bytes +$00-+$11 of the header of sprite frame 4 of bank 017 (pointer $8135 at $8009 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $8159): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8137
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E147-$02E147 (unused): byte +$12 of sprite frame 4 (pointer $8135 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$04,$F8,$F8,$02,$80,$F8,$00,$03,$80,$00,$F8,$00,$80,$00,$00
    .byte $01,$80
B017_8159:
; data region $02E159-$02E16A (sprite): bytes +$00-+$11 of the header of sprite frame 5 of bank 017 (pointer $8159 at $800B in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $817D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 815B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E16B-$02E16B (unused): byte +$12 of sprite frame 5 (pointer $8159 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$04,$F8,$F8,$06,$80,$F8,$00,$07,$80,$00,$F8,$04,$80,$00,$00
    .byte $05,$80
B017_817D:
; data region $02E17D-$02E18E (sprite): bytes +$00-+$11 of the header of sprite frame 6 of bank 017 (pointer $817D at $800D in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $81A1): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 817F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E18F-$02E18F (unused): byte +$12 of sprite frame 6 (pointer $817D in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$04,$F8,$F8,$09,$40,$F8,$00,$08,$40,$00,$F8,$0B,$40,$00,$00
    .byte $0A,$40
B017_81A1:
; data region $02E1A1-$02E1B2 (sprite): bytes +$00-+$11 of the header of sprite frame 7 of bank 017 (pointer $81A1 at $800F in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $81C5): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 81A3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E1B3-$02E1B3 (unused): byte +$12 of sprite frame 7 (pointer $81A1 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$04,$F8,$F8,$0D,$40,$F8,$00,$0C,$40,$00,$F8,$0F,$40,$00,$00
    .byte $0E,$40
B017_81C5:
; data region $02E1C5-$02E1D6 (sprite): bytes +$00-+$11 of the header of sprite frame 8 of bank 017 (pointer $81C5 at $8011 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $81E9): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00,$00,$00,$00,$00
    .addr B017_8D25             ; 81CD
    .byte $08,$08,$08,$08,$08,$08,$08,$08
; data region $02E1D7-$02E1D7 (unused): byte +$12 of sprite frame 8 (pointer $81C5 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E1D8-$02E1E8 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 8 of bank 017 (pointer $81C5 at $8011 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $81E9), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$10,$03,$F8,$00,$10,$43,$00,$F8,$11,$03,$00,$00,$11
    .byte $43
B017_81E9:
; data region $02E1E9-$02E1FA (sprite): bytes +$00-+$11 of the header of sprite frame 9 of bank 017 (pointer $81E9 at $8013 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $820D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00,$00,$00,$00,$00
    .addr B017_8D25             ; 81F1
    .byte $08,$08,$08,$08,$08,$08,$08,$08
; data region $02E1FB-$02E1FB (unused): byte +$12 of sprite frame 9 (pointer $81E9 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E1FC-$02E20C (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 9 of bank 017 (pointer $81E9 at $8013 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $820D), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$12,$03,$F8,$00,$12,$43,$00,$F8,$13,$03,$00,$00,$13
    .byte $43
B017_820D:
; data region $02E20D-$02E21E (sprite): bytes +$00-+$11 of the header of sprite frame 10 of bank 017 (pointer $820D at $8015 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $8231): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00,$00,$00,$00,$00
    .addr B017_8D25             ; 8215
    .byte $08,$08,$08,$08,$08,$08,$08,$08
; data region $02E21F-$02E21F (unused): byte +$12 of sprite frame 10 (pointer $820D in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E220-$02E230 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 10 of bank 017 (pointer $820D at $8015 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $8231), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$14,$03,$F8,$00,$15,$03,$00,$F8,$14,$83,$00,$00,$15
    .byte $83
B017_8231:
; data region $02E231-$02E242 (sprite): bytes +$00-+$11 of the header of sprite frame 11 of bank 017 (pointer $8231 at $8017 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $8255): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00,$00,$00,$00,$00
    .addr B017_8D25             ; 8239
    .byte $08,$08,$08,$08,$08,$08,$08,$08
; data region $02E243-$02E243 (unused): byte +$12 of sprite frame 11 (pointer $8231 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E244-$02E254 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 11 of bank 017 (pointer $8231 at $8017 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $8255), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$16,$03,$F8,$00,$17,$03,$00,$F8,$16,$83,$00,$00,$17
    .byte $83
B017_8255:
; data region $02E255-$02E266 (sprite): bytes +$00-+$11 of the header of sprite frame 12 of bank 017 (pointer $8255 at $8019 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $8279): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00,$00,$00,$00,$00
    .addr B017_8D25             ; 825D
    .byte $08,$08,$08,$08,$08,$08,$08,$08
; data region $02E267-$02E267 (unused): byte +$12 of sprite frame 12 (pointer $8255 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E268-$02E278 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 12 of bank 017 (pointer $8255 at $8019 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $8279), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$11,$83,$F8,$00,$11,$C3,$00,$F8,$10,$83,$00,$00,$10
    .byte $C3
B017_8279:
; data region $02E279-$02E28A (sprite): bytes +$00-+$11 of the header of sprite frame 13 of bank 017 (pointer $8279 at $801B in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $829D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00,$00,$00,$00,$00
    .addr B017_8D25             ; 8281
    .byte $08,$08,$08,$08,$08,$08,$08,$08
; data region $02E28B-$02E28B (unused): byte +$12 of sprite frame 13 (pointer $8279 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E28C-$02E29C (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 13 of bank 017 (pointer $8279 at $801B in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $829D), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$13,$83,$F8,$00,$13,$C3,$00,$F8,$12,$83,$00,$00,$12
    .byte $C3
B017_829D:
; data region $02E29D-$02E2AE (sprite): bytes +$00-+$11 of the header of sprite frame 14 of bank 017 (pointer $829D at $801D in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $82C1): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00,$00,$00,$00,$00
    .addr B017_8D25             ; 82A5
    .byte $08,$08,$08,$08,$08,$08,$08,$08
; data region $02E2AF-$02E2AF (unused): byte +$12 of sprite frame 14 (pointer $829D in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E2B0-$02E2C0 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 14 of bank 017 (pointer $829D at $801D in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $82C1), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$15,$43,$F8,$00,$14,$43,$00,$F8,$15,$C3,$00,$00,$14
    .byte $C3
B017_82C1:
; data region $02E2C1-$02E2D2 (sprite): bytes +$00-+$11 of the header of sprite frame 15 of bank 017 (pointer $82C1 at $801F in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $82E5): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00,$00,$00,$00,$00
    .addr B017_8D25             ; 82C9
    .byte $08,$08,$08,$08,$08,$08,$08,$08
; data region $02E2D3-$02E2D3 (unused): byte +$12 of sprite frame 15 (pointer $82C1 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E2D4-$02E2E4 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 15 of bank 017 (pointer $82C1 at $801F in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$0000/$0000/$8D25, 4 pieces, ending at $82E5), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$17,$43,$F8,$00,$16,$43,$00,$F8,$17,$C3,$00,$00,$16
    .byte $C3
B017_82E5:
; data region $02E2E5-$02E2F6 (sprite): bytes +$00-+$11 of the header of sprite frame 16 of bank 017 (pointer $82E5 at $8021 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $8309): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00
    .addr B017_8D1D             ; 82E9
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E2F7-$02E2F7 (unused): byte +$12 of sprite frame 16 (pointer $82E5 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E2F8-$02E308 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 16 of bank 017 (pointer $82E5 at $8021 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $8309), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$18,$01,$F8,$00,$19,$01,$00,$F8,$1A,$01,$00,$00,$1B
    .byte $01
B017_8309:
; data region $02E309-$02E31A (sprite): bytes +$00-+$11 of the header of sprite frame 17 of bank 017 (pointer $8309 at $8023 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $832D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00
    .addr B017_8D1D             ; 830D
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E31B-$02E31B (unused): byte +$12 of sprite frame 17 (pointer $8309 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E31C-$02E32C (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 17 of bank 017 (pointer $8309 at $8023 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $832D), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$1C,$01,$F8,$00,$1D,$01,$00,$F8,$1E,$01,$00,$00,$1F
    .byte $01
B017_832D:
; data region $02E32D-$02E33E (sprite): bytes +$00-+$11 of the header of sprite frame 18 of bank 017 (pointer $832D at $8025 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $8351): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00
    .addr B017_8D1D             ; 8331
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E33F-$02E33F (unused): byte +$12 of sprite frame 18 (pointer $832D in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E340-$02E350 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 18 of bank 017 (pointer $832D at $8025 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $8351), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$20,$01,$F8,$00,$21,$01,$00,$F8,$22,$01,$00,$00,$23
    .byte $01
B017_8351:
; data region $02E351-$02E362 (sprite): bytes +$00-+$11 of the header of sprite frame 19 of bank 017 (pointer $8351 at $8027 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $8375): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00
    .addr B017_8D1D             ; 8355
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E363-$02E363 (unused): byte +$12 of sprite frame 19 (pointer $8351 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E364-$02E374 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 19 of bank 017 (pointer $8351 at $8027 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $8375), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$24,$01,$F8,$00,$25,$01,$00,$F8,$26,$01,$00,$00,$27
    .byte $01
B017_8375:
; data region $02E375-$02E386 (sprite): bytes +$00-+$11 of the header of sprite frame 20 of bank 017 (pointer $8375 at $8029 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $8399): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00
    .addr B017_8D1D             ; 8379
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E387-$02E387 (unused): byte +$12 of sprite frame 20 (pointer $8375 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E388-$02E398 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 20 of bank 017 (pointer $8375 at $8029 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $8399), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$1A,$81,$F8,$00,$1B,$81,$00,$F8,$18,$81,$00,$00,$19
    .byte $81
B017_8399:
; data region $02E399-$02E3AA (sprite): bytes +$00-+$11 of the header of sprite frame 21 of bank 017 (pointer $8399 at $802B in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $83BD): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00
    .addr B017_8D1D             ; 839D
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E3AB-$02E3AB (unused): byte +$12 of sprite frame 21 (pointer $8399 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E3AC-$02E3BC (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 21 of bank 017 (pointer $8399 at $802B in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $83BD), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$1E,$81,$F8,$00,$1F,$81,$00,$F8,$1C,$81,$00,$00,$1D
    .byte $81
B017_83BD:
; data region $02E3BD-$02E3CE (sprite): bytes +$00-+$11 of the header of sprite frame 22 of bank 017 (pointer $83BD at $802D in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $83E1): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00
    .addr B017_8D1D             ; 83C1
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E3CF-$02E3CF (unused): byte +$12 of sprite frame 22 (pointer $83BD in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E3D0-$02E3E0 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 22 of bank 017 (pointer $83BD at $802D in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $83E1), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$21,$41,$F8,$00,$20,$41,$00,$F8,$23,$41,$00,$00,$22
    .byte $41
B017_83E1:
; data region $02E3E1-$02E3F2 (sprite): bytes +$00-+$11 of the header of sprite frame 23 of bank 017 (pointer $83E1 at $802F in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $8405): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04,$00,$00
    .addr B017_8D1D             ; 83E5
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E3F3-$02E3F3 (unused): byte +$12 of sprite frame 23 (pointer $83E1 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E3F4-$02E404 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 23 of bank 017 (pointer $83E1 at $802F in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $0000/$8D1D/$0000/$0000, 4 pieces, ending at $8405), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$25,$41,$F8,$00,$24,$41,$00,$F8,$27,$41,$00,$00,$26
    .byte $41
B017_8405:
; data region $02E405-$02E416 (sprite): bytes +$00-+$11 of the header of sprite frame 24 of bank 017 (pointer $8405 at $8031 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$8D21/$0000, 4 pieces, ending at $8429): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8407
    .byte $00,$00
    .addr B017_8D21             ; 840B
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E417-$02E417 (unused): byte +$12 of sprite frame 24 (pointer $8405 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$04,$F8,$F8,$28,$02,$F8,$00,$29,$02,$00,$F8,$2A,$02,$00,$00
    .byte $2B,$00
B017_8429:
; data region $02E429-$02E43A (sprite): bytes +$00-+$11 of the header of sprite frame 25 of bank 017 (pointer $8429 at $8033 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$8D21/$0000, 3 pieces, ending at $8449): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 842B
    .byte $00,$00
    .addr B017_8D21             ; 842F
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E43B-$02E43B (unused): byte +$12 of sprite frame 25 (pointer $8429 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$03,$F8,$F8,$2C,$02,$F8,$00,$2D,$02,$00,$F8,$2E,$02
B017_8449:
; data region $02E449-$02E45A (sprite): bytes +$00-+$11 of the header of sprite frame 26 of bank 017 (pointer $8449 at $8035 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$8D21/$0000, 4 pieces, ending at $846D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 844B
    .byte $00,$00
    .addr B017_8D21             ; 844F
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E45B-$02E45B (unused): byte +$12 of sprite frame 26 (pointer $8449 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E45C-$02E46C (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 26 of bank 017 (pointer $8449 at $8035 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$8D21/$0000, 4 pieces, ending at $846D), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$2F,$02,$F8,$00,$30,$02,$00,$F8,$31,$00,$00,$00,$32
    .byte $02
B017_846D:
; data region $02E46D-$02E47E (sprite): bytes +$00-+$11 of the header of sprite frame 27 of bank 017 (pointer $846D at $8037 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$8D21/$0000, 3 pieces, ending at $848D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 846F
    .byte $00,$00
    .addr B017_8D21             ; 8473
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E47F-$02E47F (unused): byte +$12 of sprite frame 27 (pointer $846D in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E480-$02E48C (sprite): bytes +$13-+$1F (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 27 of bank 017 (pointer $846D at $8037 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$8D21/$0000, 3 pieces, ending at $848D), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $03,$F8,$F8,$33,$02,$F8,$00,$34,$02,$00,$00,$35,$02
B017_848D:
; data region $02E48D-$02E49E (sprite): bytes +$00-+$11 of the header of sprite frame 28 of bank 017 (pointer $848D at $8039 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$8D21/$0000, 4 pieces, ending at $84B1): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 848F
    .byte $00,$00
    .addr B017_8D21             ; 8493
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E49F-$02E49F (unused): byte +$12 of sprite frame 28 (pointer $848D in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E4A0-$02E4B0 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 28 of bank 017 (pointer $848D at $8039 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$8D21/$0000, 4 pieces, ending at $84B1), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$2A,$82,$F8,$00,$2B,$80,$00,$F8,$28,$82,$00,$00,$29
    .byte $82
B017_84B1:
; data region $02E4B1-$02E4C2 (sprite): bytes +$00-+$11 of the header of sprite frame 29 of bank 017 (pointer $84B1 at $803B in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$8D21/$0000, 3 pieces, ending at $84D1): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 84B3
    .byte $00,$00
    .addr B017_8D21             ; 84B7
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E4C3-$02E4C3 (unused): byte +$12 of sprite frame 29 (pointer $84B1 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E4C4-$02E4D0 (sprite): bytes +$13-+$1F (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 29 of bank 017 (pointer $84B1 at $803B in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$8D21/$0000, 3 pieces, ending at $84D1), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $03,$F8,$F8,$2E,$82,$00,$F8,$2C,$82,$00,$00,$2D,$82
B017_84D1:
; data region $02E4D1-$02E4E2 (sprite): bytes +$00-+$11 of the header of sprite frame 30 of bank 017 (pointer $84D1 at $803D in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$8D21/$0000, 4 pieces, ending at $84F5): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 84D3
    .byte $00,$00
    .addr B017_8D21             ; 84D7
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E4E3-$02E4E3 (unused): byte +$12 of sprite frame 30 (pointer $84D1 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E4E4-$02E4F4 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 30 of bank 017 (pointer $84D1 at $803D in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$8D21/$0000, 4 pieces, ending at $84F5), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$30,$42,$F8,$00,$2F,$42,$00,$F8,$32,$42,$00,$00,$31
    .byte $40
B017_84F5:
; data region $02E4F5-$02E506 (sprite): bytes +$00-+$11 of the header of sprite frame 31 of bank 017 (pointer $84F5 at $803F in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$8D21/$0000, 3 pieces, ending at $8515): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 84F7
    .byte $00,$00
    .addr B017_8D21             ; 84FB
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E507-$02E507 (unused): byte +$12 of sprite frame 31 (pointer $84F5 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E508-$02E514 (sprite): bytes +$13-+$1F (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 31 of bank 017 (pointer $84F5 at $803F in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$8D21/$0000, 3 pieces, ending at $8515), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $03,$F8,$F8,$34,$42,$F8,$00,$33,$42,$00,$F8,$35,$42
B017_8515:
; data region $02E515-$02E526 (sprite): bytes +$00-+$11 of the header of sprite frame 32 of bank 017 (pointer $8515 at $8041 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $8539): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8517
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E527-$02E527 (unused): byte +$12 of sprite frame 32 (pointer $8515 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$04,$F8,$F8,$36,$00,$F8,$00,$36,$40,$00,$F8,$37,$00,$00,$00
    .byte $37,$40
B017_8539:
; data region $02E539-$02E54A (sprite): bytes +$00-+$11 of the header of sprite frame 33 of bank 017 (pointer $8539 at $8043 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $855D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 853B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E54B-$02E54B (unused): byte +$12 of sprite frame 33 (pointer $8539 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$04,$F8,$F8,$38,$00,$F8,$00,$38,$40,$00,$F8,$39,$00,$00,$00
    .byte $39,$40
B017_855D:
; data region $02E55D-$02E56E (sprite): bytes +$00-+$11 of the header of sprite frame 34 of bank 017 (pointer $855D at $8045 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $8581): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 855F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E56F-$02E56F (unused): byte +$12 of sprite frame 34 (pointer $855D in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E570-$02E580 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 34 of bank 017 (pointer $855D at $8045 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $8581), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$3A,$00,$F8,$00,$3B,$00,$00,$F8,$3A,$80,$00,$00,$3B
    .byte $80
B017_8581:
; data region $02E581-$02E592 (sprite): bytes +$00-+$11 of the header of sprite frame 35 of bank 017 (pointer $8581 at $8047 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $85A5): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8583
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E593-$02E593 (unused): byte +$12 of sprite frame 35 (pointer $8581 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E594-$02E5A4 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 35 of bank 017 (pointer $8581 at $8047 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $85A5), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$3C,$00,$F8,$00,$3D,$00,$00,$F8,$3C,$80,$00,$00,$3D
    .byte $80
B017_85A5:
; data region $02E5A5-$02E5B6 (sprite): bytes +$00-+$11 of the header of sprite frame 36 of bank 017 (pointer $85A5 at $8049 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $85C9): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 85A7
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E5B7-$02E5B7 (unused): byte +$12 of sprite frame 36 (pointer $85A5 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E5B8-$02E5C8 (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 36 of bank 017 (pointer $85A5 at $8049 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $85C9), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$37,$80,$F8,$00,$37,$C0,$00,$F8,$36,$80,$00,$00,$36
    .byte $C0
B017_85C9:
; data region $02E5C9-$02E5DA (sprite): bytes +$00-+$11 of the header of sprite frame 37 of bank 017 (pointer $85C9 at $804B in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $85ED): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 85CB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E5DB-$02E5DB (unused): byte +$12 of sprite frame 37 (pointer $85C9 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E5DC-$02E5EC (sprite): bytes +$13-+$23 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 37 of bank 017 (pointer $85C9 at $804B in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $85ED), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$39,$80,$F8,$00,$39,$C0,$00,$F8,$38,$80,$00,$00,$38
    .byte $C0
B017_85ED:
; data region $02E5ED-$02E5FE (sprite): bytes +$00-+$11 of the header of sprite frame 38 of bank 017 (pointer $85ED at $804D in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $8611): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 85EF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02E5FF-$02E5FF (unused): byte +$12 of sprite frame 38 (pointer $85ED in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02E600-$02E60F (sprite): bytes +$13-+$22 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 38 of bank 017 (pointer $85ED at $804D in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$0000, 4 pieces, ending at $8611), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $04,$F8,$F8,$3B,$40,$F8,$00,$3A,$40,$00,$F8,$3B,$C0,$00,$00,$3A
    .byte $C0
B017_8611:
    .byte $C0,$04
    .addr B017_8D19             ; 8613
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$CE,$04
    .byte $F8,$F8,$3D,$40,$F8,$00,$3C,$40,$00,$F8,$3D,$C0,$00,$00,$3C,$C0
B017_8635:
    .byte $C0,$04
    .addr B017_8D19             ; 8637
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 863D
    .byte $0B,$08,$25,$18,$0B,$08,$25,$18,$CE,$12,$F5,$F8,$3E,$03,$F5,$00
    .byte $3F,$03,$F5,$08,$40,$03,$F5,$10,$41,$03,$FD,$F8,$42,$03,$FD,$00
    .byte $43,$03,$FD,$08,$44,$03,$FD,$10,$45,$03,$05,$F8,$46,$03,$05,$00
    .byte $47,$03,$05,$08,$48,$03,$05,$10,$49,$03,$0D,$F8,$4A,$03,$0D,$00
    .byte $4B,$03,$0D,$08,$4C,$03,$0D,$10,$4D,$03,$15,$08,$4E,$03,$15,$10
    .byte $4F,$03
B017_8691:
; data region $02E691-$02E6A2 (sprite): bytes +$00-+$11 of the header of sprite frame 41 of bank 017 (pointer $8691 at $8053 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 22 pieces, ending at $86FD): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8693
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8699
    .byte $0E,$07,$22,$21,$0E,$07,$22,$21
; data region $02E6A3-$02E6A3 (unused): byte +$12 of sprite frame 41 (pointer $8691 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$16,$F2,$F9,$50,$03,$F2,$01,$51,$03,$F2,$09,$52,$03,$FA,$F9
    .byte $53,$03,$FA,$01,$54,$03,$FA,$09,$55,$03,$FA,$11,$56,$03,$02,$F9
    .byte $57,$03,$02,$01,$58,$03,$02,$09,$59,$03,$02,$11,$5A,$03,$02,$19
    .byte $5B,$03,$0A,$F9,$5C,$03,$0A,$01,$5D,$03,$0A,$09,$5E,$03,$0A,$11
    .byte $5F,$03,$0A,$19,$60,$03,$12,$F9,$61,$00,$12,$01,$62,$03,$12,$09
    .byte $63,$03,$12,$11,$64,$03,$12,$19,$65,$03
B017_86FD:
; data region $02E6FD-$02E6FF (sprite): bytes +$00-+$02 of the header of sprite frame 42 of bank 017 (pointer $86FD at $8055 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 23 pieces, ending at $876D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 86FF
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8705
    .byte $0B,$09,$25,$1F,$0B,$09,$25,$1F,$CE,$17,$F5,$FF,$66,$03,$F5,$07
    .byte $67,$03,$F5,$0F,$52,$03,$FD,$F7,$50,$03,$FD,$FF,$68,$03,$FD,$07
    .byte $69,$03,$FD,$0F,$6A,$03,$FD,$17,$41,$03,$05,$F7,$6B,$03,$05,$FF
    .byte $6C,$03,$05,$07,$6D,$03,$05,$0F,$6E,$03,$05,$17,$6F,$03,$0D,$F7
    .byte $70,$03,$0D,$FF,$71,$03,$0D,$07,$72,$03,$0D,$0F,$73,$03,$0D,$17
    .byte $74,$03,$15,$F7,$75,$00,$15,$FF,$76,$03,$15,$07,$77,$03,$15,$0F
    .byte $78,$03,$15,$17,$79,$03
B017_876D:
; data region $02E76D-$02E77E (sprite): bytes +$00-+$11 of the header of sprite frame 43 of bank 017 (pointer $876D at $8057 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 18 pieces, ending at $87C9): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 876F
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8775
    .byte $0D,$17,$F4,$09,$18,$17,$18,$09
; data region $02E77F-$02E77F (unused): byte +$12 of sprite frame 43 (pointer $876D in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$12,$E8,$E9,$41,$43,$E8,$F1,$40,$43,$E8,$F9,$3F,$43,$E8,$01
    .byte $3E,$43,$F0,$E9,$45,$43,$F0,$F1,$44,$43,$F0,$F9,$43,$43,$F0,$01
    .byte $42,$43,$F8,$E9,$49,$43,$F8,$F1,$48,$43,$F8,$F9,$47,$43,$F8,$01
    .byte $46,$43,$00,$E9,$4D,$43,$00,$F1,$4C,$43,$00,$F9,$4B,$43,$00,$01
    .byte $4A,$43,$08,$E9,$4F,$43,$08,$F1,$4E,$43
B017_87C9:
; data region $02E7C9-$02E7DA (sprite): bytes +$00-+$11 of the header of sprite frame 44 of bank 017 (pointer $87C9 at $8059 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 22 pieces, ending at $8835): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 87CB
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 87D1
    .byte $0A,$20,$F7,$08,$18,$20,$18,$08
; data region $02E7DB-$02E7DB (unused): byte +$12 of sprite frame 44 (pointer $87C9 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$16,$E8,$F0,$52,$43,$E8,$F8,$51,$43,$E8,$00,$50,$43,$F0,$E8
    .byte $56,$43,$F0,$F0,$55,$43,$F0,$F8,$54,$43,$F0,$00,$53,$43,$F8,$E0
    .byte $5B,$43,$F8,$E8,$5A,$43,$F8,$F0,$59,$43,$F8,$F8,$58,$43,$F8,$00
    .byte $57,$43,$00,$E0,$60,$43,$00,$E8,$5F,$43,$00,$F0,$5E,$43,$00,$F8
    .byte $5D,$43,$00,$00,$5C,$43,$08,$E0,$65,$43,$08,$E8,$64,$43,$08,$F0
    .byte $63,$43,$08,$F8,$62,$43,$08,$00,$61,$40
B017_8835:
; data region $02E835-$02E846 (sprite): bytes +$00-+$11 of the header of sprite frame 45 of bank 017 (pointer $8835 at $805B in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 23 pieces, ending at $88A5): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8837
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 883D
    .byte $0D,$1E,$F4,$0A,$18,$1E,$18,$0A
; data region $02E847-$02E847 (unused): byte +$12 of sprite frame 45 (pointer $8835 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$17,$E8,$EA,$52,$43,$E8,$F2,$67,$43,$E8,$FA,$66,$43,$F0,$E2
    .byte $41,$43,$F0,$EA,$6A,$43,$F0,$F2,$69,$43,$F0,$FA,$68,$43,$F0,$02
    .byte $50,$43,$F8,$E2,$6F,$43,$F8,$EA,$6E,$43,$F8,$F2,$6D,$43,$F8,$FA
    .byte $6C,$43,$F8,$02,$6B,$43,$00,$E2,$74,$43,$00,$EA,$73,$43,$00,$F2
    .byte $72,$43,$00,$FA,$71,$43,$00,$02,$70,$43,$08,$E2,$79,$43,$08,$EA
    .byte $78,$43,$08,$F2,$77,$43,$08,$FA,$76,$43,$08,$02,$75,$40
B017_88A5:
; data region $02E8A5-$02E8B6 (sprite): bytes +$00-+$11 of the header of sprite frame 46 of bank 017 (pointer $88A5 at $805D in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 18 pieces, ending at $8901): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 88A7
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 88AD
    .byte $08,$0B,$18,$1D,$08,$0B,$18,$1D
; data region $02E8B7-$02E8B7 (unused): byte +$12 of sprite frame 46 (pointer $88A5 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$12,$F8,$F5,$7A,$03,$F8,$FD,$7B,$03,$F8,$05,$7C,$03,$F8,$0D
    .byte $7D,$03,$00,$F5,$7E,$03,$00,$FD,$7F,$03,$00,$05,$80,$03,$00,$0D
    .byte $81,$03,$08,$F5,$82,$03,$08,$FD,$83,$03,$08,$05,$84,$03,$08,$0D
    .byte $85,$03,$08,$15,$86,$03,$10,$F5,$41,$C3,$10,$FD,$87,$03,$10,$05
    .byte $88,$03,$10,$0D,$89,$03,$10,$15,$8A,$03
B017_8901:
    .byte $C0,$04
    .addr B017_8D19             ; 8903
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8909
    .byte $07,$0E,$29,$1A,$07,$0E,$29,$1A,$CE,$16,$F9,$F2,$8B,$03,$F9,$FA
    .byte $8C,$03,$F9,$02,$8D,$03,$F9,$0A,$8E,$03,$F9,$12,$8F,$00,$01,$F2
    .byte $90,$03,$01,$FA,$91,$03,$01,$02,$92,$03,$01,$0A,$93,$03,$01,$12
    .byte $94,$03,$09,$F2,$52,$C3,$09,$FA,$95,$03,$09,$02,$96,$03,$09,$0A
    .byte $97,$03,$09,$12,$98,$03,$11,$FA,$99,$03,$11,$02,$9A,$03,$11,$0A
    .byte $9B,$03,$11,$12,$9C,$03,$19,$02,$9D,$03,$19,$0A,$9E,$03,$19,$12
    .byte $9F,$03
B017_896D:
; data region $02E96D-$02E97E (sprite): bytes +$00-+$11 of the header of sprite frame 48 of bank 017 (pointer $896D at $8061 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 23 pieces, ending at $89DD): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 896F
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8975
    .byte $09,$0B,$27,$1D,$09,$0B,$27,$1D
; data region $02E97F-$02E97F (unused): byte +$12 of sprite frame 48 (pointer $896D in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$17,$F7,$FD,$8B,$03,$F7,$05,$A0,$03,$F7,$0D,$A1,$03,$F7,$15
    .byte $75,$C0,$FF,$F5,$A2,$03,$FF,$FD,$A3,$03,$FF,$05,$A4,$03,$FF,$0D
    .byte $A5,$03,$FF,$15,$A6,$03,$07,$F5,$A7,$03,$07,$FD,$A8,$03,$07,$05
    .byte $A9,$03,$07,$0D,$AA,$03,$07,$15,$AB,$03,$0F,$F5,$52,$C3,$0F,$FD
    .byte $AC,$03,$0F,$05,$AD,$03,$0F,$0D,$AE,$03,$0F,$15,$AF,$03,$17,$FD
    .byte $41,$C3,$17,$05,$B0,$03,$17,$0D,$B1,$03,$17,$15,$B2,$03
B017_89DD:
; data region $02E9DD-$02E9EE (sprite): bytes +$00-+$11 of the header of sprite frame 49 of bank 017 (pointer $89DD at $8063 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 18 pieces, ending at $8A39): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 89DF
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 89E5
    .byte $17,$09,$09,$F8,$17,$14,$09,$14
; data region $02E9EF-$02E9EF (unused): byte +$12 of sprite frame 49 (pointer $89DD in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$12,$E9,$EC,$41,$43,$E9,$F4,$87,$83,$E9,$FC,$88,$83,$E9,$04
    .byte $89,$83,$E9,$0C,$8A,$83,$F1,$EC,$82,$83,$F1,$F4,$83,$83,$F1,$FC
    .byte $84,$83,$F1,$04,$85,$83,$F1,$0C,$86,$83,$F9,$EC,$7E,$83,$F9,$F4
    .byte $7F,$83,$F9,$FC,$80,$83,$F9,$04,$81,$83,$01,$EC,$7A,$83,$01,$F4
    .byte $7B,$83,$01,$FC,$7C,$83,$01,$04,$7D,$83
B017_8A39:
; data region $02EA39-$02EA4A (sprite): bytes +$00-+$11 of the header of sprite frame 50 of bank 017 (pointer $8A39 at $8065 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 22 pieces, ending at $8AA5): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8A3B
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8A41
    .byte $28,$06,$08,$FB,$28,$14,$08,$14
; data region $02EA4B-$02EA4B (unused): byte +$12 of sprite frame 50 (pointer $8A39 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$16,$E0,$FC,$9D,$83,$E0,$04,$9E,$83,$E0,$0C,$9F,$83,$E8,$F4
    .byte $99,$83,$E8,$FC,$9A,$83,$E8,$04,$9B,$83,$E8,$0C,$9C,$83,$F0,$EC
    .byte $52,$43,$F0,$F4,$95,$83,$F0,$FC,$96,$83,$F0,$04,$97,$83,$F0,$0C
    .byte $98,$83,$F8,$EC,$90,$83,$F8,$F4,$91,$83,$F8,$FC,$92,$83,$F8,$04
    .byte $93,$83,$F8,$0C,$94,$83,$00,$EC,$8B,$83,$00,$F4,$8C,$83,$00,$FC
    .byte $8D,$83,$00,$04,$8E,$83,$00,$0C,$8F,$80
B017_8AA5:
; data region $02EAA5-$02EAB6 (sprite): bytes +$00-+$11 of the header of sprite frame 51 of bank 017 (pointer $8AA5 at $8067 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 23 pieces, ending at $8B15): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8AA7
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8AAD
    .byte $26,$09,$0A,$F8,$26,$14,$0A,$14
; data region $02EAB7-$02EAB7 (unused): byte +$12 of sprite frame 51 (pointer $8AA5 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$17,$E2,$F4,$41,$43,$E2,$FC,$B0,$83,$E2,$04,$B1,$83,$E2,$0C
    .byte $B2,$83,$EA,$EC,$52,$43,$EA,$F4,$AC,$83,$EA,$FC,$AD,$83,$EA,$04
    .byte $AE,$83,$EA,$0C,$AF,$83,$F2,$EC,$A7,$83,$F2,$F4,$A8,$83,$F2,$FC
    .byte $A9,$83,$F2,$04,$AA,$83,$F2,$0C,$AB,$83,$FA,$EC,$A2,$83,$FA,$F4
    .byte $A3,$83,$FA,$FC,$A4,$83,$FA,$04,$A5,$83,$FA,$0C,$A6,$83,$02,$F4
    .byte $8B,$83,$02,$FC,$A0,$83,$02,$04,$A1,$83,$02,$0C,$75,$40
B017_8B15:
; data region $02EB15-$02EB26 (sprite): bytes +$00-+$11 of the header of sprite frame 52 of bank 017 (pointer $8B15 at $8069 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 5 pieces, ending at $8B3D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8B17
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8B1D
    .byte $08,$14,$08,$14,$08,$14,$08,$14
; data region $02EB27-$02EB27 (unused): byte +$12 of sprite frame 52 (pointer $8B15 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$05,$F8,$EC,$B3,$03,$F8,$F4,$B4,$03,$F8,$FC,$B5,$03,$F8,$04
    .byte $B6,$03,$F8,$0C,$B7,$03
B017_8B3D:
; data region $02EB3D-$02EB4E (sprite): bytes +$00-+$11 of the header of sprite frame 53 of bank 017 (pointer $8B3D at $806B in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 1 pieces, ending at $8B55): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8B3F
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8B45
    .byte $08,$04,$08,$04,$08,$04,$08,$04
; data region $02EB4F-$02EB4F (unused): byte +$12 of sprite frame 53 (pointer $8B3D in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02EB50-$02EB54 (sprite): bytes +$13-+$17 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 53 of bank 017 (pointer $8B3D at $806B in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 1 pieces, ending at $8B55), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $01,$F8,$FC,$B8,$03
B017_8B55:
; data region $02EB55-$02EB66 (sprite): bytes +$00-+$11 of the header of sprite frame 54 of bank 017 (pointer $8B55 at $806D in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 1 pieces, ending at $8B6D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8B57
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8B5D
    .byte $08,$04,$08,$04,$08,$04,$08,$04
; data region $02EB67-$02EB67 (unused): byte +$12 of sprite frame 54 (pointer $8B55 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$01,$F8,$FC,$B9,$03
B017_8B6D:
; data region $02EB6D-$02EB7E (sprite): bytes +$00-+$11 of the header of sprite frame 55 of bank 017 (pointer $8B6D at $806F in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 1 pieces, ending at $8B85): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8B6F
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8B75
    .byte $08,$04,$08,$04,$08,$04,$08,$04
; data region $02EB7F-$02EB7F (unused): byte +$12 of sprite frame 55 (pointer $8B6D in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$01,$F8,$FC,$BA,$03
B017_8B85:
; data region $02EB85-$02EB96 (sprite): bytes +$00-+$11 of the header of sprite frame 56 of bank 017 (pointer $8B85 at $8071 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 1 pieces, ending at $8B9D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8B87
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8B8D
    .byte $08,$04,$08,$04,$08,$04,$08,$04
; data region $02EB97-$02EB97 (unused): byte +$12 of sprite frame 56 (pointer $8B85 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$01,$F8,$FC,$BB,$03
B017_8B9D:
; data region $02EB9D-$02EBAE (sprite): bytes +$00-+$11 of the header of sprite frame 57 of bank 017 (pointer $8B9D at $8073 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 1 pieces, ending at $8BB5): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8B9F
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8BA5
    .byte $08,$04,$08,$04,$08,$04,$08,$04
; data region $02EBAF-$02EBAF (unused): byte +$12 of sprite frame 57 (pointer $8B9D in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$01,$F8,$FC,$BC,$03
B017_8BB5:
; data region $02EBB5-$02EBC6 (sprite): bytes +$00-+$11 of the header of sprite frame 58 of bank 017 (pointer $8BB5 at $8075 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 1 pieces, ending at $8BCD): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8BB7
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8BBD
    .byte $08,$04,$08,$04,$08,$04,$08,$04
; data region $02EBC7-$02EBC7 (unused): byte +$12 of sprite frame 58 (pointer $8BB5 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$01,$F8,$FC,$BD,$03
B017_8BCD:
; data region $02EBCD-$02EBDE (sprite): bytes +$00-+$11 of the header of sprite frame 59 of bank 017 (pointer $8BCD at $8077 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 1 pieces, ending at $8BE5): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8BCF
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8BD5
    .byte $08,$04,$08,$04,$08,$04,$08,$04
; data region $02EBDF-$02EBDF (unused): byte +$12 of sprite frame 59 (pointer $8BCD in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02EBE0-$02EBE4 (sprite): bytes +$13-+$17 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 59 of bank 017 (pointer $8BCD at $8077 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 1 pieces, ending at $8BE5), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $01,$F8,$FC,$BE,$03
B017_8BE5:
; data region $02EBE5-$02EBF6 (sprite): bytes +$00-+$11 of the header of sprite frame 60 of bank 017 (pointer $8BE5 at $8079 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 1 pieces, ending at $8BFD): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8BE7
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8BED
    .byte $08,$04,$08,$04,$08,$04,$08,$04
; data region $02EBF7-$02EBF7 (unused): byte +$12 of sprite frame 60 (pointer $8BE5 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02EBF8-$02EBFC (sprite): bytes +$13-+$17 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 60 of bank 017 (pointer $8BE5 at $8079 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 1 pieces, ending at $8BFD), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $01,$F8,$FC,$BF,$03
B017_8BFD:
; data region $02EBFD-$02EBFF (sprite): bytes +$00-+$02 of the header of sprite frame 61 of bank 017 (pointer $8BFD at $807B in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 1 pieces, ending at $8C15): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8BFF
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8C05
    .byte $08,$04,$08,$04,$08,$04,$08,$04,$CE,$01,$F8,$FC,$C0,$03
B017_8C15:
    .byte $C0,$04
    .addr B017_8D19             ; 8C17
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8C1D
    .byte $08,$04,$08,$04,$08,$04,$08,$04,$CE,$01,$F8,$FC,$C1,$03
B017_8C2D:
; data region $02EC2D-$02EC3E (sprite): bytes +$00-+$11 of the header of sprite frame 63 of bank 017 (pointer $8C2D at $807F in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 8 pieces, ending at $8C61): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8C2F
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8C35
    .byte $08,$24,$08,$24,$08,$24,$08,$24
; data region $02EC3F-$02EC3F (unused): byte +$12 of sprite frame 63 (pointer $8C2D in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02EC40-$02EC60 (sprite): bytes +$13-+$33 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 63 of bank 017 (pointer $8C2D at $807F in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 8 pieces, ending at $8C61), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $08,$F8,$DC,$C2,$03,$F8,$E4,$B5,$03,$F8,$EC,$C3,$03,$F8,$F4,$B4
    .byte $03,$F8,$04,$C4,$03,$F8,$0C,$C5,$03,$F8,$14,$B4,$03,$F8,$1C,$B3
    .byte $03
B017_8C61:
; data region $02EC61-$02EC72 (sprite): bytes +$00-+$11 of the header of sprite frame 64 of bank 017 (pointer $8C61 at $8081 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 6 pieces, ending at $8C8D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8C63
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8C69
    .byte $08,$1C,$08,$1C,$08,$1C,$08,$1C
; data region $02EC73-$02EC73 (unused): byte +$12 of sprite frame 64 (pointer $8C61 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02EC74-$02EC8C (sprite): bytes +$13-+$2B (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 64 of bank 017 (pointer $8C61 at $8081 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 6 pieces, ending at $8C8D), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $06,$F8,$E4,$B7,$03,$F8,$EC,$C4,$03,$F8,$F4,$C6,$03,$F8,$04,$C7
    .byte $03,$F8,$0C,$C8,$03,$F8,$14,$C9,$03
B017_8C8D:
; data region $02EC8D-$02EC9E (sprite): bytes +$00-+$11 of the header of sprite frame 65 of bank 017 (pointer $8C8D at $8083 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 5 pieces, ending at $8CB5): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8C8F
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8C95
    .byte $08,$14,$08,$14,$08,$14,$08,$14
; data region $02EC9F-$02EC9F (unused): byte +$12 of sprite frame 65 (pointer $8C8D in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$05,$F8,$EC,$CA,$03,$F8,$F4,$B5,$03,$F8,$FC,$C6,$03,$F8,$04
    .byte $CB,$03,$F8,$0C,$B4,$03
B017_8CB5:
; data region $02ECB5-$02ECC6 (sprite): bytes +$00-+$11 of the header of sprite frame 66 of bank 017 (pointer $8CB5 at $8085 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 7 pieces, ending at $8CE5): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8CB7
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8CBD
    .byte $08,$20,$08,$20,$08,$20,$08,$20
; data region $02ECC7-$02ECC7 (unused): byte +$12 of sprite frame 66 (pointer $8CB5 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE
; data region $02ECC8-$02ECE4 (sprite): bytes +$13-+$2F (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 66 of bank 017 (pointer $8CB5 at $8085 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 7 pieces, ending at $8CE5), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $07,$F8,$E0,$B7,$03,$F8,$E8,$C4,$03,$F8,$F0,$C6,$03,$F8,$00,$CC
    .byte $03,$F8,$08,$C4,$03,$F8,$10,$CB,$03,$F8,$18,$CD,$03
B017_8CE5:
; data region $02ECE5-$02ECF6 (sprite): bytes +$00-+$11 of the header of sprite frame 67 of bank 017 (pointer $8CE5 at $8087 in SpriteFrames $8001; record decodes as CHR word $04C0, palette pointers $8D19/$0000/$0000/$8D25, 8 pieces, ending at $8D19): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$04
    .addr B017_8D19             ; 8CE7
    .byte $00,$00,$00,$00
    .addr B017_8D25             ; 8CED
    .byte $08,$28,$08,$28,$08,$28,$08,$28
; data region $02ECF7-$02ECF7 (unused): byte +$12 of sprite frame 67 (pointer $8CE5 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $CE,$08,$F8,$D8,$B7,$03,$F8,$E0,$C4,$03,$F8,$E8,$C6,$03,$F8,$F8
    .byte $C2,$03,$F8,$00,$B4,$03,$F8,$08,$CD,$03,$F8,$18,$C8,$03,$F8,$20
    .byte $CD,$03
B017_8D19:
    .byte $10,$0E,$16,$16
B017_8D1D:
    .byte $10,$0E,$11,$16
B017_8D21:
    .byte $10,$0E,$23,$33
B017_8D25:
    .byte $10,$0E,$23,$33
B017_8D29:
    .byte $80,$06
    .addr B017_8F15             ; 8D2B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$26,$02
    .byte $F8,$F8,$01,$00,$F8,$00,$03,$00
B017_8D45:
    .byte $80,$06,$00,$00
    .addr B017_8F19             ; 8D49
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$26,$02,$F8,$F8
    .byte $05,$01,$F8,$00,$07,$01
B017_8D61:
; data region $02ED61-$02ED72 (sprite): bytes +$00-+$11 of the header of sprite frame 70 of bank 017 (pointer $8D61 at $808D in SpriteFrames $8001; record decodes as CHR word $0680, palette pointers $0000/$8F19/$0000/$0000, 2 pieces, ending at $8D7D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $80,$06,$00,$00
    .addr B017_8F19             ; 8D65
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02ED73-$02ED73 (unused): byte +$12 of sprite frame 70 (pointer $8D61 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $26
; data region $02ED74-$02ED7C (sprite): bytes +$13-+$1B (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 70 of bank 017 (pointer $8D61 at $808D in SpriteFrames $8001; record decodes as CHR word $0680, palette pointers $0000/$8F19/$0000/$0000, 2 pieces, ending at $8D7D), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $02,$F8,$F8,$09,$01,$F8,$00,$0B,$01
B017_8D7D:
    .byte $80,$06
    .addr B017_8F15             ; 8D7F
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$26,$03
    .byte $F8,$F4,$0D,$00,$F8,$FC,$0D,$00,$F8,$04,$0D,$00
B017_8D9D:
    .byte $80,$06
    .addr B017_8F15             ; 8D9F
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$26,$02
    .byte $F8,$F4,$0D,$00,$F8,$FC,$0D,$00
B017_8DB9:
    .byte $80,$06
    .addr B017_8F15             ; 8DBB
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$26,$01
    .byte $F8,$F4,$0D,$00
B017_8DD1:
; data region $02EDD1-$02EDE2 (sprite): bytes +$00-+$11 of the header of sprite frame 74 of bank 017 (pointer $8DD1 at $8095 in SpriteFrames $8001; record decodes as CHR word $0680, palette pointers $0000/$0000/$8F1D/$0000, 10 pieces, ending at $8E0D): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $80,$06,$00,$00,$00,$00
    .addr B017_8F1D             ; 8DD7
    .byte $00,$00,$10,$14,$10,$14,$10,$14,$10,$14
; data region $02EDE3-$02EDE3 (unused): byte +$12 of sprite frame 74 (pointer $8DD1 in the frame table $8001 of bank 017): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $26
; data region $02EDE4-$02EDFF (sprite): bytes +$13-+$2E (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 74 of bank 017 (pointer $8DD1 at $8095 in SpriteFrames $8001; record decodes as CHR word $0680, palette pointers $0000/$0000/$8F1D/$0000, 10 pieces, ending at $8E0D), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $0A,$F0,$EC,$0F,$02,$F0,$F4,$11,$02,$F0,$FC,$13,$02,$F0,$04,$15
    .byte $02,$F0,$0C,$17,$02,$00,$EC,$19,$02,$00,$F4,$1B,$02,$00,$FC,$1D
    .byte $02,$00,$04,$1F,$02,$00,$0C,$21,$02,$80,$06,$15,$8F,$00,$00,$1D
    .byte $8F
; data region $02EE15-$02EE1F (unused): bank 017 $8E15-$8E1F: bytes +8..+$12 (fourth palette pointer $8F21, hit boxes, +$12) of a sprite frame record that no table entry points to ($8E0D-$8E38: CHR word $0680, palette pointers $8F15/$0000/$8F1D/$8F21, 6 pieces, ending where frame 76 starts at $8E39), placed where frame 75's record would be; SpriteFrames entry 75 ($8097) holds $0650, a frame built in RAM; no pointer word in bank 017, no operand and no immediate lo/hi pair names $8E0D-$8E38
    .byte $21,$8F,$10,$14,$10,$14,$10,$14,$10,$14,$26,$06,$F0,$EC,$23,$03
    .byte $00,$EC,$0F,$02,$00,$F4,$0F,$02,$00,$FC,$25,$02,$00,$04,$0F,$02
    .byte $00,$0C,$0F,$02
B017_8E39:
    .byte $80,$06,$00,$00,$00,$00
    .addr B017_8F1D             ; 8E3F
    .byte $00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$26,$05,$F8,$EC,$27,$02
    .byte $F8,$F4,$29,$02,$F8,$FC,$2B,$02,$F8,$04,$2D,$02,$F8,$0C,$2F,$02
B017_8E61:
    .byte $80,$06,$00,$00,$00,$00
    .addr B017_8F1D             ; 8E67
    .byte $00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$26,$04,$F8,$F0,$31,$02
    .byte $F8,$F8,$33,$02,$F8,$00,$35,$02,$F8,$08,$37,$02
B017_8E85:
    .byte $80,$06
    .addr B017_8F15             ; 8E87
    .byte $00,$00
    .addr B017_8F1D             ; 8E8B
    .byte $00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$26,$03,$F8,$F0,$39,$02
    .byte $F8,$F8,$3B,$02,$F8,$00,$3D,$02
B017_8EA5:
    .byte $80,$06,$00,$00,$00,$00
    .addr B017_8F1D             ; 8EAB
    .byte $00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$26,$04,$F8,$F0,$3F,$02
    .byte $F8,$F8,$41,$02,$F8,$00,$43,$02,$F8,$08,$29,$02
B017_8EC9:
    .byte $80,$06,$00,$00,$00,$00
    .addr B017_8F1D             ; 8ECF
    .byte $00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$26,$04,$F8,$F0,$45,$02
    .byte $F8,$F8,$47,$02,$F8,$00,$35,$02,$F8,$08,$37,$02
B017_8EED:
    .byte $80,$06,$00,$00,$00,$00
    .addr B017_8F1D             ; 8EF3
    .byte $00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$26,$05,$F8,$EC,$49,$02
    .byte $F8,$F4,$2B,$02,$F8,$FC,$4B,$02,$F8,$04,$43,$02,$F8,$0C,$29,$02
B017_8F15:
    .byte $33,$01,$11,$21
B017_8F19:
    .byte $33,$17,$27,$0E
B017_8F1D:
    .byte $33,$38,$11,$21
B017_8F21:
    .byte $33,$16,$11,$0E
B017_8F25:
    .byte $01,$28,$0F,$00,$80,$02,$00,$03,$F7,$00
    .addr B017_8F6F             ; 8F2F
    .byte $BF,$97
    .addr B017_99F4             ; 8F33
    .addr B017_8F3B             ; 8F35
    .addr B017_8F6B             ; 8F37
    .byte $6B,$8F
B017_8F3B:
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
B017_8F6B:
    .byte $00,$00,$00,$00
B017_8F6F:
    .addr B017_8FBF             ; 8F6F
    .addr B017_90BF             ; 8F71
    .addr B017_91BF             ; 8F73
    .addr B017_92BF             ; 8F75
    .addr B017_93BF             ; 8F77
    .addr B017_94BF             ; 8F79
    .addr B017_95BF             ; 8F7B
    .addr B017_96BF             ; 8F7D
    .addr B017_8FBF             ; 8F7F
    .addr B017_92BF             ; 8F81
    .addr B017_93BF             ; 8F83
    .addr B017_90BF             ; 8F85
    .addr B017_90BF             ; 8F87
    .addr B017_90BF             ; 8F89
    .addr B017_90BF             ; 8F8B
    .addr B017_90BF             ; 8F8D
    .addr B017_91BF             ; 8F8F
    .addr B017_94BF             ; 8F91
    .addr B017_95BF             ; 8F93
    .addr B017_96BF             ; 8F95
    .addr B017_8FBF             ; 8F97
    .addr B017_92BF             ; 8F99
    .addr B017_93BF             ; 8F9B
    .addr B017_90BF             ; 8F9D
    .addr B017_90BF             ; 8F9F
    .addr B017_90BF             ; 8FA1
    .addr B017_91BF             ; 8FA3
    .addr B017_90BF             ; 8FA5
    .addr B017_8FBF             ; 8FA7
    .addr B017_92BF             ; 8FA9
    .addr B017_93BF             ; 8FAB
    .addr B017_90BF             ; 8FAD
; data region $02EFAF-$02EFBE (map): bank 017 $8FAF-$8FBE: entries 32-39 of the 40-entry screen table $8F6F of map 9 (Aero Engine, 1 screen high, 40 wide), read by GetMapMetatile $CA39/$CA3E for screen columns 32-39: Aero Engine scrolls right without end (the wave script starts with command $23 $01, MapSpeedX = 1 at $B189) and SubGameNumber bit 6 (set at $A307) makes UpdateMapScroll wrap the screen column at MapWidth ($CC78-$CC86), so every column comes into view
    .addr B017_94BF             ; 8FAF
    .addr B017_95BF             ; 8FB1
    .addr B017_96BF             ; 8FB3
    .addr B017_8FBF             ; 8FB5
    .addr B017_90BF             ; 8FB7
    .addr B017_91BF             ; 8FB9
    .addr B017_8FBF             ; 8FBB
    .addr B017_90BF             ; 8FBD
B017_8FBF:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$1E,$1F,$00,$00,$20,$00,$00,$1E,$00
    .byte $00,$20,$1E,$00,$1E,$00,$00,$00,$00,$1E,$00,$1E,$21,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$20,$00,$00,$00,$22,$00,$00,$00,$20,$21,$00
    .byte $1E,$00,$23,$00,$00,$00,$00,$00,$1E,$00,$00,$00,$00,$00,$1E,$23
    .byte $00,$00,$1E,$1E,$00,$1F,$00,$1E,$00,$1E,$1E,$00,$1E,$00,$1E,$24
    .byte $21,$00,$00,$21,$00,$00,$1E,$00,$00,$00,$20,$00,$1E,$24,$1E,$00
    .byte $00,$20,$21,$00,$00,$00,$1E,$1E,$00,$1E,$1E,$00,$24,$24,$00,$00
    .byte $00,$00,$00,$22,$1E,$1E,$1E,$00,$1E,$1E,$23,$00,$1E,$1E,$1E,$00
    .byte $00,$00,$00,$1E,$1E,$1E,$00,$1F,$1E,$21,$00,$1E,$00,$00,$00,$00
    .byte $23,$21,$1E,$24,$00,$1E,$1E,$00,$1E,$1E,$20,$20,$00,$1E,$1E,$00
    .byte $1E,$00,$1E,$23,$21,$00,$00,$00,$1E,$00,$1E,$21,$21,$1E,$00,$1E
    .byte $1E,$1E,$1E,$1E,$00,$1E,$1E,$1E,$00,$00,$00,$00,$1E,$23,$00,$1E
; data region $02F0AF-$02F0BE (unused): bank 017 $90AF-$90BE: metatile row 15 of map screen $8FBF of map 9: Aero Engine shows only screen row 0, metatile rows 0-14 of map 9: AeroEngineInitScreen sets CameraY, CamScreenRow and CamMetaRow to 0 ($A38C-$A3A2) and stores only 0 in MapSpeedY ($A3B1), and the column builder BuildMapColumn $C94D reads 15 rows from CamMetaRow; row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B017_90BF:
    .byte $00,$00,$00,$00,$00,$00,$1E,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$1E,$00,$00,$00,$20,$00,$1E,$00,$20,$00,$00,$00,$00,$1E,$00
    .byte $1E,$1E,$1E,$00,$00,$00,$1E,$00,$1E,$00,$00,$1E,$24,$1E,$1E,$00
    .byte $24,$00,$00,$20,$20,$1E,$00,$24,$00,$25,$26,$27,$28,$00,$00,$1E
    .byte $00,$1E,$1E,$00,$24,$21,$1E,$20,$00,$29,$2A,$2B,$2C,$1F,$1E,$20
    .byte $1E,$24,$23,$22,$24,$1E,$21,$00,$1E,$2D,$2E,$2F,$30,$1E,$1E,$00
    .byte $00,$21,$21,$20,$1E,$00,$1E,$00,$21,$31,$32,$33,$34,$00,$20,$1F
    .byte $21,$00,$21,$00,$00,$1F,$24,$20,$1E,$00,$24,$20,$20,$21,$00,$24
    .byte $00,$20,$1E,$00,$00,$00,$1E,$00,$24,$22,$24,$00,$1E,$00,$26,$35
    .byte $00,$1E,$00,$00,$1E,$20,$23,$1F,$20,$1E,$1E,$24,$1E,$20,$2D,$30
    .byte $00,$00,$00,$20,$00,$00,$24,$00,$00,$24,$1E,$00,$1E,$1F,$36,$37
    .byte $20,$24,$00,$00,$1E,$24,$21,$20,$00,$00,$00,$20,$00,$20,$1E,$23
    .byte $1F,$21,$21,$21,$00,$1E,$1E,$00,$21,$20,$1F,$24,$00,$00,$00,$00
    .byte $22,$20,$24,$00,$20,$00,$21,$00,$20,$1E,$24,$23,$00,$20,$00,$24
    .byte $00,$00,$00,$24,$00,$21,$00,$00,$00,$00,$00,$1E,$00,$00,$20,$00
; data region $02F1AF-$02F1BE (unused): bank 017 $91AF-$91BE: metatile row 15 of map screen $90BF of map 9: Aero Engine shows only screen row 0, metatile rows 0-14 of map 9: AeroEngineInitScreen sets CameraY, CamScreenRow and CamMetaRow to 0 ($A38C-$A3A2) and stores only 0 in MapSpeedY ($A3B1), and the column builder BuildMapColumn $C94D reads 15 rows from CamMetaRow; row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B017_91BF:
    .byte $00,$1E,$00,$00,$00,$00,$00,$00,$20,$00,$00,$00,$24,$1F,$00,$00
    .byte $1E,$1E,$1E,$00,$00,$00,$1E,$00,$00,$1E,$21,$00,$00,$00,$20,$00
    .byte $24,$00,$1E,$1E,$1E,$1F,$1E,$1E,$1E,$1E,$24,$1E,$00,$00,$1E,$1E
    .byte $00,$23,$38,$39,$3A,$1E,$00,$1E,$20,$1E,$25,$26,$27,$28,$24,$00
    .byte $24,$00,$1E,$24,$1E,$00,$1E,$20,$24,$1E,$29,$2A,$2B,$2C,$1E,$00
    .byte $00,$00,$00,$20,$00,$1E,$00,$1E,$1E,$21,$2D,$2E,$2F,$30,$00,$20
    .byte $00,$20,$00,$24,$00,$20,$1F,$22,$00,$1E,$31,$32,$33,$34,$00,$24
    .byte $00,$24,$00,$00,$00,$1E,$00,$00,$1E,$38,$39,$3A,$1E,$00,$00,$00
    .byte $22,$21,$1E,$00,$38,$39,$3A,$20,$1E,$00,$00,$1E,$00,$24,$1E,$20
    .byte $20,$1E,$26,$35,$23,$38,$39,$3A,$20,$20,$1E,$00,$20,$1E,$22,$00
    .byte $24,$1E,$2D,$30,$21,$20,$00,$00,$00,$00,$24,$1E,$00,$23,$24,$20
    .byte $00,$00,$36,$37,$1E,$1E,$00,$20,$20,$23,$00,$00,$24,$00,$1E,$00
    .byte $00,$38,$39,$3A,$00,$00,$1E,$3B,$1E,$20,$38,$39,$3A,$00,$00,$1E
    .byte $1E,$00,$00,$00,$1E,$20,$21,$1F,$25,$26,$27,$28,$00,$21,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$20,$29,$2A,$2B,$2C,$00,$00,$00,$20
; data region $02F2AF-$02F2BE (unused): bank 017 $92AF-$92BE: metatile row 15 of map screen $91BF of map 9: Aero Engine shows only screen row 0, metatile rows 0-14 of map 9: AeroEngineInitScreen sets CameraY, CamScreenRow and CamMetaRow to 0 ($A38C-$A3A2) and stores only 0 in MapSpeedY ($A3B1), and the column builder BuildMapColumn $C94D reads 15 rows from CamMetaRow; row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B017_92BF:
    .byte $00,$1E,$23,$1E,$00,$00,$3C,$3D,$1E,$3E,$3F,$00,$3C,$3D,$1F,$3E
    .byte $1E,$24,$00,$00,$00,$00,$40,$41,$00,$42,$43,$1E,$40,$41,$00,$42
    .byte $24,$00,$24,$00,$1E,$00,$23,$00,$44,$1E,$1E,$24,$00,$00,$44,$20
    .byte $00,$24,$00,$20,$1E,$24,$3E,$3F,$1E,$3C,$3D,$1F,$3E,$3F,$23,$3C
    .byte $1E,$21,$20,$22,$00,$1E,$42,$43,$21,$40,$41,$00,$42,$43,$1E,$40
    .byte $20,$1E,$23,$00,$24,$44,$20,$1F,$00,$00,$00,$44,$00,$22,$24,$1E
    .byte $00,$21,$25,$26,$27,$28,$3C,$3D,$20,$3E,$3F,$00,$3C,$3D,$00,$3E
    .byte $21,$20,$29,$2A,$2B,$2C,$40,$41,$00,$42,$43,$00,$40,$41,$1F,$42
    .byte $26,$35,$2D,$2E,$2F,$30,$1E,$1E,$44,$1E,$22,$00,$20,$1F,$44,$00
    .byte $2D,$30,$31,$32,$33,$34,$3E,$3F,$20,$3C,$3D,$20,$3E,$3F,$20,$3C
    .byte $36,$37,$00,$00,$1E,$00,$42,$43,$1F,$40,$41,$00,$42,$43,$00,$40
    .byte $1F,$24,$1E,$00,$00,$44,$1E,$24,$20,$00,$00,$44,$00,$20,$24,$1F
    .byte $1E,$00,$00,$24,$20,$1E,$3C,$3D,$24,$3E,$3F,$20,$3C,$3D,$00,$3E
    .byte $1E,$1E,$00,$00,$1F,$00,$40,$41,$1E,$42,$43,$00,$40,$41,$1E,$42
    .byte $00,$38,$39,$3A,$00,$23,$20,$00,$44,$1E,$1F,$1E,$00,$20,$44,$1E
; data region $02F3AF-$02F3BE (unused): bank 017 $93AF-$93BE: metatile row 15 of map screen $92BF of map 9: Aero Engine shows only screen row 0, metatile rows 0-14 of map 9: AeroEngineInitScreen sets CameraY, CamScreenRow and CamMetaRow to 0 ($A38C-$A3A2) and stores only 0 in MapSpeedY ($A3B1), and the column builder BuildMapColumn $C94D reads 15 rows from CamMetaRow; row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B017_93BF:
    .byte $3F,$20,$3C,$3D,$20,$3E,$3F,$00,$1E,$00,$00,$00,$21,$00,$1E,$1E
    .byte $43,$20,$40,$41,$00,$42,$43,$1E,$1E,$1E,$00,$24,$00,$1E,$00,$1E
    .byte $21,$00,$23,$00,$44,$00,$20,$00,$1E,$1E,$20,$00,$1E,$00,$1F,$00
    .byte $3D,$24,$3E,$3F,$1E,$3C,$3D,$00,$00,$24,$1E,$1E,$1F,$1E,$00,$00
    .byte $41,$00,$42,$43,$20,$40,$41,$00,$00,$00,$20,$24,$23,$1E,$00,$00
    .byte $00,$44,$20,$1E,$1F,$23,$00,$44,$20,$1E,$00,$00,$00,$00,$20,$3B
    .byte $3F,$1E,$3C,$3D,$1E,$3E,$3F,$21,$1E,$00,$1E,$00,$00,$45,$46,$1E
    .byte $43,$21,$40,$41,$00,$42,$43,$00,$21,$20,$3B,$1E,$1E,$47,$48,$1E
    .byte $23,$00,$20,$00,$44,$24,$1E,$20,$1E,$1E,$21,$1E,$00,$20,$1E,$1E
    .byte $3D,$3B,$3E,$3F,$20,$3C,$3D,$1E,$1E,$25,$26,$27,$28,$00,$1E,$00
    .byte $41,$00,$42,$43,$21,$40,$41,$1E,$00,$29,$2A,$2B,$2C,$00,$00,$24
    .byte $21,$44,$21,$1F,$23,$1E,$00,$44,$00,$2D,$2E,$2F,$30,$00,$00,$1F
    .byte $3F,$1F,$3C,$3D,$21,$3E,$3F,$00,$00,$31,$32,$33,$34,$23,$1E,$21
    .byte $43,$20,$40,$41,$00,$42,$43,$00,$00,$21,$1E,$1E,$21,$1E,$00,$1E
    .byte $24,$20,$00,$00,$44,$00,$00,$21,$20,$1E,$00,$24,$1E,$22,$21,$00
; data region $02F4AF-$02F4BE (unused): bank 017 $94AF-$94BE: metatile row 15 of map screen $93BF of map 9: Aero Engine shows only screen row 0, metatile rows 0-14 of map 9: AeroEngineInitScreen sets CameraY, CamScreenRow and CamMetaRow to 0 ($A38C-$A3A2) and stores only 0 in MapSpeedY ($A3B1), and the column builder BuildMapColumn $C94D reads 15 rows from CamMetaRow; row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B017_94BF:
    .byte $25,$26,$27,$28,$00,$1E,$1E,$21,$00,$24,$00,$1E,$00,$24,$00,$24
    .byte $29,$2A,$2B,$2C,$1E,$00,$00,$1E,$24,$00,$24,$00,$1E,$1E,$1E,$1E
    .byte $2D,$2E,$2F,$49,$4A,$27,$28,$1E,$1E,$1E,$1E,$1E,$00,$00,$00,$00
    .byte $31,$32,$33,$4B,$4C,$2B,$2C,$25,$26,$27,$28,$00,$1E,$1F,$1E,$1F
    .byte $1E,$24,$1E,$36,$4D,$2F,$30,$29,$2A,$2B,$2C,$24,$00,$20,$00,$20
    .byte $1E,$00,$00,$1E,$31,$32,$34,$2D,$2E,$2F,$30,$00,$23,$00,$23,$00
    .byte $22,$20,$00,$1E,$1E,$00,$1E,$31,$32,$33,$34,$20,$1E,$22,$1E,$22
    .byte $1E,$1E,$1F,$1E,$00,$20,$00,$00,$21,$21,$20,$00,$24,$20,$24,$20
    .byte $00,$24,$26,$35,$21,$00,$22,$00,$1E,$21,$24,$24,$1E,$1E,$1E,$1E
    .byte $00,$20,$2D,$30,$1E,$1E,$24,$1E,$25,$26,$27,$28,$24,$20,$24,$20
    .byte $1E,$00,$36,$37,$1E,$00,$00,$21,$29,$2A,$2B,$2C,$1E,$00,$1E,$00
    .byte $21,$1E,$00,$1E,$4E,$4F,$20,$00,$2D,$2E,$2F,$49,$27,$26,$27,$50
    .byte $00,$1E,$4E,$4F,$51,$52,$21,$1E,$31,$53,$54,$4B,$4C,$2A,$2B,$55
    .byte $24,$1E,$56,$52,$57,$58,$24,$4E,$4F,$29,$2A,$59,$5A,$2E,$2F,$5B
    .byte $00,$1E,$57,$58,$5C,$5D,$00,$56,$52,$2D,$2E,$2F,$5E,$32,$33,$5F
; data region $02F5AF-$02F5BE (unused): bank 017 $95AF-$95BE: metatile row 15 of map screen $94BF of map 9: Aero Engine shows only screen row 0, metatile rows 0-14 of map 9: AeroEngineInitScreen sets CameraY, CamScreenRow and CamMetaRow to 0 ($A38C-$A3A2) and stores only 0 in MapSpeedY ($A3B1), and the column builder BuildMapColumn $C94D reads 15 rows from CamMetaRow; row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B017_95BF:
    .byte $60,$61,$20,$1E,$00,$00,$00,$00,$00,$00,$24,$00,$00,$00,$24,$1F
    .byte $00,$1E,$00,$00,$00,$22,$1E,$1E,$21,$21,$00,$21,$21,$00,$22,$00
    .byte $20,$20,$1E,$1E,$00,$00,$1E,$23,$60,$61,$20,$00,$24,$21,$00,$00
    .byte $1E,$21,$1E,$00,$20,$62,$63,$00,$00,$00,$63,$62,$00,$00,$45,$46
    .byte $1F,$00,$1F,$00,$21,$63,$00,$1E,$00,$20,$1E,$00,$21,$00,$47,$48
    .byte $00,$64,$00,$64,$62,$20,$00,$00,$24,$21,$63,$62,$20,$60,$61,$1E
    .byte $00,$1E,$00,$1E,$00,$60,$61,$00,$20,$00,$1F,$21,$63,$1E,$64,$00
    .byte $00,$00,$00,$00,$24,$00,$23,$1E,$1E,$62,$21,$00,$24,$00,$1E,$62
    .byte $64,$1E,$64,$1E,$1E,$24,$1E,$62,$63,$1E,$1E,$1E,$22,$23,$1F,$20
    .byte $1E,$00,$60,$61,$24,$24,$64,$20,$00,$24,$00,$64,$00,$00,$1E,$24
    .byte $1E,$24,$1E,$24,$1E,$23,$24,$1E,$22,$1E,$00,$00,$1E,$00,$00,$20
    .byte $65,$65,$65,$65,$65,$65,$65,$65,$65,$65,$65,$65,$65,$65,$65,$65
    .byte $66,$67,$66,$67,$68,$69,$66,$67,$68,$69,$66,$67,$68,$69,$66,$67
    .byte $6A,$6B,$6A,$6B,$6C,$6D,$6A,$6B,$6C,$6D,$6A,$6B,$6C,$6D,$6A,$6B
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
; data region $02F6AF-$02F6BE (unused): bank 017 $96AF-$96BE: metatile row 15 of map screen $95BF of map 9: Aero Engine shows only screen row 0, metatile rows 0-14 of map 9: AeroEngineInitScreen sets CameraY, CamScreenRow and CamMetaRow to 0 ($A38C-$A3A2) and stores only 0 in MapSpeedY ($A3B1), and the column builder BuildMapColumn $C94D reads 15 rows from CamMetaRow; row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B017_96BF:
    .byte $00,$1E,$1E,$00,$00,$00,$00,$00,$24,$00,$00,$1E,$00,$1F,$00,$1E
    .byte $1F,$00,$00,$1E,$1E,$1E,$00,$00,$00,$20,$20,$00,$1E,$00,$24,$1E
    .byte $00,$00,$00,$1E,$1E,$62,$00,$00,$00,$63,$00,$1E,$00,$00,$00,$1E
    .byte $23,$21,$1E,$00,$1E,$1F,$24,$64,$60,$61,$1E,$00,$24,$00,$20,$1E
    .byte $1E,$1E,$21,$00,$24,$00,$00,$00,$1F,$00,$21,$62,$20,$1E,$1E,$1E
    .byte $21,$00,$24,$00,$00,$1E,$63,$00,$00,$00,$00,$00,$24,$63,$1E,$24
    .byte $00,$00,$20,$00,$1E,$00,$20,$1E,$62,$24,$00,$1E,$22,$23,$1F,$1E
    .byte $24,$1F,$00,$62,$00,$1E,$1E,$1E,$00,$1E,$00,$1E,$45,$46,$24,$1E
    .byte $00,$1E,$3B,$1E,$22,$00,$24,$4E,$4F,$1F,$00,$00,$47,$48,$22,$1E
    .byte $64,$00,$20,$1E,$1E,$1E,$1F,$51,$52,$1E,$4E,$4F,$00,$00,$00,$1E
    .byte $00,$1E,$1F,$24,$00,$1E,$1E,$57,$58,$63,$51,$52,$00,$20,$63,$00
    .byte $65,$65,$65,$65,$65,$65,$65,$5C,$5D,$65,$57,$58,$27,$28,$4E,$4F
    .byte $68,$69,$68,$69,$66,$67,$68,$57,$58,$6E,$56,$5D,$2B,$2C,$51,$52
    .byte $6C,$6D,$6C,$6D,$6A,$6B,$4B,$5C,$5D,$4B,$57,$6F,$2F,$30,$57,$58
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$4D,$57,$58,$70,$5C,$5D,$33,$34,$5C,$5D
; data region $02F7AF-$02F7B3 (unused): bank 017 $97AF-$97B3: first 5 bytes of metatile row 15 of map screen $96BF of map 9: Aero Engine shows only screen row 0, metatile rows 0-14 of map 9: AeroEngineInitScreen sets CameraY, CamScreenRow and CamMetaRow to 0 ($A38C-$A3A2) and stores only 0 in MapSpeedY ($A3B1), and the column builder BuildMapColumn $C94D reads 15 rows from CamMetaRow; row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$02,$00,$00,$00,$03,$04,$00,$00
; data region $02F7CF-$02F7FF (unused): bank 017 $97CF-$97FF: bytes 1-4 of metatile 3 and metatiles 4-12 of the metatile table $97BF of map 9 (5 bytes each, the format GetMapMetatile reads): none of the eight screens $8FBF-$96BF of map 9 uses metatile numbers 1-12, so they are never read; no recording reads them
    .byte $00,$04,$04,$00,$00,$00,$05,$06,$00,$00,$00,$07,$06,$00,$00,$00
    .byte $08,$04,$00,$00,$00,$09,$0A,$00,$0B,$00,$1D,$00,$00,$0C,$0C,$1E
    .byte $1E,$02,$0D,$0E,$1F,$20,$03,$0F,$10,$21,$22,$01,$11,$12,$23,$24
    .byte $01,$00,$13,$00,$25,$00,$00,$14,$26,$27,$01,$15,$16,$15,$28,$01
    .byte $00,$00,$29,$00,$01,$17,$18,$2A,$2B,$00,$19,$1A,$2C,$2D,$00,$1B
    .byte $1C,$00,$00,$00,$2E,$2F,$00,$00,$00,$30,$31,$00,$38,$00,$31,$31
    .byte $00,$00,$00,$32,$33,$00,$39,$00,$34,$33,$00,$3A,$00,$35,$31,$00
    .byte $00,$00,$36,$37,$00,$00,$00,$30,$31,$00,$00,$00,$32,$33,$00,$00
    .byte $00,$34,$33,$00,$00,$00,$3B,$3A,$3F,$39,$00,$3C,$00,$00,$00,$01
    .byte $3D,$3E,$38,$40,$00,$40,$3D,$39,$3F,$00,$41,$42,$43,$44,$01,$00
    .byte $45,$46,$47,$00,$48,$49,$4A,$45,$01,$00,$48,$4E,$4F,$01,$4B,$4C
    .byte $50,$51,$01,$00,$4D,$52,$53,$01,$00,$00,$54,$00,$01,$55,$56,$5C
    .byte $5D,$01,$57,$58,$5E,$5E,$01,$57,$59,$5E,$5F,$01,$5A,$5B,$60,$61
    .byte $01,$62,$63,$66,$67,$01,$5E,$5E,$68,$5E,$01,$5E,$5E,$5E,$69,$01
    .byte $64,$65,$6A,$6B,$01,$6C,$6D,$00,$49,$01,$67,$6E,$71,$72,$01,$68
    .byte $64,$6D,$6D,$01,$6F,$70,$6B,$00,$01,$4D,$00,$53,$5B,$01,$6C,$6D
    .byte $48,$45,$01,$6F,$70,$00,$00,$01,$73,$74,$79,$7A,$00,$75,$76,$7B
    .byte $7C,$00,$77,$78,$7B,$7D,$00,$7E,$7F,$80,$81,$02,$82,$83,$87,$88
    .byte $01,$00,$45,$83,$00,$01,$84,$00,$00,$85,$01,$85,$86,$89,$8A,$01
    .byte $00,$87,$00,$00,$01,$88,$83,$87,$8B,$01,$85,$89,$8C,$8A,$01,$8A
    .byte $00,$00,$00,$01,$8D,$8E,$8F,$90,$03,$91,$92,$95,$96,$03,$93,$94
    .byte $97,$98,$03,$00,$99,$9B,$9C,$03,$97,$9A,$9D,$9E,$03,$9F,$A0,$A1
    .byte $A2,$01,$4D,$48,$53,$A3,$01,$A4,$63,$A6,$67,$01,$64,$A5,$A7,$A8
    .byte $01,$A9,$63,$66,$67,$01,$AA,$00,$AD,$AE,$00,$00,$00,$AF,$AA,$00
    .byte $AB,$AC,$B0,$B1,$02,$AD,$B2,$B5,$39,$00,$00,$AD,$B6,$B5,$00,$67
    .byte $6E,$B7,$B8,$01,$68,$64,$B9,$BA,$01,$B3,$B4,$60,$BB,$01,$AD,$B2
    .byte $B5,$C1,$00,$B5,$BC,$AD,$AE,$00,$BC,$B5,$C2,$AD,$00,$BD,$BE,$5E
    .byte $5F,$01,$BF,$63,$C3,$67,$01,$64,$C0,$A7,$C4,$01,$AD,$B2,$B5,$BC
    .byte $00,$C5,$AD,$BC,$B5,$00,$C6,$C7,$6A,$C9,$01,$C8,$C8,$CA,$CA,$01
    .byte $CB,$CC,$CF,$D0,$00,$CD,$CE,$D1,$D2,$00,$D3,$D4,$D6,$D7,$00,$00
    .byte $D5,$D5,$D8,$00,$D8,$D5,$D9,$DA,$00,$DB,$DB,$DC,$DC,$02,$DD,$DE
    .byte $E5,$E6,$01,$DF,$E0,$E7,$E8,$01,$E1,$E2,$E9,$EA,$01,$E3,$E4,$EB
    .byte $EC,$01,$ED,$EE,$C4,$ED,$01,$EF,$F0,$C4,$C4,$01,$ED,$F1,$C4,$C4
    .byte $01,$C4,$ED,$C4,$C4,$01,$F2,$F3,$F4,$F5,$01,$B6,$B5,$C2,$AD,$00
    .byte $64,$F6,$A7,$A6,$01
B017_99F4:
    .byte $0E,$1D,$2D,$10,$0E,$01,$12,$21,$0E,$07,$17,$28,$0E,$09,$1A,$2B
    .byte $FF
; data region $02FA05-$02FA05 (unused): bank 017 $9A05-$9A05: second $FF after the empty object list $9A04 of map 9 (map record 9 at $C13F: +4/+5 = $9A04, +6/+7 = $9A05, a word nothing reads): SpawnMapObjects $D121-$D127 returns at the first $FF, so this byte is never read
    .incbin "baserom.bin", $02FA05, $05FB   ; never accessed in recorded play
