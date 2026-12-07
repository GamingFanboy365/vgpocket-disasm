; Bird Craze -- bank $165, file $2CA000-$2CBFFF, CPU $8000-$9FFF
; code 2433 bytes, CPU data 1347, graphics 0, untouched 5019
.segment "BANK_165"

    .incbin "baserom.bin", $2CA000, $0683   ; 47% read by CPU
StopAllSounds:
; clears the six channels' sound numbers, then SilenceAPU
    LDA #$00                    ; 8683
    STX $F2                     ; 8685
    TAX                         ; 8687
B165_8688:
    STA $0507,X                 ; 8688
    INX                         ; 868B
    CPX #$06                    ; 868C
    BCC B165_8688               ; 868E
    STA $056A                   ; 8690
    LDX $F2                     ; 8693
SilenceAPU:
; SND_CHN, triangle off, volume $30 on both squares and the noise, sweep $7F
    LDA #$0B                    ; 8695
    STA SND_CHN                 ; 8697
    LDA #$00                    ; 869A
    STA TRI_LINEAR              ; 869C
    LDA #$0F                    ; 869F
    STA SND_CHN                 ; 86A1
    LDA #$30                    ; 86A4
    STA SQ1_VOL                 ; 86A6
    JSR SoundRegisterDelay      ; 86A9
    STA SQ2_VOL                 ; 86AC
    JSR SoundRegisterDelay      ; 86AF
    STA NOISE_VOL               ; 86B2
    JSR SoundRegisterDelay      ; 86B5
    LDA #$7F                    ; 86B8
    JSR SoundRegisterDelay      ; 86BA
    STA SQ1_SWEEP               ; 86BD
    JSR SoundRegisterDelay      ; 86C0
    STA SQ2_SWEEP               ; 86C3
    RTS                         ; 86C6
StartSound:
; sound number A ($28 and up first StopAllSounds): for each channel in its header whose current sound number is not higher, sets the stream pointer and resets the channel state
    STA $055E                   ; 86C7
    CMP #$37                    ; 86CA
    BCC B165_86D1               ; 86CC
    .byte $4C,$E9,$8B
B165_86D1:
    CMP #$28                    ; 86D1
    BCC B165_86D8               ; 86D3
    JSR StopAllSounds           ; 86D5
B165_86D8:
    JMP B165_86DB               ; 86D8
B165_86DB:
    STX $F4                     ; 86DB
    STY $F5                     ; 86DD
    LDA $055E                   ; 86DF
    ASL A                       ; 86E2
    TAY                         ; 86E3
    LDA B165_974E,Y             ; 86E4
    STA $F8                     ; 86E7
    INY                         ; 86E9
    LDA B165_974E,Y             ; 86EA
    STA $F9                     ; 86ED
    LDY #$00                    ; 86EF
    LDA ($F8),Y                 ; 86F1
    STA $FA                     ; 86F3
B165_86F5:
    INY                         ; 86F5
    LDA ($F8),Y                 ; 86F6
    TAX                         ; 86F8
    LDA $055E                   ; 86F9
    CMP $0507,X                 ; 86FC
    BCS B165_8706               ; 86FF
    .byte $C8,$C8,$4C,$6C,$87
B165_8706:
    INY                         ; 8706
    LDA ($F8),Y                 ; 8707
    STA $0525,X                 ; 8709
    STA $F6                     ; 870C
    INY                         ; 870E
    LDA ($F8),Y                 ; 870F
    STA $052B,X                 ; 8711
    STA $F7                     ; 8714
    LDA #$00                    ; 8716
    STA $0519,X                 ; 8718
    LDA #$01                    ; 871B
    STA $0501,X                 ; 871D
    CPX #$03                    ; 8720
    BEQ B165_8750               ; 8722
    LDA #$F8                    ; 8724
    STA $0555,X                 ; 8726
    CPX #$05                    ; 8729
    BEQ B165_8750               ; 872B
    LDA #$00                    ; 872D
    STA $0572,X                 ; 872F
    STA $056D,X                 ; 8732
    STA $0586,X                 ; 8735
    CPX #$04                    ; 8738
    BEQ B165_8750               ; 873A
    STA $058E,X                 ; 873C
    CPX #$02                    ; 873F
    BEQ B165_8750               ; 8741
    STA $05B9,X                 ; 8743
    LDA #$01                    ; 8746
    STA $05AD,X                 ; 8748
    LDA #$80                    ; 874B
    STA $05BB,X                 ; 874D
B165_8750:
    STY $F2                     ; 8750
    LDY #$00                    ; 8752
    LDA ($F6),Y                 ; 8754
    INY                         ; 8756
    CMP #$10                    ; 8757
    BCC B165_8760               ; 8759
    CPX #$04                    ; 875B
    BEQ B165_8760               ; 875D
    DEY                         ; 875F
B165_8760:
    TYA                         ; 8760
    STA $0513,X                 ; 8761
    LDY $F2                     ; 8764
    LDA $055E                   ; 8766
    STA $0507,X                 ; 8769
    DEC $FA                     ; 876C
    BMI B165_8773               ; 876E
    JMP B165_86F5               ; 8770
B165_8773:
    LDX $F4                     ; 8773
    LDY $F5                     ; 8775
    RTS                         ; 8777
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$95,$86,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0,$00,$20,$9E,$87,$60,$A9,$30,$9D,$00
    .byte $40,$20,$2D,$93,$D0,$12,$BD,$13,$05,$29,$41,$0D,$69,$05,$D0,$EC
    .byte $BD,$5B,$05,$20,$08,$89,$A2,$00,$BD,$A9,$05,$99,$02,$40,$20,$2D
    .byte $93,$BD,$55,$05,$09,$08,$99,$03,$40,$4C,$2D,$93,$AD,$6A,$05,$F0
    .byte $11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06,$A9,$00,$8D,$70
    .byte $05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$78,$87
UpdateSoundChannels:
; UpdateSoundChannel for each of the six channels that has a sound number
    LDX #$00                    ; 87E5
    LDY #$00                    ; 87E7
B165_87E9:
    STX $0558                   ; 87E9
    STY $055D                   ; 87EC
    LDA $0507,X                 ; 87EF
    BEQ B165_87F7               ; 87F2
    JSR UpdateSoundChannel      ; 87F4
B165_87F7:
    INX                         ; 87F7
    CPX #$06                    ; 87F8
    BEQ B165_8803               ; 87FA
    LDA B165_9449,X             ; 87FC
    TAY                         ; 87FF
    JMP B165_87E9               ; 8800
B165_8803:
    RTS                         ; 8803
UpdateSoundChannel:
; counts down the channel's note time; at zero runs its stream (RunSoundStream), otherwise steps the envelope
    JSR B165_938E               ; 8804
    LDA $0569                   ; 8807
    BEQ B165_8813               ; 880A
    .byte $BD,$07,$05,$C9,$27,$D0,$F0
B165_8813:
    DEC $0501,X                 ; 8813
    BNE B165_882A               ; 8816
    LDY #$00                    ; 8818
    LDA $0525,X                 ; 881A
    STA $F0                     ; 881D
    LDA $052B,X                 ; 881F
    STA $F1                     ; 8822
    LDA $0513,X                 ; 8824
    JMP RunSoundStream          ; 8827
B165_882A:
    CPX #$02                    ; 882A
    BEQ B165_889F               ; 882C
    BCS B165_8803               ; 882E
    LDA $0513,X                 ; 8830
    AND #$41                    ; 8833
    BNE B165_8803               ; 8835
    LDA $05BB,X                 ; 8837
    BMI B165_8860               ; 883A
    .byte $BD,$0D,$05,$85,$F2,$BD,$BB,$05,$29,$10,$F0,$05,$A5,$F2,$0A,$85
    .byte $F2,$BD,$01,$05,$38,$E5,$F2,$F0,$3A,$B0,$F9,$BD,$13,$05,$29,$06
    .byte $C9,$06,$F0,$0F
