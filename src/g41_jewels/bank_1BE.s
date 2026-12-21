; Jewels -- bank $1BE, file $37C000-$37DFFF, CPU $C000-$DFFF
; code 2531 bytes, CPU data 4964, graphics 0, untouched 1947
.segment "BANK_1BE"

    .incbin "baserom.bin", $37C000, $1000   ; 100% read by CPU
LD000:
    .addr LD032                 ; D000
    .addr LD06E                 ; D002
    .addr LD086                 ; D004
    .addr LD09E                 ; D006
    .addr LD0B6                 ; D008
    .addr LD0CE                 ; D00A
    .addr LD0E6                 ; D00C
    .addr LD0FE                 ; D00E
    .addr LD116                 ; D010
    .addr LD12E                 ; D012
    .addr LD146                 ; D014
    .addr LD15E                 ; D016
    .addr LD176                 ; D018
    .addr LD18E                 ; D01A
    .addr LD1A6                 ; D01C
    .addr LD1BE                 ; D01E
    .addr LD1D6                 ; D020
    .addr LD1EE                 ; D022
    .addr LD206                 ; D024
    .addr LD21E                 ; D026
    .addr LD236                 ; D028
    .addr LD24E                 ; D02A
    .addr LD272                 ; D02C
    .addr LD2AA                 ; D02E
    .addr LD326                 ; D030
LD032:
; data region $37D032-$37D043 (sprite): header bytes +$00-$11 of frame 0 (pointer $D032 in the frame table at $D000; +$04 holds $D2F6 but +$02 is zero, so SetObjectPalettes loads nothing): read by DrawObjectFrame ($F4DE) through SetObjectChrBanks, SetObjectPalettes and SetObjectHitbox when an object switches to frame 0; no recording drew frame 0
    .byte $00,$00,$00,$00
    .addr LD2F6                 ; D036
    .byte $00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14
; data region $37D044-$37D044 (unused): byte +$12 of the frame record of frame 0 ($D032): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $0A
; data region $37D045-$37D06D (sprite): frame 0 ($D032): sprite count 10 at +$13 and ten 4-byte sprite entries (tiles 0-9 in two rows), read by DrawObjectSprites (from DrawObjectFrame $F4DE or DrawSpriteByIndex $F789) with frame 0; no recording drew frame 0
    .byte $0A,$F8,$EC,$00,$01,$F8,$F4,$01,$01,$F8,$FC,$02,$01,$F8,$04,$03
    .byte $01,$F8,$0C,$04,$01,$00,$EC,$05,$01,$00,$F4,$06,$01,$00,$FC,$07
    .byte $01,$00,$04,$08,$01,$00,$0C,$09,$01
LD06E:
; data region $37D06E-$37D07F (sprite): header bytes +$00-$11 of frame 1 (pointer $D06E in the frame table at $D000): read by DrawObjectFrame ($F4DE) through SetObjectChrBanks (+$00/$01), SetObjectPalettes (palette words from +$02 up to a zero word) and SetObjectHitbox (+$0A-$11) when an object switches to this frame (bit 7 of $0AB8); the recordings drew the frame only without such a switch (DrawSpriteByIndex $F789 starts at +$13)
    .byte $0A,$00,$00,$00,$00,$00
    .addr LD306                 ; D074
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $37D080-$37D080 (unused): byte +$12 of the frame record of frame 1 ($D06E): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $0B,$01,$FC,$FC,$0A,$02
LD086:
; data region $37D086-$37D097 (sprite): header bytes +$00-$11 of frame 2 (pointer $D086 in the frame table at $D000): read by DrawObjectFrame ($F4DE) through SetObjectChrBanks (+$00/$01), SetObjectPalettes (palette words from +$02 up to a zero word) and SetObjectHitbox (+$0A-$11) when an object switches to this frame (bit 7 of $0AB8); the recordings drew the frame only without such a switch (DrawSpriteByIndex $F789 starts at +$13)
    .byte $0B,$00,$00,$00,$00,$00
    .addr LD306                 ; D08C
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $37D098-$37D098 (unused): byte +$12 of the frame record of frame 2 ($D086): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $0C,$01,$FC,$FC,$0B,$02
LD09E:
; data region $37D09E-$37D0AF (sprite): header bytes +$00-$11 of frame 3 (pointer $D09E in the frame table at $D000): read by DrawObjectFrame ($F4DE) through SetObjectChrBanks (+$00/$01), SetObjectPalettes (palette words from +$02 up to a zero word) and SetObjectHitbox (+$0A-$11) when an object switches to this frame (bit 7 of $0AB8); the recordings drew the frame only without such a switch (DrawSpriteByIndex $F789 starts at +$13)
    .byte $0C,$00,$00,$00,$00,$00
    .addr LD306                 ; D0A4
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $37D0B0-$37D0B0 (unused): byte +$12 of the frame record of frame 3 ($D09E): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $0D,$01,$FC,$FC,$0C,$02
LD0B6:
; data region $37D0B6-$37D0C7 (sprite): header bytes +$00-$11 of frame 4 (pointer $D0B6 in the frame table at $D000): read by DrawObjectFrame ($F4DE) through SetObjectChrBanks (+$00/$01), SetObjectPalettes (palette words from +$02 up to a zero word) and SetObjectHitbox (+$0A-$11) when an object switches to this frame (bit 7 of $0AB8); the recordings drew the frame only without such a switch (DrawSpriteByIndex $F789 starts at +$13)
    .byte $0D,$00,$00,$00,$00,$00
    .addr LD306                 ; D0BC
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $37D0C8-$37D0C8 (unused): byte +$12 of the frame record of frame 4 ($D0B6): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $0E,$01,$FC,$FC,$0D,$02
LD0CE:
; data region $37D0CE-$37D0DF (sprite): header bytes +$00-$11 of frame 5 (pointer $D0CE in the frame table at $D000): read by DrawObjectFrame ($F4DE) through SetObjectChrBanks (+$00/$01), SetObjectPalettes (palette words from +$02 up to a zero word) and SetObjectHitbox (+$0A-$11) when an object switches to this frame (bit 7 of $0AB8); the recordings drew the frame only without such a switch (DrawSpriteByIndex $F789 starts at +$13)
    .byte $0E,$00,$00,$00,$00,$00
    .addr LD306                 ; D0D4
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $37D0E0-$37D0E0 (unused): byte +$12 of the frame record of frame 5 ($D0CE): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $0F,$01,$FC,$FC,$0E,$02
LD0E6:
; data region $37D0E6-$37D0F7 (sprite): header bytes +$00-$11 of frame 6 (pointer $D0E6 in the frame table at $D000): read by DrawObjectFrame ($F4DE) through SetObjectChrBanks (+$00/$01), SetObjectPalettes (palette words from +$02 up to a zero word) and SetObjectHitbox (+$0A-$11) when an object switches to this frame (bit 7 of $0AB8); the recordings drew the frame only without such a switch (DrawSpriteByIndex $F789 starts at +$13)
    .byte $0F,$00,$00,$00,$00,$00
    .addr LD306                 ; D0EC
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $37D0F8-$37D0F8 (unused): byte +$12 of the frame record of frame 6 ($D0E6): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $10,$01,$FC,$FC,$0F,$02
LD0FE:
; data region $37D0FE-$37D10F (sprite): header bytes +$00-$11 of frame 7 (pointer $D0FE in the frame table at $D000): read by DrawObjectFrame ($F4DE) through SetObjectChrBanks (+$00/$01), SetObjectPalettes (palette words from +$02 up to a zero word) and SetObjectHitbox (+$0A-$11) when an object switches to this frame (bit 7 of $0AB8); the recordings drew the frame only without such a switch (DrawSpriteByIndex $F789 starts at +$13)
    .byte $10,$00
LD100:
    .byte $00
