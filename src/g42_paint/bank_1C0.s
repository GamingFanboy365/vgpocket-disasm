; Paint -- bank $1C0, file $380000-$381FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1242, graphics 64, untouched 6886
.segment "BANK_1C0"

; data region $380000-$380000 (unused): bank 1C0 $8000: bank ID byte, the bank's offset in the module in 4 KB units ($00; bank 1C1 holds $02 at $A000, 1C3 $06 at $8000, 1C6 $0C at $C000, 1C7 $0E at $E000); nothing reads it; the sprite frame table follows at $8001
    .byte $00
B1C0_8001:
    .addr B1C0_8087             ; 8001
    .addr B1C0_80AB             ; 8003
    .addr B1C0_80CF             ; 8005
    .addr B1C0_80F3             ; 8007
    .addr B1C0_8117             ; 8009
    .addr B1C0_813B             ; 800B
    .addr B1C0_815F             ; 800D
    .addr B1C0_8183             ; 800F
    .addr B1C0_81E7             ; 8011
    .addr B1C0_820B             ; 8013
    .addr B1C0_822F             ; 8015
    .addr B1C0_8253             ; 8017
    .addr B1C0_8277             ; 8019
    .addr B1C0_829B             ; 801B
    .addr B1C0_82BF             ; 801D
    .addr B1C0_82E3             ; 801F
    .addr B1C0_8347             ; 8021
    .addr B1C0_836B             ; 8023
    .addr B1C0_838F             ; 8025
    .addr B1C0_83B3             ; 8027
    .addr B1C0_83D7             ; 8029
    .addr B1C0_83FB             ; 802B
    .addr B1C0_841F             ; 802D
    .addr B1C0_8443             ; 802F
    .addr B1C0_84A7             ; 8031
    .addr B1C0_84C3             ; 8033
    .addr B1C0_84DF             ; 8035
; data region $380037-$380086 (table): bank 1C0: sprite record pointer table read by DrawSpriteByIndex ($8001 + index * 2) with this bank at $8000, 67 words up to the first record at $8087 (some entries read in recorded play)
    .addr B1C0_84FB             ; 8037
    .addr B1C0_8517             ; 8039
    .addr B1C0_8553             ; 803B
    .addr B1C0_8577             ; 803D
    .addr B1C0_859B             ; 803F
    .addr B1C0_85B7             ; 8041
    .addr B1C0_85D3             ; 8043
    .addr B1C0_85EF             ; 8045
    .addr B1C0_860B             ; 8047
    .addr B1C0_8627             ; 8049
    .addr B1C0_8643             ; 804B
    .addr B1C0_865F             ; 804D
    .addr B1C0_867B             ; 804F
    .addr B1C0_8697             ; 8051
    .addr B1C0_86F3             ; 8053
    .addr B1C0_8717             ; 8055
    .addr B1C0_873B             ; 8057
    .addr B1C0_8757             ; 8059
    .addr B1C0_8773             ; 805B
    .addr B1C0_878F             ; 805D
    .addr B1C0_87AB             ; 805F
    .addr B1C0_87C7             ; 8061
    .addr B1C0_87E3             ; 8063
    .addr B1C0_87FF             ; 8065
    .addr B1C0_881B             ; 8067
    .addr B1C0_8837             ; 8069
    .addr B1C0_8863             ; 806B
    .addr B1C0_8897             ; 806D
    .addr B1C0_88CB             ; 806F
    .addr B1C0_88FF             ; 8071
    .addr B1C0_8923             ; 8073
    .addr B1C0_893F             ; 8075
    .addr B1C0_895B             ; 8077
    .addr B1C0_8977             ; 8079
    .addr B1C0_8993             ; 807B
    .addr B1C0_89AF             ; 807D
    .addr B1C0_89CB             ; 807F
    .addr B1C0_89E7             ; 8081
    .addr B1C0_8A03             ; 8083
    .addr B1C0_8A1F             ; 8085
B1C0_8087:
    .byte $00,$00,$00,$00,$00,$00
    .addr B1C0_81C7             ; 808D
    .byte $00,$00,$03,$05,$03,$05,$08,$08,$08,$08,$0B,$04,$F8,$F8,$00,$02
    .byte $F8,$00,$01,$02,$00,$F8,$02,$02,$00,$00,$03,$02
B1C0_80AB:
; data region $3800AB-$3800BC (table): bank 1C0: sprite record at $80AB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00,$00,$00
    .addr B1C0_81C7             ; 80B1
    .byte $00,$00,$03,$05,$03,$05,$08,$08,$08,$08
