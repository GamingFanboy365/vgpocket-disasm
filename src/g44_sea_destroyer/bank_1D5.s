; Sea Destroyer -- bank $1D5, file $3AA000-$3ABFFF, CPU $8000-$9FFF
; code 2177 bytes, CPU data 1242, graphics 0, untouched 5297
.segment "BANK_1D5"

    .incbin "baserom.bin", $3AA000, $062D   ; 67% read by CPU
StopAllSounds:
; clear the sound number of all six channels, then SilenceApu
    LDA #$00                    ; 862D
    STX $94                     ; 862F
    TAX                         ; 8631
B1D5_8632:
    STA $0E19,X                 ; 8632
    INX                         ; 8635
    CPX #$06                    ; 8636
    BCC B1D5_8632               ; 8638
    STA $0E7C                   ; 863A
    LDX $94                     ; 863D
SilenceApu:
; triangle off and on, square/noise volume $30, sweeps $7F (ApuWriteDelay after each write)
    LDA #$0B                    ; 863F
    STA SND_CHN                 ; 8641
    LDA #$00                    ; 8644
    STA TRI_LINEAR              ; 8646
    LDA #$0F                    ; 8649
    STA SND_CHN                 ; 864B
    LDA #$30                    ; 864E
    STA SQ1_VOL                 ; 8650
    JSR ApuWriteDelay           ; 8653
    STA SQ2_VOL                 ; 8656
    JSR ApuWriteDelay           ; 8659
    STA NOISE_VOL               ; 865C
    JSR ApuWriteDelay           ; 865F
    LDA #$7F                    ; 8662
    JSR ApuWriteDelay           ; 8664
    STA SQ1_SWEEP               ; 8667
    JSR ApuWriteDelay           ; 866A
    STA SQ2_SWEEP               ; 866D
    RTS                         ; 8670
PlaySound:
; A = sound number: kept in RAM; >= $37 goes elsewhere, >= $28 StopAllSounds first; then StartSoundTracks
    STA $0E70                   ; 8671
    CMP #$37                    ; 8674
    BCC B1D5_867B               ; 8676
    .byte $4C,$93,$8B
B1D5_867B:
    CMP #$28                    ; 867B
    BCC B1D5_8682               ; 867D
    JSR StopAllSounds           ; 867F
B1D5_8682:
    JMP StartSoundTracks        ; 8682
StartSoundTracks:
; the sound's track list from a pointer table: for each track, if the sound outranks the channel's current one, set the channel's data pointer and reset its state
    STX $96                     ; 8685
    STY $97                     ; 8687
    LDA $0E70                   ; 8689
    ASL A                       ; 868C
    TAY                         ; 868D
    LDA B1D5_96F8,Y             ; 868E
    STA $9A                     ; 8691
    INY                         ; 8693
    LDA B1D5_96F8,Y             ; 8694
    STA $9B                     ; 8697
    LDY #$00                    ; 8699
    LDA ($9A),Y                 ; 869B
    STA $9C                     ; 869D
B1D5_869F:
    INY                         ; 869F
    LDA ($9A),Y                 ; 86A0
    TAX                         ; 86A2
    LDA $0E70                   ; 86A3
    CMP $0E19,X                 ; 86A6
    BCS B1D5_86B0               ; 86A9
    INY                         ; 86AB
    INY                         ; 86AC
    JMP B1D5_8716               ; 86AD
B1D5_86B0:
    INY                         ; 86B0
    LDA ($9A),Y                 ; 86B1
    STA $0E37,X                 ; 86B3
    STA $98                     ; 86B6
    INY                         ; 86B8
    LDA ($9A),Y                 ; 86B9
    STA $0E3D,X                 ; 86BB
    STA $99                     ; 86BE
    LDA #$00                    ; 86C0
    STA $0E2B,X                 ; 86C2
    LDA #$01                    ; 86C5
    STA $0E13,X                 ; 86C7
    CPX #$03                    ; 86CA
    BEQ B1D5_86FA               ; 86CC
    LDA #$F8                    ; 86CE
    STA $0E67,X                 ; 86D0
    CPX #$05                    ; 86D3
    BEQ B1D5_86FA               ; 86D5
    LDA #$00                    ; 86D7
    STA $0E84,X                 ; 86D9
    STA $0E7F,X                 ; 86DC
    STA $0E98,X                 ; 86DF
    CPX #$04                    ; 86E2
    BEQ B1D5_86FA               ; 86E4
    STA $0EA0,X                 ; 86E6
    CPX #$02                    ; 86E9
    BEQ B1D5_86FA               ; 86EB
    STA $0ECB,X                 ; 86ED
    LDA #$01                    ; 86F0
    STA $0EBF,X                 ; 86F2
    LDA #$80                    ; 86F5
    STA $0ECD,X                 ; 86F7
B1D5_86FA:
    STY $94                     ; 86FA
    LDY #$00                    ; 86FC
    LDA ($98),Y                 ; 86FE
    INY                         ; 8700
    CMP #$10                    ; 8701
    BCC B1D5_870A               ; 8703
    CPX #$04                    ; 8705
    BEQ B1D5_870A               ; 8707
    DEY                         ; 8709
B1D5_870A:
    TYA                         ; 870A
    STA $0E25,X                 ; 870B
    LDY $94                     ; 870E
    LDA $0E70                   ; 8710
    STA $0E19,X                 ; 8713
B1D5_8716:
    DEC $9C                     ; 8716
    BMI B1D5_871D               ; 8718
    JMP B1D5_869F               ; 871A
B1D5_871D:
    LDX $96                     ; 871D
    LDY $97                     ; 871F
    RTS                         ; 8721
    .byte $8D,$6F,$0E,$C9,$00,$F0,$03,$4C,$3F,$86,$AD,$1D,$0E,$D0,$0C,$AD
    .byte $19,$0E,$F0,$07,$A2,$00,$A0,$00,$20,$48,$87,$60,$A9,$30,$9D,$00
    .byte $40,$20,$D7,$92,$D0,$12,$BD,$25,$0E,$29,$41,$0D,$7B,$0E,$D0,$EC
    .byte $BD,$6D,$0E,$20,$B2,$88,$A2,$00,$BD,$BB,$0E,$99,$02,$40,$20,$D7
    .byte $92,$BD,$67,$0E,$09,$08,$99,$03,$40,$4C,$D7,$92,$AD,$7C,$0E,$F0
    .byte $11,$EE,$82,$0E,$AD,$82,$0E,$CD,$7C,$0E,$D0,$06,$A9,$00,$8D,$82
    .byte $0E,$60,$AD,$12,$0E,$CD,$7B,$0E,$F0,$03,$20,$22,$87
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for each channel that has a sound
    LDX #$00                    ; 878F
    LDY #$00                    ; 8791
B1D5_8793:
    STX $0E6A                   ; 8793
    STY $0E6F                   ; 8796
    LDA $0E19,X                 ; 8799
    BEQ B1D5_87A1               ; 879C
    JSR UpdateSoundChannel      ; 879E
B1D5_87A1:
    INX                         ; 87A1
    CPX #$06                    ; 87A2
    BEQ B1D5_87AD               ; 87A4
    LDA B1D5_93F3,X             ; 87A6
    TAY                         ; 87A9
    JMP B1D5_8793               ; 87AA
B1D5_87AD:
    RTS                         ; 87AD
UpdateSoundChannel:
; count down the channel's note timer and read its next commands, or run its envelope
    JSR B1D5_9338               ; 87AE
    LDA $0E7B                   ; 87B1
    BEQ B1D5_87BD               ; 87B4
    .byte $BD,$19,$0E,$C9,$27,$D0,$F0
B1D5_87BD:
    DEC $0E13,X                 ; 87BD
    BNE B1D5_87D4               ; 87C0
    LDY #$00                    ; 87C2
    LDA $0E37,X                 ; 87C4
    STA $92                     ; 87C7
    LDA $0E3D,X                 ; 87C9
    STA $93                     ; 87CC
    LDA $0E25,X                 ; 87CE
    JMP B1D5_8AD2               ; 87D1
