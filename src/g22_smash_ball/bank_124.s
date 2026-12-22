; Smash Ball -- bank $124, file $248000-$249FFF, CPU $8000-$9FFF
; code 3446 bytes, CPU data 1942, graphics 0, untouched 4342
.segment "BANK_124"

; data region $248000-$248000 (unused): bank number byte $04 (twice the bank's place in the program block: $06 at $126:$C000, $07 at $127:$E000); the sound code of this bank starts at $8001 and no code reads $8000 (no operand or word for it in banks 124-127)
    .byte $04
StopAllSounds:
; clears the six channel priorities $0507-$050C and $056A, then SilenceSoundChannels
    LDA #$00                    ; 8001
    STX SndPtr                  ; 8003
    TAX                         ; 8005
B124_8006:
    STA SndChanSound,X          ; 8006
    INX                         ; 8009
    CPX #$06                    ; 800A
    BCC B124_8006               ; 800C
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
    BCC B124_804F               ; 804A
    JMP PlayDmcSample           ; 804C
B124_804F:
    CMP #$28                    ; 804F
    BCC B124_8056               ; 8051
    JSR StopAllSounds           ; 8053
B124_8056:
    JMP StartSoundTracks        ; 8056
StartSoundTracks:
; sound $055E through the table at $90CC: for each channel in its header that the sound outranks ($0507,X), sets the data pointer $0525/$052B and resets the channel (StartSound runs into it through a JMP to the next address, $8056)
    STX SndScratch              ; 8059
    STY SndScratch+1            ; 805B
    LDA SndCurSound             ; 805D
    ASL A                       ; 8060
    TAY                         ; 8061
    LDA B124_90CC,Y             ; 8062
    STA SndHeaderPtr            ; 8065
    INY                         ; 8067
    LDA B124_90CC,Y             ; 8068
    STA SndHeaderPtr+1          ; 806B
    LDY #$00                    ; 806D
    LDA (SndHeaderPtr),Y        ; 806F
    STA SndTrackCount           ; 8071
B124_8073:
    INY                         ; 8073
    LDA (SndHeaderPtr),Y        ; 8074
    TAX                         ; 8076
    LDA SndCurSound             ; 8077
    CMP SndChanSound,X          ; 807A
    BCS B124_8084               ; 807D
    INY                         ; 807F
; data region $248080-$248083 (code): bank 124 $8080-$8084: reached from the not-taken side of BCS $807D
    INY                         ; 8080
    JMP B124_80EA               ; 8081
B124_8084:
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
    BEQ B124_80CE               ; 80A0
    LDA #$F8                    ; 80A2
    STA SndPeriodHiLast,X       ; 80A4
    CPX #$05                    ; 80A7
    BEQ B124_80CE               ; 80A9
    LDA #$00                    ; 80AB
    STA SndChanMode,X           ; 80AD
    STA SndVolumeLimit,X        ; 80B0
    STA SndPeriodOffset,X       ; 80B3
    CPX #$04                    ; 80B6
    BEQ B124_80CE               ; 80B8
    STA SndTranspose,X          ; 80BA
    CPX #$02                    ; 80BD
    BEQ B124_80CE               ; 80BF
    STA SndAltDuty,X            ; 80C1
    LDA #$01                    ; 80C4
    STA SndPitchEnvDelay,X      ; 80C6
    LDA #$80                    ; 80C9
    STA SndEchoMode,X           ; 80CB
B124_80CE:
    STY SndPtr                  ; 80CE
    LDY #$00                    ; 80D0
    LDA (SndTrackPtr),Y         ; 80D2
    INY                         ; 80D4
    CMP #$10                    ; 80D5
    BCC B124_80DE               ; 80D7
    CPX #$04                    ; 80D9
    BEQ B124_80DE               ; 80DB
    DEY                         ; 80DD
B124_80DE:
    TYA                         ; 80DE
    STA SndChanFlags,X          ; 80DF
    LDY SndPtr                  ; 80E2
    LDA SndCurSound             ; 80E4
    STA SndChanSound,X          ; 80E7
B124_80EA:
    DEC SndTrackCount           ; 80EA
    BMI B124_80F1               ; 80EC
    JMP B124_8073               ; 80EE
B124_80F1:
    LDX SndScratch              ; 80F1
    LDY SndScratch+1            ; 80F3
    RTS                         ; 80F5
ApplySoundMute:
; sound driver, called when the mute request differs from the mute flag (CMP at $815B): A nonzero -> JMP $8013 (silence the APU); zero -> RestoreChannelVolume-style rewrite of channel 0 (JSR $811C, X = Y = 0) if channel 0 has a sound and channel 4 none; stores A in the channel register-offset byte, not in the mute flag
; data region $2480F6-$24810C (unused): bank 124 $80F6-$810C: the sound driver's mute routine at $80F6 up to the opcode of its LDY #$00 (STA $055D / CMP #$00 / BEQ $8100 / JMP $8013 / LDA $050B / BNE $8111 / LDA $0507 / BEQ $8111 / LDX #$00 / LDY #$00 / JSR $811C / RTS; the last 5 bytes are noted at $810D); its only caller is the JSR $80F6 at $8160 in the sound driver's frame-divider entry $8142 (LDA $056A / BEQ / INC ... RTS, then at $8158 the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 120-127 gives $8142 or $8158 (the live driver enters at $8163, the instruction after that JSR), and none gives an address inside the routine (not counted: the byte pairs at 120:$9245, 120:$94DF, 120:$94E1, 120:$94E3, 120:$94E5, 9 more: in another bank mapped at the same address range, so it cannot point into this bank); the two read flags in the log are the discarded read after the RTS at $80F5 ($80F6) and the discarded read of the page-crossing BNE at $81F0 ($810C, the LDY opcode)
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$13,$80,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0
; data region $24810D-$248111 (unused): never-run code inside a routine whose bytes before $810D are identified: (operand of LDY #$00), JSR $811C, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives an address in it, and no decoded code branches into it
    .byte $00,$20,$1C,$81,$60
B124_8112:
    LDA #$30                    ; 8112
    STA SQ1_VOL,X               ; 8114
    JSR ApuWriteDelay           ; 8117
    BNE B124_812E               ; 811A
RestoreChannelVolume:
; writes volume $30 if the channel is resting or muted ($0513,X & $41, $0569), else RefreshChannelVolume
    LDA SndChanFlags,X          ; 811C
    AND #$41                    ; 811F
    ORA SndMuteFlag             ; 8121
    BNE B124_8112               ; 8124
    LDA SndChanVolume,X         ; 8126
    JSR RefreshChannelVolume    ; 8129
    LDX #$00                    ; 812C
B124_812E:
    LDA SndPeriodLoLast,X       ; 812E
    STA SQ1_LO,Y                ; 8131
    JSR ApuWriteDelay           ; 8134
    LDA SndPeriodHiLast,X       ; 8137
    ORA #$08                    ; 813A
    STA SQ1_HI,Y                ; 813C
    JMP ApuWriteDelay           ; 813F
; library code that never runs (static decode, see tools/libcode.py)
    LDA SndFrameDivider         ; 8142
    BEQ B124_8158               ; 8145
    INC SndFrameDivCount        ; 8147
    LDA SndFrameDivCount        ; 814A
    CMP SndFrameDivider         ; 814D
    BNE B124_8158               ; 8150
    LDA #$00                    ; 8152
    STA SndFrameDivCount        ; 8154
    RTS                         ; 8157
B124_8158:
    LDA SndMuteRequest          ; 8158
    CMP SndMuteFlag             ; 815B
    BEQ UpdateSoundChannels     ; 815E
    JSR ApplySoundMute          ; 8160
UpdateSoundChannels:
; loops X over six channels (register offset from $8DC7) and runs UpdateSoundChannel for each active one ($0507,X != 0)
    LDX #$00                    ; 8163
    LDY #$00                    ; 8165
B124_8167:
    STX SndCurChannel           ; 8167
    STY SndCurRegOffset         ; 816A
    LDA SndChanSound,X          ; 816D
    BEQ B124_8175               ; 8170
    JSR UpdateSoundChannel      ; 8172
B124_8175:
    INX                         ; 8175
    CPX #$06                    ; 8176
    BEQ B124_8181               ; 8178
    LDA B124_8DC7,X             ; 817A
    TAY                         ; 817D
    JMP B124_8167               ; 817E
B124_8181:
    RTS                         ; 8181
UpdateSoundChannel:
; counts down note length $0501,X; at zero reads the channel's data stream ($0525/$052B,X); else steps envelopes
    JSR SelectSoundStubY        ; 8182
    LDA SndMuteFlag             ; 8185
    BEQ B124_8191               ; 8188
    LDA SndChanSound,X          ; 818A
    CMP #$27                    ; 818D
    BNE B124_8181               ; 818F
B124_8191:
    DEC SndNoteTimer,X          ; 8191
    BNE B124_81A8               ; 8194
    LDY #$00                    ; 8196
    LDA SndStreamLo,X           ; 8198
    STA SndStreamPtr            ; 819B
    LDA SndStreamHi,X           ; 819D
    STA SndStreamPtr+1          ; 81A0
    LDA SndChanFlags,X          ; 81A2
    JMP ParseChannelStream      ; 81A5
B124_81A8:
    CPX #$02                    ; 81A8
    BEQ B124_821D               ; 81AA
    BCS B124_8181               ; 81AC
    LDA SndChanFlags,X          ; 81AE
    AND #$41                    ; 81B1
    BNE B124_8181               ; 81B3
    LDA SndEchoMode,X           ; 81B5
    BMI B124_81DE               ; 81B8
    LDA SndChanTempo,X          ; 81BA
    STA SndPtr                  ; 81BD
    LDA SndEchoMode,X           ; 81BF
    AND #$10                    ; 81C2
    BEQ B124_81CB               ; 81C4
    LDA SndPtr                  ; 81C6
    ASL A                       ; 81C8
    STA SndPtr                  ; 81C9
B124_81CB:
    LDA SndNoteTimer,X          ; 81CB
B124_81CE:
    SEC                         ; 81CE
    SBC SndPtr                  ; 81CF
    BEQ B124_820D               ; 81D1
    BCS B124_81CE               ; 81D3
B124_81D5:
    LDA SndChanFlags,X          ; 81D5
    AND #$06                    ; 81D8
    CMP #$06                    ; 81DA
    BEQ B124_81ED               ; 81DC
B124_81DE:
    LDA SndChanMode,X           ; 81DE
    AND #$10                    ; 81E1
    BEQ B124_81ED               ; 81E3
    DEC SndPitchEnvDelay,X      ; 81E5
    BNE B124_81ED               ; 81E8
    INC SndPitchEnvDelay,X      ; 81EA
B124_81ED:
    DEC SndVolEnvDelay,X        ; 81ED
    BNE B124_820C               ; 81F0
    INC SndVolEnvDelay,X        ; 81F2
    JSR CheckNoteRelease        ; 81F5
    LDA SndChanFlags,X          ; 81F8
    AND #$06                    ; 81FB
    TAY                         ; 81FD
    LDA B124_8DCD,Y             ; 81FE
    STA SndPtr                  ; 8201
    INY                         ; 8203
    LDA B124_8DCD,Y             ; 8204
    STA SndPtr+1                ; 8207
    JMP (SndPtr)                ; 8209
B124_820C:
    RTS                         ; 820C
B124_820D:
    LDA SndNotePeriodLo,X       ; 820D
    STA SndPeriod               ; 8210
    LDA SndNotePeriodHi,X       ; 8212
    STA SndPeriod+1             ; 8215
    JSR StorePeriodHistory      ; 8217
    JMP B124_81D5               ; 821A
B124_821D:
    INC SndTriangleTick         ; 821D
    LDA SndTriangleTick         ; 8220
    AND #$40                    ; 8223
    BNE B124_8248               ; 8225
    LDA SndTriangleTick         ; 8227
    AND #$0F                    ; 822A
    BNE B124_8248               ; 822C
    LDA SndNoteLevel,X          ; 822E
    BEQ B124_8248               ; 8231
    CMP #$80                    ; 8233
    BCS B124_8248               ; 8235
    LDA SndTriLinear            ; 8237
    SEC                         ; 823A
    SBC #$40                    ; 823B
    BCC B124_8248               ; 823D
    STA SndTriLinear            ; 823F
    STA TRI_LINEAR              ; 8242
    JSR ApuWriteDelay           ; 8245
B124_8248:
    RTS                         ; 8248
StepVolumeEnvelope:
; reads envelope table $8E45 (index $0597,X, position $059B,X) and writes the volume
    LDA SndVolEnvelope,X        ; 8249
    ASL A                       ; 824C
    TAY                         ; 824D
    LDA B124_8E45,Y             ; 824E
    STA SndPtr                  ; 8251
    INY                         ; 8253
    LDA B124_8E45,Y             ; 8254
    STA SndPtr+1                ; 8257
B124_8259:
    LDA SndVolEnvStep,X         ; 8259
    TAY                         ; 825C
    LDA (SndPtr),Y              ; 825D
    CMP #$FB                    ; 825F
    BCS B124_82BE               ; 8261
    CMP #$10                    ; 8263
    BCC B124_826E               ; 8265
    LSR A                       ; 8267
    LSR A                       ; 8268
    LSR A                       ; 8269
    LSR A                       ; 826A
    STA SndVolEnvDelay,X        ; 826B
B124_826E:
    INC SndVolEnvStep,X         ; 826E
    LDA (SndPtr),Y              ; 8271
    AND #$0F                    ; 8273
    BEQ SetChannelVolume        ; 8275
    SEC                         ; 8277
    SBC SndVolumeDrop,X         ; 8278
    BCC B124_8281               ; 827B
    BEQ B124_8281               ; 827D
    BNE SetChannelVolume        ; 827F
B124_8281:
    LDA #$01                    ; 8281
SetChannelVolume:
; stores A in the channel volume $055B,X, then RefreshChannelVolume
    STA SndChanVolume,X         ; 8283
RefreshChannelVolume:
; volume $055B,X less $056D,X, ORed with duty $0567,X, written to $4000,X unless the channel is taken over
    ORA SndChanVolume,X         ; 8286
    BEQ B124_8293               ; 8289
    SEC                         ; 828B
    SBC SndVolumeLimit,X        ; 828C
    BCC B124_82B0               ; 828F
    BEQ B124_82B0               ; 8291
B124_8293:
    STA SndPtr                  ; 8293
    LDA SndChanMode,X           ; 8295
    AND #$20                    ; 8298
    BNE B124_82B4               ; 829A
    LDA SndPtr                  ; 829C
    ORA SndChanDuty,X           ; 829E
B124_82A1:
    JSR GetChannelRegOffset     ; 82A1
    BCS B124_82AC               ; 82A4
    STA SQ1_VOL,X               ; 82A6
    JSR ApuWriteDelay           ; 82A9
B124_82AC:
    LDX SndCurChannel           ; 82AC
    RTS                         ; 82AF
B124_82B0:
    LDA #$01                    ; 82B0
    BNE B124_8293               ; 82B2
B124_82B4:
    LDA SndAltDuty,X            ; 82B4
    AND #$F0                    ; 82B7
    ORA SndPtr                  ; 82B9
    JMP B124_82A1               ; 82BB
B124_82BE:
    CMP #$FE                    ; 82BE
    BEQ B124_82D0               ; 82C0
    BCS B124_8343               ; 82C2
    INC SndVolEnvStep,X         ; 82C4
    LDA SndVolEnvStep,X         ; 82C7
    STA SndVolEnvLoopStep,X     ; 82CA
    JMP B124_8259               ; 82CD
B124_82D0:
    INY                         ; 82D0
    INC SndVolEnvLoopCount,X    ; 82D1
    LDA (SndPtr),Y              ; 82D4
    CMP SndVolEnvLoopCount,X    ; 82D6
    BNE B124_82EC               ; 82D9
    LDA #$00                    ; 82DB
    STA SndVolEnvLoopCount,X    ; 82DD
    STA SndVolEnvLoopStep,X     ; 82E0
    INC SndVolEnvStep,X         ; 82E3
    INC SndVolEnvStep,X         ; 82E6
    JMP B124_8259               ; 82E9
B124_82EC:
    LDA SndVolEnvLoopStep,X     ; 82EC
    STA SndVolEnvStep,X         ; 82EF
    JMP B124_8259               ; 82F2
B124_82F5:
; data region $2482F5-$248308 (unused): never-run code from $82F5 (after the JMP at $82F2): DEC $059B,X, BMI $8343, DEC $055B,X, BMI $8305, LDA $055B,X, JMP $8283, INC $055B,X, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives its entry points $82F5, $8305 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $DE,$9B,$05,$30,$49,$DE,$5B,$05,$30,$06,$BD,$5B,$05,$4C,$83,$82
    .byte $FE,$5B,$05,$60
B124_8309:
    LDA SndChanFlags,X          ; 8309
    AND #$02                    ; 830C
    BNE B124_835A               ; 830E
CheckNoteRelease:
; when the note time left $0501,X drops below $05A1,X sets bits 1-2 of $0513,X
    LDA SndChanFlags,X          ; 8310
    AND #$06                    ; 8313
    CMP #$06                    ; 8315
    BEQ B124_834D               ; 8317
    LDA SndNoteTimer,X          ; 8319
    CMP SndReleaseTime,X        ; 831C
    BCS B124_834D               ; 831F
    LDA SndChanFlags,X          ; 8321
    ORA #$06                    ; 8324
    STA SndChanFlags,X          ; 8326
    LDA SndAltDuty,X            ; 8329
    AND #$0C                    ; 832C
    BNE B124_834E               ; 832E
    JMP SetAltDutyFlagFromBit1  ; 8330
SetAltDutyFlagFromBit1:
; sets $0572,X bit 5 when bit 1 of $05B9,X is set (with bit 5 set RefreshChannelVolume uses the high nibble of $05B9,X instead of the duty)
    LDA SndAltDuty,X            ; 8333
    AND #$02                    ; 8336
    BEQ B124_8342               ; 8338
    LDA SndChanMode,X           ; 833A
    ORA #$20                    ; 833D
    STA SndChanMode,X           ; 833F
B124_8342:
    RTS                         ; 8342
B124_8343:
    LDA SndChanFlags,X          ; 8343
    ORA #$04                    ; 8346
    AND #$FD                    ; 8348
    STA SndChanFlags,X          ; 834A
B124_834D:
    RTS                         ; 834D
B124_834E:
    LSR A                       ; 834E
    LSR A                       ; 834F
    STA SndPtr                  ; 8350
    JSR SetAltDutyFlagFromBit1  ; 8352
    LDA SndPtr                  ; 8355
    JMP SetChannelVolume        ; 8357
B124_835A:
    LDA SndEchoMode,X           ; 835A
    BMI B124_8389               ; 835D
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
    BNE B124_837B               ; 8377
    ORA #$04                    ; 8379
B124_837B:
    TAY                         ; 837B
    LDA SndPeriodHistLo,Y       ; 837C
    STA SndPeriod               ; 837F
    LDA SndPeriodHistHi,Y       ; 8381
    STA SndPeriod+1             ; 8384
    JSR WriteChannelPeriodRegs  ; 8386
B124_8389:
    LDA SndAltDuty,X            ; 8389
    AND #$0C                    ; 838C
    BNE B124_834D               ; 838E
    LDA SndVolEnvelope,X        ; 8390
    BMI B124_83BA               ; 8393
    LDA SndVolEnvStep,X         ; 8395
    BMI B124_83BA               ; 8398
    DEC SndFadeTimer,X          ; 839A
    BEQ B124_83A2               ; 839D
    JMP StepVolumeEnvelope      ; 839F
B124_83A2:
    INC SndVolumeDrop,X         ; 83A2
    LDA SndVolumeDrop,X         ; 83A5
    CMP #$10                    ; 83A8
    BCC B124_83B1               ; 83AA
    LDA #$0F                    ; 83AC
    STA SndVolumeDrop,X         ; 83AE
B124_83B1:
    LDA SndFadeRate,X           ; 83B1
    STA SndFadeTimer,X          ; 83B4
    JMP StepVolumeEnvelope      ; 83B7
B124_83BA:
    DEC SndFadeTimer,X          ; 83BA
    BNE B124_834D               ; 83BD
    LDA SndFadeRate,X           ; 83BF
    STA SndFadeTimer,X          ; 83C2
    DEC SndChanVolume,X         ; 83C5
    BMI B124_83D3               ; 83C8
    LDA #$01                    ; 83CA
    CMP SndChanVolume,X         ; 83CC
    BEQ B124_83D3               ; 83CF
    BCS B124_83D9               ; 83D1
B124_83D3:
    LDA SndChanVolume,X         ; 83D3
    JMP RefreshChannelVolume    ; 83D6
B124_83D9:
    INC SndChanVolume,X         ; 83D9
    RTS                         ; 83DC
UpdatePitchEnvelope:
; pitch envelope $05B1,X (table $8E45) at step $05B3,X, scaled by $05AF,X (ScalePitchStep), added to or subtracted from the period $0591/$0594,X
; data region $2483DD-$2484A5 (code): bank 124 $83DD-$84A6: reached from the not-taken side of BEQ $87C0
    LDA SndPitchEnvelope,X      ; 83DD
    ASL A                       ; 83E0
    TAY                         ; 83E1
    LDA B124_8E45,Y             ; 83E2
    STA SndPtr                  ; 83E5
    INY                         ; 83E7
    LDA B124_8E45,Y             ; 83E8
    STA SndPtr+1                ; 83EB
    LDA SndPitchEnvStep,X       ; 83ED
    TAY                         ; 83F0
    LDA (SndPtr),Y              ; 83F1
    CMP #$FB                    ; 83F3
    BCS B124_8469               ; 83F5
    CMP #$10                    ; 83F7
    BCC B124_8402               ; 83F9
    LSR A                       ; 83FB
    LSR A                       ; 83FC
    LSR A                       ; 83FD
    LSR A                       ; 83FE
    STA SndPitchEnvDelay,X      ; 83FF
B124_8402:
    INC SndPitchEnvStep,X       ; 8402
    LDA (SndPtr),Y              ; 8405
    AND #$0F                    ; 8407
    STA SndPtr                  ; 8409
    CMP #$08                    ; 840B
    BCS B124_8416               ; 840D
    JSR ScalePitchStep          ; 840F
    JSR AddPitchStep            ; 8412
    RTS                         ; 8415
B124_8416:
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
B124_842A:
    DEX                         ; 842A
    BEQ B124_8433               ; 842B
    CLC                         ; 842D
    ADC SndPtr                  ; 842E
    JMP B124_842A               ; 8430
B124_8433:
    LDX SndCurChannel           ; 8433
    STA SndPtr                  ; 8436
    RTS                         ; 8438
AddPitchStep:
; $FC/$FD = period $0591/$0594,X + A
    CLC                         ; 8439
    ADC SndNotePeriodLo,X       ; 843A
    STA SndPeriod               ; 843D
    BCC B124_8449               ; 843F
    LDA SndNotePeriodHi,X       ; 8441
    STA SndPeriod+1             ; 8444
    INC SndPeriod+1             ; 8446
    RTS                         ; 8448
B124_8449:
    LDA SndNotePeriodHi,X       ; 8449
    STA SndPeriod+1             ; 844C
    RTS                         ; 844E
SubtractPitchStep:
; $FC/$FD = period $0591/$0594,X - $F2
    LDA SndNotePeriodLo,X       ; 844F
    SEC                         ; 8452
    SBC SndPtr                  ; 8453
    BCS B124_8461               ; 8455
    STA SndPeriod               ; 8457
    LDA SndNotePeriodHi,X       ; 8459
    STA SndPeriod+1             ; 845C
    DEC SndPeriod+1             ; 845E
    RTS                         ; 8460
B124_8461:
    STA SndPeriod               ; 8461
    LDA SndNotePeriodHi,X       ; 8463
    STA SndPeriod+1             ; 8466
    RTS                         ; 8468
B124_8469:
    CMP #$FE                    ; 8469
    BEQ B124_847B               ; 846B
    BCS B124_84A0               ; 846D
    INC SndPitchEnvStep,X       ; 846F
    LDA SndPitchEnvStep,X       ; 8472
    STA SndPitchEnvLoopStep,X   ; 8475
    JMP UpdatePitchEnvelope     ; 8478
B124_847B:
    INY                         ; 847B
    INC SndPitchEnvLoopCount,X  ; 847C
    LDA (SndPtr),Y              ; 847F
    CMP SndPitchEnvLoopCount,X  ; 8481
    BNE B124_8497               ; 8484
    LDA #$00                    ; 8486
    STA SndPitchEnvLoopCount,X  ; 8488
    STA SndPitchEnvLoopStep,X   ; 848B
    INC SndPitchEnvStep,X       ; 848E
    INC SndPitchEnvStep,X       ; 8491
    JMP UpdatePitchEnvelope     ; 8494
B124_8497:
    LDA SndPitchEnvLoopStep,X   ; 8497
    STA SndPitchEnvStep,X       ; 849A
    JMP UpdatePitchEnvelope     ; 849D
B124_84A0:
    LDA #$FF                    ; 84A0
    STA SndPitchEnvDelay,X      ; 84A2
    RTS                         ; 84A5
ParseChannelStream:
; reached by JMP from UpdateSoundChannel and the command handlers: data byte at ($F0),Y, $C0 and up dispatched through the pointer table $8DE1, others handled as notes ($872C)
    LSR A                       ; 84A6
    BCC ParseCommandsFormat0    ; 84A7
    JMP ParseCommandsFormat1    ; 84A9
ParseCommandsFormat0:
; channel data with $0513 bit 0 clear: $C0-$FF commands through the pointer table at $8DE1, other bytes are notes (StartChannelNote)
    LDA SndCurChannel           ; 84AC
    CMP #$03                    ; 84AF
    BEQ B124_84D9               ; 84B1
    LDA (SndStreamPtr),Y        ; 84B3
    AND #$F0                    ; 84B5
    CMP #$C0                    ; 84B7
    BCS B124_84BE               ; 84B9
    JMP StartChannelNote        ; 84BB
B124_84BE:
    AND #$30                    ; 84BE
    LSR A                       ; 84C0
    LSR A                       ; 84C1
    LSR A                       ; 84C2
    TAX                         ; 84C3
    LDA B124_8DE1,X             ; 84C4
    STA SndPtr                  ; 84C7
    INX                         ; 84C9
    LDA B124_8DE1,X             ; 84CA
    STA SndPtr+1                ; 84CD
    LDX SndCurChannel           ; 84CF
    LDA (SndStreamPtr),Y        ; 84D2
    AND #$0F                    ; 84D4
    JMP (SndPtr)                ; 84D6
B124_84D9:
    LDA (SndStreamPtr),Y        ; 84D9
    AND #$F0                    ; 84DB
    CMP #$F0                    ; 84DD
    BNE B124_84EF               ; 84DF
    LDA (SndStreamPtr),Y        ; 84E1
    AND #$0F                    ; 84E3
    CMP #$0B                    ; 84E5
    BCS B124_84EC               ; 84E7
    JMP SetNoteLengthFromStream ; 84E9
B124_84EC:
    JMP RunChannelFlowCommand   ; 84EC
B124_84EF:
    CMP #$E0                    ; 84EF
    BEQ B124_8535               ; 84F1
    CMP #$D0                    ; 84F3
    BEQ B124_84FA               ; 84F5
    JMP SetNoteLengthFromStream ; 84F7
B124_84FA:
    LDA (SndStreamPtr),Y        ; 84FA
    AND #$0F                    ; 84FC
    STA SndChanTempo,X          ; 84FE
    LDA SndChanFlags,X          ; 8501
    AND #$7F                    ; 8504
    STA SndChanFlags,X          ; 8506
    INY                         ; 8509
    JMP B124_84D9               ; 850A
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly
    LDA (SndStreamPtr),Y        ; 850D
    LSR A                       ; 850F
    LSR A                       ; 8510
    LSR A                       ; 8511
    LSR A                       ; 8512
    CMP #$0F                    ; 8513
    BNE B124_851D               ; 8515
    LDA #$0F                    ; 8517
    STA SND_CHN                 ; 8519
    RTS                         ; 851C
B124_851D:
    CMP #$0C                    ; 851D
    BNE B124_8522               ; 851F
    RTS                         ; 8521
B124_8522:
    TAX                         ; 8522
    LDA SndChanFlags+3          ; 8523
    BMI B124_8560               ; 8526
    LDA B124_8DBB,X             ; 8528
    LDX SndCurChannel           ; 852B
; data region $24852E-$248534 (code): bank 124 $852E-$8535: reached from the fall-through of LDX $852B
    CMP #$37                    ; 852E
    BCS PlayDmcSample           ; 8530
    JMP PlayDrumSound           ; 8532
B124_8535:
    LDA SndChanFlags,X          ; 8535
    ORA #$80                    ; 8538
    STA SndChanFlags,X          ; 853A
    LDA (SndStreamPtr),Y        ; 853D
    AND #$0F                    ; 853F
    CMP #$04                    ; 8541
    BNE B124_854E               ; 8543
    LDA #$03                    ; 8545
    STA SndDrumKitOffset        ; 8547
B124_854A:
    INY                         ; 854A
    JMP B124_84D9               ; 854B
B124_854E:
    CMP #$03                    ; 854E
    BNE B124_8557               ; 8550
    LDA #$0F                    ; 8552
    STA SndDrumKitOffset        ; 8554
B124_8557:
    BNE B124_854A               ; 8557
    LDA #$1B                    ; 8559
    STA SndDrumKitOffset        ; 855B
    BNE B124_854A               ; 855E
B124_8560:
    TXA                         ; 8560
    CLC                         ; 8561
    ADC SndDrumKitOffset        ; 8562
    BNE B124_8570               ; 8565
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3
    SEC                         ; 8567
    SBC #$35                    ; 8568
    STA SndCurSound             ; 856A
    LDA SndCurSound             ; 856D
B124_8570:
    ASL A                       ; 8570
    ASL A                       ; 8571
    TAX                         ; 8572
    LDA #$0F                    ; 8573
    STA SND_CHN                 ; 8575
    LDA B124_900F,X             ; 8578
    STA DMC_FREQ                ; 857B
    LDA B124_9010,X             ; 857E
    STA DMC_RAW                 ; 8581
    LDA B124_9011,X             ; 8584
    STA DMC_START               ; 8587
    LDA B124_9012,X             ; 858A
    STA DMC_LEN                 ; 858D
    LDA #$1F                    ; 8590
    STA SND_CHN                 ; 8592
    LDX #$03                    ; 8595
    RTS                         ; 8597
ParseCommandsFormat1:
; channel data with $0513 bit 0 set: $F0-$FA notes, $FB-$FF flow commands (RunChannelFlowCommand), high nibble 0 sets length/duty/sweep
    LDA (SndStreamPtr),Y        ; 8598
    CMP #$E6                    ; 859A
    BCS B124_85A1               ; 859C
    JMP B124_85B6               ; 859E
B124_85A1:
    CMP #$F0                    ; 85A1
    BCC B124_85B2               ; 85A3
    AND #$0F                    ; 85A5
    CMP #$0B                    ; 85A7
    BCC B124_85AE               ; 85A9
    JMP RunChannelFlowCommand   ; 85AB
B124_85AE:
    LDA (SndStreamPtr),Y        ; 85AE
    BNE B124_85B6               ; 85B0
B124_85B2:
    CPX #$05                    ; 85B2
    BEQ B124_85B6               ; 85B4
B124_85B6:
    AND #$F0                    ; 85B6
    CMP #$00                    ; 85B8
    BNE B124_862F               ; 85BA
    LDA (SndStreamPtr),Y        ; 85BC
    AND #$0F                    ; 85BE
    BNE B124_85C5               ; 85C0
    JMP B124_862F               ; 85C2
B124_85C5:
    STA SndChanTempo,X          ; 85C5
    LDA SndChanFlags,X          ; 85C8
    AND #$F9                    ; 85CB
    STA SndChanFlags,X          ; 85CD
    INY                         ; 85D0
    LDA (SndStreamPtr),Y        ; 85D1
    CPX #$02                    ; 85D3
    BEQ B124_861D               ; 85D5
    CPX #$05                    ; 85D7
    BNE B124_85E3               ; 85D9
    LDA #$30                    ; 85DB
    STA SndChanDuty,X           ; 85DD
    JMP B124_8627               ; 85E0
B124_85E3:
    STA SndChanDuty,X           ; 85E3
    INY                         ; 85E6
    LDA (SndStreamPtr),Y        ; 85E7
    CMP #$88                    ; 85E9
    BEQ B124_8610               ; 85EB
    LDA SndChanFlags,X          ; 85ED
    ORA #$80                    ; 85F0
    STA SndChanFlags,X          ; 85F2
    LDA (SndStreamPtr),Y        ; 85F5
B124_85F7:
    CPX #$04                    ; 85F7
    BNE B124_85FE               ; 85F9
    STA SndSweepCh4             ; 85FB
B124_85FE:
    JSR GetChannelRegOffset     ; 85FE
    BCS B124_8609               ; 8601
    STA SQ1_SWEEP,X             ; 8603
    JSR ApuWriteDelay           ; 8606
B124_8609:
    LDX SndCurChannel           ; 8609
    INY                         ; 860C
B124_860D:
    JMP ParseCommandsFormat1    ; 860D
B124_8610:
    LDA SndChanFlags,X          ; 8610
    AND #$7F                    ; 8613
    STA SndChanFlags,X          ; 8615
    LDA #$7F                    ; 8618
    JMP B124_85F7               ; 861A
B124_861D:
    STA TRI_LINEAR              ; 861D
    JSR ApuWriteDelay           ; 8620
    INY                         ; 8623
    JMP ParseCommandsFormat1    ; 8624
B124_8627:
    CMP #$00                    ; 8627
    BNE B124_860D               ; 8629
    INY                         ; 862B
; data region $24862C-$24862E (code): bank 124 $862C-$862F: reached from the not-taken side of BNE $8629
    JMP ParseCommandsFormat1    ; 862C
B124_862F:
    CPX #$05                    ; 862F
    BNE B124_863A               ; 8631
    LDA (SndStreamPtr),Y        ; 8633
    CMP #$10                    ; 8635
    BNE B124_863A               ; 8637
    INY                         ; 8639
B124_863A:
    LDA SndChanTempo,X          ; 863A
    STA SndNoteTimer,X          ; 863D
    LDA (SndStreamPtr),Y        ; 8640
    CPX #$02                    ; 8642
    BEQ B124_8669               ; 8644
    LSR A                       ; 8646
    LSR A                       ; 8647
    LSR A                       ; 8648
    LSR A                       ; 8649
    STA SndNoteLevel,X          ; 864A
    CPX #$05                    ; 864D
    BEQ B124_865B               ; 864F
    LDA SndChanDuty,X           ; 8651
    AND #$10                    ; 8654
    BEQ B124_8685               ; 8656
    LDA SndNoteLevel,X          ; 8658
B124_865B:
    ORA SndChanDuty,X           ; 865B
B124_865E:
    JSR GetChannelRegOffset     ; 865E
    BCS B124_8669               ; 8661
    STA SQ1_VOL,X               ; 8663
    JSR ApuWriteDelay           ; 8666
B124_8669:
    LDX SndCurChannel           ; 8669
    LDA (SndStreamPtr),Y        ; 866C
    AND #$0F                    ; 866E
    CPX #$05                    ; 8670
    BEQ B124_867D               ; 8672
    STA SndPeriod+1             ; 8674
    LDA (SndStreamPtr),Y        ; 8676
    BEQ B124_867D               ; 8678
    INY                         ; 867A
    LDA (SndStreamPtr),Y        ; 867B
B124_867D:
    STA SndPeriod               ; 867D
    JSR WriteChannelPeriod      ; 867F
    JMP AdvanceChannelPointer   ; 8682
B124_8685:
    LDA SndChanDuty,X           ; 8685
    JMP B124_865E               ; 8688
StartTriangleNote:
; triangle (channel 2) note: linear counter from $0563 and the command's low nibble
    LDA (SndStreamPtr),Y        ; 868B
    AND #$0F                    ; 868D
    TAX                         ; 868F
    INX                         ; 8690
    LDA #$00                    ; 8691
    STA SndTriangleTick         ; 8693
    LDA SndNoteLevel+2          ; 8696
    STA SndPtr                  ; 8699
    BEQ B124_86B4               ; 869B
    CMP #$80                    ; 869D
    BCS B124_86CB               ; 869F
    INC SndPtr                  ; 86A1
    LDA SndPtr                  ; 86A3
B124_86A5:
    DEX                         ; 86A5
    BEQ B124_86B0               ; 86A6
    CLC                         ; 86A8
    ADC SndPtr                  ; 86A9
    BCS B124_86B4               ; 86AB
    JMP B124_86A5               ; 86AD
B124_86B0:
    CMP #$80                    ; 86B0
    BCC B124_86B6               ; 86B2
B124_86B4:
    LDA #$90                    ; 86B4
B124_86B6:
    STA TRI_LINEAR              ; 86B6
    JSR ApuWriteDelay           ; 86B9
    STA SndTriLinear            ; 86BC
    LDX SndCurChannel           ; 86BF
    LDA SndChanMode,X           ; 86C2
    BPL B124_86C8               ; 86C5
    RTS                         ; 86C7
B124_86C8:
    JMP SetNotePeriod           ; 86C8
B124_86CB:
    SEC                         ; 86CB
    SBC #$80                    ; 86CC
    JMP B124_86B6               ; 86CE
B124_86D1:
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
; $0572,X bit 5 = bit 0 of $05B9,X
    LDA SndChanMode,X           ; 86F9
    AND #$DF                    ; 86FC
    STA SndChanMode,X           ; 86FE
    LDA SndAltDuty,X            ; 8701
    LSR A                       ; 8704
    BCC B124_870F               ; 8705
    LDA SndChanMode,X           ; 8707
    ORA #$20                    ; 870A
    STA SndChanMode,X           ; 870C
B124_870F:
    RTS                         ; 870F
B124_8710:
    AND #$7F                    ; 8710
    STA SndScratch              ; 8712
    TXA                         ; 8714
    SEC                         ; 8715
    SBC SndScratch              ; 8716
    BCS B124_8782               ; 8718
    SEC                         ; 871A
    SBC #$E8                    ; 871B
    TAX                         ; 871D
    LDA B124_8DE9,X             ; 871E
    STA SndPeriod               ; 8721
    INX                         ; 8723
    LDA B124_8DE9,X             ; 8724
    STA SndPeriod+1             ; 8727
    JMP B124_878E               ; 8729
StartChannelNote:
; note command: length (SetNoteLengthFromStream), envelopes reset, then SetNotePeriod; channel 2 goes to StartTriangleNote
    JSR SetNoteLengthFromStream ; 872C
    CPX #$02                    ; 872F
    BNE B124_8736               ; 8731
    JMP StartTriangleNote       ; 8733
B124_8736:
    JSR SetAltDutyFlagFromBit0  ; 8736
    LDA SndVolEnvelope,X        ; 8739
    BMI B124_86D1               ; 873C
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
; period from the note table (high nibble of the command, transposed by $058E,X) to $0591/$0594,X and the APU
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
    BEQ B124_8783               ; 8779
    BMI B124_8710               ; 877B
    TXA                         ; 877D
    CLC                         ; 877E
    ADC SndTranspose,Y          ; 877F
B124_8782:
    TAX                         ; 8782
B124_8783:
    LDA B124_8E01,X             ; 8783
    STA SndPeriod               ; 8786
    INX                         ; 8788
    LDA B124_8E01,X             ; 8789
    STA SndPeriod+1             ; 878C
B124_878E:
    PLA                         ; 878E
    TAY                         ; 878F
    LDX SndCurChannel           ; 8790
    LDA SndOctave,X             ; 8793
    TAX                         ; 8796
B124_8797:
    CPX #$05                    ; 8797
    BEQ B124_87A2               ; 8799
    LSR SndPeriod+1             ; 879B
    ROR SndPeriod               ; 879D
    INX                         ; 879F
    BNE B124_8797               ; 87A0
B124_87A2:
    LDX SndCurChannel           ; 87A2
    LDA SndPeriod               ; 87A5
    STA SndNotePeriodLo,X       ; 87A7
    LDA SndPeriod+1             ; 87AA
    STA SndNotePeriodHi,X       ; 87AC
    CPX #$02                    ; 87AF
    BEQ B124_87CE               ; 87B1
    LDA SndEchoMode,X           ; 87B3
    BMI B124_87BB               ; 87B6
    JSR StorePeriodHistory      ; 87B8
B124_87BB:
    LDA SndChanMode,X           ; 87BB
    AND #$10                    ; 87BE
    BEQ B124_87CE               ; 87C0
    LDA SndPitchEnvDelaySet,X   ; 87C2
    BNE B124_87CE               ; 87C5
    TYA                         ; 87C7
    PHA                         ; 87C8
    JSR UpdatePitchEnvelope     ; 87C9
    PLA                         ; 87CC
    TAY                         ; 87CD
B124_87CE:
    JSR WriteChannelPeriod      ; 87CE
    JMP AdvanceChannelPointer   ; 87D1
WriteChannelPeriod:
; writes the period in $FC/$FD to $4002/$4003 of the channel (via GetChannelRegOffset)
    CPX #$05                    ; 87D4
    BEQ WriteChannelPeriodRegs  ; 87D6
    JSR ApplyPeriodOffset       ; 87D8
    CPX #$02                    ; 87DB
    BEQ WriteChannelPeriodRegs  ; 87DD
    LDA SndChanMode,X           ; 87DF
    AND #$10                    ; 87E2
    BEQ B124_87EE               ; 87E4
    LDA SndPitchEnvDelay,X      ; 87E6
    CMP #$FF                    ; 87E9
    BNE B124_87EE               ; 87EB
    RTS                         ; 87ED
B124_87EE:
    LDA SndPeriod+1             ; 87EE
    CMP SndPeriodHiLast,X       ; 87F0
    BNE B124_8807               ; 87F3
    LDA SndChanFlags,X          ; 87F5
    AND #$81                    ; 87F8
    CMP #$81                    ; 87FA
    BEQ WriteChannelPeriodRegs  ; 87FC
    LDA SndChanDuty,X           ; 87FE
    AND #$10                    ; 8801
    BNE B124_8817               ; 8803
WriteChannelPeriodRegs:
; the second half of WriteChannelPeriod without the offset and the unchanged-high-byte test: $FD to $0555,X and SQ1_HI+X, $FC to SQ1_LO+X
    LDA SndPeriod+1             ; 8805
B124_8807:
    STA SndPeriodHiLast,X       ; 8807
    ORA #$08                    ; 880A
    JSR GetChannelRegOffset     ; 880C
    BCS B124_8817               ; 880F
    STA SQ1_HI,X                ; 8811
    JSR ApuWriteDelay           ; 8814
B124_8817:
    LDA SndPeriod               ; 8817
    LDX SndCurChannel           ; 8819
    CPX #$02                    ; 881C
    BCS B124_8823               ; 881E
    STA SndPeriodLoLast,X       ; 8820
B124_8823:
    JSR GetChannelRegOffset     ; 8823
    BCS B124_882E               ; 8826
    STA SQ1_LO,X                ; 8828
    JSR ApuWriteDelay           ; 882B
B124_882E:
    LDX SndCurChannel           ; 882E
    RTS                         ; 8831
StorePeriodHistory:
; $FC/$FD into a 4-entry ring at $05C1/$05C9 (index $05BD,X; channel 1 uses the second half)
    STY SndPtr                  ; 8832
    LDA SndPeriodHistIndex,X    ; 8834
    CPX #$01                    ; 8837
    BNE B124_883D               ; 8839
    ORA #$04                    ; 883B
B124_883D:
    TAY                         ; 883D
    LDA SndPeriod+1             ; 883E
    STA SndPeriodHistHi,Y       ; 8840
    LDA SndPeriod               ; 8843
    STA SndPeriodHistLo,Y       ; 8845
    LDA SndEchoMode,X           ; 8848
    AND #$40                    ; 884B
    BEQ B124_886A               ; 884D
    LDA SndEchoMode,X           ; 884F
    AND #$BF                    ; 8852
    STA SndEchoMode,X           ; 8854
    LDA #$03                    ; 8857
    STA SndScratch              ; 8859
B124_885B:
    INY                         ; 885B
    LDA SndPeriod+1             ; 885C
    STA SndPeriodHistHi,Y       ; 885E
    LDA SndPeriod               ; 8861
    STA SndPeriodHistLo,Y       ; 8863
    DEC SndScratch              ; 8866
    BNE B124_885B               ; 8868
B124_886A:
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
    BEQ B124_8890               ; 887D
    BPL B124_8891               ; 887F
    AND #$7F                    ; 8881
    STA SndPtr                  ; 8883
    LDA SndPeriod               ; 8885
    CLC                         ; 8887
    ADC SndPtr                  ; 8888
    STA SndPeriod               ; 888A
    BCC B124_8890               ; 888C
    INC SndPeriod+1             ; 888E
B124_8890:
    RTS                         ; 8890
B124_8891:
    LDA SndPeriod               ; 8891
    SEC                         ; 8893
    SBC SndPtr                  ; 8894
    STA SndPeriod               ; 8896
    BCS B124_889C               ; 8898
    DEC SndPeriod+1             ; 889A
B124_889C:
    RTS                         ; 889C
B124_889D:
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
    BEQ B124_88B9               ; 88AA
    LDA SndChanTempo,X          ; 88AC
B124_88AF:
    CLC                         ; 88AF
    ADC SndChanTempo,X          ; 88B0
    DEC SndPtr                  ; 88B3
    BNE B124_88AF               ; 88B5
    BEQ B124_88BC               ; 88B7
B124_88B9:
    LDA SndChanTempo,X          ; 88B9
B124_88BC:
    STA SndNoteTimer,X          ; 88BC
    CPX #$02                    ; 88BF
    BCS B124_88DE               ; 88C1
    LDA SndChanMode,X           ; 88C3
    AND #$10                    ; 88C6
    BEQ B124_88DE               ; 88C8
    LDA SndPitchEnvDelaySet,X   ; 88CA
    STA SndPitchEnvDelay,X      ; 88CD
    INC SndPitchEnvDelay,X      ; 88D0
    LDA #$00                    ; 88D3
    STA SndPitchEnvStep,X       ; 88D5
    STA SndPitchEnvLoopCount,X  ; 88D8
    STA SndPitchEnvLoopStep,X   ; 88DB
B124_88DE:
    CPX #$02                    ; 88DE
    BEQ B124_88F4               ; 88E0
    CPX #$03                    ; 88E2
    BEQ B124_889D               ; 88E4
    LDA SndReleaseFraction,X    ; 88E6
    JSR ScaleNoteLength         ; 88E9
    STA SndReleaseTime,X        ; 88EC
    LDA #$01                    ; 88EF
    STA SndFadeTimer,X          ; 88F1
B124_88F4:
    RTS                         ; 88F4
ScaleNoteLength:
; ($0501,X * (A & $0F)) / 16 into A
    AND #$0F                    ; 88F5
    STA SndPtr                  ; 88F7
    LDA #$00                    ; 88F9
    STA SndScratch              ; 88FB
    STA SndScratch+1            ; 88FD
B124_88FF:
    DEC SndPtr                  ; 88FF
    BMI B124_8911               ; 8901
    CLC                         ; 8903
    LDA SndNoteTimer,X          ; 8904
    ADC SndScratch              ; 8907
    STA SndScratch              ; 8909
    BCC B124_88FF               ; 890B
    INC SndScratch+1            ; 890D
    BNE B124_88FF               ; 890F
B124_8911:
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
    BEQ B124_892C               ; 8923
B124_8925:
    CLC                         ; 8925
B124_8926:
    LDA B124_8DC7,X             ; 8926
    TAX                         ; 8929
    PLA                         ; 892A
    RTS                         ; 892B
B124_892C:
    LDA SndChanSound+4          ; 892C
    BEQ B124_8925               ; 892F
    SEC                         ; 8931
    BNE B124_8926               ; 8932
B124_8934:
    JSR SetNoteLength           ; 8934
    LDA #$00                    ; 8937
    CPX #$02                    ; 8939
    BNE B124_8943               ; 893B
    JSR SilenceTriangle         ; 893D
    JMP B124_8950               ; 8940
B124_8943:
    LDA #$30                    ; 8943
    JSR GetChannelRegOffset     ; 8945
    BCS B124_8950               ; 8948
    STA SQ1_VOL,X               ; 894A
    JSR ApuWriteDelay           ; 894D
B124_8950:
    LDX SndCurChannel           ; 8950
    LDA SndChanFlags,X          ; 8953
    ORA #$40                    ; 8956
    STA SndChanFlags,X          ; 8958
    JMP AdvanceChannelPointer   ; 895B
B124_895E:
    STA SndChanTempo,X          ; 895E
    INY                         ; 8961
    LDA (SndStreamPtr),Y        ; 8962
    CPX #$02                    ; 8964
    BEQ B124_89BD               ; 8966
    AND #$F0                    ; 8968
    STA SndChanDuty,X           ; 896A
    LDA (SndStreamPtr),Y        ; 896D
    AND #$0F                    ; 896F
    STA SndNoteLevel,X          ; 8971
    INY                         ; 8974
    LDA (SndStreamPtr),Y        ; 8975
    AND #$40                    ; 8977
    BNE B124_8980               ; 8979
    LDA (SndStreamPtr),Y        ; 897B
    JMP B124_898C               ; 897D
B124_8980:
    LDA SndChanMode,X           ; 8980
    ORA #$80                    ; 8983
    STA SndChanMode,X           ; 8985
    LDA (SndStreamPtr),Y        ; 8988
    AND #$BF                    ; 898A
B124_898C:
    STA SndVolEnvelope,X        ; 898C
    BPL B124_8995               ; 898F
    LDA #$00                    ; 8991
    BEQ B124_8998               ; 8993
B124_8995:
    LDA SndNoteLevel,X          ; 8995
B124_8998:
    STA SndVolumeLimit,X        ; 8998
    INY                         ; 899B
B124_899C:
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
    BNE B124_89B6               ; 89AF
    LDA #$01                    ; 89B1
    STA SndFadeRate,X           ; 89B3
B124_89B6:
    STA SndFadeTimer,X          ; 89B6
    INY                         ; 89B9
    JMP ParseCommandsFormat0    ; 89BA
B124_89BD:
    STA SndNoteLevel+2          ; 89BD
    INY                         ; 89C0
    JMP ParseCommandsFormat0    ; 89C1
B124_89C4:
    STA SndPtr                  ; 89C4
    LDA SndChanMode,X           ; 89C6
    AND #$7F                    ; 89C9
    STA SndChanMode,X           ; 89CB
    LDA SndPtr                  ; 89CE
    CMP #$06                    ; 89D0
    BCS B124_89DB               ; 89D2
    STA SndOctave,X             ; 89D4
    INY                         ; 89D7
    JMP ParseCommandsFormat0    ; 89D8
B124_89DB:
    AND #$0F                    ; 89DB
    SEC                         ; 89DD
    SBC #$06                    ; 89DE
    ASL A                       ; 89E0
    TAX                         ; 89E1
    LDA B124_89F3,X             ; 89E2
    STA SndPtr                  ; 89E5
    INX                         ; 89E7
    LDA B124_89F3,X             ; 89E8
    STA SndPtr+1                ; 89EB
    LDX SndCurChannel           ; 89ED
    JMP (SndPtr)                ; 89F0
B124_89F3:
; data region $2489F3-$248A06 (table): bank 124: sound driver command handler table at $89F3: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $89DB subtracts 6 and doubles), 10 words, JMP ($00F2)
    .addr B124_8A07             ; 89F3
    .addr B124_8A1E             ; 89F5
    .addr B124_8A30             ; 89F7
    .addr B124_8A34             ; 89F9
    .addr B124_8A66             ; 89FB
    .addr B124_8A79             ; 89FD
    .byte $C9,$8A,$F9,$8A,$06,$8B,$F9,$8A
B124_8A07:
; data region $248A07-$248A33 (code): bank 124 $8A07-$8A34: entries 0, 1, 2 of sound driver command handler table at $89F3: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $89DB subtracts 6 and doubles), 10 words, JMP ($00F2)
    INY                         ; 8A07
    LDA (SndStreamPtr),Y        ; 8A08
    STA SndChanTempo,X          ; 8A0A
    LDA SndChanMode,X           ; 8A0D
    BPL B124_8A1A               ; 8A10
    LDA SndChanTempo,X          ; 8A12
    AND #$0F                    ; 8A15
    STA SndChanTempo,X          ; 8A17
B124_8A1A:
    INY                         ; 8A1A
    JMP ParseCommandsFormat0    ; 8A1B
B124_8A1E:
    INY                         ; 8A1E
    LDA (SndStreamPtr),Y        ; 8A1F
    STA SndVolEnvelope,X        ; 8A21
    LDA SndChanMode,X           ; 8A24
    AND #$7F                    ; 8A27
    STA SndChanMode,X           ; 8A29
    INY                         ; 8A2C
    JMP ParseCommandsFormat0    ; 8A2D
B124_8A30:
    INY                         ; 8A30
    JMP B124_899C               ; 8A31
B124_8A34:
    INY                         ; 8A34
    LDA (SndStreamPtr),Y        ; 8A35
    BEQ B124_8A4E               ; 8A37
    AND #$0F                    ; 8A39
    BEQ B124_8A5E               ; 8A3B
    LDA (SndStreamPtr),Y        ; 8A3D
    STA SndAltDuty,X            ; 8A3F
    LDA SndChanMode,X           ; 8A42
    ORA #$20                    ; 8A45
    STA SndChanMode,X           ; 8A47
B124_8A4A:
    INY                         ; 8A4A
    JMP ParseCommandsFormat0    ; 8A4B
B124_8A4E:
    LDA SndChanMode,X           ; 8A4E
    AND #$DF                    ; 8A51
    STA SndChanMode,X           ; 8A53
    LDA #$00                    ; 8A56
    STA SndAltDuty,X            ; 8A58
    JMP B124_8A4A               ; 8A5B
B124_8A5E:
    LDA (SndStreamPtr),Y        ; 8A5E
    STA SndChanDuty,X           ; 8A60
    JMP B124_8A4A               ; 8A63
B124_8A66:
    INY                         ; 8A66
    LDA (SndStreamPtr),Y        ; 8A67
    BMI B124_8A73               ; 8A69
    ASL A                       ; 8A6B
B124_8A6C:
    STA SndTranspose,X          ; 8A6C
    INY                         ; 8A6F
    JMP ParseCommandsFormat0    ; 8A70
B124_8A73:
    ASL A                       ; 8A73
    ORA #$80                    ; 8A74
    JMP B124_8A6C               ; 8A76
B124_8A79:
; data region $248A79-$248B14 (code): bank 124 $8A79-$8B15: entries 5, 6, 8 of sound driver command handler table at $89F3: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $89DB subtracts 6 and doubles), 10 words, JMP ($00F2)
    INY                         ; 8A79
    LDA (SndStreamPtr),Y        ; 8A7A
    BEQ B124_8ABD               ; 8A7C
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
    BEQ B124_8AAF               ; 8A97
    STA SndPtr                  ; 8A99
    DEC SndPtr                  ; 8A9B
    BEQ B124_8AAC               ; 8A9D
    LDA SndChanTempo,X          ; 8A9F
    CLC                         ; 8AA2
