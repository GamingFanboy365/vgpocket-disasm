; Space Shooter -- bank $14D, file $29A000-$29BFFF, CPU $8000-$9FFF
; code 2377 bytes, CPU data 643, graphics 0, untouched 6549
.segment "BANK_14D"

    .incbin "baserom.bin", $29A000, $04D1   ; 39% read by CPU
SilenceApu:
; triangle off and on, square/noise volume $30, sweeps $7F (ApuWriteDelay after each write)
    LDA #$0B                    ; 84D1
    STA SND_CHN                 ; 84D3
    LDA #$00                    ; 84D6
    STA TRI_LINEAR              ; 84D8
    LDA #$0F                    ; 84DB
    STA SND_CHN                 ; 84DD
    LDA #$30                    ; 84E0
    STA SQ1_VOL                 ; 84E2
    JSR ApuWriteDelay           ; 84E5
    STA SQ2_VOL                 ; 84E8
    JSR ApuWriteDelay           ; 84EB
    STA NOISE_VOL               ; 84EE
    JSR ApuWriteDelay           ; 84F1
    LDA #$7F                    ; 84F4
    JSR ApuWriteDelay           ; 84F6
    STA SQ1_SWEEP               ; 84F9
    JSR ApuWriteDelay           ; 84FC
    STA SQ2_SWEEP               ; 84FF
    RTS                         ; 8502
PlaySound:
; A = sound number: kept in RAM; >= $37 goes elsewhere, >= $28 StopAllSounds first; then StartSoundTracks
    STA $055E                   ; 8503
    CMP #$37                    ; 8506
    BCC B14D_850D               ; 8508
    .byte $4C,$25,$8A
B14D_850D:
    CMP #$28                    ; 850D
    BCC B14D_8514               ; 850F
    .byte $20,$BF,$84
B14D_8514:
    JMP StartSoundTracks        ; 8514
StartSoundTracks:
; the sound's track list from a pointer table: for each track, if the sound outranks the channel's current one, set the channel's data pointer and reset its state
    STX $F4                     ; 8517
    STY $F5                     ; 8519
    LDA $055E                   ; 851B
    ASL A                       ; 851E
    TAY                         ; 851F
    LDA B14D_958A,Y             ; 8520
    STA $F8                     ; 8523
    INY                         ; 8525
    LDA B14D_958A,Y             ; 8526
    STA $F9                     ; 8529
    LDY #$00                    ; 852B
    LDA ($F8),Y                 ; 852D
    STA $FA                     ; 852F
    INY                         ; 8531
    LDA ($F8),Y                 ; 8532
    TAX                         ; 8534
    LDA $055E                   ; 8535
    CMP $0507,X                 ; 8538
    BCS B14D_8542               ; 853B
    INY                         ; 853D
    INY                         ; 853E
    JMP B14D_85A8               ; 853F
B14D_8542:
    INY                         ; 8542
    LDA ($F8),Y                 ; 8543
    STA $0525,X                 ; 8545
    STA $F6                     ; 8548
    INY                         ; 854A
    LDA ($F8),Y                 ; 854B
    STA $052B,X                 ; 854D
    STA $F7                     ; 8550
    LDA #$00                    ; 8552
    STA $0519,X                 ; 8554
    LDA #$01                    ; 8557
    STA $0501,X                 ; 8559
    CPX #$03                    ; 855C
    BEQ B14D_858C               ; 855E
    LDA #$F8                    ; 8560
    STA $0555,X                 ; 8562
    CPX #$05                    ; 8565
    BEQ B14D_858C               ; 8567
    LDA #$00                    ; 8569
    STA $0572,X                 ; 856B
    STA $056D,X                 ; 856E
    STA $0586,X                 ; 8571
    CPX #$04                    ; 8574
    BEQ B14D_858C               ; 8576
    .byte $9D,$8E,$05,$E0,$02,$F0,$0D,$9D,$B9,$05,$A9,$01,$9D,$AD,$05,$A9
    .byte $80,$9D,$BB,$05
B14D_858C:
    STY $F2                     ; 858C
    LDY #$00                    ; 858E
    LDA ($F6),Y                 ; 8590
    INY                         ; 8592
    CMP #$10                    ; 8593
    BCC B14D_859C               ; 8595
    .byte $E0,$04,$F0,$01,$88
B14D_859C:
    TYA                         ; 859C
    STA $0513,X                 ; 859D
    LDY $F2                     ; 85A0
    LDA $055E                   ; 85A2
    STA $0507,X                 ; 85A5
B14D_85A8:
    DEC $FA                     ; 85A8
    BMI B14D_85AF               ; 85AA
    .byte $4C,$31,$85
B14D_85AF:
    LDX $F4                     ; 85AF
    LDY $F5                     ; 85B1
    RTS                         ; 85B3
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$D1,$84,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0,$00,$20,$DA,$85,$60,$A9,$30,$9D,$00
    .byte $40,$20,$69,$91,$D0,$12,$BD,$13,$05,$29,$41,$0D,$69,$05,$D0,$EC
    .byte $BD,$5B,$05,$20,$44,$87,$A2,$00,$BD,$A9,$05,$99,$02,$40,$20,$69
    .byte $91,$BD,$55,$05,$09,$08,$99,$03,$40,$4C,$69,$91,$AD,$6A,$05,$F0
    .byte $11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06,$A9,$00,$8D,$70
    .byte $05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$B4,$85
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for each channel that has a sound
    LDX #$00                    ; 8621
    LDY #$00                    ; 8623
B14D_8625:
    STX $0558                   ; 8625
    STY $055D                   ; 8628
    LDA $0507,X                 ; 862B
    BEQ B14D_8633               ; 862E
    JSR UpdateSoundChannel      ; 8630
B14D_8633:
    INX                         ; 8633
    CPX #$06                    ; 8634
    BEQ B14D_863F               ; 8636
    LDA B14D_9285,X             ; 8638
    TAY                         ; 863B
    JMP B14D_8625               ; 863C
B14D_863F:
    RTS                         ; 863F
UpdateSoundChannel:
; count down the channel's note timer and read its next commands, or run its envelope
    JSR B14D_91CA               ; 8640
    LDA $0569                   ; 8643
    BEQ B14D_864F               ; 8646
    .byte $BD,$07,$05,$C9,$27,$D0,$F0
B14D_864F:
    DEC $0501,X                 ; 864F
    BNE B14D_8666               ; 8652
    LDY #$00                    ; 8654
    LDA $0525,X                 ; 8656
    STA $F0                     ; 8659
    LDA $052B,X                 ; 865B
    STA $F1                     ; 865E
    LDA $0513,X                 ; 8660
    JMP B14D_8964               ; 8663
B14D_8666:
    CPX #$02                    ; 8666
    BEQ B14D_86DB               ; 8668
    BCS B14D_863F               ; 866A
    .byte $BD,$13,$05,$29,$41,$D0,$CC,$BD,$BB,$05,$30,$24,$BD,$0D,$05,$85
    .byte $F2,$BD,$BB,$05,$29,$10,$F0,$05,$A5,$F2,$0A,$85,$F2,$BD,$01,$05
    .byte $38,$E5,$F2,$F0,$3A,$B0,$F9,$BD,$13,$05,$29,$06,$C9,$06,$F0,$0F
    .byte $BD,$72,$05,$29,$10,$F0,$08,$DE,$AD,$05,$D0,$03,$FE,$AD,$05,$DE
    .byte $99,$05,$D0,$1A,$FE,$99,$05,$20,$CE,$87,$BD,$13,$05,$29,$06,$A8
    .byte $B9,$8B,$92,$85,$F2,$C8,$B9,$8B,$92,$85,$F3,$6C,$F2,$00,$60,$BD
    .byte $91,$05,$85,$FC,$BD,$94,$05,$85,$FD,$20,$F0,$8C,$4C,$93,$86
