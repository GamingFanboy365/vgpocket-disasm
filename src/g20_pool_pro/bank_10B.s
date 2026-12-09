; Pool Pro -- bank $10B, file $216000-$217FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1757, graphics 0, untouched 6435
.segment "BANK_10B"

    .byte $0B,$B1,$81,$DD,$81,$09,$82,$31,$82,$59,$82,$7D,$82,$A1,$82,$C1
    .byte $82,$E1,$82,$FD,$82,$19,$83,$31,$83,$49,$83,$61,$83,$79,$83,$91
    .byte $83,$A9,$83,$C1,$83,$D9,$83,$F1,$83,$09,$84,$21,$84,$39,$84,$51
    .byte $84,$69,$84,$81,$84,$99,$84,$B1,$84,$C9,$84,$E1,$84,$F9,$84,$11
    .byte $85,$29,$85,$41,$85,$59,$85,$71,$85,$89,$85,$A1,$85,$B9,$85,$D1
    .byte $85,$E9,$85,$01,$86,$19,$86,$31,$86,$49,$86,$61,$86,$79,$86,$91
    .byte $86,$A9,$86,$C1,$86,$D9,$86,$F1,$86,$09,$87,$21,$87,$39,$87,$51
    .byte $87,$69,$87,$81,$87,$99,$87,$B1,$87,$C9,$87,$E1,$87,$F9,$87,$11
    .byte $88,$29,$88,$41,$88,$59,$88,$71,$88,$89,$88,$A1,$88,$B9,$88,$D1
    .byte $88,$E9,$88,$01,$89,$19,$89,$31,$89,$49,$89,$61,$89,$79,$89,$91
    .byte $89,$A9,$89,$C1,$89,$D9,$89,$F1,$89,$09,$8A,$21,$8A,$39,$8A,$51
    .byte $8A,$69,$8A,$81,$8A,$99,$8A,$B1,$8A,$C9,$8A,$E1,$8A,$F9,$8A,$11
    .byte $8B,$29,$8B,$41,$8B,$59,$8B,$71,$8B,$89,$8B,$A1,$8B,$B9,$8B,$D1
    .byte $8B,$E9,$8B,$01,$8C,$19,$8C,$31,$8C,$49,$8C,$61,$8C,$79,$8C,$91
    .byte $8C,$A9,$8C,$C1,$8C,$D9,$8C,$F1,$8C,$09,$8D,$21,$8D,$39,$8D,$51
    .byte $8D,$69,$8D,$81,$8D,$99,$8D,$B1,$8D,$C9,$8D,$E1,$8D,$F9,$8D,$11
    .byte $8E,$29,$8E,$41,$8E,$59,$8E,$71,$8E,$89,$8E,$A1,$8E,$B9,$8E,$D1
    .byte $8E,$E9,$8E,$01,$8F,$19,$8F,$31,$8F,$49,$8F,$61,$8F,$79,$8F,$91
    .byte $8F,$A9,$8F,$C1,$8F,$D9,$8F,$F1,$8F,$09,$90,$21,$90,$39,$90,$51
    .byte $90,$69,$90,$81,$90,$99,$90,$B1,$90,$C9,$90,$E1,$90,$F9,$90,$11
    .byte $91,$29,$91,$41,$91,$59,$91,$71,$91,$89,$91,$A1,$91,$B9,$91,$D1
    .byte $91,$E9,$91,$01,$92,$19,$92,$31,$92,$49,$92,$61,$92,$79,$92,$91
    .byte $92,$A9,$92,$C1,$92,$D9,$92,$F1,$92,$09,$93,$21,$93,$39,$93,$51
    .byte $93,$69,$93,$81,$93,$99,$93,$B1,$93,$C9,$93,$E1,$93,$F9,$93,$11
    .byte $94,$29,$94,$41,$94,$59,$94,$71,$94,$89,$94,$A1,$94
