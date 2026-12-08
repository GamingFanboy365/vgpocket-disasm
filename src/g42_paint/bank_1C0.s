; Paint -- bank $1C0, file $380000-$381FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1181, graphics 64, untouched 6947
.segment "BANK_1C0"

    .byte $00,$87,$80,$AB,$80,$CF,$80,$F3,$80,$17,$81,$3B,$81,$5F,$81,$83
    .byte $81,$E7,$81,$0B,$82,$2F,$82,$53,$82,$77,$82,$9B,$82,$BF,$82,$E3
    .byte $82,$47,$83,$6B,$83,$8F,$83,$B3,$83,$D7,$83,$FB,$83,$1F,$84,$43
    .byte $84,$A7,$84,$C3,$84,$DF,$84
; data region $380037-$380086 (table): bank 1C0: sprite record pointer table read by DrawSpriteByIndex ($8001 + index * 2) with this bank at $8000, 67 words up to the first record at $8087 (some entries read in recorded play)
    .byte $FB,$84,$17,$85,$53,$85,$77,$85,$9B,$85,$B7,$85,$D3,$85,$EF,$85
    .byte $0B,$86,$27,$86,$43,$86,$5F,$86,$7B,$86,$97,$86,$F3,$86,$17,$87
    .byte $3B,$87,$57,$87,$73,$87,$8F,$87,$AB,$87,$C7,$87,$E3,$87,$FF,$87
    .byte $1B,$88,$37,$88,$63,$88,$97,$88,$CB,$88,$FF,$88,$23,$89,$3F,$89
    .byte $5B,$89,$77,$89,$93,$89,$AF,$89,$CB,$89,$E7,$89,$03,$8A,$1F,$8A
    .byte $00,$00,$00,$00,$00,$00,$C7,$81,$00,$00,$03,$05,$03,$05,$08,$08
    .byte $08,$08,$0B,$04,$F8,$F8,$00,$02,$F8,$00,$01,$02,$00,$F8,$02,$02
    .byte $00,$00,$03,$02
; data region $3800AB-$3800BC (table): bank 1C0: sprite record at $80AB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00,$00,$00,$C7,$81,$00,$00,$03,$05,$03,$05,$08,$08
    .byte $08,$08,$0B,$04,$F8,$F8,$01,$42,$F8,$00,$00,$42,$00,$F8,$04,$02
    .byte $00,$00,$05,$02,$00,$00,$00,$00,$00,$00,$C7,$81,$00,$00,$03,$05
    .byte $03,$05,$08,$08,$08,$08,$0B,$04,$F8,$F8,$06,$02,$F8,$00,$05,$82
    .byte $00,$F8,$01,$C2,$00,$00,$00,$C2
; data region $3800F3-$3800FF (table): bank 1C0: sprite record at $80F3 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00,$00,$00,$C7,$81,$00,$00,$03,$05,$03,$05,$08,$08
    .byte $08,$08,$0B,$04,$F8,$F8,$05,$C2,$F8,$00,$06,$42,$00,$F8,$00,$82
    .byte $00,$00,$01,$82
; data region $380117-$380128 (table): bank 1C0: sprite record at $8117 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00,$00,$00,$C7,$81,$00,$00,$03,$05,$03,$05,$08,$08
    .byte $08,$08,$0B,$04,$F8,$F8,$07,$02,$F8,$00,$08,$02,$00,$F8,$09,$02
    .byte $00,$00,$0A,$02
; data region $38013B-$38014C (table): bank 1C0: sprite record at $813B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00,$00,$00,$C7,$81,$00,$00,$03,$05,$03,$05,$08,$08
    .byte $08,$08,$0B,$04,$F8,$F8,$09,$82,$F8,$00,$0A,$82,$00,$F8,$07,$82
    .byte $00,$00,$08,$82
; data region $38015F-$380170 (table): bank 1C0: sprite record at $815F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00,$00,$00,$C7,$81,$00,$00,$03,$05,$03,$05,$08,$08
    .byte $08,$08,$0B,$04,$F8,$F8,$0A,$C2,$F8,$00,$09,$C2,$00,$F8,$08,$C2
    .byte $00,$00,$07,$C2
