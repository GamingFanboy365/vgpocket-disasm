; Quick Shot -- bank $083, file $106000-$107FFF, CPU $8000-$9FFF
; code 2438 bytes, CPU data 588, graphics 0, untouched 5664
.segment "BANK_083"

    .byte $06
StopAllChannels:
; clears the sound number of the six channels ($0C59-$0C5E) and $0CBC, then falls into SilenceApu
    LDA #$00                    ; 8001
    STX $94                     ; 8003
    TAX                         ; 8005
B083_8006:
    STA $0C59,X                 ; 8006
    INX                         ; 8009
    CPX #$06                    ; 800A
    BCC B083_8006               ; 800C
    STA $0CBC                   ; 800E
    LDX $94                     ; 8011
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
    STA $0CB0                   ; 8045
    CMP #$37                    ; 8048
    BCC B083_804F               ; 804A
    .byte $4C,$67,$85
B083_804F:
    CMP #$28                    ; 804F
    BCC B083_8056               ; 8051
    JSR StopAllChannels         ; 8053
B083_8056:
    JMP B083_8059               ; 8056
B083_8059:
    STX $96                     ; 8059
    STY $97                     ; 805B
    LDA $0CB0                   ; 805D
    ASL A                       ; 8060
    TAY                         ; 8061
    LDA B083_90CC,Y             ; 8062
    STA $9A                     ; 8065
    INY                         ; 8067
    LDA B083_90CC,Y             ; 8068
    STA $9B                     ; 806B
    LDY #$00                    ; 806D
    LDA ($9A),Y                 ; 806F
    STA $9C                     ; 8071
B083_8073:
    INY                         ; 8073
    LDA ($9A),Y                 ; 8074
    TAX                         ; 8076
    LDA $0CB0                   ; 8077
    CMP $0C59,X                 ; 807A
    BCS B083_8084               ; 807D
    .byte $C8,$C8,$4C,$EA,$80
B083_8084:
    INY                         ; 8084
    LDA ($9A),Y                 ; 8085
    STA $0C77,X                 ; 8087
    STA $98                     ; 808A
    INY                         ; 808C
    LDA ($9A),Y                 ; 808D
    STA $0C7D,X                 ; 808F
    STA $99                     ; 8092
    LDA #$00                    ; 8094
    STA $0C6B,X                 ; 8096
    LDA #$01                    ; 8099
    STA $0C53,X                 ; 809B
    CPX #$03                    ; 809E
    BEQ B083_80CE               ; 80A0
    LDA #$F8                    ; 80A2
    STA $0CA7,X                 ; 80A4
    CPX #$05                    ; 80A7
    BEQ B083_80CE               ; 80A9
    LDA #$00                    ; 80AB
    STA $0CC4,X                 ; 80AD
    STA $0CBF,X                 ; 80B0
    STA $0CD8,X                 ; 80B3
    CPX #$04                    ; 80B6
    BEQ B083_80CE               ; 80B8
    STA $0CE0,X                 ; 80BA
    CPX #$02                    ; 80BD
    BEQ B083_80CE               ; 80BF
    STA $0D0B,X                 ; 80C1
    LDA #$01                    ; 80C4
    STA $0CFF,X                 ; 80C6
    LDA #$80                    ; 80C9
    STA $0D0D,X                 ; 80CB
B083_80CE:
    STY $94                     ; 80CE
    LDY #$00                    ; 80D0
    LDA ($98),Y                 ; 80D2
    INY                         ; 80D4
    CMP #$10                    ; 80D5
    BCC B083_80DE               ; 80D7
    CPX #$04                    ; 80D9
    BEQ B083_80DE               ; 80DB
    DEY                         ; 80DD
B083_80DE:
    TYA                         ; 80DE
    STA $0C65,X                 ; 80DF
    LDY $94                     ; 80E2
    LDA $0CB0                   ; 80E4
    STA $0C59,X                 ; 80E7
    DEC $9C                     ; 80EA
    BMI B083_80F1               ; 80EC
    JMP B083_8073               ; 80EE
B083_80F1:
    LDX $96                     ; 80F1
    LDY $97                     ; 80F3
    RTS                         ; 80F5
    .byte $8D,$AF,$0C,$C9,$00,$F0,$03,$4C,$13,$80,$AD,$5D,$0C,$D0,$0C,$AD
    .byte $59,$0C,$F0,$07,$A2,$00,$A0,$00,$20,$1C,$81,$60,$A9,$30,$9D,$00
    .byte $40,$20,$AB,$8C,$D0,$12
RewriteSquareRegisters:
; writes a square's volume (WriteChannelVolume) and period ($0CFB, $0CA7) again, or volume $30 if the channel is muted ($0C65 & $41 or $0CBB)
    .byte $BD,$65,$0C,$29,$41,$0D,$BB,$0C,$D0,$EC,$BD,$AD,$0C,$20,$86,$82
    .byte $A2,$00,$BD,$FB,$0C,$99,$02,$40,$20,$AB,$8C,$BD,$A7,$0C,$09,$08
    .byte $99,$03,$40,$4C,$AB,$8C,$AD,$BC,$0C,$F0,$11,$EE,$C2,$0C,$AD,$C2
    .byte $0C,$CD,$BC,$0C,$D0,$06,$A9,$00,$8D,$C2,$0C,$60,$AD,$52,$0C,$CD
    .byte $BB,$0C,$F0,$03,$20,$F6,$80
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for every channel whose sound number $0C59,X is not zero; Y = its APU register offset
    LDX #$00                    ; 8163
    LDY #$00                    ; 8165
B083_8167:
    STX $0CAA                   ; 8167
    STY $0CAF                   ; 816A
    LDA $0C59,X                 ; 816D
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
    JSR B083_8D0C               ; 8182
    LDA $0CBB                   ; 8185
    BEQ B083_8191               ; 8188
    .byte $BD,$59,$0C,$C9,$27,$D0,$F0
B083_8191:
    DEC $0C53,X                 ; 8191
    BNE B083_81A8               ; 8194
    LDY #$00                    ; 8196
    LDA $0C77,X                 ; 8198
    STA $92                     ; 819B
    LDA $0C7D,X                 ; 819D
    STA $93                     ; 81A0
    LDA $0C65,X                 ; 81A2
    JMP ReadChannelCommands     ; 81A5
B083_81A8:
    CPX #$02                    ; 81A8
    BEQ B083_821D               ; 81AA
    BCS B083_8181               ; 81AC
    LDA $0C65,X                 ; 81AE
    AND #$41                    ; 81B1
    BNE B083_8181               ; 81B3
    LDA $0D0D,X                 ; 81B5
    BMI B083_81DE               ; 81B8
    .byte $BD,$5F,$0C,$85,$94,$BD,$0D,$0D,$29,$10,$F0,$05,$A5,$94,$0A,$85
    .byte $94,$BD,$53,$0C,$38,$E5,$94,$F0,$3A,$B0,$F9,$BD,$65,$0C,$29,$06
    .byte $C9,$06,$F0,$0F
