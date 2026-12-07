; Jewels -- bank $1BC, file $378000-$379FFF, CPU $8000-$9FFF
; code 2521 bytes, CPU data 540, graphics 1344, untouched 4427
.segment "BANK_1BC"

    .incbin "baserom.bin", $378000, $0A00   ; 52% drawn as graphics
StopAllSoundChannels:
; clears the six channel flags, then SilenceApu
    LDA #$00                    ; 8A00
    STX $94                     ; 8A02
    TAX                         ; 8A04
B1BC_8A05:
    STA $0E19,X                 ; 8A05
    INX                         ; 8A08
    CPX #$06                    ; 8A09
    BCC B1BC_8A05               ; 8A0B
    STA $0E7C                   ; 8A0D
    LDX $94                     ; 8A10
SilenceApu:
; SND_CHN, triangle off, volume $30 on the squares and noise, sweep $7F
    LDA #$0B                    ; 8A12
    STA SND_CHN                 ; 8A14
    LDA #$00                    ; 8A17
    STA TRI_LINEAR              ; 8A19
    LDA #$0F                    ; 8A1C
    STA SND_CHN                 ; 8A1E
    LDA #$30                    ; 8A21
    STA SQ1_VOL                 ; 8A23
    JSR SoundDelay              ; 8A26
    STA SQ2_VOL                 ; 8A29
    JSR SoundDelay              ; 8A2C
    STA NOISE_VOL               ; 8A2F
    JSR SoundDelay              ; 8A32
    LDA #$7F                    ; 8A35
    JSR SoundDelay              ; 8A37
    STA SQ1_SWEEP               ; 8A3A
    JSR SoundDelay              ; 8A3D
    STA SQ2_SWEEP               ; 8A40
    RTS                         ; 8A43
PlaySound:
; A = sound number; numbers from $37 take another path
    STA $0E70                   ; 8A44
    CMP #$37                    ; 8A47
    BCC B1BC_8A4E               ; 8A49
    .byte $4C,$66,$8F
B1BC_8A4E:
    CMP #$28                    ; 8A4E
    BCC B1BC_8A55               ; 8A50
    JSR StopAllSoundChannels    ; 8A52
B1BC_8A55:
    JMP B1BC_8A58               ; 8A55
B1BC_8A58:
    STX $96                     ; 8A58
    STY $97                     ; 8A5A
    LDA $0E70                   ; 8A5C
    ASL A                       ; 8A5F
    TAY                         ; 8A60
    LDA B1BC_9ACB,Y             ; 8A61
    STA $9A                     ; 8A64
    INY                         ; 8A66
    LDA B1BC_9ACB,Y             ; 8A67
    STA $9B                     ; 8A6A
    LDY #$00                    ; 8A6C
    LDA ($9A),Y                 ; 8A6E
    STA $9C                     ; 8A70
B1BC_8A72:
    INY                         ; 8A72
    LDA ($9A),Y                 ; 8A73
    TAX                         ; 8A75
    LDA $0E70                   ; 8A76
    CMP $0E19,X                 ; 8A79
    BCS B1BC_8A83               ; 8A7C
    INY                         ; 8A7E
    INY                         ; 8A7F
    JMP B1BC_8AE9               ; 8A80
B1BC_8A83:
    INY                         ; 8A83
    LDA ($9A),Y                 ; 8A84
    STA $0E37,X                 ; 8A86
    STA $98                     ; 8A89
    INY                         ; 8A8B
    LDA ($9A),Y                 ; 8A8C
    STA $0E3D,X                 ; 8A8E
    STA $99                     ; 8A91
    LDA #$00                    ; 8A93
    STA $0E2B,X                 ; 8A95
    LDA #$01                    ; 8A98
    STA $0E13,X                 ; 8A9A
    CPX #$03                    ; 8A9D
    BEQ B1BC_8ACD               ; 8A9F
    LDA #$F8                    ; 8AA1
    STA $0E67,X                 ; 8AA3
    CPX #$05                    ; 8AA6
    BEQ B1BC_8ACD               ; 8AA8
    LDA #$00                    ; 8AAA
    STA $0E84,X                 ; 8AAC
    STA $0E7F,X                 ; 8AAF
    STA $0E98,X                 ; 8AB2
    CPX #$04                    ; 8AB5
    BEQ B1BC_8ACD               ; 8AB7
    STA $0EA0,X                 ; 8AB9
    CPX #$02                    ; 8ABC
    BEQ B1BC_8ACD               ; 8ABE
    STA $0ECB,X                 ; 8AC0
    LDA #$01                    ; 8AC3
    STA $0EBF,X                 ; 8AC5
    LDA #$80                    ; 8AC8
    STA $0ECD,X                 ; 8ACA
B1BC_8ACD:
    STY $94                     ; 8ACD
    LDY #$00                    ; 8ACF
    LDA ($98),Y                 ; 8AD1
    INY                         ; 8AD3
    CMP #$10                    ; 8AD4
    BCC B1BC_8ADD               ; 8AD6
    CPX #$04                    ; 8AD8
    BEQ B1BC_8ADD               ; 8ADA
    DEY                         ; 8ADC
B1BC_8ADD:
    TYA                         ; 8ADD
    STA $0E25,X                 ; 8ADE
    LDY $94                     ; 8AE1
    LDA $0E70                   ; 8AE3
    STA $0E19,X                 ; 8AE6
B1BC_8AE9:
    DEC $9C                     ; 8AE9
    BMI B1BC_8AF0               ; 8AEB
    JMP B1BC_8A72               ; 8AED
B1BC_8AF0:
    LDX $96                     ; 8AF0
    LDY $97                     ; 8AF2
    RTS                         ; 8AF4
    .byte $8D,$6F,$0E,$C9,$00,$F0,$03,$4C,$12,$8A,$AD,$1D,$0E,$D0,$0C,$AD
    .byte $19,$0E,$F0,$07,$A2,$00,$A0,$00,$20,$1B,$8B,$60
B1BC_8B11:
    LDA #$30                    ; 8B11
    STA SQ1_VOL,X               ; 8B13
    JSR SoundDelay              ; 8B16
    BNE B1BC_8B2D               ; 8B19
B1BC_8B1B:
    LDA $0E25,X                 ; 8B1B
    AND #$41                    ; 8B1E
    ORA $0E7B                   ; 8B20
    BNE B1BC_8B11               ; 8B23
    LDA $0E6D,X                 ; 8B25
    JSR B1BC_8C85               ; 8B28
    LDX #$00                    ; 8B2B
B1BC_8B2D:
    LDA $0EBB,X                 ; 8B2D
    STA SQ1_LO,Y                ; 8B30
    JSR SoundDelay              ; 8B33
    LDA $0E67,X                 ; 8B36
    ORA #$08                    ; 8B39
    STA SQ1_HI,Y                ; 8B3B
    JMP SoundDelay              ; 8B3E
    .byte $AD,$7C,$0E,$F0,$11,$EE,$82,$0E,$AD,$82,$0E,$CD,$7C,$0E,$D0,$06
    .byte $A9,$00,$8D,$82,$0E,$60,$AD,$12,$0E,$CD,$7B,$0E,$F0,$03,$20,$F5
    .byte $8A
UpdateSoundChannels:
; for each of the six channels whose flag is set: UpdateSoundChannel
    LDX #$00                    ; 8B62
    LDY #$00                    ; 8B64
B1BC_8B66:
    STX $0E6A                   ; 8B66
    STY $0E6F                   ; 8B69
    LDA $0E19,X                 ; 8B6C
    BEQ B1BC_8B74               ; 8B6F
    JSR UpdateSoundChannel      ; 8B71
B1BC_8B74:
    INX                         ; 8B74
    CPX #$06                    ; 8B75
    BEQ B1BC_8B80               ; 8B77
    LDA B1BC_97C6,X             ; 8B79
    TAY                         ; 8B7C
    JMP B1BC_8B66               ; 8B7D
B1BC_8B80:
    RTS                         ; 8B80
UpdateSoundChannel:
; one channel of the sound driver
    JSR B1BC_970B               ; 8B81
    LDA $0E7B                   ; 8B84
    BEQ B1BC_8B90               ; 8B87
    .byte $BD,$19,$0E,$C9,$27,$D0,$F0
