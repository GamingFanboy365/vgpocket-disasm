; Boot menu -- bank $03C, file $078000-$079FFF, CPU $8000-$9FFF
; code 3499 bytes, CPU data 503, graphics 0, untouched 5864
.segment "BANK_03C"

; data region $078000-$078000 (unused): bank 03C $8000: bank number byte ($0C, the bank's index within banks 030-03F); no instruction or recording reads it
    .byte $0C
StopAllSounds:
; clears the six channels' sound numbers, then SilenceAPU
    LDA #$00                    ; 8001
    STX SndPtr                  ; 8003
    TAX                         ; 8005
B03C_8006:
    STA SndChanSound,X          ; 8006
    INX                         ; 8009
    CPX #$06                    ; 800A
    BCC B03C_8006               ; 800C
    STA SndFrameDivider         ; 800E
    LDX SndPtr                  ; 8011
SilenceAPU:
; SND_CHN, triangle off, volume $30 on both squares and the noise, sweep $7F
    LDA #$0B                    ; 8013
    STA SND_CHN                 ; 8015
    LDA #$00                    ; 8018
    STA TRI_LINEAR              ; 801A
    LDA #$0F                    ; 801D
    STA SND_CHN                 ; 801F
    LDA #$30                    ; 8022
    STA SQ1_VOL                 ; 8024
    JSR SoundRegisterDelay      ; 8027
    STA SQ2_VOL                 ; 802A
    JSR SoundRegisterDelay      ; 802D
    STA NOISE_VOL               ; 8030
    JSR SoundRegisterDelay      ; 8033
    LDA #$7F                    ; 8036
    JSR SoundRegisterDelay      ; 8038
    STA SQ1_SWEEP               ; 803B
    JSR SoundRegisterDelay      ; 803E
    STA SQ2_SWEEP               ; 8041
    RTS                         ; 8044
StartSound:
; sound number A ($28 and up first StopAllSounds): for each channel in its header whose current sound number is not higher, sets the stream pointer and resets the channel state
    STA SndCurSound             ; 8045
    CMP #$37                    ; 8048
    BCC B03C_804F               ; 804A
    JMP PlayDmcSample           ; 804C
B03C_804F:
    CMP #$28                    ; 804F
    BCC B03C_8056               ; 8051
    JSR StopAllSounds           ; 8053
B03C_8056:
    JMP StartSoundTracks        ; 8056
StartSoundTracks:
; sound driver: the sound's track list from a pointer table; each track whose sound outranks the channel's current one gets the channel (same code as StartSoundTracks in other games)
    STX SndScratch              ; 8059
    STY SndScratch+1            ; 805B
    LDA SndCurSound             ; 805D
    ASL A                       ; 8060
    TAY                         ; 8061
    LDA B03C_90ED,Y             ; 8062
    STA SndHeaderPtr            ; 8065
    INY                         ; 8067
    LDA B03C_90ED,Y             ; 8068
    STA SndHeaderPtr+1          ; 806B
    LDY #$00                    ; 806D
    LDA (SndHeaderPtr),Y        ; 806F
    STA SndTrackCount           ; 8071
B03C_8073:
    INY                         ; 8073
    LDA (SndHeaderPtr),Y        ; 8074
    TAX                         ; 8076
    LDA SndCurSound             ; 8077
    CMP SndChanSound,X          ; 807A
    BCS B03C_8084               ; 807D
    INY                         ; 807F
    INY                         ; 8080
    JMP B03C_80EA               ; 8081
B03C_8084:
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
    BEQ B03C_80CE               ; 80A0
    LDA #$F8                    ; 80A2
    STA SndPeriodHiLast,X       ; 80A4
    CPX #$05                    ; 80A7
    BEQ B03C_80CE               ; 80A9
    LDA #$00                    ; 80AB
    STA SndChanMode,X           ; 80AD
    STA SndVolumeLimit,X        ; 80B0
    STA SndPeriodOffset,X       ; 80B3
    CPX #$04                    ; 80B6
    BEQ B03C_80CE               ; 80B8
    STA SndTranspose,X          ; 80BA
    CPX #$02                    ; 80BD
    BEQ B03C_80CE               ; 80BF
    STA SndAltDuty,X            ; 80C1
    LDA #$01                    ; 80C4
    STA SndPitchEnvDelay,X      ; 80C6
    LDA #$80                    ; 80C9
    STA SndEchoMode,X           ; 80CB
B03C_80CE:
    STY SndPtr                  ; 80CE
    LDY #$00                    ; 80D0
    LDA (SndTrackPtr),Y         ; 80D2
    INY                         ; 80D4
    CMP #$10                    ; 80D5
    BCC B03C_80DE               ; 80D7
    CPX #$04                    ; 80D9
    BEQ B03C_80DE               ; 80DB
    DEY                         ; 80DD
B03C_80DE:
    TYA                         ; 80DE
    STA SndChanFlags,X          ; 80DF
    LDY SndPtr                  ; 80E2
    LDA SndCurSound             ; 80E4
    STA SndChanSound,X          ; 80E7
B03C_80EA:
    DEC SndTrackCount           ; 80EA
    BMI B03C_80F1               ; 80EC
    JMP B03C_8073               ; 80EE
B03C_80F1:
    LDX SndScratch              ; 80F1
    LDY SndScratch+1            ; 80F3
    RTS                         ; 80F5
ApplySoundMute:
; sound driver, called when the mute request differs from the mute flag (CMP at $815B): A nonzero -> JMP $8013 (silence the APU); zero -> RestoreChannelVolume-style rewrite of channel 0 (JSR $811C, X = Y = 0) if channel 0 has a sound and channel 4 none; stores A in the channel register-offset byte, not in the mute flag
; data region $0780F6-$07810C (unused): code: bank 03C $80F6-$810C, the sound driver routine ApplySoundMute $80F6 up to the opcode of LDY #$00 (its end is the region at $07810D): STA $055D / CMP #$00 / BEQ $8100 / JMP $8013 / LDA $050B / BNE $8111 / LDA $0507 / BEQ $8111 / LDX #$00 / LDY #$00, the same bytes as Fungi's $80F6, where it runs; its only caller is the JSR $80F6 at $8160 in the uncalled driver entry $8142 (see $07810D), and the word $80F6 occurs nowhere else in the menu's banks; the indexed reads LDA $8001,Y / $8002,Y / $8101,Y / $8102,Y of the object drawer ($F458-$F469, $F6F9-$F70A) are made after MapRom8000 has put the object's sprite bank at $8000, not this bank, whose $8001 is driver code; the CPU-read flags on $80F6 and $810C are discarded reads (after the RTS at $80F5; the taken BNE at $81F0 to $820C reads $810C)
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$13,$80,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0
; data region $07810D-$078111 (unused): code: the end of ApplySoundMute ($80F6), whose only caller is the JSR $80F6 at $8160 in the entry at $8142, which nothing calls (word hits for $8142 only in graphics banks 000-00F)
    .byte $00,$20,$1C,$81,$60
B03C_8112:
; data region $078112-$07811C (code): code reachable from executed code but not decoded: BNE at $8124, reached by BEQ fall-through at $8C79
    LDA #$30                    ; 8112
    STA SQ1_VOL,X               ; 8114
    JSR SoundRegisterDelay      ; 8117
    BNE B03C_812E               ; 811A
RestoreChannelVolume:
; sound driver: writes volume $30 unless the channel is resting or muted, else restores its volume and period registers (same code as RestoreChannelVolume in Smart Monkey bank 0EC)
    LDA SndChanFlags,X          ; 811C
    AND #$41                    ; 811F
    ORA SndMuteFlag             ; 8121
    BNE B03C_8112               ; 8124
    LDA SndChanVolume,X         ; 8126
    JSR ApplyChannelVolume      ; 8129
    LDX #$00                    ; 812C
B03C_812E:
    LDA SndPeriodLoLast,X       ; 812E
    STA SQ1_LO,Y                ; 8131
    JSR SoundRegisterDelay      ; 8134
    LDA SndPeriodHiLast,X       ; 8137
    ORA #$08                    ; 813A
    STA SQ1_HI,Y                ; 813C
    JMP SoundRegisterDelay      ; 813F
; library code that never runs (static decode, see tools/libcode.py)
    LDA SndFrameDivider         ; 8142
    BEQ B03C_8158               ; 8145
    INC SndFrameDivCount        ; 8147
    LDA SndFrameDivCount        ; 814A
    CMP SndFrameDivider         ; 814D
    BNE B03C_8158               ; 8150
    LDA #$00                    ; 8152
    STA SndFrameDivCount        ; 8154
    RTS                         ; 8157
B03C_8158:
    LDA SndMuteRequest          ; 8158
    CMP SndMuteFlag             ; 815B
    BEQ UpdateSoundChannels     ; 815E
    JSR ApplySoundMute          ; 8160
UpdateSoundChannels:
; UpdateSoundChannel for each of the six channels that has a sound number
    LDX #$00                    ; 8163
    LDY #$00                    ; 8165
B03C_8167:
    STX SndCurChannel           ; 8167
    STY SndCurRegOffset         ; 816A
    LDA SndChanSound,X          ; 816D
    BEQ B03C_8175               ; 8170
    JSR UpdateSoundChannel      ; 8172
B03C_8175:
    INX                         ; 8175
    CPX #$06                    ; 8176
    BEQ B03C_8181               ; 8178
    LDA B03C_8DE8,X             ; 817A
    TAY                         ; 817D
    JMP B03C_8167               ; 817E
B03C_8181:
    RTS                         ; 8181
UpdateSoundChannel:
; counts down the channel's note time; at zero runs its stream (RunSoundStream), otherwise steps the envelope
    JSR SelectSoundStubY        ; 8182
    LDA SndMuteFlag             ; 8185
    BEQ B03C_8191               ; 8188
    LDA SndChanSound,X          ; 818A
    CMP #$27                    ; 818D
    BNE B03C_8181               ; 818F
B03C_8191:
    DEC SndNoteTimer,X          ; 8191
    BNE B03C_81A8               ; 8194
    LDY #$00                    ; 8196
    LDA SndStreamLo,X           ; 8198
    STA SndStreamPtr            ; 819B
    LDA SndStreamHi,X           ; 819D
    STA SndStreamPtr+1          ; 81A0
    LDA SndChanFlags,X          ; 81A2
    JMP RunSoundStream          ; 81A5
B03C_81A8:
    CPX #$02                    ; 81A8
    BEQ B03C_821D               ; 81AA
    BCS B03C_8181               ; 81AC
    LDA SndChanFlags,X          ; 81AE
    AND #$41                    ; 81B1
    BNE B03C_8181               ; 81B3
    LDA SndEchoMode,X           ; 81B5
    BMI B03C_81DE               ; 81B8
    LDA SndChanTempo,X          ; 81BA
    STA SndPtr                  ; 81BD
    LDA SndEchoMode,X           ; 81BF
    AND #$10                    ; 81C2
    BEQ B03C_81CB               ; 81C4
    LDA SndPtr                  ; 81C6
    ASL A                       ; 81C8
    STA SndPtr                  ; 81C9
B03C_81CB:
    LDA SndNoteTimer,X          ; 81CB
B03C_81CE:
    SEC                         ; 81CE
    SBC SndPtr                  ; 81CF
    BEQ B03C_820D               ; 81D1
    BCS B03C_81CE               ; 81D3
B03C_81D5:
    LDA SndChanFlags,X          ; 81D5
    AND #$06                    ; 81D8
    CMP #$06                    ; 81DA
    BEQ B03C_81ED               ; 81DC
B03C_81DE:
    LDA SndChanMode,X           ; 81DE
    AND #$10                    ; 81E1
    BEQ B03C_81ED               ; 81E3
    DEC SndPitchEnvDelay,X      ; 81E5
    BNE B03C_81ED               ; 81E8
    INC SndPitchEnvDelay,X      ; 81EA
B03C_81ED:
    DEC SndVolEnvDelay,X        ; 81ED
    BNE B03C_820C               ; 81F0
    INC SndVolEnvDelay,X        ; 81F2
    JSR CheckNoteRelease        ; 81F5
    LDA SndChanFlags,X          ; 81F8
    AND #$06                    ; 81FB
    TAY                         ; 81FD
    LDA B03C_8DEE,Y             ; 81FE
    STA SndPtr                  ; 8201
    INY                         ; 8203
    LDA B03C_8DEE,Y             ; 8204
    STA SndPtr+1                ; 8207
    JMP (SndPtr)                ; 8209
B03C_820C:
    RTS                         ; 820C
B03C_820D:
    LDA SndNotePeriodLo,X       ; 820D
    STA SndPeriod               ; 8210
    LDA SndNotePeriodHi,X       ; 8212
    STA SndPeriod+1             ; 8215
    JSR StorePeriodHistory      ; 8217
    JMP B03C_81D5               ; 821A
B03C_821D:
    INC SndTriangleTick         ; 821D
    LDA SndTriangleTick         ; 8220
    AND #$40                    ; 8223
    BNE B03C_8248               ; 8225
    LDA SndTriangleTick         ; 8227
    AND #$0F                    ; 822A
    BNE B03C_8248               ; 822C
    LDA SndNoteLevel,X          ; 822E
    BEQ B03C_8248               ; 8231
    CMP #$80                    ; 8233
    BCS B03C_8248               ; 8235
    LDA SndTriLinear            ; 8237
    SEC                         ; 823A
    SBC #$40                    ; 823B
    BCC B03C_8248               ; 823D
    STA SndTriLinear            ; 823F
; data region $078242-$078242 (code): code reachable from executed code but not decoded: BCC fall-through at $823D
    STA TRI_LINEAR              ; 8242
    JSR SoundRegisterDelay      ; 8245
B03C_8248:
    RTS                         ; 8248
StepVolumeEnvelope:
; reads the channel's envelope from a table (commands $FB-$FF loop it) and sets the volume
    LDA SndVolEnvelope,X        ; 8249
    ASL A                       ; 824C
    TAY                         ; 824D
    LDA B03C_8E66,Y             ; 824E
    STA SndPtr                  ; 8251
    INY                         ; 8253
    LDA B03C_8E66,Y             ; 8254
    STA SndPtr+1                ; 8257
B03C_8259:
    LDA SndVolEnvStep,X         ; 8259
    TAY                         ; 825C
    LDA (SndPtr),Y              ; 825D
    CMP #$FB                    ; 825F
    BCS B03C_82BE               ; 8261
    CMP #$10                    ; 8263
    BCC B03C_826E               ; 8265
    LSR A                       ; 8267
    LSR A                       ; 8268
    LSR A                       ; 8269
    LSR A                       ; 826A
    STA SndVolEnvDelay,X        ; 826B
B03C_826E:
    INC SndVolEnvStep,X         ; 826E
    LDA (SndPtr),Y              ; 8271
    AND #$0F                    ; 8273
    BEQ SetChannelVolume        ; 8275
    SEC                         ; 8277
    SBC SndVolumeDrop,X         ; 8278
    BCC B03C_8281               ; 827B
    BEQ B03C_8281               ; 827D
    BNE SetChannelVolume        ; 827F
B03C_8281:
    LDA #$01                    ; 8281
SetChannelVolume:
; stores A as the channel volume, then ApplyChannelVolume
    STA SndChanVolume,X         ; 8283
ApplyChannelVolume:
; volume minus the channel's attenuation, ORed with its duty bits, written to its volume register
    ORA SndChanVolume,X         ; 8286
    BEQ B03C_8293               ; 8289
    SEC                         ; 828B
    SBC SndVolumeLimit,X        ; 828C
    BCC B03C_82B0               ; 828F
    BEQ B03C_82B0               ; 8291
B03C_8293:
    STA SndPtr                  ; 8293
    LDA SndChanMode,X           ; 8295
    AND #$20                    ; 8298
    BNE B03C_82B4               ; 829A
    LDA SndPtr                  ; 829C
    ORA SndChanDuty,X           ; 829E
B03C_82A1:
    JSR GetChannelRegister      ; 82A1
    BCS B03C_82AC               ; 82A4
    STA SQ1_VOL,X               ; 82A6
    JSR SoundRegisterDelay      ; 82A9
B03C_82AC:
    LDX SndCurChannel           ; 82AC
    RTS                         ; 82AF
B03C_82B0:
    LDA #$01                    ; 82B0
    BNE B03C_8293               ; 82B2
B03C_82B4:
    LDA SndAltDuty,X            ; 82B4
    AND #$F0                    ; 82B7
    ORA SndPtr                  ; 82B9
    JMP B03C_82A1               ; 82BB
B03C_82BE:
    CMP #$FE                    ; 82BE
    BEQ B03C_82D0               ; 82C0
    BCS B03C_8343               ; 82C2
    INC SndVolEnvStep,X         ; 82C4
    LDA SndVolEnvStep,X         ; 82C7
    STA SndVolEnvLoopStep,X     ; 82CA
    JMP B03C_8259               ; 82CD
B03C_82D0:
    INY                         ; 82D0
    INC SndVolEnvLoopCount,X    ; 82D1
    LDA (SndPtr),Y              ; 82D4
    CMP SndVolEnvLoopCount,X    ; 82D6
    BNE B03C_82EC               ; 82D9
    LDA #$00                    ; 82DB
    STA SndVolEnvLoopCount,X    ; 82DD
    STA SndVolEnvLoopStep,X     ; 82E0
    INC SndVolEnvStep,X         ; 82E3
    INC SndVolEnvStep,X         ; 82E6
    JMP B03C_8259               ; 82E9
B03C_82EC:
    LDA SndVolEnvLoopStep,X     ; 82EC
    STA SndVolEnvStep,X         ; 82EF
    JMP B03C_8259               ; 82F2
B03C_82F5:
; data region $0782F5-$078308 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $81FB
    DEC SndVolEnvStep,X         ; 82F5
    BMI B03C_8343               ; 82F8
    DEC SndChanVolume,X         ; 82FA
    BMI B03C_8305               ; 82FD
    LDA SndChanVolume,X         ; 82FF
    JMP SetChannelVolume        ; 8302
B03C_8305:
    INC SndChanVolume,X         ; 8305
    RTS                         ; 8308
B03C_8309:
    LDA SndChanFlags,X          ; 8309
    AND #$02                    ; 830C
    BNE B03C_835A               ; 830E
CheckNoteRelease:
; when the note time left drops below the release time, sets the release bits of the channel flags
    LDA SndChanFlags,X          ; 8310
    AND #$06                    ; 8313
    CMP #$06                    ; 8315
    BEQ B03C_834D               ; 8317
    LDA SndNoteTimer,X          ; 8319
    CMP SndReleaseTime,X        ; 831C
    BCS B03C_834D               ; 831F
    LDA SndChanFlags,X          ; 8321
    ORA #$06                    ; 8324
    STA SndChanFlags,X          ; 8326
    LDA SndAltDuty,X            ; 8329
    AND #$0C                    ; 832C
    BNE B03C_834E               ; 832E
    JMP SetAltDutyFlagFromBit1  ; 8330
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel flags when bit 1 of the channel's envelope byte is set (same code as SetAltDutyFlagFromBit1 in other games)
    LDA SndAltDuty,X            ; 8333
    AND #$02                    ; 8336
    BEQ B03C_8342               ; 8338
    LDA SndChanMode,X           ; 833A
    ORA #$20                    ; 833D
    STA SndChanMode,X           ; 833F
B03C_8342:
    RTS                         ; 8342
B03C_8343:
    LDA SndChanFlags,X          ; 8343
    ORA #$04                    ; 8346
    AND #$FD                    ; 8348
    STA SndChanFlags,X          ; 834A
B03C_834D:
    RTS                         ; 834D
B03C_834E:
    LSR A                       ; 834E
    LSR A                       ; 834F
    STA SndPtr                  ; 8350
    JSR SetAltDutyFlagFromBit1  ; 8352
    LDA SndPtr                  ; 8355
    JMP SetChannelVolume        ; 8357
B03C_835A:
    LDA SndEchoMode,X           ; 835A
    BMI B03C_8389               ; 835D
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
    BNE B03C_837B               ; 8377
    ORA #$04                    ; 8379
B03C_837B:
    TAY                         ; 837B
    LDA SndPeriodHistLo,Y       ; 837C
    STA SndPeriod               ; 837F
    LDA SndPeriodHistHi,Y       ; 8381
    STA SndPeriod+1             ; 8384
    JSR WritePeriodRegisters    ; 8386
B03C_8389:
    LDA SndAltDuty,X            ; 8389
    AND #$0C                    ; 838C
    BNE B03C_834D               ; 838E
    LDA SndVolEnvelope,X        ; 8390
    BMI B03C_83BA               ; 8393
    LDA SndVolEnvStep,X         ; 8395
    BMI B03C_83BA               ; 8398
    DEC SndFadeTimer,X          ; 839A
    BEQ B03C_83A2               ; 839D
    JMP StepVolumeEnvelope      ; 839F
B03C_83A2:
    INC SndVolumeDrop,X         ; 83A2
    LDA SndVolumeDrop,X         ; 83A5
    CMP #$10                    ; 83A8
    BCC B03C_83B1               ; 83AA
    LDA #$0F                    ; 83AC
    STA SndVolumeDrop,X         ; 83AE
B03C_83B1:
    LDA SndFadeRate,X           ; 83B1
    STA SndFadeTimer,X          ; 83B4
    JMP StepVolumeEnvelope      ; 83B7
B03C_83BA:
    DEC SndFadeTimer,X          ; 83BA
    BNE B03C_834D               ; 83BD
    LDA SndFadeRate,X           ; 83BF
    STA SndFadeTimer,X          ; 83C2
    DEC SndChanVolume,X         ; 83C5
    BMI B03C_83D3               ; 83C8
    LDA #$01                    ; 83CA
    CMP SndChanVolume,X         ; 83CC
    BEQ B03C_83D3               ; 83CF
    BCS B03C_83D9               ; 83D1
B03C_83D3:
    LDA SndChanVolume,X         ; 83D3
    JMP ApplyChannelVolume      ; 83D6
B03C_83D9:
    INC SndChanVolume,X         ; 83D9
    RTS                         ; 83DC
UpdatePitchEnvelope:
; sound driver: next step of the channel's pitch envelope, scaled (ScalePitchStep), added to or subtracted from the period (same code as UpdatePitchEnvelope in other games)
    LDA SndPitchEnvelope,X      ; 83DD
    ASL A                       ; 83E0
    TAY                         ; 83E1
    LDA B03C_8E66,Y             ; 83E2
    STA SndPtr                  ; 83E5
    INY                         ; 83E7
    LDA B03C_8E66,Y             ; 83E8
    STA SndPtr+1                ; 83EB
    LDA SndPitchEnvStep,X       ; 83ED
    TAY                         ; 83F0
    LDA (SndPtr),Y              ; 83F1
    CMP #$FB                    ; 83F3
    BCS B03C_8469               ; 83F5
    CMP #$10                    ; 83F7
    BCC B03C_8402               ; 83F9
    LSR A                       ; 83FB
    LSR A                       ; 83FC
    LSR A                       ; 83FD
    LSR A                       ; 83FE
    STA SndPitchEnvDelay,X      ; 83FF
B03C_8402:
    INC SndPitchEnvStep,X       ; 8402
    LDA (SndPtr),Y              ; 8405
    AND #$0F                    ; 8407
    STA SndPtr                  ; 8409
    CMP #$08                    ; 840B
    BCS B03C_8416               ; 840D
    JSR ScalePitchStep          ; 840F
    JSR AddPitchStep            ; 8412
    RTS                         ; 8415
B03C_8416:
    LDA #$10                    ; 8416
    SEC                         ; 8418
    SBC SndPtr                  ; 8419
    STA SndPtr                  ; 841B
    JSR ScalePitchStep          ; 841D
    JSR SubtractPitchStep       ; 8420
    RTS                         ; 8423
ScalePitchStep:
; sound driver: the step value times the channel's pitch-step scale, by repeated addition (same code as ScalePitchStep in other games)
    LDA SndPitchEnvScale,X      ; 8424
    TAX                         ; 8427
    LDA SndPtr                  ; 8428
B03C_842A:
    DEX                         ; 842A
    BEQ B03C_8433               ; 842B
    CLC                         ; 842D
    ADC SndPtr                  ; 842E
    JMP B03C_842A               ; 8430
B03C_8433:
    LDX SndCurChannel           ; 8433
    STA SndPtr                  ; 8436
    RTS                         ; 8438
AddPitchStep:
; sound driver: period work bytes = the channel's base period + A (same code as AddPitchStep in other games)
    CLC                         ; 8439
    ADC SndNotePeriodLo,X       ; 843A
    STA SndPeriod               ; 843D
    BCC B03C_8449               ; 843F
    LDA SndNotePeriodHi,X       ; 8441
    STA SndPeriod+1             ; 8444
    INC SndPeriod+1             ; 8446
    RTS                         ; 8448
B03C_8449:
    LDA SndNotePeriodHi,X       ; 8449
    STA SndPeriod+1             ; 844C
    RTS                         ; 844E
SubtractPitchStep:
; sound driver: period work bytes = the channel's base period minus the step value (same code as SubtractPitchStep in other games)
    LDA SndNotePeriodLo,X       ; 844F
    SEC                         ; 8452
    SBC SndPtr                  ; 8453
    BCS B03C_8461               ; 8455
    STA SndPeriod               ; 8457
    LDA SndNotePeriodHi,X       ; 8459
    STA SndPeriod+1             ; 845C
    DEC SndPeriod+1             ; 845E
    RTS                         ; 8460
B03C_8461:
    STA SndPeriod               ; 8461
    LDA SndNotePeriodHi,X       ; 8463
    STA SndPeriod+1             ; 8466
    RTS                         ; 8468
B03C_8469:
    CMP #$FE                    ; 8469
    BEQ B03C_847B               ; 846B
    BCS B03C_84A0               ; 846D
    INC SndPitchEnvStep,X       ; 846F
    LDA SndPitchEnvStep,X       ; 8472
    STA SndPitchEnvLoopStep,X   ; 8475
    JMP UpdatePitchEnvelope     ; 8478
B03C_847B:
    INY                         ; 847B
    INC SndPitchEnvLoopCount,X  ; 847C
    LDA (SndPtr),Y              ; 847F
    CMP SndPitchEnvLoopCount,X  ; 8481
    BNE B03C_8497               ; 8484
    LDA #$00                    ; 8486
    STA SndPitchEnvLoopCount,X  ; 8488
    STA SndPitchEnvLoopStep,X   ; 848B
    INC SndPitchEnvStep,X       ; 848E
    INC SndPitchEnvStep,X       ; 8491
    JMP UpdatePitchEnvelope     ; 8494
B03C_8497:
    LDA SndPitchEnvLoopStep,X   ; 8497
    STA SndPitchEnvStep,X       ; 849A
    JMP UpdatePitchEnvelope     ; 849D
B03C_84A0:
    LDA #$FF                    ; 84A0
    STA SndPitchEnvDelay,X      ; 84A2
    RTS                         ; 84A5
RunSoundStream:
; bit 0 of the channel flags picks one of two command parsers for the stream
    LSR A                       ; 84A6
    BCC ParseCommandsFormat0    ; 84A7
    JMP ParseCommandsFormat1    ; 84A9
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a table, other bytes are notes (same code as ParseCommandsFormat0 in other games)
    LDA SndCurChannel           ; 84AC
    CMP #$03                    ; 84AF
    BEQ B03C_84D9               ; 84B1
    LDA (SndStreamPtr),Y        ; 84B3
    AND #$F0                    ; 84B5
    CMP #$C0                    ; 84B7
    BCS B03C_84BE               ; 84B9
    JMP StartNote               ; 84BB
B03C_84BE:
    AND #$30                    ; 84BE
    LSR A                       ; 84C0
    LSR A                       ; 84C1
    LSR A                       ; 84C2
    TAX                         ; 84C3
    LDA B03C_8E02,X             ; 84C4
    STA SndPtr                  ; 84C7
    INX                         ; 84C9
    LDA B03C_8E02,X             ; 84CA
    STA SndPtr+1                ; 84CD
    LDX SndCurChannel           ; 84CF
    LDA (SndStreamPtr),Y        ; 84D2
    AND #$0F                    ; 84D4
    JMP (SndPtr)                ; 84D6
B03C_84D9:
    LDA (SndStreamPtr),Y        ; 84D9
    AND #$F0                    ; 84DB
    CMP #$F0                    ; 84DD
    BNE B03C_84EF               ; 84DF
    LDA (SndStreamPtr),Y        ; 84E1
    AND #$0F                    ; 84E3
    CMP #$0B                    ; 84E5
    BCS B03C_84EC               ; 84E7
    JMP SetNoteDuration         ; 84E9
B03C_84EC:
    JMP RunStreamControl        ; 84EC
B03C_84EF:
    CMP #$E0                    ; 84EF
    BEQ B03C_8535               ; 84F1
    CMP #$D0                    ; 84F3
    BEQ B03C_84FA               ; 84F5
    JMP SetNoteDuration         ; 84F7
B03C_84FA:
    LDA (SndStreamPtr),Y        ; 84FA
    AND #$0F                    ; 84FC
    STA SndChanTempo,X          ; 84FE
    LDA SndChanFlags,X          ; 8501
    AND #$7F                    ; 8504
    STA SndChanFlags,X          ; 8506
    INY                         ; 8509
    JMP B03C_84D9               ; 850A
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly
    LDA (SndStreamPtr),Y        ; 850D
    LSR A                       ; 850F
    LSR A                       ; 8510
    LSR A                       ; 8511
    LSR A                       ; 8512
    CMP #$0F                    ; 8513
    BNE B03C_851D               ; 8515
    LDA #$0F                    ; 8517
    STA SND_CHN                 ; 8519
    RTS                         ; 851C
B03C_851D:
    CMP #$0C                    ; 851D
    BNE B03C_8522               ; 851F
    RTS                         ; 8521
B03C_8522:
    TAX                         ; 8522
    LDA SndChanFlags+3          ; 8523
    BMI B03C_8560               ; 8526
    LDA B03C_8DDC,X             ; 8528
    LDX SndCurChannel           ; 852B
; data region $07852E-$07852E (code): code reachable from executed code but not decoded: LDX fall-through at $852B, reached by BEQ at $88E4
    CMP #$37                    ; 852E
; data region $078530-$078534 (code): code reachable from executed code but not decoded: CMP fall-through at $852E, reached by BEQ at $88E4
    BCS PlayDmcSample           ; 8530
    JMP PlayDrumSound           ; 8532
B03C_8535:
    LDA SndChanFlags,X          ; 8535
    ORA #$80                    ; 8538
    STA SndChanFlags,X          ; 853A
    LDA (SndStreamPtr),Y        ; 853D
    AND #$0F                    ; 853F
    CMP #$04                    ; 8541
    BNE B03C_854E               ; 8543
    LDA #$03                    ; 8545
    STA SndDrumKitOffset        ; 8547
B03C_854A:
    INY                         ; 854A
    JMP B03C_84D9               ; 854B
B03C_854E:
    CMP #$03                    ; 854E
    BNE B03C_8557               ; 8550
    LDA #$0F                    ; 8552
    STA SndDrumKitOffset        ; 8554
B03C_8557:
    BNE B03C_854A               ; 8557
    LDA #$1B                    ; 8559
    STA SndDrumKitOffset        ; 855B
    BNE B03C_854A               ; 855E
B03C_8560:
    TXA                         ; 8560
    CLC                         ; 8561
    ADC SndDrumKitOffset        ; 8562
    BNE B03C_8570               ; 8565
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3
    SEC                         ; 8567
    SBC #$35                    ; 8568
    STA SndCurSound             ; 856A
    LDA SndCurSound             ; 856D
B03C_8570:
    ASL A                       ; 8570
    ASL A                       ; 8571
    TAX                         ; 8572
    LDA #$0F                    ; 8573
    STA SND_CHN                 ; 8575
    LDA B03C_9030,X             ; 8578
    STA DMC_FREQ                ; 857B
    LDA B03C_9031,X             ; 857E
    STA DMC_RAW                 ; 8581
    LDA B03C_9032,X             ; 8584
    STA DMC_START               ; 8587
    LDA B03C_9033,X             ; 858A
    STA DMC_LEN                 ; 858D
    LDA #$1F                    ; 8590
    STA SND_CHN                 ; 8592
    LDX #$03                    ; 8595
    RTS                         ; 8597
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA notes, $FB-$FF flow commands, high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games)
    LDA (SndStreamPtr),Y        ; 8598
    CMP #$E6                    ; 859A
    BCS B03C_85A1               ; 859C
    JMP B03C_85B6               ; 859E
