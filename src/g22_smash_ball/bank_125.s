; Smash Ball -- bank $125, file $24A000-$24BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 4036, graphics 0, untouched 4156
.segment "BANK_125"

    .incbin "baserom.bin", $24A000, $1028   ; 78% read by CPU
; data region $24B028-$24B0A7 (table): bank 125: object frame record pointer table read by DrawObject and DrawSpriteByIndex ($9000 + index * 2, index from $6058,X), 84 words up to the first record at $90A8
    .byte $54,$94,$70,$94,$8C,$94,$A8,$94,$C4,$94,$E0,$94,$FC,$94,$18,$95
    .byte $34,$95,$50,$95,$6C,$95,$88,$95,$A4,$95,$C0,$95,$DC,$95,$F8,$95
    .byte $14,$96,$30,$96,$4C,$96,$68,$96,$84,$96,$A0,$96,$BC,$96,$D8,$96
    .byte $F4,$96,$10,$97,$2C,$97,$48,$97,$64,$97,$80,$97,$9C,$97,$B8,$97
    .byte $D4,$97,$F0,$97,$0C,$98,$28,$98,$44,$98,$60,$98,$7C,$98,$98,$98
    .byte $B4,$98,$D0,$98,$EC,$98,$08,$99,$24,$99,$40,$99,$5C,$99,$78,$99
    .byte $94,$99,$B0,$99,$CC,$99,$E8,$99,$04,$9A,$20,$9A,$3C,$9A,$58,$9A
    .byte $74,$9A,$8C,$9A,$A8,$9A,$C4,$9A,$E0,$9A,$FC,$9A,$24,$9B,$4C,$9B
; data region $24B0A8-$24B0B9 (table): bank 125: object frame record at $90A8 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$FD,$08,$F0,$F0,$01,$00,$F0,$F8,$03,$00,$F0,$00,$05,$00
    .byte $F0,$08,$07,$00,$00,$F0,$09,$00,$00,$F8,$0B,$00,$00,$00,$0D,$00
    .byte $00,$08,$0F,$00
; data region $24B0DC-$24B0ED (table): bank 125: object frame record at $90DC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$FD,$08,$F0,$F0,$11,$00,$F0,$F8,$13,$00,$F0,$00,$15,$00
    .byte $F0,$08,$17,$00,$00,$F0,$19,$00,$00,$F8,$1B,$00,$00,$00,$1D,$00
    .byte $00,$08,$1F,$00
; data region $24B110-$24B121 (table): bank 125: object frame record at $9110 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$FD,$08,$F0,$F0,$21,$00,$F0,$F8,$23,$00,$F0,$00,$25,$00
    .byte $F0,$08,$27,$00,$00,$F0,$29,$00,$00,$F8,$2B,$00,$00,$00,$2D,$00
    .byte $00,$08,$2F,$00
; data region $24B144-$24B155 (table): bank 125: object frame record at $9144 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$FD,$08,$F0,$F0,$31,$00,$F0,$F8,$33,$00,$F0,$00,$35,$00
    .byte $F0,$08,$37,$00,$00,$F0,$39,$00,$00,$F8,$3B,$00,$00,$00,$3D,$00
    .byte $00,$08,$3F,$00
; data region $24B178-$24B189 (table): bank 125: object frame record at $9178 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$11,$10,$0F,$10,$11,$10
    .byte $0F,$10,$FD,$08,$EF,$F0,$01,$04,$EF,$F8,$03,$04,$EF,$00,$05,$04
    .byte $EF,$08,$07,$04,$FF,$F0,$09,$04,$FF,$F8,$0B,$04,$FF,$00,$0D,$04
    .byte $FF,$08,$0F,$04
; data region $24B1AC-$24B1BD (table): bank 125: object frame record at $91AC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$FD,$08,$F0,$F0,$11,$04,$F0,$F8,$13,$04,$F0,$00,$15,$04
    .byte $F0,$08,$17,$04,$00,$F0,$19,$04,$00,$F8,$1B,$04,$00,$00,$1D,$04
    .byte $00,$08,$1F,$04
; data region $24B1E0-$24B1F1 (table): bank 125: object frame record at $91E0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$FD
; data region $24B1F3-$24B1FF (sprite): bank 125: object frame record at $91E0: count byte at +$13 and 8 4-byte sprite entries read by DrawSpriteRecord
    .byte $08,$F0,$F0,$21,$04,$F0,$F8,$23,$04,$F0,$00,$25,$04,$F0,$08,$27
    .byte $04,$00,$F0,$29,$04,$00,$F8,$2B,$04,$00,$00,$2D,$04,$00,$08,$2F
    .byte $04
