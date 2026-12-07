; Wake the Baby -- bank $12C, file $258000-$259FFF, CPU $8000-$9FFF
; code 2546 bytes, CPU data 1254, graphics 0, untouched 4908
.segment "BANK_12C"

    .incbin "baserom.bin", $258000, $09AD   ; 21% read by CPU
StopAllChannels:
; clears the channel sound numbers $0507-$050C and $056A, then SilenceApu
    LDA #$00                    ; 89AD
    STX $F2                     ; 89AF
    TAX                         ; 89B1
B12C_89B2:
    STA $0507,X                 ; 89B2
    INX                         ; 89B5
    CPX #$06                    ; 89B6
    BCC B12C_89B2               ; 89B8
    STA $056A                   ; 89BA
    LDX $F2                     ; 89BD
SilenceApu:
; triangle off, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; 89BF
    STA SND_CHN                 ; 89C1
    LDA #$00                    ; 89C4
    STA TRI_LINEAR              ; 89C6
    LDA #$0F                    ; 89C9
    STA SND_CHN                 ; 89CB
    LDA #$30                    ; 89CE
    STA SQ1_VOL                 ; 89D0
    JSR ApuWriteDelay           ; 89D3
    STA SQ2_VOL                 ; 89D6
    JSR ApuWriteDelay           ; 89D9
    STA NOISE_VOL               ; 89DC
    JSR ApuWriteDelay           ; 89DF
    LDA #$7F                    ; 89E2
    JSR ApuWriteDelay           ; 89E4
    STA SQ1_SWEEP               ; 89E7
    JSR ApuWriteDelay           ; 89EA
    STA SQ2_SWEEP               ; 89ED
    RTS                         ; 89F0
StartSound:
; A = sound number ($055E); $37+ goes to the DMC sample path, $28+ stops all channels first; per-channel data pointers $0525/$052B from the sound's header, if its number is not below the channel's current one ($0507,X)
    STA $055E                   ; 89F1
    CMP #$37                    ; 89F4
    BCC B12C_89FB               ; 89F6
    .byte $4C,$13,$8F
B12C_89FB:
    CMP #$28                    ; 89FB
    BCC B12C_8A02               ; 89FD
    JSR StopAllChannels         ; 89FF
B12C_8A02:
    JMP B12C_8A05               ; 8A02
B12C_8A05:
    STX $F4                     ; 8A05
    STY $F5                     ; 8A07
    LDA $055E                   ; 8A09
    ASL A                       ; 8A0C
    TAY                         ; 8A0D
    LDA B12C_9A78,Y             ; 8A0E
    STA $F8                     ; 8A11
    INY                         ; 8A13
    LDA B12C_9A78,Y             ; 8A14
    STA $F9                     ; 8A17
    LDY #$00                    ; 8A19
    LDA ($F8),Y                 ; 8A1B
    STA $FA                     ; 8A1D
B12C_8A1F:
    INY                         ; 8A1F
    LDA ($F8),Y                 ; 8A20
    TAX                         ; 8A22
    LDA $055E                   ; 8A23
    CMP $0507,X                 ; 8A26
    BCS B12C_8A30               ; 8A29
    .byte $C8,$C8,$4C,$96,$8A
B12C_8A30:
    INY                         ; 8A30
    LDA ($F8),Y                 ; 8A31
    STA $0525,X                 ; 8A33
    STA $F6                     ; 8A36
    INY                         ; 8A38
    LDA ($F8),Y                 ; 8A39
    STA $052B,X                 ; 8A3B
    STA $F7                     ; 8A3E
    LDA #$00                    ; 8A40
    STA $0519,X                 ; 8A42
    LDA #$01                    ; 8A45
    STA $0501,X                 ; 8A47
    CPX #$03                    ; 8A4A
    BEQ B12C_8A7A               ; 8A4C
    LDA #$F8                    ; 8A4E
    STA $0555,X                 ; 8A50
    CPX #$05                    ; 8A53
    BEQ B12C_8A7A               ; 8A55
    LDA #$00                    ; 8A57
    STA $0572,X                 ; 8A59
    STA $056D,X                 ; 8A5C
    STA $0586,X                 ; 8A5F
    CPX #$04                    ; 8A62
    BEQ B12C_8A7A               ; 8A64
    STA $058E,X                 ; 8A66
    CPX #$02                    ; 8A69
    BEQ B12C_8A7A               ; 8A6B
    STA $05B9,X                 ; 8A6D
    LDA #$01                    ; 8A70
    STA $05AD,X                 ; 8A72
    LDA #$80                    ; 8A75
    STA $05BB,X                 ; 8A77
B12C_8A7A:
    STY $F2                     ; 8A7A
    LDY #$00                    ; 8A7C
    LDA ($F6),Y                 ; 8A7E
    INY                         ; 8A80
    CMP #$10                    ; 8A81
    BCC B12C_8A8A               ; 8A83
    CPX #$04                    ; 8A85
    BEQ B12C_8A8A               ; 8A87
    DEY                         ; 8A89
B12C_8A8A:
    TYA                         ; 8A8A
    STA $0513,X                 ; 8A8B
    LDY $F2                     ; 8A8E
    LDA $055E                   ; 8A90
    STA $0507,X                 ; 8A93
    DEC $FA                     ; 8A96
    BMI B12C_8A9D               ; 8A98
    JMP B12C_8A1F               ; 8A9A
B12C_8A9D:
    LDX $F4                     ; 8A9D
    LDY $F5                     ; 8A9F
    RTS                         ; 8AA1
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$BF,$89,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0,$00,$20,$C8,$8A,$60
B12C_8ABE:
    LDA #$30                    ; 8ABE
    STA SQ1_VOL,X               ; 8AC0
    JSR ApuWriteDelay           ; 8AC3
    BNE B12C_8ADA               ; 8AC6
RestoreMusicChannel:
; after the square-1 effect channel stops: rewrites channel 0's volume and period registers unless it is resting ($0513 & $41, $0569)
    LDA $0513,X                 ; 8AC8
    AND #$41                    ; 8ACB
    ORA $0569                   ; 8ACD
    BNE B12C_8ABE               ; 8AD0
    LDA $055B,X                 ; 8AD2
    JSR RewriteChannelVolume    ; 8AD5
    LDX #$00                    ; 8AD8
B12C_8ADA:
    LDA $05A9,X                 ; 8ADA
    STA SQ1_LO,Y                ; 8ADD
    JSR ApuWriteDelay           ; 8AE0
    LDA $0555,X                 ; 8AE3
    ORA #$08                    ; 8AE6
    STA SQ1_HI,Y                ; 8AE8
    JMP ApuWriteDelay           ; 8AEB
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$A2
    .byte $8A
UpdateSoundChannels:
; UpdateSoundChannel for each of the 6 channels whose $0507,X is not 0
    LDX #$00                    ; 8B0F
    LDY #$00                    ; 8B11
B12C_8B13:
    STX $0558                   ; 8B13
    STY $055D                   ; 8B16
    LDA $0507,X                 ; 8B19
    BEQ B12C_8B21               ; 8B1C
    JSR UpdateSoundChannel      ; 8B1E
B12C_8B21:
    INX                         ; 8B21
    CPX #$06                    ; 8B22
    BEQ B12C_8B2D               ; 8B24
    LDA B12C_9773,X             ; 8B26
    TAY                         ; 8B29
    JMP B12C_8B13               ; 8B2A
B12C_8B2D:
    RTS                         ; 8B2D
UpdateSoundChannel:
; counts down the note length $0501,X; at 0 reads the next command from ($0525/$052B,X)
    JSR B12C_96B8               ; 8B2E
    LDA $0569                   ; 8B31
    BEQ B12C_8B3D               ; 8B34
    .byte $BD,$07,$05,$C9,$27,$D0,$F0
B12C_8B3D:
    DEC $0501,X                 ; 8B3D
    BNE B12C_8B54               ; 8B40
    LDY #$00                    ; 8B42
    LDA $0525,X                 ; 8B44
    STA $F0                     ; 8B47
    LDA $052B,X                 ; 8B49
    STA $F1                     ; 8B4C
    LDA $0513,X                 ; 8B4E
    JMP ReadChannelCommand      ; 8B51
