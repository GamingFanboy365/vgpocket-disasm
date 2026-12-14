; Globs -- bank $136, file $26C000-$26DFFF, CPU $C000-$DFFF
; code 4059 bytes, CPU data 785, graphics 0, untouched 3479
.segment "BANK_136"

    .byte $06
LC001:
    .addr LC005                 ; C001
    .addr LC091                 ; C003
LC005:
    .byte $00,$02,$10,$0F,$00,$02,$00,$00,$00,$00
    .addr LC011                 ; C00F
LC011:
    .byte $0E,$00,$0C,$00,$38,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $18,$00,$17,$00,$28,$00,$08,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $13,$00,$23,$00,$20,$00,$3D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $06,$00,$2A,$00,$1A,$00,$16,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC091:
    .byte $01,$02,$20,$0F,$04,$06,$00,$00,$01,$00
    .addr LC09D                 ; C09B
LC09D:
    .byte $0E,$00,$01,$00,$23,$00,$13,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $1C,$00,$11,$00,$21,$00,$30,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $06,$00,$16,$00,$19,$00,$2A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $17,$00,$27,$00
LC101:
    .byte $14
LC102:
    .byte $00,$24,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
RunGame:
; called by MainLoop, never returns: RunTitleScreen then PlayGame, forever
    LDA #$40                    ; C11D
    STA Reg2010_Shadow          ; C11F
    JSR RunTitleScreen          ; C121
    JSR PlayGame                ; C124
    JMP RunGame                 ; C127
    .byte $60
RunTitleScreen:
; stage 0 until A is pressed
    LDA #$00                    ; C12B
    STA $58                     ; C12D
    LDA #$00                    ; C12F
    STA $59                     ; C131
    LDA #$00                    ; C133
    JSR LoadStageNumber         ; C135
    JSR ScreenOn                ; C138
    LDA #$00                    ; C13B
    STA $05CD                   ; C13D
LC140:
    JSR JmpClrACTFun            ; C140
    JSR JmpBiosKeyFun           ; C143
    JSR EndFrame                ; C146
    LDA PadPressed              ; C149
    AND #$80                    ; C14B
    BNE LC152                   ; C14D
    JMP LC140                   ; C14F
LC152:
    JSR ScreenOff               ; C152
    RTS                         ; C155
PlayGame:
; InitGame, stage 1, then per frame: level banner, A toggles pause ($0671), UpdatePlay; after game over ($0673) A returns
    JSR InitGame                ; C156
    LDA #$00                    ; C159
    STA $58                     ; C15B
    LDA #$00                    ; C15D
    STA $59                     ; C15F
    LDA #$01                    ; C161
    JSR LoadStageNumber         ; C163
    LDA #$04                    ; C166
    STA Addr8000Bank            ; C168
    JSR MapRom8000              ; C16A
    LDA #$00                    ; C16D
    STA $00                     ; C16F
    LDA #$00                    ; C171
    STA $01                     ; C173
    LDA #$0C                    ; C175
    STA $B3                     ; C177
    JSR SetSpriteChrBanks       ; C179
    LDA #$65                    ; C17C
    STA $04                     ; C17E
    LDA #$85                    ; C180
    STA $05                     ; C182
    JSR LoadPaletteBlocks       ; C184
    JSR ScreenOn                ; C187
LC18A:
    JSR JmpBiosKeyFun           ; C18A
    JSR DrawGameOver            ; C18D
    LDA $0673                   ; C190
    BNE LC1BB                   ; C193
    LDA PadPressed              ; C195
    AND #$80                    ; C197
    BEQ LC1A6                   ; C199
    INC $0671                   ; C19B
    LDA #$07                    ; C19E
    STA $0690                   ; C1A0
    JMP LC1BB                   ; C1A3
LC1A6:
    LDA $0693                   ; C1A6
    BNE LC1AE                   ; C1A9
    JSR RunLevelEntry           ; C1AB
LC1AE:
    LDA $0671                   ; C1AE
    AND #$01                    ; C1B1
    BNE LC1BB                   ; C1B3
    JSR JmpClrACTFun            ; C1B5
    JSR UpdatePlay              ; C1B8
LC1BB:
    JSR EndFrame                ; C1BB
    LDA $0673                   ; C1BE
    BEQ LC1C9                   ; C1C1
    LDA PadPressed              ; C1C3
    AND #$80                    ; C1C5
    BNE LC1CC                   ; C1C7
LC1C9:
    JMP LC18A                   ; C1C9
LC1CC:
    JSR ScreenOff               ; C1CC
    RTS                         ; C1CF
UpdatePlay:
; match blink while $068B is set; else Left/Right ring rotation (unless $0675), UpdateBall, ring redraws, CheckGameOver
    JSR UpdateMatchBlink        ; C1D0
    LDA $068B                   ; C1D3
    BNE LC1F2                   ; C1D6
    LDA $0675                   ; C1D8
    BNE LC1E0                   ; C1DB
    JSR RotateRingsFromPad      ; C1DD
LC1E0:
    JSR UpdateBall              ; C1E0
    JSR DrawRing0Step           ; C1E3
    JSR DrawRing1Step           ; C1E6
    JSR DrawRing2Step           ; C1E9
    JSR DrawRing3Step           ; C1EC
    JSR CheckGameOver           ; C1EF
LC1F2:
    RTS                         ; C1F2
CheckGameOver:
; game over ($0673 = 1) when a ball sits in one of the outer cells $0922, $0912, $091D, $092D, $0992, $099D, $09A2, $09AD
    LDA $0912                   ; C1F3
    BEQ LC1FD                   ; C1F6
    LDA #$01                    ; C1F8
    STA $0673                   ; C1FA
LC1FD:
    LDA $0922                   ; C1FD
    BEQ LC207                   ; C200
    LDA #$01                    ; C202
    STA $0673                   ; C204
LC207:
    LDA $091D                   ; C207
    BEQ LC211                   ; C20A
    LDA #$01                    ; C20C
    STA $0673                   ; C20E
LC211:
    LDA $092D                   ; C211
    BEQ LC21B                   ; C214
    LDA #$01                    ; C216
    STA $0673                   ; C218
LC21B:
    LDA $09A2                   ; C21B
LC21E:
    BEQ LC225                   ; C21E
    LDA #$01                    ; C220
    STA $0673                   ; C222
LC225:
    LDA $0992                   ; C225
    BEQ LC22F                   ; C228
    LDA #$01                    ; C22A
    STA $0673                   ; C22C
LC22F:
    LDA $09AD                   ; C22F
    BEQ LC239                   ; C232
    LDA #$01                    ; C234
    STA $0673                   ; C236
LC239:
    LDA $099D                   ; C239
    BEQ LC243                   ; C23C
    LDA #$01                    ; C23E
    STA $0673                   ; C240
LC243:
    RTS                         ; C243
DrawGameOver:
; sprite $22 at $80/$60 while $0673 is set
    LDA $0673                   ; C244
    BEQ LC259                   ; C247
    LDA #$04                    ; C249
    STA Addr8000Bank            ; C24B
    JSR MapRom8000              ; C24D
    LDA #$22                    ; C250
    LDX #$80                    ; C252
    LDY #$60                    ; C254
    JSR DrawSpriteAt            ; C256
LC259:
    RTS                         ; C259
InitGame:
; clears the cell grid $0900, the rings $0B00 and the redraw flags $0700; ball start positions $0630-$0637 in the four corners, speeds $0650-$065F
    LDA #$00                    ; C25A
    STA $0693                   ; C25C
    LDA #$01                    ; C25F
    STA $0691                   ; C261
    LDA #$00                    ; C264
    STA $0690                   ; C266
    LDA #$00                    ; C269
    STA $068B                   ; C26B
    LDA #$01                    ; C26E
    STA $0686                   ; C270
    LDA #$01                    ; C273
    STA $0687                   ; C275
    LDA #$01                    ; C278
    STA $0688                   ; C27A
    LDA #$00                    ; C27D
    STA $0673                   ; C27F
    LDA #$00                    ; C282
    STA $0671                   ; C284
    LDA #$00                    ; C287
    STA $0675                   ; C289
    LDA #$00                    ; C28C
    STA $0627                   ; C28E
    LDA #$00                    ; C291
    STA $0629                   ; C293
    LDA #$00                    ; C296
    STA $0617                   ; C298
    LDA #$00                    ; C29B
    STA $0610                   ; C29D
    LDA #$01                    ; C2A0
    STA $06C0                   ; C2A2
    LDA #$00                    ; C2A5
    STA $0667                   ; C2A7
    LDA #$E1                    ; C2AA
    STA $0650                   ; C2AC
    LDA #$AF                    ; C2AF
    STA $0652                   ; C2B1
    LDA #$E1                    ; C2B4
    STA $0654                   ; C2B6
    LDA #$AF                    ; C2B9
    STA $0656                   ; C2BB
    LDA #$E1                    ; C2BE
    STA $0658                   ; C2C0
    LDA #$AF                    ; C2C3
    STA $065A                   ; C2C5
    LDA #$E1                    ; C2C8
    STA $065C                   ; C2CA
    LDA #$AF                    ; C2CD
    STA $065E                   ; C2CF
    LDA #$28                    ; C2D2
    STA $0630                   ; C2D4
    LDA #$38                    ; C2D7
    STA $0631                   ; C2D9
    LDA #$28                    ; C2DC
    STA $0632                   ; C2DE
    LDA #$B8                    ; C2E1
    STA $0633                   ; C2E3
    LDA #$D8                    ; C2E6
    STA $0634                   ; C2E8
    LDA #$B8                    ; C2EB
    STA $0635                   ; C2ED
    LDA #$D8                    ; C2F0
    STA $0636                   ; C2F2
    LDA #$38                    ; C2F5
    STA $0637                   ; C2F7
    LDA #$01                    ; C2FA
    STA $0624                   ; C2FC
    LDA #$00                    ; C2FF
    STA $0605                   ; C301
    LDA #$00                    ; C304
    STA $0606                   ; C306
    LDA #$00                    ; C309
    STA $0607                   ; C30B
    LDA #$00                    ; C30E
    STA $0608                   ; C310
    LDA #$00                    ; C313
    STA $0609                   ; C315
    LDA #$00                    ; C318
    STA $060A                   ; C31A
    LDA #$00                    ; C31D
    STA $060B                   ; C31F
    LDA #$00                    ; C322
    STA $060C                   ; C324
    LDA #$00                    ; C327
    STA $060D                   ; C329
    LDA #$00                    ; C32C
    STA $060E                   ; C32E
    LDY #$00                    ; C331
LC333:
    LDA #$00                    ; C333
    STA $0B00,Y                 ; C335
    INY                         ; C338
    CPY #$FF                    ; C339
    BCC LC333                   ; C33B
    LDY #$00                    ; C33D
LC33F:
    LDA #$00                    ; C33F
    STA $0900,Y                 ; C341
    INY                         ; C344
    CPY #$F0                    ; C345
    BCC LC33F                   ; C347
    LDY #$00                    ; C349
LC34B:
    LDA #$00                    ; C34B
    STA $0700,Y                 ; C34D
    INY                         ; C350
    CPY #$50                    ; C351
    BCC LC34B                   ; C353
    RTS                         ; C355
UpdateBall:
; SpawnBall when $0624 asks for a new ball, else MoveBall
    LDA $0624                   ; C356
    BEQ LC361                   ; C359
    JSR SpawnBall               ; C35B
    JMP LC364                   ; C35E
