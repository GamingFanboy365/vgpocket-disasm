; Smart Monkey -- bank $0EC, file $1D8000-$1D9FFF, CPU $8000-$9FFF
; code 2361 bytes, CPU data 297, graphics 0, untouched 7026
.segment "BANK_0EC"

    .byte $0C,$A9,$00,$86,$F2,$AA,$9D,$07,$05,$E8,$E0,$06,$90,$F8,$8D,$6A
    .byte $05,$A6,$F2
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
    STA $055E                   ; 8045
    CMP #$37                    ; 8048
    BCC B0EC_804F               ; 804A
    .byte $4C,$67,$85
B0EC_804F:
    CMP #$28                    ; 804F
    BCC B0EC_8056               ; 8051
    .byte $20,$01,$80
B0EC_8056:
    JMP B0EC_8059               ; 8056
B0EC_8059:
    STX $F4                     ; 8059
    STY $F5                     ; 805B
    LDA $055E                   ; 805D
    ASL A                       ; 8060
    TAY                         ; 8061
    LDA B0EC_90CC,Y             ; 8062
    STA $F8                     ; 8065
    INY                         ; 8067
    LDA B0EC_90CC,Y             ; 8068
    STA $F9                     ; 806B
    LDY #$00                    ; 806D
    LDA ($F8),Y                 ; 806F
    STA $FA                     ; 8071
B0EC_8073:
    INY                         ; 8073
    LDA ($F8),Y                 ; 8074
    TAX                         ; 8076
    LDA $055E                   ; 8077
    CMP $0507,X                 ; 807A
    BCS B0EC_8084               ; 807D
    INY                         ; 807F
    INY                         ; 8080
    JMP B0EC_80EA               ; 8081
B0EC_8084:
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
    BEQ B0EC_80CE               ; 80A0
    LDA #$F8                    ; 80A2
    STA $0555,X                 ; 80A4
    CPX #$05                    ; 80A7
    BEQ B0EC_80CE               ; 80A9
    LDA #$00                    ; 80AB
    STA $0572,X                 ; 80AD
    STA $056D,X                 ; 80B0
    STA $0586,X                 ; 80B3
    CPX #$04                    ; 80B6
    BEQ B0EC_80CE               ; 80B8
    .byte $9D,$8E,$05,$E0,$02,$F0,$0D,$9D,$B9,$05,$A9,$01,$9D,$AD,$05,$A9
    .byte $80,$9D,$BB,$05
B0EC_80CE:
    STY $F2                     ; 80CE
    LDY #$00                    ; 80D0
    LDA ($F6),Y                 ; 80D2
    INY                         ; 80D4
    CMP #$10                    ; 80D5
    BCC B0EC_80DE               ; 80D7
    .byte $E0,$04,$F0,$01,$88
B0EC_80DE:
    TYA                         ; 80DE
    STA $0513,X                 ; 80DF
    LDY $F2                     ; 80E2
    LDA $055E                   ; 80E4
    STA $0507,X                 ; 80E7
B0EC_80EA:
    DEC $FA                     ; 80EA
    BMI B0EC_80F1               ; 80EC
    JMP B0EC_8073               ; 80EE
B0EC_80F1:
    LDX $F4                     ; 80F1
    LDY $F5                     ; 80F3
    RTS                         ; 80F5
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$13,$80,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0,$00,$20,$1C,$81,$60,$A9,$30,$9D,$00
    .byte $40,$20,$AB,$8C,$D0,$12
RestoreChannelVolume:
; writes volume $30 if the channel is resting or muted ($0513,X & $41, $0569), else RefreshChannelVolume
    .byte $BD,$13,$05,$29,$41,$0D,$69,$05,$D0,$EC,$BD,$5B,$05,$20,$86,$82
    .byte $A2,$00,$BD,$A9,$05,$99,$02,$40,$20,$AB,$8C,$BD,$55,$05,$09,$08
    .byte $99,$03,$40,$4C,$AB,$8C,$AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70
    .byte $05,$CD,$6A,$05,$D0,$06,$A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD
    .byte $69,$05,$F0,$03,$20,$F6,$80
UpdateSoundChannels:
; loops X over six channels (register offset from $8DC7) and runs UpdateSoundChannel for each active one ($0507,X != 0)
    LDX #$00                    ; 8163
    LDY #$00                    ; 8165
B0EC_8167:
    STX $0558                   ; 8167
    STY $055D                   ; 816A
    LDA $0507,X                 ; 816D
    BEQ B0EC_8175               ; 8170
    JSR UpdateSoundChannel      ; 8172
B0EC_8175:
    INX                         ; 8175
    CPX #$06                    ; 8176
    BEQ B0EC_8181               ; 8178
    LDA B0EC_8DC7,X             ; 817A
    TAY                         ; 817D
    JMP B0EC_8167               ; 817E
B0EC_8181:
    RTS                         ; 8181
UpdateSoundChannel:
; counts down note length $0501,X; at zero reads the channel's data stream ($0525/$052B,X); else steps envelopes
    JSR B0EC_8D0C               ; 8182
    LDA $0569                   ; 8185
    BEQ B0EC_8191               ; 8188
    .byte $BD,$07,$05,$C9,$27,$D0,$F0
B0EC_8191:
    DEC $0501,X                 ; 8191
    BNE B0EC_81A8               ; 8194
    LDY #$00                    ; 8196
    LDA $0525,X                 ; 8198
    STA $F0                     ; 819B
    LDA $052B,X                 ; 819D
    STA $F1                     ; 81A0
    LDA $0513,X                 ; 81A2
    JMP B0EC_84A6               ; 81A5
B0EC_81A8:
    CPX #$02                    ; 81A8
    BEQ B0EC_821D               ; 81AA
    BCS B0EC_8181               ; 81AC
    .byte $BD,$13,$05,$29,$41,$D0,$CC,$BD,$BB,$05,$30,$24,$BD,$0D,$05,$85
    .byte $F2,$BD,$BB,$05,$29,$10,$F0,$05,$A5,$F2,$0A,$85,$F2,$BD,$01,$05
    .byte $38,$E5,$F2,$F0,$3A,$B0,$F9,$BD,$13,$05,$29,$06,$C9,$06,$F0,$0F
    .byte $BD,$72,$05,$29,$10,$F0,$08,$DE,$AD,$05,$D0,$03,$FE,$AD,$05,$DE
    .byte $99,$05,$D0,$1A,$FE,$99,$05,$20,$10,$83,$BD,$13,$05,$29,$06,$A8
    .byte $B9,$CD,$8D,$85,$F2,$C8,$B9,$CD,$8D,$85,$F3,$6C,$F2,$00,$60,$BD
    .byte $91,$05,$85,$FC,$BD,$94,$05,$85,$FD,$20,$32,$88,$4C,$D5,$81
