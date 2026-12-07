; Bounce -- bank $15D, file $2BA000-$2BBFFF, CPU $8000-$9FFF
; code 2557 bytes, CPU data 1209, graphics 0, untouched 4952
.segment "BANK_15D"

    .incbin "baserom.bin", $2BA000, $0773   ; 32% read by CPU
StopAllSounds:
; clear the sound number of all six channels, then SilenceApu
    LDA #$00                    ; 8773
    STX $F2                     ; 8775
    TAX                         ; 8777
B15D_8778:
    STA $0507,X                 ; 8778
    INX                         ; 877B
    CPX #$06                    ; 877C
    BCC B15D_8778               ; 877E
    STA $056A                   ; 8780
    LDX $F2                     ; 8783
SilenceApu:
; triangle off and on, square/noise volume $30, sweeps $7F (ApuWriteDelay after each write)
    LDA #$0B                    ; 8785
    STA SND_CHN                 ; 8787
    LDA #$00                    ; 878A
    STA TRI_LINEAR              ; 878C
    LDA #$0F                    ; 878F
    STA SND_CHN                 ; 8791
    LDA #$30                    ; 8794
    STA SQ1_VOL                 ; 8796
    JSR ApuWriteDelay           ; 8799
    STA SQ2_VOL                 ; 879C
    JSR ApuWriteDelay           ; 879F
    STA NOISE_VOL               ; 87A2
    JSR ApuWriteDelay           ; 87A5
    LDA #$7F                    ; 87A8
    JSR ApuWriteDelay           ; 87AA
    STA SQ1_SWEEP               ; 87AD
    JSR ApuWriteDelay           ; 87B0
    STA SQ2_SWEEP               ; 87B3
    RTS                         ; 87B6
PlaySound:
; A = sound number: kept in RAM; >= $37 goes elsewhere, >= $28 StopAllSounds first; then StartSoundTracks
    STA $055E                   ; 87B7
    CMP #$37                    ; 87BA
    BCC B15D_87C1               ; 87BC
    .byte $4C,$D9,$8C
B15D_87C1:
    CMP #$28                    ; 87C1
    BCC B15D_87C8               ; 87C3
    JSR StopAllSounds           ; 87C5
B15D_87C8:
    JMP StartSoundTracks        ; 87C8
StartSoundTracks:
; the sound's track list from a pointer table: for each track, if the sound outranks the channel's current one, set the channel's data pointer and reset its state
    STX $F4                     ; 87CB
    STY $F5                     ; 87CD
    LDA $055E                   ; 87CF
    ASL A                       ; 87D2
    TAY                         ; 87D3
    LDA B15D_983E,Y             ; 87D4
    STA $F8                     ; 87D7
    INY                         ; 87D9
    LDA B15D_983E,Y             ; 87DA
    STA $F9                     ; 87DD
    LDY #$00                    ; 87DF
    LDA ($F8),Y                 ; 87E1
    STA $FA                     ; 87E3
B15D_87E5:
    INY                         ; 87E5
    LDA ($F8),Y                 ; 87E6
    TAX                         ; 87E8
    LDA $055E                   ; 87E9
    CMP $0507,X                 ; 87EC
    BCS B15D_87F6               ; 87EF
    .byte $C8,$C8,$4C,$5C,$88
B15D_87F6:
    INY                         ; 87F6
    LDA ($F8),Y                 ; 87F7
    STA $0525,X                 ; 87F9
    STA $F6                     ; 87FC
    INY                         ; 87FE
    LDA ($F8),Y                 ; 87FF
    STA $052B,X                 ; 8801
    STA $F7                     ; 8804
    LDA #$00                    ; 8806
    STA $0519,X                 ; 8808
    LDA #$01                    ; 880B
    STA $0501,X                 ; 880D
    CPX #$03                    ; 8810
    BEQ B15D_8840               ; 8812
    LDA #$F8                    ; 8814
    STA $0555,X                 ; 8816
    CPX #$05                    ; 8819
    BEQ B15D_8840               ; 881B
    LDA #$00                    ; 881D
    STA $0572,X                 ; 881F
    STA $056D,X                 ; 8822
    STA $0586,X                 ; 8825
    CPX #$04                    ; 8828
    BEQ B15D_8840               ; 882A
    STA $058E,X                 ; 882C
    CPX #$02                    ; 882F
    BEQ B15D_8840               ; 8831
    STA $05B9,X                 ; 8833
    LDA #$01                    ; 8836
    STA $05AD,X                 ; 8838
    LDA #$80                    ; 883B
    STA $05BB,X                 ; 883D
B15D_8840:
    STY $F2                     ; 8840
    LDY #$00                    ; 8842
    LDA ($F6),Y                 ; 8844
    INY                         ; 8846
    CMP #$10                    ; 8847
    BCC B15D_8850               ; 8849
    CPX #$04                    ; 884B
    BEQ B15D_8850               ; 884D
    DEY                         ; 884F
B15D_8850:
    TYA                         ; 8850
    STA $0513,X                 ; 8851
    LDY $F2                     ; 8854
    LDA $055E                   ; 8856
    STA $0507,X                 ; 8859
    DEC $FA                     ; 885C
    BMI B15D_8863               ; 885E
    JMP B15D_87E5               ; 8860
B15D_8863:
    LDX $F4                     ; 8863
    LDY $F5                     ; 8865
    RTS                         ; 8867
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$85,$87,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0,$00,$20,$8E,$88,$60
B15D_8884:
    LDA #$30                    ; 8884
    STA SQ1_VOL,X               ; 8886
    JSR ApuWriteDelay           ; 8889
    BNE B15D_88A0               ; 888C
B15D_888E:
    LDA $0513,X                 ; 888E
    AND #$41                    ; 8891
    ORA $0569                   ; 8893
    BNE B15D_8884               ; 8896
    LDA $055B,X                 ; 8898
    JSR B15D_89F8               ; 889B
    LDX #$00                    ; 889E
B15D_88A0:
    LDA $05A9,X                 ; 88A0
    STA SQ1_LO,Y                ; 88A3
    JSR ApuWriteDelay           ; 88A6
    LDA $0555,X                 ; 88A9
    ORA #$08                    ; 88AC
    STA SQ1_HI,Y                ; 88AE
    JMP ApuWriteDelay           ; 88B1
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$68
    .byte $88
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for each channel that has a sound
    LDX #$00                    ; 88D5
    LDY #$00                    ; 88D7
B15D_88D9:
    STX $0558                   ; 88D9
    STY $055D                   ; 88DC
    LDA $0507,X                 ; 88DF
    BEQ B15D_88E7               ; 88E2
    JSR UpdateSoundChannel      ; 88E4
B15D_88E7:
    INX                         ; 88E7
    CPX #$06                    ; 88E8
    BEQ B15D_88F3               ; 88EA
    LDA B15D_9539,X             ; 88EC
    TAY                         ; 88EF
    JMP B15D_88D9               ; 88F0
B15D_88F3:
    RTS                         ; 88F3
UpdateSoundChannel:
; count down the channel's note timer and read its next commands, or run its envelope
    JSR B15D_947E               ; 88F4
    LDA $0569                   ; 88F7
    BEQ B15D_8903               ; 88FA
    .byte $BD,$07,$05,$C9,$27,$D0,$F0
B15D_8903:
    DEC $0501,X                 ; 8903
    BNE B15D_891A               ; 8906
    LDY #$00                    ; 8908
    LDA $0525,X                 ; 890A
    STA $F0                     ; 890D
    LDA $052B,X                 ; 890F
    STA $F1                     ; 8912
    LDA $0513,X                 ; 8914
    JMP B15D_8C18               ; 8917
B15D_891A:
    CPX #$02                    ; 891A
    BEQ B15D_898F               ; 891C
    BCS B15D_88F3               ; 891E
    LDA $0513,X                 ; 8920
    AND #$41                    ; 8923
    BNE B15D_88F3               ; 8925
    LDA $05BB,X                 ; 8927
    BMI B15D_8950               ; 892A
    .byte $BD,$0D,$05,$85,$F2,$BD,$BB,$05,$29,$10,$F0,$05,$A5,$F2,$0A,$85
    .byte $F2,$BD,$01,$05,$38,$E5,$F2,$F0,$3A,$B0,$F9,$BD,$13,$05,$29,$06
    .byte $C9,$06,$F0,$0F