B1D5_87D4:
    CPX #$02                    ; 87D4
    BEQ B1D5_8849               ; 87D6
    BCS B1D5_87AD               ; 87D8
    .byte $BD,$25,$0E,$29,$41,$D0,$CC,$BD,$CD,$0E,$30,$24,$BD,$1F,$0E,$85
    .byte $94,$BD,$CD,$0E,$29,$10,$F0,$05,$A5,$94,$0A,$85,$94,$BD,$13,$0E
    .byte $38,$E5,$94,$F0,$3A,$B0,$F9,$BD,$25,$0E,$29,$06,$C9,$06,$F0,$0F
    .byte $BD,$84,$0E,$29,$10,$F0,$08,$DE,$BF,$0E,$D0,$03,$FE,$BF,$0E,$DE
    .byte $AB,$0E,$D0,$1A,$FE,$AB,$0E,$20,$3C,$89,$BD,$25,$0E,$29,$06,$A8
    .byte $B9,$F9,$93,$85,$94,$C8,$B9,$F9,$93,$85,$95,$6C,$94,$00,$60,$BD
    .byte $A3,$0E,$85,$9E,$BD,$A6,$0E,$85,$9F,$20,$5E,$8E,$4C,$01,$88
B1D5_8849:
    INC $0E76                   ; 8849
    LDA $0E76                   ; 884C
    AND #$40                    ; 884F
    BNE B1D5_8874               ; 8851
    LDA $0E76                   ; 8853
    AND #$0F                    ; 8856
    BNE B1D5_8874               ; 8858
    LDA $0E73,X                 ; 885A
    BEQ B1D5_8874               ; 885D
    CMP #$80                    ; 885F
    BCS B1D5_8874               ; 8861
    LDA $0E9B                   ; 8863
    SEC                         ; 8866
    SBC #$40                    ; 8867
    BCC B1D5_8874               ; 8869
    STA $0E9B                   ; 886B
    STA TRI_LINEAR              ; 886E
    JSR ApuWriteDelay           ; 8871
B1D5_8874:
    RTS                         ; 8874
StepVolumeEnvelope:
; envelope table entry for the channel: duration in the high nibble, volume in the low, $FE loops; volume | duty to the channel's volume register
    LDA $0EA9,X                 ; 8875
    ASL A                       ; 8878
    TAY                         ; 8879
    LDA B1D5_9471,Y             ; 887A
    STA $94                     ; 887D
    INY                         ; 887F
    LDA B1D5_9471,Y             ; 8880
    STA $95                     ; 8883
B1D5_8885:
    LDA $0EAD,X                 ; 8885
    TAY                         ; 8888
    LDA ($94),Y                 ; 8889
    CMP #$FB                    ; 888B
    BCS B1D5_88EA               ; 888D
    CMP #$10                    ; 888F
    BCC B1D5_889A               ; 8891
    LSR A                       ; 8893
    LSR A                       ; 8894
    LSR A                       ; 8895
    LSR A                       ; 8896
    STA $0EAB,X                 ; 8897
B1D5_889A:
    INC $0EAD,X                 ; 889A
    LDA ($94),Y                 ; 889D
    AND #$0F                    ; 889F
    BEQ B1D5_88AF               ; 88A1
    SEC                         ; 88A3
    SBC $0ED1,X                 ; 88A4
    BCC B1D5_88AD               ; 88A7
    BEQ B1D5_88AD               ; 88A9
    BNE B1D5_88AF               ; 88AB
B1D5_88AD:
    .byte $A9,$01
B1D5_88AF:
    STA $0E6D,X                 ; 88AF
    ORA $0E6D,X                 ; 88B2
    BEQ B1D5_88BF               ; 88B5
    SEC                         ; 88B7
    SBC $0E7F,X                 ; 88B8
    BCC B1D5_88DC               ; 88BB
    BEQ B1D5_88DC               ; 88BD
B1D5_88BF:
    STA $94                     ; 88BF
    LDA $0E84,X                 ; 88C1
    AND #$20                    ; 88C4
    BNE B1D5_88E0               ; 88C6
    LDA $94                     ; 88C8
    ORA $0E79,X                 ; 88CA
B1D5_88CD:
    JSR GetChannelRegOffset     ; 88CD
    BCS B1D5_88D8               ; 88D0
    STA SQ1_VOL,X               ; 88D2
    JSR ApuWriteDelay           ; 88D5
B1D5_88D8:
    LDX $0E6A                   ; 88D8
    RTS                         ; 88DB
B1D5_88DC:
    LDA #$01                    ; 88DC
    BNE B1D5_88BF               ; 88DE
B1D5_88E0:
    LDA $0ECB,X                 ; 88E0
    AND #$F0                    ; 88E3
    ORA $94                     ; 88E5
    JMP B1D5_88CD               ; 88E7
B1D5_88EA:
    CMP #$FE                    ; 88EA
    BEQ B1D5_88FC               ; 88EC
    BCS B1D5_896F               ; 88EE
    INC $0EAD,X                 ; 88F0
    LDA $0EAD,X                 ; 88F3
    STA $0EB1,X                 ; 88F6
    JMP B1D5_8885               ; 88F9
B1D5_88FC:
    INY                         ; 88FC
    INC $0EAF,X                 ; 88FD
    LDA ($94),Y                 ; 8900
    CMP $0EAF,X                 ; 8902
    BNE B1D5_8918               ; 8905
    LDA #$00                    ; 8907
    STA $0EAF,X                 ; 8909
    STA $0EB1,X                 ; 890C
    INC $0EAD,X                 ; 890F
    INC $0EAD,X                 ; 8912
    JMP B1D5_8885               ; 8915
B1D5_8918:
    LDA $0EB1,X                 ; 8918
    STA $0EAD,X                 ; 891B
    JMP B1D5_8885               ; 891E
    .byte $DE,$AD,$0E,$30,$49,$DE,$6D,$0E,$30,$06,$BD,$6D,$0E,$4C,$AF,$88
    .byte $FE,$6D,$0E,$60,$BD,$25,$0E,$29,$02,$D0,$4A,$BD,$25,$0E,$29,$06
    .byte $C9,$06,$F0,$34,$BD,$13,$0E,$DD,$B3,$0E,$B0,$2C,$BD,$25,$0E,$09
    .byte $06,$9D,$25,$0E,$BD,$CB,$0E,$29,$0C,$D0,$1E,$4C,$5F,$89,$BD,$CB
    .byte $0E,$29,$02,$F0,$08,$BD,$84,$0E,$09,$20,$9D,$84,$0E,$60
