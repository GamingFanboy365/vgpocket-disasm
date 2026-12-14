; Shared engine (10 games) -- bank $01C, file $038000-$039FFF, CPU $A000-$BFFF
; code 3012 bytes, CPU data 2920, graphics 0, untouched 3315
.segment "BANK_01C"

    .byte $0C
SoundStopAll:
; clears the six channels' sound numbers $0707-$070C and $076A, then SoundSilenceApu
    LDA #$00                    ; A001
    STX $F2                     ; A003
    TAX                         ; A005
B01C_A006:
    STA $0707,X                 ; A006
    INX                         ; A009
    CPX #$06                    ; A00A
    BCC B01C_A006               ; A00C
    STA $076A                   ; A00E
    LDX $F2                     ; A011
SoundSilenceApu:
; triangle off (linear counter 0), square 1/2 and noise volume $30, sweeps $7F, with SoundDelay between writes
    LDA #$0B                    ; A013
    STA SND_CHN                 ; A015
    LDA #$00                    ; A018
    STA TRI_LINEAR              ; A01A
    LDA #$0F                    ; A01D
    STA SND_CHN                 ; A01F
    LDA #$30                    ; A022
    STA SQ1_VOL                 ; A024
    JSR SoundDelay              ; A027
    STA SQ2_VOL                 ; A02A
    JSR SoundDelay              ; A02D
    STA NOISE_VOL               ; A030
    JSR SoundDelay              ; A033
    LDA #$7F                    ; A036
    JSR SoundDelay              ; A038
    STA SQ1_SWEEP               ; A03B
    JSR SoundDelay              ; A03E
    STA SQ2_SWEEP               ; A041
    RTS                         ; A044
SoundPlay:
; sound A ($075E): numbers $28 and up stop everything first; the sound's header (table at $B02C) starts each listed channel whose current sound number is not higher
    STA $075E                   ; A045
    CMP #$37                    ; A048
    BCC B01C_A04F               ; A04A
    JMP PlayDmcSample           ; A04C
B01C_A04F:
    CMP #$28                    ; A04F
    BCC B01C_A056               ; A051
    JSR SoundStopAll            ; A053
B01C_A056:
    JMP B01C_A059               ; A056
B01C_A059:
    STX $F4                     ; A059
    STY $F5                     ; A05B
    LDA $075E                   ; A05D
    ASL A                       ; A060
    TAY                         ; A061
    LDA B01C_B02C,Y             ; A062
    STA $F8                     ; A065
    INY                         ; A067
    LDA B01C_B02C,Y             ; A068
    STA $F9                     ; A06B
    LDY #$00                    ; A06D
    LDA ($F8),Y                 ; A06F
    STA $FA                     ; A071
B01C_A073:
    INY                         ; A073
    LDA ($F8),Y                 ; A074
    TAX                         ; A076
    LDA $075E                   ; A077
    CMP $0707,X                 ; A07A
    BCS B01C_A084               ; A07D
    INY                         ; A07F
    INY                         ; A080
    JMP B01C_A0EA               ; A081
B01C_A084:
    INY                         ; A084
    LDA ($F8),Y                 ; A085
    STA $0725,X                 ; A087
    STA $F6                     ; A08A
    INY                         ; A08C
    LDA ($F8),Y                 ; A08D
    STA $072B,X                 ; A08F
    STA $F7                     ; A092
    LDA #$00                    ; A094
    STA $0719,X                 ; A096
    LDA #$01                    ; A099
    STA $0701,X                 ; A09B
    CPX #$03                    ; A09E
    BEQ B01C_A0CE               ; A0A0
    LDA #$F8                    ; A0A2
    STA $0755,X                 ; A0A4
    CPX #$05                    ; A0A7
    BEQ B01C_A0CE               ; A0A9
    LDA #$00                    ; A0AB
    STA $0772,X                 ; A0AD
    STA $076D,X                 ; A0B0
    STA $0786,X                 ; A0B3
    CPX #$04                    ; A0B6
    BEQ B01C_A0CE               ; A0B8
    STA $078E,X                 ; A0BA
    CPX #$02                    ; A0BD
    BEQ B01C_A0CE               ; A0BF
    STA $07B9,X                 ; A0C1
    LDA #$01                    ; A0C4
    STA $07AD,X                 ; A0C6
    LDA #$80                    ; A0C9
    STA $07BB,X                 ; A0CB
B01C_A0CE:
    STY $F2                     ; A0CE
    LDY #$00                    ; A0D0
    LDA ($F6),Y                 ; A0D2
    INY                         ; A0D4
    CMP #$10                    ; A0D5
    BCC B01C_A0DE               ; A0D7
    CPX #$04                    ; A0D9
    BEQ B01C_A0DE               ; A0DB
    DEY                         ; A0DD
B01C_A0DE:
    TYA                         ; A0DE
    STA $0713,X                 ; A0DF
    LDY $F2                     ; A0E2
    LDA $075E                   ; A0E4
    STA $0707,X                 ; A0E7
B01C_A0EA:
    DEC $FA                     ; A0EA
    BMI B01C_A0F1               ; A0EC
    JMP B01C_A073               ; A0EE
B01C_A0F1:
    LDX $F4                     ; A0F1
    LDY $F5                     ; A0F3
    RTS                         ; A0F5
    .byte $8D,$5D,$07,$C9,$00,$F0,$03,$4C,$13,$A0,$AD,$0B,$07,$D0,$0C,$AD
    .byte $07,$07,$F0,$07,$A2,$00,$A0,$00,$20,$1C,$A1,$60
B01C_A112:
    LDA #$30                    ; A112
    STA SQ1_VOL,X               ; A114
    JSR SoundDelay              ; A117
    BNE B01C_A12E               ; A11A
SoundRestartSquare:
; channel muted ($0713 & $41 or $0769): volume $30, else SoundWriteVolume; then period $07A9 / $0755 to the square registers
    LDA $0713,X                 ; A11C
    AND #$41                    ; A11F
    ORA $0769                   ; A121
    BNE B01C_A112               ; A124
    LDA $075B,X                 ; A126
    JSR SoundWriteVolume        ; A129
    LDX #$00                    ; A12C
B01C_A12E:
    LDA $07A9,X                 ; A12E
    STA SQ1_LO,Y                ; A131
    JSR SoundDelay              ; A134
    LDA $0755,X                 ; A137
    ORA #$08                    ; A13A
    STA SQ1_HI,Y                ; A13C
    JMP SoundDelay              ; A13F
    .byte $AD,$6A,$07,$F0,$11,$EE,$70,$07,$AD,$70,$07,$CD,$6A,$07,$D0,$06
    .byte $A9,$00,$8D,$70,$07,$60,$AD,$00,$07,$CD,$69,$07,$F0,$03,$20,$F6
    .byte $A0
SoundUpdateChannels:
; SoundUpdateChannel for each of the six channels that has a sound ($0707,X), register offset from the table at $AD27
    LDX #$00                    ; A163
    LDY #$00                    ; A165
B01C_A167:
    STX $0758                   ; A167
    STY $075D                   ; A16A
    LDA $0707,X                 ; A16D
    BEQ B01C_A175               ; A170
    JSR SoundUpdateChannel      ; A172
B01C_A175:
    INX                         ; A175
    CPX #$06                    ; A176
    BEQ B01C_A181               ; A178
    LDA B01C_AD27,X             ; A17A
    TAY                         ; A17D
    JMP B01C_A167               ; A17E
B01C_A181:
    RTS                         ; A181
SoundUpdateChannel:
; counts the note length $0701 down; at 0 reads the stream (SoundReadStream), else runs the volume envelope
    JSR SelectSoundStubY        ; A182
    LDA $0769                   ; A185
    BEQ B01C_A191               ; A188
    LDA $0707,X                 ; A18A
    CMP #$27                    ; A18D
    BNE B01C_A181               ; A18F
B01C_A191:
    DEC $0701,X                 ; A191
    BNE B01C_A1A8               ; A194
    LDY #$00                    ; A196
    LDA $0725,X                 ; A198
    STA $F0                     ; A19B
    LDA $072B,X                 ; A19D
    STA $F1                     ; A1A0
    LDA $0713,X                 ; A1A2
    JMP SoundReadStream         ; A1A5
B01C_A1A8:
    CPX #$02                    ; A1A8
    BEQ B01C_A21D               ; A1AA
    BCS B01C_A181               ; A1AC
    LDA $0713,X                 ; A1AE
    AND #$41                    ; A1B1
    BNE B01C_A181               ; A1B3
    LDA $07BB,X                 ; A1B5
    BMI B01C_A1DE               ; A1B8
    LDA $070D,X                 ; A1BA
    STA $F2                     ; A1BD
    LDA $07BB,X                 ; A1BF
    AND #$10                    ; A1C2
    BEQ B01C_A1CB               ; A1C4
    LDA $F2                     ; A1C6
    ASL A                       ; A1C8
    STA $F2                     ; A1C9
B01C_A1CB:
    LDA $0701,X                 ; A1CB
B01C_A1CE:
    SEC                         ; A1CE
    SBC $F2                     ; A1CF
    BEQ B01C_A20D               ; A1D1
    BCS B01C_A1CE               ; A1D3
B01C_A1D5:
    LDA $0713,X                 ; A1D5
    AND #$06                    ; A1D8
    CMP #$06                    ; A1DA
    BEQ B01C_A1ED               ; A1DC
B01C_A1DE:
    LDA $0772,X                 ; A1DE
    AND #$10                    ; A1E1
    BEQ B01C_A1ED               ; A1E3
    DEC $07AD,X                 ; A1E5
    BNE B01C_A1ED               ; A1E8
    INC $07AD,X                 ; A1EA
B01C_A1ED:
    DEC $0799,X                 ; A1ED
    BNE B01C_A20C               ; A1F0
    INC $0799,X                 ; A1F2
    JSR SoundStartRelease       ; A1F5
    LDA $0713,X                 ; A1F8
    AND #$06                    ; A1FB
    TAY                         ; A1FD
    LDA B01C_AD2D,Y             ; A1FE
    STA $F2                     ; A201
    INY                         ; A203
    LDA B01C_AD2D,Y             ; A204
    STA $F3                     ; A207
    JMP ($00F2)                 ; A209
B01C_A20C:
    RTS                         ; A20C
B01C_A20D:
    LDA $0791,X                 ; A20D
    STA $FC                     ; A210
    LDA $0794,X                 ; A212
    STA $FD                     ; A215
    JSR StorePeriodHistory      ; A217
    JMP B01C_A1D5               ; A21A
B01C_A21D:
    INC $0764                   ; A21D
    LDA $0764                   ; A220
    AND #$40                    ; A223
    BNE B01C_A248               ; A225
    LDA $0764                   ; A227
    AND #$0F                    ; A22A
    BNE B01C_A248               ; A22C
    LDA $0761,X                 ; A22E
    BEQ B01C_A248               ; A231
    CMP #$80                    ; A233
    BCS B01C_A248               ; A235
    LDA $0789                   ; A237
    SEC                         ; A23A
    SBC #$40                    ; A23B
    BCC B01C_A248               ; A23D
    STA $0789                   ; A23F
    .byte $8D,$08,$40,$20,$AB,$AC
B01C_A248:
    RTS                         ; A248
SoundStepEnvelope:
; next step of envelope $0797 (table at $ADA5): volume, hold time $0799, loop commands $FB-$FF
    LDA $0797,X                 ; A249
    ASL A                       ; A24C
    TAY                         ; A24D
    LDA B01C_ADA5,Y             ; A24E
    STA $F2                     ; A251
    INY                         ; A253
    LDA B01C_ADA5,Y             ; A254
    STA $F3                     ; A257
B01C_A259:
    LDA $079B,X                 ; A259
    TAY                         ; A25C
    LDA ($F2),Y                 ; A25D
    CMP #$FB                    ; A25F
    BCS B01C_A2BE               ; A261
    CMP #$10                    ; A263
    BCC B01C_A26E               ; A265
    LSR A                       ; A267
    LSR A                       ; A268
    LSR A                       ; A269
    LSR A                       ; A26A
    STA $0799,X                 ; A26B
B01C_A26E:
    INC $079B,X                 ; A26E
    LDA ($F2),Y                 ; A271
    AND #$0F                    ; A273
    BEQ SoundSetVolume          ; A275
    SEC                         ; A277
    SBC $07BF,X                 ; A278
    BCC B01C_A281               ; A27B
    BEQ B01C_A281               ; A27D
    BNE SoundSetVolume          ; A27F
B01C_A281:
    LDA #$01                    ; A281
SoundSetVolume:
; $075B = A, then SoundWriteVolume
    STA $075B,X                 ; A283
SoundWriteVolume:
; volume minus fade $076D (at least 1), duty bits $0767 or $07B9, to the channel's volume register unless the effect channel has it (SoundChannelReg)
    ORA $075B,X                 ; A286
    BEQ B01C_A293               ; A289
    SEC                         ; A28B
    SBC $076D,X                 ; A28C
    BCC B01C_A2B0               ; A28F
    BEQ B01C_A2B0               ; A291
B01C_A293:
    STA $F2                     ; A293
    LDA $0772,X                 ; A295
    AND #$20                    ; A298
    BNE B01C_A2B4               ; A29A
    LDA $F2                     ; A29C
    ORA $0767,X                 ; A29E
