; Bulls-eye -- bank $1A9, file $352000-$353FFF, CPU $A000-$BFFF
; code 2757 bytes, CPU data 326, graphics 0, untouched 5156
.segment "BANK_1A9"

    .byte $02,$13,$A0,$7F,$A0,$F6,$A0,$E5,$A1,$FF,$A1,$50,$A2,$6C,$A2,$CA
    .byte $A2,$0A,$A3,$15,$A0,$17,$A0,$1B,$A0,$45,$A0,$24,$A0,$00,$01,$00
    .byte $00,$00,$00,$00
    LDA $056F                   ; A024
    BEQ B1A9_A044               ; A027
    LDA PadHeld                 ; A029
    AND #$80                    ; A02B
    BEQ B1A9_A044               ; A02D
    LDA #$00                    ; A02F
    STA $056F                   ; A031
    LDA #$01                    ; A034
    STA $0810,X                 ; A036
    LDA EVTConvert,X            ; A039
    AND #$8F                    ; A03C
    ORA #$A0                    ; A03E
    STA EVTConvert,X            ; A040
    RTS                         ; A043
B1A9_A044:
    RTS                         ; A044
    .byte $4E,$A0,$00,$01,$00,$00,$00,$00,$01
    LDA PadHeld                 ; A04E
    AND #$80                    ; A050
    BEQ B1A9_A058               ; A052
    JSR B1A9_A323               ; A054
    RTS                         ; A057
B1A9_A058:
    LDA #$10                    ; A058
    STA $0CDF                   ; A05A
    JSR B1A9_A3AC               ; A05D
    LDA EVTXPosiL,X             ; A060
    STA $0574                   ; A063
    LDA EVTYPosiL,X             ; A066
    STA $0575                   ; A069
    JSR B1A9_A7EB               ; A06C
    LDA #$00                    ; A06F
    STA $0810,X                 ; A071
    LDA EVTConvert,X            ; A074
    AND #$8F                    ; A077
    ORA #$A0                    ; A079
    STA EVTConvert,X            ; A07B
    RTS                         ; A07E
    .byte $81,$A0,$83,$A0,$85,$A0,$8E,$A0,$00,$01,$80,$00,$00,$00,$02
    LDA #$00                    ; A08E
    STA $0850,X                 ; A090
    STA $0573                   ; A093
    LDA EVTYPosiL,X             ; A096
    CMP #$B0                    ; A099
    BCS B1A9_A09E               ; A09B
    RTS                         ; A09D
B1A9_A09E:
    LDA #$13                    ; A09E
    STA $0CDF                   ; A0A0
    LDA #$01                    ; A0A3
    STA $0573                   ; A0A5
    LDA #$00                    ; A0A8
    STA $0674                   ; A0AA
    STA $0675                   ; A0AD
    STA $0676                   ; A0B0
    JSR B1A9_A46C               ; A0B3
    INC $0581                   ; A0B6
    LDA $0581                   ; A0B9
    CMP #$08                    ; A0BC
    BEQ B1A9_A0C3               ; A0BE
    JSR B1A9_ABA3               ; A0C0
B1A9_A0C3:
    LDA #$01                    ; A0C3
    STA $056F                   ; A0C5
    LDA #$00                    ; A0C8
    STA $066C                   ; A0CA
    STA $066D                   ; A0CD
    STA $066E                   ; A0D0
    STA $066F                   ; A0D3
    JSR B1A9_A394               ; A0D6
    LDA $0576                   ; A0D9
    BEQ B1A9_A0ED               ; A0DC
    LDA #$00                    ; A0DE
    STA $0576                   ; A0E0
    TXA                         ; A0E3
    PHA                         ; A0E4
    LDX $0577                   ; A0E5
    JSR ClearObject             ; A0E8
    PLA                         ; A0EB
    TAX                         ; A0EC
B1A9_A0ED:
    LDA #$00                    ; A0ED
    STA EVTYPosiL,X             ; A0EF
    STA $0850,X                 ; A0F2
    RTS                         ; A0F5
    .byte $F8,$A0,$FA,$A0,$FC,$A0,$11,$A1,$00,$01,$00,$00,$80,$03,$03
B1A9_A105:
    LDA #$00                    ; A105
    STA EVTXPosiL,X             ; A107
    STA $0880,X                 ; A10A
    JSR ClearObject             ; A10D
B1A9_A110:
    RTS                         ; A110
    LDA EVTXPosiL,X             ; A111
    CMP #$F8                    ; A114
    BCS B1A9_A105               ; A116
    LDA $0576                   ; A118
    BNE B1A9_A110               ; A11B
    LDA $5000                   ; A11D
    LDA $0578                   ; A120
    AND #$01                    ; A123
    BNE B1A9_A13F               ; A125
    LDA $0579                   ; A127
    BEQ B1A9_A13F               ; A12A
    EOR #$FF                    ; A12C
    CLC                         ; A12E
    ADC #$01                    ; A12F
    STA $0B40,X                 ; A131
    LDA #$FF                    ; A134
    STA $0B50,X                 ; A136
    STA $0B60,X                 ; A139
    JMP B1A9_A14E               ; A13C
B1A9_A13F:
    LDA $0579                   ; A13F
    LSR A                       ; A142
    STA $0B40,X                 ; A143
    LDA #$00                    ; A146
    STA $0B50,X                 ; A148
    STA $0B60,X                 ; A14B
B1A9_A14E:
    LDA EVTXPosiL,X             ; A14E
    CMP #$EC                    ; A151
    BCC B1A9_A110               ; A153
    CMP #$F0                    ; A155
    BCS B1A9_A110               ; A157
    LDA EVTYPosiL,X             ; A159
    SEC                         ; A15C
    SBC EVTYPosiL               ; A15D
    BPL B1A9_A165               ; A160
    CLC                         ; A162
    ADC #$14                    ; A163
B1A9_A165:
    CMP #$15                    ; A165
    BCS B1A9_A110               ; A167
    STA $057C                   ; A169
    LDA #$11                    ; A16C
    STA $0CDF                   ; A16E
    LDA EVTYPosiL,X             ; A171
    CMP EVTYPosiL               ; A174
    BMI B1A9_A182               ; A177
    LDA $057C                   ; A179
    CLC                         ; A17C
    ADC #$14                    ; A17D
    STA $057C                   ; A17F
