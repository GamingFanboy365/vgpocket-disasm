; Pool Pro -- bank $10E, file $21C000-$21DFFF, CPU $C000-$DFFF
; code 3211 bytes, CPU data 1365, graphics 96, untouched 4624
.segment "BANK_10E"

    .byte $0E
LC001:
    .addr LC00D                 ; C001
    .addr LC099                 ; C003
    .addr LC125                 ; C005
    .addr LC1B1                 ; C007
    .addr LC23D                 ; C009
    .addr LC2C9                 ; C00B
LC00D:
    .byte $01,$12,$20,$0F,$00,$FF,$00,$00,$00,$00
    .addr LC019                 ; C017
LC019:
    .byte $0E,$00,$01,$00,$11,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $2D,$00,$10,$00,$38,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $04,$00,$15,$00,$09,$00,$1A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $36,$00,$08,$00,$18,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC099:
    .byte $01,$12,$20,$0F,$00,$FF,$08,$00,$02,$00
    .addr LC0A5                 ; C0A3
LC0A5:
    .byte $01,$00,$1C,$00,$0E,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $10,$00,$18,$00,$0C,$00,$08,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $28,$00,$38,$00,$3D,$00,$07,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC101:
    .byte $0E
LC102:
    .byte $00,$0E,$00,$06,$00,$16,$00,$29,$00,$0A,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00
LC125:
    .byte $00,$02,$10,$0F,$10,$12,$00,$00,$04,$00
    .addr LC131                 ; C12F
LC131:
    .byte $0E,$00,$2D,$00,$00,$00,$10,$00,$27,$00,$01,$00,$27,$00,$01,$00
    .byte $0E,$00,$09,$00,$11,$00,$21,$00,$0E,$00,$07,$00,$17,$00,$27,$00
    .byte $20,$00,$06,$00,$16,$00,$27,$00,$01,$00,$27,$00,$01,$00,$27,$00
    .byte $20,$00,$08,$00,$18,$00,$28,$00,$38,$00,$18,$00,$14,$00,$0A,$00
    .byte $04,$00,$1C,$00,$08,$00,$17,$00,$27,$00,$01,$00,$27,$00,$01,$00
    .byte $27,$00,$01,$00,$27,$00,$01,$00,$1A,$00,$2A,$00,$3A,$00,$20,$00
    .byte $0B,$00,$1B,$00,$35,$00,$3B,$00,$01,$00,$27,$00,$01,$00,$27,$00
    .byte $01,$00,$27,$00,$01,$00,$27,$00,$16,$00,$27,$00,$09,$00,$18,$00
LC1B1:
    .byte $01,$02,$20,$0F,$14,$16,$00,$00,$05,$00
    .addr LC1BD                 ; C1BB
LC1BD:
    .byte $16,$00,$38,$00,$25,$00,$04,$00,$01,$00,$01,$00,$01,$00,$01,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $3E,$00,$20,$00,$0C,$00,$11,$00,$01,$00,$01,$00,$01,$00,$01,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $21,$00,$2C,$00,$1A,$00,$2A,$00,$01,$00,$01,$00,$01,$00,$01,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $17,$00,$27,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC23D:
    .byte $01,$02,$20,$0F,$18,$1A,$00,$00,$07,$00
    .addr LC249                 ; C247
LC249:
    .byte $0E,$00,$01,$00,$11,$00,$21,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $10,$00,$06,$00,$17,$00,$27,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $38,$00,$20,$00,$1A,$00,$2A,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $3A,$00,$00,$00,$16,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC2C9:
    .byte $01,$02,$20,$0F,$1C,$1E,$00,$00,$09,$00
    .addr LC2D5                 ; C2D3
LC2D5:
    .byte $0E,$00,$07,$00,$18,$00,$16,$00,$27,$00,$01,$00,$27,$00,$01,$00
    .byte $0E,$00,$01,$00,$1A,$00,$2A,$00,$0E,$00,$07,$00,$17,$00,$27,$00
    .byte $2D,$00,$00,$00,$10,$00,$20,$00,$01,$00,$27,$00,$01,$00,$27,$00
    .byte $20,$00,$08,$00,$18,$00,$28,$00,$38,$00,$01,$00,$14,$00,$0E,$00
    .byte $09,$00,$19,$00,$31,$00,$28,$00,$27,$00,$01,$00,$27,$00,$01,$00
    .byte $27,$00,$01,$00,$27,$00,$14,$00,$1A,$00,$2A,$00,$0E,$00,$20,$00
    .byte $1C,$00,$24,$00,$36,$00,$38,$00,$01,$00,$27,$00,$01,$00,$27,$00
    .byte $01,$00,$27,$00,$01,$00,$27,$00,$01,$00,$27,$00,$01,$00,$27,$00
StartGameBank:
; frame routine called by ProMain: $2010 shadow $40, maps bank $0D at $A000, JMP $A001
    LDA #$40                    ; C355
    STA Reg2010_Shadow          ; C357
    LDA #$0D                    ; C359
    STA AddrA000Bank            ; C35B
    JSR MapRomA000              ; C35D
    JMP RunGame                 ; C360
SelectCollisionAngleSteep:
; ResolveBallCollision with |dy| >= |dx|: angle $0692 from a table row picked by |dx| ($06B8), then TurnCollidingBalls
    LDA $06B8                   ; C363
    CMP #$00                    ; C366
    BNE LC376                   ; C368
    LDY $06BA                   ; C36A
    LDA LD21E,Y                 ; C36D
    STA $0692                   ; C370
    JMP LC3BF                   ; C373
LC376:
    CMP #$01                    ; C376
    BNE LC386                   ; C378
    LDY $06BA                   ; C37A
    LDA LD227,Y                 ; C37D
    STA $0692                   ; C380
    JMP LC3BF                   ; C383
LC386:
    CMP #$02                    ; C386
    BNE LC396                   ; C388
    LDY $06BA                   ; C38A
    LDA LD230,Y                 ; C38D
    STA $0692                   ; C390
    JMP LC3BF                   ; C393
LC396:
    CMP #$03                    ; C396
    BNE LC3A6                   ; C398
    LDY $06BA                   ; C39A
    LDA LD239,Y                 ; C39D
    STA $0692                   ; C3A0
    JMP LC3BF                   ; C3A3
LC3A6:
    CMP #$04                    ; C3A6
    BNE LC3B6                   ; C3A8
    LDY $06BA                   ; C3AA
    LDA LD242,Y                 ; C3AD
    STA $0692                   ; C3B0
    JMP LC3BF                   ; C3B3
LC3B6:
    LDY $06BA                   ; C3B6
    LDA LD24B,Y                 ; C3B9
    STA $0692                   ; C3BC
LC3BF:
    LDA #$40                    ; C3BF
    SEC                         ; C3C1
    SBC $0692                   ; C3C2
    STA $0692                   ; C3C5
TurnCollidingBalls:
; by the relative position of the two balls adds or subtracts angle $0692 to both directions $06E0/$06E8 (wrapping), $0699 = side; then the new velocities; ends at $BDB9 for the next pair or $B644
    LDA $06E2                   ; C3C8
    CMP $06EA                   ; C3CB
    BCC LC442                   ; C3CE
    BEQ LC442                   ; C3D0
    LDA $06E4                   ; C3D2
    CMP $06EC                   ; C3D5
    BCS LC426                   ; C3D8
    LDA #$FF                    ; C3DA
    STA $0699                   ; C3DC
    LDA $06E0                   ; C3DF
    SEC                         ; C3E2
    SBC $0692                   ; C3E3
    BCS LC3FE                   ; C3E6
    STA $06E0                   ; C3E8
    LDA $06E0                   ; C3EB
    BPL LC3F8                   ; C3EE
    EOR #$FF                    ; C3F0
    STA $06E0                   ; C3F2
    INC $06E0                   ; C3F5
LC3F8:
    LDA #$FF                    ; C3F8
    SEC                         ; C3FA
    SBC $06E0                   ; C3FB
LC3FE:
    STA $06E0                   ; C3FE
    LDA $06E8                   ; C401
    SEC                         ; C404
    SBC $0692                   ; C405
    BCS LC420                   ; C408
    STA $06E8                   ; C40A
    LDA $06E8                   ; C40D
    BPL LC41A                   ; C410
    EOR #$FF                    ; C412
    STA $06E8                   ; C414
    INC $06E8                   ; C417
LC41A:
    LDA #$FF                    ; C41A
    SEC                         ; C41C
    SBC $06E8                   ; C41D
LC420:
    STA $06E8                   ; C420
    JMP LC4B8                   ; C423
LC426:
    LDA #$00                    ; C426
    STA $0699                   ; C428
    LDA $06E0                   ; C42B
    CLC                         ; C42E
    ADC $0692                   ; C42F
    STA $06E0                   ; C432
    LDA $06E8                   ; C435
    CLC                         ; C438
    ADC $0692                   ; C439
    STA $06E8                   ; C43C
    JMP LC4B8                   ; C43F