; data region $3800BD-$3800BD (unused): bank 1C0 $80BD: byte +$12 of the frame record at $80AB (entry $01 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $0B,$04,$F8,$F8,$01,$42,$F8,$00,$00,$42,$00,$F8,$04,$02,$00,$00
    .byte $05,$02
B1C0_80CF:
    .byte $00,$00,$00,$00,$00,$00
    .addr B1C0_81C7             ; 80D5
    .byte $00,$00,$03,$05,$03,$05,$08,$08,$08,$08,$0B,$04,$F8,$F8,$06,$02
    .byte $F8,$00,$05,$82,$00,$F8,$01,$C2,$00,$00,$00,$C2
B1C0_80F3:
; data region $3800F3-$3800FF (table): bank 1C0: sprite record at $80F3 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00,$00,$00
    .addr B1C0_81C7             ; 80F9
    .byte $00,$00,$03,$05,$03,$05
B1C0_8101:
    .byte $08
B1C0_8102:
    .byte $08,$08,$08,$0B,$04,$F8,$F8,$05,$C2,$F8,$00,$06,$42,$00,$F8,$00
    .byte $82,$00,$00,$01,$82
B1C0_8117:
; data region $380117-$380128 (table): bank 1C0: sprite record at $8117 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00,$00,$00
    .addr B1C0_81C7             ; 811D
    .byte $00,$00,$03,$05,$03,$05,$08,$08,$08,$08
; data region $380129-$380129 (unused): bank 1C0 $8129: byte +$12 of the frame record at $8117 (entry $04 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $0B,$04,$F8,$F8,$07,$02,$F8,$00,$08,$02,$00,$F8,$09,$02,$00,$00
    .byte $0A,$02
B1C0_813B:
; data region $38013B-$38014C (table): bank 1C0: sprite record at $813B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00,$00,$00
    .addr B1C0_81C7             ; 8141
    .byte $00,$00,$03,$05,$03,$05,$08,$08,$08,$08
; data region $38014D-$38014D (unused): bank 1C0 $814D: byte +$12 of the frame record at $813B (entry $05 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $0B,$04,$F8,$F8,$09,$82,$F8,$00,$0A,$82,$00,$F8,$07,$82,$00,$00
    .byte $08,$82
B1C0_815F:
; data region $38015F-$380170 (table): bank 1C0: sprite record at $815F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00,$00,$00
    .addr B1C0_81C7             ; 8165
    .byte $00,$00,$03,$05,$03,$05,$08,$08,$08,$08
; data region $380171-$380171 (unused): bank 1C0 $8171: byte +$12 of the frame record at $815F (entry $06 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $0B,$04,$F8,$F8,$0A,$C2,$F8,$00,$09,$C2,$00,$F8,$08,$C2,$00,$00
    .byte $07,$C2
B1C0_8183:
; data region $380183-$380194 (table): bank 1C0: sprite record at $8183 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00,$00,$00
    .addr B1C0_81C7             ; 8189
    .byte $00,$00,$03,$05,$03,$05,$08,$08,$08,$08
; data region $380195-$380195 (unused): bank 1C0 $8195: byte +$12 of the frame record at $8183 (entry $07 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $0B,$04,$F8,$F8,$08,$42,$F8,$00,$07,$42,$00,$F8,$0A,$42,$00,$00
    .byte $09,$42
; data region $3801A7-$3801A7 (unused): bank 1C0 $81A7: first byte (colour 0, $3B) of the 16-colour sprite palette at $81A7, the first of the four palettes $81A7-$81E6 laid out before the frame records at $81E7; no frame record points to $81A7 (frame table $8001, 67 records; only $81C7 of this block is pointed to) and no operand or pointer in the module gives it
    .byte $3B,$07,$20,$27,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$01,$20,$21,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1C0_81C7:
    .byte $3B,$15,$0E,$35,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
; data region $3801D7-$3801E6 (unused): bank 1C0 $81D7-$81E6: the 16-colour sprite palette at $81D7 (mostly $3B), the fourth of the palettes $81A7-$81E6; no frame record of the table $8001 points to it (they use $81C7) and no operand or pointer gives it
    .byte $3B,$37,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1C0_81E7:
    .byte $40,$00,$00,$00
    .addr B1C0_8317             ; 81EB
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$08,$04,$F8,$F8
    .byte $00,$01,$F8,$00,$01,$01,$00,$F8,$02,$01,$00,$00,$03,$01
B1C0_820B:
; data region $38020B-$38021C (table): bank 1C0: sprite record at $820B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$00,$00,$00
    .addr B1C0_8317             ; 820F
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $38021D-$38021D (unused): bank 1C0 $821D: byte +$12 of the frame record at $820B (entry $09 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $08,$04,$F8,$F8,$01,$41,$F8,$00,$00,$41,$00,$F8,$03,$41,$00,$00
    .byte $02,$41
B1C0_822F:
; data region $38022F-$380240 (table): bank 1C0: sprite record at $822F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$00,$00,$00
    .addr B1C0_8317             ; 8233
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $380241-$380241 (unused): bank 1C0 $8241: byte +$12 of the frame record at $822F (entry $0A of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $08,$04,$F8,$F8,$03,$C1,$F8,$00,$02,$C1,$00,$F8,$01,$C1,$00,$00
    .byte $00,$C1
B1C0_8253:
; data region $380253-$380264 (table): bank 1C0: sprite record at $8253 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$00,$00,$00
    .addr B1C0_8317             ; 8257
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $380265-$380265 (unused): bank 1C0 $8265: byte +$12 of the frame record at $8253 (entry $0B of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $08,$04,$F8,$F8,$02,$81,$F8,$00,$03,$81,$00,$F8,$00,$81,$00,$00
    .byte $01,$81
B1C0_8277:
    .byte $40,$00,$00,$00
    .addr B1C0_8317             ; 827B
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$08,$04,$F8,$F8
    .byte $04,$01,$F8,$00,$05,$01,$00,$F8,$06,$01,$00,$00,$07,$01
B1C0_829B:
; data region $38029B-$3802AC (table): bank 1C0: sprite record at $829B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$00,$00,$00
    .addr B1C0_8317             ; 829F
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3802AD-$3802AD (unused): bank 1C0 $82AD: byte +$12 of the frame record at $829B (entry $0D of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $08,$04,$F8,$F8,$06,$81,$F8,$00,$07,$81,$00,$F8,$04,$81,$00,$00
    .byte $05,$81
B1C0_82BF:
    .byte $40,$00,$00,$00
    .addr B1C0_8317             ; 82C3
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$08,$04,$F8,$F8
    .byte $07,$C1,$F8,$00,$06,$C1,$00,$F8,$05,$C1,$00,$00,$04,$C1
B1C0_82E3:
; data region $3802E3-$3802F4 (table): bank 1C0: sprite record at $82E3 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$00,$00,$00
    .addr B1C0_8317             ; 82E7
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3802F5-$3802F5 (unused): bank 1C0 $82F5: byte +$12 of the frame record at $82E3 (entry $0F of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $08,$04,$F8,$F8,$05,$41,$F8,$00,$04,$41,$00,$F8,$07,$41,$00,$00
    .byte $06,$41
; data region $380307-$380307 (unused): bank 1C0 $8307: colour 0 ($3B) of the 16-colour sprite palette at $8307, the first of the four palettes $8307-$8346; no frame record of the table $8001 points to it (records $81E7-$82E3 use $8317) and no operand or pointer gives it
    .byte $3B,$07,$20,$27,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1C0_8317:
    .byte $3B,$01,$20,$21,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
; data region $380327-$380346 (unused): bank 1C0 $8327-$8346: the 16-colour sprite palettes at $8327 and $8337 (mostly $3B), the third and fourth of the palettes $8307-$8346; no frame record of the table $8001 points to them and no operand or pointer gives them
    .byte $3B,$15,$0E,$35,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$37,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1C0_8347:
    .byte $80,$00
    .addr B1C0_8467             ; 8349
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$08,$04
    .byte $F8,$F8,$00,$00,$F8,$00,$01,$00,$00,$F8,$02,$00,$00,$00,$03,$00
B1C0_836B:
; data region $38036B-$38037C (table): bank 1C0: sprite record at $836B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $80,$00
    .addr B1C0_8467             ; 836D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $38037D-$38037D (unused): bank 1C0 $837D: byte +$12 of the frame record at $836B (entry $11 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $08,$04,$F8,$F8,$01,$40,$F8,$00,$00,$40,$00,$F8,$03,$40,$00,$00
    .byte $02,$40
B1C0_838F:
; data region $38038F-$3803A0 (table): bank 1C0: sprite record at $838F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $80,$00
    .addr B1C0_8467             ; 8391
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3803A1-$3803A1 (unused): bank 1C0 $83A1: byte +$12 of the frame record at $838F (entry $12 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $08,$04,$F8,$F8,$03,$C0,$F8,$00,$02,$C0,$00,$F8,$01,$C0,$00,$00
    .byte $00,$C0
B1C0_83B3:
; data region $3803B3-$3803C4 (table): bank 1C0: sprite record at $83B3 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $80,$00
    .addr B1C0_8467             ; 83B5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $3803C5-$3803C5 (unused): bank 1C0 $83C5: byte +$12 of the frame record at $83B3 (entry $13 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $08,$04,$F8,$F8,$02,$80,$F8,$00,$03,$80,$00,$F8,$00,$80,$00,$00
    .byte $01,$80
B1C0_83D7:
    .byte $80,$00
    .addr B1C0_8467             ; 83D9
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$08,$04
    .byte $F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00,$00,$00,$07,$00
B1C0_83FB:
; data region $3803FB-$38040C (table): bank 1C0: sprite record at $83FB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $80,$00
    .addr B1C0_8467             ; 83FD
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $38040D-$38040D (unused): bank 1C0 $840D: byte +$12 of the frame record at $83FB (entry $15 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $08,$04,$F8,$F8,$06,$80,$F8,$00,$07,$80,$00,$F8,$04,$80,$00,$00
    .byte $05,$80
B1C0_841F:
    .byte $80,$00
    .addr B1C0_8467             ; 8421
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$08,$04
    .byte $F8,$F8,$07,$C0,$F8,$00,$06,$C0,$00,$F8,$05,$C0,$00,$00,$04,$C0
B1C0_8443:
; data region $380443-$380454 (table): bank 1C0: sprite record at $8443 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $80,$00
    .addr B1C0_8467             ; 8445
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $380455-$380455 (unused): bank 1C0 $8455: byte +$12 of the frame record at $8443 (entry $17 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $08,$04,$F8,$F8,$05,$40,$F8,$00,$04,$40,$00,$F8,$07,$40,$00,$00
    .byte $06,$40
B1C0_8467:
; data region $380467-$380467 (palette): bank 1C0: colour 0 of the 16-colour sprite palette at $8467 that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $3B,$07,$20,$27,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
; data region $380477-$380480 (unused): bank 1C0 $8477-$8480: colours 0-9 of the 16-colour sprite palette at $8477, the second of the palettes $8467-$84A6 (records $8347-$8443 point only to $8467); no frame record points to $8477 and no operand or pointer gives it; its other bytes are identified as copies
    .byte $3B,$01,$20,$21,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$15,$0E,$35,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $3B,$37,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1C0_84A7:
    .byte $C0,$00,$00,$00,$00,$00,$00,$00
    .addr B1C0_86E3             ; 84AF
    .byte $00,$08,$08,$08,$00,$08,$08,$08,$23,$02,$00,$F8,$00,$03,$00,$00
    .byte $00,$03
B1C0_84C3:
    .byte $C0,$00,$00,$00,$00,$00,$00,$00
    .addr B1C0_86E3             ; 84CB
    .byte $04,$08,$04,$08,$04,$08,$04,$08,$23,$02,$FC,$F8,$00,$C3,$FC,$00
    .byte $00,$C3
B1C0_84DF:
    .byte $C0,$00,$00,$00,$00,$00,$00,$00
    .addr B1C0_86E3             ; 84E7
    .byte $08,$00,$08,$08,$08,$00,$08,$08,$23,$02,$F8,$00,$01,$03,$00,$00
    .byte $01,$03
B1C0_84FB:
; data region $3804FB-$38050C (table): bank 1C0: sprite record at $84FB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $C0,$00,$00,$00,$00,$00,$00,$00
    .addr B1C0_86E3             ; 8503
    .byte $08,$00,$08,$03,$08,$00,$08,$08
; data region $38050D-$38050D (unused): bank 1C0 $850D: byte +$12 of the frame record at $84FB (entry $1B of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $23
; data region $38050E-$380516 (sprite): bank 1C0: sprite record at $84FB (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$F8,$00,$01,$C3,$00,$00,$01,$C3
B1C0_8517:
    .byte $C0,$00
    .addr B1C0_86B3             ; 8519
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$23,$0A
    .byte $F8,$EC,$02,$00,$F8,$F4,$03,$00,$F8,$FC,$04,$00,$F8,$04,$05,$00
    .byte $F8,$0C,$06,$00,$00,$EC,$07,$00,$00,$F4,$08,$00,$00,$FC,$09,$00
    .byte $00,$04,$0A,$00,$00,$0C,$0B,$00
B1C0_8553:
    .byte $C0,$00
    .addr B1C0_86B3             ; 8555
    .addr B1C0_86C3             ; 8557
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$23,$04,$F8,$F8
    .byte $0C,$01,$F8,$00,$0D,$01,$00,$F8,$0E,$00,$00,$00,$0E,$40
B1C0_8577:
; data region $380577-$380588 (table): bank 1C0: sprite record at $8577 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $C0,$00
    .addr B1C0_86B3             ; 8579
    .addr B1C0_86C3             ; 857B
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $380589-$380589 (unused): bank 1C0 $8589: byte +$12 of the frame record at $8577 (entry $1E of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $23,$04,$F8,$F8,$0D,$41,$F8,$00,$0C,$41,$00,$F8,$0E,$00,$00,$00
    .byte $0E,$40
B1C0_859B:
; data region $38059B-$3805AC (table): bank 1C0: sprite record at $859B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $C0,$00
    .addr B1C0_86B3             ; 859D
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $3805AD-$3805AD (unused): bank 1C0 $85AD: byte +$12 of the frame record at $859B (entry $1F of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $23
; data region $3805AE-$3805B6 (sprite): bank 1C0: sprite record at $859B (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$0F,$00,$06,$FA,$10,$00
B1C0_85B7:
    .byte $C0,$00
    .addr B1C0_86B3             ; 85B9
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$23,$02
    .byte $FE,$FA,$11,$00,$06,$FA,$12,$00
B1C0_85D3:
    .byte $C0,$00
    .addr B1C0_86B3             ; 85D5
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$23,$02
    .byte $FE,$FA,$13,$00,$06,$FA,$14,$00
B1C0_85EF:
    .byte $C0,$00
    .addr B1C0_86B3             ; 85F1
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$23,$02
    .byte $FE,$FA,$15,$00,$06,$FA,$16,$00
B1C0_860B:
    .byte $C0,$00
    .addr B1C0_86B3             ; 860D
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$23,$02
    .byte $FE,$FA,$17,$00,$06,$FA,$18,$00
B1C0_8627:
    .byte $C0,$00
    .addr B1C0_86B3             ; 8629
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$23,$02
    .byte $FE,$FA,$19,$00,$06,$FA,$1A,$00
B1C0_8643:
    .byte $C0,$00
    .addr B1C0_86B3             ; 8645
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$23,$02
    .byte $FE,$FA,$1B,$00,$06,$FA,$1C,$00
B1C0_865F:
    .byte $C0,$00
    .addr B1C0_86B3             ; 8661
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$23,$02
    .byte $FE,$FA,$1D,$00,$06,$FA,$1E,$00
B1C0_867B:
    .byte $C0,$00
    .addr B1C0_86B3             ; 867D
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$23,$02
    .byte $FE,$FA,$1F,$00,$06,$FA,$20,$00
B1C0_8697:
    .byte $C0,$00
    .addr B1C0_86B3             ; 8699
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$23,$02
    .byte $FE,$FA,$21,$00,$06,$FA,$22,$00
B1C0_86B3:
; data region $3806B3-$3806B3 (palette): bank 1C0: colour 0 of the 16-colour sprite palette at $86B3 that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $3B,$07,$20,$27,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1C0_86C3:
; data region $3806C3-$3806C3 (palette): bank 1C0: colour 0 of the 16-colour sprite palette at $86C3 that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $3B,$01,$20,$21,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
; data region $3806D3-$3806E2 (unused): bank 1C0 $86D3-$86E2: the 16-colour sprite palette at $86D3 (mostly $3B), between the palettes $86B3/$86C3 and $86E3 that frame records point to; no frame record of the table $8001 points to $86D3 and no operand or pointer gives it
    .byte $3B,$15,$0E,$35,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1C0_86E3:
; data region $3806E3-$3806E3 (palette): bank 1C0: colour 0 of the 16-colour sprite palette at $86E3 that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $3B,$37,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1C0_86F3:
; data region $3806F3-$380704 (table): bank 1C0: sprite record at $86F3 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01
    .addr B1C0_8853             ; 86F5
    .addr B1C0_8857             ; 86F7
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $380705-$380705 (unused): bank 1C0 $8705: byte +$12 of the frame record at $86F3 (entry $29 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $17
; data region $380706-$380716 (sprite): bank 1C0: sprite record at $86F3 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$00,$01,$F8,$00,$01,$01,$00,$F8,$02,$00,$00,$00,$02
    .byte $40
B1C0_8717:
; data region $380717-$380728 (table): bank 1C0: sprite record at $8717 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01
    .addr B1C0_8853             ; 8719
    .addr B1C0_8857             ; 871B
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $380729-$380729 (unused): bank 1C0 $8729: byte +$12 of the frame record at $8717 (entry $2A of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $17
; data region $38072A-$38073A (sprite): bank 1C0: sprite record at $8717 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$01,$41,$F8,$00,$00,$41,$00,$F8,$02,$00,$00,$00,$02
    .byte $40
B1C0_873B:
; data region $38073B-$38074C (table): bank 1C0: sprite record at $873B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01
    .addr B1C0_8853             ; 873D
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $38074D-$38074D (unused): bank 1C0 $874D: byte +$12 of the frame record at $873B (entry $2B of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $17
; data region $38074E-$380756 (sprite): bank 1C0: sprite record at $873B (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$03,$00,$06,$FA,$04,$00
B1C0_8757:
; data region $380757-$380768 (table): bank 1C0: sprite record at $8757 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01
    .addr B1C0_8853             ; 8759
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $380769-$380769 (unused): bank 1C0 $8769: byte +$12 of the frame record at $8757 (entry $2C of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $17
; data region $38076A-$380772 (sprite): bank 1C0: sprite record at $8757 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$05,$00,$06,$FA,$06,$00
B1C0_8773:
; data region $380773-$380784 (table): bank 1C0: sprite record at $8773 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01
    .addr B1C0_8853             ; 8775
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $380785-$380785 (unused): bank 1C0 $8785: byte +$12 of the frame record at $8773 (entry $2D of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $17
; data region $380786-$38078E (sprite): bank 1C0: sprite record at $8773 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$07,$00,$06,$FA,$08,$00
B1C0_878F:
; data region $38078F-$3807A0 (table): bank 1C0: sprite record at $878F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01
    .addr B1C0_8853             ; 8791
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $3807A1-$3807A1 (unused): bank 1C0 $87A1: byte +$12 of the frame record at $878F (entry $2E of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $17
; data region $3807A2-$3807AA (sprite): bank 1C0: sprite record at $878F (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$09,$00,$06,$FA,$0A,$00
B1C0_87AB:
; data region $3807AB-$3807BC (table): bank 1C0: sprite record at $87AB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01
    .addr B1C0_8853             ; 87AD
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $3807BD-$3807BD (unused): bank 1C0 $87BD: byte +$12 of the frame record at $87AB (entry $2F of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $17
; data region $3807BE-$3807BF (sprite): bank 1C0: sprite record at $87AB (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$0B,$00,$06,$FA,$0C,$00
B1C0_87C7:
    .byte $00,$01
    .addr B1C0_8853             ; 87C9
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$17,$02
    .byte $FE,$FA,$0D,$00,$06,$FA,$0E,$00
B1C0_87E3:
    .byte $00,$01
    .addr B1C0_8853             ; 87E5
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02,$17,$02
    .byte $FE,$FA,$0F,$00,$06,$FA,$10,$00
B1C0_87FF:
    .byte $00
; data region $380800-$380810 (table): bank 1C0: sprite record at $87FF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $01
    .addr B1C0_8853             ; 8801
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $380811-$380811 (unused): bank 1C0 $8811: byte +$12 of the frame record at $87FF (entry $32 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $17
; data region $380812-$38081A (sprite): bank 1C0: sprite record at $87FF (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$11,$00,$06,$FA,$12,$00
B1C0_881B:
; data region $38081B-$38082C (table): bank 1C0: sprite record at $881B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01
    .addr B1C0_8853             ; 881D
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $38082D-$38082D (unused): bank 1C0 $882D: byte +$12 of the frame record at $881B (entry $33 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $17
; data region $38082E-$380836 (sprite): bank 1C0: sprite record at $881B (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$13,$00,$06,$FA,$14,$00
B1C0_8837:
; data region $380837-$380848 (table): bank 1C0: sprite record at $8837 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01
    .addr B1C0_8853             ; 8839
    .byte $00,$00,$00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $380849-$380849 (unused): bank 1C0 $8849: byte +$12 of the frame record at $8837 (entry $34 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $17
; data region $38084A-$380852 (sprite): bank 1C0: sprite record at $8837 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$15,$00,$06,$FA,$16,$00
B1C0_8853:
; data region $380853-$380853 (palette): bank 1C0: colour 0 of the 16-colour sprite palette at $8853 that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $3B
; data region $380854-$380862 (palette): bank 1C0: palette data copied to the palette buffer by SetObjectPalettes (15 bytes from pointer+1), pointer(s) $8853, $8857 in the headers of record(s) $86F3, $8717, $873B, $8757, $8773, $878F ...
    .byte $07,$20,$27
B1C0_8857:
    .byte $3B,$01,$20,$21,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1C0_8863:
; data region $380863-$380874 (table): bank 1C0: sprite record at $8863 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00
    .addr B1C0_8A3F             ; 8867
    .addr B1C0_8A43             ; 8869
    .byte $00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A
; data region $380875-$380875 (unused): bank 1C0 $8875: byte +$12 of the frame record at $8863 (entry $35 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $1E
; data region $380876-$380896 (sprite): bank 1C0: sprite record at $8863 (pointer table at $8001): count byte at +$13 and 8 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $08,$FE,$FA,$00,$02,$FE,$02,$01,$02,$FE,$0A,$02,$01,$FE,$12,$02
    .byte $41,$06,$FA,$03,$02,$06,$02,$04,$02,$06,$0A,$05,$01,$06,$12,$06
    .byte $01
B1C0_8897:
; data region $380897-$3808A8 (table): bank 1C0: sprite record at $8897 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00
    .addr B1C0_8A3F             ; 889B
    .addr B1C0_8A43             ; 889D
    .byte $00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A
; data region $3808A9-$3808A9 (unused): bank 1C0 $88A9: byte +$12 of the frame record at $8897 (entry $36 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $1E
; data region $3808AA-$3808CA (sprite): bank 1C0: sprite record at $8897 (pointer table at $8001): count byte at +$13 and 8 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $08,$FE,$FA,$00,$02,$FE,$02,$07,$02,$FE,$0A,$02,$01,$FE,$12,$02
    .byte $41,$06,$FA,$08,$02,$06,$02,$09,$02,$06,$0A,$05,$01,$06,$12,$06
    .byte $01
B1C0_88CB:
; data region $3808CB-$3808DC (table): bank 1C0: sprite record at $88CB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00
    .addr B1C0_8A3F             ; 88CF
    .byte $00,$00,$00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A
; data region $3808DD-$3808DD (unused): bank 1C0 $88DD: byte +$12 of the frame record at $88CB (entry $37 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $1E
; data region $3808DE-$3808FE (sprite): bank 1C0: sprite record at $88CB (pointer table at $8001): count byte at +$13 and 8 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $08,$FE,$FA,$0A,$01,$FE,$02,$0A,$01,$FE,$0A,$0A,$01,$FE,$12,$0A
    .byte $01,$06,$FA,$0B,$01,$06,$02,$0B,$01,$06,$0A,$0B,$01,$06,$12,$0B
    .byte $01
B1C0_88FF:
; data region $3808FF-$380910 (table): bank 1C0: sprite record at $88FF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00
    .addr B1C0_8A3B             ; 8901
    .addr B1C0_8A3F             ; 8903
    .byte $00,$00,$00,$00,$02,$06,$0E,$1A,$02,$06,$0E,$1A
; data region $380911-$380911 (unused): bank 1C0 $8911: byte +$12 of the frame record at $88FF (entry $38 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $1E
; data region $380912-$380922 (sprite): bank 1C0: sprite record at $88FF (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$FE,$FA,$0A,$01,$FE,$12,$0A,$01,$06,$FA,$0B,$01,$06,$12,$0B
    .byte $01
B1C0_8923:
; data region $380923-$380934 (table): bank 1C0: sprite record at $8923 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00
    .addr B1C0_8A3F             ; 8927
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $380935-$380935 (unused): bank 1C0 $8935: byte +$12 of the frame record at $8923 (entry $39 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $1E
; data region $380936-$38093E (sprite): bank 1C0: sprite record at $8923 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$0A,$01,$06,$FA,$0B,$01
B1C0_893F:
; data region $38093F-$380950 (table): bank 1C0: sprite record at $893F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00
    .addr B1C0_8A3F             ; 8943
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $380951-$380951 (unused): bank 1C0 $8951: byte +$12 of the frame record at $893F (entry $3A of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $1E
; data region $380952-$38095A (sprite): bank 1C0: sprite record at $893F (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$0C,$01,$06,$FA,$0D,$01
B1C0_895B:
; data region $38095B-$38096C (table): bank 1C0: sprite record at $895B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00
    .addr B1C0_8A3F             ; 895F
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $38096D-$38096D (unused): bank 1C0 $896D: byte +$12 of the frame record at $895B (entry $3B of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $1E
; data region $38096E-$380976 (sprite): bank 1C0: sprite record at $895B (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$0E,$01,$06,$FA,$0F,$01
B1C0_8977:
; data region $380977-$380988 (table): bank 1C0: sprite record at $8977 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00
    .addr B1C0_8A3F             ; 897B
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $380989-$380989 (unused): bank 1C0 $8989: byte +$12 of the frame record at $8977 (entry $3C of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $1E
; data region $38098A-$380992 (sprite): bank 1C0: sprite record at $8977 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$10,$01,$06,$FA,$11,$01
B1C0_8993:
; data region $380993-$3809A4 (table): bank 1C0: sprite record at $8993 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00
    .addr B1C0_8A3F             ; 8997
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $3809A5-$3809A5 (unused): bank 1C0 $89A5: byte +$12 of the frame record at $8993 (entry $3D of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $1E
; data region $3809A6-$3809AE (sprite): bank 1C0: sprite record at $8993 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$12,$01,$06,$FA,$13,$01
B1C0_89AF:
; data region $3809AF-$3809C0 (table): bank 1C0: sprite record at $89AF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00
    .addr B1C0_8A3F             ; 89B3
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $3809C1-$3809C1 (unused): bank 1C0 $89C1: byte +$12 of the frame record at $89AF (entry $3E of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $1E
; data region $3809C2-$3809CA (sprite): bank 1C0: sprite record at $89AF (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$14,$01,$06,$FA,$15,$01
B1C0_89CB:
; data region $3809CB-$3809DC (table): bank 1C0: sprite record at $89CB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00
    .addr B1C0_8A3F             ; 89CF
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $3809DD-$3809DD (unused): bank 1C0 $89DD: byte +$12 of the frame record at $89CB (entry $3F of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $1E
; data region $3809DE-$3809E6 (sprite): bank 1C0: sprite record at $89CB (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$16,$01,$06,$FA,$17,$01
B1C0_89E7:
; data region $3809E7-$3809F8 (table): bank 1C0: sprite record at $89E7 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00
    .addr B1C0_8A3F             ; 89EB
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $3809F9-$3809F9 (unused): bank 1C0 $89F9: byte +$12 of the frame record at $89E7 (entry $40 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $1E
; data region $3809FA-$380A02 (sprite): bank 1C0: sprite record at $89E7 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$18,$01,$06,$FA,$19,$01
B1C0_8A03:
; data region $380A03-$380A14 (table): bank 1C0: sprite record at $8A03 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00
    .addr B1C0_8A3F             ; 8A07
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $380A15-$380A15 (unused): bank 1C0 $8A15: byte +$12 of the frame record at $8A03 (entry $41 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $1E
; data region $380A16-$380A1E (sprite): bank 1C0: sprite record at $8A03 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$1A,$01,$06,$FA,$1B,$01
B1C0_8A1F:
; data region $380A1F-$380A30 (table): bank 1C0: sprite record at $8A1F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $6B,$00,$00,$00
    .addr B1C0_8A3F             ; 8A23
    .byte $00,$00,$00,$00,$02,$06,$0E,$02,$02,$06,$0E,$02
; data region $380A31-$380A31 (unused): bank 1C0 $8A31: byte +$12 of the frame record at $8A1F (entry $42 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F5CF)
    .byte $1E
; data region $380A32-$380A3A (sprite): bank 1C0: sprite record at $8A1F (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$FE,$FA,$1C,$01,$06,$FA,$1D,$01
B1C0_8A3B:
; data region $380A3B-$380A3B (palette): bank 1C0: colour 0 of the 16-colour sprite palette at $8A3B that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $23
; data region $380A3C-$380A46 (palette): bank 1C0: palette data copied to the palette buffer by SetObjectPalettes (15 bytes from pointer+1), pointer(s) $8A3B, $8A3F, $8A43 in the headers of record(s) $8863, $8897, $88CB, $88FF, $8923, $893F ...
    .byte $07,$26,$36
B1C0_8A3F:
    .byte $23,$0D,$17,$20
B1C0_8A43:
    .incbin "baserom.bin", $380A43, $15BD   ; never accessed in recorded play
