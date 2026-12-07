; Boot menu -- bank $03C, file $078000-$079FFF, CPU $8000-$9FFF
; code 2481 bytes, CPU data 233, graphics 0, untouched 6260
.segment "BANK_03C"

    .byte $0C
StopAllSounds:
; clears the six channels' sound numbers, then SilenceAPU
    LDA #$00                    ; 8001
    STX $F2                     ; 8003
    TAX                         ; 8005
B03C_8006:
    STA $0507,X                 ; 8006
    INX                         ; 8009
    CPX #$06                    ; 800A
    BCC B03C_8006               ; 800C
    STA $056A                   ; 800E
    LDX $F2                     ; 8011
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
    STA $055E                   ; 8045
    CMP #$37                    ; 8048
    BCC B03C_804F               ; 804A
    .byte $4C,$67,$85
B03C_804F:
    CMP #$28                    ; 804F
    BCC B03C_8056               ; 8051
    JSR StopAllSounds           ; 8053
B03C_8056:
    JMP B03C_8059               ; 8056
B03C_8059:
    STX $F4                     ; 8059
    STY $F5                     ; 805B
    LDA $055E                   ; 805D
    ASL A                       ; 8060
    TAY                         ; 8061
    LDA B03C_90ED,Y             ; 8062
    STA $F8                     ; 8065
    INY                         ; 8067
    LDA B03C_90ED,Y             ; 8068
    STA $F9                     ; 806B
    LDY #$00                    ; 806D
    LDA ($F8),Y                 ; 806F
    STA $FA                     ; 8071
B03C_8073:
    INY                         ; 8073
    LDA ($F8),Y                 ; 8074
    TAX                         ; 8076
    LDA $055E                   ; 8077
    CMP $0507,X                 ; 807A
    BCS B03C_8084               ; 807D
    .byte $C8,$C8,$4C,$EA,$80
B03C_8084:
    INY                         ; 8084
    LDA ($F8),Y                 ; 8085
    STA $0525,X                 ; 8087
    STA $F6                     ; 808A
    INY                         ; 808C
    LDA ($F8),Y                 ; 808D
    STA $052B,X                 ; 808F
    STA $F7                     ; 8092
    LDA #$00                    ; 8094
    STA $0519,X                 ; 8096
    LDA #$01                    ; 8099
    STA $0501,X                 ; 809B
    CPX #$03                    ; 809E
    BEQ B03C_80CE               ; 80A0
    LDA #$F8                    ; 80A2
    STA $0555,X                 ; 80A4
    CPX #$05                    ; 80A7
    BEQ B03C_80CE               ; 80A9
    LDA #$00                    ; 80AB
    STA $0572,X                 ; 80AD
    STA $056D,X                 ; 80B0
    STA $0586,X                 ; 80B3
    CPX #$04                    ; 80B6
    BEQ B03C_80CE               ; 80B8
    STA $058E,X                 ; 80BA
    CPX #$02                    ; 80BD
    BEQ B03C_80CE               ; 80BF
    STA $05B9,X                 ; 80C1
    LDA #$01                    ; 80C4
    STA $05AD,X                 ; 80C6
    LDA #$80                    ; 80C9
    STA $05BB,X                 ; 80CB
B03C_80CE:
    STY $F2                     ; 80CE
    LDY #$00                    ; 80D0
    LDA ($F6),Y                 ; 80D2
    INY                         ; 80D4
    CMP #$10                    ; 80D5
    BCC B03C_80DE               ; 80D7
    CPX #$04                    ; 80D9
    BEQ B03C_80DE               ; 80DB
    DEY                         ; 80DD
B03C_80DE:
    TYA                         ; 80DE
    STA $0513,X                 ; 80DF
    LDY $F2                     ; 80E2
    LDA $055E                   ; 80E4
    STA $0507,X                 ; 80E7
    DEC $FA                     ; 80EA
    BMI B03C_80F1               ; 80EC
    JMP B03C_8073               ; 80EE
B03C_80F1:
    LDX $F4                     ; 80F1
    LDY $F5                     ; 80F3
    RTS                         ; 80F5
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$13,$80,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0,$00,$20,$1C,$81,$60,$A9,$30,$9D,$00
    .byte $40,$20,$AB,$8C,$D0,$12,$BD,$13,$05,$29,$41,$0D,$69,$05,$D0,$EC
    .byte $BD,$5B,$05,$20,$86,$82,$A2,$00,$BD,$A9,$05,$99,$02,$40,$20,$AB
    .byte $8C,$BD,$55,$05,$09,$08,$99,$03,$40,$4C,$AB,$8C,$AD,$6A,$05,$F0
    .byte $11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06,$A9,$00,$8D,$70
    .byte $05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$F6,$80
UpdateSoundChannels:
; UpdateSoundChannel for each of the six channels that has a sound number
    LDX #$00                    ; 8163
    LDY #$00                    ; 8165
B03C_8167:
    STX $0558                   ; 8167
    STY $055D                   ; 816A
    LDA $0507,X                 ; 816D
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
    JSR B03C_8D0C               ; 8182
    LDA $0569                   ; 8185
    BEQ B03C_8191               ; 8188
    .byte $BD,$07,$05,$C9,$27,$D0,$F0
B03C_8191:
    DEC $0501,X                 ; 8191
    BNE B03C_81A8               ; 8194
    LDY #$00                    ; 8196
    LDA $0525,X                 ; 8198
    STA $F0                     ; 819B
    LDA $052B,X                 ; 819D
    STA $F1                     ; 81A0
    LDA $0513,X                 ; 81A2
    JMP RunSoundStream          ; 81A5
B03C_81A8:
    CPX #$02                    ; 81A8
    BEQ B03C_821D               ; 81AA
    BCS B03C_8181               ; 81AC
    LDA $0513,X                 ; 81AE
    AND #$41                    ; 81B1
    BNE B03C_8181               ; 81B3
    LDA $05BB,X                 ; 81B5
    BMI B03C_81DE               ; 81B8
    .byte $BD,$0D,$05,$85,$F2,$BD,$BB,$05,$29,$10,$F0,$05,$A5,$F2,$0A,$85
    .byte $F2,$BD,$01,$05,$38,$E5,$F2,$F0,$3A,$B0,$F9,$BD,$13,$05,$29,$06
    .byte $C9,$06,$F0,$0F
B03C_81DE:
    LDA $0572,X                 ; 81DE
    AND #$10                    ; 81E1
    BEQ B03C_81ED               ; 81E3
    .byte $DE,$AD,$05,$D0,$03,$FE,$AD,$05
B03C_81ED:
    DEC $0599,X                 ; 81ED
    BNE B03C_820C               ; 81F0
    INC $0599,X                 ; 81F2
    JSR CheckNoteRelease        ; 81F5
    LDA $0513,X                 ; 81F8
    AND #$06                    ; 81FB
    TAY                         ; 81FD
    LDA B03C_8DEE,Y             ; 81FE
    STA $F2                     ; 8201
    INY                         ; 8203
    LDA B03C_8DEE,Y             ; 8204
    STA $F3                     ; 8207
    JMP ($00F2)                 ; 8209