LC442:
    LDA $06E4                   ; C442
    CMP $06EC                   ; C445
    BCC LC496                   ; C448
    LDA #$FF                    ; C44A
    STA $0699                   ; C44C
    LDA $06E0                   ; C44F
    SEC                         ; C452
LC453:
    SBC $0692                   ; C453
LC456:
    BCS LC46E                   ; C456
    STA $06E0                   ; C458
    LDA $06E0                   ; C45B
    BPL LC468                   ; C45E
    EOR #$FF                    ; C460
    STA $06E0                   ; C462
    INC $06E0                   ; C465
LC468:
    LDA #$FF                    ; C468
    SEC                         ; C46A
    SBC $06E0                   ; C46B
LC46E:
    STA $06E0                   ; C46E
    LDA $06E8                   ; C471
    SEC                         ; C474
    SBC $0692                   ; C475
    BCS LC490                   ; C478
    STA $06E8                   ; C47A
    LDA $06E8                   ; C47D
    BPL LC48A                   ; C480
    EOR #$FF                    ; C482
    STA $06E8                   ; C484
    INC $06E8                   ; C487
LC48A:
    LDA #$FF                    ; C48A
    SEC                         ; C48C
    SBC $06E8                   ; C48D
LC490:
    STA $06E8                   ; C490
    JMP LC4B8                   ; C493
LC496:
    LDA #$00                    ; C496
    STA $0699                   ; C498
    LDA $06E0                   ; C49B
    CLC                         ; C49E
    ADC $0692                   ; C49F
    STA $06E0                   ; C4A2
    LDA $06E8                   ; C4A5
    CLC                         ; C4A8
    ADC $0692                   ; C4A9
    STA $06E8                   ; C4AC
    LDA $06E0                   ; C4AF
    STA $092B                   ; C4B2
    JMP LC4B8                   ; C4B5
LC4B8:
    LDA $06E0                   ; C4B8
    BMI LC4DD                   ; C4BB
    BNE LC4C5                   ; C4BD
    INC $06E0                   ; C4BF
    LDA $06E0                   ; C4C2
LC4C5:
    CLC                         ; C4C5
    ADC $06E0                   ; C4C6
    STA $00                     ; C4C9
    LDY $00                     ; C4CB
    LDA LE201,Y                 ; C4CD
    STA $06B2                   ; C4D0
    INY                         ; C4D3
    LDA LE201,Y                 ; C4D4
    STA $0695                   ; C4D7
    JMP LC4F5                   ; C4DA
LC4DD:
    LDA $06E0                   ; C4DD
    CLC                         ; C4E0
    ADC $06E0                   ; C4E1
    STA $00                     ; C4E4
    LDY $00                     ; C4E6
    LDA LE301,Y                 ; C4E8
    STA $06B2                   ; C4EB
    INY                         ; C4EE
    LDA LE301,Y                 ; C4EF
    STA $0695                   ; C4F2
LC4F5:
    LDA $0695                   ; C4F5
    BPL LC502                   ; C4F8
    LDA $06B2                   ; C4FA
    EOR #$FF                    ; C4FD
    STA $06B2                   ; C4FF
LC502:
    LDA $06E6                   ; C502
    STA $01                     ; C505
    LDA #$00                    ; C507
    STA $069A                   ; C509
    LDY #$08                    ; C50C
LC50E:
    LSR $01                     ; C50E
    BCC LC516                   ; C510
    CLC                         ; C512
    ADC $06B2                   ; C513
LC516:
    ROR A                       ; C516
    ROR $069A                   ; C517
    DEY                         ; C51A
    BNE LC50E                   ; C51B
    STA $069B                   ; C51D
    LDY #$01                    ; C520
    LDA $069A,Y                 ; C522
    STA $06D4                   ; C525
    LDA $06E0                   ; C528
    BMI LC545                   ; C52B
    CLC                         ; C52D
    ADC $06E0                   ; C52E
    STA $00                     ; C531
    LDY $00                     ; C533
    LDA LE001,Y                 ; C535
    STA $06B0                   ; C538
    INY                         ; C53B
    LDA LE001,Y                 ; C53C
    STA $0696                   ; C53F
    JMP LC567                   ; C542
LC545:
    LDA $06E0                   ; C545
    CMP #$28                    ; C548
    BNE LC552                   ; C54A
    INC $06E0                   ; C54C
    LDA $06E0                   ; C54F
LC552:
    CLC                         ; C552
    ADC $06E0                   ; C553
    STA $00                     ; C556
    LDY $00                     ; C558
    LDA LE101,Y                 ; C55A
    STA $06B0                   ; C55D
    INY                         ; C560
    LDA LE101,Y                 ; C561
    STA $0696                   ; C564
LC567:
    LDA $0696                   ; C567
    BPL LC574                   ; C56A
    LDA $06B0                   ; C56C
    EOR #$FF                    ; C56F
    STA $06B0                   ; C571
LC574:
    LDA $06E6                   ; C574
    STA $01                     ; C577
    LDA #$00                    ; C579
    STA $069A                   ; C57B
    LDY #$08                    ; C57E
LC580:
    LSR $01                     ; C580
    BCC LC588                   ; C582
    CLC                         ; C584
    ADC $06B0                   ; C585
LC588:
    ROR A                       ; C588
    ROR $069A                   ; C589
    DEY                         ; C58C
    BNE LC580                   ; C58D
    STA $069B                   ; C58F
    LDY #$01                    ; C592
    LDA $069A,Y                 ; C594
    STA $06D8                   ; C597
    LDA $06E8                   ; C59A
    BMI LC5BF                   ; C59D
    BNE LC5A7                   ; C59F
    INC $06E8                   ; C5A1
    LDA $06E8                   ; C5A4
LC5A7:
    CLC                         ; C5A7
    ADC $06E8                   ; C5A8
    STA $00                     ; C5AB
    LDY $00                     ; C5AD
    LDA LE201,Y                 ; C5AF
    STA $06B2                   ; C5B2
    INY                         ; C5B5
    LDA LE201,Y                 ; C5B6
    STA $0697                   ; C5B9
    JMP LC5D7                   ; C5BC
LC5BF:
    LDA $06E8                   ; C5BF
    CLC                         ; C5C2
    ADC $06E8                   ; C5C3
    STA $00                     ; C5C6
    LDY $00                     ; C5C8
    LDA LE301,Y                 ; C5CA
    STA $06B2                   ; C5CD
    INY                         ; C5D0
    LDA LE301,Y                 ; C5D1
    STA $0697                   ; C5D4
LC5D7:
    LDA $0697                   ; C5D7
    BPL LC5E4                   ; C5DA
    LDA $06B2                   ; C5DC
    EOR #$FF                    ; C5DF
    STA $06B2                   ; C5E1
LC5E4:
    LDA $06EE                   ; C5E4
    STA $01                     ; C5E7
    LDA #$00                    ; C5E9
    STA $069A                   ; C5EB
    LDY #$08                    ; C5EE
LC5F0:
    LSR $01                     ; C5F0
    BCC LC5F8                   ; C5F2
    CLC                         ; C5F4
    ADC $06B2                   ; C5F5
LC5F8:
    ROR A                       ; C5F8
    ROR $069A                   ; C5F9
    DEY                         ; C5FC
    BNE LC5F0                   ; C5FD
    STA $069B                   ; C5FF
    LDY #$01                    ; C602
    LDA $069A,Y                 ; C604
    STA $06D6                   ; C607
    LDA $06E8                   ; C60A
    BMI LC627                   ; C60D
    CLC                         ; C60F
    ADC $06E8                   ; C610
    STA $00                     ; C613
    LDY $00                     ; C615
    LDA LE001,Y                 ; C617
    STA $06B0                   ; C61A
    INY                         ; C61D
    LDA LE001,Y                 ; C61E
    STA $0698                   ; C621
    JMP LC649                   ; C624
LC627:
    LDA $06E8                   ; C627
    CMP #$40                    ; C62A
    BNE LC634                   ; C62C
    INC $06E8                   ; C62E
    LDA $06E8                   ; C631
LC634:
    CLC                         ; C634
    ADC $06E8                   ; C635
    STA $00                     ; C638
    LDY $00                     ; C63A
    LDA LE101,Y                 ; C63C
    STA $06B0                   ; C63F
    INY                         ; C642
    LDA LE101,Y                 ; C643
    STA $0698                   ; C646
LC649:
    LDA $0698                   ; C649
    BPL LC656                   ; C64C
    LDA $06B0                   ; C64E
    EOR #$FF                    ; C651
    STA $06B0                   ; C653
LC656:
    LDA $06EE                   ; C656
    STA $01                     ; C659
    LDA #$00                    ; C65B
    STA $069A                   ; C65D
    LDY #$08                    ; C660
