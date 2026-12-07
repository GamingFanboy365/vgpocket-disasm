; Ricochet -- bank $154, file $2A8000-$2A9FFF, CPU $8000-$9FFF
; code 2372 bytes, CPU data 398, graphics 0, untouched 6799
.segment "BANK_154"

    .incbin "baserom.bin", $2A8000, $06BB   ; 14% read by CPU
SilenceSoundChannels:
; $4015 = $0B/$0F, triangle linear 0, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; 86BB
    STA SND_CHN                 ; 86BD
    LDA #$00                    ; 86C0
    STA TRI_LINEAR              ; 86C2
    LDA #$0F                    ; 86C5
    STA SND_CHN                 ; 86C7
    LDA #$30                    ; 86CA
    STA SQ1_VOL                 ; 86CC
    JSR ApuWriteDelay           ; 86CF
    STA SQ2_VOL                 ; 86D2
    JSR ApuWriteDelay           ; 86D5
    STA NOISE_VOL               ; 86D8
    JSR ApuWriteDelay           ; 86DB
    LDA #$7F                    ; 86DE
    JSR ApuWriteDelay           ; 86E0
    STA SQ1_SWEEP               ; 86E3
    JSR ApuWriteDelay           ; 86E6
    STA SQ2_SWEEP               ; 86E9
    RTS                         ; 86EC
StartSound:
; A = sound number ($055E): pointer table at $9774, sets up each listed channel whose priority $0507,X is not higher
    STA $055E                   ; 86ED
    CMP #$37                    ; 86F0
    BCC B154_86F7               ; 86F2
    .byte $4C,$0F,$8C
B154_86F7:
    CMP #$28                    ; 86F7
    BCC B154_86FE               ; 86F9
    .byte $20,$A9,$86
B154_86FE:
    JMP B154_8701               ; 86FE
B154_8701:
    STX $F4                     ; 8701
    STY $F5                     ; 8703
    LDA $055E                   ; 8705
    ASL A                       ; 8708
    TAY                         ; 8709
    LDA B154_9774,Y             ; 870A
    STA $F8                     ; 870D
    INY                         ; 870F
    LDA B154_9774,Y             ; 8710
    STA $F9                     ; 8713
    LDY #$00                    ; 8715
    LDA ($F8),Y                 ; 8717
    STA $FA                     ; 8719
    INY                         ; 871B
    LDA ($F8),Y                 ; 871C
    TAX                         ; 871E
    LDA $055E                   ; 871F
    CMP $0507,X                 ; 8722
    BCS B154_872C               ; 8725
    .byte $C8,$C8,$4C,$92,$87
B154_872C:
    INY                         ; 872C
    LDA ($F8),Y                 ; 872D
    STA $0525,X                 ; 872F
    STA $F6                     ; 8732
    INY                         ; 8734
    LDA ($F8),Y                 ; 8735
    STA $052B,X                 ; 8737
    STA $F7                     ; 873A
    LDA #$00                    ; 873C
    STA $0519,X                 ; 873E
    LDA #$01                    ; 8741
    STA $0501,X                 ; 8743
    CPX #$03                    ; 8746
    BEQ B154_8776               ; 8748
    LDA #$F8                    ; 874A
    STA $0555,X                 ; 874C
    CPX #$05                    ; 874F
    BEQ B154_8776               ; 8751
    LDA #$00                    ; 8753
    STA $0572,X                 ; 8755
    STA $056D,X                 ; 8758
    STA $0586,X                 ; 875B
    CPX #$04                    ; 875E
    BEQ B154_8776               ; 8760
    .byte $9D,$8E,$05,$E0,$02,$F0,$0D,$9D,$B9,$05,$A9,$01,$9D,$AD,$05,$A9
    .byte $80,$9D,$BB,$05
B154_8776:
    STY $F2                     ; 8776
    LDY #$00                    ; 8778
    LDA ($F6),Y                 ; 877A
    INY                         ; 877C
    CMP #$10                    ; 877D
    BCC B154_8786               ; 877F
    .byte $E0,$04,$F0,$01,$88
B154_8786:
    TYA                         ; 8786
    STA $0513,X                 ; 8787
    LDY $F2                     ; 878A
    LDA $055E                   ; 878C
    STA $0507,X                 ; 878F
    DEC $FA                     ; 8792
    BMI B154_8799               ; 8794
    .byte $4C,$1B,$87
B154_8799:
    LDX $F4                     ; 8799
    LDY $F5                     ; 879B
    RTS                         ; 879D
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$BB,$86,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0,$00,$20,$C4,$87,$60,$A9,$30,$9D,$00
    .byte $40,$20,$53,$93,$D0,$12,$BD,$13,$05,$29,$41,$0D,$69,$05,$D0,$EC
    .byte $BD,$5B,$05,$20,$2E,$89,$A2,$00,$BD,$A9,$05,$99,$02,$40,$20,$53
    .byte $93,$BD,$55,$05,$09,$08,$99,$03,$40,$4C,$53,$93,$AD,$6A,$05,$F0
    .byte $11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06,$A9,$00,$8D,$70
    .byte $05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$9E,$87
UpdateSoundChannels:
; loops X over six channels (register offset from $946F) and runs UpdateSoundChannel for each active one ($0507,X != 0)
    LDX #$00                    ; 880B
    LDY #$00                    ; 880D
B154_880F:
    STX $0558                   ; 880F
    STY $055D                   ; 8812
    LDA $0507,X                 ; 8815
    BEQ B154_881D               ; 8818
    JSR UpdateSoundChannel      ; 881A
B154_881D:
    INX                         ; 881D
    CPX #$06                    ; 881E
    BEQ B154_8829               ; 8820
    LDA B154_946F,X             ; 8822
    TAY                         ; 8825
    JMP B154_880F               ; 8826
B154_8829:
    RTS                         ; 8829
UpdateSoundChannel:
; counts down note length $0501,X; at zero reads the channel's data stream ($0525/$052B,X); else steps envelopes
    JSR SelectSoundStubY        ; 882A
    LDA $0569                   ; 882D
    BEQ B154_8839               ; 8830
    .byte $BD,$07,$05,$C9,$27,$D0,$F0
B154_8839:
    DEC $0501,X                 ; 8839
    BNE B154_8850               ; 883C
    LDY #$00                    ; 883E
    LDA $0525,X                 ; 8840
    STA $F0                     ; 8843
    LDA $052B,X                 ; 8845
    STA $F1                     ; 8848
    LDA $0513,X                 ; 884A
    JMP ParseChannelStream      ; 884D
B154_8850:
    CPX #$02                    ; 8850
    BEQ B154_88C5               ; 8852
    BCS B154_8829               ; 8854
    .byte $BD,$13,$05,$29,$41,$D0,$CC,$BD,$BB,$05,$30,$24,$BD,$0D,$05,$85
    .byte $F2,$BD,$BB,$05,$29,$10,$F0,$05,$A5,$F2,$0A,$85,$F2,$BD,$01,$05
    .byte $38,$E5,$F2,$F0,$3A,$B0,$F9,$BD,$13,$05,$29,$06,$C9,$06,$F0,$0F
    .byte $BD,$72,$05,$29,$10,$F0,$08,$DE,$AD,$05,$D0,$03,$FE,$AD,$05,$DE
    .byte $99,$05,$D0,$1A,$FE,$99,$05,$20,$B8,$89,$BD,$13,$05,$29,$06,$A8
    .byte $B9,$75,$94,$85,$F2,$C8,$B9,$75,$94,$85,$F3,$6C,$F2,$00,$60,$BD
    .byte $91,$05,$85,$FC,$BD,$94,$05,$85,$FD,$20,$DA,$8E,$4C,$7D,$88