; data region $380183-$380194 (table): bank 1C0: sprite record at $8183 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00,$00,$00,$C7,$81,$00,$00,$03,$05,$03,$05,$08,$08
    .byte $08,$08,$0B,$04,$F8,$F8,$08,$42,$F8,$00,$07,$42,$00,$F8,$0A,$42
    .byte $00,$00,$09,$42,$3B,$07,$20,$27,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$01,$20,$21,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$15,$0E,$35,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$37,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$40,$00,$00,$00,$17,$83,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$04,$F8,$F8,$00,$01,$F8,$00,$01,$01
    .byte $00,$F8,$02,$01,$00,$00,$03,$01
; data region $38020B-$38021C (table): bank 1C0: sprite record at $820B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$00,$00,$00,$17,$83,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$04,$F8,$F8,$01,$41,$F8,$00,$00,$41,$00,$F8,$03,$41
    .byte $00,$00,$02,$41
; data region $38022F-$380240 (table): bank 1C0: sprite record at $822F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$00,$00,$00,$17,$83,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$04,$F8,$F8,$03,$C1,$F8,$00,$02,$C1,$00,$F8,$01,$C1
    .byte $00,$00,$00,$C1
; data region $380253-$380264 (table): bank 1C0: sprite record at $8253 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$00,$00,$00,$17,$83,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$04,$F8,$F8,$02,$81,$F8,$00,$03,$81,$00,$F8,$00,$81
    .byte $00,$00,$01,$81,$40,$00,$00,$00,$17,$83,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$04,$F8,$F8,$04,$01,$F8,$00,$05,$01
    .byte $00,$F8,$06,$01,$00,$00,$07,$01
; data region $38029B-$3802AC (table): bank 1C0: sprite record at $829B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$00,$00,$00,$17,$83,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$04,$F8,$F8,$06,$81,$F8,$00,$07,$81,$00,$F8,$04,$81
    .byte $00,$00,$05,$81,$40,$00,$00,$00,$17,$83,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$04,$F8,$F8,$07,$C1,$F8,$00,$06,$C1
    .byte $00,$F8,$05,$C1,$00,$00,$04,$C1
; data region $3802E3-$3802F4 (table): bank 1C0: sprite record at $82E3 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$00,$00,$00,$17,$83,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$04,$F8,$F8,$05,$41,$F8,$00,$04,$41,$00,$F8,$07,$41
    .byte $00,$00,$06,$41,$3B,$07,$20,$27,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$01,$20,$21,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$15,$0E,$35,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$37,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$80,$00,$67,$84,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$04,$F8,$F8,$00,$00,$F8,$00,$01,$00
    .byte $00,$F8,$02,$00,$00,$00,$03,$00
; data region $38036B-$38037C (table): bank 1C0: sprite record at $836B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $80,$00,$67,$84,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$04,$F8,$F8,$01,$40,$F8,$00,$00,$40,$00,$F8,$03,$40
    .byte $00,$00,$02,$40
; data region $38038F-$3803A0 (table): bank 1C0: sprite record at $838F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $80,$00,$67,$84,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$04,$F8,$F8,$03,$C0,$F8,$00,$02,$C0,$00,$F8,$01,$C0
    .byte $00,$00,$00,$C0
; data region $3803B3-$3803C4 (table): bank 1C0: sprite record at $83B3 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $80,$00,$67,$84,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$04,$F8,$F8,$02,$80,$F8,$00,$03,$80,$00,$F8,$00,$80
    .byte $00,$00,$01,$80,$80,$00,$67,$84,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$04,$F8,$F8,$04,$00,$F8,$00,$05,$00
    .byte $00,$F8,$06,$00,$00,$00,$07,$00
; data region $3803FB-$38040C (table): bank 1C0: sprite record at $83FB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $80,$00,$67,$84,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$04,$F8,$F8,$06,$80,$F8,$00,$07,$80,$00,$F8,$04,$80
    .byte $00,$00,$05,$80,$80,$00,$67,$84,$00,$00,$00,$00,$00,$00,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$04,$F8,$F8,$07,$C0,$F8,$00,$06,$C0
    .byte $00,$F8,$05,$C0,$00,$00,$04,$C0