B03C_85A1:
    CMP #$F0                    ; 85A1
    BCC B03C_85B2               ; 85A3
    AND #$0F                    ; 85A5
    CMP #$0B                    ; 85A7
    BCC B03C_85AE               ; 85A9
    JMP RunStreamControl        ; 85AB
B03C_85AE:
    LDA (SndStreamPtr),Y        ; 85AE
    BNE B03C_85B6               ; 85B0
B03C_85B2:
    CPX #$05                    ; 85B2
    BEQ B03C_85B6               ; 85B4
B03C_85B6:
    AND #$F0                    ; 85B6
    CMP #$00                    ; 85B8
    BNE B03C_862F               ; 85BA
    LDA (SndStreamPtr),Y        ; 85BC
    AND #$0F                    ; 85BE
    BNE B03C_85C5               ; 85C0
    JMP B03C_862F               ; 85C2
B03C_85C5:
    STA SndChanTempo,X          ; 85C5
    LDA SndChanFlags,X          ; 85C8
    AND #$F9                    ; 85CB
    STA SndChanFlags,X          ; 85CD
    INY                         ; 85D0
    LDA (SndStreamPtr),Y        ; 85D1
    CPX #$02                    ; 85D3
    BEQ B03C_861D               ; 85D5
    CPX #$05                    ; 85D7
    BNE B03C_85E3               ; 85D9
    LDA #$30                    ; 85DB
    STA SndChanDuty,X           ; 85DD
    JMP B03C_8627               ; 85E0
