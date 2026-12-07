; Surfs Up -- bank $1E5, file $3CA000-$3CBFFF, CPU $8000-$9FFF
; code 2541 bytes, CPU data 2209, graphics 0, untouched 3989
.segment "BANK_1E5"

    .incbin "baserom.bin", $3CA000, $0953   ; 71% read by CPU
StopAllSounds:
; clears the channel sound numbers $0C19-$0C1E and $0C7C, then SilenceAPU
    LDA #$00                    ; 8953
    STX $94                     ; 8955
    TAX                         ; 8957
B1E5_8958:
    STA $0C19,X                 ; 8958
    INX                         ; 895B
    CPX #$06                    ; 895C
    BCC B1E5_8958               ; 895E
    STA $0C7C                   ; 8960
    LDX $94                     ; 8963
SilenceAPU:
; SND_CHN, triangle off, volume $30 on squares and noise, sweep $7F
    LDA #$0B                    ; 8965
    STA SND_CHN                 ; 8967
    LDA #$00                    ; 896A
    STA TRI_LINEAR              ; 896C
    LDA #$0F                    ; 896F
    STA SND_CHN                 ; 8971
    LDA #$30                    ; 8974
    STA SQ1_VOL                 ; 8976
    JSR SoundRegisterDelay      ; 8979
    STA SQ2_VOL                 ; 897C
    JSR SoundRegisterDelay      ; 897F
    STA NOISE_VOL               ; 8982
    JSR SoundRegisterDelay      ; 8985
    LDA #$7F                    ; 8988
    JSR SoundRegisterDelay      ; 898A
    STA SQ1_SWEEP               ; 898D
    JSR SoundRegisterDelay      ; 8990
    STA SQ2_SWEEP               ; 8993
    RTS                         ; 8996
StartSound:
; sound number A ($0C70; $28 and up first StopAllSounds): for each channel of its header table whose current number is not higher, set the stream pointer $0C37/$0C3D and reset the channel state
    STA $0C70                   ; 8997
    CMP #$37                    ; 899A
    BCC B1E5_89A1               ; 899C
    .byte $4C,$B9,$8E
B1E5_89A1:
    CMP #$28                    ; 89A1
    BCC B1E5_89A8               ; 89A3
    JSR StopAllSounds           ; 89A5
B1E5_89A8:
    JMP B1E5_89AB               ; 89A8
B1E5_89AB:
    STX $96                     ; 89AB
    STY $97                     ; 89AD
    LDA $0C70                   ; 89AF
    ASL A                       ; 89B2
    TAY                         ; 89B3
    LDA B1E5_9A1E,Y             ; 89B4
    STA $9A                     ; 89B7
    INY                         ; 89B9
    LDA B1E5_9A1E,Y             ; 89BA
    STA $9B                     ; 89BD
    LDY #$00                    ; 89BF
    LDA ($9A),Y                 ; 89C1
    STA $9C                     ; 89C3
B1E5_89C5:
    INY                         ; 89C5
    LDA ($9A),Y                 ; 89C6
    TAX                         ; 89C8
    LDA $0C70                   ; 89C9
    CMP $0C19,X                 ; 89CC
    BCS B1E5_89D6               ; 89CF
    .byte $C8,$C8,$4C,$3C,$8A
B1E5_89D6:
    INY                         ; 89D6
    LDA ($9A),Y                 ; 89D7
    STA $0C37,X                 ; 89D9
    STA $98                     ; 89DC
    INY                         ; 89DE
    LDA ($9A),Y                 ; 89DF
    STA $0C3D,X                 ; 89E1
    STA $99                     ; 89E4
    LDA #$00                    ; 89E6
    STA $0C2B,X                 ; 89E8
    LDA #$01                    ; 89EB
    STA $0C13,X                 ; 89ED
    CPX #$03                    ; 89F0
    BEQ B1E5_8A20               ; 89F2
    LDA #$F8                    ; 89F4
    STA $0C67,X                 ; 89F6
    CPX #$05                    ; 89F9
    BEQ B1E5_8A20               ; 89FB
    LDA #$00                    ; 89FD
    STA $0C84,X                 ; 89FF
    STA $0C7F,X                 ; 8A02
    STA $0C98,X                 ; 8A05
    CPX #$04                    ; 8A08
    BEQ B1E5_8A20               ; 8A0A
    STA $0CA0,X                 ; 8A0C
    CPX #$02                    ; 8A0F
    BEQ B1E5_8A20               ; 8A11
    STA $0CCB,X                 ; 8A13
    LDA #$01                    ; 8A16
    STA $0CBF,X                 ; 8A18
    LDA #$80                    ; 8A1B
    STA $0CCD,X                 ; 8A1D
B1E5_8A20:
    STY $94                     ; 8A20
    LDY #$00                    ; 8A22
    LDA ($98),Y                 ; 8A24
    INY                         ; 8A26
    CMP #$10                    ; 8A27
    BCC B1E5_8A30               ; 8A29
    CPX #$04                    ; 8A2B
    BEQ B1E5_8A30               ; 8A2D
    DEY                         ; 8A2F
B1E5_8A30:
    TYA                         ; 8A30
    STA $0C25,X                 ; 8A31
    LDY $94                     ; 8A34
    LDA $0C70                   ; 8A36
    STA $0C19,X                 ; 8A39
    DEC $9C                     ; 8A3C
    BMI B1E5_8A43               ; 8A3E
    JMP B1E5_89C5               ; 8A40
B1E5_8A43:
    LDX $96                     ; 8A43
    LDY $97                     ; 8A45
    RTS                         ; 8A47
    .byte $8D,$6F,$0C,$C9,$00,$F0,$03,$4C,$65,$89,$AD,$1D,$0C,$D0,$0C,$AD
    .byte $19,$0C,$F0,$07,$A2,$00,$A0,$00,$20,$6E,$8A,$60
B1E5_8A64:
    LDA #$30                    ; 8A64
    STA SQ1_VOL,X               ; 8A66
    JSR SoundRegisterDelay      ; 8A69
    BNE B1E5_8A80               ; 8A6C
B1E5_8A6E:
    LDA $0C25,X                 ; 8A6E
    AND #$41                    ; 8A71
    ORA $0C7B                   ; 8A73
    BNE B1E5_8A64               ; 8A76
    LDA $0C6D,X                 ; 8A78
    JSR ApplyChannelVolume      ; 8A7B
    LDX #$00                    ; 8A7E
B1E5_8A80:
    LDA $0CBB,X                 ; 8A80
    STA SQ1_LO,Y                ; 8A83
    JSR SoundRegisterDelay      ; 8A86
    LDA $0C67,X                 ; 8A89
    ORA #$08                    ; 8A8C
    STA SQ1_HI,Y                ; 8A8E
    JMP SoundRegisterDelay      ; 8A91
    .byte $AD,$7C,$0C,$F0,$11,$EE,$82,$0C,$AD,$82,$0C,$CD,$7C,$0C,$D0,$06
    .byte $A9,$00,$8D,$82,$0C,$60,$AD,$12,$0C,$CD,$7B,$0C,$F0,$03,$20,$48
    .byte $8A
UpdateSoundChannels:
; for the six channels: UpdateSoundChannel where $0C19,X is not zero
    LDX #$00                    ; 8AB5
    LDY #$00                    ; 8AB7
B1E5_8AB9:
    STX $0C6A                   ; 8AB9
    STY $0C6F                   ; 8ABC
    LDA $0C19,X                 ; 8ABF
    BEQ B1E5_8AC7               ; 8AC2
    JSR UpdateSoundChannel      ; 8AC4
B1E5_8AC7:
    INX                         ; 8AC7
    CPX #$06                    ; 8AC8
    BEQ B1E5_8AD3               ; 8ACA
    LDA B1E5_9719,X             ; 8ACC
    TAY                         ; 8ACF
    JMP B1E5_8AB9               ; 8AD0
B1E5_8AD3:
    RTS                         ; 8AD3
UpdateSoundChannel:
; counts down the note time $0C13; at zero runs the stream (RunSoundStream), else steps the envelope
    JSR B1E5_965E               ; 8AD4
    LDA $0C7B                   ; 8AD7
    BEQ B1E5_8AE3               ; 8ADA
    .byte $BD,$19,$0C,$C9,$27,$D0,$F0
