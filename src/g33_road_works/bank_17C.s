; Road Works -- bank $17C, file $2F8000-$2F9FFF, CPU $A000-$BFFF
; code 6345 bytes, CPU data 106, graphics 0, untouched 3196
.segment "BANK_17C"

B17C_A000:
    .byte $04
B17C_A001:
    .byte $80
B17C_A002:
    .byte $03
B17C_A003:
    .byte $86
B17C_A004:
    .byte $03
B17C_A005:
    .byte $8C
B17C_A006:
    .byte $03
B17C_A007:
    .byte $92
B17C_A008:
    .byte $03
B17C_A009:
    .byte $14
B17C_A00A:
    .byte $00
B17C_A00B:
    .byte $16
B17C_A00C:
    .byte $00
B17C_A00D:
    .byte $18
B17C_A00E:
    .byte $00
B17C_A00F:
    .byte $1A
B17C_A010:
    .byte $00
B17C_A011:
    .byte $1C
B17C_A012:
    .byte $00
B17C_A013:
    .byte $1E
B17C_A014:
    .byte $00,$6C,$00
B17C_A017:
    .byte $98
B17C_A018:
    .byte $03
B17C_A019:
    .byte $22
B17C_A01A:
    .byte $03
B17C_A01B:
    .byte $26
B17C_A01C:
    .byte $03
B17C_A01D:
    .byte $2A
B17C_A01E:
    .byte $03
B17C_A01F:
    .byte $2E
B17C_A020:
    .byte $03
B17C_A021:
    .byte $32
B17C_A022:
    .byte $03
B17C_A023:
    .byte $36
B17C_A024:
    .byte $03
B17C_A025:
    .byte $3A
B17C_A026:
    .byte $03,$3A,$03
B17C_A029:
    .byte $0A
B17C_A02A:
    .byte $00,$0B,$00,$0C,$00,$0D,$00,$0E,$00,$0F,$00,$10,$00,$11,$00,$12
    .byte $00,$13,$00,$00,$00,$FF
B17C_A040:
    .byte $9A
B17C_A041:
    .byte $03,$FF
B17C_A043:
    .byte $9C
B17C_A044:
    .byte $03,$FF
B17C_A046:
    .byte $9E
B17C_A047:
    .byte $03,$FF
B17C_A049:
    .byte $22
B17C_A04A:
    .byte $02,$FF
B17C_A04C:
    .byte $A2
B17C_A04D:
    .byte $02,$FF
B17C_A04F:
    .byte $62
B17C_A050:
    .byte $01
B17C_A051:
    .byte $63
B17C_A052:
    .byte $01
B17C_A053:
    .byte $65
B17C_A054:
    .byte $01
B17C_A055:
    .byte $66
B17C_A056:
    .byte $01,$FF
B17C_A058:
    .byte $E2
B17C_A059:
    .byte $01
B17C_A05A:
    .byte $E3
B17C_A05B:
    .byte $01
B17C_A05C:
    .byte $E4
B17C_A05D:
    .byte $01
B17C_A05E:
    .byte $E5
B17C_A05F:
    .byte $01
B17C_A060:
    .byte $E6
B17C_A061:
    .byte $01
B17C_A062:
    .byte $E7
B17C_A063:
    .byte $01,$FF
B17C_A065:
    .byte $22
B17C_A066:
    .byte $03,$FF
B17C_A068:
    .byte $6A
B17C_A069:
    .byte $00,$FF
B17C_A06B:
    .byte $09,$05,$0A,$06,$03,$0C,$00,$12,$E0,$23,$F0,$26,$E0,$63,$E0,$85
    .byte $E0,$FF,$EE,$A3,$06,$AD,$A3,$06,$C9,$0A,$D0,$32,$A9,$00,$8D,$A3
    .byte $06,$EE,$A4,$06,$AD,$A4,$06,$C9,$0A,$D0,$23,$A9,$00,$8D,$A4,$06
    .byte $EE,$A5,$06,$AD,$A5,$06,$C9,$0A,$D0,$14,$A9,$00,$8D,$A5,$06,$EE
    .byte $A6,$06,$AD,$A6,$06,$C9,$0A,$D0,$05,$A9,$00,$8D,$A6,$06,$60,$AD
    .byte $A3,$06,$18,$69,$05,$8D,$A3,$06,$AD,$A3,$06,$38,$E9,$0A,$90,$30
    .byte $8D,$A3,$06,$EE,$A4,$06,$AD,$A4,$06,$C9,$0A,$D0,$23,$A9,$00,$8D
    .byte $A4,$06,$EE,$A5,$06,$AD,$A5,$06,$C9,$0A,$D0,$14,$A9,$00,$8D,$A5
    .byte $06,$EE,$A6,$06,$AD,$A6,$06,$C9,$0A,$D0,$05,$A9,$00,$8D,$A6,$06
    .byte $60,$EE,$A4,$06,$AD,$A4,$06,$C9,$0A,$D0,$23,$A9,$00,$8D,$A4,$06
    .byte $EE,$A5,$06,$AD,$A5,$06,$C9,$0A,$D0,$14,$A9,$00,$8D,$A5,$06,$EE
    .byte $A6,$06,$AD,$A6,$06,$C9,$0A,$D0,$05,$A9,$00,$8D,$A6,$06,$60
Add5000ToScore:
; adds 5 to score digit $06A4 with carry into $06A5/$06A6 (digits $06A1-$06A6, $06A6 highest)
    LDA $06A4                   ; A12A
    CLC                         ; A12D
    ADC #$05                    ; A12E
    STA $06A4                   ; A130
    LDA $06A4                   ; A133
    SEC                         ; A136
    SBC #$0A                    ; A137
    BCC B17C_A15C               ; A139
    STA $06A4                   ; A13B
    INC $06A5                   ; A13E
    LDA $06A5                   ; A141
    CMP #$0A                    ; A144
    BNE B17C_A15C               ; A146
    LDA #$00                    ; A148
    STA $06A5                   ; A14A
    INC $06A6                   ; A14D
    LDA $06A6                   ; A150
    CMP #$0A                    ; A153
    BNE B17C_A15C               ; A155
    LDA #$00                    ; A157
    STA $06A6                   ; A159
B17C_A15C:
    RTS                         ; A15C
    .byte $AD,$A1,$06,$F0,$06,$CE,$A1,$06,$4C,$B9,$A1,$AD,$A2,$06,$F0,$0B
    .byte $CE,$A2,$06,$A9,$09,$8D,$A1,$06,$4C,$B9,$A1
Subtract100FromScore:
; placing a piece (HandleAButton): takes 1 from score digit $06A3 with borrow from $06A4-$06A6 (digits stay at 0 when all are 0)
    LDA $06A3                   ; A178
    BEQ B17C_A183               ; A17B
    DEC $06A3                   ; A17D
    JMP B17C_A1B9               ; A180
B17C_A183:
    LDA $06A4                   ; A183
    BEQ B17C_A193               ; A186
    DEC $06A4                   ; A188
    LDA #$09                    ; A18B
    STA $06A3                   ; A18D
    JMP B17C_A1B9               ; A190
B17C_A193:
    LDA $06A5                   ; A193
    BEQ B17C_A1A6               ; A196
    DEC $06A5                   ; A198
    LDA #$09                    ; A19B
    STA $06A3                   ; A19D
    STA $06A4                   ; A1A0
    JMP B17C_A1B9               ; A1A3
B17C_A1A6:
    LDA $06A6                   ; A1A6
    BEQ B17C_A1B9               ; A1A9
    DEC $06A6                   ; A1AB
    LDA #$09                    ; A1AE
    STA $06A3                   ; A1B0
    STA $06A4                   ; A1B3
    STA $06A5                   ; A1B6
B17C_A1B9:
    RTS                         ; A1B9
    .byte $EE,$A9,$06,$AD,$A9,$06,$C9,$0A,$D0,$32,$A9,$00,$8D,$A9,$06,$EE
    .byte $AA,$06,$AD,$AA,$06,$C9,$0A,$D0,$23,$A9,$00,$8D,$AA,$06,$EE,$AB
    .byte $06,$AD,$AB,$06,$C9,$0A,$D0,$14,$A9,$00,$8D,$AB,$06,$EE,$AC,$06
    .byte $AD,$AC,$06,$C9,$0A,$D0,$05,$A9,$00,$8D,$AC,$06,$60,$AD,$A9,$06
    .byte $18,$69,$05,$8D,$A9,$06,$AD,$A9,$06,$38,$E9,$0A,$90,$30,$8D,$A9
    .byte $06,$EE,$AA,$06,$AD,$AA,$06,$C9,$0A,$D0,$23,$A9,$00,$8D,$AA,$06
    .byte $EE,$AB,$06,$AD,$AB,$06,$C9,$0A,$D0,$14,$A9,$00,$8D,$AB,$06,$EE
    .byte $AC,$06,$AD,$AC,$06,$C9,$0A,$D0,$05,$A9,$00,$8D,$AC,$06,$60,$EE
    .byte $AA,$06,$AD,$AA,$06,$C9,$0A,$D0,$23,$A9,$00,$8D,$AA,$06,$EE,$AB
    .byte $06,$AD,$AB,$06,$C9,$0A,$D0,$14,$A9,$00,$8D,$AB,$06,$EE,$AC,$06
    .byte $AD,$AC,$06,$C9,$0A,$D0,$05,$A9,$00,$8D,$AC,$06,$60,$AD,$AA,$06
    .byte $18,$69,$05,$8D,$AA,$06,$AD,$AA,$06,$38,$E9,$0A,$90,$21,$8D,$AA
    .byte $06,$EE,$AB,$06,$AD,$AB,$06,$C9,$0A,$D0,$14,$A9,$00,$8D,$AB,$06
    .byte $EE,$AC,$06,$AD,$AC,$06,$C9,$0A,$D0,$05,$A9,$00,$8D,$AC,$06,$60
    .byte $AD,$A7,$06,$F0,$06,$CE,$A7,$06,$4C,$10,$A3,$AD,$A8,$06,$F0,$0B
    .byte $CE,$A8,$06,$A9,$09,$8D,$A7,$06,$4C,$10,$A3,$AD,$A9,$06,$F0,$0E
    .byte $CE,$A9,$06,$A9,$09,$8D,$A7,$06,$8D,$A8,$06,$4C,$10,$A3,$AD,$AA
    .byte $06,$F0,$11,$CE,$AA,$06,$A9,$09,$8D,$A7,$06,$8D,$A8,$06,$8D,$A9
    .byte $06,$4C,$10,$A3,$AD,$AB,$06,$F0,$14,$CE,$AB,$06,$A9,$09,$8D,$A7
    .byte $06,$8D,$A8,$06,$8D,$A9,$06,$8D,$AA,$06,$4C,$10,$A3,$AD,$AC,$06
    .byte $F0,$14,$CE,$AC,$06,$A9,$09,$8D,$A7,$06,$8D,$A8,$06,$8D,$A9,$06
    .byte $8D,$AA,$06,$8D,$AB,$06,$60,$AD,$B6,$06,$F0,$06,$20,$BA,$A1,$4C
    .byte $1F,$A3,$20,$7D,$A0,$60,$AD,$B6,$06,$D0,$06,$20,$BA,$A0,$4C,$2E
    .byte $A3,$20,$F7,$A1,$60,$AD,$B6,$06,$D0,$06,$20,$5D,$A1,$4C,$3D,$A3
    .byte $20,$9A,$A2,$60,$AD,$B6,$06,$D0,$06,$20,$FC,$A0,$4C,$4C,$A3,$20
    .byte $39,$A2,$60,$AD,$B6,$06,$D0,$06,$20,$2A,$A1,$4C,$5B,$A3,$20,$67
    .byte $A2,$60,$AD,$B6,$06,$D0,$06,$CE,$AF,$06,$4C,$6A,$A3,$CE,$B0,$06
    .byte $60,$AD,$B6,$06,$D0,$06,$EE,$AD,$06,$4C,$79,$A3,$EE,$AE,$06,$60
    .byte $AD,$B6,$06,$D0,$0F,$AD,$B1,$06,$8D,$B7,$06,$AD,$B2,$06,$8D,$B8
    .byte $06,$4C,$9A,$A3,$AD,$B3,$06,$8D,$B7,$06,$AD,$B4,$06,$8D,$B8,$06
    .byte $60,$AD,$B6,$06,$D0,$0F,$AD,$B7,$06,$8D,$B1,$06,$AD,$B8,$06,$8D
    .byte $B2,$06,$4C,$BB,$A3,$AD,$B7,$06,$8D,$B3,$06,$AD,$B8,$06,$8D,$B4
    .byte $06,$60,$AD,$B6,$06,$D0,$09,$AD,$AD,$06,$8D,$B5,$06,$4C,$D0,$A3
    .byte $AD,$AE,$06,$8D,$B5,$06,$60,$AD,$B6,$06,$D0,$09,$AD,$B5,$06,$8D
    .byte $AD,$06,$4C,$E5,$A3,$AD,$B5,$06,$8D,$AE,$06,$60
CountUpTime:
; time digits $06B9 (0-9), $06BA (0-5), $06BB (0-9), $06BC (0-5): mm:ss
    INC $06B9                   ; A3E6
    LDA $06B9                   ; A3E9
    CMP #$0A                    ; A3EC
    BNE B17C_A422               ; A3EE
    LDA #$00                    ; A3F0
    STA $06B9                   ; A3F2
    INC $06BA                   ; A3F5
    LDA $06BA                   ; A3F8
    CMP #$06                    ; A3FB
    BNE B17C_A422               ; A3FD
    LDA #$00                    ; A3FF
    STA $06BA                   ; A401
    INC $06BB                   ; A404
    LDA $06BB                   ; A407
    CMP #$0A                    ; A40A
    BNE B17C_A422               ; A40C
    LDA #$00                    ; A40E
    STA $06BB                   ; A410
    INC $06BC                   ; A413
    LDA $06BC                   ; A416
    CMP #$06                    ; A419
    BNE B17C_A422               ; A41B
    LDA #$00                    ; A41D
    STA $06BC                   ; A41F
B17C_A422:
    RTS                         ; A422
ResetGameVars:
; title (StateMajor2): clears flags, time $06B9-$06BC, score $06A1-$06A6 and level $06B5, score 5000 ($06A4 = 5), placed range $061C/$061D = $62/1, demo timing $0631/$0632, $0626 = 0
    LDA #$00                    ; A423
    STA $0622                   ; A425
    STA $0637                   ; A428
    STA $06B9                   ; A42B
    STA $06BA                   ; A42E
    STA $06BB                   ; A431
    STA $06BC                   ; A434
    STA $06A6                   ; A437
    STA $06A5                   ; A43A
    STA $06A4                   ; A43D
    STA $06A3                   ; A440
    STA $06A2                   ; A443
    STA $06A1                   ; A446
    STA $06B5                   ; A449
    STA $0628                   ; A44C
    STA $0627                   ; A44F
    LDA #$05                    ; A452
    STA $06A4                   ; A454
    LDA #$62                    ; A457
    STA $061C                   ; A459
    LDA #$01                    ; A45C
    STA $061D                   ; A45E
    LDA #$2F                    ; A461
    STA $0631                   ; A463
    LDA #$4F                    ; A466
    STA $0632                   ; A468
    LDA #$00                    ; A46B
    STA $0626                   ; A46D
    RTS                         ; A470
AdvanceLevel:
; $06B5 + 1, wrapping from 9 to 0; returns it in A
    LDA $06B5                   ; A471
    CMP #$09                    ; A474
    BCC B17C_A47D               ; A476
    LDA #$FF                    ; A478
    STA $06B5                   ; A47A
B17C_A47D:
    INC $06B5                   ; A47D
    LDA $06B5                   ; A480
    RTS                         ; A483
