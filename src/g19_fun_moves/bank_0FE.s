; Fun Moves -- bank $0FE, file $1FC000-$1FDFFF, CPU $C000-$DFFF
; code 1439 bytes, CPU data 633, graphics 0, untouched 6252
.segment "BANK_0FE"

    .byte $1C
LC001:
    .byte $09
LC002:
    .byte $C0,$95,$C0,$21,$C1,$AD,$C1,$01,$12,$20,$0F,$00,$02,$00,$00,$00
    .byte $00,$15,$C0,$0E,$00,$03,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$0A,$00,$19,$00,$2A,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$16,$00,$35,$00,$24,$00,$37,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$0E,$00,$28,$00,$0E,$00,$20,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$01,$02,$20,$0F,$04,$06,$00,$00,$02,$00,$A1,$C0,$03
    .byte $00,$12,$00,$0E,$00,$16,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$27
    .byte $00,$28,$00,$2A,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$35
    .byte $00,$24,$00,$37,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$38
    .byte $00,$3B,$00,$0A,$00,$19,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$00
    .byte $02,$10,$0F,$0C,$0E,$00,$00,$04,$00,$2D,$C1,$0E,$00,$0E,$00,$0E
    .byte $00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$0A,$00,$19,$00,$0E
    .byte $00,$3B,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$0E,$00,$35,$00,$24
    .byte $00,$37,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$27,$00,$28,$00,$38
    .byte $00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$01,$02,$20,$0F,$14
    .byte $16,$00,$00,$05,$00,$B9,$C1,$0E,$00,$03,$00,$12,$00,$21,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0A,$00,$19,$00,$2A,$00,$3B,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$16,$00,$35,$00,$24,$00,$37,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$27,$00,$28,$00,$38,$00,$20,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$A9,$00,$85,$7E,$A9,$00,$85,$7F,$A9
    .byte $80,$85,$87,$A5,$36,$29,$01,$F0,$04,$A9,$02,$85,$7F,$A5,$36,$29
    .byte $02,$F0,$04,$A9,$FE,$85,$7F,$A5,$36,$29,$04,$F0,$04,$A9,$02,$85
    .byte $7E,$A5,$36,$29,$08,$F0,$04,$A9,$FE,$85,$7E,$60
LC26E:
    LDA $8000                   ; C26E
    LDA PadHeld                 ; C271
    AND #$03                    ; C273
    BEQ LC27A                   ; C275
    JSR RandomNext              ; C277
LC27A:
    LDA StateMajor              ; C27A
    LSR A                       ; C27C
    LSR A                       ; C27D
    LSR A                       ; C27E
    LSR A                       ; C27F
    JSR JumpTableA              ; C280
    .word StateMajor0           ; C283
    .word StateMajor1           ; C285
    .word StateMajor2           ; C287
    .word StateMajor3           ; C289
    .word StateMajor4           ; C28B
    .word StateMajor5           ; C28D
    .word StateMajor6           ; C28F
StateMajor0:
    LDA #$A0                    ; C291
    STA PPUCTRL_Shadow          ; C293
    LDA PPUMASK_Shadow          ; C295
    ORA #$1E                    ; C297
    STA PPUMASK_Shadow          ; C299
    LDA #$40                    ; C29B
    STA Reg2010_Shadow          ; C29D
    JSR ClearAllObjects         ; C29F
    LDA #$10                    ; C2A2
    JSR SetStateMajor           ; C2A4
    LDA #$FE                    ; C2A7
    STA $0CDF                   ; C2A9
    RTS                         ; C2AC
StateMajor1:
    LDA #$20                    ; C2AD
    JSR SetStateMajor           ; C2AF
    RTS                         ; C2B2
StateMajor2:
    LDA #$40                    ; C2B3
    JSR SetStateMajor           ; C2B5
    RTS                         ; C2B8
StateMajor3:
    LDA StateMajor              ; C2B9
    AND #$0F                    ; C2BB
    JSR JumpTableA              ; C2BD
    .word State30               ; C2C0
    .word State31               ; C2C2
State30:
    LDA #$A0                    ; C2C4
    STA PPUCTRL_Shadow          ; C2C6
    LDA #$00                    ; C2C8
    STA $55                     ; C2CA
    LDA #$00                    ; C2CC
    STA $58                     ; C2CE
    STA $59                     ; C2D0
    STA $52                     ; C2D2
    JSR LoadStage               ; C2D4
    LDA #$00                    ; C2D7
    STA $00                     ; C2D9
    LDA #$26                    ; C2DB
    STA $02                     ; C2DD
    LDA #$05                    ; C2DF
    STA $03                     ; C2E1
    LDA #$00                    ; C2E3
    SEC                         ; C2E5
    SBC #$26                    ; C2E6
    STA $06                     ; C2E8
    LDA #$20                    ; C2EA
    SBC #$05                    ; C2EC
    STA $07                     ; C2EE
    JSR FillMemory              ; C2F0
    LDA #$31                    ; C2F3
    JSR SetStateMajor           ; C2F5
    LDA #$00                    ; C2F8
    STA $0500                   ; C2FA
    STA $0C02                   ; C2FD
    LDA #$00                    ; C300
    STA $0C03                   ; C302
    LDA #$00                    ; C305
    STA $0C04                   ; C307
    LDA #$00                    ; C30A
    STA $0C05                   ; C30C
    .byte $A9,$8A,$8D,$06,$0C,$A9,$00,$8D,$07,$0C,$A9,$30,$8D,$08,$0C,$A9
    .byte $00,$8D,$09,$0C,$A9,$00,$8D,$0A,$0C,$A9,$00,$8D,$0B,$0C,$A9,$FF
    .byte $8D,$0C,$0C,$A9,$00,$8D,$0D,$0C,$A9,$02,$8D,$0E,$0C,$A9,$00,$8D
    .byte $0F,$0C,$A9,$22,$8D,$10,$0C,$A9,$00,$8D,$11,$0C,$A9,$02,$85,$04
    .byte $A9,$0C,$85,$05,$20,$24,$EE,$20,$2A,$ED,$A9,$04,$8D,$DF,$0C,$60