LC361:
    JSR MoveBall                ; C361
LC364:
    RTS                         ; C364
SpawnBall:
; random entry below $0692 of the 4-byte table at $D143: the ball colour for each corner into $0620-$0623
    JSR RandomNext              ; C365
    LDA RandomSeed              ; C368
    CLC                         ; C36A
    ADC FrameCounter            ; C36B
    STA $0676                   ; C36D
    LDA $0676                   ; C370
    CMP $0692                   ; C373
    BCS SpawnBall               ; C376
    LDA $0676                   ; C378
    ASL A                       ; C37B
    ASL A                       ; C37C
    STA $0625                   ; C37D
    LDY $0625                   ; C380
    LDA LD143,Y                 ; C383
    STA $0620                   ; C386
    INY                         ; C389
    LDA LD143,Y                 ; C38A
    STA $0621                   ; C38D
    INY                         ; C390
    LDA LD143,Y                 ; C391
    STA $0622                   ; C394
    INY                         ; C397
    LDA LD143,Y                 ; C398
    STA $0623                   ; C39B
    LDA #$00                    ; C39E
    STA $0624                   ; C3A0
    LDA $5500                   ; C3A3
    RTS                         ; C3A6
MoveBall:
; moves the ball of the first corner whose colour ($0620-$0623) is not 0
    LDA $0620                   ; C3A7
    BEQ LC3B2                   ; C3AA
    JSR MoveBallTopLeft         ; C3AC
    JMP LC3D3                   ; C3AF
LC3B2:
    LDA $0621                   ; C3B2
    BEQ LC3BD                   ; C3B5
    JSR MoveBallBottomLeft      ; C3B7
    JMP LC3D3                   ; C3BA
LC3BD:
    LDA $0622                   ; C3BD
    BEQ LC3C8                   ; C3C0
    JSR MoveBallBottomRight     ; C3C2
    JMP LC3D3                   ; C3C5
LC3C8:
    LDA $0623                   ; C3C8
    BEQ LC3D3                   ; C3CB
    JSR MoveBallTopRight        ; C3CD
    JMP LC3D3                   ; C3D0
LC3D3:
    RTS                         ; C3D3
MoveBallTopLeft:
; StepBallTopLeft; when the ball is done ($0610) resets it to $28/$38 and asks for a new one
    JSR StepBallTopLeft         ; C3D4
    LDA $0610                   ; C3D7
    BEQ LC3F5                   ; C3DA
    LDA #$00                    ; C3DC
    STA $0610                   ; C3DE
    LDA #$01                    ; C3E1
    STA $0624                   ; C3E3
    LDA #$00                    ; C3E6
    STA $0620                   ; C3E8
    LDA #$28                    ; C3EB
    STA $0630                   ; C3ED
    LDA #$38                    ; C3F0
    STA $0631                   ; C3F2
LC3F5:
    RTS                         ; C3F5
MoveBallBottomLeft:
; StepBallBottomLeft; when done resets it to $28/$B8
    JSR StepBallBottomLeft      ; C3F6
    LDA $0610                   ; C3F9
    BEQ LC412                   ; C3FC
    LDA #$01                    ; C3FE
    STA $0624                   ; C400
    LDA #$00                    ; C403
    STA $0621                   ; C405
    LDA #$28                    ; C408
    STA $0632                   ; C40A
    LDA #$B8                    ; C40D
    STA $0633                   ; C40F
LC412:
    RTS                         ; C412
MoveBallBottomRight:
; StepBallBottomRight; when done resets it to $D8/$B8
    JSR StepBallBottomRight     ; C413
    LDA $0610                   ; C416
    BEQ LC42F                   ; C419
    LDA #$01                    ; C41B
    STA $0624                   ; C41D
    LDA #$00                    ; C420
    STA $0622                   ; C422
    LDA #$D8                    ; C425
    STA $0634                   ; C427
    LDA #$B8                    ; C42A
    STA $0635                   ; C42C
LC42F:
    RTS                         ; C42F
MoveBallTopRight:
; StepBallTopRight; when done resets it to $D8/$38
    JSR StepBallTopRight        ; C430
    LDA $0610                   ; C433
    BEQ LC44C                   ; C436
    LDA #$01                    ; C438
    STA $0624                   ; C43A
    LDA #$00                    ; C43D
    STA $0623                   ; C43F
    LDA #$D8                    ; C442
    STA $0636                   ; C444
    LDA #$38                    ; C447
    STA $0637                   ; C449
LC44C:
    RTS                         ; C44C
DrawBall:
; DrawSpriteAt with sprite $0600 at $0601/$0603
    LDA #$04                    ; C44D
    STA Addr8000Bank            ; C44F
    JSR MapRom8000              ; C451
    LDA $0600                   ; C454
    LDX $0601                   ; C457
    LDY $0603                   ; C45A
    JSR DrawSpriteAt            ; C45D
    RTS                         ; C460
StepBallTopLeft:
; sprite = (colour-1)*4; at X $74 SettleBallInnerTopLeft; else tests the cluster and moves X+ and Y+ by the 8.8 speeds
    LDA $0620                   ; C461
    STA $0666                   ; C464
    DEC $0666                   ; C467
    LDA $0666                   ; C46A
    ASL A                       ; C46D
    ASL A                       ; C46E
    STA $0666                   ; C46F
    LDA #$00                    ; C472
    CLC                         ; C474
    ADC $0666                   ; C475
    STA $0600                   ; C478
    LDA $0630                   ; C47B
    STA $0601                   ; C47E
    LDA $0631                   ; C481
    STA $0603                   ; C484
    LDA $0601                   ; C487
    CMP #$74                    ; C48A
    BCC LC499                   ; C48C
    LDA #$01                    ; C48E
    STA $0610                   ; C490
    JSR SettleBallInnerTopLeft  ; C493
    JMP LC4E1                   ; C496
LC499:
    LDA $0620                   ; C499
    STA $0618                   ; C49C
    JSR SetNoCollideFlag        ; C49F
    LDA $0675                   ; C4A2
    BNE LC4AF                   ; C4A5
    JSR CheckBallInArena        ; C4A7
    LDA $0610                   ; C4AA
    BNE LC4E1                   ; C4AD
LC4AF:
    LDA $0640                   ; C4AF
    CLC                         ; C4B2
    ADC $0650                   ; C4B3
    STA $0640                   ; C4B6
    LDA $0630                   ; C4B9
    ADC $0667                   ; C4BC
    STA $0630                   ; C4BF
    LDA $0643                   ; C4C2
    CLC                         ; C4C5
    ADC $0653                   ; C4C6
    STA $0643                   ; C4C9
    LDA $0642                   ; C4CC
    ADC $0652                   ; C4CF
    STA $0642                   ; C4D2
    LDA $0631                   ; C4D5
    ADC $0667                   ; C4D8
    STA $0631                   ; C4DB
    JSR DrawBall                ; C4DE
LC4E1:
    RTS                         ; C4E1
StepBallBottomLeft:
; the same moving X+ and Y-; settles with SettleBallInnerBottomLeft
    LDA $0621                   ; C4E2
    STA $0666                   ; C4E5
    DEC $0666                   ; C4E8
    LDA $0666                   ; C4EB
    ASL A                       ; C4EE
    ASL A                       ; C4EF
    STA $0666                   ; C4F0
    LDA #$00                    ; C4F3
    CLC                         ; C4F5
    ADC $0666                   ; C4F6
    STA $0600                   ; C4F9
    LDA $0632                   ; C4FC
    STA $0601                   ; C4FF
    LDA $0633                   ; C502
    STA $0603                   ; C505
    LDA $0601                   ; C508
    CMP #$74                    ; C50B
    BCC LC51A                   ; C50D
    LDA #$01                    ; C50F
    STA $0610                   ; C511
    JSR SettleBallInnerBottomLeft; C514
    JMP LC562                   ; C517
LC51A:
    LDA $0621                   ; C51A
    STA $0618                   ; C51D
    JSR SetNoCollideFlag        ; C520
    LDA $0675                   ; C523
    BNE LC530                   ; C526
    JSR CheckBallInArena        ; C528
    LDA $0610                   ; C52B
    BNE LC562                   ; C52E
LC530:
    LDA $0644                   ; C530
    CLC                         ; C533
    ADC $0654                   ; C534
    STA $0644                   ; C537
    LDA $0632                   ; C53A
    ADC $0667                   ; C53D
    STA $0632                   ; C540
    LDA $0647                   ; C543
    SEC                         ; C546
    SBC $0657                   ; C547
    STA $0647                   ; C54A
    LDA $0646                   ; C54D
    SBC $0656                   ; C550
    STA $0646                   ; C553
    LDA $0633                   ; C556
    SBC $0667                   ; C559
    STA $0633                   ; C55C
    JSR DrawBall                ; C55F
LC562:
    RTS                         ; C562
StepBallBottomRight:
; the same moving X- and Y- from the right; settles below X $8C with SettleBallInnerBottomRight
    LDA $0622                   ; C563
    STA $0666                   ; C566
    DEC $0666                   ; C569
    LDA $0666                   ; C56C
    ASL A                       ; C56F
    ASL A                       ; C570
    STA $0666                   ; C571
    LDA #$00                    ; C574
    CLC                         ; C576
    ADC $0666                   ; C577
    STA $0600                   ; C57A
    LDA $0634                   ; C57D
    STA $0601                   ; C580
    LDA $0635                   ; C583
    STA $0603                   ; C586
    LDA $0601                   ; C589
    CMP #$8C                    ; C58C
    BCS LC59B                   ; C58E
    LDA #$01                    ; C590
    STA $0610                   ; C592
    JSR SettleBallInnerBottomRight; C595
    JMP LC5E3                   ; C598
LC59B:
    LDA $0622                   ; C59B
    STA $0618                   ; C59E
    JSR SetNoCollideFlag        ; C5A1
    LDA $0675                   ; C5A4
    BNE LC5B1                   ; C5A7
    JSR CheckBallInArena        ; C5A9
    LDA $0610                   ; C5AC
    BNE LC5E3                   ; C5AF
LC5B1:
    LDA $0648                   ; C5B1
    SEC                         ; C5B4
    SBC $0658                   ; C5B5
    STA $0648                   ; C5B8
    LDA $0634                   ; C5BB
    SBC $0667                   ; C5BE
    STA $0634                   ; C5C1
    LDA $064B                   ; C5C4
    SEC                         ; C5C7
    SBC $065B                   ; C5C8
    STA $064B                   ; C5CB
    LDA $064A                   ; C5CE
    SBC $065A                   ; C5D1
    STA $064A                   ; C5D4
    LDA $0635                   ; C5D7
    SBC $0667                   ; C5DA
    STA $0635                   ; C5DD
    JSR DrawBall                ; C5E0
LC5E3:
    RTS                         ; C5E3