B15D_8950:
    LDA $0572,X                 ; 8950
    AND #$10                    ; 8953
    BEQ B15D_895F               ; 8955
    .byte $DE,$AD,$05,$D0,$03,$FE,$AD,$05
B15D_895F:
    DEC $0599,X                 ; 895F
    BNE B15D_897E               ; 8962
    INC $0599,X                 ; 8964
    JSR B15D_8A82               ; 8967
    LDA $0513,X                 ; 896A
    AND #$06                    ; 896D
    TAY                         ; 896F
    LDA B15D_953F,Y             ; 8970
    STA $F2                     ; 8973
    INY                         ; 8975
    LDA B15D_953F,Y             ; 8976
    STA $F3                     ; 8979
    JMP ($00F2)                 ; 897B
B15D_897E:
    RTS                         ; 897E
    .byte $BD,$91,$05,$85,$FC,$BD,$94,$05,$85,$FD,$20,$A4,$8F,$4C,$47,$89
B15D_898F:
    INC $0564                   ; 898F
    LDA $0564                   ; 8992
    AND #$40                    ; 8995
    BNE B15D_89BA               ; 8997
    LDA $0564                   ; 8999
    AND #$0F                    ; 899C
    BNE B15D_89BA               ; 899E
    LDA $0561,X                 ; 89A0
    BEQ B15D_89BA               ; 89A3
    CMP #$80                    ; 89A5
    BCS B15D_89BA               ; 89A7
    LDA $0589                   ; 89A9
    SEC                         ; 89AC
    SBC #$40                    ; 89AD
    BCC B15D_89BA               ; 89AF
    .byte $8D,$89,$05,$8D,$08,$40,$20,$1D,$94
B15D_89BA:
    RTS                         ; 89BA
StepVolumeEnvelope:
; envelope table entry for the channel: duration in the high nibble, volume in the low, $FE loops; volume | duty to the channel's volume register
    LDA $0597,X                 ; 89BB
    ASL A                       ; 89BE
    TAY                         ; 89BF
    LDA B15D_95B7,Y             ; 89C0
    STA $F2                     ; 89C3
    INY                         ; 89C5
    LDA B15D_95B7,Y             ; 89C6
    STA $F3                     ; 89C9
B15D_89CB:
    LDA $059B,X                 ; 89CB
    TAY                         ; 89CE
    LDA ($F2),Y                 ; 89CF
    CMP #$FB                    ; 89D1
    BCS B15D_8A30               ; 89D3
    CMP #$10                    ; 89D5
    BCC B15D_89E0               ; 89D7
    LSR A                       ; 89D9
    LSR A                       ; 89DA
    LSR A                       ; 89DB
    LSR A                       ; 89DC
    STA $0599,X                 ; 89DD
B15D_89E0:
    INC $059B,X                 ; 89E0
    LDA ($F2),Y                 ; 89E3
    AND #$0F                    ; 89E5
    BEQ B15D_89F5               ; 89E7
    SEC                         ; 89E9
    SBC $05BF,X                 ; 89EA
    BCC B15D_89F3               ; 89ED
    BEQ B15D_89F3               ; 89EF
    BNE B15D_89F5               ; 89F1
B15D_89F3:
    .byte $A9,$01
B15D_89F5:
    STA $055B,X                 ; 89F5
B15D_89F8:
    ORA $055B,X                 ; 89F8
    BEQ B15D_8A05               ; 89FB
    SEC                         ; 89FD
    SBC $056D,X                 ; 89FE
    BCC B15D_8A22               ; 8A01
    BEQ B15D_8A22               ; 8A03
B15D_8A05:
    STA $F2                     ; 8A05
    LDA $0572,X                 ; 8A07
    AND #$20                    ; 8A0A
    BNE B15D_8A26               ; 8A0C
    LDA $F2                     ; 8A0E
    ORA $0567,X                 ; 8A10
B15D_8A13:
    JSR GetChannelRegOffset     ; 8A13
    BCS B15D_8A1E               ; 8A16
    STA SQ1_VOL,X               ; 8A18
    JSR ApuWriteDelay           ; 8A1B
B15D_8A1E:
    LDX $0558                   ; 8A1E
    RTS                         ; 8A21
B15D_8A22:
    LDA #$01                    ; 8A22
    BNE B15D_8A05               ; 8A24
B15D_8A26:
    LDA $05B9,X                 ; 8A26
    AND #$F0                    ; 8A29
    ORA $F2                     ; 8A2B
    JMP B15D_8A13               ; 8A2D
B15D_8A30:
    CMP #$FE                    ; 8A30
    BEQ B15D_8A42               ; 8A32
    BCS B15D_8AB5               ; 8A34
    .byte $FE,$9B,$05,$BD,$9B,$05,$9D,$9F,$05,$4C,$CB,$89
B15D_8A42:
    INY                         ; 8A42
    INC $059D,X                 ; 8A43
    LDA ($F2),Y                 ; 8A46
    CMP $059D,X                 ; 8A48
    BNE B15D_8A5E               ; 8A4B
    LDA #$00                    ; 8A4D
    STA $059D,X                 ; 8A4F
    STA $059F,X                 ; 8A52
    INC $059B,X                 ; 8A55
    INC $059B,X                 ; 8A58
    JMP B15D_89CB               ; 8A5B
B15D_8A5E:
    LDA $059F,X                 ; 8A5E
    STA $059B,X                 ; 8A61
    JMP B15D_89CB               ; 8A64
    .byte $DE,$9B,$05,$30,$49,$DE,$5B,$05,$30,$06,$BD,$5B,$05,$4C,$F5,$89
    .byte $FE,$5B,$05,$60
    LDA $0513,X                 ; 8A7B
    AND #$02                    ; 8A7E
    BNE B15D_8ACC               ; 8A80
B15D_8A82:
    LDA $0513,X                 ; 8A82
    AND #$06                    ; 8A85
    CMP #$06                    ; 8A87
    BEQ B15D_8ABF               ; 8A89
    LDA $0501,X                 ; 8A8B
    CMP $05A1,X                 ; 8A8E
    BCS B15D_8ABF               ; 8A91
    LDA $0513,X                 ; 8A93
    ORA #$06                    ; 8A96
    STA $0513,X                 ; 8A98
    LDA $05B9,X                 ; 8A9B
    AND #$0C                    ; 8A9E
    BNE B15D_8AC0               ; 8AA0
    JMP B15D_8AA5               ; 8AA2
B15D_8AA5:
    LDA $05B9,X                 ; 8AA5
    AND #$02                    ; 8AA8
    BEQ B15D_8AB4               ; 8AAA
    .byte $BD,$72,$05,$09,$20,$9D,$72,$05
B15D_8AB4:
    RTS                         ; 8AB4
B15D_8AB5:
    LDA $0513,X                 ; 8AB5
    ORA #$04                    ; 8AB8
    AND #$FD                    ; 8ABA
    STA $0513,X                 ; 8ABC
B15D_8ABF:
    RTS                         ; 8ABF
B15D_8AC0:
    LSR A                       ; 8AC0
    LSR A                       ; 8AC1
    STA $F2                     ; 8AC2
    JSR B15D_8AA5               ; 8AC4
    LDA $F2                     ; 8AC7
    JMP B15D_89F5               ; 8AC9
B15D_8ACC:
    LDA $05BB,X                 ; 8ACC
    BMI B15D_8AFB               ; 8ACF
    .byte $84,$F2,$BD,$BB,$05,$29,$0F,$85,$F4,$BD,$BD,$05,$38,$E9,$01,$29
    .byte $03,$38,$E5,$F4,$29,$03,$E0,$01,$D0,$02,$09,$04,$A8,$B9,$C1,$05
    .byte $85,$FC,$B9,$C9,$05,$85,$FD,$20,$77,$8F