B1E5_8AE3:
    DEC $0C13,X                 ; 8AE3
    BNE B1E5_8AFA               ; 8AE6
    LDY #$00                    ; 8AE8
    LDA $0C37,X                 ; 8AEA
    STA $92                     ; 8AED
    LDA $0C3D,X                 ; 8AEF
    STA $93                     ; 8AF2
    LDA $0C25,X                 ; 8AF4
    JMP RunSoundStream          ; 8AF7
B1E5_8AFA:
    CPX #$02                    ; 8AFA
    BEQ B1E5_8B6F               ; 8AFC
    BCS B1E5_8AD3               ; 8AFE
    LDA $0C25,X                 ; 8B00
    AND #$41                    ; 8B03
    BNE B1E5_8AD3               ; 8B05
    LDA $0CCD,X                 ; 8B07
    BMI B1E5_8B30               ; 8B0A
    .byte $BD,$1F,$0C,$85,$94,$BD,$CD,$0C,$29,$10,$F0,$05,$A5,$94,$0A,$85
    .byte $94,$BD,$13,$0C,$38,$E5,$94,$F0,$3A,$B0,$F9,$BD,$25,$0C,$29,$06
    .byte $C9,$06,$F0,$0F
B1E5_8B30:
    LDA $0C84,X                 ; 8B30
    AND #$10                    ; 8B33
    BEQ B1E5_8B3F               ; 8B35
    .byte $DE,$BF,$0C,$D0,$03,$FE,$BF,$0C
B1E5_8B3F:
    DEC $0CAB,X                 ; 8B3F
    BNE B1E5_8B5E               ; 8B42
    INC $0CAB,X                 ; 8B44
    JSR CheckNoteRelease        ; 8B47
    LDA $0C25,X                 ; 8B4A
    AND #$06                    ; 8B4D
    TAY                         ; 8B4F
    LDA B1E5_971F,Y             ; 8B50
    STA $94                     ; 8B53
    INY                         ; 8B55
    LDA B1E5_971F,Y             ; 8B56
    STA $95                     ; 8B59
    JMP ($0094)                 ; 8B5B
B1E5_8B5E:
    RTS                         ; 8B5E
    .byte $BD,$A3,$0C,$85,$9E,$BD,$A6,$0C,$85,$9F,$20,$84,$91,$4C,$27,$8B
B1E5_8B6F:
    INC $0C76                   ; 8B6F
    LDA $0C76                   ; 8B72
    AND #$40                    ; 8B75
    BNE B1E5_8B9A               ; 8B77
    LDA $0C76                   ; 8B79
    AND #$0F                    ; 8B7C
    BNE B1E5_8B9A               ; 8B7E
    LDA $0C73,X                 ; 8B80
    BEQ B1E5_8B9A               ; 8B83
    CMP #$80                    ; 8B85
    BCS B1E5_8B9A               ; 8B87
    LDA $0C9B                   ; 8B89
    SEC                         ; 8B8C
    SBC #$40                    ; 8B8D
    BCC B1E5_8B9A               ; 8B8F
    .byte $8D,$9B,$0C,$8D,$08,$40,$20,$FD,$95
B1E5_8B9A:
    RTS                         ; 8B9A
StepVolumeEnvelope:
; reads envelope $0CA9 at position $0CAD from a table (loop commands $FB-$FF), sets the channel volume
    LDA $0CA9,X                 ; 8B9B
    ASL A                       ; 8B9E
    TAY                         ; 8B9F
    LDA B1E5_9797,Y             ; 8BA0
    STA $94                     ; 8BA3
    INY                         ; 8BA5
    LDA B1E5_9797,Y             ; 8BA6
    STA $95                     ; 8BA9
B1E5_8BAB:
    LDA $0CAD,X                 ; 8BAB
    TAY                         ; 8BAE
    LDA ($94),Y                 ; 8BAF
    CMP #$FB                    ; 8BB1
    BCS B1E5_8C10               ; 8BB3
    CMP #$10                    ; 8BB5
    BCC B1E5_8BC0               ; 8BB7
    LSR A                       ; 8BB9
    LSR A                       ; 8BBA
    LSR A                       ; 8BBB
    LSR A                       ; 8BBC
    STA $0CAB,X                 ; 8BBD
B1E5_8BC0:
    INC $0CAD,X                 ; 8BC0
    LDA ($94),Y                 ; 8BC3
    AND #$0F                    ; 8BC5
    BEQ SetChannelVolume        ; 8BC7
    SEC                         ; 8BC9
    SBC $0CD1,X                 ; 8BCA
    BCC B1E5_8BD3               ; 8BCD
    BEQ B1E5_8BD3               ; 8BCF
    BNE SetChannelVolume        ; 8BD1
B1E5_8BD3:
    .byte $A9,$01
SetChannelVolume:
; $0C6D = A, then ApplyChannelVolume
    STA $0C6D,X                 ; 8BD5
ApplyChannelVolume:
; volume minus the channel attenuation $0C7F, ORed with the duty $0C79, written to the channel's volume register
    ORA $0C6D,X                 ; 8BD8
    BEQ B1E5_8BE5               ; 8BDB
    SEC                         ; 8BDD
    SBC $0C7F,X                 ; 8BDE
    BCC B1E5_8C02               ; 8BE1
    BEQ B1E5_8C02               ; 8BE3
B1E5_8BE5:
    STA $94                     ; 8BE5
    LDA $0C84,X                 ; 8BE7
    AND #$20                    ; 8BEA
    BNE B1E5_8C06               ; 8BEC
    LDA $94                     ; 8BEE
    ORA $0C79,X                 ; 8BF0
B1E5_8BF3:
    JSR GetChannelRegister      ; 8BF3
    BCS B1E5_8BFE               ; 8BF6
    STA SQ1_VOL,X               ; 8BF8
    JSR SoundRegisterDelay      ; 8BFB
B1E5_8BFE:
    LDX $0C6A                   ; 8BFE
    RTS                         ; 8C01
B1E5_8C02:
    .byte $A9,$01,$D0,$DF
B1E5_8C06:
    LDA $0CCB,X                 ; 8C06
    AND #$F0                    ; 8C09
    ORA $94                     ; 8C0B
    JMP B1E5_8BF3               ; 8C0D
B1E5_8C10:
    CMP #$FE                    ; 8C10
    BEQ B1E5_8C22               ; 8C12
    BCS B1E5_8C95               ; 8C14
    .byte $FE,$AD,$0C,$BD,$AD,$0C,$9D,$B1,$0C,$4C,$AB,$8B
B1E5_8C22:
    INY                         ; 8C22
    INC $0CAF,X                 ; 8C23
    LDA ($94),Y                 ; 8C26
    CMP $0CAF,X                 ; 8C28
    BNE B1E5_8C3E               ; 8C2B
    LDA #$00                    ; 8C2D
    STA $0CAF,X                 ; 8C2F
    STA $0CB1,X                 ; 8C32
    INC $0CAD,X                 ; 8C35
    INC $0CAD,X                 ; 8C38
    JMP B1E5_8BAB               ; 8C3B
B1E5_8C3E:
    LDA $0CB1,X                 ; 8C3E
    STA $0CAD,X                 ; 8C41
    JMP B1E5_8BAB               ; 8C44
    .byte $DE,$AD,$0C,$30,$49,$DE,$6D,$0C,$30,$06,$BD,$6D,$0C,$4C,$D5,$8B
    .byte $FE,$6D,$0C,$60
    LDA $0C25,X                 ; 8C5B
    AND #$02                    ; 8C5E
    BNE B1E5_8CAC               ; 8C60
CheckNoteRelease:
; when the note time left $0C13 drops below $0CB3, sets the release bits (bits 1-2 of $0C25)
    LDA $0C25,X                 ; 8C62
    AND #$06                    ; 8C65
    CMP #$06                    ; 8C67
    BEQ B1E5_8C9F               ; 8C69
    LDA $0C13,X                 ; 8C6B
    CMP $0CB3,X                 ; 8C6E
    BCS B1E5_8C9F               ; 8C71
    LDA $0C25,X                 ; 8C73
    ORA #$06                    ; 8C76
    STA $0C25,X                 ; 8C78
    LDA $0CCB,X                 ; 8C7B
    AND #$0C                    ; 8C7E
    BNE B1E5_8CA0               ; 8C80
    JMP B1E5_8C85               ; 8C82
B1E5_8C85:
    LDA $0CCB,X                 ; 8C85
    AND #$02                    ; 8C88
    BEQ B1E5_8C94               ; 8C8A
    .byte $BD,$84,$0C,$09,$20,$9D,$84,$0C