; data region $21618D-$2161B0 (table): sprite frame pointer table at $8001 of this bank, 216 words up to the first frame record, read by DrawSpriteRecord $FBCF callers with the frame number
    .byte $B9,$94,$D1,$94,$E9,$94,$01,$95,$59,$95,$7D,$95,$A1,$95,$C5,$95
    .byte $E9,$95,$05,$96,$21,$96,$3D,$96,$59,$96,$75,$96,$91,$96,$AD,$96
    .byte $C9,$96,$E5,$96
; data region $2161B1-$2161C2 (table): bank 10B: sprite record at $81B1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18
    .byte $04,$18,$72,$06,$FC,$E8,$00,$00,$FC,$F0,$00,$00,$FC,$F8,$00,$00
    .byte $FC,$00,$00,$00,$FC,$08,$00,$00,$FC,$10,$00,$00
; data region $2161DD-$2161EE (table): bank 10B: sprite record at $81DD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18
    .byte $04,$18,$72,$06,$FC,$E8,$01,$00,$FC,$F0,$00,$00,$FC,$F8,$00,$00
    .byte $FC,$00,$00,$00,$FC,$08,$00,$00,$FC,$10,$00,$00
; data region $216209-$21620F (table): bank 10B: sprite record at $8209 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18
; data region $216219-$21621A (table): bank 10B: sprite record at $8209 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $04,$18,$72,$05,$FC,$F0,$00,$00,$FC,$F8,$00,$00,$FC,$00,$00,$00
    .byte $FC,$08,$00,$00,$FC,$10,$00,$00
; data region $216231-$216242 (table): bank 10B: sprite record at $8231 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18
    .byte $04,$18,$72,$05,$FC,$F0,$01,$00,$FC,$F8,$00,$00,$FC,$00,$00,$00
    .byte $FC,$08,$00,$00,$FC,$10,$00,$00
; data region $216259-$21626A (table): bank 10B: sprite record at $8259 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18
    .byte $04,$18,$72,$04,$FC,$F8,$00,$00,$FC,$00,$00,$00,$FC,$08,$00,$00
    .byte $FC,$10,$00,$00
; data region $21627D-$21628E (table): bank 10B: sprite record at $827D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18
    .byte $04,$18,$72,$04,$FC,$F8,$01,$00,$FC,$00,$00,$00,$FC,$08,$00,$00
    .byte $FC,$10,$00,$00
; data region $2162A1-$2162B2 (table): bank 10B: sprite record at $82A1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18
    .byte $04,$18,$72,$03,$FC,$00,$00,$00,$FC,$08,$00,$00,$FC,$10,$00,$00
; data region $2162C1-$2162D2 (table): bank 10B: sprite record at $82C1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18
    .byte $04,$18,$72,$03,$FC,$00,$01,$00,$FC,$08,$00,$00,$FC,$10,$00,$00
; data region $2162E1-$2162F2 (table): bank 10B: sprite record at $82E1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18
    .byte $04,$18,$72,$02,$FC,$08,$00,$00,$FC,$10,$00,$00
; data region $2162FD-$216303 (table): bank 10B: sprite record at $82FD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$18
; data region $216309-$21630E (table): bank 10B: sprite record at $82FD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $04,$18,$04,$18,$04,$18,$72,$02,$FC,$08,$01,$00,$FC,$10,$00,$00
; data region $216319-$21632A (table): bank 10B: sprite record at $8319 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18
    .byte $04,$18,$72,$01,$FC,$10,$00,$00
; data region $216331-$216342 (table): bank 10B: sprite record at $8331 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$18,$04,$18,$04,$18
    .byte $04,$18,$72,$01,$FC,$10,$01,$00