B15D_8AFB:
    LDA $05B9,X                 ; 8AFB
    AND #$0C                    ; 8AFE
    BNE B15D_8ABF               ; 8B00
    LDA $0597,X                 ; 8B02
    BMI B15D_8B2C               ; 8B05
    LDA $059B,X                 ; 8B07
    BMI B15D_8B2C               ; 8B0A
    DEC $05A7,X                 ; 8B0C
    BEQ B15D_8B14               ; 8B0F
    .byte $4C,$BB,$89
B15D_8B14:
    INC $05BF,X                 ; 8B14
    LDA $05BF,X                 ; 8B17
    CMP #$10                    ; 8B1A
    BCC B15D_8B23               ; 8B1C
    .byte $A9,$0F,$9D,$BF,$05
B15D_8B23:
    LDA $05A5,X                 ; 8B23
    STA $05A7,X                 ; 8B26
    JMP StepVolumeEnvelope      ; 8B29
B15D_8B2C:
    DEC $05A7,X                 ; 8B2C
    BNE B15D_8ABF               ; 8B2F
    LDA $05A5,X                 ; 8B31
    STA $05A7,X                 ; 8B34
    DEC $055B,X                 ; 8B37
    BMI B15D_8B45               ; 8B3A
    LDA #$01                    ; 8B3C
    CMP $055B,X                 ; 8B3E
    BEQ B15D_8B45               ; 8B41
    BCS B15D_8B4B               ; 8B43
B15D_8B45:
    LDA $055B,X                 ; 8B45
    JMP B15D_89F8               ; 8B48
B15D_8B4B:
    INC $055B,X                 ; 8B4B
    RTS                         ; 8B4E
    .byte $BD,$B1,$05,$0A,$A8,$B9,$B7,$95,$85,$F2,$C8,$B9,$B7,$95,$85,$F3
    .byte $BD,$B3,$05,$A8,$B1,$F2,$C9,$FB,$B0,$72,$C9,$10,$90,$07,$4A,$4A
    .byte $4A,$4A,$9D,$AD,$05,$FE,$B3,$05,$B1,$F2,$29,$0F,$85,$F2,$C9,$08
    .byte $B0,$07,$20,$96,$8B,$20,$AB,$8B,$60,$A9,$10,$38,$E5,$F2,$85,$F2
    .byte $20,$96,$8B,$20,$C1,$8B,$60,$BD,$AF,$05,$AA,$A5,$F2,$CA,$F0,$06
    .byte $18,$65,$F2,$4C,$9C,$8B,$AE,$58,$05,$85,$F2,$60,$18,$7D,$91,$05
    .byte $85,$FC,$90,$08,$BD,$94,$05,$85,$FD,$E6,$FD,$60,$BD,$94,$05,$85
    .byte $FD,$60,$BD,$91,$05,$38,$E5,$F2,$B0,$0A,$85,$FC,$BD,$94,$05,$85
    .byte $FD,$C6,$FD,$60,$85,$FC,$BD,$94,$05,$85,$FD,$60,$C9,$FE,$F0,$0E
    .byte $B0,$31,$FE,$B3,$05,$BD,$B3,$05,$9D,$B5,$05,$4C,$4F,$8B,$C8,$FE
    .byte $B7,$05,$B1,$F2,$DD,$B7,$05,$D0,$11,$A9,$00,$9D,$B7,$05,$9D,$B5
    .byte $05,$FE,$B3,$05,$FE,$B3,$05,$4C,$4F,$8B,$BD,$B5,$05,$9D,$B3,$05
    .byte $4C,$4F,$8B,$A9,$FF,$9D,$AD,$05,$60
B15D_8C18:
    LSR A                       ; 8C18
    BCC B15D_8C1E               ; 8C19
    JMP B15D_8D0A               ; 8C1B
B15D_8C1E:
    LDA $0558                   ; 8C1E
    CMP #$03                    ; 8C21
    BEQ B15D_8C4B               ; 8C23
    LDA ($F0),Y                 ; 8C25
    AND #$F0                    ; 8C27
    CMP #$C0                    ; 8C29
    BCS B15D_8C30               ; 8C2B
    JMP B15D_8E9E               ; 8C2D
B15D_8C30:
    AND #$30                    ; 8C30
    LSR A                       ; 8C32
    LSR A                       ; 8C33
    LSR A                       ; 8C34
    TAX                         ; 8C35
    LDA B15D_9553,X             ; 8C36
    STA $F2                     ; 8C39
    INX                         ; 8C3B
    LDA B15D_9553,X             ; 8C3C
    STA $F3                     ; 8C3F
    LDX $0558                   ; 8C41
    LDA ($F0),Y                 ; 8C44
    AND #$0F                    ; 8C46
    JMP ($00F2)                 ; 8C48
B15D_8C4B:
    LDA ($F0),Y                 ; 8C4B
    AND #$F0                    ; 8C4D
    CMP #$F0                    ; 8C4F
    BNE B15D_8C61               ; 8C51
    LDA ($F0),Y                 ; 8C53
    AND #$0F                    ; 8C55
    CMP #$0B                    ; 8C57
    BCS B15D_8C5E               ; 8C59
    JMP SetNoteLengthFromCommand; 8C5B
B15D_8C5E:
    JMP B15D_9306               ; 8C5E
B15D_8C61:
    CMP #$E0                    ; 8C61
    BEQ B15D_8CA7               ; 8C63
    CMP #$D0                    ; 8C65
    BEQ B15D_8C6C               ; 8C67
    JMP SetNoteLengthFromCommand; 8C69
B15D_8C6C:
    LDA ($F0),Y                 ; 8C6C
    AND #$0F                    ; 8C6E
    STA $050D,X                 ; 8C70
    LDA $0513,X                 ; 8C73
    AND #$7F                    ; 8C76
    STA $0513,X                 ; 8C78
    INY                         ; 8C7B
    JMP B15D_8C4B               ; 8C7C
B15D_8C7F:
    LDA ($F0),Y                 ; 8C7F
    LSR A                       ; 8C81
    LSR A                       ; 8C82
    LSR A                       ; 8C83
    LSR A                       ; 8C84
    CMP #$0F                    ; 8C85
    BNE B15D_8C8F               ; 8C87
    LDA #$0F                    ; 8C89
    STA SND_CHN                 ; 8C8B
    RTS                         ; 8C8E
B15D_8C8F:
    CMP #$0C                    ; 8C8F
    BNE B15D_8C94               ; 8C91
    RTS                         ; 8C93
B15D_8C94:
    TAX                         ; 8C94
    LDA $0516                   ; 8C95
    BMI B15D_8CD2               ; 8C98
    LDA B15D_952D,X             ; 8C9A
    LDX $0558                   ; 8C9D
    CMP #$37                    ; 8CA0
    BCS B15D_8CD9               ; 8CA2
    JMP B15D_946C               ; 8CA4
B15D_8CA7:
    LDA $0513,X                 ; 8CA7
    ORA #$80                    ; 8CAA
    STA $0513,X                 ; 8CAC
    LDA ($F0),Y                 ; 8CAF
    AND #$0F                    ; 8CB1
    CMP #$04                    ; 8CB3
    BNE B15D_8CC0               ; 8CB5
    LDA #$03                    ; 8CB7
    STA $0584                   ; 8CB9
B15D_8CBC:
    INY                         ; 8CBC
    JMP B15D_8C4B               ; 8CBD
B15D_8CC0:
    CMP #$03                    ; 8CC0
    BNE B15D_8CC9               ; 8CC2
    LDA #$0F                    ; 8CC4
    STA $0584                   ; 8CC6
B15D_8CC9:
    BNE B15D_8CBC               ; 8CC9
    LDA #$1B                    ; 8CCB
    STA $0584                   ; 8CCD
    BNE B15D_8CBC               ; 8CD0
B15D_8CD2:
    TXA                         ; 8CD2
    CLC                         ; 8CD3
    ADC $0584                   ; 8CD4
    BNE B15D_8CE2               ; 8CD7
