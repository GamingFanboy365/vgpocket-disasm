; Free Throws -- bank $13C, file $278000-$279FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1478, graphics 5600, untouched 1114
.segment "BANK_13C"

    .incbin "baserom.bin", $278000, $06A0   ; 100% drawn as graphics
; data region $2786A0-$2787FF (unused): 11 tiles in the VT09 16-bit CHR format of this bank (32 bytes each; tools/tiles.py --bpp4w shows shaded pieces of the player sprite), never fetched in recorded play: byte-identical to the 11 tiles right after them at $278800-$27895F, which the PPU fetched
    .incbin "baserom.bin", $2786A0, $0940   ; 85% drawn as graphics
; data region $278FE0-$278FFF (unused): a blank tile (32 zero bytes, VT09 16-bit CHR) at tile $7F of the bank's first 4 KB, among the sprite tiles; never fetched in recorded play
    .incbin "baserom.bin", $278FE0, $0780   ; 98% drawn as graphics
; data region $279760-$2797FF (other): $00 fill (five blank 32-byte tiles) between the last digit tile and the frame pointer table at $9800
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
B13C_9800:
    .addr B13C_9844             ; 9800
    .addr B13C_98A0             ; 9802
    .addr B13C_98FC             ; 9804
    .addr B13C_9958             ; 9806
    .addr B13C_99B4             ; 9808
    .addr B13C_9A10             ; 980A
    .addr B13C_9A68             ; 980C
    .addr B13C_9AB8             ; 980E
    .addr B13C_9B0C             ; 9810
    .addr B13C_9B5C             ; 9812
    .addr B13C_9BEC             ; 9814
    .addr B13C_9C20             ; 9816
    .addr B13C_9C54             ; 9818
    .addr B13C_9C8C             ; 981A
    .addr B13C_9CC4             ; 981C
    .addr B13C_9CF0             ; 981E
    .addr B13C_9D1C             ; 9820
    .addr B13C_9D48             ; 9822
    .addr B13C_9D74             ; 9824
    .addr B13C_9DA0             ; 9826
    .addr B13C_9DCC             ; 9828
    .addr B13C_9DF0             ; 982A
    .addr B13C_9E14             ; 982C
    .addr B13C_9E38             ; 982E
    .addr B13C_9E5C             ; 9830
    .addr B13C_9E74             ; 9832
    .addr B13C_9E8C             ; 9834
    .addr B13C_9EA4             ; 9836
    .addr B13C_9EBC             ; 9838
    .addr B13C_9ED4             ; 983A
    .addr B13C_9EEC             ; 983C
    .addr B13C_9F04             ; 983E
    .addr B13C_9F1C             ; 9840
    .addr B13C_9F34             ; 9842
B13C_9844:
    .byte $00,$00
    .addr B13C_9BAC             ; 9846
    .byte $00,$00,$00,$00,$00,$00,$18,$0C,$18,$0C,$18,$0C,$18,$0C,$12,$12
    .byte $E8,$F4,$00,$00,$E8,$FC,$01,$00,$E8,$04,$02,$00,$F0,$F4,$03,$00
    .byte $F0,$FC,$04,$00,$F0,$04,$05,$00,$F8,$F4,$06,$00,$F8,$FC,$07,$00
    .byte $F8,$04,$08,$00,$00,$F4,$09,$00,$00,$FC,$0A,$00,$00,$04,$0B,$00
    .byte $08,$F4,$0C,$00,$08,$FC,$0D,$00,$08,$04,$0E,$00,$10,$F4,$0F,$00
    .byte $10,$FC,$10,$00,$10,$04,$11,$00
B13C_98A0:
    .byte $12,$00
    .addr B13C_9BAC             ; 98A2
    .byte $00,$00,$00,$00,$00,$00,$18,$0C,$18,$0C,$18,$0C,$18,$0C,$19,$12
    .byte $E8,$F4,$00,$00,$E8,$FC,$01,$00,$E8,$04,$02,$00,$F0,$F4,$03,$00
    .byte $F0,$FC,$04,$00,$F0,$04,$05,$00,$F8,$F4,$06,$00,$F8,$FC,$12,$00
    .byte $F8,$04,$13,$00,$00,$F4,$14,$00,$00,$FC,$15,$00,$00,$04,$16,$00
    .byte $08,$F4,$17,$00,$08,$FC,$18,$00,$08,$04,$0E,$00,$10,$F4,$0F,$00
    .byte $10,$FC,$10,$00,$10,$04,$11,$00
