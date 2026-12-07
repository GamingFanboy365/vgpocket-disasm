; Patch'n Go -- bank $16D, file $2DA000-$2DBFFF, CPU $8000-$9FFF
; code 2407 bytes, CPU data 1445, graphics 0, untouched 4886
.segment "BANK_16D"

    .incbin "baserom.bin", $2DA000, $0A87   ; 32% read by CPU
StopAllSound:
; clears the six channel priorities $0507-$050C and $056A, then SilenceApu
    LDA #$00                    ; 8A87
    STX $F2                     ; 8A89
    TAX                         ; 8A8B
B16D_8A8C:
    STA $0507,X                 ; 8A8C
    INX                         ; 8A8F
    CPX #$06                    ; 8A90
    BCC B16D_8A8C               ; 8A92
    STA $056A                   ; 8A94
    LDX $F2                     ; 8A97
SilenceApu:
; triangle linear 0, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; 8A99
    STA SND_CHN                 ; 8A9B
    LDA #$00                    ; 8A9E
    STA TRI_LINEAR              ; 8AA0
    LDA #$0F                    ; 8AA3
    STA SND_CHN                 ; 8AA5
    LDA #$30                    ; 8AA8
    STA SQ1_VOL                 ; 8AAA
    JSR ApuWriteDelay           ; 8AAD
    STA SQ2_VOL                 ; 8AB0
    JSR ApuWriteDelay           ; 8AB3
    STA NOISE_VOL               ; 8AB6
    JSR ApuWriteDelay           ; 8AB9
    LDA #$7F                    ; 8ABC
    JSR ApuWriteDelay           ; 8ABE
    STA SQ1_SWEEP               ; 8AC1
    JSR ApuWriteDelay           ; 8AC4
    STA SQ2_SWEEP               ; 8AC7
    RTS                         ; 8ACA
StartSound:
; A = sound: for each channel in its header whose priority $0507,X is not higher, sets the stream pointer $0525/$052B and resets the channel
    STA $055E                   ; 8ACB
    CMP #$37                    ; 8ACE
    BCC B16D_8AD5               ; 8AD0
    .byte $4C,$ED,$8F
B16D_8AD5:
    CMP #$28                    ; 8AD5
    BCC B16D_8ADC               ; 8AD7
    JSR StopAllSound            ; 8AD9
B16D_8ADC:
    JMP B16D_8ADF               ; 8ADC
B16D_8ADF:
    STX $F4                     ; 8ADF
    STY $F5                     ; 8AE1
    LDA $055E                   ; 8AE3
    ASL A                       ; 8AE6
    TAY                         ; 8AE7
    LDA B16D_9B52,Y             ; 8AE8
    STA $F8                     ; 8AEB
    INY                         ; 8AED
    LDA B16D_9B52,Y             ; 8AEE
    STA $F9                     ; 8AF1
    LDY #$00                    ; 8AF3
    LDA ($F8),Y                 ; 8AF5
    STA $FA                     ; 8AF7
B16D_8AF9:
    INY                         ; 8AF9
    LDA ($F8),Y                 ; 8AFA
    TAX                         ; 8AFC
    LDA $055E                   ; 8AFD
    CMP $0507,X                 ; 8B00
    BCS B16D_8B0A               ; 8B03
    .byte $C8,$C8,$4C,$70,$8B
B16D_8B0A:
    INY                         ; 8B0A
    LDA ($F8),Y                 ; 8B0B
    STA $0525,X                 ; 8B0D
    STA $F6                     ; 8B10
    INY                         ; 8B12
    LDA ($F8),Y                 ; 8B13
    STA $052B,X                 ; 8B15
    STA $F7                     ; 8B18
    LDA #$00                    ; 8B1A
    STA $0519,X                 ; 8B1C
    LDA #$01                    ; 8B1F
    STA $0501,X                 ; 8B21
    CPX #$03                    ; 8B24
    BEQ B16D_8B54               ; 8B26
    LDA #$F8                    ; 8B28
    STA $0555,X                 ; 8B2A
    CPX #$05                    ; 8B2D
    BEQ B16D_8B54               ; 8B2F
    LDA #$00                    ; 8B31
    STA $0572,X                 ; 8B33
    STA $056D,X                 ; 8B36
    STA $0586,X                 ; 8B39
    CPX #$04                    ; 8B3C
    BEQ B16D_8B54               ; 8B3E
    STA $058E,X                 ; 8B40
    CPX #$02                    ; 8B43
    BEQ B16D_8B54               ; 8B45
    STA $05B9,X                 ; 8B47
    LDA #$01                    ; 8B4A
    STA $05AD,X                 ; 8B4C
    LDA #$80                    ; 8B4F
    STA $05BB,X                 ; 8B51
B16D_8B54:
    STY $F2                     ; 8B54
    LDY #$00                    ; 8B56
    LDA ($F6),Y                 ; 8B58
    INY                         ; 8B5A
    CMP #$10                    ; 8B5B
    BCC B16D_8B64               ; 8B5D
    CPX #$04                    ; 8B5F
    BEQ B16D_8B64               ; 8B61
    DEY                         ; 8B63
B16D_8B64:
    TYA                         ; 8B64
    STA $0513,X                 ; 8B65
    LDY $F2                     ; 8B68
    LDA $055E                   ; 8B6A
    STA $0507,X                 ; 8B6D
    DEC $FA                     ; 8B70
    BMI B16D_8B77               ; 8B72
    JMP B16D_8AF9               ; 8B74
B16D_8B77:
    LDX $F4                     ; 8B77
    LDY $F5                     ; 8B79
    RTS                         ; 8B7B
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$99,$8A,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0,$00,$20,$A2,$8B,$60,$A9,$30,$9D,$00
    .byte $40,$20,$31,$97,$D0,$12,$BD,$13,$05,$29,$41,$0D,$69,$05,$D0,$EC
    .byte $BD,$5B,$05,$20,$0C,$8D,$A2,$00,$BD,$A9,$05,$99,$02,$40,$20,$31
    .byte $97,$BD,$55,$05,$09,$08,$99,$03,$40,$4C,$31,$97,$AD,$6A,$05,$F0
    .byte $11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06,$A9,$00,$8D,$70
    .byte $05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$7C,$8B
UpdateSoundChannels:
; for the 6 channels with a priority set, UpdateSoundChannel
    LDX #$00                    ; 8BE9
    LDY #$00                    ; 8BEB
B16D_8BED:
    STX $0558                   ; 8BED
    STY $055D                   ; 8BF0
    LDA $0507,X                 ; 8BF3
    BEQ B16D_8BFB               ; 8BF6
    JSR UpdateSoundChannel      ; 8BF8
B16D_8BFB:
    INX                         ; 8BFB
    CPX #$06                    ; 8BFC
    BEQ B16D_8C07               ; 8BFE
    LDA B16D_984D,X             ; 8C00
    TAY                         ; 8C03
    JMP B16D_8BED               ; 8C04
B16D_8C07:
    RTS                         ; 8C07
UpdateSoundChannel:
; counts down note length $0501,X; at 0 reads the channel stream ($0525/$052B), else runs the envelope
    JSR B16D_9792               ; 8C08
    LDA $0569                   ; 8C0B
    BEQ B16D_8C17               ; 8C0E
    .byte $BD,$07,$05,$C9,$27,$D0,$F0
B16D_8C17:
    DEC $0501,X                 ; 8C17
    BNE B16D_8C2E               ; 8C1A
    LDY #$00                    ; 8C1C
    LDA $0525,X                 ; 8C1E
    STA $F0                     ; 8C21
    LDA $052B,X                 ; 8C23
    STA $F1                     ; 8C26
    LDA $0513,X                 ; 8C28
    JMP B16D_8F2C               ; 8C2B