SetUpField0:
; level $06B5 = 0: piece counts $0683-$0689 = 4,2,2,3,3,4,9 and grid squares in $0700
    LDA #$04                    ; A484
    STA $0683                   ; A486
    LDA #$02                    ; A489
    STA $0684                   ; A48B
    LDA #$02                    ; A48E
    STA $0685                   ; A490
    LDA #$03                    ; A493
    STA $0686                   ; A495
    LDA #$03                    ; A498
    STA $0687                   ; A49A
    LDA #$04                    ; A49D
    STA $0688                   ; A49F
    LDA #$09                    ; A4A2
    STA $0689                   ; A4A4
    LDA #$E0                    ; A4A7
    STA $0754                   ; A4A9
    LDA #$F0                    ; A4AC
    STA $0757                   ; A4AE
    LDA #$09                    ; A4B1
    STA $0729                   ; A4B3
    LDA #$05                    ; A4B6
    STA $0733                   ; A4B8
    LDA #$0A                    ; A4BB
    STA $0734                   ; A4BD
    LDA #$06                    ; A4C0
    STA $072A                   ; A4C2
    LDA #$03                    ; A4C5
    STA $0762                   ; A4C7
    LDA #$0C                    ; A4CA
    STA $073D                   ; A4CC
    RTS                         ; A4CF
SetUpField1:
; level $06B5 = 1: piece counts and grid squares
    LDA #$04                    ; A4D0
    STA $0683                   ; A4D2
    LDA #$02                    ; A4D5
    STA $0684                   ; A4D7
    LDA #$02                    ; A4DA
    STA $0685                   ; A4DC
    LDA #$06                    ; A4DF
    STA $0686                   ; A4E1
    LDA #$00                    ; A4E4
    STA $0687                   ; A4E6
    LDA #$06                    ; A4E9
    STA $0688                   ; A4EB
    LDA #$09                    ; A4EE
    STA $0689                   ; A4F0
    LDA #$E0                    ; A4F3
    STA $0702                   ; A4F5
    LDA #$F0                    ; A4F8
    STA $072D                   ; A4FA
    STA $074E                   ; A4FD
    LDA #$09                    ; A500
    STA $070E                   ; A502
    STA $0744                   ; A505
    LDA #$06                    ; A508
    STA $072E                   ; A50A
    RTS                         ; A50D
SetUpField2:
; level $06B5 = 2: piece counts and grid squares
    LDA #$09                    ; A50E
    STA $0683                   ; A510
    LDA #$02                    ; A513
    STA $0684                   ; A515
    LDA #$02                    ; A518
    STA $0685                   ; A51A
    LDA #$09                    ; A51D
    STA $0686                   ; A51F
    LDA #$00                    ; A522
    STA $0687                   ; A524
    LDA #$00                    ; A527
    STA $0688                   ; A529
    LDA #$02                    ; A52C
    STA $0689                   ; A52E
    LDA #$E0                    ; A531
    STA $0722                   ; A533
    STA $072C                   ; A536
    STA $0725                   ; A539
    STA $0734                   ; A53C
    STA $074C                   ; A53F
    LDA #$F0                    ; A542
    STA $0716                   ; A544
    STA $0762                   ; A547
    STA $072E                   ; A54A
    STA $073E                   ; A54D
    STA $0743                   ; A550
    LDA #$03                    ; A553
    STA $0759                   ; A555
    RTS                         ; A558
SetUpField3:
; level $06B5 = 3 (the demo sets 3): counts 1,0,0,0,8,8,9 and grid squares
    LDA #$01                    ; A559
    STA $0683                   ; A55B
    LDA #$00                    ; A55E
    STA $0684                   ; A560
    LDA #$00                    ; A563
    STA $0685                   ; A565
    LDA #$00                    ; A568
    STA $0686                   ; A56A
    LDA #$08                    ; A56D
    STA $0687                   ; A56F
    LDA #$08                    ; A572
    STA $0688                   ; A574
    LDA #$09                    ; A577
    STA $0689                   ; A579
    LDA #$E0                    ; A57C
    STA $070B                   ; A57E
    STA $0718                   ; A581
    STA $0754                   ; A584
    LDA #$F0                    ; A587
    STA $0741                   ; A589
    RTS                         ; A58C
SetUpField4:
; level $06B5 = 4: piece counts $0683-$0689 = 3,1,1,2,7,5,1 and grid squares in $0700
    LDA #$03                    ; A58D
    STA $0683                   ; A58F
    LDA #$01                    ; A592
    STA $0684                   ; A594
    LDA #$01                    ; A597
    STA $0685                   ; A599
    LDA #$02                    ; A59C
    STA $0686                   ; A59E
    LDA #$07                    ; A5A1
    STA $0687                   ; A5A3
    LDA #$05                    ; A5A6
    STA $0688                   ; A5A8
    LDA #$01                    ; A5AB
    STA $0689                   ; A5AD
    LDA #$E0                    ; A5B0
    STA $070A                   ; A5B2
    STA $0729                   ; A5B5
    STA $073E                   ; A5B8
    STA $075B                   ; A5BB
    LDA #$F0                    ; A5BE
    STA $0715                   ; A5C0
    STA $0747                   ; A5C3
    STA $0734                   ; A5C6
    RTS                         ; A5C9
SetUpField5:
; level $06B5 = 5: piece counts 5,2,2,6,0,6,9 and grid squares
    LDA #$05                    ; A5CA
    STA $0683                   ; A5CC
    LDA #$02                    ; A5CF
    STA $0684                   ; A5D1
    LDA #$02                    ; A5D4
    STA $0685                   ; A5D6
    LDA #$06                    ; A5D9
    STA $0686                   ; A5DB
    LDA #$00                    ; A5DE
    STA $0687                   ; A5E0
    LDA #$06                    ; A5E3
    STA $0688                   ; A5E5
    LDA #$09                    ; A5E8
    STA $0689                   ; A5EA
    LDA #$E0                    ; A5ED
    STA $0702                   ; A5EF
    LDA #$F0                    ; A5F2
    STA $072D                   ; A5F4
    STA $074E                   ; A5F7
    LDA #$09                    ; A5FA
    STA $0738                   ; A5FC
    STA $0744                   ; A5FF
    LDA #$06                    ; A602
    STA $072E                   ; A604
    RTS                         ; A607
SetUpField6:
; level $06B5 = 6: piece counts 4,2,2,4,5,4,0 and grid squares
    LDA #$04                    ; A608
    STA $0683                   ; A60A
    LDA #$02                    ; A60D
    STA $0684                   ; A60F
    LDA #$02                    ; A612
    STA $0685                   ; A614
    LDA #$04                    ; A617
    STA $0686                   ; A619
    LDA #$05                    ; A61C
    STA $0687                   ; A61E
    LDA #$04                    ; A621
    STA $0688                   ; A623
    LDA #$00                    ; A626
    STA $0689                   ; A628
    LDA #$E0                    ; A62B
    STA $075F                   ; A62D
    STA $073E                   ; A630
    STA $074C                   ; A633
    STA $0754                   ; A636
    STA $0728                   ; A639
    STA $0733                   ; A63C
    STA $0715                   ; A63F
    LDA #$F0                    ; A642
    STA $0714                   ; A644
    STA $071E                   ; A647
    STA $0748                   ; A64A
    STA $0722                   ; A64D
    STA $072E                   ; A650
    STA $070F                   ; A653
    STA $072B                   ; A656
    STA $0737                   ; A659
    LDA #$03                    ; A65C
    STA $0762                   ; A65E
    LDA #$0C                    ; A661
    STA $073D                   ; A663
    RTS                         ; A666
SetUpField7:
; level $06B5 = 7: piece counts 3,2,2,3,8,3,1 and grid squares
    LDA #$03                    ; A667
    STA $0683                   ; A669
    LDA #$02                    ; A66C
    STA $0684                   ; A66E
    LDA #$02                    ; A671
    STA $0685                   ; A673
    LDA #$03                    ; A676
    STA $0686                   ; A678
    LDA #$08                    ; A67B
    STA $0687                   ; A67D
    LDA #$03                    ; A680
    STA $0688                   ; A682
    LDA #$01                    ; A685
    STA $0689                   ; A687
    LDA #$E0                    ; A68A
    STA $070C                   ; A68C
    STA $0720                   ; A68F
    STA $074E                   ; A692
    STA $0750                   ; A695
    STA $0748                   ; A698
    STA $0743                   ; A69B
    STA $073B                   ; A69E
    STA $0728                   ; A6A1
    STA $0734                   ; A6A4
    LDA #$F0                    ; A6A7
    STA $0716                   ; A6A9
    STA $0762                   ; A6AC
    STA $0723                   ; A6AF
    STA $0732                   ; A6B2
    STA $072A                   ; A6B5
    STA $0745                   ; A6B8
    STA $0739                   ; A6BB
    STA $0731                   ; A6BE
    STA $072F                   ; A6C1
    STA $0752                   ; A6C4
    STA $0746                   ; A6C7
    LDA #$09                    ; A6CA
    STA $075B                   ; A6CC
    LDA #$06                    ; A6CF
    STA $0712                   ; A6D1
    STA $074F                   ; A6D4
    LDA #$0C                    ; A6D7
    STA $071C                   ; A6D9
    STA $0726                   ; A6DC
    STA $073D                   ; A6DF
    RTS                         ; A6E2
SetUpField8:
; level $06B5 = 8: piece counts 3,2,2,3,5,6,9 only (no grid squares)
    LDA #$03                    ; A6E3
    STA $0683                   ; A6E5
    LDA #$02                    ; A6E8
    STA $0684                   ; A6EA
    LDA #$02                    ; A6ED
    STA $0685                   ; A6EF
    LDA #$03                    ; A6F2
    STA $0686                   ; A6F4
    LDA #$05                    ; A6F7
    STA $0687                   ; A6F9
    LDA #$06                    ; A6FC
    STA $0688                   ; A6FE
    LDA #$09                    ; A701
    STA $0689                   ; A703
    RTS                         ; A706
SetUpField9:
; level $06B5 = 9: piece counts 6,3,3,7,1,3,3 and grid squares
    LDA #$06                    ; A707
    STA $0683                   ; A709
    LDA #$03                    ; A70C
    STA $0684                   ; A70E
    LDA #$03                    ; A711
    STA $0685                   ; A713
    LDA #$07                    ; A716
    STA $0686                   ; A718
    LDA #$01                    ; A71B
    STA $0687                   ; A71D
    LDA #$03                    ; A720
    STA $0688                   ; A722
    LDA #$03                    ; A725
    STA $0689                   ; A727
    LDA #$E0                    ; A72A
    STA $0702                   ; A72C
    STA $070E                   ; A72F
    STA $071D                   ; A732
    STA $0720                   ; A735
    STA $0726                   ; A738
    STA $0729                   ; A73B
    STA $072E                   ; A73E
    STA $0735                   ; A741
    STA $073B                   ; A744
    STA $073C                   ; A747
    STA $073F                   ; A74A
    STA $0744                   ; A74D
    STA $0749                   ; A750
    STA $074C                   ; A753
    STA $074F                   ; A756
    STA $0751                   ; A759
    STA $0754                   ; A75C
    STA $075C                   ; A75F
    STA $0762                   ; A762
    STA $075F                   ; A765
    LDA #$F0                    ; A768
    STA $0704                   ; A76A
    STA $0707                   ; A76D
    STA $0715                   ; A770
    STA $0712                   ; A773
    STA $0717                   ; A776
    STA $071B                   ; A779
    STA $0721                   ; A77C
    STA $0723                   ; A77F
    STA $072C                   ; A782
    STA $0731                   ; A785
    STA $0733                   ; A788
    STA $0739                   ; A78B
    STA $073C                   ; A78E
    STA $0742                   ; A791
    STA $074E                   ; A794
    STA $0752                   ; A797
    STA $0756                   ; A79A
    STA $075E                   ; A79D
    RTS                         ; A7A0
RedrawGridSquareFromCell:
; grid square $061D: its cell code in $0700 picks the piece $0642 (9,5,$0A,6,3,$0C,0 -> 0-6) or the $E0/$F0 block, DrawGridSquare; clears $0612/$061B
    LDA $061D                   ; A7A1
    STA $0765                   ; A7A4
    LDA $0765                   ; A7A7
    TAX                         ; A7AA
    LDA $0700,X                 ; A7AB
    STA $0618                   ; A7AE
    LDA $0618                   ; A7B1
    CMP #$09                    ; A7B4
    BNE B17C_A7C0               ; A7B6
    LDA #$00                    ; A7B8
    STA $0642                   ; A7BA
    JMP B17C_A855               ; A7BD
B17C_A7C0:
    LDA $0618                   ; A7C0
    CMP #$05                    ; A7C3
    BNE B17C_A7CF               ; A7C5
    LDA #$01                    ; A7C7
    STA $0642                   ; A7C9
    JMP B17C_A855               ; A7CC
B17C_A7CF:
    LDA $0618                   ; A7CF
    CMP #$0A                    ; A7D2
    BNE B17C_A7DE               ; A7D4
    LDA #$02                    ; A7D6
    STA $0642                   ; A7D8
    JMP B17C_A855               ; A7DB
B17C_A7DE:
    LDA $0618                   ; A7DE
    CMP #$06                    ; A7E1
    BNE B17C_A7ED               ; A7E3
    LDA #$03                    ; A7E5
    STA $0642                   ; A7E7
    JMP B17C_A855               ; A7EA
B17C_A7ED:
    LDA $0618                   ; A7ED
    CMP #$03                    ; A7F0
    BNE B17C_A7FC               ; A7F2
    LDA #$04                    ; A7F4
    STA $0642                   ; A7F6
    JMP B17C_A855               ; A7F9
B17C_A7FC:
    LDA $0618                   ; A7FC
    CMP #$0C                    ; A7FF
    BNE B17C_A80B               ; A801
    LDA #$05                    ; A803
    STA $0642                   ; A805
    JMP B17C_A855               ; A808
B17C_A80B:
    LDA $0618                   ; A80B
    CMP #$00                    ; A80E
    BNE B17C_A81A               ; A810
    LDA #$06                    ; A812
    STA $0642                   ; A814
    JMP B17C_A855               ; A817
B17C_A81A:
    LDA $0618                   ; A81A
    CMP #$E0                    ; A81D
    BEQ B17C_A82B               ; A81F
    LDA $0618                   ; A821
    CMP #$F0                    ; A824
    BEQ B17C_A840               ; A826
    JMP B17C_A876               ; A828
B17C_A82B:
    JSR SplitTensAndUnits       ; A82B
    LDA B17C_A046               ; A82E
    STA $0635                   ; A831
    LDA B17C_A047               ; A834
    STA $0636                   ; A837
    JSR DrawGridSquare          ; A83A
    JMP B17C_A876               ; A83D
B17C_A840:
    JSR SplitTensAndUnits       ; A840
    LDA B17C_A043               ; A843
    STA $0635                   ; A846
    LDA B17C_A044               ; A849
    STA $0636                   ; A84C
    JSR DrawGridSquare          ; A84F
    JMP B17C_A876               ; A852
B17C_A855:
    JSR SplitTensAndUnits       ; A855
    LDA $0642                   ; A858
    ASL A                       ; A85B
    TAX                         ; A85C
    LDA B17C_A009,X             ; A85D
    STA $0635                   ; A860
    LDA B17C_A00A,X             ; A863
    STA $0636                   ; A866
    JSR DrawGridSquare          ; A869
    LDA #$00                    ; A86C
    STA $0612                   ; A86E
    LDA #$00                    ; A871
    STA $061B                   ; A873
B17C_A876:
    RTS                         ; A876
PushPlacementUndo:
; GetGridIndex, then the old cell content, the grid index and piece $0642 with PushUndoByte
    JSR GetGridIndex            ; A877
    LDX $061E                   ; A87A
    LDA $0700,X                 ; A87D
    STA $076A                   ; A880
    JSR PushUndoByte            ; A883
    LDA $061E                   ; A886
    STA $076A                   ; A889
    JSR PushUndoByte            ; A88C
    LDA $0642                   ; A88F
    STA $076A                   ; A892
    JSR PushUndoByte            ; A895
    RTS                         ; A898