LD101:
    .byte $00,$00,$00
    .addr LD306                 ; D104
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $37D110-$37D110 (unused): byte +$12 of the frame record of frame 7 ($D0FE): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $11,$01,$FC,$FC,$10,$02
LD116:
; data region $37D116-$37D127 (sprite): header bytes +$00-$11 of frame 8 (pointer $D116 in the frame table at $D000): read by DrawObjectFrame ($F4DE) through SetObjectChrBanks (+$00/$01), SetObjectPalettes (palette words from +$02 up to a zero word) and SetObjectHitbox (+$0A-$11) when an object switches to this frame (bit 7 of $0AB8); the recordings drew the frame only without such a switch (DrawSpriteByIndex $F789 starts at +$13)
    .byte $11,$00,$00,$00,$00,$00
    .addr LD306                 ; D11C
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $37D128-$37D128 (unused): byte +$12 of the frame record of frame 8 ($D116): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $12,$01,$FC,$FC,$11,$02
LD12E:
; data region $37D12E-$37D13F (sprite): header bytes +$00-$11 of frame 9 (pointer $D12E in the frame table at $D000): read by DrawObjectFrame ($F4DE) through SetObjectChrBanks (+$00/$01), SetObjectPalettes (palette words from +$02 up to a zero word) and SetObjectHitbox (+$0A-$11) when an object switches to this frame (bit 7 of $0AB8); the recordings drew the frame only without such a switch (DrawSpriteByIndex $F789 starts at +$13)
    .byte $12,$00,$00,$00,$00,$00
    .addr LD306                 ; D134
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $37D140-$37D140 (unused): byte +$12 of the frame record of frame 9 ($D12E): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $13,$01,$FC,$FC,$12,$02
LD146:
; data region $37D146-$37D157 (sprite): header bytes +$00-$11 of frame 10 (pointer $D146 in the frame table at $D000): read by DrawObjectFrame ($F4DE) through SetObjectChrBanks (+$00/$01), SetObjectPalettes (palette words from +$02 up to a zero word) and SetObjectHitbox (+$0A-$11) when an object switches to this frame (bit 7 of $0AB8); the recordings drew the frame only without such a switch (DrawSpriteByIndex $F789 starts at +$13)
    .byte $13,$00,$00,$00,$00,$00
    .addr LD306                 ; D14C
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $37D158-$37D158 (unused): byte +$12 of the frame record of frame 10 ($D146): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $14,$01,$FC,$FC,$13,$02
LD15E:
    .byte $14,$00,$00,$00,$00,$00
    .addr LD306                 ; D164
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$15,$01,$FC,$FC,$14,$02
LD176:
    .byte $15,$00,$00,$00,$00,$00
    .addr LD306                 ; D17C
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$16,$01,$FC,$FC,$15,$02
LD18E:
; data region $37D18E-$37D19F (sprite): header bytes +$00-$11 of frame 13 (pointer $D18E in the frame table at $D000): read by DrawObjectFrame ($F4DE) through SetObjectChrBanks (+$00/$01), SetObjectPalettes (palette words from +$02 up to a zero word) and SetObjectHitbox (+$0A-$11) when an object switches to this frame (bit 7 of $0AB8); the recordings drew the frame only without such a switch (DrawSpriteByIndex $F789 starts at +$13)
    .byte $16,$00,$00,$00,$00,$00
    .addr LD306                 ; D194
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $37D1A0-$37D1A0 (unused): byte +$12 of the frame record of frame 13 ($D18E): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $17,$01,$FC,$FC,$16,$02
LD1A6:
    .byte $17,$00,$00,$00,$00,$00
    .addr LD306                 ; D1AC
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$18,$01,$FC,$FC,$17,$02
LD1BE:
; data region $37D1BE-$37D1CF (sprite): frame 15 (pointer $D1BE in the frame table at $D000): header +$00-$11, read by DrawObjectFrame ($F4DE) through SetObjectChrBanks (+$00/$01), SetObjectPalettes (palette words from +$02 up to a zero word) and SetObjectHitbox (+$0A-$11); then the sprite count (1) at +$13 and its 4-byte sprite entry, read by DrawObjectSprites from DrawObjectFrame or DrawSpriteByIndex ($F789) with frame 15; no recording drew this frame
    .byte $18,$00,$00,$00,$00,$00
    .addr LD306                 ; D1C4
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $37D1D0-$37D1D0 (unused): byte +$12 of the frame record of frame 15 ($D1BE): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $19
; data region $37D1D1-$37D1D5 (sprite): frame 15 ($D1BE): sprite count (1) at +$13 and one 4-byte sprite entry, read by DrawObjectSprites (from DrawObjectFrame $F4DE or DrawSpriteByIndex $F789) with frame 15; no recording drew this frame
    .byte $01,$FC,$FC,$18,$02
LD1D6:
    .byte $19,$00,$00,$00,$00,$00
    .addr LD306                 ; D1DC
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$1A,$01,$FC,$FC,$19,$02
LD1EE:
; data region $37D1EE-$37D1FF (sprite): frame 17 (pointer $D1EE in the frame table at $D000): header +$00-$11, read by DrawObjectFrame ($F4DE) through SetObjectChrBanks (+$00/$01), SetObjectPalettes (palette words from +$02 up to a zero word) and SetObjectHitbox (+$0A-$11); then the sprite count (1) at +$13 and its 4-byte sprite entry, read by DrawObjectSprites from DrawObjectFrame or DrawSpriteByIndex ($F789) with frame 17; no recording drew this frame
    .byte $1A,$00,$00,$00,$00,$00
    .addr LD306                 ; D1F4
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $37D200-$37D200 (unused): byte +$12 of the frame record of frame 17 ($D1EE): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $1B
; data region $37D201-$37D205 (sprite): frame 17 ($D1EE): sprite count (1) at +$13 and one 4-byte sprite entry, read by DrawObjectSprites (from DrawObjectFrame $F4DE or DrawSpriteByIndex $F789) with frame 17; no recording drew this frame
    .byte $01,$FC,$FC,$1A,$02