B1BC_8B90:
    DEC $0E13,X                 ; 8B90
    BNE B1BC_8BA7               ; 8B93
    LDY #$00                    ; 8B95
    LDA $0E37,X                 ; 8B97
    STA $92                     ; 8B9A
    LDA $0E3D,X                 ; 8B9C
    STA $93                     ; 8B9F
    LDA $0E25,X                 ; 8BA1
    JMP B1BC_8EA5               ; 8BA4
B1BC_8BA7:
    CPX #$02                    ; 8BA7
    BEQ B1BC_8C1C               ; 8BA9
    BCS B1BC_8B80               ; 8BAB
    LDA $0E25,X                 ; 8BAD
    AND #$41                    ; 8BB0
    BNE B1BC_8B80               ; 8BB2
    LDA $0ECD,X                 ; 8BB4
    BMI B1BC_8BDD               ; 8BB7
    .byte $BD,$1F,$0E,$85,$94,$BD,$CD,$0E,$29,$10,$F0,$05,$A5,$94,$0A,$85
    .byte $94,$BD,$13,$0E,$38,$E5,$94,$F0,$3A,$B0,$F9,$BD,$25,$0E,$29,$06
    .byte $C9,$06,$F0,$0F
B1BC_8BDD:
    LDA $0E84,X                 ; 8BDD
    AND #$10                    ; 8BE0
    BEQ B1BC_8BEC               ; 8BE2
    .byte $DE,$BF,$0E,$D0,$03,$FE,$BF,$0E
B1BC_8BEC:
    DEC $0EAB,X                 ; 8BEC
    BNE B1BC_8C0B               ; 8BEF
    INC $0EAB,X                 ; 8BF1
    JSR B1BC_8D0F               ; 8BF4
    LDA $0E25,X                 ; 8BF7
    AND #$06                    ; 8BFA
    TAY                         ; 8BFC
    LDA B1BC_97CC,Y             ; 8BFD
    STA $94                     ; 8C00
    INY                         ; 8C02
    LDA B1BC_97CC,Y             ; 8C03
    STA $95                     ; 8C06
    JMP ($0094)                 ; 8C08
B1BC_8C0B:
    RTS                         ; 8C0B
    .byte $BD,$A3,$0E,$85,$9E,$BD,$A6,$0E,$85,$9F,$20,$31,$92,$4C,$D4,$8B
B1BC_8C1C:
    INC $0E76                   ; 8C1C
    LDA $0E76                   ; 8C1F
    AND #$40                    ; 8C22
    BNE B1BC_8C47               ; 8C24
    LDA $0E76                   ; 8C26
    AND #$0F                    ; 8C29
    BNE B1BC_8C47               ; 8C2B
    LDA $0E73,X                 ; 8C2D
    BEQ B1BC_8C47               ; 8C30
    CMP #$80                    ; 8C32
    BCS B1BC_8C47               ; 8C34
    LDA $0E9B                   ; 8C36
    SEC                         ; 8C39
    SBC #$40                    ; 8C3A
    BCC B1BC_8C47               ; 8C3C
    .byte $8D,$9B,$0E,$8D,$08,$40,$20,$AA,$96
B1BC_8C47:
    RTS                         ; 8C47
StartVolumeEnvelope:
; picks the channel's envelope from a pointer table and steps it
    LDA $0EA9,X                 ; 8C48
    ASL A                       ; 8C4B
    TAY                         ; 8C4C
    LDA B1BC_9844,Y             ; 8C4D
    STA $94                     ; 8C50
    INY                         ; 8C52
    LDA B1BC_9844,Y             ; 8C53
    STA $95                     ; 8C56
B1BC_8C58:
    LDA $0EAD,X                 ; 8C58
    TAY                         ; 8C5B
    LDA ($94),Y                 ; 8C5C
    CMP #$FB                    ; 8C5E
    BCS B1BC_8CBD               ; 8C60
    CMP #$10                    ; 8C62
    BCC B1BC_8C6D               ; 8C64
    LSR A                       ; 8C66
    LSR A                       ; 8C67
    LSR A                       ; 8C68
    LSR A                       ; 8C69
    STA $0EAB,X                 ; 8C6A
B1BC_8C6D:
    INC $0EAD,X                 ; 8C6D
    LDA ($94),Y                 ; 8C70
    AND #$0F                    ; 8C72
    BEQ B1BC_8C82               ; 8C74
    SEC                         ; 8C76
    SBC $0ED1,X                 ; 8C77
    BCC B1BC_8C80               ; 8C7A
    BEQ B1BC_8C80               ; 8C7C
    BNE B1BC_8C82               ; 8C7E
B1BC_8C80:
    .byte $A9,$01
B1BC_8C82:
    STA $0E6D,X                 ; 8C82
B1BC_8C85:
    ORA $0E6D,X                 ; 8C85
    BEQ B1BC_8C92               ; 8C88
    SEC                         ; 8C8A
    SBC $0E7F,X                 ; 8C8B
    BCC B1BC_8CAF               ; 8C8E
    BEQ B1BC_8CAF               ; 8C90
B1BC_8C92:
    STA $94                     ; 8C92
    LDA $0E84,X                 ; 8C94
    AND #$20                    ; 8C97
    BNE B1BC_8CB3               ; 8C99
    LDA $94                     ; 8C9B
    ORA $0E79,X                 ; 8C9D
B1BC_8CA0:
    JSR GetChannelApuOffset     ; 8CA0
    BCS B1BC_8CAB               ; 8CA3
    STA SQ1_VOL,X               ; 8CA5
    JSR SoundDelay              ; 8CA8
B1BC_8CAB:
    LDX $0E6A                   ; 8CAB
    RTS                         ; 8CAE
B1BC_8CAF:
    LDA #$01                    ; 8CAF
    BNE B1BC_8C92               ; 8CB1
B1BC_8CB3:
    LDA $0ECB,X                 ; 8CB3
    AND #$F0                    ; 8CB6
    ORA $94                     ; 8CB8
    JMP B1BC_8CA0               ; 8CBA
B1BC_8CBD:
    CMP #$FE                    ; 8CBD
    BEQ B1BC_8CCF               ; 8CBF
    BCS B1BC_8D42               ; 8CC1
    .byte $FE,$AD,$0E,$BD,$AD,$0E,$9D,$B1,$0E,$4C,$58,$8C
B1BC_8CCF:
    INY                         ; 8CCF
    INC $0EAF,X                 ; 8CD0
    LDA ($94),Y                 ; 8CD3
    CMP $0EAF,X                 ; 8CD5
    BNE B1BC_8CEB               ; 8CD8
    LDA #$00                    ; 8CDA
    STA $0EAF,X                 ; 8CDC
    STA $0EB1,X                 ; 8CDF
    INC $0EAD,X                 ; 8CE2
    INC $0EAD,X                 ; 8CE5
    JMP B1BC_8C58               ; 8CE8
B1BC_8CEB:
    LDA $0EB1,X                 ; 8CEB
    STA $0EAD,X                 ; 8CEE
    JMP B1BC_8C58               ; 8CF1
    .byte $DE,$AD,$0E,$30,$49,$DE,$6D,$0E,$30,$06,$BD,$6D,$0E,$4C,$82,$8C
    .byte $FE,$6D,$0E,$60
    LDA $0E25,X                 ; 8D08
    AND #$02                    ; 8D0B
    BNE B1BC_8D59               ; 8D0D
B1BC_8D0F:
    LDA $0E25,X                 ; 8D0F
    AND #$06                    ; 8D12
    CMP #$06                    ; 8D14
    BEQ B1BC_8D4C               ; 8D16
    LDA $0E13,X                 ; 8D18
    CMP $0EB3,X                 ; 8D1B
    BCS B1BC_8D4C               ; 8D1E
    LDA $0E25,X                 ; 8D20
    ORA #$06                    ; 8D23
    STA $0E25,X                 ; 8D25
    LDA $0ECB,X                 ; 8D28
    AND #$0C                    ; 8D2B
    BNE B1BC_8D4D               ; 8D2D
    JMP B1BC_8D32               ; 8D2F
