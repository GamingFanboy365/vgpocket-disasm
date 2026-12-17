; Shared engine (10 games) -- bank $01A, file $034000-$035FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1234, graphics 0, untouched 6958
.segment "BANK_01A"

Bank01A = *                  ; bank start, for the .assert lines below
    .byte $0A
    .assert * - Bank01A = SpriteFrames - $8000, error, "SpriteFrames must stay at $8001: code reads it there in every bank mapped at $8000 (data/banks)"
    .addr B01A_804F             ; 8001
    .addr B01A_8073             ; 8003
    .addr B01A_8097             ; 8005
    .addr B01A_80BB             ; 8007
    .addr B01A_80DF             ; 8009
    .addr B01A_8103             ; 800B
    .addr B01A_8127             ; 800D
    .addr B01A_814B             ; 800F
    .addr B01A_816F             ; 8011
    .addr B01A_8193             ; 8013
    .addr B01A_81B7             ; 8015
    .addr B01A_81DB             ; 8017
    .addr B01A_81FF             ; 8019
    .addr B01A_8223             ; 801B
    .addr B01A_8247             ; 801D
    .addr B01A_826B             ; 801F
    .addr B01A_828F             ; 8021
    .addr B01A_82B3             ; 8023
    .addr B01A_82D7             ; 8025
    .addr B01A_82FB             ; 8027
    .addr B01A_831F             ; 8029
    .addr B01A_8343             ; 802B
    .addr B01A_8367             ; 802D
    .addr B01A_839F             ; 802F
    .addr B01A_83D7             ; 8031
    .addr B01A_840F             ; 8033
    .byte $90,$06,$C0,$06
    .addr B01A_84A7             ; 8039
    .byte $CF,$84
    .addr B01A_84F3             ; 803D
    .addr B01A_8527             ; 803F
    .byte $5B,$85,$8B,$85,$BF,$85,$F7,$85,$2F,$86,$67,$86
    .addr B01A_869F             ; 804D
B01A_804F:
    .byte $00,$07
    .addr B01A_86C7             ; 8051
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$05,$08,$08,$08,$08
; data region $034061-$034061 (unused): byte +$12 of sprite frame 0 (pointer $804F in the frame table $8001 of bank 01A): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $B6,$04,$F8,$F8,$00,$00,$F8,$00,$01,$00,$00,$F8,$02,$00,$00,$00
    .byte $03,$00
B01A_8073:
    .byte $00,$07
    .addr B01A_86C7             ; 8075
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$05,$08,$08,$08,$08
; data region $034085-$034085 (unused): byte +$12 of sprite frame 1 (pointer $8073 in the frame table $8001 of bank 01A): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $B6,$04,$F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00,$00,$00
    .byte $07,$00
B01A_8097:
    .byte $00,$07
    .addr B01A_86C7             ; 8099
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$05,$08,$08,$08,$08,$B6,$04
    .byte $F8,$F8,$08,$00,$F8,$00,$09,$00,$00,$F8,$0A,$00,$00,$00,$0B,$00
B01A_80BB:
    .byte $00,$07
    .addr B01A_86C7             ; 80BD
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$05,$08,$08,$08,$08
; data region $0340CD-$0340CD (unused): byte +$12 of sprite frame 3 (pointer $80BB in the frame table $8001 of bank 01A): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $B6,$04,$F8,$F8,$0C,$00,$F8,$00,$0D,$00,$00,$F8,$0E,$00,$00,$00
    .byte $0F,$00
B01A_80DF:
    .byte $00,$07,$00,$00
    .addr B01A_86CB             ; 80E3
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8
    .byte $10,$01,$F8,$00,$11,$01,$00,$F8,$12,$01,$00,$00,$13,$01
B01A_8103:
    .byte $00,$07,$00,$00
    .addr B01A_86CB             ; 8107
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8
    .byte $14,$01,$F8,$00,$15,$01,$00,$F8,$16,$01,$00,$00,$17,$01
B01A_8127:
    .byte $00,$07
    .addr B01A_86C7             ; 8129
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04
    .byte $F8,$F8,$18,$00,$F8,$00,$19,$00,$00,$F8,$1A,$00,$00,$00,$1B,$00