B165_8860:
    LDA $0572,X                 ; 8860
    AND #$10                    ; 8863
    BEQ B165_886F               ; 8865
    .byte $DE,$AD,$05,$D0,$03,$FE,$AD,$05
B165_886F:
    DEC $0599,X                 ; 886F
    BNE B165_888E               ; 8872
    INC $0599,X                 ; 8874
    JSR CheckNoteRelease        ; 8877
    LDA $0513,X                 ; 887A
    AND #$06                    ; 887D
    TAY                         ; 887F
    LDA B165_944F,Y             ; 8880
    STA $F2                     ; 8883
    INY                         ; 8885
    LDA B165_944F,Y             ; 8886
    STA $F3                     ; 8889
    JMP ($00F2)                 ; 888B
B165_888E:
    RTS                         ; 888E
    .byte $BD,$91,$05,$85,$FC,$BD,$94,$05,$85,$FD,$20,$B4,$8E,$4C,$57,$88
B165_889F:
    INC $0564                   ; 889F
    LDA $0564                   ; 88A2
    AND #$40                    ; 88A5
    BNE B165_88CA               ; 88A7
    LDA $0564                   ; 88A9
    AND #$0F                    ; 88AC
    BNE B165_88CA               ; 88AE
    LDA $0561,X                 ; 88B0
    BEQ B165_88CA               ; 88B3
    CMP #$80                    ; 88B5
    BCS B165_88CA               ; 88B7
    LDA $0589                   ; 88B9
    SEC                         ; 88BC
    SBC #$40                    ; 88BD
    BCC B165_88CA               ; 88BF
    .byte $8D,$89,$05,$8D,$08,$40,$20,$2D,$93
B165_88CA:
    RTS                         ; 88CA
StepVolumeEnvelope:
; reads the channel's envelope from a table (commands $FB-$FF loop it) and sets the volume
    LDA $0597,X                 ; 88CB
    ASL A                       ; 88CE
    TAY                         ; 88CF
    LDA B165_94C7,Y             ; 88D0
    STA $F2                     ; 88D3
    INY                         ; 88D5
    LDA B165_94C7,Y             ; 88D6
    STA $F3                     ; 88D9
B165_88DB:
    LDA $059B,X                 ; 88DB
    TAY                         ; 88DE
    LDA ($F2),Y                 ; 88DF
    CMP #$FB                    ; 88E1
    BCS B165_8940               ; 88E3
    CMP #$10                    ; 88E5
    BCC B165_88F0               ; 88E7
    LSR A                       ; 88E9
    LSR A                       ; 88EA
    LSR A                       ; 88EB
    LSR A                       ; 88EC
    STA $0599,X                 ; 88ED
B165_88F0:
    INC $059B,X                 ; 88F0
    LDA ($F2),Y                 ; 88F3
    AND #$0F                    ; 88F5
    BEQ SetChannelVolume        ; 88F7
    SEC                         ; 88F9
    SBC $05BF,X                 ; 88FA
    BCC B165_8903               ; 88FD
    BEQ B165_8903               ; 88FF
    BNE SetChannelVolume        ; 8901
B165_8903:
    .byte $A9,$01
SetChannelVolume:
; stores A as the channel volume, then ApplyChannelVolume
    STA $055B,X                 ; 8905
ApplyChannelVolume:
; volume minus the channel's attenuation, ORed with its duty bits, written to its volume register
    ORA $055B,X                 ; 8908
    BEQ B165_8915               ; 890B
    SEC                         ; 890D
    SBC $056D,X                 ; 890E
    BCC B165_8932               ; 8911
    BEQ B165_8932               ; 8913
B165_8915:
    STA $F2                     ; 8915
    LDA $0572,X                 ; 8917
    AND #$20                    ; 891A
    BNE B165_8936               ; 891C
    LDA $F2                     ; 891E
    ORA $0567,X                 ; 8920
B165_8923:
    JSR GetChannelRegister      ; 8923
    BCS B165_892E               ; 8926
    STA SQ1_VOL,X               ; 8928
    JSR SoundRegisterDelay      ; 892B
B165_892E:
    LDX $0558                   ; 892E
    RTS                         ; 8931
B165_8932:
    LDA #$01                    ; 8932
    BNE B165_8915               ; 8934
B165_8936:
    LDA $05B9,X                 ; 8936
    AND #$F0                    ; 8939
    ORA $F2                     ; 893B
    JMP B165_8923               ; 893D
B165_8940:
    CMP #$FE                    ; 8940
    BEQ B165_8952               ; 8942
    BCS B165_89C5               ; 8944
    .byte $FE,$9B,$05,$BD,$9B,$05,$9D,$9F,$05,$4C,$DB,$88
B165_8952:
    INY                         ; 8952
    INC $059D,X                 ; 8953
    LDA ($F2),Y                 ; 8956
    CMP $059D,X                 ; 8958
    BNE B165_896E               ; 895B
    LDA #$00                    ; 895D
    STA $059D,X                 ; 895F
    STA $059F,X                 ; 8962
    INC $059B,X                 ; 8965
    INC $059B,X                 ; 8968
    JMP B165_88DB               ; 896B
B165_896E:
    LDA $059F,X                 ; 896E
    STA $059B,X                 ; 8971
    JMP B165_88DB               ; 8974
    .byte $DE,$9B,$05,$30,$49,$DE,$5B,$05,$30,$06,$BD,$5B,$05,$4C,$05,$89
    .byte $FE,$5B,$05,$60
    LDA $0513,X                 ; 898B
    AND #$02                    ; 898E
    BNE B165_89DC               ; 8990
CheckNoteRelease:
; when the note time left drops below the release time, sets the release bits of the channel flags
    LDA $0513,X                 ; 8992
    AND #$06                    ; 8995
    CMP #$06                    ; 8997
    BEQ B165_89CF               ; 8999
    LDA $0501,X                 ; 899B
    CMP $05A1,X                 ; 899E
    BCS B165_89CF               ; 89A1
    LDA $0513,X                 ; 89A3
    ORA #$06                    ; 89A6
    STA $0513,X                 ; 89A8
    LDA $05B9,X                 ; 89AB
    AND #$0C                    ; 89AE
    BNE B165_89D0               ; 89B0
    JMP B165_89B5               ; 89B2
B165_89B5:
    LDA $05B9,X                 ; 89B5
    AND #$02                    ; 89B8
    BEQ B165_89C4               ; 89BA
    .byte $BD,$72,$05,$09,$20,$9D,$72,$05
B165_89C4:
    RTS                         ; 89C4
B165_89C5:
    LDA $0513,X                 ; 89C5
    ORA #$04                    ; 89C8
    AND #$FD                    ; 89CA
    STA $0513,X                 ; 89CC
B165_89CF:
    RTS                         ; 89CF
B165_89D0:
    LSR A                       ; 89D0
    LSR A                       ; 89D1
    STA $F2                     ; 89D2
    JSR B165_89B5               ; 89D4
    LDA $F2                     ; 89D7
    JMP SetChannelVolume        ; 89D9
B165_89DC:
    LDA $05BB,X                 ; 89DC
    BMI B165_8A0B               ; 89DF
    .byte $84,$F2,$BD,$BB,$05,$29,$0F,$85,$F4,$BD,$BD,$05,$38,$E9,$01,$29
    .byte $03,$38,$E5,$F4,$29,$03,$E0,$01,$D0,$02,$09,$04,$A8,$B9,$C1,$05
    .byte $85,$FC,$B9,$C9,$05,$85,$FD,$20,$87,$8E
B165_8A0B:
    LDA $05B9,X                 ; 8A0B
    AND #$0C                    ; 8A0E
    BNE B165_89CF               ; 8A10
    LDA $0597,X                 ; 8A12
    BMI B165_8A3C               ; 8A15
    LDA $059B,X                 ; 8A17
    BMI B165_8A3C               ; 8A1A
    DEC $05A7,X                 ; 8A1C
    BEQ B165_8A24               ; 8A1F
    .byte $4C,$CB,$88
