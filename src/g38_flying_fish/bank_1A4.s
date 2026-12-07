; Flying Fish -- bank $1A4, file $348000-$349FFF, CPU $8000-$9FFF
; code 2524 bytes, CPU data 2513, graphics 0, untouched 3680
.segment "BANK_1A4"

    .incbin "baserom.bin", $348000, $0B00   ; 55% read by CPU
StopAllSound:
; clears the six channel priorities $0D59-$0D5E and $0DBC, then SilenceApu
    LDA #$00                    ; 8B00
    STX $94                     ; 8B02
    TAX                         ; 8B04
B1A4_8B05:
    STA $0D59,X                 ; 8B05
    INX                         ; 8B08
    CPX #$06                    ; 8B09
    BCC B1A4_8B05               ; 8B0B
    STA $0DBC                   ; 8B0D
    LDX $94                     ; 8B10
SilenceApu:
; triangle linear 0, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; 8B12
    STA SND_CHN                 ; 8B14
    LDA #$00                    ; 8B17
    STA TRI_LINEAR              ; 8B19
    LDA #$0F                    ; 8B1C
    STA SND_CHN                 ; 8B1E
    LDA #$30                    ; 8B21
    STA SQ1_VOL                 ; 8B23
    JSR ApuWriteDelay           ; 8B26
    STA SQ2_VOL                 ; 8B29
    JSR ApuWriteDelay           ; 8B2C
    STA NOISE_VOL               ; 8B2F
    JSR ApuWriteDelay           ; 8B32
    LDA #$7F                    ; 8B35
    JSR ApuWriteDelay           ; 8B37
    STA SQ1_SWEEP               ; 8B3A
    JSR ApuWriteDelay           ; 8B3D
    STA SQ2_SWEEP               ; 8B40
    RTS                         ; 8B43
StartSound:
; A = sound: for each channel in its header whose priority $0D59,X is not higher, sets the stream pointer $0D77/$0D7D and resets the channel
    STA $0DB0                   ; 8B44
    CMP #$37                    ; 8B47
    BCC B1A4_8B4E               ; 8B49
    .byte $4C,$66,$90
B1A4_8B4E:
    CMP #$28                    ; 8B4E
    BCC B1A4_8B55               ; 8B50
    JSR StopAllSound            ; 8B52
B1A4_8B55:
    JMP B1A4_8B58               ; 8B55
B1A4_8B58:
    STX $96                     ; 8B58
    STY $97                     ; 8B5A
    LDA $0DB0                   ; 8B5C
    ASL A                       ; 8B5F
    TAY                         ; 8B60
    LDA B1A4_9BD2,Y             ; 8B61
    STA $9A                     ; 8B64
    INY                         ; 8B66
    LDA B1A4_9BD2,Y             ; 8B67
    STA $9B                     ; 8B6A
    LDY #$00                    ; 8B6C
    LDA ($9A),Y                 ; 8B6E
    STA $9C                     ; 8B70
B1A4_8B72:
    INY                         ; 8B72
    LDA ($9A),Y                 ; 8B73
    TAX                         ; 8B75
    LDA $0DB0                   ; 8B76
    CMP $0D59,X                 ; 8B79
    BCS B1A4_8B83               ; 8B7C
    .byte $C8,$C8,$4C,$E9,$8B
B1A4_8B83:
    INY                         ; 8B83
    LDA ($9A),Y                 ; 8B84
    STA $0D77,X                 ; 8B86
    STA $98                     ; 8B89
    INY                         ; 8B8B
    LDA ($9A),Y                 ; 8B8C
    STA $0D7D,X                 ; 8B8E
    STA $99                     ; 8B91
    LDA #$00                    ; 8B93
    STA $0D6B,X                 ; 8B95
    LDA #$01                    ; 8B98
    STA $0D53,X                 ; 8B9A
    CPX #$03                    ; 8B9D
    BEQ B1A4_8BCD               ; 8B9F
    LDA #$F8                    ; 8BA1
    STA $0DA7,X                 ; 8BA3
    CPX #$05                    ; 8BA6
    BEQ B1A4_8BCD               ; 8BA8
    LDA #$00                    ; 8BAA
    STA $0DC4,X                 ; 8BAC
    STA $0DBF,X                 ; 8BAF
    STA $0DD8,X                 ; 8BB2
    CPX #$04                    ; 8BB5
    BEQ B1A4_8BCD               ; 8BB7
    STA $0DE0,X                 ; 8BB9
    CPX #$02                    ; 8BBC
    BEQ B1A4_8BCD               ; 8BBE
    STA $0E0B,X                 ; 8BC0
    LDA #$01                    ; 8BC3
    STA $0DFF,X                 ; 8BC5
    LDA #$80                    ; 8BC8
    STA $0E0D,X                 ; 8BCA
B1A4_8BCD:
    STY $94                     ; 8BCD
    LDY #$00                    ; 8BCF
    LDA ($98),Y                 ; 8BD1
    INY                         ; 8BD3
    CMP #$10                    ; 8BD4
    BCC B1A4_8BDD               ; 8BD6
    CPX #$04                    ; 8BD8
    BEQ B1A4_8BDD               ; 8BDA
    DEY                         ; 8BDC
B1A4_8BDD:
    TYA                         ; 8BDD
    STA $0D65,X                 ; 8BDE
    LDY $94                     ; 8BE1
    LDA $0DB0                   ; 8BE3
    STA $0D59,X                 ; 8BE6
    DEC $9C                     ; 8BE9
    BMI B1A4_8BF0               ; 8BEB
    JMP B1A4_8B72               ; 8BED
B1A4_8BF0:
    LDX $96                     ; 8BF0
    LDY $97                     ; 8BF2
    RTS                         ; 8BF4
    .byte $8D,$AF,$0D,$C9,$00,$F0,$03,$4C,$12,$8B,$AD,$5D,$0D,$D0,$0C,$AD
    .byte $59,$0D,$F0,$07,$A2,$00,$A0,$00,$20,$1B,$8C,$60
B1A4_8C11:
    LDA #$30                    ; 8C11
    STA SQ1_VOL,X               ; 8C13
    JSR ApuWriteDelay           ; 8C16
    BNE B1A4_8C2D               ; 8C19
B1A4_8C1B:
    LDA $0D65,X                 ; 8C1B
    AND #$41                    ; 8C1E
    ORA $0DBB                   ; 8C20
    BNE B1A4_8C11               ; 8C23
    LDA $0DAD,X                 ; 8C25
    JSR B1A4_8D85               ; 8C28
    LDX #$00                    ; 8C2B
B1A4_8C2D:
    LDA $0DFB,X                 ; 8C2D
    STA SQ1_LO,Y                ; 8C30
    JSR ApuWriteDelay           ; 8C33
    LDA $0DA7,X                 ; 8C36
    ORA #$08                    ; 8C39
    STA SQ1_HI,Y                ; 8C3B
    JMP ApuWriteDelay           ; 8C3E
    .byte $AD,$BC,$0D,$F0,$11,$EE,$C2,$0D,$AD,$C2,$0D,$CD,$BC,$0D,$D0,$06
    .byte $A9,$00,$8D,$C2,$0D,$60,$AD,$52,$0D,$CD,$BB,$0D,$F0,$03,$20,$F5
    .byte $8B
UpdateSoundChannels:
; for the 6 channels with a priority set, UpdateSoundChannel
    LDX #$00                    ; 8C62
    LDY #$00                    ; 8C64
B1A4_8C66:
    STX $0DAA                   ; 8C66
    STY $0DAF                   ; 8C69
    LDA $0D59,X                 ; 8C6C
    BEQ B1A4_8C74               ; 8C6F
    JSR UpdateSoundChannel      ; 8C71
B1A4_8C74:
    INX                         ; 8C74
    CPX #$06                    ; 8C75
    BEQ B1A4_8C80               ; 8C77
    LDA B1A4_98CD,X             ; 8C79
    TAY                         ; 8C7C
    JMP B1A4_8C66               ; 8C7D
B1A4_8C80:
    RTS                         ; 8C80
