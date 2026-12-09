; Leap -- bank $095, file $12A000-$12BFFF, CPU $8000-$9FFF
; code 3331 bytes, CPU data 1707, graphics 0, untouched 4461
.segment "BANK_095"

    .byte $0A
StopAllSounds:
; clears the six channel priorities $0C19-$0C1E and $0C7C, then SilenceSoundChannels
    LDA #$00                    ; 8001
    STX $94                     ; 8003
    TAX                         ; 8005
B095_8006:
    STA $0C19,X                 ; 8006
    INX                         ; 8009
    CPX #$06                    ; 800A
    BCC B095_8006               ; 800C
    STA $0C7C                   ; 800E
    LDX $94                     ; 8011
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
    STA $0C70                   ; 8045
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
    STX $96                     ; 8059
    STY $97                     ; 805B
    LDA $0C70                   ; 805D
    ASL A                       ; 8060
    TAY                         ; 8061
    LDA B095_90CC,Y             ; 8062
    STA $9A                     ; 8065
    INY                         ; 8067
    LDA B095_90CC,Y             ; 8068
    STA $9B                     ; 806B
    LDY #$00                    ; 806D
    LDA ($9A),Y                 ; 806F
    STA $9C                     ; 8071
B095_8073:
    INY                         ; 8073
    LDA ($9A),Y                 ; 8074
    TAX                         ; 8076
    LDA $0C70                   ; 8077
    CMP $0C19,X                 ; 807A
    BCS B095_8084               ; 807D
    INY                         ; 807F
    INY                         ; 8080
    JMP B095_80EA               ; 8081
B095_8084:
    INY                         ; 8084
    LDA ($9A),Y                 ; 8085
    STA $0C37,X                 ; 8087
    STA $98                     ; 808A
    INY                         ; 808C
    LDA ($9A),Y                 ; 808D
    STA $0C3D,X                 ; 808F
    STA $99                     ; 8092
    LDA #$00                    ; 8094
    STA $0C2B,X                 ; 8096
    LDA #$01                    ; 8099
    STA $0C13,X                 ; 809B
    CPX #$03                    ; 809E
    BEQ B095_80CE               ; 80A0
    LDA #$F8                    ; 80A2
    STA $0C67,X                 ; 80A4
    CPX #$05                    ; 80A7
    BEQ B095_80CE               ; 80A9
    LDA #$00                    ; 80AB
    STA $0C84,X                 ; 80AD
    STA $0C7F,X                 ; 80B0
    STA $0C98,X                 ; 80B3
    CPX #$04                    ; 80B6
    BEQ B095_80CE               ; 80B8
    STA $0CA0,X                 ; 80BA
    CPX #$02                    ; 80BD
    BEQ B095_80CE               ; 80BF
    STA $0CCB,X                 ; 80C1
    LDA #$01                    ; 80C4
    STA $0CBF,X                 ; 80C6
    LDA #$80                    ; 80C9
    STA $0CCD,X                 ; 80CB
B095_80CE:
    STY $94                     ; 80CE
    LDY #$00                    ; 80D0
    LDA ($98),Y                 ; 80D2
    INY                         ; 80D4
    CMP #$10                    ; 80D5
    BCC B095_80DE               ; 80D7
    CPX #$04                    ; 80D9
    BEQ B095_80DE               ; 80DB
    DEY                         ; 80DD
B095_80DE:
    TYA                         ; 80DE
    STA $0C25,X                 ; 80DF
    LDY $94                     ; 80E2
    LDA $0C70                   ; 80E4
    STA $0C19,X                 ; 80E7
B095_80EA:
    DEC $9C                     ; 80EA
    BMI B095_80F1               ; 80EC
    JMP B095_8073               ; 80EE
B095_80F1:
    LDX $96                     ; 80F1
    LDY $97                     ; 80F3
    RTS                         ; 80F5
ApplySoundMute:
; sound driver, called when the mute request differs from the mute flag (CMP at $815B): A nonzero -> JMP $8013 (silence the APU); zero -> RestoreChannelVolume-style rewrite of channel 0 (JSR $811C, X = Y = 0) if channel 0 has a sound and channel 4 none; stores A in the channel register-offset byte, not in the mute flag
    .byte $8D,$6F,$0C,$C9,$00,$F0,$03,$4C,$13,$80,$AD,$1D,$0C,$D0,$0C,$AD
    .byte $19,$0C,$F0,$07,$A2,$00,$A0,$00,$20,$1C,$81,$60
B095_8112:
    LDA #$30                    ; 8112
    STA SQ1_VOL,X               ; 8114
    JSR ApuWriteDelay           ; 8117
    BNE B095_812E               ; 811A
RestoreChannelVolume:
; writes volume $30 if the channel is resting or muted ($0C25,X & $41, $0C7B), else RefreshChannelVolume
    LDA $0C25,X                 ; 811C
    AND #$41                    ; 811F
    ORA $0C7B                   ; 8121
    BNE B095_8112               ; 8124
    LDA $0C6D,X                 ; 8126
    JSR RefreshChannelVolume    ; 8129
    LDX #$00                    ; 812C
B095_812E:
    LDA $0CBB,X                 ; 812E
    STA SQ1_LO,Y                ; 8131
    JSR ApuWriteDelay           ; 8134
    LDA $0C67,X                 ; 8137
    ORA #$08                    ; 813A
    STA SQ1_HI,Y                ; 813C
    JMP ApuWriteDelay           ; 813F
; library code that never runs (static decode, see tools/libcode.py)
    LDA $0C7C                   ; 8142
    BEQ B095_8158               ; 8145
    INC $0C82                   ; 8147
    LDA $0C82                   ; 814A
    CMP $0C7C                   ; 814D
    BNE B095_8158               ; 8150
    LDA #$00                    ; 8152
    STA $0C82                   ; 8154
    RTS                         ; 8157
B095_8158:
    LDA $0C12                   ; 8158
    CMP $0C7B                   ; 815B
    BEQ UpdateSoundChannels     ; 815E
    JSR ApplySoundMute          ; 8160
UpdateSoundChannels:
; loops X over six channels (register offset from $8DC7) and runs UpdateSoundChannel for each active one ($0C19,X != 0)
    LDX #$00                    ; 8163
    LDY #$00                    ; 8165
B095_8167:
    STX $0C6A                   ; 8167
    STY $0C6F                   ; 816A
    LDA $0C19,X                 ; 816D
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
    LDA $0C7B                   ; 8185
    BEQ B095_8191               ; 8188
    LDA $0C19,X                 ; 818A
    CMP #$27                    ; 818D
    BNE B095_8181               ; 818F
B095_8191:
    DEC $0C13,X                 ; 8191
    BNE B095_81A8               ; 8194
    LDY #$00                    ; 8196
    LDA $0C37,X                 ; 8198
    STA $92                     ; 819B
    LDA $0C3D,X                 ; 819D
    STA $93                     ; 81A0
    LDA $0C25,X                 ; 81A2
    JMP RunSoundStream          ; 81A5
B095_81A8:
    CPX #$02                    ; 81A8
    BEQ B095_821D               ; 81AA
    BCS B095_8181               ; 81AC
    LDA $0C25,X                 ; 81AE
    AND #$41                    ; 81B1
    BNE B095_8181               ; 81B3
    LDA $0CCD,X                 ; 81B5
    BMI B095_81DE               ; 81B8
    LDA $0C1F,X                 ; 81BA
    STA $94                     ; 81BD
    LDA $0CCD,X                 ; 81BF
    AND #$10                    ; 81C2
    BEQ B095_81CB               ; 81C4
    LDA $94                     ; 81C6
    ASL A                       ; 81C8
    STA $94                     ; 81C9
B095_81CB:
    LDA $0C13,X                 ; 81CB
B095_81CE:
    SEC                         ; 81CE
    SBC $94                     ; 81CF
    BEQ B095_820D               ; 81D1
    BCS B095_81CE               ; 81D3
B095_81D5:
    LDA $0C25,X                 ; 81D5
    AND #$06                    ; 81D8
    CMP #$06                    ; 81DA
    BEQ B095_81ED               ; 81DC
B095_81DE:
    LDA $0C84,X                 ; 81DE
    AND #$10                    ; 81E1
    BEQ B095_81ED               ; 81E3
    DEC $0CBF,X                 ; 81E5
    BNE B095_81ED               ; 81E8
    INC $0CBF,X                 ; 81EA