B165_8A24:
    INC $05BF,X                 ; 8A24
    LDA $05BF,X                 ; 8A27
    CMP #$10                    ; 8A2A
    BCC B165_8A33               ; 8A2C
    .byte $A9,$0F,$9D,$BF,$05
B165_8A33:
    LDA $05A5,X                 ; 8A33
    STA $05A7,X                 ; 8A36
    JMP StepVolumeEnvelope      ; 8A39
B165_8A3C:
    DEC $05A7,X                 ; 8A3C
    BNE B165_89CF               ; 8A3F
    LDA $05A5,X                 ; 8A41
    STA $05A7,X                 ; 8A44
    DEC $055B,X                 ; 8A47
    BMI B165_8A55               ; 8A4A
    LDA #$01                    ; 8A4C
    CMP $055B,X                 ; 8A4E
    BEQ B165_8A55               ; 8A51
    BCS B165_8A5B               ; 8A53
B165_8A55:
    LDA $055B,X                 ; 8A55
    JMP ApplyChannelVolume      ; 8A58
B165_8A5B:
    INC $055B,X                 ; 8A5B
    RTS                         ; 8A5E
    .byte $BD,$B1,$05,$0A,$A8,$B9,$C7,$94,$85,$F2,$C8,$B9,$C7,$94,$85,$F3
    .byte $BD,$B3,$05,$A8,$B1,$F2,$C9,$FB,$B0,$72,$C9,$10,$90,$07,$4A,$4A
    .byte $4A,$4A,$9D,$AD,$05,$FE,$B3,$05,$B1,$F2,$29,$0F,$85,$F2,$C9,$08
    .byte $B0,$07,$20,$A6,$8A,$20,$BB,$8A,$60,$A9,$10,$38,$E5,$F2,$85,$F2
    .byte $20,$A6,$8A,$20,$D1,$8A,$60,$BD,$AF,$05,$AA,$A5,$F2,$CA,$F0,$06
    .byte $18,$65,$F2,$4C,$AC,$8A,$AE,$58,$05,$85,$F2,$60,$18,$7D,$91,$05
    .byte $85,$FC,$90,$08,$BD,$94,$05,$85,$FD,$E6,$FD,$60,$BD,$94,$05,$85
    .byte $FD,$60,$BD,$91,$05,$38,$E5,$F2,$B0,$0A,$85,$FC,$BD,$94,$05,$85
    .byte $FD,$C6,$FD,$60,$85,$FC,$BD,$94,$05,$85,$FD,$60,$C9,$FE,$F0,$0E
    .byte $B0,$31,$FE,$B3,$05,$BD,$B3,$05,$9D,$B5,$05,$4C,$5F,$8A,$C8,$FE
    .byte $B7,$05,$B1,$F2,$DD,$B7,$05,$D0,$11,$A9,$00,$9D,$B7,$05,$9D,$B5
    .byte $05,$FE,$B3,$05,$FE,$B3,$05,$4C,$5F,$8A,$BD,$B5,$05,$9D,$B3,$05
    .byte $4C,$5F,$8A,$A9,$FF,$9D,$AD,$05,$60
RunSoundStream:
; bit 0 of the channel flags picks one of two command parsers for the stream
    LSR A                       ; 8B28
    BCC B165_8B2E               ; 8B29
    JMP B165_8C1A               ; 8B2B
B165_8B2E:
    LDA $0558                   ; 8B2E
    CMP #$03                    ; 8B31
    BEQ B165_8B5B               ; 8B33
    LDA ($F0),Y                 ; 8B35
    AND #$F0                    ; 8B37
    CMP #$C0                    ; 8B39
    BCS B165_8B40               ; 8B3B
    JMP StartNote               ; 8B3D
B165_8B40:
    AND #$30                    ; 8B40
    LSR A                       ; 8B42
    LSR A                       ; 8B43
    LSR A                       ; 8B44
    TAX                         ; 8B45
    LDA B165_9463,X             ; 8B46
    STA $F2                     ; 8B49
    INX                         ; 8B4B
    LDA B165_9463,X             ; 8B4C
    STA $F3                     ; 8B4F
    LDX $0558                   ; 8B51
    LDA ($F0),Y                 ; 8B54
    AND #$0F                    ; 8B56
    JMP ($00F2)                 ; 8B58
B165_8B5B:
    LDA ($F0),Y                 ; 8B5B
    AND #$F0                    ; 8B5D
    CMP #$F0                    ; 8B5F
    BNE B165_8B71               ; 8B61
    LDA ($F0),Y                 ; 8B63
    AND #$0F                    ; 8B65
    CMP #$0B                    ; 8B67
    BCS B165_8B6E               ; 8B69
    JMP SetNoteDuration         ; 8B6B
B165_8B6E:
    JMP RunStreamControl        ; 8B6E
B165_8B71:
    CMP #$E0                    ; 8B71
    BEQ B165_8BB7               ; 8B73
    CMP #$D0                    ; 8B75
    BEQ B165_8B7C               ; 8B77
    JMP SetNoteDuration         ; 8B79
B165_8B7C:
    LDA ($F0),Y                 ; 8B7C
    AND #$0F                    ; 8B7E
    STA $050D,X                 ; 8B80
    LDA $0513,X                 ; 8B83
    AND #$7F                    ; 8B86
    STA $0513,X                 ; 8B88
    INY                         ; 8B8B
    JMP B165_8B5B               ; 8B8C
B165_8B8F:
    LDA ($F0),Y                 ; 8B8F
    LSR A                       ; 8B91
    LSR A                       ; 8B92
    LSR A                       ; 8B93
    LSR A                       ; 8B94
    CMP #$0F                    ; 8B95
    BNE B165_8B9F               ; 8B97
    LDA #$0F                    ; 8B99
    STA SND_CHN                 ; 8B9B
    RTS                         ; 8B9E
B165_8B9F:
    CMP #$0C                    ; 8B9F
    BNE B165_8BA4               ; 8BA1
    RTS                         ; 8BA3
B165_8BA4:
    TAX                         ; 8BA4
    LDA $0516                   ; 8BA5
    BMI B165_8BE2               ; 8BA8
    LDA B165_943D,X             ; 8BAA
    LDX $0558                   ; 8BAD
    CMP #$37                    ; 8BB0
    BCS B165_8BE9               ; 8BB2
    JMP B165_937C               ; 8BB4
B165_8BB7:
    LDA $0513,X                 ; 8BB7
    ORA #$80                    ; 8BBA
    STA $0513,X                 ; 8BBC
    LDA ($F0),Y                 ; 8BBF
    AND #$0F                    ; 8BC1
    CMP #$04                    ; 8BC3
    BNE B165_8BD0               ; 8BC5
    LDA #$03                    ; 8BC7
    STA $0584                   ; 8BC9
B165_8BCC:
    INY                         ; 8BCC
    JMP B165_8B5B               ; 8BCD
B165_8BD0:
    CMP #$03                    ; 8BD0
    BNE B165_8BD9               ; 8BD2
    LDA #$0F                    ; 8BD4
    STA $0584                   ; 8BD6
B165_8BD9:
    BNE B165_8BCC               ; 8BD9
    LDA #$1B                    ; 8BDB
    STA $0584                   ; 8BDD
    BNE B165_8BCC               ; 8BE0
B165_8BE2:
    TXA                         ; 8BE2
    CLC                         ; 8BE3
    ADC $0584                   ; 8BE4
    BNE B165_8BF2               ; 8BE7
B165_8BE9:
    SEC                         ; 8BE9
    SBC #$35                    ; 8BEA
    STA $055E                   ; 8BEC
    LDA $055E                   ; 8BEF