B13C_98FC:
    .byte $19,$00
    .addr B13C_9BAC             ; 98FE
B13C_9900:
    .byte $00
B13C_9901:
    .byte $00,$00,$00,$00,$00,$18,$0C,$18,$0C,$18,$0C,$18,$0C,$1F,$12,$E8
    .byte $F4,$00,$00,$E8,$FC,$01,$00,$E8,$04,$02,$00,$F0,$F4,$03,$00,$F0
    .byte $FC,$04,$00,$F0,$04,$05,$00,$F8,$F4,$06,$00,$F8,$FC,$19,$00,$F8
    .byte $04,$1A,$00,$00,$F4,$14,$00,$00,$FC,$1B,$00,$00,$04,$1C,$00,$08
    .byte $F4,$17,$00,$08,$FC,$1D,$00,$08,$04,$1E,$00,$10,$F4,$0F,$00,$10
    .byte $FC,$10,$00,$10,$04,$11,$00
B13C_9958:
    .byte $1F,$00
    .addr B13C_9BAC             ; 995A
    .byte $00,$00,$00,$00,$00,$00,$18,$0C,$18,$0C,$18,$0C,$18,$0C,$2D,$12
    .byte $E8,$F4,$02,$40,$E8,$FC,$1F,$00,$E8,$04,$20,$00,$F0,$F4,$21,$00
    .byte $F0,$FC,$22,$00,$F0,$04,$23,$00,$F8,$F4,$24,$00,$F8,$FC,$25,$00
    .byte $F8,$04,$26,$00,$00,$F4,$27,$00,$00,$FC,$28,$00,$00,$04,$29,$00
    .byte $08,$F4,$2A,$00,$08,$FC,$2B,$00,$08,$04,$2C,$00,$10,$F4,$0F,$00
    .byte $10,$FC,$10,$00,$10,$04,$11,$00
B13C_99B4:
    .byte $2D,$00
    .addr B13C_9BAC             ; 99B6
    .byte $00,$00,$00,$00,$00,$00,$18,$0C,$18,$0C,$18,$0C,$18,$0C,$35,$12
    .byte $E8,$F4,$00,$00,$E8,$FC,$01,$00,$E8,$04,$02,$00,$F0,$F4,$03,$00
    .byte $F0,$FC,$04,$00,$F0,$04,$05,$00,$F8,$F4,$06,$00,$F8,$FC,$2D,$00
    .byte $F8,$04,$08,$00,$00,$F4,$2E,$00,$00,$FC,$2F,$00,$00,$04,$30,$00
    .byte $08,$F4,$31,$00,$08,$FC,$32,$00,$08,$04,$0E,$00,$10,$F4,$33,$00
    .byte $10,$FC,$34,$00,$10,$04,$11,$00
B13C_9A10:
    .byte $40,$00
    .addr B13C_9BAC             ; 9A12
    .byte $00,$00,$00,$00,$00,$00,$18,$0C,$18,$0C,$18,$0C,$18,$0C,$11,$11
    .byte $E8,$F4,$00,$00,$E8,$FC,$01,$00,$E8,$04,$02,$00,$F0,$F4,$03,$00
    .byte $F0,$FC,$04,$00,$F0,$04,$05,$00,$F8,$F4,$06,$00,$F8,$FC,$07,$00
    .byte $F8,$04,$08,$00,$00,$FC,$09,$00,$00,$04,$0A,$00,$08,$F4,$0B,$00
    .byte $08,$FC,$0C,$00,$08,$04,$0D,$00,$10,$F4,$0E,$00,$10,$FC,$0F,$00
    .byte $10,$04,$10,$00
B13C_9A68:
    .byte $51,$00
    .addr B13C_9BAC             ; 9A6A
    .byte $00,$00,$00,$00,$00,$00,$18,$0C,$18,$0C,$18,$0C,$18,$0C,$1E,$0F
    .byte $E8,$F4,$11,$00,$E8,$FC,$12,$00,$E8,$04,$02,$00,$F0,$F4,$13,$00
    .byte $F0,$FC,$14,$00,$F0,$04,$05,$00,$F8,$F4,$15,$00,$F8,$FC,$16,$00
    .byte $F8,$04,$17,$00,$00,$FC,$18,$00,$00,$04,$19,$00,$08,$FC,$1A,$00
    .byte $08,$04,$1B,$00,$10,$FC,$1C,$00,$10,$04,$1D,$00