B083_81DE:
    LDA $0CC4,X                 ; 81DE
    AND #$10                    ; 81E1
    BEQ B083_81ED               ; 81E3
    .byte $DE,$FF,$0C,$D0,$03,$FE,$FF,$0C
B083_81ED:
    DEC $0CEB,X                 ; 81ED
    BNE B083_820C               ; 81F0
    INC $0CEB,X                 ; 81F2
    JSR CheckNoteRelease        ; 81F5
    LDA $0C65,X                 ; 81F8
    AND #$06                    ; 81FB
    TAY                         ; 81FD
    LDA B083_8DCD,Y             ; 81FE
    STA $94                     ; 8201
    INY                         ; 8203
    LDA B083_8DCD,Y             ; 8204
    STA $95                     ; 8207
    JMP ($0094)                 ; 8209
B083_820C:
    RTS                         ; 820C
    .byte $BD,$E3,$0C,$85,$9E,$BD,$E6,$0C,$85,$9F,$20,$32,$88,$4C,$D5,$81
B083_821D:
    INC $0CB6                   ; 821D
    LDA $0CB6                   ; 8220
    AND #$40                    ; 8223
    BNE B083_8248               ; 8225
    LDA $0CB6                   ; 8227
    AND #$0F                    ; 822A
    BNE B083_8248               ; 822C
    LDA $0CB3,X                 ; 822E
    BEQ B083_8248               ; 8231
    CMP #$80                    ; 8233
    BCS B083_8248               ; 8235
    LDA $0CDB                   ; 8237
    SEC                         ; 823A
    SBC #$40                    ; 823B
    BCC B083_8248               ; 823D
    .byte $8D,$DB,$0C,$8D,$08,$40,$20,$AB,$8C
B083_8248:
    RTS                         ; 8248
StepVolumeEnvelope:
; envelope $0CE9,X (table at $8E45), position $0CED,X: high nibble = duration $0CEB, low nibble - fade $0D11 = volume; $FB-$FF loop/end codes
    LDA $0CE9,X                 ; 8249
    ASL A                       ; 824C
    TAY                         ; 824D
    LDA B083_8E45,Y             ; 824E
    STA $94                     ; 8251
    INY                         ; 8253
    LDA B083_8E45,Y             ; 8254
    STA $95                     ; 8257
B083_8259:
    LDA $0CED,X                 ; 8259
    TAY                         ; 825C
    LDA ($94),Y                 ; 825D
    CMP #$FB                    ; 825F
    BCS B083_82BE               ; 8261
    CMP #$10                    ; 8263
    BCC B083_826E               ; 8265
    LSR A                       ; 8267
    LSR A                       ; 8268
    LSR A                       ; 8269
    LSR A                       ; 826A
    STA $0CEB,X                 ; 826B
B083_826E:
    INC $0CED,X                 ; 826E
    LDA ($94),Y                 ; 8271
    AND #$0F                    ; 8273
    BEQ SetChannelVolume        ; 8275
    SEC                         ; 8277
    SBC $0D11,X                 ; 8278
    BCC B083_8281               ; 827B
    BEQ B083_8281               ; 827D
    BNE SetChannelVolume        ; 827F
B083_8281:
    .byte $A9,$01
SetChannelVolume:
; A -> $0CAD,X, then WriteChannelVolume
    STA $0CAD,X                 ; 8283
WriteChannelVolume:
; volume minus attenuation $0CBF,X (at least 1), OR duty $0CB9,X, to the channel's APU volume register
    ORA $0CAD,X                 ; 8286
    BEQ B083_8293               ; 8289
    SEC                         ; 828B
    SBC $0CBF,X                 ; 828C
    BCC B083_82B0               ; 828F
    BEQ B083_82B0               ; 8291
B083_8293:
    STA $94                     ; 8293
    LDA $0CC4,X                 ; 8295
    AND #$20                    ; 8298
    BNE B083_82B4               ; 829A
    LDA $94                     ; 829C
    ORA $0CB9,X                 ; 829E
B083_82A1:
    JSR GetApuRegOffset         ; 82A1
    BCS B083_82AC               ; 82A4
    STA SQ1_VOL,X               ; 82A6
    JSR DelayAfterApuWrite      ; 82A9
B083_82AC:
    LDX $0CAA                   ; 82AC
    RTS                         ; 82AF
B083_82B0:
    LDA #$01                    ; 82B0
    BNE B083_8293               ; 82B2
B083_82B4:
    LDA $0D0B,X                 ; 82B4
    AND #$F0                    ; 82B7
    ORA $94                     ; 82B9
    JMP B083_82A1               ; 82BB
B083_82BE:
    CMP #$FE                    ; 82BE
    BEQ B083_82D0               ; 82C0
    BCS B083_8343               ; 82C2
    .byte $FE,$ED,$0C,$BD,$ED,$0C,$9D,$F1,$0C,$4C,$59,$82
B083_82D0:
    INY                         ; 82D0
    INC $0CEF,X                 ; 82D1
    LDA ($94),Y                 ; 82D4
    CMP $0CEF,X                 ; 82D6
    BNE B083_82EC               ; 82D9
    LDA #$00                    ; 82DB
    STA $0CEF,X                 ; 82DD
    STA $0CF1,X                 ; 82E0
    INC $0CED,X                 ; 82E3
    INC $0CED,X                 ; 82E6
    JMP B083_8259               ; 82E9
B083_82EC:
    LDA $0CF1,X                 ; 82EC
    STA $0CED,X                 ; 82EF
    JMP B083_8259               ; 82F2
    .byte $DE,$ED,$0C,$30,$49,$DE,$AD,$0C,$30,$06,$BD,$AD,$0C,$4C,$83,$82
    .byte $FE,$AD,$0C,$60
    LDA $0C65,X                 ; 8309
    AND #$02                    ; 830C
    BNE B083_835A               ; 830E
CheckNoteRelease:
; once the note length left $0C53,X drops below the release point $0CF3,X sets bits 1-2 of the channel flags $0C65,X
    LDA $0C65,X                 ; 8310
    AND #$06                    ; 8313
    CMP #$06                    ; 8315
    BEQ B083_834D               ; 8317
    LDA $0C53,X                 ; 8319
    CMP $0CF3,X                 ; 831C
    BCS B083_834D               ; 831F
    LDA $0C65,X                 ; 8321
    ORA #$06                    ; 8324
    STA $0C65,X                 ; 8326
    LDA $0D0B,X                 ; 8329
    AND #$0C                    ; 832C
    BNE B083_834E               ; 832E
    JMP B083_8333               ; 8330
B083_8333:
    LDA $0D0B,X                 ; 8333
    AND #$02                    ; 8336
    BEQ B083_8342               ; 8338
    .byte $BD,$C4,$0C,$09,$20,$9D,$C4,$0C
B083_8342:
    RTS                         ; 8342
B083_8343:
    LDA $0C65,X                 ; 8343
    ORA #$04                    ; 8346
    AND #$FD                    ; 8348
    STA $0C65,X                 ; 834A