B1A9_A182:
    LDA $057C                   ; A182
    STA $057A                   ; A185
    LDA $057A                   ; A188
    CLC                         ; A18B
    ADC #$A8                    ; A18C
    STA $0574                   ; A18E
    LDA #$38                    ; A191
    SEC                         ; A193
    SBC $057B                   ; A194
    STA $0575                   ; A197
    JSR B1A9_A847               ; A19A
    JSR B1A9_A404               ; A19D
    JSR B1A9_A484               ; A1A0
    LDA #$01                    ; A1A3
    STA $0576                   ; A1A5
    TXA                         ; A1A8
    STA $0577                   ; A1A9
    LDA #$00                    ; A1AC
    STA $0940,X                 ; A1AE
    STA $0950,X                 ; A1B1
    STA $0960,X                 ; A1B4
    STA $0B70,X                 ; A1B7
    STA $0B80,X                 ; A1BA
    STA $0B90,X                 ; A1BD
    STA $0910,X                 ; A1C0
    STA $0920,X                 ; A1C3
    STA $0930,X                 ; A1C6
    STA $0B40,X                 ; A1C9
    STA $0B50,X                 ; A1CC
    STA $0B60,X                 ; A1CF
    LDA $0910                   ; A1D2
    STA $0910,X                 ; A1D5
    LDA $0920                   ; A1D8
    STA $0920,X                 ; A1DB
    LDA $0930                   ; A1DE
    STA $0930,X                 ; A1E1
    RTS                         ; A1E4
    .byte $E7,$A1,$E9,$A1,$EB,$A1,$F5,$A1,$20,$02,$00,$00,$00,$00,$04,$FF
    LDA $0576                   ; A1F5
    BEQ B1A9_A1FB               ; A1F8
    RTS                         ; A1FA
B1A9_A1FB:
    JSR ClearObject             ; A1FB
    RTS                         ; A1FE
    .byte $01,$A2,$03,$A2,$07,$A2,$24,$A2,$16,$A2,$20,$07,$00,$00,$00,$00
    .byte $07,$FF,$07,$FF,$07,$FF,$08
    JSR LEC0A                   ; A216
    BNE B1A9_A223               ; A219
    LDA #$01                    ; A21B
    STA $057E                   ; A21D
    JSR ClearObject             ; A220
B1A9_A223:
    RTS                         ; A223
    .byte $2D,$A2,$80,$01,$00,$00,$00,$00,$09,$A5,$3F,$D0,$04,$20,$35,$E8
    .byte $60,$A9,$80,$9D,$90,$09,$A9,$40,$9D,$90,$08,$A9,$78,$9D,$A0,$08
    .byte $BD,$B0,$08,$C9,$FF,$F0,$04,$A9,$80,$85,$3F,$60,$52,$A2,$54,$A2
    .byte $56,$A2,$60,$A2,$20,$02,$00,$00,$00,$00,$05,$FF
    LDA $0581                   ; A260
    CMP #$08                    ; A263
    BEQ B1A9_A268               ; A265
    RTS                         ; A267
B1A9_A268:
    JSR ClearObject             ; A268
    RTS                         ; A26B
    .byte $6E,$A2,$70,$A2,$76,$A2,$92,$A2,$AE,$A2,$84,$A2,$10,$06,$00,$00
    .byte $00,$00,$0A,$0B,$0A,$0B,$0A,$0B,$20,$0A,$EC,$D0,$08,$A9,$01,$8D
    .byte $72,$05,$20,$35,$E8,$60,$A0,$A2,$10,$06,$00,$00,$00,$00,$0C,$0D
    .byte $0C,$0D,$0C,$0D
    JSR LEC0A                   ; A2A0
    BNE B1A9_A2AD               ; A2A3
    LDA #$01                    ; A2A5
    STA $0572                   ; A2A7
    JSR ClearObject             ; A2AA
B1A9_A2AD:
    RTS                         ; A2AD
    .byte $BC,$A2,$10,$06,$00,$00,$00,$00,$0E,$0F,$0E,$0F,$0E,$0F
    JSR LEC0A                   ; A2BC
    BNE B1A9_A2C9               ; A2BF
    LDA #$01                    ; A2C1
    STA $0572                   ; A2C3
    JSR ClearObject             ; A2C6
B1A9_A2C9:
    RTS                         ; A2C9
    .byte $CC,$A2,$CE,$A2,$D2,$A2,$EE,$A2,$E0,$A2,$20,$06,$00,$00,$00,$00
    .byte $10,$FF,$10,$FF,$10,$FF,$20,$0A,$EC,$D0,$08,$A9,$01,$8D,$82,$05
    .byte $20,$35,$E8,$60,$FC,$A2,$20,$06,$00,$00,$00,$00,$11,$FF,$11,$FF
    .byte $11,$FF
    JSR LEC0A                   ; A2FC
    BNE B1A9_A309               ; A2FF
    LDA #$01                    ; A301
    STA $0582                   ; A303
    JSR ClearObject             ; A306
B1A9_A309:
    RTS                         ; A309
    .byte $0C,$A3,$0E,$A3,$10,$A3,$19,$A3,$00,$01,$00,$00,$00,$00,$06,$AD
    .byte $73,$05,$D0,$01,$60,$20,$35,$E8,$60
B1A9_A323:
    LDA $066F                   ; A323
    BNE B1A9_A394               ; A326
    LDA $066E                   ; A328
    CMP #$09                    ; A32B
    BNE B1A9_A350               ; A32D
    LDA $066D                   ; A32F
    CMP #$08                    ; A332
    BNE B1A9_A350               ; A334
    LDA $066C                   ; A336
    CMP #$00                    ; A339
    BNE B1A9_A350               ; A33B
    LDA #$01                    ; A33D
    STA $066F                   ; A33F
    LDA #$00                    ; A342
    STA $066C                   ; A344
    STA $066D                   ; A347
    STA $066E                   ; A34A
    JMP B1A9_A394               ; A34D
B1A9_A350:
    LDA $066C                   ; A350
    CLC                         ; A353
    ADC #$08                    ; A354
    STA $066C                   ; A356
    LDA $066C                   ; A359
    CMP #$0A                    ; A35C
    BCC B1A9_A36C               ; A35E
    LDA $066C                   ; A360
    SEC                         ; A363
    SBC #$0A                    ; A364
    STA $066C                   ; A366
    INC $066D                   ; A369
B1A9_A36C:
    INC $066D                   ; A36C
    INC $066D                   ; A36F
    LDA $066D                   ; A372
    CMP #$0A                    ; A375
    BCC B1A9_A394               ; A377
    LDA $066D                   ; A379
    SEC                         ; A37C
    SBC #$0A                    ; A37D
    STA $066D                   ; A37F
    INC $066E                   ; A382
    LDA $066E                   ; A385
    CMP #$0A                    ; A388
    BCC B1A9_A394               ; A38A
    .byte $A9,$00,$8D,$6E,$06,$EE,$6F,$06
B1A9_A394:
    LDA #$06                    ; A394
    STA $01                     ; A396
    LDA #$6C                    ; A398
    STA $00                     ; A39A
    LDA #$A5                    ; A39C
    STA $05                     ; A39E
    LDA #$11                    ; A3A0
    STA $04                     ; A3A2
    LDA #$04                    ; A3A4
    STA $06                     ; A3A6
    JSR B1A9_AB50               ; A3A8
    RTS                         ; A3AB