UpdateSoundChannel:
; counts down note length $0D53,X; at 0 reads the channel stream ($0D77/$0D7D), else runs the envelope
    JSR B1A4_980B               ; 8C81
    LDA $0DBB                   ; 8C84
    BEQ B1A4_8C90               ; 8C87
    .byte $BD,$59,$0D,$C9,$27,$D0,$F0
B1A4_8C90:
    DEC $0D53,X                 ; 8C90
    BNE B1A4_8CA7               ; 8C93
    LDY #$00                    ; 8C95
    LDA $0D77,X                 ; 8C97
    STA $92                     ; 8C9A
    LDA $0D7D,X                 ; 8C9C
    STA $93                     ; 8C9F
    LDA $0D65,X                 ; 8CA1
    JMP B1A4_8FA5               ; 8CA4
B1A4_8CA7:
    CPX #$02                    ; 8CA7
    BEQ B1A4_8D1C               ; 8CA9
    BCS B1A4_8C80               ; 8CAB
    LDA $0D65,X                 ; 8CAD
    AND #$41                    ; 8CB0
    BNE B1A4_8C80               ; 8CB2
    LDA $0E0D,X                 ; 8CB4
    BMI B1A4_8CDD               ; 8CB7
    .byte $BD,$5F,$0D,$85,$94,$BD,$0D,$0E,$29,$10,$F0,$05,$A5,$94,$0A,$85
    .byte $94,$BD,$53,$0D,$38,$E5,$94,$F0,$3A,$B0,$F9,$BD,$65,$0D,$29,$06
    .byte $C9,$06,$F0,$0F
B1A4_8CDD:
    LDA $0DC4,X                 ; 8CDD
    AND #$10                    ; 8CE0
    BEQ B1A4_8CEC               ; 8CE2
    .byte $DE,$FF,$0D,$D0,$03,$FE,$FF,$0D
B1A4_8CEC:
    DEC $0DEB,X                 ; 8CEC
    BNE B1A4_8D0B               ; 8CEF
    INC $0DEB,X                 ; 8CF1
    JSR B1A4_8E0F               ; 8CF4
    LDA $0D65,X                 ; 8CF7
    AND #$06                    ; 8CFA
    TAY                         ; 8CFC
    LDA B1A4_98D3,Y             ; 8CFD
    STA $94                     ; 8D00
    INY                         ; 8D02
    LDA B1A4_98D3,Y             ; 8D03
    STA $95                     ; 8D06
    JMP ($0094)                 ; 8D08
B1A4_8D0B:
    RTS                         ; 8D0B
    .byte $BD,$E3,$0D,$85,$9E,$BD,$E6,$0D,$85,$9F,$20,$31,$93,$4C,$D4,$8C
B1A4_8D1C:
    INC $0DB6                   ; 8D1C
    LDA $0DB6                   ; 8D1F
    AND #$40                    ; 8D22
    BNE B1A4_8D47               ; 8D24
    LDA $0DB6                   ; 8D26
    AND #$0F                    ; 8D29
    BNE B1A4_8D47               ; 8D2B
    LDA $0DB3,X                 ; 8D2D
    BEQ B1A4_8D47               ; 8D30
    CMP #$80                    ; 8D32
    BCS B1A4_8D47               ; 8D34
    LDA $0DDB                   ; 8D36
    SEC                         ; 8D39
    SBC #$40                    ; 8D3A
    BCC B1A4_8D47               ; 8D3C
    .byte $8D,$DB,$0D,$8D,$08,$40,$20,$AA,$97
B1A4_8D47:
    RTS                         ; 8D47
B1A4_8D48:
    LDA $0DE9,X                 ; 8D48
    ASL A                       ; 8D4B
    TAY                         ; 8D4C
    LDA B1A4_994B,Y             ; 8D4D
    STA $94                     ; 8D50
    INY                         ; 8D52
    LDA B1A4_994B,Y             ; 8D53
    STA $95                     ; 8D56
B1A4_8D58:
    LDA $0DED,X                 ; 8D58
    TAY                         ; 8D5B
    LDA ($94),Y                 ; 8D5C
    CMP #$FB                    ; 8D5E
    BCS B1A4_8DBD               ; 8D60
    CMP #$10                    ; 8D62
    BCC B1A4_8D6D               ; 8D64
    LSR A                       ; 8D66
    LSR A                       ; 8D67
    LSR A                       ; 8D68
    LSR A                       ; 8D69
    STA $0DEB,X                 ; 8D6A
B1A4_8D6D:
    INC $0DED,X                 ; 8D6D
    LDA ($94),Y                 ; 8D70
    AND #$0F                    ; 8D72
    BEQ B1A4_8D82               ; 8D74
    SEC                         ; 8D76
    SBC $0E11,X                 ; 8D77
    BCC B1A4_8D80               ; 8D7A
    BEQ B1A4_8D80               ; 8D7C
    BNE B1A4_8D82               ; 8D7E
B1A4_8D80:
    .byte $A9,$01
B1A4_8D82:
    STA $0DAD,X                 ; 8D82
B1A4_8D85:
    ORA $0DAD,X                 ; 8D85
    BEQ B1A4_8D92               ; 8D88
    SEC                         ; 8D8A
    SBC $0DBF,X                 ; 8D8B
    BCC B1A4_8DAF               ; 8D8E
    BEQ B1A4_8DAF               ; 8D90
B1A4_8D92:
    STA $94                     ; 8D92
    LDA $0DC4,X                 ; 8D94
    AND #$20                    ; 8D97
    BNE B1A4_8DB3               ; 8D99
    LDA $94                     ; 8D9B
    ORA $0DB9,X                 ; 8D9D
B1A4_8DA0:
    JSR GetChannelRegOffset     ; 8DA0
    BCS B1A4_8DAB               ; 8DA3
    STA SQ1_VOL,X               ; 8DA5
    JSR ApuWriteDelay           ; 8DA8
B1A4_8DAB:
    LDX $0DAA                   ; 8DAB
    RTS                         ; 8DAE
B1A4_8DAF:
    LDA #$01                    ; 8DAF
    BNE B1A4_8D92               ; 8DB1
B1A4_8DB3:
    LDA $0E0B,X                 ; 8DB3
    AND #$F0                    ; 8DB6
    ORA $94                     ; 8DB8
    JMP B1A4_8DA0               ; 8DBA
B1A4_8DBD:
    CMP #$FE                    ; 8DBD
    BEQ B1A4_8DCF               ; 8DBF
    BCS B1A4_8E42               ; 8DC1
    .byte $FE,$ED,$0D,$BD,$ED,$0D,$9D,$F1,$0D,$4C,$58,$8D
B1A4_8DCF:
    INY                         ; 8DCF
    INC $0DEF,X                 ; 8DD0
    LDA ($94),Y                 ; 8DD3
    CMP $0DEF,X                 ; 8DD5
    BNE B1A4_8DEB               ; 8DD8
    LDA #$00                    ; 8DDA
    STA $0DEF,X                 ; 8DDC
    STA $0DF1,X                 ; 8DDF
    INC $0DED,X                 ; 8DE2
    INC $0DED,X                 ; 8DE5
    JMP B1A4_8D58               ; 8DE8
B1A4_8DEB:
    LDA $0DF1,X                 ; 8DEB
    STA $0DED,X                 ; 8DEE
    JMP B1A4_8D58               ; 8DF1
    .byte $DE,$ED,$0D,$30,$49,$DE,$AD,$0D,$30,$06,$BD,$AD,$0D,$4C,$82,$8D
    .byte $FE,$AD,$0D,$60
    LDA $0D65,X                 ; 8E08
    AND #$02                    ; 8E0B
    BNE B1A4_8E59               ; 8E0D
B1A4_8E0F:
    LDA $0D65,X                 ; 8E0F
    AND #$06                    ; 8E12
    CMP #$06                    ; 8E14
    BEQ B1A4_8E4C               ; 8E16
    LDA $0D53,X                 ; 8E18
    CMP $0DF3,X                 ; 8E1B
    BCS B1A4_8E4C               ; 8E1E
    LDA $0D65,X                 ; 8E20
    ORA #$06                    ; 8E23
    STA $0D65,X                 ; 8E25
    LDA $0E0B,X                 ; 8E28
    AND #$0C                    ; 8E2B
    BNE B1A4_8E4D               ; 8E2D
    JMP B1A4_8E32               ; 8E2F