B12C_8B54:
    CPX #$02                    ; 8B54
    BEQ B12C_8BC9               ; 8B56
    BCS B12C_8B2D               ; 8B58
    LDA $0513,X                 ; 8B5A
    AND #$41                    ; 8B5D
    BNE B12C_8B2D               ; 8B5F
    LDA $05BB,X                 ; 8B61
    BMI B12C_8B8A               ; 8B64
    .byte $BD,$0D,$05,$85,$F2,$BD,$BB,$05,$29,$10,$F0,$05,$A5,$F2,$0A,$85
    .byte $F2,$BD,$01,$05,$38,$E5,$F2,$F0,$3A,$B0,$F9,$BD,$13,$05,$29,$06
    .byte $C9,$06,$F0,$0F
B12C_8B8A:
    LDA $0572,X                 ; 8B8A
    AND #$10                    ; 8B8D
    BEQ B12C_8B99               ; 8B8F
    .byte $DE,$AD,$05,$D0,$03,$FE,$AD,$05
B12C_8B99:
    DEC $0599,X                 ; 8B99
    BNE B12C_8BB8               ; 8B9C
    INC $0599,X                 ; 8B9E
    JSR CheckNoteRelease        ; 8BA1
    LDA $0513,X                 ; 8BA4
    AND #$06                    ; 8BA7
    TAY                         ; 8BA9
    LDA B12C_9779,Y             ; 8BAA
    STA $F2                     ; 8BAD
    INY                         ; 8BAF
    LDA B12C_9779,Y             ; 8BB0
    STA $F3                     ; 8BB3
    JMP ($00F2)                 ; 8BB5
B12C_8BB8:
    RTS                         ; 8BB8
    .byte $BD,$91,$05,$85,$FC,$BD,$94,$05,$85,$FD,$20,$DE,$91,$4C,$81,$8B
B12C_8BC9:
    INC $0564                   ; 8BC9
    LDA $0564                   ; 8BCC
    AND #$40                    ; 8BCF
    BNE B12C_8BF4               ; 8BD1
    LDA $0564                   ; 8BD3
    AND #$0F                    ; 8BD6
    BNE B12C_8BF4               ; 8BD8
    LDA $0561,X                 ; 8BDA
    BEQ B12C_8BF4               ; 8BDD
    CMP #$80                    ; 8BDF
    BCS B12C_8BF4               ; 8BE1
    LDA $0589                   ; 8BE3
    SEC                         ; 8BE6
    SBC #$40                    ; 8BE7
    BCC B12C_8BF4               ; 8BE9
    .byte $8D,$89,$05,$8D,$08,$40,$20,$57,$96
B12C_8BF4:
    RTS                         ; 8BF4
UpdateVolumeEnvelope:
; volume envelope $0597,X (pointer table) step $059B,X to the channel volume
    LDA $0597,X                 ; 8BF5
    ASL A                       ; 8BF8
    TAY                         ; 8BF9
    LDA B12C_97F1,Y             ; 8BFA
    STA $F2                     ; 8BFD
    INY                         ; 8BFF
    LDA B12C_97F1,Y             ; 8C00
    STA $F3                     ; 8C03
B12C_8C05:
    LDA $059B,X                 ; 8C05
    TAY                         ; 8C08
    LDA ($F2),Y                 ; 8C09
    CMP #$FB                    ; 8C0B
    BCS B12C_8C6A               ; 8C0D
    CMP #$10                    ; 8C0F
    BCC B12C_8C1A               ; 8C11
    LSR A                       ; 8C13
    LSR A                       ; 8C14
    LSR A                       ; 8C15
    LSR A                       ; 8C16
    STA $0599,X                 ; 8C17
B12C_8C1A:
    INC $059B,X                 ; 8C1A
    LDA ($F2),Y                 ; 8C1D
    AND #$0F                    ; 8C1F
    BEQ WriteChannelVolume      ; 8C21
    SEC                         ; 8C23
    SBC $05BF,X                 ; 8C24
    BCC B12C_8C2D               ; 8C27
    BEQ B12C_8C2D               ; 8C29
    BNE WriteChannelVolume      ; 8C2B
B12C_8C2D:
    .byte $A9,$01
WriteChannelVolume:
; A to $055B,X, limited by $056D,X, ORed with $0567,X duty and written to SQ1_VOL+X
    STA $055B,X                 ; 8C2F
RewriteChannelVolume:
; A ORed with the level $055B,X, limited by $056D,X, with duty $0567,X to SQ1_VOL+X
    ORA $055B,X                 ; 8C32
    BEQ B12C_8C3F               ; 8C35
    SEC                         ; 8C37
    SBC $056D,X                 ; 8C38
    BCC B12C_8C5C               ; 8C3B
    BEQ B12C_8C5C               ; 8C3D
B12C_8C3F:
    STA $F2                     ; 8C3F
    LDA $0572,X                 ; 8C41
    AND #$20                    ; 8C44
    BNE B12C_8C60               ; 8C46
    LDA $F2                     ; 8C48
    ORA $0567,X                 ; 8C4A
B12C_8C4D:
    JSR GetChannelApuOffset     ; 8C4D
    BCS B12C_8C58               ; 8C50
    STA SQ1_VOL,X               ; 8C52
    JSR ApuWriteDelay           ; 8C55
B12C_8C58:
    LDX $0558                   ; 8C58
    RTS                         ; 8C5B
B12C_8C5C:
    LDA #$01                    ; 8C5C
    BNE B12C_8C3F               ; 8C5E
B12C_8C60:
    LDA $05B9,X                 ; 8C60
    AND #$F0                    ; 8C63
    ORA $F2                     ; 8C65
    JMP B12C_8C4D               ; 8C67
B12C_8C6A:
    CMP #$FE                    ; 8C6A
    BEQ B12C_8C7C               ; 8C6C
    BCS B12C_8CEF               ; 8C6E
    .byte $FE,$9B,$05,$BD,$9B,$05,$9D,$9F,$05,$4C,$05,$8C
B12C_8C7C:
    INY                         ; 8C7C
    INC $059D,X                 ; 8C7D
    LDA ($F2),Y                 ; 8C80
    CMP $059D,X                 ; 8C82
    BNE B12C_8C98               ; 8C85
    LDA #$00                    ; 8C87
    STA $059D,X                 ; 8C89
    STA $059F,X                 ; 8C8C
    INC $059B,X                 ; 8C8F
    INC $059B,X                 ; 8C92
    JMP B12C_8C05               ; 8C95
B12C_8C98:
    LDA $059F,X                 ; 8C98
    STA $059B,X                 ; 8C9B
    JMP B12C_8C05               ; 8C9E
    .byte $DE,$9B,$05,$30,$49,$DE,$5B,$05,$30,$06,$BD,$5B,$05,$4C,$2F,$8C
    .byte $FE,$5B,$05,$60
    LDA $0513,X                 ; 8CB5
    AND #$02                    ; 8CB8
    BNE B12C_8D06               ; 8CBA
CheckNoteRelease:
; once the time left $0501,X falls below $05A1,X, sets the release bits (6) in $0513,X
    LDA $0513,X                 ; 8CBC
    AND #$06                    ; 8CBF
    CMP #$06                    ; 8CC1
    BEQ B12C_8CF9               ; 8CC3
    LDA $0501,X                 ; 8CC5
    CMP $05A1,X                 ; 8CC8
    BCS B12C_8CF9               ; 8CCB
    LDA $0513,X                 ; 8CCD
    ORA #$06                    ; 8CD0
    STA $0513,X                 ; 8CD2
    LDA $05B9,X                 ; 8CD5
    AND #$0C                    ; 8CD8
    BNE B12C_8CFA               ; 8CDA
    JMP B12C_8CDF               ; 8CDC
B12C_8CDF:
    LDA $05B9,X                 ; 8CDF
    AND #$02                    ; 8CE2
    BEQ B12C_8CEE               ; 8CE4
    .byte $BD,$72,$05,$09,$20,$9D,$72,$05
B12C_8CEE:
    RTS                         ; 8CEE
