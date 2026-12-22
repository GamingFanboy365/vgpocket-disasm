; Earth'sstarfighter -- bank $054, file $0A8000-$0A9FFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 3361, graphics 0, untouched 2809
.segment "BANK_054"

StopAllChannels:
; clears the sound number of the six channels ($0E07-$0E0C) and $0E6A, then falls into SilenceApu
    LDA #$00                    ; 8000
    STX SndPtr                  ; 8002
    TAX                         ; 8004
B054_8005:
    STA SndChanSound,X          ; 8005
    INX                         ; 8008
    CPX #$06                    ; 8009
    BCC B054_8005               ; 800B
    STA SndFrameDivider         ; 800D
    LDX SndPtr                  ; 8010
SilenceApu:
; $4015 = $0B then $0F, triangle linear 0, square 1/2 and noise volume $30, both sweeps $7F
    LDA #$0B                    ; 8012
    STA SND_CHN                 ; 8014
    LDA #$00                    ; 8017
    STA TRI_LINEAR              ; 8019
    LDA #$0F                    ; 801C
    STA SND_CHN                 ; 801E
    LDA #$30                    ; 8021
    STA SQ1_VOL                 ; 8023
    JSR DelayAfterApuWrite      ; 8026
    STA SQ2_VOL                 ; 8029
    JSR DelayAfterApuWrite      ; 802C
    STA NOISE_VOL               ; 802F
    JSR DelayAfterApuWrite      ; 8032
    LDA #$7F                    ; 8035
    JSR DelayAfterApuWrite      ; 8037
    STA SQ1_SWEEP               ; 803A
    JSR DelayAfterApuWrite      ; 803D
    STA SQ2_SWEEP               ; 8040
    RTS                         ; 8043
StartSound:
; A = sound number ($0E5E); numbers $28 and up stop all channels first; header from the table at $90CB sets each listed channel's data pointer $0E25/$0E2B if its priority allows
    STA SndCurSound             ; 8044
    CMP #$37                    ; 8047
    BCC B054_804E               ; 8049
    JMP PlayDmcSample           ; 804B
B054_804E:
    CMP #$28                    ; 804E
    BCC B054_8055               ; 8050
    JSR StopAllChannels         ; 8052
B054_8055:
    JMP B054_8058               ; 8055
B054_8058:
    STX SndScratch              ; 8058
    STY SndScratch+1            ; 805A
    LDA SndCurSound             ; 805C
    ASL A                       ; 805F
    TAY                         ; 8060
    LDA B054_90CB,Y             ; 8061
    STA SndHeaderPtr            ; 8064
    INY                         ; 8066
    LDA B054_90CB,Y             ; 8067
    STA SndHeaderPtr+1          ; 806A
    LDY #$00                    ; 806C
    LDA (SndHeaderPtr),Y        ; 806E
    STA SndTrackCount           ; 8070
B054_8072:
    INY                         ; 8072
    LDA (SndHeaderPtr),Y        ; 8073
    TAX                         ; 8075
    LDA SndCurSound             ; 8076
    CMP SndChanSound,X          ; 8079
    BCS B054_8083               ; 807C
    INY                         ; 807E
    INY                         ; 807F
    JMP B054_80E9               ; 8080
B054_8083:
    INY                         ; 8083
    LDA (SndHeaderPtr),Y        ; 8084
    STA SndStreamLo,X           ; 8086
    STA SndTrackPtr             ; 8089
    INY                         ; 808B
    LDA (SndHeaderPtr),Y        ; 808C
    STA SndStreamHi,X           ; 808E
    STA SndTrackPtr+1           ; 8091
    LDA #$00                    ; 8093
    STA SndLoopCount,X          ; 8095
    LDA #$01                    ; 8098
    STA SndNoteTimer,X          ; 809A
    CPX #$03                    ; 809D
    BEQ B054_80CD               ; 809F
    LDA #$F8                    ; 80A1
    STA SndPeriodHiLast,X       ; 80A3
    CPX #$05                    ; 80A6
    BEQ B054_80CD               ; 80A8
    LDA #$00                    ; 80AA
    STA SndChanMode,X           ; 80AC
    STA SndVolumeLimit,X        ; 80AF
    STA SndPeriodOffset,X       ; 80B2
    CPX #$04                    ; 80B5
    BEQ B054_80CD               ; 80B7
    STA SndTranspose,X          ; 80B9
    CPX #$02                    ; 80BC
    BEQ B054_80CD               ; 80BE
    STA SndAltDuty,X            ; 80C0
    LDA #$01                    ; 80C3
    STA SndPitchEnvDelay,X      ; 80C5
    LDA #$80                    ; 80C8
    STA SndEchoMode,X           ; 80CA
B054_80CD:
    STY SndPtr                  ; 80CD
    LDY #$00                    ; 80CF
    LDA (SndTrackPtr),Y         ; 80D1
    INY                         ; 80D3
    CMP #$10                    ; 80D4
    BCC B054_80DD               ; 80D6
    CPX #$04                    ; 80D8
    BEQ B054_80DD               ; 80DA
    DEY                         ; 80DC
B054_80DD:
    TYA                         ; 80DD
    STA SndChanFlags,X          ; 80DE
    LDY SndPtr                  ; 80E1
    LDA SndCurSound             ; 80E3
    STA SndChanSound,X          ; 80E6
B054_80E9:
    DEC SndTrackCount           ; 80E9
    BMI B054_80F0               ; 80EB
    JMP B054_8072               ; 80ED
B054_80F0:
    LDX SndScratch              ; 80F0
    LDY SndScratch+1            ; 80F2
    RTS                         ; 80F4
