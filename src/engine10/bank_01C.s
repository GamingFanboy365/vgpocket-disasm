; Shared engine (10 games) -- bank $01C, file $038000-$039FFF, CPU $A000-$BFFF
; code 3273 bytes, CPU data 2934, graphics 0, untouched 3295
.segment "BANK_01C"

; data region $038000-$038000 (unused): bank number byte $0C at the start of bank 01C (each engine bank starts with its index in the engine, $00-$0F); the type table SubGameObjectTypes follows at $A001 and is read at $A001 + 2 * type (EVTCVTFun $E6D7); no code reads $A000 (no operand or data word for it; the LDA #$00/#$A0 pairs that make $A000 store the pointer $00A0)
    .byte $0C
SoundStopAll:
; clears the six channels' sound numbers $0707-$070C and $076A, then SoundSilenceApu
    LDA #$00                    ; A001
    STX SndPtr                  ; A003
    TAX                         ; A005
B01C_A006:
    STA SndChanSound,X          ; A006
    INX                         ; A009
    CPX #$06                    ; A00A
    BCC B01C_A006               ; A00C
    STA SndFrameDivider         ; A00E
    LDX SndPtr                  ; A011
SoundSilenceApu:
; triangle off (linear counter 0), square 1/2 and noise volume $30, sweeps $7F, with SoundDelay between writes
    LDA #$0B                    ; A013
    STA SND_CHN                 ; A015
    LDA #$00                    ; A018
    STA TRI_LINEAR              ; A01A
    LDA #$0F                    ; A01D
    STA SND_CHN                 ; A01F
    LDA #$30                    ; A022
    STA SQ1_VOL                 ; A024
    JSR SoundDelay              ; A027
    STA SQ2_VOL                 ; A02A
    JSR SoundDelay              ; A02D
    STA NOISE_VOL               ; A030
    JSR SoundDelay              ; A033
    LDA #$7F                    ; A036
    JSR SoundDelay              ; A038
    STA SQ1_SWEEP               ; A03B
    JSR SoundDelay              ; A03E
    STA SQ2_SWEEP               ; A041
    RTS                         ; A044
SoundPlay:
; sound A ($075E): numbers $28 and up stop everything first; the sound's header (table at $B02C) starts each listed channel whose current sound number is not higher
    STA SndCurSound             ; A045
    CMP #$37                    ; A048
    BCC B01C_A04F               ; A04A
    JMP PlayDmcSample           ; A04C
B01C_A04F:
    CMP #$28                    ; A04F
    BCC B01C_A056               ; A051
    JSR SoundStopAll            ; A053
B01C_A056:
    JMP B01C_A059               ; A056
B01C_A059:
    STX SndScratch              ; A059
    STY SndScratch+1            ; A05B
    LDA SndCurSound             ; A05D
    ASL A                       ; A060
    TAY                         ; A061
    LDA B01C_B02C,Y             ; A062
    STA SndHeaderPtr            ; A065
    INY                         ; A067
    LDA B01C_B02C,Y             ; A068
    STA SndHeaderPtr+1          ; A06B
    LDY #$00                    ; A06D
    LDA (SndHeaderPtr),Y        ; A06F
    STA SndTrackCount           ; A071
B01C_A073:
    INY                         ; A073
    LDA (SndHeaderPtr),Y        ; A074
    TAX                         ; A076
    LDA SndCurSound             ; A077
    CMP SndChanSound,X          ; A07A
    BCS B01C_A084               ; A07D
    INY                         ; A07F
    INY                         ; A080
    JMP B01C_A0EA               ; A081
B01C_A084:
    INY                         ; A084
    LDA (SndHeaderPtr),Y        ; A085
    STA SndStreamLo,X           ; A087
    STA SndTrackPtr             ; A08A
    INY                         ; A08C
    LDA (SndHeaderPtr),Y        ; A08D
    STA SndStreamHi,X           ; A08F
    STA SndTrackPtr+1           ; A092
    LDA #$00                    ; A094
    STA SndLoopCount,X          ; A096
    LDA #$01                    ; A099
    STA SndNoteTimer,X          ; A09B
    CPX #$03                    ; A09E
    BEQ B01C_A0CE               ; A0A0
    LDA #$F8                    ; A0A2
    STA SndPeriodHiLast,X       ; A0A4
    CPX #$05                    ; A0A7
    BEQ B01C_A0CE               ; A0A9
    LDA #$00                    ; A0AB
    STA SndChanMode,X           ; A0AD
    STA SndVolumeLimit,X        ; A0B0
    STA SndPeriodOffset,X       ; A0B3
    CPX #$04                    ; A0B6
    BEQ B01C_A0CE               ; A0B8
    STA SndTranspose,X          ; A0BA
    CPX #$02                    ; A0BD
    BEQ B01C_A0CE               ; A0BF
    STA SndAltDuty,X            ; A0C1
    LDA #$01                    ; A0C4
    STA SndPitchEnvDelay,X      ; A0C6
    LDA #$80                    ; A0C9
    STA SndEchoMode,X           ; A0CB
B01C_A0CE:
    STY SndPtr                  ; A0CE
    LDY #$00                    ; A0D0
    LDA (SndTrackPtr),Y         ; A0D2
    INY                         ; A0D4
    CMP #$10                    ; A0D5
    BCC B01C_A0DE               ; A0D7
    CPX #$04                    ; A0D9
    BEQ B01C_A0DE               ; A0DB
    DEY                         ; A0DD
B01C_A0DE:
    TYA                         ; A0DE
    STA SndChanFlags,X          ; A0DF
    LDY SndPtr                  ; A0E2
    LDA SndCurSound             ; A0E4
    STA SndChanSound,X          ; A0E7
B01C_A0EA:
    DEC SndTrackCount           ; A0EA
    BMI B01C_A0F1               ; A0EC
    JMP B01C_A073               ; A0EE
B01C_A0F1:
    LDX SndScratch              ; A0F1
    LDY SndScratch+1            ; A0F3
    RTS                         ; A0F5
; data region $0380F6-$03810C (unused): bank 01C $A0F6-$A10C: the sound driver routine ApplySoundMute $A0F6 up to the opcode of LDY #$00 (its end is the unused region at $03810D): STA $075D / CMP #$00 / BEQ $A100 / JMP $A013 / LDA $070B / BNE $A111 / LDA $0707 / BEQ $A111 / LDX #$00 / LDY #$00; its only caller is the JSR $A0F6 at $A160 in the driver entry $A142, which nothing calls, and the word $A0F6 occurs nowhere else in bank 01C or the fixed banks; EVTCVTFun's LDA $A001,Y / $A101,Y reads ($E6D7-$E6E8) are made with an object bank at $A000, not this one; the CPU-read flags on $A0F6 and $A10C are discarded reads (after the RTS at $A0F5; the taken branch at $A1F0, page crossing)
    .byte $8D,$5D,$07,$C9,$00,$F0,$03,$4C,$13,$A0,$AD,$0B,$07,$D0,$0C,$AD
    .byte $07,$07,$F0,$07,$A2,$00,$A0
; data region $03810D-$038111 (unused): bank 01C $A10D-$A111: end of the routine $A0F6 (LDX #$00 / LDY #$00 / JSR $A11C / RTS, after STA $075D / CMP #$00 / BEQ / JMP SoundSilenceApu / LDA $070B / BNE / LDA $0707 / BEQ); its only caller is the JSR $A0F6 at $A160 inside the routine $A142, which nothing calls (see the next line)
    .byte $00,$20,$1C,$A1,$60
B01C_A112:
    LDA #$30                    ; A112
    STA SQ1_VOL,X               ; A114
    JSR SoundDelay              ; A117
    BNE B01C_A12E               ; A11A
SoundRestartSquare:
; channel muted ($0713 & $41 or $0769): volume $30, else SoundWriteVolume; then period $07A9 / $0755 to the square registers
    LDA SndChanFlags,X          ; A11C
    AND #$41                    ; A11F
    ORA SndMuteFlag             ; A121
    BNE B01C_A112               ; A124
    LDA SndChanVolume,X         ; A126
    JSR SoundWriteVolume        ; A129
    LDX #$00                    ; A12C
B01C_A12E:
    LDA SndPeriodLoLast,X       ; A12E
    STA SQ1_LO,Y                ; A131
    JSR SoundDelay              ; A134
    LDA SndPeriodHiLast,X       ; A137
    ORA #$08                    ; A13A
    STA SQ1_HI,Y                ; A13C
    JMP SoundDelay              ; A13F
; data region $038142-$038162 (unused): bank 01C $A142-$A162: routine $A142 that nothing calls: LDA $076A / BEQ $A158 / INC $0770 / LDA $0770 / CMP $076A / BNE $A158 / LDA #$00 / STA $0770 / RTS / $A158: LDA $0700 / CMP $0769 / BEQ $A163 / JSR $A0F6, falling into SoundUpdateChannels $A163 (a frame divider: it updates the channels only on every $076A-th call); UpdateSound $ACB6 calls SoundUpdateChannels $A163 directly, and no operand, lo/hi immediate pair or data word in bank 01C gives $A142; no recording executes it
    .byte $AD,$6A,$07,$F0,$11,$EE,$70,$07,$AD,$70,$07,$CD,$6A,$07,$D0,$06
    .byte $A9,$00,$8D,$70,$07,$60,$AD,$00,$07,$CD,$69,$07,$F0,$03,$20,$F6
    .byte $A0
SoundUpdateChannels:
; SoundUpdateChannel for each of the six channels that has a sound ($0707,X), register offset from the table at $AD27
    LDX #$00                    ; A163
    LDY #$00                    ; A165
B01C_A167:
    STX SndCurChannel           ; A167
    STY SndCurRegOffset         ; A16A
    LDA SndChanSound,X          ; A16D
    BEQ B01C_A175               ; A170
    JSR SoundUpdateChannel      ; A172
B01C_A175:
    INX                         ; A175
    CPX #$06                    ; A176
    BEQ B01C_A181               ; A178
    LDA B01C_AD27,X             ; A17A
    TAY                         ; A17D
    JMP B01C_A167               ; A17E
B01C_A181:
    RTS                         ; A181
SoundUpdateChannel:
; counts the note length $0701 down; at 0 reads the stream (SoundReadStream), else runs the volume envelope
    JSR SelectSoundStubY        ; A182
    LDA SndMuteFlag             ; A185
    BEQ B01C_A191               ; A188
    LDA SndChanSound,X          ; A18A
    CMP #$27                    ; A18D
    BNE B01C_A181               ; A18F
B01C_A191:
    DEC SndNoteTimer,X          ; A191
    BNE B01C_A1A8               ; A194
    LDY #$00                    ; A196
    LDA SndStreamLo,X           ; A198
    STA SndStreamPtr            ; A19B
    LDA SndStreamHi,X           ; A19D
    STA SndStreamPtr+1          ; A1A0
    LDA SndChanFlags,X          ; A1A2
    JMP SoundReadStream         ; A1A5
B01C_A1A8:
    CPX #$02                    ; A1A8
    BEQ B01C_A21D               ; A1AA
    BCS B01C_A181               ; A1AC
    LDA SndChanFlags,X          ; A1AE
    AND #$41                    ; A1B1
    BNE B01C_A181               ; A1B3
    LDA SndEchoMode,X           ; A1B5
    BMI B01C_A1DE               ; A1B8
    LDA SndChanTempo,X          ; A1BA
    STA SndPtr                  ; A1BD
    LDA SndEchoMode,X           ; A1BF
    AND #$10                    ; A1C2
    BEQ B01C_A1CB               ; A1C4
    LDA SndPtr                  ; A1C6
    ASL A                       ; A1C8
    STA SndPtr                  ; A1C9
B01C_A1CB:
    LDA SndNoteTimer,X          ; A1CB
B01C_A1CE:
    SEC                         ; A1CE
    SBC SndPtr                  ; A1CF
    BEQ B01C_A20D               ; A1D1
    BCS B01C_A1CE               ; A1D3
B01C_A1D5:
    LDA SndChanFlags,X          ; A1D5
    AND #$06                    ; A1D8
    CMP #$06                    ; A1DA
    BEQ B01C_A1ED               ; A1DC
B01C_A1DE:
    LDA SndChanMode,X           ; A1DE
    AND #$10                    ; A1E1
    BEQ B01C_A1ED               ; A1E3
    DEC SndPitchEnvDelay,X      ; A1E5
    BNE B01C_A1ED               ; A1E8
    INC SndPitchEnvDelay,X      ; A1EA
B01C_A1ED:
    DEC SndVolEnvDelay,X        ; A1ED
    BNE B01C_A20C               ; A1F0
    INC SndVolEnvDelay,X        ; A1F2
    JSR SoundStartRelease       ; A1F5
    LDA SndChanFlags,X          ; A1F8
    AND #$06                    ; A1FB
    TAY                         ; A1FD
    LDA B01C_AD2D,Y             ; A1FE
    STA SndPtr                  ; A201
    INY                         ; A203
    LDA B01C_AD2D,Y             ; A204
    STA SndPtr+1                ; A207
    JMP (SndPtr)                ; A209
B01C_A20C:
    RTS                         ; A20C
B01C_A20D:
    LDA SndNotePeriodLo,X       ; A20D
    STA SndPeriod               ; A210
    LDA SndNotePeriodHi,X       ; A212
    STA SndPeriod+1             ; A215
    JSR StorePeriodHistory      ; A217
    JMP B01C_A1D5               ; A21A
B01C_A21D:
    INC SndTriangleTick         ; A21D
    LDA SndTriangleTick         ; A220
    AND #$40                    ; A223
    BNE B01C_A248               ; A225
    LDA SndTriangleTick         ; A227
    AND #$0F                    ; A22A
    BNE B01C_A248               ; A22C
    LDA SndNoteLevel,X          ; A22E
    BEQ B01C_A248               ; A231
    CMP #$80                    ; A233
    BCS B01C_A248               ; A235
    LDA SndTriLinear            ; A237
    SEC                         ; A23A
    SBC #$40                    ; A23B
    BCC B01C_A248               ; A23D
    STA SndTriLinear            ; A23F
; data region $038242-$038247 (code): bank 01C $A242-$A247: STA TRI_LINEAR / JSR SoundDelay: straight-line code after STA SndTriLinear at $A23F, reached when the SBC #$40 at $A23B does not borrow (BCC $A248 at $A23D not taken)
    STA TRI_LINEAR              ; A242
    JSR SoundDelay              ; A245
B01C_A248:
    RTS                         ; A248
SoundStepEnvelope:
; next step of envelope $0797 (table at $ADA5): volume, hold time $0799, loop commands $FB-$FF
    LDA SndVolEnvelope,X        ; A249
    ASL A                       ; A24C
    TAY                         ; A24D
    LDA B01C_ADA5,Y             ; A24E
    STA SndPtr                  ; A251
    INY                         ; A253
    LDA B01C_ADA5,Y             ; A254
    STA SndPtr+1                ; A257
B01C_A259:
    LDA SndVolEnvStep,X         ; A259
    TAY                         ; A25C
    LDA (SndPtr),Y              ; A25D
    CMP #$FB                    ; A25F
    BCS B01C_A2BE               ; A261
    CMP #$10                    ; A263
    BCC B01C_A26E               ; A265
    LSR A                       ; A267
    LSR A                       ; A268
    LSR A                       ; A269
    LSR A                       ; A26A
    STA SndVolEnvDelay,X        ; A26B
B01C_A26E:
    INC SndVolEnvStep,X         ; A26E
    LDA (SndPtr),Y              ; A271
    AND #$0F                    ; A273
    BEQ SoundSetVolume          ; A275
    SEC                         ; A277
    SBC SndVolumeDrop,X         ; A278
    BCC B01C_A281               ; A27B
    BEQ B01C_A281               ; A27D
    BNE SoundSetVolume          ; A27F
B01C_A281:
    LDA #$01                    ; A281
SoundSetVolume:
; $075B = A, then SoundWriteVolume
    STA SndChanVolume,X         ; A283
SoundWriteVolume:
; volume minus fade $076D (at least 1), duty bits $0767 or $07B9, to the channel's volume register unless the effect channel has it (SoundChannelReg)
    ORA SndChanVolume,X         ; A286
    BEQ B01C_A293               ; A289
    SEC                         ; A28B
    SBC SndVolumeLimit,X        ; A28C
    BCC B01C_A2B0               ; A28F
    BEQ B01C_A2B0               ; A291
B01C_A293:
    STA SndPtr                  ; A293
    LDA SndChanMode,X           ; A295
    AND #$20                    ; A298
    BNE B01C_A2B4               ; A29A
    LDA SndPtr                  ; A29C
    ORA SndChanDuty,X           ; A29E
B01C_A2A1:
    JSR SoundChannelReg         ; A2A1
    BCS B01C_A2AC               ; A2A4
    STA SQ1_VOL,X               ; A2A6
    JSR SoundDelay              ; A2A9
B01C_A2AC:
    LDX SndCurChannel           ; A2AC
    RTS                         ; A2AF
B01C_A2B0:
    LDA #$01                    ; A2B0
    BNE B01C_A293               ; A2B2
B01C_A2B4:
    LDA SndAltDuty,X            ; A2B4
    AND #$F0                    ; A2B7
    ORA SndPtr                  ; A2B9
    JMP B01C_A2A1               ; A2BB
B01C_A2BE:
    CMP #$FE                    ; A2BE
    BEQ B01C_A2D0               ; A2C0
    BCS B01C_A343               ; A2C2
    INC SndVolEnvStep,X         ; A2C4
    LDA SndVolEnvStep,X         ; A2C7
    STA SndVolEnvLoopStep,X     ; A2CA
    JMP B01C_A259               ; A2CD
B01C_A2D0:
    INY                         ; A2D0
    INC SndVolEnvLoopCount,X    ; A2D1
    LDA (SndPtr),Y              ; A2D4
    CMP SndVolEnvLoopCount,X    ; A2D6
    BNE B01C_A2EC               ; A2D9
    LDA #$00                    ; A2DB
    STA SndVolEnvLoopCount,X    ; A2DD
    STA SndVolEnvLoopStep,X     ; A2E0
    INC SndVolEnvStep,X         ; A2E3
    INC SndVolEnvStep,X         ; A2E6
    JMP B01C_A259               ; A2E9
B01C_A2EC:
    LDA SndVolEnvLoopStep,X     ; A2EC
    STA SndVolEnvStep,X         ; A2EF
    JMP B01C_A259               ; A2F2
B01C_A2F5:
; data region $0382F5-$038304 (code): bank 01C $A2F5-$A304: routine $A2F5 (DEC $079B,X / BMI $A343 / DEC $075B,X / BMI $A305 / LDA $075B,X / JMP $A283): entry 1 of the channel-mode routine table $AD2D, read by LDA $AD2D,Y at $A1FE/$A204 with Y = $0713,X AND 6, then JMP ($00F2) at $A209
    DEC SndVolEnvStep,X         ; A2F5
    BMI B01C_A343               ; A2F8
    DEC SndChanVolume,X         ; A2FA
    BMI B01C_A305               ; A2FD
    LDA SndChanVolume,X         ; A2FF
    JMP SoundSetVolume          ; A302
B01C_A305:
    INC SndChanVolume,X         ; A305
    RTS                         ; A308
B01C_A309:
    LDA SndChanFlags,X          ; A309
    AND #$02                    ; A30C
    BNE B01C_A35A               ; A30E
SoundStartRelease:
; unless already released ($0713 bits 1-2 both set): when note length $0701 drops below $07A1, sets bits 1-2 (entry 6 of the envelope handler table at $AD2D); with $07B9 bits 2-3 set, SoundSetVolume (($07B9 & $0C) / 4)
    LDA SndChanFlags,X          ; A310
    AND #$06                    ; A313
    CMP #$06                    ; A315
    BEQ B01C_A34D               ; A317
    LDA SndNoteTimer,X          ; A319
    CMP SndReleaseTime,X        ; A31C
    BCS B01C_A34D               ; A31F
    LDA SndChanFlags,X          ; A321
    ORA #$06                    ; A324
    STA SndChanFlags,X          ; A326
    LDA SndAltDuty,X            ; A329
    AND #$0C                    ; A32C
    BNE B01C_A34E               ; A32E
    JMP SelectReleaseVolumeFlags; A330
SelectReleaseVolumeFlags:
; at the release: sets $0772,X bit 5 when bit 1 of $07B9,X is set (SoundWriteVolume then uses the high nibble of $07B9,X instead of the duty)
    LDA SndAltDuty,X            ; A333
    AND #$02                    ; A336
    BEQ B01C_A342               ; A338
    LDA SndChanMode,X           ; A33A
    ORA #$20                    ; A33D
    STA SndChanMode,X           ; A33F
B01C_A342:
    RTS                         ; A342
B01C_A343:
    LDA SndChanFlags,X          ; A343
    ORA #$04                    ; A346
    AND #$FD                    ; A348
    STA SndChanFlags,X          ; A34A
B01C_A34D:
    RTS                         ; A34D
B01C_A34E:
    LSR A                       ; A34E
    LSR A                       ; A34F
    STA SndPtr                  ; A350
    JSR SelectReleaseVolumeFlags; A352
    LDA SndPtr                  ; A355
    JMP SoundSetVolume          ; A357
B01C_A35A:
    LDA SndEchoMode,X           ; A35A
    BMI B01C_A389               ; A35D
    STY SndPtr                  ; A35F
    LDA SndEchoMode,X           ; A361
    AND #$0F                    ; A364
    STA SndScratch              ; A366
    LDA SndPeriodHistIndex,X    ; A368
    SEC                         ; A36B
    SBC #$01                    ; A36C
    AND #$03                    ; A36E
    SEC                         ; A370
    SBC SndScratch              ; A371
    AND #$03                    ; A373
    CPX #$01                    ; A375
    BNE B01C_A37B               ; A377
    ORA #$04                    ; A379
B01C_A37B:
    TAY                         ; A37B
    LDA SndPeriodHistLo,Y       ; A37C
    STA SndPeriod               ; A37F
    LDA SndPeriodHistHi,Y       ; A381
    STA SndPeriod+1             ; A384
    JSR WriteFullChannelPeriod  ; A386
B01C_A389:
    LDA SndAltDuty,X            ; A389
    AND #$0C                    ; A38C
    BNE B01C_A34D               ; A38E
    LDA SndVolEnvelope,X        ; A390
    BMI B01C_A3BA               ; A393
    LDA SndVolEnvStep,X         ; A395
    BMI B01C_A3BA               ; A398
    DEC SndFadeTimer,X          ; A39A
    BEQ B01C_A3A2               ; A39D
    JMP SoundStepEnvelope       ; A39F
B01C_A3A2:
    INC SndVolumeDrop,X         ; A3A2
    LDA SndVolumeDrop,X         ; A3A5
    CMP #$10                    ; A3A8
    BCC B01C_A3B1               ; A3AA
    LDA #$0F                    ; A3AC
    STA SndVolumeDrop,X         ; A3AE
B01C_A3B1:
    LDA SndFadeRate,X           ; A3B1
    STA SndFadeTimer,X          ; A3B4
    JMP SoundStepEnvelope       ; A3B7
B01C_A3BA:
    DEC SndFadeTimer,X          ; A3BA
    BNE B01C_A34D               ; A3BD
    LDA SndFadeRate,X           ; A3BF
    STA SndFadeTimer,X          ; A3C2
    DEC SndChanVolume,X         ; A3C5
    BMI B01C_A3D3               ; A3C8
    LDA #$01                    ; A3CA
    CMP SndChanVolume,X         ; A3CC
    BEQ B01C_A3D3               ; A3CF
    BCS B01C_A3D9               ; A3D1
B01C_A3D3:
    LDA SndChanVolume,X         ; A3D3
    JMP SoundWriteVolume        ; A3D6
B01C_A3D9:
    INC SndChanVolume,X         ; A3D9
    RTS                         ; A3DC
UpdatePitchEnvelope:
; pitch envelope $07B1,X (table $ADA5) at step $07B3,X: below 8 adds, from 8 subtracts the scaled step to/from the period $0791/$0794 (ScalePitchStep); $FB-$FF loop and end codes; same code as UpdatePitchEnvelope in Smart Monkey
    LDA SndPitchEnvelope,X      ; A3DD
    ASL A                       ; A3E0
    TAY                         ; A3E1
    LDA B01C_ADA5,Y             ; A3E2
    STA SndPtr                  ; A3E5
    INY                         ; A3E7
    LDA B01C_ADA5,Y             ; A3E8
    STA SndPtr+1                ; A3EB
    LDA SndPitchEnvStep,X       ; A3ED
    TAY                         ; A3F0
    LDA (SndPtr),Y              ; A3F1
    CMP #$FB                    ; A3F3
    BCS B01C_A469               ; A3F5
    CMP #$10                    ; A3F7
    BCC B01C_A402               ; A3F9
    LSR A                       ; A3FB
    LSR A                       ; A3FC
    LSR A                       ; A3FD
    LSR A                       ; A3FE
    STA SndPitchEnvDelay,X      ; A3FF
B01C_A402:
    INC SndPitchEnvStep,X       ; A402
    LDA (SndPtr),Y              ; A405
    AND #$0F                    ; A407
    STA SndPtr                  ; A409
    CMP #$08                    ; A40B
    BCS B01C_A416               ; A40D
    JSR ScalePitchStep          ; A40F
    JSR AddPitchStep            ; A412
    RTS                         ; A415
B01C_A416:
    LDA #$10                    ; A416
    SEC                         ; A418
    SBC SndPtr                  ; A419
    STA SndPtr                  ; A41B
    JSR ScalePitchStep          ; A41D
    JSR SubtractPitchStep       ; A420
    RTS                         ; A423
ScalePitchStep:
; $F2 = $F2 times $07AF,X by repeated addition; X reloaded from $0758
    LDA SndPitchEnvScale,X      ; A424
    TAX                         ; A427
    LDA SndPtr                  ; A428
B01C_A42A:
    DEX                         ; A42A
    BEQ B01C_A433               ; A42B
    CLC                         ; A42D
    ADC SndPtr                  ; A42E
    JMP B01C_A42A               ; A430
B01C_A433:
    LDX SndCurChannel           ; A433
    STA SndPtr                  ; A436
    RTS                         ; A438
AddPitchStep:
; $FC/$FD = period $0791/$0794,X + A
    CLC                         ; A439
    ADC SndNotePeriodLo,X       ; A43A
    STA SndPeriod               ; A43D
    BCC B01C_A449               ; A43F
    LDA SndNotePeriodHi,X       ; A441
    STA SndPeriod+1             ; A444
    INC SndPeriod+1             ; A446
    RTS                         ; A448
B01C_A449:
    LDA SndNotePeriodHi,X       ; A449
    STA SndPeriod+1             ; A44C
    RTS                         ; A44E
SubtractPitchStep:
; $FC/$FD = period $0791/$0794,X - $F2
    LDA SndNotePeriodLo,X       ; A44F
    SEC                         ; A452
    SBC SndPtr                  ; A453
    BCS B01C_A461               ; A455
    STA SndPeriod               ; A457
    LDA SndNotePeriodHi,X       ; A459
    STA SndPeriod+1             ; A45C
    DEC SndPeriod+1             ; A45E
    RTS                         ; A460
B01C_A461:
    STA SndPeriod               ; A461
    LDA SndNotePeriodHi,X       ; A463
    STA SndPeriod+1             ; A466
    RTS                         ; A468
B01C_A469:
    CMP #$FE                    ; A469
    BEQ B01C_A47B               ; A46B
    BCS B01C_A4A0               ; A46D
    INC SndPitchEnvStep,X       ; A46F
    LDA SndPitchEnvStep,X       ; A472
    STA SndPitchEnvLoopStep,X   ; A475
    JMP UpdatePitchEnvelope     ; A478
B01C_A47B:
    INY                         ; A47B
    INC SndPitchEnvLoopCount,X  ; A47C
    LDA (SndPtr),Y              ; A47F
    CMP SndPitchEnvLoopCount,X  ; A481
    BNE B01C_A497               ; A484
    LDA #$00                    ; A486
    STA SndPitchEnvLoopCount,X  ; A488
    STA SndPitchEnvLoopStep,X   ; A48B
    INC SndPitchEnvStep,X       ; A48E
    INC SndPitchEnvStep,X       ; A491
    JMP UpdatePitchEnvelope     ; A494
B01C_A497:
    LDA SndPitchEnvLoopStep,X   ; A497
    STA SndPitchEnvStep,X       ; A49A
    JMP UpdatePitchEnvelope     ; A49D
B01C_A4A0:
    LDA #$FF                    ; A4A0
    STA SndPitchEnvDelay,X      ; A4A2
    RTS                         ; A4A5
SoundReadStream:
; stream at ($F0): bit 0 of the channel mode selects the alternate reader at $A598
    LSR A                       ; A4A6
    BCC SoundStreamCommand      ; A4A7
    JMP SoundReadStreamAlt      ; A4A9
SoundStreamCommand:
; command byte: below $C0 a note (SoundStreamNote), else one of four command groups through the table at $AD41; the noise channel has its own decoding
    LDA SndCurChannel           ; A4AC
    CMP #$03                    ; A4AF
    BEQ B01C_A4D9               ; A4B1
    LDA (SndStreamPtr),Y        ; A4B3
    AND #$F0                    ; A4B5
    CMP #$C0                    ; A4B7
    BCS B01C_A4BE               ; A4B9
    JMP SoundStreamNote         ; A4BB
B01C_A4BE:
    AND #$30                    ; A4BE
    LSR A                       ; A4C0
    LSR A                       ; A4C1
    LSR A                       ; A4C2
    TAX                         ; A4C3
    LDA B01C_AD41,X             ; A4C4
    STA SndPtr                  ; A4C7
    INX                         ; A4C9
    LDA B01C_AD41,X             ; A4CA
    STA SndPtr+1                ; A4CD
    LDX SndCurChannel           ; A4CF
    LDA (SndStreamPtr),Y        ; A4D2
    AND #$0F                    ; A4D4
    JMP (SndPtr)                ; A4D6
B01C_A4D9:
    LDA (SndStreamPtr),Y        ; A4D9
    AND #$F0                    ; A4DB
    CMP #$F0                    ; A4DD
    BNE B01C_A4EF               ; A4DF
    LDA (SndStreamPtr),Y        ; A4E1
    AND #$0F                    ; A4E3
    CMP #$0B                    ; A4E5
    BCS B01C_A4EC               ; A4E7
    JMP SoundSetNoteLength      ; A4E9
B01C_A4EC:
    JMP RunFlowCommand          ; A4EC
B01C_A4EF:
    CMP #$E0                    ; A4EF
    BEQ B01C_A535               ; A4F1
    CMP #$D0                    ; A4F3
    BEQ B01C_A4FA               ; A4F5
    JMP SoundSetNoteLength      ; A4F7
B01C_A4FA:
    LDA (SndStreamPtr),Y        ; A4FA
    AND #$0F                    ; A4FC
    STA SndChanTempo,X          ; A4FE
    LDA SndChanFlags,X          ; A501
    AND #$7F                    ; A504
    STA SndChanFlags,X          ; A506
    INY                         ; A509
    JMP B01C_A4D9               ; A50A
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; A50D
    LSR A                       ; A50F
    LSR A                       ; A510
    LSR A                       ; A511
    LSR A                       ; A512
    CMP #$0F                    ; A513
    BNE B01C_A51D               ; A515
    LDA #$0F                    ; A517
    STA SND_CHN                 ; A519
    RTS                         ; A51C
B01C_A51D:
    CMP #$0C                    ; A51D
    BNE B01C_A522               ; A51F
    RTS                         ; A521
B01C_A522:
    TAX                         ; A522
    LDA SndChanFlags+3          ; A523
    BMI B01C_A560               ; A526
    LDA B01C_AD1B,X             ; A528
    LDX SndCurChannel           ; A52B
; data region $03852E-$038534 (code): bank 01C $A52E-$A534: CMP #$37 / BCS $A567 / JMP $ACFA: straight-line code in PlayDrumNote after LDA $AD1B,X at $A528 and LDX SndCurChannel at $A52B (the path for channel 3 flag bit 7 clear: drum sound from the table $AD1B)
    CMP #$37                    ; A52E
    BCS PlayDmcSample           ; A530
    JMP PlayDrumSound           ; A532
B01C_A535:
    LDA SndChanFlags,X          ; A535
    ORA #$80                    ; A538
    STA SndChanFlags,X          ; A53A
    LDA (SndStreamPtr),Y        ; A53D
    AND #$0F                    ; A53F
    CMP #$04                    ; A541
    BNE B01C_A54E               ; A543
    LDA #$03                    ; A545
    STA SndDrumKitOffset        ; A547
B01C_A54A:
    INY                         ; A54A
    JMP B01C_A4D9               ; A54B
B01C_A54E:
    CMP #$03                    ; A54E
    BNE B01C_A557               ; A550
    LDA #$0F                    ; A552
    STA SndDrumKitOffset        ; A554
B01C_A557:
    BNE B01C_A54A               ; A557
    LDA #$1B                    ; A559
    STA SndDrumKitOffset        ; A55B
    BNE B01C_A54A               ; A55E
B01C_A560:
    TXA                         ; A560
    CLC                         ; A561
    ADC SndDrumKitOffset        ; A562
    BNE B01C_A570               ; A565
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; A567
    SBC #$35                    ; A568
    STA SndCurSound             ; A56A
    LDA SndCurSound             ; A56D
B01C_A570:
    ASL A                       ; A570
    ASL A                       ; A571
    TAX                         ; A572
    LDA #$0F                    ; A573
    STA SND_CHN                 ; A575
    LDA B01C_AF6F,X             ; A578
    STA DMC_FREQ                ; A57B
    LDA B01C_AF70,X             ; A57E
    STA DMC_RAW                 ; A581
    LDA B01C_AF71,X             ; A584
    STA DMC_START               ; A587
    LDA B01C_AF72,X             ; A58A
    STA DMC_LEN                 ; A58D
    LDA #$1F                    ; A590
    STA SND_CHN                 ; A592
    LDX #$03                    ; A595
    RTS                         ; A597
SoundReadStreamAlt:
; stream reader used when bit 0 of the channel mode is set (SoundReadStream); bytes $FB and up go to $AB94
    LDA (SndStreamPtr),Y        ; A598
    CMP #$E6                    ; A59A
    BCS B01C_A5A1               ; A59C
    JMP B01C_A5B6               ; A59E
B01C_A5A1:
    CMP #$F0                    ; A5A1
    BCC B01C_A5B2               ; A5A3
    AND #$0F                    ; A5A5
    CMP #$0B                    ; A5A7
    BCC B01C_A5AE               ; A5A9
    JMP RunFlowCommand          ; A5AB
B01C_A5AE:
    LDA (SndStreamPtr),Y        ; A5AE
    BNE B01C_A5B6               ; A5B0
B01C_A5B2:
    CPX #$05                    ; A5B2
    BEQ B01C_A5B6               ; A5B4
B01C_A5B6:
    AND #$F0                    ; A5B6
    CMP #$00                    ; A5B8
    BNE B01C_A62F               ; A5BA
    LDA (SndStreamPtr),Y        ; A5BC
    AND #$0F                    ; A5BE
    BNE B01C_A5C5               ; A5C0
    JMP B01C_A62F               ; A5C2
B01C_A5C5:
    STA SndChanTempo,X          ; A5C5
    LDA SndChanFlags,X          ; A5C8
    AND #$F9                    ; A5CB
    STA SndChanFlags,X          ; A5CD
    INY                         ; A5D0
    LDA (SndStreamPtr),Y        ; A5D1
    CPX #$02                    ; A5D3
    BEQ B01C_A61D               ; A5D5
    CPX #$05                    ; A5D7
    BNE B01C_A5E3               ; A5D9
    LDA #$30                    ; A5DB
    STA SndChanDuty,X           ; A5DD
    JMP B01C_A627               ; A5E0
B01C_A5E3:
    STA SndChanDuty,X           ; A5E3
    INY                         ; A5E6
    LDA (SndStreamPtr),Y        ; A5E7
    CMP #$88                    ; A5E9
    BEQ B01C_A610               ; A5EB
    LDA SndChanFlags,X          ; A5ED
    ORA #$80                    ; A5F0
    STA SndChanFlags,X          ; A5F2
    LDA (SndStreamPtr),Y        ; A5F5
B01C_A5F7:
    CPX #$04                    ; A5F7
    BNE B01C_A5FE               ; A5F9
    STA SndSweepCh4             ; A5FB
B01C_A5FE:
    JSR SoundChannelReg         ; A5FE
    BCS B01C_A609               ; A601
    STA SQ1_SWEEP,X             ; A603
    JSR SoundDelay              ; A606
B01C_A609:
    LDX SndCurChannel           ; A609
    INY                         ; A60C
B01C_A60D:
    JMP SoundReadStreamAlt      ; A60D
B01C_A610:
    LDA SndChanFlags,X          ; A610
    AND #$7F                    ; A613
    STA SndChanFlags,X          ; A615
    LDA #$7F                    ; A618
    JMP B01C_A5F7               ; A61A
B01C_A61D:
    STA TRI_LINEAR              ; A61D
    JSR SoundDelay              ; A620
    INY                         ; A623
    JMP SoundReadStreamAlt      ; A624
B01C_A627:
    CMP #$00                    ; A627
    BNE B01C_A60D               ; A629
    INY                         ; A62B
    JMP SoundReadStreamAlt      ; A62C
B01C_A62F:
    CPX #$05                    ; A62F
    BNE B01C_A63A               ; A631
    LDA (SndStreamPtr),Y        ; A633
    CMP #$10                    ; A635
    BNE B01C_A63A               ; A637
    INY                         ; A639
B01C_A63A:
    LDA SndChanTempo,X          ; A63A
    STA SndNoteTimer,X          ; A63D
    LDA (SndStreamPtr),Y        ; A640
    CPX #$02                    ; A642
    BEQ B01C_A669               ; A644
    LSR A                       ; A646
    LSR A                       ; A647
    LSR A                       ; A648
    LSR A                       ; A649
    STA SndNoteLevel,X          ; A64A
    CPX #$05                    ; A64D
    BEQ B01C_A65B               ; A64F
    LDA SndChanDuty,X           ; A651
    AND #$10                    ; A654
    BEQ B01C_A685               ; A656
    LDA SndNoteLevel,X          ; A658
B01C_A65B:
    ORA SndChanDuty,X           ; A65B
B01C_A65E:
    JSR SoundChannelReg         ; A65E
    BCS B01C_A669               ; A661
    STA SQ1_VOL,X               ; A663
    JSR SoundDelay              ; A666
B01C_A669:
    LDX SndCurChannel           ; A669
    LDA (SndStreamPtr),Y        ; A66C
    AND #$0F                    ; A66E
    CPX #$05                    ; A670
    BEQ B01C_A67D               ; A672
    STA SndPeriod+1             ; A674
    LDA (SndStreamPtr),Y        ; A676
    BEQ B01C_A67D               ; A678
    INY                         ; A67A
    LDA (SndStreamPtr),Y        ; A67B
B01C_A67D:
    STA SndPeriod               ; A67D
    JSR SoundWritePeriod        ; A67F
    JMP SoundSaveStreamPos      ; A682
B01C_A685:
    LDA SndChanDuty,X           ; A685
    JMP B01C_A65E               ; A688
StartTriangleNote:
; triangle note (reached by JMP from StartNote for channel 2): linear counter from the channel setting times the low nibble + 1 ($90 on overflow) to TRI_LINEAR, then the period as StartNote (same code as StartTriangleNote in other games)
    LDA (SndStreamPtr),Y        ; A68B
    AND #$0F                    ; A68D
    TAX                         ; A68F
    INX                         ; A690
    LDA #$00                    ; A691
    STA SndTriangleTick         ; A693
    LDA SndNoteLevel+2          ; A696
    STA SndPtr                  ; A699
    BEQ B01C_A6B4               ; A69B
    CMP #$80                    ; A69D
    BCS B01C_A6CB               ; A69F
    INC SndPtr                  ; A6A1
    LDA SndPtr                  ; A6A3
B01C_A6A5:
    DEX                         ; A6A5
    BEQ B01C_A6B0               ; A6A6
    CLC                         ; A6A8
    ADC SndPtr                  ; A6A9
    BCS B01C_A6B4               ; A6AB
    JMP B01C_A6A5               ; A6AD
B01C_A6B0:
    CMP #$80                    ; A6B0
    BCC B01C_A6B6               ; A6B2
B01C_A6B4:
    LDA #$90                    ; A6B4
B01C_A6B6:
    STA TRI_LINEAR              ; A6B6
    JSR SoundDelay              ; A6B9
    STA SndTriLinear            ; A6BC
    LDX SndCurChannel           ; A6BF
    LDA SndChanMode,X           ; A6C2
    BPL B01C_A6C8               ; A6C5
    RTS                         ; A6C7
B01C_A6C8:
    JMP B01C_A769               ; A6C8
B01C_A6CB:
    SEC                         ; A6CB
    SBC #$80                    ; A6CC
    JMP B01C_A6B6               ; A6CE
B01C_A6D1:
    LDA #$01                    ; A6D1
    STA SndVolEnvDelay,X        ; A6D3
    LDA SndNoteLevel,X          ; A6D6
    JSR SoundSetVolume          ; A6D9
    LDA SndVolEnvelope,X        ; A6DC
    AND #$0F                    ; A6DF
    STA SndVolEnvStep,X         ; A6E1
    LDA SndChanFlags,X          ; A6E4
    AND #$BB                    ; A6E7
    ORA #$02                    ; A6E9
    STA SndChanFlags,X          ; A6EB
    LDA SndChanMode,X           ; A6EE
    AND #$DF                    ; A6F1
    STA SndChanMode,X           ; A6F3
    JMP B01C_A769               ; A6F6
SelectNoteVolumeFlags:
; at a note start: $0772,X bit 5 = bit 0 of $07B9,X
    LDA SndChanMode,X           ; A6F9
    AND #$DF                    ; A6FC
    STA SndChanMode,X           ; A6FE
    LDA SndAltDuty,X            ; A701
    LSR A                       ; A704
    BCC B01C_A70F               ; A705
    LDA SndChanMode,X           ; A707
    ORA #$20                    ; A70A
    STA SndChanMode,X           ; A70C
B01C_A70F:
    RTS                         ; A70F
B01C_A710:
    AND #$7F                    ; A710
    STA SndScratch              ; A712
    TXA                         ; A714
    SEC                         ; A715
    SBC SndScratch              ; A716
    BCS B01C_A782               ; A718
    SEC                         ; A71A
    SBC #$E8                    ; A71B
    TAX                         ; A71D
    LDA B01C_AD49,X             ; A71E
    STA SndPeriod               ; A721
    INX                         ; A723
    LDA B01C_AD49,X             ; A724
    STA SndPeriod+1             ; A727
    JMP B01C_A78E               ; A729
SoundStreamNote:
; SoundSetNoteLength, then the note's period and volume for the channel
    JSR SoundSetNoteLength      ; A72C
    CPX #$02                    ; A72F
    BNE B01C_A736               ; A731
    JMP StartTriangleNote       ; A733
B01C_A736:
    JSR SelectNoteVolumeFlags   ; A736
    LDA SndVolEnvelope,X        ; A739
    BMI B01C_A6D1               ; A73C
    LDA #$00                    ; A73E
    STA SndVolumeDrop,X         ; A740
    STA SndVolEnvStep,X         ; A743
    STA SndVolEnvLoopStep,X     ; A746
    STA SndVolEnvLoopCount,X    ; A749
    STA SndVolEnvDelay,X        ; A74C
    INC SndVolEnvDelay,X        ; A74F
    STY SndScratch              ; A752
    JSR SoundStepEnvelope       ; A754
    LDY SndScratch              ; A757
    LDA SndChanFlags,X          ; A759
    AND #$B9                    ; A75C
    STA SndChanFlags,X          ; A75E
    LDA SndChanMode,X           ; A761
    AND #$DF                    ; A764
    STA SndChanMode,X           ; A766
B01C_A769:
    LDA (SndStreamPtr),Y        ; A769
    AND #$F0                    ; A76B
    LSR A                       ; A76D
    LSR A                       ; A76E
    LSR A                       ; A76F
    TAX                         ; A770
    TYA                         ; A771
    PHA                         ; A772
    LDY SndCurChannel           ; A773
    LDA SndTranspose,Y          ; A776
    BEQ B01C_A783               ; A779
    BMI B01C_A710               ; A77B
    TXA                         ; A77D
    CLC                         ; A77E
    ADC SndTranspose,Y          ; A77F
B01C_A782:
    TAX                         ; A782
B01C_A783:
    LDA B01C_AD61,X             ; A783
    STA SndPeriod               ; A786
    INX                         ; A788
    LDA B01C_AD61,X             ; A789
    STA SndPeriod+1             ; A78C
B01C_A78E:
    PLA                         ; A78E
    TAY                         ; A78F
    LDX SndCurChannel           ; A790
    LDA SndOctave,X             ; A793
    TAX                         ; A796
B01C_A797:
    CPX #$05                    ; A797
    BEQ B01C_A7A2               ; A799
    LSR SndPeriod+1             ; A79B
    ROR SndPeriod               ; A79D
    INX                         ; A79F
    BNE B01C_A797               ; A7A0
B01C_A7A2:
    LDX SndCurChannel           ; A7A2
    LDA SndPeriod               ; A7A5
    STA SndNotePeriodLo,X       ; A7A7
    LDA SndPeriod+1             ; A7AA
    STA SndNotePeriodHi,X       ; A7AC
    CPX #$02                    ; A7AF
    BEQ B01C_A7CE               ; A7B1
    LDA SndEchoMode,X           ; A7B3
    BMI B01C_A7BB               ; A7B6
    JSR StorePeriodHistory      ; A7B8
B01C_A7BB:
    LDA SndChanMode,X           ; A7BB
    AND #$10                    ; A7BE
    BEQ B01C_A7CE               ; A7C0
    LDA SndPitchEnvDelaySet,X   ; A7C2
    BNE B01C_A7CE               ; A7C5
    TYA                         ; A7C7
    PHA                         ; A7C8
    JSR UpdatePitchEnvelope     ; A7C9
    PLA                         ; A7CC
    TAY                         ; A7CD
B01C_A7CE:
    JSR SoundWritePeriod        ; A7CE
    JMP SoundSaveStreamPos      ; A7D1
SoundWritePeriod:
; period $FC/$FD (pitch offset by SoundApplyPitchOffset, not for channel 5) to the channel's period registers; the high byte only when it differs from $0755; low byte copy in $07A9 for the squares
    CPX #$05                    ; A7D4
    BEQ WriteFullChannelPeriod  ; A7D6
    JSR SoundApplyPitchOffset   ; A7D8
    CPX #$02                    ; A7DB
    BEQ WriteFullChannelPeriod  ; A7DD
    LDA SndChanMode,X           ; A7DF
    AND #$10                    ; A7E2
    BEQ B01C_A7EE               ; A7E4
    LDA SndPitchEnvDelay,X      ; A7E6
    CMP #$FF                    ; A7E9
    BNE B01C_A7EE               ; A7EB
    RTS                         ; A7ED
B01C_A7EE:
    LDA SndPeriod+1             ; A7EE
    CMP SndPeriodHiLast,X       ; A7F0
    BNE B01C_A807               ; A7F3
    LDA SndChanFlags,X          ; A7F5
    AND #$81                    ; A7F8
    CMP #$81                    ; A7FA
    BEQ WriteFullChannelPeriod  ; A7FC
    LDA SndChanDuty,X           ; A7FE
    AND #$10                    ; A801
    BNE B01C_A817               ; A803
WriteFullChannelPeriod:
; entry of SoundWritePeriod that always writes the high byte: $FD to $0755,X and the channel's $4003, then $FC to $4002 (low byte kept in $07A9 for the squares)
    LDA SndPeriod+1             ; A805
B01C_A807:
    STA SndPeriodHiLast,X       ; A807
    ORA #$08                    ; A80A
    JSR SoundChannelReg         ; A80C
    BCS B01C_A817               ; A80F
    STA SQ1_HI,X                ; A811
    JSR SoundDelay              ; A814
B01C_A817:
    LDA SndPeriod               ; A817
    LDX SndCurChannel           ; A819
    CPX #$02                    ; A81C
    BCS B01C_A823               ; A81E
    STA SndPeriodLoLast,X       ; A820
B01C_A823:
    JSR SoundChannelReg         ; A823
    BCS B01C_A82E               ; A826
    STA SQ1_LO,X                ; A828
    JSR SoundDelay              ; A82B
B01C_A82E:
    LDX SndCurChannel           ; A82E
    RTS                         ; A831
StorePeriodHistory:
; $FC/$FD into the channel's 4-entry ring $07C1/$07C9 (index $07BD,X, channel 1 at +4; all entries when $07BB,X bit 6 is set, which it clears); index + 1 mod 4
    STY SndPtr                  ; A832
    LDA SndPeriodHistIndex,X    ; A834
    CPX #$01                    ; A837
    BNE B01C_A83D               ; A839
    ORA #$04                    ; A83B
B01C_A83D:
    TAY                         ; A83D
    LDA SndPeriod+1             ; A83E
    STA SndPeriodHistHi,Y       ; A840
    LDA SndPeriod               ; A843
    STA SndPeriodHistLo,Y       ; A845
    LDA SndEchoMode,X           ; A848
    AND #$40                    ; A84B
    BEQ B01C_A86A               ; A84D
    LDA SndEchoMode,X           ; A84F
    AND #$BF                    ; A852
    STA SndEchoMode,X           ; A854
    LDA #$03                    ; A857
    STA SndScratch              ; A859
B01C_A85B:
    INY                         ; A85B
    LDA SndPeriod+1             ; A85C
    STA SndPeriodHistHi,Y       ; A85E
    LDA SndPeriod               ; A861
    STA SndPeriodHistLo,Y       ; A863
    DEC SndScratch              ; A866
    BNE B01C_A85B               ; A868
B01C_A86A:
    LDY SndPtr                  ; A86A
    INC SndPeriodHistIndex,X    ; A86C
    LDA SndPeriodHistIndex,X    ; A86F
    AND #$03                    ; A872
    STA SndPeriodHistIndex,X    ; A874
    RTS                         ; A877
SoundApplyPitchOffset:
; $0786 nonzero: period $FC/$FD minus $0786, or plus ($0786 & $7F) when bit 7 is set
    LDA SndPeriodOffset,X       ; A878
    STA SndPtr                  ; A87B
    BEQ B01C_A890               ; A87D
    BPL B01C_A891               ; A87F
    AND #$7F                    ; A881
    STA SndPtr                  ; A883
    LDA SndPeriod               ; A885
    CLC                         ; A887
    ADC SndPtr                  ; A888
    STA SndPeriod               ; A88A
    BCC B01C_A890               ; A88C
    INC SndPeriod+1             ; A88E
B01C_A890:
    RTS                         ; A890
B01C_A891:
    LDA SndPeriod               ; A891
    SEC                         ; A893
    SBC SndPtr                  ; A894
    STA SndPeriod               ; A896
    BCS B01C_A89C               ; A898
    DEC SndPeriod+1             ; A89A
B01C_A89C:
    RTS                         ; A89C
B01C_A89D:
    JSR SoundSaveStreamPos      ; A89D
    DEY                         ; A8A0
    JMP PlayDrumNote            ; A8A1
SoundSetNoteLength:
; length $0701 = (command & $0F) * tempo $070D (0 means one unit)
    LDA (SndStreamPtr),Y        ; A8A4
    AND #$0F                    ; A8A6
SoundSetNoteLengthA:
; the same with the multiplier in A
    STA SndPtr                  ; A8A8
    BEQ B01C_A8B9               ; A8AA
    LDA SndChanTempo,X          ; A8AC
B01C_A8AF:
    CLC                         ; A8AF
    ADC SndChanTempo,X          ; A8B0
    DEC SndPtr                  ; A8B3
    BNE B01C_A8AF               ; A8B5
    BEQ B01C_A8BC               ; A8B7
B01C_A8B9:
    LDA SndChanTempo,X          ; A8B9
B01C_A8BC:
    STA SndNoteTimer,X          ; A8BC
    CPX #$02                    ; A8BF
    BCS B01C_A8DE               ; A8C1
    LDA SndChanMode,X           ; A8C3
    AND #$10                    ; A8C6
    BEQ B01C_A8DE               ; A8C8
    LDA SndPitchEnvDelaySet,X   ; A8CA
    STA SndPitchEnvDelay,X      ; A8CD
    INC SndPitchEnvDelay,X      ; A8D0
    LDA #$00                    ; A8D3
    STA SndPitchEnvStep,X       ; A8D5
    STA SndPitchEnvLoopCount,X  ; A8D8
    STA SndPitchEnvLoopStep,X   ; A8DB
B01C_A8DE:
    CPX #$02                    ; A8DE
    BEQ B01C_A8F4               ; A8E0
    CPX #$03                    ; A8E2
    BEQ B01C_A89D               ; A8E4
    LDA SndReleaseFraction,X    ; A8E6
    JSR SoundScaleLength        ; A8E9
    STA SndReleaseTime,X        ; A8EC
    LDA #$01                    ; A8EF
    STA SndFadeTimer,X          ; A8F1
B01C_A8F4:
    RTS                         ; A8F4
SoundScaleLength:
; A & $0F times the note length $0701, divided by 16
    AND #$0F                    ; A8F5
    STA SndPtr                  ; A8F7
    LDA #$00                    ; A8F9
    STA SndScratch              ; A8FB
    STA SndScratch+1            ; A8FD
B01C_A8FF:
    DEC SndPtr                  ; A8FF
    BMI B01C_A911               ; A901
    CLC                         ; A903
    LDA SndNoteTimer,X          ; A904
    ADC SndScratch              ; A907
    STA SndScratch              ; A909
    BCC B01C_A8FF               ; A90B
    INC SndScratch+1            ; A90D
    BNE B01C_A8FF               ; A90F
B01C_A911:
    ASL A                       ; A911
    ROL SndScratch+1            ; A912
    ASL A                       ; A914
    ROL SndScratch+1            ; A915
    ASL A                       ; A917
    ROL SndScratch+1            ; A918
    ASL A                       ; A91A
    ROL SndScratch+1            ; A91B
    LDA SndScratch+1            ; A91D
    RTS                         ; A91F
SoundChannelReg:
; X = APU register offset of channel X (table at $AD27); carry set for music square 1 while the effect channel $070B is playing
    PHA                         ; A920
    CPX #$00                    ; A921
    BEQ B01C_A92C               ; A923
B01C_A925:
    CLC                         ; A925
B01C_A926:
    LDA B01C_AD27,X             ; A926
    TAX                         ; A929
    PLA                         ; A92A
    RTS                         ; A92B
B01C_A92C:
    LDA SndChanSound+4          ; A92C
    BEQ B01C_A925               ; A92F
    SEC                         ; A931
    BNE B01C_A926               ; A932
B01C_A934:
    JSR SoundSetNoteLengthA     ; A934
    LDA #$00                    ; A937
    CPX #$02                    ; A939
    BNE B01C_A943               ; A93B
    JSR SoundSilenceTriangle    ; A93D
    JMP B01C_A950               ; A940
B01C_A943:
    LDA #$30                    ; A943
    JSR SoundChannelReg         ; A945
    BCS B01C_A950               ; A948
    STA SQ1_VOL,X               ; A94A
    JSR SoundDelay              ; A94D
B01C_A950:
    LDX SndCurChannel           ; A950
    LDA SndChanFlags,X          ; A953
    ORA #$40                    ; A956
    STA SndChanFlags,X          ; A958
    JMP SoundSaveStreamPos      ; A95B
B01C_A95E:
    STA SndChanTempo,X          ; A95E
    INY                         ; A961
    LDA (SndStreamPtr),Y        ; A962
    CPX #$02                    ; A964
    BEQ B01C_A9BD               ; A966
    AND #$F0                    ; A968
    STA SndChanDuty,X           ; A96A
    LDA (SndStreamPtr),Y        ; A96D
    AND #$0F                    ; A96F
    STA SndNoteLevel,X          ; A971
    INY                         ; A974
    LDA (SndStreamPtr),Y        ; A975
    AND #$40                    ; A977
    BNE B01C_A980               ; A979
    LDA (SndStreamPtr),Y        ; A97B
    JMP B01C_A98C               ; A97D
B01C_A980:
    LDA SndChanMode,X           ; A980
    ORA #$80                    ; A983
    STA SndChanMode,X           ; A985
    LDA (SndStreamPtr),Y        ; A988
    AND #$BF                    ; A98A
B01C_A98C:
    STA SndVolEnvelope,X        ; A98C
    BPL B01C_A995               ; A98F
    LDA #$00                    ; A991
    BEQ B01C_A998               ; A993
B01C_A995:
    LDA SndNoteLevel,X          ; A995
B01C_A998:
    STA SndVolumeLimit,X        ; A998
    INY                         ; A99B
B01C_A99C:
    LDA (SndStreamPtr),Y        ; A99C
    AND #$0F                    ; A99E
    STA SndReleaseFraction,X    ; A9A0
    LDA (SndStreamPtr),Y        ; A9A3
    LSR A                       ; A9A5
    LSR A                       ; A9A6
    LSR A                       ; A9A7
    LSR A                       ; A9A8
    STA SndFadeRate,X           ; A9A9
    LDA SndFadeRate,X           ; A9AC
    BNE B01C_A9B6               ; A9AF
    LDA #$01                    ; A9B1
    STA SndFadeRate,X           ; A9B3
B01C_A9B6:
    STA SndFadeTimer,X          ; A9B6
    INY                         ; A9B9
    JMP SoundStreamCommand      ; A9BA
B01C_A9BD:
    STA SndNoteLevel+2          ; A9BD
    INY                         ; A9C0
    JMP SoundStreamCommand      ; A9C1
B01C_A9C4:
    STA SndPtr                  ; A9C4
    LDA SndChanMode,X           ; A9C6
    AND #$7F                    ; A9C9
    STA SndChanMode,X           ; A9CB
    LDA SndPtr                  ; A9CE
    CMP #$06                    ; A9D0
    BCS B01C_A9DB               ; A9D2
    STA SndOctave,X             ; A9D4
    INY                         ; A9D7
    JMP SoundStreamCommand      ; A9D8
B01C_A9DB:
    AND #$0F                    ; A9DB
    SEC                         ; A9DD
    SBC #$06                    ; A9DE
    ASL A                       ; A9E0
    TAX                         ; A9E1
    LDA B01C_A9F3,X             ; A9E2
    STA SndPtr                  ; A9E5
    INX                         ; A9E7
    LDA B01C_A9F3,X             ; A9E8
    STA SndPtr+1                ; A9EB
    LDX SndCurChannel           ; A9ED
    JMP (SndPtr)                ; A9F0
B01C_A9F3:
; data region $0389F3-$0389F8 (table): bank 01C $A9F3-$A9F8: entries 0-2 ($AA07, $AA1E, $AA30) of the stream-command jump table $A9F3 (10 entries for command low nibbles 6-$F), read by LDA $A9F3,X at $A9E2/$A9E8 with X = (nibble - 6) * 2, then JMP ($00F2) at $A9F0
    .addr B01C_AA07             ; A9F3
    .addr B01C_AA1E             ; A9F5
    .addr B01C_AA30             ; A9F7
    .addr B01C_AA34             ; A9F9
    .addr B01C_AA66             ; A9FB
; data region $0389FD-$0389FF (table): bank 01C $A9FD-$A9FF: entry 5 ($AA79, command low nibble $B) and the low byte of entry 6 ($AAC9, nibble $C) of the stream-command jump table $A9F3 (10 entries for nibbles 6-$F, see $0389F3), read by LDA $A9F3,X at $A9E2/$A9E8 with X = (nibble - 6) * 2 and + 1, then JMP ($00F2) at $A9F0; no recording plays a stream with these two commands (the handlers $AA79 and $AAC9 never run); the CPU-read flag on $A9FF is the discarded read of the taken branch at $A90B (page crossing)
    .addr B01C_AA79             ; A9FD
    .byte $C9
; data region $038A00-$038A06 (table): bank 01C $AA00-$AA06: high byte of entry 6 and entries 7-9 ($AAF9, $AB06, $AAF9) of the stream-command jump table $A9F3, read by LDA $A9F3,X at $A9E2/$A9E8
    .byte $AA,$F9,$AA,$06,$AB,$F9,$AA
B01C_AA07:
; data region $038A07-$038A33 (code): bank 01C $AA07-$AA33: handlers $AA07 (INY / LDA ($F0),Y / STA $070D,X / ... / INY / JMP $A4AC), $AA1E (INY / LDA ($F0),Y / STA SndVolEnvelope,X / ... / JMP $A4AC) and $AA30 (INY / JMP $A99C): entries 0-2 of the stream-command jump table $A9F3 (JMP ($00F2) at $A9F0)
    INY                         ; AA07
    LDA (SndStreamPtr),Y        ; AA08
    STA SndChanTempo,X          ; AA0A
    LDA SndChanMode,X           ; AA0D
    BPL B01C_AA1A               ; AA10
    LDA SndChanTempo,X          ; AA12
    AND #$0F                    ; AA15
    STA SndChanTempo,X          ; AA17
B01C_AA1A:
    INY                         ; AA1A
    JMP SoundStreamCommand      ; AA1B
B01C_AA1E:
    INY                         ; AA1E
    LDA (SndStreamPtr),Y        ; AA1F
    STA SndVolEnvelope,X        ; AA21
    LDA SndChanMode,X           ; AA24
    AND #$7F                    ; AA27
    STA SndChanMode,X           ; AA29
    INY                         ; AA2C
    JMP SoundStreamCommand      ; AA2D
B01C_AA30:
    INY                         ; AA30
    JMP B01C_A99C               ; AA31
B01C_AA34:
    INY                         ; AA34
    LDA (SndStreamPtr),Y        ; AA35
    BEQ B01C_AA4E               ; AA37
    AND #$0F                    ; AA39
    BEQ B01C_AA5E               ; AA3B
    LDA (SndStreamPtr),Y        ; AA3D
    STA SndAltDuty,X            ; AA3F
    LDA SndChanMode,X           ; AA42
    ORA #$20                    ; AA45
    STA SndChanMode,X           ; AA47
B01C_AA4A:
    INY                         ; AA4A
    JMP SoundStreamCommand      ; AA4B
B01C_AA4E:
    LDA SndChanMode,X           ; AA4E
    AND #$DF                    ; AA51
    STA SndChanMode,X           ; AA53
    LDA #$00                    ; AA56
    STA SndAltDuty,X            ; AA58
    JMP B01C_AA4A               ; AA5B
B01C_AA5E:
    LDA (SndStreamPtr),Y        ; AA5E
    STA SndChanDuty,X           ; AA60
    JMP B01C_AA4A               ; AA63
B01C_AA66:
    INY                         ; AA66
    LDA (SndStreamPtr),Y        ; AA67
    BMI B01C_AA73               ; AA69
    ASL A                       ; AA6B
B01C_AA6C:
    STA SndTranspose,X          ; AA6C
    INY                         ; AA6F
    JMP SoundStreamCommand      ; AA70
B01C_AA73:
    ASL A                       ; AA73
    ORA #$80                    ; AA74
    JMP B01C_AA6C               ; AA76
B01C_AA79:
; data region $038A79-$038B14 (code): bank 01C $AA79-$AB14: handlers $AA79 (pitch envelope: SBC #$50 / STA SndPitchEnvelope,X ...), $AAC9, $AAF9 and $AB06 (STA $076A / STA $0770), each ending INY / JMP $A4AC: entries 5-9 of the stream-command jump table $A9F3 (JMP ($00F2) at $A9F0)
    INY                         ; AA79
    LDA (SndStreamPtr),Y        ; AA7A
    BEQ B01C_AABD               ; AA7C
    SEC                         ; AA7E
    SBC #$50                    ; AA7F
    STA SndPitchEnvelope,X      ; AA81
    LDA SndChanMode,X           ; AA84
    ORA #$10                    ; AA87
    STA SndChanMode,X           ; AA89
    INY                         ; AA8C
    LDA (SndStreamPtr),Y        ; AA8D
    AND #$F0                    ; AA8F
    LSR A                       ; AA91
    LSR A                       ; AA92
    LSR A                       ; AA93
    LSR A                       ; AA94
    CMP #$00                    ; AA95
    BEQ B01C_AAAF               ; AA97
    STA SndPtr                  ; AA99
    DEC SndPtr                  ; AA9B
    BEQ B01C_AAAC               ; AA9D
    LDA SndChanTempo,X          ; AA9F
    CLC                         ; AAA2
B01C_AAA3:
    ADC SndChanTempo,X          ; AAA3
    DEC SndPtr                  ; AAA6
    BNE B01C_AAA3               ; AAA8
    BEQ B01C_AAAF               ; AAAA
B01C_AAAC:
    LDA SndChanTempo,X          ; AAAC
B01C_AAAF:
    STA SndPitchEnvDelaySet,X   ; AAAF
    LDA (SndStreamPtr),Y        ; AAB2
    AND #$0F                    ; AAB4
    STA SndPitchEnvScale,X      ; AAB6
    INY                         ; AAB9
    JMP SoundStreamCommand      ; AABA
B01C_AABD:
    LDA SndChanMode,X           ; AABD
    AND #$EF                    ; AAC0
    STA SndChanMode,X           ; AAC2
    INY                         ; AAC5
    JMP SoundStreamCommand      ; AAC6
    INY                         ; AAC9
    LDA SndChanMode,X           ; AACA
    BPL B01C_AAD7               ; AACD
    LDA (SndStreamPtr),Y        ; AACF
    AND #$0F                    ; AAD1
    BEQ B01C_AAF2               ; AAD3
    BNE B01C_AADB               ; AAD5
B01C_AAD7:
    LDA (SndStreamPtr),Y        ; AAD7
    BEQ B01C_AAF2               ; AAD9
B01C_AADB:
    CMP #$04                    ; AADB
    BCC B01C_AAE4               ; AADD
    SEC                         ; AADF
    SBC #$03                    ; AAE0
    ORA #$10                    ; AAE2
B01C_AAE4:
    ORA #$40                    ; AAE4
    STA SndEchoMode,X           ; AAE6
    LDA #$00                    ; AAE9
    STA SndPeriodHistIndex,X    ; AAEB
B01C_AAEE:
    INY                         ; AAEE
    JMP SoundStreamCommand      ; AAEF
B01C_AAF2:
    LDA #$80                    ; AAF2
    STA SndEchoMode,X           ; AAF4
    BNE B01C_AAEE               ; AAF7
    INY                         ; AAF9
    LDA (SndStreamPtr),Y        ; AAFA
    STA SndPeriodOffset,X       ; AAFC
    LDA SndChanFlags,X          ; AAFF
    INY                         ; AB02
    JMP SoundStreamCommand      ; AB03
    INY                         ; AB06
    LDA (SndStreamPtr),Y        ; AB07
    STA SndFrameDivider         ; AB09
    LDA #$00                    ; AB0C
    STA SndFrameDivCount        ; AB0E
    INY                         ; AB11
    JMP SoundStreamCommand      ; AB12
B01C_AB15:
    LDA SndLoopStartLo,X        ; AB15
    STA SndStreamLo,X           ; AB18
    LDA SndLoopStartHi,X        ; AB1B
    STA SndStreamHi,X           ; AB1E
    JMP B01C_AB57               ; AB21
B01C_AB24:
    INY                         ; AB24
    LDA (SndStreamPtr),Y        ; AB25
    CMP #$FF                    ; AB27
    BNE B01C_AB4D               ; AB29
    INY                         ; AB2B
    LDA (SndStreamPtr),Y        ; AB2C
    STA SndStreamLo,X           ; AB2E
    STA SndPtr                  ; AB31
    INY                         ; AB33
    LDA (SndStreamPtr),Y        ; AB34
    STA SndStreamHi,X           ; AB36
    STA SndStreamPtr+1          ; AB39
    LDA SndPtr                  ; AB3B
    STA SndStreamPtr            ; AB3D
    LDY #$00                    ; AB3F
B01C_AB41:
    LDA SndChanFlags,X          ; AB41
    LSR A                       ; AB44
    BCS B01C_AB4A               ; AB45
    JMP SoundStreamCommand      ; AB47
B01C_AB4A:
    JMP SoundReadStreamAlt      ; AB4A
B01C_AB4D:
    INC SndLoopCount,X          ; AB4D
    CMP SndLoopCount,X          ; AB50
    BEQ B01C_AB65               ; AB53
    BCS B01C_AB15               ; AB55
B01C_AB57:
    LDY #$00                    ; AB57
    LDA SndStreamLo,X           ; AB59
    STA SndStreamPtr            ; AB5C
    LDA SndStreamHi,X           ; AB5E
    STA SndStreamPtr+1          ; AB61
    BNE B01C_AB41               ; AB63
B01C_AB65:
    LDA #$00                    ; AB65
    STA SndLoopCount,X          ; AB67
    LDA SndChanFlags,X          ; AB6A
    AND #$F7                    ; AB6D
    STA SndChanFlags,X          ; AB6F
    INY                         ; AB72
    TYA                         ; AB73
    CLC                         ; AB74
    ADC SndStreamPtr            ; AB75
    STA SndStreamPtr            ; AB77
    LDA #$00                    ; AB79
    TAY                         ; AB7B
    ADC SndStreamPtr+1          ; AB7C
    STA SndStreamPtr+1          ; AB7E
    LDA SndChanFlags,X          ; AB80
    LSR A                       ; AB83
    BCS B01C_AB89               ; AB84
    JMP SoundStreamCommand      ; AB86
B01C_AB89:
    LDA SndChanFlags,X          ; AB89
    AND #$FB                    ; AB8C
    STA SndChanFlags,X          ; AB8E
    JMP SoundReadStreamAlt      ; AB91
RunFlowCommand:
; flow command (JMP target): low nibble $B set loop point, $C clear call flag, $D call/return, $E repeat or jump, $F end (EndChannelSound)
    CMP #$0E                    ; AB94
    BEQ B01C_AB24               ; AB96
    BCC B01C_AB9D               ; AB98
    JMP EndChannelSound         ; AB9A
B01C_AB9D:
    CMP #$0D                    ; AB9D
    BEQ B01C_ABDA               ; AB9F
    CMP #$0C                    ; ABA1
    BEQ B01C_ABCE               ; ABA3
    CMP #$0B                    ; ABA5
    BEQ B01C_ABB4               ; ABA7
    LDA (SndStreamPtr),Y        ; ABA9
    AND #$0F                    ; ABAB
    STA SndVolumeLimit,X        ; ABAD
    INY                         ; ABB0
    JMP SoundStreamCommand      ; ABB1
B01C_ABB4:
    INY                         ; ABB4
    TYA                         ; ABB5
    CLC                         ; ABB6
    ADC SndStreamPtr            ; ABB7
    STA SndLoopStartLo,X        ; ABB9
    LDA #$00                    ; ABBC
    ADC SndStreamPtr+1          ; ABBE
    STA SndLoopStartHi,X        ; ABC0
    LDA SndChanFlags,X          ; ABC3
    ORA #$08                    ; ABC6
    STA SndChanFlags,X          ; ABC8
    JMP SoundReadStream         ; ABCB
B01C_ABCE:
    INY                         ; ABCE
    LDA SndChanFlags,X          ; ABCF
    AND #$DF                    ; ABD2
    STA SndChanFlags,X          ; ABD4
    JMP SoundReadStream         ; ABD7
B01C_ABDA:
    LDA SndChanFlags,X          ; ABDA
    AND #$20                    ; ABDD
    BEQ B01C_ABE4               ; ABDF
    JMP B01C_AC02               ; ABE1
B01C_ABE4:
    JSR SoundJumpStream         ; ABE4
    INY                         ; ABE7
    TYA                         ; ABE8
    CLC                         ; ABE9
    ADC SndStreamPtr            ; ABEA
    STA SndReturnLo,X           ; ABEC
    LDA #$00                    ; ABEF
    TAY                         ; ABF1
    ADC SndStreamPtr+1          ; ABF2
    STA SndReturnHi,X           ; ABF4
    LDA SndChanFlags,X          ; ABF7
    ORA #$20                    ; ABFA
    STA SndChanFlags,X          ; ABFC
    JMP B01C_AB57               ; ABFF
B01C_AC02:
    LDA SndReturnLo,X           ; AC02
    STA SndStreamPtr            ; AC05
    LDA SndReturnHi,X           ; AC07
    STA SndStreamPtr+1          ; AC0A
    LDA SndChanFlags,X          ; AC0C
    AND #$DF                    ; AC0F
    STA SndChanFlags,X          ; AC11
    LDY #$00                    ; AC14
    JMP SoundReadStream         ; AC16
EndChannelSound:
; clears the channel sound number and jumps through the per-channel stop table (JMP target of RunFlowCommand)
    LDA SndChanSound,X          ; AC19
    STA SndScratch              ; AC1C
    LDA #$00                    ; AC1E
    STA SndChanSound,X          ; AC20
    TXA                         ; AC23
    ASL A                       ; AC24
    TAX                         ; AC25
    LDA B01C_AD35,X             ; AC26
    STA SndPtr                  ; AC29
    INX                         ; AC2B
    LDA B01C_AD35,X             ; AC2C
    STA SndPtr+1                ; AC2F
    LDX SndCurChannel           ; AC31
    JMP (SndPtr)                ; AC34
B01C_AC37:
    LDA #$30                    ; AC37
    JSR SoundChannelReg         ; AC39
    BCS B01C_AC44               ; AC3C
    STA SQ1_VOL,X               ; AC3E
    JSR SoundDelay              ; AC41
B01C_AC44:
    LDX SndCurChannel           ; AC44
    RTS                         ; AC47
SoundSilenceTriangle:
; $4015 = $0B, triangle linear counter 0, $4015 = $0F
    LDA #$0B                    ; AC48
    STA SND_CHN                 ; AC4A
    LDA #$00                    ; AC4D
    STA TRI_LINEAR              ; AC4F
    LDA #$0F                    ; AC52
    STA SND_CHN                 ; AC54
    RTS                         ; AC57
B01C_AC58:
    LDX SndCurRegOffset         ; AC58
    LDA #$30                    ; AC5B
    STA SQ1_VOL,X               ; AC5D
    JSR SoundDelay              ; AC60
    LDA #$7F                    ; AC63
    STA SQ1_SWEEP,X             ; AC65
    JSR SoundDelay              ; AC68
    LDA SndChanFlags+4          ; AC6B
    AND #$F9                    ; AC6E
    STA SndChanFlags+4          ; AC70
    STX SndStoppedReg           ; AC73
    LDA SndChanSound,X          ; AC76
    BEQ B01C_AC81               ; AC79
    LDY SndCurRegOffset         ; AC7B
    JSR SoundRestartSquare      ; AC7E
B01C_AC81:
    LDX SndCurChannel           ; AC81
    RTS                         ; AC84
B01C_AC85:
; data region $038C85-$038C85 (code): bank 01C $AC85: opcode of LDA #$30 (then STA NOISE_VOL / JSR SoundDelay / RTS in the code region at $038C86), the channel 3 entry (word $AC85 at $AD3B) of the per-channel end-of-sound jump table $AD35, read by LDA $AD35,Y at $AC26/$AC2C; its CPU-read flag alone is the discarded read after the RTS at $AC84
    LDA #$30                    ; AC85
    STA NOISE_VOL               ; AC87
    JSR SoundDelay              ; AC8A
    RTS                         ; AC8D
SoundSaveStreamPos:
; channel stream pointer $0725/$072B = ($F0) + Y + 1
    INY                         ; AC8E
    TYA                         ; AC8F
    CLC                         ; AC90
    ADC SndStreamPtr            ; AC91
    STA SndStreamLo,X           ; AC93
    LDA #$00                    ; AC96
    ADC SndStreamPtr+1          ; AC98
    STA SndStreamHi,X           ; AC9A
    RTS                         ; AC9D
SoundJumpStream:
; channel stream pointer $0725/$072B = word at ($F0)+Y+1
    INY                         ; AC9E
    LDA (SndStreamPtr),Y        ; AC9F
    STA SndStreamLo,X           ; ACA1
    INY                         ; ACA4
    LDA (SndStreamPtr),Y        ; ACA5
    STA SndStreamHi,X           ; ACA7
    RTS                         ; ACAA
SoundDelay:
; ten NOPs and RTS: a pause between APU register writes
    NOP                         ; ACAB
    NOP                         ; ACAC
    NOP                         ; ACAD
    NOP                         ; ACAE
    NOP                         ; ACAF
    NOP                         ; ACB0
    NOP                         ; ACB1
    NOP                         ; ACB2
    NOP                         ; ACB3
    NOP                         ; ACB4
    RTS                         ; ACB5
UpdateSound:
; sound driver entry, called by every NMI: CheckPowerOff; request $07CD: $FF none, $FE stop all, else SoundStartRequest; then SoundUpdateChannels
    JSR CheckPowerOff           ; ACB6
    LDA SndRequest              ; ACB9
    CMP #$FF                    ; ACBC
    BEQ B01C_ACCC               ; ACBE
    CMP #$FE                    ; ACC0
    BEQ B01C_ACD0               ; ACC2
    JSR SoundStartRequest       ; ACC4
    LDA #$FF                    ; ACC7
    STA SndRequest              ; ACC9
B01C_ACCC:
    JSR SoundUpdateChannels     ; ACCC
    RTS                         ; ACCF
B01C_ACD0:
    LDA #$00                    ; ACD0
    STA SndChanSound            ; ACD2
    STA SndChanSound+1          ; ACD5
    STA SndChanSound+2          ; ACD8
    STA SndChanSound+3          ; ACDB
    STA SndChanSound+4          ; ACDE
    STA SndChanSound+5          ; ACE1
    JSR SoundSilenceApu         ; ACE4
    JSR SoundUpdateChannels     ; ACE7
    LDA #$FF                    ; ACEA
    STA SndRequest              ; ACEC
    RTS                         ; ACEF
SoundStartRequest:
; SoundPlay with the sound number from the table at $AFFC indexed by the request $07CD
    LDY SndRequest              ; ACF0
    LDA B01C_AFFC,Y             ; ACF3
    JSR SoundPlay               ; ACF6
    RTS                         ; ACF9
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then SoundPlay with the number; Y = result, A = 7; no song of this game has such a note
; data region $038CFA-$038CFA (code): bank 01C $ACFA: opcode of STA $07CB, the first instruction of the routine $ACFA whose remaining bytes are the code region at $038CFB, the target of JMP $ACFA at $A532 in PlayDrumNote; its CPU-read flag alone is the discarded read after the RTS at $ACF9
    STA SndPeriodHistHi+2       ; ACFA
    LDA #$3D                    ; ACFD
    JSR SelectSoundStubY        ; ACFF
    LDA SndPeriodHistHi+2       ; AD02
    JSR SoundPlay               ; AD05
    TAY                         ; AD08
    LDA #$07                    ; AD09
    RTS                         ; AD0B
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; SoundUpdateChannel reloads A right after the call
    LDY #$31                    ; AD0C
    CMP #$32                    ; AD0E
    BEQ B01C_AD18               ; AD10
    CMP #$36                    ; AD12
    BEQ B01C_AD18               ; AD14
    LDY #$3D                    ; AD16
B01C_AD18:
    LDA #$07                    ; AD18
    RTS                         ; AD1A
B01C_AD1B:
; data region $038D1B-$038D1B (table): bank 01C $AD1B: entry 0 ($01) of the 12-byte drum sound table $AD1B, read by LDA $AD1B,X at $A528 in PlayDrumNote with X = high nibble of the noise-stream byte; entries 1-11 are the table line at $038D1C; no recording runs that instruction
    .byte $01
; data region $038D1C-$038D26 (table): bank 01C $AD1C-$AD26: entries 1-11 of the drum sound table $AD1B ($02-$05, $3A, $3A, $37-$3B), read by LDA $AD1B,X at $A528 in PlayDrumNote with X = high nibble of the noise-stream byte
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B01C_AD27:
    .byte $00,$04,$08,$0C,$00,$0C
B01C_AD2D:
    .addr SoundStepEnvelope     ; AD2D
    .addr B01C_A2F5             ; AD2F
    .addr B01C_A309             ; AD31
    .addr B01C_A35A             ; AD33
B01C_AD35:
    .addr B01C_AC37             ; AD35
    .addr B01C_AC37             ; AD37
    .addr SoundSilenceTriangle  ; AD39
    .addr B01C_AC85             ; AD3B
    .addr B01C_AC58             ; AD3D
    .addr B01C_AC37             ; AD3F
B01C_AD41:
    .addr B01C_A934             ; AD41
    .addr B01C_A95E             ; AD43
    .addr B01C_A9C4             ; AD45
    .addr RunFlowCommand        ; AD47
B01C_AD49:
; data region $038D49-$038D60 (table): bank 01C $AD49-$AD60: period table $AD49 (12 words, the lowest octave), read by LDA $AD49,X at $A71E/$A724
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B01C_AD61:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
; data region $038D81-$038D90 (table): bank 01C $AD81-$AD90: last 16 bytes (8 period words) of the period table $AD61 ($AD61-$AD90), read by LDA $AD61,X at $A783/$A789
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B01C_AD91:
; data region $038D91-$038DA4 (sound): bank 01C $AD91-$ADA4: headers of the drum sounds $01-$05 (count $00, channel 5, stream $AFDF/$AFDF/$AFE5/$AFF2/$AFF2), entries 1-5 of the sound pointer table $B02C read by SoundPlay $A062-$A085; SoundPlay gets these numbers only from PlayDrumNote via $ACFA (table $AD1B entries 0-4), and no music stream plays its drums that way (running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) never executes $A52E)
    .byte $00,$05
    .addr B01C_AFDF             ; AD93
B01C_AD95:
    .byte $00,$05
    .addr B01C_AFDF             ; AD97
B01C_AD99:
    .byte $00,$05
    .addr B01C_AFE5             ; AD9B
B01C_AD9D:
    .byte $00,$05
    .addr B01C_AFF2             ; AD9F
B01C_ADA1:
    .byte $00,$05
    .addr B01C_AFF2             ; ADA3
B01C_ADA5:
; data region $038DA5-$038DA8 (table): bank 01C $ADA5-$ADA8: entries 0-1 ($AE07, $AE0D) of the envelope pointer table $ADA5 (49 entries), read by SoundStepEnvelope $A24E/$A254 and the pitch-envelope code $A3E2/$A3E8 at $ADA5 + 2 * envelope number
    .addr B01C_AE07             ; ADA5
    .addr B01C_AE0D             ; ADA7
    .addr B01C_AE13             ; ADA9
    .addr B01C_AE19             ; ADAB
    .addr B01C_AE1F             ; ADAD
    .addr B01C_AE26             ; ADAF
    .addr B01C_AE2C             ; ADB1
    .addr B01C_AE32             ; ADB3
    .addr B01C_AE38             ; ADB5
    .addr B01C_AE3F             ; ADB7
    .addr B01C_AE43             ; ADB9
    .addr B01C_AE49             ; ADBB
    .addr B01C_AE4F             ; ADBD
    .addr B01C_AE59             ; ADBF
    .addr B01C_AE5F             ; ADC1
    .addr B01C_AE65             ; ADC3
    .addr B01C_AE6A             ; ADC5
    .addr B01C_AE71             ; ADC7
    .addr B01C_AE78             ; ADC9
    .addr B01C_AE7E             ; ADCB
    .addr B01C_AE83             ; ADCD
    .addr B01C_AE89             ; ADCF
    .addr B01C_AE90             ; ADD1
    .addr B01C_AE96             ; ADD3
; data region $038DD5-$038E06 (table): bank 01C $ADD5-$AE06: entries 24-48 ($AE9D-$AF60) of the envelope pointer table $ADA5, read by SoundStepEnvelope $A24E/$A254 and the pitch-envelope code $A3E2/$A3E8 at $ADA5 + 2 * envelope number
    .addr B01C_AE9D             ; ADD5
    .addr B01C_AEA3             ; ADD7
    .addr B01C_AEAC             ; ADD9
    .addr B01C_AEB1             ; ADDB
    .addr B01C_AEB8             ; ADDD
    .addr B01C_AEBE             ; ADDF
    .addr B01C_AEC5             ; ADE1
    .addr B01C_AECB             ; ADE3
    .addr B01C_AED1             ; ADE5
    .addr B01C_AEDA             ; ADE7
    .addr B01C_AEE2             ; ADE9
    .addr B01C_AEE8             ; ADEB
    .addr B01C_AEED             ; ADED
    .addr B01C_AEF3             ; ADEF
    .addr B01C_AEFA             ; ADF1
    .addr B01C_AF01             ; ADF3
    .addr B01C_AF07             ; ADF5
    .addr B01C_AF0E             ; ADF7
    .addr B01C_AF1D             ; ADF9
    .addr B01C_AF2C             ; ADFB
    .addr B01C_AF3B             ; ADFD
    .addr B01C_AF4A             ; ADFF
    .addr B01C_AF4F             ; AE01
    .addr B01C_AF50             ; AE03
    .addr B01C_AF60             ; AE05
B01C_AE07:
; data region $038E07-$038E0C (unused): bank 01C $AE07-$AE0C: all of envelope 0 ($AE07-$AE0C, pointer entry 0 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $14,$25,$34,$30,$11,$FF
B01C_AE0D:
; data region $038E0D-$038E12 (unused): bank 01C $AE0D-$AE12: all of envelope 1 ($AE0D-$AE12, pointer entry 1 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $16,$25,$34,$30,$11,$FF
B01C_AE13:
    .byte $15,$16,$15,$14,$13,$FF
B01C_AE19:
; data region $038E19-$038E1E (unused): bank 01C $AE19-$AE1E: all of envelope 3 ($AE19-$AE1E, pointer entry 3 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $14,$25,$34,$43,$52,$FF
B01C_AE1F:
; data region $038E1F-$038E25 (unused): bank 01C $AE1F-$AE25: all of envelope 4 ($AE1F-$AE25, pointer entry 4 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $18,$17,$16,$15,$14,$13,$FF
B01C_AE26:
; data region $038E26-$038E2B (unused): bank 01C $AE26-$AE2B: all of envelope 5 ($AE26-$AE2B, pointer entry 5 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $14,$25,$36,$35,$34,$FF
B01C_AE2C:
; data region $038E2C-$038E31 (unused): bank 01C $AE2C-$AE31: all of envelope 6 ($AE2C-$AE31, pointer entry 6 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $17,$28,$37,$30,$12,$FF
B01C_AE32:
; data region $038E32-$038E37 (unused): bank 01C $AE32-$AE37: all of envelope 7 ($AE32-$AE37, pointer entry 7 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $17,$16,$15,$14,$13,$FF
B01C_AE38:
; data region $038E38-$038E3E (unused): bank 01C $AE38-$AE3E: all of envelope 8 ($AE38-$AE3E, pointer entry 8 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $14,$15,$16,$15,$14,$13,$FF
B01C_AE3F:
; data region $038E3F-$038E42 (unused): bank 01C $AE3F-$AE42: all of envelope 9 ($AE3F-$AE42, pointer entry 9 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $16,$25,$34,$FF
B01C_AE43:
; data region $038E43-$038E48 (unused): bank 01C $AE43-$AE48: all of envelope 10 ($AE43-$AE48, pointer entry 10 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $16,$15,$34,$43,$52,$FF
B01C_AE49:
; data region $038E49-$038E4E (unused): bank 01C $AE49-$AE4E: all of envelope 11 ($AE49-$AE4E, pointer entry 11 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $14,$14,$34,$43,$52,$FF
B01C_AE4F:
; data region $038E4F-$038E58 (unused): bank 01C $AE4F-$AE58: all of envelope 12 ($AE4F-$AE58, pointer entry 12 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B01C_AE59:
; data region $038E59-$038E5E (unused): bank 01C $AE59-$AE5E: all of envelope 13 ($AE59-$AE5E, pointer entry 13 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $16,$15,$34,$43,$52,$FF
B01C_AE5F:
; data region $038E5F-$038E64 (unused): bank 01C $AE5F-$AE64: all of envelope 14 ($AE5F-$AE64, pointer entry 14 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $1A,$24,$23,$12,$11,$FF
B01C_AE65:
; data region $038E65-$038E69 (unused): bank 01C $AE65-$AE69: all of envelope 15 ($AE65-$AE69, pointer entry 15 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $19,$25,$34,$43,$FF
B01C_AE6A:
; data region $038E6A-$038E70 (unused): bank 01C $AE6A-$AE70: all of envelope 16 ($AE6A-$AE70, pointer entry 16 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $1A,$16,$15,$44,$30,$11,$FF
B01C_AE71:
; data region $038E71-$038E77 (unused): bank 01C $AE71-$AE77: all of envelope 17 ($AE71-$AE77, pointer entry 17 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $1F,$17,$26,$35,$44,$53,$FF
B01C_AE78:
; data region $038E78-$038E7D (unused): bank 01C $AE78-$AE7D: all of envelope 18 ($AE78-$AE7D, pointer entry 18 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $16,$15,$24,$33,$43,$FF
B01C_AE7E:
; data region $038E7E-$038E82 (unused): bank 01C $AE7E-$AE82: all of envelope 19 ($AE7E-$AE82, pointer entry 19 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $17,$15,$14,$43,$FF
B01C_AE83:
; data region $038E83-$038E88 (unused): bank 01C $AE83-$AE88: all of envelope 20 ($AE83-$AE88, pointer entry 20 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $1B,$16,$25,$34,$43,$FF
B01C_AE89:
; data region $038E89-$038E8F (unused): bank 01C $AE89-$AE8F: all of envelope 21 ($AE89-$AE8F, pointer entry 21 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $1F,$18,$27,$36,$45,$54,$FF
B01C_AE90:
; data region $038E90-$038E95 (unused): bank 01C $AE90-$AE95: all of envelope 22 ($AE90-$AE95, pointer entry 22 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $19,$16,$25,$34,$43,$FF
B01C_AE96:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B01C_AE9D:
; data region $038E9D-$038EA2 (unused): bank 01C $AE9D-$AEA2: all of envelope 24 ($AE9D-$AEA2, pointer entry 24 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $16,$16,$15,$14,$13,$FF
B01C_AEA3:
; data region $038EA3-$038EAB (unused): bank 01C $AEA3-$AEAB: all of envelope 25 ($AEA3-$AEAB, pointer entry 25 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B01C_AEAC:
; data region $038EAC-$038EB0 (unused): bank 01C $AEAC-$AEB0: all of envelope 26 ($AEAC-$AEB0, pointer entry 26 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $18,$35,$24,$13,$FF
B01C_AEB1:
; data region $038EB1-$038EB7 (unused): bank 01C $AEB1-$AEB7: all of envelope 27 ($AEB1-$AEB7, pointer entry 27 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $17,$16,$35,$34,$33,$12,$FF
B01C_AEB8:
; data region $038EB8-$038EBD (unused): bank 01C $AEB8-$AEBD: all of envelope 28 ($AEB8-$AEBD, pointer entry 28 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $15,$16,$15,$14,$13,$FF
B01C_AEBE:
; data region $038EBE-$038EC4 (unused): bank 01C $AEBE-$AEC4: all of envelope 29 ($AEBE-$AEC4, pointer entry 29 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $1B,$17,$26,$35,$44,$53,$FF
B01C_AEC5:
; data region $038EC5-$038ECA (unused): bank 01C $AEC5-$AECA: all of envelope 30 ($AEC5-$AECA, pointer entry 30 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $1A,$18,$17,$16,$15,$FF
B01C_AECB:
; data region $038ECB-$038ED0 (unused): bank 01C $AECB-$AED0: all of envelope 31 ($AECB-$AED0, pointer entry 31 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $18,$16,$25,$34,$43,$FF
B01C_AED1:
; data region $038ED1-$038ED9 (unused): bank 01C $AED1-$AED9: all of envelope 32 ($AED1-$AED9, pointer entry 32 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B01C_AEDA:
; data region $038EDA-$038EE1 (unused): bank 01C $AEDA-$AEE1: all of envelope 33 ($AEDA-$AEE1, pointer entry 33 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B01C_AEE2:
; data region $038EE2-$038EE7 (unused): bank 01C $AEE2-$AEE7: all of envelope 34 ($AEE2-$AEE7, pointer entry 34 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $16,$15,$24,$33,$42,$FF
B01C_AEE8:
; data region $038EE8-$038EEC (unused): bank 01C $AEE8-$AEEC: all of envelope 35 ($AEE8-$AEEC, pointer entry 35 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $14,$25,$34,$43,$FF
B01C_AEED:
; data region $038EED-$038EF2 (unused): bank 01C $AEED-$AEF2: all of envelope 36 ($AEED-$AEF2, pointer entry 36 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $15,$27,$16,$15,$14,$FF
B01C_AEF3:
; data region $038EF3-$038EF9 (unused): bank 01C $AEF3-$AEF9: all of envelope 37 ($AEF3-$AEF9, pointer entry 37 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $1D,$29,$28,$37,$46,$55,$FF
B01C_AEFA:
; data region $038EFA-$038EFF (unused): bank 01C $AEFA-$AEFF: bytes $AEFA-$AEFF of envelope 38 ($AEFA-$AF00, pointer entry 38 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $1C,$18,$17,$16,$15,$14,$FF
B01C_AF01:
    .byte $14,$16,$15,$14,$13
; data region $038F06-$038F06 (unused): bank 01C $AF06-$AF06: bytes $AF06-$AF06 of envelope 39 ($AF01-$AF06, pointer entry 39 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $FF
B01C_AF07:
; data region $038F07-$038F0B (unused): bank 01C $AF07-$AF0B: bytes $AF07-$AF0B of envelope 40 ($AF07-$AF0D, pointer entry 40 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $14,$14,$35,$44,$53,$42,$FF
B01C_AF0E:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D
; data region $038F18-$038F1C (unused): bank 01C $AF18-$AF1C: bytes $AF18-$AF1C of envelope 41 ($AF0E-$AF1C, pointer entry 41 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $1E,$1F,$10,$FE,$FF
B01C_AF1D:
; data region $038F1D-$038F2B (unused): bank 01C $AF1D-$AF2B: all of envelope 42 ($AF1D-$AF2B, pointer entry 42 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B01C_AF2C:
; data region $038F2C-$038F3A (unused): bank 01C $AF2C-$AF3A: all of envelope 43 ($AF2C-$AF3A, pointer entry 43 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B01C_AF3B:
; data region $038F3B-$038F49 (unused): bank 01C $AF3B-$AF49: all of envelope 44 ($AF3B-$AF49, pointer entry 44 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B01C_AF4A:
; data region $038F4A-$038F4E (unused): bank 01C $AF4A-$AF4E: all of envelope 45 ($AF4A-$AF4E, pointer entry 45 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $FB,$10,$17,$FE,$FF
B01C_AF4F:
; data region $038F4F-$038F4F (unused): bank 01C $AF4F-$AF4F: all of envelope 46 ($AF4F-$AF4F, pointer entry 46 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $FF
B01C_AF50:
; data region $038F50-$038F5F (unused): bank 01C $AF50-$AF5F: all of envelope 47 ($AF50-$AF5F, pointer entry 47 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B01C_AF60:
; data region $038F60-$038F6E (unused): bank 01C $AF60-$AF6E: all of envelope 48 ($AF60-$AF6E, pointer entry 48 of the table $ADA5), format read by SoundStepEnvelope $A259 (volume in the low nibble, hold time in the high nibble, $FB-$FE loop codes, $FF end); no sound selects it: envelope numbers come from the stream bytes after the $D command ($A98C) and the pitch command $AA79, and running the sounds $06-$13 and $28-$32 of the request table $AFFC (its other entries are the DMC sample $37, $33-$36 whose pointer entries fall inside the $32 header, and sounds $14-$25 with null pointers) and the drum sounds $01-$05 through the driver (tools/makensf.py build of bank 01C, 6000 frames each) reads only envelopes 2 and 23; no recording reads these bytes
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B01C_AF6F:
; data region $038F6F-$038F7C (table): bank 01C $AF6F-$AF7C: entries 0-3 (and the first two bytes of entry 3) of the DMC sample table $AF6F (4 bytes each: DMC_FREQ, DMC_RAW, DMC_START, DMC_LEN), read by PlayDmcSample $A578-$A58A with X = 4 * (sound - $35), or 4 * (drum nibble + kit offset) from $A560
    .byte $0F
B01C_AF70:
    .byte $00
B01C_AF71:
    .byte $05
B01C_AF72:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B01C_AFDF:
    .byte $01,$45,$24,$21,$11,$FF
B01C_AFE5:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B01C_AFF2:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B01C_AFFC:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11
; data region $039018-$03902B (table): bank 01C $B018-$B02B: entries 28-47 (sounds $1A-$25) of the request table $AFFC (48 entries), read by LDA $AFFC,Y at $ACF3 in SoundStartRequest with Y = request $07CD
    .byte $12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21
    .byte $22,$23,$24,$25
B01C_B02C:
; data region $03902C-$039037 (table): bank 01C $B02C-$B037: entries 0-5 of the sound pointer table $B02C ($0000 for sound 0, then the drum-sound headers $AD91-$ADA1), read by LDA $B02C,Y at $A062/$A068 in SoundPlay with Y = 2 * sound
    .byte $00,$00
    .addr B01C_AD91             ; B02E
    .addr B01C_AD95             ; B030
    .addr B01C_AD99             ; B032
    .addr B01C_AD9D             ; B034
    .addr B01C_ADA1             ; B036
    .addr B01C_B843             ; B038
    .addr B01C_B93A             ; B03A
    .addr B01C_B95F             ; B03C
    .addr B01C_B9D5             ; B03E
    .addr B01C_B824             ; B040
    .addr B01C_B888             ; B042
    .addr B01C_B8A4             ; B044
    .addr B01C_B8C2             ; B046
    .addr B01C_B8DB             ; B048
    .addr B01C_B8F1             ; B04A
    .addr B01C_B8F9             ; B04C
    .addr B01C_B82E             ; B04E
    .addr B01C_B86C             ; B050
    .addr B01C_B862             ; B052
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B01C_B9EA             ; B07C
    .addr B01C_BC94             ; B07E
    .addr B01C_B9EA             ; B080
    .addr B01C_B1ED             ; B082
    .addr B01C_B346             ; B084
    .addr B01C_B524             ; B086
    .addr B01C_B6D8             ; B088
    .addr B01C_B1ED             ; B08A
    .addr B01C_B524             ; B08C
    .addr B01C_B346             ; B08E
; data region $039090-$039091 (table): bank 01C $B090-$B091: entry $32 ($B092) of the sound pointer table $B02C, read by LDA $B02C,Y at $A062/$A068 in SoundPlay when sound $32 (request 10 of the table $AFFC) starts
    .addr B01C_B092             ; B090
B01C_B092:
; data region $039092-$03909B (sound): bank 01C $B092-$B09B: header of sound $32 (count 2, then channel 0 $B09C, channel 1 $B12E, channel 2 $B1A3), read by SoundPlay $A06F-$A08D when sound $32 (request 10 of the table $AFFC) starts
    .byte $02,$00
    .addr B01C_B09C             ; B094
    .byte $01
    .addr B01C_B12E             ; B097
    .byte $02
    .addr B01C_B1A3             ; B09A
B01C_B09C:
; data region $03909C-$0390FF (sound): bank 01C $B09C-$B0FF: square-1 stream data of sound $32 (request 10 of the table $AFFC; header $B092), read by the driver while that sound plays (stream reader $A4AC; checked by running the sound through the driver: tools/makensf.py build, 6000 frames)
    .byte $E9,$30,$EA,$03,$D6,$B1,$17,$72,$E4,$90,$B0,$E3,$00,$20,$41,$41
    .byte $E4,$90,$B0,$E3,$00,$20,$43,$40,$E4,$90,$E3,$00,$E4,$90,$B0,$90
    .byte $E3,$00,$E4,$90,$E3,$50,$E4,$90,$E3,$20,$E4,$90,$E3,$00,$E4,$90
    .byte $E3,$20,$E4,$90,$E3,$40,$E2,$40,$40,$20,$E3,$40,$E2,$00,$E3,$40
    .byte $B0,$40,$E2,$40,$E3,$40,$E2,$20,$01,$E3,$B1,$9F,$E4,$90,$E3,$90
    .byte $90,$70,$50,$51,$20,$E4,$B0,$E3,$70,$70,$40,$40,$41,$E4,$B0,$E3
    .byte $90,$90,$40,$90,$E2
; data region $039101-$03912C (sound): bank 01C $B101-$B12C: stream data of sound $32 (request 10 of the table $AFFC; header $B092 via the pointer table $B02C), read by the driver while that sound plays (SoundPlay $A045, stream reader $A4AC; checked by running the sound through the driver: tools/makensf.py build, 6000 frames)
    .byte $00,$E3,$90,$40,$90,$90,$90,$40,$90,$E2,$00,$E3,$90,$40,$90,$20
    .byte $20,$E4,$90,$E3,$20,$50,$20,$E4,$90,$E3,$20,$40,$40,$E4,$B0,$E3
    .byte $40,$E4,$B0,$E3,$40,$70,$B0,$9F,$FE,$FF
    .addr B01C_B09C             ; B12B
; data region $03912D-$03912D (unused): bank 01C $B12D-$B12D: the $FD (call/return) byte after the loop jump $FE $FF $B09C at $B129 that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B12E:
; data region $03912E-$0391A1 (sound): bank 01C $B12E-$B1A1: stream data of sound $32 (request 10 of the table $AFFC; header $B092 via the pointer table $B02C), read by the driver while that sound plays (SoundPlay $A045, stream reader $A4AC; checked by running the sound through the driver: tools/makensf.py build, 6000 frames)
    .byte $EA,$03,$D6,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$91,$01,$41,$01,$91,$51,$E4,$91,$E3,$51,$E4,$41,$41,$B1
    .byte $B1,$41,$41,$E3,$41,$41,$E4,$40,$E3,$40,$40,$20,$E4,$40,$E3,$00
    .byte $E4,$40,$B0,$40,$E3,$40,$E4,$40,$E3,$20,$01,$E4,$B1,$91,$E3,$41
    .byte $21,$51,$41,$71,$E4,$B1,$E3,$71,$E4,$41,$91,$E3,$01,$41,$91,$41
    .byte $01,$E4,$91,$21,$91,$51,$91,$41,$B1,$71,$B1,$90,$E3,$00,$40,$90
    .byte $00,$40,$90,$E2,$00,$E4,$90,$E3,$00,$40,$90,$00,$40,$90,$E2,$00
    .byte $FE,$FF
    .addr B01C_B12E             ; B1A0
; data region $0391A2-$0391A2 (unused): bank 01C $B1A2-$B1A2: the $FD (call/return) byte after the loop jump $FE $FF $B12E at $B19E that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B1A3:
; data region $0391A3-$0391EB (sound): bank 01C $B1A3-$B1EB: stream data of sound $32 (request 10 of the table $AFFC; header $B092 via the pointer table $B02C), read by the driver while that sound plays (SoundPlay $A045, stream reader $A4AC; checked by running the sound through the driver: tools/makensf.py build, 6000 frames)
    .byte $EA,$03,$D6,$02,$E4,$91,$C1,$41,$C1,$41,$C1,$41,$41,$01,$C1,$41
    .byte $C1,$21,$C1,$51,$51,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$71,$41,$C1,$21,$C1,$41,$C1,$71,$71,$41,$C1,$91
    .byte $C1,$41,$C1,$91,$C1,$21,$C1,$C1,$21,$41,$C1,$C1,$41,$01,$C1,$41
    .byte $C1,$91,$C1,$41,$C1,$FE,$FF
    .addr B01C_B1A3             ; B1EA
; data region $0391EC-$0391EC (unused): bank 01C $B1EC-$B1EC: the $FD (call/return) byte after the loop jump $FE $FF $B1A3 at $B1E8 that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B1ED:
    .byte $02,$00
    .addr B01C_B1F7             ; B1EF
    .byte $01
    .addr B01C_B29B             ; B1F2
    .byte $02
    .addr B01C_B2F4             ; B1F5
B01C_B1F7:
    .byte $E9,$30,$EA,$04,$D6,$B1,$17,$72,$E3,$00,$01,$70,$C0,$50,$C0,$40
    .byte $C0,$20,$C0,$00,$C0,$E4,$B0,$C0,$A0,$E3,$20,$21,$B0,$C0,$E2,$00
    .byte $C0,$E3,$B0,$C0,$90,$C0,$80,$C0,$70,$C0,$50,$00,$40,$70,$E4,$B0
    .byte $90,$E3,$00,$50,$E4,$90,$70,$E3,$00,$40,$E4,$50,$70,$90,$B0,$B0
    .byte $E3,$00,$00,$00,$00,$40,$40,$40,$40,$70,$70,$70,$70,$E2,$00,$00
    .byte $00,$00,$20,$20,$E3,$90,$90,$50,$20,$E2,$20,$00,$E3,$B0,$B0,$70
    .byte $70,$50,$20,$B0,$90,$40,$51,$40,$40,$51,$40,$20,$41,$20,$20,$41
    .byte $20,$00,$E4,$70,$40,$70,$E2,$00,$E3,$70,$40,$70,$00,$E4,$90,$50
    .byte $90,$E2,$00,$E3,$90,$50,$90,$E4,$70,$B0,$E3,$20,$50,$E4,$B0,$E3
    .byte $20,$50,$70,$20,$50,$70,$B0,$70,$B0,$E2,$20,$50,$41,$21,$0B,$FE
    .byte $FF
    .addr B01C_B1F7             ; B298
; data region $03929A-$03929A (unused): bank 01C $B29A-$B29A: the $FD (call/return) byte after the loop jump $FE $FF $B1F7 at $B296 that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B29B:
    .byte $EA,$04,$D6,$B1,$17,$72,$E3,$01,$41,$E4,$21,$01,$21,$41,$71,$41
    .byte $71,$71,$41,$51,$71,$91,$B1,$91,$01,$41,$21,$51,$41,$71,$41,$B1
    .byte $41,$71,$71,$E3,$01,$01,$E4,$41,$41,$71,$E3,$21,$91,$51,$91,$41
    .byte $71,$51,$41,$41,$21,$41,$51,$21,$01,$21,$41,$01,$71,$41,$71,$01
    .byte $91,$51,$91,$21,$71,$51,$71,$21,$71,$51,$71,$01,$41,$71,$E2,$01
    .byte $E3,$71,$41,$03,$FE,$FF
    .addr B01C_B29B             ; B2F1
; data region $0392F3-$0392F3 (unused): bank 01C $B2F3-$B2F3: the $FD (call/return) byte after the loop jump $FE $FF $B29B at $B2EF that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B2F4:
    .byte $EA,$04,$D6,$02,$E4,$01,$C1,$C1,$21,$C1,$21,$C1,$21,$41,$C1,$C1
    .byte $41,$C1,$41,$C1,$41,$01,$C1,$21,$21,$41,$C1,$41,$41,$41,$C1,$01
    .byte $01,$01,$C1,$C1,$41,$21,$C1,$51,$C1,$41,$C1,$21,$C1,$01,$C1,$41
    .byte $C1,$21,$C1,$21,$C1,$01,$01,$C1,$41,$01,$01,$C1,$51,$21,$21,$21
    .byte $C1,$21,$21,$21,$C1,$01,$C1,$01,$01,$01,$C1,$01,$01,$FE,$FF
    .addr B01C_B2F4             ; B343
; data region $039345-$039345 (unused): bank 01C $B345-$B345: the $FD (call/return) byte after the loop jump $FE $FF $B2F4 at $B341 that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B346:
    .byte $02,$00
    .addr B01C_B350             ; B348
    .byte $01
    .addr B01C_B3DF             ; B34B
    .byte $02
    .addr B01C_B4AA             ; B34E
B01C_B350:
    .byte $E9,$30,$EA,$03,$D6,$B1,$17,$72,$E2,$40,$20,$00,$E3,$B0,$91,$C1
    .byte $40,$20,$00,$E4,$B0,$91,$C1,$E2,$90,$70,$50,$40,$23,$E3,$90,$70
    .byte $50,$40,$23,$E4,$40,$B0,$E3,$40,$E2,$40,$E4,$40,$90,$E3,$40,$E2
    .byte $40,$E4,$40,$B0,$E3,$40,$E2,$40,$E4,$40,$90,$E3,$40,$E2,$40,$20
    .byte $E3,$90,$50,$20,$E2,$20,$E3,$20,$E4,$90,$50,$E2,$20,$E3,$90,$50
    .byte $20,$E2,$20,$E3,$20,$E4,$90,$50,$D6,$71,$02,$12,$43,$B3,$E3,$43
    .byte $B3,$E4,$43,$93,$E3,$43,$93,$E4,$23,$93,$E3,$23,$93,$B3,$83,$43
    .byte $23,$E4,$9F,$43,$B3,$E3,$43,$B3,$E4,$43,$93,$E3,$43,$93,$E4,$23
    .byte $93,$E3,$23,$93,$B3,$83,$43,$23,$E4,$9F,$FE,$FF
    .addr B01C_B350             ; B3DC
; data region $0393DE-$0393DE (unused): bank 01C $B3DE-$B3DE: the $FD (call/return) byte after the loop jump $FE $FF $B350 at $B3DA that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B3DF:
    .byte $EA,$03,$D6,$B1,$17,$72,$E4,$90,$B0,$E3,$00,$20,$41,$41,$01,$41
    .byte $E4,$90,$B0,$E3,$00,$40,$20,$40,$50,$70,$91,$91,$41,$21,$E4,$90
    .byte $70,$50,$40,$41,$71,$41,$91,$41,$71,$41,$91,$20,$21,$20,$50,$51
    .byte $50,$90,$91,$90,$E3,$20,$21,$20,$E4,$40,$70,$B0,$E3,$40,$70,$40
    .byte $E4,$B0,$70,$40,$70,$B0,$E3,$40,$70,$40,$E4,$B0,$70,$90,$E3,$00
    .byte $40,$90,$E2,$00,$E3,$90,$40,$00,$E4,$90,$E3,$00,$40,$90,$E2,$00
    .byte $E3,$90,$40,$00,$E4,$20,$50,$90,$E3,$20,$50,$20,$E4,$90,$50,$20
    .byte $50,$90,$E3,$20,$50,$20,$E4,$90,$50,$41,$81,$81,$41,$41,$81,$B1
    .byte $E3,$21,$E4,$90,$91,$E3,$00,$40,$41,$90,$90,$91,$E2,$00,$40,$41
    .byte $90,$41,$41,$E3,$B1,$B1,$81,$81,$41,$41,$91,$91,$41,$41,$01,$01
    .byte $41,$41,$21,$21,$E2,$21,$21,$51,$51,$21,$21,$41,$41,$E3,$B1,$81
    .byte $41,$41,$E4,$B1,$71,$90,$E3,$00,$40,$90,$00,$40,$90,$E2,$00,$E3
    .byte $40,$90,$E2,$00,$40,$93,$FE,$FF
    .addr B01C_B3DF             ; B4A7
; data region $0394A9-$0394A9 (unused): bank 01C $B4A9-$B4A9: the $FD (call/return) byte after the loop jump $FE $FF $B3DF at $B4A5 that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B4AA:
    .byte $EA,$03,$D6,$02,$E4,$41,$C1,$91,$C1,$41,$C1,$41,$C1,$21,$C1,$41
    .byte $C1,$41,$C1,$41,$41,$41,$C1,$C1,$41,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $21,$21,$C1,$21,$21,$41,$C1,$41,$C1,$41,$41,$C1,$41,$41,$C1,$91
    .byte $C1,$41,$C1,$91,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$21,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$41,$C1,$91,$C1,$41,$41,$91,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $C1,$21,$21,$C1,$21,$41,$C1,$41,$C1,$41,$41,$C1,$41,$41,$C1,$91
    .byte $41,$41,$C1,$91,$41,$FE,$FF
    .addr B01C_B4AA             ; B521
; data region $039523-$039523 (unused): bank 01C $B523-$B523: the $FD (call/return) byte after the loop jump $FE $FF $B4AA at $B51F that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B524:
    .byte $02,$00
    .addr B01C_B52E             ; B526
    .byte $01
    .addr B01C_B5D9             ; B529
    .byte $02
    .addr B01C_B66E             ; B52C
B01C_B52E:
    .byte $E9,$30,$EA,$03,$D6,$B1,$17,$72,$E4,$90,$B0,$E3,$00,$E4,$B0,$90
    .byte $B0,$E3,$00,$E4,$B0,$90,$C0,$90,$C0,$E3,$43,$E4,$90,$B0,$E3,$00
    .byte $E4,$B0,$90,$B0,$E3,$00,$E4,$B0,$90,$C0,$90,$C0,$43,$E3,$20,$40
    .byte $50,$40,$20,$40,$50,$40,$41,$B1,$91,$81,$90,$40,$50,$20,$40,$00
    .byte $20,$E4,$B0,$91,$91,$91,$91,$E3,$50,$40,$20,$00,$40,$20,$00,$E4
    .byte $B0,$E3,$50,$40,$20,$00,$40,$20,$00,$E4,$B0,$41,$41,$91,$E3,$01
    .byte $E4,$41,$41,$B1,$41,$90,$E3,$00,$41,$E4,$90,$E3,$00,$91,$40,$40
    .byte $B0,$B0,$B0,$B0,$80,$40,$9F,$50,$40,$20,$00,$40,$20,$00,$E4,$B0
    .byte $E3,$50,$40,$20,$00,$40,$20,$00,$E4,$B0,$41,$41,$91,$E3,$01,$E4
    .byte $41,$41,$B1,$41,$90,$E3,$00,$41,$E4,$90,$E3,$00,$91,$40,$40,$B0
    .byte $B0,$B0,$B0,$80,$40,$9F,$FE,$FF
    .addr B01C_B52E             ; B5D6
; data region $0395D8-$0395D8 (unused): bank 01C $B5D8-$B5D8: the $FD (call/return) byte after the loop jump $FE $FF $B52E at $B5D4 that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B5D9:
    .byte $EA,$03,$D6,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41,$01,$41,$21,$91
    .byte $51,$91,$E4,$41,$41,$E3,$41,$41,$21,$51,$01,$21,$E4,$41,$91,$E3
    .byte $01,$41,$51,$51,$41,$41,$21,$21,$01,$01,$E4,$40,$90,$E3,$01,$E4
    .byte $90,$E3,$00,$41,$E4,$40,$40,$81,$40,$40,$B1,$91,$E3,$01,$41,$91
    .byte $E4,$41,$71,$B1,$E3,$41,$E4,$91,$91,$41,$41,$91,$91,$E3,$01,$01
    .byte $E2,$51,$51,$41,$41,$21,$21,$01,$01,$E4,$40,$90,$E3,$01,$E4,$90
    .byte $E3,$00,$41,$E4,$40,$40,$81,$40,$40,$B1,$91,$E3,$01,$41,$91,$41
    .byte $71,$B1,$E2,$41,$E4,$91,$E3,$01,$41,$91,$E2,$01,$41,$91,$E1,$01
    .byte $FE,$FF
    .addr B01C_B5D9             ; B66B
; data region $03966D-$03966D (unused): bank 01C $B66D-$B66D: the $FD (call/return) byte after the loop jump $FE $FF $B5D9 at $B669 that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B66E:
    .byte $EA,$03,$D6,$02,$E4,$41,$C1,$41,$41,$41,$C1,$41,$41,$41,$C1,$41
    .byte $41,$41,$C1,$41,$41,$21,$C1,$21,$C1,$41,$C1,$C1,$41,$21,$C1,$01
    .byte $C1,$41,$C1,$41,$41,$21,$21,$41,$C1,$21,$C1,$01,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$91,$C1,$41,$C1,$41,$41,$91,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$21,$C1,$01,$C1,$21,$C1,$41,$C1,$41,$C1,$41
    .byte $C1,$91,$C1,$41,$C1,$41,$41,$C1,$41,$41,$41,$C1,$41,$91,$91,$C1
    .byte $41,$91,$91,$C1,$41,$FE,$FF
    .addr B01C_B66E             ; B6D5
; data region $0396D7-$0396D7 (unused): bank 01C $B6D7-$B6D7: the $FD (call/return) byte after the loop jump $FE $FF $B66E at $B6D3 that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B6D8:
    .byte $02,$00
    .addr B01C_B6E2             ; B6DA
    .byte $01
    .addr B01C_B744             ; B6DD
    .byte $02
    .addr B01C_B7BA             ; B6E0
B01C_B6E2:
    .byte $E9,$30,$EA,$03,$D5,$B1,$17,$72,$E3,$02,$70,$71,$51,$41,$55,$02
    .byte $90,$91,$71,$51,$75,$E2,$02,$00,$01,$E3,$B1,$95,$71,$42,$50,$41
    .byte $51,$77,$41,$01,$41,$01,$E4,$71,$E3,$03,$E4,$B1,$E3,$51,$41,$51
    .byte $41,$51,$25,$E4,$71,$91,$B1,$E3,$01,$21,$41,$51,$71,$E4,$71,$91
    .byte $B3,$E3,$07,$41,$01,$41,$01,$51,$23,$E4,$B1,$E3,$51,$21,$51,$21
    .byte $91,$73,$51,$E4,$72,$70,$B2,$B0,$E3,$21,$23,$21,$0F,$FE,$FF
    .addr B01C_B6E2             ; B741
; data region $039743-$039743 (unused): bank 01C $B743-$B743: the $FD (call/return) byte after the loop jump $FE $FF $B6E2 at $B73F that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B744:
    .byte $EA,$03,$D5,$B1,$17,$72,$E3,$01,$41,$71,$01,$01,$21,$41,$51,$01
    .byte $51,$91,$01,$21,$41,$51,$71,$41,$71,$41,$71,$51,$41,$21,$01,$E4
    .byte $71,$71,$E3,$01,$21,$E4,$71,$B1,$E3,$21,$71,$01,$71,$41,$71,$01
    .byte $71,$41,$71,$21,$91,$51,$91,$21,$91,$51,$91,$21,$C1,$C1,$41,$21
    .byte $C1,$C1,$41,$21,$21,$41,$41,$01,$41,$71,$E2,$01,$01,$71,$41,$71
    .byte $E3,$21,$51,$51,$21,$21,$91,$51,$91,$91,$71,$51,$21,$E4,$21,$71
    .byte $B1,$E3,$21,$E4,$71,$B1,$E3,$21,$71,$01,$71,$41,$71,$01,$71,$41
    .byte $71,$FE,$FF
    .addr B01C_B744             ; B7B7
; data region $0397B9-$0397B9 (unused): bank 01C $B7B9-$B7B9: the $FD (call/return) byte after the loop jump $FE $FF $B744 at $B7B5 that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B7BA:
    .byte $EA,$03,$D5,$02,$E4,$01,$C1,$C1,$01,$01,$C1,$41,$C1,$01,$C1,$51
    .byte $C1,$21,$C1,$21,$41,$41,$C1,$41,$C1,$21,$C1,$21,$41,$21,$C1,$01
    .byte $C1,$21,$C1,$21,$C1,$01,$C1,$71,$C1,$41,$C1,$41,$C1,$21,$C1,$C1
    .byte $21,$21,$C1,$21,$21,$21,$C1,$C1,$41,$21,$C1,$C1,$41,$21,$C1,$01
    .byte $C1,$01,$C1,$41,$C1,$01,$C1,$41,$41,$21,$C1,$21,$21,$21,$C1,$51
    .byte $C1,$21,$C1,$51,$C1,$21,$C1,$71,$C1,$21,$C1,$21,$21,$01,$C1,$C1
    .byte $01,$01,$C1,$01,$01,$FE,$FF
    .addr B01C_B7BA             ; B821
; data region $039823-$039823 (unused): bank 01C $B823-$B823: the $FD (call/return) byte after the loop jump $FE $FF $B7BA at $B81F that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_B824:
    .byte $00,$04
    .addr B01C_B828             ; B826
B01C_B828:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B01C_B82E:
    .byte $00,$04
    .addr B01C_B832             ; B830
B01C_B832:
    .byte $02,$30,$02,$F3,$BA,$83,$97,$53,$37,$23,$17,$00,$33,$03,$32,$00
    .byte $FF
B01C_B843:
    .byte $00,$04
; data region $039845-$039846 (sound): bank 01C $B845-$B846: stream data of sound $06 (request 16 of the table $AFFC; header $B843 via the pointer table $B02C), read by the driver while that sound plays (SoundPlay $A045, stream reader $A4AC; checked by running the sound through the driver: tools/makensf.py build, 6000 frames)
    .addr B01C_B847             ; B845
B01C_B847:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B01C_B862:
; data region $039862-$03986B (sound): bank 01C $B862-$B86B: stream data of sound $13 (request 29 of the table $AFFC; header $B862 via the pointer table $B02C), read by the driver while that sound plays (SoundPlay $A045, stream reader $A4AC; checked by running the sound through the driver: tools/makensf.py build, 6000 frames)
    .byte $00,$04
    .addr B01C_B866             ; B864
B01C_B866:
    .byte $0F,$A0,$C0,$F0,$EF,$FF
B01C_B86C:
; data region $03986C-$03986F (sound): bank 01C $B86C-$B86F: stream data of sound $12 (request 28 of the table $AFFC; header $B86C via the pointer table $B02C), read by the driver while that sound plays (SoundPlay $A045, stream reader $A4AC; checked by running the sound through the driver: tools/makensf.py build, 6000 frames)
    .byte $00,$05
    .addr B01C_B870             ; B86E
B01C_B870:
    .byte $09,$4E,$6E,$9E,$CE,$EE,$EE,$DE,$CE,$BE,$AE,$9E,$8E,$7E,$7E,$6E
    .byte $5E,$4E,$3E,$2E,$2E,$2E,$0E,$FF
B01C_B888:
; data region $039888-$03988B (sound): bank 01C $B888-$B88B: stream data of sound $0B (request 21 of the table $AFFC; header $B888 via the pointer table $B02C), read by the driver while that sound plays (SoundPlay $A045, stream reader $A4AC; checked by running the sound through the driver: tools/makensf.py build, 6000 frames)
    .byte $00,$05
    .addr B01C_B88C             ; B88A
B01C_B88C:
    .byte $08,$43,$63,$93,$C3,$E3,$E3,$D3,$C3,$B3,$A3,$93,$83,$73,$73,$63
    .byte $53,$43,$33,$23,$23,$23,$03,$FF
B01C_B8A4:
; data region $0398A4-$0398AA (sound): bank 01C $B8A4-$B8AA: stream data of sound $0C (request 22 of the table $AFFC; header $B8A4 via the pointer table $B02C), read by the driver while that sound plays (SoundPlay $A045, stream reader $A4AC; checked by running the sound through the driver: tools/makensf.py build, 6000 frames)
    .byte $01,$04
    .addr B01C_B8AB             ; B8A6
    .byte $05
    .addr B01C_B8BC             ; B8A9
B01C_B8AB:
    .byte $01,$30,$88,$40,$F0,$00,$00,$00,$00,$01,$F0,$88,$20,$0A,$10,$0B
    .byte $FF
B01C_B8BC:
    .byte $01,$AC,$00,$03,$32,$FF
B01C_B8C2:
    .byte $01,$04
; data region $0398C4-$0398DA (sound): bank 01C $B8C4-$B8DA: stream data of sound $0D (request 23 of the table $AFFC; header $B8C2 via the pointer table $B02C), read by the driver while that sound plays (SoundPlay $A045, stream reader $A4AC; checked by running the sound through the driver: tools/makensf.py build, 6000 frames)
    .addr B01C_B8C9             ; B8C4
    .byte $05
    .addr B01C_B8D5             ; B8C7
B01C_B8C9:
    .byte $01,$70,$A2,$F3,$BA,$83,$97,$53,$37,$23,$17,$FF
B01C_B8D5:
    .byte $01,$AC,$00,$03,$32,$FF
B01C_B8DB:
; data region $0398DB-$0398F0 (sound): bank 01C $B8DB-$B8F0: stream data of sound $0E (request 24 of the table $AFFC; header $B8DB via the pointer table $B02C), read by the driver while that sound plays (SoundPlay $A045, stream reader $A4AC; checked by running the sound through the driver: tools/makensf.py build, 6000 frames)
    .byte $00,$05
    .addr B01C_B8DF             ; B8DD
B01C_B8DF:
    .byte $01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD,$BC,$EF,$EF,$EE
    .byte $EF,$FF
B01C_B8F1:
; data region $0398F1-$0398F8 (sound): bank 01C $B8F1-$B8F8: stream data of sound $0F (request 25 of the table $AFFC; header $B8F1 via the pointer table $B02C), read by the driver while that sound plays (SoundPlay $A045, stream reader $A4AC; checked by running the sound through the driver: tools/makensf.py build, 6000 frames)
    .byte $00,$05
    .addr B01C_B8F5             ; B8F3
B01C_B8F5:
    .byte $02,$8E,$7E,$FF
B01C_B8F9:
; data region $0398F9-$0398FC (sound): bank 01C $B8F9-$B8FC: stream data of sound $10 (request 26 of the table $AFFC; header $B8F9 via the pointer table $B02C), read by the driver while that sound plays (SoundPlay $A045, stream reader $A4AC; checked by running the sound through the driver: tools/makensf.py build, 6000 frames)
    .byte $00,$04
    .addr B01C_B8FD             ; B8FB
B01C_B8FD:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B01C_B93A:
    .byte $00,$05
    .addr B01C_B93E             ; B93C
B01C_B93E:
    .byte $01,$FB,$EE,$EF,$FE,$02,$01,$EF,$F8,$EF,$EC,$EB,$00,$00,$EB,$EB
    .byte $EB,$02,$DB,$CD,$BC,$AB,$9B,$BB,$7B,$6B,$03,$5B,$4B,$3C,$2C,$1B
    .byte $FF
B01C_B95F:
    .byte $01,$04
    .addr B01C_B966             ; B961
    .byte $05
    .addr B01C_B996             ; B964
B01C_B966:
    .byte $01,$70,$A2,$FB,$F3,$BA,$83,$97,$53,$37,$23,$17,$FE,$18,$FB,$B3
    .byte $8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FB,$73,$8A,$33,$37,$23,$27
    .byte $13,$27,$FE,$03,$FB,$43,$8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FF
B01C_B996:
    .byte $02,$FB,$6E,$5E,$FE,$03,$02,$FB,$EA,$EF,$FE,$02,$0A,$EE,$01,$EF
    .byte $02,$FB,$EA,$EF,$FE,$04,$0A,$ED,$01,$EF,$0A,$ED,$ED,$03,$FB,$E9
    .byte $EF,$FE,$04,$0A,$ED,$01,$EF,$03,$EA,$EF,$0A,$ED,$01,$EF,$07,$EC
    .byte $EB,$DB,$CB,$BB,$AB,$9B,$8B,$7B,$6B,$5C,$4B,$3B,$2C,$1C,$FF
B01C_B9D5:
    .byte $00,$04
    .addr B01C_B9D9             ; B9D7
B01C_B9D9:
    .byte $03,$33,$83,$64,$33,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$00
    .byte $FF
B01C_B9EA:
    .byte $02,$00
    .addr B01C_B9F4             ; B9EC
    .byte $01
    .addr B01C_BAE2             ; B9EF
    .byte $02
    .addr B01C_BBEA             ; B9F2
B01C_B9F4:
    .byte $FF
B01C_B9F5:
; data region $0399F5-$039AE1 (unused): bank 01C $B9F5-$BAE1: a complete square-1 stream for music $28/$2A that the header never starts: the header $B9EA lists channel 0 at $B9F4, which holds only $FF (stream byte with low nibble $F: RunFlowCommand $AB9A ends the channel at once), and these bytes follow it: notes and commands (E9 30 EA 03 D5 ...) ending with the loop jump $FE $FF $B9F5 at $BADD (RunFlowCommand $AB24: count $FF jumps to the address) back to their own start, and the $FD end byte at $BAE1; no pointer to $B9F5 other than that loop jump, and no recording reads it
    .byte $E9,$30,$EA,$03,$D5,$70,$02,$12,$E5,$92,$E4,$90,$E3,$01,$E4,$91
    .byte $E5,$91,$E4,$91,$91,$C1,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$91,$C1
    .byte $C1,$41,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$E5,$91,$E4,$91,$E3,$01
    .byte $C1,$E5,$92,$E4,$90,$E3,$41,$01,$E4,$91,$C1,$C1,$41,$E3,$95,$E2
    .byte $00,$E3,$90,$47,$E2,$40,$00,$E3,$90,$40,$00,$E4,$90,$41,$41,$C1
    .byte $C1,$C1,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$E5,$91,$E4,$91,$91,$C1
    .byte $E5,$92,$E4,$90,$E3,$01,$E4,$91,$91,$C1,$C1,$41,$E2,$41,$51,$71
    .byte $41,$E5,$91,$E4,$91,$E3,$01,$C1,$E5,$92,$E4,$90,$E3,$41,$01,$E4
    .byte $91,$C1,$C1,$41,$E2,$41,$51,$71,$41,$E3,$41,$C1,$01,$E4,$91,$E2
    .byte $21,$41,$51,$21,$E4,$91,$C1,$E3,$01,$E4,$41,$52,$50,$71,$81,$91
    .byte $A1,$B1,$E3,$01,$E4,$92,$90,$E3,$01,$E4,$91,$91,$C1,$C1,$41,$E3
    .byte $53,$45,$41,$C1,$41,$E4,$92,$90,$E3,$01,$E4,$91,$91,$C1,$C1,$41
    .byte $52,$50,$71,$C1,$91,$C1,$B1,$C1,$92,$90,$E3,$01,$E4,$91,$91,$E3
    .byte $01,$C1,$E4,$41,$E3,$21,$21,$41,$C1,$51,$C1,$71,$C1,$E4,$92,$90
    .byte $E3,$01,$E4,$91,$91,$71,$51,$41,$FE,$FF
    .addr B01C_B9F5             ; BADF
    .byte $FD
B01C_BAE2:
    .byte $EA,$03,$D5,$B1,$17,$72,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$E5,$91
    .byte $E4,$91,$91,$C1,$91,$E3,$01,$41,$91,$E4,$91,$E3,$01,$41,$E4,$41
    .byte $E5,$92,$E4,$90,$E3,$01,$E4,$91,$E5,$91,$E4,$91,$E3,$01,$21,$E5
    .byte $92,$E4,$90,$E3,$41,$01,$E4,$91,$E3,$00,$20,$40,$90,$E4,$41,$E5
    .byte $92,$E4,$90,$E3,$01,$E4,$91,$E3,$41,$E2,$01,$E3,$01,$E4,$91,$E5
    .byte $92,$E4,$90,$E3,$01,$41,$E4,$91,$91,$91,$41,$E5,$92,$E4,$90,$E3
    .byte $01,$E4,$91,$E5,$91,$E4,$91,$E3,$41,$91,$E5,$92,$E4,$90,$E3,$01
    .byte $E4,$91,$E3,$41,$01,$21,$E4,$41,$E5,$92,$E4,$90,$E3,$01,$E4,$91
    .byte $E5,$91,$E4,$91,$E3,$01,$C1,$E5,$92,$E4,$90,$E3,$41,$01,$01,$21
    .byte $31,$41,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$E3,$21,$01,$E4,$B1,$91
    .byte $41,$91,$E3,$01,$E4,$91,$B1,$91,$B1,$41,$52,$50,$71,$81,$91,$A1
    .byte $B1,$E3,$01,$E4,$92,$90,$E3,$01,$E4,$91,$91,$41,$51,$41,$52,$50
    .byte $71,$81,$91,$A1,$B1,$E3,$01,$E4,$92,$90,$E3,$01,$E4,$91,$91,$E3
    .byte $01,$E4,$B1,$41,$52,$50,$71,$81,$91,$A1,$B1,$E3,$01,$E4,$92,$90
    .byte $E3,$01,$E4,$91,$91,$90,$B0,$E3,$00,$20,$41,$E4,$52,$50,$71,$81
    .byte $91,$A1,$B1,$E3,$01,$E4,$92,$90,$E3,$01,$E4,$91,$E3,$90,$71,$50
    .byte $70,$51,$40,$FE,$FF
    .addr B01C_BAE2             ; BBE7
; data region $039BE9-$039BE9 (unused): bank 01C $BBE9-$BBE9: the $FD (call/return) byte after the loop jump $FE $FF $BAE2 at $BBE5 that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_BBEA:
    .byte $EA,$03,$D5,$02,$E3,$41,$41,$41,$41,$41,$C1,$01,$C1,$41,$41,$41
    .byte $41,$01,$C1,$41,$C1,$41,$C1,$01,$C1,$41,$C1,$01,$C1,$41,$C1,$01
    .byte $C1,$41,$C1,$C1,$01,$41,$C1,$C1,$41,$41,$41,$C1,$41,$01,$C1,$01
    .byte $C1,$41,$C1,$41,$C1,$01,$C1,$41,$C1,$01,$C1,$41,$41,$01,$C1,$01
    .byte $01,$01,$01,$01,$01,$41,$C1,$41,$C1,$01,$C1,$41,$C1,$41,$C1,$41
    .byte $41,$01,$C1,$41,$41,$01,$C1,$C1,$41,$41,$C1,$C1,$01,$41,$41,$41
    .byte $41,$01,$01,$01,$01,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$91,$C1,$C1
    .byte $41,$41,$C1,$C1,$91,$21,$21,$41,$C1,$51,$C1,$71,$C1,$91,$C1,$C1
    .byte $41,$41,$C1,$41,$C1,$21,$21,$41,$C1,$51,$51,$71,$C1,$91,$C1,$91
    .byte $C1,$41,$C1,$41,$C1,$21,$21,$41,$41,$51,$51,$71,$71,$91,$C1,$91
    .byte $C1,$91,$C1,$C1,$41,$FE,$FF
    .addr B01C_BBEA             ; BC91
; data region $039C93-$039C93 (unused): bank 01C $BC93-$BC93: the $FD (call/return) byte after the loop jump $FE $FF $BBEA at $BC8F that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_BC94:
    .byte $02,$00
    .addr B01C_BC9E             ; BC96
    .byte $01
    .addr B01C_BD90             ; BC99
    .byte $02
    .addr B01C_BE8F             ; BC9C
B01C_BC9E:
    .byte $FF
B01C_BC9F:
; data region $039C9F-$039CDA (unused): bank 01C $BC9F-$BCDA: start ($BC9F-$BCDA) of a complete square-1 stream for music $29 that the header never starts: the header $BC94 lists channel 0 at $BC9E, which holds only $FF (RunFlowCommand $AB9A ends the channel at once), and the stream that follows runs to the loop jump $FE $FF $BC9F at $BD8B back to its own start (the bytes $BCDB-$BD8C are identified elsewhere); no pointer to $BC9F other than that loop jump, and no recording reads it
    .byte $E9,$30,$EA,$03,$D4,$70,$02,$12,$E3,$41,$93,$E2,$03,$E3,$B3,$91
    .byte $83,$43,$C3,$C3,$41,$93,$E2,$03,$E3,$B3,$91,$81,$41,$C3,$C1,$E4
    .byte $91,$C1,$41,$91,$E3,$23,$53,$93,$91,$83,$43,$C3,$C3,$E4,$91,$E3
    .byte $23,$53,$93,$91,$81,$41,$C3,$C1,$21,$C1,$41,$E4,$92,$40,$91,$C1
    .byte $C1,$41,$91,$41,$92,$40,$91,$C1,$C1,$41,$91,$41,$41,$C1,$41,$C1
    .byte $C1,$41,$C1,$41,$21,$C1,$21,$51,$C1,$21,$C1,$51,$21,$C1,$C1,$51
    .byte $21,$C1,$C1,$51,$41,$C1,$41,$71,$41,$C1,$C1,$71,$41,$C1,$41,$C1
    .byte $41,$C1,$C1,$71,$91,$91,$91,$C1,$91,$91,$C1,$91,$91,$C1,$91,$C1
    .byte $91,$C1,$91,$91,$41,$C1,$91,$C1,$41,$C1,$C1,$91,$41,$C1,$41,$C1
    .byte $C1,$41,$C1,$91,$92,$40,$91,$C1,$C1,$41,$91,$41,$92,$40,$91,$C1
    .byte $C1,$41,$91,$41,$41,$C1,$41,$C1,$C1,$41,$C1,$41,$21,$C1,$21,$51
    .byte $C1,$21,$C1,$51,$21,$C1,$C1,$51,$21,$C1,$C1,$51,$41,$C1,$41,$71
    .byte $41,$C1,$C1,$71,$41,$C1,$41,$C1,$41,$C1,$C1,$71,$91,$91,$91,$C1
    .byte $91,$91,$C1,$91,$91,$C1,$91,$C1,$91,$C1,$91,$91,$41,$C1,$91,$C1
    .byte $41,$C1,$C1,$91,$41,$C1,$41,$C1,$C1,$41,$C1,$91,$FE,$FF
; data region $039D8D-$039D8F (unused): bank 01C $BD8D-$BD8F: address word $BC9F of the loop jump $FE $FF at $BD8B and the $FD end byte at $BD8F, ending the square-1 stream of music $29 at $BC9F that the header $BC94 never starts (channel 0 points to the lone $FF at $BC9E)
    .addr B01C_BC9F             ; BD8D
    .byte $FD
B01C_BD90:
    .byte $EA,$03,$D4,$B1,$17,$72,$E4,$41,$91,$41,$91,$41,$C1,$41,$C1,$41
    .byte $81,$41,$81,$80,$B0,$81,$40,$80,$41,$41,$91,$C1,$41,$C1,$91,$C1
    .byte $41,$E3,$81,$41,$C3,$C1,$E4,$91,$C1,$41,$21,$51,$21,$51,$21,$51
    .byte $21,$51,$C1,$41,$C1,$41,$41,$C1,$C1,$41,$21,$51,$91,$51,$21,$51
    .byte $91,$51,$41,$C1,$41,$C1,$21,$C1,$41,$C1,$92,$40,$91,$C1,$C1,$41
    .byte $91,$41,$92,$40,$91,$C1,$C1,$41,$91,$41,$41,$C1,$41,$C1,$C1,$41
    .byte $C1,$41,$21,$C1,$21,$51,$C1,$21,$C1,$51,$21,$C1,$C1,$51,$21,$C1
    .byte $C1,$51,$41,$C1,$41,$71,$41,$C1,$C1,$71,$41,$C1,$41,$C1,$41,$C1
    .byte $C1,$71,$91,$91,$91,$C1,$91,$91,$C1,$91,$91,$C1,$91,$C1,$91,$C1
    .byte $91,$91,$41,$C1,$91,$C1,$41,$C1,$C1,$91,$41,$C1,$41,$C1,$C1,$41
    .byte $C1,$91,$92,$40,$91,$C1,$C1,$41,$91,$41,$92,$40,$91,$C1,$C1,$41
    .byte $91,$41,$41,$C1,$41,$C1,$C1,$41,$C1,$41,$21,$C1,$21,$51,$C1,$21
    .byte $C1,$51,$21,$C1,$C1,$51,$21,$C1,$C1,$51,$41,$C1,$41,$71,$41,$C1
    .byte $C1,$71,$41,$C1,$41,$C1,$41,$C1,$C1,$71,$91,$91,$91,$C1,$91,$91
    .byte $C1,$91,$91,$C1,$91,$C1,$91,$C1,$91,$91,$41,$C1,$91,$C1,$41,$C1
    .byte $C1,$91,$41,$C1,$41,$C1,$C1,$41,$C1,$91,$FE,$FF
    .addr B01C_BD90             ; BE8C
; data region $039E8E-$039E8E (unused): bank 01C $BE8E-$BE8E: the $FD (call/return) byte after the loop jump $FE $FF $BD90 at $BE8A that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD
B01C_BE8F:
    .byte $EA,$03,$D4,$02,$E3,$41,$C1,$41,$C1,$C1,$41,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$91,$C1,$41,$C1,$91,$C1,$41,$C1,$41
    .byte $C1,$91,$C1,$C1,$41,$21,$C1,$21,$C1,$21,$C1,$C1,$51,$41,$C1,$41
    .byte $41,$41,$C1,$C1,$41,$21,$C1,$21,$21,$21,$C1,$21,$21,$41,$C1,$41
    .byte $C1,$C1,$21,$C1,$41,$41,$C1,$41,$C1,$41,$C1,$91,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$41,$C1,$41,$41,$41,$C1,$41,$41,$21,$C1,$C1
    .byte $21,$21,$C1,$C1,$21,$21,$C1,$C1,$21,$21,$21,$21,$21,$41,$C1,$41
    .byte $41,$41,$C1,$41,$41,$41,$41,$C1,$41,$41,$41,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $41,$41,$C1,$41,$41,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41,$C1,$C1
    .byte $91,$41,$C1,$C1,$91,$41,$41,$91,$C1,$41,$41,$91,$C1,$41,$41,$91
    .byte $C1,$41,$41,$91,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$C1,$21,$C1,$21
    .byte $C1,$51,$C1,$21,$C1,$41,$C1,$41,$C1,$71,$C1,$41,$C1,$41,$C1,$41
    .byte $C1,$71,$C1,$41,$41,$41,$C1,$41,$C1,$91,$C1,$41,$C1,$41,$C1,$41
    .byte $C1,$91,$C1,$C1,$91,$41,$C1,$41,$C1,$C1,$91,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$41,$41,$41,$FE,$FF
    .addr B01C_BE8F             ; BF86
; data region $039F88-$039F88 (unused): bank 01C $BF88-$BF88: the $FD (call/return) byte after the loop jump $FE $FF $BE8F at $BF84 that ends this stream: RunFlowCommand $AB24 jumps to the address when the count byte is $FF, so the driver never reads past it; no pointer or recording reaches it
    .byte $FD,$00,$00,$00,$00,$00,$00,$A0,$00,$D8,$78,$A2,$FF,$9A,$A9,$00
    .byte $8D,$00,$20,$8D,$01,$20,$8D,$05,$20,$8D,$05,$20,$8D,$03,$41,$A9
    .byte $00,$8D,$15,$40,$A9,$C0,$8D,$17,$40,$AD,$02,$20,$30,$FB,$AD,$02
    .byte $20,$10,$FB,$A9,$3F,$8D,$06,$20,$A9,$00,$8D,$06,$20,$A2,$00,$A9
    .byte $0E,$8D,$07,$20,$E8,$D0,$F8,$98,$48,$B9
; data region $039FD2-$039FFC (code): rest of the launcher at $BF8F of bank 01C (the code before it is identified): pushes the six launch bytes $BF89-$BF8E, copies the launch stub $E69E-$E6C9 to $0100 and JMP $0100 (straight-line code); reached by JMP $BF8F in CheckPowerSwitch ($E626) on a short press of the power switch, when bank 01C is mapped at $A000 (the other code banks hold $00 at $BF8F)
    .byte $89,$BF,$48,$B9,$8A,$BF,$48,$B9,$8B,$BF,$48,$B9,$8C,$BF,$48,$B9
    .byte $8D,$BF,$48,$B9,$8E,$BF,$48,$A2,$00,$BD,$9E,$E6,$9D,$00,$01,$E8
    .byte $8A,$18,$69,$9E,$C9,$CA,$D0,$F1,$4C,$00,$01
; data region $039FFD-$039FFF (other): $00 fill after JMP $0100 at $BFFA to the end of bank 01C
    .byte $00,$00,$00