B01A_814B:
    .byte $00,$07
    .addr B01A_86C7             ; 814D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04
    .byte $F8,$F8,$1C,$00,$F8,$00,$1D,$00,$00,$F8,$1E,$00,$00,$00,$1F,$00
B01A_816F:
    .byte $00,$07
    .addr B01A_86C7             ; 8171
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04
    .byte $F8,$F8,$20,$00,$F8,$00,$21,$00,$00,$F8,$22,$00,$00,$00,$23,$00
B01A_8193:
    .byte $00,$07,$00,$00
    .addr B01A_86CB             ; 8197
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8
    .byte $24,$01,$F8,$00,$25,$01,$00,$F8,$26,$01,$00,$00,$27,$01
B01A_81B7:
    .byte $00,$07
    .addr B01A_86C7             ; 81B9
    .addr B01A_86CB             ; 81BB
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8
    .byte $28,$01,$F8,$00,$29,$01,$00,$F8,$2A,$01,$00,$00,$2B,$00
B01A_81DB:
    .byte $00,$07,$00,$00
    .addr B01A_86CB             ; 81DF
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8
    .byte $2C,$01,$F8,$00,$29,$01,$00,$F8,$2D,$01,$00,$00,$2E,$01
B01A_81FF:
    .byte $00,$07,$00,$00,$00,$00
    .addr B01A_86CF             ; 8205
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8,$2F,$02
    .byte $F8,$00,$30,$02,$00,$F8,$31,$02,$00,$00,$32,$02
B01A_8223:
    .byte $00,$07,$00,$00,$00,$00
    .addr B01A_86CF             ; 8229
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8,$33,$02
    .byte $F8,$00,$34,$02,$00,$F8,$35,$02,$00,$00,$36,$02
B01A_8247:
    .byte $00,$07,$00,$00,$00,$00
    .addr B01A_86CF             ; 824D
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8,$37,$02
    .byte $F8,$00,$38,$02,$00,$F8,$39,$02,$00,$00,$3A,$02
B01A_826B:
    .byte $00,$07,$00,$00,$00,$00
    .addr B01A_86CF             ; 8271
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8,$3B,$02
    .byte $F8,$00,$3C,$02,$00,$F8,$3D,$02,$00,$00,$3E,$02
B01A_828F:
    .byte $00,$07,$00,$00,$00,$00
    .addr B01A_86CF             ; 8295
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8,$3F,$02
    .byte $F8,$00,$40,$02,$00,$F8,$41,$02,$00,$00,$42,$02
B01A_82B3:
    .byte $00,$07,$00,$00,$00,$00
    .addr B01A_86CF             ; 82B9
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8,$43,$02
    .byte $F8,$00,$44,$02,$00,$F8,$45,$02,$00,$00,$46,$02
B01A_82D7:
    .byte $00,$07,$00,$00,$00,$00,$00,$00
    .addr B01A_86D3             ; 82DF
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8,$47,$03,$F8,$00
    .byte $48,$03,$00,$F8,$49,$03,$00,$00,$4A,$03
B01A_82FB:
    .byte $00,$07,$00,$00,$00,$00,$00,$00
    .addr B01A_86D3             ; 8303
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8,$4B,$03,$F8,$00
    .byte $4C,$03,$00,$F8,$4D,$03,$00,$00,$4E,$03
B01A_831F:
    .byte $00,$07,$00,$00,$00,$00,$00,$00
    .addr B01A_86D3             ; 8327
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8,$4F,$03,$F8,$00
    .byte $50,$03,$00,$F8,$51,$03,$00,$00,$52,$03
B01A_8343:
    .byte $00,$07,$00,$00,$00,$00,$00,$00
    .addr B01A_86D3             ; 834B
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$B6,$04,$F8,$F8,$53,$03,$F8,$00
    .byte $54,$03,$00,$F8,$55,$03,$00,$00,$56,$03
B01A_8367:
    .byte $00,$07,$00,$00,$00,$00,$00,$00
    .addr B01A_86D3             ; 836F
    .byte $05,$05,$04,$04,$0C,$0C,$0C,$0C
; data region $034379-$034379 (unused): byte +$12 of sprite frame 22 (pointer $8367 in the frame table $8001 of bank 01A): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $B6,$09,$F4,$F4,$57,$03,$F4,$FC,$58,$03,$F4,$04,$59,$03,$FC,$F4
    .byte $5A,$03,$FC,$FC,$5B,$03,$FC,$04,$5C,$03,$04,$F4,$5D,$03,$04,$FC
    .byte $5E,$03,$04,$04,$5F,$03