LC662:
    LSR $01                     ; C662
    BCC LC66A                   ; C664
    CLC                         ; C666
    ADC $06B0                   ; C667
LC66A:
    ROR A                       ; C66A
    ROR $069A                   ; C66B
    DEY                         ; C66E
    BNE LC662                   ; C66F
    STA $069B                   ; C671
    LDY #$01                    ; C674
    LDA $069A,Y                 ; C676
    STA $06DA                   ; C679
    JMP LC67F                   ; C67C
LC67F:
    LDA #$00                    ; C67F
    CMP $06D8                   ; C681
    BEQ LC690                   ; C684
    LDA #$00                    ; C686
    CMP $06D6                   ; C688
    BEQ LC6B0                   ; C68B
    JMP LC6CD                   ; C68D
LC690:
    LDA $06D6                   ; C690
    STA $06B8                   ; C693
    LDA $06E2                   ; C696
    CMP $06EA                   ; C699
    BCC LC6A8                   ; C69C
    BEQ LC6A8                   ; C69E
    LDA #$00                    ; C6A0
    STA $0691                   ; C6A2
    JMP LC834                   ; C6A5
LC6A8:
    LDA #$80                    ; C6A8
    STA $0691                   ; C6AA
    JMP LC834                   ; C6AD
LC6B0:
    LDA $06D8                   ; C6B0
    STA $06B8                   ; C6B3
    LDA #$80                    ; C6B6
    CMP $06E0                   ; C6B8
    BCC LC6C5                   ; C6BB
    LDA #$40                    ; C6BD
    STA $0691                   ; C6BF
    JMP LC834                   ; C6C2
LC6C5:
    LDA #$C0                    ; C6C5
    STA $0691                   ; C6C7
    JMP LC834                   ; C6CA
LC6CD:
    LDA $06D8                   ; C6CD
    CMP $06D6                   ; C6D0
    BCS LC734                   ; C6D3
    LDA $06D8                   ; C6D5
    CMP #$00                    ; C6D8
    BNE LC6E8                   ; C6DA
    LDY $06D6                   ; C6DC
    LDA LD21E,Y                 ; C6DF
    STA $0694                   ; C6E2
    JMP LC799                   ; C6E5
LC6E8:
    CMP #$01                    ; C6E8
    BNE LC6F8                   ; C6EA
    LDY $06D6                   ; C6EC
    LDA LD227,Y                 ; C6EF
    STA $0694                   ; C6F2
    JMP LC799                   ; C6F5
LC6F8:
    CMP #$02                    ; C6F8
    BNE LC708                   ; C6FA
    LDY $06D6                   ; C6FC
    LDA LD230,Y                 ; C6FF
    STA $0694                   ; C702
    JMP LC799                   ; C705
LC708:
    CMP #$03                    ; C708
    BNE LC718                   ; C70A
    LDY $06D6                   ; C70C
    LDA LD239,Y                 ; C70F
    STA $0694                   ; C712
    JMP LC799                   ; C715
LC718:
    .byte $C9
; data region $21C719-$21C733 (code): code reached by the branch at $C70A (bank 10E) (decoded code) at $C718; not decoded by disasm.py; single stray data read at $C718 (no reader known; a dummy read)
    .byte $04,$D0,$0C,$AC,$D6,$06,$B9,$42,$D2,$8D,$94,$06,$4C,$99,$C7,$AC
    .byte $D6,$06,$B9,$4B,$D2,$8D,$94,$06,$4C,$99,$C7
LC734:
    LDA $06D6                   ; C734
    CMP #$00                    ; C737
    BNE LC747                   ; C739
    LDY $06D8                   ; C73B
    LDA LD21E,Y                 ; C73E
    STA $0694                   ; C741
    JMP LC790                   ; C744
LC747:
    CMP #$01                    ; C747
    BNE LC757                   ; C749
    LDY $06D8                   ; C74B
    LDA LD227,Y                 ; C74E
    STA $0694                   ; C751
    JMP LC790                   ; C754
LC757:
    CMP #$02                    ; C757
    BNE LC767                   ; C759
    LDY $06D8                   ; C75B
    LDA LD230,Y                 ; C75E
    STA $0694                   ; C761
    JMP LC790                   ; C764
LC767:
    CMP #$03                    ; C767
    BNE LC777                   ; C769
    LDY $06D8                   ; C76B
    LDA LD239,Y                 ; C76E
    STA $0694                   ; C771
    JMP LC790                   ; C774
LC777:
    CMP #$04                    ; C777
    BNE LC787                   ; C779
    LDY $06D8                   ; C77B
    LDA LD242,Y                 ; C77E
    STA $0694                   ; C781
    JMP LC790                   ; C784
LC787:
    LDY $06D8                   ; C787
    LDA LD24B,Y                 ; C78A
    STA $0694                   ; C78D
LC790:
    LDA #$40                    ; C790
    SEC                         ; C792
    SBC $0694                   ; C793
    STA $0694                   ; C796
LC799:
    LDA $0694                   ; C799
    CLC                         ; C79C
    ADC $0694                   ; C79D
    STA $00                     ; C7A0
    LDY $00                     ; C7A2
    LDA LE001,Y                 ; C7A4
    STA $06B0                   ; C7A7
    LDA $06B0                   ; C7AA
    EOR #$FF                    ; C7AD
    STA $06B0                   ; C7AF
    LDA #$00                    ; C7B2
    STA $06BE                   ; C7B4
    LDA $06D8                   ; C7B7
    LDY #$01                    ; C7BA
    STA $06BE,Y                 ; C7BC
    LDA #$00                    ; C7BF
    STA $06BC                   ; C7C1
    LDY #$10                    ; C7C4
    CLC                         ; C7C6
    ROL $06BE                   ; C7C7
    ROL $06BF                   ; C7CA
LC7CD:
    ROL $06BC                   ; C7CD
    BCS LC7DA                   ; C7D0
    LDA $06BC                   ; C7D2
    CMP $06B0                   ; C7D5
    BCC LC7E4                   ; C7D8
LC7DA:
    LDA $06BC                   ; C7DA
    SBC $06B0                   ; C7DD
    STA $06BC                   ; C7E0
    SEC                         ; C7E3
LC7E4:
    ROL $06BE                   ; C7E4
    ROL $06BF                   ; C7E7
    DEY                         ; C7EA
    BNE LC7CD                   ; C7EB
    LDA $06BE                   ; C7ED
    STA $06B8                   ; C7F0
    STA $00                     ; C7F3
    LDA #$80                    ; C7F5
    CMP $0697                   ; C7F7
    BCC LC818                   ; C7FA
    LDA #$80                    ; C7FC
    CMP $0696                   ; C7FE
    BCS LC80C                   ; C801
    LDA $0694                   ; C803
    STA $0691                   ; C806
    JMP LC834                   ; C809
LC80C:
    LDA #$FF                    ; C80C
    SEC                         ; C80E
    SBC $0694                   ; C80F
    STA $0691                   ; C812
    JMP LC834                   ; C815
LC818:
    LDA #$80                    ; C818
    CMP $0696                   ; C81A
    BCS LC82B                   ; C81D
    LDA #$80                    ; C81F
    SEC                         ; C821
    SBC $0694                   ; C822
    STA $0691                   ; C825
    JMP LC834                   ; C828
LC82B:
    LDA #$80                    ; C82B
    CLC                         ; C82D
    ADC $0694                   ; C82E
    STA $0691                   ; C831
LC834:
    LDA #$80                    ; C834
    CMP $0699                   ; C836
    BCC LC848                   ; C839
    LDA $0691                   ; C83B
    SEC                         ; C83E
    SBC $0692                   ; C83F
    STA $0691                   ; C842
    JMP LC855                   ; C845
LC848:
    LDA $0691                   ; C848
    CLC                         ; C84B
    ADC $0692                   ; C84C
    STA $0691                   ; C84F
    JMP LC855                   ; C852
LC855:
    LDA #$00                    ; C855
    CMP $06DA                   ; C857
    BEQ LC866                   ; C85A
    LDA #$00                    ; C85C
    CMP $06D4                   ; C85E
    BEQ LC884                   ; C861
    JMP LC8A1                   ; C863
LC866:
    LDA $06D4                   ; C866
    STA $069A                   ; C869
    LDA $06EA                   ; C86C
    CMP $06E2                   ; C86F
    BCC LC87C                   ; C872
    LDA #$00                    ; C874
    STA $0693                   ; C876
    JMP LCA0B                   ; C879
LC87C:
    LDA #$80                    ; C87C
    STA $0693                   ; C87E
    JMP LCA0B                   ; C881
LC884:
    LDA $06DA                   ; C884
    STA $069A                   ; C887
    LDA #$80                    ; C88A
    CMP $06E8                   ; C88C
    BCC LC899                   ; C88F
    LDA #$40                    ; C891
    STA $0693                   ; C893
    JMP LCA0B                   ; C896