B083_834D:
    RTS                         ; 834D
B083_834E:
    LSR A                       ; 834E
    LSR A                       ; 834F
    STA $94                     ; 8350
    JSR B083_8333               ; 8352
    LDA $94                     ; 8355
    JMP SetChannelVolume        ; 8357
B083_835A:
    LDA $0D0D,X                 ; 835A
    BMI B083_8389               ; 835D
    .byte $84,$94,$BD,$0D,$0D,$29,$0F,$85,$96,$BD,$0F,$0D,$38,$E9,$01,$29
    .byte $03,$38,$E5,$96,$29,$03,$E0,$01,$D0,$02,$09,$04,$A8,$B9,$13,$0D
    .byte $85,$9E,$B9,$1B,$0D,$85,$9F,$20,$05,$88
B083_8389:
    LDA $0D0B,X                 ; 8389
    AND #$0C                    ; 838C
    BNE B083_834D               ; 838E
    LDA $0CE9,X                 ; 8390
    BMI B083_83BA               ; 8393
    LDA $0CED,X                 ; 8395
    BMI B083_83BA               ; 8398
    DEC $0CF9,X                 ; 839A
    BEQ B083_83A2               ; 839D
    .byte $4C,$49,$82
B083_83A2:
    INC $0D11,X                 ; 83A2
    LDA $0D11,X                 ; 83A5
    CMP #$10                    ; 83A8
    BCC B083_83B1               ; 83AA
    .byte $A9,$0F,$9D,$11,$0D
B083_83B1:
    LDA $0CF7,X                 ; 83B1
    STA $0CF9,X                 ; 83B4
    JMP StepVolumeEnvelope      ; 83B7
B083_83BA:
    DEC $0CF9,X                 ; 83BA
    BNE B083_834D               ; 83BD
    LDA $0CF7,X                 ; 83BF
    STA $0CF9,X                 ; 83C2
    DEC $0CAD,X                 ; 83C5
    BMI B083_83D3               ; 83C8
    LDA #$01                    ; 83CA
    CMP $0CAD,X                 ; 83CC
    BEQ B083_83D3               ; 83CF
    BCS B083_83D9               ; 83D1
B083_83D3:
    LDA $0CAD,X                 ; 83D3
    JMP WriteChannelVolume      ; 83D6
B083_83D9:
    INC $0CAD,X                 ; 83D9
    RTS                         ; 83DC
    .byte $BD,$03,$0D,$0A,$A8,$B9,$45,$8E,$85,$94,$C8,$B9,$45,$8E,$85,$95
    .byte $BD,$05,$0D,$A8,$B1,$94,$C9,$FB,$B0,$72,$C9,$10,$90,$07,$4A,$4A
    .byte $4A,$4A,$9D,$FF,$0C,$FE,$05,$0D,$B1,$94,$29,$0F,$85,$94,$C9,$08
    .byte $B0,$07,$20,$24,$84,$20,$39,$84,$60,$A9,$10,$38,$E5,$94,$85,$94
    .byte $20,$24,$84,$20,$4F,$84,$60,$BD,$01,$0D,$AA,$A5,$94,$CA,$F0,$06
    .byte $18,$65,$94,$4C,$2A,$84,$AE,$AA,$0C,$85,$94,$60,$18,$7D,$E3,$0C
    .byte $85,$9E,$90,$08,$BD,$E6,$0C,$85,$9F,$E6,$9F,$60,$BD,$E6,$0C,$85
    .byte $9F,$60,$BD,$E3,$0C,$38,$E5,$94,$B0,$0A,$85,$9E,$BD,$E6,$0C,$85
    .byte $9F,$C6,$9F,$60,$85,$9E,$BD,$E6,$0C,$85,$9F,$60,$C9,$FE,$F0,$0E
    .byte $B0,$31,$FE,$05,$0D,$BD,$05,$0D,$9D,$07,$0D,$4C,$DD,$83,$C8,$FE
    .byte $09,$0D,$B1,$94,$DD,$09,$0D,$D0,$11,$A9,$00,$9D,$09,$0D,$9D,$07
    .byte $0D,$FE,$05,$0D,$FE,$05,$0D,$4C,$DD,$83,$BD,$07,$0D,$9D,$05,$0D
    .byte $4C,$DD,$83,$A9,$FF,$9D,$FF,$0C,$60
ReadChannelCommands:
; channel flags $0C65,X bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0; data at ($92),Y
    LSR A                       ; 84A6
    BCC ParseCommandsFormat0    ; 84A7
    JMP ParseCommandsFormat1    ; 84A9
ParseCommandsFormat0:
; channel data with $0C65 bit 0 clear: $C0-$FF commands through the table at $8DE1, other bytes are notes
    LDA $0CAA                   ; 84AC
    CMP #$03                    ; 84AF
    BEQ B083_84D9               ; 84B1
    LDA ($92),Y                 ; 84B3
    AND #$F0                    ; 84B5
    CMP #$C0                    ; 84B7
    BCS B083_84BE               ; 84B9
    JMP B083_872C               ; 84BB
B083_84BE:
    AND #$30                    ; 84BE
    LSR A                       ; 84C0
    LSR A                       ; 84C1
    LSR A                       ; 84C2
    TAX                         ; 84C3
    LDA B083_8DE1,X             ; 84C4
    STA $94                     ; 84C7
    INX                         ; 84C9
    LDA B083_8DE1,X             ; 84CA
    STA $95                     ; 84CD
    LDX $0CAA                   ; 84CF
    LDA ($92),Y                 ; 84D2
    AND #$0F                    ; 84D4
    JMP ($0094)                 ; 84D6
B083_84D9:
    LDA ($92),Y                 ; 84D9
    AND #$F0                    ; 84DB
    CMP #$F0                    ; 84DD
    BNE B083_84EF               ; 84DF
    LDA ($92),Y                 ; 84E1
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
    LDA ($92),Y                 ; 84FA
    AND #$0F                    ; 84FC
    STA $0C5F,X                 ; 84FE
    LDA $0C65,X                 ; 8501
    AND #$7F                    ; 8504
    STA $0C65,X                 ; 8506
    INY                         ; 8509
    JMP B083_84D9               ; 850A
B083_850D:
    LDA ($92),Y                 ; 850D
    LSR A                       ; 850F
    LSR A                       ; 8510
    LSR A                       ; 8511
    LSR A                       ; 8512
    CMP #$0F                    ; 8513
    BNE B083_851D               ; 8515
    LDA #$0F                    ; 8517
    STA SND_CHN                 ; 8519
    RTS                         ; 851C
B083_851D:
    CMP #$0C                    ; 851D
    BNE B083_8522               ; 851F
    RTS                         ; 8521
B083_8522:
    TAX                         ; 8522
    LDA $0C68                   ; 8523
    BMI B083_8560               ; 8526
    LDA B083_8DBB,X             ; 8528
    LDX $0CAA                   ; 852B
    .byte $C9,$37,$B0,$35,$4C,$FA,$8C