B154_88C5:
    INC $0564                   ; 88C5
    LDA $0564                   ; 88C8
    AND #$40                    ; 88CB
    BNE B154_88F0               ; 88CD
    LDA $0564                   ; 88CF
    AND #$0F                    ; 88D2
    BNE B154_88F0               ; 88D4
    LDA $0561,X                 ; 88D6
    BEQ B154_88F0               ; 88D9
    CMP #$80                    ; 88DB
    BCS B154_88F0               ; 88DD
    LDA $0589                   ; 88DF
    SEC                         ; 88E2
    SBC #$40                    ; 88E3
    BCC B154_88F0               ; 88E5
    STA $0589                   ; 88E7
    STA TRI_LINEAR              ; 88EA
    JSR ApuWriteDelay           ; 88ED
B154_88F0:
    RTS                         ; 88F0
StepVolumeEnvelope:
; reads envelope table $94ED (index $0597,X, position $059B,X) and writes the volume
    LDA $0597,X                 ; 88F1
    ASL A                       ; 88F4
    TAY                         ; 88F5
    LDA B154_94ED,Y             ; 88F6
    STA $F2                     ; 88F9
    INY                         ; 88FB
    LDA B154_94ED,Y             ; 88FC
    STA $F3                     ; 88FF
B154_8901:
    LDA $059B,X                 ; 8901
    TAY                         ; 8904
    LDA ($F2),Y                 ; 8905
    CMP #$FB                    ; 8907
    BCS B154_8966               ; 8909
    CMP #$10                    ; 890B
    BCC B154_8916               ; 890D
    LSR A                       ; 890F
    LSR A                       ; 8910
    LSR A                       ; 8911
    LSR A                       ; 8912
    STA $0599,X                 ; 8913
B154_8916:
    INC $059B,X                 ; 8916
    LDA ($F2),Y                 ; 8919
    AND #$0F                    ; 891B
    BEQ SetChannelVolume        ; 891D
    SEC                         ; 891F
    SBC $05BF,X                 ; 8920
    BCC B154_8929               ; 8923
    BEQ B154_8929               ; 8925
    BNE SetChannelVolume        ; 8927
B154_8929:
    LDA #$01                    ; 8929
SetChannelVolume:
; stores A in the channel volume $055B,X, then RefreshChannelVolume
    STA $055B,X                 ; 892B
RefreshChannelVolume:
; volume $055B,X less $056D,X, ORed with duty $0567,X, written to $4000,X unless the channel is taken over
    ORA $055B,X                 ; 892E
    BEQ B154_893B               ; 8931
    SEC                         ; 8933
    SBC $056D,X                 ; 8934
    BCC B154_8958               ; 8937
    BEQ B154_8958               ; 8939
B154_893B:
    STA $F2                     ; 893B
    LDA $0572,X                 ; 893D
    AND #$20                    ; 8940
    BNE B154_895C               ; 8942
    LDA $F2                     ; 8944
    ORA $0567,X                 ; 8946
B154_8949:
    JSR GetChannelRegOffset     ; 8949
    BCS B154_8954               ; 894C
    STA SQ1_VOL,X               ; 894E
    JSR ApuWriteDelay           ; 8951
B154_8954:
    LDX $0558                   ; 8954
    RTS                         ; 8957
B154_8958:
    LDA #$01                    ; 8958
    BNE B154_893B               ; 895A
B154_895C:
    LDA $05B9,X                 ; 895C
    AND #$F0                    ; 895F
    ORA $F2                     ; 8961
    JMP B154_8949               ; 8963
B154_8966:
    CMP #$FE                    ; 8966
    BEQ B154_8978               ; 8968
    BCS B154_89EB               ; 896A
    INC $059B,X                 ; 896C
    LDA $059B,X                 ; 896F
    STA $059F,X                 ; 8972
    JMP B154_8901               ; 8975
B154_8978:
    INY                         ; 8978
    INC $059D,X                 ; 8979
    LDA ($F2),Y                 ; 897C
    CMP $059D,X                 ; 897E
    BNE B154_8994               ; 8981
    LDA #$00                    ; 8983
    STA $059D,X                 ; 8985
    STA $059F,X                 ; 8988
    INC $059B,X                 ; 898B
    INC $059B,X                 ; 898E
    JMP B154_8901               ; 8991
B154_8994:
    LDA $059F,X                 ; 8994
    STA $059B,X                 ; 8997
    JMP B154_8901               ; 899A
    .byte $DE,$9B,$05,$30,$49,$DE,$5B,$05,$30,$06,$BD,$5B,$05,$4C,$2B,$89
    .byte $FE,$5B,$05,$60,$BD,$13,$05,$29,$02,$D0,$4A,$BD,$13,$05,$29,$06
    .byte $C9,$06,$F0,$34,$BD,$01,$05,$DD,$A1,$05,$B0,$2C,$BD,$13,$05,$09
    .byte $06,$9D,$13,$05,$BD,$B9,$05,$29,$0C,$D0,$1E,$4C,$DB,$89,$BD,$B9
    .byte $05,$29,$02,$F0,$08,$BD,$72,$05,$09,$20,$9D,$72,$05,$60
B154_89EB:
    LDA $0513,X                 ; 89EB
    ORA #$04                    ; 89EE
    AND #$FD                    ; 89F0
    STA $0513,X                 ; 89F2
    RTS                         ; 89F5
    .byte $4A,$4A,$85,$F2,$20,$DB,$89,$A5,$F2,$4C,$2B,$89,$BD,$BB,$05,$30
    .byte $2A,$84,$F2,$BD,$BB,$05,$29,$0F,$85,$F4,$BD,$BD,$05,$38,$E9,$01
    .byte $29,$03,$38,$E5,$F4,$29,$03,$E0,$01,$D0,$02,$09,$04,$A8,$B9,$C1
    .byte $05,$85,$FC,$B9,$C9,$05,$85,$FD,$20,$AD,$8E,$BD,$B9,$05,$29,$0C
    .byte $D0,$BD,$BD,$97,$05,$30,$25,$BD,$9B,$05,$30,$20,$DE,$A7,$05,$F0
    .byte $03,$4C,$F1,$88,$FE,$BF,$05,$BD,$BF,$05,$C9,$10,$90,$05,$A9,$0F
    .byte $9D,$BF,$05,$BD,$A5,$05,$9D,$A7,$05,$4C,$F1,$88,$DE,$A7,$05,$D0
    .byte $8E,$BD,$A5,$05,$9D,$A7,$05,$DE,$5B,$05,$30,$09,$A9,$01,$DD,$5B
    .byte $05,$F0,$02,$B0,$06,$BD,$5B,$05,$4C,$2E,$89,$FE,$5B,$05,$60
StepPitchEnvelope:
; reads the pitch-envelope table $94ED (index $05B1,X, position $05B3,X): step * $05AF,X added to or taken from the base period; $FB-$FF loop/end codes
    LDA $05B1,X                 ; 8A85
    ASL A                       ; 8A88
    TAY                         ; 8A89
    LDA B154_94ED,Y             ; 8A8A
    STA $F2                     ; 8A8D
    INY                         ; 8A8F
    LDA B154_94ED,Y             ; 8A90
    STA $F3                     ; 8A93
    LDA $05B3,X                 ; 8A95
    TAY                         ; 8A98
    LDA ($F2),Y                 ; 8A99
    CMP #$FB                    ; 8A9B
    BCS B154_8B11               ; 8A9D
    CMP #$10                    ; 8A9F
    BCC B154_8AAA               ; 8AA1
    LSR A                       ; 8AA3
    LSR A                       ; 8AA4
    LSR A                       ; 8AA5
    LSR A                       ; 8AA6
    STA $05AD,X                 ; 8AA7
B154_8AAA:
    INC $05B3,X                 ; 8AAA
    LDA ($F2),Y                 ; 8AAD
    AND #$0F                    ; 8AAF
    STA $F2                     ; 8AB1
    CMP #$08                    ; 8AB3
    BCS B154_8ABE               ; 8AB5
    JSR ScalePitchStep          ; 8AB7
    JSR AddToBasePeriod         ; 8ABA
    RTS                         ; 8ABD