B03C_820C:
    RTS                         ; 820C
    .byte $BD,$91,$05,$85,$FC,$BD,$94,$05,$85,$FD,$20,$32,$88,$4C,$D5,$81
B03C_821D:
    INC $0564                   ; 821D
    LDA $0564                   ; 8220
    AND #$40                    ; 8223
    BNE B03C_8248               ; 8225
    LDA $0564                   ; 8227
    AND #$0F                    ; 822A
    BNE B03C_8248               ; 822C
    LDA $0561,X                 ; 822E
    BEQ B03C_8248               ; 8231
    CMP #$80                    ; 8233
    BCS B03C_8248               ; 8235
    LDA $0589                   ; 8237
    SEC                         ; 823A
    SBC #$40                    ; 823B
    BCC B03C_8248               ; 823D
    .byte $8D,$89,$05,$8D,$08,$40,$20,$AB,$8C
B03C_8248:
    RTS                         ; 8248
StepVolumeEnvelope:
; reads the channel's envelope from a table (commands $FB-$FF loop it) and sets the volume
    LDA $0597,X                 ; 8249
    ASL A                       ; 824C
    TAY                         ; 824D
    LDA B03C_8E66,Y             ; 824E
    STA $F2                     ; 8251
    INY                         ; 8253
    LDA B03C_8E66,Y             ; 8254
    STA $F3                     ; 8257
B03C_8259:
    LDA $059B,X                 ; 8259
    TAY                         ; 825C
    LDA ($F2),Y                 ; 825D
    CMP #$FB                    ; 825F
    BCS B03C_82BE               ; 8261
    CMP #$10                    ; 8263
    BCC B03C_826E               ; 8265
    LSR A                       ; 8267
    LSR A                       ; 8268
    LSR A                       ; 8269
    LSR A                       ; 826A
    STA $0599,X                 ; 826B
B03C_826E:
    INC $059B,X                 ; 826E
    LDA ($F2),Y                 ; 8271
    AND #$0F                    ; 8273
    BEQ SetChannelVolume        ; 8275
    SEC                         ; 8277
    SBC $05BF,X                 ; 8278
    BCC B03C_8281               ; 827B
    BEQ B03C_8281               ; 827D
    BNE SetChannelVolume        ; 827F
B03C_8281:
    .byte $A9,$01
SetChannelVolume:
; stores A as the channel volume, then ApplyChannelVolume
    STA $055B,X                 ; 8283
ApplyChannelVolume:
; volume minus the channel's attenuation, ORed with its duty bits, written to its volume register
    ORA $055B,X                 ; 8286
    BEQ B03C_8293               ; 8289
    SEC                         ; 828B
    SBC $056D,X                 ; 828C
    BCC B03C_82B0               ; 828F
    BEQ B03C_82B0               ; 8291
B03C_8293:
    STA $F2                     ; 8293
    LDA $0572,X                 ; 8295
    AND #$20                    ; 8298
    BNE B03C_82B4               ; 829A
    LDA $F2                     ; 829C
    ORA $0567,X                 ; 829E
B03C_82A1:
    JSR GetChannelRegister      ; 82A1
    BCS B03C_82AC               ; 82A4
    STA SQ1_VOL,X               ; 82A6
    JSR SoundRegisterDelay      ; 82A9
B03C_82AC:
    LDX $0558                   ; 82AC
    RTS                         ; 82AF
B03C_82B0:
    LDA #$01                    ; 82B0
    BNE B03C_8293               ; 82B2
B03C_82B4:
    LDA $05B9,X                 ; 82B4
    AND #$F0                    ; 82B7
    ORA $F2                     ; 82B9
    JMP B03C_82A1               ; 82BB
B03C_82BE:
    CMP #$FE                    ; 82BE
    BEQ B03C_82D0               ; 82C0
    BCS B03C_8343               ; 82C2
    .byte $FE,$9B,$05,$BD,$9B,$05,$9D,$9F,$05,$4C,$59,$82
B03C_82D0:
    INY                         ; 82D0
    INC $059D,X                 ; 82D1
    LDA ($F2),Y                 ; 82D4
    CMP $059D,X                 ; 82D6
    BNE B03C_82EC               ; 82D9
    LDA #$00                    ; 82DB
    STA $059D,X                 ; 82DD
    STA $059F,X                 ; 82E0
    INC $059B,X                 ; 82E3
    INC $059B,X                 ; 82E6
    JMP B03C_8259               ; 82E9
B03C_82EC:
    LDA $059F,X                 ; 82EC
    STA $059B,X                 ; 82EF
    JMP B03C_8259               ; 82F2
    .byte $DE,$9B,$05,$30,$49,$DE,$5B,$05,$30,$06,$BD,$5B,$05,$4C,$83,$82
    .byte $FE,$5B,$05,$60
    LDA $0513,X                 ; 8309
    AND #$02                    ; 830C
    BNE B03C_835A               ; 830E
CheckNoteRelease:
; when the note time left drops below the release time, sets the release bits of the channel flags
    LDA $0513,X                 ; 8310
    AND #$06                    ; 8313
    CMP #$06                    ; 8315
    BEQ B03C_834D               ; 8317
    LDA $0501,X                 ; 8319
    CMP $05A1,X                 ; 831C
    BCS B03C_834D               ; 831F
    .byte $BD,$13,$05,$09,$06,$9D,$13,$05,$BD,$B9,$05,$29,$0C,$D0,$1E,$4C
    .byte $33,$83,$BD,$B9,$05,$29,$02,$F0,$08,$BD,$72,$05,$09,$20,$9D,$72
    .byte $05,$60
B03C_8343:
    LDA $0513,X                 ; 8343
    ORA #$04                    ; 8346
    AND #$FD                    ; 8348
    STA $0513,X                 ; 834A
B03C_834D:
    RTS                         ; 834D
    .byte $4A,$4A,$85,$F2,$20,$33,$83,$A5,$F2,$4C,$83,$82
B03C_835A:
    LDA $05BB,X                 ; 835A
    BMI B03C_8389               ; 835D
    STY $F2                     ; 835F
    LDA $05BB,X                 ; 8361
    AND #$0F                    ; 8364
    STA $F4                     ; 8366
    LDA $05BD,X                 ; 8368
    SEC                         ; 836B
    SBC #$01                    ; 836C
    AND #$03                    ; 836E
    SEC                         ; 8370
    SBC $F4                     ; 8371
    AND #$03                    ; 8373
    CPX #$01                    ; 8375
    BNE B03C_837B               ; 8377
    ORA #$04                    ; 8379
B03C_837B:
    TAY                         ; 837B
    LDA $05C1,Y                 ; 837C
    STA $FC                     ; 837F
    LDA $05C9,Y                 ; 8381
    STA $FD                     ; 8384
    JSR B03C_8805               ; 8386
B03C_8389:
    LDA $05B9,X                 ; 8389
    AND #$0C                    ; 838C
    BNE B03C_834D               ; 838E
    LDA $0597,X                 ; 8390
    BMI B03C_83BA               ; 8393
    LDA $059B,X                 ; 8395
    BMI B03C_83BA               ; 8398
    DEC $05A7,X                 ; 839A
    BEQ B03C_83A2               ; 839D
    JMP StepVolumeEnvelope      ; 839F