StepBallTopRight:
; the same moving X- and Y+; settles with SettleBallInnerTopRight
    LDA $0623                   ; C5E4
    STA $0666                   ; C5E7
    DEC $0666                   ; C5EA
    LDA $0666                   ; C5ED
    ASL A                       ; C5F0
    ASL A                       ; C5F1
    STA $0666                   ; C5F2
    LDA #$00                    ; C5F5
    CLC                         ; C5F7
    ADC $0666                   ; C5F8
    STA $0600                   ; C5FB
    LDA $0636                   ; C5FE
    STA $0601                   ; C601
    LDA $0637                   ; C604
    STA $0603                   ; C607
    LDA $0601                   ; C60A
    CMP #$8C                    ; C60D
    BCS LC61C                   ; C60F
    LDA #$01                    ; C611
    STA $0610                   ; C613
    JSR SettleBallInnerTopRight ; C616
    JMP LC664                   ; C619
LC61C:
    LDA $0623                   ; C61C
    STA $0618                   ; C61F
    JSR SetNoCollideFlag        ; C622
    LDA $0675                   ; C625
    BNE LC632                   ; C628
    JSR CheckBallInArena        ; C62A
    LDA $0610                   ; C62D
    BNE LC664                   ; C630
LC632:
    LDA $064C                   ; C632
    SEC                         ; C635
    SBC $065C                   ; C636
    STA $064C                   ; C639
    LDA $0636                   ; C63C
    SBC $0667                   ; C63F
    STA $0636                   ; C642
    LDA $064F                   ; C645
    CLC                         ; C648
    ADC $065F                   ; C649
    STA $064F                   ; C64C
    LDA $064E                   ; C64F
    ADC $065E                   ; C652
    STA $064E                   ; C655
    LDA $0637                   ; C658
    ADC $0667                   ; C65B
    STA $0637                   ; C65E
    JSR DrawBall                ; C661
LC664:
    RTS                         ; C664
CheckBallInArena:
; MatchOrStickBall when the ball's X ($0601) is $48-$B7
    LDA $0601                   ; C665
    STA $0619                   ; C668
    LDA $0619                   ; C66B
    CMP #$48                    ; C66E
    BCS LC675                   ; C670
    JMP LC685                   ; C672
LC675:
    LDA $0601                   ; C675
    STA $0619                   ; C678
    LDA $0619                   ; C67B
    CMP #$B8                    ; C67E
    BCS LC685                   ; C680
    JSR MatchOrStickBall        ; C682
LC685:
    RTS                         ; C685
MatchOrStickBall:
; looks for a ball of the same colour ($0618) in the 3x3 cells around the ball (offsets at $D1A3); found: removes it, starts the blink, AddMatchToCounter; none: StickBall
    JSR GetBallCell             ; C686
    LDY #$00                    ; C689
LC68B:
    LDA LD1A3,Y                 ; C68B
    STA $0617                   ; C68E
    INY                         ; C691
    CPY #$0A                    ; C692
    BCS LC6FF                   ; C694
    LDA $0613                   ; C696
    STA $0614                   ; C699
    LDA $0614                   ; C69C
    CLC                         ; C69F
    ADC $0617                   ; C6A0
    STA $0614                   ; C6A3
    LDA $0614                   ; C6A6
    TAX                         ; C6A9
    LDA $0900,X                 ; C6AA
    STA $0615                   ; C6AD
    LDA $0615                   ; C6B0
    STA $0616                   ; C6B3
    LDA $0616                   ; C6B6
    SEC                         ; C6B9
    SBC $0618                   ; C6BA
    STA $0616                   ; C6BD
    LDA $0616                   ; C6C0
    BNE LC68B                   ; C6C3
    LDA #$00                    ; C6C5
    STA $0900,X                 ; C6C7
    JSR SetUpMatchBlink         ; C6CA
    JSR ClearMatchedRingSlot    ; C6CD
    LDA #$01                    ; C6D0
    STA $0610                   ; C6D2
    JSR AddMatchToCounter       ; C6D5
    LDA #$01                    ; C6D8
    STA $068B                   ; C6DA
    JMP LC702                   ; C6DD
    .byte $AD,$11,$06,$AA,$BD,$00,$09,$F0,$16,$AD,$01,$06,$C9,$74,$B0,$09
    .byte $20,$C0,$CA,$20,$6E,$C7,$4C,$02,$C7,$20,$E6,$CA,$20,$80,$C7
LC6FF:
    JSR StickBall               ; C6FF
LC702:
    RTS                         ; C702
GetBallCell:
; ball X/Y ($0601/$0603) -> cell (X-$40)/8 + (Y-$48)/8*16 in $0611; $0613 = cell - $11
    LDA $0601                   ; C703
    STA $0611                   ; C706
    LDA $0611                   ; C709
    SEC                         ; C70C
    SBC #$40                    ; C70D
    LSR A                       ; C70F
    LSR A                       ; C710
    LSR A                       ; C711
    STA $0611                   ; C712
    LDA $0603                   ; C715
    STA $0612                   ; C718
    LDA $0612                   ; C71B
    SEC                         ; C71E
    SBC #$48                    ; C71F
    STA $0612                   ; C721
    LDA $0612                   ; C724
    LSR A                       ; C727
    LSR A                       ; C728
    LSR A                       ; C729
    STA $0612                   ; C72A
    LDA $0612                   ; C72D
    ASL A                       ; C730
    ASL A                       ; C731
    ASL A                       ; C732
    ASL A                       ; C733
    STA $0612                   ; C734
    LDA $0611                   ; C737
    CLC                         ; C73A
    ADC $0612                   ; C73B
    STA $0611                   ; C73E
    LDA $0611                   ; C741
    STA $0613                   ; C744
    LDA $0613                   ; C747
    SEC                         ; C74A
    SBC #$11                    ; C74B
    STA $0613                   ; C74D
    RTS                         ; C750
ClearMatchedRingSlot:
; ring slot (table $D1B4) of the matched cell $0614 = 0
    LDA $0614                   ; C751
    TAX                         ; C754
    LDA LD1B4,X                 ; C755
    TAY                         ; C758
    LDA #$00                    ; C759
    STA $0B00,Y                 ; C75B
    RTS                         ; C75E
SetBallRingSlot:
; ring slot (table $D1B4) of the ball's cell $0611 = colour $0618
    LDA $0611                   ; C75F
    TAX                         ; C762
    LDA LD1B4,X                 ; C763
    TAY                         ; C766
    LDA $0618                   ; C767
    STA $0B00,Y                 ; C76A
    RTS                         ; C76D
    .byte $AD,$11,$06,$38,$E9,$01,$AA,$BD,$B4,$D1,$A8,$AD,$18,$06,$99,$00
    .byte $0B,$60,$AD,$11,$06,$18,$69,$01,$AA,$BD,$B4,$D1,$A8,$AD,$18,$06
    .byte $99,$00,$0B,$60,$AD,$14,$06,$AA,$A9,$00,$85,$04,$A9,$04,$85,$05
    .byte $BD,$74,$D2,$85,$02,$BD,$34,$D3,$85,$03,$A9,$01,$85,$06,$A9,$01
    .byte $85,$07,$20,$F3,$E8,$60
DrawBallTile:
; queues the colour $0618 tile at the PPU address of cell $0611 (tables $D274/$D334)
    LDA $0611                   ; C7B4
    TAX                         ; C7B7
    LDA $0618                   ; C7B8
    STA $04                     ; C7BB
    LDA #$04                    ; C7BD
    STA $05                     ; C7BF
    LDA LD274,X                 ; C7C1
    STA $02                     ; C7C4
    LDA LD334,X                 ; C7C6
    STA $03                     ; C7C9
    LDA #$01                    ; C7CB
    STA $06                     ; C7CD
    LDA #$01                    ; C7CF
    STA $07                     ; C7D1
    JSR QueueScreenBlock        ; C7D3
    RTS                         ; C7D6
SettleBallInnerTopLeft:
; colour $0620 into cell $56 and ring-0 slot 7, tile queued at PPU $01CE
    LDA $0620                   ; C7D7
    STA $0956                   ; C7DA
    LDA $0620                   ; C7DD
    STA $0B07                   ; C7E0
    LDA $0620                   ; C7E3
    STA $04                     ; C7E6
    LDA #$04                    ; C7E8
    STA $05                     ; C7EA
    LDA #$CE                    ; C7EC
    STA $02                     ; C7EE
    LDA #$01                    ; C7F0
    STA $03                     ; C7F2
    LDA #$01                    ; C7F4
    STA $06                     ; C7F6
    LDA #$01                    ; C7F8
    STA $07                     ; C7FA
    JSR QueueScreenBlock        ; C7FC
    RTS                         ; C7FF
SettleBallInnerBottomLeft:
; colour $0621 into cell $66 and ring-0 slot 6, PPU $01EE
    LDA $0621                   ; C800
    STA $0966                   ; C803
    LDA $0621                   ; C806
    STA $0B06                   ; C809
    LDA $0621                   ; C80C
    STA $04                     ; C80F
    LDA #$04                    ; C811
    STA $05                     ; C813
    LDA #$EE                    ; C815
    STA $02                     ; C817
    LDA #$01                    ; C819
    STA $03                     ; C81B
    LDA #$01                    ; C81D
    STA $06                     ; C81F
    LDA #$01                    ; C821
    STA $07                     ; C823
    JSR QueueScreenBlock        ; C825
    RTS                         ; C828
SettleBallInnerBottomRight:
; colour $0622 into cell $69 and ring-0 slot 3, PPU $01F1
    LDA $0622                   ; C829
    STA $0969                   ; C82C
    LDA $0622                   ; C82F
    STA $0B03                   ; C832
    LDA $0622                   ; C835
    STA $04                     ; C838
    LDA #$04                    ; C83A
    STA $05                     ; C83C
    LDA #$F1                    ; C83E
    STA $02                     ; C840
    LDA #$01                    ; C842
    STA $03                     ; C844
    LDA #$01                    ; C846
    STA $06                     ; C848
    LDA #$01                    ; C84A
    STA $07                     ; C84C
    JSR QueueScreenBlock        ; C84E
    RTS                         ; C851
SettleBallInnerTopRight:
; colour $0623 into cell $59 and ring-0 slot 2, PPU $01D1
    LDA $0623                   ; C852
    STA $0959                   ; C855
    LDA $0623                   ; C858
    STA $0B02                   ; C85B
    LDA $0623                   ; C85E
    STA $04                     ; C861
    LDA #$04                    ; C863
    STA $05                     ; C865
    LDA #$D1                    ; C867
    STA $02                     ; C869
    LDA #$01                    ; C86B
    STA $03                     ; C86D
    LDA #$01                    ; C86F
    STA $06                     ; C871
    LDA #$01                    ; C873
    STA $07                     ; C875
    JSR QueueScreenBlock        ; C877
    RTS                         ; C87A
AddMatchToCounter:
; sound $10, units $0627 + 1; at 10 the tens $0629 + 1 and the level index $0690 = tens
    LDA #$10                    ; C87B
    STA $05CD                   ; C87D
    INC $0627                   ; C880
    JSR DrawCounterUnits        ; C883
    LDA $0627                   ; C886
    STA $0628                   ; C889
    LDA $0628                   ; C88C
    CMP #$0A                    ; C88F
    BCC LC8A4                   ; C891
    INC $0629                   ; C893
    LDA $0629                   ; C896
    STA $0690                   ; C899
    LDA #$00                    ; C89C
    STA $0627                   ; C89E
    JSR DrawCounterTens         ; C8A1
LC8A4:
    RTS                         ; C8A4