B165_8BF2:
    ASL A                       ; 8BF2
    ASL A                       ; 8BF3
    TAX                         ; 8BF4
    LDA #$0F                    ; 8BF5
    STA SND_CHN                 ; 8BF7
    LDA B165_9691,X             ; 8BFA
    STA DMC_FREQ                ; 8BFD
    LDA B165_9692,X             ; 8C00
    STA DMC_RAW                 ; 8C03
    LDA B165_9693,X             ; 8C06
    STA DMC_START               ; 8C09
    LDA B165_9694,X             ; 8C0C
    STA DMC_LEN                 ; 8C0F
    LDA #$1F                    ; 8C12
    STA SND_CHN                 ; 8C14
    LDX #$03                    ; 8C17
    RTS                         ; 8C19
B165_8C1A:
    LDA ($F0),Y                 ; 8C1A
    CMP #$E6                    ; 8C1C
    BCS B165_8C23               ; 8C1E
    JMP B165_8C38               ; 8C20
B165_8C23:
    CMP #$F0                    ; 8C23
    BCC B165_8C34               ; 8C25
    AND #$0F                    ; 8C27
    CMP #$0B                    ; 8C29
    BCC B165_8C30               ; 8C2B
    JMP RunStreamControl        ; 8C2D
B165_8C30:
    LDA ($F0),Y                 ; 8C30
    BNE B165_8C38               ; 8C32
B165_8C34:
    CPX #$05                    ; 8C34
    BEQ B165_8C38               ; 8C36
B165_8C38:
    AND #$F0                    ; 8C38
    CMP #$00                    ; 8C3A
    BNE B165_8CB1               ; 8C3C
    LDA ($F0),Y                 ; 8C3E
    AND #$0F                    ; 8C40
    BNE B165_8C47               ; 8C42
    .byte $4C,$B1,$8C
B165_8C47:
    STA $050D,X                 ; 8C47
    LDA $0513,X                 ; 8C4A
    AND #$F9                    ; 8C4D
    STA $0513,X                 ; 8C4F
    INY                         ; 8C52
    LDA ($F0),Y                 ; 8C53
    CPX #$02                    ; 8C55
    BEQ B165_8C9F               ; 8C57
    CPX #$05                    ; 8C59
    BNE B165_8C65               ; 8C5B
    LDA #$30                    ; 8C5D
    STA $0567,X                 ; 8C5F
    JMP B165_8CA9               ; 8C62
B165_8C65:
    STA $0567,X                 ; 8C65
    INY                         ; 8C68
    LDA ($F0),Y                 ; 8C69
    CMP #$88                    ; 8C6B
    BEQ B165_8C92               ; 8C6D
    LDA $0513,X                 ; 8C6F
    ORA #$80                    ; 8C72
    STA $0513,X                 ; 8C74
    LDA ($F0),Y                 ; 8C77
B165_8C79:
    CPX #$04                    ; 8C79
    BNE B165_8C80               ; 8C7B
    STA $057A                   ; 8C7D
B165_8C80:
    JSR GetChannelRegister      ; 8C80
    BCS B165_8C8B               ; 8C83
    STA SQ1_SWEEP,X             ; 8C85
    JSR SoundRegisterDelay      ; 8C88
B165_8C8B:
    LDX $0558                   ; 8C8B
    INY                         ; 8C8E
B165_8C8F:
    JMP B165_8C1A               ; 8C8F
B165_8C92:
    LDA $0513,X                 ; 8C92
    AND #$7F                    ; 8C95
    STA $0513,X                 ; 8C97
    LDA #$7F                    ; 8C9A
    JMP B165_8C79               ; 8C9C
B165_8C9F:
    STA TRI_LINEAR              ; 8C9F
    JSR SoundRegisterDelay      ; 8CA2
    INY                         ; 8CA5
    JMP B165_8C1A               ; 8CA6
B165_8CA9:
    CMP #$00                    ; 8CA9
    BNE B165_8C8F               ; 8CAB
    .byte $C8,$4C,$1A,$8C
B165_8CB1:
    CPX #$05                    ; 8CB1
    BNE B165_8CBC               ; 8CB3
    LDA ($F0),Y                 ; 8CB5
    CMP #$10                    ; 8CB7
    BNE B165_8CBC               ; 8CB9
    .byte $C8
B165_8CBC:
    LDA $050D,X                 ; 8CBC
    STA $0501,X                 ; 8CBF
    LDA ($F0),Y                 ; 8CC2
    CPX #$02                    ; 8CC4
    BEQ B165_8CEB               ; 8CC6
    LSR A                       ; 8CC8
    LSR A                       ; 8CC9
    LSR A                       ; 8CCA
    LSR A                       ; 8CCB
    STA $0561,X                 ; 8CCC
    CPX #$05                    ; 8CCF
    BEQ B165_8CDD               ; 8CD1
    .byte $BD,$67,$05,$29,$10,$F0,$2D,$BD,$61,$05
B165_8CDD:
    ORA $0567,X                 ; 8CDD
    JSR GetChannelRegister      ; 8CE0
    BCS B165_8CEB               ; 8CE3
    STA SQ1_VOL,X               ; 8CE5
    JSR SoundRegisterDelay      ; 8CE8
B165_8CEB:
    LDX $0558                   ; 8CEB
    LDA ($F0),Y                 ; 8CEE
    AND #$0F                    ; 8CF0
    CPX #$05                    ; 8CF2
    BEQ B165_8CFF               ; 8CF4
    .byte $85,$FD,$B1,$F0,$F0,$03,$C8,$B1,$F0
B165_8CFF:
    STA $FC                     ; 8CFF
    JSR WriteChannelPeriod      ; 8D01
    JMP SaveStreamPointer       ; 8D04
    .byte $BD,$67,$05,$4C,$E0,$8C
B165_8D0D:
    LDA ($F0),Y                 ; 8D0D
    AND #$0F                    ; 8D0F
    TAX                         ; 8D11
    INX                         ; 8D12
    LDA #$00                    ; 8D13
    STA $0564                   ; 8D15
    LDA $0563                   ; 8D18
    STA $F2                     ; 8D1B
    BEQ B165_8D36               ; 8D1D
    CMP #$80                    ; 8D1F
    BCS B165_8D4D               ; 8D21
    INC $F2                     ; 8D23
    LDA $F2                     ; 8D25
B165_8D27:
    DEX                         ; 8D27
    BEQ B165_8D32               ; 8D28
    CLC                         ; 8D2A
    ADC $F2                     ; 8D2B
    BCS B165_8D36               ; 8D2D
    JMP B165_8D27               ; 8D2F
B165_8D32:
    CMP #$80                    ; 8D32
    BCC B165_8D38               ; 8D34
B165_8D36:
    .byte $A9,$90
B165_8D38:
    STA TRI_LINEAR              ; 8D38
    JSR SoundRegisterDelay      ; 8D3B
    STA $0589                   ; 8D3E
    LDX $0558                   ; 8D41
    LDA $0572,X                 ; 8D44
    BPL B165_8D4A               ; 8D47
    .byte $60
B165_8D4A:
    JMP B165_8DEB               ; 8D4A
B165_8D4D:
    SEC                         ; 8D4D
    SBC #$80                    ; 8D4E
    JMP B165_8D38               ; 8D50
B165_8D53:
    LDA #$01                    ; 8D53
    STA $0599,X                 ; 8D55
    LDA $0561,X                 ; 8D58
    JSR SetChannelVolume        ; 8D5B
    LDA $0597,X                 ; 8D5E
    AND #$0F                    ; 8D61
    STA $059B,X                 ; 8D63
    LDA $0513,X                 ; 8D66
    AND #$BB                    ; 8D69
    ORA #$02                    ; 8D6B
    STA $0513,X                 ; 8D6D
    LDA $0572,X                 ; 8D70
    AND #$DF                    ; 8D73
    STA $0572,X                 ; 8D75
    JMP B165_8DEB               ; 8D78