B1A9_A3AC:
    LDA $066F                   ; A3AC
    STA $00                     ; A3AF
    LDA #$64                    ; A3B1
    STA $01                     ; A3B3
    JSR LE49A                   ; A3B5
    LDA $02                     ; A3B8
    STA $057B                   ; A3BA
    LDA $066E                   ; A3BD
    STA $00                     ; A3C0
    LDA #$0A                    ; A3C2
    STA $01                     ; A3C4
    JSR LE49A                   ; A3C6
    LDA $02                     ; A3C9
    CLC                         ; A3CB
    ADC $057B                   ; A3CC
    STA $057B                   ; A3CF
    LDA $057B                   ; A3D2
    CLC                         ; A3D5
    ADC $066D                   ; A3D6
    STA $057B                   ; A3D9
    STA $00                     ; A3DC
    LDA #$0A                    ; A3DE
    STA $01                     ; A3E0
    JSR LE49A                   ; A3E2
    LDA $02                     ; A3E5
    STA $00                     ; A3E7
    LDA $03                     ; A3E9
    STA $01                     ; A3EB
    LDA #$00                    ; A3ED
    STA $02                     ; A3EF
    STA $03                     ; A3F1
    LDA #$19                    ; A3F3
    STA $04                     ; A3F5
    LDA #$00                    ; A3F7
    STA $05                     ; A3F9
    JSR LE520                   ; A3FB
    LDA $00                     ; A3FE
    STA $057B                   ; A400
    RTS                         ; A403
B1A9_A404:
    LDA $057A                   ; A404
    SEC                         ; A407
    SBC #$14                    ; A408
    STA $057A                   ; A40A
    LDA $057A                   ; A40D
    BPL B1A9_A41A               ; A410
    EOR #$FF                    ; A412
    CLC                         ; A414
    ADC #$01                    ; A415
    STA $057A                   ; A417
B1A9_A41A:
    LDA $057B                   ; A41A
    SEC                         ; A41D
    SBC #$14                    ; A41E
    STA $057B                   ; A420
    LDA $057B                   ; A423
    BPL B1A9_A430               ; A426
    EOR #$FF                    ; A428
    CLC                         ; A42A
    ADC #$01                    ; A42B
    STA $057B                   ; A42D
B1A9_A430:
    LSR $057A                   ; A430
    LSR $057B                   ; A433
    LDA $057A                   ; A436
    CMP $057B                   ; A439
    BCS B1A9_A441               ; A43C
    LDA $057B                   ; A43E
B1A9_A441:
    STA $057C                   ; A441
    ASL A                       ; A444
    CLC                         ; A445
    ADC $057C                   ; A446
    TAY                         ; A449
    LDA B1A9_A4F2,Y             ; A44A
    STA $0674                   ; A44D
    LDA B1A9_A4F1,Y             ; A450
    STA $0675                   ; A453
    LDA B1A9_A4F0,Y             ; A456
    STA $0676                   ; A459
    TYA                         ; A45C
    BNE B1A9_A46C               ; A45D
    .byte $A9,$BC,$8D,$74,$05,$A9,$80,$8D,$75,$05,$20,$FE,$A8
B1A9_A46C:
    LDA #$06                    ; A46C
    STA $01                     ; A46E
    LDA #$74                    ; A470
    STA $00                     ; A472
    LDA #$A4                    ; A474
    STA $05                     ; A476
    LDA #$EA                    ; A478
    STA $04                     ; A47A
    LDA #$03                    ; A47C
    STA $06                     ; A47E
    JSR B1A9_AB50               ; A480
    RTS                         ; A483
B1A9_A484:
    LDY #$00                    ; A484
B1A9_A486:
    LDA $067D,Y                 ; A486
    CLC                         ; A489
    ADC $0674,Y                 ; A48A
    STA $067D,Y                 ; A48D
    CMP #$0A                    ; A490
    BCC B1A9_A4A5               ; A492
    SEC                         ; A494
    SBC #$0A                    ; A495
    STA $067D,Y                 ; A497
    INY                         ; A49A
    LDA $067D,Y                 ; A49B
    CLC                         ; A49E
    ADC #$01                    ; A49F
    STA $067D,Y                 ; A4A1
    DEY                         ; A4A4
B1A9_A4A5:
    INY                         ; A4A5
    CPY #$04                    ; A4A6
    BEQ B1A9_A4AD               ; A4A8
    JMP B1A9_A486               ; A4AA
B1A9_A4AD:
    LDA #$06                    ; A4AD
    STA $01                     ; A4AF
    LDA #$7D                    ; A4B1
    STA $00                     ; A4B3
    LDA $0580                   ; A4B5
    ASL A                       ; A4B8
    TAY                         ; A4B9
    LDA B1A9_A4CC,Y             ; A4BA
    STA $04                     ; A4BD
    LDA B1A9_A4CD,Y             ; A4BF
    STA $05                     ; A4C2
    LDA #$04                    ; A4C4
    STA $06                     ; A4C6
    JSR B1A9_AB50               ; A4C8
    RTS                         ; A4CB
B1A9_A4CC:
    .byte $D2
B1A9_A4CD:
    .byte $A4,$DA,$A4,$E2,$A4,$74,$06,$72,$06,$70,$06,$6E,$06,$B4,$06,$B2
    .byte $06,$B0,$06,$AE,$06,$F4,$06,$F2,$06,$F0,$06,$EE,$06,$F2,$04,$F0
    .byte $04,$EE,$04
B1A9_A4F0:
    .byte $06
B1A9_A4F1:
    .byte $00
B1A9_A4F2:
    .byte $00,$03,$05,$00,$03,$00,$00,$02,$05,$00,$02,$00,$00,$01,$05,$00
    .byte $01,$00,$00,$00,$05,$00,$00,$04,$00,$00,$03,$00,$00,$02,$00,$E2
    .byte $00,$E0,$00,$DC,$00,$DA,$00
    LDA StateMajor              ; A519
    AND #$0F                    ; A51B
    JSR JumpTableA              ; A51D
    .word B1A9_A536             ; A520
    .word B1A9_A57A             ; A522
    .word B1A9_A5BD             ; A524
    .word B1A9_A5EB             ; A526
    .word B1A9_A617             ; A528
    .word B1A9_A653             ; A52A
    .word B1A9_A6A7             ; A52C
    .word B1A9_A6B8             ; A52E
    .word B1A9_A6E6             ; A530
    .word B1A9_A70A             ; A532
    .word B1A9_A72D             ; A534
B1A9_A536:
    JSR ClearAllObjects         ; A536
    LDA #$88                    ; A539
    STA PPUCTRL_Shadow          ; A53B
    LDA PPUMASK_Shadow          ; A53D
    ORA #$1E                    ; A53F
    STA PPUMASK_Shadow          ; A541
    LDA #$40                    ; A543
    STA Reg2010_Shadow          ; A545
    LDA #$00                    ; A547
    STA $8C                     ; A549
    STA $8D                     ; A54B
    STA $8E                     ; A54D
    STA $8F                     ; A54F
    LDA #$00                    ; A551
    STA $55                     ; A553
    LDA #$00                    ; A555
    STA $58                     ; A557
    STA $59                     ; A559
    LDA #$00                    ; A55B
    STA $52                     ; A55D
    JSR LoadStage               ; A55F
    LDA #$00                    ; A562
    STA $057D                   ; A564
    STA $0585                   ; A567
    LDA #$03                    ; A56A
    STA $0578                   ; A56C
    LDA #$00                    ; A56F
    STA $0CDF                   ; A571
    LDA #$41                    ; A574
    JSR SetStateMajor           ; A576
    RTS                         ; A579