B1BC_8D32:
    LDA $0ECB,X                 ; 8D32
    AND #$02                    ; 8D35
    BEQ B1BC_8D41               ; 8D37
    .byte $BD,$84,$0E,$09,$20,$9D,$84,$0E
B1BC_8D41:
    RTS                         ; 8D41
B1BC_8D42:
    LDA $0E25,X                 ; 8D42
    ORA #$04                    ; 8D45
    AND #$FD                    ; 8D47
    STA $0E25,X                 ; 8D49
B1BC_8D4C:
    RTS                         ; 8D4C
B1BC_8D4D:
    LSR A                       ; 8D4D
    LSR A                       ; 8D4E
    STA $94                     ; 8D4F
    JSR B1BC_8D32               ; 8D51
    LDA $94                     ; 8D54
    JMP B1BC_8C82               ; 8D56
B1BC_8D59:
    LDA $0ECD,X                 ; 8D59
    BMI B1BC_8D88               ; 8D5C
    .byte $84,$94,$BD,$CD,$0E,$29,$0F,$85,$96,$BD,$CF,$0E,$38,$E9,$01,$29
    .byte $03,$38,$E5,$96,$29,$03,$E0,$01,$D0,$02,$09,$04,$A8,$B9,$D3,$0E
    .byte $85,$9E,$B9,$DB,$0E,$85,$9F,$20,$04,$92
B1BC_8D88:
    LDA $0ECB,X                 ; 8D88
    AND #$0C                    ; 8D8B
    BNE B1BC_8D4C               ; 8D8D
    LDA $0EA9,X                 ; 8D8F
    BMI B1BC_8DB9               ; 8D92
    LDA $0EAD,X                 ; 8D94
    BMI B1BC_8DB9               ; 8D97
    DEC $0EB9,X                 ; 8D99
    BEQ B1BC_8DA1               ; 8D9C
    JMP StartVolumeEnvelope     ; 8D9E
B1BC_8DA1:
    INC $0ED1,X                 ; 8DA1
    LDA $0ED1,X                 ; 8DA4
    CMP #$10                    ; 8DA7
    BCC B1BC_8DB0               ; 8DA9
    .byte $A9,$0F,$9D,$D1,$0E
B1BC_8DB0:
    LDA $0EB7,X                 ; 8DB0
    STA $0EB9,X                 ; 8DB3
    JMP StartVolumeEnvelope     ; 8DB6
B1BC_8DB9:
    DEC $0EB9,X                 ; 8DB9
    BNE B1BC_8D4C               ; 8DBC
    LDA $0EB7,X                 ; 8DBE
    STA $0EB9,X                 ; 8DC1
    DEC $0E6D,X                 ; 8DC4
    BMI B1BC_8DD2               ; 8DC7
    LDA #$01                    ; 8DC9
    CMP $0E6D,X                 ; 8DCB
    BEQ B1BC_8DD2               ; 8DCE
    BCS B1BC_8DD8               ; 8DD0
B1BC_8DD2:
    LDA $0E6D,X                 ; 8DD2
    JMP B1BC_8C85               ; 8DD5
B1BC_8DD8:
    INC $0E6D,X                 ; 8DD8
    RTS                         ; 8DDB
    .byte $BD,$C3,$0E,$0A,$A8,$B9,$44,$98,$85,$94,$C8,$B9,$44,$98,$85,$95
    .byte $BD,$C5,$0E,$A8,$B1,$94,$C9,$FB,$B0,$72,$C9,$10,$90,$07,$4A,$4A
    .byte $4A,$4A,$9D,$BF,$0E,$FE,$C5,$0E,$B1,$94,$29,$0F,$85,$94,$C9,$08
    .byte $B0,$07,$20,$23,$8E,$20,$38,$8E,$60,$A9,$10,$38,$E5,$94,$85,$94
    .byte $20,$23,$8E,$20,$4E,$8E,$60,$BD,$C1,$0E,$AA,$A5,$94,$CA,$F0,$06
    .byte $18,$65,$94,$4C,$29,$8E,$AE,$6A,$0E,$85,$94,$60,$18,$7D,$A3,$0E
    .byte $85,$9E,$90,$08,$BD,$A6,$0E,$85,$9F,$E6,$9F,$60,$BD,$A6,$0E,$85
    .byte $9F,$60,$BD,$A3,$0E,$38,$E5,$94,$B0,$0A,$85,$9E,$BD,$A6,$0E,$85
    .byte $9F,$C6,$9F,$60,$85,$9E,$BD,$A6,$0E,$85,$9F,$60,$C9,$FE,$F0,$0E
    .byte $B0,$31,$FE,$C5,$0E,$BD,$C5,$0E,$9D,$C7,$0E,$4C,$DC,$8D,$C8,$FE
    .byte $C9,$0E,$B1,$94,$DD,$C9,$0E,$D0,$11,$A9,$00,$9D,$C9,$0E,$9D,$C7
    .byte $0E,$FE,$C5,$0E,$FE,$C5,$0E,$4C,$DC,$8D,$BD,$C7,$0E,$9D,$C5,$0E
    .byte $4C,$DC,$8D,$A9,$FF,$9D,$BF,$0E,$60
B1BC_8EA5:
    LSR A                       ; 8EA5
    BCC B1BC_8EAB               ; 8EA6
    JMP B1BC_8F97               ; 8EA8
B1BC_8EAB:
    LDA $0E6A                   ; 8EAB
    CMP #$03                    ; 8EAE
    BEQ B1BC_8ED8               ; 8EB0
    LDA ($92),Y                 ; 8EB2
    AND #$F0                    ; 8EB4
    CMP #$C0                    ; 8EB6
    BCS B1BC_8EBD               ; 8EB8
    JMP B1BC_912B               ; 8EBA
B1BC_8EBD:
    AND #$30                    ; 8EBD
    LSR A                       ; 8EBF
    LSR A                       ; 8EC0
    LSR A                       ; 8EC1
    TAX                         ; 8EC2
    LDA B1BC_97E0,X             ; 8EC3
    STA $94                     ; 8EC6
    INX                         ; 8EC8
    LDA B1BC_97E0,X             ; 8EC9
    STA $95                     ; 8ECC
    LDX $0E6A                   ; 8ECE
    LDA ($92),Y                 ; 8ED1
    AND #$0F                    ; 8ED3
    JMP ($0094)                 ; 8ED5
B1BC_8ED8:
    LDA ($92),Y                 ; 8ED8
    AND #$F0                    ; 8EDA
    CMP #$F0                    ; 8EDC
    BNE B1BC_8EEE               ; 8EDE
    LDA ($92),Y                 ; 8EE0
    AND #$0F                    ; 8EE2
    CMP #$0B                    ; 8EE4
    BCS B1BC_8EEB               ; 8EE6
    JMP B1BC_92A3               ; 8EE8
B1BC_8EEB:
    JMP B1BC_9593               ; 8EEB
B1BC_8EEE:
    CMP #$E0                    ; 8EEE
    BEQ B1BC_8F34               ; 8EF0
    CMP #$D0                    ; 8EF2
    BEQ B1BC_8EF9               ; 8EF4
    JMP B1BC_92A3               ; 8EF6
B1BC_8EF9:
    LDA ($92),Y                 ; 8EF9
    AND #$0F                    ; 8EFB
    STA $0E1F,X                 ; 8EFD
    LDA $0E25,X                 ; 8F00
    AND #$7F                    ; 8F03
    STA $0E25,X                 ; 8F05
    INY                         ; 8F08
    JMP B1BC_8ED8               ; 8F09
B1BC_8F0C:
    LDA ($92),Y                 ; 8F0C
    LSR A                       ; 8F0E
    .byte $4A,$4A,$4A,$C9,$0F,$D0,$06,$A9,$0F,$8D,$15,$40,$60,$C9,$0C,$D0
    .byte $01,$60,$AA,$AD,$28,$0E,$30,$38,$BD,$BA,$97,$AE,$6A,$0E,$C9,$37
    .byte $B0,$35,$4C,$F9,$96