B01C_A2A1:
    JSR SoundChannelReg         ; A2A1
    BCS B01C_A2AC               ; A2A4
    STA SQ1_VOL,X               ; A2A6
    JSR SoundDelay              ; A2A9
B01C_A2AC:
    LDX $0758                   ; A2AC
    RTS                         ; A2AF
B01C_A2B0:
    LDA #$01                    ; A2B0
    BNE B01C_A293               ; A2B2
B01C_A2B4:
    LDA $07B9,X                 ; A2B4
    AND #$F0                    ; A2B7
    ORA $F2                     ; A2B9
    JMP B01C_A2A1               ; A2BB
B01C_A2BE:
    CMP #$FE                    ; A2BE
    BEQ B01C_A2D0               ; A2C0
    BCS B01C_A343               ; A2C2
    INC $079B,X                 ; A2C4
    LDA $079B,X                 ; A2C7
    STA $079F,X                 ; A2CA
    JMP B01C_A259               ; A2CD
B01C_A2D0:
    INY                         ; A2D0
    INC $079D,X                 ; A2D1
    LDA ($F2),Y                 ; A2D4
    CMP $079D,X                 ; A2D6
    BNE B01C_A2EC               ; A2D9
    LDA #$00                    ; A2DB
    STA $079D,X                 ; A2DD
    STA $079F,X                 ; A2E0
    INC $079B,X                 ; A2E3
    INC $079B,X                 ; A2E6
    JMP B01C_A259               ; A2E9
B01C_A2EC:
    LDA $079F,X                 ; A2EC
    STA $079B,X                 ; A2EF
    JMP B01C_A259               ; A2F2
B01C_A2F5:
    .byte $DE,$9B,$07,$30,$49,$DE,$5B,$07,$30,$06,$BD,$5B,$07,$4C,$83,$A2
    .byte $FE,$5B,$07,$60
B01C_A309:
    LDA $0713,X                 ; A309
    AND #$02                    ; A30C
    BNE B01C_A35A               ; A30E
SoundStartRelease:
; unless already released ($0713 bits 1-2 both set): when note length $0701 drops below $07A1, sets bits 1-2 (entry 6 of the envelope handler table at $AD2D); with $07B9 bits 2-3 set, SoundSetVolume (($07B9 & $0C) / 4)
    LDA $0713,X                 ; A310
    AND #$06                    ; A313
    CMP #$06                    ; A315
    BEQ B01C_A34D               ; A317
    LDA $0701,X                 ; A319
    CMP $07A1,X                 ; A31C
    BCS B01C_A34D               ; A31F
    LDA $0713,X                 ; A321
    ORA #$06                    ; A324
    STA $0713,X                 ; A326
    LDA $07B9,X                 ; A329
    AND #$0C                    ; A32C
    BNE B01C_A34E               ; A32E
    JMP SelectReleaseVolumeFlags; A330
SelectReleaseVolumeFlags:
; at the release: sets $0772,X bit 5 when bit 1 of $07B9,X is set (SoundWriteVolume then uses the high nibble of $07B9,X instead of the duty)
    LDA $07B9,X                 ; A333
    AND #$02                    ; A336
    BEQ B01C_A342               ; A338
    LDA $0772,X                 ; A33A
    ORA #$20                    ; A33D
    STA $0772,X                 ; A33F
B01C_A342:
    RTS                         ; A342
B01C_A343:
    LDA $0713,X                 ; A343
    ORA #$04                    ; A346
    AND #$FD                    ; A348
    STA $0713,X                 ; A34A
B01C_A34D:
    RTS                         ; A34D
B01C_A34E:
    LSR A                       ; A34E
    LSR A                       ; A34F
    STA $F2                     ; A350
    JSR SelectReleaseVolumeFlags; A352
    LDA $F2                     ; A355
    JMP SoundSetVolume          ; A357
B01C_A35A:
    LDA $07BB,X                 ; A35A
    BMI B01C_A389               ; A35D
    STY $F2                     ; A35F
    LDA $07BB,X                 ; A361
    AND #$0F                    ; A364
    STA $F4                     ; A366
    LDA $07BD,X                 ; A368
    SEC                         ; A36B
    SBC #$01                    ; A36C
    AND #$03                    ; A36E
    SEC                         ; A370
    SBC $F4                     ; A371
    AND #$03                    ; A373
    CPX #$01                    ; A375
    BNE B01C_A37B               ; A377
    ORA #$04                    ; A379
B01C_A37B:
    TAY                         ; A37B
    LDA $07C1,Y                 ; A37C
    STA $FC                     ; A37F
    LDA $07C9,Y                 ; A381
    STA $FD                     ; A384
    JSR WriteFullChannelPeriod  ; A386
B01C_A389:
    LDA $07B9,X                 ; A389
    AND #$0C                    ; A38C
    BNE B01C_A34D               ; A38E
    LDA $0797,X                 ; A390
    BMI B01C_A3BA               ; A393
    LDA $079B,X                 ; A395
    BMI B01C_A3BA               ; A398
    DEC $07A7,X                 ; A39A
    BEQ B01C_A3A2               ; A39D
    JMP SoundStepEnvelope       ; A39F
B01C_A3A2:
    INC $07BF,X                 ; A3A2
    LDA $07BF,X                 ; A3A5
    CMP #$10                    ; A3A8
    BCC B01C_A3B1               ; A3AA
    LDA #$0F                    ; A3AC
    STA $07BF,X                 ; A3AE
B01C_A3B1:
    LDA $07A5,X                 ; A3B1
    STA $07A7,X                 ; A3B4
    JMP SoundStepEnvelope       ; A3B7
B01C_A3BA:
    DEC $07A7,X                 ; A3BA
    BNE B01C_A34D               ; A3BD
    LDA $07A5,X                 ; A3BF
    STA $07A7,X                 ; A3C2
    DEC $075B,X                 ; A3C5
    BMI B01C_A3D3               ; A3C8
    LDA #$01                    ; A3CA
    CMP $075B,X                 ; A3CC
    BEQ B01C_A3D3               ; A3CF
    BCS B01C_A3D9               ; A3D1
B01C_A3D3:
    LDA $075B,X                 ; A3D3
    JMP SoundWriteVolume        ; A3D6
B01C_A3D9:
    INC $075B,X                 ; A3D9
    RTS                         ; A3DC
UpdatePitchEnvelope:
; pitch envelope $07B1,X (table $ADA5) at step $07B3,X: below 8 adds, from 8 subtracts the scaled step to/from the period $0791/$0794 (ScalePitchStep); $FB-$FF loop and end codes; same code as UpdatePitchEnvelope in Smart Monkey
    LDA $07B1,X                 ; A3DD
    ASL A                       ; A3E0
    TAY                         ; A3E1
    LDA B01C_ADA5,Y             ; A3E2
    STA $F2                     ; A3E5
    INY                         ; A3E7
    LDA B01C_ADA5,Y             ; A3E8
    STA $F3                     ; A3EB
    LDA $07B3,X                 ; A3ED
    TAY                         ; A3F0
    LDA ($F2),Y                 ; A3F1
    CMP #$FB                    ; A3F3
    BCS B01C_A469               ; A3F5
    CMP #$10                    ; A3F7
    BCC B01C_A402               ; A3F9
    LSR A                       ; A3FB
    LSR A                       ; A3FC
    LSR A                       ; A3FD
    LSR A                       ; A3FE
    STA $07AD,X                 ; A3FF
B01C_A402:
    INC $07B3,X                 ; A402
    LDA ($F2),Y                 ; A405
    AND #$0F                    ; A407
    STA $F2                     ; A409
    CMP #$08                    ; A40B
    BCS B01C_A416               ; A40D
    JSR ScalePitchStep          ; A40F
    JSR AddPitchStep            ; A412
    RTS                         ; A415
B01C_A416:
    LDA #$10                    ; A416
    SEC                         ; A418
    SBC $F2                     ; A419
    STA $F2                     ; A41B
    JSR ScalePitchStep          ; A41D
    JSR SubtractPitchStep       ; A420
    RTS                         ; A423
ScalePitchStep:
; $F2 = $F2 times $07AF,X by repeated addition; X reloaded from $0758
    LDA $07AF,X                 ; A424
    TAX                         ; A427
    LDA $F2                     ; A428
B01C_A42A:
    DEX                         ; A42A
    BEQ B01C_A433               ; A42B
    CLC                         ; A42D
    ADC $F2                     ; A42E
    JMP B01C_A42A               ; A430
B01C_A433:
    LDX $0758                   ; A433
    STA $F2                     ; A436
    RTS                         ; A438
AddPitchStep:
; $FC/$FD = period $0791/$0794,X + A
    CLC                         ; A439
    ADC $0791,X                 ; A43A
    STA $FC                     ; A43D
    BCC B01C_A449               ; A43F
    LDA $0794,X                 ; A441
    STA $FD                     ; A444
    INC $FD                     ; A446
    RTS                         ; A448
B01C_A449:
    LDA $0794,X                 ; A449
    STA $FD                     ; A44C
    RTS                         ; A44E
SubtractPitchStep:
; $FC/$FD = period $0791/$0794,X - $F2
    LDA $0791,X                 ; A44F
    SEC                         ; A452
    SBC $F2                     ; A453
    BCS B01C_A461               ; A455
    STA $FC                     ; A457
    LDA $0794,X                 ; A459
    STA $FD                     ; A45C
    DEC $FD                     ; A45E
    RTS                         ; A460
B01C_A461:
    STA $FC                     ; A461
    LDA $0794,X                 ; A463
    STA $FD                     ; A466
    RTS                         ; A468
B01C_A469:
    CMP #$FE                    ; A469
    BEQ B01C_A47B               ; A46B
    BCS B01C_A4A0               ; A46D
    INC $07B3,X                 ; A46F
    LDA $07B3,X                 ; A472
    STA $07B5,X                 ; A475
    JMP UpdatePitchEnvelope     ; A478
B01C_A47B:
    INY                         ; A47B
    INC $07B7,X                 ; A47C
    LDA ($F2),Y                 ; A47F
    CMP $07B7,X                 ; A481
    BNE B01C_A497               ; A484
    LDA #$00                    ; A486
    STA $07B7,X                 ; A488
    STA $07B5,X                 ; A48B
    INC $07B3,X                 ; A48E
    INC $07B3,X                 ; A491
    JMP UpdatePitchEnvelope     ; A494
B01C_A497:
    LDA $07B5,X                 ; A497
    STA $07B3,X                 ; A49A
    JMP UpdatePitchEnvelope     ; A49D
B01C_A4A0:
    LDA #$FF                    ; A4A0
    STA $07AD,X                 ; A4A2
    RTS                         ; A4A5
SoundReadStream:
; stream at ($F0): bit 0 of the channel mode selects the alternate reader at $A598
    LSR A                       ; A4A6
    BCC SoundStreamCommand      ; A4A7
    JMP SoundReadStreamAlt      ; A4A9
SoundStreamCommand:
; command byte: below $C0 a note (SoundStreamNote), else one of four command groups through the table at $AD41; the noise channel has its own decoding
    LDA $0758                   ; A4AC
    CMP #$03                    ; A4AF
    BEQ B01C_A4D9               ; A4B1
    LDA ($F0),Y                 ; A4B3
    AND #$F0                    ; A4B5
    CMP #$C0                    ; A4B7
    BCS B01C_A4BE               ; A4B9
    JMP SoundStreamNote         ; A4BB
B01C_A4BE:
    AND #$30                    ; A4BE
    LSR A                       ; A4C0
    LSR A                       ; A4C1
    LSR A                       ; A4C2
    TAX                         ; A4C3
    LDA B01C_AD41,X             ; A4C4
    STA $F2                     ; A4C7
    INX                         ; A4C9
    LDA B01C_AD41,X             ; A4CA
    STA $F3                     ; A4CD
    LDX $0758                   ; A4CF
    LDA ($F0),Y                 ; A4D2
    AND #$0F                    ; A4D4
    JMP ($00F2)                 ; A4D6
B01C_A4D9:
    LDA ($F0),Y                 ; A4D9
    AND #$F0                    ; A4DB
    CMP #$F0                    ; A4DD
    BNE B01C_A4EF               ; A4DF
    LDA ($F0),Y                 ; A4E1
    AND #$0F                    ; A4E3
    CMP #$0B                    ; A4E5
    BCS B01C_A4EC               ; A4E7
    JMP SoundSetNoteLength      ; A4E9
B01C_A4EC:
    JMP RunFlowCommand          ; A4EC
B01C_A4EF:
    CMP #$E0                    ; A4EF
    BEQ B01C_A535               ; A4F1
    CMP #$D0                    ; A4F3
    BEQ B01C_A4FA               ; A4F5
    JMP SoundSetNoteLength      ; A4F7
B01C_A4FA:
    LDA ($F0),Y                 ; A4FA
    AND #$0F                    ; A4FC
    STA $070D,X                 ; A4FE
    LDA $0713,X                 ; A501
    AND #$7F                    ; A504
    STA $0713,X                 ; A506
    INY                         ; A509
    JMP B01C_A4D9               ; A50A
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA ($F0),Y                 ; A50D
    LSR A                       ; A50F
    LSR A                       ; A510
    LSR A                       ; A511
    LSR A                       ; A512
    CMP #$0F                    ; A513
    BNE B01C_A51D               ; A515
    LDA #$0F                    ; A517
    STA SND_CHN                 ; A519
    RTS                         ; A51C
