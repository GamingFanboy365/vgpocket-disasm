; Egg Catcher -- bank $184, file $308000-$309FFF, CPU $8000-$9FFF
; code 2477 bytes, CPU data 1811, graphics 0, untouched 4470
.segment "BANK_184"

    .incbin "baserom.bin", $308000, $0737   ; 70% read by CPU
B184_8737:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B184_8743:
    .byte $00,$04,$08,$0C,$00,$0C
B184_8749:
    .byte $EE,$8C,$9A,$8D,$AE,$8D,$FF,$8D
B184_8751:
    .byte $DC,$96,$DC,$96,$ED,$96,$2A,$97,$FD,$96,$DC,$96
B184_875D:
    .byte $D9,$93,$03,$94,$69,$94,$39,$96
B184_8765:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B184_877D:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$FB,$89,$00,$05,$FB,$89,$00,$05,$01,$8A,$00,$05,$0E,$8A
    .byte $00,$05,$0E,$8A
B184_87C1:
    .byte $23,$88,$29,$88,$2F,$88,$35,$88,$3B,$88,$42,$88,$48,$88,$4E,$88
    .byte $54,$88,$5B,$88,$5F,$88,$65,$88,$6B,$88,$75,$88,$7B,$88,$81,$88
    .byte $86,$88,$8D,$88,$94,$88,$9A,$88,$9F,$88,$A5,$88,$AC,$88,$B2,$88
    .byte $B9,$88,$BF,$88,$C8,$88,$CD,$88,$D4,$88,$DA,$88,$E1,$88,$E7,$88
    .byte $ED,$88,$F6,$88,$FE,$88,$04,$89,$09,$89,$0F,$89,$16,$89,$1D,$89
    .byte $23,$89,$2A,$89,$39,$89,$48,$89,$57,$89,$66,$89,$6B,$89,$6C,$89
    .byte $7C,$89,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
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
B184_898B:
    .byte $0F
B184_898C:
    .byte $00
B184_898D:
    .byte $05
B184_898E:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B184_8A18:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B184_8A48:
    .byte $00,$00,$AD,$87,$B1,$87,$B5,$87,$B9,$87,$BD,$87,$60,$98,$79,$98
    .byte $BA,$98,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $D9,$98,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
StopAllSounds:
; clears the channel sound numbers $0C19-$0C1E and $0C7C, then SilenceAPU
    LDA #$00                    ; 8AA6
    STX $94                     ; 8AA8
    TAX                         ; 8AAA
B184_8AAB:
    STA $0C19,X                 ; 8AAB
    INX                         ; 8AAE
    CPX #$06                    ; 8AAF
    BCC B184_8AAB               ; 8AB1
    STA $0C7C                   ; 8AB3
    LDX $94                     ; 8AB6
SilenceAPU:
; SND_CHN, triangle off, volume $30 on squares and noise, sweep $7F
    LDA #$0B                    ; 8AB8
    STA SND_CHN                 ; 8ABA
    LDA #$00                    ; 8ABD
    STA TRI_LINEAR              ; 8ABF
    LDA #$0F                    ; 8AC2
    STA SND_CHN                 ; 8AC4
    LDA #$30                    ; 8AC7
    STA SQ1_VOL                 ; 8AC9
    JSR SoundRegisterDelay      ; 8ACC
    STA SQ2_VOL                 ; 8ACF
    JSR SoundRegisterDelay      ; 8AD2
    STA NOISE_VOL               ; 8AD5
    JSR SoundRegisterDelay      ; 8AD8
    LDA #$7F                    ; 8ADB
    JSR SoundRegisterDelay      ; 8ADD
    STA SQ1_SWEEP               ; 8AE0
    JSR SoundRegisterDelay      ; 8AE3
    STA SQ2_SWEEP               ; 8AE6
    RTS                         ; 8AE9
StartSound:
; sound number A ($0C70; $28 and up first StopAllSounds): for each channel of its header table whose current number is not higher, set the stream pointer $0C37/$0C3D and reset the channel state
    STA $0C70                   ; 8AEA
    CMP #$37                    ; 8AED
    BCC B184_8AF4               ; 8AEF
    .byte $4C,$0C,$90
B184_8AF4:
    CMP #$28                    ; 8AF4
    BCC B184_8AFB               ; 8AF6
    JSR StopAllSounds           ; 8AF8
B184_8AFB:
    JMP B184_8AFE               ; 8AFB
B184_8AFE:
    STX $96                     ; 8AFE
    STY $97                     ; 8B00
    LDA $0C70                   ; 8B02
    ASL A                       ; 8B05
    TAY                         ; 8B06
    LDA B184_8A48,Y             ; 8B07
    STA $9A                     ; 8B0A
    INY                         ; 8B0C
    LDA B184_8A48,Y             ; 8B0D
    STA $9B                     ; 8B10
    LDY #$00                    ; 8B12
    LDA ($9A),Y                 ; 8B14
    STA $9C                     ; 8B16
B184_8B18:
    INY                         ; 8B18
    LDA ($9A),Y                 ; 8B19
    TAX                         ; 8B1B
    LDA $0C70                   ; 8B1C
    CMP $0C19,X                 ; 8B1F
    BCS B184_8B29               ; 8B22
    INY                         ; 8B24
    INY                         ; 8B25
    JMP B184_8B8F               ; 8B26
B184_8B29:
    INY                         ; 8B29
    LDA ($9A),Y                 ; 8B2A
    STA $0C37,X                 ; 8B2C
    STA $98                     ; 8B2F
    INY                         ; 8B31
    LDA ($9A),Y                 ; 8B32
    STA $0C3D,X                 ; 8B34
    STA $99                     ; 8B37
    LDA #$00                    ; 8B39
    STA $0C2B,X                 ; 8B3B
    LDA #$01                    ; 8B3E
    STA $0C13,X                 ; 8B40
    CPX #$03                    ; 8B43
    BEQ B184_8B73               ; 8B45
    LDA #$F8                    ; 8B47
    STA $0C67,X                 ; 8B49
    CPX #$05                    ; 8B4C
    BEQ B184_8B73               ; 8B4E
    LDA #$00                    ; 8B50
    STA $0C84,X                 ; 8B52
    STA $0C7F,X                 ; 8B55
    STA $0C98,X                 ; 8B58
    CPX #$04                    ; 8B5B
    BEQ B184_8B73               ; 8B5D
    STA $0CA0,X                 ; 8B5F
    CPX #$02                    ; 8B62
    BEQ B184_8B73               ; 8B64
    STA $0CCB,X                 ; 8B66
    LDA #$01                    ; 8B69
    STA $0CBF,X                 ; 8B6B
    LDA #$80                    ; 8B6E
    STA $0CCD,X                 ; 8B70
B184_8B73:
    STY $94                     ; 8B73
    LDY #$00                    ; 8B75
    LDA ($98),Y                 ; 8B77
    INY                         ; 8B79
    CMP #$10                    ; 8B7A
    BCC B184_8B83               ; 8B7C
    CPX #$04                    ; 8B7E
    BEQ B184_8B83               ; 8B80
    DEY                         ; 8B82
B184_8B83:
    TYA                         ; 8B83
    STA $0C25,X                 ; 8B84
    LDY $94                     ; 8B87
    LDA $0C70                   ; 8B89
    STA $0C19,X                 ; 8B8C
B184_8B8F:
    DEC $9C                     ; 8B8F
    BMI B184_8B96               ; 8B91
    JMP B184_8B18               ; 8B93
B184_8B96:
    LDX $96                     ; 8B96
    LDY $97                     ; 8B98
    RTS                         ; 8B9A
    .byte $8D,$6F,$0C,$C9,$00,$F0,$03,$4C,$B8,$8A,$AD,$1D,$0C,$D0,$0C,$AD
    .byte $19,$0C,$F0,$07,$A2,$00,$A0,$00,$20,$C1,$8B,$60
B184_8BB7:
    LDA #$30                    ; 8BB7
    STA SQ1_VOL,X               ; 8BB9
    JSR SoundRegisterDelay      ; 8BBC
    BNE B184_8BD3               ; 8BBF