State31:
    RTS                         ; C35F
StateMajor4:
    LDA #$18                    ; C360
    STA AddrA000Bank            ; C362
    JSR MapRomA000              ; C364
    JSR $AEEF                   ; C367
    RTS                         ; C36A
StateMajor5:
    RTS                         ; C36B
StateMajor6:
    RTS                         ; C36C
LoadStage:
    LDA #$00                    ; C36D
    STA $87                     ; C36F
    LDA PPUCTRL_Shadow          ; C371
    AND #$7F                    ; C373
    STA PPUCTRL                 ; C375
    LDA PPUMASK_Shadow          ; C378
    AND #$F7                    ; C37A
    AND #$EF                    ; C37C
    STA PPUMASK                 ; C37E
    JSR ClearPaletteBuffer      ; C381
    JSR WaitVBlankStart         ; C384
    JSR UploadPalette           ; C387
    LDA Reg4106_Shadow          ; C38A
    STA VT_4106                 ; C38C
    LDA $52                     ; C38F
    ASL A                       ; C391
    TAY                         ; C392
    LDA LC001,Y                 ; C393
    STA $04                     ; C396
    LDA LC002,Y                 ; C398
    STA $05                     ; C39B
    BCC LC3A9                   ; C39D
    .byte $B9,$01,$C1,$85,$04,$B9,$02,$C1,$85,$05
LC3A9:
    LDY #$00                    ; C3A9
    LDA ($04),Y                 ; C3AB
    STA $4A                     ; C3AD
    INY                         ; C3AF
    LDA ($04),Y                 ; C3B0
    STA $4B                     ; C3B2
    INY                         ; C3B4
    LDA ($04),Y                 ; C3B5
    STA $57                     ; C3B7
    INY                         ; C3B9
    LDA ($04),Y                 ; C3BA
    STA $56                     ; C3BC
    INY                         ; C3BE
    LDA ($04),Y                 ; C3BF
    STA $4C                     ; C3C1
    INY                         ; C3C3
    LDA ($04),Y                 ; C3C4
    STA $4D                     ; C3C6
    INY                         ; C3C8
    LDA ($04),Y                 ; C3C9
    STA $53                     ; C3CB
    INY                         ; C3CD
    LDA ($04),Y                 ; C3CE
    STA $54                     ; C3D0
    INY                         ; C3D2
    LDA ($04),Y                 ; C3D3
    STA $4E                     ; C3D5
    INY                         ; C3D7
    LDA ($04),Y                 ; C3D8
    STA $4F                     ; C3DA
    INY                         ; C3DC
    LDA ($04),Y                 ; C3DD
    STA $50                     ; C3DF
    INY                         ; C3E1
    LDA ($04),Y                 ; C3E2
    STA $51                     ; C3E4
    LDA Reg2010_Shadow          ; C3E6
    AND #$6D                    ; C3E8
    ORA #$04                    ; C3EA
    ORA $4B                     ; C3EC
    STA Reg2010_Shadow          ; C3EE
    STA VT_GFXCTRL1             ; C3F0
    LDA Reg2010_Shadow          ; C3F3
    AND #$10                    ; C3F5
    BEQ LC40F                   ; C3F7
    LDA LaunchChrBase           ; C3F9
    CLC                         ; C3FB
    ADC #$00                    ; C3FC
    ASL A                       ; C3FE
    CLC                         ; C3FF
    ADC $4C                     ; C400
    STA $4C                     ; C402
    LDA LaunchChrBase           ; C404
    CLC                         ; C406
    ADC #$00                    ; C407
    ASL A                       ; C409
    CLC                         ; C40A
    ADC $4D                     ; C40B
    STA $4D                     ; C40D
LC40F:
    LDA Reg2010_Shadow          ; C40F
    AND #$10                    ; C411
    BNE LC431                   ; C413
    LDA LaunchChrBase           ; C415
    CLC                         ; C417
    ADC #$00                    ; C418
    ASL A                       ; C41A
    ASL A                       ; C41B
    ASL A                       ; C41C
    ASL A                       ; C41D
    CLC                         ; C41E
    ADC $4C                     ; C41F
    STA $4C                     ; C421
    LDA LaunchChrBase           ; C423
    CLC                         ; C425
    ADC #$00                    ; C426
    ASL A                       ; C428
    ASL A                       ; C429
    ASL A                       ; C42A
    ASL A                       ; C42B
    CLC                         ; C42C
    ADC $4D                     ; C42D
    STA $4D                     ; C42F
