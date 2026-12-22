; Quick Shot -- bank $08E, file $11C000-$11DFFF, CPU $C000-$DFFF
; code 4947 bytes, CPU data 884, graphics 0, untouched 6023
.segment "BANK_08E"

    .byte $1C
LC001:
    .addr LC00D                 ; C001
    .addr LC099                 ; C003
    .addr LC125                 ; C005
    .addr LC1B1                 ; C007
    .addr LC23D                 ; C009
    .addr LC2C9                 ; C00B
LC00D:
    .byte $00,$12,$10,$0F,$00,$FF,$00,$00,$00,$00
    .addr LC019                 ; C017
LC019:
    .byte $0C,$00,$3C,$00,$20,$00,$08,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $06,$00,$28,$00,$11,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $38,$00,$17,$00,$27,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $00,$00,$10,$00,$3D,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC099:
    .byte $01,$02,$20,$0F,$04,$06,$00,$00,$01,$00
    .addr LC0A5                 ; C0A3
LC0A5:
    .byte $21,$00,$18,$00,$0E,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$29,$00,$34,$00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $08,$00,$07,$00,$0A,$00,$25,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC101:
    .byte $0E
LC102:
    .byte $00,$0E,$00,$19,$00,$11,$00,$16,$00,$27,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00
LC125:
    .byte $01,$02,$20,$0F,$0C,$0E,$00,$00,$03,$00
    .addr LC131                 ; C12F
LC131:
    .byte $13,$00,$18,$00,$0E,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$29,$00,$34,$00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $07,$00,$0A,$00,$28,$00,$1A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $16,$00,$23,$00,$3D,$00,$31,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC1B1:
    .byte $01,$02,$20,$0F,$10,$12,$00,$00,$05,$00
    .addr LC1BD                 ; C1BB
LC1BD:
    .byte $11,$00,$17,$00,$0E,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$29,$00,$34,$00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $08,$00,$07,$00,$1A,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $16,$00,$00,$00,$3D,$00,$10,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC23D:
    .byte $01,$02,$20,$0F,$14,$16,$00,$00,$07,$00
    .addr LC249                 ; C247
LC249:
    .byte $0E,$00,$17,$00,$06,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$08,$00,$39,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $38,$00,$12,$00,$35,$00,$2B,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $10,$00,$3D,$00,$00,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC2C9:
    .byte $01,$02,$20,$0F,$18,$1A,$00,$00,$09,$00
    .addr LC2D5                 ; C2D3
LC2D5:
    .byte $11,$00,$34,$00,$0E,$00,$13,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$27,$00,$28,$00,$16,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $29,$00,$19,$00,$38,$00,$25,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $33,$00,$22,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC355:
    LDA #$00                    ; C355
    STA MapSpeedY               ; C357
    LDA #$00                    ; C359
    STA MapSpeedX               ; C35B
    LDA #$80                    ; C35D
    STA MapScrollRequest        ; C35F
    LDA PadHeld                 ; C361
    AND #$01                    ; C363
    BEQ LC36B                   ; C365
    LDA #$02                    ; C367
    STA MapSpeedX               ; C369
LC36B:
    LDA PadHeld                 ; C36B
    AND #$02                    ; C36D
    BEQ LC375                   ; C36F
    LDA #$FE                    ; C371
    STA MapSpeedX               ; C373
LC375:
    LDA PadHeld                 ; C375
    AND #$04                    ; C377
    BEQ LC37F                   ; C379
    LDA #$02                    ; C37B
    STA MapSpeedY               ; C37D
LC37F:
    LDA PadHeld                 ; C37F
    AND #$08                    ; C381
    BEQ LC389                   ; C383
    LDA #$FE                    ; C385
    STA MapSpeedY               ; C387
LC389:
    RTS                         ; C389
RunStateMachine:
    JSR RandomNext              ; C38A
    LDA PadHeld                 ; C38D
    BEQ LC394                   ; C38F
    JSR RandomNext              ; C391
LC394:
    LDA StateMajor              ; C394
    LSR A                       ; C396
    LSR A                       ; C397
    LSR A                       ; C398
    LSR A                       ; C399
    JSR JumpTableA              ; C39A
    .word StateMajor0           ; C39D
    .word StateMajor1           ; C39F
    .word StateMajor2           ; C3A1
    .word StateMajor3           ; C3A3
    .word StateMajor4           ; C3A5
; data region $11C3A7-$11C3AA (table): bank 08E $C3A7: entries 5 and 6 of the StateMajor jump table at $C39D (both point at lone RTS handlers $C485/$C486), read by JumpTableA at $C39A with StateMajor >> 4; the game sets StateMajor only to $10, $20, $31 and $40-$49 (the LDA operands before JSR SetStateMajor; NextStateMajor/IncStateMajor are never called), so these two entries are never read
    .word StateMajor5           ; C3A7
    .word StateMajor6           ; C3A9
StateMajor0:
    LDA #$A0                    ; C3AB
    STA PPUCTRL_Shadow          ; C3AD
    LDA PPUMASK_Shadow          ; C3AF
    ORA #$1E                    ; C3B1
    STA PPUMASK_Shadow          ; C3B3
    LDA #$40                    ; C3B5
    STA Reg2010_Shadow          ; C3B7
    JSR ClearAllObjects         ; C3B9
    LDA #$10                    ; C3BC
    JSR SetStateMajor           ; C3BE
    LDA #$FE                    ; C3C1
    STA SndRequest              ; C3C3
    RTS                         ; C3C6
StateMajor1:
    LDA #$20                    ; C3C7
    JSR SetStateMajor           ; C3C9
    RTS                         ; C3CC
StateMajor2:
    LDA #$40                    ; C3CD
    JSR SetStateMajor           ; C3CF
    RTS                         ; C3D2
StateMajor3:
    LDA StateMajor              ; C3D3
    AND #$0F                    ; C3D5
    JSR JumpTableA              ; C3D7
; data region $11C3DA-$11C3DD (unused): bank 08E $C3DA: jump table of StateMajor3 ($C3D3, JumpTableA at $C3D7 with StateMajor AND $0F; words State30 $C3DE and State31 $C479); state major 3 is set only by LDA #$31 / JSR SetStateMajor at $C40D inside State30 itself (every other SetStateMajor operand is $10, $20 or $40-$49, and NextStateMajor/IncStateMajor are never called), so StateMajor3 never runs (no CDL code mark at $C3D3-$C41F) and the table is never read
    .word State30               ; C3DA
    .word State31               ; C3DC
State30:
    LDA #$A0                    ; C3DE
    STA PPUCTRL_Shadow          ; C3E0
    LDA #$00                    ; C3E2
    STA StageStartNametable     ; C3E4
    LDA #$00                    ; C3E6
    STA StageStartScrollY       ; C3E8
    STA StageStartScrollX       ; C3EA
    STA StageNumber             ; C3EC
    JSR LoadStage               ; C3EE
    LDA #$00                    ; C3F1
    STA $00                     ; C3F3
    LDA #$26                    ; C3F5
    STA $02                     ; C3F7
    LDA #$05                    ; C3F9
    STA $03                     ; C3FB
    LDA #$00                    ; C3FD
    SEC                         ; C3FF
    SBC #$26                    ; C400
    STA $06                     ; C402
    LDA #$20                    ; C404
    SBC #$05                    ; C406
    STA $07                     ; C408
    JSR FillMemory              ; C40A
    LDA #$31                    ; C40D
    JSR SetStateMajor           ; C40F
    LDA #$00                    ; C412
    STA MapWrap                 ; C414
    STA SpawnType               ; C417
    LDA #$00                    ; C41A
    STA SpawnAction             ; C41C
    LDA #$00                    ; C41F
    STA SpawnAnimSet            ; C421
    LDA #$00                    ; C424
    STA SpawnAngle              ; C426
    LDA #$8A                    ; C429
    STA SpawnY                  ; C42B
    LDA #$00                    ; C42E
    STA SpawnYHi                ; C430
    LDA #$30                    ; C433
    STA SpawnX                  ; C435
    LDA #$00                    ; C438
    STA SpawnXHi                ; C43A
    LDA #$00                    ; C43D
    STA SpawnHitClass           ; C43F
    LDA #$00                    ; C442
    STA SpawnFlags              ; C444
    LDA #$FF                    ; C447
    STA SpawnHealth             ; C449
    LDA #$00                    ; C44C
    STA SpawnDamage             ; C44E
    LDA #$02                    ; C451
LC453:
    STA SpawnProBank            ; C453
LC456:
    LDA #$00                    ; C456
    STA SpawnFrameBank          ; C458
    LDA #$22                    ; C45B
    STA SpawnSpriteAttr         ; C45D
    LDA #$00                    ; C460
    STA SpawnByte15             ; C462
    LDA #$42                    ; C465
    STA $04                     ; C467
    LDA #$0C                    ; C469
    STA $05                     ; C46B
    JSR EmptyRoutineEE13        ; C46D
    JSR SpawnObjectSlots1to2    ; C470
    LDA #$04                    ; C473
    STA SndRequest              ; C475
    RTS                         ; C478
State31:
    RTS                         ; C479
StateMajor4:
    LDA #$02                    ; C47A
    STA AddrA000Bank            ; C47C
    JSR MapRomA000              ; C47E
    JSR DispatchGameState       ; C481
    RTS                         ; C484
StateMajor5:
    RTS                         ; C485
StateMajor6:
    RTS                         ; C486
LoadStage:
    LDA #$00                    ; C487
    STA MapScrollRequest        ; C489
    LDA PPUCTRL_Shadow          ; C48B
    AND #$7F                    ; C48D
    STA PPUCTRL                 ; C48F
    LDA PPUMASK_Shadow          ; C492
    AND #$F7                    ; C494
    AND #$EF                    ; C496
    STA PPUMASK                 ; C498
    JSR ClearPaletteBuffer      ; C49B
    JSR WaitVBlankStart         ; C49E
    JSR UploadPalette           ; C4A1
    LDA Reg4106_Shadow          ; C4A4
    STA VT_4106                 ; C4A6
    LDA StageNumber             ; C4A9
    ASL A                       ; C4AB
    TAY                         ; C4AC
    LDA LC001,Y                 ; C4AD
    STA $04                     ; C4B0
    LDA LC001+1,Y               ; C4B2
    STA $05                     ; C4B5
    BCC LC4C3                   ; C4B7
    LDA LC101,Y                 ; C4B9
    STA $04                     ; C4BC
    LDA LC102,Y                 ; C4BE
    STA $05                     ; C4C1
LC4C3:
    LDY #$00                    ; C4C3
    LDA ($04),Y                 ; C4C5
    STA StageLayout             ; C4C7
    INY                         ; C4C9
    LDA ($04),Y                 ; C4CA
    STA StageGfxBits            ; C4CC
    INY                         ; C4CE
    LDA ($04),Y                 ; C4CF
    STA StageRecordByte2        ; C4D1
    INY                         ; C4D3
    LDA ($04),Y                 ; C4D4
    STA StageRecordByte3        ; C4D6
    INY                         ; C4D8
    LDA ($04),Y                 ; C4D9
    STA StageChrBank0           ; C4DB
    INY                         ; C4DD
    LDA ($04),Y                 ; C4DE
    STA StageChrBank1           ; C4E0
    INY                         ; C4E2
    LDA ($04),Y                 ; C4E3
    STA StageChrHiBits          ; C4E5
    INY                         ; C4E7
    LDA ($04),Y                 ; C4E8
    STA StageRecordByte7        ; C4EA
    INY                         ; C4EC
    LDA ($04),Y                 ; C4ED
    STA StageFirstScreen        ; C4EF
    INY                         ; C4F1
    LDA ($04),Y                 ; C4F2
    STA StageFirstScreen+1      ; C4F4
    INY                         ; C4F6
    LDA ($04),Y                 ; C4F7
    STA StagePalettePtr         ; C4F9
    INY                         ; C4FB
    LDA ($04),Y                 ; C4FC
    STA StagePalettePtr+1       ; C4FE
    LDA Reg2010_Shadow          ; C500
    AND #$6D                    ; C502
    ORA #$04                    ; C504
    ORA StageGfxBits            ; C506
    STA Reg2010_Shadow          ; C508
    STA VT_GFXCTRL1             ; C50A
    LDA Reg2010_Shadow          ; C50D
    AND #$10                    ; C50F
    BEQ LC529                   ; C511
    LDA LaunchChrBase           ; C513
    CLC                         ; C515
    ADC #$01                    ; C516
    ASL A                       ; C518
    CLC                         ; C519
    ADC StageChrBank0           ; C51A
    STA StageChrBank0           ; C51C
    LDA LaunchChrBase           ; C51E
    CLC                         ; C520
    ADC #$01                    ; C521
    ASL A                       ; C523
    CLC                         ; C524
    ADC StageChrBank1           ; C525
    STA StageChrBank1           ; C527
LC529:
    LDA Reg2010_Shadow          ; C529
    AND #$10                    ; C52B
    BNE LC54B                   ; C52D
    LDA LaunchChrBase           ; C52F
    CLC                         ; C531
    ADC #$01                    ; C532
    ASL A                       ; C534
    ASL A                       ; C535
    ASL A                       ; C536
    ASL A                       ; C537
    CLC                         ; C538
    ADC StageChrBank0           ; C539
    STA StageChrBank0           ; C53B
    LDA LaunchChrBase           ; C53D
    CLC                         ; C53F
    ADC #$01                    ; C540
    ASL A                       ; C542
    ASL A                       ; C543
    ASL A                       ; C544
    ASL A                       ; C545
    CLC                         ; C546
    ADC StageChrBank1           ; C547
    STA StageChrBank1           ; C549
LC54B:
    LDA StageChrBank0           ; C54B
    STA ChrBank0000             ; C54D
    LDA StageChrBank1           ; C54F
    STA ChrBank0800             ; C551
    JSR WriteChrBanks           ; C553
    LDA Reg2018_Shadow          ; C556
    AND #$F7                    ; C558
    ORA StageChrHiBits          ; C55A
    STA Reg2018_Shadow          ; C55C
    STA VT_CHR_VA18             ; C55E
    JSR DrawStageNametables     ; C561
    LDA StagePalettePtr         ; C564
    STA $04                     ; C566
    LDA StagePalettePtr+1       ; C568
    STA $05                     ; C56A
    LDY #$00                    ; C56C
    LDX #$00                    ; C56E
LC570:
    LDA ($04),Y                 ; C570
    STA PaletteBuffer,X         ; C572
    INY                         ; C575
    LDA ($04),Y                 ; C576
    STA PaletteBytes+128,X      ; C578
    INY                         ; C57B
    INX                         ; C57C
    CPX #$10                    ; C57D
    BNE LC570                   ; C57F
    LDX #$00                    ; C581
LC583:
    LDA ($04),Y                 ; C583
    STA PaletteBytes+32,X       ; C585
    INY                         ; C588
    LDA ($04),Y                 ; C589
    STA PaletteBytes+160,X      ; C58B
    INY                         ; C58E
    INX                         ; C58F
    CPX #$10                    ; C590
    BNE LC583                   ; C592
    LDX #$00                    ; C594
