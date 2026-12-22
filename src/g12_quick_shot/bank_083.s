; Quick Shot -- bank $083, file $106000-$107FFF, CPU $8000-$9FFF
; code 3403 bytes, CPU data 1110, graphics 0, untouched 5124
.segment "BANK_083"

; data region $106000-$106000 (unused): bank 083 $8000: bank number byte $06, the value stored in Addr8000Bank to map this sound bank (LDA #$06 / STA Addr8000Bank at $F9FA); nothing reads the byte itself
    .byte $06
StopAllChannels:
; clears the sound number of the six channels ($0C59-$0C5E) and $0CBC, then falls into SilenceApu
    LDA #$00                    ; 8001
    STX SndPtr                  ; 8003
    TAX                         ; 8005
B083_8006:
    STA SndChanSound,X          ; 8006
    INX                         ; 8009
    CPX #$06                    ; 800A
    BCC B083_8006               ; 800C
    STA SndFrameDivider         ; 800E
    LDX SndPtr                  ; 8011
SilenceApu:
; $4015 = $0B then $0F, triangle linear 0, square 1/2 and noise volume $30, both sweeps $7F
    LDA #$0B                    ; 8013
    STA SND_CHN                 ; 8015
    LDA #$00                    ; 8018
    STA TRI_LINEAR              ; 801A
    LDA #$0F                    ; 801D
    STA SND_CHN                 ; 801F
    LDA #$30                    ; 8022
    STA SQ1_VOL                 ; 8024
    JSR DelayAfterApuWrite      ; 8027
    STA SQ2_VOL                 ; 802A
    JSR DelayAfterApuWrite      ; 802D
    STA NOISE_VOL               ; 8030
    JSR DelayAfterApuWrite      ; 8033
    LDA #$7F                    ; 8036
    JSR DelayAfterApuWrite      ; 8038
    STA SQ1_SWEEP               ; 803B
    JSR DelayAfterApuWrite      ; 803E
    STA SQ2_SWEEP               ; 8041
    RTS                         ; 8044
StartSound:
; A = sound number ($0CB0); numbers $28 and up stop all channels first; header from the table at $90CC sets each listed channel's data pointer $0C77/$0C7D if its priority allows
    STA SndCurSound             ; 8045
    CMP #$37                    ; 8048
    BCC B083_804F               ; 804A
    JMP PlayDmcSample           ; 804C
B083_804F:
    CMP #$28                    ; 804F
    BCC B083_8056               ; 8051
    JSR StopAllChannels         ; 8053
B083_8056:
    JMP StartSoundTracks        ; 8056
StartSoundTracks:
; sound driver: the sound's track list from a pointer table; each track whose sound outranks the channel's current one gets the channel's data pointer and a reset state
    STX SndScratch              ; 8059
    STY SndScratch+1            ; 805B
    LDA SndCurSound             ; 805D
    ASL A                       ; 8060
    TAY                         ; 8061
    LDA B083_90CC,Y             ; 8062
    STA SndHeaderPtr            ; 8065
    INY                         ; 8067
    LDA B083_90CC,Y             ; 8068
    STA SndHeaderPtr+1          ; 806B
    LDY #$00                    ; 806D
    LDA (SndHeaderPtr),Y        ; 806F
    STA SndTrackCount           ; 8071
B083_8073:
    INY                         ; 8073
    LDA (SndHeaderPtr),Y        ; 8074
    TAX                         ; 8076
    LDA SndCurSound             ; 8077
    CMP SndChanSound,X          ; 807A
    BCS B083_8084               ; 807D
    INY                         ; 807F
    INY                         ; 8080
    JMP B083_80EA               ; 8081
B083_8084:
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
    BEQ B083_80CE               ; 80A0
    LDA #$F8                    ; 80A2
    STA SndPeriodHiLast,X       ; 80A4
    CPX #$05                    ; 80A7
    BEQ B083_80CE               ; 80A9
    LDA #$00                    ; 80AB
    STA SndChanMode,X           ; 80AD
    STA SndVolumeLimit,X        ; 80B0
    STA SndPeriodOffset,X       ; 80B3
    CPX #$04                    ; 80B6
    BEQ B083_80CE               ; 80B8
    STA SndTranspose,X          ; 80BA
    CPX #$02                    ; 80BD
    BEQ B083_80CE               ; 80BF
    STA SndAltDuty,X            ; 80C1
    LDA #$01                    ; 80C4
    STA SndPitchEnvDelay,X      ; 80C6
    LDA #$80                    ; 80C9
    STA SndEchoMode,X           ; 80CB
B083_80CE:
    STY SndPtr                  ; 80CE
    LDY #$00                    ; 80D0
    LDA (SndTrackPtr),Y         ; 80D2
    INY                         ; 80D4
    CMP #$10                    ; 80D5
    BCC B083_80DE               ; 80D7
    CPX #$04                    ; 80D9
    BEQ B083_80DE               ; 80DB
    DEY                         ; 80DD
B083_80DE:
    TYA                         ; 80DE
    STA SndChanFlags,X          ; 80DF
    LDY SndPtr                  ; 80E2
    LDA SndCurSound             ; 80E4
    STA SndChanSound,X          ; 80E7
B083_80EA:
    DEC SndTrackCount           ; 80EA
    BMI B083_80F1               ; 80EC
    JMP B083_8073               ; 80EE
B083_80F1:
    LDX SndScratch              ; 80F1
    LDY SndScratch+1            ; 80F3
    RTS                         ; 80F5
; data region $1060F6-$10610C (unused): bank 083 $80F6-$810C: the start of the sound-driver routine ApplySoundMute, decoded by hand as code up to the RTS at $8111 (STA $0CAF / CMP #$00 / BEQ $8100 / JMP $8013 / LDA $0C5D / BNE $8111 / LDA $0C59 / BEQ $8111 / LDX #$00 / LDY opcode; the next line holds its last 5 bytes). Its only caller is JSR $80F6 at $8160 inside the uncalled driver entry $8142; the word $80F6 occurs only as that operand in banks 080-08F. The read flags on $80F6 and $810C are dummy reads (byte after the RTS at $80F5; wrong-page read of the taken BNE $820C at $81F0)
    .byte $8D,$AF,$0C,$C9,$00,$F0,$03,$4C,$13,$80,$AD,$5D,$0C,$D0,$0C,$AD
    .byte $59,$0C,$F0,$07,$A2,$00,$A0
; data region $10610D-$106111 (unused): code: the operand of LDY #0 at $810C, JSR $811C, RTS: the end of the driver routine $80F6 (ApplySoundMute in other games); its only caller is the JSR $80F6 at $8160 inside the uncalled driver entry $8142 (no JSR/JMP operand, word or immediate pair for $8142 in banks 080-08F; the word $80F6 occurs only as that operand)
    .byte $00,$20,$1C,$81,$60
B083_8112:
; data region $106112-$106141 (code): code that decoded code at $8C7E (bank 083) branches, falls or calls into; not decoded by disasm.py
    LDA #$30                    ; 8112
    STA SQ1_VOL,X               ; 8114
    JSR DelayAfterApuWrite      ; 8117
    BNE B083_812E               ; 811A
RewriteSquareRegisters:
; writes a square's volume (WriteChannelVolume) and period ($0CFB, $0CA7) again, or volume $30 if the channel is muted ($0C65 & $41 or $0CBB)
    LDA SndChanFlags,X          ; 811C
    AND #$41                    ; 811F
    ORA SndMuteFlag             ; 8121
    BNE B083_8112               ; 8124
    LDA SndChanVolume,X         ; 8126
    JSR WriteChannelVolume      ; 8129
    LDX #$00                    ; 812C
B083_812E:
    LDA SndPeriodLoLast,X       ; 812E
    STA SQ1_LO,Y                ; 8131
    JSR DelayAfterApuWrite      ; 8134
    LDA SndPeriodHiLast,X       ; 8137
    ORA #$08                    ; 813A
    STA SQ1_HI,Y                ; 813C
    JMP DelayAfterApuWrite      ; 813F
; data region $106142-$106162 (unused): code: driver entry $8142 (if $0CBC is not 0: count $0CC2 up to $0CBC and RTS until it wraps; JSR $80F6 when $0C52 differs from $0CBB), which falls into UpdateSoundChannels at $8163; nothing calls or jumps to $8142 (no JSR/JMP operand, word or immediate pair in banks 080-08F); the game calls $8163 directly
    .byte $AD,$BC,$0C,$F0,$11,$EE,$C2,$0C,$AD,$C2,$0C,$CD,$BC,$0C,$D0,$06
    .byte $A9,$00,$8D,$C2,$0C,$60,$AD,$52,$0C,$CD,$BB,$0C,$F0,$03,$20,$F6
    .byte $80
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for every channel whose sound number $0C59,X is not zero; Y = its APU register offset
    LDX #$00                    ; 8163
    LDY #$00                    ; 8165
B083_8167:
    STX SndCurChannel           ; 8167
    STY SndCurRegOffset         ; 816A
    LDA SndChanSound,X          ; 816D
    BEQ B083_8175               ; 8170
    JSR UpdateSoundChannel      ; 8172
B083_8175:
    INX                         ; 8175
    CPX #$06                    ; 8176
    BEQ B083_8181               ; 8178
    LDA B083_8DC7,X             ; 817A
    TAY                         ; 817D
    JMP B083_8167               ; 817E
B083_8181:
    RTS                         ; 8181
UpdateSoundChannel:
; counts down the note length $0C53,X; when it runs out reads the next commands from the channel pointer $0C77/$0C7D, else steps the envelope
    JSR SelectSoundStubY        ; 8182
    LDA SndMuteFlag             ; 8185
    BEQ B083_8191               ; 8188
    LDA SndChanSound,X          ; 818A
    CMP #$27                    ; 818D
    BNE B083_8181               ; 818F
B083_8191:
    DEC SndNoteTimer,X          ; 8191
    BNE B083_81A8               ; 8194
    LDY #$00                    ; 8196
    LDA SndStreamLo,X           ; 8198
    STA SndStreamPtr            ; 819B
    LDA SndStreamHi,X           ; 819D
    STA SndStreamPtr+1          ; 81A0
    LDA SndChanFlags,X          ; 81A2
    JMP ReadChannelCommands     ; 81A5
B083_81A8:
    CPX #$02                    ; 81A8
    BEQ B083_821D               ; 81AA
    BCS B083_8181               ; 81AC
    LDA SndChanFlags,X          ; 81AE
    AND #$41                    ; 81B1
    BNE B083_8181               ; 81B3
    LDA SndEchoMode,X           ; 81B5
    BMI B083_81DE               ; 81B8
    LDA SndChanTempo,X          ; 81BA
    STA SndPtr                  ; 81BD
    LDA SndEchoMode,X           ; 81BF
    AND #$10                    ; 81C2
    BEQ B083_81CB               ; 81C4
    LDA SndPtr                  ; 81C6
    ASL A                       ; 81C8
    STA SndPtr                  ; 81C9
B083_81CB:
    LDA SndNoteTimer,X          ; 81CB
B083_81CE:
    SEC                         ; 81CE
    SBC SndPtr                  ; 81CF
    BEQ B083_820D               ; 81D1
    BCS B083_81CE               ; 81D3
B083_81D5:
    LDA SndChanFlags,X          ; 81D5
    AND #$06                    ; 81D8
    CMP #$06                    ; 81DA
    BEQ B083_81ED               ; 81DC
B083_81DE:
    LDA SndChanMode,X           ; 81DE
    AND #$10                    ; 81E1
    BEQ B083_81ED               ; 81E3
    DEC SndPitchEnvDelay,X      ; 81E5
    BNE B083_81ED               ; 81E8
    INC SndPitchEnvDelay,X      ; 81EA
B083_81ED:
    DEC SndVolEnvDelay,X        ; 81ED
    BNE B083_820C               ; 81F0
    INC SndVolEnvDelay,X        ; 81F2
    JSR CheckNoteRelease        ; 81F5
    LDA SndChanFlags,X          ; 81F8
    AND #$06                    ; 81FB
    TAY                         ; 81FD
    LDA B083_8DCD,Y             ; 81FE
    STA SndPtr                  ; 8201
    INY                         ; 8203
    LDA B083_8DCD,Y             ; 8204
    STA SndPtr+1                ; 8207
    JMP (SndPtr)                ; 8209
B083_820C:
    RTS                         ; 820C
B083_820D:
    LDA SndNotePeriodLo,X       ; 820D
    STA SndPeriod               ; 8210
    LDA SndNotePeriodHi,X       ; 8212
    STA SndPeriod+1             ; 8215
    JSR StorePeriodHistory      ; 8217
    JMP B083_81D5               ; 821A
B083_821D:
    INC SndTriangleTick         ; 821D
    LDA SndTriangleTick         ; 8220
    AND #$40                    ; 8223
    BNE B083_8248               ; 8225
    LDA SndTriangleTick         ; 8227
    AND #$0F                    ; 822A
    BNE B083_8248               ; 822C
    LDA SndNoteLevel,X          ; 822E
    BEQ B083_8248               ; 8231
    CMP #$80                    ; 8233
    BCS B083_8248               ; 8235
    LDA SndTriLinear            ; 8237
    SEC                         ; 823A
    SBC #$40                    ; 823B
    BCC B083_8248               ; 823D
    STA SndTriLinear            ; 823F
; data region $106242-$106247 (code): code that decoded code at $823F (bank 083) branches, falls or calls into; not decoded by disasm.py
    STA TRI_LINEAR              ; 8242
    JSR DelayAfterApuWrite      ; 8245
B083_8248:
    RTS                         ; 8248
StepVolumeEnvelope:
; envelope $0CE9,X (table at $8E45), position $0CED,X: high nibble = duration $0CEB, low nibble - fade $0D11 = volume; $FB-$FF loop/end codes
    LDA SndVolEnvelope,X        ; 8249
    ASL A                       ; 824C
    TAY                         ; 824D
    LDA B083_8E45,Y             ; 824E
    STA SndPtr                  ; 8251
    INY                         ; 8253
    LDA B083_8E45,Y             ; 8254
    STA SndPtr+1                ; 8257
B083_8259:
    LDA SndVolEnvStep,X         ; 8259
    TAY                         ; 825C
    LDA (SndPtr),Y              ; 825D
    CMP #$FB                    ; 825F
    BCS B083_82BE               ; 8261
    CMP #$10                    ; 8263
    BCC B083_826E               ; 8265
    LSR A                       ; 8267
    LSR A                       ; 8268
    LSR A                       ; 8269
    LSR A                       ; 826A
    STA SndVolEnvDelay,X        ; 826B
B083_826E:
    INC SndVolEnvStep,X         ; 826E
    LDA (SndPtr),Y              ; 8271
    AND #$0F                    ; 8273
    BEQ SetChannelVolume        ; 8275
    SEC                         ; 8277
    SBC SndVolumeDrop,X         ; 8278
    BCC B083_8281               ; 827B
    BEQ B083_8281               ; 827D
    BNE SetChannelVolume        ; 827F
B083_8281:
    LDA #$01                    ; 8281
SetChannelVolume:
; A -> $0CAD,X, then WriteChannelVolume
    STA SndChanVolume,X         ; 8283
WriteChannelVolume:
; volume minus attenuation $0CBF,X (at least 1), OR duty $0CB9,X, to the channel's APU volume register
    ORA SndChanVolume,X         ; 8286
    BEQ B083_8293               ; 8289
    SEC                         ; 828B
    SBC SndVolumeLimit,X        ; 828C
    BCC B083_82B0               ; 828F
    BEQ B083_82B0               ; 8291
B083_8293:
    STA SndPtr                  ; 8293
    LDA SndChanMode,X           ; 8295
    AND #$20                    ; 8298
    BNE B083_82B4               ; 829A
    LDA SndPtr                  ; 829C
    ORA SndChanDuty,X           ; 829E
B083_82A1:
    JSR GetApuRegOffset         ; 82A1
    BCS B083_82AC               ; 82A4
    STA SQ1_VOL,X               ; 82A6
    JSR DelayAfterApuWrite      ; 82A9
B083_82AC:
    LDX SndCurChannel           ; 82AC
    RTS                         ; 82AF
B083_82B0:
    LDA #$01                    ; 82B0
    BNE B083_8293               ; 82B2
B083_82B4:
    LDA SndAltDuty,X            ; 82B4
    AND #$F0                    ; 82B7
    ORA SndPtr                  ; 82B9
    JMP B083_82A1               ; 82BB
B083_82BE:
    CMP #$FE                    ; 82BE
    BEQ B083_82D0               ; 82C0
    BCS B083_8343               ; 82C2
    INC SndVolEnvStep,X         ; 82C4
    LDA SndVolEnvStep,X         ; 82C7
    STA SndVolEnvLoopStep,X     ; 82CA
    JMP B083_8259               ; 82CD
B083_82D0:
    INY                         ; 82D0
    INC SndVolEnvLoopCount,X    ; 82D1
    LDA (SndPtr),Y              ; 82D4
    CMP SndVolEnvLoopCount,X    ; 82D6
    BNE B083_82EC               ; 82D9
    LDA #$00                    ; 82DB
    STA SndVolEnvLoopCount,X    ; 82DD
    STA SndVolEnvLoopStep,X     ; 82E0
    INC SndVolEnvStep,X         ; 82E3
    INC SndVolEnvStep,X         ; 82E6
    JMP B083_8259               ; 82E9
B083_82EC:
    LDA SndVolEnvLoopStep,X     ; 82EC
    STA SndVolEnvStep,X         ; 82EF
    JMP B083_8259               ; 82F2
B083_82F5:
; data region $1062F5-$106308 (code): sound driver code, reached from the jump tables at $8DCD, $8DD5, $8DE1, $89F3 or from decoded driver code by branches and calls
    DEC SndVolEnvStep,X         ; 82F5
    BMI B083_8343               ; 82F8
    DEC SndChanVolume,X         ; 82FA
    BMI B083_8305               ; 82FD
    LDA SndChanVolume,X         ; 82FF
    JMP SetChannelVolume        ; 8302
B083_8305:
    INC SndChanVolume,X         ; 8305
    RTS                         ; 8308
B083_8309:
    LDA SndChanFlags,X          ; 8309
    AND #$02                    ; 830C
    BNE B083_835A               ; 830E
CheckNoteRelease:
; once the note length left $0C53,X drops below the release point $0CF3,X sets bits 1-2 of the channel flags $0C65,X
    LDA SndChanFlags,X          ; 8310
    AND #$06                    ; 8313
    CMP #$06                    ; 8315
    BEQ B083_834D               ; 8317
    LDA SndNoteTimer,X          ; 8319
    CMP SndReleaseTime,X        ; 831C
    BCS B083_834D               ; 831F
    LDA SndChanFlags,X          ; 8321
    ORA #$06                    ; 8324
    STA SndChanFlags,X          ; 8326
    LDA SndAltDuty,X            ; 8329
    AND #$0C                    ; 832C
    BNE B083_834E               ; 832E
    JMP SetAltDutyFlagFromBit1  ; 8330
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel's mode byte when bit 1 of its release setting is set
    LDA SndAltDuty,X            ; 8333
    AND #$02                    ; 8336
    BEQ B083_8342               ; 8338
    LDA SndChanMode,X           ; 833A
    ORA #$20                    ; 833D
    STA SndChanMode,X           ; 833F
B083_8342:
    RTS                         ; 8342
B083_8343:
    LDA SndChanFlags,X          ; 8343
    ORA #$04                    ; 8346
    AND #$FD                    ; 8348
    STA SndChanFlags,X          ; 834A
B083_834D:
    RTS                         ; 834D
B083_834E:
    LSR A                       ; 834E
    LSR A                       ; 834F
    STA SndPtr                  ; 8350
    JSR SetAltDutyFlagFromBit1  ; 8352
    LDA SndPtr                  ; 8355
    JMP SetChannelVolume        ; 8357
B083_835A:
    LDA SndEchoMode,X           ; 835A
    BMI B083_8389               ; 835D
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
    BNE B083_837B               ; 8377
    ORA #$04                    ; 8379
B083_837B:
    TAY                         ; 837B
    LDA SndPeriodHistLo,Y       ; 837C
    STA SndPeriod               ; 837F
    LDA SndPeriodHistHi,Y       ; 8381
    STA SndPeriod+1             ; 8384
    JSR ForceWriteChannelPeriod ; 8386
B083_8389:
    LDA SndAltDuty,X            ; 8389
    AND #$0C                    ; 838C
    BNE B083_834D               ; 838E
    LDA SndVolEnvelope,X        ; 8390
    BMI B083_83BA               ; 8393
    LDA SndVolEnvStep,X         ; 8395
    BMI B083_83BA               ; 8398
    DEC SndFadeTimer,X          ; 839A
    BEQ B083_83A2               ; 839D
    JMP StepVolumeEnvelope      ; 839F
B083_83A2:
    INC SndVolumeDrop,X         ; 83A2
    LDA SndVolumeDrop,X         ; 83A5
    CMP #$10                    ; 83A8
    BCC B083_83B1               ; 83AA
    LDA #$0F                    ; 83AC
    STA SndVolumeDrop,X         ; 83AE
B083_83B1:
    LDA SndFadeRate,X           ; 83B1
    STA SndFadeTimer,X          ; 83B4
    JMP StepVolumeEnvelope      ; 83B7
B083_83BA:
    DEC SndFadeTimer,X          ; 83BA
    BNE B083_834D               ; 83BD
    LDA SndFadeRate,X           ; 83BF
    STA SndFadeTimer,X          ; 83C2
    DEC SndChanVolume,X         ; 83C5
    BMI B083_83D3               ; 83C8
    LDA #$01                    ; 83CA
    CMP SndChanVolume,X         ; 83CC
    BEQ B083_83D3               ; 83CF
    BCS B083_83D9               ; 83D1
B083_83D3:
    LDA SndChanVolume,X         ; 83D3
    JMP WriteChannelVolume      ; 83D6
B083_83D9:
    INC SndChanVolume,X         ; 83D9
    RTS                         ; 83DC
StepPitchEnvelope:
; sound driver: next entry of the channel's pitch envelope (same table and loop codes as the volume one); low nibble 0-7 adds, 8-15 subtracts a scaled step from the base period
    LDA SndPitchEnvelope,X      ; 83DD
    ASL A                       ; 83E0
    TAY                         ; 83E1
    LDA B083_8E45,Y             ; 83E2
    STA SndPtr                  ; 83E5
    INY                         ; 83E7
    LDA B083_8E45,Y             ; 83E8
    STA SndPtr+1                ; 83EB
    LDA SndPitchEnvStep,X       ; 83ED
    TAY                         ; 83F0
    LDA (SndPtr),Y              ; 83F1
    CMP #$FB                    ; 83F3
    BCS B083_8469               ; 83F5
    CMP #$10                    ; 83F7
    BCC B083_8402               ; 83F9
    LSR A                       ; 83FB
    LSR A                       ; 83FC
    LSR A                       ; 83FD
    LSR A                       ; 83FE
    STA SndPitchEnvDelay,X      ; 83FF
B083_8402:
    INC SndPitchEnvStep,X       ; 8402
    LDA (SndPtr),Y              ; 8405
    AND #$0F                    ; 8407
    STA SndPtr                  ; 8409
    CMP #$08                    ; 840B
    BCS B083_8416               ; 840D
    JSR ScalePitchStep          ; 840F
    JSR AddPitchStep            ; 8412
    RTS                         ; 8415
B083_8416:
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
B083_842A:
    DEX                         ; 842A
    BEQ B083_8433               ; 842B
    CLC                         ; 842D
    ADC SndPtr                  ; 842E
    JMP B083_842A               ; 8430
B083_8433:
    LDX SndCurChannel           ; 8433
    STA SndPtr                  ; 8436
    RTS                         ; 8438
AddPitchStep:
; sound driver: period temp = channel base period + A (16-bit)
    CLC                         ; 8439
    ADC SndNotePeriodLo,X       ; 843A
    STA SndPeriod               ; 843D
    BCC B083_8449               ; 843F
    LDA SndNotePeriodHi,X       ; 8441
    STA SndPeriod+1             ; 8444
    INC SndPeriod+1             ; 8446
    RTS                         ; 8448
B083_8449:
    LDA SndNotePeriodHi,X       ; 8449
    STA SndPeriod+1             ; 844C
    RTS                         ; 844E
SubtractPitchStep:
; sound driver: period temp = channel base period - step (16-bit)
    LDA SndNotePeriodLo,X       ; 844F
    SEC                         ; 8452
    SBC SndPtr                  ; 8453
    BCS B083_8461               ; 8455
    STA SndPeriod               ; 8457
    LDA SndNotePeriodHi,X       ; 8459
    STA SndPeriod+1             ; 845C
    DEC SndPeriod+1             ; 845E
    RTS                         ; 8460
B083_8461:
    STA SndPeriod               ; 8461
    LDA SndNotePeriodHi,X       ; 8463
    STA SndPeriod+1             ; 8466
    RTS                         ; 8468
B083_8469:
    CMP #$FE                    ; 8469
    BEQ B083_847B               ; 846B
    BCS B083_84A0               ; 846D
    INC SndPitchEnvStep,X       ; 846F
    LDA SndPitchEnvStep,X       ; 8472
    STA SndPitchEnvLoopStep,X   ; 8475
    JMP StepPitchEnvelope       ; 8478
B083_847B:
    INY                         ; 847B
    INC SndPitchEnvLoopCount,X  ; 847C
    LDA (SndPtr),Y              ; 847F
    CMP SndPitchEnvLoopCount,X  ; 8481
    BNE B083_8497               ; 8484
    LDA #$00                    ; 8486
    STA SndPitchEnvLoopCount,X  ; 8488
    STA SndPitchEnvLoopStep,X   ; 848B
    INC SndPitchEnvStep,X       ; 848E
    INC SndPitchEnvStep,X       ; 8491
    JMP StepPitchEnvelope       ; 8494
B083_8497:
    LDA SndPitchEnvLoopStep,X   ; 8497
    STA SndPitchEnvStep,X       ; 849A
    JMP StepPitchEnvelope       ; 849D
B083_84A0:
    LDA #$FF                    ; 84A0
    STA SndPitchEnvDelay,X      ; 84A2
    RTS                         ; 84A5
ReadChannelCommands:
; channel flags $0C65,X bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0; data at ($92),Y
    LSR A                       ; 84A6
    BCC ParseCommandsFormat0    ; 84A7
    JMP ParseCommandsFormat1    ; 84A9
ParseCommandsFormat0:
; channel data with $0C65 bit 0 clear: $C0-$FF commands through the table at $8DE1, other bytes are notes
    LDA SndCurChannel           ; 84AC
    CMP #$03                    ; 84AF
    BEQ B083_84D9               ; 84B1
    LDA (SndStreamPtr),Y        ; 84B3
    AND #$F0                    ; 84B5
    CMP #$C0                    ; 84B7
    BCS B083_84BE               ; 84B9
    JMP StartNote               ; 84BB
B083_84BE:
    AND #$30                    ; 84BE
    LSR A                       ; 84C0
    LSR A                       ; 84C1
    LSR A                       ; 84C2
    TAX                         ; 84C3
    LDA B083_8DE1,X             ; 84C4
    STA SndPtr                  ; 84C7
    INX                         ; 84C9
    LDA B083_8DE1,X             ; 84CA
    STA SndPtr+1                ; 84CD
    LDX SndCurChannel           ; 84CF
    LDA (SndStreamPtr),Y        ; 84D2
    AND #$0F                    ; 84D4
    JMP (SndPtr)                ; 84D6
B083_84D9:
    LDA (SndStreamPtr),Y        ; 84D9
    AND #$F0                    ; 84DB
    CMP #$F0                    ; 84DD
    BNE B083_84EF               ; 84DF
    LDA (SndStreamPtr),Y        ; 84E1
    AND #$0F                    ; 84E3
    CMP #$0B                    ; 84E5
    BCS B083_84EC               ; 84E7
    JMP SetNoteLengthFromData   ; 84E9
B083_84EC:
    JMP RunFlowCommand          ; 84EC
B083_84EF:
    CMP #$E0                    ; 84EF
    BEQ B083_8535               ; 84F1
    CMP #$D0                    ; 84F3
    BEQ B083_84FA               ; 84F5
    JMP SetNoteLengthFromData   ; 84F7
B083_84FA:
    LDA (SndStreamPtr),Y        ; 84FA
    AND #$0F                    ; 84FC
    STA SndChanTempo,X          ; 84FE
    LDA SndChanFlags,X          ; 8501
    AND #$7F                    ; 8504
    STA SndChanFlags,X          ; 8506
    INY                         ; 8509
    JMP B083_84D9               ; 850A
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly
    LDA (SndStreamPtr),Y        ; 850D
    LSR A                       ; 850F
; data region $106510-$106510 (unused): bank 083 $8510: the second LSR A of PlayDrumNote ($850D: LDA ($92),Y / LSR A x 4), between the decoded LSR A at $850F and the rest of the routine in the next line, which shows that it is never reached (no sound header uses channel 3). Its only read flag is the wrong-page dummy read of the taken BEQ $8610 at $85EB
    .byte $4A
; data region $106511-$10652D (unused): code: rest of PlayDrumNote $850D (high nibble $F stops the DMC, $C is a rest, else a drum table lookup), reached only by the JMP at $88A1 from BEQ $889D at $88E4 when the channel is 3 (music noise); no sound header in the bank uses channel 3 (sound pointer table $90CC entries 1-16 use channels 4-5, entries $28-$2C and the unpointed header $9126 channels 0-2), and with hooks on $850D/$88A1 none of sounds 0-$2F reaches it in the driver run by tools/musiclist.py
    .byte $4A,$4A,$C9,$0F,$D0,$06,$A9,$0F,$8D,$15,$40,$60,$C9,$0C,$D0,$01
    .byte $60,$AA,$AD,$68,$0C,$30,$38,$BD,$BB,$8D,$AE,$AA,$0C
; data region $10652E-$106534 (code): code that decoded code at $852B (bank 083) branches, falls or calls into; not decoded by disasm.py
    CMP #$37                    ; 852E
    BCS PlayDmcSample           ; 8530
    JMP PlayDrumSound           ; 8532
B083_8535:
    LDA SndChanFlags,X          ; 8535
    ORA #$80                    ; 8538
    STA SndChanFlags,X          ; 853A
    LDA (SndStreamPtr),Y        ; 853D
    AND #$0F                    ; 853F
    CMP #$04                    ; 8541
    BNE B083_854E               ; 8543
    LDA #$03                    ; 8545
    STA SndDrumKitOffset        ; 8547
B083_854A:
    INY                         ; 854A
    JMP B083_84D9               ; 854B
B083_854E:
    CMP #$03                    ; 854E
    BNE B083_8557               ; 8550
    LDA #$0F                    ; 8552
    STA SndDrumKitOffset        ; 8554
B083_8557:
    BNE B083_854A               ; 8557
    LDA #$1B                    ; 8559
    STA SndDrumKitOffset        ; 855B
    BNE B083_854A               ; 855E
    TXA                         ; 8560
    CLC                         ; 8561
    ADC SndDrumKitOffset        ; 8562
    BNE B083_8570               ; 8565
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3
    SEC                         ; 8567
    SBC #$35                    ; 8568
    STA SndCurSound             ; 856A
    LDA SndCurSound             ; 856D
B083_8570:
    ASL A                       ; 8570
    ASL A                       ; 8571
    TAX                         ; 8572
    LDA #$0F                    ; 8573
    STA SND_CHN                 ; 8575
    LDA B083_900F,X             ; 8578
    STA DMC_FREQ                ; 857B
    LDA B083_9010,X             ; 857E
    STA DMC_RAW                 ; 8581
    LDA B083_9011,X             ; 8584
    STA DMC_START               ; 8587
    LDA B083_9012,X             ; 858A
    STA DMC_LEN                 ; 858D
    LDA #$1F                    ; 8590
    STA SND_CHN                 ; 8592
    LDX #$03                    ; 8595
    RTS                         ; 8597
ParseCommandsFormat1:
; channel data with $0C65 bit 0 set: $F0-$FA notes, $FB-$FF flow commands (RunFlowCommand), high nibble 0 sets length/duty/sweep
    LDA (SndStreamPtr),Y        ; 8598
    CMP #$E6                    ; 859A
    BCS B083_85A1               ; 859C
    JMP B083_85B6               ; 859E
B083_85A1:
    CMP #$F0                    ; 85A1
    BCC B083_85B2               ; 85A3
    AND #$0F                    ; 85A5
    CMP #$0B                    ; 85A7
    BCC B083_85AE               ; 85A9
    JMP RunFlowCommand          ; 85AB
B083_85AE:
    LDA (SndStreamPtr),Y        ; 85AE
    BNE B083_85B6               ; 85B0
B083_85B2:
    CPX #$05                    ; 85B2
    BEQ B083_85B6               ; 85B4
B083_85B6:
    AND #$F0                    ; 85B6
    CMP #$00                    ; 85B8
    BNE B083_862F               ; 85BA
    LDA (SndStreamPtr),Y        ; 85BC
    AND #$0F                    ; 85BE
    BNE B083_85C5               ; 85C0
    JMP B083_862F               ; 85C2
B083_85C5:
    STA SndChanTempo,X          ; 85C5
    LDA SndChanFlags,X          ; 85C8
    AND #$F9                    ; 85CB
    STA SndChanFlags,X          ; 85CD
    INY                         ; 85D0
    LDA (SndStreamPtr),Y        ; 85D1
    CPX #$02                    ; 85D3
    BEQ B083_861D               ; 85D5
    CPX #$05                    ; 85D7
    BNE B083_85E3               ; 85D9
    LDA #$30                    ; 85DB
    STA SndChanDuty,X           ; 85DD
    JMP B083_8627               ; 85E0
B083_85E3:
    STA SndChanDuty,X           ; 85E3
    INY                         ; 85E6
    LDA (SndStreamPtr),Y        ; 85E7
    CMP #$88                    ; 85E9
    BEQ B083_8610               ; 85EB
    LDA SndChanFlags,X          ; 85ED
    ORA #$80                    ; 85F0
    STA SndChanFlags,X          ; 85F2
    LDA (SndStreamPtr),Y        ; 85F5
B083_85F7:
    CPX #$04                    ; 85F7
    BNE B083_85FE               ; 85F9
    STA SndSweepCh4             ; 85FB
B083_85FE:
    JSR GetApuRegOffset         ; 85FE
    BCS B083_8609               ; 8601
    STA SQ1_SWEEP,X             ; 8603
    JSR DelayAfterApuWrite      ; 8606
B083_8609:
    LDX SndCurChannel           ; 8609
    INY                         ; 860C
B083_860D:
    JMP ParseCommandsFormat1    ; 860D
B083_8610:
    LDA SndChanFlags,X          ; 8610
    AND #$7F                    ; 8613
    STA SndChanFlags,X          ; 8615
    LDA #$7F                    ; 8618
    JMP B083_85F7               ; 861A
B083_861D:
    STA TRI_LINEAR              ; 861D
    JSR DelayAfterApuWrite      ; 8620
    INY                         ; 8623
    JMP ParseCommandsFormat1    ; 8624
B083_8627:
    CMP #$00                    ; 8627
    BNE B083_860D               ; 8629
    INY                         ; 862B
    JMP ParseCommandsFormat1    ; 862C
B083_862F:
    CPX #$05                    ; 862F
    BNE B083_863A               ; 8631
    LDA (SndStreamPtr),Y        ; 8633
    CMP #$10                    ; 8635
    BNE B083_863A               ; 8637
    INY                         ; 8639
B083_863A:
    LDA SndChanTempo,X          ; 863A
    STA SndNoteTimer,X          ; 863D
    LDA (SndStreamPtr),Y        ; 8640
    CPX #$02                    ; 8642
    BEQ B083_8669               ; 8644
    LSR A                       ; 8646
    LSR A                       ; 8647
    LSR A                       ; 8648
    LSR A                       ; 8649
    STA SndNoteLevel,X          ; 864A
    CPX #$05                    ; 864D
    BEQ B083_865B               ; 864F
    LDA SndChanDuty,X           ; 8651
    AND #$10                    ; 8654
    BEQ B083_8685               ; 8656
    LDA SndNoteLevel,X          ; 8658
B083_865B:
    ORA SndChanDuty,X           ; 865B
B083_865E:
    JSR GetApuRegOffset         ; 865E
    BCS B083_8669               ; 8661
    STA SQ1_VOL,X               ; 8663
    JSR DelayAfterApuWrite      ; 8666
B083_8669:
    LDX SndCurChannel           ; 8669
    LDA (SndStreamPtr),Y        ; 866C
    AND #$0F                    ; 866E
    CPX #$05                    ; 8670
    BEQ B083_867D               ; 8672
    STA SndPeriod+1             ; 8674
    LDA (SndStreamPtr),Y        ; 8676
    BEQ B083_867D               ; 8678
    INY                         ; 867A
    LDA (SndStreamPtr),Y        ; 867B
B083_867D:
    STA SndPeriod               ; 867D
    JSR WriteChannelPeriod      ; 867F
    JMP AdvanceChannelPointer   ; 8682
B083_8685:
    LDA SndChanDuty,X           ; 8685
    JMP B083_865E               ; 8688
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
    BEQ B083_86B4               ; 869B
    CMP #$80                    ; 869D
    BCS B083_86CB               ; 869F
    INC SndPtr                  ; 86A1
    LDA SndPtr                  ; 86A3
B083_86A5:
    DEX                         ; 86A5
    BEQ B083_86B0               ; 86A6
    CLC                         ; 86A8
    ADC SndPtr                  ; 86A9
    BCS B083_86B4               ; 86AB
    JMP B083_86A5               ; 86AD
B083_86B0:
    CMP #$80                    ; 86B0
    BCC B083_86B6               ; 86B2
B083_86B4:
    LDA #$90                    ; 86B4
B083_86B6:
    STA TRI_LINEAR              ; 86B6
    JSR DelayAfterApuWrite      ; 86B9
    STA SndTriLinear            ; 86BC
    LDX SndCurChannel           ; 86BF
    LDA SndChanMode,X           ; 86C2
    BPL B083_86C8               ; 86C5
    RTS                         ; 86C7
B083_86C8:
    JMP SetNotePeriod           ; 86C8
B083_86CB:
    SEC                         ; 86CB
    SBC #$80                    ; 86CC
    JMP B083_86B6               ; 86CE
B083_86D1:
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
    BCC B083_870F               ; 8705
    LDA SndChanMode,X           ; 8707
    ORA #$20                    ; 870A
    STA SndChanMode,X           ; 870C
B083_870F:
    RTS                         ; 870F
B083_8710:
    AND #$7F                    ; 8710
    STA SndScratch              ; 8712
    TXA                         ; 8714
    SEC                         ; 8715
    SBC SndScratch              ; 8716
    BCS B083_8782               ; 8718
    SEC                         ; 871A
    SBC #$E8                    ; 871B
    TAX                         ; 871D
    LDA B083_8DE9,X             ; 871E
    STA SndPeriod               ; 8721
    INX                         ; 8723
    LDA B083_8DE9,X             ; 8724
    STA SndPeriod+1             ; 8727
    JMP B083_878E               ; 8729
StartNote:
; sound driver: note byte: SetNoteLengthFromCommand; StartTriangleNote for channel 2, else restart the volume envelope; then SetNotePeriod
    JSR SetNoteLengthFromData   ; 872C
    CPX #$02                    ; 872F
    BNE B083_8736               ; 8731
    JMP StartTriangleNote       ; 8733
B083_8736:
    JSR SetAltDutyFlagFromBit0  ; 8736
    LDA SndVolEnvelope,X        ; 8739
    BMI B083_86D1               ; 873C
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
    BEQ B083_8783               ; 8779
    BMI B083_8710               ; 877B
    TXA                         ; 877D
    CLC                         ; 877E
    ADC SndTranspose,Y          ; 877F
B083_8782:
    TAX                         ; 8782
B083_8783:
    LDA B083_8E01,X             ; 8783
    STA SndPeriod               ; 8786
    INX                         ; 8788
    LDA B083_8E01,X             ; 8789
    STA SndPeriod+1             ; 878C
B083_878E:
    PLA                         ; 878E
    TAY                         ; 878F
    LDX SndCurChannel           ; 8790
    LDA SndOctave,X             ; 8793
    TAX                         ; 8796
B083_8797:
    CPX #$05                    ; 8797
    BEQ B083_87A2               ; 8799
    LSR SndPeriod+1             ; 879B
    ROR SndPeriod               ; 879D
    INX                         ; 879F
    BNE B083_8797               ; 87A0
B083_87A2:
    LDX SndCurChannel           ; 87A2
    LDA SndPeriod               ; 87A5
    STA SndNotePeriodLo,X       ; 87A7
    LDA SndPeriod+1             ; 87AA
    STA SndNotePeriodHi,X       ; 87AC
    CPX #$02                    ; 87AF
    BEQ B083_87CE               ; 87B1
    LDA SndEchoMode,X           ; 87B3
    BMI B083_87BB               ; 87B6
    JSR StorePeriodHistory      ; 87B8
B083_87BB:
    LDA SndChanMode,X           ; 87BB
    AND #$10                    ; 87BE
    BEQ B083_87CE               ; 87C0
    LDA SndPitchEnvDelaySet,X   ; 87C2
    BNE B083_87CE               ; 87C5
    TYA                         ; 87C7
    PHA                         ; 87C8
    JSR StepPitchEnvelope       ; 87C9
    PLA                         ; 87CC
    TAY                         ; 87CD
B083_87CE:
    JSR WriteChannelPeriod      ; 87CE
    JMP AdvanceChannelPointer   ; 87D1
WriteChannelPeriod:
; period $9E/$9F to the channel's APU timer registers (high byte only when it changed, $0CA7,X); keeps the low byte in $0CFB,X
    CPX #$05                    ; 87D4
    BEQ ForceWriteChannelPeriod ; 87D6
    JSR ApplyPeriodOffset       ; 87D8
    CPX #$02                    ; 87DB
    BEQ ForceWriteChannelPeriod ; 87DD
    LDA SndChanMode,X           ; 87DF
    AND #$10                    ; 87E2
    BEQ B083_87EE               ; 87E4
    LDA SndPitchEnvDelay,X      ; 87E6
    CMP #$FF                    ; 87E9
    BNE B083_87EE               ; 87EB
    RTS                         ; 87ED
B083_87EE:
    LDA SndPeriod+1             ; 87EE
    CMP SndPeriodHiLast,X       ; 87F0
    BNE B083_8807               ; 87F3
    LDA SndChanFlags,X          ; 87F5
    AND #$81                    ; 87F8
    CMP #$81                    ; 87FA
    BEQ ForceWriteChannelPeriod ; 87FC
    LDA SndChanDuty,X           ; 87FE
    AND #$10                    ; 8801
    BNE B083_8817               ; 8803
ForceWriteChannelPeriod:
; sound driver: second half of WriteChannelPeriod without the unchanged-high-byte test; called with a period taken from the period history
    LDA SndPeriod+1             ; 8805
B083_8807:
    STA SndPeriodHiLast,X       ; 8807
    ORA #$08                    ; 880A
    JSR GetApuRegOffset         ; 880C
    BCS B083_8817               ; 880F
    STA SQ1_HI,X                ; 8811
    JSR DelayAfterApuWrite      ; 8814
B083_8817:
    LDA SndPeriod               ; 8817
    LDX SndCurChannel           ; 8819
    CPX #$02                    ; 881C
    BCS B083_8823               ; 881E
    STA SndPeriodLoLast,X       ; 8820
B083_8823:
    JSR GetApuRegOffset         ; 8823
    BCS B083_882E               ; 8826
    STA SQ1_LO,X                ; 8828
    JSR DelayAfterApuWrite      ; 882B
B083_882E:
    LDX SndCurChannel           ; 882E
    RTS                         ; 8831
StorePeriodHistory:
; sound driver: period into the channel's four-entry ring at the current index (all four when flagged), index + 1 mod 4
    STY SndPtr                  ; 8832
    LDA SndPeriodHistIndex,X    ; 8834
    CPX #$01                    ; 8837
    BNE B083_883D               ; 8839
    ORA #$04                    ; 883B
B083_883D:
    TAY                         ; 883D
    LDA SndPeriod+1             ; 883E
    STA SndPeriodHistHi,Y       ; 8840
    LDA SndPeriod               ; 8843
    STA SndPeriodHistLo,Y       ; 8845
    LDA SndEchoMode,X           ; 8848
    AND #$40                    ; 884B
    BEQ B083_886A               ; 884D
    LDA SndEchoMode,X           ; 884F
    AND #$BF                    ; 8852
    STA SndEchoMode,X           ; 8854
    LDA #$03                    ; 8857
    STA SndScratch              ; 8859
B083_885B:
    INY                         ; 885B
    LDA SndPeriod+1             ; 885C
    STA SndPeriodHistHi,Y       ; 885E
    LDA SndPeriod               ; 8861
    STA SndPeriodHistLo,Y       ; 8863
    DEC SndScratch              ; 8866
    BNE B083_885B               ; 8868
B083_886A:
    LDY SndPtr                  ; 886A
    INC SndPeriodHistIndex,X    ; 886C
    LDA SndPeriodHistIndex,X    ; 886F
    AND #$03                    ; 8872
    STA SndPeriodHistIndex,X    ; 8874
    RTS                         ; 8877
ApplyPeriodOffset:
; sound driver: adds (offset bit 7 set) or subtracts the channel's fine-tune offset to/from the period temp
    LDA SndPeriodOffset,X       ; 8878
    STA SndPtr                  ; 887B
    BEQ B083_8890               ; 887D
    BPL B083_8891               ; 887F
    AND #$7F                    ; 8881
    STA SndPtr                  ; 8883
    LDA SndPeriod               ; 8885
    CLC                         ; 8887
    ADC SndPtr                  ; 8888
    STA SndPeriod               ; 888A
    BCC B083_8890               ; 888C
    INC SndPeriod+1             ; 888E
B083_8890:
    RTS                         ; 8890
B083_8891:
    LDA SndPeriod               ; 8891
    SEC                         ; 8893
    SBC SndPtr                  ; 8894
    STA SndPeriod               ; 8896
    BCS B083_889C               ; 8898
    DEC SndPeriod+1             ; 889A
B083_889C:
    RTS                         ; 889C
B083_889D:
    JSR AdvanceChannelPointer   ; 889D
    DEY                         ; 88A0
    JMP PlayDrumNote            ; 88A1
SetNoteLengthFromData:
; low nibble of ($92),Y -> SetNoteLength
    LDA (SndStreamPtr),Y        ; 88A4
    AND #$0F                    ; 88A6
SetNoteLength:
; $0C53,X = base length $0C5F,X times A (A = 0: once); squares also get the release point $0CF3,X (ScaleNoteLength)
    STA SndPtr                  ; 88A8
    BEQ B083_88B9               ; 88AA
    LDA SndChanTempo,X          ; 88AC
B083_88AF:
    CLC                         ; 88AF
    ADC SndChanTempo,X          ; 88B0
    DEC SndPtr                  ; 88B3
    BNE B083_88AF               ; 88B5
    BEQ B083_88BC               ; 88B7
B083_88B9:
    LDA SndChanTempo,X          ; 88B9
B083_88BC:
    STA SndNoteTimer,X          ; 88BC
    CPX #$02                    ; 88BF
    BCS B083_88DE               ; 88C1
    LDA SndChanMode,X           ; 88C3
    AND #$10                    ; 88C6
    BEQ B083_88DE               ; 88C8
    LDA SndPitchEnvDelaySet,X   ; 88CA
    STA SndPitchEnvDelay,X      ; 88CD
    INC SndPitchEnvDelay,X      ; 88D0
    LDA #$00                    ; 88D3
    STA SndPitchEnvStep,X       ; 88D5
    STA SndPitchEnvLoopCount,X  ; 88D8
    STA SndPitchEnvLoopStep,X   ; 88DB
B083_88DE:
    CPX #$02                    ; 88DE
    BEQ B083_88F4               ; 88E0
    CPX #$03                    ; 88E2
    BEQ B083_889D               ; 88E4
    LDA SndReleaseFraction,X    ; 88E6
    JSR ScaleNoteLength         ; 88E9
    STA SndReleaseTime,X        ; 88EC
    LDA #$01                    ; 88EF
    STA SndFadeTimer,X          ; 88F1
B083_88F4:
    RTS                         ; 88F4
ScaleNoteLength:
; ($0C53,X * (A & $0F)) / 16 -> A
    AND #$0F                    ; 88F5
    STA SndPtr                  ; 88F7
    LDA #$00                    ; 88F9
    STA SndScratch              ; 88FB
    STA SndScratch+1            ; 88FD
B083_88FF:
    DEC SndPtr                  ; 88FF
    BMI B083_8911               ; 8901
    CLC                         ; 8903
    LDA SndNoteTimer,X          ; 8904
    ADC SndScratch              ; 8907
    STA SndScratch              ; 8909
    BCC B083_88FF               ; 890B
    INC SndScratch+1            ; 890D
    BNE B083_88FF               ; 890F
B083_8911:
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
GetApuRegOffset:
; X = channel -> APU register offset (table $8DC7: 0,4,8,$C,0,$C); carry set for channel 0 while channel 4 ($0C5D) plays
    PHA                         ; 8920
    CPX #$00                    ; 8921
    BEQ B083_892C               ; 8923
B083_8925:
    CLC                         ; 8925
B083_8926:
    LDA B083_8DC7,X             ; 8926
    TAX                         ; 8929
    PLA                         ; 892A
    RTS                         ; 892B
B083_892C:
    LDA SndChanSound+4          ; 892C
    BEQ B083_8925               ; 892F
    SEC                         ; 8931
    BNE B083_8926               ; 8932
B083_8934:
    JSR SetNoteLength           ; 8934
    LDA #$00                    ; 8937
    CPX #$02                    ; 8939
    BNE B083_8943               ; 893B
    JSR SilenceTriangle         ; 893D
    JMP B083_8950               ; 8940
B083_8943:
    LDA #$30                    ; 8943
    JSR GetApuRegOffset         ; 8945
    BCS B083_8950               ; 8948
    STA SQ1_VOL,X               ; 894A
    JSR DelayAfterApuWrite      ; 894D
B083_8950:
    LDX SndCurChannel           ; 8950
    LDA SndChanFlags,X          ; 8953
    ORA #$40                    ; 8956
    STA SndChanFlags,X          ; 8958
    JMP AdvanceChannelPointer   ; 895B
B083_895E:
    STA SndChanTempo,X          ; 895E
    INY                         ; 8961
    LDA (SndStreamPtr),Y        ; 8962
    CPX #$02                    ; 8964
    BEQ B083_89BD               ; 8966
    AND #$F0                    ; 8968
    STA SndChanDuty,X           ; 896A
    LDA (SndStreamPtr),Y        ; 896D
    AND #$0F                    ; 896F
    STA SndNoteLevel,X          ; 8971
    INY                         ; 8974
    LDA (SndStreamPtr),Y        ; 8975
    AND #$40                    ; 8977
    BNE B083_8980               ; 8979
    LDA (SndStreamPtr),Y        ; 897B
    JMP B083_898C               ; 897D
B083_8980:
    LDA SndChanMode,X           ; 8980
    ORA #$80                    ; 8983
    STA SndChanMode,X           ; 8985
    LDA (SndStreamPtr),Y        ; 8988
    AND #$BF                    ; 898A
B083_898C:
    STA SndVolEnvelope,X        ; 898C
    BPL B083_8995               ; 898F
    LDA #$00                    ; 8991
    BEQ B083_8998               ; 8993
B083_8995:
    LDA SndNoteLevel,X          ; 8995
B083_8998:
    STA SndVolumeLimit,X        ; 8998
    INY                         ; 899B
B083_899C:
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
    BNE B083_89B6               ; 89AF
    LDA #$01                    ; 89B1
    STA SndFadeRate,X           ; 89B3
B083_89B6:
    STA SndFadeTimer,X          ; 89B6
    INY                         ; 89B9
    JMP ParseCommandsFormat0    ; 89BA
B083_89BD:
    STA SndNoteLevel+2          ; 89BD
    INY                         ; 89C0
    JMP ParseCommandsFormat0    ; 89C1
B083_89C4:
    STA SndPtr                  ; 89C4
    LDA SndChanMode,X           ; 89C6
    AND #$7F                    ; 89C9
    STA SndChanMode,X           ; 89CB
    LDA SndPtr                  ; 89CE
    CMP #$06                    ; 89D0
    BCS B083_89DB               ; 89D2
    STA SndOctave,X             ; 89D4
    INY                         ; 89D7
    JMP ParseCommandsFormat0    ; 89D8
B083_89DB:
    AND #$0F                    ; 89DB
    SEC                         ; 89DD
    SBC #$06                    ; 89DE
    ASL A                       ; 89E0
    TAX                         ; 89E1
    LDA B083_89F3,X             ; 89E2
    STA SndPtr                  ; 89E5
    INX                         ; 89E7
    LDA B083_89F3,X             ; 89E8
    STA SndPtr+1                ; 89EB
    LDX SndCurChannel           ; 89ED
    JMP (SndPtr)                ; 89F0
B083_89F3:
; data region $1069F3-$106A06 (table): jump table of commands $E6-$EF, 10 words, read at $89E2 with (low nibble - 6) * 2
    .addr B083_8A07             ; 89F3
    .addr B083_8A1E             ; 89F5
    .addr B083_8A30             ; 89F7
    .addr B083_8A34             ; 89F9
    .addr B083_8A66             ; 89FB
    .addr B083_8A79             ; 89FD
    .byte $C9,$8A,$F9,$8A,$06,$8B,$F9,$8A
B083_8A07:
; data region $106A07-$106A65 (code): sound driver code, reached from the jump tables at $8DCD, $8DD5, $8DE1, $89F3 or from decoded driver code by branches and calls
    INY                         ; 8A07
    LDA (SndStreamPtr),Y        ; 8A08
    STA SndChanTempo,X          ; 8A0A
    LDA SndChanMode,X           ; 8A0D
    BPL B083_8A1A               ; 8A10
    LDA SndChanTempo,X          ; 8A12
    AND #$0F                    ; 8A15
    STA SndChanTempo,X          ; 8A17
B083_8A1A:
    INY                         ; 8A1A
    JMP ParseCommandsFormat0    ; 8A1B
B083_8A1E:
    INY                         ; 8A1E
    LDA (SndStreamPtr),Y        ; 8A1F
    STA SndVolEnvelope,X        ; 8A21
    LDA SndChanMode,X           ; 8A24
    AND #$7F                    ; 8A27
    STA SndChanMode,X           ; 8A29
    INY                         ; 8A2C
    JMP ParseCommandsFormat0    ; 8A2D
B083_8A30:
    INY                         ; 8A30
    JMP B083_899C               ; 8A31
B083_8A34:
    INY                         ; 8A34
    LDA (SndStreamPtr),Y        ; 8A35
    BEQ B083_8A4E               ; 8A37
    AND #$0F                    ; 8A39
    BEQ B083_8A5E               ; 8A3B
    LDA (SndStreamPtr),Y        ; 8A3D
    STA SndAltDuty,X            ; 8A3F
    LDA SndChanMode,X           ; 8A42
    ORA #$20                    ; 8A45
    STA SndChanMode,X           ; 8A47
B083_8A4A:
    INY                         ; 8A4A
    JMP ParseCommandsFormat0    ; 8A4B
B083_8A4E:
    LDA SndChanMode,X           ; 8A4E
    AND #$DF                    ; 8A51
    STA SndChanMode,X           ; 8A53
    LDA #$00                    ; 8A56
    STA SndAltDuty,X            ; 8A58
    JMP B083_8A4A               ; 8A5B
B083_8A5E:
    LDA (SndStreamPtr),Y        ; 8A5E
    STA SndChanDuty,X           ; 8A60
    JMP B083_8A4A               ; 8A63
B083_8A66:
    INY                         ; 8A66
    LDA (SndStreamPtr),Y        ; 8A67
    BMI B083_8A73               ; 8A69
    ASL A                       ; 8A6B
B083_8A6C:
    STA SndTranspose,X          ; 8A6C
    INY                         ; 8A6F
    JMP ParseCommandsFormat0    ; 8A70
B083_8A73:
    ASL A                       ; 8A73
    ORA #$80                    ; 8A74
    JMP B083_8A6C               ; 8A76
B083_8A79:
; data region $106A79-$106B14 (code): sound driver code, reached from the jump tables at $8DCD, $8DD5, $8DE1, $89F3 or from decoded driver code by branches and calls
    INY                         ; 8A79
    LDA (SndStreamPtr),Y        ; 8A7A
    BEQ B083_8ABD               ; 8A7C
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
    BEQ B083_8AAF               ; 8A97
    STA SndPtr                  ; 8A99
    DEC SndPtr                  ; 8A9B
    BEQ B083_8AAC               ; 8A9D
    LDA SndChanTempo,X          ; 8A9F
    CLC                         ; 8AA2
B083_8AA3:
    ADC SndChanTempo,X          ; 8AA3
    DEC SndPtr                  ; 8AA6
    BNE B083_8AA3               ; 8AA8
    BEQ B083_8AAF               ; 8AAA
B083_8AAC:
    LDA SndChanTempo,X          ; 8AAC
B083_8AAF:
    STA SndPitchEnvDelaySet,X   ; 8AAF
    LDA (SndStreamPtr),Y        ; 8AB2
    AND #$0F                    ; 8AB4
    STA SndPitchEnvScale,X      ; 8AB6
    INY                         ; 8AB9
    JMP ParseCommandsFormat0    ; 8ABA
B083_8ABD:
    LDA SndChanMode,X           ; 8ABD
    AND #$EF                    ; 8AC0
    STA SndChanMode,X           ; 8AC2
    INY                         ; 8AC5
    JMP ParseCommandsFormat0    ; 8AC6
    INY                         ; 8AC9
    LDA SndChanMode,X           ; 8ACA
    BPL B083_8AD7               ; 8ACD
    LDA (SndStreamPtr),Y        ; 8ACF
    AND #$0F                    ; 8AD1
    BEQ B083_8AF2               ; 8AD3
    BNE B083_8ADB               ; 8AD5
B083_8AD7:
    LDA (SndStreamPtr),Y        ; 8AD7
    BEQ B083_8AF2               ; 8AD9
B083_8ADB:
    CMP #$04                    ; 8ADB
    BCC B083_8AE4               ; 8ADD
    SEC                         ; 8ADF
    SBC #$03                    ; 8AE0
    ORA #$10                    ; 8AE2
B083_8AE4:
    ORA #$40                    ; 8AE4
    STA SndEchoMode,X           ; 8AE6
    LDA #$00                    ; 8AE9
    STA SndPeriodHistIndex,X    ; 8AEB
B083_8AEE:
    INY                         ; 8AEE
    JMP ParseCommandsFormat0    ; 8AEF
B083_8AF2:
    LDA #$80                    ; 8AF2
    STA SndEchoMode,X           ; 8AF4
    BNE B083_8AEE               ; 8AF7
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
B083_8B15:
    LDA SndLoopStartLo,X        ; 8B15
    STA SndStreamLo,X           ; 8B18
    LDA SndLoopStartHi,X        ; 8B1B
    STA SndStreamHi,X           ; 8B1E
    JMP B083_8B57               ; 8B21
B083_8B24:
    INY                         ; 8B24
    LDA (SndStreamPtr),Y        ; 8B25
    CMP #$FF                    ; 8B27
    BNE B083_8B4D               ; 8B29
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
B083_8B41:
    LDA SndChanFlags,X          ; 8B41
    LSR A                       ; 8B44
    BCS B083_8B4A               ; 8B45
    JMP ParseCommandsFormat0    ; 8B47
B083_8B4A:
    JMP ParseCommandsFormat1    ; 8B4A
B083_8B4D:
    INC SndLoopCount,X          ; 8B4D
    CMP SndLoopCount,X          ; 8B50
    BEQ B083_8B65               ; 8B53
    BCS B083_8B15               ; 8B55
B083_8B57:
    LDY #$00                    ; 8B57
    LDA SndStreamLo,X           ; 8B59
    STA SndStreamPtr            ; 8B5C
    LDA SndStreamHi,X           ; 8B5E
    STA SndStreamPtr+1          ; 8B61
    BNE B083_8B41               ; 8B63
B083_8B65:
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
    BCS B083_8B89               ; 8B84
    JMP ParseCommandsFormat0    ; 8B86
B083_8B89:
    LDA SndChanFlags,X          ; 8B89
    AND #$FB                    ; 8B8C
    STA SndChanFlags,X          ; 8B8E
    JMP ParseCommandsFormat1    ; 8B91
RunFlowCommand:
; command byte low nibble $B set loop point, $C clear call flag, $D call/return, $E repeat or jump ($FF + address), $F end (EndChannelSound)
    CMP #$0E                    ; 8B94
    BEQ B083_8B24               ; 8B96
    BCC B083_8B9D               ; 8B98
    JMP EndChannelSound         ; 8B9A
B083_8B9D:
    CMP #$0D                    ; 8B9D
    BEQ B083_8BDA               ; 8B9F
    CMP #$0C                    ; 8BA1
    BEQ B083_8BCE               ; 8BA3
    CMP #$0B                    ; 8BA5
    BEQ B083_8BB4               ; 8BA7
    LDA (SndStreamPtr),Y        ; 8BA9
    AND #$0F                    ; 8BAB
    STA SndVolumeLimit,X        ; 8BAD
    INY                         ; 8BB0
    JMP ParseCommandsFormat0    ; 8BB1
B083_8BB4:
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
    JMP ReadChannelCommands     ; 8BCB
B083_8BCE:
    INY                         ; 8BCE
    LDA SndChanFlags,X          ; 8BCF
    AND #$DF                    ; 8BD2
    STA SndChanFlags,X          ; 8BD4
    JMP ReadChannelCommands     ; 8BD7
B083_8BDA:
    LDA SndChanFlags,X          ; 8BDA
    AND #$20                    ; 8BDD
    BEQ B083_8BE4               ; 8BDF
    JMP B083_8C02               ; 8BE1
B083_8BE4:
    JSR ReadChannelPointer      ; 8BE4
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
    JMP B083_8B57               ; 8BFF
B083_8C02:
    LDA SndReturnLo,X           ; 8C02
    STA SndStreamPtr            ; 8C05
    LDA SndReturnHi,X           ; 8C07
    STA SndStreamPtr+1          ; 8C0A
    LDA SndChanFlags,X          ; 8C0C
    AND #$DF                    ; 8C0F
    STA SndChanFlags,X          ; 8C11
    LDY #$00                    ; 8C14
    JMP ReadChannelCommands     ; 8C16
EndChannelSound:
; clears the channel's sound number $0C59,X and jumps through the per-channel stop table at $8DD5
    LDA SndChanSound,X          ; 8C19
    STA SndScratch              ; 8C1C
    LDA #$00                    ; 8C1E
    STA SndChanSound,X          ; 8C20
    TXA                         ; 8C23
    ASL A                       ; 8C24
    TAX                         ; 8C25
    LDA B083_8DD5,X             ; 8C26
    STA SndPtr                  ; 8C29
    INX                         ; 8C2B
    LDA B083_8DD5,X             ; 8C2C
    STA SndPtr+1                ; 8C2F
    LDX SndCurChannel           ; 8C31
    JMP (SndPtr)                ; 8C34
B083_8C37:
    LDA #$30                    ; 8C37
    JSR GetApuRegOffset         ; 8C39
    BCS B083_8C44               ; 8C3C
    STA SQ1_VOL,X               ; 8C3E
    JSR DelayAfterApuWrite      ; 8C41
B083_8C44:
    LDX SndCurChannel           ; 8C44
    RTS                         ; 8C47
SilenceTriangle:
; $4015 = $0B, triangle linear counter 0, $4015 = $0F
    LDA #$0B                    ; 8C48
    STA SND_CHN                 ; 8C4A
    LDA #$00                    ; 8C4D
    STA TRI_LINEAR              ; 8C4F
    LDA #$0F                    ; 8C52
    STA SND_CHN                 ; 8C54
    RTS                         ; 8C57
B083_8C58:
    LDX SndCurRegOffset         ; 8C58
    LDA #$30                    ; 8C5B
    STA SQ1_VOL,X               ; 8C5D
    JSR DelayAfterApuWrite      ; 8C60
    LDA #$7F                    ; 8C63
    STA SQ1_SWEEP,X             ; 8C65
    JSR DelayAfterApuWrite      ; 8C68
    LDA SndChanFlags+4          ; 8C6B
    AND #$F9                    ; 8C6E
    STA SndChanFlags+4          ; 8C70
    STX SndStoppedReg           ; 8C73
    LDA SndChanSound,X          ; 8C76
    BEQ B083_8C81               ; 8C79
    LDY SndCurRegOffset         ; 8C7B
    JSR RewriteSquareRegisters  ; 8C7E
B083_8C81:
    LDX SndCurChannel           ; 8C81
    RTS                         ; 8C84
B083_8C85:
; data region $106C85-$106C85 (code): bank 083 $8C85: the opcode of LDA #$30 at $8C85 (LDA #$30 / STA $400C / JSR $8CAB / RTS, the rest is the next line): entry 3, the noise channel, of the per-channel end-of-sound jump table $8DD5 (.word $8C85 at $8DDB), read by LDA $8DD5,X at $8C26/$8C2C with X = channel * 2. Its only read flag is the dummy read after the RTS at $8C84
    LDA #$30                    ; 8C85
    STA NOISE_VOL               ; 8C87
    JSR DelayAfterApuWrite      ; 8C8A
    RTS                         ; 8C8D
AdvanceChannelPointer:
; channel data pointer $0C77/$0C7D,X = ($92) + Y + 1
    INY                         ; 8C8E
    TYA                         ; 8C8F
    CLC                         ; 8C90
    ADC SndStreamPtr            ; 8C91
    STA SndStreamLo,X           ; 8C93
    LDA #$00                    ; 8C96
    ADC SndStreamPtr+1          ; 8C98
    STA SndStreamHi,X           ; 8C9A
    RTS                         ; 8C9D
ReadChannelPointer:
; channel data pointer $0C77/$0C7D,X = the two bytes after ($92),Y
    INY                         ; 8C9E
    LDA (SndStreamPtr),Y        ; 8C9F
    STA SndStreamLo,X           ; 8CA1
    INY                         ; 8CA4
    LDA (SndStreamPtr),Y        ; 8CA5
    STA SndStreamHi,X           ; 8CA7
    RTS                         ; 8CAA
DelayAfterApuWrite:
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
RunSoundDriver:
; once per frame: UpdatePowerControl, then the request in $0D1F ($FF none, $FE HandleStopRequest, else PlayRequestedSound) and UpdateSoundChannels
    JSR UpdatePowerControl      ; 8CB6
    LDA SndRequest              ; 8CB9
    CMP #$FF                    ; 8CBC
    BEQ B083_8CCC               ; 8CBE
    CMP #$FE                    ; 8CC0
    BEQ HandleStopRequest       ; 8CC2
    JSR PlayRequestedSound      ; 8CC4
    LDA #$FF                    ; 8CC7
    STA SndRequest              ; 8CC9
B083_8CCC:
    JSR UpdateSoundChannels     ; 8CCC
    RTS                         ; 8CCF
HandleStopRequest:
; clears the six channel sound numbers, SilenceApu, UpdateSoundChannels, request $0D1F = $FF
    LDA #$00                    ; 8CD0
    STA SndChanSound            ; 8CD2
    STA SndChanSound+1          ; 8CD5
    STA SndChanSound+2          ; 8CD8
    STA SndChanSound+3          ; 8CDB
    STA SndChanSound+4          ; 8CDE
    STA SndChanSound+5          ; 8CE1
    JSR SilenceApu              ; 8CE4
    JSR UpdateSoundChannels     ; 8CE7
    LDA #$FF                    ; 8CEA
    STA SndRequest              ; 8CEC
    RTS                         ; 8CEF
PlayRequestedSound:
; StartSound with the byte at $909C + request $0D1F
    LDY SndRequest              ; 8CF0
    LDA B083_909C,Y             ; 8CF3
    JSR StartSound              ; 8CF6
    RTS                         ; 8CF9
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; no song of this game has such a note
; data region $106CFA-$106CFA (code): bank 083 $8CFA: the opcode of STA $0D1D at $8CFA (STA $0D1D / LDA #$3D / JSR $8D0C / LDA $0D1D / JSR $8045 / TAY / LDA #$07 / RTS, the rest is the next line): the target of JMP $8CFA at $8532 in PlayDrumNote ($850D), taken for a drum sound number below $37. Its only read flag is the dummy read after the RTS at $8CF9
    STA SndPeriodHistHi+2       ; 8CFA
    LDA #$3D                    ; 8CFD
    JSR SelectSoundStubY        ; 8CFF
    LDA SndPeriodHistHi+2       ; 8D02
    JSR StartSound              ; 8D05
    TAY                         ; 8D08
    LDA #$07                    ; 8D09
    RTS                         ; 8D0B
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7; called first by UpdateSoundChannel
    LDY #$31                    ; 8D0C
    CMP #$32                    ; 8D0E
    BEQ B083_8D18               ; 8D10
    CMP #$36                    ; 8D12
    BEQ B083_8D18               ; 8D14
    LDY #$3D                    ; 8D16
B083_8D18:
    LDA #$07                    ; 8D18
    RTS                         ; 8D1A
UpdatePowerControl:
; CheckPowerSwitch, then UpdateAutoPowerOff
    JSR CheckPowerSwitch        ; 8D1B
    JSR UpdateAutoPowerOff      ; 8D1E
    RTS                         ; 8D21
CheckPowerSwitch:
; acts when $412C bit 7 differs from the copy in $0FF0 (the menu's power input)
    LDA PowerSwitchState        ; 8D22
    EOR VT_412C                 ; 8D25
    AND #$80                    ; 8D28
    BEQ B083_8D60               ; 8D2A
    LDA VT_412C                 ; 8D2C
    AND #$80                    ; 8D2F
    STA PowerSwitchState        ; 8D31
    LDA PowerSwitchState        ; 8D34
    AND #$80                    ; 8D37
    BNE B083_8D5A               ; 8D39
    LDA PowerPressTime          ; 8D3B
    CMP PowerShortPress         ; 8D3E
    BCS B083_8D46               ; 8D41
    JMP ReturnToMenu            ; 8D43
B083_8D46:
    LDA #$04                    ; 8D46
    STA VT_411C                 ; 8D48
    LDA #$00                    ; 8D4B
    STA WarmBootSignature       ; 8D4D
    STA WarmBootSignature+1     ; 8D50
    STA WarmBootSignature+2     ; 8D53
    STA WarmBootSignature+3     ; 8D56
    RTS                         ; 8D59
B083_8D5A:
    LDA #$00                    ; 8D5A
    STA PowerPressTime          ; 8D5C
    RTS                         ; 8D5F
B083_8D60:
    LDA PowerSwitchState        ; 8D60
    BEQ B083_8D6F               ; 8D63
    LDA PowerPressTime          ; 8D65
    CMP #$FF                    ; 8D68
    BEQ B083_8D6F               ; 8D6A
    INC PowerPressTime          ; 8D6C
B083_8D6F:
    RTS                         ; 8D6F
UpdateAutoPowerOff:
; while $412C bit 7 is clear: any held button (PadHeld) resets the idle counter $0FF2/$0FF3, else counts it up and compares it with $0FF6/$0FF7 (then $411C = 4, warm-boot signature cleared)
    LDA VT_412C                 ; 8D70
    AND #$80                    ; 8D73
    BNE B083_8DBA               ; 8D75
    LDA PadHeld                 ; 8D77
    BEQ B083_8D84               ; 8D79
    LDA #$00                    ; 8D7B
    STA IdleTimer               ; 8D7D
    STA IdleTimer+1             ; 8D80
    RTS                         ; 8D83
B083_8D84:
    LDA IdleTimer               ; 8D84
    CLC                         ; 8D87
    ADC #$01                    ; 8D88
    STA IdleTimer               ; 8D8A
    LDA IdleTimer+1             ; 8D8D
    ADC #$00                    ; 8D90
    STA IdleTimer+1             ; 8D92
    LDA IdleTimer+1             ; 8D95
    CMP IdleLimit+1             ; 8D98
    BCC B083_8DBA               ; 8D9B
    BNE B083_8DA7               ; 8D9D
    LDA IdleTimer               ; 8D9F
    CMP IdleLimit               ; 8DA2
    BCC B083_8DBA               ; 8DA5
B083_8DA7:
    LDA #$04                    ; 8DA7
    STA VT_411C                 ; 8DA9
    LDA #$00                    ; 8DAC
    STA WarmBootSignature       ; 8DAE
    STA WarmBootSignature+1     ; 8DB1
    STA WarmBootSignature+2     ; 8DB4
    STA WarmBootSignature+3     ; 8DB7
B083_8DBA:
    RTS                         ; 8DBA
; data region $106DBB-$106DBB (table): bank 083 $8DBB: entry 0 ($01) of the drum sound table read by LDA $8DBB,X at $8528 in PlayDrumNote, X = the high nibble of the noise-channel stream byte (0-$B; $C and $F return before the read); entries 1-$B are the next line. Its only read flag is the dummy read after the RTS at $8DBA
    .byte $01
; data region $106DBC-$106DC6 (table): drum sound numbers for noise-channel notes 0-B, read at $8528
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B083_8DC7:
    .byte $00,$04,$08,$0C,$00,$0C
B083_8DCD:
    .addr StepVolumeEnvelope    ; 8DCD
; data region $106DCF-$106DD0 (table): jump table, 4 words, read at $81FE with $0C65-flags & 6
    .addr B083_82F5             ; 8DCF
    .addr B083_8309             ; 8DD1
    .addr B083_835A             ; 8DD3
B083_8DD5:
    .addr B083_8C37             ; 8DD5
; data region $106DD7-$106DDC (table): per-channel end-of-sound jump table, 6 words, read at $8C26 with channel*2
    .addr B083_8C37             ; 8DD7
    .addr SilenceTriangle       ; 8DD9
    .addr B083_8C85             ; 8DDB
    .addr B083_8C58             ; 8DDD
    .addr B083_8C37             ; 8DDF
B083_8DE1:
    .addr B083_8934             ; 8DE1
    .addr B083_895E             ; 8DE3
    .addr B083_89C4             ; 8DE5
    .addr RunFlowCommand        ; 8DE7
B083_8DE9:
; data region $106DE9-$106E06 (table): note period table: $871E reads it at $8DE9 (note*2 - transpose + 24) and $8783 at $8E01 (note*2 + transpose 0-24)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B083_8E01:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
; data region $106E21-$106E30 (table): note period table: $871E reads it at $8DE9 (note*2 - transpose + 24) and $8783 at $8E01 (note*2 + transpose 0-24)
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B083_8E31:
; data region $106E31-$106E44 (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $00,$05
    .addr B083_907F             ; 8E33
B083_8E35:
    .byte $00,$05
    .addr B083_907F             ; 8E37
B083_8E39:
    .byte $00,$05
    .addr B083_9085             ; 8E3B
B083_8E3D:
    .byte $00,$05
    .addr B083_9092             ; 8E3F
B083_8E41:
    .byte $00,$05
    .addr B083_9092             ; 8E43
B083_8E45:
; data region $106E45-$106EA6 (table): volume envelope pointer table, 49 words up to the first envelope, read at $824E with the envelope number from a $Dx command
    .addr B083_8EA7             ; 8E45
    .addr B083_8EAD             ; 8E47
    .addr B083_8EB3             ; 8E49
    .addr B083_8EB9             ; 8E4B
    .addr B083_8EBF             ; 8E4D
    .addr B083_8EC6             ; 8E4F
    .addr B083_8ECC             ; 8E51
    .addr B083_8ED2             ; 8E53
    .addr B083_8ED8             ; 8E55
    .addr B083_8EDF             ; 8E57
    .addr B083_8EE3             ; 8E59
    .addr B083_8EE9             ; 8E5B
    .addr B083_8EEF             ; 8E5D
    .addr B083_8EF9             ; 8E5F
    .addr B083_8EFF             ; 8E61
    .addr B083_8F05             ; 8E63
    .addr B083_8F0A             ; 8E65
    .addr B083_8F11             ; 8E67
    .addr B083_8F18             ; 8E69
    .addr B083_8F1E             ; 8E6B
    .addr B083_8F23             ; 8E6D
    .addr B083_8F29             ; 8E6F
    .addr B083_8F30             ; 8E71
    .addr B083_8F36             ; 8E73
    .addr B083_8F3D             ; 8E75
    .addr B083_8F43             ; 8E77
    .addr B083_8F4C             ; 8E79
    .addr B083_8F51             ; 8E7B
    .addr B083_8F58             ; 8E7D
    .addr B083_8F5E             ; 8E7F
    .addr B083_8F65             ; 8E81
    .addr B083_8F6B             ; 8E83
    .addr B083_8F71             ; 8E85
    .addr B083_8F7A             ; 8E87
    .addr B083_8F82             ; 8E89
    .addr B083_8F88             ; 8E8B
    .addr B083_8F8D             ; 8E8D
    .addr B083_8F93             ; 8E8F
    .addr B083_8F9A             ; 8E91
    .addr B083_8FA1             ; 8E93
    .addr B083_8FA7             ; 8E95
    .addr B083_8FAE             ; 8E97
    .addr B083_8FBD             ; 8E99
    .addr B083_8FCC             ; 8E9B
    .addr B083_8FDB             ; 8E9D
    .addr B083_8FEA             ; 8E9F
    .addr B083_8FEF             ; 8EA1
    .addr B083_8FF0             ; 8EA3
    .addr B083_9000             ; 8EA5
B083_8EA7:
; data region $106EA7-$10700E (table): volume envelopes (each runs to $FF, or to $FE and its repeat count) pointed to by the 49 entries of the table at $8E45, read by StepVolumeEnvelope $8249
    .byte $14,$25,$34,$30,$11,$FF
B083_8EAD:
    .byte $16,$25,$34,$30,$11,$FF
B083_8EB3:
    .byte $15,$16,$15,$14,$13,$FF
B083_8EB9:
    .byte $14,$25,$34,$43,$52,$FF
B083_8EBF:
    .byte $18,$17,$16,$15,$14,$13,$FF
B083_8EC6:
    .byte $14,$25,$36,$35,$34,$FF
B083_8ECC:
    .byte $17,$28,$37,$30,$12,$FF
B083_8ED2:
    .byte $17,$16,$15,$14,$13,$FF
B083_8ED8:
    .byte $14,$15,$16,$15,$14,$13,$FF
B083_8EDF:
    .byte $16,$25,$34,$FF
B083_8EE3:
    .byte $16,$15,$34,$43,$52,$FF
B083_8EE9:
    .byte $14,$14,$34,$43,$52,$FF
B083_8EEF:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B083_8EF9:
    .byte $16,$15,$34,$43,$52,$FF
B083_8EFF:
    .byte $1A,$24,$23,$12,$11,$FF
B083_8F05:
    .byte $19,$25,$34,$43,$FF
B083_8F0A:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B083_8F11:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B083_8F18:
    .byte $16,$15,$24,$33,$43,$FF
B083_8F1E:
    .byte $17,$15,$14,$43,$FF
B083_8F23:
    .byte $1B,$16,$25,$34,$43,$FF
B083_8F29:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B083_8F30:
    .byte $19,$16,$25,$34,$43,$FF
B083_8F36:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B083_8F3D:
    .byte $16,$16,$15,$14,$13,$FF
B083_8F43:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B083_8F4C:
    .byte $18,$35,$24,$13,$FF
B083_8F51:
    .byte $17,$16,$35,$34,$33,$12,$FF
B083_8F58:
    .byte $15,$16,$15,$14,$13,$FF
B083_8F5E:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B083_8F65:
    .byte $1A,$18,$17,$16,$15,$FF
B083_8F6B:
    .byte $18,$16,$25,$34,$43,$FF
B083_8F71:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B083_8F7A:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B083_8F82:
    .byte $16,$15,$24,$33,$42,$FF
B083_8F88:
    .byte $14,$25,$34,$43,$FF
B083_8F8D:
    .byte $15,$27,$16,$15,$14,$FF
B083_8F93:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B083_8F9A:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B083_8FA1:
    .byte $14,$16,$15,$14,$13,$FF
B083_8FA7:
    .byte $14,$14,$35,$44,$53,$42,$FF
B083_8FAE:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B083_8FBD:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B083_8FCC:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B083_8FDB:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B083_8FEA:
    .byte $FB,$10,$17,$FE,$FF
B083_8FEF:
    .byte $FF
B083_8FF0:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B083_9000:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B083_900F:
; data region $10700F-$10707E (table): DMC sample table, 28 entries of 4 bytes for $4010-$4013, read at $8578; index = noise note + $0CD6 (3, $0F or $1B), up to $26
    .byte $0F
B083_9010:
    .byte $00
B083_9011:
    .byte $05
B083_9012:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B083_907F:
; data region $10707F-$10709B (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $01,$45,$24,$21,$11,$FF
B083_9085:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B083_9092:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B083_909C:
    .byte $28,$29,$2A,$2B,$2C
; data region $1070A1-$1070CB (table): sound request table, 48 bytes up to the pointer table, read at $8CF3 with the request number ($0D1F)
    .byte $2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06,$07,$08,$09,$0A
    .byte $0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A
    .byte $1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B083_90CC:
; data region $1070CC-$1070D7 (table): sound pointer table, $37 words (CMP #$37 at $8048), read at $8062
    .byte $00,$00
    .addr B083_8E31             ; 90CE
    .addr B083_8E35             ; 90D0
    .addr B083_8E39             ; 90D2
    .addr B083_8E3D             ; 90D4
    .addr B083_8E41             ; 90D6
    .addr B083_9C50             ; 90D8
    .addr B083_9C75             ; 90DA
    .addr B083_9C8D             ; 90DC
    .addr B083_9CA5             ; 90DE
    .addr B083_9CC4             ; 90E0
    .addr B083_9CD2             ; 90E2
    .addr B083_9CDC             ; 90E4
    .addr B083_9CF1             ; 90E6
    .addr B083_9D0F             ; 90E8
    .addr B083_9D28             ; 90EA
    .addr B083_9D3E             ; 90EC
; data region $1070EE-$107139 (table): sound pointer table, $37 words (CMP #$37 at $8048), read at $8062
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr B083_9220             ; 911C
    .addr B083_9220             ; 911E
    .addr B083_9465             ; 9120
    .addr B083_970F             ; 9122
    .addr B083_995B             ; 9124
    .byte $01,$00,$30,$91,$01,$86,$91,$02,$D6,$91,$E9,$30,$EA,$04,$D7,$B6
    .byte $17,$72,$E3,$01
; data region $10713A-$10721F (unused): bank 083 $913A-$921F: rest of the unpointed song header $9126 and its streams (no pointer to $9126 in the sound pointer table $90CC or elsewhere): ch0 stream $9130 (loop $FE $FF $9130, $FD at $9185), ch1 $9186 (loop, $FD at $91D5) and a third stream $91D6 (loop $FE $FF $91D6, $FD at $921F) that the header's count byte 1 leaves out; with ptab entry $28 patched to $9126 the driver reads $9126-$912C and $9130-$91D4, and with the channel-0 pointer of $9220 patched to $91D6 it reads $91D6-$921E
    .byte $21,$41,$51,$50,$40,$30,$23,$C0,$21,$41,$51,$91,$90,$80,$70,$53
    .byte $50,$41,$51,$71,$B7,$71,$93,$93,$93,$93,$90,$70,$50,$40,$20,$00
    .byte $E4,$B0,$90,$E3,$90,$71,$51,$41,$20,$E4,$B0,$E3,$40,$40,$70,$00
    .byte $40,$40,$70,$00,$50,$50,$90,$20,$70,$70,$B0,$B0,$71,$51,$21,$E4
    .byte $B0,$71,$51,$21,$71,$E3,$0F,$FE,$FF,$30,$91,$FD,$EA,$04,$D7,$B6
    .byte $17,$72,$E4,$01,$71,$01,$71,$21,$91,$21,$91,$21,$91,$21,$51,$21
    .byte $91,$21,$91,$41,$51,$71,$B1,$41,$51,$71,$B1,$91,$01,$91,$01,$91
    .byte $01,$91,$01,$01,$41,$91,$E3,$01,$E4,$01,$41,$91,$E3,$01,$E4,$41
    .byte $41,$71,$71,$51,$51,$91,$91,$21,$21,$71,$71,$21,$71,$21,$71,$01
    .byte $71,$41,$71,$01,$71,$41,$71,$FE,$FF,$86,$91,$FD,$EA,$04,$D7,$03
    .byte $E3,$01,$C1,$41,$C1,$21,$C1,$91,$C1,$21,$C1,$21,$C1,$51,$C1,$21
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41
    .byte $C1,$01,$C1,$41,$C1,$01,$C1,$C1,$41,$41,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$21,$C1,$C1,$21,$01,$C1,$01,$C1,$01,$C1,$C1
    .byte $01,$FE,$FF,$D6,$91,$FD
B083_9220:
    .byte $02,$00
    .addr B083_922A             ; 9222
    .byte $01
    .addr B083_92F2             ; 9225
    .byte $02
    .addr B083_93BB             ; 9228
B083_922A:
    .byte $FF
B083_922B:
; data region $10722B-$1072F1 (unused): bank 083 $922B-$92F1: channel-0 (square 1) stream of sounds $28/$29 (ending with loop $FE $FF $922B and $FD); the header $9220 points channel 0 at $922A, the $FF just before it, so the stream never plays; with that pointer patched to $922B the driver reads $922B-$92F0 and loops
    .byte $E9,$30,$EA,$04,$D5,$70,$02,$12,$E3,$01,$C1,$C1,$01,$E4,$41,$71
    .byte $91,$C1,$E3,$01,$C1,$C1,$01,$E4,$41,$81,$91,$C1,$E3,$01,$C1,$C1
    .byte $01,$E4,$41,$71,$91,$C1,$E3,$01,$C1,$C1,$01,$E4,$41,$81,$91,$C1
    .byte $E3,$01,$C1,$C1,$01,$E4,$41,$71,$91,$C1,$E3,$01,$C1,$C1,$01,$E4
    .byte $41,$81,$91,$C1,$E3,$01,$C1,$C1,$01,$E4,$41,$71,$91,$C1,$E3,$01
    .byte $C1,$C1,$01,$E4,$41,$81,$91,$C1,$E3,$21,$C1,$C1,$21,$E4,$51,$91
    .byte $E3,$21,$C1,$21,$C1,$C1,$21,$E4,$51,$91,$E3,$21,$C1,$21,$C1,$C1
    .byte $21,$E4,$51,$91,$E3,$21,$C1,$21,$C1,$C1,$21,$E4,$51,$91,$E3,$21
    .byte $C1,$E4,$B1,$C1,$20,$52,$C1,$71,$C1,$71,$B1,$C1,$20,$51,$C1,$71
    .byte $C1,$71,$B1,$C1,$20,$52,$C1,$71,$C1,$71,$B1,$C1,$20,$51,$C1,$71
    .byte $C1,$71,$B1,$C1,$20,$52,$C1,$71,$C1,$71,$B1,$C1,$20,$51,$C1,$71
    .byte $C1,$71,$B1,$C1,$20,$52,$C1,$71,$C1,$71,$B1,$C1,$20,$51,$C1,$71
    .byte $C1,$71,$FE,$FF
    .addr B083_922B             ; 92EF
    .byte $FD
B083_92F2:
    .byte $EA,$04,$D5,$B1,$17,$72,$E3,$01,$21,$41,$01,$41,$C1,$C1,$41,$01
    .byte $E4,$93,$E3,$01,$41,$43,$41,$01,$E2,$03,$E3,$41,$41,$41,$41,$41
    .byte $41,$03,$E4,$71,$41,$41,$91,$91,$41,$21,$E3,$43,$71,$91,$41,$E2
    .byte $01,$E3,$41,$43,$41,$41,$43,$41,$01,$41,$41,$E2,$01,$E3,$41,$41
    .byte $51,$71,$91,$E2,$01,$41,$01,$E3,$41,$C1,$41,$C1,$21,$93,$51,$91
    .byte $51,$21,$E4,$91,$E3,$21,$93,$E2,$21,$51,$53,$51,$51,$53,$51,$51
    .byte $53,$51,$21,$E3,$91,$51,$21,$53,$93,$E4,$B1,$E3,$21,$E4,$20,$52
    .byte $E3,$21,$E4,$71,$C1,$71,$B1,$E3,$70,$50,$E4,$20,$51,$21,$71,$E3
    .byte $21,$E4,$71,$B1,$E3,$00,$20,$E4,$20,$52,$E3,$20,$20,$E4,$71,$C1
    .byte $71,$71,$71,$20,$51,$71,$71,$C1,$71,$B1,$C1,$20,$52,$C1,$71,$C1
    .byte $71,$B1,$C1,$20,$51,$C1,$71,$C1,$71,$B1,$E3,$21,$E4,$20,$52,$C1
    .byte $71,$E3,$21,$E4,$71,$B1,$E3,$01,$E4,$20,$51,$E3,$20,$00,$E4,$71
    .byte $E3,$21,$E4,$71,$FE,$FF
    .addr B083_92F2             ; 93B8
; data region $1073BA-$1073BA (unused): bank 083 $93BA: $FD after the loop command ($FE $FF $92F2) of the channel-1 stream of sounds $28/$29; every stream in this bank ends with $FD after its $FF or $FE $FF jump, which the driver never reaches
    .byte $FD
B083_93BB:
    .byte $EA,$04,$D5,$02,$E3,$01,$C1,$01,$C1,$41,$C1,$C1,$41,$01,$01,$C1
    .byte $01,$41,$C1,$C1,$41,$41,$C1,$41,$C1,$41,$41,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$01,$01,$01,$01,$01,$C1,$C1,$41,$01,$C1,$01
    .byte $C1,$41,$41,$41,$41,$01,$C1,$C1,$01,$01,$01,$01,$C1,$41,$C1,$41
    .byte $C1,$41,$41,$41,$C1,$21,$C1,$21,$C1,$21,$21,$C1,$21,$21,$C1,$C1
    .byte $21,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$21,$C1,$21,$21,$C1,$21
    .byte $C1,$21,$C1,$C1,$21,$71,$C1,$21,$C1,$21,$C1,$21,$C1,$71,$C1,$21
    .byte $21,$71,$C1,$C1,$21,$71,$C1,$21,$C1,$71,$C1,$21,$C1,$71,$C1,$21
    .byte $C1,$71,$C1,$21,$C1,$21,$C1,$71,$C1,$21,$C1,$C1,$21,$21,$C1,$71
    .byte $C1,$21,$C1,$C1,$71,$21,$C1,$21,$C1,$71,$C1,$21,$C1,$21,$C1,$C1
    .byte $21,$21,$C1,$C1,$21,$FE,$FF
    .addr B083_93BB             ; 9462
; data region $107464-$107464 (unused): bank 083 $9464: $FD after the loop command ($FE $FF $93BB) of the channel-2 stream of sounds $28/$29, never reached by the driver
    .byte $FD
B083_9465:
    .byte $02,$00
    .addr B083_946F             ; 9467
    .byte $01
    .addr B083_955D             ; 946A
    .byte $02
    .addr B083_9665             ; 946D
B083_946F:
    .byte $FF
B083_9470:
; data region $107470-$10755C (unused): bank 083 $9470-$955C: channel-0 (square 1) stream of sound $2A (loop $FE $FF $9470, $FD at $955C); the header $9465 points channel 0 at $946F, the $FF just before it, so the stream never plays; with that pointer patched to $9470 the driver reads $9470-$955B and loops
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
    .addr B083_9470             ; 955A
    .byte $FD
B083_955D:
    .byte $EA,$03,$D5,$B1,$17,$72,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$E5,$91
    .byte $E4,$91,$91,$C1,$91,$E3,$01,$41,$91,$E4,$91,$E3,$01,$41,$E4,$41
    .byte $E5,$92,$E4,$90,$E3,$01,$E4,$91,$E5,$91,$E4,$91,$E3,$01,$21,$E5
    .byte $92,$E4,$90,$E3,$41
; data region $107592-$107663 (sound): sound data read by the driver for sound $2A* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $01,$E4,$91,$E3,$00,$20,$40,$90,$E4,$41,$E5,$92,$E4,$90,$E3,$01
    .byte $E4,$91,$E3,$41,$E2,$01,$E3,$01,$E4,$91,$E5,$92,$E4,$90,$E3,$01
    .byte $41,$E4,$91,$91,$91,$41,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$E5,$91
    .byte $E4,$91,$E3,$41,$91,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$E3,$41,$01
    .byte $21,$E4,$41,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$E5,$91,$E4,$91,$E3
    .byte $01,$C1,$E5,$92,$E4,$90,$E3,$41,$01,$01,$21,$31,$41,$E5,$92,$E4
    .byte $90,$E3,$01,$E4,$91,$E3,$21,$01,$E4,$B1,$91,$41,$91,$E3,$01,$E4
    .byte $91,$B1,$91,$B1,$41,$52,$50,$71,$81,$91,$A1,$B1,$E3,$01,$E4,$92
    .byte $90,$E3,$01,$E4,$91,$91,$41,$51,$41,$52,$50,$71,$81,$91,$A1,$B1
    .byte $E3,$01,$E4,$92,$90,$E3,$01,$E4,$91,$91,$E3,$01,$E4,$B1,$41,$52
    .byte $50,$71,$81,$91,$A1,$B1,$E3,$01,$E4,$92,$90,$E3,$01,$E4,$91,$91
    .byte $90,$B0,$E3,$00,$20,$41,$E4,$52,$50,$71,$81,$91,$A1,$B1,$E3,$01
    .byte $E4,$92,$90,$E3,$01,$E4,$91,$E3,$90,$71,$50,$70,$51,$40,$FE,$FF
    .addr B083_955D             ; 9662
; data region $107664-$107664 (unused): bank 083 $9664: $FD after the loop command ($FE $FF $955D) of the channel-1 stream of sound $2A, never reached by the driver
    .byte $FD
B083_9665:
    .byte $EA,$03,$D5,$02,$E3,$41,$41,$41,$41,$41,$C1,$01,$C1,$41,$41,$41
    .byte $41,$01,$C1,$41,$C1,$41,$C1,$01,$C1,$41,$C1,$01,$C1,$41,$C1,$01
; data region $107685-$10770D (sound): sound data read by the driver for sound $2A* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $C1,$41,$C1,$C1,$01,$41,$C1,$C1,$41,$41,$41,$C1,$41,$01,$C1,$01
    .byte $C1,$41,$C1,$41,$C1,$01,$C1,$41,$C1,$01,$C1,$41,$41,$01,$C1,$01
    .byte $01,$01,$01,$01,$01,$41,$C1,$41,$C1,$01,$C1,$41,$C1,$41,$C1,$41
    .byte $41,$01,$C1,$41,$41,$01,$C1,$C1,$41,$41,$C1,$C1,$01,$41,$41,$41
    .byte $41,$01,$01,$01,$01,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$91,$C1,$C1
    .byte $41,$41,$C1,$C1,$91,$21,$21,$41,$C1,$51,$C1,$71,$C1,$91,$C1,$C1
    .byte $41,$41,$C1,$41,$C1,$21,$21,$41,$C1,$51,$51,$71,$C1,$91,$C1,$91
    .byte $C1,$41,$C1,$41,$C1,$21,$21,$41,$41,$51,$51,$71,$71,$91,$C1,$91
    .byte $C1,$91,$C1,$C1,$41,$FE,$FF
    .addr B083_9665             ; 970C
; data region $10770E-$10770E (unused): bank 083 $970E: $FD after the loop command ($FE $FF $9665) of the channel-2 stream of sound $2A, never reached by the driver
    .byte $FD
B083_970F:
    .byte $02,$00
    .addr B083_9719             ; 9711
    .byte $01
    .addr B083_97F4             ; 9714
    .byte $02
    .addr B083_98D1             ; 9717
B083_9719:
    .byte $FF
B083_971A:
; data region $10771A-$107721 (unused): bank 083 $971A-$9721: start of the channel-0 (square 1) stream of sound $2B; the header $970F points channel 0 at $9719, the $FF just before it, so the stream never plays; with that pointer patched to $971A the driver reads $971A-$97F2 and loops (the bytes between are identified)
    .byte $E9,$30,$EA,$03,$D4,$70,$02,$12,$E4,$90,$C0,$90,$C0,$90,$C0,$90
    .byte $C0,$70,$C0,$90,$C0,$E3,$00,$C0,$E4,$90,$C0,$90,$C0,$90,$C0,$90
    .byte $C0,$90,$C0,$70,$C0,$90,$C0,$E3,$00,$C0,$E4,$90,$C0,$E3,$20,$C0
    .byte $20,$C0,$20,$C0,$20,$C0,$10,$C0,$20,$C0,$40,$C0,$20,$C0,$20,$C0
    .byte $20,$C0,$20,$C0,$20,$C0,$10,$C0,$20,$C0,$40,$C0,$20,$C0,$50,$C0
    .byte $50,$C0,$50,$C0,$50,$C0,$50,$C0,$70,$C0,$80,$C0,$70,$C0,$50,$C0
    .byte $50,$C0,$50,$C0,$50,$C0,$50,$C0,$70,$C0,$80,$C0,$70,$C0,$60,$C0
    .byte $60,$C0,$60,$C0,$60,$C0,$60,$C0,$70,$C0,$90,$C0,$70,$C0,$60,$C0
    .byte $60,$C0,$60,$C0,$60,$C0,$60,$C0,$70,$C0,$90,$C0,$70,$C0
; data region $1077A8-$1077F3 (unused): bank 083 $97A8-$97F3: rest of the channel-0 stream of sound $2B (see $10771A; ends with loop $FE $FF $971A and $FD at $97F3)
    .byte $41,$E2,$43,$E3,$B1,$41,$E2,$23,$01,$E3,$41,$B3,$91,$81,$51,$43
    .byte $41,$E2,$43,$E3,$B1,$41,$E2,$23,$01,$E3,$97,$41,$41,$41,$41,$21
    .byte $01,$E4,$91,$C1,$E3,$21,$01,$E4,$91,$C1,$E3,$21,$01,$E4,$91,$C1
    .byte $E3,$21,$01,$E4,$91,$41,$E3,$51,$41,$21,$C1,$51,$41,$21,$C1,$71
    .byte $51,$41,$C1,$71,$51,$41,$C1,$FE,$FF
    .addr B083_971A             ; 97F1
    .byte $FD
B083_97F4:
    .byte $EA,$03,$D4,$B1,$17,$72,$E4,$90,$C0,$90,$C0,$90,$C0,$90,$C0,$70
    .byte $C0,$90,$C0,$E3,$00,$C0,$E4,$90,$C0,$90,$C0,$90,$C0,$90,$C0,$90
    .byte $C0,$70,$C0,$90,$C0,$E3,$00,$C0,$E4,$90,$C0,$E3,$20,$C0,$20,$C0
    .byte $20,$C0,$20,$C0,$10,$C0,$20,$C0,$40,$C0,$20,$C0,$20,$C0,$20,$C0
    .byte $20,$C0,$20,$C0,$10,$C0,$20,$C0,$40,$C0,$20,$C0,$50,$C0
; data region $107842-$1078CF (sound): sound data read by the driver for sound $2B* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $50,$C0,$50,$C0,$50,$C0,$50,$C0,$70,$C0,$80,$C0,$70,$C0,$50,$C0
    .byte $50,$C0,$50,$C0,$50,$C0,$50,$C0,$70,$C0,$80,$C0,$70,$C0,$60,$C0
    .byte $60,$C0,$60,$C0,$60,$C0,$60,$C0,$70,$C0,$90,$C0,$70,$C0,$60,$C0
    .byte $60,$C0,$60,$C0,$60,$C0,$60,$C0,$70,$C0,$90,$C0,$70,$C0,$E4,$41
    .byte $71,$B1,$71,$41,$71,$B1,$71,$41,$71,$B1,$41,$E3,$41,$21,$01,$E4
    .byte $B1,$E3,$41,$71,$B1,$71,$41,$71,$B1,$71,$91,$41,$01,$E4,$91,$41
    .byte $91,$E3,$01,$41,$21,$01,$E4,$91,$C1,$91,$E3,$01,$21,$C1,$E4,$91
    .byte $E3,$01,$21,$C1,$21,$01,$E4,$91,$41,$E3,$21,$41,$51,$C1,$21,$41
    .byte $51,$C1,$41,$51,$71,$C1,$41,$51,$71,$C1,$FE,$FF
    .addr B083_97F4             ; 98CE
; data region $1078D0-$1078D0 (unused): bank 083 $98D0: $FD after the loop command ($FE $FF $97F4) of the channel-1 stream of sound $2B, never reached by the driver
    .byte $FD
B083_98D1:
    .byte $EA,$03,$D4,$02,$E3,$91,$C1,$C1,$91,$41,$C1,$C1,$91,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$91,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$41,$C1,$C1,$41,$21
; data region $1078F7-$107959 (sound): sound data read by the driver for sound $2B* (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$21,$C1,$C1,$21,$21,$21,$41,$41,$61
    .byte $C1,$61,$C1,$61,$C1,$61,$61,$61,$C1,$61,$C1,$61,$C1,$61,$61,$41
    .byte $C1,$41,$C1,$41,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41
    .byte $C1,$41,$C1,$41,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21
    .byte $C1,$41,$C1,$21,$C1,$41,$C1,$21,$C1,$41,$C1,$21,$C1,$C1,$41,$41
    .byte $C1,$41,$C1,$41,$C1,$41,$41,$41,$C1,$71,$C1,$41,$C1,$C1,$41,$FE
    .byte $FF
    .addr B083_98D1             ; 9958
; data region $10795A-$10795A (unused): bank 083 $995A: $FD after the loop command ($FE $FF $98D1) of the channel-2 stream of sound $2B, never reached by the driver
    .byte $FD
B083_995B:
    .byte $02,$00
    .addr B083_9965             ; 995D
    .byte $01
    .addr B083_9A57             ; 9960
    .byte $02
    .addr B083_9B56             ; 9963
B083_9965:
    .byte $FF
B083_9966:
; data region $107966-$1079A1 (unused): bank 083 $9966-$99A1: start of the channel-0 (square 1) stream of sound $2C; the header $995B points channel 0 at $9965, the $FF just before it, so the stream never plays; with that pointer patched to $9966 the driver reads $9966-$9A55 and loops (the bytes between are identified)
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
; data region $107A54-$107A56 (unused): bank 083 $9A54-$9A56: end of the channel-0 stream of sound $2C (the loop address of $FE $FF $9966 and the $FD after it)
    .addr B083_9966             ; 9A54
    .byte $FD
B083_9A57:
    .byte $EA,$03,$D4,$B1,$17,$72,$E4,$41,$91,$41,$91,$41,$C1,$41,$C1,$41
    .byte $81,$41,$81,$80,$B0,$81,$40,$80,$41,$41,$91,$C1,$41,$C1,$91,$C1
    .byte $41,$E3,$81,$41,$C3,$C1,$E4,$91,$C1,$41,$21
; data region $107A82-$107B54 (sound): sound data read by the driver for sound $2C (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $51,$21,$51,$21,$51,$21,$51,$C1,$41,$C1,$41,$41,$C1,$C1,$41,$21
    .byte $51,$91,$51,$21,$51,$91,$51,$41,$C1,$41,$C1,$21,$C1,$41,$C1,$92
    .byte $40,$91,$C1,$C1,$41,$91,$41,$92,$40,$91,$C1,$C1,$41,$91,$41,$41
    .byte $C1,$41,$C1,$C1,$41,$C1,$41,$21,$C1,$21,$51,$C1,$21,$C1,$51,$21
    .byte $C1,$C1,$51,$21,$C1,$C1,$51,$41,$C1,$41,$71,$41,$C1,$C1,$71,$41
    .byte $C1,$41,$C1,$41,$C1,$C1,$71,$91,$91,$91,$C1,$91,$91,$C1,$91,$91
    .byte $C1,$91,$C1,$91,$C1,$91,$91,$41,$C1,$91,$C1,$41,$C1,$C1,$91,$41
    .byte $C1,$41,$C1,$C1,$41,$C1,$91,$92,$40,$91,$C1,$C1,$41,$91,$41,$92
    .byte $40,$91,$C1,$C1,$41,$91,$41,$41,$C1,$41,$C1,$C1,$41,$C1,$41,$21
    .byte $C1,$21,$51,$C1,$21,$C1,$51,$21,$C1,$C1,$51,$21,$C1,$C1,$51,$41
    .byte $C1,$41,$71,$41,$C1,$C1,$71,$41,$C1,$41,$C1,$41,$C1,$C1,$71,$91
    .byte $91,$91,$C1,$91,$91,$C1,$91,$91,$C1,$91,$C1,$91,$C1,$91,$91,$41
    .byte $C1,$91,$C1,$41,$C1,$C1,$91,$41,$C1,$41,$C1,$C1,$41,$C1,$91,$FE
    .byte $FF
    .addr B083_9A57             ; 9B53
; data region $107B55-$107B55 (unused): bank 083 $9B55: $FD after the loop command ($FE $FF $9A57) of the channel-1 stream of sound $2C, never reached by the driver
    .byte $FD
B083_9B56:
    .byte $EA,$03,$D4,$02,$E3,$41,$C1,$41,$C1,$C1,$41,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$91,$C1,$41,$C1,$91,$C1,$41,$C1,$41
    .byte $C1,$91,$C1,$C1,$41,$21
; data region $107B7C-$107C4E (sound): sound data read by the driver for sound $2C (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $C1,$21,$C1,$21,$C1,$C1,$51,$41,$C1,$41,$41,$41,$C1,$C1,$41,$21
    .byte $C1,$21,$21,$21,$C1,$21,$21,$41,$C1,$41,$C1,$C1,$21,$C1,$41,$41
    .byte $C1,$41,$C1,$41,$C1,$91,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41
    .byte $C1,$41,$41,$41,$C1,$41,$41,$21,$C1,$C1,$21,$21,$C1,$C1,$21,$21
    .byte $C1,$C1,$21,$21,$21,$21,$21,$41,$C1,$41,$41,$41,$C1,$41,$41,$41
    .byte $41,$C1,$41,$41,$41,$C1,$41,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41
    .byte $C1,$C1,$41,$41,$C1,$C1,$41,$41,$C1,$41,$41,$41,$C1,$41,$41,$41
    .byte $C1,$41,$C1,$41,$C1,$C1,$41,$41,$C1,$C1,$91,$41,$C1,$C1,$91,$41
    .byte $41,$91,$C1,$41,$41,$91,$C1,$41,$41,$91,$C1,$41,$41,$91,$C1,$21
    .byte $C1,$21,$C1,$51,$C1,$21,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$C1,$41
    .byte $C1,$41,$C1,$71,$C1,$41,$C1,$41,$C1,$41,$C1,$71,$C1,$41,$41,$41
    .byte $C1,$41,$C1,$91,$C1,$41,$C1,$41,$C1,$41,$C1,$91,$C1,$C1,$91,$41
    .byte $C1,$41,$C1,$C1,$91,$C1,$41,$41,$C1,$41,$C1,$41,$41,$41,$41,$FE
    .byte $FF
    .addr B083_9B56             ; 9C4D
; data region $107C4F-$107C4F (unused): bank 083 $9C4F: $FD after the loop command ($FE $FF $9B56) of the channel-2 stream of sound $2C, never reached by the driver
    .byte $FD
B083_9C50:
    .byte $00,$05
    .addr B083_9C54             ; 9C52
B083_9C54:
    .byte $01,$FB,$EE,$EF,$FE,$02,$01,$EF,$F8,$EF,$F8,$EF,$EC,$EB,$EB,$EB
    .byte $EB,$02,$DB,$CD,$BC,$AB,$9B,$BB,$7B,$6B,$03,$5B,$4B,$3C,$2C,$1B
    .byte $FF
B083_9C75:
    .byte $00,$04
    .addr B083_9C79             ; 9C77
B083_9C79:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B083_9C8D:
    .byte $00,$04
    .addr B083_9C91             ; 9C8F
B083_9C91:
    .byte $08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B083_9CA5:
    .byte $00,$04
    .addr B083_9CA9             ; 9CA7
B083_9CA9:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B083_9CC4:
    .byte $00,$04
    .addr B083_9CC8             ; 9CC6
B083_9CC8:
    .byte $08,$50,$8B,$00,$00,$51,$05,$60,$52,$FF
B083_9CD2:
    .byte $00,$04
    .addr B083_9CD6             ; 9CD4
B083_9CD6:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B083_9CDC:
    .byte $00,$04
    .addr B083_9CE0             ; 9CDE
B083_9CE0:
    .byte $03,$33,$83,$64,$33,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$00
    .byte $FF
B083_9CF1:
    .byte $01,$04
    .addr B083_9CF8             ; 9CF3
    .byte $05
    .addr B083_9D09             ; 9CF6
B083_9CF8:
    .byte $01,$30,$88,$40,$F0,$00,$00,$00,$00,$01,$F0,$88,$20,$0A,$10,$0B
    .byte $FF
B083_9D09:
    .byte $01,$AC,$00,$03,$32,$FF
B083_9D0F:
    .byte $01,$04
    .addr B083_9D16             ; 9D11
    .byte $05
    .addr B083_9D22             ; 9D14
B083_9D16:
    .byte $01,$70,$A2,$F3,$BA,$83,$97,$53,$37,$23,$17,$FF
B083_9D22:
    .byte $01,$AC,$00,$03,$32,$FF
B083_9D28:
    .byte $00,$05
    .addr B083_9D2C             ; 9D2A
B083_9D2C:
    .byte $01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD,$BC,$EF,$EF,$EE
    .byte $EF,$FF
B083_9D3E:
    .byte $00,$05
    .addr B083_9D42             ; 9D40
B083_9D42:
    .byte $02,$8E,$7E,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