B083_8535:
    LDA $0C65,X                 ; 8535
    ORA #$80                    ; 8538
    STA $0C65,X                 ; 853A
    LDA ($92),Y                 ; 853D
    AND #$0F                    ; 853F
    CMP #$04                    ; 8541
    BNE B083_854E               ; 8543
    LDA #$03                    ; 8545
    STA $0CD6                   ; 8547
B083_854A:
    INY                         ; 854A
    JMP B083_84D9               ; 854B
B083_854E:
    CMP #$03                    ; 854E
    BNE B083_8557               ; 8550
    LDA #$0F                    ; 8552
    STA $0CD6                   ; 8554
B083_8557:
    BNE B083_854A               ; 8557
    LDA #$1B                    ; 8559
    STA $0CD6                   ; 855B
    BNE B083_854A               ; 855E
B083_8560:
    TXA                         ; 8560
    CLC                         ; 8561
    ADC $0CD6                   ; 8562
    BNE B083_8570               ; 8565
    SEC                         ; 8567
    SBC #$35                    ; 8568
    STA $0CB0                   ; 856A
    LDA $0CB0                   ; 856D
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
    LDA ($92),Y                 ; 8598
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
    LDA ($92),Y                 ; 85AE
    BNE B083_85B6               ; 85B0
B083_85B2:
    CPX #$05                    ; 85B2
    BEQ B083_85B6               ; 85B4
B083_85B6:
    AND #$F0                    ; 85B6
    CMP #$00                    ; 85B8
    BNE B083_862F               ; 85BA
    LDA ($92),Y                 ; 85BC
    AND #$0F                    ; 85BE
    BNE B083_85C5               ; 85C0
    JMP B083_862F               ; 85C2
B083_85C5:
    STA $0C5F,X                 ; 85C5
    LDA $0C65,X                 ; 85C8
    AND #$F9                    ; 85CB
    STA $0C65,X                 ; 85CD
    INY                         ; 85D0
    LDA ($92),Y                 ; 85D1
    CPX #$02                    ; 85D3
    BEQ B083_861D               ; 85D5
    CPX #$05                    ; 85D7
    BNE B083_85E3               ; 85D9
    LDA #$30                    ; 85DB
    STA $0CB9,X                 ; 85DD
    JMP B083_8627               ; 85E0
B083_85E3:
    STA $0CB9,X                 ; 85E3
    INY                         ; 85E6
    LDA ($92),Y                 ; 85E7
    CMP #$88                    ; 85E9
    BEQ B083_8610               ; 85EB
    LDA $0C65,X                 ; 85ED
    ORA #$80                    ; 85F0
    STA $0C65,X                 ; 85F2
    LDA ($92),Y                 ; 85F5
B083_85F7:
    CPX #$04                    ; 85F7
    BNE B083_85FE               ; 85F9
    STA $0CCC                   ; 85FB
B083_85FE:
    JSR GetApuRegOffset         ; 85FE
    BCS B083_8609               ; 8601
    STA SQ1_SWEEP,X             ; 8603
    JSR DelayAfterApuWrite      ; 8606
B083_8609:
    LDX $0CAA                   ; 8609
    INY                         ; 860C
B083_860D:
    JMP ParseCommandsFormat1    ; 860D
B083_8610:
    LDA $0C65,X                 ; 8610
    AND #$7F                    ; 8613
    STA $0C65,X                 ; 8615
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
    .byte $C8,$4C,$98,$85
B083_862F:
    CPX #$05                    ; 862F
    BNE B083_863A               ; 8631
    LDA ($92),Y                 ; 8633
    CMP #$10                    ; 8635
    BNE B083_863A               ; 8637
    .byte $C8
B083_863A:
    LDA $0C5F,X                 ; 863A
    STA $0C53,X                 ; 863D
    LDA ($92),Y                 ; 8640
    CPX #$02                    ; 8642
    BEQ B083_8669               ; 8644
    LSR A                       ; 8646
    LSR A                       ; 8647
    LSR A                       ; 8648
    LSR A                       ; 8649
    STA $0CB3,X                 ; 864A
    CPX #$05                    ; 864D
    BEQ B083_865B               ; 864F
    LDA $0CB9,X                 ; 8651
    AND #$10                    ; 8654
    BEQ B083_8685               ; 8656
    LDA $0CB3,X                 ; 8658
B083_865B:
    ORA $0CB9,X                 ; 865B
B083_865E:
    JSR GetApuRegOffset         ; 865E
    BCS B083_8669               ; 8661
    STA SQ1_VOL,X               ; 8663
    JSR DelayAfterApuWrite      ; 8666
B083_8669:
    LDX $0CAA                   ; 8669
    LDA ($92),Y                 ; 866C
    AND #$0F                    ; 866E
    CPX #$05                    ; 8670
    BEQ B083_867D               ; 8672
    STA $9F                     ; 8674
    LDA ($92),Y                 ; 8676
    BEQ B083_867D               ; 8678
    INY                         ; 867A
    LDA ($92),Y                 ; 867B
B083_867D:
    STA $9E                     ; 867D
    JSR WriteChannelPeriod      ; 867F
    JMP AdvanceChannelPointer   ; 8682
B083_8685:
    LDA $0CB9,X                 ; 8685
    JMP B083_865E               ; 8688
B083_868B:
    LDA ($92),Y                 ; 868B
    AND #$0F                    ; 868D
    TAX                         ; 868F
    INX                         ; 8690
    LDA #$00                    ; 8691
    STA $0CB6                   ; 8693
    LDA $0CB5                   ; 8696
    STA $94                     ; 8699
    BEQ B083_86B4               ; 869B
    CMP #$80                    ; 869D
    BCS B083_86CB               ; 869F
    INC $94                     ; 86A1
    LDA $94                     ; 86A3
B083_86A5:
    DEX                         ; 86A5
    BEQ B083_86B0               ; 86A6
    CLC                         ; 86A8
    ADC $94                     ; 86A9
    BCS B083_86B4               ; 86AB
    JMP B083_86A5               ; 86AD
B083_86B0:
    CMP #$80                    ; 86B0
    BCC B083_86B6               ; 86B2
B083_86B4:
    .byte $A9,$90
B083_86B6:
    STA TRI_LINEAR              ; 86B6
    JSR DelayAfterApuWrite      ; 86B9
    STA $0CDB                   ; 86BC
    LDX $0CAA                   ; 86BF
    LDA $0CC4,X                 ; 86C2
    BPL B083_86C8               ; 86C5
    .byte $60
B083_86C8:
    JMP B083_8769               ; 86C8
B083_86CB:
    SEC                         ; 86CB
    SBC #$80                    ; 86CC
    JMP B083_86B6               ; 86CE
