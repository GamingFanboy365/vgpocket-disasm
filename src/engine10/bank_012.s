; Shared engine (10 games) -- bank $012, file $024000-$025FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 6957, graphics 0, untouched 1235
.segment "BANK_012"

Bank012 = *                  ; bank start, for the .assert lines below
    .byte $02
    .assert * - Bank012 = SpriteFrames - $8000, error, "SpriteFrames must stay at $8001: code reads it there in every bank mapped at $8000 (data/banks)"
    .addr B012_8037             ; 8001
    .addr B012_8053             ; 8003
    .addr B012_806F             ; 8005
    .addr B012_808B             ; 8007
    .addr B012_80A7             ; 8009
    .addr B012_80C3             ; 800B
    .addr B012_80E7             ; 800D
    .addr B012_811B             ; 800F
    .addr B012_814F             ; 8011
    .addr B012_817B             ; 8013
    .addr B012_81A7             ; 8015
    .addr B012_81CB             ; 8017
    .addr B012_8207             ; 8019
    .addr B012_823F             ; 801B
    .addr B012_8257             ; 801D
    .addr B012_826F             ; 801F
    .addr B012_8287             ; 8021
    .addr B012_829F             ; 8023
    .addr B012_82B7             ; 8025
    .addr B012_82D3             ; 8027
    .byte $05,$06,$1F,$83
    .addr B012_835B             ; 802D
    .byte $8F,$83
    .addr B012_83C3             ; 8031
    .byte $EB,$83
    .addr B012_840F             ; 8035
B012_8037:
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B012_823B             ; 803F
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$37,$02,$F8,$F8,$01,$03,$F8,$00
    .byte $03,$03
B012_8053:
    .byte $00,$00,$00,$00,$00,$00
    .addr B012_8237             ; 8059
    .byte $00,$00,$08,$05,$08,$05,$08,$08,$08,$08,$37,$02,$F8,$F8,$01,$02
    .byte $F8,$00,$03,$02
B012_806F:
    .byte $00,$00,$00,$00
    .addr B012_8233             ; 8073
    .byte $00,$00,$00,$00,$08,$05,$08,$05,$08,$08,$08,$08,$37,$02,$F8,$F8
    .byte $05,$01,$F8,$00,$07,$01
B012_808B:
    .byte $00,$00
    .addr B012_822F             ; 808D
    .byte $00,$00,$00,$00,$00,$00,$08,$05,$08,$05,$08,$08,$08,$08,$37,$02
    .byte $F8,$F8,$09,$00,$F8,$00,$0B,$00
B012_80A7:
    .byte $00,$00,$00,$00
    .addr B012_8233             ; 80AB
    .byte $00,$00,$00,$00,$08,$05,$08,$05,$08,$08,$08,$08,$37,$02,$F8,$F8
    .byte $0D,$01,$F8,$00,$0F,$01
B012_80C3:
    .byte $00,$00
    .addr B012_822F             ; 80C5
    .byte $00,$00,$00,$00,$00,$00,$10,$05,$10,$05,$10,$08,$10,$08,$37,$04
    .byte $F0,$F8,$11,$00,$F0,$00,$11,$40,$00,$F8,$13,$00,$00,$00,$13,$40
B012_80E7:
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B012_823B             ; 80EF
    .byte $08,$20,$08,$20,$08,$20,$08,$20,$37,$08,$F8,$E0,$15,$03,$F8,$E8
    .byte $17,$03,$F8,$F0,$19,$03,$F8,$F8,$1B,$03,$F8,$00,$1D,$03,$F8,$08
    .byte $1F,$03,$F8,$10,$21,$03,$F8,$18,$23,$03
B012_811B:
; data region $02411B-$02412C (sprite): bytes +$00-+$11 of the header of sprite frame 7 of bank 012 (pointer $811B at $800F in SpriteFrames $8001; record decodes as CHR word $0000, palette pointers $0000/$0000/$0000/$823B, 8 pieces, ending at $814F): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B012_823B             ; 8123
    .byte $08,$20,$08,$20,$08,$20,$08,$20
; data region $02412D-$02412D (unused): byte +$12 of sprite frame 7 (pointer $811B in the frame table $8001 of bank 012): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $37
; data region $02412E-$02414E (sprite): bytes +$13-+$33 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 7 of bank 012 (pointer $811B at $800F in SpriteFrames $8001; record decodes as CHR word $0000, palette pointers $0000/$0000/$0000/$823B, 8 pieces, ending at $814F), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $08,$F8,$E0,$25,$03,$F8,$E8,$27,$03,$F8,$F0,$29,$03,$F8,$F8,$2B
    .byte $03,$F8,$00,$2D,$03,$F8,$08,$2F,$03,$F8,$10,$31,$03,$F8,$18,$33
    .byte $03