B1A9_A57A:
    INC $0585                   ; A57A
    LDA $0585                   ; A57D
    CMP #$01                    ; A580
    BEQ B1A9_A58C               ; A582
    CMP #$02                    ; A584
    BEQ B1A9_A590               ; A586
    CMP #$03                    ; A588
    BEQ B1A9_A594               ; A58A
B1A9_A58C:
    JSR B1A9_AC83               ; A58C
    RTS                         ; A58F
B1A9_A590:
    JSR B1A9_ABDB               ; A590
    RTS                         ; A593
B1A9_A594:
    LDA #$00                    ; A594
    STA $0580                   ; A596
    STA $0571                   ; A599
    LDA $057D                   ; A59C
    CMP #$07                    ; A59F
    BNE B1A9_A5AC               ; A5A1
    .byte $20,$B1,$AC,$A9,$4A,$20,$FE,$E1,$60
B1A9_A5AC:
    JSR B1A9_AB1D               ; A5AC
    LDA #$00                    ; A5AF
    STA $057F                   ; A5B1
    JSR B1A9_A8A3               ; A5B4
    LDA #$42                    ; A5B7
    JSR SetStateMajor           ; A5B9
    RTS                         ; A5BC
B1A9_A5BD:
    LDA $057E                   ; A5BD
    BEQ B1A9_A5EA               ; A5C0
    LDA #$00                    ; A5C2
    STA $057E                   ; A5C4
    LDA $057D                   ; A5C7
    PHA                         ; A5CA
    LDA #$07                    ; A5CB
    STA $057D                   ; A5CD
    JSR B1A9_AB1D               ; A5D0
    PLA                         ; A5D3
    STA $057D                   ; A5D4
    JSR B1A9_AABD               ; A5D7
    LDA #$00                    ; A5DA
    STA $056E                   ; A5DC
    STA $0579                   ; A5DF
    STA $0586                   ; A5E2
    LDA #$43                    ; A5E5
    JSR SetStateMajor           ; A5E7
B1A9_A5EA:
    RTS                         ; A5EA
B1A9_A5EB:
    INC $056E                   ; A5EB
    LDA $056E                   ; A5EE
    CMP #$06                    ; A5F1
    BNE B1A9_A602               ; A5F3
    LDA #$00                    ; A5F5
    STA $056E                   ; A5F7
    LDA #$01                    ; A5FA
    STA $0586                   ; A5FC
    JSR B1A9_AA6C               ; A5FF
B1A9_A602:
    LDA $0586                   ; A602
    BEQ B1A9_A60D               ; A605
    LDA PadHeld                 ; A607
    AND #$40                    ; A609
    BNE B1A9_A60E               ; A60B
B1A9_A60D:
    RTS                         ; A60D
B1A9_A60E:
    JSR B1A9_AD61               ; A60E
    LDA #$44                    ; A611
    JSR SetStateMajor           ; A613
    RTS                         ; A616
B1A9_A617:
    LDA #$00                    ; A617
    STA $0581                   ; A619
    STA $0572                   ; A61C
    STA $067D                   ; A61F
    STA $067E                   ; A622
    STA $067F                   ; A625
    STA $0680                   ; A628
    JSR B1A9_ABA3               ; A62B
    LDA #$01                    ; A62E
    STA $056F                   ; A630
    LDA $0580                   ; A633
    ASL A                       ; A636
    TAY                         ; A637
    LDA B1A9_AAF3,Y             ; A638
    STA $0574                   ; A63B
    LDA B1A9_AAF4,Y             ; A63E
    STA $0575                   ; A641
    JSR B1A9_A95A               ; A644
    JSR B1A9_A737               ; A647
    JSR B1A9_A791               ; A64A
    LDA #$45                    ; A64D
    JSR SetStateMajor           ; A64F
    RTS                         ; A652
B1A9_A653:
    JSR LE614                   ; A653
    LDA $0581                   ; A656
    CMP #$08                    ; A659
    BEQ B1A9_A65E               ; A65B
    RTS                         ; A65D
B1A9_A65E:
    JSR B1A9_ABFD               ; A65E
    LDA $0571                   ; A661
    BNE B1A9_A66C               ; A664
    LDA $0570                   ; A666
    STA $0571                   ; A669
B1A9_A66C:
    JSR ClearAllObjects         ; A66C
    LDA #$00                    ; A66F
    STA $057F                   ; A671
    LDA $0570                   ; A674
    BNE B1A9_A67E               ; A677
    LDA #$01                    ; A679
    STA $057F                   ; A67B
B1A9_A67E:
    INC $0580                   ; A67E
    LDA $0580                   ; A681
    CMP #$03                    ; A684
    BEQ B1A9_A694               ; A686
    JSR B1A9_A9B6               ; A688
    JSR B1A9_ABDB               ; A68B
    LDA #$46                    ; A68E
    JSR SetStateMajor           ; A690
    RTS                         ; A693
B1A9_A694:
    LDA $0571                   ; A694
    BNE B1A9_A69E               ; A697
    LDA #$02                    ; A699
    STA $057F                   ; A69B
B1A9_A69E:
    JSR B1A9_A9B6               ; A69E
    LDA #$47                    ; A6A1
    JSR SetStateMajor           ; A6A3
    RTS                         ; A6A6
B1A9_A6A7:
    LDA $0572                   ; A6A7
    BNE B1A9_A6AD               ; A6AA
    RTS                         ; A6AC
B1A9_A6AD:
    LDA #$00                    ; A6AD
    STA $0572                   ; A6AF
    LDA #$44                    ; A6B2
    JSR SetStateMajor           ; A6B4
    RTS                         ; A6B7
B1A9_A6B8:
    LDA $0572                   ; A6B8
    BNE B1A9_A6BE               ; A6BB
    RTS                         ; A6BD
B1A9_A6BE:
    LDA #$00                    ; A6BE
    STA $0572                   ; A6C0
    LDA #$00                    ; A6C3
    STA $057F                   ; A6C5
    LDA $0571                   ; A6C8
    BNE B1A9_A6D2               ; A6CB
    LDA #$01                    ; A6CD
    STA $057F                   ; A6CF
B1A9_A6D2:
    JSR B1A9_ACCD               ; A6D2
    JSR B1A9_AD1C               ; A6D5
    JSR B1A9_AC38               ; A6D8
    LDA #$00                    ; A6DB
    STA $0584                   ; A6DD
    LDA #$48                    ; A6E0
    JSR SetStateMajor           ; A6E2
    RTS                         ; A6E5
B1A9_A6E6:
    INC $0584                   ; A6E6
    LDA $0584                   ; A6E9
    CMP #$F0                    ; A6EC
    BEQ B1A9_A6F1               ; A6EE
    RTS                         ; A6F0