B0EC_821D:
    INC $0564                   ; 821D
    LDA $0564                   ; 8220
    AND #$40                    ; 8223
    BNE B0EC_8248               ; 8225
    LDA $0564                   ; 8227
    AND #$0F                    ; 822A
    BNE B0EC_8248               ; 822C
    LDA $0561,X                 ; 822E
    BEQ B0EC_8248               ; 8231
    CMP #$80                    ; 8233
    BCS B0EC_8248               ; 8235
    LDA $0589                   ; 8237
    SEC                         ; 823A
    SBC #$40                    ; 823B
    BCC B0EC_8248               ; 823D
    STA $0589                   ; 823F
    STA TRI_LINEAR              ; 8242
    JSR ApuWriteDelay           ; 8245
B0EC_8248:
    RTS                         ; 8248
StepVolumeEnvelope:
; reads envelope table $8E45 (index $0597,X, position $059B,X) and writes the volume
    LDA $0597,X                 ; 8249
    ASL A                       ; 824C
    TAY                         ; 824D
    LDA B0EC_8E45,Y             ; 824E
    STA $F2                     ; 8251
    INY                         ; 8253
    LDA B0EC_8E45,Y             ; 8254
    STA $F3                     ; 8257
B0EC_8259:
    LDA $059B,X                 ; 8259
    TAY                         ; 825C
    LDA ($F2),Y                 ; 825D
    CMP #$FB                    ; 825F
    BCS B0EC_82BE               ; 8261
    CMP #$10                    ; 8263
    BCC B0EC_826E               ; 8265
    LSR A                       ; 8267
    LSR A                       ; 8268
    LSR A                       ; 8269
    LSR A                       ; 826A
    STA $0599,X                 ; 826B
B0EC_826E:
    INC $059B,X                 ; 826E
    LDA ($F2),Y                 ; 8271
    AND #$0F                    ; 8273
    BEQ SetChannelVolume        ; 8275
    SEC                         ; 8277
    SBC $05BF,X                 ; 8278
    BCC B0EC_8281               ; 827B
    BEQ B0EC_8281               ; 827D
    BNE SetChannelVolume        ; 827F
B0EC_8281:
    LDA #$01                    ; 8281
SetChannelVolume:
; stores A in the channel volume $055B,X, then RefreshChannelVolume
    STA $055B,X                 ; 8283
RefreshChannelVolume:
; volume $055B,X less $056D,X, ORed with duty $0567,X, written to $4000,X unless the channel is taken over
    ORA $055B,X                 ; 8286
    BEQ B0EC_8293               ; 8289
    SEC                         ; 828B
    SBC $056D,X                 ; 828C
    BCC B0EC_82B0               ; 828F
    BEQ B0EC_82B0               ; 8291
B0EC_8293:
    STA $F2                     ; 8293
    LDA $0572,X                 ; 8295
    AND #$20                    ; 8298
    BNE B0EC_82B4               ; 829A
    LDA $F2                     ; 829C
    ORA $0567,X                 ; 829E
B0EC_82A1:
    JSR GetChannelRegOffset     ; 82A1
    BCS B0EC_82AC               ; 82A4
    STA SQ1_VOL,X               ; 82A6
    JSR ApuWriteDelay           ; 82A9
B0EC_82AC:
    LDX $0558                   ; 82AC
    RTS                         ; 82AF
B0EC_82B0:
    LDA #$01                    ; 82B0
    BNE B0EC_8293               ; 82B2
B0EC_82B4:
    LDA $05B9,X                 ; 82B4
    AND #$F0                    ; 82B7
    ORA $F2                     ; 82B9
    JMP B0EC_82A1               ; 82BB
B0EC_82BE:
    CMP #$FE                    ; 82BE
    BEQ B0EC_82D0               ; 82C0
    BCS B0EC_8343               ; 82C2
    INC $059B,X                 ; 82C4
    LDA $059B,X                 ; 82C7
    STA $059F,X                 ; 82CA
    JMP B0EC_8259               ; 82CD
B0EC_82D0:
    INY                         ; 82D0
    INC $059D,X                 ; 82D1
    LDA ($F2),Y                 ; 82D4
    CMP $059D,X                 ; 82D6
    BNE B0EC_82EC               ; 82D9
    LDA #$00                    ; 82DB
    STA $059D,X                 ; 82DD
    STA $059F,X                 ; 82E0
    INC $059B,X                 ; 82E3
    INC $059B,X                 ; 82E6
    JMP B0EC_8259               ; 82E9
B0EC_82EC:
    LDA $059F,X                 ; 82EC
    STA $059B,X                 ; 82EF
    JMP B0EC_8259               ; 82F2
    .byte $DE,$9B,$05,$30,$49,$DE,$5B,$05,$30,$06,$BD,$5B,$05,$4C,$83,$82
    .byte $FE,$5B,$05,$60,$BD,$13,$05,$29,$02,$D0,$4A,$BD,$13,$05,$29,$06
    .byte $C9,$06,$F0,$34,$BD,$01,$05,$DD,$A1,$05,$B0,$2C,$BD,$13,$05,$09
    .byte $06,$9D,$13,$05,$BD,$B9,$05,$29,$0C,$D0,$1E,$4C,$33,$83,$BD,$B9
    .byte $05,$29,$02,$F0,$08,$BD,$72,$05,$09,$20,$9D,$72,$05,$60
B0EC_8343:
    LDA $0513,X                 ; 8343
    ORA #$04                    ; 8346
    AND #$FD                    ; 8348
    STA $0513,X                 ; 834A
    RTS                         ; 834D
    .byte $4A,$4A,$85,$F2,$20,$33,$83,$A5,$F2,$4C,$83,$82,$BD,$BB,$05,$30
    .byte $2A,$84,$F2,$BD,$BB,$05,$29,$0F,$85,$F4,$BD,$BD,$05,$38,$E9,$01
    .byte $29,$03,$38,$E5,$F4,$29,$03,$E0,$01,$D0,$02,$09,$04,$A8,$B9,$C1
    .byte $05,$85,$FC,$B9,$C9,$05,$85,$FD,$20,$05,$88,$BD,$B9,$05,$29,$0C
    .byte $D0,$BD,$BD,$97,$05,$30,$25,$BD,$9B,$05,$30,$20,$DE,$A7,$05,$F0
    .byte $03,$4C,$49,$82,$FE,$BF,$05,$BD,$BF,$05,$C9,$10,$90,$05,$A9,$0F
    .byte $9D,$BF,$05,$BD,$A5,$05,$9D,$A7,$05,$4C,$49,$82,$DE,$A7,$05,$D0
    .byte $8E,$BD,$A5,$05,$9D,$A7,$05,$DE,$5B,$05,$30,$09,$A9,$01,$DD,$5B
    .byte $05,$F0,$02,$B0,$06,$BD,$5B,$05,$4C,$86,$82,$FE,$5B,$05,$60
