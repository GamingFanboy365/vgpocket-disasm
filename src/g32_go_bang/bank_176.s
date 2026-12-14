; Go Bang -- bank $176, file $2EC000-$2EDFFF, CPU $C000-$DFFF
; code 3268 bytes, CPU data 542, graphics 0, untouched 4478
.segment "BANK_176"

    .byte $06
LC001:
    .addr LC005                 ; C001
    .addr LC091                 ; C003
LC005:
    .byte $00,$12,$10,$0F,$00,$FF,$00,$00,$00,$00
    .addr LC011                 ; C00F
LC011:
    .byte $0E,$00,$27,$00,$1A,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$00,$00,$2A,$00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $39,$00,$3D,$00,$0B,$00,$36,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0C,$00,$25,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC091:
    .byte $01,$02,$20,$0F,$04,$06,$00,$00,$01,$00
    .addr LC09D                 ; C09B
LC09D:
    .byte $0E,$00,$17,$00,$27,$00,$08,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$38,$00,$00,$00,$3D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $07,$00,$28,$00,$29,$00,$09,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00
LC101:
    .byte $0E
LC102:
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
RunGame:
; called by MainLoop, never returns: RunDifficultyMenu then PlayRound, forever
    LDA #$48                    ; C11D
    STA Reg2010_Shadow          ; C11F
    LDA #$00                    ; C121
    STA Reg4106_Shadow          ; C123
    JSR SetSprites8x8           ; C125
    LDA #$00                    ; C128
    STA AddrA000Bank            ; C12A
    JSR MapRomA000              ; C12C
    JSR RunDifficultyMenu       ; C12F
    JSR PlayRound               ; C132
    JMP RunGame                 ; C135
    .byte $60
RunDifficultyMenu:
; stage 0; Up/Down toggle $0884 (EASY/HARD) and move the flag sprite, A confirms (sound $11)
    LDA #$01                    ; C139
    STA $05CD                   ; C13B
    LDA #$00                    ; C13E
    STA $58                     ; C140
    LDA #$00                    ; C142
    STA $59                     ; C144
    LDA #$00                    ; C146
    STA $0884                   ; C148
    LDA #$1B                    ; C14B
    STA $0885                   ; C14D
    LDA #$1E                    ; C150
    STA $0886                   ; C152
    LDA #$A0                    ; C155
    STA $0887                   ; C157
    LDA #$00                    ; C15A
    JSR LoadStageNumber         ; C15C
    LDA #$05                    ; C15F
    STA Addr8000Bank            ; C161
    JSR MapRom8000              ; C163
    LDA #$00                    ; C166
    STA $00                     ; C168
    LDA #$00                    ; C16A
    STA $01                     ; C16C
    LDA #$0C                    ; C16E
    STA $B3                     ; C170
    JSR SetSpriteChrBanks       ; C172
    LDA #$73                    ; C175
    STA $04                     ; C177
    LDA #$86                    ; C179
    STA $05                     ; C17B
    JSR LoadPaletteBlocks       ; C17D
    JSR ScreenOn                ; C180
LC183:
    JSR JmpClrACTFun            ; C183
    JSR JmpBiosKeyFun           ; C186
    LDA #$05                    ; C189
    STA Addr8000Bank            ; C18B
    JSR MapRom8000              ; C18D
    LDA PadPressed              ; C190
    AND #$08                    ; C192
    BEQ LC1A9                   ; C194
LC196:
    LDA #$10                    ; C196
    STA $05CD                   ; C198
    LDA $0884                   ; C19B
    CLC                         ; C19E
    ADC #$01                    ; C19F
    AND #$01                    ; C1A1
    STA $0884                   ; C1A3
    JMP LC1AF                   ; C1A6
LC1A9:
    LDA PadPressed              ; C1A9
    AND #$04                    ; C1AB
    BNE LC196                   ; C1AD
LC1AF:
    LDA $0884                   ; C1AF
    CMP #$01                    ; C1B2
    BEQ LC1B9                   ; C1B4
    JMP LC1CB                   ; C1B6
LC1B9:
    LDA #$1B                    ; C1B9
    STA $0885                   ; C1BB
    LDA #$1E                    ; C1BE
    STA $0886                   ; C1C0
    LDA #$B8                    ; C1C3
    STA $0887                   ; C1C5
    JMP LC1DA                   ; C1C8
LC1CB:
    LDA #$1D                    ; C1CB
    STA $0885                   ; C1CD
    LDA #$1C                    ; C1D0
    STA $0886                   ; C1D2
    LDA #$A0                    ; C1D5
    STA $0887                   ; C1D7
LC1DA:
    LDA $0885                   ; C1DA
    LDX #$80                    ; C1DD
    LDY #$A0                    ; C1DF
    JSR DrawSpriteAt            ; C1E1
    LDA $0886                   ; C1E4
    LDX #$80                    ; C1E7
    LDY #$B8                    ; C1E9
    JSR DrawSpriteAt            ; C1EB
    LDA #$10                    ; C1EE
    LDX #$50                    ; C1F0
    LDY $0887                   ; C1F2
    JSR DrawSpriteAt            ; C1F5
    LDA PadPressed              ; C1F8
    AND #$80                    ; C1FA
    BNE LC204                   ; C1FC
    JSR EndFrame                ; C1FE
    JMP LC183                   ; C201
LC204:
    LDA #$11                    ; C204
    STA $05CD                   ; C206
    RTS                         ; C209
PlayRound:
; InitRound, stage 1, then per frame: computer move when $0816 is 1, else player cursor and move timer; ends when $0870 (round over) is set
    JSR InitRound               ; C20A
    LDA #$00                    ; C20D
    STA $58                     ; C20F
    LDA #$00                    ; C211
    STA $59                     ; C213
    LDA #$01                    ; C215
    JSR LoadStageNumber         ; C217
    LDA #$05                    ; C21A
LC21C:
    STA Addr8000Bank            ; C21C
LC21E:
    JSR MapRom8000              ; C21E
    LDA #$00                    ; C221
    STA $00                     ; C223
    LDA #$00                    ; C225
    STA $01                     ; C227
    LDA #$0C                    ; C229
    STA $B3                     ; C22B
    JSR SetSpriteChrBanks       ; C22D
    LDA #$73                    ; C230
    STA $04                     ; C232
    LDA #$86                    ; C234
    STA $05                     ; C236
    JSR LoadPaletteBlocks       ; C238
    JSR DrawDifficultyLabel     ; C23B
    JSR ScreenOn                ; C23E
LC241:
    JSR JmpClrACTFun            ; C241
    LDA #$05                    ; C244
    STA Addr8000Bank            ; C246
    JSR MapRom8000              ; C248
    JSR DrawCounters            ; C24B
    LDA $0816                   ; C24E
    CMP #$02                    ; C251
    BEQ LC2CE                   ; C253
    LDA #$00                    ; C255
    STA $0818                   ; C257
    LDX #$10                    ; C25A
LC25C:
    TXA                         ; C25C
    AND #$0F                    ; C25D
    CMP #$0D                    ; C25F
    BCS LC2A1                   ; C261
    LDA $0900,X                 ; C263
    BNE LC2A1                   ; C266
    LDA $0C00,X                 ; C268
    BNE LC2A1                   ; C26B
    LDA #$00                    ; C26D
    STA $0819                   ; C26F
    LDA #$01                    ; C272
    STA $081F                   ; C274
    JSR ScoreLineHorizontal     ; C277
    JSR ScoreLineVertical       ; C27A
    JSR ScoreLineAntiDiagonal   ; C27D
    JSR ScoreLineDiagonal       ; C280
    LDA #$01                    ; C283
    STA $0819                   ; C285
    LDA #$02                    ; C288
    STA $081F                   ; C28A
    JSR ScoreLineHorizontal     ; C28D
    JSR ScoreLineVertical       ; C290
    JSR ScoreLineAntiDiagonal   ; C293
    JSR ScoreLineDiagonal       ; C296
    JSR CombineCellScores       ; C299
    LDA $0818                   ; C29C
    BNE LC2AA                   ; C29F
LC2A1:
    INX                         ; C2A1
    TXA                         ; C2A2
    CMP #$E0                    ; C2A3
    BNE LC25C                   ; C2A5
    JSR FindBestCell            ; C2A7
LC2AA:
    JSR PlaceComputerStone      ; C2AA
    LDA $0818                   ; C2AD
    TAX                         ; C2B0
    JSR CheckFiveInRow          ; C2B1
    LDA #$02                    ; C2B4
    STA $0816                   ; C2B6
    INC $088D                   ; C2B9
    LDA #$03                    ; C2BC
    STA $0874                   ; C2BE
    LDA #$00                    ; C2C1
    STA $0875                   ; C2C3
    LDA #$1E                    ; C2C6
    STA $0876                   ; C2C8
    JMP LC2D7                   ; C2CB