B03C_83A2:
    INC $05BF,X                 ; 83A2
    LDA $05BF,X                 ; 83A5
    CMP #$10                    ; 83A8
    BCC B03C_83B1               ; 83AA
    LDA #$0F                    ; 83AC
    STA $05BF,X                 ; 83AE
B03C_83B1:
    LDA $05A5,X                 ; 83B1
    STA $05A7,X                 ; 83B4
    JMP StepVolumeEnvelope      ; 83B7
B03C_83BA:
    DEC $05A7,X                 ; 83BA
    BNE B03C_834D               ; 83BD
    LDA $05A5,X                 ; 83BF
    STA $05A7,X                 ; 83C2
    DEC $055B,X                 ; 83C5
    BMI B03C_83D3               ; 83C8
    LDA #$01                    ; 83CA
    CMP $055B,X                 ; 83CC
    BEQ B03C_83D3               ; 83CF
    BCS B03C_83D9               ; 83D1
B03C_83D3:
    LDA $055B,X                 ; 83D3
    JMP ApplyChannelVolume      ; 83D6
B03C_83D9:
    INC $055B,X                 ; 83D9
    RTS                         ; 83DC
    .byte $BD,$B1,$05,$0A,$A8,$B9,$66,$8E,$85,$F2,$C8,$B9,$66,$8E,$85,$F3
    .byte $BD,$B3,$05,$A8,$B1,$F2,$C9,$FB,$B0,$72,$C9,$10,$90,$07,$4A,$4A
    .byte $4A,$4A,$9D,$AD,$05,$FE,$B3,$05,$B1,$F2,$29,$0F,$85,$F2,$C9,$08
    .byte $B0,$07,$20,$24,$84,$20,$39,$84,$60,$A9,$10,$38,$E5,$F2,$85,$F2
    .byte $20,$24,$84,$20,$4F,$84,$60,$BD,$AF,$05,$AA,$A5,$F2,$CA,$F0,$06
    .byte $18,$65,$F2,$4C,$2A,$84,$AE,$58,$05,$85,$F2,$60,$18,$7D,$91,$05
    .byte $85,$FC,$90,$08,$BD,$94,$05,$85,$FD,$E6,$FD,$60,$BD,$94,$05,$85
    .byte $FD,$60,$BD,$91,$05,$38,$E5,$F2,$B0,$0A,$85,$FC,$BD,$94,$05,$85
    .byte $FD,$C6,$FD,$60,$85,$FC,$BD,$94,$05,$85,$FD,$60,$C9,$FE,$F0,$0E
    .byte $B0,$31,$FE,$B3,$05,$BD,$B3,$05,$9D,$B5,$05,$4C,$DD,$83,$C8,$FE
    .byte $B7,$05,$B1,$F2,$DD,$B7,$05,$D0,$11,$A9,$00,$9D,$B7,$05,$9D,$B5
    .byte $05,$FE,$B3,$05,$FE,$B3,$05,$4C,$DD,$83,$BD,$B5,$05,$9D,$B3,$05
    .byte $4C,$DD,$83,$A9,$FF,$9D,$AD,$05,$60
RunSoundStream:
; bit 0 of the channel flags picks one of two command parsers for the stream
    LSR A                       ; 84A6
    BCC B03C_84AC               ; 84A7
    JMP B03C_8598               ; 84A9
B03C_84AC:
    LDA $0558                   ; 84AC
    CMP #$03                    ; 84AF
    BEQ B03C_84D9               ; 84B1
    LDA ($F0),Y                 ; 84B3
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
    STA $F2                     ; 84C7
    INX                         ; 84C9
    LDA B03C_8E02,X             ; 84CA
    STA $F3                     ; 84CD
    LDX $0558                   ; 84CF
    LDA ($F0),Y                 ; 84D2
    AND #$0F                    ; 84D4
    JMP ($00F2)                 ; 84D6
B03C_84D9:
    LDA ($F0),Y                 ; 84D9
    AND #$F0                    ; 84DB
    CMP #$F0                    ; 84DD
    BNE B03C_84EF               ; 84DF
    LDA ($F0),Y                 ; 84E1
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
    LDA ($F0),Y                 ; 84FA
    AND #$0F                    ; 84FC
    STA $050D,X                 ; 84FE
    LDA $0513,X                 ; 8501
    AND #$7F                    ; 8504
    STA $0513,X                 ; 8506
    INY                         ; 8509
    JMP B03C_84D9               ; 850A
B03C_850D:
    LDA ($F0),Y                 ; 850D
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
    LDA $0516                   ; 8523
    BMI B03C_8560               ; 8526
    LDA B03C_8DDC,X             ; 8528
    LDX $0558                   ; 852B
    .byte $C9,$37,$B0,$35,$4C,$FA,$8C
B03C_8535:
    LDA $0513,X                 ; 8535
    ORA #$80                    ; 8538
    STA $0513,X                 ; 853A
    LDA ($F0),Y                 ; 853D
    AND #$0F                    ; 853F
    CMP #$04                    ; 8541
    BNE B03C_854E               ; 8543
    LDA #$03                    ; 8545
    STA $0584                   ; 8547
B03C_854A:
    INY                         ; 854A
    JMP B03C_84D9               ; 854B
B03C_854E:
    CMP #$03                    ; 854E
    BNE B03C_8557               ; 8550
    LDA #$0F                    ; 8552
    STA $0584                   ; 8554
B03C_8557:
    BNE B03C_854A               ; 8557
    LDA #$1B                    ; 8559
    STA $0584                   ; 855B
    BNE B03C_854A               ; 855E
B03C_8560:
    TXA                         ; 8560
    CLC                         ; 8561
    ADC $0584                   ; 8562
    BNE B03C_8570               ; 8565
    SEC                         ; 8567
    SBC #$35                    ; 8568
    STA $055E                   ; 856A
    LDA $055E                   ; 856D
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
B03C_8598:
    LDA ($F0),Y                 ; 8598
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
    LDA ($F0),Y                 ; 85AE
    BNE B03C_85B6               ; 85B0
B03C_85B2:
    CPX #$05                    ; 85B2
    BEQ B03C_85B6               ; 85B4
B03C_85B6:
    AND #$F0                    ; 85B6
    CMP #$00                    ; 85B8
    BNE B03C_862F               ; 85BA
    LDA ($F0),Y                 ; 85BC
    AND #$0F                    ; 85BE
    BNE B03C_85C5               ; 85C0
    .byte $4C,$2F,$86
B03C_85C5:
    STA $050D,X                 ; 85C5
    LDA $0513,X                 ; 85C8
    AND #$F9                    ; 85CB
    STA $0513,X                 ; 85CD
    INY                         ; 85D0
    LDA ($F0),Y                 ; 85D1
    CPX #$02                    ; 85D3
    BEQ B03C_861D               ; 85D5
    CPX #$05                    ; 85D7
    BNE B03C_85E3               ; 85D9
    .byte $A9,$30,$9D,$67,$05,$4C,$27,$86
B03C_85E3:
    STA $0567,X                 ; 85E3
    INY                         ; 85E6
    LDA ($F0),Y                 ; 85E7
    CMP #$88                    ; 85E9
    BEQ B03C_8610               ; 85EB
    LDA $0513,X                 ; 85ED
    ORA #$80                    ; 85F0
    STA $0513,X                 ; 85F2
    LDA ($F0),Y                 ; 85F5