B095_81ED:
    DEC $0CAB,X                 ; 81ED
    BNE B095_820C               ; 81F0
    INC $0CAB,X                 ; 81F2
    JSR CheckNoteRelease        ; 81F5
    LDA $0C25,X                 ; 81F8
    AND #$06                    ; 81FB
    TAY                         ; 81FD
    LDA B095_8DCD,Y             ; 81FE
    STA $94                     ; 8201
    INY                         ; 8203
    LDA B095_8DCD,Y             ; 8204
    STA $95                     ; 8207
    JMP ($0094)                 ; 8209
B095_820C:
    RTS                         ; 820C
B095_820D:
    LDA $0CA3,X                 ; 820D
    STA $9E                     ; 8210
    LDA $0CA6,X                 ; 8212
    STA $9F                     ; 8215
    JSR StorePeriodHistory      ; 8217
    JMP B095_81D5               ; 821A
B095_821D:
    INC $0C76                   ; 821D
    LDA $0C76                   ; 8220
    AND #$40                    ; 8223
    BNE B095_8248               ; 8225
    LDA $0C76                   ; 8227
    AND #$0F                    ; 822A
    BNE B095_8248               ; 822C
    LDA $0C73,X                 ; 822E
    BEQ B095_8248               ; 8231
    CMP #$80                    ; 8233
    BCS B095_8248               ; 8235
    LDA $0C9B                   ; 8237
    SEC                         ; 823A
    SBC #$40                    ; 823B
    BCC B095_8248               ; 823D
    STA $0C9B                   ; 823F
    .byte $8D,$08,$40,$20,$AB,$8C
B095_8248:
    RTS                         ; 8248
StepVolumeEnvelope:
; reads envelope table $8E45 (index $0CA9,X, position $0CAD,X) and writes the volume
    LDA $0CA9,X                 ; 8249
    ASL A                       ; 824C
    TAY                         ; 824D
    LDA B095_8E45,Y             ; 824E
    STA $94                     ; 8251
    INY                         ; 8253
    LDA B095_8E45,Y             ; 8254
    STA $95                     ; 8257
B095_8259:
    LDA $0CAD,X                 ; 8259
    TAY                         ; 825C
    LDA ($94),Y                 ; 825D
    CMP #$FB                    ; 825F
    BCS B095_82BE               ; 8261
    CMP #$10                    ; 8263
    BCC B095_826E               ; 8265
    LSR A                       ; 8267
    LSR A                       ; 8268
    LSR A                       ; 8269
    LSR A                       ; 826A
    STA $0CAB,X                 ; 826B
B095_826E:
    INC $0CAD,X                 ; 826E
    LDA ($94),Y                 ; 8271
    AND #$0F                    ; 8273
    BEQ SetChannelVolume        ; 8275
    SEC                         ; 8277
    SBC $0CD1,X                 ; 8278
    BCC B095_8281               ; 827B
    BEQ B095_8281               ; 827D
    BNE SetChannelVolume        ; 827F
B095_8281:
    LDA #$01                    ; 8281
SetChannelVolume:
; stores A in the channel volume $0C6D,X, then RefreshChannelVolume
    STA $0C6D,X                 ; 8283
RefreshChannelVolume:
; volume $0C6D,X less $0C7F,X, ORed with duty $0C79,X, written to $4000,X unless the channel is taken over
    ORA $0C6D,X                 ; 8286
    BEQ B095_8293               ; 8289
    SEC                         ; 828B
    SBC $0C7F,X                 ; 828C
    BCC B095_82B0               ; 828F
    BEQ B095_82B0               ; 8291
B095_8293:
    STA $94                     ; 8293
    LDA $0C84,X                 ; 8295
    AND #$20                    ; 8298
    BNE B095_82B4               ; 829A
    LDA $94                     ; 829C
    ORA $0C79,X                 ; 829E
B095_82A1:
    JSR GetChannelRegOffset     ; 82A1
    BCS B095_82AC               ; 82A4
    STA SQ1_VOL,X               ; 82A6
    JSR ApuWriteDelay           ; 82A9
B095_82AC:
    LDX $0C6A                   ; 82AC
    RTS                         ; 82AF
B095_82B0:
    LDA #$01                    ; 82B0
    BNE B095_8293               ; 82B2
B095_82B4:
    LDA $0CCB,X                 ; 82B4
    AND #$F0                    ; 82B7
    ORA $94                     ; 82B9
    JMP B095_82A1               ; 82BB
B095_82BE:
    CMP #$FE                    ; 82BE
    BEQ B095_82D0               ; 82C0
    BCS B095_8343               ; 82C2
    INC $0CAD,X                 ; 82C4
    LDA $0CAD,X                 ; 82C7
    STA $0CB1,X                 ; 82CA
    JMP B095_8259               ; 82CD
B095_82D0:
    INY                         ; 82D0
    INC $0CAF,X                 ; 82D1
    LDA ($94),Y                 ; 82D4
    CMP $0CAF,X                 ; 82D6
    BNE B095_82EC               ; 82D9
    LDA #$00                    ; 82DB
    STA $0CAF,X                 ; 82DD
    STA $0CB1,X                 ; 82E0
    INC $0CAD,X                 ; 82E3
    INC $0CAD,X                 ; 82E6
    JMP B095_8259               ; 82E9
B095_82EC:
    LDA $0CB1,X                 ; 82EC
    STA $0CAD,X                 ; 82EF
    JMP B095_8259               ; 82F2
    .byte $DE,$AD,$0C,$30,$49,$DE,$6D,$0C,$30,$06,$BD,$6D,$0C,$4C,$83,$82
    .byte $FE,$6D,$0C,$60
    LDA $0C25,X                 ; 8309
    AND #$02                    ; 830C
    BNE B095_835A               ; 830E
CheckNoteRelease:
; when the note time left $0C13,X drops below $0CB3,X sets bits 1-2 of $0C25,X
    LDA $0C25,X                 ; 8310
    AND #$06                    ; 8313
    CMP #$06                    ; 8315
    BEQ B095_834D               ; 8317
    LDA $0C13,X                 ; 8319
    CMP $0CB3,X                 ; 831C
    BCS B095_834D               ; 831F
    LDA $0C25,X                 ; 8321
    ORA #$06                    ; 8324
    STA $0C25,X                 ; 8326
    LDA $0CCB,X                 ; 8329
    AND #$0C                    ; 832C
    BNE B095_834E               ; 832E
    JMP SetAltDutyFlagFromBit1  ; 8330
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel's mode byte when bit 1 of its release setting is set
    LDA $0CCB,X                 ; 8333
    AND #$02                    ; 8336
    BEQ B095_8342               ; 8338
    LDA $0C84,X                 ; 833A
    ORA #$20                    ; 833D
    STA $0C84,X                 ; 833F
B095_8342:
    RTS                         ; 8342
B095_8343:
    LDA $0C25,X                 ; 8343
    ORA #$04                    ; 8346
    AND #$FD                    ; 8348
    STA $0C25,X                 ; 834A
B095_834D:
    RTS                         ; 834D
B095_834E:
    LSR A                       ; 834E
    LSR A                       ; 834F
    STA $94                     ; 8350
    JSR SetAltDutyFlagFromBit1  ; 8352
    LDA $94                     ; 8355
    JMP SetChannelVolume        ; 8357
B095_835A:
    LDA $0CCD,X                 ; 835A
    BMI B095_8389               ; 835D
    STY $94                     ; 835F
    LDA $0CCD,X                 ; 8361
    AND #$0F                    ; 8364
    STA $96                     ; 8366
    LDA $0CCF,X                 ; 8368
    SEC                         ; 836B
    SBC #$01                    ; 836C
    AND #$03                    ; 836E
    SEC                         ; 8370
    SBC $96                     ; 8371
    AND #$03                    ; 8373
    CPX #$01                    ; 8375
    BNE B095_837B               ; 8377
    ORA #$04                    ; 8379
B095_837B:
    TAY                         ; 837B
    LDA $0CD3,Y                 ; 837C
    STA $9E                     ; 837F
    LDA $0CDB,Y                 ; 8381
    STA $9F                     ; 8384
    JSR ForceWriteChannelPeriod ; 8386
B095_8389:
    LDA $0CCB,X                 ; 8389
    AND #$0C                    ; 838C
    BNE B095_834D               ; 838E
    LDA $0CA9,X                 ; 8390
    BMI B095_83BA               ; 8393
    LDA $0CAD,X                 ; 8395
    BMI B095_83BA               ; 8398
    DEC $0CB9,X                 ; 839A
    BEQ B095_83A2               ; 839D
    JMP StepVolumeEnvelope      ; 839F