PopPlacementUndo:
; when the undo stack $0769 is not empty: the piece's count $0683,X + 1, the cell restored from the popped bytes, placed range $061C/$061D set around it
    LDA $0769                   ; A899
    BEQ B17C_A8C8               ; A89C
    JSR PopUndoByte             ; A89E
    LDA $076A                   ; A8A1
    TAX                         ; A8A4
    LDA $0683,X                 ; A8A5
    CLC                         ; A8A8
    ADC #$01                    ; A8A9
    STA $0683,X                 ; A8AB
    JSR PopUndoByte             ; A8AE
    LDA $076A                   ; A8B1
    TAX                         ; A8B4
    JSR PopUndoByte             ; A8B5
    LDA $076A                   ; A8B8
    STA $0700,X                 ; A8BB
    TXA                         ; A8BE
    STA $061D                   ; A8BF
    STA $061C                   ; A8C2
    INC $061C                   ; A8C5
B17C_A8C8:
    RTS                         ; A8C8
PushUndoByte:
; $076A -> $076B + $0769, $0769 + 1; keeps all registers and flags
    PHP                         ; A8C9
    PHA                         ; A8CA
    TXA                         ; A8CB
    PHA                         ; A8CC
    TYA                         ; A8CD
    PHA                         ; A8CE
    LDA $076A                   ; A8CF
    LDX $0769                   ; A8D2
    STA $076B,X                 ; A8D5
    INC $0769                   ; A8D8
    PLA                         ; A8DB
    TAY                         ; A8DC
    PLA                         ; A8DD
    TAX                         ; A8DE
    PLA                         ; A8DF
    PLP                         ; A8E0
    RTS                         ; A8E1
PopUndoByte:
; $0769 - 1, $076B + $0769 -> $076A (cleared); keeps all registers and flags
    PHP                         ; A8E2
    PHA                         ; A8E3
    TXA                         ; A8E4
    PHA                         ; A8E5
    TYA                         ; A8E6
    PHA                         ; A8E7
    DEC $0769                   ; A8E8
    LDX $0769                   ; A8EB
    LDA $076B,X                 ; A8EE
    STA $076A                   ; A8F1
    LDA #$00                    ; A8F4
    STA $076B,X                 ; A8F6
    PLA                         ; A8F9
    TAY                         ; A8FA
    PLA                         ; A8FB
    TAX                         ; A8FC
    PLA                         ; A8FD
    PLP                         ; A8FE
    RTS                         ; A8FF
SetUpLevelField:
; ClearFieldGrid, then SetUpField0-SetUpField9 by level $06B5
    JSR ClearFieldGrid          ; A900
    LDA $06B5                   ; A903
    BEQ B17C_A94A               ; A906
    LDA $06B5                   ; A908
    CMP #$01                    ; A90B
    BEQ B17C_A950               ; A90D
    LDA $06B5                   ; A90F
    CMP #$02                    ; A912
    BEQ B17C_A956               ; A914
    LDA $06B5                   ; A916
    CMP #$03                    ; A919
    BEQ B17C_A95C               ; A91B
    LDA $06B5                   ; A91D
    CMP #$04                    ; A920
    BEQ B17C_A962               ; A922
    LDA $06B5                   ; A924
    CMP #$05                    ; A927
    BEQ B17C_A968               ; A929
    LDA $06B5                   ; A92B
    CMP #$06                    ; A92E
    BEQ B17C_A96E               ; A930
    LDA $06B5                   ; A932
    CMP #$07                    ; A935
    BEQ B17C_A974               ; A937
    LDA $06B5                   ; A939
    CMP #$08                    ; A93C
    BEQ B17C_A97A               ; A93E
    LDA $06B5                   ; A940
    CMP #$09                    ; A943
    BEQ B17C_A980               ; A945
    JMP B17C_A986               ; A947
B17C_A94A:
    JSR SetUpField0             ; A94A
    JMP B17C_A986               ; A94D
B17C_A950:
    JSR SetUpField1             ; A950
    JMP B17C_A986               ; A953
B17C_A956:
    JSR SetUpField2             ; A956
    JMP B17C_A986               ; A959
B17C_A95C:
    JSR SetUpField3             ; A95C
    JMP B17C_A986               ; A95F
B17C_A962:
; data region $2F8962-$2F8985 (code): bank 17C $A962-$A986: reached from the not-taken side of BEQ $A91B
    JSR SetUpField4             ; A962
    JMP B17C_A986               ; A965
B17C_A968:
    JSR SetUpField5             ; A968
    JMP B17C_A986               ; A96B
B17C_A96E:
    JSR SetUpField6             ; A96E
    JMP B17C_A986               ; A971
B17C_A974:
    JSR SetUpField7             ; A974
    JMP B17C_A986               ; A977
B17C_A97A:
    JSR SetUpField8             ; A97A
    JMP B17C_A986               ; A97D
B17C_A980:
    JSR SetUpField9             ; A980
    JMP B17C_A986               ; A983
B17C_A986:
    RTS                         ; A986
GetGridIndex:
; $061E = row $0610 * 10 + column $060F
    LDA $060F                   ; A987
    STA $061E                   ; A98A
    LDA $0610                   ; A98D
    ASL A                       ; A990
    ASL A                       ; A991
    ASL A                       ; A992
    CLC                         ; A993
    ADC $061E                   ; A994
    STA $061E                   ; A997
    LDA $0610                   ; A99A
    ASL A                       ; A99D
    CLC                         ; A99E
    ADC $061E                   ; A99F
    STA $061E                   ; A9A2
    RTS                         ; A9A5
ResetPlacedRange:
; unless $061F is set: placed range $061C = 2, $061D = 1
    LDA $061F                   ; A9A6
    BNE B17C_A9B5               ; A9A9
    LDA #$02                    ; A9AB
    STA $061C                   ; A9AD
    LDA #$01                    ; A9B0
    STA $061D                   ; A9B2
B17C_A9B5:
    RTS                         ; A9B5
    .byte $AD,$1F,$06,$D0,$0A,$A9,$62,$8D,$1C,$06,$A9,$01,$8D,$1D,$06,$60
MoveCursorTowardTarget:
; steps the cursor right/left/down/up toward ($062B,$062C) from ($0629,$062A); $062E/$062F set within 8 px, $062D = both
    LDA $062B                   ; A9C6
    SEC                         ; A9C9
    SBC $0629                   ; A9CA
    BCS B17C_A9D2               ; A9CD
    JMP B17C_A9E4               ; A9CF
B17C_A9D2:
    LDA $062B                   ; A9D2
    SEC                         ; A9D5
    SBC $0629                   ; A9D6
    SEC                         ; A9D9
    SBC #$08                    ; A9DA
    BCC B17C_A9F6               ; A9DC
    JSR MoveCursorRight         ; A9DE
    JMP B17C_A9FB               ; A9E1
B17C_A9E4:
    LDA $0629                   ; A9E4
    SEC                         ; A9E7
    SBC $062B                   ; A9E8
    SEC                         ; A9EB
    SBC #$08                    ; A9EC
    BCC B17C_A9F6               ; A9EE
    JSR MoveCursorLeft          ; A9F0
    JMP B17C_A9FB               ; A9F3
B17C_A9F6:
    LDA #$01                    ; A9F6
    STA $062E                   ; A9F8
B17C_A9FB:
    LDA $062C                   ; A9FB
    SEC                         ; A9FE
    SBC $062A                   ; A9FF
    BCS B17C_AA07               ; AA02
    JMP B17C_AA19               ; AA04
B17C_AA07:
    LDA $062C                   ; AA07
    SEC                         ; AA0A
    SBC $062A                   ; AA0B
    SEC                         ; AA0E
    SBC #$08                    ; AA0F
    BCC B17C_AA2B               ; AA11
    JSR MoveCursorDown          ; AA13
    JMP B17C_AA30               ; AA16
B17C_AA19:
    LDA $062A                   ; AA19
    SEC                         ; AA1C
    SBC $062C                   ; AA1D
    SEC                         ; AA20
    SBC #$08                    ; AA21
    BCC B17C_AA2B               ; AA23
    JSR MoveCursorUp            ; AA25
    JMP B17C_AA30               ; AA28
B17C_AA2B:
    LDA #$01                    ; AA2B
    STA $062F                   ; AA2D
B17C_AA30:
    LDA $062E                   ; AA30
    AND $062F                   ; AA33
    STA $062D                   ; AA36
    RTS                         ; AA39
InitPlayState:
; cursor at ($80,$80) with no piece held ($0642 = $0B), cursor speeds, button and slot flags, undo stack, demo step $0630, time counter $0611 = $3C, van sprite $0658/$065A = ($58,$1D) frame 7, range $061C/$061D = 1/$62
    LDA #$01                    ; AA3A
    STA $061A                   ; AA3C
    LDA #$0A                    ; AA3F
    STA $0624                   ; AA41
    LDA #$00                    ; AA44
    STA $0625                   ; AA46
    LDA #$0B                    ; AA49
    STA $0642                   ; AA4B
    STA $0650                   ; AA4E
    LDA #$08                    ; AA51
    STA $0651                   ; AA53
    LDA #$80                    ; AA56
    STA $0644                   ; AA58
    STA $0646                   ; AA5B
    LDA #$30                    ; AA5E
    STA $064D                   ; AA60
    STA $064B                   ; AA63
    LDA #$00                    ; AA66
    STA $0623                   ; AA68
    STA $0619                   ; AA6B
    STA $0620                   ; AA6E
    STA $0617                   ; AA71
    STA $0615                   ; AA74
    STA $0647                   ; AA77
    STA $0648                   ; AA7A
    STA $0649                   ; AA7D
    STA $064A                   ; AA80
    STA $064E                   ; AA83
    STA $064C                   ; AA86
    STA $060C                   ; AA89
    STA $060B                   ; AA8C
    STA $060D                   ; AA8F
    STA $0674                   ; AA92
    STA $0673                   ; AA95
    STA $0676                   ; AA98
    STA $0675                   ; AA9B
    STA $0678                   ; AA9E
    STA $0677                   ; AAA1
    STA $067A                   ; AAA4
    STA $0679                   ; AAA7
    STA $067C                   ; AAAA
    STA $067B                   ; AAAD
    STA $067E                   ; AAB0
    STA $067D                   ; AAB3
    STA $0680                   ; AAB6
    STA $067F                   ; AAB9
    STA $0682                   ; AABC
    STA $0681                   ; AABF
    STA $060F                   ; AAC2
    STA $0610                   ; AAC5
    STA $0612                   ; AAC8
    STA $0613                   ; AACB
    STA $0614                   ; AACE
    STA $060A                   ; AAD1
    STA $0769                   ; AAD4
    STA $076A                   ; AAD7
    STA $0628                   ; AADA
    STA $0627                   ; AADD
    STA $0630                   ; AAE0
    LDA #$3C                    ; AAE3
    STA $0611                   ; AAE5
    LDA #$58                    ; AAE8
    STA $0658                   ; AAEA
    LDA #$1D                    ; AAED
    STA $065A                   ; AAEF
    LDA #$07                    ; AAF2
    STA $0656                   ; AAF4
    LDA #$01                    ; AAF7
    STA $064F                   ; AAF9
    LDA #$00                    ; AAFC
    STA $0616                   ; AAFE
    LDA #$00                    ; AB01
    STA $061F                   ; AB03
    LDA #$01                    ; AB06
    STA $061C                   ; AB08
    LDA #$62                    ; AB0B
    STA $061D                   ; AB0D
    RTS                         ; AB10
DrawScoreDigits:
; when $061A: queues the six score digits $06A6-$06A1 as single tiles
    LDA $061A                   ; AB11
    BNE B17C_AB19               ; AB14
    JMP B17C_ABDB               ; AB16
B17C_AB19:
    LDA $06A6                   ; AB19
    STA $04                     ; AB1C
    LDA #$00                    ; AB1E
    STA $05                     ; AB20
    LDA B17C_A058               ; AB22
    STA $02                     ; AB25
    LDA B17C_A059               ; AB27
    STA $03                     ; AB2A
    LDA #$01                    ; AB2C
    STA $06                     ; AB2E
    LDA #$01                    ; AB30
    STA $07                     ; AB32
    JSR QueueScreenBlock        ; AB34
    LDA $06A5                   ; AB37
    STA $04                     ; AB3A
    LDA #$00                    ; AB3C
    STA $05                     ; AB3E
    LDA B17C_A05A               ; AB40
    STA $02                     ; AB43
    LDA B17C_A05B               ; AB45
    STA $03                     ; AB48
    LDA #$01                    ; AB4A
    STA $06                     ; AB4C
    LDA #$01                    ; AB4E
    STA $07                     ; AB50
    JSR QueueScreenBlock        ; AB52
    LDA $06A4                   ; AB55
    STA $04                     ; AB58
    LDA #$00                    ; AB5A
    STA $05                     ; AB5C
    LDA B17C_A05C               ; AB5E
    STA $02                     ; AB61
    LDA B17C_A05D               ; AB63
    STA $03                     ; AB66
    LDA #$01                    ; AB68
    STA $06                     ; AB6A
    LDA #$01                    ; AB6C
    STA $07                     ; AB6E
    JSR QueueScreenBlock        ; AB70
    LDA $06A3                   ; AB73
    STA $04                     ; AB76
    LDA #$00                    ; AB78
    STA $05                     ; AB7A
    LDA B17C_A05E               ; AB7C
    STA $02                     ; AB7F
    LDA B17C_A05F               ; AB81
    STA $03                     ; AB84
    LDA #$01                    ; AB86
    STA $06                     ; AB88
    LDA #$01                    ; AB8A
    STA $07                     ; AB8C
    JSR QueueScreenBlock        ; AB8E
    LDA $06A2                   ; AB91
    STA $04                     ; AB94
    LDA #$00                    ; AB96
    STA $05                     ; AB98
    LDA B17C_A060               ; AB9A
    STA $02                     ; AB9D
    LDA B17C_A061               ; AB9F
    STA $03                     ; ABA2
    LDA #$01                    ; ABA4
    STA $06                     ; ABA6
    LDA #$01                    ; ABA8
    STA $07                     ; ABAA
    JSR QueueScreenBlock        ; ABAC
    LDA $06A1                   ; ABAF
    STA $04                     ; ABB2
    LDA #$00                    ; ABB4
    STA $05                     ; ABB6
    LDA B17C_A062               ; ABB8
    STA $02                     ; ABBB
    LDA B17C_A063               ; ABBD
    STA $03                     ; ABC0
    LDA #$01                    ; ABC2
    STA $06                     ; ABC4
    LDA #$01                    ; ABC6
    STA $07                     ; ABC8
    JSR QueueScreenBlock        ; ABCA
    LDA NMIFlag                 ; ABCD
    AND #$7F                    ; ABCF
    STA NMIFlag                 ; ABD1
    JSR WaitNMI                 ; ABD3
    LDA #$00                    ; ABD6
    STA $061A                   ; ABD8
B17C_ABDB:
    RTS                         ; ABDB
DrawTimeDigits:
; queues the four time digits $06BC-$06B9 as single tiles
    LDA $06BC                   ; ABDC
    STA $04                     ; ABDF
    LDA #$00                    ; ABE1
    STA $05                     ; ABE3
    LDA B17C_A04F               ; ABE5
    STA $02                     ; ABE8
    LDA B17C_A050               ; ABEA
    STA $03                     ; ABED
    LDA #$01                    ; ABEF
    STA $06                     ; ABF1
    LDA #$01                    ; ABF3
    STA $07                     ; ABF5
    JSR QueueScreenBlock        ; ABF7
    LDA $06BB                   ; ABFA
    STA $04                     ; ABFD
    LDA #$00                    ; ABFF
    STA $05                     ; AC01
    LDA B17C_A051               ; AC03
    STA $02                     ; AC06
    LDA B17C_A052               ; AC08
    STA $03                     ; AC0B
    LDA #$01                    ; AC0D
    STA $06                     ; AC0F
    LDA #$01                    ; AC11
    STA $07                     ; AC13
    JSR QueueScreenBlock        ; AC15
    LDA $06BA                   ; AC18
    STA $04                     ; AC1B
    LDA #$00                    ; AC1D
    STA $05                     ; AC1F
    LDA B17C_A053               ; AC21
    STA $02                     ; AC24
    LDA B17C_A054               ; AC26
    STA $03                     ; AC29
    LDA #$01                    ; AC2B
    STA $06                     ; AC2D
    LDA #$01                    ; AC2F
    STA $07                     ; AC31
    JSR QueueScreenBlock        ; AC33
    LDA $06B9                   ; AC36
    STA $04                     ; AC39
    LDA #$00                    ; AC3B
    STA $05                     ; AC3D
    LDA B17C_A055               ; AC3F
    STA $02                     ; AC42
    LDA B17C_A056               ; AC44
    STA $03                     ; AC47
    LDA #$01                    ; AC49
    STA $06                     ; AC4B
    LDA #$01                    ; AC4D
    STA $07                     ; AC4F
    JSR QueueScreenBlock        ; AC51
    RTS                         ; AC54