B1D5_896F:
    LDA $0E25,X                 ; 896F
    ORA #$04                    ; 8972
    AND #$FD                    ; 8974
    STA $0E25,X                 ; 8976
    RTS                         ; 8979
    .byte $4A,$4A,$85,$94,$20,$5F,$89,$A5,$94,$4C,$AF,$88,$BD,$CD,$0E,$30
    .byte $2A,$84,$94,$BD,$CD,$0E,$29,$0F,$85,$96,$BD,$CF,$0E,$38,$E9,$01
    .byte $29,$03,$38,$E5,$96,$29,$03,$E0,$01,$D0,$02,$09,$04,$A8,$B9,$D3
    .byte $0E,$85,$9E,$B9,$DB,$0E,$85,$9F,$20,$31,$8E,$BD,$CB,$0E,$29,$0C
    .byte $D0,$BD,$BD,$A9,$0E,$30,$25,$BD,$AD,$0E,$30,$20,$DE,$B9,$0E,$F0
    .byte $03,$4C,$75,$88,$FE,$D1,$0E,$BD,$D1,$0E,$C9,$10,$90,$05,$A9,$0F
    .byte $9D,$D1,$0E,$BD,$B7,$0E,$9D,$B9,$0E,$4C,$75,$88,$DE,$B9,$0E,$D0
    .byte $8E,$BD,$B7,$0E,$9D,$B9,$0E,$DE,$6D,$0E,$30,$09,$A9,$01,$DD,$6D
    .byte $0E,$F0,$02,$B0,$06,$BD,$6D,$0E,$4C,$B2,$88,$FE,$6D,$0E,$60,$BD
    .byte $C3,$0E,$0A,$A8,$B9,$71,$94,$85,$94,$C8,$B9,$71,$94,$85,$95,$BD
    .byte $C5,$0E,$A8,$B1,$94,$C9,$FB,$B0,$72,$C9,$10,$90,$07,$4A,$4A,$4A
    .byte $4A,$9D,$BF,$0E,$FE,$C5,$0E,$B1,$94,$29,$0F,$85,$94,$C9,$08,$B0
    .byte $07,$20,$50,$8A,$20,$65,$8A,$60,$A9,$10,$38,$E5,$94,$85,$94,$20
    .byte $50,$8A,$20,$7B,$8A,$60,$BD,$C1,$0E,$AA,$A5,$94,$CA,$F0,$06,$18
    .byte $65,$94,$4C,$56,$8A,$AE,$6A,$0E,$85,$94,$60,$18,$7D,$A3,$0E,$85
    .byte $9E,$90,$08,$BD,$A6,$0E,$85,$9F,$E6,$9F,$60,$BD,$A6,$0E,$85,$9F
    .byte $60,$BD,$A3,$0E,$38,$E5,$94,$B0,$0A,$85,$9E,$BD,$A6,$0E,$85,$9F
    .byte $C6,$9F,$60,$85,$9E,$BD,$A6,$0E,$85,$9F,$60,$C9,$FE,$F0,$0E,$B0
    .byte $31,$FE,$C5,$0E,$BD,$C5,$0E,$9D,$C7,$0E,$4C,$09,$8A,$C8,$FE,$C9
    .byte $0E,$B1,$94,$DD,$C9,$0E,$D0,$11,$A9,$00,$9D,$C9,$0E,$9D,$C7,$0E
    .byte $FE,$C5,$0E,$FE,$C5,$0E,$4C,$09,$8A,$BD,$C7,$0E,$9D,$C5,$0E,$4C
    .byte $09,$8A,$A9,$FF,$9D,$BF,$0E,$60
B1D5_8AD2:
    LSR A                       ; 8AD2
    BCC B1D5_8AD8               ; 8AD3
    JMP B1D5_8BC4               ; 8AD5
B1D5_8AD8:
    LDA $0E6A                   ; 8AD8
    CMP #$03                    ; 8ADB
    BEQ B1D5_8B05               ; 8ADD
    LDA ($92),Y                 ; 8ADF
    AND #$F0                    ; 8AE1
    CMP #$C0                    ; 8AE3
    BCS B1D5_8AEA               ; 8AE5
    JMP B1D5_8D58               ; 8AE7
B1D5_8AEA:
    AND #$30                    ; 8AEA
    LSR A                       ; 8AEC
    LSR A                       ; 8AED
    LSR A                       ; 8AEE
    TAX                         ; 8AEF
    LDA B1D5_940D,X             ; 8AF0
    STA $94                     ; 8AF3
    INX                         ; 8AF5
    LDA B1D5_940D,X             ; 8AF6
    STA $95                     ; 8AF9
    LDX $0E6A                   ; 8AFB
    LDA ($92),Y                 ; 8AFE
    AND #$0F                    ; 8B00
    JMP ($0094)                 ; 8B02
B1D5_8B05:
    LDA ($92),Y                 ; 8B05
    AND #$F0                    ; 8B07
    CMP #$F0                    ; 8B09
    BNE B1D5_8B1B               ; 8B0B
    LDA ($92),Y                 ; 8B0D
    AND #$0F                    ; 8B0F
    CMP #$0B                    ; 8B11
    BCS B1D5_8B18               ; 8B13
    JMP SetNoteLengthFromCommand; 8B15
B1D5_8B18:
    JMP B1D5_91C0               ; 8B18
B1D5_8B1B:
    CMP #$E0                    ; 8B1B
    BEQ B1D5_8B61               ; 8B1D
    CMP #$D0                    ; 8B1F
    BEQ B1D5_8B26               ; 8B21
    JMP SetNoteLengthFromCommand; 8B23
B1D5_8B26:
    LDA ($92),Y                 ; 8B26
    AND #$0F                    ; 8B28
    STA $0E1F,X                 ; 8B2A
    LDA $0E25,X                 ; 8B2D
    AND #$7F                    ; 8B30
    STA $0E25,X                 ; 8B32
    INY                         ; 8B35
    JMP B1D5_8B05               ; 8B36
B1D5_8B39:
    LDA ($92),Y                 ; 8B39
    LSR A                       ; 8B3B
    LSR A                       ; 8B3C
    LSR A                       ; 8B3D
    LSR A                       ; 8B3E
    CMP #$0F                    ; 8B3F
    BNE B1D5_8B49               ; 8B41
    LDA #$0F                    ; 8B43
    STA SND_CHN                 ; 8B45
    RTS                         ; 8B48
B1D5_8B49:
    CMP #$0C                    ; 8B49
    BNE B1D5_8B4E               ; 8B4B
    RTS                         ; 8B4D
B1D5_8B4E:
    TAX                         ; 8B4E
    LDA $0E28                   ; 8B4F
    BMI B1D5_8B8C               ; 8B52
    LDA B1D5_93E7,X             ; 8B54
    LDX $0E6A                   ; 8B57
    .byte $C9,$37,$B0,$35,$4C,$26,$93
B1D5_8B61:
    LDA $0E25,X                 ; 8B61
    ORA #$80                    ; 8B64
    STA $0E25,X                 ; 8B66
    LDA ($92),Y                 ; 8B69
    AND #$0F                    ; 8B6B
    CMP #$04                    ; 8B6D
    BNE B1D5_8B7A               ; 8B6F
    LDA #$03                    ; 8B71
    STA $0E96                   ; 8B73
B1D5_8B76:
    INY                         ; 8B76
    JMP B1D5_8B05               ; 8B77
B1D5_8B7A:
    CMP #$03                    ; 8B7A
    BNE B1D5_8B83               ; 8B7C
    LDA #$0F                    ; 8B7E
    STA $0E96                   ; 8B80
B1D5_8B83:
    BNE B1D5_8B76               ; 8B83
    LDA #$1B                    ; 8B85
    STA $0E96                   ; 8B87
    BNE B1D5_8B76               ; 8B8A
B1D5_8B8C:
    TXA                         ; 8B8C
    CLC                         ; 8B8D
    ADC $0E96                   ; 8B8E
    BNE B1D5_8B9C               ; 8B91
    SEC                         ; 8B93
    SBC #$35                    ; 8B94
    STA $0E70                   ; 8B96
    LDA $0E70                   ; 8B99
B1D5_8B9C:
    ASL A                       ; 8B9C
    ASL A                       ; 8B9D
    TAX                         ; 8B9E
    LDA #$0F                    ; 8B9F
    STA SND_CHN                 ; 8BA1
    LDA B1D5_963B,X             ; 8BA4
    STA DMC_FREQ                ; 8BA7
    LDA B1D5_963C,X             ; 8BAA
    STA DMC_RAW                 ; 8BAD
    LDA B1D5_963D,X             ; 8BB0
    STA DMC_START               ; 8BB3
    LDA B1D5_963E,X             ; 8BB6
    STA DMC_LEN                 ; 8BB9
    LDA #$1F                    ; 8BBC
    STA SND_CHN                 ; 8BBE
    LDX #$03                    ; 8BC1
    RTS                         ; 8BC3