B1A9_A6F1:
    LDA $057D                   ; A6F1
    PHA                         ; A6F4
    LDA #$07                    ; A6F5
    STA $057D                   ; A6F7
    JSR B1A9_AB1D               ; A6FA
    PLA                         ; A6FD
    STA $057D                   ; A6FE
    JSR B1A9_AA11               ; A701
    LDA #$49                    ; A704
    JSR SetStateMajor           ; A706
    RTS                         ; A709
B1A9_A70A:
    LDA $0582                   ; A70A
    BNE B1A9_A710               ; A70D
    RTS                         ; A70F
B1A9_A710:
    LDA $0571                   ; A710
    BEQ B1A9_A729               ; A713
    .byte $EE,$7D,$05,$A9,$00,$8D,$82,$05,$8D,$71,$05,$8D,$85,$05,$A9,$41
    .byte $20,$FE,$E1,$60
B1A9_A729:
    JMP LE007                   ; A729
    .byte $60
B1A9_A72D:
    LDA PadPressed              ; A72D
    AND #$10                    ; A72F
    BNE B1A9_A734               ; A731
    RTS                         ; A733
B1A9_A734:
    JMP LE007                   ; A734
B1A9_A737:
    LDA #$00                    ; A737
    STA $0C02                   ; A739
    LDA #$0A                    ; A73C
    STA $0C10                   ; A73E
    LDA #$00                    ; A741
    STA $0C0A                   ; A743
    LDA #$00                    ; A746
    STA $0C03                   ; A748
    LDA #$20                    ; A74B
    STA $0C08                   ; A74D
    LDA #$60                    ; A750
    STA $0C06                   ; A752
    LDA #$00                    ; A755
    STA $0C09                   ; A757
    STA $0C07                   ; A75A
    LDA #$00                    ; A75D
    STA $0C04                   ; A75F
    LDA #$00                    ; A762
    STA $0C05                   ; A764
    LDA #$00                    ; A767
    STA $0C0B                   ; A769
    LDA #$FF                    ; A76C
    STA $0C0C                   ; A76E
    LDA #$00                    ; A771
    STA $0C0D                   ; A773
    LDA #$02                    ; A776
    STA $0C0E                   ; A778
    LDA #$06                    ; A77B
    STA $0C0F                   ; A77D
    LDA #$00                    ; A780
    STA $0C11                   ; A782
    LDA #$02                    ; A785
    STA $04                     ; A787
    LDA #$0C                    ; A789
    STA $05                     ; A78B
    JSR LEB38                   ; A78D
    RTS                         ; A790
B1A9_A791:
    LDA #$01                    ; A791
    STA $0C02                   ; A793
    LDA #$0A                    ; A796
    STA $0C10                   ; A798
    LDA #$01                    ; A79B
    STA $0C0A                   ; A79D
    LDA #$00                    ; A7A0
    STA $0C03                   ; A7A2
    LDA #$EC                    ; A7A5
    STA $0C08                   ; A7A7
    LDA #$00                    ; A7AA
    STA $0C06                   ; A7AC
    LDA #$00                    ; A7AF
    STA $0C09                   ; A7B1
    STA $0C07                   ; A7B4
    LDA #$00                    ; A7B7
    STA $0C04                   ; A7B9
    LDA #$00                    ; A7BC
    STA $0C05                   ; A7BE
    LDA #$00                    ; A7C1
    STA $0C0B                   ; A7C3
    LDA #$FF                    ; A7C6
    STA $0C0C                   ; A7C8
    LDA #$00                    ; A7CB
    STA $0C0D                   ; A7CD
    LDA #$02                    ; A7D0
    STA $0C0E                   ; A7D2
    LDA #$06                    ; A7D5
    STA $0C0F                   ; A7D7
    LDA #$00                    ; A7DA
    STA $0C11                   ; A7DC
    LDA #$02                    ; A7DF
    STA $04                     ; A7E1
    LDA #$0C                    ; A7E3
    STA $05                     ; A7E5
    JSR SpawnObjectSlot0        ; A7E7
    RTS                         ; A7EA
B1A9_A7EB:
    LDA #$02                    ; A7EB
    STA $0C02                   ; A7ED
    LDA #$0A                    ; A7F0
    STA $0C10                   ; A7F2
    LDA #$02                    ; A7F5
    STA $0C0A                   ; A7F7
    LDA #$00                    ; A7FA
    STA $0C03                   ; A7FC
    LDA $0575                   ; A7FF
    STA $0C06                   ; A802
    LDA $0574                   ; A805
    STA $0C08                   ; A808
    LDA #$00                    ; A80B
    STA $0C09                   ; A80D
    STA $0C07                   ; A810
    LDA #$00                    ; A813
    STA $0C04                   ; A815
    LDA #$00                    ; A818
    STA $0C05                   ; A81A
    LDA #$00                    ; A81D
    STA $0C0B                   ; A81F
    LDA #$FF                    ; A822
    STA $0C0C                   ; A824
    LDA #$00                    ; A827
    STA $0C0D                   ; A829
    LDA #$02                    ; A82C
    STA $0C0E                   ; A82E
    LDA #$06                    ; A831
    STA $0C0F                   ; A833
    LDA #$00                    ; A836
    STA $0C11                   ; A838
    LDA #$02                    ; A83B
    STA $04                     ; A83D
    LDA #$0C                    ; A83F
    STA $05                     ; A841
    JSR LEB38                   ; A843
    RTS                         ; A846
B1A9_A847:
    LDA #$03                    ; A847
    STA $0C02                   ; A849
    LDA #$0A                    ; A84C
    STA $0C10                   ; A84E
    LDA #$00                    ; A851
    STA $0C0A                   ; A853
    LDA #$00                    ; A856
    STA $0C03                   ; A858
    LDA $0575                   ; A85B
    STA $0C06                   ; A85E
    LDA $0574                   ; A861
    STA $0C08                   ; A864
    LDA #$00                    ; A867
    STA $0C09                   ; A869
    STA $0C07                   ; A86C
    LDA #$00                    ; A86F
    STA $0C04                   ; A871
    LDA #$00                    ; A874
    STA $0C05                   ; A876
    LDA #$00                    ; A879
    STA $0C0B                   ; A87B
    LDA #$FF                    ; A87E
    STA $0C0C                   ; A880
    LDA #$00                    ; A883
    STA $0C0D                   ; A885
    LDA #$02                    ; A888
    STA $0C0E                   ; A88A
    LDA #$06                    ; A88D
    STA $0C0F                   ; A88F
    LDA #$00                    ; A892
    STA $0C11                   ; A894
    LDA #$02                    ; A897
    STA $04                     ; A899
    LDA #$0C                    ; A89B
    STA $05                     ; A89D
    JSR LEB38                   ; A89F
    RTS                         ; A8A2
