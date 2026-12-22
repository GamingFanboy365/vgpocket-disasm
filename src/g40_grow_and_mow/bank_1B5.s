; Grow and Mow -- bank $1B5, file $36A000-$36BFFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 1105, graphics 0, untouched 5093
.segment "BANK_1B5"

    .byte $0A
B1B5_8001:
    .addr B1B5_8029             ; 8001
    .addr B1B5_804D             ; 8003
    .addr B1B5_8071             ; 8005
    .addr B1B5_8095             ; 8007
    .addr B1B5_80B9             ; 8009
    .addr B1B5_80DD             ; 800B
    .addr B1B5_8101             ; 800D
    .addr B1B5_8125             ; 800F
    .addr B1B5_8149             ; 8011
    .addr B1B5_8165             ; 8013
    .addr B1B5_8191             ; 8015
    .addr B1B5_81BD             ; 8017
    .addr B1B5_8231             ; 8019
; data region $36A01B-$36A028 (table): sprite frame pointer table at $8001 of this bank, 20 words up to the first frame record, read by DrawSpriteRecord $F698 callers with the frame number
    .addr B1B5_8255             ; 801B
    .addr B1B5_8279             ; 801D
    .addr B1B5_829D             ; 801F
    .addr B1B5_82C1             ; 8021
    .addr B1B5_82E5             ; 8023
    .addr B1B5_8309             ; 8025
    .addr B1B5_832D             ; 8027
B1B5_8029:
    .byte $00,$00
    .addr B1B5_81F1             ; 802B
    .byte $00,$00,$00,$00,$00,$00,$07,$08,$19,$08,$07,$08,$19,$08,$08,$04
    .byte $F9,$F8,$01,$00,$F9,$00,$03,$00,$09,$F8,$05,$00,$09,$00,$07,$00