B01C_A51D:
    CMP #$0C                    ; A51D
    BNE B01C_A522               ; A51F
    RTS                         ; A521
B01C_A522:
    TAX                         ; A522
    LDA $0716                   ; A523
    BMI B01C_A560               ; A526
    LDA B01C_AD1B,X             ; A528
    LDX $0758                   ; A52B
    .byte $C9,$37,$B0,$35,$4C,$FA,$AC
B01C_A535:
    LDA $0713,X                 ; A535
    ORA #$80                    ; A538
    STA $0713,X                 ; A53A
    LDA ($F0),Y                 ; A53D
    AND #$0F                    ; A53F
    CMP #$04                    ; A541
    BNE B01C_A54E               ; A543
    LDA #$03                    ; A545
    STA $0784                   ; A547
B01C_A54A:
    INY                         ; A54A
    JMP B01C_A4D9               ; A54B
B01C_A54E:
    CMP #$03                    ; A54E
    BNE B01C_A557               ; A550
    LDA #$0F                    ; A552
    STA $0784                   ; A554
B01C_A557:
    BNE B01C_A54A               ; A557
    LDA #$1B                    ; A559
    STA $0784                   ; A55B
    BNE B01C_A54A               ; A55E
B01C_A560:
    TXA                         ; A560
    CLC                         ; A561
    ADC $0784                   ; A562
    BNE B01C_A570               ; A565
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; A567
    SBC #$35                    ; A568
    STA $075E                   ; A56A
    LDA $075E                   ; A56D
B01C_A570:
    ASL A                       ; A570
    ASL A                       ; A571
    TAX                         ; A572
    LDA #$0F                    ; A573
    STA SND_CHN                 ; A575
    LDA B01C_AF6F,X             ; A578
    STA DMC_FREQ                ; A57B
    LDA B01C_AF70,X             ; A57E
    STA DMC_RAW                 ; A581
    LDA B01C_AF71,X             ; A584
    STA DMC_START               ; A587
    LDA B01C_AF72,X             ; A58A
    STA DMC_LEN                 ; A58D
    LDA #$1F                    ; A590
    STA SND_CHN                 ; A592
    LDX #$03                    ; A595
    RTS                         ; A597
SoundReadStreamAlt:
; stream reader used when bit 0 of the channel mode is set (SoundReadStream); bytes $FB and up go to $AB94
    LDA ($F0),Y                 ; A598
    CMP #$E6                    ; A59A
    BCS B01C_A5A1               ; A59C
    JMP B01C_A5B6               ; A59E
B01C_A5A1:
    CMP #$F0                    ; A5A1
    BCC B01C_A5B2               ; A5A3
    AND #$0F                    ; A5A5
    CMP #$0B                    ; A5A7
    BCC B01C_A5AE               ; A5A9
    JMP RunFlowCommand          ; A5AB
B01C_A5AE:
    LDA ($F0),Y                 ; A5AE
    BNE B01C_A5B6               ; A5B0
B01C_A5B2:
    CPX #$05                    ; A5B2
    BEQ B01C_A5B6               ; A5B4
B01C_A5B6:
    AND #$F0                    ; A5B6
    CMP #$00                    ; A5B8
    BNE B01C_A62F               ; A5BA
    LDA ($F0),Y                 ; A5BC
    AND #$0F                    ; A5BE
    BNE B01C_A5C5               ; A5C0
    JMP B01C_A62F               ; A5C2
B01C_A5C5:
    STA $070D,X                 ; A5C5
    LDA $0713,X                 ; A5C8
    AND #$F9                    ; A5CB
    STA $0713,X                 ; A5CD
    INY                         ; A5D0
    LDA ($F0),Y                 ; A5D1
    CPX #$02                    ; A5D3
    BEQ B01C_A61D               ; A5D5
    CPX #$05                    ; A5D7
    BNE B01C_A5E3               ; A5D9
    LDA #$30                    ; A5DB
    STA $0767,X                 ; A5DD
    JMP B01C_A627               ; A5E0
B01C_A5E3:
    STA $0767,X                 ; A5E3
    INY                         ; A5E6
    LDA ($F0),Y                 ; A5E7
    CMP #$88                    ; A5E9
    BEQ B01C_A610               ; A5EB
    LDA $0713,X                 ; A5ED
    ORA #$80                    ; A5F0
    STA $0713,X                 ; A5F2
    LDA ($F0),Y                 ; A5F5
B01C_A5F7:
    CPX #$04                    ; A5F7
    BNE B01C_A5FE               ; A5F9
    STA $077A                   ; A5FB
B01C_A5FE:
    JSR SoundChannelReg         ; A5FE
    BCS B01C_A609               ; A601
    STA SQ1_SWEEP,X             ; A603
    JSR SoundDelay              ; A606
B01C_A609:
    LDX $0758                   ; A609
    INY                         ; A60C
B01C_A60D:
    JMP SoundReadStreamAlt      ; A60D
B01C_A610:
    LDA $0713,X                 ; A610
    AND #$7F                    ; A613
    STA $0713,X                 ; A615
    LDA #$7F                    ; A618
    JMP B01C_A5F7               ; A61A
B01C_A61D:
    STA TRI_LINEAR              ; A61D
    JSR SoundDelay              ; A620
    INY                         ; A623
    JMP SoundReadStreamAlt      ; A624
B01C_A627:
    CMP #$00                    ; A627
    BNE B01C_A60D               ; A629
    INY                         ; A62B
    JMP SoundReadStreamAlt      ; A62C
B01C_A62F:
    CPX #$05                    ; A62F
    BNE B01C_A63A               ; A631
    LDA ($F0),Y                 ; A633
    CMP #$10                    ; A635
    BNE B01C_A63A               ; A637
    INY                         ; A639
B01C_A63A:
    LDA $070D,X                 ; A63A
    STA $0701,X                 ; A63D
    LDA ($F0),Y                 ; A640
    CPX #$02                    ; A642
    BEQ B01C_A669               ; A644
    LSR A                       ; A646
    LSR A                       ; A647
    LSR A                       ; A648
    LSR A                       ; A649
    STA $0761,X                 ; A64A
    CPX #$05                    ; A64D
    BEQ B01C_A65B               ; A64F
    LDA $0767,X                 ; A651
    AND #$10                    ; A654
    BEQ B01C_A685               ; A656
    LDA $0761,X                 ; A658
B01C_A65B:
    ORA $0767,X                 ; A65B
B01C_A65E:
    JSR SoundChannelReg         ; A65E
    BCS B01C_A669               ; A661
    STA SQ1_VOL,X               ; A663
    JSR SoundDelay              ; A666
B01C_A669:
    LDX $0758                   ; A669
    LDA ($F0),Y                 ; A66C
    AND #$0F                    ; A66E
    CPX #$05                    ; A670
    BEQ B01C_A67D               ; A672
    STA $FD                     ; A674
    LDA ($F0),Y                 ; A676
    BEQ B01C_A67D               ; A678
    INY                         ; A67A
    LDA ($F0),Y                 ; A67B
B01C_A67D:
    STA $FC                     ; A67D
    JSR SoundWritePeriod        ; A67F
    JMP SoundSaveStreamPos      ; A682
B01C_A685:
    LDA $0767,X                 ; A685
    JMP B01C_A65E               ; A688
StartTriangleNote:
; triangle note (reached by JMP from StartNote for channel 2): linear counter from the channel setting times the low nibble + 1 ($90 on overflow) to TRI_LINEAR, then the period as StartNote (same code as StartTriangleNote in other games)
    LDA ($F0),Y                 ; A68B
    AND #$0F                    ; A68D
    TAX                         ; A68F
    INX                         ; A690
    LDA #$00                    ; A691
    STA $0764                   ; A693
    LDA $0763                   ; A696
    STA $F2                     ; A699
    BEQ B01C_A6B4               ; A69B
    CMP #$80                    ; A69D
    BCS B01C_A6CB               ; A69F
    INC $F2                     ; A6A1
    LDA $F2                     ; A6A3
B01C_A6A5:
    DEX                         ; A6A5
    BEQ B01C_A6B0               ; A6A6
    CLC                         ; A6A8
    ADC $F2                     ; A6A9
    BCS B01C_A6B4               ; A6AB
    JMP B01C_A6A5               ; A6AD
B01C_A6B0:
    CMP #$80                    ; A6B0
    BCC B01C_A6B6               ; A6B2
B01C_A6B4:
    LDA #$90                    ; A6B4
B01C_A6B6:
    STA TRI_LINEAR              ; A6B6
    JSR SoundDelay              ; A6B9
    STA $0789                   ; A6BC
    LDX $0758                   ; A6BF
    LDA $0772,X                 ; A6C2
    BPL B01C_A6C8               ; A6C5
    RTS                         ; A6C7
B01C_A6C8:
    JMP B01C_A769               ; A6C8
B01C_A6CB:
    SEC                         ; A6CB
    SBC #$80                    ; A6CC
    JMP B01C_A6B6               ; A6CE
B01C_A6D1:
    LDA #$01                    ; A6D1
    STA $0799,X                 ; A6D3
    LDA $0761,X                 ; A6D6
    JSR SoundSetVolume          ; A6D9
    LDA $0797,X                 ; A6DC
    AND #$0F                    ; A6DF
    STA $079B,X                 ; A6E1
    LDA $0713,X                 ; A6E4
    AND #$BB                    ; A6E7
    ORA #$02                    ; A6E9
    STA $0713,X                 ; A6EB
    LDA $0772,X                 ; A6EE
    AND #$DF                    ; A6F1
    STA $0772,X                 ; A6F3
    JMP B01C_A769               ; A6F6
SelectNoteVolumeFlags:
; at a note start: $0772,X bit 5 = bit 0 of $07B9,X
    LDA $0772,X                 ; A6F9
    AND #$DF                    ; A6FC
    STA $0772,X                 ; A6FE
    LDA $07B9,X                 ; A701
    LSR A                       ; A704
    BCC B01C_A70F               ; A705
    LDA $0772,X                 ; A707
    ORA #$20                    ; A70A
    STA $0772,X                 ; A70C
B01C_A70F:
    RTS                         ; A70F
B01C_A710:
    AND #$7F                    ; A710
    STA $F4                     ; A712
    TXA                         ; A714
    SEC                         ; A715
    SBC $F4                     ; A716
    BCS B01C_A782               ; A718
    SEC                         ; A71A
    SBC #$E8                    ; A71B
    TAX                         ; A71D
    LDA B01C_AD49,X             ; A71E
    STA $FC                     ; A721
    INX                         ; A723
    LDA B01C_AD49,X             ; A724
    STA $FD                     ; A727
    JMP B01C_A78E               ; A729
SoundStreamNote:
; SoundSetNoteLength, then the note's period and volume for the channel
    JSR SoundSetNoteLength      ; A72C
    CPX #$02                    ; A72F
    BNE B01C_A736               ; A731
    JMP StartTriangleNote       ; A733
B01C_A736:
    JSR SelectNoteVolumeFlags   ; A736
    LDA $0797,X                 ; A739
    BMI B01C_A6D1               ; A73C
    LDA #$00                    ; A73E
    STA $07BF,X                 ; A740
    STA $079B,X                 ; A743
    STA $079F,X                 ; A746
    STA $079D,X                 ; A749
    STA $0799,X                 ; A74C
    INC $0799,X                 ; A74F
    STY $F4                     ; A752
    JSR SoundStepEnvelope       ; A754
    LDY $F4                     ; A757
    LDA $0713,X                 ; A759
    AND #$B9                    ; A75C
    STA $0713,X                 ; A75E
    LDA $0772,X                 ; A761
    AND #$DF                    ; A764
    STA $0772,X                 ; A766
B01C_A769:
    LDA ($F0),Y                 ; A769
    AND #$F0                    ; A76B
    LSR A                       ; A76D
    LSR A                       ; A76E
    LSR A                       ; A76F
    TAX                         ; A770
    TYA                         ; A771
    PHA                         ; A772
    LDY $0758                   ; A773
    LDA $078E,Y                 ; A776
    BEQ B01C_A783               ; A779
    BMI B01C_A710               ; A77B
    TXA                         ; A77D
    CLC                         ; A77E
    ADC $078E,Y                 ; A77F
B01C_A782:
    TAX                         ; A782
B01C_A783:
    LDA B01C_AD61,X             ; A783
    STA $FC                     ; A786
    INX                         ; A788
    LDA B01C_AD61,X             ; A789
    STA $FD                     ; A78C
B01C_A78E:
    PLA                         ; A78E
    TAY                         ; A78F
    LDX $0758                   ; A790
    LDA $078B,X                 ; A793
    TAX                         ; A796
B01C_A797:
    CPX #$05                    ; A797
    BEQ B01C_A7A2               ; A799
    LSR $FD                     ; A79B
    ROR $FC                     ; A79D
    INX                         ; A79F
    BNE B01C_A797               ; A7A0
B01C_A7A2:
    LDX $0758                   ; A7A2
    LDA $FC                     ; A7A5
    STA $0791,X                 ; A7A7
    LDA $FD                     ; A7AA
    STA $0794,X                 ; A7AC
    CPX #$02                    ; A7AF
    BEQ B01C_A7CE               ; A7B1
    LDA $07BB,X                 ; A7B3
    BMI B01C_A7BB               ; A7B6
    JSR StorePeriodHistory      ; A7B8