B16D_8C2E:
    CPX #$02                    ; 8C2E
    BEQ B16D_8CA3               ; 8C30
    BCS B16D_8C07               ; 8C32
    LDA $0513,X                 ; 8C34
    AND #$41                    ; 8C37
    BNE B16D_8C07               ; 8C39
    LDA $05BB,X                 ; 8C3B
    BMI B16D_8C64               ; 8C3E
    .byte $BD,$0D,$05,$85,$F2,$BD,$BB,$05,$29,$10,$F0,$05,$A5,$F2,$0A,$85
    .byte $F2,$BD,$01,$05,$38,$E5,$F2,$F0,$3A,$B0,$F9,$BD,$13,$05,$29,$06
    .byte $C9,$06,$F0,$0F
B16D_8C64:
    LDA $0572,X                 ; 8C64
    AND #$10                    ; 8C67
    BEQ B16D_8C73               ; 8C69
    .byte $DE,$AD,$05,$D0,$03,$FE,$AD,$05
B16D_8C73:
    DEC $0599,X                 ; 8C73
    BNE B16D_8C92               ; 8C76
    INC $0599,X                 ; 8C78
    JSR B16D_8D96               ; 8C7B
    LDA $0513,X                 ; 8C7E
    AND #$06                    ; 8C81
    TAY                         ; 8C83
    LDA B16D_9853,Y             ; 8C84
    STA $F2                     ; 8C87
    INY                         ; 8C89
    LDA B16D_9853,Y             ; 8C8A
    STA $F3                     ; 8C8D
    JMP ($00F2)                 ; 8C8F
B16D_8C92:
    RTS                         ; 8C92
    .byte $BD,$91,$05,$85,$FC,$BD,$94,$05,$85,$FD,$20,$B8,$92,$4C,$5B,$8C
B16D_8CA3:
    INC $0564                   ; 8CA3
    LDA $0564                   ; 8CA6
    AND #$40                    ; 8CA9
    BNE B16D_8CCE               ; 8CAB
    LDA $0564                   ; 8CAD
    AND #$0F                    ; 8CB0
    BNE B16D_8CCE               ; 8CB2
    LDA $0561,X                 ; 8CB4
    BEQ B16D_8CCE               ; 8CB7
    CMP #$80                    ; 8CB9
    BCS B16D_8CCE               ; 8CBB
    LDA $0589                   ; 8CBD
    SEC                         ; 8CC0
    SBC #$40                    ; 8CC1
    BCC B16D_8CCE               ; 8CC3
    .byte $8D,$89,$05,$8D,$08,$40,$20,$31,$97
B16D_8CCE:
    RTS                         ; 8CCE
B16D_8CCF:
    LDA $0597,X                 ; 8CCF
    ASL A                       ; 8CD2
    TAY                         ; 8CD3
    LDA B16D_98CB,Y             ; 8CD4
    STA $F2                     ; 8CD7
    INY                         ; 8CD9
    LDA B16D_98CB,Y             ; 8CDA
    STA $F3                     ; 8CDD
B16D_8CDF:
    LDA $059B,X                 ; 8CDF
    TAY                         ; 8CE2
    LDA ($F2),Y                 ; 8CE3
    CMP #$FB                    ; 8CE5
    BCS B16D_8D44               ; 8CE7
    CMP #$10                    ; 8CE9
    BCC B16D_8CF4               ; 8CEB
    LSR A                       ; 8CED
    LSR A                       ; 8CEE
    LSR A                       ; 8CEF
    LSR A                       ; 8CF0
    STA $0599,X                 ; 8CF1
B16D_8CF4:
    INC $059B,X                 ; 8CF4
    LDA ($F2),Y                 ; 8CF7
    AND #$0F                    ; 8CF9
    BEQ B16D_8D09               ; 8CFB
    SEC                         ; 8CFD
    SBC $05BF,X                 ; 8CFE
    BCC B16D_8D07               ; 8D01
    BEQ B16D_8D07               ; 8D03
    BNE B16D_8D09               ; 8D05
B16D_8D07:
    .byte $A9,$01
B16D_8D09:
    STA $055B,X                 ; 8D09
B16D_8D0C:
    ORA $055B,X                 ; 8D0C
    BEQ B16D_8D19               ; 8D0F
    SEC                         ; 8D11
    SBC $056D,X                 ; 8D12
    BCC B16D_8D36               ; 8D15
    BEQ B16D_8D36               ; 8D17
B16D_8D19:
    STA $F2                     ; 8D19
    LDA $0572,X                 ; 8D1B
    AND #$20                    ; 8D1E
    BNE B16D_8D3A               ; 8D20
    LDA $F2                     ; 8D22
    ORA $0567,X                 ; 8D24
B16D_8D27:
    JSR GetChannelRegOffset     ; 8D27
    BCS B16D_8D32               ; 8D2A
    STA SQ1_VOL,X               ; 8D2C
    JSR ApuWriteDelay           ; 8D2F
B16D_8D32:
    LDX $0558                   ; 8D32
    RTS                         ; 8D35
B16D_8D36:
    LDA #$01                    ; 8D36
    BNE B16D_8D19               ; 8D38
B16D_8D3A:
    LDA $05B9,X                 ; 8D3A
    AND #$F0                    ; 8D3D
    ORA $F2                     ; 8D3F
    JMP B16D_8D27               ; 8D41
B16D_8D44:
    CMP #$FE                    ; 8D44
    BEQ B16D_8D56               ; 8D46
    BCS B16D_8DC9               ; 8D48
    .byte $FE,$9B,$05,$BD,$9B,$05,$9D,$9F,$05,$4C,$DF,$8C
B16D_8D56:
    INY                         ; 8D56
    INC $059D,X                 ; 8D57
    LDA ($F2),Y                 ; 8D5A
    CMP $059D,X                 ; 8D5C
    BNE B16D_8D72               ; 8D5F
    LDA #$00                    ; 8D61
    STA $059D,X                 ; 8D63
    STA $059F,X                 ; 8D66
    INC $059B,X                 ; 8D69
    INC $059B,X                 ; 8D6C
    JMP B16D_8CDF               ; 8D6F
B16D_8D72:
    LDA $059F,X                 ; 8D72
    STA $059B,X                 ; 8D75
    JMP B16D_8CDF               ; 8D78
    .byte $DE,$9B,$05,$30,$49,$DE,$5B,$05,$30,$06,$BD,$5B,$05,$4C,$09,$8D
    .byte $FE,$5B,$05,$60
    LDA $0513,X                 ; 8D8F
    AND #$02                    ; 8D92
    BNE B16D_8DE0               ; 8D94
B16D_8D96:
    LDA $0513,X                 ; 8D96
    AND #$06                    ; 8D99
    CMP #$06                    ; 8D9B
    BEQ B16D_8DD3               ; 8D9D
    LDA $0501,X                 ; 8D9F
    CMP $05A1,X                 ; 8DA2
    BCS B16D_8DD3               ; 8DA5
    LDA $0513,X                 ; 8DA7
    ORA #$06                    ; 8DAA
    STA $0513,X                 ; 8DAC
    LDA $05B9,X                 ; 8DAF
    AND #$0C                    ; 8DB2
    BNE B16D_8DD4               ; 8DB4
    JMP B16D_8DB9               ; 8DB6
B16D_8DB9:
    LDA $05B9,X                 ; 8DB9
    AND #$02                    ; 8DBC
    BEQ B16D_8DC8               ; 8DBE
    .byte $BD,$72,$05,$09,$20,$9D,$72,$05
B16D_8DC8:
    RTS                         ; 8DC8
B16D_8DC9:
    LDA $0513,X                 ; 8DC9
    ORA #$04                    ; 8DCC
    AND #$FD                    ; 8DCE
    STA $0513,X                 ; 8DD0
B16D_8DD3:
    RTS                         ; 8DD3