LC596:
    LDA ($04),Y                 ; C596
    STA PaletteBytes+64,X       ; C598
    INY                         ; C59B
    LDA ($04),Y                 ; C59C
    STA PaletteBytes+192,X      ; C59E
    INY                         ; C5A1
    INX                         ; C5A2
    CPX #$10                    ; C5A3
    BNE LC596                   ; C5A5
    LDX #$00                    ; C5A7
LC5A9:
    LDA ($04),Y                 ; C5A9
    STA PaletteBytes+96,X       ; C5AB
    INY                         ; C5AE
    LDA ($04),Y                 ; C5AF
    STA PaletteBytes+224,X      ; C5B1
    INY                         ; C5B4
    INX                         ; C5B5
    CPX #$10                    ; C5B6
    BNE LC5A9                   ; C5B8
    LDA PaletteBuffer           ; C5BA
    STA PaletteBytes+8          ; C5BD
    STA PaletteBytes+16         ; C5C0
    STA PaletteBytes+24         ; C5C3
    LDA StageStartNametable     ; C5C6
    AND #$03                    ; C5C8
    STA $0F                     ; C5CA
    LDA PPUCTRL_Shadow          ; C5CC
    AND #$FC                    ; C5CE
    ORA $0F                     ; C5D0
    STA PPUCTRL_Shadow          ; C5D2
    LDA StageStartScrollY       ; C5D4
    AND #$0F                    ; C5D6
    ASL A                       ; C5D8
    ASL A                       ; C5D9
    ASL A                       ; C5DA
    ASL A                       ; C5DB
    STA ScrollY                 ; C5DC
    LDA StageStartScrollX       ; C5DE
    AND #$0F                    ; C5E0
    ASL A                       ; C5E2
    ASL A                       ; C5E3
    ASL A                       ; C5E4
    ASL A                       ; C5E5
    STA ScrollX                 ; C5E6
    LDA StageStartScrollY       ; C5E8
    AND #$10                    ; C5EA
    LSR A                       ; C5EC
    LSR A                       ; C5ED
    LSR A                       ; C5EE
    STA $0F                     ; C5EF
    LDA StageStartScrollX       ; C5F1
    AND #$10                    ; C5F3
    LSR A                       ; C5F5
    LSR A                       ; C5F6
    LSR A                       ; C5F7
    LSR A                       ; C5F8
    ORA $0F                     ; C5F9
    CLC                         ; C5FB
    ADC #$00                    ; C5FC
    AND #$03                    ; C5FE
    STA $0F                     ; C600
    LDA PPUCTRL_Shadow          ; C602
    AND #$FC                    ; C604
    ORA $0F                     ; C606
    STA PPUCTRL_Shadow          ; C608
    JSR WaitVBlankStart         ; C60A
    JSR UploadPalette           ; C60D
    LDA ScrollX                 ; C610
    STA PPUSCROLL               ; C612
    LDA ScrollY                 ; C615
    STA PPUSCROLL               ; C617
    LDA Reg2010_Shadow          ; C61A
    STA VT_GFXCTRL1             ; C61C
    LDA PPUCTRL_Shadow          ; C61F
    STA PPUCTRL                 ; C621
    LDA PPUMASK_Shadow          ; C624
    STA PPUMASK                 ; C626
    RTS                         ; C629
DrawStageNametables:
    LDA StageLayout             ; C62A
    AND #$03                    ; C62C
    JSR JumpTableA              ; C62E
    .word DrawNametablesLayout0 ; C631
    .word DrawNametablesLayout1 ; C633
; data region $11C635-$11C638 (table): bank 08E $C635: entries 2 and 3 of the DrawNametables jump table at $C631 (words $C668/$C687), read by JumpTableA at $C62E with StageLayout AND #$03
    .word DrawNametablesLayout2 ; C635
    .word DrawNametablesLayout3 ; C637
DrawNametablesLayout0:
    LDA #$00                    ; C639
    STA ScreenOffset            ; C63B
    LDA #$00                    ; C63D
    STA $00                     ; C63F
    LDA #$20                    ; C641
    STA $01                     ; C643
    JSR DrawNametable           ; C645
    RTS                         ; C648
DrawNametablesLayout1:
    LDA #$00                    ; C649
    STA ScreenOffset            ; C64B
    LDA #$00                    ; C64D
    STA $00                     ; C64F
    LDA #$20                    ; C651
    STA $01                     ; C653
    JSR DrawNametable           ; C655
    LDA #$01                    ; C658
    STA ScreenOffset            ; C65A
    LDA #$00                    ; C65C
    STA $00                     ; C65E
    LDA #$2C                    ; C660
    STA $01                     ; C662
    JSR DrawNametable           ; C664
    RTS                         ; C667
DrawNametablesLayout2:
    LDA #$00                    ; C668
    STA ScreenOffset            ; C66A
    LDA #$00                    ; C66C
    STA $00                     ; C66E
    LDA #$20                    ; C670
    STA $01                     ; C672
    JSR DrawNametable           ; C674
    LDA #$01                    ; C677
    STA ScreenOffset            ; C679
    LDA #$00                    ; C67B
    STA $00                     ; C67D
    LDA #$2C                    ; C67F
    STA $01                     ; C681
    JSR DrawNametable           ; C683
    RTS                         ; C686
DrawNametablesLayout3:
    LDA #$00                    ; C687
    STA ScreenOffset            ; C689
    LDA #$00                    ; C68B
    STA $00                     ; C68D
    LDA #$20                    ; C68F
    STA $01                     ; C691
    JSR DrawNametable           ; C693
    RTS                         ; C696
DrawNametable:
    LDA StageFirstScreen        ; C697
    CLC                         ; C699
    ADC ScreenOffset            ; C69A
    STA $06                     ; C69C
    LDA StageFirstScreen+1      ; C69E
    ADC #$00                    ; C6A0
    STA $07                     ; C6A2
    LSR $06                     ; C6A4
    ROR $07                     ; C6A6
    LSR $06                     ; C6A8
    ROR $07                     ; C6AA
    LSR $06                     ; C6AC
    ROR $07                     ; C6AE
    LDA #$0C                    ; C6B0
    CLC                         ; C6B2
    ADC $06                     ; C6B3
    STA $02                     ; C6B5
    LDA #$00                    ; C6B7
    CLC                         ; C6B9
    ADC $07                     ; C6BA
    STA $03                     ; C6BC
    LDA $02                     ; C6BE
    ASL A                       ; C6C0
    STA Addr8000Bank            ; C6C1
    JSR MapRom8000              ; C6C3
    LDA StageFirstScreen        ; C6C6
    CLC                         ; C6C8
    ADC ScreenOffset            ; C6C9
    AND #$07                    ; C6CB
    STA $07                     ; C6CD
    LDA StageFirstScreen+1      ; C6CF
    ADC #$00                    ; C6D1
    STA $06                     ; C6D3
    ASL $07                     ; C6D5
    ASL $07                     ; C6D7
    LDA $07                     ; C6D9
    CLC                         ; C6DB
    ADC #$80                    ; C6DC
    STA $05                     ; C6DE
    LDA $06                     ; C6E0
    STA $04                     ; C6E2
    LDA $01                     ; C6E4
    STA PPUADDR                 ; C6E6
    LDA $00                     ; C6E9
    STA PPUADDR                 ; C6EB
    LDA #$00                    ; C6EE
    STA $06                     ; C6F0
    LDA #$04                    ; C6F2
    STA $07                     ; C6F4
    LDY #$00                    ; C6F6
LC6F8:
    LDA ($04),Y                 ; C6F8
    STA PPUDATA                 ; C6FA
    LDA $04                     ; C6FD
    CLC                         ; C6FF
    ADC #$01                    ; C700
    STA $04                     ; C702
    LDA $05                     ; C704
    ADC #$00                    ; C706
    STA $05                     ; C708
    LDA $06                     ; C70A
    SEC                         ; C70C
    SBC #$01                    ; C70D
    STA $06                     ; C70F
    LDA $07                     ; C711
    SBC #$00                    ; C713
    STA $07                     ; C715
    LDA $06                     ; C717
    ORA $07                     ; C719
    BNE LC6F8                   ; C71B
    LDA $04                     ; C71D
    SEC                         ; C71F
    SBC #$40                    ; C720
    STA $04                     ; C722
    LDA $05                     ; C724
    SBC #$00                    ; C726
    STA $05                     ; C728
    LDA $01                     ; C72A
    AND #$04                    ; C72C
    STA $00                     ; C72E
    LDA $01                     ; C730
    AND #$08                    ; C732
    LSR A                       ; C734
    ORA $00                     ; C735
    ASL A                       ; C737
    ASL A                       ; C738
    ASL A                       ; C739
    ASL A                       ; C73A
    TAX                         ; C73B
    LDY #$00                    ; C73C
LC73E:
    LDA ($04),Y                 ; C73E
    STA AttrTableCopy,X         ; C740
    INX                         ; C743
    INY                         ; C744
    CPY #$40                    ; C745
    BNE LC73E                   ; C747
    RTS                         ; C749
QueueScreenBlockX2:
    TYA                         ; C74A
    PHA                         ; C74B
    TXA                         ; C74C
    PHA                         ; C74D
    LSR $05                     ; C74E
    ROR $04                     ; C750
    LSR $03                     ; C752
    ROR $02                     ; C754
    LDA $05                     ; C756
    LSR A                       ; C758
    LSR A                       ; C759
    CLC                         ; C75A
    ADC StageFirstScreen        ; C75B
    LSR A                       ; C75D
    LSR A                       ; C75E
    LSR A                       ; C75F
    CLC                         ; C760
    ADC #$0C                    ; C761
    ASL A                       ; C763
    STA Addr8000Bank            ; C764
    JSR MapRom8000              ; C766
    LDA $05                     ; C769
    AND #$03                    ; C76B
    STA $01                     ; C76D
    LDA $05                     ; C76F
    LSR A                       ; C771
    LSR A                       ; C772
    CLC                         ; C773
    ADC StageFirstScreen        ; C774
    AND #$07                    ; C776
    ASL A                       ; C778
    ASL A                       ; C779
    CLC                         ; C77A
    ADC $01                     ; C77B
    CLC                         ; C77D
    ADC #$80                    ; C77E
    STA $05                     ; C780
    LDA $03                     ; C782
    CLC                         ; C784
    AND #$0F                    ; C785
    ADC #$20                    ; C787
    STA $03                     ; C789
    LDX #$00                    ; C78B
LC78D:
    LDY #$00                    ; C78D
    TXA                         ; C78F
    PHA                         ; C790
    LDX VramQueueWrite          ; C791
    LDA $03                     ; C793
    STA VramQueue,X             ; C795
    INX                         ; C798
    LDA $02                     ; C799
    STA VramQueue,X             ; C79B
    INX                         ; C79E
    LDA $06                     ; C79F
    SEC                         ; C7A1
    SBC #$01                    ; C7A2
    ORA #$40                    ; C7A4
    STA VramQueue,X             ; C7A6
    INX                         ; C7A9
LC7AA:
    LDA ($04),Y                 ; C7AA
    STA VramQueue,X             ; C7AC
    INX                         ; C7AF
    INY                         ; C7B0
    CPY $06                     ; C7B1
    BNE LC7AA                   ; C7B3
    STX VramQueueWrite          ; C7B5
    PLA                         ; C7B7
    TAX                         ; C7B8
    LDA $04                     ; C7B9
    CLC                         ; C7BB
    ADC #$20                    ; C7BC
    STA $04                     ; C7BE
    LDA $05                     ; C7C0
    ADC #$00                    ; C7C2
    STA $05                     ; C7C4
    LDA $02                     ; C7C6
    CLC                         ; C7C8
    ADC #$20                    ; C7C9
    STA $02                     ; C7CB
    LDA $03                     ; C7CD
    ADC #$00                    ; C7CF
    STA $03                     ; C7D1
    INX                         ; C7D3
    CPX $07                     ; C7D4
    BNE LC78D                   ; C7D6
    PLA                         ; C7D8
    TAX                         ; C7D9
    PLA                         ; C7DA
    TAY                         ; C7DB
    RTS                         ; C7DC
QueueScreenBlockX2_2:
    TYA                         ; C7DD
    PHA                         ; C7DE
    TXA                         ; C7DF
    PHA                         ; C7E0
    LSR $05                     ; C7E1
    ROR $04                     ; C7E3
    LSR $03                     ; C7E5
    ROR $02                     ; C7E7
    LDA $05                     ; C7E9
    LSR A                       ; C7EB
    LSR A                       ; C7EC
    CLC                         ; C7ED
    ADC StageFirstScreen        ; C7EE
    LSR A                       ; C7F0
    LSR A                       ; C7F1
    LSR A                       ; C7F2
    CLC                         ; C7F3
    ADC #$0C                    ; C7F4
    ASL A                       ; C7F6
; data region $11C7F7-$11C7FD (code): code that decoded code at $C7F6 (bank 08E) branches, falls or calls into; not decoded by disasm.py
    STA Addr8000Bank            ; C7F7
    JSR MapRom8000              ; C7F9
    LDX #$00                    ; C7FC
CopyScreenAttributeRow:
    LDY #$00                    ; C7FE
CopyScreenAttribute:
    TYA                         ; C800
    PHA                         ; C801
    STA ScreenOffset            ; C802
    CLC                         ; C804
    ADC $04                     ; C805
    STA $00                     ; C807
    LDA $05                     ; C809
    ADC #$00                    ; C80B
    AND #$03                    ; C80D
    STA $01                     ; C80F
    LSR $01                     ; C811
    ROR $00                     ; C813
    LSR $01                     ; C815
    ROR $00                     ; C817
    LSR $01                     ; C819
    ROR $00                     ; C81B
    LSR $01                     ; C81D
    ROR $00                     ; C81F
    LSR $01                     ; C821
    ROR $00                     ; C823
    LSR $01                     ; C825
    ROR $00                     ; C827
    LSR $01                     ; C829
    ROR $00                     ; C82B
    ASL $00                     ; C82D
    ASL $00                     ; C82F
    ASL $00                     ; C831
    LDA $04                     ; C833
    CLC                         ; C835
    ADC ScreenOffset            ; C836
    AND #$1F                    ; C838
    LSR A                       ; C83A
    LSR A                       ; C83B
    CLC                         ; C83C
    ADC $00                     ; C83D
    CLC                         ; C83F
    ADC #$C0                    ; C840
    STA $00                     ; C842
    LDA #$03                    ; C844
    STA $01                     ; C846
    LDA $05                     ; C848
    LSR A                       ; C84A
    LSR A                       ; C84B
    CLC                         ; C84C
    ADC StageFirstScreen        ; C84D
    AND #$07                    ; C84F
    ASL A                       ; C851
    ASL A                       ; C852
    CLC                         ; C853
    ADC $01                     ; C854
    CLC                         ; C856
    ADC #$80                    ; C857
    STA $01                     ; C859
    LDY #$00                    ; C85B
    LDA ($00),Y                 ; C85D
    STA $0E                     ; C85F
    LDA $04                     ; C861
    CLC                         ; C863
    ADC ScreenOffset            ; C864
    AND #$40                    ; C866
    LSR A                       ; C868
    LSR A                       ; C869
    LSR A                       ; C86A
    LSR A                       ; C86B
    LSR A                       ; C86C
    STA $0F                     ; C86D
    LDA $04                     ; C86F
    CLC                         ; C871
    ADC ScreenOffset            ; C872
    AND #$02                    ; C874
    LSR A                       ; C876
    CLC                         ; C877
    ADC $0F                     ; C878
    TAY                         ; C87A
    LDA $0E                     ; C87B
    AND LC96F,Y                 ; C87D