B1E5_8C94:
    RTS                         ; 8C94
B1E5_8C95:
    LDA $0C25,X                 ; 8C95
    ORA #$04                    ; 8C98
    AND #$FD                    ; 8C9A
    STA $0C25,X                 ; 8C9C
B1E5_8C9F:
    RTS                         ; 8C9F
B1E5_8CA0:
    LSR A                       ; 8CA0
    LSR A                       ; 8CA1
    STA $94                     ; 8CA2
    JSR B1E5_8C85               ; 8CA4
    LDA $94                     ; 8CA7
    JMP SetChannelVolume        ; 8CA9
B1E5_8CAC:
    LDA $0CCD,X                 ; 8CAC
    BMI B1E5_8CDB               ; 8CAF
    .byte $84,$94,$BD,$CD,$0C,$29,$0F,$85,$96,$BD,$CF,$0C,$38,$E9,$01,$29
    .byte $03,$38,$E5,$96,$29,$03,$E0,$01,$D0,$02,$09,$04,$A8,$B9,$D3,$0C
    .byte $85,$9E,$B9,$DB,$0C,$85,$9F,$20,$57,$91
B1E5_8CDB:
    LDA $0CCB,X                 ; 8CDB
    AND #$0C                    ; 8CDE
    BNE B1E5_8C9F               ; 8CE0
    LDA $0CA9,X                 ; 8CE2
    BMI B1E5_8D0C               ; 8CE5
    LDA $0CAD,X                 ; 8CE7
    BMI B1E5_8D0C               ; 8CEA
    DEC $0CB9,X                 ; 8CEC
    BEQ B1E5_8CF4               ; 8CEF
    JMP StepVolumeEnvelope      ; 8CF1
B1E5_8CF4:
    INC $0CD1,X                 ; 8CF4
    LDA $0CD1,X                 ; 8CF7
    CMP #$10                    ; 8CFA
    BCC B1E5_8D03               ; 8CFC
    .byte $A9,$0F,$9D,$D1,$0C
B1E5_8D03:
    LDA $0CB7,X                 ; 8D03
    STA $0CB9,X                 ; 8D06
    JMP StepVolumeEnvelope      ; 8D09
B1E5_8D0C:
    DEC $0CB9,X                 ; 8D0C
    BNE B1E5_8C9F               ; 8D0F
    LDA $0CB7,X                 ; 8D11
    STA $0CB9,X                 ; 8D14
    DEC $0C6D,X                 ; 8D17
    BMI B1E5_8D25               ; 8D1A
    LDA #$01                    ; 8D1C
    CMP $0C6D,X                 ; 8D1E
    BEQ B1E5_8D25               ; 8D21
    BCS B1E5_8D2B               ; 8D23
B1E5_8D25:
    LDA $0C6D,X                 ; 8D25
    JMP ApplyChannelVolume      ; 8D28
B1E5_8D2B:
    INC $0C6D,X                 ; 8D2B
    RTS                         ; 8D2E
    .byte $BD,$C3,$0C,$0A,$A8,$B9,$97,$97,$85,$94,$C8,$B9,$97,$97,$85,$95
    .byte $BD,$C5,$0C,$A8,$B1,$94,$C9,$FB,$B0,$72,$C9,$10,$90,$07,$4A,$4A
    .byte $4A,$4A,$9D,$BF,$0C,$FE,$C5,$0C,$B1,$94,$29,$0F,$85,$94,$C9,$08
    .byte $B0,$07,$20,$76,$8D,$20,$8B,$8D,$60,$A9,$10,$38,$E5,$94,$85,$94
    .byte $20,$76,$8D,$20,$A1,$8D,$60,$BD,$C1,$0C,$AA,$A5,$94,$CA,$F0,$06
    .byte $18,$65,$94,$4C,$7C,$8D,$AE,$6A,$0C,$85,$94,$60,$18,$7D,$A3,$0C
    .byte $85,$9E,$90,$08,$BD,$A6,$0C,$85,$9F,$E6,$9F,$60,$BD,$A6,$0C,$85
    .byte $9F,$60,$BD,$A3,$0C,$38,$E5,$94,$B0,$0A,$85,$9E,$BD,$A6,$0C,$85
    .byte $9F,$C6,$9F,$60,$85,$9E,$BD,$A6,$0C,$85,$9F,$60,$C9,$FE,$F0,$0E
    .byte $B0,$31,$FE,$C5,$0C,$BD,$C5,$0C,$9D,$C7,$0C,$4C,$2F,$8D,$C8,$FE
    .byte $C9,$0C,$B1,$94,$DD,$C9,$0C,$D0,$11,$A9,$00,$9D,$C9,$0C,$9D,$C7
    .byte $0C,$FE,$C5,$0C,$FE,$C5,$0C,$4C,$2F,$8D,$BD,$C7,$0C,$9D,$C5,$0C
    .byte $4C,$2F,$8D,$A9,$FF,$9D,$BF,$0C,$60
RunSoundStream:
; bit 0 of $0C25 picks one of the two command parsers for the stream at ($92)
    LSR A                       ; 8DF8
    BCC B1E5_8DFE               ; 8DF9
    JMP B1E5_8EEA               ; 8DFB
B1E5_8DFE:
    LDA $0C6A                   ; 8DFE
    CMP #$03                    ; 8E01
    BEQ B1E5_8E2B               ; 8E03
    LDA ($92),Y                 ; 8E05
    AND #$F0                    ; 8E07
    CMP #$C0                    ; 8E09
    BCS B1E5_8E10               ; 8E0B
    JMP StartNote               ; 8E0D
B1E5_8E10:
    AND #$30                    ; 8E10
    LSR A                       ; 8E12
    LSR A                       ; 8E13
    LSR A                       ; 8E14
    TAX                         ; 8E15
    LDA B1E5_9733,X             ; 8E16
    STA $94                     ; 8E19
    INX                         ; 8E1B
    LDA B1E5_9733,X             ; 8E1C
    STA $95                     ; 8E1F
    LDX $0C6A                   ; 8E21
    LDA ($92),Y                 ; 8E24
    AND #$0F                    ; 8E26
    JMP ($0094)                 ; 8E28
B1E5_8E2B:
    LDA ($92),Y                 ; 8E2B
    AND #$F0                    ; 8E2D
    CMP #$F0                    ; 8E2F
    BNE B1E5_8E41               ; 8E31
    LDA ($92),Y                 ; 8E33
    AND #$0F                    ; 8E35
    CMP #$0B                    ; 8E37
    BCS B1E5_8E3E               ; 8E39
    JMP SetNoteDuration         ; 8E3B
B1E5_8E3E:
    JMP RunStreamControl        ; 8E3E
B1E5_8E41:
    CMP #$E0                    ; 8E41
    BEQ B1E5_8E87               ; 8E43
    CMP #$D0                    ; 8E45
    BEQ B1E5_8E4C               ; 8E47
    JMP SetNoteDuration         ; 8E49
B1E5_8E4C:
    LDA ($92),Y                 ; 8E4C
    AND #$0F                    ; 8E4E
    STA $0C1F,X                 ; 8E50
    LDA $0C25,X                 ; 8E53
    AND #$7F                    ; 8E56
    STA $0C25,X                 ; 8E58
    INY                         ; 8E5B
    JMP B1E5_8E2B               ; 8E5C
B1E5_8E5F:
    LDA ($92),Y                 ; 8E5F
    LSR A                       ; 8E61
    LSR A                       ; 8E62
    LSR A                       ; 8E63
    LSR A                       ; 8E64
    CMP #$0F                    ; 8E65
    BNE B1E5_8E6F               ; 8E67
    LDA #$0F                    ; 8E69
    STA SND_CHN                 ; 8E6B
    RTS                         ; 8E6E
B1E5_8E6F:
    CMP #$0C                    ; 8E6F
    BNE B1E5_8E74               ; 8E71
    RTS                         ; 8E73
B1E5_8E74:
    TAX                         ; 8E74
    LDA $0C28                   ; 8E75
    BMI B1E5_8EB2               ; 8E78
    LDA B1E5_970D,X             ; 8E7A
    LDX $0C6A                   ; 8E7D
    CMP #$37                    ; 8E80
    BCS B1E5_8EB9               ; 8E82
    JMP B1E5_964C               ; 8E84