B095_83A2:
    INC $0CD1,X                 ; 83A2
    LDA $0CD1,X                 ; 83A5
    CMP #$10                    ; 83A8
    BCC B095_83B1               ; 83AA
    LDA #$0F                    ; 83AC
    STA $0CD1,X                 ; 83AE
B095_83B1:
    LDA $0CB7,X                 ; 83B1
    STA $0CB9,X                 ; 83B4
    JMP StepVolumeEnvelope      ; 83B7
B095_83BA:
    DEC $0CB9,X                 ; 83BA
    BNE B095_834D               ; 83BD
    LDA $0CB7,X                 ; 83BF
    STA $0CB9,X                 ; 83C2
    DEC $0C6D,X                 ; 83C5
    BMI B095_83D3               ; 83C8
    LDA #$01                    ; 83CA
    CMP $0C6D,X                 ; 83CC
    BEQ B095_83D3               ; 83CF
    BCS B095_83D9               ; 83D1
B095_83D3:
    LDA $0C6D,X                 ; 83D3
    JMP RefreshChannelVolume    ; 83D6
B095_83D9:
    INC $0C6D,X                 ; 83D9
    RTS                         ; 83DC
StepPitchEnvelope:
; sound driver: next entry of the channel's pitch envelope (same table and loop codes as the volume one); low nibble 0-7 adds, 8-15 subtracts a scaled step from the base period
    LDA $0CC3,X                 ; 83DD
    ASL A                       ; 83E0
    TAY                         ; 83E1
    LDA B095_8E45,Y             ; 83E2
    STA $94                     ; 83E5
    INY                         ; 83E7
    LDA B095_8E45,Y             ; 83E8
    STA $95                     ; 83EB
    LDA $0CC5,X                 ; 83ED
    TAY                         ; 83F0
    LDA ($94),Y                 ; 83F1
    CMP #$FB                    ; 83F3
    BCS B095_8469               ; 83F5
    CMP #$10                    ; 83F7
    BCC B095_8402               ; 83F9
    LSR A                       ; 83FB
    LSR A                       ; 83FC
    LSR A                       ; 83FD
    LSR A                       ; 83FE
    STA $0CBF,X                 ; 83FF
B095_8402:
    INC $0CC5,X                 ; 8402
    LDA ($94),Y                 ; 8405
    AND #$0F                    ; 8407
    STA $94                     ; 8409
    CMP #$08                    ; 840B
    BCS B095_8416               ; 840D
    JSR ScalePitchStep          ; 840F
    JSR AddPitchStep            ; 8412
    RTS                         ; 8415
B095_8416:
    LDA #$10                    ; 8416
    SEC                         ; 8418
    SBC $94                     ; 8419
    STA $94                     ; 841B
    JSR ScalePitchStep          ; 841D
    JSR SubtractPitchStep       ; 8420
    RTS                         ; 8423
ScalePitchStep:
; sound driver: the step in the temp byte times the channel's pitch multiplier (repeated addition)
    LDA $0CC1,X                 ; 8424
    TAX                         ; 8427
    LDA $94                     ; 8428
B095_842A:
    DEX                         ; 842A
    BEQ B095_8433               ; 842B
    CLC                         ; 842D
    ADC $94                     ; 842E
    JMP B095_842A               ; 8430
B095_8433:
    LDX $0C6A                   ; 8433
    STA $94                     ; 8436
    RTS                         ; 8438
AddPitchStep:
; sound driver: period temp = channel base period + A (16-bit)
    CLC                         ; 8439
    ADC $0CA3,X                 ; 843A
    STA $9E                     ; 843D
    BCC B095_8449               ; 843F
    LDA $0CA6,X                 ; 8441
    STA $9F                     ; 8444
    INC $9F                     ; 8446
    RTS                         ; 8448
B095_8449:
    LDA $0CA6,X                 ; 8449
    STA $9F                     ; 844C
    RTS                         ; 844E
SubtractPitchStep:
; sound driver: period temp = channel base period - step (16-bit)
    LDA $0CA3,X                 ; 844F
    SEC                         ; 8452
    SBC $94                     ; 8453
    BCS B095_8461               ; 8455
    STA $9E                     ; 8457
    LDA $0CA6,X                 ; 8459
    STA $9F                     ; 845C
    DEC $9F                     ; 845E
    RTS                         ; 8460
B095_8461:
    STA $9E                     ; 8461
    LDA $0CA6,X                 ; 8463
    STA $9F                     ; 8466
    RTS                         ; 8468
B095_8469:
    CMP #$FE                    ; 8469
    BEQ B095_847B               ; 846B
    BCS B095_84A0               ; 846D
    INC $0CC5,X                 ; 846F
    LDA $0CC5,X                 ; 8472
    STA $0CC7,X                 ; 8475
    JMP StepPitchEnvelope       ; 8478
B095_847B:
    INY                         ; 847B
    INC $0CC9,X                 ; 847C
    LDA ($94),Y                 ; 847F
    CMP $0CC9,X                 ; 8481
    BNE B095_8497               ; 8484
    LDA #$00                    ; 8486
    STA $0CC9,X                 ; 8488
    STA $0CC7,X                 ; 848B
    INC $0CC5,X                 ; 848E
    INC $0CC5,X                 ; 8491
    JMP StepPitchEnvelope       ; 8494
B095_8497:
    LDA $0CC7,X                 ; 8497
    STA $0CC5,X                 ; 849A
    JMP StepPitchEnvelope       ; 849D
B095_84A0:
    LDA #$FF                    ; 84A0
    STA $0CBF,X                 ; 84A2
    RTS                         ; 84A5
RunSoundStream:
; sound driver: bit 0 of the channel flags (in A) picks ParseCommandsFormat1 or ParseCommandsFormat0
    LSR A                       ; 84A6
    BCC ParseCommandsFormat0    ; 84A7
    JMP ParseCommandsFormat1    ; 84A9
ParseCommandsFormat0:
; sound driver: channel data with flag bit 0 clear: $C0-$FF commands through a jump table, other bytes are notes (StartNote); channel 3 has its own $Dx/$Ex/$Fx set
    LDA $0C6A                   ; 84AC
    CMP #$03                    ; 84AF
    BEQ B095_84D9               ; 84B1
    LDA ($92),Y                 ; 84B3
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
    STA $94                     ; 84C7
    INX                         ; 84C9
    LDA B095_8DE1,X             ; 84CA
    STA $95                     ; 84CD
    LDX $0C6A                   ; 84CF
    LDA ($92),Y                 ; 84D2
    AND #$0F                    ; 84D4
    JMP ($0094)                 ; 84D6
B095_84D9:
    LDA ($92),Y                 ; 84D9
    AND #$F0                    ; 84DB
    CMP #$F0                    ; 84DD
    BNE B095_84EF               ; 84DF
    LDA ($92),Y                 ; 84E1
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
    LDA ($92),Y                 ; 84FA
    AND #$0F                    ; 84FC
    STA $0C1F,X                 ; 84FE
    LDA $0C25,X                 ; 8501
    AND #$7F                    ; 8504
    STA $0C25,X                 ; 8506
    INY                         ; 8509
    JMP B095_84D9               ; 850A
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA ($92),Y                 ; 850D
    LSR A                       ; 850F
    .byte $4A,$4A,$4A,$C9,$0F,$D0,$06,$A9,$0F,$8D,$15,$40,$60,$C9,$0C,$D0
    .byte $01,$60,$AA,$AD,$28,$0C,$30,$38,$BD,$BB,$8D,$AE,$6A,$0C,$C9,$37
    .byte $B0,$35,$4C,$FA,$8C
B095_8535:
    LDA $0C25,X                 ; 8535
    ORA #$80                    ; 8538
    STA $0C25,X                 ; 853A
    LDA ($92),Y                 ; 853D
    AND #$0F                    ; 853F
    CMP #$04                    ; 8541
    BNE B095_854E               ; 8543
    LDA #$03                    ; 8545
    STA $0C96                   ; 8547
B095_854A:
    INY                         ; 854A
    JMP B095_84D9               ; 854B
B095_854E:
    CMP #$03                    ; 854E
    BNE B095_8557               ; 8550
    LDA #$0F                    ; 8552
    STA $0C96                   ; 8554