B1A4_8E32:
    LDA $0E0B,X                 ; 8E32
    AND #$02                    ; 8E35
    BEQ B1A4_8E41               ; 8E37
    .byte $BD,$C4,$0D,$09,$20,$9D,$C4,$0D
B1A4_8E41:
    RTS                         ; 8E41
B1A4_8E42:
    LDA $0D65,X                 ; 8E42
    ORA #$04                    ; 8E45
    AND #$FD                    ; 8E47
    STA $0D65,X                 ; 8E49
B1A4_8E4C:
    RTS                         ; 8E4C
B1A4_8E4D:
    LSR A                       ; 8E4D
    LSR A                       ; 8E4E
    STA $94                     ; 8E4F
    JSR B1A4_8E32               ; 8E51
    LDA $94                     ; 8E54
    JMP B1A4_8D82               ; 8E56
B1A4_8E59:
    LDA $0E0D,X                 ; 8E59
    BMI B1A4_8E88               ; 8E5C
    .byte $84,$94,$BD,$0D,$0E,$29,$0F,$85,$96,$BD,$0F,$0E,$38,$E9,$01,$29
    .byte $03,$38,$E5,$96,$29,$03,$E0,$01,$D0,$02,$09,$04,$A8,$B9,$13,$0E
    .byte $85,$9E,$B9,$1B,$0E,$85,$9F,$20,$04,$93
B1A4_8E88:
    LDA $0E0B,X                 ; 8E88
    AND #$0C                    ; 8E8B
    BNE B1A4_8E4C               ; 8E8D
    LDA $0DE9,X                 ; 8E8F
    BMI B1A4_8EB9               ; 8E92
    LDA $0DED,X                 ; 8E94
    BMI B1A4_8EB9               ; 8E97
    DEC $0DF9,X                 ; 8E99
    BEQ B1A4_8EA1               ; 8E9C
    JMP B1A4_8D48               ; 8E9E
B1A4_8EA1:
    INC $0E11,X                 ; 8EA1
    LDA $0E11,X                 ; 8EA4
    CMP #$10                    ; 8EA7
    BCC B1A4_8EB0               ; 8EA9
    .byte $A9,$0F,$9D,$11,$0E
B1A4_8EB0:
    LDA $0DF7,X                 ; 8EB0
    STA $0DF9,X                 ; 8EB3
    JMP B1A4_8D48               ; 8EB6
B1A4_8EB9:
    DEC $0DF9,X                 ; 8EB9
    BNE B1A4_8E4C               ; 8EBC
    LDA $0DF7,X                 ; 8EBE
    STA $0DF9,X                 ; 8EC1
    DEC $0DAD,X                 ; 8EC4
    BMI B1A4_8ED2               ; 8EC7
    LDA #$01                    ; 8EC9
    CMP $0DAD,X                 ; 8ECB
    BEQ B1A4_8ED2               ; 8ECE
    BCS B1A4_8ED8               ; 8ED0
B1A4_8ED2:
    LDA $0DAD,X                 ; 8ED2
    JMP B1A4_8D85               ; 8ED5
B1A4_8ED8:
    INC $0DAD,X                 ; 8ED8
    RTS                         ; 8EDB
    .byte $BD,$03,$0E,$0A,$A8,$B9,$4B,$99,$85,$94,$C8,$B9,$4B,$99,$85,$95
    .byte $BD,$05,$0E,$A8,$B1,$94,$C9,$FB,$B0,$72,$C9,$10,$90,$07,$4A,$4A
    .byte $4A,$4A,$9D,$FF,$0D,$FE,$05,$0E,$B1,$94,$29,$0F,$85,$94,$C9,$08
    .byte $B0,$07,$20,$23,$8F,$20,$38,$8F,$60,$A9,$10,$38,$E5,$94,$85,$94
    .byte $20,$23,$8F,$20,$4E,$8F,$60,$BD,$01,$0E,$AA,$A5,$94,$CA,$F0,$06
    .byte $18,$65,$94,$4C,$29,$8F,$AE,$AA,$0D,$85,$94,$60,$18,$7D,$E3,$0D
    .byte $85,$9E,$90,$08,$BD,$E6,$0D,$85,$9F,$E6,$9F,$60,$BD,$E6,$0D,$85
    .byte $9F,$60,$BD,$E3,$0D,$38,$E5,$94,$B0,$0A,$85,$9E,$BD,$E6,$0D,$85
    .byte $9F,$C6,$9F,$60,$85,$9E,$BD,$E6,$0D,$85,$9F,$60,$C9,$FE,$F0,$0E
    .byte $B0,$31,$FE,$05,$0E,$BD,$05,$0E,$9D,$07,$0E,$4C,$DC,$8E,$C8,$FE
    .byte $09,$0E,$B1,$94,$DD,$09,$0E,$D0,$11,$A9,$00,$9D,$09,$0E,$9D,$07
    .byte $0E,$FE,$05,$0E,$FE,$05,$0E,$4C,$DC,$8E,$BD,$07,$0E,$9D,$05,$0E
    .byte $4C,$DC,$8E,$A9,$FF,$9D,$FF,$0D,$60
B1A4_8FA5:
    LSR A                       ; 8FA5
    BCC B1A4_8FAB               ; 8FA6
    JMP B1A4_9097               ; 8FA8
B1A4_8FAB:
    LDA $0DAA                   ; 8FAB
    CMP #$03                    ; 8FAE
    BEQ B1A4_8FD8               ; 8FB0
    LDA ($92),Y                 ; 8FB2
    AND #$F0                    ; 8FB4
    CMP #$C0                    ; 8FB6
    BCS B1A4_8FBD               ; 8FB8
    JMP B1A4_922B               ; 8FBA
B1A4_8FBD:
    AND #$30                    ; 8FBD
    LSR A                       ; 8FBF
    LSR A                       ; 8FC0
    LSR A                       ; 8FC1
    TAX                         ; 8FC2
    LDA B1A4_98E7,X             ; 8FC3
    STA $94                     ; 8FC6
    INX                         ; 8FC8
    LDA B1A4_98E7,X             ; 8FC9
    STA $95                     ; 8FCC
    LDX $0DAA                   ; 8FCE
    LDA ($92),Y                 ; 8FD1
    AND #$0F                    ; 8FD3
    JMP ($0094)                 ; 8FD5
B1A4_8FD8:
    LDA ($92),Y                 ; 8FD8
    AND #$F0                    ; 8FDA
    CMP #$F0                    ; 8FDC
    BNE B1A4_8FEE               ; 8FDE
    LDA ($92),Y                 ; 8FE0
    AND #$0F                    ; 8FE2
    CMP #$0B                    ; 8FE4
    BCS B1A4_8FEB               ; 8FE6
    JMP SetNoteLengthFromStream ; 8FE8
B1A4_8FEB:
    JMP B1A4_9693               ; 8FEB
B1A4_8FEE:
    CMP #$E0                    ; 8FEE
    BEQ B1A4_9034               ; 8FF0
    CMP #$D0                    ; 8FF2
    BEQ B1A4_8FF9               ; 8FF4
    JMP SetNoteLengthFromStream ; 8FF6
B1A4_8FF9:
    LDA ($92),Y                 ; 8FF9
    AND #$0F                    ; 8FFB
    STA $0D5F,X                 ; 8FFD
    .byte $BD,$65,$0D,$29,$7F,$9D,$65,$0D,$C8,$4C,$D8,$8F
B1A4_900C:
    LDA ($92),Y                 ; 900C
    LSR A                       ; 900E
    LSR A                       ; 900F
    LSR A                       ; 9010
    LSR A                       ; 9011
    CMP #$0F                    ; 9012
    BNE B1A4_901C               ; 9014
    LDA #$0F                    ; 9016
    STA SND_CHN                 ; 9018
    RTS                         ; 901B
B1A4_901C:
    CMP #$0C                    ; 901C
    BNE B1A4_9021               ; 901E
    RTS                         ; 9020
B1A4_9021:
    TAX                         ; 9021
    LDA $0D68                   ; 9022
    BMI B1A4_905F               ; 9025
    LDA B1A4_98C1,X             ; 9027
    LDX $0DAA                   ; 902A
    .byte $C9,$37,$B0,$35,$4C,$F9,$97