B01C_A7BB:
    LDA $0772,X                 ; A7BB
    AND #$10                    ; A7BE
    BEQ B01C_A7CE               ; A7C0
    LDA $07AB,X                 ; A7C2
    BNE B01C_A7CE               ; A7C5
    TYA                         ; A7C7
    PHA                         ; A7C8
    JSR UpdatePitchEnvelope     ; A7C9
    PLA                         ; A7CC
    TAY                         ; A7CD
B01C_A7CE:
    JSR SoundWritePeriod        ; A7CE
    JMP SoundSaveStreamPos      ; A7D1
SoundWritePeriod:
; period $FC/$FD (pitch offset by SoundApplyPitchOffset, not for channel 5) to the channel's period registers; the high byte only when it differs from $0755; low byte copy in $07A9 for the squares
    CPX #$05                    ; A7D4
    BEQ WriteFullChannelPeriod  ; A7D6
    JSR SoundApplyPitchOffset   ; A7D8
    CPX #$02                    ; A7DB
    BEQ WriteFullChannelPeriod  ; A7DD
    LDA $0772,X                 ; A7DF
    AND #$10                    ; A7E2
    BEQ B01C_A7EE               ; A7E4
    LDA $07AD,X                 ; A7E6
    CMP #$FF                    ; A7E9
    BNE B01C_A7EE               ; A7EB
    RTS                         ; A7ED
B01C_A7EE:
    LDA $FD                     ; A7EE
    CMP $0755,X                 ; A7F0
    BNE B01C_A807               ; A7F3
    LDA $0713,X                 ; A7F5
    AND #$81                    ; A7F8
    CMP #$81                    ; A7FA
    BEQ WriteFullChannelPeriod  ; A7FC
    LDA $0767,X                 ; A7FE
    AND #$10                    ; A801
    BNE B01C_A817               ; A803
WriteFullChannelPeriod:
; entry of SoundWritePeriod that always writes the high byte: $FD to $0755,X and the channel's $4003, then $FC to $4002 (low byte kept in $07A9 for the squares)
    LDA $FD                     ; A805
B01C_A807:
    STA $0755,X                 ; A807
    ORA #$08                    ; A80A
    JSR SoundChannelReg         ; A80C
    BCS B01C_A817               ; A80F
    STA SQ1_HI,X                ; A811
    JSR SoundDelay              ; A814
B01C_A817:
    LDA $FC                     ; A817
    LDX $0758                   ; A819
    CPX #$02                    ; A81C
    BCS B01C_A823               ; A81E
    STA $07A9,X                 ; A820
B01C_A823:
    JSR SoundChannelReg         ; A823
    BCS B01C_A82E               ; A826
    STA SQ1_LO,X                ; A828
    JSR SoundDelay              ; A82B
B01C_A82E:
    LDX $0758                   ; A82E
    RTS                         ; A831
StorePeriodHistory:
; $FC/$FD into the channel's 4-entry ring $07C1/$07C9 (index $07BD,X, channel 1 at +4; all entries when $07BB,X bit 6 is set, which it clears); index + 1 mod 4
    STY $F2                     ; A832
    LDA $07BD,X                 ; A834
    CPX #$01                    ; A837
    BNE B01C_A83D               ; A839
    ORA #$04                    ; A83B
B01C_A83D:
    TAY                         ; A83D
    LDA $FD                     ; A83E
    STA $07C9,Y                 ; A840
    LDA $FC                     ; A843
    STA $07C1,Y                 ; A845
    LDA $07BB,X                 ; A848
    AND #$40                    ; A84B
    BEQ B01C_A86A               ; A84D
    LDA $07BB,X                 ; A84F
    AND #$BF                    ; A852
    STA $07BB,X                 ; A854
    LDA #$03                    ; A857
    STA $F4                     ; A859
B01C_A85B:
    INY                         ; A85B
    LDA $FD                     ; A85C
    STA $07C9,Y                 ; A85E
    LDA $FC                     ; A861
    STA $07C1,Y                 ; A863
    DEC $F4                     ; A866
    BNE B01C_A85B               ; A868
B01C_A86A:
    LDY $F2                     ; A86A
    INC $07BD,X                 ; A86C
    LDA $07BD,X                 ; A86F
    AND #$03                    ; A872
    STA $07BD,X                 ; A874
    RTS                         ; A877
SoundApplyPitchOffset:
; $0786 nonzero: period $FC/$FD minus $0786, or plus ($0786 & $7F) when bit 7 is set
    LDA $0786,X                 ; A878
    STA $F2                     ; A87B
    BEQ B01C_A890               ; A87D
    BPL B01C_A891               ; A87F
    AND #$7F                    ; A881
    STA $F2                     ; A883
    LDA $FC                     ; A885
    CLC                         ; A887
    ADC $F2                     ; A888
    STA $FC                     ; A88A
    BCC B01C_A890               ; A88C
    INC $FD                     ; A88E
B01C_A890:
    RTS                         ; A890
B01C_A891:
    LDA $FC                     ; A891
    SEC                         ; A893
    SBC $F2                     ; A894
    STA $FC                     ; A896
    BCS B01C_A89C               ; A898
    DEC $FD                     ; A89A
B01C_A89C:
    RTS                         ; A89C
B01C_A89D:
    JSR SoundSaveStreamPos      ; A89D
    DEY                         ; A8A0
    JMP PlayDrumNote            ; A8A1
SoundSetNoteLength:
; length $0701 = (command & $0F) * tempo $070D (0 means one unit)
    LDA ($F0),Y                 ; A8A4
    AND #$0F                    ; A8A6
SoundSetNoteLengthA:
; the same with the multiplier in A
    STA $F2                     ; A8A8
    BEQ B01C_A8B9               ; A8AA
    LDA $070D,X                 ; A8AC
B01C_A8AF:
    CLC                         ; A8AF
    ADC $070D,X                 ; A8B0
    DEC $F2                     ; A8B3
    BNE B01C_A8AF               ; A8B5
    BEQ B01C_A8BC               ; A8B7
B01C_A8B9:
    LDA $070D,X                 ; A8B9
B01C_A8BC:
    STA $0701,X                 ; A8BC
    CPX #$02                    ; A8BF
    BCS B01C_A8DE               ; A8C1
    LDA $0772,X                 ; A8C3
    AND #$10                    ; A8C6
    BEQ B01C_A8DE               ; A8C8
    LDA $07AB,X                 ; A8CA
    STA $07AD,X                 ; A8CD
    INC $07AD,X                 ; A8D0
    LDA #$00                    ; A8D3
    STA $07B3,X                 ; A8D5
    STA $07B7,X                 ; A8D8
    STA $07B5,X                 ; A8DB
B01C_A8DE:
    CPX #$02                    ; A8DE
    BEQ B01C_A8F4               ; A8E0
    CPX #$03                    ; A8E2
    BEQ B01C_A89D               ; A8E4
    LDA $07A3,X                 ; A8E6
    JSR SoundScaleLength        ; A8E9
    STA $07A1,X                 ; A8EC
    LDA #$01                    ; A8EF
    STA $07A7,X                 ; A8F1
B01C_A8F4:
    RTS                         ; A8F4
SoundScaleLength:
; A & $0F times the note length $0701, divided by 16
    AND #$0F                    ; A8F5
    STA $F2                     ; A8F7
    LDA #$00                    ; A8F9
    STA $F4                     ; A8FB
    STA $F5                     ; A8FD
B01C_A8FF:
    DEC $F2                     ; A8FF
    BMI B01C_A911               ; A901
    CLC                         ; A903
    LDA $0701,X                 ; A904
    ADC $F4                     ; A907
    STA $F4                     ; A909
    BCC B01C_A8FF               ; A90B
    INC $F5                     ; A90D
    BNE B01C_A8FF               ; A90F
B01C_A911:
    ASL A                       ; A911
    ROL $F5                     ; A912
    ASL A                       ; A914
    ROL $F5                     ; A915
    ASL A                       ; A917
    ROL $F5                     ; A918
    ASL A                       ; A91A
    ROL $F5                     ; A91B
    LDA $F5                     ; A91D
    RTS                         ; A91F
SoundChannelReg:
; X = APU register offset of channel X (table at $AD27); carry set for music square 1 while the effect channel $070B is playing
    PHA                         ; A920
    CPX #$00                    ; A921
    BEQ B01C_A92C               ; A923
B01C_A925:
    CLC                         ; A925
B01C_A926:
    LDA B01C_AD27,X             ; A926
    TAX                         ; A929
    PLA                         ; A92A
    RTS                         ; A92B
B01C_A92C:
    LDA $070B                   ; A92C
    BEQ B01C_A925               ; A92F
    SEC                         ; A931
    BNE B01C_A926               ; A932
B01C_A934:
    JSR SoundSetNoteLengthA     ; A934
    LDA #$00                    ; A937
    CPX #$02                    ; A939
    BNE B01C_A943               ; A93B
    JSR SoundSilenceTriangle    ; A93D
    JMP B01C_A950               ; A940
B01C_A943:
    LDA #$30                    ; A943
    JSR SoundChannelReg         ; A945
    BCS B01C_A950               ; A948
    STA SQ1_VOL,X               ; A94A
    JSR SoundDelay              ; A94D
B01C_A950:
    LDX $0758                   ; A950
    LDA $0713,X                 ; A953
    ORA #$40                    ; A956
    STA $0713,X                 ; A958
    JMP SoundSaveStreamPos      ; A95B
B01C_A95E:
    STA $070D,X                 ; A95E
    INY                         ; A961
    LDA ($F0),Y                 ; A962
    CPX #$02                    ; A964
    BEQ B01C_A9BD               ; A966
    AND #$F0                    ; A968
    STA $0767,X                 ; A96A
    LDA ($F0),Y                 ; A96D
    AND #$0F                    ; A96F
    STA $0761,X                 ; A971
    INY                         ; A974
    LDA ($F0),Y                 ; A975
    AND #$40                    ; A977
    BNE B01C_A980               ; A979
    LDA ($F0),Y                 ; A97B
    JMP B01C_A98C               ; A97D
B01C_A980:
    LDA $0772,X                 ; A980
    ORA #$80                    ; A983
    STA $0772,X                 ; A985
    LDA ($F0),Y                 ; A988
    AND #$BF                    ; A98A
B01C_A98C:
    STA $0797,X                 ; A98C
    BPL B01C_A995               ; A98F
    LDA #$00                    ; A991
    BEQ B01C_A998               ; A993
B01C_A995:
    LDA $0761,X                 ; A995
B01C_A998:
    STA $076D,X                 ; A998
    INY                         ; A99B
    LDA ($F0),Y                 ; A99C
    AND #$0F                    ; A99E
    STA $07A3,X                 ; A9A0
    LDA ($F0),Y                 ; A9A3
    LSR A                       ; A9A5
    LSR A                       ; A9A6
    LSR A                       ; A9A7
    LSR A                       ; A9A8
    STA $07A5,X                 ; A9A9
    LDA $07A5,X                 ; A9AC
    BNE B01C_A9B6               ; A9AF
    LDA #$01                    ; A9B1
    STA $07A5,X                 ; A9B3
B01C_A9B6:
    STA $07A7,X                 ; A9B6
    INY                         ; A9B9
    JMP SoundStreamCommand      ; A9BA
B01C_A9BD:
    STA $0763                   ; A9BD
    INY                         ; A9C0
    JMP SoundStreamCommand      ; A9C1
B01C_A9C4:
    STA $F2                     ; A9C4
    LDA $0772,X                 ; A9C6
    AND #$7F                    ; A9C9
    STA $0772,X                 ; A9CB
    LDA $F2                     ; A9CE
    CMP #$06                    ; A9D0
    BCS B01C_A9DB               ; A9D2
    STA $078B,X                 ; A9D4
    INY                         ; A9D7
    JMP SoundStreamCommand      ; A9D8
B01C_A9DB:
    AND #$0F                    ; A9DB
    SEC                         ; A9DD
    SBC #$06                    ; A9DE
    ASL A                       ; A9E0
    TAX                         ; A9E1
    LDA B01C_A9F3,X             ; A9E2
    STA $F2                     ; A9E5
    INX                         ; A9E7
    LDA B01C_A9F3,X             ; A9E8
    STA $F3                     ; A9EB
    LDX $0758                   ; A9ED
    JMP ($00F2)                 ; A9F0
B01C_A9F3:
    .addr B01C_AA07             ; A9F3
    .addr B01C_AA1E             ; A9F5
    .addr B01C_AA30             ; A9F7
    .addr B01C_AA34             ; A9F9
    .addr B01C_AA66             ; A9FB
    .addr B01C_AA79             ; A9FD
    .byte $C9,$AA,$F9,$AA,$06,$AB,$F9,$AA
B01C_AA07:
    .byte $C8,$B1,$F0,$9D,$0D,$07,$BD,$72,$07,$10,$08,$BD,$0D,$07,$29,$0F
    .byte $9D,$0D,$07,$C8,$4C,$AC,$A4
B01C_AA1E:
    .byte $C8,$B1,$F0,$9D,$97,$07,$BD,$72,$07,$29,$7F,$9D,$72,$07,$C8,$4C
    .byte $AC,$A4
B01C_AA30:
    .byte $C8,$4C,$9C,$A9