B083_86D1:
    LDA #$01                    ; 86D1
    STA $0CEB,X                 ; 86D3
    LDA $0CB3,X                 ; 86D6
    JSR SetChannelVolume        ; 86D9
    LDA $0CE9,X                 ; 86DC
    AND #$0F                    ; 86DF
    STA $0CED,X                 ; 86E1
    LDA $0C65,X                 ; 86E4
    AND #$BB                    ; 86E7
    ORA #$02                    ; 86E9
    STA $0C65,X                 ; 86EB
    LDA $0CC4,X                 ; 86EE
    AND #$DF                    ; 86F1
    STA $0CC4,X                 ; 86F3
    JMP B083_8769               ; 86F6
B083_86F9:
    LDA $0CC4,X                 ; 86F9
    AND #$DF                    ; 86FC
    STA $0CC4,X                 ; 86FE
    LDA $0D0B,X                 ; 8701
    LSR A                       ; 8704
    BCC B083_870F               ; 8705
    .byte $BD,$C4,$0C,$09,$20,$9D,$C4,$0C
B083_870F:
    RTS                         ; 870F
B083_8710:
    AND #$7F                    ; 8710
    STA $96                     ; 8712
    TXA                         ; 8714
    SEC                         ; 8715
    SBC $96                     ; 8716
    BCS B083_8782               ; 8718
    SEC                         ; 871A
    SBC #$E8                    ; 871B
    TAX                         ; 871D
    LDA B083_8DE9,X             ; 871E
    STA $9E                     ; 8721
    INX                         ; 8723
    LDA B083_8DE9,X             ; 8724
    STA $9F                     ; 8727
    JMP B083_878E               ; 8729
B083_872C:
    JSR SetNoteLengthFromData   ; 872C
    CPX #$02                    ; 872F
    BNE B083_8736               ; 8731
    JMP B083_868B               ; 8733
B083_8736:
    JSR B083_86F9               ; 8736
    LDA $0CE9,X                 ; 8739
    BMI B083_86D1               ; 873C
    LDA #$00                    ; 873E
    STA $0D11,X                 ; 8740
    STA $0CED,X                 ; 8743
    STA $0CF1,X                 ; 8746
    STA $0CEF,X                 ; 8749
    STA $0CEB,X                 ; 874C
    INC $0CEB,X                 ; 874F
    STY $96                     ; 8752
    JSR StepVolumeEnvelope      ; 8754
    LDY $96                     ; 8757
    LDA $0C65,X                 ; 8759
    AND #$B9                    ; 875C
    STA $0C65,X                 ; 875E
    LDA $0CC4,X                 ; 8761
    AND #$DF                    ; 8764
    STA $0CC4,X                 ; 8766
B083_8769:
    LDA ($92),Y                 ; 8769
    AND #$F0                    ; 876B
    LSR A                       ; 876D
    LSR A                       ; 876E
    LSR A                       ; 876F
    TAX                         ; 8770
    TYA                         ; 8771
    PHA                         ; 8772
    LDY $0CAA                   ; 8773
    LDA $0CE0,Y                 ; 8776
    BEQ B083_8783               ; 8779
    BMI B083_8710               ; 877B
    TXA                         ; 877D
    CLC                         ; 877E
    ADC $0CE0,Y                 ; 877F
B083_8782:
    TAX                         ; 8782
B083_8783:
    LDA B083_8E01,X             ; 8783
    STA $9E                     ; 8786
    INX                         ; 8788
    LDA B083_8E01,X             ; 8789
    STA $9F                     ; 878C
B083_878E:
    PLA                         ; 878E
    TAY                         ; 878F
    LDX $0CAA                   ; 8790
    LDA $0CDD,X                 ; 8793
    TAX                         ; 8796
B083_8797:
    CPX #$05                    ; 8797
    BEQ B083_87A2               ; 8799
    LSR $9F                     ; 879B
    ROR $9E                     ; 879D
    INX                         ; 879F
    BNE B083_8797               ; 87A0
B083_87A2:
    LDX $0CAA                   ; 87A2
    LDA $9E                     ; 87A5
    STA $0CE3,X                 ; 87A7
    LDA $9F                     ; 87AA
    STA $0CE6,X                 ; 87AC
    CPX #$02                    ; 87AF
    BEQ B083_87CE               ; 87B1
    LDA $0D0D,X                 ; 87B3
    BMI B083_87BB               ; 87B6
    .byte $20,$32,$88
B083_87BB:
    LDA $0CC4,X                 ; 87BB
    AND #$10                    ; 87BE
    BEQ B083_87CE               ; 87C0
    .byte $BD,$FD,$0C,$D0,$07,$98,$48,$20,$DD,$83,$68,$A8
B083_87CE:
    JSR WriteChannelPeriod      ; 87CE
    JMP AdvanceChannelPointer   ; 87D1
WriteChannelPeriod:
; period $9E/$9F to the channel's APU timer registers (high byte only when it changed, $0CA7,X); keeps the low byte in $0CFB,X
    CPX #$05                    ; 87D4
    BEQ B083_8805               ; 87D6
    JSR B083_8878               ; 87D8
    CPX #$02                    ; 87DB
    BEQ B083_8805               ; 87DD
    LDA $0CC4,X                 ; 87DF
    AND #$10                    ; 87E2
    BEQ B083_87EE               ; 87E4
    .byte $BD,$FF,$0C,$C9,$FF,$D0,$01,$60
B083_87EE:
    LDA $9F                     ; 87EE
    CMP $0CA7,X                 ; 87F0
    BNE B083_8807               ; 87F3
    LDA $0C65,X                 ; 87F5
    AND #$81                    ; 87F8
    CMP #$81                    ; 87FA
    BEQ B083_8805               ; 87FC
    LDA $0CB9,X                 ; 87FE
    AND #$10                    ; 8801
    BNE B083_8817               ; 8803
B083_8805:
    LDA $9F                     ; 8805
B083_8807:
    STA $0CA7,X                 ; 8807
    ORA #$08                    ; 880A
    JSR GetApuRegOffset         ; 880C
    BCS B083_8817               ; 880F
    STA SQ1_HI,X                ; 8811
    JSR DelayAfterApuWrite      ; 8814
B083_8817:
    LDA $9E                     ; 8817
    LDX $0CAA                   ; 8819
    CPX #$02                    ; 881C
    BCS B083_8823               ; 881E
    STA $0CFB,X                 ; 8820
B083_8823:
    JSR GetApuRegOffset         ; 8823
    BCS B083_882E               ; 8826
    STA SQ1_LO,X                ; 8828
    JSR DelayAfterApuWrite      ; 882B
B083_882E:
    LDX $0CAA                   ; 882E
    RTS                         ; 8831
    .byte $84,$94,$BD,$0F,$0D,$E0,$01,$D0,$02,$09,$04,$A8,$A5,$9F,$99,$1B
    .byte $0D,$A5,$9E,$99,$13,$0D,$BD,$0D,$0D,$29,$40,$F0,$1B,$BD,$0D,$0D
    .byte $29,$BF,$9D,$0D,$0D,$A9,$03,$85,$96,$C8,$A5,$9F,$99,$1B,$0D,$A5
    .byte $9E,$99,$13,$0D,$C6,$96,$D0,$F1,$A4,$94,$FE,$0F,$0D,$BD,$0F,$0D
    .byte $29,$03,$9D,$0F,$0D,$60