B12C_8CEF:
    LDA $0513,X                 ; 8CEF
    ORA #$04                    ; 8CF2
    AND #$FD                    ; 8CF4
    STA $0513,X                 ; 8CF6
B12C_8CF9:
    RTS                         ; 8CF9
B12C_8CFA:
    LSR A                       ; 8CFA
    LSR A                       ; 8CFB
    STA $F2                     ; 8CFC
    JSR B12C_8CDF               ; 8CFE
    LDA $F2                     ; 8D01
    JMP WriteChannelVolume      ; 8D03
B12C_8D06:
    LDA $05BB,X                 ; 8D06
    BMI B12C_8D35               ; 8D09
    .byte $84,$F2,$BD,$BB,$05,$29,$0F,$85,$F4,$BD,$BD,$05,$38,$E9,$01,$29
    .byte $03,$38,$E5,$F4,$29,$03,$E0,$01,$D0,$02,$09,$04,$A8,$B9,$C1,$05
    .byte $85,$FC,$B9,$C9,$05,$85,$FD,$20,$B1,$91
B12C_8D35:
    LDA $05B9,X                 ; 8D35
    AND #$0C                    ; 8D38
    BNE B12C_8CF9               ; 8D3A
    LDA $0597,X                 ; 8D3C
    BMI B12C_8D66               ; 8D3F
    LDA $059B,X                 ; 8D41
    BMI B12C_8D66               ; 8D44
    DEC $05A7,X                 ; 8D46
    BEQ B12C_8D4E               ; 8D49
    JMP UpdateVolumeEnvelope    ; 8D4B
B12C_8D4E:
    INC $05BF,X                 ; 8D4E
    LDA $05BF,X                 ; 8D51
    CMP #$10                    ; 8D54
    BCC B12C_8D5D               ; 8D56
    .byte $A9,$0F,$9D,$BF,$05
B12C_8D5D:
    LDA $05A5,X                 ; 8D5D
    STA $05A7,X                 ; 8D60
    JMP UpdateVolumeEnvelope    ; 8D63
B12C_8D66:
    DEC $05A7,X                 ; 8D66
    BNE B12C_8CF9               ; 8D69
    LDA $05A5,X                 ; 8D6B
    STA $05A7,X                 ; 8D6E
    DEC $055B,X                 ; 8D71
    BMI B12C_8D7F               ; 8D74
    LDA #$01                    ; 8D76
    CMP $055B,X                 ; 8D78
    BEQ B12C_8D7F               ; 8D7B
    BCS B12C_8D85               ; 8D7D
B12C_8D7F:
    LDA $055B,X                 ; 8D7F
    JMP RewriteChannelVolume    ; 8D82
B12C_8D85:
    INC $055B,X                 ; 8D85
    RTS                         ; 8D88
    .byte $BD,$B1,$05,$0A,$A8,$B9,$F1,$97,$85,$F2,$C8,$B9,$F1,$97,$85,$F3
    .byte $BD,$B3,$05,$A8,$B1,$F2,$C9,$FB,$B0,$72,$C9,$10,$90,$07,$4A,$4A
    .byte $4A,$4A,$9D,$AD,$05,$FE,$B3,$05,$B1,$F2,$29,$0F,$85,$F2,$C9,$08
    .byte $B0,$07,$20,$D0,$8D,$20,$E5,$8D,$60,$A9,$10,$38,$E5,$F2,$85,$F2
    .byte $20,$D0,$8D,$20,$FB,$8D,$60,$BD,$AF,$05,$AA,$A5,$F2,$CA,$F0,$06
    .byte $18,$65,$F2,$4C,$D6,$8D,$AE,$58,$05,$85,$F2,$60,$18,$7D,$91,$05
    .byte $85,$FC,$90,$08,$BD,$94,$05,$85,$FD,$E6,$FD,$60,$BD,$94,$05,$85
    .byte $FD,$60,$BD,$91,$05,$38,$E5,$F2,$B0,$0A,$85,$FC,$BD,$94,$05,$85
    .byte $FD,$C6,$FD,$60,$85,$FC,$BD,$94,$05,$85,$FD,$60,$C9,$FE,$F0,$0E
    .byte $B0,$31,$FE,$B3,$05,$BD,$B3,$05,$9D,$B5,$05,$4C,$89,$8D,$C8,$FE
    .byte $B7,$05,$B1,$F2,$DD,$B7,$05,$D0,$11,$A9,$00,$9D,$B7,$05,$9D,$B5
    .byte $05,$FE,$B3,$05,$FE,$B3,$05,$4C,$89,$8D,$BD,$B5,$05,$9D,$B3,$05
    .byte $4C,$89,$8D,$A9,$FF,$9D,$AD,$05,$60
ReadChannelCommand:
; dispatches the command byte at ($F0),Y: notes, $C0-$F0 commands through a pointer table, flow commands
    LSR A                       ; 8E52
    BCC B12C_8E58               ; 8E53
    JMP B12C_8F44               ; 8E55
B12C_8E58:
    LDA $0558                   ; 8E58
    CMP #$03                    ; 8E5B
    BEQ B12C_8E85               ; 8E5D
    LDA ($F0),Y                 ; 8E5F
    AND #$F0                    ; 8E61
    CMP #$C0                    ; 8E63
    BCS B12C_8E6A               ; 8E65
    JMP StartChannelNote        ; 8E67
B12C_8E6A:
    AND #$30                    ; 8E6A
    LSR A                       ; 8E6C
    LSR A                       ; 8E6D
    LSR A                       ; 8E6E
    TAX                         ; 8E6F
    LDA B12C_978D,X             ; 8E70
    STA $F2                     ; 8E73
    INX                         ; 8E75
    LDA B12C_978D,X             ; 8E76
    STA $F3                     ; 8E79
    LDX $0558                   ; 8E7B
    LDA ($F0),Y                 ; 8E7E
    AND #$0F                    ; 8E80
    JMP ($00F2)                 ; 8E82
B12C_8E85:
    LDA ($F0),Y                 ; 8E85
    AND #$F0                    ; 8E87
    CMP #$F0                    ; 8E89
    BNE B12C_8E9B               ; 8E8B
    LDA ($F0),Y                 ; 8E8D
    AND #$0F                    ; 8E8F
    CMP #$0B                    ; 8E91
    BCS B12C_8E98               ; 8E93
    JMP SetNoteLength           ; 8E95
B12C_8E98:
    JMP RunChannelFlowCommand   ; 8E98
B12C_8E9B:
    CMP #$E0                    ; 8E9B
    BEQ B12C_8EE1               ; 8E9D
    CMP #$D0                    ; 8E9F
    BEQ B12C_8EA6               ; 8EA1
    JMP SetNoteLength           ; 8EA3
B12C_8EA6:
    LDA ($F0),Y                 ; 8EA6
    AND #$0F                    ; 8EA8
    STA $050D,X                 ; 8EAA
    LDA $0513,X                 ; 8EAD
    AND #$7F                    ; 8EB0
    STA $0513,X                 ; 8EB2
    INY                         ; 8EB5
    JMP B12C_8E85               ; 8EB6
B12C_8EB9:
    LDA ($F0),Y                 ; 8EB9
    LSR A                       ; 8EBB
    LSR A                       ; 8EBC
    LSR A                       ; 8EBD
    LSR A                       ; 8EBE
    CMP #$0F                    ; 8EBF
    BNE B12C_8EC9               ; 8EC1
    LDA #$0F                    ; 8EC3
    STA SND_CHN                 ; 8EC5
    RTS                         ; 8EC8
B12C_8EC9:
    CMP #$0C                    ; 8EC9
    BNE B12C_8ECE               ; 8ECB
    RTS                         ; 8ECD
B12C_8ECE:
    TAX                         ; 8ECE
    LDA $0516                   ; 8ECF
    BMI B12C_8F0C               ; 8ED2
    LDA B12C_9767,X             ; 8ED4
    LDX $0558                   ; 8ED7
    CMP #$37                    ; 8EDA
    BCS B12C_8F13               ; 8EDC
    JMP B12C_96A6               ; 8EDE