B1BC_8F34:
    LDA $0E25,X                 ; 8F34
    ORA #$80                    ; 8F37
    STA $0E25,X                 ; 8F39
    LDA ($92),Y                 ; 8F3C
    AND #$0F                    ; 8F3E
    CMP #$04                    ; 8F40
    BNE B1BC_8F4D               ; 8F42
    LDA #$03                    ; 8F44
    STA $0E96                   ; 8F46
B1BC_8F49:
    INY                         ; 8F49
    JMP B1BC_8ED8               ; 8F4A
B1BC_8F4D:
    CMP #$03                    ; 8F4D
    BNE B1BC_8F56               ; 8F4F
    LDA #$0F                    ; 8F51
    STA $0E96                   ; 8F53
B1BC_8F56:
    BNE B1BC_8F49               ; 8F56
    LDA #$1B                    ; 8F58
    STA $0E96                   ; 8F5A
    BNE B1BC_8F49               ; 8F5D
    TXA                         ; 8F5F
    CLC                         ; 8F60
    ADC $0E96                   ; 8F61
    BNE B1BC_8F6F               ; 8F64
    SEC                         ; 8F66
    SBC #$35                    ; 8F67
    STA $0E70                   ; 8F69
    LDA $0E70                   ; 8F6C
B1BC_8F6F:
    ASL A                       ; 8F6F
    ASL A                       ; 8F70
    TAX                         ; 8F71
    LDA #$0F                    ; 8F72
    STA SND_CHN                 ; 8F74
    LDA B1BC_9A0E,X             ; 8F77
    STA DMC_FREQ                ; 8F7A
    LDA B1BC_9A0F,X             ; 8F7D
    STA DMC_RAW                 ; 8F80
    LDA B1BC_9A10,X             ; 8F83
    STA DMC_START               ; 8F86
    LDA B1BC_9A11,X             ; 8F89
    STA DMC_LEN                 ; 8F8C
    LDA #$1F                    ; 8F8F
    STA SND_CHN                 ; 8F91
    LDX #$03                    ; 8F94
    RTS                         ; 8F96
B1BC_8F97:
    LDA ($92),Y                 ; 8F97
    CMP #$E6                    ; 8F99
    BCS B1BC_8FA0               ; 8F9B
    JMP B1BC_8FB5               ; 8F9D
B1BC_8FA0:
    CMP #$F0                    ; 8FA0
    BCC B1BC_8FB1               ; 8FA2
    AND #$0F                    ; 8FA4
    CMP #$0B                    ; 8FA6
    BCC B1BC_8FAD               ; 8FA8
    JMP B1BC_9593               ; 8FAA
B1BC_8FAD:
    LDA ($92),Y                 ; 8FAD
    BNE B1BC_8FB5               ; 8FAF
B1BC_8FB1:
    CPX #$05                    ; 8FB1
    BEQ B1BC_8FB5               ; 8FB3
B1BC_8FB5:
    AND #$F0                    ; 8FB5
    CMP #$00                    ; 8FB7
    BNE B1BC_902E               ; 8FB9
    LDA ($92),Y                 ; 8FBB
    AND #$0F                    ; 8FBD
    BNE B1BC_8FC4               ; 8FBF
    JMP B1BC_902E               ; 8FC1
B1BC_8FC4:
    STA $0E1F,X                 ; 8FC4
    LDA $0E25,X                 ; 8FC7
    AND #$F9                    ; 8FCA
    STA $0E25,X                 ; 8FCC
    INY                         ; 8FCF
    LDA ($92),Y                 ; 8FD0
    CPX #$02                    ; 8FD2
    BEQ B1BC_901C               ; 8FD4
    CPX #$05                    ; 8FD6
    BNE B1BC_8FE2               ; 8FD8
    LDA #$30                    ; 8FDA
    STA $0E79,X                 ; 8FDC
    JMP B1BC_9026               ; 8FDF
B1BC_8FE2:
    STA $0E79,X                 ; 8FE2
    INY                         ; 8FE5
    LDA ($92),Y                 ; 8FE6
    CMP #$88                    ; 8FE8
    BEQ B1BC_900F               ; 8FEA
    LDA $0E25,X                 ; 8FEC
    ORA #$80                    ; 8FEF
    STA $0E25,X                 ; 8FF1
    LDA ($92),Y                 ; 8FF4
B1BC_8FF6:
    CPX #$04                    ; 8FF6
    BNE B1BC_8FFD               ; 8FF8
    STA $0E8C                   ; 8FFA
B1BC_8FFD:
    JSR GetChannelApuOffset     ; 8FFD
    BCS B1BC_9008               ; 9000
    STA SQ1_SWEEP,X             ; 9002
    JSR SoundDelay              ; 9005
B1BC_9008:
    LDX $0E6A                   ; 9008
    INY                         ; 900B
B1BC_900C:
    JMP B1BC_8F97               ; 900C
B1BC_900F:
    LDA $0E25,X                 ; 900F
    AND #$7F                    ; 9012
    STA $0E25,X                 ; 9014
    LDA #$7F                    ; 9017
    JMP B1BC_8FF6               ; 9019
B1BC_901C:
    STA TRI_LINEAR              ; 901C
    JSR SoundDelay              ; 901F
    INY                         ; 9022
    JMP B1BC_8F97               ; 9023
B1BC_9026:
    CMP #$00                    ; 9026
    BNE B1BC_900C               ; 9028
    .byte $C8,$4C,$97,$8F
B1BC_902E:
    CPX #$05                    ; 902E
    BNE B1BC_9039               ; 9030
    LDA ($92),Y                 ; 9032
    CMP #$10                    ; 9034
    BNE B1BC_9039               ; 9036
    .byte $C8
B1BC_9039:
    LDA $0E1F,X                 ; 9039
    STA $0E13,X                 ; 903C
    LDA ($92),Y                 ; 903F
    CPX #$02                    ; 9041
    BEQ B1BC_9068               ; 9043
    LSR A                       ; 9045
    LSR A                       ; 9046
    LSR A                       ; 9047
    LSR A                       ; 9048
    STA $0E73,X                 ; 9049
    CPX #$05                    ; 904C
    BEQ B1BC_905A               ; 904E
    LDA $0E79,X                 ; 9050
    AND #$10                    ; 9053
    BEQ B1BC_9084               ; 9055
    LDA $0E73,X                 ; 9057
B1BC_905A:
    ORA $0E79,X                 ; 905A
B1BC_905D:
    JSR GetChannelApuOffset     ; 905D
    BCS B1BC_9068               ; 9060
    STA SQ1_VOL,X               ; 9062
    JSR SoundDelay              ; 9065
B1BC_9068:
    LDX $0E6A                   ; 9068
    LDA ($92),Y                 ; 906B
    AND #$0F                    ; 906D
    CPX #$05                    ; 906F
    BEQ B1BC_907C               ; 9071
    STA $9F                     ; 9073
    LDA ($92),Y                 ; 9075
    BEQ B1BC_907C               ; 9077
    INY                         ; 9079
    LDA ($92),Y                 ; 907A
B1BC_907C:
    STA $9E                     ; 907C
    JSR B1BC_91D3               ; 907E
    JMP SaveChannelReadPointer  ; 9081
B1BC_9084:
    LDA $0E79,X                 ; 9084
    JMP B1BC_905D               ; 9087
B1BC_908A:
    LDA ($92),Y                 ; 908A
    AND #$0F                    ; 908C
    TAX                         ; 908E
    INX                         ; 908F
    LDA #$00                    ; 9090
    STA $0E76                   ; 9092
    LDA $0E75                   ; 9095
    STA $94                     ; 9098
    BEQ B1BC_90B3               ; 909A
    CMP #$80                    ; 909C
    BCS B1BC_90CA               ; 909E
    INC $94                     ; 90A0
    LDA $94                     ; 90A2
B1BC_90A4:
    DEX                         ; 90A4
    BEQ B1BC_90AF               ; 90A5
    CLC                         ; 90A7
    ADC $94                     ; 90A8
    BCS B1BC_90B3               ; 90AA
    JMP B1BC_90A4               ; 90AC
B1BC_90AF:
    CMP #$80                    ; 90AF
    BCC B1BC_90B5               ; 90B1
B1BC_90B3:
    .byte $A9,$90