B184_8BC1:
    LDA $0C25,X                 ; 8BC1
    AND #$41                    ; 8BC4
    ORA $0C7B                   ; 8BC6
    BNE B184_8BB7               ; 8BC9
    LDA $0C6D,X                 ; 8BCB
    JSR ApplyChannelVolume      ; 8BCE
    LDX #$00                    ; 8BD1
B184_8BD3:
    LDA $0CBB,X                 ; 8BD3
    STA SQ1_LO,Y                ; 8BD6
    JSR SoundRegisterDelay      ; 8BD9
    LDA $0C67,X                 ; 8BDC
    ORA #$08                    ; 8BDF
    STA SQ1_HI,Y                ; 8BE1
    JMP SoundRegisterDelay      ; 8BE4
    .byte $AD,$7C,$0C,$F0,$11,$EE,$82,$0C,$AD,$82,$0C,$CD,$7C,$0C,$D0,$06
    .byte $A9,$00,$8D,$82,$0C,$60,$AD,$12,$0C,$CD,$7B,$0C,$F0,$03,$20,$9B
    .byte $8B
UpdateSoundChannels:
; for the six channels: UpdateSoundChannel where $0C19,X is not zero
    LDX #$00                    ; 8C08
    LDY #$00                    ; 8C0A
B184_8C0C:
    STX $0C6A                   ; 8C0C
    STY $0C6F                   ; 8C0F
    LDA $0C19,X                 ; 8C12
    BEQ B184_8C1A               ; 8C15
    JSR UpdateSoundChannel      ; 8C17
B184_8C1A:
    INX                         ; 8C1A
    CPX #$06                    ; 8C1B
    BEQ B184_8C26               ; 8C1D
    LDA B184_8743,X             ; 8C1F
    TAY                         ; 8C22
    JMP B184_8C0C               ; 8C23
B184_8C26:
    RTS                         ; 8C26
UpdateSoundChannel:
; counts down the note time $0C13; at zero runs the stream (RunSoundStream), else steps the envelope
    JSR B184_97B1               ; 8C27
    LDA $0C7B                   ; 8C2A
    BEQ B184_8C36               ; 8C2D
    .byte $BD,$19,$0C,$C9,$27,$D0,$F0
B184_8C36:
    DEC $0C13,X                 ; 8C36
    BNE B184_8C4D               ; 8C39
    LDY #$00                    ; 8C3B
    LDA $0C37,X                 ; 8C3D
    STA $92                     ; 8C40
    LDA $0C3D,X                 ; 8C42
    STA $93                     ; 8C45
    LDA $0C25,X                 ; 8C47
    JMP RunSoundStream          ; 8C4A
B184_8C4D:
    CPX #$02                    ; 8C4D
    BEQ B184_8CC2               ; 8C4F
    BCS B184_8C26               ; 8C51
    LDA $0C25,X                 ; 8C53
    AND #$41                    ; 8C56
    BNE B184_8C26               ; 8C58
    LDA $0CCD,X                 ; 8C5A
    BMI B184_8C83               ; 8C5D
    .byte $BD,$1F,$0C,$85,$94,$BD,$CD,$0C,$29,$10,$F0,$05,$A5,$94,$0A,$85
    .byte $94,$BD,$13,$0C,$38,$E5,$94,$F0,$3A,$B0,$F9,$BD,$25,$0C,$29,$06
    .byte $C9,$06,$F0,$0F
B184_8C83:
    LDA $0C84,X                 ; 8C83
    AND #$10                    ; 8C86
    BEQ B184_8C92               ; 8C88
    .byte $DE,$BF,$0C,$D0,$03,$FE,$BF,$0C
B184_8C92:
    DEC $0CAB,X                 ; 8C92
    BNE B184_8CB1               ; 8C95
    INC $0CAB,X                 ; 8C97
    JSR CheckNoteRelease        ; 8C9A
    LDA $0C25,X                 ; 8C9D
    AND #$06                    ; 8CA0
    TAY                         ; 8CA2
    LDA B184_8749,Y             ; 8CA3
    STA $94                     ; 8CA6
    INY                         ; 8CA8
    LDA B184_8749,Y             ; 8CA9
    STA $95                     ; 8CAC
    JMP ($0094)                 ; 8CAE
B184_8CB1:
    RTS                         ; 8CB1
    .byte $BD,$A3,$0C,$85,$9E,$BD,$A6,$0C,$85,$9F,$20,$D7,$92,$4C,$7A,$8C
B184_8CC2:
    INC $0C76                   ; 8CC2
    LDA $0C76                   ; 8CC5
    AND #$40                    ; 8CC8
    BNE B184_8CED               ; 8CCA
    LDA $0C76                   ; 8CCC
    AND #$0F                    ; 8CCF
    BNE B184_8CED               ; 8CD1
    LDA $0C73,X                 ; 8CD3
    BEQ B184_8CED               ; 8CD6
    CMP #$80                    ; 8CD8
    BCS B184_8CED               ; 8CDA
    LDA $0C9B                   ; 8CDC
    SEC                         ; 8CDF
    SBC #$40                    ; 8CE0
    BCC B184_8CED               ; 8CE2
    STA $0C9B                   ; 8CE4
    STA TRI_LINEAR              ; 8CE7
    JSR SoundRegisterDelay      ; 8CEA
B184_8CED:
    RTS                         ; 8CED
StepVolumeEnvelope:
; reads envelope $0CA9 at position $0CAD from a table (loop commands $FB-$FF), sets the channel volume
    LDA $0CA9,X                 ; 8CEE
    ASL A                       ; 8CF1
    TAY                         ; 8CF2
    LDA B184_87C1,Y             ; 8CF3
    STA $94                     ; 8CF6
    INY                         ; 8CF8
    LDA B184_87C1,Y             ; 8CF9
    STA $95                     ; 8CFC
B184_8CFE:
    LDA $0CAD,X                 ; 8CFE
    TAY                         ; 8D01
    LDA ($94),Y                 ; 8D02
    CMP #$FB                    ; 8D04
    BCS B184_8D63               ; 8D06
    CMP #$10                    ; 8D08
    BCC B184_8D13               ; 8D0A
    LSR A                       ; 8D0C
    LSR A                       ; 8D0D
    LSR A                       ; 8D0E
    LSR A                       ; 8D0F
    STA $0CAB,X                 ; 8D10
B184_8D13:
    INC $0CAD,X                 ; 8D13
    LDA ($94),Y                 ; 8D16
    AND #$0F                    ; 8D18
    BEQ SetChannelVolume        ; 8D1A
    SEC                         ; 8D1C
    SBC $0CD1,X                 ; 8D1D
    BCC B184_8D26               ; 8D20
    BEQ B184_8D26               ; 8D22
    BNE SetChannelVolume        ; 8D24
B184_8D26:
    .byte $A9,$01
SetChannelVolume:
; $0C6D = A, then ApplyChannelVolume
    STA $0C6D,X                 ; 8D28
ApplyChannelVolume:
; volume minus the channel attenuation $0C7F, ORed with the duty $0C79, written to the channel's volume register
    ORA $0C6D,X                 ; 8D2B
    BEQ B184_8D38               ; 8D2E
    SEC                         ; 8D30
    SBC $0C7F,X                 ; 8D31
    BCC B184_8D55               ; 8D34
    BEQ B184_8D55               ; 8D36
B184_8D38:
    STA $94                     ; 8D38
    LDA $0C84,X                 ; 8D3A
    AND #$20                    ; 8D3D
    BNE B184_8D59               ; 8D3F
    LDA $94                     ; 8D41
    ORA $0C79,X                 ; 8D43
B184_8D46:
    JSR GetChannelRegister      ; 8D46
    BCS B184_8D51               ; 8D49
    STA SQ1_VOL,X               ; 8D4B
    JSR SoundRegisterDelay      ; 8D4E
B184_8D51:
    LDX $0C6A                   ; 8D51
    RTS                         ; 8D54