; data region $380443-$380454 (table): bank 1C0: sprite record at $8443 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $80,$00,$67,$84,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$04,$F8,$F8,$05,$40,$F8,$00,$04,$40,$00,$F8,$07,$40
    .byte $00,$00,$06,$40,$3B,$07,$20,$27,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$01,$20,$21,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$15,$0E,$35,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$37,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$C0,$00,$00,$00,$00,$00,$00,$00,$E3,$86,$00,$08
    .byte $08,$08,$00,$08,$08,$08,$23,$02,$00,$F8,$00,$03,$00,$00,$00,$03
    .byte $C0,$00,$00,$00,$00,$00,$00,$00,$E3,$86,$04,$08,$04,$08,$04,$08
    .byte $04,$08,$23,$02,$FC,$F8,$00,$C3,$FC,$00,$00,$C3,$C0,$00,$00,$00
    .byte $00,$00,$00,$00,$E3,$86,$08,$00,$08,$08,$08,$00,$08,$08,$23,$02
    .byte $F8,$00,$01,$03,$00,$00,$01,$03
; data region $3804FB-$38050C (table): bank 1C0: sprite record at $84FB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $C0,$00,$00,$00,$00,$00,$00,$00,$E3,$86,$08,$00,$08,$03,$08,$00
    .byte $08,$08,$23