B095_8557:
    BNE B095_854A               ; 8557
    LDA #$1B                    ; 8559
    STA $0C96                   ; 855B
    BNE B095_854A               ; 855E
    TXA                         ; 8560
    CLC                         ; 8561
    ADC $0C96                   ; 8562
    BNE B095_8570               ; 8565
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 8567
    SBC #$35                    ; 8568
    STA $0C70                   ; 856A
    LDA $0C70                   ; 856D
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
    LDA ($92),Y                 ; 8598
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
    LDA ($92),Y                 ; 85AE
    BNE B095_85B6               ; 85B0
B095_85B2:
    CPX #$05                    ; 85B2
    BEQ B095_85B6               ; 85B4
B095_85B6:
    AND #$F0                    ; 85B6
    CMP #$00                    ; 85B8
    BNE B095_862F               ; 85BA
    LDA ($92),Y                 ; 85BC
    AND #$0F                    ; 85BE
    BNE B095_85C5               ; 85C0
    JMP B095_862F               ; 85C2
B095_85C5:
    STA $0C1F,X                 ; 85C5
    LDA $0C25,X                 ; 85C8
    AND #$F9                    ; 85CB
    STA $0C25,X                 ; 85CD
    INY                         ; 85D0
    LDA ($92),Y                 ; 85D1
    CPX #$02                    ; 85D3
    BEQ B095_861D               ; 85D5
    CPX #$05                    ; 85D7
    BNE B095_85E3               ; 85D9
    LDA #$30                    ; 85DB
    STA $0C79,X                 ; 85DD
    JMP B095_8627               ; 85E0
B095_85E3:
    STA $0C79,X                 ; 85E3
    INY                         ; 85E6
    LDA ($92),Y                 ; 85E7
    CMP #$88                    ; 85E9
    BEQ B095_8610               ; 85EB
    LDA $0C25,X                 ; 85ED
    ORA #$80                    ; 85F0
    STA $0C25,X                 ; 85F2
    LDA ($92),Y                 ; 85F5
B095_85F7:
    CPX #$04                    ; 85F7
    BNE B095_85FE               ; 85F9
    STA $0C8C                   ; 85FB
B095_85FE:
    JSR GetChannelRegOffset     ; 85FE
    BCS B095_8609               ; 8601
    STA SQ1_SWEEP,X             ; 8603
    JSR ApuWriteDelay           ; 8606
B095_8609:
    LDX $0C6A                   ; 8609
    INY                         ; 860C
B095_860D:
    JMP ParseCommandsFormat1    ; 860D
B095_8610:
    LDA $0C25,X                 ; 8610
    AND #$7F                    ; 8613
    STA $0C25,X                 ; 8615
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
    LDA ($92),Y                 ; 8633
    CMP #$10                    ; 8635
    BNE B095_863A               ; 8637
    INY                         ; 8639
B095_863A:
    LDA $0C1F,X                 ; 863A
    STA $0C13,X                 ; 863D
    LDA ($92),Y                 ; 8640
    CPX #$02                    ; 8642
    BEQ B095_8669               ; 8644
    LSR A                       ; 8646
    LSR A                       ; 8647
    LSR A                       ; 8648
    LSR A                       ; 8649
    STA $0C73,X                 ; 864A
    CPX #$05                    ; 864D
    BEQ B095_865B               ; 864F
    LDA $0C79,X                 ; 8651
    AND #$10                    ; 8654
    BEQ B095_8685               ; 8656
    LDA $0C73,X                 ; 8658
B095_865B:
    ORA $0C79,X                 ; 865B
B095_865E:
    JSR GetChannelRegOffset     ; 865E
    BCS B095_8669               ; 8661
    STA SQ1_VOL,X               ; 8663
    JSR ApuWriteDelay           ; 8666
B095_8669:
    LDX $0C6A                   ; 8669
    LDA ($92),Y                 ; 866C
    AND #$0F                    ; 866E
    CPX #$05                    ; 8670
    BEQ B095_867D               ; 8672
    STA $9F                     ; 8674
    LDA ($92),Y                 ; 8676
    BEQ B095_867D               ; 8678
    INY                         ; 867A
    LDA ($92),Y                 ; 867B
B095_867D:
    STA $9E                     ; 867D
    JSR WriteChannelPeriod      ; 867F
    JMP AdvanceChannelPointer   ; 8682
B095_8685:
    LDA $0C79,X                 ; 8685
    JMP B095_865E               ; 8688
StartTriangleNote:
; sound driver: triangle linear counter from the command's low nibble times the channel setting (capped) to $4008, then SetNotePeriod
    LDA ($92),Y                 ; 868B
    AND #$0F                    ; 868D
    TAX                         ; 868F
    INX                         ; 8690
    LDA #$00                    ; 8691
    STA $0C76                   ; 8693
    LDA $0C75                   ; 8696
    STA $94                     ; 8699
    BEQ B095_86B4               ; 869B
    CMP #$80                    ; 869D
    BCS B095_86CB               ; 869F
    INC $94                     ; 86A1
    LDA $94                     ; 86A3
B095_86A5:
    DEX                         ; 86A5
    BEQ B095_86B0               ; 86A6
    CLC                         ; 86A8
    ADC $94                     ; 86A9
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
    STA $0C9B                   ; 86BC
    LDX $0C6A                   ; 86BF
    LDA $0C84,X                 ; 86C2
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
    STA $0CAB,X                 ; 86D3
    LDA $0C73,X                 ; 86D6
    JSR SetChannelVolume        ; 86D9
    LDA $0CA9,X                 ; 86DC
    AND #$0F                    ; 86DF
    STA $0CAD,X                 ; 86E1
    LDA $0C25,X                 ; 86E4
    AND #$BB                    ; 86E7
    ORA #$02                    ; 86E9
    STA $0C25,X                 ; 86EB
    LDA $0C84,X                 ; 86EE
    AND #$DF                    ; 86F1
    STA $0C84,X                 ; 86F3
    JMP SetNotePeriod           ; 86F6
SetAltDutyFlagFromBit0:
; sound driver: clears bit 5 of the channel's mode byte and sets it again when bit 0 of its release setting is set
    LDA $0C84,X                 ; 86F9
    AND #$DF                    ; 86FC
    STA $0C84,X                 ; 86FE
    LDA $0CCB,X                 ; 8701
    LSR A                       ; 8704
    BCC B095_870F               ; 8705
    LDA $0C84,X                 ; 8707
    ORA #$20                    ; 870A
    STA $0C84,X                 ; 870C
B095_870F:
    RTS                         ; 870F
B095_8710:
    AND #$7F                    ; 8710
    STA $96                     ; 8712
    TXA                         ; 8714
    SEC                         ; 8715
    SBC $96                     ; 8716
    BCS B095_8782               ; 8718
    SEC                         ; 871A
    SBC #$E8                    ; 871B
    TAX                         ; 871D
    LDA B095_8DE9,X             ; 871E
    STA $9E                     ; 8721
    INX                         ; 8723
    LDA B095_8DE9,X             ; 8724
    STA $9F                     ; 8727
    JMP B095_878E               ; 8729
StartNote:
; sound driver: note byte: SetNoteLengthFromCommand; StartTriangleNote for channel 2, else restart the volume envelope; then SetNotePeriod
    JSR SetNoteLengthFromStream ; 872C
    CPX #$02                    ; 872F
    BNE B095_8736               ; 8731
    JMP StartTriangleNote       ; 8733
B095_8736:
    JSR SetAltDutyFlagFromBit0  ; 8736
    LDA $0CA9,X                 ; 8739
    BMI B095_86D1               ; 873C
    LDA #$00                    ; 873E
    STA $0CD1,X                 ; 8740
    STA $0CAD,X                 ; 8743
    STA $0CB1,X                 ; 8746
    STA $0CAF,X                 ; 8749
    STA $0CAB,X                 ; 874C
    INC $0CAB,X                 ; 874F
    STY $96                     ; 8752
    JSR StepVolumeEnvelope      ; 8754
    LDY $96                     ; 8757
    LDA $0C25,X                 ; 8759
    AND #$B9                    ; 875C
    STA $0C25,X                 ; 875E
    LDA $0C84,X                 ; 8761
    AND #$DF                    ; 8764
    STA $0C84,X                 ; 8766
SetNotePeriod:
; sound driver: high nibble of the note byte (+ transpose) indexes the period table, shifted right for the octave; kept as base period, pitch envelope, WriteChannelPeriod, SetTrackPointerAfterY
    LDA ($92),Y                 ; 8769
    AND #$F0                    ; 876B
    LSR A                       ; 876D
    LSR A                       ; 876E
    LSR A                       ; 876F
    TAX                         ; 8770
    TYA                         ; 8771
    PHA                         ; 8772
    LDY $0C6A                   ; 8773
    LDA $0CA0,Y                 ; 8776
    BEQ B095_8783               ; 8779
    BMI B095_8710               ; 877B
    TXA                         ; 877D
    CLC                         ; 877E
    ADC $0CA0,Y                 ; 877F