B1A9_A8A3:
    LDA #$04                    ; A8A3
    STA $0C02                   ; A8A5
    LDA #$2A                    ; A8A8
    STA $0C10                   ; A8AA
    LDA #$00                    ; A8AD
    STA $0C0A                   ; A8AF
    LDA $057F                   ; A8B2
    STA $0C03                   ; A8B5
    LDA #$60                    ; A8B8
    STA $0C06                   ; A8BA
    LDA #$7C                    ; A8BD
    STA $0C08                   ; A8BF
    LDA #$00                    ; A8C2
    STA $0C09                   ; A8C4
    STA $0C07                   ; A8C7
    LDA #$00                    ; A8CA
    STA $0C04                   ; A8CC
    LDA #$00                    ; A8CF
    STA $0C05                   ; A8D1
    LDA #$00                    ; A8D4
    STA $0C0B                   ; A8D6
    LDA #$FF                    ; A8D9
    STA $0C0C                   ; A8DB
    LDA #$00                    ; A8DE
    STA $0C0D                   ; A8E0
    LDA #$02                    ; A8E3
    STA $0C0E                   ; A8E5
    LDA #$06                    ; A8E8
    STA $0C0F                   ; A8EA
    LDA #$00                    ; A8ED
    STA $0C11                   ; A8EF
    LDA #$02                    ; A8F2
    STA $04                     ; A8F4
    LDA #$0C                    ; A8F6
    STA $05                     ; A8F8
    JSR LEB38                   ; A8FA
    RTS                         ; A8FD
    .byte $A9,$08,$8D,$02,$0C,$A9,$0A,$8D,$10,$0C,$A9,$00,$8D,$0A,$0C,$A9
    .byte $00,$8D,$03,$0C,$AD,$75,$05,$8D,$06,$0C,$AD,$74,$05,$8D,$08,$0C
    .byte $A9,$00,$8D,$09,$0C,$8D,$07,$0C,$A9,$00,$8D,$04,$0C,$A9,$00,$8D
    .byte $05,$0C,$A9,$00,$8D,$0B,$0C,$A9,$FF,$8D,$0C,$0C,$A9,$00,$8D,$0D
    .byte $0C,$A9,$02,$8D,$0E,$0C,$A9,$06,$8D,$0F,$0C,$A9,$00,$8D,$11,$0C
    .byte $A9,$02,$85,$04,$A9,$0C,$85,$05,$20,$38,$EB,$60
B1A9_A95A:
    LDA #$05                    ; A95A
    STA $0C02                   ; A95C
    LDA #$0A                    ; A95F
    STA $0C10                   ; A961
    LDA #$00                    ; A964
    STA $0C0A                   ; A966
    LDA #$00                    ; A969
    STA $0C03                   ; A96B
    LDA $0575                   ; A96E
    STA $0C06                   ; A971
    LDA $0574                   ; A974
    STA $0C08                   ; A977
    LDA #$00                    ; A97A
    STA $0C09                   ; A97C
    STA $0C07                   ; A97F
    LDA #$00                    ; A982
    STA $0C04                   ; A984
    LDA #$00                    ; A987
    STA $0C05                   ; A989
    LDA #$00                    ; A98C
    STA $0C0B                   ; A98E
    LDA #$FF                    ; A991
    STA $0C0C                   ; A993
    LDA #$00                    ; A996
    STA $0C0D                   ; A998
    LDA #$02                    ; A99B
    STA $0C0E                   ; A99D
    LDA #$06                    ; A9A0
    STA $0C0F                   ; A9A2
    LDA #$00                    ; A9A5
    STA $0C11                   ; A9A7
    LDA #$02                    ; A9AA
    STA $04                     ; A9AC
    LDA #$0C                    ; A9AE
    STA $05                     ; A9B0
    JSR LEB38                   ; A9B2
    RTS                         ; A9B5
B1A9_A9B6:
    LDA #$06                    ; A9B6
    STA $0C02                   ; A9B8
    LDA #$4A                    ; A9BB
    STA $0C10                   ; A9BD
    LDA #$00                    ; A9C0
    STA $0C0A                   ; A9C2
    LDA $057F                   ; A9C5
    STA $0C03                   ; A9C8
    LDA #$90                    ; A9CB
    STA $0C06                   ; A9CD
    LDA #$30                    ; A9D0
    STA $0C08                   ; A9D2
    LDA #$00                    ; A9D5
    STA $0C09                   ; A9D7
    STA $0C07                   ; A9DA
    LDA #$00                    ; A9DD
    STA $0C04                   ; A9DF
    LDA #$00                    ; A9E2
    STA $0C05                   ; A9E4
    LDA #$00                    ; A9E7
    STA $0C0B                   ; A9E9
    LDA #$FF                    ; A9EC
    STA $0C0C                   ; A9EE
    LDA #$00                    ; A9F1
    STA $0C0D                   ; A9F3
    LDA #$02                    ; A9F6
    STA $0C0E                   ; A9F8
    LDA #$06                    ; A9FB
    STA $0C0F                   ; A9FD
    LDA #$00                    ; AA00
    STA $0C11                   ; AA02
    LDA #$02                    ; AA05
    STA $04                     ; AA07
    LDA #$0C                    ; AA09
    STA $05                     ; AA0B
    JSR LEB38                   ; AA0D
    RTS                         ; AA10
B1A9_AA11:
    LDA #$07                    ; AA11
    STA $0C02                   ; AA13
    LDA #$6A                    ; AA16
    STA $0C10                   ; AA18
    LDA #$00                    ; AA1B
    STA $0C0A                   ; AA1D
    LDA $057F                   ; AA20
    STA $0C03                   ; AA23
    LDA #$60                    ; AA26
    STA $0C06                   ; AA28
    LDA #$80                    ; AA2B
    STA $0C08                   ; AA2D
    LDA #$00                    ; AA30
    STA $0C09                   ; AA32
    STA $0C07                   ; AA35
    LDA #$00                    ; AA38
    STA $0C04                   ; AA3A
    LDA #$00                    ; AA3D
    STA $0C05                   ; AA3F
    LDA #$00                    ; AA42
    STA $0C0B                   ; AA44
    LDA #$FF                    ; AA47
    STA $0C0C                   ; AA49
    LDA #$00                    ; AA4C
    STA $0C0D                   ; AA4E
    LDA #$02                    ; AA51
    STA $0C0E                   ; AA53
    LDA #$06                    ; AA56
    STA $0C0F                   ; AA58
    LDA #$00                    ; AA5B
    STA $0C11                   ; AA5D
    LDA #$02                    ; AA60
    STA $04                     ; AA62
    LDA #$0C                    ; AA64
    STA $05                     ; AA66
    JSR LEB38                   ; AA68
    RTS                         ; AA6B
B1A9_AA6C:
    LDA $0578                   ; AA6C
    EOR #$01                    ; AA6F
    STA $0578                   ; AA71
    INC $0579                   ; AA74
    LDA $0579                   ; AA77
    CMP #$08                    ; AA7A
    BCC B1A9_AA83               ; AA7C
    LDA #$00                    ; AA7E
    STA $0579                   ; AA80