B16D_8DD4:
    LSR A                       ; 8DD4
    LSR A                       ; 8DD5
    STA $F2                     ; 8DD6
    JSR B16D_8DB9               ; 8DD8
    LDA $F2                     ; 8DDB
    JMP B16D_8D09               ; 8DDD
B16D_8DE0:
    LDA $05BB,X                 ; 8DE0
    BMI B16D_8E0F               ; 8DE3
    .byte $84,$F2,$BD,$BB,$05,$29,$0F,$85,$F4,$BD,$BD,$05,$38,$E9,$01,$29
    .byte $03,$38,$E5,$F4,$29,$03,$E0,$01,$D0,$02,$09,$04,$A8,$B9,$C1,$05
    .byte $85,$FC,$B9,$C9,$05,$85,$FD,$20,$8B,$92
B16D_8E0F:
    LDA $05B9,X                 ; 8E0F
    AND #$0C                    ; 8E12
    BNE B16D_8DD3               ; 8E14
    LDA $0597,X                 ; 8E16
    BMI B16D_8E40               ; 8E19
    LDA $059B,X                 ; 8E1B
    BMI B16D_8E40               ; 8E1E
    DEC $05A7,X                 ; 8E20
    BEQ B16D_8E28               ; 8E23
    JMP B16D_8CCF               ; 8E25
B16D_8E28:
    INC $05BF,X                 ; 8E28
    LDA $05BF,X                 ; 8E2B
    CMP #$10                    ; 8E2E
    BCC B16D_8E37               ; 8E30
    .byte $A9,$0F,$9D,$BF,$05
B16D_8E37:
    LDA $05A5,X                 ; 8E37
    STA $05A7,X                 ; 8E3A
    JMP B16D_8CCF               ; 8E3D
B16D_8E40:
    DEC $05A7,X                 ; 8E40
    BNE B16D_8DD3               ; 8E43
    LDA $05A5,X                 ; 8E45
    STA $05A7,X                 ; 8E48
    DEC $055B,X                 ; 8E4B
    BMI B16D_8E59               ; 8E4E
    LDA #$01                    ; 8E50
    CMP $055B,X                 ; 8E52
    BEQ B16D_8E59               ; 8E55
    BCS B16D_8E5F               ; 8E57
B16D_8E59:
    LDA $055B,X                 ; 8E59
    JMP B16D_8D0C               ; 8E5C
B16D_8E5F:
    INC $055B,X                 ; 8E5F
    RTS                         ; 8E62
    .byte $BD,$B1,$05,$0A,$A8,$B9,$CB,$98,$85,$F2,$C8,$B9,$CB,$98,$85,$F3
    .byte $BD,$B3,$05,$A8,$B1,$F2,$C9,$FB,$B0,$72,$C9,$10,$90,$07,$4A,$4A
    .byte $4A,$4A,$9D,$AD,$05,$FE,$B3,$05,$B1,$F2,$29,$0F,$85,$F2,$C9,$08
    .byte $B0,$07,$20,$AA,$8E,$20,$BF,$8E,$60,$A9,$10,$38,$E5,$F2,$85,$F2
    .byte $20,$AA,$8E,$20,$D5,$8E,$60,$BD,$AF,$05,$AA,$A5,$F2,$CA,$F0,$06
    .byte $18,$65,$F2,$4C,$B0,$8E,$AE,$58,$05,$85,$F2,$60,$18,$7D,$91,$05
    .byte $85,$FC,$90,$08,$BD,$94,$05,$85,$FD,$E6,$FD,$60,$BD,$94,$05,$85
    .byte $FD,$60,$BD,$91,$05,$38,$E5,$F2,$B0,$0A,$85,$FC,$BD,$94,$05,$85
    .byte $FD,$C6,$FD,$60,$85,$FC,$BD,$94,$05,$85,$FD,$60,$C9,$FE,$F0,$0E
    .byte $B0,$31,$FE,$B3,$05,$BD,$B3,$05,$9D,$B5,$05,$4C,$63,$8E,$C8,$FE
    .byte $B7,$05,$B1,$F2,$DD,$B7,$05,$D0,$11,$A9,$00,$9D,$B7,$05,$9D,$B5
    .byte $05,$FE,$B3,$05,$FE,$B3,$05,$4C,$63,$8E,$BD,$B5,$05,$9D,$B3,$05
    .byte $4C,$63,$8E,$A9,$FF,$9D,$AD,$05,$60
B16D_8F2C:
    LSR A                       ; 8F2C
    BCC B16D_8F32               ; 8F2D
    JMP B16D_901E               ; 8F2F
B16D_8F32:
    LDA $0558                   ; 8F32
    CMP #$03                    ; 8F35
    BEQ B16D_8F5F               ; 8F37
    LDA ($F0),Y                 ; 8F39
    AND #$F0                    ; 8F3B
    CMP #$C0                    ; 8F3D
    BCS B16D_8F44               ; 8F3F
    JMP B16D_91B2               ; 8F41
B16D_8F44:
    AND #$30                    ; 8F44
    LSR A                       ; 8F46
    LSR A                       ; 8F47
    LSR A                       ; 8F48
    TAX                         ; 8F49
    LDA B16D_9867,X             ; 8F4A
    STA $F2                     ; 8F4D
    INX                         ; 8F4F
    LDA B16D_9867,X             ; 8F50
    STA $F3                     ; 8F53
    LDX $0558                   ; 8F55
    LDA ($F0),Y                 ; 8F58
    AND #$0F                    ; 8F5A
    JMP ($00F2)                 ; 8F5C
B16D_8F5F:
    LDA ($F0),Y                 ; 8F5F
    AND #$F0                    ; 8F61
    CMP #$F0                    ; 8F63
    BNE B16D_8F75               ; 8F65
    LDA ($F0),Y                 ; 8F67
    AND #$0F                    ; 8F69
    CMP #$0B                    ; 8F6B
    BCS B16D_8F72               ; 8F6D
    JMP SetNoteLengthFromStream ; 8F6F
B16D_8F72:
    JMP B16D_961A               ; 8F72
B16D_8F75:
    CMP #$E0                    ; 8F75
    BEQ B16D_8FBB               ; 8F77
    CMP #$D0                    ; 8F79
    BEQ B16D_8F80               ; 8F7B
    JMP SetNoteLengthFromStream ; 8F7D
B16D_8F80:
    LDA ($F0),Y                 ; 8F80
    AND #$0F                    ; 8F82
    STA $050D,X                 ; 8F84
    LDA $0513,X                 ; 8F87
    AND #$7F                    ; 8F8A
    STA $0513,X                 ; 8F8C
    INY                         ; 8F8F
    JMP B16D_8F5F               ; 8F90
B16D_8F93:
    LDA ($F0),Y                 ; 8F93
    LSR A                       ; 8F95
    LSR A                       ; 8F96
    LSR A                       ; 8F97
    LSR A                       ; 8F98
    CMP #$0F                    ; 8F99
    BNE B16D_8FA3               ; 8F9B
    LDA #$0F                    ; 8F9D
    STA SND_CHN                 ; 8F9F
    RTS                         ; 8FA2
B16D_8FA3:
    CMP #$0C                    ; 8FA3
    BNE B16D_8FA8               ; 8FA5
    RTS                         ; 8FA7
B16D_8FA8:
    TAX                         ; 8FA8
    LDA $0516                   ; 8FA9
    BMI B16D_8FE6               ; 8FAC
    LDA B16D_9841,X             ; 8FAE
    LDX $0558                   ; 8FB1
    CMP #$37                    ; 8FB4
    BCS B16D_8FED               ; 8FB6
    JMP B16D_9780               ; 8FB8