B12C_8EE1:
    LDA $0513,X                 ; 8EE1
    ORA #$80                    ; 8EE4
    STA $0513,X                 ; 8EE6
    LDA ($F0),Y                 ; 8EE9
    AND #$0F                    ; 8EEB
    CMP #$04                    ; 8EED
    BNE B12C_8EFA               ; 8EEF
    LDA #$03                    ; 8EF1
    STA $0584                   ; 8EF3
B12C_8EF6:
    INY                         ; 8EF6
    JMP B12C_8E85               ; 8EF7
B12C_8EFA:
    CMP #$03                    ; 8EFA
    BNE B12C_8F03               ; 8EFC
    LDA #$0F                    ; 8EFE
    STA $0584                   ; 8F00
B12C_8F03:
    BNE B12C_8EF6               ; 8F03
    LDA #$1B                    ; 8F05
    .byte $8D,$84,$05,$D0,$EA
B12C_8F0C:
    TXA                         ; 8F0C
    CLC                         ; 8F0D
    ADC $0584                   ; 8F0E
    BNE B12C_8F1C               ; 8F11
B12C_8F13:
    SEC                         ; 8F13
    SBC #$35                    ; 8F14
    STA $055E                   ; 8F16
    LDA $055E                   ; 8F19
B12C_8F1C:
    ASL A                       ; 8F1C
    ASL A                       ; 8F1D
    TAX                         ; 8F1E
    LDA #$0F                    ; 8F1F
    STA SND_CHN                 ; 8F21
    LDA B12C_99BB,X             ; 8F24
    STA DMC_FREQ                ; 8F27
    LDA B12C_99BC,X             ; 8F2A
    STA DMC_RAW                 ; 8F2D
    LDA B12C_99BD,X             ; 8F30
    STA DMC_START               ; 8F33
    LDA B12C_99BE,X             ; 8F36
    STA DMC_LEN                 ; 8F39
    LDA #$1F                    ; 8F3C
    STA SND_CHN                 ; 8F3E
    LDX #$03                    ; 8F41
    RTS                         ; 8F43
B12C_8F44:
    LDA ($F0),Y                 ; 8F44
    CMP #$E6                    ; 8F46
    BCS B12C_8F4D               ; 8F48
    JMP B12C_8F62               ; 8F4A
B12C_8F4D:
    CMP #$F0                    ; 8F4D
    BCC B12C_8F5E               ; 8F4F
    AND #$0F                    ; 8F51
    CMP #$0B                    ; 8F53
    BCC B12C_8F5A               ; 8F55
    JMP RunChannelFlowCommand   ; 8F57
B12C_8F5A:
    LDA ($F0),Y                 ; 8F5A
    BNE B12C_8F62               ; 8F5C
B12C_8F5E:
    .byte $E0,$05,$F0,$00
B12C_8F62:
    AND #$F0                    ; 8F62
    CMP #$00                    ; 8F64
    BNE B12C_8FDB               ; 8F66
    LDA ($F0),Y                 ; 8F68
    AND #$0F                    ; 8F6A
    BNE B12C_8F71               ; 8F6C
    JMP B12C_8FDB               ; 8F6E
B12C_8F71:
    STA $050D,X                 ; 8F71
    LDA $0513,X                 ; 8F74
    AND #$F9                    ; 8F77
    STA $0513,X                 ; 8F79
    INY                         ; 8F7C
    LDA ($F0),Y                 ; 8F7D
    CPX #$02                    ; 8F7F
    BEQ B12C_8FC9               ; 8F81
    CPX #$05                    ; 8F83
    BNE B12C_8F8F               ; 8F85
    LDA #$30                    ; 8F87
    STA $0567,X                 ; 8F89
    JMP B12C_8FD3               ; 8F8C
B12C_8F8F:
    STA $0567,X                 ; 8F8F
    INY                         ; 8F92
    LDA ($F0),Y                 ; 8F93
    CMP #$88                    ; 8F95
    BEQ B12C_8FBC               ; 8F97
    LDA $0513,X                 ; 8F99
    ORA #$80                    ; 8F9C
    STA $0513,X                 ; 8F9E
    LDA ($F0),Y                 ; 8FA1
B12C_8FA3:
    CPX #$04                    ; 8FA3
    BNE B12C_8FAA               ; 8FA5
    STA $057A                   ; 8FA7
B12C_8FAA:
    JSR GetChannelApuOffset     ; 8FAA
    BCS B12C_8FB5               ; 8FAD
    STA SQ1_SWEEP,X             ; 8FAF
    JSR ApuWriteDelay           ; 8FB2
B12C_8FB5:
    LDX $0558                   ; 8FB5
    INY                         ; 8FB8
B12C_8FB9:
    JMP B12C_8F44               ; 8FB9
B12C_8FBC:
    LDA $0513,X                 ; 8FBC
    AND #$7F                    ; 8FBF
    STA $0513,X                 ; 8FC1
    LDA #$7F                    ; 8FC4
    JMP B12C_8FA3               ; 8FC6
B12C_8FC9:
    STA TRI_LINEAR              ; 8FC9
    JSR ApuWriteDelay           ; 8FCC
    INY                         ; 8FCF
    JMP B12C_8F44               ; 8FD0
B12C_8FD3:
    CMP #$00                    ; 8FD3
    BNE B12C_8FB9               ; 8FD5
    .byte $C8,$4C,$44,$8F
B12C_8FDB:
    CPX #$05                    ; 8FDB
    BNE B12C_8FE6               ; 8FDD
    LDA ($F0),Y                 ; 8FDF
    CMP #$10                    ; 8FE1
    BNE B12C_8FE6               ; 8FE3
    .byte $C8
B12C_8FE6:
    LDA $050D,X                 ; 8FE6
    STA $0501,X                 ; 8FE9
    LDA ($F0),Y                 ; 8FEC
    CPX #$02                    ; 8FEE
    BEQ B12C_9015               ; 8FF0
    LSR A                       ; 8FF2
    LSR A                       ; 8FF3
    LSR A                       ; 8FF4
    LSR A                       ; 8FF5
    STA $0561,X                 ; 8FF6
    CPX #$05                    ; 8FF9
    BEQ B12C_9007               ; 8FFB
    LDA $0567,X                 ; 8FFD
    AND #$10                    ; 9000
    BEQ B12C_9031               ; 9002
    LDA $0561,X                 ; 9004
B12C_9007:
    ORA $0567,X                 ; 9007
B12C_900A:
    JSR GetChannelApuOffset     ; 900A
    BCS B12C_9015               ; 900D
    STA SQ1_VOL,X               ; 900F
    JSR ApuWriteDelay           ; 9012
B12C_9015:
    LDX $0558                   ; 9015
    LDA ($F0),Y                 ; 9018
    AND #$0F                    ; 901A
    CPX #$05                    ; 901C
    BEQ B12C_9029               ; 901E
    STA $FD                     ; 9020
    LDA ($F0),Y                 ; 9022
    BEQ B12C_9029               ; 9024
    INY                         ; 9026
    LDA ($F0),Y                 ; 9027
B12C_9029:
    STA $FC                     ; 9029
    JSR WriteChannelPeriod      ; 902B
    JMP SaveChannelPointer      ; 902E
B12C_9031:
    LDA $0567,X                 ; 9031
    JMP B12C_900A               ; 9034
StartTriangleNote:
; triangle linear counter from $0563 and the command's low nibble
    LDA ($F0),Y                 ; 9037
    AND #$0F                    ; 9039
    TAX                         ; 903B
    INX                         ; 903C
    LDA #$00                    ; 903D
    STA $0564                   ; 903F
    LDA $0563                   ; 9042
    STA $F2                     ; 9045
    BEQ B12C_9060               ; 9047
    CMP #$80                    ; 9049
    BCS B12C_9077               ; 904B
    INC $F2                     ; 904D
    LDA $F2                     ; 904F
B12C_9051:
    DEX                         ; 9051
    BEQ B12C_905C               ; 9052
    CLC                         ; 9054
    ADC $F2                     ; 9055
    BCS B12C_9060               ; 9057
    JMP B12C_9051               ; 9059
B12C_905C:
    CMP #$80                    ; 905C
    BCC B12C_9062               ; 905E
B12C_9060:
    .byte $A9,$90