LC899:
    LDA #$C0                    ; C899
    STA $0693                   ; C89B
    JMP LCA0B                   ; C89E
LC8A1:
    LDA $06DA                   ; C8A1
    CMP $06D4                   ; C8A4
    BCS LC908                   ; C8A7
    LDA $06DA                   ; C8A9
    CMP #$00                    ; C8AC
    BNE LC8BC                   ; C8AE
    LDY $06D4                   ; C8B0
    LDA LD21E,Y                 ; C8B3
    STA $0694                   ; C8B6
    JMP LC96D                   ; C8B9
LC8BC:
    CMP #$01                    ; C8BC
    BNE LC8CC                   ; C8BE
    LDY $06D4                   ; C8C0
    LDA LD227,Y                 ; C8C3
    STA $0694                   ; C8C6
    JMP LC96D                   ; C8C9
LC8CC:
    CMP #$02                    ; C8CC
    BNE LC8DC                   ; C8CE
    LDY $06D4                   ; C8D0
    LDA LD230,Y                 ; C8D3
    STA $0694                   ; C8D6
    JMP LC96D                   ; C8D9
LC8DC:
    CMP #$03                    ; C8DC
    BNE LC8EC                   ; C8DE
    LDY $06D4                   ; C8E0
    LDA LD239,Y                 ; C8E3
    STA $0694                   ; C8E6
    JMP LC96D                   ; C8E9
LC8EC:
    CMP #$04                    ; C8EC
    BNE LC8FC                   ; C8EE
    LDY $06D4                   ; C8F0
    LDA LD242,Y                 ; C8F3
    STA $0694                   ; C8F6
    JMP LC96D                   ; C8F9
LC8FC:
    LDY $06D4                   ; C8FC
    LDA LD24B,Y                 ; C8FF
    STA $0694                   ; C902
    JMP LC96D                   ; C905
LC908:
    LDA $06D4                   ; C908
    CMP #$00                    ; C90B
    BNE LC91B                   ; C90D
    LDY $06DA                   ; C90F
    LDA LD21E,Y                 ; C912
    STA $0694                   ; C915
    JMP LC964                   ; C918
LC91B:
    CMP #$01                    ; C91B
    BNE LC92B                   ; C91D
    LDY $06DA                   ; C91F
    LDA LD227,Y                 ; C922
    STA $0694                   ; C925
    JMP LC964                   ; C928
LC92B:
    CMP #$02                    ; C92B
    BNE LC93B                   ; C92D
    LDY $06DA                   ; C92F
    LDA LD230,Y                 ; C932
    STA $0694                   ; C935
    JMP LC964                   ; C938
LC93B:
    CMP #$03                    ; C93B
    BNE LC94B                   ; C93D
    LDY $06DA                   ; C93F
    LDA LD239,Y                 ; C942
    STA $0694                   ; C945
    JMP LC964                   ; C948
LC94B:
    CMP #$04                    ; C94B
    BNE LC95B                   ; C94D
    LDY $06DA                   ; C94F
    LDA LD242,Y                 ; C952
    STA $0694                   ; C955
    JMP LC964                   ; C958
LC95B:
    LDY $06DA                   ; C95B
    LDA LD24B,Y                 ; C95E
    STA $0694                   ; C961
LC964:
    LDA #$40                    ; C964
    SEC                         ; C966
    SBC $0694                   ; C967
    STA $0694                   ; C96A
LC96D:
    LDA $0694                   ; C96D
    CLC                         ; C970
    ADC $0694                   ; C971
    STA $00                     ; C974
    LDY $00                     ; C976
    LDA LE001,Y                 ; C978
    STA $06B0                   ; C97B
    LDA $06B0                   ; C97E
    EOR #$FF                    ; C981
    STA $06B0                   ; C983
    LDA #$00                    ; C986
    STA $06BE                   ; C988
    LDA $06DA                   ; C98B
    LDY #$01                    ; C98E
    STA $06BE,Y                 ; C990
    LDA #$00                    ; C993
    STA $06BC                   ; C995
    LDY #$10                    ; C998
    CLC                         ; C99A
    ROL $06BE                   ; C99B
    ROL $06BF                   ; C99E
LC9A1:
    ROL $06BC                   ; C9A1
    BCS LC9AE                   ; C9A4
    LDA $06BC                   ; C9A6
    CMP $06B0                   ; C9A9
    BCC LC9B8                   ; C9AC
LC9AE:
    LDA $06BC                   ; C9AE
    SBC $06B0                   ; C9B1
    STA $06BC                   ; C9B4
    SEC                         ; C9B7
LC9B8:
    ROL $06BE                   ; C9B8
    ROL $06BF                   ; C9BB
    DEY                         ; C9BE
    BNE LC9A1                   ; C9BF
    LDA $06BE                   ; C9C1
    STA $069A                   ; C9C4
    STA $00                     ; C9C7
    LDA #$80                    ; C9C9
    CMP $0695                   ; C9CB
    BCC LC9EC                   ; C9CE
    LDA #$80                    ; C9D0
    CMP $0698                   ; C9D2
    BCS LC9E0                   ; C9D5
    LDA $0694                   ; C9D7
    STA $0693                   ; C9DA
    JMP LCA0B                   ; C9DD
LC9E0:
    LDA #$FF                    ; C9E0
    SEC                         ; C9E2
    SBC $0694                   ; C9E3
    STA $0693                   ; C9E6
    JMP LCA0B                   ; C9E9
LC9EC:
    LDA #$80                    ; C9EC
    CMP $0698                   ; C9EE
    BCS LC9FF                   ; C9F1
    LDA #$80                    ; C9F3
    SEC                         ; C9F5
    SBC $0694                   ; C9F6
    STA $0693                   ; C9F9
    JMP LCA0B                   ; C9FC
LC9FF:
    LDA #$80                    ; C9FF
    CLC                         ; CA01
    ADC $0694                   ; CA02
    STA $0693                   ; CA05
    JMP LCA0B                   ; CA08
LCA0B:
    LDA #$80                    ; CA0B
    CMP $0699                   ; CA0D
    BCC LCA1F                   ; CA10
    LDA $0693                   ; CA12
    SEC                         ; CA15
    SBC $0692                   ; CA16
    STA $0693                   ; CA19
    JMP LCA29                   ; CA1C
LCA1F:
    LDA $0693                   ; CA1F
    CLC                         ; CA22
    ADC $0692                   ; CA23
    STA $0693                   ; CA26
LCA29:
    LDX $06B7                   ; CA29
    LDY $06F2                   ; CA2C
    LDA $092B                   ; CA2F
    CMP #$21                    ; CA32
    BCC LCA40                   ; CA34
    LDA $06B8                   ; CA36
    CMP #$03                    ; CA39
    BCC LCA40                   ; CA3B
    INC $069A                   ; CA3D
LCA40:
    LDA $080A                   ; CA40
    CMP $09C0                   ; CA43
    BCS LCA80                   ; CA46
    INC $080A                   ; CA48
    INC $06B8                   ; CA4B
    INC $069A                   ; CA4E
    INC $069A                   ; CA51
    LDA $0693                   ; CA54
    CMP #$80                    ; CA57
    BCC LCA63                   ; CA59
    SBC #$05                    ; CA5B
    STA $0693                   ; CA5D
    JMP LCA68                   ; CA60
LCA63:
    ADC #$05                    ; CA63
    STA $0693                   ; CA65
LCA68:
    LDA $06B8                   ; CA68
    CMP #$06                    ; CA6B
    BCC LCA74                   ; CA6D
    LDA #$05                    ; CA6F
    STA $06B8                   ; CA71
LCA74:
    LDA $069A                   ; CA74
    CMP #$06                    ; CA77
    BCC LCA80                   ; CA79
    LDA #$05                    ; CA7B
    STA $069A                   ; CA7D
LCA80:
    LDA $069A                   ; CA80
    CMP #$00                    ; CA83
    BNE LCA91                   ; CA85
    LDA $06B8                   ; CA87
    CMP #$02                    ; CA8A
    BCS LCA91                   ; CA8C
    INC $069A                   ; CA8E
LCA91:
    LDA $0691                   ; CA91
    STA $0600,X                 ; CA94
    LDA $06B8                   ; CA97
    STA $0610,X                 ; CA9A
    LDA $0693                   ; CA9D
    STA $0600,Y                 ; CAA0
    LDA $069A                   ; CAA3
    STA $0610,Y                 ; CAA6
    LDA $0600,X                 ; CAA9
    CMP #$F0                    ; CAAC
    BCC LCAB3                   ; CAAE
    JMP LCAB7                   ; CAB0
LCAB3:
    CMP #$10                    ; CAB3
    BCS LCABF                   ; CAB5
LCAB7:
    LDA #$00                    ; CAB7
    STA $0930,X                 ; CAB9
    JMP LCB0C                   ; CABC
