; Pool Pro -- bank $10E, file $21C000-$21DFFF, CPU $C000-$DFFF
; code 3403 bytes, CPU data 1621, graphics 108, untouched 3423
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
    LDA AbsDeltaX               ; C363
    CMP #$00                    ; C366
    BNE LC376                   ; C368
    LDY AbsDeltaY               ; C36A
    LDA LD21E,Y                 ; C36D
    STA CollisionAngle          ; C370
    JMP LC3BF                   ; C373
LC376:
    CMP #$01                    ; C376
    BNE LC386                   ; C378
    LDY AbsDeltaY               ; C37A
    LDA LD227,Y                 ; C37D
    STA CollisionAngle          ; C380
    JMP LC3BF                   ; C383
LC386:
    CMP #$02                    ; C386
    BNE LC396                   ; C388
    LDY AbsDeltaY               ; C38A
    LDA LD230,Y                 ; C38D
    STA CollisionAngle          ; C390
    JMP LC3BF                   ; C393
LC396:
    CMP #$03                    ; C396
    BNE LC3A6                   ; C398
    LDY AbsDeltaY               ; C39A
    LDA LD239,Y                 ; C39D
    STA CollisionAngle          ; C3A0
    JMP LC3BF                   ; C3A3
LC3A6:
    CMP #$04                    ; C3A6
    BNE LC3B6                   ; C3A8
    LDY AbsDeltaY               ; C3AA
    LDA LD242,Y                 ; C3AD
    STA CollisionAngle          ; C3B0
    JMP LC3BF                   ; C3B3
LC3B6:
    LDY AbsDeltaY               ; C3B6
    LDA LD24B,Y                 ; C3B9
    STA CollisionAngle          ; C3BC
LC3BF:
    LDA #$40                    ; C3BF
    SEC                         ; C3C1
    SBC CollisionAngle          ; C3C2
    STA CollisionAngle          ; C3C5
TurnCollidingBalls:
; by the relative position of the two balls adds or subtracts angle $0692 to both directions $06E0/$06E8 (wrapping), $0699 = side; then the new velocities; ends at $BDB9 for the next pair or $B644
    LDA PairXB                  ; C3C8
    CMP PairXA                  ; C3CB
    BCC LC442                   ; C3CE
    BEQ LC442                   ; C3D0
    LDA PairYB                  ; C3D2
    CMP PairYA                  ; C3D5
    BCS LC426                   ; C3D8
    LDA #$FF                    ; C3DA
    STA CollisionSide           ; C3DC
    LDA PairDirB                ; C3DF
    SEC                         ; C3E2
    SBC CollisionAngle          ; C3E3
    BCS LC3FE                   ; C3E6
    STA PairDirB                ; C3E8
    LDA PairDirB                ; C3EB
    BPL LC3F8                   ; C3EE
    EOR #$FF                    ; C3F0
    STA PairDirB                ; C3F2
    INC PairDirB                ; C3F5
LC3F8:
    LDA #$FF                    ; C3F8
    SEC                         ; C3FA
    SBC PairDirB                ; C3FB
LC3FE:
    STA PairDirB                ; C3FE
    LDA PairDirA                ; C401
    SEC                         ; C404
    SBC CollisionAngle          ; C405
    BCS LC420                   ; C408
    STA PairDirA                ; C40A
    LDA PairDirA                ; C40D
    BPL LC41A                   ; C410
    EOR #$FF                    ; C412
    STA PairDirA                ; C414
    INC PairDirA                ; C417
LC41A:
    LDA #$FF                    ; C41A
    SEC                         ; C41C
    SBC PairDirA                ; C41D
LC420:
    STA PairDirA                ; C420
    JMP LC4B8                   ; C423
LC426:
    LDA #$00                    ; C426
    STA CollisionSide           ; C428
    LDA PairDirB                ; C42B
    CLC                         ; C42E
    ADC CollisionAngle          ; C42F
    STA PairDirB                ; C432
    LDA PairDirA                ; C435
    CLC                         ; C438
    ADC CollisionAngle          ; C439
    STA PairDirA                ; C43C
    JMP LC4B8                   ; C43F
LC442:
    LDA PairYB                  ; C442
    CMP PairYA                  ; C445
    BCC LC496                   ; C448
    LDA #$FF                    ; C44A
    STA CollisionSide           ; C44C
    LDA PairDirB                ; C44F
    SEC                         ; C452
LC453:
    SBC CollisionAngle          ; C453
LC456:
    BCS LC46E                   ; C456
    STA PairDirB                ; C458
    LDA PairDirB                ; C45B
    BPL LC468                   ; C45E
    EOR #$FF                    ; C460
    STA PairDirB                ; C462
    INC PairDirB                ; C465
LC468:
    LDA #$FF                    ; C468
    SEC                         ; C46A
    SBC PairDirB                ; C46B
LC46E:
    STA PairDirB                ; C46E
    LDA PairDirA                ; C471
    SEC                         ; C474
    SBC CollisionAngle          ; C475
    BCS LC490                   ; C478
    STA PairDirA                ; C47A
    LDA PairDirA                ; C47D
    BPL LC48A                   ; C480
    EOR #$FF                    ; C482
    STA PairDirA                ; C484
    INC PairDirA                ; C487
LC48A:
    LDA #$FF                    ; C48A
    SEC                         ; C48C
    SBC PairDirA                ; C48D
LC490:
    STA PairDirA                ; C490
    JMP LC4B8                   ; C493
LC496:
    LDA #$00                    ; C496
    STA CollisionSide           ; C498
    LDA PairDirB                ; C49B
    CLC                         ; C49E
    ADC CollisionAngle          ; C49F
    STA PairDirB                ; C4A2
    LDA PairDirA                ; C4A5
    CLC                         ; C4A8
    ADC CollisionAngle          ; C4A9
    STA PairDirA                ; C4AC
    LDA PairDirB                ; C4AF
    STA DirectionCopy           ; C4B2
    JMP LC4B8                   ; C4B5
LC4B8:
    LDA PairDirB                ; C4B8
    BMI LC4DD                   ; C4BB
    BNE LC4C5                   ; C4BD
    INC PairDirB                ; C4BF
    LDA PairDirB                ; C4C2
LC4C5:
    CLC                         ; C4C5
    ADC PairDirB                ; C4C6
    STA $00                     ; C4C9
    LDY $00                     ; C4CB
    LDA LE201,Y                 ; C4CD
    STA StepSpeedX              ; C4D0
    INY                         ; C4D3
    LDA LE201,Y                 ; C4D4
    STA ComponentSigns          ; C4D7
    JMP LC4F5                   ; C4DA
LC4DD:
    LDA PairDirB                ; C4DD
    CLC                         ; C4E0
    ADC PairDirB                ; C4E1
    STA $00                     ; C4E4
    LDY $00                     ; C4E6
    LDA LE301,Y                 ; C4E8
    STA StepSpeedX              ; C4EB
    INY                         ; C4EE
    LDA LE301,Y                 ; C4EF
    STA ComponentSigns          ; C4F2
LC4F5:
    LDA ComponentSigns          ; C4F5
    BPL LC502                   ; C4F8
    LDA StepSpeedX              ; C4FA
    EOR #$FF                    ; C4FD
    STA StepSpeedX              ; C4FF
LC502:
    LDA PairSpeedB              ; C502
    STA $01                     ; C505
    LDA #$00                    ; C507
    STA MulProduct              ; C509
    LDY #$08                    ; C50C
LC50E:
    LSR $01                     ; C50E
    BCC LC516                   ; C510
    CLC                         ; C512
    ADC StepSpeedX              ; C513
LC516:
    ROR A                       ; C516
    ROR MulProduct              ; C517
    DEY                         ; C51A
    BNE LC50E                   ; C51B
    STA MulProduct+1            ; C51D
    LDY #$01                    ; C520
    LDA MulProduct,Y            ; C522
    STA VelocityBX              ; C525
    LDA PairDirB                ; C528
    BMI LC545                   ; C52B
    CLC                         ; C52D
    ADC PairDirB                ; C52E
    STA $00                     ; C531
    LDY $00                     ; C533
    LDA LE001,Y                 ; C535
    STA StepSpeedY              ; C538
    INY                         ; C53B
    LDA LE001,Y                 ; C53C
    STA ComponentSigns+1        ; C53F
    JMP LC567                   ; C542
LC545:
    LDA PairDirB                ; C545
    CMP #$28                    ; C548
    BNE LC552                   ; C54A
    INC PairDirB                ; C54C
    LDA PairDirB                ; C54F
LC552:
    CLC                         ; C552
    ADC PairDirB                ; C553
    STA $00                     ; C556
    LDY $00                     ; C558
    LDA LE101,Y                 ; C55A
    STA StepSpeedY              ; C55D
    INY                         ; C560
    LDA LE101,Y                 ; C561
    STA ComponentSigns+1        ; C564
LC567:
    LDA ComponentSigns+1        ; C567
    BPL LC574                   ; C56A
    LDA StepSpeedY              ; C56C
    EOR #$FF                    ; C56F
    STA StepSpeedY              ; C571
LC574:
    LDA PairSpeedB              ; C574
    STA $01                     ; C577
    LDA #$00                    ; C579
    STA MulProduct              ; C57B
    LDY #$08                    ; C57E