B1A9_AA83:
    LDA $0578                   ; AA83
    ASL A                       ; AA86
    CLC                         ; AA87
    ADC #$40                    ; AA88
    STA $04                     ; AA8A
    LDA #$08                    ; AA8C
    STA $05                     ; AA8E
    LDA #$DC                    ; AA90
    STA $02                     ; AA92
    LDA #$04                    ; AA94
    STA $03                     ; AA96
    LDA #$01                    ; AA98
    STA $06                     ; AA9A
    STA $07                     ; AA9C
    JSR LCBF4                   ; AA9E
    LDA $0579                   ; AAA1
    ASL A                       ; AAA4
    STA $04                     ; AAA5
    LDA #$08                    ; AAA7
    STA $05                     ; AAA9
    LDA #$DE                    ; AAAB
    STA $02                     ; AAAD
    LDA #$04                    ; AAAF
    STA $03                     ; AAB1
    LDA #$01                    ; AAB3
    STA $06                     ; AAB5
    STA $07                     ; AAB7
    JSR LCBF4                   ; AAB9
    RTS                         ; AABC
B1A9_AABD:
    LDA $057D                   ; AABD
    ASL A                       ; AAC0
    ASL A                       ; AAC1
    TAY                         ; AAC2
    LDA B1A9_AAF9,Y             ; AAC3
    STA $0673                   ; AAC6
    LDA B1A9_AAFA,Y             ; AAC9
    STA $0672                   ; AACC
    LDA B1A9_AAFB,Y             ; AACF
    STA $0671                   ; AAD2
    LDA B1A9_AAFC,Y             ; AAD5
    STA $0670                   ; AAD8
    LDA #$06                    ; AADB
    STA $01                     ; AADD
    LDA #$70                    ; AADF
    STA $00                     ; AAE1
    LDA #$AB                    ; AAE3
    STA $05                     ; AAE5
    LDA #$15                    ; AAE7
    STA $04                     ; AAE9
    LDA #$04                    ; AAEB
    STA $06                     ; AAED
    JSR B1A9_AB50               ; AAEF
    RTS                         ; AAF2
B1A9_AAF3:
    .byte $E0
B1A9_AAF4:
    .byte $CC,$E0,$D4,$E0,$DC
B1A9_AAF9:
    .byte $01
B1A9_AAFA:
    .byte $02
B1A9_AAFB:
    .byte $00
B1A9_AAFC:
    .byte $00,$01,$05,$00,$00,$01,$08,$00,$00,$02,$01,$00,$00,$02,$04,$00
    .byte $00,$02,$07,$00,$00,$03,$00,$00,$00,$5E,$06,$5C,$06,$5A,$06,$58
    .byte $06
B1A9_AB1D:
    LDA $057D                   ; AB1D
    ASL A                       ; AB20
    TAY                         ; AB21
    LDA B1A9_AB41,Y             ; AB22
    STA $04                     ; AB25
    LDA B1A9_AB40,Y             ; AB27
    STA $05                     ; AB2A
    LDA #$DA                    ; AB2C
    STA $02                     ; AB2E
    LDA #$01                    ; AB30
    STA $03                     ; AB32
    LDA #$05                    ; AB34
    STA $06                     ; AB36
    LDA #$02                    ; AB38
    STA $07                     ; AB3A
    JSR LCBF4                   ; AB3C
    RTS                         ; AB3F
B1A9_AB40:
    .byte $08
B1A9_AB41:
    .byte $80,$09,$00,$09,$80,$0A,$00,$0A,$80,$0B,$00,$0B,$80,$0C,$00
B1A9_AB50:
    LDY #$00                    ; AB50
B1A9_AB52:
    LDA $05                     ; AB52
    PHA                         ; AB54
    LDA $04                     ; AB55
    PHA                         ; AB57
    LDA $06                     ; AB58
    PHA                         ; AB5A
    TYA                         ; AB5B
    PHA                         ; AB5C
    ASL A                       ; AB5D
    TAY                         ; AB5E
    LDA ($04),Y                 ; AB5F
    STA $02                     ; AB61
    INY                         ; AB63
    LDA ($04),Y                 ; AB64
    STA $03                     ; AB66
    PLA                         ; AB68
    TAY                         ; AB69
    LDA ($00),Y                 ; AB6A
    ASL A                       ; AB6C
    STA $04                     ; AB6D
    LDA #$08                    ; AB6F
    STA $05                     ; AB71
    LDA $0583                   ; AB73
    BEQ B1A9_AB7C               ; AB76
    LDA #$0E                    ; AB78
    STA $05                     ; AB7A
B1A9_AB7C:
    LDA #$01                    ; AB7C
    STA $06                     ; AB7E
    STA $07                     ; AB80
    LDA $01                     ; AB82
    PHA                         ; AB84
    LDA $00                     ; AB85
    PHA                         ; AB87
    JSR LCBF4                   ; AB88
    PLA                         ; AB8B
    STA $00                     ; AB8C
    PLA                         ; AB8E
    STA $01                     ; AB8F
    PLA                         ; AB91
    STA $06                     ; AB92
    PLA                         ; AB94
    STA $04                     ; AB95
    PLA                         ; AB97
    STA $05                     ; AB98
    INY                         ; AB9A
    CPY $06                     ; AB9B
    BEQ B1A9_ABA2               ; AB9D
    JMP B1A9_AB52               ; AB9F
B1A9_ABA2:
    RTS                         ; ABA2
B1A9_ABA3:
    LDA $0581                   ; ABA3
    AND #$01                    ; ABA6
    BEQ B1A9_ABB1               ; ABA8
    LDA #$42                    ; ABAA
    STA $04                     ; ABAC
    JMP B1A9_ABB5               ; ABAE
B1A9_ABB1:
    LDA #$40                    ; ABB1
    STA $04                     ; ABB3
B1A9_ABB5:
    LDA #$08                    ; ABB5
    STA $05                     ; ABB7
    LDA $0581                   ; ABB9
    LSR A                       ; ABBC
    ASL A                       ; ABBD
    TAY                         ; ABBE
    LDA B1A9_ABD3,Y             ; ABBF
    STA $03                     ; ABC2
    LDA B1A9_ABD4,Y             ; ABC4
    STA $02                     ; ABC7
    LDA #$01                    ; ABC9
    STA $06                     ; ABCB
    STA $07                     ; ABCD
    JSR LCBF4                   ; ABCF
    RTS                         ; ABD2
B1A9_ABD3:
    .byte $00
B1A9_ABD4:
    .byte $CA,$01,$0A,$01,$4A,$01,$8A
B1A9_ABDB:
    LDA #$80                    ; ABDB
    STA $04                     ; ABDD
    LDA #$0C                    ; ABDF
    STA $05                     ; ABE1
    LDA #$CA                    ; ABE3
    STA $02                     ; ABE5
    LDA #$00                    ; ABE7
    STA $03                     ; ABE9
    LDA #$01                    ; ABEB
    STA $06                     ; ABED
    LDA #$04                    ; ABEF
    STA $07                     ; ABF1
    JSR LCBF4                   ; ABF3
    RTS                         ; ABF6
B1A9_ABF7:
    .byte $81
B1A9_ABF8:
    .byte $06,$85,$06,$89,$06