B03C_85F7:
    CPX #$04                    ; 85F7
    BNE B03C_85FE               ; 85F9
    STA $057A                   ; 85FB
B03C_85FE:
    JSR GetChannelRegister      ; 85FE
    BCS B03C_8609               ; 8601
    STA SQ1_SWEEP,X             ; 8603
    JSR SoundRegisterDelay      ; 8606
B03C_8609:
    LDX $0558                   ; 8609
    INY                         ; 860C
    JMP B03C_8598               ; 860D
B03C_8610:
    LDA $0513,X                 ; 8610
    AND #$7F                    ; 8613
    STA $0513,X                 ; 8615
    LDA #$7F                    ; 8618
    JMP B03C_85F7               ; 861A
B03C_861D:
    STA TRI_LINEAR              ; 861D
    JSR SoundRegisterDelay      ; 8620
    INY                         ; 8623
    JMP B03C_8598               ; 8624
    .byte $C9,$00,$D0,$E2,$C8,$4C,$98,$85
B03C_862F:
    CPX #$05                    ; 862F
    BNE B03C_863A               ; 8631
    .byte $B1,$F0,$C9,$10,$D0,$01,$C8
B03C_863A:
    LDA $050D,X                 ; 863A
    STA $0501,X                 ; 863D
    LDA ($F0),Y                 ; 8640
    CPX #$02                    ; 8642
    BEQ B03C_8669               ; 8644
    LSR A                       ; 8646
    LSR A                       ; 8647
    LSR A                       ; 8648
    LSR A                       ; 8649
    STA $0561,X                 ; 864A
    CPX #$05                    ; 864D
    BEQ B03C_865B               ; 864F
    LDA $0567,X                 ; 8651
    AND #$10                    ; 8654
    BEQ B03C_8685               ; 8656
    LDA $0561,X                 ; 8658
B03C_865B:
    ORA $0567,X                 ; 865B
B03C_865E:
    JSR GetChannelRegister      ; 865E
    BCS B03C_8669               ; 8661
    STA SQ1_VOL,X               ; 8663
    JSR SoundRegisterDelay      ; 8666
B03C_8669:
    LDX $0558                   ; 8669
    LDA ($F0),Y                 ; 866C
    AND #$0F                    ; 866E
    CPX #$05                    ; 8670
    BEQ B03C_867D               ; 8672
    STA $FD                     ; 8674
    LDA ($F0),Y                 ; 8676
    BEQ B03C_867D               ; 8678
    INY                         ; 867A
    LDA ($F0),Y                 ; 867B
B03C_867D:
    STA $FC                     ; 867D
    JSR WriteChannelPeriod      ; 867F
    JMP SaveStreamPointer       ; 8682
B03C_8685:
    LDA $0567,X                 ; 8685
    JMP B03C_865E               ; 8688
B03C_868B:
    LDA ($F0),Y                 ; 868B
    AND #$0F                    ; 868D
    TAX                         ; 868F
    INX                         ; 8690
    LDA #$00                    ; 8691
    STA $0564                   ; 8693
    LDA $0563                   ; 8696
    STA $F2                     ; 8699
    BEQ B03C_86B4               ; 869B
    CMP #$80                    ; 869D
    BCS B03C_86CB               ; 869F
    INC $F2                     ; 86A1
    LDA $F2                     ; 86A3
B03C_86A5:
    DEX                         ; 86A5
    BEQ B03C_86B0               ; 86A6
    CLC                         ; 86A8
    ADC $F2                     ; 86A9
    BCS B03C_86B4               ; 86AB
    JMP B03C_86A5               ; 86AD
B03C_86B0:
    CMP #$80                    ; 86B0
    BCC B03C_86B6               ; 86B2
B03C_86B4:
    .byte $A9,$90
B03C_86B6:
    STA TRI_LINEAR              ; 86B6
    JSR SoundRegisterDelay      ; 86B9
    STA $0589                   ; 86BC
    LDX $0558                   ; 86BF
    LDA $0572,X                 ; 86C2
    BPL B03C_86C8               ; 86C5
    .byte $60
B03C_86C8:
    JMP B03C_8769               ; 86C8
B03C_86CB:
    SEC                         ; 86CB
    SBC #$80                    ; 86CC
    JMP B03C_86B6               ; 86CE
B03C_86D1:
    LDA #$01                    ; 86D1
    STA $0599,X                 ; 86D3
    LDA $0561,X                 ; 86D6
    JSR SetChannelVolume        ; 86D9
    LDA $0597,X                 ; 86DC
    AND #$0F                    ; 86DF
    STA $059B,X                 ; 86E1
    LDA $0513,X                 ; 86E4
    AND #$BB                    ; 86E7
    ORA #$02                    ; 86E9
    STA $0513,X                 ; 86EB
    LDA $0572,X                 ; 86EE
    AND #$DF                    ; 86F1
    STA $0572,X                 ; 86F3
    JMP B03C_8769               ; 86F6
B03C_86F9:
    LDA $0572,X                 ; 86F9
    AND #$DF                    ; 86FC
    STA $0572,X                 ; 86FE
    LDA $05B9,X                 ; 8701
    LSR A                       ; 8704
    BCC B03C_870F               ; 8705
    .byte $BD,$72,$05,$09,$20,$9D,$72,$05
B03C_870F:
    RTS                         ; 870F
B03C_8710:
    AND #$7F                    ; 8710
    STA $F4                     ; 8712
    TXA                         ; 8714
    SEC                         ; 8715
    SBC $F4                     ; 8716
    BCS B03C_8782               ; 8718
    SEC                         ; 871A
    SBC #$E8                    ; 871B
    TAX                         ; 871D
    LDA B03C_8E0A,X             ; 871E
    STA $FC                     ; 8721
    INX                         ; 8723
    LDA B03C_8E0A,X             ; 8724
    STA $FD                     ; 8727
    JMP B03C_878E               ; 8729
StartNote:
; note command: duration (SetNoteDuration), envelope restart, period from the note table shifted by the octave, written by WriteChannelPeriod
    JSR SetNoteDuration         ; 872C
    CPX #$02                    ; 872F
    BNE B03C_8736               ; 8731
    JMP B03C_868B               ; 8733
B03C_8736:
    JSR B03C_86F9               ; 8736
    LDA $0597,X                 ; 8739
    BMI B03C_86D1               ; 873C
    LDA #$00                    ; 873E
    STA $05BF,X                 ; 8740
    STA $059B,X                 ; 8743
    STA $059F,X                 ; 8746
    STA $059D,X                 ; 8749
    STA $0599,X                 ; 874C
    INC $0599,X                 ; 874F
    STY $F4                     ; 8752
    JSR StepVolumeEnvelope      ; 8754
    LDY $F4                     ; 8757
    LDA $0513,X                 ; 8759
    AND #$B9                    ; 875C
    STA $0513,X                 ; 875E
    LDA $0572,X                 ; 8761
    AND #$DF                    ; 8764
    STA $0572,X                 ; 8766