B154_8ABE:
    LDA #$10                    ; 8ABE
    SEC                         ; 8AC0
    SBC $F2                     ; 8AC1
    STA $F2                     ; 8AC3
    JSR ScalePitchStep          ; 8AC5
    JSR SubtractFromBasePeriod  ; 8AC8
    RTS                         ; 8ACB
ScalePitchStep:
; $F2 = $F2 * $05AF,X by repeated addition
    LDA $05AF,X                 ; 8ACC
    TAX                         ; 8ACF
    LDA $F2                     ; 8AD0
B154_8AD2:
    DEX                         ; 8AD2
    BEQ B154_8ADB               ; 8AD3
    CLC                         ; 8AD5
    ADC $F2                     ; 8AD6
    JMP B154_8AD2               ; 8AD8
B154_8ADB:
    LDX $0558                   ; 8ADB
    STA $F2                     ; 8ADE
    RTS                         ; 8AE0
AddToBasePeriod:
; $FC/$FD = base period $0591/$0594,X + A
    CLC                         ; 8AE1
    ADC $0591,X                 ; 8AE2
    STA $FC                     ; 8AE5
    BCC B154_8AF1               ; 8AE7
    LDA $0594,X                 ; 8AE9
    STA $FD                     ; 8AEC
    INC $FD                     ; 8AEE
    RTS                         ; 8AF0
B154_8AF1:
    LDA $0594,X                 ; 8AF1
    STA $FD                     ; 8AF4
    RTS                         ; 8AF6
SubtractFromBasePeriod:
; $FC/$FD = base period $0591/$0594,X - $F2
    LDA $0591,X                 ; 8AF7
    SEC                         ; 8AFA
    SBC $F2                     ; 8AFB
    BCS B154_8B09               ; 8AFD
    STA $FC                     ; 8AFF
    LDA $0594,X                 ; 8B01
    STA $FD                     ; 8B04
    DEC $FD                     ; 8B06
    RTS                         ; 8B08
B154_8B09:
    STA $FC                     ; 8B09
    LDA $0594,X                 ; 8B0B
    STA $FD                     ; 8B0E
    RTS                         ; 8B10
B154_8B11:
    CMP #$FE                    ; 8B11
    BEQ B154_8B23               ; 8B13
    BCS B154_8B48               ; 8B15
    INC $05B3,X                 ; 8B17
    LDA $05B3,X                 ; 8B1A
    STA $05B5,X                 ; 8B1D
    JMP StepPitchEnvelope       ; 8B20
B154_8B23:
    INY                         ; 8B23
    INC $05B7,X                 ; 8B24
    LDA ($F2),Y                 ; 8B27
    CMP $05B7,X                 ; 8B29
    BNE B154_8B3F               ; 8B2C
    LDA #$00                    ; 8B2E
    STA $05B7,X                 ; 8B30
    STA $05B5,X                 ; 8B33
    INC $05B3,X                 ; 8B36
    INC $05B3,X                 ; 8B39
    JMP StepPitchEnvelope       ; 8B3C
B154_8B3F:
    LDA $05B5,X                 ; 8B3F
    STA $05B3,X                 ; 8B42
    JMP StepPitchEnvelope       ; 8B45
B154_8B48:
    LDA #$FF                    ; 8B48
    STA $05AD,X                 ; 8B4A
    RTS                         ; 8B4D
ParseChannelStream:
; reached by JMP from UpdateSoundChannel and the command handlers: data byte at ($F0),Y, $C0 and up dispatched through the pointer table $9489, others handled as notes ($8DD4)
    LSR A                       ; 8B4E
    BCC B154_8B54               ; 8B4F
    JMP B154_8C40               ; 8B51
B154_8B54:
    LDA $0558                   ; 8B54
    CMP #$03                    ; 8B57
    BEQ B154_8B81               ; 8B59
    LDA ($F0),Y                 ; 8B5B
    AND #$F0                    ; 8B5D
    CMP #$C0                    ; 8B5F
    BCS B154_8B66               ; 8B61
    JMP B154_8DD4               ; 8B63
B154_8B66:
    AND #$30                    ; 8B66
    LSR A                       ; 8B68
    LSR A                       ; 8B69
    LSR A                       ; 8B6A
    TAX                         ; 8B6B
    LDA B154_9489,X             ; 8B6C
    STA $F2                     ; 8B6F
    INX                         ; 8B71
    LDA B154_9489,X             ; 8B72
    STA $F3                     ; 8B75
    LDX $0558                   ; 8B77
    LDA ($F0),Y                 ; 8B7A
    AND #$0F                    ; 8B7C
    JMP ($00F2)                 ; 8B7E
B154_8B81:
    LDA ($F0),Y                 ; 8B81
    AND #$F0                    ; 8B83
    CMP #$F0                    ; 8B85
    BNE B154_8B97               ; 8B87
    LDA ($F0),Y                 ; 8B89
    AND #$0F                    ; 8B8B
    CMP #$0B                    ; 8B8D
    BCS B154_8B94               ; 8B8F
    JMP SetNoteLengthFromStream ; 8B91
B154_8B94:
    JMP B154_923C               ; 8B94
B154_8B97:
    CMP #$E0                    ; 8B97
    BEQ B154_8BDD               ; 8B99
    CMP #$D0                    ; 8B9B
    BEQ B154_8BA2               ; 8B9D
    JMP SetNoteLengthFromStream ; 8B9F
B154_8BA2:
    LDA ($F0),Y                 ; 8BA2
    AND #$0F                    ; 8BA4
    STA $050D,X                 ; 8BA6
    LDA $0513,X                 ; 8BA9
    AND #$7F                    ; 8BAC
    STA $0513,X                 ; 8BAE
    INY                         ; 8BB1
    JMP B154_8B81               ; 8BB2
B154_8BB5:
    LDA ($F0),Y                 ; 8BB5
    LSR A                       ; 8BB7
    LSR A                       ; 8BB8
    LSR A                       ; 8BB9
    LSR A                       ; 8BBA
    CMP #$0F                    ; 8BBB
    BNE B154_8BC5               ; 8BBD
    LDA #$0F                    ; 8BBF
    STA SND_CHN                 ; 8BC1
    RTS                         ; 8BC4
B154_8BC5:
    CMP #$0C                    ; 8BC5
    BNE B154_8BCA               ; 8BC7
    RTS                         ; 8BC9
B154_8BCA:
    TAX                         ; 8BCA
    LDA $0516                   ; 8BCB
    BMI B154_8C08               ; 8BCE
    LDA B154_9463,X             ; 8BD0
    LDX $0558                   ; 8BD3
    CMP #$37                    ; 8BD6
    BCS B154_8C0F               ; 8BD8
    JMP B154_93A2               ; 8BDA
B154_8BDD:
    LDA $0513,X                 ; 8BDD
    ORA #$80                    ; 8BE0
    STA $0513,X                 ; 8BE2
    LDA ($F0),Y                 ; 8BE5
    AND #$0F                    ; 8BE7
    CMP #$04                    ; 8BE9
    BNE B154_8BF6               ; 8BEB
    LDA #$03                    ; 8BED
    STA $0584                   ; 8BEF
B154_8BF2:
    INY                         ; 8BF2
    JMP B154_8B81               ; 8BF3
B154_8BF6:
    CMP #$03                    ; 8BF6
    BNE B154_8BFF               ; 8BF8
    LDA #$0F                    ; 8BFA
    STA $0584                   ; 8BFC
B154_8BFF:
    BNE B154_8BF2               ; 8BFF
    LDA #$1B                    ; 8C01
    .byte $8D,$84,$05,$D0,$EA
B154_8C08:
    TXA                         ; 8C08
    CLC                         ; 8C09
    ADC $0584                   ; 8C0A
    BNE B154_8C18               ; 8C0D
B154_8C0F:
    SEC                         ; 8C0F
    SBC #$35                    ; 8C10
    STA $055E                   ; 8C12
    LDA $055E                   ; 8C15