; data region $24B214-$24B225 (table): bank 125: object frame record at $9214 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$18,$10,$08,$10,$18,$10
    .byte $08,$10,$FD
; data region $24B227-$24B247 (sprite): bank 125: object frame record at $9214: count byte at +$13 and 8 4-byte sprite entries read by DrawSpriteRecord
    .byte $08,$E8,$F0,$31,$04,$E8,$F8,$33,$04,$E8,$00,$35,$04,$E8,$08,$37
    .byte $04,$F8,$F0,$39,$04,$F8,$F8,$3B,$04,$F8,$00,$3D,$04,$F8,$08,$3F
    .byte $04
; data region $24B248-$24B259 (table): bank 125: object frame record at $9248 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$FD,$07,$F0,$F0,$01,$08,$F0,$F8,$03,$08,$F0,$00,$05,$08
    .byte $00,$F0,$07,$08,$00,$F8,$09,$08,$00,$00,$0B,$08,$00,$08,$0D,$08
; data region $24B278-$24B289 (table): bank 125: object frame record at $9278 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$FD,$08,$F0,$F0,$0F,$08,$F0,$F8,$11,$08,$F0,$00,$13,$08
    .byte $F0,$08,$15,$08,$00,$F0,$17,$08,$00,$F8,$19,$08,$00,$00,$1B,$08
    .byte $00,$08,$1D,$08
; data region $24B2AC-$24B2BD (table): bank 125: object frame record at $92AC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$FD,$08,$F0,$F0,$21,$00,$F0,$F8,$23,$00,$F0,$00,$1F,$08
    .byte $F0,$08,$21,$08,$00,$F0,$29,$00,$00,$F8,$2B,$00,$00,$00,$23,$08
    .byte $00,$08,$25,$08
; data region $24B2E0-$24B2F1 (table): bank 125: object frame record at $92E0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$FD,$08,$F0,$F0,$27,$08,$F0,$F8,$29,$08,$F0,$00,$2B,$08
    .byte $F0,$08,$2D,$08,$00,$F0,$2F,$08,$00,$F8,$31,$08,$00,$00,$33,$08
    .byte $00,$08,$35,$08
; data region $24B314-$24B325 (table): bank 125: object frame record at $9314 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$FD,$08,$F0,$F0,$37,$08,$F0,$F8,$39,$08,$F0,$00,$3B,$08
    .byte $F0,$08,$3D,$08,$00,$F0,$3F,$08,$00,$F8,$01,$0C,$00,$00,$03,$0C
    .byte $00,$08,$05,$0C
; data region $24B348-$24B359 (table): bank 125: object frame record at $9348 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$FD,$08,$F0,$F0,$27,$08,$F0,$F8,$07,$0C,$F0,$00,$2B,$08
    .byte $F0,$08,$2D,$08,$00,$F0,$09,$0C,$00,$F8,$0B,$0C,$00,$00,$0D,$0C
    .byte $00,$08,$0F,$0C
; data region $24B37C-$24B38D (table): bank 125: object frame record at $937C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$FD,$08,$F0,$F0,$11,$0C,$F0,$F8,$13,$0C,$F0,$00,$15,$0C
    .byte $F0,$08,$17,$0C,$00,$F0,$19,$0C,$00,$F8,$1B,$0C,$00,$00,$1D,$0C
    .byte $00,$08,$1F,$0C
; data region $24B3B0-$24B3C1 (table): bank 125: object frame record at $93B0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$FD,$08,$F0,$F0,$11,$0C,$F0,$F8,$13,$0C,$F0,$00,$21,$0C
    .byte $F0,$08,$23,$0C,$00,$F0,$25,$0C,$00,$F8,$27,$0C,$00,$00,$29,$0C
    .byte $00,$08,$2B,$0C