LD206:
    .byte $1B,$00,$00,$00,$00,$00
    .addr LD306                 ; D20C
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$1C,$01,$FC,$FC,$1B,$02
LD21E:
; data region $37D21E-$37D22F (sprite): frame 19 (pointer $D21E in the frame table at $D000): header +$00-$11, read by DrawObjectFrame ($F4DE) through SetObjectChrBanks (+$00/$01), SetObjectPalettes (palette words from +$02 up to a zero word) and SetObjectHitbox (+$0A-$11); then the sprite count (1) at +$13 and its 4-byte sprite entry, read by DrawObjectSprites from DrawObjectFrame or DrawSpriteByIndex ($F789) with frame 19; no recording drew this frame
    .byte $1C,$00,$00,$00,$00,$00
    .addr LD306                 ; D224
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $37D230-$37D230 (unused): byte +$12 of the frame record of frame 19 ($D21E): no routine of the module reads +$12 of a frame record (no LDY #$12 in its code; SetObjectHitbox stops at +$11 and the sprite count is at +$13); here it holds the CHR value of the next frame
    .byte $1D
; data region $37D231-$37D235 (sprite): frame 19 ($D21E): sprite count (1) at +$13 and one 4-byte sprite entry, read by DrawObjectSprites (from DrawObjectFrame $F4DE or DrawSpriteByIndex $F789) with frame 19; no recording drew this frame
    .byte $01,$FC,$FC,$1C,$02
LD236:
    .byte $1D,$00,$00,$00,$00,$00
    .addr LD306                 ; D23C
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$1D,$01,$FC,$FC,$1A,$C2
LD24E:
    .byte $1D,$00
    .addr LD2E6                 ; D250
    .byte $00,$00,$00,$00,$00,$00,$04,$10,$04,$10,$04,$10,$04,$10,$21,$04
    .byte $FC,$F0,$1D,$00,$FC,$F8,$1E,$00,$FC,$00,$1F,$00,$FC,$08,$20,$00
LD272:
    .byte $21,$00
    .addr LD2E6                 ; D274
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$2A,$09
    .byte $F8,$EC,$21,$00,$F8,$F4,$22,$00,$F8,$FC,$23,$00,$F8,$04,$24,$00
    .byte $F8,$0C,$25,$00,$00,$EC,$26,$00,$00,$F4,$27,$00,$00,$FC,$28,$00
    .byte $00,$04,$29,$00
LD2AA:
    .byte $2A,$00
    .addr LD2E6                 ; D2AC
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$34,$0A
    .byte $F8,$EC,$2A,$00,$F8,$F4,$2B,$00,$F8,$FC,$2C,$00,$F8,$04,$2D,$00
    .byte $F8,$0C,$2E,$00,$00,$EC,$2F,$00,$00,$F4,$30,$00,$00,$FC,$31,$00
    .byte $00,$04,$32,$00,$00,$0C,$33,$00
LD2E6:
; data region $37D2E6-$37D2E6 (unused): byte 0 of the 16-byte sprite palette at $D2E6 (frames 21-23, +$02): SetObjectPalettes ($F5B3) copies bytes 1-15 only (LDY #$00 / INY before the first read), colour 0 being transparent
    .byte $3B,$22,$20,$12,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
LD2F6:
; data region $37D2F6-$37D2FF (unused): start of a 16-byte sprite palette at $D2F6 ($3B fill except colours 1-3 $16 $20 $27): only frame 0 points at it, from +$04, and SetObjectPalettes stops at the zero word at +$02, so nothing loads it
    .byte $3B,$16,$20,$27,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
LD306:
    .byte $3B,$0E,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
LD326:
    .byte $40,$00,$00,$00,$00,$00,$00,$00
    .addr LD39A                 ; D32E
    .byte $08,$18,$08,$18,$08,$18,$08,$18,$0C,$0C,$F8,$E8,$00,$03,$F8,$F0
    .byte $01,$03,$F8,$F8,$02,$03,$F8,$00,$03,$03,$F8,$08,$04,$03,$F8,$10
    .byte $05,$03,$00,$E8,$06,$03,$00,$F0,$07,$03,$00,$F8,$08,$03,$00,$00
    .byte $09,$03,$00,$08,$0A,$03,$00,$10,$0B,$03
; data region $37D36A-$37D399 (other): $3B fill (the black that the palettes here use for unused colours) between the end of frame 24's record ($D326, 12 sprites, ends $D369) and the palette at $D39A
    .byte $3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
LD39A:
; data region $37D39A-$37D39A (unused): byte 0 (colour 0) of the 16-byte palette at $D39A that frame 24 points at from +$08: SetObjectPalettes copies bytes 1-15 only, and stops at frame 24's zero word at +$02 anyway
    .byte $3B,$3B,$20,$0E,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
LD3AA:
    .addr LD3AE                 ; D3AA
    .addr LD43A                 ; D3AC
LD3AE:
    .byte $01,$12,$20,$0F,$00,$FF,$00,$00,$00,$00
    .addr LD3BA                 ; D3B8
LD3BA:
    .byte $11,$00,$0E,$00,$0A,$00,$19,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $08,$00,$31,$00,$37,$00,$16,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $17,$00,$20,$00,$27,$00,$14,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $1F,$00,$03,$00,$38,$00,$04,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LD43A:
    .byte $01,$12,$20,$0F,$00,$FF,$08,$00,$02,$00
    .addr LD446                 ; D444
LD446:
    .byte $0E,$00,$31,$00,$12,$00,$03,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $2A,$00,$20,$00,$16,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $08,$00,$24,$00,$14,$00,$37,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $2C,$00,$04,$00
LD4AA:
    .byte $03
LD4AB:
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    LDA #$00                    ; D4C6
    STA MapSpeedY               ; D4C8
    LDA #$00                    ; D4CA
    STA MapSpeedX               ; D4CC
    LDA #$80                    ; D4CE
    STA MapScrollRequest        ; D4D0
    LDA PadHeld                 ; D4D2
    AND #$01                    ; D4D4
    BEQ LD4DC                   ; D4D6
    LDA #$02                    ; D4D8
    STA MapSpeedX               ; D4DA
LD4DC:
    LDA PadHeld                 ; D4DC
    AND #$02                    ; D4DE
    BEQ LD4E6                   ; D4E0
    LDA #$FE                    ; D4E2
    STA MapSpeedX               ; D4E4
LD4E6:
    LDA PadHeld                 ; D4E6
    AND #$04                    ; D4E8
    BEQ LD4F0                   ; D4EA
    LDA #$02                    ; D4EC
    STA MapSpeedY               ; D4EE
LD4F0:
    LDA PadHeld                 ; D4F0
    AND #$08                    ; D4F2
    BEQ LD4FA                   ; D4F4
    LDA #$FE                    ; D4F6
    STA MapSpeedY               ; D4F8
LD4FA:
    RTS                         ; D4FA
RunStateMachine:
    JSR RandomNext              ; D4FB
    LDA PadHeld                 ; D4FE
    BEQ LD505                   ; D500
    JSR RandomNext              ; D502
LD505:
    LDA StateMajor              ; D505
    LSR A                       ; D507
    LSR A                       ; D508
    LSR A                       ; D509
    LSR A                       ; D50A
    JSR JumpTableA              ; D50B
    .word StateMajor0           ; D50E
    .word StateMajor1           ; D510
    .word StateMajor2           ; D512
    .word StateMajor3           ; D514
    .word StateMajor4           ; D516
; data region $37D518-$37D51B (table): entries 5 and 6 (StateMajor5, StateMajor6) of the jump table after JSR JumpTableA at $D50B, indexed by StateMajor / 16; the recordings never reached those major states
    .word StateMajor5           ; D518
    .word StateMajor6           ; D51A
StateMajor0:
    LDA #$A0                    ; D51C
    STA PPUCTRL_Shadow          ; D51E
    LDA PPUMASK_Shadow          ; D520
    ORA #$1E                    ; D522
    STA PPUMASK_Shadow          ; D524
    LDA #$40                    ; D526
    STA Reg2010_Shadow          ; D528
    JSR ClearAllObjects         ; D52A
    LDA #$10                    ; D52D
    JSR SetStateMajor           ; D52F
    LDA #$FE                    ; D532
    STA SndRequest              ; D534
    RTS                         ; D537
StateMajor1:
    LDA #$20                    ; D538
    JSR SetStateMajor           ; D53A
    RTS                         ; D53D
StateMajor2:
    LDA #$40                    ; D53E
    JSR SetStateMajor           ; D540
    RTS                         ; D543
StateMajor3:
    LDA StateMajor              ; D544
    AND #$0F                    ; D546
    JSR JumpTableA              ; D548
; data region $37D54B-$37D54E (table): entries 0 and 1 (State30, State31) of the jump table after JSR JumpTableA at $D548 in StateMajor3, indexed by StateMajor & $0F; the recordings never reached major state 3
    .word State30               ; D54B
    .word State31               ; D54D
State30:
    LDA #$A0                    ; D54F
    STA PPUCTRL_Shadow          ; D551
    LDA #$00                    ; D553
    STA StageStartNametable     ; D555
    LDA #$00                    ; D557
    STA StageStartScrollY       ; D559
    STA StageStartScrollX       ; D55B
    STA StageNumber             ; D55D
    JSR LoadStage               ; D55F
    LDA #$00                    ; D562
    STA $00                     ; D564
    LDA #$26                    ; D566
    STA $02                     ; D568
    LDA #$05                    ; D56A
    STA $03                     ; D56C
    LDA #$00                    ; D56E
    SEC                         ; D570
    SBC #$26                    ; D571
    STA $06                     ; D573
    LDA #$20                    ; D575
    SBC #$05                    ; D577
    STA $07                     ; D579
    JSR FillMemory              ; D57B
    LDA #$31                    ; D57E
    JSR SetStateMajor           ; D580
    LDA #$00                    ; D583
    STA $0500                   ; D585
    STA SpawnType               ; D588
    LDA #$00                    ; D58B
    STA SpawnAction             ; D58D
    LDA #$00                    ; D590
    STA SpawnAnimSet            ; D592
    LDA #$00                    ; D595
    STA SpawnAngle              ; D597
    LDA #$8A                    ; D59A
    STA SpawnY                  ; D59C
    LDA #$00                    ; D59F
    STA SpawnYHi                ; D5A1
    LDA #$30                    ; D5A4
    STA SpawnX                  ; D5A6
    LDA #$00                    ; D5A9
    STA SpawnXHi                ; D5AB
    LDA #$00                    ; D5AE
    STA SpawnHitClass           ; D5B0
    LDA #$00                    ; D5B3
    STA SpawnFlags              ; D5B5
    LDA #$FF                    ; D5B8
    STA SpawnHealth             ; D5BA
    LDA #$00                    ; D5BD
    STA SpawnDamage             ; D5BF
    LDA #$02                    ; D5C2
    STA SpawnProBank            ; D5C4
    LDA #$00                    ; D5C7
    STA SpawnFrameBank          ; D5C9
    LDA #$22                    ; D5CC
    STA SpawnSpriteAttr         ; D5CE
    LDA #$00                    ; D5D1
    STA SpawnByte15             ; D5D3
    LDA #$02                    ; D5D6
    STA $04                     ; D5D8
    LDA #$0E                    ; D5DA
    STA $05                     ; D5DC
    JSR EmptyHook               ; D5DE
    JSR SpawnObjectSlots1to10   ; D5E1
    LDA #$04                    ; D5E4
    STA SndRequest              ; D5E6
    RTS                         ; D5E9
State31:
    RTS                         ; D5EA
StateMajor4:
    LDA #$0A                    ; D5EB
    STA AddrA000Bank            ; D5ED
    JSR MapRomA000              ; D5EF
    JSR DispatchGameState       ; D5F2
    RTS                         ; D5F5
StateMajor5:
    RTS                         ; D5F6
StateMajor6:
    RTS                         ; D5F7
LoadStage:
    LDA #$00                    ; D5F8
    STA MapScrollRequest        ; D5FA
    LDA PPUCTRL_Shadow          ; D5FC
    AND #$7F                    ; D5FE
    STA PPUCTRL                 ; D600
    LDA PPUMASK_Shadow          ; D603
    AND #$F7                    ; D605
    AND #$EF                    ; D607
    STA PPUMASK                 ; D609
    JSR ClearPaletteBuffer      ; D60C
    JSR WaitVBlankStart         ; D60F
    JSR UploadPalette           ; D612
    LDA Reg4106_Shadow          ; D615
    STA VT_4106                 ; D617
    LDA StageNumber             ; D61A
    ASL A                       ; D61C
    TAY                         ; D61D
    LDA LD3AA,Y                 ; D61E
    STA $04                     ; D621
    LDA LD3AA+1,Y               ; D623
    STA $05                     ; D626
    BCC LD634                   ; D628
    LDA LD4AA,Y                 ; D62A
    STA $04                     ; D62D
    LDA LD4AB,Y                 ; D62F
    STA $05                     ; D632
LD634:
    LDY #$00                    ; D634
    LDA ($04),Y                 ; D636
    STA StageLayout             ; D638
    INY                         ; D63A
    LDA ($04),Y                 ; D63B
    STA StageGfxBits            ; D63D
    INY                         ; D63F
    LDA ($04),Y                 ; D640
    STA StageRecordByte2        ; D642
    INY                         ; D644
    LDA ($04),Y                 ; D645
    STA StageRecordByte3        ; D647
    INY                         ; D649
    LDA ($04),Y                 ; D64A
    STA StageChrBank0           ; D64C
    INY                         ; D64E
    LDA ($04),Y                 ; D64F
    STA StageChrBank1           ; D651
    INY                         ; D653
    LDA ($04),Y                 ; D654
    STA StageChrHiBits          ; D656
    INY                         ; D658
    LDA ($04),Y                 ; D659
    STA StageRecordByte7        ; D65B
    INY                         ; D65D
    LDA ($04),Y                 ; D65E
    STA StageFirstScreen        ; D660
    INY                         ; D662
    LDA ($04),Y                 ; D663
    STA StageFirstScreen+1      ; D665
    INY                         ; D667
    LDA ($04),Y                 ; D668
    STA StagePalettePtr         ; D66A
    INY                         ; D66C
    LDA ($04),Y                 ; D66D
    STA StagePalettePtr+1       ; D66F
    LDA Reg2010_Shadow          ; D671
    AND #$6D                    ; D673
    ORA #$04                    ; D675
    ORA StageGfxBits            ; D677
    STA Reg2010_Shadow          ; D679
    STA VT_GFXCTRL1             ; D67B
    LDA Reg2010_Shadow          ; D67E
    AND #$10                    ; D680
    BEQ LD69A                   ; D682
    LDA LaunchChrBase           ; D684
    CLC                         ; D686
    ADC #$00                    ; D687
    ASL A                       ; D689
    CLC                         ; D68A
    ADC StageChrBank0           ; D68B
    STA StageChrBank0           ; D68D
    LDA LaunchChrBase           ; D68F
    CLC                         ; D691
    ADC #$00                    ; D692
    ASL A                       ; D694
    CLC                         ; D695
    ADC StageChrBank1           ; D696
    STA StageChrBank1           ; D698
LD69A:
    LDA Reg2010_Shadow          ; D69A
    AND #$10                    ; D69C
    BNE LD6BC                   ; D69E
    LDA LaunchChrBase           ; D6A0
    CLC                         ; D6A2
    ADC #$00                    ; D6A3
    ASL A                       ; D6A5
    ASL A                       ; D6A6
    ASL A                       ; D6A7
    ASL A                       ; D6A8
    CLC                         ; D6A9
    ADC StageChrBank0           ; D6AA
    STA StageChrBank0           ; D6AC
    LDA LaunchChrBase           ; D6AE
    CLC                         ; D6B0
    ADC #$00                    ; D6B1
    ASL A                       ; D6B3
    ASL A                       ; D6B4
    ASL A                       ; D6B5
    ASL A                       ; D6B6
    CLC                         ; D6B7
    ADC StageChrBank1           ; D6B8
    STA StageChrBank1           ; D6BA
LD6BC:
    LDA StageChrBank0           ; D6BC
    STA ChrBank0000             ; D6BE
    LDA StageChrBank1           ; D6C0
    STA ChrBank0800             ; D6C2
    JSR WriteChrBanks           ; D6C4
    LDA Reg2018_Shadow          ; D6C7
    AND #$F7                    ; D6C9
    ORA StageChrHiBits          ; D6CB
    STA Reg2018_Shadow          ; D6CD
    STA VT_CHR_VA18             ; D6CF
    JSR DrawStageNametables     ; D6D2
    LDA StagePalettePtr         ; D6D5
    STA $04                     ; D6D7
    LDA StagePalettePtr+1       ; D6D9
    STA $05                     ; D6DB
    LDY #$00                    ; D6DD
    LDX #$00                    ; D6DF
LD6E1:
    LDA ($04),Y                 ; D6E1
    STA PaletteBuffer,X         ; D6E3
    INY                         ; D6E6
    LDA ($04),Y                 ; D6E7
    STA PaletteBytes+128,X      ; D6E9
    INY                         ; D6EC
    INX                         ; D6ED
    CPX #$10                    ; D6EE
    BNE LD6E1                   ; D6F0
    LDX #$00                    ; D6F2
LD6F4:
    LDA ($04),Y                 ; D6F4
    STA PaletteBytes+32,X       ; D6F6
    INY                         ; D6F9
    LDA ($04),Y                 ; D6FA
    STA PaletteBytes+160,X      ; D6FC
    INY                         ; D6FF
    INX                         ; D700
    CPX #$10                    ; D701
    BNE LD6F4                   ; D703
    LDX #$00                    ; D705
LD707:
    LDA ($04),Y                 ; D707
    STA PaletteBytes+64,X       ; D709
    INY                         ; D70C
    LDA ($04),Y                 ; D70D
    STA PaletteBytes+192,X      ; D70F
    INY                         ; D712
    INX                         ; D713
    CPX #$10                    ; D714
    BNE LD707                   ; D716
    LDX #$00                    ; D718
LD71A:
    LDA ($04),Y                 ; D71A
    STA PaletteBytes+96,X       ; D71C
    INY                         ; D71F
    LDA ($04),Y                 ; D720
    STA PaletteBytes+224,X      ; D722
    INY                         ; D725
    INX                         ; D726
    CPX #$10                    ; D727
    BNE LD71A                   ; D729
    LDA PaletteBuffer           ; D72B
    STA PaletteBytes+8          ; D72E
    STA PaletteBytes+16         ; D731
    STA PaletteBytes+24         ; D734
    LDA StageStartNametable     ; D737
    AND #$03                    ; D739
    STA $0F                     ; D73B
    LDA PPUCTRL_Shadow          ; D73D
    AND #$FC                    ; D73F
    ORA $0F                     ; D741
    STA PPUCTRL_Shadow          ; D743
    LDA StageStartScrollY       ; D745
    AND #$0F                    ; D747
    ASL A                       ; D749
    ASL A                       ; D74A
    ASL A                       ; D74B
    ASL A                       ; D74C
    STA ScrollY                 ; D74D
    LDA StageStartScrollX       ; D74F
    AND #$0F                    ; D751
    ASL A                       ; D753
    ASL A                       ; D754
    ASL A                       ; D755
    ASL A                       ; D756
    STA ScrollX                 ; D757
    LDA StageStartScrollY       ; D759
    AND #$10                    ; D75B
    LSR A                       ; D75D
    LSR A                       ; D75E
    LSR A                       ; D75F
    STA $0F                     ; D760
    LDA StageStartScrollX       ; D762
    AND #$10                    ; D764
    LSR A                       ; D766
    LSR A                       ; D767
    LSR A                       ; D768
    LSR A                       ; D769
    ORA $0F                     ; D76A
    CLC                         ; D76C
    ADC #$00                    ; D76D
    AND #$03                    ; D76F
    STA $0F                     ; D771
    LDA PPUCTRL_Shadow          ; D773
    AND #$FC                    ; D775
    ORA $0F                     ; D777
    STA PPUCTRL_Shadow          ; D779
    JSR WaitVBlankStart         ; D77B
    JSR UploadPalette           ; D77E
    LDA ScrollX                 ; D781
    STA PPUSCROLL               ; D783
    LDA ScrollY                 ; D786
    STA PPUSCROLL               ; D788
    LDA Reg2010_Shadow          ; D78B
    STA VT_GFXCTRL1             ; D78D
    LDA PPUCTRL_Shadow          ; D790
    STA PPUCTRL                 ; D792
    LDA PPUMASK_Shadow          ; D795
    STA PPUMASK                 ; D797
    RTS                         ; D79A
DrawStageNametables:
    LDA StageLayout             ; D79B
    AND #$03                    ; D79D
    JSR JumpTableA              ; D79F
; data region $37D7A2-$37D7A3 (table): entry 0 (DrawNametablesLayout0) of the jump table after JSR JumpTableA at $D79F in DrawStageNametables, indexed by StageLayout & 3 (both stages use layout 1)
    .word DrawNametablesLayout0 ; D7A2
    .word DrawNametablesLayout1 ; D7A4
; data region $37D7A6-$37D7A9 (table): entries 2 and 3 (DrawNametablesLayout2/3) of the jump table after JSR JumpTableA at $D79F in DrawStageNametables, indexed by StageLayout & 3
    .word DrawNametablesLayout2 ; D7A6
    .word DrawNametablesLayout3 ; D7A8
DrawNametablesLayout0:
    LDA #$00                    ; D7AA
    STA ScreenOffset            ; D7AC
    LDA #$00                    ; D7AE
    STA $00                     ; D7B0
    LDA #$20                    ; D7B2
    STA $01                     ; D7B4
    JSR DrawNametable           ; D7B6
    RTS                         ; D7B9
DrawNametablesLayout1:
    LDA #$00                    ; D7BA
    STA ScreenOffset            ; D7BC
    LDA #$00                    ; D7BE
    STA $00                     ; D7C0
    LDA #$20                    ; D7C2
    STA $01                     ; D7C4
    JSR DrawNametable           ; D7C6
    LDA #$01                    ; D7C9
    STA ScreenOffset            ; D7CB
    LDA #$00                    ; D7CD
    STA $00                     ; D7CF
    LDA #$2C                    ; D7D1
    STA $01                     ; D7D3
    JSR DrawNametable           ; D7D5
    RTS                         ; D7D8
DrawNametablesLayout2:
    LDA #$00                    ; D7D9
    STA ScreenOffset            ; D7DB
    LDA #$00                    ; D7DD
    STA $00                     ; D7DF
    LDA #$20                    ; D7E1
    STA $01                     ; D7E3
    JSR DrawNametable           ; D7E5
    LDA #$01                    ; D7E8
    STA ScreenOffset            ; D7EA
    LDA #$00                    ; D7EC
    STA $00                     ; D7EE
    LDA #$2C                    ; D7F0
    STA $01                     ; D7F2
; data region $37D7F4-$37D7F4 (code): bank 1BE $D7F4: the opcode of JSR $D808 at the end of DrawNametablesLayout2 $D7D9 (word 2 of the jump table at $D7A2, after JSR $E122 at $D79F), between the decoded code up to $D7F2 and the code region at $37D7F5; its CPU-read flag alone is the discarded read of the taken BNE at $D703 (page crossing)
    .byte $20
; data region $37D7F5-$37D7F7 (code): code reachable through the jump table at $D7A2 (layout 2, DrawNametablesLayout2): JSR $D808 / RTS, the end of the routine
    .byte $08,$D8,$60
DrawNametablesLayout3:
    LDA #$00                    ; D7F8
    STA ScreenOffset            ; D7FA
    LDA #$00                    ; D7FC
    STA $00                     ; D7FE
    LDA #$20                    ; D800
    STA $01                     ; D802
    JSR DrawNametable           ; D804
    RTS                         ; D807
DrawNametable:
    LDA StageFirstScreen        ; D808
    CLC                         ; D80A
    ADC ScreenOffset            ; D80B
    STA $06                     ; D80D
    LDA StageFirstScreen+1      ; D80F
    ADC #$00                    ; D811
    STA $07                     ; D813
    LSR $06                     ; D815
    ROR $07                     ; D817
    LSR $06                     ; D819
    ROR $07                     ; D81B
    LSR $06                     ; D81D
    ROR $07                     ; D81F
    LDA #$06                    ; D821
    CLC                         ; D823
    ADC $06                     ; D824
    STA $02                     ; D826
    LDA #$00                    ; D828
    CLC                         ; D82A
    ADC $07                     ; D82B
    STA $03                     ; D82D
    LDA $02                     ; D82F
    ASL A                       ; D831
    STA Addr8000Bank            ; D832
    JSR MapRom8000              ; D834
    LDA StageFirstScreen        ; D837
    CLC                         ; D839
    ADC ScreenOffset            ; D83A
    AND #$07                    ; D83C
    STA $07                     ; D83E
    LDA StageFirstScreen+1      ; D840
    ADC #$00                    ; D842
    STA $06                     ; D844
    ASL $07                     ; D846
    ASL $07                     ; D848
    LDA $07                     ; D84A
    CLC                         ; D84C
    ADC #$80                    ; D84D
    STA $05                     ; D84F
    LDA $06                     ; D851
    STA $04                     ; D853
    LDA $01                     ; D855
    STA PPUADDR                 ; D857
    LDA $00                     ; D85A
    STA PPUADDR                 ; D85C
    LDA #$00                    ; D85F
    STA $06                     ; D861
    LDA #$04                    ; D863
    STA $07                     ; D865
    LDY #$00                    ; D867
LD869:
    LDA ($04),Y                 ; D869
    STA PPUDATA                 ; D86B
    LDA $04                     ; D86E
    CLC                         ; D870
    ADC #$01                    ; D871
    STA $04                     ; D873
    LDA $05                     ; D875
    ADC #$00                    ; D877
    STA $05                     ; D879
    LDA $06                     ; D87B
    SEC                         ; D87D
    SBC #$01                    ; D87E
    STA $06                     ; D880
    LDA $07                     ; D882
    SBC #$00                    ; D884
    STA $07                     ; D886
    LDA $06                     ; D888
    ORA $07                     ; D88A
    BNE LD869                   ; D88C
    LDA $04                     ; D88E
    SEC                         ; D890
    SBC #$40                    ; D891
    STA $04                     ; D893
    LDA $05                     ; D895
    SBC #$00                    ; D897
    STA $05                     ; D899
    LDA $01                     ; D89B
    AND #$04                    ; D89D
    STA $00                     ; D89F
    LDA $01                     ; D8A1
    AND #$08                    ; D8A3
    LSR A                       ; D8A5
    ORA $00                     ; D8A6
    ASL A                       ; D8A8
    ASL A                       ; D8A9
    ASL A                       ; D8AA
    ASL A                       ; D8AB
    TAX                         ; D8AC
    LDY #$00                    ; D8AD
LD8AF:
    LDA ($04),Y                 ; D8AF
    STA AttrTableCopy,X         ; D8B1
    INX                         ; D8B4
    INY                         ; D8B5
    CPY #$40                    ; D8B6
    BNE LD8AF                   ; D8B8
    RTS                         ; D8BA
QueueScreenBlockX2:
    TYA                         ; D8BB
    PHA                         ; D8BC
    TXA                         ; D8BD
    PHA                         ; D8BE
    LSR $05                     ; D8BF
    ROR $04                     ; D8C1
    LSR $03                     ; D8C3
    ROR $02                     ; D8C5
    LDA $05                     ; D8C7
    LSR A                       ; D8C9
    LSR A                       ; D8CA
    CLC                         ; D8CB
    ADC StageFirstScreen        ; D8CC
    LSR A                       ; D8CE
    LSR A                       ; D8CF
    LSR A                       ; D8D0
    CLC                         ; D8D1
    ADC #$06                    ; D8D2
    ASL A                       ; D8D4
    STA Addr8000Bank            ; D8D5
    JSR MapRom8000              ; D8D7
    LDA $05                     ; D8DA
    AND #$03                    ; D8DC
    STA $01                     ; D8DE
    LDA $05                     ; D8E0
    LSR A                       ; D8E2
    LSR A                       ; D8E3
    CLC                         ; D8E4
    ADC StageFirstScreen        ; D8E5
    AND #$07                    ; D8E7
    ASL A                       ; D8E9
    ASL A                       ; D8EA
    CLC                         ; D8EB
    ADC $01                     ; D8EC
    CLC                         ; D8EE
    ADC #$80                    ; D8EF
    STA $05                     ; D8F1
    LDA $03                     ; D8F3
    CLC                         ; D8F5
    AND #$0F                    ; D8F6
    ADC #$20                    ; D8F8
    STA $03                     ; D8FA
    LDX #$00                    ; D8FC
LD8FE:
    LDY #$00                    ; D8FE
    TXA                         ; D900
    PHA                         ; D901
    LDX VramQueueWrite          ; D902
    LDA $03                     ; D904
    STA VramQueue,X             ; D906
    INX                         ; D909
    LDA $02                     ; D90A
    STA VramQueue,X             ; D90C
    INX                         ; D90F
    LDA $06                     ; D910
    SEC                         ; D912
    SBC #$01                    ; D913
    ORA #$40                    ; D915
    STA VramQueue,X             ; D917
    INX                         ; D91A
LD91B:
    LDA ($04),Y                 ; D91B
    STA VramQueue,X             ; D91D
    INX                         ; D920
    INY                         ; D921
    CPY $06                     ; D922
    BNE LD91B                   ; D924
    STX VramQueueWrite          ; D926
    PLA                         ; D928
    TAX                         ; D929
    LDA $04                     ; D92A
    CLC                         ; D92C
    ADC #$20                    ; D92D
    STA $04                     ; D92F
    LDA $05                     ; D931
    ADC #$00                    ; D933
    STA $05                     ; D935
    LDA $02                     ; D937
    CLC                         ; D939
    ADC #$20                    ; D93A
    STA $02                     ; D93C
    LDA $03                     ; D93E
    ADC #$00                    ; D940
    STA $03                     ; D942
    INX                         ; D944
    CPX $07                     ; D945
    BNE LD8FE                   ; D947
    PLA                         ; D949
    TAX                         ; D94A
    PLA                         ; D94B
    TAY                         ; D94C
    RTS                         ; D94D
QueueScreenBlockX2_2:
    TYA                         ; D94E
    PHA                         ; D94F
    TXA                         ; D950
    PHA                         ; D951
    LSR $05                     ; D952
    ROR $04                     ; D954
    LSR $03                     ; D956
    ROR $02                     ; D958
    LDA $05                     ; D95A
    LSR A                       ; D95C
    LSR A                       ; D95D
    CLC                         ; D95E
    ADC StageFirstScreen        ; D95F
    LSR A                       ; D961
    LSR A                       ; D962
    LSR A                       ; D963
    CLC                         ; D964
    ADC #$06                    ; D965
    ASL A                       ; D967
    STA Addr8000Bank            ; D968
    JSR MapRom8000              ; D96A
    LDX #$00                    ; D96D
CopyScreenAttributeRow:
    LDY #$00                    ; D96F
CopyScreenAttribute:
    TYA                         ; D971
    PHA                         ; D972
    STA ScreenOffset            ; D973
    CLC                         ; D975
    ADC $04                     ; D976
    STA $00                     ; D978
    LDA $05                     ; D97A
    ADC #$00                    ; D97C
    AND #$03                    ; D97E
    STA $01                     ; D980
    LSR $01                     ; D982
    ROR $00                     ; D984
    LSR $01                     ; D986
    ROR $00                     ; D988
    LSR $01                     ; D98A
    ROR $00                     ; D98C
    LSR $01                     ; D98E
    ROR $00                     ; D990
    LSR $01                     ; D992
    ROR $00                     ; D994
    LSR $01                     ; D996
    ROR $00                     ; D998
    LSR $01                     ; D99A
    ROR $00                     ; D99C
    ASL $00                     ; D99E
    ASL $00                     ; D9A0
    ASL $00                     ; D9A2
    LDA $04                     ; D9A4
    CLC                         ; D9A6
    ADC ScreenOffset            ; D9A7
    AND #$1F                    ; D9A9
    LSR A                       ; D9AB
    LSR A                       ; D9AC
    CLC                         ; D9AD
    ADC $00                     ; D9AE
    CLC                         ; D9B0
    ADC #$C0                    ; D9B1
    STA $00                     ; D9B3
    LDA #$03                    ; D9B5
    STA $01                     ; D9B7
    LDA $05                     ; D9B9
    LSR A                       ; D9BB
    LSR A                       ; D9BC
    CLC                         ; D9BD
    ADC StageFirstScreen        ; D9BE
    AND #$07                    ; D9C0
    ASL A                       ; D9C2
    ASL A                       ; D9C3
    CLC                         ; D9C4
    ADC $01                     ; D9C5
    CLC                         ; D9C7
    ADC #$80                    ; D9C8
    STA $01                     ; D9CA
    LDY #$00                    ; D9CC
    LDA ($00),Y                 ; D9CE
    STA $0E                     ; D9D0
    LDA $04                     ; D9D2
    CLC                         ; D9D4
    ADC ScreenOffset            ; D9D5
    AND #$40                    ; D9D7
    LSR A                       ; D9D9
    LSR A                       ; D9DA
    LSR A                       ; D9DB
    LSR A                       ; D9DC
    LSR A                       ; D9DD
    STA $0F                     ; D9DE
    LDA $04                     ; D9E0
    CLC                         ; D9E2
    ADC ScreenOffset            ; D9E3
    AND #$02                    ; D9E5
    LSR A                       ; D9E7
    CLC                         ; D9E8
    ADC $0F                     ; D9E9
    TAY                         ; D9EB
    LDA $0E                     ; D9EC
    AND LDAE0,Y                 ; D9EE
CopyScreenAttributeShift:
    CPY #$00                    ; D9F1
    BEQ LD9FB                   ; D9F3
    LSR A                       ; D9F5
    LSR A                       ; D9F6
    DEY                         ; D9F7
    JMP CopyScreenAttributeShift; D9F8
LD9FB:
    STA $0F                     ; D9FB
    PLA                         ; D9FD
    TAY                         ; D9FE
    CLC                         ; D9FF
    ADC $02                     ; DA00
    STA $00                     ; DA02
    LDA $03                     ; DA04
    ADC #$00                    ; DA06
    AND #$03                    ; DA08
    STA $01                     ; DA0A
    TXA                         ; DA0C
    PHA                         ; DA0D
    TYA                         ; DA0E
    PHA                         ; DA0F
    LSR $01                     ; DA10
    ROR $00                     ; DA12
    LSR $01                     ; DA14
    ROR $00                     ; DA16
    LSR $01                     ; DA18
    ROR $00                     ; DA1A
    LSR $01                     ; DA1C
    ROR $00                     ; DA1E
    LSR $01                     ; DA20
    ROR $00                     ; DA22
    LSR $01                     ; DA24
    ROR $00                     ; DA26
    LSR $01                     ; DA28
    ROR $00                     ; DA2A
    ASL $00                     ; DA2C
    ASL $00                     ; DA2E
    ASL $00                     ; DA30
    LDA $02                     ; DA32
    CLC                         ; DA34
    ADC ScreenOffset            ; DA35
    AND #$1F                    ; DA37
    LSR A                       ; DA39
    LSR A                       ; DA3A
    CLC                         ; DA3B
    ADC $00                     ; DA3C
    STA $00                     ; DA3E
    LDA $03                     ; DA40
    AND #$04                    ; DA42
    ASL A                       ; DA44
    ASL A                       ; DA45
    ASL A                       ; DA46
    ASL A                       ; DA47
    CLC                         ; DA48
    ADC $00                     ; DA49
    TAX                         ; DA4B
    LDA $03                     ; DA4C
    AND #$FC                    ; DA4E
    CLC                         ; DA50
    ADC #$03                    ; DA51
    CLC                         ; DA53
    ADC #$20                    ; DA54
    STA $01                     ; DA56
    LDA $00                     ; DA58
    CLC                         ; DA5A
    ADC #$C0                    ; DA5B
    STA $00                     ; DA5D
    LDA $02                     ; DA5F
    CLC                         ; DA61
    ADC ScreenOffset            ; DA62
    AND #$40                    ; DA64
    LSR A                       ; DA66
    LSR A                       ; DA67
    LSR A                       ; DA68
    LSR A                       ; DA69
    LSR A                       ; DA6A
    STA $0E                     ; DA6B
    LDA $02                     ; DA6D
    CLC                         ; DA6F
    ADC ScreenOffset            ; DA70
    AND #$02                    ; DA72
    LSR A                       ; DA74
    CLC                         ; DA75
    ADC $0E                     ; DA76
    ASL A                       ; DA78
    ASL A                       ; DA79
    CLC                         ; DA7A
    ADC $0F                     ; DA7B
    TAY                         ; DA7D
    LDA AttrTableCopy,X         ; DA7E
    AND LDAF4,Y                 ; DA81
    ORA LDAE4,Y                 ; DA84
    STA AttrTableCopy,X         ; DA87
    LDA AttrTableCopy,X         ; DA8A
    STA $0E                     ; DA8D
    LDX VramQueueWrite          ; DA8F
    LDA $01                     ; DA91
    STA VramQueue,X             ; DA93
    INX                         ; DA96
    LDA $00                     ; DA97
    STA VramQueue,X             ; DA99
    INX                         ; DA9C
    LDA #$40                    ; DA9D
    STA VramQueue,X             ; DA9F
    INX                         ; DAA2
    LDA $0E                     ; DAA3
    STA VramQueue,X             ; DAA5
    INX                         ; DAA8
    STX VramQueueWrite          ; DAA9
    PLA                         ; DAAB
    TAY                         ; DAAC
    PLA                         ; DAAD
    TAX                         ; DAAE
    INY                         ; DAAF
    INY                         ; DAB0
    CPY $06                     ; DAB1
    BEQ LDAB8                   ; DAB3
    JMP CopyScreenAttribute     ; DAB5
LDAB8:
    LDA $04                     ; DAB8
    CLC                         ; DABA
    ADC #$40                    ; DABB
    STA $04                     ; DABD
    LDA $05                     ; DABF
    ADC #$00                    ; DAC1
    STA $05                     ; DAC3
    LDA $02                     ; DAC5
    CLC                         ; DAC7
    ADC #$40                    ; DAC8
    STA $02                     ; DACA
    LDA $03                     ; DACC
    ADC #$00                    ; DACE
    STA $03                     ; DAD0
    INX                         ; DAD2
    INX                         ; DAD3
    CPX $07                     ; DAD4
    BEQ LDADB                   ; DAD6
    JMP CopyScreenAttributeRow  ; DAD8
LDADB:
    PLA                         ; DADB
    TAX                         ; DADC
    PLA                         ; DADD
    TAY                         ; DADE
    RTS                         ; DADF
LDAE0:
; data region $37DAE0-$37DAE0 (table): bank 1BE $DAE0: entry 0 ($03) of the 4-entry attribute mask table $DAE0 ($03,$0C,$30,$C0), read by AND $DAE0,Y at $D9EE (executed in recordings) with Y = 0-3 built from bit 6 and bit 1 of $04 + $17 ($D9D2-$D9EB: 0, 1, 2 or 3); its own CPU-read flag is the discarded read after the RTS at $DADF
    .byte $03,$0C,$30,$C0
LDAE4:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LDAF4:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LDB04:
    RTS                         ; DB04
SpawnMapListObjects:
; when $87 = $80: spawns the objects of the map's object list whose position equals the camera (as in Fire Fight; never run in testing)
    LDA MapScrollRequest        ; DB05
    CMP #$80                    ; DB07
    BNE LDB04                   ; DB09
    LDA MapBank                 ; DB0B
    STA Addr8000Bank            ; DB0D
    JSR MapRom8000              ; DB0F
LDB12:
    LDA MapNumber               ; DB12
    ASL A                       ; DB14
    TAY                         ; DB15
    STA $02                     ; DB16
    STA $03                     ; DB18
    BCC LDB20                   ; DB1A
    STA $02                     ; DB1C
    STA $03                     ; DB1E
LDB20:
    LDY #$04                    ; DB20
    LDA ($02),Y                 ; DB22
    STA $04                     ; DB24
    INY                         ; DB26
    LDA ($02),Y                 ; DB27
    STA $05                     ; DB29
    LDA MapObjectIndex          ; DB2B
    STA $00                     ; DB2E
    LDA #$00                    ; DB30
    STA $01                     ; DB32
    ASL $00                     ; DB34
    ROL $01                     ; DB36
    ASL $00                     ; DB38
    ROL $01                     ; DB3A
    ASL $00                     ; DB3C
    ROL $01                     ; DB3E
    ASL $00                     ; DB40
    ROL $01                     ; DB42
    LDA $04                     ; DB44
    CLC                         ; DB46
    ADC $00                     ; DB47
    STA $02                     ; DB49
    LDA $05                     ; DB4B
    ADC $01                     ; DB4D
    STA $03                     ; DB4F
    LDY #$00                    ; DB51
    LDA ($02),Y                 ; DB53
    CMP #$FF                    ; DB55
    BNE LDB5A                   ; DB57
    RTS                         ; DB59
LDB5A:
    STA SpawnType               ; DB5A
    INY                         ; DB5D
    LDA ($02),Y                 ; DB5E
    STA SpawnAction             ; DB60
    INY                         ; DB63
    LDA ($02),Y                 ; DB64
    STA SpawnAnimSet            ; DB66
    INY                         ; DB69
    LDA ($02),Y                 ; DB6A
    STA SpawnAngle              ; DB6C
    INY                         ; DB6F
    LDA ($02),Y                 ; DB70
    STA SpawnY                  ; DB72
    INY                         ; DB75
    LDA ($02),Y                 ; DB76
    STA SpawnYHi                ; DB78
    INY                         ; DB7B
    LDA ($02),Y                 ; DB7C
    STA SpawnX                  ; DB7E
    INY                         ; DB81
    LDA ($02),Y                 ; DB82
    STA SpawnXHi                ; DB84
    INY                         ; DB87
    LDA ($02),Y                 ; DB88
    STA SpawnHitClass           ; DB8A
    INY                         ; DB8D
    LDA ($02),Y                 ; DB8E
    STA SpawnFlags              ; DB90
    INY                         ; DB93
    LDA ($02),Y                 ; DB94
    STA SpawnHealth             ; DB96
    INY                         ; DB99
    LDA ($02),Y                 ; DB9A
    STA SpawnDamage             ; DB9C
    INY                         ; DB9F
    LDA ($02),Y                 ; DBA0
    STA SpawnProBank            ; DBA2
    INY                         ; DBA5
    LDA ($02),Y                 ; DBA6
    STA SpawnFrameBank          ; DBA8
    INY                         ; DBAB
    LDA ($02),Y                 ; DBAC
    STA SpawnSpriteAttr         ; DBAE
    INY                         ; DBB1
    LDA ($02),Y                 ; DBB2
    STA SpawnByte15             ; DBB4
    LDA SpawnY                  ; DBB7
    SEC                         ; DBBA
    SBC CameraY                 ; DBBB
    LDA SpawnYHi                ; DBBD
    SBC CameraY+1               ; DBC0
    BNE LDBE2                   ; DBC2
    LDA SpawnX                  ; DBC4
    SEC                         ; DBC7
    SBC CameraX                 ; DBC8
    LDA SpawnXHi                ; DBCA
    SBC CameraX+1               ; DBCD
    BNE LDBE2                   ; DBCF
    LDA SpawnHitClass           ; DBD1
    AND #$3F                    ; DBD4
    STA SpawnHitClass           ; DBD6
    JSR SpawnMapListEntry       ; DBD9
    INC MapObjectIndex          ; DBDC
    JMP LDB12                   ; DBDF
LDBE2:
    RTS                         ; DBE2
SpawnMapListEntry:
; SpawnMapListObjects: bits 4-5 of the entry's $0E0A pick the slot range (JumpTableA)
    LDA SpawnHitClass           ; DBE3
    AND #$30                    ; DBE6
    LSR A                       ; DBE8
    LSR A                       ; DBE9
    LSR A                       ; DBEA
    LSR A                       ; DBEB
    JSR JumpTableA              ; DBEC
; data region $37DBEF-$37DBF6 (table): the four entries of the jump table after JSR JumpTableA at $DBEC in SpawnMapListObjects, indexed by bits 4-5 of the spawn entry's $0E0A; no recording spawned map list objects
    .word SpawnMapEntrySlots1to10; DBEF
    .word SpawnMapEntrySlots18to23; DBF1
    .word SpawnMapEntrySlots18to23; DBF3
    .word SpawnMapEntrySlots11to12; DBF5
SpawnMapEntrySlots1to10:
; $0E0A & $0F, then the record at $0E02 with SpawnObjectSlots1to10
    LDA SpawnHitClass           ; DBF7
    AND #$0F                    ; DBFA
    STA SpawnHitClass           ; DBFC
    LDA #$02                    ; DBFF
    STA $04                     ; DC01
    LDA #$0E                    ; DC03
    STA $05                     ; DC05
    JSR EmptyHook               ; DC07
    JSR SpawnObjectSlots1to10   ; DC0A
    RTS                         ; DC0D
SpawnMapEntrySlots18to23:
; $0E0A & $3F, SpawnObjectSlots18to23 (bit codes 1 and 2)
    LDA SpawnHitClass           ; DC0E
    AND #$3F                    ; DC11
    STA SpawnHitClass           ; DC13
    LDA #$02                    ; DC16
    STA $04                     ; DC18
    LDA #$0E                    ; DC1A
    STA $05                     ; DC1C
    JSR EmptyHook               ; DC1E
    JSR SpawnObjectSlots18to23  ; DC21
    RTS                         ; DC24
SpawnMapEntrySlots11to12:
; $0E0A & $0F, SpawnObjectSlots11to12
    LDA SpawnHitClass           ; DC25
    AND #$0F                    ; DC28
    STA SpawnHitClass           ; DC2A
    LDA #$02                    ; DC2D
    STA $04                     ; DC2F
    LDA #$0E                    ; DC31
    STA $05                     ; DC33
    JSR EmptyHook               ; DC35
    JSR SpawnObjectSlots11to12  ; DC38
    RTS                         ; DC3B
HitCenterOfX:
    JSR HitCenterYOfX           ; DC3C
    JSR HitCenterXOfX           ; DC3F
    RTS                         ; DC42
HitCenterYOfX:
    LDA ObjHitBottom,X          ; DC43
    CLC                         ; DC46
    ADC ObjHitTop,X             ; DC47
    LSR A                       ; DC4A
    STA $0E                     ; DC4B
    LDA ObjYLo,X                ; DC4D
    SEC                         ; DC50
    SBC ObjHitTop,X             ; DC51
    STA HitCenterY              ; DC54
    LDA ObjYHi,X                ; DC56
    SBC #$00                    ; DC59
    STA HitCenterY+1            ; DC5B
    LDA HitCenterY              ; DC5D
    CLC                         ; DC5F
    ADC $0E                     ; DC60
    STA HitCenterY              ; DC62
    LDA HitCenterY+1            ; DC64
    ADC #$00                    ; DC66
    STA HitCenterY+1            ; DC68
    RTS                         ; DC6A
HitCenterXOfX:
    LDA ObjHitRight,X           ; DC6B
    CLC                         ; DC6E
    ADC ObjHitLeft,X            ; DC6F
    LSR A                       ; DC72
    STA HitHalfWidth            ; DC73
    LDA ObjXLo,X                ; DC75
    SEC                         ; DC78
    SBC ObjHitLeft,X            ; DC79
    STA HitCenterX              ; DC7C
    LDA ObjXHi,X                ; DC7E
    SBC #$00                    ; DC81
    STA HitCenterX+1            ; DC83
    LDA HitCenterX              ; DC85
    CLC                         ; DC87
    ADC HitHalfWidth            ; DC88
    STA HitCenterX              ; DC8A
    LDA HitCenterX+1            ; DC8C
    ADC #$00                    ; DC8E
    STA HitCenterX+1            ; DC90
    RTS                         ; DC92
HitCenterOfY:
    JSR HitCenterYOfY           ; DC93
    JSR HitCenterXOfY           ; DC96
    RTS                         ; DC99
HitCenterYOfY:
    LDA ObjHitBottom,Y          ; DC9A
    CLC                         ; DC9D
    ADC ObjHitTop,Y             ; DC9E
    LSR A                       ; DCA1
    STA $00                     ; DCA2
    LDA ObjYLo,Y                ; DCA4
    SEC                         ; DCA7
    SBC ObjHitTop,Y             ; DCA8
    STA $06                     ; DCAB
    LDA ObjYHi,Y                ; DCAD
    SBC #$00                    ; DCB0
    STA $07                     ; DCB2
    LDA $06                     ; DCB4
    CLC                         ; DCB6
    ADC $00                     ; DCB7
    STA $06                     ; DCB9
    LDA $07                     ; DCBB
    ADC #$00                    ; DCBD
    STA $07                     ; DCBF
    RTS                         ; DCC1
HitCenterXOfY:
    LDA ObjHitRight,Y           ; DCC2
    CLC                         ; DCC5
    ADC ObjHitLeft,Y            ; DCC6
    LSR A                       ; DCC9
    STA $04                     ; DCCA
    LDA ObjXLo,Y                ; DCCC
    SEC                         ; DCCF
    SBC ObjHitLeft,Y            ; DCD0
    STA $02                     ; DCD3
    LDA ObjXHi,Y                ; DCD5
    SBC #$00                    ; DCD8
    STA $03                     ; DCDA
    LDA $02                     ; DCDC
    CLC                         ; DCDE
    ADC $04                     ; DCDF
    STA $02                     ; DCE1
    LDA $03                     ; DCE3
    ADC #$00                    ; DCE5
    STA $03                     ; DCE7
    RTS                         ; DCE9
TestHitOverlap:
    LDA $0E                     ; DCEA
    CLC                         ; DCEC
    ADC $00                     ; DCED
    STA $00                     ; DCEF
    LDA HitHalfWidth            ; DCF1
    CLC                         ; DCF3
    ADC $04                     ; DCF4
    STA $04                     ; DCF6
    LDA HitCenterY              ; DCF8
    SEC                         ; DCFA
    SBC $06                     ; DCFB
    STA $06                     ; DCFD
    LDA HitCenterY+1            ; DCFF
    SBC $07                     ; DD01
    STA $07                     ; DD03
    BPL LDD18                   ; DD05
    LDA $06                     ; DD07
    EOR #$FF                    ; DD09
    CLC                         ; DD0B
    ADC #$01                    ; DD0C
    .byte $85,$06,$A5,$07,$49,$FF,$69,$00,$85,$07
LDD18:
    LDA HitCenterX              ; DD18
    SEC                         ; DD1A
    SBC $02                     ; DD1B
    STA $02                     ; DD1D
    LDA HitCenterX+1            ; DD1F
    SBC $03                     ; DD21
    STA $03                     ; DD23
    BPL LDD38                   ; DD25
    LDA $02                     ; DD27
    EOR #$FF                    ; DD29
    CLC                         ; DD2B
    ADC #$01                    ; DD2C
    STA $02                     ; DD2E
    LDA $03                     ; DD30
    EOR #$FF                    ; DD32
    ADC #$00                    ; DD34
    STA $03                     ; DD36
LDD38:
    LDA $07                     ; DD38
    BNE LDD4B                   ; DD3A
    LDA $03                     ; DD3C
    BNE LDD4B                   ; DD3E
    LDA $00                     ; DD40
    CMP $06                     ; DD42
    BCC LDD4C                   ; DD44
    LDA $04                     ; DD46
    CMP $02                     ; DD48
    RTS                         ; DD4A
LDD4B:
    CLC                         ; DD4B
LDD4C:
    RTS                         ; DD4C
RecordHit:
; 24-slot RecordHit: partner + bit 6 into $0AD0 of both objects, damage $0AA0 subtracted from HP $0A88
    TXA                         ; DD4D
    ORA #$40                    ; DD4E
    STA ObjHitBy,Y              ; DD50
    TYA                         ; DD53
    ORA #$40                    ; DD54
    STA ObjHitBy,X              ; DD56
    LDA ObjHealth,X             ; DD59
    CMP #$FF                    ; DD5C
    BEQ LDD6B                   ; DD5E
    SEC                         ; DD60
    SBC ObjDamage,Y             ; DD61
    BCS LDD68                   ; DD64
    LDA #$00                    ; DD66
LDD68:
    STA ObjHealth,X             ; DD68
LDD6B:
    LDA ObjHealth,Y             ; DD6B
    CMP #$FF                    ; DD6E
    BEQ LDD7D                   ; DD70
    SEC                         ; DD72
    SBC ObjDamage,X             ; DD73
    BCS LDD7A                   ; DD76
    LDA #$00                    ; DD78
LDD7A:
    STA ObjHealth,Y             ; DD7A
LDD7D:
    RTS                         ; DD7D
    LDX #$00                    ; DD7E
LDD80:
    LDA ObjHitClass,X           ; DD80
    AND #$0F                    ; DD83
    BEQ LDDAA                   ; DD85
    JSR HitCenterOfX            ; DD87
    LDY #$0E                    ; DD8A
LDD8C:
    TYA                         ; DD8C
    EOR FrameCounter            ; DD8D
    AND #$01                    ; DD8F
    BNE LDDA5                   ; DD91
    LDA ObjHitClass,Y           ; DD93
    AND #$0F                    ; DD96
    BEQ LDDA5                   ; DD98
    JSR HitCenterOfY            ; DD9A
    JSR TestHitOverlap          ; DD9D
    BCC LDDA5                   ; DDA0
    JSR RecordHit               ; DDA2
LDDA5:
    INY                         ; DDA5
    CPY #$10                    ; DDA6
    BNE LDD8C                   ; DDA8
LDDAA:
    INX                         ; DDAA
    CPX #$01                    ; DDAB
    BNE LDD80                   ; DDAD
    RTS                         ; DDAF
CheckHitsSlot0vs1to10:
; object 0 (if it has a hit class $0AB8) against objects 1-10 on alternate frames
    LDX #$00                    ; DDB0
LDDB2:
    LDA ObjHitClass,X           ; DDB2
    AND #$0F                    ; DDB5
    BEQ LDDDC                   ; DDB7
    JSR HitCenterOfX            ; DDB9
    LDY #$01                    ; DDBC
LDDBE:
    TYA                         ; DDBE
    EOR FrameCounter            ; DDBF
    AND #$01                    ; DDC1
    BNE LDDD7                   ; DDC3
    LDA ObjHitClass,Y           ; DDC5
    AND #$0F                    ; DDC8
    BEQ LDDD7                   ; DDCA
    JSR HitCenterOfY            ; DDCC
    JSR TestHitOverlap          ; DDCF
    BCC LDDD7                   ; DDD2
    JSR RecordHit               ; DDD4
LDDD7:
    INY                         ; DDD7
    CPY #$0B                    ; DDD8
    BNE LDDBE                   ; DDDA
LDDDC:
    INX                         ; DDDC
    CPX #$01                    ; DDDD
    BNE LDDB2                   ; DDDF
    RTS                         ; DDE1
CheckHitsSlot0vs11to12:
; object 0 against objects 11-12
    LDX #$00                    ; DDE2
LDDE4:
    LDA ObjHitClass,X           ; DDE4
    AND #$0F                    ; DDE7
    BEQ LDE0E                   ; DDE9
    JSR HitCenterOfX            ; DDEB
    LDY #$0B                    ; DDEE
LDDF0:
    TYA                         ; DDF0
    EOR FrameCounter            ; DDF1
    AND #$01                    ; DDF3
    BNE LDE09                   ; DDF5
    LDA ObjHitClass,Y           ; DDF7
    AND #$0F                    ; DDFA
    BEQ LDE09                   ; DDFC
    JSR HitCenterOfY            ; DDFE
    JSR TestHitOverlap          ; DE01
    BCC LDE09                   ; DE04
    JSR RecordHit               ; DE06
LDE09:
    INY                         ; DE09
    CPY #$0D                    ; DE0A
    BNE LDDF0                   ; DE0C
LDE0E:
    INX                         ; DE0E
    CPX #$01                    ; DE0F
    BNE LDDE4                   ; DE11
    RTS                         ; DE13
    LDX #$01                    ; DE14
LDE16:
    LDA ObjHitClass,X           ; DE16
    AND #$0F                    ; DE19
    BEQ LDE40                   ; DE1B
    JSR HitCenterOfX            ; DE1D
    LDY #$0D                    ; DE20
LDE22:
    TYA                         ; DE22
    EOR FrameCounter            ; DE23
    AND #$01                    ; DE25
    BNE LDE3B                   ; DE27
    LDA ObjHitClass,Y           ; DE29
    AND #$0F                    ; DE2C
    BEQ LDE3B                   ; DE2E
    JSR HitCenterOfY            ; DE30
    JSR TestHitOverlap          ; DE33
    BCC LDE3B                   ; DE36
    JSR RecordHit               ; DE38
LDE3B:
    INY                         ; DE3B
    CPY #$0E                    ; DE3C
    BNE LDE22                   ; DE3E
LDE40:
    INX                         ; DE40
    CPX #$0B                    ; DE41
    BNE LDE16                   ; DE43
    RTS                         ; DE45
CheckHitsSlots1to10vs11to12:
; objects 1-10 against objects 11-12
    LDX #$01                    ; DE46
LDE48:
    LDA ObjHitClass,X           ; DE48
    AND #$0F                    ; DE4B
    BEQ LDE72                   ; DE4D
    JSR HitCenterOfX            ; DE4F
    LDY #$0B                    ; DE52
LDE54:
    TYA                         ; DE54
    EOR FrameCounter            ; DE55
    AND #$01                    ; DE57
    BNE LDE6D                   ; DE59
    LDA ObjHitClass,Y           ; DE5B
    AND #$0F                    ; DE5E
    BEQ LDE6D                   ; DE60
    JSR HitCenterOfY            ; DE62
    JSR TestHitOverlap          ; DE65
    BCC LDE6D                   ; DE68
    JSR RecordHit               ; DE6A
LDE6D:
    INY                         ; DE6D
    CPY #$0D                    ; DE6E
    BNE LDE54                   ; DE70
LDE72:
    INX                         ; DE72
    CPX #$0B                    ; DE73
    BNE LDE48                   ; DE75
    RTS                         ; DE77
; data region $37DE78-$37DE78 (unused): code: bank 1BE $DE78, the opcode of LDX #$00, first byte of the uncalled hit check $DE78-$DEB4 (see $37DE79); its only CPU-read flag is the discarded read after the RTS at $DE77; no JSR/JMP operand, jump table word or lo/hi immediate pair for $DE78 in banks 1B8-1BF
    .byte $A2
; data region $37DE79-$37DEB4 (unused): code: a hit check at $DE78 (LDX #$00: object 0 against objects 18-23, HitCenterOfX/HitCenterOfY/TestHitOverlap/RecordHit, partners into $0DD0), decoding cleanly to RTS at $DEB4; no JSR/JMP or pointer to $DE78 in the module's banks
    .byte $00,$BD,$B8,$0A,$29,$0F,$F0,$2E,$A9,$FF,$9D,$D0,$0D,$20,$3C,$DC
    .byte $A0,$12,$B9,$B8,$0A,$29,$0F,$F0,$18,$A9,$FF,$99,$D0,$0D,$20,$93
    .byte $DC,$20,$EA,$DC,$90,$0B,$20,$4D,$DD,$98,$9D,$D0,$0D,$8A,$99,$D0
    .byte $0D,$C8,$C0,$18,$D0,$DC,$E8,$E0,$01,$D0,$C6,$60
ClearHitFlags:
; clears bit 6 of $0AD0 for all 24 objects
    LDX #$00                    ; DEB5
LDEB7:
    LDA ObjHitBy,X              ; DEB7
    AND #$40                    ; DEBA
    BEQ LDEC6                   ; DEBC
    LDA ObjHitBy,X              ; DEBE
    AND #$BF                    ; DEC1
    STA ObjHitBy,X              ; DEC3
LDEC6:
    INX                         ; DEC6
    CPX #$18                    ; DEC7
    BNE LDEB7                   ; DEC9
    RTS                         ; DECB
LDECC:
    .byte $00
LDECD:
    .byte $00
LDECE:
    .byte $00
LDECF:
    .byte $00
LDED0:
    .byte $00
LDED1:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; DED2
    CLD                         ; DED4
    SEI                         ; DED5
    LDX #$FF                    ; DED6
    TXS                         ; DED8
    LDA #$00                    ; DED9
    STA PPUCTRL                 ; DEDB
    STA PPUMASK                 ; DEDE
    STA PPUSCROLL               ; DEE1
    STA PPUSCROLL               ; DEE4
    STA VT_TIMER_IRQOFF         ; DEE7
    LDA #$00                    ; DEEA
    STA SND_CHN                 ; DEEC
    LDA #$C0                    ; DEEF
    STA JOY2                    ; DEF1
LDEF4:
    LDA PPUSTATUS               ; DEF4
    BMI LDEF4                   ; DEF7
LDEF9:
    LDA PPUSTATUS               ; DEF9
    BPL LDEF9                   ; DEFC
    LDA #$3F                    ; DEFE
    STA PPUADDR                 ; DF00
    LDA #$00                    ; DF03
    STA PPUADDR                 ; DF05
    LDX #$00                    ; DF08
LDF0A:
    LDA #$0E                    ; DF0A
    STA PPUDATA                 ; DF0C
    INX                         ; DF0F
    BNE LDF0A                   ; DF10
    TYA                         ; DF12
    PHA                         ; DF13
    LDA LDECC,Y                 ; DF14
    PHA                         ; DF17
    LDA LDECD,Y                 ; DF18
    PHA                         ; DF1B
    LDA LDECE,Y                 ; DF1C
    PHA                         ; DF1F
    LDA LDECF,Y                 ; DF20
    PHA                         ; DF23
    LDA LDED0,Y                 ; DF24
    PHA                         ; DF27
    LDA LDED1,Y                 ; DF28
    PHA                         ; DF2B
    LDX #$00                    ; DF2C
LDF2E:
    LDA LDF40,X                 ; DF2E
    STA ReturnStub,X            ; DF31
    INX                         ; DF34
    TXA                         ; DF35
    CLC                         ; DF36
    ADC #$40                    ; DF37
    CMP #$6C                    ; DF39
    BNE LDF2E                   ; DF3B
    JMP ReturnStub              ; DF3D
LDF40:
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00
; data region $37DFA1-$37DFFF (other): $00 fill to the end of bank $1BE after the return-to-menu stub ($DF40-$DF6B)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