CopyScreenAttributeShift:
    CPY #$00                    ; C880
    BEQ LC88A                   ; C882
    LSR A                       ; C884
    LSR A                       ; C885
    DEY                         ; C886
    JMP CopyScreenAttributeShift; C887
LC88A:
    STA $0F                     ; C88A
    PLA                         ; C88C
    TAY                         ; C88D
    CLC                         ; C88E
    ADC $02                     ; C88F
    STA $00                     ; C891
    LDA $03                     ; C893
    ADC #$00                    ; C895
    AND #$03                    ; C897
    STA $01                     ; C899
    TXA                         ; C89B
    PHA                         ; C89C
    TYA                         ; C89D
    PHA                         ; C89E
    LSR $01                     ; C89F
    ROR $00                     ; C8A1
    LSR $01                     ; C8A3
    ROR $00                     ; C8A5
    LSR $01                     ; C8A7
    ROR $00                     ; C8A9
    LSR $01                     ; C8AB
    ROR $00                     ; C8AD
    LSR $01                     ; C8AF
    ROR $00                     ; C8B1
    LSR $01                     ; C8B3
    ROR $00                     ; C8B5
    LSR $01                     ; C8B7
    ROR $00                     ; C8B9
    ASL $00                     ; C8BB
    ASL $00                     ; C8BD
    ASL $00                     ; C8BF
    LDA $02                     ; C8C1
    CLC                         ; C8C3
    ADC ScreenOffset            ; C8C4
    AND #$1F                    ; C8C6
    LSR A                       ; C8C8
    LSR A                       ; C8C9
    CLC                         ; C8CA
    ADC $00                     ; C8CB
    STA $00                     ; C8CD
    LDA $03                     ; C8CF
    AND #$04                    ; C8D1
    ASL A                       ; C8D3
    ASL A                       ; C8D4
    ASL A                       ; C8D5
    ASL A                       ; C8D6
    CLC                         ; C8D7
    ADC $00                     ; C8D8
    TAX                         ; C8DA
    LDA $03                     ; C8DB
    AND #$FC                    ; C8DD
    CLC                         ; C8DF
    ADC #$03                    ; C8E0
    CLC                         ; C8E2
    ADC #$20                    ; C8E3
    STA $01                     ; C8E5
    LDA $00                     ; C8E7
    CLC                         ; C8E9
    ADC #$C0                    ; C8EA
    STA $00                     ; C8EC
    LDA $02                     ; C8EE
    CLC                         ; C8F0
    ADC ScreenOffset            ; C8F1
    AND #$40                    ; C8F3
    LSR A                       ; C8F5
    LSR A                       ; C8F6
    LSR A                       ; C8F7
    LSR A                       ; C8F8
    LSR A                       ; C8F9
    STA $0E                     ; C8FA
    LDA $02                     ; C8FC
    CLC                         ; C8FE
    ADC ScreenOffset            ; C8FF
    AND #$02                    ; C901
    LSR A                       ; C903
    CLC                         ; C904
    ADC $0E                     ; C905
    ASL A                       ; C907
    ASL A                       ; C908
    CLC                         ; C909
    ADC $0F                     ; C90A
    TAY                         ; C90C
    LDA AttrTableCopy,X         ; C90D
    AND LC983,Y                 ; C910
    ORA LC973,Y                 ; C913
    STA AttrTableCopy,X         ; C916
    LDA AttrTableCopy,X         ; C919
    STA $0E                     ; C91C
    LDX VramQueueWrite          ; C91E
    LDA $01                     ; C920
    STA VramQueue,X             ; C922
    INX                         ; C925
    LDA $00                     ; C926
    STA VramQueue,X             ; C928
    INX                         ; C92B
    LDA #$40                    ; C92C
    STA VramQueue,X             ; C92E
    INX                         ; C931
    LDA $0E                     ; C932
    STA VramQueue,X             ; C934
    INX                         ; C937
    STX VramQueueWrite          ; C938
    PLA                         ; C93A
    TAY                         ; C93B
    PLA                         ; C93C
    TAX                         ; C93D
    INY                         ; C93E
    INY                         ; C93F
    CPY $06                     ; C940
    BEQ LC947                   ; C942
    JMP CopyScreenAttribute     ; C944
LC947:
    LDA $04                     ; C947
    CLC                         ; C949
    ADC #$40                    ; C94A
    STA $04                     ; C94C
    LDA $05                     ; C94E
    ADC #$00                    ; C950
    STA $05                     ; C952
    LDA $02                     ; C954
    CLC                         ; C956
    ADC #$40                    ; C957
    STA $02                     ; C959
    LDA $03                     ; C95B
    ADC #$00                    ; C95D
    STA $03                     ; C95F
    INX                         ; C961
    INX                         ; C962
    CPX $07                     ; C963
    BEQ LC96A                   ; C965
    JMP CopyScreenAttributeRow  ; C967
LC96A:
    PLA                         ; C96A
    TAX                         ; C96B
    PLA                         ; C96C
    TAY                         ; C96D
    RTS                         ; C96E
LC96F:
; data region $11C96F-$11C96F (table): bank 08E $C96F: entry 0 ($03) of the 4-entry attribute mask table ($03 $0C $30 $C0), read by AND $C96F,Y at $C87D with Y = ((($04 + $17) AND $40) >> 5) + ((($04 + $17) AND $02) >> 1), 0-3 (computed at $C861-$C87A); the rest of the table is counted as a copy of the same table in other games. No recording ran this copy of the routine (decoded statically)
    .byte $03,$0C,$30,$C0
LC973:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LC983:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
    LDA PPUCTRL_Shadow          ; C993
    AND #$7F                    ; C995
    STA PPUCTRL                 ; C997
    LDA PPUMASK_Shadow          ; C99A
    AND #$F7                    ; C99C
    AND #$EF                    ; C99E
    STA PPUMASK                 ; C9A0
    JSR ClearPaletteBuffer      ; C9A3
    JSR WaitVBlankStart         ; C9A6
    JSR UploadPalette           ; C9A9
    LDA Reg4106_Shadow          ; C9AC
    STA VT_4106                 ; C9AE
    LDA MapNumber               ; C9B1
    ASL A                       ; C9B3
    TAY                         ; C9B4
    LDA LC355,Y                 ; C9B5
    STA $04                     ; C9B8
    LDA LC355+1,Y               ; C9BA
    STA $05                     ; C9BD
    BCC LC9CB                   ; C9BF
    LDA LC453+2,Y               ; C9C1
    STA $04                     ; C9C4
    LDA LC456,Y                 ; C9C6
    STA $05                     ; C9C9
LC9CB:
    LDY #$00                    ; C9CB
    LDA ($04),Y                 ; C9CD
    STA MapBank                 ; C9CF
    INY                         ; C9D1
    LDA ($04),Y                 ; C9D2
    STA MapGfxBits              ; C9D4
    INY                         ; C9D6
    LDA ($04),Y                 ; C9D7
    STA $00                     ; C9D9
    INY                         ; C9DB
    LDA ($04),Y                 ; C9DC
    STA $01                     ; C9DE
    LDA MapBank                 ; C9E0
    STA Addr8000Bank            ; C9E2
    JSR MapRom8000              ; C9E4
    LDY #$00                    ; C9E7
    LDA ($00),Y                 ; C9E9
    STA MapHeight               ; C9EB
    INY                         ; C9ED
    LDA ($00),Y                 ; C9EE
    STA MapWidth                ; C9F0
    INY                         ; C9F2
    LDA ($00),Y                 ; C9F3
    STA MapBottomLimit          ; C9F5
    INY                         ; C9F7
    LDA ($00),Y                 ; C9F8
    STA MapBottomLimit+1        ; C9FA
    INY                         ; C9FC
    LDA ($00),Y                 ; C9FD
    STA MapRightLimit           ; C9FF
    INY                         ; CA01
    LDA ($00),Y                 ; CA02
    STA MapRightLimit+1         ; CA04
    INY                         ; CA06
    LDA ($00),Y                 ; CA07
    STA MapChrBank0             ; CA09
    INY                         ; CA0B
    LDA ($00),Y                 ; CA0C
    STA MapChrBank1             ; CA0E
    INY                         ; CA10
    LDA ($00),Y                 ; CA11
    STA MapChrHiBits            ; CA13
    INY                         ; CA15
    LDA ($00),Y                 ; CA16
    STA MapHeaderByte           ; CA18
    INY                         ; CA1A
    LDA ($00),Y                 ; CA1B
    STA MapScreenTable          ; CA1D
    INY                         ; CA1F
    LDA ($00),Y                 ; CA20
    STA MapScreenTable+1        ; CA22
    INY                         ; CA24
    LDA ($00),Y                 ; CA25
    STA MapMetatileTable        ; CA27
    INY                         ; CA29
    LDA ($00),Y                 ; CA2A
    STA MapMetatileTable+1      ; CA2C
    INY                         ; CA2E
    LDA ($00),Y                 ; CA2F
    STA MapPalettePtr           ; CA31
    INY                         ; CA33
    LDA ($00),Y                 ; CA34
    STA MapPalettePtr+1         ; CA36
    INY                         ; CA38
    LDA ($00),Y                 ; CA39
    STA MapScreenInfoTable      ; CA3B
    INY                         ; CA3D
    LDA ($00),Y                 ; CA3E
    STA MapScreenInfoTable+1    ; CA40
    INY                         ; CA42
    LDA ($00),Y                 ; CA43
    STA MapHeaderWord78         ; CA45
    INY                         ; CA47
    LDA ($00),Y                 ; CA48
    STA MapHeaderWord78+1       ; CA4A
    INY                         ; CA4C
    LDA ($00),Y                 ; CA4D
    STA MapHeaderWord7C         ; CA4F
    INY                         ; CA51
    LDA ($00),Y                 ; CA52
    STA MapHeaderWord7C+1       ; CA54
    LDA #$00                    ; CA56
    STA ScrollY                 ; CA58
    STA ScrollX                 ; CA5A
    STA CamTileRow              ; CA5C
    STA CamTileCol              ; CA5E
    LDA #$00                    ; CA60
    STA MapRecordIndex          ; CA62
    STA MapRecordByte1          ; CA65
    STA MapScrollRequest        ; CA68
    LDA Reg2010_Shadow          ; CA6A
    AND #$6D                    ; CA6C
    ORA #$04                    ; CA6E
    ORA MapGfxBits              ; CA70
    STA Reg2010_Shadow          ; CA72
    STA VT_GFXCTRL1             ; CA74
    LDA Reg2010_Shadow          ; CA77
    AND #$10                    ; CA79
    BEQ LCA93                   ; CA7B
    LDA LaunchChrBase           ; CA7D
    CLC                         ; CA7F
    ADC #$02                    ; CA80
    ASL A                       ; CA82
    CLC                         ; CA83
    ADC MapChrBank0             ; CA84
    STA MapChrBank0             ; CA86
    LDA LaunchChrBase           ; CA88
    CLC                         ; CA8A
    ADC #$02                    ; CA8B
    ASL A                       ; CA8D
    CLC                         ; CA8E
    ADC MapChrBank1             ; CA8F
    STA MapChrBank1             ; CA91
LCA93:
    LDA Reg2010_Shadow          ; CA93
    AND #$10                    ; CA95
    BNE LCAB5                   ; CA97
    LDA LaunchChrBase           ; CA99
    CLC                         ; CA9B
    ADC #$02                    ; CA9C
    ASL A                       ; CA9E
    ASL A                       ; CA9F
    ASL A                       ; CAA0
    ASL A                       ; CAA1
    CLC                         ; CAA2
    ADC MapChrBank0             ; CAA3
    STA MapChrBank0             ; CAA5
    LDA LaunchChrBase           ; CAA7
    CLC                         ; CAA9
    ADC #$02                    ; CAAA
    ASL A                       ; CAAC
    ASL A                       ; CAAD
    ASL A                       ; CAAE
    ASL A                       ; CAAF
    CLC                         ; CAB0
    ADC MapChrBank1             ; CAB1
    STA MapChrBank1             ; CAB3
LCAB5:
    LDA MapChrBank0             ; CAB5
    STA ChrBank0000             ; CAB7
    LDA MapChrBank1             ; CAB9
    STA ChrBank0800             ; CABB
    JSR WriteChrBanks           ; CABD
    LDA Reg2018_Shadow          ; CAC0
    AND #$F7                    ; CAC2
    ORA MapChrHiBits            ; CAC4
    STA Reg2018_Shadow          ; CAC6
    STA VT_CHR_VA18             ; CAC8
    JSR DrawMapScreen           ; CACB
    LDA CamScreenRow            ; CACE
    STA MapScreenRow            ; CAD0
    LDA CamScreenCol            ; CAD2
    STA MapScreenCol            ; CAD4
    LDA CamMetaRow              ; CAD6
    STA MapMetaRow              ; CAD8
    LDA CamMetaCol              ; CADA
    STA MapMetaCol              ; CADC
    LDA CamTileRow              ; CADE
    STA MapTileRow              ; CAE0
    LDA CamTileCol              ; CAE2
    STA MapTileCol              ; CAE4
    JSR GetMapScreenInfo        ; CAE6
    STA MapScrollFlags          ; CAE9
    LDA MapPalettePtr           ; CAEB
    STA $04                     ; CAED
    LDA MapPalettePtr+1         ; CAEF
    STA $05                     ; CAF1
    LDY #$00                    ; CAF3
    LDX #$00                    ; CAF5
LCAF7:
    LDA ($04),Y                 ; CAF7
    STA PaletteBuffer,X         ; CAF9
    INY                         ; CAFC
    LDA ($04),Y                 ; CAFD
    STA PaletteBytes+128,X      ; CAFF
    INY                         ; CB02
    INX                         ; CB03
    CPX #$10                    ; CB04
    BNE LCAF7                   ; CB06
    LDX #$00                    ; CB08
LCB0A:
    LDA ($04),Y                 ; CB0A
    STA PaletteBytes+32,X       ; CB0C
    INY                         ; CB0F
    LDA ($04),Y                 ; CB10
    STA PaletteBytes+160,X      ; CB12
    INY                         ; CB15
    INX                         ; CB16
    CPX #$10                    ; CB17
    BNE LCB0A                   ; CB19
    LDX #$00                    ; CB1B