B15D_8CD9:
    SEC                         ; 8CD9
    SBC #$35                    ; 8CDA
    STA $055E                   ; 8CDC
    LDA $055E                   ; 8CDF
B15D_8CE2:
    ASL A                       ; 8CE2
    ASL A                       ; 8CE3
    TAX                         ; 8CE4
    LDA #$0F                    ; 8CE5
    STA SND_CHN                 ; 8CE7
    LDA B15D_9781,X             ; 8CEA
    STA DMC_FREQ                ; 8CED
    LDA B15D_9782,X             ; 8CF0
    STA DMC_RAW                 ; 8CF3
    LDA B15D_9783,X             ; 8CF6
    STA DMC_START               ; 8CF9
    LDA B15D_9784,X             ; 8CFC
    STA DMC_LEN                 ; 8CFF
    LDA #$1F                    ; 8D02
    STA SND_CHN                 ; 8D04
    LDX #$03                    ; 8D07
    RTS                         ; 8D09
B15D_8D0A:
    LDA ($F0),Y                 ; 8D0A
    CMP #$E6                    ; 8D0C
    BCS B15D_8D13               ; 8D0E
    JMP B15D_8D28               ; 8D10
B15D_8D13:
    CMP #$F0                    ; 8D13
    BCC B15D_8D24               ; 8D15
    AND #$0F                    ; 8D17
    CMP #$0B                    ; 8D19
    BCC B15D_8D20               ; 8D1B
    JMP B15D_9306               ; 8D1D
B15D_8D20:
    LDA ($F0),Y                 ; 8D20
    BNE B15D_8D28               ; 8D22
B15D_8D24:
    CPX #$05                    ; 8D24
    BEQ B15D_8D28               ; 8D26
B15D_8D28:
    AND #$F0                    ; 8D28
    CMP #$00                    ; 8D2A
    BNE B15D_8DA1               ; 8D2C
    LDA ($F0),Y                 ; 8D2E
    AND #$0F                    ; 8D30
    BNE B15D_8D37               ; 8D32
    JMP B15D_8DA1               ; 8D34
B15D_8D37:
    STA $050D,X                 ; 8D37
    LDA $0513,X                 ; 8D3A
    AND #$F9                    ; 8D3D
    STA $0513,X                 ; 8D3F
    INY                         ; 8D42
    LDA ($F0),Y                 ; 8D43
    CPX #$02                    ; 8D45
    BEQ B15D_8D8F               ; 8D47
    CPX #$05                    ; 8D49
    BNE B15D_8D55               ; 8D4B
    LDA #$30                    ; 8D4D
    STA $0567,X                 ; 8D4F
    JMP B15D_8D99               ; 8D52
B15D_8D55:
    STA $0567,X                 ; 8D55
    INY                         ; 8D58
    LDA ($F0),Y                 ; 8D59
    CMP #$88                    ; 8D5B
    BEQ B15D_8D82               ; 8D5D
    LDA $0513,X                 ; 8D5F
    ORA #$80                    ; 8D62
    STA $0513,X                 ; 8D64
    LDA ($F0),Y                 ; 8D67
B15D_8D69:
    CPX #$04                    ; 8D69
    BNE B15D_8D70               ; 8D6B
    STA $057A                   ; 8D6D
B15D_8D70:
    JSR GetChannelRegOffset     ; 8D70
    BCS B15D_8D7B               ; 8D73
    STA SQ1_SWEEP,X             ; 8D75
    JSR ApuWriteDelay           ; 8D78
B15D_8D7B:
    LDX $0558                   ; 8D7B
    INY                         ; 8D7E
B15D_8D7F:
    JMP B15D_8D0A               ; 8D7F
B15D_8D82:
    LDA $0513,X                 ; 8D82
    AND #$7F                    ; 8D85
    STA $0513,X                 ; 8D87
    LDA #$7F                    ; 8D8A
    JMP B15D_8D69               ; 8D8C
B15D_8D8F:
    STA TRI_LINEAR              ; 8D8F
    JSR ApuWriteDelay           ; 8D92
    INY                         ; 8D95
    JMP B15D_8D0A               ; 8D96
B15D_8D99:
    CMP #$00                    ; 8D99
    BNE B15D_8D7F               ; 8D9B
    .byte $C8,$4C,$0A,$8D
B15D_8DA1:
    CPX #$05                    ; 8DA1
    BNE B15D_8DAC               ; 8DA3
    LDA ($F0),Y                 ; 8DA5
    CMP #$10                    ; 8DA7
    BNE B15D_8DAC               ; 8DA9
    .byte $C8
B15D_8DAC:
    LDA $050D,X                 ; 8DAC
    STA $0501,X                 ; 8DAF
    LDA ($F0),Y                 ; 8DB2
    CPX #$02                    ; 8DB4
    BEQ B15D_8DDB               ; 8DB6
    LSR A                       ; 8DB8
    LSR A                       ; 8DB9
    LSR A                       ; 8DBA
    LSR A                       ; 8DBB
    STA $0561,X                 ; 8DBC
    CPX #$05                    ; 8DBF
    BEQ B15D_8DCD               ; 8DC1
    LDA $0567,X                 ; 8DC3
    AND #$10                    ; 8DC6
    BEQ B15D_8DF7               ; 8DC8
    LDA $0561,X                 ; 8DCA
B15D_8DCD:
    ORA $0567,X                 ; 8DCD
B15D_8DD0:
    JSR GetChannelRegOffset     ; 8DD0
    BCS B15D_8DDB               ; 8DD3
    STA SQ1_VOL,X               ; 8DD5
    JSR ApuWriteDelay           ; 8DD8
B15D_8DDB:
    LDX $0558                   ; 8DDB
    LDA ($F0),Y                 ; 8DDE
    AND #$0F                    ; 8DE0
    CPX #$05                    ; 8DE2
    BEQ B15D_8DEF               ; 8DE4
    STA $FD                     ; 8DE6
    LDA ($F0),Y                 ; 8DE8
    BEQ B15D_8DEF               ; 8DEA
    INY                         ; 8DEC
    LDA ($F0),Y                 ; 8DED
B15D_8DEF:
    STA $FC                     ; 8DEF
    JSR B15D_8F46               ; 8DF1
    JMP SetTrackPointerAfterY   ; 8DF4
B15D_8DF7:
    LDA $0567,X                 ; 8DF7
    JMP B15D_8DD0               ; 8DFA
B15D_8DFD:
    LDA ($F0),Y                 ; 8DFD
    AND #$0F                    ; 8DFF
    TAX                         ; 8E01
    INX                         ; 8E02
    LDA #$00                    ; 8E03
    STA $0564                   ; 8E05
    LDA $0563                   ; 8E08
    STA $F2                     ; 8E0B
    BEQ B15D_8E26               ; 8E0D
    CMP #$80                    ; 8E0F
    BCS B15D_8E3D               ; 8E11
    INC $F2                     ; 8E13
    LDA $F2                     ; 8E15
B15D_8E17:
    DEX                         ; 8E17
    BEQ B15D_8E22               ; 8E18
    CLC                         ; 8E1A
    ADC $F2                     ; 8E1B
    BCS B15D_8E26               ; 8E1D
    JMP B15D_8E17               ; 8E1F
B15D_8E22:
    CMP #$80                    ; 8E22
    BCC B15D_8E28               ; 8E24
B15D_8E26:
    .byte $A9,$90
B15D_8E28:
    STA TRI_LINEAR              ; 8E28
    JSR ApuWriteDelay           ; 8E2B
    STA $0589                   ; 8E2E
    LDX $0558                   ; 8E31
    LDA $0572,X                 ; 8E34
    BPL B15D_8E3A               ; 8E37
    .byte $60
B15D_8E3A:
    JMP B15D_8EDB               ; 8E3A
B15D_8E3D:
    SEC                         ; 8E3D
    SBC #$80                    ; 8E3E
    JMP B15D_8E28               ; 8E40