LC580:
    LSR $01                     ; C580
    BCC LC588                   ; C582
    CLC                         ; C584
    ADC StepSpeedY              ; C585
LC588:
    ROR A                       ; C588
    ROR MulProduct              ; C589
    DEY                         ; C58C
    BNE LC580                   ; C58D
    STA MulProduct+1            ; C58F
    LDY #$01                    ; C592
    LDA MulProduct,Y            ; C594
    STA VelocityBY              ; C597
    LDA PairDirA                ; C59A
    BMI LC5BF                   ; C59D
    BNE LC5A7                   ; C59F
    INC PairDirA                ; C5A1
    LDA PairDirA                ; C5A4
LC5A7:
    CLC                         ; C5A7
    ADC PairDirA                ; C5A8
    STA $00                     ; C5AB
    LDY $00                     ; C5AD
    LDA LE201,Y                 ; C5AF
    STA StepSpeedX              ; C5B2
    INY                         ; C5B5
    LDA LE201,Y                 ; C5B6
    STA ComponentSigns+2        ; C5B9
    JMP LC5D7                   ; C5BC
LC5BF:
    LDA PairDirA                ; C5BF
    CLC                         ; C5C2
    ADC PairDirA                ; C5C3
    STA $00                     ; C5C6
    LDY $00                     ; C5C8
    LDA LE301,Y                 ; C5CA
    STA StepSpeedX              ; C5CD
    INY                         ; C5D0
    LDA LE301,Y                 ; C5D1
    STA ComponentSigns+2        ; C5D4
LC5D7:
    LDA ComponentSigns+2        ; C5D7
    BPL LC5E4                   ; C5DA
    LDA StepSpeedX              ; C5DC
    EOR #$FF                    ; C5DF
    STA StepSpeedX              ; C5E1
LC5E4:
    LDA PairSpeedA              ; C5E4
    STA $01                     ; C5E7
    LDA #$00                    ; C5E9
    STA MulProduct              ; C5EB
    LDY #$08                    ; C5EE
LC5F0:
    LSR $01                     ; C5F0
    BCC LC5F8                   ; C5F2
    CLC                         ; C5F4
    ADC StepSpeedX              ; C5F5
LC5F8:
    ROR A                       ; C5F8
    ROR MulProduct              ; C5F9
    DEY                         ; C5FC
    BNE LC5F0                   ; C5FD
    STA MulProduct+1            ; C5FF
    LDY #$01                    ; C602
    LDA MulProduct,Y            ; C604
    STA VelocityAX              ; C607
    LDA PairDirA                ; C60A
    BMI LC627                   ; C60D
    CLC                         ; C60F
    ADC PairDirA                ; C610
    STA $00                     ; C613
    LDY $00                     ; C615
    LDA LE001,Y                 ; C617
    STA StepSpeedY              ; C61A
    INY                         ; C61D
    LDA LE001,Y                 ; C61E
    STA ComponentSigns+3        ; C621
    JMP LC649                   ; C624
LC627:
    LDA PairDirA                ; C627
    CMP #$40                    ; C62A
    BNE LC634                   ; C62C
    INC PairDirA                ; C62E
    LDA PairDirA                ; C631
LC634:
    CLC                         ; C634
    ADC PairDirA                ; C635
    STA $00                     ; C638
    LDY $00                     ; C63A
    LDA LE101,Y                 ; C63C
    STA StepSpeedY              ; C63F
    INY                         ; C642
    LDA LE101,Y                 ; C643
    STA ComponentSigns+3        ; C646
LC649:
    LDA ComponentSigns+3        ; C649
    BPL LC656                   ; C64C
    LDA StepSpeedY              ; C64E
    EOR #$FF                    ; C651
    STA StepSpeedY              ; C653
LC656:
    LDA PairSpeedA              ; C656
    STA $01                     ; C659
    LDA #$00                    ; C65B
    STA MulProduct              ; C65D
    LDY #$08                    ; C660
LC662:
    LSR $01                     ; C662
    BCC LC66A                   ; C664
    CLC                         ; C666
    ADC StepSpeedY              ; C667
LC66A:
    ROR A                       ; C66A
    ROR MulProduct              ; C66B
    DEY                         ; C66E
    BNE LC662                   ; C66F
    STA MulProduct+1            ; C671
    LDY #$01                    ; C674
    LDA MulProduct,Y            ; C676
    STA VelocityAY              ; C679
    JMP LC67F                   ; C67C
LC67F:
    LDA #$00                    ; C67F
    CMP VelocityBY              ; C681
    BEQ LC690                   ; C684
    LDA #$00                    ; C686
    CMP VelocityAX              ; C688
    BEQ LC6B0                   ; C68B
    JMP LC6CD                   ; C68D
LC690:
    LDA VelocityAX              ; C690
    STA AbsDeltaX               ; C693
    LDA PairXB                  ; C696
    CMP PairXA                  ; C699
    BCC LC6A8                   ; C69C
    BEQ LC6A8                   ; C69E
    LDA #$00                    ; C6A0
    STA NewDirectionB           ; C6A2
    JMP LC834                   ; C6A5
LC6A8:
    LDA #$80                    ; C6A8
    STA NewDirectionB           ; C6AA
    JMP LC834                   ; C6AD
LC6B0:
    LDA VelocityBY              ; C6B0
    STA AbsDeltaX               ; C6B3
    LDA #$80                    ; C6B6
    CMP PairDirB                ; C6B8
    BCC LC6C5                   ; C6BB
    LDA #$40                    ; C6BD
    STA NewDirectionB           ; C6BF
    JMP LC834                   ; C6C2
LC6C5:
    LDA #$C0                    ; C6C5
    STA NewDirectionB           ; C6C7
    JMP LC834                   ; C6CA
LC6CD:
    LDA VelocityBY              ; C6CD
    CMP VelocityAX              ; C6D0
    BCS LC734                   ; C6D3
    LDA VelocityBY              ; C6D5
    CMP #$00                    ; C6D8
    BNE LC6E8                   ; C6DA
    LDY VelocityAX              ; C6DC
    LDA LD21E,Y                 ; C6DF
    STA ComponentAngle          ; C6E2
    JMP LC799                   ; C6E5
LC6E8:
    CMP #$01                    ; C6E8
    BNE LC6F8                   ; C6EA
    LDY VelocityAX              ; C6EC
    LDA LD227,Y                 ; C6EF
    STA ComponentAngle          ; C6F2
    JMP LC799                   ; C6F5
LC6F8:
    CMP #$02                    ; C6F8
    BNE LC708                   ; C6FA
    LDY VelocityAX              ; C6FC
    LDA LD230,Y                 ; C6FF
    STA ComponentAngle          ; C702
    JMP LC799                   ; C705
LC708:
    CMP #$03                    ; C708
    BNE LC718                   ; C70A
    LDY VelocityAX              ; C70C
    LDA LD239,Y                 ; C70F
    STA ComponentAngle          ; C712
    JMP LC799                   ; C715
LC718:
; data region $21C718-$21C718 (code): bank 10E $C718: opcode of CMP #$04 at $C718, the target of BNE $C718 at $C70A (decoded code, after CMP #$03 at $C708; the chain of compares before it always ended earlier in the recordings); the read flag in the log is only the discarded read of the page-crossing BCC at $C7FA; the bytes after it are noted at $C719
    CMP #$04                    ; C718
    BNE LC728                   ; C71A
    LDY VelocityAX              ; C71C
    LDA LD242,Y                 ; C71F
    STA ComponentAngle          ; C722
    JMP LC799                   ; C725
LC728:
    LDY VelocityAX              ; C728
    LDA LD24B,Y                 ; C72B
    STA ComponentAngle          ; C72E
    JMP LC799                   ; C731
LC734:
    LDA VelocityAX              ; C734
    CMP #$00                    ; C737
    BNE LC747                   ; C739
    LDY VelocityBY              ; C73B
    LDA LD21E,Y                 ; C73E
    STA ComponentAngle          ; C741
    JMP LC790                   ; C744
LC747:
    CMP #$01                    ; C747
    BNE LC757                   ; C749
    LDY VelocityBY              ; C74B
    LDA LD227,Y                 ; C74E
    STA ComponentAngle          ; C751
    JMP LC790                   ; C754
LC757:
    CMP #$02                    ; C757
    BNE LC767                   ; C759
    LDY VelocityBY              ; C75B
    LDA LD230,Y                 ; C75E
    STA ComponentAngle          ; C761
    JMP LC790                   ; C764
LC767:
    CMP #$03                    ; C767
    BNE LC777                   ; C769
    LDY VelocityBY              ; C76B
    LDA LD239,Y                 ; C76E
    STA ComponentAngle          ; C771
    JMP LC790                   ; C774
LC777:
    CMP #$04                    ; C777
    BNE LC787                   ; C779
    LDY VelocityBY              ; C77B
    LDA LD242,Y                 ; C77E
    STA ComponentAngle          ; C781
    JMP LC790                   ; C784
LC787:
    LDY VelocityBY              ; C787
    LDA LD24B,Y                 ; C78A
    STA ComponentAngle          ; C78D
LC790:
    LDA #$40                    ; C790
    SEC                         ; C792
    SBC ComponentAngle          ; C793
    STA ComponentAngle          ; C796