B14D_86DB:
    INC $0564                   ; 86DB
    LDA $0564                   ; 86DE
    AND #$40                    ; 86E1
    BNE B14D_8706               ; 86E3
    LDA $0564                   ; 86E5
    AND #$0F                    ; 86E8
    BNE B14D_8706               ; 86EA
    LDA $0561,X                 ; 86EC
    BEQ B14D_8706               ; 86EF
    CMP #$80                    ; 86F1
    BCS B14D_8706               ; 86F3
    LDA $0589                   ; 86F5
    SEC                         ; 86F8
    SBC #$40                    ; 86F9
    BCC B14D_8706               ; 86FB
    STA $0589                   ; 86FD
    STA TRI_LINEAR              ; 8700
    JSR ApuWriteDelay           ; 8703
B14D_8706:
    RTS                         ; 8706
StepVolumeEnvelope:
; envelope table entry for the channel: duration in the high nibble, volume in the low, $FE loops; volume | duty to the channel's volume register
    LDA $0597,X                 ; 8707
    ASL A                       ; 870A
    TAY                         ; 870B
    LDA B14D_9303,Y             ; 870C
    STA $F2                     ; 870F
    INY                         ; 8711
    LDA B14D_9303,Y             ; 8712
    STA $F3                     ; 8715
B14D_8717:
    LDA $059B,X                 ; 8717
    TAY                         ; 871A
    LDA ($F2),Y                 ; 871B
    CMP #$FB                    ; 871D
    BCS B14D_877C               ; 871F
    CMP #$10                    ; 8721
    BCC B14D_872C               ; 8723
    LSR A                       ; 8725
    LSR A                       ; 8726
    LSR A                       ; 8727
    LSR A                       ; 8728
    STA $0599,X                 ; 8729
B14D_872C:
    INC $059B,X                 ; 872C
    LDA ($F2),Y                 ; 872F
    AND #$0F                    ; 8731
    BEQ B14D_8741               ; 8733
    SEC                         ; 8735
    SBC $05BF,X                 ; 8736
    BCC B14D_873F               ; 8739
    BEQ B14D_873F               ; 873B
    BNE B14D_8741               ; 873D
B14D_873F:
    LDA #$01                    ; 873F
B14D_8741:
    STA $055B,X                 ; 8741
    ORA $055B,X                 ; 8744
    BEQ B14D_8751               ; 8747
    SEC                         ; 8749
    SBC $056D,X                 ; 874A
    BCC B14D_876E               ; 874D
    BEQ B14D_876E               ; 874F
B14D_8751:
    STA $F2                     ; 8751
    LDA $0572,X                 ; 8753
    AND #$20                    ; 8756
    BNE B14D_8772               ; 8758
    LDA $F2                     ; 875A
    ORA $0567,X                 ; 875C
B14D_875F:
    JSR GetChannelRegOffset     ; 875F
    BCS B14D_876A               ; 8762
    STA SQ1_VOL,X               ; 8764
    JSR ApuWriteDelay           ; 8767
B14D_876A:
    LDX $0558                   ; 876A
    RTS                         ; 876D
B14D_876E:
    LDA #$01                    ; 876E
    BNE B14D_8751               ; 8770
B14D_8772:
    LDA $05B9,X                 ; 8772
    AND #$F0                    ; 8775
    ORA $F2                     ; 8777
    JMP B14D_875F               ; 8779
B14D_877C:
    CMP #$FE                    ; 877C
    BEQ B14D_878E               ; 877E
    BCS B14D_8801               ; 8780
    INC $059B,X                 ; 8782
    LDA $059B,X                 ; 8785
    STA $059F,X                 ; 8788
    JMP B14D_8717               ; 878B
B14D_878E:
    INY                         ; 878E
    INC $059D,X                 ; 878F
    LDA ($F2),Y                 ; 8792
    CMP $059D,X                 ; 8794
    BNE B14D_87AA               ; 8797
    LDA #$00                    ; 8799
    STA $059D,X                 ; 879B
    STA $059F,X                 ; 879E
    INC $059B,X                 ; 87A1
    INC $059B,X                 ; 87A4
    JMP B14D_8717               ; 87A7
B14D_87AA:
    LDA $059F,X                 ; 87AA
    STA $059B,X                 ; 87AD
    JMP B14D_8717               ; 87B0
    .byte $DE,$9B,$05,$30,$49,$DE,$5B,$05,$30,$06,$BD,$5B,$05,$4C,$41,$87
    .byte $FE,$5B,$05,$60,$BD,$13,$05,$29,$02,$D0,$4A,$BD,$13,$05,$29,$06
    .byte $C9,$06,$F0,$34,$BD,$01,$05,$DD,$A1,$05,$B0,$2C,$BD,$13,$05,$09
    .byte $06,$9D,$13,$05,$BD,$B9,$05,$29,$0C,$D0,$1E,$4C,$F1,$87,$BD,$B9
    .byte $05,$29,$02,$F0,$08,$BD,$72,$05,$09,$20,$9D,$72,$05,$60
B14D_8801:
    LDA $0513,X                 ; 8801
    ORA #$04                    ; 8804
    AND #$FD                    ; 8806
    STA $0513,X                 ; 8808
    RTS                         ; 880B
    .byte $4A,$4A,$85,$F2,$20,$F1,$87,$A5,$F2,$4C,$41,$87,$BD,$BB,$05,$30
    .byte $2A,$84,$F2,$BD,$BB,$05,$29,$0F,$85,$F4,$BD,$BD,$05,$38,$E9,$01
    .byte $29,$03,$38,$E5,$F4,$29,$03,$E0,$01,$D0,$02,$09,$04,$A8,$B9,$C1
    .byte $05,$85,$FC,$B9,$C9,$05,$85,$FD,$20,$C3,$8C,$BD,$B9,$05,$29,$0C
    .byte $D0,$BD,$BD,$97,$05,$30,$25,$BD,$9B,$05,$30,$20,$DE,$A7,$05,$F0
    .byte $03,$4C,$07,$87,$FE,$BF,$05,$BD,$BF,$05,$C9,$10,$90,$05,$A9,$0F
    .byte $9D,$BF,$05,$BD,$A5,$05,$9D,$A7,$05,$4C,$07,$87,$DE,$A7,$05,$D0
    .byte $8E,$BD,$A5,$05,$9D,$A7,$05,$DE,$5B,$05,$30,$09,$A9,$01,$DD,$5B
    .byte $05,$F0,$02,$B0,$06,$BD,$5B,$05,$4C,$44,$87,$FE,$5B,$05,$60
B14D_889B:
    LDA $05B1,X                 ; 889B
    ASL A                       ; 889E
    TAY                         ; 889F
    LDA B14D_9303,Y             ; 88A0
    STA $F2                     ; 88A3
    INY                         ; 88A5
    LDA B14D_9303,Y             ; 88A6
    STA $F3                     ; 88A9
    LDA $05B3,X                 ; 88AB
    TAY                         ; 88AE
    LDA ($F2),Y                 ; 88AF
    CMP #$FB                    ; 88B1
    BCS B14D_8927               ; 88B3
    CMP #$10                    ; 88B5
    BCC B14D_88C0               ; 88B7
    LSR A                       ; 88B9
    LSR A                       ; 88BA
    LSR A                       ; 88BB
    LSR A                       ; 88BC
    STA $05AD,X                 ; 88BD
B14D_88C0:
    INC $05B3,X                 ; 88C0
    LDA ($F2),Y                 ; 88C3
    AND #$0F                    ; 88C5
    STA $F2                     ; 88C7
    CMP #$08                    ; 88C9
    BCS B14D_88D4               ; 88CB
    JSR B14D_88E2               ; 88CD
    JSR B14D_88F7               ; 88D0
    RTS                         ; 88D3