LC431:
    LDA $4C                     ; C431
    STA ChrBank0000             ; C433
    LDA $4D                     ; C435
    STA ChrBank0800             ; C437
    JSR WriteChrBanks           ; C439
    LDA Reg2018_Shadow          ; C43C
    AND #$F7                    ; C43E
    ORA $53                     ; C440
    STA Reg2018_Shadow          ; C442
    STA VT_CHR_VA18             ; C444
    JSR DrawStageNametables     ; C447
    LDA $50                     ; C44A
    STA $04                     ; C44C
    LDA $51                     ; C44E
    STA $05                     ; C450
    LDY #$00                    ; C452
    LDX #$00                    ; C454
LC456:
    LDA ($04),Y                 ; C456
    STA PaletteBuffer,X         ; C458
    INY                         ; C45B
    LDA ($04),Y                 ; C45C
    STA $0480,X                 ; C45E
    INY                         ; C461
    INX                         ; C462
    CPX #$10                    ; C463
    BNE LC456                   ; C465
    LDX #$00                    ; C467
LC469:
    LDA ($04),Y                 ; C469
    STA $0420,X                 ; C46B
    INY                         ; C46E
    LDA ($04),Y                 ; C46F
    STA $04A0,X                 ; C471
    INY                         ; C474
    INX                         ; C475
    CPX #$10                    ; C476
    BNE LC469                   ; C478
    LDX #$00                    ; C47A
LC47C:
    LDA ($04),Y                 ; C47C
    STA $0440,X                 ; C47E
    INY                         ; C481
    LDA ($04),Y                 ; C482
    STA $04C0,X                 ; C484
    INY                         ; C487
    INX                         ; C488
    CPX #$10                    ; C489
    BNE LC47C                   ; C48B
    LDX #$00                    ; C48D
LC48F:
    LDA ($04),Y                 ; C48F
    STA $0460,X                 ; C491
    INY                         ; C494
    LDA ($04),Y                 ; C495
    STA $04E0,X                 ; C497
    INY                         ; C49A
    INX                         ; C49B
    CPX #$10                    ; C49C
    BNE LC48F                   ; C49E
    LDA PaletteBuffer           ; C4A0
    STA $0408                   ; C4A3
    STA $0410                   ; C4A6
    STA $0418                   ; C4A9
    LDA $55                     ; C4AC
    AND #$03                    ; C4AE
    STA $0F                     ; C4B0
    LDA PPUCTRL_Shadow          ; C4B2
    AND #$FC                    ; C4B4
    ORA $0F                     ; C4B6
    STA PPUCTRL_Shadow          ; C4B8
    LDA $58                     ; C4BA
    AND #$0F                    ; C4BC
    ASL A                       ; C4BE
    ASL A                       ; C4BF
    ASL A                       ; C4C0
    ASL A                       ; C4C1
    STA ScrollY                 ; C4C2
    LDA $59                     ; C4C4
    AND #$0F                    ; C4C6
    ASL A                       ; C4C8
    ASL A                       ; C4C9
    ASL A                       ; C4CA
    ASL A                       ; C4CB
    STA ScrollX                 ; C4CC
    LDA $58                     ; C4CE
    AND #$10                    ; C4D0
    LSR A                       ; C4D2
    LSR A                       ; C4D3
    LSR A                       ; C4D4
    STA $0F                     ; C4D5
    LDA $59                     ; C4D7
    AND #$10                    ; C4D9
    LSR A                       ; C4DB
    LSR A                       ; C4DC
    LSR A                       ; C4DD
    LSR A                       ; C4DE
    ORA $0F                     ; C4DF
    CLC                         ; C4E1
    ADC #$00                    ; C4E2
    AND #$03                    ; C4E4
    STA $0F                     ; C4E6
    LDA PPUCTRL_Shadow          ; C4E8
    AND #$FC                    ; C4EA
    ORA $0F                     ; C4EC
    STA PPUCTRL_Shadow          ; C4EE
    JSR WaitVBlankStart         ; C4F0
    JSR UploadPalette           ; C4F3
    LDA ScrollX                 ; C4F6
    STA PPUSCROLL               ; C4F8
    LDA ScrollY                 ; C4FB
    STA PPUSCROLL               ; C4FD
    LDA Reg2010_Shadow          ; C500
    STA VT_GFXCTRL1             ; C502
    LDA PPUCTRL_Shadow          ; C505
    STA PPUCTRL                 ; C507
    LDA PPUMASK_Shadow          ; C50A
    STA PPUMASK                 ; C50C
    RTS                         ; C50F
DrawStageNametables:
    LDA $4A                     ; C510
    AND #$03                    ; C512
    JSR JumpTableA              ; C514
    .word DrawNametablesLayout0 ; C517
    .word DrawNametablesLayout1 ; C519
    .word DrawNametablesLayout2 ; C51B
    .word DrawNametablesLayout3 ; C51D
DrawNametablesLayout0:
    LDA #$00                    ; C51F
    STA $17                     ; C521
    LDA #$00                    ; C523
    STA $00                     ; C525
    LDA #$20                    ; C527
    STA $01                     ; C529
    JSR DrawNametable           ; C52B
    RTS                         ; C52E