B1BC_90B5:
    STA TRI_LINEAR              ; 90B5
    JSR SoundDelay              ; 90B8
    STA $0E9B                   ; 90BB
    LDX $0E6A                   ; 90BE
    LDA $0E84,X                 ; 90C1
    BPL B1BC_90C7               ; 90C4
    .byte $60
B1BC_90C7:
    JMP B1BC_9168               ; 90C7
B1BC_90CA:
    SEC                         ; 90CA
    SBC #$80                    ; 90CB
    JMP B1BC_90B5               ; 90CD
B1BC_90D0:
    LDA #$01                    ; 90D0
    STA $0EAB,X                 ; 90D2
    LDA $0E73,X                 ; 90D5
    JSR B1BC_8C82               ; 90D8
    LDA $0EA9,X                 ; 90DB
    AND #$0F                    ; 90DE
    STA $0EAD,X                 ; 90E0
    LDA $0E25,X                 ; 90E3
    AND #$BB                    ; 90E6
    ORA #$02                    ; 90E8
    STA $0E25,X                 ; 90EA
    LDA $0E84,X                 ; 90ED
    AND #$DF                    ; 90F0
    STA $0E84,X                 ; 90F2
    JMP B1BC_9168               ; 90F5
B1BC_90F8:
    LDA $0E84,X                 ; 90F8
    AND #$DF                    ; 90FB
    STA $0E84,X                 ; 90FD
    LDA $0ECB,X                 ; 9100
    LSR A                       ; 9103
    BCC B1BC_910E               ; 9104
    .byte $BD,$84,$0E,$09,$20,$9D,$84,$0E
B1BC_910E:
    RTS                         ; 910E
B1BC_910F:
    AND #$7F                    ; 910F
    STA $96                     ; 9111
    TXA                         ; 9113
    SEC                         ; 9114
    SBC $96                     ; 9115
    BCS B1BC_9181               ; 9117
    SEC                         ; 9119
    SBC #$E8                    ; 911A
    TAX                         ; 911C
    LDA B1BC_97E8,X             ; 911D
    STA $9E                     ; 9120
    INX                         ; 9122
    LDA B1BC_97E8,X             ; 9123
    STA $9F                     ; 9126
    JMP B1BC_918D               ; 9128
B1BC_912B:
    JSR B1BC_92A3               ; 912B
    CPX #$02                    ; 912E
    BNE B1BC_9135               ; 9130
    JMP B1BC_908A               ; 9132
B1BC_9135:
    JSR B1BC_90F8               ; 9135
    LDA $0EA9,X                 ; 9138
    BMI B1BC_90D0               ; 913B
    LDA #$00                    ; 913D
    STA $0ED1,X                 ; 913F
    STA $0EAD,X                 ; 9142
    STA $0EB1,X                 ; 9145
    STA $0EAF,X                 ; 9148
    STA $0EAB,X                 ; 914B
    INC $0EAB,X                 ; 914E
    STY $96                     ; 9151
    JSR StartVolumeEnvelope     ; 9153
    LDY $96                     ; 9156
    LDA $0E25,X                 ; 9158
    AND #$B9                    ; 915B
    STA $0E25,X                 ; 915D
    LDA $0E84,X                 ; 9160
    AND #$DF                    ; 9163
    STA $0E84,X                 ; 9165
B1BC_9168:
    LDA ($92),Y                 ; 9168
    AND #$F0                    ; 916A
    LSR A                       ; 916C
    LSR A                       ; 916D
    LSR A                       ; 916E
    TAX                         ; 916F
    TYA                         ; 9170
    PHA                         ; 9171
    LDY $0E6A                   ; 9172
    LDA $0EA0,Y                 ; 9175
    BEQ B1BC_9182               ; 9178
    BMI B1BC_910F               ; 917A
    TXA                         ; 917C
    CLC                         ; 917D
    ADC $0EA0,Y                 ; 917E
B1BC_9181:
    TAX                         ; 9181
B1BC_9182:
    LDA B1BC_9800,X             ; 9182
    STA $9E                     ; 9185
    INX                         ; 9187
    LDA B1BC_9800,X             ; 9188
    STA $9F                     ; 918B
B1BC_918D:
    PLA                         ; 918D
    TAY                         ; 918E
    LDX $0E6A                   ; 918F
    LDA $0E9D,X                 ; 9192
    TAX                         ; 9195
B1BC_9196:
    CPX #$05                    ; 9196
    BEQ B1BC_91A1               ; 9198
    LSR $9F                     ; 919A
    ROR $9E                     ; 919C
    INX                         ; 919E
    BNE B1BC_9196               ; 919F
B1BC_91A1:
    LDX $0E6A                   ; 91A1
    LDA $9E                     ; 91A4
    STA $0EA3,X                 ; 91A6
    LDA $9F                     ; 91A9
    STA $0EA6,X                 ; 91AB
    CPX #$02                    ; 91AE
    BEQ B1BC_91CD               ; 91B0
    LDA $0ECD,X                 ; 91B2
    BMI B1BC_91BA               ; 91B5
    .byte $20,$31,$92
B1BC_91BA:
    LDA $0E84,X                 ; 91BA
    AND #$10                    ; 91BD
    BEQ B1BC_91CD               ; 91BF
    .byte $BD,$BD,$0E,$D0,$07,$98,$48,$20,$DC,$8D,$68,$A8
B1BC_91CD:
    JSR B1BC_91D3               ; 91CD
    JMP SaveChannelReadPointer  ; 91D0
B1BC_91D3:
    CPX #$05                    ; 91D3
    BEQ B1BC_9204               ; 91D5
    JSR B1BC_9277               ; 91D7
    CPX #$02                    ; 91DA
    BEQ B1BC_9204               ; 91DC
    LDA $0E84,X                 ; 91DE
    AND #$10                    ; 91E1
    BEQ B1BC_91ED               ; 91E3
    .byte $BD,$BF,$0E,$C9,$FF,$D0,$01,$60
B1BC_91ED:
    LDA $9F                     ; 91ED
    CMP $0E67,X                 ; 91EF
    BNE B1BC_9206               ; 91F2
    LDA $0E25,X                 ; 91F4
    AND #$81                    ; 91F7
    CMP #$81                    ; 91F9
    BEQ B1BC_9204               ; 91FB
    LDA $0E79,X                 ; 91FD
    AND #$10                    ; 9200
    BNE B1BC_9216               ; 9202
B1BC_9204:
    LDA $9F                     ; 9204
B1BC_9206:
    STA $0E67,X                 ; 9206
    ORA #$08                    ; 9209
    JSR GetChannelApuOffset     ; 920B
    BCS B1BC_9216               ; 920E
    STA SQ1_HI,X                ; 9210
    JSR SoundDelay              ; 9213
B1BC_9216:
    LDA $9E                     ; 9216
    LDX $0E6A                   ; 9218
    CPX #$02                    ; 921B
    BCS B1BC_9222               ; 921D
    STA $0EBB,X                 ; 921F
B1BC_9222:
    JSR GetChannelApuOffset     ; 9222
    BCS B1BC_922D               ; 9225
    STA SQ1_LO,X                ; 9227
    JSR SoundDelay              ; 922A
B1BC_922D:
    LDX $0E6A                   ; 922D
    RTS                         ; 9230
    .byte $84,$94,$BD,$CF,$0E,$E0,$01,$D0,$02,$09,$04,$A8,$A5,$9F,$99,$DB
    .byte $0E,$A5,$9E,$99,$D3,$0E,$BD,$CD,$0E,$29,$40,$F0,$1B,$BD,$CD,$0E
    .byte $29,$BF,$9D,$CD,$0E,$A9,$03,$85,$96,$C8,$A5,$9F,$99,$DB,$0E,$A5
    .byte $9E,$99,$D3,$0E,$C6,$96,$D0,$F1,$A4,$94,$FE,$CF,$0E,$BD,$CF,$0E
    .byte $29,$03,$9D,$CF,$0E,$60
B1BC_9277:
    LDA $0E98,X                 ; 9277
    STA $94                     ; 927A
    BEQ B1BC_928F               ; 927C
    .byte $10,$10,$29,$7F,$85,$94,$A5,$9E,$18,$65,$94,$85,$9E,$90,$02,$E6
    .byte $9F