DrawCounterUnits:
; queues the digit tile for $0627 at PPU $0091
    LDA $0627                   ; C8A5
    TAX                         ; C8A8
    LDA LD46C,X                 ; C8A9
    STA $04                     ; C8AC
    LDA #$04                    ; C8AE
    STA $05                     ; C8B0
    LDA #$91                    ; C8B2
    STA $02                     ; C8B4
    LDA #$00                    ; C8B6
    STA $03                     ; C8B8
    LDA #$01                    ; C8BA
    STA $06                     ; C8BC
    LDA #$01                    ; C8BE
    STA $07                     ; C8C0
    JSR QueueScreenBlock        ; C8C2
    RTS                         ; C8C5
DrawCounterTens:
; queues the digit tile for $0629 at PPU $0090
    LDA $0629                   ; C8C6
    TAX                         ; C8C9
    LDA LD46C,X                 ; C8CA
    STA $04                     ; C8CD
    LDA #$04                    ; C8CF
    STA $05                     ; C8D1
    LDA #$90                    ; C8D3
    STA $02                     ; C8D5
    LDA #$00                    ; C8D7
    STA $03                     ; C8D9
    LDA #$01                    ; C8DB
    STA $06                     ; C8DD
    LDA #$01                    ; C8DF
    STA $07                     ; C8E1
    JSR QueueScreenBlock        ; C8E3
    RTS                         ; C8E6
SetNoCollideFlag:
; $0675 = 1 while the ball's X is $6E-$71 or $8E-$91; while set the ball is not tested against the cluster and Left/Right are ignored
    LDA #$00                    ; C8E7
    STA $0675                   ; C8E9
    LDA $0601                   ; C8EC
    CMP #$6E                    ; C8EF
    BCS LC8F6                   ; C8F1
    JMP LC91B                   ; C8F3
LC8F6:
    LDA $0601                   ; C8F6
    CMP #$72                    ; C8F9
    BCS LC905                   ; C8FB
    LDA #$01                    ; C8FD
    STA $0675                   ; C8FF
    JMP LC91B                   ; C902
LC905:
    LDA $0601                   ; C905
    CMP #$8E                    ; C908
    BCS LC90F                   ; C90A
    JMP LC91B                   ; C90C
LC90F:
    LDA $0601                   ; C90F
    CMP #$92                    ; C912
    BCS LC91B                   ; C914
    LDA #$01                    ; C916
    STA $0675                   ; C918
LC91B:
    RTS                         ; C91B
UpdateMatchBlink:
; one of six blink steps (flags $0686-$068A) on the two matched cells
    LDA $068B                   ; C91C
    BEQ LC95B                   ; C91F
    LDA $0686                   ; C921
    BEQ LC92C                   ; C924
    JSR BlinkMatchStep1         ; C926
    JMP LC95B                   ; C929
LC92C:
    LDA $0687                   ; C92C
    BEQ LC937                   ; C92F
    JSR BlinkMatchStep2         ; C931
    JMP LC95B                   ; C934
LC937:
    LDA $0688                   ; C937
    BEQ LC942                   ; C93A
    JSR BlinkMatchStep3         ; C93C
    JMP LC95B                   ; C93F
LC942:
    LDA $0689                   ; C942
    BEQ LC94D                   ; C945
    JSR BlinkMatchStep4         ; C947
    JMP LC95B                   ; C94A
LC94D:
    LDA $068A                   ; C94D
    BEQ LC958                   ; C950
    JSR BlinkMatchStep5         ; C952
    JMP LC95B                   ; C955
LC958:
    JSR BlinkMatchEnd           ; C958
LC95B:
    RTS                         ; C95B
SetUpMatchBlink:
; keeps the colours and PPU addresses of the matched cell $0614 and the ball's cell $0611 in $0680-$0685
    LDA #$00                    ; C95C
    STA $0691                   ; C95E
    LDA $0614                   ; C961
    TAX                         ; C964
    LDA LD1B4,X                 ; C965
    TAY                         ; C968
    LDA $0B00,Y                 ; C969
    STA $0680                   ; C96C
    LDA LD274,X                 ; C96F
    STA $0682                   ; C972
    LDA LD334,X                 ; C975
    STA $0684                   ; C978
    LDA $0611                   ; C97B
    TAX                         ; C97E
    LDA LD274,X                 ; C97F
    STA $0683                   ; C982
    LDA LD334,X                 ; C985
    STA $0685                   ; C988
    LDA $0618                   ; C98B
    STA $0681                   ; C98E
    RTS                         ; C991
BlinkMatchStep1:
; ball colour tile at the ball's cell
    LDA $0681                   ; C992
    STA $04                     ; C995
    LDA #$04                    ; C997
    STA $05                     ; C999
    LDA $0683                   ; C99B
    STA $02                     ; C99E
    LDA $0685                   ; C9A0
    STA $03                     ; C9A3
    JSR QueueScreenBlock        ; C9A5
    LDA #$00                    ; C9A8
    STA $0686                   ; C9AA
    RTS                         ; C9AD
BlinkMatchStep2:
; blank tiles at both cells
    LDA #$00                    ; C9AE
    STA $04                     ; C9B0
    LDA #$04                    ; C9B2
    STA $05                     ; C9B4
    LDA $0683                   ; C9B6
    STA $02                     ; C9B9
    LDA $0685                   ; C9BB
    STA $03                     ; C9BE
    JSR QueueScreenBlock        ; C9C0
    LDA #$00                    ; C9C3
    STA $04                     ; C9C5
    LDA #$04                    ; C9C7
    STA $05                     ; C9C9
    LDA $0682                   ; C9CB
    STA $02                     ; C9CE
    LDA $0684                   ; C9D0
    STA $03                     ; C9D3
    JSR QueueScreenBlock        ; C9D5
    LDA #$00                    ; C9D8
    STA $0687                   ; C9DA
    RTS                         ; C9DD
BlinkMatchStep3:
; both colour tiles
    LDA $0681                   ; C9DE
    STA $04                     ; C9E1
    LDA #$04                    ; C9E3
    STA $05                     ; C9E5
    LDA $0683                   ; C9E7
    STA $02                     ; C9EA
    LDA $0685                   ; C9EC
    STA $03                     ; C9EF
    JSR QueueScreenBlock        ; C9F1
    LDA $0680                   ; C9F4
    STA $04                     ; C9F7
    LDA #$04                    ; C9F9
    STA $05                     ; C9FB
    LDA $0682                   ; C9FD
    STA $02                     ; CA00
    LDA $0684                   ; CA02
    STA $03                     ; CA05
    JSR QueueScreenBlock        ; CA07
    LDA #$00                    ; CA0A
    STA $0688                   ; CA0C
    RTS                         ; CA0F
BlinkMatchStep4:
; blank tiles at both cells
    LDA #$00                    ; CA10
    STA $04                     ; CA12
    LDA #$04                    ; CA14
    STA $05                     ; CA16
    LDA $0683                   ; CA18
    STA $02                     ; CA1B
    LDA $0685                   ; CA1D
    STA $03                     ; CA20
    JSR QueueScreenBlock        ; CA22
    LDA #$00                    ; CA25
    STA $04                     ; CA27
    LDA #$04                    ; CA29
    STA $05                     ; CA2B
    LDA $0682                   ; CA2D
    STA $02                     ; CA30
    LDA $0684                   ; CA32
    STA $03                     ; CA35
    JSR QueueScreenBlock        ; CA37
    LDA #$00                    ; CA3A
    STA $0689                   ; CA3C
    RTS                         ; CA3F
BlinkMatchStep5:
; both colour tiles
    LDA $0681                   ; CA40
    STA $04                     ; CA43
    LDA #$04                    ; CA45
    STA $05                     ; CA47
    LDA $0683                   ; CA49
    STA $02                     ; CA4C
    LDA $0685                   ; CA4E
    STA $03                     ; CA51
    JSR QueueScreenBlock        ; CA53
    LDA $0680                   ; CA56
    STA $04                     ; CA59
    LDA #$04                    ; CA5B
    STA $05                     ; CA5D
    LDA $0682                   ; CA5F
    STA $02                     ; CA62
    LDA $0684                   ; CA64
    STA $03                     ; CA67
    JSR QueueScreenBlock        ; CA69
    LDA #$00                    ; CA6C
    STA $068A                   ; CA6E
    RTS                         ; CA71
BlinkMatchEnd:
; blank tiles at both cells, ends the blink ($068B = 0), re-arms the steps and the level check ($0691 = 1)
    LDA #$00                    ; CA72
    STA $04                     ; CA74
    LDA #$04                    ; CA76
    STA $05                     ; CA78
    LDA $0683                   ; CA7A
    STA $02                     ; CA7D
    LDA $0685                   ; CA7F
    STA $03                     ; CA82
    JSR QueueScreenBlock        ; CA84
    LDA #$00                    ; CA87
    STA $04                     ; CA89
    LDA #$04                    ; CA8B
    STA $05                     ; CA8D
    LDA $0682                   ; CA8F
    STA $02                     ; CA92
    LDA $0684                   ; CA94
    STA $03                     ; CA97
    JSR QueueScreenBlock        ; CA99
    LDA #$00                    ; CA9C
    STA $068B                   ; CA9E
    LDA #$01                    ; CAA1
    STA $0686                   ; CAA3
    LDA #$01                    ; CAA6
    STA $0687                   ; CAA8
    LDA #$01                    ; CAAB
    STA $0688                   ; CAAD
    LDA #$01                    ; CAB0
    STA $0689                   ; CAB2
    LDA #$01                    ; CAB5
    STA $068A                   ; CAB7
    LDA #$01                    ; CABA
    STA $0691                   ; CABC
    RTS                         ; CABF
    .byte $AD,$11,$06,$38,$E9,$01,$AA,$AD,$18,$06,$85,$04,$A9,$04,$85,$05
    .byte $BD,$74,$D2,$85,$02,$BD,$34,$D3,$85,$03,$A9,$01,$85,$06,$A9,$01
    .byte $85,$07,$20,$F3,$E8,$60,$AD,$11,$06,$18,$69,$01,$AA,$AD,$18,$06
    .byte $85,$04,$A9,$04,$85,$05,$BD,$74,$D2,$85,$02,$BD,$34,$D3,$85,$03
    .byte $A9,$01,$85,$06,$A9,$01,$85,$07,$20,$F3,$E8
    RTS                         ; CB0B
    .incbin "baserom.bin", $26CB0C, $0541   ; never accessed in recorded play
LD04D:
    .byte $AF,$01,$B0,$01,$D1,$01,$F1,$01,$10,$02,$0F,$02,$EE,$01,$CE,$01
LD05D:
    .byte $8E,$01,$8F,$01,$90,$01,$91,$01,$B2,$01,$D2,$01,$F2,$01,$12,$02
    .byte $31,$02,$30,$02,$2F,$02,$2E,$02,$0D,$02,$ED,$01,$CD,$01,$AD,$01
LD07D:
    .byte $6D,$01,$6E,$01,$6F,$01,$70,$01,$71,$01,$72,$01,$93,$01,$B3,$01
    .byte $D3,$01,$F3,$01,$13,$02,$33,$02,$52,$02,$51,$02,$50,$02,$4F,$02
    .byte $4E,$02,$4D,$02,$2C,$02,$0C,$02,$EC,$01,$CC,$01,$AC,$01,$8C,$01