B124_8AA3:
    ADC SndChanTempo,X          ; 8AA3
    DEC SndPtr                  ; 8AA6
    BNE B124_8AA3               ; 8AA8
    BEQ B124_8AAF               ; 8AAA
B124_8AAC:
    LDA SndChanTempo,X          ; 8AAC
B124_8AAF:
    STA SndPitchEnvDelaySet,X   ; 8AAF
    LDA (SndStreamPtr),Y        ; 8AB2
    AND #$0F                    ; 8AB4
    STA SndPitchEnvScale,X      ; 8AB6
    INY                         ; 8AB9
    JMP ParseCommandsFormat0    ; 8ABA
B124_8ABD:
    LDA SndChanMode,X           ; 8ABD
    AND #$EF                    ; 8AC0
    STA SndChanMode,X           ; 8AC2
    INY                         ; 8AC5
    JMP ParseCommandsFormat0    ; 8AC6
    INY                         ; 8AC9
    LDA SndChanMode,X           ; 8ACA
    BPL B124_8AD7               ; 8ACD
    LDA (SndStreamPtr),Y        ; 8ACF
    AND #$0F                    ; 8AD1
    BEQ B124_8AF2               ; 8AD3
    BNE B124_8ADB               ; 8AD5
B124_8AD7:
    LDA (SndStreamPtr),Y        ; 8AD7
    BEQ B124_8AF2               ; 8AD9