B1BC_928F:
    RTS                         ; 928F
    .byte $A5,$9E,$38,$E5,$94,$85,$9E,$B0,$02,$C6,$9F,$60
B1BC_929C:
    JSR SaveChannelReadPointer  ; 929C
    DEY                         ; 929F
    JMP B1BC_8F0C               ; 92A0
B1BC_92A3:
    LDA ($92),Y                 ; 92A3
    AND #$0F                    ; 92A5
B1BC_92A7:
    STA $94                     ; 92A7
    BEQ B1BC_92B8               ; 92A9
    LDA $0E1F,X                 ; 92AB
B1BC_92AE:
    CLC                         ; 92AE
    ADC $0E1F,X                 ; 92AF
    DEC $94                     ; 92B2
    BNE B1BC_92AE               ; 92B4
    BEQ B1BC_92BB               ; 92B6
B1BC_92B8:
    .byte $BD,$1F,$0E
B1BC_92BB:
    STA $0E13,X                 ; 92BB
    CPX #$02                    ; 92BE
    BCS B1BC_92DD               ; 92C0
    LDA $0E84,X                 ; 92C2
    AND #$10                    ; 92C5
    BEQ B1BC_92DD               ; 92C7
    .byte $BD,$BD,$0E,$9D,$BF,$0E,$FE,$BF,$0E,$A9,$00,$9D,$C5,$0E,$9D,$C9
    .byte $0E,$9D,$C7,$0E
B1BC_92DD:
    CPX #$02                    ; 92DD
    BEQ B1BC_92F3               ; 92DF
    CPX #$03                    ; 92E1
    BEQ B1BC_929C               ; 92E3
    LDA $0EB5,X                 ; 92E5
    JSR B1BC_92F4               ; 92E8
    STA $0EB3,X                 ; 92EB
    LDA #$01                    ; 92EE
    STA $0EB9,X                 ; 92F0
B1BC_92F3:
    RTS                         ; 92F3
B1BC_92F4:
    AND #$0F                    ; 92F4
    STA $94                     ; 92F6
    LDA #$00                    ; 92F8
    STA $96                     ; 92FA
    STA $97                     ; 92FC
B1BC_92FE:
    DEC $94                     ; 92FE
    BMI B1BC_9310               ; 9300
    CLC                         ; 9302
    LDA $0E13,X                 ; 9303
    ADC $96                     ; 9306
    STA $96                     ; 9308
    BCC B1BC_92FE               ; 930A
    .byte $E6,$97,$D0,$EE
B1BC_9310:
    ASL A                       ; 9310
    ROL $97                     ; 9311
    ASL A                       ; 9313
    ROL $97                     ; 9314
    ASL A                       ; 9316
    ROL $97                     ; 9317
    ASL A                       ; 9319
    ROL $97                     ; 931A
    LDA $97                     ; 931C
    RTS                         ; 931E
GetChannelApuOffset:
; X = APU register offset of channel X (0,4,8,C,0,C); carry set for channel 0 while channel 4 plays
    PHA                         ; 931F
    CPX #$00                    ; 9320
    BEQ B1BC_932B               ; 9322
B1BC_9324:
    CLC                         ; 9324
B1BC_9325:
    LDA B1BC_97C6,X             ; 9325
    TAX                         ; 9328
    PLA                         ; 9329
    RTS                         ; 932A
B1BC_932B:
    LDA $0E1D                   ; 932B
    BEQ B1BC_9324               ; 932E
    SEC                         ; 9330
    BNE B1BC_9325               ; 9331
    JSR B1BC_92A7               ; 9333
    LDA #$00                    ; 9336
    CPX #$02                    ; 9338
    BNE B1BC_9342               ; 933A
    JSR B1BC_9647               ; 933C
    JMP B1BC_934F               ; 933F
B1BC_9342:
    LDA #$30                    ; 9342
    JSR GetChannelApuOffset     ; 9344
    BCS B1BC_934F               ; 9347
    STA SQ1_VOL,X               ; 9349
    JSR SoundDelay              ; 934C
B1BC_934F:
    LDX $0E6A                   ; 934F
    LDA $0E25,X                 ; 9352
    ORA #$40                    ; 9355
    STA $0E25,X                 ; 9357
    JMP SaveChannelReadPointer  ; 935A
    STA $0E1F,X                 ; 935D
    INY                         ; 9360
    LDA ($92),Y                 ; 9361
    CPX #$02                    ; 9363
    BEQ B1BC_93BC               ; 9365
    AND #$F0                    ; 9367
    STA $0E79,X                 ; 9369
    LDA ($92),Y                 ; 936C
    AND #$0F                    ; 936E
    STA $0E73,X                 ; 9370
    INY                         ; 9373
    LDA ($92),Y                 ; 9374
    AND #$40                    ; 9376
    BNE B1BC_937F               ; 9378
    LDA ($92),Y                 ; 937A
    JMP B1BC_938B               ; 937C
B1BC_937F:
    LDA $0E84,X                 ; 937F
    ORA #$80                    ; 9382
    STA $0E84,X                 ; 9384
    LDA ($92),Y                 ; 9387
    AND #$BF                    ; 9389
B1BC_938B:
    STA $0EA9,X                 ; 938B
    BPL B1BC_9394               ; 938E
    .byte $A9,$00,$F0,$03
B1BC_9394:
    LDA $0E73,X                 ; 9394
    STA $0E7F,X                 ; 9397
    INY                         ; 939A
    LDA ($92),Y                 ; 939B
    AND #$0F                    ; 939D
    STA $0EB5,X                 ; 939F
    LDA ($92),Y                 ; 93A2
    LSR A                       ; 93A4
    LSR A                       ; 93A5
    LSR A                       ; 93A6
    LSR A                       ; 93A7
    STA $0EB7,X                 ; 93A8
    LDA $0EB7,X                 ; 93AB
    BNE B1BC_93B5               ; 93AE
    .byte $A9,$01,$9D,$B7,$0E
B1BC_93B5:
    STA $0EB9,X                 ; 93B5
    INY                         ; 93B8
    JMP B1BC_8EAB               ; 93B9
B1BC_93BC:
    STA $0E75                   ; 93BC
    INY                         ; 93BF
    JMP B1BC_8EAB               ; 93C0
    STA $94                     ; 93C3
    LDA $0E84,X                 ; 93C5
    AND #$7F                    ; 93C8
    STA $0E84,X                 ; 93CA
    LDA $94                     ; 93CD
    CMP #$06                    ; 93CF
    BCS B1BC_93DA               ; 93D1
    STA $0E9D,X                 ; 93D3
    INY                         ; 93D6
    JMP B1BC_8EAB               ; 93D7
B1BC_93DA:
    AND #$0F                    ; 93DA
    SEC                         ; 93DC
    SBC #$06                    ; 93DD
    ASL A                       ; 93DF
    TAX                         ; 93E0
    LDA B1BC_93F2,X             ; 93E1
    STA $94                     ; 93E4
    INX                         ; 93E6
    LDA B1BC_93F2,X             ; 93E7
    STA $95                     ; 93EA
    LDX $0E6A                   ; 93EC
    JMP ($0094)                 ; 93EF
B1BC_93F2:
    .byte $06,$94,$1D,$94,$2F,$94,$33,$94,$65,$94,$78,$94,$C8,$94,$F8,$94
    .byte $05,$95,$F8,$94,$C8,$B1,$92,$9D,$1F,$0E,$BD,$84,$0E,$10,$08,$BD
    .byte $1F,$0E,$29,$0F,$9D,$1F,$0E,$C8,$4C,$AB,$8E,$C8,$B1,$92,$9D,$A9
    .byte $0E,$BD,$84,$0E,$29,$7F,$9D,$84,$0E,$C8,$4C,$AB,$8E,$C8,$4C,$9B
    .byte $93
    INY                         ; 9433
    LDA ($92),Y                 ; 9434
    BEQ B1BC_944D               ; 9436
    AND #$0F                    ; 9438
    BEQ B1BC_945D               ; 943A
    .byte $B1,$92,$9D,$CB,$0E,$BD,$84,$0E,$09,$20,$9D,$84,$0E