B1D5_8BC4:
    LDA ($92),Y                 ; 8BC4
    CMP #$E6                    ; 8BC6
    BCS B1D5_8BCD               ; 8BC8
    JMP B1D5_8BE2               ; 8BCA
B1D5_8BCD:
    CMP #$F0                    ; 8BCD
    BCC B1D5_8BDE               ; 8BCF
    AND #$0F                    ; 8BD1
    CMP #$0B                    ; 8BD3
    BCC B1D5_8BDA               ; 8BD5
    JMP B1D5_91C0               ; 8BD7
B1D5_8BDA:
    LDA ($92),Y                 ; 8BDA
    BNE B1D5_8BE2               ; 8BDC
B1D5_8BDE:
    CPX #$05                    ; 8BDE
    BEQ B1D5_8BE2               ; 8BE0
B1D5_8BE2:
    AND #$F0                    ; 8BE2
    CMP #$00                    ; 8BE4
    BNE B1D5_8C5B               ; 8BE6
    LDA ($92),Y                 ; 8BE8
    AND #$0F                    ; 8BEA
    BNE B1D5_8BF1               ; 8BEC
    JMP B1D5_8C5B               ; 8BEE
B1D5_8BF1:
    STA $0E1F,X                 ; 8BF1
    LDA $0E25,X                 ; 8BF4
    AND #$F9                    ; 8BF7
    STA $0E25,X                 ; 8BF9
    INY                         ; 8BFC
    LDA ($92),Y                 ; 8BFD
    CPX #$02                    ; 8BFF
    BEQ B1D5_8C49               ; 8C01
    CPX #$05                    ; 8C03
    BNE B1D5_8C0F               ; 8C05
    LDA #$30                    ; 8C07
    STA $0E79,X                 ; 8C09
    JMP B1D5_8C53               ; 8C0C
B1D5_8C0F:
    STA $0E79,X                 ; 8C0F
    INY                         ; 8C12
    LDA ($92),Y                 ; 8C13
    CMP #$88                    ; 8C15
    BEQ B1D5_8C3C               ; 8C17
    LDA $0E25,X                 ; 8C19
    ORA #$80                    ; 8C1C
    STA $0E25,X                 ; 8C1E
    LDA ($92),Y                 ; 8C21
B1D5_8C23:
    CPX #$04                    ; 8C23
    BNE B1D5_8C2A               ; 8C25
    STA $0E8C                   ; 8C27
B1D5_8C2A:
    JSR GetChannelRegOffset     ; 8C2A
    BCS B1D5_8C35               ; 8C2D
    STA SQ1_SWEEP,X             ; 8C2F
    JSR ApuWriteDelay           ; 8C32
B1D5_8C35:
    LDX $0E6A                   ; 8C35
    INY                         ; 8C38
B1D5_8C39:
    JMP B1D5_8BC4               ; 8C39
B1D5_8C3C:
    LDA $0E25,X                 ; 8C3C
    AND #$7F                    ; 8C3F
    STA $0E25,X                 ; 8C41
    LDA #$7F                    ; 8C44
    JMP B1D5_8C23               ; 8C46
B1D5_8C49:
    STA TRI_LINEAR              ; 8C49
    JSR ApuWriteDelay           ; 8C4C
    INY                         ; 8C4F
    JMP B1D5_8BC4               ; 8C50
B1D5_8C53:
    CMP #$00                    ; 8C53
    BNE B1D5_8C39               ; 8C55
    .byte $C8,$4C,$C4,$8B
B1D5_8C5B:
    CPX #$05                    ; 8C5B
    BNE B1D5_8C66               ; 8C5D
    LDA ($92),Y                 ; 8C5F
    CMP #$10                    ; 8C61
    BNE B1D5_8C66               ; 8C63
    .byte $C8
B1D5_8C66:
    LDA $0E1F,X                 ; 8C66
    STA $0E13,X                 ; 8C69
    LDA ($92),Y                 ; 8C6C
    CPX #$02                    ; 8C6E
    BEQ B1D5_8C95               ; 8C70
    LSR A                       ; 8C72
    LSR A                       ; 8C73
    LSR A                       ; 8C74
    LSR A                       ; 8C75
    STA $0E73,X                 ; 8C76
    CPX #$05                    ; 8C79
    BEQ B1D5_8C87               ; 8C7B
    LDA $0E79,X                 ; 8C7D
    AND #$10                    ; 8C80
    BEQ B1D5_8CB1               ; 8C82
    LDA $0E73,X                 ; 8C84
B1D5_8C87:
    ORA $0E79,X                 ; 8C87
B1D5_8C8A:
    JSR GetChannelRegOffset     ; 8C8A
    BCS B1D5_8C95               ; 8C8D
    STA SQ1_VOL,X               ; 8C8F
    JSR ApuWriteDelay           ; 8C92
B1D5_8C95:
    LDX $0E6A                   ; 8C95
    LDA ($92),Y                 ; 8C98
    AND #$0F                    ; 8C9A
    CPX #$05                    ; 8C9C
    BEQ B1D5_8CA9               ; 8C9E
    STA $9F                     ; 8CA0
    LDA ($92),Y                 ; 8CA2
    BEQ B1D5_8CA9               ; 8CA4
    INY                         ; 8CA6
    LDA ($92),Y                 ; 8CA7
B1D5_8CA9:
    STA $9E                     ; 8CA9
    JSR B1D5_8E00               ; 8CAB
    JMP SetTrackPointerAfterY   ; 8CAE
B1D5_8CB1:
    LDA $0E79,X                 ; 8CB1
    JMP B1D5_8C8A               ; 8CB4
B1D5_8CB7:
    LDA ($92),Y                 ; 8CB7
    AND #$0F                    ; 8CB9
    TAX                         ; 8CBB
    INX                         ; 8CBC
    LDA #$00                    ; 8CBD
    STA $0E76                   ; 8CBF
    LDA $0E75                   ; 8CC2
    STA $94                     ; 8CC5
    BEQ B1D5_8CE0               ; 8CC7
    CMP #$80                    ; 8CC9
    BCS B1D5_8CF7               ; 8CCB
    INC $94                     ; 8CCD
    LDA $94                     ; 8CCF
B1D5_8CD1:
    DEX                         ; 8CD1
    BEQ B1D5_8CDC               ; 8CD2
    CLC                         ; 8CD4
    ADC $94                     ; 8CD5
    BCS B1D5_8CE0               ; 8CD7
    JMP B1D5_8CD1               ; 8CD9
B1D5_8CDC:
    CMP #$80                    ; 8CDC
    BCC B1D5_8CE2               ; 8CDE
B1D5_8CE0:
    .byte $A9,$90
B1D5_8CE2:
    STA TRI_LINEAR              ; 8CE2
    JSR ApuWriteDelay           ; 8CE5
    STA $0E9B                   ; 8CE8
    LDX $0E6A                   ; 8CEB
    LDA $0E84,X                 ; 8CEE
    BPL B1D5_8CF4               ; 8CF1
    .byte $60
B1D5_8CF4:
    JMP B1D5_8D95               ; 8CF4
B1D5_8CF7:
    SEC                         ; 8CF7
    SBC #$80                    ; 8CF8
    JMP B1D5_8CE2               ; 8CFA
B1D5_8CFD:
    LDA #$01                    ; 8CFD
    STA $0EAB,X                 ; 8CFF
    LDA $0E73,X                 ; 8D02
    JSR B1D5_88AF               ; 8D05
    LDA $0EA9,X                 ; 8D08
    AND #$0F                    ; 8D0B
    STA $0EAD,X                 ; 8D0D
    LDA $0E25,X                 ; 8D10
    AND #$BB                    ; 8D13
    ORA #$02                    ; 8D15
    STA $0E25,X                 ; 8D17
    LDA $0E84,X                 ; 8D1A
    AND #$DF                    ; 8D1D
    STA $0E84,X                 ; 8D1F
    JMP B1D5_8D95               ; 8D22