B124_8ADB:
    CMP #$04                    ; 8ADB
    BCC B124_8AE4               ; 8ADD
    SEC                         ; 8ADF
    SBC #$03                    ; 8AE0
    ORA #$10                    ; 8AE2
B124_8AE4:
    ORA #$40                    ; 8AE4
    STA SndEchoMode,X           ; 8AE6
    LDA #$00                    ; 8AE9
    STA SndPeriodHistIndex,X    ; 8AEB
B124_8AEE:
    INY                         ; 8AEE
    JMP ParseCommandsFormat0    ; 8AEF
B124_8AF2:
    LDA #$80                    ; 8AF2
    STA SndEchoMode,X           ; 8AF4
    BNE B124_8AEE               ; 8AF7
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
B124_8B15:
    LDA SndLoopStartLo,X        ; 8B15
    STA SndStreamLo,X           ; 8B18
    LDA SndLoopStartHi,X        ; 8B1B
    STA SndStreamHi,X           ; 8B1E
    JMP B124_8B57               ; 8B21
B124_8B24:
    INY                         ; 8B24
    LDA (SndStreamPtr),Y        ; 8B25
    CMP #$FF                    ; 8B27
    BNE B124_8B4D               ; 8B29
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
B124_8B41:
    LDA SndChanFlags,X          ; 8B41
    LSR A                       ; 8B44
    BCS B124_8B4A               ; 8B45
    JMP ParseCommandsFormat0    ; 8B47