B1B5_804D:
; data region $36A04D-$36A05E (sprite): bank 1B5: bytes $804D-$805E of frame record $804D (entry $01 of the sprite frame table at $8001; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $08,$00
    .addr B1B5_81F1             ; 804F
    .byte $00,$00,$00,$00,$00,$00,$07,$08,$19,$08,$07,$08,$19,$08
; data region $36A05F-$36A05F (unused): bank 1B5 $805F: byte +$12 of the frame record at $804D (entry $01 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F698)
    .byte $10,$04,$F9,$F8,$09,$00,$F9,$00,$0B,$00,$09,$F8,$0D,$00,$09,$00
    .byte $0F,$00
B1B5_8071:
    .byte $10,$00
    .addr B1B5_81F1             ; 8073
    .byte $00,$00,$00,$00,$00,$00,$17,$08,$09,$08,$17,$08,$09,$08,$10,$04
    .byte $E9,$F8,$0F,$C0,$E9,$00,$0D,$C0,$F9,$F8,$0B,$C0,$F9,$00,$09,$C0
B1B5_8095:
; data region $36A095-$36A0A6 (sprite): bank 1B5: bytes $8095-$80A6 of frame record $8095 (entry $03 of the sprite frame table at $8001; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $10,$00
    .addr B1B5_81F1             ; 8097
    .byte $00,$00,$00,$00,$00,$00,$17,$08,$09,$08,$17,$08,$09,$08
; data region $36A0A7-$36A0A7 (unused): bank 1B5 $80A7: byte +$12 of the frame record at $8095 (entry $03 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F698)
    .byte $10,$04,$E9,$F8,$07,$C0,$E9,$00,$05,$C0,$F9,$F8,$03,$C0,$F9,$00
    .byte $01,$C0
B1B5_80B9:
    .byte $10,$00
    .addr B1B5_81F1             ; 80BB
    .byte $00,$00,$00,$00,$00,$00,$07,$17,$09,$09,$07,$17,$09,$09,$18,$04
    .byte $F9,$E9,$11,$00,$F9,$F1,$13,$00,$F9,$F9,$15,$00,$F9,$01,$17,$00
B1B5_80DD:
; data region $36A0DD-$36A0EE (sprite): bank 1B5: bytes $80DD-$80EE of frame record $80DD (entry $05 of the sprite frame table at $8001; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $18,$00
    .addr B1B5_81F1             ; 80DF
    .byte $00,$00,$00,$00,$00,$00,$07,$17,$09,$09,$07,$17,$09,$09
; data region $36A0EF-$36A0EF (unused): bank 1B5 $80EF: byte +$12 of the frame record at $80DD (entry $05 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F698)
    .byte $20,$04,$F9,$E9,$19,$00,$F9,$F1,$1B,$00,$F9,$F9,$1D,$00,$F9,$01
    .byte $1F,$00
B1B5_8101:
; data region $36A101-$36A112 (sprite): bank 1B5: bytes $8101-$8112 of frame record $8101 (entry $06 of the sprite frame table at $8001; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $20
B1B5_8102:
    .byte $00
    .addr B1B5_81F1             ; 8103
    .byte $00,$00,$00,$00,$00,$00,$07,$07,$09,$19,$07,$07,$09,$19
; data region $36A113-$36A113 (unused): bank 1B5 $8113: byte +$12 of the frame record at $8101 (entry $06 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F698)
    .byte $20,$04,$F9,$F9,$1F,$C0,$F9,$01,$1D,$C0,$F9,$09,$1B,$C0,$F9,$11
    .byte $19,$C0
B1B5_8125:
; data region $36A125-$36A136 (sprite): bank 1B5: bytes $8125-$8136 of frame record $8125 (entry $07 of the sprite frame table at $8001; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $20,$00
    .addr B1B5_81F1             ; 8127
    .byte $00,$00,$00,$00,$00,$00,$07,$07,$09,$19,$07,$07,$09,$19
; data region $36A137-$36A137 (unused): bank 1B5 $8137: byte +$12 of the frame record at $8125 (entry $07 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F698)
    .byte $20,$04,$F9,$F9,$17,$C0,$F9,$01,$15,$C0,$F9,$09,$13,$C0,$F9,$11
    .byte $11,$C0
B1B5_8149:
    .byte $20,$00
    .addr B1B5_81F1             ; 814B
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$00,$10,$10,$22,$02
    .byte $00,$00,$21,$00,$00,$08,$21,$00
B1B5_8165:
    .byte $22,$00
    .addr B1B5_81F1             ; 8167
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$20,$18,$00,$00,$20,$18,$2E,$06
    .byte $00,$00,$23,$00,$00,$08,$25,$00,$00,$10,$27,$00,$10,$00,$29,$00
    .byte $10,$08,$2B,$00,$10,$10,$2D,$00
B1B5_8191:
; data region $36A191-$36A1A2 (sprite): bank 1B5: bytes $8191-$81A2 of frame record $8191 (entry $0A of the sprite frame table at $8001; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $2E,$00
    .addr B1B5_81F1             ; 8193
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$20,$18,$00,$00,$20,$18
; data region $36A1A3-$36A1A3 (unused): bank 1B5 $81A3: byte +$12 of the frame record at $8191 (entry $0A of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F698)
    .byte $3A,$06,$00,$00,$2F,$00,$00,$08,$31,$00,$00,$10,$33,$00,$10,$00
    .byte $35,$00,$10,$08,$37,$00,$10,$10,$39,$00
B1B5_81BD:
    .byte $40,$00
    .addr B1B5_81F1             ; 81BF
    .byte $00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$10,$08
    .byte $F8,$E0,$01,$00,$F8,$E8,$03,$00,$F8,$F0,$05,$00,$F8,$F8,$07,$00
    .byte $F8,$00,$09,$00,$F8,$08,$0B,$00,$F8,$10,$0D,$00,$F8,$18,$0F,$00
B1B5_81F1:
; data region $36A1F1-$36A1F1 (palette): bank 1B5: colour 0 of the 16-colour sprite palette at $81F1 that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $14,$17,$27,$07,$11,$3C,$20,$18,$1A,$09,$29,$28,$2C,$01,$0E,$16
; data region $36A201-$36A230 (unused): bank 1B5 $8201-$8230: colours of palettes 2-4 of the 64-byte sprite palette block at $81F1 (all $0E, black); frame records point only to its first palette $81F1
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B1B5_8231:
    .byte $80,$00
    .addr B1B5_8351             ; 8233
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18,$08,$04
    .byte $F8,$E8,$01,$00,$F8,$F0,$03,$00,$F8,$08,$05,$00,$F8,$10,$07,$00
B1B5_8255:
; data region $36A255-$36A266 (sprite): bank 1B5: bytes $8255-$8266 of frame record $8255 (entry $0D of the sprite frame table at $8001; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $88,$00
    .addr B1B5_8351             ; 8257
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18
; data region $36A267-$36A267 (unused): bank 1B5 $8267: byte +$12 of the frame record at $8255 (entry $0D of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F698)
    .byte $10
; data region $36A268-$36A278 (sprite): frame 13 (pointer $8255): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F698 (LDY #$13)
    .byte $04,$F8,$E8,$09,$00,$F8,$F0,$0B,$00,$F8,$08,$0D,$00,$F8,$10,$0F
    .byte $00
B1B5_8279:
    .byte $90,$00
    .addr B1B5_8351             ; 827B
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18,$10,$04
    .byte $F8,$E8,$07,$C0,$F8,$F0,$05,$C0,$F8,$08,$03,$C0,$F8,$10,$01,$C0
B1B5_829D:
; data region $36A29D-$36A2AE (sprite): bank 1B5: bytes $829D-$82AE of frame record $829D (entry $0F of the sprite frame table at $8001; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $90,$00
    .addr B1B5_8351             ; 829F
    .byte $00,$00,$00,$00,$00,$00,$08,$18,$08,$18,$08,$18,$08,$18
; data region $36A2AF-$36A2AF (unused): bank 1B5 $82AF: byte +$12 of the frame record at $829D (entry $0F of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F698)
    .byte $10
; data region $36A2B0-$36A2C0 (sprite): frame 15 (pointer $829D): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F698 (LDY #$13)
    .byte $04,$F8,$E8,$0F,$C0,$F8,$F0,$0D,$C0,$F8,$08,$0B,$C0,$F8,$10,$09
    .byte $C0
B1B5_82C1:
    .byte $90,$00
    .addr B1B5_8351             ; 82C3
    .byte $00,$00,$00,$00,$00,$00,$18,$08,$18,$08,$18,$08,$18,$08,$18,$04
    .byte $E8,$F8,$11,$00,$E8,$00,$13,$00,$08,$F8,$15,$00,$08,$00,$17,$00
B1B5_82E5:
; data region $36A2E5-$36A2F6 (sprite): bank 1B5: bytes $82E5-$82F6 of frame record $82E5 (entry $11 of the sprite frame table at $8001; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $98,$00
    .addr B1B5_8351             ; 82E7
    .byte $00,$00,$00,$00,$00,$00,$18,$08,$18,$08,$18,$08,$18,$08
; data region $36A2F7-$36A2F7 (unused): bank 1B5 $82F7: byte +$12 of the frame record at $82E5 (entry $11 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F698)
    .byte $20
; data region $36A2F8-$36A308 (sprite): frame 17 (pointer $82E5): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F698 (LDY #$13)
    .byte $04,$E8,$F8,$19,$00,$E8,$00,$1B,$00,$08,$F8,$1D,$00,$08,$00,$1F
    .byte $00
B1B5_8309:
    .byte $A0,$00
    .addr B1B5_8351             ; 830B
    .byte $00,$00,$00,$00,$00,$00,$18,$08,$18,$08,$18,$08,$18,$08,$20,$04
    .byte $E8,$F8,$17,$C0,$E8,$00,$15,$C0,$08,$F8,$13,$C0,$08,$00,$11,$C0
B1B5_832D:
; data region $36A32D-$36A33E (sprite): bank 1B5: bytes $832D-$833E of frame record $832D (entry $13 of the sprite frame table at $8001; DrawObject reads the record: CHR address +0, palette pointers +2-+9, hitbox +$0A-+$11 when the frame is set up (+$12 is not read), then the sprite count +$13 and 4 bytes per sprite, $14 + 4 * count bytes in all)
    .byte $A0,$00
    .addr B1B5_8351             ; 832F
    .byte $00,$00,$00,$00,$00,$00,$18,$08,$18,$08,$18,$08,$18,$08
; data region $36A33F-$36A33F (unused): bank 1B5 $833F: byte +$12 of the frame record at $832D (entry $13 of the sprite frame table at $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and the sprite drawer starts at the count +$13 (LDY #$13 at $F698)
    .byte $20
; data region $36A340-$36A350 (sprite): frame 19 (pointer $832D): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F698 (LDY #$13)
    .byte $04,$E8,$F8,$1F,$C0,$E8,$00,$1D,$C0,$08,$F8,$1B,$C0,$08,$00,$19
    .byte $C0
B1B5_8351:
; data region $36A351-$36A351 (palette): bank 1B5: colour 0 of the 16-colour sprite palette at $8351 that frame records point to (palette pointers +2-+9); SetObjectPalettes reads colours 1-15 only
    .byte $14,$17,$27,$07,$11,$3C,$20,$18,$1A,$09,$29,$28,$2C,$01,$0E,$16
; data region $36A361-$36A37B (unused): bank 1B5 $8361-$837B: colours of palettes 2 and 3 of the 64-byte sprite palette block at $8351 (all $0E); frame records point only to its first palette $8351 (the rest of the block is identified)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
StopAllSounds:
; clear the sound number of all six channels, then SilenceApu
    LDA #$00                    ; 8391
    STX SndPtr                  ; 8393
    TAX                         ; 8395
B1B5_8396:
    STA SndChanSound,X          ; 8396
    INX                         ; 8399
    CPX #$06                    ; 839A
    BCC B1B5_8396               ; 839C
    STA SndFrameDivider         ; 839E
    LDX SndPtr                  ; 83A1
SilenceApu:
; triangle off and on, square/noise volume $30, sweeps $7F (ApuWriteDelay after each write)
    LDA #$0B                    ; 83A3
    STA SND_CHN                 ; 83A5
    LDA #$00                    ; 83A8
    STA TRI_LINEAR              ; 83AA
    LDA #$0F                    ; 83AD
    STA SND_CHN                 ; 83AF
    LDA #$30                    ; 83B2
    STA SQ1_VOL                 ; 83B4
    JSR ApuWriteDelay           ; 83B7
    STA SQ2_VOL                 ; 83BA
    JSR ApuWriteDelay           ; 83BD
    STA NOISE_VOL               ; 83C0
    JSR ApuWriteDelay           ; 83C3
    LDA #$7F                    ; 83C6
    JSR ApuWriteDelay           ; 83C8
    STA SQ1_SWEEP               ; 83CB
    JSR ApuWriteDelay           ; 83CE
    STA SQ2_SWEEP               ; 83D1
    RTS                         ; 83D4
PlaySound:
; A = sound number: kept in RAM; >= $37 goes elsewhere, >= $28 StopAllSounds first; then StartSoundTracks
    STA SndCurSound             ; 83D5
    CMP #$37                    ; 83D8
    BCC B1B5_83DF               ; 83DA
    JMP PlayDmcSample           ; 83DC
B1B5_83DF:
    CMP #$28                    ; 83DF
    BCC B1B5_83E6               ; 83E1
    JSR StopAllSounds           ; 83E3
B1B5_83E6:
    JMP StartSoundTracks        ; 83E6
StartSoundTracks:
; the sound's track list from a pointer table: for each track, if the sound outranks the channel's current one, set the channel's data pointer and reset its state
    STX SndScratch              ; 83E9
    STY SndScratch+1            ; 83EB
    LDA SndCurSound             ; 83ED
    ASL A                       ; 83F0
    TAY                         ; 83F1
    LDA B1B5_945C,Y             ; 83F2
    STA SndHeaderPtr            ; 83F5
    INY                         ; 83F7
    LDA B1B5_945C,Y             ; 83F8
    STA SndHeaderPtr+1          ; 83FB
    LDY #$00                    ; 83FD
    LDA (SndHeaderPtr),Y        ; 83FF
    STA SndTrackCount           ; 8401
B1B5_8403:
    INY                         ; 8403
    LDA (SndHeaderPtr),Y        ; 8404
    TAX                         ; 8406
    LDA SndCurSound             ; 8407
    CMP SndChanSound,X          ; 840A
    BCS B1B5_8414               ; 840D
    INY                         ; 840F
    INY                         ; 8410
    JMP B1B5_847A               ; 8411
B1B5_8414:
    INY                         ; 8414
    LDA (SndHeaderPtr),Y        ; 8415
    STA SndStreamLo,X           ; 8417
    STA SndTrackPtr             ; 841A
    INY                         ; 841C
    LDA (SndHeaderPtr),Y        ; 841D
    STA SndStreamHi,X           ; 841F
    STA SndTrackPtr+1           ; 8422
    LDA #$00                    ; 8424
    STA SndLoopCount,X          ; 8426
    LDA #$01                    ; 8429
    STA SndNoteTimer,X          ; 842B
    CPX #$03                    ; 842E
    BEQ B1B5_845E               ; 8430
    LDA #$F8                    ; 8432
    STA SndPeriodHiLast,X       ; 8434
    CPX #$05                    ; 8437
    BEQ B1B5_845E               ; 8439
    LDA #$00                    ; 843B
    STA SndChanMode,X           ; 843D
    STA SndVolumeLimit,X        ; 8440
    STA SndPeriodOffset,X       ; 8443
    CPX #$04                    ; 8446
    BEQ B1B5_845E               ; 8448
    STA SndTranspose,X          ; 844A
    CPX #$02                    ; 844D
    BEQ B1B5_845E               ; 844F
    STA SndAltDuty,X            ; 8451
    LDA #$01                    ; 8454
    STA SndPitchEnvDelay,X      ; 8456
    LDA #$80                    ; 8459
    STA SndEchoMode,X           ; 845B
B1B5_845E:
    STY SndPtr                  ; 845E
    LDY #$00                    ; 8460
    LDA (SndTrackPtr),Y         ; 8462
    INY                         ; 8464
    CMP #$10                    ; 8465
    BCC B1B5_846E               ; 8467
    CPX #$04                    ; 8469
    BEQ B1B5_846E               ; 846B
    DEY                         ; 846D
B1B5_846E:
    TYA                         ; 846E
    STA SndChanFlags,X          ; 846F
    LDY SndPtr                  ; 8472
    LDA SndCurSound             ; 8474
    STA SndChanSound,X          ; 8477
B1B5_847A:
    DEC SndTrackCount           ; 847A
    BMI B1B5_8481               ; 847C
    JMP B1B5_8403               ; 847E
B1B5_8481:
    LDX SndScratch              ; 8481
    LDY SndScratch+1            ; 8483
    RTS                         ; 8485
; data region $36A486-$36A486 (unused): bank 1B5 $8486: first byte (STA opcode) of the sound driver's mute routine at $8486 (STA $0C6F / CMP #$00 / BEQ $8490 / JMP $83A3 / LDA $0C1D / BNE $84A1 / LDA $0C19 / BEQ $84A1 / LDX #$00 / LDY #$00 / JSR $84AC / RTS; the rest is noted at $8487); its only caller is the JSR $8486 at $84F0 in the sound driver's frame-divider entry $84D2 (LDA $0C7C / BEQ / INC ... RTS, then at $84E8 the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 1B0-1B7 gives $84D2 or $84E8 (the live driver enters at $84F3, the instruction after that JSR), and none gives an address inside the routine; the read flag in the log is only the discarded read after the RTS at $8485
    .byte $8D
; data region $36A487-$36A4A1 (unused): bank 1B5 $8487-$84A1: the rest of the sound driver routine at $8486 (STA $0C6F, CMP #0, BEQ, JMP $83A3, else unless channel 0 is busy JSR RestoreMusicChannel $84AC for channel 0, RTS), the same code as ApplySoundMute in Fun Moves ($0FD:$80F6); its only caller is the JSR $8486 at $84EF inside the uncalled entry at $84D2
    .byte $6F,$0C,$C9,$00,$F0,$03,$4C,$A3,$83,$AD,$1D,$0C,$D0,$0C,$AD,$19
    .byte $0C,$F0,$07,$A2,$00,$A0,$00,$20,$AC,$84,$60
B1B5_84A2:
    LDA #$30                    ; 84A2
    STA SQ1_VOL,X               ; 84A4
    JSR ApuWriteDelay           ; 84A7
    BNE B1B5_84BE               ; 84AA
RestoreMusicChannel:
; sound driver: when an effect channel ends, rewrites the music channel's volume and period registers unless it is resting (same code as RestoreMusicChannel in other games)
    LDA SndChanFlags,X          ; 84AC
    AND #$41                    ; 84AF
    ORA SndMuteFlag             ; 84B1
    BNE B1B5_84A2               ; 84B4
    LDA SndChanVolume,X         ; 84B6
    JSR RefreshChannelVolume    ; 84B9
    LDX #$00                    ; 84BC
B1B5_84BE:
    LDA SndPeriodLoLast,X       ; 84BE
    STA SQ1_LO,Y                ; 84C1
    JSR ApuWriteDelay           ; 84C4
    LDA SndPeriodHiLast,X       ; 84C7
    ORA #$08                    ; 84CA
    STA SQ1_HI,Y                ; 84CC
    JMP ApuWriteDelay           ; 84CF
; data region $36A4D2-$36A4F2 (unused): bank 1B5 $84D2-$84F2: sound driver entry that nothing calls: frame divider ($0C7C, counter $0C82), then the mute check with JSR $8486 when $0C12 differs from $0C7B, then runs into UpdateSoundChannels $84F3; the same library code as the never-run entry at $8142 in Fun Moves; no JSR/JMP operand, word or immediate pair gives $84D2
    .byte $AD,$7C,$0C,$F0,$11,$EE,$82,$0C,$AD,$82,$0C,$CD,$7C,$0C,$D0,$06
    .byte $A9,$00,$8D,$82,$0C,$60,$AD,$12,$0C,$CD,$7B,$0C,$F0,$03,$20,$86
    .byte $84
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for each channel that has a sound
    LDX #$00                    ; 84F3
    LDY #$00                    ; 84F5
B1B5_84F7:
    STX SndCurChannel           ; 84F7
    STY SndCurRegOffset         ; 84FA
    LDA SndChanSound,X          ; 84FD
    BEQ B1B5_8505               ; 8500
    JSR UpdateSoundChannel      ; 8502
B1B5_8505:
    INX                         ; 8505
    CPX #$06                    ; 8506
    BEQ B1B5_8511               ; 8508
    LDA B1B5_9157,X             ; 850A
    TAY                         ; 850D
    JMP B1B5_84F7               ; 850E
B1B5_8511:
    RTS                         ; 8511
UpdateSoundChannel:
; count down the channel's note timer and read its next commands, or run its envelope
    JSR SelectSoundStubY        ; 8512
    LDA SndMuteFlag             ; 8515
    BEQ B1B5_8521               ; 8518
    LDA SndChanSound,X          ; 851A
    CMP #$27                    ; 851D
    BNE B1B5_8511               ; 851F
B1B5_8521:
    DEC SndNoteTimer,X          ; 8521
    BNE B1B5_8538               ; 8524
    LDY #$00                    ; 8526
    LDA SndStreamLo,X           ; 8528
    STA SndStreamPtr            ; 852B
    LDA SndStreamHi,X           ; 852D
    STA SndStreamPtr+1          ; 8530
    LDA SndChanFlags,X          ; 8532
    JMP RunSoundStream          ; 8535
B1B5_8538:
    CPX #$02                    ; 8538
    BEQ B1B5_85AD               ; 853A
    BCS B1B5_8511               ; 853C
    LDA SndChanFlags,X          ; 853E
    AND #$41                    ; 8541
    BNE B1B5_8511               ; 8543
    LDA SndEchoMode,X           ; 8545
    BMI B1B5_856E               ; 8548
    LDA SndChanTempo,X          ; 854A
; data region $36A54D-$36A54D (code): code reachable from executed code but not decoded: BMI fall-through at $8548
    STA SndPtr                  ; 854D
; data region $36A54F-$36A56D (code): code reachable from executed code but not decoded: STA fall-through at $854D, reached by BMI fall-through at $8548
    LDA SndEchoMode,X           ; 854F
    AND #$10                    ; 8552
    BEQ B1B5_855B               ; 8554
    LDA SndPtr                  ; 8556
    ASL A                       ; 8558
    STA SndPtr                  ; 8559
B1B5_855B:
    LDA SndNoteTimer,X          ; 855B
B1B5_855E:
    SEC                         ; 855E
    SBC SndPtr                  ; 855F
    BEQ B1B5_859D               ; 8561
    BCS B1B5_855E               ; 8563
B1B5_8565:
    LDA SndChanFlags,X          ; 8565
    AND #$06                    ; 8568
    CMP #$06                    ; 856A
    BEQ B1B5_857D               ; 856C
B1B5_856E:
    LDA SndChanMode,X           ; 856E
    AND #$10                    ; 8571
    BEQ B1B5_857D               ; 8573
    DEC SndPitchEnvDelay,X      ; 8575
    BNE B1B5_857D               ; 8578
    INC SndPitchEnvDelay,X      ; 857A
B1B5_857D:
    DEC SndVolEnvDelay,X        ; 857D
    BNE B1B5_859C               ; 8580
    INC SndVolEnvDelay,X        ; 8582
    JSR CheckNoteRelease        ; 8585
    LDA SndChanFlags,X          ; 8588
    AND #$06                    ; 858B
    TAY                         ; 858D
    LDA B1B5_915D,Y             ; 858E
    STA SndPtr                  ; 8591
    INY                         ; 8593
    LDA B1B5_915D,Y             ; 8594
    STA SndPtr+1                ; 8597
    JMP (SndPtr)                ; 8599
B1B5_859C:
    RTS                         ; 859C
B1B5_859D:
; data region $36A59D-$36A59D (code): bank 1B5 $859D: first byte (LDA opcode) of LDA $0CA3,X / STA $9E / LDA $0CA6,X / STA $9F / JSR $8BC2 / JMP $8565, the target of BEQ $859D at $8561 in the sound channel update: on the not-taken side of the BMI at $8548 (LDA $0CCD,X there; always taken in the recordings) the code LDA $0C13,X / SEC / SBC $94 / BEQ $859D branches here when the two are equal; the read flag in the log is only the discarded read after the RTS at $859C; the rest is noted at $859E
    LDA SndNotePeriodLo,X       ; 859D
    STA SndPeriod               ; 85A0
    LDA SndNotePeriodHi,X       ; 85A2
    STA SndPeriod+1             ; 85A5
    JSR StorePeriodHistory      ; 85A7
    JMP B1B5_8565               ; 85AA
B1B5_85AD:
    INC SndTriangleTick         ; 85AD
    LDA SndTriangleTick         ; 85B0
    AND #$40                    ; 85B3
    BNE B1B5_85D8               ; 85B5
    LDA SndTriangleTick         ; 85B7
    AND #$0F                    ; 85BA
    BNE B1B5_85D8               ; 85BC
    LDA SndNoteLevel,X          ; 85BE
    BEQ B1B5_85D8               ; 85C1
    CMP #$80                    ; 85C3
    BCS B1B5_85D8               ; 85C5
    LDA SndTriLinear            ; 85C7
    SEC                         ; 85CA
    SBC #$40                    ; 85CB
    BCC B1B5_85D8               ; 85CD
    STA SndTriLinear            ; 85CF
    STA TRI_LINEAR              ; 85D2
    JSR ApuWriteDelay           ; 85D5
B1B5_85D8:
    RTS                         ; 85D8
StepVolumeEnvelope:
; envelope table entry for the channel: duration in the high nibble, volume in the low, $FE loops; volume | duty to the channel's volume register
    LDA SndVolEnvelope,X        ; 85D9
    ASL A                       ; 85DC
    TAY                         ; 85DD
    LDA B1B5_91D5,Y             ; 85DE
    STA SndPtr                  ; 85E1
    INY                         ; 85E3
    LDA B1B5_91D5,Y             ; 85E4
    STA SndPtr+1                ; 85E7
B1B5_85E9:
    LDA SndVolEnvStep,X         ; 85E9
    TAY                         ; 85EC
    LDA (SndPtr),Y              ; 85ED
    CMP #$FB                    ; 85EF
    BCS B1B5_864E               ; 85F1
    CMP #$10                    ; 85F3
    BCC B1B5_85FE               ; 85F5
    LSR A                       ; 85F7
    LSR A                       ; 85F8
    LSR A                       ; 85F9
    LSR A                       ; 85FA
    STA SndVolEnvDelay,X        ; 85FB
B1B5_85FE:
    INC SndVolEnvStep,X         ; 85FE
    LDA (SndPtr),Y              ; 8601
    AND #$0F                    ; 8603
    BEQ SetChannelVolume        ; 8605
    SEC                         ; 8607
    SBC SndVolumeDrop,X         ; 8608
    BCC B1B5_8611               ; 860B
    BEQ B1B5_8611               ; 860D
    BNE SetChannelVolume        ; 860F
B1B5_8611:
    LDA #$01                    ; 8611
SetChannelVolume:
; sound driver: A stored as the channel volume, then falls into RefreshChannelVolume (same code as SetChannelVolume in other games)
    STA SndChanVolume,X         ; 8613
RefreshChannelVolume:
; sound driver: channel volume less its fade, ORed with the duty, to the channel's volume register unless the channel is taken over (same code as RefreshChannelVolume in other games)
    ORA SndChanVolume,X         ; 8616
    BEQ B1B5_8623               ; 8619
    SEC                         ; 861B
    SBC SndVolumeLimit,X        ; 861C
    BCC B1B5_8640               ; 861F
    BEQ B1B5_8640               ; 8621
B1B5_8623:
    STA SndPtr                  ; 8623
    LDA SndChanMode,X           ; 8625
    AND #$20                    ; 8628
    BNE B1B5_8644               ; 862A
    LDA SndPtr                  ; 862C
    ORA SndChanDuty,X           ; 862E
B1B5_8631:
    JSR GetChannelRegOffset     ; 8631
    BCS B1B5_863C               ; 8634
    STA SQ1_VOL,X               ; 8636
    JSR ApuWriteDelay           ; 8639
B1B5_863C:
    LDX SndCurChannel           ; 863C
    RTS                         ; 863F
B1B5_8640:
    LDA #$01                    ; 8640
    BNE B1B5_8623               ; 8642
B1B5_8644:
    LDA SndAltDuty,X            ; 8644
    AND #$F0                    ; 8647
    ORA SndPtr                  ; 8649
    JMP B1B5_8631               ; 864B
B1B5_864E:
    CMP #$FE                    ; 864E
    BEQ B1B5_8660               ; 8650
    BCS B1B5_86D3               ; 8652
    INC SndVolEnvStep,X         ; 8654
    LDA SndVolEnvStep,X         ; 8657
    STA SndVolEnvLoopStep,X     ; 865A
    JMP B1B5_85E9               ; 865D
B1B5_8660:
    INY                         ; 8660
    INC SndVolEnvLoopCount,X    ; 8661
    LDA (SndPtr),Y              ; 8664
    CMP SndVolEnvLoopCount,X    ; 8666
    BNE B1B5_867C               ; 8669
    LDA #$00                    ; 866B
    STA SndVolEnvLoopCount,X    ; 866D
    STA SndVolEnvLoopStep,X     ; 8670
    INC SndVolEnvStep,X         ; 8673
    INC SndVolEnvStep,X         ; 8676
    JMP B1B5_85E9               ; 8679
B1B5_867C:
    LDA SndVolEnvLoopStep,X     ; 867C
    STA SndVolEnvStep,X         ; 867F
    JMP B1B5_85E9               ; 8682
B1B5_8685:
; data region $36A685-$36A698 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $858B
    DEC SndVolEnvStep,X         ; 8685
    BMI B1B5_86D3               ; 8688
    DEC SndChanVolume,X         ; 868A
    BMI B1B5_8695               ; 868D
    LDA SndChanVolume,X         ; 868F
    JMP SetChannelVolume        ; 8692
B1B5_8695:
    INC SndChanVolume,X         ; 8695
    RTS                         ; 8698
B1B5_8699:
    LDA SndChanFlags,X          ; 8699
    AND #$02                    ; 869C
    BNE B1B5_86EA               ; 869E
CheckNoteRelease:
; sound driver: when the note time left drops below the release point, sets the release bits of the channel flags (same code as CheckNoteRelease in other games)
    LDA SndChanFlags,X          ; 86A0
    AND #$06                    ; 86A3
    CMP #$06                    ; 86A5
    BEQ B1B5_86DD               ; 86A7
    LDA SndNoteTimer,X          ; 86A9
    CMP SndReleaseTime,X        ; 86AC
    BCS B1B5_86DD               ; 86AF
    LDA SndChanFlags,X          ; 86B1
    ORA #$06                    ; 86B4
    STA SndChanFlags,X          ; 86B6
    LDA SndAltDuty,X            ; 86B9
    AND #$0C                    ; 86BC
    BNE B1B5_86DE               ; 86BE
    JMP SetAltDutyFlagFromBit1  ; 86C0
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel flags when bit 1 of the channel's envelope byte is set (same code as SetAltDutyFlagFromBit1 in other games)
    LDA SndAltDuty,X            ; 86C3
    AND #$02                    ; 86C6
    BEQ B1B5_86D2               ; 86C8
    LDA SndChanMode,X           ; 86CA
    ORA #$20                    ; 86CD
    STA SndChanMode,X           ; 86CF
B1B5_86D2:
    RTS                         ; 86D2
B1B5_86D3:
    LDA SndChanFlags,X          ; 86D3
    ORA #$04                    ; 86D6
    AND #$FD                    ; 86D8
    STA SndChanFlags,X          ; 86DA
B1B5_86DD:
    RTS                         ; 86DD
B1B5_86DE:
    LSR A                       ; 86DE
    LSR A                       ; 86DF
    STA SndPtr                  ; 86E0
    JSR SetAltDutyFlagFromBit1  ; 86E2
    LDA SndPtr                  ; 86E5
    JMP SetChannelVolume        ; 86E7
B1B5_86EA:
    LDA SndEchoMode,X           ; 86EA
    BMI B1B5_8719               ; 86ED
    STY SndPtr                  ; 86EF
    LDA SndEchoMode,X           ; 86F1
    AND #$0F                    ; 86F4
    STA SndScratch              ; 86F6
    LDA SndPeriodHistIndex,X    ; 86F8
    SEC                         ; 86FB
    SBC #$01                    ; 86FC
    AND #$03                    ; 86FE
    SEC                         ; 8700
    SBC SndScratch              ; 8701
    AND #$03                    ; 8703
    CPX #$01                    ; 8705
    BNE B1B5_870B               ; 8707
    ORA #$04                    ; 8709
B1B5_870B:
    TAY                         ; 870B
    LDA SndPeriodHistLo,Y       ; 870C
    STA SndPeriod               ; 870F
    LDA SndPeriodHistHi,Y       ; 8711
    STA SndPeriod+1             ; 8714
    JSR WritePeriodRegisters    ; 8716
B1B5_8719:
    LDA SndAltDuty,X            ; 8719
    AND #$0C                    ; 871C
    BNE B1B5_86DD               ; 871E
    LDA SndVolEnvelope,X        ; 8720
    BMI B1B5_874A               ; 8723
    LDA SndVolEnvStep,X         ; 8725
    BMI B1B5_874A               ; 8728
    DEC SndFadeTimer,X          ; 872A
    BEQ B1B5_8732               ; 872D
    JMP StepVolumeEnvelope      ; 872F
B1B5_8732:
    INC SndVolumeDrop,X         ; 8732
    LDA SndVolumeDrop,X         ; 8735
    CMP #$10                    ; 8738
    BCC B1B5_8741               ; 873A
    LDA #$0F                    ; 873C
    STA SndVolumeDrop,X         ; 873E
B1B5_8741:
    LDA SndFadeRate,X           ; 8741
    STA SndFadeTimer,X          ; 8744
    JMP StepVolumeEnvelope      ; 8747
B1B5_874A:
    DEC SndFadeTimer,X          ; 874A
    BNE B1B5_86DD               ; 874D
    LDA SndFadeRate,X           ; 874F
    STA SndFadeTimer,X          ; 8752
    DEC SndChanVolume,X         ; 8755
    BMI B1B5_8763               ; 8758
    LDA #$01                    ; 875A
    CMP SndChanVolume,X         ; 875C
    BEQ B1B5_8763               ; 875F
    BCS B1B5_8769               ; 8761
B1B5_8763:
    LDA SndChanVolume,X         ; 8763
    JMP RefreshChannelVolume    ; 8766
B1B5_8769:
    INC SndChanVolume,X         ; 8769
    RTS                         ; 876C
UpdatePitchEnvelope:
; sound driver: next step of the channel's pitch envelope, scaled (ScalePitchStep), added to or subtracted from the period (same code as UpdatePitchEnvelope in other games)
    LDA SndPitchEnvelope,X      ; 876D
    ASL A                       ; 8770
    TAY                         ; 8771
    LDA B1B5_91D5,Y             ; 8772
    STA SndPtr                  ; 8775
    INY                         ; 8777
    LDA B1B5_91D5,Y             ; 8778
    STA SndPtr+1                ; 877B
    LDA SndPitchEnvStep,X       ; 877D
    TAY                         ; 8780
    LDA (SndPtr),Y              ; 8781
    CMP #$FB                    ; 8783
    BCS B1B5_87F9               ; 8785
    CMP #$10                    ; 8787
    BCC B1B5_8792               ; 8789
    LSR A                       ; 878B
    LSR A                       ; 878C
    LSR A                       ; 878D
    LSR A                       ; 878E
    STA SndPitchEnvDelay,X      ; 878F
B1B5_8792:
    INC SndPitchEnvStep,X       ; 8792
    LDA (SndPtr),Y              ; 8795
    AND #$0F                    ; 8797
    STA SndPtr                  ; 8799
    CMP #$08                    ; 879B
    BCS B1B5_87A6               ; 879D
    JSR ScalePitchStep          ; 879F
    JSR AddPitchStep            ; 87A2
    RTS                         ; 87A5
B1B5_87A6:
    LDA #$10                    ; 87A6
    SEC                         ; 87A8
    SBC SndPtr                  ; 87A9
    STA SndPtr                  ; 87AB
    JSR ScalePitchStep          ; 87AD
    JSR SubtractPitchStep       ; 87B0
    RTS                         ; 87B3
ScalePitchStep:
; sound driver: the step value times the channel's pitch-step scale, by repeated addition (same code as ScalePitchStep in other games)
    LDA SndPitchEnvScale,X      ; 87B4
    TAX                         ; 87B7
    LDA SndPtr                  ; 87B8
B1B5_87BA:
    DEX                         ; 87BA
    BEQ B1B5_87C3               ; 87BB
    CLC                         ; 87BD
    ADC SndPtr                  ; 87BE
    JMP B1B5_87BA               ; 87C0
B1B5_87C3:
    LDX SndCurChannel           ; 87C3
    STA SndPtr                  ; 87C6
    RTS                         ; 87C8
AddPitchStep:
; sound driver: period work bytes = the channel's base period + A (same code as AddPitchStep in other games)
    CLC                         ; 87C9
    ADC SndNotePeriodLo,X       ; 87CA
    STA SndPeriod               ; 87CD
    BCC B1B5_87D9               ; 87CF
    LDA SndNotePeriodHi,X       ; 87D1
    STA SndPeriod+1             ; 87D4
    INC SndPeriod+1             ; 87D6
    RTS                         ; 87D8
B1B5_87D9:
    LDA SndNotePeriodHi,X       ; 87D9
    STA SndPeriod+1             ; 87DC
    RTS                         ; 87DE
SubtractPitchStep:
; sound driver: period work bytes = the channel's base period minus the step value (same code as SubtractPitchStep in other games)
    LDA SndNotePeriodLo,X       ; 87DF
    SEC                         ; 87E2
    SBC SndPtr                  ; 87E3
    BCS B1B5_87F1               ; 87E5
    STA SndPeriod               ; 87E7
    LDA SndNotePeriodHi,X       ; 87E9
    STA SndPeriod+1             ; 87EC
    DEC SndPeriod+1             ; 87EE
    RTS                         ; 87F0
B1B5_87F1:
    STA SndPeriod               ; 87F1
    LDA SndNotePeriodHi,X       ; 87F3
    STA SndPeriod+1             ; 87F6
    RTS                         ; 87F8
B1B5_87F9:
    CMP #$FE                    ; 87F9
    BEQ B1B5_880B               ; 87FB
    BCS B1B5_8830               ; 87FD
    INC SndPitchEnvStep,X       ; 87FF
    LDA SndPitchEnvStep,X       ; 8802
    STA SndPitchEnvLoopStep,X   ; 8805
    JMP UpdatePitchEnvelope     ; 8808
B1B5_880B:
    INY                         ; 880B
    INC SndPitchEnvLoopCount,X  ; 880C
    LDA (SndPtr),Y              ; 880F
    CMP SndPitchEnvLoopCount,X  ; 8811
    BNE B1B5_8827               ; 8814
    LDA #$00                    ; 8816
    STA SndPitchEnvLoopCount,X  ; 8818
    STA SndPitchEnvLoopStep,X   ; 881B
    INC SndPitchEnvStep,X       ; 881E
    INC SndPitchEnvStep,X       ; 8821
    JMP UpdatePitchEnvelope     ; 8824
B1B5_8827:
    LDA SndPitchEnvLoopStep,X   ; 8827
    STA SndPitchEnvStep,X       ; 882A
    JMP UpdatePitchEnvelope     ; 882D
B1B5_8830:
    LDA #$FF                    ; 8830
    STA SndPitchEnvDelay,X      ; 8832
    RTS                         ; 8835
RunSoundStream:
; A = channel flags: bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0
    LSR A                       ; 8836
    BCC ParseCommandsFormat0    ; 8837
    JMP ParseCommandsFormat1    ; 8839
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a table, other bytes are notes (same code as ParseCommandsFormat0 in other games)
    LDA SndCurChannel           ; 883C
    CMP #$03                    ; 883F
    BEQ B1B5_8869               ; 8841
    LDA (SndStreamPtr),Y        ; 8843
    AND #$F0                    ; 8845
    CMP #$C0                    ; 8847
    BCS B1B5_884E               ; 8849
    JMP StartNote               ; 884B
B1B5_884E:
    AND #$30                    ; 884E
    LSR A                       ; 8850
    LSR A                       ; 8851
    LSR A                       ; 8852
    TAX                         ; 8853
    LDA B1B5_9171,X             ; 8854
    STA SndPtr                  ; 8857
    INX                         ; 8859
    LDA B1B5_9171,X             ; 885A
    STA SndPtr+1                ; 885D
    LDX SndCurChannel           ; 885F
    LDA (SndStreamPtr),Y        ; 8862
    AND #$0F                    ; 8864
    JMP (SndPtr)                ; 8866
B1B5_8869:
    LDA (SndStreamPtr),Y        ; 8869
    AND #$F0                    ; 886B
    CMP #$F0                    ; 886D
    BNE B1B5_887F               ; 886F
    LDA (SndStreamPtr),Y        ; 8871
    AND #$0F                    ; 8873
    CMP #$0B                    ; 8875
    BCS B1B5_887C               ; 8877
    JMP SetNoteLengthFromCommand; 8879
B1B5_887C:
    JMP RunStreamControl        ; 887C
B1B5_887F:
    CMP #$E0                    ; 887F
    BEQ B1B5_88C5               ; 8881
    CMP #$D0                    ; 8883
    BEQ B1B5_888A               ; 8885
    JMP SetNoteLengthFromCommand; 8887
B1B5_888A:
    LDA (SndStreamPtr),Y        ; 888A
    AND #$0F                    ; 888C
    STA SndChanTempo,X          ; 888E
    LDA SndChanFlags,X          ; 8891
    AND #$7F                    ; 8894
    STA SndChanFlags,X          ; 8896
    INY                         ; 8899
    JMP B1B5_8869               ; 889A
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; 889D
    LSR A                       ; 889F
    LSR A                       ; 88A0
    LSR A                       ; 88A1
    LSR A                       ; 88A2
    CMP #$0F                    ; 88A3
    BNE B1B5_88AD               ; 88A5
    LDA #$0F                    ; 88A7
    STA SND_CHN                 ; 88A9
    RTS                         ; 88AC
B1B5_88AD:
    CMP #$0C                    ; 88AD
    BNE B1B5_88B2               ; 88AF
    RTS                         ; 88B1
B1B5_88B2:
    TAX                         ; 88B2
    LDA SndChanFlags+3          ; 88B3
    BMI B1B5_88F0               ; 88B6
    LDA B1B5_914B,X             ; 88B8
    LDX SndCurChannel           ; 88BB
    CMP #$37                    ; 88BE
    BCS PlayDmcSample           ; 88C0
    JMP PlayDrumSound           ; 88C2
B1B5_88C5:
    LDA SndChanFlags,X          ; 88C5
    ORA #$80                    ; 88C8
    STA SndChanFlags,X          ; 88CA
    LDA (SndStreamPtr),Y        ; 88CD
    AND #$0F                    ; 88CF
    CMP #$04                    ; 88D1
    BNE B1B5_88DE               ; 88D3
    LDA #$03                    ; 88D5
    STA SndDrumKitOffset        ; 88D7
B1B5_88DA:
    INY                         ; 88DA
    JMP B1B5_8869               ; 88DB
B1B5_88DE:
    CMP #$03                    ; 88DE
    BNE B1B5_88E7               ; 88E0
    LDA #$0F                    ; 88E2
    STA SndDrumKitOffset        ; 88E4
B1B5_88E7:
    BNE B1B5_88DA               ; 88E7
    LDA #$1B                    ; 88E9
    STA SndDrumKitOffset        ; 88EB
    BNE B1B5_88DA               ; 88EE
B1B5_88F0:
    TXA                         ; 88F0
    CLC                         ; 88F1
    ADC SndDrumKitOffset        ; 88F2
    BNE B1B5_8900               ; 88F5
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 88F7
    SBC #$35                    ; 88F8
    STA SndCurSound             ; 88FA
    LDA SndCurSound             ; 88FD
B1B5_8900:
    ASL A                       ; 8900
    ASL A                       ; 8901
    TAX                         ; 8902
    LDA #$0F                    ; 8903
    STA SND_CHN                 ; 8905
    LDA B1B5_939F,X             ; 8908
    STA DMC_FREQ                ; 890B
    LDA B1B5_93A0,X             ; 890E
    STA DMC_RAW                 ; 8911
    LDA B1B5_93A1,X             ; 8914
    STA DMC_START               ; 8917
    LDA B1B5_93A2,X             ; 891A
    STA DMC_LEN                 ; 891D
    LDA #$1F                    ; 8920
    STA SND_CHN                 ; 8922
    LDX #$03                    ; 8925
    RTS                         ; 8927
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA notes, $FB-$FF flow commands, high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games)
    LDA (SndStreamPtr),Y        ; 8928
    CMP #$E6                    ; 892A
    BCS B1B5_8931               ; 892C
    JMP B1B5_8946               ; 892E
B1B5_8931:
    CMP #$F0                    ; 8931
    BCC B1B5_8942               ; 8933
    AND #$0F                    ; 8935
    CMP #$0B                    ; 8937
    BCC B1B5_893E               ; 8939
    JMP RunStreamControl        ; 893B
B1B5_893E:
    LDA (SndStreamPtr),Y        ; 893E
    BNE B1B5_8946               ; 8940
B1B5_8942:
    CPX #$05                    ; 8942
    BEQ B1B5_8946               ; 8944
B1B5_8946:
    AND #$F0                    ; 8946
    CMP #$00                    ; 8948
    BNE B1B5_89BF               ; 894A
    LDA (SndStreamPtr),Y        ; 894C
    AND #$0F                    ; 894E
    BNE B1B5_8955               ; 8950
    JMP B1B5_89BF               ; 8952
B1B5_8955:
    STA SndChanTempo,X          ; 8955
    LDA SndChanFlags,X          ; 8958
    AND #$F9                    ; 895B
    STA SndChanFlags,X          ; 895D
    INY                         ; 8960
    LDA (SndStreamPtr),Y        ; 8961
    CPX #$02                    ; 8963
    BEQ B1B5_89AD               ; 8965
    CPX #$05                    ; 8967
    BNE B1B5_8973               ; 8969
    LDA #$30                    ; 896B
    STA SndChanDuty,X           ; 896D
    JMP B1B5_89B7               ; 8970
B1B5_8973:
    STA SndChanDuty,X           ; 8973
    INY                         ; 8976
    LDA (SndStreamPtr),Y        ; 8977
    CMP #$88                    ; 8979
    BEQ B1B5_89A0               ; 897B
    LDA SndChanFlags,X          ; 897D
    ORA #$80                    ; 8980
    STA SndChanFlags,X          ; 8982
    LDA (SndStreamPtr),Y        ; 8985
B1B5_8987:
    CPX #$04                    ; 8987
    BNE B1B5_898E               ; 8989
    STA SndSweepCh4             ; 898B
B1B5_898E:
    JSR GetChannelRegOffset     ; 898E
    BCS B1B5_8999               ; 8991
    STA SQ1_SWEEP,X             ; 8993
    JSR ApuWriteDelay           ; 8996
B1B5_8999:
    LDX SndCurChannel           ; 8999
    INY                         ; 899C
B1B5_899D:
    JMP ParseCommandsFormat1    ; 899D
B1B5_89A0:
    LDA SndChanFlags,X          ; 89A0
    AND #$7F                    ; 89A3
    STA SndChanFlags,X          ; 89A5
    LDA #$7F                    ; 89A8
    JMP B1B5_8987               ; 89AA
B1B5_89AD:
    STA TRI_LINEAR              ; 89AD
    JSR ApuWriteDelay           ; 89B0
    INY                         ; 89B3
    JMP ParseCommandsFormat1    ; 89B4
B1B5_89B7:
    CMP #$00                    ; 89B7
    BNE B1B5_899D               ; 89B9
    INY                         ; 89BB
    JMP ParseCommandsFormat1    ; 89BC
B1B5_89BF:
    CPX #$05                    ; 89BF
    BNE B1B5_89CA               ; 89C1
    LDA (SndStreamPtr),Y        ; 89C3
    CMP #$10                    ; 89C5
    BNE B1B5_89CA               ; 89C7
    INY                         ; 89C9
B1B5_89CA:
    LDA SndChanTempo,X          ; 89CA
    STA SndNoteTimer,X          ; 89CD
    LDA (SndStreamPtr),Y        ; 89D0
    CPX #$02                    ; 89D2
    BEQ B1B5_89F9               ; 89D4
    LSR A                       ; 89D6
    LSR A                       ; 89D7
    LSR A                       ; 89D8
    LSR A                       ; 89D9
    STA SndNoteLevel,X          ; 89DA
    CPX #$05                    ; 89DD
    BEQ B1B5_89EB               ; 89DF
    LDA SndChanDuty,X           ; 89E1
    AND #$10                    ; 89E4
    BEQ B1B5_8A15               ; 89E6
    LDA SndNoteLevel,X          ; 89E8
B1B5_89EB:
    ORA SndChanDuty,X           ; 89EB
B1B5_89EE:
    JSR GetChannelRegOffset     ; 89EE
    BCS B1B5_89F9               ; 89F1
    STA SQ1_VOL,X               ; 89F3
    JSR ApuWriteDelay           ; 89F6
B1B5_89F9:
    LDX SndCurChannel           ; 89F9
    LDA (SndStreamPtr),Y        ; 89FC
    AND #$0F                    ; 89FE
    CPX #$05                    ; 8A00
    BEQ B1B5_8A0D               ; 8A02
    STA SndPeriod+1             ; 8A04
    LDA (SndStreamPtr),Y        ; 8A06
    BEQ B1B5_8A0D               ; 8A08
    INY                         ; 8A0A
    LDA (SndStreamPtr),Y        ; 8A0B
B1B5_8A0D:
    STA SndPeriod               ; 8A0D
    JSR WriteChannelPeriod      ; 8A0F
    JMP SetTrackPointerAfterY   ; 8A12
B1B5_8A15:
    LDA SndChanDuty,X           ; 8A15
    JMP B1B5_89EE               ; 8A18
StartTriangleNote:
; sound driver: triangle linear counter from the channel setting and the command's low nibble (same code as StartTriangleNote in other games)
    LDA (SndStreamPtr),Y        ; 8A1B
    AND #$0F                    ; 8A1D
    TAX                         ; 8A1F
    INX                         ; 8A20
    LDA #$00                    ; 8A21
    STA SndTriangleTick         ; 8A23
    LDA SndNoteLevel+2          ; 8A26
    STA SndPtr                  ; 8A29
    BEQ B1B5_8A44               ; 8A2B
    CMP #$80                    ; 8A2D
    BCS B1B5_8A5B               ; 8A2F
    INC SndPtr                  ; 8A31
    LDA SndPtr                  ; 8A33
B1B5_8A35:
    DEX                         ; 8A35
    BEQ B1B5_8A40               ; 8A36
    CLC                         ; 8A38
    ADC SndPtr                  ; 8A39
    BCS B1B5_8A44               ; 8A3B
    JMP B1B5_8A35               ; 8A3D
B1B5_8A40:
    CMP #$80                    ; 8A40
    BCC B1B5_8A46               ; 8A42
B1B5_8A44:
    LDA #$90                    ; 8A44
B1B5_8A46:
    STA TRI_LINEAR              ; 8A46
    JSR ApuWriteDelay           ; 8A49
    STA SndTriLinear            ; 8A4C
    LDX SndCurChannel           ; 8A4F
    LDA SndChanMode,X           ; 8A52
    BPL B1B5_8A58               ; 8A55
    RTS                         ; 8A57
B1B5_8A58:
    JMP SetNotePeriod           ; 8A58
B1B5_8A5B:
    SEC                         ; 8A5B
    SBC #$80                    ; 8A5C
    JMP B1B5_8A46               ; 8A5E
B1B5_8A61:
    LDA #$01                    ; 8A61
    STA SndVolEnvDelay,X        ; 8A63
    LDA SndNoteLevel,X          ; 8A66
    JSR SetChannelVolume        ; 8A69
    LDA SndVolEnvelope,X        ; 8A6C
    AND #$0F                    ; 8A6F
    STA SndVolEnvStep,X         ; 8A71
    LDA SndChanFlags,X          ; 8A74
    AND #$BB                    ; 8A77
    ORA #$02                    ; 8A79
    STA SndChanFlags,X          ; 8A7B
    LDA SndChanMode,X           ; 8A7E
    AND #$DF                    ; 8A81
    STA SndChanMode,X           ; 8A83
    JMP SetNotePeriod           ; 8A86
SetAltDutyFlagFromBit0:
; sound driver: bit 5 of the channel flags = bit 0 of the channel's envelope byte (same code as SetAltDutyFlagFromBit0 in other games)
    LDA SndChanMode,X           ; 8A89
    AND #$DF                    ; 8A8C
    STA SndChanMode,X           ; 8A8E
    LDA SndAltDuty,X            ; 8A91
    LSR A                       ; 8A94
    BCC B1B5_8A9F               ; 8A95
    LDA SndChanMode,X           ; 8A97
    ORA #$20                    ; 8A9A
    STA SndChanMode,X           ; 8A9C
B1B5_8A9F:
    RTS                         ; 8A9F
B1B5_8AA0:
    AND #$7F                    ; 8AA0
    STA SndScratch              ; 8AA2
    TXA                         ; 8AA4
    SEC                         ; 8AA5
    SBC SndScratch              ; 8AA6
    BCS B1B5_8B12               ; 8AA8
    SEC                         ; 8AAA
    SBC #$E8                    ; 8AAB
    TAX                         ; 8AAD
    LDA B1B5_9179,X             ; 8AAE
    STA SndPeriod               ; 8AB1
    INX                         ; 8AB3
    LDA B1B5_9179,X             ; 8AB4
    STA SndPeriod+1             ; 8AB7
    JMP B1B5_8B1E               ; 8AB9
StartNote:
; sound driver: note command: length, envelope restart, period from the note table, WriteChannelPeriod (same code as StartNote in other games)
    JSR SetNoteLengthFromCommand; 8ABC
    CPX #$02                    ; 8ABF
    BNE B1B5_8AC6               ; 8AC1
    JMP StartTriangleNote       ; 8AC3
B1B5_8AC6:
    JSR SetAltDutyFlagFromBit0  ; 8AC6
    LDA SndVolEnvelope,X        ; 8AC9
    BMI B1B5_8A61               ; 8ACC
    LDA #$00                    ; 8ACE
    STA SndVolumeDrop,X         ; 8AD0
    STA SndVolEnvStep,X         ; 8AD3
    STA SndVolEnvLoopStep,X     ; 8AD6
    STA SndVolEnvLoopCount,X    ; 8AD9
    STA SndVolEnvDelay,X        ; 8ADC
    INC SndVolEnvDelay,X        ; 8ADF
    STY SndScratch              ; 8AE2
    JSR StepVolumeEnvelope      ; 8AE4
    LDY SndScratch              ; 8AE7
    LDA SndChanFlags,X          ; 8AE9
    AND #$B9                    ; 8AEC
    STA SndChanFlags,X          ; 8AEE
    LDA SndChanMode,X           ; 8AF1
    AND #$DF                    ; 8AF4
    STA SndChanMode,X           ; 8AF6
SetNotePeriod:
; sound driver: period from the note table (high nibble of the command, transposed, octave shift) to the channel and the APU (same code as SetNotePeriod in other games)
    LDA (SndStreamPtr),Y        ; 8AF9
    AND #$F0                    ; 8AFB
    LSR A                       ; 8AFD
    LSR A                       ; 8AFE
    LSR A                       ; 8AFF
    TAX                         ; 8B00
    TYA                         ; 8B01
    PHA                         ; 8B02
    LDY SndCurChannel           ; 8B03
    LDA SndTranspose,Y          ; 8B06
    BEQ B1B5_8B13               ; 8B09
    BMI B1B5_8AA0               ; 8B0B
    TXA                         ; 8B0D
    CLC                         ; 8B0E
    ADC SndTranspose,Y          ; 8B0F
B1B5_8B12:
    TAX                         ; 8B12
B1B5_8B13:
    LDA B1B5_9191,X             ; 8B13
    STA SndPeriod               ; 8B16
    INX                         ; 8B18
    LDA B1B5_9191,X             ; 8B19
    STA SndPeriod+1             ; 8B1C
B1B5_8B1E:
    PLA                         ; 8B1E
    TAY                         ; 8B1F
    LDX SndCurChannel           ; 8B20
    LDA SndOctave,X             ; 8B23
    TAX                         ; 8B26
B1B5_8B27:
    CPX #$05                    ; 8B27
    BEQ B1B5_8B32               ; 8B29
    LSR SndPeriod+1             ; 8B2B
    ROR SndPeriod               ; 8B2D
    INX                         ; 8B2F
    BNE B1B5_8B27               ; 8B30
B1B5_8B32:
    LDX SndCurChannel           ; 8B32
    LDA SndPeriod               ; 8B35
    STA SndNotePeriodLo,X       ; 8B37
    LDA SndPeriod+1             ; 8B3A
    STA SndNotePeriodHi,X       ; 8B3C
    CPX #$02                    ; 8B3F
    BEQ B1B5_8B5E               ; 8B41
    LDA SndEchoMode,X           ; 8B43
    BMI B1B5_8B4B               ; 8B46
    JSR StorePeriodHistory      ; 8B48
B1B5_8B4B:
    LDA SndChanMode,X           ; 8B4B
    AND #$10                    ; 8B4E
    BEQ B1B5_8B5E               ; 8B50
    LDA SndPitchEnvDelaySet,X   ; 8B52
    BNE B1B5_8B5E               ; 8B55
    TYA                         ; 8B57
    PHA                         ; 8B58
    JSR UpdatePitchEnvelope     ; 8B59
    PLA                         ; 8B5C
    TAY                         ; 8B5D
B1B5_8B5E:
    JSR WriteChannelPeriod      ; 8B5E
    JMP SetTrackPointerAfterY   ; 8B61
WriteChannelPeriod:
; sound driver: the channel's period to its APU timer registers, the high byte only when it changed (same code as WriteChannelPeriod in other games)
    CPX #$05                    ; 8B64
    BEQ WritePeriodRegisters    ; 8B66
    JSR ApplyPeriodOffset       ; 8B68
    CPX #$02                    ; 8B6B
    BEQ WritePeriodRegisters    ; 8B6D
    LDA SndChanMode,X           ; 8B6F
    AND #$10                    ; 8B72
    BEQ B1B5_8B7E               ; 8B74
    LDA SndPitchEnvDelay,X      ; 8B76
    CMP #$FF                    ; 8B79
    BNE B1B5_8B7E               ; 8B7B
    RTS                         ; 8B7D
B1B5_8B7E:
    LDA SndPeriod+1             ; 8B7E
    CMP SndPeriodHiLast,X       ; 8B80
    BNE B1B5_8B97               ; 8B83
    LDA SndChanFlags,X          ; 8B85
    AND #$81                    ; 8B88
    CMP #$81                    ; 8B8A
    BEQ WritePeriodRegisters    ; 8B8C
    LDA SndChanDuty,X           ; 8B8E
    AND #$10                    ; 8B91
    BNE B1B5_8BA7               ; 8B93
WritePeriodRegisters:
; sound driver: the channel's period (high byte with $08, low byte) to its APU timer registers, keeping copies, without the checks of WriteChannelPeriod (its second entry); used by the period-history replay
    LDA SndPeriod+1             ; 8B95
B1B5_8B97:
    STA SndPeriodHiLast,X       ; 8B97
    ORA #$08                    ; 8B9A
    JSR GetChannelRegOffset     ; 8B9C
    BCS B1B5_8BA7               ; 8B9F
    STA SQ1_HI,X                ; 8BA1
    JSR ApuWriteDelay           ; 8BA4
B1B5_8BA7:
    LDA SndPeriod               ; 8BA7
    LDX SndCurChannel           ; 8BA9
    CPX #$02                    ; 8BAC
    BCS B1B5_8BB3               ; 8BAE
    STA SndPeriodLoLast,X       ; 8BB0
B1B5_8BB3:
    JSR GetChannelRegOffset     ; 8BB3
    BCS B1B5_8BBE               ; 8BB6
    STA SQ1_LO,X                ; 8BB8
    JSR ApuWriteDelay           ; 8BBB
B1B5_8BBE:
    LDX SndCurChannel           ; 8BBE
    RTS                         ; 8BC1
StorePeriodHistory:
; sound driver: the period into the channel's 4-entry history ring (same code as StorePeriodHistory in other games)
    STY SndPtr                  ; 8BC2
    LDA SndPeriodHistIndex,X    ; 8BC4
    CPX #$01                    ; 8BC7
    BNE B1B5_8BCD               ; 8BC9
    ORA #$04                    ; 8BCB
B1B5_8BCD:
    TAY                         ; 8BCD
    LDA SndPeriod+1             ; 8BCE
    STA SndPeriodHistHi,Y       ; 8BD0
    LDA SndPeriod               ; 8BD3
    STA SndPeriodHistLo,Y       ; 8BD5
    LDA SndEchoMode,X           ; 8BD8
    AND #$40                    ; 8BDB
    BEQ B1B5_8BFA               ; 8BDD
    LDA SndEchoMode,X           ; 8BDF
    AND #$BF                    ; 8BE2
    STA SndEchoMode,X           ; 8BE4
    LDA #$03                    ; 8BE7
    STA SndScratch              ; 8BE9
B1B5_8BEB:
    INY                         ; 8BEB
    LDA SndPeriod+1             ; 8BEC
    STA SndPeriodHistHi,Y       ; 8BEE
    LDA SndPeriod               ; 8BF1
    STA SndPeriodHistLo,Y       ; 8BF3
    DEC SndScratch              ; 8BF6
    BNE B1B5_8BEB               ; 8BF8
B1B5_8BFA:
    LDY SndPtr                  ; 8BFA
    INC SndPeriodHistIndex,X    ; 8BFC
    LDA SndPeriodHistIndex,X    ; 8BFF
    AND #$03                    ; 8C02
    STA SndPeriodHistIndex,X    ; 8C04
    RTS                         ; 8C07
ApplyPeriodOffset:
; sound driver: adds the channel's signed pitch offset to the period (same code as ApplyPeriodOffset in other games)
    LDA SndPeriodOffset,X       ; 8C08
    STA SndPtr                  ; 8C0B
    BEQ B1B5_8C20               ; 8C0D
    BPL B1B5_8C21               ; 8C0F
    AND #$7F                    ; 8C11
    STA SndPtr                  ; 8C13
    LDA SndPeriod               ; 8C15
    CLC                         ; 8C17
    ADC SndPtr                  ; 8C18
    STA SndPeriod               ; 8C1A
    BCC B1B5_8C20               ; 8C1C
    INC SndPeriod+1             ; 8C1E
B1B5_8C20:
    RTS                         ; 8C20
B1B5_8C21:
    LDA SndPeriod               ; 8C21
    SEC                         ; 8C23
    SBC SndPtr                  ; 8C24
    STA SndPeriod               ; 8C26
    BCS B1B5_8C2C               ; 8C28
    DEC SndPeriod+1             ; 8C2A
B1B5_8C2C:
    RTS                         ; 8C2C
B1B5_8C2D:
    JSR SetTrackPointerAfterY   ; 8C2D
    DEY                         ; 8C30
    JMP PlayDrumNote            ; 8C31
SetNoteLengthFromCommand:
; low nibble of the current command byte times the channel's base length -> note timer
    LDA (SndStreamPtr),Y        ; 8C34
    AND #$0F                    ; 8C36
SetNoteLength:
; sound driver: note length = the channel's base length times A, plus the release point for the squares (same code as SetNoteLength in other games)
    STA SndPtr                  ; 8C38
    BEQ B1B5_8C49               ; 8C3A
    LDA SndChanTempo,X          ; 8C3C
B1B5_8C3F:
    CLC                         ; 8C3F
    ADC SndChanTempo,X          ; 8C40
    DEC SndPtr                  ; 8C43
    BNE B1B5_8C3F               ; 8C45
    BEQ B1B5_8C4C               ; 8C47
B1B5_8C49:
    LDA SndChanTempo,X          ; 8C49
B1B5_8C4C:
    STA SndNoteTimer,X          ; 8C4C
    CPX #$02                    ; 8C4F
    BCS B1B5_8C6E               ; 8C51
    LDA SndChanMode,X           ; 8C53
    AND #$10                    ; 8C56
    BEQ B1B5_8C6E               ; 8C58
    LDA SndPitchEnvDelaySet,X   ; 8C5A
    STA SndPitchEnvDelay,X      ; 8C5D
    INC SndPitchEnvDelay,X      ; 8C60
    LDA #$00                    ; 8C63
    STA SndPitchEnvStep,X       ; 8C65
    STA SndPitchEnvLoopCount,X  ; 8C68
    STA SndPitchEnvLoopStep,X   ; 8C6B
B1B5_8C6E:
    CPX #$02                    ; 8C6E
    BEQ B1B5_8C84               ; 8C70
    CPX #$03                    ; 8C72
    BEQ B1B5_8C2D               ; 8C74
    LDA SndReleaseFraction,X    ; 8C76
    JSR ScaleNoteLength         ; 8C79
    STA SndReleaseTime,X        ; 8C7C
    LDA #$01                    ; 8C7F
    STA SndFadeTimer,X          ; 8C81
B1B5_8C84:
    RTS                         ; 8C84
ScaleNoteLength:
; A & $0F times the note timer, divided by 16
    AND #$0F                    ; 8C85
    STA SndPtr                  ; 8C87
    LDA #$00                    ; 8C89
    STA SndScratch              ; 8C8B
    STA SndScratch+1            ; 8C8D
B1B5_8C8F:
    DEC SndPtr                  ; 8C8F
    BMI B1B5_8CA1               ; 8C91
    CLC                         ; 8C93
    LDA SndNoteTimer,X          ; 8C94
    ADC SndScratch              ; 8C97
    STA SndScratch              ; 8C99
    BCC B1B5_8C8F               ; 8C9B
    INC SndScratch+1            ; 8C9D
    BNE B1B5_8C8F               ; 8C9F
B1B5_8CA1:
    ASL A                       ; 8CA1
    ROL SndScratch+1            ; 8CA2
    ASL A                       ; 8CA4
    ROL SndScratch+1            ; 8CA5
    ASL A                       ; 8CA7
    ROL SndScratch+1            ; 8CA8
    ASL A                       ; 8CAA
    ROL SndScratch+1            ; 8CAB
    LDA SndScratch+1            ; 8CAD
    RTS                         ; 8CAF
GetChannelRegOffset:
; X = channel -> APU register offset from a table (0,4,8,C,0,C); always returns with carry clear
    PHA                         ; 8CB0
    CPX #$00                    ; 8CB1
    BEQ B1B5_8CBC               ; 8CB3
B1B5_8CB5:
    CLC                         ; 8CB5
B1B5_8CB6:
    LDA B1B5_9157,X             ; 8CB6
    TAX                         ; 8CB9
    PLA                         ; 8CBA
    RTS                         ; 8CBB
B1B5_8CBC:
    LDA SndChanSound+4          ; 8CBC
    BEQ B1B5_8CB5               ; 8CBF
    SEC                         ; 8CC1
    BNE B1B5_8CB6               ; 8CC2
B1B5_8CC4:
    JSR SetNoteLength           ; 8CC4
    LDA #$00                    ; 8CC7
    CPX #$02                    ; 8CC9
    BNE B1B5_8CD3               ; 8CCB
    JSR SilenceTriangle         ; 8CCD
    JMP B1B5_8CE0               ; 8CD0
B1B5_8CD3:
    LDA #$30                    ; 8CD3
    JSR GetChannelRegOffset     ; 8CD5
    BCS B1B5_8CE0               ; 8CD8
    STA SQ1_VOL,X               ; 8CDA
    JSR ApuWriteDelay           ; 8CDD
B1B5_8CE0:
    LDX SndCurChannel           ; 8CE0
    LDA SndChanFlags,X          ; 8CE3
    ORA #$40                    ; 8CE6
    STA SndChanFlags,X          ; 8CE8
    JMP SetTrackPointerAfterY   ; 8CEB
B1B5_8CEE:
    STA SndChanTempo,X          ; 8CEE
    INY                         ; 8CF1
    LDA (SndStreamPtr),Y        ; 8CF2
    CPX #$02                    ; 8CF4
    BEQ B1B5_8D4D               ; 8CF6
    AND #$F0                    ; 8CF8
    STA SndChanDuty,X           ; 8CFA
    LDA (SndStreamPtr),Y        ; 8CFD
    AND #$0F                    ; 8CFF
    STA SndNoteLevel,X          ; 8D01
    INY                         ; 8D04
    LDA (SndStreamPtr),Y        ; 8D05
    AND #$40                    ; 8D07
    BNE B1B5_8D10               ; 8D09
    LDA (SndStreamPtr),Y        ; 8D0B
    JMP B1B5_8D1C               ; 8D0D
B1B5_8D10:
    LDA SndChanMode,X           ; 8D10
    ORA #$80                    ; 8D13
    STA SndChanMode,X           ; 8D15
    LDA (SndStreamPtr),Y        ; 8D18
    AND #$BF                    ; 8D1A
B1B5_8D1C:
    STA SndVolEnvelope,X        ; 8D1C
    BPL B1B5_8D25               ; 8D1F
    LDA #$00                    ; 8D21
    BEQ B1B5_8D28               ; 8D23
B1B5_8D25:
    LDA SndNoteLevel,X          ; 8D25
B1B5_8D28:
    STA SndVolumeLimit,X        ; 8D28
    INY                         ; 8D2B
B1B5_8D2C:
    LDA (SndStreamPtr),Y        ; 8D2C
    AND #$0F                    ; 8D2E
    STA SndReleaseFraction,X    ; 8D30
    LDA (SndStreamPtr),Y        ; 8D33
    LSR A                       ; 8D35
    LSR A                       ; 8D36
    LSR A                       ; 8D37
    LSR A                       ; 8D38
    STA SndFadeRate,X           ; 8D39
    LDA SndFadeRate,X           ; 8D3C
    BNE B1B5_8D46               ; 8D3F
    LDA #$01                    ; 8D41
    STA SndFadeRate,X           ; 8D43
B1B5_8D46:
    STA SndFadeTimer,X          ; 8D46
    INY                         ; 8D49
    JMP ParseCommandsFormat0    ; 8D4A
B1B5_8D4D:
    STA SndNoteLevel+2          ; 8D4D
    INY                         ; 8D50
    JMP ParseCommandsFormat0    ; 8D51
B1B5_8D54:
    STA SndPtr                  ; 8D54
    LDA SndChanMode,X           ; 8D56
    AND #$7F                    ; 8D59
    STA SndChanMode,X           ; 8D5B
    LDA SndPtr                  ; 8D5E
    CMP #$06                    ; 8D60
    BCS B1B5_8D6B               ; 8D62
    STA SndOctave,X             ; 8D64
    INY                         ; 8D67
    JMP ParseCommandsFormat0    ; 8D68
B1B5_8D6B:
    AND #$0F                    ; 8D6B
    SEC                         ; 8D6D
    SBC #$06                    ; 8D6E
    ASL A                       ; 8D70
    TAX                         ; 8D71
    LDA B1B5_8D83,X             ; 8D72
    STA SndPtr                  ; 8D75
    INX                         ; 8D77
    LDA B1B5_8D83,X             ; 8D78
    STA SndPtr+1                ; 8D7B
    LDX SndCurChannel           ; 8D7D
    JMP (SndPtr)                ; 8D80
B1B5_8D83:
; data region $36AD83-$36AD96 (table): sound command jump table: 10 words, index (command & $0F) - 6 for $E6-$EF (code at $8D6B)
    .addr B1B5_8D97             ; 8D83
    .addr B1B5_8DAE             ; 8D85
    .addr B1B5_8DC0             ; 8D87
    .addr B1B5_8DC4             ; 8D89
    .addr B1B5_8DF6             ; 8D8B
    .addr B1B5_8E09             ; 8D8D
    .addr B1B5_8E59             ; 8D8F
    .addr B1B5_8E89             ; 8D91
    .addr B1B5_8E96             ; 8D93
    .addr B1B5_8E89             ; 8D95
B1B5_8D97:
; data region $36AD97-$36ADC3 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $8D6B
    INY                         ; 8D97
    LDA (SndStreamPtr),Y        ; 8D98
    STA SndChanTempo,X          ; 8D9A
    LDA SndChanMode,X           ; 8D9D
    BPL B1B5_8DAA               ; 8DA0
    LDA SndChanTempo,X          ; 8DA2
    AND #$0F                    ; 8DA5
    STA SndChanTempo,X          ; 8DA7
B1B5_8DAA:
    INY                         ; 8DAA
    JMP ParseCommandsFormat0    ; 8DAB
B1B5_8DAE:
    INY                         ; 8DAE
    LDA (SndStreamPtr),Y        ; 8DAF
    STA SndVolEnvelope,X        ; 8DB1
    LDA SndChanMode,X           ; 8DB4
    AND #$7F                    ; 8DB7
    STA SndChanMode,X           ; 8DB9
    INY                         ; 8DBC
    JMP ParseCommandsFormat0    ; 8DBD
B1B5_8DC0:
    INY                         ; 8DC0
    JMP B1B5_8D2C               ; 8DC1
B1B5_8DC4:
    INY                         ; 8DC4
    LDA (SndStreamPtr),Y        ; 8DC5
    BEQ B1B5_8DDE               ; 8DC7
    AND #$0F                    ; 8DC9
    BEQ B1B5_8DEE               ; 8DCB
    LDA (SndStreamPtr),Y        ; 8DCD
    STA SndAltDuty,X            ; 8DCF
    LDA SndChanMode,X           ; 8DD2
    ORA #$20                    ; 8DD5
    STA SndChanMode,X           ; 8DD7
B1B5_8DDA:
    INY                         ; 8DDA
    JMP ParseCommandsFormat0    ; 8DDB
B1B5_8DDE:
    LDA SndChanMode,X           ; 8DDE
    AND #$DF                    ; 8DE1
    STA SndChanMode,X           ; 8DE3
    LDA #$00                    ; 8DE6
    STA SndAltDuty,X            ; 8DE8
    JMP B1B5_8DDA               ; 8DEB
B1B5_8DEE:
    LDA (SndStreamPtr),Y        ; 8DEE
    STA SndChanDuty,X           ; 8DF0
    JMP B1B5_8DDA               ; 8DF3
B1B5_8DF6:
    INY                         ; 8DF6
    LDA (SndStreamPtr),Y        ; 8DF7
    BMI B1B5_8E03               ; 8DF9
    ASL A                       ; 8DFB
B1B5_8DFC:
    STA SndTranspose,X          ; 8DFC
    INY                         ; 8DFF
    JMP ParseCommandsFormat0    ; 8E00
B1B5_8E03:
    ASL A                       ; 8E03
    ORA #$80                    ; 8E04
    JMP B1B5_8DFC               ; 8E06
B1B5_8E09:
; data region $36AE09-$36AEA4 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $8D6B
    INY                         ; 8E09
    LDA (SndStreamPtr),Y        ; 8E0A
    BEQ B1B5_8E4D               ; 8E0C
    SEC                         ; 8E0E
    SBC #$50                    ; 8E0F
    STA SndPitchEnvelope,X      ; 8E11
    LDA SndChanMode,X           ; 8E14
    ORA #$10                    ; 8E17
    STA SndChanMode,X           ; 8E19
    INY                         ; 8E1C
    LDA (SndStreamPtr),Y        ; 8E1D
    AND #$F0                    ; 8E1F
    LSR A                       ; 8E21
    LSR A                       ; 8E22
    LSR A                       ; 8E23
    LSR A                       ; 8E24
    CMP #$00                    ; 8E25
    BEQ B1B5_8E3F               ; 8E27
    STA SndPtr                  ; 8E29
    DEC SndPtr                  ; 8E2B
    BEQ B1B5_8E3C               ; 8E2D
    LDA SndChanTempo,X          ; 8E2F
    CLC                         ; 8E32
B1B5_8E33:
    ADC SndChanTempo,X          ; 8E33
    DEC SndPtr                  ; 8E36
    BNE B1B5_8E33               ; 8E38
    BEQ B1B5_8E3F               ; 8E3A
B1B5_8E3C:
    LDA SndChanTempo,X          ; 8E3C
B1B5_8E3F:
    STA SndPitchEnvDelaySet,X   ; 8E3F
    LDA (SndStreamPtr),Y        ; 8E42
    AND #$0F                    ; 8E44
    STA SndPitchEnvScale,X      ; 8E46
    INY                         ; 8E49
    JMP ParseCommandsFormat0    ; 8E4A
B1B5_8E4D:
    LDA SndChanMode,X           ; 8E4D
    AND #$EF                    ; 8E50
    STA SndChanMode,X           ; 8E52
    INY                         ; 8E55
    JMP ParseCommandsFormat0    ; 8E56
B1B5_8E59:
    INY                         ; 8E59
    LDA SndChanMode,X           ; 8E5A
    BPL B1B5_8E67               ; 8E5D
    LDA (SndStreamPtr),Y        ; 8E5F
    AND #$0F                    ; 8E61
    BEQ B1B5_8E82               ; 8E63
    BNE B1B5_8E6B               ; 8E65
B1B5_8E67:
    LDA (SndStreamPtr),Y        ; 8E67
    BEQ B1B5_8E82               ; 8E69
B1B5_8E6B:
    CMP #$04                    ; 8E6B
    BCC B1B5_8E74               ; 8E6D
    SEC                         ; 8E6F
    SBC #$03                    ; 8E70
    ORA #$10                    ; 8E72
B1B5_8E74:
    ORA #$40                    ; 8E74
    STA SndEchoMode,X           ; 8E76
    LDA #$00                    ; 8E79
    STA SndPeriodHistIndex,X    ; 8E7B
B1B5_8E7E:
    INY                         ; 8E7E
    JMP ParseCommandsFormat0    ; 8E7F
B1B5_8E82:
    LDA #$80                    ; 8E82
    STA SndEchoMode,X           ; 8E84
    BNE B1B5_8E7E               ; 8E87
B1B5_8E89:
    INY                         ; 8E89
    LDA (SndStreamPtr),Y        ; 8E8A
    STA SndPeriodOffset,X       ; 8E8C
    LDA SndChanFlags,X          ; 8E8F
    INY                         ; 8E92
    JMP ParseCommandsFormat0    ; 8E93
B1B5_8E96:
    INY                         ; 8E96
    LDA (SndStreamPtr),Y        ; 8E97
    STA SndFrameDivider         ; 8E99
    LDA #$00                    ; 8E9C
    STA SndFrameDivCount        ; 8E9E
    INY                         ; 8EA1
    JMP ParseCommandsFormat0    ; 8EA2
B1B5_8EA5:
    LDA SndLoopStartLo,X        ; 8EA5
    STA SndStreamLo,X           ; 8EA8
    LDA SndLoopStartHi,X        ; 8EAB
    STA SndStreamHi,X           ; 8EAE
    JMP B1B5_8EE7               ; 8EB1
B1B5_8EB4:
    INY                         ; 8EB4
    LDA (SndStreamPtr),Y        ; 8EB5
    CMP #$FF                    ; 8EB7
    BNE B1B5_8EDD               ; 8EB9
    INY                         ; 8EBB
    LDA (SndStreamPtr),Y        ; 8EBC
    STA SndStreamLo,X           ; 8EBE
    STA SndPtr                  ; 8EC1
    INY                         ; 8EC3
    LDA (SndStreamPtr),Y        ; 8EC4
    STA SndStreamHi,X           ; 8EC6
    STA SndStreamPtr+1          ; 8EC9
    LDA SndPtr                  ; 8ECB
    STA SndStreamPtr            ; 8ECD
    LDY #$00                    ; 8ECF
B1B5_8ED1:
    LDA SndChanFlags,X          ; 8ED1
    LSR A                       ; 8ED4
    BCS B1B5_8EDA               ; 8ED5
    JMP ParseCommandsFormat0    ; 8ED7
B1B5_8EDA:
    JMP ParseCommandsFormat1    ; 8EDA
B1B5_8EDD:
    INC SndLoopCount,X          ; 8EDD
    CMP SndLoopCount,X          ; 8EE0
    BEQ B1B5_8EF5               ; 8EE3
    BCS B1B5_8EA5               ; 8EE5
B1B5_8EE7:
    LDY #$00                    ; 8EE7
    LDA SndStreamLo,X           ; 8EE9
    STA SndStreamPtr            ; 8EEC
    LDA SndStreamHi,X           ; 8EEE
    STA SndStreamPtr+1          ; 8EF1
    BNE B1B5_8ED1               ; 8EF3
B1B5_8EF5:
    LDA #$00                    ; 8EF5
    STA SndLoopCount,X          ; 8EF7
    LDA SndChanFlags,X          ; 8EFA
    AND #$F7                    ; 8EFD
    STA SndChanFlags,X          ; 8EFF
    INY                         ; 8F02
    TYA                         ; 8F03
    CLC                         ; 8F04
    ADC SndStreamPtr            ; 8F05
    STA SndStreamPtr            ; 8F07
    LDA #$00                    ; 8F09
    TAY                         ; 8F0B
    ADC SndStreamPtr+1          ; 8F0C
    STA SndStreamPtr+1          ; 8F0E
    LDA SndChanFlags,X          ; 8F10
    LSR A                       ; 8F13
    BCS B1B5_8F19               ; 8F14
    JMP ParseCommandsFormat0    ; 8F16
B1B5_8F19:
    LDA SndChanFlags,X          ; 8F19
    AND #$FB                    ; 8F1C
    STA SndChanFlags,X          ; 8F1E
    JMP ParseCommandsFormat1    ; 8F21
RunStreamControl:
; sound driver: stream commands $FB-$FF: loop start/count, call, return, end (same code as RunStreamControl in other games)
    CMP #$0E                    ; 8F24
    BEQ B1B5_8EB4               ; 8F26
    BCC B1B5_8F2D               ; 8F28
    JMP EndChannelTrack         ; 8F2A
B1B5_8F2D:
    CMP #$0D                    ; 8F2D
    BEQ B1B5_8F6A               ; 8F2F
    CMP #$0C                    ; 8F31
    BEQ B1B5_8F5E               ; 8F33
    CMP #$0B                    ; 8F35
    BEQ B1B5_8F44               ; 8F37
    LDA (SndStreamPtr),Y        ; 8F39
    AND #$0F                    ; 8F3B
    STA SndVolumeLimit,X        ; 8F3D
    INY                         ; 8F40
    JMP ParseCommandsFormat0    ; 8F41
B1B5_8F44:
    INY                         ; 8F44
    TYA                         ; 8F45
    CLC                         ; 8F46
    ADC SndStreamPtr            ; 8F47
    STA SndLoopStartLo,X        ; 8F49
    LDA #$00                    ; 8F4C
    ADC SndStreamPtr+1          ; 8F4E
    STA SndLoopStartHi,X        ; 8F50
    LDA SndChanFlags,X          ; 8F53
    ORA #$08                    ; 8F56
    STA SndChanFlags,X          ; 8F58
    JMP RunSoundStream          ; 8F5B
B1B5_8F5E:
    INY                         ; 8F5E
    LDA SndChanFlags,X          ; 8F5F
    AND #$DF                    ; 8F62
    STA SndChanFlags,X          ; 8F64
    JMP RunSoundStream          ; 8F67
B1B5_8F6A:
    LDA SndChanFlags,X          ; 8F6A
    AND #$20                    ; 8F6D
    BEQ B1B5_8F74               ; 8F6F
    JMP B1B5_8F92               ; 8F71
B1B5_8F74:
    JSR ReadTrackJumpPointer    ; 8F74
    INY                         ; 8F77
    TYA                         ; 8F78
    CLC                         ; 8F79
    ADC SndStreamPtr            ; 8F7A
    STA SndReturnLo,X           ; 8F7C
    LDA #$00                    ; 8F7F
    TAY                         ; 8F81
    ADC SndStreamPtr+1          ; 8F82
    STA SndReturnHi,X           ; 8F84
    LDA SndChanFlags,X          ; 8F87
    ORA #$20                    ; 8F8A
    STA SndChanFlags,X          ; 8F8C
    JMP B1B5_8EE7               ; 8F8F
B1B5_8F92:
    LDA SndReturnLo,X           ; 8F92
    STA SndStreamPtr            ; 8F95
    LDA SndReturnHi,X           ; 8F97
    STA SndStreamPtr+1          ; 8F9A
    LDA SndChanFlags,X          ; 8F9C
    AND #$DF                    ; 8F9F
    STA SndChanFlags,X          ; 8FA1
    LDY #$00                    ; 8FA4
    JMP RunSoundStream          ; 8FA6
EndChannelTrack:
; clear the channel's sound number and jump to its end routine from a table
    LDA SndChanSound,X          ; 8FA9
    STA SndScratch              ; 8FAC
    LDA #$00                    ; 8FAE
    STA SndChanSound,X          ; 8FB0
    TXA                         ; 8FB3
    ASL A                       ; 8FB4
    TAX                         ; 8FB5
    LDA B1B5_9165,X             ; 8FB6
    STA SndPtr                  ; 8FB9
    INX                         ; 8FBB
    LDA B1B5_9165,X             ; 8FBC
    STA SndPtr+1                ; 8FBF
    LDX SndCurChannel           ; 8FC1
    JMP (SndPtr)                ; 8FC4
B1B5_8FC7:
; data region $36AFC7-$36AFD7 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $8FB3
    LDA #$30                    ; 8FC7
    JSR GetChannelRegOffset     ; 8FC9
    BCS B1B5_8FD4               ; 8FCC
    STA SQ1_VOL,X               ; 8FCE
    JSR ApuWriteDelay           ; 8FD1
B1B5_8FD4:
    LDX SndCurChannel           ; 8FD4
    RTS                         ; 8FD7
SilenceTriangle:
; $4015 = $0B, $4008 = 0, $4015 = $0F
    LDA #$0B                    ; 8FD8
    STA SND_CHN                 ; 8FDA
    LDA #$00                    ; 8FDD
    STA TRI_LINEAR              ; 8FDF
    LDA #$0F                    ; 8FE2
    STA SND_CHN                 ; 8FE4
    RTS                         ; 8FE7
B1B5_8FE8:
    LDX SndCurRegOffset         ; 8FE8
    LDA #$30                    ; 8FEB
    STA SQ1_VOL,X               ; 8FED
    JSR ApuWriteDelay           ; 8FF0
    LDA #$7F                    ; 8FF3
    STA SQ1_SWEEP,X             ; 8FF5
    JSR ApuWriteDelay           ; 8FF8
    LDA SndChanFlags+4          ; 8FFB
    AND #$F9                    ; 8FFE
    STA SndChanFlags+4          ; 9000
    STX SndStoppedReg           ; 9003
    LDA SndChanSound,X          ; 9006
    BEQ B1B5_9011               ; 9009
    LDY SndCurRegOffset         ; 900B
    JSR RestoreMusicChannel     ; 900E
B1B5_9011:
    LDX SndCurChannel           ; 9011
    RTS                         ; 9014
B1B5_9015:
; data region $36B015-$36B015 (code): bank 1B5 $9015: first byte (LDA opcode) of the noise channel's end routine (LDA #$30 / STA $400C / JSR $903B / RTS): entry 3 (word $9015 at $916B) of the per-channel end-routine table $9165, which the end-of-sound code reads at $8FB6/$8FBC with X = channel * 2 (TXA / ASL A / TAX at $8FB3) and enters with JMP ($0094) at $8FC4 when the sound on channel 3 (noise) ends; the read flag in the log is only the discarded read after the RTS at $9014; the rest is noted at $9016
    LDA #$30                    ; 9015
    STA NOISE_VOL               ; 9017
    JSR ApuWriteDelay           ; 901A
    RTS                         ; 901D
SetTrackPointerAfterY:
; channel data pointer = command pointer + Y + 1
    INY                         ; 901E
    TYA                         ; 901F
    CLC                         ; 9020
    ADC SndStreamPtr            ; 9021
    STA SndStreamLo,X           ; 9023
    LDA #$00                    ; 9026
    ADC SndStreamPtr+1          ; 9028
    STA SndStreamHi,X           ; 902A
    RTS                         ; 902D
ReadTrackJumpPointer:
; channel data pointer = the word at command pointer + Y + 1
    INY                         ; 902E
    LDA (SndStreamPtr),Y        ; 902F
    STA SndStreamLo,X           ; 9031
    INY                         ; 9034
    LDA (SndStreamPtr),Y        ; 9035
    STA SndStreamHi,X           ; 9037
    RTS                         ; 903A
ApuWriteDelay:
; ten NOPs; called after APU register writes
    NOP                         ; 903B
    NOP                         ; 903C
    NOP                         ; 903D
    NOP                         ; 903E
    NOP                         ; 903F
    NOP                         ; 9040
    NOP                         ; 9041
    NOP                         ; 9042
    NOP                         ; 9043
    NOP                         ; 9044
    RTS                         ; 9045
UpdateSound:
; sound driver entry, called from the NMI: UpdatePowerControls; sound request byte ($FF none, $FE stop all, else PlayRequestedSound); UpdateSoundChannels
    JSR UpdatePowerControls     ; 9046
    LDA SndRequest              ; 9049
    CMP #$FF                    ; 904C
    BEQ B1B5_905C               ; 904E
    CMP #$FE                    ; 9050
    BEQ B1B5_9060               ; 9052
    JSR PlayRequestedSound      ; 9054
    LDA #$FF                    ; 9057
    STA SndRequest              ; 9059
B1B5_905C:
    JSR UpdateSoundChannels     ; 905C
    RTS                         ; 905F
B1B5_9060:
    LDA #$00                    ; 9060
    STA SndChanSound            ; 9062
    STA SndChanSound+1          ; 9065
    STA SndChanSound+2          ; 9068
    STA SndChanSound+3          ; 906B
    STA SndChanSound+4          ; 906E
    STA SndChanSound+5          ; 9071
    JSR SilenceApu              ; 9074
    JSR UpdateSoundChannels     ; 9077
    LDA #$FF                    ; 907A
    STA SndRequest              ; 907C
    RTS                         ; 907F
PlayRequestedSound:
; sound number from a table indexed by the request byte, then PlaySound
    LDY SndRequest              ; 9080
    LDA B1B5_942C,Y             ; 9083
    JSR PlaySound               ; 9086
    RTS                         ; 9089
PlayDrumSound:
; drum sound below $37 for the noise-channel note (PlayDrumNote): saved, SelectSoundStubY with $3D (result unused), then the sound is started like any other sound
    STA SndDrumSound            ; 908A
    LDA #$3D                    ; 908D
    JSR SelectSoundStubY        ; 908F
    LDA SndDrumSound            ; 9092
    JSR PlaySound               ; 9095
    TAY                         ; 9098
    LDA #$07                    ; 9099
    RTS                         ; 909B
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7 (same code as SelectSoundStubY in other games)
    LDY #$31                    ; 909C
    CMP #$32                    ; 909E
    BEQ B1B5_90A8               ; 90A0
    CMP #$36                    ; 90A2
    BEQ B1B5_90A8               ; 90A4
    LDY #$3D                    ; 90A6
B1B5_90A8:
    LDA #$07                    ; 90A8
    RTS                         ; 90AA
UpdatePowerControls:
; first call of UpdateSound: CheckPowerSwitch then UpdateAutoPowerOff
    JSR CheckPowerSwitch        ; 90AB
    JSR UpdateAutoPowerOff      ; 90AE
    RTS                         ; 90B1
CheckPowerSwitch:
; when $412C bit 7 changes: a short press (counter $0FF1 < $0FF4) jumps to ReturnToMenu, a long one writes $04 to $411C and clears the warm-boot signature
    LDA PowerSwitchState        ; 90B2
    EOR VT_412C                 ; 90B5
    AND #$80                    ; 90B8
    BEQ B1B5_90F0               ; 90BA
    LDA VT_412C                 ; 90BC
    AND #$80                    ; 90BF
    STA PowerSwitchState        ; 90C1
    LDA PowerSwitchState        ; 90C4
    AND #$80                    ; 90C7
    BNE B1B5_90EA               ; 90C9
    LDA PowerPressTime          ; 90CB
    CMP PowerShortPress         ; 90CE
    BCS B1B5_90D6               ; 90D1
    JMP ReturnToMenu            ; 90D3
B1B5_90D6:
    LDA #$04                    ; 90D6
    STA VT_411C                 ; 90D8
    LDA #$00                    ; 90DB
    STA WarmBootSignature       ; 90DD
    STA WarmBootSignature+1     ; 90E0
    STA WarmBootSignature+2     ; 90E3
    STA WarmBootSignature+3     ; 90E6
    RTS                         ; 90E9
B1B5_90EA:
    LDA #$00                    ; 90EA
    STA PowerPressTime          ; 90EC
    RTS                         ; 90EF
B1B5_90F0:
    LDA PowerSwitchState        ; 90F0
    BEQ B1B5_90FF               ; 90F3
    LDA PowerPressTime          ; 90F5
    CMP #$FF                    ; 90F8
    BEQ B1B5_90FF               ; 90FA
    INC PowerPressTime          ; 90FC
B1B5_90FF:
    RTS                         ; 90FF
UpdateAutoPowerOff:
; idle counter $0FF2/$0FF3: reset while a button is held, else +1; past $0FF6/$0FF7 write $04 to $411C and clear the warm-boot signature
    LDA VT_412C                 ; 9100
    AND #$80                    ; 9103
    BNE B1B5_914A               ; 9105
    LDA PadHeld                 ; 9107
    BEQ B1B5_9114               ; 9109
    LDA #$00                    ; 910B
    STA IdleTimer               ; 910D
    STA IdleTimer+1             ; 9110
    RTS                         ; 9113
B1B5_9114:
    LDA IdleTimer               ; 9114
    CLC                         ; 9117
    ADC #$01                    ; 9118
    STA IdleTimer               ; 911A
    LDA IdleTimer+1             ; 911D
    ADC #$00                    ; 9120
    STA IdleTimer+1             ; 9122
    LDA IdleTimer+1             ; 9125
    CMP IdleLimit+1             ; 9128
    BCC B1B5_914A               ; 912B
    BNE B1B5_9137               ; 912D
    LDA IdleTimer               ; 912F
    CMP IdleLimit               ; 9132
    BCC B1B5_914A               ; 9135
B1B5_9137:
    LDA #$04                    ; 9137
    STA VT_411C                 ; 9139
    LDA #$00                    ; 913C
    STA WarmBootSignature       ; 913E
    STA WarmBootSignature+1     ; 9141
    STA WarmBootSignature+2     ; 9144
    STA WarmBootSignature+3     ; 9147
B1B5_914A:
    RTS                         ; 914A
B1B5_914B:
; data region $36B14B-$36B14B (table): bank 1B5 $914B: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $914B, read by LDA $914B,X at $88B8 in the noise-channel note routine $889D with X = the high nibble of the stream byte (four LSR at $889F, TAX at $88B2; nibble $F returns at $88AC and $C at $88B1, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $908A at $88C2 starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $914A sets it too; entries 1-11 are noted at $914C
    .byte $01
; data region $36B14C-$36B156 (table): noise-note to sound number table, 12 entries indexed by the note nibble (LDA $914B,X at $88B8)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1B5_9157:
    .byte $00,$04,$08,$0C,$00,$0C
B1B5_915D:
    .addr StepVolumeEnvelope    ; 915D
; data region $36B15F-$36B160 (table): sound jump table, 4 words indexed by channel flags & $06 (code at $858B)
    .addr B1B5_8685             ; 915F
    .addr B1B5_8699             ; 9161
    .addr B1B5_86EA             ; 9163
B1B5_9165:
; data region $36B165-$36B170 (table): sound jump table, one word per channel 0-5 (code at $8FB3)
    .addr B1B5_8FC7             ; 9165
    .addr B1B5_8FC7             ; 9167
    .addr SilenceTriangle       ; 9169
    .addr B1B5_9015             ; 916B
    .addr B1B5_8FE8             ; 916D
    .addr B1B5_8FC7             ; 916F
B1B5_9171:
    .addr B1B5_8CC4             ; 9171
    .addr B1B5_8CEE             ; 9173
    .addr B1B5_8D54             ; 9175
    .addr RunStreamControl      ; 9177
B1B5_9179:
; data region $36B179-$36B1C0 (table): note period table, 36 words: read at $8B13 (base $9191, note*2 + transpose) and at $8AAE (negative transpose, base $9179)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1B5_9191:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B1B5_91C1:
; data region $36B1C1-$36B1C4 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $00,$05
    .addr B1B5_940F             ; 91C3
B1B5_91C5:
; data region $36B1C5-$36B1C8 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $00,$05
    .addr B1B5_940F             ; 91C7
B1B5_91C9:
; data region $36B1C9-$36B1CC (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $00,$05
    .addr B1B5_9415             ; 91CB
B1B5_91CD:
; data region $36B1CD-$36B1D0 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $00,$05
    .addr B1B5_9422             ; 91CF
B1B5_91D1:
; data region $36B1D1-$36B1D4 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $00,$05
    .addr B1B5_9422             ; 91D3
B1B5_91D5:
; data region $36B1D5-$36B39E (table): envelope pointer table ($91D5, 49 words, up to the first record) and the envelope records they point at, read through ($F2),Y by the volume envelope code at $85D9 and the pitch envelope code at $876D; each record ends with $FF or $FE count
    .addr B1B5_9237             ; 91D5
    .addr B1B5_923D             ; 91D7
    .addr B1B5_9243             ; 91D9
    .addr B1B5_9249             ; 91DB
    .addr B1B5_924F             ; 91DD
    .addr B1B5_9256             ; 91DF
    .addr B1B5_925C             ; 91E1
    .addr B1B5_9262             ; 91E3
    .addr B1B5_9268             ; 91E5
    .addr B1B5_926F             ; 91E7
    .addr B1B5_9273             ; 91E9
    .addr B1B5_9279             ; 91EB
    .addr B1B5_927F             ; 91ED
    .addr B1B5_9289             ; 91EF
    .addr B1B5_928F             ; 91F1
    .addr B1B5_9295             ; 91F3
    .addr B1B5_929A             ; 91F5
    .addr B1B5_92A1             ; 91F7
    .addr B1B5_92A8             ; 91F9
    .addr B1B5_92AE             ; 91FB
    .addr B1B5_92B3             ; 91FD
    .addr B1B5_92B9             ; 91FF
    .addr B1B5_92C0             ; 9201
    .addr B1B5_92C6             ; 9203
    .addr B1B5_92CD             ; 9205
    .addr B1B5_92D3             ; 9207
    .addr B1B5_92DC             ; 9209
    .addr B1B5_92E1             ; 920B
    .addr B1B5_92E8             ; 920D
    .addr B1B5_92EE             ; 920F
    .addr B1B5_92F5             ; 9211
    .addr B1B5_92FB             ; 9213
    .addr B1B5_9301             ; 9215
    .addr B1B5_930A             ; 9217
    .addr B1B5_9312             ; 9219
    .addr B1B5_9318             ; 921B
    .addr B1B5_931D             ; 921D
    .addr B1B5_9323             ; 921F
    .addr B1B5_932A             ; 9221
    .addr B1B5_9331             ; 9223
    .addr B1B5_9337             ; 9225
    .addr B1B5_933E             ; 9227
    .addr B1B5_934D             ; 9229
    .addr B1B5_935C             ; 922B
    .addr B1B5_936B             ; 922D
    .addr B1B5_937A             ; 922F
    .addr B1B5_937F             ; 9231
    .addr B1B5_9380             ; 9233
    .addr B1B5_9390             ; 9235
B1B5_9237:
    .byte $14,$25,$34,$30,$11,$FF
B1B5_923D:
    .byte $16,$25,$34,$30,$11,$FF
B1B5_9243:
    .byte $15,$16,$15,$14,$13,$FF
B1B5_9249:
    .byte $14,$25,$34,$43,$52,$FF
B1B5_924F:
    .byte $18,$17,$16,$15,$14,$13,$FF
B1B5_9256:
    .byte $14,$25,$36,$35,$34,$FF
B1B5_925C:
    .byte $17,$28,$37,$30,$12,$FF
B1B5_9262:
    .byte $17,$16,$15,$14,$13,$FF
B1B5_9268:
    .byte $14,$15,$16,$15,$14,$13,$FF
B1B5_926F:
    .byte $16,$25,$34,$FF
B1B5_9273:
    .byte $16,$15,$34,$43,$52,$FF
B1B5_9279:
    .byte $14,$14,$34,$43,$52,$FF
B1B5_927F:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B1B5_9289:
    .byte $16,$15,$34,$43,$52,$FF
B1B5_928F:
    .byte $1A,$24,$23,$12,$11,$FF
B1B5_9295:
    .byte $19,$25,$34,$43,$FF
B1B5_929A:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B1B5_92A1:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B1B5_92A8:
    .byte $16,$15,$24,$33,$43,$FF
B1B5_92AE:
    .byte $17,$15,$14,$43,$FF
B1B5_92B3:
    .byte $1B,$16,$25,$34,$43,$FF
B1B5_92B9:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B1B5_92C0:
    .byte $19,$16,$25,$34,$43,$FF
B1B5_92C6:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1B5_92CD:
    .byte $16,$16,$15,$14,$13,$FF
B1B5_92D3:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B1B5_92DC:
    .byte $18,$35,$24,$13,$FF
B1B5_92E1:
    .byte $17,$16,$35,$34,$33,$12,$FF
B1B5_92E8:
    .byte $15,$16,$15,$14,$13,$FF
B1B5_92EE:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1B5_92F5:
    .byte $1A,$18,$17,$16,$15,$FF
B1B5_92FB:
    .byte $18,$16,$25,$34,$43,$FF
B1B5_9301:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B1B5_930A:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B1B5_9312:
    .byte $16,$15,$24,$33,$42,$FF
B1B5_9318:
    .byte $14,$25,$34,$43,$FF
B1B5_931D:
    .byte $15,$27,$16,$15,$14,$FF
B1B5_9323:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B1B5_932A:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B1B5_9331:
    .byte $14,$16,$15,$14,$13,$FF
B1B5_9337:
    .byte $14,$14,$35,$44,$53,$42,$FF
B1B5_933E:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1B5_934D:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1B5_935C:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1B5_936B:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B1B5_937A:
    .byte $FB,$10,$17,$FE,$FF
B1B5_937F:
    .byte $FF
B1B5_9380:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1B5_9390:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1B5_939F:
; data region $36B39F-$36B40E (table): DMC sample table, 4 bytes ($4010-$4013) per entry, read at $8908 with index sound - $35 (sounds $37 and up) or note + $0584; 28 entries up to the stream data that follows
    .byte $0F
B1B5_93A0:
    .byte $00
B1B5_93A1:
    .byte $05
B1B5_93A2:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B1B5_940F:
; data region $36B40F-$36B42B (sound): bank 1B5 $940F-$942B: the channel-5 streams of the drum sounds 1-5 ($940F for sounds 1 and 2, $9415 for 3, $9422 for 4 and 5; headers $91C1-$91D4, which are identified), each running to $FF; read by the driver when PlayDrumNote ($889D) starts one of them for a noise-channel note (note-to-sound table $914B: notes 0-4 give sounds 1-5); StartSound skips a channel that holds a higher sound number (CMP SndChanSound,X / BCS), and the recordings never got a drum onto channel 5
    .byte $01,$45,$24,$21,$11,$FF
B1B5_9415:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B1B5_9422:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1B5_942C:
    .byte $28
; data region $36B42D-$36B45B (table): sound request table: request $05CD (or the game's own request byte) -> sound number, read by LDA $942C,Y at $9083; 48 entries up to the sound pointer table
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06
    .byte $07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16
    .byte $17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1B5_945C:
; data region $36B45C-$36B4B7 (table): sound pointer table, 46 words up to the first sound header (StartSound takes sounds below $37; LDA $945C,Y at $83F2)
    .byte $00,$00
    .addr B1B5_91C1             ; 945E
    .addr B1B5_91C5             ; 9460
    .addr B1B5_91C9             ; 9462
    .addr B1B5_91CD             ; 9464
    .addr B1B5_91D1             ; 9466
    .addr B1B5_95FF             ; 9468
    .addr B1B5_9609             ; 946A
    .addr B1B5_961E             ; 946C
    .addr B1B5_963D             ; 946E
    .addr B1B5_9647             ; 9470
    .addr B1B5_9663             ; 9472
    .addr B1B5_967F             ; 9474
    .addr B1B5_969D             ; 9476
    .addr B1B5_96B6             ; 9478
    .addr B1B5_96CC             ; 947A
    .addr B1B5_96D4             ; 947C
    .addr B1B5_9715             ; 947E
    .addr B1B5_972D             ; 9480
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr B1B5_94B8             ; 94AC
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B1B5_94B8:
    .byte $02,$00
    .addr B1B5_94C2             ; 94BA
    .byte $01
    .addr B1B5_9549             ; 94BD
    .byte $02
    .addr B1B5_95A5             ; 94C0
B1B5_94C2:
    .byte $E9,$30,$EA,$05,$D7,$B1,$17,$72,$E3,$42,$40,$91,$41,$72,$50,$43
    .byte $22,$20,$91,$21,$52,$40,$23,$E4,$B1,$B1,$B1,$E3,$01,$E4,$B1,$91
    .byte $91,$71,$9F,$90,$E3,$00,$40,$90,$E4,$90,$E3,$00,$40,$90,$E4,$90
    .byte $E3,$00,$40,$90,$E4,$90,$E3,$00,$40,$90,$E4,$90,$E3,$20,$50,$90
    .byte $E4,$90,$E3,$20,$50,$90,$E4,$90,$E3,$20,$50,$90,$E4,$90,$E3,$20
    .byte $50,$90,$E4,$40,$70,$B0,$E3,$40,$E4,$40,$70,$B0,$E3,$40,$E4,$40
    .byte $70,$B0,$E3,$40,$E4,$40,$70,$B0,$E3,$40,$93,$43,$03,$E4,$93,$E3
    .byte $20,$40,$51,$00,$20,$41,$E4,$B0,$E3,$00,$41,$E4,$B0,$E3,$00,$41
    .byte $E4,$9F,$FE,$FF
    .addr B1B5_94C2             ; 9546
; data region $36B548-$36B548 (sound): bank 1B5 $9548: a $FD byte after the loop command ($FE $FF -> $94C2) that ends a channel stream; the driver always jumps back and never reads it
    .byte $FD
B1B5_9549:
    .byte $EA,$05,$D7,$B1,$17,$72,$E4,$41,$91,$41,$91,$41,$91,$41,$91,$21
    .byte $91,$21,$91,$21,$91,$21,$91,$41,$71,$41,$71,$71,$41,$41,$71,$01
    .byte $41,$91,$01,$41,$91,$01,$41,$01,$41,$91,$41,$01,$41,$91,$41,$21
    .byte $51,$91,$51,$21,$51,$91,$51,$41,$71,$B1,$71,$41,$71,$B1,$71,$91
    .byte $41,$01,$91,$41,$01,$91,$41,$21,$51,$41,$91,$41,$71,$41,$71,$91
    .byte $41,$01,$91,$91,$41,$01,$91,$FE,$FF
    .addr B1B5_9549             ; 95A2
; data region $36B5A4-$36B5A4 (sound): bank 1B5 $95A4: a $FD byte after the loop command ($FE $FF -> $9549), never reached by the driver
    .byte $FD
B1B5_95A5:
    .byte $EA,$05,$D7,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$01,$C1,$01
    .byte $C1,$01,$C1,$01,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $C1,$21,$C1,$C1,$21,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$21,$C1,$C1,$21,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$FE,$FF
    .addr B1B5_95A5             ; 95FC
; data region $36B5FE-$36B5FE (sound): bank 1B5 $95FE: a $FD byte after the loop command ($FE $FF -> $95A5), never reached by the driver
    .byte $FD
B1B5_95FF:
; data region $36B5FF-$36B602 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $00,$04
    .addr B1B5_9603             ; 9601
B1B5_9603:
; data region $36B603-$36B608 (unused): bank 1B5 $9603-$9608: the channel-4 stream of sound $06 (header $95FF, pointer table $945C entry 6), to its $FF; the game's only sound requests are $00 and $12 (STA SndRequest at $A69D and $A335/$A5C1/$AEC2; $FE at $D189 stops all), which the request table $942C turns into sounds $28 and $08, so sound $06 never plays
    .byte $0F,$10,$AA,$F0,$EF,$FF
B1B5_9609:
; data region $36B609-$36B60C (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $00,$04
    .addr B1B5_960D             ; 960B
B1B5_960D:
; data region $36B60D-$36B61D (unused): bank 1B5 $960D-$961D: the channel-4 stream of sound $07 (header $9609), to its $FF; never played (no request selects sound $07, see $36B603)
    .byte $02,$30,$02,$F3,$BA,$83,$97,$53,$37,$23,$17,$00,$33,$03,$32,$00
    .byte $FF
B1B5_961E:
    .byte $00,$04
    .addr B1B5_9622             ; 9620
B1B5_9622:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B1B5_963D:
; data region $36B63D-$36B640 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $00,$04
    .addr B1B5_9641             ; 963F
B1B5_9641:
; data region $36B641-$36B646 (unused): bank 1B5 $9641-$9646: the channel-4 stream of sound $09 (header $963D), to its $FF; never played (see $36B603)
    .byte $0F,$A0,$C0,$F0,$EF,$FF
B1B5_9647:
; data region $36B647-$36B64A (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $00,$05
    .addr B1B5_964B             ; 9649
B1B5_964B:
    .byte $09,$4E,$6E,$9E,$CE,$EE,$EE,$DE,$CE,$BE,$AE,$9E,$8E,$7E,$7E,$6E
    .byte $5E,$4E,$3E,$2E,$2E,$2E,$0E,$FF
B1B5_9663:
; data region $36B663-$36B666 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $00,$05
    .addr B1B5_9667             ; 9665
B1B5_9667:
    .byte $08,$43,$63,$93,$C3,$E3,$E3,$D3,$C3,$B3,$A3,$93,$83,$73,$73,$63
    .byte $53,$43,$33,$23,$23,$23,$03,$FF
B1B5_967F:
; data region $36B67F-$36B685 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $01,$04
    .addr B1B5_9686             ; 9681
    .byte $05
    .addr B1B5_9697             ; 9684
B1B5_9686:
    .byte $01,$30,$88,$40,$F0,$00,$00,$00,$00,$01,$F0,$88,$20,$0A,$10,$0B
    .byte $FF
B1B5_9697:
    .byte $01,$AC,$00,$03,$32,$FF
B1B5_969D:
; data region $36B69D-$36B6A3 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $01,$04
    .addr B1B5_96A4             ; 969F
    .byte $05
    .addr B1B5_96B0             ; 96A2
B1B5_96A4:
; data region $36B6A4-$36B6B5 (unused): bank 1B5 $96A4-$96B5: the channel-4 ($96A4) and channel-5 ($96B0) streams of sound $0D (header $969D), each to its $FF; never played (see $36B603)
    .byte $01,$70,$A2,$F3,$BA,$83,$97,$53,$37,$23,$17,$FF
B1B5_96B0:
    .byte $01,$AC,$00,$03,$32,$FF
B1B5_96B6:
; data region $36B6B6-$36B6B9 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $00,$05
    .addr B1B5_96BA             ; 96B8
B1B5_96BA:
; data region $36B6BA-$36B6CB (unused): bank 1B5 $96BA-$96CB: the channel-5 stream of sound $0E (header $96B6), to its $FF; never played (see $36B603)
    .byte $01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD,$BC,$EF,$EF,$EE
    .byte $EF,$FF
B1B5_96CC:
; data region $36B6CC-$36B6CF (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $00,$05
    .addr B1B5_96D0             ; 96CE
B1B5_96D0:
; data region $36B6D0-$36B6D3 (unused): bank 1B5 $96D0-$96D3: the channel-5 stream of sound $0F (header $96CC), to its $FF; never played (see $36B603)
    .byte $02,$8E,$7E,$FF
B1B5_96D4:
; data region $36B6D4-$36B6D7 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $00,$04
    .addr B1B5_96D8             ; 96D6
B1B5_96D8:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B1B5_9715:
; data region $36B715-$36B718 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $00,$04
    .addr B1B5_9719             ; 9717
B1B5_9719:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B1B5_972D:
; data region $36B72D-$36B733 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $945C and read by StartSound $83D5
    .byte $01,$04
    .addr B1B5_9734             ; 972F
    .byte $05
    .addr B1B5_9745             ; 9732
B1B5_9734:
    .byte $01,$30,$88,$40,$F0,$00,$00,$00,$00,$01,$F0,$88,$20,$0A,$10,$0B
    .byte $FF
B1B5_9745:
    .incbin "baserom.bin", $36B745, $08BB   ; never accessed in recorded play