B14D_88D4:
    LDA #$10                    ; 88D4
    SEC                         ; 88D6
    SBC $F2                     ; 88D7
    STA $F2                     ; 88D9
    JSR B14D_88E2               ; 88DB
    JSR B14D_890D               ; 88DE
    RTS                         ; 88E1
B14D_88E2:
    LDA $05AF,X                 ; 88E2
    TAX                         ; 88E5
    LDA $F2                     ; 88E6
B14D_88E8:
    DEX                         ; 88E8
    BEQ B14D_88F1               ; 88E9
    CLC                         ; 88EB
    ADC $F2                     ; 88EC
    JMP B14D_88E8               ; 88EE
B14D_88F1:
    LDX $0558                   ; 88F1
    STA $F2                     ; 88F4
    RTS                         ; 88F6
B14D_88F7:
    CLC                         ; 88F7
    ADC $0591,X                 ; 88F8
    STA $FC                     ; 88FB
    BCC B14D_8907               ; 88FD
    LDA $0594,X                 ; 88FF
    STA $FD                     ; 8902
    INC $FD                     ; 8904
    RTS                         ; 8906
B14D_8907:
    LDA $0594,X                 ; 8907
    STA $FD                     ; 890A
    RTS                         ; 890C
B14D_890D:
    LDA $0591,X                 ; 890D
    SEC                         ; 8910
    SBC $F2                     ; 8911
    BCS B14D_891F               ; 8913
    STA $FC                     ; 8915
    LDA $0594,X                 ; 8917
    STA $FD                     ; 891A
    DEC $FD                     ; 891C
    RTS                         ; 891E
B14D_891F:
    STA $FC                     ; 891F
    LDA $0594,X                 ; 8921
    STA $FD                     ; 8924
    RTS                         ; 8926
B14D_8927:
    CMP #$FE                    ; 8927
    BEQ B14D_8939               ; 8929
    BCS B14D_895E               ; 892B
    INC $05B3,X                 ; 892D
    LDA $05B3,X                 ; 8930
    STA $05B5,X                 ; 8933
    JMP B14D_889B               ; 8936
B14D_8939:
    INY                         ; 8939
    INC $05B7,X                 ; 893A
    LDA ($F2),Y                 ; 893D
    CMP $05B7,X                 ; 893F
    BNE B14D_8955               ; 8942
    LDA #$00                    ; 8944
    STA $05B7,X                 ; 8946
    STA $05B5,X                 ; 8949
    INC $05B3,X                 ; 894C
    INC $05B3,X                 ; 894F
    JMP B14D_889B               ; 8952
B14D_8955:
    LDA $05B5,X                 ; 8955
    STA $05B3,X                 ; 8958
    JMP B14D_889B               ; 895B
B14D_895E:
    LDA #$FF                    ; 895E
    STA $05AD,X                 ; 8960
    RTS                         ; 8963
B14D_8964:
    LSR A                       ; 8964
    BCC B14D_896A               ; 8965
    JMP B14D_8A56               ; 8967
B14D_896A:
    LDA $0558                   ; 896A
    CMP #$03                    ; 896D
    BEQ B14D_8997               ; 896F
    LDA ($F0),Y                 ; 8971
    AND #$F0                    ; 8973
    CMP #$C0                    ; 8975
    BCS B14D_897C               ; 8977
    JMP B14D_8BEA               ; 8979
B14D_897C:
    AND #$30                    ; 897C
    LSR A                       ; 897E
    LSR A                       ; 897F
    LSR A                       ; 8980
    TAX                         ; 8981
    LDA B14D_929F,X             ; 8982
    STA $F2                     ; 8985
    INX                         ; 8987
    LDA B14D_929F,X             ; 8988
    STA $F3                     ; 898B
    LDX $0558                   ; 898D
    LDA ($F0),Y                 ; 8990
    AND #$0F                    ; 8992
    JMP ($00F2)                 ; 8994
B14D_8997:
    LDA ($F0),Y                 ; 8997
    AND #$F0                    ; 8999
    CMP #$F0                    ; 899B
    BNE B14D_89AD               ; 899D
    LDA ($F0),Y                 ; 899F
    AND #$0F                    ; 89A1
    CMP #$0B                    ; 89A3
    BCS B14D_89AA               ; 89A5
    JMP SetNoteLengthFromCommand; 89A7
B14D_89AA:
    JMP B14D_9052               ; 89AA
B14D_89AD:
    CMP #$E0                    ; 89AD
    BEQ B14D_89F3               ; 89AF
    CMP #$D0                    ; 89B1
    BEQ B14D_89B8               ; 89B3
    JMP SetNoteLengthFromCommand; 89B5
B14D_89B8:
    LDA ($F0),Y                 ; 89B8
    AND #$0F                    ; 89BA
    STA $050D,X                 ; 89BC
    LDA $0513,X                 ; 89BF
    AND #$7F                    ; 89C2
    STA $0513,X                 ; 89C4
    INY                         ; 89C7
    JMP B14D_8997               ; 89C8
B14D_89CB:
    LDA ($F0),Y                 ; 89CB
    LSR A                       ; 89CD
    LSR A                       ; 89CE
    LSR A                       ; 89CF
    LSR A                       ; 89D0
    CMP #$0F                    ; 89D1
    BNE B14D_89DB               ; 89D3
    LDA #$0F                    ; 89D5
    STA SND_CHN                 ; 89D7
    RTS                         ; 89DA
B14D_89DB:
    CMP #$0C                    ; 89DB
    BNE B14D_89E0               ; 89DD
    RTS                         ; 89DF
B14D_89E0:
    TAX                         ; 89E0
    LDA $0516                   ; 89E1
    BMI B14D_8A1E               ; 89E4
    LDA B14D_9279,X             ; 89E6
    LDX $0558                   ; 89E9
    CMP #$37                    ; 89EC
    BCS B14D_8A25               ; 89EE
    JMP B14D_91B8               ; 89F0
B14D_89F3:
    LDA $0513,X                 ; 89F3
    ORA #$80                    ; 89F6
    STA $0513,X                 ; 89F8
    LDA ($F0),Y                 ; 89FB
    AND #$0F                    ; 89FD
    CMP #$04                    ; 89FF
    BNE B14D_8A0C               ; 8A01
    LDA #$03                    ; 8A03
    STA $0584                   ; 8A05
B14D_8A08:
    INY                         ; 8A08
    JMP B14D_8997               ; 8A09
B14D_8A0C:
    CMP #$03                    ; 8A0C
    BNE B14D_8A15               ; 8A0E
    LDA #$0F                    ; 8A10
    STA $0584                   ; 8A12
B14D_8A15:
    BNE B14D_8A08               ; 8A15
    LDA #$1B                    ; 8A17
    STA $0584                   ; 8A19
    BNE B14D_8A08               ; 8A1C
B14D_8A1E:
    TXA                         ; 8A1E
    CLC                         ; 8A1F
    ADC $0584                   ; 8A20
    BNE B14D_8A2E               ; 8A23
B14D_8A25:
    SEC                         ; 8A25
    SBC #$35                    ; 8A26
    STA $055E                   ; 8A28
    LDA $055E                   ; 8A2B
B14D_8A2E:
    ASL A                       ; 8A2E
    ASL A                       ; 8A2F
    TAX                         ; 8A30
    LDA #$0F                    ; 8A31
    STA SND_CHN                 ; 8A33
    LDA B14D_94CD,X             ; 8A36
    STA DMC_FREQ                ; 8A39
    LDA B14D_94CE,X             ; 8A3C
    STA DMC_RAW                 ; 8A3F
    LDA B14D_94CF,X             ; 8A42
    STA DMC_START               ; 8A45
    LDA B14D_94D0,X             ; 8A48
    STA DMC_LEN                 ; 8A4B
    LDA #$1F                    ; 8A4E
    STA SND_CHN                 ; 8A50
    LDX #$03                    ; 8A53
    RTS                         ; 8A55
