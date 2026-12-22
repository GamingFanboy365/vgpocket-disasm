; Lawn Gems -- bank $1EC, file $3D8000-$3D9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 6329, graphics 0, untouched 1863
.segment "BANK_1EC"

    .incbin "baserom.bin", $3D8000, $1000   ; 100% read by CPU
B1EC_9000:
    .addr B1EC_90B2             ; 9000
    .addr B1EC_90D6             ; 9002
    .addr B1EC_90FA             ; 9004
    .addr B1EC_911E             ; 9006
    .addr B1EC_9142             ; 9008
    .addr B1EC_9166             ; 900A
    .byte $8A,$91,$AE,$91,$D2,$91
    .addr B1EC_91F6             ; 9012
    .addr B1EC_921A             ; 9014
    .addr B1EC_923E             ; 9016
    .byte $62,$92,$86,$92,$AA,$92
    .addr B1EC_92CE             ; 901E
    .byte $F2,$92
    .addr B1EC_9316             ; 9022
    .byte $3A,$93,$5E,$93,$82,$93,$A6,$93,$CA,$93,$EE,$93
    .addr B1EC_9412             ; 9030
    .addr B1EC_9436             ; 9032
    .addr B1EC_945A             ; 9034
    .addr B1EC_947E             ; 9036
    .addr B1EC_94A2             ; 9038
    .addr B1EC_94C6             ; 903A
    .addr B1EC_94EA             ; 903C
    .addr B1EC_950E             ; 903E
    .addr B1EC_9532             ; 9040
    .addr B1EC_9556             ; 9042
    .addr B1EC_957A             ; 9044
    .addr B1EC_959E             ; 9046
    .byte $C2,$95,$E6,$95,$0A,$96,$2E,$96,$52,$96,$76,$96,$9A,$96,$BE,$96
    .byte $E2,$96,$06,$97,$2A,$97,$4E,$97,$72,$97,$96,$97,$BA,$97,$DE,$97
    .byte $02,$98,$26,$98,$4A,$98,$6E,$98,$92,$98,$B6,$98,$DA,$98,$FE,$98
    .byte $22,$99,$46,$99,$6A,$99,$8E,$99,$B2,$99
    .addr B1EC_99D6             ; 9082
    .byte $FA,$99
    .addr B1EC_9A1E             ; 9086
    .addr B1EC_9A42             ; 9088
    .addr B1EC_9A66             ; 908A
    .addr B1EC_9A8A             ; 908C
    .byte $AE,$9A,$DA,$9A,$06,$9B
    .addr B1EC_9B32             ; 9094
    .addr B1EC_9B5E             ; 9096
    .addr B1EC_9B8A             ; 9098
    .addr B1EC_9BB6             ; 909A
    .addr B1EC_9BE2             ; 909C
    .addr B1EC_9C0E             ; 909E
    .addr B1EC_9C3A             ; 90A0
    .addr B1EC_9CAA             ; 90A2
    .byte $1E,$9D
    .addr B1EC_9D62             ; 90A6
    .addr B1EC_9DB6             ; 90A8
    .addr B1EC_9E0A             ; 90AA
    .addr B1EC_9E2E             ; 90AC
    .addr B1EC_9E52             ; 90AE
    .addr B1EC_9E76             ; 90B0
