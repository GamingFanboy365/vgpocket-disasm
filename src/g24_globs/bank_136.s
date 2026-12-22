; Globs -- bank $136, file $26C000-$26DFFF, CPU $C000-$DFFF
; code 4065 bytes, CPU data 785, graphics 0, untouched 3479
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
; data region $26C12A-$26C12A (unused): a lone RTS after JMP RunGame at $C127: no branch, call or word reaches $C12A
    .byte $60
RunTitleScreen:
; stage 0 until A is pressed
    LDA #$00                    ; C12B
    STA StageStartScrollY       ; C12D
    LDA #$00                    ; C12F
    STA StageStartScrollX       ; C131
    LDA #$00                    ; C133
    JSR LoadStageNumber         ; C135
    JSR ScreenOn                ; C138
    LDA #$00                    ; C13B
    STA SndRequest              ; C13D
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
    STA StageStartScrollY       ; C15B
    LDA #$00                    ; C15D
    STA StageStartScrollX       ; C15F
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
    STA SprChrSetup             ; C177
    JSR SetSpriteChrBanks       ; C179
    LDA #<B134_8565             ; C17C
    STA $04                     ; C17E
    LDA #>B134_8565             ; C180
    STA $05                     ; C182
    JSR LoadPaletteBlocks       ; C184
    JSR ScreenOn                ; C187
LC18A:
    JSR JmpBiosKeyFun           ; C18A
    JSR DrawGameOver            ; C18D
    LDA GameOver                ; C190
    BNE LC1BB                   ; C193
    LDA PadPressed              ; C195
    AND #$80                    ; C197
    BEQ LC1A6                   ; C199
    INC PauseCount              ; C19B
    LDA #$07                    ; C19E
    STA LevelIndex              ; C1A0
    JMP LC1BB                   ; C1A3
LC1A6:
    LDA LevelEntryOff           ; C1A6
    BNE LC1AE                   ; C1A9
    JSR RunLevelEntry           ; C1AB
LC1AE:
    LDA PauseCount              ; C1AE
    AND #$01                    ; C1B1
    BNE LC1BB                   ; C1B3
    JSR JmpClrACTFun            ; C1B5
    JSR UpdatePlay              ; C1B8
LC1BB:
    JSR EndFrame                ; C1BB
    LDA GameOver                ; C1BE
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
    LDA BlinkActive             ; C1D3
    BNE LC1F2                   ; C1D6
    LDA BallInGap               ; C1D8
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
    LDA CellGrid+18             ; C1F3
    BEQ LC1FD                   ; C1F6
    LDA #$01                    ; C1F8
    STA GameOver                ; C1FA
LC1FD:
    LDA CellGrid+34             ; C1FD
    BEQ LC207                   ; C200
    LDA #$01                    ; C202
    STA GameOver                ; C204
LC207:
    LDA CellGrid+29             ; C207
    BEQ LC211                   ; C20A
    LDA #$01                    ; C20C
    STA GameOver                ; C20E
LC211:
    LDA CellGrid+45             ; C211
    BEQ LC21B                   ; C214
    LDA #$01                    ; C216
    STA GameOver                ; C218
LC21B:
    LDA CellGrid+162            ; C21B
LC21E:
    BEQ LC225                   ; C21E
    LDA #$01                    ; C220
    STA GameOver                ; C222
LC225:
    LDA CellGrid+146            ; C225
    BEQ LC22F                   ; C228
    LDA #$01                    ; C22A
    STA GameOver                ; C22C
LC22F:
    LDA CellGrid+173            ; C22F
    BEQ LC239                   ; C232
    LDA #$01                    ; C234
    STA GameOver                ; C236
LC239:
    LDA CellGrid+157            ; C239
    BEQ LC243                   ; C23C
    LDA #$01                    ; C23E
    STA GameOver                ; C240
LC243:
    RTS                         ; C243
DrawGameOver:
; sprite $22 at $80/$60 while $0673 is set
    LDA GameOver                ; C244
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
    STA LevelEntryOff           ; C25C
    LDA #$01                    ; C25F
    STA LevelEntryPending       ; C261
    LDA #$00                    ; C264
    STA LevelIndex              ; C266
    LDA #$00                    ; C269
    STA BlinkActive             ; C26B
    LDA #$01                    ; C26E
    STA BlinkStepPending        ; C270
    LDA #$01                    ; C273
    STA BlinkStepPending+1      ; C275
    LDA #$01                    ; C278
    STA BlinkStepPending+2      ; C27A
    LDA #$00                    ; C27D
    STA GameOver                ; C27F
    LDA #$00                    ; C282
    STA PauseCount              ; C284
    LDA #$00                    ; C287
    STA BallInGap               ; C289
    LDA #$00                    ; C28C
    STA MatchUnits              ; C28E
    LDA #$00                    ; C291
    STA MatchTens               ; C293
    LDA #$00                    ; C296
    STA NeighbourOffset         ; C298
    LDA #$00                    ; C29B
    STA BallDone                ; C29D
    LDA #$01                    ; C2A0
    STA InitByte06C0            ; C2A2
    LDA #$00                    ; C2A5
    STA BallSpeedWhole          ; C2A7
    LDA #$E1                    ; C2AA
    STA BallCornerSpeed         ; C2AC
    LDA #$AF                    ; C2AF
    STA BallCornerSpeed+2       ; C2B1
    LDA #$E1                    ; C2B4
    STA BallCornerSpeed+4       ; C2B6
    LDA #$AF                    ; C2B9
    STA BallCornerSpeed+6       ; C2BB
    LDA #$E1                    ; C2BE
    STA BallCornerSpeed+8       ; C2C0
    LDA #$AF                    ; C2C3
    STA BallCornerSpeed+10      ; C2C5
    LDA #$E1                    ; C2C8
    STA BallCornerSpeed+12      ; C2CA
    LDA #$AF                    ; C2CD
    STA BallCornerSpeed+14      ; C2CF
    LDA #$28                    ; C2D2
    STA BallCornerPos           ; C2D4
    LDA #$38                    ; C2D7
    STA BallCornerPos+1         ; C2D9
    LDA #$28                    ; C2DC
    STA BallCornerPos+2         ; C2DE
    LDA #$B8                    ; C2E1
    STA BallCornerPos+3         ; C2E3
    LDA #$D8                    ; C2E6
    STA BallCornerPos+4         ; C2E8
    LDA #$B8                    ; C2EB
    STA BallCornerPos+5         ; C2ED
    LDA #$D8                    ; C2F0
    STA BallCornerPos+6         ; C2F2
    LDA #$38                    ; C2F5
    STA BallCornerPos+7         ; C2F7
    LDA #$01                    ; C2FA
    STA NeedNewBall             ; C2FC
    LDA #$00                    ; C2FF
    STA Ring0TimerR             ; C301
    LDA #$00                    ; C304
    STA Ring0TimerL             ; C306
    LDA #$00                    ; C309
    STA Ring1TimerR             ; C30B
    LDA #$00                    ; C30E
    STA Ring1TimerL             ; C310
    LDA #$00                    ; C313
    STA Ring2TimerR             ; C315
    LDA #$00                    ; C318
    STA Ring2TimerL             ; C31A
    LDA #$00                    ; C31D
    STA Ring3TimerR             ; C31F
    LDA #$00                    ; C322
    STA Ring3TimerL             ; C324
    LDA #$00                    ; C327
    STA Ring4TimerR             ; C329
    LDA #$00                    ; C32C
    STA Ring4TimerL             ; C32E
    LDY #$00                    ; C331
LC333:
    LDA #$00                    ; C333
    STA Ring0Slots,Y            ; C335
    INY                         ; C338
    CPY #$FF                    ; C339
    BCC LC333                   ; C33B
    LDY #$00                    ; C33D
LC33F:
    LDA #$00                    ; C33F
    STA CellGrid,Y              ; C341
    INY                         ; C344
    CPY #$F0                    ; C345
    BCC LC33F                   ; C347
    LDY #$00                    ; C349
LC34B:
    LDA #$00                    ; C34B
    STA Ring0Redraw,Y           ; C34D
    INY                         ; C350
    CPY #$50                    ; C351
    BCC LC34B                   ; C353
    RTS                         ; C355
UpdateBall:
; SpawnBall when $0624 asks for a new ball, else MoveBall
    LDA NeedNewBall             ; C356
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
    STA BallPatternPick         ; C36D
    LDA BallPatternPick         ; C370
    CMP BallPatternCount        ; C373
    BCS SpawnBall               ; C376
    LDA BallPatternPick         ; C378
    ASL A                       ; C37B
    ASL A                       ; C37C
    STA BallPatternOffset       ; C37D
    LDY BallPatternOffset       ; C380
    LDA LD143,Y                 ; C383
    STA BallCornerColour        ; C386
    INY                         ; C389
    LDA LD143,Y                 ; C38A
    STA BallCornerColour+1      ; C38D
    INY                         ; C390
    LDA LD143,Y                 ; C391
    STA BallCornerColour+2      ; C394
    INY                         ; C397
    LDA LD143,Y                 ; C398
    STA BallCornerColour+3      ; C39B
    LDA #$00                    ; C39E
    STA NeedNewBall             ; C3A0
    LDA $5500                   ; C3A3
    RTS                         ; C3A6
MoveBall:
; moves the ball of the first corner whose colour ($0620-$0623) is not 0
    LDA BallCornerColour        ; C3A7
    BEQ LC3B2                   ; C3AA
    JSR MoveBallTopLeft         ; C3AC
    JMP LC3D3                   ; C3AF
LC3B2:
    LDA BallCornerColour+1      ; C3B2
    BEQ LC3BD                   ; C3B5
    JSR MoveBallBottomLeft      ; C3B7
    JMP LC3D3                   ; C3BA
LC3BD:
    LDA BallCornerColour+2      ; C3BD
    BEQ LC3C8                   ; C3C0
    JSR MoveBallBottomRight     ; C3C2
    JMP LC3D3                   ; C3C5
LC3C8:
    LDA BallCornerColour+3      ; C3C8
    BEQ LC3D3                   ; C3CB
    JSR MoveBallTopRight        ; C3CD
    JMP LC3D3                   ; C3D0
LC3D3:
    RTS                         ; C3D3
MoveBallTopLeft:
; StepBallTopLeft; when the ball is done ($0610) resets it to $28/$38 and asks for a new one
    JSR StepBallTopLeft         ; C3D4
    LDA BallDone                ; C3D7
    BEQ LC3F5                   ; C3DA
    LDA #$00                    ; C3DC
    STA BallDone                ; C3DE
    LDA #$01                    ; C3E1
    STA NeedNewBall             ; C3E3
    LDA #$00                    ; C3E6
    STA BallCornerColour        ; C3E8
    LDA #$28                    ; C3EB
    STA BallCornerPos           ; C3ED
    LDA #$38                    ; C3F0
    STA BallCornerPos+1         ; C3F2
LC3F5:
    RTS                         ; C3F5