TickTimeCounter:
; every $3C frames ($0611) CountUpTime
    DEC $0611                   ; AC55
    LDA $0611                   ; AC58
    BNE B17C_AC65               ; AC5B
    LDA #$3C                    ; AC5D
    STA $0611                   ; AC5F
    JSR CountUpTime             ; AC62
B17C_AC65:
    RTS                         ; AC65
DrawCornerSquareOnce:
; once ($0613): draws block A040 at grid square 9,9 (DrawGridSquare)
    LDA $0613                   ; AC66
    BNE B17C_AC87               ; AC69
    LDA #$09                    ; AC6B
    STA $0767                   ; AC6D
    STA $0768                   ; AC70
    LDA B17C_A040               ; AC73
    STA $0635                   ; AC76
    LDA B17C_A041               ; AC79
    STA $0636                   ; AC7C
    JSR DrawGridSquare          ; AC7F
    LDA #$01                    ; AC82
    STA $0613                   ; AC84
B17C_AC87:
    RTS                         ; AC87
CheckCursorOnPieceBar:
; with no piece held: cursor Y $C4-$D7 and X inside one of the seven slots ($0D-$23 ... $CD-$E3) sets that slot's flag $0674-$0680
    LDA #$00                    ; AC88
    STA $0674                   ; AC8A
    STA $0676                   ; AC8D
    STA $0678                   ; AC90
    STA $067A                   ; AC93
    STA $067C                   ; AC96
    STA $067E                   ; AC99
    STA $0680                   ; AC9C
    LDA $0642                   ; AC9F
    CMP #$0B                    ; ACA2
    BEQ B17C_ACA9               ; ACA4
    JMP B17C_ADAC               ; ACA6
B17C_ACA9:
    LDA $0644                   ; ACA9
    SEC                         ; ACAC
    SBC #$24                    ; ACAD
    BCS B17C_ACCE               ; ACAF
    LDA $0644                   ; ACB1
    SEC                         ; ACB4
    SBC #$0D                    ; ACB5
    BCC B17C_ACCE               ; ACB7
    LDA $0646                   ; ACB9
    SEC                         ; ACBC
    SBC #$C4                    ; ACBD
    BCC B17C_ACCE               ; ACBF
    LDA $0646                   ; ACC1
    SEC                         ; ACC4
    SBC #$D8                    ; ACC5
    BCS B17C_ACCE               ; ACC7
    LDA #$01                    ; ACC9
    STA $0674                   ; ACCB
B17C_ACCE:
    LDA $0644                   ; ACCE
    SEC                         ; ACD1
    SBC #$44                    ; ACD2
    BCS B17C_ACF3               ; ACD4
    LDA $0644                   ; ACD6
    SEC                         ; ACD9
    SBC #$2D                    ; ACDA
    BCC B17C_ACF3               ; ACDC
    LDA $0646                   ; ACDE
    SEC                         ; ACE1
    SBC #$C4                    ; ACE2
    BCC B17C_ACF3               ; ACE4
    LDA $0646                   ; ACE6
    SEC                         ; ACE9
    SBC #$D8                    ; ACEA
    BCS B17C_ACF3               ; ACEC
    LDA #$01                    ; ACEE
    STA $0676                   ; ACF0
B17C_ACF3:
    LDA $0644                   ; ACF3
    SEC                         ; ACF6
    SBC #$64                    ; ACF7
    BCS B17C_AD18               ; ACF9
    LDA $0644                   ; ACFB
    SEC                         ; ACFE
    SBC #$4D                    ; ACFF
    BCC B17C_AD18               ; AD01
    LDA $0646                   ; AD03
    SEC                         ; AD06
    SBC #$C4                    ; AD07
    BCC B17C_AD18               ; AD09
    LDA $0646                   ; AD0B
    SEC                         ; AD0E
    SBC #$D8                    ; AD0F
    BCS B17C_AD18               ; AD11
    LDA #$01                    ; AD13
    STA $0678                   ; AD15
B17C_AD18:
    LDA $0644                   ; AD18
    SEC                         ; AD1B
    SBC #$84                    ; AD1C
    BCS B17C_AD3D               ; AD1E
    LDA $0644                   ; AD20
    SEC                         ; AD23
    SBC #$6D                    ; AD24
    BCC B17C_AD3D               ; AD26
    LDA $0646                   ; AD28
    SEC                         ; AD2B
    SBC #$C4                    ; AD2C
    BCC B17C_AD3D               ; AD2E
    LDA $0646                   ; AD30
    SEC                         ; AD33
    SBC #$D8                    ; AD34
    BCS B17C_AD3D               ; AD36
    LDA #$01                    ; AD38
    STA $067A                   ; AD3A
B17C_AD3D:
    LDA $0644                   ; AD3D
    SEC                         ; AD40
    SBC #$A4                    ; AD41
    BCS B17C_AD62               ; AD43
    LDA $0644                   ; AD45
    SEC                         ; AD48
    SBC #$8D                    ; AD49
    BCC B17C_AD62               ; AD4B
    LDA $0646                   ; AD4D
    SEC                         ; AD50
    SBC #$C4                    ; AD51
    BCC B17C_AD62               ; AD53
    LDA $0646                   ; AD55
    SEC                         ; AD58
    SBC #$D8                    ; AD59
    BCS B17C_AD62               ; AD5B
    LDA #$01                    ; AD5D
    STA $067C                   ; AD5F
B17C_AD62:
    LDA $0644                   ; AD62
    SEC                         ; AD65
    SBC #$C4                    ; AD66
    BCS B17C_AD87               ; AD68
    LDA $0644                   ; AD6A
    SEC                         ; AD6D
    SBC #$AD                    ; AD6E
    BCC B17C_AD87               ; AD70
    LDA $0646                   ; AD72
    SEC                         ; AD75
    SBC #$C4                    ; AD76
    BCC B17C_AD87               ; AD78
    LDA $0646                   ; AD7A
    SEC                         ; AD7D
    SBC #$D8                    ; AD7E
    BCS B17C_AD87               ; AD80
    LDA #$01                    ; AD82
    STA $067E                   ; AD84
B17C_AD87:
    LDA $0644                   ; AD87
    SEC                         ; AD8A
    SBC #$E4                    ; AD8B
    BCS B17C_ADAC               ; AD8D
    LDA $0644                   ; AD8F
    SEC                         ; AD92
    SBC #$CD                    ; AD93
    BCC B17C_ADAC               ; AD95
    LDA $0646                   ; AD97
    SEC                         ; AD9A
    SBC #$C4                    ; AD9B
    BCC B17C_ADAC               ; AD9D
    LDA $0646                   ; AD9F
    SEC                         ; ADA2
    SBC #$D8                    ; ADA3
    BCS B17C_ADAC               ; ADA5
    LDA #$01                    ; ADA7
    STA $0680                   ; ADA9
B17C_ADAC:
    RTS                         ; ADAC
RedrawPieceCounts:
; when $061B = 0: draws sprites, waits for NMI, then redraws the counts of the 7 pieces $0683-$0689
    LDA $061B                   ; ADAD
    BEQ B17C_ADB5               ; ADB0
    JMP B17C_AE39               ; ADB2
B17C_ADB5:
    JSR DrawSprites             ; ADB5
    LDA NMIFlag                 ; ADB8
    AND #$7F                    ; ADBA
    STA NMIFlag                 ; ADBC
    JSR WaitNMI                 ; ADBE
    LDX #$07                    ; ADC1
B17C_ADC3:
    DEX                         ; ADC3
    LDA $0683,X                 ; ADC4
    BEQ B17C_ADDC               ; ADC7
    LDA B17C_A029               ; ADC9
    CLC                         ; ADCC
    ADC $0683,X                 ; ADCD
    STA $04                     ; ADD0
    DEC $04                     ; ADD2
    LDA B17C_A02A               ; ADD4
    STA $05                     ; ADD7
    JMP B17C_ADE9               ; ADD9
B17C_ADDC:
    LDA B17C_A029               ; ADDC
    CLC                         ; ADDF
    ADC #$09                    ; ADE0
    STA $04                     ; ADE2
    LDA B17C_A02A               ; ADE4
    STA $05                     ; ADE7
B17C_ADE9:
    TXA                         ; ADE9
    TAY                         ; ADEA
    LDA B17C_A065               ; ADEB
    CLC                         ; ADEE
    ADC #$03                    ; ADEF
    STA $02                     ; ADF1
B17C_ADF3:
    TYA                         ; ADF3
    BEQ B17C_AE01               ; ADF4
    LDA $02                     ; ADF6
    CLC                         ; ADF8
    ADC #$04                    ; ADF9
    STA $02                     ; ADFB
    DEY                         ; ADFD
    JMP B17C_ADF3               ; ADFE
B17C_AE01:
    LDA B17C_A066               ; AE01
    STA $03                     ; AE04
    LDA #$01                    ; AE06
    STA $06                     ; AE08
    LDA #$02                    ; AE0A
    STA $07                     ; AE0C
    JSR QueueScreenBlock        ; AE0E
    TXA                         ; AE11
    CMP #$03                    ; AE12
    BEQ B17C_AE1C               ; AE14
    TXA                         ; AE16
    BEQ B17C_AE28               ; AE17
    JMP B17C_ADC3               ; AE19
B17C_AE1C:
    LDA NMIFlag                 ; AE1C
    AND #$7F                    ; AE1E
    STA NMIFlag                 ; AE20
    JSR WaitNMI                 ; AE22
    JMP B17C_ADC3               ; AE25
B17C_AE28:
    LDA #$01                    ; AE28
    STA $061B                   ; AE2A
    JSR DrawSprites             ; AE2D
    LDA NMIFlag                 ; AE30
    AND #$7F                    ; AE32
    STA NMIFlag                 ; AE34
    JSR WaitNMI                 ; AE36
B17C_AE39:
    RTS                         ; AE39
DrawPieceAtCursorSquare:
; grid square from $060F/$0610; when $0612 continues into DrawPlacedPiece
    LDA $060F                   ; AE3A
    STA $0767                   ; AE3D
    LDA $0610                   ; AE40
    STA $0768                   ; AE43
    LDA $0612                   ; AE46
    BNE DrawPlacedPiece         ; AE49
    JMP B17C_AE82               ; AE4B
DrawPlacedPiece:
; draws piece $0642 in the grid square, clears $0612, takes one from its count or sets $0642 = $0B (none) when it is 0
    LDA $0642                   ; AE4E
    ASL A                       ; AE51
    TAX                         ; AE52
    LDA B17C_A009,X             ; AE53
    STA $0635                   ; AE56
    LDA B17C_A00A,X             ; AE59
    STA $0636                   ; AE5C
    JSR DrawGridSquare          ; AE5F
    LDA #$00                    ; AE62
    STA $0612                   ; AE64
    LDX $0642                   ; AE67
    LDA $0683,X                 ; AE6A
    BEQ B17C_AE7D               ; AE6D
    TAY                         ; AE6F
    DEY                         ; AE70
    TYA                         ; AE71
    STA $0683,X                 ; AE72
    LDA #$00                    ; AE75
    STA $061B                   ; AE77
    JMP B17C_AE82               ; AE7A
B17C_AE7D:
    LDA #$0B                    ; AE7D
    STA $0642                   ; AE7F
B17C_AE82:
    RTS                         ; AE82
CheckCursorInField:
; cursor X $50-$EF, Y $18-$B7: $060E = 1, column $060F and row $0610 (16-pixel squares); leaving the field clears $060E and ReturnHeldPiece
    LDA $0644                   ; AE83
    SEC                         ; AE86
    SBC #$50                    ; AE87
    BCC B17C_AEA6               ; AE89
    LDA $0646                   ; AE8B
    SEC                         ; AE8E
    SBC #$18                    ; AE8F
    BCC B17C_AEA6               ; AE91
    LDA $0644                   ; AE93
    SEC                         ; AE96
    SBC #$F0                    ; AE97
    BCS B17C_AEA6               ; AE99
    LDA $0646                   ; AE9B
    SEC                         ; AE9E
    SBC #$B8                    ; AE9F
    BCS B17C_AEA6               ; AEA1
    JMP B17C_AEB6               ; AEA3
B17C_AEA6:
    LDA $060E                   ; AEA6
    BEQ B17C_AED5               ; AEA9
    LDA #$00                    ; AEAB
    STA $060E                   ; AEAD
    JSR ReturnHeldPiece         ; AEB0
    JMP B17C_AED5               ; AEB3
B17C_AEB6:
    LDA #$01                    ; AEB6
    STA $060E                   ; AEB8
    LDA $0644                   ; AEBB
    SEC                         ; AEBE
    SBC #$50                    ; AEBF
    LSR A                       ; AEC1
    LSR A                       ; AEC2
    LSR A                       ; AEC3
    LSR A                       ; AEC4
    STA $060F                   ; AEC5
    LDA $0646                   ; AEC8
    SEC                         ; AECB
    SBC #$18                    ; AECC
    LSR A                       ; AECE
    LSR A                       ; AECF
    LSR A                       ; AED0
    LSR A                       ; AED1
    STA $0610                   ; AED2
B17C_AED5:
    RTS                         ; AED5
ReadPlayerPad:
; unless the road is done ($0614) or paused ($0623): D-pad MoveCursorLeft/Right/Up/Down, A alone HandleAButton, B ReturnHeldPiece; Start and Select only reach NOPs; speeds cleared when no move ($0609)
    LDA $0614                   ; AED6
    BEQ B17C_AEDE               ; AED9
    JMP B17C_AF44               ; AEDB
B17C_AEDE:
    LDA $0623                   ; AEDE
    BNE B17C_AF2C               ; AEE1
    LDA PadHeld                 ; AEE3
    AND #$02                    ; AEE5
    BEQ B17C_AEEC               ; AEE7
    JSR MoveCursorLeft          ; AEE9
B17C_AEEC:
    LDA PadHeld                 ; AEEC
    AND #$01                    ; AEEE
    BEQ B17C_AEF5               ; AEF0
    JSR MoveCursorRight         ; AEF2
B17C_AEF5:
    LDA PadHeld                 ; AEF5
    AND #$08                    ; AEF7
    BEQ B17C_AEFE               ; AEF9
    JSR MoveCursorUp            ; AEFB
B17C_AEFE:
    LDA PadHeld                 ; AEFE
    AND #$04                    ; AF00
    BEQ B17C_AF07               ; AF02
    JSR MoveCursorDown          ; AF04
B17C_AF07:
    LDA PadHeld                 ; AF07
    AND #$0F                    ; AF09
    BNE B17C_AF16               ; AF0B
    LDA PadPressed              ; AF0D
    AND #$80                    ; AF0F
    BEQ B17C_AF16               ; AF11
    JSR HandleAButton           ; AF13
B17C_AF16:
    LDA PadPressed              ; AF16
    AND #$40                    ; AF18
    BEQ B17C_AF1F               ; AF1A
    JSR ReturnHeldPiece         ; AF1C