B184_8D55:
    LDA #$01                    ; 8D55
    BNE B184_8D38               ; 8D57
B184_8D59:
    LDA $0CCB,X                 ; 8D59
    AND #$F0                    ; 8D5C
    ORA $94                     ; 8D5E
    JMP B184_8D46               ; 8D60
B184_8D63:
    CMP #$FE                    ; 8D63
    BEQ B184_8D75               ; 8D65
    BCS B184_8DE8               ; 8D67
    .byte $FE,$AD,$0C,$BD,$AD,$0C,$9D,$B1,$0C,$4C,$FE,$8C
B184_8D75:
    INY                         ; 8D75
    INC $0CAF,X                 ; 8D76
    LDA ($94),Y                 ; 8D79
    CMP $0CAF,X                 ; 8D7B
    BNE B184_8D91               ; 8D7E
    LDA #$00                    ; 8D80
    STA $0CAF,X                 ; 8D82
    STA $0CB1,X                 ; 8D85
    INC $0CAD,X                 ; 8D88
    INC $0CAD,X                 ; 8D8B
    JMP B184_8CFE               ; 8D8E
B184_8D91:
    LDA $0CB1,X                 ; 8D91
    STA $0CAD,X                 ; 8D94
    JMP B184_8CFE               ; 8D97
    .byte $DE,$AD,$0C,$30,$49,$DE,$6D,$0C,$30,$06,$BD,$6D,$0C,$4C,$28,$8D
    .byte $FE,$6D,$0C,$60
    LDA $0C25,X                 ; 8DAE
    AND #$02                    ; 8DB1
    BNE B184_8DFF               ; 8DB3
CheckNoteRelease:
; when the note time left $0C13 drops below $0CB3, sets the release bits (bits 1-2 of $0C25)
    LDA $0C25,X                 ; 8DB5
    AND #$06                    ; 8DB8
    CMP #$06                    ; 8DBA
    BEQ B184_8DF2               ; 8DBC
    LDA $0C13,X                 ; 8DBE
    CMP $0CB3,X                 ; 8DC1
    BCS B184_8DF2               ; 8DC4
    LDA $0C25,X                 ; 8DC6
    ORA #$06                    ; 8DC9
    STA $0C25,X                 ; 8DCB
    LDA $0CCB,X                 ; 8DCE
    AND #$0C                    ; 8DD1
    BNE B184_8DF3               ; 8DD3
    JMP B184_8DD8               ; 8DD5
B184_8DD8:
    LDA $0CCB,X                 ; 8DD8
    AND #$02                    ; 8DDB
    BEQ B184_8DE7               ; 8DDD
    .byte $BD,$84,$0C,$09,$20,$9D,$84,$0C
B184_8DE7:
    RTS                         ; 8DE7
B184_8DE8:
    LDA $0C25,X                 ; 8DE8
    ORA #$04                    ; 8DEB
    AND #$FD                    ; 8DED
    STA $0C25,X                 ; 8DEF
B184_8DF2:
    RTS                         ; 8DF2
B184_8DF3:
    LSR A                       ; 8DF3
    LSR A                       ; 8DF4
    STA $94                     ; 8DF5
    JSR B184_8DD8               ; 8DF7
    LDA $94                     ; 8DFA
    JMP SetChannelVolume        ; 8DFC
B184_8DFF:
    LDA $0CCD,X                 ; 8DFF
    BMI B184_8E2E               ; 8E02
    .byte $84,$94,$BD,$CD,$0C,$29,$0F,$85,$96,$BD,$CF,$0C,$38,$E9,$01,$29
    .byte $03,$38,$E5,$96,$29,$03,$E0,$01,$D0,$02,$09,$04,$A8,$B9,$D3,$0C
    .byte $85,$9E,$B9,$DB,$0C,$85,$9F,$20,$AA,$92
B184_8E2E:
    LDA $0CCB,X                 ; 8E2E
    AND #$0C                    ; 8E31
    BNE B184_8DF2               ; 8E33
    LDA $0CA9,X                 ; 8E35
    BMI B184_8E5F               ; 8E38
    LDA $0CAD,X                 ; 8E3A
    BMI B184_8E5F               ; 8E3D
    DEC $0CB9,X                 ; 8E3F
    BEQ B184_8E47               ; 8E42
    JMP StepVolumeEnvelope      ; 8E44
B184_8E47:
    INC $0CD1,X                 ; 8E47
    LDA $0CD1,X                 ; 8E4A
    CMP #$10                    ; 8E4D
    BCC B184_8E56               ; 8E4F
    .byte $A9,$0F,$9D,$D1,$0C
B184_8E56:
    LDA $0CB7,X                 ; 8E56
    STA $0CB9,X                 ; 8E59
    JMP StepVolumeEnvelope      ; 8E5C
B184_8E5F:
    DEC $0CB9,X                 ; 8E5F
    BNE B184_8DF2               ; 8E62
    LDA $0CB7,X                 ; 8E64
    STA $0CB9,X                 ; 8E67
    DEC $0C6D,X                 ; 8E6A
    BMI B184_8E78               ; 8E6D
    LDA #$01                    ; 8E6F
    CMP $0C6D,X                 ; 8E71
    BEQ B184_8E78               ; 8E74
    BCS B184_8E7E               ; 8E76
B184_8E78:
    LDA $0C6D,X                 ; 8E78
    JMP ApplyChannelVolume      ; 8E7B
B184_8E7E:
    INC $0C6D,X                 ; 8E7E
    RTS                         ; 8E81
    .byte $BD,$C3,$0C,$0A,$A8,$B9,$C1,$87,$85,$94,$C8,$B9,$C1,$87,$85,$95
    .byte $BD,$C5,$0C,$A8,$B1,$94,$C9,$FB,$B0,$72,$C9,$10,$90,$07,$4A,$4A
    .byte $4A,$4A,$9D,$BF,$0C,$FE,$C5,$0C,$B1,$94,$29,$0F,$85,$94,$C9,$08
    .byte $B0,$07,$20,$C9,$8E,$20,$DE,$8E,$60,$A9,$10,$38,$E5,$94,$85,$94
    .byte $20,$C9,$8E,$20,$F4,$8E,$60,$BD,$C1,$0C,$AA,$A5,$94,$CA,$F0,$06
    .byte $18,$65,$94,$4C,$CF,$8E,$AE,$6A,$0C,$85,$94,$60,$18,$7D,$A3,$0C
    .byte $85,$9E,$90,$08,$BD,$A6,$0C,$85,$9F,$E6,$9F,$60,$BD,$A6,$0C,$85
    .byte $9F,$60,$BD,$A3,$0C,$38,$E5,$94,$B0,$0A,$85,$9E,$BD,$A6,$0C,$85
    .byte $9F,$C6,$9F,$60,$85,$9E,$BD,$A6,$0C,$85,$9F,$60,$C9,$FE,$F0,$0E
    .byte $B0,$31,$FE,$C5,$0C,$BD,$C5,$0C,$9D,$C7,$0C,$4C,$82,$8E,$C8,$FE
    .byte $C9,$0C,$B1,$94,$DD,$C9,$0C,$D0,$11,$A9,$00,$9D,$C9,$0C,$9D,$C7
    .byte $0C,$FE,$C5,$0C,$FE,$C5,$0C,$4C,$82,$8E,$BD,$C7,$0C,$9D,$C5,$0C
    .byte $4C,$82,$8E,$A9,$FF,$9D,$BF,$0C,$60
RunSoundStream:
; bit 0 of $0C25 picks one of the two command parsers for the stream at ($92)
    LSR A                       ; 8F4B
    BCC B184_8F51               ; 8F4C
    JMP B184_903D               ; 8F4E
B184_8F51:
    LDA $0C6A                   ; 8F51
    CMP #$03                    ; 8F54
    BEQ B184_8F7E               ; 8F56
    LDA ($92),Y                 ; 8F58
    AND #$F0                    ; 8F5A
    CMP #$C0                    ; 8F5C
    BCS B184_8F63               ; 8F5E
    JMP StartNote               ; 8F60