B095_8782:
    TAX                         ; 8782
B095_8783:
    LDA B095_8E01,X             ; 8783
    STA $9E                     ; 8786
    INX                         ; 8788
    LDA B095_8E01,X             ; 8789
    STA $9F                     ; 878C
B095_878E:
    PLA                         ; 878E
    TAY                         ; 878F
    LDX $0C6A                   ; 8790
    LDA $0C9D,X                 ; 8793
    TAX                         ; 8796
B095_8797:
    CPX #$05                    ; 8797
    BEQ B095_87A2               ; 8799
    LSR $9F                     ; 879B
    ROR $9E                     ; 879D
    INX                         ; 879F
    BNE B095_8797               ; 87A0
B095_87A2:
    LDX $0C6A                   ; 87A2
    LDA $9E                     ; 87A5
    STA $0CA3,X                 ; 87A7
    LDA $9F                     ; 87AA
    STA $0CA6,X                 ; 87AC
    CPX #$02                    ; 87AF
    BEQ B095_87CE               ; 87B1
    LDA $0CCD,X                 ; 87B3
    BMI B095_87BB               ; 87B6
    JSR StorePeriodHistory      ; 87B8
B095_87BB:
    LDA $0C84,X                 ; 87BB
    AND #$10                    ; 87BE
    BEQ B095_87CE               ; 87C0
    LDA $0CBD,X                 ; 87C2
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
    LDA $0C84,X                 ; 87DF
    AND #$10                    ; 87E2
    BEQ B095_87EE               ; 87E4
    LDA $0CBF,X                 ; 87E6
    CMP #$FF                    ; 87E9
    BNE B095_87EE               ; 87EB
    RTS                         ; 87ED
B095_87EE:
    LDA $9F                     ; 87EE
    CMP $0C67,X                 ; 87F0
    BNE B095_8807               ; 87F3
    LDA $0C25,X                 ; 87F5
    AND #$81                    ; 87F8
    CMP #$81                    ; 87FA
    BEQ ForceWriteChannelPeriod ; 87FC
    LDA $0C79,X                 ; 87FE
    AND #$10                    ; 8801
    BNE B095_8817               ; 8803
ForceWriteChannelPeriod:
; sound driver: second half of WriteChannelPeriod without the unchanged-high-byte test; called with a period taken from the period history
    LDA $9F                     ; 8805
B095_8807:
    STA $0C67,X                 ; 8807
    ORA #$08                    ; 880A
    JSR GetChannelRegOffset     ; 880C
    BCS B095_8817               ; 880F
    STA SQ1_HI,X                ; 8811
    JSR ApuWriteDelay           ; 8814
B095_8817:
    LDA $9E                     ; 8817
    LDX $0C6A                   ; 8819
    CPX #$02                    ; 881C
    BCS B095_8823               ; 881E
    STA $0CBB,X                 ; 8820
B095_8823:
    JSR GetChannelRegOffset     ; 8823
    BCS B095_882E               ; 8826
    STA SQ1_LO,X                ; 8828
    JSR ApuWriteDelay           ; 882B
B095_882E:
    LDX $0C6A                   ; 882E
    RTS                         ; 8831
StorePeriodHistory:
; sound driver: period into the channel's four-entry ring at the current index (all four when flagged), index + 1 mod 4
    STY $94                     ; 8832
    LDA $0CCF,X                 ; 8834
    CPX #$01                    ; 8837
    BNE B095_883D               ; 8839
    ORA #$04                    ; 883B
B095_883D:
    TAY                         ; 883D
    LDA $9F                     ; 883E
    STA $0CDB,Y                 ; 8840
    LDA $9E                     ; 8843
    STA $0CD3,Y                 ; 8845
    LDA $0CCD,X                 ; 8848
    AND #$40                    ; 884B
    BEQ B095_886A               ; 884D
    LDA $0CCD,X                 ; 884F
    AND #$BF                    ; 8852
    STA $0CCD,X                 ; 8854
    LDA #$03                    ; 8857
    STA $96                     ; 8859
B095_885B:
    INY                         ; 885B
    LDA $9F                     ; 885C
    STA $0CDB,Y                 ; 885E
    LDA $9E                     ; 8861
    STA $0CD3,Y                 ; 8863
    DEC $96                     ; 8866
    BNE B095_885B               ; 8868
B095_886A:
    LDY $94                     ; 886A
    INC $0CCF,X                 ; 886C
    LDA $0CCF,X                 ; 886F
    AND #$03                    ; 8872
    STA $0CCF,X                 ; 8874
    RTS                         ; 8877
ApplyPeriodOffset:
; adds the channel's pitch offset $0C98,X to the period in $9E/$9F
    LDA $0C98,X                 ; 8878
    STA $94                     ; 887B
    BEQ B095_8890               ; 887D
    BPL B095_8891               ; 887F
    AND #$7F                    ; 8881
    STA $94                     ; 8883
    LDA $9E                     ; 8885
    CLC                         ; 8887
    ADC $94                     ; 8888
    STA $9E                     ; 888A
    BCC B095_8890               ; 888C
    INC $9F                     ; 888E
B095_8890:
    RTS                         ; 8890
B095_8891:
    LDA $9E                     ; 8891
    SEC                         ; 8893
    SBC $94                     ; 8894
    STA $9E                     ; 8896
    BCS B095_889C               ; 8898
    DEC $9F                     ; 889A
B095_889C:
    RTS                         ; 889C
B095_889D:
    JSR AdvanceChannelPointer   ; 889D
    DEY                         ; 88A0
    JMP PlayDrumNote            ; 88A1
SetNoteLengthFromStream:
; low nibble of the data byte at ($92),Y, then SetNoteLength
    LDA ($92),Y                 ; 88A4
    AND #$0F                    ; 88A6
SetNoteLength:
; note length $0C13,X = A times the channel tempo $0C1F,X; sets the release point $0CB3,X
    STA $94                     ; 88A8
    BEQ B095_88B9               ; 88AA
    LDA $0C1F,X                 ; 88AC
B095_88AF:
    CLC                         ; 88AF
    ADC $0C1F,X                 ; 88B0
    DEC $94                     ; 88B3
    BNE B095_88AF               ; 88B5
    BEQ B095_88BC               ; 88B7
B095_88B9:
    LDA $0C1F,X                 ; 88B9
B095_88BC:
    STA $0C13,X                 ; 88BC
    CPX #$02                    ; 88BF
    BCS B095_88DE               ; 88C1
    LDA $0C84,X                 ; 88C3
    AND #$10                    ; 88C6
    BEQ B095_88DE               ; 88C8
    LDA $0CBD,X                 ; 88CA
    STA $0CBF,X                 ; 88CD
    INC $0CBF,X                 ; 88D0
    LDA #$00                    ; 88D3
    STA $0CC5,X                 ; 88D5
    STA $0CC9,X                 ; 88D8
    STA $0CC7,X                 ; 88DB
B095_88DE:
    CPX #$02                    ; 88DE
    BEQ B095_88F4               ; 88E0
    CPX #$03                    ; 88E2
    BEQ B095_889D               ; 88E4
    LDA $0CB5,X                 ; 88E6
    JSR ScaleNoteLength         ; 88E9
    STA $0CB3,X                 ; 88EC
    LDA #$01                    ; 88EF
    STA $0CB9,X                 ; 88F1
B095_88F4:
    RTS                         ; 88F4
ScaleNoteLength:
; ($0C13,X * (A & $0F)) / 16 into A
    AND #$0F                    ; 88F5
    STA $94                     ; 88F7
    LDA #$00                    ; 88F9
    STA $96                     ; 88FB
    STA $97                     ; 88FD
B095_88FF:
    DEC $94                     ; 88FF
    BMI B095_8911               ; 8901
    CLC                         ; 8903
    LDA $0C13,X                 ; 8904
    ADC $96                     ; 8907
    STA $96                     ; 8909
    BCC B095_88FF               ; 890B
    INC $97                     ; 890D
    BNE B095_88FF               ; 890F