B1BC_9449:
    INY                         ; 9449
    JMP B1BC_8EAB               ; 944A
B1BC_944D:
    LDA $0E84,X                 ; 944D
    AND #$DF                    ; 9450
    STA $0E84,X                 ; 9452
    LDA #$00                    ; 9455
    STA $0ECB,X                 ; 9457
    JMP B1BC_9449               ; 945A
B1BC_945D:
    LDA ($92),Y                 ; 945D
    STA $0E79,X                 ; 945F
    JMP B1BC_9449               ; 9462
    INY                         ; 9465
    LDA ($92),Y                 ; 9466
    BMI B1BC_9472               ; 9468
    ASL A                       ; 946A
B1BC_946B:
    STA $0EA0,X                 ; 946B
    INY                         ; 946E
    JMP B1BC_8EAB               ; 946F
B1BC_9472:
    ASL A                       ; 9472
    ORA #$80                    ; 9473
    JMP B1BC_946B               ; 9475
    .byte $C8,$B1,$92,$F0,$3F,$38,$E9,$50,$9D,$C3,$0E,$BD,$84,$0E,$09,$10
    .byte $9D,$84,$0E,$C8,$B1,$92,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$94,$C6,$94,$F0,$0D,$BD,$1F,$0E,$18,$7D,$1F,$0E,$C6,$94,$D0
    .byte $F9,$F0,$03,$BD,$1F,$0E,$9D,$BD,$0E,$B1,$92,$29,$0F,$9D,$C1,$0E
    .byte $C8,$4C,$AB,$8E,$BD,$84,$0E,$29,$EF,$9D,$84,$0E,$C8,$4C,$AB,$8E
    .byte $C8,$BD,$84,$0E,$10,$08,$B1,$92,$29,$0F,$F0,$1D,$D0,$04,$B1,$92
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$CD,$0E
    .byte $A9,$00,$9D,$CF,$0E,$C8,$4C,$AB,$8E,$A9,$80,$9D,$CD,$0E,$D0,$F5
    .byte $C8,$B1,$92,$9D,$98,$0E,$BD,$25,$0E,$C8,$4C,$AB,$8E,$C8,$B1,$92
    .byte $8D,$7C,$0E,$A9,$00,$8D,$82,$0E,$C8,$4C,$AB,$8E
B1BC_9514:
    LDA $0E43,X                 ; 9514
    STA $0E37,X                 ; 9517
    LDA $0E49,X                 ; 951A
    STA $0E3D,X                 ; 951D
    JMP B1BC_9556               ; 9520
B1BC_9523:
    INY                         ; 9523
    LDA ($92),Y                 ; 9524
    CMP #$FF                    ; 9526
    BNE B1BC_954C               ; 9528
    INY                         ; 952A
    LDA ($92),Y                 ; 952B
    STA $0E37,X                 ; 952D
    STA $94                     ; 9530
    INY                         ; 9532
    LDA ($92),Y                 ; 9533
    STA $0E3D,X                 ; 9535
    STA $93                     ; 9538
    LDA $94                     ; 953A
    STA $92                     ; 953C
    LDY #$00                    ; 953E
B1BC_9540:
    LDA $0E25,X                 ; 9540
    LSR A                       ; 9543
    BCS B1BC_9549               ; 9544
    JMP B1BC_8EAB               ; 9546
B1BC_9549:
    JMP B1BC_8F97               ; 9549
B1BC_954C:
    INC $0E2B,X                 ; 954C
    CMP $0E2B,X                 ; 954F
    BEQ B1BC_9564               ; 9552
    BCS B1BC_9514               ; 9554
B1BC_9556:
    LDY #$00                    ; 9556
    LDA $0E37,X                 ; 9558
    STA $92                     ; 955B
    LDA $0E3D,X                 ; 955D
    STA $93                     ; 9560
    BNE B1BC_9540               ; 9562
B1BC_9564:
    LDA #$00                    ; 9564
    STA $0E2B,X                 ; 9566
    LDA $0E25,X                 ; 9569
    AND #$F7                    ; 956C
    STA $0E25,X                 ; 956E
    INY                         ; 9571
    TYA                         ; 9572
    CLC                         ; 9573
    ADC $92                     ; 9574
    STA $92                     ; 9576
    LDA #$00                    ; 9578
    TAY                         ; 957A
    ADC $93                     ; 957B
    STA $93                     ; 957D
    LDA $0E25,X                 ; 957F
    LSR A                       ; 9582
    BCS B1BC_9588               ; 9583
    JMP B1BC_8EAB               ; 9585
B1BC_9588:
    LDA $0E25,X                 ; 9588
    AND #$FB                    ; 958B
    STA $0E25,X                 ; 958D
    JMP B1BC_8F97               ; 9590
B1BC_9593:
    CMP #$0E                    ; 9593
    BEQ B1BC_9523               ; 9595
    BCC B1BC_959C               ; 9597
    JMP B1BC_9618               ; 9599
B1BC_959C:
    CMP #$0D                    ; 959C
    BEQ B1BC_95D9               ; 959E
    CMP #$0C                    ; 95A0
    BEQ B1BC_95CD               ; 95A2
    CMP #$0B                    ; 95A4
    BEQ B1BC_95B3               ; 95A6
    LDA ($92),Y                 ; 95A8
    AND #$0F                    ; 95AA
    STA $0E7F,X                 ; 95AC
    INY                         ; 95AF
    JMP B1BC_8EAB               ; 95B0
B1BC_95B3:
    INY                         ; 95B3
    TYA                         ; 95B4
    CLC                         ; 95B5
    ADC $92                     ; 95B6
    STA $0E43,X                 ; 95B8
    LDA #$00                    ; 95BB
    ADC $93                     ; 95BD
    STA $0E49,X                 ; 95BF
    LDA $0E25,X                 ; 95C2
    ORA #$08                    ; 95C5
    STA $0E25,X                 ; 95C7
    JMP B1BC_8EA5               ; 95CA
B1BC_95CD:
    INY                         ; 95CD
    LDA $0E25,X                 ; 95CE
    AND #$DF                    ; 95D1
    STA $0E25,X                 ; 95D3
    JMP B1BC_8EA5               ; 95D6
B1BC_95D9:
    LDA $0E25,X                 ; 95D9
    AND #$20                    ; 95DC
    BEQ B1BC_95E3               ; 95DE
    JMP B1BC_9601               ; 95E0
B1BC_95E3:
    JSR B1BC_969D               ; 95E3
    INY                         ; 95E6
    TYA                         ; 95E7
    CLC                         ; 95E8
    ADC $92                     ; 95E9
    STA $0E5B,X                 ; 95EB
    LDA #$00                    ; 95EE
    TAY                         ; 95F0
    ADC $93                     ; 95F1
    STA $0E61,X                 ; 95F3
    LDA $0E25,X                 ; 95F6
    ORA #$20                    ; 95F9
    STA $0E25,X                 ; 95FB
    JMP B1BC_9556               ; 95FE
B1BC_9601:
    LDA $0E5B,X                 ; 9601
    STA $92                     ; 9604
    LDA $0E61,X                 ; 9606
    STA $93                     ; 9609
    LDA $0E25,X                 ; 960B
    AND #$DF                    ; 960E
    STA $0E25,X                 ; 9610
    LDY #$00                    ; 9613
    JMP B1BC_8EA5               ; 9615
B1BC_9618:
    LDA $0E19,X                 ; 9618
    STA $96                     ; 961B
    LDA #$00                    ; 961D
    STA $0E19,X                 ; 961F
    TXA                         ; 9622
    ASL A                       ; 9623
    TAX                         ; 9624
    LDA B1BC_97D4,X             ; 9625
    STA $94                     ; 9628
    INX                         ; 962A
    LDA B1BC_97D4,X             ; 962B
    STA $95                     ; 962E
    LDX $0E6A                   ; 9630
    JMP ($0094)                 ; 9633
    LDA #$30                    ; 9636
    JSR GetChannelApuOffset     ; 9638
    BCS B1BC_9643               ; 963B
    STA SQ1_VOL,X               ; 963D
    JSR SoundDelay              ; 9640