LC2CE:
    JSR JmpBiosKeyFun           ; C2CE
    JSR UpdatePlayerCursor      ; C2D1
    JSR UpdateMoveTimer         ; C2D4
LC2D7:
    JSR CheckDrawnRound         ; C2D7
    LDA $088C                   ; C2DA
    BEQ LC2EC                   ; C2DD
    DEC $088C                   ; C2DF
    LDA $088C                   ; C2E2
    BNE LC2EC                   ; C2E5
    LDA #$FE                    ; C2E7
    STA $05CD                   ; C2E9
LC2EC:
    JSR EndFrame                ; C2EC
    LDA EVTXPosiL               ; C2EF
    BNE LC2F7                   ; C2F2
    JMP LC241                   ; C2F4
LC2F7:
    INC $0883                   ; C2F7
    JSR ScreenOff               ; C2FA
    RTS                         ; C2FD
InitRound:
; clears the board $0900-$0BFE and the game variables at $0800, cursor to $58/$58, timer 30, $0816 = 2 (player to move)
    LDX #$00                    ; C2FE
LC300:
    LDA #$00                    ; C300
    STA $0900,X                 ; C302
    STA $0A00,X                 ; C305
    STA $0B00,X                 ; C308
    INX                         ; C30B
    TXA                         ; C30C
    CMP #$FF                    ; C30D
    BNE LC300                   ; C30F
    LDX #$00                    ; C311
LC313:
    LDA #$00                    ; C313
    STA EVTType,X               ; C315
    INX                         ; C318
    TXA                         ; C319
    CMP #$77                    ; C31A
    BNE LC313                   ; C31C
    LDA #$40                    ; C31E
    STA $081D                   ; C320
    LDA #$00                    ; C323
    STA $081C                   ; C325
    LDA #$58                    ; C328
    STA $0808                   ; C32A
    LDA #$58                    ; C32D
    STA $0809                   ; C32F
    LDA #$05                    ; C332
    STA $0C66                   ; C334
    LDA #$02                    ; C337
    STA $0816                   ; C339
    LDA #$03                    ; C33C
    STA $0874                   ; C33E
    LDA #$1E                    ; C341
    STA $0876                   ; C343
    LDA #$00                    ; C346
    STA $088D                   ; C348
    RTS                         ; C34B
UpdatePlayerCursor:
; draws the cursor sprite at $0808/$0809; the d-pad moves it 16 pixels inside the board; A places a stone (sound $12)
    LDA #$05                    ; C34C
    LDX $0808                   ; C34E
    LDY $0809                   ; C351
    JSR DrawSpriteAt            ; C354
    LDA PadPressed              ; C357
    AND #$04                    ; C359
    BEQ LC36A                   ; C35B
    LDA $0809                   ; C35D
    CMP #$D8                    ; C360
    BEQ LC36A                   ; C362
    CLC                         ; C364
    ADC #$10                    ; C365
    STA $0809                   ; C367
LC36A:
    LDA PadPressed              ; C36A
    AND #$08                    ; C36C
    BEQ LC37D                   ; C36E
    LDA $0809                   ; C370
    CMP #$18                    ; C373
    BEQ LC37D                   ; C375
    SEC                         ; C377
    SBC #$10                    ; C378
    STA $0809                   ; C37A
LC37D:
    LDA PadPressed              ; C37D
    AND #$02                    ; C37F
    BEQ LC390                   ; C381
    LDA $0808                   ; C383
    CMP #$08                    ; C386
    BEQ LC390                   ; C388
    SEC                         ; C38A
    SBC #$10                    ; C38B
    STA $0808                   ; C38D
LC390:
    LDA PadPressed              ; C390
    AND #$01                    ; C392
    BEQ LC3A3                   ; C394
    LDA $0808                   ; C396
    CMP #$C8                    ; C399
    BEQ LC3A3                   ; C39B
    CLC                         ; C39D
    ADC #$10                    ; C39E
    STA $0808                   ; C3A0
LC3A3:
    LDA PadPressed              ; C3A3
    AND #$80                    ; C3A5
    BEQ LC3B1                   ; C3A7
    LDA #$12                    ; C3A9
    STA $05CD                   ; C3AB
    JSR PlacePlayerStone        ; C3AE
LC3B1:
    RTS                         ; C3B1
PlacePlayerStone:
; cursor -> cell index row*16+col; if the cell is empty: queue the stone tiles, board value 2, CheckFiveInRow, InvalidateScoresThroughCell, computer to move
    LDA $0808                   ; C3B2
    LSR A                       ; C3B5
    LSR A                       ; C3B6
    LSR A                       ; C3B7
    LSR A                       ; C3B8
    STA $B5                     ; C3B9
    LDA $0809                   ; C3BB
    AND #$F0                    ; C3BE
    CLC                         ; C3C0
    ADC $B5                     ; C3C1
    TAX                         ; C3C3
    LDA $0900,X                 ; C3C4
    BNE LC402                   ; C3C7
    LDA LCE0A,X                 ; C3C9
    STA $0802                   ; C3CC
    LDA LCEFA,X                 ; C3CF
    STA $0803                   ; C3D2
    LDA #$04                    ; C3D5
    STA $0805                   ; C3D7
    LDA LD0CA,X                 ; C3DA
    STA $0804                   ; C3DD
    LDA #$02                    ; C3E0
    STA $0806                   ; C3E2
    STA $0807                   ; C3E5
    JSR QueueBoardTiles         ; C3E8
    LDA #$02                    ; C3EB
    STA $0900,X                 ; C3ED
    JSR CheckFiveInRow          ; C3F0
    TXA                         ; C3F3
    STA $081E                   ; C3F4
    JSR InvalidateScoresThroughCell; C3F7
    LDA #$01                    ; C3FA
    STA $0816                   ; C3FC
    INC $088D                   ; C3FF
LC402:
    RTS                         ; C402
ScoreLineHorizontal:
; counts stones of colour $081F left and right of cell X, ends blocked in $080A/$080B; score from the table at $D1BA into $080C+Y (quartered with one end blocked, 0 with both unless four)
    LDA #$00                    ; C403
    STA $0814                   ; C405
    TXA                         ; C408
    PHA                         ; C409
LC40A:
    DEX                         ; C40A
    TXA                         ; C40B
    AND #$0F                    ; C40C
    CMP #$0F                    ; C40E
    BNE LC41A                   ; C410
    LDA #$01                    ; C412
    STA $080A                   ; C414
    JMP LC43D                   ; C417
LC41A:
    LDA $0900,X                 ; C41A
    BEQ LC427                   ; C41D
    CMP $081F                   ; C41F
    BEQ LC42F                   ; C422
    JMP LC435                   ; C424
LC427:
    LDA #$00                    ; C427
    STA $080A                   ; C429
    JMP LC43D                   ; C42C
LC42F:
    INC $0814                   ; C42F
    JMP LC40A                   ; C432
LC435:
    LDA #$01                    ; C435
    STA $080A                   ; C437
    JMP LC43D                   ; C43A
LC43D:
    PLA                         ; C43D
    TAX                         ; C43E
    PHA                         ; C43F
LC440:
    INX                         ; C440
    TXA                         ; C441
    AND #$0F                    ; C442
    CMP #$0D                    ; C444
    BNE LC450                   ; C446
    LDA #$01                    ; C448
    STA $080B                   ; C44A
    JMP LC473                   ; C44D
LC450:
    LDA $0900,X                 ; C450
    BEQ LC45D                   ; C453
    CMP $081F                   ; C455
    BEQ LC465                   ; C458
    JMP LC46B                   ; C45A
LC45D:
    LDA #$00                    ; C45D
    STA $080B                   ; C45F
    JMP LC473                   ; C462
LC465:
    INC $0814                   ; C465
    JMP LC440                   ; C468
LC46B:
    LDA #$01                    ; C46B
    STA $080B                   ; C46D
    JMP LC473                   ; C470
LC473:
    LDA $0819                   ; C473
    TAY                         ; C476
    LDA $080A                   ; C477
    CLC                         ; C47A
    ADC $080B                   ; C47B
    STA $0815                   ; C47E
    LDA $0815                   ; C481
    CMP #$02                    ; C484
    BEQ LC4A9                   ; C486