B1EC_90B2:
    .byte $00,$00
    .addr B1EC_9E9A             ; 90B4
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$00,$00,$F8,$00,$01,$00,$00,$F8,$02,$00,$00,$00,$03,$00
B1EC_90D6:
; data region $3D90D6-$3D90E8 (sprite): bank 1EC: bytes $90D6-$90E8 of frame record $90D6 (entry $01 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00
    .addr B1EC_9E9A             ; 90D8
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00,$00,$00,$07,$00
B1EC_90FA:
    .byte $00,$00
    .addr B1EC_9E9A             ; 90FC
    .byte $00,$00
B1EC_9100:
    .byte $00
B1EC_9101:
    .byte $00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$00
    .byte $00,$F8,$00,$01,$00,$00,$F8,$08,$00,$00,$00,$09,$00
B1EC_911E:
    .byte $00,$00
    .addr B1EC_9E9A             ; 9120
    .byte $00,$00,$00,$00,$00,$00,$02,$03,$04,$03,$07,$08,$09,$08,$38,$04
    .byte $F9,$F8,$0A,$00,$F9,$00,$0B,$00,$01,$F8,$0C,$00,$01,$00,$0D,$00
B1EC_9142:
    .byte $00,$00
    .addr B1EC_9E9A             ; 9144
    .byte $00,$00,$00,$00,$00,$00,$06,$03,$06,$03,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$0E,$00,$F8,$00,$0F,$00,$00,$F8,$10,$00,$00,$00,$11,$00
B1EC_9166:
; data region $3D9166-$3D9208 (sprite): bank 1EC: bytes $9166-$9208 of frame records $9166, $918A, $91AE, $91D2, $91F6 (entries $05, $06, $07, $08, $09 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00
    .addr B1EC_9E9A             ; 9168
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$12,$00,$F8,$00,$13,$00,$00,$F8,$14,$00,$00,$00,$15,$00
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$16,$00,$F8,$00,$17,$00,$00,$F8,$18,$00
    .byte $00,$00,$19,$00,$00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$1A,$00,$F8,$00,$1B,$00
    .byte $00,$F8,$1C,$00,$00,$00,$1D,$00,$00,$00,$9A,$9E,$00,$00,$00,$00
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$16,$00
    .byte $F8,$00,$1E,$00,$00,$F8,$18,$00,$00,$00,$1F,$00
B1EC_91F6:
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$02,$03,$04,$03,$07,$08
    .byte $09,$08,$38,$04,$F9,$F8,$20,$00,$F9,$00,$21,$00,$01,$F8,$22,$00
    .byte $01,$00,$23,$00
B1EC_921A:
    .byte $00,$00
    .addr B1EC_9E9A             ; 921C
    .byte $00,$00,$00,$00,$00,$00,$06,$03,$06,$04,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$10,$80,$F8,$00,$11,$80,$00,$F8,$0E,$80,$00,$00,$0F,$80
B1EC_923E:
    .byte $00,$00
    .addr B1EC_9E9A             ; 9240
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$24,$00,$F8,$00,$25,$00,$00,$F8,$26,$00,$00,$00,$27,$00
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$03,$C0,$F8,$00,$02,$C0,$00,$F8,$01,$C0
    .byte $00,$00,$00,$C0,$00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$07,$C0,$F8,$00,$06,$C0
    .byte $00,$F8,$05,$C0,$00,$00,$04,$C0,$00,$00,$9A,$9E,$00,$00,$00,$00
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$09,$C0
    .byte $F8,$00,$08,$C0,$00,$F8,$01,$C0,$00,$00,$00,$C0
B1EC_92CE:
; data region $3D92CE-$3D92E0 (sprite): bank 1EC: bytes $92CE-$92E0 of frame record $92CE (entry $0F of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$02,$03,$04,$03,$07,$08
    .byte $09,$08,$38,$04,$F9,$F8,$0D,$C0,$F9,$00,$0C,$C0,$01,$F8,$0B,$C0
    .byte $01,$00,$0A,$C0
; data region $3D92F2-$3D9328 (sprite): bank 1EC: bytes $92F2-$9328 of frame records $92F2, $9316 (entries $10, $11 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$04,$06,$04,$05,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$28,$00,$F8,$00,$29,$00,$00,$F8,$2A,$00
    .byte $00,$00,$2B,$00
B1EC_9316:
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$2C,$00,$F8,$00,$2D,$00,$00,$F8,$2E,$00
    .byte $00,$00,$2F,$00,$00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$19,$C0,$F8,$00,$18,$C0
    .byte $00,$F8,$17,$C0,$00,$00,$16,$C0,$00,$00,$9A,$9E,$00,$00,$00,$00
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$1D,$C0
    .byte $F8,$00,$1C,$C0,$00,$F8,$1B,$C0,$00,$00,$1A,$C0,$00,$00,$9A,$9E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$1F,$C0,$F8,$00,$18,$C0,$00,$F8,$1E,$C0,$00,$00,$16,$C0
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$02,$03,$04,$03,$07,$08
    .byte $09,$08,$38,$04,$F9,$F8,$23,$C0,$F9,$00,$22,$C0,$01,$F8,$21,$C0
    .byte $01,$00,$20,$C0,$00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$03,$06
    .byte $03,$06,$08,$08,$08,$08,$38,$04,$F8,$F8,$29,$40,$F8,$00,$28,$40
    .byte $00,$F8,$2B,$40,$00,$00,$2A,$40,$00,$00,$9A,$9E,$00,$00,$00,$00
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$30,$00
    .byte $F8,$00,$31,$00,$00,$F8,$32,$00
; data region $3D940E-$3D9411 (sprite): bank 1EC: bytes $940E-$9411 of frame record $93EE (entry $17 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$33,$00
B1EC_9412:
    .byte $00,$00
    .addr B1EC_9E9A             ; 9414
    .byte $00,$00,$00,$00,$00,$00,$06,$02,$07,$06,$08,$07,$08,$09,$38,$04
    .byte $F8,$F9,$34,$00,$F8,$01,$34,$40,$00,$F9,$35,$00,$00,$01,$35,$40
B1EC_9436:
; data region $3D9436-$3D9448 (sprite): bank 1EC: bytes $9436-$9448 of frame record $9436 (entry $19 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$06,$02,$07,$06,$08,$07
    .byte $08,$09,$38,$04,$F8,$F9,$36,$00,$F8,$01,$36,$40,$00,$F9,$35,$00
    .byte $00,$01,$35,$40
B1EC_945A:
; data region $3D945A-$3D946C (sprite): bank 1EC: bytes $945A-$946C of frame record $945A (entry $1A of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$06,$02,$07,$06,$08,$07
    .byte $08,$09,$38,$04,$F8,$F9,$37,$00,$F8,$01,$37,$40,$00,$F9,$35,$00
    .byte $00,$01,$35,$40
B1EC_947E:
    .byte $00,$00
    .addr B1EC_9E9A             ; 9480
    .byte $00,$00,$00,$00,$00,$00,$07,$02,$06,$06,$08,$07,$08,$09,$38,$04
    .byte $F8,$F9,$35,$80,$F8,$01,$35,$C0,$00,$F9,$34,$80,$00,$01,$34,$C0
B1EC_94A2:
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$07,$02,$06,$06,$08,$07
    .byte $08,$09,$38,$04,$F8,$F9,$35,$80,$F8,$01,$35,$C0,$00,$F9,$36,$80
    .byte $00,$01,$36,$C0
B1EC_94C6:
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$07,$02,$06,$06,$08,$07
    .byte $08,$09,$38,$04,$F8,$F9,$35,$80,$F8,$01,$35,$C0,$00,$F9,$37,$80
    .byte $00,$01,$37,$C0
B1EC_94EA:
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$05,$02,$05,$05,$08,$07
    .byte $08,$09,$38,$04,$F8,$F9,$38,$00,$F8,$01,$39,$00,$00,$F9,$38,$80
    .byte $00,$01,$39,$80
B1EC_950E:
; data region $3D950E-$3D9520 (sprite): bank 1EC: bytes $950E-$9520 of frame record $950E (entry $1F of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$05,$02,$05,$05,$08,$07
    .byte $08,$09,$38,$04,$F8,$F9,$3A,$00,$F8,$01,$39,$00,$00,$F9,$3A,$80
    .byte $00,$01,$39,$80
B1EC_9532:
; data region $3D9532-$3D9544 (sprite): bank 1EC: bytes $9532-$9544 of frame record $9532 (entry $20 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$05,$02,$05,$05,$08,$07
    .byte $08,$09,$38,$04,$F8,$F9,$3B,$00,$F8,$01,$39,$00,$00,$F9,$3B,$80
    .byte $00,$01,$39,$80
B1EC_9556:
    .byte $00,$00
    .addr B1EC_9E9A             ; 9558
    .byte $00,$00,$00,$00,$00,$00,$05,$04,$05,$04,$08,$07,$08,$09,$38,$04
    .byte $F8,$F9,$39,$40,$F8,$01,$38,$40,$00,$F9,$39,$C0,$00,$01,$38,$C0
B1EC_957A:
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$05,$04,$05,$04,$08,$07
    .byte $08,$09,$38,$04,$F8,$F9,$39,$40,$F8,$01,$3A,$40,$00,$F9,$39,$C0
    .byte $00,$01,$3A,$C0
B1EC_959E:
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$05,$04,$05,$04,$08,$07
    .byte $08,$09,$38,$04,$F8,$F9,$39,$40,$F8,$01,$3B,$40,$00,$F9,$39,$C0
    .byte $00,$01,$3B,$C0
; data region $3D95C2-$3D95E4 (sprite): bank 1EC: bytes $95C2-$95E4 of frame record $95C2 (entry $24 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$3C,$00,$F8,$00,$3D,$00,$00,$F8,$3E,$00
    .byte $00,$00,$3F,$00,$00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$00
; data region $3D95FD-$3D9651 (sprite): bank 1EC: bytes $95FD-$9651 of frame records $95E6, $960A, $962E (entries $25, $26, $27 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $04,$F8,$00,$01,$04,$00,$F8,$02,$04,$00,$00,$03,$04,$00,$00,$9A
    .byte $9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38
    .byte $04,$F8,$F8,$04,$04,$F8,$00,$05,$04,$00,$F8,$06,$04,$00,$00,$07
    .byte $04,$00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$38,$04,$F8,$F8,$08,$04,$F8,$00,$09,$04,$00,$F8,$0A
    .byte $04,$00,$00,$0B,$04,$00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$0C,$04,$F8,$00,$0C
    .byte $44,$00,$F8,$0D,$04,$00,$00,$0D,$44,$00,$00,$9A,$9E,$00,$00,$00
    .byte $00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$0C
    .byte $04,$F8,$00,$0C,$44,$00,$F8,$0E,$04,$00,$00,$0E,$44
; data region $3D969A-$3D99D5 (sprite): bank 1EC: bytes $969A-$99D5 of frame records $969A, $96BE, $96E2, $9706, $972A, $974E, $9772, $9796, $97BA, $97DE, $9802, $9826, $984A, $986E, $9892, $98B6, $98DA, $98FE, $9922, $9946, $996A, $998E, $99B2 (entries $2A, $2B, $2C, $2D, $2E, $2F, $30, $31, $32, $33, $34, $35, $36, $37, $38, $39, $3A, $3B, $3C, $3D, $3E, $3F, $40 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$0F,$04,$F8,$00,$10,$04,$00,$F8,$11,$04
    .byte $00,$00,$12,$04,$00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$13,$04,$F8,$00,$14,$04
    .byte $00,$F8,$15,$04,$00,$00,$16,$04,$00,$00,$9A,$9E,$00,$00,$00,$00
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$17,$04
    .byte $F8,$00,$18,$04,$00,$F8,$19,$04,$00,$00,$1A,$04,$00,$00,$9A,$9E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$1B,$04,$F8,$00,$1C,$04,$00,$F8,$1D,$04,$00,$00,$1E,$04
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$1F,$04,$F8,$00,$20,$04,$00,$F8,$21,$04
    .byte $00,$00,$22,$04,$00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$23,$04,$F8,$00,$24,$04
    .byte $00,$F8,$25,$04,$00,$00,$26,$04,$00,$00,$9A,$9E,$00,$00,$00,$00
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$27,$04
    .byte $F8,$00,$28,$04,$00,$F8,$29,$04,$00,$00,$2A,$04,$00,$00,$9A,$9E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$2B,$04,$F8,$00,$2C,$04,$00,$F8,$2D,$04,$00,$00,$2E,$04
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$2F,$04,$F8,$00,$30,$04,$00,$F8,$31,$04
    .byte $00,$00,$32,$04,$00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$33,$04,$F8,$00,$34,$04
    .byte $00,$F8,$35,$04,$00,$00,$36,$04,$00,$00,$9A,$9E,$00,$00,$00,$00
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$37,$04
    .byte $F8,$00,$38,$04,$00,$F8,$39,$04,$00,$00,$3A,$04,$00,$00,$9A,$9E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$3B,$04,$F8,$00,$3C,$04,$00,$F8,$3D,$04,$00,$00,$3E,$04
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$3F,$04,$F8,$00,$00,$08,$00,$F8,$01,$08
    .byte $00,$00,$02,$08,$00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$03,$08,$F8,$00,$04,$08
    .byte $00,$F8,$05,$08,$00,$00,$06,$08,$00,$00,$9A,$9E,$00,$00,$00,$00
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$07,$08
    .byte $F8,$00,$08,$08,$00,$F8,$09,$08,$00,$00,$0A,$08,$00,$00,$9A,$9E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$0B,$08,$F8,$00,$0C,$08,$00,$F8,$0D,$08,$00,$00,$0E,$08
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$0F,$08,$F8,$00,$10,$08,$00,$F8,$11,$08
    .byte $00,$00,$12,$08,$00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$13,$08,$F8,$00,$14,$08
    .byte $00,$F8,$15,$08,$00,$00,$16,$08,$00,$00,$9A,$9E,$00,$00,$00,$00
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$17,$08
    .byte $F8,$00,$18,$08,$00,$F8,$19,$08,$00,$00,$1A,$08,$00,$00,$9A,$9E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$1B,$08,$F8,$00,$1C,$08,$00,$F8,$1D,$08,$00,$00,$1E,$08
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$1B,$08,$F8,$00,$1C,$08,$00,$F8,$1D,$08
    .byte $00,$00,$1E,$08,$00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$1F,$08,$F8,$00,$1F,$48
    .byte $00,$F8,$20,$08,$00,$00,$20,$48,$00,$00,$9A,$9E,$00,$00,$00,$00
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04,$F8,$F8,$21,$08
    .byte $F8,$00,$22,$08,$00,$F8,$21,$88,$00,$00,$22,$88
B1EC_99D6:
    .byte $00,$00
    .addr B1EC_9E9A             ; 99D8
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$20,$88,$F8,$00,$20,$C8,$00,$F8,$1F,$88,$00,$00,$1F,$C8
; data region $3D99FA-$3D9A1D (sprite): bank 1EC: bytes $99FA-$9A1D of frame record $99FA (entry $42 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$22,$48,$F8,$00,$21,$48,$00,$F8,$22,$C8
    .byte $00,$00,$21,$C8
B1EC_9A1E:
    .byte $00,$00
    .addr B1EC_9E9A             ; 9A20
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$23,$08,$F8,$00,$24,$08,$00,$F8,$25,$08,$00,$00,$26,$08
B1EC_9A42:
; data region $3D9A42-$3D9A54 (sprite): bank 1EC: bytes $9A42-$9A54 of frame record $9A42 (entry $44 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$27,$08,$F8,$00,$28,$08,$00,$F8,$29,$08
    .byte $00,$00,$2A,$08
B1EC_9A66:
; data region $3D9A66-$3D9A78 (sprite): bank 1EC: bytes $9A66-$9A78 of frame record $9A66 (entry $45 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$2B,$08,$F8,$00,$2C,$08,$00,$F8,$2D,$08
    .byte $00,$00,$2E,$08
B1EC_9A8A:
; data region $3D9A8A-$3D9A9C (sprite): bank 1EC: bytes $9A8A-$9A9C of frame record $9A8A (entry $46 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$2F,$08,$F8,$00,$30,$08,$00,$F8,$3D,$04
    .byte $00,$00,$31,$08,$00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$01,$02
    .byte $01,$02,$0F,$08,$09,$08,$38,$06,$F1,$F8,$32,$08,$F1,$00,$33,$08
    .byte $F9,$F8,$34,$08,$F9,$00,$35,$08,$01,$F8,$36,$08,$01,$00,$37,$08
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$02,$02,$00,$02,$10,$08
    .byte $08,$08,$38,$06,$F0,$F8,$32,$08,$F0,$00,$33,$08,$F8,$F8,$38,$08
    .byte $F8,$00,$39,$08,$00,$F8,$3A,$08,$00,$00,$3B,$08,$00,$00,$9A,$9E
    .byte $00,$00,$00,$00
; data region $3D9B0E-$3D9B31 (sprite): bank 1EC: bytes $9B0E-$9B31 of frame record $9B06 (entry $49 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$02,$02,$00,$02,$10,$08,$08,$08,$38,$06,$F0,$F8,$32,$08
    .byte $F0,$00,$33,$08,$F8,$F8,$3C,$08,$F8,$00,$3D,$08,$00,$F8,$3E,$08
    .byte $00,$00,$3F,$08
B1EC_9B32:
    .byte $00,$00
    .addr B1EC_9E9A             ; 9B34
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$38,$06
    .byte $F8,$F4,$00,$0C,$F8,$FC,$01,$0C,$F8,$04,$02,$0C,$00,$F4,$03,$0C
    .byte $00,$FC,$04,$0C,$00,$04,$05,$0C
B1EC_9B5E:
; data region $3D9B5E-$3D9B70 (sprite): bank 1EC: bytes $9B5E-$9B70 of frame record $9B5E (entry $4B of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C
    .byte $08,$0C,$38,$06,$F8,$F4,$06,$0C,$F8,$FC,$07,$0C,$F8,$04,$08,$0C
    .byte $00,$F4,$09,$0C,$00,$FC,$0A,$0C,$00,$04,$0B,$0C
B1EC_9B8A:
; data region $3D9B8A-$3D9B9C (sprite): bank 1EC: bytes $9B8A-$9B9C of frame record $9B8A (entry $4C of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C
    .byte $08,$0C,$38,$06,$F8,$F4,$0C,$0C,$F8,$FC,$01,$0C,$F8,$04,$02,$0C
    .byte $00,$F4,$0D,$0C,$00,$FC,$04,$0C,$00,$04,$0E,$0C
B1EC_9BB6:
; data region $3D9BB6-$3D9BC8 (sprite): bank 1EC: bytes $9BB6-$9BC8 of frame record $9BB6 (entry $4D of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C
    .byte $08,$0C,$38,$06,$F8,$F4,$06,$0C,$F8,$FC,$07,$0C,$F8,$04,$0F,$0C
    .byte $00,$F4,$10,$0C,$00,$FC,$11,$0C,$00,$04,$12,$0C
B1EC_9BE2:
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C
    .byte $08,$0C,$38,$06,$F8,$F4,$00,$0C,$F8,$FC,$01,$0C,$F8,$04,$13,$0C
    .byte $00,$F4,$05,$0C,$00,$FC,$04,$0C,$00,$04,$14,$0C
B1EC_9C0E:
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C
    .byte $08,$0C,$38,$06,$F8,$F4,$15,$0C,$F8,$FC,$07,$0C,$F8,$04,$16,$0C
    .byte $00,$F4,$10,$0C,$00,$FC,$0A,$0C,$00,$04,$0B,$0C
B1EC_9C3A:
    .byte $00,$00
    .addr B1EC_9E9A             ; 9C3C
    .byte $00,$00,$00,$00,$00,$00,$05,$1E,$0C,$07,$10,$20,$10,$10,$38,$17
    .byte $F0,$E8,$17,$0C,$F0,$F0,$18,$0C,$F0,$F8,$19,$0C,$F0,$00,$1A,$0C
    .byte $F0,$08,$1B,$0C,$F8,$E0,$1C,$0C,$F8,$E8,$1D,$0C,$F8,$F0,$1E,$0C
    .byte $F8,$F8,$1F,$0C,$F8,$00,$20,$0C,$F8,$08,$21,$0C,$00,$E0,$22,$0C
    .byte $00,$E8,$23,$0C,$00,$F0,$24,$0C,$00,$F8,$25,$0C,$00,$00,$26,$0C
    .byte $00,$08,$27,$0C,$08,$E0,$28,$0C,$08,$E8,$29,$0C,$08,$F0,$2A,$0C
    .byte $08,$F8,$2B,$0C,$08,$00,$2C,$0C,$08,$08,$2D,$0C
B1EC_9CAA:
; data region $3D9CAA-$3D9CBC (sprite): bank 1EC: bytes $9CAA-$9CBC of frame record $9CAA (entry $51 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$05,$1E,$0C,$07,$10,$20
    .byte $10,$10,$38,$18,$F0,$E0,$2E,$0C,$F0,$E8,$2F,$0C,$F0,$F0,$30,$0C
    .byte $F0,$F8,$31,$0C,$F0,$00,$32,$0C,$F0,$08,$33,$0C,$F8,$E0,$34,$0C
    .byte $F8,$E8,$35,$0C,$F8,$F0,$36,$0C,$F8,$F8,$37,$0C,$F8,$00,$38,$0C
    .byte $F8,$08,$39,$0C,$00,$E0,$3A,$0C,$00,$E8,$3B,$0C,$00,$F0,$3C,$0C
    .byte $00,$F8,$3D,$0C,$00,$00,$3E,$0C,$00,$08,$3F,$0C,$08,$E0,$00,$10
    .byte $08,$E8,$01,$10,$08,$F0,$02,$10,$08,$F8,$03,$10,$08,$00,$04,$10
    .byte $08,$08,$05,$10
; data region $3D9D1E-$3D9D61 (sprite): bank 1EC: bytes $9D1E-$9D61 of frame record $9D1E (entry $52 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18
    .byte $08,$18,$38,$0C,$F8,$E8,$06,$10,$F8,$F0,$07,$10,$F8,$F8,$08,$10
    .byte $F8,$00,$09,$10,$F8,$08,$0A,$10,$F8,$10,$0B,$10,$00,$E8,$0C,$10
    .byte $00,$F0,$0D,$10,$00,$F8,$0E,$10,$00,$00,$0F,$10,$00,$08,$10,$10
    .byte $00,$10,$11,$10
B1EC_9D62:
    .byte $00,$00
    .addr B1EC_9E9A             ; 9D64
    .byte $00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$38,$10
    .byte $F8,$E0,$12,$10,$F8,$E8,$13,$10,$F8,$F0,$14,$10,$F8,$F8,$15,$10
    .byte $F8,$00,$16,$10,$F8,$08,$17,$10,$F8,$10,$18,$10,$F8,$18,$19,$10
    .byte $00,$E0,$1A,$10,$00,$E8,$1B,$10,$00,$F0,$1C,$10,$00,$F8,$1D,$10
    .byte $00,$00,$1E,$10,$00,$08,$1F,$10,$00,$10,$20,$10,$00,$18,$21,$10
B1EC_9DB6:
    .byte $00,$00
    .addr B1EC_9E9A             ; 9DB8
    .byte $00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$38,$10
    .byte $F8,$E0,$06,$10,$F8,$E8,$07,$10,$F8,$F0,$08,$10,$F8,$F8,$22,$10
    .byte $F8,$00,$23,$10,$F8,$08,$0B,$10,$F8,$10,$24,$10,$F8,$18,$25,$10
    .byte $00,$E0,$0C,$10,$00,$E8,$0D,$10,$00,$F0,$0E,$10,$00,$F8,$26,$10
    .byte $00,$00,$27,$10,$00,$08,$11,$10,$00,$10,$28,$10,$00,$18,$25,$90
B1EC_9E0A:
    .byte $00,$00
    .addr B1EC_9E9A             ; 9E0C
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$38,$04
    .byte $F8,$F8,$29,$10,$F8,$00,$2A,$10,$00,$F8,$2B,$10,$00,$00,$2C,$10
B1EC_9E2E:
; data region $3D9E2E-$3D9E40 (sprite): bank 1EC: bytes $9E2E-$9E40 of frame record $9E2E (entry $56 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$2D,$10,$F8,$00,$2E,$10,$00,$F8,$2F,$10
    .byte $00,$00,$30,$10
B1EC_9E52:
; data region $3D9E52-$3D9E64 (sprite): bank 1EC: bytes $9E52-$9E64 of frame record $9E52 (entry $57 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$31,$10,$F8,$00,$32,$10,$00,$F8,$33,$10
    .byte $00,$00,$34,$10
B1EC_9E76:
; data region $3D9E76-$3D9E88 (sprite): bank 1EC: bytes $9E76-$9E88 of frame record $9E76 (entry $58 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$9A,$9E,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$38,$04,$F8,$F8,$29,$90,$F8,$00,$35,$10,$00,$F8,$36,$10
    .byte $00,$00,$37,$10
B1EC_9E9A:
; data region $3D9E9A-$3D9E9A (palette): bank 1EC: colour 0 of the 16-colour sprite palette at $9E9A that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $21,$0E,$3D,$22,$11,$10,$20,$01,$31,$17,$28,$07,$27,$16,$09,$19
; data region $3D9EAA-$3D9ED9 (unused): bank 1EC: palettes 2-4 of the 64-byte sprite palette block $9E9A-$9ED9 (four 16-colour palettes; Fun Moves' frame banks show the same 64-byte blocks), all $0E (black); every frame record points to palette 1 ($9E9A)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00