B16D_8FBB:
    LDA $0513,X                 ; 8FBB
    ORA #$80                    ; 8FBE
    STA $0513,X                 ; 8FC0
    LDA ($F0),Y                 ; 8FC3
    AND #$0F                    ; 8FC5
    CMP #$04                    ; 8FC7
    BNE B16D_8FD4               ; 8FC9
    LDA #$03                    ; 8FCB
    STA $0584                   ; 8FCD
B16D_8FD0:
    INY                         ; 8FD0
    JMP B16D_8F5F               ; 8FD1
B16D_8FD4:
    CMP #$03                    ; 8FD4
    BNE B16D_8FDD               ; 8FD6
    LDA #$0F                    ; 8FD8
    STA $0584                   ; 8FDA
B16D_8FDD:
    BNE B16D_8FD0               ; 8FDD
    LDA #$1B                    ; 8FDF
    STA $0584                   ; 8FE1
    BNE B16D_8FD0               ; 8FE4
B16D_8FE6:
    TXA                         ; 8FE6
    CLC                         ; 8FE7
    ADC $0584                   ; 8FE8
    BNE B16D_8FF6               ; 8FEB
B16D_8FED:
    SEC                         ; 8FED
    SBC #$35                    ; 8FEE
    STA $055E                   ; 8FF0
    LDA $055E                   ; 8FF3
B16D_8FF6:
    ASL A                       ; 8FF6
    ASL A                       ; 8FF7
    TAX                         ; 8FF8
    LDA #$0F                    ; 8FF9
    STA SND_CHN                 ; 8FFB
    LDA B16D_9A95,X             ; 8FFE
    .byte $8D,$10,$40,$BD,$96,$9A,$8D,$11,$40,$BD,$97,$9A,$8D,$12,$40,$BD
    .byte $98,$9A,$8D,$13,$40,$A9,$1F,$8D,$15,$40,$A2,$03,$60
B16D_901E:
    LDA ($F0),Y                 ; 901E
    CMP #$E6                    ; 9020
    BCS B16D_9027               ; 9022
    JMP B16D_903C               ; 9024
B16D_9027:
    CMP #$F0                    ; 9027
    BCC B16D_9038               ; 9029
    AND #$0F                    ; 902B
    CMP #$0B                    ; 902D
    BCC B16D_9034               ; 902F
    JMP B16D_961A               ; 9031
B16D_9034:
    LDA ($F0),Y                 ; 9034
    BNE B16D_903C               ; 9036
B16D_9038:
    CPX #$05                    ; 9038
    BEQ B16D_903C               ; 903A
B16D_903C:
    AND #$F0                    ; 903C
    CMP #$00                    ; 903E
    BNE B16D_90B5               ; 9040
    LDA ($F0),Y                 ; 9042
    AND #$0F                    ; 9044
    BNE B16D_904B               ; 9046
    .byte $4C,$B5,$90
B16D_904B:
    STA $050D,X                 ; 904B
    LDA $0513,X                 ; 904E
    AND #$F9                    ; 9051
    STA $0513,X                 ; 9053
    INY                         ; 9056
    LDA ($F0),Y                 ; 9057
    CPX #$02                    ; 9059
    BEQ B16D_90A3               ; 905B
    CPX #$05                    ; 905D
    BNE B16D_9069               ; 905F
    LDA #$30                    ; 9061
    STA $0567,X                 ; 9063
    JMP B16D_90AD               ; 9066
B16D_9069:
    STA $0567,X                 ; 9069
    INY                         ; 906C
    LDA ($F0),Y                 ; 906D
    CMP #$88                    ; 906F
    BEQ B16D_9096               ; 9071
    LDA $0513,X                 ; 9073
    ORA #$80                    ; 9076
    STA $0513,X                 ; 9078
    LDA ($F0),Y                 ; 907B
B16D_907D:
    CPX #$04                    ; 907D
    BNE B16D_9084               ; 907F
    STA $057A                   ; 9081
B16D_9084:
    JSR GetChannelRegOffset     ; 9084
    BCS B16D_908F               ; 9087
    STA SQ1_SWEEP,X             ; 9089
    JSR ApuWriteDelay           ; 908C
B16D_908F:
    LDX $0558                   ; 908F
    INY                         ; 9092
B16D_9093:
    JMP B16D_901E               ; 9093
B16D_9096:
    LDA $0513,X                 ; 9096
    AND #$7F                    ; 9099
    STA $0513,X                 ; 909B
    LDA #$7F                    ; 909E
    JMP B16D_907D               ; 90A0
B16D_90A3:
    STA TRI_LINEAR              ; 90A3
    JSR ApuWriteDelay           ; 90A6
    INY                         ; 90A9
    JMP B16D_901E               ; 90AA
B16D_90AD:
    CMP #$00                    ; 90AD
    BNE B16D_9093               ; 90AF
    .byte $C8,$4C,$1E,$90
B16D_90B5:
    CPX #$05                    ; 90B5
    BNE B16D_90C0               ; 90B7
    LDA ($F0),Y                 ; 90B9
    CMP #$10                    ; 90BB
    BNE B16D_90C0               ; 90BD
    .byte $C8
B16D_90C0:
    LDA $050D,X                 ; 90C0
    STA $0501,X                 ; 90C3
    LDA ($F0),Y                 ; 90C6
    CPX #$02                    ; 90C8
    BEQ B16D_90EF               ; 90CA
    LSR A                       ; 90CC
    LSR A                       ; 90CD
    LSR A                       ; 90CE
    LSR A                       ; 90CF
    STA $0561,X                 ; 90D0
    CPX #$05                    ; 90D3
    BEQ B16D_90E1               ; 90D5
    .byte $BD,$67,$05,$29,$10,$F0,$2D,$BD,$61,$05
B16D_90E1:
    ORA $0567,X                 ; 90E1
    JSR GetChannelRegOffset     ; 90E4
    BCS B16D_90EF               ; 90E7
    STA SQ1_VOL,X               ; 90E9
    JSR ApuWriteDelay           ; 90EC
B16D_90EF:
    LDX $0558                   ; 90EF
    LDA ($F0),Y                 ; 90F2
    AND #$0F                    ; 90F4
    CPX #$05                    ; 90F6
    BEQ B16D_9103               ; 90F8
    .byte $85,$FD,$B1,$F0,$F0,$03,$C8,$B1,$F0
B16D_9103:
    STA $FC                     ; 9103
    JSR B16D_925A               ; 9105
    JMP SaveChannelStreamPos    ; 9108
    .byte $BD,$67,$05,$4C,$E4,$90
B16D_9111:
    LDA ($F0),Y                 ; 9111
    AND #$0F                    ; 9113
    TAX                         ; 9115
    INX                         ; 9116
    LDA #$00                    ; 9117
    STA $0564                   ; 9119
    LDA $0563                   ; 911C
    STA $F2                     ; 911F
    BEQ B16D_913A               ; 9121
    CMP #$80                    ; 9123
    BCS B16D_9151               ; 9125
    INC $F2                     ; 9127
    LDA $F2                     ; 9129
B16D_912B:
    DEX                         ; 912B
    BEQ B16D_9136               ; 912C
    CLC                         ; 912E
    ADC $F2                     ; 912F
    BCS B16D_913A               ; 9131
    JMP B16D_912B               ; 9133
B16D_9136:
    CMP #$80                    ; 9136
    BCC B16D_913C               ; 9138
B16D_913A:
    .byte $A9,$90
B16D_913C:
    STA TRI_LINEAR              ; 913C
    JSR ApuWriteDelay           ; 913F
    STA $0589                   ; 9142
    LDX $0558                   ; 9145
    LDA $0572,X                 ; 9148
    BPL B16D_914E               ; 914B
    .byte $60
B16D_914E:
    JMP B16D_91EF               ; 914E
B16D_9151:
    SEC                         ; 9151
    SBC #$80                    ; 9152
    JMP B16D_913C               ; 9154