B12C_9062:
    STA TRI_LINEAR              ; 9062
    JSR ApuWriteDelay           ; 9065
    STA $0589                   ; 9068
    LDX $0558                   ; 906B
    LDA $0572,X                 ; 906E
    BPL B12C_9074               ; 9071
    .byte $60
B12C_9074:
    JMP SetNotePeriod           ; 9074
B12C_9077:
    SEC                         ; 9077
    SBC #$80                    ; 9078
    JMP B12C_9062               ; 907A
B12C_907D:
    LDA #$01                    ; 907D
    STA $0599,X                 ; 907F
    LDA $0561,X                 ; 9082
    JSR WriteChannelVolume      ; 9085
    LDA $0597,X                 ; 9088
    AND #$0F                    ; 908B
    STA $059B,X                 ; 908D
    LDA $0513,X                 ; 9090
    AND #$BB                    ; 9093
    ORA #$02                    ; 9095
    STA $0513,X                 ; 9097
    LDA $0572,X                 ; 909A
    AND #$DF                    ; 909D
    STA $0572,X                 ; 909F
    JMP SetNotePeriod           ; 90A2
B12C_90A5:
    LDA $0572,X                 ; 90A5
    AND #$DF                    ; 90A8
    STA $0572,X                 ; 90AA
    LDA $05B9,X                 ; 90AD
    LSR A                       ; 90B0
    BCC B12C_90BB               ; 90B1
    .byte $BD,$72,$05,$09,$20,$9D,$72,$05
B12C_90BB:
    RTS                         ; 90BB
B12C_90BC:
    AND #$7F                    ; 90BC
    STA $F4                     ; 90BE
    TXA                         ; 90C0
    SEC                         ; 90C1
    SBC $F4                     ; 90C2
    BCS B12C_912E               ; 90C4
    SEC                         ; 90C6
    SBC #$E8                    ; 90C7
    TAX                         ; 90C9
    LDA B12C_9795,X             ; 90CA
    STA $FC                     ; 90CD
    INX                         ; 90CF
    LDA B12C_9795,X             ; 90D0
    STA $FD                     ; 90D3
    JMP B12C_913A               ; 90D5
StartChannelNote:
; note command: length, envelopes, then SetNotePeriod
    JSR SetNoteLength           ; 90D8
    CPX #$02                    ; 90DB
    BNE B12C_90E2               ; 90DD
    JMP StartTriangleNote       ; 90DF
B12C_90E2:
    JSR B12C_90A5               ; 90E2
    LDA $0597,X                 ; 90E5
    BMI B12C_907D               ; 90E8
    LDA #$00                    ; 90EA
    STA $05BF,X                 ; 90EC
    STA $059B,X                 ; 90EF
    STA $059F,X                 ; 90F2
    STA $059D,X                 ; 90F5
    STA $0599,X                 ; 90F8
    INC $0599,X                 ; 90FB
    STY $F4                     ; 90FE
    JSR UpdateVolumeEnvelope    ; 9100
    LDY $F4                     ; 9103
    LDA $0513,X                 ; 9105
    AND #$B9                    ; 9108
    STA $0513,X                 ; 910A
    LDA $0572,X                 ; 910D
    AND #$DF                    ; 9110
    STA $0572,X                 ; 9112
SetNotePeriod:
; period from the note table (high nibble of the command, transposed by $058E,X, octave shift $058B,X) to $0591/$0594,X and the APU
    LDA ($F0),Y                 ; 9115
    AND #$F0                    ; 9117
    LSR A                       ; 9119
    LSR A                       ; 911A
    LSR A                       ; 911B
    TAX                         ; 911C
    TYA                         ; 911D
    PHA                         ; 911E
    LDY $0558                   ; 911F
    LDA $058E,Y                 ; 9122
    BEQ B12C_912F               ; 9125
    BMI B12C_90BC               ; 9127
    TXA                         ; 9129
    CLC                         ; 912A
    ADC $058E,Y                 ; 912B
B12C_912E:
    TAX                         ; 912E
B12C_912F:
    LDA B12C_97AD,X             ; 912F
    STA $FC                     ; 9132
    INX                         ; 9134
    LDA B12C_97AD,X             ; 9135
    STA $FD                     ; 9138
B12C_913A:
    PLA                         ; 913A
    TAY                         ; 913B
    LDX $0558                   ; 913C
    LDA $058B,X                 ; 913F
    TAX                         ; 9142
B12C_9143:
    CPX #$05                    ; 9143
    BEQ B12C_914E               ; 9145
    LSR $FD                     ; 9147
    ROR $FC                     ; 9149
    INX                         ; 914B
    BNE B12C_9143               ; 914C
B12C_914E:
    LDX $0558                   ; 914E
    LDA $FC                     ; 9151
    STA $0591,X                 ; 9153
    LDA $FD                     ; 9156
    STA $0594,X                 ; 9158
    CPX #$02                    ; 915B
    BEQ B12C_917A               ; 915D
    LDA $05BB,X                 ; 915F
    BMI B12C_9167               ; 9162
    .byte $20,$DE,$91
B12C_9167:
    LDA $0572,X                 ; 9167
    AND #$10                    ; 916A
    BEQ B12C_917A               ; 916C
    .byte $BD,$AB,$05,$D0,$07,$98,$48,$20,$89,$8D,$68,$A8
B12C_917A:
    JSR WriteChannelPeriod      ; 917A
    JMP SaveChannelPointer      ; 917D
WriteChannelPeriod:
; $FC/$FD to SQ1_LO/SQ1_HI+X (high byte cached in $0555,X)
    CPX #$05                    ; 9180
    BEQ B12C_91B1               ; 9182
    JSR ApplyPeriodOffset       ; 9184
    CPX #$02                    ; 9187
    BEQ B12C_91B1               ; 9189
    LDA $0572,X                 ; 918B
    AND #$10                    ; 918E
    BEQ B12C_919A               ; 9190
    .byte $BD,$AD,$05,$C9,$FF,$D0,$01,$60
B12C_919A:
    LDA $FD                     ; 919A
    CMP $0555,X                 ; 919C
    BNE B12C_91B3               ; 919F
    LDA $0513,X                 ; 91A1
    AND #$81                    ; 91A4
    CMP #$81                    ; 91A6
    BEQ B12C_91B1               ; 91A8
    LDA $0567,X                 ; 91AA
    AND #$10                    ; 91AD
    BNE B12C_91C3               ; 91AF
B12C_91B1:
    LDA $FD                     ; 91B1
B12C_91B3:
    STA $0555,X                 ; 91B3
    ORA #$08                    ; 91B6
    JSR GetChannelApuOffset     ; 91B8
    BCS B12C_91C3               ; 91BB
    STA SQ1_HI,X                ; 91BD
    JSR ApuWriteDelay           ; 91C0
B12C_91C3:
    LDA $FC                     ; 91C3
    LDX $0558                   ; 91C5
    CPX #$02                    ; 91C8
    BCS B12C_91CF               ; 91CA
    STA $05A9,X                 ; 91CC
B12C_91CF:
    JSR GetChannelApuOffset     ; 91CF
    BCS B12C_91DA               ; 91D2
    STA SQ1_LO,X                ; 91D4
    JSR ApuWriteDelay           ; 91D7
B12C_91DA:
    LDX $0558                   ; 91DA
    RTS                         ; 91DD
    .byte $84,$F2,$BD,$BD,$05,$E0,$01,$D0,$02,$09,$04,$A8,$A5,$FD,$99,$C9
    .byte $05,$A5,$FC,$99,$C1,$05,$BD,$BB,$05,$29,$40,$F0,$1B,$BD,$BB,$05
    .byte $29,$BF,$9D,$BB,$05,$A9,$03,$85,$F4,$C8,$A5,$FD,$99,$C9,$05,$A5
    .byte $FC,$99,$C1,$05,$C6,$F4,$D0,$F1,$A4,$F2,$FE,$BD,$05,$BD,$BD,$05
    .byte $29,$03,$9D,$BD,$05,$60