B184_8F63:
    AND #$30                    ; 8F63
    LSR A                       ; 8F65
    LSR A                       ; 8F66
    LSR A                       ; 8F67
    TAX                         ; 8F68
    LDA B184_875D,X             ; 8F69
    STA $94                     ; 8F6C
    INX                         ; 8F6E
    LDA B184_875D,X             ; 8F6F
    STA $95                     ; 8F72
    LDX $0C6A                   ; 8F74
    LDA ($92),Y                 ; 8F77
    AND #$0F                    ; 8F79
    JMP ($0094)                 ; 8F7B
B184_8F7E:
    LDA ($92),Y                 ; 8F7E
    AND #$F0                    ; 8F80
    CMP #$F0                    ; 8F82
    BNE B184_8F94               ; 8F84
    LDA ($92),Y                 ; 8F86
    AND #$0F                    ; 8F88
    CMP #$0B                    ; 8F8A
    BCS B184_8F91               ; 8F8C
    JMP SetNoteDuration         ; 8F8E
B184_8F91:
    JMP RunStreamControl        ; 8F91
B184_8F94:
    CMP #$E0                    ; 8F94
    BEQ B184_8FDA               ; 8F96
    CMP #$D0                    ; 8F98
    BEQ B184_8F9F               ; 8F9A
    JMP SetNoteDuration         ; 8F9C
B184_8F9F:
    LDA ($92),Y                 ; 8F9F
    AND #$0F                    ; 8FA1
    STA $0C1F,X                 ; 8FA3
    LDA $0C25,X                 ; 8FA6
    AND #$7F                    ; 8FA9
    STA $0C25,X                 ; 8FAB
    INY                         ; 8FAE
    JMP B184_8F7E               ; 8FAF
B184_8FB2:
    LDA ($92),Y                 ; 8FB2
    LSR A                       ; 8FB4
    LSR A                       ; 8FB5
    LSR A                       ; 8FB6
    LSR A                       ; 8FB7
    CMP #$0F                    ; 8FB8
    BNE B184_8FC2               ; 8FBA
    LDA #$0F                    ; 8FBC
    STA SND_CHN                 ; 8FBE
    RTS                         ; 8FC1
B184_8FC2:
    CMP #$0C                    ; 8FC2
    BNE B184_8FC7               ; 8FC4
    RTS                         ; 8FC6
B184_8FC7:
    TAX                         ; 8FC7
    LDA $0C28                   ; 8FC8
    BMI B184_9005               ; 8FCB
    LDA B184_8737,X             ; 8FCD
    LDX $0C6A                   ; 8FD0
    CMP #$37                    ; 8FD3
    BCS B184_900C               ; 8FD5
    JMP B184_979F               ; 8FD7
B184_8FDA:
    LDA $0C25,X                 ; 8FDA
    ORA #$80                    ; 8FDD
    STA $0C25,X                 ; 8FDF
    LDA ($92),Y                 ; 8FE2
    AND #$0F                    ; 8FE4
    CMP #$04                    ; 8FE6
    BNE B184_8FF3               ; 8FE8
    LDA #$03                    ; 8FEA
    STA $0C96                   ; 8FEC
B184_8FEF:
    INY                         ; 8FEF
    JMP B184_8F7E               ; 8FF0
B184_8FF3:
    CMP #$03                    ; 8FF3
    BNE B184_8FFC               ; 8FF5
    LDA #$0F                    ; 8FF7
    STA $0C96                   ; 8FF9
B184_8FFC:
    BNE B184_8FEF               ; 8FFC
    LDA #$1B                    ; 8FFE
    .byte $8D,$96,$0C,$D0,$EA
B184_9005:
    TXA                         ; 9005
    CLC                         ; 9006
    ADC $0C96                   ; 9007
    BNE B184_9015               ; 900A
B184_900C:
    SEC                         ; 900C
    SBC #$35                    ; 900D
    STA $0C70                   ; 900F
    LDA $0C70                   ; 9012
B184_9015:
    ASL A                       ; 9015
    ASL A                       ; 9016
    TAX                         ; 9017
    LDA #$0F                    ; 9018
    STA SND_CHN                 ; 901A
    LDA B184_898B,X             ; 901D
    STA DMC_FREQ                ; 9020
    LDA B184_898C,X             ; 9023
    STA DMC_RAW                 ; 9026
    LDA B184_898D,X             ; 9029
    STA DMC_START               ; 902C
    LDA B184_898E,X             ; 902F
    STA DMC_LEN                 ; 9032
    LDA #$1F                    ; 9035
    STA SND_CHN                 ; 9037
    LDX #$03                    ; 903A
    RTS                         ; 903C
B184_903D:
    LDA ($92),Y                 ; 903D
    CMP #$E6                    ; 903F
    BCS B184_9046               ; 9041
    JMP B184_905B               ; 9043
B184_9046:
    CMP #$F0                    ; 9046
    BCC B184_9057               ; 9048
    AND #$0F                    ; 904A
    CMP #$0B                    ; 904C
    BCC B184_9053               ; 904E
    JMP RunStreamControl        ; 9050
B184_9053:
    LDA ($92),Y                 ; 9053
    BNE B184_905B               ; 9055
B184_9057:
    CPX #$05                    ; 9057
    BEQ B184_905B               ; 9059
B184_905B:
    AND #$F0                    ; 905B
    CMP #$00                    ; 905D
    BNE B184_90D4               ; 905F
    LDA ($92),Y                 ; 9061
    AND #$0F                    ; 9063
    BNE B184_906A               ; 9065
    JMP B184_90D4               ; 9067
B184_906A:
    STA $0C1F,X                 ; 906A
    LDA $0C25,X                 ; 906D
    AND #$F9                    ; 9070
    STA $0C25,X                 ; 9072
    INY                         ; 9075
    LDA ($92),Y                 ; 9076
    CPX #$02                    ; 9078
    BEQ B184_90C2               ; 907A
    CPX #$05                    ; 907C
    BNE B184_9088               ; 907E
    LDA #$30                    ; 9080
    STA $0C79,X                 ; 9082
    JMP B184_90CC               ; 9085
B184_9088:
    STA $0C79,X                 ; 9088
    INY                         ; 908B
    LDA ($92),Y                 ; 908C
    CMP #$88                    ; 908E
    BEQ B184_90B5               ; 9090
    LDA $0C25,X                 ; 9092
    ORA #$80                    ; 9095
    STA $0C25,X                 ; 9097
    LDA ($92),Y                 ; 909A
B184_909C:
    CPX #$04                    ; 909C
    BNE B184_90A3               ; 909E
    STA $0C8C                   ; 90A0
B184_90A3:
    JSR GetChannelRegister      ; 90A3
    BCS B184_90AE               ; 90A6
    STA SQ1_SWEEP,X             ; 90A8
    JSR SoundRegisterDelay      ; 90AB
B184_90AE:
    LDX $0C6A                   ; 90AE
    INY                         ; 90B1
B184_90B2:
    JMP B184_903D               ; 90B2
B184_90B5:
    LDA $0C25,X                 ; 90B5
    AND #$7F                    ; 90B8
    STA $0C25,X                 ; 90BA
    LDA #$7F                    ; 90BD
    JMP B184_909C               ; 90BF
B184_90C2:
    STA TRI_LINEAR              ; 90C2
    JSR SoundRegisterDelay      ; 90C5
    INY                         ; 90C8
    JMP B184_903D               ; 90C9
B184_90CC:
    CMP #$00                    ; 90CC
    BNE B184_90B2               ; 90CE
    .byte $C8,$4C,$3D,$90
B184_90D4:
    CPX #$05                    ; 90D4
    BNE B184_90DF               ; 90D6
    LDA ($92),Y                 ; 90D8
    CMP #$10                    ; 90DA
    BNE B184_90DF               ; 90DC
    .byte $C8