B16D_9157:
    LDA #$01                    ; 9157
    STA $0599,X                 ; 9159
    LDA $0561,X                 ; 915C
    JSR B16D_8D09               ; 915F
    LDA $0597,X                 ; 9162
    AND #$0F                    ; 9165
    STA $059B,X                 ; 9167
    LDA $0513,X                 ; 916A
    AND #$BB                    ; 916D
    ORA #$02                    ; 916F
    STA $0513,X                 ; 9171
    LDA $0572,X                 ; 9174
    AND #$DF                    ; 9177
    STA $0572,X                 ; 9179
    JMP B16D_91EF               ; 917C
B16D_917F:
    LDA $0572,X                 ; 917F
    AND #$DF                    ; 9182
    STA $0572,X                 ; 9184
    LDA $05B9,X                 ; 9187
    LSR A                       ; 918A
    BCC B16D_9195               ; 918B
    .byte $BD,$72,$05,$09,$20,$9D,$72,$05
B16D_9195:
    RTS                         ; 9195
B16D_9196:
    AND #$7F                    ; 9196
    STA $F4                     ; 9198
    TXA                         ; 919A
    SEC                         ; 919B
    SBC $F4                     ; 919C
    BCS B16D_9208               ; 919E
    SEC                         ; 91A0
    SBC #$E8                    ; 91A1
    TAX                         ; 91A3
    LDA B16D_986F,X             ; 91A4
    STA $FC                     ; 91A7
    INX                         ; 91A9
    LDA B16D_986F,X             ; 91AA
    STA $FD                     ; 91AD
    JMP B16D_9214               ; 91AF
B16D_91B2:
    JSR SetNoteLengthFromStream ; 91B2
    CPX #$02                    ; 91B5
    BNE B16D_91BC               ; 91B7
    JMP B16D_9111               ; 91B9
B16D_91BC:
    JSR B16D_917F               ; 91BC
    LDA $0597,X                 ; 91BF
    BMI B16D_9157               ; 91C2
    LDA #$00                    ; 91C4
    STA $05BF,X                 ; 91C6
    STA $059B,X                 ; 91C9
    STA $059F,X                 ; 91CC
    STA $059D,X                 ; 91CF
    STA $0599,X                 ; 91D2
    INC $0599,X                 ; 91D5
    STY $F4                     ; 91D8
    JSR B16D_8CCF               ; 91DA
    LDY $F4                     ; 91DD
    LDA $0513,X                 ; 91DF
    AND #$B9                    ; 91E2
    STA $0513,X                 ; 91E4
    LDA $0572,X                 ; 91E7
    AND #$DF                    ; 91EA
    STA $0572,X                 ; 91EC
B16D_91EF:
    LDA ($F0),Y                 ; 91EF
    AND #$F0                    ; 91F1
    LSR A                       ; 91F3
    LSR A                       ; 91F4
    LSR A                       ; 91F5
    TAX                         ; 91F6
    TYA                         ; 91F7
    PHA                         ; 91F8
    LDY $0558                   ; 91F9
    LDA $058E,Y                 ; 91FC
    BEQ B16D_9209               ; 91FF
    BMI B16D_9196               ; 9201
    TXA                         ; 9203
    CLC                         ; 9204
    ADC $058E,Y                 ; 9205
B16D_9208:
    TAX                         ; 9208
B16D_9209:
    LDA B16D_9887,X             ; 9209
    STA $FC                     ; 920C
    INX                         ; 920E
    LDA B16D_9887,X             ; 920F
    STA $FD                     ; 9212
B16D_9214:
    PLA                         ; 9214
    TAY                         ; 9215
    LDX $0558                   ; 9216
    LDA $058B,X                 ; 9219
    TAX                         ; 921C
B16D_921D:
    CPX #$05                    ; 921D
    BEQ B16D_9228               ; 921F
    LSR $FD                     ; 9221
    ROR $FC                     ; 9223
    INX                         ; 9225
    BNE B16D_921D               ; 9226
B16D_9228:
    LDX $0558                   ; 9228
    LDA $FC                     ; 922B
    STA $0591,X                 ; 922D
    LDA $FD                     ; 9230
    STA $0594,X                 ; 9232
    CPX #$02                    ; 9235
    BEQ B16D_9254               ; 9237
    LDA $05BB,X                 ; 9239
    BMI B16D_9241               ; 923C
    .byte $20,$B8,$92
B16D_9241:
    LDA $0572,X                 ; 9241
    AND #$10                    ; 9244
    BEQ B16D_9254               ; 9246
    .byte $BD,$AB,$05,$D0,$07,$98,$48,$20,$63,$8E,$68,$A8
B16D_9254:
    JSR B16D_925A               ; 9254
    JMP SaveChannelStreamPos    ; 9257
B16D_925A:
    CPX #$05                    ; 925A
    BEQ B16D_928B               ; 925C
    JSR B16D_92FE               ; 925E
    CPX #$02                    ; 9261
    BEQ B16D_928B               ; 9263
    LDA $0572,X                 ; 9265
    AND #$10                    ; 9268
    BEQ B16D_9274               ; 926A
    .byte $BD,$AD,$05,$C9,$FF,$D0,$01,$60
B16D_9274:
    LDA $FD                     ; 9274
    CMP $0555,X                 ; 9276
    BNE B16D_928D               ; 9279
    LDA $0513,X                 ; 927B
    AND #$81                    ; 927E
    CMP #$81                    ; 9280
    BEQ B16D_928B               ; 9282
    LDA $0567,X                 ; 9284
    AND #$10                    ; 9287
    BNE B16D_929D               ; 9289
B16D_928B:
    LDA $FD                     ; 928B
B16D_928D:
    STA $0555,X                 ; 928D
    ORA #$08                    ; 9290
    JSR GetChannelRegOffset     ; 9292
    BCS B16D_929D               ; 9295
    STA SQ1_HI,X                ; 9297
    JSR ApuWriteDelay           ; 929A
B16D_929D:
    LDA $FC                     ; 929D
    LDX $0558                   ; 929F
    CPX #$02                    ; 92A2
    BCS B16D_92A9               ; 92A4
    STA $05A9,X                 ; 92A6
B16D_92A9:
    JSR GetChannelRegOffset     ; 92A9
    BCS B16D_92B4               ; 92AC
    STA SQ1_LO,X                ; 92AE
    JSR ApuWriteDelay           ; 92B1
B16D_92B4:
    LDX $0558                   ; 92B4
    RTS                         ; 92B7
    .byte $84,$F2,$BD,$BD,$05,$E0,$01,$D0,$02,$09,$04,$A8,$A5,$FD,$99,$C9
    .byte $05,$A5,$FC,$99,$C1,$05,$BD,$BB,$05,$29,$40,$F0,$1B,$BD,$BB,$05
    .byte $29,$BF,$9D,$BB,$05,$A9,$03,$85,$F4,$C8,$A5,$FD,$99,$C9,$05,$A5
    .byte $FC,$99,$C1,$05,$C6,$F4,$D0,$F1,$A4,$F2,$FE,$BD,$05,$BD,$BD,$05
    .byte $29,$03,$9D,$BD,$05,$60
B16D_92FE:
    LDA $0586,X                 ; 92FE
    STA $F2                     ; 9301
    BEQ B16D_9316               ; 9303
    .byte $10,$10,$29,$7F,$85,$F2,$A5,$FC,$18,$65,$F2,$85,$FC,$90,$02,$E6
    .byte $FD
B16D_9316:
    RTS                         ; 9316
    .byte $A5,$FC,$38,$E5,$F2,$85,$FC,$B0,$02,$C6,$FD,$60
B16D_9323:
    JSR SaveChannelStreamPos    ; 9323
    DEY                         ; 9326
    JMP B16D_8F93               ; 9327