B01C_AA34:
    INY                         ; AA34
    LDA ($F0),Y                 ; AA35
    BEQ B01C_AA4E               ; AA37
    AND #$0F                    ; AA39
    BEQ B01C_AA5E               ; AA3B
    LDA ($F0),Y                 ; AA3D
    STA $07B9,X                 ; AA3F
    LDA $0772,X                 ; AA42
    ORA #$20                    ; AA45
    STA $0772,X                 ; AA47
B01C_AA4A:
    INY                         ; AA4A
    JMP SoundStreamCommand      ; AA4B
B01C_AA4E:
    LDA $0772,X                 ; AA4E
    AND #$DF                    ; AA51
    STA $0772,X                 ; AA53
    LDA #$00                    ; AA56
    STA $07B9,X                 ; AA58
    JMP B01C_AA4A               ; AA5B
B01C_AA5E:
    LDA ($F0),Y                 ; AA5E
    STA $0767,X                 ; AA60
    JMP B01C_AA4A               ; AA63
B01C_AA66:
    INY                         ; AA66
    LDA ($F0),Y                 ; AA67
    BMI B01C_AA73               ; AA69
    ASL A                       ; AA6B
B01C_AA6C:
    STA $078E,X                 ; AA6C
    INY                         ; AA6F
    JMP SoundStreamCommand      ; AA70
B01C_AA73:
    ASL A                       ; AA73
    ORA #$80                    ; AA74
    JMP B01C_AA6C               ; AA76
B01C_AA79:
    .byte $C8,$B1,$F0,$F0,$3F,$38,$E9,$50,$9D,$B1,$07,$BD,$72,$07,$09,$10
    .byte $9D,$72,$07,$C8,$B1,$F0,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$F2,$C6,$F2,$F0,$0D,$BD,$0D,$07,$18,$7D,$0D,$07,$C6,$F2,$D0
    .byte $F9,$F0,$03,$BD,$0D,$07,$9D,$AB,$07,$B1,$F0,$29,$0F,$9D,$AF,$07
    .byte $C8,$4C,$AC,$A4,$BD,$72,$07,$29,$EF,$9D,$72,$07,$C8,$4C,$AC,$A4
    .byte $C8,$BD,$72,$07,$10,$08,$B1,$F0,$29,$0F,$F0,$1D,$D0,$04,$B1,$F0
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$BB,$07
    .byte $A9,$00,$9D,$BD,$07,$C8,$4C,$AC,$A4,$A9,$80,$9D,$BB,$07,$D0,$F5
    .byte $C8,$B1,$F0,$9D,$86,$07,$BD,$13,$07,$C8,$4C,$AC,$A4,$C8,$B1,$F0
    .byte $8D,$6A,$07,$A9,$00,$8D,$70,$07,$C8,$4C,$AC,$A4
B01C_AB15:
    LDA $0731,X                 ; AB15
    STA $0725,X                 ; AB18
    LDA $0737,X                 ; AB1B
    STA $072B,X                 ; AB1E
    JMP B01C_AB57               ; AB21
B01C_AB24:
    INY                         ; AB24
    LDA ($F0),Y                 ; AB25
    CMP #$FF                    ; AB27
    BNE B01C_AB4D               ; AB29
    INY                         ; AB2B
    LDA ($F0),Y                 ; AB2C
    STA $0725,X                 ; AB2E
    STA $F2                     ; AB31
    INY                         ; AB33
    LDA ($F0),Y                 ; AB34
    STA $072B,X                 ; AB36
    STA $F1                     ; AB39
    LDA $F2                     ; AB3B
    STA $F0                     ; AB3D
    LDY #$00                    ; AB3F
B01C_AB41:
    LDA $0713,X                 ; AB41
    LSR A                       ; AB44
    BCS B01C_AB4A               ; AB45
    JMP SoundStreamCommand      ; AB47
B01C_AB4A:
    JMP SoundReadStreamAlt      ; AB4A
B01C_AB4D:
    INC $0719,X                 ; AB4D
    CMP $0719,X                 ; AB50
    BEQ B01C_AB65               ; AB53
    BCS B01C_AB15               ; AB55
B01C_AB57:
    LDY #$00                    ; AB57
    LDA $0725,X                 ; AB59
    STA $F0                     ; AB5C
    LDA $072B,X                 ; AB5E
    STA $F1                     ; AB61
    BNE B01C_AB41               ; AB63
B01C_AB65:
    LDA #$00                    ; AB65
    STA $0719,X                 ; AB67
    LDA $0713,X                 ; AB6A
    AND #$F7                    ; AB6D
    STA $0713,X                 ; AB6F
    INY                         ; AB72
    TYA                         ; AB73
    CLC                         ; AB74
    ADC $F0                     ; AB75
    STA $F0                     ; AB77
    LDA #$00                    ; AB79
    TAY                         ; AB7B
    ADC $F1                     ; AB7C
    STA $F1                     ; AB7E
    LDA $0713,X                 ; AB80
    LSR A                       ; AB83
    BCS B01C_AB89               ; AB84
    JMP SoundStreamCommand      ; AB86
B01C_AB89:
    LDA $0713,X                 ; AB89
    AND #$FB                    ; AB8C
    STA $0713,X                 ; AB8E
    JMP SoundReadStreamAlt      ; AB91
RunFlowCommand:
; flow command (JMP target): low nibble $B set loop point, $C clear call flag, $D call/return, $E repeat or jump, $F end (EndChannelSound)
    CMP #$0E                    ; AB94
    BEQ B01C_AB24               ; AB96
    BCC B01C_AB9D               ; AB98
    JMP EndChannelSound         ; AB9A
B01C_AB9D:
    CMP #$0D                    ; AB9D
    BEQ B01C_ABDA               ; AB9F
    CMP #$0C                    ; ABA1
    BEQ B01C_ABCE               ; ABA3
    CMP #$0B                    ; ABA5
    BEQ B01C_ABB4               ; ABA7
    LDA ($F0),Y                 ; ABA9
    AND #$0F                    ; ABAB
    STA $076D,X                 ; ABAD
    INY                         ; ABB0
    JMP SoundStreamCommand      ; ABB1
B01C_ABB4:
    INY                         ; ABB4
    TYA                         ; ABB5
    CLC                         ; ABB6
    ADC $F0                     ; ABB7
    STA $0731,X                 ; ABB9
    LDA #$00                    ; ABBC
    ADC $F1                     ; ABBE
    STA $0737,X                 ; ABC0
    LDA $0713,X                 ; ABC3
    ORA #$08                    ; ABC6
    STA $0713,X                 ; ABC8
    JMP SoundReadStream         ; ABCB
B01C_ABCE:
    INY                         ; ABCE
    LDA $0713,X                 ; ABCF
    AND #$DF                    ; ABD2
    STA $0713,X                 ; ABD4
    JMP SoundReadStream         ; ABD7
B01C_ABDA:
    LDA $0713,X                 ; ABDA
    AND #$20                    ; ABDD
    BEQ B01C_ABE4               ; ABDF
    JMP B01C_AC02               ; ABE1
B01C_ABE4:
    JSR SoundJumpStream         ; ABE4
    INY                         ; ABE7
    TYA                         ; ABE8
    CLC                         ; ABE9
    ADC $F0                     ; ABEA
    STA $0749,X                 ; ABEC
    LDA #$00                    ; ABEF
    TAY                         ; ABF1
    ADC $F1                     ; ABF2
    STA $074F,X                 ; ABF4
    LDA $0713,X                 ; ABF7
    ORA #$20                    ; ABFA
    STA $0713,X                 ; ABFC
    JMP B01C_AB57               ; ABFF
B01C_AC02:
    LDA $0749,X                 ; AC02
    STA $F0                     ; AC05
    LDA $074F,X                 ; AC07
    STA $F1                     ; AC0A
    LDA $0713,X                 ; AC0C
    AND #$DF                    ; AC0F
    STA $0713,X                 ; AC11
    LDY #$00                    ; AC14
    JMP SoundReadStream         ; AC16
EndChannelSound:
; clears the channel sound number and jumps through the per-channel stop table (JMP target of RunFlowCommand)
    LDA $0707,X                 ; AC19
    STA $F4                     ; AC1C
    LDA #$00                    ; AC1E
    STA $0707,X                 ; AC20
    TXA                         ; AC23
    ASL A                       ; AC24
    TAX                         ; AC25
    LDA B01C_AD35,X             ; AC26
    STA $F2                     ; AC29
    INX                         ; AC2B
    LDA B01C_AD35,X             ; AC2C
    STA $F3                     ; AC2F
    LDX $0758                   ; AC31
    JMP ($00F2)                 ; AC34
B01C_AC37:
    LDA #$30                    ; AC37
    JSR SoundChannelReg         ; AC39
    BCS B01C_AC44               ; AC3C
    STA SQ1_VOL,X               ; AC3E
    JSR SoundDelay              ; AC41
B01C_AC44:
    LDX $0758                   ; AC44
    RTS                         ; AC47
SoundSilenceTriangle:
; $4015 = $0B, triangle linear counter 0, $4015 = $0F
    LDA #$0B                    ; AC48
    STA SND_CHN                 ; AC4A
    LDA #$00                    ; AC4D
    STA TRI_LINEAR              ; AC4F
    LDA #$0F                    ; AC52
    STA SND_CHN                 ; AC54
    RTS                         ; AC57
B01C_AC58:
    LDX $075D                   ; AC58
    LDA #$30                    ; AC5B
    STA SQ1_VOL,X               ; AC5D
    JSR SoundDelay              ; AC60
    LDA #$7F                    ; AC63
    STA SQ1_SWEEP,X             ; AC65
    JSR SoundDelay              ; AC68
    LDA $0717                   ; AC6B
    AND #$F9                    ; AC6E
    STA $0717                   ; AC70
    STX $078A                   ; AC73
    LDA $0707,X                 ; AC76
    BEQ B01C_AC81               ; AC79
    LDY $075D                   ; AC7B
    JSR SoundRestartSquare      ; AC7E
B01C_AC81:
    LDX $0758                   ; AC81
    RTS                         ; AC84
B01C_AC85:
    .byte $A9,$30,$8D,$0C,$40,$20,$AB,$AC,$60
SoundSaveStreamPos:
; channel stream pointer $0725/$072B = ($F0) + Y + 1
    INY                         ; AC8E
    TYA                         ; AC8F
    CLC                         ; AC90
    ADC $F0                     ; AC91
    STA $0725,X                 ; AC93
    LDA #$00                    ; AC96
    ADC $F1                     ; AC98
    STA $072B,X                 ; AC9A
    RTS                         ; AC9D
SoundJumpStream:
; channel stream pointer $0725/$072B = word at ($F0)+Y+1
    INY                         ; AC9E
    LDA ($F0),Y                 ; AC9F
    STA $0725,X                 ; ACA1
    INY                         ; ACA4
    LDA ($F0),Y                 ; ACA5
    STA $072B,X                 ; ACA7
    RTS                         ; ACAA
SoundDelay:
; ten NOPs and RTS: a pause between APU register writes
    NOP                         ; ACAB
    NOP                         ; ACAC
    NOP                         ; ACAD
    NOP                         ; ACAE
    NOP                         ; ACAF
    NOP                         ; ACB0
    NOP                         ; ACB1
    NOP                         ; ACB2
    NOP                         ; ACB3
    NOP                         ; ACB4
    RTS                         ; ACB5
UpdateSound:
; sound driver entry, called by every NMI: CheckPowerOff; request $07CD: $FF none, $FE stop all, else SoundStartRequest; then SoundUpdateChannels
    JSR CheckPowerOff           ; ACB6
    LDA $07CD                   ; ACB9
    CMP #$FF                    ; ACBC
    BEQ B01C_ACCC               ; ACBE
    CMP #$FE                    ; ACC0
    BEQ B01C_ACD0               ; ACC2
    JSR SoundStartRequest       ; ACC4
    LDA #$FF                    ; ACC7
    STA $07CD                   ; ACC9
B01C_ACCC:
    JSR SoundUpdateChannels     ; ACCC
    RTS                         ; ACCF
B01C_ACD0:
    LDA #$00                    ; ACD0
    STA $0707                   ; ACD2
    STA $0708                   ; ACD5
    STA $0709                   ; ACD8
    STA $070A                   ; ACDB
    STA $070B                   ; ACDE
    STA $070C                   ; ACE1
    JSR SoundSilenceApu         ; ACE4
    JSR SoundUpdateChannels     ; ACE7
    LDA #$FF                    ; ACEA
    STA $07CD                   ; ACEC
    RTS                         ; ACEF
SoundStartRequest:
; SoundPlay with the sound number from the table at $AFFC indexed by the request $07CD
    LDY $07CD                   ; ACF0
    LDA B01C_AFFC,Y             ; ACF3
    JSR SoundPlay               ; ACF6
    RTS                         ; ACF9
    .byte $8D,$CB,$07,$A9,$3D,$20,$0C,$AD,$AD,$CB,$07,$20,$45,$A0,$A8,$A9
    .byte $07,$60
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; SoundUpdateChannel reloads A right after the call
    LDY #$31                    ; AD0C
    CMP #$32                    ; AD0E
    BEQ B01C_AD18               ; AD10
    CMP #$36                    ; AD12
    BEQ B01C_AD18               ; AD14
    LDY #$3D                    ; AD16
B01C_AD18:
    LDA #$07                    ; AD18
    RTS                         ; AD1A
B01C_AD1B:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B01C_AD27:
    .byte $00,$04,$08,$0C,$00,$0C
