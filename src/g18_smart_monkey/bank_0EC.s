; Smart Monkey -- bank $0EC, file $1D8000-$1D9FFF, CPU $8000-$9FFF
; code 3465 bytes, CPU data 2169, graphics 0, untouched 4003
.segment "BANK_0EC"

; data region $1D8000-$1D8000 (unused): bank 0EC $8000: bank ID byte ($0C, see $1C2000); nothing reads it
    .byte $0C
StopAllSounds:
; clears the six channel priorities $0507-$050C and $056A, then falls into SilenceSoundChannels
    LDA #$00                    ; 8001
    STX SndPtr                  ; 8003
    TAX                         ; 8005
B0EC_8006:
    STA SndChanSound,X          ; 8006
    INX                         ; 8009
    CPX #$06                    ; 800A
    BCC B0EC_8006               ; 800C
    STA SndFrameDivider         ; 800E
    LDX SndPtr                  ; 8011
SilenceSoundChannels:
; $4015 = $0B/$0F, triangle linear 0, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; 8013
    STA SND_CHN                 ; 8015
    LDA #$00                    ; 8018
    STA TRI_LINEAR              ; 801A
    LDA #$0F                    ; 801D
    STA SND_CHN                 ; 801F
    LDA #$30                    ; 8022
    STA SQ1_VOL                 ; 8024
    JSR ApuWriteDelay           ; 8027
    STA SQ2_VOL                 ; 802A
    JSR ApuWriteDelay           ; 802D
    STA NOISE_VOL               ; 8030
    JSR ApuWriteDelay           ; 8033
    LDA #$7F                    ; 8036
    JSR ApuWriteDelay           ; 8038
    STA SQ1_SWEEP               ; 803B
    JSR ApuWriteDelay           ; 803E
    STA SQ2_SWEEP               ; 8041
    RTS                         ; 8044
StartSound:
; A = sound number ($055E): pointer table at $90CC, sets up each listed channel whose priority $0507,X is not higher
    STA SndCurSound             ; 8045
    CMP #$37                    ; 8048
    BCC B0EC_804F               ; 804A
    JMP PlayDmcSample           ; 804C
B0EC_804F:
    CMP #$28                    ; 804F
    BCC B0EC_8056               ; 8051
    JSR StopAllSounds           ; 8053
B0EC_8056:
    JMP B0EC_8059               ; 8056
B0EC_8059:
    STX SndScratch              ; 8059
    STY SndScratch+1            ; 805B
    LDA SndCurSound             ; 805D
    ASL A                       ; 8060
    TAY                         ; 8061
    LDA B0EC_90CC,Y             ; 8062
    STA SndHeaderPtr            ; 8065
    INY                         ; 8067
    LDA B0EC_90CC,Y             ; 8068
    STA SndHeaderPtr+1          ; 806B
    LDY #$00                    ; 806D
    LDA (SndHeaderPtr),Y        ; 806F
    STA SndTrackCount           ; 8071
B0EC_8073:
    INY                         ; 8073
    LDA (SndHeaderPtr),Y        ; 8074
    TAX                         ; 8076
    LDA SndCurSound             ; 8077
    CMP SndChanSound,X          ; 807A
    BCS B0EC_8084               ; 807D
    INY                         ; 807F
    INY                         ; 8080
    JMP B0EC_80EA               ; 8081
B0EC_8084:
    INY                         ; 8084
    LDA (SndHeaderPtr),Y        ; 8085
    STA SndStreamLo,X           ; 8087
    STA SndTrackPtr             ; 808A
    INY                         ; 808C
    LDA (SndHeaderPtr),Y        ; 808D
    STA SndStreamHi,X           ; 808F
    STA SndTrackPtr+1           ; 8092
    LDA #$00                    ; 8094
    STA SndLoopCount,X          ; 8096
    LDA #$01                    ; 8099
    STA SndNoteTimer,X          ; 809B
    CPX #$03                    ; 809E
    BEQ B0EC_80CE               ; 80A0
    LDA #$F8                    ; 80A2
    STA SndPeriodHiLast,X       ; 80A4
    CPX #$05                    ; 80A7
    BEQ B0EC_80CE               ; 80A9
    LDA #$00                    ; 80AB
    STA SndChanMode,X           ; 80AD
    STA SndVolumeLimit,X        ; 80B0
    STA SndPeriodOffset,X       ; 80B3
    CPX #$04                    ; 80B6
    BEQ B0EC_80CE               ; 80B8
    STA SndTranspose,X          ; 80BA
    CPX #$02                    ; 80BD
    BEQ B0EC_80CE               ; 80BF
    STA SndAltDuty,X            ; 80C1
    LDA #$01                    ; 80C4
    STA SndPitchEnvDelay,X      ; 80C6
    LDA #$80                    ; 80C9
    STA SndEchoMode,X           ; 80CB
B0EC_80CE:
    STY SndPtr                  ; 80CE
    LDY #$00                    ; 80D0
    LDA (SndTrackPtr),Y         ; 80D2
    INY                         ; 80D4
    CMP #$10                    ; 80D5
    BCC B0EC_80DE               ; 80D7
    CPX #$04                    ; 80D9
    BEQ B0EC_80DE               ; 80DB
    DEY                         ; 80DD
B0EC_80DE:
    TYA                         ; 80DE
    STA SndChanFlags,X          ; 80DF
    LDY SndPtr                  ; 80E2
    LDA SndCurSound             ; 80E4
    STA SndChanSound,X          ; 80E7
B0EC_80EA:
    DEC SndTrackCount           ; 80EA
    BMI B0EC_80F1               ; 80EC
    JMP B0EC_8073               ; 80EE
B0EC_80F1:
    LDX SndScratch              ; 80F1
    LDY SndScratch+1            ; 80F3
    RTS                         ; 80F5