B1D5_8D25:
    LDA $0E84,X                 ; 8D25
    AND #$DF                    ; 8D28
    STA $0E84,X                 ; 8D2A
    LDA $0ECB,X                 ; 8D2D
    LSR A                       ; 8D30
    BCC B1D5_8D3B               ; 8D31
    .byte $BD,$84,$0E,$09,$20,$9D,$84,$0E
B1D5_8D3B:
    RTS                         ; 8D3B
B1D5_8D3C:
    AND #$7F                    ; 8D3C
    STA $96                     ; 8D3E
    TXA                         ; 8D40
    SEC                         ; 8D41
    SBC $96                     ; 8D42
    BCS B1D5_8DAE               ; 8D44
    SEC                         ; 8D46
    SBC #$E8                    ; 8D47
    TAX                         ; 8D49
    LDA B1D5_9415,X             ; 8D4A
    STA $9E                     ; 8D4D
    INX                         ; 8D4F
    LDA B1D5_9415,X             ; 8D50
    STA $9F                     ; 8D53
    JMP B1D5_8DBA               ; 8D55
B1D5_8D58:
    JSR SetNoteLengthFromCommand; 8D58
    CPX #$02                    ; 8D5B
    BNE B1D5_8D62               ; 8D5D
    JMP B1D5_8CB7               ; 8D5F
B1D5_8D62:
    JSR B1D5_8D25               ; 8D62
    LDA $0EA9,X                 ; 8D65
    BMI B1D5_8CFD               ; 8D68
    LDA #$00                    ; 8D6A
    STA $0ED1,X                 ; 8D6C
    STA $0EAD,X                 ; 8D6F
    STA $0EB1,X                 ; 8D72
    STA $0EAF,X                 ; 8D75
    STA $0EAB,X                 ; 8D78
    INC $0EAB,X                 ; 8D7B
    STY $96                     ; 8D7E
    JSR StepVolumeEnvelope      ; 8D80
    LDY $96                     ; 8D83
    LDA $0E25,X                 ; 8D85
    AND #$B9                    ; 8D88
    STA $0E25,X                 ; 8D8A
    LDA $0E84,X                 ; 8D8D
    AND #$DF                    ; 8D90
    STA $0E84,X                 ; 8D92
B1D5_8D95:
    LDA ($92),Y                 ; 8D95
    AND #$F0                    ; 8D97
    LSR A                       ; 8D99
    LSR A                       ; 8D9A
    LSR A                       ; 8D9B
    TAX                         ; 8D9C
    TYA                         ; 8D9D
    PHA                         ; 8D9E
    LDY $0E6A                   ; 8D9F
    LDA $0EA0,Y                 ; 8DA2
    BEQ B1D5_8DAF               ; 8DA5
    BMI B1D5_8D3C               ; 8DA7
    TXA                         ; 8DA9
    CLC                         ; 8DAA
    ADC $0EA0,Y                 ; 8DAB
B1D5_8DAE:
    TAX                         ; 8DAE
B1D5_8DAF:
    LDA B1D5_942D,X             ; 8DAF
    STA $9E                     ; 8DB2
    INX                         ; 8DB4
    LDA B1D5_942D,X             ; 8DB5
    STA $9F                     ; 8DB8
B1D5_8DBA:
    PLA                         ; 8DBA
    TAY                         ; 8DBB
    LDX $0E6A                   ; 8DBC
    LDA $0E9D,X                 ; 8DBF
    TAX                         ; 8DC2
B1D5_8DC3:
    CPX #$05                    ; 8DC3
    BEQ B1D5_8DCE               ; 8DC5
    LSR $9F                     ; 8DC7
    ROR $9E                     ; 8DC9
    INX                         ; 8DCB
    BNE B1D5_8DC3               ; 8DCC
B1D5_8DCE:
    LDX $0E6A                   ; 8DCE
    LDA $9E                     ; 8DD1
    STA $0EA3,X                 ; 8DD3
    LDA $9F                     ; 8DD6
    STA $0EA6,X                 ; 8DD8
    CPX #$02                    ; 8DDB
    BEQ B1D5_8DFA               ; 8DDD
    LDA $0ECD,X                 ; 8DDF
    BMI B1D5_8DE7               ; 8DE2
    .byte $20,$5E,$8E
B1D5_8DE7:
    LDA $0E84,X                 ; 8DE7
    AND #$10                    ; 8DEA
    BEQ B1D5_8DFA               ; 8DEC
    .byte $BD,$BD,$0E,$D0,$07,$98,$48,$20,$09,$8A,$68,$A8
B1D5_8DFA:
    JSR B1D5_8E00               ; 8DFA
    JMP SetTrackPointerAfterY   ; 8DFD
B1D5_8E00:
    CPX #$05                    ; 8E00
    BEQ B1D5_8E31               ; 8E02
    JSR B1D5_8EA4               ; 8E04
    CPX #$02                    ; 8E07
    BEQ B1D5_8E31               ; 8E09
    LDA $0E84,X                 ; 8E0B
    AND #$10                    ; 8E0E
    BEQ B1D5_8E1A               ; 8E10
    .byte $BD,$BF,$0E,$C9,$FF,$D0,$01,$60
B1D5_8E1A:
    LDA $9F                     ; 8E1A
    CMP $0E67,X                 ; 8E1C
    BNE B1D5_8E33               ; 8E1F
    LDA $0E25,X                 ; 8E21
    AND #$81                    ; 8E24
    CMP #$81                    ; 8E26
    BEQ B1D5_8E31               ; 8E28
    .byte $BD,$79,$0E,$29,$10,$D0,$12
B1D5_8E31:
    LDA $9F                     ; 8E31
B1D5_8E33:
    STA $0E67,X                 ; 8E33
    ORA #$08                    ; 8E36
    JSR GetChannelRegOffset     ; 8E38
    BCS B1D5_8E43               ; 8E3B
    STA SQ1_HI,X                ; 8E3D
    JSR ApuWriteDelay           ; 8E40
B1D5_8E43:
    LDA $9E                     ; 8E43
    LDX $0E6A                   ; 8E45
    CPX #$02                    ; 8E48
    BCS B1D5_8E4F               ; 8E4A
    STA $0EBB,X                 ; 8E4C
B1D5_8E4F:
    JSR GetChannelRegOffset     ; 8E4F
    BCS B1D5_8E5A               ; 8E52
    STA SQ1_LO,X                ; 8E54
    JSR ApuWriteDelay           ; 8E57
B1D5_8E5A:
    LDX $0E6A                   ; 8E5A
    RTS                         ; 8E5D
    .byte $84,$94,$BD,$CF,$0E,$E0,$01,$D0,$02,$09,$04,$A8,$A5,$9F,$99,$DB
    .byte $0E,$A5,$9E,$99,$D3,$0E,$BD,$CD,$0E,$29,$40,$F0,$1B,$BD,$CD,$0E
    .byte $29,$BF,$9D,$CD,$0E,$A9,$03,$85,$96,$C8,$A5,$9F,$99,$DB,$0E,$A5
    .byte $9E,$99,$D3,$0E,$C6,$96,$D0,$F1,$A4,$94,$FE,$CF,$0E,$BD,$CF,$0E
    .byte $29,$03,$9D,$CF,$0E,$60
B1D5_8EA4:
    LDA $0E98,X                 ; 8EA4
    STA $94                     ; 8EA7
    BEQ B1D5_8EBC               ; 8EA9
    .byte $10,$10,$29,$7F,$85,$94,$A5,$9E,$18,$65,$94,$85,$9E,$90,$02,$E6
    .byte $9F
B1D5_8EBC:
    RTS                         ; 8EBC
    .byte $A5,$9E,$38,$E5,$94,$85,$9E,$B0,$02,$C6,$9F,$60
B1D5_8EC9:
    JSR SetTrackPointerAfterY   ; 8EC9
    DEY                         ; 8ECC
    JMP B1D5_8B39               ; 8ECD