B124_8B4A:
    JMP ParseCommandsFormat1    ; 8B4A
B124_8B4D:
    INC SndLoopCount,X          ; 8B4D
    CMP SndLoopCount,X          ; 8B50
    BEQ B124_8B65               ; 8B53
    BCS B124_8B15               ; 8B55
B124_8B57:
    LDY #$00                    ; 8B57
    LDA SndStreamLo,X           ; 8B59
    STA SndStreamPtr            ; 8B5C
    LDA SndStreamHi,X           ; 8B5E
    STA SndStreamPtr+1          ; 8B61
    BNE B124_8B41               ; 8B63
B124_8B65:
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
    BCS B124_8B89               ; 8B84
    JMP ParseCommandsFormat0    ; 8B86
B124_8B89:
    LDA SndChanFlags,X          ; 8B89
    AND #$FB                    ; 8B8C
    STA SndChanFlags,X          ; 8B8E
    JMP ParseCommandsFormat1    ; 8B91
RunChannelFlowCommand:
; commands $FB-$FF of the channel data: loop start/repeat, call/return, end (EndChannelSound)
    CMP #$0E                    ; 8B94
    BEQ B124_8B24               ; 8B96
    BCC B124_8B9D               ; 8B98
    JMP EndChannelSound         ; 8B9A