B14D_8A56:
    LDA ($F0),Y                 ; 8A56
    CMP #$E6                    ; 8A58
    BCS B14D_8A5F               ; 8A5A
    JMP B14D_8A74               ; 8A5C
B14D_8A5F:
    CMP #$F0                    ; 8A5F
    BCC B14D_8A70               ; 8A61
    AND #$0F                    ; 8A63
    CMP #$0B                    ; 8A65
    BCC B14D_8A6C               ; 8A67
    JMP B14D_9052               ; 8A69
B14D_8A6C:
    LDA ($F0),Y                 ; 8A6C
    BNE B14D_8A74               ; 8A6E
B14D_8A70:
    CPX #$05                    ; 8A70
    BEQ B14D_8A74               ; 8A72
B14D_8A74:
    AND #$F0                    ; 8A74
    CMP #$00                    ; 8A76
    BNE B14D_8AED               ; 8A78
    LDA ($F0),Y                 ; 8A7A
    AND #$0F                    ; 8A7C
    BNE B14D_8A83               ; 8A7E
    .byte $4C,$ED,$8A
B14D_8A83:
    STA $050D,X                 ; 8A83
    LDA $0513,X                 ; 8A86
    AND #$F9                    ; 8A89
    STA $0513,X                 ; 8A8B
    INY                         ; 8A8E
    LDA ($F0),Y                 ; 8A8F
    CPX #$02                    ; 8A91
    BEQ B14D_8ADB               ; 8A93
    CPX #$05                    ; 8A95
    BNE B14D_8AA1               ; 8A97
    LDA #$30                    ; 8A99
    STA $0567,X                 ; 8A9B
    JMP B14D_8AE5               ; 8A9E
B14D_8AA1:
    STA $0567,X                 ; 8AA1
    INY                         ; 8AA4
    LDA ($F0),Y                 ; 8AA5
    CMP #$88                    ; 8AA7
    BEQ B14D_8ACE               ; 8AA9
    LDA $0513,X                 ; 8AAB
    ORA #$80                    ; 8AAE
    STA $0513,X                 ; 8AB0
    LDA ($F0),Y                 ; 8AB3
B14D_8AB5:
    CPX #$04                    ; 8AB5
    BNE B14D_8ABC               ; 8AB7
    STA $057A                   ; 8AB9
B14D_8ABC:
    JSR GetChannelRegOffset     ; 8ABC
    BCS B14D_8AC7               ; 8ABF
    STA SQ1_SWEEP,X             ; 8AC1
    JSR ApuWriteDelay           ; 8AC4
B14D_8AC7:
    LDX $0558                   ; 8AC7
    INY                         ; 8ACA
B14D_8ACB:
    JMP B14D_8A56               ; 8ACB
B14D_8ACE:
    LDA $0513,X                 ; 8ACE
    AND #$7F                    ; 8AD1
    STA $0513,X                 ; 8AD3
    LDA #$7F                    ; 8AD6
    JMP B14D_8AB5               ; 8AD8
B14D_8ADB:
    STA TRI_LINEAR              ; 8ADB
    JSR ApuWriteDelay           ; 8ADE
    INY                         ; 8AE1
    JMP B14D_8A56               ; 8AE2
B14D_8AE5:
    CMP #$00                    ; 8AE5
    BNE B14D_8ACB               ; 8AE7
    .byte $C8,$4C,$56,$8A
B14D_8AED:
    CPX #$05                    ; 8AED
    BNE B14D_8AF8               ; 8AEF
    LDA ($F0),Y                 ; 8AF1
    CMP #$10                    ; 8AF3
    BNE B14D_8AF8               ; 8AF5
    .byte $C8
B14D_8AF8:
    LDA $050D,X                 ; 8AF8
    STA $0501,X                 ; 8AFB
    LDA ($F0),Y                 ; 8AFE
    CPX #$02                    ; 8B00
    BEQ B14D_8B27               ; 8B02
    LSR A                       ; 8B04
    LSR A                       ; 8B05
    LSR A                       ; 8B06
    LSR A                       ; 8B07
    STA $0561,X                 ; 8B08
    CPX #$05                    ; 8B0B
    BEQ B14D_8B19               ; 8B0D
    LDA $0567,X                 ; 8B0F
    AND #$10                    ; 8B12
    BEQ B14D_8B43               ; 8B14
    LDA $0561,X                 ; 8B16
B14D_8B19:
    ORA $0567,X                 ; 8B19
B14D_8B1C:
    JSR GetChannelRegOffset     ; 8B1C
    BCS B14D_8B27               ; 8B1F
    STA SQ1_VOL,X               ; 8B21
    JSR ApuWriteDelay           ; 8B24
B14D_8B27:
    LDX $0558                   ; 8B27
    LDA ($F0),Y                 ; 8B2A
    AND #$0F                    ; 8B2C
    CPX #$05                    ; 8B2E
    BEQ B14D_8B3B               ; 8B30
    STA $FD                     ; 8B32
    LDA ($F0),Y                 ; 8B34
    BEQ B14D_8B3B               ; 8B36
    INY                         ; 8B38
    LDA ($F0),Y                 ; 8B39
B14D_8B3B:
    STA $FC                     ; 8B3B
    JSR B14D_8C92               ; 8B3D
    JMP SetTrackPointerAfterY   ; 8B40
B14D_8B43:
    LDA $0567,X                 ; 8B43
    JMP B14D_8B1C               ; 8B46
B14D_8B49:
    LDA ($F0),Y                 ; 8B49
    AND #$0F                    ; 8B4B
    TAX                         ; 8B4D
    INX                         ; 8B4E
    LDA #$00                    ; 8B4F
    STA $0564                   ; 8B51
    LDA $0563                   ; 8B54
    STA $F2                     ; 8B57
    BEQ B14D_8B72               ; 8B59
    CMP #$80                    ; 8B5B
    BCS B14D_8B89               ; 8B5D
    INC $F2                     ; 8B5F
    LDA $F2                     ; 8B61
B14D_8B63:
    DEX                         ; 8B63
    BEQ B14D_8B6E               ; 8B64
    CLC                         ; 8B66
    ADC $F2                     ; 8B67
    BCS B14D_8B72               ; 8B69
    JMP B14D_8B63               ; 8B6B
B14D_8B6E:
    CMP #$80                    ; 8B6E
    BCC B14D_8B74               ; 8B70
B14D_8B72:
    LDA #$90                    ; 8B72
B14D_8B74:
    STA TRI_LINEAR              ; 8B74
    JSR ApuWriteDelay           ; 8B77
    STA $0589                   ; 8B7A
    LDX $0558                   ; 8B7D
    LDA $0572,X                 ; 8B80
    BPL B14D_8B86               ; 8B83
    RTS                         ; 8B85
B14D_8B86:
    JMP B14D_8C27               ; 8B86
B14D_8B89:
    SEC                         ; 8B89
    SBC #$80                    ; 8B8A
    JMP B14D_8B74               ; 8B8C
B14D_8B8F:
    LDA #$01                    ; 8B8F
    STA $0599,X                 ; 8B91
    LDA $0561,X                 ; 8B94
    JSR B14D_8741               ; 8B97
    LDA $0597,X                 ; 8B9A
    AND #$0F                    ; 8B9D
    STA $059B,X                 ; 8B9F
    LDA $0513,X                 ; 8BA2
    AND #$BB                    ; 8BA5
    ORA #$02                    ; 8BA7
    STA $0513,X                 ; 8BA9
    LDA $0572,X                 ; 8BAC
    AND #$DF                    ; 8BAF
    STA $0572,X                 ; 8BB1
    JMP B14D_8C27               ; 8BB4
B14D_8BB7:
    LDA $0572,X                 ; 8BB7
    AND #$DF                    ; 8BBA
    STA $0572,X                 ; 8BBC
    LDA $05B9,X                 ; 8BBF
    LSR A                       ; 8BC2
    BCC B14D_8BCD               ; 8BC3
    LDA $0572,X                 ; 8BC5
    ORA #$20                    ; 8BC8
    STA $0572,X                 ; 8BCA