B154_8C18:
    ASL A                       ; 8C18
    ASL A                       ; 8C19
    TAX                         ; 8C1A
    LDA #$0F                    ; 8C1B
    STA SND_CHN                 ; 8C1D
    LDA B154_96B7,X             ; 8C20
    STA DMC_FREQ                ; 8C23
    LDA B154_96B8,X             ; 8C26
    STA DMC_RAW                 ; 8C29
    LDA B154_96B9,X             ; 8C2C
    STA DMC_START               ; 8C2F
    LDA B154_96BA,X             ; 8C32
    STA DMC_LEN                 ; 8C35
    LDA #$1F                    ; 8C38
    STA SND_CHN                 ; 8C3A
    LDX #$03                    ; 8C3D
    RTS                         ; 8C3F
B154_8C40:
    LDA ($F0),Y                 ; 8C40
    CMP #$E6                    ; 8C42
    BCS B154_8C49               ; 8C44
    JMP B154_8C5E               ; 8C46
B154_8C49:
    CMP #$F0                    ; 8C49
    BCC B154_8C5A               ; 8C4B
    AND #$0F                    ; 8C4D
    CMP #$0B                    ; 8C4F
    BCC B154_8C56               ; 8C51
    JMP B154_923C               ; 8C53
B154_8C56:
    LDA ($F0),Y                 ; 8C56
    BNE B154_8C5E               ; 8C58
B154_8C5A:
    CPX #$05                    ; 8C5A
    BEQ B154_8C5E               ; 8C5C
B154_8C5E:
    AND #$F0                    ; 8C5E
    CMP #$00                    ; 8C60
    BNE B154_8CD7               ; 8C62
    LDA ($F0),Y                 ; 8C64
    AND #$0F                    ; 8C66
    BNE B154_8C6D               ; 8C68
    .byte $4C,$D7,$8C
B154_8C6D:
    STA $050D,X                 ; 8C6D
    LDA $0513,X                 ; 8C70
    AND #$F9                    ; 8C73
    STA $0513,X                 ; 8C75
    INY                         ; 8C78
    LDA ($F0),Y                 ; 8C79
    CPX #$02                    ; 8C7B
    BEQ B154_8CC5               ; 8C7D
    CPX #$05                    ; 8C7F
    BNE B154_8C8B               ; 8C81
    LDA #$30                    ; 8C83
    STA $0567,X                 ; 8C85
    JMP B154_8CCF               ; 8C88
B154_8C8B:
    STA $0567,X                 ; 8C8B
    INY                         ; 8C8E
    LDA ($F0),Y                 ; 8C8F
    CMP #$88                    ; 8C91
    BEQ B154_8CB8               ; 8C93
    LDA $0513,X                 ; 8C95
    ORA #$80                    ; 8C98
    STA $0513,X                 ; 8C9A
    LDA ($F0),Y                 ; 8C9D
B154_8C9F:
    CPX #$04                    ; 8C9F
    BNE B154_8CA6               ; 8CA1
    STA $057A                   ; 8CA3
B154_8CA6:
    JSR GetChannelRegOffset     ; 8CA6
    BCS B154_8CB1               ; 8CA9
    STA SQ1_SWEEP,X             ; 8CAB
    JSR ApuWriteDelay           ; 8CAE
B154_8CB1:
    LDX $0558                   ; 8CB1
    INY                         ; 8CB4
B154_8CB5:
    JMP B154_8C40               ; 8CB5
B154_8CB8:
    LDA $0513,X                 ; 8CB8
    AND #$7F                    ; 8CBB
    STA $0513,X                 ; 8CBD
    LDA #$7F                    ; 8CC0
    JMP B154_8C9F               ; 8CC2
B154_8CC5:
    STA TRI_LINEAR              ; 8CC5
    JSR ApuWriteDelay           ; 8CC8
    INY                         ; 8CCB
    JMP B154_8C40               ; 8CCC
B154_8CCF:
    CMP #$00                    ; 8CCF
    BNE B154_8CB5               ; 8CD1
    .byte $C8,$4C,$40,$8C
B154_8CD7:
    CPX #$05                    ; 8CD7
    BNE B154_8CE2               ; 8CD9
    LDA ($F0),Y                 ; 8CDB
    CMP #$10                    ; 8CDD
    BNE B154_8CE2               ; 8CDF
    .byte $C8
B154_8CE2:
    LDA $050D,X                 ; 8CE2
    STA $0501,X                 ; 8CE5
    LDA ($F0),Y                 ; 8CE8
    CPX #$02                    ; 8CEA
    BEQ B154_8D11               ; 8CEC
    LSR A                       ; 8CEE
    LSR A                       ; 8CEF
    LSR A                       ; 8CF0
    LSR A                       ; 8CF1
    STA $0561,X                 ; 8CF2
    CPX #$05                    ; 8CF5
    BEQ B154_8D03               ; 8CF7
    LDA $0567,X                 ; 8CF9
    AND #$10                    ; 8CFC
    BEQ B154_8D2D               ; 8CFE
    LDA $0561,X                 ; 8D00
B154_8D03:
    ORA $0567,X                 ; 8D03
B154_8D06:
    JSR GetChannelRegOffset     ; 8D06
    BCS B154_8D11               ; 8D09
    STA SQ1_VOL,X               ; 8D0B
    JSR ApuWriteDelay           ; 8D0E
B154_8D11:
    LDX $0558                   ; 8D11
    LDA ($F0),Y                 ; 8D14
    AND #$0F                    ; 8D16
    CPX #$05                    ; 8D18
    BEQ B154_8D25               ; 8D1A
    STA $FD                     ; 8D1C
    LDA ($F0),Y                 ; 8D1E
    BEQ B154_8D25               ; 8D20
    INY                         ; 8D22
    LDA ($F0),Y                 ; 8D23
B154_8D25:
    STA $FC                     ; 8D25
    JSR WriteChannelPeriod      ; 8D27
    JMP AdvanceChannelPointer   ; 8D2A
B154_8D2D:
    LDA $0567,X                 ; 8D2D
    JMP B154_8D06               ; 8D30
B154_8D33:
    LDA ($F0),Y                 ; 8D33
    AND #$0F                    ; 8D35
    TAX                         ; 8D37
    INX                         ; 8D38
    LDA #$00                    ; 8D39
    STA $0564                   ; 8D3B
    LDA $0563                   ; 8D3E
    STA $F2                     ; 8D41
    BEQ B154_8D5C               ; 8D43
    CMP #$80                    ; 8D45
    BCS B154_8D73               ; 8D47
    INC $F2                     ; 8D49
    LDA $F2                     ; 8D4B
B154_8D4D:
    DEX                         ; 8D4D
    BEQ B154_8D58               ; 8D4E
    CLC                         ; 8D50
    ADC $F2                     ; 8D51
    BCS B154_8D5C               ; 8D53
    JMP B154_8D4D               ; 8D55
B154_8D58:
    CMP #$80                    ; 8D58
    BCC B154_8D5E               ; 8D5A
B154_8D5C:
    LDA #$90                    ; 8D5C
B154_8D5E:
    STA TRI_LINEAR              ; 8D5E
    JSR ApuWriteDelay           ; 8D61
    STA $0589                   ; 8D64
    LDX $0558                   ; 8D67
    LDA $0572,X                 ; 8D6A
    BPL B154_8D70               ; 8D6D
    RTS                         ; 8D6F
B154_8D70:
    JMP B154_8E11               ; 8D70
B154_8D73:
    SEC                         ; 8D73
    SBC #$80                    ; 8D74
    JMP B154_8D5E               ; 8D76