B13C_9AB8:
    .byte $5E,$00
    .addr B13C_9BAC             ; 9ABA
    .byte $00,$00,$00,$00,$00,$00,$18,$0C,$18,$0C,$18,$0C,$18,$0C,$2E,$10
    .byte $E8,$F4,$1E,$00,$E8,$FC,$1F,$00,$E8,$04,$20,$00,$F0,$F4,$21,$00
    .byte $F0,$FC,$22,$00,$F0,$04,$23,$00,$F8,$F4,$24,$00,$F8,$FC,$25,$00
    .byte $F8,$04,$26,$00,$00,$F4,$27,$00,$00,$FC,$28,$00,$00,$04,$29,$00
    .byte $08,$F4,$2A,$00,$08,$FC,$2B,$00,$10,$F4,$2C,$00,$10,$FC,$2D,$00
B13C_9B0C:
    .byte $6E,$00
    .addr B13C_9BAC             ; 9B0E
    .byte $00,$00,$00,$00,$00,$00,$18,$0C,$18,$0C,$18,$0C,$18,$0C,$3D,$0F
    .byte $E8,$F4,$2E,$00,$E8,$FC,$2F,$00,$E8,$04,$30,$00,$F0,$F4,$31,$00
    .byte $F0,$FC,$32,$00,$F0,$04,$33,$00,$F8,$FC,$34,$00,$F8,$04,$35,$00
    .byte $00,$FC,$36,$00,$00,$04,$37,$00,$08,$FC,$38,$00,$08,$04,$39,$00
    .byte $10,$F4,$3A,$00,$10,$FC,$3B,$00,$10,$04,$3C,$00
B13C_9B5C:
    .byte $7D,$00
    .addr B13C_9BAC             ; 9B5E
    .byte $00,$00,$00,$00,$00,$00,$18,$0C,$18,$0C,$18,$0C,$18,$0C,$3F,$0F
    .byte $E8,$F4,$3D,$00,$E8,$FC,$3E,$00,$E8,$04,$30,$00,$F0,$F4,$31,$00
    .byte $F0,$FC,$32,$00,$F0,$04,$33,$00,$F8,$FC,$34,$00,$F8,$04,$35,$00
    .byte $00,$FC,$36,$00,$00,$04,$37,$00,$08,$FC,$38,$00,$08,$04,$39,$00
    .byte $10,$F4,$3A,$00,$10,$FC,$3B,$00,$10,$04,$3C,$00
B13C_9BAC:
    .byte $14,$07,$17,$27,$37,$11,$08,$18,$3C,$20,$10,$0E,$0A,$2A,$16,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $279BCC-$279BEB (unused): bytes $20-$3F of the 64-byte palette set at $9BAC (the palette pointer of frame record $9B5C), all $0E (black), the same layout as the set $9F4C that LoadPaletteBlocks reads in full (4 x 16 bytes); SetObjectPalettes reads only +$01-$0F of $9BAC, and no other operand, word or immediate pair gives $9BCC-$9BEB
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B13C_9BEC:
    .byte $80,$00
    .addr B13C_9F4C             ; 9BEE
    .byte $00,$00,$00,$00,$00,$00,$0A,$0A,$FF,$07,$0C,$10,$0C,$10,$3B,$08
    .byte $F4,$F0,$00,$00,$F4,$F8,$01,$00,$F4,$00,$02,$00,$FC,$F0,$03,$00
    .byte $FC,$F8,$04,$00,$FC,$00,$05,$00,$04,$F8,$06,$00,$04,$00,$07,$00
B13C_9C20:
; data region $279C20-$279C31 (sprite): frame record $9C20 (entry 11 of the frame table $9800) header +$0..+$11: CHR address $0080, palette pointers $9F4C/$0000/$0000/$0000, hitbox bytes $0C/$10/$0C/$10/$0C/$10/$0C/$10; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$00
    .addr B13C_9F4C             ; 9C22
    .byte $00,$00,$00,$00,$00,$00,$0C,$10,$0C,$10,$0C,$10,$0C,$10
; data region $279C32-$279C32 (unused): byte +$12 ($3B, the same in every record of this table) of frame record $9C20 (entry 11 of the frame table $9800): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F7A7 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $3B,$08,$F4,$F0,$00,$00,$F4,$F8,$08,$00,$F4,$00,$09,$00,$FC,$F0
    .byte $0A,$00,$FC,$F8,$0B,$00,$FC,$00,$0C,$00,$04,$F8,$0D,$00,$04,$00
    .byte $0E,$00