LC799:
    LDA ComponentAngle          ; C799
    CLC                         ; C79C
    ADC ComponentAngle          ; C79D
    STA $00                     ; C7A0
    LDY $00                     ; C7A2
    LDA LE001,Y                 ; C7A4
    STA StepSpeedY              ; C7A7
    LDA StepSpeedY              ; C7AA
    EOR #$FF                    ; C7AD
    STA StepSpeedY              ; C7AF
    LDA #$00                    ; C7B2
    STA DivQuotient             ; C7B4
    LDA VelocityBY              ; C7B7
    LDY #$01                    ; C7BA
    STA DivQuotient,Y           ; C7BC
    LDA #$00                    ; C7BF
    STA DistSquare              ; C7C1
    LDY #$10                    ; C7C4
    CLC                         ; C7C6
    ROL DivQuotient             ; C7C7
    ROL DivQuotient+1           ; C7CA
LC7CD:
    ROL DistSquare              ; C7CD
    BCS LC7DA                   ; C7D0
    LDA DistSquare              ; C7D2
    CMP StepSpeedY              ; C7D5
    BCC LC7E4                   ; C7D8
LC7DA:
    LDA DistSquare              ; C7DA
    SBC StepSpeedY              ; C7DD
    STA DistSquare              ; C7E0
    SEC                         ; C7E3
LC7E4:
    ROL DivQuotient             ; C7E4
    ROL DivQuotient+1           ; C7E7
    DEY                         ; C7EA
    BNE LC7CD                   ; C7EB
    LDA DivQuotient             ; C7ED
    STA AbsDeltaX               ; C7F0
    STA $00                     ; C7F3
    LDA #$80                    ; C7F5
    CMP ComponentSigns+2        ; C7F7
    BCC LC818                   ; C7FA
    LDA #$80                    ; C7FC
    CMP ComponentSigns+1        ; C7FE
    BCS LC80C                   ; C801
    LDA ComponentAngle          ; C803
    STA NewDirectionB           ; C806
    JMP LC834                   ; C809
LC80C:
    LDA #$FF                    ; C80C
    SEC                         ; C80E
    SBC ComponentAngle          ; C80F
    STA NewDirectionB           ; C812
    JMP LC834                   ; C815
LC818:
    LDA #$80                    ; C818
    CMP ComponentSigns+1        ; C81A
    BCS LC82B                   ; C81D
    LDA #$80                    ; C81F
    SEC                         ; C821
    SBC ComponentAngle          ; C822
    STA NewDirectionB           ; C825
    JMP LC834                   ; C828
LC82B:
    LDA #$80                    ; C82B
    CLC                         ; C82D
    ADC ComponentAngle          ; C82E
    STA NewDirectionB           ; C831
LC834:
    LDA #$80                    ; C834
    CMP CollisionSide           ; C836
    BCC LC848                   ; C839
    LDA NewDirectionB           ; C83B
    SEC                         ; C83E
    SBC CollisionAngle          ; C83F
    STA NewDirectionB           ; C842
    JMP LC855                   ; C845
LC848:
    LDA NewDirectionB           ; C848
    CLC                         ; C84B
    ADC CollisionAngle          ; C84C
    STA NewDirectionB           ; C84F
    JMP LC855                   ; C852
LC855:
    LDA #$00                    ; C855
    CMP VelocityAY              ; C857
    BEQ LC866                   ; C85A
    LDA #$00                    ; C85C
    CMP VelocityBX              ; C85E
    BEQ LC884                   ; C861
    JMP LC8A1                   ; C863
LC866:
    LDA VelocityBX              ; C866
    STA MulProduct              ; C869
    LDA PairXA                  ; C86C
    CMP PairXB                  ; C86F
    BCC LC87C                   ; C872
    LDA #$00                    ; C874
    STA NewDirectionA           ; C876
    JMP LCA0B                   ; C879
LC87C:
    LDA #$80                    ; C87C
    STA NewDirectionA           ; C87E
    JMP LCA0B                   ; C881
LC884:
    LDA VelocityAY              ; C884
    STA MulProduct              ; C887
    LDA #$80                    ; C88A
    CMP PairDirA                ; C88C
    BCC LC899                   ; C88F
    LDA #$40                    ; C891
    STA NewDirectionA           ; C893
    JMP LCA0B                   ; C896
LC899:
    LDA #$C0                    ; C899
    STA NewDirectionA           ; C89B
    JMP LCA0B                   ; C89E
LC8A1:
    LDA VelocityAY              ; C8A1
    CMP VelocityBX              ; C8A4
    BCS LC908                   ; C8A7
    LDA VelocityAY              ; C8A9
    CMP #$00                    ; C8AC
    BNE LC8BC                   ; C8AE
    LDY VelocityBX              ; C8B0
    LDA LD21E,Y                 ; C8B3
    STA ComponentAngle          ; C8B6
    JMP LC96D                   ; C8B9
LC8BC:
    CMP #$01                    ; C8BC
    BNE LC8CC                   ; C8BE
    LDY VelocityBX              ; C8C0
    LDA LD227,Y                 ; C8C3
    STA ComponentAngle          ; C8C6
    JMP LC96D                   ; C8C9
LC8CC:
    CMP #$02                    ; C8CC
    BNE LC8DC                   ; C8CE
    LDY VelocityBX              ; C8D0
    LDA LD230,Y                 ; C8D3
    STA ComponentAngle          ; C8D6
    JMP LC96D                   ; C8D9
LC8DC:
    CMP #$03                    ; C8DC
    BNE LC8EC                   ; C8DE
    LDY VelocityBX              ; C8E0
    LDA LD239,Y                 ; C8E3
    STA ComponentAngle          ; C8E6
    JMP LC96D                   ; C8E9
LC8EC:
    CMP #$04                    ; C8EC
    BNE LC8FC                   ; C8EE
    LDY VelocityBX              ; C8F0
    LDA LD242,Y                 ; C8F3
    STA ComponentAngle          ; C8F6
    JMP LC96D                   ; C8F9
LC8FC:
    LDY VelocityBX              ; C8FC
    LDA LD24B,Y                 ; C8FF
    STA ComponentAngle          ; C902
    JMP LC96D                   ; C905
LC908:
    LDA VelocityBX              ; C908
    CMP #$00                    ; C90B
    BNE LC91B                   ; C90D
    LDY VelocityAY              ; C90F
    LDA LD21E,Y                 ; C912
    STA ComponentAngle          ; C915
    JMP LC964                   ; C918
LC91B:
    CMP #$01                    ; C91B
    BNE LC92B                   ; C91D
    LDY VelocityAY              ; C91F
    LDA LD227,Y                 ; C922
    STA ComponentAngle          ; C925
    JMP LC964                   ; C928
LC92B:
    CMP #$02                    ; C92B
    BNE LC93B                   ; C92D
    LDY VelocityAY              ; C92F
    LDA LD230,Y                 ; C932
    STA ComponentAngle          ; C935
    JMP LC964                   ; C938
LC93B:
    CMP #$03                    ; C93B
    BNE LC94B                   ; C93D
    LDY VelocityAY              ; C93F
    LDA LD239,Y                 ; C942
    STA ComponentAngle          ; C945
    JMP LC964                   ; C948
LC94B:
    CMP #$04                    ; C94B
    BNE LC95B                   ; C94D
    LDY VelocityAY              ; C94F
    LDA LD242,Y                 ; C952
    STA ComponentAngle          ; C955
    JMP LC964                   ; C958
LC95B:
    LDY VelocityAY              ; C95B
    LDA LD24B,Y                 ; C95E
    STA ComponentAngle          ; C961
LC964:
    LDA #$40                    ; C964
    SEC                         ; C966
    SBC ComponentAngle          ; C967
    STA ComponentAngle          ; C96A
LC96D:
    LDA ComponentAngle          ; C96D
    CLC                         ; C970
    ADC ComponentAngle          ; C971
    STA $00                     ; C974
    LDY $00                     ; C976
    LDA LE001,Y                 ; C978
    STA StepSpeedY              ; C97B
    LDA StepSpeedY              ; C97E
    EOR #$FF                    ; C981
    STA StepSpeedY              ; C983
    LDA #$00                    ; C986
    STA DivQuotient             ; C988
    LDA VelocityAY              ; C98B
    LDY #$01                    ; C98E
    STA DivQuotient,Y           ; C990
    LDA #$00                    ; C993
    STA DistSquare              ; C995
    LDY #$10                    ; C998
    CLC                         ; C99A
    ROL DivQuotient             ; C99B
    ROL DivQuotient+1           ; C99E
LC9A1:
    ROL DistSquare              ; C9A1
    BCS LC9AE                   ; C9A4
    LDA DistSquare              ; C9A6
    CMP StepSpeedY              ; C9A9
    BCC LC9B8                   ; C9AC
LC9AE:
    LDA DistSquare              ; C9AE
    SBC StepSpeedY              ; C9B1
    STA DistSquare              ; C9B4
    SEC                         ; C9B7
LC9B8:
    ROL DivQuotient             ; C9B8
    ROL DivQuotient+1           ; C9BB
    DEY                         ; C9BE
    BNE LC9A1                   ; C9BF
    LDA DivQuotient             ; C9C1
    STA MulProduct              ; C9C4
    STA $00                     ; C9C7
    LDA #$80                    ; C9C9
    CMP ComponentSigns          ; C9CB
    BCC LC9EC                   ; C9CE
    LDA #$80                    ; C9D0
    CMP ComponentSigns+3        ; C9D2
    BCS LC9E0                   ; C9D5
    LDA ComponentAngle          ; C9D7
    STA NewDirectionA           ; C9DA
    JMP LCA0B                   ; C9DD
