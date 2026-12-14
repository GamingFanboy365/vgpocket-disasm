; Target Shoot -- bank $196, file $32C000-$32DFFF, CPU $C000-$DFFF
; code 5144 bytes, CPU data 821, graphics 0, untouched 4000
.segment "BANK_196"

    .byte $0C
StopAllSound:
; clears the six channel priorities $0707-$070C and $076A, then SilenceApu
    LDA #$00                    ; C001
    STX $94                     ; C003
    TAX                         ; C005
LC006:
    STA $0707,X                 ; C006
    INX                         ; C009
    CPX #$06                    ; C00A
    BCC LC006                   ; C00C
    STA $076A                   ; C00E
    LDX $94                     ; C011
SilenceApu:
; triangle linear 0, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; C013
    STA SND_CHN                 ; C015
    LDA #$00                    ; C018
    STA TRI_LINEAR              ; C01A
    LDA #$0F                    ; C01D
    STA SND_CHN                 ; C01F
    LDA #$30                    ; C022
    STA SQ1_VOL                 ; C024
    JSR ApuWriteDelay           ; C027
    STA SQ2_VOL                 ; C02A
    JSR ApuWriteDelay           ; C02D
    STA NOISE_VOL               ; C030
    JSR ApuWriteDelay           ; C033
    LDA #$7F                    ; C036
    JSR ApuWriteDelay           ; C038
    STA SQ1_SWEEP               ; C03B
    JSR ApuWriteDelay           ; C03E
    STA SQ2_SWEEP               ; C041
    RTS                         ; C044
StartSound:
; A = sound: for each channel in its header whose priority $0707,X is not higher, sets the stream pointer $0725/$072B and resets the channel
    STA $075E                   ; C045
    CMP #$37                    ; C048
    BCC LC04F                   ; C04A
    JMP PlayDmcSample           ; C04C
LC04F:
    CMP #$28                    ; C04F
    BCC LC056                   ; C051
    JSR StopAllSound            ; C053
LC056:
    JMP LC059                   ; C056
LC059:
    STX $96                     ; C059
    STY $97                     ; C05B
    LDA $075E                   ; C05D
    ASL A                       ; C060
    TAY                         ; C061
    LDA LD0CC,Y                 ; C062
    STA $9A                     ; C065
    INY                         ; C067
    LDA LD0CC,Y                 ; C068
    STA $9B                     ; C06B
    LDY #$00                    ; C06D
    LDA ($9A),Y                 ; C06F
    STA $9C                     ; C071
LC073:
    INY                         ; C073
    LDA ($9A),Y                 ; C074
    TAX                         ; C076
    LDA $075E                   ; C077
    CMP $0707,X                 ; C07A
    BCS LC084                   ; C07D
    INY                         ; C07F
    INY                         ; C080
    JMP LC0EA                   ; C081
LC084:
    INY                         ; C084
    LDA ($9A),Y                 ; C085
    STA $0725,X                 ; C087
    STA $98                     ; C08A
    INY                         ; C08C
    LDA ($9A),Y                 ; C08D
    STA $072B,X                 ; C08F
    STA $99                     ; C092
    LDA #$00                    ; C094
    STA $0719,X                 ; C096
    LDA #$01                    ; C099
    STA $0701,X                 ; C09B
    CPX #$03                    ; C09E
    BEQ LC0CE                   ; C0A0
    LDA #$F8                    ; C0A2
    STA $0755,X                 ; C0A4
    CPX #$05                    ; C0A7
    BEQ LC0CE                   ; C0A9
    LDA #$00                    ; C0AB
    STA $0772,X                 ; C0AD
    STA $076D,X                 ; C0B0
    STA $0786,X                 ; C0B3
    CPX #$04                    ; C0B6
    BEQ LC0CE                   ; C0B8
    STA $078E,X                 ; C0BA
    CPX #$02                    ; C0BD
    BEQ LC0CE                   ; C0BF
    STA $07B9,X                 ; C0C1
    LDA #$01                    ; C0C4
    STA $07AD,X                 ; C0C6
    LDA #$80                    ; C0C9
    STA $07BB,X                 ; C0CB
LC0CE:
    STY $94                     ; C0CE
    LDY #$00                    ; C0D0
    LDA ($98),Y                 ; C0D2
    INY                         ; C0D4
    CMP #$10                    ; C0D5
    BCC LC0DE                   ; C0D7
    CPX #$04                    ; C0D9
    BEQ LC0DE                   ; C0DB
    DEY                         ; C0DD
LC0DE:
    TYA                         ; C0DE
    STA $0713,X                 ; C0DF
    LDY $94                     ; C0E2
    LDA $075E                   ; C0E4
    STA $0707,X                 ; C0E7
LC0EA:
    DEC $9C                     ; C0EA
    BMI LC0F1                   ; C0EC
    JMP LC073                   ; C0EE
LC0F1:
    LDX $96                     ; C0F1
    LDY $97                     ; C0F3
    RTS                         ; C0F5
    .byte $8D,$5D,$07,$C9,$00,$F0,$03,$4C,$13,$C0,$AD,$0B,$07,$D0,$0C,$AD
    .byte $07,$07,$F0,$07,$A2,$00,$A0,$00,$20,$1C,$C1,$60
LC112:
    LDA #$30                    ; C112
    STA SQ1_VOL,X               ; C114
    JSR ApuWriteDelay           ; C117
    BNE LC12E                   ; C11A
RestoreChannelVolume:
; volume $30 if the channel is resting or muted ($0713,X & $41, $0769), else WriteChannelVolume; then the saved period back to SQ1_LO/HI,Y
    LDA $0713,X                 ; C11C
    AND #$41                    ; C11F
    ORA $0769                   ; C121
    BNE LC112                   ; C124
    LDA $075B,X                 ; C126
    JSR WriteChannelVolume      ; C129
    LDX #$00                    ; C12C
LC12E:
    LDA $07A9,X                 ; C12E
    STA SQ1_LO,Y                ; C131
    JSR ApuWriteDelay           ; C134
    LDA $0755,X                 ; C137
    ORA #$08                    ; C13A
    STA SQ1_HI,Y                ; C13C
    JMP ApuWriteDelay           ; C13F
    .byte $AD,$6A,$07,$F0,$11,$EE,$70,$07,$AD,$70,$07,$CD,$6A,$07,$D0,$06
    .byte $A9,$00,$8D,$70,$07,$60,$AD,$00,$07,$CD,$69,$07,$F0,$03,$20,$F6
    .byte $C0
UpdateSoundChannels:
; for the 6 channels with a priority set, UpdateSoundChannel
    LDX #$00                    ; C163
    LDY #$00                    ; C165
LC167:
    STX $0758                   ; C167
    STY $075D                   ; C16A
    LDA $0707,X                 ; C16D
    BEQ LC175                   ; C170
    JSR UpdateSoundChannel      ; C172
LC175:
    INX                         ; C175
    CPX #$06                    ; C176
    BEQ LC181                   ; C178
    LDA LCDC7,X                 ; C17A
    TAY                         ; C17D
    JMP LC167                   ; C17E
LC181:
    RTS                         ; C181
UpdateSoundChannel:
; counts down note length $0701,X; at 0 reads the channel stream ($0725/$072B), else runs the envelope
    JSR SelectSoundStubY        ; C182
    LDA $0769                   ; C185
    BEQ LC191                   ; C188
    LDA $0707,X                 ; C18A
    CMP #$27                    ; C18D
    BNE LC181                   ; C18F
LC191:
    DEC $0701,X                 ; C191
    BNE LC1A8                   ; C194
    LDY #$00                    ; C196
    LDA $0725,X                 ; C198
    STA $92                     ; C19B
    LDA $072B,X                 ; C19D
    STA $93                     ; C1A0
    LDA $0713,X                 ; C1A2
    JMP ReadChannelCommands     ; C1A5
LC1A8:
    CPX #$02                    ; C1A8
    BEQ LC21D                   ; C1AA
    BCS LC181                   ; C1AC
    LDA $0713,X                 ; C1AE
    AND #$41                    ; C1B1
    BNE LC181                   ; C1B3
    LDA $07BB,X                 ; C1B5
    BMI LC1DE                   ; C1B8
    LDA $070D,X                 ; C1BA
    STA $94                     ; C1BD
    LDA $07BB,X                 ; C1BF
    AND #$10                    ; C1C2
    BEQ LC1CB                   ; C1C4
    LDA $94                     ; C1C6
    ASL A                       ; C1C8
    STA $94                     ; C1C9
LC1CB:
    LDA $0701,X                 ; C1CB
LC1CE:
    SEC                         ; C1CE
    SBC $94                     ; C1CF
    BEQ LC20D                   ; C1D1
    BCS LC1CE                   ; C1D3
LC1D5:
    LDA $0713,X                 ; C1D5
    AND #$06                    ; C1D8
    CMP #$06                    ; C1DA
    BEQ LC1ED                   ; C1DC
LC1DE:
    LDA $0772,X                 ; C1DE
    AND #$10                    ; C1E1
    BEQ LC1ED                   ; C1E3
    DEC $07AD,X                 ; C1E5
    BNE LC1ED                   ; C1E8
    INC $07AD,X                 ; C1EA
LC1ED:
    DEC $0799,X                 ; C1ED
    BNE LC20C                   ; C1F0
    INC $0799,X                 ; C1F2
    JSR CheckNoteRelease        ; C1F5
    LDA $0713,X                 ; C1F8
    AND #$06                    ; C1FB
    TAY                         ; C1FD
    LDA LCDCD,Y                 ; C1FE
    STA $94                     ; C201
    INY                         ; C203
    LDA LCDCD,Y                 ; C204
    STA $95                     ; C207
    JMP ($0094)                 ; C209
LC20C:
    RTS                         ; C20C
LC20D:
    LDA $0791,X                 ; C20D
    STA $9E                     ; C210
    LDA $0794,X                 ; C212
    STA $9F                     ; C215
    JSR RecordPeriodHistory     ; C217
    JMP LC1D5                   ; C21A
LC21D:
    INC $0764                   ; C21D
    LDA $0764                   ; C220
    AND #$40                    ; C223
    BNE LC248                   ; C225
    LDA $0764                   ; C227
    AND #$0F                    ; C22A
    BNE LC248                   ; C22C
    LDA $0761,X                 ; C22E
    BEQ LC248                   ; C231
    CMP #$80                    ; C233
    BCS LC248                   ; C235
    LDA $0789                   ; C237
    SEC                         ; C23A
    SBC #$40                    ; C23B
    BCC LC248                   ; C23D
    STA $0789                   ; C23F
; data region $32C242-$32C242 (code): code reachable from executed code but not decoded: BCC fall-through at $C23D
    .byte $8D,$08
; data region $32C244-$32C247 (code): code reachable from executed code but not decoded: STA fall-through at $C23F, reached by BCC fall-through at $C23D
    .byte $40,$20,$AB,$CC
LC248:
    RTS                         ; C248
StepVolumeEnvelope:
; envelope table (index $0797,X, position $079B,X): duration and volume steps written with SetChannelVolume
    LDA $0797,X                 ; C249
    ASL A                       ; C24C
    TAY                         ; C24D
    LDA LCE45,Y                 ; C24E
    STA $94                     ; C251
    INY                         ; C253
    LDA LCE45,Y                 ; C254
    STA $95                     ; C257
LC259:
    LDA $079B,X                 ; C259
    TAY                         ; C25C
    LDA ($94),Y                 ; C25D
    CMP #$FB                    ; C25F
    BCS LC2BE                   ; C261
    CMP #$10                    ; C263
    BCC LC26E                   ; C265
    LSR A                       ; C267
    LSR A                       ; C268
    LSR A                       ; C269
    LSR A                       ; C26A
    STA $0799,X                 ; C26B
LC26E:
    INC $079B,X                 ; C26E
    LDA ($94),Y                 ; C271
    AND #$0F                    ; C273
    BEQ SetChannelVolume        ; C275
    SEC                         ; C277
    SBC $07BF,X                 ; C278
    BCC LC281                   ; C27B
    BEQ LC281                   ; C27D
    BNE SetChannelVolume        ; C27F
LC281:
    LDA #$01                    ; C281
SetChannelVolume:
; stores A in the channel volume $075B,X, then WriteChannelVolume
    STA $075B,X                 ; C283
WriteChannelVolume:
; volume $075B,X less the channel's limit, ORed with the duty, written to the channel's volume register
    ORA $075B,X                 ; C286
    BEQ LC293                   ; C289
    SEC                         ; C28B
    SBC $076D,X                 ; C28C
    BCC LC2B0                   ; C28F
    BEQ LC2B0                   ; C291
LC293:
    STA $94                     ; C293
    LDA $0772,X                 ; C295
    AND #$20                    ; C298
    BNE LC2B4                   ; C29A
    LDA $94                     ; C29C
    ORA $0767,X                 ; C29E
LC2A1:
    JSR GetChannelRegOffset     ; C2A1
    BCS LC2AC                   ; C2A4
    STA SQ1_VOL,X               ; C2A6
    JSR ApuWriteDelay           ; C2A9
LC2AC:
    LDX $0758                   ; C2AC
    RTS                         ; C2AF
LC2B0:
    LDA #$01                    ; C2B0
    BNE LC293                   ; C2B2
LC2B4:
    LDA $07B9,X                 ; C2B4
    AND #$F0                    ; C2B7
    ORA $94                     ; C2B9
    JMP LC2A1                   ; C2BB
LC2BE:
    CMP #$FE                    ; C2BE
    BEQ LC2D0                   ; C2C0
    BCS LC343                   ; C2C2
    INC $079B,X                 ; C2C4
    LDA $079B,X                 ; C2C7
    STA $079F,X                 ; C2CA
    JMP LC259                   ; C2CD
LC2D0:
    INY                         ; C2D0
    INC $079D,X                 ; C2D1
    LDA ($94),Y                 ; C2D4
    CMP $079D,X                 ; C2D6
    BNE LC2EC                   ; C2D9
    LDA #$00                    ; C2DB
    STA $079D,X                 ; C2DD
    STA $079F,X                 ; C2E0
    INC $079B,X                 ; C2E3
    INC $079B,X                 ; C2E6
    JMP LC259                   ; C2E9
LC2EC:
    LDA $079F,X                 ; C2EC
    STA $079B,X                 ; C2EF
    JMP LC259                   ; C2F2
LC2F5:
; data region $32C2F5-$32C308 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $C1FB
    DEC $079B,X                 ; C2F5
    BMI LC343                   ; C2F8
    DEC $075B,X                 ; C2FA
    BMI LC305                   ; C2FD
    LDA $075B,X                 ; C2FF
    JMP SetChannelVolume        ; C302
LC305:
    INC $075B,X                 ; C305
    RTS                         ; C308
LC309:
    LDA $0713,X                 ; C309
    AND #$02                    ; C30C
    BNE LC35A                   ; C30E
CheckNoteRelease:
; once the note time $0701,X drops below the release point sets bits 1-2 of $0713,X and may pick a release volume
    LDA $0713,X                 ; C310
    AND #$06                    ; C313
    CMP #$06                    ; C315
    BEQ LC34D                   ; C317
    LDA $0701,X                 ; C319
    CMP $07A1,X                 ; C31C
    BCS LC34D                   ; C31F
    LDA $0713,X                 ; C321
    ORA #$06                    ; C324
    STA $0713,X                 ; C326
    LDA $07B9,X                 ; C329
    AND #$0C                    ; C32C
    BNE LC34E                   ; C32E
    JMP SelectReleaseVolumeFlags; C330