MoveBallBottomLeft:
; StepBallBottomLeft; when done resets it to $28/$B8
    JSR StepBallBottomLeft      ; C3F6
    LDA BallDone                ; C3F9
    BEQ LC412                   ; C3FC
    LDA #$01                    ; C3FE
    STA NeedNewBall             ; C400
    LDA #$00                    ; C403
    STA BallCornerColour+1      ; C405
    LDA #$28                    ; C408
    STA BallCornerPos+2         ; C40A
    LDA #$B8                    ; C40D
    STA BallCornerPos+3         ; C40F
LC412:
    RTS                         ; C412
MoveBallBottomRight:
; StepBallBottomRight; when done resets it to $D8/$B8
    JSR StepBallBottomRight     ; C413
    LDA BallDone                ; C416
    BEQ LC42F                   ; C419
    LDA #$01                    ; C41B
    STA NeedNewBall             ; C41D
    LDA #$00                    ; C420
    STA BallCornerColour+2      ; C422
    LDA #$D8                    ; C425
    STA BallCornerPos+4         ; C427
    LDA #$B8                    ; C42A
    STA BallCornerPos+5         ; C42C
LC42F:
    RTS                         ; C42F
MoveBallTopRight:
; StepBallTopRight; when done resets it to $D8/$38
    JSR StepBallTopRight        ; C430
    LDA BallDone                ; C433
    BEQ LC44C                   ; C436
    LDA #$01                    ; C438
    STA NeedNewBall             ; C43A
    LDA #$00                    ; C43D
    STA BallCornerColour+3      ; C43F
    LDA #$D8                    ; C442
    STA BallCornerPos+6         ; C444
    LDA #$38                    ; C447
    STA BallCornerPos+7         ; C449
LC44C:
    RTS                         ; C44C
DrawBall:
; DrawSpriteAt with sprite $0600 at $0601/$0603
    LDA #$04                    ; C44D
    STA Addr8000Bank            ; C44F
    JSR MapRom8000              ; C451
    LDA BallSprite              ; C454
    LDX BallX                   ; C457
    LDY BallY                   ; C45A
    JSR DrawSpriteAt            ; C45D
    RTS                         ; C460
StepBallTopLeft:
; sprite = (colour-1)*4; at X $74 SettleBallInnerTopLeft; else tests the cluster and moves X+ and Y+ by the 8.8 speeds
    LDA BallCornerColour        ; C461
    STA BallSpriteWork          ; C464
    DEC BallSpriteWork          ; C467
    LDA BallSpriteWork          ; C46A
    ASL A                       ; C46D
    ASL A                       ; C46E
    STA BallSpriteWork          ; C46F
    LDA #$00                    ; C472
    CLC                         ; C474
    ADC BallSpriteWork          ; C475
    STA BallSprite              ; C478
    LDA BallCornerPos           ; C47B
    STA BallX                   ; C47E
    LDA BallCornerPos+1         ; C481
    STA BallY                   ; C484
    LDA BallX                   ; C487
    CMP #$74                    ; C48A
    BCC LC499                   ; C48C
    LDA #$01                    ; C48E
    STA BallDone                ; C490
    JSR SettleBallInnerTopLeft  ; C493
    JMP LC4E1                   ; C496
LC499:
    LDA BallCornerColour        ; C499
    STA BallColour              ; C49C
    JSR SetNoCollideFlag        ; C49F
    LDA BallInGap               ; C4A2
    BNE LC4AF                   ; C4A5
    JSR CheckBallInArena        ; C4A7
    LDA BallDone                ; C4AA
    BNE LC4E1                   ; C4AD
LC4AF:
    LDA BallCornerFrac          ; C4AF
    CLC                         ; C4B2
    ADC BallCornerSpeed         ; C4B3
    STA BallCornerFrac          ; C4B6
    LDA BallCornerPos           ; C4B9
    ADC BallSpeedWhole          ; C4BC
    STA BallCornerPos           ; C4BF
    LDA BallCornerFrac+3        ; C4C2
    CLC                         ; C4C5
    ADC BallCornerSpeed+3       ; C4C6
    STA BallCornerFrac+3        ; C4C9
    LDA BallCornerFrac+2        ; C4CC
    ADC BallCornerSpeed+2       ; C4CF
    STA BallCornerFrac+2        ; C4D2
    LDA BallCornerPos+1         ; C4D5
    ADC BallSpeedWhole          ; C4D8
    STA BallCornerPos+1         ; C4DB
    JSR DrawBall                ; C4DE
LC4E1:
    RTS                         ; C4E1
StepBallBottomLeft:
; the same moving X+ and Y-; settles with SettleBallInnerBottomLeft
    LDA BallCornerColour+1      ; C4E2
    STA BallSpriteWork          ; C4E5
    DEC BallSpriteWork          ; C4E8
    LDA BallSpriteWork          ; C4EB
    ASL A                       ; C4EE
    ASL A                       ; C4EF
    STA BallSpriteWork          ; C4F0
    LDA #$00                    ; C4F3
    CLC                         ; C4F5
    ADC BallSpriteWork          ; C4F6
    STA BallSprite              ; C4F9
    LDA BallCornerPos+2         ; C4FC
    STA BallX                   ; C4FF
    LDA BallCornerPos+3         ; C502
    STA BallY                   ; C505
    LDA BallX                   ; C508
    CMP #$74                    ; C50B
    BCC LC51A                   ; C50D
    LDA #$01                    ; C50F
    STA BallDone                ; C511
    JSR SettleBallInnerBottomLeft; C514
    JMP LC562                   ; C517
LC51A:
    LDA BallCornerColour+1      ; C51A
    STA BallColour              ; C51D
    JSR SetNoCollideFlag        ; C520
    LDA BallInGap               ; C523
    BNE LC530                   ; C526
    JSR CheckBallInArena        ; C528
    LDA BallDone                ; C52B
    BNE LC562                   ; C52E
LC530:
    LDA BallCornerFrac+4        ; C530
    CLC                         ; C533
    ADC BallCornerSpeed+4       ; C534
    STA BallCornerFrac+4        ; C537
    LDA BallCornerPos+2         ; C53A
    ADC BallSpeedWhole          ; C53D
    STA BallCornerPos+2         ; C540
    LDA BallCornerFrac+7        ; C543
    SEC                         ; C546
    SBC BallCornerSpeed+7       ; C547
    STA BallCornerFrac+7        ; C54A
    LDA BallCornerFrac+6        ; C54D
    SBC BallCornerSpeed+6       ; C550
    STA BallCornerFrac+6        ; C553
    LDA BallCornerPos+3         ; C556
    SBC BallSpeedWhole          ; C559
    STA BallCornerPos+3         ; C55C
    JSR DrawBall                ; C55F
LC562:
    RTS                         ; C562
StepBallBottomRight:
; the same moving X- and Y- from the right; settles below X $8C with SettleBallInnerBottomRight
    LDA BallCornerColour+2      ; C563
    STA BallSpriteWork          ; C566
    DEC BallSpriteWork          ; C569
    LDA BallSpriteWork          ; C56C
    ASL A                       ; C56F
    ASL A                       ; C570
    STA BallSpriteWork          ; C571
    LDA #$00                    ; C574
    CLC                         ; C576
    ADC BallSpriteWork          ; C577
    STA BallSprite              ; C57A
    LDA BallCornerPos+4         ; C57D
    STA BallX                   ; C580
    LDA BallCornerPos+5         ; C583
    STA BallY                   ; C586
    LDA BallX                   ; C589
    CMP #$8C                    ; C58C
    BCS LC59B                   ; C58E
    LDA #$01                    ; C590
    STA BallDone                ; C592
    JSR SettleBallInnerBottomRight; C595
    JMP LC5E3                   ; C598
LC59B:
    LDA BallCornerColour+2      ; C59B
    STA BallColour              ; C59E
    JSR SetNoCollideFlag        ; C5A1
    LDA BallInGap               ; C5A4
    BNE LC5B1                   ; C5A7
    JSR CheckBallInArena        ; C5A9
    LDA BallDone                ; C5AC
    BNE LC5E3                   ; C5AF
LC5B1:
    LDA BallCornerFrac+8        ; C5B1
    SEC                         ; C5B4
    SBC BallCornerSpeed+8       ; C5B5
    STA BallCornerFrac+8        ; C5B8
    LDA BallCornerPos+4         ; C5BB
    SBC BallSpeedWhole          ; C5BE
    STA BallCornerPos+4         ; C5C1
    LDA BallCornerFrac+11       ; C5C4
    SEC                         ; C5C7
    SBC BallCornerSpeed+11      ; C5C8
    STA BallCornerFrac+11       ; C5CB
    LDA BallCornerFrac+10       ; C5CE
    SBC BallCornerSpeed+10      ; C5D1
    STA BallCornerFrac+10       ; C5D4
    LDA BallCornerPos+5         ; C5D7
    SBC BallSpeedWhole          ; C5DA
    STA BallCornerPos+5         ; C5DD
    JSR DrawBall                ; C5E0
LC5E3:
    RTS                         ; C5E3
StepBallTopRight:
; the same moving X- and Y+; settles with SettleBallInnerTopRight
    LDA BallCornerColour+3      ; C5E4
    STA BallSpriteWork          ; C5E7
    DEC BallSpriteWork          ; C5EA
    LDA BallSpriteWork          ; C5ED
    ASL A                       ; C5F0
    ASL A                       ; C5F1
    STA BallSpriteWork          ; C5F2
    LDA #$00                    ; C5F5
    CLC                         ; C5F7
    ADC BallSpriteWork          ; C5F8
    STA BallSprite              ; C5FB
    LDA BallCornerPos+6         ; C5FE
    STA BallX                   ; C601
    LDA BallCornerPos+7         ; C604
    STA BallY                   ; C607
    LDA BallX                   ; C60A
    CMP #$8C                    ; C60D
    BCS LC61C                   ; C60F
    LDA #$01                    ; C611
    STA BallDone                ; C613
    JSR SettleBallInnerTopRight ; C616
    JMP LC664                   ; C619
LC61C:
    LDA BallCornerColour+3      ; C61C
    STA BallColour              ; C61F
    JSR SetNoCollideFlag        ; C622
    LDA BallInGap               ; C625
    BNE LC632                   ; C628
    JSR CheckBallInArena        ; C62A
    LDA BallDone                ; C62D
    BNE LC664                   ; C630
LC632:
    LDA BallCornerFrac+12       ; C632
    SEC                         ; C635
    SBC BallCornerSpeed+12      ; C636
    STA BallCornerFrac+12       ; C639
    LDA BallCornerPos+6         ; C63C
    SBC BallSpeedWhole          ; C63F
    STA BallCornerPos+6         ; C642
    LDA BallCornerFrac+15       ; C645
    CLC                         ; C648
    ADC BallCornerSpeed+15      ; C649
    STA BallCornerFrac+15       ; C64C
    LDA BallCornerFrac+14       ; C64F
    ADC BallCornerSpeed+14      ; C652
    STA BallCornerFrac+14       ; C655
    LDA BallCornerPos+7         ; C658
    ADC BallSpeedWhole          ; C65B
    STA BallCornerPos+7         ; C65E
    JSR DrawBall                ; C661
LC664:
    RTS                         ; C664