B03C_85E3:
    STA SndChanDuty,X           ; 85E3
    INY                         ; 85E6
    LDA (SndStreamPtr),Y        ; 85E7
    CMP #$88                    ; 85E9
    BEQ B03C_8610               ; 85EB
    LDA SndChanFlags,X          ; 85ED
    ORA #$80                    ; 85F0
    STA SndChanFlags,X          ; 85F2
    LDA (SndStreamPtr),Y        ; 85F5
B03C_85F7:
    CPX #$04                    ; 85F7
    BNE B03C_85FE               ; 85F9
    STA SndSweepCh4             ; 85FB
B03C_85FE:
    JSR GetChannelRegister      ; 85FE
    BCS B03C_8609               ; 8601
    STA SQ1_SWEEP,X             ; 8603
    JSR SoundRegisterDelay      ; 8606
B03C_8609:
    LDX SndCurChannel           ; 8609
    INY                         ; 860C
B03C_860D:
    JMP ParseCommandsFormat1    ; 860D
B03C_8610:
    LDA SndChanFlags,X          ; 8610
    AND #$7F                    ; 8613
    STA SndChanFlags,X          ; 8615
    LDA #$7F                    ; 8618
    JMP B03C_85F7               ; 861A
B03C_861D:
    STA TRI_LINEAR              ; 861D
    JSR SoundRegisterDelay      ; 8620
    INY                         ; 8623
    JMP ParseCommandsFormat1    ; 8624
B03C_8627:
    CMP #$00                    ; 8627
    BNE B03C_860D               ; 8629
    INY                         ; 862B
    JMP ParseCommandsFormat1    ; 862C
B03C_862F:
    CPX #$05                    ; 862F
    BNE B03C_863A               ; 8631
    LDA (SndStreamPtr),Y        ; 8633
    CMP #$10                    ; 8635
    BNE B03C_863A               ; 8637
    INY                         ; 8639
B03C_863A:
    LDA SndChanTempo,X          ; 863A
    STA SndNoteTimer,X          ; 863D
    LDA (SndStreamPtr),Y        ; 8640
    CPX #$02                    ; 8642
    BEQ B03C_8669               ; 8644
    LSR A                       ; 8646
    LSR A                       ; 8647
    LSR A                       ; 8648
    LSR A                       ; 8649
    STA SndNoteLevel,X          ; 864A
    CPX #$05                    ; 864D
    BEQ B03C_865B               ; 864F
    LDA SndChanDuty,X           ; 8651
    AND #$10                    ; 8654
    BEQ B03C_8685               ; 8656
    LDA SndNoteLevel,X          ; 8658
B03C_865B:
    ORA SndChanDuty,X           ; 865B
B03C_865E:
    JSR GetChannelRegister      ; 865E
    BCS B03C_8669               ; 8661
    STA SQ1_VOL,X               ; 8663
    JSR SoundRegisterDelay      ; 8666