UpdatePitchEnvelope:
; pitch envelope $05B1,X (table $8E45) at step $05B3,X, scaled by $05AF,X, added to or subtracted from the period $0591/$0594
    LDA $05B1,X                 ; 83DD
    ASL A                       ; 83E0
    TAY                         ; 83E1
    LDA B0EC_8E45,Y             ; 83E2
    STA $F2                     ; 83E5
    INY                         ; 83E7
    LDA B0EC_8E45,Y             ; 83E8
    STA $F3                     ; 83EB
    LDA $05B3,X                 ; 83ED
    TAY                         ; 83F0
    LDA ($F2),Y                 ; 83F1
    CMP #$FB                    ; 83F3
    BCS B0EC_8469               ; 83F5
    CMP #$10                    ; 83F7
    BCC B0EC_8402               ; 83F9
    LSR A                       ; 83FB
    LSR A                       ; 83FC
    LSR A                       ; 83FD
    LSR A                       ; 83FE
    STA $05AD,X                 ; 83FF
B0EC_8402:
    INC $05B3,X                 ; 8402
    LDA ($F2),Y                 ; 8405
    AND #$0F                    ; 8407
    STA $F2                     ; 8409
    CMP #$08                    ; 840B
    BCS B0EC_8416               ; 840D
    JSR ScalePitchStep          ; 840F
    JSR AddPitchStep            ; 8412
    RTS                         ; 8415
B0EC_8416:
    LDA #$10                    ; 8416
    SEC                         ; 8418
    SBC $F2                     ; 8419
    STA $F2                     ; 841B
    JSR ScalePitchStep          ; 841D
    JSR SubtractPitchStep       ; 8420
    RTS                         ; 8423
ScalePitchStep:
; $F2 = $F2 times $05AF,X
    LDA $05AF,X                 ; 8424
    TAX                         ; 8427
    LDA $F2                     ; 8428
B0EC_842A:
    DEX                         ; 842A
    BEQ B0EC_8433               ; 842B
    CLC                         ; 842D
    ADC $F2                     ; 842E
    JMP B0EC_842A               ; 8430
B0EC_8433:
    LDX $0558                   ; 8433
    STA $F2                     ; 8436
    RTS                         ; 8438
AddPitchStep:
; $FC/$FD = period $0591/$0594,X + A
    CLC                         ; 8439
    ADC $0591,X                 ; 843A
    STA $FC                     ; 843D
    BCC B0EC_8449               ; 843F
    LDA $0594,X                 ; 8441
    STA $FD                     ; 8444
    INC $FD                     ; 8446
    RTS                         ; 8448
B0EC_8449:
    LDA $0594,X                 ; 8449
    STA $FD                     ; 844C
    RTS                         ; 844E
SubtractPitchStep:
; $FC/$FD = period $0591/$0594,X - $F2
    LDA $0591,X                 ; 844F
    SEC                         ; 8452
    SBC $F2                     ; 8453
    BCS B0EC_8461               ; 8455
    STA $FC                     ; 8457
    LDA $0594,X                 ; 8459
    STA $FD                     ; 845C
    DEC $FD                     ; 845E
    RTS                         ; 8460
B0EC_8461:
    STA $FC                     ; 8461
    LDA $0594,X                 ; 8463
    STA $FD                     ; 8466
    RTS                         ; 8468
B0EC_8469:
    CMP #$FE                    ; 8469
    BEQ B0EC_847B               ; 846B
    BCS B0EC_84A0               ; 846D
    INC $05B3,X                 ; 846F
    LDA $05B3,X                 ; 8472
    STA $05B5,X                 ; 8475
    JMP UpdatePitchEnvelope     ; 8478
B0EC_847B:
    INY                         ; 847B
    INC $05B7,X                 ; 847C
    LDA ($F2),Y                 ; 847F
    CMP $05B7,X                 ; 8481
    BNE B0EC_8497               ; 8484
    LDA #$00                    ; 8486
    STA $05B7,X                 ; 8488
    STA $05B5,X                 ; 848B
    INC $05B3,X                 ; 848E
    INC $05B3,X                 ; 8491
    JMP UpdatePitchEnvelope     ; 8494
B0EC_8497:
    LDA $05B5,X                 ; 8497
    STA $05B3,X                 ; 849A
    JMP UpdatePitchEnvelope     ; 849D
B0EC_84A0:
    LDA #$FF                    ; 84A0
    STA $05AD,X                 ; 84A2
    RTS                         ; 84A5
B0EC_84A6:
    LSR A                       ; 84A6
    BCC B0EC_84AC               ; 84A7
    JMP B0EC_8598               ; 84A9
B0EC_84AC:
    LDA $0558                   ; 84AC
    CMP #$03                    ; 84AF
    BEQ B0EC_84D9               ; 84B1
    LDA ($F0),Y                 ; 84B3
    AND #$F0                    ; 84B5
    CMP #$C0                    ; 84B7
    BCS B0EC_84BE               ; 84B9
    JMP B0EC_872C               ; 84BB
B0EC_84BE:
    AND #$30                    ; 84BE
    LSR A                       ; 84C0
    LSR A                       ; 84C1
    LSR A                       ; 84C2
    TAX                         ; 84C3
    LDA B0EC_8DE1,X             ; 84C4
    STA $F2                     ; 84C7
    INX                         ; 84C9
    LDA B0EC_8DE1,X             ; 84CA
    STA $F3                     ; 84CD
    LDX $0558                   ; 84CF
    LDA ($F0),Y                 ; 84D2
    AND #$0F                    ; 84D4
    JMP ($00F2)                 ; 84D6
B0EC_84D9:
    LDA ($F0),Y                 ; 84D9
    AND #$F0                    ; 84DB
    CMP #$F0                    ; 84DD
    BNE B0EC_84EF               ; 84DF
    LDA ($F0),Y                 ; 84E1
    AND #$0F                    ; 84E3
    CMP #$0B                    ; 84E5
    BCS B0EC_84EC               ; 84E7
    JMP SetNoteLengthFromStream ; 84E9
B0EC_84EC:
    JMP B0EC_8B94               ; 84EC
B0EC_84EF:
    CMP #$E0                    ; 84EF
    BEQ B0EC_8535               ; 84F1
    CMP #$D0                    ; 84F3
    BEQ B0EC_84FA               ; 84F5
    JMP SetNoteLengthFromStream ; 84F7
B0EC_84FA:
    LDA ($F0),Y                 ; 84FA
    AND #$0F                    ; 84FC
    STA $050D,X                 ; 84FE
    LDA $0513,X                 ; 8501
    AND #$7F                    ; 8504
    STA $0513,X                 ; 8506
    INY                         ; 8509
    JMP B0EC_84D9               ; 850A
B0EC_850D:
    LDA ($F0),Y                 ; 850D
    LSR A                       ; 850F
    .byte $4A,$4A,$4A,$C9,$0F,$D0,$06,$A9,$0F,$8D,$15,$40,$60,$C9,$0C,$D0
    .byte $01,$60,$AA,$AD,$16,$05,$30,$38,$BD,$BB,$8D,$AE,$58,$05,$C9,$37
    .byte $B0,$35,$4C,$FA,$8C