B17C_AF1F:
    LDA PadHeld                 ; AF1F
    AND #$0F                    ; AF21
    BNE B17C_AF2C               ; AF23
    LDA PadPressed              ; AF25
    AND #$10                    ; AF27
    BEQ B17C_AF2C               ; AF29
    NOP                         ; AF2B
B17C_AF2C:
    LDA PadPressed              ; AF2C
    AND #$20                    ; AF2E
    BEQ B17C_AF33               ; AF30
    NOP                         ; AF32
B17C_AF33:
    LDA $0609                   ; AF33
    BNE B17C_AF44               ; AF36
    STA $0647                   ; AF38
    STA $0648                   ; AF3B
    STA $0649                   ; AF3E
    STA $064A                   ; AF41
B17C_AF44:
    LDA #$00                    ; AF44
    STA $0609                   ; AF46
    RTS                         ; AF49
MoveCursorLeft:
; cursor X $0643/$0644 minus accelerating speed $0647/$0648 (step $064D/$064E, max 3), not below $10
    LDA #$01                    ; AF4A
    STA $0609                   ; AF4C
    LDA $0647                   ; AF4F
    STA $0601                   ; AF52
    LDA $0648                   ; AF55
    STA $0602                   ; AF58
    LDA $0643                   ; AF5B
    STA $0603                   ; AF5E
    LDA $0644                   ; AF61
    STA $0604                   ; AF64
    LDA $0647                   ; AF67
    CLC                         ; AF6A
    ADC $064D                   ; AF6B
    STA $0647                   ; AF6E
    LDA $0648                   ; AF71
    ADC $064E                   ; AF74
    STA $0648                   ; AF77
    SEC                         ; AF7A
    SBC #$03                    ; AF7B
    BCS B17C_AF82               ; AF7D
    JMP B17C_AF8E               ; AF7F
B17C_AF82:
    LDA $0601                   ; AF82
    STA $0647                   ; AF85
    LDA $0602                   ; AF88
    STA $0648                   ; AF8B
B17C_AF8E:
    LDA $0643                   ; AF8E
    SEC                         ; AF91
    SBC $0647                   ; AF92
    STA $0643                   ; AF95
    LDA $0644                   ; AF98
    SBC $0648                   ; AF9B
    STA $0644                   ; AF9E
    SEC                         ; AFA1
    SBC #$10                    ; AFA2
    BCC B17C_AFA9               ; AFA4
    JMP B17C_AFB5               ; AFA6
B17C_AFA9:
    LDA $0603                   ; AFA9
    STA $0643                   ; AFAC
    LDA $0604                   ; AFAF
    STA $0644                   ; AFB2
B17C_AFB5:
    RTS                         ; AFB5
MoveCursorRight:
; cursor X plus the same speed, not past $F0
    LDA #$01                    ; AFB6
    STA $0609                   ; AFB8
    LDA $0647                   ; AFBB
    STA $0601                   ; AFBE
    LDA $0648                   ; AFC1
    STA $0602                   ; AFC4
    LDA $0643                   ; AFC7
    STA $0603                   ; AFCA
    LDA $0644                   ; AFCD
    STA $0604                   ; AFD0
    LDA $0647                   ; AFD3
    CLC                         ; AFD6
    ADC $064D                   ; AFD7
    STA $0647                   ; AFDA
    LDA $0648                   ; AFDD
    ADC $064E                   ; AFE0
    STA $0648                   ; AFE3
    SEC                         ; AFE6
    SBC #$03                    ; AFE7
    BCS B17C_AFEE               ; AFE9
    JMP B17C_AFFA               ; AFEB
B17C_AFEE:
    LDA $0601                   ; AFEE
    STA $0647                   ; AFF1
    LDA $0602                   ; AFF4
    STA $0648                   ; AFF7
B17C_AFFA:
    LDA $0643                   ; AFFA
    CLC                         ; AFFD
    ADC $0647                   ; AFFE
    STA $0643                   ; B001
    LDA $0644                   ; B004
    ADC $0648                   ; B007
    STA $0644                   ; B00A
    SEC                         ; B00D
    SBC #$F0                    ; B00E
    BCS B17C_B015               ; B010
    JMP B17C_B021               ; B012
B17C_B015:
    LDA $0603                   ; B015
    STA $0643                   ; B018
    LDA $0604                   ; B01B
    STA $0644                   ; B01E
B17C_B021:
    RTS                         ; B021
MoveCursorUp:
; cursor Y $0645/$0646 minus speed $0649/$064A (step $064B/$064C)
    LDA #$01                    ; B022
    STA $0609                   ; B024
    LDA $0649                   ; B027
    STA $0601                   ; B02A
    LDA $064A                   ; B02D
    STA $0602                   ; B030
    LDA $0645                   ; B033
    STA $0603                   ; B036
    LDA $0646                   ; B039
    STA $0604                   ; B03C
    LDA $0649                   ; B03F
    CLC                         ; B042
    ADC $064B                   ; B043
    STA $0649                   ; B046
    LDA $064A                   ; B049
    ADC $064C                   ; B04C
    STA $064A                   ; B04F
    SEC                         ; B052
    SBC #$03                    ; B053
    BCS B17C_B05A               ; B055
    JMP B17C_B066               ; B057
B17C_B05A:
    LDA $0601                   ; B05A
    STA $0649                   ; B05D
    LDA $0602                   ; B060
    STA $064A                   ; B063
B17C_B066:
    LDA $0645                   ; B066
    SEC                         ; B069
    SBC $0649                   ; B06A
    STA $0645                   ; B06D
    LDA $0646                   ; B070
    SBC $064A                   ; B073
    STA $0646                   ; B076
    SEC                         ; B079
    SBC #$18                    ; B07A
    BCC B17C_B081               ; B07C
    JMP B17C_AFB5               ; B07E
B17C_B081:
    LDA $0603                   ; B081
    STA $0645                   ; B084
    LDA $0604                   ; B087
    STA $0646                   ; B08A
    RTS                         ; B08D
MoveCursorDown:
; cursor Y plus speed $0649/$064A
    LDA #$01                    ; B08E
    STA $0609                   ; B090
    LDA $0649                   ; B093
    STA $0601                   ; B096
    LDA $064A                   ; B099
    STA $0602                   ; B09C
    LDA $0645                   ; B09F
    STA $0603                   ; B0A2
    LDA $0646                   ; B0A5
    STA $0604                   ; B0A8
    LDA $0649                   ; B0AB
    CLC                         ; B0AE
    ADC $064B                   ; B0AF
    STA $0649                   ; B0B2
    LDA $064A                   ; B0B5
    ADC $064C                   ; B0B8
    STA $064A                   ; B0BB
    SEC                         ; B0BE
    SBC #$03                    ; B0BF
    BCS B17C_B0C6               ; B0C1
    JMP B17C_B0D2               ; B0C3
B17C_B0C6:
    LDA $0601                   ; B0C6
    STA $0649                   ; B0C9
    LDA $0602                   ; B0CC
    STA $064A                   ; B0CF
B17C_B0D2:
    LDA $0645                   ; B0D2
    CLC                         ; B0D5
    ADC $0649                   ; B0D6
    STA $0645                   ; B0D9
    LDA $0646                   ; B0DC
    ADC $064A                   ; B0DF
    STA $0646                   ; B0E2
    SEC                         ; B0E5
    SBC #$D0                    ; B0E6
    BCS B17C_B0ED               ; B0E8
    JMP B17C_B021               ; B0EA
B17C_B0ED:
    LDA $0603                   ; B0ED
    STA $0645                   ; B0F0
    LDA $0604                   ; B0F3
    STA $0646                   ; B0F6
    RTS                         ; B0F9
ReturnHeldPiece:
; B button: if a piece is held ($0642 < 7) its count goes back up by one and $0642 = $0B
    LDA $0642                   ; B0FA
    CMP #$07                    ; B0FD
    BCS B17C_B117               ; B0FF
    LDX $0642                   ; B101
    LDA $0683,X                 ; B104
    CLC                         ; B107
    ADC #$01                    ; B108
    STA $0683,X                 ; B10A
    LDA #$00                    ; B10D
    STA $061B                   ; B10F
    LDA #$0B                    ; B112
    STA $0642                   ; B114
B17C_B117:
    RTS                         ; B117
    .byte $20,$68,$DC,$60,$AD,$BA,$06,$D0,$33,$AD,$BB,$06,$D0,$2E,$AD,$BC
    .byte $06,$D0,$29,$AD,$B9,$06,$C9,$05,$B0,$22,$A9,$00,$8D,$17,$06,$A9
    .byte $01,$8D,$1A,$06,$A9,$00,$8D,$1B,$06,$20,$71,$A4,$A9,$01,$8D,$1F
    .byte $06,$A9,$62,$8D,$1C,$06,$A9,$01,$8D,$1D,$06,$60,$20,$FA,$B0,$60
DrawSprites:
; BlinkPauseSprite, DrawCursor, then the sprite at $0658/$065A
    JSR BlinkPauseSprite        ; B158
    JSR DrawCursor              ; B15B
    JSR DrawRouteSprite         ; B15E
    RTS                         ; B161
DrawCursor:
; when $064F: sprite at ($0644,$0646): the held piece $0642, or the animated frame $0650 when none is held
    LDA $064F                   ; B162
    BEQ B17C_B197               ; B165
    LDA #$05                    ; B167
    STA Addr8000Bank            ; B169
    JSR MapRom8000              ; B16B
    LDA $0644                   ; B16E
    STA $AA                     ; B171
    LDA $0646                   ; B173
    STA $A8                     ; B176
    LDA #$00                    ; B178
    STA $AD                     ; B17A
    LDA #$0C                    ; B17C
    STA $B2                     ; B17E
    LDA $0642                   ; B180
    SEC                         ; B183
    SBC #$0B                    ; B184
    BCS B17C_B18E               ; B186
    LDA $0642                   ; B188
    JMP B17C_B194               ; B18B
B17C_B18E:
    JSR AnimateCursorFrame      ; B18E
    LDA $0650                   ; B191
B17C_B194:
    JSR DrawSpriteByIndex       ; B194
B17C_B197:
    RTS                         ; B197
AnimateCursorFrame:
; every 15 frames steps $0650 through $0B-$0D
    DEC $0651                   ; B198
    LDA $0651                   ; B19B
    BNE B17C_B1B8               ; B19E
    LDA #$0F                    ; B1A0
    STA $0651                   ; B1A2
    LDA $0650                   ; B1A5
    SEC                         ; B1A8
    SBC #$0D                    ; B1A9
    BCC B17C_B1B5               ; B1AB
    LDA #$0B                    ; B1AD
    STA $0650                   ; B1AF
    JMP B17C_B1B8               ; B1B2
B17C_B1B5:
    INC $0650                   ; B1B5
B17C_B1B8:
    RTS                         ; B1B8
DrawRouteSprite:
; DrawSpriteByIndex of sprite $0656 (7-10, set by the direction it last moved) at ($0658,$065A), which the code at $B499 moves 16 px per grid square along the connections in $0700
    LDA #$05                    ; B1B9
    STA Addr8000Bank            ; B1BB
    JSR MapRom8000              ; B1BD
    LDA $0658                   ; B1C0
    STA $AA                     ; B1C3
    LDA $065A                   ; B1C5
    STA $A8                     ; B1C8
    LDA #$00                    ; B1CA
    STA $AD                     ; B1CC
    LDA #$0C                    ; B1CE
    STA $B2                     ; B1D0
    LDA $0656                   ; B1D2
    JSR DrawSpriteByIndex       ; B1D5
    RTS                         ; B1D8
UpdateFieldScreen:
; with no placement pending ($0612): corner square, score and time digits, Reset/EXIT and piece-slot marks, piece counts; else DrawPieceAtCursorSquare
    LDA $0612                   ; B1D9
    BNE B17C_B223               ; B1DC
    JSR DrawCornerSquareOnce    ; B1DE
    JSR DrawScoreDigits         ; B1E1
    JSR DrawTimeDigits          ; B1E4
    JSR MarkResetButton         ; B1E7
    JSR UnmarkResetButton       ; B1EA
    JSR MarkExitButton          ; B1ED
    JSR UnmarkExitButton        ; B1F0
    JSR MarkPieceSlot0          ; B1F3
    JSR UnmarkPieceSlot0        ; B1F6
    JSR MarkPieceSlot1          ; B1F9
    JSR UnmarkPieceSlot1        ; B1FC
    JSR MarkPieceSlot2          ; B1FF
    JSR UnmarkPieceSlot2        ; B202
    JSR MarkPieceSlot3          ; B205
    JSR UnmarkPieceSlot3        ; B208
    JSR MarkPieceSlot4          ; B20B
    JSR UnmarkPieceSlot4        ; B20E
    JSR MarkPieceSlot5          ; B211
    JSR UnmarkPieceSlot5        ; B214
    JSR MarkPieceSlot6          ; B217
    JSR UnmarkPieceSlot6        ; B21A
    JSR RedrawPieceCounts       ; B21D
    JMP B17C_B226               ; B220
B17C_B223:
    JSR DrawPieceAtCursorSquare ; B223
B17C_B226:
    RTS                         ; B226
MarkResetButton:
; when $060A is set and differs from $060C: queues block A001 (6 x 2 tiles) at A049, $060C = 1
    LDA $060A                   ; B227
    EOR $060C                   ; B22A
    BEQ B17C_B258               ; B22D
    LDA $060A                   ; B22F
    BEQ B17C_B258               ; B232
    LDA B17C_A001               ; B234
    STA $04                     ; B237
    LDA B17C_A002               ; B239
    STA $05                     ; B23C
    LDA B17C_A049               ; B23E
    STA $02                     ; B241
    LDA B17C_A04A               ; B243
    STA $03                     ; B246
    LDA #$06                    ; B248
    STA $06                     ; B24A
    LDA #$02                    ; B24C
    STA $07                     ; B24E
    JSR QueueScreenBlock        ; B250
    LDA #$01                    ; B253
    STA $060C                   ; B255
B17C_B258:
    RTS                         ; B258
UnmarkResetButton:
; when $060A differs from $060C: queues block A003 at A049, $060C = 0
    LDA $060A                   ; B259
    EOR $060C                   ; B25C
    BEQ B17C_B285               ; B25F
    LDA B17C_A003               ; B261
    STA $04                     ; B264
    LDA B17C_A004               ; B266
    STA $05                     ; B269
    LDA B17C_A049               ; B26B
    STA $02                     ; B26E
    LDA B17C_A04A               ; B270
    STA $03                     ; B273
    LDA #$06                    ; B275
    STA $06                     ; B277
    LDA #$02                    ; B279
    STA $07                     ; B27B
    JSR QueueScreenBlock        ; B27D
    LDA #$00                    ; B280
    STA $060C                   ; B282
B17C_B285:
    RTS                         ; B285
MarkExitButton:
; same for $060B/$060D with block A005 at A04C
    LDA $060B                   ; B286
    EOR $060D                   ; B289
    BEQ B17C_B2B7               ; B28C
    LDA $060B                   ; B28E
    BEQ B17C_B2B7               ; B291
    LDA B17C_A005               ; B293
    STA $04                     ; B296
    LDA B17C_A006               ; B298
    STA $05                     ; B29B
    LDA B17C_A04C               ; B29D
    STA $02                     ; B2A0
    LDA B17C_A04D               ; B2A2
    STA $03                     ; B2A5
    LDA #$06                    ; B2A7
    STA $06                     ; B2A9
    LDA #$02                    ; B2AB
    STA $07                     ; B2AD
    JSR QueueScreenBlock        ; B2AF
    LDA #$01                    ; B2B2
    STA $060D                   ; B2B4
B17C_B2B7:
    RTS                         ; B2B7