LD0AD:
    .byte $4C,$01,$4D,$01,$4E,$01,$4F,$01,$50,$01,$51,$01,$52,$01,$53,$01
    .byte $74,$01,$94,$01,$B4,$01,$D4,$01,$F4,$01,$14,$02,$34,$02,$54,$02
    .byte $73,$02,$72,$02,$71,$02,$70,$02,$6F,$02,$6E,$02,$6D,$02,$6C,$02
    .byte $4B,$02,$2B,$02,$0B,$02,$EB,$01,$CB,$01,$AB,$01,$8B,$01,$6B,$01
    .byte $2B,$01,$2C,$01,$2D,$01,$2E,$01,$2F,$01,$30,$01,$31,$01,$32,$01
    .byte $33,$01,$34,$01,$55,$01,$75,$01,$95,$01,$B5,$01,$D5,$01,$F5,$01
    .byte $15,$02,$35,$02,$55,$02,$75,$02,$94,$02,$93,$02,$92,$02,$91,$02
    .byte $90,$02,$8F,$02,$8E,$02,$8D,$02,$8C,$02,$8B,$02,$6A,$02,$4A,$02
    .byte $2A,$02,$0A,$02,$EA,$01,$CA,$01,$AA,$01,$8A,$01,$6A,$01,$4A,$01
    .byte $00,$01,$02,$03,$04,$05
LD143:
    .byte $00,$00,$00,$01,$00,$00,$01,$00,$00,$01,$00,$00,$01,$00,$00,$00
    .byte $00,$00,$00,$02,$00,$00,$02,$00,$00,$02,$00,$00,$02,$00,$00,$00
    .byte $00,$00,$00,$03,$00,$00,$03,$00,$00,$03,$00,$00,$03,$00,$00,$00
; data region $26D173-$26D1A2 (table): bank 136: 4-byte records at $D143 read at $C383-$C398 (Y = $0676 * 4, four LDA $D143,Y into $0620-$0623), bounded by the next table at $D1A3 (24 records)
    .byte $00,$00,$00,$04,$00,$00,$04,$00,$00,$04,$00,$00,$04,$00,$00,$00
    .byte $00,$00,$00,$05,$00,$00,$05,$00,$00,$05,$00,$00,$05,$00,$00,$00
    .byte $00,$00,$00,$06,$00,$00,$06,$00,$00,$06,$00,$00,$06,$00,$00,$00
LD1A3:
    .byte $22,$21,$20,$12,$11,$10,$02,$01,$00,$22,$21,$20,$12,$10,$02,$01
    .byte $00
LD1B4:
; data region $26D1B4-$26D273 (table): bank 136: per-square table at $D1B4, 192 bytes (the next table starts $C0 later), indexed by the square number $0614 (LDA $D1B4,X at $C755, $C763, $C965)
    .byte $00,$00,$00,$80,$81,$82,$83,$84,$85,$86,$87,$88,$89,$00,$00,$00
    .byte $00,$00,$A7,$00,$50,$51,$52,$53,$54,$55,$56,$57,$00,$8A,$00,$00
    .byte $00,$00,$A6,$6F,$00,$30,$31,$32,$33,$34,$35,$00,$58,$8B,$00,$00
    .byte $00,$00,$A5,$6E,$47,$00,$10,$11,$12,$13,$00,$36,$59,$8C,$00,$00
    .byte $00,$00,$A4,$6D,$46,$1F,$00,$00,$01,$00,$14,$37,$5A,$8D,$00,$00
    .byte $00,$00,$A3,$6C,$45,$1E,$07,$00,$00,$02,$15,$38,$5B,$8E,$00,$00
    .byte $00,$00,$A2,$6B,$44,$1D,$06,$00,$00,$03,$16,$39,$5C,$8F,$00,$00
    .byte $00,$00,$A1,$6A,$43,$1C,$00,$05,$04,$00,$17,$3A,$5D,$90,$00,$00
    .byte $00,$00,$A0,$69,$42,$00,$1B,$1A,$19,$18,$00,$3B,$5E,$91,$00,$00
    .byte $00,$00,$9F,$68,$00,$41,$40,$3F,$3E,$3D,$3C,$00,$5F,$92,$00,$00
    .byte $00,$00,$9E,$00,$67,$66,$65,$64,$63,$62,$61,$60,$00,$93,$00,$00
    .byte $00,$00,$00,$9D,$9C,$9B,$9A,$99,$98,$97,$96,$95,$94,$00,$00,$00
LD274:
; data region $26D274-$26D3F3 (table): bank 136: two per-square tables at $D274 and $D334, 192 bytes each, indexed by the square number (LDA $D274,X / LDA $D334,X at $C7C1, $C96F, $C97F), into $02/$03 before the block copy JSR $E8F3
    .byte $00,$00,$00,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$00,$00,$00
    .byte $00,$00,$4A,$00,$4C,$4D,$4E,$4F,$50,$51,$52,$53,$00,$55,$00,$00
    .byte $00,$00,$6A,$6B,$00,$6D,$6E,$6F,$70,$71,$72,$00,$74,$75,$00,$00
    .byte $00,$00,$8A,$8B,$8C,$00,$8E,$8F,$90,$91,$00,$93,$94,$95,$00,$00
    .byte $00,$00,$AA,$AB,$AC,$AD,$00,$AF,$B0,$00,$B2,$B3,$B4,$B5,$00,$00
    .byte $00,$00,$CA,$CB,$CC,$CD,$CE,$00,$00,$D1,$D2,$D3,$D4,$D5,$00,$00
    .byte $00,$00,$EA,$EB,$EC,$ED,$EE,$00,$00,$F1,$F2,$F3,$F4,$F5,$00,$00
    .byte $00,$00,$0A,$0B,$0C,$0D,$00,$0F,$10,$00,$12,$13,$14,$15,$00,$00
    .byte $00,$00,$2A,$2B,$2C,$00,$2E,$2F,$30,$31,$00,$33,$34,$35,$00,$00
    .byte $00,$00,$4A,$4B,$00,$4D,$4E,$4F,$50,$51,$52,$00,$54,$55,$00,$00
    .byte $00,$00,$6A,$00,$6C,$6D,$6E,$6F,$70,$71,$72,$73,$00,$75,$00,$00
    .byte $00,$00,$00,$8B,$8C,$8D,$8E,$8F,$90,$91,$92,$93,$94,$00,$00,$00
LD334:
    .byte $00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00
    .byte $00,$04,$01,$00,$01,$01,$01,$01,$01,$01,$01,$01,$00,$01,$04,$00
    .byte $00,$00,$01,$01,$00,$01,$01,$01,$01,$01,$01,$00,$01,$01,$00,$00
    .byte $00,$00,$01,$01,$01,$00,$01,$01,$01,$01,$00,$01,$01,$01,$00,$00
    .byte $00,$00,$01,$01,$01,$01,$00,$01,$01,$00,$01,$01,$01,$01,$00,$00
    .byte $00,$00,$01,$01,$01,$01,$01,$00,$00,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$00,$01,$01,$01,$01,$01,$00,$00,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$00,$02,$02,$02,$02,$00,$02,$02,$00,$02,$02,$02,$02,$00,$00
    .byte $00,$00,$02,$02,$02,$00,$02,$02,$02,$02,$00,$02,$02,$02,$00,$00
    .byte $00,$00,$02,$02,$00,$02,$02,$02,$02,$02,$02,$00,$02,$02,$00,$00
    .byte $00,$04,$02,$00,$02,$02,$02,$02,$02,$02,$02,$02,$00,$02,$04,$00
    .byte $00,$00,$00,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$00,$00,$00
LD3F4:
    .byte $47,$48,$59,$69,$78,$77,$66,$56
LD3FC:
    .byte $36,$37,$38,$39,$4A,$5A,$6A,$7A,$89,$88,$87,$86,$75,$65,$55,$45
LD40C:
    .byte $25,$26,$27,$28,$29,$2A,$3B,$4B,$5B,$6B,$7B,$8B,$9A,$99,$98,$97
    .byte $96,$95,$84,$74,$64,$54,$44,$34
LD424:
    .byte $14,$15,$16,$17,$18,$19,$1A,$1B,$2C,$3C,$4C,$5C,$6C,$7C,$8C,$9C
    .byte $AB,$AA,$A9,$A8,$A7,$A6,$A5,$A4,$93,$83,$73,$63,$53,$43,$33,$23
LD444:
    .byte $03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$1D,$2D,$3D,$4D,$5D,$6D
    .byte $7D,$8D,$9D,$AD,$BC,$BB,$BA,$B9,$B8,$B7,$B6,$B5,$B4,$B3,$A2,$92
    .byte $82,$72,$62,$52,$42,$32,$22,$12
LD46C:
    .byte $20,$21,$22,$23,$24,$25,$26,$27,$28,$29,$20,$06,$0A,$02,$0A,$10
    .byte $11,$0F,$0F,$08,$06,$04,$12,$0B,$13,$0C,$00,$0C,$01,$03,$07,$13
    .byte $01,$0A,$05,$0E,$09,$0C,$0B,$13,$10,$01,$0B,$0F,$0D,$0E,$0A,$13
    .byte $0F,$01,$0C,$09,$08,$06,$04,$0C,$03,$06,$04,$13,$0B,$07,$00,$0F
    .byte $0C,$08,$06,$07,$02,$0E,$09,$09,$03,$06,$01,$0A,$12,$05,$13,$0A
    .byte $0D,$0D,$09,$05,$02,$0D,$11,$10,$08,$00,$12,$10,$00,$02,$02,$07
    .byte $0F,$10,$12,$10,$13,$08,$13,$01,$11,$0F,$01,$0F,$00,$0A,$01,$11
    .byte $0F,$03,$07,$0C,$0B,$0D,$0D,$0E,$0D,$06,$12,$06,$0A,$04,$0E,$0B
    .byte $13,$06,$0A,$04,$0B,$0C,$0F,$03,$06,$04,$00,$08,$04,$13,$08,$05
    .byte $06,$0F,$00,$03,$00,$12,$10,$07,$04,$08,$00,$0D,$05,$09,$03,$00
    .byte $0C,$05,$0B,$13,$02,$04,$0B,$00,$0A,$01,$10,$03,$05,$02,$0C,$0D
    .byte $13,$0C,$01,$01,$01,$0C,$02,$02,$0E,$12,$05,$09,$03,$0C,$10,$05
    .byte $05,$13,$03,$02,$06,$09,$0D,$13,$07,$0A,$06,$03,$0C,$08,$11,$0D
    .byte $06,$0F,$07,$0E,$05,$12,$03,$03,$0E,$13,$0B,$0B,$01,$13,$0B,$03
    .byte $12,$0E,$04,$10,$0D,$07,$07,$0C,$0C,$06,$02,$05,$0D,$05,$08,$0A
    .byte $07,$04,$10,$12,$04,$06,$10,$0E,$01,$09,$03,$06,$02,$00,$0F,$00
    .byte $08,$0F,$0C,$11,$0B,$06,$04,$08,$0B,$12,$01
RotateRingsFromPad:
; while Left or Right is held, steps each ring at its own rate (every 36, 18, 12, 9 frames; ring 4 every 12th ring-3 step); then CopyRingsToGrid
    LDA PadHeld                 ; D577
    AND #$02                    ; D579
    BEQ LD5D7                   ; D57B
    INC $0606                   ; D57D
    LDA $0606                   ; D580
    CMP #$24                    ; D583
    BCC LD58F                   ; D585
    LDA #$00                    ; D587
    STA $0606                   ; D589
    JSR RotateRing0Left         ; D58C