B03C_8769:
    LDA ($F0),Y                 ; 8769
    AND #$F0                    ; 876B
    LSR A                       ; 876D
    LSR A                       ; 876E
    LSR A                       ; 876F
    TAX                         ; 8770
    TYA                         ; 8771
    PHA                         ; 8772
    LDY $0558                   ; 8773
    LDA $058E,Y                 ; 8776
    BEQ B03C_8783               ; 8779
    BMI B03C_8710               ; 877B
    TXA                         ; 877D
    CLC                         ; 877E
    ADC $058E,Y                 ; 877F
B03C_8782:
    TAX                         ; 8782
B03C_8783:
    LDA B03C_8E22,X             ; 8783
    STA $FC                     ; 8786
    INX                         ; 8788
    LDA B03C_8E22,X             ; 8789
    STA $FD                     ; 878C
B03C_878E:
    PLA                         ; 878E
    TAY                         ; 878F
    LDX $0558                   ; 8790
    LDA $058B,X                 ; 8793
    TAX                         ; 8796
B03C_8797:
    CPX #$05                    ; 8797
    BEQ B03C_87A2               ; 8799
    LSR $FD                     ; 879B
    ROR $FC                     ; 879D
    INX                         ; 879F
    BNE B03C_8797               ; 87A0
B03C_87A2:
    LDX $0558                   ; 87A2
    LDA $FC                     ; 87A5
    STA $0591,X                 ; 87A7
    LDA $FD                     ; 87AA
    STA $0594,X                 ; 87AC
    CPX #$02                    ; 87AF
    BEQ B03C_87CE               ; 87B1
    LDA $05BB,X                 ; 87B3
    BMI B03C_87BB               ; 87B6
    .byte $20,$32,$88
B03C_87BB:
    LDA $0572,X                 ; 87BB
    AND #$10                    ; 87BE
    BEQ B03C_87CE               ; 87C0
    .byte $BD,$AB,$05,$D0,$07,$98,$48,$20,$DD,$83,$68,$A8
B03C_87CE:
    JSR WriteChannelPeriod      ; 87CE
    JMP SaveStreamPointer       ; 87D1
WriteChannelPeriod:
; period to the channel's period registers (the high byte only when it changed)
    CPX #$05                    ; 87D4
    BEQ B03C_8805               ; 87D6
    JSR ApplyPitchOffset        ; 87D8
    CPX #$02                    ; 87DB
    BEQ B03C_8805               ; 87DD
    LDA $0572,X                 ; 87DF
    AND #$10                    ; 87E2
    BEQ B03C_87EE               ; 87E4
    .byte $BD,$AD,$05,$C9,$FF,$D0,$01,$60
B03C_87EE:
    LDA $FD                     ; 87EE
    CMP $0555,X                 ; 87F0
    BNE B03C_8807               ; 87F3
    LDA $0513,X                 ; 87F5
    AND #$81                    ; 87F8
    CMP #$81                    ; 87FA
    BEQ B03C_8805               ; 87FC
    LDA $0567,X                 ; 87FE
    AND #$10                    ; 8801
    BNE B03C_8817               ; 8803
B03C_8805:
    LDA $FD                     ; 8805
B03C_8807:
    STA $0555,X                 ; 8807
    ORA #$08                    ; 880A
    JSR GetChannelRegister      ; 880C
    BCS B03C_8817               ; 880F
    STA SQ1_HI,X                ; 8811
    JSR SoundRegisterDelay      ; 8814
B03C_8817:
    LDA $FC                     ; 8817
    LDX $0558                   ; 8819
    CPX #$02                    ; 881C
    BCS B03C_8823               ; 881E
    STA $05A9,X                 ; 8820
B03C_8823:
    JSR GetChannelRegister      ; 8823
    BCS B03C_882E               ; 8826
    STA SQ1_LO,X                ; 8828
    JSR SoundRegisterDelay      ; 882B
B03C_882E:
    LDX $0558                   ; 882E
    RTS                         ; 8831
    .byte $84,$F2,$BD,$BD,$05,$E0,$01,$D0,$02,$09,$04,$A8,$A5,$FD,$99,$C9
    .byte $05,$A5,$FC,$99,$C1,$05,$BD,$BB,$05,$29,$40,$F0,$1B,$BD,$BB,$05
    .byte $29,$BF,$9D,$BB,$05,$A9,$03,$85,$F4,$C8,$A5,$FD,$99,$C9,$05,$A5
    .byte $FC,$99,$C1,$05,$C6,$F4,$D0,$F1,$A4,$F2,$FE,$BD,$05,$BD,$BD,$05
    .byte $29,$03,$9D,$BD,$05,$60
ApplyPitchOffset:
; adds the channel's pitch offset (bit 7 picks the direction) to the period being written
    LDA $0586,X                 ; 8878
    STA $F2                     ; 887B
    BEQ B03C_8890               ; 887D
    .byte $10,$10,$29,$7F,$85,$F2,$A5,$FC,$18,$65,$F2,$85,$FC,$90,$02,$E6
    .byte $FD
B03C_8890:
    RTS                         ; 8890
    .byte $A5,$FC,$38,$E5,$F2,$85,$FC,$B0,$02,$C6,$FD,$60
B03C_889D:
    JSR SaveStreamPointer       ; 889D
    DEY                         ; 88A0
    JMP B03C_850D               ; 88A1
SetNoteDuration:
; note time = the channel's base length times the command's low nibble; sets the release time
    LDA ($F0),Y                 ; 88A4
    AND #$0F                    ; 88A6
B03C_88A8:
    STA $F2                     ; 88A8
    BEQ B03C_88B9               ; 88AA
    LDA $050D,X                 ; 88AC
B03C_88AF:
    CLC                         ; 88AF
    ADC $050D,X                 ; 88B0
    DEC $F2                     ; 88B3
    BNE B03C_88AF               ; 88B5
    BEQ B03C_88BC               ; 88B7
B03C_88B9:
    LDA $050D,X                 ; 88B9
B03C_88BC:
    STA $0501,X                 ; 88BC
    CPX #$02                    ; 88BF
    BCS B03C_88DE               ; 88C1
    LDA $0572,X                 ; 88C3
    AND #$10                    ; 88C6
    BEQ B03C_88DE               ; 88C8
    .byte $BD,$AB,$05,$9D,$AD,$05,$FE,$AD,$05,$A9,$00,$9D,$B3,$05,$9D,$B7
    .byte $05,$9D,$B5,$05
B03C_88DE:
    CPX #$02                    ; 88DE
    BEQ B03C_88F4               ; 88E0
    CPX #$03                    ; 88E2
    BEQ B03C_889D               ; 88E4
    LDA $05A3,X                 ; 88E6
    JSR ScaleNoteTime           ; 88E9
    STA $05A1,X                 ; 88EC
    LDA #$01                    ; 88EF
    STA $05A7,X                 ; 88F1
B03C_88F4:
    RTS                         ; 88F4
ScaleNoteTime:
; (note time times the low nibble of A) divided by 16
    AND #$0F                    ; 88F5
    STA $F2                     ; 88F7
    LDA #$00                    ; 88F9
    STA $F4                     ; 88FB
    STA $F5                     ; 88FD