SelectReleaseVolumeFlags:
; at the release: sets $0772,X bit 5 if bit 1 of $07B9,X is set
    LDA $07B9,X                 ; C333
    AND #$02                    ; C336
    BEQ LC342                   ; C338
    LDA $0772,X                 ; C33A
    ORA #$20                    ; C33D
    STA $0772,X                 ; C33F
LC342:
    RTS                         ; C342
LC343:
    LDA $0713,X                 ; C343
    ORA #$04                    ; C346
    AND #$FD                    ; C348
    STA $0713,X                 ; C34A
LC34D:
    RTS                         ; C34D
LC34E:
    LSR A                       ; C34E
    LSR A                       ; C34F
    STA $94                     ; C350
    JSR SelectReleaseVolumeFlags; C352
    LDA $94                     ; C355
    JMP SetChannelVolume        ; C357
LC35A:
    LDA $07BB,X                 ; C35A
    BMI LC389                   ; C35D
    STY $94                     ; C35F
    LDA $07BB,X                 ; C361
    AND #$0F                    ; C364
    STA $96                     ; C366
    LDA $07BD,X                 ; C368
    SEC                         ; C36B
    SBC #$01                    ; C36C
    AND #$03                    ; C36E
    SEC                         ; C370
    SBC $96                     ; C371
    AND #$03                    ; C373
    CPX #$01                    ; C375
    BNE LC37B                   ; C377
    ORA #$04                    ; C379
LC37B:
    TAY                         ; C37B
    LDA $07C1,Y                 ; C37C
    STA $9E                     ; C37F
    LDA $07C9,Y                 ; C381
    STA $9F                     ; C384
    JSR WritePeriodRegisters    ; C386
LC389:
    LDA $07B9,X                 ; C389
    AND #$0C                    ; C38C
    BNE LC34D                   ; C38E
    LDA $0797,X                 ; C390
    BMI LC3BA                   ; C393
    LDA $079B,X                 ; C395
    BMI LC3BA                   ; C398
    DEC $07A7,X                 ; C39A
    BEQ LC3A2                   ; C39D
    JMP StepVolumeEnvelope      ; C39F
LC3A2:
    INC $07BF,X                 ; C3A2
    LDA $07BF,X                 ; C3A5
    CMP #$10                    ; C3A8
    BCC LC3B1                   ; C3AA
    LDA #$0F                    ; C3AC
    STA $07BF,X                 ; C3AE
LC3B1:
    LDA $07A5,X                 ; C3B1
    STA $07A7,X                 ; C3B4
    JMP StepVolumeEnvelope      ; C3B7
LC3BA:
    DEC $07A7,X                 ; C3BA
    BNE LC34D                   ; C3BD
    LDA $07A5,X                 ; C3BF
    STA $07A7,X                 ; C3C2
    DEC $075B,X                 ; C3C5
    BMI LC3D3                   ; C3C8
    LDA #$01                    ; C3CA
    CMP $075B,X                 ; C3CC
    BEQ LC3D3                   ; C3CF
    BCS LC3D9                   ; C3D1
LC3D3:
    LDA $075B,X                 ; C3D3
    JMP WriteChannelVolume      ; C3D6
LC3D9:
    INC $075B,X                 ; C3D9
    RTS                         ; C3DC
StepPitchEnvelope:
; pitch-envelope table (index $07B1,X, position $07B3,X): step * $07AF,X added to or taken from the base period; $FB-$FF loop/end codes
    LDA $07B1,X                 ; C3DD
    ASL A                       ; C3E0
    TAY                         ; C3E1
    LDA LCE45,Y                 ; C3E2
    STA $94                     ; C3E5
    INY                         ; C3E7
    LDA LCE45,Y                 ; C3E8
    STA $95                     ; C3EB
    LDA $07B3,X                 ; C3ED
    TAY                         ; C3F0
    LDA ($94),Y                 ; C3F1
    CMP #$FB                    ; C3F3
    BCS LC469                   ; C3F5
    CMP #$10                    ; C3F7
    BCC LC402                   ; C3F9
    LSR A                       ; C3FB
    LSR A                       ; C3FC
    LSR A                       ; C3FD
    LSR A                       ; C3FE
    STA $07AD,X                 ; C3FF
LC402:
    INC $07B3,X                 ; C402
    LDA ($94),Y                 ; C405
    AND #$0F                    ; C407
    STA $94                     ; C409
    CMP #$08                    ; C40B
    BCS LC416                   ; C40D
    JSR ScalePitchStep          ; C40F
    JSR AddToBasePeriod         ; C412
    RTS                         ; C415
LC416:
    LDA #$10                    ; C416
    SEC                         ; C418
    SBC $94                     ; C419
    STA $94                     ; C41B
    JSR ScalePitchStep          ; C41D
    JSR SubtractFromBasePeriod  ; C420
    RTS                         ; C423
ScalePitchStep:
; $94 = $94 * $07AF,X by repeated addition
    LDA $07AF,X                 ; C424
    TAX                         ; C427
    LDA $94                     ; C428
LC42A:
    DEX                         ; C42A
    BEQ LC433                   ; C42B
    CLC                         ; C42D
    ADC $94                     ; C42E
    JMP LC42A                   ; C430
LC433:
    LDX $0758                   ; C433
    STA $94                     ; C436
    RTS                         ; C438
AddToBasePeriod:
; $9E/$9F = the channel's base period + A
    CLC                         ; C439
    ADC $0791,X                 ; C43A
    STA $9E                     ; C43D
    BCC LC449                   ; C43F
    LDA $0794,X                 ; C441
    STA $9F                     ; C444
    INC $9F                     ; C446
    RTS                         ; C448
LC449:
    LDA $0794,X                 ; C449
    STA $9F                     ; C44C
    RTS                         ; C44E
SubtractFromBasePeriod:
; $9E/$9F = the channel's base period - $94
    LDA $0791,X                 ; C44F
    SEC                         ; C452
    SBC $94                     ; C453
    BCS LC461                   ; C455
    STA $9E                     ; C457
    LDA $0794,X                 ; C459
    STA $9F                     ; C45C
    DEC $9F                     ; C45E
    RTS                         ; C460
LC461:
    STA $9E                     ; C461
    LDA $0794,X                 ; C463
    STA $9F                     ; C466
    RTS                         ; C468
LC469:
    CMP #$FE                    ; C469
    BEQ LC47B                   ; C46B
    BCS LC4A0                   ; C46D
    INC $07B3,X                 ; C46F
    LDA $07B3,X                 ; C472
    STA $07B5,X                 ; C475
    JMP StepPitchEnvelope       ; C478
LC47B:
    INY                         ; C47B
    INC $07B7,X                 ; C47C
    LDA ($94),Y                 ; C47F
    CMP $07B7,X                 ; C481
    BNE LC497                   ; C484
    LDA #$00                    ; C486
    STA $07B7,X                 ; C488
    STA $07B5,X                 ; C48B
    INC $07B3,X                 ; C48E
    INC $07B3,X                 ; C491
    JMP StepPitchEnvelope       ; C494
LC497:
    LDA $07B5,X                 ; C497
    STA $07B3,X                 ; C49A
    JMP StepPitchEnvelope       ; C49D
LC4A0:
    LDA #$FF                    ; C4A0
    STA $07AD,X                 ; C4A2
    RTS                         ; C4A5
ReadChannelCommands:
; A = channel flags: bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0
    LSR A                       ; C4A6
    BCC ParseCommandsFormat0    ; C4A7
    JMP ParseCommandsFormat1    ; C4A9
ParseCommandsFormat0:
; channel data with flags bit 0 clear: $C0-$FF commands through a pointer table, other bytes are notes (StartChannelNote)
    LDA $0758                   ; C4AC
    CMP #$03                    ; C4AF
    BEQ LC4D9                   ; C4B1
    LDA ($92),Y                 ; C4B3
    AND #$F0                    ; C4B5
    CMP #$C0                    ; C4B7
    BCS LC4BE                   ; C4B9
    JMP StartChannelNote        ; C4BB
LC4BE:
    AND #$30                    ; C4BE
    LSR A                       ; C4C0
    LSR A                       ; C4C1
    LSR A                       ; C4C2
    TAX                         ; C4C3
    LDA LCDE1,X                 ; C4C4
    STA $94                     ; C4C7
    INX                         ; C4C9
    LDA LCDE1,X                 ; C4CA
    STA $95                     ; C4CD
    LDX $0758                   ; C4CF
    LDA ($92),Y                 ; C4D2
    AND #$0F                    ; C4D4
    JMP ($0094)                 ; C4D6
LC4D9:
    LDA ($92),Y                 ; C4D9
    AND #$F0                    ; C4DB
    CMP #$F0                    ; C4DD
    BNE LC4EF                   ; C4DF
    LDA ($92),Y                 ; C4E1
    AND #$0F                    ; C4E3
    CMP #$0B                    ; C4E5
    BCS LC4EC                   ; C4E7
    JMP SetNoteLengthFromStream ; C4E9
LC4EC:
    JMP RunChannelFlowCommand   ; C4EC
LC4EF:
    CMP #$E0                    ; C4EF
    BEQ LC535                   ; C4F1
    CMP #$D0                    ; C4F3
    BEQ LC4FA                   ; C4F5
    JMP SetNoteLengthFromStream ; C4F7
LC4FA:
    LDA ($92),Y                 ; C4FA
    AND #$0F                    ; C4FC
    STA $070D,X                 ; C4FE
    LDA $0713,X                 ; C501
    AND #$7F                    ; C504
    STA $0713,X                 ; C506
    INY                         ; C509
    JMP LC4D9                   ; C50A
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA ($92),Y                 ; C50D
    LSR A                       ; C50F
    .byte $4A
; data region $32C511-$32C52E (code): code reachable from executed code but not decoded: LSR fall-through at $C510, reached by BEQ at $C8E4
    .byte $4A,$4A,$C9,$0F,$D0,$06,$A9,$0F,$8D,$15,$40,$60,$C9,$0C,$D0,$01
    .byte $60,$AA,$AD,$16,$07,$30,$38,$BD,$BB,$CD,$AE,$58,$07,$C9,$37
; data region $32C530-$32C534 (code): code reachable from executed code but not decoded: CMP fall-through at $C52E, reached by BEQ at $C8E4
    .byte $B0,$35,$4C,$FA,$CC
LC535:
    LDA $0713,X                 ; C535
    ORA #$80                    ; C538
    STA $0713,X                 ; C53A
    LDA ($92),Y                 ; C53D
    AND #$0F                    ; C53F
    CMP #$04                    ; C541
    BNE LC54E                   ; C543
    LDA #$03                    ; C545
    STA $0784                   ; C547
LC54A:
    INY                         ; C54A
    JMP LC4D9                   ; C54B
LC54E:
    CMP #$03                    ; C54E
    BNE LC557                   ; C550
    LDA #$0F                    ; C552
    STA $0784                   ; C554
LC557:
    BNE LC54A                   ; C557
    LDA #$1B                    ; C559
    STA $0784                   ; C55B
    BNE LC54A                   ; C55E
    TXA                         ; C560
    CLC                         ; C561
    ADC $0784                   ; C562
    BNE LC570                   ; C565
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; C567
    SBC #$35                    ; C568
    STA $075E                   ; C56A
    LDA $075E                   ; C56D
LC570:
    ASL A                       ; C570
    ASL A                       ; C571
    TAX                         ; C572
    LDA #$0F                    ; C573
    STA SND_CHN                 ; C575
    LDA LD00F,X                 ; C578
    STA DMC_FREQ                ; C57B
    LDA LD010,X                 ; C57E
    STA DMC_RAW                 ; C581
    LDA LD011,X                 ; C584
    STA DMC_START               ; C587
    LDA LD012,X                 ; C58A
    STA DMC_LEN                 ; C58D
    LDA #$1F                    ; C590
    STA SND_CHN                 ; C592
    LDX #$03                    ; C595
    RTS                         ; C597
ParseCommandsFormat1:
; channel data with flags bit 0 set: $F0-$FA notes, $FB-$FF flow commands (RunChannelFlowCommand), high nibble 0 sets length/duty/sweep
    LDA ($92),Y                 ; C598
    CMP #$E6                    ; C59A
    BCS LC5A1                   ; C59C
    JMP LC5B6                   ; C59E
LC5A1:
    CMP #$F0                    ; C5A1
    BCC LC5B2                   ; C5A3
    AND #$0F                    ; C5A5
    CMP #$0B                    ; C5A7
    BCC LC5AE                   ; C5A9
    JMP RunChannelFlowCommand   ; C5AB
LC5AE:
    LDA ($92),Y                 ; C5AE
    BNE LC5B6                   ; C5B0
LC5B2:
    CPX #$05                    ; C5B2
    BEQ LC5B6                   ; C5B4
LC5B6:
    AND #$F0                    ; C5B6
    CMP #$00                    ; C5B8
    BNE LC62F                   ; C5BA
    LDA ($92),Y                 ; C5BC
    AND #$0F                    ; C5BE
    BNE LC5C5                   ; C5C0
    JMP LC62F                   ; C5C2
LC5C5:
    STA $070D,X                 ; C5C5
    LDA $0713,X                 ; C5C8
    AND #$F9                    ; C5CB
    STA $0713,X                 ; C5CD
    INY                         ; C5D0
    LDA ($92),Y                 ; C5D1
    CPX #$02                    ; C5D3
    BEQ LC61D                   ; C5D5
    CPX #$05                    ; C5D7
    BNE LC5E3                   ; C5D9
    LDA #$30                    ; C5DB
    STA $0767,X                 ; C5DD
    JMP LC627                   ; C5E0
LC5E3:
    STA $0767,X                 ; C5E3
    INY                         ; C5E6
    LDA ($92),Y                 ; C5E7
    CMP #$88                    ; C5E9
    BEQ LC610                   ; C5EB
    LDA $0713,X                 ; C5ED
    ORA #$80                    ; C5F0
    STA $0713,X                 ; C5F2
    LDA ($92),Y                 ; C5F5
LC5F7:
    CPX #$04                    ; C5F7
    BNE LC5FE                   ; C5F9
    STA $077A                   ; C5FB
LC5FE:
    JSR GetChannelRegOffset     ; C5FE
    BCS LC609                   ; C601
    STA SQ1_SWEEP,X             ; C603
    JSR ApuWriteDelay           ; C606
LC609:
    LDX $0758                   ; C609
    INY                         ; C60C
LC60D:
    JMP ParseCommandsFormat1    ; C60D
LC610:
    LDA $0713,X                 ; C610
    AND #$7F                    ; C613
    STA $0713,X                 ; C615
    LDA #$7F                    ; C618
    JMP LC5F7                   ; C61A
LC61D:
    STA TRI_LINEAR              ; C61D
    JSR ApuWriteDelay           ; C620
    INY                         ; C623
    JMP ParseCommandsFormat1    ; C624
LC627:
    CMP #$00                    ; C627
    BNE LC60D                   ; C629
    INY                         ; C62B
    JMP ParseCommandsFormat1    ; C62C
LC62F:
    CPX #$05                    ; C62F
    BNE LC63A                   ; C631
    LDA ($92),Y                 ; C633
    CMP #$10                    ; C635
    BNE LC63A                   ; C637
    INY                         ; C639