B012_814F:
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B012_823B             ; 8157
    .byte $10,$0C,$10,$0C,$10,$0C,$10,$0C,$37,$06,$F0,$F4,$35,$03,$F0,$FC
    .byte $37,$03,$F0,$04,$39,$03,$00,$F4,$3B,$03,$00,$FC,$3D,$03,$00,$04
    .byte $3F,$03
B012_817B:
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B012_823B             ; 8183
    .byte $10,$0C,$10,$0C,$10,$0C,$10,$0C,$37,$06,$F0,$F4,$41,$03,$F0,$FC
    .byte $43,$03,$F0,$04,$45,$03,$00,$F4,$47,$03,$00,$FC,$49,$03,$00,$04
    .byte $4B,$03
B012_81A7:
    .byte $00,$00
    .addr B012_822F             ; 81A9
    .byte $00,$00,$00,$00
    .addr B012_823B             ; 81AF
    .byte $10,$0C,$10,$0C,$10,$0C,$10,$0C,$37,$04,$F0,$F4,$4D,$03,$F0,$FC
    .byte $4F,$03,$00,$F4,$51,$00,$00,$FC,$53,$03
B012_81CB:
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B012_823B             ; 81D3
    .byte $10,$14,$10,$14,$10,$14,$10,$14,$37,$0A,$F0,$EC,$55,$03,$F0,$F4
    .byte $57,$03,$F0,$FC,$59,$03,$F0,$04,$5B,$03,$F0,$0C,$5D,$03,$00,$EC
    .byte $5F,$03,$00,$F4,$61,$03,$00,$FC,$63,$03,$00,$04,$65,$03,$00,$0C
    .byte $5F,$43
B012_8207:
; data region $024207-$024218 (sprite): bytes +$00-+$11 of the header of sprite frame 12 of bank 012 (pointer $8207 at $8019 in SpriteFrames $8001; record decodes as CHR word $0000, palette pointers $0000/$0000/$0000/$823B, 5 pieces, ending at $822F): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B012_823B             ; 820F
    .byte $08,$14,$08,$14,$08,$14,$08,$14