B03C_88FF:
    DEC $F2                     ; 88FF
    BMI B03C_8911               ; 8901
    CLC                         ; 8903
    LDA $0501,X                 ; 8904
    ADC $F4                     ; 8907
    STA $F4                     ; 8909
    BCC B03C_88FF               ; 890B
    .byte $E6,$F5,$D0,$EE
B03C_8911:
    ASL A                       ; 8911
    ROL $F5                     ; 8912
    ASL A                       ; 8914
    ROL $F5                     ; 8915
    ASL A                       ; 8917
    ROL $F5                     ; 8918
    ASL A                       ; 891A
    ROL $F5                     ; 891B
    LDA $F5                     ; 891D
    RTS                         ; 891F
GetChannelRegister:
; X = APU register offset of channel X (from a table); carry set when channel 0 is overridden by channel 4
    PHA                         ; 8920
    CPX #$00                    ; 8921
    BEQ B03C_892C               ; 8923
B03C_8925:
    CLC                         ; 8925
    LDA B03C_8DE8,X             ; 8926
    TAX                         ; 8929
    PLA                         ; 892A
    RTS                         ; 892B
B03C_892C:
    LDA $050B                   ; 892C
    BEQ B03C_8925               ; 892F
    .byte $38,$D0,$F2
    JSR B03C_88A8               ; 8934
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
    LDX $0558                   ; 8950
    LDA $0513,X                 ; 8953
    ORA #$40                    ; 8956
    STA $0513,X                 ; 8958
    JMP SaveStreamPointer       ; 895B
    STA $050D,X                 ; 895E
    INY                         ; 8961
    LDA ($F0),Y                 ; 8962
    CPX #$02                    ; 8964
    BEQ B03C_89BD               ; 8966
    AND #$F0                    ; 8968
    STA $0567,X                 ; 896A
    LDA ($F0),Y                 ; 896D
    AND #$0F                    ; 896F
    STA $0561,X                 ; 8971
    INY                         ; 8974
    LDA ($F0),Y                 ; 8975
    AND #$40                    ; 8977
    BNE B03C_8980               ; 8979
    LDA ($F0),Y                 ; 897B
    JMP B03C_898C               ; 897D
B03C_8980:
    LDA $0572,X                 ; 8980
    ORA #$80                    ; 8983
    STA $0572,X                 ; 8985
    LDA ($F0),Y                 ; 8988
    AND #$BF                    ; 898A
B03C_898C:
    STA $0597,X                 ; 898C
    BPL B03C_8995               ; 898F
    .byte $A9,$00,$F0,$03
B03C_8995:
    LDA $0561,X                 ; 8995
    STA $056D,X                 ; 8998
    INY                         ; 899B
    LDA ($F0),Y                 ; 899C
    AND #$0F                    ; 899E
    STA $05A3,X                 ; 89A0
    LDA ($F0),Y                 ; 89A3
    LSR A                       ; 89A5
    LSR A                       ; 89A6
    LSR A                       ; 89A7
    LSR A                       ; 89A8
    STA $05A5,X                 ; 89A9
    LDA $05A5,X                 ; 89AC
    BNE B03C_89B6               ; 89AF
    .byte $A9,$01,$9D,$A5,$05
B03C_89B6:
    STA $05A7,X                 ; 89B6
    INY                         ; 89B9
    JMP B03C_84AC               ; 89BA
B03C_89BD:
    STA $0563                   ; 89BD
    INY                         ; 89C0
    JMP B03C_84AC               ; 89C1
    STA $F2                     ; 89C4
    LDA $0572,X                 ; 89C6
    AND #$7F                    ; 89C9
    STA $0572,X                 ; 89CB
    LDA $F2                     ; 89CE
    CMP #$06                    ; 89D0
    BCS B03C_89DB               ; 89D2
    STA $058B,X                 ; 89D4
    INY                         ; 89D7
    JMP B03C_84AC               ; 89D8
B03C_89DB:
    AND #$0F                    ; 89DB
    SEC                         ; 89DD
    SBC #$06                    ; 89DE
    ASL A                       ; 89E0
    TAX                         ; 89E1
    LDA B03C_89F3,X             ; 89E2
    STA $F2                     ; 89E5
    INX                         ; 89E7
    LDA B03C_89F3,X             ; 89E8
    STA $F3                     ; 89EB
    LDX $0558                   ; 89ED
    JMP ($00F2)                 ; 89F0
B03C_89F3:
    .byte $07,$8A,$1E,$8A,$30,$8A,$34,$8A,$66,$8A,$79,$8A,$C9,$8A,$F9,$8A
    .byte $06,$8B,$F9,$8A,$C8,$B1,$F0,$9D,$0D,$05,$BD,$72,$05,$10,$08,$BD
    .byte $0D,$05,$29,$0F,$9D,$0D,$05,$C8,$4C,$AC,$84,$C8,$B1,$F0,$9D,$97
    .byte $05,$BD,$72,$05,$29,$7F,$9D,$72,$05,$C8,$4C,$AC,$84,$C8,$4C,$9C
    .byte $89
    INY                         ; 8A34
    LDA ($F0),Y                 ; 8A35
    BEQ B03C_8A4E               ; 8A37
    AND #$0F                    ; 8A39
    BEQ B03C_8A5E               ; 8A3B
    .byte $B1,$F0,$9D,$B9,$05,$BD,$72,$05,$09,$20,$9D,$72,$05
B03C_8A4A:
    INY                         ; 8A4A
    JMP B03C_84AC               ; 8A4B
B03C_8A4E:
    LDA $0572,X                 ; 8A4E
    AND #$DF                    ; 8A51
    STA $0572,X                 ; 8A53
    LDA #$00                    ; 8A56
    STA $05B9,X                 ; 8A58
    JMP B03C_8A4A               ; 8A5B
B03C_8A5E:
    LDA ($F0),Y                 ; 8A5E
    STA $0567,X                 ; 8A60
    JMP B03C_8A4A               ; 8A63
    INY                         ; 8A66
    LDA ($F0),Y                 ; 8A67
    BMI B03C_8A73               ; 8A69
    ASL A                       ; 8A6B
B03C_8A6C:
    STA $058E,X                 ; 8A6C
    INY                         ; 8A6F
    JMP B03C_84AC               ; 8A70
B03C_8A73:
    ASL A                       ; 8A73
    ORA #$80                    ; 8A74
    JMP B03C_8A6C               ; 8A76
    .byte $C8,$B1,$F0,$F0,$3F,$38,$E9,$50,$9D,$B1,$05,$BD,$72,$05,$09,$10
    .byte $9D,$72,$05,$C8,$B1,$F0,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$F2,$C6,$F2,$F0,$0D,$BD,$0D,$05,$18,$7D,$0D,$05,$C6,$F2,$D0
    .byte $F9,$F0,$03,$BD,$0D,$05,$9D,$AB,$05,$B1,$F0,$29,$0F,$9D,$AF,$05
    .byte $C8,$4C,$AC,$84,$BD,$72,$05,$29,$EF,$9D,$72,$05,$C8,$4C,$AC,$84
    .byte $C8,$BD,$72,$05,$10,$08,$B1,$F0,$29,$0F,$F0,$1D,$D0,$04,$B1,$F0
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$BB,$05
    .byte $A9,$00,$9D,$BD,$05,$C8,$4C,$AC,$84,$A9,$80,$9D,$BB,$05,$D0,$F5
    .byte $C8,$B1,$F0,$9D,$86,$05,$BD,$13,$05,$C8,$4C,$AC,$84,$C8,$B1,$F0
    .byte $8D,$6A,$05,$A9,$00,$8D,$70,$05,$C8,$4C,$AC,$84