B165_8D7B:
    LDA $0572,X                 ; 8D7B
    AND #$DF                    ; 8D7E
    STA $0572,X                 ; 8D80
    LDA $05B9,X                 ; 8D83
    LSR A                       ; 8D86
    BCC B165_8D91               ; 8D87
    .byte $BD,$72,$05,$09,$20,$9D,$72,$05
B165_8D91:
    RTS                         ; 8D91
B165_8D92:
    AND #$7F                    ; 8D92
    STA $F4                     ; 8D94
    TXA                         ; 8D96
    SEC                         ; 8D97
    SBC $F4                     ; 8D98
    BCS B165_8E04               ; 8D9A
    SEC                         ; 8D9C
    SBC #$E8                    ; 8D9D
    TAX                         ; 8D9F
    LDA B165_946B,X             ; 8DA0
    STA $FC                     ; 8DA3
    INX                         ; 8DA5
    LDA B165_946B,X             ; 8DA6
    STA $FD                     ; 8DA9
    JMP B165_8E10               ; 8DAB
StartNote:
; note command: duration (SetNoteDuration), envelope restart, period from the note table shifted by the octave, written by WriteChannelPeriod
    JSR SetNoteDuration         ; 8DAE
    CPX #$02                    ; 8DB1
    BNE B165_8DB8               ; 8DB3
    JMP B165_8D0D               ; 8DB5
B165_8DB8:
    JSR B165_8D7B               ; 8DB8
    LDA $0597,X                 ; 8DBB
    BMI B165_8D53               ; 8DBE
    LDA #$00                    ; 8DC0
    STA $05BF,X                 ; 8DC2
    STA $059B,X                 ; 8DC5
    STA $059F,X                 ; 8DC8
    STA $059D,X                 ; 8DCB
    STA $0599,X                 ; 8DCE
    INC $0599,X                 ; 8DD1
    STY $F4                     ; 8DD4
    JSR StepVolumeEnvelope      ; 8DD6
    LDY $F4                     ; 8DD9
    LDA $0513,X                 ; 8DDB
    AND #$B9                    ; 8DDE
    STA $0513,X                 ; 8DE0
    LDA $0572,X                 ; 8DE3
    AND #$DF                    ; 8DE6
    STA $0572,X                 ; 8DE8
B165_8DEB:
    LDA ($F0),Y                 ; 8DEB
    AND #$F0                    ; 8DED
    LSR A                       ; 8DEF
    LSR A                       ; 8DF0
    LSR A                       ; 8DF1
    TAX                         ; 8DF2
    TYA                         ; 8DF3
    PHA                         ; 8DF4
    LDY $0558                   ; 8DF5
    LDA $058E,Y                 ; 8DF8
    BEQ B165_8E05               ; 8DFB
    BMI B165_8D92               ; 8DFD
    TXA                         ; 8DFF
    CLC                         ; 8E00
    ADC $058E,Y                 ; 8E01
B165_8E04:
    TAX                         ; 8E04
B165_8E05:
    LDA B165_9483,X             ; 8E05
    STA $FC                     ; 8E08
    INX                         ; 8E0A
    LDA B165_9483,X             ; 8E0B
    STA $FD                     ; 8E0E
B165_8E10:
    PLA                         ; 8E10
    TAY                         ; 8E11
    LDX $0558                   ; 8E12
    LDA $058B,X                 ; 8E15
    TAX                         ; 8E18
B165_8E19:
    CPX #$05                    ; 8E19
    BEQ B165_8E24               ; 8E1B
    LSR $FD                     ; 8E1D
    ROR $FC                     ; 8E1F
    INX                         ; 8E21
    BNE B165_8E19               ; 8E22
B165_8E24:
    LDX $0558                   ; 8E24
    LDA $FC                     ; 8E27
    STA $0591,X                 ; 8E29
    LDA $FD                     ; 8E2C
    STA $0594,X                 ; 8E2E
    CPX #$02                    ; 8E31
    BEQ B165_8E50               ; 8E33
    LDA $05BB,X                 ; 8E35
    BMI B165_8E3D               ; 8E38
    .byte $20,$B4,$8E
B165_8E3D:
    LDA $0572,X                 ; 8E3D
    AND #$10                    ; 8E40
    BEQ B165_8E50               ; 8E42
    .byte $BD,$AB,$05,$D0,$07,$98,$48,$20,$5F,$8A,$68,$A8
B165_8E50:
    JSR WriteChannelPeriod      ; 8E50
    JMP SaveStreamPointer       ; 8E53
WriteChannelPeriod:
; period to the channel's period registers (the high byte only when it changed)
    CPX #$05                    ; 8E56
    BEQ B165_8E87               ; 8E58
    JSR ApplyPitchOffset        ; 8E5A
    CPX #$02                    ; 8E5D
    BEQ B165_8E87               ; 8E5F
    LDA $0572,X                 ; 8E61
    AND #$10                    ; 8E64
    BEQ B165_8E70               ; 8E66
    .byte $BD,$AD,$05,$C9,$FF,$D0,$01,$60
B165_8E70:
    LDA $FD                     ; 8E70
    CMP $0555,X                 ; 8E72
    BNE B165_8E89               ; 8E75
    LDA $0513,X                 ; 8E77
    AND #$81                    ; 8E7A
    CMP #$81                    ; 8E7C
    BEQ B165_8E87               ; 8E7E
    LDA $0567,X                 ; 8E80
    AND #$10                    ; 8E83
    BNE B165_8E99               ; 8E85
B165_8E87:
    LDA $FD                     ; 8E87
B165_8E89:
    STA $0555,X                 ; 8E89
    ORA #$08                    ; 8E8C
    JSR GetChannelRegister      ; 8E8E
    BCS B165_8E99               ; 8E91
    STA SQ1_HI,X                ; 8E93
    JSR SoundRegisterDelay      ; 8E96
B165_8E99:
    LDA $FC                     ; 8E99
    LDX $0558                   ; 8E9B
    CPX #$02                    ; 8E9E
    BCS B165_8EA5               ; 8EA0
    STA $05A9,X                 ; 8EA2
B165_8EA5:
    JSR GetChannelRegister      ; 8EA5
    BCS B165_8EB0               ; 8EA8
    STA SQ1_LO,X                ; 8EAA
    JSR SoundRegisterDelay      ; 8EAD
B165_8EB0:
    LDX $0558                   ; 8EB0
    RTS                         ; 8EB3
    .byte $84,$F2,$BD,$BD,$05,$E0,$01,$D0,$02,$09,$04,$A8,$A5,$FD,$99,$C9
    .byte $05,$A5,$FC,$99,$C1,$05,$BD,$BB,$05,$29,$40,$F0,$1B,$BD,$BB,$05
    .byte $29,$BF,$9D,$BB,$05,$A9,$03,$85,$F4,$C8,$A5,$FD,$99,$C9,$05,$A5
    .byte $FC,$99,$C1,$05,$C6,$F4,$D0,$F1,$A4,$F2,$FE,$BD,$05,$BD,$BD,$05
    .byte $29,$03,$9D,$BD,$05,$60
ApplyPitchOffset:
; adds the channel's pitch offset (bit 7 picks the direction) to the period being written
    LDA $0586,X                 ; 8EFA
    STA $F2                     ; 8EFD
    BEQ B165_8F12               ; 8EFF
    .byte $10,$10,$29,$7F,$85,$F2,$A5,$FC,$18,$65,$F2,$85,$FC,$90,$02,$E6
    .byte $FD
B165_8F12:
    RTS                         ; 8F12
    .byte $A5,$FC,$38,$E5,$F2,$85,$FC,$B0,$02,$C6,$FD,$60
B165_8F1F:
    JSR SaveStreamPointer       ; 8F1F
    DEY                         ; 8F22
    JMP B165_8B8F               ; 8F23