B0EC_8535:
    LDA $0513,X                 ; 8535
    ORA #$80                    ; 8538
    STA $0513,X                 ; 853A
    LDA ($F0),Y                 ; 853D
    AND #$0F                    ; 853F
    CMP #$04                    ; 8541
    BNE B0EC_854E               ; 8543
    LDA #$03                    ; 8545
    STA $0584                   ; 8547
B0EC_854A:
    INY                         ; 854A
    JMP B0EC_84D9               ; 854B
B0EC_854E:
    CMP #$03                    ; 854E
    BNE B0EC_8557               ; 8550
    LDA #$0F                    ; 8552
    STA $0584                   ; 8554
B0EC_8557:
    BNE B0EC_854A               ; 8557
    LDA #$1B                    ; 8559
    STA $0584                   ; 855B
    BNE B0EC_854A               ; 855E
    TXA                         ; 8560
    CLC                         ; 8561
    ADC $0584                   ; 8562
    BNE B0EC_8570               ; 8565
    SEC                         ; 8567
    SBC #$35                    ; 8568
    STA $055E                   ; 856A
    LDA $055E                   ; 856D
B0EC_8570:
    ASL A                       ; 8570
    ASL A                       ; 8571
    TAX                         ; 8572
    LDA #$0F                    ; 8573
    STA SND_CHN                 ; 8575
    LDA B0EC_900F,X             ; 8578
    STA DMC_FREQ                ; 857B
    LDA B0EC_9010,X             ; 857E
    STA DMC_RAW                 ; 8581
    LDA B0EC_9011,X             ; 8584
    STA DMC_START               ; 8587
    LDA B0EC_9012,X             ; 858A
    STA DMC_LEN                 ; 858D
    LDA #$1F                    ; 8590
    STA SND_CHN                 ; 8592
    LDX #$03                    ; 8595
    RTS                         ; 8597
B0EC_8598:
    LDA ($F0),Y                 ; 8598
    CMP #$E6                    ; 859A
    BCS B0EC_85A1               ; 859C
    JMP B0EC_85B6               ; 859E
B0EC_85A1:
    CMP #$F0                    ; 85A1
    BCC B0EC_85B2               ; 85A3
    AND #$0F                    ; 85A5
    CMP #$0B                    ; 85A7
    BCC B0EC_85AE               ; 85A9
    JMP B0EC_8B94               ; 85AB
B0EC_85AE:
    LDA ($F0),Y                 ; 85AE
    BNE B0EC_85B6               ; 85B0
B0EC_85B2:
    CPX #$05                    ; 85B2
    BEQ B0EC_85B6               ; 85B4
B0EC_85B6:
    AND #$F0                    ; 85B6
    CMP #$00                    ; 85B8
    BNE B0EC_862F               ; 85BA
    LDA ($F0),Y                 ; 85BC
    AND #$0F                    ; 85BE
    BNE B0EC_85C5               ; 85C0
    JMP B0EC_862F               ; 85C2
B0EC_85C5:
    STA $050D,X                 ; 85C5
    LDA $0513,X                 ; 85C8
    AND #$F9                    ; 85CB
    STA $0513,X                 ; 85CD
    INY                         ; 85D0
    LDA ($F0),Y                 ; 85D1
    CPX #$02                    ; 85D3
    BEQ B0EC_861D               ; 85D5
    CPX #$05                    ; 85D7
    BNE B0EC_85E3               ; 85D9
    LDA #$30                    ; 85DB
    STA $0567,X                 ; 85DD
    JMP B0EC_8627               ; 85E0
B0EC_85E3:
    STA $0567,X                 ; 85E3
    INY                         ; 85E6
    LDA ($F0),Y                 ; 85E7
    CMP #$88                    ; 85E9
    BEQ B0EC_8610               ; 85EB
    LDA $0513,X                 ; 85ED
    ORA #$80                    ; 85F0
    STA $0513,X                 ; 85F2
    LDA ($F0),Y                 ; 85F5
B0EC_85F7:
    CPX #$04                    ; 85F7
    BNE B0EC_85FE               ; 85F9
    STA $057A                   ; 85FB
B0EC_85FE:
    JSR GetChannelRegOffset     ; 85FE
    BCS B0EC_8609               ; 8601
    STA SQ1_SWEEP,X             ; 8603
    JSR ApuWriteDelay           ; 8606
B0EC_8609:
    LDX $0558                   ; 8609
    INY                         ; 860C
B0EC_860D:
    JMP B0EC_8598               ; 860D
B0EC_8610:
    LDA $0513,X                 ; 8610
    AND #$7F                    ; 8613
    STA $0513,X                 ; 8615
    LDA #$7F                    ; 8618
    JMP B0EC_85F7               ; 861A
B0EC_861D:
    STA TRI_LINEAR              ; 861D
    JSR ApuWriteDelay           ; 8620
    INY                         ; 8623
    JMP B0EC_8598               ; 8624
B0EC_8627:
    CMP #$00                    ; 8627
    BNE B0EC_860D               ; 8629
    .byte $C8,$4C,$98,$85
B0EC_862F:
    CPX #$05                    ; 862F
    BNE B0EC_863A               ; 8631
    LDA ($F0),Y                 ; 8633
    CMP #$10                    ; 8635
    BNE B0EC_863A               ; 8637
    .byte $C8
B0EC_863A:
    LDA $050D,X                 ; 863A
    STA $0501,X                 ; 863D
    LDA ($F0),Y                 ; 8640
    CPX #$02                    ; 8642
    BEQ B0EC_8669               ; 8644
    LSR A                       ; 8646
    LSR A                       ; 8647
    LSR A                       ; 8648
    LSR A                       ; 8649
    STA $0561,X                 ; 864A
    CPX #$05                    ; 864D
    BEQ B0EC_865B               ; 864F
    LDA $0567,X                 ; 8651
    AND #$10                    ; 8654
    BEQ B0EC_8685               ; 8656
    LDA $0561,X                 ; 8658
B0EC_865B:
    ORA $0567,X                 ; 865B
B0EC_865E:
    JSR GetChannelRegOffset     ; 865E
    BCS B0EC_8669               ; 8661
    STA SQ1_VOL,X               ; 8663
    JSR ApuWriteDelay           ; 8666
B0EC_8669:
    LDX $0558                   ; 8669
    LDA ($F0),Y                 ; 866C
    AND #$0F                    ; 866E
    CPX #$05                    ; 8670
    BEQ B0EC_867D               ; 8672
    STA $FD                     ; 8674
    LDA ($F0),Y                 ; 8676
    BEQ B0EC_867D               ; 8678
    INY                         ; 867A
    LDA ($F0),Y                 ; 867B
B0EC_867D:
    STA $FC                     ; 867D
    JSR WriteChannelPeriod      ; 867F
    JMP AdvanceChannelPointer   ; 8682
