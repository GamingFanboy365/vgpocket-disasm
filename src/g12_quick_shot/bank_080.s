; Quick Shot -- bank $080, file $100000-$101FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 452, graphics 146, untouched 7604
.segment "BANK_080"

    .byte $00,$1B,$80,$3F,$80,$63,$80,$87,$80,$AB,$80,$CF,$80,$E7,$80,$FF
; data region $100010-$100010 (table): bank 080 $8001: frame pointer 7 (high byte), read by DrawObject ($F50B) for object type 8 (frame list at $A1EB)
    .byte $80,$17,$81,$43,$81,$C7,$81,$EF,$81,$17,$82,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$B7,$81,$04,$04,$06,$03,$08,$08,$08,$08,$04,$04,$F8
    .byte $F8,$00,$03,$F8,$00,$01,$03,$00,$F8,$02,$03,$00,$00,$03,$03,$04
    .byte $00,$87,$81,$00,$00,$00,$00,$00,$00,$04,$05,$03,$05,$08,$08,$08
    .byte $08,$08,$04,$F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00,$00
    .byte $00,$07,$00,$08,$00,$00,$00,$97,$81,$00,$00,$00,$00,$08,$08,$08
    .byte $08,$08,$08,$08,$08,$0C,$04,$F8,$F8,$08,$01,$F8,$00,$09,$01,$00
    .byte $F8,$0A,$01,$00,$00,$0B,$01,$0C,$00,$00,$00,$97,$81,$00,$00,$00
    .byte $00,$08,$08,$08,$08,$08,$08,$08,$08,$10,$04,$F8,$F8,$0C,$01,$F8
    .byte $00,$0D,$01,$00,$F8,$0E,$01,$00,$00,$0F,$01,$10,$00,$00,$00,$97
    .byte $81,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$13,$04,$F8
    .byte $F8,$10,$01,$F8,$00,$11,$01,$00,$F8,$0E,$01,$00,$00,$12,$01,$13
    .byte $00,$87,$81,$00,$00,$00,$00,$00,$00,$01,$01,$03,$03,$03,$03,$05
    .byte $05,$14,$01,$FD,$FD,$13,$00
; data region $1000E7-$1000F8 (sprite): bank 080 $80E7: frame 6 header +0..+$11 (CHR address, palette pointers, hitbox), read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject when object type 6 (frame list at $A1AC) takes its first frame
    .byte $14,$00,$00,$00,$00,$00,$A7,$81,$00,$00,$01,$01,$03,$03,$03,$03
    .byte $05,$05,$15
; data region $1000FA-$1000FE (sprite): bank 080 $80E7: frame 6 +$13 count 1 and its sprite entry, read by DrawObjectSprites ($F698) for object type 6
    .byte $01,$FD,$FD,$14,$02,$15,$00
; data region $100101-$100101 (sprite): bank 080 $80FF: frame 7 header +2 (first palette pointer), read by SetObjectPalettes for object type 8
    .byte $00,$00,$00,$00,$A7,$81,$00,$00,$02,$01,$04,$03,$03,$03,$05,$05
    .byte $16,$01,$FD,$FD,$15,$02,$16,$00,$00,$00,$97,$81,$00,$00,$00,$00
    .byte $08,$0C,$08,$0C,$08,$0C,$08,$0C,$1C,$06,$F8,$F4,$16,$01,$F8,$FC
    .byte $17,$01,$F8,$04,$18,$01,$00,$F4,$19,$01,$00,$FC,$1A,$01,$00,$04
    .byte $1B,$01,$1C,$00,$87,$81,$00,$00,$00,$00,$00,$00,$08,$18,$08,$18
    .byte $08,$18,$08,$18,$28,$0C,$F8,$E8,$1C,$00,$F8,$F0,$1D,$00,$F8,$F8
    .byte $1E,$00,$F8,$00,$1F,$00,$F8,$08,$20,$00,$F8,$10,$21,$00,$00,$E8
    .byte $22,$00,$00,$F0,$23,$00,$00,$F8,$24,$00,$00,$00,$25,$00,$00,$08
    .byte $26,$00,$00,$10,$27,$00,$3B,$38,$10,$20,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$3B,$3B,$28,$16,$20,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$3B,$3B
; data region $1001A8-$1001B6 (palette): bank 080 $81A7: sprite palette (+1..+$0F) named by frames 6 and 7 (+6), read by SetObjectPalettes ($F5E0) for object types 6 and 8
    .incbin "baserom.bin", $1001A8, $1E58   ; 1% drawn as graphics, 1% read by CPU