; data region $24B3E4-$24B3F5 (table): bank 125: object frame record at $93E4 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$2D,$0C,$F8,$00,$2F,$0C
; data region $24B400-$24B40E (table): bank 125: object frame record at $9400 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$31,$0C,$F8,$00,$33,$0C
; data region $24B41C-$24B42D (table): bank 125: object frame record at $941C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$35,$0C,$F8,$00,$37,$0C
; data region $24B438-$24B449 (table): bank 125: object frame record at $9438 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$39,$0C,$F8,$00,$3B,$0C
; data region $24B454-$24B465 (table): bank 125: object frame record at $9454 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B467-$24B46F (sprite): bank 125: object frame record at $9454: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$3D,$0C,$F8,$00,$3F,$0C
; data region $24B470-$24B481 (table): bank 125: object frame record at $9470 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B483-$24B48B (sprite): bank 125: object frame record at $9470: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$01,$10,$F8,$00,$03,$10
; data region $24B48C-$24B49D (table): bank 125: object frame record at $948C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$05,$10,$F8,$00,$07,$10
; data region $24B4A8-$24B4B9 (table): bank 125: object frame record at $94A8 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B4BB-$24B4C3 (sprite): bank 125: object frame record at $94A8: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$09,$10,$F8,$00,$0B,$10
; data region $24B4C4-$24B4D5 (table): bank 125: object frame record at $94C4 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B4D7-$24B4DF (sprite): bank 125: object frame record at $94C4: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0D,$10,$F8,$00,$0F,$10
; data region $24B4E0-$24B4F1 (table): bank 125: object frame record at $94E0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$11,$10,$F8,$00,$13,$10
; data region $24B4FC-$24B50D (table): bank 125: object frame record at $94FC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$15,$10,$F8,$00,$17,$10
; data region $24B518-$24B529 (table): bank 125: object frame record at $9518 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$19,$10,$F8,$00,$1B,$10
; data region $24B534-$24B545 (table): bank 125: object frame record at $9534 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$1D,$10,$F8,$00,$1F,$10
; data region $24B550-$24B561 (table): bank 125: object frame record at $9550 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B563-$24B56B (sprite): bank 125: object frame record at $9550: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$21,$10,$F8,$00,$23,$10
; data region $24B56C-$24B57D (table): bank 125: object frame record at $956C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B57F-$24B587 (sprite): bank 125: object frame record at $956C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$25,$10,$F8,$00,$27,$10
; data region $24B588-$24B599 (table): bank 125: object frame record at $9588 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B59B-$24B5A3 (sprite): bank 125: object frame record at $9588: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$29,$10,$F8,$00,$2B,$10
; data region $24B5A4-$24B5B5 (table): bank 125: object frame record at $95A4 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B5B7-$24B5BF (sprite): bank 125: object frame record at $95A4: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$2D,$10,$F8,$00,$2F,$10
; data region $24B5C0-$24B5D1 (table): bank 125: object frame record at $95C0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B5D3-$24B5DB (sprite): bank 125: object frame record at $95C0: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$31,$10,$F8,$00,$33,$10
; data region $24B5DC-$24B5ED (table): bank 125: object frame record at $95DC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B5EF-$24B5F7 (sprite): bank 125: object frame record at $95DC: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$35,$10,$F8,$00,$37,$10
; data region $24B5F8-$24B609 (table): bank 125: object frame record at $95F8 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B60B-$24B613 (sprite): bank 125: object frame record at $95F8: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$39,$10,$F8,$00,$3B,$10
; data region $24B614-$24B625 (table): bank 125: object frame record at $9614 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B627-$24B62F (sprite): bank 125: object frame record at $9614: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$3D,$10,$F8,$00,$2B,$10
; data region $24B630-$24B641 (table): bank 125: object frame record at $9630 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B643-$24B64B (sprite): bank 125: object frame record at $9630: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$3F,$10,$F8,$00,$2F,$10
; data region $24B64C-$24B65D (table): bank 125: object frame record at $964C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B65F-$24B667 (sprite): bank 125: object frame record at $964C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$01,$14,$F8,$00,$03,$14
; data region $24B668-$24B679 (table): bank 125: object frame record at $9668 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B67B-$24B683 (sprite): bank 125: object frame record at $9668: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$05,$14,$F8,$00,$07,$14
; data region $24B684-$24B695 (table): bank 125: object frame record at $9684 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B697-$24B69F (sprite): bank 125: object frame record at $9684: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$09,$14,$F8,$00,$0B,$14
; data region $24B6A0-$24B6B1 (table): bank 125: object frame record at $96A0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B6B3-$24B6BB (sprite): bank 125: object frame record at $96A0: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0D,$14,$F8,$00,$0F,$14
; data region $24B6BC-$24B6CD (table): bank 125: object frame record at $96BC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B6CF-$24B6D7 (sprite): bank 125: object frame record at $96BC: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$11,$14,$F8,$00,$13,$14
; data region $24B6D8-$24B6E9 (table): bank 125: object frame record at $96D8 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B6EB-$24B6F3 (sprite): bank 125: object frame record at $96D8: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$15,$14,$F8,$00,$17,$14
; data region $24B6F4-$24B705 (table): bank 125: object frame record at $96F4 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B707-$24B70F (sprite): bank 125: object frame record at $96F4: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$19,$14,$F8,$00,$1B,$14
; data region $24B710-$24B721 (table): bank 125: object frame record at $9710 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B723-$24B72B (sprite): bank 125: object frame record at $9710: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$1D,$14,$F8,$00,$1F,$14
; data region $24B72C-$24B73D (table): bank 125: object frame record at $972C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B73F-$24B747 (sprite): bank 125: object frame record at $972C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$21,$14,$F8,$00,$23,$14
; data region $24B748-$24B759 (table): bank 125: object frame record at $9748 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B75B-$24B763 (sprite): bank 125: object frame record at $9748: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$25,$14,$F8,$00,$27,$14
; data region $24B764-$24B775 (table): bank 125: object frame record at $9764 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B777-$24B77F (sprite): bank 125: object frame record at $9764: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$29,$14,$F8,$00,$2B,$14
; data region $24B780-$24B791 (table): bank 125: object frame record at $9780 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B793-$24B79B (sprite): bank 125: object frame record at $9780: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$2D,$14,$F8,$00,$2F,$14
; data region $24B79C-$24B7AD (table): bank 125: object frame record at $979C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B7AF-$24B7B7 (sprite): bank 125: object frame record at $979C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$31,$14,$F8,$00,$33,$14
; data region $24B7B8-$24B7C9 (table): bank 125: object frame record at $97B8 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B7CB-$24B7D3 (sprite): bank 125: object frame record at $97B8: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$35,$14,$F8,$00,$37,$14
; data region $24B7D4-$24B7E5 (table): bank 125: object frame record at $97D4 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B7E7-$24B7EF (sprite): bank 125: object frame record at $97D4: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$39,$14,$F8,$00,$3B,$14
; data region $24B7F0-$24B801 (table): bank 125: object frame record at $97F0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B803-$24B80B (sprite): bank 125: object frame record at $97F0: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$3D,$14,$F8,$00,$3F,$14
; data region $24B80C-$24B81D (table): bank 125: object frame record at $980C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B81F-$24B827 (sprite): bank 125: object frame record at $980C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$01,$18,$F8,$00,$03,$18
; data region $24B828-$24B839 (table): bank 125: object frame record at $9828 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B83B-$24B843 (sprite): bank 125: object frame record at $9828: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$05,$18,$F8,$00,$05,$58
; data region $24B844-$24B855 (table): bank 125: object frame record at $9844 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B857-$24B85F (sprite): bank 125: object frame record at $9844: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$07,$18,$F8,$00,$07,$58
; data region $24B860-$24B871 (table): bank 125: object frame record at $9860 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B873-$24B87B (sprite): bank 125: object frame record at $9860: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$09,$18,$F8,$00,$0B,$18
; data region $24B87C-$24B88D (table): bank 125: object frame record at $987C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B88F-$24B897 (sprite): bank 125: object frame record at $987C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0D,$18,$F8,$00,$0F,$18
; data region $24B898-$24B8A9 (table): bank 125: object frame record at $9898 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B8AB-$24B8B3 (sprite): bank 125: object frame record at $9898: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$11,$18,$F8,$00,$11,$58
; data region $24B8B4-$24B8C5 (table): bank 125: object frame record at $98B4 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B8C7-$24B8CF (sprite): bank 125: object frame record at $98B4: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$13,$18,$F8,$00,$13,$58
; data region $24B8D0-$24B8E1 (table): bank 125: object frame record at $98D0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B8E3-$24B8EB (sprite): bank 125: object frame record at $98D0: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$15,$18,$F8,$00,$17,$18
; data region $24B8EC-$24B8FD (table): bank 125: object frame record at $98EC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B8FF-$24B907 (sprite): bank 125: object frame record at $98EC: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$19,$18,$F8,$00,$1B,$18
; data region $24B908-$24B919 (table): bank 125: object frame record at $9908 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B91B-$24B923 (sprite): bank 125: object frame record at $9908: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$1D,$18,$F8,$00,$1F,$18
; data region $24B924-$24B935 (table): bank 125: object frame record at $9924 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B937-$24B93F (sprite): bank 125: object frame record at $9924: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$21,$18,$F8,$00,$23,$18
; data region $24B940-$24B951 (table): bank 125: object frame record at $9940 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B953-$24B95B (sprite): bank 125: object frame record at $9940: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$25,$18,$F8,$00,$27,$18
; data region $24B95C-$24B96D (table): bank 125: object frame record at $995C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B96F-$24B977 (sprite): bank 125: object frame record at $995C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$29,$18,$F8,$00,$2B,$18
; data region $24B978-$24B989 (table): bank 125: object frame record at $9978 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24B98B-$24B993 (sprite): bank 125: object frame record at $9978: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$21,$18,$F8,$00,$23,$18
; data region $24B994-$24B9A5 (table): bank 125: object frame record at $9994 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$2D,$18,$F8,$00,$2F,$18
; data region $24B9B0-$24B9C1 (table): bank 125: object frame record at $99B0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$31,$18,$F8,$00,$33,$18
; data region $24B9CC-$24B9DD (table): bank 125: object frame record at $99CC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$35,$18,$F8,$00,$37,$18
; data region $24B9E8-$24B9F9 (table): bank 125: object frame record at $99E8 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$39,$18,$F8,$00,$3B,$18
; data region $24BA04-$24BA0E (table): bank 125: object frame record at $9A04 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$3D,$18,$F8,$00,$3F,$18,$00,$00,$7C,$9B
; data region $24BA24-$24BA31 (table): bank 125: object frame record at $9A20 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$FD,$02
    .byte $F8,$F8,$01,$1C,$F8,$00,$03,$1C