B0EC_8685:
    LDA $0567,X                 ; 8685
    JMP B0EC_865E               ; 8688
B0EC_868B:
    LDA ($F0),Y                 ; 868B
    AND #$0F                    ; 868D
    TAX                         ; 868F
    INX                         ; 8690
    LDA #$00                    ; 8691
    STA $0564                   ; 8693
    LDA $0563                   ; 8696
    STA $F2                     ; 8699
    BEQ B0EC_86B4               ; 869B
    CMP #$80                    ; 869D
    BCS B0EC_86CB               ; 869F
    INC $F2                     ; 86A1
    LDA $F2                     ; 86A3
B0EC_86A5:
    DEX                         ; 86A5
    BEQ B0EC_86B0               ; 86A6
    CLC                         ; 86A8
    ADC $F2                     ; 86A9
    BCS B0EC_86B4               ; 86AB
    JMP B0EC_86A5               ; 86AD
B0EC_86B0:
    CMP #$80                    ; 86B0
    BCC B0EC_86B6               ; 86B2
B0EC_86B4:
    LDA #$90                    ; 86B4
B0EC_86B6:
    STA TRI_LINEAR              ; 86B6
    JSR ApuWriteDelay           ; 86B9
    STA $0589                   ; 86BC
    LDX $0558                   ; 86BF
    LDA $0572,X                 ; 86C2
    BPL B0EC_86C8               ; 86C5
    RTS                         ; 86C7
B0EC_86C8:
    JMP B0EC_8769               ; 86C8
B0EC_86CB:
    SEC                         ; 86CB
    SBC #$80                    ; 86CC
    JMP B0EC_86B6               ; 86CE
B0EC_86D1:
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
    JMP B0EC_8769               ; 86F6
SelectNoteVolumeFlags:
; at a note start: channel flag $0572 bit 5 (RefreshChannelVolume then takes the high nibble of $05B9 instead of $0567) = bit 0 of $05B9
    LDA $0572,X                 ; 86F9
    AND #$DF                    ; 86FC
    STA $0572,X                 ; 86FE
    LDA $05B9,X                 ; 8701
    LSR A                       ; 8704
    .byte $90,$08,$BD,$72,$05,$09,$20,$9D,$72,$05,$60
B0EC_8710:
    AND #$7F                    ; 8710
    STA $F4                     ; 8712
    TXA                         ; 8714
    SEC                         ; 8715
    SBC $F4                     ; 8716
    BCS B0EC_8782               ; 8718
    SEC                         ; 871A
    SBC #$E8                    ; 871B
    TAX                         ; 871D
    LDA B0EC_8DE9,X             ; 871E
    STA $FC                     ; 8721
    INX                         ; 8723
    LDA B0EC_8DE9,X             ; 8724
    STA $FD                     ; 8727
    JMP B0EC_878E               ; 8729
B0EC_872C:
    JSR SetNoteLengthFromStream ; 872C
    CPX #$02                    ; 872F
    BNE B0EC_8736               ; 8731
    JMP B0EC_868B               ; 8733
B0EC_8736:
    JSR SelectNoteVolumeFlags   ; 8736
    LDA $0597,X                 ; 8739
    BMI B0EC_86D1               ; 873C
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
B0EC_8769:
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
    BEQ B0EC_8783               ; 8779
    BMI B0EC_8710               ; 877B
    TXA                         ; 877D
    CLC                         ; 877E
    ADC $058E,Y                 ; 877F
B0EC_8782:
    TAX                         ; 8782
B0EC_8783:
    LDA B0EC_8E01,X             ; 8783
    STA $FC                     ; 8786
    INX                         ; 8788
    LDA B0EC_8E01,X             ; 8789
    STA $FD                     ; 878C
B0EC_878E:
    PLA                         ; 878E
    TAY                         ; 878F
    LDX $0558                   ; 8790
    LDA $058B,X                 ; 8793
    TAX                         ; 8796
B0EC_8797:
    CPX #$05                    ; 8797
    BEQ B0EC_87A2               ; 8799
    LSR $FD                     ; 879B
    ROR $FC                     ; 879D
    INX                         ; 879F
    BNE B0EC_8797               ; 87A0
B0EC_87A2:
    LDX $0558                   ; 87A2
    LDA $FC                     ; 87A5
    STA $0591,X                 ; 87A7
    LDA $FD                     ; 87AA
    STA $0594,X                 ; 87AC
    CPX #$02                    ; 87AF
    BEQ B0EC_87CE               ; 87B1
    LDA $05BB,X                 ; 87B3
    BMI B0EC_87BB               ; 87B6
    JSR StorePeriodHistory      ; 87B8
B0EC_87BB:
    LDA $0572,X                 ; 87BB
    AND #$10                    ; 87BE
    BEQ B0EC_87CE               ; 87C0
    LDA $05AB,X                 ; 87C2
    BNE B0EC_87CE               ; 87C5
    TYA                         ; 87C7
    PHA                         ; 87C8
    JSR UpdatePitchEnvelope     ; 87C9
    PLA                         ; 87CC
    TAY                         ; 87CD
B0EC_87CE:
    JSR WriteChannelPeriod      ; 87CE
    JMP AdvanceChannelPointer   ; 87D1
WriteChannelPeriod:
; writes the period in $FC/$FD to $4002/$4003 of the channel (via GetChannelRegOffset)
    CPX #$05                    ; 87D4
    BEQ B0EC_8805               ; 87D6
    JSR ApplyPeriodOffset       ; 87D8
    CPX #$02                    ; 87DB
    BEQ B0EC_8805               ; 87DD
    LDA $0572,X                 ; 87DF
    AND #$10                    ; 87E2
    BEQ B0EC_87EE               ; 87E4
    .byte $BD,$AD,$05,$C9,$FF,$D0,$01,$60
B0EC_87EE:
    LDA $FD                     ; 87EE
    CMP $0555,X                 ; 87F0
    BNE B0EC_8807               ; 87F3
    LDA $0513,X                 ; 87F5
    AND #$81                    ; 87F8
    CMP #$81                    ; 87FA
    BEQ B0EC_8805               ; 87FC
    LDA $0567,X                 ; 87FE
    AND #$10                    ; 8801
    BNE B0EC_8817               ; 8803
B0EC_8805:
    LDA $FD                     ; 8805
B0EC_8807:
    STA $0555,X                 ; 8807
    ORA #$08                    ; 880A
    JSR GetChannelRegOffset     ; 880C
    BCS B0EC_8817               ; 880F
    STA SQ1_HI,X                ; 8811
    JSR ApuWriteDelay           ; 8814
B0EC_8817:
    LDA $FC                     ; 8817
    LDX $0558                   ; 8819
    CPX #$02                    ; 881C
    BCS B0EC_8823               ; 881E
    .byte $9D,$A9,$05
B0EC_8823:
    JSR GetChannelRegOffset     ; 8823
    BCS B0EC_882E               ; 8826
    STA SQ1_LO,X                ; 8828
    JSR ApuWriteDelay           ; 882B