CheckBallInArena:
; MatchOrStickBall when the ball's X ($0601) is $48-$B7
    LDA BallX                   ; C665
    STA BallXCopy               ; C668
    LDA BallXCopy               ; C66B
    CMP #$48                    ; C66E
    BCS LC675                   ; C670
    JMP LC685                   ; C672
LC675:
    LDA BallX                   ; C675
    STA BallXCopy               ; C678
    LDA BallXCopy               ; C67B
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
    STA NeighbourOffset         ; C68E
    INY                         ; C691
    CPY #$0A                    ; C692
    BCS LC6FF                   ; C694
    LDA NeighbourBase           ; C696
    STA MatchCell               ; C699
    LDA MatchCell               ; C69C
    CLC                         ; C69F
    ADC NeighbourOffset         ; C6A0
    STA MatchCell               ; C6A3
    LDA MatchCell               ; C6A6
    TAX                         ; C6A9
    LDA CellGrid,X              ; C6AA
    STA MatchCellColour         ; C6AD
    LDA MatchCellColour         ; C6B0
    STA MatchColourDiff         ; C6B3
    LDA MatchColourDiff         ; C6B6
    SEC                         ; C6B9
    SBC BallColour              ; C6BA
    STA MatchColourDiff         ; C6BD
    LDA MatchColourDiff         ; C6C0
    BNE LC68B                   ; C6C3
    LDA #$00                    ; C6C5
    STA CellGrid,X              ; C6C7
    JSR SetUpMatchBlink         ; C6CA
    JSR ClearMatchedRingSlot    ; C6CD
    LDA #$01                    ; C6D0
    STA BallDone                ; C6D2
    JSR AddMatchToCounter       ; C6D5
    LDA #$01                    ; C6D8
    STA BlinkActive             ; C6DA
    JMP LC702                   ; C6DD
; data region $26C6E0-$26C6FE (unused): code block after JMP $C702 at $C6DD in MatchOrStickBall: if the ball's cell $0900+$0611 is filled, JSR $CAC0 + $C76E (ball X $0601 < $74) or JSR $CAE6 + $C780, then JMP $C702; nothing reaches $C6E0 (no branch, call, word or immediate pair; the label $C6FF is reached by BCS at $C694)
    .byte $AD,$11,$06,$AA,$BD,$00,$09,$F0,$16,$AD,$01,$06,$C9,$74,$B0,$09
    .byte $20,$C0,$CA,$20,$6E,$C7,$4C,$02,$C7,$20,$E6,$CA,$20,$80,$C7
LC6FF:
    JSR StickBall               ; C6FF
LC702:
    RTS                         ; C702
GetBallCell:
; ball X/Y ($0601/$0603) -> cell (X-$40)/8 + (Y-$48)/8*16 in $0611; $0613 = cell - $11
    LDA BallX                   ; C703
    STA BallCell                ; C706
    LDA BallCell                ; C709
    SEC                         ; C70C
    SBC #$40                    ; C70D
    LSR A                       ; C70F
    LSR A                       ; C710
    LSR A                       ; C711
    STA BallCell                ; C712
    LDA BallY                   ; C715
    STA BallCellRow             ; C718
    LDA BallCellRow             ; C71B
    SEC                         ; C71E
    SBC #$48                    ; C71F
    STA BallCellRow             ; C721
    LDA BallCellRow             ; C724
    LSR A                       ; C727
    LSR A                       ; C728
    LSR A                       ; C729
    STA BallCellRow             ; C72A
    LDA BallCellRow             ; C72D
    ASL A                       ; C730
    ASL A                       ; C731
    ASL A                       ; C732
    ASL A                       ; C733
    STA BallCellRow             ; C734
    LDA BallCell                ; C737
    CLC                         ; C73A
    ADC BallCellRow             ; C73B
    STA BallCell                ; C73E
    LDA BallCell                ; C741
    STA NeighbourBase           ; C744
    LDA NeighbourBase           ; C747
    SEC                         ; C74A
    SBC #$11                    ; C74B
    STA NeighbourBase           ; C74D
    RTS                         ; C750
ClearMatchedRingSlot:
; ring slot (table $D1B4) of the matched cell $0614 = 0
    LDA MatchCell               ; C751
    TAX                         ; C754
    LDA LD1B4,X                 ; C755
    TAY                         ; C758
    LDA #$00                    ; C759
    STA Ring0Slots,Y            ; C75B
    RTS                         ; C75E
SetBallRingSlot:
; ring slot (table $D1B4) of the ball's cell $0611 = colour $0618
    LDA BallCell                ; C75F
    TAX                         ; C762
    LDA LD1B4,X                 ; C763
    TAY                         ; C766
    LDA BallColour              ; C767
    STA Ring0Slots,Y            ; C76A
    RTS                         ; C76D