LC488:
    LDA $0814                   ; C488
    TAX                         ; C48B
    LDA LD1BA,X                 ; C48C
    STA $080C,Y                 ; C48F
    LDA $0815                   ; C492
    BEQ LC4B5                   ; C495
    LDA $0814                   ; C497
    CMP #$04                    ; C49A
    BEQ LC4B5                   ; C49C
    LDA $080C,Y                 ; C49E
    LSR A                       ; C4A1
    LSR A                       ; C4A2
    STA $080C,Y                 ; C4A3
    JMP LC4B5                   ; C4A6
LC4A9:
    LDA $0814                   ; C4A9
    CMP #$04                    ; C4AC
    BEQ LC488                   ; C4AE
    LDA #$00                    ; C4B0
    STA $080C,Y                 ; C4B2
LC4B5:
    PLA                         ; C4B5
    TAX                         ; C4B6
    RTS                         ; C4B7
ScoreLineVertical:
; the same in steps of 16 (up/down), into $080E+Y
    LDA #$00                    ; C4B8
    STA $0814                   ; C4BA
    TXA                         ; C4BD
    PHA                         ; C4BE
LC4BF:
    TXA                         ; C4BF
    SEC                         ; C4C0
    SBC #$10                    ; C4C1
    TAX                         ; C4C3
    AND #$F0                    ; C4C4
    CMP #$10                    ; C4C6
    BNE LC4D2                   ; C4C8
    LDA #$01                    ; C4CA
    STA $080A                   ; C4CC
    JMP LC4F5                   ; C4CF
LC4D2:
    LDA $0900,X                 ; C4D2
    BEQ LC4DF                   ; C4D5
    CMP $081F                   ; C4D7
    BEQ LC4E7                   ; C4DA
    JMP LC4ED                   ; C4DC
LC4DF:
    LDA #$00                    ; C4DF
    STA $080A                   ; C4E1
    JMP LC4F5                   ; C4E4
LC4E7:
    INC $0814                   ; C4E7
    JMP LC4BF                   ; C4EA
LC4ED:
    LDA #$01                    ; C4ED
    STA $080A                   ; C4EF
    JMP LC4F5                   ; C4F2
LC4F5:
    PLA                         ; C4F5
    TAX                         ; C4F6
    PHA                         ; C4F7
LC4F8:
    TXA                         ; C4F8
    CLC                         ; C4F9
    ADC #$10                    ; C4FA
    TAX                         ; C4FC
    AND #$F0                    ; C4FD
    CMP #$E0                    ; C4FF
    BNE LC50B                   ; C501
    LDA #$01                    ; C503
    STA $080B                   ; C505
    JMP LC52E                   ; C508
LC50B:
    LDA $0900,X                 ; C50B
    BEQ LC518                   ; C50E
    CMP $081F                   ; C510
    BEQ LC520                   ; C513
    JMP LC526                   ; C515
LC518:
    LDA #$00                    ; C518
    STA $080B                   ; C51A
    JMP LC52E                   ; C51D
LC520:
    INC $0814                   ; C520
    JMP LC4F8                   ; C523
LC526:
    LDA #$01                    ; C526
    STA $080B                   ; C528
    JMP LC52E                   ; C52B
LC52E:
    LDA $0819                   ; C52E
    TAY                         ; C531
    LDA $080A                   ; C532
    CLC                         ; C535
    ADC $080B                   ; C536
    STA $0815                   ; C539
    LDA $0815                   ; C53C
    CMP #$02                    ; C53F
    BEQ LC564                   ; C541
LC543:
    LDA $0814                   ; C543
    TAX                         ; C546
    LDA LD1BA,X                 ; C547
    STA $080E,Y                 ; C54A
    LDA $0814                   ; C54D
    CMP #$04                    ; C550
    BEQ LC570                   ; C552
    LDA $0815                   ; C554
    BEQ LC570                   ; C557
    LDA $080E,Y                 ; C559
    LSR A                       ; C55C
    LSR A                       ; C55D
    STA $080E,Y                 ; C55E
    JMP LC570                   ; C561
LC564:
    LDA $0814                   ; C564
    CMP #$04                    ; C567
    BEQ LC543                   ; C569
    LDA #$00                    ; C56B
    STA $080E,Y                 ; C56D
LC570:
    PLA                         ; C570
    TAX                         ; C571
    RTS                         ; C572
ScoreLineAntiDiagonal:
; the same in steps of 15 (down-left/up-right), into $0810+Y
    LDA #$00                    ; C573
    STA $0814                   ; C575
    TXA                         ; C578
    PHA                         ; C579
LC57A:
    TXA                         ; C57A
    CLC                         ; C57B
    ADC #$0F                    ; C57C
    TAX                         ; C57E
    AND #$F0                    ; C57F
    CMP #$E0                    ; C581
    BEQ LC58F                   ; C583
    TXA                         ; C585
    AND #$0F                    ; C586
    CMP #$0F                    ; C588
    BEQ LC58F                   ; C58A
    JMP LC597                   ; C58C
LC58F:
    LDA #$01                    ; C58F
    STA $080A                   ; C591
    JMP LC5BA                   ; C594
LC597:
    LDA $0900,X                 ; C597
    BEQ LC5A4                   ; C59A
    CMP $081F                   ; C59C
    BEQ LC5AC                   ; C59F
    JMP LC5B2                   ; C5A1
LC5A4:
    LDA #$00                    ; C5A4
    STA $080A                   ; C5A6
    JMP LC5BA                   ; C5A9
LC5AC:
    INC $0814                   ; C5AC
    JMP LC57A                   ; C5AF
LC5B2:
    LDA #$01                    ; C5B2
    STA $080A                   ; C5B4
    JMP LC5BA                   ; C5B7
LC5BA:
    PLA                         ; C5BA
    TAX                         ; C5BB
    PHA                         ; C5BC
LC5BD:
    TXA                         ; C5BD
    SEC                         ; C5BE
    SBC #$10                    ; C5BF
    CLC                         ; C5C1
    ADC #$01                    ; C5C2
    TAX                         ; C5C4
    AND #$0F                    ; C5C5
    CMP #$0D                    ; C5C7
    BEQ LC5D5                   ; C5C9
    TXA                         ; C5CB
    AND #$F0                    ; C5CC
    CMP #$00                    ; C5CE
    BEQ LC5D5                   ; C5D0
    JMP LC5DD                   ; C5D2
LC5D5:
    LDA #$01                    ; C5D5
    STA $080B                   ; C5D7
    JMP LC600                   ; C5DA
LC5DD:
    LDA $0900,X                 ; C5DD
    BEQ LC5EA                   ; C5E0
    CMP $081F                   ; C5E2
    BEQ LC5F2                   ; C5E5
    JMP LC5F8                   ; C5E7
LC5EA:
    LDA #$00                    ; C5EA
    STA $080B                   ; C5EC
    JMP LC600                   ; C5EF
LC5F2:
    INC $0814                   ; C5F2
    JMP LC5BD                   ; C5F5
LC5F8:
    LDA #$01                    ; C5F8
    STA $080B                   ; C5FA
    JMP LC600                   ; C5FD
LC600:
    LDA $0819                   ; C600
    TAY                         ; C603
    LDA $080A                   ; C604
    CLC                         ; C607
    ADC $080B                   ; C608
    STA $0815                   ; C60B
    LDA $0815                   ; C60E
    CMP #$02                    ; C611
    BEQ LC636                   ; C613
LC615:
    LDA $0814                   ; C615
    TAX                         ; C618
    LDA LD1BA,X                 ; C619
    STA EVTAction,Y             ; C61C
    LDA $0815                   ; C61F
    BEQ LC642                   ; C622
    LDA $0814                   ; C624
    CMP #$04                    ; C627
    BEQ LC642                   ; C629
    LDA EVTAction,Y             ; C62B
    LSR A                       ; C62E
    LSR A                       ; C62F
    STA EVTAction,Y             ; C630
    JMP LC642                   ; C633
LC636:
    LDA $0814                   ; C636
    CMP #$04                    ; C639
    BEQ LC615                   ; C63B
    LDA #$00                    ; C63D
    STA EVTAction,Y             ; C63F
LC642:
    PLA                         ; C642
    TAX                         ; C643
    RTS                         ; C644
ScoreLineDiagonal:
; the same in steps of 17 (up-left/down-right), into $0812+Y
    LDA #$00                    ; C645
    STA $0814                   ; C647
    TXA                         ; C64A
    PHA                         ; C64B
LC64C:
    TXA                         ; C64C
    SEC                         ; C64D
    SBC #$10                    ; C64E
    SEC                         ; C650
    SBC #$01                    ; C651
    TAX                         ; C653
    AND #$F0                    ; C654
    CMP #$00                    ; C656
    BEQ LC664                   ; C658
    TXA                         ; C65A
    AND #$0F                    ; C65B
    CMP #$0F                    ; C65D
    BEQ LC664                   ; C65F
    JMP LC66C                   ; C661