B1A9_ABFD:
    LDA $0580                   ; ABFD
    ASL A                       ; AC00
    TAY                         ; AC01
    LDA B1A9_ABF7,Y             ; AC02
    STA $04                     ; AC05
    LDA B1A9_ABF8,Y             ; AC07
    STA $05                     ; AC0A
    LDY #$00                    ; AC0C
B1A9_AC0E:
    LDA $067D,Y                 ; AC0E
    STA ($04),Y                 ; AC11
    INY                         ; AC13
    CPY #$04                    ; AC14
    BEQ B1A9_AC1B               ; AC16
    JMP B1A9_AC0E               ; AC18
B1A9_AC1B:
    LDY #$04                    ; AC1B
B1A9_AC1D:
    DEY                         ; AC1D
    CPY #$FF                    ; AC1E
    BEQ B1A9_AC32               ; AC20
    LDA $0670,Y                 ; AC22
    CMP $067D,Y                 ; AC25
    BCC B1A9_AC32               ; AC28
    BEQ B1A9_AC1D               ; AC2A
    LDA #$00                    ; AC2C
    STA $0570                   ; AC2E
    RTS                         ; AC31
B1A9_AC32:
    LDA #$01                    ; AC32
    STA $0570                   ; AC34
    RTS                         ; AC37
B1A9_AC38:
    LDY #$00                    ; AC38
B1A9_AC3A:
    LDA $0678,Y                 ; AC3A
    CLC                         ; AC3D
    ADC $068D,Y                 ; AC3E
    STA $0678,Y                 ; AC41
    CMP #$0A                    ; AC44
    BCC B1A9_AC59               ; AC46
    .byte $38,$E9,$0A,$99,$78,$06,$C8,$B9,$78,$06,$18,$69,$01,$99,$78,$06
    .byte $88
B1A9_AC59:
    INY                         ; AC59
    CPY #$04                    ; AC5A
    BEQ B1A9_AC61               ; AC5C
    JMP B1A9_AC3A               ; AC5E
B1A9_AC61:
    LDA #$06                    ; AC61
    STA $01                     ; AC63
    LDA #$78                    ; AC65
    STA $00                     ; AC67
    LDA #$79                    ; AC69
    STA $04                     ; AC6B
    LDA #$AC                    ; AC6D
    STA $05                     ; AC6F
    LDA #$05                    ; AC71
    STA $06                     ; AC73
    JSR B1A9_AB50               ; AC75
    RTS                         ; AC78
    .byte $DE,$06,$DC,$06,$DA,$06,$D8,$06,$D6,$06
B1A9_AC83:
    LDA #$00                    ; AC83
    STA $0580                   ; AC85
    STA $0674                   ; AC88
    STA $0675                   ; AC8B
    STA $0676                   ; AC8E
    STA $067D                   ; AC91
    STA $067E                   ; AC94
    STA $067F                   ; AC97
    STA $0680                   ; AC9A
B1A9_AC9D:
    JSR B1A9_A4AD               ; AC9D
    INC $0580                   ; ACA0
    LDA $0580                   ; ACA3
    CMP #$03                    ; ACA6
    BEQ B1A9_ACAD               ; ACA8
    JMP B1A9_AC9D               ; ACAA
B1A9_ACAD:
    JSR B1A9_A46C               ; ACAD
    RTS                         ; ACB0
    .byte $A9,$80,$85,$04,$A9,$0D,$85,$05,$A9,$D4,$85,$02,$A9,$02,$85,$03
    .byte $A9,$0C,$85,$06,$A9,$02,$85,$07,$20,$F4,$CB,$60
B1A9_ACCD:
    LDY #$04                    ; ACCD
B1A9_ACCF:
    DEY                         ; ACCF
    CPY #$FF                    ; ACD0
    BEQ B1A9_ACE9               ; ACD2
    LDA $0681,Y                 ; ACD4
    CMP $0685,Y                 ; ACD7
    BCC B1A9_ACE9               ; ACDA
    BEQ B1A9_ACCF               ; ACDC
    LDA #$81                    ; ACDE
    STA $04                     ; ACE0
    LDA #$06                    ; ACE2
    STA $05                     ; ACE4
    JMP B1A9_ACF1               ; ACE6
B1A9_ACE9:
    LDA #$85                    ; ACE9
    STA $04                     ; ACEB
    LDA #$06                    ; ACED
    STA $05                     ; ACEF
B1A9_ACF1:
    LDY #$04                    ; ACF1
B1A9_ACF3:
    DEY                         ; ACF3
    CPY #$FF                    ; ACF4
    BEQ B1A9_AD04               ; ACF6
    LDA ($04),Y                 ; ACF8
    CMP $0689,Y                 ; ACFA
    BCC B1A9_AD04               ; ACFD
    BEQ B1A9_ACF3               ; ACFF
    JMP B1A9_AD0C               ; AD01
B1A9_AD04:
    LDA #$89                    ; AD04
    STA $04                     ; AD06
    LDA #$06                    ; AD08
    STA $05                     ; AD0A
B1A9_AD0C:
    LDY #$00                    ; AD0C
B1A9_AD0E:
    LDA ($04),Y                 ; AD0E
    STA $068D,Y                 ; AD10
    INY                         ; AD13
    CPY #$04                    ; AD14
    BEQ B1A9_AD1B               ; AD16
    JMP B1A9_AD0E               ; AD18
B1A9_AD1B:
    RTS                         ; AD1B
B1A9_AD1C:
    LDA #$40                    ; AD1C
    STA $04                     ; AD1E
    LDA #$0E                    ; AD20
    STA $05                     ; AD22
    LDA #$DA                    ; AD24
    STA $02                     ; AD26
    LDA #$01                    ; AD28
    STA $03                     ; AD2A
    LDA #$05                    ; AD2C
    STA $06                     ; AD2E
    LDA #$01                    ; AD30
    STA $07                     ; AD32
    JSR LCBF4                   ; AD34
    LDA #$06                    ; AD37
    STA $01                     ; AD39
    LDA #$8D                    ; AD3B
    STA $00                     ; AD3D
    LDA #$AD                    ; AD3F
    STA $05                     ; AD41
    LDA #$59                    ; AD43
    STA $04                     ; AD45
    LDA #$04                    ; AD47
    STA $06                     ; AD49
    LDA #$01                    ; AD4B
    STA $0583                   ; AD4D
    JSR B1A9_AB50               ; AD50
    LDA #$00                    ; AD53
    STA $0583                   ; AD55
    RTS                         ; AD58
    .byte $22,$02,$20,$02,$1E,$02,$1C,$02
B1A9_AD61:
    LDY #$00                    ; AD61
    TYA                         ; AD63
B1A9_AD64:
    STA $0681,Y                 ; AD64
    STA $0685,Y                 ; AD67
    STA $0689,Y                 ; AD6A
    STA $068D,Y                 ; AD6D
    INY                         ; AD70
    CPY #$04                    ; AD71
    BEQ B1A9_AD78               ; AD73
    JMP B1A9_AD64               ; AD75
B1A9_AD78:
    RTS                         ; AD78
    .incbin "baserom.bin", $352D79, $1287   ; 0% read by CPU