B154_8D79:
    LDA #$01                    ; 8D79
    STA $0599,X                 ; 8D7B
    LDA $0561,X                 ; 8D7E
    JSR SetChannelVolume        ; 8D81
    LDA $0597,X                 ; 8D84
    AND #$0F                    ; 8D87
    STA $059B,X                 ; 8D89
    LDA $0513,X                 ; 8D8C
    AND #$BB                    ; 8D8F
    ORA #$02                    ; 8D91
    STA $0513,X                 ; 8D93
    LDA $0572,X                 ; 8D96
    AND #$DF                    ; 8D99
    STA $0572,X                 ; 8D9B
    JMP B154_8E11               ; 8D9E
SetAltDutyFlagFromBit0:
; $0572,X bit 5 = bit 0 of $05B9,X (with bit 5 set RefreshChannelVolume uses the high nibble of $05B9,X instead of the duty)
    LDA $0572,X                 ; 8DA1
    AND #$DF                    ; 8DA4
    STA $0572,X                 ; 8DA6
    LDA $05B9,X                 ; 8DA9
    LSR A                       ; 8DAC
    BCC B154_8DB7               ; 8DAD
    LDA $0572,X                 ; 8DAF
    ORA #$20                    ; 8DB2
    STA $0572,X                 ; 8DB4
B154_8DB7:
    RTS                         ; 8DB7
B154_8DB8:
    AND #$7F                    ; 8DB8
    STA $F4                     ; 8DBA
    TXA                         ; 8DBC
    SEC                         ; 8DBD
    SBC $F4                     ; 8DBE
    BCS B154_8E2A               ; 8DC0
    SEC                         ; 8DC2
    SBC #$E8                    ; 8DC3
    TAX                         ; 8DC5
    LDA B154_9491,X             ; 8DC6
    STA $FC                     ; 8DC9
    INX                         ; 8DCB
    LDA B154_9491,X             ; 8DCC
    STA $FD                     ; 8DCF
    JMP B154_8E36               ; 8DD1
B154_8DD4:
    JSR SetNoteLengthFromStream ; 8DD4
    CPX #$02                    ; 8DD7
    BNE B154_8DDE               ; 8DD9
    JMP B154_8D33               ; 8DDB
B154_8DDE:
    JSR SetAltDutyFlagFromBit0  ; 8DDE
    LDA $0597,X                 ; 8DE1
    BMI B154_8D79               ; 8DE4
    LDA #$00                    ; 8DE6
    STA $05BF,X                 ; 8DE8
    STA $059B,X                 ; 8DEB
    STA $059F,X                 ; 8DEE
    STA $059D,X                 ; 8DF1
    STA $0599,X                 ; 8DF4
    INC $0599,X                 ; 8DF7
    STY $F4                     ; 8DFA
    JSR StepVolumeEnvelope      ; 8DFC
    LDY $F4                     ; 8DFF
    LDA $0513,X                 ; 8E01
    AND #$B9                    ; 8E04
    STA $0513,X                 ; 8E06
    LDA $0572,X                 ; 8E09
    AND #$DF                    ; 8E0C
    STA $0572,X                 ; 8E0E
B154_8E11:
    LDA ($F0),Y                 ; 8E11
    AND #$F0                    ; 8E13
    LSR A                       ; 8E15
    LSR A                       ; 8E16
    LSR A                       ; 8E17
    TAX                         ; 8E18
    TYA                         ; 8E19
    PHA                         ; 8E1A
    LDY $0558                   ; 8E1B
    LDA $058E,Y                 ; 8E1E
    BEQ B154_8E2B               ; 8E21
    BMI B154_8DB8               ; 8E23
    TXA                         ; 8E25
    CLC                         ; 8E26
    ADC $058E,Y                 ; 8E27
B154_8E2A:
    TAX                         ; 8E2A
B154_8E2B:
    LDA B154_94A9,X             ; 8E2B
    STA $FC                     ; 8E2E
    INX                         ; 8E30
    LDA B154_94A9,X             ; 8E31
    STA $FD                     ; 8E34
B154_8E36:
    PLA                         ; 8E36
    TAY                         ; 8E37
    LDX $0558                   ; 8E38
    LDA $058B,X                 ; 8E3B
    TAX                         ; 8E3E
B154_8E3F:
    CPX #$05                    ; 8E3F
    BEQ B154_8E4A               ; 8E41
    LSR $FD                     ; 8E43
    ROR $FC                     ; 8E45
    INX                         ; 8E47
    BNE B154_8E3F               ; 8E48
B154_8E4A:
    LDX $0558                   ; 8E4A
    LDA $FC                     ; 8E4D
    STA $0591,X                 ; 8E4F
    LDA $FD                     ; 8E52
    STA $0594,X                 ; 8E54
    CPX #$02                    ; 8E57
    BEQ B154_8E76               ; 8E59
    LDA $05BB,X                 ; 8E5B
    BMI B154_8E63               ; 8E5E
    JSR RecordPeriodHistory     ; 8E60
B154_8E63:
    LDA $0572,X                 ; 8E63
    AND #$10                    ; 8E66
    BEQ B154_8E76               ; 8E68
    LDA $05AB,X                 ; 8E6A
    BNE B154_8E76               ; 8E6D
    TYA                         ; 8E6F
    PHA                         ; 8E70
    JSR StepPitchEnvelope       ; 8E71
    PLA                         ; 8E74
    TAY                         ; 8E75
B154_8E76:
    JSR WriteChannelPeriod      ; 8E76
    JMP AdvanceChannelPointer   ; 8E79
WriteChannelPeriod:
; writes the period in $FC/$FD to $4002/$4003 of the channel (via GetChannelRegOffset)
    CPX #$05                    ; 8E7C
    BEQ B154_8EAD               ; 8E7E
    JSR ApplyPeriodOffset       ; 8E80
    CPX #$02                    ; 8E83
    BEQ B154_8EAD               ; 8E85
    LDA $0572,X                 ; 8E87
    AND #$10                    ; 8E8A
    BEQ B154_8E96               ; 8E8C
    .byte $BD,$AD,$05,$C9,$FF,$D0,$01,$60
B154_8E96:
    LDA $FD                     ; 8E96
    CMP $0555,X                 ; 8E98
    BNE B154_8EAF               ; 8E9B
    LDA $0513,X                 ; 8E9D
    AND #$81                    ; 8EA0
    CMP #$81                    ; 8EA2
    BEQ B154_8EAD               ; 8EA4
    LDA $0567,X                 ; 8EA6
    AND #$10                    ; 8EA9
    BNE B154_8EBF               ; 8EAB
B154_8EAD:
    LDA $FD                     ; 8EAD
B154_8EAF:
    STA $0555,X                 ; 8EAF
    ORA #$08                    ; 8EB2
    JSR GetChannelRegOffset     ; 8EB4
    BCS B154_8EBF               ; 8EB7
    STA SQ1_HI,X                ; 8EB9
    JSR ApuWriteDelay           ; 8EBC
B154_8EBF:
    LDA $FC                     ; 8EBF
    LDX $0558                   ; 8EC1
    CPX #$02                    ; 8EC4
    BCS B154_8ECB               ; 8EC6
    .byte $9D,$A9,$05
B154_8ECB:
    JSR GetChannelRegOffset     ; 8ECB
    BCS B154_8ED6               ; 8ECE
    STA SQ1_LO,X                ; 8ED0
    JSR ApuWriteDelay           ; 8ED3
B154_8ED6:
    LDX $0558                   ; 8ED6
    RTS                         ; 8ED9
RecordPeriodHistory:
; stores the period $FC/$FD in the channel's 4-entry ring $05C1/$05C9 (index $05BD,X, channel 1 at +4; all four entries when $05BB,X bit 6 is set, which it clears), index + 1 mod 4
    STY $F2                     ; 8EDA
    LDA $05BD,X                 ; 8EDC
    CPX #$01                    ; 8EDF
    BNE B154_8EE5               ; 8EE1
    ORA #$04                    ; 8EE3