UnmarkExitButton:
; block A007 at A04C, $060D = 0
    LDA $060B                   ; B2B8
    EOR $060D                   ; B2BB
    BEQ B17C_B2E4               ; B2BE
    LDA B17C_A007               ; B2C0
    STA $04                     ; B2C3
    LDA B17C_A008               ; B2C5
    STA $05                     ; B2C8
    LDA B17C_A04C               ; B2CA
    STA $02                     ; B2CD
    LDA B17C_A04D               ; B2CF
    STA $03                     ; B2D2
    LDA #$06                    ; B2D4
    STA $06                     ; B2D6
    LDA #$02                    ; B2D8
    STA $07                     ; B2DA
    JSR QueueScreenBlock        ; B2DC
    LDA #$00                    ; B2DF
    STA $060D                   ; B2E1
B17C_B2E4:
    RTS                         ; B2E4
CheckCursorOnResetExit:
; cursor X $16-$3F: Y $84-$97 sets $060A (Reset), Y $A4-$B7 sets $060B (EXIT)
    LDA #$00                    ; B2E5
    STA $060A                   ; B2E7
    STA $060B                   ; B2EA
    LDA $0644                   ; B2ED
    SEC                         ; B2F0
    SBC #$40                    ; B2F1
    BCS B17C_B312               ; B2F3
    LDA $0644                   ; B2F5
    SEC                         ; B2F8
    SBC #$16                    ; B2F9
    BCC B17C_B312               ; B2FB
    LDA $0646                   ; B2FD
    SEC                         ; B300
    SBC #$84                    ; B301
    BCC B17C_B312               ; B303
    LDA $0646                   ; B305
    SEC                         ; B308
    SBC #$98                    ; B309
    BCS B17C_B312               ; B30B
    LDA #$01                    ; B30D
    STA $060A                   ; B30F
B17C_B312:
    LDA $0644                   ; B312
    SEC                         ; B315
    SBC #$40                    ; B316
    BCS B17C_B337               ; B318
    LDA $0644                   ; B31A
    SEC                         ; B31D
    SBC #$16                    ; B31E
    BCC B17C_B337               ; B320
    LDA $0646                   ; B322
    SEC                         ; B325
    SBC #$A4                    ; B326
    BCC B17C_B337               ; B328
    LDA $0646                   ; B32A
    SEC                         ; B32D
    SBC #$B8                    ; B32E
    BCS B17C_B337               ; B330
    LDA #$01                    ; B332
    STA $060B                   ; B334
B17C_B337:
    RTS                         ; B337
ClearFieldGrid:
; zeroes $0701-$0762, then $0700 = $0763 = $EF
    LDX #$62                    ; B338
B17C_B33A:
    LDA #$00                    ; B33A
    STA $0700,X                 ; B33C
    DEX                         ; B33F
    TXA                         ; B340
    BNE B17C_B33A               ; B341
    LDA #$EF                    ; B343
    STA $0700                   ; B345
    STA $0763                   ; B348
    RTS                         ; B34B
CheckRoadConnected:
; when squares 1/$0A and $59/$62 hold road: follows the connection bits of the cells in $0700 from square 0; reaching square $63 sets $0614 = 1 and hides the cursor ($064F = 0)
    LDA $0614                   ; B34C
    BEQ B17C_B354               ; B34F
    JMP B17C_B44B               ; B351
B17C_B354:
    LDA $0701                   ; B354
    ORA $070A                   ; B357
    BNE B17C_B35F               ; B35A
    JMP B17C_B44B               ; B35C
B17C_B35F:
    LDA $0759                   ; B35F
    ORA $0762                   ; B362
    BNE B17C_B36A               ; B365
    JMP B17C_B44B               ; B367
B17C_B36A:
    LDA #$00                    ; B36A
    STA $0765                   ; B36C
    LDA #$05                    ; B36F
    STA $0766                   ; B371
B17C_B374:
    JSR SplitTensAndUnits       ; B374
    LDA $0767                   ; B377
    CMP #$09                    ; B37A
    BEQ B17C_B39E               ; B37C
    LDA $0766                   ; B37E
    AND #$01                    ; B381
    BEQ B17C_B39E               ; B383
    LDX $0765                   ; B385
    INX                         ; B388
    LDA $0700,X                 ; B389
    AND #$02                    ; B38C
    BEQ B17C_B39E               ; B38E
    LDA $0700,X                 ; B390
    AND #$FD                    ; B393
    STA $0766                   ; B395
    INC $0765                   ; B398
    JMP B17C_B42D               ; B39B
B17C_B39E:
    LDA $0767                   ; B39E
    CMP #$00                    ; B3A1
    BEQ B17C_B3C5               ; B3A3
    LDA $0766                   ; B3A5
    AND #$02                    ; B3A8
    BEQ B17C_B3C5               ; B3AA
    LDX $0765                   ; B3AC
    DEX                         ; B3AF
    LDA $0700,X                 ; B3B0
    AND #$01                    ; B3B3
    BEQ B17C_B3C5               ; B3B5
    LDA $0700,X                 ; B3B7
    AND #$FE                    ; B3BA
    STA $0766                   ; B3BC
    DEC $0765                   ; B3BF
    JMP B17C_B42D               ; B3C2
B17C_B3C5:
    LDA $0768                   ; B3C5
    CMP #$09                    ; B3C8
    BEQ B17C_B3F5               ; B3CA
    LDA $0766                   ; B3CC
    AND #$04                    ; B3CF
    BEQ B17C_B3F5               ; B3D1
    LDA $0765                   ; B3D3
    CLC                         ; B3D6
    ADC #$0A                    ; B3D7
    TAX                         ; B3D9
    LDA $0700,X                 ; B3DA
    AND #$08                    ; B3DD
    BEQ B17C_B3F5               ; B3DF
    LDA $0700,X                 ; B3E1
    AND #$F7                    ; B3E4
    STA $0766                   ; B3E6
    LDA $0765                   ; B3E9
    CLC                         ; B3EC
    ADC #$0A                    ; B3ED
    STA $0765                   ; B3EF
    JMP B17C_B42D               ; B3F2
B17C_B3F5:
    LDA $0768                   ; B3F5
    CMP #$00                    ; B3F8
    BEQ B17C_B425               ; B3FA
    LDA $0766                   ; B3FC
    AND #$08                    ; B3FF
    BEQ B17C_B425               ; B401
    LDA $0765                   ; B403
    SEC                         ; B406
    SBC #$0A                    ; B407
    TAX                         ; B409
    LDA $0700,X                 ; B40A
    AND #$04                    ; B40D
    BEQ B17C_B425               ; B40F
    LDA $0700,X                 ; B411
    AND #$FB                    ; B414
    STA $0766                   ; B416
    LDA $0765                   ; B419
    SEC                         ; B41C
    SBC #$0A                    ; B41D
    STA $0765                   ; B41F
    JMP B17C_B42D               ; B422
B17C_B425:
    LDA #$00                    ; B425
    STA $0614                   ; B427
    JMP B17C_B44B               ; B42A
B17C_B42D:
    LDA $0765                   ; B42D
    CMP #$63                    ; B430
    BEQ B17C_B437               ; B432
    JMP B17C_B374               ; B434
B17C_B437:
    LDA #$01                    ; B437
    STA $0614                   ; B439
    LDA #$00                    ; B43C
    STA $0765                   ; B43E
    LDA #$05                    ; B441
    STA $0766                   ; B443
    LDA #$00                    ; B446
    STA $064F                   ; B448
B17C_B44B:
    RTS                         ; B44B
SplitTensAndUnits:
; $0765 -> tens $0768, units $0767
    LDA #$00                    ; B44C
    STA $0767                   ; B44E
    LDA #$00                    ; B451
    STA $0768                   ; B453
    LDA $0765                   ; B456
    STA $0606                   ; B459
B17C_B45C:
    LDA $0606                   ; B45C
    SEC                         ; B45F
    SBC #$0A                    ; B460
    BCC B17C_B46D               ; B462
    STA $0606                   ; B464
    INC $0768                   ; B467
    JMP B17C_B45C               ; B46A
B17C_B46D:
    LDA $0606                   ; B46D
    STA $0767                   ; B470
    RTS                         ; B473
MoveVanAlongRoad:
; when $0614: every 7 frames moves the van sprite $0658/$065A one square along the road (frame $0656 by direction); at square $63 Add5000ToScore, AdvanceLevel and StartLevelPlay
    LDA $0614                   ; B474
    BNE B17C_B486               ; B477
    JMP B17C_B5B8               ; B479
    .byte $A9,$00,$8D,$65,$07,$A9,$05,$8D,$66,$07
B17C_B486:
    LDA $0616                   ; B486
    BEQ B17C_B491               ; B489
    DEC $0616                   ; B48B
    JMP B17C_B5B8               ; B48E
B17C_B491:
    LDA #$06                    ; B491
    STA $0616                   ; B493
    JSR SplitTensAndUnits       ; B496
    LDA $0767                   ; B499
    CMP #$09                    ; B49C
    BEQ B17C_B4CE               ; B49E
    LDA $0766                   ; B4A0
    AND #$01                    ; B4A3
    BEQ B17C_B4CE               ; B4A5
    LDX $0765                   ; B4A7
    INX                         ; B4AA
    LDA $0700,X                 ; B4AB
    AND #$02                    ; B4AE
    BEQ B17C_B4CE               ; B4B0
    LDA $0700,X                 ; B4B2
    AND #$FD                    ; B4B5
    STA $0766                   ; B4B7
    INC $0765                   ; B4BA
    LDA #$07                    ; B4BD
    STA $0656                   ; B4BF
    LDA $0658                   ; B4C2
    CLC                         ; B4C5
    ADC #$10                    ; B4C6
    STA $0658                   ; B4C8
    JMP B17C_B582               ; B4CB
B17C_B4CE:
    LDA $0767                   ; B4CE
    CMP #$00                    ; B4D1
    BEQ B17C_B503               ; B4D3
    LDA $0766                   ; B4D5
    AND #$02                    ; B4D8
    BEQ B17C_B503               ; B4DA
    LDX $0765                   ; B4DC
    DEX                         ; B4DF
    LDA $0700,X                 ; B4E0
    AND #$01                    ; B4E3
    BEQ B17C_B503               ; B4E5
    LDA $0700,X                 ; B4E7
    AND #$FE                    ; B4EA
    STA $0766                   ; B4EC
    DEC $0765                   ; B4EF
    LDA #$08                    ; B4F2
    STA $0656                   ; B4F4
    LDA $0658                   ; B4F7
    SEC                         ; B4FA
    SBC #$10                    ; B4FB
    STA $0658                   ; B4FD
    JMP B17C_B582               ; B500
B17C_B503:
    .byte $AD
; data region $2F9504-$2F9581 (code): bank 17C $B504-$B582: reached from the target of BEQ $B4D3
    .byte $68,$07,$C9,$09,$F0,$37,$AD,$66,$07,$29,$04,$F0,$30,$AD,$65,$07
    .byte $18,$69,$0A,$AA,$BD,$00,$07,$29,$08,$F0,$22,$BD,$00,$07,$29,$F7
    .byte $8D,$66,$07,$AD,$65,$07,$18,$69,$0A,$8D,$65,$07,$A9,$09,$8D,$56
    .byte $06,$AD,$5A,$06,$18,$69,$10,$8D,$5A,$06,$4C,$82,$B5,$AD,$68,$07
    .byte $C9,$00,$F0,$37,$AD,$66,$07,$29,$08,$F0,$30,$AD,$65,$07,$38,$E9
    .byte $0A,$AA,$BD,$00,$07,$29,$04,$F0,$22,$BD,$00,$07,$29,$FB,$8D,$66
    .byte $07,$AD,$65,$07,$38,$E9,$0A,$8D,$65,$07,$A9,$0A,$8D,$56,$06,$AD
    .byte $5A,$06,$38,$E9,$10,$8D,$5A,$06,$4C,$82,$B5,$4C,$B8,$B5
B17C_B582:
    LDA $0765                   ; B582
    CMP #$63                    ; B585
    BEQ B17C_B58C               ; B587
    JMP B17C_B5B8               ; B589
B17C_B58C:
    JSR Add5000ToScore          ; B58C
    LDA #$01                    ; B58F
    STA $061A                   ; B591
    JSR AdvanceLevel            ; B594
    LDA #$00                    ; B597
    STA $0617                   ; B599
    LDA #$01                    ; B59C
    STA $061A                   ; B59E
    LDA #$00                    ; B5A1
    STA $061B                   ; B5A3
    LDA #$01                    ; B5A6
    STA $061F                   ; B5A8
    LDA #$62                    ; B5AB
    STA $061C                   ; B5AD
    LDA #$01                    ; B5B0
    STA $061D                   ; B5B2
    JMP StartLevelPlay          ; B5B5
B17C_B5B8:
    RTS                         ; B5B8
RedrawFieldPieces:
; unless $0617: redraws grid squares $061D to $061C from their cell codes (DrawPlacedPiece or the $E0/$F0 blocks), WaitNMI every second square
    LDA $0617                   ; B5B9
    BEQ B17C_B5C1               ; B5BC
    JMP B17C_B6A6               ; B5BE
B17C_B5C1:
    LDA #$00                    ; B5C1
    STA $0638                   ; B5C3
    LDA $061D                   ; B5C6
    STA $0765                   ; B5C9
B17C_B5CC:
    LDA $0765                   ; B5CC
    TAX                         ; B5CF
    LDA $0700,X                 ; B5D0
    STA $0618                   ; B5D3
    LDA $0618                   ; B5D6
    CMP #$09                    ; B5D9
    BNE B17C_B5E5               ; B5DB
    LDA #$00                    ; B5DD
    STA $0642                   ; B5DF
    JMP B17C_B67A               ; B5E2
B17C_B5E5:
    LDA $0618                   ; B5E5
    CMP #$05                    ; B5E8
    BNE B17C_B5F4               ; B5EA
    LDA #$01                    ; B5EC
    STA $0642                   ; B5EE
    JMP B17C_B67A               ; B5F1
B17C_B5F4:
    LDA $0618                   ; B5F4
    CMP #$0A                    ; B5F7
    BNE B17C_B603               ; B5F9
    LDA #$02                    ; B5FB
    STA $0642                   ; B5FD
    JMP B17C_B67A               ; B600
B17C_B603:
    LDA $0618                   ; B603
    CMP #$06                    ; B606
    BNE B17C_B612               ; B608
    LDA #$03                    ; B60A
    STA $0642                   ; B60C
    JMP B17C_B67A               ; B60F
B17C_B612:
    LDA $0618                   ; B612
    CMP #$03                    ; B615
    BNE B17C_B621               ; B617
    LDA #$04                    ; B619
    STA $0642                   ; B61B
    JMP B17C_B67A               ; B61E
B17C_B621:
    LDA $0618                   ; B621
    CMP #$0C                    ; B624
    BNE B17C_B630               ; B626
    LDA #$05                    ; B628
    STA $0642                   ; B62A
    JMP B17C_B67A               ; B62D
B17C_B630:
    LDA $0618                   ; B630
    CMP #$00                    ; B633
    BNE B17C_B63F               ; B635
    LDA #$06                    ; B637
    STA $0642                   ; B639
    JMP B17C_B67A               ; B63C
B17C_B63F:
    LDA $0618                   ; B63F
    CMP #$E0                    ; B642
    BEQ B17C_B650               ; B644
    LDA $0618                   ; B646
    CMP #$F0                    ; B649
    BEQ B17C_B665               ; B64B
    JMP B17C_B680               ; B64D
B17C_B650:
    JSR SplitTensAndUnits       ; B650
    LDA B17C_A046               ; B653
    STA $0635                   ; B656
    LDA B17C_A047               ; B659
    STA $0636                   ; B65C
    JSR DrawGridSquare          ; B65F
    JMP B17C_B680               ; B662
B17C_B665:
    JSR SplitTensAndUnits       ; B665
    LDA B17C_A043               ; B668
    STA $0635                   ; B66B
    LDA B17C_A044               ; B66E
    STA $0636                   ; B671
    JSR DrawGridSquare          ; B674
    JMP B17C_B680               ; B677
B17C_B67A:
    JSR SplitTensAndUnits       ; B67A
    JSR DrawPlacedPiece         ; B67D