B083_8878:
    LDA $0CD8,X                 ; 8878
    STA $94                     ; 887B
    BEQ B083_8890               ; 887D
    .byte $10,$10,$29,$7F,$85,$94,$A5,$9E,$18,$65,$94,$85,$9E,$90,$02,$E6
    .byte $9F
B083_8890:
    RTS                         ; 8890
    .byte $A5,$9E,$38,$E5,$94,$85,$9E,$B0,$02,$C6,$9F,$60
B083_889D:
    JSR AdvanceChannelPointer   ; 889D
    DEY                         ; 88A0
    JMP B083_850D               ; 88A1
SetNoteLengthFromData:
; low nibble of ($92),Y -> SetNoteLength
    LDA ($92),Y                 ; 88A4
    AND #$0F                    ; 88A6
SetNoteLength:
; $0C53,X = base length $0C5F,X times A (A = 0: once); squares also get the release point $0CF3,X (ScaleNoteLength)
    STA $94                     ; 88A8
    BEQ B083_88B9               ; 88AA
    LDA $0C5F,X                 ; 88AC
B083_88AF:
    CLC                         ; 88AF
    ADC $0C5F,X                 ; 88B0
    DEC $94                     ; 88B3
    BNE B083_88AF               ; 88B5
    BEQ B083_88BC               ; 88B7
B083_88B9:
    LDA $0C5F,X                 ; 88B9
B083_88BC:
    STA $0C53,X                 ; 88BC
    CPX #$02                    ; 88BF
    BCS B083_88DE               ; 88C1
    LDA $0CC4,X                 ; 88C3
    AND #$10                    ; 88C6
    BEQ B083_88DE               ; 88C8
    .byte $BD,$FD,$0C,$9D,$FF,$0C,$FE,$FF,$0C,$A9,$00,$9D,$05,$0D,$9D,$09
    .byte $0D,$9D,$07,$0D
B083_88DE:
    CPX #$02                    ; 88DE
    BEQ B083_88F4               ; 88E0
    CPX #$03                    ; 88E2
    BEQ B083_889D               ; 88E4
    LDA $0CF5,X                 ; 88E6
    JSR ScaleNoteLength         ; 88E9
    STA $0CF3,X                 ; 88EC
    LDA #$01                    ; 88EF
    STA $0CF9,X                 ; 88F1
B083_88F4:
    RTS                         ; 88F4
ScaleNoteLength:
; ($0C53,X * (A & $0F)) / 16 -> A
    AND #$0F                    ; 88F5
    STA $94                     ; 88F7
    LDA #$00                    ; 88F9
    STA $96                     ; 88FB
    STA $97                     ; 88FD
B083_88FF:
    DEC $94                     ; 88FF
    BMI B083_8911               ; 8901
    CLC                         ; 8903
    LDA $0C53,X                 ; 8904
    ADC $96                     ; 8907
    STA $96                     ; 8909
    BCC B083_88FF               ; 890B
    .byte $E6,$97,$D0,$EE
B083_8911:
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
GetApuRegOffset:
; X = channel -> APU register offset (table $8DC7: 0,4,8,$C,0,$C); carry set for channel 0 while channel 4 ($0C5D) plays
    PHA                         ; 8920
    CPX #$00                    ; 8921
    BEQ B083_892C               ; 8923
B083_8925:
    CLC                         ; 8925
    LDA B083_8DC7,X             ; 8926
    TAX                         ; 8929
    PLA                         ; 892A
    RTS                         ; 892B
B083_892C:
    LDA $0C5D                   ; 892C
    BEQ B083_8925               ; 892F
    .byte $38,$D0,$F2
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
    LDX $0CAA                   ; 8950
    LDA $0C65,X                 ; 8953
    ORA #$40                    ; 8956
    STA $0C65,X                 ; 8958
    JMP AdvanceChannelPointer   ; 895B
    STA $0C5F,X                 ; 895E
    INY                         ; 8961
    LDA ($92),Y                 ; 8962
    CPX #$02                    ; 8964
    BEQ B083_89BD               ; 8966
    AND #$F0                    ; 8968
    STA $0CB9,X                 ; 896A
    LDA ($92),Y                 ; 896D
    AND #$0F                    ; 896F
    STA $0CB3,X                 ; 8971
    INY                         ; 8974
    LDA ($92),Y                 ; 8975
    AND #$40                    ; 8977
    BNE B083_8980               ; 8979
    LDA ($92),Y                 ; 897B
    JMP B083_898C               ; 897D
B083_8980:
    LDA $0CC4,X                 ; 8980
    ORA #$80                    ; 8983
    STA $0CC4,X                 ; 8985
    LDA ($92),Y                 ; 8988
    AND #$BF                    ; 898A
B083_898C:
    STA $0CE9,X                 ; 898C
    BPL B083_8995               ; 898F
    .byte $A9,$00,$F0,$03
B083_8995:
    LDA $0CB3,X                 ; 8995
    STA $0CBF,X                 ; 8998
    INY                         ; 899B
    LDA ($92),Y                 ; 899C
    AND #$0F                    ; 899E
    STA $0CF5,X                 ; 89A0
    LDA ($92),Y                 ; 89A3
    LSR A                       ; 89A5
    LSR A                       ; 89A6
    LSR A                       ; 89A7
    LSR A                       ; 89A8
    STA $0CF7,X                 ; 89A9
    LDA $0CF7,X                 ; 89AC
    BNE B083_89B6               ; 89AF
    .byte $A9,$01,$9D,$F7,$0C
B083_89B6:
    STA $0CF9,X                 ; 89B6
    INY                         ; 89B9
    JMP ParseCommandsFormat0    ; 89BA
B083_89BD:
    STA $0CB5                   ; 89BD
    INY                         ; 89C0
    JMP ParseCommandsFormat0    ; 89C1
    STA $94                     ; 89C4
    LDA $0CC4,X                 ; 89C6
    AND #$7F                    ; 89C9
    STA $0CC4,X                 ; 89CB
    LDA $94                     ; 89CE
    CMP #$06                    ; 89D0
    BCS B083_89DB               ; 89D2
    STA $0CDD,X                 ; 89D4
    INY                         ; 89D7
    JMP ParseCommandsFormat0    ; 89D8
B083_89DB:
    AND #$0F                    ; 89DB
    SEC                         ; 89DD
    SBC #$06                    ; 89DE
    ASL A                       ; 89E0
    TAX                         ; 89E1
    LDA B083_89F3,X             ; 89E2
    STA $94                     ; 89E5
    INX                         ; 89E7
    LDA B083_89F3,X             ; 89E8
    STA $95                     ; 89EB
    LDX $0CAA                   ; 89ED
    JMP ($0094)                 ; 89F0