LC63A:
    LDA $070D,X                 ; C63A
    STA $0701,X                 ; C63D
    LDA ($92),Y                 ; C640
    CPX #$02                    ; C642
    BEQ LC669                   ; C644
    LSR A                       ; C646
    LSR A                       ; C647
    LSR A                       ; C648
    LSR A                       ; C649
    STA $0761,X                 ; C64A
    CPX #$05                    ; C64D
    BEQ LC65B                   ; C64F
    LDA $0767,X                 ; C651
    AND #$10                    ; C654
    BEQ LC685                   ; C656
    LDA $0761,X                 ; C658
LC65B:
    ORA $0767,X                 ; C65B
LC65E:
    JSR GetChannelRegOffset     ; C65E
    BCS LC669                   ; C661
    STA SQ1_VOL,X               ; C663
    JSR ApuWriteDelay           ; C666
LC669:
    LDX $0758                   ; C669
    LDA ($92),Y                 ; C66C
    AND #$0F                    ; C66E
    CPX #$05                    ; C670
    BEQ LC67D                   ; C672
    STA $9F                     ; C674
    LDA ($92),Y                 ; C676
    BEQ LC67D                   ; C678
    INY                         ; C67A
    LDA ($92),Y                 ; C67B
LC67D:
    STA $9E                     ; C67D
    JSR WriteChannelPeriod      ; C67F
    JMP SaveChannelStreamPos    ; C682
LC685:
    LDA $0767,X                 ; C685
    JMP LC65E                   ; C688
LC68B:
    LDA ($92),Y                 ; C68B
    AND #$0F                    ; C68D
    TAX                         ; C68F
    INX                         ; C690
    LDA #$00                    ; C691
    STA $0764                   ; C693
    LDA $0763                   ; C696
    STA $94                     ; C699
    BEQ LC6B4                   ; C69B
    CMP #$80                    ; C69D
    BCS LC6CB                   ; C69F
    INC $94                     ; C6A1
    LDA $94                     ; C6A3
LC6A5:
    DEX                         ; C6A5
    BEQ LC6B0                   ; C6A6
    CLC                         ; C6A8
    ADC $94                     ; C6A9
    BCS LC6B4                   ; C6AB
    JMP LC6A5                   ; C6AD
LC6B0:
    CMP #$80                    ; C6B0
    BCC LC6B6                   ; C6B2
LC6B4:
    LDA #$90                    ; C6B4
LC6B6:
    STA TRI_LINEAR              ; C6B6
    JSR ApuWriteDelay           ; C6B9
    STA $0789                   ; C6BC
    LDX $0758                   ; C6BF
    LDA $0772,X                 ; C6C2
    BPL LC6C8                   ; C6C5
    RTS                         ; C6C7
LC6C8:
    JMP LC769                   ; C6C8
LC6CB:
    SEC                         ; C6CB
    SBC #$80                    ; C6CC
    JMP LC6B6                   ; C6CE
LC6D1:
    LDA #$01                    ; C6D1
    STA $0799,X                 ; C6D3
    LDA $0761,X                 ; C6D6
    JSR SetChannelVolume        ; C6D9
    LDA $0797,X                 ; C6DC
    AND #$0F                    ; C6DF
    STA $079B,X                 ; C6E1
    LDA $0713,X                 ; C6E4
    AND #$BB                    ; C6E7
    ORA #$02                    ; C6E9
    STA $0713,X                 ; C6EB
    LDA $0772,X                 ; C6EE
    AND #$DF                    ; C6F1
    STA $0772,X                 ; C6F3
    JMP LC769                   ; C6F6
SelectNoteVolumeFlags:
; at a note start: $0772,X bit 5 = bit 0 of $07B9,X
    LDA $0772,X                 ; C6F9
    AND #$DF                    ; C6FC
    STA $0772,X                 ; C6FE
    LDA $07B9,X                 ; C701
    LSR A                       ; C704
    BCC LC70F                   ; C705
    LDA $0772,X                 ; C707
    ORA #$20                    ; C70A
    STA $0772,X                 ; C70C
LC70F:
    RTS                         ; C70F
LC710:
    AND #$7F                    ; C710
    STA $96                     ; C712
    TXA                         ; C714
    SEC                         ; C715
    SBC $96                     ; C716
    BCS LC782                   ; C718
    SEC                         ; C71A
    SBC #$E8                    ; C71B
    TAX                         ; C71D
    LDA LCDE9,X                 ; C71E
    STA $9E                     ; C721
    INX                         ; C723
    LDA LCDE9,X                 ; C724
    STA $9F                     ; C727
    JMP LC78E                   ; C729
StartChannelNote:
; note command: SetNoteLengthFromStream, envelopes reset, then the period; channel 2 goes to the triangle path
    JSR SetNoteLengthFromStream ; C72C
    CPX #$02                    ; C72F
    BNE LC736                   ; C731
    JMP LC68B                   ; C733
LC736:
    JSR SelectNoteVolumeFlags   ; C736
    LDA $0797,X                 ; C739
    BMI LC6D1                   ; C73C
    LDA #$00                    ; C73E
    STA $07BF,X                 ; C740
    STA $079B,X                 ; C743
    STA $079F,X                 ; C746
    STA $079D,X                 ; C749
    STA $0799,X                 ; C74C
    INC $0799,X                 ; C74F
    STY $96                     ; C752
    JSR StepVolumeEnvelope      ; C754
    LDY $96                     ; C757
    LDA $0713,X                 ; C759
    AND #$B9                    ; C75C
    STA $0713,X                 ; C75E
    LDA $0772,X                 ; C761
    AND #$DF                    ; C764
    STA $0772,X                 ; C766
LC769:
    LDA ($92),Y                 ; C769
    AND #$F0                    ; C76B
    LSR A                       ; C76D
    LSR A                       ; C76E
    LSR A                       ; C76F
    TAX                         ; C770
    TYA                         ; C771
    PHA                         ; C772
    LDY $0758                   ; C773
    LDA $078E,Y                 ; C776
    BEQ LC783                   ; C779
    BMI LC710                   ; C77B
    TXA                         ; C77D
    CLC                         ; C77E
    ADC $078E,Y                 ; C77F
LC782:
    TAX                         ; C782
LC783:
    LDA LCE01,X                 ; C783
    STA $9E                     ; C786
    INX                         ; C788
    LDA LCE01,X                 ; C789
    STA $9F                     ; C78C
LC78E:
    PLA                         ; C78E
    TAY                         ; C78F
    LDX $0758                   ; C790
    LDA $078B,X                 ; C793
    TAX                         ; C796
LC797:
    CPX #$05                    ; C797
    BEQ LC7A2                   ; C799
    LSR $9F                     ; C79B
    ROR $9E                     ; C79D
    INX                         ; C79F
    BNE LC797                   ; C7A0
LC7A2:
    LDX $0758                   ; C7A2
    LDA $9E                     ; C7A5
    STA $0791,X                 ; C7A7
    LDA $9F                     ; C7AA
    STA $0794,X                 ; C7AC
    CPX #$02                    ; C7AF
    BEQ LC7CE                   ; C7B1
    LDA $07BB,X                 ; C7B3
    BMI LC7BB                   ; C7B6
    JSR RecordPeriodHistory     ; C7B8
LC7BB:
    LDA $0772,X                 ; C7BB
    AND #$10                    ; C7BE
    BEQ LC7CE                   ; C7C0
    LDA $07AB,X                 ; C7C2
    BNE LC7CE                   ; C7C5
    TYA                         ; C7C7
    PHA                         ; C7C8
    JSR StepPitchEnvelope       ; C7C9
    PLA                         ; C7CC
    TAY                         ; C7CD
LC7CE:
    JSR WriteChannelPeriod      ; C7CE
    JMP SaveChannelStreamPos    ; C7D1
WriteChannelPeriod:
; ApplyPeriodOffset, then the period $9F (with length bit $08, only on a change) and $9E to the channel's SQ1_HI/LO
    CPX #$05                    ; C7D4
    BEQ WritePeriodRegisters    ; C7D6
    JSR ApplyPeriodOffset       ; C7D8
    CPX #$02                    ; C7DB
    BEQ WritePeriodRegisters    ; C7DD
    LDA $0772,X                 ; C7DF
    AND #$10                    ; C7E2
    BEQ LC7EE                   ; C7E4
    LDA $07AD,X                 ; C7E6
    CMP #$FF                    ; C7E9
    BNE LC7EE                   ; C7EB
    RTS                         ; C7ED
LC7EE:
    LDA $9F                     ; C7EE
    CMP $0755,X                 ; C7F0
    BNE LC807                   ; C7F3
    LDA $0713,X                 ; C7F5
    AND #$81                    ; C7F8
    CMP #$81                    ; C7FA
    BEQ WritePeriodRegisters    ; C7FC
    LDA $0767,X                 ; C7FE
    AND #$10                    ; C801
    BNE LC817                   ; C803
WritePeriodRegisters:
; entry inside WriteChannelPeriod that skips the change test: $9F (| $08) to SQ1_HI ($0755,X kept) and $9E to SQ1_LO
    LDA $9F                     ; C805
LC807:
    STA $0755,X                 ; C807
    ORA #$08                    ; C80A
    JSR GetChannelRegOffset     ; C80C
    BCS LC817                   ; C80F
    STA SQ1_HI,X                ; C811
    JSR ApuWriteDelay           ; C814
LC817:
    LDA $9E                     ; C817
    LDX $0758                   ; C819
    CPX #$02                    ; C81C
    BCS LC823                   ; C81E
    STA $07A9,X                 ; C820
LC823:
    JSR GetChannelRegOffset     ; C823
    BCS LC82E                   ; C826
    STA SQ1_LO,X                ; C828
    JSR ApuWriteDelay           ; C82B
LC82E:
    LDX $0758                   ; C82E
    RTS                         ; C831
RecordPeriodHistory:
; stores the period $9E/$9F in the channel's 4-entry history ring, index + 1 mod 4
    STY $94                     ; C832
    LDA $07BD,X                 ; C834
    CPX #$01                    ; C837
    BNE LC83D                   ; C839
    ORA #$04                    ; C83B
LC83D:
    TAY                         ; C83D
    LDA $9F                     ; C83E
    STA $07C9,Y                 ; C840
    LDA $9E                     ; C843
    STA $07C1,Y                 ; C845
    LDA $07BB,X                 ; C848
    AND #$40                    ; C84B
    BEQ LC86A                   ; C84D
    LDA $07BB,X                 ; C84F
    AND #$BF                    ; C852
    STA $07BB,X                 ; C854
    LDA #$03                    ; C857
    STA $96                     ; C859
LC85B:
    INY                         ; C85B
    LDA $9F                     ; C85C
    STA $07C9,Y                 ; C85E
    LDA $9E                     ; C861
    STA $07C1,Y                 ; C863
    DEC $96                     ; C866
    BNE LC85B                   ; C868
LC86A:
    LDY $94                     ; C86A
    INC $07BD,X                 ; C86C
    LDA $07BD,X                 ; C86F
    AND #$03                    ; C872
    STA $07BD,X                 ; C874
    RTS                         ; C877
ApplyPeriodOffset:
; adds the channel's signed offset to the period $9E/$9F
    LDA $0786,X                 ; C878
    STA $94                     ; C87B
    BEQ LC890                   ; C87D
    BPL LC891                   ; C87F
    AND #$7F                    ; C881
    STA $94                     ; C883
    LDA $9E                     ; C885
    CLC                         ; C887
    ADC $94                     ; C888
    STA $9E                     ; C88A
    BCC LC890                   ; C88C
    INC $9F                     ; C88E
LC890:
    RTS                         ; C890
LC891:
    LDA $9E                     ; C891
    SEC                         ; C893
    SBC $94                     ; C894
    STA $9E                     ; C896
    BCS LC89C                   ; C898
    DEC $9F                     ; C89A
LC89C:
    RTS                         ; C89C
LC89D:
    JSR SaveChannelStreamPos    ; C89D
    DEY                         ; C8A0
    JMP PlayDrumNote            ; C8A1
SetNoteLengthFromStream:
; low nibble of the stream byte times $070D,X -> note length $0701,X
    LDA ($92),Y                 ; C8A4
    AND #$0F                    ; C8A6
SetNoteLength:
; note length $0701,X = A times the channel tempo $070D,X (entry after SetNoteLengthFromStream reads the nibble)
    STA $94                     ; C8A8
    BEQ LC8B9                   ; C8AA
    LDA $070D,X                 ; C8AC
LC8AF:
    CLC                         ; C8AF
    ADC $070D,X                 ; C8B0
    DEC $94                     ; C8B3
    BNE LC8AF                   ; C8B5
    BEQ LC8BC                   ; C8B7
LC8B9:
    LDA $070D,X                 ; C8B9
LC8BC:
    STA $0701,X                 ; C8BC
    CPX #$02                    ; C8BF
    BCS LC8DE                   ; C8C1
    LDA $0772,X                 ; C8C3
    AND #$10                    ; C8C6
    BEQ LC8DE                   ; C8C8
    LDA $07AB,X                 ; C8CA
    STA $07AD,X                 ; C8CD
    INC $07AD,X                 ; C8D0
    LDA #$00                    ; C8D3
    STA $07B3,X                 ; C8D5
    STA $07B7,X                 ; C8D8
    STA $07B5,X                 ; C8DB
LC8DE:
    CPX #$02                    ; C8DE
    BEQ LC8F4                   ; C8E0
    CPX #$03                    ; C8E2
    BEQ LC89D                   ; C8E4
    LDA $07A3,X                 ; C8E6
    JSR ScaleNoteLength         ; C8E9
    STA $07A1,X                 ; C8EC
    LDA #$01                    ; C8EF
    STA $07A7,X                 ; C8F1
LC8F4:
    RTS                         ; C8F4
ScaleNoteLength:
; note length * (A & $0F) / 16 into A
    AND #$0F                    ; C8F5
    STA $94                     ; C8F7
    LDA #$00                    ; C8F9
    STA $96                     ; C8FB
    STA $97                     ; C8FD
LC8FF:
    DEC $94                     ; C8FF
    BMI LC911                   ; C901
    CLC                         ; C903
    LDA $0701,X                 ; C904
    ADC $96                     ; C907
    STA $96                     ; C909
    BCC LC8FF                   ; C90B
    INC $97                     ; C90D
    BNE LC8FF                   ; C90F
LC911:
    ASL A                       ; C911
    ROL $97                     ; C912
    ASL A                       ; C914
    ROL $97                     ; C915
    ASL A                       ; C917
    ROL $97                     ; C918
    ASL A                       ; C91A
    ROL $97                     ; C91B
    LDA $97                     ; C91D
    RTS                         ; C91F
GetChannelRegOffset:
; X = channel -> APU register offset from a table; carry set for channel 0 while $070B is busy
    PHA                         ; C920
    CPX #$00                    ; C921
    BEQ LC92C                   ; C923
LC925:
    CLC                         ; C925
LC926:
    LDA LCDC7,X                 ; C926
    TAX                         ; C929
    PLA                         ; C92A
    RTS                         ; C92B
LC92C:
    LDA $070B                   ; C92C
    BEQ LC925                   ; C92F
    SEC                         ; C931
    BNE LC926                   ; C932
LC934:
    JSR SetNoteLength           ; C934
    LDA #$00                    ; C937
    CPX #$02                    ; C939
    BNE LC943                   ; C93B
    JSR SilenceTriangle         ; C93D
    JMP LC950                   ; C940
LC943:
    LDA #$30                    ; C943
    JSR GetChannelRegOffset     ; C945
    BCS LC950                   ; C948
    STA SQ1_VOL,X               ; C94A
    JSR ApuWriteDelay           ; C94D