LCB1D:
    LDA ($04),Y                 ; CB1D
    STA PaletteBytes+64,X       ; CB1F
    INY                         ; CB22
    LDA ($04),Y                 ; CB23
    STA PaletteBytes+192,X      ; CB25
    INY                         ; CB28
    INX                         ; CB29
    CPX #$10                    ; CB2A
    BNE LCB1D                   ; CB2C
    LDX #$00                    ; CB2E
LCB30:
    LDA ($04),Y                 ; CB30
    STA PaletteBytes+96,X       ; CB32
    INY                         ; CB35
    LDA ($04),Y                 ; CB36
    STA PaletteBytes+224,X      ; CB38
    INY                         ; CB3B
    INX                         ; CB3C
    CPX #$10                    ; CB3D
    BNE LCB30                   ; CB3F
    LDA PaletteBuffer           ; CB41
    STA PaletteBytes+8          ; CB44
    STA PaletteBytes+16         ; CB47
    STA PaletteBytes+24         ; CB4A
    JSR WaitVBlankStart         ; CB4D
    JSR UploadPalette           ; CB50
    LDA ScrollX                 ; CB53
    STA PPUSCROLL               ; CB55
    LDA ScrollY                 ; CB58
    STA PPUSCROLL               ; CB5A
    LDA Reg2010_Shadow          ; CB5D
    STA VT_GFXCTRL1             ; CB5F
    LDA PPUCTRL_Shadow          ; CB62
    STA PPUCTRL                 ; CB64
    LDA PPUMASK_Shadow          ; CB67
    STA PPUMASK                 ; CB69
    RTS                         ; CB6C