B13C_9C54:
; data region $279C54-$279C65 (sprite): frame record $9C54 (entry 12 of the frame table $9800) header +$0..+$11: CHR address $0080, palette pointers $9F4C/$0000/$0000/$0000, hitbox bytes $0C/$10/$0C/$10/$0C/$10/$0C/$10; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$00
    .addr B13C_9F4C             ; 9C56
    .byte $00,$00,$00,$00,$00,$00,$0C,$10,$0C,$10,$0C,$10,$0C,$10
; data region $279C66-$279C66 (unused): byte +$12 ($3B, the same in every record of this table) of frame record $9C54 (entry 12 of the frame table $9800): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F7A7 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $3B,$09,$F4,$F0,$00,$00,$F4,$F8,$0F,$00,$F4,$00,$10,$00,$FC,$F0
    .byte $03,$00,$FC,$F8,$11,$00,$FC,$00,$12,$00,$04,$F8,$13,$00,$04,$00
    .byte $14,$00,$04,$08,$15,$00
B13C_9C8C:
; data region $279C8C-$279C9D (sprite): frame record $9C8C (entry 13 of the frame table $9800) header +$0..+$11: CHR address $0080, palette pointers $9F4C/$0000/$0000/$0000, hitbox bytes $0C/$10/$0C/$10/$0C/$10/$0C/$10; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$00
    .addr B13C_9F4C             ; 9C8E
    .byte $00,$00,$00,$00,$00,$00,$0C,$10,$0C,$10,$0C,$10,$0C,$10
; data region $279C9E-$279C9E (unused): byte +$12 ($3B, the same in every record of this table) of frame record $9C8C (entry 13 of the frame table $9800): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F7A7 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $3B,$09,$F4,$F0,$00,$00,$F4,$F8,$16,$00,$F4,$00,$17,$00,$FC,$F0
    .byte $18,$00,$FC,$F8,$19,$00,$FC,$00,$1A,$00,$04,$F0,$1B,$00,$04,$F8
    .byte $1C,$00,$04,$00,$1D,$00
B13C_9CC4:
    .byte $80,$00
    .addr B13C_9F4C             ; 9CC6
    .byte $00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18,$04,$18,$3B,$06
    .byte $FC,$E8,$1E,$00,$FC,$F0,$1F,$00,$FC,$F8,$1F,$00,$FC,$00,$1F,$00
    .byte $FC,$08,$1F,$00,$FC,$10,$1E,$40
B13C_9CF0:
    .byte $80,$00
    .addr B13C_9F4C             ; 9CF2
    .byte $00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18,$04,$18,$3B,$06
    .byte $FC,$E8,$20,$00,$FC,$F0,$21,$00,$FC,$F8,$1F,$00,$FC,$00,$1F,$00
    .byte $FC,$08,$1F,$00,$FC,$10,$1E,$40
B13C_9D1C:
    .byte $80,$00
    .addr B13C_9F4C             ; 9D1E
    .byte $00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18,$04,$18,$3B,$06
    .byte $FC,$E8,$20,$00,$FC,$F0,$22,$00,$FC,$F8,$23,$00,$FC,$00,$1F,$00
    .byte $FC,$08,$1F,$00,$FC,$10,$1E,$40
B13C_9D48:
    .byte $80,$00
    .addr B13C_9F4C             ; 9D4A
    .byte $00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18,$04,$18,$3B,$06
    .byte $FC,$E8,$20,$00,$FC,$F0,$22,$00,$FC,$F8,$24,$00,$FC,$00,$25,$00
    .byte $FC,$08,$1F,$00,$FC,$10,$1E,$40
B13C_9D74:
    .byte $80,$00
    .addr B13C_9F4C             ; 9D76
    .byte $00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18,$04,$18,$3B,$06
    .byte $FC,$E8,$20,$00,$FC,$F0,$22,$00,$FC,$F8,$24,$00,$FC,$00,$24,$40
    .byte $FC,$08,$26,$00,$FC,$10,$1E,$40
B13C_9DA0:
    .byte $80,$00
    .addr B13C_9F4C             ; 9DA2
    .byte $00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18,$04,$18,$3B,$06
    .byte $FC,$E8,$20,$00,$FC,$F0,$22,$00,$FC,$F8,$24,$00,$FC,$00,$24,$40
    .byte $FC,$08,$22,$40,$FC,$10,$20,$40