LD58F:
    INC $0608                   ; D58F
    LDA $0608                   ; D592
    CMP #$12                    ; D595
    BCC LD5A1                   ; D597
    LDA #$00                    ; D599
    STA $0608                   ; D59B
    JSR RotateRing1Left         ; D59E
LD5A1:
    INC $060A                   ; D5A1
    LDA $060A                   ; D5A4
    CMP #$0C                    ; D5A7
    BCC LD5B3                   ; D5A9
    LDA #$00                    ; D5AB
    STA $060A                   ; D5AD
    JSR RotateRing2Left         ; D5B0
LD5B3:
    INC $060C                   ; D5B3
    LDA $060C                   ; D5B6
    CMP #$09                    ; D5B9
    BCC LD5D7                   ; D5BB
    LDA #$00                    ; D5BD
    STA $060C                   ; D5BF
    JSR RotateRing3Left         ; D5C2
    INC $060E                   ; D5C5
    LDA $060E                   ; D5C8
    CMP #$0C                    ; D5CB
    BCC LD5D7                   ; D5CD
    LDA #$00                    ; D5CF
    STA $060E                   ; D5D1
    JSR RotateRing4Left         ; D5D4
LD5D7:
    LDA PadHeld                 ; D5D7
    AND #$01                    ; D5D9
    BEQ LD637                   ; D5DB
    INC $0605                   ; D5DD
    LDA $0605                   ; D5E0
    CMP #$24                    ; D5E3
    BCC LD5EF                   ; D5E5
    LDA #$00                    ; D5E7
    STA $0605                   ; D5E9
    JSR RotateRing0Right        ; D5EC
LD5EF:
    INC $0607                   ; D5EF
    LDA $0607                   ; D5F2
    CMP #$12                    ; D5F5
    BCC LD601                   ; D5F7
    LDA #$00                    ; D5F9
    STA $0607                   ; D5FB
    JSR RotateRing1Right        ; D5FE
LD601:
    INC $0609                   ; D601
    LDA $0609                   ; D604
    CMP #$0C                    ; D607
    BCC LD613                   ; D609
    LDA #$00                    ; D60B
    STA $0609                   ; D60D
    JSR RotateRing2Right        ; D610
LD613:
    INC $060B                   ; D613
    LDA $060B                   ; D616
    CMP #$09                    ; D619
    BCC LD637                   ; D61B
    LDA #$00                    ; D61D
    STA $060B                   ; D61F
    JSR RotateRing3Right        ; D622
    INC $060D                   ; D625
    LDA $060D                   ; D628
    CMP #$0C                    ; D62B
    BCC LD637                   ; D62D
    LDA #$00                    ; D62F
    STA $060D                   ; D631
    JSR RotateRing4Right        ; D634
LD637:
    JSR CopyRingsToGrid         ; D637
    RTS                         ; D63A
RotateRing0Left:
; the 8 slots of $0B00 one place down (slot 0 to the end); redraw flag $0701
    LDA #$01                    ; D63B
    STA $0701                   ; D63D
    LDA $0B00                   ; D640
    STA $0B08                   ; D643
    LDX #$00                    ; D646
    TXA                         ; D648
    TAY                         ; D649
LD64A:
    INY                         ; D64A
    LDA $0B00,Y                 ; D64B
    STA $0B00,X                 ; D64E
    INX                         ; D651
    CPY #$08                    ; D652
    BCC LD64A                   ; D654
    RTS                         ; D656
RotateRing1Left:
; the 16 slots of $0B10; redraw flag $0711
    LDA #$01                    ; D657
    STA $0711                   ; D659
    LDA $0B10                   ; D65C
    STA $0B20                   ; D65F
    LDX #$00                    ; D662
    TXA                         ; D664
    TAY                         ; D665
LD666:
    INY                         ; D666
    LDA $0B10,Y                 ; D667
    STA $0B10,X                 ; D66A
    INX                         ; D66D
    CPY #$10                    ; D66E
    BCC LD666                   ; D670
    RTS                         ; D672
RotateRing2Left:
; the 24 slots of $0B30; redraw flag $0721
    LDA #$01                    ; D673
    STA $0721                   ; D675
    LDA $0B30                   ; D678
    STA $0B48                   ; D67B
    LDX #$00                    ; D67E
    TXA                         ; D680
    TAY                         ; D681
LD682:
    INY                         ; D682
    LDA $0B30,Y                 ; D683
    STA $0B30,X                 ; D686
    INX                         ; D689
    CPY #$18                    ; D68A
    BCC LD682                   ; D68C
    RTS                         ; D68E
RotateRing3Left:
; the 32 slots of $0B50; redraw flag $0731
    LDA #$01                    ; D68F
    STA $0731                   ; D691
    LDA $0B50                   ; D694
    STA $0B70                   ; D697
    LDX #$00                    ; D69A
    TXA                         ; D69C
    TAY                         ; D69D
LD69E:
    INY                         ; D69E
    LDA $0B50,Y                 ; D69F
    STA $0B50,X                 ; D6A2
    INX                         ; D6A5
    CPY #$20                    ; D6A6
    BCC LD69E                   ; D6A8
    RTS                         ; D6AA
RotateRing4Left:
; the 40 slots of $0B80; redraw flag $0741
    LDA #$01                    ; D6AB
    STA $0741                   ; D6AD
    LDA $0B80                   ; D6B0
    STA $0BA8                   ; D6B3
    LDX #$00                    ; D6B6
    TXA                         ; D6B8
    TAY                         ; D6B9
LD6BA:
    INY                         ; D6BA
    LDA $0B80,Y                 ; D6BB
    STA $0B80,X                 ; D6BE
    INX                         ; D6C1
    CPY #$28                    ; D6C2
    BCC LD6BA                   ; D6C4
    RTS                         ; D6C6
RotateRing0Right:
; the 8 slots of $0B00 one place up (last slot to 0); redraw flag $0701
    LDA #$01                    ; D6C7
    STA $0701                   ; D6C9
    LDA $0B07                   ; D6CC
    STA $0B08                   ; D6CF
    LDX #$07                    ; D6D2
    TXA                         ; D6D4
    TAY                         ; D6D5
LD6D6:
    DEX                         ; D6D6
    LDA $0B00,X                 ; D6D7
    STA $0B00,Y                 ; D6DA
    DEY                         ; D6DD
    CPY #$01                    ; D6DE
    BCS LD6D6                   ; D6E0
    LDA $0B00                   ; D6E2
    STA $0B01                   ; D6E5
    LDA $0B08                   ; D6E8
    STA $0B00                   ; D6EB
    RTS                         ; D6EE
RotateRing1Right:
; the 16 slots of $0B10; redraw flag $0711
    LDA #$01                    ; D6EF
    STA $0711                   ; D6F1
    LDA $0B1F                   ; D6F4
    STA $0B20                   ; D6F7
    LDX #$0F                    ; D6FA
    TXA                         ; D6FC
    TAY                         ; D6FD
LD6FE:
    DEX                         ; D6FE
    LDA $0B10,X                 ; D6FF
    STA $0B10,Y                 ; D702
    DEY                         ; D705
    CPY #$01                    ; D706
    BCS LD6FE                   ; D708
    LDA $0B10                   ; D70A
    STA $0B11                   ; D70D
    LDA $0B20                   ; D710
    STA $0B10                   ; D713
    RTS                         ; D716
RotateRing2Right:
; the 24 slots of $0B30; redraw flag $0721
    LDA #$01                    ; D717
    STA $0721                   ; D719
    LDA $0B47                   ; D71C
    STA $0B48                   ; D71F
    LDX #$17                    ; D722
    TXA                         ; D724
    TAY                         ; D725
LD726:
    DEX                         ; D726
    LDA $0B30,X                 ; D727
    STA $0B30,Y                 ; D72A
    DEY                         ; D72D
    CPY #$01                    ; D72E
    BCS LD726                   ; D730
    LDA $0B30                   ; D732
    STA $0B31                   ; D735
    LDA $0B48                   ; D738
    STA $0B30                   ; D73B
    RTS                         ; D73E
RotateRing3Right:
; the 32 slots of $0B50; redraw flag $0731
    LDA #$01                    ; D73F
    STA $0731                   ; D741
    LDA $0B6F                   ; D744
    STA $0B70                   ; D747
    LDX #$1F                    ; D74A
    TXA                         ; D74C
    TAY                         ; D74D
LD74E:
    DEX                         ; D74E
    LDA $0B50,X                 ; D74F
    STA $0B50,Y                 ; D752
    DEY                         ; D755
    CPY #$01                    ; D756
    BCS LD74E                   ; D758
    LDA $0B50                   ; D75A
    STA $0B51                   ; D75D
    LDA $0B70                   ; D760
    STA $0B50                   ; D763
    RTS                         ; D766
RotateRing4Right:
; the 40 slots of $0B80; redraw flag $0741
    LDA #$01                    ; D767
    STA $0741                   ; D769
    LDA $0BA7                   ; D76C
    STA $0BA8                   ; D76F
    LDX #$27                    ; D772
    TXA                         ; D774
    TAY                         ; D775
LD776:
    DEX                         ; D776
    LDA $0B80,X                 ; D777
    STA $0B80,Y                 ; D77A
    DEY                         ; D77D
    CPY #$01                    ; D77E
    BCS LD776                   ; D780
    LDA $0B80                   ; D782
    STA $0B81                   ; D785
    LDA $0BA8                   ; D788
    STA $0B80                   ; D78B
    RTS                         ; D78E
DrawRing0Step:
; DrawRing0Part for the first set flag of $0701-$0704
    LDA #$00                    ; D78F
    STA $06C1                   ; D791
LD794:
    INC $06C1                   ; D794
    LDA $06C1                   ; D797
    TAX                         ; D79A
    LDA $06C1                   ; D79B
    CMP #$05                    ; D79E
    BCS LD7AA                   ; D7A0
    LDA $0700,X                 ; D7A2
    BEQ LD794                   ; D7A5
    JSR DrawRing0Part           ; D7A7
LD7AA:
    RTS                         ; D7AA
DrawRing0Part:
; queues 2 ring-0 slot tiles (PPU addresses at $D04D), then passes the flag to the next part
    LDA $06C1                   ; D7AB
    STA $06C2                   ; D7AE
    DEC $06C2                   ; D7B1
    LDA $06C2                   ; D7B4
    ASL A                       ; D7B7
    TAX                         ; D7B8
    STX $06C3                   ; D7B9
    LDA $06C3                   ; D7BC
    CLC                         ; D7BF
    ADC $06C3                   ; D7C0
    TAY                         ; D7C3
    LDA #$00                    ; D7C4
    STA $06C4                   ; D7C6
LD7C9:
    LDA $0B00,X                 ; D7C9
    STA $04                     ; D7CC
    LDA #$04                    ; D7CE
    STA $05                     ; D7D0
    LDA LD04D,Y                 ; D7D2
    INY                         ; D7D5
    STA $02                     ; D7D6
    LDA LD04D,Y                 ; D7D8
    STA $03                     ; D7DB
    LDA #$01                    ; D7DD
    STA $06                     ; D7DF
    LDA #$01                    ; D7E1
    STA $07                     ; D7E3
    JSR QueueScreenBlock        ; D7E5
    INX                         ; D7E8
    INY                         ; D7E9
    INC $06C4                   ; D7EA
    LDA $06C4                   ; D7ED
    CMP #$02                    ; D7F0
    BCC LD7C9                   ; D7F2
    LDA $06C1                   ; D7F4
    TAX                         ; D7F7
    LDA #$00                    ; D7F8
    STA $0700,X                 ; D7FA
    INX                         ; D7FD
    LDA #$01                    ; D7FE
    STA $0700,X                 ; D800
    RTS                         ; D803