B1A4_9034:
    LDA $0D65,X                 ; 9034
    ORA #$80                    ; 9037
    STA $0D65,X                 ; 9039
    LDA ($92),Y                 ; 903C
    AND #$0F                    ; 903E
    CMP #$04                    ; 9040
    BNE B1A4_904D               ; 9042
    LDA #$03                    ; 9044
    STA $0DD6                   ; 9046
B1A4_9049:
    INY                         ; 9049
    JMP B1A4_8FD8               ; 904A
B1A4_904D:
    CMP #$03                    ; 904D
    BNE B1A4_9056               ; 904F
    LDA #$0F                    ; 9051
    STA $0DD6                   ; 9053
B1A4_9056:
    BNE B1A4_9049               ; 9056
    LDA #$1B                    ; 9058
    STA $0DD6                   ; 905A
    BNE B1A4_9049               ; 905D
B1A4_905F:
    TXA                         ; 905F
    CLC                         ; 9060
    ADC $0DD6                   ; 9061
    BNE B1A4_906F               ; 9064
    SEC                         ; 9066
    SBC #$35                    ; 9067
    STA $0DB0                   ; 9069
    LDA $0DB0                   ; 906C
B1A4_906F:
    ASL A                       ; 906F
    ASL A                       ; 9070
    TAX                         ; 9071
    LDA #$0F                    ; 9072
    STA SND_CHN                 ; 9074
    LDA B1A4_9B15,X             ; 9077
    STA DMC_FREQ                ; 907A
    LDA B1A4_9B16,X             ; 907D
    STA DMC_RAW                 ; 9080
    LDA B1A4_9B17,X             ; 9083
    STA DMC_START               ; 9086
    LDA B1A4_9B18,X             ; 9089
    STA DMC_LEN                 ; 908C
    LDA #$1F                    ; 908F
    STA SND_CHN                 ; 9091
    LDX #$03                    ; 9094
    RTS                         ; 9096
B1A4_9097:
    LDA ($92),Y                 ; 9097
    CMP #$E6                    ; 9099
    BCS B1A4_90A0               ; 909B
    JMP B1A4_90B5               ; 909D
B1A4_90A0:
    CMP #$F0                    ; 90A0
    BCC B1A4_90B1               ; 90A2
    AND #$0F                    ; 90A4
    CMP #$0B                    ; 90A6
    BCC B1A4_90AD               ; 90A8
    JMP B1A4_9693               ; 90AA
B1A4_90AD:
    LDA ($92),Y                 ; 90AD
    BNE B1A4_90B5               ; 90AF
B1A4_90B1:
    CPX #$05                    ; 90B1
    BEQ B1A4_90B5               ; 90B3
B1A4_90B5:
    AND #$F0                    ; 90B5
    CMP #$00                    ; 90B7
    BNE B1A4_912E               ; 90B9
    LDA ($92),Y                 ; 90BB
    AND #$0F                    ; 90BD
    BNE B1A4_90C4               ; 90BF
    JMP B1A4_912E               ; 90C1
B1A4_90C4:
    STA $0D5F,X                 ; 90C4
    LDA $0D65,X                 ; 90C7
    AND #$F9                    ; 90CA
    STA $0D65,X                 ; 90CC
    INY                         ; 90CF
    LDA ($92),Y                 ; 90D0
    CPX #$02                    ; 90D2
    BEQ B1A4_911C               ; 90D4
    CPX #$05                    ; 90D6
    BNE B1A4_90E2               ; 90D8
    LDA #$30                    ; 90DA
    STA $0DB9,X                 ; 90DC
    JMP B1A4_9126               ; 90DF
B1A4_90E2:
    STA $0DB9,X                 ; 90E2
    INY                         ; 90E5
    LDA ($92),Y                 ; 90E6
    CMP #$88                    ; 90E8
    BEQ B1A4_910F               ; 90EA
    LDA $0D65,X                 ; 90EC
    ORA #$80                    ; 90EF
    STA $0D65,X                 ; 90F1
    LDA ($92),Y                 ; 90F4
B1A4_90F6:
    CPX #$04                    ; 90F6
    BNE B1A4_90FD               ; 90F8
    STA $0DCC                   ; 90FA
B1A4_90FD:
    JSR GetChannelRegOffset     ; 90FD
    BCS B1A4_9108               ; 9100
    STA SQ1_SWEEP,X             ; 9102
    JSR ApuWriteDelay           ; 9105
B1A4_9108:
    LDX $0DAA                   ; 9108
    INY                         ; 910B
B1A4_910C:
    JMP B1A4_9097               ; 910C
B1A4_910F:
    LDA $0D65,X                 ; 910F
    AND #$7F                    ; 9112
    STA $0D65,X                 ; 9114
    LDA #$7F                    ; 9117
    JMP B1A4_90F6               ; 9119
B1A4_911C:
    STA TRI_LINEAR              ; 911C
    JSR ApuWriteDelay           ; 911F
    INY                         ; 9122
    JMP B1A4_9097               ; 9123
B1A4_9126:
    CMP #$00                    ; 9126
    BNE B1A4_910C               ; 9128
    .byte $C8,$4C,$97,$90
B1A4_912E:
    CPX #$05                    ; 912E
    BNE B1A4_9139               ; 9130
    LDA ($92),Y                 ; 9132
    CMP #$10                    ; 9134
    BNE B1A4_9139               ; 9136
    INY                         ; 9138
B1A4_9139:
    LDA $0D5F,X                 ; 9139
    STA $0D53,X                 ; 913C
    LDA ($92),Y                 ; 913F
    CPX #$02                    ; 9141
    BEQ B1A4_9168               ; 9143
    LSR A                       ; 9145
    LSR A                       ; 9146
    LSR A                       ; 9147
    LSR A                       ; 9148
    STA $0DB3,X                 ; 9149
    CPX #$05                    ; 914C
    BEQ B1A4_915A               ; 914E
    LDA $0DB9,X                 ; 9150
    AND #$10                    ; 9153
    BEQ B1A4_9184               ; 9155
    LDA $0DB3,X                 ; 9157
B1A4_915A:
    ORA $0DB9,X                 ; 915A
B1A4_915D:
    JSR GetChannelRegOffset     ; 915D
    BCS B1A4_9168               ; 9160
    STA SQ1_VOL,X               ; 9162
    JSR ApuWriteDelay           ; 9165
B1A4_9168:
    LDX $0DAA                   ; 9168
    LDA ($92),Y                 ; 916B
    AND #$0F                    ; 916D
    CPX #$05                    ; 916F
    BEQ B1A4_917C               ; 9171
    STA $9F                     ; 9173
    LDA ($92),Y                 ; 9175
    BEQ B1A4_917C               ; 9177
    INY                         ; 9179
    LDA ($92),Y                 ; 917A
B1A4_917C:
    STA $9E                     ; 917C
    JSR B1A4_92D3               ; 917E
    JMP SaveChannelStreamPos    ; 9181
B1A4_9184:
    LDA $0DB9,X                 ; 9184
    JMP B1A4_915D               ; 9187
B1A4_918A:
    LDA ($92),Y                 ; 918A
    AND #$0F                    ; 918C
    TAX                         ; 918E
    INX                         ; 918F
    LDA #$00                    ; 9190
    STA $0DB6                   ; 9192
    LDA $0DB5                   ; 9195
    STA $94                     ; 9198
    BEQ B1A4_91B3               ; 919A
    CMP #$80                    ; 919C
    BCS B1A4_91CA               ; 919E
    INC $94                     ; 91A0
    LDA $94                     ; 91A2
B1A4_91A4:
    DEX                         ; 91A4
    BEQ B1A4_91AF               ; 91A5
    CLC                         ; 91A7
    ADC $94                     ; 91A8
    BCS B1A4_91B3               ; 91AA
    JMP B1A4_91A4               ; 91AC
B1A4_91AF:
    CMP #$80                    ; 91AF
    BCC B1A4_91B5               ; 91B1
B1A4_91B3:
    .byte $A9,$90