B095_8911:
    ASL A                       ; 8911
    ROL $97                     ; 8912
    ASL A                       ; 8914
    ROL $97                     ; 8915
    ASL A                       ; 8917
    ROL $97                     ; 8918
    ASL A                       ; 891A
    ROL $97                     ; 891B
    LDA $97                     ; 891D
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
    LDA $0C1D                   ; 892C
    BEQ B095_8925               ; 892F
    SEC                         ; 8931
    BNE B095_8926               ; 8932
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
    LDX $0C6A                   ; 8950
    LDA $0C25,X                 ; 8953
    ORA #$40                    ; 8956
    STA $0C25,X                 ; 8958
    JMP AdvanceChannelPointer   ; 895B
    STA $0C1F,X                 ; 895E
    INY                         ; 8961
    LDA ($92),Y                 ; 8962
    CPX #$02                    ; 8964
    BEQ B095_89BD               ; 8966
    AND #$F0                    ; 8968
    STA $0C79,X                 ; 896A
    LDA ($92),Y                 ; 896D
    AND #$0F                    ; 896F
    STA $0C73,X                 ; 8971
    INY                         ; 8974
    LDA ($92),Y                 ; 8975
    AND #$40                    ; 8977
    BNE B095_8980               ; 8979
    LDA ($92),Y                 ; 897B
    JMP B095_898C               ; 897D
B095_8980:
    LDA $0C84,X                 ; 8980
    ORA #$80                    ; 8983
    STA $0C84,X                 ; 8985
    LDA ($92),Y                 ; 8988
    AND #$BF                    ; 898A
B095_898C:
    STA $0CA9,X                 ; 898C
    BPL B095_8995               ; 898F
    LDA #$00                    ; 8991
    BEQ B095_8998               ; 8993
B095_8995:
    LDA $0C73,X                 ; 8995
B095_8998:
    STA $0C7F,X                 ; 8998
    INY                         ; 899B
    LDA ($92),Y                 ; 899C
    AND #$0F                    ; 899E
    STA $0CB5,X                 ; 89A0
    LDA ($92),Y                 ; 89A3
    LSR A                       ; 89A5
    LSR A                       ; 89A6
    LSR A                       ; 89A7
    LSR A                       ; 89A8
    STA $0CB7,X                 ; 89A9
    LDA $0CB7,X                 ; 89AC
    BNE B095_89B6               ; 89AF
    LDA #$01                    ; 89B1
    STA $0CB7,X                 ; 89B3
B095_89B6:
    STA $0CB9,X                 ; 89B6
    INY                         ; 89B9
    JMP ParseCommandsFormat0    ; 89BA
B095_89BD:
    STA $0C75                   ; 89BD
    INY                         ; 89C0
    JMP ParseCommandsFormat0    ; 89C1
    STA $94                     ; 89C4
    LDA $0C84,X                 ; 89C6
    AND #$7F                    ; 89C9
    STA $0C84,X                 ; 89CB
    LDA $94                     ; 89CE
    CMP #$06                    ; 89D0
    BCS B095_89DB               ; 89D2
    STA $0C9D,X                 ; 89D4
    INY                         ; 89D7
    JMP ParseCommandsFormat0    ; 89D8
B095_89DB:
    AND #$0F                    ; 89DB
    SEC                         ; 89DD
    SBC #$06                    ; 89DE
    ASL A                       ; 89E0
    TAX                         ; 89E1
    LDA B095_89F3,X             ; 89E2
    STA $94                     ; 89E5
    INX                         ; 89E7
    LDA B095_89F3,X             ; 89E8
    STA $95                     ; 89EB
    LDX $0C6A                   ; 89ED
    JMP ($0094)                 ; 89F0
B095_89F3:
    .byte $07,$8A,$1E,$8A,$30,$8A,$34,$8A,$66,$8A,$79,$8A,$C9,$8A,$F9,$8A
    .byte $06,$8B,$F9,$8A,$C8,$B1,$92,$9D,$1F,$0C,$BD,$84,$0C,$10,$08,$BD
    .byte $1F,$0C,$29,$0F,$9D,$1F,$0C,$C8,$4C,$AC,$84,$C8,$B1,$92,$9D,$A9
    .byte $0C,$BD,$84,$0C,$29,$7F,$9D,$84,$0C,$C8,$4C,$AC,$84,$C8,$4C,$9C
    .byte $89
    INY                         ; 8A34
    LDA ($92),Y                 ; 8A35
    BEQ B095_8A4E               ; 8A37
    AND #$0F                    ; 8A39
    BEQ B095_8A5E               ; 8A3B
    LDA ($92),Y                 ; 8A3D
    STA $0CCB,X                 ; 8A3F
    LDA $0C84,X                 ; 8A42
    ORA #$20                    ; 8A45
    STA $0C84,X                 ; 8A47
B095_8A4A:
    INY                         ; 8A4A
    JMP ParseCommandsFormat0    ; 8A4B
B095_8A4E:
    LDA $0C84,X                 ; 8A4E
    AND #$DF                    ; 8A51
    STA $0C84,X                 ; 8A53
    LDA #$00                    ; 8A56
    STA $0CCB,X                 ; 8A58
    JMP B095_8A4A               ; 8A5B
B095_8A5E:
    LDA ($92),Y                 ; 8A5E
    STA $0C79,X                 ; 8A60
    JMP B095_8A4A               ; 8A63
    INY                         ; 8A66
    LDA ($92),Y                 ; 8A67
    BMI B095_8A73               ; 8A69
    ASL A                       ; 8A6B
B095_8A6C:
    STA $0CA0,X                 ; 8A6C
    INY                         ; 8A6F
    JMP ParseCommandsFormat0    ; 8A70
B095_8A73:
    ASL A                       ; 8A73
    ORA #$80                    ; 8A74
    JMP B095_8A6C               ; 8A76
; library code that never runs (static decode, see tools/libcode.py)
    INY                         ; 8A79
    LDA ($92),Y                 ; 8A7A
    BEQ B095_8ABD               ; 8A7C
    SEC                         ; 8A7E
    SBC #$50                    ; 8A7F
    STA $0CC3,X                 ; 8A81
    LDA $0C84,X                 ; 8A84
    ORA #$10                    ; 8A87
    STA $0C84,X                 ; 8A89
    INY                         ; 8A8C
    LDA ($92),Y                 ; 8A8D
    AND #$F0                    ; 8A8F
    LSR A                       ; 8A91
    LSR A                       ; 8A92
    LSR A                       ; 8A93
    LSR A                       ; 8A94
    CMP #$00                    ; 8A95
    BEQ B095_8AAF               ; 8A97
    STA $94                     ; 8A99
    DEC $94                     ; 8A9B
    BEQ B095_8AAC               ; 8A9D
    LDA $0C1F,X                 ; 8A9F
    CLC                         ; 8AA2
B095_8AA3:
    ADC $0C1F,X                 ; 8AA3
    DEC $94                     ; 8AA6
    BNE B095_8AA3               ; 8AA8
    BEQ B095_8AAF               ; 8AAA
B095_8AAC:
    LDA $0C1F,X                 ; 8AAC
B095_8AAF:
    STA $0CBD,X                 ; 8AAF
    LDA ($92),Y                 ; 8AB2
    AND #$0F                    ; 8AB4
    STA $0CC1,X                 ; 8AB6
    INY                         ; 8AB9
    JMP ParseCommandsFormat0    ; 8ABA
B095_8ABD:
    LDA $0C84,X                 ; 8ABD
    AND #$EF                    ; 8AC0
    STA $0C84,X                 ; 8AC2
    INY                         ; 8AC5
    JMP ParseCommandsFormat0    ; 8AC6
; library code that never runs (static decode, see tools/libcode.py)
    INY                         ; 8AC9
    LDA $0C84,X                 ; 8ACA
    BPL B095_8AD7               ; 8ACD
    LDA ($92),Y                 ; 8ACF
    AND #$0F                    ; 8AD1
    BEQ B095_8AF2               ; 8AD3
    BNE B095_8ADB               ; 8AD5
B095_8AD7:
    LDA ($92),Y                 ; 8AD7
    BEQ B095_8AF2               ; 8AD9
B095_8ADB:
    CMP #$04                    ; 8ADB
    BCC B095_8AE4               ; 8ADD
    SEC                         ; 8ADF
    SBC #$03                    ; 8AE0
    ORA #$10                    ; 8AE2
B095_8AE4:
    ORA #$40                    ; 8AE4
    STA $0CCD,X                 ; 8AE6
    LDA #$00                    ; 8AE9
    STA $0CCF,X                 ; 8AEB
B095_8AEE:
    INY                         ; 8AEE
    JMP ParseCommandsFormat0    ; 8AEF