LC9E0:
    LDA #$FF                    ; C9E0
    SEC                         ; C9E2
    SBC ComponentAngle          ; C9E3
    STA NewDirectionA           ; C9E6
    JMP LCA0B                   ; C9E9
LC9EC:
    LDA #$80                    ; C9EC
    CMP ComponentSigns+3        ; C9EE
    BCS LC9FF                   ; C9F1
    LDA #$80                    ; C9F3
    SEC                         ; C9F5
    SBC ComponentAngle          ; C9F6
    STA NewDirectionA           ; C9F9
    JMP LCA0B                   ; C9FC
LC9FF:
    LDA #$80                    ; C9FF
    CLC                         ; CA01
    ADC ComponentAngle          ; CA02
    STA NewDirectionA           ; CA05
    JMP LCA0B                   ; CA08
LCA0B:
    LDA #$80                    ; CA0B
    CMP CollisionSide           ; CA0D
    BCC LCA1F                   ; CA10
    LDA NewDirectionA           ; CA12
    SEC                         ; CA15
    SBC CollisionAngle          ; CA16
    STA NewDirectionA           ; CA19
    JMP LCA29                   ; CA1C
LCA1F:
    LDA NewDirectionA           ; CA1F
    CLC                         ; CA22
    ADC CollisionAngle          ; CA23
    STA NewDirectionA           ; CA26
LCA29:
    LDX LoopBall                ; CA29
    LDY Temp                    ; CA2C
    LDA DirectionCopy           ; CA2F
    CMP #$21                    ; CA32
    BCC LCA40                   ; CA34
    LDA AbsDeltaX               ; CA36
    CMP #$03                    ; CA39
    BCC LCA40                   ; CA3B
    INC MulProduct              ; CA3D
LCA40:
    LDA ShotContact             ; CA40
    CMP ContactBoostLimit       ; CA43
    BCS LCA80                   ; CA46
    INC ShotContact             ; CA48
    INC AbsDeltaX               ; CA4B
    INC MulProduct              ; CA4E
    INC MulProduct              ; CA51
    LDA NewDirectionA           ; CA54
    CMP #$80                    ; CA57
    BCC LCA63                   ; CA59
    SBC #$05                    ; CA5B
    STA NewDirectionA           ; CA5D
    JMP LCA68                   ; CA60
LCA63:
    ADC #$05                    ; CA63
    STA NewDirectionA           ; CA65
LCA68:
    LDA AbsDeltaX               ; CA68
    CMP #$06                    ; CA6B
    BCC LCA74                   ; CA6D
    LDA #$05                    ; CA6F
    STA AbsDeltaX               ; CA71
LCA74:
    LDA MulProduct              ; CA74
    CMP #$06                    ; CA77
    BCC LCA80                   ; CA79
    LDA #$05                    ; CA7B
    STA MulProduct              ; CA7D
LCA80:
    LDA MulProduct              ; CA80
    CMP #$00                    ; CA83
    BNE LCA91                   ; CA85
    LDA AbsDeltaX               ; CA87
    CMP #$02                    ; CA8A
    BCS LCA91                   ; CA8C
    INC MulProduct              ; CA8E
LCA91:
    LDA NewDirectionB           ; CA91
    STA BallDirection,X         ; CA94
    LDA AbsDeltaX               ; CA97
    STA BallSpeed,X             ; CA9A
    LDA NewDirectionA           ; CA9D
    STA BallDirection,Y         ; CAA0
    LDA MulProduct              ; CAA3
    STA BallSpeed,Y             ; CAA6
    LDA BallDirection,X         ; CAA9
    CMP #$F0                    ; CAAC
    BCC LCAB3                   ; CAAE
    JMP LCAB7                   ; CAB0
LCAB3:
    CMP #$10                    ; CAB3
    BCS LCABF                   ; CAB5
LCAB7:
    LDA #$00                    ; CAB7
    STA BallSpriteDir,X         ; CAB9
    JMP LCB0C                   ; CABC
LCABF:
    CMP #$30                    ; CABF
    BCS LCACB                   ; CAC1
    LDA #$08                    ; CAC3
    STA BallSpriteDir,X         ; CAC5
    JMP LCB0C                   ; CAC8
LCACB:
    CMP #$50                    ; CACB
    BCS LCAD7                   ; CACD
    LDA #$10                    ; CACF
    STA BallSpriteDir,X         ; CAD1
    JMP LCB0C                   ; CAD4
LCAD7:
    CMP #$70                    ; CAD7
    BCS LCAE3                   ; CAD9
    LDA #$18                    ; CADB
    STA BallSpriteDir,X         ; CADD
    JMP LCB0C                   ; CAE0
LCAE3:
    CMP #$90                    ; CAE3
    BCS LCAEF                   ; CAE5
    LDA #$20                    ; CAE7
    STA BallSpriteDir,X         ; CAE9
    JMP LCB0C                   ; CAEC
LCAEF:
    CMP #$B0                    ; CAEF
    BCS LCAFB                   ; CAF1
    LDA #$28                    ; CAF3
    STA BallSpriteDir,X         ; CAF5
    JMP LCB0C                   ; CAF8
LCAFB:
    CMP #$D0                    ; CAFB
    BCS LCB07                   ; CAFD
    LDA #$30                    ; CAFF
    STA BallSpriteDir,X         ; CB01
    JMP LCB0C                   ; CB04
LCB07:
    LDA #$38                    ; CB07
    STA BallSpriteDir,X         ; CB09
LCB0C:
    LDA BallDirection,Y         ; CB0C
    CMP #$F0                    ; CB0F
    BCC LCB16                   ; CB11
    JMP LCB1A                   ; CB13
LCB16:
    CMP #$10                    ; CB16
    BCS LCB22                   ; CB18
LCB1A:
    LDA #$00                    ; CB1A
    STA BallSpriteDir,Y         ; CB1C
    JMP LCB6F                   ; CB1F
LCB22:
    CMP #$30                    ; CB22
    BCS LCB2E                   ; CB24
    LDA #$08                    ; CB26
    STA BallSpriteDir,Y         ; CB28
    JMP LCB6F                   ; CB2B
LCB2E:
    CMP #$50                    ; CB2E
    BCS LCB3A                   ; CB30
    LDA #$10                    ; CB32
    STA BallSpriteDir,Y         ; CB34
    JMP LCB6F                   ; CB37
LCB3A:
    CMP #$70                    ; CB3A
    BCS LCB46                   ; CB3C
    LDA #$18                    ; CB3E
    STA BallSpriteDir,Y         ; CB40
    JMP LCB6F                   ; CB43
LCB46:
    CMP #$90                    ; CB46
    BCS LCB52                   ; CB48
    LDA #$20                    ; CB4A
    STA BallSpriteDir,Y         ; CB4C
    JMP LCB6F                   ; CB4F
LCB52:
    CMP #$B0                    ; CB52
    BCS LCB5E                   ; CB54
    LDA #$28                    ; CB56
    STA BallSpriteDir,Y         ; CB58
    JMP LCB6F                   ; CB5B
LCB5E:
    CMP #$D0                    ; CB5E
    BCS LCB6A                   ; CB60
    LDA #$30                    ; CB62
    STA BallSpriteDir,Y         ; CB64
    JMP LCB6F                   ; CB67
LCB6A:
    LDA #$38                    ; CB6A
    STA BallSpriteDir,Y         ; CB6C
LCB6F:
    LDA BallY,X                 ; CB6F
    CMP BallY,Y                 ; CB72
    BCC LCB83                   ; CB75
    CLC                         ; CB77
    ADC #$02                    ; CB78
    LDY NudgeCount              ; CB7A
    STA NudgeY,Y                ; CB7D
    JMP LCB8C                   ; CB80
LCB83:
    SEC                         ; CB83
    SBC #$02                    ; CB84
    LDY NudgeCount              ; CB86
    STA NudgeY,Y                ; CB89
LCB8C:
    LDA LoopBall                ; CB8C
    STA NudgeBall,Y             ; CB8F
    INC NudgeCount              ; CB92
    LDA CollisionListEnd        ; CB95
    CMP #$01                    ; CB98
    BCC LCB9F                   ; CB9A
    JMP ResolveBallCollision    ; CB9C
LCB9F:
    LDA CueHitCount             ; CB9F
    CMP #$02                    ; CBA2
    BCC LCBAB                   ; CBA4
    LDA #$00                    ; CBA6
    STA BallSpeed               ; CBA8
LCBAB:
    LDA #$00                    ; CBAB
    STA CueHitCount             ; CBAD
    DEC NudgeCount              ; CBB0
    LDX NudgeCount              ; CBB3
    LDY NudgeBall,X             ; CBB6
    LDA NudgeY,X                ; CBB9
    STA BallY,Y                 ; CBBC
    LDA NudgeCount              ; CBBF
    BNE LCBAB                   ; CBC2
    JMP SetBallVelocities       ; CBC4