B124_8B9D:
    CMP #$0D                    ; 8B9D
    BEQ B124_8BDA               ; 8B9F
    CMP #$0C                    ; 8BA1
    BEQ B124_8BCE               ; 8BA3
    CMP #$0B                    ; 8BA5
    BEQ B124_8BB4               ; 8BA7
    LDA (SndStreamPtr),Y        ; 8BA9
    AND #$0F                    ; 8BAB
    STA SndVolumeLimit,X        ; 8BAD
    INY                         ; 8BB0
    JMP ParseCommandsFormat0    ; 8BB1
B124_8BB4:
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
    JMP ParseChannelStream      ; 8BCB
B124_8BCE:
    INY                         ; 8BCE
    LDA SndChanFlags,X          ; 8BCF
    AND #$DF                    ; 8BD2
    STA SndChanFlags,X          ; 8BD4
    JMP ParseChannelStream      ; 8BD7
B124_8BDA:
    LDA SndChanFlags,X          ; 8BDA
    AND #$20                    ; 8BDD
    BEQ B124_8BE4               ; 8BDF
    JMP B124_8C02               ; 8BE1
B124_8BE4:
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
    JMP B124_8B57               ; 8BFF
B124_8C02:
    LDA SndReturnLo,X           ; 8C02
    STA SndStreamPtr            ; 8C05
    LDA SndReturnHi,X           ; 8C07
    STA SndStreamPtr+1          ; 8C0A
    LDA SndChanFlags,X          ; 8C0C
    AND #$DF                    ; 8C0F
    STA SndChanFlags,X          ; 8C11
    LDY #$00                    ; 8C14
    JMP ParseChannelStream      ; 8C16