B184_90DF:
    LDA $0C1F,X                 ; 90DF
    STA $0C13,X                 ; 90E2
    LDA ($92),Y                 ; 90E5
    CPX #$02                    ; 90E7
    BEQ B184_910E               ; 90E9
    LSR A                       ; 90EB
    LSR A                       ; 90EC
    LSR A                       ; 90ED
    LSR A                       ; 90EE
    STA $0C73,X                 ; 90EF
    CPX #$05                    ; 90F2
    BEQ B184_9100               ; 90F4
    LDA $0C79,X                 ; 90F6
    AND #$10                    ; 90F9
    BEQ B184_912A               ; 90FB
    LDA $0C73,X                 ; 90FD
B184_9100:
    ORA $0C79,X                 ; 9100
B184_9103:
    JSR GetChannelRegister      ; 9103
    BCS B184_910E               ; 9106
    STA SQ1_VOL,X               ; 9108
    JSR SoundRegisterDelay      ; 910B
B184_910E:
    LDX $0C6A                   ; 910E
    LDA ($92),Y                 ; 9111
    AND #$0F                    ; 9113
    CPX #$05                    ; 9115
    BEQ B184_9122               ; 9117
    STA $9F                     ; 9119
    LDA ($92),Y                 ; 911B
    BEQ B184_9122               ; 911D
    INY                         ; 911F
    LDA ($92),Y                 ; 9120
B184_9122:
    STA $9E                     ; 9122
    JSR WriteChannelPeriod      ; 9124
    JMP SaveStreamPointer       ; 9127
B184_912A:
    LDA $0C79,X                 ; 912A
    JMP B184_9103               ; 912D
    .byte $B1,$92,$29,$0F,$AA,$E8,$A9,$00,$8D,$76,$0C,$AD,$75,$0C,$85,$94
    .byte $F0,$17,$C9,$80,$B0,$2A,$E6,$94,$A5,$94,$CA,$F0,$08,$18,$65,$94
    .byte $B0,$07,$4C,$4A,$91,$C9,$80,$90,$02,$A9,$90,$8D,$08,$40,$20,$50
    .byte $97,$8D,$9B,$0C,$AE,$6A,$0C,$BD,$84,$0C,$10,$01,$60,$4C,$0E,$92
    .byte $38,$E9,$80,$4C,$5B,$91
B184_9176:
    LDA #$01                    ; 9176
    STA $0CAB,X                 ; 9178
    LDA $0C73,X                 ; 917B
    JSR SetChannelVolume        ; 917E
    LDA $0CA9,X                 ; 9181
    AND #$0F                    ; 9184
    STA $0CAD,X                 ; 9186
    LDA $0C25,X                 ; 9189
    AND #$BB                    ; 918C
    ORA #$02                    ; 918E
    STA $0C25,X                 ; 9190
    LDA $0C84,X                 ; 9193
    AND #$DF                    ; 9196
    STA $0C84,X                 ; 9198
    JMP B184_920E               ; 919B
B184_919E:
    LDA $0C84,X                 ; 919E
    AND #$DF                    ; 91A1
    STA $0C84,X                 ; 91A3
    LDA $0CCB,X                 ; 91A6
    LSR A                       ; 91A9
    BCC B184_91B4               ; 91AA
    .byte $BD,$84,$0C,$09,$20,$9D,$84,$0C
B184_91B4:
    RTS                         ; 91B4
B184_91B5:
    AND #$7F                    ; 91B5
    STA $96                     ; 91B7
    TXA                         ; 91B9
    SEC                         ; 91BA
    SBC $96                     ; 91BB
    BCS B184_9227               ; 91BD
    SEC                         ; 91BF
    SBC #$E8                    ; 91C0
    TAX                         ; 91C2
    LDA B184_8765,X             ; 91C3
    STA $9E                     ; 91C6
    INX                         ; 91C8
    LDA B184_8765,X             ; 91C9
    STA $9F                     ; 91CC
    JMP B184_9233               ; 91CE
StartNote:
; note command: duration (SetNoteDuration), envelope restart, period from the note table shifted by the octave $0C9D, written by WriteChannelPeriod
    JSR SetNoteDuration         ; 91D1
    CPX #$02                    ; 91D4
    BNE B184_91DB               ; 91D6
    .byte $4C,$30,$91
B184_91DB:
    JSR B184_919E               ; 91DB
    LDA $0CA9,X                 ; 91DE
    BMI B184_9176               ; 91E1
    LDA #$00                    ; 91E3
    STA $0CD1,X                 ; 91E5
    STA $0CAD,X                 ; 91E8
    STA $0CB1,X                 ; 91EB
    STA $0CAF,X                 ; 91EE
    STA $0CAB,X                 ; 91F1
    INC $0CAB,X                 ; 91F4
    STY $96                     ; 91F7
    JSR StepVolumeEnvelope      ; 91F9
    LDY $96                     ; 91FC
    LDA $0C25,X                 ; 91FE
    AND #$B9                    ; 9201
    STA $0C25,X                 ; 9203
    LDA $0C84,X                 ; 9206
    AND #$DF                    ; 9209
    STA $0C84,X                 ; 920B
B184_920E:
    LDA ($92),Y                 ; 920E
    AND #$F0                    ; 9210
    LSR A                       ; 9212
    LSR A                       ; 9213
    LSR A                       ; 9214
    TAX                         ; 9215
    TYA                         ; 9216
    PHA                         ; 9217
    LDY $0C6A                   ; 9218
    LDA $0CA0,Y                 ; 921B
    BEQ B184_9228               ; 921E
    BMI B184_91B5               ; 9220
    TXA                         ; 9222
    CLC                         ; 9223
    ADC $0CA0,Y                 ; 9224
B184_9227:
    TAX                         ; 9227
B184_9228:
    LDA B184_877D,X             ; 9228
    STA $9E                     ; 922B
    INX                         ; 922D
    LDA B184_877D,X             ; 922E
    STA $9F                     ; 9231
B184_9233:
    PLA                         ; 9233
    TAY                         ; 9234
    LDX $0C6A                   ; 9235
    LDA $0C9D,X                 ; 9238
    TAX                         ; 923B
B184_923C:
    CPX #$05                    ; 923C
    BEQ B184_9247               ; 923E
    LSR $9F                     ; 9240
    ROR $9E                     ; 9242
    INX                         ; 9244
    BNE B184_923C               ; 9245
B184_9247:
    LDX $0C6A                   ; 9247
    LDA $9E                     ; 924A
    STA $0CA3,X                 ; 924C
    LDA $9F                     ; 924F
    STA $0CA6,X                 ; 9251
    CPX #$02                    ; 9254
    BEQ B184_9273               ; 9256
    LDA $0CCD,X                 ; 9258
    BMI B184_9260               ; 925B
    .byte $20,$D7,$92
B184_9260:
    LDA $0C84,X                 ; 9260
    AND #$10                    ; 9263
    BEQ B184_9273               ; 9265
    .byte $BD,$BD,$0C,$D0,$07,$98,$48,$20,$82,$8E,$68,$A8
B184_9273:
    JSR WriteChannelPeriod      ; 9273
    JMP SaveStreamPointer       ; 9276
WriteChannelPeriod:
; period $9E/$9F to the channel's period registers (high byte only when it changed)
    CPX #$05                    ; 9279
    BEQ B184_92AA               ; 927B
    JSR ApplyPitchOffset        ; 927D
    CPX #$02                    ; 9280
    BEQ B184_92AA               ; 9282
    LDA $0C84,X                 ; 9284
    AND #$10                    ; 9287
    BEQ B184_9293               ; 9289
    .byte $BD,$BF,$0C,$C9,$FF,$D0,$01,$60
B184_9293:
    LDA $9F                     ; 9293
    CMP $0C67,X                 ; 9295
    BNE B184_92AC               ; 9298
    LDA $0C25,X                 ; 929A
    AND #$81                    ; 929D
    CMP #$81                    ; 929F
    BEQ B184_92AA               ; 92A1
    LDA $0C79,X                 ; 92A3
    AND #$10                    ; 92A6
    BNE B184_92BC               ; 92A8
B184_92AA:
    LDA $9F                     ; 92AA
