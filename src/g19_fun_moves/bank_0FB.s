; Fun Moves -- bank $0FB, file $1F6000-$1F7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1429, graphics 0, untouched 6763
.segment "BANK_0FB"

    .byte $00,$00
; data region $1F6002-$1F62FA (unused): bank 0FB $8002-$82FA: VT09 16-bit (4bpp) sprite tiles, 24 tiles = six 16x16 balls (drawn with tools/tiles.py --bpp4w), byte-identical to $1F5800-$1F5AFA in graphics bank 0FA, where the game's sprites are; the PPU never fetched bank 0FB (it holds the frame tables at $9000) and no code reads $8000-$82FF here except the first byte; the $00 fill after them runs to $9000
    .incbin "baserom.bin", $1F6002, $0FFE   ; never accessed in recorded play
B0FB_9000:
    .addr B0FB_9098             ; 9000
    .addr B0FB_90B4             ; 9002
    .addr B0FB_90D0             ; 9004
    .addr B0FB_90EC             ; 9006
    .addr B0FB_9148             ; 9008
    .addr B0FB_916C             ; 900A
    .addr B0FB_9184             ; 900C
    .addr B0FB_919C             ; 900E
    .addr B0FB_91B4             ; 9010
    .addr B0FB_91CC             ; 9012
    .addr B0FB_91E4             ; 9014
    .addr B0FB_91FC             ; 9016
    .addr B0FB_9214             ; 9018
    .addr B0FB_922C             ; 901A
    .addr B0FB_9244             ; 901C
    .addr B0FB_929C             ; 901E
    .addr B0FB_92B8             ; 9020
    .addr B0FB_92D4             ; 9022
    .addr B0FB_92F0             ; 9024
    .addr B0FB_930C             ; 9026
    .addr B0FB_9328             ; 9028
    .addr B0FB_9384             ; 902A
    .addr B0FB_93A0             ; 902C
    .addr B0FB_93BC             ; 902E
    .addr B0FB_93D8             ; 9030
    .addr B0FB_93F4             ; 9032
    .addr B0FB_9410             ; 9034
    .addr B0FB_946C             ; 9036
    .addr B0FB_9488             ; 9038
    .addr B0FB_94A4             ; 903A
    .addr B0FB_94C0             ; 903C
    .addr B0FB_94DC             ; 903E
    .addr B0FB_94F8             ; 9040
    .addr B0FB_9554             ; 9042
    .addr B0FB_9570             ; 9044
    .addr B0FB_958C             ; 9046
    .addr B0FB_95A8             ; 9048
    .addr B0FB_95C4             ; 904A
    .addr B0FB_95E0             ; 904C
    .addr B0FB_963C             ; 904E
    .addr B0FB_9658             ; 9050
    .addr B0FB_9674             ; 9052
    .addr B0FB_9690             ; 9054
    .addr B0FB_96AC             ; 9056
    .addr B0FB_96C8             ; 9058
    .addr B0FB_9724             ; 905A
    .addr B0FB_9740             ; 905C
    .addr B0FB_975C             ; 905E
    .addr B0FB_9778             ; 9060
    .addr B0FB_9794             ; 9062
    .addr B0FB_97B0             ; 9064
    .addr B0FB_980C             ; 9066
    .addr B0FB_9850             ; 9068
    .addr B0FB_9894             ; 906A
    .addr B0FB_98D8             ; 906C
    .addr B0FB_991C             ; 906E
    .addr B0FB_9960             ; 9070
    .addr B0FB_99A4             ; 9072
    .addr B0FB_99E8             ; 9074
    .addr B0FB_9A2C             ; 9076
    .addr B0FB_9A70             ; 9078
    .addr B0FB_9AAC             ; 907A
    .addr B0FB_9AF0             ; 907C
    .addr B0FB_9B34             ; 907E
    .addr B0FB_9B78             ; 9080
    .addr B0FB_9BBC             ; 9082
    .addr B0FB_9C00             ; 9084
    .addr B0FB_9C44             ; 9086
    .addr B0FB_9C88             ; 9088
    .addr B0FB_9CC8             ; 908A
; data region $1F708C-$1F7097 (table): bank 0FB: entries $46-$4B of the sprite frame table at $9000 (76 words, up to the first frame record at $9098), read by DrawObject (LDA $9000,Y with the object frame number * 2)
    .addr B0FB_9D08             ; 908C
    .addr B0FB_9D48             ; 908E
    .addr B0FB_9D88             ; 9090
    .addr B0FB_9DC8             ; 9092
    .addr B0FB_9E08             ; 9094
    .addr B0FB_9E48             ; 9096