ApplyPeriodOffset:
; adds the channel's signed offset $0586,X to the period $FC/$FD
    LDA $0586,X                 ; 9224
    STA $F2                     ; 9227
    BEQ B12C_923C               ; 9229
    .byte $10,$10,$29,$7F,$85,$F2,$A5,$FC,$18,$65,$F2,$85,$FC,$90,$02,$E6
    .byte $FD
B12C_923C:
    RTS                         ; 923C
    .byte $A5,$FC,$38,$E5,$F2,$85,$FC,$B0,$02,$C6,$FD,$60
B12C_9249:
    JSR SaveChannelPointer      ; 9249
    DEY                         ; 924C
    JMP B12C_8EB9               ; 924D
SetNoteLength:
; length $0501,X = $050D,X times the low nibble of the command; restarts the pitch envelope
    LDA ($F0),Y                 ; 9250
    AND #$0F                    ; 9252
SetNoteLengthA:
; SetNoteLength with the multiplier in A
    STA $F2                     ; 9254
    BEQ B12C_9265               ; 9256
    LDA $050D,X                 ; 9258
B12C_925B:
    CLC                         ; 925B
    ADC $050D,X                 ; 925C
    DEC $F2                     ; 925F
    BNE B12C_925B               ; 9261
    BEQ B12C_9268               ; 9263
B12C_9265:
    LDA $050D,X                 ; 9265
B12C_9268:
    STA $0501,X                 ; 9268
    CPX #$02                    ; 926B
    BCS B12C_928A               ; 926D
    LDA $0572,X                 ; 926F
    AND #$10                    ; 9272
    BEQ B12C_928A               ; 9274
    .byte $BD,$AB,$05,$9D,$AD,$05,$FE,$AD,$05,$A9,$00,$9D,$B3,$05,$9D,$B7
    .byte $05,$9D,$B5,$05
B12C_928A:
    CPX #$02                    ; 928A
    BEQ B12C_92A0               ; 928C
    CPX #$03                    ; 928E
    BEQ B12C_9249               ; 9290
    LDA $05A3,X                 ; 9292
    JSR ScaleNoteLength         ; 9295
    STA $05A1,X                 ; 9298
    LDA #$01                    ; 929B
    STA $05A7,X                 ; 929D
B12C_92A0:
    RTS                         ; 92A0
ScaleNoteLength:
; length $0501,X times the low nibble of A, divided by 16
    AND #$0F                    ; 92A1
    STA $F2                     ; 92A3
    LDA #$00                    ; 92A5
    STA $F4                     ; 92A7
    STA $F5                     ; 92A9
B12C_92AB:
    DEC $F2                     ; 92AB
    BMI B12C_92BD               ; 92AD
    CLC                         ; 92AF
    LDA $0501,X                 ; 92B0
    ADC $F4                     ; 92B3
    STA $F4                     ; 92B5
    BCC B12C_92AB               ; 92B7
    .byte $E6,$F5,$D0,$EE
B12C_92BD:
    ASL A                       ; 92BD
    ROL $F5                     ; 92BE
    ASL A                       ; 92C0
    ROL $F5                     ; 92C1
    ASL A                       ; 92C3
    ROL $F5                     ; 92C4
    ASL A                       ; 92C6
    ROL $F5                     ; 92C7
    LDA $F5                     ; 92C9
    RTS                         ; 92CB
GetChannelApuOffset:
; X = channel -> APU register offset (table: 0,4,8,$C,0,$C); carry set (skip the write) for channel 0 while channel 4 ($050B) plays
    PHA                         ; 92CC
    CPX #$00                    ; 92CD
    BEQ B12C_92D8               ; 92CF
B12C_92D1:
    CLC                         ; 92D1
B12C_92D2:
    LDA B12C_9773,X             ; 92D2
    TAX                         ; 92D5
    PLA                         ; 92D6
    RTS                         ; 92D7
B12C_92D8:
    LDA $050B                   ; 92D8
    BEQ B12C_92D1               ; 92DB
    SEC                         ; 92DD
    BNE B12C_92D2               ; 92DE
    JSR SetNoteLengthA          ; 92E0
    LDA #$00                    ; 92E3
    CPX #$02                    ; 92E5
    BNE B12C_92EF               ; 92E7
    JSR SilenceTriangle         ; 92E9
    JMP B12C_92FC               ; 92EC
B12C_92EF:
    LDA #$30                    ; 92EF
    JSR GetChannelApuOffset     ; 92F1
    BCS B12C_92FC               ; 92F4
    STA SQ1_VOL,X               ; 92F6
    JSR ApuWriteDelay           ; 92F9
B12C_92FC:
    LDX $0558                   ; 92FC
    LDA $0513,X                 ; 92FF
    ORA #$40                    ; 9302
    STA $0513,X                 ; 9304
    JMP SaveChannelPointer      ; 9307
    STA $050D,X                 ; 930A
    INY                         ; 930D
    LDA ($F0),Y                 ; 930E
    CPX #$02                    ; 9310
    BEQ B12C_9369               ; 9312
    AND #$F0                    ; 9314
    STA $0567,X                 ; 9316
    LDA ($F0),Y                 ; 9319
    AND #$0F                    ; 931B
    STA $0561,X                 ; 931D
    INY                         ; 9320
    LDA ($F0),Y                 ; 9321
    AND #$40                    ; 9323
    BNE B12C_932C               ; 9325
    LDA ($F0),Y                 ; 9327
    JMP B12C_9338               ; 9329
B12C_932C:
    LDA $0572,X                 ; 932C
    ORA #$80                    ; 932F
    STA $0572,X                 ; 9331
    LDA ($F0),Y                 ; 9334
    AND #$BF                    ; 9336
B12C_9338:
    STA $0597,X                 ; 9338
    BPL B12C_9341               ; 933B
    .byte $A9,$00,$F0,$03
B12C_9341:
    LDA $0561,X                 ; 9341
    STA $056D,X                 ; 9344
    INY                         ; 9347
    LDA ($F0),Y                 ; 9348
    AND #$0F                    ; 934A
    STA $05A3,X                 ; 934C
    LDA ($F0),Y                 ; 934F
    LSR A                       ; 9351
    LSR A                       ; 9352
    LSR A                       ; 9353
    LSR A                       ; 9354
    STA $05A5,X                 ; 9355
    LDA $05A5,X                 ; 9358
    BNE B12C_9362               ; 935B
    .byte $A9,$01,$9D,$A5,$05
B12C_9362:
    STA $05A7,X                 ; 9362
    INY                         ; 9365
    JMP B12C_8E58               ; 9366
B12C_9369:
    STA $0563                   ; 9369
    INY                         ; 936C
    JMP B12C_8E58               ; 936D
    STA $F2                     ; 9370
    LDA $0572,X                 ; 9372
    AND #$7F                    ; 9375
    STA $0572,X                 ; 9377
    LDA $F2                     ; 937A
    CMP #$06                    ; 937C
    BCS B12C_9387               ; 937E
    STA $058B,X                 ; 9380
    INY                         ; 9383
    JMP B12C_8E58               ; 9384
B12C_9387:
    AND #$0F                    ; 9387
    SEC                         ; 9389
    SBC #$06                    ; 938A
    ASL A                       ; 938C
    TAX                         ; 938D
    LDA B12C_939F,X             ; 938E
    STA $F2                     ; 9391
    INX                         ; 9393
    LDA B12C_939F,X             ; 9394
    STA $F3                     ; 9397
    LDX $0558                   ; 9399
    JMP ($00F2)                 ; 939C
B12C_939F:
    .byte $B3,$93,$CA,$93,$DC,$93,$E0,$93,$12,$94,$25,$94,$75,$94,$A5,$94
    .byte $B2,$94,$A5,$94,$C8,$B1,$F0,$9D,$0D,$05,$BD,$72,$05,$10,$08,$BD
    .byte $0D,$05,$29,$0F,$9D,$0D,$05,$C8,$4C,$58,$8E,$C8,$B1,$F0,$9D,$97
    .byte $05,$BD,$72,$05,$29,$7F,$9D,$72,$05,$C8,$4C,$58,$8E,$C8,$4C,$48
    .byte $93
    INY                         ; 93E0
    LDA ($F0),Y                 ; 93E1
    BEQ B12C_93FA               ; 93E3
    AND #$0F                    ; 93E5
    BEQ B12C_940A               ; 93E7
    .byte $B1,$F0,$9D,$B9,$05,$BD,$72,$05,$09,$20,$9D,$72,$05