DrawNametablesLayout1:
    LDA #$00                    ; C52F
    STA $17                     ; C531
    LDA #$00                    ; C533
    STA $00                     ; C535
    LDA #$20                    ; C537
    STA $01                     ; C539
    JSR DrawNametable           ; C53B
    LDA #$01                    ; C53E
    STA $17                     ; C540
    LDA #$00                    ; C542
    STA $00                     ; C544
    LDA #$2C                    ; C546
    STA $01                     ; C548
    JSR DrawNametable           ; C54A
    RTS                         ; C54D
DrawNametablesLayout2:
    LDA #$00                    ; C54E
    STA $17                     ; C550
    LDA #$00                    ; C552
    STA $00                     ; C554
    LDA #$20                    ; C556
    STA $01                     ; C558
    JSR DrawNametable           ; C55A
    LDA #$01                    ; C55D
    STA $17                     ; C55F
    LDA #$00                    ; C561
    STA $00                     ; C563
    LDA #$2C                    ; C565
    STA $01                     ; C567
    JSR DrawNametable           ; C569
    RTS                         ; C56C
DrawNametablesLayout3:
    LDA #$00                    ; C56D
    STA $17                     ; C56F
    LDA #$00                    ; C571
    STA $00                     ; C573
    LDA #$20                    ; C575
    STA $01                     ; C577
    JSR DrawNametable           ; C579
    RTS                         ; C57C
DrawNametable:
    LDA $4E                     ; C57D
    CLC                         ; C57F
    ADC $17                     ; C580
    STA $06                     ; C582
    LDA $4F                     ; C584
    ADC #$00                    ; C586
    STA $07                     ; C588
    LSR $06                     ; C58A
    ROR $07                     ; C58C
    LSR $06                     ; C58E
    ROR $07                     ; C590
    LSR $06                     ; C592
    ROR $07                     ; C594
    LDA #$07                    ; C596
    CLC                         ; C598
    ADC $06                     ; C599
    STA $02                     ; C59B
    LDA #$00                    ; C59D
    CLC                         ; C59F
    ADC $07                     ; C5A0
    STA $03                     ; C5A2
    LDA $02                     ; C5A4
    ASL A                       ; C5A6
    STA Addr8000Bank            ; C5A7
    JSR MapRom8000              ; C5A9
    LDA $4E                     ; C5AC
    CLC                         ; C5AE
    ADC $17                     ; C5AF
    AND #$07                    ; C5B1
    STA $07                     ; C5B3
    LDA $4F                     ; C5B5
    ADC #$00                    ; C5B7
    STA $06                     ; C5B9
    ASL $07                     ; C5BB
    ASL $07                     ; C5BD
    LDA $07                     ; C5BF
    CLC                         ; C5C1
    ADC #$80                    ; C5C2
    STA $05                     ; C5C4
    LDA $06                     ; C5C6
    STA $04                     ; C5C8
    LDA $01                     ; C5CA
    STA PPUADDR                 ; C5CC
    LDA $00                     ; C5CF
    STA PPUADDR                 ; C5D1
    LDA #$00                    ; C5D4
    STA $06                     ; C5D6
    LDA #$04                    ; C5D8
    STA $07                     ; C5DA
    LDY #$00                    ; C5DC
LC5DE:
    LDA ($04),Y                 ; C5DE
    STA PPUDATA                 ; C5E0
    LDA $04                     ; C5E3
    CLC                         ; C5E5
    ADC #$01                    ; C5E6
    STA $04                     ; C5E8
    LDA $05                     ; C5EA
    ADC #$00                    ; C5EC
    STA $05                     ; C5EE
    LDA $06                     ; C5F0
    SEC                         ; C5F2
    SBC #$01                    ; C5F3
    STA $06                     ; C5F5
    LDA $07                     ; C5F7
    SBC #$00                    ; C5F9
    STA $07                     ; C5FB
    LDA $06                     ; C5FD
    ORA $07                     ; C5FF
    BNE LC5DE                   ; C601
    LDA $04                     ; C603
    SEC                         ; C605
    SBC #$40                    ; C606
    STA $04                     ; C608
    LDA $05                     ; C60A
    SBC #$00                    ; C60C
    STA $05                     ; C60E
    LDA $01                     ; C610
    AND #$04                    ; C612
    STA $00                     ; C614
    LDA $01                     ; C616
    AND #$08                    ; C618
    LSR A                       ; C61A
    ORA $00                     ; C61B
    ASL A                       ; C61D
    ASL A                       ; C61E
    ASL A                       ; C61F
    ASL A                       ; C620
    TAX                         ; C621
    LDY #$00                    ; C622
LC624:
    LDA ($04),Y                 ; C624
    STA $0140,X                 ; C626
    INX                         ; C629
    INY                         ; C62A
    CPY #$40                    ; C62B
    BNE LC624                   ; C62D
    RTS                         ; C62F