B0EC_882E:
    LDX $0558                   ; 882E
    RTS                         ; 8831
StorePeriodHistory:
; $FC/$FD into a 4-entry ring at $05C1/$05C9 (index $05BD,X; channel 1 uses the second half)
    STY $F2                     ; 8832
    LDA $05BD,X                 ; 8834
    CPX #$01                    ; 8837
    BNE B0EC_883D               ; 8839
    ORA #$04                    ; 883B
B0EC_883D:
    TAY                         ; 883D
    LDA $FD                     ; 883E
    STA $05C9,Y                 ; 8840
    LDA $FC                     ; 8843
    STA $05C1,Y                 ; 8845
    LDA $05BB,X                 ; 8848
    AND #$40                    ; 884B
    BEQ B0EC_886A               ; 884D
    LDA $05BB,X                 ; 884F
    AND #$BF                    ; 8852
    STA $05BB,X                 ; 8854
    LDA #$03                    ; 8857
    STA $F4                     ; 8859
B0EC_885B:
    INY                         ; 885B
    LDA $FD                     ; 885C
    STA $05C9,Y                 ; 885E
    LDA $FC                     ; 8861
    STA $05C1,Y                 ; 8863
    DEC $F4                     ; 8866
    BNE B0EC_885B               ; 8868
B0EC_886A:
    LDY $F2                     ; 886A
    INC $05BD,X                 ; 886C
    LDA $05BD,X                 ; 886F
    AND #$03                    ; 8872
    STA $05BD,X                 ; 8874
    RTS                         ; 8877
ApplyPeriodOffset:
; adds the channel's pitch offset $0586,X to the period in $FC/$FD
    LDA $0586,X                 ; 8878
    STA $F2                     ; 887B
    BEQ B0EC_8890               ; 887D
    .byte $10,$10,$29,$7F,$85,$F2,$A5,$FC,$18,$65,$F2,$85,$FC,$90,$02,$E6
    .byte $FD
B0EC_8890:
    RTS                         ; 8890
    .byte $A5,$FC,$38,$E5,$F2,$85,$FC,$B0,$02,$C6,$FD,$60
B0EC_889D:
    JSR AdvanceChannelPointer   ; 889D
    DEY                         ; 88A0
    JMP B0EC_850D               ; 88A1
SetNoteLengthFromStream:
; low nibble of the data byte at ($F0),Y, then SetNoteLength
    LDA ($F0),Y                 ; 88A4
    AND #$0F                    ; 88A6
SetNoteLength:
; note length $0501,X = A times the channel tempo $050D,X; sets the release point $05A1,X
    STA $F2                     ; 88A8
    BEQ B0EC_88B9               ; 88AA
    LDA $050D,X                 ; 88AC
B0EC_88AF:
    CLC                         ; 88AF
    ADC $050D,X                 ; 88B0
    DEC $F2                     ; 88B3
    BNE B0EC_88AF               ; 88B5
    BEQ B0EC_88BC               ; 88B7
B0EC_88B9:
    LDA $050D,X                 ; 88B9
B0EC_88BC:
    STA $0501,X                 ; 88BC
    CPX #$02                    ; 88BF
    BCS B0EC_88DE               ; 88C1
    LDA $0572,X                 ; 88C3
    AND #$10                    ; 88C6
    BEQ B0EC_88DE               ; 88C8
    LDA $05AB,X                 ; 88CA
    STA $05AD,X                 ; 88CD
    INC $05AD,X                 ; 88D0
    LDA #$00                    ; 88D3
    STA $05B3,X                 ; 88D5
    STA $05B7,X                 ; 88D8
    STA $05B5,X                 ; 88DB
B0EC_88DE:
    CPX #$02                    ; 88DE
    BEQ B0EC_88F4               ; 88E0
    CPX #$03                    ; 88E2
    BEQ B0EC_889D               ; 88E4
    LDA $05A3,X                 ; 88E6
    JSR ScaleNoteLength         ; 88E9
    STA $05A1,X                 ; 88EC
    LDA #$01                    ; 88EF
    STA $05A7,X                 ; 88F1
B0EC_88F4:
    RTS                         ; 88F4
ScaleNoteLength:
; ($0501,X * (A & $0F)) / 16 into A
    AND #$0F                    ; 88F5
    STA $F2                     ; 88F7
    LDA #$00                    ; 88F9
    STA $F4                     ; 88FB
    STA $F5                     ; 88FD
B0EC_88FF:
    DEC $F2                     ; 88FF
    BMI B0EC_8911               ; 8901
    CLC                         ; 8903
    LDA $0501,X                 ; 8904
    ADC $F4                     ; 8907
    STA $F4                     ; 8909
    BCC B0EC_88FF               ; 890B
    INC $F5                     ; 890D
    BNE B0EC_88FF               ; 890F
B0EC_8911:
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
GetChannelRegOffset:
; X = APU register offset of channel X (table $8DC7); carry set if channel 0 is overridden ($050B != 0)
    PHA                         ; 8920
    CPX #$00                    ; 8921
    BEQ B0EC_892C               ; 8923
B0EC_8925:
    CLC                         ; 8925
B0EC_8926:
    LDA B0EC_8DC7,X             ; 8926
    TAX                         ; 8929
    PLA                         ; 892A
    RTS                         ; 892B
B0EC_892C:
    LDA $050B                   ; 892C
    BEQ B0EC_8925               ; 892F
    SEC                         ; 8931
    BNE B0EC_8926               ; 8932
    JSR SetNoteLength           ; 8934
    LDA #$00                    ; 8937
    CPX #$02                    ; 8939
    BNE B0EC_8943               ; 893B
    JSR SilenceTriangle         ; 893D
    JMP B0EC_8950               ; 8940
B0EC_8943:
    LDA #$30                    ; 8943
    JSR GetChannelRegOffset     ; 8945
    BCS B0EC_8950               ; 8948
    STA SQ1_VOL,X               ; 894A
    JSR ApuWriteDelay           ; 894D