B03C_8669:
    LDX SndCurChannel           ; 8669
    LDA (SndStreamPtr),Y        ; 866C
    AND #$0F                    ; 866E
    CPX #$05                    ; 8670
    BEQ B03C_867D               ; 8672
    STA SndPeriod+1             ; 8674
    LDA (SndStreamPtr),Y        ; 8676
    BEQ B03C_867D               ; 8678
    INY                         ; 867A
    LDA (SndStreamPtr),Y        ; 867B
B03C_867D:
    STA SndPeriod               ; 867D
    JSR WriteChannelPeriod      ; 867F
    JMP SaveStreamPointer       ; 8682
B03C_8685:
    LDA SndChanDuty,X           ; 8685
    JMP B03C_865E               ; 8688
StartTriangleNote:
; sound driver: triangle linear counter from the channel setting and the command's low nibble (same code as StartTriangleNote in other games)
    LDA (SndStreamPtr),Y        ; 868B
    AND #$0F                    ; 868D
    TAX                         ; 868F
    INX                         ; 8690
    LDA #$00                    ; 8691
    STA SndTriangleTick         ; 8693
    LDA SndNoteLevel+2          ; 8696
    STA SndPtr                  ; 8699
    BEQ B03C_86B4               ; 869B
    CMP #$80                    ; 869D
    BCS B03C_86CB               ; 869F
    INC SndPtr                  ; 86A1
    LDA SndPtr                  ; 86A3
B03C_86A5:
    DEX                         ; 86A5
    BEQ B03C_86B0               ; 86A6
    CLC                         ; 86A8
    ADC SndPtr                  ; 86A9
    BCS B03C_86B4               ; 86AB
    JMP B03C_86A5               ; 86AD
B03C_86B0:
    CMP #$80                    ; 86B0
    BCC B03C_86B6               ; 86B2
B03C_86B4:
    LDA #$90                    ; 86B4
B03C_86B6:
    STA TRI_LINEAR              ; 86B6
    JSR SoundRegisterDelay      ; 86B9
    STA SndTriLinear            ; 86BC
    LDX SndCurChannel           ; 86BF
    LDA SndChanMode,X           ; 86C2
    BPL B03C_86C8               ; 86C5
    RTS                         ; 86C7
B03C_86C8:
    JMP SetNotePeriod           ; 86C8
B03C_86CB:
    SEC                         ; 86CB
    SBC #$80                    ; 86CC
    JMP B03C_86B6               ; 86CE
B03C_86D1:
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
; sound driver: bit 5 of the channel flags = bit 0 of the channel's envelope byte (same code as SetAltDutyFlagFromBit0 in other games)
    LDA SndChanMode,X           ; 86F9
    AND #$DF                    ; 86FC
    STA SndChanMode,X           ; 86FE
    LDA SndAltDuty,X            ; 8701
    LSR A                       ; 8704
    BCC B03C_870F               ; 8705
    LDA SndChanMode,X           ; 8707
    ORA #$20                    ; 870A
    STA SndChanMode,X           ; 870C
B03C_870F:
    RTS                         ; 870F
B03C_8710:
    AND #$7F                    ; 8710
    STA SndScratch              ; 8712
    TXA                         ; 8714
    SEC                         ; 8715
    SBC SndScratch              ; 8716
    BCS B03C_8782               ; 8718
    SEC                         ; 871A
    SBC #$E8                    ; 871B
    TAX                         ; 871D
    LDA B03C_8E0A,X             ; 871E
    STA SndPeriod               ; 8721
    INX                         ; 8723
    LDA B03C_8E0A,X             ; 8724
    STA SndPeriod+1             ; 8727
    JMP B03C_878E               ; 8729
StartNote:
; note command: duration (SetNoteDuration), envelope restart, period from the note table shifted by the octave, written by WriteChannelPeriod
    JSR SetNoteDuration         ; 872C
    CPX #$02                    ; 872F
    BNE B03C_8736               ; 8731
    JMP StartTriangleNote       ; 8733
B03C_8736:
    JSR SetAltDutyFlagFromBit0  ; 8736
    LDA SndVolEnvelope,X        ; 8739
    BMI B03C_86D1               ; 873C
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
; sound driver: period from the note table (high nibble of the command, transposed, octave shift) to the channel and the APU (same code as SetNotePeriod in other games)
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
    BEQ B03C_8783               ; 8779
    BMI B03C_8710               ; 877B
    TXA                         ; 877D
    CLC                         ; 877E
    ADC SndTranspose,Y          ; 877F
B03C_8782:
    TAX                         ; 8782
B03C_8783:
    LDA B03C_8E22,X             ; 8783
    STA SndPeriod               ; 8786
    INX                         ; 8788
    LDA B03C_8E22,X             ; 8789
    STA SndPeriod+1             ; 878C
B03C_878E:
    PLA                         ; 878E
    TAY                         ; 878F
    LDX SndCurChannel           ; 8790
    LDA SndOctave,X             ; 8793
    TAX                         ; 8796
B03C_8797:
    CPX #$05                    ; 8797
    BEQ B03C_87A2               ; 8799
    LSR SndPeriod+1             ; 879B
    ROR SndPeriod               ; 879D
    INX                         ; 879F
    BNE B03C_8797               ; 87A0
B03C_87A2:
    LDX SndCurChannel           ; 87A2
    LDA SndPeriod               ; 87A5
    STA SndNotePeriodLo,X       ; 87A7
    LDA SndPeriod+1             ; 87AA
    STA SndNotePeriodHi,X       ; 87AC
    CPX #$02                    ; 87AF
    BEQ B03C_87CE               ; 87B1
    LDA SndEchoMode,X           ; 87B3
    BMI B03C_87BB               ; 87B6
    JSR StorePeriodHistory      ; 87B8
B03C_87BB:
    LDA SndChanMode,X           ; 87BB
    AND #$10                    ; 87BE
    BEQ B03C_87CE               ; 87C0
    LDA SndPitchEnvDelaySet,X   ; 87C2
    BNE B03C_87CE               ; 87C5
    TYA                         ; 87C7
    PHA                         ; 87C8
    JSR UpdatePitchEnvelope     ; 87C9
    PLA                         ; 87CC
    TAY                         ; 87CD
B03C_87CE:
    JSR WriteChannelPeriod      ; 87CE
    JMP SaveStreamPointer       ; 87D1
WriteChannelPeriod:
; period to the channel's period registers (the high byte only when it changed)
    CPX #$05                    ; 87D4
    BEQ WritePeriodRegisters    ; 87D6
    JSR ApplyPitchOffset        ; 87D8
    CPX #$02                    ; 87DB
    BEQ WritePeriodRegisters    ; 87DD
    LDA SndChanMode,X           ; 87DF
    AND #$10                    ; 87E2
    BEQ B03C_87EE               ; 87E4
    LDA SndPitchEnvDelay,X      ; 87E6
    CMP #$FF                    ; 87E9
    BNE B03C_87EE               ; 87EB
    RTS                         ; 87ED
B03C_87EE:
    LDA SndPeriod+1             ; 87EE
    CMP SndPeriodHiLast,X       ; 87F0
    BNE B03C_8807               ; 87F3
    LDA SndChanFlags,X          ; 87F5
    AND #$81                    ; 87F8
    CMP #$81                    ; 87FA
    BEQ WritePeriodRegisters    ; 87FC
    LDA SndChanDuty,X           ; 87FE
    AND #$10                    ; 8801
    BNE B03C_8817               ; 8803
WritePeriodRegisters:
; sound driver: period $FD (with $08, kept in $0555,X) and $FC (kept in $05A9,X for the squares) to the channel's APU timer registers, without the checks of WriteChannelPeriod (second entry of it); used by the period-history replay at $835A
    LDA SndPeriod+1             ; 8805
B03C_8807:
    STA SndPeriodHiLast,X       ; 8807
    ORA #$08                    ; 880A
    JSR GetChannelRegister      ; 880C
    BCS B03C_8817               ; 880F
    STA SQ1_HI,X                ; 8811
    JSR SoundRegisterDelay      ; 8814
B03C_8817:
    LDA SndPeriod               ; 8817
    LDX SndCurChannel           ; 8819
    CPX #$02                    ; 881C
    BCS B03C_8823               ; 881E
    STA SndPeriodLoLast,X       ; 8820
B03C_8823:
    JSR GetChannelRegister      ; 8823
    BCS B03C_882E               ; 8826
    STA SQ1_LO,X                ; 8828
    JSR SoundRegisterDelay      ; 882B
B03C_882E:
    LDX SndCurChannel           ; 882E
    RTS                         ; 8831
StorePeriodHistory:
; sound driver: the period into the channel's 4-entry history ring (same code as StorePeriodHistory in other games)
    STY SndPtr                  ; 8832
    LDA SndPeriodHistIndex,X    ; 8834
    CPX #$01                    ; 8837
    BNE B03C_883D               ; 8839
    ORA #$04                    ; 883B
B03C_883D:
    TAY                         ; 883D
    LDA SndPeriod+1             ; 883E
    STA SndPeriodHistHi,Y       ; 8840
    LDA SndPeriod               ; 8843
    STA SndPeriodHistLo,Y       ; 8845
    LDA SndEchoMode,X           ; 8848
    AND #$40                    ; 884B
    BEQ B03C_886A               ; 884D
    LDA SndEchoMode,X           ; 884F
    AND #$BF                    ; 8852
    STA SndEchoMode,X           ; 8854
    LDA #$03                    ; 8857
    STA SndScratch              ; 8859
B03C_885B:
    INY                         ; 885B
    LDA SndPeriod+1             ; 885C
    STA SndPeriodHistHi,Y       ; 885E
    LDA SndPeriod               ; 8861
    STA SndPeriodHistLo,Y       ; 8863
    DEC SndScratch              ; 8866
    BNE B03C_885B               ; 8868
B03C_886A:
    LDY SndPtr                  ; 886A
    INC SndPeriodHistIndex,X    ; 886C
    LDA SndPeriodHistIndex,X    ; 886F
    AND #$03                    ; 8872
    STA SndPeriodHistIndex,X    ; 8874
    RTS                         ; 8877
ApplyPitchOffset:
; adds the channel's pitch offset (bit 7 picks the direction) to the period being written
    LDA SndPeriodOffset,X       ; 8878
    STA SndPtr                  ; 887B
    BEQ B03C_8890               ; 887D
    BPL B03C_8891               ; 887F
    AND #$7F                    ; 8881
    STA SndPtr                  ; 8883
    LDA SndPeriod               ; 8885
    CLC                         ; 8887
    ADC SndPtr                  ; 8888
    STA SndPeriod               ; 888A
    BCC B03C_8890               ; 888C
    INC SndPeriod+1             ; 888E
B03C_8890:
    RTS                         ; 8890
B03C_8891:
    LDA SndPeriod               ; 8891
    SEC                         ; 8893
    SBC SndPtr                  ; 8894
    STA SndPeriod               ; 8896
    BCS B03C_889C               ; 8898
    DEC SndPeriod+1             ; 889A
B03C_889C:
    RTS                         ; 889C
B03C_889D:
    JSR SaveStreamPointer       ; 889D
    DEY                         ; 88A0
    JMP PlayDrumNote            ; 88A1
SetNoteDuration:
; note time = the channel's base length times the command's low nibble; sets the release time
    LDA (SndStreamPtr),Y        ; 88A4
    AND #$0F                    ; 88A6
SetNoteLength:
; sound driver: note length = the channel's base length times A, plus the release point for the squares (same code as SetNoteLength in other games)
    STA SndPtr                  ; 88A8
    BEQ B03C_88B9               ; 88AA
    LDA SndChanTempo,X          ; 88AC
B03C_88AF:
    CLC                         ; 88AF
    ADC SndChanTempo,X          ; 88B0
    DEC SndPtr                  ; 88B3
    BNE B03C_88AF               ; 88B5
    BEQ B03C_88BC               ; 88B7
B03C_88B9:
    LDA SndChanTempo,X          ; 88B9
B03C_88BC:
    STA SndNoteTimer,X          ; 88BC
    CPX #$02                    ; 88BF
    BCS B03C_88DE               ; 88C1
    LDA SndChanMode,X           ; 88C3
    AND #$10                    ; 88C6
    BEQ B03C_88DE               ; 88C8
    LDA SndPitchEnvDelaySet,X   ; 88CA
    STA SndPitchEnvDelay,X      ; 88CD
    INC SndPitchEnvDelay,X      ; 88D0
    LDA #$00                    ; 88D3
    STA SndPitchEnvStep,X       ; 88D5
    STA SndPitchEnvLoopCount,X  ; 88D8
    STA SndPitchEnvLoopStep,X   ; 88DB