B14D_8BCD:
    RTS                         ; 8BCD
B14D_8BCE:
    AND #$7F                    ; 8BCE
    STA $F4                     ; 8BD0
    TXA                         ; 8BD2
    SEC                         ; 8BD3
    SBC $F4                     ; 8BD4
    BCS B14D_8C40               ; 8BD6
    SEC                         ; 8BD8
    SBC #$E8                    ; 8BD9
    TAX                         ; 8BDB
    LDA B14D_92A7,X             ; 8BDC
    STA $FC                     ; 8BDF
    INX                         ; 8BE1
    LDA B14D_92A7,X             ; 8BE2
    STA $FD                     ; 8BE5
    JMP B14D_8C4C               ; 8BE7
B14D_8BEA:
    JSR SetNoteLengthFromCommand; 8BEA
    CPX #$02                    ; 8BED
    BNE B14D_8BF4               ; 8BEF
    JMP B14D_8B49               ; 8BF1
B14D_8BF4:
    JSR B14D_8BB7               ; 8BF4
    LDA $0597,X                 ; 8BF7
    BMI B14D_8B8F               ; 8BFA
    LDA #$00                    ; 8BFC
    STA $05BF,X                 ; 8BFE
    STA $059B,X                 ; 8C01
    STA $059F,X                 ; 8C04
    STA $059D,X                 ; 8C07
    STA $0599,X                 ; 8C0A
    INC $0599,X                 ; 8C0D
    STY $F4                     ; 8C10
    JSR StepVolumeEnvelope      ; 8C12
    LDY $F4                     ; 8C15
    LDA $0513,X                 ; 8C17
    AND #$B9                    ; 8C1A
    STA $0513,X                 ; 8C1C
    LDA $0572,X                 ; 8C1F
    AND #$DF                    ; 8C22
    STA $0572,X                 ; 8C24
B14D_8C27:
    LDA ($F0),Y                 ; 8C27
    AND #$F0                    ; 8C29
    LSR A                       ; 8C2B
    LSR A                       ; 8C2C
    LSR A                       ; 8C2D
    TAX                         ; 8C2E
    TYA                         ; 8C2F
    PHA                         ; 8C30
    LDY $0558                   ; 8C31
    LDA $058E,Y                 ; 8C34
    BEQ B14D_8C41               ; 8C37
    BMI B14D_8BCE               ; 8C39
    TXA                         ; 8C3B
    CLC                         ; 8C3C
    ADC $058E,Y                 ; 8C3D
B14D_8C40:
    TAX                         ; 8C40
B14D_8C41:
    LDA B14D_92BF,X             ; 8C41
    STA $FC                     ; 8C44
    INX                         ; 8C46
    LDA B14D_92BF,X             ; 8C47
    STA $FD                     ; 8C4A
B14D_8C4C:
    PLA                         ; 8C4C
    TAY                         ; 8C4D
    LDX $0558                   ; 8C4E
    LDA $058B,X                 ; 8C51
    TAX                         ; 8C54
B14D_8C55:
    CPX #$05                    ; 8C55
    BEQ B14D_8C60               ; 8C57
    LSR $FD                     ; 8C59
    ROR $FC                     ; 8C5B
    INX                         ; 8C5D
    BNE B14D_8C55               ; 8C5E
B14D_8C60:
    LDX $0558                   ; 8C60
    LDA $FC                     ; 8C63
    STA $0591,X                 ; 8C65
    LDA $FD                     ; 8C68
    STA $0594,X                 ; 8C6A
    CPX #$02                    ; 8C6D
    BEQ B14D_8C8C               ; 8C6F
    LDA $05BB,X                 ; 8C71
    BMI B14D_8C79               ; 8C74
    JSR B14D_8CF0               ; 8C76
B14D_8C79:
    LDA $0572,X                 ; 8C79
    AND #$10                    ; 8C7C
    BEQ B14D_8C8C               ; 8C7E
    LDA $05AB,X                 ; 8C80
    BNE B14D_8C8C               ; 8C83
    TYA                         ; 8C85
    PHA                         ; 8C86
    JSR B14D_889B               ; 8C87
    PLA                         ; 8C8A
    TAY                         ; 8C8B
B14D_8C8C:
    JSR B14D_8C92               ; 8C8C
    JMP SetTrackPointerAfterY   ; 8C8F
B14D_8C92:
    CPX #$05                    ; 8C92
    BEQ B14D_8CC3               ; 8C94
    JSR B14D_8D36               ; 8C96
    CPX #$02                    ; 8C99
    BEQ B14D_8CC3               ; 8C9B
    LDA $0572,X                 ; 8C9D
    AND #$10                    ; 8CA0
    BEQ B14D_8CAC               ; 8CA2
    .byte $BD,$AD,$05,$C9,$FF,$D0,$01,$60
B14D_8CAC:
    LDA $FD                     ; 8CAC
    CMP $0555,X                 ; 8CAE
    BNE B14D_8CC5               ; 8CB1
    LDA $0513,X                 ; 8CB3
    AND #$81                    ; 8CB6
    CMP #$81                    ; 8CB8
    BEQ B14D_8CC3               ; 8CBA
    LDA $0567,X                 ; 8CBC
    AND #$10                    ; 8CBF
    BNE B14D_8CD5               ; 8CC1
B14D_8CC3:
    LDA $FD                     ; 8CC3
B14D_8CC5:
    STA $0555,X                 ; 8CC5
    ORA #$08                    ; 8CC8
    JSR GetChannelRegOffset     ; 8CCA
    BCS B14D_8CD5               ; 8CCD
    STA SQ1_HI,X                ; 8CCF
    JSR ApuWriteDelay           ; 8CD2
B14D_8CD5:
    LDA $FC                     ; 8CD5
    LDX $0558                   ; 8CD7
    CPX #$02                    ; 8CDA
    BCS B14D_8CE1               ; 8CDC
    .byte $9D,$A9,$05
B14D_8CE1:
    JSR GetChannelRegOffset     ; 8CE1
    BCS B14D_8CEC               ; 8CE4
    STA SQ1_LO,X                ; 8CE6
    JSR ApuWriteDelay           ; 8CE9
B14D_8CEC:
    LDX $0558                   ; 8CEC
    RTS                         ; 8CEF
B14D_8CF0:
    STY $F2                     ; 8CF0
    LDA $05BD,X                 ; 8CF2
    CPX #$01                    ; 8CF5
    BNE B14D_8CFB               ; 8CF7
    ORA #$04                    ; 8CF9
B14D_8CFB:
    TAY                         ; 8CFB
    LDA $FD                     ; 8CFC
    STA $05C9,Y                 ; 8CFE
    LDA $FC                     ; 8D01
    STA $05C1,Y                 ; 8D03
    LDA $05BB,X                 ; 8D06
    AND #$40                    ; 8D09
    BEQ B14D_8D28               ; 8D0B
    LDA $05BB,X                 ; 8D0D
    AND #$BF                    ; 8D10
    STA $05BB,X                 ; 8D12
    LDA #$03                    ; 8D15
    STA $F4                     ; 8D17
B14D_8D19:
    INY                         ; 8D19
    LDA $FD                     ; 8D1A
    STA $05C9,Y                 ; 8D1C
    LDA $FC                     ; 8D1F
    STA $05C1,Y                 ; 8D21
    DEC $F4                     ; 8D24
    BNE B14D_8D19               ; 8D26
B14D_8D28:
    LDY $F2                     ; 8D28
    INC $05BD,X                 ; 8D2A
    LDA $05BD,X                 ; 8D2D
    AND #$03                    ; 8D30
    STA $05BD,X                 ; 8D32
    RTS                         ; 8D35