B13C_9DCC:
    .byte $80,$00
    .addr B13C_9F4C             ; 9DCE
    .byte $00,$00,$00,$00,$00,$00,$05,$05,$04,$06,$05,$05,$0B,$0B,$3B,$04
    .byte $FB,$FB,$27,$00,$FB,$03,$28,$00,$03,$FB,$29,$00,$03,$03,$2A,$00
B13C_9DF0:
; data region $279DF0-$279DFF (sprite): frame record $9DF0 (entry 21 of the frame table $9800) header +$0..+$F: CHR address $0080, palette pointers $9F4C/$0000/$0000/$0000, hitbox bytes $05/$05/$04/$06/$05/$05; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$00
    .addr B13C_9F4C             ; 9DF2
    .byte $00,$00,$00,$00,$00,$00,$05,$05,$04,$06,$05,$05,$0B,$0B,$3B,$04
    .byte $FB,$FB,$2B,$00,$FB,$03,$2C,$00,$03,$FB,$2D,$00,$03,$03,$2A,$00
B13C_9E14:
; data region $279E14-$279E25 (sprite): frame record $9E14 (entry 22 of the frame table $9800) header +$0..+$11: CHR address $0080, palette pointers $9F4C/$0000/$0000/$0000, hitbox bytes $05/$05/$04/$06/$05/$05/$0B/$0B; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$00
    .addr B13C_9F4C             ; 9E16
    .byte $00,$00,$00,$00,$00,$00,$05,$05,$04,$06,$05,$05,$0B,$0B
; data region $279E26-$279E26 (unused): byte +$12 ($3B, the same in every record of this table) of frame record $9E14 (entry 22 of the frame table $9800): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F7A7 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $3B,$04,$FB,$FB,$2E,$00,$FB,$03,$2F,$00,$03,$FB,$30,$00,$03,$03
    .byte $2A,$00
B13C_9E38:
    .byte $80,$00
    .addr B13C_9F4C             ; 9E3A
    .byte $00,$00,$00,$00,$00,$00,$05,$05,$04,$06,$05,$05,$0B,$0B,$3B,$04
    .byte $FB,$FB,$27,$00,$FB,$03,$28,$00,$03,$FB,$29,$00,$03,$03,$2A,$00
B13C_9E5C:
    .byte $80,$00
    .addr B13C_9F4C             ; 9E5E
    .byte $00,$00,$00,$00,$00,$00