B03C_88DE:
    CPX #$02                    ; 88DE
    BEQ B03C_88F4               ; 88E0
    CPX #$03                    ; 88E2
    BEQ B03C_889D               ; 88E4
    LDA SndReleaseFraction,X    ; 88E6
    JSR ScaleNoteTime           ; 88E9
    STA SndReleaseTime,X        ; 88EC
    LDA #$01                    ; 88EF
    STA SndFadeTimer,X          ; 88F1
B03C_88F4:
    RTS                         ; 88F4
ScaleNoteTime:
; (note time times the low nibble of A) divided by 16
    AND #$0F                    ; 88F5
    STA SndPtr                  ; 88F7
    LDA #$00                    ; 88F9
    STA SndScratch              ; 88FB
    STA SndScratch+1            ; 88FD
B03C_88FF:
    DEC SndPtr                  ; 88FF
    BMI B03C_8911               ; 8901
    CLC                         ; 8903
    LDA SndNoteTimer,X          ; 8904
    ADC SndScratch              ; 8907
    STA SndScratch              ; 8909
    BCC B03C_88FF               ; 890B
    INC SndScratch+1            ; 890D
    BNE B03C_88FF               ; 890F
B03C_8911:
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
GetChannelRegister:
; X = APU register offset of channel X (from a table); carry set when channel 0 is overridden by channel 4
    PHA                         ; 8920
    CPX #$00                    ; 8921
    BEQ B03C_892C               ; 8923
B03C_8925:
    CLC                         ; 8925
B03C_8926:
    LDA B03C_8DE8,X             ; 8926
    TAX                         ; 8929
    PLA                         ; 892A
    RTS                         ; 892B
B03C_892C:
    LDA SndChanSound+4          ; 892C
    BEQ B03C_8925               ; 892F
    SEC                         ; 8931
    BNE B03C_8926               ; 8932
B03C_8934:
    JSR SetNoteLength           ; 8934
    LDA #$00                    ; 8937
    CPX #$02                    ; 8939
    BNE B03C_8943               ; 893B
    JSR SilenceTriangle         ; 893D
    JMP B03C_8950               ; 8940
B03C_8943:
    LDA #$30                    ; 8943
    JSR GetChannelRegister      ; 8945
    BCS B03C_8950               ; 8948
    STA SQ1_VOL,X               ; 894A
    JSR SoundRegisterDelay      ; 894D
B03C_8950:
    LDX SndCurChannel           ; 8950
    LDA SndChanFlags,X          ; 8953
    ORA #$40                    ; 8956
    STA SndChanFlags,X          ; 8958
    JMP SaveStreamPointer       ; 895B
B03C_895E:
    STA SndChanTempo,X          ; 895E
    INY                         ; 8961
    LDA (SndStreamPtr),Y        ; 8962
    CPX #$02                    ; 8964
    BEQ B03C_89BD               ; 8966
    AND #$F0                    ; 8968
    STA SndChanDuty,X           ; 896A
    LDA (SndStreamPtr),Y        ; 896D
    AND #$0F                    ; 896F
    STA SndNoteLevel,X          ; 8971
    INY                         ; 8974
    LDA (SndStreamPtr),Y        ; 8975
    AND #$40                    ; 8977
    BNE B03C_8980               ; 8979
    LDA (SndStreamPtr),Y        ; 897B
    JMP B03C_898C               ; 897D
B03C_8980:
    LDA SndChanMode,X           ; 8980
    ORA #$80                    ; 8983
    STA SndChanMode,X           ; 8985
    LDA (SndStreamPtr),Y        ; 8988
    AND #$BF                    ; 898A
B03C_898C:
    STA SndVolEnvelope,X        ; 898C
    BPL B03C_8995               ; 898F
    LDA #$00                    ; 8991
    BEQ B03C_8998               ; 8993
B03C_8995:
    LDA SndNoteLevel,X          ; 8995
B03C_8998:
    STA SndVolumeLimit,X        ; 8998
    INY                         ; 899B
B03C_899C:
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
    BNE B03C_89B6               ; 89AF
    LDA #$01                    ; 89B1
    STA SndFadeRate,X           ; 89B3
B03C_89B6:
    STA SndFadeTimer,X          ; 89B6
    INY                         ; 89B9
    JMP ParseCommandsFormat0    ; 89BA
B03C_89BD:
    STA SndNoteLevel+2          ; 89BD
    INY                         ; 89C0
    JMP ParseCommandsFormat0    ; 89C1
B03C_89C4:
    STA SndPtr                  ; 89C4
    LDA SndChanMode,X           ; 89C6
    AND #$7F                    ; 89C9
    STA SndChanMode,X           ; 89CB
    LDA SndPtr                  ; 89CE
    CMP #$06                    ; 89D0
    BCS B03C_89DB               ; 89D2
    STA SndOctave,X             ; 89D4
    INY                         ; 89D7
    JMP ParseCommandsFormat0    ; 89D8
B03C_89DB:
    AND #$0F                    ; 89DB
    SEC                         ; 89DD
    SBC #$06                    ; 89DE
    ASL A                       ; 89E0
    TAX                         ; 89E1
    LDA B03C_89F3,X             ; 89E2
    STA SndPtr                  ; 89E5
    INX                         ; 89E7
    LDA B03C_89F3,X             ; 89E8
    STA SndPtr+1                ; 89EB
    LDX SndCurChannel           ; 89ED
    JMP (SndPtr)                ; 89F0
B03C_89F3:
; data region $0789F3-$078A06 (table): sound command jump table: 10 words, index (command & $0F) - 6 for $E6-$EF (code at $89DB)
    .addr B03C_8A07             ; 89F3
    .addr B03C_8A1E             ; 89F5
    .addr B03C_8A30             ; 89F7
    .addr B03C_8A34             ; 89F9
    .addr B03C_8A66             ; 89FB
    .addr B03C_8A79             ; 89FD
    .byte $C9,$8A,$F9,$8A,$06,$8B,$F9,$8A
B03C_8A07:
; data region $078A07-$078A33 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $89DB
    INY                         ; 8A07
    LDA (SndStreamPtr),Y        ; 8A08
    STA SndChanTempo,X          ; 8A0A
    LDA SndChanMode,X           ; 8A0D
    BPL B03C_8A1A               ; 8A10
    LDA SndChanTempo,X          ; 8A12
    AND #$0F                    ; 8A15
    STA SndChanTempo,X          ; 8A17
B03C_8A1A:
    INY                         ; 8A1A
    JMP ParseCommandsFormat0    ; 8A1B
B03C_8A1E:
    INY                         ; 8A1E
    LDA (SndStreamPtr),Y        ; 8A1F
    STA SndVolEnvelope,X        ; 8A21
    LDA SndChanMode,X           ; 8A24
    AND #$7F                    ; 8A27
    STA SndChanMode,X           ; 8A29
    INY                         ; 8A2C
    JMP ParseCommandsFormat0    ; 8A2D
B03C_8A30:
    INY                         ; 8A30
    JMP B03C_899C               ; 8A31
B03C_8A34:
    INY                         ; 8A34
    LDA (SndStreamPtr),Y        ; 8A35
    BEQ B03C_8A4E               ; 8A37
    AND #$0F                    ; 8A39
    BEQ B03C_8A5E               ; 8A3B
    LDA (SndStreamPtr),Y        ; 8A3D
    STA SndAltDuty,X            ; 8A3F
    LDA SndChanMode,X           ; 8A42
    ORA #$20                    ; 8A45
    STA SndChanMode,X           ; 8A47
B03C_8A4A:
    INY                         ; 8A4A
    JMP ParseCommandsFormat0    ; 8A4B
B03C_8A4E:
    LDA SndChanMode,X           ; 8A4E
    AND #$DF                    ; 8A51
    STA SndChanMode,X           ; 8A53
    LDA #$00                    ; 8A56
    STA SndAltDuty,X            ; 8A58
    JMP B03C_8A4A               ; 8A5B
B03C_8A5E:
    LDA (SndStreamPtr),Y        ; 8A5E
    STA SndChanDuty,X           ; 8A60
    JMP B03C_8A4A               ; 8A63
B03C_8A66:
    INY                         ; 8A66
    LDA (SndStreamPtr),Y        ; 8A67
    BMI B03C_8A73               ; 8A69
    ASL A                       ; 8A6B
B03C_8A6C:
    STA SndTranspose,X          ; 8A6C
    INY                         ; 8A6F
    JMP ParseCommandsFormat0    ; 8A70
B03C_8A73:
    ASL A                       ; 8A73
    ORA #$80                    ; 8A74
    JMP B03C_8A6C               ; 8A76
B03C_8A79:
; data region $078A79-$078B14 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $89DB
    INY                         ; 8A79
    LDA (SndStreamPtr),Y        ; 8A7A
    BEQ B03C_8ABD               ; 8A7C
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
    BEQ B03C_8AAF               ; 8A97
    STA SndPtr                  ; 8A99
    DEC SndPtr                  ; 8A9B
    BEQ B03C_8AAC               ; 8A9D
    LDA SndChanTempo,X          ; 8A9F
    CLC                         ; 8AA2
B03C_8AA3:
    ADC SndChanTempo,X          ; 8AA3
    DEC SndPtr                  ; 8AA6
    BNE B03C_8AA3               ; 8AA8
    BEQ B03C_8AAF               ; 8AAA
B03C_8AAC:
    LDA SndChanTempo,X          ; 8AAC
B03C_8AAF:
    STA SndPitchEnvDelaySet,X   ; 8AAF
    LDA (SndStreamPtr),Y        ; 8AB2
    AND #$0F                    ; 8AB4
    STA SndPitchEnvScale,X      ; 8AB6
    INY                         ; 8AB9
    JMP ParseCommandsFormat0    ; 8ABA
B03C_8ABD:
    LDA SndChanMode,X           ; 8ABD
    AND #$EF                    ; 8AC0
    STA SndChanMode,X           ; 8AC2
    INY                         ; 8AC5
    JMP ParseCommandsFormat0    ; 8AC6
    INY                         ; 8AC9
    LDA SndChanMode,X           ; 8ACA
    BPL B03C_8AD7               ; 8ACD
    LDA (SndStreamPtr),Y        ; 8ACF
    AND #$0F                    ; 8AD1
    BEQ B03C_8AF2               ; 8AD3
    BNE B03C_8ADB               ; 8AD5
B03C_8AD7:
    LDA (SndStreamPtr),Y        ; 8AD7
    BEQ B03C_8AF2               ; 8AD9
B03C_8ADB:
    CMP #$04                    ; 8ADB
    BCC B03C_8AE4               ; 8ADD
    SEC                         ; 8ADF
    SBC #$03                    ; 8AE0
    ORA #$10                    ; 8AE2
B03C_8AE4:
    ORA #$40                    ; 8AE4
    STA SndEchoMode,X           ; 8AE6
    LDA #$00                    ; 8AE9
    STA SndPeriodHistIndex,X    ; 8AEB
B03C_8AEE:
    INY                         ; 8AEE
    JMP ParseCommandsFormat0    ; 8AEF
B03C_8AF2:
    LDA #$80                    ; 8AF2
    STA SndEchoMode,X           ; 8AF4
    BNE B03C_8AEE               ; 8AF7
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
B03C_8B15:
    LDA SndLoopStartLo,X        ; 8B15
    STA SndStreamLo,X           ; 8B18
    LDA SndLoopStartHi,X        ; 8B1B
    STA SndStreamHi,X           ; 8B1E
    JMP B03C_8B57               ; 8B21
B03C_8B24:
    INY                         ; 8B24
    LDA (SndStreamPtr),Y        ; 8B25
    CMP #$FF                    ; 8B27
    BNE B03C_8B4D               ; 8B29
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
B03C_8B41:
    LDA SndChanFlags,X          ; 8B41
    LSR A                       ; 8B44
    BCS B03C_8B4A               ; 8B45
    JMP ParseCommandsFormat0    ; 8B47
B03C_8B4A:
    JMP ParseCommandsFormat1    ; 8B4A