B154_8EE5:
    TAY                         ; 8EE5
    LDA $FD                     ; 8EE6
    STA $05C9,Y                 ; 8EE8
    LDA $FC                     ; 8EEB
    STA $05C1,Y                 ; 8EED
    LDA $05BB,X                 ; 8EF0
    AND #$40                    ; 8EF3
    BEQ B154_8F12               ; 8EF5
    LDA $05BB,X                 ; 8EF7
    AND #$BF                    ; 8EFA
    STA $05BB,X                 ; 8EFC
    LDA #$03                    ; 8EFF
    STA $F4                     ; 8F01
B154_8F03:
    INY                         ; 8F03
    LDA $FD                     ; 8F04
    STA $05C9,Y                 ; 8F06
    LDA $FC                     ; 8F09
    STA $05C1,Y                 ; 8F0B
    DEC $F4                     ; 8F0E
    BNE B154_8F03               ; 8F10
B154_8F12:
    LDY $F2                     ; 8F12
    INC $05BD,X                 ; 8F14
    LDA $05BD,X                 ; 8F17
    AND #$03                    ; 8F1A
    STA $05BD,X                 ; 8F1C
    RTS                         ; 8F1F
ApplyPeriodOffset:
; adds the channel's pitch offset $0586,X to the period in $FC/$FD
    LDA $0586,X                 ; 8F20
    STA $F2                     ; 8F23
    BEQ B154_8F38               ; 8F25
    .byte $10,$10,$29,$7F,$85,$F2,$A5,$FC,$18,$65,$F2,$85,$FC,$90,$02,$E6
    .byte $FD
B154_8F38:
    RTS                         ; 8F38
    .byte $A5,$FC,$38,$E5,$F2,$85,$FC,$B0,$02,$C6,$FD,$60
B154_8F45:
    JSR AdvanceChannelPointer   ; 8F45
    DEY                         ; 8F48
    JMP B154_8BB5               ; 8F49
SetNoteLengthFromStream:
; low nibble of the data byte at ($F0),Y, then SetNoteLength
    LDA ($F0),Y                 ; 8F4C
    AND #$0F                    ; 8F4E
SetNoteLength:
; note length $0501,X = A times the channel tempo $050D,X; sets the release point $05A1,X
    STA $F2                     ; 8F50
    BEQ B154_8F61               ; 8F52
    LDA $050D,X                 ; 8F54
B154_8F57:
    CLC                         ; 8F57
    ADC $050D,X                 ; 8F58
    DEC $F2                     ; 8F5B
    BNE B154_8F57               ; 8F5D
    BEQ B154_8F64               ; 8F5F
B154_8F61:
    LDA $050D,X                 ; 8F61
B154_8F64:
    STA $0501,X                 ; 8F64
    CPX #$02                    ; 8F67
    BCS B154_8F86               ; 8F69
    LDA $0572,X                 ; 8F6B
    AND #$10                    ; 8F6E
    BEQ B154_8F86               ; 8F70
    LDA $05AB,X                 ; 8F72
    STA $05AD,X                 ; 8F75
    INC $05AD,X                 ; 8F78
    LDA #$00                    ; 8F7B
    STA $05B3,X                 ; 8F7D
    STA $05B7,X                 ; 8F80
    STA $05B5,X                 ; 8F83
B154_8F86:
    CPX #$02                    ; 8F86
    BEQ B154_8F9C               ; 8F88
    CPX #$03                    ; 8F8A
    BEQ B154_8F45               ; 8F8C
    LDA $05A3,X                 ; 8F8E
    JSR ScaleNoteLength         ; 8F91
    STA $05A1,X                 ; 8F94
    LDA #$01                    ; 8F97
    STA $05A7,X                 ; 8F99
B154_8F9C:
    RTS                         ; 8F9C
ScaleNoteLength:
; ($0501,X * (A & $0F)) / 16 into A
    AND #$0F                    ; 8F9D
    STA $F2                     ; 8F9F
    LDA #$00                    ; 8FA1
    STA $F4                     ; 8FA3
    STA $F5                     ; 8FA5
B154_8FA7:
    DEC $F2                     ; 8FA7
    BMI B154_8FB9               ; 8FA9
    CLC                         ; 8FAB
    LDA $0501,X                 ; 8FAC
    ADC $F4                     ; 8FAF
    STA $F4                     ; 8FB1
    BCC B154_8FA7               ; 8FB3
    INC $F5                     ; 8FB5
    BNE B154_8FA7               ; 8FB7
B154_8FB9:
    ASL A                       ; 8FB9
    ROL $F5                     ; 8FBA
    ASL A                       ; 8FBC
    ROL $F5                     ; 8FBD
    ASL A                       ; 8FBF
    ROL $F5                     ; 8FC0
    ASL A                       ; 8FC2
    ROL $F5                     ; 8FC3
    LDA $F5                     ; 8FC5
    RTS                         ; 8FC7
GetChannelRegOffset:
; X = APU register offset of channel X (table $946F); carry set if channel 0 is overridden ($050B != 0)
    PHA                         ; 8FC8
    CPX #$00                    ; 8FC9
    BEQ B154_8FD4               ; 8FCB
B154_8FCD:
    CLC                         ; 8FCD
B154_8FCE:
    LDA B154_946F,X             ; 8FCE
    TAX                         ; 8FD1
    PLA                         ; 8FD2
    RTS                         ; 8FD3
B154_8FD4:
    LDA $050B                   ; 8FD4
    BEQ B154_8FCD               ; 8FD7
    SEC                         ; 8FD9
    BNE B154_8FCE               ; 8FDA
    JSR SetNoteLength           ; 8FDC
    LDA #$00                    ; 8FDF
    CPX #$02                    ; 8FE1
    BNE B154_8FEB               ; 8FE3
    JSR SilenceTriangle         ; 8FE5
    JMP B154_8FF8               ; 8FE8
B154_8FEB:
    LDA #$30                    ; 8FEB
    JSR GetChannelRegOffset     ; 8FED
    BCS B154_8FF8               ; 8FF0
    STA SQ1_VOL,X               ; 8FF2
    JSR ApuWriteDelay           ; 8FF5