LCABF:
    CMP #$30                    ; CABF
    BCS LCACB                   ; CAC1
    LDA #$08                    ; CAC3
    STA $0930,X                 ; CAC5
    JMP LCB0C                   ; CAC8
LCACB:
    CMP #$50                    ; CACB
    BCS LCAD7                   ; CACD
    LDA #$10                    ; CACF
    STA $0930,X                 ; CAD1
    JMP LCB0C                   ; CAD4
LCAD7:
    CMP #$70                    ; CAD7
    BCS LCAE3                   ; CAD9
    LDA #$18                    ; CADB
    STA $0930,X                 ; CADD
    JMP LCB0C                   ; CAE0
LCAE3:
    CMP #$90                    ; CAE3
    BCS LCAEF                   ; CAE5
    LDA #$20                    ; CAE7
    STA $0930,X                 ; CAE9
    JMP LCB0C                   ; CAEC
LCAEF:
    CMP #$B0                    ; CAEF
    BCS LCAFB                   ; CAF1
    LDA #$28                    ; CAF3
    STA $0930,X                 ; CAF5
    JMP LCB0C                   ; CAF8
LCAFB:
    CMP #$D0                    ; CAFB
    BCS LCB07                   ; CAFD
    LDA #$30                    ; CAFF
    STA $0930,X                 ; CB01
    JMP LCB0C                   ; CB04
LCB07:
    LDA #$38                    ; CB07
    STA $0930,X                 ; CB09
LCB0C:
    LDA $0600,Y                 ; CB0C
    CMP #$F0                    ; CB0F
    BCC LCB16                   ; CB11
    JMP LCB1A                   ; CB13
LCB16:
    CMP #$10                    ; CB16
    BCS LCB22                   ; CB18
LCB1A:
    LDA #$00                    ; CB1A
    STA $0930,Y                 ; CB1C
    JMP LCB6F                   ; CB1F
LCB22:
    CMP #$30                    ; CB22
    BCS LCB2E                   ; CB24
    LDA #$08                    ; CB26
    STA $0930,Y                 ; CB28
    JMP LCB6F                   ; CB2B
LCB2E:
    CMP #$50                    ; CB2E
    BCS LCB3A                   ; CB30
    LDA #$10                    ; CB32
    STA $0930,Y                 ; CB34
    JMP LCB6F                   ; CB37
LCB3A:
    CMP #$70                    ; CB3A
    BCS LCB46                   ; CB3C
    LDA #$18                    ; CB3E
    STA $0930,Y                 ; CB40
    JMP LCB6F                   ; CB43
LCB46:
    CMP #$90                    ; CB46
    BCS LCB52                   ; CB48
    LDA #$20                    ; CB4A
    STA $0930,Y                 ; CB4C
    JMP LCB6F                   ; CB4F
LCB52:
    CMP #$B0                    ; CB52
    BCS LCB5E                   ; CB54
    LDA #$28                    ; CB56
    STA $0930,Y                 ; CB58
    JMP LCB6F                   ; CB5B
LCB5E:
    CMP #$D0                    ; CB5E
    BCS LCB6A                   ; CB60
    LDA #$30                    ; CB62
    STA $0930,Y                 ; CB64
    JMP LCB6F                   ; CB67
LCB6A:
    LDA #$38                    ; CB6A
    STA $0930,Y                 ; CB6C
LCB6F:
    LDA $0650,X                 ; CB6F
    CMP $0650,Y                 ; CB72
    BCC LCB83                   ; CB75
    CLC                         ; CB77
    ADC #$02                    ; CB78
    LDY $080E                   ; CB7A
    STA $08C0,Y                 ; CB7D
    JMP LCB8C                   ; CB80
LCB83:
    SEC                         ; CB83
    SBC #$02                    ; CB84
    LDY $080E                   ; CB86
    STA $08C0,Y                 ; CB89
LCB8C:
    LDA $06B7                   ; CB8C
    STA $0880,Y                 ; CB8F
    INC $080E                   ; CB92
    LDA $06B5                   ; CB95
    CMP #$01                    ; CB98
    BCC LCB9F                   ; CB9A
    JMP ResolveBallCollision    ; CB9C
LCB9F:
    LDA $0807                   ; CB9F
    CMP #$02                    ; CBA2
    BCC LCBAB                   ; CBA4
    LDA #$00                    ; CBA6
    STA $0610                   ; CBA8
LCBAB:
    LDA #$00                    ; CBAB
    STA $0807                   ; CBAD
    DEC $080E                   ; CBB0
    LDX $080E                   ; CBB3
    LDY $0880,X                 ; CBB6
    LDA $08C0,X                 ; CBB9
    STA $0650,Y                 ; CBBC
    LDA $080E                   ; CBBF
    BNE LCBAB                   ; CBC2
    JMP SetBallVelocities       ; CBC4
ShowRoundTally:
; JMP from PlayGame ($AB5F, $ACE5): stage 4, sprite CHR banks and palettes, then sprites for the pocketed balls ($08F0 list) and their 1 x 1 blocks, run bonus into the digits $0922/$0923
    JSR JmpClrACTFun            ; CBC7
    JSR ScreenOff               ; CBCA
    LDA #$00                    ; CBCD
    STA $58                     ; CBCF
    LDA #$00                    ; CBD1
    STA $59                     ; CBD3
    LDA #$04                    ; CBD5
    JSR LoadStageNumber         ; CBD7
    LDA #$0B                    ; CBDA
    STA Addr8000Bank            ; CBDC
    JSR MapRom8000              ; CBDE
    LDA #$00                    ; CBE1
    STA $00                     ; CBE3
    LDA #$00                    ; CBE5
    STA $01                     ; CBE7
    LDA #$0C                    ; CBE9
    STA $B2                     ; CBEB
    JSR SetSpriteChrBanks       ; CBED
    LDA #$19                    ; CBF0
    STA $04                     ; CBF2
    LDA #$95                    ; CBF4
    STA $05                     ; CBF6
    JSR LoadPaletteBlocks       ; CBF8
    JSR ScreenOn                ; CBFB
    LDA #$3F                    ; CBFE
    STA $09C6                   ; CC00
    LDA #$44                    ; CC03
    STA $09C7                   ; CC05
    LDA #$00                    ; CC08
    STA $0920                   ; CC0A
    STA $0921                   ; CC0D
    LDY #$00                    ; CC10
LCC12:
    LDA $0A20,Y                 ; CC12
    CMP #$02                    ; CC15
    BCC LCC20                   ; CC17
    CLC                         ; CC19
    ADC $09EB                   ; CC1A
    STA $09EB                   ; CC1D
LCC20:
    INY                         ; CC20
    STY $06F2                   ; CC21
    LDA $06F2                   ; CC24
    CMP #$10                    ; CC27
    BCC LCC12                   ; CC29
LCC2B:
    LDY $09EB                   ; CC2B
    LDA $0920                   ; CC2E
    CMP #$05                    ; CC31
    BNE LCC40                   ; CC33
    LDA #$00                    ; CC35
    STA $0920                   ; CC37
    INC $0921                   ; CC3A
    JMP LCC45                   ; CC3D
LCC40:
    LDA #$05                    ; CC40
    STA $0920                   ; CC42
LCC45:
    DEC $09EB                   ; CC45
    BNE LCC2B                   ; CC48
    LDA #$01                    ; CC4A
    STA $09C8                   ; CC4C
    STA $06CB                   ; CC4F
    LDA #$00                    ; CC52
    STA $09C9                   ; CC54
    STA $09CA                   ; CC57
LCC5A:
    LDX $09CA                   ; CC5A
    LDA $08F0,X                 ; CC5D
    CMP #$00                    ; CC60
    BNE LCC67                   ; CC62
    JMP LCCBE                   ; CC64
LCC67:
    LDY $08F0,X                 ; CC67
    LDA LD254,Y                 ; CC6A
    STA $AD                     ; CC6D
    LDA LD018,Y                 ; CC6F
    LDX $09C6                   ; CC72
    LDY $09C7                   ; CC75
    JSR DrawSpriteAt            ; CC78
    LDA $09C6                   ; CC7B
    CLC                         ; CC7E
    ADC #$08                    ; CC7F
    STA $09C6                   ; CC81
    INC $09C8                   ; CC84
    LDY $09C9                   ; CC87
    LDA $0A20,Y                 ; CC8A
    CMP $09C8                   ; CC8D
    BCS LCCA3                   ; CC90
    LDA #$01                    ; CC92
    STA $09C8                   ; CC94
    INC $09C9                   ; CC97
    LDA $09C6                   ; CC9A
    CLC                         ; CC9D
    ADC #$04                    ; CC9E
    STA $09C6                   ; CCA0
LCCA3:
    LDA $09C6                   ; CCA3
    CMP #$82                    ; CCA6
    BCC LCCB8                   ; CCA8
    LDA $09C7                   ; CCAA
    CLC                         ; CCAD
    ADC #$08                    ; CCAE
    STA $09C7                   ; CCB0
    LDA #$3F                    ; CCB3
    STA $09C6                   ; CCB5