B083_89F3:
    .byte $07,$8A,$1E,$8A,$30,$8A,$34,$8A,$66,$8A,$79,$8A,$C9,$8A,$F9,$8A
    .byte $06,$8B,$F9,$8A,$C8,$B1,$92,$9D,$5F,$0C,$BD,$C4,$0C,$10,$08,$BD
    .byte $5F,$0C,$29,$0F,$9D,$5F,$0C,$C8,$4C,$AC,$84,$C8,$B1,$92,$9D,$E9
    .byte $0C,$BD,$C4,$0C,$29,$7F,$9D,$C4,$0C,$C8,$4C,$AC,$84,$C8,$4C,$9C
    .byte $89,$C8,$B1,$92,$F0,$15,$29,$0F,$F0,$21,$B1,$92,$9D,$0B,$0D,$BD
    .byte $C4,$0C,$09,$20,$9D,$C4,$0C,$C8,$4C,$AC,$84,$BD,$C4,$0C,$29,$DF
    .byte $9D,$C4,$0C,$A9,$00,$9D,$0B,$0D,$4C,$4A,$8A,$B1,$92,$9D,$B9,$0C
    .byte $4C,$4A,$8A
    INY                         ; 8A66
    LDA ($92),Y                 ; 8A67
    BMI B083_8A73               ; 8A69
    ASL A                       ; 8A6B
B083_8A6C:
    STA $0CE0,X                 ; 8A6C
    INY                         ; 8A6F
    JMP ParseCommandsFormat0    ; 8A70
B083_8A73:
    ASL A                       ; 8A73
    ORA #$80                    ; 8A74
    JMP B083_8A6C               ; 8A76
    .byte $C8,$B1,$92,$F0,$3F,$38,$E9,$50,$9D,$03,$0D,$BD,$C4,$0C,$09,$10
    .byte $9D,$C4,$0C,$C8,$B1,$92,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$94,$C6,$94,$F0,$0D,$BD,$5F,$0C,$18,$7D,$5F,$0C,$C6,$94,$D0
    .byte $F9,$F0,$03,$BD,$5F,$0C,$9D,$FD,$0C,$B1,$92,$29,$0F,$9D,$01,$0D
    .byte $C8,$4C,$AC,$84,$BD,$C4,$0C,$29,$EF,$9D,$C4,$0C,$C8,$4C,$AC,$84
    .byte $C8,$BD,$C4,$0C,$10,$08,$B1,$92,$29,$0F,$F0,$1D,$D0,$04,$B1,$92
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$0D,$0D
    .byte $A9,$00,$9D,$0F,$0D,$C8,$4C,$AC,$84,$A9,$80,$9D,$0D,$0D,$D0,$F5
    .byte $C8,$B1,$92,$9D,$D8,$0C,$BD,$65,$0C,$C8,$4C,$AC,$84,$C8,$B1,$92
    .byte $8D,$BC,$0C,$A9,$00,$8D,$C2,$0C,$C8,$4C,$AC,$84
B083_8B15:
    LDA $0C83,X                 ; 8B15
    STA $0C77,X                 ; 8B18
    LDA $0C89,X                 ; 8B1B
    STA $0C7D,X                 ; 8B1E
    JMP B083_8B57               ; 8B21
B083_8B24:
    INY                         ; 8B24
    LDA ($92),Y                 ; 8B25
    CMP #$FF                    ; 8B27
    BNE B083_8B4D               ; 8B29
    INY                         ; 8B2B
    LDA ($92),Y                 ; 8B2C
    STA $0C77,X                 ; 8B2E
    STA $94                     ; 8B31
    INY                         ; 8B33
    LDA ($92),Y                 ; 8B34
    STA $0C7D,X                 ; 8B36
    STA $93                     ; 8B39
    LDA $94                     ; 8B3B
    STA $92                     ; 8B3D
    LDY #$00                    ; 8B3F
B083_8B41:
    LDA $0C65,X                 ; 8B41
    LSR A                       ; 8B44
    BCS B083_8B4A               ; 8B45
    JMP ParseCommandsFormat0    ; 8B47
B083_8B4A:
    JMP ParseCommandsFormat1    ; 8B4A
B083_8B4D:
    INC $0C6B,X                 ; 8B4D
    CMP $0C6B,X                 ; 8B50
    BEQ B083_8B65               ; 8B53
    BCS B083_8B15               ; 8B55
B083_8B57:
    LDY #$00                    ; 8B57
    LDA $0C77,X                 ; 8B59
    STA $92                     ; 8B5C
    LDA $0C7D,X                 ; 8B5E
    STA $93                     ; 8B61
    BNE B083_8B41               ; 8B63
B083_8B65:
    LDA #$00                    ; 8B65
    STA $0C6B,X                 ; 8B67
    LDA $0C65,X                 ; 8B6A
    AND #$F7                    ; 8B6D
    STA $0C65,X                 ; 8B6F
    INY                         ; 8B72
    TYA                         ; 8B73
    CLC                         ; 8B74
    ADC $92                     ; 8B75
    STA $92                     ; 8B77
    LDA #$00                    ; 8B79
    TAY                         ; 8B7B
    ADC $93                     ; 8B7C
    STA $93                     ; 8B7E
    LDA $0C65,X                 ; 8B80
    LSR A                       ; 8B83
    BCS B083_8B89               ; 8B84
    .byte $4C,$AC,$84
B083_8B89:
    LDA $0C65,X                 ; 8B89
    AND #$FB                    ; 8B8C
    STA $0C65,X                 ; 8B8E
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
    .byte $B1,$92,$29,$0F,$9D,$BF,$0C,$C8,$4C,$AC,$84
B083_8BB4:
    INY                         ; 8BB4
    TYA                         ; 8BB5
    CLC                         ; 8BB6
    ADC $92                     ; 8BB7
    STA $0C83,X                 ; 8BB9
    LDA #$00                    ; 8BBC
    ADC $93                     ; 8BBE
    STA $0C89,X                 ; 8BC0
    LDA $0C65,X                 ; 8BC3
    ORA #$08                    ; 8BC6
    STA $0C65,X                 ; 8BC8
    JMP ReadChannelCommands     ; 8BCB
B083_8BCE:
    INY                         ; 8BCE
    LDA $0C65,X                 ; 8BCF
    AND #$DF                    ; 8BD2
    STA $0C65,X                 ; 8BD4
    JMP ReadChannelCommands     ; 8BD7
B083_8BDA:
    LDA $0C65,X                 ; 8BDA
    AND #$20                    ; 8BDD
    BEQ B083_8BE4               ; 8BDF
    JMP B083_8C02               ; 8BE1
B083_8BE4:
    JSR ReadChannelPointer      ; 8BE4
    INY                         ; 8BE7
    TYA                         ; 8BE8
    CLC                         ; 8BE9
    ADC $92                     ; 8BEA
    STA $0C9B,X                 ; 8BEC
    LDA #$00                    ; 8BEF
    TAY                         ; 8BF1
    ADC $93                     ; 8BF2
    STA $0CA1,X                 ; 8BF4
    LDA $0C65,X                 ; 8BF7
    ORA #$20                    ; 8BFA
    STA $0C65,X                 ; 8BFC
    JMP B083_8B57               ; 8BFF