B0FB_9098:
    .byte $00,$00,$00,$00,$00,$00
    .addr B0FB_9128             ; 909E
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$06,$02,$F8,$F8,$01,$02
    .byte $F8,$00,$01,$42
B0FB_90B4:
; data region $1F70B4-$1F70C6 (sprite): bank 0FB: bytes $90B4-$90C6 of frame record $90B4 (entry $01 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$00,$00,$00,$00,$00
    .addr B0FB_9128             ; 90BA
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$06,$02,$F8,$F8,$03,$02
    .byte $F8,$00,$03,$42
B0FB_90D0:
    .byte $00,$00,$00,$00,$00,$00
    .addr B0FB_9128             ; 90D6
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$06,$02,$F8,$F8,$05,$02
    .byte $F8,$00,$07,$02
B0FB_90EC:
    .byte $00,$00,$00,$00,$00,$00
    .addr B0FB_9128             ; 90F2
    .byte $00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$06,$02
B0FB_9100:
    .byte $F8
B0FB_9101:
    .byte $F8,$09,$02,$F8,$00,$0B,$02
; data region $1F7108-$1F7127 (unused): bank 0FB: palettes 1-2 of the 64-byte sprite palette block $9108-$9147 (four 16-colour palettes, the layout of every palette block between the frame record groups of this bank: $925C, $9344, $942C, $9514, $95FC, $96E4, $97CC, $9EBC), all $0E (black); records point only to palette 3 ($9128), no word or immediate pair in the module points to $9108/$9118
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B0FB_9128:
; data region $1F7128-$1F7128 (palette): bank 0FB: colour 0 of the 16-colour sprite palette at $9128 that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $3C,$16,$2A,$20,$14,$23,$33,$35,$27,$0E,$28,$0E,$0E,$0E,$0E,$0E
; data region $1F7138-$1F7147 (unused): bank 0FB: palette 4 of the 64-byte sprite palette block $9108-$9147, all $0E (black); nothing points to $9138
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B0FB_9148:
; data region $1F7148-$1F71FF (sprite): bank 0FB: bytes $9148-$91FF of frame records $9148, $916C, $9184, $919C, $91B4, $91CC, $91E4, $91FC (entries $04, $05, $06, $07, $08, $09, $0A, $0B of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $40,$00
    .addr B0FB_925C             ; 914A
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$04,$04
    .byte $F8,$F8,$00,$00,$F8,$00,$01,$00,$00,$F8,$02,$00,$00,$00,$03,$00
B0FB_916C:
    .byte $44,$00
    .addr B0FB_925C             ; 916E
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$05,$01
    .byte $F8,$FC,$04,$00
B0FB_9184:
    .byte $45,$00
    .addr B0FB_925C             ; 9186
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$06,$01
    .byte $F8,$FC,$05,$00
B0FB_919C:
    .byte $46,$00
    .addr B0FB_925C             ; 919E
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$07,$01
    .byte $F8,$FC,$06,$00
B0FB_91B4:
    .byte $47,$00
    .addr B0FB_925C             ; 91B6
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$08,$01
    .byte $F8,$FC,$07,$00
B0FB_91CC:
    .byte $48,$00
    .addr B0FB_925C             ; 91CE
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$09,$01
    .byte $F8,$FC,$08,$00
B0FB_91E4:
    .byte $49,$00
    .addr B0FB_925C             ; 91E6
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$0A,$01
    .byte $F8,$FC,$09,$00
B0FB_91FC:
    .byte $4A,$00
    .addr B0FB_925C             ; 91FE
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
; data region $1F720C-$1F725B (sprite): bank 0FB: bytes $920C-$925B of frame records $91FC, $9214, $922C, $9244 (entries $0B, $0C, $0D, $0E of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $08,$04,$0B,$01,$F8,$FC,$0A,$00
B0FB_9214:
    .byte $4B,$00
    .addr B0FB_925C             ; 9216
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$0C,$01
    .byte $F8,$FC,$0B,$00
B0FB_922C:
    .byte $4C,$00
    .addr B0FB_925C             ; 922E
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$0D,$01
    .byte $F8,$FC,$0C,$00
B0FB_9244:
    .byte $4D,$00
    .addr B0FB_925C             ; 9246
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$0E,$01
    .byte $F8,$FC,$0D,$00
B0FB_925C:
; data region $1F725C-$1F726B (palette): bank 0FB: colour 0 of the 16-colour sprite palette at $925C that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$20,$0E,$0E,$2D,$2D,$2D,$2D
; data region $1F726C-$1F729B (unused): bank 0FB: palettes 2-4 of the 64-byte sprite palette block $925C-$929B, all $2D like palette 1; records point only to $925C
    .byte $2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D
    .byte $2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D
    .byte $2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D
B0FB_929C:
    .byte $C0,$01
    .addr B0FB_9344             ; 929E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$04,$02
    .byte $F8,$F8,$01,$00,$F8,$00,$03,$00
B0FB_92B8:
    .byte $C4,$01
    .addr B0FB_9344             ; 92BA
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$08,$02
    .byte $F8,$F8,$05,$00,$F8,$00,$07,$00
B0FB_92D4:
    .byte $C8,$01
    .addr B0FB_9344             ; 92D6
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$02
    .byte $F8,$F8,$09,$00,$F8,$00,$0B,$00
B0FB_92F0:
    .byte $CC,$01
    .addr B0FB_9344             ; 92F2
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$10,$02
    .byte $F8,$F8,$0D,$00,$F8,$00,$0F,$00
B0FB_930C:
    .byte $D0,$01
    .addr B0FB_9344             ; 930E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$14,$02
    .byte $F8,$F8,$11,$00,$F8,$00,$13,$00
B0FB_9328:
    .byte $D4,$01
    .addr B0FB_9344             ; 932A
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$14,$02
    .byte $F8,$F8,$03,$C0,$F8,$00,$01,$C0
B0FB_9344:
; data region $1F7344-$1F7344 (palette): bank 0FB: colour 0 of the 16-colour sprite palette at $9344 that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $3C,$0E,$3B,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $1F7354-$1F7383 (unused): bank 0FB: palettes 2-4 of the 64-byte sprite palette block $9344-$9383, all $0E (black); records point only to palette 1 ($9344)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B0FB_9384:
    .byte $00,$02,$00,$00
    .addr B0FB_943C             ; 9388
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$04,$02,$F8,$F8
    .byte $01,$01,$F8,$00,$03,$01
B0FB_93A0:
    .byte $04,$02,$00,$00
    .addr B0FB_943C             ; 93A4
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$08,$02,$F8,$F8
    .byte $05,$01,$F8,$00,$07,$01
B0FB_93BC:
    .byte $08,$02,$00,$00
    .addr B0FB_943C             ; 93C0
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$02,$F8,$F8
    .byte $09,$01,$F8,$00,$0B,$01
B0FB_93D8:
    .byte $0C,$02,$00,$00
    .addr B0FB_943C             ; 93DC
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$10,$02,$F8,$F8
    .byte $0D,$01,$F8,$00,$0F,$01
B0FB_93F4:
    .byte $10,$02,$00,$00
    .addr B0FB_943C             ; 93F8
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$14,$02,$F8,$F8
    .byte $11,$01,$F8,$00,$13,$01
B0FB_9410:
    .byte $14,$02,$00,$00
    .addr B0FB_943C             ; 9414
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$14,$02,$F8,$F8
    .byte $03,$C1,$F8,$00,$01,$C1
; data region $1F742C-$1F743B (unused): bank 0FB: palette 1 of the 64-byte sprite palette block $942C-$946B, all $0E (black); records point only to palette 2 ($943C)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B0FB_943C:
; data region $1F743C-$1F743C (palette): bank 0FB: colour 0 of the 16-colour sprite palette at $943C that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $3C,$0E,$16,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $1F744C-$1F746B (unused): bank 0FB: palettes 3-4 of the 64-byte sprite palette block $942C-$946B, all $0E (black); records point only to palette 2 ($943C)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B0FB_946C:
    .byte $40,$02
    .addr B0FB_9514             ; 946E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$04,$02
    .byte $F8,$F8,$01,$00,$F8,$00,$03,$00
B0FB_9488:
    .byte $44,$02
    .addr B0FB_9514             ; 948A
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$08,$02
    .byte $F8,$F8,$05,$00,$F8,$00,$07,$00
B0FB_94A4:
    .byte $48,$02
    .addr B0FB_9514             ; 94A6
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$02
    .byte $F8,$F8,$09,$00,$F8,$00,$0B,$00
B0FB_94C0:
    .byte $4C,$02
    .addr B0FB_9514             ; 94C2
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$10,$02
    .byte $F8,$F8,$0D,$00,$F8,$00,$0F,$00
B0FB_94DC:
    .byte $50,$02
    .addr B0FB_9514             ; 94DE
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$14,$02
    .byte $F8,$F8,$11,$00,$F8,$00,$13,$00
B0FB_94F8:
    .byte $54,$02
    .addr B0FB_9514             ; 94FA
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$18,$02
    .byte $F8,$F8,$15,$00,$F8,$00,$17,$00
B0FB_9514:
; data region $1F7514-$1F7514 (palette): bank 0FB: colour 0 of the 16-colour sprite palette at $9514 that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $3C,$0E,$16,$37,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $1F7524-$1F7553 (unused): bank 0FB: palettes 2-4 of the 64-byte sprite palette block $9514-$9553, all $0E (black); records point only to palette 1 ($9514)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B0FB_9554:
; data region $1F7554-$1F756F (sprite): bank 0FB: bytes $9554-$956F of frame record $9554 (entry $21 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $80,$02,$00,$00
    .addr B0FB_960C             ; 9558
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$04,$02,$F8,$F8
    .byte $01,$01,$F8,$00,$03,$01
B0FB_9570:
    .byte $84,$02,$00,$00
    .addr B0FB_960C             ; 9574
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$08,$02,$F8,$F8
    .byte $05,$01,$F8,$00,$07,$01
B0FB_958C:
    .byte $88,$02,$00,$00
    .addr B0FB_960C             ; 9590
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$02,$F8,$F8
    .byte $09,$01,$F8,$00,$0B,$01
B0FB_95A8:
    .byte $8C,$02,$00,$00
    .addr B0FB_960C             ; 95AC
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$10,$02,$F8,$F8
    .byte $0D,$01,$F8,$00,$0F,$01
B0FB_95C4:
    .byte $90,$02,$00,$00
    .addr B0FB_960C             ; 95C8
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$14,$02,$F8,$F8
    .byte $11,$01,$F8,$00,$13,$01
B0FB_95E0:
    .byte $94,$02,$00,$00
    .addr B0FB_960C             ; 95E4
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$18,$02,$F8,$F8
    .byte $15,$01,$F8,$00,$17,$01
; data region $1F75FC-$1F760B (unused): bank 0FB: palette 1 of the 64-byte sprite palette block $95FC-$963B, all $0E (black); records point only to palette 2 ($960C)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B0FB_960C:
; data region $1F760C-$1F760C (palette): bank 0FB: colour 0 of the 16-colour sprite palette at $960C that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $3C,$0E,$16,$2A,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $1F761C-$1F763B (unused): bank 0FB: palettes 3-4 of the 64-byte sprite palette block $95FC-$963B, all $0E (black); records point only to palette 2 ($960C)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B0FB_963C:
; data region $1F763C-$1F763F (sprite): bank 0FB: bytes $963C-$963F of frame record $963C (entry $27 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $C0,$02
    .addr B0FB_96E4             ; 963E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$04,$02
    .byte $F8,$F8,$01,$00,$F8,$00,$03,$00
B0FB_9658:
    .byte $C4
; data region $1F7659-$1F765B (sprite): bank 0FB: bytes $9659-$965B of frame record $9658 (entry $28 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $02
    .addr B0FB_96E4             ; 965A
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$08,$02
    .byte $F8,$F8,$05,$00,$F8,$00,$07,$00
B0FB_9674:
    .byte $C8
; data region $1F7675-$1F7677 (sprite): bank 0FB: bytes $9675-$9677 of frame record $9674 (entry $29 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $02
    .addr B0FB_96E4             ; 9676
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$02
    .byte $F8,$F8,$09,$00,$F8,$00,$0B,$00
B0FB_9690:
    .byte $CC,$02
    .addr B0FB_96E4             ; 9692
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$10,$02
    .byte $F8,$F8,$0D,$00,$F8,$00,$0F,$00
B0FB_96AC:
; data region $1F76AC-$1F76AF (sprite): bank 0FB: bytes $96AC-$96AF of frame record $96AC (entry $2B of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $D0,$02
    .addr B0FB_96E4             ; 96AE
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$14,$02
    .byte $F8,$F8,$11,$00,$F8,$00,$13,$00
B0FB_96C8:
    .byte $D4,$02
    .addr B0FB_96E4             ; 96CA
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$18,$02
    .byte $F8,$F8,$15,$00,$F8,$00,$17,$00
B0FB_96E4:
; data region $1F76E4-$1F76E4 (palette): bank 0FB: colour 0 of the 16-colour sprite palette at $96E4 that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $3C,$0E,$27,$37,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $1F76F4-$1F7723 (unused): bank 0FB: palettes 2-4 of the 64-byte sprite palette block $96E4-$9723, all $0E (black); records point only to palette 1 ($96E4)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B0FB_9724:
; data region $1F7724-$1F775B (sprite): bank 0FB: bytes $9724-$975B of frame records $9724, $9740 (entries $2D, $2E of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $00,$03,$00,$00
    .addr B0FB_97DC             ; 9728
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$04,$02,$F8,$F8
    .byte $01,$01,$F8,$00,$03,$01
B0FB_9740:
    .byte $04,$03,$00,$00
    .addr B0FB_97DC             ; 9744
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$08,$02,$F8,$F8
    .byte $05,$01,$F8,$00,$07,$01
B0FB_975C:
    .byte $08,$03,$00,$00
    .addr B0FB_97DC             ; 9760
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$0C,$02,$F8,$F8
    .byte $09,$01,$F8,$00,$0B,$01
B0FB_9778:
; data region $1F7778-$1F7793 (sprite): bank 0FB: bytes $9778-$9793 of frame record $9778 (entry $30 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $0C,$03,$00,$00
    .addr B0FB_97DC             ; 977C
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$10,$02,$F8,$F8
    .byte $0D,$01,$F8,$00,$0F,$01
B0FB_9794:
    .byte $10,$03,$00,$00
    .addr B0FB_97DC             ; 9798
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$14,$02,$F8,$F8
    .byte $11,$01,$F8,$00,$13,$01
B0FB_97B0:
; data region $1F77B0-$1F77C5 (sprite): bank 0FB: bytes $97B0-$97C5 of frame record $97B0 (entry $32 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $14,$03,$00,$00
    .addr B0FB_97DC             ; 97B4
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$18,$02,$F8,$F8
    .byte $15,$01,$F8,$00,$17,$01,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E
B0FB_97DC:
    .byte $3C,$0E,$35,$37,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $1F77EC-$1F780B (unused): bank 0FB: palettes 3-4 of the 64-byte sprite palette block $97CC-$980B, all $0E (black); records point only to palette 2 ($97DC)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B0FB_980C:
    .byte $40,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9814
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$0E,$0C,$E8,$F0,$01,$03,$E8,$F8
    .byte $03,$03,$E8,$00,$03,$43,$E8,$08,$01,$43,$F8,$F0,$05,$03,$F8,$F8
    .byte $07,$03,$F8,$00,$09,$03,$F8,$08,$05,$43,$08,$F0,$0B,$03,$08,$F8
    .byte $0D,$03,$08,$00,$0D,$43,$08,$08,$0B,$43
B0FB_9850:
    .byte $4E,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9858
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$12,$0C,$E8,$F0,$01,$03,$E8,$F8
    .byte $03,$03,$E8,$00,$03,$43,$E8,$08,$01,$43,$F8,$F0,$05,$03,$F8,$F8
    .byte $0F,$03,$F8,$00,$11,$03,$F8,$08,$05,$43,$08,$F0,$0B,$03,$08,$F8
    .byte $0D,$03,$08,$00,$0D,$43,$08,$08,$0B,$43
B0FB_9894:
; data region $1F7894-$1F78BE (sprite): bank 0FB: bytes $9894-$98BE of frame record $9894 (entry $35 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $52,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 989C
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$14,$0C,$E8,$F0,$01,$03,$E8,$F8
    .byte $03,$03,$E8,$00,$03,$43,$E8,$08,$01,$43,$F8,$F0,$05,$03,$F8,$F8
    .byte $13,$03,$F8,$00,$09,$03,$F8,$08,$05,$43,$08,$F0,$0B,$03,$08,$F8
    .byte $0D,$03,$08,$00,$0D,$43,$08,$08,$0B,$43
B0FB_98D8:
; data region $1F78D8-$1F791B (sprite): bank 0FB: bytes $98D8-$991B of frame record $98D8 (entry $36 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $54,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 98E0
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$18,$0C,$E8,$F0,$01,$03,$E8,$F8
    .byte $03,$03,$E8,$00,$03,$43,$E8,$08,$01,$43,$F8,$F0,$05,$03,$F8,$F8
    .byte $15,$03,$F8,$00,$17,$03,$F8,$08,$05,$43,$08,$F0,$0B,$03,$08,$F8
    .byte $0D,$03,$08,$00,$0D,$43,$08,$08,$0B,$43
B0FB_991C:
    .byte $58,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9924
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$26,$0C,$E8,$F0,$19,$03,$E8,$F8
    .byte $1B,$03,$E8,$00,$1B,$43,$E8,$08,$19,$43,$F8,$F0,$1D,$03,$F8,$F8
    .byte $1F,$03,$F8,$00,$21,$03,$F8,$08,$1D,$43,$08,$F0,$23,$03,$08,$F8
    .byte $25,$03,$08,$00,$25,$43,$08,$08,$23,$43
B0FB_9960:
    .byte $66,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9968
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$30,$0C,$E8,$F0,$27,$03,$E8,$F8
    .byte $29,$03,$E8,$00,$29,$43,$E8,$08,$2B,$03,$F8,$F0,$1D,$03,$F8,$F8
    .byte $2D,$03,$F8,$00,$2F,$03,$F8,$08,$1D,$43,$08,$F0,$23,$03,$08,$F8
    .byte $25,$03,$08,$00,$25,$43,$08,$08,$23,$43
B0FB_99A4:
; data region $1F79A4-$1F7B8A (sprite): bank 0FB: bytes $99A4-$9B8A of frame records $99A4, $99E8, $9A2C, $9A70, $9AAC, $9AF0, $9B34, $9B78 (entries $39, $3A, $3B, $3C, $3D, $3E, $3F, $40 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $70,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 99AC
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$36,$0C,$E8,$F0,$31,$03,$E8,$F8
    .byte $29,$03,$E8,$00,$1B,$43,$E8,$08,$19,$43,$F8,$F0,$1D,$03,$F8,$F8
    .byte $33,$03,$F8,$00,$35,$03,$F8,$08,$1D,$43,$08,$F0,$23,$03,$08,$F8
    .byte $25,$03,$08,$00,$25,$43,$08,$08,$23,$43
B0FB_99E8:
    .byte $76,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 99F0
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$3A,$0C,$E8,$F0,$19,$03,$E8,$F8
    .byte $1B,$03,$E8,$00,$1B,$43,$E8,$08,$19,$43,$F8,$F0,$1D,$03,$F8,$F8
    .byte $37,$03,$F8,$00,$39,$03,$F8,$08,$1D,$43,$08,$F0,$23,$03,$08,$F8
    .byte $25,$03,$08,$00,$25,$43,$08,$08,$23,$43
B0FB_9A2C:
    .byte $80,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9A34
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$10,$0C,$E8,$F0,$01,$03,$E8,$F8
    .byte $03,$03,$E8,$00,$03,$43,$E8,$08,$05,$03,$F8,$F0,$07,$03,$F8,$F8
    .byte $09,$03,$F8,$00,$0B,$03,$F8,$08,$07,$43,$08,$F0,$0D,$03,$08,$F8
    .byte $0F,$03,$08,$00,$0F,$43,$08,$08,$0D,$43
B0FB_9A70:
    .byte $90,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9A78
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$1C,$0A,$E8,$F0,$11,$03,$E8,$F8
    .byte $13,$03,$E8,$00,$13,$43,$E8,$08,$11,$43,$F8,$F0,$15,$03,$F8,$F8
    .byte $17,$03,$F8,$00,$19,$03,$F8,$08,$15,$43,$08,$F8,$1B,$03,$08,$00
    .byte $1B,$43
B0FB_9AAC:
    .byte $9C,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9AB4
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$2A,$0C,$E8,$F0,$0D,$83,$E8,$F8
    .byte $1D,$03,$E8,$00,$1D,$43,$E8,$08,$0D,$C3,$F8,$F0,$1F,$03,$F8,$F8
    .byte $21,$03,$F8,$00,$23,$03,$F8,$08,$1F,$43,$08,$F0,$25,$03,$08,$F8
    .byte $27,$03,$08,$00,$29,$03,$08,$08,$25,$43
B0FB_9AF0:
    .byte $AA,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9AF8
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$3C,$0C,$E8,$F0,$2B,$03,$E8,$F8
    .byte $2D,$03,$E8,$00,$2D,$43,$E8,$08,$2B,$43,$F8,$F0,$2F,$03,$F8,$F8
    .byte $31,$03,$F8,$00,$33,$03,$F8,$08,$35,$03,$08,$F0,$0D,$03,$08,$F8
    .byte $37,$03,$08,$00,$39,$03,$08,$08,$3B,$03
B0FB_9B34:
    .byte $BC,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9B3C
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$3C,$0C,$E8,$F0,$2B,$03,$E8,$F8
    .byte $2D,$03,$E8,$00,$2D,$43,$E8,$08,$2B,$43,$F8,$F0,$35,$43,$F8,$F8
    .byte $33,$43,$F8,$00,$31,$43,$F8,$08,$2F,$43,$08,$F0,$3B,$43,$08,$F8
    .byte $39,$43,$08,$00,$37,$43,$08,$08,$0D,$43
B0FB_9B78:
    .byte $C0,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9B80
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$10,$0C,$E8,$F0,$01,$03,$E8,$F8
    .byte $03,$03,$E8,$00,$03,$43,$E8,$08,$01,$43,$F8,$F0,$05,$03,$F8,$F8
    .byte $07,$03,$F8,$00,$09,$03,$F8,$08,$05,$43,$08,$F0,$0B,$03,$08,$F8
    .byte $0D,$03,$08,$00
; data region $1F7BB6-$1F7BFF (sprite): bank 0FB: bytes $9BB6-$9BFF of frame records $9B78, $9BBC (entries $40, $41 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $0F,$03,$08,$08,$0B,$43
B0FB_9BBC:
    .byte $D0,$00,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9BC4
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$28,$0C,$E8,$F0,$11,$03,$E8,$F8
    .byte $13,$03,$E8,$00,$15,$03,$E8,$08,$17,$03,$F8,$F0,$19,$03,$F8,$F8
    .byte $1B,$03,$F8,$00,$1D,$03,$F8,$08,$1F,$03,$08,$F0,$21,$03,$08,$F8
    .byte $23,$03,$08,$00,$25,$03,$08,$08,$27,$03
B0FB_9C00:
    .byte $E8,$00,$00,$00,$00,$00,$00,$00
; data region $1F7C08-$1F7C87 (sprite): bank 0FB: bytes $9C08-$9C87 of frame records $9C00, $9C44 (entries $42, $43 of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .addr B0FB_9EEC             ; 9C08
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$28,$0C,$E8,$F0,$17,$43,$E8,$F8
    .byte $15,$43,$E8,$00,$13,$43,$E8,$08,$11,$43,$F8,$F0,$1F,$43,$F8,$F8
    .byte $1D,$43,$F8,$00,$1B,$43,$F8,$08,$19,$43,$08,$F0,$27,$43,$08,$F8
    .byte $25,$43,$08,$00,$23,$43,$08,$08,$21,$43
B0FB_9C44:
    .byte $00,$01,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9C4C
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$18,$0C,$E8,$F0,$01,$03,$E8,$F8
    .byte $03,$03,$E8,$00,$05,$03,$E8,$08,$07,$03,$F8,$F0,$09,$03,$F8,$F8
    .byte $0B,$03,$F8,$00,$0D,$03,$F8,$08,$0F,$03,$08,$F0,$11,$03,$08,$F8
    .byte $13,$03,$08,$00,$15,$03,$08,$08,$17,$03
B0FB_9C88:
    .byte $18,$01,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9C90
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$2E,$0B,$E8,$F0,$19,$03,$E8,$F8
    .byte $1B,$03,$E8,$00,$1D,$03,$E8,$08,$1F,$03,$F8,$F0,$21,$03,$F8,$F8
    .byte $23,$03,$F8,$00,$25,$03,$F8,$08,$27,$03,$08,$F8,$29,$03,$08,$00
    .byte $2B,$03,$08,$08,$2D,$03
B0FB_9CC8:
    .byte $2E,$01,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9CD0
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$32,$0B,$E8,$F0,$19,$03,$E8,$F8
    .byte $1B,$03,$E8,$00,$1D,$03,$E8,$08,$1F,$03,$F8,$F0,$21,$03,$F8,$F8
    .byte $2F,$03,$F8,$00,$31,$03,$F8,$08,$27,$03,$08,$F8,$29,$03,$08,$00
    .byte $2B,$03,$08,$08,$2D,$03
B0FB_9D08:
; data region $1F7D08-$1F7EBB (sprite): bank 0FB: bytes $9D08-$9EBB of frame records $9D08, $9D48, $9D88, $9DC8, $9E08, $9E48 (entries $46, $47, $48, $49, $4A, $4B of the sprite frame table at $9000; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $32,$01,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9D10
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$34,$0B,$E8,$F0,$19,$03,$E8,$F8
    .byte $1B,$03,$E8,$00,$1D,$03,$E8,$08,$1F,$03,$F8,$F0,$21,$03,$F8,$F8
    .byte $33,$03,$F8,$00,$25,$03,$F8,$08,$27,$03,$08,$F8,$29,$03,$08,$00
    .byte $2B,$03,$08,$08,$2D,$03
B0FB_9D48:
    .byte $34,$01,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9D50
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$38,$0B,$E8,$F0,$19,$03,$E8,$F8
    .byte $1B,$03,$E8,$00,$1D,$03,$E8,$08,$1F,$03,$F8,$F0,$21,$03,$F8,$F8
    .byte $35,$03,$F8,$00,$37,$03,$F8,$08,$27,$03,$08,$F8,$29,$03,$08,$00
    .byte $2B,$03,$08,$08,$2D,$03
B0FB_9D88:
    .byte $38,$01,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9D90
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$3E,$0B,$E8,$F0,$19,$03,$E8,$F8
    .byte $1B,$03,$E8,$00,$1D,$03,$E8,$08,$1F,$03,$F8,$F0,$39,$03,$F8,$F8
    .byte $3B,$03,$F8,$00,$25,$03,$F8,$08,$27,$03,$08,$F8,$3D,$03,$08,$00
    .byte $2B,$03,$08,$08,$2D,$03
B0FB_9DC8:
    .byte $3E,$01,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9DD0
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$3E,$0B,$E8,$F0,$1F,$43,$E8,$F8
    .byte $1D,$43,$E8,$00,$1B,$43,$E8,$08,$19,$43,$F8,$F0,$27,$43,$F8,$F8
    .byte $25,$43,$F8,$00,$3B,$43,$F8,$08,$39,$43,$08,$F0,$2D,$43,$08,$F8
    .byte $2B,$43,$08,$00,$3D,$43
B0FB_9E08:
    .byte $40,$01,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9E10
    .byte $18,$10,$18,$10,$18,$10,$18,$10,$16,$0B,$E8,$F0,$01,$03,$E8,$F8
    .byte $03,$03,$E8,$00,$05,$03,$E8,$08,$07,$03,$F8,$F0,$09,$03,$F8,$F8
    .byte $0B,$03,$F8,$00,$0D,$03,$F8,$08,$0F,$03,$08,$F8,$11,$03,$08,$00
    .byte $13,$03,$08,$08,$15,$03
B0FB_9E48:
    .byte $80,$01,$00,$00,$00,$00,$00,$00
    .addr B0FB_9EEC             ; 9E50
    .byte $18,$20,$18,$20,$18,$20,$18,$20,$2E,$18,$E8,$E0,$01,$03,$E8,$E8
    .byte $03,$03,$E8,$F0,$05,$03,$E8,$F8,$07,$03,$E8,$00,$09,$03,$E8,$08
    .byte $0B,$03,$E8,$10,$0D,$03,$E8,$18,$0F,$03,$F8,$E0,$11,$03,$F8,$E8
    .byte $13,$03,$F8,$F0,$15,$03,$F8,$F8,$17,$03,$F8,$00,$19,$03,$F8,$08
    .byte $1B,$03,$F8,$10,$1D,$03,$F8,$18,$1F,$03,$08,$E0,$21,$03,$08,$E8
    .byte $21,$43,$08,$F0,$23,$03,$08,$F8,$25,$03,$08,$00,$27,$03,$08,$08
    .byte $29,$03,$08,$10,$2B,$03,$08,$18,$2D,$03
; data region $1F7EBC-$1F7EEB (unused): bank 0FB: palettes 1-3 of the 64-byte sprite palette block $9EBC-$9EFB, all $0E (black); records point only to palette 4 ($9EEC)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B0FB_9EEC:
; data region $1F7EEC-$1F7EEC (palette): bank 0FB: colour 0 of the 16-colour sprite palette at $9EEC that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $3C,$16,$2A,$20,$14,$23,$24,$33,$35,$27,$28,$12,$38,$0E,$37,$0E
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
    .byte $00,$00,$00,$00