B15D_8E43:
    LDA #$01                    ; 8E43
    STA $0599,X                 ; 8E45
    LDA $0561,X                 ; 8E48
    JSR B15D_89F5               ; 8E4B
    LDA $0597,X                 ; 8E4E
    AND #$0F                    ; 8E51
    STA $059B,X                 ; 8E53
    LDA $0513,X                 ; 8E56
    AND #$BB                    ; 8E59
    ORA #$02                    ; 8E5B
    STA $0513,X                 ; 8E5D
    LDA $0572,X                 ; 8E60
    AND #$DF                    ; 8E63
    STA $0572,X                 ; 8E65
    JMP B15D_8EDB               ; 8E68
B15D_8E6B:
    LDA $0572,X                 ; 8E6B
    AND #$DF                    ; 8E6E
    STA $0572,X                 ; 8E70
    LDA $05B9,X                 ; 8E73
    LSR A                       ; 8E76
    BCC B15D_8E81               ; 8E77
    .byte $BD,$72,$05,$09,$20,$9D,$72,$05
B15D_8E81:
    RTS                         ; 8E81
B15D_8E82:
    AND #$7F                    ; 8E82
    STA $F4                     ; 8E84
    TXA                         ; 8E86
    SEC                         ; 8E87
    SBC $F4                     ; 8E88
    BCS B15D_8EF4               ; 8E8A
    SEC                         ; 8E8C
    SBC #$E8                    ; 8E8D
    TAX                         ; 8E8F
    LDA B15D_955B,X             ; 8E90
    STA $FC                     ; 8E93
    INX                         ; 8E95
    LDA B15D_955B,X             ; 8E96
    STA $FD                     ; 8E99
    JMP B15D_8F00               ; 8E9B
B15D_8E9E:
    JSR SetNoteLengthFromCommand; 8E9E
    CPX #$02                    ; 8EA1
    BNE B15D_8EA8               ; 8EA3
    JMP B15D_8DFD               ; 8EA5
B15D_8EA8:
    JSR B15D_8E6B               ; 8EA8
    LDA $0597,X                 ; 8EAB
    BMI B15D_8E43               ; 8EAE
    LDA #$00                    ; 8EB0
    STA $05BF,X                 ; 8EB2
    STA $059B,X                 ; 8EB5
    STA $059F,X                 ; 8EB8
    STA $059D,X                 ; 8EBB
    STA $0599,X                 ; 8EBE
    INC $0599,X                 ; 8EC1
    STY $F4                     ; 8EC4
    JSR StepVolumeEnvelope      ; 8EC6
    LDY $F4                     ; 8EC9
    LDA $0513,X                 ; 8ECB
    AND #$B9                    ; 8ECE
    STA $0513,X                 ; 8ED0
    LDA $0572,X                 ; 8ED3
    AND #$DF                    ; 8ED6
    STA $0572,X                 ; 8ED8
B15D_8EDB:
    LDA ($F0),Y                 ; 8EDB
    AND #$F0                    ; 8EDD
    LSR A                       ; 8EDF
    LSR A                       ; 8EE0
    LSR A                       ; 8EE1
    TAX                         ; 8EE2
    TYA                         ; 8EE3
    PHA                         ; 8EE4
    LDY $0558                   ; 8EE5
    LDA $058E,Y                 ; 8EE8
    BEQ B15D_8EF5               ; 8EEB
    BMI B15D_8E82               ; 8EED
    TXA                         ; 8EEF
    CLC                         ; 8EF0
    ADC $058E,Y                 ; 8EF1
B15D_8EF4:
    TAX                         ; 8EF4
B15D_8EF5:
    LDA B15D_9573,X             ; 8EF5
    STA $FC                     ; 8EF8
    INX                         ; 8EFA
    LDA B15D_9573,X             ; 8EFB
    STA $FD                     ; 8EFE
B15D_8F00:
    PLA                         ; 8F00
    TAY                         ; 8F01
    LDX $0558                   ; 8F02
    LDA $058B,X                 ; 8F05
    TAX                         ; 8F08
B15D_8F09:
    CPX #$05                    ; 8F09
    BEQ B15D_8F14               ; 8F0B
    LSR $FD                     ; 8F0D
    ROR $FC                     ; 8F0F
    INX                         ; 8F11
    BNE B15D_8F09               ; 8F12
B15D_8F14:
    LDX $0558                   ; 8F14
    LDA $FC                     ; 8F17
    STA $0591,X                 ; 8F19
    LDA $FD                     ; 8F1C
    STA $0594,X                 ; 8F1E
    CPX #$02                    ; 8F21
    BEQ B15D_8F40               ; 8F23
    LDA $05BB,X                 ; 8F25
    BMI B15D_8F2D               ; 8F28
    .byte $20,$A4,$8F
B15D_8F2D:
    LDA $0572,X                 ; 8F2D
    AND #$10                    ; 8F30
    BEQ B15D_8F40               ; 8F32
    .byte $BD,$AB,$05,$D0,$07,$98,$48,$20,$4F,$8B,$68,$A8
B15D_8F40:
    JSR B15D_8F46               ; 8F40
    JMP SetTrackPointerAfterY   ; 8F43
B15D_8F46:
    CPX #$05                    ; 8F46
    BEQ B15D_8F77               ; 8F48
    JSR B15D_8FEA               ; 8F4A
    CPX #$02                    ; 8F4D
    BEQ B15D_8F77               ; 8F4F
    LDA $0572,X                 ; 8F51
    AND #$10                    ; 8F54
    BEQ B15D_8F60               ; 8F56
    .byte $BD,$AD,$05,$C9,$FF,$D0,$01,$60
B15D_8F60:
    LDA $FD                     ; 8F60
    CMP $0555,X                 ; 8F62
    BNE B15D_8F79               ; 8F65
    LDA $0513,X                 ; 8F67
    AND #$81                    ; 8F6A
    CMP #$81                    ; 8F6C
    BEQ B15D_8F77               ; 8F6E
    LDA $0567,X                 ; 8F70
    AND #$10                    ; 8F73
    BNE B15D_8F89               ; 8F75
B15D_8F77:
    LDA $FD                     ; 8F77
B15D_8F79:
    STA $0555,X                 ; 8F79
    ORA #$08                    ; 8F7C
    JSR GetChannelRegOffset     ; 8F7E
    BCS B15D_8F89               ; 8F81
    STA SQ1_HI,X                ; 8F83
    JSR ApuWriteDelay           ; 8F86
B15D_8F89:
    LDA $FC                     ; 8F89
    LDX $0558                   ; 8F8B
    CPX #$02                    ; 8F8E
    BCS B15D_8F95               ; 8F90
    STA $05A9,X                 ; 8F92
B15D_8F95:
    JSR GetChannelRegOffset     ; 8F95
    BCS B15D_8FA0               ; 8F98
    STA SQ1_LO,X                ; 8F9A
    JSR ApuWriteDelay           ; 8F9D
B15D_8FA0:
    LDX $0558                   ; 8FA0
    RTS                         ; 8FA3
    .byte $84,$F2,$BD,$BD,$05,$E0,$01,$D0,$02,$09,$04,$A8,$A5,$FD,$99,$C9
    .byte $05,$A5,$FC,$99,$C1,$05,$BD,$BB,$05,$29,$40,$F0,$1B,$BD,$BB,$05
    .byte $29,$BF,$9D,$BB,$05,$A9,$03,$85,$F4,$C8,$A5,$FD,$99,$C9,$05,$A5
    .byte $FC,$99,$C1,$05,$C6,$F4,$D0,$F1,$A4,$F2,$FE,$BD,$05,$BD,$BD,$05
    .byte $29,$03,$9D,$BD,$05,$60
B15D_8FEA:
    LDA $0586,X                 ; 8FEA
    STA $F2                     ; 8FED
    BEQ B15D_9002               ; 8FEF
    .byte $10,$10,$29,$7F,$85,$F2,$A5,$FC,$18,$65,$F2,$85,$FC,$90,$02,$E6
    .byte $FD
B15D_9002:
    RTS                         ; 9002
    .byte $A5,$FC,$38,$E5,$F2,$85,$FC,$B0,$02,$C6,$FD,$60