B083_8C02:
    LDA $0C9B,X                 ; 8C02
    STA $92                     ; 8C05
    LDA $0CA1,X                 ; 8C07
    STA $93                     ; 8C0A
    LDA $0C65,X                 ; 8C0C
    AND #$DF                    ; 8C0F
    STA $0C65,X                 ; 8C11
    LDY #$00                    ; 8C14
    JMP ReadChannelCommands     ; 8C16
EndChannelSound:
; clears the channel's sound number $0C59,X and jumps through the per-channel stop table at $8DD5
    LDA $0C59,X                 ; 8C19
    STA $96                     ; 8C1C
    LDA #$00                    ; 8C1E
    STA $0C59,X                 ; 8C20
    TXA                         ; 8C23
    ASL A                       ; 8C24
    TAX                         ; 8C25
    LDA B083_8DD5,X             ; 8C26
    STA $94                     ; 8C29
    INX                         ; 8C2B
    LDA B083_8DD5,X             ; 8C2C
    STA $95                     ; 8C2F
    LDX $0CAA                   ; 8C31
    JMP ($0094)                 ; 8C34
    LDA #$30                    ; 8C37
    JSR GetApuRegOffset         ; 8C39
    BCS B083_8C44               ; 8C3C
    STA SQ1_VOL,X               ; 8C3E
    JSR DelayAfterApuWrite      ; 8C41
B083_8C44:
    LDX $0CAA                   ; 8C44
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
    LDX $0CAF                   ; 8C58
    LDA #$30                    ; 8C5B
    STA SQ1_VOL,X               ; 8C5D
    JSR DelayAfterApuWrite      ; 8C60
    LDA #$7F                    ; 8C63
    STA SQ1_SWEEP,X             ; 8C65
    JSR DelayAfterApuWrite      ; 8C68
    LDA $0C69                   ; 8C6B
    AND #$F9                    ; 8C6E
    STA $0C69                   ; 8C70
    STX $0CDC                   ; 8C73
    LDA $0C59,X                 ; 8C76
    BEQ B083_8C81               ; 8C79
    .byte $AC,$AF,$0C,$20,$1C,$81
B083_8C81:
    LDX $0CAA                   ; 8C81
    RTS                         ; 8C84
    .byte $A9,$30,$8D,$0C,$40,$20,$AB,$8C,$60
AdvanceChannelPointer:
; channel data pointer $0C77/$0C7D,X = ($92) + Y + 1
    INY                         ; 8C8E
    TYA                         ; 8C8F
    CLC                         ; 8C90
    ADC $92                     ; 8C91
    STA $0C77,X                 ; 8C93
    LDA #$00                    ; 8C96
    ADC $93                     ; 8C98
    STA $0C7D,X                 ; 8C9A
    RTS                         ; 8C9D
ReadChannelPointer:
; channel data pointer $0C77/$0C7D,X = the two bytes after ($92),Y
    INY                         ; 8C9E
    LDA ($92),Y                 ; 8C9F
    STA $0C77,X                 ; 8CA1
    INY                         ; 8CA4
    LDA ($92),Y                 ; 8CA5
    STA $0C7D,X                 ; 8CA7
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
    LDA $0D1F                   ; 8CB9
    CMP #$FF                    ; 8CBC
    BEQ B083_8CCC               ; 8CBE
    CMP #$FE                    ; 8CC0
    BEQ HandleStopRequest       ; 8CC2
    JSR PlayRequestedSound      ; 8CC4
    LDA #$FF                    ; 8CC7
    STA $0D1F                   ; 8CC9
B083_8CCC:
    JSR UpdateSoundChannels     ; 8CCC
    RTS                         ; 8CCF
HandleStopRequest:
; clears the six channel sound numbers, SilenceApu, UpdateSoundChannels, request $0D1F = $FF
    LDA #$00                    ; 8CD0
    STA $0C59                   ; 8CD2
    STA $0C5A                   ; 8CD5
    STA $0C5B                   ; 8CD8
    STA $0C5C                   ; 8CDB
    STA $0C5D                   ; 8CDE
    STA $0C5E                   ; 8CE1
    JSR SilenceApu              ; 8CE4
    JSR UpdateSoundChannels     ; 8CE7
    LDA #$FF                    ; 8CEA
    STA $0D1F                   ; 8CEC
    RTS                         ; 8CEF
PlayRequestedSound:
; StartSound with the byte at $909C + request $0D1F
    LDY $0D1F                   ; 8CF0
    LDA B083_909C,Y             ; 8CF3
    JSR StartSound              ; 8CF6
    RTS                         ; 8CF9
    .byte $8D,$1D,$0D,$A9,$3D,$20,$0C,$8D,$AD,$1D,$0D,$20,$45,$80,$A8,$A9
    .byte $07,$60
B083_8D0C:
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
    LDA $0FF0                   ; 8D22
    EOR VT_412C                 ; 8D25
    AND #$80                    ; 8D28
    BEQ B083_8D60               ; 8D2A
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$1F,$AD
    .byte $F1,$0F,$CD,$F4,$0F,$B0,$03,$4C,$F9,$FA,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F,$60,$A9,$00
    .byte $8D,$F1,$0F,$60
B083_8D60:
    LDA $0FF0                   ; 8D60
    BEQ B083_8D6F               ; 8D63
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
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
    STA $0FF2                   ; 8D7D
    STA $0FF3                   ; 8D80
    RTS                         ; 8D83
B083_8D84:
    LDA $0FF2                   ; 8D84
    CLC                         ; 8D87
    ADC #$01                    ; 8D88
    STA $0FF2                   ; 8D8A
    LDA $0FF3                   ; 8D8D
    ADC #$00                    ; 8D90
    STA $0FF3                   ; 8D92
    LDA $0FF3                   ; 8D95
    CMP $0FF7                   ; 8D98
    BCC B083_8DBA               ; 8D9B
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$13,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F
B083_8DBA:
    RTS                         ; 8DBA
B083_8DBB:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B083_8DC7:
    .byte $00,$04,$08,$0C,$00,$0C
B083_8DCD:
    .byte $49,$82,$F5,$82,$09,$83,$5A,$83
B083_8DD5:
    .byte $37,$8C,$37,$8C,$48,$8C,$85,$8C,$58,$8C,$37,$8C
B083_8DE1:
    .byte $34,$89,$5E,$89,$C4,$89,$94,$8B
B083_8DE9:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B083_8E01:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$7F,$90,$00,$05,$7F,$90,$00,$05,$85,$90,$00,$05,$92,$90
    .byte $00,$05,$92,$90
B083_8E45:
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
B083_900F:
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
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B083_909C:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B083_90CC:
    .incbin "baserom.bin", $1070CC, $0F34   ; 12% read by CPU