B01C_AD2D:
    .addr SoundStepEnvelope     ; AD2D
    .addr B01C_A2F5             ; AD2F
    .addr B01C_A309             ; AD31
    .addr B01C_A35A             ; AD33
B01C_AD35:
    .addr B01C_AC37             ; AD35
    .addr B01C_AC37             ; AD37
    .addr SoundSilenceTriangle  ; AD39
    .addr B01C_AC85             ; AD3B
    .addr B01C_AC58             ; AD3D
    .addr B01C_AC37             ; AD3F
B01C_AD41:
    .addr B01C_A934             ; AD41
    .addr B01C_A95E             ; AD43
    .addr B01C_A9C4             ; AD45
    .addr RunFlowCommand        ; AD47
B01C_AD49:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B01C_AD61:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B01C_AD91:
    .byte $00,$05
    .addr B01C_AFDF             ; AD93
B01C_AD95:
    .byte $00,$05
    .addr B01C_AFDF             ; AD97
B01C_AD99:
    .byte $00,$05
    .addr B01C_AFE5             ; AD9B
B01C_AD9D:
    .byte $00,$05
    .addr B01C_AFF2             ; AD9F
B01C_ADA1:
    .byte $00,$05
    .addr B01C_AFF2             ; ADA3
B01C_ADA5:
    .addr B01C_AE07             ; ADA5
    .addr B01C_AE0D             ; ADA7
    .addr B01C_AE13             ; ADA9
    .addr B01C_AE19             ; ADAB
    .addr B01C_AE1F             ; ADAD
    .addr B01C_AE26             ; ADAF
    .addr B01C_AE2C             ; ADB1
    .addr B01C_AE32             ; ADB3
    .addr B01C_AE38             ; ADB5
    .addr B01C_AE3F             ; ADB7
    .addr B01C_AE43             ; ADB9
    .addr B01C_AE49             ; ADBB
    .addr B01C_AE4F             ; ADBD
    .addr B01C_AE59             ; ADBF
    .addr B01C_AE5F             ; ADC1
    .addr B01C_AE65             ; ADC3
    .addr B01C_AE6A             ; ADC5
    .addr B01C_AE71             ; ADC7
    .addr B01C_AE78             ; ADC9
    .addr B01C_AE7E             ; ADCB
    .addr B01C_AE83             ; ADCD
    .addr B01C_AE89             ; ADCF
    .addr B01C_AE90             ; ADD1
    .addr B01C_AE96             ; ADD3
    .addr B01C_AE9D             ; ADD5
    .addr B01C_AEA3             ; ADD7
    .addr B01C_AEAC             ; ADD9
    .addr B01C_AEB1             ; ADDB
    .addr B01C_AEB8             ; ADDD
    .addr B01C_AEBE             ; ADDF
    .addr B01C_AEC5             ; ADE1
    .addr B01C_AECB             ; ADE3
    .addr B01C_AED1             ; ADE5
    .addr B01C_AEDA             ; ADE7
    .addr B01C_AEE2             ; ADE9
    .addr B01C_AEE8             ; ADEB
    .addr B01C_AEED             ; ADED
    .addr B01C_AEF3             ; ADEF
    .addr B01C_AEFA             ; ADF1
    .addr B01C_AF01             ; ADF3
    .addr B01C_AF07             ; ADF5
    .addr B01C_AF0E             ; ADF7
    .addr B01C_AF1D             ; ADF9
    .addr B01C_AF2C             ; ADFB
    .addr B01C_AF3B             ; ADFD
    .addr B01C_AF4A             ; ADFF
    .addr B01C_AF4F             ; AE01
    .addr B01C_AF50             ; AE03
    .addr B01C_AF60             ; AE05
B01C_AE07:
    .byte $14,$25,$34,$30,$11,$FF
B01C_AE0D:
    .byte $16,$25,$34,$30,$11,$FF
B01C_AE13:
    .byte $15,$16,$15,$14,$13,$FF
B01C_AE19:
    .byte $14,$25,$34,$43,$52,$FF
B01C_AE1F:
    .byte $18,$17,$16,$15,$14,$13,$FF
B01C_AE26:
    .byte $14,$25,$36,$35,$34,$FF
B01C_AE2C:
    .byte $17,$28,$37,$30,$12,$FF
B01C_AE32:
    .byte $17,$16,$15,$14,$13,$FF
B01C_AE38:
    .byte $14,$15,$16,$15,$14,$13,$FF
B01C_AE3F:
    .byte $16,$25,$34,$FF
B01C_AE43:
    .byte $16,$15,$34,$43,$52,$FF
B01C_AE49:
    .byte $14,$14,$34,$43,$52,$FF
B01C_AE4F:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B01C_AE59:
    .byte $16,$15,$34,$43,$52,$FF
B01C_AE5F:
    .byte $1A,$24,$23,$12,$11,$FF
B01C_AE65:
    .byte $19,$25,$34,$43,$FF
B01C_AE6A:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B01C_AE71:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B01C_AE78:
    .byte $16,$15,$24,$33,$43,$FF
B01C_AE7E:
    .byte $17,$15,$14,$43,$FF
B01C_AE83:
    .byte $1B,$16,$25,$34,$43,$FF
B01C_AE89:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B01C_AE90:
    .byte $19,$16,$25,$34,$43,$FF
B01C_AE96:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B01C_AE9D:
    .byte $16,$16,$15,$14,$13,$FF
B01C_AEA3:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B01C_AEAC:
    .byte $18,$35,$24,$13,$FF
B01C_AEB1:
    .byte $17,$16,$35,$34,$33,$12,$FF
B01C_AEB8:
    .byte $15,$16,$15,$14,$13,$FF
B01C_AEBE:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B01C_AEC5:
    .byte $1A,$18,$17,$16,$15,$FF
B01C_AECB:
    .byte $18,$16,$25,$34,$43,$FF
B01C_AED1:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B01C_AEDA:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B01C_AEE2:
    .byte $16,$15,$24,$33,$42,$FF
B01C_AEE8:
    .byte $14,$25,$34,$43,$FF
B01C_AEED:
    .byte $15,$27,$16,$15,$14,$FF
B01C_AEF3:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B01C_AEFA:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B01C_AF01:
    .byte $14,$16,$15,$14,$13,$FF
B01C_AF07:
    .byte $14,$14,$35,$44,$53,$42,$FF
B01C_AF0E:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B01C_AF1D:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B01C_AF2C:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B01C_AF3B:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B01C_AF4A:
    .byte $FB,$10,$17,$FE,$FF
B01C_AF4F:
    .byte $FF
B01C_AF50:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B01C_AF60:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B01C_AF6F:
    .byte $0F
B01C_AF70:
    .byte $00
B01C_AF71:
    .byte $05
B01C_AF72:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B01C_AFDF:
    .byte $01,$45,$24,$21,$11,$FF
B01C_AFE5:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B01C_AFF2:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B01C_AFFC:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B01C_B02C:
    .byte $00,$00
    .addr B01C_AD91             ; B02E
    .addr B01C_AD95             ; B030
    .addr B01C_AD99             ; B032
    .addr B01C_AD9D             ; B034
    .addr B01C_ADA1             ; B036
    .addr B01C_B843             ; B038
    .addr B01C_B93A             ; B03A
    .addr B01C_B95F             ; B03C
    .addr B01C_B9D5             ; B03E
    .addr B01C_B824             ; B040
    .addr B01C_B888             ; B042
    .addr B01C_B8A4             ; B044
    .addr B01C_B8C2             ; B046
    .addr B01C_B8DB             ; B048
    .addr B01C_B8F1             ; B04A
    .addr B01C_B8F9             ; B04C
    .addr B01C_B82E             ; B04E
    .addr B01C_B86C             ; B050
    .addr B01C_B862             ; B052
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B01C_B9EA             ; B07C
    .addr B01C_BC94             ; B07E
    .addr B01C_B9EA             ; B080
    .addr B01C_B1ED             ; B082
    .addr B01C_B346             ; B084
    .addr B01C_B524             ; B086
    .addr B01C_B6D8             ; B088
    .addr B01C_B1ED             ; B08A
    .addr B01C_B524             ; B08C
    .addr B01C_B346             ; B08E
    .addr B01C_B092             ; B090
B01C_B092:
    .byte $02,$00
    .addr B01C_B09C             ; B094
    .byte $01
    .addr B01C_B12E             ; B097
    .byte $02
    .addr B01C_B1A3             ; B09A
B01C_B09C:
    .byte $E9,$30,$EA,$03,$D6,$B1,$17,$72,$E4,$90,$B0,$E3,$00,$20,$41,$41
    .byte $E4,$90,$B0,$E3,$00,$20,$43,$40,$E4,$90,$E3,$00,$E4,$90,$B0,$90
    .byte $E3,$00,$E4,$90,$E3,$50,$E4,$90,$E3,$20,$E4,$90,$E3,$00,$E4,$90
    .byte $E3,$20,$E4,$90,$E3,$40,$E2,$40,$40,$20,$E3,$40,$E2,$00,$E3,$40
    .byte $B0,$40,$E2,$40,$E3,$40,$E2,$20,$01,$E3,$B1,$9F,$E4,$90,$E3,$90
    .byte $90,$70,$50,$51,$20,$E4,$B0,$E3,$70,$70,$40,$40,$41,$E4,$B0,$E3
    .byte $90,$90,$40,$90,$E2,$00,$E3,$90,$40,$90,$90,$90,$40,$90,$E2,$00
    .byte $E3,$90,$40,$90,$20,$20,$E4,$90,$E3,$20,$50,$20,$E4,$90,$E3,$20
    .byte $40,$40,$E4,$B0,$E3,$40,$E4,$B0,$E3,$40,$70,$B0,$9F,$FE,$FF
    .addr B01C_B09C             ; B12B
    .byte $FD
B01C_B12E:
    .byte $EA,$03,$D6,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$91,$01,$41,$01,$91,$51,$E4,$91,$E3,$51,$E4,$41,$41,$B1
    .byte $B1,$41,$41,$E3,$41,$41,$E4,$40,$E3,$40,$40,$20,$E4,$40,$E3,$00
    .byte $E4,$40,$B0,$40,$E3,$40,$E4,$40,$E3,$20,$01,$E4,$B1,$91,$E3,$41
    .byte $21,$51,$41,$71,$E4,$B1,$E3,$71,$E4,$41,$91,$E3,$01,$41,$91,$41
    .byte $01,$E4,$91,$21,$91,$51,$91,$41,$B1,$71,$B1,$90,$E3,$00,$40,$90
    .byte $00,$40,$90,$E2,$00,$E4,$90,$E3,$00,$40,$90,$00,$40,$90,$E2,$00
    .byte $FE,$FF
    .addr B01C_B12E             ; B1A0
    .byte $FD
B01C_B1A3:
    .byte $EA,$03,$D6,$02,$E4,$91,$C1,$41,$C1,$41,$C1,$41,$41,$01,$C1,$41
    .byte $C1,$21,$C1,$51,$51,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$71,$41,$C1,$21,$C1,$41,$C1,$71,$71,$41,$C1,$91
    .byte $C1,$41,$C1,$91,$C1,$21,$C1,$C1,$21,$41,$C1,$C1,$41,$01,$C1,$41
    .byte $C1,$91,$C1,$41,$C1,$FE,$FF
    .addr B01C_B1A3             ; B1EA
    .byte $FD
B01C_B1ED:
    .byte $02,$00
    .addr B01C_B1F7             ; B1EF
    .byte $01
    .addr B01C_B29B             ; B1F2
    .byte $02
    .addr B01C_B2F4             ; B1F5
B01C_B1F7:
    .byte $E9,$30,$EA,$04,$D6,$B1,$17,$72,$E3,$00,$01,$70,$C0,$50,$C0,$40
    .byte $C0,$20,$C0,$00,$C0,$E4,$B0,$C0,$A0,$E3,$20,$21,$B0,$C0,$E2,$00
    .byte $C0,$E3,$B0,$C0,$90,$C0,$80,$C0,$70,$C0,$50,$00,$40,$70,$E4,$B0
    .byte $90,$E3,$00,$50,$E4,$90,$70,$E3,$00,$40,$E4,$50,$70,$90,$B0,$B0
    .byte $E3,$00,$00,$00,$00,$40,$40,$40,$40,$70,$70,$70,$70,$E2,$00,$00
    .byte $00,$00,$20,$20,$E3,$90,$90,$50,$20,$E2,$20,$00,$E3,$B0,$B0,$70
    .byte $70,$50,$20,$B0,$90,$40,$51,$40,$40,$51,$40,$20,$41,$20,$20,$41
    .byte $20,$00,$E4,$70,$40,$70,$E2,$00,$E3,$70,$40,$70,$00,$E4,$90,$50
    .byte $90,$E2,$00,$E3,$90,$50,$90,$E4,$70,$B0,$E3,$20,$50,$E4,$B0,$E3
    .byte $20,$50,$70,$20,$50,$70,$B0,$70,$B0,$E2,$20,$50,$41,$21,$0B,$FE
    .byte $FF
    .addr B01C_B1F7             ; B298
    .byte $FD