ShowRoundTally:
; JMP from PlayGame ($AB5F, $ACE5): stage 4, sprite CHR banks and palettes, then sprites for the pocketed balls ($08F0 list) and their 1 x 1 blocks, run bonus into the digits $0922/$0923
    JSR JmpClrACTFun            ; CBC7
    JSR ScreenOff               ; CBCA
    LDA #$00                    ; CBCD
    STA StageStartScrollY       ; CBCF
    LDA #$00                    ; CBD1
    STA StageStartScrollX       ; CBD3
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
    STA SprChrSetup             ; CBEB
    JSR SetSpriteChrBanks       ; CBED
    LDA #$19                    ; CBF0
    STA $04                     ; CBF2
    LDA #$95                    ; CBF4
    STA $05                     ; CBF6
    JSR LoadPaletteBlocks       ; CBF8
    JSR ScreenOn                ; CBFB
    LDA #$3F                    ; CBFE
    STA TallySpriteX            ; CC00
    LDA #$44                    ; CC03
    STA TallySpriteY            ; CC05
    LDA #$00                    ; CC08
    STA BaseScoreDigits         ; CC0A
    STA BaseScoreDigits+1       ; CC0D
    LDY #$00                    ; CC10
LCC12:
    LDA TurnPocketCounts,Y      ; CC12
    CMP #$02                    ; CC15
    BCC LCC20                   ; CC17
    CLC                         ; CC19
    ADC TallySum                ; CC1A
    STA TallySum                ; CC1D
LCC20:
    INY                         ; CC20
    STY Temp                    ; CC21
    LDA Temp                    ; CC24
    CMP #$10                    ; CC27
    BCC LCC12                   ; CC29
LCC2B:
    LDY TallySum                ; CC2B
    LDA BaseScoreDigits         ; CC2E
    CMP #$05                    ; CC31
    BNE LCC40                   ; CC33
    LDA #$00                    ; CC35
    STA BaseScoreDigits         ; CC37
    INC BaseScoreDigits+1       ; CC3A
    JMP LCC45                   ; CC3D
LCC40:
    LDA #$05                    ; CC40
    STA BaseScoreDigits         ; CC42
LCC45:
    DEC TallySum                ; CC45
    BNE LCC2B                   ; CC48
    LDA #$01                    ; CC4A
    STA TallyInTurn             ; CC4C
    STA RunCount                ; CC4F
    LDA #$00                    ; CC52
    STA TallyTurn               ; CC54
    STA TallyIndex              ; CC57
LCC5A:
    LDX TallyIndex              ; CC5A
    LDA PocketedList,X          ; CC5D
    CMP #$00                    ; CC60
    BNE LCC67                   ; CC62
    JMP LCCBE                   ; CC64
LCC67:
    LDY PocketedList,X          ; CC67
    LDA LD254,Y                 ; CC6A
    STA SprDrawFlip             ; CC6D
    LDA LD018,Y                 ; CC6F
    LDX TallySpriteX            ; CC72
    LDY TallySpriteY            ; CC75
    JSR DrawSpriteAt            ; CC78
    LDA TallySpriteX            ; CC7B
    CLC                         ; CC7E
    ADC #$08                    ; CC7F
    STA TallySpriteX            ; CC81
    INC TallyInTurn             ; CC84
    LDY TallyTurn               ; CC87
    LDA TurnPocketCounts,Y      ; CC8A
    CMP TallyInTurn             ; CC8D
    BCS LCCA3                   ; CC90
    LDA #$01                    ; CC92
    STA TallyInTurn             ; CC94
    INC TallyTurn               ; CC97
    LDA TallySpriteX            ; CC9A
    CLC                         ; CC9D
    ADC #$04                    ; CC9E
    STA TallySpriteX            ; CCA0
LCCA3:
    LDA TallySpriteX            ; CCA3
    CMP #$82                    ; CCA6
    BCC LCCB8                   ; CCA8
    LDA TallySpriteY            ; CCAA
    CLC                         ; CCAD
    ADC #$08                    ; CCAE
    STA TallySpriteY            ; CCB0
    LDA #$3F                    ; CCB3
    STA TallySpriteX            ; CCB5
LCCB8:
    INC TallyIndex              ; CCB8
    JMP LCC5A                   ; CCBB
LCCBE:
    LDA #$00                    ; CCBE
    STA TallyIndex              ; CCC0
LCCC3:
    LDX TallyIndex              ; CCC3
    LDY PocketedList,X          ; CCC6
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
    INC TallyIndex              ; CCE8
    LDA TallyIndex              ; CCEB
    CMP LastBallIndex           ; CCEE
    BNE LCCC3                   ; CCF1
    LDX #$00                    ; CCF3
LCCF5:
    LDA PocketedList,X          ; CCF5
    STA LoopBall                ; CCF8
    STA MapScrollFlags,X        ; CCFB
    INC LoopBall                ; CCFD
    LDA LoopBall                ; CD00
    STA MapRightLimit,X         ; CD03
    CMP PocketedList+1,X        ; CD05
    BEQ LCD12                   ; CD08
    LDA #$01                    ; CD0A
    STA RunCount                ; CD0C
    JMP LCD67                   ; CD0F
LCD12:
    INC RunCount                ; CD12
    LDA #$03                    ; CD15
    STA AbsDeltaX               ; CD17
    LDA #$00                    ; CD1A
    STA RunBonusLo              ; CD1C
    LDY #$08                    ; CD1F
LCD21:
    LSR RunCount                ; CD21
    BCC LCD2A                   ; CD24
    CLC                         ; CD26
    ADC AbsDeltaX               ; CD27
LCD2A:
    ROR A                       ; CD2A
    ROR RunBonusLo              ; CD2B
    DEY                         ; CD2E
    BNE LCD21                   ; CD2F
    STA RunBonusHi              ; CD31
    LDA RunBonusLo              ; CD34
    CLC                         ; CD37
    ADC BonusDigits             ; CD38
    STA BonusDigits             ; CD3B
LCD3E:
    LDA BonusDigits             ; CD3E
    CMP #$0A                    ; CD41
    BCC LCD67                   ; CD43
    LDA BonusDigits             ; CD45
    SEC                         ; CD48
    SBC #$0A                    ; CD49
    STA BonusDigits             ; CD4B
    INC BonusDigits+1           ; CD4E
    LDA BonusDigits+1           ; CD51
    CMP #$0A                    ; CD54
    BCC LCD64                   ; CD56
    LDA BonusDigits+1           ; CD58
    SEC                         ; CD5B
    SBC #$0A                    ; CD5C
    STA BonusDigits+1           ; CD5E
    INC TallyOverflow           ; CD61
LCD64:
    JMP LCD3E                   ; CD64
LCD67:
    INX                         ; CD67
    STX Temp                    ; CD68
    LDA Temp                    ; CD6B
    CMP BallCount               ; CD6E
    BCC LCCF5                   ; CD71
    LDA BaseScoreDigits         ; CD73
    CLC                         ; CD76
    ADC ShotsOnes               ; CD77
    STA BaseScoreDigits         ; CD7A
    LDA BaseScoreDigits+1       ; CD7D
    CLC                         ; CD80
    ADC ShotsTens               ; CD81
    STA BaseScoreDigits+1       ; CD84
    LDA BaseScoreDigits         ; CD87
    CMP #$0A                    ; CD8A
    BCC LCD9A                   ; CD8C
    LDA BaseScoreDigits         ; CD8E
    SEC                         ; CD91
    SBC #$0A                    ; CD92
    STA BaseScoreDigits         ; CD94
    INC BaseScoreDigits+1       ; CD97
LCD9A:
    LDA BaseScoreDigits         ; CD9A
    CLC                         ; CD9D
    ADC BonusDigits             ; CD9E
    STA TotalDigits             ; CDA1
    LDA BaseScoreDigits+1       ; CDA4
    CLC                         ; CDA7
    ADC BonusDigits+1           ; CDA8
    STA TotalDigits+1           ; CDAB
LCDAE:
    LDA TotalDigits             ; CDAE
    CMP #$0A                    ; CDB1
    BCC LCDD7                   ; CDB3
    LDA TotalDigits             ; CDB5
    SEC                         ; CDB8
    SBC #$0A                    ; CDB9
    STA TotalDigits             ; CDBB
    INC TotalDigits+1           ; CDBE
    LDA TotalDigits+1           ; CDC1
    CMP #$0A                    ; CDC4
    BCC LCDD4                   ; CDC6
    LDA TotalDigits+1           ; CDC8
    SEC                         ; CDCB
    SBC #$0A                    ; CDCC
    STA TotalDigits+1           ; CDCE
    INC TotalDigits+2           ; CDD1
LCDD4:
    JMP LCDAE                   ; CDD4
LCDD7:
    LDA TotalDigits+1           ; CDD7
    CMP #$0A                    ; CDDA
    BCC LCE00                   ; CDDC
    LDA TotalDigits+1           ; CDDE
    SEC                         ; CDE1
    SBC #$0A                    ; CDE2
    STA TotalDigits+1           ; CDE4
    INC TotalDigits+2           ; CDE7
    LDA TotalDigits+2           ; CDEA
    CMP #$0A                    ; CDED
    BCC LCDFD                   ; CDEF
    LDA TotalDigits+2           ; CDF1
    SEC                         ; CDF4
    SBC #$0A                    ; CDF5
    STA TotalDigits+2           ; CDF7
    INC TotalDigits+3           ; CDFA
LCDFD:
    JMP LCDD7                   ; CDFD