EndChannelSound:
; clears the channel's sound $0507,X and jumps to its stop handler from a pointer table
    LDA SndChanSound,X          ; 8C19
    STA SndScratch              ; 8C1C
    LDA #$00                    ; 8C1E
    STA SndChanSound,X          ; 8C20
    TXA                         ; 8C23
    ASL A                       ; 8C24
    TAX                         ; 8C25
    LDA B124_8DD5,X             ; 8C26
    STA SndPtr                  ; 8C29
    INX                         ; 8C2B
    LDA B124_8DD5,X             ; 8C2C
    STA SndPtr+1                ; 8C2F
    LDX SndCurChannel           ; 8C31
    JMP (SndPtr)                ; 8C34
B124_8C37:
    LDA #$30                    ; 8C37
    JSR GetChannelRegOffset     ; 8C39
    BCS B124_8C44               ; 8C3C
    STA SQ1_VOL,X               ; 8C3E
    JSR ApuWriteDelay           ; 8C41
B124_8C44:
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
B124_8C58:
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
    BEQ B124_8C81               ; 8C79
    LDY SndCurRegOffset         ; 8C7B
    JSR RestoreChannelVolume    ; 8C7E
B124_8C81:
    LDX SndCurChannel           ; 8C81
    RTS                         ; 8C84
B124_8C85:
; data region $248C85-$248C85 (code): bank 124 $8C85: first byte (LDA opcode) of the noise channel's end routine (LDA #$30 / STA $400C / JSR $8CAB / RTS): entry 3 (word $8C85 at $8DDB) of the per-channel end-routine table $8DD5, which the end-of-sound code reads at $8C26/$8C2C with X = channel * 2 (TXA / ASL A / TAX at $8C23) and enters with JMP ($00F2) at $8C34 when the sound on channel 3 (noise) ends; the read flag in the log is only the discarded read after the RTS at $8C84; the rest is noted at $8C86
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
    BEQ B124_8CCC               ; 8CBE
    CMP #$FE                    ; 8CC0
    BEQ B124_8CD0               ; 8CC2
    JSR PlayRequestedSound      ; 8CC4
    LDA #$FF                    ; 8CC7
    STA SndRequest              ; 8CC9
B124_8CCC:
    JSR UpdateSoundChannels     ; 8CCC
    RTS                         ; 8CCF
