; Paddle Ball -- bank $0D0, file $1A0000-$1A1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 905, graphics 0, untouched 7287
.segment "BANK_0D0"

; data region $1A0000-$1A0000 (unused): bank 0D0 $8000: bank ID byte, the bank's number in the game's numbering ($00; the code maps this bank with LDA #$00 / STA Addr8000Bank, e.g. at $CE20, and the sound bank 0DC that starts with $0C with LDA #$0C at $FC10); nothing reads it
    .byte $00
B0D0_8001:
    .addr B0D0_806F             ; 8001
    .addr B0D0_8087             ; 8003
    .addr B0D0_809F             ; 8005
; data region $1A0007-$1A006E (table): bank 0D0: sprite record pointer table read by DrawSpriteByIndex ($8001 + index * 2) with this bank at $8000, 55 words up to the first record at $806F (some entries read in recorded play)
    .addr B0D0_80B7             ; 8007
    .addr B0D0_80CF             ; 8009
    .addr B0D0_80E7             ; 800B
    .addr B0D0_80FF             ; 800D
    .addr B0D0_8117             ; 800F
    .addr B0D0_812F             ; 8011
    .addr B0D0_8147             ; 8013
    .addr B0D0_815F             ; 8015
    .addr B0D0_8177             ; 8017
    .addr B0D0_818F             ; 8019
    .addr B0D0_81A7             ; 801B
    .addr B0D0_81BF             ; 801D
    .addr B0D0_81D7             ; 801F
    .addr B0D0_81EF             ; 8021
    .addr B0D0_8207             ; 8023
    .addr B0D0_821F             ; 8025
    .addr B0D0_8237             ; 8027
    .addr B0D0_824F             ; 8029
    .addr B0D0_8277             ; 802B
    .addr B0D0_829B             ; 802D
    .addr B0D0_82C7             ; 802F
    .addr B0D0_82FB             ; 8031
    .addr B0D0_8337             ; 8033
    .addr B0D0_834F             ; 8035
    .addr B0D0_8367             ; 8037
    .addr B0D0_837F             ; 8039
    .addr B0D0_8397             ; 803B
    .addr B0D0_83AF             ; 803D
    .addr B0D0_83C7             ; 803F
    .addr B0D0_83DF             ; 8041
    .addr B0D0_83F7             ; 8043
    .addr B0D0_840F             ; 8045
    .addr B0D0_8427             ; 8047
    .addr B0D0_843F             ; 8049
    .addr B0D0_8457             ; 804B
    .addr B0D0_846F             ; 804D
    .addr B0D0_8487             ; 804F
    .addr B0D0_849F             ; 8051
    .addr B0D0_84B7             ; 8053
    .addr B0D0_84CF             ; 8055
    .addr B0D0_84E7             ; 8057
    .addr B0D0_84FF             ; 8059
    .addr B0D0_852B             ; 805B
    .addr B0D0_8557             ; 805D
    .addr B0D0_857B             ; 805F
    .addr B0D0_85BF             ; 8061
    .addr B0D0_85D7             ; 8063
    .addr B0D0_8607             ; 8065
    .addr B0D0_863B             ; 8067
    .addr B0D0_8667             ; 8069
    .addr B0D0_86BB             ; 806B
    .addr B0D0_8717             ; 806D
B0D0_806F:
; data region $1A006F-$1A0080 (table): bank 0D0: sprite record at $806F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8071
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0081-$1A0081 (unused): bank 0D0 $8081: byte +$12 ($88) of the frame record at $806F (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$00,$00
B0D0_8087:
; data region $1A0087-$1A0098 (table): bank 0D0: sprite record at $8087 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8089
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0099-$1A0099 (unused): bank 0D0 $8099: byte +$12 ($88) of the frame record at $8087 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$01,$00
B0D0_809F:
; data region $1A009F-$1A00B0 (table): bank 0D0: sprite record at $809F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 80A1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A00B1-$1A00B1 (unused): bank 0D0 $80B1: byte +$12 ($88) of the frame record at $809F (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$00,$C0
B0D0_80B7:
; data region $1A00B7-$1A00C8 (table): bank 0D0: sprite record at $80B7 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 80B9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A00C9-$1A00C9 (unused): bank 0D0 $80C9: byte +$12 ($88) of the frame record at $80B7 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A00CA-$1A00CE (sprite): bank 0D0: sprite record at $80B7 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$01,$C0
B0D0_80CF:
; data region $1A00CF-$1A00E0 (table): bank 0D0: sprite record at $80CF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 80D1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A00E1-$1A00E1 (unused): bank 0D0 $80E1: byte +$12 ($88) of the frame record at $80CF (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$02,$00
B0D0_80E7:
; data region $1A00E7-$1A00F8 (table): bank 0D0: sprite record at $80E7 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 80E9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A00F9-$1A00F9 (unused): bank 0D0 $80F9: byte +$12 ($88) of the frame record at $80E7 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$03,$00
B0D0_80FF:
; data region $1A00FF-$1A0110 (table): bank 0D0: sprite record at $80FF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
B0D0_8101:
    .addr B0D0_872F             ; 8101
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0111-$1A0111 (unused): bank 0D0 $8111: byte +$12 ($88) of the frame record at $80FF (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$02,$C0
B0D0_8117:
; data region $1A0117-$1A0128 (table): bank 0D0: sprite record at $8117 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8119
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0129-$1A0129 (unused): bank 0D0 $8129: byte +$12 ($88) of the frame record at $8117 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A012A-$1A012E (sprite): bank 0D0: sprite record at $8117 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$03,$C0
B0D0_812F:
; data region $1A012F-$1A0140 (table): bank 0D0: sprite record at $812F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8131
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0141-$1A0141 (unused): bank 0D0 $8141: byte +$12 ($88) of the frame record at $812F (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A0142-$1A0146 (sprite): bank 0D0: sprite record at $812F (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$04,$00
B0D0_8147:
; data region $1A0147-$1A0158 (table): bank 0D0: sprite record at $8147 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8149
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0159-$1A0159 (unused): bank 0D0 $8159: byte +$12 ($88) of the frame record at $8147 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A015A-$1A015E (sprite): bank 0D0: sprite record at $8147 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$05,$00
B0D0_815F:
; data region $1A015F-$1A0170 (table): bank 0D0: sprite record at $815F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8161
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0171-$1A0171 (unused): bank 0D0 $8171: byte +$12 ($88) of the frame record at $815F (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A0172-$1A0176 (sprite): bank 0D0: sprite record at $815F (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$04,$C0
B0D0_8177:
; data region $1A0177-$1A0188 (table): bank 0D0: sprite record at $8177 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8179
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0189-$1A0189 (unused): bank 0D0 $8189: byte +$12 ($88) of the frame record at $8177 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A018A-$1A018E (sprite): bank 0D0: sprite record at $8177 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$05,$C0
B0D0_818F:
; data region $1A018F-$1A01A0 (table): bank 0D0: sprite record at $818F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8191
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A01A1-$1A01A1 (unused): bank 0D0 $81A1: byte +$12 ($88) of the frame record at $818F (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$06,$00
B0D0_81A7:
; data region $1A01A7-$1A01B8 (table): bank 0D0: sprite record at $81A7 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 81A9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A01B9-$1A01B9 (unused): bank 0D0 $81B9: byte +$12 ($88) of the frame record at $81A7 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$07,$00
B0D0_81BF:
; data region $1A01BF-$1A01D0 (table): bank 0D0: sprite record at $81BF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 81C1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A01D1-$1A01D1 (unused): bank 0D0 $81D1: byte +$12 ($88) of the frame record at $81BF (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$06,$C0
B0D0_81D7:
; data region $1A01D7-$1A01E8 (table): bank 0D0: sprite record at $81D7 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 81D9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A01E9-$1A01E9 (unused): bank 0D0 $81E9: byte +$12 ($88) of the frame record at $81D7 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A01EA-$1A01EE (sprite): bank 0D0: sprite record at $81D7 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$07,$C0
B0D0_81EF:
; data region $1A01EF-$1A0200 (table): bank 0D0: sprite record at $81EF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 81F1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0201-$1A0201 (unused): bank 0D0 $8201: byte +$12 ($88) of the frame record at $81EF (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A0202-$1A0206 (sprite): bank 0D0: sprite record at $81EF (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$08,$00
B0D0_8207:
; data region $1A0207-$1A020D (table): bank 0D0: sprite record at $8207 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8209
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$88,$01
    .byte $FC,$FC,$09,$00
B0D0_821F:
    .byte $00,$00
    .addr B0D0_872F             ; 8221
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$88,$01
    .byte $FC,$FC,$08,$C0
B0D0_8237:
; data region $1A0237-$1A0248 (table): bank 0D0: sprite record at $8237 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8239
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0249-$1A0249 (unused): bank 0D0 $8249: byte +$12 ($88) of the frame record at $8237 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A024A-$1A024E (sprite): bank 0D0: sprite record at $8237 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$09,$C0
B0D0_824F:
; data region $1A024F-$1A0260 (table): bank 0D0: sprite record at $824F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8251
    .byte $00,$00,$00,$00,$00,$00,$04,$14,$04,$14,$04,$14,$04,$14
; data region $1A0261-$1A0261 (unused): bank 0D0 $8261: byte +$12 ($88) of the frame record at $824F (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$05,$FC,$EC,$0A,$00,$FC,$F4,$0B,$00,$FC,$FC,$0C,$00,$FC,$04
    .byte $0B,$00,$FC,$0C,$0A,$00
B0D0_8277:
; data region $1A0277-$1A0288 (table): bank 0D0: sprite record at $8277 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8279
    .byte $00,$00,$00,$00,$00,$00,$05,$07,$0B,$09,$05,$07,$0B,$09
; data region $1A0289-$1A0289 (unused): bank 0D0 $8289: byte +$12 ($88) of the frame record at $8277 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$04,$FB,$F9,$0D,$00,$FB,$01,$0E,$00,$03,$F9,$0F,$00,$03,$01
    .byte $10,$00
B0D0_829B:
; data region $1A029B-$1A02AC (table): bank 0D0: sprite record at $829B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 829D
    .byte $00,$00,$00,$00,$00,$00,$06,$08,$0A,$10,$06,$08,$0A,$10
; data region $1A02AD-$1A02AD (unused): bank 0D0 $82AD: byte +$12 ($88) of the frame record at $829B (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$06,$FA,$F8,$11,$00,$FA,$00,$12,$00,$FA,$08,$13,$00,$02,$F8
    .byte $14,$00,$02,$00,$15,$00,$02,$08,$16,$00
B0D0_82C7:
; data region $1A02C7-$1A02D8 (table): bank 0D0: sprite record at $82C7 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 82C9
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$10,$0C,$08,$0C,$10,$0C
; data region $1A02D9-$1A02D9 (unused): bank 0D0 $82D9: byte +$12 ($88) of the frame record at $82C7 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$08,$F8,$F4,$17,$00,$F8,$FC,$18,$00,$F8,$04,$17,$40,$00,$F4
    .byte $19,$00,$00,$04,$19,$40,$08,$F4,$1A,$00,$08,$FC,$18,$00,$08,$04
    .byte $1A,$40
B0D0_82FB:
; data region $1A02FB-$1A0309 (table): bank 0D0: sprite record at $82FB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 82FD
    .byte $00,$00,$00,$00,$00,$00,$09,$0C,$0F,$14,$09,$0C,$0F,$14,$88,$0A
    .byte $F7,$F4,$1B,$00,$F7,$FC,$1C,$00,$F7,$04,$1D,$00,$F7,$0C,$1E,$00
    .byte $FF,$F4,$1F,$00,$FF,$04,$1E,$40,$FF,$0C,$20,$00,$07,$F4,$21,$00
    .byte $07,$FC,$22,$00,$07,$04,$23,$00
B0D0_8337:
; data region $1A0337-$1A0348 (table): bank 0D0: sprite record at $8337 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8339
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0349-$1A0349 (unused): bank 0D0 $8349: byte +$12 ($88) of the frame record at $8337 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$24,$00
B0D0_834F:
; data region $1A034F-$1A0360 (table): bank 0D0: sprite record at $834F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8351
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0361-$1A0361 (unused): bank 0D0 $8361: byte +$12 ($88) of the frame record at $834F (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$25,$00
B0D0_8367:
; data region $1A0367-$1A0378 (table): bank 0D0: sprite record at $8367 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8369
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0379-$1A0379 (unused): bank 0D0 $8379: byte +$12 ($88) of the frame record at $8367 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$26,$00
B0D0_837F:
; data region $1A037F-$1A0390 (table): bank 0D0: sprite record at $837F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8381
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0391-$1A0391 (unused): bank 0D0 $8391: byte +$12 ($88) of the frame record at $837F (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$27,$00
B0D0_8397:
; data region $1A0397-$1A03A8 (table): bank 0D0: sprite record at $8397 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8399
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A03A9-$1A03A9 (unused): bank 0D0 $83A9: byte +$12 ($88) of the frame record at $8397 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$28,$00
B0D0_83AF:
; data region $1A03AF-$1A03C0 (table): bank 0D0: sprite record at $83AF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 83B1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A03C1-$1A03C1 (unused): bank 0D0 $83C1: byte +$12 ($88) of the frame record at $83AF (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$29,$00
B0D0_83C7:
; data region $1A03C7-$1A03D8 (table): bank 0D0: sprite record at $83C7 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 83C9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A03D9-$1A03D9 (unused): bank 0D0 $83D9: byte +$12 ($88) of the frame record at $83C7 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$2A,$00
B0D0_83DF:
; data region $1A03DF-$1A03F0 (table): bank 0D0: sprite record at $83DF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 83E1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A03F1-$1A03F1 (unused): bank 0D0 $83F1: byte +$12 ($88) of the frame record at $83DF (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$2B,$00
B0D0_83F7:
; data region $1A03F7-$1A0408 (table): bank 0D0: sprite record at $83F7 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 83F9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0409-$1A0409 (unused): bank 0D0 $8409: byte +$12 ($88) of the frame record at $83F7 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$2C,$00
B0D0_840F:
; data region $1A040F-$1A0420 (table): bank 0D0: sprite record at $840F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8411
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0421-$1A0421 (unused): bank 0D0 $8421: byte +$12 ($88) of the frame record at $840F (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$2D,$00
B0D0_8427:
; data region $1A0427-$1A0438 (table): bank 0D0: sprite record at $8427 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8429
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0439-$1A0439 (unused): bank 0D0 $8439: byte +$12 ($88) of the frame record at $8427 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$2E,$00
B0D0_843F:
; data region $1A043F-$1A0450 (table): bank 0D0: sprite record at $843F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8441
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0451-$1A0451 (unused): bank 0D0 $8451: byte +$12 ($88) of the frame record at $843F (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A0452-$1A0456 (sprite): bank 0D0: sprite record at $843F (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$2F,$00
B0D0_8457:
; data region $1A0457-$1A0468 (table): bank 0D0: sprite record at $8457 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8459
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0469-$1A0469 (unused): bank 0D0 $8469: byte +$12 ($88) of the frame record at $8457 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A046A-$1A046E (sprite): bank 0D0: sprite record at $8457 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$30,$00
B0D0_846F:
; data region $1A046F-$1A0480 (table): bank 0D0: sprite record at $846F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8471
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0481-$1A0481 (unused): bank 0D0 $8481: byte +$12 ($88) of the frame record at $846F (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A0482-$1A0486 (sprite): bank 0D0: sprite record at $846F (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$31,$00
B0D0_8487:
; data region $1A0487-$1A0498 (table): bank 0D0: sprite record at $8487 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8489
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0499-$1A0499 (unused): bank 0D0 $8499: byte +$12 ($88) of the frame record at $8487 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A049A-$1A049E (sprite): bank 0D0: sprite record at $8487 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$32,$00
B0D0_849F:
; data region $1A049F-$1A04B0 (table): bank 0D0: sprite record at $849F header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 84A1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A04B1-$1A04B1 (unused): bank 0D0 $84B1: byte +$12 ($88) of the frame record at $849F (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A04B2-$1A04B6 (sprite): bank 0D0: sprite record at $849F (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$33,$00
B0D0_84B7:
; data region $1A04B7-$1A04C8 (table): bank 0D0: sprite record at $84B7 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 84B9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A04C9-$1A04C9 (unused): bank 0D0 $84C9: byte +$12 ($88) of the frame record at $84B7 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A04CA-$1A04CE (sprite): bank 0D0: sprite record at $84B7 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$34,$00
B0D0_84CF:
; data region $1A04CF-$1A04E0 (table): bank 0D0: sprite record at $84CF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 84D1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A04E1-$1A04E1 (unused): bank 0D0 $84E1: byte +$12 ($88) of the frame record at $84CF (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A04E2-$1A04E6 (sprite): bank 0D0: sprite record at $84CF (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$35,$00
B0D0_84E7:
; data region $1A04E7-$1A04F8 (table): bank 0D0: sprite record at $84E7 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 84E9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A04F9-$1A04F9 (unused): bank 0D0 $84F9: byte +$12 ($88) of the frame record at $84E7 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$36,$00
B0D0_84FF:
; data region $1A04FF-$1A0510 (table): bank 0D0: sprite record at $84FF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8501
    .byte $00,$00,$00,$00,$00,$00,$0F,$0D,$09,$0B,$0F,$0D,$09,$0B
; data region $1A0511-$1A0511 (unused): bank 0D0 $8511: byte +$12 ($88) of the frame record at $84FF (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A0512-$1A052A (sprite): bank 0D0: sprite record at $84FF (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $06,$F1,$F3,$37,$00,$F1,$FB,$38,$00,$F9,$F3,$39,$00,$F9,$FB,$3A
    .byte $00,$F9,$03,$3B,$00,$01,$FB,$3C,$00
B0D0_852B:
; data region $1A052B-$1A053C (table): bank 0D0: sprite record at $852B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 852D
    .byte $00,$00,$00,$00,$00,$00,$0F,$03,$09,$15,$0F,$03,$09,$15
; data region $1A053D-$1A053D (unused): bank 0D0 $853D: byte +$12 ($88) of the frame record at $852B (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A053E-$1A0556 (sprite): bank 0D0: sprite record at $852B (pointer table at $8001): count byte at +$13 and 6 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $06,$F1,$FD,$3D,$00,$F1,$05,$3E,$00,$F1,$0D,$3F,$00,$F9,$FD,$00
    .byte $04,$F9,$05,$01,$04,$01,$FD,$02,$04
B0D0_8557:
; data region $1A0557-$1A0568 (table): bank 0D0: sprite record at $8557 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8559
    .byte $00,$00,$00,$00,$00,$00,$04,$10,$04,$10,$04,$10,$04,$10
; data region $1A0569-$1A0569 (unused): bank 0D0 $8569: byte +$12 ($88) of the frame record at $8557 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$04,$FC,$F0,$03,$04,$FC,$F8,$04,$04,$FC,$00,$05,$04,$FC,$08
    .byte $06,$04
B0D0_857B:
; data region $1A057B-$1A058C (table): bank 0D0: sprite record at $857B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 857D
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18
; data region $1A058D-$1A058D (unused): bank 0D0 $858D: byte +$12 ($88) of the frame record at $857B (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A058E-$1A05BE (sprite): bank 0D0: sprite record at $857B (pointer table at $8001): count byte at +$13 and 12 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $0C,$F8,$E8,$07,$04,$F8,$F0,$08,$04,$F8,$F8,$09,$04,$F8,$00,$0A
    .byte $04,$F8,$08,$0B,$04,$F8,$10,$0C,$04,$00,$E8,$0D,$04,$00,$F0,$0E
    .byte $04,$00,$F8,$0F,$04,$00,$00,$10,$04,$00,$08,$11,$04,$00,$10,$12
    .byte $04
B0D0_85BF:
; data region $1A05BF-$1A05D0 (table): bank 0D0: sprite record at $85BF header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 85C1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A05D1-$1A05D1 (unused): bank 0D0 $85D1: byte +$12 ($88) of the frame record at $85BF (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$01,$FC,$FC,$13,$04
B0D0_85D7:
; data region $1A05D7-$1A05E8 (table): bank 0D0: sprite record at $85D7 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 85D9
    .byte $00,$00,$00,$00,$00,$00,$0F,$10,$09,$08,$0F,$10,$09,$08
; data region $1A05E9-$1A05E9 (unused): bank 0D0 $85E9: byte +$12 ($88) of the frame record at $85D7 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$07,$F1,$F0,$14,$04,$F1,$F8,$15,$04,$F9,$F0,$16,$04,$F9,$F8
    .byte $17,$04,$F9,$00,$18,$04,$01,$F8,$19,$04,$01,$00,$1A,$04
B0D0_8607:
    .byte $00,$00
    .addr B0D0_872F             ; 8609
    .byte $00,$00,$00,$00,$00,$00,$0F,$04,$09,$14,$0F,$04
; data region $1A0617-$1A0618 (table): bank 0D0: sprite record at $8607 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $09,$14
; data region $1A0619-$1A0619 (unused): bank 0D0 $8619: byte +$12 ($88) of the frame record at $8607 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$08,$F1,$FC,$1B,$04,$F1,$04,$1C,$04,$F1,$0C,$1D,$04,$F9,$FC
    .byte $1E,$04,$F9,$04,$1F,$04,$F9,$0C,$20,$04,$01,$FC,$21,$04,$01,$04
    .byte $20,$04
B0D0_863B:
; data region $1A063B-$1A064C (table): bank 0D0: sprite record at $863B header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 863D
    .byte $00,$00,$00,$00,$00,$00,$12,$06,$06,$0A,$12,$06,$06,$0A
; data region $1A064D-$1A064D (unused): bank 0D0 $864D: byte +$12 ($88) of the frame record at $863B (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$06,$EE,$FA,$22,$04,$EE,$02,$23,$04,$F6,$FA,$24,$04,$F6,$02
    .byte $25,$04,$FE,$FA,$26,$04,$FE,$02,$27,$04
B0D0_8667:
; data region $1A0667-$1A0678 (table): bank 0D0: sprite record at $8667 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8669
    .byte $00,$00,$00,$00,$00,$00,$08,$24,$08,$24,$08,$24,$08,$24
; data region $1A0679-$1A0679 (unused): bank 0D0 $8679: byte +$12 ($88) of the frame record at $8667 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$10,$F8,$DC,$28,$04,$F8,$E4,$29,$04,$F8,$EC,$2A,$04,$F8,$F4
    .byte $2B,$04,$F8,$04,$29,$04,$F8,$0C,$2C,$04,$F8,$14,$2B,$04,$F8,$1C
    .byte $2D,$04,$00,$DC,$2E,$04,$00,$E4,$2F,$04,$00,$EC,$30,$04,$00,$F4
    .byte $31,$04,$00,$04,$32,$04,$00,$0C,$33,$04,$00,$14,$31,$04,$00,$1C
    .byte $34,$04
B0D0_86BB:
; data region $1A06BB-$1A06CC (table): bank 0D0: sprite record at $86BB header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 86BD
    .byte $00,$00,$00,$00,$00,$00,$0C,$20,$0C,$20,$0C,$20,$0C,$20
; data region $1A06CD-$1A06CD (unused): bank 0D0 $86CD: byte +$12 ($88) of the frame record at $86BB (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88,$12,$F4,$E0,$35,$04,$F4,$E8,$36,$04,$FC,$E0,$37,$04,$FC,$E8
    .byte $38,$04,$FC,$F0,$39,$04,$FC,$F8,$3A,$04,$FC,$00,$3B,$04,$FC,$08
    .byte $3C,$04,$FC,$10,$3D,$04,$FC,$18,$3E,$04,$04,$E0,$3F,$04,$04,$E8
    .byte $00,$08,$04,$F0,$01,$08,$04,$F8,$02,$08,$04,$00,$03,$08,$04,$08
    .byte $04,$08,$04,$10,$05,$08,$04,$18,$06,$08
B0D0_8717:
; data region $1A0717-$1A0728 (table): bank 0D0: sprite record at $8717 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0D0_872F             ; 8719
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04
; data region $1A0729-$1A0729 (unused): bank 0D0 $8729: byte +$12 ($88) of the frame record at $8717 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F96E)
    .byte $88
; data region $1A072A-$1A072E (sprite): bank 0D0: sprite record at $8717 (pointer table at $8001): count byte at +$13 and 1 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $01,$FC,$FC,$07,$08
B0D0_872F:
    .incbin "baserom.bin", $1A072F, $18D1   ; 1% read by CPU
