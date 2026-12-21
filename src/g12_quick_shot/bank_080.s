; Quick Shot -- bank $080, file $100000-$101FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 452, graphics 146, untouched 7604
.segment "BANK_080"

    .byte $00
B080_8001:
    .addr B080_801B             ; 8001
    .addr B080_803F             ; 8003
    .addr B080_8063             ; 8005
    .addr B080_8087             ; 8007
    .addr B080_80AB             ; 8009
    .addr B080_80CF             ; 800B
    .addr B080_80E7             ; 800D
    .addr B080_80FF             ; 800F
    .addr B080_8117             ; 8011
    .addr B080_8143             ; 8013
    .addr B080_81C7             ; 8015
    .addr B080_81EF             ; 8017
    .addr B080_8217             ; 8019
B080_801B:
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B080_81B7             ; 8023
    .byte $04,$04,$06,$03,$08,$08,$08,$08,$04,$04,$F8,$F8,$00,$03,$F8,$00
    .byte $01,$03,$00,$F8,$02,$03,$00,$00,$03,$03
B080_803F:
; data region $10003F-$100062 (unused): bank 080 $803F-$8062: sprite frame 1 (header: CHR word $0004, palette pointer $8187, hitbox bytes, then 4 sprite entries from +$13), entry 1 of the frame table $8001; frame 1 is only in the frame list of object type 9 (record $A201, list byte $01), and ObjFrame ($08BB) is set only from frame lists (EVTActFun $EA8C; $EA04/$EA22 store $FF); type 9 is spawned only by the uncalled routine $B4C4 (the other SpawnType stores give 0, 3, 4, $0A, $0B and the tables $A3CB, $AD58, $B4B9 with 0-8); DrawSpriteByIndex ($F7B6), which could draw any frame, has no caller
    .byte $04,$00
    .addr B080_8187             ; 8041
    .byte $00,$00,$00,$00,$00,$00,$04,$05,$03,$05,$08,$08,$08,$08,$08,$04
    .byte $F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00,$00,$00,$07,$00
B080_8063:
    .byte $08,$00,$00,$00
    .addr B080_8197             ; 8067
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$04,$F8,$F8
    .byte $08,$01,$F8,$00,$09,$01,$00,$F8,$0A,$01,$00,$00,$0B,$01
B080_8087:
; data region $100087-$100099 (unused): bank 080 $8087-$8099: header +0..+$12 of sprite frame 3 (CHR word $000C, palette pointer $8197, hitbox), the middle frame of object type 4's list 2,3,4 ($A171); EVTActFun ($EA68) reloads a header (ObjHitClass bit 7 -> SetObjectChrBanks/Palettes/Hitbox in DrawObject $F526) only when ObjSpriteAttr bit 3 is clear or the old frame is $FF; every spawn stores SpawnSpriteAttr $0A (bit 3 set: $A3B7, $A985, $AC88, $ACE2, $AD44, $B4A5, $BF00) except the title cursor's $22 ($C45D, type 0), the map spawner $D4F1 never runs ($87 = $80 only in the uncalled $C355), and ObjConvert bit 4 (keep the animation frame across an action change) is never set ($80 at $EDE7, $40 at $E9FF), so after type 4's first frame (2) only +$13 on (DrawObjectSprites) is read
    .byte $0C,$00,$00,$00
    .addr B080_8197             ; 808B
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$10,$04,$F8,$F8
    .byte $0C,$01,$F8,$00,$0D,$01,$00,$F8,$0E,$01,$00,$00,$0F,$01
B080_80AB:
; data region $1000AB-$1000BD (unused): bank 080 $80AB-$80BD: header +0..+$12 of sprite frame 4 (CHR word $0010, palette pointer $8197, hitbox), the last frame of object type 4's list 2,3,4; never reloaded, for the reasons given for frame 3 at $8087 (all spawns have ObjSpriteAttr bit 3 set, the list holds no $FF)
    .byte $10,$00,$00,$00
    .addr B080_8197             ; 80AF
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$13,$04,$F8,$F8
    .byte $10,$01,$F8,$00,$11,$01,$00,$F8,$0E,$01,$00,$00,$12,$01
B080_80CF:
    .byte $13,$00
    .addr B080_8187             ; 80D1
    .byte $00,$00,$00,$00,$00,$00,$01,$01,$03,$03,$03,$03,$05,$05,$14,$01
    .byte $FD,$FD,$13,$00
B080_80E7:
; data region $1000E7-$1000F8 (sprite): bank 080 $80E7: frame 6 header +0..+$11 (CHR address, palette pointers, hitbox), read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject when object type 6 (frame list at $A1AC) takes its first frame
    .byte $14,$00,$00,$00,$00,$00
    .addr B080_81A7             ; 80ED
    .byte $00,$00,$01,$01,$03,$03,$03,$03,$05,$05