B095_8AF2:
    LDA #$80                    ; 8AF2
    STA $0CCD,X                 ; 8AF4
    BNE B095_8AEE               ; 8AF7
    INY                         ; 8AF9
    LDA ($92),Y                 ; 8AFA
    STA $0C98,X                 ; 8AFC
    LDA $0C25,X                 ; 8AFF
    INY                         ; 8B02
    JMP ParseCommandsFormat0    ; 8B03
; library code that never runs (static decode, see tools/libcode.py)
    INY                         ; 8B06
    LDA ($92),Y                 ; 8B07
    STA $0C7C                   ; 8B09
    LDA #$00                    ; 8B0C
    STA $0C82                   ; 8B0E
    INY                         ; 8B11
    JMP ParseCommandsFormat0    ; 8B12
B095_8B15:
    LDA $0C43,X                 ; 8B15
    STA $0C37,X                 ; 8B18
    LDA $0C49,X                 ; 8B1B
    STA $0C3D,X                 ; 8B1E
    JMP B095_8B57               ; 8B21
B095_8B24:
    INY                         ; 8B24
    LDA ($92),Y                 ; 8B25
    CMP #$FF                    ; 8B27
    BNE B095_8B4D               ; 8B29
    INY                         ; 8B2B
    LDA ($92),Y                 ; 8B2C
    STA $0C37,X                 ; 8B2E
    STA $94                     ; 8B31
    INY                         ; 8B33
    LDA ($92),Y                 ; 8B34
    STA $0C3D,X                 ; 8B36
    STA $93                     ; 8B39
    LDA $94                     ; 8B3B
    STA $92                     ; 8B3D
    LDY #$00                    ; 8B3F
B095_8B41:
    LDA $0C25,X                 ; 8B41
    LSR A                       ; 8B44
    BCS B095_8B4A               ; 8B45
    JMP ParseCommandsFormat0    ; 8B47
B095_8B4A:
    JMP ParseCommandsFormat1    ; 8B4A
B095_8B4D:
    INC $0C2B,X                 ; 8B4D
    CMP $0C2B,X                 ; 8B50
    BEQ B095_8B65               ; 8B53
    BCS B095_8B15               ; 8B55
B095_8B57:
    LDY #$00                    ; 8B57
    LDA $0C37,X                 ; 8B59
    STA $92                     ; 8B5C
    LDA $0C3D,X                 ; 8B5E
    STA $93                     ; 8B61
    BNE B095_8B41               ; 8B63
B095_8B65:
    LDA #$00                    ; 8B65
    STA $0C2B,X                 ; 8B67
    LDA $0C25,X                 ; 8B6A
    AND #$F7                    ; 8B6D
    STA $0C25,X                 ; 8B6F
    INY                         ; 8B72
    TYA                         ; 8B73
    CLC                         ; 8B74
    ADC $92                     ; 8B75
    STA $92                     ; 8B77
    LDA #$00                    ; 8B79
    TAY                         ; 8B7B
    ADC $93                     ; 8B7C
    STA $93                     ; 8B7E
    LDA $0C25,X                 ; 8B80
    LSR A                       ; 8B83
    BCS B095_8B89               ; 8B84
    JMP ParseCommandsFormat0    ; 8B86
B095_8B89:
    LDA $0C25,X                 ; 8B89
    AND #$FB                    ; 8B8C
    STA $0C25,X                 ; 8B8E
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
    LDA ($92),Y                 ; 8BA9
    AND #$0F                    ; 8BAB
    STA $0C7F,X                 ; 8BAD
    INY                         ; 8BB0
    JMP ParseCommandsFormat0    ; 8BB1
B095_8BB4:
    INY                         ; 8BB4
    TYA                         ; 8BB5
    CLC                         ; 8BB6
    ADC $92                     ; 8BB7
    STA $0C43,X                 ; 8BB9
    LDA #$00                    ; 8BBC
    ADC $93                     ; 8BBE
    STA $0C49,X                 ; 8BC0
    LDA $0C25,X                 ; 8BC3
    ORA #$08                    ; 8BC6
    STA $0C25,X                 ; 8BC8
    JMP RunSoundStream          ; 8BCB
B095_8BCE:
    INY                         ; 8BCE
    LDA $0C25,X                 ; 8BCF
    AND #$DF                    ; 8BD2
    STA $0C25,X                 ; 8BD4
    JMP RunSoundStream          ; 8BD7
B095_8BDA:
    LDA $0C25,X                 ; 8BDA
    AND #$20                    ; 8BDD
    BEQ B095_8BE4               ; 8BDF
    JMP B095_8C02               ; 8BE1
B095_8BE4:
    JSR JumpChannelPointer      ; 8BE4
    INY                         ; 8BE7
    TYA                         ; 8BE8
    CLC                         ; 8BE9
    ADC $92                     ; 8BEA
    STA $0C5B,X                 ; 8BEC
    LDA #$00                    ; 8BEF
    TAY                         ; 8BF1
    ADC $93                     ; 8BF2
    STA $0C61,X                 ; 8BF4
    LDA $0C25,X                 ; 8BF7
    ORA #$20                    ; 8BFA
    STA $0C25,X                 ; 8BFC
    JMP B095_8B57               ; 8BFF
B095_8C02:
    LDA $0C5B,X                 ; 8C02
    STA $92                     ; 8C05
    LDA $0C61,X                 ; 8C07
    STA $93                     ; 8C0A
    LDA $0C25,X                 ; 8C0C
    AND #$DF                    ; 8C0F
    STA $0C25,X                 ; 8C11
    LDY #$00                    ; 8C14
    JMP RunSoundStream          ; 8C16
EndChannelTrack:
; sound driver: clears the channel's sound number and jumps to its end routine from a per-channel table
    LDA $0C19,X                 ; 8C19
    STA $96                     ; 8C1C
    LDA #$00                    ; 8C1E
    STA $0C19,X                 ; 8C20
    TXA                         ; 8C23
    ASL A                       ; 8C24
    TAX                         ; 8C25
    LDA B095_8DD5,X             ; 8C26
    STA $94                     ; 8C29
    INX                         ; 8C2B
    LDA B095_8DD5,X             ; 8C2C
    STA $95                     ; 8C2F
    LDX $0C6A                   ; 8C31
    JMP ($0094)                 ; 8C34
    LDA #$30                    ; 8C37
    JSR GetChannelRegOffset     ; 8C39
    BCS B095_8C44               ; 8C3C
    STA SQ1_VOL,X               ; 8C3E
    JSR ApuWriteDelay           ; 8C41
B095_8C44:
    LDX $0C6A                   ; 8C44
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
    LDX $0C6F                   ; 8C58
    LDA #$30                    ; 8C5B
    STA SQ1_VOL,X               ; 8C5D
    JSR ApuWriteDelay           ; 8C60
    LDA #$7F                    ; 8C63
    STA SQ1_SWEEP,X             ; 8C65
    JSR ApuWriteDelay           ; 8C68
    LDA $0C29                   ; 8C6B
    AND #$F9                    ; 8C6E
    STA $0C29                   ; 8C70
    STX $0C9C                   ; 8C73
    LDA $0C19,X                 ; 8C76
    BEQ B095_8C81               ; 8C79
    LDY $0C6F                   ; 8C7B
    JSR RestoreChannelVolume    ; 8C7E
B095_8C81:
    LDX $0C6A                   ; 8C81
    RTS                         ; 8C84
    .byte $A9,$30,$8D,$0C,$40,$20,$AB,$8C,$60
AdvanceChannelPointer:
; channel stream pointer $0C37/$0C3D,X = ($92) + Y + 1
    INY                         ; 8C8E
    TYA                         ; 8C8F
    CLC                         ; 8C90
    ADC $92                     ; 8C91
    STA $0C37,X                 ; 8C93
    LDA #$00                    ; 8C96
    ADC $93                     ; 8C98
    STA $0C3D,X                 ; 8C9A
    RTS                         ; 8C9D
JumpChannelPointer:
; channel stream pointer $0C37/$0C3D,X = word read from ($92),Y+1
    INY                         ; 8C9E
    LDA ($92),Y                 ; 8C9F
    STA $0C37,X                 ; 8CA1
    INY                         ; 8CA4
    LDA ($92),Y                 ; 8CA5
    STA $0C3D,X                 ; 8CA7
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
    LDA $0CDF                   ; 8CB9
    CMP #$FF                    ; 8CBC
    BEQ B095_8CCC               ; 8CBE
    CMP #$FE                    ; 8CC0
    BEQ B095_8CD0               ; 8CC2
    JSR PlayRequestedSound      ; 8CC4
    LDA #$FF                    ; 8CC7
    STA $0CDF                   ; 8CC9