LC664:
    LDA #$01                    ; C664
    STA $080A                   ; C666
    JMP LC68F                   ; C669
LC66C:
    LDA $0900,X                 ; C66C
    BEQ LC679                   ; C66F
    CMP $081F                   ; C671
    BEQ LC681                   ; C674
    JMP LC687                   ; C676
LC679:
    LDA #$00                    ; C679
    STA $080A                   ; C67B
    JMP LC68F                   ; C67E
LC681:
    INC $0814                   ; C681
    JMP LC64C                   ; C684
LC687:
    LDA #$01                    ; C687
    STA $080A                   ; C689
    JMP LC68F                   ; C68C
LC68F:
    PLA                         ; C68F
    TAX                         ; C690
    PHA                         ; C691
LC692:
    TXA                         ; C692
    CLC                         ; C693
    ADC #$10                    ; C694
    CLC                         ; C696
    ADC #$01                    ; C697
    TAX                         ; C699
    AND #$0F                    ; C69A
    CMP #$0E                    ; C69C
    BEQ LC6AA                   ; C69E
    TXA                         ; C6A0
    AND #$F0                    ; C6A1
    CMP #$E0                    ; C6A3
    BEQ LC6AA                   ; C6A5
    JMP LC6B2                   ; C6A7
LC6AA:
    LDA #$01                    ; C6AA
    STA $080B                   ; C6AC
    JMP LC6D5                   ; C6AF
LC6B2:
    LDA $0900,X                 ; C6B2
    BEQ LC6BF                   ; C6B5
    CMP $081F                   ; C6B7
    BEQ LC6C7                   ; C6BA
    JMP LC6CD                   ; C6BC
LC6BF:
    LDA #$00                    ; C6BF
    STA $080B                   ; C6C1
    JMP LC6D5                   ; C6C4
LC6C7:
    INC $0814                   ; C6C7
    JMP LC692                   ; C6CA
LC6CD:
    LDA #$01                    ; C6CD
    STA $080B                   ; C6CF
    JMP LC6D5                   ; C6D2
LC6D5:
    LDA $0819                   ; C6D5
    TAY                         ; C6D8
    LDA $080A                   ; C6D9
    CLC                         ; C6DC
    ADC $080B                   ; C6DD
    STA $0815                   ; C6E0
    LDA $0815                   ; C6E3
    CMP #$02                    ; C6E6
    BEQ LC70B                   ; C6E8
LC6EA:
    LDA $0814                   ; C6EA
    TAX                         ; C6ED
    LDA LD1BA,X                 ; C6EE
    STA $0812,Y                 ; C6F1
    LDA $0815                   ; C6F4
    BEQ LC717                   ; C6F7
    LDA $0814                   ; C6F9
    CMP #$04                    ; C6FC
    BEQ LC717                   ; C6FE
    LDA $0812,Y                 ; C700
    LSR A                       ; C703
    LSR A                       ; C704
    STA $0812,Y                 ; C705
    JMP LC717                   ; C708
LC70B:
    LDA $0814                   ; C70B
    CMP #$04                    ; C70E
    BEQ LC6EA                   ; C710
    LDA #$00                    ; C712
    STA $0812,Y                 ; C714
LC717:
    PLA                         ; C717
    TAX                         ; C718
    RTS                         ; C719
CombineCellScores:
; the four line scores of each colour: max + sum/4 into $0A00,X (computer stones) and $0B00,X (player stones), total into $0C00,X ($FF/$F0 when a line scores $A0, five)
    LDA #$00                    ; C71A
    STA $081A                   ; C71C
    STA $081B                   ; C71F
    LDY #$00                    ; C722
LC724:
    LDA $080C,Y                 ; C724
    CMP #$A0                    ; C727
    BEQ LC750                   ; C729
    CMP $081B                   ; C72B
    BCC LC733                   ; C72E
    STA $081B                   ; C730
LC733:
    LSR A                       ; C733
    LSR A                       ; C734
    CLC                         ; C735
    ADC $081A                   ; C736
    STA $081A                   ; C739
    INY                         ; C73C
    INY                         ; C73D
    TYA                         ; C73E
    CMP #$08                    ; C73F
    BNE LC724                   ; C741
    LDA $081B                   ; C743
    CLC                         ; C746
    ADC $081A                   ; C747
    STA $0A00,X                 ; C74A
    JMP LC758                   ; C74D
LC750:
    LDA #$FF                    ; C750
    STA $0C00,X                 ; C752
    JMP LC79A                   ; C755
LC758:
    LDA #$00                    ; C758
    STA $081A                   ; C75A
    STA $081B                   ; C75D
    LDY #$00                    ; C760
LC762:
    LDA $080D,Y                 ; C762
    CMP #$A0                    ; C765
    BEQ LC795                   ; C767
    CMP $081B                   ; C769
    BCC LC771                   ; C76C
    STA $081B                   ; C76E
LC771:
    LSR A                       ; C771
    LSR A                       ; C772
    CLC                         ; C773
    ADC $081A                   ; C774
    STA $081A                   ; C777
    INY                         ; C77A
    INY                         ; C77B
    TYA                         ; C77C
    CMP #$08                    ; C77D
    BNE LC762                   ; C77F
    LDA $081B                   ; C781
    CLC                         ; C784
    ADC $081A                   ; C785
    STA $0B00,X                 ; C788
    CLC                         ; C78B
    ADC $0A00,X                 ; C78C
    STA $0C00,X                 ; C78F
    JMP LC79A                   ; C792
LC795:
    LDA #$F0                    ; C795
    STA $0C00,X                 ; C797
LC79A:
    RTS                         ; C79A
FindBestCell:
; the empty cell with the highest $0C00 score into $0818; ties go to BreakTieByCentreDistance
    LDA #$00                    ; C79B
    STA $0817                   ; C79D
    LDX #$10                    ; C7A0
LC7A2:
    LDA $0900,X                 ; C7A2
    BNE LC7BC                   ; C7A5
    LDA $0C00,X                 ; C7A7
    CMP $0817                   ; C7AA
    BCC LC7BC                   ; C7AD
    CMP $0817                   ; C7AF
    BNE LC7CC                   ; C7B2
    JSR BreakTieByCentreDistance; C7B4
    LDA $B5                     ; C7B7
    STA $0818                   ; C7B9
LC7BC:
    INX                         ; C7BC
    TXA                         ; C7BD
    AND #$0F                    ; C7BE
    CMP #$0D                    ; C7C0
    BCS LC7BC                   ; C7C2
    TXA                         ; C7C4
    CMP #$E0                    ; C7C5
    BNE LC7A2                   ; C7C7
    JMP LC7D6                   ; C7C9
LC7CC:
    STA $0817                   ; C7CC
    TXA                         ; C7CF
    STA $0818                   ; C7D0
    JMP LC7BC                   ; C7D3
LC7D6:
    RTS                         ; C7D6
PlaceComputerStone:
; queues the computer's stone tiles at cell $0818, board value 1, InvalidateScoresThroughCell
    LDA $0818                   ; C7D7
    TAX                         ; C7DA
    LDA LCE0A,X                 ; C7DB
    STA $0802                   ; C7DE
    LDA LCEFA,X                 ; C7E1
    STA $0803                   ; C7E4
    LDA #$04                    ; C7E7
    STA $0805                   ; C7E9
    LDA LCFEA,X                 ; C7EC
    STA $0804                   ; C7EF
    LDA #$02                    ; C7F2
    STA $0806                   ; C7F4
    STA $0807                   ; C7F7
    JSR QueueBoardTiles         ; C7FA
    LDA #$01                    ; C7FD
    STA $0900,X                 ; C7FF
    TXA                         ; C802
    STA $081E                   ; C803
    JSR InvalidateScoresThroughCell; C806
    RTS                         ; C809
InvalidateScoresThroughCell:
; zeroes the cached scores $0C00 along the row, column and both diagonals through the last stone $081E
    LDA $081E                   ; C80A
    AND #$F0                    ; C80D
    STA $B5                     ; C80F
    LDX #$00                    ; C811
LC813:
    TXA                         ; C813
    CLC                         ; C814
    ADC $B5                     ; C815
    TAY                         ; C817
    LDA #$00                    ; C818
    STA $0C00,Y                 ; C81A
    INX                         ; C81D
    TXA                         ; C81E
    CMP #$0F                    ; C81F
    BNE LC813                   ; C821
    LDA $081E                   ; C823
    AND #$0F                    ; C826
    STA $B6                     ; C828
    LDX #$00                    ; C82A