B14D_8D36:
    LDA $0586,X                 ; 8D36
    STA $F2                     ; 8D39
    BEQ B14D_8D4E               ; 8D3B
    .byte $10,$10,$29,$7F,$85,$F2,$A5,$FC,$18,$65,$F2,$85,$FC,$90,$02,$E6
    .byte $FD
B14D_8D4E:
    RTS                         ; 8D4E
    .byte $A5,$FC,$38,$E5,$F2,$85,$FC,$B0,$02,$C6,$FD,$60
B14D_8D5B:
    JSR SetTrackPointerAfterY   ; 8D5B
    DEY                         ; 8D5E
    JMP B14D_89CB               ; 8D5F
SetNoteLengthFromCommand:
; low nibble of the current command byte times the channel's base length -> note timer
    LDA ($F0),Y                 ; 8D62
    AND #$0F                    ; 8D64
B14D_8D66:
    STA $F2                     ; 8D66
    BEQ B14D_8D77               ; 8D68
    LDA $050D,X                 ; 8D6A
B14D_8D6D:
    CLC                         ; 8D6D
    ADC $050D,X                 ; 8D6E
    DEC $F2                     ; 8D71
    BNE B14D_8D6D               ; 8D73
    BEQ B14D_8D7A               ; 8D75
B14D_8D77:
    LDA $050D,X                 ; 8D77
B14D_8D7A:
    STA $0501,X                 ; 8D7A
    CPX #$02                    ; 8D7D
    BCS B14D_8D9C               ; 8D7F
    LDA $0572,X                 ; 8D81
    AND #$10                    ; 8D84
    BEQ B14D_8D9C               ; 8D86
    LDA $05AB,X                 ; 8D88
    STA $05AD,X                 ; 8D8B
    INC $05AD,X                 ; 8D8E
    LDA #$00                    ; 8D91
    STA $05B3,X                 ; 8D93
    STA $05B7,X                 ; 8D96
    STA $05B5,X                 ; 8D99
B14D_8D9C:
    CPX #$02                    ; 8D9C
    BEQ B14D_8DB2               ; 8D9E
    CPX #$03                    ; 8DA0
    BEQ B14D_8D5B               ; 8DA2
    LDA $05A3,X                 ; 8DA4
    JSR ScaleNoteLength         ; 8DA7
    STA $05A1,X                 ; 8DAA
    LDA #$01                    ; 8DAD
    STA $05A7,X                 ; 8DAF
B14D_8DB2:
    RTS                         ; 8DB2
ScaleNoteLength:
; A & $0F times the note timer, divided by 16
    AND #$0F                    ; 8DB3
    STA $F2                     ; 8DB5
    LDA #$00                    ; 8DB7
    STA $F4                     ; 8DB9
    STA $F5                     ; 8DBB
B14D_8DBD:
    DEC $F2                     ; 8DBD
    BMI B14D_8DCF               ; 8DBF
    CLC                         ; 8DC1
    LDA $0501,X                 ; 8DC2
    ADC $F4                     ; 8DC5
    STA $F4                     ; 8DC7
    BCC B14D_8DBD               ; 8DC9
    INC $F5                     ; 8DCB
    BNE B14D_8DBD               ; 8DCD
B14D_8DCF:
    ASL A                       ; 8DCF
    ROL $F5                     ; 8DD0
    ASL A                       ; 8DD2
    ROL $F5                     ; 8DD3
    ASL A                       ; 8DD5
    ROL $F5                     ; 8DD6
    ASL A                       ; 8DD8
    ROL $F5                     ; 8DD9
    LDA $F5                     ; 8DDB
    RTS                         ; 8DDD
GetChannelRegOffset:
; X = channel -> APU register offset from a table (0,4,8,C,0,C); always returns with carry clear
    PHA                         ; 8DDE
    CPX #$00                    ; 8DDF
    BEQ B14D_8DEA               ; 8DE1
B14D_8DE3:
    CLC                         ; 8DE3
B14D_8DE4:
    LDA B14D_9285,X             ; 8DE4
    TAX                         ; 8DE7
    PLA                         ; 8DE8
    RTS                         ; 8DE9
B14D_8DEA:
    LDA $050B                   ; 8DEA
    BEQ B14D_8DE3               ; 8DED
    SEC                         ; 8DEF
    BNE B14D_8DE4               ; 8DF0
    JSR B14D_8D66               ; 8DF2
    LDA #$00                    ; 8DF5
    CPX #$02                    ; 8DF7
    BNE B14D_8E01               ; 8DF9
    JSR SilenceTriangle         ; 8DFB
    JMP B14D_8E0E               ; 8DFE
B14D_8E01:
    LDA #$30                    ; 8E01
    JSR GetChannelRegOffset     ; 8E03
    BCS B14D_8E0E               ; 8E06
    STA SQ1_VOL,X               ; 8E08
    JSR ApuWriteDelay           ; 8E0B
B14D_8E0E:
    LDX $0558                   ; 8E0E
    LDA $0513,X                 ; 8E11
    ORA #$40                    ; 8E14
    STA $0513,X                 ; 8E16
    JMP SetTrackPointerAfterY   ; 8E19
    .byte $9D,$0D,$05,$C8,$B1,$F0,$E0,$02,$F0,$55,$29,$F0,$9D,$67,$05,$B1
    .byte $F0,$29,$0F,$9D,$61,$05,$C8,$B1,$F0,$29,$40,$D0,$05,$B1,$F0,$4C
    .byte $4A,$8E,$BD,$72,$05,$09,$80,$9D,$72,$05,$B1,$F0,$29,$BF,$9D,$97
    .byte $05,$10,$04,$A9,$00,$F0,$03,$BD,$61,$05,$9D,$6D,$05,$C8,$B1,$F0
    .byte $29,$0F,$9D,$A3,$05,$B1,$F0,$4A,$4A,$4A,$4A,$9D,$A5,$05,$BD,$A5
    .byte $05,$D0,$05,$A9,$01,$9D,$A5,$05,$9D,$A7,$05,$C8,$4C,$6A,$89,$8D
    .byte $63,$05,$C8,$4C,$6A,$89,$85,$F2,$BD,$72,$05,$29,$7F,$9D,$72,$05
    .byte $A5,$F2,$C9,$06,$B0,$07,$9D,$8B,$05,$C8,$4C,$6A,$89,$29,$0F,$38
    .byte $E9,$06,$0A,$AA,$BD,$B1,$8E,$85,$F2,$E8,$BD,$B1,$8E,$85,$F3,$AE
    .byte $58,$05,$6C,$F2,$00,$C5,$8E,$DC,$8E,$EE,$8E,$F2,$8E,$24,$8F,$37
    .byte $8F,$87,$8F,$B7,$8F,$C4,$8F,$B7,$8F,$C8,$B1,$F0,$9D,$0D,$05,$BD
    .byte $72,$05,$10,$08,$BD,$0D,$05,$29,$0F,$9D,$0D,$05,$C8,$4C,$6A,$89
    .byte $C8,$B1,$F0,$9D,$97,$05,$BD,$72,$05,$29,$7F,$9D,$72,$05,$C8,$4C
    .byte $6A,$89,$C8,$4C,$5A,$8E,$C8,$B1,$F0,$F0,$15,$29,$0F,$F0,$21,$B1
    .byte $F0,$9D,$B9,$05,$BD,$72,$05,$09,$20,$9D,$72,$05,$C8,$4C,$6A,$89
    .byte $BD,$72,$05,$29,$DF,$9D,$72,$05,$A9,$00,$9D,$B9,$05,$4C,$08,$8F
    .byte $B1,$F0,$9D,$67,$05,$4C,$08,$8F,$C8,$B1,$F0,$30,$08,$0A,$9D,$8E
    .byte $05,$C8,$4C,$6A,$89,$0A,$09,$80,$4C,$2A,$8F,$C8,$B1,$F0,$F0,$3F
    .byte $38,$E9,$50,$9D,$B1,$05,$BD,$72,$05,$09,$10,$9D,$72,$05,$C8,$B1
    .byte $F0,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16,$85,$F2,$C6,$F2,$F0
    .byte $0D,$BD,$0D,$05,$18,$7D,$0D,$05,$C6,$F2,$D0,$F9,$F0,$03,$BD,$0D
    .byte $05,$9D,$AB,$05,$B1,$F0,$29,$0F,$9D,$AF,$05,$C8,$4C,$6A,$89,$BD
    .byte $72,$05,$29,$EF,$9D,$72,$05,$C8,$4C,$6A,$89,$C8,$BD,$72,$05,$10
    .byte $08,$B1,$F0,$29,$0F,$F0,$1D,$D0,$04,$B1,$F0,$F0,$17,$C9,$04,$90
    .byte $05,$38,$E9,$03,$09,$10,$09,$40,$9D,$BB,$05,$A9,$00,$9D,$BD,$05
    .byte $C8,$4C,$6A,$89,$A9,$80,$9D,$BB,$05,$D0,$F5,$C8,$B1,$F0,$9D,$86
    .byte $05,$BD,$13,$05,$C8,$4C,$6A,$89,$C8,$B1,$F0,$8D,$6A,$05,$A9,$00
    .byte $8D,$70,$05,$C8,$4C,$6A,$89