B184_92AC:
    STA $0C67,X                 ; 92AC
    ORA #$08                    ; 92AF
    JSR GetChannelRegister      ; 92B1
    BCS B184_92BC               ; 92B4
    STA SQ1_HI,X                ; 92B6
    JSR SoundRegisterDelay      ; 92B9
B184_92BC:
    LDA $9E                     ; 92BC
    LDX $0C6A                   ; 92BE
    CPX #$02                    ; 92C1
    BCS B184_92C8               ; 92C3
    STA $0CBB,X                 ; 92C5
B184_92C8:
    JSR GetChannelRegister      ; 92C8
    BCS B184_92D3               ; 92CB
    STA SQ1_LO,X                ; 92CD
    JSR SoundRegisterDelay      ; 92D0
B184_92D3:
    LDX $0C6A                   ; 92D3
    RTS                         ; 92D6
    .byte $84,$94,$BD,$CF,$0C,$E0,$01,$D0,$02,$09,$04,$A8,$A5,$9F,$99,$DB
    .byte $0C,$A5,$9E,$99,$D3,$0C,$BD,$CD,$0C,$29,$40,$F0,$1B,$BD,$CD,$0C
    .byte $29,$BF,$9D,$CD,$0C,$A9,$03,$85,$96,$C8,$A5,$9F,$99,$DB,$0C,$A5
    .byte $9E,$99,$D3,$0C,$C6,$96,$D0,$F1,$A4,$94,$FE,$CF,$0C,$BD,$CF,$0C
    .byte $29,$03,$9D,$CF,$0C,$60
ApplyPitchOffset:
; adds the channel's pitch offset $0C98 (bit 7 picks the direction) to the period $9E/$9F
    LDA $0C98,X                 ; 931D
    STA $94                     ; 9320
    BEQ B184_9335               ; 9322
    .byte $10,$10,$29,$7F,$85,$94,$A5,$9E,$18,$65,$94,$85,$9E,$90,$02,$E6
    .byte $9F
B184_9335:
    RTS                         ; 9335
    .byte $A5,$9E,$38,$E5,$94,$85,$9E,$B0,$02,$C6,$9F,$60
B184_9342:
    JSR SaveStreamPointer       ; 9342
    DEY                         ; 9345
    JMP B184_8FB2               ; 9346
SetNoteDuration:
; note time $0C13 = $0C1F times the command's low nibble; sets the release time $0CB3
    LDA ($92),Y                 ; 9349
    AND #$0F                    ; 934B
B184_934D:
    STA $94                     ; 934D
    BEQ B184_935E               ; 934F
    LDA $0C1F,X                 ; 9351
B184_9354:
    CLC                         ; 9354
    ADC $0C1F,X                 ; 9355
    DEC $94                     ; 9358
    BNE B184_9354               ; 935A
    BEQ B184_9361               ; 935C
B184_935E:
    LDA $0C1F,X                 ; 935E
B184_9361:
    STA $0C13,X                 ; 9361
    CPX #$02                    ; 9364
    BCS B184_9383               ; 9366
    LDA $0C84,X                 ; 9368
    AND #$10                    ; 936B
    BEQ B184_9383               ; 936D
    .byte $BD,$BD,$0C,$9D,$BF,$0C,$FE,$BF,$0C,$A9,$00,$9D,$C5,$0C,$9D,$C9
    .byte $0C,$9D,$C7,$0C
B184_9383:
    CPX #$02                    ; 9383
    BEQ B184_9399               ; 9385
    CPX #$03                    ; 9387
    BEQ B184_9342               ; 9389
    LDA $0CB5,X                 ; 938B
    JSR ScaleNoteTime           ; 938E
    STA $0CB3,X                 ; 9391
    LDA #$01                    ; 9394
    STA $0CB9,X                 ; 9396
B184_9399:
    RTS                         ; 9399
ScaleNoteTime:
; ($0C13 times the low nibble of A) divided by 16
    AND #$0F                    ; 939A
    STA $94                     ; 939C
    LDA #$00                    ; 939E
    STA $96                     ; 93A0
    STA $97                     ; 93A2
B184_93A4:
    DEC $94                     ; 93A4
    BMI B184_93B6               ; 93A6
    CLC                         ; 93A8
    LDA $0C13,X                 ; 93A9
    ADC $96                     ; 93AC
    STA $96                     ; 93AE
    BCC B184_93A4               ; 93B0
    .byte $E6,$97,$D0,$EE
B184_93B6:
    ASL A                       ; 93B6
    ROL $97                     ; 93B7
    ASL A                       ; 93B9
    ROL $97                     ; 93BA
    ASL A                       ; 93BC
    ROL $97                     ; 93BD
    ASL A                       ; 93BF
    ROL $97                     ; 93C0
    LDA $97                     ; 93C2
    RTS                         ; 93C4
GetChannelRegister:
; X = APU register offset of channel X (from a table); carry set when channel 0 is overridden by channel 4 ($0C1D)
    PHA                         ; 93C5
    CPX #$00                    ; 93C6
    BEQ B184_93D1               ; 93C8
B184_93CA:
    CLC                         ; 93CA
B184_93CB:
    LDA B184_8743,X             ; 93CB
    TAX                         ; 93CE
    PLA                         ; 93CF
    RTS                         ; 93D0
B184_93D1:
    LDA $0C1D                   ; 93D1
    BEQ B184_93CA               ; 93D4
    SEC                         ; 93D6
    BNE B184_93CB               ; 93D7
    JSR B184_934D               ; 93D9
    LDA #$00                    ; 93DC
    CPX #$02                    ; 93DE
    BNE B184_93E8               ; 93E0
    .byte $20,$ED,$96,$4C,$F5,$93
B184_93E8:
    LDA #$30                    ; 93E8
    JSR GetChannelRegister      ; 93EA
    BCS B184_93F5               ; 93ED
    STA SQ1_VOL,X               ; 93EF
    JSR SoundRegisterDelay      ; 93F2
B184_93F5:
    LDX $0C6A                   ; 93F5
    LDA $0C25,X                 ; 93F8
    ORA #$40                    ; 93FB
    STA $0C25,X                 ; 93FD
    JMP SaveStreamPointer       ; 9400
    STA $0C1F,X                 ; 9403
    INY                         ; 9406
    LDA ($92),Y                 ; 9407
    CPX #$02                    ; 9409
    BEQ B184_9462               ; 940B
    AND #$F0                    ; 940D
    STA $0C79,X                 ; 940F
    LDA ($92),Y                 ; 9412
    AND #$0F                    ; 9414
    STA $0C73,X                 ; 9416
    INY                         ; 9419
    LDA ($92),Y                 ; 941A
    AND #$40                    ; 941C
    BNE B184_9425               ; 941E
    LDA ($92),Y                 ; 9420
    JMP B184_9431               ; 9422
B184_9425:
    LDA $0C84,X                 ; 9425
    ORA #$80                    ; 9428
    STA $0C84,X                 ; 942A
    LDA ($92),Y                 ; 942D
    AND #$BF                    ; 942F
B184_9431:
    STA $0CA9,X                 ; 9431
    BPL B184_943A               ; 9434
    .byte $A9,$00,$F0,$03
B184_943A:
    LDA $0C73,X                 ; 943A
    STA $0C7F,X                 ; 943D
    INY                         ; 9440
    LDA ($92),Y                 ; 9441
    AND #$0F                    ; 9443
    STA $0CB5,X                 ; 9445
    LDA ($92),Y                 ; 9448
    LSR A                       ; 944A
    LSR A                       ; 944B
    LSR A                       ; 944C
    LSR A                       ; 944D
    STA $0CB7,X                 ; 944E
    LDA $0CB7,X                 ; 9451
    BNE B184_945B               ; 9454
    .byte $A9,$01,$9D,$B7,$0C
B184_945B:
    STA $0CB9,X                 ; 945B
    INY                         ; 945E
    JMP B184_8F51               ; 945F