B1BC_9643:
    LDX $0E6A                   ; 9643
    RTS                         ; 9646
B1BC_9647:
    LDA #$0B                    ; 9647
    STA SND_CHN                 ; 9649
    LDA #$00                    ; 964C
    STA TRI_LINEAR              ; 964E
    LDA #$0F                    ; 9651
    STA SND_CHN                 ; 9653
    RTS                         ; 9656
    LDX $0E6F                   ; 9657
    LDA #$30                    ; 965A
    STA SQ1_VOL,X               ; 965C
    JSR SoundDelay              ; 965F
    LDA #$7F                    ; 9662
    STA SQ1_SWEEP,X             ; 9664
    JSR SoundDelay              ; 9667
    LDA $0E29                   ; 966A
    AND #$F9                    ; 966D
    STA $0E29                   ; 966F
    STX $0E9C                   ; 9672
    LDA $0E19,X                 ; 9675
    BEQ B1BC_9680               ; 9678
    LDY $0E6F                   ; 967A
    JSR B1BC_8B1B               ; 967D
B1BC_9680:
    LDX $0E6A                   ; 9680
    RTS                         ; 9683
    .byte $A9,$30,$8D,$0C,$40,$20,$AA,$96,$60
SaveChannelReadPointer:
; stores the channel's data pointer ($92)+Y+1
    INY                         ; 968D
    TYA                         ; 968E
    CLC                         ; 968F
    ADC $92                     ; 9690
    STA $0E37,X                 ; 9692
    LDA #$00                    ; 9695
    ADC $93                     ; 9697
    STA $0E3D,X                 ; 9699
    RTS                         ; 969C
B1BC_969D:
    INY                         ; 969D
    LDA ($92),Y                 ; 969E
    STA $0E37,X                 ; 96A0
    INY                         ; 96A3
    LDA ($92),Y                 ; 96A4
    STA $0E3D,X                 ; 96A6
    RTS                         ; 96A9
SoundDelay:
; ten NOPs between APU writes
    NOP                         ; 96AA
    NOP                         ; 96AB
    NOP                         ; 96AC
    NOP                         ; 96AD
    NOP                         ; 96AE
    NOP                         ; 96AF
    NOP                         ; 96B0
    NOP                         ; 96B1
    NOP                         ; 96B2
    NOP                         ; 96B3
    RTS                         ; 96B4
UpdateSound:
; sound driver entry, called by the NMI with this bank at $8000: CheckPowerOff, starts the requested sound ($FE stops all), UpdateSoundChannels
    JSR CheckPowerOff           ; 96B5
    LDA $0EDF                   ; 96B8
    CMP #$FF                    ; 96BB
    BEQ B1BC_96CB               ; 96BD
    CMP #$FE                    ; 96BF
    BEQ B1BC_96CF               ; 96C1
    JSR StartRequestedSound     ; 96C3
    LDA #$FF                    ; 96C6
    STA $0EDF                   ; 96C8
B1BC_96CB:
    JSR UpdateSoundChannels     ; 96CB
    RTS                         ; 96CE
B1BC_96CF:
    LDA #$00                    ; 96CF
    STA $0E19                   ; 96D1
    STA $0E1A                   ; 96D4
    STA $0E1B                   ; 96D7
    STA $0E1C                   ; 96DA
    STA $0E1D                   ; 96DD
    STA $0E1E                   ; 96E0
    JSR SilenceApu              ; 96E3
    JSR UpdateSoundChannels     ; 96E6
    LDA #$FF                    ; 96E9
    STA $0EDF                   ; 96EB
    RTS                         ; 96EE
StartRequestedSound:
; the request byte through the sound number table, PlaySound
    LDY $0EDF                   ; 96EF
    LDA B1BC_9A9B,Y             ; 96F2
    JSR PlaySound               ; 96F5
    RTS                         ; 96F8
    .byte $8D,$DD,$0E,$A9,$3D,$20,$0B,$97,$AD,$DD,$0E,$20,$44,$8A,$A8,$A9
    .byte $07,$60
B1BC_970B:
    LDY #$31                    ; 970B
    CMP #$32                    ; 970D
    BEQ B1BC_9717               ; 970F
    CMP #$36                    ; 9711
    BEQ B1BC_9717               ; 9713
    LDY #$3D                    ; 9715
B1BC_9717:
    LDA #$07                    ; 9717
    RTS                         ; 9719
CheckPowerOff:
; CheckPowerInput, then CountIdleForPowerOff
    JSR CheckPowerInput         ; 971A
    JSR CountIdleForPowerOff    ; 971D
    RTS                         ; 9720
CheckPowerInput:
; $412C bit 7 against $0FF0: on a change, writes 4 to $411C and spoils the warm-boot signature $0FFC-$0FFF (power off), or jumps to ReturnToMenu while $0FF1 < $0FF4
    LDA $0FF0                   ; 9721
    EOR VT_412C                 ; 9724
    AND #$80                    ; 9727
    BEQ B1BC_975F               ; 9729
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$1F,$AD
    .byte $F1,$0F,$CD,$F4,$0F,$B0,$03,$4C,$D2,$DE,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F,$60,$A9,$00
    .byte $8D,$F1,$0F,$60
B1BC_975F:
    LDA $0FF0                   ; 975F
    BEQ B1BC_976E               ; 9762
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
B1BC_976E:
    RTS                         ; 976E
CountIdleForPowerOff:
; counts frames without a held button in $0FF2/$0FF3; when they reach $0FF6/$0FF7, writes 4 to $411C and spoils the signature
    LDA VT_412C                 ; 976F
    AND #$80                    ; 9772
    BNE B1BC_97B9               ; 9774
    LDA PadHeld                 ; 9776
    BEQ B1BC_9783               ; 9778
    LDA #$00                    ; 977A
    STA $0FF2                   ; 977C
    STA $0FF3                   ; 977F
    RTS                         ; 9782
B1BC_9783:
    LDA $0FF2                   ; 9783
    CLC                         ; 9786
    ADC #$01                    ; 9787
    STA $0FF2                   ; 9789
    LDA $0FF3                   ; 978C
    ADC #$00                    ; 978F
    STA $0FF3                   ; 9791
    LDA $0FF3                   ; 9794
    CMP $0FF7                   ; 9797
    BCC B1BC_97B9               ; 979A
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$13,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F
B1BC_97B9:
    RTS                         ; 97B9
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1BC_97C6:
    .byte $00,$04,$08,$0C,$00,$0C
B1BC_97CC:
    .byte $48,$8C,$F4,$8C,$08,$8D,$59,$8D
B1BC_97D4:
    .byte $36,$96,$36,$96,$47,$96,$84,$96,$57,$96,$36,$96
B1BC_97E0:
    .byte $33,$93,$5D,$93,$C3,$93,$93,$95
B1BC_97E8:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1BC_9800:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$7E,$9A,$00,$05,$7E,$9A,$00,$05,$84,$9A,$00,$05,$91,$9A
    .byte $00,$05,$91,$9A
B1BC_9844:
    .byte $A6,$98,$AC,$98,$B2,$98,$B8,$98,$BE,$98,$C5,$98,$CB,$98,$D1,$98
    .byte $D7,$98,$DE,$98,$E2,$98,$E8,$98,$EE,$98,$F8,$98,$FE,$98,$04,$99
    .byte $09,$99,$10,$99,$17,$99,$1D,$99,$22,$99,$28,$99,$2F,$99,$35,$99
    .byte $3C,$99,$42,$99,$4B,$99,$50,$99,$57,$99,$5D,$99,$64,$99,$6A,$99
    .byte $70,$99,$79,$99,$81,$99,$87,$99,$8C,$99,$92,$99,$99,$99,$A0,$99
    .byte $A6,$99,$AD,$99,$BC,$99,$CB,$99,$DA,$99,$E9,$99,$EE,$99,$EF,$99
    .byte $FF,$99,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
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
B1BC_9A0E:
    .byte $0F
B1BC_9A0F:
    .byte $00
B1BC_9A10:
    .byte $05
B1BC_9A11:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1BC_9A9B:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1BC_9ACB:
    .incbin "baserom.bin", $379ACB, $0535   ; 32% read by CPU