LC82C:
    TXA                         ; C82C
    CLC                         ; C82D
    ADC $B6                     ; C82E
    TAY                         ; C830
    LDA #$00                    ; C831
    STA $0C00,Y                 ; C833
    TXA                         ; C836
    CLC                         ; C837
    ADC #$10                    ; C838
    CMP #$F0                    ; C83A
    BEQ LC842                   ; C83C
    TAX                         ; C83E
    JMP LC82C                   ; C83F
LC842:
    LDA $081E                   ; C842
    TAX                         ; C845
LC846:
    LDA #$00                    ; C846
    STA $0C00,X                 ; C848
    TXA                         ; C84B
    SEC                         ; C84C
    SBC #$11                    ; C84D
    TAX                         ; C84F
    AND #$0F                    ; C850
    CMP #$0F                    ; C852
    BEQ LC85F                   ; C854
    AND #$F0                    ; C856
    CMP #$F0                    ; C858
    BEQ LC85F                   ; C85A
    JMP LC846                   ; C85C
LC85F:
    LDA $081E                   ; C85F
    TAX                         ; C862
LC863:
    LDA #$00                    ; C863
    STA $0C00,X                 ; C865
    TXA                         ; C868
    CLC                         ; C869
    ADC #$11                    ; C86A
    TAX                         ; C86C
    AND #$0F                    ; C86D
    CMP #$0F                    ; C86F
    BEQ LC87C                   ; C871
    AND #$F0                    ; C873
    CMP #$F0                    ; C875
    BEQ LC87C                   ; C877
    JMP LC863                   ; C879
LC87C:
    LDA $081E                   ; C87C
    TAX                         ; C87F
LC880:
    LDA #$00                    ; C880
    STA $0C00,X                 ; C882
    TXA                         ; C885
    CLC                         ; C886
    ADC #$0F                    ; C887
    TAX                         ; C889
    AND #$0F                    ; C88A
    CMP #$0F                    ; C88C
    BEQ LC899                   ; C88E
    AND #$F0                    ; C890
    CMP #$F0                    ; C892
    BEQ LC899                   ; C894
    JMP LC880                   ; C896
LC899:
    LDA $081E                   ; C899
    TAX                         ; C89C
LC89D:
    LDA #$00                    ; C89D
    STA $0C00,X                 ; C89F
    TXA                         ; C8A2
    SEC                         ; C8A3
    SBC #$0F                    ; C8A4
    TAX                         ; C8A6
    AND #$0F                    ; C8A7
    CMP #$0F                    ; C8A9
    BEQ LC8B6                   ; C8AB
    AND #$F0                    ; C8AD
    CMP #$F0                    ; C8AF
    BEQ LC8B6                   ; C8B1
    JMP LC89D                   ; C8B3
LC8B6:
    RTS                         ; C8B6
BreakTieByCentreDistance:
; compares the centre distance of cell X and of cell $0818 (GetCentreDistance); keeps $0818 unless X is nearer
    TXA                         ; C8B7
    STA $BB                     ; C8B8
    JSR GetCentreDistance       ; C8BA
    LDA $B9                     ; C8BD
    STA $B7                     ; C8BF
    LDA $0818                   ; C8C1
    JSR GetCentreDistance       ; C8C4
    LDA $B9                     ; C8C7
    STA $B8                     ; C8C9
    LDA $B7                     ; C8CB
    CMP $B8                     ; C8CD
    BCS LC8D7                   ; C8CF
    TXA                         ; C8D1
    STA $B5                     ; C8D2
    JMP LC8DC                   ; C8D4
LC8D7:
    LDA $0818                   ; C8D7
    STA $B5                     ; C8DA
LC8DC:
    RTS                         ; C8DC
CheckFiveInRow:
; collects the run through cell X in four directions; on five: sound $15, adds the round to the win or lose count, blinks the five stones 16 times
    JSR CollectRunHorizontal    ; C8DD
    LDA EVTXPosiL               ; C8E0
    BNE LC900                   ; C8E3
    JSR CollectRunVertical      ; C8E5
    LDA EVTXPosiL               ; C8E8
    BNE LC900                   ; C8EB
    JSR CollectRunDiagonal      ; C8ED
    LDA EVTXPosiL               ; C8F0
    BNE LC900                   ; C8F3
    JSR CollectRunAntiDiagonal  ; C8F5
    LDA EVTXPosiL               ; C8F8
    BNE LC900                   ; C8FB
    JMP LC96F                   ; C8FD
LC900:
    LDA #$15                    ; C900
    STA $05CD                   ; C902
    JSR EndFrame                ; C905
    LDA $0860                   ; C908
    TAY                         ; C90B
    LDA $0900,Y                 ; C90C
    CMP #$01                    ; C90F
    BEQ LC916                   ; C911
    JMP LC91C                   ; C913
LC916:
    INC $0881                   ; C916
    JMP LC91F                   ; C919
LC91C:
    INC $0880                   ; C91C
LC91F:
    JSR DrawRoundResultBanner   ; C91F
    JSR DrawCounters            ; C922
    JSR DrawTimeCounter         ; C925
    LDX #$00                    ; C928
LC92A:
    JSR DrawRunStone            ; C92A
    INX                         ; C92D
    TXA                         ; C92E
    CMP #$05                    ; C92F
    BNE LC92A                   ; C931
    LDA #$00                    ; C933
    STA $0871                   ; C935
LC938:
    INC $0871                   ; C938
    JSR EndFrame                ; C93B
    LDA $0871                   ; C93E
    CMP #$10                    ; C941
    BNE LC938                   ; C943
    LDX #$00                    ; C945
LC947:
    JSR EraseRunStone           ; C947
    INX                         ; C94A
    TXA                         ; C94B
    CMP #$05                    ; C94C
    BNE LC947                   ; C94E
    LDA #$00                    ; C950
    STA $0871                   ; C952
LC955:
    INC $0871                   ; C955
    JSR EndFrame                ; C958
    LDA $0871                   ; C95B
    CMP #$10                    ; C95E
    BNE LC955                   ; C960
    INC $0872                   ; C962
    LDA $0872                   ; C965
    CMP #$10                    ; C968
    BEQ LC96F                   ; C96A
    JMP LC91F                   ; C96C
LC96F:
    RTS                         ; C96F
CollectRunHorizontal:
; cells of the same colour left and right of X into $0830+; $0870 = 1 and the cells to $0860 when there are five
    TXA                         ; C970
    STA $0830                   ; C971
    LDA #$01                    ; C974
    TAY                         ; C976
    TXA                         ; C977
    PHA                         ; C978
    LDA $0900,X                 ; C979
    STA $B5                     ; C97C
LC97E:
    INX                         ; C97E
    LDA $0900,X                 ; C97F
    CMP $B5                     ; C982
    BNE LC98E                   ; C984
    TXA                         ; C986
    STA $0830,Y                 ; C987
    INY                         ; C98A
    JMP LC97E                   ; C98B
LC98E:
    PLA                         ; C98E
    TAX                         ; C98F
    PHA                         ; C990
LC991:
    DEX                         ; C991
    LDA $0900,X                 ; C992
    CMP $B5                     ; C995
    BNE LC9A1                   ; C997
    TXA                         ; C999
    STA $0830,Y                 ; C99A
    INY                         ; C99D
    JMP LC991                   ; C99E
LC9A1:
    LDA $0834                   ; C9A1
    BEQ LC9BC                   ; C9A4
    LDY #$00                    ; C9A6
LC9A8:
    LDA $0830,Y                 ; C9A8
    STA $0860,Y                 ; C9AB
    INY                         ; C9AE
    TYA                         ; C9AF
    CMP #$05                    ; C9B0
    BNE LC9A8                   ; C9B2
    LDA #$01                    ; C9B4
    STA EVTXPosiL               ; C9B6
    JMP LC9C1                   ; C9B9
LC9BC:
    LDA #$00                    ; C9BC
    STA EVTXPosiL               ; C9BE
LC9C1:
    PLA                         ; C9C1
    TAX                         ; C9C2
    RTS                         ; C9C3
CollectRunVertical:
; the same in steps of 16, list at $0820
    TXA                         ; C9C4
    STA $0820                   ; C9C5
    LDA #$01                    ; C9C8
    TAY                         ; C9CA
    TXA                         ; C9CB
    PHA                         ; C9CC
    LDA $0900,X                 ; C9CD
    STA $B5                     ; C9D0
LC9D2:
    TXA                         ; C9D2
    CLC                         ; C9D3
    ADC #$10                    ; C9D4
    TAX                         ; C9D6
    LDA $0900,X                 ; C9D7
    CMP $B5                     ; C9DA
    BNE LC9E6                   ; C9DC
    TXA                         ; C9DE
    STA $0820,Y                 ; C9DF
    INY                         ; C9E2
    JMP LC9D2                   ; C9E3