B17C_B680:
    LDA $0765                   ; B680
    CMP $061C                   ; B683
    BEQ B17C_B6A6               ; B686
    INC $0765                   ; B688
    INC $0638                   ; B68B
    LDA $0638                   ; B68E
    CMP #$02                    ; B691
    BCC B17C_B6A3               ; B693
    LDA #$00                    ; B695
    STA $0638                   ; B697
    LDA NMIFlag                 ; B69A
    AND #$7F                    ; B69C
    STA NMIFlag                 ; B69E
    JSR WaitNMI                 ; B6A0
B17C_B6A3:
    JMP B17C_B5CC               ; B6A3
B17C_B6A6:
    RTS                         ; B6A6
    .byte $AD,$68,$A0,$8D,$02,$06,$AD,$69,$A0,$8D,$01,$06,$20,$4C,$B4,$AD
    .byte $67,$07,$0A,$0A,$18,$6D,$01,$06,$8D,$01,$06,$AD,$02,$06,$69,$00
    .byte $8D,$02,$06,$A9,$00,$8D,$04,$06,$AD,$68,$07,$8D,$03,$06,$18,$2E
    .byte $03,$06,$2E,$04,$06,$2E,$03,$06,$2E,$04,$06,$2E,$03,$06,$2E,$04
    .byte $06,$2E,$03,$06,$2E,$04,$06,$2E,$03,$06,$2E,$04,$06,$2E,$03,$06
    .byte $2E,$04,$06,$2E,$03,$06,$2E,$04,$06,$AD,$01,$06,$18,$6D,$03,$06
    .byte $8D,$01,$06,$AD,$02,$06,$6D,$04,$06,$8D,$02,$06,$60
BlinkPauseSprite:
; only while $0623 is set: blinks sprite $0E at X $88, Y $70 every 10 frames
    LDA $0623                   ; B714
    BEQ B17C_B74F               ; B717
    DEC $0624                   ; B719
    LDA $0624                   ; B71C
    BNE B17C_B72E               ; B71F
    LDA #$0A                    ; B721
    STA $0624                   ; B723
    LDA $0625                   ; B726
    EOR #$01                    ; B729
    STA $0625                   ; B72B
B17C_B72E:
    LDA $0625                   ; B72E
    BNE B17C_B74F               ; B731
    LDA #$05                    ; B733
    STA Addr8000Bank            ; B735
    JSR MapRom8000              ; B737
    LDA #$88                    ; B73A
    STA $AA                     ; B73C
    LDA #$70                    ; B73E
    STA $A8                     ; B740
    LDA #$00                    ; B742
    STA $AD                     ; B744
    LDA #$0C                    ; B746
    STA $B2                     ; B748
    LDA #$0E                    ; B74A
    JSR DrawSpriteByIndex       ; B74C
B17C_B74F:
    RTS                         ; B74F
    .byte $20,$B5,$E1,$A5,$34,$29,$20,$F0,$08,$AD,$23,$06,$49,$01,$8D,$23
    .byte $06,$60
MarkPieceSlot0:
; when $0674: queues piece image A009 at bar position A065, $0673 = 1
    LDA $0674                   ; B762
    BEQ B17C_B78B               ; B765
    LDA B17C_A009               ; B767
    STA $04                     ; B76A
    LDA B17C_A00A               ; B76C
    STA $05                     ; B76F
    LDA B17C_A065               ; B771
    STA $02                     ; B774
    LDA B17C_A066               ; B776
    STA $03                     ; B779
    LDA #$02                    ; B77B
    STA $06                     ; B77D
    LDA #$02                    ; B77F
    STA $07                     ; B781
    JSR QueueScreenBlock        ; B783
    LDA #$01                    ; B786
    STA $0673                   ; B788
B17C_B78B:
    RTS                         ; B78B
UnmarkPieceSlot0:
; when $0674 differs from $0673: image A019, $0673 = 0
    LDA $0674                   ; B78C
    EOR $0673                   ; B78F
    BEQ B17C_B7B8               ; B792
    LDA B17C_A019               ; B794
    STA $04                     ; B797
    LDA B17C_A01A               ; B799
    STA $05                     ; B79C
    LDA B17C_A065               ; B79E
    STA $02                     ; B7A1
    LDA B17C_A066               ; B7A3
    STA $03                     ; B7A6
    LDA #$02                    ; B7A8
    STA $06                     ; B7AA
    LDA #$02                    ; B7AC
    STA $07                     ; B7AE
    JSR QueueScreenBlock        ; B7B0
    LDA #$00                    ; B7B3
    STA $0673                   ; B7B5
B17C_B7B8:
    RTS                         ; B7B8
MarkPieceSlot1:
; $0676/$0675, image A00B at A065 + 4
    LDA $0676                   ; B7B9
    BEQ B17C_B7E5               ; B7BC
    LDA B17C_A00B               ; B7BE
    STA $04                     ; B7C1
    LDA B17C_A00C               ; B7C3
    STA $05                     ; B7C6
    LDA B17C_A065               ; B7C8
    CLC                         ; B7CB
    ADC #$04                    ; B7CC
    STA $02                     ; B7CE
    LDA B17C_A066               ; B7D0
    STA $03                     ; B7D3
    LDA #$02                    ; B7D5
    STA $06                     ; B7D7
    LDA #$02                    ; B7D9
    STA $07                     ; B7DB
    JSR QueueScreenBlock        ; B7DD
    LDA #$01                    ; B7E0
    STA $0675                   ; B7E2
B17C_B7E5:
    RTS                         ; B7E5
UnmarkPieceSlot1:
; image A01B at A065 + 4
    LDA $0676                   ; B7E6
    EOR $0675                   ; B7E9
    BEQ B17C_B815               ; B7EC
    LDA B17C_A01B               ; B7EE
    STA $04                     ; B7F1
    LDA B17C_A01C               ; B7F3
    STA $05                     ; B7F6
    LDA B17C_A065               ; B7F8
    CLC                         ; B7FB
    ADC #$04                    ; B7FC
    STA $02                     ; B7FE
    LDA B17C_A066               ; B800
    STA $03                     ; B803
    LDA #$02                    ; B805
    STA $06                     ; B807
    LDA #$02                    ; B809
    STA $07                     ; B80B
    JSR QueueScreenBlock        ; B80D
    LDA #$00                    ; B810
    STA $0675                   ; B812
B17C_B815:
    RTS                         ; B815
MarkPieceSlot2:
; $0678/$0677, image A00D at A065 + 8
    LDA $0678                   ; B816
    BEQ B17C_B842               ; B819
    LDA B17C_A00D               ; B81B
    STA $04                     ; B81E
    LDA B17C_A00E               ; B820
    STA $05                     ; B823
    LDA B17C_A065               ; B825
    CLC                         ; B828
    ADC #$08                    ; B829
    STA $02                     ; B82B
    LDA B17C_A066               ; B82D
    STA $03                     ; B830
    LDA #$02                    ; B832
    STA $06                     ; B834
    LDA #$02                    ; B836
    STA $07                     ; B838
    JSR QueueScreenBlock        ; B83A
    LDA #$01                    ; B83D
    STA $0677                   ; B83F
B17C_B842:
    RTS                         ; B842
UnmarkPieceSlot2:
; image A01D at A065 + 8
    LDA $0678                   ; B843
    EOR $0677                   ; B846
    BEQ B17C_B872               ; B849
    LDA B17C_A01D               ; B84B
    STA $04                     ; B84E
    LDA B17C_A01E               ; B850
    STA $05                     ; B853
    LDA B17C_A065               ; B855
    CLC                         ; B858
    ADC #$08                    ; B859
    STA $02                     ; B85B
    LDA B17C_A066               ; B85D
    STA $03                     ; B860
    LDA #$02                    ; B862
    STA $06                     ; B864
    LDA #$02                    ; B866
    STA $07                     ; B868
    JSR QueueScreenBlock        ; B86A
    LDA #$00                    ; B86D
    STA $0677                   ; B86F
B17C_B872:
    RTS                         ; B872
MarkPieceSlot3:
; $067A/$0679, image A00F at A065 + 12
    LDA $067A                   ; B873
    BEQ B17C_B89F               ; B876
    LDA B17C_A00F               ; B878
    STA $04                     ; B87B
    LDA B17C_A010               ; B87D
    STA $05                     ; B880
    LDA B17C_A065               ; B882
    CLC                         ; B885
    ADC #$0C                    ; B886
    STA $02                     ; B888
    LDA B17C_A066               ; B88A
    STA $03                     ; B88D
    LDA #$02                    ; B88F
    STA $06                     ; B891
    LDA #$02                    ; B893
    STA $07                     ; B895
    JSR QueueScreenBlock        ; B897
    LDA #$01                    ; B89A
    STA $0679                   ; B89C
B17C_B89F:
    RTS                         ; B89F
UnmarkPieceSlot3:
; image A01F
    LDA $067A                   ; B8A0
    EOR $0679                   ; B8A3
    BEQ B17C_B8CF               ; B8A6
    LDA B17C_A01F               ; B8A8
    STA $04                     ; B8AB
    LDA B17C_A020               ; B8AD
    STA $05                     ; B8B0
    LDA B17C_A065               ; B8B2
    CLC                         ; B8B5
    ADC #$0C                    ; B8B6
    STA $02                     ; B8B8
    LDA B17C_A066               ; B8BA
    STA $03                     ; B8BD
    LDA #$02                    ; B8BF
    STA $06                     ; B8C1
    LDA #$02                    ; B8C3
    STA $07                     ; B8C5
    JSR QueueScreenBlock        ; B8C7
    LDA #$00                    ; B8CA
    STA $0679                   ; B8CC
B17C_B8CF:
    RTS                         ; B8CF
MarkPieceSlot4:
; $067C/$067B, image A011 at A065 + 16
    LDA $067C                   ; B8D0
    BEQ B17C_B8FC               ; B8D3
    LDA B17C_A011               ; B8D5
    STA $04                     ; B8D8
    LDA B17C_A012               ; B8DA
    STA $05                     ; B8DD
    LDA B17C_A065               ; B8DF
    CLC                         ; B8E2
    ADC #$10                    ; B8E3
    STA $02                     ; B8E5
    LDA B17C_A066               ; B8E7
    STA $03                     ; B8EA
    LDA #$02                    ; B8EC
    STA $06                     ; B8EE
    LDA #$02                    ; B8F0
    STA $07                     ; B8F2
    JSR QueueScreenBlock        ; B8F4
    LDA #$01                    ; B8F7
    STA $067B                   ; B8F9
B17C_B8FC:
    RTS                         ; B8FC
UnmarkPieceSlot4:
; image A021
    LDA $067C                   ; B8FD
    EOR $067B                   ; B900
    BEQ B17C_B92C               ; B903
    LDA B17C_A021               ; B905
    STA $04                     ; B908
    LDA B17C_A022               ; B90A
    STA $05                     ; B90D
    LDA B17C_A065               ; B90F
    CLC                         ; B912
    ADC #$10                    ; B913
    STA $02                     ; B915
    LDA B17C_A066               ; B917
    STA $03                     ; B91A
    LDA #$02                    ; B91C
    STA $06                     ; B91E
    LDA #$02                    ; B920
    STA $07                     ; B922
    JSR QueueScreenBlock        ; B924
    LDA #$00                    ; B927
    STA $067B                   ; B929
B17C_B92C:
    RTS                         ; B92C
MarkPieceSlot5:
; $067E/$067D, image A013 at A065 + 20
    LDA $067E                   ; B92D
    BEQ B17C_B959               ; B930
    LDA B17C_A013               ; B932
    STA $04                     ; B935
    LDA B17C_A014               ; B937
    STA $05                     ; B93A
    LDA B17C_A065               ; B93C
    CLC                         ; B93F
    ADC #$14                    ; B940
    STA $02                     ; B942
    LDA B17C_A066               ; B944
    STA $03                     ; B947
    LDA #$02                    ; B949
    STA $06                     ; B94B
    LDA #$02                    ; B94D
    STA $07                     ; B94F
    JSR QueueScreenBlock        ; B951
    LDA #$01                    ; B954
    STA $067D                   ; B956
B17C_B959:
    RTS                         ; B959
UnmarkPieceSlot5:
; image A023
    LDA $067E                   ; B95A
    EOR $067D                   ; B95D
    BEQ B17C_B989               ; B960
    LDA B17C_A023               ; B962
    STA $04                     ; B965
    LDA B17C_A024               ; B967
    STA $05                     ; B96A
    LDA B17C_A065               ; B96C
    CLC                         ; B96F
    ADC #$14                    ; B970
    STA $02                     ; B972
    LDA B17C_A066               ; B974
    STA $03                     ; B977
    LDA #$02                    ; B979
    STA $06                     ; B97B
    LDA #$02                    ; B97D
    STA $07                     ; B97F
    JSR QueueScreenBlock        ; B981
    LDA #$00                    ; B984
    STA $067D                   ; B986
B17C_B989:
    RTS                         ; B989
MarkPieceSlot6:
; $0680/$067F, image A017 at A065 + 24
    LDA $0680                   ; B98A
    BEQ B17C_B9B6               ; B98D
    LDA B17C_A017               ; B98F
    STA $04                     ; B992
    LDA B17C_A018               ; B994
    STA $05                     ; B997
    LDA B17C_A065               ; B999
    CLC                         ; B99C
    ADC #$18                    ; B99D
    STA $02                     ; B99F
    LDA B17C_A066               ; B9A1
    STA $03                     ; B9A4
    LDA #$02                    ; B9A6
    STA $06                     ; B9A8
    LDA #$02                    ; B9AA
    STA $07                     ; B9AC
    JSR QueueScreenBlock        ; B9AE
    LDA #$01                    ; B9B1
    STA $067F                   ; B9B3
B17C_B9B6:
    RTS                         ; B9B6
UnmarkPieceSlot6:
; image A025
    LDA $0680                   ; B9B7
    EOR $067F                   ; B9BA
    BEQ B17C_B9E6               ; B9BD
    LDA B17C_A025               ; B9BF
    STA $04                     ; B9C2
    LDA B17C_A026               ; B9C4
    STA $05                     ; B9C7
    LDA B17C_A065               ; B9C9
    CLC                         ; B9CC
    ADC #$18                    ; B9CD
    STA $02                     ; B9CF
    LDA B17C_A066               ; B9D1
    STA $03                     ; B9D4
    LDA #$02                    ; B9D6
    STA $06                     ; B9D8
    LDA #$02                    ; B9DA
    STA $07                     ; B9DC
    JSR QueueScreenBlock        ; B9DE
    LDA #$00                    ; B9E1
    STA $067F                   ; B9E3
B17C_B9E6:
    RTS                         ; B9E6
RunDemoScript:
; demo step $0630 (0-$1F): target ($062B,$062C) of the step for RunDemoMove
    LDA $0630                   ; B9E7
    BNE B17C_B9EF               ; B9EA
    JMP B17C_BB28               ; B9EC
B17C_B9EF:
    LDA $0630                   ; B9EF
    CMP #$01                    ; B9F2
    BNE B17C_B9F9               ; B9F4
    JMP B17C_BB38               ; B9F6
B17C_B9F9:
    LDA $0630                   ; B9F9
    CMP #$02                    ; B9FC
    BNE B17C_BA03               ; B9FE
    JMP B17C_BB48               ; BA00
B17C_BA03:
    LDA $0630                   ; BA03
    CMP #$03                    ; BA06
    BNE B17C_BA0D               ; BA08
    JMP B17C_BB58               ; BA0A
B17C_BA0D:
    LDA $0630                   ; BA0D
    CMP #$04                    ; BA10
    BNE B17C_BA17               ; BA12
    JMP B17C_BB68               ; BA14
B17C_BA17:
    LDA $0630                   ; BA17
    CMP #$05                    ; BA1A
    BNE B17C_BA21               ; BA1C
    JMP B17C_BB78               ; BA1E
B17C_BA21:
    LDA $0630                   ; BA21
    CMP #$06                    ; BA24
    BNE B17C_BA2B               ; BA26
    JMP B17C_BB88               ; BA28