B1E5_8E87:
    LDA $0C25,X                 ; 8E87
    ORA #$80                    ; 8E8A
    STA $0C25,X                 ; 8E8C
    LDA ($92),Y                 ; 8E8F
    AND #$0F                    ; 8E91
    CMP #$04                    ; 8E93
    BNE B1E5_8EA0               ; 8E95
    LDA #$03                    ; 8E97
    STA $0C96                   ; 8E99
B1E5_8E9C:
    INY                         ; 8E9C
    JMP B1E5_8E2B               ; 8E9D
B1E5_8EA0:
    CMP #$03                    ; 8EA0
    BNE B1E5_8EA9               ; 8EA2
    LDA #$0F                    ; 8EA4
    STA $0C96                   ; 8EA6
B1E5_8EA9:
    BNE B1E5_8E9C               ; 8EA9
    LDA #$1B                    ; 8EAB
    STA $0C96                   ; 8EAD
    BNE B1E5_8E9C               ; 8EB0
B1E5_8EB2:
    TXA                         ; 8EB2
    CLC                         ; 8EB3
    ADC $0C96                   ; 8EB4
    BNE B1E5_8EC2               ; 8EB7
B1E5_8EB9:
    SEC                         ; 8EB9
    SBC #$35                    ; 8EBA
    STA $0C70                   ; 8EBC
    LDA $0C70                   ; 8EBF
B1E5_8EC2:
    ASL A                       ; 8EC2
    ASL A                       ; 8EC3
    TAX                         ; 8EC4
    LDA #$0F                    ; 8EC5
    STA SND_CHN                 ; 8EC7
    LDA B1E5_9961,X             ; 8ECA
    STA DMC_FREQ                ; 8ECD
    LDA B1E5_9962,X             ; 8ED0
    STA DMC_RAW                 ; 8ED3
    LDA B1E5_9963,X             ; 8ED6
    STA DMC_START               ; 8ED9
    LDA B1E5_9964,X             ; 8EDC
    STA DMC_LEN                 ; 8EDF
    LDA #$1F                    ; 8EE2
    STA SND_CHN                 ; 8EE4
    LDX #$03                    ; 8EE7
    RTS                         ; 8EE9
B1E5_8EEA:
    LDA ($92),Y                 ; 8EEA
    CMP #$E6                    ; 8EEC
    BCS B1E5_8EF3               ; 8EEE
    JMP B1E5_8F08               ; 8EF0
B1E5_8EF3:
    CMP #$F0                    ; 8EF3
    BCC B1E5_8F04               ; 8EF5
    AND #$0F                    ; 8EF7
    CMP #$0B                    ; 8EF9
    BCC B1E5_8F00               ; 8EFB
    JMP RunStreamControl        ; 8EFD
B1E5_8F00:
    LDA ($92),Y                 ; 8F00
    .byte $D0,$04
B1E5_8F04:
    CPX #$05                    ; 8F04
    BEQ B1E5_8F08               ; 8F06
B1E5_8F08:
    AND #$F0                    ; 8F08
    CMP #$00                    ; 8F0A
    BNE B1E5_8F81               ; 8F0C
    LDA ($92),Y                 ; 8F0E
    AND #$0F                    ; 8F10
    BNE B1E5_8F17               ; 8F12
    .byte $4C,$81,$8F
B1E5_8F17:
    STA $0C1F,X                 ; 8F17
    LDA $0C25,X                 ; 8F1A
    AND #$F9                    ; 8F1D
    STA $0C25,X                 ; 8F1F
    INY                         ; 8F22
    LDA ($92),Y                 ; 8F23
    CPX #$02                    ; 8F25
    BEQ B1E5_8F6F               ; 8F27
    CPX #$05                    ; 8F29
    BNE B1E5_8F35               ; 8F2B
    LDA #$30                    ; 8F2D
    STA $0C79,X                 ; 8F2F
    JMP B1E5_8F79               ; 8F32
B1E5_8F35:
    STA $0C79,X                 ; 8F35
    INY                         ; 8F38
    LDA ($92),Y                 ; 8F39
    CMP #$88                    ; 8F3B
    BEQ B1E5_8F62               ; 8F3D
    .byte $BD,$25,$0C,$09,$80,$9D,$25,$0C,$B1,$92
B1E5_8F49:
    CPX #$04                    ; 8F49
    BNE B1E5_8F50               ; 8F4B
    STA $0C8C                   ; 8F4D
B1E5_8F50:
    JSR GetChannelRegister      ; 8F50
    BCS B1E5_8F5B               ; 8F53
    STA SQ1_SWEEP,X             ; 8F55
    JSR SoundRegisterDelay      ; 8F58
B1E5_8F5B:
    LDX $0C6A                   ; 8F5B
    INY                         ; 8F5E
B1E5_8F5F:
    JMP B1E5_8EEA               ; 8F5F
B1E5_8F62:
    LDA $0C25,X                 ; 8F62
    AND #$7F                    ; 8F65
    STA $0C25,X                 ; 8F67
    LDA #$7F                    ; 8F6A
    JMP B1E5_8F49               ; 8F6C
B1E5_8F6F:
    STA TRI_LINEAR              ; 8F6F
    JSR SoundRegisterDelay      ; 8F72
    INY                         ; 8F75
    JMP B1E5_8EEA               ; 8F76
B1E5_8F79:
    CMP #$00                    ; 8F79
    BNE B1E5_8F5F               ; 8F7B
    .byte $C8,$4C,$EA,$8E
B1E5_8F81:
    CPX #$05                    ; 8F81
    BNE B1E5_8F8C               ; 8F83
    LDA ($92),Y                 ; 8F85
    CMP #$10                    ; 8F87
    BNE B1E5_8F8C               ; 8F89
    .byte $C8
B1E5_8F8C:
    LDA $0C1F,X                 ; 8F8C
    STA $0C13,X                 ; 8F8F
    LDA ($92),Y                 ; 8F92
    CPX #$02                    ; 8F94
    BEQ B1E5_8FBB               ; 8F96
    LSR A                       ; 8F98
    LSR A                       ; 8F99
    LSR A                       ; 8F9A
    LSR A                       ; 8F9B
    STA $0C73,X                 ; 8F9C
    CPX #$05                    ; 8F9F
    BEQ B1E5_8FAD               ; 8FA1
    LDA $0C79,X                 ; 8FA3
    AND #$10                    ; 8FA6
    BEQ B1E5_8FD7               ; 8FA8
    LDA $0C73,X                 ; 8FAA
B1E5_8FAD:
    ORA $0C79,X                 ; 8FAD
B1E5_8FB0:
    JSR GetChannelRegister      ; 8FB0
    BCS B1E5_8FBB               ; 8FB3
    STA SQ1_VOL,X               ; 8FB5
    JSR SoundRegisterDelay      ; 8FB8
B1E5_8FBB:
    LDX $0C6A                   ; 8FBB
    LDA ($92),Y                 ; 8FBE
    AND #$0F                    ; 8FC0
    CPX #$05                    ; 8FC2
    BEQ B1E5_8FCF               ; 8FC4
    STA $9F                     ; 8FC6
    LDA ($92),Y                 ; 8FC8
    BEQ B1E5_8FCF               ; 8FCA
    INY                         ; 8FCC
    LDA ($92),Y                 ; 8FCD
B1E5_8FCF:
    STA $9E                     ; 8FCF
    JSR WriteChannelPeriod      ; 8FD1
    JMP SaveStreamPointer       ; 8FD4
B1E5_8FD7:
    LDA $0C79,X                 ; 8FD7
    JMP B1E5_8FB0               ; 8FDA
B1E5_8FDD:
    LDA ($92),Y                 ; 8FDD
    AND #$0F                    ; 8FDF
    TAX                         ; 8FE1
    INX                         ; 8FE2
    LDA #$00                    ; 8FE3
    STA $0C76                   ; 8FE5
    LDA $0C75                   ; 8FE8
    STA $94                     ; 8FEB
    BEQ B1E5_9006               ; 8FED
    CMP #$80                    ; 8FEF
    BCS B1E5_901D               ; 8FF1
    INC $94                     ; 8FF3
    LDA $94                     ; 8FF5
B1E5_8FF7:
    DEX                         ; 8FF7
    BEQ B1E5_9002               ; 8FF8
    CLC                         ; 8FFA
    ADC $94                     ; 8FFB
    BCS B1E5_9006               ; 8FFD
    JMP B1E5_8FF7               ; 8FFF