LC9E6:
    PLA                         ; C9E6
    TAX                         ; C9E7
    PHA                         ; C9E8
LC9E9:
    TXA                         ; C9E9
    SEC                         ; C9EA
    SBC #$10                    ; C9EB
    TAX                         ; C9ED
    LDA $0900,X                 ; C9EE
    CMP $B5                     ; C9F1
    BNE LC9FD                   ; C9F3
    TXA                         ; C9F5
    STA $0820,Y                 ; C9F6
    INY                         ; C9F9
    JMP LC9E9                   ; C9FA
LC9FD:
    LDA $0824                   ; C9FD
    BEQ LCA18                   ; CA00
    LDY #$00                    ; CA02
LCA04:
    LDA $0820,Y                 ; CA04
    STA $0860,Y                 ; CA07
    INY                         ; CA0A
    TYA                         ; CA0B
    CMP #$05                    ; CA0C
    BNE LCA04                   ; CA0E
    LDA #$01                    ; CA10
    STA EVTXPosiL               ; CA12
    JMP LCA1D                   ; CA15
LCA18:
    LDA #$00                    ; CA18
    STA EVTXPosiL               ; CA1A
LCA1D:
    PLA                         ; CA1D
    TAX                         ; CA1E
    RTS                         ; CA1F
CollectRunDiagonal:
; the same in steps of 17, list at $0840
    TXA                         ; CA20
    STA EVTYPosiL               ; CA21
    LDA #$01                    ; CA24
    TAY                         ; CA26
    TXA                         ; CA27
    PHA                         ; CA28
    LDA $0900,X                 ; CA29
    STA $B5                     ; CA2C
LCA2E:
    TXA                         ; CA2E
    CLC                         ; CA2F
    ADC #$11                    ; CA30
    TAX                         ; CA32
    LDA $0900,X                 ; CA33
    CMP $B5                     ; CA36
    BNE LCA42                   ; CA38
    TXA                         ; CA3A
    STA EVTYPosiL,Y             ; CA3B
    INY                         ; CA3E
    JMP LCA2E                   ; CA3F
LCA42:
    PLA                         ; CA42
    TAX                         ; CA43
    PHA                         ; CA44
LCA45:
    TXA                         ; CA45
    SEC                         ; CA46
    SBC #$11                    ; CA47
    TAX                         ; CA49
    LDA $0900,X                 ; CA4A
    CMP $B5                     ; CA4D
    BNE LCA59                   ; CA4F
    TXA                         ; CA51
    STA EVTYPosiL,Y             ; CA52
    INY                         ; CA55
    JMP LCA45                   ; CA56
LCA59:
    LDA $0844                   ; CA59
    BEQ LCA74                   ; CA5C
    LDY #$00                    ; CA5E
LCA60:
    LDA EVTYPosiL,Y             ; CA60
    STA $0860,Y                 ; CA63
    INY                         ; CA66
    TYA                         ; CA67
    CMP #$05                    ; CA68
    BNE LCA60                   ; CA6A
    LDA #$01                    ; CA6C
    STA EVTXPosiL               ; CA6E
    JMP LCA79                   ; CA71
LCA74:
    LDA #$00                    ; CA74
    STA EVTXPosiL               ; CA76
LCA79:
    PLA                         ; CA79
    TAX                         ; CA7A
    RTS                         ; CA7B
CollectRunAntiDiagonal:
; the same in steps of 15, list at $0850
    TXA                         ; CA7C
    STA $0850                   ; CA7D
    LDA #$01                    ; CA80
    TAY                         ; CA82
    TXA                         ; CA83
    PHA                         ; CA84
    LDA $0900,X                 ; CA85
    STA $B5                     ; CA88
LCA8A:
    TXA                         ; CA8A
    CLC                         ; CA8B
    ADC #$0F                    ; CA8C
    TAX                         ; CA8E
    LDA $0900,X                 ; CA8F
    CMP $B5                     ; CA92
    BNE LCA9E                   ; CA94
    TXA                         ; CA96
    STA $0850,Y                 ; CA97
    INY                         ; CA9A
    JMP LCA8A                   ; CA9B
LCA9E:
    PLA                         ; CA9E
    TAX                         ; CA9F
    PHA                         ; CAA0
LCAA1:
    TXA                         ; CAA1
    SEC                         ; CAA2
    SBC #$0F                    ; CAA3
    TAX                         ; CAA5
    LDA $0900,X                 ; CAA6
    CMP $B5                     ; CAA9
    BNE LCAB5                   ; CAAB
    TXA                         ; CAAD
    STA $0850,Y                 ; CAAE
    INY                         ; CAB1
    JMP LCAA1                   ; CAB2
LCAB5:
    LDA $0854                   ; CAB5
    BEQ LCAD0                   ; CAB8
    LDY #$00                    ; CABA
LCABC:
    LDA $0850,Y                 ; CABC
    STA $0860,Y                 ; CABF
    INY                         ; CAC2
    TYA                         ; CAC3
    CMP #$05                    ; CAC4
    BNE LCABC                   ; CAC6
    LDA #$01                    ; CAC8
    STA EVTXPosiL               ; CACA
    JMP LCAD5                   ; CACD
LCAD0:
    LDA #$00                    ; CAD0
    STA EVTXPosiL               ; CAD2
LCAD5:
    PLA                         ; CAD5
    TAX                         ; CAD6
    RTS                         ; CAD7
DrawRunStone:
; queues the stone tiles for cell $0860,X of the winning run
    LDA $0860,X                 ; CAD8
    TAY                         ; CADB
    LDA LCE0A,Y                 ; CADC
    STA $0802                   ; CADF
    LDA LCEFA,Y                 ; CAE2
    STA $0803                   ; CAE5
    LDA #$04                    ; CAE8
    STA $0805                   ; CAEA
    LDA $0900,Y                 ; CAED
    CMP #$01                    ; CAF0
    BEQ LCAFA                   ; CAF2
    LDA LD0CA,Y                 ; CAF4
    JMP LCAFD                   ; CAF7
LCAFA:
    LDA LCFEA,Y                 ; CAFA
LCAFD:
    STA $0804                   ; CAFD
    LDA #$02                    ; CB00
    STA $0806                   ; CB02
    STA $0807                   ; CB05
    JSR QueueBoardTiles         ; CB08
    RTS                         ; CB0B
EraseRunStone:
; queues the empty-board tiles for cell $0860,X (source and target offsets equal)
    LDA $0860,X                 ; CB0C
    TAY                         ; CB0F
    LDA LCE0A,Y                 ; CB10
    STA $0802                   ; CB13
    STA $0804                   ; CB16
    LDA LCEFA,Y                 ; CB19
    STA $0803                   ; CB1C
    STA $0805                   ; CB1F
    LDA #$02                    ; CB22
    STA $0806                   ; CB24
    STA $0807                   ; CB27
    JSR QueueBoardTiles         ; CB2A
    RTS                         ; CB2D
UpdateMoveTimer:
; draws TIME ($0874/$0875) and counts it down every 30 frames; at 0 the round is lost ($0881 + 1, LOSE banner, $0870 set)
    LDA $0874                   ; CB2E
    CLC                         ; CB31
    ADC $0875                   ; CB32
    BNE LCB3A                   ; CB35
    JMP LCBCA                   ; CB37
LCB3A:
    LDA $0874                   ; CB3A
    TAX                         ; CB3D
    LDA LD1C2,X                 ; CB3E
    LDX #$E0                    ; CB41
    LDY #$74                    ; CB43
    JSR DrawSpriteAt            ; CB45
    LDA $0875                   ; CB48
    TAX                         ; CB4B
    LDA LD1C2,X                 ; CB4C
    LDX #$E8                    ; CB4F
    LDY #$74                    ; CB51
    JSR DrawSpriteAt            ; CB53
    DEC $0876                   ; CB56
    LDA $0876                   ; CB59
    BNE LCBCA                   ; CB5C
    LDA #$1E                    ; CB5E
    STA $0876                   ; CB60
    DEC $0875                   ; CB63
    LDA $0875                   ; CB66
    CMP #$06                    ; CB69
    BCS LCB7C                   ; CB6B
    LDA $0874                   ; CB6D
    BNE LCB7C                   ; CB70
    LDA #$13                    ; CB72
    STA $05CD                   ; CB74
    LDA #$05                    ; CB77
    STA $088C                   ; CB79
LCB7C:
    LDA $0875                   ; CB7C
    CMP #$FF                    ; CB7F
    BNE LCB8B                   ; CB81
    DEC $0874                   ; CB83
    LDA #$09                    ; CB86
    STA $0875                   ; CB88