LC950:
    LDX $0758                   ; C950
    LDA $0713,X                 ; C953
    ORA #$40                    ; C956
    STA $0713,X                 ; C958
    JMP SaveChannelStreamPos    ; C95B
LC95E:
    STA $070D,X                 ; C95E
    INY                         ; C961
    LDA ($92),Y                 ; C962
    CPX #$02                    ; C964
    BEQ LC9BD                   ; C966
    AND #$F0                    ; C968
    STA $0767,X                 ; C96A
    LDA ($92),Y                 ; C96D
    AND #$0F                    ; C96F
    STA $0761,X                 ; C971
    INY                         ; C974
    LDA ($92),Y                 ; C975
    AND #$40                    ; C977
    BNE LC980                   ; C979
    LDA ($92),Y                 ; C97B
    JMP LC98C                   ; C97D
LC980:
    LDA $0772,X                 ; C980
    ORA #$80                    ; C983
    STA $0772,X                 ; C985
    LDA ($92),Y                 ; C988
    AND #$BF                    ; C98A
LC98C:
    STA $0797,X                 ; C98C
    BPL LC995                   ; C98F
    LDA #$00                    ; C991
    BEQ LC998                   ; C993
LC995:
    LDA $0761,X                 ; C995
LC998:
    STA $076D,X                 ; C998
    INY                         ; C99B
    LDA ($92),Y                 ; C99C
    AND #$0F                    ; C99E
    STA $07A3,X                 ; C9A0
    LDA ($92),Y                 ; C9A3
    LSR A                       ; C9A5
    LSR A                       ; C9A6
    LSR A                       ; C9A7
    LSR A                       ; C9A8
    STA $07A5,X                 ; C9A9
    LDA $07A5,X                 ; C9AC
    BNE LC9B6                   ; C9AF
    LDA #$01                    ; C9B1
    STA $07A5,X                 ; C9B3
LC9B6:
    STA $07A7,X                 ; C9B6
    INY                         ; C9B9
    JMP ParseCommandsFormat0    ; C9BA
LC9BD:
    STA $0763                   ; C9BD
    INY                         ; C9C0
    JMP ParseCommandsFormat0    ; C9C1
LC9C4:
    STA $94                     ; C9C4
    LDA $0772,X                 ; C9C6
    AND #$7F                    ; C9C9
    STA $0772,X                 ; C9CB
    LDA $94                     ; C9CE
    CMP #$06                    ; C9D0
    BCS LC9DB                   ; C9D2
    STA $078B,X                 ; C9D4
    INY                         ; C9D7
    JMP ParseCommandsFormat0    ; C9D8
LC9DB:
    AND #$0F                    ; C9DB
    SEC                         ; C9DD
    SBC #$06                    ; C9DE
    ASL A                       ; C9E0
    TAX                         ; C9E1
    LDA LC9F3,X                 ; C9E2
    STA $94                     ; C9E5
    INX                         ; C9E7
    LDA LC9F3,X                 ; C9E8
    STA $95                     ; C9EB
    LDX $0758                   ; C9ED
    JMP ($0094)                 ; C9F0
LC9F3:
; data region $32C9F3-$32CA06 (table): sound command jump table: 10 words, index (command & $0F) - 6 for $E6-$EF (code at $C9DB)
    .addr LCA07                 ; C9F3
    .addr LCA1E                 ; C9F5
    .addr LCA30                 ; C9F7
    .addr LCA34                 ; C9F9
    .addr LCA66                 ; C9FB
    .addr LCA79                 ; C9FD
    .byte $C9,$CA,$F9,$CA,$06,$CB,$F9,$CA
LCA07:
; data region $32CA07-$32CA33 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $C9DB
    .byte $C8,$B1,$92,$9D,$0D,$07,$BD,$72,$07,$10,$08,$BD,$0D,$07,$29,$0F
    .byte $9D,$0D,$07,$C8,$4C,$AC,$C4
LCA1E:
    .byte $C8,$B1,$92,$9D,$97,$07,$BD,$72,$07,$29,$7F,$9D,$72,$07,$C8,$4C
    .byte $AC,$C4
LCA30:
    .byte $C8,$4C,$9C,$C9
LCA34:
    INY                         ; CA34
    LDA ($92),Y                 ; CA35
    BEQ LCA4E                   ; CA37
    AND #$0F                    ; CA39
    BEQ LCA5E                   ; CA3B
    LDA ($92),Y                 ; CA3D
    STA $07B9,X                 ; CA3F
    LDA $0772,X                 ; CA42
    ORA #$20                    ; CA45
    STA $0772,X                 ; CA47
LCA4A:
    INY                         ; CA4A
    JMP ParseCommandsFormat0    ; CA4B
LCA4E:
    LDA $0772,X                 ; CA4E
    AND #$DF                    ; CA51
    STA $0772,X                 ; CA53
    LDA #$00                    ; CA56
    STA $07B9,X                 ; CA58
    JMP LCA4A                   ; CA5B
LCA5E:
    LDA ($92),Y                 ; CA5E
    STA $0767,X                 ; CA60
    JMP LCA4A                   ; CA63
LCA66:
    INY                         ; CA66
    LDA ($92),Y                 ; CA67
    BMI LCA73                   ; CA69
    ASL A                       ; CA6B
LCA6C:
    STA $078E,X                 ; CA6C
    INY                         ; CA6F
    JMP ParseCommandsFormat0    ; CA70
LCA73:
    ASL A                       ; CA73
    ORA #$80                    ; CA74
    JMP LCA6C                   ; CA76
LCA79:
; data region $32CA79-$32CB14 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $C9DB
    .byte $C8,$B1,$92,$F0,$3F,$38,$E9,$50,$9D,$B1,$07,$BD,$72,$07,$09,$10
    .byte $9D,$72,$07,$C8,$B1,$92,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$94,$C6,$94,$F0,$0D,$BD,$0D,$07,$18,$7D,$0D,$07,$C6,$94,$D0
    .byte $F9,$F0,$03,$BD,$0D,$07,$9D,$AB,$07,$B1,$92,$29,$0F,$9D,$AF,$07
    .byte $C8,$4C,$AC,$C4,$BD,$72,$07,$29,$EF,$9D,$72,$07,$C8,$4C,$AC,$C4
    .byte $C8,$BD,$72,$07,$10,$08,$B1,$92,$29,$0F,$F0,$1D,$D0,$04,$B1,$92
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$BB,$07
    .byte $A9,$00,$9D,$BD,$07,$C8,$4C,$AC,$C4,$A9,$80,$9D,$BB,$07,$D0,$F5
    .byte $C8,$B1,$92,$9D,$86,$07,$BD,$13,$07,$C8,$4C,$AC,$C4,$C8,$B1,$92
    .byte $8D,$6A,$07,$A9,$00,$8D,$70,$07,$C8,$4C,$AC,$C4
LCB15:
    LDA $0731,X                 ; CB15
    STA $0725,X                 ; CB18
    LDA $0737,X                 ; CB1B
    STA $072B,X                 ; CB1E
    JMP LCB57                   ; CB21
LCB24:
    INY                         ; CB24
    LDA ($92),Y                 ; CB25
    CMP #$FF                    ; CB27
    BNE LCB4D                   ; CB29
    INY                         ; CB2B
    LDA ($92),Y                 ; CB2C
    STA $0725,X                 ; CB2E
    STA $94                     ; CB31
    INY                         ; CB33
    LDA ($92),Y                 ; CB34
    STA $072B,X                 ; CB36
    STA $93                     ; CB39
    LDA $94                     ; CB3B
    STA $92                     ; CB3D
    LDY #$00                    ; CB3F
LCB41:
    LDA $0713,X                 ; CB41
    LSR A                       ; CB44
    BCS LCB4A                   ; CB45
    JMP ParseCommandsFormat0    ; CB47
LCB4A:
    JMP ParseCommandsFormat1    ; CB4A
LCB4D:
    INC $0719,X                 ; CB4D
    CMP $0719,X                 ; CB50
    BEQ LCB65                   ; CB53
    BCS LCB15                   ; CB55
LCB57:
    LDY #$00                    ; CB57
    LDA $0725,X                 ; CB59
    STA $92                     ; CB5C
    LDA $072B,X                 ; CB5E
    STA $93                     ; CB61
    BNE LCB41                   ; CB63
LCB65:
    LDA #$00                    ; CB65
    STA $0719,X                 ; CB67
    LDA $0713,X                 ; CB6A
    AND #$F7                    ; CB6D
    STA $0713,X                 ; CB6F
    INY                         ; CB72
    TYA                         ; CB73
    CLC                         ; CB74
    ADC $92                     ; CB75
    STA $92                     ; CB77
    LDA #$00                    ; CB79
    TAY                         ; CB7B
    ADC $93                     ; CB7C
    STA $93                     ; CB7E
    LDA $0713,X                 ; CB80
    LSR A                       ; CB83
    BCS LCB89                   ; CB84
    JMP ParseCommandsFormat0    ; CB86
LCB89:
    LDA $0713,X                 ; CB89
    AND #$FB                    ; CB8C
    STA $0713,X                 ; CB8E
    JMP ParseCommandsFormat1    ; CB91
RunChannelFlowCommand:
; commands $FB-$FF of the channel data: loop start/repeat, call/return, end
    CMP #$0E                    ; CB94
    BEQ LCB24                   ; CB96
    BCC LCB9D                   ; CB98
    JMP LCC19                   ; CB9A
LCB9D:
    CMP #$0D                    ; CB9D
    BEQ LCBDA                   ; CB9F
    CMP #$0C                    ; CBA1
    BEQ LCBCE                   ; CBA3
    CMP #$0B                    ; CBA5
    BEQ LCBB4                   ; CBA7
    LDA ($92),Y                 ; CBA9
    AND #$0F                    ; CBAB
    STA $076D,X                 ; CBAD
    INY                         ; CBB0
    JMP ParseCommandsFormat0    ; CBB1
LCBB4:
    INY                         ; CBB4
    TYA                         ; CBB5
    CLC                         ; CBB6
    ADC $92                     ; CBB7
    STA $0731,X                 ; CBB9
    LDA #$00                    ; CBBC
    ADC $93                     ; CBBE
    STA $0737,X                 ; CBC0
    LDA $0713,X                 ; CBC3
    ORA #$08                    ; CBC6
    STA $0713,X                 ; CBC8
    JMP ReadChannelCommands     ; CBCB
LCBCE:
    INY                         ; CBCE
    LDA $0713,X                 ; CBCF
    AND #$DF                    ; CBD2
    STA $0713,X                 ; CBD4
    JMP ReadChannelCommands     ; CBD7
LCBDA:
    LDA $0713,X                 ; CBDA
    AND #$20                    ; CBDD
    BEQ LCBE4                   ; CBDF
    JMP LCC02                   ; CBE1
LCBE4:
    JSR ReadChannelStreamPtr    ; CBE4
    INY                         ; CBE7
    TYA                         ; CBE8
    CLC                         ; CBE9
    ADC $92                     ; CBEA
    STA $0749,X                 ; CBEC
    LDA #$00                    ; CBEF
    TAY                         ; CBF1
    ADC $93                     ; CBF2
    STA $074F,X                 ; CBF4
    LDA $0713,X                 ; CBF7
    ORA #$20                    ; CBFA
    STA $0713,X                 ; CBFC
    JMP LCB57                   ; CBFF
LCC02:
    LDA $0749,X                 ; CC02
    STA $92                     ; CC05
    LDA $074F,X                 ; CC07
    STA $93                     ; CC0A
    LDA $0713,X                 ; CC0C
    AND #$DF                    ; CC0F
    STA $0713,X                 ; CC11
    LDY #$00                    ; CC14
    JMP ReadChannelCommands     ; CC16
LCC19:
    LDA $0707,X                 ; CC19
    STA $96                     ; CC1C
    LDA #$00                    ; CC1E
    STA $0707,X                 ; CC20
    TXA                         ; CC23
    ASL A                       ; CC24
    TAX                         ; CC25
    LDA LCDD5,X                 ; CC26
    STA $94                     ; CC29
    INX                         ; CC2B
    LDA LCDD5,X                 ; CC2C
    STA $95                     ; CC2F
    LDX $0758                   ; CC31
    JMP ($0094)                 ; CC34
LCC37:
    LDA #$30                    ; CC37
    JSR GetChannelRegOffset     ; CC39
    BCS LCC44                   ; CC3C
    STA SQ1_VOL,X               ; CC3E
    JSR ApuWriteDelay           ; CC41
LCC44:
    LDX $0758                   ; CC44
    RTS                         ; CC47
SilenceTriangle:
; $4015 = $0B, triangle linear 0, $4015 = $0F
    LDA #$0B                    ; CC48
    STA SND_CHN                 ; CC4A
    LDA #$00                    ; CC4D
    STA TRI_LINEAR              ; CC4F
    LDA #$0F                    ; CC52
    STA SND_CHN                 ; CC54
    RTS                         ; CC57
LCC58:
    LDX $075D                   ; CC58
    LDA #$30                    ; CC5B
    STA SQ1_VOL,X               ; CC5D
    JSR ApuWriteDelay           ; CC60
    LDA #$7F                    ; CC63
    STA SQ1_SWEEP,X             ; CC65
    JSR ApuWriteDelay           ; CC68
    LDA $0717                   ; CC6B
    AND #$F9                    ; CC6E
    STA $0717                   ; CC70
    STX $078A                   ; CC73
    LDA $0707,X                 ; CC76
    BEQ LCC81                   ; CC79
    LDY $075D                   ; CC7B
    JSR RestoreChannelVolume    ; CC7E
LCC81:
    LDX $0758                   ; CC81
    RTS                         ; CC84
LCC85:
    .byte $A9