LCCB8:
    INC $09CA                   ; CCB8
    JMP LCC5A                   ; CCBB
LCCBE:
    LDA #$00                    ; CCBE
    STA $09CA                   ; CCC0
LCCC3:
    LDX $09CA                   ; CCC3
    LDY $08F0,X                 ; CCC6
    LDA LD0EF,Y                 ; CCC9
    STA $04                     ; CCCC
    LDA LD0FF,Y                 ; CCCE
    STA $05                     ; CCD1
    LDA LD10F,X                 ; CCD3
    STA $02                     ; CCD6
    LDA LD11E,X                 ; CCD8
    STA $03                     ; CCDB
    LDA #$01                    ; CCDD
    STA $06                     ; CCDF
    LDA #$01                    ; CCE1
    STA $07                     ; CCE3
    JSR QueueScreenBlock        ; CCE5
    INC $09CA                   ; CCE8
    LDA $09CA                   ; CCEB
    CMP $06B6                   ; CCEE
    BNE LCCC3                   ; CCF1
    LDX #$00                    ; CCF3
LCCF5:
    LDA $08F0,X                 ; CCF5
    STA $06B7                   ; CCF8
    STA $80,X                   ; CCFB
    INC $06B7                   ; CCFD
    LDA $06B7                   ; CD00
    STA $90,X                   ; CD03
    CMP $08F1,X                 ; CD05
    BEQ LCD12                   ; CD08
    LDA #$01                    ; CD0A
    STA $06CB                   ; CD0C
    JMP LCD67                   ; CD0F
LCD12:
    INC $06CB                   ; CD12
    LDA #$03                    ; CD15
    STA $06B8                   ; CD17
    LDA #$00                    ; CD1A
    STA $06C0                   ; CD1C
    LDY #$08                    ; CD1F
LCD21:
    LSR $06CB                   ; CD21
    BCC LCD2A                   ; CD24
    CLC                         ; CD26
    ADC $06B8                   ; CD27
LCD2A:
    ROR A                       ; CD2A
    ROR $06C0                   ; CD2B
    DEY                         ; CD2E
    BNE LCD21                   ; CD2F
    STA $06C1                   ; CD31
    LDA $06C0                   ; CD34
    CLC                         ; CD37
    ADC $0922                   ; CD38
    STA $0922                   ; CD3B
LCD3E:
    LDA $0922                   ; CD3E
    CMP #$0A                    ; CD41
    BCC LCD67                   ; CD43
    LDA $0922                   ; CD45
    SEC                         ; CD48
    SBC #$0A                    ; CD49
    STA $0922                   ; CD4B
    INC $0923                   ; CD4E
    LDA $0923                   ; CD51
    CMP #$0A                    ; CD54
    BCC LCD64                   ; CD56
    LDA $0923                   ; CD58
    SEC                         ; CD5B
    SBC #$0A                    ; CD5C
    STA $0923                   ; CD5E
    INC $06CA                   ; CD61
LCD64:
    JMP LCD3E                   ; CD64
LCD67:
    INX                         ; CD67
    STX $06F2                   ; CD68
    LDA $06F2                   ; CD6B
    CMP $06A1                   ; CD6E
    BCC LCCF5                   ; CD71
    LDA $0920                   ; CD73
    CLC                         ; CD76
    ADC $09E9                   ; CD77
    STA $0920                   ; CD7A
    LDA $0921                   ; CD7D
    CLC                         ; CD80
    ADC $09EA                   ; CD81
    STA $0921                   ; CD84
    LDA $0920                   ; CD87
    CMP #$0A                    ; CD8A
    BCC LCD9A                   ; CD8C
    LDA $0920                   ; CD8E
    SEC                         ; CD91
    SBC #$0A                    ; CD92
    STA $0920                   ; CD94
    INC $0921                   ; CD97
LCD9A:
    LDA $0920                   ; CD9A
    CLC                         ; CD9D
    ADC $0922                   ; CD9E
    STA $0924                   ; CDA1
    LDA $0921                   ; CDA4
    CLC                         ; CDA7
    ADC $0923                   ; CDA8
    STA $0925                   ; CDAB
LCDAE:
    LDA $0924                   ; CDAE
    CMP #$0A                    ; CDB1
    BCC LCDD7                   ; CDB3
    LDA $0924                   ; CDB5
    SEC                         ; CDB8
    SBC #$0A                    ; CDB9
    STA $0924                   ; CDBB
    INC $0925                   ; CDBE
    LDA $0925                   ; CDC1
    CMP #$0A                    ; CDC4
    BCC LCDD4                   ; CDC6
    LDA $0925                   ; CDC8
    SEC                         ; CDCB
    SBC #$0A                    ; CDCC
    STA $0925                   ; CDCE
    INC $0926                   ; CDD1
LCDD4:
    JMP LCDAE                   ; CDD4
LCDD7:
    LDA $0925                   ; CDD7
    CMP #$0A                    ; CDDA
    BCC LCE00                   ; CDDC
    LDA $0925                   ; CDDE
    SEC                         ; CDE1
    SBC #$0A                    ; CDE2
    STA $0925                   ; CDE4
    INC $0926                   ; CDE7
    LDA $0926                   ; CDEA
    CMP #$0A                    ; CDED
    BCC LCDFD                   ; CDEF
    LDA $0926                   ; CDF1
    SEC                         ; CDF4
    SBC #$0A                    ; CDF5
    STA $0926                   ; CDF7
    INC $0927                   ; CDFA
LCDFD:
    JMP LCDD7                   ; CDFD
LCE00:
    LDX #$00                    ; CE00
LCE02:
    LDY $0920,X                 ; CE02
    LDA LD09F,Y                 ; CE05
    STA $04                     ; CE08
    LDA LD0AB,Y                 ; CE0A
    STA $05                     ; CE0D
    LDA LD0B7,X                 ; CE0F
    STA $02                     ; CE12
    LDA LD0C1,X                 ; CE14
    STA $03                     ; CE17
    LDA #$01                    ; CE19
    STA $06                     ; CE1B
    LDA #$02                    ; CE1D
    STA $07                     ; CE1F
    JSR QueueScreenBlock        ; CE21
    INX                         ; CE24
    STX $06F2                   ; CE25
    LDA $06F2                   ; CE28
    CMP #$08                    ; CE2B
    BCC LCE02                   ; CE2D
LCE2F:
    JSR JmpReadPadsTwice        ; CE2F
    LDA PadPressed              ; CE32
    AND #$80                    ; CE34
    BNE LCE3E                   ; CE36
    JSR EndFrame                ; CE38
    JMP LCE2F                   ; CE3B
LCE3E:
    LDA $0926                   ; CE3E
    CMP #$00                    ; CE41
    BEQ LCE48                   ; CE43
    JMP ShowCupVictory          ; CE45
LCE48:
    LDY $09C3                   ; CE48
    LDA LD0E7,Y                 ; CE4B
    CMP $0925                   ; CE4E
    BCC ShowCupVictory          ; CE51
    BEQ LCE58                   ; CE53
    JMP ShowGameOverScreen      ; CE55
LCE58:
    LDA #$00                    ; CE58
    STA $0A30                   ; CE5A
    STA $0A20                   ; CE5D
    STA $0A31                   ; CE60
    LDY $09C3                   ; CE63
    LDA LD0EB,Y                 ; CE66
    CMP $0924                   ; CE69
    BCC ShowCupVictory          ; CE6C
    BEQ ShowCupVictory          ; CE6E
    JMP ShowGameOverScreen      ; CE70
ShowCupVictory:
; cup won: $09C3 += 1 (wraps after 4), loads stage 5, waits for A, clears $08F0/$0A20 tables, JMP $A1C2
    INC $09C3                   ; CE73
    JSR JmpClrACTFun            ; CE76
    JSR EndFrame                ; CE79
    LDA #$00                    ; CE7C
    STA $58                     ; CE7E
    LDA #$00                    ; CE80
    STA $59                     ; CE82
    LDA #$05                    ; CE84
    JSR LoadStageNumber         ; CE86
    JSR ScreenOn                ; CE89
LCE8C:
    JSR JmpReadPadsTwice        ; CE8C
    LDA PadPressed              ; CE8F
    AND #$80                    ; CE91
    BEQ LCE8C                   ; CE93
    LDA $09C3                   ; CE95
    CMP #$04                    ; CE98
    BCC LCEA1                   ; CE9A
    LDA #$00                    ; CE9C
    STA $09C3                   ; CE9E
LCEA1:
    LDX #$0F                    ; CEA1
LCEA3:
    LDA #$00                    ; CEA3
    STA $08F0,X                 ; CEA5
    STA $0A20,X                 ; CEA8
    DEX                         ; CEAB
    BNE LCEA3                   ; CEAC
    LDA #$00                    ; CEAE
    STA $09E7                   ; CEB0
    JMP PlayGame                ; CEB3