LCB8B:
    LDA $0874                   ; CB8B
    CLC                         ; CB8E
    ADC $0875                   ; CB8F
    BNE LCBCA                   ; CB92
    LDA #$15                    ; CB94
    STA $05CD                   ; CB96
    INC $0881                   ; CB99
    JSR JmpClrACTFun            ; CB9C
    LDA #$05                    ; CB9F
    STA Addr8000Bank            ; CBA1
    JSR MapRom8000              ; CBA3
    JSR DrawCounters            ; CBA6
    JSR DrawTimeCounter         ; CBA9
    LDA #$14                    ; CBAC
    LDX #$60                    ; CBAE
    LDY #$80                    ; CBB0
    JSR DrawSpriteAt            ; CBB2
    LDA #$80                    ; CBB5
    STA EVTXPosiL               ; CBB7
LCBBA:
    DEC EVTXPosiL               ; CBBA
    LDA EVTXPosiL               ; CBBD
    CMP #$01                    ; CBC0
    BEQ LCBCA                   ; CBC2
    JSR EndFrame                ; CBC4
    JMP LCBBA                   ; CBC7
LCBCA:
    RTS                         ; CBCA
GetCentreDistance:
; |row-7| + |column-6| of cell $BB into $B9
    LDA $BB                     ; CBCB
    AND #$0F                    ; CBCD
    STA $B5                     ; CBCF
    LDA $BB                     ; CBD1
    AND #$F0                    ; CBD3
    LSR A                       ; CBD5
    LSR A                       ; CBD6
    LSR A                       ; CBD7
    LSR A                       ; CBD8
    STA $B6                     ; CBD9
    LDA $B6                     ; CBDB
    CMP #$07                    ; CBDD
    BCC LCBE7                   ; CBDF
    SEC                         ; CBE1
    SBC #$07                    ; CBE2
    JMP LCBEC                   ; CBE4
LCBE7:
    LDA #$07                    ; CBE7
    SEC                         ; CBE9
    SBC $B6                     ; CBEA
LCBEC:
    STA $BA                     ; CBEC
    LDA $B5                     ; CBEE
    CMP #$06                    ; CBF0
    BCC LCBFA                   ; CBF2
    SEC                         ; CBF4
    SBC #$06                    ; CBF5
    JMP LCBFF                   ; CBF7
LCBFA:
    LDA #$06                    ; CBFA
    SEC                         ; CBFC
    SBC $B5                     ; CBFD
LCBFF:
    CLC                         ; CBFF
    ADC $BA                     ; CC00
    STA $B9                     ; CC02
    RTS                         ; CC04
DrawCounters:
; DrawWinCount, DrawLoseCount, DrawDrawCount, DrawRoundCount
    LDA #$05                    ; CC05
    STA Addr8000Bank            ; CC07
    JSR MapRom8000              ; CC09
    JSR DrawWinCount            ; CC0C
    JSR DrawLoseCount           ; CC0F
    JSR DrawDrawCount           ; CC12
    JSR DrawRoundCount          ; CC15
    RTS                         ; CC18
DrawWinCount:
; two digit sprites for $0880 at Y $A4
    LDA #$00                    ; CC19
    STA $B5                     ; CC1B
    STA $B6                     ; CC1D
    LDA $0880                   ; CC1F
LCC22:
    CMP #$0A                    ; CC22
    BCC LCC2E                   ; CC24
    SEC                         ; CC26
    SBC #$0A                    ; CC27
    INC $B6                     ; CC29
    JMP LCC22                   ; CC2B
LCC2E:
    STA $B5                     ; CC2E
    LDA $B6                     ; CC30
    TAX                         ; CC32
    LDA LD1C2,X                 ; CC33
    LDX #$E0                    ; CC36
    LDY #$A4                    ; CC38
    JSR DrawSpriteAt            ; CC3A
    LDA $B5                     ; CC3D
    TAX                         ; CC3F
    LDA LD1C2,X                 ; CC40
    LDX #$E8                    ; CC43
    LDY #$A4                    ; CC45
    JSR DrawSpriteAt            ; CC47
    RTS                         ; CC4A
DrawLoseCount:
; two digit sprites for $0881 at Y $BC
    LDA #$00                    ; CC4B
    STA $B5                     ; CC4D
    STA $B6                     ; CC4F
    LDA $0881                   ; CC51
LCC54:
    CMP #$0A                    ; CC54
    BCC LCC60                   ; CC56
    SEC                         ; CC58
    SBC #$0A                    ; CC59
    INC $B6                     ; CC5B
    JMP LCC54                   ; CC5D
LCC60:
    STA $B5                     ; CC60
    LDA $B6                     ; CC62
    TAX                         ; CC64
    LDA LD1C2,X                 ; CC65
    LDX #$E0                    ; CC68
    LDY #$BC                    ; CC6A
    JSR DrawSpriteAt            ; CC6C
    LDA $B5                     ; CC6F
    TAX                         ; CC71
    LDA LD1C2,X                 ; CC72
    LDX #$E8                    ; CC75
    LDY #$BC                    ; CC77
    JSR DrawSpriteAt            ; CC79
    RTS                         ; CC7C
DrawDrawCount:
; two digit sprites for $0882 (DEUCE) at Y $D4
    LDA #$00                    ; CC7D
    STA $B5                     ; CC7F
    STA $B6                     ; CC81
    LDA $0882                   ; CC83
LCC86:
    CMP #$0A                    ; CC86
    BCC LCC92                   ; CC88
    SEC                         ; CC8A
    SBC #$0A                    ; CC8B
    INC $B6                     ; CC8D
    JMP LCC86                   ; CC8F
LCC92:
    STA $B5                     ; CC92
    LDA $B6                     ; CC94
    TAX                         ; CC96
    LDA LD1C2,X                 ; CC97
    LDX #$E0                    ; CC9A
    LDY #$D4                    ; CC9C
    JSR DrawSpriteAt            ; CC9E
    LDA $B5                     ; CCA1
    TAX                         ; CCA3
    LDA LD1C2,X                 ; CCA4
    LDX #$E8                    ; CCA7
    LDY #$D4                    ; CCA9
    JSR DrawSpriteAt            ; CCAB
    RTS                         ; CCAE
DrawRoundCount:
; two digit sprites for $0883 at Y $8C
    LDA #$00                    ; CCAF
    STA $B5                     ; CCB1
    STA $B6                     ; CCB3
    LDA $0883                   ; CCB5
LCCB8:
    CMP #$0A                    ; CCB8
    BCC LCCC4                   ; CCBA
    SEC                         ; CCBC
    SBC #$0A                    ; CCBD
    INC $B6                     ; CCBF
    JMP LCCB8                   ; CCC1
LCCC4:
    STA $B5                     ; CCC4
    LDA $B6                     ; CCC6
    TAX                         ; CCC8
    LDA LD1C2,X                 ; CCC9
    LDX #$E0                    ; CCCC
    LDY #$8C                    ; CCCE
    JSR DrawSpriteAt            ; CCD0
    LDA $B5                     ; CCD3
    TAX                         ; CCD5
    LDA LD1C2,X                 ; CCD6
    LDX #$E8                    ; CCD9
    LDY #$8C                    ; CCDB
    JSR DrawSpriteAt            ; CCDD
    RTS                         ; CCE0
DrawRoundResultBanner:
; sprite $11 at $60/$80 when the five stones are the computer's (else $12, not seen)
    LDA #$05                    ; CCE1
    STA Addr8000Bank            ; CCE3
    JSR MapRom8000              ; CCE5
    LDA $0860                   ; CCE8
    TAY                         ; CCEB
    LDA $0900,Y                 ; CCEC
    CMP #$01                    ; CCEF
    BEQ LCCF8                   ; CCF1
    LDA #$12                    ; CCF3
    JMP LCCFA                   ; CCF5
LCCF8:
    LDA #$11                    ; CCF8
LCCFA:
    LDX #$60                    ; CCFA
    LDY #$80                    ; CCFC
    JSR DrawSpriteAt            ; CCFE
    RTS                         ; CD01
    .byte $AD,$84,$08,$D0,$0D,$A9,$02,$8D,$88,$08,$A9,$20,$8D,$89,$08,$4C
    .byte $1E,$CD,$A9,$03,$8D,$88,$08,$A9,$40,$8D,$89,$08,$AD,$88,$08,$A2
    .byte $E4,$AC,$89,$08,$20,$96,$E4,$60
DrawDifficultyLabel:
; queues the EASY or HARD tiles ($0884) next to the board
    LDA $0884                   ; CD2A
    BNE LCD3C                   ; CD2D
    LDA #$A6                    ; CD2F
    STA $0804                   ; CD31
    LDA #$5A                    ; CD34
    STA $0802                   ; CD36
    JMP LCD46                   ; CD39