SetNoteDuration:
; note time = the channel's base length times the command's low nibble; sets the release time
    LDA ($F0),Y                 ; 8F26
    AND #$0F                    ; 8F28
B165_8F2A:
    STA $F2                     ; 8F2A
    BEQ B165_8F3B               ; 8F2C
    LDA $050D,X                 ; 8F2E
B165_8F31:
    CLC                         ; 8F31
    ADC $050D,X                 ; 8F32
    DEC $F2                     ; 8F35
    BNE B165_8F31               ; 8F37
    BEQ B165_8F3E               ; 8F39
B165_8F3B:
    LDA $050D,X                 ; 8F3B
B165_8F3E:
    STA $0501,X                 ; 8F3E
    CPX #$02                    ; 8F41
    BCS B165_8F60               ; 8F43
    LDA $0572,X                 ; 8F45
    AND #$10                    ; 8F48
    BEQ B165_8F60               ; 8F4A
    .byte $BD,$AB,$05,$9D,$AD,$05,$FE,$AD,$05,$A9,$00,$9D,$B3,$05,$9D,$B7
    .byte $05,$9D,$B5,$05
B165_8F60:
    CPX #$02                    ; 8F60
    BEQ B165_8F76               ; 8F62
    CPX #$03                    ; 8F64
    BEQ B165_8F1F               ; 8F66
    LDA $05A3,X                 ; 8F68
    JSR ScaleNoteTime           ; 8F6B
    STA $05A1,X                 ; 8F6E
    LDA #$01                    ; 8F71
    STA $05A7,X                 ; 8F73
B165_8F76:
    RTS                         ; 8F76
ScaleNoteTime:
; (note time times the low nibble of A) divided by 16
    AND #$0F                    ; 8F77
    STA $F2                     ; 8F79
    LDA #$00                    ; 8F7B
    STA $F4                     ; 8F7D
    STA $F5                     ; 8F7F
B165_8F81:
    DEC $F2                     ; 8F81
    BMI B165_8F93               ; 8F83
    CLC                         ; 8F85
    LDA $0501,X                 ; 8F86
    ADC $F4                     ; 8F89
    STA $F4                     ; 8F8B
    BCC B165_8F81               ; 8F8D
    .byte $E6,$F5,$D0,$EE
B165_8F93:
    ASL A                       ; 8F93
    ROL $F5                     ; 8F94
    ASL A                       ; 8F96
    ROL $F5                     ; 8F97
    ASL A                       ; 8F99
    ROL $F5                     ; 8F9A
    ASL A                       ; 8F9C
    ROL $F5                     ; 8F9D
    LDA $F5                     ; 8F9F
    RTS                         ; 8FA1
GetChannelRegister:
; X = APU register offset of channel X (from a table); carry set when channel 0 is overridden by channel 4
    PHA                         ; 8FA2
    CPX #$00                    ; 8FA3
    BEQ B165_8FAE               ; 8FA5
B165_8FA7:
    CLC                         ; 8FA7
    LDA B165_9449,X             ; 8FA8
    TAX                         ; 8FAB
    PLA                         ; 8FAC
    RTS                         ; 8FAD
B165_8FAE:
    LDA $050B                   ; 8FAE
    BEQ B165_8FA7               ; 8FB1
    .byte $38,$D0,$F2
    JSR B165_8F2A               ; 8FB6
    LDA #$00                    ; 8FB9
    CPX #$02                    ; 8FBB
    BNE B165_8FC5               ; 8FBD
    JSR SilenceTriangle         ; 8FBF
    JMP B165_8FD2               ; 8FC2
B165_8FC5:
    LDA #$30                    ; 8FC5
    JSR GetChannelRegister      ; 8FC7
    BCS B165_8FD2               ; 8FCA
    STA SQ1_VOL,X               ; 8FCC
    JSR SoundRegisterDelay      ; 8FCF
B165_8FD2:
    LDX $0558                   ; 8FD2
    LDA $0513,X                 ; 8FD5
    ORA #$40                    ; 8FD8
    STA $0513,X                 ; 8FDA
    JMP SaveStreamPointer       ; 8FDD
    STA $050D,X                 ; 8FE0
    INY                         ; 8FE3
    LDA ($F0),Y                 ; 8FE4
    CPX #$02                    ; 8FE6
    BEQ B165_903F               ; 8FE8
    AND #$F0                    ; 8FEA
    STA $0567,X                 ; 8FEC
    LDA ($F0),Y                 ; 8FEF
    AND #$0F                    ; 8FF1
    STA $0561,X                 ; 8FF3
    INY                         ; 8FF6
    LDA ($F0),Y                 ; 8FF7
    AND #$40                    ; 8FF9
    BNE B165_9002               ; 8FFB
    LDA ($F0),Y                 ; 8FFD
    JMP B165_900E               ; 8FFF
B165_9002:
    LDA $0572,X                 ; 9002
    ORA #$80                    ; 9005
    STA $0572,X                 ; 9007
    LDA ($F0),Y                 ; 900A
    AND #$BF                    ; 900C
B165_900E:
    STA $0597,X                 ; 900E
    BPL B165_9017               ; 9011
    .byte $A9,$00,$F0,$03
B165_9017:
    LDA $0561,X                 ; 9017
    STA $056D,X                 ; 901A
    INY                         ; 901D
    LDA ($F0),Y                 ; 901E
    AND #$0F                    ; 9020
    STA $05A3,X                 ; 9022
    LDA ($F0),Y                 ; 9025
    LSR A                       ; 9027
    LSR A                       ; 9028
    LSR A                       ; 9029
    LSR A                       ; 902A
    STA $05A5,X                 ; 902B
    LDA $05A5,X                 ; 902E
    BNE B165_9038               ; 9031
    .byte $A9,$01,$9D,$A5,$05
B165_9038:
    STA $05A7,X                 ; 9038
    INY                         ; 903B
    JMP B165_8B2E               ; 903C
B165_903F:
    STA $0563                   ; 903F
    INY                         ; 9042
    JMP B165_8B2E               ; 9043
    STA $F2                     ; 9046
    LDA $0572,X                 ; 9048
    AND #$7F                    ; 904B
    STA $0572,X                 ; 904D
    LDA $F2                     ; 9050
    CMP #$06                    ; 9052
    BCS B165_905D               ; 9054
    STA $058B,X                 ; 9056
    INY                         ; 9059
    JMP B165_8B2E               ; 905A
B165_905D:
    AND #$0F                    ; 905D
    SEC                         ; 905F
    SBC #$06                    ; 9060
    ASL A                       ; 9062
    TAX                         ; 9063
    LDA B165_9075,X             ; 9064
    STA $F2                     ; 9067
    INX                         ; 9069
    LDA B165_9075,X             ; 906A
    STA $F3                     ; 906D
    LDX $0558                   ; 906F
    JMP ($00F2)                 ; 9072
B165_9075:
    .byte $89,$90,$A0,$90,$B2,$90,$B6,$90,$E8,$90,$FB,$90,$4B,$91,$7B,$91
    .byte $88,$91,$7B,$91,$C8,$B1,$F0,$9D,$0D,$05,$BD,$72,$05,$10,$08,$BD
    .byte $0D,$05,$29,$0F,$9D,$0D,$05,$C8,$4C,$2E,$8B,$C8,$B1,$F0,$9D,$97
    .byte $05,$BD,$72,$05,$29,$7F,$9D,$72,$05,$C8,$4C,$2E,$8B,$C8,$4C,$1E
    .byte $90
    INY                         ; 90B6
    LDA ($F0),Y                 ; 90B7
    BEQ B165_90D0               ; 90B9
    AND #$0F                    ; 90BB
    BEQ B165_90E0               ; 90BD
    .byte $B1,$F0,$9D,$B9,$05,$BD,$72,$05,$09,$20,$9D,$72,$05
B165_90CC:
    INY                         ; 90CC
    JMP B165_8B2E               ; 90CD
