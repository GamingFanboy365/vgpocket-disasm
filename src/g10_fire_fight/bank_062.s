; Fire Fight -- bank $062, file $0C4000-$0C5FFF, CPU $8000-$9FFF
; code 3396 bytes, CPU data 859, graphics 0, untouched 5471
.segment "BANK_062"

; data region $0C4000-$0C4000 (unused): bank number byte $04 (twice the bank's place in the program block: $02 at $061:$8000, $06 at $063:$A000, $3C at $07E:$C000, $3E at $07F:$E000); the sound code in this bank starts at $8001 and no code reads $8000 (no operand or word for it in banks 060-07F; the immediate pairs that give $8000 are spawn coordinates and register values)
    .byte $04
StopAllSoundChannels:
; clears the six channel flags, then SilenceApu
    LDA #$00                    ; 8001
    STX SndPtr                  ; 8003
    TAX                         ; 8005
B062_8006:
    STA SndChanSound,X          ; 8006
    INX                         ; 8009
    CPX #$06                    ; 800A
    BCC B062_8006               ; 800C
    STA SndFrameDivider         ; 800E
    LDX SndPtr                  ; 8011
SilenceApu:
; SND_CHN, triangle off, volume $30 on the squares and noise, sweep $7F
    LDA #$0B                    ; 8013
    STA SND_CHN                 ; 8015
    LDA #$00                    ; 8018
    STA TRI_LINEAR              ; 801A
    LDA #$0F                    ; 801D
    STA SND_CHN                 ; 801F
    LDA #$30                    ; 8022
    STA SQ1_VOL                 ; 8024
    JSR SoundDelay              ; 8027
    STA SQ2_VOL                 ; 802A
    JSR SoundDelay              ; 802D
    STA NOISE_VOL               ; 8030
    JSR SoundDelay              ; 8033
    LDA #$7F                    ; 8036
    JSR SoundDelay              ; 8038
    STA SQ1_SWEEP               ; 803B
    JSR SoundDelay              ; 803E
    STA SQ2_SWEEP               ; 8041
    RTS                         ; 8044
PlaySound:
; A = sound number; numbers from $37 take another path
    STA SndCurSound             ; 8045
    CMP #$37                    ; 8048
    BCC B062_804F               ; 804A
    JMP PlayDmcSample           ; 804C
B062_804F:
    CMP #$28                    ; 804F
    BCC B062_8056               ; 8051
    JSR StopAllSoundChannels    ; 8053
B062_8056:
    JMP StartSoundTracks        ; 8056
StartSoundTracks:
; sound $0E70 through the table $90CC: its header gives the channels to start (PlaySound runs into it through a JMP to the next address, $8056)
    STX SndScratch              ; 8059
    STY SndScratch+1            ; 805B
    LDA SndCurSound             ; 805D
    ASL A                       ; 8060
    TAY                         ; 8061
    LDA B062_90CC,Y             ; 8062
    STA SndHeaderPtr            ; 8065
    INY                         ; 8067
    LDA B062_90CC,Y             ; 8068
    STA SndHeaderPtr+1          ; 806B
    LDY #$00                    ; 806D
    LDA (SndHeaderPtr),Y        ; 806F
    STA SndTrackCount           ; 8071
B062_8073:
    INY                         ; 8073
    LDA (SndHeaderPtr),Y        ; 8074
    TAX                         ; 8076
    LDA SndCurSound             ; 8077
    CMP SndChanSound,X          ; 807A
    BCS B062_8084               ; 807D
    INY                         ; 807F
    INY                         ; 8080
    JMP B062_80EA               ; 8081
B062_8084:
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
    BEQ B062_80CE               ; 80A0
    LDA #$F8                    ; 80A2
    STA SndPeriodHiLast,X       ; 80A4
    CPX #$05                    ; 80A7
    BEQ B062_80CE               ; 80A9
    LDA #$00                    ; 80AB
    STA SndChanMode,X           ; 80AD
    STA SndVolumeLimit,X        ; 80B0
    STA SndPeriodOffset,X       ; 80B3
    CPX #$04                    ; 80B6
    BEQ B062_80CE               ; 80B8
    STA SndTranspose,X          ; 80BA
    CPX #$02                    ; 80BD
    BEQ B062_80CE               ; 80BF
    STA SndAltDuty,X            ; 80C1
    LDA #$01                    ; 80C4
    STA SndPitchEnvDelay,X      ; 80C6
    LDA #$80                    ; 80C9
    STA SndEchoMode,X           ; 80CB
B062_80CE:
    STY SndPtr                  ; 80CE
    LDY #$00                    ; 80D0
    LDA (SndTrackPtr),Y         ; 80D2
    INY                         ; 80D4
    CMP #$10                    ; 80D5
    BCC B062_80DE               ; 80D7
    CPX #$04                    ; 80D9
    BEQ B062_80DE               ; 80DB
    DEY                         ; 80DD
B062_80DE:
    TYA                         ; 80DE
    STA SndChanFlags,X          ; 80DF
    LDY SndPtr                  ; 80E2
    LDA SndCurSound             ; 80E4
    STA SndChanSound,X          ; 80E7
B062_80EA:
    DEC SndTrackCount           ; 80EA
    BMI B062_80F1               ; 80EC
    JMP B062_8073               ; 80EE
B062_80F1:
    LDX SndScratch              ; 80F1
    LDY SndScratch+1            ; 80F3
    RTS                         ; 80F5
; data region $0C40F6-$0C410C (unused): bank 062 $80F6-$810C: never-run sound driver routine $80F6 (the mute/unmute step: STA $0E6F, CMP #$00, BEQ $8100, JMP $8013; $8100 LDA $0E1D, BNE $8111, LDA $0E19, BEQ $8111, LDX #$00 and the opcode of LDY #$00 at $810C; its end, JSR $811C / RTS, is noted at $810D); its only caller is JSR $80F6 at $8160 inside the never-run code $8142-$8162 (noted at $8142, which nothing reaches): no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 060-07F gives $80F6 anywhere else and no branch targets it (the pair at $8161 is that JSR operand; the byte pair $F6,$80 at file $0E3908 is in bank 071, graphics fetched by the PPU); the flags are discarded reads only: $80F6 after the RTS at $80F5, $810C from the page-crossing branch at $81F0
    .byte $8D,$6F,$0E,$C9,$00,$F0,$03,$4C,$13,$80,$AD,$1D,$0E,$D0,$0C,$AD
    .byte $19,$0E,$F0,$07,$A2,$00,$A0
; data region $0C410D-$0C4111 (unused): never-run code inside a routine whose bytes before $810D are identified: (operand of LDY #$00), JSR $811C, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives an address in it, and no decoded code branches into it
    .byte $00,$20,$1C,$81,$60
B062_8112:
    LDA #$30                    ; 8112
    STA SQ1_VOL,X               ; 8114
    JSR SoundDelay              ; 8117
    BNE B062_812E               ; 811A
RestoreChannelRegisters:
; unless the channel is held ($0E25 & $41, $0E7B): WriteChannelVolume, then the saved period $0EBB/$0E67 back to $4002/$4003,Y
    LDA SndChanFlags,X          ; 811C
    AND #$41                    ; 811F
    ORA SndMuteFlag             ; 8121
    BNE B062_8112               ; 8124
    LDA SndChanVolume,X         ; 8126
    JSR WriteChannelVolume      ; 8129
    LDX #$00                    ; 812C
B062_812E:
    LDA SndPeriodLoLast,X       ; 812E
    STA SQ1_LO,Y                ; 8131
    JSR SoundDelay              ; 8134
    LDA SndPeriodHiLast,X       ; 8137
    ORA #$08                    ; 813A
    STA SQ1_HI,Y                ; 813C
    JMP SoundDelay              ; 813F
; data region $0C4142-$0C4162 (unused): never-run code from $8142 (after the JMP at $813F): LDA $0E7C, BEQ $8158, INC $0E82, LDA $0E82, CMP $0E7C, BNE $8158, LDA #$00, STA $0E82, RTS, LDA $0E12, CMP $0E7B, BEQ $8163, JSR $80F6 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives its entry points $8142, $8158 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $AD,$7C,$0E,$F0,$11,$EE,$82,$0E,$AD,$82,$0E,$CD,$7C,$0E,$D0,$06
    .byte $A9,$00,$8D,$82,$0E,$60,$AD,$12,$0E,$CD,$7B,$0E,$F0,$03,$20,$F6
    .byte $80
UpdateSoundChannels:
; for each of the six channels whose flag is set: UpdateSoundChannel
    LDX #$00                    ; 8163
    LDY #$00                    ; 8165
B062_8167:
    STX SndCurChannel           ; 8167
    STY SndCurRegOffset         ; 816A
    LDA SndChanSound,X          ; 816D
    BEQ B062_8175               ; 8170
    JSR UpdateSoundChannel      ; 8172
B062_8175:
    INX                         ; 8175
    CPX #$06                    ; 8176
    BEQ B062_8181               ; 8178
    LDA B062_8DC7,X             ; 817A
    TAY                         ; 817D
    JMP B062_8167               ; 817E
B062_8181:
    RTS                         ; 8181
UpdateSoundChannel:
; one channel of the sound driver
    JSR SelectSoundStubY        ; 8182
    LDA SndMuteFlag             ; 8185
    BEQ B062_8191               ; 8188
    LDA SndChanSound,X          ; 818A
    CMP #$27                    ; 818D
    BNE B062_8181               ; 818F
B062_8191:
    DEC SndNoteTimer,X          ; 8191
    BNE B062_81A8               ; 8194
    LDY #$00                    ; 8196
    LDA SndStreamLo,X           ; 8198
    STA SndStreamPtr            ; 819B
    LDA SndStreamHi,X           ; 819D
    STA SndStreamPtr+1          ; 81A0
    LDA SndChanFlags,X          ; 81A2
    JMP RunSoundStream          ; 81A5
B062_81A8:
    CPX #$02                    ; 81A8
    BEQ B062_821D               ; 81AA
    BCS B062_8181               ; 81AC
    LDA SndChanFlags,X          ; 81AE
    AND #$41                    ; 81B1
    BNE B062_8181               ; 81B3
    LDA SndEchoMode,X           ; 81B5
    BMI B062_81DE               ; 81B8
    LDA SndChanTempo,X          ; 81BA
    STA SndPtr                  ; 81BD
    LDA SndEchoMode,X           ; 81BF
    AND #$10                    ; 81C2
    BEQ B062_81CB               ; 81C4
    LDA SndPtr                  ; 81C6
    ASL A                       ; 81C8
    STA SndPtr                  ; 81C9
B062_81CB:
    LDA SndNoteTimer,X          ; 81CB
B062_81CE:
    SEC                         ; 81CE
    SBC SndPtr                  ; 81CF
    BEQ B062_820D               ; 81D1
    BCS B062_81CE               ; 81D3
B062_81D5:
    LDA SndChanFlags,X          ; 81D5
    AND #$06                    ; 81D8
    CMP #$06                    ; 81DA
    BEQ B062_81ED               ; 81DC
B062_81DE:
    LDA SndChanMode,X           ; 81DE
    AND #$10                    ; 81E1
    BEQ B062_81ED               ; 81E3
    DEC SndPitchEnvDelay,X      ; 81E5
    BNE B062_81ED               ; 81E8
    INC SndPitchEnvDelay,X      ; 81EA
B062_81ED:
    DEC SndVolEnvDelay,X        ; 81ED
    BNE B062_820C               ; 81F0
    INC SndVolEnvDelay,X        ; 81F2
    JSR CheckNoteRelease        ; 81F5
    LDA SndChanFlags,X          ; 81F8
    AND #$06                    ; 81FB
    TAY                         ; 81FD
    LDA B062_8DCD,Y             ; 81FE
    STA SndPtr                  ; 8201
    INY                         ; 8203
    LDA B062_8DCD,Y             ; 8204
    STA SndPtr+1                ; 8207
    JMP (SndPtr)                ; 8209
B062_820C:
    RTS                         ; 820C
B062_820D:
    LDA SndNotePeriodLo,X       ; 820D
    STA SndPeriod               ; 8210
    LDA SndNotePeriodHi,X       ; 8212
    STA SndPeriod+1             ; 8215
    JSR StorePeriodHistory      ; 8217
    JMP B062_81D5               ; 821A
B062_821D:
    INC SndTriangleTick         ; 821D
    LDA SndTriangleTick         ; 8220
    AND #$40                    ; 8223
    BNE B062_8248               ; 8225
    LDA SndTriangleTick         ; 8227
    AND #$0F                    ; 822A
    BNE B062_8248               ; 822C
    LDA SndNoteLevel,X          ; 822E
    BEQ B062_8248               ; 8231
    CMP #$80                    ; 8233
    BCS B062_8248               ; 8235
    LDA SndTriLinear            ; 8237
    SEC                         ; 823A
    SBC #$40                    ; 823B
    BCC B062_8248               ; 823D
    STA SndTriLinear            ; 823F
; data region $0C4242-$0C4247 (code): sound driver code, reached from the jump tables at $8DCD, $8DD5, $8DE1, $89F3 or from decoded driver code by branches and calls
    STA TRI_LINEAR              ; 8242
    JSR SoundDelay              ; 8245
B062_8248:
    RTS                         ; 8248
StartVolumeEnvelope:
; picks the channel's envelope from a pointer table and steps it
    LDA SndVolEnvelope,X        ; 8249
    ASL A                       ; 824C
    TAY                         ; 824D
    LDA B062_8E45,Y             ; 824E
    STA SndPtr                  ; 8251
    INY                         ; 8253
    LDA B062_8E45,Y             ; 8254
    STA SndPtr+1                ; 8257
B062_8259:
    LDA SndVolEnvStep,X         ; 8259
    TAY                         ; 825C
    LDA (SndPtr),Y              ; 825D
    CMP #$FB                    ; 825F
    BCS B062_82BE               ; 8261
    CMP #$10                    ; 8263
    BCC B062_826E               ; 8265
    LSR A                       ; 8267
    LSR A                       ; 8268
    LSR A                       ; 8269
    LSR A                       ; 826A
    STA SndVolEnvDelay,X        ; 826B
B062_826E:
    INC SndVolEnvStep,X         ; 826E
    LDA (SndPtr),Y              ; 8271
    AND #$0F                    ; 8273
    BEQ SetChannelVolume        ; 8275
    SEC                         ; 8277
    SBC SndVolumeDrop,X         ; 8278
    BCC B062_8281               ; 827B
    BEQ B062_8281               ; 827D
    BNE SetChannelVolume        ; 827F
B062_8281:
    LDA #$01                    ; 8281
SetChannelVolume:
; stores A as the channel volume $0E6D,X, then WriteChannelVolume
    STA SndChanVolume,X         ; 8283
WriteChannelVolume:
; volume $0E6D,X less $0E7F,X (at least 1), ORed with duty $0E79,X, to $4000 of the channel
    ORA SndChanVolume,X         ; 8286
    BEQ B062_8293               ; 8289
    SEC                         ; 828B
    SBC SndVolumeLimit,X        ; 828C
    BCC B062_82B0               ; 828F
    BEQ B062_82B0               ; 8291
B062_8293:
    STA SndPtr                  ; 8293
    LDA SndChanMode,X           ; 8295
    AND #$20                    ; 8298
    BNE B062_82B4               ; 829A
    LDA SndPtr                  ; 829C
    ORA SndChanDuty,X           ; 829E
B062_82A1:
    JSR GetChannelApuOffset     ; 82A1
    BCS B062_82AC               ; 82A4
    STA SQ1_VOL,X               ; 82A6
    JSR SoundDelay              ; 82A9
B062_82AC:
    LDX SndCurChannel           ; 82AC
    RTS                         ; 82AF
B062_82B0:
    LDA #$01                    ; 82B0
    BNE B062_8293               ; 82B2
B062_82B4:
    LDA SndAltDuty,X            ; 82B4
    AND #$F0                    ; 82B7
    ORA SndPtr                  ; 82B9
    JMP B062_82A1               ; 82BB
B062_82BE:
    CMP #$FE                    ; 82BE
    BEQ B062_82D0               ; 82C0
    BCS B062_8343               ; 82C2
    INC SndVolEnvStep,X         ; 82C4
    LDA SndVolEnvStep,X         ; 82C7
    STA SndVolEnvLoopStep,X     ; 82CA
    JMP B062_8259               ; 82CD
B062_82D0:
    INY                         ; 82D0
    INC SndVolEnvLoopCount,X    ; 82D1
    LDA (SndPtr),Y              ; 82D4
    CMP SndVolEnvLoopCount,X    ; 82D6
    BNE B062_82EC               ; 82D9
    LDA #$00                    ; 82DB
    STA SndVolEnvLoopCount,X    ; 82DD
    STA SndVolEnvLoopStep,X     ; 82E0
    INC SndVolEnvStep,X         ; 82E3
    INC SndVolEnvStep,X         ; 82E6
    JMP B062_8259               ; 82E9
B062_82EC:
    LDA SndVolEnvLoopStep,X     ; 82EC
    STA SndVolEnvStep,X         ; 82EF
    JMP B062_8259               ; 82F2
B062_82F5:
; data region $0C42F5-$0C4308 (code): sound driver code, reached from the jump tables at $8DCD, $8DD5, $8DE1, $89F3 or from decoded driver code by branches and calls
    DEC SndVolEnvStep,X         ; 82F5
    BMI B062_8343               ; 82F8
    DEC SndChanVolume,X         ; 82FA
    BMI B062_8305               ; 82FD
    LDA SndChanVolume,X         ; 82FF
    JMP SetChannelVolume        ; 8302
B062_8305:
    INC SndChanVolume,X         ; 8305
    RTS                         ; 8308
B062_8309:
    LDA SndChanFlags,X          ; 8309
    AND #$02                    ; 830C
    BNE B062_835A               ; 830E
CheckNoteRelease:
; when the note time $0E13,X drops below the release point $0EB3,X, sets $0E25 bits 1-2
    LDA SndChanFlags,X          ; 8310
    AND #$06                    ; 8313
    CMP #$06                    ; 8315
    BEQ B062_834D               ; 8317
    LDA SndNoteTimer,X          ; 8319
    CMP SndReleaseTime,X        ; 831C
    BCS B062_834D               ; 831F
    LDA SndChanFlags,X          ; 8321
    ORA #$06                    ; 8324
    STA SndChanFlags,X          ; 8326
    LDA SndAltDuty,X            ; 8329
    AND #$0C                    ; 832C
    BNE B062_834E               ; 832E
    JMP SelectReleaseVolumeFlags; 8330
SelectReleaseVolumeFlags:
; at the release: sets $0E84 bit 5 if bit 1 of $0ECB is set
    LDA SndAltDuty,X            ; 8333
    AND #$02                    ; 8336
    BEQ B062_8342               ; 8338
    LDA SndChanMode,X           ; 833A
    ORA #$20                    ; 833D
    STA SndChanMode,X           ; 833F
B062_8342:
    RTS                         ; 8342
B062_8343:
    LDA SndChanFlags,X          ; 8343
    ORA #$04                    ; 8346
    AND #$FD                    ; 8348
    STA SndChanFlags,X          ; 834A
B062_834D:
    RTS                         ; 834D
B062_834E:
    LSR A                       ; 834E
    LSR A                       ; 834F
    STA SndPtr                  ; 8350
    JSR SelectReleaseVolumeFlags; 8352
    LDA SndPtr                  ; 8355
    JMP SetChannelVolume        ; 8357
B062_835A:
    LDA SndEchoMode,X           ; 835A
    BMI B062_8389               ; 835D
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
    BNE B062_837B               ; 8377
    ORA #$04                    ; 8379
B062_837B:
    TAY                         ; 837B
    LDA SndPeriodHistLo,Y       ; 837C
    STA SndPeriod               ; 837F
    LDA SndPeriodHistHi,Y       ; 8381
    STA SndPeriod+1             ; 8384
    JSR WritePeriodRegisters    ; 8386
B062_8389:
    LDA SndAltDuty,X            ; 8389
    AND #$0C                    ; 838C
    BNE B062_834D               ; 838E
    LDA SndVolEnvelope,X        ; 8390
    BMI B062_83BA               ; 8393
    LDA SndVolEnvStep,X         ; 8395
    BMI B062_83BA               ; 8398
    DEC SndFadeTimer,X          ; 839A
    BEQ B062_83A2               ; 839D
    JMP StartVolumeEnvelope     ; 839F
B062_83A2:
    INC SndVolumeDrop,X         ; 83A2
    LDA SndVolumeDrop,X         ; 83A5
    CMP #$10                    ; 83A8
    BCC B062_83B1               ; 83AA
    LDA #$0F                    ; 83AC
    STA SndVolumeDrop,X         ; 83AE
B062_83B1:
    LDA SndFadeRate,X           ; 83B1
    STA SndFadeTimer,X          ; 83B4
    JMP StartVolumeEnvelope     ; 83B7
B062_83BA:
    DEC SndFadeTimer,X          ; 83BA
    BNE B062_834D               ; 83BD
    LDA SndFadeRate,X           ; 83BF
    STA SndFadeTimer,X          ; 83C2
    DEC SndChanVolume,X         ; 83C5
    BMI B062_83D3               ; 83C8
    LDA #$01                    ; 83CA
    CMP SndChanVolume,X         ; 83CC
    BEQ B062_83D3               ; 83CF
    BCS B062_83D9               ; 83D1
B062_83D3:
    LDA SndChanVolume,X         ; 83D3
    JMP WriteChannelVolume      ; 83D6
B062_83D9:
    INC SndChanVolume,X         ; 83D9
    RTS                         ; 83DC
UpdatePitchEnvelope:
; sound driver: next step of the channel's pitch envelope, scaled (ScalePitchStep), added to or subtracted from the period (same code as UpdatePitchEnvelope in other games)
    LDA SndPitchEnvelope,X      ; 83DD
    ASL A                       ; 83E0
    TAY                         ; 83E1
    LDA B062_8E45,Y             ; 83E2
    STA SndPtr                  ; 83E5
    INY                         ; 83E7
    LDA B062_8E45,Y             ; 83E8
    STA SndPtr+1                ; 83EB
    LDA SndPitchEnvStep,X       ; 83ED
    TAY                         ; 83F0
    LDA (SndPtr),Y              ; 83F1
    CMP #$FB                    ; 83F3
    BCS B062_8469               ; 83F5
    CMP #$10                    ; 83F7
    BCC B062_8402               ; 83F9
    LSR A                       ; 83FB
    LSR A                       ; 83FC
    LSR A                       ; 83FD
    LSR A                       ; 83FE
    STA SndPitchEnvDelay,X      ; 83FF
B062_8402:
    INC SndPitchEnvStep,X       ; 8402
    LDA (SndPtr),Y              ; 8405
    AND #$0F                    ; 8407
    STA SndPtr                  ; 8409
    CMP #$08                    ; 840B
    BCS B062_8416               ; 840D
    JSR ScalePitchStep          ; 840F
    JSR AddPitchStep            ; 8412
    RTS                         ; 8415
B062_8416:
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
B062_842A:
    DEX                         ; 842A
    BEQ B062_8433               ; 842B
    CLC                         ; 842D
    ADC SndPtr                  ; 842E
    JMP B062_842A               ; 8430
B062_8433:
    LDX SndCurChannel           ; 8433
    STA SndPtr                  ; 8436
    RTS                         ; 8438
AddPitchStep:
; sound driver: period work bytes = the channel's base period + A (same code as AddPitchStep in other games)
    CLC                         ; 8439
    ADC SndNotePeriodLo,X       ; 843A
    STA SndPeriod               ; 843D
    BCC B062_8449               ; 843F
    LDA SndNotePeriodHi,X       ; 8441
    STA SndPeriod+1             ; 8444
    INC SndPeriod+1             ; 8446
    RTS                         ; 8448
B062_8449:
    LDA SndNotePeriodHi,X       ; 8449
    STA SndPeriod+1             ; 844C
    RTS                         ; 844E
SubtractPitchStep:
; sound driver: period work bytes = the channel's base period minus the step value (same code as SubtractPitchStep in other games)
    LDA SndNotePeriodLo,X       ; 844F
    SEC                         ; 8452
    SBC SndPtr                  ; 8453
    BCS B062_8461               ; 8455
    STA SndPeriod               ; 8457
    LDA SndNotePeriodHi,X       ; 8459
    STA SndPeriod+1             ; 845C
    DEC SndPeriod+1             ; 845E
    RTS                         ; 8460
B062_8461:
    STA SndPeriod               ; 8461
    LDA SndNotePeriodHi,X       ; 8463
    STA SndPeriod+1             ; 8466
    RTS                         ; 8468
B062_8469:
    CMP #$FE                    ; 8469
    BEQ B062_847B               ; 846B
    BCS B062_84A0               ; 846D
    INC SndPitchEnvStep,X       ; 846F
    LDA SndPitchEnvStep,X       ; 8472
    STA SndPitchEnvLoopStep,X   ; 8475
    JMP UpdatePitchEnvelope     ; 8478
B062_847B:
    INY                         ; 847B
    INC SndPitchEnvLoopCount,X  ; 847C
    LDA (SndPtr),Y              ; 847F
    CMP SndPitchEnvLoopCount,X  ; 8481
    BNE B062_8497               ; 8484
    LDA #$00                    ; 8486
    STA SndPitchEnvLoopCount,X  ; 8488
    STA SndPitchEnvLoopStep,X   ; 848B
    INC SndPitchEnvStep,X       ; 848E
    INC SndPitchEnvStep,X       ; 8491
    JMP UpdatePitchEnvelope     ; 8494
B062_8497:
    LDA SndPitchEnvLoopStep,X   ; 8497
    STA SndPitchEnvStep,X       ; 849A
    JMP UpdatePitchEnvelope     ; 849D
B062_84A0:
    LDA #$FF                    ; 84A0
    STA SndPitchEnvDelay,X      ; 84A2
    RTS                         ; 84A5
RunSoundStream:
; A = channel flags: bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0
    LSR A                       ; 84A6
    BCC ParseCommandsFormat0    ; 84A7
    JMP ParseCommandsFormat1    ; 84A9
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a table, other bytes are notes (same code as ParseCommandsFormat0 in other games)
    LDA SndCurChannel           ; 84AC
    CMP #$03                    ; 84AF
    BEQ B062_84D9               ; 84B1
    LDA (SndStreamPtr),Y        ; 84B3
    AND #$F0                    ; 84B5
    CMP #$C0                    ; 84B7
    BCS B062_84BE               ; 84B9
    JMP StartNote               ; 84BB
B062_84BE:
    AND #$30                    ; 84BE
    LSR A                       ; 84C0
    LSR A                       ; 84C1
    LSR A                       ; 84C2
    TAX                         ; 84C3
    LDA B062_8DE1,X             ; 84C4
    STA SndPtr                  ; 84C7
    INX                         ; 84C9
    LDA B062_8DE1,X             ; 84CA
    STA SndPtr+1                ; 84CD
    LDX SndCurChannel           ; 84CF
    LDA (SndStreamPtr),Y        ; 84D2
    AND #$0F                    ; 84D4
    JMP (SndPtr)                ; 84D6
B062_84D9:
    LDA (SndStreamPtr),Y        ; 84D9
    AND #$F0                    ; 84DB
    CMP #$F0                    ; 84DD
    BNE B062_84EF               ; 84DF
    LDA (SndStreamPtr),Y        ; 84E1
    AND #$0F                    ; 84E3
    CMP #$0B                    ; 84E5
    BCS B062_84EC               ; 84E7
    JMP SetNoteLengthFromStream ; 84E9
B062_84EC:
    JMP RunStreamControl        ; 84EC
B062_84EF:
    CMP #$E0                    ; 84EF
    BEQ B062_8535               ; 84F1
    CMP #$D0                    ; 84F3
    BEQ B062_84FA               ; 84F5
    JMP SetNoteLengthFromStream ; 84F7
B062_84FA:
    LDA (SndStreamPtr),Y        ; 84FA
    AND #$0F                    ; 84FC
    STA SndChanTempo,X          ; 84FE
    LDA SndChanFlags,X          ; 8501
    AND #$7F                    ; 8504
    STA SndChanFlags,X          ; 8506
    INY                         ; 8509
    JMP B062_84D9               ; 850A
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; 850D
    LSR A                       ; 850F
    .byte $4A,$4A,$4A,$C9,$0F,$D0,$06,$A9,$0F,$8D,$15,$40,$60,$C9,$0C,$D0
    .byte $01,$60,$AA,$AD,$28,$0E,$30,$38,$BD
; data region $0C4529-$0C4534 (code): sound driver code, reached from the jump tables at $8DCD, $8DD5, $8DE1, $89F3 or from decoded driver code by branches and calls
    .byte $BB,$8D,$AE,$6A,$0E,$C9,$37,$B0,$35,$4C,$FA,$8C
B062_8535:
    LDA SndChanFlags,X          ; 8535
    ORA #$80                    ; 8538
    STA SndChanFlags,X          ; 853A
    LDA (SndStreamPtr),Y        ; 853D
    AND #$0F                    ; 853F
    CMP #$04                    ; 8541
    BNE B062_854E               ; 8543
    LDA #$03                    ; 8545
    STA SndDrumKitOffset        ; 8547
B062_854A:
    INY                         ; 854A
    JMP B062_84D9               ; 854B
B062_854E:
    CMP #$03                    ; 854E
    BNE B062_8557               ; 8550
    LDA #$0F                    ; 8552
    STA SndDrumKitOffset        ; 8554
B062_8557:
    BNE B062_854A               ; 8557
    LDA #$1B                    ; 8559
    STA SndDrumKitOffset        ; 855B
    BNE B062_854A               ; 855E
    TXA                         ; 8560
    CLC                         ; 8561
    ADC SndDrumKitOffset        ; 8562
    BNE B062_8570               ; 8565
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 8567
    SBC #$35                    ; 8568
    STA SndCurSound             ; 856A
    LDA SndCurSound             ; 856D
B062_8570:
    ASL A                       ; 8570
    ASL A                       ; 8571
    TAX                         ; 8572
    LDA #$0F                    ; 8573
    STA SND_CHN                 ; 8575
    LDA B062_900F,X             ; 8578
    STA DMC_FREQ                ; 857B
    LDA B062_9010,X             ; 857E
    STA DMC_RAW                 ; 8581
    LDA B062_9011,X             ; 8584
    STA DMC_START               ; 8587
    LDA B062_9012,X             ; 858A
    STA DMC_LEN                 ; 858D
    LDA #$1F                    ; 8590
    STA SND_CHN                 ; 8592
    LDX #$03                    ; 8595
    RTS                         ; 8597
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA notes, $FB-$FF flow commands, high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games)
    LDA (SndStreamPtr),Y        ; 8598
    CMP #$E6                    ; 859A
    BCS B062_85A1               ; 859C
    JMP B062_85B6               ; 859E
B062_85A1:
    CMP #$F0                    ; 85A1
    BCC B062_85B2               ; 85A3
    AND #$0F                    ; 85A5
    CMP #$0B                    ; 85A7
    BCC B062_85AE               ; 85A9
    JMP RunStreamControl        ; 85AB
B062_85AE:
    LDA (SndStreamPtr),Y        ; 85AE
    BNE B062_85B6               ; 85B0
B062_85B2:
    CPX #$05                    ; 85B2
    BEQ B062_85B6               ; 85B4
B062_85B6:
    AND #$F0                    ; 85B6
    CMP #$00                    ; 85B8
    BNE B062_862F               ; 85BA
    LDA (SndStreamPtr),Y        ; 85BC
    AND #$0F                    ; 85BE
    BNE B062_85C5               ; 85C0
    JMP B062_862F               ; 85C2
B062_85C5:
    STA SndChanTempo,X          ; 85C5
    LDA SndChanFlags,X          ; 85C8
    AND #$F9                    ; 85CB
    STA SndChanFlags,X          ; 85CD
    INY                         ; 85D0
    LDA (SndStreamPtr),Y        ; 85D1
    CPX #$02                    ; 85D3
    BEQ B062_861D               ; 85D5
    CPX #$05                    ; 85D7
    BNE B062_85E3               ; 85D9
    LDA #$30                    ; 85DB
    STA SndChanDuty,X           ; 85DD
    JMP B062_8627               ; 85E0
B062_85E3:
    STA SndChanDuty,X           ; 85E3
    INY                         ; 85E6
    LDA (SndStreamPtr),Y        ; 85E7
    CMP #$88                    ; 85E9
    BEQ B062_8610               ; 85EB
    LDA SndChanFlags,X          ; 85ED
    ORA #$80                    ; 85F0
    STA SndChanFlags,X          ; 85F2
    LDA (SndStreamPtr),Y        ; 85F5
B062_85F7:
    CPX #$04                    ; 85F7
    BNE B062_85FE               ; 85F9
    STA SndSweepCh4             ; 85FB
B062_85FE:
    JSR GetChannelApuOffset     ; 85FE
    BCS B062_8609               ; 8601
    STA SQ1_SWEEP,X             ; 8603
    JSR SoundDelay              ; 8606
B062_8609:
    LDX SndCurChannel           ; 8609
    INY                         ; 860C
B062_860D:
    JMP ParseCommandsFormat1    ; 860D
B062_8610:
    LDA SndChanFlags,X          ; 8610
    AND #$7F                    ; 8613
    STA SndChanFlags,X          ; 8615
    LDA #$7F                    ; 8618
    JMP B062_85F7               ; 861A
B062_861D:
    STA TRI_LINEAR              ; 861D
    JSR SoundDelay              ; 8620
    INY                         ; 8623
    JMP ParseCommandsFormat1    ; 8624
B062_8627:
    CMP #$00                    ; 8627
    BNE B062_860D               ; 8629
    INY                         ; 862B
    JMP ParseCommandsFormat1    ; 862C
B062_862F:
    CPX #$05                    ; 862F
    BNE B062_863A               ; 8631
    LDA (SndStreamPtr),Y        ; 8633
    CMP #$10                    ; 8635
    BNE B062_863A               ; 8637
    INY                         ; 8639
B062_863A:
    LDA SndChanTempo,X          ; 863A
    STA SndNoteTimer,X          ; 863D
    LDA (SndStreamPtr),Y        ; 8640
    CPX #$02                    ; 8642
    BEQ B062_8669               ; 8644
    LSR A                       ; 8646
    LSR A                       ; 8647
    LSR A                       ; 8648
    LSR A                       ; 8649
    STA SndNoteLevel,X          ; 864A
    CPX #$05                    ; 864D
    BEQ B062_865B               ; 864F
    LDA SndChanDuty,X           ; 8651
    AND #$10                    ; 8654
    BEQ B062_8685               ; 8656
    LDA SndNoteLevel,X          ; 8658
B062_865B:
    ORA SndChanDuty,X           ; 865B
B062_865E:
    JSR GetChannelApuOffset     ; 865E
    BCS B062_8669               ; 8661
    STA SQ1_VOL,X               ; 8663
    JSR SoundDelay              ; 8666
B062_8669:
    LDX SndCurChannel           ; 8669
    LDA (SndStreamPtr),Y        ; 866C
    AND #$0F                    ; 866E
    CPX #$05                    ; 8670
    BEQ B062_867D               ; 8672
    STA SndPeriod+1             ; 8674
    LDA (SndStreamPtr),Y        ; 8676
    BEQ B062_867D               ; 8678
    INY                         ; 867A
    LDA (SndStreamPtr),Y        ; 867B
B062_867D:
    STA SndPeriod               ; 867D
    JSR WriteChannelPeriod      ; 867F
    JMP SaveChannelReadPointer  ; 8682
B062_8685:
    LDA SndChanDuty,X           ; 8685
    JMP B062_865E               ; 8688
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
    BEQ B062_86B4               ; 869B
    CMP #$80                    ; 869D
    BCS B062_86CB               ; 869F
    INC SndPtr                  ; 86A1
    LDA SndPtr                  ; 86A3
B062_86A5:
    DEX                         ; 86A5
    BEQ B062_86B0               ; 86A6
    CLC                         ; 86A8
    ADC SndPtr                  ; 86A9
    BCS B062_86B4               ; 86AB
    JMP B062_86A5               ; 86AD
B062_86B0:
    CMP #$80                    ; 86B0
    BCC B062_86B6               ; 86B2
B062_86B4:
    LDA #$90                    ; 86B4
B062_86B6:
    STA TRI_LINEAR              ; 86B6
    JSR SoundDelay              ; 86B9
    STA SndTriLinear            ; 86BC
    LDX SndCurChannel           ; 86BF
    LDA SndChanMode,X           ; 86C2
    BPL B062_86C8               ; 86C5
    RTS                         ; 86C7
B062_86C8:
    JMP SetNotePeriod           ; 86C8
B062_86CB:
    SEC                         ; 86CB
    SBC #$80                    ; 86CC
    JMP B062_86B6               ; 86CE
B062_86D1:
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
SelectNoteVolumeFlags:
; at a note start: channel flag $0E84 bit 5 (WriteChannelVolume then takes the high nibble of $0ECB instead of $0E79) = bit 0 of $0ECB
    LDA SndChanMode,X           ; 86F9
    AND #$DF                    ; 86FC
    STA SndChanMode,X           ; 86FE
    LDA SndAltDuty,X            ; 8701
    LSR A                       ; 8704
    BCC B062_870F               ; 8705
    LDA SndChanMode,X           ; 8707
    ORA #$20                    ; 870A
    STA SndChanMode,X           ; 870C
B062_870F:
    RTS                         ; 870F
B062_8710:
    AND #$7F                    ; 8710
    STA SndScratch              ; 8712
    TXA                         ; 8714
    SEC                         ; 8715
    SBC SndScratch              ; 8716
    BCS B062_8782               ; 8718
    SEC                         ; 871A
    SBC #$E8                    ; 871B
    TAX                         ; 871D
    LDA B062_8DE9,X             ; 871E
    STA SndPeriod               ; 8721
    INX                         ; 8723
    LDA B062_8DE9,X             ; 8724
    STA SndPeriod+1             ; 8727
    JMP B062_878E               ; 8729
StartNote:
; sound driver: note command: length, envelope restart, period from the note table, WriteChannelPeriod (same code as StartNote in other games)
    JSR SetNoteLengthFromStream ; 872C
    CPX #$02                    ; 872F
    BNE B062_8736               ; 8731
    JMP StartTriangleNote       ; 8733
B062_8736:
    JSR SelectNoteVolumeFlags   ; 8736
    LDA SndVolEnvelope,X        ; 8739
    BMI B062_86D1               ; 873C
    LDA #$00                    ; 873E
    STA SndVolumeDrop,X         ; 8740
    STA SndVolEnvStep,X         ; 8743
    STA SndVolEnvLoopStep,X     ; 8746
    STA SndVolEnvLoopCount,X    ; 8749
    STA SndVolEnvDelay,X        ; 874C
    INC SndVolEnvDelay,X        ; 874F
    STY SndScratch              ; 8752
    JSR StartVolumeEnvelope     ; 8754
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
    BEQ B062_8783               ; 8779
    BMI B062_8710               ; 877B
    TXA                         ; 877D
    CLC                         ; 877E
    ADC SndTranspose,Y          ; 877F
B062_8782:
    TAX                         ; 8782
B062_8783:
    LDA B062_8E01,X             ; 8783
    STA SndPeriod               ; 8786
    INX                         ; 8788
    LDA B062_8E01,X             ; 8789
    STA SndPeriod+1             ; 878C
B062_878E:
    PLA                         ; 878E
    TAY                         ; 878F
    LDX SndCurChannel           ; 8790
    LDA SndOctave,X             ; 8793
    TAX                         ; 8796
B062_8797:
    CPX #$05                    ; 8797
    BEQ B062_87A2               ; 8799
    LSR SndPeriod+1             ; 879B
    ROR SndPeriod               ; 879D
    INX                         ; 879F
    BNE B062_8797               ; 87A0
B062_87A2:
    LDX SndCurChannel           ; 87A2
    LDA SndPeriod               ; 87A5
    STA SndNotePeriodLo,X       ; 87A7
    LDA SndPeriod+1             ; 87AA
    STA SndNotePeriodHi,X       ; 87AC
    CPX #$02                    ; 87AF
    BEQ B062_87CE               ; 87B1
    LDA SndEchoMode,X           ; 87B3
    BMI B062_87BB               ; 87B6
    JSR StorePeriodHistory      ; 87B8
B062_87BB:
    LDA SndChanMode,X           ; 87BB
    AND #$10                    ; 87BE
    BEQ B062_87CE               ; 87C0
    LDA SndPitchEnvDelaySet,X   ; 87C2
    BNE B062_87CE               ; 87C5
    TYA                         ; 87C7
    PHA                         ; 87C8
    JSR UpdatePitchEnvelope     ; 87C9
    PLA                         ; 87CC
    TAY                         ; 87CD
B062_87CE:
    JSR WriteChannelPeriod      ; 87CE
    JMP SaveChannelReadPointer  ; 87D1
WriteChannelPeriod:
; ApplyPeriodOffset, then period $9F (with length bit $08, only on a change) and $9E to $4003/$4002 of the channel
    CPX #$05                    ; 87D4
    BEQ WritePeriodRegisters    ; 87D6
    JSR ApplyPeriodOffset       ; 87D8
    CPX #$02                    ; 87DB
    BEQ WritePeriodRegisters    ; 87DD
    LDA SndChanMode,X           ; 87DF
    AND #$10                    ; 87E2
    BEQ B062_87EE               ; 87E4
    LDA SndPitchEnvDelay,X      ; 87E6
    CMP #$FF                    ; 87E9
    BNE B062_87EE               ; 87EB
    RTS                         ; 87ED
B062_87EE:
    LDA SndPeriod+1             ; 87EE
    CMP SndPeriodHiLast,X       ; 87F0
    BNE B062_8807               ; 87F3
    LDA SndChanFlags,X          ; 87F5
    AND #$81                    ; 87F8
    CMP #$81                    ; 87FA
    BEQ WritePeriodRegisters    ; 87FC
    LDA SndChanDuty,X           ; 87FE
    AND #$10                    ; 8801
    BNE B062_8817               ; 8803
WritePeriodRegisters:
; sound driver: period $9F (with $08, kept in $0E67,X) and $9E (kept in $0EBB,X for the squares) to the channel's APU timer registers, without the checks of WriteChannelPeriod (second entry of it); used by the period-history replay at $835A
    LDA SndPeriod+1             ; 8805
B062_8807:
    STA SndPeriodHiLast,X       ; 8807
    ORA #$08                    ; 880A
    JSR GetChannelApuOffset     ; 880C
    BCS B062_8817               ; 880F
    STA SQ1_HI,X                ; 8811
    JSR SoundDelay              ; 8814
B062_8817:
    LDA SndPeriod               ; 8817
    LDX SndCurChannel           ; 8819
    CPX #$02                    ; 881C
    BCS B062_8823               ; 881E
    STA SndPeriodLoLast,X       ; 8820
B062_8823:
    JSR GetChannelApuOffset     ; 8823
    BCS B062_882E               ; 8826
    STA SQ1_LO,X                ; 8828
    JSR SoundDelay              ; 882B
B062_882E:
    LDX SndCurChannel           ; 882E
    RTS                         ; 8831
StorePeriodHistory:
; sound driver: the period into the channel's 4-entry history ring (same code as StorePeriodHistory in other games)
    STY SndPtr                  ; 8832
    LDA SndPeriodHistIndex,X    ; 8834
    CPX #$01                    ; 8837
    BNE B062_883D               ; 8839
    ORA #$04                    ; 883B
B062_883D:
    TAY                         ; 883D
    LDA SndPeriod+1             ; 883E
    STA SndPeriodHistHi,Y       ; 8840
    LDA SndPeriod               ; 8843
    STA SndPeriodHistLo,Y       ; 8845
    LDA SndEchoMode,X           ; 8848
    AND #$40                    ; 884B
    BEQ B062_886A               ; 884D
    LDA SndEchoMode,X           ; 884F
    AND #$BF                    ; 8852
    STA SndEchoMode,X           ; 8854
    LDA #$03                    ; 8857
    STA SndScratch              ; 8859
B062_885B:
    INY                         ; 885B
    LDA SndPeriod+1             ; 885C
    STA SndPeriodHistHi,Y       ; 885E
    LDA SndPeriod               ; 8861
    STA SndPeriodHistLo,Y       ; 8863
    DEC SndScratch              ; 8866
    BNE B062_885B               ; 8868
B062_886A:
    LDY SndPtr                  ; 886A
    INC SndPeriodHistIndex,X    ; 886C
    LDA SndPeriodHistIndex,X    ; 886F
    AND #$03                    ; 8872
    STA SndPeriodHistIndex,X    ; 8874
    RTS                         ; 8877
ApplyPeriodOffset:
; period $9E/$9F plus ($0E98,X & $7F) when bit 7 is set, minus $0E98,X when it is clear
    LDA SndPeriodOffset,X       ; 8878
    STA SndPtr                  ; 887B
    BEQ B062_8890               ; 887D
    BPL B062_8891               ; 887F
    AND #$7F                    ; 8881
    STA SndPtr                  ; 8883
    LDA SndPeriod               ; 8885
    CLC                         ; 8887
    ADC SndPtr                  ; 8888
    STA SndPeriod               ; 888A
    BCC B062_8890               ; 888C
    INC SndPeriod+1             ; 888E
B062_8890:
    RTS                         ; 8890
B062_8891:
    LDA SndPeriod               ; 8891
    SEC                         ; 8893
    SBC SndPtr                  ; 8894
    STA SndPeriod               ; 8896
    BCS B062_889C               ; 8898
    DEC SndPeriod+1             ; 889A
B062_889C:
    RTS                         ; 889C
B062_889D:
    JSR SaveChannelReadPointer  ; 889D
    DEY                         ; 88A0
    JMP PlayDrumNote            ; 88A1
SetNoteLengthFromStream:
; low nibble of the stream byte ($92),Y, then SetNoteLength (the code at $88A8)
    LDA (SndStreamPtr),Y        ; 88A4
    AND #$0F                    ; 88A6
SetNoteLength:
; sound driver: note length = the channel's base length times A, plus the release point for the squares (same code as SetNoteLength in other games)
    STA SndPtr                  ; 88A8
    BEQ B062_88B9               ; 88AA
    LDA SndChanTempo,X          ; 88AC
B062_88AF:
    CLC                         ; 88AF
    ADC SndChanTempo,X          ; 88B0
    DEC SndPtr                  ; 88B3
    BNE B062_88AF               ; 88B5
    BEQ B062_88BC               ; 88B7
B062_88B9:
    LDA SndChanTempo,X          ; 88B9
B062_88BC:
    STA SndNoteTimer,X          ; 88BC
    CPX #$02                    ; 88BF
    BCS B062_88DE               ; 88C1
    LDA SndChanMode,X           ; 88C3
    AND #$10                    ; 88C6
    BEQ B062_88DE               ; 88C8
    LDA SndPitchEnvDelaySet,X   ; 88CA
    STA SndPitchEnvDelay,X      ; 88CD
    INC SndPitchEnvDelay,X      ; 88D0
    LDA #$00                    ; 88D3
    STA SndPitchEnvStep,X       ; 88D5
    STA SndPitchEnvLoopCount,X  ; 88D8
    STA SndPitchEnvLoopStep,X   ; 88DB
B062_88DE:
    CPX #$02                    ; 88DE
    BEQ B062_88F4               ; 88E0
    CPX #$03                    ; 88E2
    BEQ B062_889D               ; 88E4
    LDA SndReleaseFraction,X    ; 88E6
    JSR ScaleNoteLength         ; 88E9
    STA SndReleaseTime,X        ; 88EC
    LDA #$01                    ; 88EF
    STA SndFadeTimer,X          ; 88F1
B062_88F4:
    RTS                         ; 88F4
ScaleNoteLength:
; note time $0E13,X * (A & $0F) / 16
    AND #$0F                    ; 88F5
    STA SndPtr                  ; 88F7
    LDA #$00                    ; 88F9
    STA SndScratch              ; 88FB
    STA SndScratch+1            ; 88FD
B062_88FF:
    DEC SndPtr                  ; 88FF
    BMI B062_8911               ; 8901
    CLC                         ; 8903
    LDA SndNoteTimer,X          ; 8904
    ADC SndScratch              ; 8907
    STA SndScratch              ; 8909
    BCC B062_88FF               ; 890B
    INC SndScratch+1            ; 890D
    BNE B062_88FF               ; 890F
B062_8911:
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
GetChannelApuOffset:
; X = APU register offset of channel X (0,4,8,C,0,C); carry set for channel 0 while channel 4 plays
    PHA                         ; 8920
    CPX #$00                    ; 8921
    BEQ B062_892C               ; 8923
B062_8925:
    CLC                         ; 8925
B062_8926:
    LDA B062_8DC7,X             ; 8926
    TAX                         ; 8929
    PLA                         ; 892A
    RTS                         ; 892B
B062_892C:
    LDA SndChanSound+4          ; 892C
    BEQ B062_8925               ; 892F
    SEC                         ; 8931
    BNE B062_8926               ; 8932
B062_8934:
    JSR SetNoteLength           ; 8934
    LDA #$00                    ; 8937
    CPX #$02                    ; 8939
    BNE B062_8943               ; 893B
    JSR SilenceTriangle         ; 893D
    JMP B062_8950               ; 8940
B062_8943:
    LDA #$30                    ; 8943
    JSR GetChannelApuOffset     ; 8945
    BCS B062_8950               ; 8948
    STA SQ1_VOL,X               ; 894A
    JSR SoundDelay              ; 894D
B062_8950:
    LDX SndCurChannel           ; 8950
    LDA SndChanFlags,X          ; 8953
    ORA #$40                    ; 8956
    STA SndChanFlags,X          ; 8958
    JMP SaveChannelReadPointer  ; 895B
B062_895E:
    STA SndChanTempo,X          ; 895E
    INY                         ; 8961
    LDA (SndStreamPtr),Y        ; 8962
    CPX #$02                    ; 8964
    BEQ B062_89BD               ; 8966
    AND #$F0                    ; 8968
    STA SndChanDuty,X           ; 896A
    LDA (SndStreamPtr),Y        ; 896D
    AND #$0F                    ; 896F
    STA SndNoteLevel,X          ; 8971
    INY                         ; 8974
    LDA (SndStreamPtr),Y        ; 8975
    AND #$40                    ; 8977
    BNE B062_8980               ; 8979
    LDA (SndStreamPtr),Y        ; 897B
    JMP B062_898C               ; 897D
B062_8980:
    LDA SndChanMode,X           ; 8980
    ORA #$80                    ; 8983
    STA SndChanMode,X           ; 8985
    LDA (SndStreamPtr),Y        ; 8988
    AND #$BF                    ; 898A
B062_898C:
    STA SndVolEnvelope,X        ; 898C
    BPL B062_8995               ; 898F
    LDA #$00                    ; 8991
    BEQ B062_8998               ; 8993
B062_8995:
    LDA SndNoteLevel,X          ; 8995
B062_8998:
    STA SndVolumeLimit,X        ; 8998
    INY                         ; 899B
B062_899C:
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
    BNE B062_89B6               ; 89AF
    LDA #$01                    ; 89B1
    STA SndFadeRate,X           ; 89B3
B062_89B6:
    STA SndFadeTimer,X          ; 89B6
    INY                         ; 89B9
    JMP ParseCommandsFormat0    ; 89BA
B062_89BD:
    STA SndNoteLevel+2          ; 89BD
    INY                         ; 89C0
    JMP ParseCommandsFormat0    ; 89C1
B062_89C4:
    STA SndPtr                  ; 89C4
    LDA SndChanMode,X           ; 89C6
    AND #$7F                    ; 89C9
    STA SndChanMode,X           ; 89CB
    LDA SndPtr                  ; 89CE
    CMP #$06                    ; 89D0
    BCS B062_89DB               ; 89D2
    STA SndOctave,X             ; 89D4
    INY                         ; 89D7
    JMP ParseCommandsFormat0    ; 89D8
B062_89DB:
    AND #$0F                    ; 89DB
    SEC                         ; 89DD
    SBC #$06                    ; 89DE
    ASL A                       ; 89E0
    TAX                         ; 89E1
    LDA B062_89F3,X             ; 89E2
    STA SndPtr                  ; 89E5
    INX                         ; 89E7
    LDA B062_89F3,X             ; 89E8
    STA SndPtr+1                ; 89EB
    LDX SndCurChannel           ; 89ED
    JMP (SndPtr)                ; 89F0
B062_89F3:
; data region $0C49F3-$0C4A06 (table): jump table of commands $E6-$EF, 10 words, read at $89E2 with (low nibble - 6) * 2
    .addr B062_8A07             ; 89F3
    .addr B062_8A1E             ; 89F5
    .addr B062_8A30             ; 89F7
    .addr B062_8A34             ; 89F9
    .addr B062_8A66             ; 89FB
    .addr B062_8A79             ; 89FD
    .byte $C9,$8A,$F9,$8A,$06,$8B,$F9,$8A
B062_8A07:
; data region $0C4A07-$0C4A33 (code): sound driver code, reached from the jump tables at $8DCD, $8DD5, $8DE1, $89F3 or from decoded driver code by branches and calls
    INY                         ; 8A07
    LDA (SndStreamPtr),Y        ; 8A08
    STA SndChanTempo,X          ; 8A0A
    LDA SndChanMode,X           ; 8A0D
    BPL B062_8A1A               ; 8A10
    LDA SndChanTempo,X          ; 8A12
    AND #$0F                    ; 8A15
    STA SndChanTempo,X          ; 8A17
B062_8A1A:
    INY                         ; 8A1A
    JMP ParseCommandsFormat0    ; 8A1B
B062_8A1E:
    INY                         ; 8A1E
    LDA (SndStreamPtr),Y        ; 8A1F
    STA SndVolEnvelope,X        ; 8A21
    LDA SndChanMode,X           ; 8A24
    AND #$7F                    ; 8A27
    STA SndChanMode,X           ; 8A29
    INY                         ; 8A2C
    JMP ParseCommandsFormat0    ; 8A2D
B062_8A30:
    INY                         ; 8A30
    JMP B062_899C               ; 8A31
B062_8A34:
    INY                         ; 8A34
    LDA (SndStreamPtr),Y        ; 8A35
    BEQ B062_8A4E               ; 8A37
    AND #$0F                    ; 8A39
    BEQ B062_8A5E               ; 8A3B
    LDA (SndStreamPtr),Y        ; 8A3D
    STA SndAltDuty,X            ; 8A3F
    LDA SndChanMode,X           ; 8A42
    ORA #$20                    ; 8A45
    STA SndChanMode,X           ; 8A47
B062_8A4A:
    INY                         ; 8A4A
    JMP ParseCommandsFormat0    ; 8A4B
B062_8A4E:
    LDA SndChanMode,X           ; 8A4E
    AND #$DF                    ; 8A51
    STA SndChanMode,X           ; 8A53
    LDA #$00                    ; 8A56
    STA SndAltDuty,X            ; 8A58
    JMP B062_8A4A               ; 8A5B
B062_8A5E:
    LDA (SndStreamPtr),Y        ; 8A5E
    STA SndChanDuty,X           ; 8A60
    JMP B062_8A4A               ; 8A63
B062_8A66:
    INY                         ; 8A66
    LDA (SndStreamPtr),Y        ; 8A67
    BMI B062_8A73               ; 8A69
    ASL A                       ; 8A6B
B062_8A6C:
    STA SndTranspose,X          ; 8A6C
    INY                         ; 8A6F
    JMP ParseCommandsFormat0    ; 8A70
B062_8A73:
    ASL A                       ; 8A73
    ORA #$80                    ; 8A74
    JMP B062_8A6C               ; 8A76
B062_8A79:
; data region $0C4A79-$0C4B14 (code): sound driver code, reached from the jump tables at $8DCD, $8DD5, $8DE1, $89F3 or from decoded driver code by branches and calls
    INY                         ; 8A79
    LDA (SndStreamPtr),Y        ; 8A7A
    BEQ B062_8ABD               ; 8A7C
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
    BEQ B062_8AAF               ; 8A97
    STA SndPtr                  ; 8A99
    DEC SndPtr                  ; 8A9B
    BEQ B062_8AAC               ; 8A9D
    LDA SndChanTempo,X          ; 8A9F
    CLC                         ; 8AA2
B062_8AA3:
    ADC SndChanTempo,X          ; 8AA3
    DEC SndPtr                  ; 8AA6
    BNE B062_8AA3               ; 8AA8
    BEQ B062_8AAF               ; 8AAA
B062_8AAC:
    LDA SndChanTempo,X          ; 8AAC
B062_8AAF:
    STA SndPitchEnvDelaySet,X   ; 8AAF
    LDA (SndStreamPtr),Y        ; 8AB2
    AND #$0F                    ; 8AB4
    STA SndPitchEnvScale,X      ; 8AB6
    INY                         ; 8AB9
    JMP ParseCommandsFormat0    ; 8ABA
B062_8ABD:
    LDA SndChanMode,X           ; 8ABD
    AND #$EF                    ; 8AC0
    STA SndChanMode,X           ; 8AC2
    INY                         ; 8AC5
    JMP ParseCommandsFormat0    ; 8AC6
    INY                         ; 8AC9
    LDA SndChanMode,X           ; 8ACA
    BPL B062_8AD7               ; 8ACD
    LDA (SndStreamPtr),Y        ; 8ACF
    AND #$0F                    ; 8AD1
    BEQ B062_8AF2               ; 8AD3
    BNE B062_8ADB               ; 8AD5
B062_8AD7:
    LDA (SndStreamPtr),Y        ; 8AD7
    BEQ B062_8AF2               ; 8AD9
B062_8ADB:
    CMP #$04                    ; 8ADB
    BCC B062_8AE4               ; 8ADD
    SEC                         ; 8ADF
    SBC #$03                    ; 8AE0
    ORA #$10                    ; 8AE2
B062_8AE4:
    ORA #$40                    ; 8AE4
    STA SndEchoMode,X           ; 8AE6
    LDA #$00                    ; 8AE9
    STA SndPeriodHistIndex,X    ; 8AEB
B062_8AEE:
    INY                         ; 8AEE
    JMP ParseCommandsFormat0    ; 8AEF
B062_8AF2:
    LDA #$80                    ; 8AF2
    STA SndEchoMode,X           ; 8AF4
    BNE B062_8AEE               ; 8AF7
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
B062_8B15:
    LDA SndLoopStartLo,X        ; 8B15
    STA SndStreamLo,X           ; 8B18
    LDA SndLoopStartHi,X        ; 8B1B
    STA SndStreamHi,X           ; 8B1E
    JMP B062_8B57               ; 8B21
B062_8B24:
    INY                         ; 8B24
    LDA (SndStreamPtr),Y        ; 8B25
    CMP #$FF                    ; 8B27
    BNE B062_8B4D               ; 8B29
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
B062_8B41:
    LDA SndChanFlags,X          ; 8B41
    LSR A                       ; 8B44
    BCS B062_8B4A               ; 8B45
    JMP ParseCommandsFormat0    ; 8B47
B062_8B4A:
    JMP ParseCommandsFormat1    ; 8B4A
B062_8B4D:
    INC SndLoopCount,X          ; 8B4D
    CMP SndLoopCount,X          ; 8B50
    BEQ B062_8B65               ; 8B53
    BCS B062_8B15               ; 8B55
B062_8B57:
    LDY #$00                    ; 8B57
    LDA SndStreamLo,X           ; 8B59
    STA SndStreamPtr            ; 8B5C
    LDA SndStreamHi,X           ; 8B5E
    STA SndStreamPtr+1          ; 8B61
    BNE B062_8B41               ; 8B63
B062_8B65:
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
    BCS B062_8B89               ; 8B84
    JMP ParseCommandsFormat0    ; 8B86
B062_8B89:
    LDA SndChanFlags,X          ; 8B89
    AND #$FB                    ; 8B8C
    STA SndChanFlags,X          ; 8B8E
    JMP ParseCommandsFormat1    ; 8B91
RunStreamControl:
; sound driver: stream commands $FB-$FF: loop start/count, call, return, end (same code as RunStreamControl in other games)
    CMP #$0E                    ; 8B94
    BEQ B062_8B24               ; 8B96
    BCC B062_8B9D               ; 8B98
    JMP EndChannelTrack         ; 8B9A
B062_8B9D:
    CMP #$0D                    ; 8B9D
    BEQ B062_8BDA               ; 8B9F
    CMP #$0C                    ; 8BA1
    BEQ B062_8BCE               ; 8BA3
    CMP #$0B                    ; 8BA5
    BEQ B062_8BB4               ; 8BA7
    LDA (SndStreamPtr),Y        ; 8BA9
    AND #$0F                    ; 8BAB
    STA SndVolumeLimit,X        ; 8BAD
    INY                         ; 8BB0
    JMP ParseCommandsFormat0    ; 8BB1
B062_8BB4:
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
B062_8BCE:
    INY                         ; 8BCE
    LDA SndChanFlags,X          ; 8BCF
    AND #$DF                    ; 8BD2
    STA SndChanFlags,X          ; 8BD4
    JMP RunSoundStream          ; 8BD7
B062_8BDA:
    LDA SndChanFlags,X          ; 8BDA
    AND #$20                    ; 8BDD
    BEQ B062_8BE4               ; 8BDF
    JMP B062_8C02               ; 8BE1
B062_8BE4:
    JSR LoadChannelReadPointer  ; 8BE4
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
    JMP B062_8B57               ; 8BFF
B062_8C02:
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
; clears the channel's sound number $0E19,X and jumps through the per-channel table $8DD5
    LDA SndChanSound,X          ; 8C19
    STA SndScratch              ; 8C1C
    LDA #$00                    ; 8C1E
    STA SndChanSound,X          ; 8C20
    TXA                         ; 8C23
    ASL A                       ; 8C24
    TAX                         ; 8C25
    LDA B062_8DD5,X             ; 8C26
    STA SndPtr                  ; 8C29
    INX                         ; 8C2B
    LDA B062_8DD5,X             ; 8C2C
    STA SndPtr+1                ; 8C2F
    LDX SndCurChannel           ; 8C31
    JMP (SndPtr)                ; 8C34
B062_8C37:
    LDA #$30                    ; 8C37
    JSR GetChannelApuOffset     ; 8C39
    BCS B062_8C44               ; 8C3C
    STA SQ1_VOL,X               ; 8C3E
    JSR SoundDelay              ; 8C41
B062_8C44:
    LDX SndCurChannel           ; 8C44
    RTS                         ; 8C47
SilenceTriangle:
; sound driver: $4015 = $0B, triangle linear counter 0, $4015 = $0F (same code as SilenceTriangle in other games)
    LDA #$0B                    ; 8C48
    STA SND_CHN                 ; 8C4A
    LDA #$00                    ; 8C4D
    STA TRI_LINEAR              ; 8C4F
    LDA #$0F                    ; 8C52
    STA SND_CHN                 ; 8C54
    RTS                         ; 8C57
B062_8C58:
    LDX SndCurRegOffset         ; 8C58
    LDA #$30                    ; 8C5B
    STA SQ1_VOL,X               ; 8C5D
    JSR SoundDelay              ; 8C60
    LDA #$7F                    ; 8C63
    STA SQ1_SWEEP,X             ; 8C65
    JSR SoundDelay              ; 8C68
    LDA SndChanFlags+4          ; 8C6B
    AND #$F9                    ; 8C6E
    STA SndChanFlags+4          ; 8C70
    STX SndStoppedReg           ; 8C73
    LDA SndChanSound,X          ; 8C76
    BEQ B062_8C81               ; 8C79
    LDY SndCurRegOffset         ; 8C7B
    JSR RestoreChannelRegisters ; 8C7E
B062_8C81:
    LDX SndCurChannel           ; 8C81
    RTS                         ; 8C84
B062_8C85:
; data region $0C4C85-$0C4C85 (code): bank 062 $8C85: opcode byte of LDA #$30, the first instruction of the sound driver handler $8C85 (LDA #$30, STA $400C, JSR $8CAB, RTS: noise volume off; the rest is noted at $8C86); the handler is entry 3 (word at $8DDB) of the per-channel end-of-sound jump table $8DD5, read by LDA $8DD5,X at $8C26/$8C2C with X = channel * 2 and entered by JMP ($0094) at $8C34 when the sound on channel 3 (noise) ends; not reached in the recordings: the flag on $8C85 is the discarded read after the RTS at $8C84
    LDA #$30                    ; 8C85
    STA NOISE_VOL               ; 8C87
    JSR SoundDelay              ; 8C8A
    RTS                         ; 8C8D
SaveChannelReadPointer:
; stores the channel's data pointer ($92)+Y+1
    INY                         ; 8C8E
    TYA                         ; 8C8F
    CLC                         ; 8C90
    ADC SndStreamPtr            ; 8C91
    STA SndStreamLo,X           ; 8C93
    LDA #$00                    ; 8C96
    ADC SndStreamPtr+1          ; 8C98
    STA SndStreamHi,X           ; 8C9A
    RTS                         ; 8C9D
LoadChannelReadPointer:
; the next two stream bytes ($92),Y+1/+2 as the channel's data pointer $0E37/$0E3D
    INY                         ; 8C9E
    LDA (SndStreamPtr),Y        ; 8C9F
    STA SndStreamLo,X           ; 8CA1
    INY                         ; 8CA4
    LDA (SndStreamPtr),Y        ; 8CA5
    STA SndStreamHi,X           ; 8CA7
    RTS                         ; 8CAA
SoundDelay:
; ten NOPs between APU writes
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
; sound driver entry, called by the NMI with this bank at $8000: CheckPowerOff, starts the requested sound ($FE stops all), UpdateSoundChannels
    JSR CheckPowerOff           ; 8CB6
    LDA SndRequest              ; 8CB9
    CMP #$FF                    ; 8CBC
    BEQ B062_8CCC               ; 8CBE
    CMP #$FE                    ; 8CC0
    BEQ B062_8CD0               ; 8CC2
    JSR StartRequestedSound     ; 8CC4
    LDA #$FF                    ; 8CC7
    STA SndRequest              ; 8CC9
B062_8CCC:
    JSR UpdateSoundChannels     ; 8CCC
    RTS                         ; 8CCF
B062_8CD0:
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
StartRequestedSound:
; the request byte through the sound number table, PlaySound
    LDY SndRequest              ; 8CF0
    LDA B062_909C,Y             ; 8CF3
    JSR PlaySound               ; 8CF6
    RTS                         ; 8CF9
; data region $0C4CFA-$0C4CFA (code): bank 062 $8CFA: opcode byte of STA $0EDD, the first instruction of the sound driver routine $8CFA-$8D0B (STA $0EDD, LDA #$3D, JSR $8D0C, LDA $0EDD, JSR $8045, TAY, LDA #$07, RTS; the rest is noted at $8CFB), reached by JMP $8CFA at $8532 in the drum-note code ($850D-$8534, drum sound number below $37); not reached in the recordings: the flag on $8CFA is the discarded read after the RTS at $8CF9
    STA SndPeriodHistHi+2       ; 8CFA
    LDA #$3D                    ; 8CFD
    JSR SelectSoundStubY        ; 8CFF
    LDA SndPeriodHistHi+2       ; 8D02
    JSR PlaySound               ; 8D05
    TAY                         ; 8D08
    LDA #$07                    ; 8D09
    RTS                         ; 8D0B
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7 (same code as SelectSoundStubY in other games)
    LDY #$31                    ; 8D0C
    CMP #$32                    ; 8D0E
    BEQ B062_8D18               ; 8D10
    CMP #$36                    ; 8D12
    BEQ B062_8D18               ; 8D14
    LDY #$3D                    ; 8D16
B062_8D18:
    LDA #$07                    ; 8D18
    RTS                         ; 8D1A
CheckPowerOff:
; CheckPowerInput, then CountIdleForPowerOff
    JSR CheckPowerInput         ; 8D1B
    JSR CountIdleForPowerOff    ; 8D1E
    RTS                         ; 8D21
CheckPowerInput:
; $412C bit 7 against $0FF0: on a change, writes 4 to $411C and spoils the warm-boot signature $0FFC-$0FFF (power off), or jumps to ReturnToMenu while $0FF1 < $0FF4
    LDA PowerSwitchState        ; 8D22
    EOR VT_412C                 ; 8D25
    AND #$80                    ; 8D28
    BEQ B062_8D60               ; 8D2A
    LDA VT_412C                 ; 8D2C
    AND #$80                    ; 8D2F
    STA PowerSwitchState        ; 8D31
    LDA PowerSwitchState        ; 8D34
    AND #$80                    ; 8D37
    BNE B062_8D5A               ; 8D39
    LDA PowerPressTime          ; 8D3B
    CMP PowerShortPress         ; 8D3E
    BCS B062_8D46               ; 8D41
    JMP ReturnToMenu            ; 8D43
B062_8D46:
    LDA #$04                    ; 8D46
    STA VT_411C                 ; 8D48
    LDA #$00                    ; 8D4B
    STA WarmBootSignature       ; 8D4D
    STA WarmBootSignature+1     ; 8D50
    STA WarmBootSignature+2     ; 8D53
    STA WarmBootSignature+3     ; 8D56
    RTS                         ; 8D59
B062_8D5A:
    LDA #$00                    ; 8D5A
    STA PowerPressTime          ; 8D5C
    RTS                         ; 8D5F
B062_8D60:
    LDA PowerSwitchState        ; 8D60
    BEQ B062_8D6F               ; 8D63
    LDA PowerPressTime          ; 8D65
    CMP #$FF                    ; 8D68
    BEQ B062_8D6F               ; 8D6A
    INC PowerPressTime          ; 8D6C
B062_8D6F:
    RTS                         ; 8D6F
CountIdleForPowerOff:
; counts frames without a held button in $0FF2/$0FF3; when they reach $0FF6/$0FF7, writes 4 to $411C and spoils the signature
    LDA VT_412C                 ; 8D70
    AND #$80                    ; 8D73
    BNE B062_8DBA               ; 8D75
    LDA PadHeld                 ; 8D77
    BEQ B062_8D84               ; 8D79
    LDA #$00                    ; 8D7B
    STA IdleTimer               ; 8D7D
    STA IdleTimer+1             ; 8D80
    RTS                         ; 8D83
B062_8D84:
    LDA IdleTimer               ; 8D84
    CLC                         ; 8D87
    ADC #$01                    ; 8D88
    STA IdleTimer               ; 8D8A
    LDA IdleTimer+1             ; 8D8D
    ADC #$00                    ; 8D90
    STA IdleTimer+1             ; 8D92
    LDA IdleTimer+1             ; 8D95
    CMP IdleLimit+1             ; 8D98
    BCC B062_8DBA               ; 8D9B
    BNE B062_8DA7               ; 8D9D
    LDA IdleTimer               ; 8D9F
    CMP IdleLimit               ; 8DA2
    BCC B062_8DBA               ; 8DA5
B062_8DA7:
    LDA #$04                    ; 8DA7
    STA VT_411C                 ; 8DA9
    LDA #$00                    ; 8DAC
    STA WarmBootSignature       ; 8DAE
    STA WarmBootSignature+1     ; 8DB1
    STA WarmBootSignature+2     ; 8DB4
    STA WarmBootSignature+3     ; 8DB7
B062_8DBA:
    RTS                         ; 8DBA
; data region $0C4DBB-$0C4DBB (table): bank 062 $8DBB: entry 0 (sound $01, for noise-channel note 0) of the drum sound table $8DBB-$8DC6, read by LDA $8DBB,X at $8528 with X = the high nibble of the note byte (four LSR at $850F; nibbles $0F and $0C return before the read, at $8515 and $851D); entries 1-$B are noted at $8DBC; the drum-note code did not run in the recordings, and the flag on $8DBB is only the discarded read after the RTS at $8DBA
    .byte $01
; data region $0C4DBC-$0C4DC6 (table): drum sound numbers for noise-channel notes 0-B, read at $8528
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B062_8DC7:
    .byte $00,$04,$08,$0C,$00,$0C
B062_8DCD:
    .addr StartVolumeEnvelope   ; 8DCD
; data region $0C4DCF-$0C4DD0 (table): jump table, 4 words, read at $81FE with the channel flags & 6
    .addr B062_82F5             ; 8DCF
    .addr B062_8309             ; 8DD1
    .addr B062_835A             ; 8DD3
B062_8DD5:
; data region $0C4DD5-$0C4DDC (table): per-channel end-of-sound jump table, 6 words, read at $8C26 with channel*2
    .addr B062_8C37             ; 8DD5
    .addr B062_8C37             ; 8DD7
    .addr SilenceTriangle       ; 8DD9
    .addr B062_8C85             ; 8DDB
    .addr B062_8C58             ; 8DDD
    .addr B062_8C37             ; 8DDF
B062_8DE1:
; data region $0C4DE1-$0C4DE2 (table): command jump table ($C0/$D0/$E0/$F0 commands), 4 words, read at $84C4 with (byte & $30) >> 3
    .addr B062_8934             ; 8DE1
    .addr B062_895E             ; 8DE3
    .addr B062_89C4             ; 8DE5
    .addr RunStreamControl      ; 8DE7
B062_8DE9:
; data region $0C4DE9-$0C4E00 (table): note period table: $871E reads it at $8DE9 (note*2 - transpose + 24) and $8783 at $8E01 (note*2 + transpose 0-24)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B062_8E01:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03
; data region $0C4E1D-$0C4E30 (table): note period table: $871E reads it at $8DE9 (note*2 - transpose + 24) and $8783 at $8E01 (note*2 + transpose 0-24)
    .byte $FA,$02,$CF,$02,$A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01
    .byte $E0,$01,$C5,$01
B062_8E31:
; data region $0C4E31-$0C4E44 (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $00,$05
    .addr B062_907F             ; 8E33
B062_8E35:
    .byte $00,$05
    .addr B062_907F             ; 8E37
B062_8E39:
    .byte $00,$05
    .addr B062_9085             ; 8E3B
B062_8E3D:
    .byte $00,$05
    .addr B062_9092             ; 8E3F
B062_8E41:
    .byte $00,$05
    .addr B062_9092             ; 8E43
B062_8E45:
; data region $0C4E45-$0C4EA6 (table): volume envelope pointer table, 49 words up to the first envelope, read at $824E with the envelope number from a $Dx command
    .addr B062_8EA7             ; 8E45
    .addr B062_8EAD             ; 8E47
    .addr B062_8EB3             ; 8E49
    .addr B062_8EB9             ; 8E4B
    .addr B062_8EBF             ; 8E4D
    .addr B062_8EC6             ; 8E4F
    .addr B062_8ECC             ; 8E51
    .addr B062_8ED2             ; 8E53
    .addr B062_8ED8             ; 8E55
    .addr B062_8EDF             ; 8E57
    .addr B062_8EE3             ; 8E59
    .addr B062_8EE9             ; 8E5B
    .addr B062_8EEF             ; 8E5D
    .addr B062_8EF9             ; 8E5F
    .addr B062_8EFF             ; 8E61
    .addr B062_8F05             ; 8E63
    .addr B062_8F0A             ; 8E65
    .addr B062_8F11             ; 8E67
    .addr B062_8F18             ; 8E69
    .addr B062_8F1E             ; 8E6B
    .addr B062_8F23             ; 8E6D
    .addr B062_8F29             ; 8E6F
    .addr B062_8F30             ; 8E71
    .addr B062_8F36             ; 8E73
    .addr B062_8F3D             ; 8E75
    .addr B062_8F43             ; 8E77
    .addr B062_8F4C             ; 8E79
    .addr B062_8F51             ; 8E7B
    .addr B062_8F58             ; 8E7D
    .addr B062_8F5E             ; 8E7F
    .addr B062_8F65             ; 8E81
    .addr B062_8F6B             ; 8E83
    .addr B062_8F71             ; 8E85
    .addr B062_8F7A             ; 8E87
    .addr B062_8F82             ; 8E89
    .addr B062_8F88             ; 8E8B
    .addr B062_8F8D             ; 8E8D
    .addr B062_8F93             ; 8E8F
    .addr B062_8F9A             ; 8E91
    .addr B062_8FA1             ; 8E93
    .addr B062_8FA7             ; 8E95
    .addr B062_8FAE             ; 8E97
    .addr B062_8FBD             ; 8E99
    .addr B062_8FCC             ; 8E9B
    .addr B062_8FDB             ; 8E9D
    .addr B062_8FEA             ; 8E9F
    .addr B062_8FEF             ; 8EA1
    .addr B062_8FF0             ; 8EA3
    .addr B062_9000             ; 8EA5
B062_8EA7:
; data region $0C4EA7-$0C4F9F (table): volume envelopes (each runs to $FF, or to $FE and its repeat count) pointed to by the 49 entries of the table at $8E45, read by StepVolumeEnvelope $8249
    .byte $14,$25,$34,$30,$11,$FF
B062_8EAD:
    .byte $16,$25,$34,$30,$11,$FF
B062_8EB3:
    .byte $15,$16,$15,$14,$13,$FF
B062_8EB9:
    .byte $14,$25,$34,$43,$52,$FF
B062_8EBF:
    .byte $18,$17,$16,$15,$14,$13,$FF
B062_8EC6:
    .byte $14,$25,$36,$35,$34,$FF
B062_8ECC:
    .byte $17,$28,$37,$30,$12,$FF
B062_8ED2:
    .byte $17,$16,$15,$14,$13,$FF
B062_8ED8:
    .byte $14,$15,$16,$15,$14,$13,$FF
B062_8EDF:
    .byte $16,$25,$34,$FF
B062_8EE3:
    .byte $16,$15,$34,$43,$52,$FF
B062_8EE9:
    .byte $14,$14,$34,$43,$52,$FF
B062_8EEF:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B062_8EF9:
    .byte $16,$15,$34,$43,$52,$FF
B062_8EFF:
    .byte $1A,$24,$23,$12,$11,$FF
B062_8F05:
    .byte $19,$25,$34,$43,$FF
B062_8F0A:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B062_8F11:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B062_8F18:
    .byte $16,$15,$24,$33,$43,$FF
B062_8F1E:
    .byte $17,$15,$14,$43,$FF
B062_8F23:
    .byte $1B,$16,$25,$34,$43,$FF
B062_8F29:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B062_8F30:
    .byte $19,$16,$25,$34,$43,$FF
B062_8F36:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B062_8F3D:
    .byte $16,$16,$15,$14,$13,$FF
B062_8F43:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B062_8F4C:
    .byte $18,$35,$24,$13,$FF
B062_8F51:
    .byte $17,$16,$35,$34,$33,$12,$FF
B062_8F58:
    .byte $15,$16,$15,$14,$13,$FF
B062_8F5E:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B062_8F65:
    .byte $1A,$18,$17,$16,$15,$FF
B062_8F6B:
    .byte $18,$16,$25,$34,$43,$FF
B062_8F71:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B062_8F7A:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B062_8F82:
    .byte $16,$15,$24,$33,$42,$FF
B062_8F88:
    .byte $14,$25,$34,$43,$FF
B062_8F8D:
    .byte $15,$27,$16,$15,$14,$FF
B062_8F93:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B062_8F9A:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B062_8FA1:
    .byte $14,$16,$15,$14,$13,$FF
B062_8FA7:
    .byte $14,$14,$35,$44,$53,$42,$FF
B062_8FAE:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B062_8FBD:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B062_8FCC:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B062_8FDB:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B062_8FEA:
    .byte $FB,$10,$17,$FE,$FF
B062_8FEF:
    .byte $FF
B062_8FF0:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B062_9000:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B062_900F:
    .byte $0F
B062_9010:
    .byte $00
B062_9011:
    .byte $05
B062_9012:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F
; data region $0C5020-$0C507E (table): DMC sample table, 28 entries of 4 bytes for $4010-$4013, read at $8578; index = noise note + a base of 3, $0F or $1B, up to $26
    .byte $00,$00,$14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D
    .byte $00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D
    .byte $00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D
    .byte $00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D
    .byte $00,$2F,$2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D
    .byte $00,$50,$2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B062_907F:
; data region $0C507F-$0C509B (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $90CC, $37 entries, CMP #$37 at $8048)
    .byte $01,$45,$24,$21,$11,$FF
B062_9085:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B062_9092:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B062_909C:
    .byte $28,$29
; data region $0C509E-$0C50CB (table): sound request table, 48 bytes up to the pointer table, read at $8CF3 with the request number ($0EDF)
    .byte $2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06,$07
    .byte $08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17
    .byte $18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B062_90CC:
; data region $0C50CC-$0C5131 (table): sound pointer table, $37 words (CMP #$37 at $8048), read at $8062
    .byte $00,$00
    .addr B062_8E31             ; 90CE
    .addr B062_8E35             ; 90D0
    .addr B062_8E39             ; 90D2
    .addr B062_8E3D             ; 90D4
    .addr B062_8E41             ; 90D6
    .addr B062_930E             ; 90D8
    .addr B062_9324             ; 90DA
    .addr B062_939A             ; 90DC
    .addr B062_93C3             ; 90DE
    .addr B062_9431             ; 90E0
    .addr B062_9449             ; 90E2
    .addr B062_948A             ; 90E4
    .addr B062_9494             ; 90E6
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
    .addr B062_9128             ; 911C
    .addr B062_9215             ; 911E
    .byte $00,$00,$00,$00,$00,$00,$00,$00
B062_9128:
    .byte $01,$00
    .addr B062_9132             ; 912A
    .byte $01
    .addr B062_9174             ; 912D
    .byte $02,$CB,$91
B062_9132:
    .byte $E9,$30,$EA,$06,$D5,$B1,$17,$72,$E3,$41,$01,$41,$01,$47,$71,$41
    .byte $71,$41,$77,$91,$E2,$01,$E3,$91,$E2,$01,$E3,$57,$71,$51,$41,$21
    .byte $77,$91,$51,$91,$51,$27,$41,$71,$51,$41,$21,$01,$E4,$B1,$91,$71
    .byte $91,$B1,$E3,$01,$21,$41,$51,$71,$71,$51,$41,$21,$07,$FE,$FF
    .addr B062_9132             ; 9171
; data region $0C5173-$0C5173 (unused): $FD byte (the driver's call/return command) after the stream command FE FF $9132 (jump back to the start) that ends the music stream $9132 of sound $28: the parser reloads the stream pointer on FE FF, so it never reaches this byte
    .byte $FD
B062_9174:
    .byte $EA,$06,$D5,$B1,$17,$72,$E3,$71,$E2,$03,$41,$01,$E3,$71,$41,$51
    .byte $41,$01,$21,$41,$E4,$71,$71,$B1,$E3,$21,$51,$51,$51,$91,$01,$01
    .byte $01,$51,$E4,$71,$91,$B1,$E3,$21,$71,$51,$21,$E4,$B1,$E3,$91,$91
    .byte $51,$91,$71,$51,$41,$21,$01,$41,$21,$01,$E4,$71,$91,$B1,$E3,$01
    .byte $21,$21,$21,$51,$B1,$B1,$B1,$B1,$E4,$B1,$B1,$B1,$B1,$E3,$01,$01
    .byte $01,$01,$FE,$FF
    .addr B062_9174             ; 91C8
; data region $0C51CA-$0C51CA (unused): $FD byte after the stream command FE FF $9174 that ends the second stream of sound $28: never reached by the parser
    .byte $FD
B062_91CB:
; data region $0C51CB-$0C5214 (unused): an unused third (triangle) part of music sound $28: the stream $91CB (notes, ending FE FF $91CB and a $FD byte at $9214); the sound header $9128 (pointer table $90CC entry $28) lists it as a third track (channel 2, $91CB) but its count byte is $01, and StartSoundTracks ($8073-$80EE, DEC SndTrackCount / BMI) starts only count + 1 = 2 tracks, so the third entry and this stream are never read
    .byte $EA,$06,$D5,$02,$E3,$01,$C1,$01,$C1,$41,$C1,$C1,$41,$71,$C1,$71
    .byte $C1,$21,$C1,$21,$C1,$51,$C1,$51,$C1,$51,$C1,$01,$C1,$21,$C1,$21
    .byte $21,$21,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$C1,$51,$C1,$41,$C1,$21
    .byte $C1,$71,$C1,$C1,$71,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21
    .byte $C1,$01,$C1,$01,$01,$FE,$FF
    .addr B062_91CB             ; 9212
    .byte $FD
B062_9215:
    .byte $01,$00
    .addr B062_921F             ; 9217
    .byte $01
    .addr B062_9261             ; 921A
; data region $0C521C-$0C521E (unused): the third track entry (channel 2, stream $92C2) of the sound header $9215 (sound $29): the header's count byte is $01, so StartSoundTracks reads only the first two entries ($9217, $921A); the stream $92C2 it points at is never started
    .byte $02,$C2,$92
B062_921F:
    .byte $E9,$30,$EA,$04,$D5,$B1,$17,$72,$E4,$91,$E3,$01,$41,$03,$E4,$91
    .byte $E3,$41,$01,$E4,$91,$E3,$21,$51,$23,$E4,$91,$E3,$51,$21,$41,$71
    .byte $B1,$73,$41,$B1,$71,$93,$93,$93,$93,$B1,$91,$71,$B1,$B7,$91,$41
    .byte $01,$91,$97,$51,$21,$91,$51,$41,$21,$E4,$B1,$71,$9F,$FE,$FF
    .addr B062_921F             ; 925E
; data region $0C5260-$0C5260 (unused): $FD byte after the stream command FE FF $921F that ends the first stream of sound $29: never reached by the parser
    .byte $FD
B062_9261:
    .byte $EA,$04,$D5,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$21,$91,$51,$91,$21,$91,$51,$91,$E4,$B1,$E3,$71,$41,$71
    .byte $E4,$B1,$E3,$71,$41,$71,$E4,$91,$E3,$01,$41,$91,$01,$41,$91,$E2
    .byte $01,$41,$E3,$B1,$71,$41,$71,$41,$E4,$B1,$71,$E2,$41,$01,$E3,$91
    .byte $41,$91,$41,$01,$E4,$91,$E2,$21,$E3,$91,$51,$21,$B1,$71,$41,$E4
    .byte $B1,$91,$E3,$01,$41,$91,$E4,$91,$E3,$01,$41,$91,$FE,$FF
    .addr B062_9261             ; 92BF
; data region $0C52C1-$0C52C1 (unused): $FD byte after the stream command FE FF $9261 that ends the second stream of sound $29: never reached by the parser
    .byte $FD
B062_92C2:
    .byte $EA,$04,$D5,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$C1
    .byte $41,$41,$C1,$C1,$41,$41,$C1,$C1,$41,$41,$C1,$41,$41,$41,$41,$C1
    .byte $41,$41,$41,$C1,$41,$21,$21,$C1,$21,$41,$41,$C1,$41,$E4,$91,$C1
    .byte $E3,$01,$C1,$41,$C1,$91,$C1,$FE,$FF
; data region $0C530B-$0C530D (unused): the end of the never-started third stream $92C2 of sound $29 (see $921C): the jump target word $92C2 of its final FE FF and the $FD byte after it
    .addr B062_92C2             ; 930B
    .byte $FD
B062_930E:
    .byte $00,$05
    .addr B062_9312             ; 9310
B062_9312:
    .byte $01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD,$BC,$EF,$EF,$EE
    .byte $EF,$FF
B062_9324:
    .byte $01,$04
    .addr B062_932B             ; 9326
    .byte $05
    .addr B062_935B             ; 9329
B062_932B:
    .byte $01,$70,$A2,$FB,$F3,$BA,$83,$97,$53,$37,$23,$17,$FE,$18,$FB,$B3
    .byte $8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FB,$73,$8A,$33,$37,$23,$27
    .byte $13,$27,$FE,$03,$FB,$43,$8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FF
B062_935B:
    .byte $02,$FB,$6E,$5E,$FE,$03,$02,$FB,$EA,$EF,$FE,$02,$0A,$EE,$01,$EF
    .byte $02,$FB,$EA,$EF,$FE,$04,$0A,$ED,$01,$EF,$0A,$ED,$ED,$03,$FB,$E9
    .byte $EF,$FE,$04,$0A,$ED,$01,$EF,$03,$EA,$EF,$0A,$ED,$01,$EF,$07,$EC
    .byte $EB,$DB,$CB,$BB,$AB,$9B,$8B,$7B,$6B,$5C,$4B,$3B,$2C,$1C,$FF
B062_939A:
    .byte $01,$04
    .addr B062_93A1             ; 939C
    .byte $05
    .addr B062_93AC             ; 939F
B062_93A1:
    .byte $02,$B0,$84,$50,$0A,$02,$30,$84,$50,$00,$FF
B062_93AC:
    .byte $01,$EC,$02,$CF,$B9,$AF,$01,$99,$BF,$02,$79,$6F,$03,$59,$4F,$39
    .byte $2F,$03,$29,$1F,$19,$1F,$FF
B062_93C3:
    .byte $01,$04
    .addr B062_93CA             ; 93C5
    .byte $05
    .addr B062_941B             ; 93C8
B062_93CA:
    .byte $03,$F0,$81,$F0,$FE,$70,$FE,$30,$02,$30,$00,$02,$30,$83,$F0,$8E
    .byte $F0,$97,$F0,$9B,$F0,$AD,$F0,$AD,$F0,$B7,$F0,$CD,$F0,$D9,$F0,$F4
    .byte $E1,$02,$E1,$21,$E1,$32,$E1,$57,$D1,$68,$D1,$97,$D1,$AF,$D1,$E4
    .byte $C2,$01,$C2,$3F,$C2,$61,$C2,$AB,$B2,$D3,$B3,$2B,$B3,$5B,$B3,$C4
    .byte $B3,$FA,$B4,$76,$B4,$BA,$B5,$4E,$B5,$9E,$B6,$4E,$B6,$AE,$B6,$AE
    .byte $FF
B062_941B:
    .byte $03,$5C,$46,$33,$02,$00,$04,$52,$53,$54,$55,$56,$57,$68,$69,$6A
    .byte $6B,$7C,$7D,$7E,$7F,$FF
B062_9431:
    .byte $00,$04
    .addr B062_9435             ; 9433
B062_9435:
    .byte $08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B062_9449:
    .byte $00,$04
    .addr B062_944D             ; 944B
B062_944D:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B062_948A:
    .byte $00,$04
    .addr B062_948E             ; 948C
B062_948E:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B062_9494:
    .byte $00,$04
    .addr B062_9498             ; 9496
B062_9498:
    .incbin "baserom.bin", $0C5498, $0B68   ; 0% read by CPU