; data region $26C76E-$26C76E (unused): bank 136 $C76E: first byte (LDA opcode) of the routine at $C76E (LDA $0611 / SEC / SBC #$01 / TAX ...: colour $0618 into the ring slot of the cell left of the ball's cell), whose only caller is JSR $C76E at $C6F3 in the code block $C6E0-$C6FE after JMP $C702 at $C6DD, which nothing reaches: no JSR/JMP operand or branch from outside gives an instruction address in $C6E0-$C6FE, and no pointer word or lo/hi immediate pair in banks 130-137 gives its entry $C6E0; no other JSR/JMP operand, branch, pointer word or lo/hi immediate pair gives $C76E; the read flag in the log is only the discarded read after the RTS at $C76D; the bytes after it are noted at $C76F
    .byte $AD
; data region $26C76F-$26C797 (unused): routines $C76E and $C780 (colour $0618 into the ring slot, table $D1B4, of the cell left / right of the ball's cell $0611) and the start of $C792 (queue tile 0 at the PPU address of the matched cell $0614, tables $D274/$D334, JSR $E8F3); $C76E and $C780 are called only from the dead block at $C6E0, and nothing calls $C792 (no JSR/JMP operand, word or immediate pair)
    .byte $11,$06,$38,$E9,$01,$AA,$BD,$B4,$D1,$A8,$AD,$18,$06,$99,$00,$0B
    .byte $60,$AD,$11,$06,$18,$69,$01,$AA,$BD,$B4,$D1,$A8,$AD,$18,$06,$99
    .byte $00,$0B,$60,$AD,$14,$06,$AA,$A9,$00,$85,$04,$A9,$04,$85,$05,$BD
    .byte $74,$D2,$85,$02,$BD,$34,$D3,$85,$03,$A9,$01,$85,$06,$A9,$01,$85
    .byte $07,$20,$F3,$E8,$60
DrawBallTile:
; queues the colour $0618 tile at the PPU address of cell $0611 (tables $D274/$D334)
    LDA BallCell                ; C7B4
    TAX                         ; C7B7
    LDA BallColour              ; C7B8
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
    LDA BallCornerColour        ; C7D7
    STA CellGrid+86             ; C7DA
    LDA BallCornerColour        ; C7DD
    STA Ring0Slots+7            ; C7E0
    LDA BallCornerColour        ; C7E3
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
    LDA BallCornerColour+1      ; C800
    STA CellGrid+102            ; C803
    LDA BallCornerColour+1      ; C806
    STA Ring0Slots+6            ; C809
    LDA BallCornerColour+1      ; C80C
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
    LDA BallCornerColour+2      ; C829
    STA CellGrid+105            ; C82C
    LDA BallCornerColour+2      ; C82F
    STA Ring0Slots+3            ; C832
    LDA BallCornerColour+2      ; C835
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
    LDA BallCornerColour+3      ; C852
    STA CellGrid+89             ; C855
    LDA BallCornerColour+3      ; C858
    STA Ring0Slots+2            ; C85B
    LDA BallCornerColour+3      ; C85E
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
    STA SndRequest              ; C87D
    INC MatchUnits              ; C880
    JSR DrawCounterUnits        ; C883
    LDA MatchUnits              ; C886
    STA MatchUnitsCopy          ; C889
    LDA MatchUnitsCopy          ; C88C
    CMP #$0A                    ; C88F
    BCC LC8A4                   ; C891
    INC MatchTens               ; C893
    LDA MatchTens               ; C896
    STA LevelIndex              ; C899
    LDA #$00                    ; C89C
    STA MatchUnits              ; C89E
    JSR DrawCounterTens         ; C8A1
LC8A4:
    RTS                         ; C8A4
DrawCounterUnits:
; queues the digit tile for $0627 at PPU $0091
    LDA MatchUnits              ; C8A5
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
    LDA MatchTens               ; C8C6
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
    STA BallInGap               ; C8E9
    LDA BallX                   ; C8EC
    CMP #$6E                    ; C8EF
    BCS LC8F6                   ; C8F1
    JMP LC91B                   ; C8F3
LC8F6:
    LDA BallX                   ; C8F6
    CMP #$72                    ; C8F9
    BCS LC905                   ; C8FB
    LDA #$01                    ; C8FD
    STA BallInGap               ; C8FF
    JMP LC91B                   ; C902
LC905:
    LDA BallX                   ; C905
    CMP #$8E                    ; C908
    BCS LC90F                   ; C90A
    JMP LC91B                   ; C90C
LC90F:
    LDA BallX                   ; C90F
    CMP #$92                    ; C912
    BCS LC91B                   ; C914
    LDA #$01                    ; C916
    STA BallInGap               ; C918
LC91B:
    RTS                         ; C91B
UpdateMatchBlink:
; one of six blink steps (flags $0686-$068A) on the two matched cells
    LDA BlinkActive             ; C91C
    BEQ LC95B                   ; C91F
    LDA BlinkStepPending        ; C921
    BEQ LC92C                   ; C924
    JSR BlinkMatchStep1         ; C926
    JMP LC95B                   ; C929
LC92C:
    LDA BlinkStepPending+1      ; C92C
    BEQ LC937                   ; C92F
    JSR BlinkMatchStep2         ; C931
    JMP LC95B                   ; C934
LC937:
    LDA BlinkStepPending+2      ; C937
    BEQ LC942                   ; C93A
    JSR BlinkMatchStep3         ; C93C
    JMP LC95B                   ; C93F
LC942:
    LDA BlinkStepPending+3      ; C942
    BEQ LC94D                   ; C945
    JSR BlinkMatchStep4         ; C947
    JMP LC95B                   ; C94A
LC94D:
    LDA BlinkStepPending+4      ; C94D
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
    STA LevelEntryPending       ; C95E
    LDA MatchCell               ; C961
    TAX                         ; C964
    LDA LD1B4,X                 ; C965
    TAY                         ; C968
    LDA Ring0Slots,Y            ; C969
    STA BlinkMatchColour        ; C96C
    LDA LD274,X                 ; C96F
    STA BlinkMatchPpuLo         ; C972
    LDA LD334,X                 ; C975
    STA BlinkMatchPpuHi         ; C978
    LDA BallCell                ; C97B
    TAX                         ; C97E
    LDA LD274,X                 ; C97F
    STA BlinkBallPpuLo          ; C982
    LDA LD334,X                 ; C985
    STA BlinkBallPpuHi          ; C988
    LDA BallColour              ; C98B
    STA BlinkBallColour         ; C98E
    RTS                         ; C991
BlinkMatchStep1:
; ball colour tile at the ball's cell
    LDA BlinkBallColour         ; C992
    STA $04                     ; C995
    LDA #$04                    ; C997
    STA $05                     ; C999
    LDA BlinkBallPpuLo          ; C99B
    STA $02                     ; C99E
    LDA BlinkBallPpuHi          ; C9A0
    STA $03                     ; C9A3
    JSR QueueScreenBlock        ; C9A5
    LDA #$00                    ; C9A8
    STA BlinkStepPending        ; C9AA
    RTS                         ; C9AD
BlinkMatchStep2:
; blank tiles at both cells
    LDA #$00                    ; C9AE
    STA $04                     ; C9B0
    LDA #$04                    ; C9B2
    STA $05                     ; C9B4
    LDA BlinkBallPpuLo          ; C9B6
    STA $02                     ; C9B9
    LDA BlinkBallPpuHi          ; C9BB
    STA $03                     ; C9BE
    JSR QueueScreenBlock        ; C9C0
    LDA #$00                    ; C9C3
    STA $04                     ; C9C5
    LDA #$04                    ; C9C7
    STA $05                     ; C9C9
    LDA BlinkMatchPpuLo         ; C9CB
    STA $02                     ; C9CE
    LDA BlinkMatchPpuHi         ; C9D0
    STA $03                     ; C9D3
    JSR QueueScreenBlock        ; C9D5
    LDA #$00                    ; C9D8
    STA BlinkStepPending+1      ; C9DA
    RTS                         ; C9DD
BlinkMatchStep3:
; both colour tiles
    LDA BlinkBallColour         ; C9DE
    STA $04                     ; C9E1
    LDA #$04                    ; C9E3
    STA $05                     ; C9E5
    LDA BlinkBallPpuLo          ; C9E7
    STA $02                     ; C9EA
    LDA BlinkBallPpuHi          ; C9EC
    STA $03                     ; C9EF
    JSR QueueScreenBlock        ; C9F1
    LDA BlinkMatchColour        ; C9F4
    STA $04                     ; C9F7
    LDA #$04                    ; C9F9
    STA $05                     ; C9FB
    LDA BlinkMatchPpuLo         ; C9FD
    STA $02                     ; CA00
    LDA BlinkMatchPpuHi         ; CA02
    STA $03                     ; CA05
    JSR QueueScreenBlock        ; CA07
    LDA #$00                    ; CA0A
    STA BlinkStepPending+2      ; CA0C
    RTS                         ; CA0F
BlinkMatchStep4:
; blank tiles at both cells
    LDA #$00                    ; CA10
    STA $04                     ; CA12
    LDA #$04                    ; CA14
    STA $05                     ; CA16
    LDA BlinkBallPpuLo          ; CA18
    STA $02                     ; CA1B
    LDA BlinkBallPpuHi          ; CA1D
    STA $03                     ; CA20
    JSR QueueScreenBlock        ; CA22
    LDA #$00                    ; CA25
    STA $04                     ; CA27
    LDA #$04                    ; CA29
    STA $05                     ; CA2B
    LDA BlinkMatchPpuLo         ; CA2D
    STA $02                     ; CA30
    LDA BlinkMatchPpuHi         ; CA32
    STA $03                     ; CA35
    JSR QueueScreenBlock        ; CA37
    LDA #$00                    ; CA3A
    STA BlinkStepPending+3      ; CA3C
    RTS                         ; CA3F
BlinkMatchStep5:
; both colour tiles
    LDA BlinkBallColour         ; CA40
    STA $04                     ; CA43
    LDA #$04                    ; CA45
    STA $05                     ; CA47
    LDA BlinkBallPpuLo          ; CA49
    STA $02                     ; CA4C
    LDA BlinkBallPpuHi          ; CA4E
    STA $03                     ; CA51
    JSR QueueScreenBlock        ; CA53
    LDA BlinkMatchColour        ; CA56
    STA $04                     ; CA59
    LDA #$04                    ; CA5B
    STA $05                     ; CA5D
    LDA BlinkMatchPpuLo         ; CA5F
    STA $02                     ; CA62
    LDA BlinkMatchPpuHi         ; CA64
    STA $03                     ; CA67
    JSR QueueScreenBlock        ; CA69
    LDA #$00                    ; CA6C
    STA BlinkStepPending+4      ; CA6E
    RTS                         ; CA71
BlinkMatchEnd:
; blank tiles at both cells, ends the blink ($068B = 0), re-arms the steps and the level check ($0691 = 1)
    LDA #$00                    ; CA72
    STA $04                     ; CA74
    LDA #$04                    ; CA76
    STA $05                     ; CA78
    LDA BlinkBallPpuLo          ; CA7A
    STA $02                     ; CA7D
    LDA BlinkBallPpuHi          ; CA7F
    STA $03                     ; CA82
    JSR QueueScreenBlock        ; CA84
    LDA #$00                    ; CA87
    STA $04                     ; CA89
    LDA #$04                    ; CA8B
    STA $05                     ; CA8D
    LDA BlinkMatchPpuLo         ; CA8F
    STA $02                     ; CA92
    LDA BlinkMatchPpuHi         ; CA94
    STA $03                     ; CA97
    JSR QueueScreenBlock        ; CA99
    LDA #$00                    ; CA9C
    STA BlinkActive             ; CA9E
    LDA #$01                    ; CAA1
    STA BlinkStepPending        ; CAA3
    LDA #$01                    ; CAA6
    STA BlinkStepPending+1      ; CAA8
    LDA #$01                    ; CAAB
    STA BlinkStepPending+2      ; CAAD
    LDA #$01                    ; CAB0
    STA BlinkStepPending+3      ; CAB2
    LDA #$01                    ; CAB5
    STA BlinkStepPending+4      ; CAB7
    LDA #$01                    ; CABA
    STA LevelEntryPending       ; CABC
    RTS                         ; CABF
; data region $26CAC0-$26CAC0 (unused): bank 136 $CAC0: first byte (LDA opcode) of the routine at $CAC0 (LDA $0611 / SEC / SBC #$01 / TAX ...: queues colour $0618 at the PPU address of cell $0611 - 1), whose only caller is JSR $CAC0 at $C6F0 in the code block $C6E0-$C6FE after JMP $C702 at $C6DD, which nothing reaches: no JSR/JMP operand or branch from outside gives an instruction address in $C6E0-$C6FE, and no pointer word or lo/hi immediate pair in banks 130-137 gives its entry $C6E0; no other JSR/JMP operand, branch, pointer word or lo/hi immediate pair gives $CAC0; the read flag in the log is only the discarded read after the RTS at $CABF; the bytes after it are noted at $CAC1
    .byte $AD
; data region $26CAC1-$26CAC5 (unused): part of the routine at $CAC0 (queue colour $0618 at the PPU address of cell $0611 - 1, tables $D274/$D334, JSR $E8F3), called only from the dead block at $C6E0 (JSR $CAC0 at $C6F0)
    .byte $11,$06,$38,$E9,$01,$AA,$AD,$18,$06,$85,$04,$A9,$04,$85,$05,$BD
    .byte $74,$D2,$85,$02,$BD,$34,$D3,$85,$03,$A9,$01,$85,$06,$A9,$01,$85
    .byte $07,$20,$F3,$E8,$60,$AD
; data region $26CAE7-$26CAEB (unused): part of the routine at $CAE6 (the same for cell $0611 + 1), called only from the dead block at $C6E0 (JSR $CAE6 at $C6F9)
    .byte $11,$06,$18,$69,$01,$AA,$AD,$18,$06,$85,$04,$A9,$04,$85,$05,$BD
    .byte $74,$D2,$85,$02,$BD,$34,$D3,$85,$03,$A9,$01,$85,$06,$A9,$01,$85
    .byte $07,$20,$F3,$E8
    RTS                         ; CB0B
    .byte $00,$00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF,$DB,$FF,$D5,$FF
    .byte $CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF,$AA,$FF,$A4,$FF
    .byte $9F,$FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF,$82,$FF,$7D,$FF,$78,$FF
    .byte $72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF,$59,$FF,$55,$FF,$50,$FF
    .byte $4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF,$37,$FF,$33,$FF,$2F,$FF
    .byte $2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF,$1C,$FF,$19,$FF,$16,$FF
    .byte $14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF,$08,$FF,$07,$FF
    .byte $05,$FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF,$01,$FF,$01,$FF,$01,$FF
    .byte $00,$FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF,$02,$FF,$03,$FF,$04,$FF
    .byte $05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF,$0D,$FF,$0F,$FF,$12,$FF
    .byte $14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF,$22,$FF,$25,$FF,$28,$FF
    .byte $2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF,$3F,$FF,$43,$FF,$47,$FF
    .byte $4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF,$63,$FF,$68,$FF,$6D,$FF
    .byte $72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF,$8D,$FF,$93,$FF,$99,$FF
    .byte $9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF,$C2,$FF,$C8,$FF
    .byte $CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF,$F4,$FF,$FA,$FF
    .byte $00,$00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00,$2B,$00
    .byte $31,$00,$38,$00,$3E,$00,$44,$00,$4A,$00,$50,$00,$56,$00,$5C,$00
    .byte $61,$00,$67,$00,$6D,$00,$73,$00,$78,$00,$7E,$00,$83,$00,$88,$00
    .byte $8E,$00,$93,$00,$98,$00,$9D,$00,$A2,$00,$A7,$00,$AB,$00,$B0,$00
    .byte $B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5,$00,$C9,$00,$CD,$00,$D1,$00
    .byte $D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1,$00,$E4,$00,$E7,$00,$EA,$00
    .byte $EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4,$00,$F6,$00,$F8,$00,$F9,$00
    .byte $FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE,$00,$FF,$00,$FF,$00,$FF,$00
; data region $26CC8C-$26CC8D (unused): entry 192 ($0100) of the 256-word sine table at $CB0C (library math data, the same bytes as Pool Pro's table at file $21E001; all other entries match identified copies); nothing in Globs refers to $CB0C-$D04C (no absolute operand, word or immediate pair in banks 135-137)
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
; data region $26CD0C-$26CD0D (unused): entry 0 ($0100) of the 256-word cosine table at $CD0C that follows the sine table (the rest match identified copies); nothing in Globs refers to it
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
    .byte $00,$00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF,$DB,$FF,$D5,$FF
    .byte $CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF,$AA,$FF,$A4,$FF
    .byte $9F,$FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF,$82,$FF,$7D,$FF,$78,$FF
    .byte $72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF,$59,$FF,$55,$FF,$50,$FF
    .byte $4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF,$37,$FF,$33,$FF,$2F,$FF
    .byte $2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF,$1C,$FF,$19,$FF,$16,$FF
    .byte $14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF,$08,$FF,$07,$FF
    .byte $05,$FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF,$01,$FF,$01,$FF,$01,$FF
    .byte $00,$FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF,$02,$FF,$03,$FF,$04,$FF
    .byte $05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF,$0D,$FF,$0F,$FF,$12,$FF
    .byte $14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF,$22,$FF,$25,$FF,$28,$FF
    .byte $2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF,$3F,$FF,$43,$FF,$47,$FF
    .byte $4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF,$63,$FF,$68,$FF,$6D,$FF
    .byte $72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF,$8D,$FF,$93,$FF,$99,$FF
    .byte $9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF,$C2,$FF,$C8,$FF
    .byte $CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF,$F4,$FF,$FA,$FF
    .byte $00,$00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00,$2B,$00
    .byte $31,$00,$38,$00,$3E,$00,$44,$00,$4A,$00,$50,$00,$56,$00,$5C,$00
    .byte $61,$00,$67,$00,$6D,$00,$73,$00,$78,$00,$7E,$00,$83,$00,$88,$00
    .byte $8E,$00,$93,$00,$98,$00,$9D,$00,$A2,$00,$A7,$00,$AB,$00,$B0,$00
    .byte $B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5,$00,$C9,$00,$CD,$00,$D1,$00
    .byte $D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1,$00,$E4,$00,$E7,$00,$EA,$00
    .byte $EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4,$00,$F6,$00,$F8,$00,$F9,$00
    .byte $FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE,$00,$FF,$00,$FF,$00,$FF,$00
; data region $26CF0C-$26D00C (unused): arctangent table, 257 bytes rising from $00 to $20 (the angle in 1/256 turns for the ratio smaller/larger x 256); the same bytes as Earth'sstarfighter's table at $8E28 (file $080E28) that its GetAimAngle reads, and as Wake the Baby's $25D314; nothing in Globs refers to $CF0C (no absolute operand, word or immediate pair in banks 135-137)
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$02,$02,$02
    .byte $02,$02,$02,$03,$03,$03,$03,$03,$03,$03,$04,$04,$04,$04,$04,$04
    .byte $05,$05,$05,$05,$05,$05,$06,$06,$06,$06,$06,$06,$06,$07,$07,$07
    .byte $07,$07,$07,$08,$08,$08,$08,$08,$08,$08,$09,$09,$09,$09,$09,$09
    .byte $09,$0A,$0A,$0A,$0A,$0A,$0A,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0C,$0C
    .byte $0C,$0C,$0C,$0C,$0C,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$10,$10,$10,$10,$10
    .byte $10,$10,$11,$11,$11,$11,$11,$11,$11,$11,$12,$12,$12,$12,$12,$12
    .byte $12,$13,$13,$13,$13,$13,$13,$13,$13,$14,$14,$14,$14,$14,$14,$14
    .byte $14,$14,$15,$15,$15,$15,$15,$15,$15,$15,$16,$16,$16,$16,$16,$16
    .byte $16,$16,$16,$17,$17,$17,$17,$17,$17,$17,$17,$17,$18,$18,$18,$18
    .byte $18,$18,$18,$18,$18,$19,$19,$19,$19,$19,$19,$19,$19,$19,$1A,$1A
    .byte $1A,$1A,$1A,$1A,$1A,$1A,$1A,$1A,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B
    .byte $1B,$1B,$1B,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1D,$1D,$1D
    .byte $1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1E,$1E,$1E,$1E,$1E,$1E,$1E
    .byte $1E,$1E,$1E,$1E,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F
    .byte $20
; data region $26D00D-$26D04C (unused): two 32-byte tables that follow the arctangent table in the shared math data (Fungi $05DEB5, Wake the Baby $25D415): $BC down to $C4 and $44 up to $3C in steps of 8; nothing in Globs refers to $D00D or $D02D
    .byte $BC,$B4,$AC,$A4,$9C,$94,$8C,$84,$7C,$74,$6C,$64,$5C,$54,$4C,$44
    .byte $3C,$04,$2C,$24,$1C,$14,$0C,$04,$FC,$F4,$EC,$E4,$DC,$D4,$CC,$C4
    .byte $44,$4C,$54,$5C,$64,$6C,$74,$7C,$84,$8C,$94,$9C,$A4,$AC,$B4,$BC
    .byte $C4,$CC,$D4,$DC,$E4,$EC,$F4,$FC,$04,$0C,$14,$1C,$24,$2C,$34,$3C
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
    .byte $00,$01,$02
; data region $26D140-$26D142 (unused): bank 136 $D140-$D142: bytes $03,$04,$05, the end of a list $00-$05 at $D13D-$D142 between ring 4's PPU address words ($D0ED-$D13C, read only by the uncalled $D981) and the ball pattern records $D143; no operand, word or immediate pair in banks 130-137 gives $D13D-$D142, the indexed readers below it stop earlier (rings 0-3 at $D04D/$D05D/$D07D/$D0AD with Y <= 8 x (parts - 1) + 7: $D06C, $D09C, $D0AC, $D0EC), and the reads recorded at $D138/$D13A/$D13D/$D13F are the page-crossing dummy reads of LDA $D1B4,X ($C755/$C763/$C965, square number $84-$8B: the real reads are at $D238-$D23F)
    .byte $03,$04,$05
LD143:
    .byte $00,$00,$00,$01,$00,$00,$01,$00,$00,$01,$00,$00,$01,$00,$00,$00
    .byte $00,$00,$00,$02,$00,$00,$02,$00,$00,$02,$00,$00,$02,$00,$00,$00
    .byte $00,$00,$00,$03,$00,$00,$03,$00,$00,$03,$00,$00,$03,$00,$00,$00
; data region $26D173-$26D1A2 (table): bank 136: 4-byte records at $D143 read at $C383-$C398 (Y = $0676 * 4, four LDA $D143,Y into $0620-$0623), bounded by the next table at $D1A3 (24 records)
    .byte $00,$00,$00,$04,$00,$00,$04,$00,$00,$04,$00,$00,$04,$00,$00,$00
    .byte $00,$00,$00,$05,$00,$00,$05,$00,$00,$05,$00,$00,$05,$00,$00,$00
    .byte $00,$00,$00,$06,$00,$00,$06,$00,$00,$06,$00,$00,$06,$00,$00,$00
LD1A3:
    .byte $22,$21,$20,$12,$11,$10,$02,$01,$00,$22
; data region $26D1AD-$26D1B3 (unused): rest of a second neighbour-offset list at $D1AC ($22 $21 $20 $12 $10 $02 $01 $00: the 3x3 offsets without the centre $11) after the 9-entry list at $D1A3; MatchOrStickBall reads LDA $D1A3,Y only for Y = 0-9 (CPY #$0A at $C692), and no other operand points into $D1AD-$D1B3
    .byte $21,$20,$12,$10,$02,$01,$00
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
; data region $26D46C-$26D46C (unused): entry 0 ($20, the 0 tile) of the digit tile table at $D46C: DrawCounterUnits/DrawCounterTens read LDA $D46C,X (at $C8A9/$C8CA) only after INC MatchUnits ($C880) or INC MatchTens ($C893), so X is never 0 (units 10 use the second $20 at entry 10, then the units are cleared)
    .byte $20,$21,$22,$23,$24,$25,$26,$27,$28,$29,$20
; data region $26D477-$26D576 (unused): bank 136 $D477-$D576: 256 bytes, each $00-$13, all 20 values present in no order (6 to 18 times each), between the digit tile table $D46C (11 entries) and RotateRingsFromPad ($D577). Certain: a 256-entry table of numbers below 20, and nothing refers to it: no absolute operand, word or immediate pair in banks 130-137 gives an address in $D477-$D576 (the 14 byte pairs that form such a value are graphics bytes in banks 130-131, data of the tables at $D00D, $D0ED and $D274, or a JMP/JSR/STA opcode with the low byte of its operand), and it is not a copy of other ROM bytes. Inferred: a ready-made random sequence of ball pattern numbers, 20 being the largest BallPatternCount (StartLevel4 $DABE); SpawnBall ($C365) draws RandomSeed + FrameCounter and retries until below BallPatternCount instead. The recording log marks $D501 and $D537, but neither is a data read: they are the 6502's wrong-page dummy reads of the taken page-crossing branches BCC $D601 at $D5F7 and BEQ $D637 at $D5DB in RotateRingsFromPad (the CPU reads the old page with the new low byte before fixing the high byte). The one instruction that can reach the block is out of bounds: DrawCounterTens' LDA $D46C,X at $C8CA has X = MatchTens, which nothing limits or ends the game on, so from the 110th match of one game it would take the tens tile from $D477 + (tens - 11), up to $D56B (not reached in any recording)
    .byte $06,$0A,$02,$0A,$10,$11,$0F,$0F,$08,$06,$04,$12,$0B,$13,$0C,$00
    .byte $0C,$01,$03,$07,$13,$01,$0A,$05,$0E,$09,$0C,$0B,$13,$10,$01,$0B
    .byte $0F,$0D,$0E,$0A,$13,$0F,$01,$0C,$09,$08,$06,$04,$0C,$03,$06,$04
    .byte $13,$0B,$07,$00,$0F,$0C,$08,$06,$07,$02,$0E,$09,$09,$03,$06,$01
    .byte $0A,$12,$05,$13,$0A,$0D,$0D,$09,$05,$02,$0D,$11,$10,$08,$00,$12
    .byte $10,$00,$02,$02,$07,$0F,$10,$12,$10,$13,$08,$13,$01,$11,$0F,$01
    .byte $0F,$00,$0A,$01,$11,$0F,$03,$07,$0C,$0B,$0D,$0D,$0E,$0D,$06,$12
    .byte $06,$0A,$04,$0E,$0B,$13,$06,$0A,$04,$0B,$0C,$0F,$03,$06,$04,$00
    .byte $08,$04,$13,$08,$05,$06,$0F,$00,$03,$00,$12,$10,$07,$04,$08,$00
    .byte $0D,$05,$09,$03,$00,$0C,$05,$0B,$13,$02,$04,$0B,$00,$0A,$01,$10
    .byte $03,$05,$02,$0C,$0D,$13,$0C,$01,$01,$01,$0C,$02,$02,$0E,$12,$05
    .byte $09,$03,$0C,$10,$05,$05,$13,$03,$02,$06,$09,$0D,$13,$07,$0A,$06
    .byte $03,$0C,$08,$11,$0D,$06,$0F,$07,$0E,$05,$12,$03,$03,$0E,$13,$0B
    .byte $0B,$01,$13,$0B,$03,$12,$0E,$04,$10,$0D,$07,$07,$0C,$0C,$06,$02
    .byte $05,$0D,$05,$08,$0A,$07,$04,$10,$12,$04,$06,$10,$0E,$01,$09,$03
    .byte $06,$02,$00,$0F,$00,$08,$0F,$0C,$11,$0B,$06,$04,$08,$0B,$12,$01
RotateRingsFromPad:
; while Left or Right is held, steps each ring at its own rate (every 36, 18, 12, 9 frames; ring 4 every 12th ring-3 step); then CopyRingsToGrid
    LDA PadHeld                 ; D577
    AND #$02                    ; D579
    BEQ LD5D7                   ; D57B
    INC Ring0TimerL             ; D57D
    LDA Ring0TimerL             ; D580
    CMP #$24                    ; D583
    BCC LD58F                   ; D585
    LDA #$00                    ; D587
    STA Ring0TimerL             ; D589
    JSR RotateRing0Left         ; D58C
LD58F:
    INC Ring1TimerL             ; D58F
    LDA Ring1TimerL             ; D592
    CMP #$12                    ; D595
    BCC LD5A1                   ; D597
    LDA #$00                    ; D599
    STA Ring1TimerL             ; D59B
    JSR RotateRing1Left         ; D59E
LD5A1:
    INC Ring2TimerL             ; D5A1
    LDA Ring2TimerL             ; D5A4
    CMP #$0C                    ; D5A7
    BCC LD5B3                   ; D5A9
    LDA #$00                    ; D5AB
    STA Ring2TimerL             ; D5AD
    JSR RotateRing2Left         ; D5B0
LD5B3:
    INC Ring3TimerL             ; D5B3
    LDA Ring3TimerL             ; D5B6
    CMP #$09                    ; D5B9
    BCC LD5D7                   ; D5BB
    LDA #$00                    ; D5BD
    STA Ring3TimerL             ; D5BF
    JSR RotateRing3Left         ; D5C2
    INC Ring4TimerL             ; D5C5
    LDA Ring4TimerL             ; D5C8
    CMP #$0C                    ; D5CB
    BCC LD5D7                   ; D5CD
    LDA #$00                    ; D5CF
    STA Ring4TimerL             ; D5D1
    JSR RotateRing4Left         ; D5D4
LD5D7:
    LDA PadHeld                 ; D5D7
    AND #$01                    ; D5D9
    BEQ LD637                   ; D5DB
    INC Ring0TimerR             ; D5DD
    LDA Ring0TimerR             ; D5E0
    CMP #$24                    ; D5E3
    BCC LD5EF                   ; D5E5
    LDA #$00                    ; D5E7
    STA Ring0TimerR             ; D5E9
    JSR RotateRing0Right        ; D5EC
LD5EF:
    INC Ring1TimerR             ; D5EF
    LDA Ring1TimerR             ; D5F2
    CMP #$12                    ; D5F5
    BCC LD601                   ; D5F7
    LDA #$00                    ; D5F9
    STA Ring1TimerR             ; D5FB
    JSR RotateRing1Right        ; D5FE
LD601:
    INC Ring2TimerR             ; D601
    LDA Ring2TimerR             ; D604
    CMP #$0C                    ; D607
    BCC LD613                   ; D609
    LDA #$00                    ; D60B
    STA Ring2TimerR             ; D60D
    JSR RotateRing2Right        ; D610
LD613:
    INC Ring3TimerR             ; D613
    LDA Ring3TimerR             ; D616
    CMP #$09                    ; D619
    BCC LD637                   ; D61B
    LDA #$00                    ; D61D
    STA Ring3TimerR             ; D61F
    JSR RotateRing3Right        ; D622
    INC Ring4TimerR             ; D625
    LDA Ring4TimerR             ; D628
    CMP #$0C                    ; D62B
    BCC LD637                   ; D62D
    LDA #$00                    ; D62F
    STA Ring4TimerR             ; D631
    JSR RotateRing4Right        ; D634
LD637:
    JSR CopyRingsToGrid         ; D637
    RTS                         ; D63A
RotateRing0Left:
; the 8 slots of $0B00 one place down (slot 0 to the end); redraw flag $0701
    LDA #$01                    ; D63B
    STA Ring0Redraw+1           ; D63D
    LDA Ring0Slots              ; D640
    STA Ring0Slots+8            ; D643
    LDX #$00                    ; D646
    TXA                         ; D648
    TAY                         ; D649
LD64A:
    INY                         ; D64A
    LDA Ring0Slots,Y            ; D64B
    STA Ring0Slots,X            ; D64E
    INX                         ; D651
    CPY #$08                    ; D652
    BCC LD64A                   ; D654
    RTS                         ; D656
RotateRing1Left:
; the 16 slots of $0B10; redraw flag $0711
    LDA #$01                    ; D657
    STA Ring1Redraw+1           ; D659
    LDA Ring1Slots              ; D65C
    STA Ring1Slots+16           ; D65F
    LDX #$00                    ; D662
    TXA                         ; D664
    TAY                         ; D665
LD666:
    INY                         ; D666
    LDA Ring1Slots,Y            ; D667
    STA Ring1Slots,X            ; D66A
    INX                         ; D66D
    CPY #$10                    ; D66E
    BCC LD666                   ; D670
    RTS                         ; D672
RotateRing2Left:
; the 24 slots of $0B30; redraw flag $0721
    LDA #$01                    ; D673
    STA Ring2Redraw+1           ; D675
    LDA Ring2Slots              ; D678
    STA Ring2Slots+24           ; D67B
    LDX #$00                    ; D67E
    TXA                         ; D680
    TAY                         ; D681
LD682:
    INY                         ; D682
    LDA Ring2Slots,Y            ; D683
    STA Ring2Slots,X            ; D686
    INX                         ; D689
    CPY #$18                    ; D68A
    BCC LD682                   ; D68C
    RTS                         ; D68E
RotateRing3Left:
; the 32 slots of $0B50; redraw flag $0731
    LDA #$01                    ; D68F
    STA Ring3Redraw+1           ; D691
    LDA Ring3Slots              ; D694
    STA Ring3Slots+32           ; D697
    LDX #$00                    ; D69A
    TXA                         ; D69C
    TAY                         ; D69D
LD69E:
    INY                         ; D69E
    LDA Ring3Slots,Y            ; D69F
    STA Ring3Slots,X            ; D6A2
    INX                         ; D6A5
    CPY #$20                    ; D6A6
    BCC LD69E                   ; D6A8
    RTS                         ; D6AA
RotateRing4Left:
; the 40 slots of $0B80; redraw flag $0741
    LDA #$01                    ; D6AB
    STA Ring4Redraw             ; D6AD
    LDA Ring4Slots              ; D6B0
    STA Ring4Slots+40           ; D6B3
    LDX #$00                    ; D6B6
    TXA                         ; D6B8
    TAY                         ; D6B9
LD6BA:
    INY                         ; D6BA
    LDA Ring4Slots,Y            ; D6BB
    STA Ring4Slots,X            ; D6BE
    INX                         ; D6C1
    CPY #$28                    ; D6C2
    BCC LD6BA                   ; D6C4
    RTS                         ; D6C6
RotateRing0Right:
; the 8 slots of $0B00 one place up (last slot to 0); redraw flag $0701
    LDA #$01                    ; D6C7
    STA Ring0Redraw+1           ; D6C9
    LDA Ring0Slots+7            ; D6CC
    STA Ring0Slots+8            ; D6CF
    LDX #$07                    ; D6D2
    TXA                         ; D6D4
    TAY                         ; D6D5
LD6D6:
    DEX                         ; D6D6
    LDA Ring0Slots,X            ; D6D7
    STA Ring0Slots,Y            ; D6DA
    DEY                         ; D6DD
    CPY #$01                    ; D6DE
    BCS LD6D6                   ; D6E0
    LDA Ring0Slots              ; D6E2
    STA Ring0Slots+1            ; D6E5
    LDA Ring0Slots+8            ; D6E8
    STA Ring0Slots              ; D6EB
    RTS                         ; D6EE
RotateRing1Right:
; the 16 slots of $0B10; redraw flag $0711
    LDA #$01                    ; D6EF
    STA Ring1Redraw+1           ; D6F1
    LDA Ring1Slots+15           ; D6F4
    STA Ring1Slots+16           ; D6F7
    LDX #$0F                    ; D6FA
    TXA                         ; D6FC
    TAY                         ; D6FD
LD6FE:
    DEX                         ; D6FE
    LDA Ring1Slots,X            ; D6FF
    STA Ring1Slots,Y            ; D702
    DEY                         ; D705
    CPY #$01                    ; D706
    BCS LD6FE                   ; D708
    LDA Ring1Slots              ; D70A
    STA Ring1Slots+1            ; D70D
    LDA Ring1Slots+16           ; D710
    STA Ring1Slots              ; D713
    RTS                         ; D716
RotateRing2Right:
; the 24 slots of $0B30; redraw flag $0721
    LDA #$01                    ; D717
    STA Ring2Redraw+1           ; D719
    LDA Ring2Slots+23           ; D71C
    STA Ring2Slots+24           ; D71F
    LDX #$17                    ; D722
    TXA                         ; D724
    TAY                         ; D725
LD726:
    DEX                         ; D726
    LDA Ring2Slots,X            ; D727
    STA Ring2Slots,Y            ; D72A
    DEY                         ; D72D
    CPY #$01                    ; D72E
    BCS LD726                   ; D730
    LDA Ring2Slots              ; D732
    STA Ring2Slots+1            ; D735
    LDA Ring2Slots+24           ; D738
    STA Ring2Slots              ; D73B
    RTS                         ; D73E
RotateRing3Right:
; the 32 slots of $0B50; redraw flag $0731
    LDA #$01                    ; D73F
    STA Ring3Redraw+1           ; D741
    LDA Ring3Slots+31           ; D744
    STA Ring3Slots+32           ; D747
    LDX #$1F                    ; D74A
    TXA                         ; D74C
    TAY                         ; D74D
LD74E:
    DEX                         ; D74E
    LDA Ring3Slots,X            ; D74F
    STA Ring3Slots,Y            ; D752
    DEY                         ; D755
    CPY #$01                    ; D756
    BCS LD74E                   ; D758
    LDA Ring3Slots              ; D75A
    STA Ring3Slots+1            ; D75D
    LDA Ring3Slots+32           ; D760
    STA Ring3Slots              ; D763
    RTS                         ; D766
RotateRing4Right:
; the 40 slots of $0B80; redraw flag $0741
    LDA #$01                    ; D767
    STA Ring4Redraw             ; D769
    LDA Ring4Slots+39           ; D76C
    STA Ring4Slots+40           ; D76F
    LDX #$27                    ; D772
    TXA                         ; D774
    TAY                         ; D775
LD776:
    DEX                         ; D776
    LDA Ring4Slots,X            ; D777
    STA Ring4Slots,Y            ; D77A
    DEY                         ; D77D
    CPY #$01                    ; D77E
    BCS LD776                   ; D780
    LDA Ring4Slots              ; D782
    STA Ring4Slots+1            ; D785
    LDA Ring4Slots+40           ; D788
    STA Ring4Slots              ; D78B
    RTS                         ; D78E
DrawRing0Step:
; DrawRing0Part for the first set flag of $0701-$0704
    LDA #$00                    ; D78F
    STA Ring0DrawPart           ; D791
LD794:
    INC Ring0DrawPart           ; D794
    LDA Ring0DrawPart           ; D797
    TAX                         ; D79A
    LDA Ring0DrawPart           ; D79B
    CMP #$05                    ; D79E
    BCS LD7AA                   ; D7A0
    LDA Ring0Redraw,X           ; D7A2
    BEQ LD794                   ; D7A5
    JSR DrawRing0Part           ; D7A7
LD7AA:
    RTS                         ; D7AA
DrawRing0Part:
; queues 2 ring-0 slot tiles (PPU addresses at $D04D), then passes the flag to the next part
    LDA Ring0DrawPart           ; D7AB
    STA Ring0PartIndex          ; D7AE
    DEC Ring0PartIndex          ; D7B1
    LDA Ring0PartIndex          ; D7B4
    ASL A                       ; D7B7
    TAX                         ; D7B8
    STX Ring0SlotIndex          ; D7B9
    LDA Ring0SlotIndex          ; D7BC
    CLC                         ; D7BF
    ADC Ring0SlotIndex          ; D7C0
    TAY                         ; D7C3
    LDA #$00                    ; D7C4
    STA Ring0TileCount          ; D7C6
LD7C9:
    LDA Ring0Slots,X            ; D7C9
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
    INC Ring0TileCount          ; D7EA
    LDA Ring0TileCount          ; D7ED
    CMP #$02                    ; D7F0
    BCC LD7C9                   ; D7F2
    LDA Ring0DrawPart           ; D7F4
    TAX                         ; D7F7
    LDA #$00                    ; D7F8
    STA Ring0Redraw,X           ; D7FA
    INX                         ; D7FD
    LDA #$01                    ; D7FE
    STA Ring0Redraw,X           ; D800
    RTS                         ; D803
DrawRing1Step:
; DrawRing1Part for the first set flag of $0711-$0718
    LDA #$00                    ; D804
    STA Ring1DrawPart           ; D806
LD809:
    INC Ring1DrawPart           ; D809
    LDA Ring1DrawPart           ; D80C
    TAX                         ; D80F
    LDA Ring1DrawPart           ; D810
    CMP #$09                    ; D813
    BCS LD81F                   ; D815
    LDA Ring1Redraw,X           ; D817
    BEQ LD809                   ; D81A
    JSR DrawRing1Part           ; D81C
LD81F:
    RTS                         ; D81F
DrawRing1Part:
; queues 2 ring-1 slot tiles (addresses at $D05D)
    LDA Ring1DrawPart           ; D820
    STA Ring1PartIndex          ; D823
    DEC Ring1PartIndex          ; D826
    LDA Ring1PartIndex          ; D829
    ASL A                       ; D82C
    TAX                         ; D82D
    STX Ring1SlotIndex          ; D82E
    LDA Ring1SlotIndex          ; D831
    CLC                         ; D834
    ADC Ring1SlotIndex          ; D835
    TAY                         ; D838
    LDA #$00                    ; D839
    STA Ring1TileCount          ; D83B
LD83E:
    LDA Ring1Slots,X            ; D83E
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
    INC Ring1TileCount          ; D85F
    LDA Ring1TileCount          ; D862
    CMP #$02                    ; D865
    BCC LD83E                   ; D867
    LDA Ring1DrawPart           ; D869
    TAX                         ; D86C
    LDA #$00                    ; D86D
    STA Ring1Redraw,X           ; D86F
    INX                         ; D872
    LDA #$01                    ; D873
    STA Ring1Redraw,X           ; D875
    RTS                         ; D878
DrawRing2Step:
; DrawRing2Part for the first set flag of $0721-$0726
    LDA #$00                    ; D879
    STA Ring2DrawPart           ; D87B
LD87E:
    INC Ring2DrawPart           ; D87E
    LDA Ring2DrawPart           ; D881
    TAX                         ; D884
    LDA Ring2DrawPart           ; D885
    CMP #$07                    ; D888
    BCS LD894                   ; D88A
    LDA Ring2Redraw,X           ; D88C
    BEQ LD87E                   ; D88F
    JSR DrawRing2Part           ; D891
LD894:
    RTS                         ; D894
DrawRing2Part:
; queues 4 ring-2 slot tiles (addresses at $D07D)
    LDA Ring2DrawPart           ; D895
    STA Ring2PartIndex          ; D898
    DEC Ring2PartIndex          ; D89B
    LDA Ring2PartIndex          ; D89E
    ASL A                       ; D8A1
    ASL A                       ; D8A2
    TAX                         ; D8A3
    STX Ring2SlotIndex          ; D8A4
    LDA Ring2SlotIndex          ; D8A7
    CLC                         ; D8AA
    ADC Ring2SlotIndex          ; D8AB
    TAY                         ; D8AE
    LDA #$00                    ; D8AF
    STA Ring2TileCount          ; D8B1
LD8B4:
    LDA Ring2Slots,X            ; D8B4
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
    INC Ring2TileCount          ; D8D5
    LDA Ring2TileCount          ; D8D8
    CMP #$04                    ; D8DB
    BCC LD8B4                   ; D8DD
    LDA Ring2DrawPart           ; D8DF
    TAX                         ; D8E2
    LDA #$00                    ; D8E3
    STA Ring2Redraw,X           ; D8E5
    INX                         ; D8E8
    LDA #$01                    ; D8E9
    STA Ring2Redraw,X           ; D8EB
    RTS                         ; D8EE
DrawRing3Step:
; DrawRing3Part for the first set flag of $0731-$0738
    LDA #$00                    ; D8EF
    STA Ring3DrawPart           ; D8F1
LD8F4:
    INC Ring3DrawPart           ; D8F4
    LDA Ring3DrawPart           ; D8F7
    TAX                         ; D8FA
    LDA Ring3DrawPart           ; D8FB
    CMP #$09                    ; D8FE
    BCS LD90A                   ; D900
    LDA Ring3Redraw,X           ; D902
    BEQ LD8F4                   ; D905
    JSR DrawRing3Part           ; D907
LD90A:
    RTS                         ; D90A
DrawRing3Part:
; queues 4 ring-3 slot tiles (addresses at $D0AD)
    LDA Ring3DrawPart           ; D90B
    STA Ring3PartIndex          ; D90E
    DEC Ring3PartIndex          ; D911
    LDA Ring3PartIndex          ; D914
    ASL A                       ; D917
    ASL A                       ; D918
    TAX                         ; D919
    STX Ring3SlotIndex          ; D91A
    LDA Ring3SlotIndex          ; D91D
    CLC                         ; D920
    ADC Ring3SlotIndex          ; D921
    TAY                         ; D924
    LDA #$00                    ; D925
    STA Ring3TileCount          ; D927
LD92A:
    LDA Ring3Slots,X            ; D92A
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
    INC Ring3TileCount          ; D94B
    LDA Ring3TileCount          ; D94E
    CMP #$04                    ; D951
    BCC LD92A                   ; D953
    LDA Ring3DrawPart           ; D955
    TAX                         ; D958
    LDA #$00                    ; D959
    STA Ring3Redraw,X           ; D95B
    INX                         ; D95E
    LDA #$01                    ; D95F
    STA Ring3Redraw,X           ; D961
    RTS                         ; D964
; data region $26D965-$26D965 (unused): bank 136 $D965: first byte (LDA opcode) of the routine at $D965 (LDA #$00 / STA $06E5 / INC $06E5 / LDA $06E5 / TAX / LDA $06E5 / CMP #$0B / BCS $D980 / LDA $0740,X / BEQ $D96A / JSR $D981 / RTS), the ring-4 redraw step (first set flag of $0741-$074A, JSR $D981); nothing reaches it: it follows the RTS at $D964, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 130-137 gives $D965; the read flag in the log is only the discarded read after the RTS at $D964; the bytes after it are noted at $D966
    .byte $A9
; data region $26D966-$26D9DA (unused): ring-4 draw routines that nothing calls: $D965 (the first set flag of $0741-$074A, ring 4's Ring4Redraw, up to 10 parts) and $D981 (queues 4 ring-4 slot tiles from $0B80 at the PPU addresses of the word table $D0ED, then passes the flag on), the same code as DrawRing3Step/DrawRing3Part with $06E5-$06E8; nothing calls $D965 (no JSR/JMP operand, word or immediate pair) and $D981 is called only at $D97D inside it, so Ring4Redraw is set by RotateRing4Left/Right but never read
    .byte $00,$8D,$E5,$06,$EE,$E5,$06,$AD,$E5,$06,$AA,$AD,$E5,$06,$C9,$0B
    .byte $B0,$08,$BD,$40,$07,$F0,$ED,$20,$81,$D9,$60,$AD,$E5,$06,$8D,$E6
    .byte $06,$CE,$E6,$06,$AD,$E6,$06,$0A,$0A,$AA,$8E,$E7,$06,$AD,$E7,$06
    .byte $18,$6D,$E7,$06,$A8,$A9,$00,$8D,$E8,$06,$BD,$80,$0B,$85,$04,$A9
    .byte $04,$85,$05,$B9,$ED,$D0,$C8,$85,$02,$B9,$ED,$D0,$85,$03,$A9,$01
    .byte $85,$06,$A9,$01,$85,$07,$20,$F3,$E8,$E8,$C8,$EE,$E8,$06,$AD,$E8
    .byte $06,$C9,$04,$90,$D5,$AD,$E5,$06,$AA,$A9,$00,$9D,$40,$07,$E8,$A9
    .byte $01,$9D,$40,$07,$60
CopyRingsToGrid:
; writes the five rings $0B00-$0BA7 into the cell grid $0900 through the cell tables at $D3F4-$D444
    LDX #$00                    ; D9DB
LD9DD:
    LDA LD3F4,X                 ; D9DD
    TAY                         ; D9E0
    LDA Ring0Slots,X            ; D9E1
    STA CellGrid,Y              ; D9E4
    INX                         ; D9E7
    CPX #$08                    ; D9E8
    BCC LD9DD                   ; D9EA
    LDX #$00                    ; D9EC
LD9EE:
    LDA LD3FC,X                 ; D9EE
    TAY                         ; D9F1
    LDA Ring1Slots,X            ; D9F2
    STA CellGrid,Y              ; D9F5
    INX                         ; D9F8
    CPX #$10                    ; D9F9
    BCC LD9EE                   ; D9FB
    LDX #$00                    ; D9FD
LD9FF:
    LDA LD40C,X                 ; D9FF
    TAY                         ; DA02
    LDA Ring2Slots,X            ; DA03
    STA CellGrid,Y              ; DA06
    INX                         ; DA09
    CPX #$18                    ; DA0A
    BCC LD9FF                   ; DA0C
    LDX #$00                    ; DA0E
LDA10:
    LDA LD424,X                 ; DA10
    TAY                         ; DA13
    LDA Ring3Slots,X            ; DA14
    STA CellGrid,Y              ; DA17
    INX                         ; DA1A
    CPX #$20                    ; DA1B
    BCC LDA10                   ; DA1D
    LDX #$00                    ; DA1F
LDA21:
    LDA LD444,X                 ; DA21
    TAY                         ; DA24
    LDA Ring4Slots,X            ; DA25
    STA CellGrid,Y              ; DA28
    INX                         ; DA2B
    CPX #$28                    ; DA2C
    BCC LDA21                   ; DA2E
    RTS                         ; DA30
RunLevelEntry:
; while $0691 is set: jump table on the level index $0690
    LDA LevelEntryPending       ; DA31
    BEQ LDA4E                   ; DA34
    LDA LevelIndex              ; DA36
    JSR JumpTableA              ; DA39
    .word StartLevel1           ; DA3C
    .word StartLevel2           ; DA3E
    .word SkipLevelEntry2       ; DA40
    .word StartLevel3           ; DA42
    .word SkipLevelEntry4       ; DA44
    .word SkipLevelEntry5       ; DA46
    .word StartLevel4           ; DA48
    .word SkipLevelEntry7       ; DA4A
; data region $26DA4C-$26DA4D (table): entry 8 (word $DAFF) of the jump table after JSR JumpTableA at $DA39, indexed by LevelIndex $0690 = MatchTens (set at $C899 each time the matches counter passes a ten); its target $DAFF (LDA #$01 / STA $0693 / RTS) turns the level entries off; not reached in recorded play
    .word StopLevelEntries      ; DA4C
LDA4E:
    RTS                         ; DA4E
StartLevel1:
; 8 ball patterns ($0692), LEVEL banner sprites $25/$27, pause until A ($0671 = 1)
    LDA #$08                    ; DA4F
    STA BallPatternCount        ; DA51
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
    STA PauseCount              ; DA6F
    RTS                         ; DA72
StartLevel2:
; 12 ball patterns, banner sprites $25/$28
    LDA #$0C                    ; DA73
    STA BallPatternCount        ; DA75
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
    STA PauseCount              ; DA96
    RTS                         ; DA99
StartLevel3:
; 16 ball patterns, banner sprites $25/$29
    LDA #$10                    ; DA9A
    STA BallPatternCount        ; DA9C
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
    STA PauseCount              ; DABA
    RTS                         ; DABD
StartLevel4:
; 20 ball patterns, banner sprites $25/$2A; $0691 = 0
    LDA #$14                    ; DABE
    STA BallPatternCount        ; DAC0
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
    STA PauseCount              ; DADE
    LDA #$00                    ; DAE1
    STA LevelEntryPending       ; DAE3
    RTS                         ; DAE6
SkipLevelEntry7:
; $0691 = 0 (entry 7 is set when A is pressed)
    LDA #$00                    ; DAE7
    STA LevelEntryPending       ; DAE9
    RTS                         ; DAEC
SkipLevelEntry2:
; $0691 = 0
    LDA #$00                    ; DAED
    STA LevelEntryPending       ; DAEF
    RTS                         ; DAF2
SkipLevelEntry4:
; $0691 = 0
    LDA #$00                    ; DAF3
    STA LevelEntryPending       ; DAF5
    RTS                         ; DAF8
SkipLevelEntry5:
; $0691 = 0
    LDA #$00                    ; DAF9
    STA LevelEntryPending       ; DAFB
    RTS                         ; DAFE
StopLevelEntries:
; jump-table entry 8 of RunLevelEntry: $0693 = 1
; data region $26DAFF-$26DAFF (code): bank 136 $DAFF: first byte (LDA opcode) of LDA #$01 / STA $0693 / RTS at $DAFF, entry 8 (word $DAFF at $DA4C) of the jump table after JSR JumpTableA at $DA39 in RunLevelEntry, indexed by the level index $0690 (the entry is noted at $DA4C; index 8 is not reached in the recordings); the read flag in the log is only the discarded read of the page-crossing BCC at $DA0C; the bytes after it are noted at $DB00
    LDA #$01                    ; DAFF
    STA LevelEntryOff           ; DB01
    RTS                         ; DB04
StickBall:
; tests the cells at X-4, Y+4, X-4 again and Y-4 of the ball, then the diagonal cell towards the centre for its quadrant; a filled cell makes the ball stick (StickBallAtCell)
    LDA BallX                   ; DB05
    SEC                         ; DB08
    SBC #$04                    ; DB09
    STA ProbeX                  ; DB0B
    LDA BallY                   ; DB0E
    STA ProbeY                  ; DB11
    JSR StickBallAtCell         ; DB14
    LDA BallDone                ; DB17
    BNE LDB90                   ; DB1A
    LDA BallX                   ; DB1C
    STA ProbeX                  ; DB1F
    LDA BallY                   ; DB22
    CLC                         ; DB25
    ADC #$04                    ; DB26
    STA ProbeY                  ; DB28
    JSR StickBallAtCell         ; DB2B
    LDA BallDone                ; DB2E
    BNE LDB90                   ; DB31
    LDA BallX                   ; DB33
    SEC                         ; DB36
    SBC #$04                    ; DB37
    STA ProbeX                  ; DB39
    LDA BallY                   ; DB3C
    STA ProbeY                  ; DB3F
    JSR StickBallAtCell         ; DB42
    LDA BallDone                ; DB45
    BNE LDB90                   ; DB48
    LDA BallX                   ; DB4A
    STA ProbeX                  ; DB4D
    LDA BallY                   ; DB50
    SEC                         ; DB53
    SBC #$04                    ; DB54
    STA ProbeY                  ; DB56
    JSR StickBallAtCell         ; DB59
    LDA BallDone                ; DB5C
    BNE LDB90                   ; DB5F
    LDA #$00                    ; DB61
    STA BallQuadrantMatch       ; DB63
    JSR CheckStickFromTopLeft   ; DB66
    LDA BallDone                ; DB69
    BNE LDB90                   ; DB6C
    LDA #$00                    ; DB6E
    STA BallQuadrantMatch       ; DB70
    JSR CheckStickFromBottomLeft; DB73
    LDA BallDone                ; DB76
    BNE LDB90                   ; DB79
    LDA #$00                    ; DB7B
    STA BallQuadrantMatch       ; DB7D
    JSR CheckStickFromTopRight  ; DB80
    LDA BallDone                ; DB83
    BNE LDB90                   ; DB86
    LDA #$00                    ; DB88
    STA BallQuadrantMatch       ; DB8A
    JSR CheckStickFromBottomRight; DB8D
LDB90:
    RTS                         ; DB90
CheckStickFromTopLeft:
; top-left quadrant: tests the cell at X+5/Y+5
    JSR IsBallTopLeft           ; DB91
    LDA BallQuadrantMatch       ; DB94
    BEQ LDBAE                   ; DB97
    LDA BallX                   ; DB99
    CLC                         ; DB9C
    ADC #$05                    ; DB9D
    STA ProbeX                  ; DB9F
    LDA BallY                   ; DBA2
    CLC                         ; DBA5
    ADC #$05                    ; DBA6
    STA ProbeY                  ; DBA8
    JSR StickBallAtCell         ; DBAB
LDBAE:
    RTS                         ; DBAE
CheckStickFromBottomLeft:
; bottom-left quadrant: tests X+5/Y-5
    JSR IsBallBottomLeft        ; DBAF
    LDA BallQuadrantMatch       ; DBB2
    BEQ LDBCC                   ; DBB5
    LDA BallX                   ; DBB7
    CLC                         ; DBBA
    ADC #$05                    ; DBBB
    STA ProbeX                  ; DBBD
    LDA BallY                   ; DBC0
    SEC                         ; DBC3
    SBC #$05                    ; DBC4
    STA ProbeY                  ; DBC6
    JSR StickBallAtCell         ; DBC9
LDBCC:
    RTS                         ; DBCC
CheckStickFromBottomRight:
; bottom-right quadrant: tests X-5/Y-5
    JSR IsBallBottomRight       ; DBCD
    LDA BallQuadrantMatch       ; DBD0
    BEQ LDBEA                   ; DBD3
    LDA BallX                   ; DBD5
    SEC                         ; DBD8
    SBC #$05                    ; DBD9
    STA ProbeX                  ; DBDB
    LDA BallY                   ; DBDE
    SEC                         ; DBE1
    SBC #$05                    ; DBE2
    STA ProbeY                  ; DBE4
    JSR StickBallAtCell         ; DBE7
LDBEA:
    RTS                         ; DBEA
CheckStickFromTopRight:
; top-right quadrant: tests X-5/Y+5
    JSR IsBallTopRight          ; DBEB
    LDA BallQuadrantMatch       ; DBEE
    BEQ LDC08                   ; DBF1
    LDA BallX                   ; DBF3
    SEC                         ; DBF6
    SBC #$05                    ; DBF7
    STA ProbeX                  ; DBF9
    LDA BallY                   ; DBFC
    CLC                         ; DBFF
    ADC #$05                    ; DC00
    STA ProbeY                  ; DC02
    JSR StickBallAtCell         ; DC05
LDC08:
    RTS                         ; DC08
IsBallTopLeft:
; $06A2 = 1 when X < $80 and Y < $80
    LDA BallX                   ; DC09
    CMP #$80                    ; DC0C
    BCS LDC1C                   ; DC0E
    LDA BallY                   ; DC10
    CMP #$80                    ; DC13
    BCS LDC1C                   ; DC15
    LDA #$01                    ; DC17
    STA BallQuadrantMatch       ; DC19
LDC1C:
    RTS                         ; DC1C
IsBallBottomLeft:
; $06A2 = 1 when X < $80 and Y >= $80
    LDA BallX                   ; DC1D
    CMP #$80                    ; DC20
    BCS LDC1C                   ; DC22
    LDA BallY                   ; DC24
    CMP #$80                    ; DC27
    BCC LDC1C                   ; DC29
    LDA #$01                    ; DC2B
    STA BallQuadrantMatch       ; DC2D
    RTS                         ; DC30
IsBallBottomRight:
; $06A2 = 1 when X >= $80 and Y >= $80
    LDA BallX                   ; DC31
    CMP #$80                    ; DC34
    BCC LDC1C                   ; DC36
    LDA BallY                   ; DC38
    CMP #$80                    ; DC3B
    BCC LDC1C                   ; DC3D
    LDA #$01                    ; DC3F
    STA BallQuadrantMatch       ; DC41
    RTS                         ; DC44
IsBallTopRight:
; $06A2 = 1 when X >= $80 and Y < $80
    LDA BallX                   ; DC45
    CMP #$80                    ; DC48
    BCC LDC1C                   ; DC4A
    LDA BallY                   ; DC4C
    CMP #$80                    ; DC4F
    BCS LDC1C                   ; DC51
    LDA #$01                    ; DC53
    STA BallQuadrantMatch       ; DC55
    RTS                         ; DC58
StickBallAtCell:
; if the cell at pixel $06A0/$06A1 is filled: the ball's colour into its own cell $0611 and ring slot, tile queued, ball done ($0610)
    JSR PixelToCell             ; DC59
    LDA ProbeY                  ; DC5C
    TAX                         ; DC5F
    LDA CellGrid,X              ; DC60
    BEQ LDC7A                   ; DC63
    LDA BallCell                ; DC65
    TAX                         ; DC68
    LDA BallColour              ; DC69
    STA CellGrid,X              ; DC6C
    JSR SetBallRingSlot         ; DC6F
    LDA #$01                    ; DC72
    STA BallDone                ; DC74
    JSR DrawBallTile            ; DC77
LDC7A:
    RTS                         ; DC7A
PixelToCell:
; $06A1 = ($06A0-$40)/8 + ($06A1-$48)/8*16
    LDA ProbeX                  ; DC7B
    SEC                         ; DC7E
    SBC #$40                    ; DC7F
    LSR A                       ; DC81
    LSR A                       ; DC82
    LSR A                       ; DC83
    STA ProbeX                  ; DC84
    LDA ProbeY                  ; DC87
    SEC                         ; DC8A
    SBC #$48                    ; DC8B
    LSR A                       ; DC8D
    LSR A                       ; DC8E
    LSR A                       ; DC8F
    ASL A                       ; DC90
    ASL A                       ; DC91
    ASL A                       ; DC92
    ASL A                       ; DC93
    STA ProbeY                  ; DC94
    LDA ProbeY                  ; DC97
    CLC                         ; DC9A
    ADC ProbeX                  ; DC9B
    STA ProbeY                  ; DC9E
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