B17C_BA2B:
    LDA $0630                   ; BA2B
    CMP #$07                    ; BA2E
    BNE B17C_BA35               ; BA30
    JMP B17C_BB98               ; BA32
B17C_BA35:
    LDA $0630                   ; BA35
    CMP #$08                    ; BA38
    BNE B17C_BA3F               ; BA3A
    JMP B17C_BBA8               ; BA3C
B17C_BA3F:
    LDA $0630                   ; BA3F
    CMP #$09                    ; BA42
    BNE B17C_BA49               ; BA44
    JMP B17C_BBB8               ; BA46
B17C_BA49:
    LDA $0630                   ; BA49
    CMP #$0A                    ; BA4C
    BNE B17C_BA53               ; BA4E
    JMP B17C_BBC8               ; BA50
B17C_BA53:
    LDA $0630                   ; BA53
    CMP #$0B                    ; BA56
    BNE B17C_BA5D               ; BA58
    JMP B17C_BBD8               ; BA5A
B17C_BA5D:
    LDA $0630                   ; BA5D
    CMP #$0C                    ; BA60
    BNE B17C_BA67               ; BA62
    JMP B17C_BBE8               ; BA64
B17C_BA67:
    LDA $0630                   ; BA67
    CMP #$0D                    ; BA6A
    BNE B17C_BA71               ; BA6C
    JMP B17C_BBF8               ; BA6E
B17C_BA71:
    LDA $0630                   ; BA71
    CMP #$0E                    ; BA74
    BNE B17C_BA7B               ; BA76
    JMP B17C_BC08               ; BA78
B17C_BA7B:
    LDA $0630                   ; BA7B
    CMP #$0F                    ; BA7E
    BNE B17C_BA85               ; BA80
    JMP B17C_BC18               ; BA82
B17C_BA85:
    LDA $0630                   ; BA85
    CMP #$10                    ; BA88
    BNE B17C_BA8F               ; BA8A
    JMP B17C_BC28               ; BA8C
B17C_BA8F:
    LDA $0630                   ; BA8F
    CMP #$11                    ; BA92
    BNE B17C_BA99               ; BA94
    JMP B17C_BC38               ; BA96
B17C_BA99:
    LDA $0630                   ; BA99
    CMP #$12                    ; BA9C
    BNE B17C_BAA3               ; BA9E
    JMP B17C_BC48               ; BAA0
B17C_BAA3:
    LDA $0630                   ; BAA3
    CMP #$13                    ; BAA6
    BNE B17C_BAAD               ; BAA8
    JMP B17C_BC58               ; BAAA
B17C_BAAD:
    LDA $0630                   ; BAAD
    CMP #$14                    ; BAB0
    BNE B17C_BAB7               ; BAB2
    JMP B17C_BC68               ; BAB4
B17C_BAB7:
    LDA $0630                   ; BAB7
    CMP #$15                    ; BABA
    BNE B17C_BAC1               ; BABC
    JMP B17C_BC78               ; BABE
B17C_BAC1:
    LDA $0630                   ; BAC1
    CMP #$16                    ; BAC4
    BNE B17C_BACB               ; BAC6
    JMP B17C_BC88               ; BAC8
B17C_BACB:
    LDA $0630                   ; BACB
    CMP #$17                    ; BACE
    BNE B17C_BAD5               ; BAD0
    JMP B17C_BC98               ; BAD2
B17C_BAD5:
    LDA $0630                   ; BAD5
    CMP #$18                    ; BAD8
    BNE B17C_BADF               ; BADA
    JMP B17C_BCA8               ; BADC
B17C_BADF:
    LDA $0630                   ; BADF
    CMP #$19                    ; BAE2
    BNE B17C_BAE9               ; BAE4
    JMP B17C_BCB8               ; BAE6
B17C_BAE9:
    LDA $0630                   ; BAE9
    CMP #$1A                    ; BAEC
    BNE B17C_BAF3               ; BAEE
    JMP B17C_BCC8               ; BAF0
B17C_BAF3:
    LDA $0630                   ; BAF3
    CMP #$1B                    ; BAF6
    BNE B17C_BAFD               ; BAF8
    JMP B17C_BCD8               ; BAFA
B17C_BAFD:
    LDA $0630                   ; BAFD
    CMP #$1C                    ; BB00
    BNE B17C_BB07               ; BB02
    JMP B17C_BCE8               ; BB04
B17C_BB07:
    LDA $0630                   ; BB07
    CMP #$1D                    ; BB0A
    BNE B17C_BB11               ; BB0C
    JMP B17C_BCE9               ; BB0E
B17C_BB11:
    LDA $0630                   ; BB11
    CMP #$1E                    ; BB14
    BNE B17C_BB1B               ; BB16
    JMP B17C_BCEA               ; BB18
B17C_BB1B:
    LDA $0630                   ; BB1B
    CMP #$1F                    ; BB1E
    BNE B17C_BB25               ; BB20
    JMP B17C_BCEB               ; BB22
B17C_BB25:
    JMP B17C_BCEC               ; BB25
B17C_BB28:
    LDA #$B8                    ; BB28
    STA $062B                   ; BB2A
    LDA #$D0                    ; BB2D
    STA $062C                   ; BB2F
    JSR RunDemoMove             ; BB32
    JMP B17C_BCEC               ; BB35
B17C_BB38:
    LDA #$53                    ; BB38
    STA $062B                   ; BB3A
    LDA #$28                    ; BB3D
    STA $062C                   ; BB3F
    JSR RunDemoMove             ; BB42
    JMP B17C_BCEC               ; BB45
B17C_BB48:
    LDA #$53                    ; BB48
    STA $062B                   ; BB4A
    LDA #$45                    ; BB4D
    STA $062C                   ; BB4F
    JSR RunDemoMove             ; BB52
    JMP B17C_BCEC               ; BB55
B17C_BB58:
    LDA #$53                    ; BB58
    STA $062B                   ; BB5A
    LDA #$55                    ; BB5D
    STA $062C                   ; BB5F
    JSR RunDemoMove             ; BB62
    JMP B17C_BCEC               ; BB65
B17C_BB68:
    LDA #$53                    ; BB68
    STA $062B                   ; BB6A
    LDA #$65                    ; BB6D
    STA $062C                   ; BB6F
    JSR RunDemoMove             ; BB72
    JMP B17C_BCEC               ; BB75
B17C_BB78:
    LDA #$53                    ; BB78
    STA $062B                   ; BB7A
    LDA #$75                    ; BB7D
    STA $062C                   ; BB7F
    JSR RunDemoMove             ; BB82
    JMP B17C_BCEC               ; BB85
B17C_BB88:
    LDA #$53                    ; BB88
    STA $062B                   ; BB8A
    LDA #$85                    ; BB8D
    STA $062C                   ; BB8F
    JSR RunDemoMove             ; BB92
    JMP B17C_BCEC               ; BB95
B17C_BB98:
    LDA #$53                    ; BB98
    STA $062B                   ; BB9A
    LDA #$95                    ; BB9D
    STA $062C                   ; BB9F
    JSR RunDemoMove             ; BBA2
    JMP B17C_BCEC               ; BBA5
B17C_BBA8:
    LDA #$53                    ; BBA8
    STA $062B                   ; BBAA
    LDA #$A5                    ; BBAD
    STA $062C                   ; BBAF
    JSR RunDemoMove             ; BBB2
    JMP B17C_BCEC               ; BBB5
B17C_BBB8:
    LDA #$D8                    ; BBB8
    STA $062B                   ; BBBA
    LDA #$D0                    ; BBBD
    STA $062C                   ; BBBF
    JSR RunDemoMove             ; BBC2
    JMP B17C_BCEC               ; BBC5
B17C_BBC8:
    LDA #$90                    ; BBC8
    STA $062B                   ; BBCA
    LDA #$9C                    ; BBCD
    STA $062C                   ; BBCF
    JSR RunDemoMove             ; BBD2
    JMP B17C_BCEC               ; BBD5
B17C_BBD8:
    LDA #$A8                    ; BBD8
    STA $062B                   ; BBDA
    LDA #$7C                    ; BBDD
    STA $062C                   ; BBDF
    JSR RunDemoMove             ; BBE2
    JMP B17C_BCEC               ; BBE5
B17C_BBE8:
    LDA #$15                    ; BBE8
    STA $062B                   ; BBEA
    LDA #$D0                    ; BBED
    STA $062C                   ; BBEF
    JSR RunDemoMove             ; BBF2
    JMP B17C_BCEC               ; BBF5
B17C_BBF8:
    LDA #$90                    ; BBF8
    STA $062B                   ; BBFA
    LDA #$9C                    ; BBFD
    STA $062C                   ; BBFF
    JSR RunDemoMove             ; BC02
    JMP B17C_BCEC               ; BC05
B17C_BC08:
    LDA #$B0                    ; BC08
    STA $062B                   ; BC0A
    LDA #$60                    ; BC0D
    STA $062C                   ; BC0F
    JSR RunDemoMove             ; BC12
    JMP B17C_BCEC               ; BC15
B17C_BC18:
    LDA #$B0                    ; BC18
    STA $062B                   ; BC1A
    LDA #$60                    ; BC1D
    STA $062C                   ; BC1F
    JSR RunDemoMove             ; BC22
    JMP B17C_BCEC               ; BC25
B17C_BC28:
    LDA #$B0                    ; BC28
    STA $062B                   ; BC2A
    LDA #$60                    ; BC2D
    STA $062C                   ; BC2F
    JSR RunDemoMove             ; BC32
    JMP B17C_BCEC               ; BC35
B17C_BC38:
    LDA #$15                    ; BC38
    STA $062B                   ; BC3A
    LDA #$D0                    ; BC3D
    STA $062C                   ; BC3F
    JSR RunDemoMove             ; BC42
    JMP B17C_BCEC               ; BC45
B17C_BC48:
    LDA #$58                    ; BC48
    STA $062B                   ; BC4A
    LDA #$A8                    ; BC4D
    STA $062C                   ; BC4F
    JSR RunDemoMove             ; BC52
    JMP B17C_BCEC               ; BC55
B17C_BC58:
    LDA #$98                    ; BC58
    STA $062B                   ; BC5A
    LDA #$D0                    ; BC5D
    STA $062C                   ; BC5F
    JSR RunDemoMove             ; BC62
    JMP B17C_BCEC               ; BC65
B17C_BC68:
    LDA #$68                    ; BC68
    STA $062B                   ; BC6A
    LDA #$A8                    ; BC6D
    STA $062C                   ; BC6F
    JSR RunDemoMove             ; BC72
    JMP B17C_BCEC               ; BC75
B17C_BC78:
    LDA #$78                    ; BC78
    STA $062B                   ; BC7A
    LDA #$A8                    ; BC7D
    STA $062C                   ; BC7F
    JSR RunDemoMove             ; BC82
    JMP B17C_BCEC               ; BC85
B17C_BC88:
    LDA #$90                    ; BC88
    STA $062B                   ; BC8A
    LDA #$A8                    ; BC8D
    STA $062C                   ; BC8F
    JSR RunDemoMove             ; BC92
    JMP B17C_BCEC               ; BC95
B17C_BC98:
    LDA #$A0                    ; BC98
    STA $062B                   ; BC9A
    LDA #$A8                    ; BC9D
    STA $062C                   ; BC9F
    JSR RunDemoMove             ; BCA2
    JMP B17C_BCEC               ; BCA5
B17C_BCA8:
    LDA #$B0                    ; BCA8
    STA $062B                   ; BCAA
    LDA #$A8                    ; BCAD
    STA $062C                   ; BCAF
    JSR RunDemoMove             ; BCB2
    JMP B17C_BCEC               ; BCB5
B17C_BCB8:
    LDA #$C0                    ; BCB8
    STA $062B                   ; BCBA
    LDA #$A8                    ; BCBD
    STA $062C                   ; BCBF
    JSR RunDemoMove             ; BCC2
    JMP B17C_BCEC               ; BCC5
B17C_BCC8:
    LDA #$D0                    ; BCC8
    STA $062B                   ; BCCA
    LDA #$A8                    ; BCCD
    STA $062C                   ; BCCF
    JSR RunDemoMove             ; BCD2
    JMP B17C_BCEC               ; BCD5
B17C_BCD8:
    LDA #$26                    ; BCD8
    STA $062B                   ; BCDA
    LDA #$AA                    ; BCDD
    STA $062C                   ; BCDF
    JSR RunDemoMove             ; BCE2
    JMP B17C_BCEC               ; BCE5
B17C_BCE8:
    NOP                         ; BCE8
B17C_BCE9:
    NOP                         ; BCE9
B17C_BCEA:
    NOP                         ; BCEA
B17C_BCEB:
    NOP                         ; BCEB
B17C_BCEC:
    RTS                         ; BCEC
RunDemoMove:
; demo step: cursor ($0644,$0646) toward target ($062B,$062C); once there, counts $0631 down from $0632, then HandleAButton and the next step $0630 + 1
    LDA $0644                   ; BCED
    STA $0629                   ; BCF0
    LDA $0646                   ; BCF3
    STA $062A                   ; BCF6
    LDA #$00                    ; BCF9
    STA $062D                   ; BCFB
    JSR MoveCursorTowardTarget  ; BCFE
    LDA $062D                   ; BD01
    BNE B17C_BD09               ; BD04
    JMP B17C_BD25               ; BD06
B17C_BD09:
    DEC $0631                   ; BD09
    LDA $0631                   ; BD0C
    BEQ B17C_BD14               ; BD0F
    JMP B17C_BD25               ; BD11
B17C_BD14:
    LDA $0632                   ; BD14
    STA $0631                   ; BD17
    JSR HandleAButton           ; BD1A
    INC $0630                   ; BD1D
    LDA #$00                    ; BD20
    STA $062D                   ; BD22
B17C_BD25:
    RTS                         ; BD25
CountDemoTimer:
; 16-bit $0627/$0628 + 1; at $2000 frames $0626 = 1 (the title then starts the demonstration)
    LDA $0627                   ; BD26
    CLC                         ; BD29
    ADC #$01                    ; BD2A
    STA $0627                   ; BD2C
    LDA $0628                   ; BD2F
    ADC #$00                    ; BD32
    STA $0628                   ; BD34
    LDA $0628                   ; BD37
    CMP #$20                    ; BD3A
    BCC B17C_BD43               ; BD3C
    LDA #$01                    ; BD3E
    STA $0626                   ; BD40
B17C_BD43:
    RTS                         ; BD43
DrawGridSquare:
; queues the 2 x 2 tile block ($0635) at grid column $0767, row $0768 (base A068, $40 per row, 2 per column)
    LDA $0635                   ; BD44
    STA $04                     ; BD47
    LDA $0636                   ; BD49
    STA $05                     ; BD4C
    LDA B17C_A068               ; BD4E
    STA $02                     ; BD51
    LDA B17C_A069               ; BD53
    STA $03                     ; BD56
    LDY $0768                   ; BD58
    TYA                         ; BD5B
    BEQ B17C_BD6D               ; BD5C
B17C_BD5E:
    DEY                         ; BD5E
    LDA $02                     ; BD5F
    CLC                         ; BD61
    ADC #$40                    ; BD62
    STA $02                     ; BD64
    BCC B17C_BD6A               ; BD66
    INC $03                     ; BD68
B17C_BD6A:
    TYA                         ; BD6A
    BNE B17C_BD5E               ; BD6B
B17C_BD6D:
    ASL $0767                   ; BD6D
    LDA $02                     ; BD70
    CLC                         ; BD72
    ADC $0767                   ; BD73
    STA $02                     ; BD76
    BCC B17C_BD7C               ; BD78
    INC $03                     ; BD7A
B17C_BD7C:
    LDA $02                     ; BD7C
    STA $0633                   ; BD7E
    LDA $03                     ; BD81
    STA $0634                   ; BD83
    LDA #$02                    ; BD86
    STA $06                     ; BD88
    LDA #$02                    ; BD8A
    STA $07                     ; BD8C
    JSR QueueScreenBlock        ; BD8E
    RTS                         ; BD91
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