; data region $11CB6D-$11CB7A (unused): bank 08E $CB6D-$CB7A: the first 14 bytes of a library map routine that nothing calls (LDA $5E / STA $60 / LDA $62 / STA $64 / LDA $66 / STA $68 / LDA #$1E, then from $CB7B, decoded as library code: PHA and $1E times BuildMapRow, WaitVBlankStart, NmiVramBurst and a step to the next row; RTS at $CBB5), the same routine as Fungi's $EF43; they decode as code from the byte after the RTS at $CB6C, and no operand, word or immediate pair in banks 080-08F gives $CB6D
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LCB7B:
    PHA                         ; CB7B
    LDA CamScreenCol            ; CB7C
    STA MapScreenCol            ; CB7E
    LDA CamMetaCol              ; CB80
    STA MapMetaCol              ; CB82
    LDA CamTileCol              ; CB84
    STA MapTileCol              ; CB86
    JSR BuildMapRow             ; CB88
    JSR WaitVBlankStart         ; CB8B
    JSR NmiVramBurst            ; CB8E
    INC MapTileRow              ; CB91
    LDA MapTileRow              ; CB93
    CMP #$1E                    ; CB95
    BNE LCB9B                   ; CB97
    LDA #$00                    ; CB99
LCB9B:
    STA MapTileRow              ; CB9B
    AND #$01                    ; CB9D
    BNE LCBAF                   ; CB9F
    INC MapMetaRow              ; CBA1
    LDA MapMetaRow              ; CBA3
    CMP #$10                    ; CBA5
    BCC LCBAF                   ; CBA7
    LDA #$00                    ; CBA9
    STA MapMetaRow              ; CBAB
    INC MapScreenRow            ; CBAD
LCBAF:
    PLA                         ; CBAF
    SEC                         ; CBB0
    SBC #$01                    ; CBB1
    BNE LCB7B                   ; CBB3
    RTS                         ; CBB5
DrawMapScreen:
    LDA CamScreenCol            ; CBB6
    STA MapScreenCol            ; CBB8
    LDA CamMetaCol              ; CBBA
    STA MapMetaCol              ; CBBC
    LDA CamTileCol              ; CBBE
    STA MapTileCol              ; CBC0
    LDA #$20                    ; CBC2
LCBC4:
    PHA                         ; CBC4
    LDA CamScreenRow            ; CBC5
    STA MapScreenRow            ; CBC7
    LDA CamMetaRow              ; CBC9
    STA MapMetaRow              ; CBCB
    LDA CamTileRow              ; CBCD
    STA MapTileRow              ; CBCF
    JSR BuildMapColumn          ; CBD1
    JSR WaitVBlankStart         ; CBD4
    JSR UploadMapColumn         ; CBD7
    JSR FlushVramQueue          ; CBDA
    INC MapTileCol              ; CBDD
    LDA MapTileCol              ; CBDF
    AND #$3F                    ; CBE1
    STA MapTileCol              ; CBE3
    AND #$01                    ; CBE5
    BNE LCBF7                   ; CBE7
    INC MapMetaCol              ; CBE9
    LDA MapMetaCol              ; CBEB
    CMP #$10                    ; CBED
    BCC LCBF7                   ; CBEF
    LDA #$00                    ; CBF1
    STA MapMetaCol              ; CBF3
    INC MapScreenCol            ; CBF5
LCBF7:
    PLA                         ; CBF7
    SEC                         ; CBF8
    SBC #$01                    ; CBF9
    BNE LCBC4                   ; CBFB
    RTS                         ; CBFD
BuildMapRow:
    JSR MapRowOffset            ; CBFE
    LDA #$10                    ; CC01
    STA HitHalfWidth            ; CC03
LCC05:
    JSR MapScreenIndex          ; CC05
    JSR MapMetatileOffset       ; CC08
    JSR GetMapMetatile          ; CC0B
    LDA MapTileCol              ; CC0E
    AND #$1F                    ; CC10
    TAX                         ; CC12
    LDA ($04),Y                 ; CC13
    STA MapRowStrip,X           ; CC15
    INY                         ; CC18
    INX                         ; CC19
    LDA ($04),Y                 ; CC1A
    STA MapRowStrip,X           ; CC1C
    JSR SetMetatileAttribute    ; CC1F
    INC MapTileCol              ; CC22
    INC MapTileCol              ; CC24
    LDA MapTileCol              ; CC26
    AND #$1F                    ; CC28
    STA MapTileCol              ; CC2A
    AND #$01                    ; CC2C
    BNE LCC3E                   ; CC2E
    INC MapMetaCol              ; CC30
    LDA MapMetaCol              ; CC32
    CMP #$10                    ; CC34
    BCC LCC3E                   ; CC36
    LDA #$00                    ; CC38
    STA MapMetaCol              ; CC3A
    INC MapScreenCol            ; CC3C
LCC3E:
    DEC HitHalfWidth            ; CC3E
    BNE LCC05                   ; CC40
    LDA MapScrollRequest        ; CC42
    ORA #$10                    ; CC44
    STA MapScrollRequest        ; CC46
    LDA MapTileRow              ; CC48
    STA MapRowPpuAddr           ; CC4A
    LDA #$00                    ; CC4C
    STA MapRowPpuAddr+1         ; CC4E
    ASL MapRowPpuAddr           ; CC50
    ROL MapRowPpuAddr+1         ; CC52
    ASL MapRowPpuAddr           ; CC54
    ROL MapRowPpuAddr+1         ; CC56
    ASL MapRowPpuAddr           ; CC58
    ROL MapRowPpuAddr+1         ; CC5A
    ASL MapRowPpuAddr           ; CC5C
    ROL MapRowPpuAddr+1         ; CC5E
    ASL MapRowPpuAddr           ; CC60
    ROL MapRowPpuAddr+1         ; CC62
    LDA MapRowPpuAddr+1         ; CC64
    CLC                         ; CC66
    ADC #$20                    ; CC67
    STA MapRowPpuAddr+1         ; CC69
    LDA #$23                    ; CC6B
    STA $01                     ; CC6D
    LDA MapTileCol              ; CC6F
    LSR A                       ; CC71
    LSR A                       ; CC72
    CLC                         ; CC73
    ADC #$C0                    ; CC74
    STA $00                     ; CC76
    LDA MapTileRow              ; CC78
    AND #$1C                    ; CC7A
    ASL A                       ; CC7C
    CLC                         ; CC7D
    ADC $00                     ; CC7E
    STA $00                     ; CC80
    LDA #$08                    ; CC82
    STA $0F                     ; CC84
    LDA $00                     ; CC86
    AND #$3F                    ; CC88
    TAY                         ; CC8A
    LDX VramQueueWrite          ; CC8B
LCC8D:
    LDA $01                     ; CC8D
    STA VramQueue,X             ; CC8F
    INX                         ; CC92
    LDA $00                     ; CC93
    STA VramQueue,X             ; CC95
    INX                         ; CC98
    LDA #$00                    ; CC99
    STA VramQueue,X             ; CC9B
    INX                         ; CC9E
    LDA AttrTableCopy,Y         ; CC9F
    STA VramQueue,X             ; CCA2
    INX                         ; CCA5
    LDA $00                     ; CCA6
    CLC                         ; CCA8
    ADC #$01                    ; CCA9
    STA $00                     ; CCAB
    TYA                         ; CCAD
    CLC                         ; CCAE
    ADC #$01                    ; CCAF
    TAY                         ; CCB1
    DEC $0F                     ; CCB2
    BNE LCC8D                   ; CCB4
    STX VramQueueWrite          ; CCB6
    RTS                         ; CCB8
BuildMapColumn:
    JSR MapRowOffset            ; CCB9
    LDA #$0F                    ; CCBC
    STA HitHalfWidth            ; CCBE
LCCC0:
    JSR MapScreenIndex          ; CCC0
    JSR MapMetatileOffset       ; CCC3
    JSR GetMapMetatile          ; CCC6
    LDA MapTileRow              ; CCC9
    AND #$1F                    ; CCCB
    TAX                         ; CCCD
    LDA ($04),Y                 ; CCCE
    STA MapColumnStrip,X        ; CCD0
    INY                         ; CCD3
    INY                         ; CCD4
    INX                         ; CCD5
    LDA ($04),Y                 ; CCD6
    STA MapColumnStrip,X        ; CCD8
    JSR SetMetatileAttribute_2  ; CCDB
    INC MapTileRow              ; CCDE
    INC MapTileRow              ; CCE0
    LDA MapTileRow              ; CCE2
    CMP #$1E                    ; CCE4
    BNE LCCEA                   ; CCE6
    LDA #$00                    ; CCE8
LCCEA:
    STA MapTileRow              ; CCEA
    AND #$01                    ; CCEC
    BNE LCCFE                   ; CCEE
    INC MapMetaRow              ; CCF0
    LDA MapMetaRow              ; CCF2
    CMP #$10                    ; CCF4
    BCC LCCFE                   ; CCF6
    LDA #$00                    ; CCF8
    STA MapMetaRow              ; CCFA
    INC MapScreenRow            ; CCFC
LCCFE:
    DEC HitHalfWidth            ; CCFE
    BNE LCCC0                   ; CD00
    LDA MapScrollRequest        ; CD02
    ORA #$20                    ; CD04
    STA MapScrollRequest        ; CD06
    LDA MapTileCol              ; CD08
    STA MapColPpuAddr           ; CD0A
    LDA #$20                    ; CD0C
    STA MapColPpuAddr+1         ; CD0E
    LDA #$23                    ; CD10
    STA $01                     ; CD12
    LDA MapTileCol              ; CD14
    LSR A                       ; CD16
    LSR A                       ; CD17
    CLC                         ; CD18
    ADC #$C0                    ; CD19
    STA $00                     ; CD1B
    LDA #$08                    ; CD1D
    STA $0F                     ; CD1F
    LDA MapTileCol              ; CD21
    LSR A                       ; CD23
    LSR A                       ; CD24
    TAY                         ; CD25
    LDX VramQueueWrite          ; CD26
LCD28:
    LDA $01                     ; CD28
    STA VramQueue,X             ; CD2A
    INX                         ; CD2D
    LDA $00                     ; CD2E
    STA VramQueue,X             ; CD30
    INX                         ; CD33
    LDA #$00                    ; CD34
    STA VramQueue,X             ; CD36
    INX                         ; CD39
    LDA AttrTableCopy,Y         ; CD3A
    STA VramQueue,X             ; CD3D
    INX                         ; CD40
    LDA $00                     ; CD41
    CLC                         ; CD43
    ADC #$08                    ; CD44
    STA $00                     ; CD46
    TYA                         ; CD48
    CLC                         ; CD49
    ADC #$08                    ; CD4A
    TAY                         ; CD4C
    DEC $0F                     ; CD4D
    BNE LCD28                   ; CD4F
    STX VramQueueWrite          ; CD51
    RTS                         ; CD53
MapRowOffset:
    LDA MapScreenRow            ; CD54
    STA $00                     ; CD56
    LDA MapWidth                ; CD58
    ASL A                       ; CD5A
    STA $01                     ; CD5B
    JSR Multiply8x8             ; CD5D
    LDA MapScreenRow            ; CD60
    STA $03                     ; CD62
    RTS                         ; CD64
MapScreenIndex:
    LDA $02                     ; CD65
    STA ScreenOffset            ; CD67
    LDA MapScreenRow            ; CD69
    CMP $03                     ; CD6B
    BEQ MapScreenIndexAddX      ; CD6D
    BCC LCD7F                   ; CD6F
    LDA ScreenOffset            ; CD71
    CLC                         ; CD73
    ADC MapWidth                ; CD74
    CLC                         ; CD76
    ADC MapWidth                ; CD77
    STA ScreenOffset            ; CD79
    JSR MapScreenIndexAddX      ; CD7B
    RTS                         ; CD7E
LCD7F:
    LDA ScreenOffset            ; CD7F
    SEC                         ; CD81
    SBC MapWidth                ; CD82
    SEC                         ; CD84
    SBC MapWidth                ; CD85
    STA ScreenOffset            ; CD87
    JSR MapScreenIndexAddX      ; CD89
    RTS                         ; CD8C
MapScreenIndexAddX:
    LDA MapScreenCol            ; CD8D
    ASL A                       ; CD8F
    CLC                         ; CD90
    ADC ScreenOffset            ; CD91
    STA ScreenOffset            ; CD93
    RTS                         ; CD95
MapMetatileOffset:
    LDA MapMetaRow              ; CD96
    ASL A                       ; CD98
    ASL A                       ; CD99
    ASL A                       ; CD9A
    ASL A                       ; CD9B
    CLC                         ; CD9C
    ADC MapMetaCol              ; CD9D
    STA CurObjSlot              ; CD9F
    RTS                         ; CDA1
GetMapMetatile:
    LDA ScreenOffset            ; CDA2
    TAY                         ; CDA4
    LDA (MapScreenTable),Y      ; CDA5
    STA $04                     ; CDA7
    INY                         ; CDA9
    LDA (MapScreenTable),Y      ; CDAA
    STA $05                     ; CDAC
    LDY CurObjSlot              ; CDAE
    LDA ($04),Y                 ; CDB0
    STA $04                     ; CDB2
    STA $00                     ; CDB4
    LDA #$00                    ; CDB6
    STA $05                     ; CDB8
    STA $01                     ; CDBA
    ASL $04                     ; CDBC
    ROL $05                     ; CDBE
    ASL $04                     ; CDC0
    ROL $05                     ; CDC2
    LDA $04                     ; CDC4
    CLC                         ; CDC6
    ADC $00                     ; CDC7
    STA $04                     ; CDC9
    LDA $05                     ; CDCB
    ADC $01                     ; CDCD
    STA $05                     ; CDCF
    LDA $04                     ; CDD1
    CLC                         ; CDD3
    ADC MapMetatileTable        ; CDD4
    STA $04                     ; CDD6
    LDA $05                     ; CDD8
    ADC MapMetatileTable+1      ; CDDA
    STA $05                     ; CDDC
    LDA MapTileRow              ; CDDE
    AND #$01                    ; CDE0
    ASL A                       ; CDE2
    TAY                         ; CDE3
    LDA MapTileCol              ; CDE4
    AND #$01                    ; CDE6
    BEQ LCDEB                   ; CDE8
    INY                         ; CDEA
LCDEB:
    RTS                         ; CDEB
; data region $11CDEC-$11CDF9 (unused): code: map tile routine $CDEC (the same code as Leap $CFA1 and Paddle Ball $EF93), which nothing calls (no JSR/JMP operand, pointer or immediate pair for it in banks 080-08F)
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $11CE18-$11CE36 (unused): code: rest of the uncalled map tile routine $CDEC
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
; data region $11CE37-$11CE37 (unused): bank 08E $CE37: the opcode of the second ASL $04 in the shift chain of the uncalled map tile routine $CDEC that the lines before and after identify. Its only read flag is the wrong-page dummy read of the taken BEQ $CF37 at $CED9
    .byte $06
; data region $11CE38-$11CE6D (unused): code: end of the uncalled routine $CDEC and start of the map tile routine $CE60 (the same code as Leap $D015 and Paddle Ball $F007), which nothing calls (no JSR/JMP operand, pointer or immediate pair for it in banks 080-08F)
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8
    .byte $B1,$78,$85,$05,$A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65
    .byte $7D,$85,$05,$A5
; data region $11CE8C-$11CED4 (unused): code: rest of the uncalled map tile routine $CE60
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
UpdateMapScroll:
; when $87 = $80: scroll limits (LimitMapScrollX pair), map scroll and camera update (same code as in Leap)
    LDA MapScrollRequest        ; CED5
    CMP #$00                    ; CED7
    BEQ LCF37                   ; CED9
    CMP #$FF                    ; CEDB
    BEQ LCF37                   ; CEDD
    CMP #$80                    ; CEDF
    BNE LCF37                   ; CEE1
    LDA MapBank                 ; CEE3
    STA Addr8000Bank            ; CEE5
    JSR MapRom8000              ; CEE7
    JSR UpdateScreenScrollFlags ; CEEA
    JSR LimitMapScrollX         ; CEED
    JSR LimitMapScrollX_2       ; CEF0
    JSR ApplyMapScroll          ; CEF3
    JSR DrawMapEdgeRight        ; CEF6
    JSR DrawMapEdgeLeft         ; CEF9
    JSR DrawMapEdgeBottom       ; CEFC
    JSR DrawMapEdgeTop          ; CEFF
    JSR MoveMapCamera           ; CF02
    LDA #$00                    ; CF05
    STA $01                     ; CF07
    LDA MapSpeedY               ; CF09
    BPL LCF11                   ; CF0B
    LDA #$FF                    ; CF0D
    STA $01                     ; CF0F
LCF11:
    LDA CameraY                 ; CF11
    CLC                         ; CF13
    ADC MapSpeedY               ; CF14
    STA CameraY                 ; CF16
    LDA CameraY+1               ; CF18
    ADC $01                     ; CF1A
    STA CameraY+1               ; CF1C
    LDA #$00                    ; CF1E
    STA $01                     ; CF20
    LDA MapSpeedX               ; CF22
    BPL LCF2A                   ; CF24
    LDA #$FF                    ; CF26
    STA $01                     ; CF28
LCF2A:
    LDA CameraX                 ; CF2A
    CLC                         ; CF2C
    ADC MapSpeedX               ; CF2D
    STA CameraX                 ; CF2F
    LDA CameraX+1               ; CF31
    ADC $01                     ; CF33
    STA CameraX+1               ; CF35
LCF37:
    RTS                         ; CF37
ApplyMapScroll:
    LDA MapScrollFlags          ; CF38
    AND #$01                    ; CF3A
    BEQ LCF58                   ; CF3C
    LDA MapSpeedX               ; CF3E
    CMP #$80                    ; CF40
    BCS LCF58                   ; CF42
    LDA ScrollX                 ; CF44
    CLC                         ; CF46
    ADC MapSpeedX               ; CF47
    STA ScrollX                 ; CF49
    LSR A                       ; CF4B
    LSR A                       ; CF4C
    LSR A                       ; CF4D
    CMP CamTileCol              ; CF4E
    BEQ LCF58                   ; CF50
    LDA MapScrollRequest        ; CF52
    ORA #$01                    ; CF54
    STA MapScrollRequest        ; CF56
LCF58:
    LDA MapScrollFlags          ; CF58
    AND #$02                    ; CF5A
    BEQ LCF78                   ; CF5C
    LDA MapSpeedX               ; CF5E
    CMP #$80                    ; CF60
    BCC LCF78                   ; CF62
    LDA ScrollX                 ; CF64
    CLC                         ; CF66
    ADC MapSpeedX               ; CF67
    STA ScrollX                 ; CF69
    LSR A                       ; CF6B
    LSR A                       ; CF6C
    LSR A                       ; CF6D
    CMP CamTileCol              ; CF6E
    BEQ LCF78                   ; CF70
    LDA MapScrollRequest        ; CF72
    ORA #$02                    ; CF74
    STA MapScrollRequest        ; CF76
LCF78:
    LDA MapScrollFlags          ; CF78
    AND #$04                    ; CF7A
    BEQ LCF9E                   ; CF7C
    LDA MapSpeedY               ; CF7E
    CMP #$80                    ; CF80
    BCS LCF9E                   ; CF82
    LDA ScrollY                 ; CF84
    CLC                         ; CF86
    ADC MapSpeedY               ; CF87
    CMP #$F0                    ; CF89
    BCC LCF8F                   ; CF8B
    LDA #$00                    ; CF8D
LCF8F:
    STA ScrollY                 ; CF8F
    LSR A                       ; CF91
    LSR A                       ; CF92
    LSR A                       ; CF93
    CMP CamTileRow              ; CF94
    BEQ LCF9E                   ; CF96
    LDA MapScrollRequest        ; CF98
    ORA #$04                    ; CF9A
    STA MapScrollRequest        ; CF9C
LCF9E:
    LDA MapScrollFlags          ; CF9E
    AND #$08                    ; CFA0
    BEQ LCFC3                   ; CFA2
    LDA MapSpeedY               ; CFA4
    CMP #$80                    ; CFA6
    BCC LCFC3                   ; CFA8
    LDA ScrollY                 ; CFAA
    CLC                         ; CFAC
    ADC MapSpeedY               ; CFAD
    BCS LCFB4                   ; CFAF
    SEC                         ; CFB1
    SBC #$10                    ; CFB2
LCFB4:
    STA ScrollY                 ; CFB4
    LSR A                       ; CFB6
    LSR A                       ; CFB7
    LSR A                       ; CFB8
    CMP CamTileRow              ; CFB9
    BEQ LCFC3                   ; CFBB
    LDA MapScrollRequest        ; CFBD
    ORA #$08                    ; CFBF
    STA MapScrollRequest        ; CFC1
LCFC3:
    RTS                         ; CFC3
MoveMapCamera:
    LDA MapScrollRequest        ; CFC4
    AND #$01                    ; CFC6
    BEQ LCFF5                   ; CFC8
    INC CamTileCol              ; CFCA
    LDA CamTileCol              ; CFCC
    AND #$1F                    ; CFCE
    STA CamTileCol              ; CFD0
    AND #$01                    ; CFD2
    BNE LCFF5                   ; CFD4
    INC CamMetaCol              ; CFD6
    LDA CamMetaCol              ; CFD8
    CMP #$10                    ; CFDA
    BCC LCFF5                   ; CFDC
    LDA #$00                    ; CFDE
    STA CamMetaCol              ; CFE0
    INC CamScreenCol            ; CFE2
    LDA MapWrap                 ; CFE4
    AND #$40                    ; CFE7
    BEQ LCFF5                   ; CFE9
    LDA CamScreenCol            ; CFEB
    CMP MapWidth                ; CFED
    BNE LCFF5                   ; CFEF
    LDA #$00                    ; CFF1
    STA CamScreenCol            ; CFF3
LCFF5:
    LDA MapScrollRequest        ; CFF5
    AND #$02                    ; CFF7
    BEQ LD029                   ; CFF9
    DEC CamTileCol              ; CFFB
    LDA CamTileCol              ; CFFD
    AND #$1F                    ; CFFF
    STA CamTileCol              ; D001
    AND #$01                    ; D003
    BEQ LD029                   ; D005
    DEC CamMetaCol              ; D007
    LDA CamMetaCol              ; D009
    CMP #$FF                    ; D00B
    BCC LD029                   ; D00D
    LDA #$0F                    ; D00F
    STA CamMetaCol              ; D011
    DEC CamScreenCol            ; D013
    LDA MapWrap                 ; D015
    AND #$40                    ; D018
    BEQ LD029                   ; D01A
    LDA CamScreenCol            ; D01C
    CMP #$FF                    ; D01E
    BNE LD029                   ; D020
    LDA MapWidth                ; D022
    SEC                         ; D024
    SBC #$01                    ; D025
    STA CamScreenCol            ; D027
LD029:
    LDA MapScrollRequest        ; D029
    AND #$04                    ; D02B
    BEQ LD05E                   ; D02D
    INC CamTileRow              ; D02F
    LDA CamTileRow              ; D031
    CMP #$1E                    ; D033
    BNE LD039                   ; D035
    LDA #$00                    ; D037
LD039:
    STA CamTileRow              ; D039
    AND #$01                    ; D03B
    BNE LD05E                   ; D03D
    INC CamMetaRow              ; D03F
    LDA CamMetaRow              ; D041
    CMP #$10                    ; D043
    BCC LD05E                   ; D045
    LDA #$00                    ; D047
    STA CamMetaRow              ; D049
    INC CamScreenRow            ; D04B
    LDA MapWrap                 ; D04D
    AND #$80                    ; D050
    BEQ LD05E                   ; D052
    LDA CamScreenRow            ; D054
    CMP MapHeight               ; D056
    BNE LD05E                   ; D058
    LDA #$00                    ; D05A
    STA CamScreenRow            ; D05C
LD05E:
    LDA MapScrollRequest        ; D05E
    AND #$08                    ; D060
    BEQ LD096                   ; D062
    DEC CamTileRow              ; D064
    LDA CamTileRow              ; D066
    CMP #$FF                    ; D068
    BNE LD06E                   ; D06A
    LDA #$1D                    ; D06C
LD06E:
    STA CamTileRow              ; D06E
    AND #$01                    ; D070
    BEQ LD096                   ; D072
    DEC CamMetaRow              ; D074
    LDA CamMetaRow              ; D076
    CMP #$FF                    ; D078
    BCC LD096                   ; D07A
    LDA #$0F                    ; D07C
    STA CamMetaRow              ; D07E
    DEC CamScreenRow            ; D080
    LDA MapWrap                 ; D082
    AND #$80                    ; D085
    BEQ LD096                   ; D087
    LDA CamScreenRow            ; D089
    CMP #$FF                    ; D08B
    BNE LD096                   ; D08D
    LDA MapHeight               ; D08F
    SEC                         ; D091
    SBC #$01                    ; D092
    STA CamScreenRow            ; D094
LD096:
    RTS                         ; D096
DrawMapEdgeRight:
    LDA MapScrollRequest        ; D097
    AND #$01                    ; D099
    BEQ LD0D5                   ; D09B
    LDA CamScreenRow            ; D09D
    STA MapScreenRow            ; D09F
    LDA CamScreenCol            ; D0A1
    STA MapScreenCol            ; D0A3
    LDA CamMetaRow              ; D0A5
    STA MapMetaRow              ; D0A7
    LDA CamMetaCol              ; D0A9
    CLC                         ; D0AB
    ADC #$10                    ; D0AC
    CMP #$10                    ; D0AE
    BCC LD0C3                   ; D0B0
    INC MapScreenCol            ; D0B2
    PHA                         ; D0B4
    LDA MapScreenCol            ; D0B5
    CMP MapWidth                ; D0B7
    BNE LD0BF                   ; D0B9
    LDA #$00                    ; D0BB
    STA MapScreenCol            ; D0BD
LD0BF:
    PLA                         ; D0BF
    SEC                         ; D0C0
    SBC #$10                    ; D0C1
LD0C3:
    STA MapMetaCol              ; D0C3
    LDA CamTileRow              ; D0C5
    STA MapTileRow              ; D0C7
    LDA CamTileCol              ; D0C9
    CLC                         ; D0CB
    ADC #$20                    ; D0CC
    AND #$1F                    ; D0CE
    STA MapTileCol              ; D0D0
    JSR BuildMapColumn          ; D0D2
LD0D5:
    RTS                         ; D0D5
DrawMapEdgeLeft:
    LDA MapScrollRequest        ; D0D6
    AND #$02                    ; D0D8
    BEQ LD0F7                   ; D0DA
    LDA CamScreenRow            ; D0DC
    STA MapScreenRow            ; D0DE
    LDA CamScreenCol            ; D0E0
    STA MapScreenCol            ; D0E2
    LDA CamMetaRow              ; D0E4
    STA MapMetaRow              ; D0E6
    LDA CamMetaCol              ; D0E8
    STA MapMetaCol              ; D0EA
    LDA CamTileRow              ; D0EC
    STA MapTileRow              ; D0EE
    LDA CamTileCol              ; D0F0
    STA MapTileCol              ; D0F2
    JSR BuildMapColumn          ; D0F4
LD0F7:
    RTS                         ; D0F7
DrawMapEdgeBottom:
    LDA MapScrollRequest        ; D0F8
    AND #$04                    ; D0FA
    BEQ LD13B                   ; D0FC
    LDA CamScreenRow            ; D0FE
    STA MapScreenRow            ; D100
    LDA CamScreenCol            ; D102
    STA MapScreenCol            ; D104
    LDA CamMetaRow              ; D106
    CLC                         ; D108
    ADC #$0F                    ; D109
    CMP #$10                    ; D10B
    BCC LD120                   ; D10D
    INC MapScreenRow            ; D10F
    PHA                         ; D111
    LDA MapScreenRow            ; D112
    CMP MapHeight               ; D114
    BNE LD11C                   ; D116
    LDA #$00                    ; D118
    STA MapScreenRow            ; D11A
LD11C:
    PLA                         ; D11C
    SEC                         ; D11D
    SBC #$10                    ; D11E
LD120:
    STA MapMetaRow              ; D120
    LDA CamMetaCol              ; D122
    STA MapMetaCol              ; D124
    LDA CamTileRow              ; D126
    CLC                         ; D128
    ADC #$1E                    ; D129
    CMP #$1E                    ; D12B
    BCC LD132                   ; D12D
    SEC                         ; D12F
    SBC #$1E                    ; D130
LD132:
    STA MapTileRow              ; D132
    LDA CamTileCol              ; D134
    STA MapTileCol              ; D136
    JSR BuildMapRow             ; D138
LD13B:
    RTS                         ; D13B
DrawMapEdgeTop:
    LDA MapScrollRequest        ; D13C
    AND #$08                    ; D13E
    BEQ LD15D                   ; D140
    LDA CamScreenRow            ; D142
    STA MapScreenRow            ; D144
    LDA CamScreenCol            ; D146
    STA MapScreenCol            ; D148
    LDA CamMetaRow              ; D14A
    STA MapMetaRow              ; D14C
    LDA CamMetaCol              ; D14E
    STA MapMetaCol              ; D150
    LDA CamTileRow              ; D152
    STA MapTileRow              ; D154
    LDA CamTileCol              ; D156
    STA MapTileCol              ; D158
    JSR BuildMapRow             ; D15A
LD15D:
    RTS                         ; D15D
LimitMapScrollX:
; same code as LimitMapScrollX in Leap
    LDA MapWrap                 ; D15E
    AND #$40                    ; D161
    BNE LD1A2                   ; D163
    LDA MapSpeedX               ; D165
    CMP #$80                    ; D167
    BCS LD184                   ; D169
    LDA #$10                    ; D16B
    STA $0F                     ; D16D
    JSR CheckMapRightEdge       ; D16F
    BCC LD184                   ; D172
    LDA ScrollX                 ; D174
    AND #$0F                    ; D176
    BEQ LD180                   ; D178
    LDA MapScrollFlags          ; D17A
    AND #$01                    ; D17C
    BNE LD184                   ; D17E
LD180:
    LDA #$00                    ; D180
    STA MapSpeedX               ; D182
LD184:
    LDA MapSpeedX               ; D184
    CMP #$80                    ; D186
    BCC LD1A2                   ; D188
    LDA CamScreenCol            ; D18A
    BNE LD1A2                   ; D18C
    LDA CamMetaCol              ; D18E
    BNE LD1A2                   ; D190
    LDA ScrollX                 ; D192
    AND #$0F                    ; D194
    BEQ LD19E                   ; D196
    LDA MapScrollFlags          ; D198
    AND #$02                    ; D19A
    BNE LD1A2                   ; D19C
LD19E:
    LDA #$00                    ; D19E
    STA MapSpeedX               ; D1A0
LD1A2:
    LDA MapWrap                 ; D1A2
    AND #$80                    ; D1A5
    BNE LD1E6                   ; D1A7
    LDA MapSpeedY               ; D1A9
    CMP #$80                    ; D1AB
    BCS LD1C8                   ; D1AD
    LDA #$0F                    ; D1AF
    STA $0F                     ; D1B1
    JSR CheckMapBottomEdge      ; D1B3
    BCC LD1C8                   ; D1B6
    LDA ScrollY                 ; D1B8
    AND #$0F                    ; D1BA
    BEQ LD1C4                   ; D1BC
    LDA MapScrollFlags          ; D1BE
    AND #$04                    ; D1C0
    BNE LD1C8                   ; D1C2
LD1C4:
    LDA #$00                    ; D1C4
    STA MapSpeedY               ; D1C6
LD1C8:
    LDA MapSpeedY               ; D1C8
    CMP #$80                    ; D1CA
    BCC LD1E6                   ; D1CC
    LDA CamScreenRow            ; D1CE
    BNE LD1E6                   ; D1D0
    LDA CamMetaRow              ; D1D2
    BNE LD1E6                   ; D1D4
    LDA ScrollY                 ; D1D6
    AND #$0F                    ; D1D8
    BEQ LD1E2                   ; D1DA
    LDA MapScrollFlags          ; D1DC
    AND #$08                    ; D1DE
    BNE LD1E6                   ; D1E0
LD1E2:
    LDA #$00                    ; D1E2
    STA MapSpeedY               ; D1E4
LD1E6:
    RTS                         ; D1E6
GetMapScreenInfo:
    LDA MapScreenRow            ; D1E7
    STA $00                     ; D1E9
    LDA MapWidth                ; D1EB
    STA $01                     ; D1ED
    JSR Multiply8x8             ; D1EF
    LDA $02                     ; D1F2
    CLC                         ; D1F4
    ADC MapScreenCol            ; D1F5
    TAY                         ; D1F7
    LDA (MapScreenInfoTable),Y  ; D1F8
    RTS                         ; D1FA
LimitMapScrollX_2:
; same code as LimitMapScrollX_2 in Leap
    LDA MapWrap                 ; D1FB
    AND #$40                    ; D1FE
    BNE LD271                   ; D200
    LDA MapSpeedX               ; D202
    CMP #$80                    ; D204
    BCS LD23B                   ; D206
    LDA MapTileCol              ; D208
    AND #$01                    ; D20A
    BEQ LD23B                   ; D20C
    LDA ScrollX                 ; D20E
    CLC                         ; D210
    ADC MapSpeedX               ; D211
    LSR A                       ; D213
    LSR A                       ; D214
    LSR A                       ; D215
    CMP MapTileCol              ; D216
    BEQ LD23B                   ; D218
    LDA #$11                    ; D21A
    STA $0F                     ; D21C
    JSR CheckMapRightEdge       ; D21E
    BCS LD232                   ; D221
    LDA MapMetaCol              ; D223
    CMP #$0F                    ; D225
    BCC LD23B                   ; D227
    INC MapScreenCol            ; D229
    JSR GetMapScreenInfo        ; D22B
    AND #$01                    ; D22E
    BNE LD23B                   ; D230
LD232:
    LDA #$08                    ; D232
    SEC                         ; D234
    SBC ScrollX                 ; D235
    AND #$07                    ; D237
    STA MapSpeedX               ; D239
LD23B:
    LDA MapSpeedX               ; D23B
    CMP #$80                    ; D23D
    BCC LD271                   ; D23F
    LDA MapTileCol              ; D241
    AND #$01                    ; D243
    BNE LD271                   ; D245
    LDA ScrollX                 ; D247
    CLC                         ; D249
    ADC MapSpeedX               ; D24A
    LSR A                       ; D24C
    LSR A                       ; D24D
    LSR A                       ; D24E
    CMP MapTileCol              ; D24F
    BEQ LD271                   ; D251
    LDA MapScreenCol            ; D253
    ORA MapMetaCol              ; D255
    BEQ LD266                   ; D257
    LDA MapMetaCol              ; D259
    BNE LD271                   ; D25B
    DEC MapScreenCol            ; D25D
    JSR GetMapScreenInfo        ; D25F
    AND #$02                    ; D262
    BNE LD271                   ; D264
LD266:
    LDA ScrollX                 ; D266
    AND #$07                    ; D268
    EOR #$FF                    ; D26A
    CLC                         ; D26C
    ADC #$01                    ; D26D
    STA MapSpeedX               ; D26F
LD271:
    LDA MapWrap                 ; D271
    AND #$80                    ; D274
    BNE LD2E7                   ; D276
    LDA MapSpeedY               ; D278
    CMP #$80                    ; D27A
    BCS LD2B1                   ; D27C
    LDA MapTileRow              ; D27E
    AND #$01                    ; D280
    BEQ LD2B1                   ; D282
    LDA ScrollY                 ; D284
    CLC                         ; D286
    ADC MapSpeedY               ; D287
    LSR A                       ; D289
    LSR A                       ; D28A
    LSR A                       ; D28B
    CMP MapTileRow              ; D28C
    BEQ LD2B1                   ; D28E
    LDA #$10                    ; D290
    STA $0F                     ; D292
    JSR CheckMapBottomEdge      ; D294
    BCS LD2A8                   ; D297
    LDA MapMetaRow              ; D299
    CMP #$0E                    ; D29B
    BCC LD2B1                   ; D29D
    INC MapScreenRow            ; D29F
    JSR GetMapScreenInfo        ; D2A1
    AND #$04                    ; D2A4
    BNE LD2B1                   ; D2A6
LD2A8:
    LDA #$08                    ; D2A8
    SEC                         ; D2AA
    SBC ScrollY                 ; D2AB
    AND #$07                    ; D2AD
    STA MapSpeedY               ; D2AF
LD2B1:
    LDA MapSpeedY               ; D2B1
    CMP #$80                    ; D2B3
    BCC LD2E7                   ; D2B5
    LDA MapTileRow              ; D2B7
    AND #$01                    ; D2B9
    BNE LD2E7                   ; D2BB
    LDA ScrollY                 ; D2BD
    CLC                         ; D2BF
    ADC MapSpeedY               ; D2C0
    LSR A                       ; D2C2
    LSR A                       ; D2C3
    LSR A                       ; D2C4
    CMP MapTileRow              ; D2C5
    BEQ LD2E7                   ; D2C7
    LDA MapScreenRow            ; D2C9
    ORA MapMetaRow              ; D2CB
    BEQ LD2DC                   ; D2CD
    LDA MapMetaRow              ; D2CF
    BNE LD2E7                   ; D2D1
    DEC MapScreenRow            ; D2D3
    JSR GetMapScreenInfo        ; D2D5
    AND #$08                    ; D2D8
    BNE LD2E7                   ; D2DA
LD2DC:
    LDA ScrollY                 ; D2DC
    AND #$07                    ; D2DE
    EOR #$FF                    ; D2E0
    CLC                         ; D2E2
    ADC #$01                    ; D2E3
    STA MapSpeedY               ; D2E5
LD2E7:
    RTS                         ; D2E7
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; D2E8
    STA MapScreenRow            ; D2EA
    LDA CamScreenCol            ; D2EC
    STA MapScreenCol            ; D2EE
    LDA CamMetaRow              ; D2F0
    STA MapMetaRow              ; D2F2
    LDA CamMetaCol              ; D2F4
    STA MapMetaCol              ; D2F6
    LDA CamTileRow              ; D2F8
    STA MapTileRow              ; D2FA
    LDA CamTileCol              ; D2FC
    STA MapTileCol              ; D2FE
    LDA MapScrollFlags          ; D300
    AND #$50                    ; D302
    BNE LD344                   ; D304
    LDA MapMetaRow              ; D306
    BNE LD325                   ; D308
    LDA MapTileRow              ; D30A
    AND #$01                    ; D30C
    BNE LD325                   ; D30E
    LDA ScrollY                 ; D310
    AND #$07                    ; D312
    BNE LD325                   ; D314
    LDA MapScrollFlags          ; D316
    AND #$03                    ; D318
    STA MapScrollFlags          ; D31A
    JSR GetMapScreenInfo        ; D31C
    AND #$0C                    ; D31F
    ORA MapScrollFlags          ; D321
    STA MapScrollFlags          ; D323
LD325:
    LDA MapMetaCol              ; D325
    BNE LD344                   ; D327
    LDA MapTileCol              ; D329
    AND #$01                    ; D32B
    BNE LD344                   ; D32D
    LDA ScrollX                 ; D32F
    AND #$07                    ; D331
    BNE LD344                   ; D333
    LDA MapScrollFlags          ; D335
    AND #$0C                    ; D337
    STA MapScrollFlags          ; D339
    JSR GetMapScreenInfo        ; D33B
    AND #$03                    ; D33E
    ORA MapScrollFlags          ; D340
    STA MapScrollFlags          ; D342
LD344:
    RTS                         ; D344
CheckMapRightEdge:
    LDA CamScreenCol            ; D345
    STA $00                     ; D347
    LDA #$00                    ; D349
    STA $01                     ; D34B
    ASL $00                     ; D34D
    ROL $01                     ; D34F
    ASL $00                     ; D351
    ROL $01                     ; D353
    ASL $00                     ; D355
    ROL $01                     ; D357
    ASL $00                     ; D359
    ROL $01                     ; D35B
    LDA $00                     ; D35D
    CLC                         ; D35F
    ADC CamMetaCol              ; D360
    STA $00                     ; D362
    LDA $01                     ; D364
    ADC #$00                    ; D366
    STA $01                     ; D368
    LDA $00                     ; D36A
    CLC                         ; D36C
    ADC $0F                     ; D36D
    STA $00                     ; D36F
    LDA $01                     ; D371
    ADC #$00                    ; D373
    STA $01                     ; D375
    LDA $00                     ; D377
    SEC                         ; D379
    SBC MapRightLimit           ; D37A
    LDA $01                     ; D37C
    SBC MapRightLimit+1         ; D37E
    RTS                         ; D380
CheckMapBottomEdge:
    LDA CamScreenRow            ; D381
    STA $00                     ; D383
    LDA #$00                    ; D385
    STA $01                     ; D387
    ASL $00                     ; D389
    ROL $01                     ; D38B
    ASL $00                     ; D38D
    ROL $01                     ; D38F
    ASL $00                     ; D391
    ROL $01                     ; D393
    ASL $00                     ; D395
    ROL $01                     ; D397
    LDA $00                     ; D399
    CLC                         ; D39B
    ADC CamMetaRow              ; D39C
    STA $00                     ; D39E
    LDA $01                     ; D3A0
    ADC #$00                    ; D3A2
    STA $01                     ; D3A4
    LDA $00                     ; D3A6
    CLC                         ; D3A8
    ADC $0F                     ; D3A9
    STA $00                     ; D3AB
    LDA $01                     ; D3AD
    ADC #$00                    ; D3AF
    STA $01                     ; D3B1
    LDA $00                     ; D3B3
    SEC                         ; D3B5
    SBC MapBottomLimit          ; D3B6
    LDA $01                     ; D3B8
    SBC MapBottomLimit+1        ; D3BA
    RTS                         ; D3BC
SetMetatileAttribute:
    LDA MapTileRow              ; D3BD
    AND #$1C                    ; D3BF
    ASL A                       ; D3C1
    ASL A                       ; D3C2
    ASL A                       ; D3C3
    ORA MapTileCol              ; D3C4
    LSR A                       ; D3C6
    LSR A                       ; D3C7
    TAX                         ; D3C8
    LDA MapTileCol              ; D3C9
    AND #$02                    ; D3CB
    LSR A                       ; D3CD
    LSR A                       ; D3CE
    PHP                         ; D3CF
    LDA MapTileRow              ; D3D0
    AND #$02                    ; D3D2
    LSR A                       ; D3D4
    PLP                         ; D3D5
    ROL A                       ; D3D6
    ASL A                       ; D3D7
    ASL A                       ; D3D8
    LDY #$04                    ; D3D9
    CLC                         ; D3DB
    ADC ($04),Y                 ; D3DC
    TAY                         ; D3DE
    LDA AttrTableCopy,X         ; D3DF
    AND LD42B,Y                 ; D3E2
    ORA LD41B,Y                 ; D3E5
    STA AttrTableCopy,X         ; D3E8
    RTS                         ; D3EB
SetMetatileAttribute_2:
    LDA MapTileRow              ; D3EC
    AND #$1C                    ; D3EE
    ASL A                       ; D3F0
    ASL A                       ; D3F1
    ASL A                       ; D3F2
    ORA MapTileCol              ; D3F3
    LSR A                       ; D3F5
    LSR A                       ; D3F6
    TAX                         ; D3F7
    LDA MapTileCol              ; D3F8
    AND #$02                    ; D3FA
    LSR A                       ; D3FC
    LSR A                       ; D3FD
    PHP                         ; D3FE
    LDA MapTileRow              ; D3FF
    AND #$02                    ; D401
    LSR A                       ; D403
    PLP                         ; D404
    ROL A                       ; D405
    ASL A                       ; D406
    ASL A                       ; D407
    LDY #$04                    ; D408
    CLC                         ; D40A
    ADC ($04),Y                 ; D40B
    TAY                         ; D40D
    LDA AttrTableCopy,X         ; D40E
    AND LD42B,Y                 ; D411
    ORA LD41B,Y                 ; D414
    STA AttrTableCopy,X         ; D417
    RTS                         ; D41A
LD41B:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD42B:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LD43B:
    RTS                         ; D43B
SpawnMapObjects:
; only while $87 = $80 (never: dead code): reads the 16-byte object records of map $5C and spawns those at the camera position $8C-$8F
    LDA MapScrollRequest        ; D43C
    CMP #$80                    ; D43E
    BNE LD43B                   ; D440
    LDA MapBank                 ; D442
    STA Addr8000Bank            ; D444
    JSR MapRom8000              ; D446
LD449:
    LDA MapNumber               ; D449
    ASL A                       ; D44B
    TAY                         ; D44C
    LDA LC355,Y                 ; D44D
    STA $02                     ; D450
    LDA LC355+1,Y               ; D452
    STA $03                     ; D455
    BCC LD463                   ; D457
    LDA LC453+2,Y               ; D459
    STA $02                     ; D45C
    LDA LC456,Y                 ; D45E
    STA $03                     ; D461
LD463:
    LDY #$04                    ; D463
    LDA ($02),Y                 ; D465
    STA $04                     ; D467
    INY                         ; D469
    LDA ($02),Y                 ; D46A
    STA $05                     ; D46C
    LDA MapRecordIndex          ; D46E
    STA $00                     ; D471
    LDA #$00                    ; D473
    STA $01                     ; D475
    ASL $00                     ; D477
    ROL $01                     ; D479
    ASL $00                     ; D47B
    ROL $01                     ; D47D
    ASL $00                     ; D47F
    ROL $01                     ; D481
    ASL $00                     ; D483
    ROL $01                     ; D485
    LDA $04                     ; D487
    CLC                         ; D489
    ADC $00                     ; D48A
    STA $02                     ; D48C
    LDA $05                     ; D48E
    ADC $01                     ; D490
    STA $03                     ; D492
    LDY #$00                    ; D494
    LDA ($02),Y                 ; D496
    CMP #$FF                    ; D498
    BNE LD49D                   ; D49A
    RTS                         ; D49C
LD49D:
    STA SpawnType               ; D49D
    INY                         ; D4A0
    LDA ($02),Y                 ; D4A1
    STA SpawnAction             ; D4A3
    INY                         ; D4A6
    LDA ($02),Y                 ; D4A7
    STA SpawnAnimSet            ; D4A9
    INY                         ; D4AC
    LDA ($02),Y                 ; D4AD
    STA SpawnAngle              ; D4AF
    INY                         ; D4B2
    LDA ($02),Y                 ; D4B3
    STA SpawnY                  ; D4B5
    INY                         ; D4B8
    LDA ($02),Y                 ; D4B9
    STA SpawnYHi                ; D4BB
    INY                         ; D4BE
    LDA ($02),Y                 ; D4BF
    STA SpawnX                  ; D4C1
    INY                         ; D4C4
    LDA ($02),Y                 ; D4C5
    STA SpawnXHi                ; D4C7
    INY                         ; D4CA
    LDA ($02),Y                 ; D4CB
    STA SpawnHitClass           ; D4CD
    INY                         ; D4D0
    LDA ($02),Y                 ; D4D1
    STA SpawnFlags              ; D4D3
    INY                         ; D4D6
    LDA ($02),Y                 ; D4D7
    STA SpawnHealth             ; D4D9
    INY                         ; D4DC
    LDA ($02),Y                 ; D4DD
    STA SpawnDamage             ; D4DF
    INY                         ; D4E2
    LDA ($02),Y                 ; D4E3
    STA SpawnProBank            ; D4E5
    INY                         ; D4E8
    LDA ($02),Y                 ; D4E9
    STA SpawnFrameBank          ; D4EB
    INY                         ; D4EE
    LDA ($02),Y                 ; D4EF
    STA SpawnSpriteAttr         ; D4F1
    INY                         ; D4F4
    LDA ($02),Y                 ; D4F5
    STA SpawnByte15             ; D4F7
    LDA SpawnY                  ; D4FA
    SEC                         ; D4FD
    SBC CameraY                 ; D4FE
    LDA SpawnYHi                ; D500
    SBC CameraY+1               ; D503
    BNE LD525                   ; D505
    LDA SpawnX                  ; D507
    SEC                         ; D50A
    SBC CameraX                 ; D50B
    LDA SpawnXHi                ; D50D
    SBC CameraX+1               ; D510
    BNE LD525                   ; D512
    LDA SpawnHitClass           ; D514
    AND #$3F                    ; D517
    STA SpawnHitClass           ; D519
    JSR SpawnMapObject          ; D51C
    INC MapRecordIndex          ; D51F
    JMP LD449                   ; D522
LD525:
    RTS                         ; D525
SpawnMapObject:
; by $0C4A bits 4-5: slots 1-2, slot 16 (twice) or slots 3-4 (called by SpawnMapObjects)
    LDA SpawnHitClass           ; D526
    AND #$30                    ; D529
    LSR A                       ; D52B
    LSR A                       ; D52C
    LSR A                       ; D52D
    LSR A                       ; D52E
    JSR JumpTableA              ; D52F
; data region $11D532-$11D539 (table): bank 08E $D532: jump table of SpawnMapObject, read by JumpTableA at $D52F with (SpawnHitClass AND $30) >> 4 (entries 0-3)
    .word SpawnMapObjectSlots1to2; D532
    .word SpawnMapObjectSlot16  ; D534
    .word SpawnMapObjectSlot16  ; D536
    .word SpawnMapObjectSlots3to4; D538
SpawnMapObjectSlots1to2:
; $0C4A &= $0F, record at $0C42, EmptyRoutineEE13, SpawnObjectSlots1to2
    LDA SpawnHitClass           ; D53A
    AND #$0F                    ; D53D
    STA SpawnHitClass           ; D53F
    LDA #$42                    ; D542
    STA $04                     ; D544
    LDA #$0C                    ; D546
    STA $05                     ; D548
    JSR EmptyRoutineEE13        ; D54A
    JSR SpawnObjectSlots1to2    ; D54D
    RTS                         ; D550
SpawnMapObjectSlot16:
; $0C4A &= $3F, record at $0C42, EmptyRoutineEE13, SpawnObjectSlot16
    LDA SpawnHitClass           ; D551
    AND #$3F                    ; D554
    STA SpawnHitClass           ; D556
    LDA #$42                    ; D559
    STA $04                     ; D55B
    LDA #$0C                    ; D55D
    STA $05                     ; D55F
    JSR EmptyRoutineEE13        ; D561
    JSR SpawnObjectSlot16       ; D564
    RTS                         ; D567
SpawnMapObjectSlots3to4:
; $0C4A &= $0F, record at $0C42, EmptyRoutineEE13, SpawnObjectSlots3to4
    LDA SpawnHitClass           ; D568
    AND #$0F                    ; D56B
    STA SpawnHitClass           ; D56D
    LDA #$42                    ; D570
    STA $04                     ; D572
    LDA #$0C                    ; D574
    STA $05                     ; D576
    JSR EmptyRoutineEE13        ; D578
    JSR SpawnObjectSlots3to4    ; D57B
    RTS                         ; D57E
HitCenterOfX:
; hitbox centre of object X (HitCenterYOfX, HitCenterXOfX); kernel routine, 17-slot layout
    JSR HitCenterYOfX           ; D57F
    JSR HitCenterXOfX           ; D582
    RTS                         ; D585
HitCenterYOfX:
; Y $0844/$0855 of object X minus hitbox offset $0A86 plus half its height ($0AA8) -> $12/$13, half size in $0E
    LDA ObjHitBottom,X          ; D586
    CLC                         ; D589
    ADC ObjHitTop,X             ; D58A
    LSR A                       ; D58D
    STA $0E                     ; D58E
    LDA ObjYLo,X                ; D590
    SEC                         ; D593
    SBC ObjHitTop,X             ; D594
    STA HitCenterY              ; D597
    LDA ObjYHi,X                ; D599
    SBC #$00                    ; D59C
    STA HitCenterY+1            ; D59E
    LDA HitCenterY              ; D5A0
    CLC                         ; D5A2
    ADC $0E                     ; D5A3
    STA HitCenterY              ; D5A5
    LDA HitCenterY+1            ; D5A7
    ADC #$00                    ; D5A9
    STA HitCenterY+1            ; D5AB
    RTS                         ; D5AD
HitCenterXOfX:
; X $0877/$0888 of object X minus $0A97 plus half its width ($0AB9) -> $14/$15, half size in $10
    LDA ObjHitRight,X           ; D5AE
    CLC                         ; D5B1
    ADC ObjHitLeft,X            ; D5B2
    LSR A                       ; D5B5
    STA HitHalfWidth            ; D5B6
    LDA ObjXLo,X                ; D5B8
    SEC                         ; D5BB
    SBC ObjHitLeft,X            ; D5BC
    STA HitCenterX              ; D5BF
    LDA ObjXHi,X                ; D5C1
    SBC #$00                    ; D5C4
    STA HitCenterX+1            ; D5C6
    LDA HitCenterX              ; D5C8
    CLC                         ; D5CA
    ADC HitHalfWidth            ; D5CB
    STA HitCenterX              ; D5CD
    LDA HitCenterX+1            ; D5CF
    ADC #$00                    ; D5D1
    STA HitCenterX+1            ; D5D3
    RTS                         ; D5D5
HitCenterOfY:
; hitbox centre of object Y (HitCenterYOfY, HitCenterXOfY)
    JSR HitCenterYOfY           ; D5D6
    JSR HitCenterXOfY           ; D5D9
    RTS                         ; D5DC
HitCenterYOfY:
; as HitCenterYOfX for object Y -> $06/$07, half size in $00
    LDA ObjHitBottom,Y          ; D5DD
    CLC                         ; D5E0
    ADC ObjHitTop,Y             ; D5E1
    LSR A                       ; D5E4
    STA $00                     ; D5E5
    LDA ObjYLo,Y                ; D5E7
    SEC                         ; D5EA
    SBC ObjHitTop,Y             ; D5EB
    STA $06                     ; D5EE
    LDA ObjYHi,Y                ; D5F0
    SBC #$00                    ; D5F3
    STA $07                     ; D5F5
    LDA $06                     ; D5F7
    CLC                         ; D5F9
    ADC $00                     ; D5FA
    STA $06                     ; D5FC
    LDA $07                     ; D5FE
    ADC #$00                    ; D600
    STA $07                     ; D602
    RTS                         ; D604
HitCenterXOfY:
; as HitCenterXOfX for object Y -> $02/$03, half size in $04
    LDA ObjHitRight,Y           ; D605
    CLC                         ; D608
    ADC ObjHitLeft,Y            ; D609
    LSR A                       ; D60C
    STA $04                     ; D60D
    LDA ObjXLo,Y                ; D60F
    SEC                         ; D612
    SBC ObjHitLeft,Y            ; D613
    STA $02                     ; D616
    LDA ObjXHi,Y                ; D618
    SBC #$00                    ; D61B
    STA $03                     ; D61D
    LDA $02                     ; D61F
    CLC                         ; D621
    ADC $04                     ; D622
    STA $02                     ; D624
    LDA $03                     ; D626
    ADC #$00                    ; D628
    STA $03                     ; D62A
    RTS                         ; D62C
TestHitOverlap:
    LDA $0E                     ; D62D
    CLC                         ; D62F
    ADC $00                     ; D630
    STA $00                     ; D632
    LDA HitHalfWidth            ; D634
    CLC                         ; D636
    ADC $04                     ; D637
    STA $04                     ; D639
    LDA HitCenterY              ; D63B
    SEC                         ; D63D
    SBC $06                     ; D63E
    STA $06                     ; D640
    LDA HitCenterY+1            ; D642
    SBC $07                     ; D644
    STA $07                     ; D646
    BPL LD65B                   ; D648
    LDA $06                     ; D64A
    EOR #$FF                    ; D64C
    CLC                         ; D64E
    ADC #$01                    ; D64F
    STA $06                     ; D651
    LDA $07                     ; D653
    EOR #$FF                    ; D655
    ADC #$00                    ; D657
    STA $07                     ; D659
LD65B:
    LDA HitCenterX              ; D65B
    SEC                         ; D65D
    SBC $02                     ; D65E
    STA $02                     ; D660
    LDA HitCenterX+1            ; D662
    SBC $03                     ; D664
    STA $03                     ; D666
    BPL LD67B                   ; D668
    LDA $02                     ; D66A
    EOR #$FF                    ; D66C
    CLC                         ; D66E
    ADC #$01                    ; D66F
    STA $02                     ; D671
    LDA $03                     ; D673
    EOR #$FF                    ; D675
    ADC #$00                    ; D677
    STA $03                     ; D679
LD67B:
    LDA $07                     ; D67B
    BNE LD68E                   ; D67D
    LDA $03                     ; D67F
    BNE LD68E                   ; D681
    LDA $00                     ; D683
    CMP $06                     ; D685
    BCC LD68F                   ; D687
    LDA $04                     ; D689
    CMP $02                     ; D68B
    RTS                         ; D68D
LD68E:
    CLC                         ; D68E
LD68F:
    RTS                         ; D68F
RecordHit:
; both objects get the other's slot | $40 in $09FE; hit points $09CB (unless $FF) minus the other's damage $09DC
    TXA                         ; D690
    ORA #$40                    ; D691
    STA ObjHitBy,Y              ; D693
    TYA                         ; D696
    ORA #$40                    ; D697
    STA ObjHitBy,X              ; D699
    LDA ObjHealth,X             ; D69C
    CMP #$FF                    ; D69F
    BEQ LD6AE                   ; D6A1
    SEC                         ; D6A3
    SBC ObjDamage,Y             ; D6A4
    BCS LD6AB                   ; D6A7
    LDA #$00                    ; D6A9
LD6AB:
    STA ObjHealth,X             ; D6AB
LD6AE:
    LDA ObjHealth,Y             ; D6AE
    CMP #$FF                    ; D6B1
    BEQ LD6C0                   ; D6B3
    SEC                         ; D6B5
    SBC ObjDamage,X             ; D6B6
    BCS LD6BD                   ; D6B9
    LDA #$00                    ; D6BB
LD6BD:
    STA ObjHealth,Y             ; D6BD
LD6C0:
    RTS                         ; D6C0
CheckObject0Hits8to15:
; object 0 against objects 8-15 (half of them each frame, by FrameCounter parity): TestHitOverlap, RecordHit
    LDX #$00                    ; D6C1
LD6C3:
    LDA ObjHitClass,X           ; D6C3
    AND #$0F                    ; D6C6
    BEQ LD6ED                   ; D6C8
    JSR HitCenterOfX            ; D6CA
    LDY #$08                    ; D6CD
LD6CF:
    TYA                         ; D6CF
    EOR FrameCounter            ; D6D0
    AND #$01                    ; D6D2
    BNE LD6E8                   ; D6D4
    LDA ObjHitClass,Y           ; D6D6
    AND #$0F                    ; D6D9
    BEQ LD6E8                   ; D6DB
    JSR HitCenterOfY            ; D6DD
    JSR TestHitOverlap          ; D6E0
    BCC LD6E8                   ; D6E3
    JSR RecordHit               ; D6E5
LD6E8:
    INY                         ; D6E8
    CPY #$10                    ; D6E9
    BNE LD6CF                   ; D6EB
LD6ED:
    INX                         ; D6ED
    CPX #$01                    ; D6EE
    BNE LD6C3                   ; D6F0
    RTS                         ; D6F2
    LDX #$00                    ; D6F3
LD6F5:
    LDA ObjHitClass,X           ; D6F5
    AND #$0F                    ; D6F8
    BEQ LD71F                   ; D6FA
    JSR HitCenterOfX            ; D6FC
    LDY #$01                    ; D6FF
LD701:
    TYA                         ; D701
    EOR FrameCounter            ; D702
    AND #$01                    ; D704
    BNE LD71A                   ; D706
    LDA ObjHitClass,Y           ; D708
    AND #$0F                    ; D70B
    BEQ LD71A                   ; D70D
    JSR HitCenterOfY            ; D70F
    JSR TestHitOverlap          ; D712
    BCC LD71A                   ; D715
    JSR RecordHit               ; D717
LD71A:
    INY                         ; D71A
    CPY #$03                    ; D71B
    BNE LD701                   ; D71D
LD71F:
    INX                         ; D71F
    CPX #$01                    ; D720
    BNE LD6F5                   ; D722
    RTS                         ; D724
    LDX #$00                    ; D725
LD727:
    LDA ObjHitClass,X           ; D727
    AND #$0F                    ; D72A
    BEQ LD751                   ; D72C
    JSR HitCenterOfX            ; D72E
    LDY #$03                    ; D731
LD733:
    TYA                         ; D733
    EOR FrameCounter            ; D734
    AND #$01                    ; D736
    BNE LD74C                   ; D738
    LDA ObjHitClass,Y           ; D73A
    AND #$0F                    ; D73D
    BEQ LD74C                   ; D73F
    JSR HitCenterOfY            ; D741
    JSR TestHitOverlap          ; D744
    BCC LD74C                   ; D747
    JSR RecordHit               ; D749
LD74C:
    INY                         ; D74C
    CPY #$05                    ; D74D
    BNE LD733                   ; D74F
LD751:
    INX                         ; D751
    CPX #$01                    ; D752
    BNE LD727                   ; D754
    RTS                         ; D756
CheckObjects1to2Hits5to7:
; objects 1-2 against objects 5-7 (the inner loop cannot run: only the pause sign, hit class 0, is ever in slots 1-2)
    LDX #$01                    ; D757
LD759:
    LDA ObjHitClass,X           ; D759
    AND #$0F                    ; D75C
    BEQ LD783                   ; D75E
    JSR HitCenterOfX            ; D760
    LDY #$05                    ; D763
LD765:
    TYA                         ; D765
    EOR FrameCounter            ; D766
    AND #$01                    ; D768
    BNE LD77E                   ; D76A
    LDA ObjHitClass,Y           ; D76C
    AND #$0F                    ; D76F
    BEQ LD77E                   ; D771
    JSR HitCenterOfY            ; D773
    JSR TestHitOverlap          ; D776
    BCC LD77E                   ; D779
    JSR RecordHit               ; D77B
LD77E:
    INY                         ; D77E
    CPY #$08                    ; D77F
    BNE LD765                   ; D781
LD783:
    INX                         ; D783
    CPX #$03                    ; D784
    BNE LD759                   ; D786
    RTS                         ; D788
    LDX #$01                    ; D789
LD78B:
    LDA ObjHitClass,X           ; D78B
    AND #$0F                    ; D78E
    BEQ LD7B5                   ; D790
    JSR HitCenterOfX            ; D792
    LDY #$03                    ; D795
LD797:
    TYA                         ; D797
    EOR FrameCounter            ; D798
    AND #$01                    ; D79A
    BNE LD7B0                   ; D79C
    LDA ObjHitClass,Y           ; D79E
    AND #$0F                    ; D7A1
    BEQ LD7B0                   ; D7A3
    JSR HitCenterOfY            ; D7A5
    JSR TestHitOverlap          ; D7A8
    BCC LD7B0                   ; D7AB
    JSR RecordHit               ; D7AD
LD7B0:
    INY                         ; D7B0
    CPY #$05                    ; D7B1
    BNE LD797                   ; D7B3
LD7B5:
    INX                         ; D7B5
    CPX #$03                    ; D7B6
    BNE LD78B                   ; D7B8
    RTS                         ; D7BA
; data region $11D7BB-$11D7F7 (unused): code: collision loop (object 0 against object 16 with JSR $D57F/$D5D6/$D62D/$D690), which nothing calls (no JSR/JMP operand, pointer or immediate pair for it in banks 080-08F)
    .byte $A2,$00,$BD,$ED,$09,$29,$0F,$F0,$2E,$A9,$FF,$9D,$1E,$0C,$20,$7F
    .byte $D5,$A0,$10,$B9,$ED,$09,$29,$0F,$F0,$18,$A9,$FF,$99,$1E,$0C,$20
    .byte $D6,$D5,$20,$2D,$D6,$90,$0B,$20,$90,$D6,$98,$9D,$1E,$0C,$8A,$99
    .byte $1E,$0C,$C8,$C0,$11,$D0,$DC,$E8,$E0,$01,$D0,$C6,$60
ClearHitFlags:
; clears bit 6 of $09FE for the 17 objects
    LDX #$00                    ; D7F8
LD7FA:
    LDA ObjHitBy,X              ; D7FA
    AND #$40                    ; D7FD
    BEQ LD809                   ; D7FF
    LDA ObjHitBy,X              ; D801
    AND #$BF                    ; D804
    STA ObjHitBy,X              ; D806
LD809:
    INX                         ; D809
    CPX #$11                    ; D80A
    BNE LD7FA                   ; D80C
    RTS                         ; D80E
SilenceSquare1:
    LDA #$30                    ; D80F
    STA SQ1_VOL                 ; D811
    STA Sq1RegCopy              ; D814
    LDA #$7F                    ; D817
    STA SQ1_SWEEP               ; D819
    STA Sq1RegCopy+1            ; D81C
    LDA #$00                    ; D81F
    STA SQ1_LO                  ; D821
    STA Sq1RegCopy+2            ; D824
    LDA #$00                    ; D827
    STA SQ1_HI                  ; D829
    STA Sq1RegCopy+3            ; D82C
    RTS                         ; D82F
; data region $11D830-$11D830 (unused): bank 08E $D830: the opcode of LDA $0550 that begins UpdateEngineSpeed, the first routine of the engine-sound library that the next line identifies and that nothing in Quick Shot calls; no operand, word or immediate pair in banks 080-08F gives $D830. Its only read flag is the dummy read after the RTS at $D82F
    .byte $AD
; data region $11D831-$11D84A (unused): code: UpdateEngineSpeed $D830 (from its second byte) of the engine10 car-engine sound library (Quick Shot's copy is Leap's at -$1B8); nothing in Quick Shot calls into the library (no JSR/JMP operand, pointer or immediate pair for $D830-$DCA2 in banks 080-08F)
    .byte $50,$05,$8D,$4F,$05,$A2,$00,$BD,$32,$09,$49,$FF,$18,$69,$01,$85
    .byte $01,$BD,$21,$09,$49,$FF,$69,$00,$85,$00
    LSR $01                     ; D84B
    ROR $00                     ; D84D
    LSR $01                     ; D84F
    ROR $00                     ; D851
    LSR $01                     ; D853
    ROR $00                     ; D855
    LDA $00                     ; D857
    STA $0550                   ; D859
    RTS                         ; D85C
; data region $11D85D-$11D86D (unused): code: CheckCarNearPlayer $D85D of the uncalled engine10 sound library (see $11D831)
    .byte $A0,$00,$BD,$44,$08,$38,$F9,$44,$08,$85,$00,$BD,$55,$08,$F9,$55
    .byte $08,$85,$01,$10,$11,$A5,$00,$49,$FF,$18,$69,$01,$85,$00,$A5,$01
    .byte $49,$FF,$69,$00,$85,$01,$A5,$01,$D0
; data region $11D886-$11D8F9 (unused): code: SetEngineSoundNear $D894 and the engine-sound starters $D8A2, $D8B0, $D8C4, $D8D2, $D8D8, $D8E6 of the uncalled engine10 sound library (see $11D831)
    .byte $0C,$A5,$00,$C9,$48,$B0,$06,$8D,$51,$05,$20,$94,$D8,$60,$AD,$6B
    .byte $05,$D0,$08,$AD,$55,$05,$09,$01,$8D,$55,$05,$60,$AD,$55,$05,$09
    .byte $80,$8D,$55,$05,$A9,$01,$20,$D5,$DB,$60,$AD,$55,$05,$09,$80,$8D
    .byte $55,$05,$A5,$26,$29,$0F,$D0,$05,$A9,$01,$20,$D5,$DB,$60,$AD,$55
    .byte $05,$09,$80,$8D,$55,$05,$A9,$03,$20,$D5,$DB,$60,$A9,$04,$20,$D5
    .byte $DB,$60,$AD,$55,$05,$09,$80,$8D,$55,$05,$A9,$05,$20,$D5,$DB,$60
    .byte $AD,$55,$05,$09,$80,$8D,$55,$05,$A9,$06,$20,$D5,$DB,$60,$60,$20
    .byte $FC,$DB,$AD,$6B
; data region $11D8FA-$11D8FA (unused): bank 08E $D8FA: the high operand byte of LDA $056B at $D8F8 in UpdateEngineSound ($D8F5) of the uncalled engine-sound library that the lines before and after identify. Its only read flag is the wrong-page dummy read of the taken BNE $D7FA at $D80C
    .byte $05
; data region $11D8FB-$11D961 (unused): code: UpdateEngineSound $D8F5 of the uncalled engine10 sound library (see $11D831)
    .byte $D0,$F7,$AD,$55,$05,$29,$80,$D0,$F0,$AD,$55,$05,$29,$7F,$20,$49
    .byte $E1,$10,$D9,$63,$DB,$AD,$4F,$05,$4A,$AA,$BD,$63,$D9,$38,$FD,$64
    .byte $D9,$20,$44,$D9,$A9,$BF,$8D,$00,$40,$A9,$7F,$8D,$01,$40,$BD,$63
    .byte $D9,$38,$ED,$54,$05,$8D,$02,$40,$BD,$63,$DA,$E9,$00,$CD,$59,$05
    .byte $F0,$06,$8D,$03,$40,$8D,$59,$05,$60,$8D,$54,$05,$AD,$50,$05,$29
    .byte $03,$A8,$4E,$54,$05,$4E,$54,$05,$AD,$54,$05,$88,$30,$06,$18,$6D
    .byte $54,$05,$90,$F7,$8D,$54,$05,$60,$7E,$63,$48,$2D,$12,$F8,$DF,$C6
    .byte $AD,$94,$7C,$64,$4D,$36,$1F,$08,$F2,$DC,$C7,$B2,$9D,$88,$74,$60
    .byte $4C,$38,$25,$12,$00,$ED,$DB,$C9,$B8,$A6,$95,$85,$74,$64,$53,$44
    .byte $34,$24,$15,$06,$F7,$E9,$DA,$CC,$BE,$B1,$A3,$96,$88,$7B,$6F,$62
    .byte $56,$49,$3D,$31,$26,$1A,$0F,$03,$F8,$ED,$E3,$D8,$CE,$C3,$B9,$AF
    .byte $A5,$9B,$92,$88,$7F,$76,$6D,$64,$5B,$52,$4A,$42,$39,$31,$29,$21
    .byte $19,$11,$0A,$02,$FB,$F4,$EC,$E5,$DE,$D8,$D1,$CA,$C3,$BD,$B7,$B0
    .byte $AA,$A4,$9E,$98,$92,$8C,$87,$81,$7B,$76,$71,$6B,$66,$61,$5C,$57
    .byte $52,$4D,$48,$43,$3F,$3A,$36,$31,$2D,$28,$24,$20,$1C,$18,$14,$10
    .byte $0C,$08,$04,$00,$FD,$F9,$F5,$F2,$EE,$EB,$E8,$E4,$E1,$DE,$DB,$D7
    .byte $D4,$D1,$CE,$CB,$C8,$C5,$C3,$C0,$BD,$BA,$B8,$B5,$B2,$B0,$AD,$AB
    .byte $A8,$A6,$A3,$A1,$9F,$9C,$9A,$98,$96,$93,$91,$8F,$8D,$8B,$89,$87
    .byte $85,$83,$81,$7F,$7E,$7C,$7A,$78,$76,$75,$73,$71,$70,$6E,$6D,$6B
    .byte $69,$68,$66,$65,$63,$62,$61,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$07,$07,$07,$07,$07,$06,$06,$06
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$05,$05,$05,$05,$05,$05,$05,$05
    .byte $05,$05,$05,$05,$05,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$04,$04,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
; data region $11DB63-$11DB8B (unused): code: EngineToneNear $DB63 of the uncalled engine10 sound library (see $11D831)
    .byte $AE,$51,$05,$BD,$8D,$DB,$8D,$00,$40,$A9,$7F,$8D,$01,$40,$A9,$48
    .byte $38,$ED,$51,$05,$18,$69,$AC,$8D,$02,$40,$AD,$59,$05,$C9,$01,$F0
    .byte $08,$A9,$01,$8D,$03,$40,$8D,$59,$05,$60,$B1,$B1,$B2,$B2,$B3,$B3
    .byte $B4,$B4,$B5,$B5,$B6,$B6,$B7,$B7,$B8,$B8,$B9,$B9,$BA,$BA,$BB,$BB
    .byte $BC,$BC,$BD,$BD,$BE,$BE,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF
    .byte $BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF
    .byte $BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BC,$B8
    .byte $B4,$B0,$48
; data region $11DBD6-$11DCA1 (unused): code and data: routine $DBD6 and the effect table $DC85 of the uncalled engine10 sound library (see $11D831)
    .incbin "baserom.bin", $11DBD6, $042A   ; never accessed in recorded play