B1E5_9002:
    CMP #$80                    ; 9002
    BCC B1E5_9008               ; 9004
B1E5_9006:
    .byte $A9,$90
B1E5_9008:
    STA TRI_LINEAR              ; 9008
    JSR SoundRegisterDelay      ; 900B
    STA $0C9B                   ; 900E
    LDX $0C6A                   ; 9011
    LDA $0C84,X                 ; 9014
    BPL B1E5_901A               ; 9017
    .byte $60
B1E5_901A:
    JMP B1E5_90BB               ; 901A
B1E5_901D:
    SEC                         ; 901D
    SBC #$80                    ; 901E
    JMP B1E5_9008               ; 9020
B1E5_9023:
    LDA #$01                    ; 9023
    STA $0CAB,X                 ; 9025
    LDA $0C73,X                 ; 9028
    JSR SetChannelVolume        ; 902B
    LDA $0CA9,X                 ; 902E
    AND #$0F                    ; 9031
    STA $0CAD,X                 ; 9033
    LDA $0C25,X                 ; 9036
    AND #$BB                    ; 9039
    ORA #$02                    ; 903B
    STA $0C25,X                 ; 903D
    LDA $0C84,X                 ; 9040
    AND #$DF                    ; 9043
    STA $0C84,X                 ; 9045
    JMP B1E5_90BB               ; 9048
B1E5_904B:
    LDA $0C84,X                 ; 904B
    AND #$DF                    ; 904E
    STA $0C84,X                 ; 9050
    LDA $0CCB,X                 ; 9053
    LSR A                       ; 9056
    BCC B1E5_9061               ; 9057
    .byte $BD,$84,$0C,$09,$20,$9D,$84,$0C
B1E5_9061:
    RTS                         ; 9061
B1E5_9062:
    AND #$7F                    ; 9062
    STA $96                     ; 9064
    TXA                         ; 9066
    SEC                         ; 9067
    SBC $96                     ; 9068
    BCS B1E5_90D4               ; 906A
    SEC                         ; 906C
    SBC #$E8                    ; 906D
    TAX                         ; 906F
    LDA B1E5_973B,X             ; 9070
    STA $9E                     ; 9073
    INX                         ; 9075
    LDA B1E5_973B,X             ; 9076
    STA $9F                     ; 9079
    JMP B1E5_90E0               ; 907B
StartNote:
; note command: duration (SetNoteDuration), envelope restart, period from the note table shifted by the octave $0C9D, written by WriteChannelPeriod
    JSR SetNoteDuration         ; 907E
    CPX #$02                    ; 9081
    BNE B1E5_9088               ; 9083
    JMP B1E5_8FDD               ; 9085
B1E5_9088:
    JSR B1E5_904B               ; 9088
    LDA $0CA9,X                 ; 908B
    BMI B1E5_9023               ; 908E
    LDA #$00                    ; 9090
    STA $0CD1,X                 ; 9092
    STA $0CAD,X                 ; 9095
    STA $0CB1,X                 ; 9098
    STA $0CAF,X                 ; 909B
    STA $0CAB,X                 ; 909E
    INC $0CAB,X                 ; 90A1
    STY $96                     ; 90A4
    JSR StepVolumeEnvelope      ; 90A6
    LDY $96                     ; 90A9
    LDA $0C25,X                 ; 90AB
    AND #$B9                    ; 90AE
    STA $0C25,X                 ; 90B0
    LDA $0C84,X                 ; 90B3
    AND #$DF                    ; 90B6
    STA $0C84,X                 ; 90B8
B1E5_90BB:
    LDA ($92),Y                 ; 90BB
    AND #$F0                    ; 90BD
    LSR A                       ; 90BF
    LSR A                       ; 90C0
    LSR A                       ; 90C1
    TAX                         ; 90C2
    TYA                         ; 90C3
    PHA                         ; 90C4
    LDY $0C6A                   ; 90C5
    LDA $0CA0,Y                 ; 90C8
    BEQ B1E5_90D5               ; 90CB
    BMI B1E5_9062               ; 90CD
    TXA                         ; 90CF
    CLC                         ; 90D0
    ADC $0CA0,Y                 ; 90D1
B1E5_90D4:
    TAX                         ; 90D4
B1E5_90D5:
    LDA B1E5_9753,X             ; 90D5
    STA $9E                     ; 90D8
    INX                         ; 90DA
    LDA B1E5_9753,X             ; 90DB
    STA $9F                     ; 90DE
B1E5_90E0:
    PLA                         ; 90E0
    TAY                         ; 90E1
    LDX $0C6A                   ; 90E2
    LDA $0C9D,X                 ; 90E5
    TAX                         ; 90E8
B1E5_90E9:
    CPX #$05                    ; 90E9
    BEQ B1E5_90F4               ; 90EB
    LSR $9F                     ; 90ED
    ROR $9E                     ; 90EF
    INX                         ; 90F1
    BNE B1E5_90E9               ; 90F2
B1E5_90F4:
    LDX $0C6A                   ; 90F4
    LDA $9E                     ; 90F7
    STA $0CA3,X                 ; 90F9
    LDA $9F                     ; 90FC
    STA $0CA6,X                 ; 90FE
    CPX #$02                    ; 9101
    BEQ B1E5_9120               ; 9103
    LDA $0CCD,X                 ; 9105
    BMI B1E5_910D               ; 9108
    .byte $20,$84,$91
B1E5_910D:
    LDA $0C84,X                 ; 910D
    AND #$10                    ; 9110
    BEQ B1E5_9120               ; 9112
    .byte $BD,$BD,$0C,$D0,$07,$98,$48,$20,$2F,$8D,$68,$A8
B1E5_9120:
    JSR WriteChannelPeriod      ; 9120
    JMP SaveStreamPointer       ; 9123
WriteChannelPeriod:
; period $9E/$9F to the channel's period registers (high byte only when it changed)
    CPX #$05                    ; 9126
    BEQ B1E5_9157               ; 9128
    JSR ApplyPitchOffset        ; 912A
    CPX #$02                    ; 912D
    BEQ B1E5_9157               ; 912F
    LDA $0C84,X                 ; 9131
    AND #$10                    ; 9134
    BEQ B1E5_9140               ; 9136
    .byte $BD,$BF,$0C,$C9,$FF,$D0,$01,$60
B1E5_9140:
    LDA $9F                     ; 9140
    CMP $0C67,X                 ; 9142
    BNE B1E5_9159               ; 9145
    LDA $0C25,X                 ; 9147
    AND #$81                    ; 914A
    CMP #$81                    ; 914C
    BEQ B1E5_9157               ; 914E
    LDA $0C79,X                 ; 9150
    AND #$10                    ; 9153
    BNE B1E5_9169               ; 9155
B1E5_9157:
    LDA $9F                     ; 9157
B1E5_9159:
    STA $0C67,X                 ; 9159
    ORA #$08                    ; 915C
    JSR GetChannelRegister      ; 915E
    BCS B1E5_9169               ; 9161
    STA SQ1_HI,X                ; 9163
    JSR SoundRegisterDelay      ; 9166
B1E5_9169:
    LDA $9E                     ; 9169
    LDX $0C6A                   ; 916B
    CPX #$02                    ; 916E
    BCS B1E5_9175               ; 9170
    STA $0CBB,X                 ; 9172
B1E5_9175:
    JSR GetChannelRegister      ; 9175
    BCS B1E5_9180               ; 9178
    STA SQ1_LO,X                ; 917A
    JSR SoundRegisterDelay      ; 917D
B1E5_9180:
    LDX $0C6A                   ; 9180
    RTS                         ; 9183
    .byte $84,$94,$BD,$CF,$0C,$E0,$01,$D0,$02,$09,$04,$A8,$A5,$9F,$99,$DB
    .byte $0C,$A5,$9E,$99,$D3,$0C,$BD,$CD,$0C,$29,$40,$F0,$1B,$BD,$CD,$0C
    .byte $29,$BF,$9D,$CD,$0C,$A9,$03,$85,$96,$C8,$A5,$9F,$99,$DB,$0C,$A5
    .byte $9E,$99,$D3,$0C,$C6,$96,$D0,$F1,$A4,$94,$FE,$CF,$0C,$BD,$CF,$0C
    .byte $29,$03,$9D,$CF,$0C,$60