B154_8FF8:
    LDX $0558                   ; 8FF8
    LDA $0513,X                 ; 8FFB
    ORA #$40                    ; 8FFE
    STA $0513,X                 ; 9000
    JMP AdvanceChannelPointer   ; 9003
    .byte $9D,$0D,$05,$C8,$B1,$F0,$E0,$02,$F0,$55,$29,$F0,$9D,$67,$05,$B1
    .byte $F0,$29,$0F,$9D,$61,$05,$C8,$B1,$F0,$29,$40,$D0,$05,$B1,$F0,$4C
    .byte $34,$90,$BD,$72,$05,$09,$80,$9D,$72,$05,$B1,$F0,$29,$BF,$9D,$97
    .byte $05,$10,$04,$A9,$00,$F0,$03,$BD,$61,$05,$9D,$6D,$05,$C8,$B1,$F0
    .byte $29,$0F,$9D,$A3,$05,$B1,$F0,$4A,$4A,$4A,$4A,$9D,$A5,$05,$BD,$A5
    .byte $05,$D0,$05,$A9,$01,$9D,$A5,$05,$9D,$A7,$05,$C8,$4C,$54,$8B,$8D
    .byte $63,$05,$C8,$4C,$54,$8B,$85,$F2,$BD,$72,$05,$29,$7F,$9D,$72,$05
    .byte $A5,$F2,$C9,$06,$B0,$07,$9D,$8B,$05,$C8,$4C,$54,$8B,$29,$0F,$38
    .byte $E9,$06,$0A,$AA,$BD,$9B,$90,$85,$F2,$E8,$BD,$9B,$90,$85,$F3,$AE
    .byte $58,$05,$6C,$F2,$00,$AF,$90,$C6,$90,$D8,$90,$DC,$90,$0E,$91,$21
    .byte $91,$71,$91,$A1,$91,$AE,$91,$A1,$91,$C8,$B1,$F0,$9D,$0D,$05,$BD
    .byte $72,$05,$10,$08,$BD,$0D,$05,$29,$0F,$9D,$0D,$05,$C8,$4C,$54,$8B
    .byte $C8,$B1,$F0,$9D,$97,$05,$BD,$72,$05,$29,$7F,$9D,$72,$05,$C8,$4C
    .byte $54,$8B,$C8,$4C,$44,$90,$C8,$B1,$F0,$F0,$15,$29,$0F,$F0,$21,$B1
    .byte $F0,$9D,$B9,$05,$BD,$72,$05,$09,$20,$9D,$72,$05,$C8,$4C,$54,$8B
    .byte $BD,$72,$05,$29,$DF,$9D,$72,$05,$A9,$00,$9D,$B9,$05,$4C,$F2,$90
    .byte $B1,$F0,$9D,$67,$05,$4C,$F2,$90,$C8,$B1,$F0,$30,$08,$0A,$9D,$8E
    .byte $05,$C8,$4C,$54,$8B,$0A,$09,$80,$4C,$14,$91,$C8,$B1,$F0,$F0,$3F
    .byte $38,$E9,$50,$9D,$B1,$05,$BD,$72,$05,$09,$10,$9D,$72,$05,$C8,$B1
    .byte $F0,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16,$85,$F2,$C6,$F2,$F0
    .byte $0D,$BD,$0D,$05,$18,$7D,$0D,$05,$C6,$F2,$D0,$F9,$F0,$03,$BD,$0D
    .byte $05,$9D,$AB,$05,$B1,$F0,$29,$0F,$9D,$AF,$05,$C8,$4C,$54,$8B,$BD
    .byte $72,$05,$29,$EF,$9D,$72,$05,$C8,$4C,$54,$8B,$C8,$BD,$72,$05,$10
    .byte $08,$B1,$F0,$29,$0F,$F0,$1D,$D0,$04,$B1,$F0,$F0,$17,$C9,$04,$90
    .byte $05,$38,$E9,$03,$09,$10,$09,$40,$9D,$BB,$05,$A9,$00,$9D,$BD,$05
    .byte $C8,$4C,$54,$8B,$A9,$80,$9D,$BB,$05,$D0,$F5,$C8,$B1,$F0,$9D,$86
    .byte $05,$BD,$13,$05,$C8,$4C,$54,$8B,$C8,$B1,$F0,$8D,$6A,$05,$A9,$00
    .byte $8D,$70,$05,$C8,$4C,$54,$8B
B154_91BD:
    LDA $0531,X                 ; 91BD
    STA $0525,X                 ; 91C0
    LDA $0537,X                 ; 91C3
    STA $052B,X                 ; 91C6
    JMP B154_91FF               ; 91C9
B154_91CC:
    INY                         ; 91CC
    LDA ($F0),Y                 ; 91CD
    CMP #$FF                    ; 91CF
    BNE B154_91F5               ; 91D1
    .byte $C8,$B1,$F0,$9D,$25,$05,$85,$F2,$C8,$B1,$F0,$9D,$2B,$05,$85,$F1
    .byte $A5,$F2,$85,$F0,$A0,$00
B154_91E9:
    LDA $0513,X                 ; 91E9
    LSR A                       ; 91EC
    BCS B154_91F2               ; 91ED
    .byte $4C,$54,$8B
B154_91F2:
    JMP B154_8C40               ; 91F2
B154_91F5:
    INC $0519,X                 ; 91F5
    CMP $0519,X                 ; 91F8
    BEQ B154_920D               ; 91FB
    BCS B154_91BD               ; 91FD
B154_91FF:
    LDY #$00                    ; 91FF
    LDA $0525,X                 ; 9201
    STA $F0                     ; 9204
    LDA $052B,X                 ; 9206
    STA $F1                     ; 9209
    BNE B154_91E9               ; 920B
B154_920D:
    LDA #$00                    ; 920D
    STA $0519,X                 ; 920F
    LDA $0513,X                 ; 9212
    AND #$F7                    ; 9215
    STA $0513,X                 ; 9217
    INY                         ; 921A
    TYA                         ; 921B
    CLC                         ; 921C
    ADC $F0                     ; 921D
    STA $F0                     ; 921F
    LDA #$00                    ; 9221
    TAY                         ; 9223
    ADC $F1                     ; 9224
    STA $F1                     ; 9226
    LDA $0513,X                 ; 9228
    LSR A                       ; 922B
    BCS B154_9231               ; 922C
    .byte $4C,$54,$8B
B154_9231:
    LDA $0513,X                 ; 9231
    AND #$FB                    ; 9234
    STA $0513,X                 ; 9236
    JMP B154_8C40               ; 9239
B154_923C:
    CMP #$0E                    ; 923C
    BEQ B154_91CC               ; 923E
    BCC B154_9245               ; 9240
    JMP B154_92C1               ; 9242
B154_9245:
    CMP #$0D                    ; 9245
    BEQ B154_9282               ; 9247
    CMP #$0C                    ; 9249
    BEQ B154_9276               ; 924B
    CMP #$0B                    ; 924D
    BEQ B154_925C               ; 924F
    .byte $B1,$F0,$29,$0F,$9D,$6D,$05,$C8,$4C,$54,$8B
B154_925C:
    INY                         ; 925C
    TYA                         ; 925D
    CLC                         ; 925E
    ADC $F0                     ; 925F
    STA $0531,X                 ; 9261
    LDA #$00                    ; 9264
    ADC $F1                     ; 9266
    STA $0537,X                 ; 9268
    LDA $0513,X                 ; 926B
    ORA #$08                    ; 926E
    STA $0513,X                 ; 9270
    JMP ParseChannelStream      ; 9273
B154_9276:
    INY                         ; 9276
    LDA $0513,X                 ; 9277
    AND #$DF                    ; 927A
    STA $0513,X                 ; 927C
    JMP ParseChannelStream      ; 927F
B154_9282:
    LDA $0513,X                 ; 9282
    AND #$20                    ; 9285
    BEQ B154_928C               ; 9287
    JMP B154_92AA               ; 9289
B154_928C:
    JSR JumpChannelPointer      ; 928C
    INY                         ; 928F
    TYA                         ; 9290
    CLC                         ; 9291
    ADC $F0                     ; 9292
    STA $0549,X                 ; 9294
    LDA #$00                    ; 9297
    TAY                         ; 9299
    ADC $F1                     ; 929A
    STA $054F,X                 ; 929C
    LDA $0513,X                 ; 929F
    ORA #$20                    ; 92A2
    STA $0513,X                 ; 92A4
    JMP B154_91FF               ; 92A7
B154_92AA:
    LDA $0549,X                 ; 92AA
    STA $F0                     ; 92AD
    LDA $054F,X                 ; 92AF
    STA $F1                     ; 92B2
    LDA $0513,X                 ; 92B4
    AND #$DF                    ; 92B7
    STA $0513,X                 ; 92B9
    LDY #$00                    ; 92BC
    JMP ParseChannelStream      ; 92BE
B154_92C1:
    LDA $0507,X                 ; 92C1
    STA $F4                     ; 92C4
    LDA #$00                    ; 92C6
    STA $0507,X                 ; 92C8
    TXA                         ; 92CB
    ASL A                       ; 92CC
    TAX                         ; 92CD
    LDA B154_947D,X             ; 92CE
    STA $F2                     ; 92D1
    INX                         ; 92D3
    LDA B154_947D,X             ; 92D4
    STA $F3                     ; 92D7
    LDX $0558                   ; 92D9
    JMP ($00F2)                 ; 92DC
    LDA #$30                    ; 92DF
    JSR GetChannelRegOffset     ; 92E1
    BCS B154_92EC               ; 92E4
    STA SQ1_VOL,X               ; 92E6
    JSR ApuWriteDelay           ; 92E9
B154_92EC:
    LDX $0558                   ; 92EC
    RTS                         ; 92EF