B184_9462:
    STA $0C75                   ; 9462
    INY                         ; 9465
    JMP B184_8F51               ; 9466
    STA $94                     ; 9469
    LDA $0C84,X                 ; 946B
    AND #$7F                    ; 946E
    STA $0C84,X                 ; 9470
    LDA $94                     ; 9473
    CMP #$06                    ; 9475
    BCS B184_9480               ; 9477
    STA $0C9D,X                 ; 9479
    INY                         ; 947C
    JMP B184_8F51               ; 947D
B184_9480:
    AND #$0F                    ; 9480
    SEC                         ; 9482
    SBC #$06                    ; 9483
    ASL A                       ; 9485
    TAX                         ; 9486
    LDA B184_9498,X             ; 9487
    STA $94                     ; 948A
    INX                         ; 948C
    LDA B184_9498,X             ; 948D
    STA $95                     ; 9490
    LDX $0C6A                   ; 9492
    JMP ($0094)                 ; 9495
B184_9498:
    .byte $AC,$94,$C3,$94,$D5,$94,$D9,$94,$0B,$95,$1E,$95,$6E,$95,$9E,$95
    .byte $AB,$95,$9E,$95,$C8,$B1,$92,$9D,$1F,$0C,$BD,$84,$0C,$10,$08,$BD
    .byte $1F,$0C,$29,$0F,$9D,$1F,$0C,$C8,$4C,$51,$8F,$C8,$B1,$92,$9D,$A9
    .byte $0C,$BD,$84,$0C,$29,$7F,$9D,$84,$0C,$C8,$4C,$51,$8F,$C8,$4C,$41
    .byte $94
    INY                         ; 94D9
    LDA ($92),Y                 ; 94DA
    BEQ B184_94F3               ; 94DC
    AND #$0F                    ; 94DE
    BEQ B184_9503               ; 94E0
    .byte $B1,$92,$9D,$CB,$0C,$BD,$84,$0C,$09,$20,$9D,$84,$0C
B184_94EF:
    INY                         ; 94EF
    JMP B184_8F51               ; 94F0
B184_94F3:
    LDA $0C84,X                 ; 94F3
    AND #$DF                    ; 94F6
    STA $0C84,X                 ; 94F8
    LDA #$00                    ; 94FB
    STA $0CCB,X                 ; 94FD
    JMP B184_94EF               ; 9500
B184_9503:
    LDA ($92),Y                 ; 9503
    STA $0C79,X                 ; 9505
    JMP B184_94EF               ; 9508
    INY                         ; 950B
    LDA ($92),Y                 ; 950C
    BMI B184_9518               ; 950E
    ASL A                       ; 9510
B184_9511:
    STA $0CA0,X                 ; 9511
    INY                         ; 9514
    JMP B184_8F51               ; 9515
B184_9518:
    ASL A                       ; 9518
    ORA #$80                    ; 9519
    JMP B184_9511               ; 951B
    .byte $C8,$B1,$92,$F0,$3F,$38,$E9,$50,$9D,$C3,$0C,$BD,$84,$0C,$09,$10
    .byte $9D,$84,$0C,$C8,$B1,$92,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$94,$C6,$94,$F0,$0D,$BD,$1F,$0C,$18,$7D,$1F,$0C,$C6,$94,$D0
    .byte $F9,$F0,$03,$BD,$1F,$0C,$9D,$BD,$0C,$B1,$92,$29,$0F,$9D,$C1,$0C
    .byte $C8,$4C,$51,$8F,$BD,$84,$0C,$29,$EF,$9D,$84,$0C,$C8,$4C,$51,$8F
    .byte $C8,$BD,$84,$0C,$10,$08,$B1,$92,$29,$0F,$F0,$1D,$D0,$04,$B1,$92
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$CD,$0C
    .byte $A9,$00,$9D,$CF,$0C,$C8,$4C,$51,$8F,$A9,$80,$9D,$CD,$0C,$D0,$F5
    .byte $C8,$B1,$92,$9D,$98,$0C,$BD,$25,$0C,$C8,$4C,$51,$8F,$C8,$B1,$92
    .byte $8D,$7C,$0C,$A9,$00,$8D,$82,$0C,$C8,$4C,$51,$8F
B184_95BA:
    LDA $0C43,X                 ; 95BA
    STA $0C37,X                 ; 95BD
    LDA $0C49,X                 ; 95C0
    STA $0C3D,X                 ; 95C3
    JMP B184_95FC               ; 95C6
B184_95C9:
    INY                         ; 95C9
    LDA ($92),Y                 ; 95CA
    CMP #$FF                    ; 95CC
    BNE B184_95F2               ; 95CE
    INY                         ; 95D0
    LDA ($92),Y                 ; 95D1
    STA $0C37,X                 ; 95D3
    STA $94                     ; 95D6
    INY                         ; 95D8
    LDA ($92),Y                 ; 95D9
    STA $0C3D,X                 ; 95DB
    STA $93                     ; 95DE
    LDA $94                     ; 95E0
    STA $92                     ; 95E2
    LDY #$00                    ; 95E4
B184_95E6:
    LDA $0C25,X                 ; 95E6
    LSR A                       ; 95E9
    BCS B184_95EF               ; 95EA
    JMP B184_8F51               ; 95EC
B184_95EF:
    JMP B184_903D               ; 95EF
B184_95F2:
    INC $0C2B,X                 ; 95F2
    CMP $0C2B,X                 ; 95F5
    BEQ B184_960A               ; 95F8
    BCS B184_95BA               ; 95FA
B184_95FC:
    LDY #$00                    ; 95FC
    LDA $0C37,X                 ; 95FE
    STA $92                     ; 9601
    LDA $0C3D,X                 ; 9603
    STA $93                     ; 9606
    BNE B184_95E6               ; 9608
B184_960A:
    LDA #$00                    ; 960A
    STA $0C2B,X                 ; 960C
    LDA $0C25,X                 ; 960F
    AND #$F7                    ; 9612
    STA $0C25,X                 ; 9614
    INY                         ; 9617
    TYA                         ; 9618
    CLC                         ; 9619
    ADC $92                     ; 961A
    STA $92                     ; 961C
    LDA #$00                    ; 961E
    TAY                         ; 9620
    ADC $93                     ; 9621
    STA $93                     ; 9623
    LDA $0C25,X                 ; 9625
    LSR A                       ; 9628
    BCS B184_962E               ; 9629
    .byte $4C,$51,$8F
B184_962E:
    LDA $0C25,X                 ; 962E
    AND #$FB                    ; 9631
    STA $0C25,X                 ; 9633
    JMP B184_903D               ; 9636
RunStreamControl:
; stream commands $FB-$FF: loop start/count, call, return, end
    CMP #$0E                    ; 9639
    BEQ B184_95C9               ; 963B
    BCC B184_9642               ; 963D
    JMP EndSoundChannel         ; 963F
B184_9642:
    CMP #$0D                    ; 9642
    BEQ B184_967F               ; 9644
    CMP #$0C                    ; 9646
    BEQ B184_9673               ; 9648
    CMP #$0B                    ; 964A
    BEQ B184_9659               ; 964C
    .byte $B1,$92,$29,$0F,$9D,$7F,$0C,$C8,$4C,$51,$8F
B184_9659:
    INY                         ; 9659
    TYA                         ; 965A
    CLC                         ; 965B
    ADC $92                     ; 965C
    STA $0C43,X                 ; 965E
    LDA #$00                    ; 9661
    ADC $93                     ; 9663
    STA $0C49,X                 ; 9665
    LDA $0C25,X                 ; 9668
    ORA #$08                    ; 966B
    STA $0C25,X                 ; 966D
    JMP RunSoundStream          ; 9670
B184_9673:
    INY                         ; 9673
    LDA $0C25,X                 ; 9674
    AND #$DF                    ; 9677
    STA $0C25,X                 ; 9679
    JMP RunSoundStream          ; 967C
B184_967F:
    LDA $0C25,X                 ; 967F
    AND #$20                    ; 9682
    BEQ B184_9689               ; 9684
    JMP B184_96A7               ; 9686