B03C_8B15:
    LDA $0531,X                 ; 8B15
    STA $0525,X                 ; 8B18
    LDA $0537,X                 ; 8B1B
    STA $052B,X                 ; 8B1E
    JMP B03C_8B57               ; 8B21
B03C_8B24:
    INY                         ; 8B24
    LDA ($F0),Y                 ; 8B25
    CMP #$FF                    ; 8B27
    BNE B03C_8B4D               ; 8B29
    INY                         ; 8B2B
    LDA ($F0),Y                 ; 8B2C
    STA $0525,X                 ; 8B2E
    STA $F2                     ; 8B31
    INY                         ; 8B33
    LDA ($F0),Y                 ; 8B34
    STA $052B,X                 ; 8B36
    STA $F1                     ; 8B39
    LDA $F2                     ; 8B3B
    STA $F0                     ; 8B3D
    LDY #$00                    ; 8B3F
B03C_8B41:
    LDA $0513,X                 ; 8B41
    LSR A                       ; 8B44
    BCS B03C_8B4A               ; 8B45
    JMP B03C_84AC               ; 8B47
B03C_8B4A:
    JMP B03C_8598               ; 8B4A
B03C_8B4D:
    INC $0519,X                 ; 8B4D
    CMP $0519,X                 ; 8B50
    BEQ B03C_8B65               ; 8B53
    BCS B03C_8B15               ; 8B55
B03C_8B57:
    LDY #$00                    ; 8B57
    LDA $0525,X                 ; 8B59
    STA $F0                     ; 8B5C
    LDA $052B,X                 ; 8B5E
    STA $F1                     ; 8B61
    BNE B03C_8B41               ; 8B63
B03C_8B65:
    LDA #$00                    ; 8B65
    STA $0519,X                 ; 8B67
    LDA $0513,X                 ; 8B6A
    AND #$F7                    ; 8B6D
    STA $0513,X                 ; 8B6F
    INY                         ; 8B72
    TYA                         ; 8B73
    CLC                         ; 8B74
    ADC $F0                     ; 8B75
    STA $F0                     ; 8B77
    LDA #$00                    ; 8B79
    TAY                         ; 8B7B
    ADC $F1                     ; 8B7C
    STA $F1                     ; 8B7E
    LDA $0513,X                 ; 8B80
    LSR A                       ; 8B83
    BCS B03C_8B89               ; 8B84
    JMP B03C_84AC               ; 8B86
B03C_8B89:
    LDA $0513,X                 ; 8B89
    AND #$FB                    ; 8B8C
    STA $0513,X                 ; 8B8E
    JMP B03C_8598               ; 8B91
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
    LDA ($F0),Y                 ; 8BA9
    AND #$0F                    ; 8BAB
    STA $056D,X                 ; 8BAD
    INY                         ; 8BB0
    JMP B03C_84AC               ; 8BB1
B03C_8BB4:
    INY                         ; 8BB4
    TYA                         ; 8BB5
    CLC                         ; 8BB6
    ADC $F0                     ; 8BB7
    STA $0531,X                 ; 8BB9
    LDA #$00                    ; 8BBC
    ADC $F1                     ; 8BBE
    STA $0537,X                 ; 8BC0
    LDA $0513,X                 ; 8BC3
    ORA #$08                    ; 8BC6
    STA $0513,X                 ; 8BC8
    JMP RunSoundStream          ; 8BCB
B03C_8BCE:
    INY                         ; 8BCE
    LDA $0513,X                 ; 8BCF
    AND #$DF                    ; 8BD2
    STA $0513,X                 ; 8BD4
    JMP RunSoundStream          ; 8BD7
B03C_8BDA:
    LDA $0513,X                 ; 8BDA
    AND #$20                    ; 8BDD
    BEQ B03C_8BE4               ; 8BDF
    JMP B03C_8C02               ; 8BE1
B03C_8BE4:
    JSR ReadStreamPointer       ; 8BE4
    INY                         ; 8BE7
    TYA                         ; 8BE8
    CLC                         ; 8BE9
    ADC $F0                     ; 8BEA
    STA $0549,X                 ; 8BEC
    LDA #$00                    ; 8BEF
    TAY                         ; 8BF1
    ADC $F1                     ; 8BF2
    STA $054F,X                 ; 8BF4
    LDA $0513,X                 ; 8BF7
    ORA #$20                    ; 8BFA
    STA $0513,X                 ; 8BFC
    JMP B03C_8B57               ; 8BFF
B03C_8C02:
    LDA $0549,X                 ; 8C02
    STA $F0                     ; 8C05
    LDA $054F,X                 ; 8C07
    STA $F1                     ; 8C0A
    LDA $0513,X                 ; 8C0C
    AND #$DF                    ; 8C0F
    STA $0513,X                 ; 8C11
    LDY #$00                    ; 8C14
    JMP RunSoundStream          ; 8C16
EndSoundChannel:
; clears the channel's sound number and jumps through its end-handler table
    LDA $0507,X                 ; 8C19
    STA $F4                     ; 8C1C
    LDA #$00                    ; 8C1E
    STA $0507,X                 ; 8C20
    TXA                         ; 8C23
    ASL A                       ; 8C24
    TAX                         ; 8C25
    LDA B03C_8DF6,X             ; 8C26
    STA $F2                     ; 8C29
    INX                         ; 8C2B
    LDA B03C_8DF6,X             ; 8C2C
    STA $F3                     ; 8C2F
    LDX $0558                   ; 8C31
    JMP ($00F2)                 ; 8C34
    .byte $A9,$30,$20,$20,$89,$B0,$06,$9D,$00,$40,$20,$AB,$8C,$AE,$58,$05
    .byte $60
SilenceTriangle:
; SND_CHN $0B, triangle linear counter 0, SND_CHN $0F
    LDA #$0B                    ; 8C48
    STA SND_CHN                 ; 8C4A
    LDA #$00                    ; 8C4D
    STA TRI_LINEAR              ; 8C4F
    LDA #$0F                    ; 8C52
    STA SND_CHN                 ; 8C54
    RTS                         ; 8C57
    LDX $055D                   ; 8C58
    LDA #$30                    ; 8C5B
    STA SQ1_VOL,X               ; 8C5D
    JSR SoundRegisterDelay      ; 8C60
    LDA #$7F                    ; 8C63
    STA SQ1_SWEEP,X             ; 8C65
    JSR SoundRegisterDelay      ; 8C68
    LDA $0517                   ; 8C6B
    AND #$F9                    ; 8C6E
    STA $0517                   ; 8C70
    STX $058A                   ; 8C73
    LDA $0507,X                 ; 8C76
    BEQ B03C_8C81               ; 8C79
    .byte $AC,$5D,$05,$20,$1C,$81