B01A_839F:
    .byte $00,$07,$00,$00,$00,$00,$00,$00
    .addr B01A_86D3             ; 83A7
    .byte $05,$05,$04,$04,$0C,$0C,$0C,$0C
; data region $0343B1-$0343B1 (unused): byte +$12 of sprite frame 23 (pointer $839F in the frame table $8001 of bank 01A): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $B6,$09,$F4,$F4,$60,$03,$F4,$FC,$61,$03,$F4,$04,$62,$03,$FC,$F4
    .byte $63,$03,$FC,$FC,$64,$03,$FC,$04,$65,$03,$04,$F4,$66,$03,$04,$FC
    .byte $67,$03,$04,$04,$68,$03
B01A_83D7:
    .byte $00,$07,$00,$00,$00,$00,$00,$00
    .addr B01A_86D3             ; 83DF
    .byte $05,$05,$04,$04,$0C,$0C,$0C,$0C
; data region $0343E9-$0343E9 (unused): byte +$12 of sprite frame 24 (pointer $83D7 in the frame table $8001 of bank 01A): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $B6,$09,$F4,$F4,$69,$03,$F4,$FC,$6A,$03,$F4,$04,$62,$03,$FC,$F4
    .byte $6B,$03,$FC,$FC,$6C,$03,$FC,$04,$65,$03,$04,$F4,$6D,$03,$04,$FC
    .byte $6E,$03,$04,$04,$68,$03
B01A_840F:
    .byte $00,$07
    .addr B01A_86C7             ; 8411
    .byte $00,$00,$00,$00,$00,$00,$10,$04,$10,$04,$10,$04,$10,$04,$B6,$04
    .byte $F0,$FC,$6F,$00,$F8,$FC,$70,$00,$00,$FC,$71,$00,$08,$FC,$72,$00
    .byte $00,$07,$00,$00,$00,$00,$CF,$86,$00,$00,$08,$14,$08,$14,$08,$14
    .byte $08,$14,$B6,$0A,$F8,$EC,$73,$02,$F8,$F4,$74,$02,$F8,$FC,$75,$02
    .byte $F8,$04,$76,$02,$F8,$0C,$77,$02,$00,$EC,$78,$02,$00,$F4,$79,$02
    .byte $00,$FC,$7A,$02,$00,$04,$7B,$02,$00,$0C,$7C,$02,$00,$07,$C7,$86
    .byte $00,$00,$CF,$86,$00,$00,$08,$1C,$08,$1C,$08,$1C,$08,$1C,$B6,$09
    .byte $F8,$E4,$7D,$00,$F8,$EC,$7E,$00,$F8,$0C,$7F,$00,$00,$E4,$73,$02
    .byte $00,$EC,$80,$02,$00,$F4,$73,$02,$00,$FC,$73,$02,$00,$0C,$73,$02
    .byte $00,$14,$73,$02
B01A_84A7:
    .byte $00,$07
    .addr B01A_86C7             ; 84A9
    .byte $00,$00,$00,$00,$00,$00,$04,$14,$04,$14,$04,$14,$04,$14,$B6,$05
    .byte $FC,$EC,$81,$00,$FC,$F4,$82,$00,$FC,$FC,$83,$00,$FC,$04,$84,$00
    .byte $FC,$0C,$85,$00,$00,$07,$C7,$86,$00,$00,$00,$00,$00,$00,$04,$10
    .byte $04,$10,$04,$10,$04,$10
; data region $0344E1-$0344E1 (unused): byte +$12 of sprite frame 29 (pointer $84CF in the frame table $8001 of bank 01A): no code reads +$12 of a frame record (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawSpriteRecord starts at +$13; SpriteFrames is read only at $F2A4 and $F4B4)
    .byte $B6,$04,$FC,$F0,$86,$00,$FC,$F8,$83,$00,$FC,$00,$87,$00,$FC,$08
    .byte $87,$00
B01A_84F3:
    .byte $00,$07
    .addr B01A_86C7             ; 84F5
    .byte $00,$00,$00,$00,$00,$00,$04,$24,$04,$24,$04,$24,$04,$24,$B6,$08
    .byte $FC,$DC,$88,$00,$FC,$E4,$89,$00,$FC,$EC,$8A,$00,$FC,$F4,$82,$00
    .byte $FC,$04,$8B,$00,$FC,$0C,$8C,$00,$FC,$14,$82,$00,$FC,$1C,$81,$00