B184_9689:
    JSR ReadStreamPointer       ; 9689
    INY                         ; 968C
    TYA                         ; 968D
    CLC                         ; 968E
    ADC $92                     ; 968F
    STA $0C5B,X                 ; 9691
    LDA #$00                    ; 9694
    TAY                         ; 9696
    ADC $93                     ; 9697
    STA $0C61,X                 ; 9699
    LDA $0C25,X                 ; 969C
    ORA #$20                    ; 969F
    STA $0C25,X                 ; 96A1
    JMP B184_95FC               ; 96A4
B184_96A7:
    LDA $0C5B,X                 ; 96A7
    STA $92                     ; 96AA
    LDA $0C61,X                 ; 96AC
    STA $93                     ; 96AF
    LDA $0C25,X                 ; 96B1
    AND #$DF                    ; 96B4
    STA $0C25,X                 ; 96B6
    LDY #$00                    ; 96B9
    JMP RunSoundStream          ; 96BB
EndSoundChannel:
; clears $0C19,X and jumps through the channel's end handler table
    LDA $0C19,X                 ; 96BE
    STA $96                     ; 96C1
    LDA #$00                    ; 96C3
    STA $0C19,X                 ; 96C5
    TXA                         ; 96C8
    ASL A                       ; 96C9
    TAX                         ; 96CA
    LDA B184_8751,X             ; 96CB
    STA $94                     ; 96CE
    INX                         ; 96D0
    LDA B184_8751,X             ; 96D1
    STA $95                     ; 96D4
    LDX $0C6A                   ; 96D6
    JMP ($0094)                 ; 96D9
    LDA #$30                    ; 96DC
    JSR GetChannelRegister      ; 96DE
    BCS B184_96E9               ; 96E1
    STA SQ1_VOL,X               ; 96E3
    JSR SoundRegisterDelay      ; 96E6
B184_96E9:
    LDX $0C6A                   ; 96E9
    RTS                         ; 96EC
    .byte $A9,$0B,$8D,$15,$40,$A9,$00,$8D,$08,$40,$A9,$0F,$8D,$15,$40,$60
    LDX $0C6F                   ; 96FD
    LDA #$30                    ; 9700
    STA SQ1_VOL,X               ; 9702
    JSR SoundRegisterDelay      ; 9705
    LDA #$7F                    ; 9708
    STA SQ1_SWEEP,X             ; 970A
    JSR SoundRegisterDelay      ; 970D
    LDA $0C29                   ; 9710
    AND #$F9                    ; 9713
    STA $0C29                   ; 9715
    STX $0C9C                   ; 9718
    LDA $0C19,X                 ; 971B
    BEQ B184_9726               ; 971E
    LDY $0C6F                   ; 9720
    JSR B184_8BC1               ; 9723
B184_9726:
    LDX $0C6A                   ; 9726
    RTS                         ; 9729
    .byte $A9,$30,$8D,$0C,$40,$20,$50,$97,$60
SaveStreamPointer:
; stores ($92)+Y+1 as the channel's stream pointer $0C37/$0C3D
    INY                         ; 9733
    TYA                         ; 9734
    CLC                         ; 9735
    ADC $92                     ; 9736
    STA $0C37,X                 ; 9738
    LDA #$00                    ; 973B
    ADC $93                     ; 973D
    STA $0C3D,X                 ; 973F
    RTS                         ; 9742
ReadStreamPointer:
; next two stream bytes to the channel's stream pointer $0C37/$0C3D
    INY                         ; 9743
    LDA ($92),Y                 ; 9744
    STA $0C37,X                 ; 9746
    INY                         ; 9749
    LDA ($92),Y                 ; 974A
    STA $0C3D,X                 ; 974C
    RTS                         ; 974F
SoundRegisterDelay:
; ten NOPs; called after every APU register write
    NOP                         ; 9750
    NOP                         ; 9751
    NOP                         ; 9752
    NOP                         ; 9753
    NOP                         ; 9754
    NOP                         ; 9755
    NOP                         ; 9756
    NOP                         ; 9757
    NOP                         ; 9758
    NOP                         ; 9759
    RTS                         ; 975A
UpdateSound:
; called by the NMI: power/idle checks, then sound request $0CDF ($FF none, $FE stop all, else StartSoundRequest), UpdateSoundChannels
    JSR B184_97C0               ; 975B
    LDA $0CDF                   ; 975E
    CMP #$FF                    ; 9761
    BEQ B184_9771               ; 9763
    CMP #$FE                    ; 9765
    BEQ B184_9775               ; 9767
    JSR StartSoundRequest       ; 9769
    LDA #$FF                    ; 976C
    STA $0CDF                   ; 976E
B184_9771:
    JSR UpdateSoundChannels     ; 9771
    RTS                         ; 9774
B184_9775:
    LDA #$00                    ; 9775
    STA $0C19                   ; 9777
    STA $0C1A                   ; 977A
    STA $0C1B                   ; 977D
    STA $0C1C                   ; 9780
    STA $0C1D                   ; 9783
    STA $0C1E                   ; 9786
    JSR SilenceAPU              ; 9789
    JSR UpdateSoundChannels     ; 978C
    LDA #$FF                    ; 978F
    STA $0CDF                   ; 9791
    RTS                         ; 9794
StartSoundRequest:
; sound request $0CDF through a table to StartSound
    LDY $0CDF                   ; 9795
    LDA B184_8A18,Y             ; 9798
    JSR StartSound              ; 979B
    RTS                         ; 979E
B184_979F:
    STA $0CDD                   ; 979F
    LDA #$3D                    ; 97A2
    JSR B184_97B1               ; 97A4
    LDA $0CDD                   ; 97A7
    JSR StartSound              ; 97AA
    TAY                         ; 97AD
    LDA #$07                    ; 97AE
    RTS                         ; 97B0
B184_97B1:
    LDY #$31                    ; 97B1
    CMP #$32                    ; 97B3
    BEQ B184_97BD               ; 97B5
    CMP #$36                    ; 97B7
    BEQ B184_97BD               ; 97B9
    LDY #$3D                    ; 97BB
B184_97BD:
    LDA #$07                    ; 97BD
    RTS                         ; 97BF
B184_97C0:
    JSR CheckPowerButton        ; 97C0
    JSR CheckIdlePowerOff       ; 97C3
    RTS                         ; 97C6
CheckPowerButton:
; on a change of $412C bit 7: a short press jumps to ReturnToMenu, a hold of $0FF4 frames writes $411C (power off) and clears the signature $0FFC-$0FFF
    LDA $0FF0                   ; 97C7
    EOR VT_412C                 ; 97CA
    AND #$80                    ; 97CD
    BEQ B184_9805               ; 97CF
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$1F,$AD
    .byte $F1,$0F,$CD,$F4,$0F,$B0,$03,$4C,$07,$E0,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F,$60,$A9,$00
    .byte $8D,$F1,$0F,$60
B184_9805:
    LDA $0FF0                   ; 9805
    BEQ B184_9814               ; 9808
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
B184_9814:
    RTS                         ; 9814
CheckIdlePowerOff:
; idle counter $0FF2/$0FF3 reset by any held button; past $0FF6/$0FF7 writes $411C (power off) and clears the signature
    LDA VT_412C                 ; 9815
    AND #$80                    ; 9818
    BNE B184_985F               ; 981A
    LDA PadHeld                 ; 981C
    BEQ B184_9829               ; 981E
    LDA #$00                    ; 9820
    STA $0FF2                   ; 9822
    STA $0FF3                   ; 9825
    RTS                         ; 9828
B184_9829:
    LDA $0FF2                   ; 9829
    CLC                         ; 982C
    ADC #$01                    ; 982D
    STA $0FF2                   ; 982F
    LDA $0FF3                   ; 9832
    ADC #$00                    ; 9835
    STA $0FF3                   ; 9837
    LDA $0FF3                   ; 983A
    CMP $0FF7                   ; 983D
    BCC B184_985F               ; 9840
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$13,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F
B184_985F:
    RTS                         ; 985F
    .incbin "baserom.bin", $309860, $07A0   ; 20% read by CPU