B03C_8C81:
    LDX $0558                   ; 8C81
    RTS                         ; 8C84
    .byte $A9,$30,$8D,$0C,$40,$20,$AB,$8C,$60
SaveStreamPointer:
; stores the stream position + Y + 1 as the channel's stream pointer
    INY                         ; 8C8E
    TYA                         ; 8C8F
    CLC                         ; 8C90
    ADC $F0                     ; 8C91
    STA $0525,X                 ; 8C93
    LDA #$00                    ; 8C96
    ADC $F1                     ; 8C98
    STA $052B,X                 ; 8C9A
    RTS                         ; 8C9D
ReadStreamPointer:
; the next two stream bytes become the channel's stream pointer
    INY                         ; 8C9E
    LDA ($F0),Y                 ; 8C9F
    STA $0525,X                 ; 8CA1
    INY                         ; 8CA4
    LDA ($F0),Y                 ; 8CA5
    STA $052B,X                 ; 8CA7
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
    LDA $05CD                   ; 8CB9
    CMP #$FF                    ; 8CBC
    BEQ B03C_8CCC               ; 8CBE
    CMP #$FE                    ; 8CC0
    BEQ B03C_8CD0               ; 8CC2
    JSR StartSoundRequest       ; 8CC4
    LDA #$FF                    ; 8CC7
    STA $05CD                   ; 8CC9
B03C_8CCC:
    JSR UpdateSoundChannels     ; 8CCC
    RTS                         ; 8CCF
B03C_8CD0:
    LDA #$00                    ; 8CD0
    STA $0507                   ; 8CD2
    STA $0508                   ; 8CD5
    STA $0509                   ; 8CD8
    STA $050A                   ; 8CDB
    STA $050B                   ; 8CDE
    STA $050C                   ; 8CE1
    JSR SilenceAPU              ; 8CE4
    JSR UpdateSoundChannels     ; 8CE7
    LDA #$FF                    ; 8CEA
    STA $05CD                   ; 8CEC
    RTS                         ; 8CEF
StartSoundRequest:
; the sound request through a table to StartSound
    LDY $05CD                   ; 8CF0
    LDA B03C_90BD,Y             ; 8CF3
    JSR StartSound              ; 8CF6
    RTS                         ; 8CF9
    .byte $8D,$CB,$05,$A9,$3D,$20,$0C,$8D,$AD,$CB,$05,$20,$45,$80,$A8,$A9
    .byte $07,$60
B03C_8D0C:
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
    LDA $0FF5                   ; 8D1B
    BNE B03C_8D2D               ; 8D1E
    LDA VT_412C                 ; 8D20
    AND #$80                    ; 8D23
    BNE B03C_8D2C               ; 8D25
    LDA #$01                    ; 8D27
    STA $0FF5                   ; 8D29
B03C_8D2C:
    RTS                         ; 8D2C
B03C_8D2D:
    JSR CheckPowerButton        ; 8D2D
    JSR CheckIdlePowerOff       ; 8D30
    RTS                         ; 8D33
CheckPowerButton:
; on a change of $412C bit 7 (kept in $0FF0): on release, a hold of fewer than $0FF4 frames ($0FF1) would jump to $D584, otherwise writes $04 to $411C and clears the signature $0FFC-$0FFF; ProMain sets $0FF4 to 0, so the power-off path is always taken
    LDA $0FF0                   ; 8D34
    EOR VT_412C                 ; 8D37
    AND #$80                    ; 8D3A
    BEQ B03C_8D7C               ; 8D3C
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$29,$AD
    .byte $F1,$0F,$CD,$F4,$0F,$B0,$08,$A9,$00,$8D,$F5,$0F,$4C,$84,$D5,$A9
    .byte $04,$8D,$1C,$41,$A9,$00,$8D,$F5,$0F,$A9,$00,$8D,$FC,$0F,$8D,$FD
    .byte $0F,$8D,$FE,$0F,$8D,$FF,$0F,$60,$A9,$00,$8D,$F1,$0F,$60
B03C_8D7C:
    LDA $0FF0                   ; 8D7C
    BEQ B03C_8D8B               ; 8D7F
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
B03C_8D8B:
    RTS                         ; 8D8B
CheckIdlePowerOff:
; while $412C bit 7 is clear: idle counter $0FF2/$0FF3, reset by any held button ($36); past $0FF6/$0FF7 ($2A30 from ProMain) writes $04 to $411C and clears the signature
    LDA VT_412C                 ; 8D8C
    AND #$80                    ; 8D8F
    BNE B03C_8DDB               ; 8D91
    LDA $36                     ; 8D93
    BEQ B03C_8DA0               ; 8D95
    LDA #$00                    ; 8D97
    STA $0FF2                   ; 8D99
    STA $0FF3                   ; 8D9C
    RTS                         ; 8D9F
B03C_8DA0:
    LDA $0FF2                   ; 8DA0
    CLC                         ; 8DA3
    ADC #$01                    ; 8DA4
    STA $0FF2                   ; 8DA6
    LDA $0FF3                   ; 8DA9
    ADC #$00                    ; 8DAC
    STA $0FF3                   ; 8DAE
    LDA $0FF3                   ; 8DB1
    CMP $0FF7                   ; 8DB4
    BCC B03C_8DDB               ; 8DB7
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$18,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$F5,$0F,$A9,$00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D
    .byte $FF,$0F
B03C_8DDB:
    RTS                         ; 8DDB
B03C_8DDC:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B03C_8DE8:
    .byte $00,$04,$08,$0C,$00,$0C
B03C_8DEE:
    .byte $49,$82,$F5,$82,$09,$83,$5A,$83
B03C_8DF6:
    .byte $37,$8C,$37,$8C,$48,$8C,$85,$8C,$58,$8C,$37,$8C
B03C_8E02:
    .byte $34,$89,$5E,$89,$C4,$89,$94,$8B
B03C_8E0A:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B03C_8E22:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$A0,$90,$00,$05,$A0,$90,$00,$05,$A6,$90,$00,$05,$B3,$90
    .byte $00,$05,$B3,$90
B03C_8E66:
    .byte $C8,$8E,$CE,$8E,$D4,$8E,$DA,$8E,$E0,$8E,$E7,$8E,$ED,$8E,$F3,$8E
    .byte $F9,$8E,$00,$8F,$04,$8F,$0A,$8F,$10,$8F,$1A,$8F,$20,$8F,$26,$8F
    .byte $2B,$8F,$32,$8F,$39,$8F,$3F,$8F,$44,$8F,$4A,$8F,$51,$8F,$57,$8F
    .byte $5E,$8F,$64,$8F,$6D,$8F,$72,$8F,$79,$8F,$7F,$8F,$86,$8F,$8C,$8F
    .byte $92,$8F,$9B,$8F,$A3,$8F,$A9,$8F,$AE,$8F,$B4,$8F,$BB,$8F,$C2,$8F
    .byte $C8,$8F,$CF,$8F,$DE,$8F,$ED,$8F,$FC,$8F,$0B,$90,$10,$90,$11,$90
    .byte $21,$90,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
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
B03C_9030:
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
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B03C_90BD:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B03C_90ED:
    .incbin "baserom.bin", $0790ED, $0F13   ; 3% read by CPU