LCE00:
    LDX #$00                    ; CE00
LCE02:
    LDY BaseScoreDigits,X       ; CE02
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
    STX Temp                    ; CE25
    LDA Temp                    ; CE28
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
    LDA TotalDigits+2           ; CE3E
    CMP #$00                    ; CE41
    BEQ LCE48                   ; CE43
    JMP ShowCupVictory          ; CE45
LCE48:
    LDY CupNumber               ; CE48
    LDA LD0E7,Y                 ; CE4B
    CMP TotalDigits+1           ; CE4E
    BCC ShowCupVictory          ; CE51
    BEQ LCE58                   ; CE53
    JMP ShowGameOverScreen      ; CE55
LCE58:
    LDA #$00                    ; CE58
    STA TurnPocketed            ; CE5A
    STA TurnPocketCounts        ; CE5D
    STA TurnIndex               ; CE60
    LDY CupNumber               ; CE63
    LDA LD0EB,Y                 ; CE66
    CMP TotalDigits             ; CE69
    BCC ShowCupVictory          ; CE6C
    BEQ ShowCupVictory          ; CE6E
    JMP ShowGameOverScreen      ; CE70
ShowCupVictory:
; cup won: $09C3 += 1 (wraps after 4), loads stage 5, waits for A, clears $08F0/$0A20 tables, JMP $A1C2
    INC CupNumber               ; CE73
    JSR JmpClrACTFun            ; CE76
    JSR EndFrame                ; CE79
    LDA #$00                    ; CE7C
    STA StageStartScrollY       ; CE7E
    LDA #$00                    ; CE80
    STA StageStartScrollX       ; CE82
    LDA #$05                    ; CE84
    JSR LoadStageNumber         ; CE86
    JSR ScreenOn                ; CE89
LCE8C:
    JSR JmpReadPadsTwice        ; CE8C
    LDA PadPressed              ; CE8F
    AND #$80                    ; CE91
    BEQ LCE8C                   ; CE93
    LDA CupNumber               ; CE95
    CMP #$04                    ; CE98
    BCC LCEA1                   ; CE9A
    LDA #$00                    ; CE9C
    STA CupNumber               ; CE9E
LCEA1:
    LDX #$0F                    ; CEA1
LCEA3:
    LDA #$00                    ; CEA3
    STA PocketedList,X          ; CEA5
    STA TurnPocketCounts,X      ; CEA8
    DEX                         ; CEAB
    BNE LCEA3                   ; CEAC
    LDA #$00                    ; CEAE
    STA NoContact               ; CEB0
    JMP PlayGame                ; CEB3
ShowGameOverScreen:
; reached when the score $0924/$0925 is below the cup target ($D0E7/$D0EB): resets the cup $09C3, loads stage 2, waits for A, returns
    LDA #$00                    ; CEB6
    STA CupNumber               ; CEB8
    STA NoContact               ; CEBB
    STA TurnPocketed            ; CEBE
    STA TurnIndex               ; CEC1
    STA TurnPocketCounts        ; CEC4
    LDY #$00                    ; CEC7
LCEC9:
    LDA #$00                    ; CEC9
    STA BallStepPhase,Y         ; CECB
    INY                         ; CECE
    STY Temp                    ; CECF
    LDA Temp                    ; CED2
    CMP #$FF                    ; CED5
    BCC LCEC9                   ; CED7
    JSR JmpClrACTFun            ; CED9
    JSR EndFrame                ; CEDC
    LDA #$00                    ; CEDF
    STA StageStartScrollY       ; CEE1
    LDA #$00                    ; CEE3
    STA StageStartScrollX       ; CEE5
    LDA #$02                    ; CEE7
    JSR LoadStageNumber         ; CEE9
    JSR ScreenOn                ; CEEC
    LDX #$0F                    ; CEEF
LCEF1:
    LDA #$00                    ; CEF1
    STA PocketedList,X          ; CEF3
    STA TurnPocketCounts,X      ; CEF6
    DEX                         ; CEF9
    BNE LCEF1                   ; CEFA
    JMP LCFF3                   ; CEFC
ShowVictoryBlock0440:
; the same as ShowVictoryBlock0400 with screen offset $0440 (draws 1P VICTORY)
    LDA #$00                    ; CEFF
; data region $21CF01-$21CF01 (code): code reachable from executed code but not decoded: JMP at $AC13, reached by BCC fall-through at $ABED
    STA TurnPocketed            ; CF01
    STA FoulFlag                ; CF04
    STA TurnIndex               ; CF07
    STA PlayerMode              ; CF0A
    STA TurnPocketCounts        ; CF0D
    STA CupNumber               ; CF10
    LDA #$00                    ; CF13
    STA CurrentPlayer           ; CF15
    JSR JmpClrACTFun            ; CF18
    JSR EndFrame                ; CF1B
    LDA #$00                    ; CF1E
    STA StageStartScrollY       ; CF20
    LDA #$00                    ; CF22
    STA StageStartScrollX       ; CF24
    LDA #$05                    ; CF26
    JSR LoadStageNumber         ; CF28
    JSR ScreenOn                ; CF2B
    JSR EndFrame                ; CF2E
    LDA #$40                    ; CF31
    STA $04                     ; CF33
    LDA #$04                    ; CF35
    STA $05                     ; CF37
    LDA #$4A                    ; CF39
    STA $02                     ; CF3B
    LDA #$03                    ; CF3D
    STA $03                     ; CF3F
    LDA #$0C                    ; CF41
    STA $06                     ; CF43
    LDA #$02                    ; CF45
    STA $07                     ; CF47
    JSR QueueScreenBlock        ; CF49
    JSR EndFrame                ; CF4C
    LDA #$40                    ; CF4F
    STA $04                     ; CF51
    LDA #$04                    ; CF53
    STA $05                     ; CF55
    LDA #$4A                    ; CF57
    STA $02                     ; CF59
    LDA #$03                    ; CF5B
    STA $03                     ; CF5D
    LDA #$0C                    ; CF5F
    STA $06                     ; CF61
    LDA #$02                    ; CF63
    STA $07                     ; CF65
    JSR QueueScreenBlock_2      ; CF67
    JSR EndFrame                ; CF6A
LCF6D:
    JSR JmpReadPadsTwice        ; CF6D
    LDA PadPressed              ; CF70
    AND #$80                    ; CF72
    BEQ LCF6D                   ; CF74
    JMP LD002                   ; CF76