B03C_8B4D:
    INC SndLoopCount,X          ; 8B4D
    CMP SndLoopCount,X          ; 8B50
    BEQ B03C_8B65               ; 8B53
    BCS B03C_8B15               ; 8B55
B03C_8B57:
    LDY #$00                    ; 8B57
    LDA SndStreamLo,X           ; 8B59
    STA SndStreamPtr            ; 8B5C
    LDA SndStreamHi,X           ; 8B5E
    STA SndStreamPtr+1          ; 8B61
    BNE B03C_8B41               ; 8B63
B03C_8B65:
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
    BCS B03C_8B89               ; 8B84
    JMP ParseCommandsFormat0    ; 8B86
B03C_8B89:
    LDA SndChanFlags,X          ; 8B89
    AND #$FB                    ; 8B8C
    STA SndChanFlags,X          ; 8B8E
    JMP ParseCommandsFormat1    ; 8B91
RunStreamControl:
; stream commands $FB-$FF: loop start/count, call, return, end
    CMP #$0E                    ; 8B94
    BEQ B03C_8B24               ; 8B96
    BCC B03C_8B9D               ; 8B98
    JMP EndSoundChannel         ; 8B9A
B03C_8B9D:
    CMP #$0D                    ; 8B9D
    BEQ B03C_8BDA               ; 8B9F
    CMP #$0C                    ; 8BA1
    BEQ B03C_8BCE               ; 8BA3
    CMP #$0B                    ; 8BA5
    BEQ B03C_8BB4               ; 8BA7
    LDA (SndStreamPtr),Y        ; 8BA9
    AND #$0F                    ; 8BAB
    STA SndVolumeLimit,X        ; 8BAD
    INY                         ; 8BB0
    JMP ParseCommandsFormat0    ; 8BB1
B03C_8BB4:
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
B03C_8BCE:
    INY                         ; 8BCE
    LDA SndChanFlags,X          ; 8BCF
    AND #$DF                    ; 8BD2
    STA SndChanFlags,X          ; 8BD4
    JMP RunSoundStream          ; 8BD7
B03C_8BDA:
    LDA SndChanFlags,X          ; 8BDA
    AND #$20                    ; 8BDD
    BEQ B03C_8BE4               ; 8BDF
    JMP B03C_8C02               ; 8BE1
B03C_8BE4:
    JSR ReadStreamPointer       ; 8BE4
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
    JMP B03C_8B57               ; 8BFF
B03C_8C02:
    LDA SndReturnLo,X           ; 8C02
    STA SndStreamPtr            ; 8C05
    LDA SndReturnHi,X           ; 8C07
    STA SndStreamPtr+1          ; 8C0A
    LDA SndChanFlags,X          ; 8C0C
    AND #$DF                    ; 8C0F
    STA SndChanFlags,X          ; 8C11
    LDY #$00                    ; 8C14
    JMP RunSoundStream          ; 8C16
EndSoundChannel:
; clears the channel's sound number and jumps through its end-handler table
    LDA SndChanSound,X          ; 8C19
    STA SndScratch              ; 8C1C
    LDA #$00                    ; 8C1E
    STA SndChanSound,X          ; 8C20
    TXA                         ; 8C23
    ASL A                       ; 8C24
    TAX                         ; 8C25
    LDA B03C_8DF6,X             ; 8C26
    STA SndPtr                  ; 8C29
    INX                         ; 8C2B
    LDA B03C_8DF6,X             ; 8C2C
    STA SndPtr+1                ; 8C2F
    LDX SndCurChannel           ; 8C31
    JMP (SndPtr)                ; 8C34
B03C_8C37:
; data region $078C37-$078C47 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $8C23
    LDA #$30                    ; 8C37
    JSR GetChannelRegister      ; 8C39
    BCS B03C_8C44               ; 8C3C
    STA SQ1_VOL,X               ; 8C3E
    JSR SoundRegisterDelay      ; 8C41
B03C_8C44:
    LDX SndCurChannel           ; 8C44
    RTS                         ; 8C47
SilenceTriangle:
; SND_CHN $0B, triangle linear counter 0, SND_CHN $0F
    LDA #$0B                    ; 8C48
    STA SND_CHN                 ; 8C4A
    LDA #$00                    ; 8C4D
    STA TRI_LINEAR              ; 8C4F
    LDA #$0F                    ; 8C52
    STA SND_CHN                 ; 8C54
    RTS                         ; 8C57
B03C_8C58:
    LDX SndCurRegOffset         ; 8C58
    LDA #$30                    ; 8C5B
    STA SQ1_VOL,X               ; 8C5D
    JSR SoundRegisterDelay      ; 8C60
    LDA #$7F                    ; 8C63
    STA SQ1_SWEEP,X             ; 8C65
    JSR SoundRegisterDelay      ; 8C68
    LDA SndChanFlags+4          ; 8C6B
    AND #$F9                    ; 8C6E
    STA SndChanFlags+4          ; 8C70
    STX SndStoppedReg           ; 8C73
    LDA SndChanSound,X          ; 8C76
    BEQ B03C_8C81               ; 8C79
    LDY SndCurRegOffset         ; 8C7B
    JSR RestoreChannelVolume    ; 8C7E
B03C_8C81:
    LDX SndCurChannel           ; 8C81
    RTS                         ; 8C84
B03C_8C85:
; data region $078C85-$078C85 (code): bank 03C $8C85: the opcode of LDA #$30 (then STA $400C / JSR $8CAB / RTS in the code region at $078C86), the channel 3 entry of the per-channel end-of-sound jump table $8DF6 (word $8C85 at $8DFC, read by LDA $8DF6,X at $8C26/$8C2C with X = channel * 2 and * 2 + 1, then JMP ($00F2) at $8C34); its CPU-read flag alone is the discarded read after the RTS at $8C84
    LDA #$30                    ; 8C85
    STA NOISE_VOL               ; 8C87
    JSR SoundRegisterDelay      ; 8C8A
    RTS                         ; 8C8D
SaveStreamPointer:
; stores the stream position + Y + 1 as the channel's stream pointer
    INY                         ; 8C8E
    TYA                         ; 8C8F
    CLC                         ; 8C90
    ADC SndStreamPtr            ; 8C91
    STA SndStreamLo,X           ; 8C93
    LDA #$00                    ; 8C96
    ADC SndStreamPtr+1          ; 8C98
    STA SndStreamHi,X           ; 8C9A
    RTS                         ; 8C9D
ReadStreamPointer:
; the next two stream bytes become the channel's stream pointer
    INY                         ; 8C9E
    LDA (SndStreamPtr),Y        ; 8C9F
    STA SndStreamLo,X           ; 8CA1
    INY                         ; 8CA4
    LDA (SndStreamPtr),Y        ; 8CA5
    STA SndStreamHi,X           ; 8CA7
    RTS                         ; 8CAA
SoundRegisterDelay:
; ten NOPs; called after every APU register write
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
; called by the NMI: CheckPowerAndIdle, then the sound request ($FF none, $FE stop all, otherwise StartSoundRequest), then UpdateSoundChannels
    JSR CheckPowerAndIdle       ; 8CB6
    LDA SndRequest              ; 8CB9
    CMP #$FF                    ; 8CBC
    BEQ B03C_8CCC               ; 8CBE
    CMP #$FE                    ; 8CC0
    BEQ B03C_8CD0               ; 8CC2
    JSR StartSoundRequest       ; 8CC4
    LDA #$FF                    ; 8CC7
    STA SndRequest              ; 8CC9
B03C_8CCC:
    JSR UpdateSoundChannels     ; 8CCC
    RTS                         ; 8CCF
B03C_8CD0:
    LDA #$00                    ; 8CD0
    STA SndChanSound            ; 8CD2
    STA SndChanSound+1          ; 8CD5
    STA SndChanSound+2          ; 8CD8
    STA SndChanSound+3          ; 8CDB
    STA SndChanSound+4          ; 8CDE
    STA SndChanSound+5          ; 8CE1
    JSR SilenceAPU              ; 8CE4
    JSR UpdateSoundChannels     ; 8CE7
    LDA #$FF                    ; 8CEA
    STA SndRequest              ; 8CEC
    RTS                         ; 8CEF