DrawRing1Step:
; DrawRing1Part for the first set flag of $0711-$0718
    LDA #$00                    ; D804
    STA $06C5                   ; D806
LD809:
    INC $06C5                   ; D809
    LDA $06C5                   ; D80C
    TAX                         ; D80F
    LDA $06C5                   ; D810
    CMP #$09                    ; D813
    BCS LD81F                   ; D815
    LDA $0710,X                 ; D817
    BEQ LD809                   ; D81A
    JSR DrawRing1Part           ; D81C
LD81F:
    RTS                         ; D81F
DrawRing1Part:
; queues 2 ring-1 slot tiles (addresses at $D05D)
    LDA $06C5                   ; D820
    STA $06C6                   ; D823
    DEC $06C6                   ; D826
    LDA $06C6                   ; D829
    ASL A                       ; D82C
    TAX                         ; D82D
    STX $06C7                   ; D82E
    LDA $06C7                   ; D831
    CLC                         ; D834
    ADC $06C7                   ; D835
    TAY                         ; D838
    LDA #$00                    ; D839
    STA $06C8                   ; D83B
LD83E:
    LDA $0B10,X                 ; D83E
    STA $04                     ; D841
    LDA #$04                    ; D843
    STA $05                     ; D845
    LDA LD05D,Y                 ; D847
    INY                         ; D84A
    STA $02                     ; D84B
    LDA LD05D,Y                 ; D84D
    STA $03                     ; D850
    LDA #$01                    ; D852
    STA $06                     ; D854
    LDA #$01                    ; D856
    STA $07                     ; D858
    JSR QueueScreenBlock        ; D85A
    INX                         ; D85D
    INY                         ; D85E
    INC $06C8                   ; D85F
    LDA $06C8                   ; D862
    CMP #$02                    ; D865
    BCC LD83E                   ; D867
    LDA $06C5                   ; D869
    TAX                         ; D86C
    LDA #$00                    ; D86D
    STA $0710,X                 ; D86F
    INX                         ; D872
    LDA #$01                    ; D873
    STA $0710,X                 ; D875
    RTS                         ; D878
DrawRing2Step:
; DrawRing2Part for the first set flag of $0721-$0726
    LDA #$00                    ; D879
    STA $06DA                   ; D87B
LD87E:
    INC $06DA                   ; D87E
    LDA $06DA                   ; D881
    TAX                         ; D884
    LDA $06DA                   ; D885
    CMP #$07                    ; D888
    BCS LD894                   ; D88A
    LDA $0720,X                 ; D88C
    BEQ LD87E                   ; D88F
    JSR DrawRing2Part           ; D891
LD894:
    RTS                         ; D894
DrawRing2Part:
; queues 4 ring-2 slot tiles (addresses at $D07D)
    LDA $06DA                   ; D895
    STA $06DB                   ; D898
    DEC $06DB                   ; D89B
    LDA $06DB                   ; D89E
    ASL A                       ; D8A1
    ASL A                       ; D8A2
    TAX                         ; D8A3
    STX $06DC                   ; D8A4
    LDA $06DC                   ; D8A7
    CLC                         ; D8AA
    ADC $06DC                   ; D8AB
    TAY                         ; D8AE
    LDA #$00                    ; D8AF
    STA $06DD                   ; D8B1
LD8B4:
    LDA $0B30,X                 ; D8B4
    STA $04                     ; D8B7
    LDA #$04                    ; D8B9
    STA $05                     ; D8BB
    LDA LD07D,Y                 ; D8BD
    INY                         ; D8C0
    STA $02                     ; D8C1
    LDA LD07D,Y                 ; D8C3
    STA $03                     ; D8C6
    LDA #$01                    ; D8C8
    STA $06                     ; D8CA
    LDA #$01                    ; D8CC
    STA $07                     ; D8CE
    JSR QueueScreenBlock        ; D8D0
    INX                         ; D8D3
    INY                         ; D8D4
    INC $06DD                   ; D8D5
    LDA $06DD                   ; D8D8
    CMP #$04                    ; D8DB
    BCC LD8B4                   ; D8DD
    LDA $06DA                   ; D8DF
    TAX                         ; D8E2
    LDA #$00                    ; D8E3
    STA $0720,X                 ; D8E5
    INX                         ; D8E8
    LDA #$01                    ; D8E9
    STA $0720,X                 ; D8EB
    RTS                         ; D8EE
DrawRing3Step:
; DrawRing3Part for the first set flag of $0731-$0738
    LDA #$00                    ; D8EF
    STA $06E0                   ; D8F1
LD8F4:
    INC $06E0                   ; D8F4
    LDA $06E0                   ; D8F7
    TAX                         ; D8FA
    LDA $06E0                   ; D8FB
    CMP #$09                    ; D8FE
    BCS LD90A                   ; D900
    LDA $0730,X                 ; D902
    BEQ LD8F4                   ; D905
    JSR DrawRing3Part           ; D907
LD90A:
    RTS                         ; D90A
DrawRing3Part:
; queues 4 ring-3 slot tiles (addresses at $D0AD)
    LDA $06E0                   ; D90B
    STA $06E1                   ; D90E
    DEC $06E1                   ; D911
    LDA $06E1                   ; D914
    ASL A                       ; D917
    ASL A                       ; D918
    TAX                         ; D919
    STX $06E2                   ; D91A
    LDA $06E2                   ; D91D
    CLC                         ; D920
    ADC $06E2                   ; D921
    TAY                         ; D924
    LDA #$00                    ; D925
    STA $06E3                   ; D927
LD92A:
    LDA $0B50,X                 ; D92A
    STA $04                     ; D92D
    LDA #$04                    ; D92F
    STA $05                     ; D931
    LDA LD0AD,Y                 ; D933
    INY                         ; D936
    STA $02                     ; D937
    LDA LD0AD,Y                 ; D939
    STA $03                     ; D93C
    LDA #$01                    ; D93E
    STA $06                     ; D940
    LDA #$01                    ; D942
    STA $07                     ; D944
    JSR QueueScreenBlock        ; D946
    INX                         ; D949
    INY                         ; D94A
    INC $06E3                   ; D94B
    LDA $06E3                   ; D94E
    CMP #$04                    ; D951
    BCC LD92A                   ; D953
    LDA $06E0                   ; D955
    TAX                         ; D958
    LDA #$00                    ; D959
    STA $0730,X                 ; D95B
    INX                         ; D95E
    LDA #$01                    ; D95F
    STA $0730,X                 ; D961
    RTS                         ; D964
    .byte $A9,$00,$8D,$E5,$06,$EE,$E5,$06,$AD,$E5,$06,$AA,$AD,$E5,$06,$C9
    .byte $0B,$B0,$08,$BD,$40,$07,$F0,$ED,$20,$81,$D9,$60,$AD,$E5,$06,$8D
    .byte $E6,$06,$CE,$E6,$06,$AD,$E6,$06,$0A,$0A,$AA,$8E,$E7,$06,$AD,$E7
    .byte $06,$18,$6D,$E7,$06,$A8,$A9,$00,$8D,$E8,$06,$BD,$80,$0B,$85,$04
    .byte $A9,$04,$85,$05,$B9,$ED,$D0,$C8,$85,$02,$B9,$ED,$D0,$85,$03,$A9
    .byte $01,$85,$06,$A9,$01,$85,$07,$20,$F3,$E8,$E8,$C8,$EE,$E8,$06,$AD
    .byte $E8,$06,$C9,$04,$90,$D5,$AD,$E5,$06,$AA,$A9,$00,$9D,$40,$07,$E8
    .byte $A9,$01,$9D,$40,$07,$60
CopyRingsToGrid:
; writes the five rings $0B00-$0BA7 into the cell grid $0900 through the cell tables at $D3F4-$D444
    LDX #$00                    ; D9DB
LD9DD:
    LDA LD3F4,X                 ; D9DD
    TAY                         ; D9E0
    LDA $0B00,X                 ; D9E1
    STA $0900,Y                 ; D9E4
    INX                         ; D9E7
    CPX #$08                    ; D9E8
    BCC LD9DD                   ; D9EA
    LDX #$00                    ; D9EC
LD9EE:
    LDA LD3FC,X                 ; D9EE
    TAY                         ; D9F1
    LDA $0B10,X                 ; D9F2
    STA $0900,Y                 ; D9F5
    INX                         ; D9F8
    CPX #$10                    ; D9F9
    BCC LD9EE                   ; D9FB
    LDX #$00                    ; D9FD
LD9FF:
    LDA LD40C,X                 ; D9FF
    TAY                         ; DA02
    LDA $0B30,X                 ; DA03
    STA $0900,Y                 ; DA06
    INX                         ; DA09
    CPX #$18                    ; DA0A
    BCC LD9FF                   ; DA0C
    LDX #$00                    ; DA0E
LDA10:
    LDA LD424,X                 ; DA10
    TAY                         ; DA13
    LDA $0B50,X                 ; DA14
    STA $0900,Y                 ; DA17
    INX                         ; DA1A
    CPX #$20                    ; DA1B
    BCC LDA10                   ; DA1D
    LDX #$00                    ; DA1F
LDA21:
    LDA LD444,X                 ; DA21
    TAY                         ; DA24
    LDA $0B80,X                 ; DA25
    STA $0900,Y                 ; DA28
    INX                         ; DA2B
    CPX #$28                    ; DA2C
    BCC LDA21                   ; DA2E
    RTS                         ; DA30
RunLevelEntry:
; while $0691 is set: jump table on the level index $0690
    LDA $0691                   ; DA31
    BEQ LDA4E                   ; DA34
    LDA $0690                   ; DA36
    JSR JumpTableA              ; DA39
    .word StartLevel1           ; DA3C
    .word StartLevel2           ; DA3E
    .word SkipLevelEntry2       ; DA40
    .word StartLevel3           ; DA42
    .word SkipLevelEntry4       ; DA44
    .word SkipLevelEntry5       ; DA46
    .word StartLevel4           ; DA48
    .word SkipLevelEntry7       ; DA4A
    .byte $FF,$DA
LDA4E:
    RTS                         ; DA4E
StartLevel1:
; 8 ball patterns ($0692), LEVEL banner sprites $25/$27, pause until A ($0671 = 1)
    LDA #$08                    ; DA4F
    STA $0692                   ; DA51
    LDA #$04                    ; DA54
    STA Addr8000Bank            ; DA56
    JSR MapRom8000              ; DA58
    LDA #$25                    ; DA5B
    LDX #$75                    ; DA5D
    LDY #$60                    ; DA5F
    JSR DrawSpriteAt            ; DA61
    LDA #$27                    ; DA64
    LDX #$A0                    ; DA66
    LDY #$60                    ; DA68
    JSR DrawSpriteAt            ; DA6A
    LDA #$01                    ; DA6D
    STA $0671                   ; DA6F
    RTS                         ; DA72