SetNoteLengthFromStream:
; low nibble of the stream byte times $050D,X -> note length $0501,X
    LDA ($F0),Y                 ; 932A
    AND #$0F                    ; 932C
B16D_932E:
    STA $F2                     ; 932E
    BEQ B16D_933F               ; 9330
    LDA $050D,X                 ; 9332
B16D_9335:
    CLC                         ; 9335
    ADC $050D,X                 ; 9336
    DEC $F2                     ; 9339
    BNE B16D_9335               ; 933B
    BEQ B16D_9342               ; 933D
B16D_933F:
    LDA $050D,X                 ; 933F
B16D_9342:
    STA $0501,X                 ; 9342
    CPX #$02                    ; 9345
    BCS B16D_9364               ; 9347
    LDA $0572,X                 ; 9349
    AND #$10                    ; 934C
    BEQ B16D_9364               ; 934E
    .byte $BD,$AB,$05,$9D,$AD,$05,$FE,$AD,$05,$A9,$00,$9D,$B3,$05,$9D,$B7
    .byte $05,$9D,$B5,$05
B16D_9364:
    CPX #$02                    ; 9364
    BEQ B16D_937A               ; 9366
    CPX #$03                    ; 9368
    BEQ B16D_9323               ; 936A
    LDA $05A3,X                 ; 936C
    JSR B16D_937B               ; 936F
    STA $05A1,X                 ; 9372
    LDA #$01                    ; 9375
    STA $05A7,X                 ; 9377
B16D_937A:
    RTS                         ; 937A
B16D_937B:
    AND #$0F                    ; 937B
    STA $F2                     ; 937D
    LDA #$00                    ; 937F
    STA $F4                     ; 9381
    STA $F5                     ; 9383
B16D_9385:
    DEC $F2                     ; 9385
    BMI B16D_9397               ; 9387
    CLC                         ; 9389
    LDA $0501,X                 ; 938A
    ADC $F4                     ; 938D
    STA $F4                     ; 938F
    BCC B16D_9385               ; 9391
    .byte $E6,$F5,$D0,$EE
B16D_9397:
    ASL A                       ; 9397
    ROL $F5                     ; 9398
    ASL A                       ; 939A
    ROL $F5                     ; 939B
    ASL A                       ; 939D
    ROL $F5                     ; 939E
    ASL A                       ; 93A0
    ROL $F5                     ; 93A1
    LDA $F5                     ; 93A3
    RTS                         ; 93A5
GetChannelRegOffset:
; X = channel -> APU register offset from a table; carry set for channel 0 while $050B is busy
    PHA                         ; 93A6
    CPX #$00                    ; 93A7
    BEQ B16D_93B2               ; 93A9
B16D_93AB:
    CLC                         ; 93AB
    LDA B16D_984D,X             ; 93AC
    TAX                         ; 93AF
    PLA                         ; 93B0
    RTS                         ; 93B1
B16D_93B2:
    LDA $050B                   ; 93B2
    BEQ B16D_93AB               ; 93B5
    .byte $38,$D0,$F2
    JSR B16D_932E               ; 93BA
    LDA #$00                    ; 93BD
    CPX #$02                    ; 93BF
    BNE B16D_93C9               ; 93C1
    JSR SilenceTriangle         ; 93C3
    JMP B16D_93D6               ; 93C6
B16D_93C9:
    LDA #$30                    ; 93C9
    JSR GetChannelRegOffset     ; 93CB
    BCS B16D_93D6               ; 93CE
    STA SQ1_VOL,X               ; 93D0
    JSR ApuWriteDelay           ; 93D3
B16D_93D6:
    LDX $0558                   ; 93D6
    LDA $0513,X                 ; 93D9
    ORA #$40                    ; 93DC
    STA $0513,X                 ; 93DE
    JMP SaveChannelStreamPos    ; 93E1
    STA $050D,X                 ; 93E4
    INY                         ; 93E7
    LDA ($F0),Y                 ; 93E8
    CPX #$02                    ; 93EA
    BEQ B16D_9443               ; 93EC
    AND #$F0                    ; 93EE
    STA $0567,X                 ; 93F0
    LDA ($F0),Y                 ; 93F3
    AND #$0F                    ; 93F5
    STA $0561,X                 ; 93F7
    INY                         ; 93FA
    LDA ($F0),Y                 ; 93FB
    AND #$40                    ; 93FD
    BNE B16D_9406               ; 93FF
    LDA ($F0),Y                 ; 9401
    JMP B16D_9412               ; 9403
B16D_9406:
    LDA $0572,X                 ; 9406
    ORA #$80                    ; 9409
    STA $0572,X                 ; 940B
    LDA ($F0),Y                 ; 940E
    AND #$BF                    ; 9410
B16D_9412:
    STA $0597,X                 ; 9412
    BPL B16D_941B               ; 9415
    .byte $A9,$00,$F0,$03
B16D_941B:
    LDA $0561,X                 ; 941B
    STA $056D,X                 ; 941E
    INY                         ; 9421
    LDA ($F0),Y                 ; 9422
    AND #$0F                    ; 9424
    STA $05A3,X                 ; 9426
    LDA ($F0),Y                 ; 9429
    LSR A                       ; 942B
    LSR A                       ; 942C
    LSR A                       ; 942D
    LSR A                       ; 942E
    STA $05A5,X                 ; 942F
    LDA $05A5,X                 ; 9432
    BNE B16D_943C               ; 9435
    .byte $A9,$01,$9D,$A5,$05
B16D_943C:
    STA $05A7,X                 ; 943C
    INY                         ; 943F
    JMP B16D_8F32               ; 9440
B16D_9443:
    STA $0563                   ; 9443
    INY                         ; 9446
    JMP B16D_8F32               ; 9447
    STA $F2                     ; 944A
    LDA $0572,X                 ; 944C
    AND #$7F                    ; 944F
    STA $0572,X                 ; 9451
    LDA $F2                     ; 9454
    CMP #$06                    ; 9456
    BCS B16D_9461               ; 9458
    STA $058B,X                 ; 945A
    INY                         ; 945D
    JMP B16D_8F32               ; 945E
B16D_9461:
    AND #$0F                    ; 9461
    SEC                         ; 9463
    SBC #$06                    ; 9464
    ASL A                       ; 9466
    TAX                         ; 9467
    LDA B16D_9479,X             ; 9468
    STA $F2                     ; 946B
    INX                         ; 946D
    LDA B16D_9479,X             ; 946E
    STA $F3                     ; 9471
    LDX $0558                   ; 9473
    JMP ($00F2)                 ; 9476
B16D_9479:
    .byte $8D,$94,$A4,$94,$B6,$94,$BA,$94,$EC,$94,$FF,$94,$4F,$95,$7F,$95
    .byte $8C,$95,$7F,$95,$C8,$B1,$F0,$9D,$0D,$05,$BD,$72,$05,$10,$08,$BD
    .byte $0D,$05,$29,$0F,$9D,$0D,$05,$C8,$4C,$32,$8F,$C8,$B1,$F0,$9D,$97
    .byte $05,$BD,$72,$05,$29,$7F,$9D,$72,$05,$C8,$4C,$32,$8F,$C8,$4C,$22
    .byte $94
    INY                         ; 94BA
    LDA ($F0),Y                 ; 94BB
    BEQ B16D_94D4               ; 94BD
    AND #$0F                    ; 94BF
    BEQ B16D_94E4               ; 94C1
    .byte $B1,$F0,$9D,$B9,$05,$BD,$72,$05,$09,$20,$9D,$72,$05
B16D_94D0:
    INY                         ; 94D0
    JMP B16D_8F32               ; 94D1
B16D_94D4:
    LDA $0572,X                 ; 94D4
    AND #$DF                    ; 94D7
    STA $0572,X                 ; 94D9
    LDA #$00                    ; 94DC
    STA $05B9,X                 ; 94DE
    JMP B16D_94D0               ; 94E1