B1A4_91B5:
    STA TRI_LINEAR              ; 91B5
    JSR ApuWriteDelay           ; 91B8
    STA $0DDB                   ; 91BB
    LDX $0DAA                   ; 91BE
    LDA $0DC4,X                 ; 91C1
    BPL B1A4_91C7               ; 91C4
    .byte $60
B1A4_91C7:
    JMP B1A4_9268               ; 91C7
B1A4_91CA:
    SEC                         ; 91CA
    SBC #$80                    ; 91CB
    JMP B1A4_91B5               ; 91CD
B1A4_91D0:
    LDA #$01                    ; 91D0
    STA $0DEB,X                 ; 91D2
    LDA $0DB3,X                 ; 91D5
    JSR B1A4_8D82               ; 91D8
    LDA $0DE9,X                 ; 91DB
    AND #$0F                    ; 91DE
    STA $0DED,X                 ; 91E0
    LDA $0D65,X                 ; 91E3
    AND #$BB                    ; 91E6
    ORA #$02                    ; 91E8
    STA $0D65,X                 ; 91EA
    LDA $0DC4,X                 ; 91ED
    AND #$DF                    ; 91F0
    STA $0DC4,X                 ; 91F2
    JMP B1A4_9268               ; 91F5
B1A4_91F8:
    LDA $0DC4,X                 ; 91F8
    AND #$DF                    ; 91FB
    STA $0DC4,X                 ; 91FD
    LDA $0E0B,X                 ; 9200
    LSR A                       ; 9203
    BCC B1A4_920E               ; 9204
    .byte $BD,$C4,$0D,$09,$20,$9D,$C4,$0D
B1A4_920E:
    RTS                         ; 920E
B1A4_920F:
    AND #$7F                    ; 920F
    STA $96                     ; 9211
    TXA                         ; 9213
    SEC                         ; 9214
    SBC $96                     ; 9215
    BCS B1A4_9281               ; 9217
    SEC                         ; 9219
    SBC #$E8                    ; 921A
    TAX                         ; 921C
    LDA B1A4_98EF,X             ; 921D
    STA $9E                     ; 9220
    INX                         ; 9222
    LDA B1A4_98EF,X             ; 9223
    STA $9F                     ; 9226
    JMP B1A4_928D               ; 9228
B1A4_922B:
    JSR SetNoteLengthFromStream ; 922B
    CPX #$02                    ; 922E
    BNE B1A4_9235               ; 9230
    JMP B1A4_918A               ; 9232
B1A4_9235:
    JSR B1A4_91F8               ; 9235
    LDA $0DE9,X                 ; 9238
    BMI B1A4_91D0               ; 923B
    LDA #$00                    ; 923D
    STA $0E11,X                 ; 923F
    STA $0DED,X                 ; 9242
    STA $0DF1,X                 ; 9245
    STA $0DEF,X                 ; 9248
    STA $0DEB,X                 ; 924B
    INC $0DEB,X                 ; 924E
    STY $96                     ; 9251
    JSR B1A4_8D48               ; 9253
    LDY $96                     ; 9256
    LDA $0D65,X                 ; 9258
    AND #$B9                    ; 925B
    STA $0D65,X                 ; 925D
    LDA $0DC4,X                 ; 9260
    AND #$DF                    ; 9263
    STA $0DC4,X                 ; 9265
B1A4_9268:
    LDA ($92),Y                 ; 9268
    AND #$F0                    ; 926A
    LSR A                       ; 926C
    LSR A                       ; 926D
    LSR A                       ; 926E
    TAX                         ; 926F
    TYA                         ; 9270
    PHA                         ; 9271
    LDY $0DAA                   ; 9272
    LDA $0DE0,Y                 ; 9275
    BEQ B1A4_9282               ; 9278
    BMI B1A4_920F               ; 927A
    TXA                         ; 927C
    CLC                         ; 927D
    ADC $0DE0,Y                 ; 927E
B1A4_9281:
    TAX                         ; 9281
B1A4_9282:
    LDA B1A4_9907,X             ; 9282
    STA $9E                     ; 9285
    INX                         ; 9287
    LDA B1A4_9907,X             ; 9288
    STA $9F                     ; 928B
B1A4_928D:
    PLA                         ; 928D
    TAY                         ; 928E
    LDX $0DAA                   ; 928F
    LDA $0DDD,X                 ; 9292
    TAX                         ; 9295
B1A4_9296:
    CPX #$05                    ; 9296
    BEQ B1A4_92A1               ; 9298
    LSR $9F                     ; 929A
    ROR $9E                     ; 929C
    INX                         ; 929E
    BNE B1A4_9296               ; 929F
B1A4_92A1:
    LDX $0DAA                   ; 92A1
    LDA $9E                     ; 92A4
    STA $0DE3,X                 ; 92A6
    LDA $9F                     ; 92A9
    STA $0DE6,X                 ; 92AB
    CPX #$02                    ; 92AE
    BEQ B1A4_92CD               ; 92B0
    LDA $0E0D,X                 ; 92B2
    BMI B1A4_92BA               ; 92B5
    .byte $20,$31,$93
B1A4_92BA:
    LDA $0DC4,X                 ; 92BA
    AND #$10                    ; 92BD
    BEQ B1A4_92CD               ; 92BF
    .byte $BD,$FD,$0D,$D0,$07,$98,$48,$20,$DC,$8E,$68,$A8
B1A4_92CD:
    JSR B1A4_92D3               ; 92CD
    JMP SaveChannelStreamPos    ; 92D0
B1A4_92D3:
    CPX #$05                    ; 92D3
    BEQ B1A4_9304               ; 92D5
    JSR B1A4_9377               ; 92D7
    CPX #$02                    ; 92DA
    BEQ B1A4_9304               ; 92DC
    LDA $0DC4,X                 ; 92DE
    AND #$10                    ; 92E1
    BEQ B1A4_92ED               ; 92E3
    .byte $BD,$FF,$0D,$C9,$FF,$D0,$01,$60
B1A4_92ED:
    LDA $9F                     ; 92ED
    CMP $0DA7,X                 ; 92EF
    BNE B1A4_9306               ; 92F2
    LDA $0D65,X                 ; 92F4
    AND #$81                    ; 92F7
    CMP #$81                    ; 92F9
    BEQ B1A4_9304               ; 92FB
    LDA $0DB9,X                 ; 92FD
    AND #$10                    ; 9300
    BNE B1A4_9316               ; 9302
B1A4_9304:
    LDA $9F                     ; 9304
B1A4_9306:
    STA $0DA7,X                 ; 9306
    ORA #$08                    ; 9309
    JSR GetChannelRegOffset     ; 930B
    BCS B1A4_9316               ; 930E
    STA SQ1_HI,X                ; 9310
    JSR ApuWriteDelay           ; 9313
B1A4_9316:
    LDA $9E                     ; 9316
    LDX $0DAA                   ; 9318
    CPX #$02                    ; 931B
    BCS B1A4_9322               ; 931D
    STA $0DFB,X                 ; 931F
B1A4_9322:
    JSR GetChannelRegOffset     ; 9322
    BCS B1A4_932D               ; 9325
    STA SQ1_LO,X                ; 9327
    JSR ApuWriteDelay           ; 932A
B1A4_932D:
    LDX $0DAA                   ; 932D
    RTS                         ; 9330
    .byte $84,$94,$BD,$0F,$0E,$E0,$01,$D0,$02,$09,$04,$A8,$A5,$9F,$99,$1B
    .byte $0E,$A5,$9E,$99,$13,$0E,$BD,$0D,$0E,$29,$40,$F0,$1B,$BD,$0D,$0E
    .byte $29,$BF,$9D,$0D,$0E,$A9,$03,$85,$96,$C8,$A5,$9F,$99,$1B,$0E,$A5
    .byte $9E,$99,$13,$0E,$C6,$96,$D0,$F1,$A4,$94,$FE,$0F,$0E,$BD,$0F,$0E
    .byte $29,$03,$9D,$0F,$0E,$60
B1A4_9377:
    LDA $0DD8,X                 ; 9377
    STA $94                     ; 937A
    BEQ B1A4_938F               ; 937C
    .byte $10,$10,$29,$7F,$85,$94,$A5,$9E,$18,$65,$94,$85,$9E,$90,$02,$E6
    .byte $9F