B0EC_8950:
    LDX $0558                   ; 8950
    LDA $0513,X                 ; 8953
    ORA #$40                    ; 8956
    STA $0513,X                 ; 8958
    JMP AdvanceChannelPointer   ; 895B
    .byte $9D,$0D,$05,$C8,$B1,$F0,$E0,$02,$F0,$55,$29,$F0,$9D,$67,$05,$B1
    .byte $F0,$29,$0F,$9D,$61,$05,$C8,$B1,$F0,$29,$40,$D0,$05,$B1,$F0,$4C
    .byte $8C,$89,$BD,$72,$05,$09,$80,$9D,$72,$05,$B1,$F0,$29,$BF,$9D,$97
    .byte $05,$10,$04,$A9,$00,$F0,$03,$BD,$61,$05,$9D,$6D,$05,$C8,$B1,$F0
    .byte $29,$0F,$9D,$A3,$05,$B1,$F0,$4A,$4A,$4A,$4A,$9D,$A5,$05,$BD,$A5
    .byte $05,$D0,$05,$A9,$01,$9D,$A5,$05,$9D,$A7,$05,$C8,$4C,$AC,$84,$8D
    .byte $63,$05,$C8,$4C,$AC,$84,$85,$F2,$BD,$72,$05,$29,$7F,$9D,$72,$05
    .byte $A5,$F2,$C9,$06,$B0,$07,$9D,$8B,$05,$C8,$4C,$AC,$84,$29,$0F,$38
    .byte $E9,$06,$0A,$AA,$BD,$F3,$89,$85,$F2,$E8,$BD,$F3,$89,$85,$F3,$AE
    .byte $58,$05,$6C,$F2,$00,$07,$8A,$1E,$8A,$30,$8A,$34,$8A,$66,$8A,$79
    .byte $8A,$C9,$8A,$F9,$8A,$06,$8B,$F9,$8A,$C8,$B1,$F0,$9D,$0D,$05,$BD
    .byte $72,$05,$10,$08,$BD,$0D,$05,$29,$0F,$9D,$0D,$05,$C8,$4C,$AC,$84
    .byte $C8,$B1,$F0,$9D,$97,$05,$BD,$72,$05,$29,$7F,$9D,$72,$05,$C8,$4C
    .byte $AC,$84,$C8,$4C,$9C,$89,$C8,$B1,$F0,$F0,$15,$29,$0F,$F0,$21,$B1
    .byte $F0,$9D,$B9,$05,$BD,$72,$05,$09,$20,$9D,$72,$05,$C8,$4C,$AC,$84
    .byte $BD,$72,$05,$29,$DF,$9D,$72,$05,$A9,$00,$9D,$B9,$05,$4C,$4A,$8A
    .byte $B1,$F0,$9D,$67,$05,$4C,$4A,$8A,$C8,$B1,$F0,$30,$08,$0A,$9D,$8E
    .byte $05,$C8,$4C,$AC,$84,$0A,$09,$80,$4C,$6C,$8A,$C8,$B1,$F0,$F0,$3F
    .byte $38,$E9,$50,$9D,$B1,$05,$BD,$72,$05,$09,$10,$9D,$72,$05,$C8,$B1
    .byte $F0,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16,$85,$F2,$C6,$F2,$F0
    .byte $0D,$BD,$0D,$05,$18,$7D,$0D,$05,$C6,$F2,$D0,$F9,$F0,$03,$BD,$0D
    .byte $05,$9D,$AB,$05,$B1,$F0,$29,$0F,$9D,$AF,$05,$C8,$4C,$AC,$84,$BD
    .byte $72,$05,$29,$EF,$9D,$72,$05,$C8,$4C,$AC,$84,$C8,$BD,$72,$05,$10
    .byte $08,$B1,$F0,$29,$0F,$F0,$1D,$D0,$04,$B1,$F0,$F0,$17,$C9,$04,$90
    .byte $05,$38,$E9,$03,$09,$10,$09,$40,$9D,$BB,$05,$A9,$00,$9D,$BD,$05
    .byte $C8,$4C,$AC,$84,$A9,$80,$9D,$BB,$05,$D0,$F5,$C8,$B1,$F0,$9D,$86
    .byte $05,$BD,$13,$05,$C8,$4C,$AC,$84,$C8,$B1,$F0,$8D,$6A,$05,$A9,$00
    .byte $8D,$70,$05,$C8,$4C,$AC,$84
B0EC_8B15:
    LDA $0531,X                 ; 8B15
    STA $0525,X                 ; 8B18
    LDA $0537,X                 ; 8B1B
    STA $052B,X                 ; 8B1E
    JMP B0EC_8B57               ; 8B21
B0EC_8B24:
    INY                         ; 8B24
    LDA ($F0),Y                 ; 8B25
    CMP #$FF                    ; 8B27
    BNE B0EC_8B4D               ; 8B29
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
B0EC_8B41:
    LDA $0513,X                 ; 8B41
    LSR A                       ; 8B44
    BCS B0EC_8B4A               ; 8B45
    JMP B0EC_84AC               ; 8B47
B0EC_8B4A:
    JMP B0EC_8598               ; 8B4A
B0EC_8B4D:
    INC $0519,X                 ; 8B4D
    CMP $0519,X                 ; 8B50
    BEQ B0EC_8B65               ; 8B53
    BCS B0EC_8B15               ; 8B55
B0EC_8B57:
    LDY #$00                    ; 8B57
    LDA $0525,X                 ; 8B59
    STA $F0                     ; 8B5C
    LDA $052B,X                 ; 8B5E
    STA $F1                     ; 8B61
    BNE B0EC_8B41               ; 8B63
B0EC_8B65:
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
    BCS B0EC_8B89               ; 8B84
    JMP B0EC_84AC               ; 8B86
B0EC_8B89:
    LDA $0513,X                 ; 8B89
    AND #$FB                    ; 8B8C
    STA $0513,X                 ; 8B8E
    JMP B0EC_8598               ; 8B91
B0EC_8B94:
    CMP #$0E                    ; 8B94
    BEQ B0EC_8B24               ; 8B96
    BCC B0EC_8B9D               ; 8B98
    JMP B0EC_8C19               ; 8B9A
B0EC_8B9D:
    CMP #$0D                    ; 8B9D
    BEQ B0EC_8BDA               ; 8B9F
    CMP #$0C                    ; 8BA1
    BEQ B0EC_8BCE               ; 8BA3
    CMP #$0B                    ; 8BA5
    BEQ B0EC_8BB4               ; 8BA7
    LDA ($F0),Y                 ; 8BA9
    AND #$0F                    ; 8BAB
    STA $056D,X                 ; 8BAD
    INY                         ; 8BB0
    JMP B0EC_84AC               ; 8BB1
B0EC_8BB4:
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
    JMP B0EC_84A6               ; 8BCB
B0EC_8BCE:
    INY                         ; 8BCE
    LDA $0513,X                 ; 8BCF
    AND #$DF                    ; 8BD2
    STA $0513,X                 ; 8BD4
    JMP B0EC_84A6               ; 8BD7
B0EC_8BDA:
    LDA $0513,X                 ; 8BDA
    AND #$20                    ; 8BDD
    BEQ B0EC_8BE4               ; 8BDF
    JMP B0EC_8C02               ; 8BE1
B0EC_8BE4:
    JSR JumpChannelPointer      ; 8BE4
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
    JMP B0EC_8B57               ; 8BFF
B0EC_8C02:
    LDA $0549,X                 ; 8C02
    STA $F0                     ; 8C05
    LDA $054F,X                 ; 8C07
    STA $F1                     ; 8C0A
    LDA $0513,X                 ; 8C0C
    AND #$DF                    ; 8C0F
    STA $0513,X                 ; 8C11
    LDY #$00                    ; 8C14
    JMP B0EC_84A6               ; 8C16
