; Target Shoot -- bank $196, file $32C000-$32DFFF, CPU $C000-$DFFF
; code 5414 bytes, CPU data 821, graphics 0, untouched 4000
.segment "BANK_196"

; data region $32C000-$32C000 (unused): bank 196 $C000: bank number byte $0C (twice the bank's place in the module, as $0A at 195:$A000 and $0E at 197:$E000); no instruction operand reads $C000
    .byte $0C
StopAllSound:
; clears the six channel priorities $0707-$070C and $076A, then SilenceApu
    LDA #$00                    ; C001
    STX SndPtr                  ; C003
    TAX                         ; C005
LC006:
    STA SndChanSound,X          ; C006
    INX                         ; C009
    CPX #$06                    ; C00A
    BCC LC006                   ; C00C
    STA SndFrameDivider         ; C00E
    LDX SndPtr                  ; C011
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
    STA SndCurSound             ; C045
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
    STX SndScratch              ; C059
    STY SndScratch+1            ; C05B
    LDA SndCurSound             ; C05D
    ASL A                       ; C060
    TAY                         ; C061
    LDA LD0CC,Y                 ; C062
    STA SndHeaderPtr            ; C065
    INY                         ; C067
    LDA LD0CC,Y                 ; C068
    STA SndHeaderPtr+1          ; C06B
    LDY #$00                    ; C06D
    LDA (SndHeaderPtr),Y        ; C06F
    STA SndTrackCount           ; C071
LC073:
    INY                         ; C073
    LDA (SndHeaderPtr),Y        ; C074
    TAX                         ; C076
    LDA SndCurSound             ; C077
    CMP SndChanSound,X          ; C07A
    BCS LC084                   ; C07D
    INY                         ; C07F
    INY                         ; C080
    JMP LC0EA                   ; C081
LC084:
    INY                         ; C084
    LDA (SndHeaderPtr),Y        ; C085
    STA SndStreamLo,X           ; C087
    STA SndTrackPtr             ; C08A
    INY                         ; C08C
    LDA (SndHeaderPtr),Y        ; C08D
    STA SndStreamHi,X           ; C08F
    STA SndTrackPtr+1           ; C092
    LDA #$00                    ; C094
    STA SndLoopCount,X          ; C096
    LDA #$01                    ; C099
    STA SndNoteTimer,X          ; C09B
    CPX #$03                    ; C09E
    BEQ LC0CE                   ; C0A0
    LDA #$F8                    ; C0A2
    STA SndPeriodHiLast,X       ; C0A4
    CPX #$05                    ; C0A7
    BEQ LC0CE                   ; C0A9
    LDA #$00                    ; C0AB
    STA SndChanMode,X           ; C0AD
    STA SndVolumeLimit,X        ; C0B0
    STA SndPeriodOffset,X       ; C0B3
    CPX #$04                    ; C0B6
    BEQ LC0CE                   ; C0B8
    STA SndTranspose,X          ; C0BA
    CPX #$02                    ; C0BD
    BEQ LC0CE                   ; C0BF
    STA SndAltDuty,X            ; C0C1
    LDA #$01                    ; C0C4
    STA SndPitchEnvDelay,X      ; C0C6
    LDA #$80                    ; C0C9
    STA SndEchoMode,X           ; C0CB
LC0CE:
    STY SndPtr                  ; C0CE
    LDY #$00                    ; C0D0
    LDA (SndTrackPtr),Y         ; C0D2
    INY                         ; C0D4
    CMP #$10                    ; C0D5
    BCC LC0DE                   ; C0D7
    CPX #$04                    ; C0D9
    BEQ LC0DE                   ; C0DB
    DEY                         ; C0DD
LC0DE:
    TYA                         ; C0DE
    STA SndChanFlags,X          ; C0DF
    LDY SndPtr                  ; C0E2
    LDA SndCurSound             ; C0E4
    STA SndChanSound,X          ; C0E7
LC0EA:
    DEC SndTrackCount           ; C0EA
    BMI LC0F1                   ; C0EC
    JMP LC073                   ; C0EE
LC0F1:
    LDX SndScratch              ; C0F1
    LDY SndScratch+1            ; C0F3
    RTS                         ; C0F5
; data region $32C0F6-$32C0FF (unused): bank 196 $C0F6-$C0FF: start of the never-run sound driver routine $C0F6 (the mute/unmute step: STA $075D, CMP #$00, BEQ $C100, JMP $C013); it continues at $C100 (see the line for $C101; its end, JSR $C11C / RTS, is noted at $C10D); its only caller is JSR $C0F6 at $C160 inside the never-run code $C142-$C162 (noted at $C142, which nothing reaches): no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 190-197 gives $C0F6 anywhere else and no branch targets it (the pair at $C161 is that JSR operand); no instruction in it ran in the recordings: the one flag, on $C0F6, is the discarded read after the RTS at $C0F5
    .byte $8D,$5D,$07,$C9,$00,$F0,$03,$4C,$13,$C0
; data region $32C100-$32C100 (unused): bank 196 $C100: the opcode of LDA $070B at $C100, the target of BEQ $C100 at $C0FB in the never-run sound driver routine $C0F6 (ApplySoundMute; the lines for $32C0F6 and $32C101 hold the bytes before and after it and the evidence that nothing calls it). Its read flag does not make it data: it stands in the middle of that routine's instruction stream, and no operand or pointer word in the code banks 195-197 gives $C100 (the byte pair $00,$C1 at $E1E1 is sprite data); what read it was not traced
    .byte $AD
; data region $32C101-$32C10C (unused): bank 196 $C101-$C10C: second part of the never-run sound driver routine $C0F6 (see the line for $C0F6): the operand bytes of LDA $070B at $C100, then BNE $C111, LDA $0707, BEQ $C111, LDX #$00 and the opcode of LDY #$00 at $C10C (its operand, JSR $C11C and the RTS are noted at $C10D); reached only by the BEQ at $C0FB inside the routine, whose only caller is the never-run JSR at $C160: no JSR/JMP operand or branch outside the routine gives an address in $C100-$C10C (the byte pairs $00,$C1 found are graphics in bank 190; the pairs $01,$C1 at $D1C3 and $D239-$D23E in bank 196 are table data read by the CPU, and $C101 is the middle of an instruction); no instruction in it ran in the recordings: the flag on $C10C is the discarded read of the page-crossing branch at $C1F0, and the opcode byte $C100 before it carries a read mark that no executed instruction explains (a discarded read of a kind the tool does not list)
    .byte $0B,$07,$D0,$0C,$AD,$07,$07,$F0,$07,$A2,$00,$A0
; data region $32C10D-$32C111 (unused): end of the sound driver routine at $C0F6 (LDY #0, JSR $C11C, RTS), called only from $C160 in the routine at $C142, which nothing calls (same as Sea Destroyer's $8722)
    .byte $00,$20,$1C,$C1,$60
LC112:
    LDA #$30                    ; C112
    STA SQ1_VOL,X               ; C114
    JSR ApuWriteDelay           ; C117
    BNE LC12E                   ; C11A
RestoreChannelVolume:
; volume $30 if the channel is resting or muted ($0713,X & $41, $0769), else WriteChannelVolume; then the saved period back to SQ1_LO/HI,Y
    LDA SndChanFlags,X          ; C11C
    AND #$41                    ; C11F
    ORA SndMuteFlag             ; C121
    BNE LC112                   ; C124
    LDA SndChanVolume,X         ; C126
    JSR WriteChannelVolume      ; C129
    LDX #$00                    ; C12C
LC12E:
    LDA SndPeriodLoLast,X       ; C12E
    STA SQ1_LO,Y                ; C131
    JSR ApuWriteDelay           ; C134
    LDA SndPeriodHiLast,X       ; C137
    ORA #$08                    ; C13A
    STA SQ1_HI,Y                ; C13C
    JMP ApuWriteDelay           ; C13F
; data region $32C142-$32C162 (unused): sound driver routine at $C142 that nothing calls: a frame divider on $076A/$0770, then JSR $C0F6 when $0700 differs from $0769, falling into UpdateSoundChannels ($C163); decodes cleanly; no JSR/JMP operand, word or immediate pair for it in banks 195-197 (same as Sea Destroyer's $876E)
    .byte $AD,$6A,$07,$F0,$11,$EE,$70,$07,$AD,$70,$07,$CD,$6A,$07,$D0,$06
    .byte $A9,$00,$8D,$70,$07,$60,$AD,$00,$07,$CD,$69,$07,$F0,$03,$20,$F6
    .byte $C0
UpdateSoundChannels:
; for the 6 channels with a priority set, UpdateSoundChannel
    LDX #$00                    ; C163
    LDY #$00                    ; C165
LC167:
    STX SndCurChannel           ; C167
    STY SndCurRegOffset         ; C16A
    LDA SndChanSound,X          ; C16D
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
    LDA SndMuteFlag             ; C185
    BEQ LC191                   ; C188
    LDA SndChanSound,X          ; C18A
    CMP #$27                    ; C18D
    BNE LC181                   ; C18F
LC191:
    DEC SndNoteTimer,X          ; C191
    BNE LC1A8                   ; C194
    LDY #$00                    ; C196
    LDA SndStreamLo,X           ; C198
    STA SndStreamPtr            ; C19B
    LDA SndStreamHi,X           ; C19D
    STA SndStreamPtr+1          ; C1A0
    LDA SndChanFlags,X          ; C1A2
    JMP ReadChannelCommands     ; C1A5
LC1A8:
    CPX #$02                    ; C1A8
    BEQ LC21D                   ; C1AA
    BCS LC181                   ; C1AC
    LDA SndChanFlags,X          ; C1AE
    AND #$41                    ; C1B1
    BNE LC181                   ; C1B3
    LDA SndEchoMode,X           ; C1B5
    BMI LC1DE                   ; C1B8
    LDA SndChanTempo,X          ; C1BA
    STA SndPtr                  ; C1BD
    LDA SndEchoMode,X           ; C1BF
    AND #$10                    ; C1C2
    BEQ LC1CB                   ; C1C4
    LDA SndPtr                  ; C1C6
    ASL A                       ; C1C8
    STA SndPtr                  ; C1C9
LC1CB:
    LDA SndNoteTimer,X          ; C1CB
LC1CE:
    SEC                         ; C1CE
    SBC SndPtr                  ; C1CF
    BEQ LC20D                   ; C1D1
    BCS LC1CE                   ; C1D3
LC1D5:
    LDA SndChanFlags,X          ; C1D5
    AND #$06                    ; C1D8
    CMP #$06                    ; C1DA
    BEQ LC1ED                   ; C1DC
LC1DE:
    LDA SndChanMode,X           ; C1DE
    AND #$10                    ; C1E1
    BEQ LC1ED                   ; C1E3
    DEC SndPitchEnvDelay,X      ; C1E5
    BNE LC1ED                   ; C1E8
    INC SndPitchEnvDelay,X      ; C1EA
LC1ED:
    DEC SndVolEnvDelay,X        ; C1ED
    BNE LC20C                   ; C1F0
    INC SndVolEnvDelay,X        ; C1F2
    JSR CheckNoteRelease        ; C1F5
    LDA SndChanFlags,X          ; C1F8
    AND #$06                    ; C1FB
    TAY                         ; C1FD
    LDA LCDCD,Y                 ; C1FE
    STA SndPtr                  ; C201
    INY                         ; C203
    LDA LCDCD,Y                 ; C204
    STA SndPtr+1                ; C207
    JMP (SndPtr)                ; C209
LC20C:
    RTS                         ; C20C
LC20D:
    LDA SndNotePeriodLo,X       ; C20D
    STA SndPeriod               ; C210
    LDA SndNotePeriodHi,X       ; C212
    STA SndPeriod+1             ; C215
    JSR RecordPeriodHistory     ; C217
    JMP LC1D5                   ; C21A
LC21D:
    INC SndTriangleTick         ; C21D
    LDA SndTriangleTick         ; C220
    AND #$40                    ; C223
    BNE LC248                   ; C225
    LDA SndTriangleTick         ; C227
    AND #$0F                    ; C22A
    BNE LC248                   ; C22C
    LDA SndNoteLevel,X          ; C22E
    BEQ LC248                   ; C231
    CMP #$80                    ; C233
    BCS LC248                   ; C235
    LDA SndTriLinear            ; C237
    SEC                         ; C23A
    SBC #$40                    ; C23B
    BCC LC248                   ; C23D
    STA SndTriLinear            ; C23F
; data region $32C242-$32C242 (code): code reachable from executed code but not decoded: BCC fall-through at $C23D
    STA TRI_LINEAR              ; C242
    JSR ApuWriteDelay           ; C245
LC248:
    RTS                         ; C248
StepVolumeEnvelope:
; envelope table (index $0797,X, position $079B,X): duration and volume steps written with SetChannelVolume
    LDA SndVolEnvelope,X        ; C249
    ASL A                       ; C24C
    TAY                         ; C24D
    LDA LCE45,Y                 ; C24E
    STA SndPtr                  ; C251
    INY                         ; C253
    LDA LCE45,Y                 ; C254
    STA SndPtr+1                ; C257
LC259:
    LDA SndVolEnvStep,X         ; C259
    TAY                         ; C25C
    LDA (SndPtr),Y              ; C25D
    CMP #$FB                    ; C25F
    BCS LC2BE                   ; C261
    CMP #$10                    ; C263
    BCC LC26E                   ; C265
    LSR A                       ; C267
    LSR A                       ; C268
    LSR A                       ; C269
    LSR A                       ; C26A
    STA SndVolEnvDelay,X        ; C26B
LC26E:
    INC SndVolEnvStep,X         ; C26E
    LDA (SndPtr),Y              ; C271
    AND #$0F                    ; C273
    BEQ SetChannelVolume        ; C275
    SEC                         ; C277
    SBC SndVolumeDrop,X         ; C278
    BCC LC281                   ; C27B
    BEQ LC281                   ; C27D
    BNE SetChannelVolume        ; C27F
LC281:
    LDA #$01                    ; C281
SetChannelVolume:
; stores A in the channel volume $075B,X, then WriteChannelVolume
    STA SndChanVolume,X         ; C283
WriteChannelVolume:
; volume $075B,X less the channel's limit, ORed with the duty, written to the channel's volume register
    ORA SndChanVolume,X         ; C286
    BEQ LC293                   ; C289
    SEC                         ; C28B
    SBC SndVolumeLimit,X        ; C28C
    BCC LC2B0                   ; C28F
    BEQ LC2B0                   ; C291
LC293:
    STA SndPtr                  ; C293
    LDA SndChanMode,X           ; C295
    AND #$20                    ; C298
    BNE LC2B4                   ; C29A
    LDA SndPtr                  ; C29C
    ORA SndChanDuty,X           ; C29E
LC2A1:
    JSR GetChannelRegOffset     ; C2A1
    BCS LC2AC                   ; C2A4
    STA SQ1_VOL,X               ; C2A6
    JSR ApuWriteDelay           ; C2A9
LC2AC:
    LDX SndCurChannel           ; C2AC
    RTS                         ; C2AF
LC2B0:
    LDA #$01                    ; C2B0
    BNE LC293                   ; C2B2
LC2B4:
    LDA SndAltDuty,X            ; C2B4
    AND #$F0                    ; C2B7
    ORA SndPtr                  ; C2B9
    JMP LC2A1                   ; C2BB
LC2BE:
    CMP #$FE                    ; C2BE
    BEQ LC2D0                   ; C2C0
    BCS LC343                   ; C2C2
    INC SndVolEnvStep,X         ; C2C4
    LDA SndVolEnvStep,X         ; C2C7
    STA SndVolEnvLoopStep,X     ; C2CA
    JMP LC259                   ; C2CD
LC2D0:
    INY                         ; C2D0
    INC SndVolEnvLoopCount,X    ; C2D1
    LDA (SndPtr),Y              ; C2D4
    CMP SndVolEnvLoopCount,X    ; C2D6
    BNE LC2EC                   ; C2D9
    LDA #$00                    ; C2DB
    STA SndVolEnvLoopCount,X    ; C2DD
    STA SndVolEnvLoopStep,X     ; C2E0
    INC SndVolEnvStep,X         ; C2E3
    INC SndVolEnvStep,X         ; C2E6
    JMP LC259                   ; C2E9
LC2EC:
    LDA SndVolEnvLoopStep,X     ; C2EC
    STA SndVolEnvStep,X         ; C2EF
    JMP LC259                   ; C2F2
LC2F5:
; data region $32C2F5-$32C308 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $C1FB
    DEC SndVolEnvStep,X         ; C2F5
    BMI LC343                   ; C2F8
    DEC SndChanVolume,X         ; C2FA
    BMI LC305                   ; C2FD
    LDA SndChanVolume,X         ; C2FF
    JMP SetChannelVolume        ; C302
LC305:
    INC SndChanVolume,X         ; C305
    RTS                         ; C308
LC309:
    LDA SndChanFlags,X          ; C309
    AND #$02                    ; C30C
    BNE LC35A                   ; C30E
CheckNoteRelease:
; once the note time $0701,X drops below the release point sets bits 1-2 of $0713,X and may pick a release volume
    LDA SndChanFlags,X          ; C310
    AND #$06                    ; C313
    CMP #$06                    ; C315
    BEQ LC34D                   ; C317
    LDA SndNoteTimer,X          ; C319
    CMP SndReleaseTime,X        ; C31C
    BCS LC34D                   ; C31F
    LDA SndChanFlags,X          ; C321
    ORA #$06                    ; C324
    STA SndChanFlags,X          ; C326
    LDA SndAltDuty,X            ; C329
    AND #$0C                    ; C32C
    BNE LC34E                   ; C32E
    JMP SelectReleaseVolumeFlags; C330
SelectReleaseVolumeFlags:
; at the release: sets $0772,X bit 5 if bit 1 of $07B9,X is set
    LDA SndAltDuty,X            ; C333
    AND #$02                    ; C336
    BEQ LC342                   ; C338
    LDA SndChanMode,X           ; C33A
    ORA #$20                    ; C33D
    STA SndChanMode,X           ; C33F
LC342:
    RTS                         ; C342
LC343:
    LDA SndChanFlags,X          ; C343
    ORA #$04                    ; C346
    AND #$FD                    ; C348
    STA SndChanFlags,X          ; C34A
LC34D:
    RTS                         ; C34D
LC34E:
    LSR A                       ; C34E
    LSR A                       ; C34F
    STA SndPtr                  ; C350
    JSR SelectReleaseVolumeFlags; C352
    LDA SndPtr                  ; C355
    JMP SetChannelVolume        ; C357
LC35A:
    LDA SndEchoMode,X           ; C35A
    BMI LC389                   ; C35D
    STY SndPtr                  ; C35F
    LDA SndEchoMode,X           ; C361
    AND #$0F                    ; C364
    STA SndScratch              ; C366
    LDA SndPeriodHistIndex,X    ; C368
    SEC                         ; C36B
    SBC #$01                    ; C36C
    AND #$03                    ; C36E
    SEC                         ; C370
    SBC SndScratch              ; C371
    AND #$03                    ; C373
    CPX #$01                    ; C375
    BNE LC37B                   ; C377
    ORA #$04                    ; C379
LC37B:
    TAY                         ; C37B
    LDA SndPeriodHistLo,Y       ; C37C
    STA SndPeriod               ; C37F
    LDA SndPeriodHistHi,Y       ; C381
    STA SndPeriod+1             ; C384
    JSR WritePeriodRegisters    ; C386
LC389:
    LDA SndAltDuty,X            ; C389
    AND #$0C                    ; C38C
    BNE LC34D                   ; C38E
    LDA SndVolEnvelope,X        ; C390
    BMI LC3BA                   ; C393
    LDA SndVolEnvStep,X         ; C395
    BMI LC3BA                   ; C398
    DEC SndFadeTimer,X          ; C39A
    BEQ LC3A2                   ; C39D
    JMP StepVolumeEnvelope      ; C39F
LC3A2:
    INC SndVolumeDrop,X         ; C3A2
    LDA SndVolumeDrop,X         ; C3A5
    CMP #$10                    ; C3A8
    BCC LC3B1                   ; C3AA
    LDA #$0F                    ; C3AC
    STA SndVolumeDrop,X         ; C3AE
LC3B1:
    LDA SndFadeRate,X           ; C3B1
    STA SndFadeTimer,X          ; C3B4
    JMP StepVolumeEnvelope      ; C3B7
LC3BA:
    DEC SndFadeTimer,X          ; C3BA
    BNE LC34D                   ; C3BD
    LDA SndFadeRate,X           ; C3BF
    STA SndFadeTimer,X          ; C3C2
    DEC SndChanVolume,X         ; C3C5
    BMI LC3D3                   ; C3C8
    LDA #$01                    ; C3CA
    CMP SndChanVolume,X         ; C3CC
    BEQ LC3D3                   ; C3CF
    BCS LC3D9                   ; C3D1
LC3D3:
    LDA SndChanVolume,X         ; C3D3
    JMP WriteChannelVolume      ; C3D6
LC3D9:
    INC SndChanVolume,X         ; C3D9
    RTS                         ; C3DC
StepPitchEnvelope:
; pitch-envelope table (index $07B1,X, position $07B3,X): step * $07AF,X added to or taken from the base period; $FB-$FF loop/end codes
    LDA SndPitchEnvelope,X      ; C3DD
    ASL A                       ; C3E0
    TAY                         ; C3E1
    LDA LCE45,Y                 ; C3E2
    STA SndPtr                  ; C3E5
    INY                         ; C3E7
    LDA LCE45,Y                 ; C3E8
    STA SndPtr+1                ; C3EB
    LDA SndPitchEnvStep,X       ; C3ED
    TAY                         ; C3F0
    LDA (SndPtr),Y              ; C3F1
    CMP #$FB                    ; C3F3
    BCS LC469                   ; C3F5
    CMP #$10                    ; C3F7
    BCC LC402                   ; C3F9
    LSR A                       ; C3FB
    LSR A                       ; C3FC
    LSR A                       ; C3FD
    LSR A                       ; C3FE
    STA SndPitchEnvDelay,X      ; C3FF
LC402:
    INC SndPitchEnvStep,X       ; C402
    LDA (SndPtr),Y              ; C405
    AND #$0F                    ; C407
    STA SndPtr                  ; C409
    CMP #$08                    ; C40B
    BCS LC416                   ; C40D
    JSR ScalePitchStep          ; C40F
    JSR AddToBasePeriod         ; C412
    RTS                         ; C415
LC416:
    LDA #$10                    ; C416
    SEC                         ; C418
    SBC SndPtr                  ; C419
    STA SndPtr                  ; C41B
    JSR ScalePitchStep          ; C41D
    JSR SubtractFromBasePeriod  ; C420
    RTS                         ; C423
ScalePitchStep:
; $94 = $94 * $07AF,X by repeated addition
    LDA SndPitchEnvScale,X      ; C424
    TAX                         ; C427
    LDA SndPtr                  ; C428
LC42A:
    DEX                         ; C42A
    BEQ LC433                   ; C42B
    CLC                         ; C42D
    ADC SndPtr                  ; C42E
    JMP LC42A                   ; C430
LC433:
    LDX SndCurChannel           ; C433
    STA SndPtr                  ; C436
    RTS                         ; C438
AddToBasePeriod:
; $9E/$9F = the channel's base period + A
    CLC                         ; C439
    ADC SndNotePeriodLo,X       ; C43A
    STA SndPeriod               ; C43D
    BCC LC449                   ; C43F
    LDA SndNotePeriodHi,X       ; C441
    STA SndPeriod+1             ; C444
    INC SndPeriod+1             ; C446
    RTS                         ; C448
LC449:
    LDA SndNotePeriodHi,X       ; C449
    STA SndPeriod+1             ; C44C
    RTS                         ; C44E
SubtractFromBasePeriod:
; $9E/$9F = the channel's base period - $94
    LDA SndNotePeriodLo,X       ; C44F
    SEC                         ; C452
    SBC SndPtr                  ; C453
    BCS LC461                   ; C455
    STA SndPeriod               ; C457
    LDA SndNotePeriodHi,X       ; C459
    STA SndPeriod+1             ; C45C
    DEC SndPeriod+1             ; C45E
    RTS                         ; C460
LC461:
    STA SndPeriod               ; C461
    LDA SndNotePeriodHi,X       ; C463
    STA SndPeriod+1             ; C466
    RTS                         ; C468
LC469:
    CMP #$FE                    ; C469
    BEQ LC47B                   ; C46B
    BCS LC4A0                   ; C46D
    INC SndPitchEnvStep,X       ; C46F
    LDA SndPitchEnvStep,X       ; C472
    STA SndPitchEnvLoopStep,X   ; C475
    JMP StepPitchEnvelope       ; C478
LC47B:
    INY                         ; C47B
    INC SndPitchEnvLoopCount,X  ; C47C
    LDA (SndPtr),Y              ; C47F
    CMP SndPitchEnvLoopCount,X  ; C481
    BNE LC497                   ; C484
    LDA #$00                    ; C486
    STA SndPitchEnvLoopCount,X  ; C488
    STA SndPitchEnvLoopStep,X   ; C48B
    INC SndPitchEnvStep,X       ; C48E
    INC SndPitchEnvStep,X       ; C491
    JMP StepPitchEnvelope       ; C494
LC497:
    LDA SndPitchEnvLoopStep,X   ; C497
    STA SndPitchEnvStep,X       ; C49A
    JMP StepPitchEnvelope       ; C49D
LC4A0:
    LDA #$FF                    ; C4A0
    STA SndPitchEnvDelay,X      ; C4A2
    RTS                         ; C4A5
ReadChannelCommands:
; A = channel flags: bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0
    LSR A                       ; C4A6
    BCC ParseCommandsFormat0    ; C4A7
    JMP ParseCommandsFormat1    ; C4A9
ParseCommandsFormat0:
; channel data with flags bit 0 clear: $C0-$FF commands through a pointer table, other bytes are notes (StartChannelNote)
    LDA SndCurChannel           ; C4AC
    CMP #$03                    ; C4AF
    BEQ LC4D9                   ; C4B1
    LDA (SndStreamPtr),Y        ; C4B3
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
    STA SndPtr                  ; C4C7
    INX                         ; C4C9
    LDA LCDE1,X                 ; C4CA
    STA SndPtr+1                ; C4CD
    LDX SndCurChannel           ; C4CF
    LDA (SndStreamPtr),Y        ; C4D2
    AND #$0F                    ; C4D4
    JMP (SndPtr)                ; C4D6
LC4D9:
    LDA (SndStreamPtr),Y        ; C4D9
    AND #$F0                    ; C4DB
    CMP #$F0                    ; C4DD
    BNE LC4EF                   ; C4DF
    LDA (SndStreamPtr),Y        ; C4E1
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
    LDA (SndStreamPtr),Y        ; C4FA
    AND #$0F                    ; C4FC
    STA SndChanTempo,X          ; C4FE
    LDA SndChanFlags,X          ; C501
    AND #$7F                    ; C504
    STA SndChanFlags,X          ; C506
    INY                         ; C509
    JMP LC4D9                   ; C50A
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; C50D
    LSR A                       ; C50F
    .byte $4A
; data region $32C511-$32C52E (code): code reachable from executed code but not decoded: LSR fall-through at $C510, reached by BEQ at $C8E4
    LSR A                       ; C511
    LSR A                       ; C512
    CMP #$0F                    ; C513
    BNE LC51D                   ; C515
    LDA #$0F                    ; C517
    STA SND_CHN                 ; C519
    RTS                         ; C51C
LC51D:
    CMP #$0C                    ; C51D
    BNE LC522                   ; C51F
    RTS                         ; C521
LC522:
    TAX                         ; C522
    LDA SndChanFlags+3          ; C523
    BMI LC560                   ; C526
    LDA LCDBB,X                 ; C528
    LDX SndCurChannel           ; C52B
    CMP #$37                    ; C52E
; data region $32C530-$32C534 (code): code reachable from executed code but not decoded: CMP fall-through at $C52E, reached by BEQ at $C8E4
    BCS PlayDmcSample           ; C530
    JMP PlayDrumSound           ; C532
LC535:
    LDA SndChanFlags,X          ; C535
    ORA #$80                    ; C538
    STA SndChanFlags,X          ; C53A
    LDA (SndStreamPtr),Y        ; C53D
    AND #$0F                    ; C53F
    CMP #$04                    ; C541
    BNE LC54E                   ; C543
    LDA #$03                    ; C545
    STA SndDrumKitOffset        ; C547
LC54A:
    INY                         ; C54A
    JMP LC4D9                   ; C54B
LC54E:
    CMP #$03                    ; C54E
    BNE LC557                   ; C550
    LDA #$0F                    ; C552
    STA SndDrumKitOffset        ; C554
LC557:
    BNE LC54A                   ; C557
    LDA #$1B                    ; C559
    STA SndDrumKitOffset        ; C55B
    BNE LC54A                   ; C55E
LC560:
    TXA                         ; C560
    CLC                         ; C561
    ADC SndDrumKitOffset        ; C562
    BNE LC570                   ; C565
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; C567
    SBC #$35                    ; C568
    STA SndCurSound             ; C56A
    LDA SndCurSound             ; C56D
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
    LDA (SndStreamPtr),Y        ; C598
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
    LDA (SndStreamPtr),Y        ; C5AE
    BNE LC5B6                   ; C5B0
LC5B2:
    CPX #$05                    ; C5B2
    BEQ LC5B6                   ; C5B4
LC5B6:
    AND #$F0                    ; C5B6
    CMP #$00                    ; C5B8
    BNE LC62F                   ; C5BA
    LDA (SndStreamPtr),Y        ; C5BC
    AND #$0F                    ; C5BE
    BNE LC5C5                   ; C5C0
    JMP LC62F                   ; C5C2
LC5C5:
    STA SndChanTempo,X          ; C5C5
    LDA SndChanFlags,X          ; C5C8
    AND #$F9                    ; C5CB
    STA SndChanFlags,X          ; C5CD
    INY                         ; C5D0
    LDA (SndStreamPtr),Y        ; C5D1
    CPX #$02                    ; C5D3
    BEQ LC61D                   ; C5D5
    CPX #$05                    ; C5D7
    BNE LC5E3                   ; C5D9
    LDA #$30                    ; C5DB
    STA SndChanDuty,X           ; C5DD
    JMP LC627                   ; C5E0
LC5E3:
    STA SndChanDuty,X           ; C5E3
    INY                         ; C5E6
    LDA (SndStreamPtr),Y        ; C5E7
    CMP #$88                    ; C5E9
    BEQ LC610                   ; C5EB
    LDA SndChanFlags,X          ; C5ED
    ORA #$80                    ; C5F0
    STA SndChanFlags,X          ; C5F2
    LDA (SndStreamPtr),Y        ; C5F5
LC5F7:
    CPX #$04                    ; C5F7
    BNE LC5FE                   ; C5F9
    STA SndSweepCh4             ; C5FB
LC5FE:
    JSR GetChannelRegOffset     ; C5FE
    BCS LC609                   ; C601
    STA SQ1_SWEEP,X             ; C603
    JSR ApuWriteDelay           ; C606
LC609:
    LDX SndCurChannel           ; C609
    INY                         ; C60C
LC60D:
    JMP ParseCommandsFormat1    ; C60D
LC610:
    LDA SndChanFlags,X          ; C610
    AND #$7F                    ; C613
    STA SndChanFlags,X          ; C615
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
    LDA (SndStreamPtr),Y        ; C633
    CMP #$10                    ; C635
    BNE LC63A                   ; C637
    INY                         ; C639
LC63A:
    LDA SndChanTempo,X          ; C63A
    STA SndNoteTimer,X          ; C63D
    LDA (SndStreamPtr),Y        ; C640
    CPX #$02                    ; C642
    BEQ LC669                   ; C644
    LSR A                       ; C646
    LSR A                       ; C647
    LSR A                       ; C648
    LSR A                       ; C649
    STA SndNoteLevel,X          ; C64A
    CPX #$05                    ; C64D
    BEQ LC65B                   ; C64F
    LDA SndChanDuty,X           ; C651
    AND #$10                    ; C654
    BEQ LC685                   ; C656
    LDA SndNoteLevel,X          ; C658
LC65B:
    ORA SndChanDuty,X           ; C65B
LC65E:
    JSR GetChannelRegOffset     ; C65E
    BCS LC669                   ; C661
    STA SQ1_VOL,X               ; C663
    JSR ApuWriteDelay           ; C666
LC669:
    LDX SndCurChannel           ; C669
    LDA (SndStreamPtr),Y        ; C66C
    AND #$0F                    ; C66E
    CPX #$05                    ; C670
    BEQ LC67D                   ; C672
    STA SndPeriod+1             ; C674
    LDA (SndStreamPtr),Y        ; C676
    BEQ LC67D                   ; C678
    INY                         ; C67A
    LDA (SndStreamPtr),Y        ; C67B
LC67D:
    STA SndPeriod               ; C67D
    JSR WriteChannelPeriod      ; C67F
    JMP SaveChannelStreamPos    ; C682
LC685:
    LDA SndChanDuty,X           ; C685
    JMP LC65E                   ; C688
LC68B:
    LDA (SndStreamPtr),Y        ; C68B
    AND #$0F                    ; C68D
    TAX                         ; C68F
    INX                         ; C690
    LDA #$00                    ; C691
    STA SndTriangleTick         ; C693
    LDA SndNoteLevel+2          ; C696
    STA SndPtr                  ; C699
    BEQ LC6B4                   ; C69B
    CMP #$80                    ; C69D
    BCS LC6CB                   ; C69F
    INC SndPtr                  ; C6A1
    LDA SndPtr                  ; C6A3
LC6A5:
    DEX                         ; C6A5
    BEQ LC6B0                   ; C6A6
    CLC                         ; C6A8
    ADC SndPtr                  ; C6A9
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
    STA SndTriLinear            ; C6BC
    LDX SndCurChannel           ; C6BF
    LDA SndChanMode,X           ; C6C2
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
    STA SndVolEnvDelay,X        ; C6D3
    LDA SndNoteLevel,X          ; C6D6
    JSR SetChannelVolume        ; C6D9
    LDA SndVolEnvelope,X        ; C6DC
    AND #$0F                    ; C6DF
    STA SndVolEnvStep,X         ; C6E1
    LDA SndChanFlags,X          ; C6E4
    AND #$BB                    ; C6E7
    ORA #$02                    ; C6E9
    STA SndChanFlags,X          ; C6EB
    LDA SndChanMode,X           ; C6EE
    AND #$DF                    ; C6F1
    STA SndChanMode,X           ; C6F3
    JMP LC769                   ; C6F6
SelectNoteVolumeFlags:
; at a note start: $0772,X bit 5 = bit 0 of $07B9,X
    LDA SndChanMode,X           ; C6F9
    AND #$DF                    ; C6FC
    STA SndChanMode,X           ; C6FE
    LDA SndAltDuty,X            ; C701
    LSR A                       ; C704
    BCC LC70F                   ; C705
    LDA SndChanMode,X           ; C707
    ORA #$20                    ; C70A
    STA SndChanMode,X           ; C70C
LC70F:
    RTS                         ; C70F
LC710:
    AND #$7F                    ; C710
    STA SndScratch              ; C712
    TXA                         ; C714
    SEC                         ; C715
    SBC SndScratch              ; C716
    BCS LC782                   ; C718
    SEC                         ; C71A
    SBC #$E8                    ; C71B
    TAX                         ; C71D
    LDA LCDE9,X                 ; C71E
    STA SndPeriod               ; C721
    INX                         ; C723
    LDA LCDE9,X                 ; C724
    STA SndPeriod+1             ; C727
    JMP LC78E                   ; C729
StartChannelNote:
; note command: SetNoteLengthFromStream, envelopes reset, then the period; channel 2 goes to the triangle path
    JSR SetNoteLengthFromStream ; C72C
    CPX #$02                    ; C72F
    BNE LC736                   ; C731
    JMP LC68B                   ; C733
LC736:
    JSR SelectNoteVolumeFlags   ; C736
    LDA SndVolEnvelope,X        ; C739
    BMI LC6D1                   ; C73C
    LDA #$00                    ; C73E
    STA SndVolumeDrop,X         ; C740
    STA SndVolEnvStep,X         ; C743
    STA SndVolEnvLoopStep,X     ; C746
    STA SndVolEnvLoopCount,X    ; C749
    STA SndVolEnvDelay,X        ; C74C
    INC SndVolEnvDelay,X        ; C74F
    STY SndScratch              ; C752
    JSR StepVolumeEnvelope      ; C754
    LDY SndScratch              ; C757
    LDA SndChanFlags,X          ; C759
    AND #$B9                    ; C75C
    STA SndChanFlags,X          ; C75E
    LDA SndChanMode,X           ; C761
    AND #$DF                    ; C764
    STA SndChanMode,X           ; C766
LC769:
    LDA (SndStreamPtr),Y        ; C769
    AND #$F0                    ; C76B
    LSR A                       ; C76D
    LSR A                       ; C76E
    LSR A                       ; C76F
    TAX                         ; C770
    TYA                         ; C771
    PHA                         ; C772
    LDY SndCurChannel           ; C773
    LDA SndTranspose,Y          ; C776
    BEQ LC783                   ; C779
    BMI LC710                   ; C77B
    TXA                         ; C77D
    CLC                         ; C77E
    ADC SndTranspose,Y          ; C77F
LC782:
    TAX                         ; C782
LC783:
    LDA LCE01,X                 ; C783
    STA SndPeriod               ; C786
    INX                         ; C788
    LDA LCE01,X                 ; C789
    STA SndPeriod+1             ; C78C
LC78E:
    PLA                         ; C78E
    TAY                         ; C78F
    LDX SndCurChannel           ; C790
    LDA SndOctave,X             ; C793
    TAX                         ; C796
LC797:
    CPX #$05                    ; C797
    BEQ LC7A2                   ; C799
    LSR SndPeriod+1             ; C79B
    ROR SndPeriod               ; C79D
    INX                         ; C79F
    BNE LC797                   ; C7A0
LC7A2:
    LDX SndCurChannel           ; C7A2
    LDA SndPeriod               ; C7A5
    STA SndNotePeriodLo,X       ; C7A7
    LDA SndPeriod+1             ; C7AA
    STA SndNotePeriodHi,X       ; C7AC
    CPX #$02                    ; C7AF
    BEQ LC7CE                   ; C7B1
    LDA SndEchoMode,X           ; C7B3
    BMI LC7BB                   ; C7B6
    JSR RecordPeriodHistory     ; C7B8
LC7BB:
    LDA SndChanMode,X           ; C7BB
    AND #$10                    ; C7BE
    BEQ LC7CE                   ; C7C0
    LDA SndPitchEnvDelaySet,X   ; C7C2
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
    LDA SndChanMode,X           ; C7DF
    AND #$10                    ; C7E2
    BEQ LC7EE                   ; C7E4
    LDA SndPitchEnvDelay,X      ; C7E6
    CMP #$FF                    ; C7E9
    BNE LC7EE                   ; C7EB
    RTS                         ; C7ED
LC7EE:
    LDA SndPeriod+1             ; C7EE
    CMP SndPeriodHiLast,X       ; C7F0
    BNE LC807                   ; C7F3
    LDA SndChanFlags,X          ; C7F5
    AND #$81                    ; C7F8
    CMP #$81                    ; C7FA
    BEQ WritePeriodRegisters    ; C7FC
    LDA SndChanDuty,X           ; C7FE
    AND #$10                    ; C801
    BNE LC817                   ; C803
WritePeriodRegisters:
; entry inside WriteChannelPeriod that skips the change test: $9F (| $08) to SQ1_HI ($0755,X kept) and $9E to SQ1_LO
    LDA SndPeriod+1             ; C805
LC807:
    STA SndPeriodHiLast,X       ; C807
    ORA #$08                    ; C80A
    JSR GetChannelRegOffset     ; C80C
    BCS LC817                   ; C80F
    STA SQ1_HI,X                ; C811
    JSR ApuWriteDelay           ; C814
LC817:
    LDA SndPeriod               ; C817
    LDX SndCurChannel           ; C819
    CPX #$02                    ; C81C
    BCS LC823                   ; C81E
    STA SndPeriodLoLast,X       ; C820
LC823:
    JSR GetChannelRegOffset     ; C823
    BCS LC82E                   ; C826
    STA SQ1_LO,X                ; C828
    JSR ApuWriteDelay           ; C82B
LC82E:
    LDX SndCurChannel           ; C82E
    RTS                         ; C831
RecordPeriodHistory:
; stores the period $9E/$9F in the channel's 4-entry history ring, index + 1 mod 4
    STY SndPtr                  ; C832
    LDA SndPeriodHistIndex,X    ; C834
    CPX #$01                    ; C837
    BNE LC83D                   ; C839
    ORA #$04                    ; C83B
LC83D:
    TAY                         ; C83D
    LDA SndPeriod+1             ; C83E
    STA SndPeriodHistHi,Y       ; C840
    LDA SndPeriod               ; C843
    STA SndPeriodHistLo,Y       ; C845
    LDA SndEchoMode,X           ; C848
    AND #$40                    ; C84B
    BEQ LC86A                   ; C84D
    LDA SndEchoMode,X           ; C84F
    AND #$BF                    ; C852
    STA SndEchoMode,X           ; C854
    LDA #$03                    ; C857
    STA SndScratch              ; C859
LC85B:
    INY                         ; C85B
    LDA SndPeriod+1             ; C85C
    STA SndPeriodHistHi,Y       ; C85E
    LDA SndPeriod               ; C861
    STA SndPeriodHistLo,Y       ; C863
    DEC SndScratch              ; C866
    BNE LC85B                   ; C868
LC86A:
    LDY SndPtr                  ; C86A
    INC SndPeriodHistIndex,X    ; C86C
    LDA SndPeriodHistIndex,X    ; C86F
    AND #$03                    ; C872
    STA SndPeriodHistIndex,X    ; C874
    RTS                         ; C877
ApplyPeriodOffset:
; adds the channel's signed offset to the period $9E/$9F
    LDA SndPeriodOffset,X       ; C878
    STA SndPtr                  ; C87B
    BEQ LC890                   ; C87D
    BPL LC891                   ; C87F
    AND #$7F                    ; C881
    STA SndPtr                  ; C883
    LDA SndPeriod               ; C885
    CLC                         ; C887
    ADC SndPtr                  ; C888
    STA SndPeriod               ; C88A
    BCC LC890                   ; C88C
    INC SndPeriod+1             ; C88E
LC890:
    RTS                         ; C890
LC891:
    LDA SndPeriod               ; C891
    SEC                         ; C893
    SBC SndPtr                  ; C894
    STA SndPeriod               ; C896
    BCS LC89C                   ; C898
    DEC SndPeriod+1             ; C89A
LC89C:
    RTS                         ; C89C
LC89D:
    JSR SaveChannelStreamPos    ; C89D
    DEY                         ; C8A0
    JMP PlayDrumNote            ; C8A1
SetNoteLengthFromStream:
; low nibble of the stream byte times $070D,X -> note length $0701,X
    LDA (SndStreamPtr),Y        ; C8A4
    AND #$0F                    ; C8A6
SetNoteLength:
; note length $0701,X = A times the channel tempo $070D,X (entry after SetNoteLengthFromStream reads the nibble)
    STA SndPtr                  ; C8A8
    BEQ LC8B9                   ; C8AA
    LDA SndChanTempo,X          ; C8AC
LC8AF:
    CLC                         ; C8AF
    ADC SndChanTempo,X          ; C8B0
    DEC SndPtr                  ; C8B3
    BNE LC8AF                   ; C8B5
    BEQ LC8BC                   ; C8B7
LC8B9:
    LDA SndChanTempo,X          ; C8B9
LC8BC:
    STA SndNoteTimer,X          ; C8BC
    CPX #$02                    ; C8BF
    BCS LC8DE                   ; C8C1
    LDA SndChanMode,X           ; C8C3
    AND #$10                    ; C8C6
    BEQ LC8DE                   ; C8C8
    LDA SndPitchEnvDelaySet,X   ; C8CA
    STA SndPitchEnvDelay,X      ; C8CD
    INC SndPitchEnvDelay,X      ; C8D0
    LDA #$00                    ; C8D3
    STA SndPitchEnvStep,X       ; C8D5
    STA SndPitchEnvLoopCount,X  ; C8D8
    STA SndPitchEnvLoopStep,X   ; C8DB
LC8DE:
    CPX #$02                    ; C8DE
    BEQ LC8F4                   ; C8E0
    CPX #$03                    ; C8E2
    BEQ LC89D                   ; C8E4
    LDA SndReleaseFraction,X    ; C8E6
    JSR ScaleNoteLength         ; C8E9
    STA SndReleaseTime,X        ; C8EC
    LDA #$01                    ; C8EF
    STA SndFadeTimer,X          ; C8F1
LC8F4:
    RTS                         ; C8F4
ScaleNoteLength:
; note length * (A & $0F) / 16 into A
    AND #$0F                    ; C8F5
    STA SndPtr                  ; C8F7
    LDA #$00                    ; C8F9
    STA SndScratch              ; C8FB
    STA SndScratch+1            ; C8FD
LC8FF:
    DEC SndPtr                  ; C8FF
    BMI LC911                   ; C901
    CLC                         ; C903
    LDA SndNoteTimer,X          ; C904
    ADC SndScratch              ; C907
    STA SndScratch              ; C909
    BCC LC8FF                   ; C90B
    INC SndScratch+1            ; C90D
    BNE LC8FF                   ; C90F
LC911:
    ASL A                       ; C911
    ROL SndScratch+1            ; C912
    ASL A                       ; C914
    ROL SndScratch+1            ; C915
    ASL A                       ; C917
    ROL SndScratch+1            ; C918
    ASL A                       ; C91A
    ROL SndScratch+1            ; C91B
    LDA SndScratch+1            ; C91D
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
    LDA SndChanSound+4          ; C92C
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
    LDX SndCurChannel           ; C950
    LDA SndChanFlags,X          ; C953
    ORA #$40                    ; C956
    STA SndChanFlags,X          ; C958
    JMP SaveChannelStreamPos    ; C95B
LC95E:
    STA SndChanTempo,X          ; C95E
    INY                         ; C961
    LDA (SndStreamPtr),Y        ; C962
    CPX #$02                    ; C964
    BEQ LC9BD                   ; C966
    AND #$F0                    ; C968
    STA SndChanDuty,X           ; C96A
    LDA (SndStreamPtr),Y        ; C96D
    AND #$0F                    ; C96F
    STA SndNoteLevel,X          ; C971
    INY                         ; C974
    LDA (SndStreamPtr),Y        ; C975
    AND #$40                    ; C977
    BNE LC980                   ; C979
    LDA (SndStreamPtr),Y        ; C97B
    JMP LC98C                   ; C97D
LC980:
    LDA SndChanMode,X           ; C980
    ORA #$80                    ; C983
    STA SndChanMode,X           ; C985
    LDA (SndStreamPtr),Y        ; C988
    AND #$BF                    ; C98A
LC98C:
    STA SndVolEnvelope,X        ; C98C
    BPL LC995                   ; C98F
    LDA #$00                    ; C991
    BEQ LC998                   ; C993
LC995:
    LDA SndNoteLevel,X          ; C995
LC998:
    STA SndVolumeLimit,X        ; C998
    INY                         ; C99B
LC99C:
    LDA (SndStreamPtr),Y        ; C99C
    AND #$0F                    ; C99E
    STA SndReleaseFraction,X    ; C9A0
    LDA (SndStreamPtr),Y        ; C9A3
    LSR A                       ; C9A5
    LSR A                       ; C9A6
    LSR A                       ; C9A7
    LSR A                       ; C9A8
    STA SndFadeRate,X           ; C9A9
    LDA SndFadeRate,X           ; C9AC
    BNE LC9B6                   ; C9AF
    LDA #$01                    ; C9B1
    STA SndFadeRate,X           ; C9B3
LC9B6:
    STA SndFadeTimer,X          ; C9B6
    INY                         ; C9B9
    JMP ParseCommandsFormat0    ; C9BA
LC9BD:
    STA SndNoteLevel+2          ; C9BD
    INY                         ; C9C0
    JMP ParseCommandsFormat0    ; C9C1
LC9C4:
    STA SndPtr                  ; C9C4
    LDA SndChanMode,X           ; C9C6
    AND #$7F                    ; C9C9
    STA SndChanMode,X           ; C9CB
    LDA SndPtr                  ; C9CE
    CMP #$06                    ; C9D0
    BCS LC9DB                   ; C9D2
    STA SndOctave,X             ; C9D4
    INY                         ; C9D7
    JMP ParseCommandsFormat0    ; C9D8
LC9DB:
    AND #$0F                    ; C9DB
    SEC                         ; C9DD
    SBC #$06                    ; C9DE
    ASL A                       ; C9E0
    TAX                         ; C9E1
    LDA LC9F3,X                 ; C9E2
    STA SndPtr                  ; C9E5
    INX                         ; C9E7
    LDA LC9F3,X                 ; C9E8
    STA SndPtr+1                ; C9EB
    LDX SndCurChannel           ; C9ED
    JMP (SndPtr)                ; C9F0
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
    INY                         ; CA07
    LDA (SndStreamPtr),Y        ; CA08
    STA SndChanTempo,X          ; CA0A
    LDA SndChanMode,X           ; CA0D
    BPL LCA1A                   ; CA10
    LDA SndChanTempo,X          ; CA12
    AND #$0F                    ; CA15
    STA SndChanTempo,X          ; CA17
LCA1A:
    INY                         ; CA1A
    JMP ParseCommandsFormat0    ; CA1B
LCA1E:
    INY                         ; CA1E
    LDA (SndStreamPtr),Y        ; CA1F
    STA SndVolEnvelope,X        ; CA21
    LDA SndChanMode,X           ; CA24
    AND #$7F                    ; CA27
    STA SndChanMode,X           ; CA29
    INY                         ; CA2C
    JMP ParseCommandsFormat0    ; CA2D
LCA30:
    INY                         ; CA30
    JMP LC99C                   ; CA31
LCA34:
    INY                         ; CA34
    LDA (SndStreamPtr),Y        ; CA35
    BEQ LCA4E                   ; CA37
    AND #$0F                    ; CA39
    BEQ LCA5E                   ; CA3B
    LDA (SndStreamPtr),Y        ; CA3D
    STA SndAltDuty,X            ; CA3F
    LDA SndChanMode,X           ; CA42
    ORA #$20                    ; CA45
    STA SndChanMode,X           ; CA47
LCA4A:
    INY                         ; CA4A
    JMP ParseCommandsFormat0    ; CA4B
LCA4E:
    LDA SndChanMode,X           ; CA4E
    AND #$DF                    ; CA51
    STA SndChanMode,X           ; CA53
    LDA #$00                    ; CA56
    STA SndAltDuty,X            ; CA58
    JMP LCA4A                   ; CA5B
LCA5E:
    LDA (SndStreamPtr),Y        ; CA5E
    STA SndChanDuty,X           ; CA60
    JMP LCA4A                   ; CA63
LCA66:
    INY                         ; CA66
    LDA (SndStreamPtr),Y        ; CA67
    BMI LCA73                   ; CA69
    ASL A                       ; CA6B
LCA6C:
    STA SndTranspose,X          ; CA6C
    INY                         ; CA6F
    JMP ParseCommandsFormat0    ; CA70
LCA73:
    ASL A                       ; CA73
    ORA #$80                    ; CA74
    JMP LCA6C                   ; CA76
LCA79:
; data region $32CA79-$32CB14 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $C9DB
    INY                         ; CA79
    LDA (SndStreamPtr),Y        ; CA7A
    BEQ LCABD                   ; CA7C
    SEC                         ; CA7E
    SBC #$50                    ; CA7F
    STA SndPitchEnvelope,X      ; CA81
    LDA SndChanMode,X           ; CA84
    ORA #$10                    ; CA87
    STA SndChanMode,X           ; CA89
    INY                         ; CA8C
    LDA (SndStreamPtr),Y        ; CA8D
    AND #$F0                    ; CA8F
    LSR A                       ; CA91
    LSR A                       ; CA92
    LSR A                       ; CA93
    LSR A                       ; CA94
    CMP #$00                    ; CA95
    BEQ LCAAF                   ; CA97
    STA SndPtr                  ; CA99
    DEC SndPtr                  ; CA9B
    BEQ LCAAC                   ; CA9D
    LDA SndChanTempo,X          ; CA9F
    CLC                         ; CAA2
LCAA3:
    ADC SndChanTempo,X          ; CAA3
    DEC SndPtr                  ; CAA6
    BNE LCAA3                   ; CAA8
    BEQ LCAAF                   ; CAAA
LCAAC:
    LDA SndChanTempo,X          ; CAAC
LCAAF:
    STA SndPitchEnvDelaySet,X   ; CAAF
    LDA (SndStreamPtr),Y        ; CAB2
    AND #$0F                    ; CAB4
    STA SndPitchEnvScale,X      ; CAB6
    INY                         ; CAB9
    JMP ParseCommandsFormat0    ; CABA
LCABD:
    LDA SndChanMode,X           ; CABD
    AND #$EF                    ; CAC0
    STA SndChanMode,X           ; CAC2
    INY                         ; CAC5
    JMP ParseCommandsFormat0    ; CAC6
    INY                         ; CAC9
    LDA SndChanMode,X           ; CACA
    BPL LCAD7                   ; CACD
    LDA (SndStreamPtr),Y        ; CACF
    AND #$0F                    ; CAD1
    BEQ LCAF2                   ; CAD3
    BNE LCADB                   ; CAD5
LCAD7:
    LDA (SndStreamPtr),Y        ; CAD7
    BEQ LCAF2                   ; CAD9
LCADB:
    CMP #$04                    ; CADB
    BCC LCAE4                   ; CADD
    SEC                         ; CADF
    SBC #$03                    ; CAE0
    ORA #$10                    ; CAE2
LCAE4:
    ORA #$40                    ; CAE4
    STA SndEchoMode,X           ; CAE6
    LDA #$00                    ; CAE9
    STA SndPeriodHistIndex,X    ; CAEB
LCAEE:
    INY                         ; CAEE
    JMP ParseCommandsFormat0    ; CAEF
LCAF2:
    LDA #$80                    ; CAF2
    STA SndEchoMode,X           ; CAF4
    BNE LCAEE                   ; CAF7
    INY                         ; CAF9
    LDA (SndStreamPtr),Y        ; CAFA
    STA SndPeriodOffset,X       ; CAFC
    LDA SndChanFlags,X          ; CAFF
    INY                         ; CB02
    JMP ParseCommandsFormat0    ; CB03
    INY                         ; CB06
    LDA (SndStreamPtr),Y        ; CB07
    STA SndFrameDivider         ; CB09
    LDA #$00                    ; CB0C
    STA SndFrameDivCount        ; CB0E
    INY                         ; CB11
    JMP ParseCommandsFormat0    ; CB12
LCB15:
    LDA SndLoopStartLo,X        ; CB15
    STA SndStreamLo,X           ; CB18
    LDA SndLoopStartHi,X        ; CB1B
    STA SndStreamHi,X           ; CB1E
    JMP LCB57                   ; CB21
LCB24:
    INY                         ; CB24
    LDA (SndStreamPtr),Y        ; CB25
    CMP #$FF                    ; CB27
    BNE LCB4D                   ; CB29
    INY                         ; CB2B
    LDA (SndStreamPtr),Y        ; CB2C
    STA SndStreamLo,X           ; CB2E
    STA SndPtr                  ; CB31
    INY                         ; CB33
    LDA (SndStreamPtr),Y        ; CB34
    STA SndStreamHi,X           ; CB36
    STA SndStreamPtr+1          ; CB39
    LDA SndPtr                  ; CB3B
    STA SndStreamPtr            ; CB3D
    LDY #$00                    ; CB3F
LCB41:
    LDA SndChanFlags,X          ; CB41
    LSR A                       ; CB44
    BCS LCB4A                   ; CB45
    JMP ParseCommandsFormat0    ; CB47
LCB4A:
    JMP ParseCommandsFormat1    ; CB4A
LCB4D:
    INC SndLoopCount,X          ; CB4D
    CMP SndLoopCount,X          ; CB50
    BEQ LCB65                   ; CB53
    BCS LCB15                   ; CB55
LCB57:
    LDY #$00                    ; CB57
    LDA SndStreamLo,X           ; CB59
    STA SndStreamPtr            ; CB5C
    LDA SndStreamHi,X           ; CB5E
    STA SndStreamPtr+1          ; CB61
    BNE LCB41                   ; CB63
LCB65:
    LDA #$00                    ; CB65
    STA SndLoopCount,X          ; CB67
    LDA SndChanFlags,X          ; CB6A
    AND #$F7                    ; CB6D
    STA SndChanFlags,X          ; CB6F
    INY                         ; CB72
    TYA                         ; CB73
    CLC                         ; CB74
    ADC SndStreamPtr            ; CB75
    STA SndStreamPtr            ; CB77
    LDA #$00                    ; CB79
    TAY                         ; CB7B
    ADC SndStreamPtr+1          ; CB7C
    STA SndStreamPtr+1          ; CB7E
    LDA SndChanFlags,X          ; CB80
    LSR A                       ; CB83
    BCS LCB89                   ; CB84
    JMP ParseCommandsFormat0    ; CB86
LCB89:
    LDA SndChanFlags,X          ; CB89
    AND #$FB                    ; CB8C
    STA SndChanFlags,X          ; CB8E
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
    LDA (SndStreamPtr),Y        ; CBA9
    AND #$0F                    ; CBAB
    STA SndVolumeLimit,X        ; CBAD
    INY                         ; CBB0
    JMP ParseCommandsFormat0    ; CBB1
LCBB4:
    INY                         ; CBB4
    TYA                         ; CBB5
    CLC                         ; CBB6
    ADC SndStreamPtr            ; CBB7
    STA SndLoopStartLo,X        ; CBB9
    LDA #$00                    ; CBBC
    ADC SndStreamPtr+1          ; CBBE
    STA SndLoopStartHi,X        ; CBC0
    LDA SndChanFlags,X          ; CBC3
    ORA #$08                    ; CBC6
    STA SndChanFlags,X          ; CBC8
    JMP ReadChannelCommands     ; CBCB
LCBCE:
    INY                         ; CBCE
    LDA SndChanFlags,X          ; CBCF
    AND #$DF                    ; CBD2
    STA SndChanFlags,X          ; CBD4
    JMP ReadChannelCommands     ; CBD7
LCBDA:
    LDA SndChanFlags,X          ; CBDA
    AND #$20                    ; CBDD
    BEQ LCBE4                   ; CBDF
    JMP LCC02                   ; CBE1
LCBE4:
    JSR ReadChannelStreamPtr    ; CBE4
    INY                         ; CBE7
    TYA                         ; CBE8
    CLC                         ; CBE9
    ADC SndStreamPtr            ; CBEA
    STA SndReturnLo,X           ; CBEC
    LDA #$00                    ; CBEF
    TAY                         ; CBF1
    ADC SndStreamPtr+1          ; CBF2
    STA SndReturnHi,X           ; CBF4
    LDA SndChanFlags,X          ; CBF7
    ORA #$20                    ; CBFA
    STA SndChanFlags,X          ; CBFC
    JMP LCB57                   ; CBFF
LCC02:
    LDA SndReturnLo,X           ; CC02
    STA SndStreamPtr            ; CC05
    LDA SndReturnHi,X           ; CC07
    STA SndStreamPtr+1          ; CC0A
    LDA SndChanFlags,X          ; CC0C
    AND #$DF                    ; CC0F
    STA SndChanFlags,X          ; CC11
    LDY #$00                    ; CC14
    JMP ReadChannelCommands     ; CC16
LCC19:
    LDA SndChanSound,X          ; CC19
    STA SndScratch              ; CC1C
    LDA #$00                    ; CC1E
    STA SndChanSound,X          ; CC20
    TXA                         ; CC23
    ASL A                       ; CC24
    TAX                         ; CC25
    LDA LCDD5,X                 ; CC26
    STA SndPtr                  ; CC29
    INX                         ; CC2B
    LDA LCDD5,X                 ; CC2C
    STA SndPtr+1                ; CC2F
    LDX SndCurChannel           ; CC31
    JMP (SndPtr)                ; CC34
LCC37:
    LDA #$30                    ; CC37
    JSR GetChannelRegOffset     ; CC39
    BCS LCC44                   ; CC3C
    STA SQ1_VOL,X               ; CC3E
    JSR ApuWriteDelay           ; CC41
LCC44:
    LDX SndCurChannel           ; CC44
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
    LDX SndCurRegOffset         ; CC58
    LDA #$30                    ; CC5B
    STA SQ1_VOL,X               ; CC5D
    JSR ApuWriteDelay           ; CC60
    LDA #$7F                    ; CC63
    STA SQ1_SWEEP,X             ; CC65
    JSR ApuWriteDelay           ; CC68
    LDA SndChanFlags+4          ; CC6B
    AND #$F9                    ; CC6E
    STA SndChanFlags+4          ; CC70
    STX SndStoppedReg           ; CC73
    LDA SndChanSound,X          ; CC76
    BEQ LCC81                   ; CC79
    LDY SndCurRegOffset         ; CC7B
    JSR RestoreChannelVolume    ; CC7E
LCC81:
    LDX SndCurChannel           ; CC81
    RTS                         ; CC84
LCC85:
; data region $32CC85-$32CC85 (code): bank 196 $CC85: opcode byte of LDA #$30, the first instruction of the sound driver handler $CC85 (LDA #$30, STA $400C, JSR $CCAB, RTS: noise volume off; the rest is noted at $CC86); the handler is entry 3 (word at $CDDB) of the per-channel end-of-sound jump table $CDD5, read by LDA $CDD5,X at $CC26/$CC2C with X = channel * 2 and entered by JMP ($0094) at $CC34 when the sound on channel 3 (noise) ends; not reached in the recordings: its only flag in the recordings is the discarded read after the RTS at $CC84
    LDA #$30                    ; CC85
    STA NOISE_VOL               ; CC87
    JSR ApuWriteDelay           ; CC8A
    RTS                         ; CC8D
SaveChannelStreamPos:
; ($92)+Y+1 -> stream pointer $0725/$072B,X
    INY                         ; CC8E
    TYA                         ; CC8F
    CLC                         ; CC90
    ADC SndStreamPtr            ; CC91
    STA SndStreamLo,X           ; CC93
    LDA #$00                    ; CC96
    ADC SndStreamPtr+1          ; CC98
    STA SndStreamHi,X           ; CC9A
    RTS                         ; CC9D
ReadChannelStreamPtr:
; next two stream bytes -> stream pointer $0725/$072B,X
    INY                         ; CC9E
    LDA (SndStreamPtr),Y        ; CC9F
    STA SndStreamLo,X           ; CCA1
    INY                         ; CCA4
    LDA (SndStreamPtr),Y        ; CCA5
    STA SndStreamHi,X           ; CCA7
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
    LDA SndRequest              ; CCB9
    CMP #$FF                    ; CCBC
    BEQ LCCCC                   ; CCBE
    CMP #$FE                    ; CCC0
    BEQ LCCD0                   ; CCC2
    JSR StartRequestedSound     ; CCC4
    LDA #$FF                    ; CCC7
    STA SndRequest              ; CCC9
LCCCC:
    JSR UpdateSoundChannels     ; CCCC
    RTS                         ; CCCF
LCCD0:
    LDA #$00                    ; CCD0
    STA SndChanSound            ; CCD2
    STA SndChanSound+1          ; CCD5
    STA SndChanSound+2          ; CCD8
    STA SndChanSound+3          ; CCDB
    STA SndChanSound+4          ; CCDE
    STA SndChanSound+5          ; CCE1
    JSR SilenceApu              ; CCE4
    JSR UpdateSoundChannels     ; CCE7
    LDA #$FF                    ; CCEA
    STA SndRequest              ; CCEC
    RTS                         ; CCEF
StartRequestedSound:
; StartSound with the table entry for request $07CD
    LDY SndRequest              ; CCF0
    LDA LD09C,Y                 ; CCF3
    JSR StartSound              ; CCF6
    RTS                         ; CCF9
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; no song of this game has such a note
; data region $32CCFA-$32CCFA (code): bank 196 $CCFA: opcode byte of STA $07CB, the first instruction of the sound driver routine $CCFA-$CD0B (STA $07CB, LDA #$3D, JSR $CD0C, LDA $07CB, JSR $C045, TAY, LDA #$07, RTS; the rest is noted at $CCFB), reached by JMP $CCFA at $C532 in the drum-note code (drum sound number below $37); not reached in the recordings: its only flag in the recordings is the discarded read after the RTS at $CCF9
    STA SndPeriodHistHi+2       ; CCFA
    LDA #$3D                    ; CCFD
    JSR SelectSoundStubY        ; CCFF
    LDA SndPeriodHistHi+2       ; CD02
    JSR StartSound              ; CD05
    TAY                         ; CD08
    LDA #$07                    ; CD09
    RTS                         ; CD0B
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
    LDA PowerSwitchState        ; CD22
    EOR VT_412C                 ; CD25
    AND #$80                    ; CD28
    BEQ LCD60                   ; CD2A
    LDA VT_412C                 ; CD2C
    AND #$80                    ; CD2F
    STA PowerSwitchState        ; CD31
    LDA PowerSwitchState        ; CD34
    AND #$80                    ; CD37
    BNE LCD5A                   ; CD39
    LDA PowerPressTime          ; CD3B
    CMP PowerShortPress         ; CD3E
    BCS LCD46                   ; CD41
    JMP ReturnToMenu            ; CD43
LCD46:
    LDA #$04                    ; CD46
    STA VT_411C                 ; CD48
    LDA #$00                    ; CD4B
    STA WarmBootSignature       ; CD4D
    STA WarmBootSignature+1     ; CD50
    STA WarmBootSignature+2     ; CD53
    STA WarmBootSignature+3     ; CD56
    RTS                         ; CD59
LCD5A:
    LDA #$00                    ; CD5A
    STA PowerPressTime          ; CD5C
    RTS                         ; CD5F
LCD60:
    LDA PowerSwitchState        ; CD60
    BEQ LCD6F                   ; CD63
    LDA PowerPressTime          ; CD65
    CMP #$FF                    ; CD68
    BEQ LCD6F                   ; CD6A
    INC PowerPressTime          ; CD6C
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
    STA IdleTimer               ; CD7D
    STA IdleTimer+1             ; CD80
    RTS                         ; CD83
LCD84:
    LDA IdleTimer               ; CD84
    CLC                         ; CD87
    ADC #$01                    ; CD88
    STA IdleTimer               ; CD8A
    LDA IdleTimer+1             ; CD8D
    ADC #$00                    ; CD90
    STA IdleTimer+1             ; CD92
    LDA IdleTimer+1             ; CD95
    CMP IdleLimit+1             ; CD98
    BCC LCDBA                   ; CD9B
    BNE LCDA7                   ; CD9D
    LDA IdleTimer               ; CD9F
    CMP IdleLimit               ; CDA2
    BCC LCDBA                   ; CDA5
LCDA7:
    LDA #$04                    ; CDA7
    STA VT_411C                 ; CDA9
    LDA #$00                    ; CDAC
    STA WarmBootSignature       ; CDAE
    STA WarmBootSignature+1     ; CDB1
    STA WarmBootSignature+2     ; CDB4
    STA WarmBootSignature+3     ; CDB7
LCDBA:
    RTS                         ; CDBA
LCDBB:
; data region $32CDBB-$32CDBB (table): bank 196 $CDBB: entry 0 (sound $01, for noise-channel note 0) of the 12-byte drum sound table $CDBB-$CDC6, read by LDA $CDBB,X at $C528 in the drum-note code with X = the high nibble of the note byte (four LSR before it; nibbles $0F and $0C return before the read); entries 1-$B are noted at $CDBC; the drum-note code did not run in the recordings: its only flag in the recordings is the discarded read after the RTS at $CDBA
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
; data region $32D07F-$32D09B (sound): sound headers and stream data at $D07F read by the driver (StartSound $C045, pointer table $D0CC) for sound $01 $02 $03 $04 $05 (drum sound, played by the noise channel through the drum table; no request leads to it): traced by starting each sound of the pointer table in the 6502 of tools/musiclist.py (up to 4000 frames)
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
; data region $32D1A7-$32D1A7 (unused): $FD byte after the closing $FE $FF $D134 jump of a song stream: the driver jumps before reaching it (the same $FD follows the streams ending at $D231 and $D2A3)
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
; data region $32D233-$32D233 (unused): $FD byte after the closing $FE $FF $D1A8 jump of a song stream: the driver jumps before reaching it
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
; data region $32D2A5-$32D2A5 (unused): $FD byte after the closing $FE $FF $D234 jump of a song stream: the driver jumps before reaching it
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
    STA MapSpeedY               ; D3C5
    LDA #$00                    ; D3C7
    STA MapSpeedX               ; D3C9
    LDA #$80                    ; D3CB
    STA MapScrollRequest        ; D3CD
    LDA PadHeld                 ; D3CF
    AND #$01                    ; D3D1
    BEQ LD3D9                   ; D3D3
    LDA #$02                    ; D3D5
    STA MapSpeedX               ; D3D7
LD3D9:
    LDA PadHeld                 ; D3D9
    AND #$02                    ; D3DB
    BEQ LD3E3                   ; D3DD
    LDA #$FE                    ; D3DF
    STA MapSpeedX               ; D3E1
LD3E3:
    LDA PadHeld                 ; D3E3
    AND #$04                    ; D3E5
    BEQ LD3ED                   ; D3E7
    LDA #$02                    ; D3E9
    STA MapSpeedY               ; D3EB
LD3ED:
    LDA PadHeld                 ; D3ED
    AND #$08                    ; D3EF
    BEQ LD3F7                   ; D3F1
    LDA #$FE                    ; D3F3
    STA MapSpeedY               ; D3F5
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
; data region $32D415-$32D418 (unused): entries 5 and 6 (StateMajor5, StateMajor6) of the state jump table read by RunStateMachine with StateMajor >> 4: StateMajor is only ever set to $10, $20 and $40-$47 (or cleared by ProMain)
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
    STA SndRequest              ; D431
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
; data region $32D447-$32D447 (unused): a lone RTS after StateMajor3's RTS ($D446): no branch, call or word reaches $D447
    .byte $60
StateMajor4:
    LDY PlayModeIndex           ; D448
    LDA LD461,Y                 ; D44B
    STA AddrA000Bank            ; D44E
    JSR MapRomA000              ; D450
    LDA PlayModeIndex           ; D453
    AND #$0F                    ; D456
    JSR JumpTableA              ; D458
    .addr B195_ABBE             ; D45B
; data region $32D45D-$32D460 (unused): entries 1 and 2 of StateMajor4's jump table at $D45B, indexed by PlayModeIndex AND #$0F: PlayModeIndex ($0500) is only ever cleared (by ProMain), so only entry 0 is used
    .addr B195_ABBE             ; D45D
    .addr B195_ABBE             ; D45F
LD461:
    .byte $0A
; data region $32D462-$32D463 (unused): entries 1 and 2 of the 3-byte bank table $D461 read by StateMajor4 (LDA $D461,Y with Y = PlayModeIndex, always 0)
    .byte $0A,$0A
StateMajor5:
    RTS                         ; D464
StateMajor6:
    RTS                         ; D465
LoadStage:
    LDA #$00                    ; D466
    STA MapScrollRequest        ; D468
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
    LDA StageNumber             ; D488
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
    STA StageLayout             ; D4A6
    INY                         ; D4A8
    LDA ($04),Y                 ; D4A9
    STA StageGfxBits            ; D4AB
    INY                         ; D4AD
    LDA ($04),Y                 ; D4AE
    STA StageRecordByte2        ; D4B0
    INY                         ; D4B2
    LDA ($04),Y                 ; D4B3
    STA StageRecordByte3        ; D4B5
    INY                         ; D4B7
    LDA ($04),Y                 ; D4B8
    STA StageChrBank0           ; D4BA
    INY                         ; D4BC
    LDA ($04),Y                 ; D4BD
    STA StageChrBank1           ; D4BF
    INY                         ; D4C1
    LDA ($04),Y                 ; D4C2
    STA StageChrHiBits          ; D4C4
    INY                         ; D4C6
    LDA ($04),Y                 ; D4C7
    STA StageRecordByte7        ; D4C9
    INY                         ; D4CB
    LDA ($04),Y                 ; D4CC
    STA StageFirstScreen        ; D4CE
    INY                         ; D4D0
    LDA ($04),Y                 ; D4D1
    STA StageFirstScreen+1      ; D4D3
    INY                         ; D4D5
    LDA ($04),Y                 ; D4D6
    STA StagePalettePtr         ; D4D8
    INY                         ; D4DA
    LDA ($04),Y                 ; D4DB
    STA StagePalettePtr+1       ; D4DD
    LDA Reg2010_Shadow          ; D4DF
    AND #$6D                    ; D4E1
    ORA #$04                    ; D4E3
    ORA StageGfxBits            ; D4E5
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
    ADC StageChrBank0           ; D4F9
    STA StageChrBank0           ; D4FB
    LDA LaunchChrBase           ; D4FD
    CLC                         ; D4FF
    ADC #$00                    ; D500
    ASL A                       ; D502
    CLC                         ; D503
    ADC StageChrBank1           ; D504
    STA StageChrBank1           ; D506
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
    ADC StageChrBank0           ; D518
    STA StageChrBank0           ; D51A
    LDA LaunchChrBase           ; D51C
    CLC                         ; D51E
    ADC #$00                    ; D51F
    ASL A                       ; D521
    ASL A                       ; D522
    ASL A                       ; D523
    ASL A                       ; D524
    CLC                         ; D525
    ADC StageChrBank1           ; D526
    STA StageChrBank1           ; D528
LD52A:
    LDA StageChrBank0           ; D52A
    STA ChrBank0000             ; D52C
    LDA StageChrBank1           ; D52E
    STA ChrBank0800             ; D530
    JSR WriteChrBanks           ; D532
    LDA Reg2018_Shadow          ; D535
    AND #$F7                    ; D537
    ORA StageChrHiBits          ; D539
    STA Reg2018_Shadow          ; D53B
    STA VT_CHR_VA18             ; D53D
    JSR DrawStageNametables     ; D540
    LDA StagePalettePtr         ; D543
    STA $04                     ; D545
    LDA StagePalettePtr+1       ; D547
    STA $05                     ; D549
    LDY #$00                    ; D54B
    LDX #$00                    ; D54D
LD54F:
    LDA ($04),Y                 ; D54F
    STA PaletteBuffer,X         ; D551
    INY                         ; D554
    LDA ($04),Y                 ; D555
    STA PaletteBytes+128,X      ; D557
    INY                         ; D55A
    INX                         ; D55B
    CPX #$10                    ; D55C
    BNE LD54F                   ; D55E
    LDX #$00                    ; D560
LD562:
    LDA ($04),Y                 ; D562
    STA PaletteBytes+32,X       ; D564
    INY                         ; D567
    LDA ($04),Y                 ; D568
    STA PaletteBytes+160,X      ; D56A
    INY                         ; D56D
    INX                         ; D56E
    CPX #$10                    ; D56F
    BNE LD562                   ; D571
    LDX #$00                    ; D573
LD575:
    LDA ($04),Y                 ; D575
    STA PaletteBytes+64,X       ; D577
    INY                         ; D57A
    LDA ($04),Y                 ; D57B
    STA PaletteBytes+192,X      ; D57D
    INY                         ; D580
    INX                         ; D581
    CPX #$10                    ; D582
    BNE LD575                   ; D584
    LDX #$00                    ; D586
LD588:
    LDA ($04),Y                 ; D588
    STA PaletteBytes+96,X       ; D58A
    INY                         ; D58D
    LDA ($04),Y                 ; D58E
    STA PaletteBytes+224,X      ; D590
    INY                         ; D593
    INX                         ; D594
    CPX #$10                    ; D595
    BNE LD588                   ; D597
    LDA PaletteBuffer           ; D599
    STA PaletteBytes+8          ; D59C
    STA PaletteBytes+16         ; D59F
    STA PaletteBytes+24         ; D5A2
    LDA StageStartNametable     ; D5A5
    AND #$03                    ; D5A7
    STA $0F                     ; D5A9
    LDA PPUCTRL_Shadow          ; D5AB
    AND #$FC                    ; D5AD
    ORA $0F                     ; D5AF
    STA PPUCTRL_Shadow          ; D5B1
    LDA StageStartScrollY       ; D5B3
    AND #$0F                    ; D5B5
    ASL A                       ; D5B7
    ASL A                       ; D5B8
    ASL A                       ; D5B9
    ASL A                       ; D5BA
    STA ScrollY                 ; D5BB
    LDA StageStartScrollX       ; D5BD
    AND #$0F                    ; D5BF
    ASL A                       ; D5C1
    ASL A                       ; D5C2
    ASL A                       ; D5C3
    ASL A                       ; D5C4
    STA ScrollX                 ; D5C5
    LDA StageStartScrollY       ; D5C7
    AND #$10                    ; D5C9
    LSR A                       ; D5CB
    LSR A                       ; D5CC
    LSR A                       ; D5CD
    STA $0F                     ; D5CE
    LDA StageStartScrollX       ; D5D0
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
    LDA StageLayout             ; D609
    AND #$03                    ; D60B
    JSR JumpTableA              ; D60D
; data region $32D610-$32D611 (unused): entry 0 of DrawStageNametables' jump table (StageLayout AND #$03): StageLayout comes from byte 0 of the stage record, and the only stage (StageNumber is only ever set to 0, at $AC0C) has $01 at $D337, so only entry 1 is used
    .word DrawNametablesLayout0 ; D610
    .word DrawNametablesLayout1 ; D612
; data region $32D614-$32D617 (unused): entries 2 and 3 of DrawStageNametables' jump table (StageLayout is always $01, see $D610)
    .word DrawNametablesLayout2 ; D614
    .word DrawNametablesLayout3 ; D616
DrawNametablesLayout0:
    LDA #$00                    ; D618
    STA ScreenOffset            ; D61A
    LDA #$00                    ; D61C
    STA $00                     ; D61E
    LDA #$20                    ; D620
    STA $01                     ; D622
    JSR DrawNametable           ; D624
    RTS                         ; D627
DrawNametablesLayout1:
    LDA #$00                    ; D628
    STA ScreenOffset            ; D62A
    LDA #$00                    ; D62C
    STA $00                     ; D62E
    LDA #$20                    ; D630
    STA $01                     ; D632
    JSR DrawNametable           ; D634
    LDA #$01                    ; D637
    STA ScreenOffset            ; D639
    LDA #$00                    ; D63B
    STA $00                     ; D63D
    LDA #$2C                    ; D63F
    STA $01                     ; D641
    JSR DrawNametable           ; D643
    RTS                         ; D646
DrawNametablesLayout2:
    LDA #$00                    ; D647
    STA ScreenOffset            ; D649
    LDA #$00                    ; D64B
    STA $00                     ; D64D
    LDA #$20                    ; D64F
    STA $01                     ; D651
    JSR DrawNametable           ; D653
    LDA #$01                    ; D656
    STA ScreenOffset            ; D658
    LDA #$00                    ; D65A
    STA $00                     ; D65C
    LDA #$2C                    ; D65E
    STA $01                     ; D660
    JSR DrawNametable           ; D662
    RTS                         ; D665
DrawNametablesLayout3:
    LDA #$00                    ; D666
    STA ScreenOffset            ; D668
    LDA #$00                    ; D66A
    STA $00                     ; D66C
    LDA #$20                    ; D66E
    STA $01                     ; D670
    JSR DrawNametable           ; D672
    RTS                         ; D675
DrawNametable:
    LDA StageFirstScreen        ; D676
    CLC                         ; D678
    ADC ScreenOffset            ; D679
    STA $06                     ; D67B
    LDA StageFirstScreen+1      ; D67D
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
    LDA StageFirstScreen        ; D6A5
    CLC                         ; D6A7
    ADC ScreenOffset            ; D6A8
    AND #$07                    ; D6AA
    STA $07                     ; D6AC
    LDA StageFirstScreen+1      ; D6AE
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
    STA AttrTableCopy,X         ; D71F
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
    ADC StageFirstScreen        ; D73A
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
    ADC StageFirstScreen        ; D753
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
    ADC StageFirstScreen        ; D7CD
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
    STA ScreenOffset            ; D7E1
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
    ADC ScreenOffset            ; D815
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
    ADC StageFirstScreen        ; D82C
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
    ADC ScreenOffset            ; D843
    AND #$40                    ; D845
    LSR A                       ; D847
    LSR A                       ; D848
    LSR A                       ; D849
    LSR A                       ; D84A
    LSR A                       ; D84B
    STA $0F                     ; D84C
    LDA $04                     ; D84E
    CLC                         ; D850
    ADC ScreenOffset            ; D851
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
    ADC ScreenOffset            ; D8A3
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
    ADC ScreenOffset            ; D8D0
    AND #$40                    ; D8D2
    LSR A                       ; D8D4
    LSR A                       ; D8D5
    LSR A                       ; D8D6
    LSR A                       ; D8D7
    LSR A                       ; D8D8
    STA $0E                     ; D8D9
    LDA $02                     ; D8DB
    CLC                         ; D8DD
    ADC ScreenOffset            ; D8DE
    AND #$02                    ; D8E0
    LSR A                       ; D8E2
    CLC                         ; D8E3
    ADC $0E                     ; D8E4
    ASL A                       ; D8E6
    ASL A                       ; D8E7
    CLC                         ; D8E8
    ADC $0F                     ; D8E9
    TAY                         ; D8EB
    LDA AttrTableCopy,X         ; D8EC
    AND LD962,Y                 ; D8EF
    ORA LD952,Y                 ; D8F2
    STA AttrTableCopy,X         ; D8F5
    LDA AttrTableCopy,X         ; D8F8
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
    LDA ObjHitBottom,X          ; D979
    CLC                         ; D97C
    ADC ObjHitTop,X             ; D97D
    LSR A                       ; D980
    STA $0E                     ; D981
    LDA ObjYLo,X                ; D983
    SEC                         ; D986
    SBC ObjHitTop,X             ; D987
    STA HitCenterY              ; D98A
    LDA ObjYHi,X                ; D98C
    SBC #$00                    ; D98F
    STA HitCenterY+1            ; D991
    LDA HitCenterY              ; D993
    CLC                         ; D995
    ADC $0E                     ; D996
    STA HitCenterY              ; D998
    LDA HitCenterY+1            ; D99A
    ADC #$00                    ; D99C
    STA HitCenterY+1            ; D99E
    RTS                         ; D9A0
HitCenterXOfX:
; evidence: X half of HitCenterOfX
    LDA ObjHitRight,X           ; D9A1
    CLC                         ; D9A4
    ADC ObjHitLeft,X            ; D9A5
    LSR A                       ; D9A8
    STA HitHalfWidth            ; D9A9
    LDA ObjXLo,X                ; D9AB
    SEC                         ; D9AE
    SBC ObjHitLeft,X            ; D9AF
    STA HitCenterX              ; D9B2
    LDA ObjXHi,X                ; D9B4
    SBC #$00                    ; D9B7
    STA HitCenterX+1            ; D9B9
    LDA HitCenterX              ; D9BB
    CLC                         ; D9BD
    ADC HitHalfWidth            ; D9BE
    STA HitCenterX              ; D9C0
    LDA HitCenterX+1            ; D9C2
    ADC #$00                    ; D9C4
    STA HitCenterX+1            ; D9C6
    RTS                         ; D9C8
HitCenterOfY:
; evidence: same as HitCenterOfX for object Y
    JSR HitCenterYOfY           ; D9C9
    JSR HitCenterXOfY           ; D9CC
    RTS                         ; D9CF
HitCenterYOfY:
; evidence: Y half of HitCenterOfY
    LDA ObjHitBottom,Y          ; D9D0
    CLC                         ; D9D3
    ADC ObjHitTop,Y             ; D9D4
    LSR A                       ; D9D7
    STA $00                     ; D9D8
    LDA ObjYLo,Y                ; D9DA
    SEC                         ; D9DD
    SBC ObjHitTop,Y             ; D9DE
    STA $06                     ; D9E1
    LDA ObjYHi,Y                ; D9E3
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
    LDA ObjHitRight,Y           ; D9F8
    CLC                         ; D9FB
    ADC ObjHitLeft,Y            ; D9FC
    LSR A                       ; D9FF
    STA $04                     ; DA00
    LDA ObjXLo,Y                ; DA02
    SEC                         ; DA05
    SBC ObjHitLeft,Y            ; DA06
    STA $02                     ; DA09
    LDA ObjXHi,Y                ; DA0B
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
    LDA HitHalfWidth            ; DA27
    CLC                         ; DA29
    ADC $04                     ; DA2A
    STA $04                     ; DA2C
    LDA HitCenterY              ; DA2E
    SEC                         ; DA30
    SBC $06                     ; DA31
    STA $06                     ; DA33
    LDA HitCenterY+1            ; DA35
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
    LDA HitCenterX              ; DA4E
    SEC                         ; DA50
    SBC $02                     ; DA51
    STA $02                     ; DA53
    LDA HitCenterX+1            ; DA55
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
    STA ObjHitBy,Y              ; DA86
    TYA                         ; DA89
    ORA #$40                    ; DA8A
    STA ObjHitBy,X              ; DA8C
    LDA ObjHealth,X             ; DA8F
    CMP #$FF                    ; DA92
    BEQ LDAA1                   ; DA94
    SEC                         ; DA96
    SBC ObjDamage,Y             ; DA97
    BCS LDA9E                   ; DA9A
    LDA #$00                    ; DA9C
LDA9E:
    STA ObjHealth,X             ; DA9E
LDAA1:
    LDA ObjHealth,Y             ; DAA1
    CMP #$FF                    ; DAA4
    BEQ LDAB3                   ; DAA6
    SEC                         ; DAA8
    SBC ObjDamage,X             ; DAA9
    BCS LDAB0                   ; DAAC
    LDA #$00                    ; DAAE
LDAB0:
    STA ObjHealth,Y             ; DAB0
LDAB3:
    RTS                         ; DAB3
    LDX #$00                    ; DAB4
LDAB6:
    LDA ObjHitClass,X           ; DAB6
    AND #$0F                    ; DAB9
    BEQ LDAE0                   ; DABB
    JSR HitCenterOfX            ; DABD
    LDY #$1A                    ; DAC0
LDAC2:
    TYA                         ; DAC2
    EOR FrameCounter            ; DAC3
    AND #$01                    ; DAC5
    BNE LDADB                   ; DAC7
    LDA ObjHitClass,Y           ; DAC9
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
    LDA ObjHitClass,X           ; DAE8
    AND #$0F                    ; DAEB
    BEQ LDB12                   ; DAED
    JSR HitCenterOfX            ; DAEF
    LDY #$01                    ; DAF2
LDAF4:
    TYA                         ; DAF4
    EOR FrameCounter            ; DAF5
    AND #$01                    ; DAF7
    BNE LDB0D                   ; DAF9
    LDA ObjHitClass,Y           ; DAFB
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
    LDA ObjHitClass,X           ; DB1A
    AND #$0F                    ; DB1D
    BEQ LDB44                   ; DB1F
    JSR HitCenterOfX            ; DB21
    LDY #$14                    ; DB24
LDB26:
    TYA                         ; DB26
    EOR FrameCounter            ; DB27
    AND #$01                    ; DB29
    BNE LDB3F                   ; DB2B
    LDA ObjHitClass,Y           ; DB2D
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
    LDA ObjHitClass,X           ; DB4C
    AND #$0F                    ; DB4F
    BEQ LDB76                   ; DB51
    JSR HitCenterOfX            ; DB53
    LDY #$18                    ; DB56
LDB58:
    TYA                         ; DB58
    EOR FrameCounter            ; DB59
    AND #$01                    ; DB5B
    BNE LDB71                   ; DB5D
    LDA ObjHitClass,Y           ; DB5F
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
    LDA ObjHitClass,X           ; DB7E
    AND #$0F                    ; DB81
    BEQ LDBA8                   ; DB83
    JSR HitCenterOfX            ; DB85
    LDY #$14                    ; DB88
LDB8A:
    TYA                         ; DB8A
    EOR FrameCounter            ; DB8B
    AND #$01                    ; DB8D
    BNE LDBA3                   ; DB8F
    LDA ObjHitClass,Y           ; DB91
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
; data region $32DBAE-$32DBEA (unused): routine at $DBAE that nothing calls: hit checks of slot 0 against slots 27-29 (TestHitOverlap $DA20, recording pairs in $0F44), like the live CheckHitsSlot0vs1to19; decodes cleanly to RTS; no JSR/JMP operand, word or immediate pair for it in banks 195-197
    .byte $A2,$00,$BD,$66,$0B,$29,$0F,$F0,$2E,$A9,$FF,$9D,$44,$0F,$20,$72
    .byte $D9,$A0,$1B,$B9,$66,$0B,$29,$0F,$F0,$18,$A9,$FF,$99,$44,$0F,$20
    .byte $C9,$D9,$20,$20,$DA,$90,$0B,$20,$83,$DA,$98,$9D,$44,$0F,$8A,$99
    .byte $44,$0F,$C8,$C0,$1E,$D0,$DC,$E8,$E0,$01,$D0,$C6,$60
ClearHitFlags:
; evidence: clears bit 6 (hit) of $0B84 for all 30 slots; RecordHit sets it
    LDX #$00                    ; DBEB
LDBED:
    LDA ObjHitBy,X              ; DBED
    AND #$40                    ; DBF0
    BEQ LDBFC                   ; DBF2
    LDA ObjHitBy,X              ; DBF4
    AND #$BF                    ; DBF7
    STA ObjHitBy,X              ; DBF9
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