ShowGameOverScreen:
; reached when the score $0924/$0925 is below the cup target ($D0E7/$D0EB): resets the cup $09C3, loads stage 2, waits for A, returns
    LDA #$00                    ; CEB6
    STA $09C3                   ; CEB8
    STA $09E7                   ; CEBB
    STA $0A30                   ; CEBE
    STA $0A31                   ; CEC1
    STA $0A20                   ; CEC4
    LDY #$00                    ; CEC7
LCEC9:
    LDA #$00                    ; CEC9
    STA $0910,Y                 ; CECB
    INY                         ; CECE
    STY $06F2                   ; CECF
    LDA $06F2                   ; CED2
    CMP #$FF                    ; CED5
    BCC LCEC9                   ; CED7
    JSR JmpClrACTFun            ; CED9
    JSR EndFrame                ; CEDC
    LDA #$00                    ; CEDF
    STA $58                     ; CEE1
    LDA #$00                    ; CEE3
    STA $59                     ; CEE5
    LDA #$02                    ; CEE7
    JSR LoadStageNumber         ; CEE9
    JSR ScreenOn                ; CEEC
    LDX #$0F                    ; CEEF
LCEF1:
    LDA #$00                    ; CEF1
    STA $08F0,X                 ; CEF3
    STA $0A20,X                 ; CEF6
    DEX                         ; CEF9
    BNE LCEF1                   ; CEFA
    JMP LCFF3                   ; CEFC
ShowVictoryBlock0440:
; the same as ShowVictoryBlock0400 with screen offset $0440 (mostly not decoded: never ran)
    LDA #$00                    ; CEFF
; data region $21CF01-$21CF01 (code): code reachable from executed code but not decoded: JMP at $AC13, reached by BCC fall-through at $ABED
    .byte $8D,$30
; data region $21CF03-$21CF3F (code): code reachable from executed code but not decoded: LDA fall-through at $CEFF, reached by BCC fall-through at $ABED
    .byte $0A,$8D,$ED,$09,$8D,$31,$0A,$8D,$E0,$09,$8D,$20,$0A,$8D,$C3,$09
    .byte $A9,$00,$8D,$E3,$09,$20,$0B,$EA,$20,$11,$EA,$A9,$00,$85,$58,$A9
    .byte $00,$85,$59,$A9,$05,$20,$B5,$E9,$20,$E0,$E9,$20,$11,$EA,$A9,$40
    .byte $85,$04,$A9,$04,$85,$05,$A9,$4A,$85,$02,$A9,$03,$85,$03,$A9,$0C
    .byte $85,$06,$A9,$02,$85,$07,$20,$ED,$EC,$20,$11,$EA,$A9,$40,$85,$04
    .byte $A9,$04,$85,$05,$A9,$4A,$85,$02,$A9,$03,$85,$03,$A9
; data region $21CF60-$21CF78 (code): code reachable from executed code but not decoded: STA fall-through at $CF5D, reached by BCC fall-through at $ABED
    .byte $0C,$85,$06,$A9,$02,$85,$07,$20,$80,$ED,$20,$11,$EA,$20,$0E,$EA
    .byte $A5,$34,$29,$80,$F0,$F7,$4C,$02,$D0
ShowVictoryBlock0400:
; JMP from PlayGame: clears cup $09C3, players $09E0, $09E3, $0A20, $0A30/$0A31, $09ED; stage 5; the 12 x 2 block from screen offset $0400 to PPU $034A (both queues); waits for A, ScreenOff, RTS to RunGame
    LDA #$00                    ; CF79
    STA $09ED                   ; CF7B
    STA $0A30                   ; CF7E
    STA $0A31                   ; CF81
    STA $09E0                   ; CF84
    STA $0A20                   ; CF87
    STA $09C3                   ; CF8A
    LDA #$00                    ; CF8D
    STA $09E3                   ; CF8F
    JSR JmpClrACTFun            ; CF92
    JSR EndFrame                ; CF95
    LDA #$00                    ; CF98
    STA $58                     ; CF9A
    LDA #$00                    ; CF9C
    STA $59                     ; CF9E
    LDA #$05                    ; CFA0
    JSR LoadStageNumber         ; CFA2
    JSR ScreenOn                ; CFA5
    JSR EndFrame                ; CFA8
    LDA #$00                    ; CFAB
    STA $04                     ; CFAD
    LDA #$04                    ; CFAF
    STA $05                     ; CFB1
    LDA #$4A                    ; CFB3
    STA $02                     ; CFB5
    LDA #$03                    ; CFB7
    STA $03                     ; CFB9
    LDA #$0C                    ; CFBB
    STA $06                     ; CFBD
    LDA #$02                    ; CFBF
    STA $07                     ; CFC1
    JSR QueueScreenBlock        ; CFC3
    JSR EndFrame                ; CFC6
    LDA #$00                    ; CFC9
    STA $04                     ; CFCB
    LDA #$04                    ; CFCD
    STA $05                     ; CFCF
    LDA #$4A                    ; CFD1
    STA $02                     ; CFD3
    LDA #$03                    ; CFD5
    STA $03                     ; CFD7
    LDA #$0C                    ; CFD9
    STA $06                     ; CFDB
    LDA #$02                    ; CFDD
    STA $07                     ; CFDF
    JSR QueueScreenBlock_2      ; CFE1
    JSR EndFrame                ; CFE4
LCFE7:
    JSR JmpReadPadsTwice        ; CFE7
    LDA PadPressed              ; CFEA
    AND #$80                    ; CFEC
    BEQ LCFE7                   ; CFEE
    JMP LD002                   ; CFF0
LCFF3:
    JSR JmpReadPadsTwice        ; CFF3
    LDA PadPressed              ; CFF6
    AND #$80                    ; CFF8
    BNE LD002                   ; CFFA
    JSR EndFrame                ; CFFC
    JMP LCFF3                   ; CFFF
LD002:
    JSR ScreenOff               ; D002
    RTS                         ; D005
LD006:
    .byte $CA,$CA,$CB,$CB,$CC,$CC,$CD,$CD
LD00E:
    .byte $C9,$C0,$C1,$C2,$C3,$C4,$C5,$C6,$C7,$C8
LD018:
    .byte $40,$40,$60,$80,$A0,$40,$60,$80,$A0,$40,$60,$80,$A0,$40,$60,$80
LD028:
    .byte $0C,$0D,$0E,$0F
LD02C:
    .byte $00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B
LD038:
    .byte $10,$30,$31,$32,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C,$3D,$3E
    .byte $3F,$40,$40,$4B,$B4
LD04D:
    .byte $84,$9C,$60,$60
LD051:
    .byte $2E
LD052:
    .byte $29,$2E,$29,$85,$7A,$86,$7A,$D6,$D0,$D6,$D0
LD05D:
    .byte $2D
LD05E:
    .byte $2A,$96,$91,$2A,$2A,$96,$96,$2E,$2A,$96,$91
LD069:
    .byte $4B,$A0,$A7,$A7,$AF,$AF,$AF,$B7,$B7,$BF
LD073:
    .byte $60,$60,$5C,$64,$58,$60,$68,$5C,$64,$60
LD07D:
    .byte $4B,$A0,$A7,$A7,$AF,$AF,$AF,$B7,$B7,$B7,$B7,$BF,$BF,$BF,$BF,$BF
LD08D:
    .byte $60,$60,$5C,$64,$58,$60,$68,$54,$5C,$64,$6C,$50,$58,$60,$68,$70
LD09D:
    .byte $00,$40
LD09F:
    .byte $00,$01,$02,$03,$04,$05,$06,$07,$08,$09
LD0A9:
    .byte $04,$04
LD0AB:
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04
LD0B5:
    .byte $0A,$6A
LD0B7:
    .byte $57,$56,$97,$96,$38,$37,$36,$35
LD0BF:
    .byte $02,$02
LD0C1:
    .byte $01,$01,$02,$02,$03,$03,$03,$03
LD0C9:
    .byte $0A,$0B,$01
LD0CC:
    .byte $01,$01,$02,$00
LD0D0:
    .byte $0B
LD0D1:
    .byte $08
LD0D2:
    .byte $07
LD0D3:
    .byte $06
LD0D4:
    .byte $07,$00
LD0D6:
    .byte $12
LD0D7:
    .byte $08
LD0D8:
    .byte $0A
LD0D9:
    .byte $09
LD0DA:
    .byte $0A,$00
LD0DC:
; data region $21D0DC-$21D0E0 (table): cup 2 settings, single bytes read by LDA $D0DC-$D0E0 at $A3B9-$A3D1 when cup $09C3 = 2
    .byte $15
LD0DD:
    .byte $0C
LD0DE:
    .byte $0B
LD0DF:
    .byte $0A
LD0E0:
    .byte $0B,$00