QueueScreenBlockX2:
    TYA                         ; C630
    PHA                         ; C631
    TXA                         ; C632
    PHA                         ; C633
    LSR $05                     ; C634
    ROR $04                     ; C636
    LSR $03                     ; C638
    ROR $02                     ; C63A
    LDA $05                     ; C63C
    LSR A                       ; C63E
    LSR A                       ; C63F
    CLC                         ; C640
    ADC $4E                     ; C641
    LSR A                       ; C643
    LSR A                       ; C644
    LSR A                       ; C645
    CLC                         ; C646
    ADC #$07                    ; C647
    ASL A                       ; C649
    STA Addr8000Bank            ; C64A
    JSR MapRom8000              ; C64C
    LDA $05                     ; C64F
    AND #$03                    ; C651
    STA $01                     ; C653
    LDA $05                     ; C655
    LSR A                       ; C657
    LSR A                       ; C658
    CLC                         ; C659
    ADC $4E                     ; C65A
    AND #$07                    ; C65C
    ASL A                       ; C65E
    ASL A                       ; C65F
    CLC                         ; C660
    ADC $01                     ; C661
    CLC                         ; C663
    ADC #$80                    ; C664
    STA $05                     ; C666
    LDA $03                     ; C668
    CLC                         ; C66A
    AND #$0F                    ; C66B
    ADC #$20                    ; C66D
    STA $03                     ; C66F
    LDX #$00                    ; C671
LC673:
    LDY #$00                    ; C673
    TXA                         ; C675
    PHA                         ; C676
    LDX VramQueueWrite          ; C677
    LDA $03                     ; C679
    STA VramQueue,X             ; C67B
    INX                         ; C67E
    LDA $02                     ; C67F
    STA VramQueue,X             ; C681
    INX                         ; C684
    LDA $06                     ; C685
    SEC                         ; C687
    SBC #$01                    ; C688
    ORA #$40                    ; C68A
    STA VramQueue,X             ; C68C
    INX                         ; C68F
LC690:
    LDA ($04),Y                 ; C690
    STA VramQueue,X             ; C692
    INX                         ; C695
    INY                         ; C696
    CPY $06                     ; C697
    BNE LC690                   ; C699
    STX VramQueueWrite          ; C69B
    PLA                         ; C69D
    TAX                         ; C69E
    LDA $04                     ; C69F
    CLC                         ; C6A1
    ADC #$20                    ; C6A2
    STA $04                     ; C6A4
    LDA $05                     ; C6A6
    ADC #$00                    ; C6A8
    STA $05                     ; C6AA
    LDA $02                     ; C6AC
    CLC                         ; C6AE
    ADC #$20                    ; C6AF
    STA $02                     ; C6B1
    LDA $03                     ; C6B3
    ADC #$00                    ; C6B5
    STA $03                     ; C6B7
    INX                         ; C6B9
    CPX $07                     ; C6BA
    BNE LC673                   ; C6BC
    PLA                         ; C6BE
    TAX                         ; C6BF
    PLA                         ; C6C0
    TAY                         ; C6C1
    RTS                         ; C6C2
QueueScreenBlockX2_2:
    TYA                         ; C6C3
    PHA                         ; C6C4
    TXA                         ; C6C5
    PHA                         ; C6C6
    LSR $05                     ; C6C7
    ROR $04                     ; C6C9
    LSR $03                     ; C6CB
    ROR $02                     ; C6CD
    LDA $05                     ; C6CF
    LSR A                       ; C6D1
    LSR A                       ; C6D2
    CLC                         ; C6D3
    ADC $4E                     ; C6D4
    LSR A                       ; C6D6
    LSR A                       ; C6D7
    LSR A                       ; C6D8
    CLC                         ; C6D9
    ADC #$07                    ; C6DA
    ASL A                       ; C6DC
    STA Addr8000Bank            ; C6DD
    JSR MapRom8000              ; C6DF
    LDX #$00                    ; C6E2
CopyScreenAttributeRow:
    LDY #$00                    ; C6E4
CopyScreenAttribute:
    TYA                         ; C6E6
    PHA                         ; C6E7
    STA $17                     ; C6E8
    CLC                         ; C6EA
    ADC $04                     ; C6EB
    STA $00                     ; C6ED
    LDA $05                     ; C6EF
    ADC #$00                    ; C6F1
    AND #$03                    ; C6F3
    STA $01                     ; C6F5
    LSR $01                     ; C6F7
    ROR $00                     ; C6F9
    LSR $01                     ; C6FB
    ROR $00                     ; C6FD
    LSR $01                     ; C6FF
    ROR $00                     ; C701
    LSR $01                     ; C703
    ROR $00                     ; C705
    LSR $01                     ; C707
    ROR $00                     ; C709
    LSR $01                     ; C70B
    ROR $00                     ; C70D
    LSR $01                     ; C70F
    ROR $00                     ; C711
    ASL $00                     ; C713
    ASL $00                     ; C715
    ASL $00                     ; C717
    LDA $04                     ; C719
    CLC                         ; C71B
    ADC $17                     ; C71C
    AND #$1F                    ; C71E
    LSR A                       ; C720
    LSR A                       ; C721
    CLC                         ; C722
    ADC $00                     ; C723
    CLC                         ; C725
    ADC #$C0                    ; C726
    STA $00                     ; C728
    LDA #$03                    ; C72A
    STA $01                     ; C72C
    LDA $05                     ; C72E
    LSR A                       ; C730
    LSR A                       ; C731
    CLC                         ; C732
    ADC $4E                     ; C733
    AND #$07                    ; C735
    ASL A                       ; C737
    ASL A                       ; C738
    CLC                         ; C739
    ADC $01                     ; C73A
    CLC                         ; C73C
    ADC #$80                    ; C73D
    STA $01                     ; C73F
    LDY #$00                    ; C741
    LDA ($00),Y                 ; C743
    STA $0E                     ; C745
    LDA $04                     ; C747
    CLC                         ; C749
    ADC $17                     ; C74A
    AND #$40                    ; C74C
    LSR A                       ; C74E
    LSR A                       ; C74F
    LSR A                       ; C750
    LSR A                       ; C751
    LSR A                       ; C752
    STA $0F                     ; C753
    LDA $04                     ; C755
    CLC                         ; C757
    ADC $17                     ; C758
    AND #$02                    ; C75A
    LSR A                       ; C75C
    CLC                         ; C75D
    ADC $0F                     ; C75E
    TAY                         ; C760
    LDA $0E                     ; C761
    AND LC855,Y                 ; C763