B124_8CD0:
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
    LDA B124_909C,Y             ; 8CF3
    JSR StartSound              ; 8CF6
    RTS                         ; 8CF9
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; no song of this game has such a note
; data region $248CFA-$248CFA (code): bank 124 $8CFA: first byte (STA opcode) of the drum-sound routine at $8CFA (STA $05CB / LDA #$3D / JSR $8D0C / LDA $05CB / JSR $8045 / TAY / LDA #$07 / RTS), the target of JMP $8CFA at $8532 in the noise-channel note routine: taken for a drum-table value below $37 (CMP #$37 / BCS at $852E), i.e. table entries 0-4 ($01-$05); the read flag in the log is only the discarded read after the RTS at $8CF9; the rest is noted at $8CFB
    STA SndPeriodHistHi+2       ; 8CFA
    LDA #$3D                    ; 8CFD
    JSR SelectSoundStubY        ; 8CFF
    LDA SndPeriodHistHi+2       ; 8D02
    JSR StartSound              ; 8D05
    TAY                         ; 8D08
    LDA #$07                    ; 8D09
    RTS                         ; 8D0B
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; UpdateSoundChannel reloads A right after the call
    LDY #$31                    ; 8D0C
    CMP #$32                    ; 8D0E
    BEQ B124_8D18               ; 8D10
    CMP #$36                    ; 8D12
    BEQ B124_8D18               ; 8D14
    LDY #$3D                    ; 8D16
B124_8D18:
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
    BEQ B124_8D60               ; 8D2A
    LDA VT_412C                 ; 8D2C
    AND #$80                    ; 8D2F
    STA PowerSwitchState        ; 8D31
    LDA PowerSwitchState        ; 8D34
    AND #$80                    ; 8D37
    BNE B124_8D5A               ; 8D39
    LDA PowerPressTime          ; 8D3B
    CMP PowerShortPress         ; 8D3E
    BCS B124_8D46               ; 8D41
    JMP ReturnToMenu            ; 8D43
B124_8D46:
    LDA #$04                    ; 8D46
    STA VT_411C                 ; 8D48
    LDA #$00                    ; 8D4B
    STA WarmBootSignature       ; 8D4D
    STA WarmBootSignature+1     ; 8D50
    STA WarmBootSignature+2     ; 8D53
    STA WarmBootSignature+3     ; 8D56
    RTS                         ; 8D59
B124_8D5A:
    LDA #$00                    ; 8D5A
    STA PowerPressTime          ; 8D5C
    RTS                         ; 8D5F
B124_8D60:
    LDA PowerSwitchState        ; 8D60
    BEQ B124_8D6F               ; 8D63
    LDA PowerPressTime          ; 8D65
    CMP #$FF                    ; 8D68
    BEQ B124_8D6F               ; 8D6A
    INC PowerPressTime          ; 8D6C
B124_8D6F:
    RTS                         ; 8D6F
CheckIdlePowerOff:
; counts frames with no button held in $0FF2/$0FF3; at the limit $0FF6/$0FF7 writes 4 to $411C
    LDA VT_412C                 ; 8D70
    AND #$80                    ; 8D73
    BNE B124_8DBA               ; 8D75
    LDA PadHeld                 ; 8D77
    BEQ B124_8D84               ; 8D79
    LDA #$00                    ; 8D7B
    STA IdleTimer               ; 8D7D
    STA IdleTimer+1             ; 8D80
    RTS                         ; 8D83
B124_8D84:
    LDA IdleTimer               ; 8D84
    CLC                         ; 8D87
    ADC #$01                    ; 8D88
    STA IdleTimer               ; 8D8A
    LDA IdleTimer+1             ; 8D8D
    ADC #$00                    ; 8D90
    STA IdleTimer+1             ; 8D92
    LDA IdleTimer+1             ; 8D95
    CMP IdleLimit+1             ; 8D98
    BCC B124_8DBA               ; 8D9B
    BNE B124_8DA7               ; 8D9D
    LDA IdleTimer               ; 8D9F
    CMP IdleLimit               ; 8DA2
    BCC B124_8DBA               ; 8DA5
B124_8DA7:
    LDA #$04                    ; 8DA7
    STA VT_411C                 ; 8DA9
    LDA #$00                    ; 8DAC
    STA WarmBootSignature       ; 8DAE
    STA WarmBootSignature+1     ; 8DB1
    STA WarmBootSignature+2     ; 8DB4
    STA WarmBootSignature+3     ; 8DB7
B124_8DBA:
    RTS                         ; 8DBA
B124_8DBB:
; data region $248DBB-$248DBB (table): bank 124 $8DBB: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $8DBB, read by LDA $8DBB,X at $8528 in the noise-channel note routine $850D with X = the high nibble of the stream byte (four LSR at $850F, TAX at $8522; nibble $F returns at $851C and $C at $8521, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $8CFA at $8532 starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $8DBA sets it too; entries 1-11 are noted at $8DBC
    .byte $01
; data region $248DBC-$248DC6 (table): bank 124: byte table read at $8529 with X = command >> 4 (values $F and $C branch away before), entries 0-11 here (13-14 fall in the next table)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B124_8DC7:
    .byte $00,$04,$08,$0C,$00,$0C
B124_8DCD:
    .addr StepVolumeEnvelope    ; 8DCD
; data region $248DCF-$248DD0 (table): sound jump table at $8DCD, 4 words indexed by channel flags $0513,X & $06 (read at $81FE, then JMP ($00F2))
    .addr B124_82F5             ; 8DCF
    .addr B124_8309             ; 8DD1
    .addr B124_835A             ; 8DD3
B124_8DD5:
; data region $248DD5-$248DDC (table): per-channel end-of-sound jump table at $8DD5, 6 words for channels 0-5 (channel*2, read at $8C26)
    .addr B124_8C37             ; 8DD5
    .addr B124_8C37             ; 8DD7
    .addr SilenceTriangle       ; 8DD9
    .addr B124_8C85             ; 8DDB
    .addr B124_8C58             ; 8DDD
    .addr B124_8C37             ; 8DDF
B124_8DE1:
    .addr B124_8934             ; 8DE1
    .addr B124_895E             ; 8DE3
    .addr B124_89C4             ; 8DE5
; data region $248DE7-$248DE8 (table): bank 124: sound driver command-group table at $8DE1: index (command & $30) >> 3 = 0,2,4,6 (code at $84BE), 4 words, JMP ($00F2)
    .addr RunChannelFlowCommand ; 8DE7
B124_8DE9:
; data region $248DE9-$248E30 (table): bank 124: note period words, 36 decreasing values ($8DE9-$8E30); read at $871E (base $8DE9, notes transposed down) and $8783 (base $8E01: note number * 2 + transposition)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B124_8E01:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B124_8E31:
; data region $248E31-$248E44 (sound): sound headers of sounds 1-5 (channel count - 1, then channel and stream pointer), pointed at by entries 1-5 of the sound pointer table $90CC; the drum sounds that noise notes 0-4 select through the table $8DBB
    .byte $00,$05
    .addr B124_907F             ; 8E33
B124_8E35:
    .byte $00,$05
    .addr B124_907F             ; 8E37
B124_8E39:
    .byte $00,$05
    .addr B124_9085             ; 8E3B
B124_8E3D:
    .byte $00,$05
    .addr B124_9092             ; 8E3F
B124_8E41:
    .byte $00,$05
    .addr B124_9092             ; 8E43
B124_8E45:
; data region $248E45-$248EA6 (table): bank 124: envelope pointer table read by StepVolumeEnvelope at $8249 (envelope number * 2), 49 words, ending where the first record ($8EA7) starts
    .addr B124_8EA7             ; 8E45
    .addr B124_8EAD             ; 8E47
    .addr B124_8EB3             ; 8E49
    .addr B124_8EB9             ; 8E4B
    .addr B124_8EBF             ; 8E4D
    .addr B124_8EC6             ; 8E4F
    .addr B124_8ECC             ; 8E51
    .addr B124_8ED2             ; 8E53
    .addr B124_8ED8             ; 8E55
    .addr B124_8EDF             ; 8E57
    .addr B124_8EE3             ; 8E59
    .addr B124_8EE9             ; 8E5B
    .addr B124_8EEF             ; 8E5D
    .addr B124_8EF9             ; 8E5F
    .addr B124_8EFF             ; 8E61
    .addr B124_8F05             ; 8E63
    .addr B124_8F0A             ; 8E65
    .addr B124_8F11             ; 8E67
    .addr B124_8F18             ; 8E69
    .addr B124_8F1E             ; 8E6B
    .addr B124_8F23             ; 8E6D
    .addr B124_8F29             ; 8E6F
    .addr B124_8F30             ; 8E71
    .addr B124_8F36             ; 8E73
    .addr B124_8F3D             ; 8E75
    .addr B124_8F43             ; 8E77
    .addr B124_8F4C             ; 8E79
    .addr B124_8F51             ; 8E7B
    .addr B124_8F58             ; 8E7D
    .addr B124_8F5E             ; 8E7F
    .addr B124_8F65             ; 8E81
    .addr B124_8F6B             ; 8E83
    .addr B124_8F71             ; 8E85
    .addr B124_8F7A             ; 8E87
    .addr B124_8F82             ; 8E89
    .addr B124_8F88             ; 8E8B
    .addr B124_8F8D             ; 8E8D
    .addr B124_8F93             ; 8E8F
    .addr B124_8F9A             ; 8E91
    .addr B124_8FA1             ; 8E93
    .addr B124_8FA7             ; 8E95
    .addr B124_8FAE             ; 8E97
    .addr B124_8FBD             ; 8E99
    .addr B124_8FCC             ; 8E9B
    .addr B124_8FDB             ; 8E9D
    .addr B124_8FEA             ; 8E9F
    .addr B124_8FEF             ; 8EA1
    .addr B124_8FF0             ; 8EA3
    .addr B124_9000             ; 8EA5
B124_8EA7:
; data region $248EA7-$24900E (sound): bank 124: envelope records pointed to by the envelope pointer table at $8E45 (bytes read through ($F2),Y by StepVolumeEnvelope; each record ends with $FF or with $FE and its loop-count byte)
    .byte $14,$25,$34,$30,$11,$FF
B124_8EAD:
    .byte $16,$25,$34,$30,$11,$FF
B124_8EB3:
    .byte $15,$16,$15,$14,$13,$FF
B124_8EB9:
    .byte $14,$25,$34,$43,$52,$FF
B124_8EBF:
    .byte $18,$17,$16,$15,$14,$13,$FF
B124_8EC6:
    .byte $14,$25,$36,$35,$34,$FF
B124_8ECC:
    .byte $17,$28,$37,$30,$12,$FF
B124_8ED2:
    .byte $17,$16,$15,$14,$13,$FF
B124_8ED8:
    .byte $14,$15,$16,$15,$14,$13,$FF
B124_8EDF:
    .byte $16,$25,$34,$FF
B124_8EE3:
    .byte $16,$15,$34,$43,$52,$FF
B124_8EE9:
    .byte $14,$14,$34,$43,$52,$FF
B124_8EEF:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B124_8EF9:
    .byte $16,$15,$34,$43,$52,$FF
B124_8EFF:
    .byte $1A,$24,$23,$12,$11,$FF
B124_8F05:
    .byte $19,$25,$34,$43,$FF
B124_8F0A:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B124_8F11:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B124_8F18:
    .byte $16,$15,$24,$33,$43,$FF
B124_8F1E:
    .byte $17,$15,$14,$43,$FF
B124_8F23:
    .byte $1B,$16,$25,$34,$43,$FF
B124_8F29:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B124_8F30:
    .byte $19,$16,$25,$34,$43,$FF
B124_8F36:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B124_8F3D:
    .byte $16,$16,$15,$14,$13,$FF
B124_8F43:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B124_8F4C:
    .byte $18,$35,$24,$13,$FF
B124_8F51:
    .byte $17,$16,$35,$34,$33,$12,$FF
B124_8F58:
    .byte $15,$16,$15,$14,$13,$FF
B124_8F5E:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B124_8F65:
    .byte $1A,$18,$17,$16,$15,$FF
B124_8F6B:
    .byte $18,$16,$25,$34,$43,$FF
B124_8F71:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B124_8F7A:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B124_8F82:
    .byte $16,$15,$24,$33,$42,$FF
B124_8F88:
    .byte $14,$25,$34,$43,$FF
B124_8F8D:
    .byte $15,$27,$16,$15,$14,$FF
B124_8F93:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B124_8F9A:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B124_8FA1:
    .byte $14,$16,$15,$14,$13,$FF
B124_8FA7:
    .byte $14,$14,$35,$44,$53,$42,$FF
B124_8FAE:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B124_8FBD:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B124_8FCC:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B124_8FDB:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B124_8FEA:
    .byte $FB,$10,$17,$FE,$FF
B124_8FEF:
    .byte $FF
B124_8FF0:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B124_9000:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B124_900F:
; data region $24900F-$2490AA (table): DMC sample table at $900F, 4 bytes ($4010-$4013) per entry, read at $8578 with X = (noise note 0-B + $0584 (3, $0F or $1B)) * 4 or (sound - $35) * 4 for sounds $37-$3B: entries 0-$26; the last entries overlap the request table at $909C
    .byte $0F
B124_9010:
    .byte $00
B124_9011:
    .byte $05
B124_9012:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B124_907F:
    .byte $01,$45,$24,$21,$11,$FF
B124_9085:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B124_9092:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B124_909C:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36
; data region $2490AB-$2490AB (table): entry $0F of the sound request table $909C (48 entries up to $90CB), read by PlayRequestedSound (LDA $909C,Y at $8CF3, Y = SndRequest)
    .byte $37,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E
; data region $2490B5-$2490CD (table): entries $19-$31 of the sound request table $909C, read by PlayRequestedSound (LDA $909C,Y at $8CF3, Y = SndRequest); these requests did not occur in recorded play
    .byte $0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E
    .byte $1F,$20,$21,$22,$23,$24,$25
B124_90CC:
    .byte $00,$00
; data region $2490CE-$2490D7 (table): sound pointer table at $90CC (read at $8062 in StartSound), entries 1-5: the drum sounds selected by noise notes through the table $8DBB
    .addr B124_8E31             ; 90CE
    .addr B124_8E35             ; 90D0
    .addr B124_8E39             ; 90D2
    .addr B124_8E3D             ; 90D4
    .addr B124_8E41             ; 90D6
    .addr B124_973F             ; 90D8
    .addr B124_978E             ; 90DA
    .addr B124_97A5             ; 90DC
    .addr B124_97B3             ; 90DE
    .addr B124_97CB             ; 90E0
    .addr B124_97D5             ; 90E2
    .addr B124_97EB             ; 90E4
    .addr B124_9803             ; 90E6
    .addr B124_980D             ; 90E8
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00
    .addr B124_9124             ; 911C
    .addr B124_9352             ; 911E
    .addr B124_9506             ; 9120
    .addr B124_961C             ; 9122
B124_9124:
    .byte $02,$00
    .addr B124_912E             ; 9126
    .byte $01
    .addr B124_91F0             ; 9129
    .byte $02
    .addr B124_92A8             ; 912C
B124_912E:
    .byte $E9,$30,$EA,$05,$D5,$B1,$17,$72,$E4,$71,$71,$E3,$01,$71,$E4,$71
    .byte $71,$E3,$21,$71,$E4,$71,$71,$71,$71,$E3,$51,$41,$21,$E2,$21,$E4
    .byte $91,$91,$E3,$21,$C1,$E4,$91,$91,$E3,$51,$C1,$E4,$91,$91,$E3,$51
    .byte $51,$41,$21,$01,$C1,$C1,$E5,$71,$C1,$81,$C1,$91,$C1,$A1,$C1,$71
    .byte $C1,$81,$C1,$91,$C1,$A1,$C1,$E4,$21,$C1,$31,$C1,$41,$C1,$51,$C1
    .byte $21,$C1,$31,$C1,$41,$C1,$51,$E3,$51,$C1,$21,$C1,$E4,$B1,$C1,$71
    .byte $C1,$E3,$71,$C1,$51,$C1,$21,$C1,$E4,$B1,$C1,$E3,$B1,$C1,$71,$C1
    .byte $51,$C1,$21,$C1,$03,$C3,$E2,$03,$C3,$C1,$E5,$71,$C1,$81,$C1,$91
    .byte $C1,$A1,$C1,$71,$C1,$81,$C1,$91,$C1,$A1,$C1,$E4,$21,$C1,$31,$C1
    .byte $41,$C1,$51,$C1,$21,$C1,$31,$C1,$41,$C1,$51,$E3,$51,$C1,$21,$C1
    .byte $E4,$B1,$C1,$71,$C1,$E3,$71,$C1,$51,$C1,$21,$C1,$E4,$B1,$C1,$E3
    .byte $B1,$C1,$71,$C1,$51,$C1,$21,$C1,$03,$C3,$E2,$03,$C3
; data region $2491EB-$2491EE (sound): the stream command FE FF $912E (jump back to the start) that ends the stream $912E: read by the stream parser ($8B24-$8B34 reads FF and the new pointer) when the stream gets there; recorded play stopped this song before its end
    .byte $FE,$FF
    .addr B124_912E             ; 91ED
; data region $2491EF-$2491EF (unused): $FD byte (the driver's call/return command) after the FE FF jump that ends the stream $912E: the parser reloads the stream pointer on FE FF, so it never reaches this byte; the next stream $91F0 starts right after it
    .byte $FD
B124_91F0:
    .byte $EA,$05,$D5,$B1,$17,$72,$E4,$01,$71,$41,$71,$21,$71,$21,$71,$21
    .byte $71,$B1,$71,$21,$41,$51,$71,$21,$91,$51,$91,$21,$91,$51,$91,$21
    .byte $51,$91,$51,$41,$21,$01,$41,$01,$21,$01,$71,$01,$51,$01,$71,$01
    .byte $21,$01,$41,$01,$51,$01,$71,$21,$51,$21,$71,$21,$91,$21,$51,$21
    .byte $21,$21,$C1,$41,$C1,$51,$C1,$21,$71,$21,$71,$21,$71,$21,$71,$21
    .byte $51,$21,$51,$21,$51,$21,$51,$21,$21,$21,$21,$21,$21,$21,$21,$01
    .byte $21,$41,$71,$91,$E3,$01,$21,$41,$71,$C1,$71,$C1,$71,$C1,$71,$C1
    .byte $E2,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$E3,$51,$C1,$51,$C1,$51,$C1
    .byte $51,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$51,$21,$E4,$B1,$71,$E3
    .byte $51,$21,$E4,$B1,$71,$E3,$71,$51,$21,$E4,$B1,$E3,$71,$51,$21,$E4
    .byte $B1,$E3,$B1,$71,$51,$21,$B1,$71,$51,$21,$01,$41,$71,$41,$01,$41
    .byte $71,$E2,$01,$FE,$FF
; data region $2492A5-$2492A6 (sound): the jump target word $91F0 of the stream command FE FF that ends the stream $91F0, read by the parser at $8B2C/$8B34 when the stream gets to its end
    .addr B124_91F0             ; 92A5
; data region $2492A7-$2492A7 (unused): $FD byte after the FE FF jump that ends the stream $91F0: never reached by the parser; the stream $92A8 starts right after it
    .byte $FD
B124_92A8:
    .byte $EA,$05,$D5,$02,$E3,$01,$C1,$71,$C1,$21,$C1,$71,$C1,$21,$C1,$21
    .byte $C1,$51,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$21,$21,$C1,$41,$C1,$51
    .byte $C1,$41,$C1,$01,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$01,$C1,$01
    .byte $C1,$01,$C1,$01,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$01,$C1,$41
    .byte $C1,$21,$C1,$C1,$41,$21,$C1,$21
; data region $249310-$24932D (sound): notes in the middle of the stream $92A8 (one channel of a song), read by the stream parser as the song plays; recorded play did not get this far into the song
    .byte $C1,$21,$C1,$21,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$71
    .byte $C1,$71,$C1,$C1,$71,$21,$C1,$21,$C1,$21,$C1,$C1,$21,$71,$C1,$71
    .byte $71,$71,$C1,$C1,$71,$01,$C1,$01,$01,$01,$01,$01,$01,$FE,$FF
; data region $24934F-$249350 (sound): the jump target word $92A8 of the stream command FE FF that ends the stream $92A8, read by the parser at $8B2C/$8B34 when the stream gets to its end
    .addr B124_92A8             ; 934F
; data region $249351-$249351 (unused): $FD byte after the FE FF jump that ends the stream $92A8: never reached by the parser; the sound header $9352 starts right after it
    .byte $FD
B124_9352:
    .byte $02,$00
    .addr B124_935C             ; 9354
    .byte $01
    .addr B124_93E2             ; 9357
    .byte $02
    .addr B124_947C             ; 935A
B124_935C:
    .byte $E9,$30,$EA,$03,$D5,$70,$02,$12,$E3,$41,$41,$91,$C1,$41,$41,$91
    .byte $C1,$41,$31,$21,$01,$E4,$91,$C1,$C3,$B1,$B1,$E3,$71,$C1,$E4,$B1
    .byte $B1,$E3,$71,$C1,$43,$01,$E4,$97,$C1,$E3,$21,$41,$51,$91,$73,$51
    .byte $41,$E4,$B1,$E3,$01,$21,$31,$43,$E4,$43,$E3,$41,$51,$61,$71,$81
    .byte $91,$A1,$B1,$03,$E4,$B1,$97,$C1,$E3,$91,$B1,$E2,$01,$C1,$E3,$B1
    .byte $91,$81,$C1,$B3,$81,$47,$41,$91,$B1,$E2,$01,$C1,$E3,$B1,$91,$81
    .byte $C1,$93,$81,$97,$C1,$51,$21,$91,$C1,$81,$41,$B1,$C1,$E2,$01,$E3
    .byte $B1,$91,$C1,$B1,$91,$81,$C1,$91,$41,$51,$21,$41,$01,$21,$E4,$B1
    .byte $9F,$FE,$FF
    .addr B124_935C             ; 93DF
; data region $2493E1-$2493E1 (unused): $FD byte (the driver's call/return command) after the stream command FE FF $935C that ends the stream $935C: the parser reloads the stream pointer on FE FF, so it never reaches this byte
    .byte $FD
B124_93E2:
    .byte $EA,$03,$D5,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$E4,$41,$C1,$21,$41,$91,$41,$01,$41,$41,$B1,$71,$B1,$41
    .byte $B1,$71,$B1,$41,$91,$E3,$01,$E4,$91,$41,$91,$E3,$01,$E4,$91,$21
    .byte $91,$51,$91,$41,$71,$21,$01,$71,$71,$71,$71,$01,$71,$41,$71,$01
    .byte $01,$21,$01,$01,$01,$01,$41,$41,$71,$B1,$91,$01,$91,$41,$91,$41
    .byte $71,$E3,$01,$E4,$91,$B1,$E3,$01,$41,$C1,$E4,$41,$B1,$81,$B1,$41
    .byte $B1,$81,$B1,$41,$71,$E3,$01,$E4,$41,$81,$51,$41,$21,$91,$41,$91
    .byte $41,$91,$41,$01,$41,$21,$51,$91,$51,$41,$81,$B1,$81,$51,$81,$91
    .byte $B1,$21,$41,$51,$81,$91,$51,$41,$21,$41,$C1,$71,$71,$01,$91,$41
    .byte $91,$01,$91,$41,$91,$FE,$FF
    .addr B124_93E2             ; 9479
; data region $24947B-$24947B (unused): $FD byte after the stream command FE FF $93E2 that ends the stream $93E2: never reached by the parser
    .byte $FD
B124_947C:
    .byte $EA,$03,$D5,$02,$E3,$01,$01,$41,$C1,$01,$01,$41,$C1,$41,$C1,$21
    .byte $C1,$41,$C1,$91,$C1,$41,$41,$71,$C1,$71,$71,$41,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$41,$21,$C1,$51,$C1,$71,$C1,$21,$01,$41,$C1,$C1
    .byte $71,$41,$C1,$41,$41,$41,$C1,$21,$C1,$41,$C1,$51,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$41,$C1,$41,$C1,$41,$C1,$41,$41,$41,$C1,$81
    .byte $C1,$41,$41,$41,$C1,$41,$C1,$41,$C1,$41,$41,$41,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$21,$21,$21,$C1,$41,$41,$41,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$41,$C1,$21,$C1,$41,$C1,$21,$C1,$91,$C1,$C1
    .byte $91,$91,$C1,$91,$91,$FE,$FF
    .addr B124_947C             ; 9503
; data region $249505-$249505 (unused): $FD byte after the stream command FE FF $947C that ends the stream $947C: never reached by the parser
    .byte $FD
B124_9506:
    .byte $02,$00
    .addr B124_9510             ; 9508
    .byte $01
    .addr B124_9566             ; 950B
    .byte $02
    .addr B124_95D2             ; 950E
B124_9510:
    .byte $E9,$30,$EA,$03,$D6,$70,$02,$12,$E3,$40,$72,$90,$E2,$02,$E3,$40
    .byte $72,$90,$E2,$02,$E3,$91,$51,$41,$21,$55,$21,$E4,$B0,$E3,$42,$40
    .byte $72,$E4,$B0,$E3,$42,$40,$72,$41,$21,$01,$E4,$B1,$E3,$07,$00,$92
    .byte $90,$52,$51,$C1,$01,$C1,$E4,$70,$E3,$42,$40,$02,$21,$C1,$E4,$71
    .byte $C1,$E3,$00,$92,$90,$52,$50,$22,$73,$E4,$70,$E3,$42,$40,$02,$23
    .byte $03,$FE,$FF
    .addr B124_9510             ; 9563
; data region $249565-$249565 (unused): $FD byte after the stream command FE FF $9510 that ends the stream $9510: never reached by the parser
    .byte $FD
B124_9566:
    .byte $EA,$03,$D6,$B1,$17,$72,$E4,$00,$70,$40,$70,$00,$90,$50,$90,$00
    .byte $70,$40,$70,$00,$90,$50,$90,$21,$91,$71,$51,$51,$21,$71,$21,$70
    .byte $E3,$40,$E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$E3,$40
    .byte $E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70,$70,$70,$70,$20
    .byte $20,$70,$70,$01,$41,$71,$41,$01,$91,$51,$91,$01,$91,$51,$91,$01
    .byte $71,$41,$71,$71,$41,$01,$71,$01,$91,$51,$91,$21,$51,$21,$71,$01
    .byte $71,$41,$71,$71,$41,$01,$41,$FE,$FF
    .addr B124_9566             ; 95CF
; data region $2495D1-$2495D1 (unused): $FD byte after the stream command FE FF $9566 that ends the stream $9566: never reached by the parser
    .byte $FD
B124_95D2:
    .byte $EA,$03,$D6,$02,$E3,$01,$C1,$91,$C1,$01,$C1,$51,$C1,$91,$51,$41
    .byte $21,$21,$91,$51,$91,$41,$C1,$41,$C1,$71,$C1,$41,$C1,$01,$C1,$41
    .byte $C1,$01,$C1,$01,$01,$01,$C1,$91,$C1,$51,$C1,$91,$C1,$41,$C1,$01
    .byte $C1,$71,$C1,$01,$C1,$01,$91,$51,$91,$51,$C1,$21,$C1,$01,$C1,$71
    .byte $C1,$01,$C1,$01,$01,$FE,$FF
    .addr B124_95D2             ; 9619
; data region $24961B-$24961B (unused): $FD byte after the stream command FE FF $95D2 that ends the stream $95D2: never reached by the parser
    .byte $FD
B124_961C:
    .byte $02,$00
    .addr B124_9626             ; 961E
    .byte $01
    .addr B124_968C             ; 9621
    .byte $02
    .addr B124_96F5             ; 9624
B124_9626:
    .byte $E9,$30,$EA,$02,$D6,$B1,$17,$72,$E3,$70,$50,$40,$20,$01,$01,$E4
    .byte $B1,$B1,$A1,$C1,$E3,$70,$50,$40,$20,$01,$01,$E4,$B1,$B1,$A1,$C1
    .byte $E3,$90,$70,$50,$40,$21,$21,$90,$70,$50,$40,$21,$C1,$70,$50,$40
    .byte $20,$0B,$E4,$90,$B0,$E3,$00,$20,$40,$20,$00,$E4,$B0,$90,$B0,$E3
    .byte $00,$20,$40,$20,$00,$E4,$B0,$E3,$20,$40,$50,$70,$90,$70,$50,$40
    .byte $20,$40,$50,$70,$90,$70,$50,$40,$21,$01,$E4,$B1,$91,$73,$E3,$23
    .byte $0F,$FE,$FF
    .addr B124_9626             ; 9689
; data region $24968B-$24968B (unused): $FD byte after the stream command FE FF $9626 that ends the stream $9626: never reached by the parser
    .byte $FD
B124_968C:
    .byte $EA,$02,$D6,$B1,$17,$72,$E4,$71,$71,$E3,$00,$20,$41,$E4,$71,$71
    .byte $50,$40,$21,$71,$71,$E3,$00,$20,$41,$E4,$71,$71,$E3,$50,$40,$21
    .byte $21,$51,$20,$50,$90,$50,$51,$21,$E4,$71,$E3,$21,$21,$71,$01,$41
    .byte $71,$E2,$01,$E3,$71,$41,$E4,$91,$E3,$41,$91,$41,$E4,$91,$E3,$41
    .byte $91,$41,$E4,$91,$E3,$21,$51,$21,$E4,$91,$E3,$21,$51,$21,$E4,$71
    .byte $E3,$01,$41,$01,$E4,$71,$B1,$E3,$21,$E4,$B1,$E3,$01,$71,$41,$71
    .byte $01,$71,$41,$71,$FE,$FF
    .addr B124_968C             ; 96F2
; data region $2496F4-$2496F4 (unused): $FD byte after the stream command FE FF $968C that ends the stream $968C: never reached by the parser
    .byte $FD
B124_96F5:
    .byte $EA,$02,$D6,$02,$E3,$01,$C1,$C1,$01,$01,$C1,$C1,$21,$01,$C1,$01
    .byte $C1,$01,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$C1,$C1,$21,$21,$C1,$01
    .byte $C1,$41,$C1,$01,$C1,$41,$C1,$C1,$41,$41,$C1,$C1,$91,$21,$C1,$C1
    .byte $21,$21,$C1,$51,$C1,$01,$C1,$41,$C1,$21,$C1,$C1,$71,$01,$C1,$71
    .byte $C1,$01,$C1,$71,$71,$FE,$FF
    .addr B124_96F5             ; 973C
; data region $24973E-$24973E (unused): $FD byte after the stream command FE FF $96F5 that ends the stream $96F5: never reached by the parser
    .byte $FD
B124_973F:
    .byte $01,$04
    .addr B124_9746             ; 9741
    .byte $05
    .addr B124_9779             ; 9744
B124_9746:
    .byte $02,$B0,$82,$F2,$70,$03,$B0,$82,$00,$03,$B0,$82,$23,$B0,$F1,$AB
    .byte $F1,$53,$F1,$AB,$F1,$53,$E1,$AB,$D1,$53,$C1,$AB,$B1,$53,$A1,$AB
    .byte $91,$53,$81,$AB,$71,$53,$61,$AB,$51,$53,$41,$AB,$31,$53,$21,$AB
    .byte $11,$53,$FF
B124_9779:
    .byte $01,$EC,$03,$CF,$00,$B9,$AF,$02,$99,$BF,$79,$6F,$59,$4F,$39,$2F
    .byte $29,$1F,$19,$1F,$FF
B124_978E:
    .byte $00,$04
    .addr B124_9792             ; 9790
B124_9792:
    .byte $08,$B0,$83,$00,$00,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$FF
B124_97A5:
    .byte $00,$04
    .addr B124_97A9             ; 97A7
B124_97A9:
    .byte $08,$50,$8B,$00,$00,$51,$05,$60,$52,$FF
B124_97B3:
    .byte $00,$04
    .addr B124_97B7             ; 97B5
B124_97B7:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B124_97CB:
    .byte $00,$04
    .addr B124_97CF             ; 97CD
B124_97CF:
    .byte $0F,$A0,$C0,$F0,$EF,$FF
B124_97D5:
    .byte $00,$04
    .addr B124_97D9             ; 97D7
B124_97D9:
    .byte $02,$A2,$98,$11,$20,$03,$07,$72,$05,$3F,$FF,$52,$27,$A0,$80,$72
    .byte $5D,$FF
B124_97EB:
    .byte $00,$04
    .addr B124_97EF             ; 97ED
B124_97EF:
    .byte $08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B124_9803:
    .byte $00,$04
    .addr B124_9807             ; 9805
B124_9807:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B124_980D:
    .byte $00,$04
    .addr B124_9811             ; 980F
B124_9811:
    .incbin "baserom.bin", $249811, $07EF   ; 0% read by CPU