LCD3C:
    LDA #$A0                    ; CD3C
    STA $0804                   ; CD3E
    LDA #$9A                    ; CD41
    STA $0802                   ; CD43
LCD46:
    LDA #$04                    ; CD46
    STA $0805                   ; CD48
    LDA #$00                    ; CD4B
    STA $0803                   ; CD4D
    LDA #$06                    ; CD50
    STA $0806                   ; CD52
    LDA #$04                    ; CD55
    STA $0807                   ; CD57
    JSR QueueBoardTiles         ; CD5A
    RTS                         ; CD5D
DrawTimeCounter:
; two digit sprites for $0874/$0875 at Y $74
    LDA $0874                   ; CD5E
    TAX                         ; CD61
    LDA LD1C2,X                 ; CD62
    LDX #$E0                    ; CD65
    LDY #$74                    ; CD67
    JSR DrawSpriteAt            ; CD69
    LDA $0875                   ; CD6C
    TAX                         ; CD6F
    LDA LD1C2,X                 ; CD70
    LDX #$E8                    ; CD73
    LDY #$74                    ; CD75
    JSR DrawSpriteAt            ; CD77
    RTS                         ; CD7A
CheckDrawnRound:
; after $70 moves ($088D) or with fewer than $30 empty cells the round is drawn ($0882 + 1)
    LDA EVTXPosiL               ; CD7B
    BNE LCDC9                   ; CD7E
    LDA $088D                   ; CD80
    CMP #$70                    ; CD83
    BCS LCDA3                   ; CD85
    LDA #$00                    ; CD87
    STA $088B                   ; CD89
    LDX #$00                    ; CD8C
LCD8E:
    LDA $0900,X                 ; CD8E
    BNE LCD96                   ; CD91
    INC $088B                   ; CD93
LCD96:
    INX                         ; CD96
    TXA                         ; CD97
    CMP #$A9                    ; CD98
    BNE LCD8E                   ; CD9A
    LDA $088B                   ; CD9C
    CMP #$30                    ; CD9F
    BCS LCDC9                   ; CDA1
LCDA3:
    LDA #$15                    ; CDA3
    STA $05CD                   ; CDA5
    INC $0882                   ; CDA8
    LDA #$15                    ; CDAB
    LDX #$60                    ; CDAD
    LDY #$80                    ; CDAF
    JSR DrawSpriteAt            ; CDB1
    LDA #$80                    ; CDB4
    STA EVTXPosiL               ; CDB6
LCDB9:
    DEC EVTXPosiL               ; CDB9
    LDA EVTXPosiL               ; CDBC
    CMP #$01                    ; CDBF
    BEQ LCDC9                   ; CDC1
    JSR EndFrame                ; CDC3
    JMP LCDB9                   ; CDC6
LCDC9:
    RTS                         ; CDC9
QueueBoardTiles:
; QueueScreenBlock with the parameters held in $0802-$0807
    LDA $0804                   ; CDCA
    STA $04                     ; CDCD
    LDA $0805                   ; CDCF
    STA $05                     ; CDD2
    LDA $0802                   ; CDD4
    STA $02                     ; CDD7
    LDA $0803                   ; CDD9
    STA $03                     ; CDDC
    LDA $0806                   ; CDDE
    STA $06                     ; CDE1
    LDA $0807                   ; CDE3
    STA $07                     ; CDE6
    JSR QueueScreenBlock        ; CDE8
    LDA $0804                   ; CDEB
    STA $04                     ; CDEE
    LDA $0805                   ; CDF0
    STA $05                     ; CDF3
    LDA $0802                   ; CDF5
    STA $02                     ; CDF8
    LDA $0803                   ; CDFA
    STA $03                     ; CDFD
    LDA $0806                   ; CDFF
    STA $06                     ; CE02
    LDA $0807                   ; CE04
    STA $07                     ; CE07
    RTS                         ; CE09
LCE0A:
    .byte $00,$02,$04,$06,$08,$0A,$0C,$0E,$10,$12,$14
; data region $2ECE15-$2ECEF9 (table): bank 176: board-square table at $CE0A, 240 bytes (the next table starts $F0 later), indexed by square number (cursor X >> 4) + (cursor Y & $F0) at $C3C9, $C7DB, $CADC, $CB10; value stored to $0802
    .byte $16,$18,$1A,$1C,$00,$40,$42,$44,$46,$48,$4A,$4C,$4E,$50,$52,$54
    .byte $56,$58,$5A,$5C,$00,$80,$82,$84,$86,$88,$8A,$8C,$8E,$90,$92,$94
    .byte $96,$98,$9A,$9C,$00,$C0,$C2,$C4,$C6,$C8,$CA,$CC,$CE,$D0,$D2,$D4
    .byte $D6,$D8,$DA,$DC,$00,$00,$02,$04,$06,$08,$0A,$0C,$0E,$10,$12,$14
    .byte $16,$18,$1A,$1C,$00,$40,$42,$44,$46,$48,$4A,$4C,$4E,$50,$52,$54
    .byte $56,$58,$5A,$5C,$00,$80,$82,$84,$86,$88,$8A,$8C,$8E,$90,$92,$94
    .byte $96,$98,$9A,$9C,$00,$C0,$C2,$C4,$C6,$C8,$CA,$CC,$CE,$D0,$D2,$D4
    .byte $D6,$D8,$DA,$DC,$00,$00,$02,$04,$06,$08,$0A,$0C,$0E,$10,$12,$14
    .byte $16,$18,$1A,$1C,$00,$40,$42,$44,$46,$48,$4A,$4C,$4E,$50,$52,$54
    .byte $56,$58,$5A,$5C,$00,$80,$82,$84,$86,$88,$8A,$8C,$8E,$90,$92,$94
    .byte $96,$98,$9A,$9C,$00,$C0,$C2,$C4,$C6,$C8,$CA,$CC,$CE,$D0,$D2,$D4
    .byte $D6,$D8,$DA,$DC,$00,$00,$02,$04,$06,$08,$0A,$0C,$0E,$10,$12,$14
    .byte $16,$18,$1A,$1C,$00,$40,$42,$44,$46,$48,$4A,$4C,$4E,$50,$52,$54
    .byte $56,$58,$5A,$5C,$00,$80,$82,$84,$86,$88,$8A,$8C,$8E,$90,$92,$94
    .byte $96,$98,$9A,$9C,$00
LCEFA:
; data region $2ECEFA-$2ECFE9 (table): bank 176: board-square table at $CEFA, 240 bytes, same index as $CE0A, read at $C3CF, $C7E1, $CAE2, $CB19; value stored to $0803
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$00
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$00
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$00
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$00
LCFEA:
; data region $2ECFEA-$2ED0C9 (table): bank 176: board-square table at $CFEA, 240 bytes, same index, read at $C7EC and $CAFA (square holding stone 1 in $0900); value stored to $0804
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $0A,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$0C,$00,$00,$00
    .byte $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00
    .byte $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00
    .byte $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00
    .byte $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00
    .byte $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00
    .byte $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00
    .byte $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00
    .byte $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00
    .byte $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00
    .byte $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00
    .byte $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00
    .byte $10,$06,$06,$06,$06,$06,$06,$06,$06,$06,$06,$06,$0E,$00,$00,$00
LD0CA:
; data region $2ED0CA-$2ED1B9 (table): bank 176: board-square table at $D0CA, 240 bytes, same index, read at $C3DA and $CAF4 (other squares); value stored to $0804
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $4A,$42,$42,$42,$42,$42,$42,$42,$42,$42,$42,$42,$4C,$00,$00,$00
    .byte $48,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$44,$00,$00,$00
    .byte $48,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$44,$00,$00,$00
    .byte $48,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$44,$00,$00,$00
    .byte $48,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$44,$00,$00,$00
    .byte $48,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$44,$00,$00,$00
    .byte $48,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$44,$00,$00,$00
    .byte $48,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$44,$00,$00,$00
    .byte $48,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$44,$00,$00,$00
    .byte $48,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$44,$00,$00,$00
    .byte $48,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$44,$00,$00,$00
    .byte $48,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$44,$00,$00,$00
    .byte $50,$46,$46,$46,$46,$46,$46,$46,$46,$46,$46,$46,$4E,$00,$00,$00
    .byte $01,$01,$00,$00,$28,$05,$00,$00,$50,$1C,$00,$00,$80,$38,$00,$00
LD1BA:
    .byte $02,$03,$0C,$28,$A0,$00,$00,$40
LD1C2:
    .incbin "baserom.bin", $2ED1C2, $0E3E   ; 0% read by CPU