LD0E2:
; data region $21D0E2-$21D0E6 (table): cup 3 settings, single bytes read by LDA $D0E2-$D0E6 at $A3DD-$A3F5 when cup $09C3 = 3
    .byte $30
LD0E3:
    .byte $10
LD0E4:
    .byte $10
LD0E5:
    .byte $0F
LD0E6:
    .byte $10
LD0E7:
; data region $21D0E7-$21D0EE (table): cup target scores, LDA $D0E7,Y at $CE4B and $D0EB,Y at $CE66 with Y = cup $09C3 (0-3, reset to 0 at 4 by $CE98)
    .byte $02,$04,$06,$07
LD0EB:
    .byte $06,$04,$00,$05
LD0EF:
; data region $21D0EF-$21D10E (table): two 16-byte tables, LDA $D0EF,Y / $D0FF,Y at $CCC9/$CCCE with Y = ball number from $08F0,X (16 entries each, up to the next table)
    .byte $40,$40,$41,$42,$43,$44,$45,$46,$47,$48,$49,$4A,$4B,$4C,$4D,$4E
LD0FF:
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
LD10F:
; data region $21D10F-$21D12C (table): two 15-byte tables, LDA $D10F,X / $D11E,X at $CCD3/$CCD8, X = 0 to ball count $06B6 - 1 (15 entries each, up to the next table)
    .byte $47,$48,$49,$4A,$4B,$4C,$4D,$4E,$4F,$50,$67,$68,$69,$6A,$6B
LD11E:
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
LD12D:
; data region $21D12D-$21D174 (table): twelve 6-byte tables, LDA $D12D-$D16F,Y at $A209-$A2F1 inside loops with Y = $09CB from 0 to 5 (CMP #$06 at $A250, $A2AD, $A30A)
    .byte $04,$44,$84,$10,$50,$90
LD133:
    .byte $02,$02,$02,$02,$02,$02
LD139:
    .byte $00,$40,$80,$0C,$4C,$8C
LD13F:
    .byte $06,$06,$06,$06,$06,$06
LD145:
    .byte $04,$44,$84,$10,$50,$90
LD14B:
    .byte $01,$01,$01,$01,$01,$01
LD151:
    .byte $00,$40,$80,$0C,$4C,$8C
LD157:
    .byte $05,$05,$05,$05,$05,$05
LD15D:
    .byte $44,$84,$C4,$50,$90,$D0
LD163:
    .byte $00,$00,$00,$00,$00,$00
LD169:
    .byte $00,$40,$80,$0C,$4C,$8C
LD16F:
    .byte $04,$04,$04,$04,$04,$04
LD175:
; data region $21D175-$21D17A (table): six launch bytes pushed before the return-to-menu stub (LDA $D175,Y ... with Y = $00 set at $D17B)
    .byte $00
LD176:
    .byte $00
LD177:
    .byte $00
LD178:
    .byte $00
LD179:
    .byte $00
LD17A:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; D17B
    CLD                         ; D17D
    SEI                         ; D17E
    LDX #$FF                    ; D17F
    TXS                         ; D181
    LDA #$00                    ; D182
    STA PPUCTRL                 ; D184
    STA PPUMASK                 ; D187
    STA PPUSCROLL               ; D18A
    STA PPUSCROLL               ; D18D
    STA VT_TIMER_IRQOFF         ; D190
    LDA #$00                    ; D193
    STA SND_CHN                 ; D195
    LDA #$C0                    ; D198
    STA JOY2                    ; D19A
LD19D:
    LDA PPUSTATUS               ; D19D
    BMI LD19D                   ; D1A0
LD1A2:
    LDA PPUSTATUS               ; D1A2
    BPL LD1A2                   ; D1A5
    LDA #$3F                    ; D1A7
    STA PPUADDR                 ; D1A9
    LDA #$00                    ; D1AC
    STA PPUADDR                 ; D1AE
    LDX #$00                    ; D1B1
LD1B3:
    LDA #$0E                    ; D1B3
    STA PPUDATA                 ; D1B5
    INX                         ; D1B8
    BNE LD1B3                   ; D1B9
    TYA                         ; D1BB
    PHA                         ; D1BC
    LDA LD175,Y                 ; D1BD
    PHA                         ; D1C0
    LDA LD176,Y                 ; D1C1
    PHA                         ; D1C4
    LDA LD177,Y                 ; D1C5
    PHA                         ; D1C8
    LDA LD178,Y                 ; D1C9
    PHA                         ; D1CC
    LDA LD179,Y                 ; D1CD
    PHA                         ; D1D0
    LDA LD17A,Y                 ; D1D1
    PHA                         ; D1D4
    LDX #$00                    ; D1D5
LD1D7:
    LDA LD1E9,X                 ; D1D7
    STA $0100,X                 ; D1DA
    INX                         ; D1DD
    TXA                         ; D1DE
    CLC                         ; D1DF
    ADC #$E9                    ; D1E0
    CMP #$15                    ; D1E2
    BNE LD1D7                   ; D1E4
    JMP $0100                   ; D1E6
LD1E9:
; data region $21D1E9-$21D214 (code): return-to-menu stub: 44 bytes copied to $0100 by the loop at $D1D5 (X = 0 to $2B, LDA $D1E9,X) and run there by JMP $0100
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF
LD215:
    .byte $00,$01,$04,$09,$10,$19,$24,$31,$40
LD21E:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00
LD227:
    .byte $00,$20,$12,$0D,$09,$08,$06,$05,$05
LD230:
    .byte $00,$00,$20,$17,$12,$0F,$0D,$0B,$09
LD239:
    .byte $00,$00,$00,$20,$1A,$15,$12,$10,$0E
LD242:
    .byte $00,$00,$00,$00,$20,$1B,$17,$15,$12
LD24B:
    .byte $00,$00,$00,$00,$00,$20,$1C,$19,$16
LD254:
    .byte $00,$00,$00,$00,$00,$01,$01,$01,$01,$02,$02,$02,$02,$03,$03,$03
LD264:
    .addr LD284                 ; D264
    .addr LD2C4                 ; D266
    .addr LD304                 ; D268
    .addr LD344                 ; D26A
    .addr LD384                 ; D26C
    .addr LD2C4                 ; D26E
    .addr LD304                 ; D270
    .addr LD344                 ; D272
    .addr LD384                 ; D274
    .addr LD2C4                 ; D276
    .addr LD304                 ; D278
    .addr LD344                 ; D27A
    .addr LD384                 ; D27C
    .addr LD2C4                 ; D27E
    .addr LD304                 ; D280
    .addr LD344                 ; D282
LD284:
    .byte $10,$11,$12,$13,$14,$15,$16,$17,$28,$29,$2A,$2B,$2C,$2D,$2E,$2F
    .byte $18,$1F,$1E,$1D,$1C,$1B,$1A,$19,$20,$21,$22,$23,$24,$25,$26,$27
    .byte $10,$17,$16,$15,$14,$13,$12,$11,$28,$2F,$2E,$2D,$2C,$2B,$2A,$29
    .byte $18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$27,$26,$25,$24,$23,$22,$21
LD2C4:
    .byte $40,$41,$42,$43,$44,$45,$46,$47,$58,$59,$5A,$5B,$5C,$5D,$5E,$5F
    .byte $48,$4F,$4E,$4D,$4C,$4B,$4A,$49,$50,$51,$52,$53,$54,$55,$56,$57
    .byte $40,$47,$46,$45,$44,$43,$42,$41,$58,$5F,$5E,$5D,$5C,$5B,$5A,$59
    .byte $48,$49,$4A,$4B,$4C,$4D,$4E,$4F,$50,$57,$56,$55,$54,$53,$52,$51
LD304:
    .byte $60,$61,$62,$63,$64,$65,$66,$67,$78,$79,$7A,$7B,$7C,$7D,$7E,$7F
    .byte $68,$6F,$6E,$6D,$6C,$6B,$6A,$69,$70,$71,$72,$73,$74,$75,$76,$77
    .byte $60,$67,$66,$65,$64,$63,$62,$61,$78,$7F,$7E,$7D,$7C,$7B,$7A,$79
    .byte $68,$69,$6A,$6B,$6C,$6D,$6E,$6F,$70,$77,$76,$75,$74,$73,$72,$71
LD344:
    .byte $80,$81,$82,$83,$84,$85,$86,$87,$98,$99,$9A,$9B,$9C,$9D,$9E,$9F
    .byte $88,$8F,$8E,$8D,$8C,$8B,$8A,$89,$90,$91,$92,$93,$94,$95,$96,$97
    .byte $80,$87,$86,$85,$84,$83,$82,$81,$98,$9F,$9E,$9D,$9C,$9B,$9A,$99
    .byte $88,$89,$8A,$8B,$8C,$8D,$8E,$8F,$90,$97,$96,$95,$94,$93,$92,$91
LD384:
    .incbin "baserom.bin", $21D384, $0C7C   ; 1% drawn as graphics, 1% read by CPU