; data region $279E66-$279E6D (sprite): frame record $9E5C (entry 24 of the frame table $9800) header +$A..+$11: hitbox bytes $00/$00/$08/$08/$00/$00/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $00,$00,$08,$08,$00,$00,$08,$08
; data region $279E6E-$279E6E (unused): byte +$12 ($3B, the same in every record of this table) of frame record $9E5C (entry 24 of the frame table $9800): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F7A7 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $3B,$01,$00,$00,$31,$00
B13C_9E74:
; data region $279E74-$279E85 (sprite): frame record $9E74 (entry 25 of the frame table $9800) header +$0..+$11: CHR address $0080, palette pointers $9F4C/$0000/$0000/$0000, hitbox bytes $00/$00/$08/$08/$00/$00/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$00
    .addr B13C_9F4C             ; 9E76
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $279E86-$279E86 (unused): byte +$12 ($3B, the same in every record of this table) of frame record $9E74 (entry 25 of the frame table $9800): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F7A7 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $3B,$01,$00,$00,$32,$00
B13C_9E8C:
; data region $279E8C-$279E9D (sprite): frame record $9E8C (entry 26 of the frame table $9800) header +$0..+$11: CHR address $0080, palette pointers $9F4C/$0000/$0000/$0000, hitbox bytes $00/$00/$08/$08/$00/$00/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$00
    .addr B13C_9F4C             ; 9E8E
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $279E9E-$279E9E (unused): byte +$12 ($3B, the same in every record of this table) of frame record $9E8C (entry 26 of the frame table $9800): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F7A7 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $3B,$01,$00,$00,$33,$00
B13C_9EA4:
; data region $279EA4-$279EB5 (sprite): frame record $9EA4 (entry 27 of the frame table $9800) header +$0..+$11: CHR address $0080, palette pointers $9F4C/$0000/$0000/$0000, hitbox bytes $00/$00/$08/$08/$00/$00/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$00
    .addr B13C_9F4C             ; 9EA6
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $279EB6-$279EB6 (unused): byte +$12 ($3B, the same in every record of this table) of frame record $9EA4 (entry 27 of the frame table $9800): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F7A7 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $3B,$01,$00,$00,$34,$00
B13C_9EBC:
; data region $279EBC-$279ECD (sprite): frame record $9EBC (entry 28 of the frame table $9800) header +$0..+$11: CHR address $0080, palette pointers $9F4C/$0000/$0000/$0000, hitbox bytes $00/$00/$08/$08/$00/$00/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$00
    .addr B13C_9F4C             ; 9EBE
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $279ECE-$279ECE (unused): byte +$12 ($3B, the same in every record of this table) of frame record $9EBC (entry 28 of the frame table $9800): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F7A7 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $3B,$01,$00,$00,$35,$00
B13C_9ED4:
; data region $279ED4-$279EE5 (sprite): frame record $9ED4 (entry 29 of the frame table $9800) header +$0..+$11: CHR address $0080, palette pointers $9F4C/$0000/$0000/$0000, hitbox bytes $00/$00/$08/$08/$00/$00/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$00
    .addr B13C_9F4C             ; 9ED6
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $279EE6-$279EE6 (unused): byte +$12 ($3B, the same in every record of this table) of frame record $9ED4 (entry 29 of the frame table $9800): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F7A7 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $3B,$01,$00,$00,$36,$00
B13C_9EEC:
; data region $279EEC-$279EFD (sprite): frame record $9EEC (entry 30 of the frame table $9800) header +$0..+$11: CHR address $0080, palette pointers $9F4C/$0000/$0000/$0000, hitbox bytes $00/$00/$08/$08/$00/$00/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$00
    .addr B13C_9F4C             ; 9EEE
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $279EFE-$279EFE (unused): byte +$12 ($3B, the same in every record of this table) of frame record $9EEC (entry 30 of the frame table $9800): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F7A7 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $3B,$01,$00,$00,$37,$00
B13C_9F04:
; data region $279F04-$279F15 (sprite): frame record $9F04 (entry 31 of the frame table $9800) header +$0..+$11: CHR address $0080, palette pointers $9F4C/$0000/$0000/$0000, hitbox bytes $00/$00/$08/$08/$00/$00/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$00
    .addr B13C_9F4C             ; 9F06
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $279F16-$279F16 (unused): byte +$12 ($3B, the same in every record of this table) of frame record $9F04 (entry 31 of the frame table $9800): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F7A7 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $3B,$01,$00,$00,$38,$00
B13C_9F1C:
; data region $279F1C-$279F2D (sprite): frame record $9F1C (entry 32 of the frame table $9800) header +$0..+$11: CHR address $0080, palette pointers $9F4C/$0000/$0000/$0000, hitbox bytes $00/$00/$08/$08/$00/$00/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$00
    .addr B13C_9F4C             ; 9F1E
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $279F2E-$279F2E (unused): byte +$12 ($3B, the same in every record of this table) of frame record $9F1C (entry 32 of the frame table $9800): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F7A7 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $3B,$01,$00,$00,$39,$00
B13C_9F34:
; data region $279F34-$279F45 (sprite): frame record $9F34 (entry 33 of the frame table $9800) header +$0..+$11: CHR address $0080, palette pointers $9F4C/$0000/$0000/$0000, hitbox bytes $00/$00/$08/$08/$00/$00/$08/$08; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject ($F635: only when ObjHitClass bit 7 marks a frame change, a path not taken for this frame in recorded play); its sprite list from +$13 is identified
    .byte $80,$00
    .addr B13C_9F4C             ; 9F36
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$08,$08,$00,$00,$08,$08
; data region $279F46-$279F46 (unused): byte +$12 ($3B, the same in every record of this table) of frame record $9F34 (entry 33 of the frame table $9800): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawObjectSprites ($F7A7 LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $3B,$01,$00,$00,$3A,$00
B13C_9F4C:
    .byte $14,$07,$17,$27,$37,$11,$08,$18,$3C,$20,$10,$0E,$0A,$2A,$16,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
; data region $279F8C-$279FFF (other): $00 fill to the end of bank $13C after the 64-byte palette set $9F4C-$9F8B (read by LoadPaletteBlocks)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