StartSoundRequest:
; the sound request through a table to StartSound
    LDY SndRequest              ; 8CF0
    LDA B03C_90BD,Y             ; 8CF3
    JSR StartSound              ; 8CF6
    RTS                         ; 8CF9
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; no song of this game has such a note
; data region $078CFA-$078CFA (code): bank 03C $8CFA: the opcode of STA $05CB, first byte of the routine in the code region at $078CFB; reached by JMP $8CFA at $8532 (after LDA $8DDC,X / LDX $0558 / CMP #$37 / BCS in the sound driver's command decoder); its CPU-read flag alone is the discarded read after the RTS at $8CF9
    STA SndPeriodHistHi+2       ; 8CFA
    LDA #$3D                    ; 8CFD
    JSR SelectSoundStubY        ; 8CFF
    LDA SndPeriodHistHi+2       ; 8D02
    JSR StartSound              ; 8D05
    TAY                         ; 8D08
    LDA #$07                    ; 8D09
    RTS                         ; 8D0B
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7 (same code as SelectSoundStubY in other games)
    LDY #$31                    ; 8D0C
    CMP #$32                    ; 8D0E
    BEQ B03C_8D18               ; 8D10
    CMP #$36                    ; 8D12
    BEQ B03C_8D18               ; 8D14
    LDY #$3D                    ; 8D16
B03C_8D18:
    LDA #$07                    ; 8D18
    RTS                         ; 8D1A
CheckPowerAndIdle:
; until $0FF5 is set it only waits for $412C bit 7 to read clear and then sets $0FF5; afterwards CheckPowerButton then CheckIdlePowerOff
    LDA PowerSwitchArmed        ; 8D1B
    BNE B03C_8D2D               ; 8D1E
    LDA VT_412C                 ; 8D20
    AND #$80                    ; 8D23
    BNE B03C_8D2C               ; 8D25
    LDA #$01                    ; 8D27
    STA PowerSwitchArmed        ; 8D29
B03C_8D2C:
    RTS                         ; 8D2C
B03C_8D2D:
    JSR CheckPowerButton        ; 8D2D
    JSR CheckIdlePowerOff       ; 8D30
    RTS                         ; 8D33
CheckPowerButton:
; on a change of $412C bit 7 (kept in $0FF0): on release, a hold of fewer than $0FF4 frames ($0FF1) would jump to $D584, otherwise writes $04 to $411C and clears the signature $0FFC-$0FFF; ProMain sets $0FF4 to 0, so the power-off path is always taken
    LDA PowerSwitchState        ; 8D34
    EOR VT_412C                 ; 8D37
    AND #$80                    ; 8D3A
    BEQ B03C_8D7C               ; 8D3C
    LDA VT_412C                 ; 8D3E
    AND #$80                    ; 8D41
    STA PowerSwitchState        ; 8D43
    LDA PowerSwitchState        ; 8D46
    AND #$80                    ; 8D49
    BNE B03C_8D76               ; 8D4B
    LDA PowerPressTime          ; 8D4D
    CMP PowerShortPress         ; 8D50
    BCS B03C_8D5D               ; 8D53
    LDA #$00                    ; 8D55
    STA PowerSwitchArmed        ; 8D57
    JMP ReturnToMenu            ; 8D5A
B03C_8D5D:
    LDA #$04                    ; 8D5D
    STA VT_411C                 ; 8D5F
    LDA #$00                    ; 8D62
    STA PowerSwitchArmed        ; 8D64
    LDA #$00                    ; 8D67
    STA WarmBootSignature       ; 8D69
    STA WarmBootSignature+1     ; 8D6C
    STA WarmBootSignature+2     ; 8D6F
    STA WarmBootSignature+3     ; 8D72
    RTS                         ; 8D75
B03C_8D76:
    LDA #$00                    ; 8D76
    STA PowerPressTime          ; 8D78
    RTS                         ; 8D7B
B03C_8D7C:
    LDA PowerSwitchState        ; 8D7C
    BEQ B03C_8D8B               ; 8D7F
    LDA PowerPressTime          ; 8D81
    CMP #$FF                    ; 8D84
    BEQ B03C_8D8B               ; 8D86
    INC PowerPressTime          ; 8D88
B03C_8D8B:
    RTS                         ; 8D8B
CheckIdlePowerOff:
; while $412C bit 7 is clear: idle counter $0FF2/$0FF3, reset by any held button ($36); past $0FF6/$0FF7 ($2A30 from ProMain) writes $04 to $411C and clears the signature
    LDA VT_412C                 ; 8D8C
    AND #$80                    ; 8D8F
    BNE B03C_8DDB               ; 8D91
    LDA PadHeld                 ; 8D93
    BEQ B03C_8DA0               ; 8D95
    LDA #$00                    ; 8D97
    STA IdleTimer               ; 8D99
    STA IdleTimer+1             ; 8D9C
    RTS                         ; 8D9F
B03C_8DA0:
    LDA IdleTimer               ; 8DA0
    CLC                         ; 8DA3
    ADC #$01                    ; 8DA4
    STA IdleTimer               ; 8DA6
    LDA IdleTimer+1             ; 8DA9
    ADC #$00                    ; 8DAC
    STA IdleTimer+1             ; 8DAE
    LDA IdleTimer+1             ; 8DB1
    CMP IdleLimit+1             ; 8DB4
    BCC B03C_8DDB               ; 8DB7
    BNE B03C_8DC3               ; 8DB9
    LDA IdleTimer               ; 8DBB
    CMP IdleLimit               ; 8DBE
    BCC B03C_8DDB               ; 8DC1
B03C_8DC3:
    LDA #$04                    ; 8DC3
    STA VT_411C                 ; 8DC5
    LDA #$00                    ; 8DC8
    STA PowerSwitchArmed        ; 8DCA
    LDA #$00                    ; 8DCD
    STA WarmBootSignature       ; 8DCF
    STA WarmBootSignature+1     ; 8DD2
    STA WarmBootSignature+2     ; 8DD5
    STA WarmBootSignature+3     ; 8DD8
B03C_8DDB:
    RTS                         ; 8DDB
B03C_8DDC:
; data region $078DDC-$078DDC (table): bank 03C $8DDC: entry 0 ($01) of the noise-note to sound number table read by LDA $8DDC,X at $8528 with X = the high nibble of the stream byte (LDA ($F0),Y at $850D and four LSR A; $F returns after writing $4015 and $C returns, any other value indexes the table, so 0 is a valid index for a stream byte $00-$0F); the line at $078DDD covers entries 1-11; the byte's CPU-read flag alone is the discarded read after the RTS at $8DDB
    .byte $01
; data region $078DDD-$078DE7 (table): noise-note to sound number table, entries 1-11 of the 12 indexed by the note nibble (LDA $8DDC,X at $8528; entry 0, $8DDC, has its own line)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B03C_8DE8:
    .byte $00,$04,$08,$0C,$00,$0C
B03C_8DEE:
    .addr StepVolumeEnvelope    ; 8DEE
; data region $078DF0-$078DF5 (table): sound jump table, 4 words indexed by channel flags & $06 (code at $81FB)
    .addr B03C_82F5             ; 8DF0
    .addr B03C_8309             ; 8DF2
    .addr B03C_835A             ; 8DF4
B03C_8DF6:
; data region $078DF6-$078E01 (table): sound jump table, one word per channel 0-5 (code at $8C23)
    .addr B03C_8C37             ; 8DF6
    .addr B03C_8C37             ; 8DF8
    .addr SilenceTriangle       ; 8DFA
    .addr B03C_8C85             ; 8DFC
    .addr B03C_8C58             ; 8DFE
    .addr B03C_8C37             ; 8E00
B03C_8E02:
    .addr B03C_8934             ; 8E02
    .addr B03C_895E             ; 8E04
    .addr B03C_89C4             ; 8E06
; data region $078E08-$078E09 (table): sound command group jump table, 4 words, index (command & $30) / 8 (code at $84BE)
    .addr RunStreamControl      ; 8E08
B03C_8E0A:
; data region $078E0A-$078E51 (table): note period table, 36 words: read at $8783 (base $8E22, note*2 + transpose) and at $871E (negative transpose, base $8E0A)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B03C_8E22:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B03C_8E52:
; data region $078E52-$078E55 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $90ED and read by StartSound $8045
    .byte $00,$05
    .addr B03C_90A0             ; 8E54
B03C_8E56:
; data region $078E56-$078E59 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $90ED and read by StartSound $8045
    .byte $00,$05
    .addr B03C_90A0             ; 8E58
B03C_8E5A:
; data region $078E5A-$078E5D (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $90ED and read by StartSound $8045
    .byte $00,$05
    .addr B03C_90A6             ; 8E5C
B03C_8E5E:
; data region $078E5E-$078E61 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $90ED and read by StartSound $8045
    .byte $00,$05
    .addr B03C_90B3             ; 8E60
B03C_8E62:
; data region $078E62-$078E65 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $90ED and read by StartSound $8045
    .byte $00,$05
    .addr B03C_90B3             ; 8E64
B03C_8E66:
; data region $078E66-$07902F (table): envelope pointer table ($8E66, 49 words, up to the first record) and the envelope records they point at, read through ($F2),Y by the volume envelope code at $8249 and the pitch envelope code at $83DD; each record ends with $FF or $FE count
    .addr B03C_8EC8             ; 8E66
    .addr B03C_8ECE             ; 8E68
    .addr B03C_8ED4             ; 8E6A
    .addr B03C_8EDA             ; 8E6C
    .addr B03C_8EE0             ; 8E6E
    .addr B03C_8EE7             ; 8E70
    .addr B03C_8EED             ; 8E72
    .addr B03C_8EF3             ; 8E74
    .addr B03C_8EF9             ; 8E76
    .addr B03C_8F00             ; 8E78
    .addr B03C_8F04             ; 8E7A
    .addr B03C_8F0A             ; 8E7C
    .addr B03C_8F10             ; 8E7E
    .addr B03C_8F1A             ; 8E80
    .addr B03C_8F20             ; 8E82
    .addr B03C_8F26             ; 8E84
    .addr B03C_8F2B             ; 8E86
    .addr B03C_8F32             ; 8E88
    .addr B03C_8F39             ; 8E8A
    .addr B03C_8F3F             ; 8E8C
    .addr B03C_8F44             ; 8E8E
    .addr B03C_8F4A             ; 8E90
    .addr B03C_8F51             ; 8E92
    .addr B03C_8F57             ; 8E94
    .addr B03C_8F5E             ; 8E96
    .addr B03C_8F64             ; 8E98
    .addr B03C_8F6D             ; 8E9A
    .addr B03C_8F72             ; 8E9C
    .addr B03C_8F79             ; 8E9E
    .addr B03C_8F7F             ; 8EA0
    .addr B03C_8F86             ; 8EA2
    .addr B03C_8F8C             ; 8EA4
    .addr B03C_8F92             ; 8EA6
    .addr B03C_8F9B             ; 8EA8
    .addr B03C_8FA3             ; 8EAA
    .addr B03C_8FA9             ; 8EAC
    .addr B03C_8FAE             ; 8EAE
    .addr B03C_8FB4             ; 8EB0
    .addr B03C_8FBB             ; 8EB2
    .addr B03C_8FC2             ; 8EB4
    .addr B03C_8FC8             ; 8EB6
    .addr B03C_8FCF             ; 8EB8
    .addr B03C_8FDE             ; 8EBA
    .addr B03C_8FED             ; 8EBC
    .addr B03C_8FFC             ; 8EBE
    .addr B03C_900B             ; 8EC0
    .addr B03C_9010             ; 8EC2
    .addr B03C_9011             ; 8EC4
    .addr B03C_9021             ; 8EC6
B03C_8EC8:
    .byte $14,$25,$34,$30,$11,$FF
B03C_8ECE:
    .byte $16,$25,$34,$30,$11,$FF
B03C_8ED4:
    .byte $15,$16,$15,$14,$13,$FF
B03C_8EDA:
    .byte $14,$25,$34,$43,$52,$FF
B03C_8EE0:
    .byte $18,$17,$16,$15,$14,$13,$FF
B03C_8EE7:
    .byte $14,$25,$36,$35,$34,$FF
B03C_8EED:
    .byte $17,$28,$37,$30,$12,$FF
B03C_8EF3:
    .byte $17,$16,$15,$14,$13,$FF
B03C_8EF9:
    .byte $14,$15,$16,$15,$14,$13,$FF
B03C_8F00:
    .byte $16,$25,$34,$FF
B03C_8F04:
    .byte $16,$15,$34,$43,$52,$FF
B03C_8F0A:
    .byte $14,$14,$34,$43,$52,$FF
B03C_8F10:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B03C_8F1A:
    .byte $16,$15,$34,$43,$52,$FF
B03C_8F20:
    .byte $1A,$24,$23,$12,$11,$FF
B03C_8F26:
    .byte $19,$25,$34,$43,$FF
B03C_8F2B:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B03C_8F32:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B03C_8F39:
    .byte $16,$15,$24,$33,$43,$FF
B03C_8F3F:
    .byte $17,$15,$14,$43,$FF
B03C_8F44:
    .byte $1B,$16,$25,$34,$43,$FF
B03C_8F4A:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B03C_8F51:
    .byte $19,$16,$25,$34,$43,$FF
B03C_8F57:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B03C_8F5E:
    .byte $16,$16,$15,$14,$13,$FF
B03C_8F64:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B03C_8F6D:
    .byte $18,$35,$24,$13,$FF
B03C_8F72:
    .byte $17,$16,$35,$34,$33,$12,$FF
B03C_8F79:
    .byte $15,$16,$15,$14,$13,$FF
B03C_8F7F:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B03C_8F86:
    .byte $1A,$18,$17,$16,$15,$FF
B03C_8F8C:
    .byte $18,$16,$25,$34,$43,$FF
B03C_8F92:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B03C_8F9B:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B03C_8FA3:
    .byte $16,$15,$24,$33,$42,$FF
B03C_8FA9:
    .byte $14,$25,$34,$43,$FF
B03C_8FAE:
    .byte $15,$27,$16,$15,$14,$FF
B03C_8FB4:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B03C_8FBB:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B03C_8FC2:
    .byte $14,$16,$15,$14,$13,$FF
B03C_8FC8:
    .byte $14,$14,$35,$44,$53,$42,$FF
B03C_8FCF:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B03C_8FDE:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B03C_8FED:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B03C_8FFC:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B03C_900B:
    .byte $FB,$10,$17,$FE,$FF
B03C_9010:
    .byte $FF
B03C_9011:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B03C_9021:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B03C_9030:
; data region $079030-$07909F (table): DMC sample table, 4 bytes ($4010-$4013) per entry, read at $8578 with index sound - $35 (sounds $37 and up) or note + $0584; 28 entries up to the stream data that follows
    .byte $0F
B03C_9031:
    .byte $00
B03C_9032:
    .byte $05
B03C_9033:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B03C_90A0:
; data region $0790A0-$0790BC (sound): three channel-5 (DMC) streams at $90A0, $90A6 and $90B3, each ending $FF, pointed at by the sound headers $8E52-$8E65 (sounds 1-5), the drum sounds that PlayDrumSound ($8CFA) starts for noise-channel notes 0-4 through the drum table at $8DDC (LDA $8DDC,X at $8528); the stream parser reads them when such a drum note plays, which no recording did
    .byte $01,$45,$24,$21,$11,$FF
B03C_90A6:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B03C_90B3:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B03C_90BD:
    .byte $28
; data region $0790BE-$0790EC (table): sound request table: request $05CD (or the game's own request byte) -> sound number, read by LDA $90BD,Y at $8CF3; 48 entries up to the sound pointer table
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06
    .byte $07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16
    .byte $17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B03C_90ED:
; data region $0790ED-$079144 (table): sound pointer table, 44 words up to the first sound header (StartSound takes sounds below $37; LDA $90ED,Y at $8062)
    .byte $00,$00
    .addr B03C_8E52             ; 90EF
    .addr B03C_8E56             ; 90F1
    .addr B03C_8E5A             ; 90F3
    .addr B03C_8E5E             ; 90F5
    .addr B03C_8E62             ; 90F7
    .addr B03C_9522             ; 90F9
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00
    .addr B03C_9145             ; 913D
    .addr B03C_91CE             ; 913F
    .addr B03C_92BD             ; 9141
    .addr B03C_93F7             ; 9143
B03C_9145:
    .byte $02,$00
    .addr B03C_914F             ; 9147
    .byte $01
    .addr B03C_917E             ; 914A
    .byte $02
    .addr B03C_91AE             ; 914D
B03C_914F:
    .byte $E9,$30,$EA,$05,$D8,$B1,$17,$72,$E4,$41,$91,$41,$91,$41,$41,$91
    .byte $41,$91,$E3,$20,$20,$C0,$00,$E4,$B0,$B0,$90,$40,$70,$B0,$C0,$40
    .byte $E3,$50,$40,$20,$00,$E4,$43
; data region $079176-$079178 (sound): the last two notes and the $FF end of channel 0 ($914F) of sound $28 (header $9145), the sound of request 0 (LDA #$00 / STA SndRequest at $C366, request table $90BD); read by the stream parser when the sound plays to its end, which no recording did
    .byte $41,$41,$FF
; data region $079179-$07917D (unused): a loop jump ($FE $FF, back to $914F) and a $FD byte after the $FF that ends channel 0 of sound $28: the driver stops the channel at $FF, so it never reads them
    .byte $FE,$FF
    .addr B03C_914F             ; 917B
    .byte $FD
B03C_917E:
    .byte $EA,$05,$D8,$B1,$17,$72,$E4,$90,$B0,$E3,$00,$20,$41,$00,$40,$C0
    .byte $00,$41,$41,$C1,$50,$50,$40,$40,$20,$20,$00,$E4,$B0,$70,$B0,$E3
    .byte $40,$00,$20,$40,$50,$70,$93
; data region $0791A5-$0791A8 (sound): the last three notes and the $FF end of channel 1 ($917E) of sound $28 (request 0, at $C366); read by the stream parser when the sound plays to its end, which no recording did
    .byte $91,$91,$93,$FF
; data region $0791A9-$0791AD (unused): a loop jump ($FE $FF, back to $917E) and a $FD byte after the $FF that ends channel 1 of sound $28; never read
    .byte $FE,$FF
    .addr B03C_917E             ; 91AB
    .byte $FD
B03C_91AE:
    .byte $EA,$05,$D8,$02,$C1,$E4,$91,$C1,$91,$C1,$91,$C1,$91,$C1,$91,$C1
    .byte $91,$C1,$91,$C1,$91,$91,$C1
; data region $0791C5-$0791C8 (sound): the last three notes and the $FF end of channel 2 ($91AE) of sound $28 (request 0, at $C366); read by the stream parser when the sound plays to its end, which no recording did
    .byte $91,$91,$91,$FF
; data region $0791C9-$0791CD (unused): a loop jump ($FE $FF, back to $91AE) and a $FD byte after the $FF that ends channel 2 of sound $28; never read
    .byte $FE,$FF
    .addr B03C_91AE             ; 91CB
    .byte $FD
B03C_91CE:
; data region $0791CE-$0791D7 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $90ED and read by StartSound $8045
    .byte $02,$00
    .addr B03C_91D8             ; 91D0
    .byte $01
    .addr B03C_923D             ; 91D3
    .byte $02
    .addr B03C_9283             ; 91D6
B03C_91D8:
    .byte $E9,$30,$EA,$03,$D6,$B1,$17,$72,$E2,$00,$E3,$70,$40,$70,$E2,$01
    .byte $E3,$B1,$91,$71,$90,$50,$40,$50,$91,$71,$51,$41,$20,$40,$51,$70
    .byte $90,$B1,$E2,$20,$20,$E3,$B0,$70,$E2,$07,$C3,$E3,$70,$E2,$00,$40
    .byte $E3,$70,$E2,$41,$21,$E3,$40,$20,$40,$20,$40,$90,$E2,$00,$E3,$40
    .byte $E2,$21,$01,$E3,$20,$00,$20,$00,$E4,$B0,$E3,$20,$B0,$20,$E2,$01
    .byte $E3,$B1,$00,$E4,$B0,$E3,$00,$E4,$B0,$E3,$01,$21,$41,$71,$91,$B1
    .byte $FE,$FF
; data region $07923A-$07923C (unused): the loop target ($91D8) of the $FE $FF jump at the end of channel 0 of sound $29 (header $91CE) and the $FD after it; sound $29 is request 1 only (request table $90BD), and the menu requests only 0, $10 and $FE ($C366, $C407, $C4D0, $C3EE, $F89D); the stream is the same as at $12B46E up to this jump
    .addr B03C_91D8             ; 923A
    .byte $FD
B03C_923D:
    .byte $EA,$03,$D6,$B1,$17,$72,$E3,$01,$E4,$71,$E3,$41,$E4,$71,$E3,$41
    .byte $E4,$71,$91,$E3,$01,$51,$01,$51,$01,$21,$21,$41,$41,$71,$71,$01
    .byte $71,$41,$71,$41,$71,$01,$71,$41,$71,$41,$71,$E4,$91,$E3,$01,$91
    .byte $C1,$91,$C1,$E4,$71,$E3,$21,$71,$21,$71,$21,$01,$C1,$01,$C1,$01
    .byte $C1,$FE,$FF
; data region $079280-$079282 (unused): the loop target ($923D) of the jump at the end of channel 1 of sound $29 (never requested, see $923A) and the $FD after it
    .addr B03C_923D             ; 9280
    .byte $FD
B03C_9283:
    .byte $EA,$03,$D6,$02,$E3,$01,$C1,$41,$C1,$41,$C1,$01,$C1,$51,$C1,$51
    .byte $C1,$21,$C1,$71,$C1,$71,$C1,$01,$C1,$01,$C1,$01,$C1,$01,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$21,$C1,$21,$C1,$01
    .byte $C1,$01,$C1,$01,$01,$FE,$FF
; data region $0792BA-$0792BC (unused): the loop target ($9283) of the jump at the end of channel 2 of sound $29 (never requested) and the $FD after it
    .addr B03C_9283             ; 92BA
    .byte $FD
B03C_92BD:
; data region $0792BD-$0792C6 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $90ED and read by StartSound $8045
    .byte $02,$00
    .addr B03C_92C7             ; 92BF
    .byte $01
    .addr B03C_9356             ; 92C2
    .byte $02
    .addr B03C_93AB             ; 92C5
B03C_92C7:
    .byte $E9,$30,$EA,$04,$D6,$B1,$17,$72,$E3,$91,$71,$51,$41,$21,$01,$E4
    .byte $B1,$91,$70,$70,$B0,$E3,$40,$70,$71,$B0,$E2,$40,$E3,$B1,$70,$40
    .byte $E4,$B1,$B0,$E3,$02,$E4,$90,$E3,$01,$41,$91,$E2,$01,$41,$21,$00
    .byte $E3,$91,$E2,$40,$21,$21,$00,$E3,$41,$E2,$00,$E3,$B1,$B1,$90,$01
    .byte $90,$71,$71,$50,$E4,$91,$E3,$50,$41,$41,$20,$40,$50,$E2,$20,$E3
    .byte $00,$20,$40,$E2,$00,$E3,$B0,$E4,$B0,$E3,$90,$E4,$90,$E3,$70,$E4
    .byte $B0,$E3,$01,$20,$40,$50,$E2,$20,$E3,$00,$20,$40,$E2,$00,$E3,$B0
    .byte $E4,$B0,$E3,$90,$E4,$90,$E3,$70,$E4,$B0,$E3,$01,$20,$E2,$20,$40
    .byte $20,$E3,$B0,$B0,$90,$B0,$E2,$01,$C1,$C3,$FE,$FF
; data region $079353-$079355 (unused): the loop target ($92C7) of the jump at the end of channel 0 of sound $2A (header $92BD, request 2 only, never requested) and the $FD after it
    .addr B03C_92C7             ; 9353
    .byte $FD
B03C_9356:
    .byte $EA,$04,$D6,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$21,$01,$21,$41
    .byte $E4,$B1,$E3,$71,$41,$71,$E4,$B1,$E3,$71,$41,$71,$01,$91,$41,$91
    .byte $01,$91,$41,$91,$01,$41,$21,$51,$41,$71,$21,$41,$E4,$91,$E3,$01
    .byte $41,$01,$51,$01,$41,$01,$21,$21,$41,$41,$21,$21,$01,$01,$21,$21
    .byte $01,$01,$E4,$41,$41,$71,$71,$71,$71,$71,$E3,$21,$01,$71,$41,$71
    .byte $FE,$FF
; data region $0793A8-$0793AA (unused): the loop target ($9356) of the jump at the end of channel 1 of sound $2A (never requested) and the $FD after it
    .addr B03C_9356             ; 93A8
    .byte $FD
B03C_93AB:
    .byte $EA,$04,$D6,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$01,$C1,$01,$C1,$01,$C1,$C1,$01,$41,$C1,$21
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$41,$C1,$21,$C1,$01
    .byte $C1,$21,$C1,$21,$C1,$21,$C1,$41,$C1,$E4,$71,$C1,$E3,$21,$C1,$21
    .byte $C1,$41,$C1,$01,$C1,$01,$C1,$FE,$FF
; data region $0793F4-$0793F6 (unused): the loop target ($93AB) of the jump at the end of channel 2 of sound $2A (never requested) and the $FD after it
    .addr B03C_93AB             ; 93F4
    .byte $FD
B03C_93F7:
; data region $0793F7-$079400 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $90ED and read by StartSound $8045
    .byte $02,$00
    .addr B03C_9401             ; 93F9
    .byte $01
    .addr B03C_9477             ; 93FC
    .byte $02
    .addr B03C_94CE             ; 93FF
B03C_9401:
    .byte $E9,$30,$EA,$02,$D7,$B1,$17,$72,$E3,$90,$00,$E4,$B0,$E3,$00,$E4
    .byte $90,$E3,$00,$E4,$B0,$E3,$00,$41,$41,$41,$41,$90,$50,$40,$50,$E4
    .byte $90,$E3,$50,$40,$50,$21,$21,$21,$21,$70,$40,$30,$40,$E4,$B0,$E3
    .byte $40,$30,$40,$B0,$70,$40,$50,$E4,$B0,$E3,$70,$40,$50,$E4,$91,$E3
    .byte $01,$41,$91,$71,$51,$41,$21,$40,$40,$E2,$01,$E3,$41,$B1,$00,$00
    .byte $91,$B1,$71,$E4,$90,$90,$E3,$51,$70,$50,$40,$20,$41,$01,$E4,$91
    .byte $B1,$90,$91,$E3,$50
; data region $079466-$079476 (unused): the last notes of channel 0 ($9401) of sound $2B (header $93F7, request 3 only, never requested), its loop jump back to $9401 and a $FD byte
    .byte $70,$50,$40,$20,$41,$41,$41,$41,$93,$C3,$C3,$C3,$FE,$FF
    .addr B03C_9401             ; 9474
    .byte $FD
B03C_9477:
    .byte $EA,$02,$D7,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$21,$91,$51,$91,$21,$91,$51,$91,$E4,$B1,$E3,$71,$41,$71
    .byte $E4,$B1,$E3,$71,$41,$71,$E4,$91,$E3,$01,$41,$01,$41,$91,$41,$21
    .byte $41,$71,$41,$71,$41,$01,$41,$71,$21,$51,$21,$41,$41,$C1,$41,$C1
    .byte $21,$51
; data region $0794B9-$0794CD (unused): the last notes of channel 1 ($9477) of sound $2B (never requested), its loop jump back to $9477 and a $FD byte
    .byte $41,$71,$01,$41,$01,$41,$E4,$91,$E3,$41,$01,$41,$91,$41,$01,$41
    .byte $FE,$FF
    .addr B03C_9477             ; 94CB
    .byte $FD
B03C_94CE:
    .byte $EA,$02,$D7,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$01,$C1,$01
    .byte $C1,$01,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$41,$C1,$41,$C1,$21,$C1
; data region $079505-$079517 (unused): the last notes of channel 2 ($94CE) of sound $2B (never requested), its loop jump back to $94CE and a $FD byte
    .byte $41,$C1,$01,$C1,$C1,$01,$01,$C1,$41,$C1,$01,$C1,$C1,$41,$FE,$FF
    .addr B03C_94CE             ; 9515
    .byte $FD
; data region $079518-$079521 (unused): a sound header with one channel (channel 4 stream at $951C) and its stream (one note then $FF), the same bytes as Get It Right's sound 6 stream at $9DD1; not in the sound pointer table ($90ED: entry 6 is $9522, the header that follows) and no other word $9518 in the code banks (one hit in data bank 03B)
    .byte $00,$04,$1C,$95,$0F,$10,$AA,$F0,$EF,$FF
B03C_9522:
    .byte $00,$04
    .addr B03C_9526             ; 9524
B03C_9526:
    .incbin "baserom.bin", $079526, $0ADA   ; 0% read by CPU