ShowVictoryBlock0400:
; JMP from PlayGame: clears cup $09C3, players $09E0, $09E3, $0A20, $0A30/$0A31, $09ED; stage 5; the 12 x 2 block (2P VICTORY) from screen offset $0400 to PPU $034A (both queues); waits for A, ScreenOff, RTS to RunGame
    LDA #$00                    ; CF79
    STA FoulFlag                ; CF7B
    STA TurnPocketed            ; CF7E
    STA TurnIndex               ; CF81
    STA PlayerMode              ; CF84
    STA TurnPocketCounts        ; CF87
    STA CupNumber               ; CF8A
    LDA #$00                    ; CF8D
    STA CurrentPlayer           ; CF8F
    JSR JmpClrACTFun            ; CF92
    JSR EndFrame                ; CF95
    LDA #$00                    ; CF98
    STA StageStartScrollY       ; CF9A
    LDA #$00                    ; CF9C
    STA StageStartScrollX       ; CF9E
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
; data region $21D006-$21D006 (table): bank 10E $D006: entry 0 ($CA) of the 8-byte title cursor sprite table at $D006 ($CA, $CA, $CB, $CB, $CC, $CC, $CD, $CD), read by LDA $D006,Y at $A0C0 (bank 10D, title screen loop) with Y = the animation step $0800: cleared at $A049, INC at $A0CE and back to 0 when it reaches 8 (CMP #$08 / BCC at $A0D4), so Y = 0-7 and the first frame of every cycle reads this entry (entries 1-7 have real read flags); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $D005 sets it too; the bytes after it are read in the recordings
    .byte $CA,$CA,$CB,$CB,$CC,$CC,$CD,$CD
LD00E:
    .byte $C9,$C0,$C1,$C2,$C3,$C4,$C5
; data region $21D015-$21D017 (table): bank 10E $D015-$D017: entries 7-9 of the digit sprite table $D00E (sprite numbers of the digits 0-9), read with a digit as the index by the shot and shot-clock displays (LDA $D00E,Y at $AA00, $AA0D, $AA1D, $AE7D, $B0E5, $B0F2, $B37F, $BD1B ... with Y = ShotsOnes/ShotsTens/ShotClockOnes, 0-9)
    .byte $C6,$C7,$C8
LD018:
; data region $21D018-$21D018 (unused): bank 10E $D018: entry 0 ($40, the same sprite as ball 1) of the per-ball sprite number table $D018. Its readers are LDA $D018,Y at $AA3C (PlaceCueBallLoop), $AEB9 (AimLoop), $B3BB (PowerMeterLoop) and $BD57 (EndBallMoveStep's drawing) with Y = TargetBall $09C2, and at $CC6F (ShowRoundTally) with Y = a PocketedList entry, which is skipped when 0 ($CC60) and is only written with a pocketed object ball (STA at $BAEB, the cue ball X = 0 branches away at $BAB2). TargetBall is written only by STX at $ACF1 (StartAiming) with X counted up from 1, so 1-15. Before that store it is 0: the menu clears $0000-$0FEF before every launch ($CE0A-$CE47 in bank 03E) and neither the game's reset ($FDED: pages $00, $02-$07) nor PlayGame ($A333: $0600-$06FE, $0800-$08FE, $0A00-$0AFE) writes page $09. But no reader runs before the store: a rack starts PlayGame -> EvaluateShot with CuePocketed $080F just cleared, which goes to StartAiming ($AC9C, one player) or its entry $ACE8 ($ABC4/$ABE5/$AC26, two players); PlaceCueBallLoop, the only reader not behind StartAiming, is entered from RespotBallsAndPlaceCue alone, reached from EvaluateShot when the cue ball is pocketed ($AB82, $ACDB) or FoulFlag $09ED is $FF ($AB33) and from the shot-clock time-out in AimLoop ($B0C6), all of which need a struck shot or AimLoop, so StartAiming has run since the launch. The digit table $D00E just below is read with digits 0-9 only (its index 10 would be this byte): the shot digits restart at 0 each rack ($A471) and carry at 10. No recording reads it
    .byte $40,$40,$60
; data region $21D01B-$21D027 (table): bank 10E $D01B-$D027: entries 3-15 of the per-ball sprite number table $D018, read with a ball number as the index (LDA $D018,Y at $AA3C with TargetBall, $CC6F with a PocketedList entry, also $AEB9, $B3BB, $BD57); balls up to 15 exist in the cups with 11 and 16 balls (BallCount from the cup table $D0D0: 7, 10, 11, 16)
    .byte $80,$A0,$40,$60,$80,$A0,$40,$60,$80,$A0,$40,$60,$80
LD028:
    .byte $0C,$0D,$0E,$0F
LD02C:
    .byte $00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B
LD038:
    .byte $10,$30,$31,$32,$33,$34,$35,$36,$37,$38
; data region $21D042-$21D047 (table): bank 10E $D042-$D047: entries 10-15 of the per-ball sprite table $D038, read by the ball drawing loop at $B10A (LDA $D038,X at $B120, X = DrawBall from 0 up to BallCount, CMP BallCount at $B132), which reaches balls 10-15 in the cups with 11 and 16 balls
    .byte $39,$3A,$3B,$3C,$3D,$3E
; data region $21D048-$21D04C (unused): bank 10E $D048-$D04C: five bytes after the 16 entries of the per-ball sprite table $D038; its only reader $B120 indexes it with a ball number below BallCount, and BallCount is at most 16 (cup table bytes +2 at $D0D2/$D0D8/$D0DE/$D0E4: 7, 10, 11, 16); no other operand, word or immediate pair gives $D048-$D04C
    .byte $3F,$40,$40,$4B,$B4
LD04D:
    .byte $84,$9C
; data region $21D04F-$21D050 (unused): bank 10E $D04F-$D050: entries 2 and 3 of the title cursor sprite Y table $D04D (LDY $D04D,X at $A0C6 with X = TitleCursor); TitleCursor ($0801) is only 0 or 1 (cleared at $A04C, INC at $A0FD with the wrap to 0 at $A103-$A109), so they are never read
    .byte $60,$60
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
    .byte $4B,$A0,$A7,$A7,$AF,$AF,$AF
; data region $21D084-$21D08C (table): bank 10E $D084-$D08C: entries 7-15 of the rack X table $D07D, read by the rack set-up loop at $A434 (LDA $D07D,Y for Y = 0 up to BallCount) for the cups 0, 2 and 3; the cups with 11 and 16 balls reach these entries
    .byte $B7,$B7,$B7,$B7,$BF,$BF,$BF,$BF,$BF
LD08D:
    .byte $60,$60,$5C,$64,$58,$60,$68
; data region $21D094-$21D09C (table): bank 10E $D094-$D09C: entries 7-15 of the rack Y table $D08D, read by the same loop (LDA $D08D,Y at $A43A, see $21D084)
    .byte $54,$5C,$64,$6C,$50,$58,$60,$68,$70
LD09D:
    .byte $00,$40
LD09F:
; data region $21D09F-$21D0A8 (table): bank 10E $D09F-$D0A8: the digit tile source table $D09F (low bytes, digits 0-9), read by ShowRoundTally (LDA $D09F,Y at $CE05 with Y = one of the eight tally digits $0920-$0927), which runs after a cup (JMP ShowRoundTally at $AB5F and $ACE5) and did not run in the recordings
    .byte $00,$01,$02,$03,$04,$05,$06,$07,$08,$09
LD0A9:
    .byte $04,$04
LD0AB:
; data region $21D0AB-$21D0B4 (table): bank 10E $D0AB-$D0B4: the digit tile source table $D0AB (high bytes, digits 0-9), read by ShowRoundTally at $CE0A with the same digit index (see $21D09F)
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04
LD0B5:
    .byte $0A,$6A
LD0B7:
; data region $21D0B7-$21D0BE (table): bank 10E $D0B7-$D0BE: the PPU address low bytes of the eight tally digits, read by ShowRoundTally (LDA $D0B7,X at $CE0F, X = 0-7, CMP #$08 at $CE2B)
    .byte $57,$56,$97,$96,$38,$37,$36,$35
LD0BF:
    .byte $02,$02
LD0C1:
; data region $21D0C1-$21D0C8 (table): bank 10E $D0C1-$D0C8: the PPU address high bytes of the eight tally digits, read by ShowRoundTally (LDA $D0C1,X at $CE14, X = 0-7)
    .byte $01,$01,$02,$02,$03,$03,$03,$03
LD0C9:
    .byte $0A,$0B
; data region $21D0CB-$21D0CB (unused): bank 10E $D0CB: entry 2 of the title block width table $D0C9 (LDA $D0C9,X at $A09F with X = TitleCursor); TitleCursor is only 0 or 1 (see $21D04F), so it is never read
    .byte $01
LD0CC:
    .byte $01,$01
; data region $21D0CE-$21D0CF (unused): bank 10E $D0CE-$D0CF: entries 2 and 3 of the title block height table $D0CC (LDA $D0CC,X at $A0A4 with X = TitleCursor 0-1, see $21D04F); never read
    .byte $02,$00
LD0D0:
    .byte $0B
LD0D1:
    .byte $08
LD0D2:
    .byte $07
LD0D3:
    .byte $06
LD0D4:
    .byte $07
; data region $21D0D5-$21D0D5 (unused): bank 10E $D0D5: byte +5 ($00) of the 6-byte settings group of cup 0 at $D0D0; PlayGame reads only +0..+4 of it (LDA $D0D0-$D0D4 at $A363-$A37B into ContactBoostLimit, CollideDelayValue, BallCount, LastBallIndex, BallsLeft)
    .byte $00
LD0D6:
    .byte $12
LD0D7:
    .byte $08
LD0D8:
    .byte $0A
LD0D9:
    .byte $09
LD0DA:
    .byte $0A
; data region $21D0DB-$21D0DB (unused): bank 10E $D0DB: byte +5 ($00) of the 6-byte settings group of cup 1 at $D0D6; PlayGame reads only +0..+4 (LDA $D0D6-$D0DA at $A38E-$A3A6)
    .byte $00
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
    .byte $0B
; data region $21D0E1-$21D0E1 (unused): bank 10E $D0E1: byte +5 ($00) of the 6-byte settings group of cup 2 at $D0DC; PlayGame reads only +0..+4 (LDA $D0DC-$D0E0 at $A3B9-$A3D1); cup 3's group at $D0E2 has five bytes and is followed by the cup target table $D0E7
    .byte $00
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
    STA MapRowStrip,X           ; D1DA
    INX                         ; D1DD
    TXA                         ; D1DE
    CLC                         ; D1DF
    ADC #$E9                    ; D1E0
    CMP #$15                    ; D1E2
    BNE LD1D7                   ; D1E4
    JMP MapRowStrip             ; D1E6
LD1E9:
; data region $21D1E9-$21D214 (code): return-to-menu stub: 44 bytes copied to $0100 by the loop at $D1D5 (X = 0 to $2B, LDA $D1E9,X) and run there by JMP $0100
    PLA                         ; D1E9
    STA VT_OUTERBANK            ; D1EA
    PLA                         ; D1ED
    STA VT_PRG_SIZE             ; D1EE
    PLA                         ; D1F1
    STA VT_PRG_MIDDLE           ; D1F2
    SEC                         ; D1F5
    SBC #$02                    ; D1F6
    STA VT_PRG_C000             ; D1F8
    SEC                         ; D1FB
    SBC #$01                    ; D1FC
    STA VT_PRG_A000             ; D1FE
    SEC                         ; D201
    SBC #$01                    ; D202
    STA VT_PRG_8000             ; D204
    PLA                         ; D207
    STA VT_CHR_MASK             ; D208
    PLA                         ; D20B
    STA VT_CHR_VA18             ; D20C
    LDX #$FF                    ; D20F
    TXS                         ; D211
    JMP (LFFFC)                 ; D212
LD215:
    .byte $00,$01,$04,$09,$10,$19,$24,$31,$40
LD21E:
; data region $21D21E-$21D224 (table): bank 10E $D21E-$D224: columns 0-6 of row 0 of the collision angle table $D21E (rows of 9 bytes; the whole row is $00), read by LDA $D21E,Y at $BE64 (ResolveBallCollision, |dy| = 0, Y = |dx|) and at $C36D (SelectCollisionAngleSteep, |dx| = 0, Y = |dy|) when the two balls of a listed collision are level on one axis and Y pixels apart on the other. Y has no lower limit: MoveBallsLoop ($B968-$B9DD) lists a pair when |dx| and |dy| are below CollideDistance (9) and dx^2 + dy^2 < $42 (pixels; ball diameter 8), nothing pushes overlapping balls apart except a 2-pixel Y nudge of one ball after the pass ($CB6F-$CBBC), the test runs only on every second step of a moving ball (a step is under half a pixel per axis: 8-bit fractions halved at $B6F2, added at $B7A8), and it is skipped while both balls still carry a BallCollideDelay from an earlier collision ($B92F-$B94F), so a pair can be first tested well inside each other. Scratch recordings (12 runs of 90000 frames of random play, not in the recording log) read columns 5 and 6 ($D223, $D224); among 913 traced collisions the closest pairs were 2/4, 0/5 and 1/5 apart, so columns 0-4 need a deeper overlap than any recording produced: in range for the code, not shown to occur. The row-0 branches of the velocity-component lookups in TurnCollidingBalls ($C6DF, $C73E, $C8B3, $C912) never run, a zero component being handled before them ($C67F-$C68B, $C855-$C861)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00
LD227:
; data region $21D227-$21D227 (table): bank 10E $D227: column 0 of row 1 of the collision angle table $D21E (6 rows of 9 bytes; every cell below the diagonal is $00), which ResolveBallCollision ($BE5A-$BEB0), SelectCollisionAngleSteep ($C363-$C3B9) and the velocity-component lookups of TurnCollidingBalls ($C6CD-$C78D, $C8A1-$C95E) read with row = the smaller and column = the larger of two values. As a column of its own row a cell below the diagonal is never read (the column is never below the row number), but the column has no upper limit of 8: the positions looked up can be 1 pixel further apart than the tested ones (see $D24A) and the velocity components go up to about 10, and column 9 or more of a row is column 0 or more of the next. This byte is row 0, column 9: read in scratch recordings (position lookup 0/9; 12 runs of 90000 frames of random play, not in the recording log). An earlier note called it unused; that was wrong
    .byte $00,$20,$12,$0D,$09,$08,$06,$05,$05
LD230:
; data region $21D230-$21D231 (table): bank 10E $D230-$D231: columns 0-1 of row 2 of the collision angle table $D21E (6 rows of 9 bytes; every cell below the diagonal is $00), which ResolveBallCollision ($BE5A-$BEB0), SelectCollisionAngleSteep ($C363-$C3B9) and the velocity-component lookups of TurnCollidingBalls ($C6CD-$C78D, $C8A1-$C95E) read with row = the smaller and column = the larger of two values. As a column of its own row a cell below the diagonal is never read (the column is never below the row number), but the column has no upper limit of 8: the positions looked up can be 1 pixel further apart than the tested ones (see $D24A) and the velocity components go up to about 10, and column 9 or more of a row is column 0 or more of the next. These are row 1, columns 9 and 10: $D230 was read in scratch recordings (lookup 1/9), $D231 needs a value of 10 and was not seen read. An earlier note called them unused; that was wrong
    .byte $00,$00,$20,$17,$12,$0F,$0D,$0B,$09
LD239:
; data region $21D239-$21D23B (table): bank 10E $D239-$D23B: columns 0-2 of row 3 of the collision angle table $D21E (6 rows of 9 bytes; every cell below the diagonal is $00), which ResolveBallCollision ($BE5A-$BEB0), SelectCollisionAngleSteep ($C363-$C3B9) and the velocity-component lookups of TurnCollidingBalls ($C6CD-$C78D, $C8A1-$C95E) read with row = the smaller and column = the larger of two values. As a column of its own row a cell below the diagonal is never read (the column is never below the row number), but the column has no upper limit of 8: the positions looked up can be 1 pixel further apart than the tested ones (see $D24A) and the velocity components go up to about 10, and column 9 or more of a row is column 0 or more of the next. These are row 2, columns 9-11: $D239 was read in scratch recordings (lookup 2/9); $D23A and $D23B need values of 10 and 11 and were not seen read. An earlier note called them unused; that was wrong for $D239 and unproven for the others
    .byte $00,$00,$00,$20,$1A,$15,$12,$10,$0E
LD242:
; data region $21D242-$21D245 (table): bank 10E $D242-$D245: columns 0-3 of row 4 of the collision angle table $D21E (6 rows of 9 bytes; every cell below the diagonal is $00), which ResolveBallCollision ($BE5A-$BEB0), SelectCollisionAngleSteep ($C363-$C3B9) and the velocity-component lookups of TurnCollidingBalls ($C6CD-$C78D, $C8A1-$C95E) read with row = the smaller and column = the larger of two values. As a column of its own row a cell below the diagonal is never read (the column is never below the row number), but the column has no upper limit of 8: the positions looked up can be 1 pixel further apart than the tested ones (see $D24A) and the velocity components go up to about 10, and column 9 or more of a row is column 0 or more of the next. These are row 3, columns 9-12; none was seen read (they need the larger value to be 9-12 with the smaller exactly 3). Counted as part of the table the code reads, not as reached cells
    .byte $00,$00,$00,$00,$20,$1B,$17,$15
; data region $21D24A-$21D24A (table): bank 10E $D24A: column 8 of row 4 of the collision angle table $D21E, read by LDA $D242,Y with Y = 8: in ResolveBallCollision ($BEA4) and SelectCollisionAngleSteep ($C3AD) when the two balls are 4 and 8 pixels apart on the two axes, and in the velocity-component lookups of TurnCollidingBalls ($C71F, $C77E, $C8F3, $C952) when the components are 4 and 8. The detection test (dx^2 + dy^2 < $42 at $B9DB) excludes 4/8, but the lookup takes BallX/BallY as they are at the end of the movement pass (EndBallMoveStep $BC23): a ball with a higher number than the detecting one takes its own step after the test, so each difference can be 1 more or less than the tested one (48 of 913 traced lookups differ by 1 on an axis, none by more), and a pair tested at 4/7 is looked up at 4/8; the recording log already has 2/8 and 3/8 ($D238, $D241), which the test excludes in the same way. Read in scratch recordings (5 of 12 runs of 90000 frames of random play; three 4/8 position lookups among 913 traced collisions), not in the recording log
    .byte $12
LD24B:
; data region $21D24B-$21D24F (table): bank 10E $D24B-$D24F: columns 0-4 of the last row of the collision angle table $D21E (6 rows of 9 bytes; every cell below the diagonal is $00), which ResolveBallCollision ($BE5A-$BEB0), SelectCollisionAngleSteep ($C363-$C3B9) and the velocity-component lookups of TurnCollidingBalls ($C6CD-$C78D, $C8A1-$C95E) read with row = the smaller and column = the larger of two values. As a column of its own row a cell below the diagonal is never read (the column is never below the row number), but the column has no upper limit of 8: the positions looked up can be 1 pixel further apart than the tested ones (see $D24A) and the velocity components go up to about 10, and column 9 or more of a row is column 0 or more of the next. These are row 4, columns 9-13; none was seen read (they need the larger value to be 9-13 with the smaller exactly 4). Counted as part of the table the code reads, not as reached cells
    .byte $00,$00,$00,$00,$00,$20,$1C
; data region $21D252-$21D253 (table): bank 10E $D252-$D253: columns 7 and 8 of the last row ($D24B, taken when the smaller value is 5 or more) of the collision angle table $D21E, read by LDA $D24B,Y with Y = 7 or 8: in ResolveBallCollision ($BEB0) and SelectCollisionAngleSteep ($C3B9) for balls 5 or more and 7 or 8 pixels apart on the two axes, and in the velocity-component lookups of TurnCollidingBalls ($C72B, $C78A, $C8FF, $C95E). The detection test (dx^2 + dy^2 < $42) excludes these pairs, but the lookup uses the positions at the end of the movement pass, up to 1 pixel per axis off the tested ones (see $D24A): 5/6 or 4/7 tested gives 5/7, 4/7 tested gives 5/8. Both read in scratch recordings (column 7 in 7 of 12 runs of 90000 frames of random play, column 8 in one; three 5/7 and one 5/8 position lookups among 913 traced collisions), not in the recording log
    .byte $19,$16
LD254:
    .byte $00,$00,$00,$00,$00,$01,$01,$01,$01,$02
; data region $21D25E-$21D263 (table): bank 10E $D25E-$D263: entries 10-15 of the per-ball sprite flip table $D254, read with a ball number as the index (LDA $D254,X at $AA5C, $AEDE, $B304, $BC92 in the ball loops, LDA $D254,Y at $AA37, $CC6A ...); balls 10-15 exist in the cups with 11 and 16 balls
    .byte $02,$02,$02,$03,$03,$03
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
; data region $21D278-$21D283 (table): bank 10E $D278-$D283: entries 10-15 of the per-ball frame table pointer words $D264, read by the ball drawing code (LDA $D264,X / $D265,X at $AA78, $AEFA, $B320, $BCAE with X = ball number * 2); balls 10-15 exist in the cups with 11 and 16 balls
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
    .incbin "baserom.bin", $21D384, $0C7C   ; 1% drawn as graphics, 2% read by CPU