B14D_8FD3:
    LDA $0531,X                 ; 8FD3
    STA $0525,X                 ; 8FD6
    LDA $0537,X                 ; 8FD9
    STA $052B,X                 ; 8FDC
    JMP B14D_9015               ; 8FDF
B14D_8FE2:
    INY                         ; 8FE2
    LDA ($F0),Y                 ; 8FE3
    CMP #$FF                    ; 8FE5
    BNE B14D_900B               ; 8FE7
    .byte $C8,$B1,$F0,$9D,$25,$05,$85,$F2,$C8,$B1,$F0,$9D,$2B,$05,$85,$F1
    .byte $A5,$F2,$85,$F0,$A0,$00
B14D_8FFF:
    LDA $0513,X                 ; 8FFF
    LSR A                       ; 9002
    BCS B14D_9008               ; 9003
    .byte $4C,$6A,$89
B14D_9008:
    JMP B14D_8A56               ; 9008
B14D_900B:
    INC $0519,X                 ; 900B
    CMP $0519,X                 ; 900E
    BEQ B14D_9023               ; 9011
    BCS B14D_8FD3               ; 9013
B14D_9015:
    LDY #$00                    ; 9015
    LDA $0525,X                 ; 9017
    STA $F0                     ; 901A
    LDA $052B,X                 ; 901C
    STA $F1                     ; 901F
    BNE B14D_8FFF               ; 9021
B14D_9023:
    LDA #$00                    ; 9023
    STA $0519,X                 ; 9025
    LDA $0513,X                 ; 9028
    AND #$F7                    ; 902B
    STA $0513,X                 ; 902D
    INY                         ; 9030
    TYA                         ; 9031
    CLC                         ; 9032
    ADC $F0                     ; 9033
    STA $F0                     ; 9035
    LDA #$00                    ; 9037
    TAY                         ; 9039
    ADC $F1                     ; 903A
    STA $F1                     ; 903C
    LDA $0513,X                 ; 903E
    LSR A                       ; 9041
    BCS B14D_9047               ; 9042
    .byte $4C,$6A,$89
B14D_9047:
    LDA $0513,X                 ; 9047
    AND #$FB                    ; 904A
    STA $0513,X                 ; 904C
    JMP B14D_8A56               ; 904F
B14D_9052:
    CMP #$0E                    ; 9052
    BEQ B14D_8FE2               ; 9054
    BCC B14D_905B               ; 9056
    JMP EndChannelTrack         ; 9058
B14D_905B:
    CMP #$0D                    ; 905B
    BEQ B14D_9098               ; 905D
    CMP #$0C                    ; 905F
    BEQ B14D_908C               ; 9061
    CMP #$0B                    ; 9063
    BEQ B14D_9072               ; 9065
    .byte $B1,$F0,$29,$0F,$9D,$6D,$05,$C8,$4C,$6A,$89
B14D_9072:
    INY                         ; 9072
    TYA                         ; 9073
    CLC                         ; 9074
    ADC $F0                     ; 9075
    STA $0531,X                 ; 9077
    LDA #$00                    ; 907A
    ADC $F1                     ; 907C
    STA $0537,X                 ; 907E
    LDA $0513,X                 ; 9081
    ORA #$08                    ; 9084
    STA $0513,X                 ; 9086
    JMP B14D_8964               ; 9089
B14D_908C:
    INY                         ; 908C
    LDA $0513,X                 ; 908D
    AND #$DF                    ; 9090
    STA $0513,X                 ; 9092
    JMP B14D_8964               ; 9095
B14D_9098:
    LDA $0513,X                 ; 9098
    AND #$20                    ; 909B
    BEQ B14D_90A2               ; 909D
    JMP B14D_90C0               ; 909F
B14D_90A2:
    JSR ReadTrackJumpPointer    ; 90A2
    INY                         ; 90A5
    TYA                         ; 90A6
    CLC                         ; 90A7
    ADC $F0                     ; 90A8
    STA $0549,X                 ; 90AA
    LDA #$00                    ; 90AD
    TAY                         ; 90AF
    ADC $F1                     ; 90B0
    STA $054F,X                 ; 90B2
    LDA $0513,X                 ; 90B5
    ORA #$20                    ; 90B8
    STA $0513,X                 ; 90BA
    JMP B14D_9015               ; 90BD
B14D_90C0:
    LDA $0549,X                 ; 90C0
    STA $F0                     ; 90C3
    LDA $054F,X                 ; 90C5
    STA $F1                     ; 90C8
    LDA $0513,X                 ; 90CA
    AND #$DF                    ; 90CD
    STA $0513,X                 ; 90CF
    .byte $A0,$00,$4C,$64,$89
EndChannelTrack:
; clear the channel's sound number and jump to its end routine from a table
    LDA $0507,X                 ; 90D7
    STA $F4                     ; 90DA
    LDA #$00                    ; 90DC
    STA $0507,X                 ; 90DE
    TXA                         ; 90E1
    ASL A                       ; 90E2
    TAX                         ; 90E3
    LDA B14D_9293,X             ; 90E4
    STA $F2                     ; 90E7
    INX                         ; 90E9
    LDA B14D_9293,X             ; 90EA
    STA $F3                     ; 90ED
    LDX $0558                   ; 90EF
    JMP ($00F2)                 ; 90F2
    LDA #$30                    ; 90F5
    JSR GetChannelRegOffset     ; 90F7
    BCS B14D_9102               ; 90FA
    STA SQ1_VOL,X               ; 90FC
    JSR ApuWriteDelay           ; 90FF
B14D_9102:
    LDX $0558                   ; 9102
    RTS                         ; 9105
SilenceTriangle:
; $4015 = $0B, $4008 = 0, $4015 = $0F
    LDA #$0B                    ; 9106
    STA SND_CHN                 ; 9108
    LDA #$00                    ; 910B
    STA TRI_LINEAR              ; 910D
    LDA #$0F                    ; 9110
    STA SND_CHN                 ; 9112
    RTS                         ; 9115
    LDX $055D                   ; 9116
    LDA #$30                    ; 9119
    STA SQ1_VOL,X               ; 911B
    JSR ApuWriteDelay           ; 911E
    LDA #$7F                    ; 9121
    STA SQ1_SWEEP,X             ; 9123
    JSR ApuWriteDelay           ; 9126
    LDA $0517                   ; 9129
    AND #$F9                    ; 912C
    STA $0517                   ; 912E
    STX $058A                   ; 9131
    LDA $0507,X                 ; 9134
    BEQ B14D_913F               ; 9137
    .byte $AC,$5D,$05,$20,$DA,$85