B15D_900F:
    JSR SetTrackPointerAfterY   ; 900F
    DEY                         ; 9012
    JMP B15D_8C7F               ; 9013
SetNoteLengthFromCommand:
; low nibble of the current command byte times the channel's base length -> note timer
    LDA ($F0),Y                 ; 9016
    AND #$0F                    ; 9018
B15D_901A:
    STA $F2                     ; 901A
    BEQ B15D_902B               ; 901C
    LDA $050D,X                 ; 901E
B15D_9021:
    CLC                         ; 9021
    ADC $050D,X                 ; 9022
    DEC $F2                     ; 9025
    BNE B15D_9021               ; 9027
    BEQ B15D_902E               ; 9029
B15D_902B:
    LDA $050D,X                 ; 902B
B15D_902E:
    STA $0501,X                 ; 902E
    CPX #$02                    ; 9031
    BCS B15D_9050               ; 9033
    LDA $0572,X                 ; 9035
    AND #$10                    ; 9038
    BEQ B15D_9050               ; 903A
    .byte $BD,$AB,$05,$9D,$AD,$05,$FE,$AD,$05,$A9,$00,$9D,$B3,$05,$9D,$B7
    .byte $05,$9D,$B5,$05
B15D_9050:
    CPX #$02                    ; 9050
    BEQ B15D_9066               ; 9052
    CPX #$03                    ; 9054
    BEQ B15D_900F               ; 9056
    LDA $05A3,X                 ; 9058
    JSR ScaleNoteLength         ; 905B
    STA $05A1,X                 ; 905E
    LDA #$01                    ; 9061
    STA $05A7,X                 ; 9063
B15D_9066:
    RTS                         ; 9066
ScaleNoteLength:
; A & $0F times the note timer, divided by 16
    AND #$0F                    ; 9067
    STA $F2                     ; 9069
    LDA #$00                    ; 906B
    STA $F4                     ; 906D
    STA $F5                     ; 906F
B15D_9071:
    DEC $F2                     ; 9071
    BMI B15D_9083               ; 9073
    CLC                         ; 9075
    LDA $0501,X                 ; 9076
    ADC $F4                     ; 9079
    STA $F4                     ; 907B
    BCC B15D_9071               ; 907D
    .byte $E6,$F5,$D0,$EE
B15D_9083:
    ASL A                       ; 9083
    ROL $F5                     ; 9084
    ASL A                       ; 9086
    ROL $F5                     ; 9087
    ASL A                       ; 9089
    ROL $F5                     ; 908A
    ASL A                       ; 908C
    ROL $F5                     ; 908D
    LDA $F5                     ; 908F
    RTS                         ; 9091
GetChannelRegOffset:
; X = channel -> APU register offset from a table (0,4,8,C,0,C); always returns with carry clear
    PHA                         ; 9092
    CPX #$00                    ; 9093
    BEQ B15D_909E               ; 9095
B15D_9097:
    CLC                         ; 9097
B15D_9098:
    LDA B15D_9539,X             ; 9098
    TAX                         ; 909B
    PLA                         ; 909C
    RTS                         ; 909D
B15D_909E:
    LDA $050B                   ; 909E
    BEQ B15D_9097               ; 90A1
    SEC                         ; 90A3
    BNE B15D_9098               ; 90A4
    JSR B15D_901A               ; 90A6
    LDA #$00                    ; 90A9
    CPX #$02                    ; 90AB
    BNE B15D_90B5               ; 90AD
    JSR SilenceTriangle         ; 90AF
    JMP B15D_90C2               ; 90B2
B15D_90B5:
    LDA #$30                    ; 90B5
    JSR GetChannelRegOffset     ; 90B7
    BCS B15D_90C2               ; 90BA
    STA SQ1_VOL,X               ; 90BC
    JSR ApuWriteDelay           ; 90BF
B15D_90C2:
    LDX $0558                   ; 90C2
    LDA $0513,X                 ; 90C5
    ORA #$40                    ; 90C8
    STA $0513,X                 ; 90CA
    JMP SetTrackPointerAfterY   ; 90CD
    STA $050D,X                 ; 90D0
    INY                         ; 90D3
    LDA ($F0),Y                 ; 90D4
    CPX #$02                    ; 90D6
    BEQ B15D_912F               ; 90D8
    AND #$F0                    ; 90DA
    STA $0567,X                 ; 90DC
    LDA ($F0),Y                 ; 90DF
    AND #$0F                    ; 90E1
    STA $0561,X                 ; 90E3
    INY                         ; 90E6
    LDA ($F0),Y                 ; 90E7
    AND #$40                    ; 90E9
    BNE B15D_90F2               ; 90EB
    LDA ($F0),Y                 ; 90ED
    JMP B15D_90FE               ; 90EF
B15D_90F2:
    LDA $0572,X                 ; 90F2
    ORA #$80                    ; 90F5
    STA $0572,X                 ; 90F7
    LDA ($F0),Y                 ; 90FA
    AND #$BF                    ; 90FC
B15D_90FE:
    STA $0597,X                 ; 90FE
    BPL B15D_9107               ; 9101
    .byte $A9,$00,$F0,$03
B15D_9107:
    LDA $0561,X                 ; 9107
    STA $056D,X                 ; 910A
    INY                         ; 910D
    LDA ($F0),Y                 ; 910E
    AND #$0F                    ; 9110
    STA $05A3,X                 ; 9112
    LDA ($F0),Y                 ; 9115
    LSR A                       ; 9117
    LSR A                       ; 9118
    LSR A                       ; 9119
    LSR A                       ; 911A
    STA $05A5,X                 ; 911B
    LDA $05A5,X                 ; 911E
    BNE B15D_9128               ; 9121
    .byte $A9,$01,$9D,$A5,$05
B15D_9128:
    STA $05A7,X                 ; 9128
    INY                         ; 912B
    JMP B15D_8C1E               ; 912C
B15D_912F:
    STA $0563                   ; 912F
    INY                         ; 9132
    JMP B15D_8C1E               ; 9133
    STA $F2                     ; 9136
    LDA $0572,X                 ; 9138
    AND #$7F                    ; 913B
    STA $0572,X                 ; 913D
    LDA $F2                     ; 9140
    CMP #$06                    ; 9142
    BCS B15D_914D               ; 9144
    STA $058B,X                 ; 9146
    INY                         ; 9149
    JMP B15D_8C1E               ; 914A
B15D_914D:
    AND #$0F                    ; 914D
    SEC                         ; 914F
    SBC #$06                    ; 9150
    ASL A                       ; 9152
    TAX                         ; 9153
    LDA B15D_9165,X             ; 9154
    STA $F2                     ; 9157
    INX                         ; 9159
    LDA B15D_9165,X             ; 915A
    STA $F3                     ; 915D
    LDX $0558                   ; 915F
    JMP ($00F2)                 ; 9162
B15D_9165:
    .byte $79,$91,$90,$91,$A2,$91,$A6,$91,$D8,$91,$EB,$91,$3B,$92,$6B,$92
    .byte $78,$92,$6B,$92,$C8,$B1,$F0,$9D,$0D,$05,$BD,$72,$05,$10,$08,$BD
    .byte $0D,$05,$29,$0F,$9D,$0D,$05,$C8,$4C,$1E,$8C,$C8,$B1,$F0,$9D,$97
    .byte $05,$BD,$72,$05,$29,$7F,$9D,$72,$05,$C8,$4C,$1E,$8C,$C8,$4C,$0E
    .byte $91
    INY                         ; 91A6
    LDA ($F0),Y                 ; 91A7
    BEQ B15D_91C0               ; 91A9
    AND #$0F                    ; 91AB
    BEQ B15D_91D0               ; 91AD
    .byte $B1,$F0,$9D,$B9,$05,$BD,$72,$05,$09,$20,$9D,$72,$05
B15D_91BC:
    INY                         ; 91BC
    JMP B15D_8C1E               ; 91BD
B15D_91C0:
    LDA $0572,X                 ; 91C0
    AND #$DF                    ; 91C3
    STA $0572,X                 ; 91C5
    LDA #$00                    ; 91C8
    STA $05B9,X                 ; 91CA
    JMP B15D_91BC               ; 91CD