StartLevel2:
; 12 ball patterns, banner sprites $25/$28
    LDA #$0C                    ; DA73
    STA $0692                   ; DA75
    LDA #$04                    ; DA78
    STA Addr8000Bank            ; DA7A
    JSR MapRom8000              ; DA7C
    LDA #$25                    ; DA7F
    LDX #$75                    ; DA81
    LDY #$60                    ; DA83
    JSR DrawSpriteAt            ; DA85
    LDA $5555                   ; DA88
    LDA #$28                    ; DA8B
    LDX #$A0                    ; DA8D
    LDY #$60                    ; DA8F
    JSR DrawSpriteAt            ; DA91
    LDA #$01                    ; DA94
    STA $0671                   ; DA96
    RTS                         ; DA99
StartLevel3:
; 16 ball patterns, banner sprites $25/$29
    LDA #$10                    ; DA9A
    STA $0692                   ; DA9C
    LDA #$04                    ; DA9F
    STA Addr8000Bank            ; DAA1
    JSR MapRom8000              ; DAA3
    LDA #$25                    ; DAA6
    LDX #$75                    ; DAA8
    LDY #$60                    ; DAAA
    JSR DrawSpriteAt            ; DAAC
    LDA #$29                    ; DAAF
    LDX #$A0                    ; DAB1
    LDY #$60                    ; DAB3
    JSR DrawSpriteAt            ; DAB5
    LDA #$01                    ; DAB8
    STA $0671                   ; DABA
    RTS                         ; DABD
StartLevel4:
; 20 ball patterns, banner sprites $25/$2A; $0691 = 0
    LDA #$14                    ; DABE
    STA $0692                   ; DAC0
    LDA #$04                    ; DAC3
    STA Addr8000Bank            ; DAC5
    JSR MapRom8000              ; DAC7
    LDA #$25                    ; DACA
    LDX #$75                    ; DACC
    LDY #$60                    ; DACE
    JSR DrawSpriteAt            ; DAD0
    LDA #$2A                    ; DAD3
    LDX #$A0                    ; DAD5
    LDY #$60                    ; DAD7
    JSR DrawSpriteAt            ; DAD9
    LDA #$01                    ; DADC
    STA $0671                   ; DADE
    LDA #$00                    ; DAE1
    STA $0691                   ; DAE3
    RTS                         ; DAE6
SkipLevelEntry7:
; $0691 = 0 (entry 7 is set when A is pressed)
    LDA #$00                    ; DAE7
    STA $0691                   ; DAE9
    RTS                         ; DAEC
SkipLevelEntry2:
; $0691 = 0
    LDA #$00                    ; DAED
    STA $0691                   ; DAEF
    RTS                         ; DAF2
SkipLevelEntry4:
; $0691 = 0
    LDA #$00                    ; DAF3
    STA $0691                   ; DAF5
    RTS                         ; DAF8
SkipLevelEntry5:
; $0691 = 0
    LDA #$00                    ; DAF9
    STA $0691                   ; DAFB
    RTS                         ; DAFE
    .byte $A9
; data region $26DB00-$26DB04 (code): code reachable from executed code but not decoded: jump table entry after JSR at $DA39
    .byte $01,$8D,$93,$06,$60
StickBall:
; tests the cells at X-4, Y+4, X-4 again and Y-4 of the ball, then the diagonal cell towards the centre for its quadrant; a filled cell makes the ball stick (StickBallAtCell)
    LDA $0601                   ; DB05
    SEC                         ; DB08
    SBC #$04                    ; DB09
    STA $06A0                   ; DB0B
    LDA $0603                   ; DB0E
    STA $06A1                   ; DB11
    JSR StickBallAtCell         ; DB14
    LDA $0610                   ; DB17
    BNE LDB90                   ; DB1A
    LDA $0601                   ; DB1C
    STA $06A0                   ; DB1F
    LDA $0603                   ; DB22
    CLC                         ; DB25
    ADC #$04                    ; DB26
    STA $06A1                   ; DB28
    JSR StickBallAtCell         ; DB2B
    LDA $0610                   ; DB2E
    BNE LDB90                   ; DB31
    LDA $0601                   ; DB33
    SEC                         ; DB36
    SBC #$04                    ; DB37
    STA $06A0                   ; DB39
    LDA $0603                   ; DB3C
    STA $06A1                   ; DB3F
    JSR StickBallAtCell         ; DB42
    LDA $0610                   ; DB45
    BNE LDB90                   ; DB48
    LDA $0601                   ; DB4A
    STA $06A0                   ; DB4D
    LDA $0603                   ; DB50
    SEC                         ; DB53
    SBC #$04                    ; DB54
    STA $06A1                   ; DB56
    JSR StickBallAtCell         ; DB59
    LDA $0610                   ; DB5C
    BNE LDB90                   ; DB5F
    LDA #$00                    ; DB61
    STA $06A2                   ; DB63
    JSR CheckStickFromTopLeft   ; DB66
    LDA $0610                   ; DB69
    BNE LDB90                   ; DB6C
    LDA #$00                    ; DB6E
    STA $06A2                   ; DB70
    JSR CheckStickFromBottomLeft; DB73
    LDA $0610                   ; DB76
    BNE LDB90                   ; DB79
    LDA #$00                    ; DB7B
    STA $06A2                   ; DB7D
    JSR CheckStickFromTopRight  ; DB80
    LDA $0610                   ; DB83
    BNE LDB90                   ; DB86
    LDA #$00                    ; DB88
    STA $06A2                   ; DB8A
    JSR CheckStickFromBottomRight; DB8D
LDB90:
    RTS                         ; DB90
CheckStickFromTopLeft:
; top-left quadrant: tests the cell at X+5/Y+5
    JSR IsBallTopLeft           ; DB91
    LDA $06A2                   ; DB94
    BEQ LDBAE                   ; DB97
    LDA $0601                   ; DB99
    CLC                         ; DB9C
    ADC #$05                    ; DB9D
    STA $06A0                   ; DB9F
    LDA $0603                   ; DBA2
    CLC                         ; DBA5
    ADC #$05                    ; DBA6
    STA $06A1                   ; DBA8
    JSR StickBallAtCell         ; DBAB
LDBAE:
    RTS                         ; DBAE
CheckStickFromBottomLeft:
; bottom-left quadrant: tests X+5/Y-5
    JSR IsBallBottomLeft        ; DBAF
    LDA $06A2                   ; DBB2
    BEQ LDBCC                   ; DBB5
    LDA $0601                   ; DBB7
    CLC                         ; DBBA
    ADC #$05                    ; DBBB
    STA $06A0                   ; DBBD
    LDA $0603                   ; DBC0
    SEC                         ; DBC3
    SBC #$05                    ; DBC4
    STA $06A1                   ; DBC6
    JSR StickBallAtCell         ; DBC9
LDBCC:
    RTS                         ; DBCC
CheckStickFromBottomRight:
; bottom-right quadrant: tests X-5/Y-5
    JSR IsBallBottomRight       ; DBCD
    LDA $06A2                   ; DBD0
    BEQ LDBEA                   ; DBD3
    LDA $0601                   ; DBD5
    SEC                         ; DBD8
    SBC #$05                    ; DBD9
    STA $06A0                   ; DBDB
    LDA $0603                   ; DBDE
    SEC                         ; DBE1
    SBC #$05                    ; DBE2
    STA $06A1                   ; DBE4
    JSR StickBallAtCell         ; DBE7
LDBEA:
    RTS                         ; DBEA
CheckStickFromTopRight:
; top-right quadrant: tests X-5/Y+5
    JSR IsBallTopRight          ; DBEB
    LDA $06A2                   ; DBEE
    BEQ LDC08                   ; DBF1
    LDA $0601                   ; DBF3
    SEC                         ; DBF6
    SBC #$05                    ; DBF7
    STA $06A0                   ; DBF9
    LDA $0603                   ; DBFC
    CLC                         ; DBFF
    ADC #$05                    ; DC00
    STA $06A1                   ; DC02
    JSR StickBallAtCell         ; DC05
LDC08:
    RTS                         ; DC08
IsBallTopLeft:
; $06A2 = 1 when X < $80 and Y < $80
    LDA $0601                   ; DC09
    CMP #$80                    ; DC0C
    BCS LDC1C                   ; DC0E
    LDA $0603                   ; DC10
    CMP #$80                    ; DC13
    BCS LDC1C                   ; DC15
    LDA #$01                    ; DC17
    STA $06A2                   ; DC19
LDC1C:
    RTS                         ; DC1C
IsBallBottomLeft:
; $06A2 = 1 when X < $80 and Y >= $80
    LDA $0601                   ; DC1D
    CMP #$80                    ; DC20
    BCS LDC1C                   ; DC22
    LDA $0603                   ; DC24
    CMP #$80                    ; DC27
    BCC LDC1C                   ; DC29
    LDA #$01                    ; DC2B
    STA $06A2                   ; DC2D
    RTS                         ; DC30
IsBallBottomRight:
; $06A2 = 1 when X >= $80 and Y >= $80
    LDA $0601                   ; DC31
    CMP #$80                    ; DC34
    BCC LDC1C                   ; DC36
    LDA $0603                   ; DC38
    CMP #$80                    ; DC3B
    BCC LDC1C                   ; DC3D
    LDA #$01                    ; DC3F
    STA $06A2                   ; DC41
    RTS                         ; DC44
IsBallTopRight:
; $06A2 = 1 when X >= $80 and Y < $80
    LDA $0601                   ; DC45
    CMP #$80                    ; DC48
    BCC LDC1C                   ; DC4A
    LDA $0603                   ; DC4C
    CMP #$80                    ; DC4F
    BCS LDC1C                   ; DC51
    LDA #$01                    ; DC53
    STA $06A2                   ; DC55
    RTS                         ; DC58
StickBallAtCell:
; if the cell at pixel $06A0/$06A1 is filled: the ball's colour into its own cell $0611 and ring slot, tile queued, ball done ($0610)
    JSR PixelToCell             ; DC59
    LDA $06A1                   ; DC5C
    TAX                         ; DC5F
    LDA $0900,X                 ; DC60
    BEQ LDC7A                   ; DC63
    LDA $0611                   ; DC65
    TAX                         ; DC68
    LDA $0618                   ; DC69
    STA $0900,X                 ; DC6C
    JSR SetBallRingSlot         ; DC6F
    LDA #$01                    ; DC72
    STA $0610                   ; DC74
    JSR DrawBallTile            ; DC77
LDC7A:
    RTS                         ; DC7A
PixelToCell:
; $06A1 = ($06A0-$40)/8 + ($06A1-$48)/8*16
    LDA $06A0                   ; DC7B
    SEC                         ; DC7E
    SBC #$40                    ; DC7F
    LSR A                       ; DC81
    LSR A                       ; DC82
    LSR A                       ; DC83
    STA $06A0                   ; DC84
    LDA $06A1                   ; DC87
    SEC                         ; DC8A
    SBC #$48                    ; DC8B
    LSR A                       ; DC8D
    LSR A                       ; DC8E
    LSR A                       ; DC8F
    ASL A                       ; DC90
    ASL A                       ; DC91
    ASL A                       ; DC92
    ASL A                       ; DC93
    STA $06A1                   ; DC94
    LDA $06A1                   ; DC97
    CLC                         ; DC9A
    ADC $06A0                   ; DC9B
    STA $06A1                   ; DC9E
    RTS                         ; DCA1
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