; data region $1000F9-$1000F9 (unused): bank 080 $80F9: byte +$12 of the frame 6 record $80E7 (value $15); the kernel reads +0/+1 (SetObjectChrBanks $F574), +2..+9 (SetObjectPalettes, loop ends at Y = $0A, $F68E), +$0A..+$11 (SetObjectHitbox, LDY #$0A and seven INY from $F542) and +$13 on (DrawObjectSprites, LDY #$13 at $F698), so +$12 is never read
    .byte $15
; data region $1000FA-$1000FE (sprite): bank 080 $80E7: frame 6 +$13 count 1 and its sprite entry, read by DrawObjectSprites ($F698) for object type 6
    .byte $01,$FD,$FD,$14,$02
B080_80FF:
; data region $1000FF-$1000FF (sprite): bank 080 $80FF: frame 7 header +0 (low byte of the CHR word), read by SetObjectChrBanks ($F574: LDY #$00 / LDA ($04),Y) from DrawObject when object type 8 (records $A1DD, frame list = frame 7) loads its frame header; the same header's +1 is read in the recordings and +2 is listed above
    .byte $15,$00
B080_8101:
; data region $100101-$100101 (sprite): bank 080 $80FF: frame 7 header +2 (first palette pointer), read by SetObjectPalettes for object type 8
    .byte $00
B080_8102:
    .byte $00,$00,$00
    .addr B080_81A7             ; 8105
    .byte $00,$00,$02,$01,$04,$03,$03,$03,$05,$05,$16,$01,$FD,$FD,$15,$02
B080_8117:
    .byte $16,$00,$00,$00
    .addr B080_8197             ; 811B
    .byte $00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$1C,$06,$F8,$F4
    .byte $16,$01,$F8,$FC,$17,$01,$F8,$04,$18,$01,$00,$F4,$19,$01,$00,$FC
    .byte $1A,$01,$00,$04,$1B,$01
B080_8143:
    .byte $1C,$00
    .addr B080_8187             ; 8145
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18,$28,$0C
    .byte $F8,$E8,$1C,$00,$F8,$F0,$1D,$00,$F8,$F8,$1E,$00,$F8,$00,$1F,$00
    .byte $F8,$08,$20,$00,$F8,$10,$21,$00,$00,$E8,$22,$00,$00,$F0,$23,$00
    .byte $00,$F8,$24,$00,$00,$00,$25,$00,$00,$08,$26,$00,$00,$10,$27,$00
B080_8187:
; data region $100187-$100187 (unused): bank 080 $8187: byte +0 of the sprite palette block $8187 (pointed at by frame records 1, 5 and 9); SetObjectPalettes copies a block with LDY #$00 / INY before its first LDA ($00),Y ($F607-$F60B), so +0 of every block is skipped; the value is the $3B fill of the blocks' unused colours
    .byte $3B,$38,$10,$20,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B080_8197:
; data region $100197-$100197 (unused): bank 080 $8197: byte +0 of the sprite palette block $8197 (frame records 2, 3, 4, 8), never read: SetObjectPalettes starts at +1 ($F607-$F60B)
    .byte $3B,$28,$16,$20,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B080_81A7:
; data region $1001A7-$1001A7 (unused): bank 080 $81A7: byte +0 of the sprite palette block $81A7 (frame records 6, 7), never read: SetObjectPalettes starts at +1 ($F607-$F60B)
    .byte $3B
; data region $1001A8-$1001B6 (palette): bank 080 $81A7: sprite palette (+1..+$0F) named by frames 6 and 7 (+6), read by SetObjectPalettes ($F5E0) for object types 6 and 8
    .byte $07,$20,$1C,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B080_81B7:
; data region $1001B7-$1001B7 (unused): bank 080 $81B7: byte +0 of the sprite palette block $81B7 (frame record 0), never read: SetObjectPalettes starts at +1 ($F607-$F60B)
    .byte $3B,$2D,$0E,$1C,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B080_81C7:
    .byte $40,$00
    .addr B080_823B             ; 81C9
    .byte $00,$00,$00,$00,$00,$00,$04,$14,$04,$14,$04,$14,$04,$14,$04,$05
    .byte $FC,$EC,$00,$00,$FC,$F4,$01,$00,$FC,$FC,$02,$00,$FC,$04,$03,$00
    .byte $FC,$0C,$01,$00
B080_81EF:
    .byte $44,$00
    .addr B080_823B             ; 81F1
    .byte $00,$00,$00,$00,$00,$00,$04,$14,$04,$14,$04,$14,$04,$14,$07,$05
    .byte $FC,$EC,$00,$00,$FC,$F4,$04,$00,$FC,$FC,$05,$00,$FC,$04,$03,$00
    .byte $FC,$0C,$06,$00
B080_8217:
    .byte $47,$00
    .addr B080_823B             ; 8219
    .byte $00,$00,$00,$00,$00,$00,$04,$10,$04,$10,$04,$10,$04,$10,$09,$04
    .byte $FC,$F0,$06,$00,$FC,$F8,$07,$00,$FC,$00,$08,$00,$FC,$08,$01,$00
B080_823B:
; data region $10023B-$10023B (unused): bank 080 $823B: byte +0 of the sprite palette block $823B (frame records 10, 11, 12), never read: SetObjectPalettes starts at +1 ($F607-$F60B)
    .byte $3B,$0E,$20,$34,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
; data region $10024B-$10027A (unused): bank 080 $824B-$827A: the other three 16-byte blocks of the 64-byte palette group $823B-$827A (all $3B, the fill colour of the unused palette entries; zeros follow at $827B); the frame records point only at its first block $823B, and no instruction operand in the code banks reaches $824B-$827A (word hits only in the data bank 083)
    .incbin "baserom.bin", $10024B, $1DB5   ; 1% drawn as graphics
