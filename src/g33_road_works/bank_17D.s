; Road Works -- bank $17D, file $2FA000-$2FBFFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 1744, graphics 0, untouched 4379
.segment "BANK_17D"

; data region $2FA000-$2FA000 (unused): bank 17D $8000: bank number byte $05 (LDA #$05 / STA Addr8000Bank at $B167 and $D9DD map this sound bank); nothing reads the byte
    .byte $05
B17D_8001:
    .addr B17D_8021             ; 8001
    .addr B17D_8045             ; 8003
; data region $2FA005-$2FA020 (table): bank 17D: sprite record pointer table read by DrawSpriteByIndex ($8001 + index * 2) with this bank at $8000, 16 words up to the first record at $8021 (some entries read in recorded play)
    .addr B17D_8069             ; 8005
    .addr B17D_808D             ; 8007
    .addr B17D_80B1             ; 8009
    .addr B17D_80D5             ; 800B
    .addr B17D_80F9             ; 800D
    .addr B17D_811D             ; 800F
    .addr B17D_8141             ; 8011
    .addr B17D_8165             ; 8013
    .addr B17D_8189             ; 8015
    .addr B17D_81AD             ; 8017
    .addr B17D_81DD             ; 8019
    .addr B17D_8211             ; 801B
    .addr B17D_8245             ; 801D
    .addr B17D_826D             ; 801F
B17D_8021:
; data region $2FA021-$2FA032 (table): bank 17D: sprite record at $8021 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 8023
    .byte $00,$00,$00,$00,$00,$00,$06,$0C,$00,$0C,$06,$09,$0A,$07
; data region $2FA033-$2FA033 (unused): bank 17D $8033: byte +$12 of the sprite frame record $8021 (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37,$04,$FA,$F7,$00,$00,$FA,$FF,$01,$00,$02,$F7,$02,$00,$02,$FF
    .byte $03,$00
B17D_8045:
; data region $2FA045-$2FA056 (table): bank 17D: sprite record at $8045 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 8047
    .byte $00,$00,$00,$00,$00,$00,$06,$0C,$00,$0C,$06,$09,$0A,$07
; data region $2FA057-$2FA057 (unused): bank 17D $8057: byte +$12 of the sprite frame record $8045 (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37,$04,$FA,$F7,$04,$00,$FA,$FF,$05,$00,$02,$F7,$00,$00,$02,$FF
    .byte $06,$00
B17D_8069:
; data region $2FA069-$2FA07A (table): bank 17D: sprite record at $8069 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 806B
    .byte $00,$00,$00,$00,$00,$00,$06,$0C,$00,$0C,$06,$09,$0A,$07
; data region $2FA07B-$2FA07B (unused): bank 17D $807B: byte +$12 of the sprite frame record $8069 (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37
; data region $2FA07C-$2FA08C (sprite): bank 17D: sprite record at $8069 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$FA,$F7,$07,$00,$FA,$FF,$08,$00,$02,$F7,$09,$00,$02,$FF,$0A
    .byte $00
B17D_808D:
; data region $2FA08D-$2FA09E (table): bank 17D: sprite record at $808D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 808F
    .byte $00,$00,$00,$00,$00,$00,$06,$0C,$00,$0C,$06,$09,$0A,$07
; data region $2FA09F-$2FA09F (unused): bank 17D $809F: byte +$12 of the sprite frame record $808D (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37
; data region $2FA0A0-$2FA0B0 (sprite): bank 17D: sprite record at $808D (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$FA,$F7,$05,$00,$FA,$FF,$0B,$00,$02,$F7,$0C,$00,$02,$FF,$0D
    .byte $00
B17D_80B1:
; data region $2FA0B1-$2FA0C2 (table): bank 17D: sprite record at $80B1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 80B3
    .byte $00,$00,$00,$00,$00,$00,$06,$0C,$00,$0C,$06,$09,$0A,$07
; data region $2FA0C3-$2FA0C3 (unused): bank 17D $80C3: byte +$12 of the sprite frame record $80B1 (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37,$04,$FA,$F7,$05,$00,$FA,$FF,$05,$00,$02,$F7,$09,$40,$02,$FF
    .byte $03,$00
B17D_80D5:
; data region $2FA0D5-$2FA0E6 (table): bank 17D: sprite record at $80D5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 80D7
    .byte $00,$00,$00,$00,$00,$00,$06,$0C,$00,$0C,$06,$09,$0A,$07
; data region $2FA0E7-$2FA0E7 (unused): bank 17D $80E7: byte +$12 of the sprite frame record $80D5 (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37,$04,$FA,$F7,$00,$00,$FA,$FF,$08,$80,$02,$F7,$00,$00,$02,$FF
    .byte $0D,$00
B17D_80F9:
; data region $2FA0F9-$2FA0FF (table): bank 17D: sprite record at $80F9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 80FB
    .byte $00,$00,$00,$00
B17D_8101:
    .byte $00
B17D_8102:
    .byte $00,$0D,$0C,$00,$0C,$0D,$02,$03,$0E,$37,$04,$F3,$FE,$0E,$00,$F3
    .byte $06,$0F,$00,$FB,$FE,$10,$00,$FB,$06,$11,$00
B17D_811D:
; data region $2FA11D-$2FA12E (table): bank 17D: sprite record at $811D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 811F
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$00,$0C,$08,$08,$08,$08
; data region $2FA12F-$2FA12F (unused): bank 17D $812F: byte +$12 of the sprite frame record $811D (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37,$04,$F8,$F8,$12,$00,$F8,$00,$13,$00,$00,$F8,$14,$00,$00,$00
    .byte $15,$00
B17D_8141:
; data region $2FA141-$2FA152 (table): bank 17D: sprite record at $8141 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 8143
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$00,$0C,$08,$08,$08,$08
; data region $2FA153-$2FA153 (unused): bank 17D $8153: byte +$12 of the sprite frame record $8141 (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37
; data region $2FA154-$2FA164 (sprite): bank 17D: sprite record at $8141 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$13,$40,$F8,$00,$12,$40,$00,$F8,$15,$40,$00,$00,$14
    .byte $40
B17D_8165:
; data region $2FA165-$2FA176 (table): bank 17D: sprite record at $8165 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 8167
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$00,$0C,$08,$08,$08,$08
; data region $2FA177-$2FA177 (unused): bank 17D $8177: byte +$12 of the sprite frame record $8165 (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37
; data region $2FA178-$2FA188 (sprite): bank 17D: sprite record at $8165 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$16,$00,$F8,$00,$16,$40,$00,$F8,$17,$00,$00,$00,$17
    .byte $40
B17D_8189:
; data region $2FA189-$2FA19A (table): bank 17D: sprite record at $8189 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 818B
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$00,$0C,$08,$08,$08,$08
; data region $2FA19B-$2FA19B (unused): bank 17D $819B: byte +$12 of the sprite frame record $8189 (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37
; data region $2FA19C-$2FA1AC (sprite): bank 17D: sprite record at $8189 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$17,$80,$F8,$00,$17,$C0,$00,$F8,$16,$80,$00,$00,$16
    .byte $C0
B17D_81AD:
; data region $2FA1AD-$2FA1BE (table): bank 17D: sprite record at $81AD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 81AF
    .byte $00,$00,$00,$00,$00,$00,$0D,$0C,$00,$0C,$0D,$0A,$0B,$0E
; data region $2FA1BF-$2FA1BF (unused): bank 17D $81BF: byte +$12 of the sprite frame record $81AD (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37,$07,$F3,$FE,$18,$00,$FB,$F6,$19,$00,$FB,$FE,$1A,$00,$FB,$06
    .byte $1B,$00,$03,$F6,$1C,$00,$03,$FE,$1D,$00,$03,$06,$1E,$00
B17D_81DD:
; data region $2FA1DD-$2FA1EE (table): bank 17D: sprite record at $81DD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 81DF
    .byte $00,$00,$00,$00,$00,$00,$0D,$0C,$00,$0C,$0D,$0A,$0B,$0E
; data region $2FA1EF-$2FA1EF (unused): bank 17D $81EF: byte +$12 of the sprite frame record $81DD (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37,$08,$F3,$FE,$1F,$00,$F3,$06,$20,$00,$FB,$F6,$19,$00,$FB,$FE
    .byte $21,$00,$FB,$06,$1B,$00,$03,$F6,$1C,$00,$03,$FE,$22,$00,$03,$06
    .byte $23,$00
B17D_8211:
; data region $2FA211-$2FA222 (table): bank 17D: sprite record at $8211 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 8213
    .byte $00,$00,$00,$00,$00,$00,$0D,$0C,$00,$0C,$0D,$0A,$0B,$0E
; data region $2FA223-$2FA223 (unused): bank 17D $8223: byte +$12 of the sprite frame record $8211 (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37,$08,$F3,$FE,$24,$00,$F3,$06,$25,$00,$FB,$F6,$19,$00,$FB,$FE
    .byte $1A,$00,$FB,$06,$1B,$00,$03,$F6,$1C,$00,$03,$FE,$26,$00,$03,$06
    .byte $27,$00
B17D_8245:
; data region $2FA245-$2FA256 (table): bank 17D: sprite record at $8245 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 8247
    .byte $00,$00,$00,$00,$00,$00,$04,$0C,$00,$0C,$04,$00,$04,$28
; data region $2FA257-$2FA257 (unused): bank 17D $8257: byte +$12 of the sprite frame record $8245 (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37
; data region $2FA258-$2FA26C (sprite): bank 17D: sprite record at $8245 (pointer table at $8001): count byte at +$13 and 5 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $05,$FC,$00,$28,$00,$FC,$08,$29,$00,$FC,$10,$2A,$00,$FC,$18,$2B
    .byte $00,$FC,$20,$2C,$00
B17D_826D:
; data region $2FA26D-$2FA27E (table): bank 17D: sprite record at $826D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B17D_82C1             ; 826F
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$00,$0C,$08,$20,$08,$20
; data region $2FA27F-$2FA27F (unused): bank 17D $827F: byte +$12 of the sprite frame record $826D (an entry of the frame table $8001), the one header byte no routine reads: SetObjectChrBanks reads +0/+1, SetObjectPalettes +2..+9 (loop ends at CPY #$0A, $F209), SetObjectHitbox +$0A..+$11 (LDY #$0A and seven INY from $F0BF) and DrawSpriteRecord starts at the count +$13 (LDY #$13 at $F213)
    .byte $37
; data region $2FA280-$2FA2C0 (sprite): bank 17D: sprite record at $826D (pointer table at $8001): count byte at +$13 and 16 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $10,$F8,$E0,$2D,$00,$F8,$E8,$2E,$00,$F8,$F0,$2F,$00,$F8,$F8,$30
    .byte $00,$F8,$00,$31,$00,$F8,$08,$32,$00,$F8,$10,$2E,$00,$F8,$18,$2D
    .byte $40,$00,$E0,$2D,$80,$00,$E8,$2E,$80,$00,$F0,$33,$00,$00,$F8,$34
    .byte $00,$00,$00,$35,$00,$00,$08,$36,$00,$00,$10,$2E,$80,$00,$18,$2D
    .byte $C0
B17D_82C1:
    .byte $14,$0E,$17,$38,$14,$0E,$00,$20,$14,$0E,$18,$28,$14,$0E,$28,$31
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
StopAllChannels:
; clears the sound number of the six channels ($0407-$040C) and $046A, then falls into SilenceApu
    LDA #$00                    ; 8301
    STX SndPtr                  ; 8303
    TAX                         ; 8305
B17D_8306:
    STA SndChanSound,X          ; 8306
    INX                         ; 8309
    CPX #$06                    ; 830A
    BCC B17D_8306               ; 830C
    STA SndFrameDivider         ; 830E
    LDX SndPtr                  ; 8311
SilenceApu:
; $4015 = $0B then $0F, triangle linear 0, square 1/2 and noise volume $30, both sweeps $7F
    LDA #$0B                    ; 8313
    STA SND_CHN                 ; 8315
    LDA #$00                    ; 8318
    STA TRI_LINEAR              ; 831A
    LDA #$0F                    ; 831D
    STA SND_CHN                 ; 831F
    LDA #$30                    ; 8322
    STA SQ1_VOL                 ; 8324
    JSR DelayAfterApuWrite      ; 8327
    STA SQ2_VOL                 ; 832A
    JSR DelayAfterApuWrite      ; 832D
    STA NOISE_VOL               ; 8330
    JSR DelayAfterApuWrite      ; 8333
    LDA #$7F                    ; 8336
    JSR DelayAfterApuWrite      ; 8338
    STA SQ1_SWEEP               ; 833B
    JSR DelayAfterApuWrite      ; 833E
    STA SQ2_SWEEP               ; 8341
    RTS                         ; 8344
StartSound:
; A = sound number ($045E); numbers $28 and up stop all channels first; header from the table at $93CC sets each listed channel's data pointer $0425/$042B if its priority allows
    STA SndCurSound             ; 8345
    CMP #$37                    ; 8348
    BCC B17D_834F               ; 834A
    JMP PlayDmcSample           ; 834C
B17D_834F:
    CMP #$28                    ; 834F
    BCC B17D_8356               ; 8351
    JSR StopAllChannels         ; 8353
B17D_8356:
    JMP StartSoundTracks        ; 8356
StartSoundTracks:
; sound $045E through the table at $93CC: for each channel in its header that the sound outranks ($0407,X), sets the data pointer $0425/$042B and resets the channel (StartSound runs into it through a JMP to the next address, $8356)
    STX SndScratch              ; 8359
    STY SndScratch+1            ; 835B
    LDA SndCurSound             ; 835D
    ASL A                       ; 8360
    TAY                         ; 8361
    LDA B17D_93CC,Y             ; 8362
    STA SndHeaderPtr            ; 8365
    INY                         ; 8367
    LDA B17D_93CC,Y             ; 8368
    STA SndHeaderPtr+1          ; 836B
    LDY #$00                    ; 836D
    LDA (SndHeaderPtr),Y        ; 836F
    STA SndTrackCount           ; 8371
B17D_8373:
    INY                         ; 8373
    LDA (SndHeaderPtr),Y        ; 8374
    TAX                         ; 8376
    LDA SndCurSound             ; 8377
    CMP SndChanSound,X          ; 837A
    BCS B17D_8384               ; 837D
    INY                         ; 837F
; data region $2FA380-$2FA383 (code): bank 17D $8380-$8384: reached from the not-taken side of BCS $837D
    INY                         ; 8380
    JMP B17D_83EA               ; 8381
B17D_8384:
    INY                         ; 8384
    LDA (SndHeaderPtr),Y        ; 8385
    STA SndStreamLo,X           ; 8387
    STA SndTrackPtr             ; 838A
    INY                         ; 838C
    LDA (SndHeaderPtr),Y        ; 838D
    STA SndStreamHi,X           ; 838F
    STA SndTrackPtr+1           ; 8392
    LDA #$00                    ; 8394
    STA SndLoopCount,X          ; 8396
    LDA #$01                    ; 8399
    STA SndNoteTimer,X          ; 839B
    CPX #$03                    ; 839E
    BEQ B17D_83CE               ; 83A0
    LDA #$F8                    ; 83A2
    STA SndPeriodHiLast,X       ; 83A4
    CPX #$05                    ; 83A7
    BEQ B17D_83CE               ; 83A9
    LDA #$00                    ; 83AB
    STA SndChanMode,X           ; 83AD
    STA SndVolumeLimit,X        ; 83B0
    STA SndPeriodOffset,X       ; 83B3
    CPX #$04                    ; 83B6
    BEQ B17D_83CE               ; 83B8
    STA SndTranspose,X          ; 83BA
    CPX #$02                    ; 83BD
    BEQ B17D_83CE               ; 83BF
    STA SndAltDuty,X            ; 83C1
    LDA #$01                    ; 83C4
    STA SndPitchEnvDelay,X      ; 83C6
    LDA #$80                    ; 83C9
    STA SndEchoMode,X           ; 83CB
B17D_83CE:
    STY SndPtr                  ; 83CE
    LDY #$00                    ; 83D0
    LDA (SndTrackPtr),Y         ; 83D2
    INY                         ; 83D4
    CMP #$10                    ; 83D5
    BCC B17D_83DE               ; 83D7
    CPX #$04                    ; 83D9
    BEQ B17D_83DE               ; 83DB
    DEY                         ; 83DD
B17D_83DE:
    TYA                         ; 83DE
    STA SndChanFlags,X          ; 83DF
    LDY SndPtr                  ; 83E2
    LDA SndCurSound             ; 83E4
    STA SndChanSound,X          ; 83E7
B17D_83EA:
    DEC SndTrackCount           ; 83EA
    BMI B17D_83F1               ; 83EC
    JMP B17D_8373               ; 83EE
B17D_83F1:
    LDX SndScratch              ; 83F1
    LDY SndScratch+1            ; 83F3
    RTS                         ; 83F5
; data region $2FA3F6-$2FA40C (unused): code: bank 17D $83F6-$840C, the sound driver routine $83F6 up to the opcode of LDY #$00 (its end is the region at $2FA40D): STA $045D / CMP #$00 / BEQ $8400 / JMP $8313 / LDA $040B / BNE $8411 / LDA $0407 / BEQ $8411 / LDX #$00 / LDY #$00 (ApplySoundMute in the games that run it, the same instructions as Fungi's $80F6 with $05xx variables); its only caller is the JSR $83F6 at $8460 in the uncalled driver entry $8442 (see $2FA442), and the word $83F6 occurs nowhere else in banks 178-17F; the CPU-read flags on $83F6 and $840C are discarded reads (after the RTS at $83F5; the taken branch at $84F0 that crosses into the next page reads $840C)
    .byte $8D,$5D,$04,$C9,$00,$F0,$03,$4C,$13,$83,$AD,$0B,$04,$D0,$0C,$AD
    .byte $07,$04,$F0,$07,$A2,$00,$A0
; data region $2FA40D-$2FA411 (unused): code: the operand of LDY #0 at $840C, JSR $841C, RTS: the end of the sound-driver routine $83F6 (ApplySoundMute in other games); its only caller is the JSR $83F6 at $8460 inside the uncalled driver entry $8442
    .byte $00,$20,$1C,$84,$60
B17D_8412:
    LDA #$30                    ; 8412
    STA SQ1_VOL,X               ; 8414
    JSR DelayAfterApuWrite      ; 8417
    BNE B17D_842E               ; 841A
RewriteSquareRegisters:
; writes a square's volume (WriteChannelVolume) and period ($04A9, $0455) again, or volume $30 if the channel is muted ($0413 & $41 or $0469)
    LDA SndChanFlags,X          ; 841C
    AND #$41                    ; 841F
    ORA SndMuteFlag             ; 8421
    BNE B17D_8412               ; 8424
    LDA SndChanVolume,X         ; 8426
    JSR WriteChannelVolume      ; 8429
    LDX #$00                    ; 842C
B17D_842E:
    LDA SndPeriodLoLast,X       ; 842E
    STA SQ1_LO,Y                ; 8431
    JSR DelayAfterApuWrite      ; 8434
    LDA SndPeriodHiLast,X       ; 8437
    ORA #$08                    ; 843A
    STA SQ1_HI,Y                ; 843C
    JMP DelayAfterApuWrite      ; 843F
; data region $2FA442-$2FA462 (unused): code: sound-driver entry $8442 (frame-skip counter $04BC/$04C2 and JSR $83F6 when $0452 differs from $04BB) that falls into UpdateSoundChannels $8463; nothing calls or jumps to $8442 (no JSR/JMP operand, word or immediate pair in banks 178-17F); the game calls $8463 directly (the same code as Quick Shot's $8142)
    .byte $AD,$6A,$04,$F0,$11,$EE,$70,$04,$AD,$70,$04,$CD,$6A,$04,$D0,$06
    .byte $A9,$00,$8D,$70,$04,$60,$AD,$00,$04,$CD,$69,$04,$F0,$03,$20,$F6
    .byte $83
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for every channel whose sound number $0407,X is not zero; Y = its APU register offset
    LDX #$00                    ; 8463
    LDY #$00                    ; 8465
B17D_8467:
    STX SndCurChannel           ; 8467
    STY SndCurRegOffset         ; 846A
    LDA SndChanSound,X          ; 846D
    BEQ B17D_8475               ; 8470
    JSR UpdateSoundChannel      ; 8472
B17D_8475:
    INX                         ; 8475
    CPX #$06                    ; 8476
    BEQ B17D_8481               ; 8478
    LDA B17D_90C7,X             ; 847A
    TAY                         ; 847D
    JMP B17D_8467               ; 847E
B17D_8481:
    RTS                         ; 8481
UpdateSoundChannel:
; counts down the note length $0401,X; when it runs out reads the next commands from the channel pointer $0425/$042B, else steps the envelope
    JSR SelectSoundStubY        ; 8482
    LDA SndMuteFlag             ; 8485
    BEQ B17D_8491               ; 8488
    LDA SndChanSound,X          ; 848A
    CMP #$27                    ; 848D
    BNE B17D_8481               ; 848F
B17D_8491:
    DEC SndNoteTimer,X          ; 8491
    BNE B17D_84A8               ; 8494
    LDY #$00                    ; 8496
    LDA SndStreamLo,X           ; 8498
    STA SndStreamPtr            ; 849B
    LDA SndStreamHi,X           ; 849D
    STA SndStreamPtr+1          ; 84A0
    LDA SndChanFlags,X          ; 84A2
    JMP ReadChannelCommands     ; 84A5
B17D_84A8:
    CPX #$02                    ; 84A8
    BEQ B17D_851D               ; 84AA
    BCS B17D_8481               ; 84AC
    LDA SndChanFlags,X          ; 84AE
    AND #$41                    ; 84B1
    BNE B17D_8481               ; 84B3
    LDA SndEchoMode,X           ; 84B5
    BMI B17D_84DE               ; 84B8
    LDA SndChanTempo,X          ; 84BA
    STA SndPtr                  ; 84BD
    LDA SndEchoMode,X           ; 84BF
    AND #$10                    ; 84C2
    BEQ B17D_84CB               ; 84C4
    LDA SndPtr                  ; 84C6
    ASL A                       ; 84C8
    STA SndPtr                  ; 84C9
B17D_84CB:
    LDA SndNoteTimer,X          ; 84CB
B17D_84CE:
    SEC                         ; 84CE
    SBC SndPtr                  ; 84CF
    BEQ B17D_850D               ; 84D1
    BCS B17D_84CE               ; 84D3
B17D_84D5:
    LDA SndChanFlags,X          ; 84D5
    AND #$06                    ; 84D8
    CMP #$06                    ; 84DA
    BEQ B17D_84ED               ; 84DC
B17D_84DE:
    LDA SndChanMode,X           ; 84DE
    AND #$10                    ; 84E1
    BEQ B17D_84ED               ; 84E3
    DEC SndPitchEnvDelay,X      ; 84E5
    BNE B17D_84ED               ; 84E8
    INC SndPitchEnvDelay,X      ; 84EA
B17D_84ED:
    DEC SndVolEnvDelay,X        ; 84ED
    BNE B17D_850C               ; 84F0
    INC SndVolEnvDelay,X        ; 84F2
    JSR CheckNoteRelease        ; 84F5
    LDA SndChanFlags,X          ; 84F8
    AND #$06                    ; 84FB
    TAY                         ; 84FD
    LDA B17D_90CD,Y             ; 84FE
    STA SndPtr                  ; 8501
    INY                         ; 8503
    LDA B17D_90CD,Y             ; 8504
    STA SndPtr+1                ; 8507
    JMP (SndPtr)                ; 8509
B17D_850C:
    RTS                         ; 850C
B17D_850D:
    LDA SndNotePeriodLo,X       ; 850D
    STA SndPeriod               ; 8510
    LDA SndNotePeriodHi,X       ; 8512
    STA SndPeriod+1             ; 8515
    JSR StorePeriodHistory      ; 8517
    JMP B17D_84D5               ; 851A
B17D_851D:
    INC SndTriangleTick         ; 851D
    LDA SndTriangleTick         ; 8520
    AND #$40                    ; 8523
    BNE B17D_8548               ; 8525
    LDA SndTriangleTick         ; 8527
    AND #$0F                    ; 852A
    BNE B17D_8548               ; 852C
    LDA SndNoteLevel,X          ; 852E
    BEQ B17D_8548               ; 8531
    CMP #$80                    ; 8533
    BCS B17D_8548               ; 8535
    LDA SndTriLinear            ; 8537
    SEC                         ; 853A
    SBC #$40                    ; 853B
    BCC B17D_8548               ; 853D
    STA SndTriLinear            ; 853F
    STA TRI_LINEAR              ; 8542
    JSR DelayAfterApuWrite      ; 8545
B17D_8548:
    RTS                         ; 8548
StepVolumeEnvelope:
; envelope $0497,X (table at $9145), position $049B,X: high nibble = duration $0499, low nibble - fade $04BF = volume; $FB-$FF loop/end codes
    LDA SndVolEnvelope,X        ; 8549
    ASL A                       ; 854C
    TAY                         ; 854D
    LDA B17D_9145,Y             ; 854E
    STA SndPtr                  ; 8551
    INY                         ; 8553
    LDA B17D_9145,Y             ; 8554
    STA SndPtr+1                ; 8557
B17D_8559:
    LDA SndVolEnvStep,X         ; 8559
    TAY                         ; 855C
    LDA (SndPtr),Y              ; 855D
    CMP #$FB                    ; 855F
    BCS B17D_85BE               ; 8561
    CMP #$10                    ; 8563
    BCC B17D_856E               ; 8565
    LSR A                       ; 8567
    LSR A                       ; 8568
    LSR A                       ; 8569
    LSR A                       ; 856A
    STA SndVolEnvDelay,X        ; 856B
B17D_856E:
    INC SndVolEnvStep,X         ; 856E
    LDA (SndPtr),Y              ; 8571
    AND #$0F                    ; 8573
    BEQ SetChannelVolume        ; 8575
    SEC                         ; 8577
    SBC SndVolumeDrop,X         ; 8578
    BCC B17D_8581               ; 857B
    BEQ B17D_8581               ; 857D
    BNE SetChannelVolume        ; 857F
B17D_8581:
    LDA #$01                    ; 8581
SetChannelVolume:
; A -> $045B,X, then WriteChannelVolume
    STA SndChanVolume,X         ; 8583
WriteChannelVolume:
; volume minus attenuation $046D,X (at least 1), OR duty $0467,X, to the channel's APU volume register
    ORA SndChanVolume,X         ; 8586
    BEQ B17D_8593               ; 8589
    SEC                         ; 858B
    SBC SndVolumeLimit,X        ; 858C
    BCC B17D_85B0               ; 858F
    BEQ B17D_85B0               ; 8591
B17D_8593:
    STA SndPtr                  ; 8593
    LDA SndChanMode,X           ; 8595
    AND #$20                    ; 8598
    BNE B17D_85B4               ; 859A
    LDA SndPtr                  ; 859C
    ORA SndChanDuty,X           ; 859E
B17D_85A1:
    JSR GetApuRegOffset         ; 85A1
    BCS B17D_85AC               ; 85A4
    STA SQ1_VOL,X               ; 85A6
    JSR DelayAfterApuWrite      ; 85A9
B17D_85AC:
    LDX SndCurChannel           ; 85AC
    RTS                         ; 85AF
B17D_85B0:
    LDA #$01                    ; 85B0
    BNE B17D_8593               ; 85B2
B17D_85B4:
    LDA SndAltDuty,X            ; 85B4
    AND #$F0                    ; 85B7
    ORA SndPtr                  ; 85B9
    JMP B17D_85A1               ; 85BB
B17D_85BE:
    CMP #$FE                    ; 85BE
    BEQ B17D_85D0               ; 85C0
    BCS B17D_8643               ; 85C2
    INC SndVolEnvStep,X         ; 85C4
    LDA SndVolEnvStep,X         ; 85C7
    STA SndVolEnvLoopStep,X     ; 85CA
    JMP B17D_8559               ; 85CD
B17D_85D0:
    INY                         ; 85D0
    INC SndVolEnvLoopCount,X    ; 85D1
    LDA (SndPtr),Y              ; 85D4
    CMP SndVolEnvLoopCount,X    ; 85D6
    BNE B17D_85EC               ; 85D9
    LDA #$00                    ; 85DB
    STA SndVolEnvLoopCount,X    ; 85DD
    STA SndVolEnvLoopStep,X     ; 85E0
    INC SndVolEnvStep,X         ; 85E3
    INC SndVolEnvStep,X         ; 85E6
    JMP B17D_8559               ; 85E9
B17D_85EC:
    LDA SndVolEnvLoopStep,X     ; 85EC
    STA SndVolEnvStep,X         ; 85EF
    JMP B17D_8559               ; 85F2
B17D_85F5:
; data region $2FA5F5-$2FA608 (code): sound driver code, reached from the jump tables at $90CD, $90D5, $90E1, $8CF3 or from decoded driver code by branches and calls
    DEC SndVolEnvStep,X         ; 85F5
    BMI B17D_8643               ; 85F8
    DEC SndChanVolume,X         ; 85FA
    BMI B17D_8605               ; 85FD
    LDA SndChanVolume,X         ; 85FF
    JMP SetChannelVolume        ; 8602
B17D_8605:
    INC SndChanVolume,X         ; 8605
    RTS                         ; 8608
B17D_8609:
    LDA SndChanFlags,X          ; 8609
    AND #$02                    ; 860C
    BNE B17D_865A               ; 860E
CheckNoteRelease:
; once the note length left $0401,X drops below the release point $04A1,X sets bits 1-2 of the channel flags $0413,X
    LDA SndChanFlags,X          ; 8610
    AND #$06                    ; 8613
    CMP #$06                    ; 8615
    BEQ B17D_864D               ; 8617
    LDA SndNoteTimer,X          ; 8619
    CMP SndReleaseTime,X        ; 861C
    BCS B17D_864D               ; 861F
    LDA SndChanFlags,X          ; 8621
    ORA #$06                    ; 8624
    STA SndChanFlags,X          ; 8626
    LDA SndAltDuty,X            ; 8629
    AND #$0C                    ; 862C
    BNE B17D_864E               ; 862E
    JMP SetAltDutyFlagFromBit1  ; 8630
SetAltDutyFlagFromBit1:
; sets $0472,X bit 5 when bit 1 of $04B9,X is set
    LDA SndAltDuty,X            ; 8633
    AND #$02                    ; 8636
    BEQ B17D_8642               ; 8638
    LDA SndChanMode,X           ; 863A
    ORA #$20                    ; 863D
    STA SndChanMode,X           ; 863F
B17D_8642:
    RTS                         ; 8642
B17D_8643:
    LDA SndChanFlags,X          ; 8643
    ORA #$04                    ; 8646
    AND #$FD                    ; 8648
    STA SndChanFlags,X          ; 864A
B17D_864D:
    RTS                         ; 864D
B17D_864E:
    LSR A                       ; 864E
    LSR A                       ; 864F
    STA SndPtr                  ; 8650
    JSR SetAltDutyFlagFromBit1  ; 8652
    LDA SndPtr                  ; 8655
    JMP SetChannelVolume        ; 8657
B17D_865A:
    LDA SndEchoMode,X           ; 865A
    BMI B17D_8689               ; 865D
    STY SndPtr                  ; 865F
    LDA SndEchoMode,X           ; 8661
    AND #$0F                    ; 8664
    STA SndScratch              ; 8666
    LDA SndPeriodHistIndex,X    ; 8668
    SEC                         ; 866B
    SBC #$01                    ; 866C
    AND #$03                    ; 866E
    SEC                         ; 8670
    SBC SndScratch              ; 8671
    AND #$03                    ; 8673
    CPX #$01                    ; 8675
    BNE B17D_867B               ; 8677
    ORA #$04                    ; 8679
B17D_867B:
    TAY                         ; 867B
    LDA SndPeriodHistLo,Y       ; 867C
    STA SndPeriod               ; 867F
    LDA SndPeriodHistHi,Y       ; 8681
    STA SndPeriod+1             ; 8684
    JSR WriteChannelPeriodRegs  ; 8686
B17D_8689:
    LDA SndAltDuty,X            ; 8689
    AND #$0C                    ; 868C
    BNE B17D_864D               ; 868E
    LDA SndVolEnvelope,X        ; 8690
    BMI B17D_86BA               ; 8693
    LDA SndVolEnvStep,X         ; 8695
    BMI B17D_86BA               ; 8698
    DEC SndFadeTimer,X          ; 869A
    BEQ B17D_86A2               ; 869D
    JMP StepVolumeEnvelope      ; 869F
B17D_86A2:
    INC SndVolumeDrop,X         ; 86A2
    LDA SndVolumeDrop,X         ; 86A5
    CMP #$10                    ; 86A8
    BCC B17D_86B1               ; 86AA
    LDA #$0F                    ; 86AC
    STA SndVolumeDrop,X         ; 86AE
B17D_86B1:
    LDA SndFadeRate,X           ; 86B1
    STA SndFadeTimer,X          ; 86B4
    JMP StepVolumeEnvelope      ; 86B7
B17D_86BA:
    DEC SndFadeTimer,X          ; 86BA
    BNE B17D_864D               ; 86BD
    LDA SndFadeRate,X           ; 86BF
    STA SndFadeTimer,X          ; 86C2
    DEC SndChanVolume,X         ; 86C5
    BMI B17D_86D3               ; 86C8
    LDA #$01                    ; 86CA
    CMP SndChanVolume,X         ; 86CC
    BEQ B17D_86D3               ; 86CF
    BCS B17D_86D9               ; 86D1
B17D_86D3:
    LDA SndChanVolume,X         ; 86D3
    JMP WriteChannelVolume      ; 86D6
B17D_86D9:
    INC SndChanVolume,X         ; 86D9
    RTS                         ; 86DC
UpdatePitchEnvelope:
; pitch envelope $04B1,X (table $9145) at step $04B3,X, scaled by $04AF,X (ScalePitchStep), added to or subtracted from the period $0491/$0494,X
; data region $2FA6DD-$2FA7A5 (code): bank 17D $86DD-$87A6: reached from the not-taken side of BEQ $8AC0
    LDA SndPitchEnvelope,X      ; 86DD
    ASL A                       ; 86E0
    TAY                         ; 86E1
    LDA B17D_9145,Y             ; 86E2
    STA SndPtr                  ; 86E5
    INY                         ; 86E7
    LDA B17D_9145,Y             ; 86E8
    STA SndPtr+1                ; 86EB
    LDA SndPitchEnvStep,X       ; 86ED
    TAY                         ; 86F0
    LDA (SndPtr),Y              ; 86F1
    CMP #$FB                    ; 86F3
    BCS B17D_8769               ; 86F5
    CMP #$10                    ; 86F7
    BCC B17D_8702               ; 86F9
    LSR A                       ; 86FB
    LSR A                       ; 86FC
    LSR A                       ; 86FD
    LSR A                       ; 86FE
    STA SndPitchEnvDelay,X      ; 86FF
B17D_8702:
    INC SndPitchEnvStep,X       ; 8702
    LDA (SndPtr),Y              ; 8705
    AND #$0F                    ; 8707
    STA SndPtr                  ; 8709
    CMP #$08                    ; 870B
    BCS B17D_8716               ; 870D
    JSR ScalePitchStep          ; 870F
    JSR AddPitchStep            ; 8712
    RTS                         ; 8715
B17D_8716:
    LDA #$10                    ; 8716
    SEC                         ; 8718
    SBC SndPtr                  ; 8719
    STA SndPtr                  ; 871B
    JSR ScalePitchStep          ; 871D
    JSR SubtractPitchStep       ; 8720
    RTS                         ; 8723
ScalePitchStep:
; $F2 = $F2 times $04AF,X
    LDA SndPitchEnvScale,X      ; 8724
    TAX                         ; 8727
    LDA SndPtr                  ; 8728
B17D_872A:
    DEX                         ; 872A
    BEQ B17D_8733               ; 872B
    CLC                         ; 872D
    ADC SndPtr                  ; 872E
    JMP B17D_872A               ; 8730
B17D_8733:
    LDX SndCurChannel           ; 8733
    STA SndPtr                  ; 8736
    RTS                         ; 8738
AddPitchStep:
; $FC/$FD = period $0491/$0494,X + A
    CLC                         ; 8739
    ADC SndNotePeriodLo,X       ; 873A
    STA SndPeriod               ; 873D
    BCC B17D_8749               ; 873F
    LDA SndNotePeriodHi,X       ; 8741
    STA SndPeriod+1             ; 8744
    INC SndPeriod+1             ; 8746
    RTS                         ; 8748
B17D_8749:
    LDA SndNotePeriodHi,X       ; 8749
    STA SndPeriod+1             ; 874C
    RTS                         ; 874E
SubtractPitchStep:
; $FC/$FD = period $0491/$0494,X - $F2
    LDA SndNotePeriodLo,X       ; 874F
    SEC                         ; 8752
    SBC SndPtr                  ; 8753
    BCS B17D_8761               ; 8755
    STA SndPeriod               ; 8757
    LDA SndNotePeriodHi,X       ; 8759
    STA SndPeriod+1             ; 875C
    DEC SndPeriod+1             ; 875E
    RTS                         ; 8760
B17D_8761:
    STA SndPeriod               ; 8761
    LDA SndNotePeriodHi,X       ; 8763
    STA SndPeriod+1             ; 8766
    RTS                         ; 8768
B17D_8769:
    CMP #$FE                    ; 8769
    BEQ B17D_877B               ; 876B
    BCS B17D_87A0               ; 876D
    INC SndPitchEnvStep,X       ; 876F
    LDA SndPitchEnvStep,X       ; 8772
    STA SndPitchEnvLoopStep,X   ; 8775
    JMP UpdatePitchEnvelope     ; 8778
B17D_877B:
    INY                         ; 877B
    INC SndPitchEnvLoopCount,X  ; 877C
    LDA (SndPtr),Y              ; 877F
    CMP SndPitchEnvLoopCount,X  ; 8781
    BNE B17D_8797               ; 8784
    LDA #$00                    ; 8786
    STA SndPitchEnvLoopCount,X  ; 8788
    STA SndPitchEnvLoopStep,X   ; 878B
    INC SndPitchEnvStep,X       ; 878E
    INC SndPitchEnvStep,X       ; 8791
    JMP UpdatePitchEnvelope     ; 8794
B17D_8797:
    LDA SndPitchEnvLoopStep,X   ; 8797
    STA SndPitchEnvStep,X       ; 879A
    JMP UpdatePitchEnvelope     ; 879D
B17D_87A0:
    LDA #$FF                    ; 87A0
    STA SndPitchEnvDelay,X      ; 87A2
    RTS                         ; 87A5
ReadChannelCommands:
; channel flags $0413,X bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0; data at ($F0),Y
    LSR A                       ; 87A6
    BCC ParseCommandsFormat0    ; 87A7
    JMP ParseCommandsFormat1    ; 87A9
ParseCommandsFormat0:
; channel data with $0413 bit 0 clear: $C0-$FF commands through the table at $90E1, other bytes are notes
    LDA SndCurChannel           ; 87AC
    CMP #$03                    ; 87AF
    BEQ B17D_87D9               ; 87B1
    LDA (SndStreamPtr),Y        ; 87B3
    AND #$F0                    ; 87B5
    CMP #$C0                    ; 87B7
    BCS B17D_87BE               ; 87B9
    JMP StartChannelNote        ; 87BB
B17D_87BE:
    AND #$30                    ; 87BE
    LSR A                       ; 87C0
    LSR A                       ; 87C1
    LSR A                       ; 87C2
    TAX                         ; 87C3
    LDA B17D_90E1,X             ; 87C4
    STA SndPtr                  ; 87C7
    INX                         ; 87C9
    LDA B17D_90E1,X             ; 87CA
    STA SndPtr+1                ; 87CD
    LDX SndCurChannel           ; 87CF
    LDA (SndStreamPtr),Y        ; 87D2
    AND #$0F                    ; 87D4
    JMP (SndPtr)                ; 87D6
B17D_87D9:
    LDA (SndStreamPtr),Y        ; 87D9
    AND #$F0                    ; 87DB
    CMP #$F0                    ; 87DD
    BNE B17D_87EF               ; 87DF
    LDA (SndStreamPtr),Y        ; 87E1
    AND #$0F                    ; 87E3
    CMP #$0B                    ; 87E5
    BCS B17D_87EC               ; 87E7
    JMP SetNoteLengthFromData   ; 87E9
B17D_87EC:
    JMP RunFlowCommand          ; 87EC
B17D_87EF:
    CMP #$E0                    ; 87EF
    BEQ B17D_8835               ; 87F1
    CMP #$D0                    ; 87F3
    BEQ B17D_87FA               ; 87F5
    JMP SetNoteLengthFromData   ; 87F7
B17D_87FA:
    LDA (SndStreamPtr),Y        ; 87FA
    AND #$0F                    ; 87FC
    STA SndChanTempo,X          ; 87FE
    LDA SndChanFlags,X          ; 8801
    AND #$7F                    ; 8804
    STA SndChanFlags,X          ; 8806
    INY                         ; 8809
    JMP B17D_87D9               ; 880A
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA (SndStreamPtr),Y        ; 880D
    LSR A                       ; 880F
; data region $2FA810-$2FA810 (code): bank 17D $8810: the second of the four LSR A after LDA ($F0),Y at $880D in the sound driver (high nibble of a stream byte, then CMP #$0F at $8813); $880D is reached by the JMP $880D at $8BA1 and the code falls through $880F into this byte and the code region at $2FA811; its CPU-read flag alone is the discarded read of the taken branch at $88EB (page crossing)
    LSR A                       ; 8810
; data region $2FA811-$2FA82D (code): sound driver code, reached from the jump tables at $90CD, $90D5, $90E1, $8CF3 or from decoded driver code by branches and calls
    LSR A                       ; 8811
    LSR A                       ; 8812
    CMP #$0F                    ; 8813
    BNE B17D_881D               ; 8815
    LDA #$0F                    ; 8817
    STA SND_CHN                 ; 8819
    RTS                         ; 881C
B17D_881D:
    CMP #$0C                    ; 881D
    BNE B17D_8822               ; 881F
    RTS                         ; 8821
B17D_8822:
    TAX                         ; 8822
    LDA SndChanFlags+3          ; 8823
    BMI B17D_8860               ; 8826
    LDA B17D_90BB,X             ; 8828
    LDX SndCurChannel           ; 882B
; data region $2FA82E-$2FA834 (code): bank 17D $882E-$8835: reached from the fall-through of LDX $882B
    CMP #$37                    ; 882E
    BCS PlayDmcSample           ; 8830
    JMP PlayDrumSound           ; 8832
B17D_8835:
    LDA SndChanFlags,X          ; 8835
    ORA #$80                    ; 8838
    STA SndChanFlags,X          ; 883A
    LDA (SndStreamPtr),Y        ; 883D
    AND #$0F                    ; 883F
    CMP #$04                    ; 8841
    BNE B17D_884E               ; 8843
    LDA #$03                    ; 8845
    STA SndDrumKitOffset        ; 8847
B17D_884A:
    INY                         ; 884A
    JMP B17D_87D9               ; 884B
B17D_884E:
    CMP #$03                    ; 884E
    BNE B17D_8857               ; 8850
    LDA #$0F                    ; 8852
    STA SndDrumKitOffset        ; 8854
B17D_8857:
    BNE B17D_884A               ; 8857
    LDA #$1B                    ; 8859
    STA SndDrumKitOffset        ; 885B
    BNE B17D_884A               ; 885E
B17D_8860:
    TXA                         ; 8860
    CLC                         ; 8861
    ADC SndDrumKitOffset        ; 8862
    BNE B17D_8870               ; 8865
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 8867
    SBC #$35                    ; 8868
    STA SndCurSound             ; 886A
    LDA SndCurSound             ; 886D
B17D_8870:
    ASL A                       ; 8870
    ASL A                       ; 8871
    TAX                         ; 8872
    LDA #$0F                    ; 8873
    STA SND_CHN                 ; 8875
    LDA B17D_930F,X             ; 8878
    STA DMC_FREQ                ; 887B
    LDA B17D_9310,X             ; 887E
    STA DMC_RAW                 ; 8881
    LDA B17D_9311,X             ; 8884
    STA DMC_START               ; 8887
    LDA B17D_9312,X             ; 888A
    STA DMC_LEN                 ; 888D
    LDA #$1F                    ; 8890
    STA SND_CHN                 ; 8892
    LDX #$03                    ; 8895
    RTS                         ; 8897
ParseCommandsFormat1:
; channel data with $0413 bit 0 set: $F0-$FA notes, $FB-$FF flow commands (RunFlowCommand), high nibble 0 sets length/duty/sweep
    LDA (SndStreamPtr),Y        ; 8898
    CMP #$E6                    ; 889A
    BCS B17D_88A1               ; 889C
    JMP B17D_88B6               ; 889E
B17D_88A1:
    CMP #$F0                    ; 88A1
    BCC B17D_88B2               ; 88A3
    AND #$0F                    ; 88A5
    CMP #$0B                    ; 88A7
    BCC B17D_88AE               ; 88A9
    JMP RunFlowCommand          ; 88AB
B17D_88AE:
    LDA (SndStreamPtr),Y        ; 88AE
    BNE B17D_88B6               ; 88B0
B17D_88B2:
    CPX #$05                    ; 88B2
    BEQ B17D_88B6               ; 88B4
B17D_88B6:
    AND #$F0                    ; 88B6
    CMP #$00                    ; 88B8
    BNE B17D_892F               ; 88BA
    LDA (SndStreamPtr),Y        ; 88BC
    AND #$0F                    ; 88BE
    BNE B17D_88C5               ; 88C0
    JMP B17D_892F               ; 88C2
B17D_88C5:
    STA SndChanTempo,X          ; 88C5
    LDA SndChanFlags,X          ; 88C8
    AND #$F9                    ; 88CB
    STA SndChanFlags,X          ; 88CD
    INY                         ; 88D0
    LDA (SndStreamPtr),Y        ; 88D1
    CPX #$02                    ; 88D3
    BEQ B17D_891D               ; 88D5
    CPX #$05                    ; 88D7
    BNE B17D_88E3               ; 88D9
    LDA #$30                    ; 88DB
    STA SndChanDuty,X           ; 88DD
    JMP B17D_8927               ; 88E0
B17D_88E3:
    STA SndChanDuty,X           ; 88E3
    INY                         ; 88E6
    LDA (SndStreamPtr),Y        ; 88E7
    CMP #$88                    ; 88E9
    BEQ B17D_8910               ; 88EB
    LDA SndChanFlags,X          ; 88ED
    ORA #$80                    ; 88F0
    STA SndChanFlags,X          ; 88F2
    LDA (SndStreamPtr),Y        ; 88F5
B17D_88F7:
    CPX #$04                    ; 88F7
    BNE B17D_88FE               ; 88F9
    STA SndSweepCh4             ; 88FB
B17D_88FE:
    JSR GetApuRegOffset         ; 88FE
    BCS B17D_8909               ; 8901
    STA SQ1_SWEEP,X             ; 8903
    JSR DelayAfterApuWrite      ; 8906
B17D_8909:
    LDX SndCurChannel           ; 8909
    INY                         ; 890C
B17D_890D:
    JMP ParseCommandsFormat1    ; 890D
B17D_8910:
    LDA SndChanFlags,X          ; 8910
    AND #$7F                    ; 8913
    STA SndChanFlags,X          ; 8915
    LDA #$7F                    ; 8918
    JMP B17D_88F7               ; 891A
B17D_891D:
    STA TRI_LINEAR              ; 891D
    JSR DelayAfterApuWrite      ; 8920
    INY                         ; 8923
    JMP ParseCommandsFormat1    ; 8924
B17D_8927:
    CMP #$00                    ; 8927
    BNE B17D_890D               ; 8929
    INY                         ; 892B
; data region $2FA92C-$2FA92E (code): bank 17D $892C-$892F: reached from the not-taken side of BNE $8929
    JMP ParseCommandsFormat1    ; 892C
B17D_892F:
    CPX #$05                    ; 892F
    BNE B17D_893A               ; 8931
    LDA (SndStreamPtr),Y        ; 8933
    CMP #$10                    ; 8935
    BNE B17D_893A               ; 8937
    INY                         ; 8939
B17D_893A:
    LDA SndChanTempo,X          ; 893A
    STA SndNoteTimer,X          ; 893D
    LDA (SndStreamPtr),Y        ; 8940
    CPX #$02                    ; 8942
    BEQ B17D_8969               ; 8944
    LSR A                       ; 8946
    LSR A                       ; 8947
    LSR A                       ; 8948
    LSR A                       ; 8949
    STA SndNoteLevel,X          ; 894A
    CPX #$05                    ; 894D
    BEQ B17D_895B               ; 894F
    LDA SndChanDuty,X           ; 8951
    AND #$10                    ; 8954
    BEQ B17D_8985               ; 8956
    LDA SndNoteLevel,X          ; 8958
B17D_895B:
    ORA SndChanDuty,X           ; 895B
B17D_895E:
    JSR GetApuRegOffset         ; 895E
    BCS B17D_8969               ; 8961
    STA SQ1_VOL,X               ; 8963
    JSR DelayAfterApuWrite      ; 8966
B17D_8969:
    LDX SndCurChannel           ; 8969
    LDA (SndStreamPtr),Y        ; 896C
    AND #$0F                    ; 896E
    CPX #$05                    ; 8970
    BEQ B17D_897D               ; 8972
    STA SndPeriod+1             ; 8974
    LDA (SndStreamPtr),Y        ; 8976
    BEQ B17D_897D               ; 8978
    INY                         ; 897A
    LDA (SndStreamPtr),Y        ; 897B
B17D_897D:
    STA SndPeriod               ; 897D
    JSR WriteChannelPeriod      ; 897F
    JMP AdvanceChannelPointer   ; 8982
B17D_8985:
    LDA SndChanDuty,X           ; 8985
    JMP B17D_895E               ; 8988
StartTriangleNote:
; triangle (channel 2) note: linear counter from $0463 and the command's low nibble
    LDA (SndStreamPtr),Y        ; 898B
    AND #$0F                    ; 898D
    TAX                         ; 898F
    INX                         ; 8990
    LDA #$00                    ; 8991
    STA SndTriangleTick         ; 8993
    LDA SndNoteLevel+2          ; 8996
    STA SndPtr                  ; 8999
    BEQ B17D_89B4               ; 899B
    CMP #$80                    ; 899D
    BCS B17D_89CB               ; 899F
    INC SndPtr                  ; 89A1
    LDA SndPtr                  ; 89A3
B17D_89A5:
    DEX                         ; 89A5
    BEQ B17D_89B0               ; 89A6
    CLC                         ; 89A8
    ADC SndPtr                  ; 89A9
    BCS B17D_89B4               ; 89AB
    JMP B17D_89A5               ; 89AD
B17D_89B0:
    CMP #$80                    ; 89B0
    BCC B17D_89B6               ; 89B2
B17D_89B4:
    LDA #$90                    ; 89B4
B17D_89B6:
    STA TRI_LINEAR              ; 89B6
    JSR DelayAfterApuWrite      ; 89B9
    STA SndTriLinear            ; 89BC
    LDX SndCurChannel           ; 89BF
    LDA SndChanMode,X           ; 89C2
    BPL B17D_89C8               ; 89C5
    RTS                         ; 89C7
B17D_89C8:
    JMP SetNotePeriod           ; 89C8
B17D_89CB:
    SEC                         ; 89CB
    SBC #$80                    ; 89CC
    JMP B17D_89B6               ; 89CE
B17D_89D1:
    LDA #$01                    ; 89D1
    STA SndVolEnvDelay,X        ; 89D3
    LDA SndNoteLevel,X          ; 89D6
    JSR SetChannelVolume        ; 89D9
    LDA SndVolEnvelope,X        ; 89DC
    AND #$0F                    ; 89DF
    STA SndVolEnvStep,X         ; 89E1
    LDA SndChanFlags,X          ; 89E4
    AND #$BB                    ; 89E7
    ORA #$02                    ; 89E9
    STA SndChanFlags,X          ; 89EB
    LDA SndChanMode,X           ; 89EE
    AND #$DF                    ; 89F1
    STA SndChanMode,X           ; 89F3
    JMP SetNotePeriod           ; 89F6
SetAltDutyFlagFromBit0:
; $0472,X bit 5 = bit 0 of $04B9,X
    LDA SndChanMode,X           ; 89F9
    AND #$DF                    ; 89FC
    STA SndChanMode,X           ; 89FE
    LDA SndAltDuty,X            ; 8A01
    LSR A                       ; 8A04
    BCC B17D_8A0F               ; 8A05
    LDA SndChanMode,X           ; 8A07
    ORA #$20                    ; 8A0A
    STA SndChanMode,X           ; 8A0C
B17D_8A0F:
    RTS                         ; 8A0F
B17D_8A10:
    AND #$7F                    ; 8A10
    STA SndScratch              ; 8A12
    TXA                         ; 8A14
    SEC                         ; 8A15
    SBC SndScratch              ; 8A16
    BCS B17D_8A82               ; 8A18
    SEC                         ; 8A1A
    SBC #$E8                    ; 8A1B
    TAX                         ; 8A1D
    LDA B17D_90E9,X             ; 8A1E
    STA SndPeriod               ; 8A21
    INX                         ; 8A23
    LDA B17D_90E9,X             ; 8A24
    STA SndPeriod+1             ; 8A27
    JMP B17D_8A8E               ; 8A29
StartChannelNote:
; note command: length (SetNoteLengthFromStream), envelopes reset, then SetNotePeriod; channel 2 goes to StartTriangleNote
    JSR SetNoteLengthFromData   ; 8A2C
    CPX #$02                    ; 8A2F
    BNE B17D_8A36               ; 8A31
    JMP StartTriangleNote       ; 8A33
B17D_8A36:
    JSR SetAltDutyFlagFromBit0  ; 8A36
    LDA SndVolEnvelope,X        ; 8A39
    BMI B17D_89D1               ; 8A3C
    LDA #$00                    ; 8A3E
    STA SndVolumeDrop,X         ; 8A40
    STA SndVolEnvStep,X         ; 8A43
    STA SndVolEnvLoopStep,X     ; 8A46
    STA SndVolEnvLoopCount,X    ; 8A49
    STA SndVolEnvDelay,X        ; 8A4C
    INC SndVolEnvDelay,X        ; 8A4F
    STY SndScratch              ; 8A52
    JSR StepVolumeEnvelope      ; 8A54
    LDY SndScratch              ; 8A57
    LDA SndChanFlags,X          ; 8A59
    AND #$B9                    ; 8A5C
    STA SndChanFlags,X          ; 8A5E
    LDA SndChanMode,X           ; 8A61
    AND #$DF                    ; 8A64
    STA SndChanMode,X           ; 8A66
SetNotePeriod:
; period from the note table (high nibble of the command, transposed by $048E,X) to $0491/$0494,X and the APU
    LDA (SndStreamPtr),Y        ; 8A69
    AND #$F0                    ; 8A6B
    LSR A                       ; 8A6D
    LSR A                       ; 8A6E
    LSR A                       ; 8A6F
    TAX                         ; 8A70
    TYA                         ; 8A71
    PHA                         ; 8A72
    LDY SndCurChannel           ; 8A73
    LDA SndTranspose,Y          ; 8A76
    BEQ B17D_8A83               ; 8A79
    BMI B17D_8A10               ; 8A7B
    TXA                         ; 8A7D
    CLC                         ; 8A7E
    ADC SndTranspose,Y          ; 8A7F
B17D_8A82:
    TAX                         ; 8A82
B17D_8A83:
    LDA B17D_9101,X             ; 8A83
    STA SndPeriod               ; 8A86
    INX                         ; 8A88
    LDA B17D_9101,X             ; 8A89
    STA SndPeriod+1             ; 8A8C
B17D_8A8E:
    PLA                         ; 8A8E
    TAY                         ; 8A8F
    LDX SndCurChannel           ; 8A90
    LDA SndOctave,X             ; 8A93
    TAX                         ; 8A96
B17D_8A97:
    CPX #$05                    ; 8A97
    BEQ B17D_8AA2               ; 8A99
    LSR SndPeriod+1             ; 8A9B
    ROR SndPeriod               ; 8A9D
    INX                         ; 8A9F
    BNE B17D_8A97               ; 8AA0
B17D_8AA2:
    LDX SndCurChannel           ; 8AA2
    LDA SndPeriod               ; 8AA5
    STA SndNotePeriodLo,X       ; 8AA7
    LDA SndPeriod+1             ; 8AAA
    STA SndNotePeriodHi,X       ; 8AAC
    CPX #$02                    ; 8AAF
    BEQ B17D_8ACE               ; 8AB1
    LDA SndEchoMode,X           ; 8AB3
    BMI B17D_8ABB               ; 8AB6
    JSR StorePeriodHistory      ; 8AB8
B17D_8ABB:
    LDA SndChanMode,X           ; 8ABB
    AND #$10                    ; 8ABE
    BEQ B17D_8ACE               ; 8AC0
    LDA SndPitchEnvDelaySet,X   ; 8AC2
    BNE B17D_8ACE               ; 8AC5
    TYA                         ; 8AC7
    PHA                         ; 8AC8
    JSR UpdatePitchEnvelope     ; 8AC9
    PLA                         ; 8ACC
    TAY                         ; 8ACD
B17D_8ACE:
    JSR WriteChannelPeriod      ; 8ACE
    JMP AdvanceChannelPointer   ; 8AD1
WriteChannelPeriod:
; period $FC/$FD to the channel's APU timer registers (high byte only when it changed, $0455,X); keeps the low byte in $04A9,X
    CPX #$05                    ; 8AD4
    BEQ WriteChannelPeriodRegs  ; 8AD6
    JSR ApplyPeriodOffset       ; 8AD8
    CPX #$02                    ; 8ADB
    BEQ WriteChannelPeriodRegs  ; 8ADD
    LDA SndChanMode,X           ; 8ADF
    AND #$10                    ; 8AE2
    BEQ B17D_8AEE               ; 8AE4
    LDA SndPitchEnvDelay,X      ; 8AE6
    CMP #$FF                    ; 8AE9
    BNE B17D_8AEE               ; 8AEB
    RTS                         ; 8AED
B17D_8AEE:
    LDA SndPeriod+1             ; 8AEE
    CMP SndPeriodHiLast,X       ; 8AF0
    BNE B17D_8B07               ; 8AF3
    LDA SndChanFlags,X          ; 8AF5
    AND #$81                    ; 8AF8
    CMP #$81                    ; 8AFA
    BEQ WriteChannelPeriodRegs  ; 8AFC
    LDA SndChanDuty,X           ; 8AFE
    AND #$10                    ; 8B01
    BNE B17D_8B17               ; 8B03
WriteChannelPeriodRegs:
; the second half of WriteChannelPeriod without the offset and the unchanged-high-byte test: $FD to $0455,X and SQ1_HI+X, $FC to SQ1_LO+X
    LDA SndPeriod+1             ; 8B05
B17D_8B07:
    STA SndPeriodHiLast,X       ; 8B07
    ORA #$08                    ; 8B0A
    JSR GetApuRegOffset         ; 8B0C
    BCS B17D_8B17               ; 8B0F
    STA SQ1_HI,X                ; 8B11
    JSR DelayAfterApuWrite      ; 8B14
B17D_8B17:
    LDA SndPeriod               ; 8B17
    LDX SndCurChannel           ; 8B19
    CPX #$02                    ; 8B1C
    BCS B17D_8B23               ; 8B1E
    STA SndPeriodLoLast,X       ; 8B20
B17D_8B23:
    JSR GetApuRegOffset         ; 8B23
    BCS B17D_8B2E               ; 8B26
    STA SQ1_LO,X                ; 8B28
    JSR DelayAfterApuWrite      ; 8B2B
B17D_8B2E:
    LDX SndCurChannel           ; 8B2E
    RTS                         ; 8B31
StorePeriodHistory:
; $FC/$FD into a 4-entry ring at $04C1/$04C9 (index $04BD,X; channel 1 uses the second half)
    STY SndPtr                  ; 8B32
    LDA SndPeriodHistIndex,X    ; 8B34
    CPX #$01                    ; 8B37
    BNE B17D_8B3D               ; 8B39
    ORA #$04                    ; 8B3B
B17D_8B3D:
    TAY                         ; 8B3D
    LDA SndPeriod+1             ; 8B3E
    STA SndPeriodHistHi,Y       ; 8B40
    LDA SndPeriod               ; 8B43
    STA SndPeriodHistLo,Y       ; 8B45
    LDA SndEchoMode,X           ; 8B48
    AND #$40                    ; 8B4B
    BEQ B17D_8B6A               ; 8B4D
    LDA SndEchoMode,X           ; 8B4F
    AND #$BF                    ; 8B52
    STA SndEchoMode,X           ; 8B54
    LDA #$03                    ; 8B57
    STA SndScratch              ; 8B59
B17D_8B5B:
    INY                         ; 8B5B
    LDA SndPeriod+1             ; 8B5C
    STA SndPeriodHistHi,Y       ; 8B5E
    LDA SndPeriod               ; 8B61
    STA SndPeriodHistLo,Y       ; 8B63
    DEC SndScratch              ; 8B66
    BNE B17D_8B5B               ; 8B68
B17D_8B6A:
    LDY SndPtr                  ; 8B6A
    INC SndPeriodHistIndex,X    ; 8B6C
    LDA SndPeriodHistIndex,X    ; 8B6F
    AND #$03                    ; 8B72
    STA SndPeriodHistIndex,X    ; 8B74
    RTS                         ; 8B77
ApplyPeriodOffset:
; adds the channel's signed offset $0486,X to the period $FC/$FD
    LDA SndPeriodOffset,X       ; 8B78
    STA SndPtr                  ; 8B7B
    BEQ B17D_8B90               ; 8B7D
    BPL B17D_8B91               ; 8B7F
    AND #$7F                    ; 8B81
    STA SndPtr                  ; 8B83
    LDA SndPeriod               ; 8B85
    CLC                         ; 8B87
    ADC SndPtr                  ; 8B88
    STA SndPeriod               ; 8B8A
    BCC B17D_8B90               ; 8B8C
    INC SndPeriod+1             ; 8B8E
B17D_8B90:
    RTS                         ; 8B90
B17D_8B91:
    LDA SndPeriod               ; 8B91
    SEC                         ; 8B93
    SBC SndPtr                  ; 8B94
    STA SndPeriod               ; 8B96
    BCS B17D_8B9C               ; 8B98
    DEC SndPeriod+1             ; 8B9A
B17D_8B9C:
    RTS                         ; 8B9C
B17D_8B9D:
    JSR AdvanceChannelPointer   ; 8B9D
    DEY                         ; 8BA0
    JMP PlayDrumNote            ; 8BA1
SetNoteLengthFromData:
; low nibble of ($F0),Y -> SetNoteLength
    LDA (SndStreamPtr),Y        ; 8BA4
    AND #$0F                    ; 8BA6
SetNoteLength:
; $0401,X = base length $040D,X times A (A = 0: once); squares also get the release point $04A1,X (ScaleNoteLength)
    STA SndPtr                  ; 8BA8
    BEQ B17D_8BB9               ; 8BAA
    LDA SndChanTempo,X          ; 8BAC
B17D_8BAF:
    CLC                         ; 8BAF
    ADC SndChanTempo,X          ; 8BB0
    DEC SndPtr                  ; 8BB3
    BNE B17D_8BAF               ; 8BB5
    BEQ B17D_8BBC               ; 8BB7
B17D_8BB9:
    LDA SndChanTempo,X          ; 8BB9
B17D_8BBC:
    STA SndNoteTimer,X          ; 8BBC
    CPX #$02                    ; 8BBF
    BCS B17D_8BDE               ; 8BC1
    LDA SndChanMode,X           ; 8BC3
    AND #$10                    ; 8BC6
    BEQ B17D_8BDE               ; 8BC8
    LDA SndPitchEnvDelaySet,X   ; 8BCA
    STA SndPitchEnvDelay,X      ; 8BCD
    INC SndPitchEnvDelay,X      ; 8BD0
    LDA #$00                    ; 8BD3
    STA SndPitchEnvStep,X       ; 8BD5
    STA SndPitchEnvLoopCount,X  ; 8BD8
    STA SndPitchEnvLoopStep,X   ; 8BDB
B17D_8BDE:
    CPX #$02                    ; 8BDE
    BEQ B17D_8BF4               ; 8BE0
    CPX #$03                    ; 8BE2
    BEQ B17D_8B9D               ; 8BE4
    LDA SndReleaseFraction,X    ; 8BE6
    JSR ScaleNoteLength         ; 8BE9
    STA SndReleaseTime,X        ; 8BEC
    LDA #$01                    ; 8BEF
    STA SndFadeTimer,X          ; 8BF1
B17D_8BF4:
    RTS                         ; 8BF4
ScaleNoteLength:
; ($0401,X * (A & $0F)) / 16 -> A
    AND #$0F                    ; 8BF5
    STA SndPtr                  ; 8BF7
    LDA #$00                    ; 8BF9
    STA SndScratch              ; 8BFB
    STA SndScratch+1            ; 8BFD
B17D_8BFF:
    DEC SndPtr                  ; 8BFF
    BMI B17D_8C11               ; 8C01
    CLC                         ; 8C03
    LDA SndNoteTimer,X          ; 8C04
    ADC SndScratch              ; 8C07
    STA SndScratch              ; 8C09
    BCC B17D_8BFF               ; 8C0B
    INC SndScratch+1            ; 8C0D
    BNE B17D_8BFF               ; 8C0F
B17D_8C11:
    ASL A                       ; 8C11
    ROL SndScratch+1            ; 8C12
    ASL A                       ; 8C14
    ROL SndScratch+1            ; 8C15
    ASL A                       ; 8C17
    ROL SndScratch+1            ; 8C18
    ASL A                       ; 8C1A
    ROL SndScratch+1            ; 8C1B
    LDA SndScratch+1            ; 8C1D
    RTS                         ; 8C1F
GetApuRegOffset:
; X = channel -> APU register offset (table $90C7: 0,4,8,$C,0,$C); carry set for channel 0 while channel 4 ($040B) plays
    PHA                         ; 8C20
    CPX #$00                    ; 8C21
    BEQ B17D_8C2C               ; 8C23
B17D_8C25:
    CLC                         ; 8C25
B17D_8C26:
    LDA B17D_90C7,X             ; 8C26
    TAX                         ; 8C29
    PLA                         ; 8C2A
    RTS                         ; 8C2B
B17D_8C2C:
    LDA SndChanSound+4          ; 8C2C
    BEQ B17D_8C25               ; 8C2F
    SEC                         ; 8C31
    BNE B17D_8C26               ; 8C32
B17D_8C34:
    JSR SetNoteLength           ; 8C34
    LDA #$00                    ; 8C37
    CPX #$02                    ; 8C39
    BNE B17D_8C43               ; 8C3B
    JSR SilenceTriangle         ; 8C3D
    JMP B17D_8C50               ; 8C40
B17D_8C43:
    LDA #$30                    ; 8C43
    JSR GetApuRegOffset         ; 8C45
    BCS B17D_8C50               ; 8C48
    STA SQ1_VOL,X               ; 8C4A
    JSR DelayAfterApuWrite      ; 8C4D
B17D_8C50:
    LDX SndCurChannel           ; 8C50
    LDA SndChanFlags,X          ; 8C53
    ORA #$40                    ; 8C56
    STA SndChanFlags,X          ; 8C58
    JMP AdvanceChannelPointer   ; 8C5B
B17D_8C5E:
    STA SndChanTempo,X          ; 8C5E
    INY                         ; 8C61
    LDA (SndStreamPtr),Y        ; 8C62
    CPX #$02                    ; 8C64
    BEQ B17D_8CBD               ; 8C66
    AND #$F0                    ; 8C68
    STA SndChanDuty,X           ; 8C6A
    LDA (SndStreamPtr),Y        ; 8C6D
    AND #$0F                    ; 8C6F
    STA SndNoteLevel,X          ; 8C71
    INY                         ; 8C74
    LDA (SndStreamPtr),Y        ; 8C75
    AND #$40                    ; 8C77
    BNE B17D_8C80               ; 8C79
    LDA (SndStreamPtr),Y        ; 8C7B
    JMP B17D_8C8C               ; 8C7D
B17D_8C80:
    LDA SndChanMode,X           ; 8C80
    ORA #$80                    ; 8C83
    STA SndChanMode,X           ; 8C85
    LDA (SndStreamPtr),Y        ; 8C88
    AND #$BF                    ; 8C8A
B17D_8C8C:
    STA SndVolEnvelope,X        ; 8C8C
    BPL B17D_8C95               ; 8C8F
    LDA #$00                    ; 8C91
    BEQ B17D_8C98               ; 8C93
B17D_8C95:
    LDA SndNoteLevel,X          ; 8C95
B17D_8C98:
    STA SndVolumeLimit,X        ; 8C98
    INY                         ; 8C9B
B17D_8C9C:
    LDA (SndStreamPtr),Y        ; 8C9C
    AND #$0F                    ; 8C9E
    STA SndReleaseFraction,X    ; 8CA0
    LDA (SndStreamPtr),Y        ; 8CA3
    LSR A                       ; 8CA5
    LSR A                       ; 8CA6
    LSR A                       ; 8CA7
    LSR A                       ; 8CA8
    STA SndFadeRate,X           ; 8CA9
    LDA SndFadeRate,X           ; 8CAC
    BNE B17D_8CB6               ; 8CAF
    LDA #$01                    ; 8CB1
    STA SndFadeRate,X           ; 8CB3
B17D_8CB6:
    STA SndFadeTimer,X          ; 8CB6
    INY                         ; 8CB9
    JMP ParseCommandsFormat0    ; 8CBA
B17D_8CBD:
    STA SndNoteLevel+2          ; 8CBD
    INY                         ; 8CC0
    JMP ParseCommandsFormat0    ; 8CC1
B17D_8CC4:
    STA SndPtr                  ; 8CC4
    LDA SndChanMode,X           ; 8CC6
    AND #$7F                    ; 8CC9
    STA SndChanMode,X           ; 8CCB
    LDA SndPtr                  ; 8CCE
    CMP #$06                    ; 8CD0
    BCS B17D_8CDB               ; 8CD2
    STA SndOctave,X             ; 8CD4
    INY                         ; 8CD7
    JMP ParseCommandsFormat0    ; 8CD8
B17D_8CDB:
    AND #$0F                    ; 8CDB
    SEC                         ; 8CDD
    SBC #$06                    ; 8CDE
    ASL A                       ; 8CE0
    TAX                         ; 8CE1
    LDA B17D_8CF3,X             ; 8CE2
    STA SndPtr                  ; 8CE5
    INX                         ; 8CE7
    LDA B17D_8CF3,X             ; 8CE8
    STA SndPtr+1                ; 8CEB
    LDX SndCurChannel           ; 8CED
    JMP (SndPtr)                ; 8CF0
B17D_8CF3:
; data region $2FACF3-$2FAD06 (table): bank 17D: sound driver command handler table at $8CF3: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $8CDB subtracts 6 and doubles), 10 words, JMP ($00F2)
    .addr B17D_8D07             ; 8CF3
    .addr B17D_8D1E             ; 8CF5
    .addr B17D_8D30             ; 8CF7
    .addr B17D_8D34             ; 8CF9
    .addr B17D_8D66             ; 8CFB
    .addr B17D_8D79             ; 8CFD
    .byte $C9,$8D,$F9,$8D,$06,$8E,$F9,$8D
B17D_8D07:
; data region $2FAD07-$2FAD33 (code): bank 17D $8D07-$8D34: entries 0, 1, 2 of sound driver command handler table at $8CF3: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $8CDB subtracts 6 and doubles), 10 words, JMP ($00F2)
    INY                         ; 8D07
    LDA (SndStreamPtr),Y        ; 8D08
    STA SndChanTempo,X          ; 8D0A
    LDA SndChanMode,X           ; 8D0D
    BPL B17D_8D1A               ; 8D10
    LDA SndChanTempo,X          ; 8D12
    AND #$0F                    ; 8D15
    STA SndChanTempo,X          ; 8D17
B17D_8D1A:
    INY                         ; 8D1A
    JMP ParseCommandsFormat0    ; 8D1B
B17D_8D1E:
    INY                         ; 8D1E
    LDA (SndStreamPtr),Y        ; 8D1F
    STA SndVolEnvelope,X        ; 8D21
    LDA SndChanMode,X           ; 8D24
    AND #$7F                    ; 8D27
    STA SndChanMode,X           ; 8D29
    INY                         ; 8D2C
    JMP ParseCommandsFormat0    ; 8D2D
B17D_8D30:
    INY                         ; 8D30
    JMP B17D_8C9C               ; 8D31
B17D_8D34:
    INY                         ; 8D34
    LDA (SndStreamPtr),Y        ; 8D35
    BEQ B17D_8D4E               ; 8D37
    AND #$0F                    ; 8D39
    BEQ B17D_8D5E               ; 8D3B
    LDA (SndStreamPtr),Y        ; 8D3D
    STA SndAltDuty,X            ; 8D3F
    LDA SndChanMode,X           ; 8D42
    ORA #$20                    ; 8D45
    STA SndChanMode,X           ; 8D47
B17D_8D4A:
    INY                         ; 8D4A
    JMP ParseCommandsFormat0    ; 8D4B
B17D_8D4E:
    LDA SndChanMode,X           ; 8D4E
    AND #$DF                    ; 8D51
    STA SndChanMode,X           ; 8D53
    LDA #$00                    ; 8D56
    STA SndAltDuty,X            ; 8D58
    JMP B17D_8D4A               ; 8D5B
B17D_8D5E:
    LDA (SndStreamPtr),Y        ; 8D5E
    STA SndChanDuty,X           ; 8D60
    JMP B17D_8D4A               ; 8D63
B17D_8D66:
    INY                         ; 8D66
    LDA (SndStreamPtr),Y        ; 8D67
    BMI B17D_8D73               ; 8D69
    ASL A                       ; 8D6B
B17D_8D6C:
    STA SndTranspose,X          ; 8D6C
    INY                         ; 8D6F
    JMP ParseCommandsFormat0    ; 8D70
B17D_8D73:
    ASL A                       ; 8D73
    ORA #$80                    ; 8D74
    JMP B17D_8D6C               ; 8D76
B17D_8D79:
; data region $2FAD79-$2FAE14 (code): bank 17D $8D79-$8E15: entries 5, 6, 8 of sound driver command handler table at $8CF3: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $8CDB subtracts 6 and doubles), 10 words, JMP ($00F2)
    INY                         ; 8D79
    LDA (SndStreamPtr),Y        ; 8D7A
    BEQ B17D_8DBD               ; 8D7C
    SEC                         ; 8D7E
    SBC #$50                    ; 8D7F
    STA SndPitchEnvelope,X      ; 8D81
    LDA SndChanMode,X           ; 8D84
    ORA #$10                    ; 8D87
    STA SndChanMode,X           ; 8D89
    INY                         ; 8D8C
    LDA (SndStreamPtr),Y        ; 8D8D
    AND #$F0                    ; 8D8F
    LSR A                       ; 8D91
    LSR A                       ; 8D92
    LSR A                       ; 8D93
    LSR A                       ; 8D94
    CMP #$00                    ; 8D95
    BEQ B17D_8DAF               ; 8D97
    STA SndPtr                  ; 8D99
    DEC SndPtr                  ; 8D9B
    BEQ B17D_8DAC               ; 8D9D
    LDA SndChanTempo,X          ; 8D9F
    CLC                         ; 8DA2
B17D_8DA3:
    ADC SndChanTempo,X          ; 8DA3
    DEC SndPtr                  ; 8DA6
    BNE B17D_8DA3               ; 8DA8
    BEQ B17D_8DAF               ; 8DAA
B17D_8DAC:
    LDA SndChanTempo,X          ; 8DAC
B17D_8DAF:
    STA SndPitchEnvDelaySet,X   ; 8DAF
    LDA (SndStreamPtr),Y        ; 8DB2
    AND #$0F                    ; 8DB4
    STA SndPitchEnvScale,X      ; 8DB6
    INY                         ; 8DB9
    JMP ParseCommandsFormat0    ; 8DBA
B17D_8DBD:
    LDA SndChanMode,X           ; 8DBD
    AND #$EF                    ; 8DC0
    STA SndChanMode,X           ; 8DC2
    INY                         ; 8DC5
    JMP ParseCommandsFormat0    ; 8DC6
    INY                         ; 8DC9
    LDA SndChanMode,X           ; 8DCA
    BPL B17D_8DD7               ; 8DCD
    LDA (SndStreamPtr),Y        ; 8DCF
    AND #$0F                    ; 8DD1
    BEQ B17D_8DF2               ; 8DD3
    BNE B17D_8DDB               ; 8DD5
B17D_8DD7:
    LDA (SndStreamPtr),Y        ; 8DD7
    BEQ B17D_8DF2               ; 8DD9
B17D_8DDB:
    CMP #$04                    ; 8DDB
    BCC B17D_8DE4               ; 8DDD
    SEC                         ; 8DDF
    SBC #$03                    ; 8DE0
    ORA #$10                    ; 8DE2
B17D_8DE4:
    ORA #$40                    ; 8DE4
    STA SndEchoMode,X           ; 8DE6
    LDA #$00                    ; 8DE9
    STA SndPeriodHistIndex,X    ; 8DEB
B17D_8DEE:
    INY                         ; 8DEE
    JMP ParseCommandsFormat0    ; 8DEF
B17D_8DF2:
    LDA #$80                    ; 8DF2
    STA SndEchoMode,X           ; 8DF4
    BNE B17D_8DEE               ; 8DF7
    INY                         ; 8DF9
    LDA (SndStreamPtr),Y        ; 8DFA
    STA SndPeriodOffset,X       ; 8DFC
    LDA SndChanFlags,X          ; 8DFF
    INY                         ; 8E02
    JMP ParseCommandsFormat0    ; 8E03
    INY                         ; 8E06
    LDA (SndStreamPtr),Y        ; 8E07
    STA SndFrameDivider         ; 8E09
    LDA #$00                    ; 8E0C
    STA SndFrameDivCount        ; 8E0E
    INY                         ; 8E11
    JMP ParseCommandsFormat0    ; 8E12
B17D_8E15:
    LDA SndLoopStartLo,X        ; 8E15
    STA SndStreamLo,X           ; 8E18
    LDA SndLoopStartHi,X        ; 8E1B
    STA SndStreamHi,X           ; 8E1E
    JMP B17D_8E57               ; 8E21
B17D_8E24:
    INY                         ; 8E24
    LDA (SndStreamPtr),Y        ; 8E25
    CMP #$FF                    ; 8E27
    BNE B17D_8E4D               ; 8E29
    INY                         ; 8E2B
    LDA (SndStreamPtr),Y        ; 8E2C
    STA SndStreamLo,X           ; 8E2E
    STA SndPtr                  ; 8E31
    INY                         ; 8E33
    LDA (SndStreamPtr),Y        ; 8E34
    STA SndStreamHi,X           ; 8E36
    STA SndStreamPtr+1          ; 8E39
    LDA SndPtr                  ; 8E3B
    STA SndStreamPtr            ; 8E3D
    LDY #$00                    ; 8E3F
B17D_8E41:
    LDA SndChanFlags,X          ; 8E41
    LSR A                       ; 8E44
    BCS B17D_8E4A               ; 8E45
    JMP ParseCommandsFormat0    ; 8E47
B17D_8E4A:
    JMP ParseCommandsFormat1    ; 8E4A
B17D_8E4D:
    INC SndLoopCount,X          ; 8E4D
    CMP SndLoopCount,X          ; 8E50
    BEQ B17D_8E65               ; 8E53
    BCS B17D_8E15               ; 8E55
B17D_8E57:
    LDY #$00                    ; 8E57
    LDA SndStreamLo,X           ; 8E59
    STA SndStreamPtr            ; 8E5C
    LDA SndStreamHi,X           ; 8E5E
    STA SndStreamPtr+1          ; 8E61
    BNE B17D_8E41               ; 8E63
B17D_8E65:
    LDA #$00                    ; 8E65
    STA SndLoopCount,X          ; 8E67
    LDA SndChanFlags,X          ; 8E6A
    AND #$F7                    ; 8E6D
    STA SndChanFlags,X          ; 8E6F
    INY                         ; 8E72
    TYA                         ; 8E73
    CLC                         ; 8E74
    ADC SndStreamPtr            ; 8E75
    STA SndStreamPtr            ; 8E77
    LDA #$00                    ; 8E79
    TAY                         ; 8E7B
    ADC SndStreamPtr+1          ; 8E7C
    STA SndStreamPtr+1          ; 8E7E
    LDA SndChanFlags,X          ; 8E80
    LSR A                       ; 8E83
    BCS B17D_8E89               ; 8E84
    JMP ParseCommandsFormat0    ; 8E86
B17D_8E89:
    LDA SndChanFlags,X          ; 8E89
    AND #$FB                    ; 8E8C
    STA SndChanFlags,X          ; 8E8E
    JMP ParseCommandsFormat1    ; 8E91
RunFlowCommand:
; command byte low nibble $B set loop point, $C clear call flag, $D call/return, $E repeat or jump ($FF + address), $F end (EndChannelSound)
    CMP #$0E                    ; 8E94
    BEQ B17D_8E24               ; 8E96
    BCC B17D_8E9D               ; 8E98
    JMP EndChannelSound         ; 8E9A
B17D_8E9D:
    CMP #$0D                    ; 8E9D
    BEQ B17D_8EDA               ; 8E9F
    CMP #$0C                    ; 8EA1
    BEQ B17D_8ECE               ; 8EA3
    CMP #$0B                    ; 8EA5
    BEQ B17D_8EB4               ; 8EA7
    LDA (SndStreamPtr),Y        ; 8EA9
    AND #$0F                    ; 8EAB
    STA SndVolumeLimit,X        ; 8EAD
    INY                         ; 8EB0
    JMP ParseCommandsFormat0    ; 8EB1
B17D_8EB4:
    INY                         ; 8EB4
    TYA                         ; 8EB5
    CLC                         ; 8EB6
    ADC SndStreamPtr            ; 8EB7
    STA SndLoopStartLo,X        ; 8EB9
    LDA #$00                    ; 8EBC
    ADC SndStreamPtr+1          ; 8EBE
    STA SndLoopStartHi,X        ; 8EC0
    LDA SndChanFlags,X          ; 8EC3
    ORA #$08                    ; 8EC6
    STA SndChanFlags,X          ; 8EC8
    JMP ReadChannelCommands     ; 8ECB
B17D_8ECE:
    INY                         ; 8ECE
    LDA SndChanFlags,X          ; 8ECF
    AND #$DF                    ; 8ED2
    STA SndChanFlags,X          ; 8ED4
    JMP ReadChannelCommands     ; 8ED7
B17D_8EDA:
    LDA SndChanFlags,X          ; 8EDA
    AND #$20                    ; 8EDD
    BEQ B17D_8EE4               ; 8EDF
    JMP B17D_8F02               ; 8EE1
B17D_8EE4:
    JSR ReadChannelPointer      ; 8EE4
    INY                         ; 8EE7
    TYA                         ; 8EE8
    CLC                         ; 8EE9
    ADC SndStreamPtr            ; 8EEA
    STA SndReturnLo,X           ; 8EEC
    LDA #$00                    ; 8EEF
    TAY                         ; 8EF1
    ADC SndStreamPtr+1          ; 8EF2
    STA SndReturnHi,X           ; 8EF4
    LDA SndChanFlags,X          ; 8EF7
    ORA #$20                    ; 8EFA
    STA SndChanFlags,X          ; 8EFC
    JMP B17D_8E57               ; 8EFF
B17D_8F02:
    LDA SndReturnLo,X           ; 8F02
    STA SndStreamPtr            ; 8F05
    LDA SndReturnHi,X           ; 8F07
    STA SndStreamPtr+1          ; 8F0A
    LDA SndChanFlags,X          ; 8F0C
    AND #$DF                    ; 8F0F
    STA SndChanFlags,X          ; 8F11
    LDY #$00                    ; 8F14
    JMP ReadChannelCommands     ; 8F16
EndChannelSound:
; clears the channel's sound number $0407,X and jumps through the per-channel stop table at $90D5
    LDA SndChanSound,X          ; 8F19
    STA SndScratch              ; 8F1C
    LDA #$00                    ; 8F1E
    STA SndChanSound,X          ; 8F20
    TXA                         ; 8F23
    ASL A                       ; 8F24
    TAX                         ; 8F25
    LDA B17D_90D5,X             ; 8F26
    STA SndPtr                  ; 8F29
    INX                         ; 8F2B
    LDA B17D_90D5,X             ; 8F2C
    STA SndPtr+1                ; 8F2F
    LDX SndCurChannel           ; 8F31
    JMP (SndPtr)                ; 8F34
B17D_8F37:
    LDA #$30                    ; 8F37
    JSR GetApuRegOffset         ; 8F39
    BCS B17D_8F44               ; 8F3C
    STA SQ1_VOL,X               ; 8F3E
    JSR DelayAfterApuWrite      ; 8F41
B17D_8F44:
    LDX SndCurChannel           ; 8F44
    RTS                         ; 8F47
SilenceTriangle:
; $4015 = $0B, triangle linear counter 0, $4015 = $0F
    LDA #$0B                    ; 8F48
    STA SND_CHN                 ; 8F4A
    LDA #$00                    ; 8F4D
    STA TRI_LINEAR              ; 8F4F
    LDA #$0F                    ; 8F52
    STA SND_CHN                 ; 8F54
    RTS                         ; 8F57
B17D_8F58:
    LDX SndCurRegOffset         ; 8F58
    LDA #$30                    ; 8F5B
    STA SQ1_VOL,X               ; 8F5D
    JSR DelayAfterApuWrite      ; 8F60
    LDA #$7F                    ; 8F63
    STA SQ1_SWEEP,X             ; 8F65
    JSR DelayAfterApuWrite      ; 8F68
    LDA SndChanFlags+4          ; 8F6B
    AND #$F9                    ; 8F6E
    STA SndChanFlags+4          ; 8F70
    STX SndStoppedReg           ; 8F73
    LDA SndChanSound,X          ; 8F76
    BEQ B17D_8F81               ; 8F79
    LDY SndCurRegOffset         ; 8F7B
    JSR RewriteSquareRegisters  ; 8F7E
B17D_8F81:
    LDX SndCurChannel           ; 8F81
    RTS                         ; 8F84
B17D_8F85:
; data region $2FAF85-$2FAF85 (code): bank 17D $8F85: the opcode of LDA #$30 (then STA $400C / JSR $8FAB / RTS in the code region at $2FAF86), the channel 3 entry of the per-channel stop table $90D5 (word $8F85 at $90DB, read by LDA $90D5,X at $8F26/$8F2C with X = channel * 2 and * 2 + 1, then JMP ($00F2) at $8F34); its CPU-read flag alone is the discarded read after the RTS at $8F84
    LDA #$30                    ; 8F85
    STA NOISE_VOL               ; 8F87
    JSR DelayAfterApuWrite      ; 8F8A
    RTS                         ; 8F8D
AdvanceChannelPointer:
; channel data pointer $0425/$042B,X = ($F0) + Y + 1
    INY                         ; 8F8E
    TYA                         ; 8F8F
    CLC                         ; 8F90
    ADC SndStreamPtr            ; 8F91
    STA SndStreamLo,X           ; 8F93
    LDA #$00                    ; 8F96
    ADC SndStreamPtr+1          ; 8F98
    STA SndStreamHi,X           ; 8F9A
    RTS                         ; 8F9D
ReadChannelPointer:
; channel data pointer $0425/$042B,X = the two bytes after ($F0),Y
    INY                         ; 8F9E
    LDA (SndStreamPtr),Y        ; 8F9F
    STA SndStreamLo,X           ; 8FA1
    INY                         ; 8FA4
    LDA (SndStreamPtr),Y        ; 8FA5
    STA SndStreamHi,X           ; 8FA7
    RTS                         ; 8FAA
DelayAfterApuWrite:
; ten NOPs and RTS, called after every APU register write
    NOP                         ; 8FAB
    NOP                         ; 8FAC
    NOP                         ; 8FAD
    NOP                         ; 8FAE
    NOP                         ; 8FAF
    NOP                         ; 8FB0
    NOP                         ; 8FB1
    NOP                         ; 8FB2
    NOP                         ; 8FB3
    NOP                         ; 8FB4
    RTS                         ; 8FB5
RunSoundDriver:
; once per frame: UpdatePowerControl, then the request in $04CD ($FF none, $FE HandleStopRequest, else PlayRequestedSound) and UpdateSoundChannels
    JSR UpdatePowerControl      ; 8FB6
    LDA SndRequest              ; 8FB9
    CMP #$FF                    ; 8FBC
    BEQ B17D_8FCC               ; 8FBE
    CMP #$FE                    ; 8FC0
    BEQ HandleStopRequest       ; 8FC2
    JSR PlayRequestedSound      ; 8FC4
    LDA #$FF                    ; 8FC7
    STA SndRequest              ; 8FC9
B17D_8FCC:
    JSR UpdateSoundChannels     ; 8FCC
    RTS                         ; 8FCF
HandleStopRequest:
; clears the six channel sound numbers, SilenceApu, UpdateSoundChannels, request $04CD = $FF
    LDA #$00                    ; 8FD0
    STA SndChanSound            ; 8FD2
    STA SndChanSound+1          ; 8FD5
    STA SndChanSound+2          ; 8FD8
    STA SndChanSound+3          ; 8FDB
    STA SndChanSound+4          ; 8FDE
    STA SndChanSound+5          ; 8FE1
    JSR SilenceApu              ; 8FE4
    JSR UpdateSoundChannels     ; 8FE7
    LDA #$FF                    ; 8FEA
    STA SndRequest              ; 8FEC
    RTS                         ; 8FEF
PlayRequestedSound:
; StartSound with the byte at $939C + request $04CD
    LDY SndRequest              ; 8FF0
    LDA B17D_939C,Y             ; 8FF3
    JSR StartSound              ; 8FF6
    RTS                         ; 8FF9
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; no song of this game has such a note
; data region $2FAFFA-$2FAFFA (code): bank 17D $8FFA: the opcode of STA $04CB, first byte of the routine in the code region at $2FAFFB; reached by JMP $8FFA at $8832 (after LDA $90BB,X / CMP #$37 / BCS in the sound driver's command decoder); its CPU-read flag alone is the discarded read after the RTS at $8FF9
    STA SndPeriodHistHi+2       ; 8FFA
    LDA #$3D                    ; 8FFD
    JSR SelectSoundStubY        ; 8FFF
    LDA SndPeriodHistHi+2       ; 9002
    JSR StartSound              ; 9005
    TAY                         ; 9008
    LDA #$07                    ; 9009
    RTS                         ; 900B
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7
    LDY #$31                    ; 900C
    CMP #$32                    ; 900E
    BEQ B17D_9018               ; 9010
    CMP #$36                    ; 9012
    BEQ B17D_9018               ; 9014
    LDY #$3D                    ; 9016
B17D_9018:
    LDA #$07                    ; 9018
    RTS                         ; 901A
UpdatePowerControl:
; CheckPowerSwitch, then UpdateAutoPowerOff
    JSR CheckPowerSwitch        ; 901B
    JSR UpdateAutoPowerOff      ; 901E
    RTS                         ; 9021
CheckPowerSwitch:
; acts when $412C bit 7 differs from the copy in $0FF0 (the menu's power input)
    LDA PowerSwitchState        ; 9022
    EOR VT_412C                 ; 9025
    AND #$80                    ; 9028
    BEQ B17D_9060               ; 902A
    LDA VT_412C                 ; 902C
    AND #$80                    ; 902F
    STA PowerSwitchState        ; 9031
    LDA PowerSwitchState        ; 9034
    AND #$80                    ; 9037
    BNE B17D_905A               ; 9039
    LDA PowerPressTime          ; 903B
    CMP PowerShortPress         ; 903E
    BCS B17D_9046               ; 9041
    JMP ReturnToMenu            ; 9043
B17D_9046:
    LDA #$04                    ; 9046
    STA VT_411C                 ; 9048
    LDA #$00                    ; 904B
    STA WarmBootSignature       ; 904D
    STA WarmBootSignature+1     ; 9050
    STA WarmBootSignature+2     ; 9053
    STA WarmBootSignature+3     ; 9056
    RTS                         ; 9059
B17D_905A:
    LDA #$00                    ; 905A
    STA PowerPressTime          ; 905C
    RTS                         ; 905F
B17D_9060:
    LDA PowerSwitchState        ; 9060
    BEQ B17D_906F               ; 9063
    LDA PowerPressTime          ; 9065
    CMP #$FF                    ; 9068
    BEQ B17D_906F               ; 906A
    INC PowerPressTime          ; 906C
B17D_906F:
    RTS                         ; 906F
UpdateAutoPowerOff:
; while $412C bit 7 is clear: any held button (PadHeld) resets the idle counter $0FF2/$0FF3, else counts it up and compares it with $0FF6/$0FF7 (then $411C = 4, warm-boot signature cleared)
    LDA VT_412C                 ; 9070
    AND #$80                    ; 9073
    BNE B17D_90BA               ; 9075
    LDA PadHeld                 ; 9077
    BEQ B17D_9084               ; 9079
    LDA #$00                    ; 907B
    STA IdleTimer               ; 907D
    STA IdleTimer+1             ; 9080
    RTS                         ; 9083
B17D_9084:
    LDA IdleTimer               ; 9084
    CLC                         ; 9087
    ADC #$01                    ; 9088
    STA IdleTimer               ; 908A
    LDA IdleTimer+1             ; 908D
    ADC #$00                    ; 9090
    STA IdleTimer+1             ; 9092
    LDA IdleTimer+1             ; 9095
    CMP IdleLimit+1             ; 9098
    BCC B17D_90BA               ; 909B
    BNE B17D_90A7               ; 909D
    LDA IdleTimer               ; 909F
    CMP IdleLimit               ; 90A2
    BCC B17D_90BA               ; 90A5
B17D_90A7:
    LDA #$04                    ; 90A7
    STA VT_411C                 ; 90A9
    LDA #$00                    ; 90AC
    STA WarmBootSignature       ; 90AE
    STA WarmBootSignature+1     ; 90B1
    STA WarmBootSignature+2     ; 90B4
    STA WarmBootSignature+3     ; 90B7
B17D_90BA:
    RTS                         ; 90BA
B17D_90BB:
; data region $2FB0BB-$2FB0BB (table): bank 17D $90BB: entry 0 ($01) of the byte table read by LDA $90BB,X at $8828 with X = the high nibble of the stream byte (LDA ($F0),Y at $880D and four LSR A; $F returns after writing $4015 and $C returns, any other value indexes the table, so 0 is a valid index for a stream byte $00-$0F); the line at $2FB0BC covers entries 1-11; the byte's CPU-read flag alone is the discarded read after the RTS at $90BA
    .byte $01
; data region $2FB0BC-$2FB0C6 (table): bank 17D: byte table $90BB read by LDA $90BB,X at $8828 with X = command >> 4 (values $F and $C branch away before), entries 1-11 here (entry 0, $90BB, has its own line; 13-14 fall in the next table)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B17D_90C7:
    .byte $00,$04,$08,$0C,$00,$0C
B17D_90CD:
    .addr StepVolumeEnvelope    ; 90CD
; data region $2FB0CF-$2FB0D0 (table): jump table, 4 words, read at $84FE with $0C65-flags & 6
    .addr B17D_85F5             ; 90CF
    .addr B17D_8609             ; 90D1
    .addr B17D_865A             ; 90D3
B17D_90D5:
; data region $2FB0D5-$2FB0DC (table): per-channel end-of-sound jump table, 6 words, read at $8F26 with channel*2
    .addr B17D_8F37             ; 90D5
    .addr B17D_8F37             ; 90D7
    .addr SilenceTriangle       ; 90D9
    .addr B17D_8F85             ; 90DB
    .addr B17D_8F58             ; 90DD
    .addr B17D_8F37             ; 90DF
B17D_90E1:
    .addr B17D_8C34             ; 90E1
    .addr B17D_8C5E             ; 90E3
    .addr B17D_8CC4             ; 90E5
    .addr RunFlowCommand        ; 90E7
B17D_90E9:
; data region $2FB0E9-$2FB130 (table): bank 17D: note period words, 36 decreasing values ($90E9-$9130); read at $8A1E (base $90E9, notes transposed down) and $8A83 (base $9101: note number * 2 + transposition)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B17D_9101:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B17D_9131:
; data region $2FB131-$2FB144 (sound): sound data of the drum sounds 1-5 and of the music sounds $28/$29 (requests 0 and 1, stored to $04CD by the game), read by the sound driver; found by running the driver's own code (StartSound, then UpdateSoundChannels once per frame) on each
    .byte $00,$05
    .addr B17D_937F             ; 9133
B17D_9135:
    .byte $00,$05
    .addr B17D_937F             ; 9137
B17D_9139:
    .byte $00,$05
    .addr B17D_9385             ; 913B
B17D_913D:
    .byte $00,$05
    .addr B17D_9392             ; 913F
B17D_9141:
    .byte $00,$05
    .addr B17D_9392             ; 9143
B17D_9145:
; data region $2FB145-$2FB1A6 (table): bank 17D: envelope pointer table read by StepVolumeEnvelope at $8549 (envelope number * 2), 49 words, ending where the first record ($91A7) starts
    .addr B17D_91A7             ; 9145
    .addr B17D_91AD             ; 9147
    .addr B17D_91B3             ; 9149
    .addr B17D_91B9             ; 914B
    .addr B17D_91BF             ; 914D
    .addr B17D_91C6             ; 914F
    .addr B17D_91CC             ; 9151
    .addr B17D_91D2             ; 9153
    .addr B17D_91D8             ; 9155
    .addr B17D_91DF             ; 9157
    .addr B17D_91E3             ; 9159
    .addr B17D_91E9             ; 915B
    .addr B17D_91EF             ; 915D
    .addr B17D_91F9             ; 915F
    .addr B17D_91FF             ; 9161
    .addr B17D_9205             ; 9163
    .addr B17D_920A             ; 9165
    .addr B17D_9211             ; 9167
    .addr B17D_9218             ; 9169
    .addr B17D_921E             ; 916B
    .addr B17D_9223             ; 916D
    .addr B17D_9229             ; 916F
    .addr B17D_9230             ; 9171
    .addr B17D_9236             ; 9173
    .addr B17D_923D             ; 9175
    .addr B17D_9243             ; 9177
    .addr B17D_924C             ; 9179
    .addr B17D_9251             ; 917B
    .addr B17D_9258             ; 917D
    .addr B17D_925E             ; 917F
    .addr B17D_9265             ; 9181
    .addr B17D_926B             ; 9183
    .addr B17D_9271             ; 9185
    .addr B17D_927A             ; 9187
    .addr B17D_9282             ; 9189
    .addr B17D_9288             ; 918B
    .addr B17D_928D             ; 918D
    .addr B17D_9293             ; 918F
    .addr B17D_929A             ; 9191
    .addr B17D_92A1             ; 9193
    .addr B17D_92A7             ; 9195
    .addr B17D_92AE             ; 9197
    .addr B17D_92BD             ; 9199
    .addr B17D_92CC             ; 919B
    .addr B17D_92DB             ; 919D
    .addr B17D_92EA             ; 919F
    .addr B17D_92EF             ; 91A1
    .addr B17D_92F0             ; 91A3
    .addr B17D_9300             ; 91A5
B17D_91A7:
; data region $2FB1A7-$2FB30E (sound): bank 17D: envelope records pointed to by the envelope pointer table at $9145 (bytes read through ($F2),Y by StepVolumeEnvelope; each record ends with $FF or with $FE and its loop-count byte)
    .byte $14,$25,$34,$30,$11,$FF
B17D_91AD:
    .byte $16,$25,$34,$30,$11,$FF
B17D_91B3:
    .byte $15,$16,$15,$14,$13,$FF
B17D_91B9:
    .byte $14,$25,$34,$43,$52,$FF
B17D_91BF:
    .byte $18,$17,$16,$15,$14,$13,$FF
B17D_91C6:
    .byte $14,$25,$36,$35,$34,$FF
B17D_91CC:
    .byte $17,$28,$37,$30,$12,$FF
B17D_91D2:
    .byte $17,$16,$15,$14,$13,$FF
B17D_91D8:
    .byte $14,$15,$16,$15,$14,$13,$FF
B17D_91DF:
    .byte $16,$25,$34,$FF
B17D_91E3:
    .byte $16,$15,$34,$43,$52,$FF
B17D_91E9:
    .byte $14,$14,$34,$43,$52,$FF
B17D_91EF:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B17D_91F9:
    .byte $16,$15,$34,$43,$52,$FF
B17D_91FF:
    .byte $1A,$24,$23,$12,$11,$FF
B17D_9205:
    .byte $19,$25,$34,$43,$FF
B17D_920A:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B17D_9211:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B17D_9218:
    .byte $16,$15,$24,$33,$43,$FF
B17D_921E:
    .byte $17,$15,$14,$43,$FF
B17D_9223:
    .byte $1B,$16,$25,$34,$43,$FF
B17D_9229:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B17D_9230:
    .byte $19,$16,$25,$34,$43,$FF
B17D_9236:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B17D_923D:
    .byte $16,$16,$15,$14,$13,$FF
B17D_9243:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B17D_924C:
    .byte $18,$35,$24,$13,$FF
B17D_9251:
    .byte $17,$16,$35,$34,$33,$12,$FF
B17D_9258:
    .byte $15,$16,$15,$14,$13,$FF
B17D_925E:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B17D_9265:
    .byte $1A,$18,$17,$16,$15,$FF
B17D_926B:
    .byte $18,$16,$25,$34,$43,$FF
B17D_9271:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B17D_927A:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B17D_9282:
    .byte $16,$15,$24,$33,$42,$FF
B17D_9288:
    .byte $14,$25,$34,$43,$FF
B17D_928D:
    .byte $15,$27,$16,$15,$14,$FF
B17D_9293:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B17D_929A:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B17D_92A1:
    .byte $14,$16,$15,$14,$13,$FF
B17D_92A7:
    .byte $14,$14,$35,$44,$53,$42,$FF
B17D_92AE:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B17D_92BD:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B17D_92CC:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B17D_92DB:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B17D_92EA:
    .byte $FB,$10,$17,$FE,$FF
B17D_92EF:
    .byte $FF
B17D_92F0:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B17D_9300:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B17D_930F:
; data region $2FB30F-$2FB37E (table): DMC sample table, 28 entries of 4 bytes for $4010-$4013, read at $8878; index = noise note + $0CD6 (3, $0F or $1B), up to $26
    .byte $0F
B17D_9310:
    .byte $00
B17D_9311:
    .byte $05
B17D_9312:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B17D_937F:
; data region $2FB37F-$2FB39B (sound): sound data of the drum sounds 1-5 and of the music sounds $28/$29 (requests 0 and 1, stored to $04CD by the game), read by the sound driver; found by running the driver's own code (StartSound, then UpdateSoundChannels once per frame) on each
    .byte $01,$45,$24,$21,$11,$FF
B17D_9385:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B17D_9392:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B17D_939C:
    .byte $28,$29,$2A,$2B,$2C
; data region $2FB3A1-$2FB3CB (table): sound request table, 48 bytes up to the pointer table, read at $8FF3 with the request number ($04CD)
    .byte $2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06,$07,$08,$09,$0A
    .byte $0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A
    .byte $1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B17D_93CC:
; data region $2FB3CC-$2FB41B (table): sound pointer table, $37 words (CMP #$37 at $8348), read at $8362
    .byte $00,$00
    .addr B17D_9131             ; 93CE
    .addr B17D_9135             ; 93D0
    .addr B17D_9139             ; 93D2
    .addr B17D_913D             ; 93D4
    .addr B17D_9141             ; 93D6
    .addr B17D_9B4D             ; 93D8
    .addr B17D_9B57             ; 93DA
    .addr B17D_9B65             ; 93DC
    .addr B17D_9B7B             ; 93DE
    .addr B17D_9B9A             ; 93E0
    .addr B17D_9BB2             ; 93E2
    .addr B17D_9BC8             ; 93E4
    .addr B17D_9BDD             ; 93E6
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
    .addr B17D_958E             ; 941C
    .addr B17D_9426             ; 941E
    .addr B17D_97C7             ; 9420
    .addr B17D_99B4             ; 9422
    .addr B17D_96B1             ; 9424
B17D_9426:
    .byte $02,$00
    .addr B17D_9430             ; 9428
    .byte $01
    .addr B17D_94A4             ; 942B
    .byte $02
    .addr B17D_9518             ; 942E
B17D_9430:
    .byte $E9,$30,$EA,$03,$D5,$B1,$17,$72,$E3,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$21,$21,$21,$21,$21,$21,$21,$21,$41,$41,$41,$41,$41,$41,$41
    .byte $41,$51,$51,$71,$51,$41,$41,$51,$41,$21,$21,$91,$21,$21,$21,$91
    .byte $21,$41,$41,$B1,$41,$41,$41,$B1,$41,$E2,$01,$E3,$B1,$A1,$91,$81
    .byte $71,$61,$51,$E2,$21,$11,$01,$E3,$B1,$A1,$91,$81,$71,$21,$E2,$21
    .byte $21,$01,$E3,$21,$21,$B1,$91,$41,$41,$E2,$01,$E3,$41,$41,$41,$B1
    .byte $41,$21,$51,$91,$C1,$01,$51,$91,$C1,$E4,$B1,$E3,$21,$73,$07,$FE
    .byte $FF
    .addr B17D_9430             ; 94A1
; data region $2FB4A3-$2FB4A3 (unused): bank 17D $94A3: $FD after the loop command ($FE $FF $9430) of the channel-0 stream of song $29 (header $9426); every stream in this bank ends with $FD after its $FF or $FE $FF jump, which the driver never reads (checked by running the driver in tools/musiclist.py's interpreter for 4000 frames)
    .byte $FD
B17D_94A4:
    .byte $EA,$03,$D5,$B1,$17,$72,$E3,$01,$C1,$41,$C1,$51,$C1,$91,$C1,$21
    .byte $C1,$21,$C1,$E4,$B1,$C1,$E3,$71,$C1,$41,$01,$41,$01,$E4,$71,$E3
    .byte $01,$41,$01,$21,$21,$41,$21,$01,$01,$21,$01,$21,$91,$51,$91,$21
    .byte $91,$51,$91,$E4,$B1,$E3,$71,$41,$71,$E4,$B1,$E3,$71,$41,$71,$01
    .byte $C1,$01,$C1,$01,$C1,$01,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$21
    .byte $C1,$21,$21,$21,$C1,$C1,$41,$01,$C1,$41,$C1,$41,$C1,$71,$C1,$21
    .byte $C1,$C1,$51,$01,$C1,$C1,$51,$21,$C1,$71,$71,$01,$C1,$41,$71,$FE
    .byte $FF
    .addr B17D_94A4             ; 9515
; data region $2FB517-$2FB517 (unused): bank 17D $9517: $FD after the loop command ($FE $FF $94A4) of the channel-1 stream of song $29, never read by the driver
    .byte $FD
B17D_9518:
    .byte $EA,$03,$D5,$02,$E3,$01,$C1,$41,$C1,$51,$C1,$91,$C1,$21,$C1,$21
    .byte $C1,$E4,$B1,$C1,$E3,$71,$C1,$01,$C1,$C1,$41,$01,$C1,$C1,$01,$21
    .byte $21,$C1,$21,$01,$01,$C1,$01,$21,$C1,$51,$91,$21,$C1,$51,$91,$E4
    .byte $B1,$C1,$E3,$41,$C1,$E4,$B1,$C1,$E3,$41,$C1,$01,$C1,$01,$C1,$01
    .byte $C1,$C1,$01,$E4,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$E3,$21,$E4
    .byte $B1,$E3,$71,$51,$21,$71,$41,$01,$71,$41,$71,$E4,$B1,$E3,$71,$41
    .byte $71,$21,$91,$51,$91,$01,$91,$51,$91,$21,$21,$71,$71,$01,$71,$41
    .byte $71,$FE,$FF
    .addr B17D_9518             ; 958B
; data region $2FB58D-$2FB58D (unused): bank 17D $958D: $FD after the loop command ($FE $FF $9518) of the channel-2 stream of song $29, never read by the driver
    .byte $FD
B17D_958E:
    .byte $02,$00
    .addr B17D_9598             ; 9590
    .byte $01
    .addr B17D_95FE             ; 9593
    .byte $02
    .addr B17D_9667             ; 9596
B17D_9598:
    .byte $E9,$30,$EA,$02,$D6,$B1,$17,$72,$E3,$70,$50,$40,$20,$01,$01,$E4
    .byte $B1,$B1,$A1,$C1,$E3,$70,$50,$40,$20,$01,$01,$E4,$B1,$B1,$A1,$C1
    .byte $E3,$90,$70,$50,$40,$21,$21,$90,$70,$50,$40,$21,$C1,$70,$50,$40
    .byte $20,$0B,$E4,$90,$B0,$E3,$00,$20,$40,$20,$00,$E4,$B0,$90,$B0,$E3
    .byte $00,$20,$40,$20,$00,$E4,$B0,$E3,$20,$40,$50,$70,$90,$70,$50,$40
    .byte $20,$40,$50,$70,$90,$70,$50,$40,$21,$01,$E4,$B1,$91,$73,$E3,$23
    .byte $0F,$FE,$FF
; data region $2FB5FB-$2FB5FC (sound): sound data of the drum sounds 1-5 and of the music sounds $28/$29 (requests 0 and 1, stored to $04CD by the game), read by the sound driver; found by running the driver's own code (StartSound, then UpdateSoundChannels once per frame) on each
    .addr B17D_9598             ; 95FB
; data region $2FB5FD-$2FB5FD (unused): bank 17D $95FD: $FD after the loop command ($FE $FF $9598) of the channel-0 stream of song $28 (header $958E), never read by the driver
    .byte $FD
B17D_95FE:
    .byte $EA,$02,$D6,$B1,$17,$72,$E4,$71,$71,$E3,$00,$20,$41,$E4,$71,$71
    .byte $50,$40,$21,$71,$71,$E3,$00,$20,$41,$E4,$71,$71,$E3,$50,$40,$21
    .byte $21,$51,$20,$50,$90,$50,$51,$21,$E4,$71,$E3,$21,$21,$71,$01,$41
    .byte $71,$E2,$01,$E3,$71,$41,$E4,$91,$E3,$41,$91,$41,$E4,$91,$E3,$41
    .byte $91,$41,$E4,$91,$E3,$21,$51,$21,$E4,$91,$E3,$21,$51,$21,$E4,$71
    .byte $E3,$01,$41,$01,$E4,$71,$B1,$E3,$21,$E4,$B1,$E3,$01,$71,$41,$71
    .byte $01,$71,$41,$71,$FE,$FF
; data region $2FB664-$2FB665 (sound): sound data of the drum sounds 1-5 and of the music sounds $28/$29 (requests 0 and 1, stored to $04CD by the game), read by the sound driver; found by running the driver's own code (StartSound, then UpdateSoundChannels once per frame) on each
    .addr B17D_95FE             ; 9664
; data region $2FB666-$2FB666 (unused): bank 17D $9666: $FD after the loop command ($FE $FF $95FE) of the channel-1 stream of song $28, never read by the driver
    .byte $FD
B17D_9667:
    .byte $EA,$02,$D6,$02,$E3,$01,$C1,$C1,$01,$01,$C1,$C1,$21,$01,$C1,$01
    .byte $C1,$01,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$C1,$C1,$21,$21,$C1,$01
    .byte $C1,$41,$C1,$01,$C1,$41,$C1,$C1,$41,$41,$C1,$C1,$91,$21,$C1,$C1
    .byte $21,$21,$C1,$51,$C1,$01,$C1,$41,$C1,$21,$C1,$C1,$71,$01,$C1,$71
    .byte $C1,$01,$C1,$71,$71,$FE,$FF
; data region $2FB6AE-$2FB6AF (sound): sound data of the drum sounds 1-5 and of the music sounds $28/$29 (requests 0 and 1, stored to $04CD by the game), read by the sound driver; found by running the driver's own code (StartSound, then UpdateSoundChannels once per frame) on each
    .addr B17D_9667             ; 96AE
; data region $2FB6B0-$2FB6B0 (unused): bank 17D $96B0: $FD after the loop command ($FE $FF $9667) of the channel-2 stream of song $28, never read by the driver
    .byte $FD
B17D_96B1:
    .byte $02,$00
    .addr B17D_96BB             ; 96B3
    .byte $01
    .addr B17D_9711             ; 96B6
    .byte $02
    .addr B17D_977D             ; 96B9
B17D_96BB:
    .byte $E9,$30,$EA,$03,$D6,$70,$02,$12,$E3,$40,$72,$90,$E2,$02,$E3,$40
    .byte $72,$90,$E2,$02,$E3,$91,$51,$41,$21,$55,$21,$E4,$B0,$E3,$42,$40
    .byte $72,$E4,$B0,$E3,$42,$40,$72,$41,$21,$01,$E4,$B1,$E3,$07,$00,$92
    .byte $90,$52,$51,$C1,$01,$C1,$E4,$70,$E3,$42,$40,$02,$21,$C1,$E4,$71
    .byte $C1,$E3,$00,$92,$90,$52,$50,$22,$73,$E4,$70,$E3,$42,$40,$02,$23
    .byte $03,$FE,$FF
; data region $2FB70E-$2FB70F (sound): bank 17D $970E-$970F: loop address $96BB of the $FE $FF loop command that ends the channel-0 stream of song $2C (header $96B1, sound pointer table $93CC entry $2C); read by the stream parser when the song loops, which no recording reached; the driver run in tools/musiclist.py reads $96B1-$970F for this song
    .addr B17D_96BB             ; 970E
; data region $2FB710-$2FB710 (unused): bank 17D $9710: $FD after the loop command of the channel-0 stream of song $2C, never read by the driver
    .byte $FD
B17D_9711:
    .byte $EA,$03,$D6,$B1,$17,$72,$E4,$00,$70,$40,$70,$00,$90,$50,$90,$00
    .byte $70,$40,$70,$00,$90,$50,$90,$21,$91,$71,$51,$51,$21,$71,$21,$70
    .byte $E3,$40,$E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$E3,$40
    .byte $E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$70,$70,$70,$20
    .byte $20,$70,$70,$01,$41,$71,$41,$01,$91,$51,$91,$01,$91,$51,$91,$01
    .byte $71,$41,$71,$71,$41,$01,$71,$01,$91,$51,$91,$21,$51,$21,$71,$01
    .byte $71,$41,$71,$71,$41,$01,$41,$FE,$FF
; data region $2FB77A-$2FB77B (sound): bank 17D $977A-$977B: loop address $9711 of the loop command ending the channel-1 stream of song $2C; read by the stream parser when the song loops (the driver run in tools/musiclist.py reads $9711-$977B)
    .addr B17D_9711             ; 977A
; data region $2FB77C-$2FB77C (unused): bank 17D $977C: $FD after the loop command of the channel-1 stream of song $2C, never read by the driver
    .byte $FD
B17D_977D:
    .byte $EA,$03,$D6,$02,$E3,$01,$C1,$91,$C1,$01,$C1,$51,$C1,$91,$51,$41
    .byte $21,$21,$91,$51,$91,$41,$C1,$41,$C1,$71,$C1,$41,$C1,$01,$C1,$41
    .byte $C1,$01,$C1,$01,$01,$01,$C1,$91,$C1,$51,$C1,$91,$C1,$41,$C1,$01
    .byte $C1,$71,$C1,$01,$C1,$01,$91,$51,$91,$51,$C1,$21,$C1,$01,$C1,$71
    .byte $C1,$01,$C1,$01,$01,$FE,$FF
; data region $2FB7C4-$2FB7C5 (sound): bank 17D $97C4-$97C5: loop address $977D of the loop command ending the channel-2 stream of song $2C; read by the stream parser when the song loops (the driver run in tools/musiclist.py reads $977D-$97C5)
    .addr B17D_977D             ; 97C4
; data region $2FB7C6-$2FB7C6 (unused): bank 17D $97C6: $FD after the loop command of the channel-2 stream of song $2C, never read by the driver
    .byte $FD
B17D_97C7:
    .byte $02,$00
    .addr B17D_97D1             ; 97C9
    .byte $01
    .addr B17D_9883             ; 97CC
    .byte $02
    .addr B17D_9922             ; 97CF
B17D_97D1:
    .byte $E9,$30,$EA,$03,$D5,$70,$02,$12,$E3,$02,$00,$01,$41,$73,$E4,$70
    .byte $90,$B1,$E3,$02,$00,$01,$41,$77,$52,$50,$51,$91,$E2,$03,$E3,$00
    .byte $50,$91,$52,$50,$51,$91,$E2,$07,$22,$20,$22,$E3,$B0,$B1,$71,$51
    .byte $21,$E4,$72,$70,$E3,$71,$51,$71,$51,$21,$E4,$B1,$70,$90,$B0,$E3
    .byte $00,$E4,$90,$B0,$E3,$00,$20,$E4,$70,$90,$B0,$E3,$00,$E4,$90,$B0
    .byte $E3,$00,$20,$E4,$72,$70,$E3,$70,$50,$40,$20,$07,$42,$40,$41,$01
    .byte $E4,$B3,$93,$E3,$52,$50,$51,$21,$E4,$B7,$E3,$92,$90,$91,$71,$51
    .byte $41,$21,$01,$E4,$70,$90,$B0,$E3,$00,$E4,$B0,$E3,$00,$20,$70,$07
    .byte $42,$40,$41,$01,$E4,$B3,$93,$E3,$52,$50,$51,$21,$E4,$B7,$E3,$92
    .byte $90,$91,$71,$51,$41,$21,$01,$E4,$70,$90,$B0,$E3,$00,$E4,$B0,$E3
    .byte $00,$20,$40,$20,$40,$50,$70,$50,$70,$90,$B0,$E2,$0F,$FE,$FF
; data region $2FB880-$2FB881 (sound): bank 17D $9880-$9881: loop address $97D1 of the loop command ending the channel-0 stream of song $2A (header $97C7); read by the stream parser when the song loops, which no recording reached (the driver run in tools/musiclist.py reads $97C7-$9881)
    .addr B17D_97D1             ; 9880
; data region $2FB882-$2FB882 (unused): bank 17D $9882: $FD after the loop command of the channel-0 stream of song $2A, never read by the driver
    .byte $FD
B17D_9883:
    .byte $EA,$03,$D5,$B1,$17,$72,$E4,$01,$71,$41,$71,$01,$71,$41,$71,$01
    .byte $71,$41,$71,$01,$71,$41,$71,$01,$91,$51,$91,$01,$91,$51,$91,$01
    .byte $91,$51,$91,$01,$91,$51,$91,$21,$71,$B1,$71,$21,$71,$B1,$71,$21
    .byte $71,$B1,$71,$21,$71,$B1,$71,$21,$21,$41,$41,$71,$71,$E3,$41,$41
    .byte $E4,$71,$71,$E3,$71,$21,$01,$71,$41,$71,$E4,$01,$91,$41,$91,$01
    .byte $91,$41,$91,$51,$51,$21,$21,$71,$71,$21,$21,$01,$91,$51,$41,$91
    .byte $71,$51,$41,$71,$71,$71,$71,$01,$71,$41,$71,$01,$41,$91,$41,$01
    .byte $41,$91,$41,$E3,$52,$50,$51,$21,$E4,$21,$71,$B1,$71,$E3,$92,$90
    .byte $91,$71,$51,$41,$21,$01,$E4,$21,$71,$21,$71,$71,$21,$21,$71,$01
    .byte $41,$71,$E3,$01,$E4,$01,$41,$71,$E3,$01,$FE,$FF
; data region $2FB91F-$2FB920 (sound): bank 17D $991F-$9920: loop address $9883 of the loop command ending the channel-1 stream of song $2A; read by the stream parser when the song loops (driver run reads $9883-$9920)
    .addr B17D_9883             ; 991F
; data region $2FB921-$2FB921 (unused): bank 17D $9921: $FD after the loop command of the channel-1 stream of song $2A, never read by the driver
    .byte $FD
B17D_9922:
    .byte $EA,$03,$D5,$02,$E3,$01,$C1,$01,$C1,$41,$C1,$01,$C1,$01,$01,$41
    .byte $C1,$71,$C1,$41,$C1,$51,$51,$51,$C1,$01,$C1,$91,$C1,$01,$C1,$91
    .byte $C1,$51,$C1,$91,$C1,$21,$C1,$71,$C1,$21,$C1,$71,$C1,$21,$21,$71
    .byte $C1,$71,$C1,$71,$C1,$21,$C1,$41,$C1,$21,$C1,$41,$C1,$21,$21,$21
    .byte $71,$01,$C1,$71,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $C1,$21,$C1,$C1,$21,$41,$41,$41,$C1,$21,$C1,$21,$C1,$21,$C1,$71
    .byte $C1,$01,$01,$01,$C1,$01,$01,$01,$C1,$41,$C1,$41,$41,$51,$51,$21
    .byte $C1,$21,$C1,$21,$21,$51,$C1,$51,$41,$51,$C1,$21,$C1,$21,$C1,$41
    .byte $C1,$21,$C1,$71,$C1,$01,$C1,$01,$C1,$01,$01,$01,$01,$FE,$FF
; data region $2FB9B1-$2FB9B2 (sound): bank 17D $99B1-$99B2: loop address $9922 of the loop command ending the channel-2 stream of song $2A; read by the stream parser when the song loops (driver run reads $9922-$99B2)
    .addr B17D_9922             ; 99B1
; data region $2FB9B3-$2FB9B3 (unused): bank 17D $99B3: $FD after the loop command of the channel-2 stream of song $2A, never read by the driver
    .byte $FD
B17D_99B4:
    .byte $02,$00
    .addr B17D_99BE             ; 99B6
    .byte $01
    .addr B17D_9A57             ; 99B9
    .byte $02
    .addr B17D_9AD3             ; 99BC
B17D_99BE:
    .byte $E9,$30,$EA,$05,$D5,$70,$02,$12,$E3,$90,$B0,$E2,$11,$E3,$90,$B0
    .byte $E2,$01,$E3,$90,$B0,$E2,$10,$E3,$B0,$90,$B0,$E2,$01,$E3,$90,$B0
    .byte $E2,$10,$E3,$B0,$90,$B0,$E2,$01,$41,$15,$40,$20,$11,$41,$E3,$81
    .byte $E2,$40,$20,$11,$41,$E3,$71,$E2,$40,$20,$11,$41,$E3,$81,$E2,$41
    .byte $E3,$93,$C1,$E2,$00,$E3,$A0,$91,$E2,$00,$E3,$A0,$81,$E2,$00,$E3
    .byte $A0,$90,$A0,$E2,$00,$E3,$A0,$81,$E2,$00,$E3,$B0,$90,$A0,$E2,$00
    .byte $E3,$A0,$81,$E2,$51,$E3,$95,$90,$B0,$E2,$00,$E3,$B0,$E2,$00,$20
    .byte $41,$E3,$90,$B0,$E2,$00,$E3,$B0,$E2,$00,$20,$41,$E3,$90,$B0,$E2
    .byte $00,$E3,$B0,$90,$B0,$E2,$00,$E3,$B0,$E2,$00,$20,$41,$E3,$41,$61
    .byte $81,$91,$81,$91,$FE,$FF
    .addr B17D_99BE             ; 9A54
; data region $2FBA56-$2FBA56 (unused): bank 17D $9A56: $FD after the loop command of the channel-0 stream of song $2B, never read by the driver
    .byte $FD
B17D_9A57:
    .byte $EA,$05,$D5,$B1,$17,$72,$C1,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$C1,$41,$C1,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$51,$E3,$01,$E4
    .byte $01,$E3,$01,$E4,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$91,$C1,$91,$C1
    .byte $91,$E3,$41,$01,$41,$E4,$91,$E3,$41,$01,$41,$E4,$91,$C1,$41,$C1
    .byte $41,$C1,$41,$C1,$41,$C1,$41,$FE,$FF
    .addr B17D_9A57             ; 9AD0
; data region $2FBAD2-$2FBAD2 (unused): bank 17D $9AD2: $FD after the loop command of the channel-1 stream of song $2B, never read by the driver
    .byte $FD
B17D_9AD3:
    .byte $EA,$05,$D5,$02,$C1,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3
    .byte $41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3
    .byte $41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3
    .byte $41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$C1
    .byte $41,$C1,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$51,$E3,$01,$E4,$01,$E3
    .byte $01,$E4,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$91,$C1,$91,$C1,$91,$E3
    .byte $41,$01,$41,$E4,$91,$E3,$41,$01,$41,$E4,$91,$C1,$41,$C1,$41,$C1
    .byte $41,$C1,$41,$C1,$41,$FE,$FF
; data region $2FBB4A-$2FBB4B (sound): bank 17D $9B4A-$9B4B: loop address $9AD3 ending the channel-2 stream of song $2B; read by the stream parser when the song loops (driver run reads $9AD3-$9B4B)
    .addr B17D_9AD3             ; 9B4A
; data region $2FBB4C-$2FBB4C (unused): bank 17D $9B4C: $FD after the loop command of the channel-2 stream of song $2B, never read by the driver
    .byte $FD
B17D_9B4D:
    .byte $00,$04
    .addr B17D_9B51             ; 9B4F
B17D_9B51:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B17D_9B57:
    .byte $00,$04
    .addr B17D_9B5B             ; 9B59
B17D_9B5B:
    .byte $08,$50,$8B,$00,$00,$51,$05,$60,$52,$FF
B17D_9B65:
    .byte $00,$04
    .addr B17D_9B69             ; 9B67
B17D_9B69:
    .byte $02,$A2,$98,$11,$20,$03,$07,$72,$05,$3F,$FF,$52,$27,$A0,$80,$72
    .byte $5D,$FF
B17D_9B7B:
    .byte $00,$04
    .addr B17D_9B7F             ; 9B7D
B17D_9B7F:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B17D_9B9A:
    .byte $00,$04
    .addr B17D_9B9E             ; 9B9C
B17D_9B9E:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B17D_9BB2:
    .byte $00,$05
    .addr B17D_9BB6             ; 9BB4
B17D_9BB6:
    .byte $01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD,$BC,$EF,$EF,$EE
    .byte $EF,$FF
B17D_9BC8:
    .byte $00,$04
    .addr B17D_9BCC             ; 9BCA
B17D_9BCC:
    .byte $03,$33,$83,$64,$33,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$00
    .byte $FF
B17D_9BDD:
    .byte $00,$05
    .addr B17D_9BE1             ; 9BDF
B17D_9BE1:
    .byte $01,$4E,$6E,$9E,$CE,$EE,$EE,$DE,$CE,$BE,$AE,$9E,$8E,$7E,$7E,$6E
    .byte $5E,$4E,$3E,$2E,$2E,$2E,$06,$FF
; data region $2FBBF9-$2FBBF9 (unused): bank 17D $9BF9: $FD after the $FF that ends the last sound-effect stream (sound 13, header $9BDD, stream $9BE1), never read by the driver
    .incbin "baserom.bin", $2FBBF9, $0407   ; never accessed in recorded play