B15D_91D0:
    LDA ($F0),Y                 ; 91D0
    STA $0567,X                 ; 91D2
    JMP B15D_91BC               ; 91D5
    INY                         ; 91D8
    LDA ($F0),Y                 ; 91D9
    BMI B15D_91E5               ; 91DB
    ASL A                       ; 91DD
B15D_91DE:
    STA $058E,X                 ; 91DE
    INY                         ; 91E1
    JMP B15D_8C1E               ; 91E2
B15D_91E5:
    ASL A                       ; 91E5
    ORA #$80                    ; 91E6
    JMP B15D_91DE               ; 91E8
    .byte $C8,$B1,$F0,$F0,$3F,$38,$E9,$50,$9D,$B1,$05,$BD,$72,$05,$09,$10
    .byte $9D,$72,$05,$C8,$B1,$F0,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$F2,$C6,$F2,$F0,$0D,$BD,$0D,$05,$18,$7D,$0D,$05,$C6,$F2,$D0
    .byte $F9,$F0,$03,$BD,$0D,$05,$9D,$AB,$05,$B1,$F0,$29,$0F,$9D,$AF,$05
    .byte $C8,$4C,$1E,$8C,$BD,$72,$05,$29,$EF,$9D,$72,$05,$C8,$4C,$1E,$8C
    .byte $C8,$BD,$72,$05,$10,$08,$B1,$F0,$29,$0F,$F0,$1D,$D0,$04,$B1,$F0
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$BB,$05
    .byte $A9,$00,$9D,$BD,$05,$C8,$4C,$1E,$8C,$A9,$80,$9D,$BB,$05,$D0,$F5
    .byte $C8,$B1,$F0,$9D,$86,$05,$BD,$13,$05,$C8,$4C,$1E,$8C,$C8,$B1,$F0
    .byte $8D,$6A,$05,$A9,$00,$8D,$70,$05,$C8,$4C,$1E,$8C
B15D_9287:
    LDA $0531,X                 ; 9287
    STA $0525,X                 ; 928A
    LDA $0537,X                 ; 928D
    STA $052B,X                 ; 9290
    JMP B15D_92C9               ; 9293
B15D_9296:
    INY                         ; 9296
    LDA ($F0),Y                 ; 9297
    CMP #$FF                    ; 9299
    BNE B15D_92BF               ; 929B
    INY                         ; 929D
    LDA ($F0),Y                 ; 929E
    STA $0525,X                 ; 92A0
    STA $F2                     ; 92A3
    INY                         ; 92A5
    LDA ($F0),Y                 ; 92A6
    STA $052B,X                 ; 92A8
    STA $F1                     ; 92AB
    LDA $F2                     ; 92AD
    STA $F0                     ; 92AF
    LDY #$00                    ; 92B1
B15D_92B3:
    LDA $0513,X                 ; 92B3
    LSR A                       ; 92B6
    BCS B15D_92BC               ; 92B7
    JMP B15D_8C1E               ; 92B9
B15D_92BC:
    JMP B15D_8D0A               ; 92BC
B15D_92BF:
    INC $0519,X                 ; 92BF
    CMP $0519,X                 ; 92C2
    BEQ B15D_92D7               ; 92C5
    BCS B15D_9287               ; 92C7
B15D_92C9:
    LDY #$00                    ; 92C9
    LDA $0525,X                 ; 92CB
    STA $F0                     ; 92CE
    LDA $052B,X                 ; 92D0
    STA $F1                     ; 92D3
    BNE B15D_92B3               ; 92D5
B15D_92D7:
    LDA #$00                    ; 92D7
    STA $0519,X                 ; 92D9
    LDA $0513,X                 ; 92DC
    AND #$F7                    ; 92DF
    STA $0513,X                 ; 92E1
    INY                         ; 92E4
    TYA                         ; 92E5
    CLC                         ; 92E6
    ADC $F0                     ; 92E7
    STA $F0                     ; 92E9
    LDA #$00                    ; 92EB
    TAY                         ; 92ED
    ADC $F1                     ; 92EE
    STA $F1                     ; 92F0
    LDA $0513,X                 ; 92F2
    LSR A                       ; 92F5
    BCS B15D_92FB               ; 92F6
    .byte $4C,$1E,$8C
B15D_92FB:
    LDA $0513,X                 ; 92FB
    AND #$FB                    ; 92FE
    STA $0513,X                 ; 9300
    JMP B15D_8D0A               ; 9303
B15D_9306:
    CMP #$0E                    ; 9306
    BEQ B15D_9296               ; 9308
    BCC B15D_930F               ; 930A
    JMP EndChannelTrack         ; 930C
B15D_930F:
    CMP #$0D                    ; 930F
    BEQ B15D_934C               ; 9311
    CMP #$0C                    ; 9313
    BEQ B15D_9340               ; 9315
    CMP #$0B                    ; 9317
    BEQ B15D_9326               ; 9319
    .byte $B1,$F0,$29,$0F,$9D,$6D,$05,$C8,$4C,$1E,$8C
B15D_9326:
    INY                         ; 9326
    TYA                         ; 9327
    CLC                         ; 9328
    ADC $F0                     ; 9329
    STA $0531,X                 ; 932B
    LDA #$00                    ; 932E
    ADC $F1                     ; 9330
    STA $0537,X                 ; 9332
    LDA $0513,X                 ; 9335
    ORA #$08                    ; 9338
    STA $0513,X                 ; 933A
    JMP B15D_8C18               ; 933D
B15D_9340:
    INY                         ; 9340
    LDA $0513,X                 ; 9341
    AND #$DF                    ; 9344
    STA $0513,X                 ; 9346
    JMP B15D_8C18               ; 9349
B15D_934C:
    LDA $0513,X                 ; 934C
    AND #$20                    ; 934F
    BEQ B15D_9356               ; 9351
    JMP B15D_9374               ; 9353
B15D_9356:
    JSR ReadTrackJumpPointer    ; 9356
    INY                         ; 9359
    TYA                         ; 935A
    CLC                         ; 935B
    ADC $F0                     ; 935C
    STA $0549,X                 ; 935E
    LDA #$00                    ; 9361
    TAY                         ; 9363
    ADC $F1                     ; 9364
    STA $054F,X                 ; 9366
    LDA $0513,X                 ; 9369
    ORA #$20                    ; 936C
    STA $0513,X                 ; 936E
    JMP B15D_92C9               ; 9371
B15D_9374:
    LDA $0549,X                 ; 9374
    STA $F0                     ; 9377
    LDA $054F,X                 ; 9379
    STA $F1                     ; 937C
    LDA $0513,X                 ; 937E
    AND #$DF                    ; 9381
    STA $0513,X                 ; 9383
    LDY #$00                    ; 9386
    JMP B15D_8C18               ; 9388
EndChannelTrack:
; clear the channel's sound number and jump to its end routine from a table
    LDA $0507,X                 ; 938B
    STA $F4                     ; 938E
    LDA #$00                    ; 9390
    STA $0507,X                 ; 9392
    TXA                         ; 9395
    ASL A                       ; 9396
    TAX                         ; 9397
    LDA B15D_9547,X             ; 9398
    STA $F2                     ; 939B
    INX                         ; 939D
    LDA B15D_9547,X             ; 939E
    STA $F3                     ; 93A1
    LDX $0558                   ; 93A3
    JMP ($00F2)                 ; 93A6
    LDA #$30                    ; 93A9
    JSR GetChannelRegOffset     ; 93AB
    BCS B15D_93B6               ; 93AE
    STA SQ1_VOL,X               ; 93B0
    JSR ApuWriteDelay           ; 93B3
B15D_93B6:
    LDX $0558                   ; 93B6
    RTS                         ; 93B9