B095_8CCC:
    JSR UpdateSoundChannels     ; 8CCC
    RTS                         ; 8CCF
B095_8CD0:
    LDA #$00                    ; 8CD0
    STA $0C19                   ; 8CD2
    STA $0C1A                   ; 8CD5
    STA $0C1B                   ; 8CD8
    STA $0C1C                   ; 8CDB
    STA $0C1D                   ; 8CDE
    STA $0C1E                   ; 8CE1
    JSR SilenceSoundChannels    ; 8CE4
    JSR UpdateSoundChannels     ; 8CE7
    LDA #$FF                    ; 8CEA
    STA $0CDF                   ; 8CEC
    RTS                         ; 8CEF
PlayRequestedSound:
; sound number = table $909C indexed by $0CDF, then StartSound
    LDY $0CDF                   ; 8CF0
    LDA B095_909C,Y             ; 8CF3
    JSR StartSound              ; 8CF6
    RTS                         ; 8CF9
    .byte $8D,$DD,$0C,$A9,$3D,$20,$0C,$8D,$AD,$DD,$0C,$20,$45,$80,$A8,$A9
    .byte $07,$60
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
    LDA $0FF0                   ; 8D22
    EOR VT_412C                 ; 8D25
    AND #$80                    ; 8D28
    BEQ B095_8D60               ; 8D2A
    LDA VT_412C                 ; 8D2C
    AND #$80                    ; 8D2F
    STA $0FF0                   ; 8D31
    LDA $0FF0                   ; 8D34
    AND #$80                    ; 8D37
    BNE B095_8D5A               ; 8D39
    LDA $0FF1                   ; 8D3B
    CMP $0FF4                   ; 8D3E
    BCS B095_8D46               ; 8D41
    JMP ReturnToMenu            ; 8D43
B095_8D46:
    LDA #$04                    ; 8D46
    STA VT_411C                 ; 8D48
    LDA #$00                    ; 8D4B
    STA $0FFC                   ; 8D4D
    STA $0FFD                   ; 8D50
    STA $0FFE                   ; 8D53
    STA $0FFF                   ; 8D56
    RTS                         ; 8D59
B095_8D5A:
    LDA #$00                    ; 8D5A
    STA $0FF1                   ; 8D5C
    RTS                         ; 8D5F
B095_8D60:
    LDA $0FF0                   ; 8D60
    BEQ B095_8D6F               ; 8D63
    LDA $0FF1                   ; 8D65
    CMP #$FF                    ; 8D68
    BEQ B095_8D6F               ; 8D6A
    INC $0FF1                   ; 8D6C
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
    STA $0FF2                   ; 8D7D
    STA $0FF3                   ; 8D80
    RTS                         ; 8D83
B095_8D84:
    LDA $0FF2                   ; 8D84
    CLC                         ; 8D87
    ADC #$01                    ; 8D88
    STA $0FF2                   ; 8D8A
    LDA $0FF3                   ; 8D8D
    ADC #$00                    ; 8D90
    STA $0FF3                   ; 8D92
    LDA $0FF3                   ; 8D95
    CMP $0FF7                   ; 8D98
    BCC B095_8DBA               ; 8D9B
    BNE B095_8DA7               ; 8D9D
    LDA $0FF2                   ; 8D9F
    CMP $0FF6                   ; 8DA2
    BCC B095_8DBA               ; 8DA5
B095_8DA7:
    LDA #$04                    ; 8DA7
    STA VT_411C                 ; 8DA9
    LDA #$00                    ; 8DAC
    STA $0FFC                   ; 8DAE
    STA $0FFD                   ; 8DB1
    STA $0FFE                   ; 8DB4
    STA $0FFF                   ; 8DB7
B095_8DBA:
    RTS                         ; 8DBA
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B095_8DC7:
    .byte $00,$04,$08,$0C,$00,$0C
B095_8DCD:
    .byte $49,$82,$F5,$82,$09,$83,$5A,$83
B095_8DD5:
    .byte $37,$8C,$37,$8C,$48,$8C,$85,$8C,$58,$8C,$37,$8C
B095_8DE1:
    .byte $34,$89,$5E,$89,$C4,$89,$94,$8B
B095_8DE9:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B095_8E01:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$7F,$90,$00,$05,$7F,$90,$00,$05,$85,$90,$00,$05,$92,$90
    .byte $00,$05,$92,$90
B095_8E45:
    .byte $A7,$8E,$AD,$8E,$B3,$8E,$B9,$8E,$BF,$8E,$C6,$8E,$CC,$8E,$D2,$8E
    .byte $D8,$8E,$DF,$8E,$E3,$8E,$E9,$8E,$EF,$8E,$F9,$8E,$FF,$8E,$05,$8F
    .byte $0A,$8F,$11,$8F,$18,$8F,$1E,$8F,$23,$8F,$29,$8F,$30,$8F,$36,$8F
    .byte $3D,$8F,$43,$8F,$4C,$8F,$51,$8F,$58,$8F,$5E,$8F,$65,$8F,$6B,$8F
    .byte $71,$8F,$7A,$8F,$82,$8F,$88,$8F,$8D,$8F,$93,$8F,$9A,$8F,$A1,$8F
    .byte $A7,$8F,$AE,$8F,$BD,$8F,$CC,$8F,$DB,$8F,$EA,$8F,$EF,$8F,$F0,$8F
    .byte $00,$90,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
    .byte $15,$14,$13,$FF,$14,$25,$34,$43,$52,$FF,$18,$17,$16,$15,$14,$13
    .byte $FF,$14,$25,$36,$35,$34,$FF,$17,$28,$37,$30,$12,$FF,$17,$16,$15
    .byte $14,$13,$FF,$14,$15,$16,$15,$14,$13,$FF,$16,$25,$34,$FF,$16,$15
    .byte $34,$43,$52,$FF,$14,$14,$34,$43,$52,$FF,$17,$16,$25,$44,$63,$FB
    .byte $53,$52,$FE,$FF,$16,$15,$34,$43,$52,$FF,$1A,$24,$23,$12,$11,$FF
    .byte $19,$25,$34,$43,$FF,$1A,$16,$15,$44,$30,$11,$FF,$1F,$17,$26,$35
    .byte $44,$53,$FF,$16,$15,$24,$33,$43,$FF,$17,$15,$14,$43,$FF,$1B,$16
    .byte $25,$34,$43,$FF,$1F,$18,$27,$36,$45,$54,$FF,$19,$16,$25,$34,$43
    .byte $FF,$1B,$17,$26,$35,$44,$53,$FF,$16,$16,$15,$14,$13,$FF,$1F,$19
    .byte $28,$37,$46,$55,$64,$73,$FF,$18,$35,$24,$13,$FF,$17,$16,$35,$34
    .byte $33,$12,$FF,$15,$16,$15,$14,$13,$FF,$1B,$17,$26,$35,$44,$53,$FF
    .byte $1A,$18,$17,$16,$15,$FF,$18,$16,$25,$34,$43,$FF,$1F,$17,$26,$35
    .byte $44,$33,$20,$12,$FF,$1B,$18,$26,$35,$44,$53,$62,$FF,$16,$15,$24
    .byte $33,$42,$FF,$14,$25,$34,$43,$FF,$15,$27,$16,$15,$14,$FF,$1D,$29
    .byte $28,$37,$46,$55,$FF,$1C,$18,$17,$16,$15,$14,$FF,$14,$16,$15,$14
    .byte $13,$FF,$14,$14,$35,$44,$53,$42,$FF,$FB,$11,$12,$13,$12,$11,$10
    .byte $1F,$1E,$1D,$1E,$1F,$10,$FE,$FF,$FB,$11,$12,$23,$12,$11,$20,$1F
    .byte $1E,$2D,$1E,$1F,$10,$FE,$FF,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E
    .byte $2D,$1E,$1F,$10,$FE,$FF,$FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D
    .byte $1E,$1F,$20,$FE,$FF,$FB,$10,$17,$FE,$FF,$FF,$50,$FB,$11,$12,$13
    .byte $12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF,$FB,$11,$12,$14,$12
    .byte $11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B095_900F:
    .byte $0F
B095_9010:
    .byte $00
B095_9011:
    .byte $05
B095_9012:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B095_909C:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B095_90CC:
    .incbin "baserom.bin", $12B0CC, $0F34   ; 40% read by CPU