B1A4_938F:
    RTS                         ; 938F
    .byte $A5,$9E,$38,$E5,$94,$85,$9E,$B0,$02,$C6,$9F,$60
B1A4_939C:
    JSR SaveChannelStreamPos    ; 939C
    DEY                         ; 939F
    JMP B1A4_900C               ; 93A0
SetNoteLengthFromStream:
; low nibble of the stream byte times $0D5F,X -> note length $0D53,X
    LDA ($92),Y                 ; 93A3
    AND #$0F                    ; 93A5
B1A4_93A7:
    STA $94                     ; 93A7
    BEQ B1A4_93B8               ; 93A9
    LDA $0D5F,X                 ; 93AB
B1A4_93AE:
    CLC                         ; 93AE
    ADC $0D5F,X                 ; 93AF
    DEC $94                     ; 93B2
    BNE B1A4_93AE               ; 93B4
    BEQ B1A4_93BB               ; 93B6
B1A4_93B8:
    LDA $0D5F,X                 ; 93B8
B1A4_93BB:
    STA $0D53,X                 ; 93BB
    CPX #$02                    ; 93BE
    BCS B1A4_93DD               ; 93C0
    LDA $0DC4,X                 ; 93C2
    AND #$10                    ; 93C5
    BEQ B1A4_93DD               ; 93C7
    .byte $BD,$FD,$0D,$9D,$FF,$0D,$FE,$FF,$0D,$A9,$00,$9D,$05,$0E,$9D,$09
    .byte $0E,$9D,$07,$0E
B1A4_93DD:
    CPX #$02                    ; 93DD
    BEQ B1A4_93F3               ; 93DF
    CPX #$03                    ; 93E1
    BEQ B1A4_939C               ; 93E3
    LDA $0DF5,X                 ; 93E5
    JSR B1A4_93F4               ; 93E8
    STA $0DF3,X                 ; 93EB
    LDA #$01                    ; 93EE
    STA $0DF9,X                 ; 93F0
B1A4_93F3:
    RTS                         ; 93F3
B1A4_93F4:
    AND #$0F                    ; 93F4
    STA $94                     ; 93F6
    LDA #$00                    ; 93F8
    STA $96                     ; 93FA
    STA $97                     ; 93FC
B1A4_93FE:
    DEC $94                     ; 93FE
    BMI B1A4_9410               ; 9400
    CLC                         ; 9402
    LDA $0D53,X                 ; 9403
    ADC $96                     ; 9406
    STA $96                     ; 9408
    BCC B1A4_93FE               ; 940A
    .byte $E6,$97,$D0,$EE
B1A4_9410:
    ASL A                       ; 9410
    ROL $97                     ; 9411
    ASL A                       ; 9413
    ROL $97                     ; 9414
    ASL A                       ; 9416
    ROL $97                     ; 9417
    ASL A                       ; 9419
    ROL $97                     ; 941A
    LDA $97                     ; 941C
    RTS                         ; 941E
GetChannelRegOffset:
; X = channel -> APU register offset from a table; carry set for channel 0 while $0D5D is busy
    PHA                         ; 941F
    CPX #$00                    ; 9420
    BEQ B1A4_942B               ; 9422
B1A4_9424:
    CLC                         ; 9424
B1A4_9425:
    LDA B1A4_98CD,X             ; 9425
    TAX                         ; 9428
    PLA                         ; 9429
    RTS                         ; 942A
B1A4_942B:
    LDA $0D5D                   ; 942B
    BEQ B1A4_9424               ; 942E
    SEC                         ; 9430
    BNE B1A4_9425               ; 9431
    JSR B1A4_93A7               ; 9433
    LDA #$00                    ; 9436
    CPX #$02                    ; 9438
    BNE B1A4_9442               ; 943A
    JSR SilenceTriangle         ; 943C
    JMP B1A4_944F               ; 943F
B1A4_9442:
    LDA #$30                    ; 9442
    JSR GetChannelRegOffset     ; 9444
    BCS B1A4_944F               ; 9447
    STA SQ1_VOL,X               ; 9449
    JSR ApuWriteDelay           ; 944C
B1A4_944F:
    LDX $0DAA                   ; 944F
    LDA $0D65,X                 ; 9452
    ORA #$40                    ; 9455
    STA $0D65,X                 ; 9457
    JMP SaveChannelStreamPos    ; 945A
    STA $0D5F,X                 ; 945D
    INY                         ; 9460
    LDA ($92),Y                 ; 9461
    CPX #$02                    ; 9463
    BEQ B1A4_94BC               ; 9465
    AND #$F0                    ; 9467
    STA $0DB9,X                 ; 9469
    LDA ($92),Y                 ; 946C
    AND #$0F                    ; 946E
    STA $0DB3,X                 ; 9470
    INY                         ; 9473
    LDA ($92),Y                 ; 9474
    AND #$40                    ; 9476
    BNE B1A4_947F               ; 9478
    LDA ($92),Y                 ; 947A
    JMP B1A4_948B               ; 947C
B1A4_947F:
    LDA $0DC4,X                 ; 947F
    ORA #$80                    ; 9482
    STA $0DC4,X                 ; 9484
    LDA ($92),Y                 ; 9487
    AND #$BF                    ; 9489
B1A4_948B:
    STA $0DE9,X                 ; 948B
    BPL B1A4_9494               ; 948E
    .byte $A9,$00,$F0,$03
B1A4_9494:
    LDA $0DB3,X                 ; 9494
    STA $0DBF,X                 ; 9497
    INY                         ; 949A
    LDA ($92),Y                 ; 949B
    AND #$0F                    ; 949D
    STA $0DF5,X                 ; 949F
    LDA ($92),Y                 ; 94A2
    LSR A                       ; 94A4
    LSR A                       ; 94A5
    LSR A                       ; 94A6
    LSR A                       ; 94A7
    STA $0DF7,X                 ; 94A8
    LDA $0DF7,X                 ; 94AB
    BNE B1A4_94B5               ; 94AE
    .byte $A9,$01,$9D,$F7,$0D
B1A4_94B5:
    STA $0DF9,X                 ; 94B5
    INY                         ; 94B8
    JMP B1A4_8FAB               ; 94B9
B1A4_94BC:
    STA $0DB5                   ; 94BC
    INY                         ; 94BF
    JMP B1A4_8FAB               ; 94C0
    STA $94                     ; 94C3
    LDA $0DC4,X                 ; 94C5
    AND #$7F                    ; 94C8
    STA $0DC4,X                 ; 94CA
    LDA $94                     ; 94CD
    CMP #$06                    ; 94CF
    BCS B1A4_94DA               ; 94D1
    STA $0DDD,X                 ; 94D3
    INY                         ; 94D6
    JMP B1A4_8FAB               ; 94D7
B1A4_94DA:
    AND #$0F                    ; 94DA
    SEC                         ; 94DC
    SBC #$06                    ; 94DD
    ASL A                       ; 94DF
    TAX                         ; 94E0
    LDA B1A4_94F2,X             ; 94E1
    STA $94                     ; 94E4
    INX                         ; 94E6
    LDA B1A4_94F2,X             ; 94E7
    STA $95                     ; 94EA
    LDX $0DAA                   ; 94EC
    JMP ($0094)                 ; 94EF
B1A4_94F2:
    .byte $06,$95,$1D,$95,$2F,$95,$33,$95,$65,$95,$78,$95,$C8,$95,$F8,$95
    .byte $05,$96,$F8,$95,$C8,$B1,$92,$9D,$5F,$0D,$BD,$C4,$0D,$10,$08,$BD
    .byte $5F,$0D,$29,$0F,$9D,$5F,$0D,$C8,$4C,$AB,$8F,$C8,$B1,$92,$9D,$E9
    .byte $0D,$BD,$C4,$0D,$29,$7F,$9D,$C4,$0D,$C8,$4C,$AB,$8F,$C8,$4C,$9B
    .byte $94
    INY                         ; 9533
    LDA ($92),Y                 ; 9534
    BEQ B1A4_954D               ; 9536
    AND #$0F                    ; 9538
    BEQ B1A4_955D               ; 953A
    .byte $B1,$92,$9D,$0B,$0E,$BD,$C4,$0D,$09,$20,$9D,$C4,$0D