B0EC_8C19:
    LDA $0507,X                 ; 8C19
    STA $F4                     ; 8C1C
    LDA #$00                    ; 8C1E
    STA $0507,X                 ; 8C20
    TXA                         ; 8C23
    ASL A                       ; 8C24
    TAX                         ; 8C25
    LDA B0EC_8DD5,X             ; 8C26
    STA $F2                     ; 8C29
    INX                         ; 8C2B
    LDA B0EC_8DD5,X             ; 8C2C
    STA $F3                     ; 8C2F
    LDX $0558                   ; 8C31
    JMP ($00F2)                 ; 8C34
    LDA #$30                    ; 8C37
    JSR GetChannelRegOffset     ; 8C39
    BCS B0EC_8C44               ; 8C3C
    STA SQ1_VOL,X               ; 8C3E
    JSR ApuWriteDelay           ; 8C41
B0EC_8C44:
    LDX $0558                   ; 8C44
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
    LDX $055D                   ; 8C58
    LDA #$30                    ; 8C5B
    STA SQ1_VOL,X               ; 8C5D
    JSR ApuWriteDelay           ; 8C60
    LDA #$7F                    ; 8C63
    STA SQ1_SWEEP,X             ; 8C65
    JSR ApuWriteDelay           ; 8C68
    LDA $0517                   ; 8C6B
    AND #$F9                    ; 8C6E
    STA $0517                   ; 8C70
    STX $058A                   ; 8C73
    LDA $0507,X                 ; 8C76
    BEQ B0EC_8C81               ; 8C79
    .byte $AC,$5D,$05,$20,$1C,$81
B0EC_8C81:
    LDX $0558                   ; 8C81
    RTS                         ; 8C84
    .byte $A9,$30,$8D,$0C,$40,$20,$AB,$8C,$60
AdvanceChannelPointer:
; channel stream pointer $0525/$052B,X = ($F0) + Y + 1
    INY                         ; 8C8E
    TYA                         ; 8C8F
    CLC                         ; 8C90
    ADC $F0                     ; 8C91
    STA $0525,X                 ; 8C93
    LDA #$00                    ; 8C96
    ADC $F1                     ; 8C98
    STA $052B,X                 ; 8C9A
    RTS                         ; 8C9D
JumpChannelPointer:
; channel stream pointer $0525/$052B,X = word read from ($F0),Y+1
    INY                         ; 8C9E
    LDA ($F0),Y                 ; 8C9F
    STA $0525,X                 ; 8CA1
    INY                         ; 8CA4
    LDA ($F0),Y                 ; 8CA5
    STA $052B,X                 ; 8CA7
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
    LDA $05CD                   ; 8CB9
    CMP #$FF                    ; 8CBC
    BEQ B0EC_8CCC               ; 8CBE
    CMP #$FE                    ; 8CC0
    BEQ B0EC_8CD0               ; 8CC2
    JSR PlayRequestedSound      ; 8CC4
    LDA #$FF                    ; 8CC7
    STA $05CD                   ; 8CC9
B0EC_8CCC:
    JSR UpdateSoundChannels     ; 8CCC
    RTS                         ; 8CCF
B0EC_8CD0:
    LDA #$00                    ; 8CD0
    STA $0507                   ; 8CD2
    STA $0508                   ; 8CD5
    STA $0509                   ; 8CD8
    STA $050A                   ; 8CDB
    STA $050B                   ; 8CDE
    STA $050C                   ; 8CE1
    JSR SilenceSoundChannels    ; 8CE4
    JSR UpdateSoundChannels     ; 8CE7
    LDA #$FF                    ; 8CEA
    STA $05CD                   ; 8CEC
    RTS                         ; 8CEF
PlayRequestedSound:
; sound number = table $909C indexed by $05CD, then StartSound
    LDY $05CD                   ; 8CF0
    LDA B0EC_909C,Y             ; 8CF3
    JSR StartSound              ; 8CF6
    RTS                         ; 8CF9
    .byte $8D,$CB,$05,$A9,$3D,$20,$0C,$8D,$AD,$CB,$05,$20,$45,$80,$A8,$A9
    .byte $07,$60
B0EC_8D0C:
    LDY #$31                    ; 8D0C
    CMP #$32                    ; 8D0E
    BEQ B0EC_8D18               ; 8D10
    CMP #$36                    ; 8D12
    BEQ B0EC_8D18               ; 8D14
    LDY #$3D                    ; 8D16
B0EC_8D18:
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
    BEQ B0EC_8D60               ; 8D2A
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$1F,$AD
    .byte $F1,$0F,$CD,$F4,$0F,$B0,$03,$4C,$12,$D9,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F,$60,$A9,$00
    .byte $8D,$F1,$0F,$60
B0EC_8D60:
    LDA $0FF0                   ; 8D60
    BEQ B0EC_8D6F               ; 8D63
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
B0EC_8D6F:
    RTS                         ; 8D6F
CheckIdlePowerOff:
; counts frames with no button held in $0FF2/$0FF3; at the limit $0FF6/$0FF7 writes 4 to $411C
    LDA VT_412C                 ; 8D70
    AND #$80                    ; 8D73
    BNE B0EC_8DBA               ; 8D75
    LDA PadHeld                 ; 8D77
    BEQ B0EC_8D84               ; 8D79
    LDA #$00                    ; 8D7B
    STA $0FF2                   ; 8D7D
    STA $0FF3                   ; 8D80
    RTS                         ; 8D83
B0EC_8D84:
    LDA $0FF2                   ; 8D84
    CLC                         ; 8D87
    ADC #$01                    ; 8D88
    STA $0FF2                   ; 8D8A
    LDA $0FF3                   ; 8D8D
    ADC #$00                    ; 8D90
    STA $0FF3                   ; 8D92
    LDA $0FF3                   ; 8D95
    CMP $0FF7                   ; 8D98
    BCC B0EC_8DBA               ; 8D9B
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$13,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F
B0EC_8DBA:
    RTS                         ; 8DBA
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B0EC_8DC7:
    .byte $00,$04,$08,$0C,$00,$0C,$49,$82,$F5,$82,$09,$83,$5A,$83
B0EC_8DD5:
    .byte $37,$8C,$37,$8C,$48,$8C,$85,$8C,$58,$8C,$37,$8C
B0EC_8DE1:
    .byte $34,$89,$5E,$89,$C4,$89,$94,$8B
B0EC_8DE9:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B0EC_8E01:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$7F,$90,$00,$05,$7F,$90,$00,$05,$85,$90,$00,$05,$92,$90
    .byte $00,$05,$92,$90
B0EC_8E45:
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
B0EC_900F:
    .byte $0F
B0EC_9010:
    .byte $00
B0EC_9011:
    .byte $05
B0EC_9012:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B0EC_909C:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B0EC_90CC:
    .incbin "baserom.bin", $1D90CC, $0F34   ; 6% read by CPU