B16D_94E4:
    LDA ($F0),Y                 ; 94E4
    STA $0567,X                 ; 94E6
    JMP B16D_94D0               ; 94E9
    INY                         ; 94EC
    LDA ($F0),Y                 ; 94ED
    BMI B16D_94F9               ; 94EF
    ASL A                       ; 94F1
B16D_94F2:
    STA $058E,X                 ; 94F2
    INY                         ; 94F5
    JMP B16D_8F32               ; 94F6
B16D_94F9:
    ASL A                       ; 94F9
    ORA #$80                    ; 94FA
    JMP B16D_94F2               ; 94FC
    .byte $C8,$B1,$F0,$F0,$3F,$38,$E9,$50,$9D,$B1,$05,$BD,$72,$05,$09,$10
    .byte $9D,$72,$05,$C8,$B1,$F0,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$F2,$C6,$F2,$F0,$0D,$BD,$0D,$05,$18,$7D,$0D,$05,$C6,$F2,$D0
    .byte $F9,$F0,$03,$BD,$0D,$05,$9D,$AB,$05,$B1,$F0,$29,$0F,$9D,$AF,$05
    .byte $C8,$4C,$32,$8F,$BD,$72,$05,$29,$EF,$9D,$72,$05,$C8,$4C,$32,$8F
    .byte $C8,$BD,$72,$05,$10,$08,$B1,$F0,$29,$0F,$F0,$1D,$D0,$04,$B1,$F0
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$BB,$05
    .byte $A9,$00,$9D,$BD,$05,$C8,$4C,$32,$8F,$A9,$80,$9D,$BB,$05,$D0,$F5
    .byte $C8,$B1,$F0,$9D,$86,$05,$BD,$13,$05,$C8,$4C,$32,$8F,$C8,$B1,$F0
    .byte $8D,$6A,$05,$A9,$00,$8D,$70,$05,$C8,$4C,$32,$8F
B16D_959B:
    LDA $0531,X                 ; 959B
    STA $0525,X                 ; 959E
    LDA $0537,X                 ; 95A1
    STA $052B,X                 ; 95A4
    JMP B16D_95DD               ; 95A7
B16D_95AA:
    INY                         ; 95AA
    LDA ($F0),Y                 ; 95AB
    CMP #$FF                    ; 95AD
    BNE B16D_95D3               ; 95AF
    INY                         ; 95B1
    LDA ($F0),Y                 ; 95B2
    STA $0525,X                 ; 95B4
    STA $F2                     ; 95B7
    INY                         ; 95B9
    LDA ($F0),Y                 ; 95BA
    STA $052B,X                 ; 95BC
    STA $F1                     ; 95BF
    LDA $F2                     ; 95C1
    STA $F0                     ; 95C3
    LDY #$00                    ; 95C5
B16D_95C7:
    LDA $0513,X                 ; 95C7
    LSR A                       ; 95CA
    BCS B16D_95D0               ; 95CB
    JMP B16D_8F32               ; 95CD
B16D_95D0:
    JMP B16D_901E               ; 95D0
B16D_95D3:
    INC $0519,X                 ; 95D3
    CMP $0519,X                 ; 95D6
    BEQ B16D_95EB               ; 95D9
    BCS B16D_959B               ; 95DB
B16D_95DD:
    LDY #$00                    ; 95DD
    LDA $0525,X                 ; 95DF
    STA $F0                     ; 95E2
    LDA $052B,X                 ; 95E4
    STA $F1                     ; 95E7
    BNE B16D_95C7               ; 95E9
B16D_95EB:
    LDA #$00                    ; 95EB
    STA $0519,X                 ; 95ED
    LDA $0513,X                 ; 95F0
    AND #$F7                    ; 95F3
    STA $0513,X                 ; 95F5
    INY                         ; 95F8
    TYA                         ; 95F9
    CLC                         ; 95FA
    ADC $F0                     ; 95FB
    STA $F0                     ; 95FD
    LDA #$00                    ; 95FF
    TAY                         ; 9601
    ADC $F1                     ; 9602
    STA $F1                     ; 9604
    LDA $0513,X                 ; 9606
    LSR A                       ; 9609
    BCS B16D_960F               ; 960A
    .byte $4C,$32,$8F
B16D_960F:
    LDA $0513,X                 ; 960F
    AND #$FB                    ; 9612
    STA $0513,X                 ; 9614
    JMP B16D_901E               ; 9617
B16D_961A:
    CMP #$0E                    ; 961A
    BEQ B16D_95AA               ; 961C
    BCC B16D_9623               ; 961E
    JMP B16D_969F               ; 9620
B16D_9623:
    CMP #$0D                    ; 9623
    BEQ B16D_9660               ; 9625
    CMP #$0C                    ; 9627
    BEQ B16D_9654               ; 9629
    CMP #$0B                    ; 962B
    BEQ B16D_963A               ; 962D
    .byte $B1,$F0,$29,$0F,$9D,$6D,$05,$C8,$4C,$32,$8F
B16D_963A:
    INY                         ; 963A
    TYA                         ; 963B
    CLC                         ; 963C
    ADC $F0                     ; 963D
    STA $0531,X                 ; 963F
    LDA #$00                    ; 9642
    ADC $F1                     ; 9644
    STA $0537,X                 ; 9646
    LDA $0513,X                 ; 9649
    ORA #$08                    ; 964C
    STA $0513,X                 ; 964E
    JMP B16D_8F2C               ; 9651
B16D_9654:
    INY                         ; 9654
    LDA $0513,X                 ; 9655
    AND #$DF                    ; 9658
    STA $0513,X                 ; 965A
    JMP B16D_8F2C               ; 965D
B16D_9660:
    LDA $0513,X                 ; 9660
    AND #$20                    ; 9663
    BEQ B16D_966A               ; 9665
    JMP B16D_9688               ; 9667
B16D_966A:
    JSR ReadChannelStreamPtr    ; 966A
    INY                         ; 966D
    TYA                         ; 966E
    CLC                         ; 966F
    ADC $F0                     ; 9670
    STA $0549,X                 ; 9672
    LDA #$00                    ; 9675
    TAY                         ; 9677
    ADC $F1                     ; 9678
    STA $054F,X                 ; 967A
    LDA $0513,X                 ; 967D
    ORA #$20                    ; 9680
    STA $0513,X                 ; 9682
    JMP B16D_95DD               ; 9685
B16D_9688:
    LDA $0549,X                 ; 9688
    STA $F0                     ; 968B
    LDA $054F,X                 ; 968D
    STA $F1                     ; 9690
    LDA $0513,X                 ; 9692
    AND #$DF                    ; 9695
    STA $0513,X                 ; 9697
    LDY #$00                    ; 969A
    JMP B16D_8F2C               ; 969C
B16D_969F:
    LDA $0507,X                 ; 969F
    STA $F4                     ; 96A2
    LDA #$00                    ; 96A4
    STA $0507,X                 ; 96A6
    TXA                         ; 96A9
    ASL A                       ; 96AA
    TAX                         ; 96AB
    LDA B16D_985B,X             ; 96AC
    STA $F2                     ; 96AF
    INX                         ; 96B1
    LDA B16D_985B,X             ; 96B2
    STA $F3                     ; 96B5
    LDX $0558                   ; 96B7
    JMP ($00F2)                 ; 96BA
    LDA #$30                    ; 96BD
    JSR GetChannelRegOffset     ; 96BF
    BCS B16D_96CA               ; 96C2
    STA SQ1_VOL,X               ; 96C4
    JSR ApuWriteDelay           ; 96C7
B16D_96CA:
    LDX $0558                   ; 96CA
    RTS                         ; 96CD