B01A_8527:
    .byte $00,$07
    .addr B01A_86C7             ; 8529
    .byte $00,$00,$00,$00,$00,$00,$04,$24,$04,$24,$04,$24,$04,$24,$B6,$08
    .byte $FC,$DC,$8D,$00,$FC,$E4,$83,$00,$FC,$EC,$8A,$00,$FC,$F4,$82,$00
    .byte $FC,$04,$8B,$00,$FC,$0C,$8C,$00,$FC,$14,$82,$00,$FC,$1C,$81,$00
    .byte $00,$07,$C7,$86,$00,$00,$00,$00,$00,$00,$04,$20,$04,$20,$04,$20
    .byte $04,$20,$B6,$07,$FC,$E0,$86,$00,$FC,$E8,$8E,$00,$FC,$F0,$83,$00
    .byte $FC,$F8,$85,$00,$FC,$00,$82,$00,$FC,$08,$81,$00,$FC,$18,$8F,$00
    .byte $00,$07,$C7,$86,$00,$00,$00,$00,$00,$00,$04,$24,$04,$24,$04,$24
    .byte $04,$24,$B6,$08,$FC,$DC,$86,$00,$FC,$E4,$8E,$00,$FC,$EC,$83,$00
    .byte $FC,$F4,$85,$00,$FC,$FC,$82,$00,$FC,$04,$81,$00,$FC,$0C,$87,$00
    .byte $FC,$1C,$90,$00,$00,$07,$C7,$86,$00,$00,$00,$00,$00,$00,$0C,$0C
    .byte $0C,$0C,$0C,$0C,$0C,$0C,$B6,$09,$F4,$F4,$91,$00,$F4,$FC,$92,$00
    .byte $F4,$04,$93,$00,$FC,$F4,$94,$00,$FC,$FC,$95,$00,$FC,$04,$96,$00
    .byte $04,$F4,$97,$00,$04,$FC,$98,$00,$04,$04,$99,$00,$00,$07,$C7,$86
    .byte $00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$B6,$09
    .byte $F4,$F4,$9A,$00,$F4,$FC,$9B,$00,$F4,$04,$9C,$00,$FC,$F4,$9D,$00
    .byte $FC,$FC,$9E,$00,$FC,$04,$9F,$00,$04,$F4,$A0,$00,$04,$FC,$A1,$00
    .byte $04,$04,$A2,$00,$00,$07,$C7,$86,$00,$00,$00,$00,$00,$00,$0C,$0C
    .byte $0C,$0C,$0C,$0C,$0C,$0C,$B6,$09,$F4,$F4,$A3,$00,$F4,$FC,$A4,$00
    .byte $F4,$04,$A5,$00,$FC,$F4,$A6,$00,$FC,$FC,$A7,$00,$FC,$04,$A8,$00
    .byte $04,$F4,$A9,$00,$04,$FC,$AA,$00,$04,$04,$AB,$00,$00,$07,$C7,$86
    .byte $00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$B6,$09
    .byte $F4,$F4,$AC,$00,$F4,$FC,$AD,$00,$F4,$04,$AE,$00,$FC,$F4,$AF,$00
    .byte $FC,$FC,$B0,$00,$FC,$04,$B1,$00,$04,$F4,$B2,$00,$04,$FC,$B3,$00
    .byte $04,$04,$B4,$00
B01A_869F:
    .byte $00,$07
    .addr B01A_86C7             ; 86A1
    .byte $00,$00,$00,$00,$00,$00,$04,$14,$04,$14,$04,$14,$04,$14,$B6,$05
    .byte $FC,$EC,$86,$00,$FC,$F4,$83,$00,$FC,$FC,$B5,$00,$FC,$04,$87,$00
    .byte $FC,$0C,$82,$00
B01A_86C7:
    .byte $0E,$06,$16,$28
B01A_86CB:
    .byte $0E,$18,$28,$20
B01A_86CF:
    .byte $0E,$11,$21,$38
B01A_86D3:
    .incbin "baserom.bin", $0346D3, $192D   ; 0% read by CPU