B01C_B29B:
    .byte $EA,$04,$D6,$B1,$17,$72,$E3,$01,$41,$E4,$21,$01,$21,$41,$71,$41
    .byte $71,$71,$41,$51,$71,$91,$B1,$91,$01,$41,$21,$51,$41,$71,$41,$B1
    .byte $41,$71,$71,$E3,$01,$01,$E4,$41,$41,$71,$E3,$21,$91,$51,$91,$41
    .byte $71,$51,$41,$41,$21,$41,$51,$21,$01,$21,$41,$01,$71,$41,$71,$01
    .byte $91,$51,$91,$21,$71,$51,$71,$21,$71,$51,$71,$01,$41,$71,$E2,$01
    .byte $E3,$71,$41,$03,$FE,$FF
    .addr B01C_B29B             ; B2F1
    .byte $FD
B01C_B2F4:
    .byte $EA,$04,$D6,$02,$E4,$01,$C1,$C1,$21,$C1,$21,$C1,$21,$41,$C1,$C1
    .byte $41,$C1,$41,$C1,$41,$01,$C1,$21,$21,$41,$C1,$41,$41,$41,$C1,$01
    .byte $01,$01,$C1,$C1,$41,$21,$C1,$51,$C1,$41,$C1,$21,$C1,$01,$C1,$41
    .byte $C1,$21,$C1,$21,$C1,$01,$01,$C1,$41,$01,$01,$C1,$51,$21,$21,$21
    .byte $C1,$21,$21,$21,$C1,$01,$C1,$01,$01,$01,$C1,$01,$01,$FE,$FF
    .addr B01C_B2F4             ; B343
    .byte $FD
B01C_B346:
    .byte $02,$00
    .addr B01C_B350             ; B348
    .byte $01
    .addr B01C_B3DF             ; B34B
    .byte $02
    .addr B01C_B4AA             ; B34E
B01C_B350:
    .byte $E9,$30,$EA,$03,$D6,$B1,$17,$72,$E2,$40,$20,$00,$E3,$B0,$91,$C1
    .byte $40,$20,$00,$E4,$B0,$91,$C1,$E2,$90,$70,$50,$40,$23,$E3,$90,$70
    .byte $50,$40,$23,$E4,$40,$B0,$E3,$40,$E2,$40,$E4,$40,$90,$E3,$40,$E2
    .byte $40,$E4,$40,$B0,$E3,$40,$E2,$40,$E4,$40,$90,$E3,$40,$E2,$40,$20
    .byte $E3,$90,$50,$20,$E2,$20,$E3,$20,$E4,$90,$50,$E2,$20,$E3,$90,$50
    .byte $20,$E2,$20,$E3,$20,$E4,$90,$50,$D6,$71,$02,$12,$43,$B3,$E3,$43
    .byte $B3,$E4,$43,$93,$E3,$43,$93,$E4,$23,$93,$E3,$23,$93,$B3,$83,$43
    .byte $23,$E4,$9F,$43,$B3,$E3,$43,$B3,$E4,$43,$93,$E3,$43,$93,$E4,$23
    .byte $93,$E3,$23,$93,$B3,$83,$43,$23,$E4,$9F,$FE,$FF
    .addr B01C_B350             ; B3DC
    .byte $FD
B01C_B3DF:
    .byte $EA,$03,$D6,$B1,$17,$72,$E4,$90,$B0,$E3,$00,$20,$41,$41,$01,$41
    .byte $E4,$90,$B0,$E3,$00,$40,$20,$40,$50,$70,$91,$91,$41,$21,$E4,$90
    .byte $70,$50,$40,$41,$71,$41,$91,$41,$71,$41,$91,$20,$21,$20,$50,$51
    .byte $50,$90,$91,$90,$E3,$20,$21,$20,$E4,$40,$70,$B0,$E3,$40,$70,$40
    .byte $E4,$B0,$70,$40,$70,$B0,$E3,$40,$70,$40,$E4,$B0,$70,$90,$E3,$00
    .byte $40,$90,$E2,$00,$E3,$90,$40,$00,$E4,$90,$E3,$00,$40,$90,$E2,$00
    .byte $E3,$90,$40,$00,$E4,$20,$50,$90,$E3,$20,$50,$20,$E4,$90,$50,$20
    .byte $50,$90,$E3,$20,$50,$20,$E4,$90,$50,$41,$81,$81,$41,$41,$81,$B1
    .byte $E3,$21,$E4,$90,$91,$E3,$00,$40,$41,$90,$90,$91,$E2,$00,$40,$41
    .byte $90,$41,$41,$E3,$B1,$B1,$81,$81,$41,$41,$91,$91,$41,$41,$01,$01
    .byte $41,$41,$21,$21,$E2,$21,$21,$51,$51,$21,$21,$41,$41,$E3,$B1,$81
    .byte $41,$41,$E4,$B1,$71,$90,$E3,$00,$40,$90,$00,$40,$90,$E2,$00,$E3
    .byte $40,$90,$E2,$00,$40,$93,$FE,$FF
    .addr B01C_B3DF             ; B4A7
    .byte $FD
B01C_B4AA:
    .byte $EA,$03,$D6,$02,$E4,$41,$C1,$91,$C1,$41,$C1,$41,$C1,$21,$C1,$41
    .byte $C1,$41,$C1,$41,$41,$41,$C1,$C1,$41,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $21,$21,$C1,$21,$21,$41,$C1,$41,$C1,$41,$41,$C1,$41,$41,$C1,$91
    .byte $C1,$41,$C1,$91,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$21,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$41,$C1,$91,$C1,$41,$41,$91,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21,$C1,$21
    .byte $C1,$21,$21,$C1,$21,$41,$C1,$41,$C1,$41,$41,$C1,$41,$41,$C1,$91
    .byte $41,$41,$C1,$91,$41,$FE,$FF
    .addr B01C_B4AA             ; B521
    .byte $FD
B01C_B524:
    .byte $02,$00
    .addr B01C_B52E             ; B526
    .byte $01
    .addr B01C_B5D9             ; B529
    .byte $02
    .addr B01C_B66E             ; B52C
B01C_B52E:
    .byte $E9,$30,$EA,$03,$D6,$B1,$17,$72,$E4,$90,$B0,$E3,$00,$E4,$B0,$90
    .byte $B0,$E3,$00,$E4,$B0,$90,$C0,$90,$C0,$E3,$43,$E4,$90,$B0,$E3,$00
    .byte $E4,$B0,$90,$B0,$E3,$00,$E4,$B0,$90,$C0,$90,$C0,$43,$E3,$20,$40
    .byte $50,$40,$20,$40,$50,$40,$41,$B1,$91,$81,$90,$40,$50,$20,$40,$00
    .byte $20,$E4,$B0,$91,$91,$91,$91,$E3,$50,$40,$20,$00,$40,$20,$00,$E4
    .byte $B0,$E3,$50,$40,$20,$00,$40,$20,$00,$E4,$B0,$41,$41,$91,$E3,$01
    .byte $E4,$41,$41,$B1,$41,$90,$E3,$00,$41,$E4,$90,$E3,$00,$91,$40,$40
    .byte $B0,$B0,$B0,$B0,$80,$40,$9F,$50,$40,$20,$00,$40,$20,$00,$E4,$B0
    .byte $E3,$50,$40,$20,$00,$40,$20,$00,$E4,$B0,$41,$41,$91,$E3,$01,$E4
    .byte $41,$41,$B1,$41,$90,$E3,$00,$41,$E4,$90,$E3,$00,$91,$40,$40,$B0
    .byte $B0,$B0,$B0,$80,$40,$9F,$FE,$FF
    .addr B01C_B52E             ; B5D6
    .byte $FD
B01C_B5D9:
    .byte $EA,$03,$D6,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41,$01,$41,$21,$91
    .byte $51,$91,$E4,$41,$41,$E3,$41,$41,$21,$51,$01,$21,$E4,$41,$91,$E3
    .byte $01,$41,$51,$51,$41,$41,$21,$21,$01,$01,$E4,$40,$90,$E3,$01,$E4
    .byte $90,$E3,$00,$41,$E4,$40,$40,$81,$40,$40,$B1,$91,$E3,$01,$41,$91
    .byte $E4,$41,$71,$B1,$E3,$41,$E4,$91,$91,$41,$41,$91,$91,$E3,$01,$01
    .byte $E2,$51,$51,$41,$41,$21,$21,$01,$01,$E4,$40,$90,$E3,$01,$E4,$90
    .byte $E3,$00,$41,$E4,$40,$40,$81,$40,$40,$B1,$91,$E3,$01,$41,$91,$41
    .byte $71,$B1,$E2,$41,$E4,$91,$E3,$01,$41,$91,$E2,$01,$41,$91,$E1,$01
    .byte $FE,$FF
    .addr B01C_B5D9             ; B66B
    .byte $FD
B01C_B66E:
    .byte $EA,$03,$D6,$02,$E4,$41,$C1,$41,$41,$41,$C1,$41,$41,$41,$C1,$41
    .byte $41,$41,$C1,$41,$41,$21,$C1,$21,$C1,$41,$C1,$C1,$41,$21,$C1,$01
    .byte $C1,$41,$C1,$41,$41,$21,$21,$41,$C1,$21,$C1,$01,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$91,$C1,$41,$C1,$41,$41,$91,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$21,$C1,$01,$C1,$21,$C1,$41,$C1,$41,$C1,$41
    .byte $C1,$91,$C1,$41,$C1,$41,$41,$C1,$41,$41,$41,$C1,$41,$91,$91,$C1
    .byte $41,$91,$91,$C1,$41,$FE,$FF
    .addr B01C_B66E             ; B6D5
    .byte $FD
B01C_B6D8:
    .byte $02,$00
    .addr B01C_B6E2             ; B6DA
    .byte $01
    .addr B01C_B744             ; B6DD
    .byte $02
    .addr B01C_B7BA             ; B6E0
B01C_B6E2:
    .byte $E9,$30,$EA,$03,$D5,$B1,$17,$72,$E3,$02,$70,$71,$51,$41,$55,$02
    .byte $90,$91,$71,$51,$75,$E2,$02,$00,$01,$E3,$B1,$95,$71,$42,$50,$41
    .byte $51,$77,$41,$01,$41,$01,$E4,$71,$E3,$03,$E4,$B1,$E3,$51,$41,$51
    .byte $41,$51,$25,$E4,$71,$91,$B1,$E3,$01,$21,$41,$51,$71,$E4,$71,$91
    .byte $B3,$E3,$07,$41,$01,$41,$01,$51,$23,$E4,$B1,$E3,$51,$21,$51,$21
    .byte $91,$73,$51,$E4,$72,$70,$B2,$B0,$E3,$21,$23,$21,$0F,$FE,$FF
    .addr B01C_B6E2             ; B741
    .byte $FD
B01C_B744:
    .byte $EA,$03,$D5,$B1,$17,$72,$E3,$01,$41,$71,$01,$01,$21,$41,$51,$01
    .byte $51,$91,$01,$21,$41,$51,$71,$41,$71,$41,$71,$51,$41,$21,$01,$E4
    .byte $71,$71,$E3,$01,$21,$E4,$71,$B1,$E3,$21,$71,$01,$71,$41,$71,$01
    .byte $71,$41,$71,$21,$91,$51,$91,$21,$91,$51,$91,$21,$C1,$C1,$41,$21
    .byte $C1,$C1,$41,$21,$21,$41,$41,$01,$41,$71,$E2,$01,$01,$71,$41,$71
    .byte $E3,$21,$51,$51,$21,$21,$91,$51,$91,$91,$71,$51,$21,$E4,$21,$71
    .byte $B1,$E3,$21,$E4,$71,$B1,$E3,$21,$71,$01,$71,$41,$71,$01,$71,$41
    .byte $71,$FE,$FF
    .addr B01C_B744             ; B7B7
    .byte $FD
B01C_B7BA:
    .byte $EA,$03,$D5,$02,$E4,$01,$C1,$C1,$01,$01,$C1,$41,$C1,$01,$C1,$51
    .byte $C1,$21,$C1,$21,$41,$41,$C1,$41,$C1,$21,$C1,$21,$41,$21,$C1,$01
    .byte $C1,$21,$C1,$21,$C1,$01,$C1,$71,$C1,$41,$C1,$41,$C1,$21,$C1,$C1
    .byte $21,$21,$C1,$21,$21,$21,$C1,$C1,$41,$21,$C1,$C1,$41,$21,$C1,$01
    .byte $C1,$01,$C1,$41,$C1,$01,$C1,$41,$41,$21,$C1,$21,$21,$21,$C1,$51
    .byte $C1,$21,$C1,$51,$C1,$21,$C1,$71,$C1,$21,$C1,$21,$21,$01,$C1,$C1
    .byte $01,$01,$C1,$01,$01,$FE,$FF
    .addr B01C_B7BA             ; B821
    .byte $FD
B01C_B824:
    .byte $00,$04
    .addr B01C_B828             ; B826
B01C_B828:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B01C_B82E:
    .byte $00,$04
    .addr B01C_B832             ; B830
B01C_B832:
    .byte $02,$30,$02,$F3,$BA,$83,$97,$53,$37,$23,$17,$00,$33,$03,$32,$00
    .byte $FF
B01C_B843:
    .byte $00,$04
    .addr B01C_B847             ; B845
B01C_B847:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B01C_B862:
    .byte $00,$04
    .addr B01C_B866             ; B864
B01C_B866:
    .byte $0F,$A0,$C0,$F0,$EF,$FF
B01C_B86C:
    .byte $00,$05
    .addr B01C_B870             ; B86E