B165_90D0:
    LDA $0572,X                 ; 90D0
    AND #$DF                    ; 90D3
    STA $0572,X                 ; 90D5
    LDA #$00                    ; 90D8
    STA $05B9,X                 ; 90DA
    JMP B165_90CC               ; 90DD
B165_90E0:
    LDA ($F0),Y                 ; 90E0
    STA $0567,X                 ; 90E2
    JMP B165_90CC               ; 90E5
    INY                         ; 90E8
    LDA ($F0),Y                 ; 90E9
    BMI B165_90F5               ; 90EB
    ASL A                       ; 90ED
B165_90EE:
    STA $058E,X                 ; 90EE
    INY                         ; 90F1
    JMP B165_8B2E               ; 90F2
B165_90F5:
    ASL A                       ; 90F5
    ORA #$80                    ; 90F6
    JMP B165_90EE               ; 90F8
    .byte $C8,$B1,$F0,$F0,$3F,$38,$E9,$50,$9D,$B1,$05,$BD,$72,$05,$09,$10
    .byte $9D,$72,$05,$C8,$B1,$F0,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$F2,$C6,$F2,$F0,$0D,$BD,$0D,$05,$18,$7D,$0D,$05,$C6,$F2,$D0
    .byte $F9,$F0,$03,$BD,$0D,$05,$9D,$AB,$05,$B1,$F0,$29,$0F,$9D,$AF,$05
    .byte $C8,$4C,$2E,$8B,$BD,$72,$05,$29,$EF,$9D,$72,$05,$C8,$4C,$2E,$8B
    .byte $C8,$BD,$72,$05,$10,$08,$B1,$F0,$29,$0F,$F0,$1D,$D0,$04,$B1,$F0
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$BB,$05
    .byte $A9,$00,$9D,$BD,$05,$C8,$4C,$2E,$8B,$A9,$80,$9D,$BB,$05,$D0,$F5
    .byte $C8,$B1,$F0,$9D,$86,$05,$BD,$13,$05,$C8,$4C,$2E,$8B,$C8,$B1,$F0
    .byte $8D,$6A,$05,$A9,$00,$8D,$70,$05,$C8,$4C,$2E,$8B
B165_9197:
    LDA $0531,X                 ; 9197
    STA $0525,X                 ; 919A
    LDA $0537,X                 ; 919D
    STA $052B,X                 ; 91A0
    JMP B165_91D9               ; 91A3
B165_91A6:
    INY                         ; 91A6
    LDA ($F0),Y                 ; 91A7
    CMP #$FF                    ; 91A9
    BNE B165_91CF               ; 91AB
    INY                         ; 91AD
    LDA ($F0),Y                 ; 91AE
    STA $0525,X                 ; 91B0
    STA $F2                     ; 91B3
    INY                         ; 91B5
    LDA ($F0),Y                 ; 91B6
    STA $052B,X                 ; 91B8
    STA $F1                     ; 91BB
    LDA $F2                     ; 91BD
    STA $F0                     ; 91BF
    LDY #$00                    ; 91C1
B165_91C3:
    LDA $0513,X                 ; 91C3
    LSR A                       ; 91C6
    BCS B165_91CC               ; 91C7
    JMP B165_8B2E               ; 91C9
B165_91CC:
    JMP B165_8C1A               ; 91CC
B165_91CF:
    INC $0519,X                 ; 91CF
    CMP $0519,X                 ; 91D2
    BEQ B165_91E7               ; 91D5
    BCS B165_9197               ; 91D7
B165_91D9:
    LDY #$00                    ; 91D9
    LDA $0525,X                 ; 91DB
    STA $F0                     ; 91DE
    LDA $052B,X                 ; 91E0
    STA $F1                     ; 91E3
    BNE B165_91C3               ; 91E5
B165_91E7:
    LDA #$00                    ; 91E7
    STA $0519,X                 ; 91E9
    LDA $0513,X                 ; 91EC
    AND #$F7                    ; 91EF
    STA $0513,X                 ; 91F1
    INY                         ; 91F4
    TYA                         ; 91F5
    CLC                         ; 91F6
    ADC $F0                     ; 91F7
    STA $F0                     ; 91F9
    LDA #$00                    ; 91FB
    TAY                         ; 91FD
    ADC $F1                     ; 91FE
    STA $F1                     ; 9200
    LDA $0513,X                 ; 9202
    LSR A                       ; 9205
    BCS B165_920B               ; 9206
    .byte $4C,$2E,$8B
B165_920B:
    LDA $0513,X                 ; 920B
    AND #$FB                    ; 920E
    STA $0513,X                 ; 9210
    JMP B165_8C1A               ; 9213
RunStreamControl:
; stream commands $FB-$FF: loop start/count, call, return, end
    CMP #$0E                    ; 9216
    BEQ B165_91A6               ; 9218
    BCC B165_921F               ; 921A
    JMP EndSoundChannel         ; 921C
B165_921F:
    CMP #$0D                    ; 921F
    BEQ B165_925C               ; 9221
    CMP #$0C                    ; 9223
    BEQ B165_9250               ; 9225
    CMP #$0B                    ; 9227
    BEQ B165_9236               ; 9229
    .byte $B1,$F0,$29,$0F,$9D,$6D,$05,$C8,$4C,$2E,$8B
B165_9236:
    INY                         ; 9236
    TYA                         ; 9237
    CLC                         ; 9238
    ADC $F0                     ; 9239
    STA $0531,X                 ; 923B
    LDA #$00                    ; 923E
    ADC $F1                     ; 9240
    STA $0537,X                 ; 9242
    LDA $0513,X                 ; 9245
    ORA #$08                    ; 9248
    STA $0513,X                 ; 924A
    JMP RunSoundStream          ; 924D
B165_9250:
    INY                         ; 9250
    LDA $0513,X                 ; 9251
    AND #$DF                    ; 9254
    STA $0513,X                 ; 9256
    JMP RunSoundStream          ; 9259
B165_925C:
    LDA $0513,X                 ; 925C
    AND #$20                    ; 925F
    BEQ B165_9266               ; 9261
    JMP B165_9284               ; 9263
B165_9266:
    JSR ReadStreamPointer       ; 9266
    INY                         ; 9269
    TYA                         ; 926A
    CLC                         ; 926B
    ADC $F0                     ; 926C
    STA $0549,X                 ; 926E
    LDA #$00                    ; 9271
    TAY                         ; 9273
    ADC $F1                     ; 9274
    STA $054F,X                 ; 9276
    LDA $0513,X                 ; 9279
    ORA #$20                    ; 927C
    STA $0513,X                 ; 927E
    JMP B165_91D9               ; 9281
B165_9284:
    LDA $0549,X                 ; 9284
    STA $F0                     ; 9287
    LDA $054F,X                 ; 9289
    STA $F1                     ; 928C
    LDA $0513,X                 ; 928E
    AND #$DF                    ; 9291
    STA $0513,X                 ; 9293
    LDY #$00                    ; 9296
    JMP RunSoundStream          ; 9298
EndSoundChannel:
; clears the channel's sound number and jumps through its end-handler table
    LDA $0507,X                 ; 929B
    STA $F4                     ; 929E
    LDA #$00                    ; 92A0
    STA $0507,X                 ; 92A2
    TXA                         ; 92A5
    ASL A                       ; 92A6
    TAX                         ; 92A7
    LDA B165_9457,X             ; 92A8
    STA $F2                     ; 92AB
    INX                         ; 92AD
    LDA B165_9457,X             ; 92AE
    STA $F3                     ; 92B1
    LDX $0558                   ; 92B3
    JMP ($00F2)                 ; 92B6
    LDA #$30                    ; 92B9
    JSR GetChannelRegister      ; 92BB
    BCS B165_92C6               ; 92BE
    STA SQ1_VOL,X               ; 92C0
    JSR SoundRegisterDelay      ; 92C3