LC766:
    CPY #$00                    ; C766
    BEQ LC770                   ; C768
    LSR A                       ; C76A
    LSR A                       ; C76B
    DEY                         ; C76C
    JMP LC766                   ; C76D
LC770:
    STA $0F                     ; C770
    PLA                         ; C772
    TAY                         ; C773
    CLC                         ; C774
    ADC $02                     ; C775
    STA $00                     ; C777
    LDA $03                     ; C779
    ADC #$00                    ; C77B
    AND #$03                    ; C77D
    STA $01                     ; C77F
    TXA                         ; C781
    PHA                         ; C782
    TYA                         ; C783
    PHA                         ; C784
    LSR $01                     ; C785
    ROR $00                     ; C787
    LSR $01                     ; C789
    ROR $00                     ; C78B
    LSR $01                     ; C78D
    ROR $00                     ; C78F
    LSR $01                     ; C791
    ROR $00                     ; C793
    LSR $01                     ; C795
    ROR $00                     ; C797
    LSR $01                     ; C799
    ROR $00                     ; C79B
    LSR $01                     ; C79D
    ROR $00                     ; C79F
    ASL $00                     ; C7A1
    ASL $00                     ; C7A3
    ASL $00                     ; C7A5
    LDA $02                     ; C7A7
    CLC                         ; C7A9
    ADC $17                     ; C7AA
    AND #$1F                    ; C7AC
    LSR A                       ; C7AE
    LSR A                       ; C7AF
    CLC                         ; C7B0
    ADC $00                     ; C7B1
    STA $00                     ; C7B3
    LDA $03                     ; C7B5
    AND #$04                    ; C7B7
    ASL A                       ; C7B9
    ASL A                       ; C7BA
    ASL A                       ; C7BB
    ASL A                       ; C7BC
    CLC                         ; C7BD
    ADC $00                     ; C7BE
    TAX                         ; C7C0
    LDA $03                     ; C7C1
    AND #$FC                    ; C7C3
    CLC                         ; C7C5
    ADC #$03                    ; C7C6
    CLC                         ; C7C8
    ADC #$20                    ; C7C9
    STA $01                     ; C7CB
    LDA $00                     ; C7CD
    CLC                         ; C7CF
    ADC #$C0                    ; C7D0
    STA $00                     ; C7D2
    LDA $02                     ; C7D4
    CLC                         ; C7D6
    ADC $17                     ; C7D7
    AND #$40                    ; C7D9
    LSR A                       ; C7DB
    LSR A                       ; C7DC
    LSR A                       ; C7DD
    LSR A                       ; C7DE
    LSR A                       ; C7DF
    STA $0E                     ; C7E0
    LDA $02                     ; C7E2
    CLC                         ; C7E4
    ADC $17                     ; C7E5
    AND #$02                    ; C7E7
    LSR A                       ; C7E9
    CLC                         ; C7EA
    ADC $0E                     ; C7EB
    ASL A                       ; C7ED
    ASL A                       ; C7EE
    CLC                         ; C7EF
    ADC $0F                     ; C7F0
    TAY                         ; C7F2
    LDA $0140,X                 ; C7F3
    AND LC869,Y                 ; C7F6
    ORA LC859,Y                 ; C7F9
    STA $0140,X                 ; C7FC
    LDA $0140,X                 ; C7FF
    STA $0E                     ; C802
    LDX VramQueueWrite          ; C804
    LDA $01                     ; C806
    STA VramQueue,X             ; C808
    INX                         ; C80B
    LDA $00                     ; C80C
    STA VramQueue,X             ; C80E
    INX                         ; C811
    LDA #$40                    ; C812
    STA VramQueue,X             ; C814
    INX                         ; C817
    LDA $0E                     ; C818
    STA VramQueue,X             ; C81A
    INX                         ; C81D
    STX VramQueueWrite          ; C81E
    PLA                         ; C820
    TAY                         ; C821
    PLA                         ; C822
    TAX                         ; C823
    INY                         ; C824
    INY                         ; C825
    CPY $06                     ; C826
    BEQ LC82D                   ; C828
    JMP CopyScreenAttribute     ; C82A
LC82D:
    LDA $04                     ; C82D
    CLC                         ; C82F
    ADC #$40                    ; C830
    STA $04                     ; C832
    LDA $05                     ; C834
    ADC #$00                    ; C836
    STA $05                     ; C838
    LDA $02                     ; C83A
    CLC                         ; C83C
    ADC #$40                    ; C83D
    STA $02                     ; C83F
    LDA $03                     ; C841
    ADC #$00                    ; C843
    STA $03                     ; C845
    INX                         ; C847
    INX                         ; C848
    CPX $07                     ; C849
    BEQ LC850                   ; C84B
    JMP CopyScreenAttributeRow  ; C84D