ApplyPitchOffset:
; adds the channel's pitch offset $0C98 (bit 7 picks the direction) to the period $9E/$9F
    LDA $0C98,X                 ; 91CA
    STA $94                     ; 91CD
    BEQ B1E5_91E2               ; 91CF
    .byte $10,$10,$29,$7F,$85,$94,$A5,$9E,$18,$65,$94,$85,$9E,$90,$02,$E6
    .byte $9F
B1E5_91E2:
    RTS                         ; 91E2
    .byte $A5,$9E,$38,$E5,$94,$85,$9E,$B0,$02,$C6,$9F,$60
B1E5_91EF:
    JSR SaveStreamPointer       ; 91EF
    DEY                         ; 91F2
    JMP B1E5_8E5F               ; 91F3
SetNoteDuration:
; note time $0C13 = $0C1F times the command's low nibble; sets the release time $0CB3
    LDA ($92),Y                 ; 91F6
    AND #$0F                    ; 91F8
B1E5_91FA:
    STA $94                     ; 91FA
    BEQ B1E5_920B               ; 91FC
    LDA $0C1F,X                 ; 91FE
B1E5_9201:
    CLC                         ; 9201
    ADC $0C1F,X                 ; 9202
    DEC $94                     ; 9205
    BNE B1E5_9201               ; 9207
    BEQ B1E5_920E               ; 9209
B1E5_920B:
    LDA $0C1F,X                 ; 920B
B1E5_920E:
    STA $0C13,X                 ; 920E
    CPX #$02                    ; 9211
    BCS B1E5_9230               ; 9213
    LDA $0C84,X                 ; 9215
    AND #$10                    ; 9218
    BEQ B1E5_9230               ; 921A
    .byte $BD,$BD,$0C,$9D,$BF,$0C,$FE,$BF,$0C,$A9,$00,$9D,$C5,$0C,$9D,$C9
    .byte $0C,$9D,$C7,$0C
B1E5_9230:
    CPX #$02                    ; 9230
    BEQ B1E5_9246               ; 9232
    CPX #$03                    ; 9234
    BEQ B1E5_91EF               ; 9236
    LDA $0CB5,X                 ; 9238
    JSR ScaleNoteTime           ; 923B
    STA $0CB3,X                 ; 923E
    LDA #$01                    ; 9241
    STA $0CB9,X                 ; 9243
B1E5_9246:
    RTS                         ; 9246
ScaleNoteTime:
; ($0C13 times the low nibble of A) divided by 16
    AND #$0F                    ; 9247
    STA $94                     ; 9249
    LDA #$00                    ; 924B
    STA $96                     ; 924D
    STA $97                     ; 924F
B1E5_9251:
    DEC $94                     ; 9251
    BMI B1E5_9263               ; 9253
    CLC                         ; 9255
    LDA $0C13,X                 ; 9256
    ADC $96                     ; 9259
    STA $96                     ; 925B
    BCC B1E5_9251               ; 925D
    .byte $E6,$97,$D0,$EE
B1E5_9263:
    ASL A                       ; 9263
    ROL $97                     ; 9264
    ASL A                       ; 9266
    ROL $97                     ; 9267
    ASL A                       ; 9269
    ROL $97                     ; 926A
    ASL A                       ; 926C
    ROL $97                     ; 926D
    LDA $97                     ; 926F
    RTS                         ; 9271
GetChannelRegister:
; X = APU register offset of channel X (from a table); carry set when channel 0 is overridden by channel 4 ($0C1D)
    PHA                         ; 9272
    CPX #$00                    ; 9273
    BEQ B1E5_927E               ; 9275
B1E5_9277:
    CLC                         ; 9277
B1E5_9278:
    LDA B1E5_9719,X             ; 9278
    TAX                         ; 927B
    PLA                         ; 927C
    RTS                         ; 927D
B1E5_927E:
    LDA $0C1D                   ; 927E
    BEQ B1E5_9277               ; 9281
    SEC                         ; 9283
    BNE B1E5_9278               ; 9284
    JSR B1E5_91FA               ; 9286
    LDA #$00                    ; 9289
    CPX #$02                    ; 928B
    BNE B1E5_9295               ; 928D
    JSR SilenceTriangle         ; 928F
    JMP B1E5_92A2               ; 9292
B1E5_9295:
    LDA #$30                    ; 9295
    JSR GetChannelRegister      ; 9297
    BCS B1E5_92A2               ; 929A
    STA SQ1_VOL,X               ; 929C
    JSR SoundRegisterDelay      ; 929F
B1E5_92A2:
    LDX $0C6A                   ; 92A2
    LDA $0C25,X                 ; 92A5
    ORA #$40                    ; 92A8
    STA $0C25,X                 ; 92AA
    JMP SaveStreamPointer       ; 92AD
    STA $0C1F,X                 ; 92B0
    INY                         ; 92B3
    LDA ($92),Y                 ; 92B4
    CPX #$02                    ; 92B6
    BEQ B1E5_930F               ; 92B8
    AND #$F0                    ; 92BA
    STA $0C79,X                 ; 92BC
    LDA ($92),Y                 ; 92BF
    AND #$0F                    ; 92C1
    STA $0C73,X                 ; 92C3
    INY                         ; 92C6
    LDA ($92),Y                 ; 92C7
    AND #$40                    ; 92C9
    BNE B1E5_92D2               ; 92CB
    LDA ($92),Y                 ; 92CD
    JMP B1E5_92DE               ; 92CF
B1E5_92D2:
    LDA $0C84,X                 ; 92D2
    ORA #$80                    ; 92D5
    STA $0C84,X                 ; 92D7
    LDA ($92),Y                 ; 92DA
    AND #$BF                    ; 92DC
B1E5_92DE:
    STA $0CA9,X                 ; 92DE
    BPL B1E5_92E7               ; 92E1
    .byte $A9,$00,$F0,$03
B1E5_92E7:
    LDA $0C73,X                 ; 92E7
    STA $0C7F,X                 ; 92EA
    INY                         ; 92ED
    LDA ($92),Y                 ; 92EE
    AND #$0F                    ; 92F0
    STA $0CB5,X                 ; 92F2
    LDA ($92),Y                 ; 92F5
    LSR A                       ; 92F7
    LSR A                       ; 92F8
    LSR A                       ; 92F9
    LSR A                       ; 92FA
    STA $0CB7,X                 ; 92FB
    LDA $0CB7,X                 ; 92FE
    BNE B1E5_9308               ; 9301
    .byte $A9,$01,$9D,$B7,$0C
B1E5_9308:
    STA $0CB9,X                 ; 9308
    INY                         ; 930B
    JMP B1E5_8DFE               ; 930C
B1E5_930F:
    STA $0C75                   ; 930F
    INY                         ; 9312
    JMP B1E5_8DFE               ; 9313
    STA $94                     ; 9316
    LDA $0C84,X                 ; 9318
    AND #$7F                    ; 931B
    STA $0C84,X                 ; 931D
    LDA $94                     ; 9320
    CMP #$06                    ; 9322
    BCS B1E5_932D               ; 9324
    STA $0C9D,X                 ; 9326
    INY                         ; 9329
    JMP B1E5_8DFE               ; 932A
B1E5_932D:
    AND #$0F                    ; 932D
    SEC                         ; 932F
    SBC #$06                    ; 9330
    ASL A                       ; 9332
    TAX                         ; 9333
    LDA B1E5_9345,X             ; 9334
    STA $94                     ; 9337
    INX                         ; 9339
    LDA B1E5_9345,X             ; 933A
    STA $95                     ; 933D
    LDX $0C6A                   ; 933F
    JMP ($0094)                 ; 9342
B1E5_9345:
    .byte $59,$93,$70,$93,$82,$93,$86,$93,$B8,$93,$CB,$93,$1B,$94,$4B,$94
    .byte $58,$94,$4B,$94,$C8,$B1,$92,$9D,$1F,$0C,$BD,$84,$0C,$10,$08,$BD
    .byte $1F,$0C,$29,$0F,$9D,$1F,$0C,$C8,$4C,$FE,$8D,$C8,$B1,$92,$9D,$A9
    .byte $0C,$BD,$84,$0C,$29,$7F,$9D,$84,$0C,$C8,$4C,$FE,$8D,$C8,$4C,$EE
    .byte $92
    INY                         ; 9386
    LDA ($92),Y                 ; 9387
    BEQ B1E5_93A0               ; 9389
    AND #$0F                    ; 938B
    BEQ B1E5_93B0               ; 938D
    .byte $B1,$92,$9D,$CB,$0C,$BD,$84,$0C,$09,$20,$9D,$84,$0C
