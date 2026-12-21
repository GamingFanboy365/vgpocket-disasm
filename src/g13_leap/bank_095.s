; Leap -- bank $095, file $12A000-$12BFFF, CPU $8000-$9FFF
; code 3331 bytes, CPU data 1707, graphics 0, untouched 4461
.segment "BANK_095"

; data region $12A000-$12A000 (unused): bank 095 $8000: bank number byte $0A (twice the bank's place in the module, the value the game stores in Addr8000Bank for MapRom8000, which halves it); never read in the recordings and no absolute operand for it in the module's code
    .byte $0A
StopAllSounds:
; clears the six channel priorities $0C19-$0C1E and $0C7C, then SilenceSoundChannels
    LDA #$00                    ; 8001
    STX SndPtr                  ; 8003
    TAX                         ; 8005
B095_8006:
    STA SndChanSound,X          ; 8006
    INX                         ; 8009
    CPX #$06                    ; 800A
    BCC B095_8006               ; 800C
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
; A = sound number ($0C70): pointer table at $90CC, sets up each listed channel whose priority $0C19,X is not higher
    STA SndCurSound             ; 8045
    CMP #$37                    ; 8048
    BCC B095_804F               ; 804A
    JMP PlayDmcSample           ; 804C
B095_804F:
    CMP #$28                    ; 804F
    BCC B095_8056               ; 8051
    JSR StopAllSounds           ; 8053
B095_8056:
    JMP StartSoundTracks        ; 8056
StartSoundTracks:
; sound driver: the sound's track list from a pointer table; each track whose sound outranks the channel's current one gets the channel's data pointer and a reset state
    STX SndScratch              ; 8059
    STY SndScratch+1            ; 805B
    LDA SndCurSound             ; 805D
    ASL A                       ; 8060
    TAY                         ; 8061
    LDA B095_90CC,Y             ; 8062
    STA SndHeaderPtr            ; 8065
    INY                         ; 8067
    LDA B095_90CC,Y             ; 8068
    STA SndHeaderPtr+1          ; 806B
    LDY #$00                    ; 806D
    LDA (SndHeaderPtr),Y        ; 806F
    STA SndTrackCount           ; 8071
B095_8073:
    INY                         ; 8073
    LDA (SndHeaderPtr),Y        ; 8074
    TAX                         ; 8076
    LDA SndCurSound             ; 8077
    CMP SndChanSound,X          ; 807A
    BCS B095_8084               ; 807D
    INY                         ; 807F
    INY                         ; 8080
    JMP B095_80EA               ; 8081
B095_8084:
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
    BEQ B095_80CE               ; 80A0
    LDA #$F8                    ; 80A2
    STA SndPeriodHiLast,X       ; 80A4
    CPX #$05                    ; 80A7
    BEQ B095_80CE               ; 80A9
    LDA #$00                    ; 80AB
    STA SndChanMode,X           ; 80AD
    STA SndVolumeLimit,X        ; 80B0
    STA SndPeriodOffset,X       ; 80B3
    CPX #$04                    ; 80B6
    BEQ B095_80CE               ; 80B8
    STA SndTranspose,X          ; 80BA
    CPX #$02                    ; 80BD
    BEQ B095_80CE               ; 80BF
    STA SndAltDuty,X            ; 80C1
    LDA #$01                    ; 80C4
    STA SndPitchEnvDelay,X      ; 80C6
    LDA #$80                    ; 80C9
    STA SndEchoMode,X           ; 80CB
B095_80CE:
    STY SndPtr                  ; 80CE
    LDY #$00                    ; 80D0
    LDA (SndTrackPtr),Y         ; 80D2
    INY                         ; 80D4
    CMP #$10                    ; 80D5
    BCC B095_80DE               ; 80D7
    CPX #$04                    ; 80D9
    BEQ B095_80DE               ; 80DB
    DEY                         ; 80DD
B095_80DE:
    TYA                         ; 80DE
    STA SndChanFlags,X          ; 80DF
    LDY SndPtr                  ; 80E2
    LDA SndCurSound             ; 80E4
    STA SndChanSound,X          ; 80E7
B095_80EA:
    DEC SndTrackCount           ; 80EA
    BMI B095_80F1               ; 80EC
    JMP B095_8073               ; 80EE
B095_80F1:
    LDX SndScratch              ; 80F1
    LDY SndScratch+1            ; 80F3
    RTS                         ; 80F5
ApplySoundMute:
; sound driver, called when the mute request differs from the mute flag (CMP at $815B): A nonzero -> JMP $8013 (silence the APU); zero -> RestoreChannelVolume-style rewrite of channel 0 (JSR $811C, X = Y = 0) if channel 0 has a sound and channel 4 none; stores A in the channel register-offset byte, not in the mute flag
; data region $12A0F6-$12A10C (unused): bank 095 $80F6-$810C: never-run sound driver routine $80F6 (the mute/unmute step: STA $0C6F, CMP #$00, BEQ $8100, JMP $8013, LDA $0C1D, BNE $8111, LDA $0C19, BEQ $8111, LDX #$00, LDY #$00 (opcode byte only)); its end, JSR $811C / RTS, is noted at $810D; its only caller is JSR $80F6 at $8160, inside the never-run library entry $8142 (noted at $810D and $8142, which nothing reaches): no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $80F6 anywhere else and no branch targets it (the pair at $8161 is that JSR operand); the flags are discarded reads only: $80F6 after the RTS at $80F5, $810C of the page-crossing branch at $81F0
    .byte $8D,$6F,$0C,$C9,$00,$F0,$03,$4C,$13,$80,$AD,$1D,$0C,$D0,$0C,$AD
    .byte $19,$0C,$F0,$07,$A2,$00,$A0
; data region $12A10D-$12A111 (unused): code: end of ApplySoundMute ($80F6: LDY #0 operand, JSR $811C, RTS); its only caller is the JSR at $8160 inside the never-run library entry $8142 (no JSR/JMP, word or immediate pair for $8142 in banks 090-09F)
    .byte $00,$20,$1C,$81,$60
B095_8112:
    LDA #$30                    ; 8112
    STA SQ1_VOL,X               ; 8114
    JSR ApuWriteDelay           ; 8117
    BNE B095_812E               ; 811A
RestoreChannelVolume:
; writes volume $30 if the channel is resting or muted ($0C25,X & $41, $0C7B), else RefreshChannelVolume
    LDA SndChanFlags,X          ; 811C
    AND #$41                    ; 811F
    ORA SndMuteFlag             ; 8121
    BNE B095_8112               ; 8124
    LDA SndChanVolume,X         ; 8126
    JSR RefreshChannelVolume    ; 8129
    LDX #$00                    ; 812C
B095_812E:
    LDA SndPeriodLoLast,X       ; 812E
    STA SQ1_LO,Y                ; 8131
    JSR ApuWriteDelay           ; 8134
    LDA SndPeriodHiLast,X       ; 8137
    ORA #$08                    ; 813A
    STA SQ1_HI,Y                ; 813C
    JMP ApuWriteDelay           ; 813F
; library code that never runs (static decode, see tools/libcode.py)
    LDA SndFrameDivider         ; 8142
    BEQ B095_8158               ; 8145
    INC SndFrameDivCount        ; 8147
    LDA SndFrameDivCount        ; 814A
    CMP SndFrameDivider         ; 814D
    BNE B095_8158               ; 8150
    LDA #$00                    ; 8152
    STA SndFrameDivCount        ; 8154
    RTS                         ; 8157
B095_8158:
    LDA SndMuteRequest          ; 8158
    CMP SndMuteFlag             ; 815B
    BEQ UpdateSoundChannels     ; 815E
    JSR ApplySoundMute          ; 8160
UpdateSoundChannels:
; loops X over six channels (register offset from $8DC7) and runs UpdateSoundChannel for each active one ($0C19,X != 0)
    LDX #$00                    ; 8163
    LDY #$00                    ; 8165
B095_8167:
    STX SndCurChannel           ; 8167
    STY SndCurRegOffset         ; 816A
    LDA SndChanSound,X          ; 816D
    BEQ B095_8175               ; 8170
    JSR UpdateSoundChannel      ; 8172
B095_8175:
    INX                         ; 8175
    CPX #$06                    ; 8176
    BEQ B095_8181               ; 8178
    LDA B095_8DC7,X             ; 817A
    TAY                         ; 817D
    JMP B095_8167               ; 817E
B095_8181:
    RTS                         ; 8181
UpdateSoundChannel:
; counts down note length $0C13,X; at zero reads the channel's data stream ($0C37/$0C3D,X); else steps envelopes
    JSR SelectSoundStubY        ; 8182
    LDA SndMuteFlag             ; 8185
    BEQ B095_8191               ; 8188
    LDA SndChanSound,X          ; 818A
    CMP #$27                    ; 818D
    BNE B095_8181               ; 818F
B095_8191:
    DEC SndNoteTimer,X          ; 8191
    BNE B095_81A8               ; 8194
    LDY #$00                    ; 8196
    LDA SndStreamLo,X           ; 8198
    STA SndStreamPtr            ; 819B
    LDA SndStreamHi,X           ; 819D
    STA SndStreamPtr+1          ; 81A0
    LDA SndChanFlags,X          ; 81A2
    JMP RunSoundStream          ; 81A5
B095_81A8:
    CPX #$02                    ; 81A8
    BEQ B095_821D               ; 81AA
    BCS B095_8181               ; 81AC
    LDA SndChanFlags,X          ; 81AE
    AND #$41                    ; 81B1
    BNE B095_8181               ; 81B3
    LDA SndEchoMode,X           ; 81B5
    BMI B095_81DE               ; 81B8
    LDA SndChanTempo,X          ; 81BA
    STA SndPtr                  ; 81BD
    LDA SndEchoMode,X           ; 81BF
    AND #$10                    ; 81C2
    BEQ B095_81CB               ; 81C4
    LDA SndPtr                  ; 81C6
    ASL A                       ; 81C8
    STA SndPtr                  ; 81C9
B095_81CB:
    LDA SndNoteTimer,X          ; 81CB
B095_81CE:
    SEC                         ; 81CE
    SBC SndPtr                  ; 81CF
    BEQ B095_820D               ; 81D1
    BCS B095_81CE               ; 81D3
B095_81D5:
    LDA SndChanFlags,X          ; 81D5
    AND #$06                    ; 81D8
    CMP #$06                    ; 81DA
    BEQ B095_81ED               ; 81DC
B095_81DE:
    LDA SndChanMode,X           ; 81DE
    AND #$10                    ; 81E1
    BEQ B095_81ED               ; 81E3
    DEC SndPitchEnvDelay,X      ; 81E5
    BNE B095_81ED               ; 81E8
    INC SndPitchEnvDelay,X      ; 81EA
B095_81ED:
    DEC SndVolEnvDelay,X        ; 81ED
    BNE B095_820C               ; 81F0
    INC SndVolEnvDelay,X        ; 81F2
    JSR CheckNoteRelease        ; 81F5
    LDA SndChanFlags,X          ; 81F8
    AND #$06                    ; 81FB
    TAY                         ; 81FD
    LDA B095_8DCD,Y             ; 81FE
    STA SndPtr                  ; 8201
    INY                         ; 8203
    LDA B095_8DCD,Y             ; 8204
    STA SndPtr+1                ; 8207
    JMP (SndPtr)                ; 8209
B095_820C:
    RTS                         ; 820C
B095_820D:
    LDA SndNotePeriodLo,X       ; 820D
    STA SndPeriod               ; 8210
    LDA SndNotePeriodHi,X       ; 8212
    STA SndPeriod+1             ; 8215
    JSR StorePeriodHistory      ; 8217
    JMP B095_81D5               ; 821A
B095_821D:
    INC SndTriangleTick         ; 821D
    LDA SndTriangleTick         ; 8220
    AND #$40                    ; 8223
    BNE B095_8248               ; 8225
    LDA SndTriangleTick         ; 8227
    AND #$0F                    ; 822A
    BNE B095_8248               ; 822C
    LDA SndNoteLevel,X          ; 822E
    BEQ B095_8248               ; 8231
    CMP #$80                    ; 8233
    BCS B095_8248               ; 8235
    LDA SndTriLinear            ; 8237
    SEC                         ; 823A
    SBC #$40                    ; 823B
    BCC B095_8248               ; 823D
    STA SndTriLinear            ; 823F
; data region $12A242-$12A242 (code): sound driver: STA $4008 operand byte after STA SndTriLinear at $823F, reached in line from decoded code into the RTS at $8248
    .byte $8D
; data region $12A243-$12A243 (code): bank 095 $8243: low operand byte ($08) of STA $4008 at $8242, in the triangle-channel code of the sound driver, reached in line when the BCC at $823D is not taken (STA $0C9B at $823F before it and the code after it are identified); not executed in the recordings; its only flag in the recordings is the discarded read of the page-crossing branch at $82C2
    .byte $08
; data region $12A244-$12A247 (code): sound driver: STA $4008 / JSR $8CAB at $8242-$8247, reached in line from the decoded code at $823F before the RTS at $8248
    .byte $40,$20,$AB,$8C
B095_8248:
    RTS                         ; 8248
StepVolumeEnvelope:
; reads envelope table $8E45 (index $0CA9,X, position $0CAD,X) and writes the volume
    LDA SndVolEnvelope,X        ; 8249
    ASL A                       ; 824C
    TAY                         ; 824D
    LDA B095_8E45,Y             ; 824E
    STA SndPtr                  ; 8251
    INY                         ; 8253
    LDA B095_8E45,Y             ; 8254
    STA SndPtr+1                ; 8257
B095_8259:
    LDA SndVolEnvStep,X         ; 8259
    TAY                         ; 825C
    LDA (SndPtr),Y              ; 825D
    CMP #$FB                    ; 825F
    BCS B095_82BE               ; 8261
    CMP #$10                    ; 8263
    BCC B095_826E               ; 8265
    LSR A                       ; 8267
    LSR A                       ; 8268
    LSR A                       ; 8269
    LSR A                       ; 826A
    STA SndVolEnvDelay,X        ; 826B
B095_826E:
    INC SndVolEnvStep,X         ; 826E
    LDA (SndPtr),Y              ; 8271
    AND #$0F                    ; 8273
    BEQ SetChannelVolume        ; 8275
    SEC                         ; 8277
    SBC SndVolumeDrop,X         ; 8278
    BCC B095_8281               ; 827B
    BEQ B095_8281               ; 827D
    BNE SetChannelVolume        ; 827F
B095_8281:
    LDA #$01                    ; 8281
SetChannelVolume:
; stores A in the channel volume $0C6D,X, then RefreshChannelVolume
    STA SndChanVolume,X         ; 8283
RefreshChannelVolume:
; volume $0C6D,X less $0C7F,X, ORed with duty $0C79,X, written to $4000,X unless the channel is taken over
    ORA SndChanVolume,X         ; 8286
    BEQ B095_8293               ; 8289
    SEC                         ; 828B
    SBC SndVolumeLimit,X        ; 828C
    BCC B095_82B0               ; 828F
    BEQ B095_82B0               ; 8291
B095_8293:
    STA SndPtr                  ; 8293
    LDA SndChanMode,X           ; 8295
    AND #$20                    ; 8298
    BNE B095_82B4               ; 829A
    LDA SndPtr                  ; 829C
    ORA SndChanDuty,X           ; 829E
B095_82A1:
    JSR GetChannelRegOffset     ; 82A1
    BCS B095_82AC               ; 82A4
    STA SQ1_VOL,X               ; 82A6
    JSR ApuWriteDelay           ; 82A9
B095_82AC:
    LDX SndCurChannel           ; 82AC
    RTS                         ; 82AF
B095_82B0:
    LDA #$01                    ; 82B0
    BNE B095_8293               ; 82B2
B095_82B4:
    LDA SndAltDuty,X            ; 82B4
    AND #$F0                    ; 82B7
    ORA SndPtr                  ; 82B9
    JMP B095_82A1               ; 82BB
B095_82BE:
    CMP #$FE                    ; 82BE
    BEQ B095_82D0               ; 82C0
    BCS B095_8343               ; 82C2
    INC SndVolEnvStep,X         ; 82C4
    LDA SndVolEnvStep,X         ; 82C7
    STA SndVolEnvLoopStep,X     ; 82CA
    JMP B095_8259               ; 82CD
B095_82D0:
    INY                         ; 82D0
    INC SndVolEnvLoopCount,X    ; 82D1
    LDA (SndPtr),Y              ; 82D4
    CMP SndVolEnvLoopCount,X    ; 82D6
    BNE B095_82EC               ; 82D9
    LDA #$00                    ; 82DB
    STA SndVolEnvLoopCount,X    ; 82DD
    STA SndVolEnvLoopStep,X     ; 82E0
    INC SndVolEnvStep,X         ; 82E3
    INC SndVolEnvStep,X         ; 82E6
    JMP B095_8259               ; 82E9
B095_82EC:
    LDA SndVolEnvLoopStep,X     ; 82EC
    STA SndVolEnvStep,X         ; 82EF
    JMP B095_8259               ; 82F2
B095_82F5:
; data region $12A2F5-$12A308 (code): sound driver routine $82F5, entry 1 of the jump table $8DCD read at $81FE (flags AND #6)
    .byte $DE,$AD,$0C,$30,$49,$DE,$6D,$0C,$30,$06,$BD,$6D,$0C,$4C,$83,$82
    .byte $FE,$6D,$0C,$60
B095_8309:
    LDA SndChanFlags,X          ; 8309
    AND #$02                    ; 830C
    BNE B095_835A               ; 830E
CheckNoteRelease:
; when the note time left $0C13,X drops below $0CB3,X sets bits 1-2 of $0C25,X
    LDA SndChanFlags,X          ; 8310
    AND #$06                    ; 8313
    CMP #$06                    ; 8315
    BEQ B095_834D               ; 8317
    LDA SndNoteTimer,X          ; 8319
    CMP SndReleaseTime,X        ; 831C
    BCS B095_834D               ; 831F
    LDA SndChanFlags,X          ; 8321
    ORA #$06                    ; 8324
    STA SndChanFlags,X          ; 8326
    LDA SndAltDuty,X            ; 8329
    AND #$0C                    ; 832C
    BNE B095_834E               ; 832E
    JMP SetAltDutyFlagFromBit1  ; 8330
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel's mode byte when bit 1 of its release setting is set
    LDA SndAltDuty,X            ; 8333
    AND #$02                    ; 8336
    BEQ B095_8342               ; 8338
    LDA SndChanMode,X           ; 833A
    ORA #$20                    ; 833D
    STA SndChanMode,X           ; 833F
B095_8342:
    RTS                         ; 8342
B095_8343:
    LDA SndChanFlags,X          ; 8343
    ORA #$04                    ; 8346
    AND #$FD                    ; 8348
    STA SndChanFlags,X          ; 834A
B095_834D:
    RTS                         ; 834D
B095_834E:
    LSR A                       ; 834E
    LSR A                       ; 834F
    STA SndPtr                  ; 8350
    JSR SetAltDutyFlagFromBit1  ; 8352
    LDA SndPtr                  ; 8355
    JMP SetChannelVolume        ; 8357
B095_835A:
    LDA SndEchoMode,X           ; 835A
    BMI B095_8389               ; 835D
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
    BNE B095_837B               ; 8377
    ORA #$04                    ; 8379
B095_837B:
    TAY                         ; 837B
    LDA SndPeriodHistLo,Y       ; 837C
    STA SndPeriod               ; 837F
    LDA SndPeriodHistHi,Y       ; 8381
    STA SndPeriod+1             ; 8384
    JSR ForceWriteChannelPeriod ; 8386
B095_8389:
    LDA SndAltDuty,X            ; 8389
    AND #$0C                    ; 838C
    BNE B095_834D               ; 838E
    LDA SndVolEnvelope,X        ; 8390
    BMI B095_83BA               ; 8393
    LDA SndVolEnvStep,X         ; 8395
    BMI B095_83BA               ; 8398
    DEC SndFadeTimer,X          ; 839A
    BEQ B095_83A2               ; 839D
    JMP StepVolumeEnvelope      ; 839F
B095_83A2:
    INC SndVolumeDrop,X         ; 83A2
    LDA SndVolumeDrop,X         ; 83A5
    CMP #$10                    ; 83A8
    BCC B095_83B1               ; 83AA
    LDA #$0F                    ; 83AC
    STA SndVolumeDrop,X         ; 83AE
B095_83B1:
    LDA SndFadeRate,X           ; 83B1
    STA SndFadeTimer,X          ; 83B4
    JMP StepVolumeEnvelope      ; 83B7
B095_83BA:
    DEC SndFadeTimer,X          ; 83BA
    BNE B095_834D               ; 83BD
    LDA SndFadeRate,X           ; 83BF
    STA SndFadeTimer,X          ; 83C2
    DEC SndChanVolume,X         ; 83C5
    BMI B095_83D3               ; 83C8
    LDA #$01                    ; 83CA
    CMP SndChanVolume,X         ; 83CC
    BEQ B095_83D3               ; 83CF
    BCS B095_83D9               ; 83D1
B095_83D3:
    LDA SndChanVolume,X         ; 83D3
    JMP RefreshChannelVolume    ; 83D6
B095_83D9:
    INC SndChanVolume,X         ; 83D9
    RTS                         ; 83DC
StepPitchEnvelope:
; sound driver: next entry of the channel's pitch envelope (same table and loop codes as the volume one); low nibble 0-7 adds, 8-15 subtracts a scaled step from the base period
    LDA SndPitchEnvelope,X      ; 83DD
    ASL A                       ; 83E0
    TAY                         ; 83E1
    LDA B095_8E45,Y             ; 83E2
    STA SndPtr                  ; 83E5
    INY                         ; 83E7
    LDA B095_8E45,Y             ; 83E8
    STA SndPtr+1                ; 83EB
    LDA SndPitchEnvStep,X       ; 83ED
    TAY                         ; 83F0
    LDA (SndPtr),Y              ; 83F1
    CMP #$FB                    ; 83F3
    BCS B095_8469               ; 83F5
    CMP #$10                    ; 83F7
    BCC B095_8402               ; 83F9
    LSR A                       ; 83FB
    LSR A                       ; 83FC
    LSR A                       ; 83FD
    LSR A                       ; 83FE
    STA SndPitchEnvDelay,X      ; 83FF
B095_8402:
    INC SndPitchEnvStep,X       ; 8402
    LDA (SndPtr),Y              ; 8405
    AND #$0F                    ; 8407
    STA SndPtr                  ; 8409
    CMP #$08                    ; 840B
    BCS B095_8416               ; 840D
    JSR ScalePitchStep          ; 840F
    JSR AddPitchStep            ; 8412
    RTS                         ; 8415
B095_8416:
    LDA #$10                    ; 8416
    SEC                         ; 8418
    SBC SndPtr                  ; 8419
    STA SndPtr                  ; 841B
    JSR ScalePitchStep          ; 841D
    JSR SubtractPitchStep       ; 8420
    RTS                         ; 8423
ScalePitchStep:
; sound driver: the step in the temp byte times the channel's pitch multiplier (repeated addition)
    LDA SndPitchEnvScale,X      ; 8424
    TAX                         ; 8427
    LDA SndPtr                  ; 8428
B095_842A:
    DEX                         ; 842A
    BEQ B095_8433               ; 842B
    CLC                         ; 842D
    ADC SndPtr                  ; 842E
    JMP B095_842A               ; 8430
B095_8433:
    LDX SndCurChannel           ; 8433
    STA SndPtr                  ; 8436
    RTS                         ; 8438
AddPitchStep:
; sound driver: period temp = channel base period + A (16-bit)
    CLC                         ; 8439
    ADC SndNotePeriodLo,X       ; 843A
    STA SndPeriod               ; 843D
    BCC B095_8449               ; 843F
    LDA SndNotePeriodHi,X       ; 8441
    STA SndPeriod+1             ; 8444
    INC SndPeriod+1             ; 8446
    RTS                         ; 8448
B095_8449:
    LDA SndNotePeriodHi,X       ; 8449
    STA SndPeriod+1             ; 844C
    RTS                         ; 844E
SubtractPitchStep:
; sound driver: period temp = channel base period - step (16-bit)
    LDA SndNotePeriodLo,X       ; 844F
    SEC                         ; 8452
    SBC SndPtr                  ; 8453
    BCS B095_8461               ; 8455
    STA SndPeriod               ; 8457
    LDA SndNotePeriodHi,X       ; 8459
    STA SndPeriod+1             ; 845C
    DEC SndPeriod+1             ; 845E
    RTS                         ; 8460
B095_8461:
    STA SndPeriod               ; 8461
    LDA SndNotePeriodHi,X       ; 8463
    STA SndPeriod+1             ; 8466
    RTS                         ; 8468
B095_8469:
    CMP #$FE                    ; 8469
    BEQ B095_847B               ; 846B
    BCS B095_84A0               ; 846D
    INC SndPitchEnvStep,X       ; 846F
    LDA SndPitchEnvStep,X       ; 8472
    STA SndPitchEnvLoopStep,X   ; 8475
    JMP StepPitchEnvelope       ; 8478
B095_847B:
    INY                         ; 847B
    INC SndPitchEnvLoopCount,X  ; 847C
    LDA (SndPtr),Y              ; 847F
    CMP SndPitchEnvLoopCount,X  ; 8481
    BNE B095_8497               ; 8484
    LDA #$00                    ; 8486
    STA SndPitchEnvLoopCount,X  ; 8488
    STA SndPitchEnvLoopStep,X   ; 848B
    INC SndPitchEnvStep,X       ; 848E
    INC SndPitchEnvStep,X       ; 8491
    JMP StepPitchEnvelope       ; 8494
B095_8497:
    LDA SndPitchEnvLoopStep,X   ; 8497
    STA SndPitchEnvStep,X       ; 849A
    JMP StepPitchEnvelope       ; 849D
B095_84A0:
    LDA #$FF                    ; 84A0
    STA SndPitchEnvDelay,X      ; 84A2
    RTS                         ; 84A5
RunSoundStream:
; sound driver: bit 0 of the channel flags (in A) picks ParseCommandsFormat1 or ParseCommandsFormat0
    LSR A                       ; 84A6
    BCC ParseCommandsFormat0    ; 84A7
    JMP ParseCommandsFormat1    ; 84A9
ParseCommandsFormat0:
; sound driver: channel data with flag bit 0 clear: $C0-$FF commands through a jump table, other bytes are notes (StartNote); channel 3 has its own $Dx/$Ex/$Fx set
    LDA SndCurChannel           ; 84AC
    CMP #$03                    ; 84AF
    BEQ B095_84D9               ; 84B1
    LDA (SndStreamPtr),Y        ; 84B3
    AND #$F0                    ; 84B5
    CMP #$C0                    ; 84B7
    BCS B095_84BE               ; 84B9
    JMP StartNote               ; 84BB
B095_84BE:
    AND #$30                    ; 84BE
    LSR A                       ; 84C0
    LSR A                       ; 84C1
    LSR A                       ; 84C2
    TAX                         ; 84C3
    LDA B095_8DE1,X             ; 84C4
    STA SndPtr                  ; 84C7
    INX                         ; 84C9
    LDA B095_8DE1,X             ; 84CA
    STA SndPtr+1                ; 84CD
    LDX SndCurChannel           ; 84CF
    LDA (SndStreamPtr),Y        ; 84D2
    AND #$0F                    ; 84D4
    JMP (SndPtr)                ; 84D6
B095_84D9:
    LDA (SndStreamPtr),Y        ; 84D9
    AND #$F0                    ; 84DB
    CMP #$F0                    ; 84DD
    BNE B095_84EF               ; 84DF
    LDA (SndStreamPtr),Y        ; 84E1
    AND #$0F                    ; 84E3
    CMP #$0B                    ; 84E5
    BCS B095_84EC               ; 84E7
    JMP SetNoteLengthFromStream ; 84E9
B095_84EC:
    JMP RunStreamControl        ; 84EC
B095_84EF:
    CMP #$E0                    ; 84EF
    BEQ B095_8535               ; 84F1
    CMP #$D0                    ; 84F3
    BEQ B095_84FA               ; 84F5
    JMP SetNoteLengthFromStream ; 84F7
B095_84FA:
    LDA (SndStreamPtr),Y        ; 84FA
    AND #$0F                    ; 84FC
    STA SndChanTempo,X          ; 84FE
    LDA SndChanFlags,X          ; 8501
    AND #$7F                    ; 8504
    STA SndChanFlags,X          ; 8506
    INY                         ; 8509
    JMP B095_84D9               ; 850A
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; 850D
    LSR A                       ; 850F
    .byte $4A,$4A,$4A,$C9,$0F,$D0,$06,$A9,$0F,$8D,$15,$40,$60,$C9,$0C,$D0
    .byte $01,$60,$AA,$AD,$28,$0C,$30,$38,$BD
; data region $12A529-$12A52E (code): sound driver: continuation of PlayDrumNote $850D (reached by the JMP at $88A1 and in line), not decoded by disasm.py
    .byte $BB,$8D,$AE,$6A,$0C,$C9
; data region $12A52F-$12A52F (code): bank 095 $852F: operand byte ($37) of CMP #$37 at $852E, in the drum-note code $850D-$8534 of the sound driver (LDX $0C6A at $852B, CMP #$37, BCS $8567, JMP $8CFA), reached in line from the table read LDA $8DBB,X at $8528; that code did not run in the recordings; its only flag in the recordings is the discarded read of the page-crossing branch at $85BA
    .byte $37
; data region $12A530-$12A534 (code): sound driver: continuation of PlayDrumNote $850D (reached by the JMP at $88A1 and in line), not decoded by disasm.py
    .byte $B0,$35,$4C,$FA,$8C
B095_8535:
    LDA SndChanFlags,X          ; 8535
    ORA #$80                    ; 8538
    STA SndChanFlags,X          ; 853A
    LDA (SndStreamPtr),Y        ; 853D
    AND #$0F                    ; 853F
    CMP #$04                    ; 8541
    BNE B095_854E               ; 8543
    LDA #$03                    ; 8545
    STA SndDrumKitOffset        ; 8547
B095_854A:
    INY                         ; 854A
    JMP B095_84D9               ; 854B
B095_854E:
    CMP #$03                    ; 854E
    BNE B095_8557               ; 8550
    LDA #$0F                    ; 8552
    STA SndDrumKitOffset        ; 8554
B095_8557:
    BNE B095_854A               ; 8557
    LDA #$1B                    ; 8559
    STA SndDrumKitOffset        ; 855B
    BNE B095_854A               ; 855E
    TXA                         ; 8560
    CLC                         ; 8561
    ADC SndDrumKitOffset        ; 8562
    BNE B095_8570               ; 8565
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 8567
    SBC #$35                    ; 8568
    STA SndCurSound             ; 856A
    LDA SndCurSound             ; 856D
B095_8570:
    ASL A                       ; 8570
    ASL A                       ; 8571
    TAX                         ; 8572
    LDA #$0F                    ; 8573
    STA SND_CHN                 ; 8575
    LDA B095_900F,X             ; 8578
    STA DMC_FREQ                ; 857B
    LDA B095_9010,X             ; 857E
    STA DMC_RAW                 ; 8581
    LDA B095_9011,X             ; 8584
    STA DMC_START               ; 8587
    LDA B095_9012,X             ; 858A
    STA DMC_LEN                 ; 858D
    LDA #$1F                    ; 8590
    STA SND_CHN                 ; 8592
    LDX #$03                    ; 8595
    RTS                         ; 8597
ParseCommandsFormat1:
; sound driver: channel data with flag bit 0 set: $F0-$FA note lengths, $FB-$FF RunStreamControl, high nibble 0 sets length/duty/sweep, other bytes notes
    LDA (SndStreamPtr),Y        ; 8598
    CMP #$E6                    ; 859A
    BCS B095_85A1               ; 859C
    JMP B095_85B6               ; 859E
B095_85A1:
    CMP #$F0                    ; 85A1
    BCC B095_85B2               ; 85A3
    AND #$0F                    ; 85A5
    CMP #$0B                    ; 85A7
    BCC B095_85AE               ; 85A9
    JMP RunStreamControl        ; 85AB
B095_85AE:
    LDA (SndStreamPtr),Y        ; 85AE
    BNE B095_85B6               ; 85B0
B095_85B2:
    CPX #$05                    ; 85B2
    BEQ B095_85B6               ; 85B4
B095_85B6:
    AND #$F0                    ; 85B6
    CMP #$00                    ; 85B8
    BNE B095_862F               ; 85BA
    LDA (SndStreamPtr),Y        ; 85BC
    AND #$0F                    ; 85BE
    BNE B095_85C5               ; 85C0
    JMP B095_862F               ; 85C2
B095_85C5:
    STA SndChanTempo,X          ; 85C5
    LDA SndChanFlags,X          ; 85C8
    AND #$F9                    ; 85CB
    STA SndChanFlags,X          ; 85CD
    INY                         ; 85D0
    LDA (SndStreamPtr),Y        ; 85D1
    CPX #$02                    ; 85D3
    BEQ B095_861D               ; 85D5
    CPX #$05                    ; 85D7
    BNE B095_85E3               ; 85D9
    LDA #$30                    ; 85DB
    STA SndChanDuty,X           ; 85DD
    JMP B095_8627               ; 85E0
B095_85E3:
    STA SndChanDuty,X           ; 85E3
    INY                         ; 85E6
    LDA (SndStreamPtr),Y        ; 85E7
    CMP #$88                    ; 85E9
    BEQ B095_8610               ; 85EB
    LDA SndChanFlags,X          ; 85ED
    ORA #$80                    ; 85F0
    STA SndChanFlags,X          ; 85F2
    LDA (SndStreamPtr),Y        ; 85F5
B095_85F7:
    CPX #$04                    ; 85F7
    BNE B095_85FE               ; 85F9
    STA SndSweepCh4             ; 85FB
B095_85FE:
    JSR GetChannelRegOffset     ; 85FE
    BCS B095_8609               ; 8601
    STA SQ1_SWEEP,X             ; 8603
    JSR ApuWriteDelay           ; 8606
B095_8609:
    LDX SndCurChannel           ; 8609
    INY                         ; 860C
B095_860D:
    JMP ParseCommandsFormat1    ; 860D
B095_8610:
    LDA SndChanFlags,X          ; 8610
    AND #$7F                    ; 8613
    STA SndChanFlags,X          ; 8615
    LDA #$7F                    ; 8618
    JMP B095_85F7               ; 861A
B095_861D:
    STA TRI_LINEAR              ; 861D
    JSR ApuWriteDelay           ; 8620
    INY                         ; 8623
    JMP ParseCommandsFormat1    ; 8624
B095_8627:
    CMP #$00                    ; 8627
    BNE B095_860D               ; 8629
    INY                         ; 862B
    JMP ParseCommandsFormat1    ; 862C
B095_862F:
    CPX #$05                    ; 862F
    BNE B095_863A               ; 8631
    LDA (SndStreamPtr),Y        ; 8633
    CMP #$10                    ; 8635
    BNE B095_863A               ; 8637
    INY                         ; 8639
B095_863A:
    LDA SndChanTempo,X          ; 863A
    STA SndNoteTimer,X          ; 863D
    LDA (SndStreamPtr),Y        ; 8640
    CPX #$02                    ; 8642
    BEQ B095_8669               ; 8644
    LSR A                       ; 8646
    LSR A                       ; 8647
    LSR A                       ; 8648
    LSR A                       ; 8649
    STA SndNoteLevel,X          ; 864A
    CPX #$05                    ; 864D
    BEQ B095_865B               ; 864F
    LDA SndChanDuty,X           ; 8651
    AND #$10                    ; 8654
    BEQ B095_8685               ; 8656
    LDA SndNoteLevel,X          ; 8658
B095_865B:
    ORA SndChanDuty,X           ; 865B
B095_865E:
    JSR GetChannelRegOffset     ; 865E
    BCS B095_8669               ; 8661
    STA SQ1_VOL,X               ; 8663
    JSR ApuWriteDelay           ; 8666
B095_8669:
    LDX SndCurChannel           ; 8669
    LDA (SndStreamPtr),Y        ; 866C
    AND #$0F                    ; 866E
    CPX #$05                    ; 8670
    BEQ B095_867D               ; 8672
    STA SndPeriod+1             ; 8674
    LDA (SndStreamPtr),Y        ; 8676
    BEQ B095_867D               ; 8678
    INY                         ; 867A
    LDA (SndStreamPtr),Y        ; 867B
B095_867D:
    STA SndPeriod               ; 867D
    JSR WriteChannelPeriod      ; 867F
    JMP AdvanceChannelPointer   ; 8682
B095_8685:
    LDA SndChanDuty,X           ; 8685
    JMP B095_865E               ; 8688
StartTriangleNote:
; sound driver: triangle linear counter from the command's low nibble times the channel setting (capped) to $4008, then SetNotePeriod
    LDA (SndStreamPtr),Y        ; 868B
    AND #$0F                    ; 868D
    TAX                         ; 868F
    INX                         ; 8690
    LDA #$00                    ; 8691
    STA SndTriangleTick         ; 8693
    LDA SndNoteLevel+2          ; 8696
    STA SndPtr                  ; 8699
    BEQ B095_86B4               ; 869B
    CMP #$80                    ; 869D
    BCS B095_86CB               ; 869F
    INC SndPtr                  ; 86A1
    LDA SndPtr                  ; 86A3
B095_86A5:
    DEX                         ; 86A5
    BEQ B095_86B0               ; 86A6
    CLC                         ; 86A8
    ADC SndPtr                  ; 86A9
    BCS B095_86B4               ; 86AB
    JMP B095_86A5               ; 86AD
B095_86B0:
    CMP #$80                    ; 86B0
    BCC B095_86B6               ; 86B2
B095_86B4:
    LDA #$90                    ; 86B4
B095_86B6:
    STA TRI_LINEAR              ; 86B6
    JSR ApuWriteDelay           ; 86B9
    STA SndTriLinear            ; 86BC
    LDX SndCurChannel           ; 86BF
    LDA SndChanMode,X           ; 86C2
    BPL B095_86C8               ; 86C5
    RTS                         ; 86C7
B095_86C8:
    JMP SetNotePeriod           ; 86C8
B095_86CB:
    SEC                         ; 86CB
    SBC #$80                    ; 86CC
    JMP B095_86B6               ; 86CE
B095_86D1:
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
    JMP SetNotePeriod           ; 86F6
SetAltDutyFlagFromBit0:
; sound driver: clears bit 5 of the channel's mode byte and sets it again when bit 0 of its release setting is set
    LDA SndChanMode,X           ; 86F9
    AND #$DF                    ; 86FC
    STA SndChanMode,X           ; 86FE
    LDA SndAltDuty,X            ; 8701
    LSR A                       ; 8704
    BCC B095_870F               ; 8705
    LDA SndChanMode,X           ; 8707
    ORA #$20                    ; 870A
    STA SndChanMode,X           ; 870C
B095_870F:
    RTS                         ; 870F
B095_8710:
    AND #$7F                    ; 8710
    STA SndScratch              ; 8712
    TXA                         ; 8714
    SEC                         ; 8715
    SBC SndScratch              ; 8716
    BCS B095_8782               ; 8718
    SEC                         ; 871A
    SBC #$E8                    ; 871B
    TAX                         ; 871D
    LDA B095_8DE9,X             ; 871E
    STA SndPeriod               ; 8721
    INX                         ; 8723
    LDA B095_8DE9,X             ; 8724
    STA SndPeriod+1             ; 8727
    JMP B095_878E               ; 8729
StartNote:
; sound driver: note byte: SetNoteLengthFromCommand; StartTriangleNote for channel 2, else restart the volume envelope; then SetNotePeriod
    JSR SetNoteLengthFromStream ; 872C
    CPX #$02                    ; 872F
    BNE B095_8736               ; 8731
    JMP StartTriangleNote       ; 8733
B095_8736:
    JSR SetAltDutyFlagFromBit0  ; 8736
    LDA SndVolEnvelope,X        ; 8739
    BMI B095_86D1               ; 873C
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
SetNotePeriod:
; sound driver: high nibble of the note byte (+ transpose) indexes the period table, shifted right for the octave; kept as base period, pitch envelope, WriteChannelPeriod, SetTrackPointerAfterY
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
    BEQ B095_8783               ; 8779
    BMI B095_8710               ; 877B
    TXA                         ; 877D
    CLC                         ; 877E
    ADC SndTranspose,Y          ; 877F
B095_8782:
    TAX                         ; 8782
B095_8783:
    LDA B095_8E01,X             ; 8783
    STA SndPeriod               ; 8786
    INX                         ; 8788
    LDA B095_8E01,X             ; 8789
    STA SndPeriod+1             ; 878C
B095_878E:
    PLA                         ; 878E
    TAY                         ; 878F
    LDX SndCurChannel           ; 8790
    LDA SndOctave,X             ; 8793
    TAX                         ; 8796
B095_8797:
    CPX #$05                    ; 8797
    BEQ B095_87A2               ; 8799
    LSR SndPeriod+1             ; 879B
    ROR SndPeriod               ; 879D
    INX                         ; 879F
    BNE B095_8797               ; 87A0
B095_87A2:
    LDX SndCurChannel           ; 87A2
    LDA SndPeriod               ; 87A5
    STA SndNotePeriodLo,X       ; 87A7
    LDA SndPeriod+1             ; 87AA
    STA SndNotePeriodHi,X       ; 87AC
    CPX #$02                    ; 87AF
    BEQ B095_87CE               ; 87B1
    LDA SndEchoMode,X           ; 87B3
    BMI B095_87BB               ; 87B6
    JSR StorePeriodHistory      ; 87B8
B095_87BB:
    LDA SndChanMode,X           ; 87BB
    AND #$10                    ; 87BE
    BEQ B095_87CE               ; 87C0
    LDA SndPitchEnvDelaySet,X   ; 87C2
    BNE B095_87CE               ; 87C5
    TYA                         ; 87C7
    PHA                         ; 87C8
    JSR StepPitchEnvelope       ; 87C9
    PLA                         ; 87CC
    TAY                         ; 87CD
B095_87CE:
    JSR WriteChannelPeriod      ; 87CE
    JMP AdvanceChannelPointer   ; 87D1
WriteChannelPeriod:
; writes the period in $9E/$9F to $4002/$4003 of the channel (via GetChannelRegOffset)
    CPX #$05                    ; 87D4
    BEQ ForceWriteChannelPeriod ; 87D6
    JSR ApplyPeriodOffset       ; 87D8
    CPX #$02                    ; 87DB
    BEQ ForceWriteChannelPeriod ; 87DD
    LDA SndChanMode,X           ; 87DF
    AND #$10                    ; 87E2
    BEQ B095_87EE               ; 87E4
    LDA SndPitchEnvDelay,X      ; 87E6
    CMP #$FF                    ; 87E9
    BNE B095_87EE               ; 87EB
    RTS                         ; 87ED
B095_87EE:
    LDA SndPeriod+1             ; 87EE
    CMP SndPeriodHiLast,X       ; 87F0
    BNE B095_8807               ; 87F3
    LDA SndChanFlags,X          ; 87F5
    AND #$81                    ; 87F8
    CMP #$81                    ; 87FA
    BEQ ForceWriteChannelPeriod ; 87FC
    LDA SndChanDuty,X           ; 87FE
    AND #$10                    ; 8801
    BNE B095_8817               ; 8803
ForceWriteChannelPeriod:
; sound driver: second half of WriteChannelPeriod without the unchanged-high-byte test; called with a period taken from the period history
    LDA SndPeriod+1             ; 8805
B095_8807:
    STA SndPeriodHiLast,X       ; 8807
    ORA #$08                    ; 880A
    JSR GetChannelRegOffset     ; 880C
    BCS B095_8817               ; 880F
    STA SQ1_HI,X                ; 8811
    JSR ApuWriteDelay           ; 8814
B095_8817:
    LDA SndPeriod               ; 8817
    LDX SndCurChannel           ; 8819
    CPX #$02                    ; 881C
    BCS B095_8823               ; 881E
    STA SndPeriodLoLast,X       ; 8820
B095_8823:
    JSR GetChannelRegOffset     ; 8823
    BCS B095_882E               ; 8826
    STA SQ1_LO,X                ; 8828
    JSR ApuWriteDelay           ; 882B
B095_882E:
    LDX SndCurChannel           ; 882E
    RTS                         ; 8831
StorePeriodHistory:
; sound driver: period into the channel's four-entry ring at the current index (all four when flagged), index + 1 mod 4
    STY SndPtr                  ; 8832
    LDA SndPeriodHistIndex,X    ; 8834
    CPX #$01                    ; 8837
    BNE B095_883D               ; 8839
    ORA #$04                    ; 883B
B095_883D:
    TAY                         ; 883D
    LDA SndPeriod+1             ; 883E
    STA SndPeriodHistHi,Y       ; 8840
    LDA SndPeriod               ; 8843
    STA SndPeriodHistLo,Y       ; 8845
    LDA SndEchoMode,X           ; 8848
    AND #$40                    ; 884B
    BEQ B095_886A               ; 884D
    LDA SndEchoMode,X           ; 884F
    AND #$BF                    ; 8852
    STA SndEchoMode,X           ; 8854
    LDA #$03                    ; 8857
    STA SndScratch              ; 8859
B095_885B:
    INY                         ; 885B
    LDA SndPeriod+1             ; 885C
    STA SndPeriodHistHi,Y       ; 885E
    LDA SndPeriod               ; 8861
    STA SndPeriodHistLo,Y       ; 8863
    DEC SndScratch              ; 8866
    BNE B095_885B               ; 8868
B095_886A:
    LDY SndPtr                  ; 886A
    INC SndPeriodHistIndex,X    ; 886C
    LDA SndPeriodHistIndex,X    ; 886F
    AND #$03                    ; 8872
    STA SndPeriodHistIndex,X    ; 8874
    RTS                         ; 8877
ApplyPeriodOffset:
; adds the channel's pitch offset $0C98,X to the period in $9E/$9F
    LDA SndPeriodOffset,X       ; 8878
    STA SndPtr                  ; 887B
    BEQ B095_8890               ; 887D
    BPL B095_8891               ; 887F
    AND #$7F                    ; 8881
    STA SndPtr                  ; 8883
    LDA SndPeriod               ; 8885
    CLC                         ; 8887
    ADC SndPtr                  ; 8888
    STA SndPeriod               ; 888A
    BCC B095_8890               ; 888C
    INC SndPeriod+1             ; 888E
B095_8890:
    RTS                         ; 8890
B095_8891:
    LDA SndPeriod               ; 8891
    SEC                         ; 8893
    SBC SndPtr                  ; 8894
    STA SndPeriod               ; 8896
    BCS B095_889C               ; 8898
    DEC SndPeriod+1             ; 889A
B095_889C:
    RTS                         ; 889C
B095_889D:
    JSR AdvanceChannelPointer   ; 889D
    DEY                         ; 88A0
    JMP PlayDrumNote            ; 88A1
SetNoteLengthFromStream:
; low nibble of the data byte at ($92),Y, then SetNoteLength
    LDA (SndStreamPtr),Y        ; 88A4
    AND #$0F                    ; 88A6
SetNoteLength:
; note length $0C13,X = A times the channel tempo $0C1F,X; sets the release point $0CB3,X
    STA SndPtr                  ; 88A8
    BEQ B095_88B9               ; 88AA
    LDA SndChanTempo,X          ; 88AC
B095_88AF:
    CLC                         ; 88AF
    ADC SndChanTempo,X          ; 88B0
    DEC SndPtr                  ; 88B3
    BNE B095_88AF               ; 88B5
    BEQ B095_88BC               ; 88B7
B095_88B9:
    LDA SndChanTempo,X          ; 88B9
B095_88BC:
    STA SndNoteTimer,X          ; 88BC
    CPX #$02                    ; 88BF
    BCS B095_88DE               ; 88C1
    LDA SndChanMode,X           ; 88C3
    AND #$10                    ; 88C6
    BEQ B095_88DE               ; 88C8
    LDA SndPitchEnvDelaySet,X   ; 88CA
    STA SndPitchEnvDelay,X      ; 88CD
    INC SndPitchEnvDelay,X      ; 88D0
    LDA #$00                    ; 88D3
    STA SndPitchEnvStep,X       ; 88D5
    STA SndPitchEnvLoopCount,X  ; 88D8
    STA SndPitchEnvLoopStep,X   ; 88DB
B095_88DE:
    CPX #$02                    ; 88DE
    BEQ B095_88F4               ; 88E0
    CPX #$03                    ; 88E2
    BEQ B095_889D               ; 88E4
    LDA SndReleaseFraction,X    ; 88E6
    JSR ScaleNoteLength         ; 88E9
    STA SndReleaseTime,X        ; 88EC
    LDA #$01                    ; 88EF
    STA SndFadeTimer,X          ; 88F1
B095_88F4:
    RTS                         ; 88F4
ScaleNoteLength:
; ($0C13,X * (A & $0F)) / 16 into A
    AND #$0F                    ; 88F5
    STA SndPtr                  ; 88F7
    LDA #$00                    ; 88F9
    STA SndScratch              ; 88FB
    STA SndScratch+1            ; 88FD
B095_88FF:
    DEC SndPtr                  ; 88FF
    BMI B095_8911               ; 8901
    CLC                         ; 8903
    LDA SndNoteTimer,X          ; 8904
    ADC SndScratch              ; 8907
    STA SndScratch              ; 8909
    BCC B095_88FF               ; 890B
    INC SndScratch+1            ; 890D
    BNE B095_88FF               ; 890F
B095_8911:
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
; X = APU register offset of channel X (table $8DC7); carry set if channel 0 is overridden ($0C1D != 0)
    PHA                         ; 8920
    CPX #$00                    ; 8921
    BEQ B095_892C               ; 8923
B095_8925:
    CLC                         ; 8925
B095_8926:
    LDA B095_8DC7,X             ; 8926
    TAX                         ; 8929
    PLA                         ; 892A
    RTS                         ; 892B
B095_892C:
    LDA SndChanSound+4          ; 892C
    BEQ B095_8925               ; 892F
    SEC                         ; 8931
    BNE B095_8926               ; 8932
B095_8934:
    JSR SetNoteLength           ; 8934
    LDA #$00                    ; 8937
    CPX #$02                    ; 8939
    BNE B095_8943               ; 893B
    JSR SilenceTriangle         ; 893D
    JMP B095_8950               ; 8940
B095_8943:
    LDA #$30                    ; 8943
    JSR GetChannelRegOffset     ; 8945
    BCS B095_8950               ; 8948
    STA SQ1_VOL,X               ; 894A
    JSR ApuWriteDelay           ; 894D
B095_8950:
    LDX SndCurChannel           ; 8950
    LDA SndChanFlags,X          ; 8953
    ORA #$40                    ; 8956
    STA SndChanFlags,X          ; 8958
    JMP AdvanceChannelPointer   ; 895B
B095_895E:
    STA SndChanTempo,X          ; 895E
    INY                         ; 8961
    LDA (SndStreamPtr),Y        ; 8962
    CPX #$02                    ; 8964
    BEQ B095_89BD               ; 8966
    AND #$F0                    ; 8968
    STA SndChanDuty,X           ; 896A
    LDA (SndStreamPtr),Y        ; 896D
    AND #$0F                    ; 896F
    STA SndNoteLevel,X          ; 8971
    INY                         ; 8974
    LDA (SndStreamPtr),Y        ; 8975
    AND #$40                    ; 8977
    BNE B095_8980               ; 8979
    LDA (SndStreamPtr),Y        ; 897B
    JMP B095_898C               ; 897D
B095_8980:
    LDA SndChanMode,X           ; 8980
    ORA #$80                    ; 8983
    STA SndChanMode,X           ; 8985
    LDA (SndStreamPtr),Y        ; 8988
    AND #$BF                    ; 898A
B095_898C:
    STA SndVolEnvelope,X        ; 898C
    BPL B095_8995               ; 898F
    LDA #$00                    ; 8991
    BEQ B095_8998               ; 8993
B095_8995:
    LDA SndNoteLevel,X          ; 8995
B095_8998:
    STA SndVolumeLimit,X        ; 8998
    INY                         ; 899B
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
    BNE B095_89B6               ; 89AF
    LDA #$01                    ; 89B1
    STA SndFadeRate,X           ; 89B3
B095_89B6:
    STA SndFadeTimer,X          ; 89B6
    INY                         ; 89B9
    JMP ParseCommandsFormat0    ; 89BA
B095_89BD:
    STA SndNoteLevel+2          ; 89BD
    INY                         ; 89C0
    JMP ParseCommandsFormat0    ; 89C1
B095_89C4:
    STA SndPtr                  ; 89C4
    LDA SndChanMode,X           ; 89C6
    AND #$7F                    ; 89C9
    STA SndChanMode,X           ; 89CB
    LDA SndPtr                  ; 89CE
    CMP #$06                    ; 89D0
    BCS B095_89DB               ; 89D2
    STA SndOctave,X             ; 89D4
    INY                         ; 89D7
    JMP ParseCommandsFormat0    ; 89D8
B095_89DB:
    AND #$0F                    ; 89DB
    SEC                         ; 89DD
    SBC #$06                    ; 89DE
    ASL A                       ; 89E0
    TAX                         ; 89E1
    LDA B095_89F3,X             ; 89E2
    STA SndPtr                  ; 89E5
    INX                         ; 89E7
    LDA B095_89F3,X             ; 89E8
    STA SndPtr+1                ; 89EB
    LDX SndCurChannel           ; 89ED
    JMP (SndPtr)                ; 89F0
B095_89F3:
; data region $12A9F3-$12A9F8 (table): jump table of commands $E6-$EF, 10 words at $89F3, entries 0-2, read at $89E2 with (low nibble - 6) * 2
    .addr B095_8A07             ; 89F3
    .addr B095_8A1E             ; 89F5
    .addr B095_8A30             ; 89F7
    .addr B095_8A34             ; 89F9
    .addr B095_8A66             ; 89FB
; data region $12A9FD-$12A9FF (table): bank 095 $89FD-$89FF: entry 5 (word $8A79, command $EB) and the low byte of entry 6 (word $8AC9, command $EC) of the sound driver's 10-word command jump table $89F3 (commands $E6-$EF), read by LDA $89F3,X at $89E2 with X = (low nibble - 6) * 2 (AND #$0F, SEC, SBC #$06, ASL A, TAX at $89DB-$89E1, taken when the nibble is 6 or more: BCS at $89D2), so X = 0-18 covers all ten words; entries 0-2 are noted at $89F3 and the rest, from the high byte of entry 6, at $8A00; the sound data played in the recordings uses neither command; the one flag, on $89FF, is the discarded read of the page-crossing branch at $890B
    .addr B095_8A79             ; 89FD
    .byte $C9
; data region $12AA00-$12AA06 (table): jump table of commands $E6-$EF at $89F3, high byte of entry 6 and entries 7-9, read at $89E2 with (low nibble - 6) * 2
    .byte $8A,$F9,$8A,$06,$8B,$F9,$8A
B095_8A07:
; data region $12AA07-$12AA33 (code): sound driver command handlers $8A07, $8A1E and $8A30, listed in the command jump table $89F3
    .byte $C8,$B1,$92,$9D,$1F,$0C,$BD,$84,$0C,$10,$08,$BD,$1F,$0C,$29,$0F
    .byte $9D,$1F,$0C,$C8,$4C,$AC,$84
B095_8A1E:
    .byte $C8,$B1,$92,$9D,$A9,$0C,$BD,$84,$0C,$29,$7F,$9D,$84,$0C,$C8,$4C
    .byte $AC,$84
B095_8A30:
    .byte $C8,$4C,$9C,$89
B095_8A34:
    INY                         ; 8A34
    LDA (SndStreamPtr),Y        ; 8A35
    BEQ B095_8A4E               ; 8A37
    AND #$0F                    ; 8A39
    BEQ B095_8A5E               ; 8A3B
    LDA (SndStreamPtr),Y        ; 8A3D
    STA SndAltDuty,X            ; 8A3F
    LDA SndChanMode,X           ; 8A42
    ORA #$20                    ; 8A45
    STA SndChanMode,X           ; 8A47
B095_8A4A:
    INY                         ; 8A4A
    JMP ParseCommandsFormat0    ; 8A4B
B095_8A4E:
    LDA SndChanMode,X           ; 8A4E
    AND #$DF                    ; 8A51
    STA SndChanMode,X           ; 8A53
    LDA #$00                    ; 8A56
    STA SndAltDuty,X            ; 8A58
    JMP B095_8A4A               ; 8A5B
B095_8A5E:
    LDA (SndStreamPtr),Y        ; 8A5E
    STA SndChanDuty,X           ; 8A60
    JMP B095_8A4A               ; 8A63
B095_8A66:
    INY                         ; 8A66
    LDA (SndStreamPtr),Y        ; 8A67
    BMI B095_8A73               ; 8A69
    ASL A                       ; 8A6B
B095_8A6C:
    STA SndTranspose,X          ; 8A6C
    INY                         ; 8A6F
    JMP ParseCommandsFormat0    ; 8A70
B095_8A73:
    ASL A                       ; 8A73
    ORA #$80                    ; 8A74
    JMP B095_8A6C               ; 8A76
B095_8A79:
; library code that never runs (static decode, see tools/libcode.py)
    INY                         ; 8A79
    LDA (SndStreamPtr),Y        ; 8A7A
    BEQ B095_8ABD               ; 8A7C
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
    BEQ B095_8AAF               ; 8A97
    STA SndPtr                  ; 8A99
    DEC SndPtr                  ; 8A9B
    BEQ B095_8AAC               ; 8A9D
    LDA SndChanTempo,X          ; 8A9F
    CLC                         ; 8AA2
B095_8AA3:
    ADC SndChanTempo,X          ; 8AA3
    DEC SndPtr                  ; 8AA6
    BNE B095_8AA3               ; 8AA8
    BEQ B095_8AAF               ; 8AAA
B095_8AAC:
    LDA SndChanTempo,X          ; 8AAC
B095_8AAF:
    STA SndPitchEnvDelaySet,X   ; 8AAF
    LDA (SndStreamPtr),Y        ; 8AB2
    AND #$0F                    ; 8AB4
    STA SndPitchEnvScale,X      ; 8AB6
    INY                         ; 8AB9
    JMP ParseCommandsFormat0    ; 8ABA
B095_8ABD:
    LDA SndChanMode,X           ; 8ABD
    AND #$EF                    ; 8AC0
    STA SndChanMode,X           ; 8AC2
    INY                         ; 8AC5
    JMP ParseCommandsFormat0    ; 8AC6
; library code that never runs (static decode, see tools/libcode.py)
    INY                         ; 8AC9
    LDA SndChanMode,X           ; 8ACA
    BPL B095_8AD7               ; 8ACD
    LDA (SndStreamPtr),Y        ; 8ACF
    AND #$0F                    ; 8AD1
    BEQ B095_8AF2               ; 8AD3
    BNE B095_8ADB               ; 8AD5
B095_8AD7:
    LDA (SndStreamPtr),Y        ; 8AD7
    BEQ B095_8AF2               ; 8AD9
B095_8ADB:
    CMP #$04                    ; 8ADB
    BCC B095_8AE4               ; 8ADD
    SEC                         ; 8ADF
    SBC #$03                    ; 8AE0
    ORA #$10                    ; 8AE2
B095_8AE4:
    ORA #$40                    ; 8AE4
    STA SndEchoMode,X           ; 8AE6
    LDA #$00                    ; 8AE9
    STA SndPeriodHistIndex,X    ; 8AEB
B095_8AEE:
    INY                         ; 8AEE
    JMP ParseCommandsFormat0    ; 8AEF
B095_8AF2:
    LDA #$80                    ; 8AF2
    STA SndEchoMode,X           ; 8AF4
    BNE B095_8AEE               ; 8AF7
    INY                         ; 8AF9
    LDA (SndStreamPtr),Y        ; 8AFA
    STA SndPeriodOffset,X       ; 8AFC
    LDA SndChanFlags,X          ; 8AFF
    INY                         ; 8B02
    JMP ParseCommandsFormat0    ; 8B03
; library code that never runs (static decode, see tools/libcode.py)
    INY                         ; 8B06
    LDA (SndStreamPtr),Y        ; 8B07
    STA SndFrameDivider         ; 8B09
    LDA #$00                    ; 8B0C
    STA SndFrameDivCount        ; 8B0E
    INY                         ; 8B11
    JMP ParseCommandsFormat0    ; 8B12
B095_8B15:
    LDA SndLoopStartLo,X        ; 8B15
    STA SndStreamLo,X           ; 8B18
    LDA SndLoopStartHi,X        ; 8B1B
    STA SndStreamHi,X           ; 8B1E
    JMP B095_8B57               ; 8B21
B095_8B24:
    INY                         ; 8B24
    LDA (SndStreamPtr),Y        ; 8B25
    CMP #$FF                    ; 8B27
    BNE B095_8B4D               ; 8B29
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
B095_8B41:
    LDA SndChanFlags,X          ; 8B41
    LSR A                       ; 8B44
    BCS B095_8B4A               ; 8B45
    JMP ParseCommandsFormat0    ; 8B47
B095_8B4A:
    JMP ParseCommandsFormat1    ; 8B4A
B095_8B4D:
    INC SndLoopCount,X          ; 8B4D
    CMP SndLoopCount,X          ; 8B50
    BEQ B095_8B65               ; 8B53
    BCS B095_8B15               ; 8B55
B095_8B57:
    LDY #$00                    ; 8B57
    LDA SndStreamLo,X           ; 8B59
    STA SndStreamPtr            ; 8B5C
    LDA SndStreamHi,X           ; 8B5E
    STA SndStreamPtr+1          ; 8B61
    BNE B095_8B41               ; 8B63
B095_8B65:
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
    BCS B095_8B89               ; 8B84
    JMP ParseCommandsFormat0    ; 8B86
B095_8B89:
    LDA SndChanFlags,X          ; 8B89
    AND #$FB                    ; 8B8C
    STA SndChanFlags,X          ; 8B8E
    JMP ParseCommandsFormat1    ; 8B91
RunStreamControl:
; sound driver: control commands $xB set loop point, $xC clear call flag, $xD call/return, $xE repeat or jump ($FF + address), $xF end (EndChannelTrack); lower ones set the attenuation
    CMP #$0E                    ; 8B94
    BEQ B095_8B24               ; 8B96
    BCC B095_8B9D               ; 8B98
    JMP EndChannelTrack         ; 8B9A
B095_8B9D:
    CMP #$0D                    ; 8B9D
    BEQ B095_8BDA               ; 8B9F
    CMP #$0C                    ; 8BA1
    BEQ B095_8BCE               ; 8BA3
    CMP #$0B                    ; 8BA5
    BEQ B095_8BB4               ; 8BA7
    LDA (SndStreamPtr),Y        ; 8BA9
    AND #$0F                    ; 8BAB
    STA SndVolumeLimit,X        ; 8BAD
    INY                         ; 8BB0
    JMP ParseCommandsFormat0    ; 8BB1
B095_8BB4:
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
B095_8BCE:
    INY                         ; 8BCE
    LDA SndChanFlags,X          ; 8BCF
    AND #$DF                    ; 8BD2
    STA SndChanFlags,X          ; 8BD4
    JMP RunSoundStream          ; 8BD7
B095_8BDA:
    LDA SndChanFlags,X          ; 8BDA
    AND #$20                    ; 8BDD
    BEQ B095_8BE4               ; 8BDF
    JMP B095_8C02               ; 8BE1
B095_8BE4:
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
    JMP B095_8B57               ; 8BFF
B095_8C02:
    LDA SndReturnLo,X           ; 8C02
    STA SndStreamPtr            ; 8C05
    LDA SndReturnHi,X           ; 8C07
    STA SndStreamPtr+1          ; 8C0A
    LDA SndChanFlags,X          ; 8C0C
    AND #$DF                    ; 8C0F
    STA SndChanFlags,X          ; 8C11
    LDY #$00                    ; 8C14
    JMP RunSoundStream          ; 8C16
EndChannelTrack:
; sound driver: clears the channel's sound number and jumps to its end routine from a per-channel table
    LDA SndChanSound,X          ; 8C19
    STA SndScratch              ; 8C1C
    LDA #$00                    ; 8C1E
    STA SndChanSound,X          ; 8C20
    TXA                         ; 8C23
    ASL A                       ; 8C24
    TAX                         ; 8C25
    LDA B095_8DD5,X             ; 8C26
    STA SndPtr                  ; 8C29
    INX                         ; 8C2B
    LDA B095_8DD5,X             ; 8C2C
    STA SndPtr+1                ; 8C2F
    LDX SndCurChannel           ; 8C31
    JMP (SndPtr)                ; 8C34
B095_8C37:
    LDA #$30                    ; 8C37
    JSR GetChannelRegOffset     ; 8C39
    BCS B095_8C44               ; 8C3C
    STA SQ1_VOL,X               ; 8C3E
    JSR ApuWriteDelay           ; 8C41
B095_8C44:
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
B095_8C58:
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
    BEQ B095_8C81               ; 8C79
    LDY SndCurRegOffset         ; 8C7B
    JSR RestoreChannelVolume    ; 8C7E
B095_8C81:
    LDX SndCurChannel           ; 8C81
    RTS                         ; 8C84
B095_8C85:
; data region $12AC85-$12AC85 (code): bank 095 $8C85: opcode byte of LDA #$30, the first instruction of the sound driver handler $8C85 (LDA #$30, STA $400C, JSR $8CAB, RTS: noise volume off; the rest is noted at $8C86); the handler is entry 3 (word at $8DDB) of the per-channel end-of-sound jump table $8DD5, read by LDA $8DD5,X at $8C26/$8C2C with X = channel * 2 and entered by JMP ($0094) at $8C34 when the sound on channel 3 (noise) ends; not reached in the recordings: its only flag in the recordings is the discarded read after the RTS at $8C84
    .byte $A9
; data region $12AC86-$12AC8D (code): sound driver handler at $8C85, listed in the per-channel end jump table $8DD5 (read at $8C26)
    .byte $30,$8D,$0C,$40,$20,$AB,$8C,$60
AdvanceChannelPointer:
; channel stream pointer $0C37/$0C3D,X = ($92) + Y + 1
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
; channel stream pointer $0C37/$0C3D,X = word read from ($92),Y+1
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
; NMI entry: power checks, starts the sound in $0CDF ($FE: stop all), then UpdateSoundChannels
    JSR CheckPowerInputs        ; 8CB6
    LDA SndRequest              ; 8CB9
    CMP #$FF                    ; 8CBC
    BEQ B095_8CCC               ; 8CBE
    CMP #$FE                    ; 8CC0
    BEQ B095_8CD0               ; 8CC2
    JSR PlayRequestedSound      ; 8CC4
    LDA #$FF                    ; 8CC7
    STA SndRequest              ; 8CC9
B095_8CCC:
    JSR UpdateSoundChannels     ; 8CCC
    RTS                         ; 8CCF
B095_8CD0:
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
; sound number = table $909C indexed by $0CDF, then StartSound
    LDY SndRequest              ; 8CF0
    LDA B095_909C,Y             ; 8CF3
    JSR StartSound              ; 8CF6
    RTS                         ; 8CF9
; data region $12ACFA-$12ACFA (code): bank 095 $8CFA: opcode byte of STA $0CDD, the first instruction of the sound driver routine $8CFA-$8D0B (STA $0CDD, LDA #$3D, JSR $8D0C, LDA $0CDD, JSR $8045, TAY, LDA #$07, RTS; the rest is noted at $8CFB), reached by JMP $8CFA at $8532 in the drum-note code (drum sound number below $37); not reached in the recordings: its only flag in the recordings is the discarded read after the RTS at $8CF9
    .byte $8D
; data region $12ACFB-$12AD0B (code): sound driver routine $8CFA (JMP $8CFA at $8532), not decoded by disasm.py
    .byte $DD,$0C,$A9,$3D,$20,$0C,$8D,$AD,$DD,$0C,$20,$45,$80,$A8,$A9,$07
    .byte $60
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7; called first by UpdateSoundChannel
    LDY #$31                    ; 8D0C
    CMP #$32                    ; 8D0E
    BEQ B095_8D18               ; 8D10
    CMP #$36                    ; 8D12
    BEQ B095_8D18               ; 8D14
    LDY #$3D                    ; 8D16
B095_8D18:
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
    BEQ B095_8D60               ; 8D2A
    LDA VT_412C                 ; 8D2C
    AND #$80                    ; 8D2F
    STA PowerSwitchState        ; 8D31
    LDA PowerSwitchState        ; 8D34
    AND #$80                    ; 8D37
    BNE B095_8D5A               ; 8D39
    LDA PowerPressTime          ; 8D3B
    CMP PowerShortPress         ; 8D3E
    BCS B095_8D46               ; 8D41
    JMP ReturnToMenu            ; 8D43
B095_8D46:
    LDA #$04                    ; 8D46
    STA VT_411C                 ; 8D48
    LDA #$00                    ; 8D4B
    STA WarmBootSignature       ; 8D4D
    STA WarmBootSignature+1     ; 8D50
    STA WarmBootSignature+2     ; 8D53
    STA WarmBootSignature+3     ; 8D56
    RTS                         ; 8D59
B095_8D5A:
    LDA #$00                    ; 8D5A
    STA PowerPressTime          ; 8D5C
    RTS                         ; 8D5F
B095_8D60:
    LDA PowerSwitchState        ; 8D60
    BEQ B095_8D6F               ; 8D63
    LDA PowerPressTime          ; 8D65
    CMP #$FF                    ; 8D68
    BEQ B095_8D6F               ; 8D6A
    INC PowerPressTime          ; 8D6C
B095_8D6F:
    RTS                         ; 8D6F
CheckIdlePowerOff:
; counts frames with no button held in $0FF2/$0FF3; at the limit $0FF6/$0FF7 writes 4 to $411C
    LDA VT_412C                 ; 8D70
    AND #$80                    ; 8D73
    BNE B095_8DBA               ; 8D75
    LDA PadHeld                 ; 8D77
    BEQ B095_8D84               ; 8D79
    LDA #$00                    ; 8D7B
    STA IdleTimer               ; 8D7D
    STA IdleTimer+1             ; 8D80
    RTS                         ; 8D83
B095_8D84:
    LDA IdleTimer               ; 8D84
    CLC                         ; 8D87
    ADC #$01                    ; 8D88
    STA IdleTimer               ; 8D8A
    LDA IdleTimer+1             ; 8D8D
    ADC #$00                    ; 8D90
    STA IdleTimer+1             ; 8D92
    LDA IdleTimer+1             ; 8D95
    CMP IdleLimit+1             ; 8D98
    BCC B095_8DBA               ; 8D9B
    BNE B095_8DA7               ; 8D9D
    LDA IdleTimer               ; 8D9F
    CMP IdleLimit               ; 8DA2
    BCC B095_8DBA               ; 8DA5
B095_8DA7:
    LDA #$04                    ; 8DA7
    STA VT_411C                 ; 8DA9
    LDA #$00                    ; 8DAC
    STA WarmBootSignature       ; 8DAE
    STA WarmBootSignature+1     ; 8DB1
    STA WarmBootSignature+2     ; 8DB4
    STA WarmBootSignature+3     ; 8DB7
B095_8DBA:
    RTS                         ; 8DBA
; data region $12ADBB-$12ADBB (table): bank 095 $8DBB: entry 0 (sound $01, for noise-channel note 0) of the 12-byte drum sound table $8DBB-$8DC6, read by LDA $8DBB,X at $8528 in the drum-note code with X = the high nibble of the note byte (four LSR before it; nibbles $0F and $0C return before the read); entries 1-$B are noted at $8DBC; the drum-note code did not run in the recordings: its only flag in the recordings is the discarded read after the RTS at $8DBA
    .byte $01
; data region $12ADBC-$12ADC6 (table): drum sound numbers for noise-channel notes 0-B at $8DBB, read at $8528 (LDA $8DBB,X)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B095_8DC7:
    .byte $00,$04,$08,$0C,$00,$0C
B095_8DCD:
    .addr StepVolumeEnvelope    ; 8DCD
    .addr B095_82F5             ; 8DCF
    .addr B095_8309             ; 8DD1
    .addr B095_835A             ; 8DD3
B095_8DD5:
; data region $12ADD5-$12ADDC (table): per-channel end-of-sound jump table $8DD5, entries 0-3, read at $8C26 with channel*2
    .addr B095_8C37             ; 8DD5
    .addr B095_8C37             ; 8DD7
    .addr SilenceTriangle       ; 8DD9
    .addr B095_8C85             ; 8DDB
    .addr B095_8C58             ; 8DDD
    .addr B095_8C37             ; 8DDF
B095_8DE1:
    .addr B095_8934             ; 8DE1
    .addr B095_895E             ; 8DE3
    .addr B095_89C4             ; 8DE5
    .addr RunStreamControl      ; 8DE7
B095_8DE9:
; data region $12ADE9-$12AE00 (table): note period table: $871E reads it at $8DE9 (note*2 - transpose + 24) and $8783 at $8E01 (note*2 + transpose)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B095_8E01:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02
; data region $12AE23-$12AE30 (table): note period table (end): $871E reads it at $8DE9 (note*2 - transpose + 24) and $8783 at $8E01 (note*2 + transpose)
    .byte $81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B095_8E31:
; data region $12AE31-$12AE44 (sound): sound headers of sounds 1-5 (drums: one track each), pointed at by entries 1-5 of the sound pointer table $90CC (read at $8062)
    .byte $00,$05
    .addr B095_907F             ; 8E33
B095_8E35:
    .byte $00,$05
    .addr B095_907F             ; 8E37
B095_8E39:
    .byte $00,$05
    .addr B095_9085             ; 8E3B
B095_8E3D:
    .byte $00,$05
    .addr B095_9092             ; 8E3F
B095_8E41:
    .byte $00,$05
    .addr B095_9092             ; 8E43
B095_8E45:
; data region $12AE45-$12AE72 (table): volume envelope pointer table at $8E45 (49 words up to the first envelope $8EA7), read at $824E with the envelope number from a $Dx command
    .addr B095_8EA7             ; 8E45
    .addr B095_8EAD             ; 8E47
    .addr B095_8EB3             ; 8E49
    .addr B095_8EB9             ; 8E4B
    .addr B095_8EBF             ; 8E4D
    .addr B095_8EC6             ; 8E4F
    .addr B095_8ECC             ; 8E51
    .addr B095_8ED2             ; 8E53
    .addr B095_8ED8             ; 8E55
    .addr B095_8EDF             ; 8E57
    .addr B095_8EE3             ; 8E59
    .addr B095_8EE9             ; 8E5B
    .addr B095_8EEF             ; 8E5D
    .addr B095_8EF9             ; 8E5F
    .addr B095_8EFF             ; 8E61
    .addr B095_8F05             ; 8E63
    .addr B095_8F0A             ; 8E65
    .addr B095_8F11             ; 8E67
    .addr B095_8F18             ; 8E69
    .addr B095_8F1E             ; 8E6B
    .addr B095_8F23             ; 8E6D
    .addr B095_8F29             ; 8E6F
    .addr B095_8F30             ; 8E71
    .addr B095_8F36             ; 8E73
; data region $12AE75-$12AEA6 (table): volume envelope pointer table at $8E45 (49 words up to the first envelope $8EA7), read at $824E with the envelope number from a $Dx command
    .addr B095_8F3D             ; 8E75
    .addr B095_8F43             ; 8E77
    .addr B095_8F4C             ; 8E79
    .addr B095_8F51             ; 8E7B
    .addr B095_8F58             ; 8E7D
    .addr B095_8F5E             ; 8E7F
    .addr B095_8F65             ; 8E81
    .addr B095_8F6B             ; 8E83
    .addr B095_8F71             ; 8E85
    .addr B095_8F7A             ; 8E87
    .addr B095_8F82             ; 8E89
    .addr B095_8F88             ; 8E8B
    .addr B095_8F8D             ; 8E8D
    .addr B095_8F93             ; 8E8F
    .addr B095_8F9A             ; 8E91
    .addr B095_8FA1             ; 8E93
    .addr B095_8FA7             ; 8E95
    .addr B095_8FAE             ; 8E97
    .addr B095_8FBD             ; 8E99
    .addr B095_8FCC             ; 8E9B
    .addr B095_8FDB             ; 8E9D
    .addr B095_8FEA             ; 8E9F
    .addr B095_8FEF             ; 8EA1
    .addr B095_8FF0             ; 8EA3
    .addr B095_9000             ; 8EA5
B095_8EA7:
; data region $12AEA7-$12AF35 (table): volume envelopes (each runs to $FF, or to $FE and its repeat count) pointed to by the table at $8E45, read by StepVolumeEnvelope $8249
    .byte $14,$25,$34,$30,$11,$FF
B095_8EAD:
    .byte $16,$25,$34,$30,$11,$FF
B095_8EB3:
    .byte $15,$16,$15,$14,$13,$FF
B095_8EB9:
    .byte $14,$25,$34,$43,$52,$FF
B095_8EBF:
    .byte $18,$17,$16,$15,$14,$13,$FF
B095_8EC6:
    .byte $14,$25,$36,$35,$34,$FF
B095_8ECC:
    .byte $17,$28,$37,$30,$12,$FF
B095_8ED2:
    .byte $17,$16,$15,$14,$13,$FF
B095_8ED8:
    .byte $14,$15,$16,$15,$14,$13,$FF
B095_8EDF:
    .byte $16,$25,$34,$FF
B095_8EE3:
    .byte $16,$15,$34,$43,$52,$FF
B095_8EE9:
    .byte $14,$14,$34,$43,$52,$FF
B095_8EEF:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B095_8EF9:
    .byte $16,$15,$34,$43,$52,$FF
B095_8EFF:
    .byte $1A,$24,$23,$12,$11,$FF
B095_8F05:
    .byte $19,$25,$34,$43,$FF
B095_8F0A:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B095_8F11:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B095_8F18:
    .byte $16,$15,$24,$33,$43,$FF
B095_8F1E:
    .byte $17,$15,$14,$43,$FF
B095_8F23:
    .byte $1B,$16,$25,$34,$43,$FF
B095_8F29:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B095_8F30:
    .byte $19,$16,$25,$34,$43,$FF
B095_8F36:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B095_8F3D:
; data region $12AF3D-$12AF9F (table): volume envelopes (each runs to $FF, or to $FE and its repeat count) pointed to by the table at $8E45, read by StepVolumeEnvelope $8249
    .byte $16,$16,$15,$14,$13,$FF
B095_8F43:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B095_8F4C:
    .byte $18,$35,$24,$13,$FF
B095_8F51:
    .byte $17,$16,$35,$34,$33,$12,$FF
B095_8F58:
    .byte $15,$16,$15,$14,$13,$FF
B095_8F5E:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B095_8F65:
    .byte $1A,$18,$17,$16,$15,$FF
B095_8F6B:
    .byte $18,$16,$25,$34,$43,$FF
B095_8F71:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B095_8F7A:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B095_8F82:
    .byte $16,$15,$24,$33,$42,$FF
B095_8F88:
    .byte $14,$25,$34,$43,$FF
B095_8F8D:
    .byte $15,$27,$16,$15,$14,$FF
B095_8F93:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B095_8F9A:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B095_8FA1:
    .byte $14,$16,$15,$14,$13,$FF
B095_8FA7:
    .byte $14,$14,$35,$44,$53,$42,$FF
B095_8FAE:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B095_8FBD:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B095_8FCC:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B095_8FDB:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B095_8FEA:
    .byte $FB,$10,$17,$FE,$FF
B095_8FEF:
    .byte $FF
B095_8FF0:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B095_9000:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B095_900F:
    .byte $0F
B095_9010:
    .byte $00
B095_9011:
    .byte $05
B095_9012:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05
; data region $12B026-$12B07E (table): DMC sample table at $900F, 28 entries of 4 bytes for $4010-$4013 (up to the drum streams at $907F), read at $8578
    .byte $20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F,$2C,$0D,$00,$3A
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50,$2C,$0D,$00,$5B
    .byte $2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B095_907F:
; data region $12B07F-$12B09B (sound): drum sound streams at $907F, $9085 and $9092, pointed at by the drum sound headers at $8E31-$8E44
    .byte $01,$45,$24,$21,$11,$FF
B095_9085:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B095_9092:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B095_909C:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E
; data region $12B0B5-$12B0CB (table): sound request table at $909C (48 bytes up to the pointer table), requests $19-$2F, read at $8CF3 with the request number
    .byte $0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E
    .byte $1F,$20,$21,$22,$23,$24,$25
B095_90CC:
; data region $12B0CC-$12B0D7 (table): sound pointer table at $90CC, entries 0-5, read at $8062 (CMP #$37 at $8048)
    .byte $00,$00
    .addr B095_8E31             ; 90CE
    .addr B095_8E35             ; 90D0
    .addr B095_8E39             ; 90D2
    .addr B095_8E3D             ; 90D4
    .addr B095_8E41             ; 90D6
    .addr B095_97AE             ; 90D8
    .addr B095_97C6             ; 90DA
    .addr B095_9807             ; 90DC
    .addr B095_9811             ; 90DE
    .addr B095_982E             ; 90E0
    .addr B095_9857             ; 90E2
    .addr B095_986F             ; 90E4
    .addr B095_9888             ; 90E6
    .addr B095_98A5             ; 90E8
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00
    .addr B095_92AB             ; 911C
    .addr B095_9363             ; 911E
    .addr B095_9464             ; 9120
    .addr B095_9553             ; 9122
    .addr B095_968D             ; 9124
    .byte $02,$00,$30,$91,$01,$A0,$91,$02,$21,$92,$E9,$30,$EA,$03,$D5,$70
    .byte $02,$12,$E3,$71,$E2,$01,$21,$2B,$51,$41,$01,$27,$E3,$71,$E2,$01
    .byte $21,$7B,$51,$41,$23,$E3,$B1,$E2,$01,$E3,$71,$51,$A1,$E2,$01,$5B
    .byte $31,$21,$01,$E3,$A1,$91,$A1,$51,$E2,$0F,$C3,$C3,$C3,$C3,$E4,$73
    .byte $E3,$01,$27,$E4,$B0,$90,$E3,$51,$51,$57,$01,$21,$45,$01,$71,$A5
    .byte $01,$31,$71,$E2,$01,$31,$71,$E3,$01,$31,$45,$41,$73,$E2,$71,$41
    .byte $E3,$03,$71,$B1,$E2,$03,$23,$E3,$53,$43,$25,$21,$E4,$71,$91,$71
    .byte $93,$E3,$01,$21,$51,$FE,$FF,$30,$91,$FD,$EA,$03,$D5,$70,$02,$12
    .byte $E9,$31,$E3,$03,$E4,$71,$71,$E3,$01,$21,$E4,$71,$E3,$01,$01,$51
    .byte $51,$51,$E2,$01,$E3,$21,$21,$21,$71,$73,$73,$71,$41,$41,$C1,$21
    .byte $41,$51,$77,$E4,$A1,$A1,$A1,$A1,$A1,$A1,$A1,$A1,$71,$71,$71,$71
    .byte $71,$71,$71,$71,$01,$31,$71,$01,$31,$71,$01,$21,$C1,$73,$71,$E3
    .byte $01,$21,$E4,$71,$E3,$01,$E4,$01,$41,$71,$01,$41,$01,$73,$01,$51
    .byte $91,$01,$51,$01,$73,$43,$23,$07,$E2,$01,$E3,$77,$E2,$25,$01,$E3
    .byte $71,$41,$01,$71,$45,$E4,$03,$43,$73,$21,$41,$53,$01,$21,$73,$73
    .byte $21,$41,$21,$41,$73,$23,$FE,$FF,$A0,$91,$FD,$EA,$03,$D5,$02,$E3
    .byte $01,$C1,$21,$C1,$21,$21,$21,$51,$41,$01,$21,$C1,$21,$C1,$71,$01
    .byte $21,$71,$C1,$71,$C1,$51,$C1,$21,$71,$C1,$21,$C1,$71,$C1,$71,$C1
    .byte $51,$C1,$51,$C1,$51,$C1,$C1,$51,$C1,$21,$51,$C1,$51,$C1,$51,$C1
    .byte $01,$C1,$01,$C1,$01,$C1,$01,$C1,$71,$71,$C1,$71,$01,$21,$71,$01
    .byte $01,$C1,$C1,$01,$01,$C1,$C1,$01,$51,$C1,$51,$51,$51,$C1,$C1,$51
    .byte $41,$C1,$21,$C1,$01,$C1,$C1,$01,$01,$C1,$71,$C1,$C1,$71,$21,$C1
    .byte $01,$01,$C1,$01,$01,$01,$01,$01,$01,$C1,$C1,$01,$71,$C1,$71,$C1
    .byte $71,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$C1,$71
    .byte $FE,$FF,$21,$92,$FD
B095_92AB:
    .byte $01,$00
    .addr B095_92B2             ; 92AD
    .byte $02
    .addr B095_9329             ; 92B0
B095_92B2:
    .byte $E9,$30,$EA,$03,$D5,$B1,$17,$72,$E3,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$E4,$B0,$E3,$00,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$10,$20,$40,$50,$60,$70,$90
    .byte $80,$70,$50,$40,$70,$B0,$E2,$00,$20,$00,$E3,$B0,$40,$E2,$00,$E3
    .byte $40,$B0,$20,$90,$00,$70,$E4,$B0,$E3,$50,$E4,$90,$70,$90,$B0,$E3
    .byte $00,$20,$40,$50,$50,$70,$50,$40,$40,$50,$40,$20,$20,$40,$20,$00
    .byte $00,$E4,$B0,$90,$E3,$20,$20,$00,$E4,$B0,$E3,$01,$C1,$01,$C1,$C1
    .byte $E4,$71,$FE,$FF
    .addr B095_92B2             ; 9326
; data region $12B328-$12B328 (unused): $FD byte (the driver's call/return command) at $9328, right after the FE FF jump that ends the stream of sound $28 track 0: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_9329:
    .byte $EA,$03,$D5,$02,$E3,$01,$C1,$01,$C1,$01,$C1,$C1,$01,$21,$C1,$21
    .byte $C1,$21,$C1,$C1,$21,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$01,$C1,$01
    .byte $C1,$01,$C1,$C1,$01,$21,$C1,$41,$C1,$21,$C1,$01,$C1,$21,$C1,$01
    .byte $C1,$01,$C1,$01,$C1,$FE,$FF
    .addr B095_9329             ; 9360
; data region $12B362-$12B362 (unused): $FD byte (the driver's call/return command) at $9362, right after the FE FF jump that ends the stream of sound $28 track 2: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_9363:
    .byte $02,$00
    .addr B095_936D             ; 9365
    .byte $01
    .addr B095_93D5             ; 9368
    .byte $02
    .addr B095_941A             ; 936B
B095_936D:
    .byte $E9,$30,$EA,$05,$D6,$B1,$17,$72,$E3,$41,$71,$E2,$41,$01,$E3,$01
    .byte $E2,$41,$E3,$01,$E2,$41,$E3,$41,$71,$B1,$91,$E4,$71,$E3,$B1,$E4
    .byte $71,$E3,$B1,$01,$51,$91,$71,$51,$91,$51,$91,$71,$21,$E4,$B1,$E3
    .byte $01,$41,$31,$21,$01,$E4,$71,$71,$E3,$71,$E4,$71,$71,$71,$E3,$71
    .byte $E4,$71,$91,$91,$E3,$91,$E4,$91,$91,$91,$E3,$91,$E4,$91,$B1,$B1
    .byte $E3,$B1,$E4,$B1,$B1,$B1,$E3,$B1,$E4,$B1,$B1,$E3,$01,$21,$71,$01
    .byte $01,$01,$01,$FE,$FF
    .addr B095_936D             ; 93D2
; data region $12B3D4-$12B3D4 (unused): $FD byte (the driver's call/return command) at $93D4, right after the FE FF jump that ends the stream of sound $29 track 0: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_93D5:
    .byte $EA,$05,$D6,$B1,$17,$72,$E4,$71,$E3,$41,$01,$41,$01,$71,$41,$71
    .byte $E4,$41,$41,$41,$41,$41,$41,$41,$41,$51,$51,$51,$C1,$51,$51,$51
    .byte $C1,$E3,$21,$71,$21,$71,$01,$01,$C1,$01,$C3,$23,$C3,$23,$C3,$53
    .byte $C3,$53,$C3,$73,$C3,$73,$C1,$E4,$71,$C1,$71,$C1,$E3,$01,$C1,$01
    .byte $FE,$FF
    .addr B095_93D5             ; 9417
; data region $12B419-$12B419 (unused): $FD byte (the driver's call/return command) at $9419, right after the FE FF jump that ends the stream of sound $29 track 1: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_941A:
    .byte $EA,$05,$D6,$02,$E3,$01,$C1,$01,$C1,$01,$C1,$01,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$51,$C1,$C1,$51,$51,$C1,$C1,$51,$71,$C1,$71
    .byte $C1,$01,$C1,$01,$C1,$01,$C1,$01,$C1,$01,$C1,$01,$C1,$51,$C1,$51
    .byte $C1,$51,$C1,$51,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21
    .byte $C1,$01,$C1,$01,$C1,$FE,$FF
    .addr B095_941A             ; 9461
; data region $12B463-$12B463 (unused): $FD byte (the driver's call/return command) at $9463, right after the FE FF jump that ends the stream of sound $29 track 2: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_9464:
    .byte $02,$00
    .addr B095_946E             ; 9466
    .byte $01
    .addr B095_94D3             ; 9469
    .byte $02
    .addr B095_9519             ; 946C
B095_946E:
    .byte $E9,$30,$EA,$03,$D6,$B1,$17,$72,$E2,$00,$E3,$70,$40,$70,$E2,$01
    .byte $E3,$B1,$91,$71,$90,$50,$40,$50,$91,$71,$51,$41,$20,$40,$51,$70
    .byte $90,$B1,$E2,$20,$20,$E3,$B0,$70,$E2,$07,$C3,$E3,$70,$E2,$00,$40
    .byte $E3,$70,$E2,$41,$21,$E3,$40,$20,$40,$20,$40,$90,$E2,$00,$E3,$40
    .byte $E2,$21,$01,$E3,$20,$00,$20,$00,$E4,$B0,$E3,$20,$B0,$20,$E2,$01
    .byte $E3,$B1,$00,$E4,$B0,$E3,$00,$E4,$B0,$E3,$01,$21,$41,$71,$91,$B1
    .byte $FE,$FF
    .addr B095_946E             ; 94D0
; data region $12B4D2-$12B4D2 (unused): $FD byte (the driver's call/return command) at $94D2, right after the FE FF jump that ends the stream of sound $2A track 0: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_94D3:
    .byte $EA,$03,$D6,$B1,$17,$72,$E3,$01,$E4,$71,$E3,$41,$E4,$71,$E3,$41
    .byte $E4,$71,$91,$E3,$01,$51,$01,$51,$01,$21,$21,$41,$41,$71,$71,$01
    .byte $71,$41,$71,$41,$71,$01,$71,$41,$71,$41,$71,$E4,$91,$E3,$01,$91
    .byte $C1,$91,$C1,$E4,$71,$E3,$21,$71,$21,$71,$21,$01,$C1,$01,$C1,$01
    .byte $C1,$FE,$FF
    .addr B095_94D3             ; 9516
; data region $12B518-$12B518 (unused): $FD byte (the driver's call/return command) at $9518, right after the FE FF jump that ends the stream of sound $2A track 1: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_9519:
    .byte $EA,$03,$D6,$02,$E3,$01,$C1,$41,$C1,$41,$C1,$01,$C1,$51,$C1,$51
    .byte $C1,$21,$C1,$71,$C1,$71,$C1,$01,$C1,$01,$C1,$01,$C1,$01,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$21,$C1,$21,$C1,$01
    .byte $C1,$01,$C1,$01,$01,$FE,$FF
    .addr B095_9519             ; 9550
; data region $12B552-$12B552 (unused): $FD byte (the driver's call/return command) at $9552, right after the FE FF jump that ends the stream of sound $2A track 2: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_9553:
    .byte $02,$00
    .addr B095_955D             ; 9555
    .byte $01
    .addr B095_95EC             ; 9558
    .byte $02
    .addr B095_9641             ; 955B
B095_955D:
    .byte $E9,$30,$EA,$04,$D6,$B1,$17,$72,$E3,$91,$71,$51,$41,$21,$01,$E4
    .byte $B1,$91,$70,$70,$B0,$E3,$40,$70,$71,$B0,$E2,$40,$E3,$B1,$70,$40
    .byte $E4,$B1,$B0,$E3,$02,$E4,$90,$E3,$01,$41,$91,$E2,$01,$41,$21,$00
    .byte $E3,$91,$E2,$40,$21,$21,$00,$E3,$41,$E2,$00,$E3,$B1,$B1,$90,$01
    .byte $90,$71,$71,$50,$E4,$91,$E3,$50,$41,$41,$20,$40,$50,$E2,$20,$E3
    .byte $00,$20,$40,$E2,$00,$E3,$B0,$E4,$B0,$E3,$90,$E4,$90,$E3,$70,$E4
    .byte $B0,$E3,$01,$20,$40,$50,$E2,$20,$E3,$00,$20,$40,$E2,$00,$E3,$B0
    .byte $E4,$B0,$E3,$90,$E4,$90,$E3,$70,$E4,$B0,$E3,$01,$20,$E2,$20,$40
    .byte $20,$E3,$B0,$B0,$90,$B0,$E2,$01,$C1,$C3,$FE,$FF
    .addr B095_955D             ; 95E9
; data region $12B5EB-$12B5EB (unused): $FD byte (the driver's call/return command) at $95EB, right after the FE FF jump that ends the stream of sound $2B track 0: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_95EC:
    .byte $EA,$04,$D6,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$21,$01,$21,$41
    .byte $E4,$B1,$E3,$71,$41,$71,$E4,$B1,$E3,$71,$41,$71,$01,$91,$41,$91
    .byte $01,$91,$41,$91,$01,$41,$21,$51,$41,$71,$21,$41,$E4,$91,$E3,$01
    .byte $41,$01,$51,$01,$41,$01,$21,$21,$41,$41,$21,$21,$01,$01,$21,$21
    .byte $01,$01,$E4,$41,$41,$71,$71,$71,$71,$71,$E3,$21,$01,$71,$41,$71
    .byte $FE,$FF
    .addr B095_95EC             ; 963E
; data region $12B640-$12B640 (unused): $FD byte (the driver's call/return command) at $9640, right after the FE FF jump that ends the stream of sound $2B track 1: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_9641:
    .byte $EA,$04,$D6,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$01,$C1,$01,$C1,$01,$C1,$C1,$01,$41,$C1,$21
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$41,$C1,$21,$C1,$01
    .byte $C1,$21,$C1,$21,$C1,$21,$C1,$41,$C1,$E4,$71,$C1,$E3,$21,$C1,$21
    .byte $C1,$41,$C1,$01,$C1,$01,$C1,$FE,$FF
    .addr B095_9641             ; 968A
; data region $12B68C-$12B68C (unused): $FD byte (the driver's call/return command) at $968C, right after the FE FF jump that ends the stream of sound $2B track 2: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_968D:
    .byte $02,$00
    .addr B095_9697             ; 968F
    .byte $01
    .addr B095_970D             ; 9692
    .byte $02
    .addr B095_9764             ; 9695
B095_9697:
    .byte $E9,$30,$EA,$02,$D7,$B1,$17,$72,$E3,$90,$00,$E4,$B0,$E3,$00,$E4
    .byte $90,$E3,$00,$E4,$B0,$E3,$00,$41,$41,$41,$41,$90,$50,$40,$50,$E4
    .byte $90,$E3,$50,$40,$50,$21,$21,$21,$21,$70,$40,$30,$40,$E4,$B0,$E3
    .byte $40,$30,$40,$B0,$70,$40,$50,$E4,$B0,$E3,$70,$40,$50,$E4,$91,$E3
    .byte $01,$41,$91,$71,$51,$41,$21,$40,$40,$E2,$01,$E3,$41,$B1,$00,$00
    .byte $91,$B1,$71,$E4,$90,$90,$E3,$51,$70,$50,$40,$20,$41,$01,$E4,$91
    .byte $B1,$90,$91,$E3,$50,$70,$50,$40,$20,$41,$41,$41,$41,$93,$C3,$C3
    .byte $C3,$FE,$FF
    .addr B095_9697             ; 970A
; data region $12B70C-$12B70C (unused): $FD byte (the driver's call/return command) at $970C, right after the FE FF jump that ends the stream of sound $2C track 0: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_970D:
    .byte $EA,$02,$D7,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$21,$91,$51,$91,$21,$91,$51,$91,$E4,$B1,$E3,$71,$41,$71
    .byte $E4,$B1,$E3,$71,$41,$71,$E4,$91,$E3,$01,$41,$01,$41,$91,$41,$21
    .byte $41,$71,$41,$71,$41,$01,$41,$71,$21,$51,$21,$41,$41,$C1,$41,$C1
    .byte $21,$51,$41,$71,$01,$41,$01,$41,$E4,$91,$E3,$41,$01,$41,$91,$41
    .byte $01,$41,$FE,$FF
    .addr B095_970D             ; 9761
; data region $12B763-$12B763 (unused): $FD byte (the driver's call/return command) at $9763, right after the FE FF jump that ends the stream of sound $2C track 1: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_9764:
    .byte $EA,$02,$D7,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$01,$C1,$01
    .byte $C1,$01,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$41,$C1,$41,$C1,$21,$C1,$41,$C1,$01,$C1,$C1,$01,$01,$C1,$41
    .byte $C1,$01,$C1,$C1,$41,$FE,$FF
    .addr B095_9764             ; 97AB
; data region $12B7AD-$12B7AD (unused): $FD byte (the driver's call/return command) at $97AD, right after the FE FF jump that ends the stream of sound $2C track 2: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_97AE:
    .byte $00,$04
    .addr B095_97B2             ; 97B0
B095_97B2:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B095_97C6:
    .byte $00,$04
    .addr B095_97CA             ; 97C8
B095_97CA:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B095_9807:
    .byte $00,$04
    .addr B095_980B             ; 9809
B095_980B:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B095_9811:
    .byte $00,$05
    .addr B095_9815             ; 9813
B095_9815:
    .byte $01,$4E,$6E,$9E,$CE,$EE,$EE,$DE,$CE,$BE,$AE,$9E,$8E,$7E,$7E,$6E
    .byte $5E,$4E,$3E,$2E,$2E,$2E,$06,$FF
; data region $12B82D-$12B82D (unused): $FD byte (the driver's call/return command) at $982D, right after the $FF end that ends the stream of sound $09 track 5: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_982E:
    .byte $01,$04
    .addr B095_9835             ; 9830
    .byte $05
    .addr B095_9840             ; 9833
B095_9835:
    .byte $02,$B0,$84,$50,$0A,$02,$30,$84,$50,$00,$FF
B095_9840:
    .byte $01,$EC,$02,$CF,$B9,$AF,$01,$99,$BF,$02,$79,$6F,$03,$59,$4F,$39
    .byte $2F,$03,$29,$1F,$19,$1F,$FF
B095_9857:
    .byte $00,$04
    .addr B095_985B             ; 9859
B095_985B:
    .byte $08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B095_986F:
    .byte $01,$04
    .addr B095_9876             ; 9871
    .byte $05
    .addr B095_9882             ; 9874
B095_9876:
    .byte $01,$70,$A2,$F3,$BA,$83,$97,$53,$37,$23,$17,$FF
B095_9882:
    .byte $01,$AC,$00,$03,$32,$FF
B095_9888:
    .byte $00,$05
    .addr B095_988C             ; 988A
B095_988C:
    .byte $09,$4E,$6E,$9E,$CE,$EE,$EE,$DE,$CE,$BE,$AE,$9E,$8E,$7E,$7E,$6E
    .byte $5E,$4E,$3E,$2E,$2E,$2E,$0E,$FF
; data region $12B8A4-$12B8A4 (unused): $FD byte (the driver's call/return command) at $98A4, right after the $FF end that ends the stream of sound $0D track 5: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .byte $FD
B095_98A5:
    .byte $00,$05
    .addr B095_98A9             ; 98A7
B095_98A9:
    .byte $08,$43,$63,$93,$C3,$E3,$E3,$D3,$C3,$B3,$A3,$93,$83,$73,$73,$63
    .byte $53,$43,$33,$23,$23,$23,$03,$FF
; data region $12B8C1-$12B8C1 (unused): $FD byte (the driver's call/return command) at $98C1, right after the $FF end that ends the stream of sound $0E track 5: RunStreamControl ($8B94) reloads the stream pointer on FE FF and stops the track on $FF, so the parser never reaches this byte
    .incbin "baserom.bin", $12B8C1, $073F   ; never accessed in recorded play