; data region $024219-$024219 (unused): byte +$12 of sprite frame 12 (pointer $8207 in the frame table $8001 of bank 012): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $37
; data region $02421A-$02422E (sprite): bytes +$13-+$27 (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 12 of bank 012 (pointer $8207 at $8019 in SpriteFrames $8001; record decodes as CHR word $0000, palette pointers $0000/$0000/$0000/$823B, 5 pieces, ending at $822F), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $05,$F8,$EC,$67,$03,$F8,$F4,$69,$03,$F8,$FC,$6B,$03,$F8,$04,$6D
    .byte $03,$F8,$0C,$1B,$03
B012_822F:
; data region $02422F-$02422F (unused): byte +0 (colour 0) of sprite palette $822F of bank 012 named by the palette pointers of frame 3 (+$02), frame 5 (+$02), frame 10 (+$02): SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $23,$09,$29,$0E
B012_8233:
; data region $024233-$024233 (unused): byte +0 (colour 0) of sprite palette $8233 of bank 012 named by the palette pointers of frame 2 (+$04), frame 4 (+$04): SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $23,$17,$27,$0E
B012_8237:
; data region $024237-$024237 (unused): byte +0 (colour 0) of sprite palette $8237 of bank 012 named by the palette pointers of frame 1 (+$06): SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $23,$01,$21,$0E
B012_823B:
; data region $02423B-$02423B (unused): byte +0 (colour 0) of sprite palette $823B of bank 012 named by the palette pointers of frame 0 (+$08), frame 6 (+$08), frame 7 (+$08), frame 8 (+$08) and 4 more: SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $23,$06,$26,$0E
B012_823F:
    .byte $C0,$05,$00,$00
    .addr B012_843B             ; 8243
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$25,$01,$FC,$FC
    .byte $00,$01
B012_8257:
    .byte $C0,$05,$00,$00
    .addr B012_843B             ; 825B
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$25,$01,$FC,$FC
    .byte $01,$01
B012_826F:
    .byte $C0,$05,$00,$00
    .addr B012_843B             ; 8273
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$25,$01,$FC,$FC
    .byte $00,$C1
B012_8287:
    .byte $C0,$05,$00,$00
    .addr B012_843B             ; 828B
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$25,$01,$FC,$FC
    .byte $01,$C1
B012_829F:
    .byte $C0,$05,$00,$00,$00,$00,$00,$00
    .addr B012_8443             ; 82A7
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$25,$01,$FC,$FC,$02,$03
B012_82B7:
    .byte $C0,$05
    .addr B012_8437             ; 82B9
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$25,$02
    .byte $F8,$FC,$03,$00,$00,$FC,$04,$00
B012_82D3:
; data region $0242D3-$0242E4 (sprite): bytes +$00-+$11 of the header of sprite frame 19 of bank 012 (pointer $82D3 at $8027 in SpriteFrames $8001; record decodes as CHR word $05C0, palette pointers $8437/$0000/$0000/$0000, 2 pieces, ending at $82EF): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$05
    .addr B012_8437             ; 82D5
    .byte $00,$00,$00,$00,$00,$00,$04,$08,$04,$08,$04,$08,$04,$08
; data region $0242E5-$0242E5 (unused): byte +$12 of sprite frame 19 (pointer $82D3 in the frame table $8001 of bank 012): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $25
; data region $0242E6-$0242EE (sprite): bytes +$13-+$1B (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 19 of bank 012 (pointer $82D3 at $8027 in SpriteFrames $8001; record decodes as CHR word $05C0, palette pointers $8437/$0000/$0000/$0000, 2 pieces, ending at $82EF), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $02,$FC,$F8,$05,$00,$FC,$00,$06,$00
; data region $0242EF-$024301 (unused): bank 012 $82EF-$8301: bytes +0..+$12 of a sprite frame record that no table entry points to ($82EF-$831E: CHR word $05C0, palette pointers $8437/$843B/$0000/$8443, hit boxes $08,$10 x4, 7 pieces, ending where frame 21 starts at $831F); it sits between frame 19 ($82D3-$82EE) and frame 21, where frame 20's record would be, but SpriteFrames entry 20 ($8029) holds $0605, a frame built in RAM; no pointer word in bank 012's frame table or records, no operand and no immediate lo/hi pair names $82EF-$8301 (the words $8300/$8303 in the collision quadrant table $8AB7 are cell values)
    .byte $C0,$05,$37,$84,$3B,$84,$00,$00,$43,$84,$08,$10,$08,$10,$08,$10
    .byte $08,$10,$25,$07,$F8,$F0,$07,$01,$F8,$F8,$07,$01,$F8,$00,$07,$01
; data region $02430F-$02431E (unused): bank 012 $830F-$831E: the last four pieces of the sprite frame record at $82EF-$831E that no table entry points to (see the line at $0242EF)
    .byte $00,$F0,$08,$03,$00,$F8,$09,$03,$00,$00,$08,$03,$00,$08,$08,$03
; data region $02431F-$024330 (sprite): bytes +$00-+$11 of the header of sprite frame 21 of bank 012 (pointer $831F at $802B in SpriteFrames $8001; record decodes as CHR word $05C0, palette pointers $0000/$0000/$0000/$8443, 10 pieces, ending at $835B): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$05,$00,$00,$00,$00,$00,$00,$43,$84,$08,$14,$08,$14,$08,$14
    .byte $08,$14
; data region $024331-$024331 (unused): byte +$12 of sprite frame 21 (pointer $831F in the frame table $8001 of bank 012): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $25
; data region $024332-$02435A (sprite): bytes +$13-+$3B (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 21 of bank 012 (pointer $831F at $802B in SpriteFrames $8001; record decodes as CHR word $05C0, palette pointers $0000/$0000/$0000/$8443, 10 pieces, ending at $835B), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $0A,$F8,$EC,$08,$03,$F8,$F4,$0A,$03,$F8,$FC,$0B,$03,$F8,$04,$0C
    .byte $03,$F8,$0C,$0D,$03,$00,$EC,$0E,$03,$00,$F4,$0F,$03,$00,$FC,$10
    .byte $03,$00,$04,$11,$03,$00,$0C,$12,$03
B012_835B:
    .byte $C0,$05,$00,$00,$00,$00,$00,$00
    .addr B012_8443             ; 8363
    .byte $04,$20,$04,$20,$04,$20,$04,$20,$25,$08,$FC,$E0,$13,$03,$FC,$E8
    .byte $14,$03,$FC,$F0,$15,$03,$FC,$F8,$16,$03,$FC,$00,$17,$03,$FC,$08
    .byte $18,$03,$FC,$10,$19,$03,$FC,$18,$1A,$03
; data region $02438F-$0243A0 (sprite): bytes +$00-+$11 of the header of sprite frame 23 of bank 012 (pointer $838F at $802F in SpriteFrames $8001; record decodes as CHR word $05C0, palette pointers $0000/$0000/$0000/$8443, 8 pieces, ending at $83C3): CHR word (+0/+1, SetObjectChrBanks $F308), palette pointers (+2..+9, SetObjectPalettes $F354) and hit boxes (+$0A..+$11, SetObjectHitbox $F2D6), read by DrawObject $F29F when ObjHitClass bit 7 is set (frame change, EVTActFun $E812)
    .byte $C0,$05,$00,$00,$00,$00,$00,$00,$43,$84,$04,$20,$04,$20,$04,$20
    .byte $04,$20
; data region $0243A1-$0243A1 (unused): byte +$12 of sprite frame 23 (pointer $838F in the frame table $8001 of bank 012): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $25
; data region $0243A2-$0243A9 (sprite): bytes +$13-+$1A (piece count at +$13, then 4 bytes per piece: Y, X, tile, attribute) of sprite frame 23 of bank 012 (pointer $838F at $802F in SpriteFrames $8001; record decodes as CHR word $05C0, palette pointers $0000/$0000/$0000/$8443, 8 pieces, ending at $83C3), read by DrawSpriteRecord $F399 (LDA ($04),Y from Y = $13 for the count)
    .byte $08,$FC,$E0,$1B,$03,$FC,$E8,$1C,$03,$FC,$F0,$15,$03,$FC,$F8,$16
    .byte $03,$FC,$00,$17,$03,$FC,$08,$18,$03,$FC,$10,$19,$03,$FC,$18,$1A
    .byte $03
B012_83C3:
    .byte $C0,$05,$00,$00,$00,$00
    .addr B012_843F             ; 83C9
    .byte $00,$00,$04,$14,$04,$14,$04,$14,$04,$14,$25,$05,$FC,$EC,$1D,$02
    .byte $FC,$F4,$1E,$02,$FC,$FC,$1F,$02,$FC,$04,$20,$02,$FC,$0C,$21,$02
    .byte $C0,$05,$00,$00,$00,$00,$3F,$84,$00,$00,$04,$10,$04,$10,$04,$10
    .byte $04,$10,$25,$04,$FC,$F0,$22,$02,$FC,$F8,$1F,$02,$FC,$00,$23,$02
    .byte $FC,$08,$23,$02
B012_840F:
    .byte $C0,$05,$00,$00,$00,$00
    .addr B012_843F             ; 8415
    .byte $00,$00,$04,$14,$04,$14,$04,$14,$04,$14,$25,$05,$FC,$EC,$22,$02
    .byte $FC,$F4,$1F,$02,$FC,$FC,$24,$02,$FC,$04,$23,$02,$FC,$0C,$1E,$02
B012_8437:
; data region $024437-$024437 (unused): byte +0 (colour 0) of sprite palette $8437 of bank 012 named by the palette pointers of frame 18 (+$02), frame 19 (+$02): SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $0E,$08,$18,$17
B012_843B:
    .byte $0E,$16,$07,$20
B012_843F:
; data region $02443F-$02443F (unused): byte +0 (colour 0) of sprite palette $843F of bank 012 named by the palette pointers of frame 24 (+$06), frame 25 (+$06), frame 26 (+$06): SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $0E,$31,$20,$11
B012_8443:
; data region $024443-$024443 (unused): byte +0 (colour 0) of sprite palette $8443 of bank 012 named by the palette pointers of frame 17 (+$08), frame 21 (+$08), frame 22 (+$08), frame 23 (+$08): SetObjectPalettes $F354 starts at byte 1 (LDY #$01 before LDA ($00),Y) and no other code or pointer reads this byte
    .byte $0E,$27,$20,$08
B012_8447:
    .byte $1E,$01,$E0,$01,$10,$00,$00,$00,$9B,$00
    .addr B012_8AFF             ; 8451
    .byte $3B,$91
    .addr B012_92F3             ; 8455
    .addr B012_845D             ; 8457
    .addr B012_847B             ; 8459
    .byte $B7,$8A
B012_845D:
; data region $02445D-$02447A (map): bank 012 $845D-$847A: screen info bytes ($76 of the map 0-3 headers), 1 x 30 screens, read by GetMapScreenInfo ($CE75) at the camera's screen
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
B012_847B:
; data region $02447B-$0244B6 (map): bank 012 $847B-$84B6: map 0 collision-screen pointer table ($74 of header $8447), 30 words, read by GetMapCollision ($EE3D) for each screen of the 1 x 30 map
    .addr B012_84B7             ; 847B
    .addr B012_84B7             ; 847D
    .addr B012_84B7             ; 847F
    .addr B012_84B7             ; 8481
    .addr B012_84B7             ; 8483
    .addr B012_84B7             ; 8485
    .addr B012_84B7             ; 8487
    .addr B012_84B7             ; 8489
    .addr B012_84B7             ; 848B
    .addr B012_84B7             ; 848D
    .addr B012_84B7             ; 848F
    .addr B012_84B7             ; 8491
    .addr B012_84B7             ; 8493
    .addr B012_84B7             ; 8495
    .addr B012_84B7             ; 8497
    .addr B012_84B7             ; 8499
    .addr B012_84B7             ; 849B
    .addr B012_84B7             ; 849D
    .addr B012_84B7             ; 849F
    .addr B012_84B7             ; 84A1
    .addr B012_84B7             ; 84A3
    .addr B012_84B7             ; 84A5
    .addr B012_84B7             ; 84A7
    .addr B012_84B7             ; 84A9
    .addr B012_84B7             ; 84AB
    .addr B012_84B7             ; 84AD
    .addr B012_84B7             ; 84AF
    .addr B012_84B7             ; 84B1
    .addr B012_84B7             ; 84B3
    .addr B012_84B7             ; 84B5
B012_84B7:
; data region $0244B7-$024AB6 (map): bank 012 $84B7-$8AB6: six 256-byte collision screens (16 x 16 cells) named by the $74 tables of maps 0-3; GetMapCollision ($EE3D) reads the cell under a test point
    .incbin "baserom.bin", $0244B7, $0600   ; 44% read by CPU
; data region $024AB7-$024AFE (map): bank 012 $8AB7-$8AFE: collision quadrant table ($78 of maps 0-3), 4 bytes per cell value 0-17 (the values found in the six collision screens), read by GetMapCollision
    .byte $00,$00,$00,$00,$00,$82,$00,$82,$02,$02,$02,$02,$82,$00,$82,$00
    .byte $84,$04,$84,$04,$04,$04,$04,$04,$84,$00,$84,$00,$00,$84,$00,$84
    .byte $04,$84,$04,$84,$00,$83,$00,$83,$03,$03,$03,$03,$03,$83,$03,$83
    .byte $83,$03,$83,$03,$83,$00,$83,$00,$03,$00,$03,$03,$02,$03,$02,$03
    .byte $00,$80,$00,$00,$03,$02,$03,$02
B012_8AFF:
; data region $024AFF-$024AFF (map): bank 012 $8AFF-$8AFF: low byte of entry 0 ($8B3B, screen row 0) of the 30-word screen table $8AFF of map 0 (header $8447 +10), read by GetMapMetatile $CA39 (LDA (MapScreenTable),Y with Y = 2 * screen row) when the map is drawn at screen row 0, the top of the map, where stage 0 ends (BanditRacerCheckStage0End $AE7E, bank 011: player Y below $0088 in screen 0)
    .addr B012_8B3B             ; 8AFF
    .addr B012_8B3B             ; 8B01
    .addr B012_8B3B             ; 8B03
    .addr B012_8B3B             ; 8B05
    .addr B012_8B3B             ; 8B07
    .addr B012_8B3B             ; 8B09
    .addr B012_8B3B             ; 8B0B
    .addr B012_8B3B             ; 8B0D
    .addr B012_8B3B             ; 8B0F
    .addr B012_8B3B             ; 8B11
    .addr B012_8B3B             ; 8B13
    .addr B012_8B3B             ; 8B15
    .addr B012_8B3B             ; 8B17
    .addr B012_8B3B             ; 8B19
    .addr B012_8B3B             ; 8B1B
    .addr B012_8B3B             ; 8B1D
    .addr B012_8B3B             ; 8B1F
    .addr B012_8B3B             ; 8B21
    .addr B012_8B3B             ; 8B23
    .addr B012_8B3B             ; 8B25
    .addr B012_8B3B             ; 8B27
    .addr B012_8B3B             ; 8B29
    .addr B012_8B3B             ; 8B2B
    .addr B012_8B3B             ; 8B2D
    .addr B012_8B3B             ; 8B2F
    .addr B012_8B3B             ; 8B31
    .addr B012_8B3B             ; 8B33
    .addr B012_8B3B             ; 8B35
    .addr B012_8B3B             ; 8B37
    .addr B012_8B3B             ; 8B39
B012_8B3B:
; data region $024B3B-$02513A (map): bank 012 $8B3B-$913A: six 256-byte metatile screens named by the $6E tables of maps 0-3, read whole by GetMapMetatile ($CA36) while the map is drawn
    .incbin "baserom.bin", $024B3B, $0600   ; 100% read by CPU
; data region $02513B-$02528E (map): bank 012 $913B-$928E: metatile table ($70 of maps 0-3), 5 bytes per metatile 0-67 (all values found in the six screens), read by GetMapMetatile
    .byte $00,$00,$00,$00,$00,$00,$01,$00,$0B,$03,$02,$02,$02,$02,$03,$02
    .byte $03,$02,$03,$03,$04,$02,$04,$02,$03,$05,$00,$0C,$00,$03,$00,$06
    .byte $0D,$0E,$01,$07,$08,$0F,$10,$01,$09,$0A,$11,$12,$01,$13,$14,$1D
    .byte $1E,$01,$15,$16,$1F,$20,$01,$17,$18,$21,$22,$01,$19,$1A,$23,$24
    .byte $01,$1B,$1C,$25,$26,$01,$27,$28,$00,$00,$00,$29,$2A,$00,$00,$00
    .byte $00,$2B,$00,$30,$00,$2C,$2D,$31,$32,$00,$2E,$2F,$33,$34,$00,$00
    .byte $00,$35,$36,$02,$37,$38,$00,$00,$03,$39,$3A,$3B,$3C,$01,$3D,$3E
    .byte $3F,$40,$00,$41,$42,$47,$48,$02,$43,$44,$48,$44,$02,$45,$46,$47
    .byte $47,$02,$49,$4A,$47,$48,$02,$47,$48,$47,$48,$02,$48,$44,$48,$44
    .byte $02,$47,$47,$47,$47,$02,$4B,$4C,$4D,$4E,$02,$4F,$02,$00,$00,$00
    .byte $4B,$50,$4D,$55,$02,$51,$52,$56,$57,$02,$53,$54,$57,$58,$02,$02
    .byte $02,$00,$00,$00,$00,$59,$00,$5E,$03,$5A,$02,$5F,$02,$03,$5B,$02
    .byte $60,$61,$03,$5C,$5D,$62,$63,$03,$59,$5A,$5E,$5F,$03,$02,$5C,$02
    .byte $62,$03,$5D,$00,$63,$00,$03,$42,$43,$48,$48,$02,$44,$45,$44,$47
    .byte $02,$46,$64,$47,$48,$02,$48,$48,$48,$48,$02,$44,$47,$44,$47,$02
    .byte $65,$66,$47,$48,$02,$02,$00,$02,$00,$00,$67,$68,$4E,$69,$02,$6A
    .byte $6B,$6F,$70,$02,$52,$6C,$70,$71,$02,$6D,$6E,$72,$73,$02,$02,$02
    .byte $02,$00,$00,$02,$00,$00,$00,$00,$74,$75,$79,$7A,$03,$02,$76,$7B
    .byte $7C,$03,$02,$77,$02,$7D,$03,$78,$00,$7E,$00,$03,$00,$74,$00,$79
    .byte $03,$75,$02,$7A,$02,$03,$77,$78,$7D,$7E,$03,$03,$04,$03,$04,$03
    .byte $02,$5B,$02,$60,$03,$02,$02,$61,$02,$03,$02,$02,$02,$7B,$03,$76
    .byte $02,$7C,$02,$03
; data region $02528F-$0252F2 (unused): bank 012 $928F-$92F2: metatiles 68-87 (5 bytes each: four tiles and the attribute) of the metatile table $913B of maps 0-3 (header +12), the format GetMapMetatile $CA44-$CA7E reads at $913B + 5 * number: the six map screens $8B3B-$913A use only metatiles 0-67, so these are never read; no recording reads them
    .byte $7F,$80,$83,$84,$01,$80,$80,$85,$86,$01,$80,$80,$87,$88,$01,$81
    .byte $82,$89,$8A,$03,$82,$82,$8B,$8C,$03,$82,$82,$8D,$8E,$03,$82,$7F
    .byte $8F,$83,$03,$80,$80,$90,$91,$01,$80,$80,$88,$92,$01,$81,$82,$89
    .byte $93,$03,$82,$7F,$94,$83,$03,$80,$80,$84,$95,$01,$80,$80,$88,$88
    .byte $01,$80,$81,$96,$89,$01,$82,$82,$97,$98,$03,$82,$82,$8A,$00,$03
    .byte $99,$9A,$00,$00,$00,$9A,$9A,$00,$00,$00,$9A,$99,$00,$00,$00,$9A
    .byte $00,$00,$00,$00
B012_92F3:
    .byte $28,$08,$09,$0E,$28,$0E,$2A,$19,$28,$05,$35,$21,$28,$0E,$10,$20
; data region $025303-$025623 (map): bank 012 $9303-$9623: map 0 object list (pointer at byte 4 of map record $C0F7), 50 entries of 16 bytes and the $FF end mark, walked in order by SpawnMapObjects ($D0C8) as the camera crosses the 1 x 30 map
    .byte $01,$01,$00,$00,$40,$1C,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$D0,$1B,$38,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$E0,$1A,$60,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$40,$1A,$40,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$00,$1A,$58,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$40,$19,$38,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$00,$19,$60,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$40,$18,$38,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$00,$18,$48,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$40,$17,$58,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$00,$16,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$80,$15,$48,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$00,$15,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$90,$14,$58,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$00,$14,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$80,$13,$48,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$13,$48,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$80,$12,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$00,$12,$48,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$C0,$11,$48,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$11,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$80,$10,$68,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$10,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$80,$0F,$48,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$00,$0F,$48,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$80,$0E,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$0E,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$60,$0D,$48,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$20,$0D,$58,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$E0,$0C,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$10,$0C,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$60,$0B,$38,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$00,$0B,$48,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$70,$0A,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$20,$0A,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$60,$09,$38,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$D0,$08,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$00,$08,$48,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$90,$07,$58,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$00,$07,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$40,$06,$48,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$06,$38,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$00,$05,$38,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$C0,$04,$48,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$00,$04,$48,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$80,$03,$48,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$03,$48,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$00,$02,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$60,$01,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$00,$01,$48,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $FF
; data region $025624-$025624 (unused): bank 012 $9624-$9624: second $FF after the $FF end mark of the object list of map 0 (map record 0 at $C0F7: +6/+7 = $9624, a word nothing reads): SpawnMapObjects $D121-$D127 returns at the first $FF, so this byte is never read
    .byte $FF
; data region $025625-$0256B2 (map): bank 012 $9625-$96B2: map 1 header (22 bytes read by LoadMap), collision-screen table $963B and screen table $9677 (30 words each: 1 x 30 screens per the header)
    .byte $1E,$01,$E0,$01,$10,$00,$00,$00,$9B,$00,$77,$96,$3B,$91,$F3,$92
    .byte $5D,$84,$3B,$96,$B7,$8A,$B7,$84,$B7,$84,$B7,$84,$B7,$85,$B7,$86
    .byte $B7,$84,$B7,$84,$B7,$84,$B7,$85,$B7,$86,$B7,$84,$B7,$84,$B7,$84
    .byte $B7,$84,$B7,$85,$B7,$86,$B7,$85,$B7,$86,$B7,$84,$B7,$84,$B7,$84
    .byte $B7,$85,$B7,$86,$B7,$84,$B7,$84,$B7,$85,$B7,$86,$B7,$84,$B7,$84
    .byte $B7,$84,$3B,$8B,$3B,$8B,$3B,$8B,$3B,$8C,$3B,$8D,$3B,$8B,$3B,$8B
    .byte $3B,$8B,$3B,$8C,$3B,$8D,$3B,$8B,$3B,$8B,$3B,$8B,$3B,$8B,$3B,$8C
    .byte $3B,$8D,$3B,$8C,$3B,$8D,$3B,$8B,$3B,$8B,$3B,$8B,$3B,$8C,$3B,$8D
    .byte $3B,$8B,$3B,$8B,$3B,$8C,$3B,$8D,$3B,$8B,$3B,$8B,$3B,$8B
; data region $0256B3-$025933 (map): bank 012 $96B3-$9933: map 1 object list (record $C0FF +4), 40 entries of 16 bytes + $FF end mark, SpawnMapObjects ($D0C8)
    .byte $05,$01,$00,$00,$40,$1C,$48,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$D0,$1B,$68,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$00,$1B,$58,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$80,$19,$88,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$20,$19,$78,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$B0,$18,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$00,$18,$38,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$C0,$17,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$E0,$16,$78,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$60,$16,$A8,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$00,$16,$B8,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$60,$15,$78,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$A0,$14,$48,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$60,$14,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$00,$14,$48,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$C0,$13,$58,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$E0,$12,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$B0,$11,$88,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$80,$10,$78,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$00,$10,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$B0,$0E,$98,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$0E,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$80,$0D,$58,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$00,$0D,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$20,$0C,$48,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$80,$0A,$38,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$E0,$09,$78,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$F0,$08,$B8,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$40,$08,$78,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$C0,$07,$48,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$60,$07,$68,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$00,$07,$38,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$90,$06,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$80,$05,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$C0,$04,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$C0,$03,$98,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$E0,$02,$58,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$02,$48,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$80,$01,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$00,$01,$68,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $FF
; data region $025934-$025934 (unused): bank 012 $9934-$9934: second $FF after the $FF end mark of the object list of map 1 (map record 1 at $C0FF: +6/+7 = $9934, a word nothing reads): SpawnMapObjects $D121-$D127 returns at the first $FF, so this byte is never read
    .byte $FF
; data region $025935-$0259C2 (map): bank 012 $9935-$99C2: map 2 header (LoadMap), collision-screen table $994B and screen table $9987 (30 words each)
    .byte $1E,$01,$E0,$01,$10,$00,$00,$00,$9B,$00,$87,$99,$3B,$91,$F3,$92
    .byte $5D,$84,$4B,$99,$B7,$8A,$B7,$89,$B7,$87,$B7,$88,$B7,$89,$B7,$85
    .byte $B7,$86,$B7,$84,$B7,$87,$B7,$88,$B7,$88,$B7,$89,$B7,$84,$B7,$84
    .byte $B7,$84,$B7,$85,$B7,$86,$B7,$87,$B7,$88,$B7,$89,$B7,$84,$B7,$85
    .byte $B7,$86,$B7,$87,$B7,$88,$B7,$89,$B7,$85,$B7,$86,$B7,$87,$B7,$89
    .byte $B7,$84,$3B,$90,$3B,$8E,$3B,$8F,$3B,$90,$3B,$8C,$3B,$8D,$3B,$8B
    .byte $3B,$8E,$3B,$8F,$3B,$8F,$3B,$90,$3B,$8B,$3B,$8B,$3B,$8B,$3B,$8C
    .byte $3B,$8D,$3B,$8E,$3B,$8F,$3B,$90,$3B,$8B,$3B,$8C,$3B,$8D,$3B,$8E
    .byte $3B,$8F,$3B,$90,$3B,$8C,$3B,$8D,$3B,$8E,$3B,$90,$3B,$8B
; data region $0259C3-$025C93 (map): bank 012 $99C3-$9C93: map 2 object list (record $C107 +4), 45 entries + $FF end mark, SpawnMapObjects ($D0C8)
    .byte $02,$00,$00,$00,$00,$1C,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$40,$1B,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$40,$1A,$A8,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$E0,$19,$C8,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$40,$19,$88,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$80,$18,$88,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$50,$17,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$00,$17,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$C0,$16,$48,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$60,$16,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$90,$15,$88,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$15,$B8,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$20,$14,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$D0,$13,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$60,$13,$48,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$00,$13,$58,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$B0,$12,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$12,$78,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$40,$11,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$80,$10,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$00,$10,$48,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$20,$0F,$A8,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$60,$0E,$98,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$E0,$0D,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$00,$0D,$68,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$40,$0D,$48,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$20,$0D,$48,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$80,$0C,$58,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$50,$0C,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$00,$0C,$68,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$40,$0B,$38,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$C0,$09,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$00,$09,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$08,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$07,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$80,$06,$58,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$40,$06,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$05,$B8,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$40,$04,$88,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$D0,$03,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$D0,$02,$68,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$80,$02,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$00,$02,$58,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$40,$01,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$00,$01,$48,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $FF
; data region $025C94-$025C94 (unused): bank 012 $9C94-$9C94: second $FF after the $FF end mark of the object list of map 2 (map record 2 at $C107: +6/+7 = $9C94, a word nothing reads): SpawnMapObjects $D121-$D127 returns at the first $FF, so this byte is never read
    .byte $FF
; data region $025C95-$025D22 (map): bank 012 $9C95-$9D22: map 3 header (LoadMap), collision-screen table $9CAB and screen table $9CE7 (30 words each)
    .byte $1E,$01,$E0,$01,$10,$00,$00,$00,$9B,$00,$E7,$9C,$3B,$91,$F3,$92
    .byte $5D,$84,$AB,$9C,$B7,$8A,$B7,$84,$B7,$87,$B7,$88,$B7,$89,$B7,$85
    .byte $B7,$86,$B7,$87,$B7,$89,$B7,$84,$B7,$87,$B7,$88,$B7,$89,$B7,$87
    .byte $B7,$88,$B7,$89,$B7,$85,$B7,$86,$B7,$87,$B7,$88,$B7,$89,$B7,$84
    .byte $B7,$87,$B7,$88,$B7,$89,$B7,$87,$B7,$89,$B7,$84,$B7,$87,$B7,$89
    .byte $B7,$84,$3B,$8B,$3B,$8E,$3B,$8F,$3B,$90,$3B,$8C,$3B,$8D,$3B,$8E
    .byte $3B,$90,$3B,$8B,$3B,$8E,$3B,$8F,$3B,$90,$3B,$8E,$3B,$8F,$3B,$90
    .byte $3B,$8C,$3B,$8D,$3B,$8E,$3B,$8F,$3B,$90,$3B,$8B,$3B,$8E,$3B,$8F
    .byte $3B,$90,$3B,$8E,$3B,$90,$3B,$8B,$3B,$8E,$3B,$90,$3B,$8B
; data region $025D23-$025F93 (map): bank 012 $9D23-$9F93: map 3 object list (record $C10F +4), 39 entries + $FF end mark, SpawnMapObjects ($D0C8)
    .byte $01,$01,$00,$00,$C0,$1C,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$1C,$78,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$D0,$1B,$58,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$40,$1B,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$E0,$1A,$48,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$40,$1A,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$00,$1A,$48,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$50,$19,$88,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$80,$18,$38,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$D0,$16,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$60,$16,$58,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$00,$16,$70,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$80,$15,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$00,$15,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$C0,$14,$38,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$40,$14,$38,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$50,$13,$80,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$40,$12,$70,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$80,$11,$50,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $04,$00,$00,$00,$00,$11,$60,$00,$05,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$00,$10,$B8,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$40,$0F,$88,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$80,$0D,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$00,$0D,$68,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$40,$0C,$58,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$80,$0B,$88,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$C0,$0A,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$40,$0A,$60,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$80,$08,$48,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $05,$01,$00,$00,$D0,$07,$58,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$F0,$06,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$00,$06,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$D0,$05,$58,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$00,$05,$B8,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $01,$01,$00,$00,$80,$04,$A8,$00,$02,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$00,$02,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $03,$00,$00,$00,$80,$01,$58,$00,$04,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$20,$01,$58,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $02,$00,$00,$00,$D0,$00,$48,$00,$33,$00,$FF,$00,$01,$02,$04,$00
    .byte $FF
; data region $025F94-$025FFF (other): $00 fill from the end of the map 3 object list ($FF end mark at $9F93) to the end of bank 012
    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