; data region $38050E-$380516 (sprite): bank 1C0: sprite record at $84FB (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$F8,$00,$01,$C3,$00,$00,$01,$C3,$C0,$00,$B3,$86,$00,$00,$00
    .byte $00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$23,$0A,$F8,$EC,$02
    .byte $00,$F8,$F4,$03,$00,$F8,$FC,$04,$00,$F8,$04,$05,$00,$F8,$0C,$06
    .byte $00,$00,$EC,$07,$00,$00,$F4,$08,$00,$00,$FC,$09,$00,$00,$04,$0A
    .byte $00,$00,$0C,$0B,$00,$C0,$00,$B3,$86,$C3,$86,$00,$00,$00,$00,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$23,$04,$F8,$F8,$0C,$01,$F8,$00,$0D
    .byte $01,$00,$F8,$0E,$00,$00,$00,$0E,$40
; data region $380577-$380588 (table): bank 1C0: sprite record at $8577 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $C0,$00,$B3,$86,$C3,$86,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$23,$04,$F8,$F8,$0D,$41,$F8,$00,$0C,$41,$00,$F8,$0E,$00
    .byte $00,$00,$0E,$40
; data region $38059B-$3805AC (table): bank 1C0: sprite record at $859B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $C0,$00,$B3,$86,$00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$23
; data region $3805AE-$3805B6 (sprite): bank 1C0: sprite record at $859B (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$0F,$00,$06,$FA,$10,$00,$C0,$00,$B3,$86,$00,$00,$00
    .byte $00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$23,$02,$FE,$FA,$11
    .byte $00,$06,$FA,$12,$00,$C0,$00,$B3,$86,$00,$00,$00,$00,$00,$00,$02
    .byte $06,$0E,$02,$02,$06,$0E,$02,$23,$02,$FE,$FA,$13,$00,$06,$FA,$14
    .byte $00,$C0,$00,$B3,$86,$00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02
    .byte $06,$0E,$02,$23,$02,$FE,$FA,$15,$00,$06,$FA,$16,$00,$C0,$00,$B3
    .byte $86,$00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$23
    .byte $02,$FE,$FA,$17,$00,$06,$FA,$18,$00,$C0,$00,$B3,$86,$00,$00,$00
    .byte $00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$23,$02,$FE,$FA,$19
    .byte $00,$06,$FA,$1A,$00,$C0,$00,$B3,$86,$00,$00,$00,$00,$00,$00,$02
    .byte $06,$0E,$02,$02,$06,$0E,$02,$23,$02,$FE,$FA,$1B,$00,$06,$FA,$1C
    .byte $00,$C0,$00,$B3,$86,$00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02
    .byte $06,$0E,$02,$23,$02,$FE,$FA,$1D,$00,$06,$FA,$1E,$00,$C0,$00,$B3
    .byte $86,$00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$23
    .byte $02,$FE,$FA,$1F,$00,$06,$FA,$20,$00,$C0,$00,$B3,$86,$00,$00,$00
    .byte $00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$23,$02,$FE,$FA,$21
    .byte $00,$06,$FA,$22,$00,$3B,$07,$20,$27,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$3B,$01,$20,$21,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$3B,$15,$0E,$35,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B,$3B,$37,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$3B,$3B,$3B,$3B
; data region $3806F3-$380704 (table): bank 1C0: sprite record at $86F3 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01,$53,$88,$57,$88,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$17
; data region $380706-$380716 (sprite): bank 1C0: sprite record at $86F3 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$00,$01,$F8,$00,$01,$01,$00,$F8,$02,$00,$00,$00,$02
    .byte $40
; data region $380717-$380728 (table): bank 1C0: sprite record at $8717 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01,$53,$88,$57,$88,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$17
; data region $38072A-$38073A (sprite): bank 1C0: sprite record at $8717 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$01,$41,$F8,$00,$00,$41,$00,$F8,$02,$00,$00,$00,$02
    .byte $40
; data region $38073B-$38074C (table): bank 1C0: sprite record at $873B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01,$53,$88,$00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$17
; data region $38074E-$380756 (sprite): bank 1C0: sprite record at $873B (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$03,$00,$06,$FA,$04,$00
; data region $380757-$380768 (table): bank 1C0: sprite record at $8757 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01,$53,$88,$00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$17
; data region $38076A-$380772 (sprite): bank 1C0: sprite record at $8757 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$05,$00,$06,$FA,$06,$00
; data region $380773-$380784 (table): bank 1C0: sprite record at $8773 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01,$53,$88,$00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$17
; data region $380786-$38078E (sprite): bank 1C0: sprite record at $8773 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$07,$00,$06,$FA,$08,$00
; data region $38078F-$3807A0 (table): bank 1C0: sprite record at $878F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01,$53,$88,$00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$17
; data region $3807A2-$3807AA (sprite): bank 1C0: sprite record at $878F (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$09,$00,$06,$FA,$0A,$00
; data region $3807AB-$3807BC (table): bank 1C0: sprite record at $87AB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01,$53,$88,$00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$17
; data region $3807BE-$3807BF (sprite): bank 1C0: sprite record at $87AB (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$0B,$00,$06,$FA,$0C,$00,$00,$01,$53,$88,$00,$00,$00
    .byte $00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$17,$02,$FE,$FA,$0D
    .byte $00,$06,$FA,$0E,$00,$00,$01,$53,$88,$00,$00,$00,$00,$00,$00,$02
    .byte $06,$0E,$02,$02,$06,$0E,$02,$17,$02,$FE,$FA,$0F,$00,$06,$FA,$10
    .byte $00,$00
; data region $380800-$380810 (table): bank 1C0: sprite record at $87FF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $01,$53,$88,$00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E
    .byte $02,$17
; data region $380812-$38081A (sprite): bank 1C0: sprite record at $87FF (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$11,$00,$06,$FA,$12,$00
; data region $38081B-$38082C (table): bank 1C0: sprite record at $881B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01,$53,$88,$00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$17
; data region $38082E-$380836 (sprite): bank 1C0: sprite record at $881B (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$13,$00,$06,$FA,$14,$00
; data region $380837-$380848 (table): bank 1C0: sprite record at $8837 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01,$53,$88,$00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$17
; data region $38084A-$380852 (sprite): bank 1C0: sprite record at $8837 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$15,$00,$06,$FA,$16,$00,$3B
; data region $380854-$380862 (palette): bank 1C0: palette data copied to the palette buffer by SetObjectPalettes (15 bytes from pointer+1), pointer(s) $8853, $8857 in the headers of record(s) $86F3, $8717, $873B, $8757, $8773, $878F ...
    .byte $07,$20,$27,$3B,$01,$20,$21,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
; data region $380863-$380874 (table): bank 1C0: sprite record at $8863 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00,$3F,$8A,$43,$8A,$00,$00,$02,$06,$0E,$1A,$02,$06
    .byte $0E,$1A,$1E
; data region $380876-$380896 (sprite): bank 1C0: sprite record at $8863 (pointer table at $8001): count byte at +$13 and 8 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $08,$FE,$FA,$00,$02,$FE,$02,$01,$02,$FE,$0A,$02,$01,$FE,$12,$02
    .byte $41,$06,$FA,$03,$02,$06,$02,$04,$02,$06,$0A,$05,$01,$06,$12,$06
    .byte $01
; data region $380897-$3808A8 (table): bank 1C0: sprite record at $8897 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00,$3F,$8A,$43,$8A,$00,$00,$02,$06,$0E,$1A,$02,$06
    .byte $0E,$1A,$1E
; data region $3808AA-$3808CA (sprite): bank 1C0: sprite record at $8897 (pointer table at $8001): count byte at +$13 and 8 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $08,$FE,$FA,$00,$02,$FE,$02,$07,$02,$FE,$0A,$02,$01,$FE,$12,$02
    .byte $41,$06,$FA,$08,$02,$06,$02,$09,$02,$06,$0A,$05,$01,$06,$12,$06
    .byte $01
; data region $3808CB-$3808DC (table): bank 1C0: sprite record at $88CB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00,$3F,$8A,$00,$00,$00,$00,$02,$06,$0E,$1A,$02,$06
    .byte $0E,$1A,$1E
; data region $3808DE-$3808FE (sprite): bank 1C0: sprite record at $88CB (pointer table at $8001): count byte at +$13 and 8 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $08,$FE,$FA,$0A,$01,$FE,$02,$0A,$01,$FE,$0A,$0A,$01,$FE,$12,$0A
    .byte $01,$06,$FA,$0B,$01,$06,$02,$0B,$01,$06,$0A,$0B,$01,$06,$12,$0B
    .byte $01
; data region $3808FF-$380910 (table): bank 1C0: sprite record at $88FF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$3B,$8A,$3F,$8A,$00,$00,$00,$00,$02,$06,$0E,$1A,$02,$06
    .byte $0E,$1A,$1E
; data region $380912-$380922 (sprite): bank 1C0: sprite record at $88FF (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$FE,$FA,$0A,$01,$FE,$12,$0A,$01,$06,$FA,$0B,$01,$06,$12,$0B
    .byte $01
; data region $380923-$380934 (table): bank 1C0: sprite record at $8923 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00,$3F,$8A,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$1E
; data region $380936-$38093E (sprite): bank 1C0: sprite record at $8923 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$0A,$01,$06,$FA,$0B,$01
; data region $38093F-$380950 (table): bank 1C0: sprite record at $893F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00,$3F,$8A,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$1E
; data region $380952-$38095A (sprite): bank 1C0: sprite record at $893F (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$0C,$01,$06,$FA,$0D,$01
; data region $38095B-$38096C (table): bank 1C0: sprite record at $895B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00,$3F,$8A,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$1E
; data region $38096E-$380976 (sprite): bank 1C0: sprite record at $895B (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$0E,$01,$06,$FA,$0F,$01
; data region $380977-$380988 (table): bank 1C0: sprite record at $8977 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00,$3F,$8A,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$1E
; data region $38098A-$380992 (sprite): bank 1C0: sprite record at $8977 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$10,$01,$06,$FA,$11,$01
; data region $380993-$3809A4 (table): bank 1C0: sprite record at $8993 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00,$3F,$8A,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$1E
; data region $3809A6-$3809AE (sprite): bank 1C0: sprite record at $8993 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$12,$01,$06,$FA,$13,$01
; data region $3809AF-$3809C0 (table): bank 1C0: sprite record at $89AF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00,$3F,$8A,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$1E
; data region $3809C2-$3809CA (sprite): bank 1C0: sprite record at $89AF (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$14,$01,$06,$FA,$15,$01
; data region $3809CB-$3809DC (table): bank 1C0: sprite record at $89CB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00,$3F,$8A,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$1E
; data region $3809DE-$3809E6 (sprite): bank 1C0: sprite record at $89CB (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$16,$01,$06,$FA,$17,$01
; data region $3809E7-$3809F8 (table): bank 1C0: sprite record at $89E7 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00,$3F,$8A,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$1E
; data region $3809FA-$380A02 (sprite): bank 1C0: sprite record at $89E7 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$18,$01,$06,$FA,$19,$01
; data region $380A03-$380A14 (table): bank 1C0: sprite record at $8A03 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00,$3F,$8A,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$1E
; data region $380A16-$380A1E (sprite): bank 1C0: sprite record at $8A03 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$1A,$01,$06,$FA,$1B,$01
; data region $380A1F-$380A30 (table): bank 1C0: sprite record at $8A1F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00,$3F,$8A,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06
    .byte $0E,$02,$1E
; data region $380A32-$380A3A (sprite): bank 1C0: sprite record at $8A1F (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$1C,$01,$06,$FA,$1D,$01,$23
; data region $380A3C-$380A46 (palette): bank 1C0: palette data copied to the palette buffer by SetObjectPalettes (15 bytes from pointer+1), pointer(s) $8A3B, $8A3F, $8A43 in the headers of record(s) $8863, $8897, $88CB, $88FF, $8923, $893F ...
    .incbin "baserom.bin", $380A3C, $15C4   ; never accessed in recorded play