ApplySoundMute:
; sound driver, called when the mute request differs from the mute flag (CMP at $815B): A nonzero -> JMP $8013 (silence the APU); zero -> RestoreChannelVolume-style rewrite of channel 0 (JSR $811C, X = Y = 0) if channel 0 has a sound and channel 4 none; stores A in the channel register-offset byte, not in the mute flag
; data region $1D80F6-$1D810C (unused): bank 0EC $80F6-$810C: the sound driver's mute routine at $80F6 up to the opcode of its LDY #$00 (STA $055D / CMP #$00 / BEQ $8100 / JMP $8013 / LDA $050B / BNE $8111 / LDA $0507 / BEQ $8111 / LDX #$00 / LDY #$00 / JSR $811C / RTS; the last 5 bytes are noted at $810D); its only caller is the JSR $80F6 at $8160 in the sound driver's frame-divider entry $8142 (LDA $056A / BEQ / INC ... RTS, then at $8158 the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 0E0-0EF gives $8142 or $8158 (the live driver enters at $8163, the instruction after that JSR), and none gives an address inside the routine (not counted: the byte pairs at 0E3:$8093, 0E3:$8133: in another bank mapped at the same address range, so it cannot point into this bank); the two read flags in the log are the discarded read after the RTS at $80F5 ($80F6) and the discarded read of the page-crossing BNE at $81F0 ($810C, the LDY opcode)
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$13,$80,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0
; data region $1D810D-$1D8111 (unused): bank 0EC $810D-$8111: the end of the driver routine ApplySoundMute ($80F6: operand of LDY #$00, JSR $811C, RTS); its only caller is the JSR $80F6 at $8160 inside the driver entry at $8142 (frame divider, then the mute check), which nothing calls (no JSR/JMP operand, word or immediate pair gives $8142)
    .byte $00,$20,$1C,$81,$60
B0EC_8112:
    LDA #$30                    ; 8112
    STA SQ1_VOL,X               ; 8114
    JSR ApuWriteDelay           ; 8117
    BNE B0EC_812E               ; 811A
RestoreChannelVolume:
; writes volume $30 if the channel is resting or muted ($0513,X & $41, $0569), else RefreshChannelVolume
    LDA SndChanFlags,X          ; 811C
    AND #$41                    ; 811F
    ORA SndMuteFlag             ; 8121
    BNE B0EC_8112               ; 8124
    LDA SndChanVolume,X         ; 8126
    JSR RefreshChannelVolume    ; 8129
    LDX #$00                    ; 812C
B0EC_812E:
    LDA SndPeriodLoLast,X       ; 812E
    STA SQ1_LO,Y                ; 8131
    JSR ApuWriteDelay           ; 8134
    LDA SndPeriodHiLast,X       ; 8137
    ORA #$08                    ; 813A
    STA SQ1_HI,Y                ; 813C
    JMP ApuWriteDelay           ; 813F
; library code that never runs (static decode, see tools/libcode.py)
    LDA SndFrameDivider         ; 8142
    BEQ B0EC_8158               ; 8145
    INC SndFrameDivCount        ; 8147
    LDA SndFrameDivCount        ; 814A
    CMP SndFrameDivider         ; 814D
    BNE B0EC_8158               ; 8150
    LDA #$00                    ; 8152
    STA SndFrameDivCount        ; 8154
    RTS                         ; 8157
B0EC_8158:
    LDA SndMuteRequest          ; 8158
    CMP SndMuteFlag             ; 815B
    BEQ UpdateSoundChannels     ; 815E
    JSR ApplySoundMute          ; 8160
UpdateSoundChannels:
; loops X over six channels (register offset from $8DC7) and runs UpdateSoundChannel for each active one ($0507,X != 0)
    LDX #$00                    ; 8163
    LDY #$00                    ; 8165
B0EC_8167:
    STX SndCurChannel           ; 8167
    STY SndCurRegOffset         ; 816A
    LDA SndChanSound,X          ; 816D
    BEQ B0EC_8175               ; 8170
    JSR UpdateSoundChannel      ; 8172
B0EC_8175:
    INX                         ; 8175
    CPX #$06                    ; 8176
    BEQ B0EC_8181               ; 8178
    LDA B0EC_8DC7,X             ; 817A
    TAY                         ; 817D
    JMP B0EC_8167               ; 817E
B0EC_8181:
    RTS                         ; 8181
UpdateSoundChannel:
; counts down note length $0501,X; at zero reads the channel's data stream ($0525/$052B,X); else steps envelopes
    JSR SelectSoundStubY        ; 8182
    LDA SndMuteFlag             ; 8185
    BEQ B0EC_8191               ; 8188
    LDA SndChanSound,X          ; 818A
    CMP #$27                    ; 818D
    BNE B0EC_8181               ; 818F
B0EC_8191:
    DEC SndNoteTimer,X          ; 8191
    BNE B0EC_81A8               ; 8194
    LDY #$00                    ; 8196
    LDA SndStreamLo,X           ; 8198
    STA SndStreamPtr            ; 819B
    LDA SndStreamHi,X           ; 819D
    STA SndStreamPtr+1          ; 81A0
    LDA SndChanFlags,X          ; 81A2
    JMP RunSoundStream          ; 81A5
B0EC_81A8:
    CPX #$02                    ; 81A8
    BEQ B0EC_821D               ; 81AA
    BCS B0EC_8181               ; 81AC
    LDA SndChanFlags,X          ; 81AE
    AND #$41                    ; 81B1
    BNE B0EC_8181               ; 81B3
    LDA SndEchoMode,X           ; 81B5
    BMI B0EC_81DE               ; 81B8
    LDA SndChanTempo,X          ; 81BA
    STA SndPtr                  ; 81BD
    LDA SndEchoMode,X           ; 81BF
    AND #$10                    ; 81C2
    BEQ B0EC_81CB               ; 81C4
    LDA SndPtr                  ; 81C6
    ASL A                       ; 81C8
    STA SndPtr                  ; 81C9
B0EC_81CB:
    LDA SndNoteTimer,X          ; 81CB
B0EC_81CE:
    SEC                         ; 81CE
    SBC SndPtr                  ; 81CF
    BEQ B0EC_820D               ; 81D1
    BCS B0EC_81CE               ; 81D3
B0EC_81D5:
    LDA SndChanFlags,X          ; 81D5
    AND #$06                    ; 81D8
    CMP #$06                    ; 81DA
    BEQ B0EC_81ED               ; 81DC
B0EC_81DE:
    LDA SndChanMode,X           ; 81DE
    AND #$10                    ; 81E1
    BEQ B0EC_81ED               ; 81E3
    DEC SndPitchEnvDelay,X      ; 81E5
    BNE B0EC_81ED               ; 81E8
    INC SndPitchEnvDelay,X      ; 81EA
B0EC_81ED:
    DEC SndVolEnvDelay,X        ; 81ED
    BNE B0EC_820C               ; 81F0
    INC SndVolEnvDelay,X        ; 81F2
    JSR CheckNoteRelease        ; 81F5
    LDA SndChanFlags,X          ; 81F8
    AND #$06                    ; 81FB
    TAY                         ; 81FD
    LDA B0EC_8DCD,Y             ; 81FE
    STA SndPtr                  ; 8201
    INY                         ; 8203
    LDA B0EC_8DCD,Y             ; 8204
    STA SndPtr+1                ; 8207
    JMP (SndPtr)                ; 8209
B0EC_820C:
    RTS                         ; 820C
B0EC_820D:
    LDA SndNotePeriodLo,X       ; 820D
    STA SndPeriod               ; 8210
    LDA SndNotePeriodHi,X       ; 8212
    STA SndPeriod+1             ; 8215
    JSR StorePeriodHistory      ; 8217
    JMP B0EC_81D5               ; 821A
B0EC_821D:
    INC SndTriangleTick         ; 821D
    LDA SndTriangleTick         ; 8220
    AND #$40                    ; 8223
    BNE B0EC_8248               ; 8225
    LDA SndTriangleTick         ; 8227
    AND #$0F                    ; 822A
    BNE B0EC_8248               ; 822C
    LDA SndNoteLevel,X          ; 822E
    BEQ B0EC_8248               ; 8231
    CMP #$80                    ; 8233
    BCS B0EC_8248               ; 8235
    LDA SndTriLinear            ; 8237
    SEC                         ; 823A
    SBC #$40                    ; 823B
    BCC B0EC_8248               ; 823D
    STA SndTriLinear            ; 823F
; data region $1D8242-$1D8242 (code): bank 0EC $8242: the first byte of STA $4008 after STA SndTriLinear at $823F, in the triangle-release step at $8237 (SndTriLinear - $40, then write it to the triangle linear counter and JSR $8CAB); the BCC at $823D was always taken in the recordings, so this straight-line code never ran
    STA TRI_LINEAR              ; 8242
    JSR ApuWriteDelay           ; 8245
B0EC_8248:
    RTS                         ; 8248
StepVolumeEnvelope:
; reads envelope table $8E45 (index $0597,X, position $059B,X) and writes the volume
    LDA SndVolEnvelope,X        ; 8249
    ASL A                       ; 824C
    TAY                         ; 824D
    LDA B0EC_8E45,Y             ; 824E
    STA SndPtr                  ; 8251
    INY                         ; 8253
    LDA B0EC_8E45,Y             ; 8254
    STA SndPtr+1                ; 8257
B0EC_8259:
    LDA SndVolEnvStep,X         ; 8259
    TAY                         ; 825C
    LDA (SndPtr),Y              ; 825D
    CMP #$FB                    ; 825F
    BCS B0EC_82BE               ; 8261
    CMP #$10                    ; 8263
    BCC B0EC_826E               ; 8265
    LSR A                       ; 8267
    LSR A                       ; 8268
    LSR A                       ; 8269
    LSR A                       ; 826A
    STA SndVolEnvDelay,X        ; 826B
B0EC_826E:
    INC SndVolEnvStep,X         ; 826E
    LDA (SndPtr),Y              ; 8271
    AND #$0F                    ; 8273
    BEQ SetChannelVolume        ; 8275
    SEC                         ; 8277
    SBC SndVolumeDrop,X         ; 8278
    BCC B0EC_8281               ; 827B
    BEQ B0EC_8281               ; 827D
    BNE SetChannelVolume        ; 827F
B0EC_8281:
    LDA #$01                    ; 8281
SetChannelVolume:
; stores A in the channel volume $055B,X, then RefreshChannelVolume
    STA SndChanVolume,X         ; 8283
RefreshChannelVolume:
; volume $055B,X less $056D,X, ORed with duty $0567,X, written to $4000,X unless the channel is taken over
    ORA SndChanVolume,X         ; 8286
    BEQ B0EC_8293               ; 8289
    SEC                         ; 828B
    SBC SndVolumeLimit,X        ; 828C
    BCC B0EC_82B0               ; 828F
    BEQ B0EC_82B0               ; 8291
B0EC_8293:
    STA SndPtr                  ; 8293
    LDA SndChanMode,X           ; 8295
    AND #$20                    ; 8298
    BNE B0EC_82B4               ; 829A
    LDA SndPtr                  ; 829C
    ORA SndChanDuty,X           ; 829E
B0EC_82A1:
    JSR GetChannelRegOffset     ; 82A1
    BCS B0EC_82AC               ; 82A4
    STA SQ1_VOL,X               ; 82A6
    JSR ApuWriteDelay           ; 82A9
B0EC_82AC:
    LDX SndCurChannel           ; 82AC
    RTS                         ; 82AF
B0EC_82B0:
    LDA #$01                    ; 82B0
    BNE B0EC_8293               ; 82B2
B0EC_82B4:
    LDA SndAltDuty,X            ; 82B4
    AND #$F0                    ; 82B7
    ORA SndPtr                  ; 82B9
    JMP B0EC_82A1               ; 82BB
B0EC_82BE:
    CMP #$FE                    ; 82BE
    BEQ B0EC_82D0               ; 82C0
    BCS B0EC_8343               ; 82C2
    INC SndVolEnvStep,X         ; 82C4
    LDA SndVolEnvStep,X         ; 82C7
    STA SndVolEnvLoopStep,X     ; 82CA
    JMP B0EC_8259               ; 82CD
B0EC_82D0:
    INY                         ; 82D0
    INC SndVolEnvLoopCount,X    ; 82D1
    LDA (SndPtr),Y              ; 82D4
    CMP SndVolEnvLoopCount,X    ; 82D6
    BNE B0EC_82EC               ; 82D9
    LDA #$00                    ; 82DB
    STA SndVolEnvLoopCount,X    ; 82DD
    STA SndVolEnvLoopStep,X     ; 82E0
    INC SndVolEnvStep,X         ; 82E3
    INC SndVolEnvStep,X         ; 82E6
    JMP B0EC_8259               ; 82E9
B0EC_82EC:
    LDA SndVolEnvLoopStep,X     ; 82EC
    STA SndVolEnvStep,X         ; 82EF
    JMP B0EC_8259               ; 82F2
B0EC_82F5:
; data region $1D82F5-$1D8308 (code): sound driver code, reached from the jump tables at $8DCD, $8DD5, $8DE1, $89F3 or from decoded driver code by branches and calls
    DEC SndVolEnvStep,X         ; 82F5
    BMI B0EC_8343               ; 82F8
    DEC SndChanVolume,X         ; 82FA
    BMI B0EC_8305               ; 82FD
    LDA SndChanVolume,X         ; 82FF
    JMP SetChannelVolume        ; 8302
B0EC_8305:
    INC SndChanVolume,X         ; 8305
    RTS                         ; 8308
B0EC_8309:
    LDA SndChanFlags,X          ; 8309
    AND #$02                    ; 830C
    BNE B0EC_835A               ; 830E
CheckNoteRelease:
; once the note time $0501,X drops below the release point $05A1,X sets bits 1-2 of $0513,X and may pick a release volume
    LDA SndChanFlags,X          ; 8310
    AND #$06                    ; 8313
    CMP #$06                    ; 8315
    BEQ B0EC_834D               ; 8317
    LDA SndNoteTimer,X          ; 8319
    CMP SndReleaseTime,X        ; 831C
    BCS B0EC_834D               ; 831F
    LDA SndChanFlags,X          ; 8321
    ORA #$06                    ; 8324
    STA SndChanFlags,X          ; 8326
    LDA SndAltDuty,X            ; 8329
    AND #$0C                    ; 832C
    BNE B0EC_834E               ; 832E
    JMP SelectReleaseVolumeFlags; 8330
SelectReleaseVolumeFlags:
; at the release: sets $0572,X bit 5 if bit 1 of $05B9,X is set (twin of SelectNoteVolumeFlags)
    LDA SndAltDuty,X            ; 8333
    AND #$02                    ; 8336
    BEQ B0EC_8342               ; 8338
    LDA SndChanMode,X           ; 833A
    ORA #$20                    ; 833D
    STA SndChanMode,X           ; 833F
B0EC_8342:
    RTS                         ; 8342
B0EC_8343:
    LDA SndChanFlags,X          ; 8343
    ORA #$04                    ; 8346
    AND #$FD                    ; 8348
    STA SndChanFlags,X          ; 834A
B0EC_834D:
    RTS                         ; 834D
B0EC_834E:
    LSR A                       ; 834E
    LSR A                       ; 834F
    STA SndPtr                  ; 8350
    JSR SelectReleaseVolumeFlags; 8352
    LDA SndPtr                  ; 8355
    JMP SetChannelVolume        ; 8357
B0EC_835A:
    LDA SndEchoMode,X           ; 835A
    BMI B0EC_8389               ; 835D
    STY SndPtr                  ; 835F
    LDA SndEchoMode,X           ; 8361
    AND #$0F                    ; 8364
    STA SndScratch              ; 8366
    LDA SndPeriodHistIndex,X    ; 8368
    SEC                         ; 836B
    SBC #$01                    ; 836C
    AND #$03                    ; 836E
    SEC                         ; 8370
    SBC SndScratch              ; 8371
    AND #$03                    ; 8373
    CPX #$01                    ; 8375
    BNE B0EC_837B               ; 8377
    ORA #$04                    ; 8379
B0EC_837B:
    TAY                         ; 837B
    LDA SndPeriodHistLo,Y       ; 837C
    STA SndPeriod               ; 837F
    LDA SndPeriodHistHi,Y       ; 8381
    STA SndPeriod+1             ; 8384
    JSR WritePeriodRegisters    ; 8386
B0EC_8389:
    LDA SndAltDuty,X            ; 8389
    AND #$0C                    ; 838C
    BNE B0EC_834D               ; 838E
    LDA SndVolEnvelope,X        ; 8390
    BMI B0EC_83BA               ; 8393
    LDA SndVolEnvStep,X         ; 8395
    BMI B0EC_83BA               ; 8398
    DEC SndFadeTimer,X          ; 839A
    BEQ B0EC_83A2               ; 839D
    JMP StepVolumeEnvelope      ; 839F
B0EC_83A2:
    INC SndVolumeDrop,X         ; 83A2
    LDA SndVolumeDrop,X         ; 83A5
    CMP #$10                    ; 83A8
    BCC B0EC_83B1               ; 83AA
    LDA #$0F                    ; 83AC
    STA SndVolumeDrop,X         ; 83AE
B0EC_83B1:
    LDA SndFadeRate,X           ; 83B1
    STA SndFadeTimer,X          ; 83B4
    JMP StepVolumeEnvelope      ; 83B7
B0EC_83BA:
    DEC SndFadeTimer,X          ; 83BA
    BNE B0EC_834D               ; 83BD
    LDA SndFadeRate,X           ; 83BF
    STA SndFadeTimer,X          ; 83C2
    DEC SndChanVolume,X         ; 83C5
    BMI B0EC_83D3               ; 83C8
    LDA #$01                    ; 83CA
    CMP SndChanVolume,X         ; 83CC
    BEQ B0EC_83D3               ; 83CF
    BCS B0EC_83D9               ; 83D1
B0EC_83D3:
    LDA SndChanVolume,X         ; 83D3
    JMP RefreshChannelVolume    ; 83D6
B0EC_83D9:
    INC SndChanVolume,X         ; 83D9
    RTS                         ; 83DC
UpdatePitchEnvelope:
; pitch envelope $05B1,X (table $8E45) at step $05B3,X, scaled by $05AF,X, added to or subtracted from the period $0591/$0594
    LDA SndPitchEnvelope,X      ; 83DD
    ASL A                       ; 83E0
    TAY                         ; 83E1
    LDA B0EC_8E45,Y             ; 83E2
    STA SndPtr                  ; 83E5
    INY                         ; 83E7
    LDA B0EC_8E45,Y             ; 83E8
    STA SndPtr+1                ; 83EB
    LDA SndPitchEnvStep,X       ; 83ED
    TAY                         ; 83F0
    LDA (SndPtr),Y              ; 83F1
    CMP #$FB                    ; 83F3
    BCS B0EC_8469               ; 83F5
    CMP #$10                    ; 83F7
    BCC B0EC_8402               ; 83F9
    LSR A                       ; 83FB
    LSR A                       ; 83FC
    LSR A                       ; 83FD
    LSR A                       ; 83FE
    STA SndPitchEnvDelay,X      ; 83FF
B0EC_8402:
    INC SndPitchEnvStep,X       ; 8402
    LDA (SndPtr),Y              ; 8405
    AND #$0F                    ; 8407
    STA SndPtr                  ; 8409
    CMP #$08                    ; 840B
    BCS B0EC_8416               ; 840D
    JSR ScalePitchStep          ; 840F
    JSR AddPitchStep            ; 8412
    RTS                         ; 8415
B0EC_8416:
    LDA #$10                    ; 8416
    SEC                         ; 8418
    SBC SndPtr                  ; 8419
    STA SndPtr                  ; 841B
    JSR ScalePitchStep          ; 841D
    JSR SubtractPitchStep       ; 8420
    RTS                         ; 8423
ScalePitchStep:
; $F2 = $F2 times $05AF,X
    LDA SndPitchEnvScale,X      ; 8424
    TAX                         ; 8427
    LDA SndPtr                  ; 8428
B0EC_842A:
    DEX                         ; 842A
    BEQ B0EC_8433               ; 842B
    CLC                         ; 842D
    ADC SndPtr                  ; 842E
    JMP B0EC_842A               ; 8430
B0EC_8433:
    LDX SndCurChannel           ; 8433
    STA SndPtr                  ; 8436
    RTS                         ; 8438
AddPitchStep:
; $FC/$FD = period $0591/$0594,X + A
    CLC                         ; 8439
    ADC SndNotePeriodLo,X       ; 843A
    STA SndPeriod               ; 843D
    BCC B0EC_8449               ; 843F
    LDA SndNotePeriodHi,X       ; 8441
    STA SndPeriod+1             ; 8444
    INC SndPeriod+1             ; 8446
    RTS                         ; 8448
B0EC_8449:
    LDA SndNotePeriodHi,X       ; 8449
    STA SndPeriod+1             ; 844C
    RTS                         ; 844E
SubtractPitchStep:
; $FC/$FD = period $0591/$0594,X - $F2
    LDA SndNotePeriodLo,X       ; 844F
    SEC                         ; 8452
    SBC SndPtr                  ; 8453
    BCS B0EC_8461               ; 8455
    STA SndPeriod               ; 8457
    LDA SndNotePeriodHi,X       ; 8459
    STA SndPeriod+1             ; 845C
    DEC SndPeriod+1             ; 845E
    RTS                         ; 8460
B0EC_8461:
    STA SndPeriod               ; 8461
    LDA SndNotePeriodHi,X       ; 8463
    STA SndPeriod+1             ; 8466
    RTS                         ; 8468
B0EC_8469:
    CMP #$FE                    ; 8469
    BEQ B0EC_847B               ; 846B
    BCS B0EC_84A0               ; 846D
    INC SndPitchEnvStep,X       ; 846F
    LDA SndPitchEnvStep,X       ; 8472
    STA SndPitchEnvLoopStep,X   ; 8475
    JMP UpdatePitchEnvelope     ; 8478
B0EC_847B:
    INY                         ; 847B
    INC SndPitchEnvLoopCount,X  ; 847C
    LDA (SndPtr),Y              ; 847F
    CMP SndPitchEnvLoopCount,X  ; 8481
    BNE B0EC_8497               ; 8484
    LDA #$00                    ; 8486
    STA SndPitchEnvLoopCount,X  ; 8488
    STA SndPitchEnvLoopStep,X   ; 848B
    INC SndPitchEnvStep,X       ; 848E
    INC SndPitchEnvStep,X       ; 8491
    JMP UpdatePitchEnvelope     ; 8494
B0EC_8497:
    LDA SndPitchEnvLoopStep,X   ; 8497
    STA SndPitchEnvStep,X       ; 849A
    JMP UpdatePitchEnvelope     ; 849D
B0EC_84A0:
    LDA #$FF                    ; 84A0
    STA SndPitchEnvDelay,X      ; 84A2
    RTS                         ; 84A5
RunSoundStream:
; sound driver: bit 0 of the channel flags (in A) picks ParseCommandsFormat1 or ParseCommandsFormat0 for the data at ($F0),Y (same code as RunSoundStream in the menu and other games)
    LSR A                       ; 84A6
    BCC ParseCommandsFormat0    ; 84A7
    JMP ParseCommandsFormat1    ; 84A9
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a four-word pointer table, other bytes are notes (StartNote); the noise channel has its own $Dx/$Ex/$Fx decoding (same code as ParseCommandsFormat0 in other games)
    LDA SndCurChannel           ; 84AC
    CMP #$03                    ; 84AF
    BEQ B0EC_84D9               ; 84B1
    LDA (SndStreamPtr),Y        ; 84B3
    AND #$F0                    ; 84B5
    CMP #$C0                    ; 84B7
    BCS B0EC_84BE               ; 84B9
    JMP StartNote               ; 84BB
B0EC_84BE:
    AND #$30                    ; 84BE
    LSR A                       ; 84C0
    LSR A                       ; 84C1
    LSR A                       ; 84C2
    TAX                         ; 84C3
    LDA B0EC_8DE1,X             ; 84C4
    STA SndPtr                  ; 84C7
    INX                         ; 84C9
    LDA B0EC_8DE1,X             ; 84CA
    STA SndPtr+1                ; 84CD
    LDX SndCurChannel           ; 84CF
    LDA (SndStreamPtr),Y        ; 84D2
    AND #$0F                    ; 84D4
    JMP (SndPtr)                ; 84D6
B0EC_84D9:
    LDA (SndStreamPtr),Y        ; 84D9
    AND #$F0                    ; 84DB
    CMP #$F0                    ; 84DD
    BNE B0EC_84EF               ; 84DF
    LDA (SndStreamPtr),Y        ; 84E1
    AND #$0F                    ; 84E3
    CMP #$0B                    ; 84E5
    BCS B0EC_84EC               ; 84E7
    JMP SetNoteLengthFromStream ; 84E9
B0EC_84EC:
    JMP RunStreamControl        ; 84EC
B0EC_84EF:
    CMP #$E0                    ; 84EF
    BEQ B0EC_8535               ; 84F1
    CMP #$D0                    ; 84F3
    BEQ B0EC_84FA               ; 84F5
    JMP SetNoteLengthFromStream ; 84F7
B0EC_84FA:
    LDA (SndStreamPtr),Y        ; 84FA
    AND #$0F                    ; 84FC
    STA SndChanTempo,X          ; 84FE
    LDA SndChanFlags,X          ; 8501
    AND #$7F                    ; 8504
    STA SndChanFlags,X          ; 8506
    INY                         ; 8509
    JMP B0EC_84D9               ; 850A
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly
    LDA (SndStreamPtr),Y        ; 850D
    LSR A                       ; 850F
    .byte $4A
; data region $1D8511-$1D8534 (code): code that decoded code at $850F (bank 0EC) branches, falls or calls into; not decoded by disasm.py
    LSR A                       ; 8511
    LSR A                       ; 8512
    CMP #$0F                    ; 8513
    BNE B0EC_851D               ; 8515
    LDA #$0F                    ; 8517
    STA SND_CHN                 ; 8519
    RTS                         ; 851C
B0EC_851D:
    CMP #$0C                    ; 851D
    BNE B0EC_8522               ; 851F
    RTS                         ; 8521
B0EC_8522:
    TAX                         ; 8522
    LDA SndChanFlags+3          ; 8523
    BMI B0EC_8560               ; 8526
    LDA B0EC_8DBB,X             ; 8528
    LDX SndCurChannel           ; 852B
    CMP #$37                    ; 852E
    BCS PlayDmcSample           ; 8530
    JMP PlayDrumSound           ; 8532
B0EC_8535:
    LDA SndChanFlags,X          ; 8535
    ORA #$80                    ; 8538
    STA SndChanFlags,X          ; 853A
    LDA (SndStreamPtr),Y        ; 853D
    AND #$0F                    ; 853F
    CMP #$04                    ; 8541
    BNE B0EC_854E               ; 8543
    LDA #$03                    ; 8545
    STA SndDrumKitOffset        ; 8547
B0EC_854A:
    INY                         ; 854A
    JMP B0EC_84D9               ; 854B
B0EC_854E:
    CMP #$03                    ; 854E
    BNE B0EC_8557               ; 8550
    LDA #$0F                    ; 8552
    STA SndDrumKitOffset        ; 8554
B0EC_8557:
    BNE B0EC_854A               ; 8557
    LDA #$1B                    ; 8559
    STA SndDrumKitOffset        ; 855B
    BNE B0EC_854A               ; 855E
B0EC_8560:
    TXA                         ; 8560
    CLC                         ; 8561
    ADC SndDrumKitOffset        ; 8562
    BNE B0EC_8570               ; 8565
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3
    SEC                         ; 8567
    SBC #$35                    ; 8568
    STA SndCurSound             ; 856A
    LDA SndCurSound             ; 856D
B0EC_8570:
    ASL A                       ; 8570
    ASL A                       ; 8571
    TAX                         ; 8572
    LDA #$0F                    ; 8573
    STA SND_CHN                 ; 8575
    LDA B0EC_900F,X             ; 8578
    STA DMC_FREQ                ; 857B
    LDA B0EC_9010,X             ; 857E
    STA DMC_RAW                 ; 8581
    LDA B0EC_9011,X             ; 8584
    STA DMC_START               ; 8587
    LDA B0EC_9012,X             ; 858A
    STA DMC_LEN                 ; 858D
    LDA #$1F                    ; 8590
    STA SND_CHN                 ; 8592
    LDX #$03                    ; 8595
    RTS                         ; 8597
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA note lengths, $FB-$FF flow commands (RunStreamControl), high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games)
    LDA (SndStreamPtr),Y        ; 8598
    CMP #$E6                    ; 859A
    BCS B0EC_85A1               ; 859C
    JMP B0EC_85B6               ; 859E
B0EC_85A1:
    CMP #$F0                    ; 85A1
    BCC B0EC_85B2               ; 85A3
    AND #$0F                    ; 85A5
    CMP #$0B                    ; 85A7
    BCC B0EC_85AE               ; 85A9
    JMP RunStreamControl        ; 85AB
B0EC_85AE:
    LDA (SndStreamPtr),Y        ; 85AE
    BNE B0EC_85B6               ; 85B0
B0EC_85B2:
    CPX #$05                    ; 85B2
    BEQ B0EC_85B6               ; 85B4
B0EC_85B6:
    AND #$F0                    ; 85B6
    CMP #$00                    ; 85B8
    BNE B0EC_862F               ; 85BA
    LDA (SndStreamPtr),Y        ; 85BC
    AND #$0F                    ; 85BE
    BNE B0EC_85C5               ; 85C0
    JMP B0EC_862F               ; 85C2
B0EC_85C5:
    STA SndChanTempo,X          ; 85C5
    LDA SndChanFlags,X          ; 85C8
    AND #$F9                    ; 85CB
    STA SndChanFlags,X          ; 85CD
    INY                         ; 85D0
    LDA (SndStreamPtr),Y        ; 85D1
    CPX #$02                    ; 85D3
    BEQ B0EC_861D               ; 85D5
    CPX #$05                    ; 85D7
    BNE B0EC_85E3               ; 85D9
    LDA #$30                    ; 85DB
    STA SndChanDuty,X           ; 85DD
    JMP B0EC_8627               ; 85E0
B0EC_85E3:
    STA SndChanDuty,X           ; 85E3
    INY                         ; 85E6
    LDA (SndStreamPtr),Y        ; 85E7
    CMP #$88                    ; 85E9
    BEQ B0EC_8610               ; 85EB
    LDA SndChanFlags,X          ; 85ED
    ORA #$80                    ; 85F0
    STA SndChanFlags,X          ; 85F2
    LDA (SndStreamPtr),Y        ; 85F5
B0EC_85F7:
    CPX #$04                    ; 85F7
    BNE B0EC_85FE               ; 85F9
    STA SndSweepCh4             ; 85FB
B0EC_85FE:
    JSR GetChannelRegOffset     ; 85FE
    BCS B0EC_8609               ; 8601
    STA SQ1_SWEEP,X             ; 8603
    JSR ApuWriteDelay           ; 8606
B0EC_8609:
    LDX SndCurChannel           ; 8609
    INY                         ; 860C
B0EC_860D:
    JMP ParseCommandsFormat1    ; 860D
B0EC_8610:
    LDA SndChanFlags,X          ; 8610
    AND #$7F                    ; 8613
    STA SndChanFlags,X          ; 8615
    LDA #$7F                    ; 8618
    JMP B0EC_85F7               ; 861A
B0EC_861D:
    STA TRI_LINEAR              ; 861D
    JSR ApuWriteDelay           ; 8620
    INY                         ; 8623
    JMP ParseCommandsFormat1    ; 8624
B0EC_8627:
    CMP #$00                    ; 8627
    BNE B0EC_860D               ; 8629
    INY                         ; 862B
    JMP ParseCommandsFormat1    ; 862C
B0EC_862F:
    CPX #$05                    ; 862F
    BNE B0EC_863A               ; 8631
    LDA (SndStreamPtr),Y        ; 8633
    CMP #$10                    ; 8635
    BNE B0EC_863A               ; 8637
    INY                         ; 8639
B0EC_863A:
    LDA SndChanTempo,X          ; 863A
    STA SndNoteTimer,X          ; 863D
    LDA (SndStreamPtr),Y        ; 8640
    CPX #$02                    ; 8642
    BEQ B0EC_8669               ; 8644
    LSR A                       ; 8646
    LSR A                       ; 8647
    LSR A                       ; 8648
    LSR A                       ; 8649
    STA SndNoteLevel,X          ; 864A
    CPX #$05                    ; 864D
    BEQ B0EC_865B               ; 864F
    LDA SndChanDuty,X           ; 8651
    AND #$10                    ; 8654
    BEQ B0EC_8685               ; 8656
    LDA SndNoteLevel,X          ; 8658
B0EC_865B:
    ORA SndChanDuty,X           ; 865B
B0EC_865E:
    JSR GetChannelRegOffset     ; 865E
    BCS B0EC_8669               ; 8661
    STA SQ1_VOL,X               ; 8663
    JSR ApuWriteDelay           ; 8666
B0EC_8669:
    LDX SndCurChannel           ; 8669
    LDA (SndStreamPtr),Y        ; 866C
    AND #$0F                    ; 866E
    CPX #$05                    ; 8670
    BEQ B0EC_867D               ; 8672
    STA SndPeriod+1             ; 8674
    LDA (SndStreamPtr),Y        ; 8676
    BEQ B0EC_867D               ; 8678
    INY                         ; 867A
    LDA (SndStreamPtr),Y        ; 867B
B0EC_867D:
    STA SndPeriod               ; 867D
    JSR WriteChannelPeriod      ; 867F
    JMP AdvanceChannelPointer   ; 8682
B0EC_8685:
    LDA SndChanDuty,X           ; 8685
    JMP B0EC_865E               ; 8688
B0EC_868B:
    LDA (SndStreamPtr),Y        ; 868B
    AND #$0F                    ; 868D
    TAX                         ; 868F
    INX                         ; 8690
    LDA #$00                    ; 8691
    STA SndTriangleTick         ; 8693
    LDA SndNoteLevel+2          ; 8696
    STA SndPtr                  ; 8699
    BEQ B0EC_86B4               ; 869B
    CMP #$80                    ; 869D
    BCS B0EC_86CB               ; 869F
    INC SndPtr                  ; 86A1
    LDA SndPtr                  ; 86A3
B0EC_86A5:
    DEX                         ; 86A5
    BEQ B0EC_86B0               ; 86A6
    CLC                         ; 86A8
    ADC SndPtr                  ; 86A9
    BCS B0EC_86B4               ; 86AB
    JMP B0EC_86A5               ; 86AD
B0EC_86B0:
    CMP #$80                    ; 86B0
    BCC B0EC_86B6               ; 86B2
B0EC_86B4:
    LDA #$90                    ; 86B4
B0EC_86B6:
    STA TRI_LINEAR              ; 86B6
    JSR ApuWriteDelay           ; 86B9
    STA SndTriLinear            ; 86BC
    LDX SndCurChannel           ; 86BF
    LDA SndChanMode,X           ; 86C2
    BPL B0EC_86C8               ; 86C5
    RTS                         ; 86C7
B0EC_86C8:
    JMP B0EC_8769               ; 86C8
B0EC_86CB:
    SEC                         ; 86CB
    SBC #$80                    ; 86CC
    JMP B0EC_86B6               ; 86CE
B0EC_86D1:
    LDA #$01                    ; 86D1
    STA SndVolEnvDelay,X        ; 86D3
    LDA SndNoteLevel,X          ; 86D6
    JSR SetChannelVolume        ; 86D9
    LDA SndVolEnvelope,X        ; 86DC
    AND #$0F                    ; 86DF
    STA SndVolEnvStep,X         ; 86E1
    LDA SndChanFlags,X          ; 86E4
    AND #$BB                    ; 86E7
    ORA #$02                    ; 86E9
    STA SndChanFlags,X          ; 86EB
    LDA SndChanMode,X           ; 86EE
    AND #$DF                    ; 86F1
    STA SndChanMode,X           ; 86F3
    JMP B0EC_8769               ; 86F6
SelectNoteVolumeFlags:
; at a note start: channel flag $0572 bit 5 (RefreshChannelVolume then takes the high nibble of $05B9 instead of $0567) = bit 0 of $05B9
    LDA SndChanMode,X           ; 86F9
    AND #$DF                    ; 86FC
    STA SndChanMode,X           ; 86FE
    LDA SndAltDuty,X            ; 8701
    LSR A                       ; 8704
    BCC B0EC_870F               ; 8705
    LDA SndChanMode,X           ; 8707
    ORA #$20                    ; 870A
    STA SndChanMode,X           ; 870C
B0EC_870F:
    RTS                         ; 870F
B0EC_8710:
    AND #$7F                    ; 8710
    STA SndScratch              ; 8712
    TXA                         ; 8714
    SEC                         ; 8715
    SBC SndScratch              ; 8716
    BCS B0EC_8782               ; 8718
    SEC                         ; 871A
    SBC #$E8                    ; 871B
    TAX                         ; 871D
    LDA B0EC_8DE9,X             ; 871E
    STA SndPeriod               ; 8721
    INX                         ; 8723
    LDA B0EC_8DE9,X             ; 8724
    STA SndPeriod+1             ; 8727
    JMP B0EC_878E               ; 8729
StartNote:
; sound driver: note byte: SetNoteLengthFromStream; the triangle channel (2) goes to its own path, else SelectNoteVolumeFlags and the envelopes restart; then the period (same code as StartNote in other games)
    JSR SetNoteLengthFromStream ; 872C
    CPX #$02                    ; 872F
    BNE B0EC_8736               ; 8731
    JMP B0EC_868B               ; 8733
B0EC_8736:
    JSR SelectNoteVolumeFlags   ; 8736
    LDA SndVolEnvelope,X        ; 8739
    BMI B0EC_86D1               ; 873C
    LDA #$00                    ; 873E
    STA SndVolumeDrop,X         ; 8740
    STA SndVolEnvStep,X         ; 8743
    STA SndVolEnvLoopStep,X     ; 8746
    STA SndVolEnvLoopCount,X    ; 8749
    STA SndVolEnvDelay,X        ; 874C
    INC SndVolEnvDelay,X        ; 874F
    STY SndScratch              ; 8752
    JSR StepVolumeEnvelope      ; 8754
    LDY SndScratch              ; 8757
    LDA SndChanFlags,X          ; 8759
    AND #$B9                    ; 875C
    STA SndChanFlags,X          ; 875E
    LDA SndChanMode,X           ; 8761
    AND #$DF                    ; 8764
    STA SndChanMode,X           ; 8766
B0EC_8769:
    LDA (SndStreamPtr),Y        ; 8769
    AND #$F0                    ; 876B
    LSR A                       ; 876D
    LSR A                       ; 876E
    LSR A                       ; 876F
    TAX                         ; 8770
    TYA                         ; 8771
    PHA                         ; 8772
    LDY SndCurChannel           ; 8773
    LDA SndTranspose,Y          ; 8776
    BEQ B0EC_8783               ; 8779
    BMI B0EC_8710               ; 877B
    TXA                         ; 877D
    CLC                         ; 877E
    ADC SndTranspose,Y          ; 877F
B0EC_8782:
    TAX                         ; 8782
B0EC_8783:
    LDA B0EC_8E01,X             ; 8783
    STA SndPeriod               ; 8786
    INX                         ; 8788
    LDA B0EC_8E01,X             ; 8789
    STA SndPeriod+1             ; 878C
B0EC_878E:
    PLA                         ; 878E
    TAY                         ; 878F
    LDX SndCurChannel           ; 8790
    LDA SndOctave,X             ; 8793
    TAX                         ; 8796
B0EC_8797:
    CPX #$05                    ; 8797
    BEQ B0EC_87A2               ; 8799
    LSR SndPeriod+1             ; 879B
    ROR SndPeriod               ; 879D
    INX                         ; 879F
    BNE B0EC_8797               ; 87A0
B0EC_87A2:
    LDX SndCurChannel           ; 87A2
    LDA SndPeriod               ; 87A5
    STA SndNotePeriodLo,X       ; 87A7
    LDA SndPeriod+1             ; 87AA
    STA SndNotePeriodHi,X       ; 87AC
    CPX #$02                    ; 87AF
    BEQ B0EC_87CE               ; 87B1
    LDA SndEchoMode,X           ; 87B3
    BMI B0EC_87BB               ; 87B6
    JSR StorePeriodHistory      ; 87B8
B0EC_87BB:
    LDA SndChanMode,X           ; 87BB
    AND #$10                    ; 87BE
    BEQ B0EC_87CE               ; 87C0
    LDA SndPitchEnvDelaySet,X   ; 87C2
    BNE B0EC_87CE               ; 87C5
    TYA                         ; 87C7
    PHA                         ; 87C8
    JSR UpdatePitchEnvelope     ; 87C9
    PLA                         ; 87CC
    TAY                         ; 87CD
B0EC_87CE:
    JSR WriteChannelPeriod      ; 87CE
    JMP AdvanceChannelPointer   ; 87D1
WriteChannelPeriod:
; writes the period in $FC/$FD to $4002/$4003 of the channel (via GetChannelRegOffset)
    CPX #$05                    ; 87D4
    BEQ WritePeriodRegisters    ; 87D6
    JSR ApplyPeriodOffset       ; 87D8
    CPX #$02                    ; 87DB
    BEQ WritePeriodRegisters    ; 87DD
    LDA SndChanMode,X           ; 87DF
    AND #$10                    ; 87E2
    BEQ B0EC_87EE               ; 87E4
    LDA SndPitchEnvDelay,X      ; 87E6
    CMP #$FF                    ; 87E9
    BNE B0EC_87EE               ; 87EB
    RTS                         ; 87ED
B0EC_87EE:
    LDA SndPeriod+1             ; 87EE
    CMP SndPeriodHiLast,X       ; 87F0
    BNE B0EC_8807               ; 87F3
    LDA SndChanFlags,X          ; 87F5
    AND #$81                    ; 87F8
    CMP #$81                    ; 87FA
    BEQ WritePeriodRegisters    ; 87FC
    LDA SndChanDuty,X           ; 87FE
    AND #$10                    ; 8801
    BNE B0EC_8817               ; 8803
WritePeriodRegisters:
; entry inside the period writer that skips the change test: $FD (| $08) to SQ1_HI and $FC to SQ1_LO of the channel; used to replay a period from the history ring
    LDA SndPeriod+1             ; 8805
B0EC_8807:
    STA SndPeriodHiLast,X       ; 8807
    ORA #$08                    ; 880A
    JSR GetChannelRegOffset     ; 880C
    BCS B0EC_8817               ; 880F
    STA SQ1_HI,X                ; 8811
    JSR ApuWriteDelay           ; 8814
B0EC_8817:
    LDA SndPeriod               ; 8817
    LDX SndCurChannel           ; 8819
    CPX #$02                    ; 881C
    BCS B0EC_8823               ; 881E
    STA SndPeriodLoLast,X       ; 8820
B0EC_8823:
    JSR GetChannelRegOffset     ; 8823
    BCS B0EC_882E               ; 8826
    STA SQ1_LO,X                ; 8828
    JSR ApuWriteDelay           ; 882B
B0EC_882E:
    LDX SndCurChannel           ; 882E
    RTS                         ; 8831
StorePeriodHistory:
; $FC/$FD into a 4-entry ring at $05C1/$05C9 (index $05BD,X; channel 1 uses the second half)
    STY SndPtr                  ; 8832
    LDA SndPeriodHistIndex,X    ; 8834
    CPX #$01                    ; 8837
    BNE B0EC_883D               ; 8839
    ORA #$04                    ; 883B
B0EC_883D:
    TAY                         ; 883D
    LDA SndPeriod+1             ; 883E
    STA SndPeriodHistHi,Y       ; 8840
    LDA SndPeriod               ; 8843
    STA SndPeriodHistLo,Y       ; 8845
    LDA SndEchoMode,X           ; 8848
    AND #$40                    ; 884B
    BEQ B0EC_886A               ; 884D
    LDA SndEchoMode,X           ; 884F
    AND #$BF                    ; 8852
    STA SndEchoMode,X           ; 8854
    LDA #$03                    ; 8857
    STA SndScratch              ; 8859
B0EC_885B:
    INY                         ; 885B
    LDA SndPeriod+1             ; 885C
    STA SndPeriodHistHi,Y       ; 885E
    LDA SndPeriod               ; 8861
    STA SndPeriodHistLo,Y       ; 8863
    DEC SndScratch              ; 8866
    BNE B0EC_885B               ; 8868
B0EC_886A:
    LDY SndPtr                  ; 886A
    INC SndPeriodHistIndex,X    ; 886C
    LDA SndPeriodHistIndex,X    ; 886F
    AND #$03                    ; 8872
    STA SndPeriodHistIndex,X    ; 8874
    RTS                         ; 8877
ApplyPeriodOffset:
; adds the channel's pitch offset $0586,X to the period in $FC/$FD
    LDA SndPeriodOffset,X       ; 8878
    STA SndPtr                  ; 887B
    BEQ B0EC_8890               ; 887D
    BPL B0EC_8891               ; 887F
    AND #$7F                    ; 8881
    STA SndPtr                  ; 8883
    LDA SndPeriod               ; 8885
    CLC                         ; 8887
    ADC SndPtr                  ; 8888
    STA SndPeriod               ; 888A
    BCC B0EC_8890               ; 888C
    INC SndPeriod+1             ; 888E
B0EC_8890:
    RTS                         ; 8890
B0EC_8891:
    LDA SndPeriod               ; 8891
    SEC                         ; 8893
    SBC SndPtr                  ; 8894
    STA SndPeriod               ; 8896
    BCS B0EC_889C               ; 8898
    DEC SndPeriod+1             ; 889A
B0EC_889C:
    RTS                         ; 889C
B0EC_889D:
    JSR AdvanceChannelPointer   ; 889D
    DEY                         ; 88A0
    JMP PlayDrumNote            ; 88A1
SetNoteLengthFromStream:
; low nibble of the data byte at ($F0),Y, then SetNoteLength
    LDA (SndStreamPtr),Y        ; 88A4
    AND #$0F                    ; 88A6
SetNoteLength:
; note length $0501,X = A times the channel tempo $050D,X; sets the release point $05A1,X
    STA SndPtr                  ; 88A8
    BEQ B0EC_88B9               ; 88AA
    LDA SndChanTempo,X          ; 88AC
B0EC_88AF:
    CLC                         ; 88AF
    ADC SndChanTempo,X          ; 88B0
    DEC SndPtr                  ; 88B3
    BNE B0EC_88AF               ; 88B5
    BEQ B0EC_88BC               ; 88B7
B0EC_88B9:
    LDA SndChanTempo,X          ; 88B9
B0EC_88BC:
    STA SndNoteTimer,X          ; 88BC
    CPX #$02                    ; 88BF
    BCS B0EC_88DE               ; 88C1
    LDA SndChanMode,X           ; 88C3
    AND #$10                    ; 88C6
    BEQ B0EC_88DE               ; 88C8
    LDA SndPitchEnvDelaySet,X   ; 88CA
    STA SndPitchEnvDelay,X      ; 88CD
    INC SndPitchEnvDelay,X      ; 88D0
    LDA #$00                    ; 88D3
    STA SndPitchEnvStep,X       ; 88D5
    STA SndPitchEnvLoopCount,X  ; 88D8
    STA SndPitchEnvLoopStep,X   ; 88DB
B0EC_88DE:
    CPX #$02                    ; 88DE
    BEQ B0EC_88F4               ; 88E0
    CPX #$03                    ; 88E2
    BEQ B0EC_889D               ; 88E4
    LDA SndReleaseFraction,X    ; 88E6
    JSR ScaleNoteLength         ; 88E9
    STA SndReleaseTime,X        ; 88EC
    LDA #$01                    ; 88EF
    STA SndFadeTimer,X          ; 88F1
B0EC_88F4:
    RTS                         ; 88F4
ScaleNoteLength:
; ($0501,X * (A & $0F)) / 16 into A
    AND #$0F                    ; 88F5
    STA SndPtr                  ; 88F7
    LDA #$00                    ; 88F9
    STA SndScratch              ; 88FB
    STA SndScratch+1            ; 88FD
B0EC_88FF:
    DEC SndPtr                  ; 88FF
    BMI B0EC_8911               ; 8901
    CLC                         ; 8903
    LDA SndNoteTimer,X          ; 8904
    ADC SndScratch              ; 8907
    STA SndScratch              ; 8909
    BCC B0EC_88FF               ; 890B
    INC SndScratch+1            ; 890D
    BNE B0EC_88FF               ; 890F
B0EC_8911:
    ASL A                       ; 8911
    ROL SndScratch+1            ; 8912
    ASL A                       ; 8914
    ROL SndScratch+1            ; 8915
    ASL A                       ; 8917
    ROL SndScratch+1            ; 8918
    ASL A                       ; 891A
    ROL SndScratch+1            ; 891B
    LDA SndScratch+1            ; 891D
    RTS                         ; 891F
GetChannelRegOffset:
; X = APU register offset of channel X (table $8DC7); carry set if channel 0 is overridden ($050B != 0)
    PHA                         ; 8920
    CPX #$00                    ; 8921
    BEQ B0EC_892C               ; 8923
B0EC_8925:
    CLC                         ; 8925
B0EC_8926:
    LDA B0EC_8DC7,X             ; 8926
    TAX                         ; 8929
    PLA                         ; 892A
    RTS                         ; 892B
B0EC_892C:
    LDA SndChanSound+4          ; 892C
    BEQ B0EC_8925               ; 892F
    SEC                         ; 8931
    BNE B0EC_8926               ; 8932
B0EC_8934:
    JSR SetNoteLength           ; 8934
    LDA #$00                    ; 8937
    CPX #$02                    ; 8939
    BNE B0EC_8943               ; 893B
    JSR SilenceTriangle         ; 893D
    JMP B0EC_8950               ; 8940
B0EC_8943:
    LDA #$30                    ; 8943
    JSR GetChannelRegOffset     ; 8945
    BCS B0EC_8950               ; 8948
    STA SQ1_VOL,X               ; 894A
    JSR ApuWriteDelay           ; 894D
B0EC_8950:
    LDX SndCurChannel           ; 8950
    LDA SndChanFlags,X          ; 8953
    ORA #$40                    ; 8956
    STA SndChanFlags,X          ; 8958
    JMP AdvanceChannelPointer   ; 895B
B0EC_895E:
    STA SndChanTempo,X          ; 895E
    INY                         ; 8961
    LDA (SndStreamPtr),Y        ; 8962
    CPX #$02                    ; 8964
    BEQ B0EC_89BD               ; 8966
    AND #$F0                    ; 8968
    STA SndChanDuty,X           ; 896A
    LDA (SndStreamPtr),Y        ; 896D
    AND #$0F                    ; 896F
    STA SndNoteLevel,X          ; 8971
    INY                         ; 8974
    LDA (SndStreamPtr),Y        ; 8975
    AND #$40                    ; 8977
    BNE B0EC_8980               ; 8979
    LDA (SndStreamPtr),Y        ; 897B
    JMP B0EC_898C               ; 897D
B0EC_8980:
; data region $1D8980-$1D8994 (code): sound driver code, reached from the jump tables at $8DCD, $8DD5, $8DE1, $89F3 or from decoded driver code by branches and calls
    LDA SndChanMode,X           ; 8980
    ORA #$80                    ; 8983
    STA SndChanMode,X           ; 8985
    LDA (SndStreamPtr),Y        ; 8988
    AND #$BF                    ; 898A
B0EC_898C:
    STA SndVolEnvelope,X        ; 898C
    BPL B0EC_8995               ; 898F
    LDA #$00                    ; 8991
    BEQ B0EC_8998               ; 8993
B0EC_8995:
    LDA SndNoteLevel,X          ; 8995
B0EC_8998:
    STA SndVolumeLimit,X        ; 8998
    INY                         ; 899B
B0EC_899C:
    LDA (SndStreamPtr),Y        ; 899C
    AND #$0F                    ; 899E
    STA SndReleaseFraction,X    ; 89A0
    LDA (SndStreamPtr),Y        ; 89A3
    LSR A                       ; 89A5
    LSR A                       ; 89A6
    LSR A                       ; 89A7
    LSR A                       ; 89A8
    STA SndFadeRate,X           ; 89A9
    LDA SndFadeRate,X           ; 89AC
    BNE B0EC_89B6               ; 89AF
    LDA #$01                    ; 89B1
    STA SndFadeRate,X           ; 89B3
B0EC_89B6:
    STA SndFadeTimer,X          ; 89B6
    INY                         ; 89B9
    JMP ParseCommandsFormat0    ; 89BA
B0EC_89BD:
    STA SndNoteLevel+2          ; 89BD
    INY                         ; 89C0
    JMP ParseCommandsFormat0    ; 89C1
B0EC_89C4:
    STA SndPtr                  ; 89C4
    LDA SndChanMode,X           ; 89C6
    AND #$7F                    ; 89C9
    STA SndChanMode,X           ; 89CB
    LDA SndPtr                  ; 89CE
    CMP #$06                    ; 89D0
    BCS B0EC_89DB               ; 89D2
    STA SndOctave,X             ; 89D4
    INY                         ; 89D7
    JMP ParseCommandsFormat0    ; 89D8
B0EC_89DB:
    AND #$0F                    ; 89DB
    SEC                         ; 89DD
    SBC #$06                    ; 89DE
    ASL A                       ; 89E0
    TAX                         ; 89E1
    LDA B0EC_89F3,X             ; 89E2
    STA SndPtr                  ; 89E5
    INX                         ; 89E7
    LDA B0EC_89F3,X             ; 89E8
    STA SndPtr+1                ; 89EB
    LDX SndCurChannel           ; 89ED
    JMP (SndPtr)                ; 89F0
B0EC_89F3:
; data region $1D89F3-$1D8A06 (table): jump table of commands $E6-$EF, 10 words, read at $89E2 with (low nibble - 6) * 2
    .addr B0EC_8A07             ; 89F3
    .addr B0EC_8A1E             ; 89F5
    .addr B0EC_8A30             ; 89F7
    .addr B0EC_8A34             ; 89F9
    .addr B0EC_8A66             ; 89FB
    .addr B0EC_8A79             ; 89FD
    .byte $C9,$8A,$F9,$8A,$06,$8B,$F9,$8A
B0EC_8A07:
; data region $1D8A07-$1D8A5D (code): sound driver code, reached from the jump tables at $8DCD, $8DD5, $8DE1, $89F3 or from decoded driver code by branches and calls
    INY                         ; 8A07
    LDA (SndStreamPtr),Y        ; 8A08
    STA SndChanTempo,X          ; 8A0A
    LDA SndChanMode,X           ; 8A0D
    BPL B0EC_8A1A               ; 8A10
    LDA SndChanTempo,X          ; 8A12
    AND #$0F                    ; 8A15
    STA SndChanTempo,X          ; 8A17
B0EC_8A1A:
    INY                         ; 8A1A
    JMP ParseCommandsFormat0    ; 8A1B
B0EC_8A1E:
    INY                         ; 8A1E
    LDA (SndStreamPtr),Y        ; 8A1F
    STA SndVolEnvelope,X        ; 8A21
    LDA SndChanMode,X           ; 8A24
    AND #$7F                    ; 8A27
    STA SndChanMode,X           ; 8A29
    INY                         ; 8A2C
    JMP ParseCommandsFormat0    ; 8A2D
B0EC_8A30:
    INY                         ; 8A30
    JMP B0EC_899C               ; 8A31
B0EC_8A34:
    INY                         ; 8A34
    LDA (SndStreamPtr),Y        ; 8A35
    BEQ B0EC_8A4E               ; 8A37
    AND #$0F                    ; 8A39
    BEQ B0EC_8A5E               ; 8A3B
    LDA (SndStreamPtr),Y        ; 8A3D
    STA SndAltDuty,X            ; 8A3F
    LDA SndChanMode,X           ; 8A42
    ORA #$20                    ; 8A45
    STA SndChanMode,X           ; 8A47
B0EC_8A4A:
    INY                         ; 8A4A
    JMP ParseCommandsFormat0    ; 8A4B
B0EC_8A4E:
    LDA SndChanMode,X           ; 8A4E
    AND #$DF                    ; 8A51
    STA SndChanMode,X           ; 8A53
    LDA #$00                    ; 8A56
    STA SndAltDuty,X            ; 8A58
    JMP B0EC_8A4A               ; 8A5B
B0EC_8A5E:
    LDA (SndStreamPtr),Y        ; 8A5E
    STA SndChanDuty,X           ; 8A60
    JMP B0EC_8A4A               ; 8A63
B0EC_8A66:
    INY                         ; 8A66
    LDA (SndStreamPtr),Y        ; 8A67
    BMI B0EC_8A73               ; 8A69
    ASL A                       ; 8A6B
B0EC_8A6C:
    STA SndTranspose,X          ; 8A6C
    INY                         ; 8A6F
    JMP ParseCommandsFormat0    ; 8A70
B0EC_8A73:
; data region $1D8A73-$1D8B14 (code): sound driver code, reached from the jump tables at $8DCD, $8DD5, $8DE1, $89F3 or from decoded driver code by branches and calls
    ASL A                       ; 8A73
    ORA #$80                    ; 8A74
    JMP B0EC_8A6C               ; 8A76
B0EC_8A79:
    INY                         ; 8A79
    LDA (SndStreamPtr),Y        ; 8A7A
    BEQ B0EC_8ABD               ; 8A7C
    SEC                         ; 8A7E
    SBC #$50                    ; 8A7F
    STA SndPitchEnvelope,X      ; 8A81
    LDA SndChanMode,X           ; 8A84
    ORA #$10                    ; 8A87
    STA SndChanMode,X           ; 8A89
    INY                         ; 8A8C
    LDA (SndStreamPtr),Y        ; 8A8D
    AND #$F0                    ; 8A8F
    LSR A                       ; 8A91
    LSR A                       ; 8A92
    LSR A                       ; 8A93
    LSR A                       ; 8A94
    CMP #$00                    ; 8A95
    BEQ B0EC_8AAF               ; 8A97
    STA SndPtr                  ; 8A99
    DEC SndPtr                  ; 8A9B
    BEQ B0EC_8AAC               ; 8A9D
    LDA SndChanTempo,X          ; 8A9F
    CLC                         ; 8AA2
B0EC_8AA3:
    ADC SndChanTempo,X          ; 8AA3
    DEC SndPtr                  ; 8AA6
    BNE B0EC_8AA3               ; 8AA8
    BEQ B0EC_8AAF               ; 8AAA
B0EC_8AAC:
    LDA SndChanTempo,X          ; 8AAC
B0EC_8AAF:
    STA SndPitchEnvDelaySet,X   ; 8AAF
    LDA (SndStreamPtr),Y        ; 8AB2
    AND #$0F                    ; 8AB4
    STA SndPitchEnvScale,X      ; 8AB6
    INY                         ; 8AB9
    JMP ParseCommandsFormat0    ; 8ABA
B0EC_8ABD:
    LDA SndChanMode,X           ; 8ABD
    AND #$EF                    ; 8AC0
    STA SndChanMode,X           ; 8AC2
    INY                         ; 8AC5
    JMP ParseCommandsFormat0    ; 8AC6
    INY                         ; 8AC9
    LDA SndChanMode,X           ; 8ACA
    BPL B0EC_8AD7               ; 8ACD
    LDA (SndStreamPtr),Y        ; 8ACF
    AND #$0F                    ; 8AD1
    BEQ B0EC_8AF2               ; 8AD3
    BNE B0EC_8ADB               ; 8AD5
B0EC_8AD7:
    LDA (SndStreamPtr),Y        ; 8AD7
    BEQ B0EC_8AF2               ; 8AD9
B0EC_8ADB:
    CMP #$04                    ; 8ADB
    BCC B0EC_8AE4               ; 8ADD
    SEC                         ; 8ADF
    SBC #$03                    ; 8AE0
    ORA #$10                    ; 8AE2
B0EC_8AE4:
    ORA #$40                    ; 8AE4
    STA SndEchoMode,X           ; 8AE6
    LDA #$00                    ; 8AE9
    STA SndPeriodHistIndex,X    ; 8AEB
B0EC_8AEE:
    INY                         ; 8AEE
    JMP ParseCommandsFormat0    ; 8AEF
B0EC_8AF2:
    LDA #$80                    ; 8AF2
    STA SndEchoMode,X           ; 8AF4
    BNE B0EC_8AEE               ; 8AF7
    INY                         ; 8AF9
    LDA (SndStreamPtr),Y        ; 8AFA
    STA SndPeriodOffset,X       ; 8AFC
    LDA SndChanFlags,X          ; 8AFF
    INY                         ; 8B02
    JMP ParseCommandsFormat0    ; 8B03
    INY                         ; 8B06
    LDA (SndStreamPtr),Y        ; 8B07
    STA SndFrameDivider         ; 8B09
    LDA #$00                    ; 8B0C
    STA SndFrameDivCount        ; 8B0E
    INY                         ; 8B11
    JMP ParseCommandsFormat0    ; 8B12
B0EC_8B15:
    LDA SndLoopStartLo,X        ; 8B15
    STA SndStreamLo,X           ; 8B18
    LDA SndLoopStartHi,X        ; 8B1B
    STA SndStreamHi,X           ; 8B1E
    JMP B0EC_8B57               ; 8B21
B0EC_8B24:
    INY                         ; 8B24
    LDA (SndStreamPtr),Y        ; 8B25
    CMP #$FF                    ; 8B27
    BNE B0EC_8B4D               ; 8B29
    INY                         ; 8B2B
    LDA (SndStreamPtr),Y        ; 8B2C
    STA SndStreamLo,X           ; 8B2E
    STA SndPtr                  ; 8B31
    INY                         ; 8B33
    LDA (SndStreamPtr),Y        ; 8B34
    STA SndStreamHi,X           ; 8B36
    STA SndStreamPtr+1          ; 8B39
    LDA SndPtr                  ; 8B3B
    STA SndStreamPtr            ; 8B3D
    LDY #$00                    ; 8B3F
B0EC_8B41:
    LDA SndChanFlags,X          ; 8B41
    LSR A                       ; 8B44
    BCS B0EC_8B4A               ; 8B45
    JMP ParseCommandsFormat0    ; 8B47
B0EC_8B4A:
    JMP ParseCommandsFormat1    ; 8B4A
B0EC_8B4D:
    INC SndLoopCount,X          ; 8B4D
    CMP SndLoopCount,X          ; 8B50
    BEQ B0EC_8B65               ; 8B53
    BCS B0EC_8B15               ; 8B55
B0EC_8B57:
    LDY #$00                    ; 8B57
    LDA SndStreamLo,X           ; 8B59
    STA SndStreamPtr            ; 8B5C
    LDA SndStreamHi,X           ; 8B5E
    STA SndStreamPtr+1          ; 8B61
    BNE B0EC_8B41               ; 8B63
B0EC_8B65:
    LDA #$00                    ; 8B65
    STA SndLoopCount,X          ; 8B67
    LDA SndChanFlags,X          ; 8B6A
    AND #$F7                    ; 8B6D
    STA SndChanFlags,X          ; 8B6F
    INY                         ; 8B72
    TYA                         ; 8B73
    CLC                         ; 8B74
    ADC SndStreamPtr            ; 8B75
    STA SndStreamPtr            ; 8B77
    LDA #$00                    ; 8B79
    TAY                         ; 8B7B
    ADC SndStreamPtr+1          ; 8B7C
    STA SndStreamPtr+1          ; 8B7E
    LDA SndChanFlags,X          ; 8B80
    LSR A                       ; 8B83
    BCS B0EC_8B89               ; 8B84
    JMP ParseCommandsFormat0    ; 8B86
B0EC_8B89:
    LDA SndChanFlags,X          ; 8B89
    AND #$FB                    ; 8B8C
    STA SndChanFlags,X          ; 8B8E
    JMP ParseCommandsFormat1    ; 8B91
RunStreamControl:
; sound driver: control commands $xB set loop point, $xC clear call flag, $xD call/return, $xE repeat or jump, $xF end (same code as RunStreamControl in the menu and other games)
    CMP #$0E                    ; 8B94
    BEQ B0EC_8B24               ; 8B96
    BCC B0EC_8B9D               ; 8B98
    JMP B0EC_8C19               ; 8B9A
B0EC_8B9D:
    CMP #$0D                    ; 8B9D
    BEQ B0EC_8BDA               ; 8B9F
    CMP #$0C                    ; 8BA1
    BEQ B0EC_8BCE               ; 8BA3
    CMP #$0B                    ; 8BA5
    BEQ B0EC_8BB4               ; 8BA7
    LDA (SndStreamPtr),Y        ; 8BA9
    AND #$0F                    ; 8BAB
    STA SndVolumeLimit,X        ; 8BAD
    INY                         ; 8BB0
    JMP ParseCommandsFormat0    ; 8BB1
B0EC_8BB4:
    INY                         ; 8BB4
    TYA                         ; 8BB5
    CLC                         ; 8BB6
    ADC SndStreamPtr            ; 8BB7
    STA SndLoopStartLo,X        ; 8BB9
    LDA #$00                    ; 8BBC
    ADC SndStreamPtr+1          ; 8BBE
    STA SndLoopStartHi,X        ; 8BC0
    LDA SndChanFlags,X          ; 8BC3
    ORA #$08                    ; 8BC6
    STA SndChanFlags,X          ; 8BC8
    JMP RunSoundStream          ; 8BCB
B0EC_8BCE:
    INY                         ; 8BCE
    LDA SndChanFlags,X          ; 8BCF
    AND #$DF                    ; 8BD2
    STA SndChanFlags,X          ; 8BD4
    JMP RunSoundStream          ; 8BD7
B0EC_8BDA:
    LDA SndChanFlags,X          ; 8BDA
    AND #$20                    ; 8BDD
    BEQ B0EC_8BE4               ; 8BDF
    JMP B0EC_8C02               ; 8BE1
B0EC_8BE4:
    JSR JumpChannelPointer      ; 8BE4
    INY                         ; 8BE7
    TYA                         ; 8BE8
    CLC                         ; 8BE9
    ADC SndStreamPtr            ; 8BEA
    STA SndReturnLo,X           ; 8BEC
    LDA #$00                    ; 8BEF
    TAY                         ; 8BF1
    ADC SndStreamPtr+1          ; 8BF2
    STA SndReturnHi,X           ; 8BF4
    LDA SndChanFlags,X          ; 8BF7
    ORA #$20                    ; 8BFA
    STA SndChanFlags,X          ; 8BFC
    JMP B0EC_8B57               ; 8BFF
B0EC_8C02:
    LDA SndReturnLo,X           ; 8C02
    STA SndStreamPtr            ; 8C05
    LDA SndReturnHi,X           ; 8C07
    STA SndStreamPtr+1          ; 8C0A
    LDA SndChanFlags,X          ; 8C0C
    AND #$DF                    ; 8C0F
    STA SndChanFlags,X          ; 8C11
    LDY #$00                    ; 8C14
    JMP RunSoundStream          ; 8C16
B0EC_8C19:
    LDA SndChanSound,X          ; 8C19
    STA SndScratch              ; 8C1C
    LDA #$00                    ; 8C1E
    STA SndChanSound,X          ; 8C20
    TXA                         ; 8C23
    ASL A                       ; 8C24
    TAX                         ; 8C25
    LDA B0EC_8DD5,X             ; 8C26
    STA SndPtr                  ; 8C29
    INX                         ; 8C2B
    LDA B0EC_8DD5,X             ; 8C2C
    STA SndPtr+1                ; 8C2F
    LDX SndCurChannel           ; 8C31
    JMP (SndPtr)                ; 8C34
B0EC_8C37:
    LDA #$30                    ; 8C37
    JSR GetChannelRegOffset     ; 8C39
    BCS B0EC_8C44               ; 8C3C
    STA SQ1_VOL,X               ; 8C3E
    JSR ApuWriteDelay           ; 8C41
B0EC_8C44:
    LDX SndCurChannel           ; 8C44
    RTS                         ; 8C47
SilenceTriangle:
; $4015 = $0B then $0F, triangle linear counter 0
    LDA #$0B                    ; 8C48
    STA SND_CHN                 ; 8C4A
    LDA #$00                    ; 8C4D
    STA TRI_LINEAR              ; 8C4F
    LDA #$0F                    ; 8C52
    STA SND_CHN                 ; 8C54
    RTS                         ; 8C57
B0EC_8C58:
    LDX SndCurRegOffset         ; 8C58
    LDA #$30                    ; 8C5B
    STA SQ1_VOL,X               ; 8C5D
    JSR ApuWriteDelay           ; 8C60
    LDA #$7F                    ; 8C63
    STA SQ1_SWEEP,X             ; 8C65
    JSR ApuWriteDelay           ; 8C68
    LDA SndChanFlags+4          ; 8C6B
    AND #$F9                    ; 8C6E
    STA SndChanFlags+4          ; 8C70
    STX SndStoppedReg           ; 8C73
    LDA SndChanSound,X          ; 8C76
    BEQ B0EC_8C81               ; 8C79
    LDY SndCurRegOffset         ; 8C7B
    JSR RestoreChannelVolume    ; 8C7E
B0EC_8C81:
    LDX SndCurChannel           ; 8C81
    RTS                         ; 8C84
B0EC_8C85:
; data region $1D8C85-$1D8C85 (code): bank 0EC $8C85: first byte (LDA opcode) of the noise channel's end routine (LDA #$30 / STA $400C / JSR $8CAB / RTS): entry 3 (word $8C85 at $8DDB) of the per-channel end-routine table $8DD5, which the end-of-sound code reads at $8C26/$8C2C with X = channel * 2 (TXA / ASL A / TAX at $8C23) and enters with JMP ($00F2) at $8C34 when the sound on channel 3 (noise) ends; the read flag in the log is only the discarded read after the RTS at $8C84; the rest is noted at $8C86
    LDA #$30                    ; 8C85
    STA NOISE_VOL               ; 8C87
    JSR ApuWriteDelay           ; 8C8A
    RTS                         ; 8C8D
AdvanceChannelPointer:
; channel stream pointer $0525/$052B,X = ($F0) + Y + 1
    INY                         ; 8C8E
    TYA                         ; 8C8F
    CLC                         ; 8C90
    ADC SndStreamPtr            ; 8C91
    STA SndStreamLo,X           ; 8C93
    LDA #$00                    ; 8C96
    ADC SndStreamPtr+1          ; 8C98
    STA SndStreamHi,X           ; 8C9A
    RTS                         ; 8C9D
JumpChannelPointer:
; channel stream pointer $0525/$052B,X = word read from ($F0),Y+1
    INY                         ; 8C9E
    LDA (SndStreamPtr),Y        ; 8C9F
    STA SndStreamLo,X           ; 8CA1
    INY                         ; 8CA4
    LDA (SndStreamPtr),Y        ; 8CA5
    STA SndStreamHi,X           ; 8CA7
    RTS                         ; 8CAA
ApuWriteDelay:
; ten NOPs and RTS, called after every APU register write
    NOP                         ; 8CAB
    NOP                         ; 8CAC
    NOP                         ; 8CAD
    NOP                         ; 8CAE
    NOP                         ; 8CAF
    NOP                         ; 8CB0
    NOP                         ; 8CB1
    NOP                         ; 8CB2
    NOP                         ; 8CB3
    NOP                         ; 8CB4
    RTS                         ; 8CB5
UpdateSound:
; NMI entry: power checks, starts the sound in $05CD ($FE: stop all), then UpdateSoundChannels
    JSR CheckPowerInputs        ; 8CB6
    LDA SndRequest              ; 8CB9
    CMP #$FF                    ; 8CBC
    BEQ B0EC_8CCC               ; 8CBE
    CMP #$FE                    ; 8CC0
    BEQ B0EC_8CD0               ; 8CC2
    JSR PlayRequestedSound      ; 8CC4
    LDA #$FF                    ; 8CC7
    STA SndRequest              ; 8CC9
B0EC_8CCC:
    JSR UpdateSoundChannels     ; 8CCC
    RTS                         ; 8CCF
B0EC_8CD0:
    LDA #$00                    ; 8CD0
    STA SndChanSound            ; 8CD2
    STA SndChanSound+1          ; 8CD5
    STA SndChanSound+2          ; 8CD8
    STA SndChanSound+3          ; 8CDB
    STA SndChanSound+4          ; 8CDE
    STA SndChanSound+5          ; 8CE1
    JSR SilenceSoundChannels    ; 8CE4
    JSR UpdateSoundChannels     ; 8CE7
    LDA #$FF                    ; 8CEA
    STA SndRequest              ; 8CEC
    RTS                         ; 8CEF
PlayRequestedSound:
; sound number = table $909C indexed by $05CD, then StartSound
    LDY SndRequest              ; 8CF0
    LDA B0EC_909C,Y             ; 8CF3
    JSR StartSound              ; 8CF6
    RTS                         ; 8CF9
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; no song of this game has such a note
; data region $1D8CFA-$1D8CFA (code): bank 0EC $8CFA: first byte (STA opcode) of the drum-sound routine at $8CFA (STA $05CB / LDA #$3D / JSR $8D0C / LDA $05CB / JSR $8045 / TAY / LDA #$07 / RTS), the target of JMP $8CFA at $8532 in the noise-channel note routine: taken for a drum-table value below $37 (CMP #$37 / BCS at $852E), i.e. table entries 0-4 ($01-$05); the read flag in the log is only the discarded read after the RTS at $8CF9; the rest is noted at $8CFB
    STA SndPeriodHistHi+2       ; 8CFA
    LDA #$3D                    ; 8CFD
    JSR SelectSoundStubY        ; 8CFF
    LDA SndPeriodHistHi+2       ; 8D02
    JSR StartSound              ; 8D05
    TAY                         ; 8D08
    LDA #$07                    ; 8D09
    RTS                         ; 8D0B
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; called first thing by the channel update, which reloads A
    LDY #$31                    ; 8D0C
    CMP #$32                    ; 8D0E
    BEQ B0EC_8D18               ; 8D10
    CMP #$36                    ; 8D12
    BEQ B0EC_8D18               ; 8D14
    LDY #$3D                    ; 8D16
B0EC_8D18:
    LDA #$07                    ; 8D18
    RTS                         ; 8D1A
CheckPowerInputs:
; CheckPowerSwitch then CheckIdlePowerOff
    JSR CheckPowerSwitch        ; 8D1B
    JSR CheckIdlePowerOff       ; 8D1E
    RTS                         ; 8D21
CheckPowerSwitch:
; watches $412C bit 7 against $0FF0; on a change it can jump to ReturnToMenu
    LDA PowerSwitchState        ; 8D22
    EOR VT_412C                 ; 8D25
    AND #$80                    ; 8D28
    BEQ B0EC_8D60               ; 8D2A
    LDA VT_412C                 ; 8D2C
    AND #$80                    ; 8D2F
    STA PowerSwitchState        ; 8D31
    LDA PowerSwitchState        ; 8D34
    AND #$80                    ; 8D37
    BNE B0EC_8D5A               ; 8D39
    LDA PowerPressTime          ; 8D3B
    CMP PowerShortPress         ; 8D3E
    BCS B0EC_8D46               ; 8D41
    JMP ReturnToMenu            ; 8D43
B0EC_8D46:
    LDA #$04                    ; 8D46
    STA VT_411C                 ; 8D48
    LDA #$00                    ; 8D4B
    STA WarmBootSignature       ; 8D4D
    STA WarmBootSignature+1     ; 8D50
    STA WarmBootSignature+2     ; 8D53
    STA WarmBootSignature+3     ; 8D56
    RTS                         ; 8D59
B0EC_8D5A:
    LDA #$00                    ; 8D5A
    STA PowerPressTime          ; 8D5C
    RTS                         ; 8D5F
B0EC_8D60:
    LDA PowerSwitchState        ; 8D60
    BEQ B0EC_8D6F               ; 8D63
    LDA PowerPressTime          ; 8D65
    CMP #$FF                    ; 8D68
    BEQ B0EC_8D6F               ; 8D6A
    INC PowerPressTime          ; 8D6C
B0EC_8D6F:
    RTS                         ; 8D6F
CheckIdlePowerOff:
; counts frames with no button held in $0FF2/$0FF3; at the limit $0FF6/$0FF7 writes 4 to $411C
    LDA VT_412C                 ; 8D70
    AND #$80                    ; 8D73
    BNE B0EC_8DBA               ; 8D75
    LDA PadHeld                 ; 8D77
    BEQ B0EC_8D84               ; 8D79
    LDA #$00                    ; 8D7B
    STA IdleTimer               ; 8D7D
    STA IdleTimer+1             ; 8D80
    RTS                         ; 8D83
B0EC_8D84:
    LDA IdleTimer               ; 8D84
    CLC                         ; 8D87
    ADC #$01                    ; 8D88
    STA IdleTimer               ; 8D8A
    LDA IdleTimer+1             ; 8D8D
    ADC #$00                    ; 8D90
    STA IdleTimer+1             ; 8D92
    LDA IdleTimer+1             ; 8D95
    CMP IdleLimit+1             ; 8D98
    BCC B0EC_8DBA               ; 8D9B
    BNE B0EC_8DA7               ; 8D9D
    LDA IdleTimer               ; 8D9F
    CMP IdleLimit               ; 8DA2
    BCC B0EC_8DBA               ; 8DA5
B0EC_8DA7:
    LDA #$04                    ; 8DA7
    STA VT_411C                 ; 8DA9
    LDA #$00                    ; 8DAC
    STA WarmBootSignature       ; 8DAE
    STA WarmBootSignature+1     ; 8DB1
    STA WarmBootSignature+2     ; 8DB4
    STA WarmBootSignature+3     ; 8DB7
B0EC_8DBA:
    RTS                         ; 8DBA
B0EC_8DBB:
; data region $1D8DBB-$1D8DBB (table): bank 0EC $8DBB: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $8DBB, read by LDA $8DBB,X at $8528 in the noise-channel note routine $850D with X = the high nibble of the stream byte (four LSR at $850F, TAX at $8522; nibble $F returns at $851C and $C at $8521, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $8CFA at $8532 starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $8DBA sets it too; entries 1-11 are noted at $8DBC
    .byte $01
; data region $1D8DBC-$1D8DC6 (table): drum sound numbers for noise-channel notes 0-B, read at $8528
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B0EC_8DC7:
    .byte $00,$04,$08,$0C,$00,$0C
B0EC_8DCD:
    .addr StepVolumeEnvelope    ; 8DCD
; data region $1D8DCF-$1D8DD0 (table): jump table, 4 words, read at $81FE with $0C65-flags & 6
    .addr B0EC_82F5             ; 8DCF
    .addr B0EC_8309             ; 8DD1
    .addr B0EC_835A             ; 8DD3
B0EC_8DD5:
; data region $1D8DD5-$1D8DDC (table): per-channel end-of-sound jump table, 6 words, read at $8C26 with channel*2
    .addr B0EC_8C37             ; 8DD5
    .addr B0EC_8C37             ; 8DD7
    .addr SilenceTriangle       ; 8DD9
    .addr B0EC_8C85             ; 8DDB
    .addr B0EC_8C58             ; 8DDD
    .addr B0EC_8C37             ; 8DDF
B0EC_8DE1:
    .addr B0EC_8934             ; 8DE1
    .addr B0EC_895E             ; 8DE3
    .addr B0EC_89C4             ; 8DE5
; data region $1D8DE7-$1D8DE8 (table): command jump table ($C0/$D0/$E0/$F0 commands), 4 words, read at $84C4 with (byte & $30) >> 3
    .addr RunStreamControl      ; 8DE7
B0EC_8DE9:
; data region $1D8DE9-$1D8E04 (table): note period table: $871E reads it at $8DE9 (note*2 - transpose + 24) and $8783 at $8E01 (note*2 + transpose 0-24)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B0EC_8E01:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02
; data region $1D8E23-$1D8E30 (table): note period table: $871E reads it at $8DE9 (note*2 - transpose + 24) and $8783 at $8E01 (note*2 + transpose 0-24)
    .byte $81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B0EC_8E31:
; data region $1D8E31-$1D8E44 (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $00,$05
    .addr B0EC_907F             ; 8E33
B0EC_8E35:
    .byte $00,$05
    .addr B0EC_907F             ; 8E37
B0EC_8E39:
    .byte $00,$05
    .addr B0EC_9085             ; 8E3B
B0EC_8E3D:
    .byte $00,$05
    .addr B0EC_9092             ; 8E3F
B0EC_8E41:
    .byte $00,$05
    .addr B0EC_9092             ; 8E43
B0EC_8E45:
; data region $1D8E45-$1D8EA6 (table): volume envelope pointer table, 49 words up to the first envelope, read at $824E with the envelope number from a $Dx command
    .addr B0EC_8EA7             ; 8E45
    .addr B0EC_8EAD             ; 8E47
    .addr B0EC_8EB3             ; 8E49
    .addr B0EC_8EB9             ; 8E4B
    .addr B0EC_8EBF             ; 8E4D
    .addr B0EC_8EC6             ; 8E4F
    .addr B0EC_8ECC             ; 8E51
    .addr B0EC_8ED2             ; 8E53
    .addr B0EC_8ED8             ; 8E55
    .addr B0EC_8EDF             ; 8E57
    .addr B0EC_8EE3             ; 8E59
    .addr B0EC_8EE9             ; 8E5B
    .addr B0EC_8EEF             ; 8E5D
    .addr B0EC_8EF9             ; 8E5F
    .addr B0EC_8EFF             ; 8E61
    .addr B0EC_8F05             ; 8E63
    .addr B0EC_8F0A             ; 8E65
    .addr B0EC_8F11             ; 8E67
    .addr B0EC_8F18             ; 8E69
    .addr B0EC_8F1E             ; 8E6B
    .addr B0EC_8F23             ; 8E6D
    .addr B0EC_8F29             ; 8E6F
    .addr B0EC_8F30             ; 8E71
    .addr B0EC_8F36             ; 8E73
    .addr B0EC_8F3D             ; 8E75
    .addr B0EC_8F43             ; 8E77
    .addr B0EC_8F4C             ; 8E79
    .addr B0EC_8F51             ; 8E7B
    .addr B0EC_8F58             ; 8E7D
    .addr B0EC_8F5E             ; 8E7F
    .addr B0EC_8F65             ; 8E81
    .addr B0EC_8F6B             ; 8E83
    .addr B0EC_8F71             ; 8E85
    .addr B0EC_8F7A             ; 8E87
    .addr B0EC_8F82             ; 8E89
    .addr B0EC_8F88             ; 8E8B
    .addr B0EC_8F8D             ; 8E8D
    .addr B0EC_8F93             ; 8E8F
    .addr B0EC_8F9A             ; 8E91
    .addr B0EC_8FA1             ; 8E93
    .addr B0EC_8FA7             ; 8E95
    .addr B0EC_8FAE             ; 8E97
    .addr B0EC_8FBD             ; 8E99
    .addr B0EC_8FCC             ; 8E9B
    .addr B0EC_8FDB             ; 8E9D
    .addr B0EC_8FEA             ; 8E9F
    .addr B0EC_8FEF             ; 8EA1
    .addr B0EC_8FF0             ; 8EA3
    .addr B0EC_9000             ; 8EA5
B0EC_8EA7:
; data region $1D8EA7-$1D900E (table): volume envelopes (each runs to $FF, or to $FE and its repeat count) pointed to by the 49 entries of the table at $8E45, read by StepVolumeEnvelope $8249
    .byte $14,$25,$34,$30,$11,$FF
B0EC_8EAD:
    .byte $16,$25,$34,$30,$11,$FF
B0EC_8EB3:
    .byte $15,$16,$15,$14,$13,$FF
B0EC_8EB9:
    .byte $14,$25,$34,$43,$52,$FF
B0EC_8EBF:
    .byte $18,$17,$16,$15,$14,$13,$FF
B0EC_8EC6:
    .byte $14,$25,$36,$35,$34,$FF
B0EC_8ECC:
    .byte $17,$28,$37,$30,$12,$FF
B0EC_8ED2:
    .byte $17,$16,$15,$14,$13,$FF
B0EC_8ED8:
    .byte $14,$15,$16,$15,$14,$13,$FF
B0EC_8EDF:
    .byte $16,$25,$34,$FF
B0EC_8EE3:
    .byte $16,$15,$34,$43,$52,$FF
B0EC_8EE9:
    .byte $14,$14,$34,$43,$52,$FF
B0EC_8EEF:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B0EC_8EF9:
    .byte $16,$15,$34,$43,$52,$FF
B0EC_8EFF:
    .byte $1A,$24,$23,$12,$11,$FF
B0EC_8F05:
    .byte $19,$25,$34,$43,$FF
B0EC_8F0A:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B0EC_8F11:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B0EC_8F18:
    .byte $16,$15,$24,$33,$43,$FF
B0EC_8F1E:
    .byte $17,$15,$14,$43,$FF
B0EC_8F23:
    .byte $1B,$16,$25,$34,$43,$FF
B0EC_8F29:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B0EC_8F30:
    .byte $19,$16,$25,$34,$43,$FF
B0EC_8F36:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B0EC_8F3D:
    .byte $16,$16,$15,$14,$13,$FF
B0EC_8F43:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B0EC_8F4C:
    .byte $18,$35,$24,$13,$FF
B0EC_8F51:
    .byte $17,$16,$35,$34,$33,$12,$FF
B0EC_8F58:
    .byte $15,$16,$15,$14,$13,$FF
B0EC_8F5E:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B0EC_8F65:
    .byte $1A,$18,$17,$16,$15,$FF
B0EC_8F6B:
    .byte $18,$16,$25,$34,$43,$FF
B0EC_8F71:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B0EC_8F7A:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B0EC_8F82:
    .byte $16,$15,$24,$33,$42,$FF
B0EC_8F88:
    .byte $14,$25,$34,$43,$FF
B0EC_8F8D:
    .byte $15,$27,$16,$15,$14,$FF
B0EC_8F93:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B0EC_8F9A:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B0EC_8FA1:
    .byte $14,$16,$15,$14,$13,$FF
B0EC_8FA7:
    .byte $14,$14,$35,$44,$53,$42,$FF
B0EC_8FAE:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B0EC_8FBD:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B0EC_8FCC:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B0EC_8FDB:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B0EC_8FEA:
    .byte $FB,$10,$17,$FE,$FF
B0EC_8FEF:
    .byte $FF
B0EC_8FF0:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B0EC_9000:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B0EC_900F:
; data region $1D900F-$1D907E (table): DMC sample table, 28 entries of 4 bytes for $4010-$4013, read at $8578; index = noise note + $0CD6 (3, $0F or $1B), up to $26
    .byte $0F
B0EC_9010:
    .byte $00
B0EC_9011:
    .byte $05
B0EC_9012:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B0EC_907F:
; data region $1D907F-$1D909B (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $01,$45,$24,$21,$11,$FF
B0EC_9085:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B0EC_9092:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B0EC_909C:
    .byte $28,$29,$2A,$2B,$2C
; data region $1D90A1-$1D90CB (table): sound request table, 48 bytes up to the pointer table, read at $8CF3 with the request number ($05CD)
    .byte $2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06,$07,$08,$09,$0A
    .byte $0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A
    .byte $1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B0EC_90CC:
; data region $1D90CC-$1D90D7 (table): sound pointer table, $37 words (CMP #$37 at $8048), read at $8062
    .byte $00,$00
    .addr B0EC_8E31             ; 90CE
    .addr B0EC_8E35             ; 90D0
    .addr B0EC_8E39             ; 90D2
    .addr B0EC_8E3D             ; 90D4
    .addr B0EC_8E41             ; 90D6
    .addr B0EC_9892             ; 90D8
    .addr B0EC_986C             ; 90DA
    .addr B0EC_989C             ; 90DC
    .addr B0EC_984D             ; 90DE
    .addr B0EC_987A             ; 90E0
    .addr B0EC_98B2             ; 90E2
    .addr B0EC_9A6A             ; 90E4
    .addr B0EC_9A7F             ; 90E6
    .addr B0EC_98BC             ; 90E8
    .addr B0EC_98D5             ; 90EA
    .addr B0EC_98FE             ; 90EC
    .addr B0EC_994D             ; 90EE
    .addr B0EC_99BB             ; 90F0
    .addr B0EC_99F5             ; 90F2
    .addr B0EC_9A36             ; 90F4
    .addr B0EC_9A54             ; 90F6
; data region $1D90F8-$1D911B (table): sound pointer table, $37 words (CMP #$37 at $8048), read at $8062
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
    .addr B0EC_928E             ; 911C
    .addr B0EC_9126             ; 911E
    .addr B0EC_94C7             ; 9120
    .addr B0EC_96B4             ; 9122
    .addr B0EC_93B1             ; 9124
B0EC_9126:
    .byte $02,$00
    .addr B0EC_9130             ; 9128
    .byte $01
    .addr B0EC_91A4             ; 912B
    .byte $02
    .addr B0EC_9218             ; 912E
B0EC_9130:
    .byte $E9,$30,$EA,$03,$D5,$B1,$17,$72,$E3,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$21,$21,$21,$21,$21,$21,$21,$21,$41,$41,$41,$41,$41,$41,$41
    .byte $41,$51,$51,$71,$51,$41,$41,$51,$41,$21,$21,$91,$21,$21,$21,$91
    .byte $21,$41,$41,$B1,$41,$41,$41,$B1,$41,$E2,$01,$E3,$B1,$A1,$91,$81
    .byte $71,$61,$51,$E2,$21,$11,$01,$E3,$B1,$A1,$91,$81,$71,$21,$E2,$21
; data region $1D9180-$1D91A2 (sound): sound data read by the driver for sound $28* $29* $2A* $2B* $2C* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $21,$01,$E3,$21,$21,$B1,$91,$41,$41,$E2,$01,$E3,$41,$41,$41,$B1
    .byte $41,$21,$51,$91,$C1,$01,$51,$91,$C1,$E4,$B1,$E3,$21,$73,$07,$FE
    .byte $FF
    .addr B0EC_9130             ; 91A1
; data region $1D91A3-$1D91A3 (sound): bank 0EC $91A3: a $FD byte after the loop command ($FE $FF -> $9130) that ends a channel stream; the driver always jumps back and never reads it
    .byte $FD
B0EC_91A4:
    .byte $EA,$03,$D5,$B1,$17,$72,$E3,$01,$C1,$41,$C1,$51,$C1,$91,$C1,$21
    .byte $C1,$21,$C1,$E4,$B1,$C1,$E3,$71,$C1,$41,$01,$41,$01,$E4,$71,$E3
    .byte $01,$41,$01,$21,$21,$41,$21,$01,$01,$21,$01,$21,$91,$51,$91,$21
    .byte $91,$51,$91,$E4,$B1,$E3,$71,$41,$71,$E4,$B1,$E3,$71,$41,$71,$01
    .byte $C1,$01,$C1,$01,$C1,$01,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$21
    .byte $C1
; data region $1D91F5-$1D9216 (sound): sound data read by the driver for sound $29* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $21,$21,$21,$C1,$C1,$41,$01,$C1,$41,$C1,$41,$C1,$71,$C1,$21,$C1
    .byte $C1,$51,$01,$C1,$C1,$51,$21,$C1,$71,$71,$01,$C1,$41,$71,$FE,$FF
    .addr B0EC_91A4             ; 9215
; data region $1D9217-$1D9217 (sound): bank 0EC $9217: a $FD byte after the loop command ($FE $FF -> $91A4), never reached by the driver
    .byte $FD
B0EC_9218:
    .byte $EA,$03,$D5,$02,$E3,$01,$C1,$41,$C1,$51,$C1,$91,$C1,$21,$C1,$21
    .byte $C1,$E4,$B1,$C1,$E3,$71,$C1,$01,$C1,$C1,$41,$01,$C1,$C1,$01,$21
    .byte $21,$C1,$21,$01,$01,$C1,$01,$21,$C1,$51,$91,$21,$C1,$51,$91,$E4
    .byte $B1,$C1,$E3,$41,$C1,$E4,$B1,$C1,$E3,$41,$C1,$01,$C1,$01,$C1,$01
    .byte $C1,$C1,$01,$E4,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$E3,$21
; data region $1D9267-$1D928C (sound): sound data read by the driver for sound $29* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $E4,$B1,$E3,$71,$51,$21,$71,$41,$01,$71,$41,$71,$E4,$B1,$E3,$71
    .byte $41,$71,$21,$91,$51,$91,$01,$91,$51,$91,$21,$21,$71,$71,$01,$71
    .byte $41,$71,$FE,$FF
    .addr B0EC_9218             ; 928B
; data region $1D928D-$1D928D (sound): bank 0EC $928D: a $FD byte after the loop command ($FE $FF -> $9218), never reached by the driver
    .byte $FD
B0EC_928E:
    .byte $02,$00
    .addr B0EC_9298             ; 9290
    .byte $01
    .addr B0EC_92FE             ; 9293
    .byte $02
    .addr B0EC_9367             ; 9296
B0EC_9298:
    .byte $E9,$30,$EA,$02,$D6,$B1,$17,$72,$E3,$70,$50,$40,$20,$01,$01,$E4
    .byte $B1,$B1,$A1,$C1,$E3,$70,$50,$40,$20,$01,$01,$E4,$B1,$B1,$A1,$C1
    .byte $E3,$90,$70,$50,$40,$21,$21,$90,$70,$50,$40,$21,$C1,$70,$50,$40
    .byte $20,$0B,$E4,$90,$B0,$E3,$00,$20,$40,$20,$00,$E4,$B0,$90,$B0,$E3
    .byte $00,$20,$40,$20,$00,$E4,$B0,$E3,$20,$40,$50,$70,$90,$70,$50,$40
    .byte $20,$40,$50,$70,$90,$70,$50,$40,$21,$01,$E4,$B1,$91,$73,$E3,$23
; data region $1D92F8-$1D92FC (sound): sound data read by the driver for sound $28* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $0F,$FE,$FF
    .addr B0EC_9298             ; 92FB
; data region $1D92FD-$1D92FD (sound): bank 0EC $92FD: a $FD byte after the loop command ($FE $FF -> $9298), never reached by the driver
    .byte $FD
B0EC_92FE:
    .byte $EA,$02,$D6,$B1,$17,$72,$E4,$71,$71,$E3,$00,$20,$41,$E4,$71,$71
    .byte $50,$40,$21,$71,$71,$E3,$00,$20,$41,$E4,$71,$71,$E3,$50,$40,$21
    .byte $21,$51,$20,$50,$90,$50,$51,$21,$E4,$71,$E3,$21,$21,$71,$01,$41
    .byte $71,$E2,$01,$E3,$71,$41,$E4,$91,$E3,$41,$91,$41,$E4,$91,$E3,$41
    .byte $91,$41,$E4,$91,$E3,$21,$51,$21,$E4,$91,$E3,$21,$51,$21,$E4,$71
    .byte $E3,$01,$41,$01,$E4,$71,$B1,$E3,$21
; data region $1D9357-$1D9365 (sound): sound data read by the driver for sound $28* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $E4,$B1,$E3,$01,$71,$41,$71,$01,$71,$41,$71,$FE,$FF
    .addr B0EC_92FE             ; 9364
; data region $1D9366-$1D9366 (sound): bank 0EC $9366: a $FD byte after the loop command ($FE $FF -> $92FE), never reached by the driver
    .byte $FD
B0EC_9367:
    .byte $EA,$02,$D6,$02,$E3,$01,$C1,$C1,$01,$01,$C1,$C1,$21,$01,$C1,$01
    .byte $C1,$01,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$C1,$C1,$21,$21,$C1,$01
    .byte $C1,$41,$C1,$01,$C1,$41,$C1,$C1,$41,$41,$C1,$C1,$91,$21,$C1,$C1
    .byte $21,$21,$C1,$51,$C1,$01,$C1,$41,$C1,$21,$C1,$C1
; data region $1D93A3-$1D93AF (sound): sound data read by the driver for sound $28* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $71,$01,$C1,$71,$C1,$01,$C1,$71,$71,$FE,$FF
    .addr B0EC_9367             ; 93AE
; data region $1D93B0-$1D93B0 (sound): bank 0EC $93B0: a $FD byte after the loop command ($FE $FF -> $9367), never reached by the driver
    .byte $FD
B0EC_93B1:
    .byte $02,$00
    .addr B0EC_93BB             ; 93B3
    .byte $01
    .addr B0EC_9411             ; 93B6
    .byte $02
    .addr B0EC_947D             ; 93B9
B0EC_93BB:
    .byte $E9,$30,$EA,$03,$D6,$70,$02,$12,$E3,$40,$72,$90,$E2,$02,$E3,$40
    .byte $72,$90,$E2,$02,$E3,$91,$51,$41,$21,$55,$21,$E4,$B0,$E3,$42,$40
    .byte $72,$E4,$B0,$E3,$42,$40,$72,$41,$21,$01,$E4,$B1,$E3,$07,$00,$92
    .byte $90,$52,$51,$C1,$01,$C1,$E4,$70,$E3,$42,$40,$02,$21,$C1,$E4,$71
    .byte $C1,$E3,$00,$92,$90,$52,$50,$22,$73
; data region $1D9404-$1D940F (sound): sound data read by the driver for sound $2C* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $E4,$70,$E3,$42,$40,$02,$23,$03,$FE,$FF
    .addr B0EC_93BB             ; 940E
; data region $1D9410-$1D9410 (sound): bank 0EC $9410: a $FD byte after the loop command ($FE $FF -> $93BB), never reached by the driver
    .byte $FD
B0EC_9411:
    .byte $EA,$03,$D6,$B1,$17,$72,$E4,$00,$70,$40,$70,$00,$90,$50,$90,$00
    .byte $70,$40,$70,$00,$90,$50,$90,$21,$91,$71,$51,$51,$21,$71,$21,$70
    .byte $E3,$40,$E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$E3,$40
    .byte $E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$70,$70,$70,$20
    .byte $20,$70,$70,$01,$41,$71,$41,$01,$91,$51,$91,$01,$91,$51,$91,$01
    .byte $71,$41,$71,$71,$41,$01,$71,$01,$91,$51,$91,$21,$51,$21
; data region $1D946F-$1D947B (sound): sound data read by the driver for sound $2C* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $71,$01,$71,$41,$71,$71,$41,$01,$41,$FE,$FF
    .addr B0EC_9411             ; 947A
; data region $1D947C-$1D947C (sound): bank 0EC $947C: a $FD byte after the loop command ($FE $FF -> $9411), never reached by the driver
    .byte $FD
B0EC_947D:
    .byte $EA,$03,$D6,$02,$E3,$01,$C1,$91,$C1,$01,$C1,$51,$C1,$91,$51,$41
    .byte $21,$21,$91,$51,$91,$41,$C1,$41,$C1,$71,$C1,$41,$C1,$01,$C1,$41
    .byte $C1,$01,$C1,$01,$01,$01,$C1,$91,$C1,$51,$C1,$91,$C1,$41,$C1,$01
    .byte $C1,$71,$C1,$01,$C1,$01,$91,$51,$91,$51,$C1,$21
; data region $1D94B9-$1D94C5 (sound): sound data read by the driver for sound $2C* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $C1,$01,$C1,$71,$C1,$01,$C1,$01,$01,$FE,$FF
    .addr B0EC_947D             ; 94C4
; data region $1D94C6-$1D94C6 (sound): bank 0EC $94C6: a $FD byte after the loop command ($FE $FF -> $947D), never reached by the driver
    .byte $FD
B0EC_94C7:
    .byte $02,$00
    .addr B0EC_94D1             ; 94C9
    .byte $01
    .addr B0EC_9583             ; 94CC
    .byte $02
    .addr B0EC_9622             ; 94CF
B0EC_94D1:
    .byte $E9,$30,$EA,$03,$D5,$70,$02,$12,$E3,$02,$00,$01,$41,$73,$E4,$70
    .byte $90,$B1,$E3,$02,$00,$01,$41,$77,$52,$50,$51,$91,$E2,$03,$E3,$00
    .byte $50,$91,$52,$50,$51,$91,$E2,$07,$22,$20,$22,$E3,$B0,$B1,$71,$51
    .byte $21,$E4,$72,$70,$E3,$71,$51,$71,$51,$21,$E4,$B1,$70,$90,$B0,$E3
    .byte $00,$E4,$90,$B0,$E3,$00,$20,$E4,$70,$90,$B0,$E3,$00,$E4,$90,$B0
    .byte $E3,$00,$20,$E4,$72,$70,$E3,$70,$50,$40,$20,$07,$42
; data region $1D952E-$1D9581 (sound): sound data read by the driver for sound $2A* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $40,$41,$01,$E4,$B3,$93,$E3,$52,$50,$51,$21,$E4,$B7,$E3,$92,$90
    .byte $91,$71,$51,$41,$21,$01,$E4,$70,$90,$B0,$E3,$00,$E4,$B0,$E3,$00
    .byte $20,$70,$07,$42,$40,$41,$01,$E4,$B3,$93,$E3,$52,$50,$51,$21,$E4
    .byte $B7,$E3,$92,$90,$91,$71,$51,$41,$21,$01,$E4,$70,$90,$B0,$E3,$00
    .byte $E4,$B0,$E3,$00,$20,$40,$20,$40,$50,$70,$50,$70,$90,$B0,$E2,$0F
    .byte $FE,$FF
    .addr B0EC_94D1             ; 9580
; data region $1D9582-$1D9582 (sound): bank 0EC $9582: a $FD byte after the loop command ($FE $FF -> $94D1), never reached by the driver
    .byte $FD
B0EC_9583:
    .byte $EA,$03,$D5,$B1,$17,$72,$E4,$01,$71,$41,$71,$01,$71,$41,$71,$01
    .byte $71,$41,$71,$01,$71,$41,$71,$01,$91,$51,$91,$01,$91,$51,$91,$01
    .byte $91,$51,$91,$01,$91,$51,$91,$21,$71,$B1,$71,$21,$71,$B1,$71,$21
    .byte $71,$B1,$71,$21,$71,$B1,$71,$21,$21,$41,$41,$71,$71,$E3,$41,$41
    .byte $E4,$71,$71,$E3,$71,$21,$01,$71,$41,$71,$E4,$01,$91
; data region $1D95D0-$1D9620 (sound): sound data read by the driver for sound $2A* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $41,$91,$01,$91,$41,$91,$51,$51,$21,$21,$71,$71,$21,$21,$01,$91
    .byte $51,$41,$91,$71,$51,$41,$71,$71,$71,$71,$01,$71,$41,$71,$01,$41
    .byte $91,$41,$01,$41,$91,$41,$E3,$52,$50,$51,$21,$E4,$21,$71,$B1,$71
    .byte $E3,$92,$90,$91,$71,$51,$41,$21,$01,$E4,$21,$71,$21,$71,$71,$21
    .byte $21,$71,$01,$41,$71,$E3,$01,$E4,$01,$41,$71,$E3,$01,$FE,$FF
    .addr B0EC_9583             ; 961F
; data region $1D9621-$1D9621 (sound): bank 0EC $9621: a $FD byte after the loop command ($FE $FF -> $9583), never reached by the driver
    .byte $FD
B0EC_9622:
    .byte $EA,$03,$D5,$02,$E3,$01,$C1,$01,$C1,$41,$C1,$01,$C1,$01,$01,$41
    .byte $C1,$71,$C1,$41,$C1,$51,$51,$51,$C1,$01,$C1,$91,$C1,$01,$C1,$91
    .byte $C1,$51,$C1,$91,$C1,$21,$C1,$71,$C1,$21,$C1,$71,$C1,$21,$21,$71
    .byte $C1,$71,$C1,$71,$C1,$21,$C1,$41,$C1,$21,$C1,$41,$C1,$21,$21,$21
    .byte $71,$01,$C1,$71,$C1,$41,$C1
; data region $1D9669-$1D96B2 (sound): sound data read by the driver for sound $2A* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $41,$C1,$41,$C1,$C1,$41,$21,$C1,$21,$C1,$21,$C1,$C1,$21,$41,$41
    .byte $41,$C1,$21,$C1,$21,$C1,$21,$C1,$71,$C1,$01,$01,$01,$C1,$01,$01
    .byte $01,$C1,$41,$C1,$41,$41,$51,$51,$21,$C1,$21,$C1,$21,$21,$51,$C1
    .byte $51,$41,$51,$C1,$21,$C1,$21,$C1,$41,$C1,$21,$C1,$71,$C1,$01,$C1
    .byte $01,$C1,$01,$01,$01,$01,$FE,$FF
    .addr B0EC_9622             ; 96B1
; data region $1D96B3-$1D96B3 (sound): bank 0EC $96B3: a $FD byte after the loop command ($FE $FF -> $9622), never reached by the driver
    .byte $FD
B0EC_96B4:
    .byte $02,$00
    .addr B0EC_96BE             ; 96B6
    .byte $01
    .addr B0EC_9757             ; 96B9
    .byte $02
    .addr B0EC_97D3             ; 96BC
B0EC_96BE:
    .byte $E9,$30,$EA,$05,$D5,$70,$02,$12,$E3,$90,$B0,$E2,$11,$E3,$90,$B0
    .byte $E2,$01,$E3,$90,$B0,$E2,$10,$E3,$B0,$90,$B0,$E2,$01,$E3,$90,$B0
    .byte $E2,$10,$E3,$B0,$90,$B0,$E2,$01,$41,$15,$40,$20,$11,$41,$E3,$81
    .byte $E2,$40,$20,$11,$41,$E3,$71,$E2,$40,$20,$11,$41,$E3,$81,$E2,$41
    .byte $E3,$93,$C1,$E2,$00,$E3,$A0,$91,$E2,$00,$E3,$A0,$81,$E2,$00,$E3
    .byte $A0,$90,$A0,$E2,$00,$E3,$A0,$81,$E2,$00,$E3,$B0,$90,$A0,$E2,$00
    .byte $E3,$A0,$81,$E2,$51,$E3,$95,$90,$B0,$E2,$00,$E3,$B0,$E2,$00,$20
    .byte $41,$E3,$90,$B0,$E2,$00,$E3,$B0,$E2,$00,$20,$41,$E3,$90,$B0,$E2
    .byte $00,$E3,$B0,$90,$B0,$E2,$00,$E3,$B0,$E2,$00,$20,$41,$E3,$41,$61
    .byte $81,$91
; data region $1D9750-$1D9755 (sound): sound data read by the driver for sound $2B* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $81,$91,$FE,$FF
    .addr B0EC_96BE             ; 9754
; data region $1D9756-$1D9756 (sound): bank 0EC $9756: a $FD byte after the loop command ($FE $FF -> $96BE), never reached by the driver
    .byte $FD
B0EC_9757:
    .byte $EA,$05,$D5,$B1,$17,$72,$C1,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4
    .byte $91,$C1,$41,$C1,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$51,$E3,$01,$E4
    .byte $01,$E3,$01,$E4,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$91,$C1,$91,$C1
    .byte $91,$E3,$41,$01,$41,$E4,$91,$E3,$41,$01,$41,$E4,$91,$C1,$41,$C1
    .byte $41,$C1,$41,$C1,$41
; data region $1D97CC-$1D97D1 (sound): sound data read by the driver for sound $2B* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $C1,$41,$FE,$FF
    .addr B0EC_9757             ; 97D0
; data region $1D97D2-$1D97D2 (sound): bank 0EC $97D2: a $FD byte after the loop command ($FE $FF -> $9757), never reached by the driver
    .byte $FD
B0EC_97D3:
    .byte $EA,$05,$D5,$02,$C1,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3
    .byte $41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3
    .byte $41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$E3
    .byte $41,$E4,$41,$E3,$41,$E4,$91,$E3,$41,$E4,$41,$E3,$41,$E4,$91,$C1
    .byte $41,$C1,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$51,$E3,$01,$E4,$01,$E3
    .byte $01,$E4,$51,$E3,$01,$E4,$01,$E3,$01,$E4,$91,$C1,$91,$C1,$91,$E3
    .byte $41,$01,$41,$E4,$91,$E3,$41,$01,$41,$E4,$91,$C1,$41,$C1,$41,$C1
    .byte $41,$C1,$41
; data region $1D9846-$1D984B (sound): sound data read by the driver for sound $2B* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $C1,$41,$FE,$FF
    .addr B0EC_97D3             ; 984A
; data region $1D984C-$1D984C (sound): bank 0EC $984C: a $FD byte after the loop command ($FE $FF -> $97D3), never reached by the driver
    .byte $FD
B0EC_984D:
    .byte $00,$04
    .addr B0EC_9851             ; 984F
B0EC_9851:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B0EC_986C:
    .byte $00,$04
    .addr B0EC_9870             ; 986E
B0EC_9870:
    .byte $08,$50,$8B,$00,$00,$51,$05,$60,$52,$FF
B0EC_987A:
    .byte $00,$04
    .addr B0EC_987E             ; 987C
B0EC_987E:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B0EC_9892:
    .byte $00,$04
    .addr B0EC_9896             ; 9894
B0EC_9896:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B0EC_989C:
    .byte $00,$04
    .addr B0EC_98A0             ; 989E
B0EC_98A0:
    .byte $02,$A2,$98,$11,$20,$03,$07,$72,$05,$3F,$FF,$52,$27,$A0,$80,$72
    .byte $5D,$FF
B0EC_98B2:
    .byte $00,$04
    .addr B0EC_98B6             ; 98B4
B0EC_98B6:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B0EC_98BC:
    .byte $01,$04
    .addr B0EC_98C3             ; 98BE
    .byte $05
    .addr B0EC_98CF             ; 98C1
B0EC_98C3:
    .byte $01,$70,$A2,$F3,$BA,$83,$97,$53,$37,$23,$17,$FF
B0EC_98CF:
    .byte $01,$AC,$00,$03,$32,$FF
B0EC_98D5:
    .byte $01,$04
    .addr B0EC_98DC             ; 98D7
    .byte $05
    .addr B0EC_98E7             ; 98DA
B0EC_98DC:
    .byte $02,$B0,$84,$50,$0A,$02,$30,$84,$50,$00,$FF
B0EC_98E7:
    .byte $01,$EC,$02,$CF,$B9,$AF,$01,$99,$BF,$02,$79,$6F,$03,$59,$4F,$39
    .byte $2F,$03,$29,$1F,$19,$1F,$FF
B0EC_98FE:
    .byte $01,$04
    .addr B0EC_9905             ; 9900
    .byte $05
    .addr B0EC_9938             ; 9903
B0EC_9905:
    .byte $02,$B0,$82,$F2,$70,$03,$B0,$82,$00,$03,$B0,$82,$23,$B0,$F1,$AB
    .byte $F1,$53,$F1,$AB,$F1,$53,$E1,$AB,$D1,$53,$C1,$AB,$B1,$53,$A1,$AB
    .byte $91,$53,$81,$AB,$71,$53,$61,$AB,$51,$53,$41,$AB,$31,$53,$21,$AB
    .byte $11,$53,$FF
B0EC_9938:
    .byte $01,$EC,$03,$CF,$00,$B9,$AF,$02,$99,$BF,$79,$6F,$59,$4F,$39,$2F
    .byte $29,$1F,$19,$1F,$FF
B0EC_994D:
    .byte $01,$04
    .addr B0EC_9954             ; 994F
    .byte $05
    .addr B0EC_99A5             ; 9952
B0EC_9954:
    .byte $03,$F0,$81,$F0,$FE,$70,$FE,$30,$02,$30,$00,$02,$30,$83,$F0,$8E
    .byte $F0,$97,$F0,$9B,$F0,$AD,$F0,$AD,$F0,$B7,$F0,$CD,$F0,$D9,$F0,$F4
    .byte $E1,$02,$E1,$21,$E1,$32,$E1,$57,$D1,$68,$D1,$97,$D1,$AF,$D1,$E4
    .byte $C2,$01,$C2,$3F,$C2,$61,$C2,$AB,$B2,$D3,$B3,$2B,$B3,$5B,$B3,$C4
    .byte $B3,$FA,$B4,$76,$B4,$BA,$B5,$4E,$B5,$9E,$B6,$4E,$B6,$AE,$B6,$AE
    .byte $FF
B0EC_99A5:
    .byte $03,$5C,$46,$33,$02,$00,$04,$52,$53,$54,$55,$56,$57,$68,$69,$6A
    .byte $6B,$7C,$7D,$7E,$7F,$FF
B0EC_99BB:
    .byte $00,$04
    .addr B0EC_99BF             ; 99BD
B0EC_99BF:
    .byte $01,$30,$F8,$FB,$53,$C0,$63,$8A,$73,$57,$73,$27,$72,$FA,$72,$CF
    .byte $72,$A7,$72,$81,$72,$5D,$72,$3B,$72,$1B,$71,$FD,$0F,$30,$88,$81
    .byte $E0,$81,$E0,$0A,$30,$88,$11,$E0,$21,$E0,$09,$30,$88,$00,$11,$E0
    .byte $01,$30,$F8,$FE,$04
; data region $1D99F4-$1D99F4 (sound): sound data read by the driver for sound $11* $12* $13 (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $FF
B0EC_99F5:
    .byte $00,$04
    .addr B0EC_99F9             ; 99F7
B0EC_99F9:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B0EC_9A36:
    .byte $01,$04
    .addr B0EC_9A3D             ; 9A38
    .byte $05
    .addr B0EC_9A4E             ; 9A3B
B0EC_9A3D:
    .byte $01,$30,$88,$40,$F0,$00,$00,$00,$00,$01,$F0,$88,$20,$0A,$10,$0B
    .byte $FF
B0EC_9A4E:
    .byte $01,$AC,$00,$03,$32,$FF
B0EC_9A54:
    .byte $00,$05
    .addr B0EC_9A58             ; 9A56
B0EC_9A58:
    .byte $01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD,$BC,$EF,$EF,$EE
    .byte $EF,$FF
B0EC_9A6A:
    .byte $00,$04
    .addr B0EC_9A6E             ; 9A6C
B0EC_9A6E:
    .byte $03,$33,$83,$64,$33,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$00
    .byte $FF
B0EC_9A7F:
    .byte $00,$05
    .addr B0EC_9A83             ; 9A81
B0EC_9A83:
    .byte $01,$4E,$6E,$9E,$CE,$EE,$EE,$DE,$CE,$BE,$AE,$9E,$8E,$7E,$7E,$6E
    .byte $5E,$4E,$3E,$2E,$2E,$2E,$06,$FF
; data region $1D9A9B-$1D9A9B (sound): bank 0EC $9A9B: a $FD byte after the $FF end command at $9A9A of the stream $9A83 (sound header $9A7F); the driver stops at $FF and never reads it
    .incbin "baserom.bin", $1D9A9B, $0565   ; never accessed in recorded play