B12C_93F6:
    INY                         ; 93F6
    JMP B12C_8E58               ; 93F7
B12C_93FA:
    LDA $0572,X                 ; 93FA
    AND #$DF                    ; 93FD
    STA $0572,X                 ; 93FF
    LDA #$00                    ; 9402
    STA $05B9,X                 ; 9404
    JMP B12C_93F6               ; 9407
B12C_940A:
    LDA ($F0),Y                 ; 940A
    STA $0567,X                 ; 940C
    JMP B12C_93F6               ; 940F
    INY                         ; 9412
    LDA ($F0),Y                 ; 9413
    BMI B12C_941F               ; 9415
    ASL A                       ; 9417
B12C_9418:
    STA $058E,X                 ; 9418
    INY                         ; 941B
    JMP B12C_8E58               ; 941C
B12C_941F:
    ASL A                       ; 941F
    ORA #$80                    ; 9420
    JMP B12C_9418               ; 9422
    .byte $C8,$B1,$F0,$F0,$3F,$38,$E9,$50,$9D,$B1,$05,$BD,$72,$05,$09,$10
    .byte $9D,$72,$05,$C8,$B1,$F0,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$F2,$C6,$F2,$F0,$0D,$BD,$0D,$05,$18,$7D,$0D,$05,$C6,$F2,$D0
    .byte $F9,$F0,$03,$BD,$0D,$05,$9D,$AB,$05,$B1,$F0,$29,$0F,$9D,$AF,$05
    .byte $C8,$4C,$58,$8E,$BD,$72,$05,$29,$EF,$9D,$72,$05,$C8,$4C,$58,$8E
    .byte $C8,$BD,$72,$05,$10,$08,$B1,$F0,$29,$0F,$F0,$1D,$D0,$04,$B1,$F0
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$BB,$05
    .byte $A9,$00,$9D,$BD,$05,$C8,$4C,$58,$8E,$A9,$80,$9D,$BB,$05,$D0,$F5
    .byte $C8,$B1,$F0,$9D,$86,$05,$BD,$13,$05,$C8,$4C,$58,$8E,$C8,$B1,$F0
    .byte $8D,$6A,$05,$A9,$00,$8D,$70,$05,$C8,$4C,$58,$8E
B12C_94C1:
    LDA $0531,X                 ; 94C1
    STA $0525,X                 ; 94C4
    LDA $0537,X                 ; 94C7
    STA $052B,X                 ; 94CA
    JMP B12C_9503               ; 94CD
B12C_94D0:
    INY                         ; 94D0
    LDA ($F0),Y                 ; 94D1
    CMP #$FF                    ; 94D3
    BNE B12C_94F9               ; 94D5
    INY                         ; 94D7
    LDA ($F0),Y                 ; 94D8
    STA $0525,X                 ; 94DA
    STA $F2                     ; 94DD
    INY                         ; 94DF
    LDA ($F0),Y                 ; 94E0
    STA $052B,X                 ; 94E2
    STA $F1                     ; 94E5
    LDA $F2                     ; 94E7
    STA $F0                     ; 94E9
    LDY #$00                    ; 94EB
B12C_94ED:
    LDA $0513,X                 ; 94ED
    LSR A                       ; 94F0
    BCS B12C_94F6               ; 94F1
    JMP B12C_8E58               ; 94F3
B12C_94F6:
    JMP B12C_8F44               ; 94F6
B12C_94F9:
    INC $0519,X                 ; 94F9
    CMP $0519,X                 ; 94FC
    BEQ B12C_9511               ; 94FF
    BCS B12C_94C1               ; 9501
B12C_9503:
    LDY #$00                    ; 9503
    LDA $0525,X                 ; 9505
    STA $F0                     ; 9508
    LDA $052B,X                 ; 950A
    STA $F1                     ; 950D
    BNE B12C_94ED               ; 950F
B12C_9511:
    LDA #$00                    ; 9511
    STA $0519,X                 ; 9513
    LDA $0513,X                 ; 9516
    AND #$F7                    ; 9519
    STA $0513,X                 ; 951B
    INY                         ; 951E
    TYA                         ; 951F
    CLC                         ; 9520
    ADC $F0                     ; 9521
    STA $F0                     ; 9523
    LDA #$00                    ; 9525
    TAY                         ; 9527
    ADC $F1                     ; 9528
    STA $F1                     ; 952A
    LDA $0513,X                 ; 952C
    LSR A                       ; 952F
    BCS B12C_9535               ; 9530
    .byte $4C,$58,$8E
B12C_9535:
    LDA $0513,X                 ; 9535
    AND #$FB                    ; 9538
    STA $0513,X                 ; 953A
    JMP B12C_8F44               ; 953D
RunChannelFlowCommand:
; commands $FB-$FF: loop start/repeat, call/return, end
    CMP #$0E                    ; 9540
    BEQ B12C_94D0               ; 9542
    BCC B12C_9549               ; 9544
    JMP EndChannelSound         ; 9546
B12C_9549:
    CMP #$0D                    ; 9549
    BEQ B12C_9586               ; 954B
    CMP #$0C                    ; 954D
    BEQ B12C_957A               ; 954F
    CMP #$0B                    ; 9551
    BEQ B12C_9560               ; 9553
    .byte $B1,$F0,$29,$0F,$9D,$6D,$05,$C8,$4C,$58,$8E
B12C_9560:
    INY                         ; 9560
    TYA                         ; 9561
    CLC                         ; 9562
    ADC $F0                     ; 9563
    STA $0531,X                 ; 9565
    LDA #$00                    ; 9568
    ADC $F1                     ; 956A
    STA $0537,X                 ; 956C
    LDA $0513,X                 ; 956F
    ORA #$08                    ; 9572
    STA $0513,X                 ; 9574
    JMP ReadChannelCommand      ; 9577
B12C_957A:
    INY                         ; 957A
    LDA $0513,X                 ; 957B
    AND #$DF                    ; 957E
    STA $0513,X                 ; 9580
    JMP ReadChannelCommand      ; 9583
B12C_9586:
    LDA $0513,X                 ; 9586
    AND #$20                    ; 9589
    BEQ B12C_9590               ; 958B
    JMP B12C_95AE               ; 958D
B12C_9590:
    JSR LoadChannelPointer      ; 9590
    INY                         ; 9593
    TYA                         ; 9594
    CLC                         ; 9595
    ADC $F0                     ; 9596
    STA $0549,X                 ; 9598
    LDA #$00                    ; 959B
    TAY                         ; 959D
    ADC $F1                     ; 959E
    STA $054F,X                 ; 95A0
    LDA $0513,X                 ; 95A3
    ORA #$20                    ; 95A6
    STA $0513,X                 ; 95A8
    JMP B12C_9503               ; 95AB
B12C_95AE:
    LDA $0549,X                 ; 95AE
    STA $F0                     ; 95B1
    LDA $054F,X                 ; 95B3
    STA $F1                     ; 95B6
    LDA $0513,X                 ; 95B8
    AND #$DF                    ; 95BB
    STA $0513,X                 ; 95BD
    .byte $A0,$00,$4C,$52,$8E
EndChannelSound:
; clears $0507,X and jumps to the channel's stop handler (table)
    LDA $0507,X                 ; 95C5
    STA $F4                     ; 95C8
    LDA #$00                    ; 95CA
    STA $0507,X                 ; 95CC
    TXA                         ; 95CF
    ASL A                       ; 95D0
    TAX                         ; 95D1
    LDA B12C_9781,X             ; 95D2
    STA $F2                     ; 95D5
    INX                         ; 95D7
    LDA B12C_9781,X             ; 95D8
    STA $F3                     ; 95DB
    LDX $0558                   ; 95DD
    JMP ($00F2)                 ; 95E0
    LDA #$30                    ; 95E3
    JSR GetChannelApuOffset     ; 95E5
    BCS B12C_95F0               ; 95E8
    STA SQ1_VOL,X               ; 95EA
    JSR ApuWriteDelay           ; 95ED