SilenceTriangle:
; $4015 = $0B, $4008 = 0, $4015 = $0F
    LDA #$0B                    ; 93BA
    STA SND_CHN                 ; 93BC
    LDA #$00                    ; 93BF
    STA TRI_LINEAR              ; 93C1
    LDA #$0F                    ; 93C4
    STA SND_CHN                 ; 93C6
    RTS                         ; 93C9
    LDX $055D                   ; 93CA
    LDA #$30                    ; 93CD
    STA SQ1_VOL,X               ; 93CF
    JSR ApuWriteDelay           ; 93D2
    LDA #$7F                    ; 93D5
    STA SQ1_SWEEP,X             ; 93D7
    JSR ApuWriteDelay           ; 93DA
    LDA $0517                   ; 93DD
    AND #$F9                    ; 93E0
    STA $0517                   ; 93E2
    STX $058A                   ; 93E5
    LDA $0507,X                 ; 93E8
    BEQ B15D_93F3               ; 93EB
    LDY $055D                   ; 93ED
    JSR B15D_888E               ; 93F0
B15D_93F3:
    LDX $0558                   ; 93F3
    RTS                         ; 93F6
    .byte $A9,$30,$8D,$0C,$40,$20,$1D,$94,$60
SetTrackPointerAfterY:
; channel data pointer = command pointer + Y + 1
    INY                         ; 9400
    TYA                         ; 9401
    CLC                         ; 9402
    ADC $F0                     ; 9403
    STA $0525,X                 ; 9405
    LDA #$00                    ; 9408
    ADC $F1                     ; 940A
    STA $052B,X                 ; 940C
    RTS                         ; 940F
ReadTrackJumpPointer:
; channel data pointer = the word at command pointer + Y + 1
    INY                         ; 9410
    LDA ($F0),Y                 ; 9411
    STA $0525,X                 ; 9413
    INY                         ; 9416
    LDA ($F0),Y                 ; 9417
    STA $052B,X                 ; 9419
    RTS                         ; 941C
ApuWriteDelay:
; ten NOPs; called after APU register writes
    NOP                         ; 941D
    NOP                         ; 941E
    NOP                         ; 941F
    NOP                         ; 9420
    NOP                         ; 9421
    NOP                         ; 9422
    NOP                         ; 9423
    NOP                         ; 9424
    NOP                         ; 9425
    NOP                         ; 9426
    RTS                         ; 9427
UpdateSound:
; sound driver entry, called from the NMI: UpdatePowerControls; sound request byte ($FF none, $FE stop all, else PlayRequestedSound); UpdateSoundChannels
    JSR UpdatePowerControls     ; 9428
    LDA $05CD                   ; 942B
    CMP #$FF                    ; 942E
    BEQ B15D_943E               ; 9430
    CMP #$FE                    ; 9432
    BEQ B15D_9442               ; 9434
    JSR PlayRequestedSound      ; 9436
    LDA #$FF                    ; 9439
    STA $05CD                   ; 943B
B15D_943E:
    JSR UpdateSoundChannels     ; 943E
    RTS                         ; 9441
B15D_9442:
    LDA #$00                    ; 9442
    STA $0507                   ; 9444
    STA $0508                   ; 9447
    STA $0509                   ; 944A
    STA $050A                   ; 944D
    STA $050B                   ; 9450
    STA $050C                   ; 9453
    JSR SilenceApu              ; 9456
    JSR UpdateSoundChannels     ; 9459
    LDA #$FF                    ; 945C
    STA $05CD                   ; 945E
    RTS                         ; 9461
PlayRequestedSound:
; sound number from a table indexed by the request byte, then PlaySound
    LDY $05CD                   ; 9462
    LDA B15D_980E,Y             ; 9465
    JSR PlaySound               ; 9468
    RTS                         ; 946B
B15D_946C:
    STA $05CB                   ; 946C
    LDA #$3D                    ; 946F
    JSR B15D_947E               ; 9471
    LDA $05CB                   ; 9474
    JSR PlaySound               ; 9477
    TAY                         ; 947A
    LDA #$07                    ; 947B
    RTS                         ; 947D
B15D_947E:
    LDY #$31                    ; 947E
    CMP #$32                    ; 9480
    BEQ B15D_948A               ; 9482
    CMP #$36                    ; 9484
    BEQ B15D_948A               ; 9486
    LDY #$3D                    ; 9488
B15D_948A:
    LDA #$07                    ; 948A
    RTS                         ; 948C
UpdatePowerControls:
; CheckPowerSwitch, UpdateAutoPowerOff (called first by UpdateSound)
    JSR CheckPowerSwitch        ; 948D
    JSR UpdateAutoPowerOff      ; 9490
    RTS                         ; 9493
CheckPowerSwitch:
; when $412C bit 7 changes: a short press (counter $0FF1 < $0FF4) jumps to ReturnToMenu, a long one writes $04 to $411C and clears the warm-boot signature
    LDA $0FF0                   ; 9494
    EOR VT_412C                 ; 9497
    AND #$80                    ; 949A
    BEQ B15D_94D2               ; 949C
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$1F,$AD
    .byte $F1,$0F,$CD,$F4,$0F,$B0,$03,$4C,$5A,$D4,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F,$60,$A9,$00
    .byte $8D,$F1,$0F,$60
B15D_94D2:
    LDA $0FF0                   ; 94D2
    BEQ B15D_94E1               ; 94D5
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
B15D_94E1:
    RTS                         ; 94E1
UpdateAutoPowerOff:
; idle counter $0FF2/$0FF3: reset while a button is held, else +1; past $0FF6/$0FF7 write $04 to $411C and clear the warm-boot signature
    LDA VT_412C                 ; 94E2
    AND #$80                    ; 94E5
    BNE B15D_952C               ; 94E7
    LDA PadHeld                 ; 94E9
    BEQ B15D_94F6               ; 94EB
    LDA #$00                    ; 94ED
    STA $0FF2                   ; 94EF
    STA $0FF3                   ; 94F2
    RTS                         ; 94F5
B15D_94F6:
    LDA $0FF2                   ; 94F6
    CLC                         ; 94F9
    ADC #$01                    ; 94FA
    STA $0FF2                   ; 94FC
    LDA $0FF3                   ; 94FF
    ADC #$00                    ; 9502
    STA $0FF3                   ; 9504
    LDA $0FF3                   ; 9507
    CMP $0FF7                   ; 950A
    BCC B15D_952C               ; 950D
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$13,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F
B15D_952C:
    RTS                         ; 952C
B15D_952D:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B15D_9539:
    .byte $00,$04,$08,$0C,$00,$0C
B15D_953F:
    .byte $BB,$89,$67,$8A,$7B,$8A,$CC,$8A
B15D_9547:
    .byte $A9,$93,$A9,$93,$BA,$93,$F7,$93,$CA,$93,$A9,$93
B15D_9553:
    .byte $A6,$90,$D0,$90,$36,$91,$06,$93
B15D_955B:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B15D_9573:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$F1,$97,$00,$05,$F1,$97,$00,$05,$F7,$97,$00,$05,$04,$98
    .byte $00,$05,$04,$98
B15D_95B7:
    .byte $19,$96,$1F,$96,$25,$96,$2B,$96,$31,$96,$38,$96,$3E,$96,$44,$96
    .byte $4A,$96,$51,$96,$55,$96,$5B,$96,$61,$96,$6B,$96,$71,$96,$77,$96
    .byte $7C,$96,$83,$96,$8A,$96,$90,$96,$95,$96,$9B,$96,$A2,$96,$A8,$96
    .byte $AF,$96,$B5,$96,$BE,$96,$C3,$96,$CA,$96,$D0,$96,$D7,$96,$DD,$96
    .byte $E3,$96,$EC,$96,$F4,$96,$FA,$96,$FF,$96,$05,$97,$0C,$97,$13,$97
    .byte $19,$97,$20,$97,$2F,$97,$3E,$97,$4D,$97,$5C,$97,$61,$97,$62,$97
    .byte $72,$97,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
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
B15D_9781:
    .byte $0F
B15D_9782:
    .byte $00
B15D_9783:
    .byte $05
B15D_9784:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B15D_980E:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B15D_983E:
    .incbin "baserom.bin", $2BB83E, $07C2   ; 24% read by CPU