SetNoteLengthFromCommand:
; low nibble of the current command byte times the channel's base length -> note timer
    LDA ($92),Y                 ; 8ED0
    AND #$0F                    ; 8ED2
    STA $94                     ; 8ED4
    BEQ B1D5_8EE5               ; 8ED6
    LDA $0E1F,X                 ; 8ED8
B1D5_8EDB:
    CLC                         ; 8EDB
    ADC $0E1F,X                 ; 8EDC
    DEC $94                     ; 8EDF
    BNE B1D5_8EDB               ; 8EE1
    BEQ B1D5_8EE8               ; 8EE3
B1D5_8EE5:
    .byte $BD,$1F,$0E
B1D5_8EE8:
    STA $0E13,X                 ; 8EE8
    CPX #$02                    ; 8EEB
    BCS B1D5_8F0A               ; 8EED
    LDA $0E84,X                 ; 8EEF
    AND #$10                    ; 8EF2
    BEQ B1D5_8F0A               ; 8EF4
    .byte $BD,$BD,$0E,$9D,$BF,$0E,$FE,$BF,$0E,$A9,$00,$9D,$C5,$0E,$9D,$C9
    .byte $0E,$9D,$C7,$0E
B1D5_8F0A:
    CPX #$02                    ; 8F0A
    BEQ B1D5_8F20               ; 8F0C
    CPX #$03                    ; 8F0E
    BEQ B1D5_8EC9               ; 8F10
    LDA $0EB5,X                 ; 8F12
    JSR ScaleNoteLength         ; 8F15
    STA $0EB3,X                 ; 8F18
    LDA #$01                    ; 8F1B
    STA $0EB9,X                 ; 8F1D
B1D5_8F20:
    RTS                         ; 8F20
ScaleNoteLength:
; A & $0F times the note timer, divided by 16
    AND #$0F                    ; 8F21
    STA $94                     ; 8F23
    LDA #$00                    ; 8F25
    STA $96                     ; 8F27
    STA $97                     ; 8F29
B1D5_8F2B:
    DEC $94                     ; 8F2B
    BMI B1D5_8F3D               ; 8F2D
    CLC                         ; 8F2F
    LDA $0E13,X                 ; 8F30
    ADC $96                     ; 8F33
    STA $96                     ; 8F35
    BCC B1D5_8F2B               ; 8F37
    .byte $E6,$97,$D0,$EE
B1D5_8F3D:
    ASL A                       ; 8F3D
    ROL $97                     ; 8F3E
    ASL A                       ; 8F40
    ROL $97                     ; 8F41
    ASL A                       ; 8F43
    ROL $97                     ; 8F44
    ASL A                       ; 8F46
    ROL $97                     ; 8F47
    LDA $97                     ; 8F49
    RTS                         ; 8F4B
GetChannelRegOffset:
; X = channel -> APU register offset from a table (0,4,8,C,0,C); always returns with carry clear
    PHA                         ; 8F4C
    CPX #$00                    ; 8F4D
    BEQ B1D5_8F58               ; 8F4F
B1D5_8F51:
    CLC                         ; 8F51
    LDA B1D5_93F3,X             ; 8F52
    TAX                         ; 8F55
    PLA                         ; 8F56
    RTS                         ; 8F57
B1D5_8F58:
    LDA $0E1D                   ; 8F58
    BEQ B1D5_8F51               ; 8F5B
    .byte $38,$D0,$F2,$20,$D4,$8E,$A9,$00,$E0,$02,$D0,$06,$20,$74,$92,$4C
    .byte $7C,$8F,$A9,$30,$20,$4C,$8F,$B0,$06,$9D,$00,$40,$20,$D7,$92,$AE
    .byte $6A,$0E,$BD,$25,$0E,$09,$40,$9D,$25,$0E,$4C,$BA,$92
    STA $0E1F,X                 ; 8F8A
    INY                         ; 8F8D
    LDA ($92),Y                 ; 8F8E
    CPX #$02                    ; 8F90
    BEQ B1D5_8FE9               ; 8F92
    AND #$F0                    ; 8F94
    STA $0E79,X                 ; 8F96
    LDA ($92),Y                 ; 8F99
    AND #$0F                    ; 8F9B
    STA $0E73,X                 ; 8F9D
    INY                         ; 8FA0
    LDA ($92),Y                 ; 8FA1
    AND #$40                    ; 8FA3
    BNE B1D5_8FAC               ; 8FA5
    LDA ($92),Y                 ; 8FA7
    JMP B1D5_8FB8               ; 8FA9
B1D5_8FAC:
    LDA $0E84,X                 ; 8FAC
    ORA #$80                    ; 8FAF
    STA $0E84,X                 ; 8FB1
    LDA ($92),Y                 ; 8FB4
    AND #$BF                    ; 8FB6
B1D5_8FB8:
    STA $0EA9,X                 ; 8FB8
    BPL B1D5_8FC1               ; 8FBB
    .byte $A9,$00,$F0,$03
B1D5_8FC1:
    LDA $0E73,X                 ; 8FC1
    STA $0E7F,X                 ; 8FC4
    INY                         ; 8FC7
    LDA ($92),Y                 ; 8FC8
    AND #$0F                    ; 8FCA
    STA $0EB5,X                 ; 8FCC
    LDA ($92),Y                 ; 8FCF
    LSR A                       ; 8FD1
    LSR A                       ; 8FD2
    LSR A                       ; 8FD3
    LSR A                       ; 8FD4
    STA $0EB7,X                 ; 8FD5
    LDA $0EB7,X                 ; 8FD8
    BNE B1D5_8FE2               ; 8FDB
    .byte $A9,$01,$9D,$B7,$0E
B1D5_8FE2:
    STA $0EB9,X                 ; 8FE2
    INY                         ; 8FE5
    JMP B1D5_8AD8               ; 8FE6
B1D5_8FE9:
    STA $0E75                   ; 8FE9
    INY                         ; 8FEC
    JMP B1D5_8AD8               ; 8FED
    STA $94                     ; 8FF0
    LDA $0E84,X                 ; 8FF2
    AND #$7F                    ; 8FF5
    STA $0E84,X                 ; 8FF7
    LDA $94                     ; 8FFA
    CMP #$06                    ; 8FFC
    BCS B1D5_9007               ; 8FFE
    STA $0E9D,X                 ; 9000
    INY                         ; 9003
    JMP B1D5_8AD8               ; 9004
B1D5_9007:
    AND #$0F                    ; 9007
    SEC                         ; 9009
    SBC #$06                    ; 900A
    ASL A                       ; 900C
    TAX                         ; 900D
    LDA B1D5_901F,X             ; 900E
    STA $94                     ; 9011
    INX                         ; 9013
    LDA B1D5_901F,X             ; 9014
    STA $95                     ; 9017
    LDX $0E6A                   ; 9019
    JMP ($0094)                 ; 901C
B1D5_901F:
    .byte $33,$90,$4A,$90,$5C,$90,$60,$90,$92,$90,$A5,$90,$F5,$90,$25,$91
    .byte $32,$91,$25,$91,$C8,$B1,$92,$9D,$1F,$0E,$BD,$84,$0E,$10,$08,$BD
    .byte $1F,$0E,$29,$0F,$9D,$1F,$0E,$C8,$4C,$D8,$8A,$C8,$B1,$92,$9D,$A9
    .byte $0E,$BD,$84,$0E,$29,$7F,$9D,$84,$0E,$C8,$4C,$D8,$8A,$C8,$4C,$C8
    .byte $8F,$C8,$B1,$92,$F0,$15,$29,$0F,$F0,$21,$B1,$92,$9D,$CB,$0E,$BD
    .byte $84,$0E,$09,$20,$9D,$84,$0E,$C8,$4C,$D8,$8A,$BD,$84,$0E,$29,$DF
    .byte $9D,$84,$0E,$A9,$00,$9D,$CB,$0E,$4C,$76,$90,$B1,$92,$9D,$79,$0E
    .byte $4C,$76,$90
    INY                         ; 9092
    LDA ($92),Y                 ; 9093
    BMI B1D5_909F               ; 9095
    ASL A                       ; 9097