B12C_95F0:
    LDX $0558                   ; 95F0
    RTS                         ; 95F3
SilenceTriangle:
; $4015 = $0B, linear counter 0, $4015 = $0F
    LDA #$0B                    ; 95F4
    STA SND_CHN                 ; 95F6
    LDA #$00                    ; 95F9
    STA TRI_LINEAR              ; 95FB
    LDA #$0F                    ; 95FE
    STA SND_CHN                 ; 9600
    RTS                         ; 9603
    LDX $055D                   ; 9604
    LDA #$30                    ; 9607
    STA SQ1_VOL,X               ; 9609
    JSR ApuWriteDelay           ; 960C
    LDA #$7F                    ; 960F
    STA SQ1_SWEEP,X             ; 9611
    JSR ApuWriteDelay           ; 9614
    LDA $0517                   ; 9617
    AND #$F9                    ; 961A
    STA $0517                   ; 961C
    STX $058A                   ; 961F
    LDA $0507,X                 ; 9622
    BEQ B12C_962D               ; 9625
    LDY $055D                   ; 9627
    JSR RestoreMusicChannel     ; 962A
B12C_962D:
    LDX $0558                   ; 962D
    RTS                         ; 9630
    .byte $A9,$30,$8D,$0C,$40,$20,$57,$96,$60
SaveChannelPointer:
; ($F0)+Y+1 to the channel data pointer $0525/$052B,X
    INY                         ; 963A
    TYA                         ; 963B
    CLC                         ; 963C
    ADC $F0                     ; 963D
    STA $0525,X                 ; 963F
    LDA #$00                    ; 9642
    ADC $F1                     ; 9644
    STA $052B,X                 ; 9646
    RTS                         ; 9649
LoadChannelPointer:
; the next two data bytes become the channel data pointer $0525/$052B,X
    INY                         ; 964A
    LDA ($F0),Y                 ; 964B
    STA $0525,X                 ; 964D
    INY                         ; 9650
    LDA ($F0),Y                 ; 9651
    STA $052B,X                 ; 9653
    RTS                         ; 9656
ApuWriteDelay:
; ten NOPs, called after each APU register write
    NOP                         ; 9657
    NOP                         ; 9658
    NOP                         ; 9659
    NOP                         ; 965A
    NOP                         ; 965B
    NOP                         ; 965C
    NOP                         ; 965D
    NOP                         ; 965E
    NOP                         ; 965F
    NOP                         ; 9660
    RTS                         ; 9661
RunSoundDriver:
; called by the NMI with the sound bank at $8000: power/idle checks, then sound request $05CD ($FF none, $FE stop all, else start it) and every channel update
    JSR CheckPowerAndIdle       ; 9662
    LDA $05CD                   ; 9665
    CMP #$FF                    ; 9668
    BEQ B12C_9678               ; 966A
    CMP #$FE                    ; 966C
    BEQ B12C_967C               ; 966E
    JSR PlayQueuedSound         ; 9670
    LDA #$FF                    ; 9673
    STA $05CD                   ; 9675
B12C_9678:
    JSR UpdateSoundChannels     ; 9678
    RTS                         ; 967B
B12C_967C:
    LDA #$00                    ; 967C
    STA $0507                   ; 967E
    STA $0508                   ; 9681
    STA $0509                   ; 9684
    STA $050A                   ; 9687
    STA $050B                   ; 968A
    STA $050C                   ; 968D
    JSR SilenceApu              ; 9690
    JSR UpdateSoundChannels     ; 9693
    LDA #$FF                    ; 9696
    STA $05CD                   ; 9698
    RTS                         ; 969B
PlayQueuedSound:
; sound number from table[$05CD] to StartSound
    LDY $05CD                   ; 969C
    LDA B12C_9A48,Y             ; 969F
    JSR StartSound              ; 96A2
    RTS                         ; 96A5
B12C_96A6:
    STA $05CB                   ; 96A6
    LDA #$3D                    ; 96A9
    JSR B12C_96B8               ; 96AB
    LDA $05CB                   ; 96AE
    JSR StartSound              ; 96B1
    TAY                         ; 96B4
    LDA #$07                    ; 96B5
    RTS                         ; 96B7
B12C_96B8:
    LDY #$31                    ; 96B8
    CMP #$32                    ; 96BA
    BEQ B12C_96C4               ; 96BC
    CMP #$36                    ; 96BE
    BEQ B12C_96C4               ; 96C0
    LDY #$3D                    ; 96C2
B12C_96C4:
    LDA #$07                    ; 96C4
    RTS                         ; 96C6
CheckPowerAndIdle:
; calls CheckPowerSwitch and UpdateIdleCounter
    JSR CheckPowerSwitch        ; 96C7
    JSR UpdateIdleCounter       ; 96CA
    RTS                         ; 96CD
CheckPowerSwitch:
; compares $412C bit 7 with the last state in $0FF0
    LDA $0FF0                   ; 96CE
    EOR VT_412C                 ; 96D1
    AND #$80                    ; 96D4
    BEQ B12C_970C               ; 96D6
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$1F,$AD
    .byte $F1,$0F,$CD,$F4,$0F,$B0,$03,$4C,$EA,$FE,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F,$60,$A9,$00
    .byte $8D,$F1,$0F,$60
B12C_970C:
    LDA $0FF0                   ; 970C
    BEQ B12C_971B               ; 970F
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
B12C_971B:
    RTS                         ; 971B
UpdateIdleCounter:
; $0FF2/$0FF3 cleared by any held button (PadHeld), else +1 and compared with $0FF7
    LDA VT_412C                 ; 971C
    AND #$80                    ; 971F
    BNE B12C_9766               ; 9721
    LDA PadHeld                 ; 9723
    BEQ B12C_9730               ; 9725
    LDA #$00                    ; 9727
    STA $0FF2                   ; 9729
    STA $0FF3                   ; 972C
    RTS                         ; 972F
B12C_9730:
    LDA $0FF2                   ; 9730
    CLC                         ; 9733
    ADC #$01                    ; 9734
    STA $0FF2                   ; 9736
    LDA $0FF3                   ; 9739
    ADC #$00                    ; 973C
    STA $0FF3                   ; 973E
    LDA $0FF3                   ; 9741
    CMP $0FF7                   ; 9744
    BCC B12C_9766               ; 9747
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$13,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F
B12C_9766:
    RTS                         ; 9766
B12C_9767:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B12C_9773:
    .byte $00,$04,$08,$0C,$00,$0C
B12C_9779:
    .byte $F5,$8B,$A1,$8C,$B5,$8C,$06,$8D
B12C_9781:
    .byte $E3,$95,$E3,$95,$F4,$95,$31,$96,$04,$96,$E3,$95
B12C_978D:
    .byte $E0,$92,$0A,$93,$70,$93,$40,$95
B12C_9795:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B12C_97AD:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$2B,$9A,$00,$05,$2B,$9A,$00,$05,$31,$9A,$00,$05,$3E,$9A
    .byte $00,$05,$3E,$9A
B12C_97F1:
    .byte $53,$98,$59,$98,$5F,$98,$65,$98,$6B,$98,$72,$98,$78,$98,$7E,$98
    .byte $84,$98,$8B,$98,$8F,$98,$95,$98,$9B,$98,$A5,$98,$AB,$98,$B1,$98
    .byte $B6,$98,$BD,$98,$C4,$98,$CA,$98,$CF,$98,$D5,$98,$DC,$98,$E2,$98
    .byte $E9,$98,$EF,$98,$F8,$98,$FD,$98,$04,$99,$0A,$99,$11,$99,$17,$99
    .byte $1D,$99,$26,$99,$2E,$99,$34,$99,$39,$99,$3F,$99,$46,$99,$4D,$99
    .byte $53,$99,$5A,$99,$69,$99,$78,$99,$87,$99,$96,$99,$9B,$99,$9C,$99
    .byte $AC,$99,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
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
B12C_99BB:
    .byte $0F
B12C_99BC:
    .byte $00
B12C_99BD:
    .byte $05
B12C_99BE:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B12C_9A48:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B12C_9A78:
    .incbin "baserom.bin", $259A78, $0588   ; 42% read by CPU