B01C_B870:
    .byte $09,$4E,$6E,$9E,$CE,$EE,$EE,$DE,$CE,$BE,$AE,$9E,$8E,$7E,$7E,$6E
    .byte $5E,$4E,$3E,$2E,$2E,$2E,$0E,$FF
B01C_B888:
    .byte $00,$05
    .addr B01C_B88C             ; B88A
B01C_B88C:
    .byte $08,$43,$63,$93,$C3,$E3,$E3,$D3,$C3,$B3,$A3,$93,$83,$73,$73,$63
    .byte $53,$43,$33,$23,$23,$23,$03,$FF
B01C_B8A4:
    .byte $01,$04
    .addr B01C_B8AB             ; B8A6
    .byte $05
    .addr B01C_B8BC             ; B8A9
B01C_B8AB:
    .byte $01,$30,$88,$40,$F0,$00,$00,$00,$00,$01,$F0,$88,$20,$0A,$10,$0B
    .byte $FF
B01C_B8BC:
    .byte $01,$AC,$00,$03,$32,$FF
B01C_B8C2:
    .byte $01,$04
    .addr B01C_B8C9             ; B8C4
    .byte $05
    .addr B01C_B8D5             ; B8C7
B01C_B8C9:
    .byte $01,$70,$A2,$F3,$BA,$83,$97,$53,$37,$23,$17,$FF
B01C_B8D5:
    .byte $01,$AC,$00,$03,$32,$FF
B01C_B8DB:
    .byte $00,$05
    .addr B01C_B8DF             ; B8DD
B01C_B8DF:
    .byte $01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD,$BC,$EF,$EF,$EE
    .byte $EF,$FF
B01C_B8F1:
    .byte $00,$05
    .addr B01C_B8F5             ; B8F3
B01C_B8F5:
    .byte $02,$8E,$7E,$FF
B01C_B8F9:
    .byte $00,$04
    .addr B01C_B8FD             ; B8FB
B01C_B8FD:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B01C_B93A:
    .byte $00,$05
    .addr B01C_B93E             ; B93C
B01C_B93E:
    .byte $01,$FB,$EE,$EF,$FE,$02,$01,$EF,$F8,$EF,$EC,$EB,$00,$00,$EB,$EB
    .byte $EB,$02,$DB,$CD,$BC,$AB,$9B,$BB,$7B,$6B,$03,$5B,$4B,$3C,$2C,$1B
    .byte $FF
B01C_B95F:
    .byte $01,$04
    .addr B01C_B966             ; B961
    .byte $05
    .addr B01C_B996             ; B964
B01C_B966:
    .byte $01,$70,$A2,$FB,$F3,$BA,$83,$97,$53,$37,$23,$17,$FE,$18,$FB,$B3
    .byte $8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FB,$73,$8A,$33,$37,$23,$27
    .byte $13,$27,$FE,$03,$FB,$43,$8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FF
B01C_B996:
    .byte $02,$FB,$6E,$5E,$FE,$03,$02,$FB,$EA,$EF,$FE,$02,$0A,$EE,$01,$EF
    .byte $02,$FB,$EA,$EF,$FE,$04,$0A,$ED,$01,$EF,$0A,$ED,$ED,$03,$FB,$E9
    .byte $EF,$FE,$04,$0A,$ED,$01,$EF,$03,$EA,$EF,$0A,$ED,$01,$EF,$07,$EC
    .byte $EB,$DB,$CB,$BB,$AB,$9B,$8B,$7B,$6B,$5C,$4B,$3B,$2C,$1C,$FF
B01C_B9D5:
    .byte $00,$04
    .addr B01C_B9D9             ; B9D7
B01C_B9D9:
    .byte $03,$33,$83,$64,$33,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$00
    .byte $FF
B01C_B9EA:
    .byte $02,$00
    .addr B01C_B9F4             ; B9EC
    .byte $01
    .addr B01C_BAE2             ; B9EF
    .byte $02
    .addr B01C_BBEA             ; B9F2
B01C_B9F4:
    .byte $FF
B01C_B9F5:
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
    .addr B01C_B9F5             ; BADF
    .byte $FD
B01C_BAE2:
    .byte $EA,$03,$D5,$B1,$17,$72,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$E5,$91
    .byte $E4,$91,$91,$C1,$91,$E3,$01,$41,$91,$E4,$91,$E3,$01,$41,$E4,$41
    .byte $E5,$92,$E4,$90,$E3,$01,$E4,$91,$E5,$91,$E4,$91,$E3,$01,$21,$E5
    .byte $92,$E4,$90,$E3,$41,$01,$E4,$91,$E3,$00,$20,$40,$90,$E4,$41,$E5
    .byte $92,$E4,$90,$E3,$01,$E4,$91,$E3,$41,$E2,$01,$E3,$01,$E4,$91,$E5
    .byte $92,$E4,$90,$E3,$01,$41,$E4,$91,$91,$91,$41,$E5,$92,$E4,$90,$E3
    .byte $01,$E4,$91,$E5,$91,$E4,$91,$E3,$41,$91,$E5,$92,$E4,$90,$E3,$01
    .byte $E4,$91,$E3,$41,$01,$21,$E4,$41,$E5,$92,$E4,$90,$E3,$01,$E4,$91
    .byte $E5,$91,$E4,$91,$E3,$01,$C1,$E5,$92,$E4,$90,$E3,$41,$01,$01,$21
    .byte $31,$41,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$E3,$21,$01,$E4,$B1,$91
    .byte $41,$91,$E3,$01,$E4,$91,$B1,$91,$B1,$41,$52,$50,$71,$81,$91,$A1
    .byte $B1,$E3,$01,$E4,$92,$90,$E3,$01,$E4,$91,$91,$41,$51,$41,$52,$50
    .byte $71,$81,$91,$A1,$B1,$E3,$01,$E4,$92,$90,$E3,$01,$E4,$91,$91,$E3
    .byte $01,$E4,$B1,$41,$52,$50,$71,$81,$91,$A1,$B1,$E3,$01,$E4,$92,$90
    .byte $E3,$01,$E4,$91,$91,$90,$B0,$E3,$00,$20,$41,$E4,$52,$50,$71,$81
    .byte $91,$A1,$B1,$E3,$01,$E4,$92,$90,$E3,$01,$E4,$91,$E3,$90,$71,$50
    .byte $70,$51,$40,$FE,$FF
    .addr B01C_BAE2             ; BBE7
    .byte $FD
B01C_BBEA:
    .byte $EA,$03,$D5,$02,$E3,$41,$41,$41,$41,$41,$C1,$01,$C1,$41,$41,$41
    .byte $41,$01,$C1,$41,$C1,$41,$C1,$01,$C1,$41,$C1,$01,$C1,$41,$C1,$01
    .byte $C1,$41,$C1,$C1,$01,$41,$C1,$C1,$41,$41,$41,$C1,$41,$01,$C1,$01
    .byte $C1,$41,$C1,$41,$C1,$01,$C1,$41,$C1,$01,$C1,$41,$41,$01,$C1,$01
    .byte $01,$01,$01,$01,$01,$41,$C1,$41,$C1,$01,$C1,$41,$C1,$41,$C1,$41
    .byte $41,$01,$C1,$41,$41,$01,$C1,$C1,$41,$41,$C1,$C1,$01,$41,$41,$41
    .byte $41,$01,$01,$01,$01,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$91,$C1,$C1
    .byte $41,$41,$C1,$C1,$91,$21,$21,$41,$C1,$51,$C1,$71,$C1,$91,$C1,$C1
    .byte $41,$41,$C1,$41,$C1,$21,$21,$41,$C1,$51,$51,$71,$C1,$91,$C1,$91
    .byte $C1,$41,$C1,$41,$C1,$21,$21,$41,$41,$51,$51,$71,$71,$91,$C1,$91
    .byte $C1,$91,$C1,$C1,$41,$FE,$FF
    .addr B01C_BBEA             ; BC91
    .byte $FD
B01C_BC94:
    .byte $02,$00
    .addr B01C_BC9E             ; BC96
    .byte $01
    .addr B01C_BD90             ; BC99
    .byte $02
    .addr B01C_BE8F             ; BC9C
B01C_BC9E:
    .byte $FF
B01C_BC9F:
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
    .addr B01C_BC9F             ; BD8D
    .byte $FD
B01C_BD90:
    .byte $EA,$03,$D4,$B1,$17,$72,$E4,$41,$91,$41,$91,$41,$C1,$41,$C1,$41
    .byte $81,$41,$81,$80,$B0,$81,$40,$80,$41,$41,$91,$C1,$41,$C1,$91,$C1
    .byte $41,$E3,$81,$41,$C3,$C1,$E4,$91,$C1,$41,$21,$51,$21,$51,$21,$51
    .byte $21,$51,$C1,$41,$C1,$41,$41,$C1,$C1,$41,$21,$51,$91,$51,$21,$51
    .byte $91,$51,$41,$C1,$41,$C1,$21,$C1,$41,$C1,$92,$40,$91,$C1,$C1,$41
    .byte $91,$41,$92,$40,$91,$C1,$C1,$41,$91,$41,$41,$C1,$41,$C1,$C1,$41
    .byte $C1,$41,$21,$C1,$21,$51,$C1,$21,$C1,$51,$21,$C1,$C1,$51,$21,$C1
    .byte $C1,$51,$41,$C1,$41,$71,$41,$C1,$C1,$71,$41,$C1,$41,$C1,$41,$C1
    .byte $C1,$71,$91,$91,$91,$C1,$91,$91,$C1,$91,$91,$C1,$91,$C1,$91,$C1
    .byte $91,$91,$41,$C1,$91,$C1,$41,$C1,$C1,$91,$41,$C1,$41,$C1,$C1,$41
    .byte $C1,$91,$92,$40,$91,$C1,$C1,$41,$91,$41,$92,$40,$91,$C1,$C1,$41
    .byte $91,$41,$41,$C1,$41,$C1,$C1,$41,$C1,$41,$21,$C1,$21,$51,$C1,$21
    .byte $C1,$51,$21,$C1,$C1,$51,$21,$C1,$C1,$51,$41,$C1,$41,$71,$41,$C1
    .byte $C1,$71,$41,$C1,$41,$C1,$41,$C1,$C1,$71,$91,$91,$91,$C1,$91,$91
    .byte $C1,$91,$91,$C1,$91,$C1,$91,$C1,$91,$91,$41,$C1,$91,$C1,$41,$C1
    .byte $C1,$91,$41,$C1,$41,$C1,$C1,$41,$C1,$91,$FE,$FF
    .addr B01C_BD90             ; BE8C
    .byte $FD
B01C_BE8F:
    .byte $EA,$03,$D4,$02,$E3,$41,$C1,$41,$C1,$C1,$41,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$91,$C1,$41,$C1,$91,$C1,$41,$C1,$41
    .byte $C1,$91,$C1,$C1,$41,$21,$C1,$21,$C1,$21,$C1,$C1,$51,$41,$C1,$41
    .byte $41,$41,$C1,$C1,$41,$21,$C1,$21,$21,$21,$C1,$21,$21,$41,$C1,$41
    .byte $C1,$C1,$21,$C1,$41,$41,$C1,$41,$C1,$41,$C1,$91,$C1,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$41,$C1,$41,$41,$41,$C1,$41,$41,$21,$C1,$C1
    .byte $21,$21,$C1,$C1,$21,$21,$C1,$C1,$21,$21,$21,$21,$21,$41,$C1,$41
    .byte $41,$41,$C1,$41,$41,$41,$41,$C1,$41,$41,$41,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $41,$41,$C1,$41,$41,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41,$C1,$C1
    .byte $91,$41,$C1,$C1,$91,$41,$41,$91,$C1,$41,$41,$91,$C1,$41,$41,$91
    .byte $C1,$41,$41,$91,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$C1,$21,$C1,$21
    .byte $C1,$51,$C1,$21,$C1,$41,$C1,$41,$C1,$71,$C1,$41,$C1,$41,$C1,$41
    .byte $C1,$71,$C1,$41,$41,$41,$C1,$41,$C1,$91,$C1,$41,$C1,$41,$C1,$41
    .byte $C1,$91,$C1,$C1,$91,$41,$C1,$41,$C1,$C1,$91,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$41,$41,$41,$FE,$FF
    .addr B01C_BE8F             ; BF86
    .byte $FD,$00,$00,$00,$00,$00,$00,$A0,$00,$D8,$78,$A2,$FF,$9A,$A9,$00
    .byte $8D,$00,$20,$8D,$01,$20,$8D,$05,$20,$8D,$05,$20,$8D,$03,$41,$A9
    .byte $00,$8D,$15,$40,$A9,$C0,$8D,$17,$40,$AD,$02,$20,$30,$FB,$AD,$02
    .byte $20,$10,$FB,$A9,$3F,$8D,$06,$20,$A9,$00,$8D,$06,$20,$A2,$00,$A9
    .byte $0E,$8D,$07,$20,$E8,$D0,$F8,$98,$48,$B9,$89,$BF,$48,$B9,$8A,$BF
    .byte $48,$B9,$8B,$BF,$48,$B9,$8C,$BF,$48,$B9,$8D,$BF,$48,$B9,$8E,$BF
    .byte $48,$A2,$00,$BD,$9E,$E6,$9D,$00,$01,$E8,$8A,$18,$69,$9E,$C9,$CA
    .byte $D0,$F1,$4C,$00,$01,$00,$00,$00