LC850:
    PLA                         ; C850
    TAX                         ; C851
    PLA                         ; C852
    TAY                         ; C853
    RTS                         ; C854
LC855:
    .byte $03,$0C,$30,$C0
LC859:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LC869:
    .incbin "baserom.bin", $1FC869, $0569   ; 1% read by CPU
LCDD2:
    LDA $87                     ; CDD2
    CMP #$00                    ; CDD4
    BEQ LCE34                   ; CDD6
    .byte $C9,$FF,$F0,$58,$C9,$80,$D0,$54,$A5,$81,$85,$30,$20,$8A,$E1,$20
    .byte $E5,$D1,$20,$5B,$D0,$20,$F8,$D0,$20,$35,$CE,$20,$94,$CF,$20,$D3
    .byte $CF,$20,$F5,$CF,$20,$39,$D0,$20,$C1,$CE,$A9,$00,$85,$01,$A5,$7E
    .byte $10,$04,$A9,$FF,$85,$01,$A5,$8C,$18,$65,$7E,$85,$8C,$A5,$8D,$65
    .byte $01,$85,$8D,$A9,$00,$85,$01,$A5,$7F,$10,$04,$A9,$FF,$85,$01,$A5
    .byte $8E,$18,$65,$7F,$85,$8E,$A5,$8F,$65,$01,$85,$8F
LCE34:
    RTS                         ; CE34
    .incbin "baserom.bin", $1FCE35, $0503   ; 0% read by CPU
LD338:
    RTS                         ; D338
LD339:
    LDA $87                     ; D339
    CMP #$80                    ; D33B
    BNE LD338                   ; D33D
    .byte $A5,$81,$85,$30,$20,$8A,$E1,$A5,$5C,$0A,$A8,$B9,$39,$C2,$85,$02
    .byte $B9,$3A,$C2,$85,$03,$90,$0A,$B9,$39,$C3,$85,$02,$B9,$3A,$C3,$85
    .byte $03,$A0,$04,$B1,$02,$85,$04,$C8,$B1,$02,$85,$05,$AD,$00,$0C,$85
    .byte $00,$A9,$00,$85,$01,$06,$00,$26,$01,$06,$00,$26,$01,$06,$00,$26
    .byte $01,$06,$00,$26,$01,$A5,$04,$18,$65,$00,$85,$02,$A5,$05,$65,$01
    .byte $85,$03,$A0,$00,$B1,$02,$C9,$FF,$D0,$01,$60,$8D,$02,$0C,$C8,$B1
    .byte $02,$8D,$03,$0C,$C8,$B1,$02,$8D,$04,$0C,$C8,$B1,$02,$8D,$05,$0C
    .byte $C8,$B1,$02,$8D,$06,$0C,$C8,$B1,$02,$8D,$07,$0C,$C8,$B1,$02,$8D
    .byte $08,$0C,$C8,$B1,$02,$8D,$09,$0C,$C8,$B1,$02,$8D,$0A,$0C,$C8,$B1
    .byte $02,$8D,$0B,$0C,$C8,$B1,$02,$8D,$0C,$0C,$C8,$B1,$02,$8D,$0D,$0C
    .byte $C8,$B1,$02,$8D,$0E,$0C,$C8,$B1,$02,$8D,$0F,$0C,$C8,$B1,$02,$8D
    .byte $10,$0C,$C8,$B1,$02,$8D,$11,$0C,$AD,$06,$0C,$38,$E5,$8C,$AD,$07
    .byte $0C,$E5,$8D,$D0,$1E,$AD,$08,$0C,$38,$E5,$8E,$AD,$09,$0C,$E5,$8F
    .byte $D0,$11,$AD,$0A,$0C,$29,$3F,$8D,$0A,$0C,$20,$23,$D4,$EE,$00,$0C
    .byte $4C,$46,$D3,$60,$AD,$0A,$0C,$29,$30,$4A,$4A,$4A,$4A,$20,$49,$E1
    .byte $37,$D4,$4E,$D4,$4E,$D4,$65,$D4,$AD,$0A,$0C,$29,$0F,$8D,$0A,$0C
    .byte $A9,$02,$85,$04,$A9,$0C,$85,$05,$20,$24,$EE,$20,$2A,$ED,$60,$AD
    .byte $0A,$0C,$29,$3F,$8D,$0A,$0C,$A9,$02,$85,$04,$A9,$0C,$85,$05,$20
    .byte $24,$EE,$20,$5A,$ED,$60,$AD,$0A,$0C,$29,$0F,$8D,$0A,$0C,$A9,$02
    .byte $85,$04,$A9,$0C,$85,$05,$20,$24,$EE,$20,$36,$ED,$60,$20,$83,$D4
    .byte $20,$AB,$D4,$60,$BD,$80,$0A,$18,$7D,$60,$0A,$4A,$85,$0E,$BD,$40
    .byte $08,$38,$FD,$60,$0A,$85,$12,$BD,$50,$08,$E9,$00,$85,$13,$A5,$12
    .byte $18,$65,$0E,$85,$12,$A5,$13,$69,$00,$85,$13,$60,$BD,$90,$0A,$18
    .byte $7D,$70,$0A,$4A,$85,$10,$BD,$70,$08,$38,$FD,$70,$0A,$85,$14,$BD
    .byte $80,$08,$E9,$00,$85,$15,$A5,$14,$18,$65,$10,$85,$14,$A5,$15,$69
    .byte $00,$85,$15,$60,$20,$DA,$D4,$20,$02,$D5,$60,$B9,$80,$0A,$18,$79
    .byte $60,$0A,$4A,$85,$00,$B9,$40,$08,$38,$F9,$60,$0A,$85,$06,$B9,$50
    .byte $08,$E9,$00,$85,$07,$A5,$06,$18,$65,$00,$85,$06,$A5,$07,$69,$00
    .byte $85,$07,$60,$B9,$90,$0A,$18,$79,$70,$0A,$4A,$85,$04,$B9,$70,$08
    .byte $38,$F9,$70,$0A,$85,$02,$B9,$80,$08,$E9,$00,$85,$03,$A5,$02,$18
    .byte $65,$04,$85,$02,$A5,$03,$69,$00,$85,$03,$60,$A5,$0E,$18,$65,$00
    .byte $85,$00,$A5,$10,$18,$65,$04,$85,$04,$A5,$12,$38,$E5,$06,$85,$06
    .byte $A5,$13,$E5,$07,$85,$07,$10,$11,$A5,$06,$49,$FF,$18,$69,$01,$85
    .byte $06,$A5,$07,$49,$FF,$69,$00,$85,$07,$A5,$14,$38,$E5,$02,$85,$02
    .byte $A5,$15,$E5,$03,$85,$03,$10,$11,$A5,$02,$49,$FF,$18,$69,$01,$85
    .byte $02,$A5,$03,$49,$FF,$69,$00,$85,$03,$A5,$07,$D0,$0F,$A5,$03,$D0
    .byte $0B,$A5,$00,$C5,$06,$90,$06,$A5,$04,$C5,$02,$60,$18,$60,$8A,$09
    .byte $40,$99,$E0,$09,$98,$09,$40,$9D,$E0,$09,$BD,$B0,$09,$C9,$FF,$F0
    .byte $0B,$38,$F9,$C0,$09,$B0,$02,$A9,$00,$9D,$B0,$09,$B9,$B0,$09,$C9
    .byte $FF,$F0,$0B,$38,$FD,$C0,$09,$B0,$02,$A9,$00,$99,$B0,$09,$60,$A2
    .byte $00,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$7C,$D4,$A0,$0F,$98,$45,$26
    .byte $29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$D3,$D4,$20,$2A
    .byte $D5,$90,$03,$20,$8D,$D5,$C8,$C0,$0F,$D0,$E2,$E8,$E0,$01,$D0,$D1
    .byte $60