; data region $24BA3C-$24BA4D (table): bank 125: object frame record at $9A3C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$05,$1C,$F8,$00,$07,$1C
; data region $24BA58-$24BA69 (table): bank 125: object frame record at $9A58 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD,$02,$F8,$F8,$09,$1C,$F8,$00,$0B,$1C
; data region $24BA74-$24BA85 (table): bank 125: object frame record at $9A74 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24BA87-$24BA8B (sprite): bank 125: object frame record at $9A74: count byte at +$13 and 1 4-byte sprite entries read by DrawSpriteRecord
    .byte $01,$F8,$F8,$0D,$1C
; data region $24BA8C-$24BA9D (table): bank 125: object frame record at $9A8C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24BA9F-$24BAA7 (sprite): bank 125: object frame record at $9A8C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0F,$1C,$F8,$00,$11,$1C
; data region $24BAA8-$24BAB9 (table): bank 125: object frame record at $9AA8 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24BABB-$24BAC3 (sprite): bank 125: object frame record at $9AA8: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$13,$1C,$F8,$00,$13,$5C
; data region $24BAC4-$24BAD5 (table): bank 125: object frame record at $9AC4 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24BAD7-$24BADF (sprite): bank 125: object frame record at $9AC4: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$15,$1C,$F8,$00,$17,$1C
; data region $24BAE0-$24BAF1 (table): bank 125: object frame record at $9AE0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$FD
; data region $24BAF3-$24BAFB (sprite): bank 125: object frame record at $9AE0: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$19,$1C,$F8,$00,$19,$5C
; data region $24BAFC-$24BB0D (table): bank 125: object frame record at $9AFC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14
    .byte $08,$14,$FD,$05,$F8,$EC,$1B,$1C,$F8,$F4,$1D,$1C,$F8,$FC,$1F,$1C
    .byte $F8,$04,$21,$1C,$F8,$0C,$23,$1C
; data region $24BB24-$24BB35 (table): bank 125: object frame record at $9B24 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14
    .byte $08,$14,$FD,$05,$F8,$EC,$25,$1C,$F8,$F4,$27,$1C,$F8,$FC,$29,$1C
    .byte $F8,$04,$2B,$1C,$F8,$0C,$23,$1C
; data region $24BB4C-$24BB5D (table): bank 125: object frame record at $9B4C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$7C,$9B,$00,$00,$00,$00,$00,$00,$08,$1C,$08,$1C,$08,$1C
    .byte $08,$1C,$FD
; data region $24BB5F-$24BB7B (sprite): bank 125: object frame record at $9B4C: count byte at +$13 and 7 4-byte sprite entries read by DrawSpriteRecord
    .incbin "baserom.bin", $24BB5F, $04A1   ; 5% read by CPU