B1A4_9549:
    INY                         ; 9549
    JMP B1A4_8FAB               ; 954A
B1A4_954D:
    LDA $0DC4,X                 ; 954D
    AND #$DF                    ; 9550
    STA $0DC4,X                 ; 9552
    LDA #$00                    ; 9555
    STA $0E0B,X                 ; 9557
    JMP B1A4_9549               ; 955A
B1A4_955D:
    LDA ($92),Y                 ; 955D
    STA $0DB9,X                 ; 955F
    JMP B1A4_9549               ; 9562
    INY                         ; 9565
    LDA ($92),Y                 ; 9566
    BMI B1A4_9572               ; 9568
    ASL A                       ; 956A
B1A4_956B:
    STA $0DE0,X                 ; 956B
    INY                         ; 956E
    JMP B1A4_8FAB               ; 956F
B1A4_9572:
    ASL A                       ; 9572
    ORA #$80                    ; 9573
    JMP B1A4_956B               ; 9575
    .byte $C8,$B1,$92,$F0,$3F,$38,$E9,$50,$9D,$03,$0E,$BD,$C4,$0D,$09,$10
    .byte $9D,$C4,$0D,$C8,$B1,$92,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$94,$C6,$94,$F0,$0D,$BD,$5F,$0D,$18,$7D,$5F,$0D,$C6,$94,$D0
    .byte $F9,$F0,$03,$BD,$5F,$0D,$9D,$FD,$0D,$B1,$92,$29,$0F,$9D,$01,$0E
    .byte $C8,$4C,$AB,$8F,$BD,$C4,$0D,$29,$EF,$9D,$C4,$0D,$C8,$4C,$AB,$8F
    .byte $C8,$BD,$C4,$0D,$10,$08,$B1,$92,$29,$0F,$F0,$1D,$D0,$04,$B1,$92
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$0D,$0E
    .byte $A9,$00,$9D,$0F,$0E,$C8,$4C,$AB,$8F,$A9,$80,$9D,$0D,$0E,$D0,$F5
    .byte $C8,$B1,$92,$9D,$D8,$0D,$BD,$65,$0D,$C8,$4C,$AB,$8F,$C8,$B1,$92
    .byte $8D,$BC,$0D,$A9,$00,$8D,$C2,$0D,$C8,$4C,$AB,$8F
B1A4_9614:
    LDA $0D83,X                 ; 9614
    STA $0D77,X                 ; 9617
    LDA $0D89,X                 ; 961A
    STA $0D7D,X                 ; 961D
    JMP B1A4_9656               ; 9620
B1A4_9623:
    INY                         ; 9623
    LDA ($92),Y                 ; 9624
    CMP #$FF                    ; 9626
    BNE B1A4_964C               ; 9628
    INY                         ; 962A
    LDA ($92),Y                 ; 962B
    STA $0D77,X                 ; 962D
    STA $94                     ; 9630
    INY                         ; 9632
    LDA ($92),Y                 ; 9633
    STA $0D7D,X                 ; 9635
    STA $93                     ; 9638
    LDA $94                     ; 963A
    STA $92                     ; 963C
    LDY #$00                    ; 963E
B1A4_9640:
    LDA $0D65,X                 ; 9640
    LSR A                       ; 9643
    BCS B1A4_9649               ; 9644
    JMP B1A4_8FAB               ; 9646
B1A4_9649:
    JMP B1A4_9097               ; 9649
B1A4_964C:
    INC $0D6B,X                 ; 964C
    CMP $0D6B,X                 ; 964F
    BEQ B1A4_9664               ; 9652
    BCS B1A4_9614               ; 9654
B1A4_9656:
    LDY #$00                    ; 9656
    LDA $0D77,X                 ; 9658
    STA $92                     ; 965B
    LDA $0D7D,X                 ; 965D
    STA $93                     ; 9660
    BNE B1A4_9640               ; 9662
B1A4_9664:
    LDA #$00                    ; 9664
    STA $0D6B,X                 ; 9666
    LDA $0D65,X                 ; 9669
    AND #$F7                    ; 966C
    STA $0D65,X                 ; 966E
    INY                         ; 9671
    TYA                         ; 9672
    CLC                         ; 9673
    ADC $92                     ; 9674
    STA $92                     ; 9676
    LDA #$00                    ; 9678
    TAY                         ; 967A
    ADC $93                     ; 967B
    STA $93                     ; 967D
    LDA $0D65,X                 ; 967F
    LSR A                       ; 9682
    BCS B1A4_9688               ; 9683
    .byte $4C,$AB,$8F
B1A4_9688:
    LDA $0D65,X                 ; 9688
    AND #$FB                    ; 968B
    STA $0D65,X                 ; 968D
    JMP B1A4_9097               ; 9690
B1A4_9693:
    CMP #$0E                    ; 9693
    BEQ B1A4_9623               ; 9695
    BCC B1A4_969C               ; 9697
    JMP B1A4_9718               ; 9699
B1A4_969C:
    CMP #$0D                    ; 969C
    BEQ B1A4_96D9               ; 969E
    CMP #$0C                    ; 96A0
    BEQ B1A4_96CD               ; 96A2
    CMP #$0B                    ; 96A4
    BEQ B1A4_96B3               ; 96A6
    .byte $B1,$92,$29,$0F,$9D,$BF,$0D,$C8,$4C,$AB,$8F
B1A4_96B3:
    INY                         ; 96B3
    TYA                         ; 96B4
    CLC                         ; 96B5
    ADC $92                     ; 96B6
    STA $0D83,X                 ; 96B8
    LDA #$00                    ; 96BB
    ADC $93                     ; 96BD
    STA $0D89,X                 ; 96BF
    LDA $0D65,X                 ; 96C2
    ORA #$08                    ; 96C5
    STA $0D65,X                 ; 96C7
    JMP B1A4_8FA5               ; 96CA
B1A4_96CD:
    INY                         ; 96CD
    LDA $0D65,X                 ; 96CE
    AND #$DF                    ; 96D1
    STA $0D65,X                 ; 96D3
    JMP B1A4_8FA5               ; 96D6
B1A4_96D9:
    LDA $0D65,X                 ; 96D9
    AND #$20                    ; 96DC
    BEQ B1A4_96E3               ; 96DE
    JMP B1A4_9701               ; 96E0
B1A4_96E3:
    JSR ReadChannelStreamPtr    ; 96E3
    INY                         ; 96E6
    TYA                         ; 96E7
    CLC                         ; 96E8
    ADC $92                     ; 96E9
    STA $0D9B,X                 ; 96EB
    LDA #$00                    ; 96EE
    TAY                         ; 96F0
    ADC $93                     ; 96F1
    STA $0DA1,X                 ; 96F3
    LDA $0D65,X                 ; 96F6
    ORA #$20                    ; 96F9
    STA $0D65,X                 ; 96FB
    JMP B1A4_9656               ; 96FE
B1A4_9701:
    LDA $0D9B,X                 ; 9701
    STA $92                     ; 9704
    LDA $0DA1,X                 ; 9706
    STA $93                     ; 9709
    LDA $0D65,X                 ; 970B
    AND #$DF                    ; 970E
    STA $0D65,X                 ; 9710
    LDY #$00                    ; 9713
    JMP B1A4_8FA5               ; 9715
B1A4_9718:
    LDA $0D59,X                 ; 9718
    STA $96                     ; 971B
    LDA #$00                    ; 971D
    STA $0D59,X                 ; 971F
    TXA                         ; 9722
    ASL A                       ; 9723
    TAX                         ; 9724
    LDA B1A4_98DB,X             ; 9725
    STA $94                     ; 9728
    INX                         ; 972A
    LDA B1A4_98DB,X             ; 972B
    STA $95                     ; 972E
    LDX $0DAA                   ; 9730
    JMP ($0094)                 ; 9733
    LDA #$30                    ; 9736
    JSR GetChannelRegOffset     ; 9738
    BCS B1A4_9743               ; 973B
    STA SQ1_VOL,X               ; 973D
    JSR ApuWriteDelay           ; 9740
B1A4_9743:
    LDX $0DAA                   ; 9743
    RTS                         ; 9746