LD5F0:
    LDX #$00                    ; D5F0
LD5F2:
    LDA $09D0,X                 ; D5F2
    AND #$0F                    ; D5F5
    BEQ LD61C                   ; D5F7
    .byte $20,$7C,$D4,$A0,$01,$98,$45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29
    .byte $0F,$F0,$0B,$20,$D3,$D4,$20,$2A,$D5,$90,$03,$20,$8D,$D5,$C8,$C0
    .byte $0E,$D0,$E2
LD61C:
    INX                         ; D61C
    CPX #$01                    ; D61D
    BNE LD5F2                   ; D61F
    RTS                         ; D621
    .byte $A2,$00,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$7C,$D4,$A0,$0E,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$D3,$D4,$20
    .byte $2A,$D5,$90,$03,$20,$8D,$D5,$C8,$C0,$0F,$D0,$E2,$E8,$E0,$01,$D0
    .byte $D1,$60,$A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$7C,$D4,$A0,$0F
    .byte $98,$45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$D3
    .byte $D4,$20,$2A,$D5,$90,$03,$20,$8D,$D5,$C8,$C0,$0F,$D0,$E2,$E8,$E0
    .byte $0E,$D0,$D1,$60,$A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$7C,$D4
    .byte $A0,$0E,$98,$45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B
    .byte $20,$D3,$D4,$20,$2A,$D5,$90,$03,$20,$8D,$D5,$C8,$C0,$0F,$D0,$E2
    .byte $E8,$E0,$0E,$D0,$D1,$60,$A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9
    .byte $FF,$9D,$E0,$0B,$20,$7C,$D4,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18
    .byte $A9,$FF,$99,$E0,$0B,$20,$D3,$D4,$20,$2A,$D5,$90,$0B,$20,$8D,$D5
    .byte $98,$9D,$E0,$0B,$8A,$99,$E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$01
    .byte $D0,$C6,$60
LD6F5:
    LDX #$00                    ; D6F5
LD6F7:
    LDA $09E0,X                 ; D6F7
    AND #$40                    ; D6FA
    BEQ LD706                   ; D6FC
    .byte $BD,$E0,$09,$29,$BF,$9D,$E0,$09
LD706:
    INX                         ; D706
    CPX #$10                    ; D707
    BNE LD6F7                   ; D709
    RTS                         ; D70B
    .incbin "baserom.bin", $1FD70C, $08F4   ; 0% read by CPU