B1E5_939C:
    INY                         ; 939C
    JMP B1E5_8DFE               ; 939D
B1E5_93A0:
    LDA $0C84,X                 ; 93A0
    AND #$DF                    ; 93A3
    STA $0C84,X                 ; 93A5
    LDA #$00                    ; 93A8
    STA $0CCB,X                 ; 93AA
    JMP B1E5_939C               ; 93AD
B1E5_93B0:
    LDA ($92),Y                 ; 93B0
    STA $0C79,X                 ; 93B2
    JMP B1E5_939C               ; 93B5
    INY                         ; 93B8
    LDA ($92),Y                 ; 93B9
    BMI B1E5_93C5               ; 93BB
    ASL A                       ; 93BD
B1E5_93BE:
    STA $0CA0,X                 ; 93BE
    INY                         ; 93C1
    JMP B1E5_8DFE               ; 93C2
B1E5_93C5:
    ASL A                       ; 93C5
    ORA #$80                    ; 93C6
    JMP B1E5_93BE               ; 93C8
    .byte $C8,$B1,$92,$F0,$3F,$38,$E9,$50,$9D,$C3,$0C,$BD,$84,$0C,$09,$10
    .byte $9D,$84,$0C,$C8,$B1,$92,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$94,$C6,$94,$F0,$0D,$BD,$1F,$0C,$18,$7D,$1F,$0C,$C6,$94,$D0
    .byte $F9,$F0,$03,$BD,$1F,$0C,$9D,$BD,$0C,$B1,$92,$29,$0F,$9D,$C1,$0C
    .byte $C8,$4C,$FE,$8D,$BD,$84,$0C,$29,$EF,$9D,$84,$0C,$C8,$4C,$FE,$8D
    .byte $C8,$BD,$84,$0C,$10,$08,$B1,$92,$29,$0F,$F0,$1D,$D0,$04,$B1,$92
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$CD,$0C
    .byte $A9,$00,$9D,$CF,$0C,$C8,$4C,$FE,$8D,$A9,$80,$9D,$CD,$0C,$D0,$F5
    .byte $C8,$B1,$92,$9D,$98,$0C,$BD,$25,$0C,$C8,$4C,$FE,$8D,$C8,$B1,$92
    .byte $8D,$7C,$0C,$A9,$00,$8D,$82,$0C,$C8,$4C,$FE,$8D
B1E5_9467:
    LDA $0C43,X                 ; 9467
    STA $0C37,X                 ; 946A
    LDA $0C49,X                 ; 946D
    STA $0C3D,X                 ; 9470
    JMP B1E5_94A9               ; 9473
B1E5_9476:
    INY                         ; 9476
    LDA ($92),Y                 ; 9477
    CMP #$FF                    ; 9479
    BNE B1E5_949F               ; 947B
    INY                         ; 947D
    LDA ($92),Y                 ; 947E
    STA $0C37,X                 ; 9480
    STA $94                     ; 9483
    INY                         ; 9485
    LDA ($92),Y                 ; 9486
    STA $0C3D,X                 ; 9488
    STA $93                     ; 948B
    LDA $94                     ; 948D
    STA $92                     ; 948F
    LDY #$00                    ; 9491
B1E5_9493:
    LDA $0C25,X                 ; 9493
    LSR A                       ; 9496
    BCS B1E5_949C               ; 9497
    JMP B1E5_8DFE               ; 9499
B1E5_949C:
    JMP B1E5_8EEA               ; 949C
B1E5_949F:
    INC $0C2B,X                 ; 949F
    CMP $0C2B,X                 ; 94A2
    BEQ B1E5_94B7               ; 94A5
    BCS B1E5_9467               ; 94A7
B1E5_94A9:
    LDY #$00                    ; 94A9
    LDA $0C37,X                 ; 94AB
    STA $92                     ; 94AE
    LDA $0C3D,X                 ; 94B0
    STA $93                     ; 94B3
    BNE B1E5_9493               ; 94B5
B1E5_94B7:
    LDA #$00                    ; 94B7
    STA $0C2B,X                 ; 94B9
    LDA $0C25,X                 ; 94BC
    AND #$F7                    ; 94BF
    STA $0C25,X                 ; 94C1
    INY                         ; 94C4
    TYA                         ; 94C5
    CLC                         ; 94C6
    ADC $92                     ; 94C7
    STA $92                     ; 94C9
    LDA #$00                    ; 94CB
    TAY                         ; 94CD
    ADC $93                     ; 94CE
    STA $93                     ; 94D0
    LDA $0C25,X                 ; 94D2
    LSR A                       ; 94D5
    BCS B1E5_94DB               ; 94D6
    .byte $4C,$FE,$8D
B1E5_94DB:
    LDA $0C25,X                 ; 94DB
    AND #$FB                    ; 94DE
    STA $0C25,X                 ; 94E0
    JMP B1E5_8EEA               ; 94E3
RunStreamControl:
; stream commands $FB-$FF: loop start/count, call, return, end
    CMP #$0E                    ; 94E6
    BEQ B1E5_9476               ; 94E8
    BCC B1E5_94EF               ; 94EA
    JMP EndSoundChannel         ; 94EC
B1E5_94EF:
    CMP #$0D                    ; 94EF
    BEQ B1E5_952C               ; 94F1
    CMP #$0C                    ; 94F3
    BEQ B1E5_9520               ; 94F5
    CMP #$0B                    ; 94F7
    BEQ B1E5_9506               ; 94F9
    .byte $B1,$92,$29,$0F,$9D,$7F,$0C,$C8,$4C,$FE,$8D
B1E5_9506:
    INY                         ; 9506
    TYA                         ; 9507
    CLC                         ; 9508
    ADC $92                     ; 9509
    STA $0C43,X                 ; 950B
    LDA #$00                    ; 950E
    ADC $93                     ; 9510
    STA $0C49,X                 ; 9512
    LDA $0C25,X                 ; 9515
    ORA #$08                    ; 9518
    STA $0C25,X                 ; 951A
    JMP RunSoundStream          ; 951D
B1E5_9520:
    INY                         ; 9520
    LDA $0C25,X                 ; 9521
    AND #$DF                    ; 9524
    STA $0C25,X                 ; 9526
    JMP RunSoundStream          ; 9529
B1E5_952C:
    LDA $0C25,X                 ; 952C
    AND #$20                    ; 952F
    BEQ B1E5_9536               ; 9531
    JMP B1E5_9554               ; 9533
B1E5_9536:
    JSR ReadStreamPointer       ; 9536
    INY                         ; 9539
    TYA                         ; 953A
    CLC                         ; 953B
    ADC $92                     ; 953C
    STA $0C5B,X                 ; 953E
    LDA #$00                    ; 9541
    TAY                         ; 9543
    ADC $93                     ; 9544
    STA $0C61,X                 ; 9546
    LDA $0C25,X                 ; 9549
    ORA #$20                    ; 954C
    STA $0C25,X                 ; 954E
    JMP B1E5_94A9               ; 9551
B1E5_9554:
    LDA $0C5B,X                 ; 9554
    STA $92                     ; 9557
    LDA $0C61,X                 ; 9559
    STA $93                     ; 955C
    LDA $0C25,X                 ; 955E
    AND #$DF                    ; 9561
    STA $0C25,X                 ; 9563
    LDY #$00                    ; 9566
    JMP RunSoundStream          ; 9568
EndSoundChannel:
; clears $0C19,X and jumps through the channel's end handler table
    LDA $0C19,X                 ; 956B
    STA $96                     ; 956E
    LDA #$00                    ; 9570
    STA $0C19,X                 ; 9572
    TXA                         ; 9575
    ASL A                       ; 9576
    TAX                         ; 9577
    LDA B1E5_9727,X             ; 9578
    STA $94                     ; 957B
    INX                         ; 957D
    LDA B1E5_9727,X             ; 957E
    STA $95                     ; 9581
    LDX $0C6A                   ; 9583
    JMP ($0094)                 ; 9586
    LDA #$30                    ; 9589
    JSR GetChannelRegister      ; 958B
    BCS B1E5_9596               ; 958E
    STA SQ1_VOL,X               ; 9590
    JSR SoundRegisterDelay      ; 9593
B1E5_9596:
    LDX $0C6A                   ; 9596
    RTS                         ; 9599