SilenceTriangle:
; $4015 = $0B, triangle linear 0, $4015 = $0F
    LDA #$0B                    ; 96CE
    STA SND_CHN                 ; 96D0
    LDA #$00                    ; 96D3
    STA TRI_LINEAR              ; 96D5
    LDA #$0F                    ; 96D8
    STA SND_CHN                 ; 96DA
    RTS                         ; 96DD
    .byte $AE,$5D,$05,$A9,$30,$9D,$00,$40,$20,$31,$97,$A9,$7F,$9D,$01,$40
    .byte $20,$31,$97,$AD,$17,$05,$29,$F9,$8D,$17,$05,$8E,$8A,$05,$BD,$07
    .byte $05,$F0,$06,$AC,$5D,$05,$20,$A2,$8B,$AE,$58,$05,$60,$A9,$30,$8D
    .byte $0C,$40,$20,$31,$97,$60
SaveChannelStreamPos:
; ($F0)+Y+1 -> stream pointer $0525/$052B,X
    INY                         ; 9714
    TYA                         ; 9715
    CLC                         ; 9716
    ADC $F0                     ; 9717
    STA $0525,X                 ; 9719
    LDA #$00                    ; 971C
    ADC $F1                     ; 971E
    STA $052B,X                 ; 9720
    RTS                         ; 9723
ReadChannelStreamPtr:
; next two stream bytes -> stream pointer $0525/$052B,X
    INY                         ; 9724
    LDA ($F0),Y                 ; 9725
    STA $0525,X                 ; 9727
    INY                         ; 972A
    LDA ($F0),Y                 ; 972B
    STA $052B,X                 ; 972D
    RTS                         ; 9730
ApuWriteDelay:
; ten NOPs and RTS, called after every APU register write
    NOP                         ; 9731
    NOP                         ; 9732
    NOP                         ; 9733
    NOP                         ; 9734
    NOP                         ; 9735
    NOP                         ; 9736
    NOP                         ; 9737
    NOP                         ; 9738
    NOP                         ; 9739
    NOP                         ; 973A
    RTS                         ; 973B
UpdateSound:
; sound request $05CD: $FF none, $FE stop all channels, else StartRequestedSound; then UpdateSoundChannels
    JSR B16D_97A1               ; 973C
    LDA $05CD                   ; 973F
    CMP #$FF                    ; 9742
    BEQ B16D_9752               ; 9744
    CMP #$FE                    ; 9746
    BEQ B16D_9756               ; 9748
    JSR StartRequestedSound     ; 974A
    LDA #$FF                    ; 974D
    STA $05CD                   ; 974F
B16D_9752:
    JSR UpdateSoundChannels     ; 9752
    RTS                         ; 9755
B16D_9756:
    LDA #$00                    ; 9756
    STA $0507                   ; 9758
    STA $0508                   ; 975B
    STA $0509                   ; 975E
    STA $050A                   ; 9761
    STA $050B                   ; 9764
    STA $050C                   ; 9767
    JSR SilenceApu              ; 976A
    JSR UpdateSoundChannels     ; 976D
    LDA #$FF                    ; 9770
    STA $05CD                   ; 9772
    RTS                         ; 9775
StartRequestedSound:
; StartSound with the table entry for request $05CD
    LDY $05CD                   ; 9776
    LDA B16D_9B22,Y             ; 9779
    JSR StartSound              ; 977C
    RTS                         ; 977F
B16D_9780:
    STA $05CB                   ; 9780
    LDA #$3D                    ; 9783
    JSR B16D_9792               ; 9785
    LDA $05CB                   ; 9788
    JSR StartSound              ; 978B
    TAY                         ; 978E
    LDA #$07                    ; 978F
    RTS                         ; 9791
B16D_9792:
    LDY #$31                    ; 9792
    CMP #$32                    ; 9794
    BEQ B16D_979E               ; 9796
    CMP #$36                    ; 9798
    BEQ B16D_979E               ; 979A
    LDY #$3D                    ; 979C
B16D_979E:
    LDA #$07                    ; 979E
    RTS                         ; 97A0
B16D_97A1:
    JSR B16D_97A8               ; 97A1
    JSR UpdateIdleTimer         ; 97A4
    RTS                         ; 97A7
B16D_97A8:
    LDA $0FF0                   ; 97A8
    EOR VT_412C                 ; 97AB
    AND #$80                    ; 97AE
    BEQ B16D_97E6               ; 97B0
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$1F,$AD
    .byte $F1,$0F,$CD,$F4,$0F,$B0,$03,$4C,$EA,$FE,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F,$60,$A9,$00
    .byte $8D,$F1,$0F,$60
B16D_97E6:
    LDA $0FF0                   ; 97E6
    BEQ B16D_97F5               ; 97E9
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
B16D_97F5:
    RTS                         ; 97F5
UpdateIdleTimer:
; unless $412C bit 7 is set, clears $0FF2/$0FF3 when a button is held, else counts it up and compares with $0FF7
    LDA VT_412C                 ; 97F6
    AND #$80                    ; 97F9
    BNE B16D_9840               ; 97FB
    LDA PadHeld                 ; 97FD
    BEQ B16D_980A               ; 97FF
    LDA #$00                    ; 9801
    STA $0FF2                   ; 9803
    STA $0FF3                   ; 9806
    RTS                         ; 9809
B16D_980A:
    LDA $0FF2                   ; 980A
    CLC                         ; 980D
    ADC #$01                    ; 980E
    STA $0FF2                   ; 9810
    LDA $0FF3                   ; 9813
    ADC #$00                    ; 9816
    STA $0FF3                   ; 9818
    LDA $0FF3                   ; 981B
    CMP $0FF7                   ; 981E
    BCC B16D_9840               ; 9821
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$13,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F
B16D_9840:
    RTS                         ; 9840
B16D_9841:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B16D_984D:
    .byte $00,$04,$08,$0C,$00,$0C
B16D_9853:
    .byte $CF,$8C,$7B,$8D,$8F,$8D,$E0,$8D
B16D_985B:
    .byte $BD,$96,$BD,$96,$CE,$96,$0B,$97,$DE,$96,$BD,$96
B16D_9867:
    .byte $BA,$93,$E4,$93,$4A,$94,$1A,$96
B16D_986F:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B16D_9887:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$05,$9B,$00,$05,$05,$9B,$00,$05,$0B,$9B,$00,$05,$18,$9B
    .byte $00,$05,$18,$9B
B16D_98CB:
    .byte $2D,$99,$33,$99,$39,$99,$3F,$99,$45,$99,$4C,$99,$52,$99,$58,$99
    .byte $5E,$99,$65,$99,$69,$99,$6F,$99,$75,$99,$7F,$99,$85,$99,$8B,$99
    .byte $90,$99,$97,$99,$9E,$99,$A4,$99,$A9,$99,$AF,$99,$B6,$99,$BC,$99
    .byte $C3,$99,$C9,$99,$D2,$99,$D7,$99,$DE,$99,$E4,$99,$EB,$99,$F1,$99
    .byte $F7,$99,$00,$9A,$08,$9A,$0E,$9A,$13,$9A,$19,$9A,$20,$9A,$27,$9A
    .byte $2D,$9A,$34,$9A,$43,$9A,$52,$9A,$61,$9A,$70,$9A,$75,$9A,$76,$9A
    .byte $86,$9A,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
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
B16D_9A95:
    .byte $0F,$00,$05,$20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14
    .byte $0F,$00,$00,$14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C
    .byte $0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C
    .byte $0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C
    .byte $0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C
    .byte $0D,$00,$2F,$2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C
    .byte $0D,$00,$50,$2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
    .byte $01,$45,$24,$21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51
    .byte $50,$41,$FF,$01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B16D_9B22:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B16D_9B52:
    .incbin "baserom.bin", $2DBB52, $04AE   ; 38% read by CPU