SilenceTriangle:
; $4015 = $0B then $0F, triangle linear counter 0
    LDA #$0B                    ; 92F0
    STA SND_CHN                 ; 92F2
    LDA #$00                    ; 92F5
    STA TRI_LINEAR              ; 92F7
    LDA #$0F                    ; 92FA
    STA SND_CHN                 ; 92FC
    RTS                         ; 92FF
    LDX $055D                   ; 9300
    LDA #$30                    ; 9303
    STA SQ1_VOL,X               ; 9305
    JSR ApuWriteDelay           ; 9308
    LDA #$7F                    ; 930B
    STA SQ1_SWEEP,X             ; 930D
    JSR ApuWriteDelay           ; 9310
    LDA $0517                   ; 9313
    AND #$F9                    ; 9316
    STA $0517                   ; 9318
    STX $058A                   ; 931B
    LDA $0507,X                 ; 931E
    BEQ B154_9329               ; 9321
    .byte $AC,$5D,$05,$20,$C4,$87
B154_9329:
    LDX $0558                   ; 9329
    RTS                         ; 932C
    .byte $A9,$30,$8D,$0C,$40,$20,$53,$93,$60
AdvanceChannelPointer:
; channel stream pointer $0525/$052B,X = ($F0) + Y + 1
    INY                         ; 9336
    TYA                         ; 9337
    CLC                         ; 9338
    ADC $F0                     ; 9339
    STA $0525,X                 ; 933B
    LDA #$00                    ; 933E
    ADC $F1                     ; 9340
    STA $052B,X                 ; 9342
    RTS                         ; 9345
JumpChannelPointer:
; channel stream pointer $0525/$052B,X = word read from ($F0),Y+1
    INY                         ; 9346
    LDA ($F0),Y                 ; 9347
    STA $0525,X                 ; 9349
    INY                         ; 934C
    LDA ($F0),Y                 ; 934D
    STA $052B,X                 ; 934F
    RTS                         ; 9352
ApuWriteDelay:
; ten NOPs and RTS, called after every APU register write
    NOP                         ; 9353
    NOP                         ; 9354
    NOP                         ; 9355
    NOP                         ; 9356
    NOP                         ; 9357
    NOP                         ; 9358
    NOP                         ; 9359
    NOP                         ; 935A
    NOP                         ; 935B
    NOP                         ; 935C
    RTS                         ; 935D
UpdateSound:
; NMI entry: power checks, starts the sound in $05CD ($FE: stop all), then UpdateSoundChannels
    JSR CheckPowerInputs        ; 935E
    LDA $05CD                   ; 9361
    CMP #$FF                    ; 9364
    BEQ B154_9374               ; 9366
    CMP #$FE                    ; 9368
    BEQ B154_9378               ; 936A
    JSR PlayRequestedSound      ; 936C
    LDA #$FF                    ; 936F
    STA $05CD                   ; 9371
B154_9374:
    JSR UpdateSoundChannels     ; 9374
    RTS                         ; 9377
B154_9378:
    LDA #$00                    ; 9378
    STA $0507                   ; 937A
    STA $0508                   ; 937D
    STA $0509                   ; 9380
    STA $050A                   ; 9383
    STA $050B                   ; 9386
    STA $050C                   ; 9389
    JSR SilenceSoundChannels    ; 938C
    JSR UpdateSoundChannels     ; 938F
    LDA #$FF                    ; 9392
    STA $05CD                   ; 9394
    RTS                         ; 9397
PlayRequestedSound:
; sound number = table $9744 indexed by $05CD, then StartSound
    LDY $05CD                   ; 9398
    LDA B154_9744,Y             ; 939B
    JSR StartSound              ; 939E
    RTS                         ; 93A1
B154_93A2:
    STA $05CB                   ; 93A2
    LDA #$3D                    ; 93A5
    JSR SelectSoundStubY        ; 93A7
    LDA $05CB                   ; 93AA
    JSR StartSound              ; 93AD
    TAY                         ; 93B0
    LDA #$07                    ; 93B1
    RTS                         ; 93B3
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; UpdateSoundChannel reloads A right after the call
    LDY #$31                    ; 93B4
    CMP #$32                    ; 93B6
    BEQ B154_93C0               ; 93B8
    CMP #$36                    ; 93BA
    BEQ B154_93C0               ; 93BC
    LDY #$3D                    ; 93BE
B154_93C0:
    LDA #$07                    ; 93C0
    RTS                         ; 93C2
CheckPowerInputs:
; CheckPowerSwitch then CheckIdlePowerOff
    JSR CheckPowerSwitch        ; 93C3
    JSR CheckIdlePowerOff       ; 93C6
    RTS                         ; 93C9
CheckPowerSwitch:
; watches $412C bit 7 against $0FF0; on a change it can jump to ReturnToMenu
    LDA $0FF0                   ; 93CA
    EOR VT_412C                 ; 93CD
    AND #$80                    ; 93D0
    BEQ B154_9408               ; 93D2
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$1F,$AD
    .byte $F1,$0F,$CD,$F4,$0F,$B0,$03,$4C,$C7,$DB,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F,$60,$A9,$00
    .byte $8D,$F1,$0F,$60
B154_9408:
    LDA $0FF0                   ; 9408
    BEQ B154_9417               ; 940B
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
B154_9417:
    RTS                         ; 9417
CheckIdlePowerOff:
; counts frames with no button held in $0FF2/$0FF3; at the limit $0FF6/$0FF7 writes 4 to $411C
    LDA VT_412C                 ; 9418
    AND #$80                    ; 941B
    BNE B154_9462               ; 941D
    LDA PadHeld                 ; 941F
    BEQ B154_942C               ; 9421
    LDA #$00                    ; 9423
    STA $0FF2                   ; 9425
    STA $0FF3                   ; 9428
    RTS                         ; 942B
B154_942C:
    LDA $0FF2                   ; 942C
    CLC                         ; 942F
    ADC #$01                    ; 9430
    STA $0FF2                   ; 9432
    LDA $0FF3                   ; 9435
    ADC #$00                    ; 9438
    STA $0FF3                   ; 943A
    LDA $0FF3                   ; 943D
    CMP $0FF7                   ; 9440
    BCC B154_9462               ; 9443
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$13,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F
B154_9462:
    RTS                         ; 9462
B154_9463:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B154_946F:
    .byte $00,$04,$08,$0C,$00,$0C,$F1,$88,$9D,$89,$B1,$89,$02,$8A
B154_947D:
    .byte $DF,$92,$DF,$92,$F0,$92,$2D,$93,$00,$93,$DF,$92
B154_9489:
    .byte $DC,$8F,$06,$90,$6C,$90,$3C,$92
B154_9491:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B154_94A9:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$27,$97,$00,$05,$27,$97,$00,$05,$2D,$97,$00,$05,$3A,$97
    .byte $00,$05,$3A,$97
B154_94ED:
    .byte $4F,$95,$55,$95,$5B,$95,$61,$95,$67,$95,$6E,$95,$74,$95,$7A,$95
    .byte $80,$95,$87,$95,$8B,$95,$91,$95,$97,$95,$A1,$95,$A7,$95,$AD,$95
    .byte $B2,$95,$B9,$95,$C0,$95,$C6,$95,$CB,$95,$D1,$95,$D8,$95,$DE,$95
    .byte $E5,$95,$EB,$95,$F4,$95,$F9,$95,$00,$96,$06,$96,$0D,$96,$13,$96
    .byte $19,$96,$22,$96,$2A,$96,$30,$96,$35,$96,$3B,$96,$42,$96,$49,$96
    .byte $4F,$96,$56,$96,$65,$96,$74,$96,$83,$96,$92,$96,$97,$96,$98,$96
    .byte $A8,$96,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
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
B154_96B7:
    .byte $0F
B154_96B8:
    .byte $00
B154_96B9:
    .byte $05
B154_96BA:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B154_9744:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B154_9774:
    .incbin "baserom.bin", $2A9774, $088C   ; 4% read by CPU