; data region $216349-$21635A (table): bank 10B: sprite record at $8349 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$02,$00
; data region $216361-$216372 (table): bank 10B: sprite record at $8361 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$03,$00
; data region $216379-$21638A (table): bank 10B: sprite record at $8379 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$04,$00
; data region $216391-$2163A2 (table): bank 10B: sprite record at $8391 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$05,$00
; data region $2163A9-$2163BA (table): bank 10B: sprite record at $83A9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$06,$00
; data region $2163C1-$2163D2 (table): bank 10B: sprite record at $83C1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$07,$00
; data region $2163D9-$2163EA (table): bank 10B: sprite record at $83D9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$08,$00
; data region $2163F1-$216402 (table): bank 10B: sprite record at $83F1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$09,$00
; data region $216409-$21640B (table): bank 10B: sprite record at $8409 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $216411-$21641A (table): bank 10B: sprite record at $8409 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$09,$00
; data region $216421-$216432 (table): bank 10B: sprite record at $8421 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$09,$00
; data region $216439-$21644A (table): bank 10B: sprite record at $8439 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$08,$40
; data region $216451-$216462 (table): bank 10B: sprite record at $8451 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$07,$40
; data region $216469-$21647A (table): bank 10B: sprite record at $8469 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$06,$00
; data region $216481-$216492 (table): bank 10B: sprite record at $8481 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$0A,$00
; data region $216499-$2164AA (table): bank 10B: sprite record at $8499 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$0B,$00
; data region $2164B1-$2164C2 (table): bank 10B: sprite record at $84B1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$09,$00
; data region $2164C9-$2164DA (table): bank 10B: sprite record at $84C9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$09,$00
; data region $2164E1-$2164F2 (table): bank 10B: sprite record at $84E1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$09,$00
; data region $2164F9-$2164FF (table): bank 10B: sprite record at $84F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $216501-$21650A (table): bank 10B: sprite record at $84F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$0B,$80
; data region $216511-$216522 (table): bank 10B: sprite record at $8511 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$0A,$80
; data region $216529-$21653A (table): bank 10B: sprite record at $8529 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$06,$00
; data region $216541-$216552 (table): bank 10B: sprite record at $8541 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$06,$C0
; data region $216559-$21656A (table): bank 10B: sprite record at $8559 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$0C,$00
; data region $216571-$216582 (table): bank 10B: sprite record at $8571 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$09,$00
; data region $216589-$21659A (table): bank 10B: sprite record at $8589 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$09,$00
; data region $2165A1-$2165B2 (table): bank 10B: sprite record at $85A1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$09,$00
; data region $2165B9-$2165CA (table): bank 10B: sprite record at $85B9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$0C,$C0
; data region $2165D1-$2165E2 (table): bank 10B: sprite record at $85D1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$0D,$00
; data region $2165E9-$2165FA (table): bank 10B: sprite record at $85E9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$06,$00
; data region $216601-$216603 (table): bank 10B: sprite record at $8601 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $216609-$216612 (table): bank 10B: sprite record at $8601 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$07,$80
; data region $216619-$21662A (table): bank 10B: sprite record at $8619 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$0E,$00
; data region $216631-$216642 (table): bank 10B: sprite record at $8631 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$09,$00
; data region $216649-$21665A (table): bank 10B: sprite record at $8649 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$09,$00
; data region $216661-$216672 (table): bank 10B: sprite record at $8661 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$09,$00
; data region $216679-$21668A (table): bank 10B: sprite record at $8679 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$0F,$00
; data region $216691-$2166A2 (table): bank 10B: sprite record at $8691 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$0A,$40
; data region $2166A9-$2166BA (table): bank 10B: sprite record at $86A9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$10,$00
; data region $2166C1-$2166D2 (table): bank 10B: sprite record at $86C1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$11,$00
; data region $2166D9-$2166EA (table): bank 10B: sprite record at $86D9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$12,$00
; data region $2166F1-$216702 (table): bank 10B: sprite record at $86F1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$13,$00
; data region $216709-$21671A (table): bank 10B: sprite record at $8709 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$14,$00
; data region $216721-$216732 (table): bank 10B: sprite record at $8721 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$15,$00
; data region $216739-$21674A (table): bank 10B: sprite record at $8739 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$16,$00
; data region $216751-$216762 (table): bank 10B: sprite record at $8751 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$17,$00
; data region $216769-$21677A (table): bank 10B: sprite record at $8769 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$18,$00
; data region $216781-$216792 (table): bank 10B: sprite record at $8781 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72
; data region $216794-$216798 (sprite): frame 57 (pointer $8781): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$19,$00
; data region $216799-$2167AA (table): bank 10B: sprite record at $8799 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72
; data region $2167AC-$2167B0 (sprite): frame 58 (pointer $8799): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$1A,$00
; data region $2167B1-$2167C2 (table): bank 10B: sprite record at $87B1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72
; data region $2167C4-$2167C8 (sprite): frame 59 (pointer $87B1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$1B,$00
; data region $2167C9-$2167DA (table): bank 10B: sprite record at $87C9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72
; data region $2167DC-$2167E0 (sprite): frame 60 (pointer $87C9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$1C,$00
; data region $2167E1-$2167F2 (table): bank 10B: sprite record at $87E1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72
; data region $2167F4-$2167F8 (sprite): frame 61 (pointer $87E1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$1D,$00
; data region $2167F9-$2167FF (table): bank 10B: sprite record at $87F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $216801-$21680A (table): bank 10B: sprite record at $87F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72
; data region $21680C-$216810 (sprite): frame 62 (pointer $87F9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$1E,$00
; data region $216811-$216822 (table): bank 10B: sprite record at $8811 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$1F,$00
; data region $216829-$21683A (table): bank 10B: sprite record at $8829 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$20,$00
; data region $216841-$216852 (table): bank 10B: sprite record at $8841 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$21,$00
; data region $216859-$21686A (table): bank 10B: sprite record at $8859 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$22,$00
; data region $216871-$216882 (table): bank 10B: sprite record at $8871 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$23,$00
; data region $216889-$21689A (table): bank 10B: sprite record at $8889 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$23,$00
; data region $2168A1-$2168B2 (table): bank 10B: sprite record at $88A1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$23,$00
; data region $2168B9-$2168CA (table): bank 10B: sprite record at $88B9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$24,$00
; data region $2168D1-$2168E2 (table): bank 10B: sprite record at $88D1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$25,$00
; data region $2168E9-$2168FA (table): bank 10B: sprite record at $88E9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$20,$00
; data region $216901-$216903 (table): bank 10B: sprite record at $8901 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $216909-$216912 (table): bank 10B: sprite record at $8901 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$26,$00
; data region $216919-$21692A (table): bank 10B: sprite record at $8919 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$27,$00
; data region $216931-$216942 (table): bank 10B: sprite record at $8931 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$23,$00
; data region $216949-$21695A (table): bank 10B: sprite record at $8949 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$23,$00
; data region $216961-$216972 (table): bank 10B: sprite record at $8961 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$23,$00
; data region $216979-$21698A (table): bank 10B: sprite record at $8979 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$28,$00
; data region $216991-$2169A2 (table): bank 10B: sprite record at $8991 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$29,$00
; data region $2169A9-$2169BA (table): bank 10B: sprite record at $89A9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$20,$00
; data region $2169C1-$2169D2 (table): bank 10B: sprite record at $89C1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$2A,$00
; data region $2169D9-$2169EA (table): bank 10B: sprite record at $89D9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$2B,$00
; data region $2169F1-$216A02 (table): bank 10B: sprite record at $89F1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$23,$00
; data region $216A09-$216A0B (table): bank 10B: sprite record at $8A09 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $216A11-$216A1A (table): bank 10B: sprite record at $8A09 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$23,$00
; data region $216A21-$216A32 (table): bank 10B: sprite record at $8A21 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$23,$00
; data region $216A39-$216A4A (table): bank 10B: sprite record at $8A39 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$2C,$00
; data region $216A51-$216A62 (table): bank 10B: sprite record at $8A51 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$2D,$00
; data region $216A69-$216A7A (table): bank 10B: sprite record at $8A69 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$20,$00
; data region $216A81-$216A92 (table): bank 10B: sprite record at $8A81 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$2E,$00
; data region $216A99-$216AAA (table): bank 10B: sprite record at $8A99 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$2F,$00
; data region $216AB1-$216AC2 (table): bank 10B: sprite record at $8AB1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$23,$00
; data region $216AC9-$216ADA (table): bank 10B: sprite record at $8AC9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$23,$00
; data region $216AE1-$216AF2 (table): bank 10B: sprite record at $8AE1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$23,$00
; data region $216AF9-$216AFF (table): bank 10B: sprite record at $8AF9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $216B01-$216B0A (table): bank 10B: sprite record at $8AF9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$30,$00
; data region $216B11-$216B22 (table): bank 10B: sprite record at $8B11 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$31,$00
; data region $216B29-$216B3A (table): bank 10B: sprite record at $8B29 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$32,$00
; data region $216B41-$216B52 (table): bank 10B: sprite record at $8B41 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$33,$00
; data region $216B59-$216B6A (table): bank 10B: sprite record at $8B59 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$34,$00
; data region $216B71-$216B82 (table): bank 10B: sprite record at $8B71 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$35,$00
; data region $216B89-$216B9A (table): bank 10B: sprite record at $8B89 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$35,$00
; data region $216BA1-$216BB2 (table): bank 10B: sprite record at $8BA1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$35,$00
; data region $216BB9-$216BCA (table): bank 10B: sprite record at $8BB9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$36,$00
; data region $216BD1-$216BE2 (table): bank 10B: sprite record at $8BD1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$37,$00
; data region $216BE9-$216BFA (table): bank 10B: sprite record at $8BE9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$32,$00
; data region $216C01-$216C03 (table): bank 10B: sprite record at $8C01 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $216C09-$216C12 (table): bank 10B: sprite record at $8C01 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$38,$00
; data region $216C19-$216C2A (table): bank 10B: sprite record at $8C19 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$39,$00
; data region $216C31-$216C42 (table): bank 10B: sprite record at $8C31 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$35,$00
; data region $216C49-$216C5A (table): bank 10B: sprite record at $8C49 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$35,$00
; data region $216C61-$216C72 (table): bank 10B: sprite record at $8C61 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$35,$00
; data region $216C79-$216C8A (table): bank 10B: sprite record at $8C79 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$3A,$00
; data region $216C91-$216CA2 (table): bank 10B: sprite record at $8C91 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$3B,$00
; data region $216CA9-$216CBA (table): bank 10B: sprite record at $8CA9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$32,$00
; data region $216CC1-$216CD2 (table): bank 10B: sprite record at $8CC1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$3C,$00
; data region $216CD9-$216CEA (table): bank 10B: sprite record at $8CD9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$3D,$00
; data region $216CF1-$216D02 (table): bank 10B: sprite record at $8CF1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$35,$00
; data region $216D09-$216D0B (table): bank 10B: sprite record at $8D09 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $216D11-$216D1A (table): bank 10B: sprite record at $8D09 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$35,$00
; data region $216D21-$216D32 (table): bank 10B: sprite record at $8D21 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$35,$00
; data region $216D39-$216D4A (table): bank 10B: sprite record at $8D39 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$3E,$00
; data region $216D51-$216D62 (table): bank 10B: sprite record at $8D51 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$3F,$00
; data region $216D69-$216D7A (table): bank 10B: sprite record at $8D69 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$32,$00
; data region $216D81-$216D92 (table): bank 10B: sprite record at $8D81 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$40,$00
; data region $216D99-$216DAA (table): bank 10B: sprite record at $8D99 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$41,$00
; data region $216DB1-$216DC2 (table): bank 10B: sprite record at $8DB1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$35,$00
; data region $216DC9-$216DDA (table): bank 10B: sprite record at $8DC9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$35,$00
; data region $216DE1-$216DF2 (table): bank 10B: sprite record at $8DE1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$35,$00
; data region $216DF9-$216DFF (table): bank 10B: sprite record at $8DF9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $216E01-$216E0A (table): bank 10B: sprite record at $8DF9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$42,$00
; data region $216E11-$216E22 (table): bank 10B: sprite record at $8E11 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$43,$00
; data region $216E29-$216E3A (table): bank 10B: sprite record at $8E29 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$44,$00
; data region $216E41-$216E52 (table): bank 10B: sprite record at $8E41 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$45,$00
; data region $216E59-$216E6A (table): bank 10B: sprite record at $8E59 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$46,$00
; data region $216E71-$216E82 (table): bank 10B: sprite record at $8E71 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$47,$00
; data region $216E89-$216E9A (table): bank 10B: sprite record at $8E89 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$47,$00
; data region $216EA1-$216EB2 (table): bank 10B: sprite record at $8EA1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$47,$00
; data region $216EB9-$216ECA (table): bank 10B: sprite record at $8EB9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$48,$00
; data region $216ED1-$216EE2 (table): bank 10B: sprite record at $8ED1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$49,$00
; data region $216EE9-$216EFA (table): bank 10B: sprite record at $8EE9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$44,$00
; data region $216F01-$216F03 (table): bank 10B: sprite record at $8F01 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $216F09-$216F12 (table): bank 10B: sprite record at $8F01 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$4A,$00
; data region $216F19-$216F2A (table): bank 10B: sprite record at $8F19 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$4B,$00
; data region $216F31-$216F42 (table): bank 10B: sprite record at $8F31 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$47,$00
; data region $216F49-$216F5A (table): bank 10B: sprite record at $8F49 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$47,$00
; data region $216F61-$216F72 (table): bank 10B: sprite record at $8F61 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$47,$00
; data region $216F79-$216F8A (table): bank 10B: sprite record at $8F79 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$4C,$00
; data region $216F91-$216FA2 (table): bank 10B: sprite record at $8F91 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$4D,$00
; data region $216FA9-$216FBA (table): bank 10B: sprite record at $8FA9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$44,$00
; data region $216FC1-$216FD2 (table): bank 10B: sprite record at $8FC1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$4E,$00
; data region $216FD9-$216FEA (table): bank 10B: sprite record at $8FD9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$4F,$00
; data region $216FF1-$217002 (table): bank 10B: sprite record at $8FF1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$47,$00
; data region $217009-$21700B (table): bank 10B: sprite record at $9009 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $217011-$21701A (table): bank 10B: sprite record at $9009 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$47,$00
; data region $217021-$217032 (table): bank 10B: sprite record at $9021 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$47,$00
; data region $217039-$21704A (table): bank 10B: sprite record at $9039 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$50,$00
; data region $217051-$217062 (table): bank 10B: sprite record at $9051 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$51,$00
; data region $217069-$21707A (table): bank 10B: sprite record at $9069 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$44,$00
; data region $217081-$217092 (table): bank 10B: sprite record at $9081 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$52,$00
; data region $217099-$2170AA (table): bank 10B: sprite record at $9099 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$53,$00
; data region $2170B1-$2170C2 (table): bank 10B: sprite record at $90B1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$47,$00
; data region $2170C9-$2170DA (table): bank 10B: sprite record at $90C9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$47,$00
; data region $2170E1-$2170F2 (table): bank 10B: sprite record at $90E1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$47,$00
; data region $2170F9-$2170FF (table): bank 10B: sprite record at $90F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $217101-$21710A (table): bank 10B: sprite record at $90F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$54,$00
; data region $217111-$217122 (table): bank 10B: sprite record at $9111 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$55,$00
; data region $217129-$21713A (table): bank 10B: sprite record at $9129 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$56,$00
; data region $217141-$217152 (table): bank 10B: sprite record at $9141 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$57,$00
; data region $217159-$21716A (table): bank 10B: sprite record at $9159 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$58,$00
; data region $217171-$217182 (table): bank 10B: sprite record at $9171 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$59,$00
; data region $217189-$21719A (table): bank 10B: sprite record at $9189 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$59,$00
; data region $2171A1-$2171B2 (table): bank 10B: sprite record at $91A1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$59,$00
; data region $2171B9-$2171CA (table): bank 10B: sprite record at $91B9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$5A,$00
; data region $2171D1-$2171E2 (table): bank 10B: sprite record at $91D1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$5B,$00
; data region $2171E9-$2171FA (table): bank 10B: sprite record at $91E9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$56,$00
; data region $217201-$217203 (table): bank 10B: sprite record at $9201 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $217209-$217212 (table): bank 10B: sprite record at $9201 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$5C,$00
; data region $217219-$21722A (table): bank 10B: sprite record at $9219 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$5D,$00
; data region $217231-$217242 (table): bank 10B: sprite record at $9231 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$59,$00
; data region $217249-$21725A (table): bank 10B: sprite record at $9249 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$59,$00
; data region $217261-$217272 (table): bank 10B: sprite record at $9261 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$59,$00
; data region $217279-$21728A (table): bank 10B: sprite record at $9279 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$5E,$00
; data region $217291-$2172A2 (table): bank 10B: sprite record at $9291 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$5F,$00
; data region $2172A9-$2172BA (table): bank 10B: sprite record at $92A9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$56,$00
; data region $2172C1-$2172D2 (table): bank 10B: sprite record at $92C1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$60,$00
; data region $2172D9-$2172EA (table): bank 10B: sprite record at $92D9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$61,$00
; data region $2172F1-$217302 (table): bank 10B: sprite record at $92F1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$59,$00
; data region $217309-$21730B (table): bank 10B: sprite record at $9309 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00
; data region $217311-$21731A (table): bank 10B: sprite record at $9309 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$72,$01,$FC,$FC,$59,$00
; data region $217321-$217332 (table): bank 10B: sprite record at $9321 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$59,$00
; data region $217339-$21734A (table): bank 10B: sprite record at $9339 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$62,$00
; data region $217351-$217362 (table): bank 10B: sprite record at $9351 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$63,$00
; data region $217369-$21737A (table): bank 10B: sprite record at $9369 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$56,$00
; data region $217381-$217392 (table): bank 10B: sprite record at $9381 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$64,$00
; data region $217399-$2173AA (table): bank 10B: sprite record at $9399 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$65,$00
; data region $2173B1-$2173C2 (table): bank 10B: sprite record at $93B1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$59,$00
; data region $2173C9-$2173DA (table): bank 10B: sprite record at $93C9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$59,$00
; data region $2173E1-$2173F2 (table): bank 10B: sprite record at $93E1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$59,$00
; data region $2173F9-$21740A (table): bank 10B: sprite record at $93F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$66,$00
; data region $217411-$217422 (table): bank 10B: sprite record at $9411 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$67,$00
; data region $217429-$21743A (table): bank 10B: sprite record at $9429 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$68,$00
; data region $217441-$217452 (table): bank 10B: sprite record at $9441 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$69,$00
; data region $217459-$21746A (table): bank 10B: sprite record at $9459 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$6A,$00
; data region $217471-$217482 (table): bank 10B: sprite record at $9471 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$6B,$00
; data region $217489-$21749A (table): bank 10B: sprite record at $9489 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$6C,$00
; data region $2174A1-$2174B2 (table): bank 10B: sprite record at $94A1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$6D,$00
; data region $2174B9-$2174CA (table): bank 10B: sprite record at $94B9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72
; data region $2174CC-$2174D0 (sprite): frame 198 (pointer $94B9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$6E,$00
; data region $2174D1-$2174E2 (table): bank 10B: sprite record at $94D1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72
; data region $2174E4-$2174E8 (sprite): frame 199 (pointer $94D1): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$6F,$00
; data region $2174E9-$2174FA (table): bank 10B: sprite record at $94E9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72
; data region $2174FC-$217500 (sprite): frame 200 (pointer $94E9): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $01,$FC,$FC,$70,$00
; data region $217501-$217512 (table): bank 10B: sprite record at $9501 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $00,$00,$19,$95,$00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$72,$01,$FC,$FC,$71,$00,$32,$20,$0E,$08,$28,$38,$18,$16
    .byte $27,$06,$02,$2B,$32,$32,$32,$32,$32,$20,$0E,$08,$28,$38,$18,$16
    .byte $04,$16,$23,$0E,$32,$32,$32,$32,$32,$20,$0E,$08,$28,$38,$18,$16
    .byte $24,$17,$12,$25,$32,$32,$32,$32,$32,$20,$0E,$08,$28,$38,$18,$16
    .byte $1C,$05,$36,$32,$32,$32,$32,$32
; data region $217559-$21756A (table): bank 10B: sprite record at $9559 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$21,$04,$F8,$F8,$00,$00,$F8,$00,$01,$00,$00,$F8,$02,$00
    .byte $00,$00,$03,$00
; data region $21757D-$21758E (table): bank 10B: sprite record at $957D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$21,$04,$F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00
    .byte $00,$00,$07,$00
; data region $2175A1-$2175B2 (table): bank 10B: sprite record at $95A1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$21,$04,$F8,$F8,$08,$00,$F8,$00,$08,$40,$00,$F8,$09,$00
    .byte $00,$00,$09,$40
; data region $2175C5-$2175D6 (table): bank 10B: sprite record at $95C5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$21,$04,$F8,$F8,$0A,$00,$F8,$00,$0B,$00,$00,$F8,$0C,$00
    .byte $00,$00,$0D,$00
; data region $2175E9-$2175FA (table): bank 10B: sprite record at $95E9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
    .byte $08,$04,$21
; data region $2175FC-$217604 (sprite): frame 206 (pointer $95E9): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$0E,$00,$00,$FC,$0F,$00
; data region $217605-$217616 (table): bank 10B: sprite record at $9605 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
    .byte $08,$04,$21
; data region $217618-$217620 (sprite): frame 207 (pointer $9605): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$10,$00,$00,$FC,$11,$00
; data region $217621-$217632 (table): bank 10B: sprite record at $9621 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
    .byte $08,$04,$21
; data region $217634-$21763C (sprite): frame 208 (pointer $9621): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$12,$00,$00,$FC,$13,$00
; data region $21763D-$21764E (table): bank 10B: sprite record at $963D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
    .byte $08,$04,$21
; data region $217650-$217658 (sprite): frame 209 (pointer $963D): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$14,$00,$00,$FC,$15,$00
; data region $217659-$21766A (table): bank 10B: sprite record at $9659 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
    .byte $08,$04,$21
; data region $21766C-$217674 (sprite): frame 210 (pointer $9659): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$16,$00,$00,$FC,$17,$00
; data region $217675-$217686 (table): bank 10B: sprite record at $9675 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
    .byte $08,$04,$21
; data region $217688-$217690 (sprite): frame 211 (pointer $9675): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$12,$40,$00,$FC,$18,$00
; data region $217691-$2176A2 (table): bank 10B: sprite record at $9691 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
    .byte $08,$04,$21
; data region $2176A4-$2176AC (sprite): frame 212 (pointer $9691): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$19,$00,$00,$FC,$1A,$00
; data region $2176AD-$2176BE (table): bank 10B: sprite record at $96AD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
    .byte $08,$04,$21
; data region $2176C0-$2176C8 (sprite): frame 213 (pointer $96AD): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$1B,$00,$00,$FC,$1C,$00
; data region $2176C9-$2176DA (table): bank 10B: sprite record at $96C9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
    .byte $08,$04,$21
; data region $2176DC-$2176E4 (sprite): frame 214 (pointer $96C9): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .byte $02,$F8,$FC,$1D,$00,$00,$FC,$1E,$00
; data region $2176E5-$2176F6 (table): bank 10B: sprite record at $96E5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox), read when the record is drawn through DrawObject; the record is an entry target of the pointer table at $8001
    .byte $80,$00,$01,$97,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04
    .byte $08,$04,$21
; data region $2176F8-$217700 (sprite): frame 215 (pointer $96E5): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBCF (LDY #$13)
    .incbin "baserom.bin", $2176F8, $0908   ; 2% read by CPU