; data region $32CC86-$32CC8D (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $CC23
    .byte $30,$8D,$0C,$40,$20,$AB,$CC,$60
SaveChannelStreamPos:
; ($92)+Y+1 -> stream pointer $0725/$072B,X
    INY                         ; CC8E
    TYA                         ; CC8F
    CLC                         ; CC90
    ADC $92                     ; CC91
    STA $0725,X                 ; CC93
    LDA #$00                    ; CC96
    ADC $93                     ; CC98
    STA $072B,X                 ; CC9A
    RTS                         ; CC9D
ReadChannelStreamPtr:
; next two stream bytes -> stream pointer $0725/$072B,X
    INY                         ; CC9E
    LDA ($92),Y                 ; CC9F
    STA $0725,X                 ; CCA1
    INY                         ; CCA4
    LDA ($92),Y                 ; CCA5
    STA $072B,X                 ; CCA7
    RTS                         ; CCAA
ApuWriteDelay:
; ten NOPs and RTS, called after every APU register write
    NOP                         ; CCAB
    NOP                         ; CCAC
    NOP                         ; CCAD
    NOP                         ; CCAE
    NOP                         ; CCAF
    NOP                         ; CCB0
    NOP                         ; CCB1
    NOP                         ; CCB2
    NOP                         ; CCB3
    NOP                         ; CCB4
    RTS                         ; CCB5
UpdateSound:
; sound request $07CD: $FF none, $FE stop all channels, else StartRequestedSound; then UpdateSoundChannels
    JSR CheckPowerOff           ; CCB6
    LDA $07CD                   ; CCB9
    CMP #$FF                    ; CCBC
    BEQ LCCCC                   ; CCBE
    CMP #$FE                    ; CCC0
    BEQ LCCD0                   ; CCC2
    JSR StartRequestedSound     ; CCC4
    LDA #$FF                    ; CCC7
    STA $07CD                   ; CCC9
LCCCC:
    JSR UpdateSoundChannels     ; CCCC
    RTS                         ; CCCF
LCCD0:
    LDA #$00                    ; CCD0
    STA $0707                   ; CCD2
    STA $0708                   ; CCD5
    STA $0709                   ; CCD8
    STA $070A                   ; CCDB
    STA $070B                   ; CCDE
    STA $070C                   ; CCE1
    JSR SilenceApu              ; CCE4
    JSR UpdateSoundChannels     ; CCE7
    LDA #$FF                    ; CCEA
    STA $07CD                   ; CCEC
    RTS                         ; CCEF
StartRequestedSound:
; StartSound with the table entry for request $07CD
    LDY $07CD                   ; CCF0
    LDA LD09C,Y                 ; CCF3
    JSR StartSound              ; CCF6
    RTS                         ; CCF9
    .byte $8D
; data region $32CCFB-$32CD0B (code): code reachable from executed code but not decoded: JMP at $C532, reached by BEQ at $C8E4
    .byte $CB,$07,$A9,$3D,$20,$0C,$CD,$AD,$CB,$07,$20,$45,$C0,$A8,$A9,$07
    .byte $60
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; called first thing by UpdateSoundChannel, which reloads A
    LDY #$31                    ; CD0C
    CMP #$32                    ; CD0E
    BEQ LCD18                   ; CD10
    CMP #$36                    ; CD12
    BEQ LCD18                   ; CD14
    LDY #$3D                    ; CD16
LCD18:
    LDA #$07                    ; CD18
    RTS                         ; CD1A
CheckPowerOff:
; CheckPowerSwitch, then UpdateIdleTimer (first call of UpdateSound)
    JSR CheckPowerSwitch        ; CD1B
    JSR UpdateIdleTimer         ; CD1E
    RTS                         ; CD21
CheckPowerSwitch:
; $412C bit 7 against the last state in $0FF0: on a change, power off or back to the menu
    LDA $0FF0                   ; CD22
    EOR VT_412C                 ; CD25
    AND #$80                    ; CD28
    BEQ LCD60                   ; CD2A
    LDA VT_412C                 ; CD2C
    AND #$80                    ; CD2F
    STA $0FF0                   ; CD31
    LDA $0FF0                   ; CD34
    AND #$80                    ; CD37
    BNE LCD5A                   ; CD39
    LDA $0FF1                   ; CD3B
    CMP $0FF4                   ; CD3E
    BCS LCD46                   ; CD41
    JMP ReturnToMenu            ; CD43
LCD46:
    LDA #$04                    ; CD46
    STA VT_411C                 ; CD48
    LDA #$00                    ; CD4B
    STA $0FFC                   ; CD4D
    STA $0FFD                   ; CD50
    STA $0FFE                   ; CD53
    STA $0FFF                   ; CD56
    RTS                         ; CD59
LCD5A:
    LDA #$00                    ; CD5A
    STA $0FF1                   ; CD5C
    RTS                         ; CD5F
LCD60:
    LDA $0FF0                   ; CD60
    BEQ LCD6F                   ; CD63
    LDA $0FF1                   ; CD65
    CMP #$FF                    ; CD68
    BEQ LCD6F                   ; CD6A
    INC $0FF1                   ; CD6C
LCD6F:
    RTS                         ; CD6F
UpdateIdleTimer:
; unless $412C bit 7 is set, clears $0FF2/$0FF3 when a button is held, else counts it up and compares with $0FF7
    LDA VT_412C                 ; CD70
    AND #$80                    ; CD73
    BNE LCDBA                   ; CD75
    LDA PadHeld                 ; CD77
    BEQ LCD84                   ; CD79
    LDA #$00                    ; CD7B
    STA $0FF2                   ; CD7D
    STA $0FF3                   ; CD80
    RTS                         ; CD83
LCD84:
    LDA $0FF2                   ; CD84
    CLC                         ; CD87
    ADC #$01                    ; CD88
    STA $0FF2                   ; CD8A
    LDA $0FF3                   ; CD8D
    ADC #$00                    ; CD90
    STA $0FF3                   ; CD92
    LDA $0FF3                   ; CD95
    CMP $0FF7                   ; CD98
    BCC LCDBA                   ; CD9B
    BNE LCDA7                   ; CD9D
    LDA $0FF2                   ; CD9F
    CMP $0FF6                   ; CDA2
    BCC LCDBA                   ; CDA5
LCDA7:
    LDA #$04                    ; CDA7
    STA VT_411C                 ; CDA9
    LDA #$00                    ; CDAC
    STA $0FFC                   ; CDAE
    STA $0FFD                   ; CDB1
    STA $0FFE                   ; CDB4
    STA $0FFF                   ; CDB7
LCDBA:
    RTS                         ; CDBA
    .byte $01
; data region $32CDBC-$32CDC6 (table): noise-note to sound number table, 12 entries indexed by the note nibble (LDA $CDBB,X at $C528)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
LCDC7:
    .byte $00,$04,$08,$0C,$00,$0C
LCDCD:
    .addr StepVolumeEnvelope    ; CDCD
; data region $32CDCF-$32CDD0 (table): sound jump table, 4 words indexed by channel flags & $06 (code at $C1FB)
    .addr LC2F5                 ; CDCF
    .addr LC309                 ; CDD1
    .addr LC35A                 ; CDD3
LCDD5:
; data region $32CDD5-$32CDDC (table): sound jump table, one word per channel 0-5 (code at $CC23)
    .addr LCC37                 ; CDD5
    .addr LCC37                 ; CDD7
    .addr SilenceTriangle       ; CDD9
    .addr LCC85                 ; CDDB
    .addr LCC58                 ; CDDD
    .addr LCC37                 ; CDDF
LCDE1:
    .addr LC934                 ; CDE1
    .addr LC95E                 ; CDE3
    .addr LC9C4                 ; CDE5
    .addr RunChannelFlowCommand ; CDE7
LCDE9:
; data region $32CDE9-$32CE30 (table): note period table, 36 words: read at $C783 (base $CE01, note*2 + transpose) and at $C71E (negative transpose, base $CDE9)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
LCE01:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
LCE31:
; data region $32CE31-$32CE34 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $D0CC and read by StartSound $C045
    .byte $00,$05
    .addr LD07F                 ; CE33
LCE35:
; data region $32CE35-$32CE38 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $D0CC and read by StartSound $C045
    .byte $00,$05
    .addr LD07F                 ; CE37
LCE39:
; data region $32CE39-$32CE3C (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $D0CC and read by StartSound $C045
    .byte $00,$05
    .addr LD085                 ; CE3B
LCE3D:
; data region $32CE3D-$32CE40 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $D0CC and read by StartSound $C045
    .byte $00,$05
    .addr LD092                 ; CE3F
LCE41:
; data region $32CE41-$32CE44 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $D0CC and read by StartSound $C045
    .byte $00,$05
    .addr LD092                 ; CE43
LCE45:
; data region $32CE45-$32D00E (table): envelope pointer table ($CE45, 49 words, up to the first record) and the envelope records they point at, read through ($F2),Y by the volume envelope code at $C249 and the pitch envelope code at $C3DD; each record ends with $FF or $FE count
    .addr LCEA7                 ; CE45
    .addr LCEAD                 ; CE47
    .addr LCEB3                 ; CE49
    .addr LCEB9                 ; CE4B
    .addr LCEBF                 ; CE4D
    .addr LCEC6                 ; CE4F
    .addr LCECC                 ; CE51
    .addr LCED2                 ; CE53
    .addr LCED8                 ; CE55
    .addr LCEDF                 ; CE57
    .addr LCEE3                 ; CE59
    .addr LCEE9                 ; CE5B
    .addr LCEEF                 ; CE5D
    .addr LCEF9                 ; CE5F
    .addr LCEFF                 ; CE61
    .addr LCF05                 ; CE63
    .addr LCF0A                 ; CE65
    .addr LCF11                 ; CE67
    .addr LCF18                 ; CE69
    .addr LCF1E                 ; CE6B
    .addr LCF23                 ; CE6D
    .addr LCF29                 ; CE6F
    .addr LCF30                 ; CE71
    .addr LCF36                 ; CE73
    .addr LCF3D                 ; CE75
    .addr LCF43                 ; CE77
    .addr LCF4C                 ; CE79
    .addr LCF51                 ; CE7B
    .addr LCF58                 ; CE7D
    .addr LCF5E                 ; CE7F
    .addr LCF65                 ; CE81
    .addr LCF6B                 ; CE83
    .addr LCF71                 ; CE85
    .addr LCF7A                 ; CE87
    .addr LCF82                 ; CE89
    .addr LCF88                 ; CE8B
    .addr LCF8D                 ; CE8D
    .addr LCF93                 ; CE8F
    .addr LCF9A                 ; CE91
    .addr LCFA1                 ; CE93
    .addr LCFA7                 ; CE95
    .addr LCFAE                 ; CE97
    .addr LCFBD                 ; CE99
    .addr LCFCC                 ; CE9B
    .addr LCFDB                 ; CE9D
    .addr LCFEA                 ; CE9F
    .addr LCFEF                 ; CEA1
    .addr LCFF0                 ; CEA3
    .addr LD000                 ; CEA5
LCEA7:
    .byte $14,$25,$34,$30,$11,$FF
LCEAD:
    .byte $16,$25,$34,$30,$11,$FF
LCEB3:
    .byte $15,$16,$15,$14,$13,$FF
LCEB9:
    .byte $14,$25,$34,$43,$52,$FF
LCEBF:
    .byte $18,$17,$16,$15,$14,$13,$FF
LCEC6:
    .byte $14,$25,$36,$35,$34,$FF
LCECC:
    .byte $17,$28,$37,$30,$12,$FF
LCED2:
    .byte $17,$16,$15,$14,$13,$FF
LCED8:
    .byte $14,$15,$16,$15,$14,$13,$FF
LCEDF:
    .byte $16,$25,$34,$FF
LCEE3:
    .byte $16,$15,$34,$43,$52,$FF
LCEE9:
    .byte $14,$14,$34,$43,$52,$FF
LCEEF:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
LCEF9:
    .byte $16,$15,$34,$43,$52,$FF
LCEFF:
    .byte $1A,$24,$23,$12,$11,$FF
LCF05:
    .byte $19,$25,$34,$43,$FF
LCF0A:
    .byte $1A,$16,$15,$44,$30,$11,$FF
LCF11:
    .byte $1F,$17,$26,$35,$44,$53,$FF
LCF18:
    .byte $16,$15,$24,$33,$43,$FF
LCF1E:
    .byte $17,$15,$14,$43,$FF
LCF23:
    .byte $1B,$16,$25,$34,$43,$FF
LCF29:
    .byte $1F,$18,$27,$36,$45,$54,$FF
LCF30:
    .byte $19,$16,$25,$34,$43,$FF
LCF36:
    .byte $1B,$17,$26,$35,$44,$53,$FF
LCF3D:
    .byte $16,$16,$15,$14,$13,$FF
LCF43:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
LCF4C:
    .byte $18,$35,$24,$13,$FF
LCF51:
    .byte $17,$16,$35,$34,$33,$12,$FF
LCF58:
    .byte $15,$16,$15,$14,$13,$FF
LCF5E:
    .byte $1B,$17,$26,$35,$44,$53,$FF
LCF65:
    .byte $1A,$18,$17,$16,$15,$FF
LCF6B:
    .byte $18,$16,$25,$34,$43,$FF
LCF71:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
LCF7A:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
LCF82:
    .byte $16,$15,$24,$33,$42,$FF
LCF88:
    .byte $14,$25,$34,$43,$FF
LCF8D:
    .byte $15,$27,$16,$15,$14,$FF
LCF93:
    .byte $1D,$29,$28,$37,$46,$55,$FF
LCF9A:
    .byte $1C,$18,$17,$16,$15,$14,$FF
LCFA1:
    .byte $14,$16,$15,$14,$13,$FF
LCFA7:
    .byte $14,$14,$35,$44,$53,$42,$FF
LCFAE:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
LCFBD:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
LCFCC:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
LCFDB:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
LCFEA:
    .byte $FB,$10,$17,$FE,$FF
LCFEF:
    .byte $FF
LCFF0:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
LD000:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
LD00F:
; data region $32D00F-$32D07E (table): DMC sample table, 4 bytes ($4010-$4013) per entry, read at $C578 with index sound - $35 (sounds $37 and up) or note + $0584; 28 entries up to the stream data that follows
    .byte $0F
LD010:
    .byte $00
LD011:
    .byte $05
LD012:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
LD07F:
    .byte $01,$45,$24,$21,$11,$FF
LD085:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
LD092:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
LD09C:
    .byte $28
; data region $32D09D-$32D0CB (table): sound request table: request $05CD (or the game's own request byte) -> sound number, read by LDA $D09C,Y at $CCF3; 48 entries up to the sound pointer table
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06
    .byte $07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16
    .byte $17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
LD0CC:
; data region $32D0CC-$32D129 (table): sound pointer table, 47 words up to the first sound header (StartSound takes sounds below $37; LDA $D0CC,Y at $C062)
    .byte $00,$00
    .addr LCE31                 ; D0CE
    .addr LCE35                 ; D0D0
    .addr LCE39                 ; D0D2
    .addr LCE3D                 ; D0D4
    .addr LCE41                 ; D0D6
    .addr LD2A6                 ; D0D8
    .addr LD2B0                 ; D0DA
    .addr LD2C8                 ; D0DC
    .addr LD2ED                 ; D0DE
    .addr LD327                 ; D0E0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr LD12A                 ; D11C
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LD12A:
    .byte $02,$00
    .addr LD134                 ; D12C
    .byte $01
    .addr LD1A8                 ; D12F
    .byte $02
    .addr LD234                 ; D132
LD134:
    .byte $E9,$30,$EA,$03,$D5,$B1,$17,$72,$E3,$42,$40,$21,$41,$71,$61,$51
    .byte $41,$22,$20,$01,$21,$51,$41,$31,$21,$01,$01,$E2,$01,$E3,$01,$B1
    .byte $01,$91,$01,$E4,$B1,$B1,$E3,$71,$E4,$B1,$E3,$51,$E4,$B1,$E3,$41
    .byte $E4,$B1,$92,$90,$E3,$51,$E4,$91,$E3,$51,$41,$21,$C1,$0F,$21,$21
    .byte $23,$01,$23,$C1,$42,$00,$42,$00,$25,$71,$71,$71,$C1,$51,$45,$91
    .byte $91,$91,$C1,$71,$55,$E4,$71,$91,$B1,$E3,$01,$21,$C1,$71,$C1,$E4
    .byte $71,$91,$B1,$E3,$01,$21,$C1,$71,$C1,$07,$40,$20,$40,$20,$03,$FE
    .byte $FF
    .addr LD134                 ; D1A5
    .byte $FD
LD1A8:
    .byte $EA,$03,$D5,$B1,$17,$72,$E3,$01,$41,$E4,$71,$E3,$41,$E4,$71,$C1
    .byte $E3,$21,$C1,$E4,$71,$E3,$21,$71,$21,$21,$C1,$01,$C1,$01,$41,$91
    .byte $71,$71,$51,$51,$41,$E4,$71,$E3,$21,$41,$71,$21,$71,$E4,$B1,$E3
    .byte $71,$E4,$91,$E3,$01,$E4,$91,$E3,$01,$E4,$91,$E3,$01,$E4,$91,$C1
    .byte $E3,$01,$21,$41,$71,$21,$41,$71,$C1,$21,$91,$51,$91,$21,$91,$51
    .byte $91,$01,$71,$41,$71,$E4,$B1,$E3,$71,$21,$71,$01,$71,$41,$71,$51
    .byte $91,$91,$91,$21,$91,$51,$91,$21,$91,$51,$91,$21,$01,$E4,$B1,$91
    .byte $71,$91,$B1,$E3,$01,$21,$01,$E4,$B1,$91,$71,$91,$B1,$E3,$01,$01
    .byte $71,$41,$71,$01,$71,$41,$71,$FE,$FF
    .addr LD1A8                 ; D231
    .byte $FD
LD234:
    .byte $EA,$03,$D5,$02,$E3,$01,$C1,$01,$C1,$01,$C1,$01,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$01,$C1,$C1,$01,$01,$C1,$C1,$01,$21,$C1,$C1
    .byte $21,$21,$C1,$C1,$21,$21,$C1,$C1,$21,$21,$C1,$C1,$21,$01,$C1,$01
    .byte $C1,$01,$C1,$C1,$01,$21,$C1,$C1,$21,$21,$C1,$C1,$21,$41,$C1,$C1
    .byte $41,$21,$C1,$C1,$21,$71,$C1,$C1,$71,$41,$C1,$C1,$41,$41,$C1,$C1
    .byte $41,$21,$C1,$C1,$21,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$71,$C1,$71
    .byte $C1,$21,$C1,$21,$C1,$01,$C1,$01,$C1,$01,$C1,$01,$01,$FE,$FF
    .addr LD234                 ; D2A3
    .byte $FD
LD2A6:
; data region $32D2A6-$32D2A9 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $D0CC and read by StartSound $C045
    .byte $00,$04
    .addr LD2AA                 ; D2A8
LD2AA:
    .byte $0F,$A0,$C0,$F0,$EF,$FF
LD2B0:
    .byte $00,$04
    .addr LD2B4                 ; D2B2
LD2B4:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
LD2C8:
    .byte $00,$05
    .addr LD2CC                 ; D2CA
LD2CC:
    .byte $01,$FB,$EE,$EF,$FE,$02,$01,$EF,$F8,$EF,$F8,$EF,$EC,$EB,$EB,$EB
    .byte $EB,$02,$DB,$CD,$BC,$AB,$9B,$BB,$7B,$6B,$03,$5B,$4B,$3C,$2C,$1B
    .byte $FF
LD2ED:
    .byte $00,$04
    .addr LD2F1                 ; D2EF
LD2F1:
    .byte $01,$30,$F8,$FB,$53,$C0,$63,$8A,$73,$57,$73,$27,$72,$FA,$72,$CF
    .byte $72,$A7,$72,$81,$72,$5D,$72,$3B,$72,$1B,$71,$FD,$0F,$30,$88,$81
    .byte $E0,$81,$E0,$0A,$30,$88,$11,$E0,$21,$E0,$09,$30,$88,$00,$11,$E0
    .byte $01,$30,$F8,$FE,$04,$FF
LD327:
; data region $32D327-$32D32A (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $D0CC and read by StartSound $C045
    .byte $00,$04
    .addr LD32B                 ; D329
LD32B:
    .byte $08,$50,$8B,$00,$00,$51,$05,$60,$52,$FF
LD335:
    .addr LD337                 ; D335
LD337:
    .byte $01,$12,$19,$0F,$00,$FF,$00,$00,$00,$00
    .addr LD343                 ; D341
LD343:
    .byte $21,$00,$20,$00,$3C,$00,$31,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $38,$00,$39,$00,$29,$00,$19,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0B,$00,$27,$00,$10,$00,$2D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $07,$00,$36,$00,$25,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    LDA #$00                    ; D3C3
    STA $7E                     ; D3C5
    LDA #$00                    ; D3C7
    STA $7F                     ; D3C9
    LDA #$80                    ; D3CB
    STA $87                     ; D3CD
    LDA PadHeld                 ; D3CF
    AND #$01                    ; D3D1
    BEQ LD3D9                   ; D3D3
    LDA #$02                    ; D3D5
    STA $7F                     ; D3D7
LD3D9:
    LDA PadHeld                 ; D3D9
    AND #$02                    ; D3DB
    BEQ LD3E3                   ; D3DD
    LDA #$FE                    ; D3DF
    STA $7F                     ; D3E1
LD3E3:
    LDA PadHeld                 ; D3E3
    AND #$04                    ; D3E5
    BEQ LD3ED                   ; D3E7
    LDA #$02                    ; D3E9
    STA $7E                     ; D3EB
LD3ED:
    LDA PadHeld                 ; D3ED
    AND #$08                    ; D3EF
    BEQ LD3F7                   ; D3F1
    LDA #$FE                    ; D3F3
    STA $7E                     ; D3F5
LD3F7:
    RTS                         ; D3F7
RunStateMachine:
    JSR RandomNext              ; D3F8
    LDA PadHeld                 ; D3FB
    BEQ LD402                   ; D3FD
    JSR RandomNext              ; D3FF
LD402:
    LDA StateMajor              ; D402
    LSR A                       ; D404
    LSR A                       ; D405
    LSR A                       ; D406
    LSR A                       ; D407
    JSR JumpTableA              ; D408
    .word StateMajor0           ; D40B
    .word StateMajor1           ; D40D
    .word StateMajor2           ; D40F
    .word StateMajor3           ; D411
    .word StateMajor4           ; D413
    .word StateMajor5           ; D415
    .word StateMajor6           ; D417
StateMajor0:
    LDA #$A0                    ; D419
    STA PPUCTRL_Shadow          ; D41B
    LDA PPUMASK_Shadow          ; D41D
    ORA #$1E                    ; D41F
    STA PPUMASK_Shadow          ; D421
    LDA #$40                    ; D423
    STA Reg2010_Shadow          ; D425
    JSR ClearObjectsAndSprites  ; D427
    LDA #$10                    ; D42A
    JSR SetStateMajor           ; D42C
    LDA #$FE                    ; D42F
    STA $07CD                   ; D431
    RTS                         ; D434
StateMajor1:
    LDA #$20                    ; D435
    JSR SetStateMajor           ; D437
    RTS                         ; D43A
StateMajor2:
    LDA #$40                    ; D43B
    JSR SetStateMajor           ; D43D
    RTS                         ; D440
StateMajor3:
    LDA #$40                    ; D441
    JSR SetStateMajor           ; D443
    RTS                         ; D446
    .byte $60
StateMajor4:
    LDY $0500                   ; D448
    LDA LD461,Y                 ; D44B
    STA AddrA000Bank            ; D44E
    JSR MapRomA000              ; D450
    LDA $0500                   ; D453
    AND #$0F                    ; D456
    JSR JumpTableA              ; D458
    .addr B195_ABBE             ; D45B
    .addr B195_ABBE             ; D45D
    .addr B195_ABBE             ; D45F
LD461:
    .byte $0A,$0A,$0A
StateMajor5:
    RTS                         ; D464
StateMajor6:
    RTS                         ; D465
LoadStage:
    LDA #$00                    ; D466
    STA $87                     ; D468
    LDA PPUCTRL_Shadow          ; D46A
    AND #$7F                    ; D46C
    STA PPUCTRL                 ; D46E
    LDA PPUMASK_Shadow          ; D471
    AND #$F7                    ; D473
    AND #$EF                    ; D475
    STA PPUMASK                 ; D477
    JSR ClearPaletteBuffer      ; D47A
    JSR WaitVBlankStart         ; D47D
    JSR UploadPalette           ; D480
    LDA Reg4106_Shadow          ; D483
    STA VT_4106                 ; D485
    LDA $52                     ; D488
    ASL A                       ; D48A
    TAY                         ; D48B
    LDA LD335,Y                 ; D48C
    STA $04                     ; D48F
    LDA LD335+1,Y               ; D491
    STA $05                     ; D494
    BCC LD4A2                   ; D496
    LDA StateMajor1,Y           ; D498
    STA $04                     ; D49B
    LDA StateMajor1+1,Y         ; D49D
    STA $05                     ; D4A0
LD4A2:
    LDY #$00                    ; D4A2
    LDA ($04),Y                 ; D4A4
    STA $4A                     ; D4A6
    INY                         ; D4A8
    LDA ($04),Y                 ; D4A9
    STA $4B                     ; D4AB
    INY                         ; D4AD
    LDA ($04),Y                 ; D4AE
    STA $57                     ; D4B0
    INY                         ; D4B2
    LDA ($04),Y                 ; D4B3
    STA $56                     ; D4B5
    INY                         ; D4B7
    LDA ($04),Y                 ; D4B8
    STA $4C                     ; D4BA
    INY                         ; D4BC
    LDA ($04),Y                 ; D4BD
    STA $4D                     ; D4BF
    INY                         ; D4C1
    LDA ($04),Y                 ; D4C2
    STA $53                     ; D4C4
    INY                         ; D4C6
    LDA ($04),Y                 ; D4C7
    STA $54                     ; D4C9
    INY                         ; D4CB
    LDA ($04),Y                 ; D4CC
    STA $4E                     ; D4CE
    INY                         ; D4D0
    LDA ($04),Y                 ; D4D1
    STA $4F                     ; D4D3
    INY                         ; D4D5
    LDA ($04),Y                 ; D4D6
    STA $50                     ; D4D8
    INY                         ; D4DA
    LDA ($04),Y                 ; D4DB
    STA $51                     ; D4DD
    LDA Reg2010_Shadow          ; D4DF
    AND #$6D                    ; D4E1
    ORA #$04                    ; D4E3
    ORA $4B                     ; D4E5
    STA Reg2010_Shadow          ; D4E7
    STA VT_GFXCTRL1             ; D4E9
    LDA Reg2010_Shadow          ; D4EC
    AND #$10                    ; D4EE
    BEQ LD508                   ; D4F0
    LDA LaunchChrBase           ; D4F2
    CLC                         ; D4F4
    ADC #$00                    ; D4F5
    ASL A                       ; D4F7
    CLC                         ; D4F8
    ADC $4C                     ; D4F9
    STA $4C                     ; D4FB
    LDA LaunchChrBase           ; D4FD
    CLC                         ; D4FF
    ADC #$00                    ; D500
    ASL A                       ; D502
    CLC                         ; D503
    ADC $4D                     ; D504
    STA $4D                     ; D506
LD508:
    LDA Reg2010_Shadow          ; D508
    AND #$10                    ; D50A
    BNE LD52A                   ; D50C
    LDA LaunchChrBase           ; D50E
    CLC                         ; D510
    ADC #$00                    ; D511
    ASL A                       ; D513
    ASL A                       ; D514
    ASL A                       ; D515
    ASL A                       ; D516
    CLC                         ; D517
    ADC $4C                     ; D518
    STA $4C                     ; D51A
    LDA LaunchChrBase           ; D51C
    CLC                         ; D51E
    ADC #$00                    ; D51F
    ASL A                       ; D521
    ASL A                       ; D522
    ASL A                       ; D523
    ASL A                       ; D524
    CLC                         ; D525
    ADC $4D                     ; D526
    STA $4D                     ; D528
LD52A:
    LDA $4C                     ; D52A
    STA ChrBank0000             ; D52C
    LDA $4D                     ; D52E
    STA ChrBank0800             ; D530
    JSR WriteChrBanks           ; D532
    LDA Reg2018_Shadow          ; D535
    AND #$F7                    ; D537
    ORA $53                     ; D539
    STA Reg2018_Shadow          ; D53B
    STA VT_CHR_VA18             ; D53D
    JSR DrawStageNametables     ; D540
    LDA $50                     ; D543
    STA $04                     ; D545
    LDA $51                     ; D547
    STA $05                     ; D549
    LDY #$00                    ; D54B
    LDX #$00                    ; D54D
LD54F:
    LDA ($04),Y                 ; D54F
    STA PaletteBuffer,X         ; D551
    INY                         ; D554
    LDA ($04),Y                 ; D555
    STA $0480,X                 ; D557
    INY                         ; D55A
    INX                         ; D55B
    CPX #$10                    ; D55C
    BNE LD54F                   ; D55E
    LDX #$00                    ; D560
LD562:
    LDA ($04),Y                 ; D562
    STA $0420,X                 ; D564
    INY                         ; D567
    LDA ($04),Y                 ; D568
    STA $04A0,X                 ; D56A
    INY                         ; D56D
    INX                         ; D56E
    CPX #$10                    ; D56F
    BNE LD562                   ; D571
    LDX #$00                    ; D573
LD575:
    LDA ($04),Y                 ; D575
    STA $0440,X                 ; D577
    INY                         ; D57A
    LDA ($04),Y                 ; D57B
    STA $04C0,X                 ; D57D
    INY                         ; D580
    INX                         ; D581
    CPX #$10                    ; D582
    BNE LD575                   ; D584
    LDX #$00                    ; D586
LD588:
    LDA ($04),Y                 ; D588
    STA $0460,X                 ; D58A
    INY                         ; D58D
    LDA ($04),Y                 ; D58E
    STA $04E0,X                 ; D590
    INY                         ; D593
    INX                         ; D594
    CPX #$10                    ; D595
    BNE LD588                   ; D597
    LDA PaletteBuffer           ; D599
    STA $0408                   ; D59C
    STA $0410                   ; D59F
    STA $0418                   ; D5A2
    LDA $55                     ; D5A5
    AND #$03                    ; D5A7
    STA $0F                     ; D5A9
    LDA PPUCTRL_Shadow          ; D5AB
    AND #$FC                    ; D5AD
    ORA $0F                     ; D5AF
    STA PPUCTRL_Shadow          ; D5B1
    LDA $58                     ; D5B3
    AND #$0F                    ; D5B5
    ASL A                       ; D5B7
    ASL A                       ; D5B8
    ASL A                       ; D5B9
    ASL A                       ; D5BA
    STA ScrollY                 ; D5BB
    LDA $59                     ; D5BD
    AND #$0F                    ; D5BF
    ASL A                       ; D5C1
    ASL A                       ; D5C2
    ASL A                       ; D5C3
    ASL A                       ; D5C4
    STA ScrollX                 ; D5C5
    LDA $58                     ; D5C7
    AND #$10                    ; D5C9
    LSR A                       ; D5CB
    LSR A                       ; D5CC
    LSR A                       ; D5CD
    STA $0F                     ; D5CE
    LDA $59                     ; D5D0
    AND #$10                    ; D5D2
    LSR A                       ; D5D4
    LSR A                       ; D5D5
    LSR A                       ; D5D6
    LSR A                       ; D5D7
    ORA $0F                     ; D5D8
    CLC                         ; D5DA
    ADC #$00                    ; D5DB
    AND #$03                    ; D5DD
    STA $0F                     ; D5DF
    LDA PPUCTRL_Shadow          ; D5E1
    AND #$FC                    ; D5E3
    ORA $0F                     ; D5E5
    STA PPUCTRL_Shadow          ; D5E7
    JSR WaitVBlankStart         ; D5E9
    JSR UploadPalette           ; D5EC
    LDA ScrollX                 ; D5EF
    STA PPUSCROLL               ; D5F1
    LDA ScrollY                 ; D5F4
    STA PPUSCROLL               ; D5F6
    LDA Reg2010_Shadow          ; D5F9
    STA VT_GFXCTRL1             ; D5FB
    LDA PPUCTRL_Shadow          ; D5FE
    STA PPUCTRL                 ; D600
    LDA PPUMASK_Shadow          ; D603
    STA PPUMASK                 ; D605
    RTS                         ; D608
DrawStageNametables:
    LDA $4A                     ; D609
    AND #$03                    ; D60B
    JSR JumpTableA              ; D60D
    .word DrawNametablesLayout0 ; D610
    .word DrawNametablesLayout1 ; D612
    .word DrawNametablesLayout2 ; D614
    .word DrawNametablesLayout3 ; D616
DrawNametablesLayout0:
    LDA #$00                    ; D618
    STA $17                     ; D61A
    LDA #$00                    ; D61C
    STA $00                     ; D61E
    LDA #$20                    ; D620
    STA $01                     ; D622
    JSR DrawNametable           ; D624
    RTS                         ; D627
DrawNametablesLayout1:
    LDA #$00                    ; D628
    STA $17                     ; D62A
    LDA #$00                    ; D62C
    STA $00                     ; D62E
    LDA #$20                    ; D630
    STA $01                     ; D632
    JSR DrawNametable           ; D634
    LDA #$01                    ; D637
    STA $17                     ; D639
    LDA #$00                    ; D63B
    STA $00                     ; D63D
    LDA #$2C                    ; D63F
    STA $01                     ; D641
    JSR DrawNametable           ; D643
    RTS                         ; D646
DrawNametablesLayout2:
    LDA #$00                    ; D647
    STA $17                     ; D649
    LDA #$00                    ; D64B
    STA $00                     ; D64D
    LDA #$20                    ; D64F
    STA $01                     ; D651
    JSR DrawNametable           ; D653
    LDA #$01                    ; D656
    STA $17                     ; D658
    LDA #$00                    ; D65A
    STA $00                     ; D65C
    LDA #$2C                    ; D65E
    STA $01                     ; D660
    JSR DrawNametable           ; D662
    RTS                         ; D665
DrawNametablesLayout3:
    LDA #$00                    ; D666
    STA $17                     ; D668
    LDA #$00                    ; D66A
    STA $00                     ; D66C
    LDA #$20                    ; D66E
    STA $01                     ; D670
    JSR DrawNametable           ; D672
    RTS                         ; D675
DrawNametable:
    LDA $4E                     ; D676
    CLC                         ; D678
    ADC $17                     ; D679
    STA $06                     ; D67B
    LDA $4F                     ; D67D
    ADC #$00                    ; D67F
    STA $07                     ; D681
    LSR $06                     ; D683
    ROR $07                     ; D685
    LSR $06                     ; D687
    ROR $07                     ; D689
    LSR $06                     ; D68B
    ROR $07                     ; D68D
    LDA #$01                    ; D68F
    CLC                         ; D691
    ADC $06                     ; D692
    STA $02                     ; D694
    LDA #$00                    ; D696
    CLC                         ; D698
    ADC $07                     ; D699
    STA $03                     ; D69B
    LDA $02                     ; D69D
    ASL A                       ; D69F
    STA Addr8000Bank            ; D6A0
    JSR MapRom8000              ; D6A2
    LDA $4E                     ; D6A5
    CLC                         ; D6A7
    ADC $17                     ; D6A8
    AND #$07                    ; D6AA
    STA $07                     ; D6AC
    LDA $4F                     ; D6AE
    ADC #$00                    ; D6B0
    STA $06                     ; D6B2
    ASL $07                     ; D6B4
    ASL $07                     ; D6B6
    LDA $07                     ; D6B8
    CLC                         ; D6BA
    ADC #$80                    ; D6BB
    STA $05                     ; D6BD
    LDA $06                     ; D6BF
    STA $04                     ; D6C1
    LDA $01                     ; D6C3
    STA PPUADDR                 ; D6C5
    LDA $00                     ; D6C8
    STA PPUADDR                 ; D6CA
    LDA #$00                    ; D6CD
    STA $06                     ; D6CF
    LDA #$04                    ; D6D1
    STA $07                     ; D6D3
    LDY #$00                    ; D6D5
LD6D7:
    LDA ($04),Y                 ; D6D7
    STA PPUDATA                 ; D6D9
    LDA $04                     ; D6DC
    CLC                         ; D6DE
    ADC #$01                    ; D6DF
    STA $04                     ; D6E1
    LDA $05                     ; D6E3
    ADC #$00                    ; D6E5
    STA $05                     ; D6E7
    LDA $06                     ; D6E9
    SEC                         ; D6EB
    SBC #$01                    ; D6EC
    STA $06                     ; D6EE
    LDA $07                     ; D6F0
    SBC #$00                    ; D6F2
    STA $07                     ; D6F4
    LDA $06                     ; D6F6
    ORA $07                     ; D6F8
    BNE LD6D7                   ; D6FA
    LDA $04                     ; D6FC
    SEC                         ; D6FE
    SBC #$40                    ; D6FF
    STA $04                     ; D701
    LDA $05                     ; D703
    SBC #$00                    ; D705
    STA $05                     ; D707
    LDA $01                     ; D709
    AND #$04                    ; D70B
    STA $00                     ; D70D
    LDA $01                     ; D70F
    AND #$08                    ; D711
    LSR A                       ; D713
    ORA $00                     ; D714
    ASL A                       ; D716
    ASL A                       ; D717
    ASL A                       ; D718
    ASL A                       ; D719
    TAX                         ; D71A
    LDY #$00                    ; D71B
LD71D:
    LDA ($04),Y                 ; D71D
    STA $0140,X                 ; D71F
    INX                         ; D722
    INY                         ; D723
    CPY #$40                    ; D724
    BNE LD71D                   ; D726
    RTS                         ; D728
QueueScreenBlockX2:
    TYA                         ; D729
    PHA                         ; D72A
    TXA                         ; D72B
    PHA                         ; D72C
    LSR $05                     ; D72D
    ROR $04                     ; D72F
    LSR $03                     ; D731
    ROR $02                     ; D733
    LDA $05                     ; D735
    LSR A                       ; D737
    LSR A                       ; D738
    CLC                         ; D739
    ADC $4E                     ; D73A
    LSR A                       ; D73C
    LSR A                       ; D73D
    LSR A                       ; D73E
    CLC                         ; D73F
    ADC #$01                    ; D740
    ASL A                       ; D742
    STA Addr8000Bank            ; D743
    JSR MapRom8000              ; D745
    LDA $05                     ; D748
    AND #$03                    ; D74A
    STA $01                     ; D74C
    LDA $05                     ; D74E
    LSR A                       ; D750
    LSR A                       ; D751
    CLC                         ; D752
    ADC $4E                     ; D753
    AND #$07                    ; D755
    ASL A                       ; D757
    ASL A                       ; D758
    CLC                         ; D759
    ADC $01                     ; D75A
    CLC                         ; D75C
    ADC #$80                    ; D75D
    STA $05                     ; D75F
    LDA $03                     ; D761
    CLC                         ; D763
    AND #$0F                    ; D764
    ADC #$20                    ; D766
    STA $03                     ; D768
    LDX #$00                    ; D76A
LD76C:
    LDY #$00                    ; D76C
    TXA                         ; D76E
    PHA                         ; D76F
    LDX VramQueueWrite          ; D770
    LDA $03                     ; D772
    STA VramQueue,X             ; D774
    INX                         ; D777
    LDA $02                     ; D778
    STA VramQueue,X             ; D77A
    INX                         ; D77D
    LDA $06                     ; D77E
    SEC                         ; D780
    SBC #$01                    ; D781
    ORA #$40                    ; D783
    STA VramQueue,X             ; D785
    INX                         ; D788
LD789:
    LDA ($04),Y                 ; D789
    STA VramQueue,X             ; D78B
    INX                         ; D78E
    INY                         ; D78F
    CPY $06                     ; D790
    BNE LD789                   ; D792
    STX VramQueueWrite          ; D794
    PLA                         ; D796
    TAX                         ; D797
    LDA $04                     ; D798
    CLC                         ; D79A
    ADC #$20                    ; D79B
    STA $04                     ; D79D
    LDA $05                     ; D79F
    ADC #$00                    ; D7A1
    STA $05                     ; D7A3
    LDA $02                     ; D7A5
    CLC                         ; D7A7
    ADC #$20                    ; D7A8
    STA $02                     ; D7AA
    LDA $03                     ; D7AC
    ADC #$00                    ; D7AE
    STA $03                     ; D7B0
    INX                         ; D7B2
    CPX $07                     ; D7B3
    BNE LD76C                   ; D7B5
    PLA                         ; D7B7
    TAX                         ; D7B8
    PLA                         ; D7B9
    TAY                         ; D7BA
    RTS                         ; D7BB
QueueScreenBlockX2_2:
    TYA                         ; D7BC
    PHA                         ; D7BD
    TXA                         ; D7BE
    PHA                         ; D7BF
    LSR $05                     ; D7C0
    ROR $04                     ; D7C2
    LSR $03                     ; D7C4
    ROR $02                     ; D7C6
    LDA $05                     ; D7C8
    LSR A                       ; D7CA
    LSR A                       ; D7CB
    CLC                         ; D7CC
    ADC $4E                     ; D7CD
    LSR A                       ; D7CF
    LSR A                       ; D7D0
    LSR A                       ; D7D1
    CLC                         ; D7D2
    ADC #$01                    ; D7D3
    ASL A                       ; D7D5
    STA Addr8000Bank            ; D7D6
    JSR MapRom8000              ; D7D8
    LDX #$00                    ; D7DB
CopyScreenAttributeRow:
    LDY #$00                    ; D7DD
CopyScreenAttribute:
    TYA                         ; D7DF
    PHA                         ; D7E0
    STA $17                     ; D7E1
    CLC                         ; D7E3
    ADC $04                     ; D7E4
    STA $00                     ; D7E6
    LDA $05                     ; D7E8
    ADC #$00                    ; D7EA
    AND #$03                    ; D7EC
    STA $01                     ; D7EE
    LSR $01                     ; D7F0
    ROR $00                     ; D7F2
    LSR $01                     ; D7F4
    ROR $00                     ; D7F6
    LSR $01                     ; D7F8
    ROR $00                     ; D7FA
    LSR $01                     ; D7FC
    ROR $00                     ; D7FE
    LSR $01                     ; D800
    ROR $00                     ; D802
    LSR $01                     ; D804
    ROR $00                     ; D806
    LSR $01                     ; D808
    ROR $00                     ; D80A
    ASL $00                     ; D80C
    ASL $00                     ; D80E
    ASL $00                     ; D810
    LDA $04                     ; D812
    CLC                         ; D814
    ADC $17                     ; D815
    AND #$1F                    ; D817
    LSR A                       ; D819
    LSR A                       ; D81A
    CLC                         ; D81B
    ADC $00                     ; D81C
    CLC                         ; D81E
    ADC #$C0                    ; D81F
    STA $00                     ; D821
    LDA #$03                    ; D823
    STA $01                     ; D825
    LDA $05                     ; D827
    LSR A                       ; D829
    LSR A                       ; D82A
    CLC                         ; D82B
    ADC $4E                     ; D82C
    AND #$07                    ; D82E
    ASL A                       ; D830
    ASL A                       ; D831
    CLC                         ; D832
    ADC $01                     ; D833
    CLC                         ; D835
    ADC #$80                    ; D836
    STA $01                     ; D838
    LDY #$00                    ; D83A
    LDA ($00),Y                 ; D83C
    STA $0E                     ; D83E
    LDA $04                     ; D840
    CLC                         ; D842
    ADC $17                     ; D843
    AND #$40                    ; D845
    LSR A                       ; D847
    LSR A                       ; D848
    LSR A                       ; D849
    LSR A                       ; D84A
    LSR A                       ; D84B
    STA $0F                     ; D84C
    LDA $04                     ; D84E
    CLC                         ; D850
    ADC $17                     ; D851
    AND #$02                    ; D853
    LSR A                       ; D855
    CLC                         ; D856
    ADC $0F                     ; D857
    TAY                         ; D859
    LDA $0E                     ; D85A
    AND LD94E,Y                 ; D85C
CopyScreenAttributeShift:
    CPY #$00                    ; D85F
    BEQ LD869                   ; D861
    LSR A                       ; D863
    LSR A                       ; D864
    DEY                         ; D865
    JMP CopyScreenAttributeShift; D866
LD869:
    STA $0F                     ; D869
    PLA                         ; D86B
    TAY                         ; D86C
    CLC                         ; D86D
    ADC $02                     ; D86E
    STA $00                     ; D870
    LDA $03                     ; D872
    ADC #$00                    ; D874
    AND #$03                    ; D876
    STA $01                     ; D878
    TXA                         ; D87A
    PHA                         ; D87B
    TYA                         ; D87C
    PHA                         ; D87D
    LSR $01                     ; D87E
    ROR $00                     ; D880
    LSR $01                     ; D882
    ROR $00                     ; D884
    LSR $01                     ; D886
    ROR $00                     ; D888
    LSR $01                     ; D88A
    ROR $00                     ; D88C
    LSR $01                     ; D88E
    ROR $00                     ; D890
    LSR $01                     ; D892
    ROR $00                     ; D894
    LSR $01                     ; D896
    ROR $00                     ; D898
    ASL $00                     ; D89A
    ASL $00                     ; D89C
    ASL $00                     ; D89E
    LDA $02                     ; D8A0
    CLC                         ; D8A2
    ADC $17                     ; D8A3
    AND #$1F                    ; D8A5
    LSR A                       ; D8A7
    LSR A                       ; D8A8
    CLC                         ; D8A9
    ADC $00                     ; D8AA
    STA $00                     ; D8AC
    LDA $03                     ; D8AE
    AND #$04                    ; D8B0
    ASL A                       ; D8B2
    ASL A                       ; D8B3
    ASL A                       ; D8B4
    ASL A                       ; D8B5
    CLC                         ; D8B6
    ADC $00                     ; D8B7
    TAX                         ; D8B9
    LDA $03                     ; D8BA
    AND #$FC                    ; D8BC
    CLC                         ; D8BE
    ADC #$03                    ; D8BF
    CLC                         ; D8C1
    ADC #$20                    ; D8C2
    STA $01                     ; D8C4
    LDA $00                     ; D8C6
    CLC                         ; D8C8
    ADC #$C0                    ; D8C9
    STA $00                     ; D8CB
    LDA $02                     ; D8CD
    CLC                         ; D8CF
    ADC $17                     ; D8D0
    AND #$40                    ; D8D2
    LSR A                       ; D8D4
    LSR A                       ; D8D5
    LSR A                       ; D8D6
    LSR A                       ; D8D7
    LSR A                       ; D8D8
    STA $0E                     ; D8D9
    LDA $02                     ; D8DB
    CLC                         ; D8DD
    ADC $17                     ; D8DE
    AND #$02                    ; D8E0
    LSR A                       ; D8E2
    CLC                         ; D8E3
    ADC $0E                     ; D8E4
    ASL A                       ; D8E6
    ASL A                       ; D8E7
    CLC                         ; D8E8
    ADC $0F                     ; D8E9
    TAY                         ; D8EB
    LDA $0140,X                 ; D8EC
    AND LD962,Y                 ; D8EF
    ORA LD952,Y                 ; D8F2
    STA $0140,X                 ; D8F5
    LDA $0140,X                 ; D8F8
    STA $0E                     ; D8FB
    LDX VramQueueWrite          ; D8FD
    LDA $01                     ; D8FF
    STA VramQueue,X             ; D901
    INX                         ; D904
    LDA $00                     ; D905
    STA VramQueue,X             ; D907
    INX                         ; D90A
    LDA #$40                    ; D90B
    STA VramQueue,X             ; D90D
    INX                         ; D910
    LDA $0E                     ; D911
    STA VramQueue,X             ; D913
    INX                         ; D916
    STX VramQueueWrite          ; D917
    PLA                         ; D919
    TAY                         ; D91A
    PLA                         ; D91B
    TAX                         ; D91C
    INY                         ; D91D
    INY                         ; D91E
    CPY $06                     ; D91F
    BEQ LD926                   ; D921
    JMP CopyScreenAttribute     ; D923
LD926:
    LDA $04                     ; D926
    CLC                         ; D928
    ADC #$40                    ; D929
    STA $04                     ; D92B
    LDA $05                     ; D92D
    ADC #$00                    ; D92F
    STA $05                     ; D931
    LDA $02                     ; D933
    CLC                         ; D935
    ADC #$40                    ; D936
    STA $02                     ; D938
    LDA $03                     ; D93A
    ADC #$00                    ; D93C
    STA $03                     ; D93E
    INX                         ; D940
    INX                         ; D941
    CPX $07                     ; D942
    BEQ LD949                   ; D944
    JMP CopyScreenAttributeRow  ; D946
LD949:
    PLA                         ; D949
    TAX                         ; D94A
    PLA                         ; D94B
    TAY                         ; D94C
    RTS                         ; D94D
LD94E:
; data region $32D94E-$32D951 (table): attribute quadrant mask table, 4 entries, read by AND $D94E,Y at $D85C with Y = quadrant 0-3 (bits $40 and $02 of the position)
    .byte $03,$0C,$30,$C0
LD952:
; data region $32D952-$32D961 (table): attribute ORA mask table, 16 entries, read by ORA $D952,Y at $D8F2 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD962:
; data region $32D962-$32D971 (table): attribute AND mask table, 16 entries, read by AND $D962,Y at $D8EF with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
HitCenterOfX:
; evidence: same code as the first-build hit helpers; computes centre of object X's hitbox
    JSR HitCenterYOfX           ; D972
    JSR HitCenterXOfX           ; D975
    RTS                         ; D978
HitCenterYOfX:
; evidence: Y half of HitCenterOfX
    LDA $0CB0,X                 ; D979
    CLC                         ; D97C
    ADC $0C74,X                 ; D97D
    LSR A                       ; D980
    STA $0E                     ; D981
    LDA $0878,X                 ; D983
    SEC                         ; D986
    SBC $0C74,X                 ; D987
    STA $12                     ; D98A
    LDA $0896,X                 ; D98C
    SBC #$00                    ; D98F
    STA $13                     ; D991
    LDA $12                     ; D993
    CLC                         ; D995
    ADC $0E                     ; D996
    STA $12                     ; D998
    LDA $13                     ; D99A
    ADC #$00                    ; D99C
    STA $13                     ; D99E
    RTS                         ; D9A0
HitCenterXOfX:
; evidence: X half of HitCenterOfX
    LDA $0CCE,X                 ; D9A1
    CLC                         ; D9A4
    ADC $0C92,X                 ; D9A5
    LSR A                       ; D9A8
    STA $10                     ; D9A9
    LDA $08D2,X                 ; D9AB
    SEC                         ; D9AE
    SBC $0C92,X                 ; D9AF
    STA $14                     ; D9B2
    LDA $08F0,X                 ; D9B4
    SBC #$00                    ; D9B7
    STA $15                     ; D9B9
    LDA $14                     ; D9BB
    CLC                         ; D9BD
    ADC $10                     ; D9BE
    STA $14                     ; D9C0
    LDA $15                     ; D9C2
    ADC #$00                    ; D9C4
    STA $15                     ; D9C6
    RTS                         ; D9C8
HitCenterOfY:
; evidence: same as HitCenterOfX for object Y
    JSR HitCenterYOfY           ; D9C9
    JSR HitCenterXOfY           ; D9CC
    RTS                         ; D9CF
HitCenterYOfY:
; evidence: Y half of HitCenterOfY
    LDA $0CB0,Y                 ; D9D0
    CLC                         ; D9D3
    ADC $0C74,Y                 ; D9D4
    LSR A                       ; D9D7
    STA $00                     ; D9D8
    LDA $0878,Y                 ; D9DA
    SEC                         ; D9DD
    SBC $0C74,Y                 ; D9DE
    STA $06                     ; D9E1
    LDA $0896,Y                 ; D9E3
    SBC #$00                    ; D9E6
    STA $07                     ; D9E8
    LDA $06                     ; D9EA
    CLC                         ; D9EC
    ADC $00                     ; D9ED
    STA $06                     ; D9EF
    LDA $07                     ; D9F1
    ADC #$00                    ; D9F3
    STA $07                     ; D9F5
    RTS                         ; D9F7
HitCenterXOfY:
; evidence: X half of HitCenterOfY
    LDA $0CCE,Y                 ; D9F8
    CLC                         ; D9FB
    ADC $0C92,Y                 ; D9FC
    LSR A                       ; D9FF
    STA $04                     ; DA00
    LDA $08D2,Y                 ; DA02
    SEC                         ; DA05
    SBC $0C92,Y                 ; DA06
    STA $02                     ; DA09
    LDA $08F0,Y                 ; DA0B
    SBC #$00                    ; DA0E
    STA $03                     ; DA10
    LDA $02                     ; DA12
    CLC                         ; DA14
    ADC $04                     ; DA15
    STA $02                     ; DA17
    LDA $03                     ; DA19
    ADC #$00                    ; DA1B
    STA $03                     ; DA1D
    RTS                         ; DA1F
TestHitOverlap:
    LDA $0E                     ; DA20
    CLC                         ; DA22
    ADC $00                     ; DA23
    STA $00                     ; DA25
    LDA $10                     ; DA27
    CLC                         ; DA29
    ADC $04                     ; DA2A
    STA $04                     ; DA2C
    LDA $12                     ; DA2E
    SEC                         ; DA30
    SBC $06                     ; DA31
    STA $06                     ; DA33
    LDA $13                     ; DA35
    SBC $07                     ; DA37
    STA $07                     ; DA39
    BPL LDA4E                   ; DA3B
    LDA $06                     ; DA3D
    EOR #$FF                    ; DA3F
    CLC                         ; DA41
    ADC #$01                    ; DA42
    STA $06                     ; DA44
    LDA $07                     ; DA46
    EOR #$FF                    ; DA48
    ADC #$00                    ; DA4A
    STA $07                     ; DA4C
LDA4E:
    LDA $14                     ; DA4E
    SEC                         ; DA50
    SBC $02                     ; DA51
    STA $02                     ; DA53
    LDA $15                     ; DA55
    SBC $03                     ; DA57
    STA $03                     ; DA59
    BPL LDA6E                   ; DA5B
    LDA $02                     ; DA5D
    EOR #$FF                    ; DA5F
    CLC                         ; DA61
    ADC #$01                    ; DA62
    STA $02                     ; DA64
    LDA $03                     ; DA66
    EOR #$FF                    ; DA68
    ADC #$00                    ; DA6A
    STA $03                     ; DA6C
LDA6E:
    LDA $07                     ; DA6E
    BNE LDA81                   ; DA70
    LDA $03                     ; DA72
    BNE LDA81                   ; DA74
    LDA $00                     ; DA76
    CMP $06                     ; DA78
    BCC LDA82                   ; DA7A
    LDA $04                     ; DA7C
    CMP $02                     ; DA7E
    RTS                         ; DA80
LDA81:
    CLC                         ; DA81
LDA82:
    RTS                         ; DA82
RecordHit:
; evidence: stores hit partner/flags for both objects after an overlap test
    TXA                         ; DA83
    ORA #$40                    ; DA84
    STA $0B84,Y                 ; DA86
    TYA                         ; DA89
    ORA #$40                    ; DA8A
    STA $0B84,X                 ; DA8C
    LDA $0B2A,X                 ; DA8F
    CMP #$FF                    ; DA92
    BEQ LDAA1                   ; DA94
    SEC                         ; DA96
    SBC $0B48,Y                 ; DA97
    BCS LDA9E                   ; DA9A
    LDA #$00                    ; DA9C
LDA9E:
    STA $0B2A,X                 ; DA9E
LDAA1:
    LDA $0B2A,Y                 ; DAA1
    CMP #$FF                    ; DAA4
    BEQ LDAB3                   ; DAA6
    SEC                         ; DAA8
    SBC $0B48,X                 ; DAA9
    BCS LDAB0                   ; DAAC
    LDA #$00                    ; DAAE
LDAB0:
    STA $0B2A,Y                 ; DAB0
LDAB3:
    RTS                         ; DAB3
    LDX #$00                    ; DAB4
LDAB6:
    LDA $0B66,X                 ; DAB6
    AND #$0F                    ; DAB9
    BEQ LDAE0                   ; DABB
    JSR HitCenterOfX            ; DABD
    LDY #$1A                    ; DAC0
LDAC2:
    TYA                         ; DAC2
    EOR FrameCounter            ; DAC3
    AND #$01                    ; DAC5
    BNE LDADB                   ; DAC7
    LDA $0B66,Y                 ; DAC9
    AND #$0F                    ; DACC
    BEQ LDADB                   ; DACE
    JSR HitCenterOfY            ; DAD0
    JSR TestHitOverlap          ; DAD3
    BCC LDADB                   ; DAD6
    JSR RecordHit               ; DAD8
LDADB:
    INY                         ; DADB
    CPY #$1B                    ; DADC
    BNE LDAC2                   ; DADE
LDAE0:
    INX                         ; DAE0
    CPX #$01                    ; DAE1
    BNE LDAB6                   ; DAE3
    RTS                         ; DAE5
CheckHitsSlot0vs1to19:
; evidence: X=0, Y=1..$13: HitCenterOfX/OfY, TestHitOverlap, RecordHit (loop body only in .byte, i.e. never logged as run); called from ProMain loop
    LDX #$00                    ; DAE6
LDAE8:
    LDA $0B66,X                 ; DAE8
    AND #$0F                    ; DAEB
    BEQ LDB12                   ; DAED
    JSR HitCenterOfX            ; DAEF
    LDY #$01                    ; DAF2
LDAF4:
    TYA                         ; DAF4
    EOR FrameCounter            ; DAF5
    AND #$01                    ; DAF7
    BNE LDB0D                   ; DAF9
    LDA $0B66,Y                 ; DAFB
    AND #$0F                    ; DAFE
    BEQ LDB0D                   ; DB00
    JSR HitCenterOfY            ; DB02
    JSR TestHitOverlap          ; DB05
    BCC LDB0D                   ; DB08
    JSR RecordHit               ; DB0A
LDB0D:
    INY                         ; DB0D
    CPY #$14                    ; DB0E
    BNE LDAF4                   ; DB10
LDB12:
    INX                         ; DB12
    CPX #$01                    ; DB13
    BNE LDAE8                   ; DB15
    RTS                         ; DB17
    LDX #$00                    ; DB18
LDB1A:
    LDA $0B66,X                 ; DB1A
    AND #$0F                    ; DB1D
    BEQ LDB44                   ; DB1F
    JSR HitCenterOfX            ; DB21
    LDY #$14                    ; DB24
LDB26:
    TYA                         ; DB26
    EOR FrameCounter            ; DB27
    AND #$01                    ; DB29
    BNE LDB3F                   ; DB2B
    LDA $0B66,Y                 ; DB2D
    AND #$0F                    ; DB30
    BEQ LDB3F                   ; DB32
    JSR HitCenterOfY            ; DB34
    JSR TestHitOverlap          ; DB37
    BCC LDB3F                   ; DB3A
    JSR RecordHit               ; DB3C
LDB3F:
    INY                         ; DB3F
    CPY #$18                    ; DB40
    BNE LDB26                   ; DB42
LDB44:
    INX                         ; DB44
    CPX #$01                    ; DB45
    BNE LDB1A                   ; DB47
    RTS                         ; DB49
CheckHitsSlots1to19vs24to25:
; evidence: X=1..$13 against Y=$18..$19 on alternate frames: TestHitOverlap then RecordHit; called from ProMain loop
    LDX #$01                    ; DB4A
LDB4C:
    LDA $0B66,X                 ; DB4C
    AND #$0F                    ; DB4F
    BEQ LDB76                   ; DB51
    JSR HitCenterOfX            ; DB53
    LDY #$18                    ; DB56
LDB58:
    TYA                         ; DB58
    EOR FrameCounter            ; DB59
    AND #$01                    ; DB5B
    BNE LDB71                   ; DB5D
    LDA $0B66,Y                 ; DB5F
    AND #$0F                    ; DB62
    BEQ LDB71                   ; DB64
    JSR HitCenterOfY            ; DB66
    JSR TestHitOverlap          ; DB69
    BCC LDB71                   ; DB6C
    JSR RecordHit               ; DB6E
LDB71:
    INY                         ; DB71
    CPY #$1A                    ; DB72
    BNE LDB58                   ; DB74
LDB76:
    INX                         ; DB76
    CPX #$14                    ; DB77
    BNE LDB4C                   ; DB79
    RTS                         ; DB7B
    LDX #$01                    ; DB7C
LDB7E:
    LDA $0B66,X                 ; DB7E
    AND #$0F                    ; DB81
    BEQ LDBA8                   ; DB83
    JSR HitCenterOfX            ; DB85
    LDY #$14                    ; DB88
LDB8A:
    TYA                         ; DB8A
    EOR FrameCounter            ; DB8B
    AND #$01                    ; DB8D
    BNE LDBA3                   ; DB8F
    LDA $0B66,Y                 ; DB91
    AND #$0F                    ; DB94
    BEQ LDBA3                   ; DB96
    JSR HitCenterOfY            ; DB98
    JSR TestHitOverlap          ; DB9B
    BCC LDBA3                   ; DB9E
    JSR RecordHit               ; DBA0
LDBA3:
    INY                         ; DBA3
    CPY #$18                    ; DBA4
    BNE LDB8A                   ; DBA6
LDBA8:
    INX                         ; DBA8
    CPX #$14                    ; DBA9
    BNE LDB7E                   ; DBAB
    RTS                         ; DBAD
    .byte $A2,$00,$BD,$66,$0B,$29,$0F,$F0,$2E,$A9,$FF,$9D,$44,$0F,$20,$72
    .byte $D9,$A0,$1B,$B9,$66,$0B,$29,$0F,$F0,$18,$A9,$FF,$99,$44,$0F,$20
    .byte $C9,$D9,$20,$20,$DA,$90,$0B,$20,$83,$DA,$98,$9D,$44,$0F,$8A,$99
    .byte $44,$0F,$C8,$C0,$1E,$D0,$DC,$E8,$E0,$01,$D0,$C6,$60
ClearHitFlags:
; evidence: clears bit 6 (hit) of $0B84 for all 30 slots; RecordHit sets it
    LDX #$00                    ; DBEB
LDBED:
    LDA $0B84,X                 ; DBED
    AND #$40                    ; DBF0
    BEQ LDBFC                   ; DBF2
    LDA $0B84,X                 ; DBF4
    AND #$BF                    ; DBF7
    STA $0B84,X                 ; DBF9
LDBFC:
    INX                         ; DBFC
    CPX #$1E                    ; DBFD
    BNE LDBED                   ; DBFF
    RTS                         ; DC01
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