B165_92C6:
    LDX $0558                   ; 92C6
    RTS                         ; 92C9
SilenceTriangle:
; SND_CHN $0B, triangle linear counter 0, SND_CHN $0F
    LDA #$0B                    ; 92CA
    STA SND_CHN                 ; 92CC
    LDA #$00                    ; 92CF
    STA TRI_LINEAR              ; 92D1
    LDA #$0F                    ; 92D4
    STA SND_CHN                 ; 92D6
    RTS                         ; 92D9
    .byte $AE,$5D,$05,$A9,$30,$9D,$00,$40,$20,$2D,$93,$A9,$7F,$9D,$01,$40
    .byte $20,$2D,$93,$AD,$17,$05,$29,$F9,$8D,$17,$05,$8E,$8A,$05,$BD,$07
    .byte $05,$F0,$06,$AC,$5D,$05,$20,$9E,$87,$AE,$58,$05,$60,$A9,$30,$8D
    .byte $0C,$40,$20,$2D,$93,$60
SaveStreamPointer:
; stores the stream position + Y + 1 as the channel's stream pointer
    INY                         ; 9310
    TYA                         ; 9311
    CLC                         ; 9312
    ADC $F0                     ; 9313
    STA $0525,X                 ; 9315
    LDA #$00                    ; 9318
    ADC $F1                     ; 931A
    STA $052B,X                 ; 931C
    RTS                         ; 931F
ReadStreamPointer:
; the next two stream bytes become the channel's stream pointer
    INY                         ; 9320
    LDA ($F0),Y                 ; 9321
    STA $0525,X                 ; 9323
    INY                         ; 9326
    LDA ($F0),Y                 ; 9327
    STA $052B,X                 ; 9329
    RTS                         ; 932C
SoundRegisterDelay:
; ten NOPs; called after every APU register write
    NOP                         ; 932D
    NOP                         ; 932E
    NOP                         ; 932F
    NOP                         ; 9330
    NOP                         ; 9331
    NOP                         ; 9332
    NOP                         ; 9333
    NOP                         ; 9334
    NOP                         ; 9335
    NOP                         ; 9336
    RTS                         ; 9337
UpdateSound:
; called by the NMI: CheckPowerAndIdle, then the sound request ($FF none, $FE stop all, otherwise StartSoundRequest), then UpdateSoundChannels
    JSR CheckPowerAndIdle       ; 9338
    LDA $05CD                   ; 933B
    CMP #$FF                    ; 933E
    BEQ B165_934E               ; 9340
    CMP #$FE                    ; 9342
    BEQ B165_9352               ; 9344
    JSR StartSoundRequest       ; 9346
    LDA #$FF                    ; 9349
    STA $05CD                   ; 934B
B165_934E:
    JSR UpdateSoundChannels     ; 934E
    RTS                         ; 9351
B165_9352:
    LDA #$00                    ; 9352
    STA $0507                   ; 9354
    STA $0508                   ; 9357
    STA $0509                   ; 935A
    STA $050A                   ; 935D
    STA $050B                   ; 9360
    STA $050C                   ; 9363
    JSR SilenceAPU              ; 9366
    JSR UpdateSoundChannels     ; 9369
    LDA #$FF                    ; 936C
    STA $05CD                   ; 936E
    RTS                         ; 9371
StartSoundRequest:
; the sound request through a table to StartSound
    LDY $05CD                   ; 9372
    LDA B165_971E,Y             ; 9375
    JSR StartSound              ; 9378
    RTS                         ; 937B
B165_937C:
    STA $05CB                   ; 937C
    LDA #$3D                    ; 937F
    JSR B165_938E               ; 9381
    LDA $05CB                   ; 9384
    JSR StartSound              ; 9387
    TAY                         ; 938A
    LDA #$07                    ; 938B
    RTS                         ; 938D
B165_938E:
    LDY #$31                    ; 938E
    CMP #$32                    ; 9390
    BEQ B165_939A               ; 9392
    CMP #$36                    ; 9394
    BEQ B165_939A               ; 9396
    LDY #$3D                    ; 9398
B165_939A:
    LDA #$07                    ; 939A
    RTS                         ; 939C
CheckPowerAndIdle:
; CheckPowerButton then CheckIdlePowerOff
    JSR CheckPowerButton        ; 939D
    JSR CheckIdlePowerOff       ; 93A0
    RTS                         ; 93A3
CheckPowerButton:
; on a change of $412C bit 7: a short press jumps to ReturnToMenu, a hold of $0FF4 frames writes $411C (power off) and clears the signature $0FFC-$0FFF
    LDA $0FF0                   ; 93A4
    EOR VT_412C                 ; 93A7
    AND #$80                    ; 93AA
    BEQ B165_93E2               ; 93AC
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$1F,$AD
    .byte $F1,$0F,$CD,$F4,$0F,$B0,$03,$4C,$EE,$FC,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F,$60,$A9,$00
    .byte $8D,$F1,$0F,$60
B165_93E2:
    LDA $0FF0                   ; 93E2
    BEQ B165_93F1               ; 93E5
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
B165_93F1:
    RTS                         ; 93F1
CheckIdlePowerOff:
; idle counter $0FF2/$0FF3 reset by any held button; past $0FF6/$0FF7 writes $411C (power off) and clears the signature
    LDA VT_412C                 ; 93F2
    AND #$80                    ; 93F5
    BNE B165_943C               ; 93F7
    LDA PadHeld                 ; 93F9
    BEQ B165_9406               ; 93FB
    LDA #$00                    ; 93FD
    STA $0FF2                   ; 93FF
    STA $0FF3                   ; 9402
    RTS                         ; 9405
B165_9406:
    LDA $0FF2                   ; 9406
    CLC                         ; 9409
    ADC #$01                    ; 940A
    STA $0FF2                   ; 940C
    LDA $0FF3                   ; 940F
    ADC #$00                    ; 9412
    STA $0FF3                   ; 9414
    LDA $0FF3                   ; 9417
    CMP $0FF7                   ; 941A
    BCC B165_943C               ; 941D
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$13,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F
B165_943C:
    RTS                         ; 943C
B165_943D:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B165_9449:
    .byte $00,$04,$08,$0C,$00,$0C
B165_944F:
    .byte $CB,$88,$77,$89,$8B,$89,$DC,$89
B165_9457:
    .byte $B9,$92,$B9,$92,$CA,$92,$07,$93,$DA,$92,$B9,$92
B165_9463:
    .byte $B6,$8F,$E0,$8F,$46,$90,$16,$92
B165_946B:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B165_9483:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$01,$97,$00,$05,$01,$97,$00,$05,$07,$97,$00,$05,$14,$97
    .byte $00,$05,$14,$97
B165_94C7:
    .byte $29,$95,$2F,$95,$35,$95,$3B,$95,$41,$95,$48,$95,$4E,$95,$54,$95
    .byte $5A,$95,$61,$95,$65,$95,$6B,$95,$71,$95,$7B,$95,$81,$95,$87,$95
    .byte $8C,$95,$93,$95,$9A,$95,$A0,$95,$A5,$95,$AB,$95,$B2,$95,$B8,$95
    .byte $BF,$95,$C5,$95,$CE,$95,$D3,$95,$DA,$95,$E0,$95,$E7,$95,$ED,$95
    .byte $F3,$95,$FC,$95,$04,$96,$0A,$96,$0F,$96,$15,$96,$1C,$96,$23,$96
    .byte $29,$96,$30,$96,$3F,$96,$4E,$96,$5D,$96,$6C,$96,$71,$96,$72,$96
    .byte $82,$96,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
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
B165_9691:
    .byte $0F
B165_9692:
    .byte $00
B165_9693:
    .byte $05
B165_9694:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B165_971E:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B165_974E:
    .incbin "baserom.bin", $2CB74E, $08B2   ; 20% read by CPU