; data region $0A80F5-$0A80F5 (unused): bank 054 $80F5: opcode of STA $0E5D, the first instruction of the sound driver routine $80F5 whose remaining bytes are the unused region at $0A80F6 (the same routine as ApplySoundMute in the shared engine's copy of this driver); its only caller is the JSR $80F5 at $815F, inside the never-run entry code $8141-$8161 (the unused region at $0A8141, whose own note shows nothing reaches $8141 or $8157); no JSR/JMP operand, branch, table word or lo/hi immediate pair in banks 040-05F gives $80F5 apart from that JSR; its CPU-read flag alone is the discarded read after the RTS at $80F4
    .byte $8D
; data region $0A80F6-$0A8110 (unused): never-run code inside a routine whose bytes before $80F6 are identified: (operand of STA $0E5D), CMP #$00, BEQ $80FF, JMP $8012, LDA $0E0B, BNE $8110, LDA $0E07, BEQ $8110, LDX #$00, LDY #$00, JSR $811B, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 040-05F outside this run gives $80FF, and no decoded code branches into it
    .byte $5D,$0E,$C9,$00,$F0,$03,$4C,$12,$80,$AD,$0B,$0E,$D0,$0C,$AD,$07
    .byte $0E,$F0,$07,$A2,$00,$A0,$00,$20,$1B,$81,$60
B054_8111:
    LDA #$30                    ; 8111
    STA SQ1_VOL,X               ; 8113
    JSR DelayAfterApuWrite      ; 8116
    BNE B054_812D               ; 8119
RewriteSquareRegisters:
; writes a square's volume (WriteChannelVolume) and period ($0EA9, $0E55) again, or volume $30 if the channel is muted ($0E13 & $41 or $0E69)
    LDA SndChanFlags,X          ; 811B
    AND #$41                    ; 811E
    ORA SndMuteFlag             ; 8120
    BNE B054_8111               ; 8123
    LDA SndChanVolume,X         ; 8125
    JSR WriteChannelVolume      ; 8128
    LDX #$00                    ; 812B
B054_812D:
    LDA SndPeriodLoLast,X       ; 812D
    STA SQ1_LO,Y                ; 8130
    JSR DelayAfterApuWrite      ; 8133
    LDA SndPeriodHiLast,X       ; 8136
    ORA #$08                    ; 8139
    STA SQ1_HI,Y                ; 813B
    JMP DelayAfterApuWrite      ; 813E
; data region $0A8141-$0A8161 (unused): never-run code from $8141 (after the JMP at $813E): LDA $0E6A, BEQ $8157, INC $0E70, LDA $0E70, CMP $0E6A, BNE $8157, LDA #$00, STA $0E70, RTS, LDA $0E00, CMP $0E69, BEQ $8162, JSR $80F5 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 040-05F outside this run gives its entry points $8141, $8157 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $AD,$6A,$0E,$F0,$11,$EE,$70,$0E,$AD,$70,$0E,$CD,$6A,$0E,$D0,$06
    .byte $A9,$00,$8D,$70,$0E,$60,$AD,$00,$0E,$CD,$69,$0E,$F0,$03,$20,$F5
    .byte $80
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for every channel whose sound number $0E07,X is not zero; Y = its APU register offset
    LDX #$00                    ; 8162
    LDY #$00                    ; 8164
B054_8166:
    STX SndCurChannel           ; 8166
    STY SndCurRegOffset         ; 8169
    LDA SndChanSound,X          ; 816C
    BEQ B054_8174               ; 816F
    JSR UpdateSoundChannel      ; 8171
B054_8174:
    INX                         ; 8174
    CPX #$06                    ; 8175
    BEQ B054_8180               ; 8177
    LDA B054_8DC6,X             ; 8179
    TAY                         ; 817C
    JMP B054_8166               ; 817D
B054_8180:
    RTS                         ; 8180
UpdateSoundChannel:
; counts down the note length $0E01,X; when it runs out reads the next commands from the channel pointer $0E25/$0E2B, else steps the envelope
    JSR SelectSoundStubY        ; 8181
    LDA SndMuteFlag             ; 8184
    BEQ B054_8190               ; 8187
    LDA SndChanSound,X          ; 8189
    CMP #$27                    ; 818C
    BNE B054_8180               ; 818E
B054_8190:
    DEC SndNoteTimer,X          ; 8190
    BNE B054_81A7               ; 8193
    LDY #$00                    ; 8195
    LDA SndStreamLo,X           ; 8197
    STA SndStreamPtr            ; 819A
    LDA SndStreamHi,X           ; 819C
    STA SndStreamPtr+1          ; 819F
    LDA SndChanFlags,X          ; 81A1
    JMP ReadChannelCommands     ; 81A4
B054_81A7:
    CPX #$02                    ; 81A7
    BEQ B054_821C               ; 81A9
    BCS B054_8180               ; 81AB
    LDA SndChanFlags,X          ; 81AD
    AND #$41                    ; 81B0
    BNE B054_8180               ; 81B2
    LDA SndEchoMode,X           ; 81B4
    BMI B054_81DD               ; 81B7
    LDA SndChanTempo,X          ; 81B9
    STA SndPtr                  ; 81BC
    LDA SndEchoMode,X           ; 81BE
    AND #$10                    ; 81C1
    BEQ B054_81CA               ; 81C3
    LDA SndPtr                  ; 81C5
    ASL A                       ; 81C7
    STA SndPtr                  ; 81C8
B054_81CA:
    LDA SndNoteTimer,X          ; 81CA
B054_81CD:
    SEC                         ; 81CD
    SBC SndPtr                  ; 81CE
    BEQ B054_820C               ; 81D0
    BCS B054_81CD               ; 81D2
B054_81D4:
    LDA SndChanFlags,X          ; 81D4
    AND #$06                    ; 81D7
    CMP #$06                    ; 81D9
    BEQ B054_81EC               ; 81DB
B054_81DD:
    LDA SndChanMode,X           ; 81DD
    AND #$10                    ; 81E0
    BEQ B054_81EC               ; 81E2
    DEC SndPitchEnvDelay,X      ; 81E4
    BNE B054_81EC               ; 81E7
    INC SndPitchEnvDelay,X      ; 81E9
B054_81EC:
    DEC SndVolEnvDelay,X        ; 81EC
    BNE B054_820B               ; 81EF
    INC SndVolEnvDelay,X        ; 81F1
    JSR CheckNoteRelease        ; 81F4
    LDA SndChanFlags,X          ; 81F7
    AND #$06                    ; 81FA
    TAY                         ; 81FC
    LDA B054_8DCC,Y             ; 81FD
    STA SndPtr                  ; 8200
    INY                         ; 8202
    LDA B054_8DCC,Y             ; 8203
    STA SndPtr+1                ; 8206
    JMP (SndPtr)                ; 8208
B054_820B:
    RTS                         ; 820B
B054_820C:
    LDA SndNotePeriodLo,X       ; 820C
    STA SndPeriod               ; 820F
    LDA SndNotePeriodHi,X       ; 8211
    STA SndPeriod+1             ; 8214
    JSR StorePeriodHistory      ; 8216
    JMP B054_81D4               ; 8219
B054_821C:
    INC SndTriangleTick         ; 821C
    LDA SndTriangleTick         ; 821F
    AND #$40                    ; 8222
    BNE B054_8247               ; 8224
    LDA SndTriangleTick         ; 8226
    AND #$0F                    ; 8229
    BNE B054_8247               ; 822B
    LDA SndNoteLevel,X          ; 822D
    BEQ B054_8247               ; 8230
    CMP #$80                    ; 8232
    BCS B054_8247               ; 8234
    LDA SndTriLinear            ; 8236
    SEC                         ; 8239
    SBC #$40                    ; 823A
    BCC B054_8247               ; 823C
    STA SndTriLinear            ; 823E
; data region $0A8241-$0A8246 (code): STA $4008 / JSR $8CAA after STA SndTriLinear at $823E: the path when the BCC at $823C is not taken (triangle channel set-up)
    STA TRI_LINEAR              ; 8241
    JSR DelayAfterApuWrite      ; 8244
B054_8247:
    RTS                         ; 8247
StepVolumeEnvelope:
; envelope $0E97,X (table at $8E44), position $0E9B,X: high nibble = duration $0E99, low nibble - fade $0EBF = volume; $FB-$FF loop/end codes
    LDA SndVolEnvelope,X        ; 8248
    ASL A                       ; 824B
    TAY                         ; 824C
    LDA B054_8E44,Y             ; 824D
    STA SndPtr                  ; 8250
    INY                         ; 8252
    LDA B054_8E44,Y             ; 8253
    STA SndPtr+1                ; 8256
B054_8258:
    LDA SndVolEnvStep,X         ; 8258
    TAY                         ; 825B
    LDA (SndPtr),Y              ; 825C
    CMP #$FB                    ; 825E
    BCS B054_82BD               ; 8260
    CMP #$10                    ; 8262
    BCC B054_826D               ; 8264
    LSR A                       ; 8266
    LSR A                       ; 8267
    LSR A                       ; 8268
    LSR A                       ; 8269
    STA SndVolEnvDelay,X        ; 826A
B054_826D:
    INC SndVolEnvStep,X         ; 826D
    LDA (SndPtr),Y              ; 8270
    AND #$0F                    ; 8272
    BEQ SetChannelVolume        ; 8274
    SEC                         ; 8276
    SBC SndVolumeDrop,X         ; 8277
    BCC B054_8280               ; 827A
    BEQ B054_8280               ; 827C
    BNE SetChannelVolume        ; 827E
B054_8280:
    LDA #$01                    ; 8280
SetChannelVolume:
; A -> $0E5B,X, then WriteChannelVolume
    STA SndChanVolume,X         ; 8282
WriteChannelVolume:
; volume minus attenuation $0E6D,X (at least 1), OR duty $0E67,X, to the channel's APU volume register
    ORA SndChanVolume,X         ; 8285
    BEQ B054_8292               ; 8288
    SEC                         ; 828A
    SBC SndVolumeLimit,X        ; 828B
    BCC B054_82AF               ; 828E
    BEQ B054_82AF               ; 8290
B054_8292:
    STA SndPtr                  ; 8292
    LDA SndChanMode,X           ; 8294
    AND #$20                    ; 8297
    BNE B054_82B3               ; 8299
    LDA SndPtr                  ; 829B
    ORA SndChanDuty,X           ; 829D
B054_82A0:
    JSR GetApuRegOffset         ; 82A0
    BCS B054_82AB               ; 82A3
    STA SQ1_VOL,X               ; 82A5
    JSR DelayAfterApuWrite      ; 82A8
B054_82AB:
    LDX SndCurChannel           ; 82AB
    RTS                         ; 82AE
B054_82AF:
    LDA #$01                    ; 82AF
    BNE B054_8292               ; 82B1
B054_82B3:
    LDA SndAltDuty,X            ; 82B3
    AND #$F0                    ; 82B6
    ORA SndPtr                  ; 82B8
    JMP B054_82A0               ; 82BA
B054_82BD:
    CMP #$FE                    ; 82BD
    BEQ B054_82CF               ; 82BF
    BCS B054_8342               ; 82C1
    INC SndVolEnvStep,X         ; 82C3
    LDA SndVolEnvStep,X         ; 82C6
    STA SndVolEnvLoopStep,X     ; 82C9
    JMP B054_8258               ; 82CC
B054_82CF:
    INY                         ; 82CF
    INC SndVolEnvLoopCount,X    ; 82D0
    LDA (SndPtr),Y              ; 82D3
    CMP SndVolEnvLoopCount,X    ; 82D5
    BNE B054_82EB               ; 82D8
    LDA #$00                    ; 82DA
    STA SndVolEnvLoopCount,X    ; 82DC
    STA SndVolEnvLoopStep,X     ; 82DF
    INC SndVolEnvStep,X         ; 82E2
    INC SndVolEnvStep,X         ; 82E5
    JMP B054_8258               ; 82E8
B054_82EB:
    LDA SndVolEnvLoopStep,X     ; 82EB
    STA SndVolEnvStep,X         ; 82EE
    JMP B054_8258               ; 82F1
B054_82F4:
; data region $0A82F4-$0A8307 (code): volume-envelope handler: entry 1 of the jump table $8DCC (word at $8DCE, indexed by channel flags &6); DEC $0E9B,X ... INC $0E5B,X / RTS
    DEC SndVolEnvStep,X         ; 82F4
    BMI B054_8342               ; 82F7
    DEC SndChanVolume,X         ; 82F9
    BMI B054_8304               ; 82FC
    LDA SndChanVolume,X         ; 82FE
    JMP SetChannelVolume        ; 8301
B054_8304:
    INC SndChanVolume,X         ; 8304
    RTS                         ; 8307
B054_8308:
    LDA SndChanFlags,X          ; 8308
    AND #$02                    ; 830B
    BNE B054_8359               ; 830D
CheckNoteRelease:
; once the note length left $0E01,X drops below the release point $0EA1,X sets bits 1-2 of the channel flags $0E13,X
    LDA SndChanFlags,X          ; 830F
    AND #$06                    ; 8312
    CMP #$06                    ; 8314
    BEQ B054_834C               ; 8316
    LDA SndNoteTimer,X          ; 8318
    CMP SndReleaseTime,X        ; 831B
    BCS B054_834C               ; 831E
    LDA SndChanFlags,X          ; 8320
    ORA #$06                    ; 8323
    STA SndChanFlags,X          ; 8325
    LDA SndAltDuty,X            ; 8328
    AND #$0C                    ; 832B
    BNE B054_834D               ; 832D
    JMP SelectReleaseVolumeFlags; 832F
SelectReleaseVolumeFlags:
; at the release: sets $0E72,X bit 5 when bit 1 of $0EB9,X is set (WriteChannelVolume then uses the high nibble of $0EB9,X instead of the duty)
    LDA SndAltDuty,X            ; 8332
    AND #$02                    ; 8335
    BEQ B054_8341               ; 8337
    LDA SndChanMode,X           ; 8339
    ORA #$20                    ; 833C
    STA SndChanMode,X           ; 833E
B054_8341:
    RTS                         ; 8341
B054_8342:
    LDA SndChanFlags,X          ; 8342
    ORA #$04                    ; 8345
    AND #$FD                    ; 8347
    STA SndChanFlags,X          ; 8349
B054_834C:
    RTS                         ; 834C
B054_834D:
    LSR A                       ; 834D
    LSR A                       ; 834E
    STA SndPtr                  ; 834F
    JSR SelectReleaseVolumeFlags; 8351
    LDA SndPtr                  ; 8354
    JMP SetChannelVolume        ; 8356
B054_8359:
    LDA SndEchoMode,X           ; 8359
    BMI B054_8388               ; 835C
    STY SndPtr                  ; 835E
    LDA SndEchoMode,X           ; 8360
    AND #$0F                    ; 8363
    STA SndScratch              ; 8365
    LDA SndPeriodHistIndex,X    ; 8367
    SEC                         ; 836A
    SBC #$01                    ; 836B
    AND #$03                    ; 836D
    SEC                         ; 836F
    SBC SndScratch              ; 8370
    AND #$03                    ; 8372
    CPX #$01                    ; 8374
    BNE B054_837A               ; 8376
    ORA #$04                    ; 8378
B054_837A:
    TAY                         ; 837A
    LDA SndPeriodHistLo,Y       ; 837B
    STA SndPeriod               ; 837E
    LDA SndPeriodHistHi,Y       ; 8380
    STA SndPeriod+1             ; 8383
    JSR WriteFullChannelPeriod  ; 8385
B054_8388:
    LDA SndAltDuty,X            ; 8388
    AND #$0C                    ; 838B
    BNE B054_834C               ; 838D
    LDA SndVolEnvelope,X        ; 838F
    BMI B054_83B9               ; 8392
    LDA SndVolEnvStep,X         ; 8394
    BMI B054_83B9               ; 8397
    DEC SndFadeTimer,X          ; 8399
    BEQ B054_83A1               ; 839C
    JMP StepVolumeEnvelope      ; 839E
B054_83A1:
    INC SndVolumeDrop,X         ; 83A1
    LDA SndVolumeDrop,X         ; 83A4
    CMP #$10                    ; 83A7
    BCC B054_83B0               ; 83A9
    LDA #$0F                    ; 83AB
    STA SndVolumeDrop,X         ; 83AD
B054_83B0:
    LDA SndFadeRate,X           ; 83B0
    STA SndFadeTimer,X          ; 83B3
    JMP StepVolumeEnvelope      ; 83B6
B054_83B9:
    DEC SndFadeTimer,X          ; 83B9
    BNE B054_834C               ; 83BC
    LDA SndFadeRate,X           ; 83BE
    STA SndFadeTimer,X          ; 83C1
    DEC SndChanVolume,X         ; 83C4
    BMI B054_83D2               ; 83C7
    LDA #$01                    ; 83C9
    CMP SndChanVolume,X         ; 83CB
    BEQ B054_83D2               ; 83CE
    BCS B054_83D8               ; 83D0
B054_83D2:
    LDA SndChanVolume,X         ; 83D2
    JMP WriteChannelVolume      ; 83D5
B054_83D8:
    INC SndChanVolume,X         ; 83D8
    RTS                         ; 83DB
UpdatePitchEnvelope:
; pitch envelope $0EB1,X (table $8E44) at step $0EB3,X: below 8 adds, from 8 subtracts the scaled step to/from the period $0E91/$0E94 (ScalePitchStep); $FB-$FF loop and end codes
    LDA SndPitchEnvelope,X      ; 83DC
    ASL A                       ; 83DF
    TAY                         ; 83E0
    LDA B054_8E44,Y             ; 83E1
    STA SndPtr                  ; 83E4
    INY                         ; 83E6
    LDA B054_8E44,Y             ; 83E7
    STA SndPtr+1                ; 83EA
    LDA SndPitchEnvStep,X       ; 83EC
    TAY                         ; 83EF
    LDA (SndPtr),Y              ; 83F0
    CMP #$FB                    ; 83F2
    BCS B054_8468               ; 83F4
    CMP #$10                    ; 83F6
    BCC B054_8401               ; 83F8
    LSR A                       ; 83FA
    LSR A                       ; 83FB
    LSR A                       ; 83FC
    LSR A                       ; 83FD
    STA SndPitchEnvDelay,X      ; 83FE
B054_8401:
    INC SndPitchEnvStep,X       ; 8401
    LDA (SndPtr),Y              ; 8404
    AND #$0F                    ; 8406
    STA SndPtr                  ; 8408
    CMP #$08                    ; 840A
    BCS B054_8415               ; 840C
    JSR ScalePitchStep          ; 840E
    JSR AddPitchStep            ; 8411
    RTS                         ; 8414
B054_8415:
    LDA #$10                    ; 8415
    SEC                         ; 8417
    SBC SndPtr                  ; 8418
    STA SndPtr                  ; 841A
    JSR ScalePitchStep          ; 841C
    JSR SubtractPitchStep       ; 841F
    RTS                         ; 8422
ScalePitchStep:
; $A2 = $A2 times $0EAF,X by repeated addition; X reloaded from $0E58
    LDA SndPitchEnvScale,X      ; 8423
    TAX                         ; 8426
    LDA SndPtr                  ; 8427
B054_8429:
    DEX                         ; 8429
    BEQ B054_8432               ; 842A
    CLC                         ; 842C
    ADC SndPtr                  ; 842D
    JMP B054_8429               ; 842F
B054_8432:
    LDX SndCurChannel           ; 8432
    STA SndPtr                  ; 8435
    RTS                         ; 8437
AddPitchStep:
; $AC/$AD = period $0E91/$0E94,X + A
    CLC                         ; 8438
    ADC SndNotePeriodLo,X       ; 8439
    STA SndPeriod               ; 843C
    BCC B054_8448               ; 843E
    LDA SndNotePeriodHi,X       ; 8440
    STA SndPeriod+1             ; 8443
    INC SndPeriod+1             ; 8445
    RTS                         ; 8447
B054_8448:
    LDA SndNotePeriodHi,X       ; 8448
    STA SndPeriod+1             ; 844B
    RTS                         ; 844D
SubtractPitchStep:
; $AC/$AD = period $0E91/$0E94,X - $A2
    LDA SndNotePeriodLo,X       ; 844E
    SEC                         ; 8451
    SBC SndPtr                  ; 8452
    BCS B054_8460               ; 8454
    STA SndPeriod               ; 8456
    LDA SndNotePeriodHi,X       ; 8458
    STA SndPeriod+1             ; 845B
    DEC SndPeriod+1             ; 845D
    RTS                         ; 845F
B054_8460:
    STA SndPeriod               ; 8460
    LDA SndNotePeriodHi,X       ; 8462
    STA SndPeriod+1             ; 8465
    RTS                         ; 8467
B054_8468:
    CMP #$FE                    ; 8468
    BEQ B054_847A               ; 846A
    BCS B054_849F               ; 846C
    INC SndPitchEnvStep,X       ; 846E
    LDA SndPitchEnvStep,X       ; 8471
    STA SndPitchEnvLoopStep,X   ; 8474
    JMP UpdatePitchEnvelope     ; 8477
B054_847A:
    INY                         ; 847A
    INC SndPitchEnvLoopCount,X  ; 847B
    LDA (SndPtr),Y              ; 847E
    CMP SndPitchEnvLoopCount,X  ; 8480
    BNE B054_8496               ; 8483
    LDA #$00                    ; 8485
    STA SndPitchEnvLoopCount,X  ; 8487
    STA SndPitchEnvLoopStep,X   ; 848A
    INC SndPitchEnvStep,X       ; 848D
    INC SndPitchEnvStep,X       ; 8490
    JMP UpdatePitchEnvelope     ; 8493
B054_8496:
    LDA SndPitchEnvLoopStep,X   ; 8496
    STA SndPitchEnvStep,X       ; 8499
    JMP UpdatePitchEnvelope     ; 849C
B054_849F:
    LDA #$FF                    ; 849F
    STA SndPitchEnvDelay,X      ; 84A1
    RTS                         ; 84A4
ReadChannelCommands:
; channel flags $0E13,X bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0; data at ($A0),Y
    LSR A                       ; 84A5
    BCC ParseCommandsFormat0    ; 84A6
    JMP ParseCommandsFormat1    ; 84A8
ParseCommandsFormat0:
; channel data with $0E13 bit 0 clear: $C0-$FF commands through the table at $8DE0, other bytes are notes
    LDA SndCurChannel           ; 84AB
    CMP #$03                    ; 84AE
    BEQ B054_84D8               ; 84B0
    LDA (SndStreamPtr),Y        ; 84B2
    AND #$F0                    ; 84B4
    CMP #$C0                    ; 84B6
    BCS B054_84BD               ; 84B8
    JMP StartNote               ; 84BA
B054_84BD:
    AND #$30                    ; 84BD
    LSR A                       ; 84BF
    LSR A                       ; 84C0
    LSR A                       ; 84C1
    TAX                         ; 84C2
    LDA B054_8DE0,X             ; 84C3
    STA SndPtr                  ; 84C6
    INX                         ; 84C8
    LDA B054_8DE0,X             ; 84C9
    STA SndPtr+1                ; 84CC
    LDX SndCurChannel           ; 84CE
    LDA (SndStreamPtr),Y        ; 84D1
    AND #$0F                    ; 84D3
    JMP (SndPtr)                ; 84D5
B054_84D8:
    LDA (SndStreamPtr),Y        ; 84D8
    AND #$F0                    ; 84DA
    CMP #$F0                    ; 84DC
    BNE B054_84EE               ; 84DE
    LDA (SndStreamPtr),Y        ; 84E0
    AND #$0F                    ; 84E2
    CMP #$0B                    ; 84E4
    BCS B054_84EB               ; 84E6
    JMP SetNoteLengthFromData   ; 84E8
B054_84EB:
    JMP RunFlowCommand          ; 84EB
B054_84EE:
    CMP #$E0                    ; 84EE
    BEQ B054_8534               ; 84F0
    CMP #$D0                    ; 84F2
    BEQ B054_84F9               ; 84F4
    JMP SetNoteLengthFromData   ; 84F6
B054_84F9:
    LDA (SndStreamPtr),Y        ; 84F9
    AND #$0F                    ; 84FB
    STA SndChanTempo,X          ; 84FD
    LDA SndChanFlags,X          ; 8500
    AND #$7F                    ; 8503
    STA SndChanFlags,X          ; 8505
    INY                         ; 8508
    JMP B054_84D8               ; 8509
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; 850C
    LSR A                       ; 850E
    LSR A                       ; 850F
    LSR A                       ; 8510
    LSR A                       ; 8511
    CMP #$0F                    ; 8512
    BNE B054_851C               ; 8514
    LDA #$0F                    ; 8516
    STA SND_CHN                 ; 8518
    RTS                         ; 851B
B054_851C:
    CMP #$0C                    ; 851C
    BNE B054_8521               ; 851E
    RTS                         ; 8520
B054_8521:
    TAX                         ; 8521
    LDA SndChanFlags+3          ; 8522
    BMI B054_855F               ; 8525
    LDA B054_8DBA,X             ; 8527
    LDX SndCurChannel           ; 852A
; data region $0A852D-$0A8533 (code): CMP #$37 / BCS / JMP $8CF9: the noise-drum path of the note handler (sounds $37 and up go to PlayDmcSample, others to PlayDrumSound)
    CMP #$37                    ; 852D
    BCS PlayDmcSample           ; 852F
    JMP PlayDrumSound           ; 8531
B054_8534:
    LDA SndChanFlags,X          ; 8534
    ORA #$80                    ; 8537
    STA SndChanFlags,X          ; 8539
    LDA (SndStreamPtr),Y        ; 853C
    AND #$0F                    ; 853E
    CMP #$04                    ; 8540
    BNE B054_854D               ; 8542
    LDA #$03                    ; 8544
    STA SndDrumKitOffset        ; 8546
B054_8549:
    INY                         ; 8549
    JMP B054_84D8               ; 854A
B054_854D:
    CMP #$03                    ; 854D
    BNE B054_8556               ; 854F
    LDA #$0F                    ; 8551
    STA SndDrumKitOffset        ; 8553
B054_8556:
    BNE B054_8549               ; 8556
    LDA #$1B                    ; 8558
    STA SndDrumKitOffset        ; 855A
    BNE B054_8549               ; 855D
B054_855F:
    TXA                         ; 855F
    CLC                         ; 8560
    ADC SndDrumKitOffset        ; 8561
    BNE B054_856F               ; 8564
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 8566
    SBC #$35                    ; 8567
    STA SndCurSound             ; 8569
    LDA SndCurSound             ; 856C
B054_856F:
    ASL A                       ; 856F
    ASL A                       ; 8570
    TAX                         ; 8571
    LDA #$0F                    ; 8572
    STA SND_CHN                 ; 8574
    LDA B054_900E,X             ; 8577
    STA DMC_FREQ                ; 857A
    LDA B054_900F,X             ; 857D
    STA DMC_RAW                 ; 8580
    LDA B054_9010,X             ; 8583
    STA DMC_START               ; 8586
    LDA B054_9011,X             ; 8589
    STA DMC_LEN                 ; 858C
    LDA #$1F                    ; 858F
    STA SND_CHN                 ; 8591
    LDX #$03                    ; 8594
    RTS                         ; 8596
ParseCommandsFormat1:
; channel data with $0E13 bit 0 set: $F0-$FA notes, $FB-$FF flow commands (RunFlowCommand), high nibble 0 sets length/duty/sweep
    LDA (SndStreamPtr),Y        ; 8597
    CMP #$E6                    ; 8599
    BCS B054_85A0               ; 859B
    JMP B054_85B5               ; 859D
B054_85A0:
    CMP #$F0                    ; 85A0
    BCC B054_85B1               ; 85A2
    AND #$0F                    ; 85A4
    CMP #$0B                    ; 85A6
    BCC B054_85AD               ; 85A8
    JMP RunFlowCommand          ; 85AA
B054_85AD:
    LDA (SndStreamPtr),Y        ; 85AD
    BNE B054_85B5               ; 85AF
B054_85B1:
    CPX #$05                    ; 85B1
    BEQ B054_85B5               ; 85B3
B054_85B5:
    AND #$F0                    ; 85B5
    CMP #$00                    ; 85B7
    BNE B054_862E               ; 85B9
    LDA (SndStreamPtr),Y        ; 85BB
    AND #$0F                    ; 85BD
    BNE B054_85C4               ; 85BF
    JMP B054_862E               ; 85C1
B054_85C4:
    STA SndChanTempo,X          ; 85C4
    LDA SndChanFlags,X          ; 85C7
    AND #$F9                    ; 85CA
    STA SndChanFlags,X          ; 85CC
    INY                         ; 85CF
    LDA (SndStreamPtr),Y        ; 85D0
    CPX #$02                    ; 85D2
    BEQ B054_861C               ; 85D4
    CPX #$05                    ; 85D6
    BNE B054_85E2               ; 85D8
    LDA #$30                    ; 85DA
    STA SndChanDuty,X           ; 85DC
    JMP B054_8626               ; 85DF
B054_85E2:
    STA SndChanDuty,X           ; 85E2
    INY                         ; 85E5
    LDA (SndStreamPtr),Y        ; 85E6
    CMP #$88                    ; 85E8
    BEQ B054_860F               ; 85EA
    LDA SndChanFlags,X          ; 85EC
    ORA #$80                    ; 85EF
    STA SndChanFlags,X          ; 85F1
    LDA (SndStreamPtr),Y        ; 85F4
B054_85F6:
    CPX #$04                    ; 85F6
    BNE B054_85FD               ; 85F8
    STA SndSweepCh4             ; 85FA
B054_85FD:
    JSR GetApuRegOffset         ; 85FD
    BCS B054_8608               ; 8600
    STA SQ1_SWEEP,X             ; 8602
    JSR DelayAfterApuWrite      ; 8605
B054_8608:
    LDX SndCurChannel           ; 8608
    INY                         ; 860B
B054_860C:
    JMP ParseCommandsFormat1    ; 860C
B054_860F:
    LDA SndChanFlags,X          ; 860F
    AND #$7F                    ; 8612
    STA SndChanFlags,X          ; 8614
    LDA #$7F                    ; 8617
    JMP B054_85F6               ; 8619
B054_861C:
    STA TRI_LINEAR              ; 861C
    JSR DelayAfterApuWrite      ; 861F
    INY                         ; 8622
    JMP ParseCommandsFormat1    ; 8623
B054_8626:
    CMP #$00                    ; 8626
    BNE B054_860C               ; 8628
    INY                         ; 862A
    JMP ParseCommandsFormat1    ; 862B
B054_862E:
    CPX #$05                    ; 862E
    BNE B054_8639               ; 8630
    LDA (SndStreamPtr),Y        ; 8632
    CMP #$10                    ; 8634
    BNE B054_8639               ; 8636
    INY                         ; 8638
B054_8639:
    LDA SndChanTempo,X          ; 8639
    STA SndNoteTimer,X          ; 863C
    LDA (SndStreamPtr),Y        ; 863F
    CPX #$02                    ; 8641
    BEQ B054_8668               ; 8643
    LSR A                       ; 8645
    LSR A                       ; 8646
    LSR A                       ; 8647
    LSR A                       ; 8648
    STA SndNoteLevel,X          ; 8649
    CPX #$05                    ; 864C
    BEQ B054_865A               ; 864E
    LDA SndChanDuty,X           ; 8650
    AND #$10                    ; 8653
    BEQ B054_8684               ; 8655
    LDA SndNoteLevel,X          ; 8657
B054_865A:
    ORA SndChanDuty,X           ; 865A
B054_865D:
    JSR GetApuRegOffset         ; 865D
    BCS B054_8668               ; 8660
    STA SQ1_VOL,X               ; 8662
    JSR DelayAfterApuWrite      ; 8665
B054_8668:
    LDX SndCurChannel           ; 8668
    LDA (SndStreamPtr),Y        ; 866B
    AND #$0F                    ; 866D
    CPX #$05                    ; 866F
    BEQ B054_867C               ; 8671
    STA SndPeriod+1             ; 8673
    LDA (SndStreamPtr),Y        ; 8675
    BEQ B054_867C               ; 8677
    INY                         ; 8679
    LDA (SndStreamPtr),Y        ; 867A
B054_867C:
    STA SndPeriod               ; 867C
    JSR WriteChannelPeriod      ; 867E
    JMP AdvanceChannelPointer   ; 8681
B054_8684:
    LDA SndChanDuty,X           ; 8684
    JMP B054_865D               ; 8687
StartTriangleNote:
; triangle note (reached by JMP from StartNote for channel 2): linear counter from the channel setting times the low nibble + 1 ($90 on overflow) to TRI_LINEAR, then the period as StartNote (same code as StartTriangleNote in other games)
    LDA (SndStreamPtr),Y        ; 868A
    AND #$0F                    ; 868C
    TAX                         ; 868E
    INX                         ; 868F
    LDA #$00                    ; 8690
    STA SndTriangleTick         ; 8692
    LDA SndNoteLevel+2          ; 8695
    STA SndPtr                  ; 8698
    BEQ B054_86B3               ; 869A
    CMP #$80                    ; 869C
    BCS B054_86CA               ; 869E
    INC SndPtr                  ; 86A0
    LDA SndPtr                  ; 86A2
B054_86A4:
    DEX                         ; 86A4
    BEQ B054_86AF               ; 86A5
    CLC                         ; 86A7
    ADC SndPtr                  ; 86A8
    BCS B054_86B3               ; 86AA
    JMP B054_86A4               ; 86AC
B054_86AF:
    CMP #$80                    ; 86AF
    BCC B054_86B5               ; 86B1
B054_86B3:
    LDA #$90                    ; 86B3
B054_86B5:
    STA TRI_LINEAR              ; 86B5
    JSR DelayAfterApuWrite      ; 86B8
    STA SndTriLinear            ; 86BB
    LDX SndCurChannel           ; 86BE
    LDA SndChanMode,X           ; 86C1
    BPL B054_86C7               ; 86C4
    RTS                         ; 86C6
B054_86C7:
    JMP B054_8768               ; 86C7
B054_86CA:
    SEC                         ; 86CA
    SBC #$80                    ; 86CB
    JMP B054_86B5               ; 86CD
B054_86D0:
    LDA #$01                    ; 86D0
    STA SndVolEnvDelay,X        ; 86D2
    LDA SndNoteLevel,X          ; 86D5
    JSR SetChannelVolume        ; 86D8
    LDA SndVolEnvelope,X        ; 86DB
    AND #$0F                    ; 86DE
    STA SndVolEnvStep,X         ; 86E0
    LDA SndChanFlags,X          ; 86E3
    AND #$BB                    ; 86E6
    ORA #$02                    ; 86E8
    STA SndChanFlags,X          ; 86EA
    LDA SndChanMode,X           ; 86ED
    AND #$DF                    ; 86F0
    STA SndChanMode,X           ; 86F2
    JMP B054_8768               ; 86F5
SelectNoteVolumeFlags:
; at a note start: $0E72,X bit 5 = bit 0 of $0EB9,X
    LDA SndChanMode,X           ; 86F8
    AND #$DF                    ; 86FB
    STA SndChanMode,X           ; 86FD
    LDA SndAltDuty,X            ; 8700
    LSR A                       ; 8703
    BCC B054_870E               ; 8704
    LDA SndChanMode,X           ; 8706
    ORA #$20                    ; 8709
    STA SndChanMode,X           ; 870B
B054_870E:
    RTS                         ; 870E
B054_870F:
    AND #$7F                    ; 870F
    STA SndScratch              ; 8711
    TXA                         ; 8713
    SEC                         ; 8714
    SBC SndScratch              ; 8715
    BCS B054_8781               ; 8717
    SEC                         ; 8719
    SBC #$E8                    ; 871A
    TAX                         ; 871C
    LDA B054_8DE8,X             ; 871D
    STA SndPeriod               ; 8720
    INX                         ; 8722
    LDA B054_8DE8,X             ; 8723
    STA SndPeriod+1             ; 8726
    JMP B054_878D               ; 8728
StartNote:
; note command (reached by JMP from the command parser): length from the low nibble, envelope restart, period from the note table by the high nibble, WriteChannelPeriod (same code as StartNote in other games)
    JSR SetNoteLengthFromData   ; 872B
    CPX #$02                    ; 872E
    BNE B054_8735               ; 8730
    JMP StartTriangleNote       ; 8732
B054_8735:
    JSR SelectNoteVolumeFlags   ; 8735
    LDA SndVolEnvelope,X        ; 8738
    BMI B054_86D0               ; 873B
    LDA #$00                    ; 873D
    STA SndVolumeDrop,X         ; 873F
    STA SndVolEnvStep,X         ; 8742
    STA SndVolEnvLoopStep,X     ; 8745
    STA SndVolEnvLoopCount,X    ; 8748
    STA SndVolEnvDelay,X        ; 874B
    INC SndVolEnvDelay,X        ; 874E
    STY SndScratch              ; 8751
    JSR StepVolumeEnvelope      ; 8753
    LDY SndScratch              ; 8756
    LDA SndChanFlags,X          ; 8758
    AND #$B9                    ; 875B
    STA SndChanFlags,X          ; 875D
    LDA SndChanMode,X           ; 8760
    AND #$DF                    ; 8763
    STA SndChanMode,X           ; 8765
B054_8768:
    LDA (SndStreamPtr),Y        ; 8768
    AND #$F0                    ; 876A
    LSR A                       ; 876C
    LSR A                       ; 876D
    LSR A                       ; 876E
    TAX                         ; 876F
    TYA                         ; 8770
    PHA                         ; 8771
    LDY SndCurChannel           ; 8772
    LDA SndTranspose,Y          ; 8775
    BEQ B054_8782               ; 8778
    BMI B054_870F               ; 877A
    TXA                         ; 877C
    CLC                         ; 877D
    ADC SndTranspose,Y          ; 877E
B054_8781:
    TAX                         ; 8781
B054_8782:
    LDA B054_8E00,X             ; 8782
    STA SndPeriod               ; 8785
    INX                         ; 8787
    LDA B054_8E00,X             ; 8788
    STA SndPeriod+1             ; 878B
B054_878D:
    PLA                         ; 878D
    TAY                         ; 878E
    LDX SndCurChannel           ; 878F
    LDA SndOctave,X             ; 8792
    TAX                         ; 8795
B054_8796:
    CPX #$05                    ; 8796
    BEQ B054_87A1               ; 8798
    LSR SndPeriod+1             ; 879A
    ROR SndPeriod               ; 879C
    INX                         ; 879E
    BNE B054_8796               ; 879F
B054_87A1:
    LDX SndCurChannel           ; 87A1
    LDA SndPeriod               ; 87A4
    STA SndNotePeriodLo,X       ; 87A6
    LDA SndPeriod+1             ; 87A9
    STA SndNotePeriodHi,X       ; 87AB
    CPX #$02                    ; 87AE
    BEQ B054_87CD               ; 87B0
    LDA SndEchoMode,X           ; 87B2
    BMI B054_87BA               ; 87B5
    JSR StorePeriodHistory      ; 87B7
B054_87BA:
    LDA SndChanMode,X           ; 87BA
    AND #$10                    ; 87BD
    BEQ B054_87CD               ; 87BF
    LDA SndPitchEnvDelaySet,X   ; 87C1
    BNE B054_87CD               ; 87C4
    TYA                         ; 87C6
    PHA                         ; 87C7
    JSR UpdatePitchEnvelope     ; 87C8
    PLA                         ; 87CB
    TAY                         ; 87CC
B054_87CD:
    JSR WriteChannelPeriod      ; 87CD
    JMP AdvanceChannelPointer   ; 87D0
WriteChannelPeriod:
; period $AC/$AD to the channel's APU timer registers (high byte only when it changed, $0E55,X); keeps the low byte in $0EA9,X
    CPX #$05                    ; 87D3
    BEQ WriteFullChannelPeriod  ; 87D5
    JSR ApplyPeriodOffset       ; 87D7
    CPX #$02                    ; 87DA
    BEQ WriteFullChannelPeriod  ; 87DC
    LDA SndChanMode,X           ; 87DE
    AND #$10                    ; 87E1
    BEQ B054_87ED               ; 87E3
    LDA SndPitchEnvDelay,X      ; 87E5
    CMP #$FF                    ; 87E8
    BNE B054_87ED               ; 87EA
    RTS                         ; 87EC
B054_87ED:
    LDA SndPeriod+1             ; 87ED
    CMP SndPeriodHiLast,X       ; 87EF
    BNE B054_8806               ; 87F2
    LDA SndChanFlags,X          ; 87F4
    AND #$81                    ; 87F7
    CMP #$81                    ; 87F9
    BEQ WriteFullChannelPeriod  ; 87FB
    LDA SndChanDuty,X           ; 87FD
    AND #$10                    ; 8800
    BNE B054_8816               ; 8802
WriteFullChannelPeriod:
; entry of WriteChannelPeriod that always writes the high byte: $AD to $0E55,X and the channel's $4003, then $AC to $4002 (low byte kept in $0EA9 for the squares)
    LDA SndPeriod+1             ; 8804
B054_8806:
    STA SndPeriodHiLast,X       ; 8806
    ORA #$08                    ; 8809
    JSR GetApuRegOffset         ; 880B
    BCS B054_8816               ; 880E
    STA SQ1_HI,X                ; 8810
    JSR DelayAfterApuWrite      ; 8813
B054_8816:
    LDA SndPeriod               ; 8816
    LDX SndCurChannel           ; 8818
    CPX #$02                    ; 881B
    BCS B054_8822               ; 881D
    STA SndPeriodLoLast,X       ; 881F
B054_8822:
    JSR GetApuRegOffset         ; 8822
    BCS B054_882D               ; 8825
    STA SQ1_LO,X                ; 8827
    JSR DelayAfterApuWrite      ; 882A
B054_882D:
    LDX SndCurChannel           ; 882D
    RTS                         ; 8830
StorePeriodHistory:
; $AC/$AD into the channel's 4-entry ring $0EC1/$0EC9 (index $0EBD,X, channel 1 at +4; all entries when $0EBB,X bit 6 is set, which it clears); index + 1 mod 4
    STY SndPtr                  ; 8831
    LDA SndPeriodHistIndex,X    ; 8833
    CPX #$01                    ; 8836
    BNE B054_883C               ; 8838
    ORA #$04                    ; 883A
B054_883C:
    TAY                         ; 883C
    LDA SndPeriod+1             ; 883D
    STA SndPeriodHistHi,Y       ; 883F
    LDA SndPeriod               ; 8842
    STA SndPeriodHistLo,Y       ; 8844
    LDA SndEchoMode,X           ; 8847
    AND #$40                    ; 884A
    BEQ B054_8869               ; 884C
    LDA SndEchoMode,X           ; 884E
    AND #$BF                    ; 8851
    STA SndEchoMode,X           ; 8853
    LDA #$03                    ; 8856
    STA SndScratch              ; 8858
B054_885A:
    INY                         ; 885A
    LDA SndPeriod+1             ; 885B
    STA SndPeriodHistHi,Y       ; 885D
    LDA SndPeriod               ; 8860
    STA SndPeriodHistLo,Y       ; 8862
    DEC SndScratch              ; 8865
    BNE B054_885A               ; 8867
B054_8869:
    LDY SndPtr                  ; 8869
    INC SndPeriodHistIndex,X    ; 886B
    LDA SndPeriodHistIndex,X    ; 886E
    AND #$03                    ; 8871
    STA SndPeriodHistIndex,X    ; 8873
    RTS                         ; 8876
ApplyPeriodOffset:
; adds the channel's pitch offset $0E86,X to the period $AC/$AD (bit 7 set: plus the low 7 bits, else minus)
    LDA SndPeriodOffset,X       ; 8877
    STA SndPtr                  ; 887A
    BEQ B054_888F               ; 887C
    BPL B054_8890               ; 887E
    AND #$7F                    ; 8880
    STA SndPtr                  ; 8882
    LDA SndPeriod               ; 8884
    CLC                         ; 8886
    ADC SndPtr                  ; 8887
    STA SndPeriod               ; 8889
    BCC B054_888F               ; 888B
    INC SndPeriod+1             ; 888D
B054_888F:
    RTS                         ; 888F
B054_8890:
    LDA SndPeriod               ; 8890
    SEC                         ; 8892
    SBC SndPtr                  ; 8893
    STA SndPeriod               ; 8895
    BCS B054_889B               ; 8897
    DEC SndPeriod+1             ; 8899
B054_889B:
    RTS                         ; 889B
B054_889C:
    JSR AdvanceChannelPointer   ; 889C
    DEY                         ; 889F
    JMP PlayDrumNote            ; 88A0
SetNoteLengthFromData:
; low nibble of ($A0),Y -> SetNoteLength
    LDA (SndStreamPtr),Y        ; 88A3
    AND #$0F                    ; 88A5
SetNoteLength:
; $0E01,X = base length $0E0D,X times A (A = 0: once); squares also get the release point $0EA1,X (ScaleNoteLength)
    STA SndPtr                  ; 88A7
    BEQ B054_88B8               ; 88A9
    LDA SndChanTempo,X          ; 88AB
B054_88AE:
    CLC                         ; 88AE
    ADC SndChanTempo,X          ; 88AF
    DEC SndPtr                  ; 88B2
    BNE B054_88AE               ; 88B4
    BEQ B054_88BB               ; 88B6
B054_88B8:
    LDA SndChanTempo,X          ; 88B8
B054_88BB:
    STA SndNoteTimer,X          ; 88BB
    CPX #$02                    ; 88BE
    BCS B054_88DD               ; 88C0
    LDA SndChanMode,X           ; 88C2
    AND #$10                    ; 88C5
    BEQ B054_88DD               ; 88C7
    LDA SndPitchEnvDelaySet,X   ; 88C9
    STA SndPitchEnvDelay,X      ; 88CC
    INC SndPitchEnvDelay,X      ; 88CF
    LDA #$00                    ; 88D2
    STA SndPitchEnvStep,X       ; 88D4
    STA SndPitchEnvLoopCount,X  ; 88D7
    STA SndPitchEnvLoopStep,X   ; 88DA
B054_88DD:
    CPX #$02                    ; 88DD
    BEQ B054_88F3               ; 88DF
    CPX #$03                    ; 88E1
    BEQ B054_889C               ; 88E3
    LDA SndReleaseFraction,X    ; 88E5
    JSR ScaleNoteLength         ; 88E8
    STA SndReleaseTime,X        ; 88EB
    LDA #$01                    ; 88EE
    STA SndFadeTimer,X          ; 88F0
B054_88F3:
    RTS                         ; 88F3
ScaleNoteLength:
; ($0E01,X * (A & $0F)) / 16 -> A
    AND #$0F                    ; 88F4
    STA SndPtr                  ; 88F6
    LDA #$00                    ; 88F8
    STA SndScratch              ; 88FA
    STA SndScratch+1            ; 88FC
B054_88FE:
    DEC SndPtr                  ; 88FE
    BMI B054_8910               ; 8900
    CLC                         ; 8902
    LDA SndNoteTimer,X          ; 8903
    ADC SndScratch              ; 8906
    STA SndScratch              ; 8908
    BCC B054_88FE               ; 890A
    INC SndScratch+1            ; 890C
    BNE B054_88FE               ; 890E
B054_8910:
    ASL A                       ; 8910
    ROL SndScratch+1            ; 8911
    ASL A                       ; 8913
    ROL SndScratch+1            ; 8914
    ASL A                       ; 8916
    ROL SndScratch+1            ; 8917
    ASL A                       ; 8919
    ROL SndScratch+1            ; 891A
    LDA SndScratch+1            ; 891C
    RTS                         ; 891E
GetApuRegOffset:
; X = channel -> APU register offset (table $8DC6: 0,4,8,$C,0,$C); carry set for channel 0 while channel 4 ($0E0B) plays
    PHA                         ; 891F
    CPX #$00                    ; 8920
    BEQ B054_892B               ; 8922
B054_8924:
    CLC                         ; 8924
B054_8925:
    LDA B054_8DC6,X             ; 8925
    TAX                         ; 8928
    PLA                         ; 8929
    RTS                         ; 892A
B054_892B:
    LDA SndChanSound+4          ; 892B
    BEQ B054_8924               ; 892E
    SEC                         ; 8930
    BNE B054_8925               ; 8931
B054_8933:
    JSR SetNoteLength           ; 8933
    LDA #$00                    ; 8936
    CPX #$02                    ; 8938
    BNE B054_8942               ; 893A
    JSR SilenceTriangle         ; 893C
    JMP B054_894F               ; 893F
B054_8942:
    LDA #$30                    ; 8942
    JSR GetApuRegOffset         ; 8944
    BCS B054_894F               ; 8947
    STA SQ1_VOL,X               ; 8949
    JSR DelayAfterApuWrite      ; 894C
B054_894F:
    LDX SndCurChannel           ; 894F
    LDA SndChanFlags,X          ; 8952
    ORA #$40                    ; 8955
    STA SndChanFlags,X          ; 8957
    JMP AdvanceChannelPointer   ; 895A
B054_895D:
    STA SndChanTempo,X          ; 895D
    INY                         ; 8960
    LDA (SndStreamPtr),Y        ; 8961
    CPX #$02                    ; 8963
    BEQ B054_89BC               ; 8965
    AND #$F0                    ; 8967
    STA SndChanDuty,X           ; 8969
    LDA (SndStreamPtr),Y        ; 896C
    AND #$0F                    ; 896E
    STA SndNoteLevel,X          ; 8970
    INY                         ; 8973
    LDA (SndStreamPtr),Y        ; 8974
    AND #$40                    ; 8976
    BNE B054_897F               ; 8978
    LDA (SndStreamPtr),Y        ; 897A
    JMP B054_898B               ; 897C
B054_897F:
    LDA SndChanMode,X           ; 897F
    ORA #$80                    ; 8982
    STA SndChanMode,X           ; 8984
    LDA (SndStreamPtr),Y        ; 8987
    AND #$BF                    ; 8989
B054_898B:
    STA SndVolEnvelope,X        ; 898B
    BPL B054_8994               ; 898E
    LDA #$00                    ; 8990
    BEQ B054_8997               ; 8992
B054_8994:
    LDA SndNoteLevel,X          ; 8994
B054_8997:
    STA SndVolumeLimit,X        ; 8997
    INY                         ; 899A
B054_899B:
    LDA (SndStreamPtr),Y        ; 899B
    AND #$0F                    ; 899D
    STA SndReleaseFraction,X    ; 899F
    LDA (SndStreamPtr),Y        ; 89A2
    LSR A                       ; 89A4
    LSR A                       ; 89A5
    LSR A                       ; 89A6
    LSR A                       ; 89A7
    STA SndFadeRate,X           ; 89A8
    LDA SndFadeRate,X           ; 89AB
    BNE B054_89B5               ; 89AE
    LDA #$01                    ; 89B0
    STA SndFadeRate,X           ; 89B2
B054_89B5:
    STA SndFadeTimer,X          ; 89B5
    INY                         ; 89B8
    JMP ParseCommandsFormat0    ; 89B9
B054_89BC:
    STA SndNoteLevel+2          ; 89BC
    INY                         ; 89BF
    JMP ParseCommandsFormat0    ; 89C0
B054_89C3:
    STA SndPtr                  ; 89C3
    LDA SndChanMode,X           ; 89C5
    AND #$7F                    ; 89C8
    STA SndChanMode,X           ; 89CA
    LDA SndPtr                  ; 89CD
    CMP #$06                    ; 89CF
    BCS B054_89DA               ; 89D1
    STA SndOctave,X             ; 89D3
    INY                         ; 89D6
    JMP ParseCommandsFormat0    ; 89D7
B054_89DA:
    AND #$0F                    ; 89DA
    SEC                         ; 89DC
    SBC #$06                    ; 89DD
    ASL A                       ; 89DF
    TAX                         ; 89E0
    LDA B054_89F2,X             ; 89E1
    STA SndPtr                  ; 89E4
    INX                         ; 89E6
    LDA B054_89F2,X             ; 89E7
    STA SndPtr+1                ; 89EA
    LDX SndCurChannel           ; 89EC
    JMP (SndPtr)                ; 89EF
B054_89F2:
; data region $0A89F2-$0A8A05 (table): sound command jump table at $89F2 (bank 054), 10 words for commands with low nibble 6-F: the $C0-$FF command dispatch at $84BD (table $8DE0) reaches $89C3 with A = byte & $0F; values >= 6 index LDA $89F2,X / $89F3,X at $89E1 with (A & $0F - 6) * 2, then JMP ($00A2)
    .addr B054_8A06             ; 89F2
    .addr B054_8A1D             ; 89F4
    .addr B054_8A2F             ; 89F6
    .addr B054_8A33             ; 89F8
    .addr B054_8A65             ; 89FA
    .addr B054_8A78             ; 89FC
    .byte $C8,$8A,$F8,$8A,$05,$8B,$F8,$8A
B054_8A06:
; data region $0A8A06-$0A8A32 (code): sound command handlers for low nibble 6, 7, 8 (entries 0-2 of the jump table $89F2, dispatched by JMP ($00A2) at $89EF); they end in JMP $84AB / JMP $899B
    INY                         ; 8A06
    LDA (SndStreamPtr),Y        ; 8A07
    STA SndChanTempo,X          ; 8A09
    LDA SndChanMode,X           ; 8A0C
    BPL B054_8A19               ; 8A0F
    LDA SndChanTempo,X          ; 8A11
    AND #$0F                    ; 8A14
    STA SndChanTempo,X          ; 8A16
B054_8A19:
    INY                         ; 8A19
    JMP ParseCommandsFormat0    ; 8A1A
B054_8A1D:
    INY                         ; 8A1D
    LDA (SndStreamPtr),Y        ; 8A1E
    STA SndVolEnvelope,X        ; 8A20
    LDA SndChanMode,X           ; 8A23
    AND #$7F                    ; 8A26
    STA SndChanMode,X           ; 8A28
    INY                         ; 8A2B
    JMP ParseCommandsFormat0    ; 8A2C
B054_8A2F:
    INY                         ; 8A2F
    JMP B054_899B               ; 8A30
B054_8A33:
    INY                         ; 8A33
    LDA (SndStreamPtr),Y        ; 8A34
    BEQ B054_8A4D               ; 8A36
    AND #$0F                    ; 8A38
    BEQ B054_8A5D               ; 8A3A
    LDA (SndStreamPtr),Y        ; 8A3C
    STA SndAltDuty,X            ; 8A3E
    LDA SndChanMode,X           ; 8A41
    ORA #$20                    ; 8A44
    STA SndChanMode,X           ; 8A46
B054_8A49:
    INY                         ; 8A49
    JMP ParseCommandsFormat0    ; 8A4A
B054_8A4D:
    LDA SndChanMode,X           ; 8A4D
    AND #$DF                    ; 8A50
    STA SndChanMode,X           ; 8A52
    LDA #$00                    ; 8A55
    STA SndAltDuty,X            ; 8A57
    JMP B054_8A49               ; 8A5A
B054_8A5D:
    LDA (SndStreamPtr),Y        ; 8A5D
    STA SndChanDuty,X           ; 8A5F
    JMP B054_8A49               ; 8A62
B054_8A65:
    INY                         ; 8A65
    LDA (SndStreamPtr),Y        ; 8A66
    BMI B054_8A72               ; 8A68
    ASL A                       ; 8A6A
B054_8A6B:
    STA SndTranspose,X          ; 8A6B
    INY                         ; 8A6E
    JMP ParseCommandsFormat0    ; 8A6F
B054_8A72:
    ASL A                       ; 8A72
    ORA #$80                    ; 8A73
    JMP B054_8A6B               ; 8A75
B054_8A78:
; data region $0A8A78-$0A8B13 (code): sound command handlers for low nibble B-F (entries 5-9 of the jump table $89F2, dispatched by JMP ($00A2) at $89EF); each ends in JMP $84AB
    INY                         ; 8A78
    LDA (SndStreamPtr),Y        ; 8A79
    BEQ B054_8ABC               ; 8A7B
    SEC                         ; 8A7D
    SBC #$50                    ; 8A7E
    STA SndPitchEnvelope,X      ; 8A80
    LDA SndChanMode,X           ; 8A83
    ORA #$10                    ; 8A86
    STA SndChanMode,X           ; 8A88
    INY                         ; 8A8B
    LDA (SndStreamPtr),Y        ; 8A8C
    AND #$F0                    ; 8A8E
    LSR A                       ; 8A90
    LSR A                       ; 8A91
    LSR A                       ; 8A92
    LSR A                       ; 8A93
    CMP #$00                    ; 8A94
    BEQ B054_8AAE               ; 8A96
    STA SndPtr                  ; 8A98
    DEC SndPtr                  ; 8A9A
    BEQ B054_8AAB               ; 8A9C
    LDA SndChanTempo,X          ; 8A9E
    CLC                         ; 8AA1
B054_8AA2:
    ADC SndChanTempo,X          ; 8AA2
    DEC SndPtr                  ; 8AA5
    BNE B054_8AA2               ; 8AA7
    BEQ B054_8AAE               ; 8AA9
B054_8AAB:
    LDA SndChanTempo,X          ; 8AAB
B054_8AAE:
    STA SndPitchEnvDelaySet,X   ; 8AAE
    LDA (SndStreamPtr),Y        ; 8AB1
    AND #$0F                    ; 8AB3
    STA SndPitchEnvScale,X      ; 8AB5
    INY                         ; 8AB8
    JMP ParseCommandsFormat0    ; 8AB9
B054_8ABC:
    LDA SndChanMode,X           ; 8ABC
    AND #$EF                    ; 8ABF
    STA SndChanMode,X           ; 8AC1
    INY                         ; 8AC4
    JMP ParseCommandsFormat0    ; 8AC5
    INY                         ; 8AC8
    LDA SndChanMode,X           ; 8AC9
    BPL B054_8AD6               ; 8ACC
    LDA (SndStreamPtr),Y        ; 8ACE
    AND #$0F                    ; 8AD0
    BEQ B054_8AF1               ; 8AD2
    BNE B054_8ADA               ; 8AD4
B054_8AD6:
    LDA (SndStreamPtr),Y        ; 8AD6
    BEQ B054_8AF1               ; 8AD8
B054_8ADA:
    CMP #$04                    ; 8ADA
    BCC B054_8AE3               ; 8ADC
    SEC                         ; 8ADE
    SBC #$03                    ; 8ADF
    ORA #$10                    ; 8AE1
B054_8AE3:
    ORA #$40                    ; 8AE3
    STA SndEchoMode,X           ; 8AE5
    LDA #$00                    ; 8AE8
    STA SndPeriodHistIndex,X    ; 8AEA
B054_8AED:
    INY                         ; 8AED
    JMP ParseCommandsFormat0    ; 8AEE
B054_8AF1:
    LDA #$80                    ; 8AF1
    STA SndEchoMode,X           ; 8AF3
    BNE B054_8AED               ; 8AF6
    INY                         ; 8AF8
    LDA (SndStreamPtr),Y        ; 8AF9
    STA SndPeriodOffset,X       ; 8AFB
    LDA SndChanFlags,X          ; 8AFE
    INY                         ; 8B01
    JMP ParseCommandsFormat0    ; 8B02
    INY                         ; 8B05
    LDA (SndStreamPtr),Y        ; 8B06
    STA SndFrameDivider         ; 8B08
    LDA #$00                    ; 8B0B
    STA SndFrameDivCount        ; 8B0D
    INY                         ; 8B10
    JMP ParseCommandsFormat0    ; 8B11
B054_8B14:
    LDA SndLoopStartLo,X        ; 8B14
    STA SndStreamLo,X           ; 8B17
    LDA SndLoopStartHi,X        ; 8B1A
    STA SndStreamHi,X           ; 8B1D
    JMP B054_8B56               ; 8B20
B054_8B23:
    INY                         ; 8B23
    LDA (SndStreamPtr),Y        ; 8B24
    CMP #$FF                    ; 8B26
    BNE B054_8B4C               ; 8B28
    INY                         ; 8B2A
    LDA (SndStreamPtr),Y        ; 8B2B
    STA SndStreamLo,X           ; 8B2D
    STA SndPtr                  ; 8B30
    INY                         ; 8B32
    LDA (SndStreamPtr),Y        ; 8B33
    STA SndStreamHi,X           ; 8B35
    STA SndStreamPtr+1          ; 8B38
    LDA SndPtr                  ; 8B3A
    STA SndStreamPtr            ; 8B3C
    LDY #$00                    ; 8B3E
B054_8B40:
    LDA SndChanFlags,X          ; 8B40
    LSR A                       ; 8B43
    BCS B054_8B49               ; 8B44
    JMP ParseCommandsFormat0    ; 8B46
B054_8B49:
    JMP ParseCommandsFormat1    ; 8B49
B054_8B4C:
    INC SndLoopCount,X          ; 8B4C
    CMP SndLoopCount,X          ; 8B4F
    BEQ B054_8B64               ; 8B52
    BCS B054_8B14               ; 8B54
B054_8B56:
    LDY #$00                    ; 8B56
    LDA SndStreamLo,X           ; 8B58
    STA SndStreamPtr            ; 8B5B
    LDA SndStreamHi,X           ; 8B5D
    STA SndStreamPtr+1          ; 8B60
    BNE B054_8B40               ; 8B62
B054_8B64:
    LDA #$00                    ; 8B64
    STA SndLoopCount,X          ; 8B66
    LDA SndChanFlags,X          ; 8B69
    AND #$F7                    ; 8B6C
    STA SndChanFlags,X          ; 8B6E
    INY                         ; 8B71
    TYA                         ; 8B72
    CLC                         ; 8B73
    ADC SndStreamPtr            ; 8B74
    STA SndStreamPtr            ; 8B76
    LDA #$00                    ; 8B78
    TAY                         ; 8B7A
    ADC SndStreamPtr+1          ; 8B7B
    STA SndStreamPtr+1          ; 8B7D
    LDA SndChanFlags,X          ; 8B7F
    LSR A                       ; 8B82
    BCS B054_8B88               ; 8B83
    JMP ParseCommandsFormat0    ; 8B85
B054_8B88:
    LDA SndChanFlags,X          ; 8B88
    AND #$FB                    ; 8B8B
    STA SndChanFlags,X          ; 8B8D
    JMP ParseCommandsFormat1    ; 8B90
RunFlowCommand:
; command byte low nibble $B set loop point, $C clear call flag, $D call/return, $E repeat or jump ($FF + address), $F end (EndChannelSound)
    CMP #$0E                    ; 8B93
    BEQ B054_8B23               ; 8B95
    BCC B054_8B9C               ; 8B97
    JMP EndChannelSound         ; 8B99
B054_8B9C:
    CMP #$0D                    ; 8B9C
    BEQ B054_8BD9               ; 8B9E
    CMP #$0C                    ; 8BA0
    BEQ B054_8BCD               ; 8BA2
    CMP #$0B                    ; 8BA4
    BEQ B054_8BB3               ; 8BA6
    LDA (SndStreamPtr),Y        ; 8BA8
    AND #$0F                    ; 8BAA
    STA SndVolumeLimit,X        ; 8BAC
    INY                         ; 8BAF
    JMP ParseCommandsFormat0    ; 8BB0
B054_8BB3:
    INY                         ; 8BB3
    TYA                         ; 8BB4
    CLC                         ; 8BB5
    ADC SndStreamPtr            ; 8BB6
    STA SndLoopStartLo,X        ; 8BB8
    LDA #$00                    ; 8BBB
    ADC SndStreamPtr+1          ; 8BBD
    STA SndLoopStartHi,X        ; 8BBF
    LDA SndChanFlags,X          ; 8BC2
    ORA #$08                    ; 8BC5
    STA SndChanFlags,X          ; 8BC7
    JMP ReadChannelCommands     ; 8BCA
B054_8BCD:
    INY                         ; 8BCD
    LDA SndChanFlags,X          ; 8BCE
    AND #$DF                    ; 8BD1
    STA SndChanFlags,X          ; 8BD3
    JMP ReadChannelCommands     ; 8BD6
B054_8BD9:
    LDA SndChanFlags,X          ; 8BD9
    AND #$20                    ; 8BDC
    BEQ B054_8BE3               ; 8BDE
    JMP B054_8C01               ; 8BE0
B054_8BE3:
    JSR ReadChannelPointer      ; 8BE3
    INY                         ; 8BE6
    TYA                         ; 8BE7
    CLC                         ; 8BE8
    ADC SndStreamPtr            ; 8BE9
    STA SndReturnLo,X           ; 8BEB
    LDA #$00                    ; 8BEE
    TAY                         ; 8BF0
    ADC SndStreamPtr+1          ; 8BF1
    STA SndReturnHi,X           ; 8BF3
    LDA SndChanFlags,X          ; 8BF6
    ORA #$20                    ; 8BF9
    STA SndChanFlags,X          ; 8BFB
    JMP B054_8B56               ; 8BFE
B054_8C01:
    LDA SndReturnLo,X           ; 8C01
    STA SndStreamPtr            ; 8C04
    LDA SndReturnHi,X           ; 8C06
    STA SndStreamPtr+1          ; 8C09
    LDA SndChanFlags,X          ; 8C0B
    AND #$DF                    ; 8C0E
    STA SndChanFlags,X          ; 8C10
    LDY #$00                    ; 8C13
    JMP ReadChannelCommands     ; 8C15
EndChannelSound:
; clears the channel's sound number $0E07,X and jumps through the per-channel stop table at $8DD4
    LDA SndChanSound,X          ; 8C18
    STA SndScratch              ; 8C1B
    LDA #$00                    ; 8C1D
    STA SndChanSound,X          ; 8C1F
    TXA                         ; 8C22
    ASL A                       ; 8C23
    TAX                         ; 8C24
    LDA B054_8DD4,X             ; 8C25
    STA SndPtr                  ; 8C28
    INX                         ; 8C2A
    LDA B054_8DD4,X             ; 8C2B
    STA SndPtr+1                ; 8C2E
    LDX SndCurChannel           ; 8C30
    JMP (SndPtr)                ; 8C33
B054_8C36:
    LDA #$30                    ; 8C36
    JSR GetApuRegOffset         ; 8C38
    BCS B054_8C43               ; 8C3B
    STA SQ1_VOL,X               ; 8C3D
    JSR DelayAfterApuWrite      ; 8C40
B054_8C43:
    LDX SndCurChannel           ; 8C43
    RTS                         ; 8C46
SilenceTriangle:
; $4015 = $0B, triangle linear counter 0, $4015 = $0F
    LDA #$0B                    ; 8C47
    STA SND_CHN                 ; 8C49
    LDA #$00                    ; 8C4C
    STA TRI_LINEAR              ; 8C4E
    LDA #$0F                    ; 8C51
    STA SND_CHN                 ; 8C53
    RTS                         ; 8C56
B054_8C57:
    LDX SndCurRegOffset         ; 8C57
    LDA #$30                    ; 8C5A
    STA SQ1_VOL,X               ; 8C5C
    JSR DelayAfterApuWrite      ; 8C5F
    LDA #$7F                    ; 8C62
    STA SQ1_SWEEP,X             ; 8C64
    JSR DelayAfterApuWrite      ; 8C67
    LDA SndChanFlags+4          ; 8C6A
    AND #$F9                    ; 8C6D
    STA SndChanFlags+4          ; 8C6F
    STX SndStoppedReg           ; 8C72
    LDA SndChanSound,X          ; 8C75
    BEQ B054_8C80               ; 8C78
    LDY SndCurRegOffset         ; 8C7A
    JSR RewriteSquareRegisters  ; 8C7D
B054_8C80:
    LDX SndCurChannel           ; 8C80
    RTS                         ; 8C83
B054_8C84:
; data region $0A8C84-$0A8C84 (code): bank 054 $8C84: opcode of LDA #$30, the first instruction of the noise-channel end-of-sound handler whose remaining bytes are the code region at $0A8C85 (STA $400C / JSR $8CAA / RTS); it is entry 3 (word $8C84 at $8DDA) of the per-channel jump table $8DD4 read by LDA $8DD4,X at $8C25/$8C2B with X = channel * 2 and + 1, then JMP ($00A2); not shown: that channel 3 ever reaches the end of a sound in this game (the recordings read only the entries of channels 4 and 5); its CPU-read flag alone is the discarded read after the RTS at $8C83
    LDA #$30                    ; 8C84
    STA NOISE_VOL               ; 8C86
    JSR DelayAfterApuWrite      ; 8C89
    RTS                         ; 8C8C
AdvanceChannelPointer:
; channel data pointer $0E25/$0E2B,X = ($A0) + Y + 1
    INY                         ; 8C8D
    TYA                         ; 8C8E
    CLC                         ; 8C8F
    ADC SndStreamPtr            ; 8C90
    STA SndStreamLo,X           ; 8C92
    LDA #$00                    ; 8C95
    ADC SndStreamPtr+1          ; 8C97
    STA SndStreamHi,X           ; 8C99
    RTS                         ; 8C9C
ReadChannelPointer:
; channel data pointer $0E25/$0E2B,X = the two bytes after ($A0),Y
    INY                         ; 8C9D
    LDA (SndStreamPtr),Y        ; 8C9E
    STA SndStreamLo,X           ; 8CA0
    INY                         ; 8CA3
    LDA (SndStreamPtr),Y        ; 8CA4
    STA SndStreamHi,X           ; 8CA6
    RTS                         ; 8CA9
DelayAfterApuWrite:
; ten NOPs and RTS, called after every APU register write
    NOP                         ; 8CAA
    NOP                         ; 8CAB
    NOP                         ; 8CAC
    NOP                         ; 8CAD
    NOP                         ; 8CAE
    NOP                         ; 8CAF
    NOP                         ; 8CB0
    NOP                         ; 8CB1
    NOP                         ; 8CB2
    NOP                         ; 8CB3
    RTS                         ; 8CB4
RunSoundDriver:
; once per frame: UpdatePowerControl, then the request in $0ECD ($FF none, $FE HandleStopRequest, else PlayRequestedSound) and UpdateSoundChannels
    JSR UpdatePowerControl      ; 8CB5
    LDA SndRequest              ; 8CB8
    CMP #$FF                    ; 8CBB
    BEQ B054_8CCB               ; 8CBD
    CMP #$FE                    ; 8CBF
    BEQ HandleStopRequest       ; 8CC1
    JSR PlayRequestedSound      ; 8CC3
    LDA #$FF                    ; 8CC6
    STA SndRequest              ; 8CC8
B054_8CCB:
    JSR UpdateSoundChannels     ; 8CCB
    RTS                         ; 8CCE
HandleStopRequest:
; clears the six channel sound numbers, SilenceApu, UpdateSoundChannels, request $0ECD = $FF
    LDA #$00                    ; 8CCF
    STA SndChanSound            ; 8CD1
    STA SndChanSound+1          ; 8CD4
    STA SndChanSound+2          ; 8CD7
    STA SndChanSound+3          ; 8CDA
    STA SndChanSound+4          ; 8CDD
    STA SndChanSound+5          ; 8CE0
    JSR SilenceApu              ; 8CE3
    JSR UpdateSoundChannels     ; 8CE6
    LDA #$FF                    ; 8CE9
    STA SndRequest              ; 8CEB
    RTS                         ; 8CEE
PlayRequestedSound:
; StartSound with the byte at $909B + request $0ECD
    LDY SndRequest              ; 8CEF
    LDA B054_909B,Y             ; 8CF2
    JSR StartSound              ; 8CF5
    RTS                         ; 8CF8
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; no song of this game has such a note
; data region $0A8CF9-$0A8CF9 (code): bank 054 $8CF9: opcode of STA $0ECB, the first instruction of PlayDrumSound $8CF9 whose remaining bytes are the code region at $0A8CFA; reached by the JMP $8CF9 at $8531 in the noise-note code ($850C-$8531), which no recording runs; its CPU-read flag alone is the discarded read after the RTS at $8CF8
    STA SndPeriodHistHi+2       ; 8CF9
    LDA #$3D                    ; 8CFC
    JSR SelectSoundStubY        ; 8CFE
    LDA SndPeriodHistHi+2       ; 8D01
    JSR StartSound              ; 8D04
    TAY                         ; 8D07
    LDA #$07                    ; 8D08
    RTS                         ; 8D0A
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; UpdateSoundChannel reloads A right after the call
    LDY #$31                    ; 8D0B
    CMP #$32                    ; 8D0D
    BEQ B054_8D17               ; 8D0F
    CMP #$36                    ; 8D11
    BEQ B054_8D17               ; 8D13
    LDY #$3D                    ; 8D15
B054_8D17:
    LDA #$07                    ; 8D17
    RTS                         ; 8D19
UpdatePowerControl:
; CheckPowerSwitch, then UpdateAutoPowerOff
    JSR CheckPowerSwitch        ; 8D1A
    JSR UpdateAutoPowerOff      ; 8D1D
    RTS                         ; 8D20
CheckPowerSwitch:
; acts when $412C bit 7 differs from the copy in $0FF0 (the menu's power input)
    LDA PowerSwitchState        ; 8D21
    EOR VT_412C                 ; 8D24
    AND #$80                    ; 8D27
    BEQ B054_8D5F               ; 8D29
    LDA VT_412C                 ; 8D2B
    AND #$80                    ; 8D2E
    STA PowerSwitchState        ; 8D30
    LDA PowerSwitchState        ; 8D33
    AND #$80                    ; 8D36
    BNE B054_8D59               ; 8D38
    LDA PowerPressTime          ; 8D3A
    CMP PowerShortPress         ; 8D3D
    BCS B054_8D45               ; 8D40
    JMP ReturnToMenu            ; 8D42
B054_8D45:
    LDA #$04                    ; 8D45
    STA VT_411C                 ; 8D47
    LDA #$00                    ; 8D4A
    STA WarmBootSignature       ; 8D4C
    STA WarmBootSignature+1     ; 8D4F
    STA WarmBootSignature+2     ; 8D52
    STA WarmBootSignature+3     ; 8D55
    RTS                         ; 8D58
B054_8D59:
    LDA #$00                    ; 8D59
    STA PowerPressTime          ; 8D5B
    RTS                         ; 8D5E
B054_8D5F:
    LDA PowerSwitchState        ; 8D5F
    BEQ B054_8D6E               ; 8D62
    LDA PowerPressTime          ; 8D64
    CMP #$FF                    ; 8D67
    BEQ B054_8D6E               ; 8D69
    INC PowerPressTime          ; 8D6B
B054_8D6E:
    RTS                         ; 8D6E
UpdateAutoPowerOff:
; while $412C bit 7 is clear: any held button resets the idle counter $0FF2/$0FF3, else counts it up and compares it with $0FF6/$0FF7 (then $411C = 4, warm-boot signature cleared)
    LDA VT_412C                 ; 8D6F
    AND #$80                    ; 8D72
    BNE B054_8DB9               ; 8D74
    LDA PadHeld12               ; 8D76
    BEQ B054_8D83               ; 8D78
    LDA #$00                    ; 8D7A
    STA IdleTimer               ; 8D7C
    STA IdleTimer+1             ; 8D7F
    RTS                         ; 8D82
B054_8D83:
    LDA IdleTimer               ; 8D83
    CLC                         ; 8D86
    ADC #$01                    ; 8D87
    STA IdleTimer               ; 8D89
    LDA IdleTimer+1             ; 8D8C
    ADC #$00                    ; 8D8F
    STA IdleTimer+1             ; 8D91
    LDA IdleTimer+1             ; 8D94
    CMP IdleLimit+1             ; 8D97
    BCC B054_8DB9               ; 8D9A
    BNE B054_8DA6               ; 8D9C
    LDA IdleTimer               ; 8D9E
    CMP IdleLimit               ; 8DA1
    BCC B054_8DB9               ; 8DA4
B054_8DA6:
    LDA #$04                    ; 8DA6
    STA VT_411C                 ; 8DA8
    LDA #$00                    ; 8DAB
    STA WarmBootSignature       ; 8DAD
    STA WarmBootSignature+1     ; 8DB0
    STA WarmBootSignature+2     ; 8DB3
    STA WarmBootSignature+3     ; 8DB6
B054_8DB9:
    RTS                         ; 8DB9
B054_8DBA:
; data region $0A8DBA-$0A8DBA (table): bank 054 $8DBA: entry 0 ($01) of the 12-byte noise-note to sound number table $8DBA, read by LDA $8DBA,X at $8527 with X = high nibble of the noise-stream byte, so with X = 0 for a note whose high nibble is 0; entries 1-11 are the table line at $0A8DBB; no recording runs that instruction; its CPU-read flag alone is the discarded read after the RTS at $8DB9
    .byte $01
; data region $0A8DBB-$0A8DC5 (table): noise-note to sound number table at $8DBA (bank 054), 12 entries: LDA $8DBA,X at $8527 with X = high nibble of a noise-channel byte (0-B; $C is a rest, $D-$F are commands); same driver and layout as Get It Right ($933F)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B054_8DC6:
    .byte $00,$04,$08,$0C,$00,$0C
B054_8DCC:
    .addr StepVolumeEnvelope    ; 8DCC
; data region $0A8DCE-$0A8DCF (table): sound jump table at $8DCC, 4 words indexed by channel flags $0E13,X & $06 (read at $81FD, then JMP ($00A2))
    .addr B054_82F4             ; 8DCE
    .addr B054_8308             ; 8DD0
    .addr B054_8359             ; 8DD2
B054_8DD4:
; data region $0A8DD4-$0A8DDB (table): per-channel end-of-sound jump table at $8DD4, 6 words for channels 0-5 (channel*2, read at $8C25)
    .addr B054_8C36             ; 8DD4
    .addr B054_8C36             ; 8DD6
    .addr SilenceTriangle       ; 8DD8
    .addr B054_8C84             ; 8DDA
    .addr B054_8C57             ; 8DDC
    .addr B054_8C36             ; 8DDE
B054_8DE0:
    .addr B054_8933             ; 8DE0
    .addr B054_895D             ; 8DE2
    .addr B054_89C3             ; 8DE4
    .addr RunFlowCommand        ; 8DE6
B054_8DE8:
; data region $0A8DE8-$0A8E2F (table): note period table, 36 words: read at $8782 (base $8E00, note*2 + transpose) and at $871D (negative transpose, base $8DE8)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B054_8E00:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B054_8E30:
; data region $0A8E30-$0A8E43 (sound): sound headers of sounds 1-5 (channel count - 1, then channel and stream pointer), pointed at by entries 1-5 of the sound pointer table $90CB; the drum sounds that noise notes 0-4 select through the table $8DBA
    .byte $00,$05
    .addr B054_907E             ; 8E32
B054_8E34:
    .byte $00,$05
    .addr B054_907E             ; 8E36
B054_8E38:
    .byte $00,$05
    .addr B054_9084             ; 8E3A
B054_8E3C:
    .byte $00,$05
    .addr B054_9091             ; 8E3E
B054_8E40:
    .byte $00,$05
    .addr B054_9091             ; 8E42
B054_8E44:
; data region $0A8E44-$0A8F9E (table): envelope pointer table ($8E44, 49 words, up to the first record) and the 49 envelope records it points at (contiguous up to $900D, each ending with $FF or $FE count), read through ($A2),Y by the volume and pitch envelope code ($824D)
    .addr B054_8EA6             ; 8E44
    .addr B054_8EAC             ; 8E46
    .addr B054_8EB2             ; 8E48
    .addr B054_8EB8             ; 8E4A
    .addr B054_8EBE             ; 8E4C
    .addr B054_8EC5             ; 8E4E
    .addr B054_8ECB             ; 8E50
    .addr B054_8ED1             ; 8E52
    .addr B054_8ED7             ; 8E54
    .addr B054_8EDE             ; 8E56
    .addr B054_8EE2             ; 8E58
    .addr B054_8EE8             ; 8E5A
    .addr B054_8EEE             ; 8E5C
    .addr B054_8EF8             ; 8E5E
    .addr B054_8EFE             ; 8E60
    .addr B054_8F04             ; 8E62
    .addr B054_8F09             ; 8E64
    .addr B054_8F10             ; 8E66
    .addr B054_8F17             ; 8E68
    .addr B054_8F1D             ; 8E6A
    .addr B054_8F22             ; 8E6C
    .addr B054_8F28             ; 8E6E
    .addr B054_8F2F             ; 8E70
    .addr B054_8F35             ; 8E72
    .addr B054_8F3C             ; 8E74
    .addr B054_8F42             ; 8E76
    .addr B054_8F4B             ; 8E78
    .addr B054_8F50             ; 8E7A
    .addr B054_8F57             ; 8E7C
    .addr B054_8F5D             ; 8E7E
    .addr B054_8F64             ; 8E80
    .addr B054_8F6A             ; 8E82
    .addr B054_8F70             ; 8E84
    .addr B054_8F79             ; 8E86
    .addr B054_8F81             ; 8E88
    .addr B054_8F87             ; 8E8A
    .addr B054_8F8C             ; 8E8C
    .addr B054_8F92             ; 8E8E
    .addr B054_8F99             ; 8E90
    .addr B054_8FA0             ; 8E92
    .addr B054_8FA6             ; 8E94
    .addr B054_8FAD             ; 8E96
    .addr B054_8FBC             ; 8E98
    .addr B054_8FCB             ; 8E9A
    .addr B054_8FDA             ; 8E9C
    .addr B054_8FE9             ; 8E9E
    .addr B054_8FEE             ; 8EA0
    .addr B054_8FEF             ; 8EA2
    .addr B054_8FFF             ; 8EA4
B054_8EA6:
    .byte $14,$25,$34,$30,$11,$FF
B054_8EAC:
    .byte $16,$25,$34,$30,$11,$FF
B054_8EB2:
    .byte $15,$16,$15,$14,$13,$FF
B054_8EB8:
    .byte $14,$25,$34,$43,$52,$FF
B054_8EBE:
    .byte $18,$17,$16,$15,$14,$13,$FF
B054_8EC5:
    .byte $14,$25,$36,$35,$34,$FF
B054_8ECB:
    .byte $17,$28,$37,$30,$12,$FF
B054_8ED1:
    .byte $17,$16,$15,$14,$13,$FF
B054_8ED7:
    .byte $14,$15,$16,$15,$14,$13,$FF
B054_8EDE:
    .byte $16,$25,$34,$FF
B054_8EE2:
    .byte $16,$15,$34,$43,$52,$FF
B054_8EE8:
    .byte $14,$14,$34,$43,$52,$FF
B054_8EEE:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B054_8EF8:
    .byte $16,$15,$34,$43,$52,$FF
B054_8EFE:
    .byte $1A,$24,$23,$12,$11,$FF
B054_8F04:
    .byte $19,$25,$34,$43,$FF
B054_8F09:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B054_8F10:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B054_8F17:
    .byte $16,$15,$24,$33,$43,$FF
B054_8F1D:
    .byte $17,$15,$14,$43,$FF
B054_8F22:
    .byte $1B,$16,$25,$34,$43,$FF
B054_8F28:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B054_8F2F:
    .byte $19,$16,$25,$34,$43,$FF
B054_8F35:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B054_8F3C:
    .byte $16,$16,$15,$14,$13,$FF
B054_8F42:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B054_8F4B:
    .byte $18,$35,$24,$13,$FF
B054_8F50:
    .byte $17,$16,$35,$34,$33,$12,$FF
B054_8F57:
    .byte $15,$16,$15,$14,$13,$FF
B054_8F5D:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B054_8F64:
    .byte $1A,$18,$17,$16,$15,$FF
B054_8F6A:
    .byte $18,$16,$25,$34,$43,$FF
B054_8F70:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B054_8F79:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B054_8F81:
    .byte $16,$15,$24,$33,$42,$FF
B054_8F87:
    .byte $14,$25,$34,$43,$FF
B054_8F8C:
    .byte $15,$27,$16,$15,$14,$FF
B054_8F92:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B054_8F99:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B054_8FA0:
    .byte $14,$16,$15,$14,$13,$FF
B054_8FA6:
    .byte $14,$14,$35,$44,$53,$42,$FF
B054_8FAD:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B054_8FBC:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B054_8FCB:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B054_8FDA:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B054_8FE9:
    .byte $FB,$10,$17,$FE,$FF
B054_8FEE:
    .byte $FF
B054_8FEF:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B054_8FFF:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B054_900E:
    .byte $0F
B054_900F:
    .byte $00
B054_9010:
    .byte $05
B054_9011:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09
; data region $0A9027-$0A90A9 (table): DMC sample table at $900E, 4 bytes ($4010-$4013) per entry, read at $8577 with X = (noise note 0-B + $0E84 (3, $0F or $1B)) * 4 or (sound - $35) * 4 for sounds $37-$3B: entries 0-$26; the last entries overlap the request table at $909B
    .byte $00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D
    .byte $00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D
    .byte $00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D
    .byte $00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F,$2C,$0D,$00,$3A,$2C,$0D
    .byte $00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50,$2C,$0D,$00,$5B,$2C,$0D
    .byte $00,$66,$2C,$0D,$00,$71,$2C
B054_907E:
    .byte $01,$45,$24,$21,$11,$FF
B054_9084:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B054_9091:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B054_909B:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36
; data region $0A90AA-$0A90AA (unused): sound request table $909B entry $0F (sound $37): requests written to $0ECD are $00, $11-$15, $FE/$FF and Round+2 = 2-5 at $EDC4, so entry $0F is never read
    .byte $37,$06,$07,$08,$09,$0A,$0B
; data region $0A90B1-$0A90CA (unused): sound request table $909B entries $16-$2F: no code writes requests above $15 (except $FE/$FF, handled before the table)
    .byte $0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B
    .byte $1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B054_90CB:
; data region $0A90CB-$0A90CC (unused): sound pointer table $90CB entry 0 (word $0000), read at $8061 with Y = sound*2: StartSound gets sound numbers only from the request table $909B ($28-$37) and from the noise-note table $8DBA via PlayDrumSound (1-5; $37-$3B go to PlayDmcSample first), so sound 0 is never started
    .byte $00,$00
; data region $0A90CD-$0A90D6 (table): sound pointer table at $90CB (read at $8061 in StartSound), entries 1-5: the drum sounds selected by noise notes through the table $8DBA
    .addr B054_8E30             ; 90CD
    .addr B054_8E34             ; 90CF
    .addr B054_8E38             ; 90D1
    .addr B054_8E3C             ; 90D3
    .addr B054_8E40             ; 90D5
    .addr B054_9D11             ; 90D7
    .addr B054_9D1F             ; 90D9
    .addr B054_9D44             ; 90DB
    .addr B054_9DBA             ; 90DD
    .addr B054_9DCF             ; 90DF
    .addr B054_9DD9             ; 90E1
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B054_9127             ; 911B
    .addr B054_9289             ; 911D
    .addr B054_95A7             ; 911F
    .addr B054_9783             ; 9121
    .addr B054_9927             ; 9123
    .addr B054_9B43             ; 9125
B054_9127:
    .byte $02,$00
    .addr B054_9131             ; 9129
    .byte $01
    .addr B054_9186             ; 912C
    .byte $02
    .addr B054_923B             ; 912F
B054_9131:
    .byte $E9,$30,$EA,$03,$D6,$70,$02,$12,$E3,$41,$E4,$41,$E3,$41,$51,$71
    .byte $E4,$71,$E3,$71,$91,$73,$51,$77,$E4,$71,$E3,$21,$E4,$21,$E3,$21
    .byte $41,$51,$E4,$50,$50,$E3,$71,$E4,$70,$70,$E3,$53,$41,$57,$C1,$01
    .byte $C1,$01,$21,$43,$53,$E4,$91,$C1,$91,$B1,$E3,$03,$43,$21,$C1,$91
    .byte $C1,$E4,$B1,$C1,$E3,$71,$C1,$51,$C1,$21,$C1,$07,$C3,$C3,$C3,$C3
    .byte $FE,$FF
    .addr B054_9131             ; 9183
; data region $0A9185-$0A9185 (unused): $FD after the FE FF jump word that ends the sound stream before it: the stream reader jumps at FE FF and never reaches this byte
    .byte $FD
B054_9186:
    .byte $EA,$03,$D6,$70,$02,$12,$E3,$40,$00,$40,$00,$E4,$B0,$E3,$00,$20
    .byte $40,$E4,$70,$E3,$40,$E4,$70,$E3,$40,$E4,$70,$E3,$40,$E4,$70,$E3
    .byte $40,$E4,$70,$B0,$E3,$20,$70,$E4,$B0,$E3,$20,$70,$B0,$20,$70,$B0
    .byte $70,$50,$20,$E4,$B0,$70,$E3,$20,$00,$20,$00,$E4,$70,$70,$E3,$00
    .byte $00,$20,$50,$20,$50,$40,$00,$40,$00,$50,$20,$50,$20,$90,$50,$20
    .byte $50,$E4,$90,$E3,$20,$50,$90,$E2,$20,$E3,$90,$50,$20,$E4,$70,$E3
    .byte $40,$E4,$70,$E3,$40,$E4,$70,$E3,$00,$21,$E4,$B1,$91,$E3,$21,$51
    .byte $E4,$90,$E3,$00,$40,$90,$E2,$00,$E3,$90,$40,$00,$E4,$90,$E3,$00
    .byte $40,$90,$E2,$00,$E3,$90,$40,$00,$20,$50,$91,$E4,$90,$E3,$20,$51
    .byte $20,$E4,$70,$B1,$E3,$20,$E4,$70,$E3,$21,$50,$20,$50,$20,$E4,$B0
    .byte $70,$B0,$70,$00,$40,$70,$E3,$00,$40,$70,$E2,$01,$C3,$C3,$C3,$C3
    .byte $FE,$FF
    .addr B054_9186             ; 9238
; data region $0A923A-$0A923A (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_923B:
    .byte $EA,$03,$D6,$02,$E3,$01,$01,$01,$C1,$41,$41,$41,$C1,$21,$21,$21
    .byte $C1,$21,$21,$21,$21,$21,$C1,$21,$C1,$21,$21,$21,$21,$21,$C1,$41
    .byte $C1,$21,$C1,$21,$C1,$01,$C1,$01,$C1,$41,$C1,$51,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$21,$C1,$91,$C1,$71,$C1,$21,$C1,$51,$C1,$21
    .byte $C1,$01,$C1,$01,$01,$C3,$C3,$C3,$C3,$FE,$FF
    .addr B054_923B             ; 9286
; data region $0A9288-$0A9288 (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_9289:
    .byte $02,$00
    .addr B054_9293             ; 928B
    .byte $01
    .addr B054_93D9             ; 928E
    .byte $02
    .addr B054_951D             ; 9291
B054_9293:
    .byte $E9,$30,$EA,$03,$D5,$70,$02,$12,$E4,$70,$70,$70,$70,$E3,$00,$00
    .byte $00,$00,$40,$40,$40,$40,$70,$70,$70,$70,$E2,$00,$00,$00,$00,$E3
    .byte $70,$70,$70,$70,$40,$40,$40,$40,$00,$00,$00,$00,$50,$50,$50,$50
    .byte $90,$90,$90,$90,$00,$00,$00,$00,$50,$50,$50,$50,$E4,$70,$70,$70
    .byte $70,$B0,$B0,$B0,$B0,$E3,$20,$20,$20,$20,$70,$50,$20,$E4,$B0,$E2
    .byte $40,$00,$E3,$70,$E2,$40,$40,$00,$E3,$70,$E2,$30,$40,$00,$E3,$70
    .byte $E2,$40,$40,$00,$E3,$70,$E2,$30,$00,$E3,$90,$50,$E2,$00,$E3,$00
    .byte $90,$50,$E2,$10,$00,$E3,$90,$50,$E2,$00,$00,$E3,$90,$50,$E2,$10
    .byte $E3,$70,$20,$E4,$B0,$70,$E3,$70,$20,$E4,$B0,$70,$E3,$70,$20,$E4
    .byte $B0,$70,$E3,$70,$20,$E4,$B0,$70,$01,$41,$71,$E3,$01,$E4,$03,$C3
    .byte $00,$40,$70,$E3,$00,$E4,$20,$50,$90,$E3,$20,$E4,$40,$70,$B0,$E3
    .byte $40,$E4,$50,$90,$E3,$00,$50,$E4,$00,$40,$70,$E3,$00,$E4,$20,$50
    .byte $90,$E3,$20,$E4,$40,$70,$B0,$E3,$40,$E4,$50,$90,$E3,$00,$50,$E4
    .byte $70,$B0,$E3,$20,$70,$E2,$00,$E3,$20,$E4,$40,$E3,$50,$10,$40,$80
    .byte $E2,$50,$A0,$80,$60,$50,$E3,$40,$50,$70,$B0,$E2,$00,$E3,$20,$40
    .byte $70,$50,$70,$50,$70,$50,$70,$50,$70,$00,$90,$70,$B0,$90,$50,$40
    .byte $20,$40,$B0,$40,$90,$40,$70,$40,$50,$E4,$70,$90,$B0,$70,$90,$00
    .byte $20,$40,$50,$70,$90,$90,$50,$B0,$20,$B0,$00,$00,$E3,$70,$E4,$70
    .byte $20,$20,$E3,$90,$E4,$90,$40,$40,$E3,$B0,$E4,$B0,$E3,$B0,$00,$B0
    .byte $00,$90,$00,$90,$00,$70,$C0,$50,$40,$70,$00,$70,$00,$50,$00,$50
    .byte $00,$FE,$FF
    .addr B054_9293             ; 93D6
; data region $0A93D8-$0A93D8 (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_93D9:
    .byte $EA,$03,$D5,$70,$02,$12,$E4,$70,$70,$70,$70,$E3,$00,$00,$00,$00
    .byte $40,$40,$40,$40,$70,$70,$70,$70,$E2,$00,$00,$00,$00,$E3,$70,$70
    .byte $70,$70,$40,$40,$40,$40,$00,$00,$00,$00,$50,$50,$50,$50,$90,$90
    .byte $90,$90,$00,$00,$00,$00,$50,$50,$50,$50,$E4,$70,$70,$70,$70,$B0
    .byte $B0,$B0,$B0,$E3,$20,$20,$20,$20,$70,$50,$20,$E4,$B0,$E2,$40,$00
    .byte $E3,$70,$E2,$40,$40,$00,$E3,$70,$E2,$30,$40,$00,$E3,$70,$E2,$40
    .byte $40,$00,$E3,$70,$E2,$30,$00,$E3,$90,$50,$E2,$00,$E3,$00,$90,$50
    .byte $E2,$10,$00,$E3,$90,$50,$E2,$00,$00,$E3,$90,$50,$E2,$10,$E3,$70
    .byte $20,$E4,$B0,$70,$E3,$70,$20,$E4,$B0,$70,$E3,$70,$20,$E4,$B0,$70
    .byte $E3,$70,$20,$E4,$B0,$70,$01,$41,$71,$E3,$01,$E4,$03,$C3,$00,$40
    .byte $70,$E3,$00,$E4,$20,$50,$90,$E3,$20,$E4,$40,$70,$B0,$E3,$40,$E4
    .byte $50,$90,$E3,$00,$50,$E4,$00,$40,$70,$E3,$00,$E4,$20,$50,$90,$E3
    .byte $20,$E4,$40,$70,$B0,$E3,$40,$E4,$50,$90,$E3,$00,$50,$E4,$70,$B0
    .byte $E3,$20,$70,$E2,$00,$E3,$20,$E4,$40,$E3,$50,$10,$40,$80,$E2,$50
    .byte $A0,$80,$60,$50,$E3,$40,$50,$70,$B0,$E2,$00,$E3,$20,$40,$70,$50
    .byte $70,$50,$70,$50,$70,$50,$70,$00,$90,$70,$B0,$90,$50,$40,$20,$40
    .byte $B0,$40,$90,$40,$70,$40,$50,$E4,$70,$90,$B0,$70,$90,$00,$20,$40
    .byte $50,$70,$90,$90,$50,$B0,$20,$B0,$00,$00,$E3,$70,$E4,$70,$20,$20
    .byte $E3,$90,$E4,$90,$40,$40,$E3,$B0,$E4,$B0,$E3,$B0,$00,$B0,$00,$90
    .byte $00,$90,$00,$70,$C0,$50,$40,$70,$00,$70,$00,$50,$00,$50,$00,$FE
    .byte $FF
    .addr B054_93D9             ; 951A
; data region $0A951C-$0A951C (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_951D:
    .byte $EA,$03,$D5,$02,$E3,$01,$01,$41,$41,$71,$71,$41,$41,$41,$41,$71
    .byte $71,$41,$41,$01,$01,$01,$01,$51,$51,$51,$51,$91,$91,$21,$21,$71
    .byte $71,$21,$21,$71,$71,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$01,$C1,$01
    .byte $C1,$01,$01,$C1,$01,$21,$71,$21,$C1,$21,$C1,$21,$C1,$01,$C1,$01
    .byte $C1,$41,$C1,$41,$C1,$01,$C1,$21,$21,$41,$C1,$51,$51,$01,$C1,$21
    .byte $C1,$41,$C1,$51,$C1,$71,$C1,$71,$C1,$71,$C1,$71,$C1,$01,$C1,$01
    .byte $C1,$01,$01,$C1,$01,$21,$C1,$71,$C1,$41,$C1,$01,$C1,$71,$C1,$71
    .byte $C1,$71,$C1,$71,$C1,$71,$C1,$71,$71,$C1,$71,$71,$C1,$71,$C1,$71
    .byte $C1,$71,$C1,$71,$C1,$FE,$FF
    .addr B054_951D             ; 95A4
; data region $0A95A6-$0A95A6 (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_95A7:
    .byte $02,$00
    .addr B054_95B1             ; 95A9
    .byte $01
    .addr B054_965A             ; 95AC
    .byte $02
    .addr B054_96F6             ; 95AF
B054_95B1:
    .byte $E9,$30,$EA,$04,$D6,$70,$02,$12,$E4,$01,$E3,$01,$71,$01,$E4,$01
    .byte $E3,$01,$71,$01,$E4,$01,$E3,$01,$51,$01,$E4,$01,$E3,$01,$51,$01
    .byte $E4,$21,$E3,$21,$E2,$21,$E3,$21,$E4,$21,$E3,$21,$E2,$21,$E3,$21
    .byte $E2,$03,$E3,$71,$E2,$03,$E3,$71,$E2,$03,$C3,$C3,$C3,$C3,$E3,$21
    .byte $41,$51,$E2,$23,$E3,$51,$E2,$23,$E3,$21,$41,$71,$E2,$03,$E3,$41
    .byte $E2,$03,$E3,$B2,$90,$71,$51,$41,$C1,$21,$C1,$01,$C1,$E4,$71,$C1
    .byte $41,$C1,$01,$C1,$51,$E3,$01,$51,$01,$E4,$51,$E3,$01,$50,$40,$20
    .byte $00,$E4,$71,$E3,$21,$71,$21,$E4,$71,$E3,$21,$70,$50,$40,$20,$01
    .byte $01,$E4,$B1,$B1,$91,$91,$71,$71,$E3,$41,$31,$21,$C1,$03,$E2,$03
    .byte $C3,$C3,$E4,$70,$91,$70,$41,$C1,$C3,$C3,$C3,$C3,$E3,$01,$C1,$21
    .byte $C1,$41,$21,$03,$FE,$FF
    .addr B054_95B1             ; 9657
; data region $0A9659-$0A9659 (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_965A:
    .byte $EA,$04,$D6,$70,$02,$12,$E2,$05,$E3,$41,$41,$51,$73,$E4,$90,$C0
    .byte $90,$C0,$E3,$00,$C0,$50,$C0,$91,$71,$51,$41,$20,$00,$20,$40,$50
    .byte $40,$20,$50,$75,$50,$20,$00,$70,$40,$70,$E2,$00,$E3,$70,$40,$70
    .byte $00,$70,$40,$70,$E2,$00,$E3,$70,$40,$70,$21,$53,$43,$23,$00,$E4
    .byte $70,$B1,$E3,$01,$21,$73,$21,$73,$E4,$B1,$E3,$01,$21,$73,$41,$73
    .byte $71,$21,$41,$C1,$21,$E4,$71,$E3,$21,$21,$07,$47,$01,$53,$91,$91
    .byte $71,$51,$41,$21,$71,$B3,$21,$71,$C3,$41,$40,$00,$21,$20,$E4,$B0
    .byte $E3,$01,$00,$E4,$90,$B1,$B0,$70,$E3,$41,$31,$21,$C1,$03,$E2,$03
    .byte $C3,$C3,$C3,$C3,$E4,$01,$C1,$21,$21,$40,$50,$71,$01,$C1,$01,$C1
    .byte $21,$21,$40,$50,$71,$01,$C1,$FE,$FF
    .addr B054_965A             ; 96F3
; data region $0A96F5-$0A96F5 (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_96F6:
    .byte $EA,$04,$D6,$02,$E3,$01,$01,$41,$C1,$41,$41,$71,$C1,$41,$C1,$41
    .byte $C1,$51,$C1,$51,$C1,$21,$C1,$21,$C1,$41,$C1,$21,$C1,$01,$C1,$01
    .byte $01,$01,$C1,$C1,$01,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$21,$C1,$71
    .byte $C1,$21,$21,$71,$71,$71,$C1,$21,$C1,$21,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$01,$C1,$01,$C1,$01,$C1,$01,$C1,$41,$C1,$41,$C1,$01,$C1,$51
    .byte $51,$91,$C1,$51,$C1,$21,$C1,$21,$21,$71,$C1,$71,$71,$01,$C1,$21
    .byte $C1,$01,$C1,$21,$C1,$41,$C1,$21,$C1,$01,$C1,$01,$01,$01,$00,$00
    .byte $21,$20,$20,$41,$40,$40,$51,$C1,$01,$C1,$21,$C1,$41,$C1,$01,$C1
    .byte $01,$C1,$21,$C1,$41,$C1,$01,$C1,$FE,$FF
    .addr B054_96F6             ; 9780
; data region $0A9782-$0A9782 (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_9783:
    .byte $02,$00
    .addr B054_978D             ; 9785
    .byte $01
    .addr B054_984C             ; 9788
    .byte $02
    .addr B054_98D5             ; 978B
B054_978D:
    .byte $E9,$30,$EA,$03,$D7,$70,$02,$12,$E4,$90,$E3,$00,$40,$90,$40,$00
    .byte $E4,$90,$E3,$00,$40,$90,$40,$00,$E4,$90,$E3,$20,$50,$90,$50,$20
    .byte $E4,$90,$E3,$20,$50,$90,$50,$20,$E4,$B0,$E3,$40,$70,$B0,$70,$40
    .byte $E4,$B0,$E3,$40,$70,$B0,$70,$40,$E2,$00,$E3,$90,$40,$00,$E4,$90
    .byte $40,$E3,$00,$E4,$91,$E3,$00,$C1,$E4,$B0,$E3,$20,$50,$20,$50,$B0
    .byte $00,$40,$70,$40,$70,$E2,$00,$E3,$90,$50,$00,$E4,$90,$E3,$00,$E4
    .byte $90,$B1,$B1,$B1,$70,$B0,$E3,$20,$E4,$B0,$E3,$20,$70,$E4,$70,$E3
    .byte $00,$40,$00,$40,$70,$E4,$90,$E3,$00,$50,$00,$50,$90,$71,$41,$E4
    .byte $B1,$90,$E3,$00,$40,$90,$E2,$00,$40,$90,$40,$00,$E3,$90,$40,$00
    .byte $E4,$90,$E3,$20,$50,$90,$E2,$20,$50,$90,$50,$20,$E3,$90,$50,$20
    .byte $E4,$B0,$E3,$40,$80,$B0,$E2,$40,$80,$B0,$80,$40,$E3,$B0,$80,$40
    .byte $E4,$90,$E3,$00,$40,$90,$E2,$00,$40,$95,$FE,$FF
    .addr B054_978D             ; 9849
; data region $0A984B-$0A984B (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_984C:
    .byte $EA,$03,$D7,$70,$02,$12,$E3,$01,$E4,$91,$E3,$01,$E4,$91,$E3,$01
    .byte $E4,$91,$E3,$21,$E4,$91,$E3,$21,$E4,$91,$E3,$21,$E4,$91,$E3,$41
    .byte $E4,$B1,$E3,$41,$E4,$B1,$E3,$41,$E4,$B1,$91,$E3,$01,$41,$01,$41
    .byte $91,$21,$51,$21,$41,$71,$41,$51,$91,$51,$71,$B1,$71,$E4,$71,$B1
    .byte $E3,$21,$E4,$71,$E3,$01,$41,$E4,$91,$E3,$01,$51,$70,$40,$40,$E4
    .byte $B0,$B0,$70,$E3,$92,$40,$E4,$90,$E3,$00,$40,$00,$E4,$91,$C1,$E3
    .byte $22,$E4,$90,$E3,$50,$20,$90,$50,$21,$C1,$E4,$B2,$40,$80,$B0,$E3
    .byte $40,$E4,$B0,$81,$C1,$90,$C0,$E3,$00,$C0,$40,$C0,$E4,$90,$C0,$E3
    .byte $40,$C0,$00,$C0,$FE,$FF
    .addr B054_984C             ; 98D2
; data region $0A98D4-$0A98D4 (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_98D5:
    .byte $EA,$03,$D7,$02,$E3,$41,$C1,$C1,$91,$C1,$C1,$21,$C1,$C1,$51,$C1
    .byte $51,$41,$C1,$C1,$41,$C1,$C1,$41,$C1,$C1,$91,$C1,$41,$21,$C1,$21
    .byte $41,$C1,$71,$21,$C1,$21,$41,$C1,$41,$21,$C1,$C1,$41,$C1,$C1,$51
    .byte $C1,$C1,$71,$C1,$41,$91,$C1,$C1,$41,$C1,$C1,$21,$C1,$C1,$21,$C1
    .byte $21,$41,$C1,$41,$41,$41,$41,$41,$41,$41,$91,$C1,$91,$FE,$FF
    .addr B054_98D5             ; 9924
; data region $0A9926-$0A9926 (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_9927:
    .byte $02,$00
    .addr B054_9931             ; 9929
    .byte $01
    .addr B054_99CF             ; 992C
    .byte $02
    .addr B054_9AB9             ; 992F
B054_9931:
    .byte $E9,$30,$EA,$05,$D6,$70,$02,$12,$E3,$02,$20,$41,$E4,$41,$E3,$52
    .byte $70,$51,$E4,$51,$E3,$42,$50,$42,$50,$51,$61,$71,$C1,$22,$E4,$70
    .byte $B0,$90,$71,$B1,$E3,$21,$71,$C1,$52,$40,$21,$E4,$21,$E3,$03,$03
    .byte $92,$00,$51,$93,$51,$93,$72,$E4,$B0,$E3,$21,$73,$21,$73,$51,$71
    .byte $51,$C1,$41,$51,$41,$C1,$21,$41,$21,$C1,$07,$01,$E4,$71,$E3,$01
    .byte $41,$71,$E2,$01,$43,$E3,$01,$E4,$51,$91,$E3,$01,$51,$91,$E2,$03
    .byte $E3,$21,$E4,$71,$B1,$E3,$21,$71,$B1,$E2,$23,$01,$E3,$71,$41,$01
    .byte $E4,$71,$41,$03,$E2,$01,$E3,$91,$41,$01,$E2,$01,$E3,$91,$41,$01
    .byte $B1,$71,$41,$E4,$B1,$E3,$B1,$71,$41,$E4,$B1,$E3,$71,$51,$21,$E4
    .byte $B1,$E3,$71,$51,$21,$E4,$B1,$E3,$0F,$FE,$FF
    .addr B054_9931             ; 99CC
; data region $0A99CE-$0A99CE (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_99CF:
    .byte $EA,$05,$D6,$70,$02,$12,$E4,$71,$91,$E3,$01,$41,$21,$41,$E4,$71
    .byte $C1,$E3,$01,$21,$41,$51,$21,$C1,$E4,$71,$C1,$21,$21,$21,$21,$71
    .byte $71,$71,$71,$21,$41,$51,$71,$E3,$01,$71,$41,$71,$E4,$90,$E3,$00
    .byte $50,$90,$E4,$90,$E3,$00,$50,$90,$E4,$90,$E3,$00,$50,$90,$E4,$90
    .byte $E3,$00,$50,$90,$E4,$70,$B0,$E3,$20,$70,$E4,$70,$B0,$E3,$20,$70
    .byte $E4,$70,$B0,$E3,$20,$70,$E4,$70,$B0,$E3,$20,$70,$22,$40,$52,$70
    .byte $02,$20,$42,$50,$21,$E4,$71,$E3,$21,$E4,$71,$47,$E3,$00,$40,$71
    .byte $40,$70,$E2,$01,$E3,$00,$40,$71,$40,$70,$E2,$01,$C0,$E4,$50,$C0
    .byte $90,$C0,$E3,$00,$C0,$50,$C0,$E4,$90,$C0,$E3,$00,$C0,$50,$C0,$90
    .byte $E4,$20,$70,$B0,$70,$20,$70,$B0,$70,$20,$70,$B0,$70,$20,$70,$B0
    .byte $70,$E3,$00,$40,$70,$40,$00,$40,$70,$40,$00,$40,$70,$40,$00,$40
    .byte $70,$40,$E4,$90,$E3,$00,$40,$70,$00,$40,$90,$E2,$00,$41,$01,$E3
    .byte $91,$41,$E4,$B0,$E3,$40,$E4,$70,$B0,$E3,$40,$70,$B0,$E2,$40,$E3
    .byte $71,$E2,$41,$E3,$B1,$71,$E4,$20,$20,$21,$70,$70,$71,$B0,$B0,$B1
    .byte $E3,$20,$20,$21,$0F,$FE,$FF
    .addr B054_99CF             ; 9AB6
; data region $0A9AB8-$0A9AB8 (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_9AB9:
    .byte $EA,$05,$D6,$02,$E3,$01,$C1,$41,$C1,$21,$21,$21,$21,$41,$01,$41
    .byte $01,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$71,$C1,$71,$C1,$51,$21,$21
    .byte $C1,$01,$C1,$01,$C1,$51,$C1,$51,$C1,$51,$51,$51,$C1,$71,$C1,$71
    .byte $C1,$71,$71,$71,$C1,$21,$C1,$21,$C1,$41,$C1,$41,$41,$21,$C1,$21
    .byte $C1,$01,$C1,$01,$C1,$01,$C1,$71,$C1,$41,$C1,$01,$C1,$01,$C1,$91
    .byte $C1,$51,$C1,$C1,$51,$21,$21,$C1,$21,$21,$21,$C1,$21,$01,$01,$01
    .byte $C1,$01,$01,$01,$C1,$41,$41,$41,$C1,$41,$41,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$41,$21,$C1,$21,$C1,$21,$21,$21,$21,$01,$01,$01
    .byte $01,$01,$C1,$01,$C1,$FE,$FF
    .addr B054_9AB9             ; 9B40
; data region $0A9B42-$0A9B42 (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_9B43:
    .byte $02,$00
    .addr B054_9B4D             ; 9B45
    .byte $01
    .addr B054_9BE9             ; 9B48
    .byte $02
    .addr B054_9C87             ; 9B4B
B054_9B4D:
    .byte $E9,$30,$EA,$03,$D6,$70,$02,$12,$E3,$42,$50,$42,$50,$41,$C1,$E2
    .byte $01,$C1,$E3,$42,$50,$42,$50,$75,$01,$92,$50,$92,$50,$02,$50,$91
    .byte $C1,$72,$50,$22,$E4,$B0,$E3,$01,$C1,$E4,$71,$71,$E3,$42,$40,$42
    .byte $50,$22,$20,$22,$40,$B2,$B0,$B2,$E2,$00,$E3,$92,$90,$92,$B0,$72
    .byte $50,$42,$30,$25,$10,$02,$E4,$B0,$E3,$0F,$32,$00,$32,$00,$32,$00
    .byte $71,$01,$A2,$70,$A2,$70,$A2,$70,$E2,$21,$E3,$71,$32,$00,$32,$00
    .byte $32,$00,$71,$01,$A2,$70,$A2,$70,$A2,$70,$E2,$21,$E3,$71,$E2,$31
    .byte $01,$E3,$71,$31,$01,$E4,$71,$81,$91,$E2,$21,$E3,$A1,$71,$21,$A1
    .byte $71,$21,$E4,$71,$E3,$22,$70,$22,$70,$A2,$70,$E4,$B2,$70,$E3,$01
    .byte $C1,$01,$C1,$01,$C1,$01,$C1,$FE,$FF
    .addr B054_9B4D             ; 9BE6
; data region $0A9BE8-$0A9BE8 (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_9BE9:
    .byte $EA,$03,$D6,$70,$02,$12,$E3,$02,$20,$02,$20,$41,$51,$71,$E2,$01
    .byte $E3,$02,$20,$02,$20,$41,$C1,$01,$C1,$22,$50,$22,$50,$42,$50,$41
    .byte $C1,$22,$20,$22,$20,$01,$01,$21,$21,$42,$40,$42,$50,$22,$20,$22
    .byte $40,$72,$70,$72,$90,$51,$41,$21,$01,$71,$51,$41,$C1,$21,$C1,$E4
    .byte $71,$71,$E3,$01,$41,$71,$C1,$41,$C1,$71,$C1,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$E4,$71,$71,$71,$71,$71,$71,$71,$71,$E3,$31,$01,$31
    .byte $01,$01,$C1,$41,$71,$E4,$A1,$71,$A1,$71,$E3,$21,$C1,$71,$B1,$01
    .byte $31,$E4,$71,$E3,$01,$E4,$71,$C1,$E3,$01,$C1,$21,$E4,$71,$A1,$E3
    .byte $21,$E4,$A1,$C1,$E3,$21,$C1,$E4,$71,$C1,$71,$C1,$72,$70,$72,$70
    .byte $E3,$01,$01,$01,$01,$01,$01,$01,$01,$FE,$FF
    .addr B054_9BE9             ; 9C84
; data region $0A9C86-$0A9C86 (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_9C87:
    .byte $EA,$03,$D6,$02,$E3,$01,$C1,$01,$C1,$41,$C1,$71,$C1,$01,$C1,$01
    .byte $C1,$41,$C1,$01,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21
    .byte $C1,$01,$C1,$C1,$21,$41,$C1,$41,$C1,$21,$C1,$21,$C1,$71,$C1,$71
    .byte $C1,$41,$C1,$41,$C1,$21,$C1,$41,$C1,$21,$C1,$01,$C1,$01,$C1,$71
    .byte $C1,$41,$C1,$71,$C1,$01,$C1,$01,$C1,$01,$C1,$01,$C1,$71,$C1,$71
    .byte $C1,$71,$C1,$C1,$71,$01,$C1,$01,$01,$01,$C1,$01,$01,$71,$C1,$71
    .byte $71,$71,$71,$71,$C1,$01,$C1,$01,$01,$01,$C1,$01,$01,$21,$C1,$21
    .byte $21,$21,$C1,$21,$21,$71,$C1,$71,$C1,$71,$71,$71,$71,$01,$C1,$01
    .byte $C1,$01,$01,$01,$01,$FE,$FF
    .addr B054_9C87             ; 9D0E
; data region $0A9D10-$0A9D10 (unused): $FD after an FE FF jump word ending a sound stream; never reached
    .byte $FD
B054_9D11:
    .byte $00,$04
    .addr B054_9D15             ; 9D13
B054_9D15:
    .byte $05,$50,$89,$00,$00,$51,$05,$60,$52,$FF
B054_9D1F:
    .byte $00,$05
    .addr B054_9D23             ; 9D21
B054_9D23:
    .byte $01,$FB,$EE,$EF,$FE,$02,$01,$EF,$F8,$EF,$F8,$EF,$EC,$EB,$EB,$EB
    .byte $EB,$02,$DB,$CD,$BC,$AB,$9B,$BB,$7B,$6B,$03,$5B,$4B,$3C,$2C,$1B
    .byte $FF
B054_9D44:
    .byte $01,$04
    .addr B054_9D4B             ; 9D46
    .byte $05
    .addr B054_9D7B             ; 9D49
B054_9D4B:
    .byte $01,$70,$A2,$FB,$F3,$BA,$83,$97,$53,$37,$23,$17,$FE,$18,$FB,$B3
    .byte $8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FB,$73,$8A,$33,$37,$23,$27
    .byte $13,$27,$FE,$03,$FB,$43,$8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FF
B054_9D7B:
    .byte $02,$FB,$6E,$5E,$FE,$03,$02,$FB,$EA,$EF,$FE,$02,$0A,$EE,$01,$EF
    .byte $02,$FB,$EA,$EF,$FE,$04,$0A,$ED,$01,$EF,$0A,$ED,$ED,$03,$FB,$E9
    .byte $EF,$FE,$04,$0A,$ED,$01,$EF,$03,$EA,$EF,$0A,$ED,$01,$EF,$07,$EC
    .byte $EB,$DB,$CB,$BB,$AB,$9B,$8B,$7B,$6B,$5C,$4B,$3B,$2C,$1C,$FF
B054_9DBA:
    .byte $00,$04
    .addr B054_9DBE             ; 9DBC
B054_9DBE:
    .byte $03,$33,$83,$64,$33,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$00
    .byte $FF
B054_9DCF:
    .byte $00,$04
    .addr B054_9DD3             ; 9DD1
B054_9DD3:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B054_9DD9:
    .byte $00,$04
    .addr B054_9DDD             ; 9DDB
B054_9DDD:
    .byte $08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00