B1D5_9098:
    STA $0EA0,X                 ; 9098
    INY                         ; 909B
    JMP B1D5_8AD8               ; 909C
B1D5_909F:
    ASL A                       ; 909F
    ORA #$80                    ; 90A0
    JMP B1D5_9098               ; 90A2
    .byte $C8,$B1,$92,$F0,$3F,$38,$E9,$50,$9D,$C3,$0E,$BD,$84,$0E,$09,$10
    .byte $9D,$84,$0E,$C8,$B1,$92,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$94,$C6,$94,$F0,$0D,$BD,$1F,$0E,$18,$7D,$1F,$0E,$C6,$94,$D0
    .byte $F9,$F0,$03,$BD,$1F,$0E,$9D,$BD,$0E,$B1,$92,$29,$0F,$9D,$C1,$0E
    .byte $C8,$4C,$D8,$8A,$BD,$84,$0E,$29,$EF,$9D,$84,$0E,$C8,$4C,$D8,$8A
    .byte $C8,$BD,$84,$0E,$10,$08,$B1,$92,$29,$0F,$F0,$1D,$D0,$04,$B1,$92
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$CD,$0E
    .byte $A9,$00,$9D,$CF,$0E,$C8,$4C,$D8,$8A,$A9,$80,$9D,$CD,$0E,$D0,$F5
    .byte $C8,$B1,$92,$9D,$98,$0E,$BD,$25,$0E,$C8,$4C,$D8,$8A,$C8,$B1,$92
    .byte $8D,$7C,$0E,$A9,$00,$8D,$82,$0E,$C8,$4C,$D8,$8A
B1D5_9141:
    LDA $0E43,X                 ; 9141
    STA $0E37,X                 ; 9144
    LDA $0E49,X                 ; 9147
    STA $0E3D,X                 ; 914A
    JMP B1D5_9183               ; 914D
B1D5_9150:
    INY                         ; 9150
    LDA ($92),Y                 ; 9151
    CMP #$FF                    ; 9153
    BNE B1D5_9179               ; 9155
    .byte $C8,$B1,$92,$9D,$37,$0E,$85,$94,$C8,$B1,$92,$9D,$3D,$0E,$85,$93
    .byte $A5,$94,$85,$92,$A0,$00
B1D5_916D:
    LDA $0E25,X                 ; 916D
    LSR A                       ; 9170
    BCS B1D5_9176               ; 9171
    .byte $4C,$D8,$8A
B1D5_9176:
    JMP B1D5_8BC4               ; 9176
B1D5_9179:
    INC $0E2B,X                 ; 9179
    CMP $0E2B,X                 ; 917C
    BEQ B1D5_9191               ; 917F
    BCS B1D5_9141               ; 9181
B1D5_9183:
    LDY #$00                    ; 9183
    LDA $0E37,X                 ; 9185
    STA $92                     ; 9188
    LDA $0E3D,X                 ; 918A
    STA $93                     ; 918D
    BNE B1D5_916D               ; 918F
B1D5_9191:
    LDA #$00                    ; 9191
    STA $0E2B,X                 ; 9193
    LDA $0E25,X                 ; 9196
    AND #$F7                    ; 9199
    STA $0E25,X                 ; 919B
    INY                         ; 919E
    TYA                         ; 919F
    CLC                         ; 91A0
    ADC $92                     ; 91A1
    STA $92                     ; 91A3
    LDA #$00                    ; 91A5
    TAY                         ; 91A7
    ADC $93                     ; 91A8
    STA $93                     ; 91AA
    LDA $0E25,X                 ; 91AC
    LSR A                       ; 91AF
    BCS B1D5_91B5               ; 91B0
    .byte $4C,$D8,$8A
B1D5_91B5:
    LDA $0E25,X                 ; 91B5
    AND #$FB                    ; 91B8
    STA $0E25,X                 ; 91BA
    JMP B1D5_8BC4               ; 91BD
B1D5_91C0:
    CMP #$0E                    ; 91C0
    BEQ B1D5_9150               ; 91C2
    BCC B1D5_91C9               ; 91C4
    JMP EndChannelTrack         ; 91C6
B1D5_91C9:
    CMP #$0D                    ; 91C9
    BEQ B1D5_9206               ; 91CB
    CMP #$0C                    ; 91CD
    BEQ B1D5_91FA               ; 91CF
    CMP #$0B                    ; 91D1
    BEQ B1D5_91E0               ; 91D3
    .byte $B1,$92,$29,$0F,$9D,$7F,$0E,$C8,$4C,$D8,$8A
B1D5_91E0:
    INY                         ; 91E0
    TYA                         ; 91E1
    CLC                         ; 91E2
    ADC $92                     ; 91E3
    STA $0E43,X                 ; 91E5
    LDA #$00                    ; 91E8
    ADC $93                     ; 91EA
    STA $0E49,X                 ; 91EC
    LDA $0E25,X                 ; 91EF
    ORA #$08                    ; 91F2
    STA $0E25,X                 ; 91F4
    JMP B1D5_8AD2               ; 91F7
B1D5_91FA:
    INY                         ; 91FA
    LDA $0E25,X                 ; 91FB
    AND #$DF                    ; 91FE
    STA $0E25,X                 ; 9200
    JMP B1D5_8AD2               ; 9203
B1D5_9206:
    LDA $0E25,X                 ; 9206
    AND #$20                    ; 9209
    BEQ B1D5_9210               ; 920B
    JMP B1D5_922E               ; 920D
B1D5_9210:
    JSR ReadTrackJumpPointer    ; 9210
    INY                         ; 9213
    TYA                         ; 9214
    CLC                         ; 9215
    ADC $92                     ; 9216
    STA $0E5B,X                 ; 9218
    LDA #$00                    ; 921B
    TAY                         ; 921D
    ADC $93                     ; 921E
    STA $0E61,X                 ; 9220
    LDA $0E25,X                 ; 9223
    ORA #$20                    ; 9226
    STA $0E25,X                 ; 9228
    JMP B1D5_9183               ; 922B
B1D5_922E:
    LDA $0E5B,X                 ; 922E
    STA $92                     ; 9231
    LDA $0E61,X                 ; 9233
    STA $93                     ; 9236
    LDA $0E25,X                 ; 9238
    AND #$DF                    ; 923B
    STA $0E25,X                 ; 923D
    LDY #$00                    ; 9240
    JMP B1D5_8AD2               ; 9242
EndChannelTrack:
; clear the channel's sound number and jump to its end routine from a table
    LDA $0E19,X                 ; 9245
    STA $96                     ; 9248
    LDA #$00                    ; 924A
    STA $0E19,X                 ; 924C
    TXA                         ; 924F
    ASL A                       ; 9250
    TAX                         ; 9251
    LDA B1D5_9401,X             ; 9252
    STA $94                     ; 9255
    INX                         ; 9257
    LDA B1D5_9401,X             ; 9258
    STA $95                     ; 925B
    LDX $0E6A                   ; 925D
    JMP ($0094)                 ; 9260
    LDA #$30                    ; 9263
    JSR GetChannelRegOffset     ; 9265
    BCS B1D5_9270               ; 9268
    STA SQ1_VOL,X               ; 926A
    JSR ApuWriteDelay           ; 926D