SilenceTriangle:
; $4015 = $0B, triangle linear 0, $4015 = $0F
    LDA #$0B                    ; 9747
    STA SND_CHN                 ; 9749
    LDA #$00                    ; 974C
    STA TRI_LINEAR              ; 974E
    LDA #$0F                    ; 9751
    STA SND_CHN                 ; 9753
    RTS                         ; 9756
    LDX $0DAF                   ; 9757
    LDA #$30                    ; 975A
    STA SQ1_VOL,X               ; 975C
    JSR ApuWriteDelay           ; 975F
    LDA #$7F                    ; 9762
    STA SQ1_SWEEP,X             ; 9764
    JSR ApuWriteDelay           ; 9767
    LDA $0D69                   ; 976A
    AND #$F9                    ; 976D
    STA $0D69                   ; 976F
    STX $0DDC                   ; 9772
    LDA $0D59,X                 ; 9775
    BEQ B1A4_9780               ; 9778
    LDY $0DAF                   ; 977A
    JSR B1A4_8C1B               ; 977D
B1A4_9780:
    LDX $0DAA                   ; 9780
    RTS                         ; 9783
    .byte $A9,$30,$8D,$0C,$40,$20,$AA,$97,$60
SaveChannelStreamPos:
; ($92)+Y+1 -> stream pointer $0D77/$0D7D,X
    INY                         ; 978D
    TYA                         ; 978E
    CLC                         ; 978F
    ADC $92                     ; 9790
    STA $0D77,X                 ; 9792
    LDA #$00                    ; 9795
    ADC $93                     ; 9797
    STA $0D7D,X                 ; 9799
    RTS                         ; 979C
ReadChannelStreamPtr:
; next two stream bytes -> stream pointer $0D77/$0D7D,X
    INY                         ; 979D
    LDA ($92),Y                 ; 979E
    STA $0D77,X                 ; 97A0
    INY                         ; 97A3
    LDA ($92),Y                 ; 97A4
    STA $0D7D,X                 ; 97A6
    RTS                         ; 97A9
ApuWriteDelay:
; ten NOPs and RTS, called after every APU register write
    NOP                         ; 97AA
    NOP                         ; 97AB
    NOP                         ; 97AC
    NOP                         ; 97AD
    NOP                         ; 97AE
    NOP                         ; 97AF
    NOP                         ; 97B0
    NOP                         ; 97B1
    NOP                         ; 97B2
    NOP                         ; 97B3
    RTS                         ; 97B4
UpdateSound:
; sound request $0E1F: $FF none, $FE stop all channels, else StartRequestedSound; then UpdateSoundChannels
    JSR B1A4_981A               ; 97B5
    LDA $0E1F                   ; 97B8
    CMP #$FF                    ; 97BB
    BEQ B1A4_97CB               ; 97BD
    CMP #$FE                    ; 97BF
    BEQ B1A4_97CF               ; 97C1
    JSR StartRequestedSound     ; 97C3
    LDA #$FF                    ; 97C6
    STA $0E1F                   ; 97C8
B1A4_97CB:
    JSR UpdateSoundChannels     ; 97CB
    RTS                         ; 97CE
B1A4_97CF:
    LDA #$00                    ; 97CF
    STA $0D59                   ; 97D1
    STA $0D5A                   ; 97D4
    STA $0D5B                   ; 97D7
    STA $0D5C                   ; 97DA
    STA $0D5D                   ; 97DD
    STA $0D5E                   ; 97E0
    JSR SilenceApu              ; 97E3
    JSR UpdateSoundChannels     ; 97E6
    LDA #$FF                    ; 97E9
    STA $0E1F                   ; 97EB
    RTS                         ; 97EE
StartRequestedSound:
; StartSound with the table entry for request $0E1F
    LDY $0E1F                   ; 97EF
    LDA B1A4_9BA2,Y             ; 97F2
    JSR StartSound              ; 97F5
    RTS                         ; 97F8
    .byte $8D,$1D,$0E,$A9,$3D,$20,$0B,$98,$AD,$1D,$0E,$20,$44,$8B,$A8,$A9
    .byte $07,$60
B1A4_980B:
    LDY #$31                    ; 980B
    CMP #$32                    ; 980D
    BEQ B1A4_9817               ; 980F
    CMP #$36                    ; 9811
    BEQ B1A4_9817               ; 9813
    LDY #$3D                    ; 9815
B1A4_9817:
    LDA #$07                    ; 9817
    RTS                         ; 9819
B1A4_981A:
    JSR B1A4_9821               ; 981A
    JSR UpdateIdleTimer         ; 981D
    RTS                         ; 9820
B1A4_9821:
    LDA $0FF0                   ; 9821
    EOR VT_412C                 ; 9824
    AND #$80                    ; 9827
    BEQ B1A4_9866               ; 9829
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$26,$AD
    .byte $F1,$0F,$C9,$08,$90,$1F,$AD,$F1,$0F,$CD,$F4,$0F,$B0,$03,$4C,$07
    .byte $E0,$A9,$04,$8D,$1C,$41,$A9,$00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE
    .byte $0F,$8D,$FF,$0F,$60,$A9,$00,$8D,$F1,$0F,$60
B1A4_9866:
    LDA $0FF0                   ; 9866
    BEQ B1A4_9875               ; 9869
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
B1A4_9875:
    RTS                         ; 9875
UpdateIdleTimer:
; unless $412C bit 7 is set, clears $0FF2/$0FF3 when a button is held, else counts it up and compares with $0FF7
    LDA VT_412C                 ; 9876
    AND #$80                    ; 9879
    BNE B1A4_98C0               ; 987B
    LDA PadHeld                 ; 987D
    BEQ B1A4_988A               ; 987F
    LDA #$00                    ; 9881
    STA $0FF2                   ; 9883
    STA $0FF3                   ; 9886
    RTS                         ; 9889
B1A4_988A:
    LDA $0FF2                   ; 988A
    CLC                         ; 988D
    ADC #$01                    ; 988E
    STA $0FF2                   ; 9890
    LDA $0FF3                   ; 9893
    ADC #$00                    ; 9896
    STA $0FF3                   ; 9898
    LDA $0FF3                   ; 989B
    CMP $0FF7                   ; 989E
    BCC B1A4_98C0               ; 98A1
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$13,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F
B1A4_98C0:
    RTS                         ; 98C0
B1A4_98C1:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1A4_98CD:
    .byte $00,$04,$08,$0C,$00,$0C
B1A4_98D3:
    .byte $48,$8D,$F4,$8D,$08,$8E,$59,$8E
B1A4_98DB:
    .byte $36,$97,$36,$97,$47,$97,$84,$97,$57,$97,$36,$97
B1A4_98E7:
    .byte $33,$94,$5D,$94,$C3,$94,$93,$96
B1A4_98EF:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1A4_9907:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$85,$9B,$00,$05,$85,$9B,$00,$05,$8B,$9B,$00,$05,$98,$9B
    .byte $00,$05,$98,$9B
B1A4_994B:
    .byte $AD,$99,$B3,$99,$B9,$99,$BF,$99,$C5,$99,$CC,$99,$D2,$99,$D8,$99
    .byte $DE,$99,$E5,$99,$E9,$99,$EF,$99,$F5,$99,$FF,$99,$05,$9A,$0B,$9A
    .byte $10,$9A,$17,$9A,$1E,$9A,$24,$9A,$29,$9A,$2F,$9A,$36,$9A,$3C,$9A
    .byte $43,$9A,$49,$9A,$52,$9A,$57,$9A,$5E,$9A,$64,$9A,$6B,$9A,$71,$9A
    .byte $77,$9A,$80,$9A,$88,$9A,$8E,$9A,$93,$9A,$99,$9A,$A0,$9A,$A7,$9A
    .byte $AD,$9A,$B4,$9A,$C3,$9A,$D2,$9A,$E1,$9A,$F0,$9A,$F5,$9A,$F6,$9A
    .byte $06,$9B,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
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
B1A4_9B15:
    .byte $0F
B1A4_9B16:
    .byte $00
B1A4_9B17:
    .byte $05
B1A4_9B18:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1A4_9BA2:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1A4_9BD2:
    .incbin "baserom.bin", $349BD2, $042E   ; 80% read by CPU