B14D_913F:
    LDX $0558                   ; 913F
    RTS                         ; 9142
    .byte $A9,$30,$8D,$0C,$40,$20,$69,$91,$60
SetTrackPointerAfterY:
; channel data pointer = command pointer + Y + 1
    INY                         ; 914C
    TYA                         ; 914D
    CLC                         ; 914E
    ADC $F0                     ; 914F
    STA $0525,X                 ; 9151
    LDA #$00                    ; 9154
    ADC $F1                     ; 9156
    STA $052B,X                 ; 9158
    RTS                         ; 915B
ReadTrackJumpPointer:
; channel data pointer = the word at command pointer + Y + 1
    INY                         ; 915C
    LDA ($F0),Y                 ; 915D
    STA $0525,X                 ; 915F
    INY                         ; 9162
    LDA ($F0),Y                 ; 9163
    STA $052B,X                 ; 9165
    RTS                         ; 9168
ApuWriteDelay:
; ten NOPs; called after APU register writes
    NOP                         ; 9169
    NOP                         ; 916A
    NOP                         ; 916B
    NOP                         ; 916C
    NOP                         ; 916D
    NOP                         ; 916E
    NOP                         ; 916F
    NOP                         ; 9170
    NOP                         ; 9171
    NOP                         ; 9172
    RTS                         ; 9173
UpdateSound:
; sound driver entry, called from the NMI: UpdatePowerControls; sound request byte ($FF none, $FE stop all, else PlayRequestedSound); UpdateSoundChannels
    JSR UpdatePowerControls     ; 9174
    LDA $05CD                   ; 9177
    CMP #$FF                    ; 917A
    BEQ B14D_918A               ; 917C
    CMP #$FE                    ; 917E
    BEQ B14D_918E               ; 9180
    JSR PlayRequestedSound      ; 9182
    LDA #$FF                    ; 9185
    STA $05CD                   ; 9187
B14D_918A:
    JSR UpdateSoundChannels     ; 918A
    RTS                         ; 918D
B14D_918E:
    LDA #$00                    ; 918E
    STA $0507                   ; 9190
    STA $0508                   ; 9193
    STA $0509                   ; 9196
    STA $050A                   ; 9199
    STA $050B                   ; 919C
    STA $050C                   ; 919F
    JSR SilenceApu              ; 91A2
    JSR UpdateSoundChannels     ; 91A5
    LDA #$FF                    ; 91A8
    STA $05CD                   ; 91AA
    RTS                         ; 91AD
PlayRequestedSound:
; sound number from a table indexed by the request byte, then PlaySound
    LDY $05CD                   ; 91AE
    LDA B14D_955A,Y             ; 91B1
    JSR PlaySound               ; 91B4
    RTS                         ; 91B7
B14D_91B8:
    STA $05CB                   ; 91B8
    LDA #$3D                    ; 91BB
    JSR B14D_91CA               ; 91BD
    LDA $05CB                   ; 91C0
    JSR PlaySound               ; 91C3
    TAY                         ; 91C6
    LDA #$07                    ; 91C7
    RTS                         ; 91C9
B14D_91CA:
    LDY #$31                    ; 91CA
    CMP #$32                    ; 91CC
    BEQ B14D_91D6               ; 91CE
    CMP #$36                    ; 91D0
    BEQ B14D_91D6               ; 91D2
    LDY #$3D                    ; 91D4
B14D_91D6:
    LDA #$07                    ; 91D6
    RTS                         ; 91D8
UpdatePowerControls:
; CheckPowerSwitch, UpdateAutoPowerOff (called first by UpdateSound)
    JSR CheckPowerSwitch        ; 91D9
    JSR UpdateAutoPowerOff      ; 91DC
    RTS                         ; 91DF
CheckPowerSwitch:
; when $412C bit 7 changes: a short press (counter $0FF1 < $0FF4) jumps to ReturnToMenu, a long one writes $04 to $411C and clears the warm-boot signature
    LDA $0FF0                   ; 91E0
    EOR VT_412C                 ; 91E3
    AND #$80                    ; 91E6
    BEQ B14D_921E               ; 91E8
    .byte $AD,$2C,$41,$29,$80,$8D,$F0,$0F,$AD,$F0,$0F,$29,$80,$D0,$1F,$AD
    .byte $F1,$0F,$CD,$F4,$0F,$B0,$03,$4C,$EE,$FC,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F,$60,$A9,$00
    .byte $8D,$F1,$0F,$60
B14D_921E:
    LDA $0FF0                   ; 921E
    BEQ B14D_922D               ; 9221
    .byte $AD,$F1,$0F,$C9,$FF,$F0,$03,$EE,$F1,$0F
B14D_922D:
    RTS                         ; 922D
UpdateAutoPowerOff:
; idle counter $0FF2/$0FF3: reset while a button is held, else +1; past $0FF6/$0FF7 write $04 to $411C and clear the warm-boot signature
    LDA VT_412C                 ; 922E
    AND #$80                    ; 9231
    BNE B14D_9278               ; 9233
    LDA PadHeld                 ; 9235
    BEQ B14D_9242               ; 9237
    LDA #$00                    ; 9239
    STA $0FF2                   ; 923B
    STA $0FF3                   ; 923E
    RTS                         ; 9241
B14D_9242:
    LDA $0FF2                   ; 9242
    CLC                         ; 9245
    ADC #$01                    ; 9246
    STA $0FF2                   ; 9248
    LDA $0FF3                   ; 924B
    ADC #$00                    ; 924E
    STA $0FF3                   ; 9250
    LDA $0FF3                   ; 9253
    CMP $0FF7                   ; 9256
    BCC B14D_9278               ; 9259
    .byte $D0,$08,$AD,$F2,$0F,$CD,$F6,$0F,$90,$13,$A9,$04,$8D,$1C,$41,$A9
    .byte $00,$8D,$FC,$0F,$8D,$FD,$0F,$8D,$FE,$0F,$8D,$FF,$0F
B14D_9278:
    RTS                         ; 9278
B14D_9279:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B14D_9285:
    .byte $00,$04,$08,$0C,$00,$0C,$07,$87,$B3,$87,$C7,$87,$18,$88
B14D_9293:
    .byte $F5,$90,$F5,$90,$06,$91,$43,$91,$16,$91,$F5,$90
B14D_929F:
    .byte $F2,$8D,$1C,$8E,$82,$8E,$52,$90
B14D_92A7:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B14D_92BF:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$3D,$95,$00,$05,$3D,$95,$00,$05,$43,$95,$00,$05,$50,$95
    .byte $00,$05,$50,$95
B14D_9303:
    .byte $65,$93,$6B,$93,$71,$93,$77,$93,$7D,$93,$84,$93,$8A,$93,$90,$93
    .byte $96,$93,$9D,$93,$A1,$93,$A7,$93,$AD,$93,$B7,$93,$BD,$93,$C3,$93
    .byte $C8,$93,$CF,$93,$D6,$93,$DC,$93,$E1,$93,$E7,$93,$EE,$93,$F4,$93
    .byte $FB,$93,$01,$94,$0A,$94,$0F,$94,$16,$94,$1C,$94,$23,$94,$29,$94
    .byte $2F,$94,$38,$94,$40,$94,$46,$94,$4B,$94,$51,$94,$58,$94,$5F,$94
    .byte $65,$94,$6C,$94,$7B,$94,$8A,$94,$99,$94,$A8,$94,$AD,$94,$AE,$94
    .byte $BE,$94,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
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
B14D_94CD:
    .byte $0F
B14D_94CE:
    .byte $00
B14D_94CF:
    .byte $05
B14D_94D0:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B14D_955A:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B14D_958A:
    .incbin "baserom.bin", $29B58A, $0A76   ; 4% read by CPU