B1D5_9270:
    LDX $0E6A                   ; 9270
    RTS                         ; 9273
    .byte $A9,$0B,$8D,$15,$40,$A9,$00,$8D,$08,$40,$A9,$0F,$8D,$15,$40,$60
    LDX $0E6F                   ; 9284
    LDA #$30                    ; 9287
    STA SQ1_VOL,X               ; 9289
    JSR ApuWriteDelay           ; 928C
    LDA #$7F                    ; 928F
    STA SQ1_SWEEP,X             ; 9291
    JSR ApuWriteDelay           ; 9294
    LDA $0E29                   ; 9297
    AND #$F9                    ; 929A
    STA $0E29                   ; 929C
    STX $0E9C                   ; 929F
    LDA $0E19,X                 ; 92A2
    BEQ B1D5_92AD               ; 92A5
    .byte $AC,$6F,$0E,$20,$48,$87
B1D5_92AD:
    LDX $0E6A                   ; 92AD
    RTS                         ; 92B0
    .byte $A9,$30,$8D,$0C,$40,$20,$D7,$92,$60
SetTrackPointerAfterY:
; channel data pointer = command pointer + Y + 1
    INY                         ; 92BA
    TYA                         ; 92BB
    CLC                         ; 92BC
    ADC $92                     ; 92BD
    STA $0E37,X                 ; 92BF
    LDA #$00                    ; 92C2
    ADC $93                     ; 92C4
    STA $0E3D,X                 ; 92C6
    RTS                         ; 92C9
ReadTrackJumpPointer:
; channel data pointer = the word at command pointer + Y + 1
    INY                         ; 92CA
    LDA ($92),Y                 ; 92CB
    STA $0E37,X                 ; 92CD
    INY                         ; 92D0
    LDA ($92),Y                 ; 92D1
    STA $0E3D,X                 ; 92D3
    RTS                         ; 92D6
ApuWriteDelay:
; ten NOPs; called after APU register writes
    NOP                         ; 92D7
    NOP                         ; 92D8
    NOP                         ; 92D9
    NOP                         ; 92DA
    NOP                         ; 92DB
    NOP                         ; 92DC
    NOP                         ; 92DD
    NOP                         ; 92DE
    NOP                         ; 92DF
    NOP                         ; 92E0
    RTS                         ; 92E1
UpdateSound:
; sound driver entry, called from the NMI: UpdatePowerControls; sound request byte ($FF none, $FE stop all, else PlayRequestedSound); UpdateSoundChannels
    JSR UpdatePowerControls     ; 92E2
    LDA $0EDF                   ; 92E5
    CMP #$FF                    ; 92E8
    BEQ B1D5_92F8               ; 92EA
    CMP #$FE                    ; 92EC
    BEQ B1D5_92FC               ; 92EE
    JSR PlayRequestedSound      ; 92F0
    LDA #$FF                    ; 92F3
    STA $0EDF                   ; 92F5
B1D5_92F8:
    JSR UpdateSoundChannels     ; 92F8
    RTS                         ; 92FB
B1D5_92FC:
    LDA #$00                    ; 92FC
    STA $0E19                   ; 92FE
    STA $0E1A                   ; 9301
    STA $0E1B                   ; 9304
    STA $0E1C                   ; 9307
    STA $0E1D                   ; 930A
    STA $0E1E                   ; 930D
    JSR SilenceApu              ; 9310
    JSR UpdateSoundChannels     ; 9313
    LDA #$FF                    ; 9316
    STA $0EDF                   ; 9318
    RTS                         ; 931B
PlayRequestedSound:
; sound number from a table indexed by the request byte, then PlaySound
    LDY $0EDF                   ; 931C
    LDA B1D5_96C8,Y             ; 931F
    JSR PlaySound               ; 9322
    RTS                         ; 9325
    .byte $8D,$DD,$0E,$A9,$3D,$20,$38,$93,$AD,$DD,$0E,$20,$71,$86,$A8,$A9
    .byte $07,$60
B1D5_9338:
    LDY #$31                    ; 9338
    CMP #$32                    ; 933A
    BEQ B1D5_9344               ; 933C
    CMP #$36                    ; 933E
    BEQ B1D5_9344               ; 9340
    LDY #$3D                    ; 9342
B1D5_9344:
    LDA #$07                    ; 9344
    RTS                         ; 9346
UpdatePowerControls:
; CheckPowerSwitch, UpdateAutoPowerOff (called first by UpdateSound)
    JSR CheckPowerSwitch        ; 9347
    JSR UpdateAutoPowerOff      ; 934A
    RTS                         ; 934D
CheckPowerSwitch:
; when $412C bit 7 changes: a short press (counter $0FF1 < $0FF4) jumps to ReturnToMenu, a long one writes $04 to $411C and clears the warm-boot signature
    LDA $0FF0                   ; 934E
    EOR VT_412C                 ; 9351
    AND #$80                    ; 9354
    BEQ B1D5_938C               ; 9356
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$1F,$AD
    .byte $F1,$0F,$CD,$F4,$0F,$B0,$03,$4C,$D5,$FA,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F,$60,$A9,$00
    .byte $8D,$F1,$0F,$60
B1D5_938C:
    LDA $0FF0                   ; 938C
    BEQ B1D5_939B               ; 938F
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
B1D5_939B:
    RTS                         ; 939B
UpdateAutoPowerOff:
; idle counter $0FF2/$0FF3: reset while a button is held, else +1; past $0FF6/$0FF7 write $04 to $411C and clear the warm-boot signature
    LDA VT_412C                 ; 939C
    AND #$80                    ; 939F
    BNE B1D5_93E6               ; 93A1
    LDA PadHeld                 ; 93A3
    BEQ B1D5_93B0               ; 93A5
    LDA #$00                    ; 93A7
    STA $0FF2                   ; 93A9
    STA $0FF3                   ; 93AC
    RTS                         ; 93AF
B1D5_93B0:
    LDA $0FF2                   ; 93B0
    CLC                         ; 93B3
    ADC #$01                    ; 93B4
    STA $0FF2                   ; 93B6
    LDA $0FF3                   ; 93B9
    ADC #$00                    ; 93BC
    STA $0FF3                   ; 93BE
    LDA $0FF3                   ; 93C1
    CMP $0FF7                   ; 93C4
    BCC B1D5_93E6               ; 93C7
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$13,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F
B1D5_93E6:
    RTS                         ; 93E6
B1D5_93E7:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1D5_93F3:
    .byte $00,$04,$08,$0C,$00,$0C,$75,$88,$21,$89,$35,$89,$86,$89
B1D5_9401:
    .byte $63,$92,$63,$92,$74,$92,$B1,$92,$84,$92,$63,$92
B1D5_940D:
    .byte $60,$8F,$8A,$8F,$F0,$8F,$C0,$91
B1D5_9415:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1D5_942D:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$AB,$96,$00,$05,$AB,$96,$00,$05,$B1,$96,$00,$05,$BE,$96
    .byte $00,$05,$BE,$96
B1D5_9471:
    .byte $D3,$94,$D9,$94,$DF,$94,$E5,$94,$EB,$94,$F2,$94,$F8,$94,$FE,$94
    .byte $04,$95,$0B,$95,$0F,$95,$15,$95,$1B,$95,$25,$95,$2B,$95,$31,$95
    .byte $36,$95,$3D,$95,$44,$95,$4A,$95,$4F,$95,$55,$95,$5C,$95,$62,$95
    .byte $69,$95,$6F,$95,$78,$95,$7D,$95,$84,$95,$8A,$95,$91,$95,$97,$95
    .byte $9D,$95,$A6,$95,$AE,$95,$B4,$95,$B9,$95,$BF,$95,$C6,$95,$CD,$95
    .byte $D3,$95,$DA,$95,$E9,$95,$F8,$95,$07,$96,$16,$96,$1B,$96,$1C,$96
    .byte $2C,$96,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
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
B1D5_963B:
    .byte $0F
B1D5_963C:
    .byte $00
B1D5_963D:
    .byte $05
B1D5_963E:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1D5_96C8:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1D5_96F8:
    .incbin "baserom.bin", $3AB6F8, $0908   ; 4% read by CPU