SilenceTriangle:
; SND_CHN $0B, triangle linear counter 0, SND_CHN $0F
    LDA #$0B                    ; 959A
    STA SND_CHN                 ; 959C
    LDA #$00                    ; 959F
    STA TRI_LINEAR              ; 95A1
    LDA #$0F                    ; 95A4
    STA SND_CHN                 ; 95A6
    RTS                         ; 95A9
    LDX $0C6F                   ; 95AA
    LDA #$30                    ; 95AD
    STA SQ1_VOL,X               ; 95AF
    JSR SoundRegisterDelay      ; 95B2
    LDA #$7F                    ; 95B5
    STA SQ1_SWEEP,X             ; 95B7
    JSR SoundRegisterDelay      ; 95BA
    LDA $0C29                   ; 95BD
    AND #$F9                    ; 95C0
    STA $0C29                   ; 95C2
    STX $0C9C                   ; 95C5
    LDA $0C19,X                 ; 95C8
    BEQ B1E5_95D3               ; 95CB
    LDY $0C6F                   ; 95CD
    JSR B1E5_8A6E               ; 95D0
B1E5_95D3:
    LDX $0C6A                   ; 95D3
    RTS                         ; 95D6
    .byte $A9,$30,$8D,$0C,$40,$20,$FD,$95,$60
SaveStreamPointer:
; stores ($92)+Y+1 as the channel's stream pointer $0C37/$0C3D
    INY                         ; 95E0
    TYA                         ; 95E1
    CLC                         ; 95E2
    ADC $92                     ; 95E3
    STA $0C37,X                 ; 95E5
    LDA #$00                    ; 95E8
    ADC $93                     ; 95EA
    STA $0C3D,X                 ; 95EC
    RTS                         ; 95EF
ReadStreamPointer:
; next two stream bytes to the channel's stream pointer $0C37/$0C3D
    INY                         ; 95F0
    LDA ($92),Y                 ; 95F1
    STA $0C37,X                 ; 95F3
    INY                         ; 95F6
    LDA ($92),Y                 ; 95F7
    STA $0C3D,X                 ; 95F9
    RTS                         ; 95FC
SoundRegisterDelay:
; ten NOPs; called after every APU register write
    NOP                         ; 95FD
    NOP                         ; 95FE
    NOP                         ; 95FF
    NOP                         ; 9600
    NOP                         ; 9601
    NOP                         ; 9602
    NOP                         ; 9603
    NOP                         ; 9604
    NOP                         ; 9605
    NOP                         ; 9606
    RTS                         ; 9607
UpdateSound:
; called by the NMI: power/idle checks, then sound request $0CDF ($FF none, $FE stop all, else StartSoundRequest), UpdateSoundChannels
    JSR CheckPowerAndIdle       ; 9608
    LDA $0CDF                   ; 960B
    CMP #$FF                    ; 960E
    BEQ B1E5_961E               ; 9610
    CMP #$FE                    ; 9612
    BEQ B1E5_9622               ; 9614
    JSR StartSoundRequest       ; 9616
    LDA #$FF                    ; 9619
    STA $0CDF                   ; 961B
B1E5_961E:
    JSR UpdateSoundChannels     ; 961E
    RTS                         ; 9621
B1E5_9622:
    LDA #$00                    ; 9622
    STA $0C19                   ; 9624
    STA $0C1A                   ; 9627
    STA $0C1B                   ; 962A
    STA $0C1C                   ; 962D
    STA $0C1D                   ; 9630
    STA $0C1E                   ; 9633
    JSR SilenceAPU              ; 9636
    JSR UpdateSoundChannels     ; 9639
    LDA #$FF                    ; 963C
    STA $0CDF                   ; 963E
    RTS                         ; 9641
StartSoundRequest:
; sound request $0CDF through a table to StartSound
    LDY $0CDF                   ; 9642
    LDA B1E5_99EE,Y             ; 9645
    JSR StartSound              ; 9648
    RTS                         ; 964B
B1E5_964C:
    STA $0CDD                   ; 964C
    LDA #$3D                    ; 964F
    JSR B1E5_965E               ; 9651
    LDA $0CDD                   ; 9654
    JSR StartSound              ; 9657
    TAY                         ; 965A
    LDA #$07                    ; 965B
    RTS                         ; 965D
B1E5_965E:
    LDY #$31                    ; 965E
    CMP #$32                    ; 9660
    BEQ B1E5_966A               ; 9662
    CMP #$36                    ; 9664
    BEQ B1E5_966A               ; 9666
    LDY #$3D                    ; 9668
B1E5_966A:
    LDA #$07                    ; 966A
    RTS                         ; 966C
CheckPowerAndIdle:
; CheckPowerButton then CheckIdlePowerOff
    JSR CheckPowerButton        ; 966D
    JSR CheckIdlePowerOff       ; 9670
    RTS                         ; 9673
CheckPowerButton:
; on a change of $412C bit 7: a short press jumps to ReturnToMenu, a hold of $0FF4 frames writes $411C (power off) and clears the signature $0FFC-$0FFF
    LDA $0FF0                   ; 9674
    EOR VT_412C                 ; 9677
    AND #$80                    ; 967A
    BEQ B1E5_96B2               ; 967C
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$1F,$AD
    .byte $F1,$0F,$CD,$F4,$0F,$B0,$03,$4C,$D1,$FA,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F,$60,$A9,$00
    .byte $8D,$F1,$0F,$60
B1E5_96B2:
    LDA $0FF0                   ; 96B2
    BEQ B1E5_96C1               ; 96B5
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
B1E5_96C1:
    RTS                         ; 96C1
CheckIdlePowerOff:
; idle counter $0FF2/$0FF3 reset by any held button; past $0FF6/$0FF7 writes $411C (power off) and clears the signature
    LDA VT_412C                 ; 96C2
    AND #$80                    ; 96C5
    BNE B1E5_970C               ; 96C7
    LDA PadHeld                 ; 96C9
    BEQ B1E5_96D6               ; 96CB
    LDA #$00                    ; 96CD
    STA $0FF2                   ; 96CF
    STA $0FF3                   ; 96D2
    RTS                         ; 96D5
B1E5_96D6:
    LDA $0FF2                   ; 96D6
    CLC                         ; 96D9
    ADC #$01                    ; 96DA
    STA $0FF2                   ; 96DC
    LDA $0FF3                   ; 96DF
    ADC #$00                    ; 96E2
    STA $0FF3                   ; 96E4
    LDA $0FF3                   ; 96E7
    CMP $0FF7                   ; 96EA
    BCC B1E5_970C               ; 96ED
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$13,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F
B1E5_970C:
    RTS                         ; 970C
B1E5_970D:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1E5_9719:
    .byte $00,$04,$08,$0C,$00,$0C
B1E5_971F:
    .byte $9B,$8B,$47,$8C,$5B,$8C,$AC,$8C
B1E5_9727:
    .byte $89,$95,$89,$95,$9A,$95,$D7,$95,$AA,$95,$89,$95
B1E5_9733:
    .byte $86,$92,$B0,$92,$16,$93,$E6,$94
B1E5_973B:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1E5_9753:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$D1,$99,$00,$05,$D1,$99,$00,$05,$D7,$99,$00,$05,$E4,$99
    .byte $00,$05,$E4,$99
B1E5_9797:
    .byte $F9,$97,$FF,$97,$05,$98,$0B,$98,$11,$98,$18,$98,$1E,$98,$24,$98
    .byte $2A,$98,$31,$98,$35,$98,$3B,$98,$41,$98,$4B,$98,$51,$98,$57,$98
    .byte $5C,$98,$63,$98,$6A,$98,$70,$98,$75,$98,$7B,$98,$82,$98,$88,$98
    .byte $8F,$98,$95,$98,$9E,$98,$A3,$98,$AA,$98,$B0,$98,$B7,$98,$BD,$98
    .byte $C3,$98,$CC,$98,$D4,$98,$DA,$98,$DF,$98,$E5,$98,$EC,$98,$F3,$98
    .byte $F9,$98,$00,$99,$0F,$99,$1E,$99,$2D,$99,$3C,$99,$41,$99,$42,$99
    .byte $52,$99,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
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
B1E5_9961:
    .byte $0F
B1E5_9962:
    .byte $00
B1E5_9963:
    .byte $05
B1E5_9964:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1E5_99EE:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1E5_9A1E:
    .incbin "baserom.bin", $3CBA1E, $05E2   ; 25% read by CPU
