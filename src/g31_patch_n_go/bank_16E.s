; Patch'n Go -- bank $16E, file $2DC000-$2DDFFF, CPU $C000-$DFFF
; code 6464 bytes, CPU data 580, graphics 0, untouched 3178
.segment "BANK_16E"

    .byte $06
LC001:
    .addr LC007                 ; C001
    .addr LC093                 ; C003
    .addr LC11F                 ; C005
LC007:
    .byte $00,$02,$10,$0F,$00,$02,$00,$00,$00,$00
    .addr LC013                 ; C011
LC013:
    .byte $00,$00,$16,$00,$06,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0A,$00,$27,$00,$38,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $07,$00,$3D,$00,$17,$00,$19,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $15,$00,$3C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC093:
    .byte $00,$02,$10,$0F,$04,$06,$00,$00,$01,$00
    .addr LC09F                 ; C09D
LC09F:
    .byte $0E,$00,$2A,$00,$19,$00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $09,$00,$15,$00,$35,$00,$18,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $08,$00,$27,$00,$03,$00,$00,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $3D,$00
LC101:
    .byte $12
LC102:
    .byte $00,$3C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC11F:
    .byte $00,$02,$10,$0F,$08,$0A,$00,$00,$02,$00
    .addr LC12B                 ; C129
LC12B:
    .byte $03,$00,$0E,$00,$32,$00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $27,$00,$08,$00,$17,$00,$18,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $35,$00,$28,$00,$11,$00,$00,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $3D,$00,$05,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
; data region $2DC1AB-$2DC1B4 (unused): the game template's map table: word $C1AD (map 0) and the 4-byte map record it points at (bank $01, $12, header pointer $0000), then 4 zero bytes; read only by LoadMapHoldPalette $ED27 (LDA $C1AB,Y / $C1AC,Y with Y = map * 2), whose only callers are library code that never runs ($E50B, $E532); the game has no map (Patch'n Go draws stages and screen blocks only)
    .byte $AD,$C1,$01,$12,$00,$00,$00,$00,$00,$00
RunGame:
; picks grid layout $0808 from RandomSeed bit 1, then the game loop; JMP to itself
    LDA #$48                    ; C1B5
    STA Reg2010_Shadow          ; C1B7
    LDA #$00                    ; C1B9
    STA Reg4106_Shadow          ; C1BB
    JSR SetSprites8x8           ; C1BD
    LDA #$0D                    ; C1C0
    STA AddrA000Bank            ; C1C2
    JSR MapRomA000              ; C1C4
    LDA RandomSeed              ; C1C7
    AND #$02                    ; C1C9
    STA BoardLayout             ; C1CB
    LDA #$04                    ; C1CE
    STA LevelBase               ; C1D0
    JSR PlayGame                ; C1D3
    JMP RunGame                 ; C1D6
; data region $2DC1D9-$2DC1D9 (unused): RTS after JMP RunGame at $C1D6 that ends RunGame: never reached (no branch or pointer to $C1D9)
    .byte $60
PlayGame:
; while $086A is not 1: InitLevelState, PlayLevel, then adds 4 to $0866
    LDA GameEnded               ; C1DA
    CMP #$01                    ; C1DD
    BNE LC206                   ; C1DF
    LDA #$00                    ; C1E1
    STA GameEnded               ; C1E3
    STA QuitChoice              ; C1E6
    LDA RandomSeed              ; C1E9
    AND #$02                    ; C1EB
    STA BoardLayout             ; C1ED
    LDA #$01                    ; C1F0
    STA ItemATaken              ; C1F2
    STA ItemBTaken              ; C1F5
    LDA #$00                    ; C1F8
    STA ScoreThousands          ; C1FA
    STA ScoreHundreds           ; C1FD
    STA ScoreTens               ; C200
    STA ScoreOnes               ; C203
LC206:
    JSR InitLevelState          ; C206
    JSR PlayLevel               ; C209
    LDA #$00                    ; C20C
    STA LevelDone               ; C20E
    LDA LevelBase               ; C211
    CLC                         ; C214
    ADC #$04                    ; C215
    STA LevelBase               ; C217
    JMP PlayGame                ; C21A
; data region $2DC21D-$2DC21D (unused): RTS after JMP PlayGame at $C21A that ends PlayGame: never reached (no branch or pointer to $C21D)
    .byte $60
InitLevelState:
; cursor at ($80,$85), figures at ($80,$80) and ($80,$30), cells $0847/$0853, clock digits $0834-$0836 = 0/5/1 (150), clears the move and score flags
    LDA #$00                    ; C21E
    STA LoadCellIndex           ; C220
    LDA #$E6                    ; C223
    STA GridBlockAddr           ; C225
    LDA #$00                    ; C228
    STA GridBlockAddr+1         ; C22A
    LDA #$00                    ; C22D
    STA GridRowCount            ; C22F
    LDA #$80                    ; C232
    STA CursorX                 ; C234
    LDA #$85                    ; C237
    STA CursorY                 ; C239
    LDA #$00                    ; C23C
    STA PadDirection            ; C23E
    LDA #$00                    ; C241
    STA CursorMoveStep          ; C243
    LDA #$04                    ; C246
    STA CursorMoveDir           ; C248
    LDA #$00                    ; C24B
    STA Unused081A              ; C24D
    STA Unused081A+1            ; C250
    STA Unused081A+2            ; C253
    STA Unused0819              ; C256
    LDA #$00                    ; C259
    STA FigX                    ; C25B
    STA FigY                    ; C25E
    LDA #$00                    ; C261
    STA Unused0815              ; C263
    LDA #$80                    ; C266
    STA WalkerX                 ; C268
    LDA #$30                    ; C26B
    STA WalkerY                 ; C26D
    LDA #$80                    ; C270
    STA PartnerX                ; C272
    LDA #$80                    ; C275
    STA PartnerY                ; C277
    LDA #$02                    ; C27A
    STA PartnerFacing           ; C27C
    STA WalkerFacing            ; C27F
    LDA #$03                    ; C282
    STA FigTile                 ; C284
    LDA #$02                    ; C287
    STA WalkerCell              ; C289
    STA WalkerPrevCell          ; C28C
    LDA #$0C                    ; C28F
    STA PartnerCell             ; C291
    STA PartnerPrevCell         ; C294
    LDA #$00                    ; C297
    STA WalkerHalfDone          ; C299
    LDA #$11                    ; C29C
    STA PartnerTileStep         ; C29E
    LDA #$00                    ; C2A1
    STA WalkerTile              ; C2A3
    STA WalkerTileStep          ; C2A6
    LDA #$00                    ; C2A9
    STA FigCellStepX            ; C2AB
    STA FigCellStepY            ; C2AE
    LDA #$00                    ; C2B1
    STA WalkerPathHalf          ; C2B3
    STA Unused0830              ; C2B6
    LDA #$00                    ; C2B9
    STA ClockOnes               ; C2BB
    LDA #$05                    ; C2BE
    STA ClockTens               ; C2C0
    LDA #$01                    ; C2C3
    STA ClockHundreds           ; C2C5
    LDA #$00                    ; C2C8
    STA WalkerDelay             ; C2CA
    LDA #$00                    ; C2CD
    STA WalkerCellStepX         ; C2CF
    STA WalkerCellStepY         ; C2D2
    STA PartnerCellStepX        ; C2D5
    STA PartnerCellStepY        ; C2D8
    LDA #$01                    ; C2DB
    STA ShowScoreOnes           ; C2DD
    STA ShowScoreHundreds       ; C2E0
    STA ShowScoreTens           ; C2E3
    STA ShowScoreThousands      ; C2E6
    LDA #$00                    ; C2E9
    STA ItemsTaken              ; C2EB
    LDA #$00                    ; C2EE
    STA FiguresTouching         ; C2F0
    STA ScoreCarry1             ; C2F3
    STA ScoreCarry2             ; C2F6
    STA ScoreCarry3             ; C2F9
    STA ItemBonus               ; C2FC
    STA Unused087A              ; C2FF
    STA HeldTile                ; C302
    RTS                         ; C305
PlayLevel:
; stage 0, sprite CHR and palettes, LoadAndDrawTileGrid; frame loop: A held TrySlideTileAtCursor, d-pad direction into $080B, cursor, figures, CheckFiguresTouch, Start PauseGame, CheckWalkerAtGate, DrawStatusDigits; ends when $085F = 1
    LDA #$00                    ; C306
    STA StageStartScrollY       ; C308
    LDA #$00                    ; C30A
    STA StageStartScrollX       ; C30C
    LDA #$00                    ; C30E
    JSR LoadStageNumber         ; C310
    LDA #$05                    ; C313
    STA Addr8000Bank            ; C315
    JSR MapRom8000              ; C317
    LDA #$00                    ; C31A
    STA $00                     ; C31C
    LDA #$00                    ; C31E
    STA $01                     ; C320
    LDA #$0C                    ; C322
    STA SprChrSetup             ; C324
    JSR SetSpriteChrBanks       ; C326
    LDA #<B16D_8A47             ; C329
    STA $04                     ; C32B
    LDA #>B16D_8A47             ; C32D
    STA $05                     ; C32F
    JSR LoadPaletteBlocks       ; C331
    JSR LoadAndDrawTileGrid     ; C334
    JSR EndFrameWithPalette     ; C337
    LDA #$00                    ; C33A
    STA SndRequest              ; C33C
LC33F:
    JSR JmpClrACTFun            ; C33F
    JSR JmpBiosKeyFun           ; C342
    LDA PadHeld                 ; C345
    AND #$80                    ; C347
    BEQ LC34E                   ; C349
    JSR TrySlideTileAtCursor    ; C34B
LC34E:
    LDA PadHeld                 ; C34E
    AND #$08                    ; C350
    BEQ LC35C                   ; C352
    LDA #$01                    ; C354
    STA PadDirection            ; C356
    JMP LC383                   ; C359
LC35C:
    LDA PadHeld                 ; C35C
    AND #$04                    ; C35E
    BEQ LC36A                   ; C360
    LDA #$02                    ; C362
    STA PadDirection            ; C364
    JMP LC383                   ; C367
LC36A:
    LDA PadHeld                 ; C36A
    AND #$02                    ; C36C
    BEQ LC378                   ; C36E
    LDA #$03                    ; C370
    STA PadDirection            ; C372
    JMP LC383                   ; C375
LC378:
    LDA PadHeld                 ; C378
    AND #$01                    ; C37A
    BEQ LC383                   ; C37C
    LDA #$04                    ; C37E
    STA PadDirection            ; C380
LC383:
    JSR UpdateCursorMove        ; C383
    LDA #$05                    ; C386
    STA Addr8000Bank            ; C388
    JSR MapRom8000              ; C38A
    LDA #$22                    ; C38D
    LDX CursorX                 ; C38F
    LDY CursorY                 ; C392
    JSR DrawSpriteAt            ; C395
    JSR DrawWalker              ; C398
    JSR DrawSecondFigure        ; C39B
    JSR CheckFiguresTouch       ; C39E
    LDA ItemATaken              ; C3A1
    CMP #$00                    ; C3A4
    BNE LC3BA                   ; C3A6
    LDA #$05                    ; C3A8
    STA Addr8000Bank            ; C3AA
    JSR MapRom8000              ; C3AC
    LDA #$1B                    ; C3AF
    LDX ItemAX                  ; C3B1
    LDY ItemAY                  ; C3B4
    JSR DrawSpriteAt            ; C3B7
LC3BA:
    LDA ItemBTaken              ; C3BA
    CMP #$00                    ; C3BD
    BNE LC3D3                   ; C3BF
    LDA #$05                    ; C3C1
    STA Addr8000Bank            ; C3C3
    JSR MapRom8000              ; C3C5
    LDA #$1F                    ; C3C8
    LDX ItemBX                  ; C3CA
    LDY EVTYPosiL               ; C3CD
    JSR DrawSpriteAt            ; C3D0
LC3D3:
    LDA #$00                    ; C3D3
    STA PadDirection            ; C3D5
    LDA PadPressed              ; C3D8
    AND #$10                    ; C3DA
    BEQ LC3EB                   ; C3DC
    LDA #$FE                    ; C3DE
    STA SndRequest              ; C3E0
    JSR PauseGame               ; C3E3
    LDA #$00                    ; C3E6
    STA SndRequest              ; C3E8
LC3EB:
    JSR CheckWalkerAtGate       ; C3EB
    LDA LevelDone               ; C3EE
    CMP #$01                    ; C3F1
    BEQ LC3FE                   ; C3F3
    JSR DrawStatusDigits        ; C3F5
    JSR EndFrame                ; C3F8
    JMP LC33F                   ; C3FB
LC3FE:
    JSR ClearScreenFrame        ; C3FE
    LDA #$00                    ; C401
    STA IRQEnable               ; C403
    RTS                         ; C405
CheckFiguresTouch:
; figures closer than 10 pixels in X and 5 in Y: sound $11 once and $0868 = 1; while set counts $0869 up every 4 frames
    LDA WalkerX                 ; C406
    CMP PartnerX                ; C409
    BCC LC41C                   ; C40C
    LDA WalkerX                 ; C40E
    SEC                         ; C411
    SBC PartnerX                ; C412
    CMP #$0A                    ; C415
    BCC LC42A                   ; C417
    JMP LC462                   ; C419
LC41C:
    LDA PartnerX                ; C41C
    SEC                         ; C41F
    SBC WalkerX                 ; C420
    CMP #$0A                    ; C423
    BCC LC42A                   ; C425
    JMP LC462                   ; C427
LC42A:
    LDA WalkerY                 ; C42A
    CMP PartnerY                ; C42D
    BCC LC440                   ; C430
    LDA WalkerY                 ; C432
    SEC                         ; C435
    SBC PartnerY                ; C436
    CMP #$05                    ; C439
    BCC LC44E                   ; C43B
    JMP LC462                   ; C43D
LC440:
    LDA PartnerY                ; C440
    SEC                         ; C443
    SBC WalkerY                 ; C444
    CMP #$05                    ; C447
    BCC LC44E                   ; C449
    JMP LC462                   ; C44B
LC44E:
    LDA FiguresTouching         ; C44E
    CMP #$00                    ; C451
    BNE LC45A                   ; C453
    LDA #$11                    ; C455
    STA SndRequest              ; C457
LC45A:
    LDA #$01                    ; C45A
    STA FiguresTouching         ; C45C
    JMP LC467                   ; C45F
LC462:
    LDA #$00                    ; C462
    STA FiguresTouching         ; C464
LC467:
    LDA FiguresTouching         ; C467
    CMP #$00                    ; C46A
    BNE LC474                   ; C46C
    JSR StepWalker              ; C46E
    JMP LC4A1                   ; C471
LC474:
    INC TouchDivider            ; C474
    LDA TouchDivider            ; C477
    CMP #$04                    ; C47A
    BNE LC4A1                   ; C47C
    LDA #$00                    ; C47E
    STA TouchDivider            ; C480
    INC TouchTimer              ; C483
    LDA TouchTimer              ; C486
    CMP #$C0                    ; C489
    BCC LC490                   ; C48B
    JSR StepWalker              ; C48D
LC490:
    LDA TouchTimer              ; C490
    CMP #$F1                    ; C493
    BNE LC4A1                   ; C495
    LDA #$00                    ; C497
    STA TouchTimer              ; C499
    LDA #$00                    ; C49C
    STA FiguresTouching         ; C49E
LC4A1:
    RTS                         ; C4A1
StepWalker:
; moves the figure at $0817/$0818 one step along the path of its cell; on entering a new cell updates $0847 by +-1/+-5 from $084C/$084D
    LDY WalkerCell              ; C4A2
    LDA TileGrid,Y              ; C4A5
    STA WalkerTile              ; C4A8
    LDA WalkerTileDone          ; C4AB
    CMP #$01                    ; C4AE
    BNE LC4B5                   ; C4B0
    JMP LC4B8                   ; C4B2
LC4B5:
    JMP LC57B                   ; C4B5
LC4B8:
    LDA #$00                    ; C4B8
    STA WalkerTileDone          ; C4BA
    LDA #$00                    ; C4BD
    STA WalkerHalfDone          ; C4BF
    LDA #$00                    ; C4C2
    STA WalkerDelay             ; C4C4
    LDA WalkerCell              ; C4C7
    STA WalkerPrevCell          ; C4CA
    LDA WalkerCellStepX         ; C4CD
    CMP #$00                    ; C4D0
    BEQ LC4F0                   ; C4D2
    LDA WalkerCellStepX         ; C4D4
    AND #$80                    ; C4D7
    BEQ LC4E7                   ; C4D9
    LDA WalkerCell              ; C4DB
    SEC                         ; C4DE
    SBC #$01                    ; C4DF
    STA WalkerCell              ; C4E1
    JMP LC4F0                   ; C4E4
LC4E7:
    LDA WalkerCell              ; C4E7
    CLC                         ; C4EA
    ADC #$01                    ; C4EB
    STA WalkerCell              ; C4ED
LC4F0:
    LDA WalkerCellStepY         ; C4F0
    CMP #$00                    ; C4F3
    BEQ LC513                   ; C4F5
    LDA WalkerCellStepY         ; C4F7
    AND #$80                    ; C4FA
    BEQ LC50A                   ; C4FC
    LDA WalkerCell              ; C4FE
    SEC                         ; C501
    SBC #$05                    ; C502
    STA WalkerCell              ; C504
    JMP LC513                   ; C507
LC50A:
    LDA WalkerCell              ; C50A
    CLC                         ; C50D
    ADC #$05                    ; C50E
    STA WalkerCell              ; C510
LC513:
    LDA #$00                    ; C513
    STA WalkerCellStepX         ; C515
    STA WalkerCellStepY         ; C518
    LDY WalkerCell              ; C51B
    LDA TileGrid,Y              ; C51E
    STA WalkerTile              ; C521
    LDA WalkerExitSide          ; C524
    STA FigExitSide             ; C527
    LDA WalkerTile              ; C52A
    STA FigTile                 ; C52D
    LDA WalkerPrevCell          ; C530
    STA FigPrevCell             ; C533
    LDA WalkerCell              ; C536
    STA FigCell                 ; C539
    LDA WalkerPathHalf          ; C53C
    STA FigPathHalf             ; C53F
    LDA WalkerTileStep          ; C542
    STA FigTileStep             ; C545
    LDA WalkerX                 ; C548
    STA FigX                    ; C54B
    LDA WalkerY                 ; C54E
    STA FigY                    ; C551
    JSR CheckTileEntry          ; C554
    LDA FigX                    ; C557
    STA WalkerX                 ; C55A
    LDA FigY                    ; C55D
    STA WalkerY                 ; C560
    LDA FigCell                 ; C563
    STA WalkerCell              ; C566
    LDA FigPrevCell             ; C569
    STA WalkerPrevCell          ; C56C
    LDA FigPathHalf             ; C56F
    STA WalkerPathHalf          ; C572
    LDA FigTileStep             ; C575
    STA WalkerTileStep          ; C578
LC57B:
    INC WalkerDelay             ; C57B
    LDA WalkerDelay             ; C57E
    CMP #$05                    ; C581
    BNE LC588                   ; C583
    JMP LC58B                   ; C585
LC588:
    JMP LC679                   ; C588
LC58B:
    LDA #$00                    ; C58B
    STA WalkerDelay             ; C58D
    LDA WalkerTile              ; C590
    CMP #$05                    ; C593
    BNE LC5D0                   ; C595
    LDA WalkerFacing            ; C597
    CMP #$01                    ; C59A
    BNE LC5A6                   ; C59C
    LDA #$06                    ; C59E
    STA WalkerTile              ; C5A0
    JMP LC5D0                   ; C5A3
LC5A6:
    LDA WalkerFacing            ; C5A6
    CMP #$02                    ; C5A9
    BNE LC5B5                   ; C5AB
    LDA #$06                    ; C5AD
    STA WalkerTile              ; C5AF
    JMP LC5D0                   ; C5B2
LC5B5:
    LDA WalkerFacing            ; C5B5
    CMP #$03                    ; C5B8
    BNE LC5C4                   ; C5BA
    LDA #$01                    ; C5BC
    STA WalkerTile              ; C5BE
    JMP LC5D0                   ; C5C1
LC5C4:
    LDA WalkerFacing            ; C5C4
    CMP #$04                    ; C5C7
    BNE LC5D0                   ; C5C9
    LDA #$01                    ; C5CB
    STA WalkerTile              ; C5CD
LC5D0:
    LDA WalkerCell              ; C5D0
    STA FigCell                 ; C5D3
    LDA WalkerTile              ; C5D6
    STA FigTile                 ; C5D9
    LDA WalkerDelay             ; C5DC
    STA FigDelay                ; C5DF
    LDA WalkerPrevCell          ; C5E2
    STA FigPrevCell             ; C5E5
    LDA WalkerFacing            ; C5E8
    STA FigFacing               ; C5EB
    LDA WalkerX                 ; C5EE
    STA FigX                    ; C5F1
    LDA WalkerY                 ; C5F4
    STA FigY                    ; C5F7
    LDA WalkerHalfDone          ; C5FA
    STA FigHalfDone             ; C5FD
    LDA WalkerExitSide          ; C600
    STA FigExitSide             ; C603
    LDA WalkerPathHalf          ; C606
    STA FigPathHalf             ; C609
    INC WalkerTileStep          ; C60C
    LDA WalkerTileDone          ; C60F
    STA FigTileDone             ; C612
    LDA WalkerTileStep          ; C615
    STA FigTileStep             ; C618
    JSR StepFigureOnTile        ; C61B
    LDA FigTileStep             ; C61E
    STA WalkerTileStep          ; C621
    LDA FigCell                 ; C624
    STA WalkerCell              ; C627
    LDA FigTile                 ; C62A
    STA WalkerTile              ; C62D
    STA FigDelay                ; C630
    LDA WalkerDelay             ; C633
    LDA FigPrevCell             ; C636
    STA WalkerPrevCell          ; C639
    LDA FigFacing               ; C63C
    STA WalkerFacing            ; C63F
    LDA FigX                    ; C642
    STA WalkerX                 ; C645
    LDA FigY                    ; C648
    STA WalkerY                 ; C64B
    LDA FigCellStepX            ; C64E
    STA WalkerCellStepX         ; C651
    LDA FigCellStepY            ; C654
    STA WalkerCellStepY         ; C657
    LDA FigHalfDone             ; C65A
    STA WalkerHalfDone          ; C65D
    LDA FigExitSide             ; C660
    STA WalkerExitSide          ; C663
    LDA FigPathHalf             ; C666
    STA WalkerPathHalf          ; C669
    LDA FigTileDone             ; C66C
    STA WalkerTileDone          ; C66F
    LDA WalkerTileStep          ; C672
    CMP #$0F                    ; C675
    BNE LC679                   ; C677
LC679:
    LDY PartnerCell             ; C679
    LDA TileGrid,Y              ; C67C
    STA PartnerTile             ; C67F
    LDA PartnerTileDone         ; C682
    CMP #$01                    ; C685
    BNE LC68C                   ; C687
    JMP LC68F                   ; C689
LC68C:
    JMP LC752                   ; C68C
LC68F:
    LDA #$00                    ; C68F
    STA PartnerTileDone         ; C691
    LDA #$00                    ; C694
    STA PartnerHalfDone         ; C696
    LDA #$00                    ; C699
    STA PartnerDelay            ; C69B
    LDA PartnerCell             ; C69E
    STA PartnerPrevCell         ; C6A1
    LDA PartnerCellStepX        ; C6A4
    CMP #$00                    ; C6A7
    BEQ LC6C7                   ; C6A9
    LDA PartnerCellStepX        ; C6AB
    AND #$80                    ; C6AE
    BEQ LC6BE                   ; C6B0
    LDA PartnerCell             ; C6B2
    SEC                         ; C6B5
    SBC #$01                    ; C6B6
    STA PartnerCell             ; C6B8
    JMP LC6C7                   ; C6BB
LC6BE:
    LDA PartnerCell             ; C6BE
    CLC                         ; C6C1
    ADC #$01                    ; C6C2
    STA PartnerCell             ; C6C4
LC6C7:
    LDA PartnerCellStepY        ; C6C7
    CMP #$00                    ; C6CA
    BEQ LC6EA                   ; C6CC
    LDA PartnerCellStepY        ; C6CE
    AND #$80                    ; C6D1
    BEQ LC6E1                   ; C6D3
    LDA PartnerCell             ; C6D5
    SEC                         ; C6D8
    SBC #$05                    ; C6D9
    STA PartnerCell             ; C6DB
    JMP LC6EA                   ; C6DE
LC6E1:
    LDA PartnerCell             ; C6E1
    CLC                         ; C6E4
    ADC #$05                    ; C6E5
    STA PartnerCell             ; C6E7
LC6EA:
    LDA #$00                    ; C6EA
    STA PartnerCellStepX        ; C6EC
    STA PartnerCellStepY        ; C6EF
    LDY PartnerCell             ; C6F2
    LDA TileGrid,Y              ; C6F5
    STA PartnerTile             ; C6F8
    LDA PartnerExitSide         ; C6FB
    STA FigExitSide             ; C6FE
    LDA PartnerTile             ; C701
    STA FigTile                 ; C704
    LDA PartnerPrevCell         ; C707
    STA FigPrevCell             ; C70A
    LDA PartnerCell             ; C70D
    STA FigCell                 ; C710
    LDA PartnerPathHalf         ; C713
    STA FigPathHalf             ; C716
    LDA PartnerTileStep         ; C719
    STA FigTileStep             ; C71C
    LDA PartnerX                ; C71F
    STA FigX                    ; C722
    LDA PartnerY                ; C725
    STA FigY                    ; C728
    JSR CheckTileEntry          ; C72B
    LDA FigX                    ; C72E
    STA PartnerX                ; C731
    LDA FigY                    ; C734
    STA PartnerY                ; C737
    LDA FigCell                 ; C73A
    STA PartnerCell             ; C73D
    LDA FigPrevCell             ; C740
    STA PartnerPrevCell         ; C743
    LDA FigPathHalf             ; C746
    STA PartnerPathHalf         ; C749
    LDA FigTileStep             ; C74C
    STA PartnerTileStep         ; C74F
LC752:
    INC PartnerDelay            ; C752
    LDA PartnerDelay            ; C755
    CMP #$05                    ; C758
    BNE LC75F                   ; C75A
    JMP LC762                   ; C75C
LC75F:
    JMP LC86C                   ; C75F
LC762:
    LDA #$00                    ; C762
    STA PartnerDelay            ; C764
    LDA PartnerTile             ; C767
    CMP #$05                    ; C76A
    BNE LC7A7                   ; C76C
    LDA PartnerFacing           ; C76E
    CMP #$01                    ; C771
    BNE LC77D                   ; C773
    LDA #$06                    ; C775
    STA PartnerTile             ; C777
    JMP LC7A7                   ; C77A
LC77D:
    LDA PartnerFacing           ; C77D
    CMP #$02                    ; C780
    BNE LC78C                   ; C782
    LDA #$06                    ; C784
    STA PartnerTile             ; C786
    JMP LC7A7                   ; C789
LC78C:
    LDA PartnerFacing           ; C78C
    CMP #$03                    ; C78F
    BNE LC79B                   ; C791
    LDA #$01                    ; C793
    STA PartnerTile             ; C795
    JMP LC7A7                   ; C798
LC79B:
    LDA PartnerFacing           ; C79B
    CMP #$04                    ; C79E
    BNE LC7A7                   ; C7A0
    LDA #$01                    ; C7A2
    STA PartnerTile             ; C7A4
LC7A7:
    LDA PartnerCell             ; C7A7
    STA FigCell                 ; C7AA
    LDA PartnerTile             ; C7AD
    STA FigTile                 ; C7B0
    LDA PartnerDelay            ; C7B3
    STA FigDelay                ; C7B6
    LDA PartnerPrevCell         ; C7B9
    STA FigPrevCell             ; C7BC
    LDA PartnerFacing           ; C7BF
    STA FigFacing               ; C7C2
    LDA PartnerX                ; C7C5
    STA FigX                    ; C7C8
    LDA PartnerY                ; C7CB
    STA FigY                    ; C7CE
    LDA PartnerHalfDone         ; C7D1
    STA FigHalfDone             ; C7D4
    LDA PartnerExitSide         ; C7D7
    STA FigExitSide             ; C7DA
    LDA PartnerPathHalf         ; C7DD
    STA FigPathHalf             ; C7E0
    INC PartnerTileStep         ; C7E3
    LDA PartnerTileDone         ; C7E6
    STA FigTileDone             ; C7E9
    LDA PartnerTileStep         ; C7EC
    STA FigTileStep             ; C7EF
    LDA ItemATaken              ; C7F2
    STA SavedItemATaken         ; C7F5
    LDA ItemBTaken              ; C7F8
    STA SavedItemBTaken         ; C7FB
    LDA #$01                    ; C7FE
    STA ItemATaken              ; C800
    STA ItemBTaken              ; C803
    JSR StepFigureOnTile        ; C806
    LDA SavedItemATaken         ; C809
    STA ItemATaken              ; C80C
    LDA SavedItemBTaken         ; C80F
    STA ItemBTaken              ; C812
    LDA FigTileStep             ; C815
    STA PartnerTileStep         ; C818
    LDA FigCell                 ; C81B
    STA PartnerCell             ; C81E
    LDA FigTile                 ; C821
    STA PartnerTile             ; C824
    STA FigDelay                ; C827
    LDA PartnerDelay            ; C82A
    LDA FigPrevCell             ; C82D
    STA PartnerPrevCell         ; C830
    LDA FigFacing               ; C833
    STA PartnerFacing           ; C836
    STA PartnerFacingCopy       ; C839
    LDA FigX                    ; C83C
    STA PartnerX                ; C83F
    LDA FigY                    ; C842
    STA PartnerY                ; C845
    LDA FigCellStepX            ; C848
    STA PartnerCellStepX        ; C84B
    LDA FigCellStepY            ; C84E
    STA PartnerCellStepY        ; C851
    LDA FigHalfDone             ; C854
    STA PartnerHalfDone         ; C857
    LDA FigExitSide             ; C85A
    STA PartnerExitSide         ; C85D
    LDA FigPathHalf             ; C860
    STA PartnerPathHalf         ; C863
    LDA FigTileDone             ; C866
    STA PartnerTileDone         ; C869
LC86C:
    RTS                         ; C86C
CheckTileEntry:
; on a figure's working copy ($081E-$082D): tile type $081E against the list of tiles open from entry side $082D (tables $D71E, $D723, $D728, $D72E); not open: TurnFigureBack; open: path half $0821 (for some tiles by position $081F)
    LDA FigExitSide             ; C86D
    CMP #$00                    ; C870
    BNE LC897                   ; C872
    LDA #$04                    ; C874
    STA TileListIndex           ; C876
LC879:
    LDY TileListIndex           ; C879
    LDA LD71E,Y                 ; C87C
    CMP FigTile                 ; C87F
    BEQ LC88F                   ; C882
    DEC TileListIndex           ; C884
    BNE LC879                   ; C887
    JSR TurnFigureBack          ; C889
    JMP LC963                   ; C88C
LC88F:
    LDA #$01                    ; C88F
    STA FigPathHalf             ; C891
    JMP LC963                   ; C894
LC897:
    LDA FigExitSide             ; C897
    CMP #$01                    ; C89A
    BNE LC8C1                   ; C89C
    LDA #$04                    ; C89E
    STA TileListIndex           ; C8A0
LC8A3:
    LDY TileListIndex           ; C8A3
    LDA LD723,Y                 ; C8A6
    CMP FigTile                 ; C8A9
    BEQ LC8B9                   ; C8AC
    DEC TileListIndex           ; C8AE
    BNE LC8A3                   ; C8B1
    JSR TurnFigureBack          ; C8B3
    JMP LC963                   ; C8B6
LC8B9:
    LDA #$00                    ; C8B9
    STA FigPathHalf             ; C8BB
    JMP LC963                   ; C8BE
LC8C1:
    LDA FigExitSide             ; C8C1
    CMP #$02                    ; C8C4
    BNE LC916                   ; C8C6
    LDA #$05                    ; C8C8
    STA TileListIndex           ; C8CA
LC8CD:
    LDY TileListIndex           ; C8CD
    LDA LD728,Y                 ; C8D0
    CMP FigTile                 ; C8D3
    BEQ LC8E3                   ; C8D6
    DEC TileListIndex           ; C8D8
    BNE LC8CD                   ; C8DB
    JSR TurnFigureBack          ; C8DD
    JMP LC963                   ; C8E0
LC8E3:
    LDA FigX                    ; C8E3
    CMP #$35                    ; C8E6
    BCS LC8F0                   ; C8E8
    JSR TurnFigureBack          ; C8EA
    JMP LC963                   ; C8ED
LC8F0:
    LDA FigTile                 ; C8F0
    CMP #$02                    ; C8F3
    BNE LC8FF                   ; C8F5
    LDA #$00                    ; C8F7
    STA FigPathHalf             ; C8F9
    JMP LC963                   ; C8FC
LC8FF:
    LDA FigTile                 ; C8FF
    CMP #$08                    ; C902
    BNE LC90E                   ; C904
    LDA #$00                    ; C906
    STA FigPathHalf             ; C908
    JMP LC963                   ; C90B
LC90E:
    LDA #$01                    ; C90E
    STA FigPathHalf             ; C910
    JMP LC963                   ; C913
LC916:
    LDA FigExitSide             ; C916
    CMP #$03                    ; C919
    BNE LC963                   ; C91B
    LDA #$05                    ; C91D
    STA TileListIndex           ; C91F
LC922:
    LDY TileListIndex           ; C922
    LDA LD72E,Y                 ; C925
    CMP FigTile                 ; C928
    BEQ LC938                   ; C92B
    DEC TileListIndex           ; C92D
    BNE LC922                   ; C930
    JSR TurnFigureBack          ; C932
    JMP LC963                   ; C935
LC938:
    LDA FigExitSide             ; C938
    CMP #$03                    ; C93B
    BNE LC94C                   ; C93D
    LDA FigX                    ; C93F
    CMP #$CF                    ; C942
    BCC LC94C                   ; C944
    JSR TurnFigureBack          ; C946
    JMP LC963                   ; C949
LC94C:
    LDA FigTile                 ; C94C
    CMP #$07                    ; C94F
    BNE LC95B                   ; C951
    LDA #$01                    ; C953
    STA FigPathHalf             ; C955
    JMP LC963                   ; C958
LC95B:
    LDA #$00                    ; C95B
    STA FigPathHalf             ; C95D
    JMP LC963                   ; C960
LC963:
    RTS                         ; C963
TurnFigureBack:
; flips the path half $0821, cell $0827 = previous cell $082C, step count $0822 = 0
    LDA FigPathHalf             ; C964
    EOR #$01                    ; C967
    STA FigPathHalf             ; C969
    LDA FigPrevCell             ; C96C
    STA FigCell                 ; C96F
    LDA #$00                    ; C972
    STA FigTileStep             ; C974
    RTS                         ; C977
StepFigureOnTile:
; working copy: $0823 = 1 after step $11, at step $20 the count restarts and $0829 = 1; then moves $081F/$0820 one pixel along the path of tile type $081E (half $0821), setting direction $0824, cell step $082A/$082B and exit side $082D
    LDA FigTileStep             ; C978
    CMP #$11                    ; C97B
    BCC LC995                   ; C97D
    LDA #$01                    ; C97F
    STA FigHalfDone             ; C981
    LDA FigTileStep             ; C984
    CMP #$20                    ; C987
    BNE LC995                   ; C989
    LDA #$00                    ; C98B
    STA FigTileStep             ; C98D
    LDA #$01                    ; C990
    STA FigTileDone             ; C992
LC995:
    LDA FigTile                 ; C995
    CMP #$01                    ; C998
    BNE LC9D7                   ; C99A
    LDA FigPathHalf             ; C99C
    CMP #$00                    ; C99F
    BNE LC9BD                   ; C9A1
    LDA #$04                    ; C9A3
    STA FigFacing               ; C9A5
    INC FigX                    ; C9A8
    LDA #$01                    ; C9AB
    STA FigCellStepX            ; C9AD
    LDA #$00                    ; C9B0
    STA FigCellStepY            ; C9B2
    LDA #$03                    ; C9B5
    STA FigExitSide             ; C9B7
    JMP StepFigureOnTileDone    ; C9BA
LC9BD:
    DEC FigX                    ; C9BD
    LDA #$03                    ; C9C0
    STA FigFacing               ; C9C2
    LDA #$81                    ; C9C5
    STA FigCellStepX            ; C9C7
    LDA #$00                    ; C9CA
    STA FigCellStepY            ; C9CC
    LDA #$02                    ; C9CF
    STA FigExitSide             ; C9D1
    JMP StepFigureOnTileDone    ; C9D4
LC9D7:
    LDA FigTile                 ; C9D7
    CMP #$02                    ; C9DA
    BNE LCA3D                   ; C9DC
    LDA FigPathHalf             ; C9DE
    CMP #$00                    ; C9E1
    BNE LCA11                   ; C9E3
    LDA FigHalfDone             ; C9E5
    CMP #$00                    ; C9E8
    BNE LC9F7                   ; C9EA
    DEC FigX                    ; C9EC
    LDA #$03                    ; C9EF
    STA FigFacing               ; C9F1
    JMP StepFigureOnTileDone    ; C9F4
LC9F7:
    LDA #$02                    ; C9F7
    STA FigFacing               ; C9F9
    INC FigY                    ; C9FC
    LDA #$00                    ; C9FF
    STA FigCellStepX            ; CA01
    LDA #$01                    ; CA04
    STA FigCellStepY            ; CA06
    LDA #$01                    ; CA09
    STA FigExitSide             ; CA0B
    JMP StepFigureOnTileDone    ; CA0E
LCA11:
    LDA FigHalfDone             ; CA11
    CMP #$00                    ; CA14
    BNE LCA23                   ; CA16
    LDA #$01                    ; CA18
    STA FigFacing               ; CA1A
    DEC FigY                    ; CA1D
    JMP StepFigureOnTileDone    ; CA20
LCA23:
    LDA #$04                    ; CA23
    STA FigFacing               ; CA25
    INC FigX                    ; CA28
    LDA #$01                    ; CA2B
    STA FigCellStepX            ; CA2D
    LDA #$00                    ; CA30
    STA FigCellStepY            ; CA32
    LDA #$03                    ; CA35
    STA FigExitSide             ; CA37
    JMP StepFigureOnTileDone    ; CA3A
LCA3D:
    LDA FigTile                 ; CA3D
    CMP #$03                    ; CA40
    BNE LCAA3                   ; CA42
    LDA FigPathHalf             ; CA44
    CMP #$00                    ; CA47
    BNE LCA77                   ; CA49
    LDA FigHalfDone             ; CA4B
    CMP #$00                    ; CA4E
    BNE LCA5D                   ; CA50
    INC FigY                    ; CA52
    LDA #$02                    ; CA55
    STA FigFacing               ; CA57
    JMP StepFigureOnTileDone    ; CA5A
LCA5D:
    INC FigX                    ; CA5D
    LDA #$04                    ; CA60
    STA FigFacing               ; CA62
    LDA #$01                    ; CA65
    STA FigCellStepX            ; CA67
    LDA #$00                    ; CA6A
    STA FigCellStepY            ; CA6C
    LDA #$03                    ; CA6F
    STA FigExitSide             ; CA71
    JMP StepFigureOnTileDone    ; CA74
LCA77:
    LDA FigHalfDone             ; CA77
    CMP #$00                    ; CA7A
    BNE LCA89                   ; CA7C
    DEC FigX                    ; CA7E
    LDA #$03                    ; CA81
    STA FigFacing               ; CA83
    JMP StepFigureOnTileDone    ; CA86
LCA89:
    DEC FigY                    ; CA89
    LDA #$01                    ; CA8C
    STA FigFacing               ; CA8E
    LDA #$00                    ; CA91
    STA FigCellStepX            ; CA93
    LDA #$81                    ; CA96
    STA FigCellStepY            ; CA98
    LDA #$00                    ; CA9B
    STA FigExitSide             ; CA9D
    JMP StepFigureOnTileDone    ; CAA0
LCAA3:
    LDA FigTile                 ; CAA3
    CMP #$04                    ; CAA6
    BNE LCB09                   ; CAA8
    LDA FigPathHalf             ; CAAA
    CMP #$00                    ; CAAD
    BNE LCADD                   ; CAAF
    LDA FigHalfDone             ; CAB1
    CMP #$00                    ; CAB4
    BNE LCAC3                   ; CAB6
    INC FigX                    ; CAB8
    LDA #$04                    ; CABB
    STA FigFacing               ; CABD
    JMP StepFigureOnTileDone    ; CAC0
LCAC3:
    INC FigY                    ; CAC3
    LDA #$02                    ; CAC6
    STA FigFacing               ; CAC8
    LDA #$00                    ; CACB
    STA FigCellStepX            ; CACD
    LDA #$01                    ; CAD0
    STA FigCellStepY            ; CAD2
    LDA #$01                    ; CAD5
    STA FigExitSide             ; CAD7
    JMP StepFigureOnTileDone    ; CADA
LCADD:
    LDA FigHalfDone             ; CADD
    CMP #$00                    ; CAE0
    BNE LCAEF                   ; CAE2
    DEC FigY                    ; CAE4
    LDA #$01                    ; CAE7
    STA FigFacing               ; CAE9
    JMP StepFigureOnTileDone    ; CAEC
LCAEF:
    DEC FigX                    ; CAEF
    LDA #$03                    ; CAF2
    STA FigFacing               ; CAF4
    LDA #$81                    ; CAF7
    STA FigCellStepX            ; CAF9
    LDA #$00                    ; CAFC
    STA FigCellStepY            ; CAFE
    LDA #$02                    ; CB01
    STA FigExitSide             ; CB03
    JMP StepFigureOnTileDone    ; CB06
LCB09:
    LDA FigTile                 ; CB09
    CMP #$05                    ; CB0C
    BNE LCB13                   ; CB0E
    JMP StepFigureOnTileDone    ; CB10
LCB13:
    LDA FigTile                 ; CB13
    CMP #$06                    ; CB16
    BNE LCB55                   ; CB18
    LDA FigPathHalf             ; CB1A
    CMP #$00                    ; CB1D
    BNE LCB3B                   ; CB1F
    INC FigY                    ; CB21
    LDA #$02                    ; CB24
    STA FigFacing               ; CB26
    LDA #$00                    ; CB29
    STA FigCellStepX            ; CB2B
    LDA #$01                    ; CB2E
    STA FigCellStepY            ; CB30
    LDA #$01                    ; CB33
    STA FigExitSide             ; CB35
    JMP StepFigureOnTileDone    ; CB38
LCB3B:
    DEC FigY                    ; CB3B
    LDA #$01                    ; CB3E
    STA FigFacing               ; CB40
    LDA #$00                    ; CB43
    STA FigCellStepX            ; CB45
    LDA #$81                    ; CB48
    STA FigCellStepY            ; CB4A
    LDA #$00                    ; CB4D
    STA FigExitSide             ; CB4F
    JMP StepFigureOnTileDone    ; CB52
LCB55:
    LDA FigTile                 ; CB55
    CMP #$07                    ; CB58
    BNE LCBBB                   ; CB5A
    LDA FigPathHalf             ; CB5C
    CMP #$00                    ; CB5F
    BNE LCB8F                   ; CB61
    LDA FigHalfDone             ; CB63
    CMP #$00                    ; CB66
    BNE LCB75                   ; CB68
    INC FigY                    ; CB6A
    LDA #$02                    ; CB6D
    STA FigFacing               ; CB6F
    JMP StepFigureOnTileDone    ; CB72
LCB75:
    DEC FigX                    ; CB75
    LDA #$03                    ; CB78
    STA FigFacing               ; CB7A
    LDA #$81                    ; CB7D
    STA FigCellStepX            ; CB7F
    LDA #$00                    ; CB82
    STA FigCellStepY            ; CB84
    LDA #$02                    ; CB87
    STA FigExitSide             ; CB89
    JMP StepFigureOnTileDone    ; CB8C
LCB8F:
    LDA FigHalfDone             ; CB8F
    CMP #$00                    ; CB92
    BNE LCBA1                   ; CB94
    INC FigX                    ; CB96
    LDA #$04                    ; CB99
    STA FigFacing               ; CB9B
    JMP StepFigureOnTileDone    ; CB9E
LCBA1:
    DEC FigY                    ; CBA1
    LDA #$01                    ; CBA4
    STA FigFacing               ; CBA6
    LDA #$00                    ; CBA9
    STA FigCellStepX            ; CBAB
    LDA #$81                    ; CBAE
    STA FigCellStepY            ; CBB0
    LDA #$00                    ; CBB3
    STA FigExitSide             ; CBB5
    JMP StepFigureOnTileDone    ; CBB8
LCBBB:
    LDA FigTile                 ; CBBB
    CMP #$08                    ; CBBE
    BNE LCC02                   ; CBC0
    LDA FigHalfDone             ; CBC2
    CMP #$00                    ; CBC5
    BNE LCBD4                   ; CBC7
    DEC FigX                    ; CBC9
    LDA #$03                    ; CBCC
    STA FigFacing               ; CBCE
    JMP StepFigureOnTileDone    ; CBD1
LCBD4:
    INC FigX                    ; CBD4
    LDA #$04                    ; CBD7
    STA FigFacing               ; CBD9
    LDA #$01                    ; CBDC
    STA FigCellStepX            ; CBDE
    LDA #$00                    ; CBE1
    STA FigCellStepY            ; CBE3
    LDA #$03                    ; CBE6
    STA FigExitSide             ; CBE8
    LDA ItemATaken              ; CBEB
    CMP #$00                    ; CBEE
    BNE LCBFF                   ; CBF0
    LDA #$01                    ; CBF2
    STA ItemATaken              ; CBF4
    LDA #$12                    ; CBF7
    STA SndRequest              ; CBF9
    INC ItemsTaken              ; CBFC
LCBFF:
; data region $2DCBFF-$2DCBFF (code): code reachable from executed code but not decoded: INC fall-through at $CBFC, reached by BNE at $CB5A
    .byte $4C
; data region $2DCC00-$2DCC00 (code): bank 16E $CC00: low operand byte of JMP $CC49 at $CBFF, straight-line code after INC $0864 at $CBFC (decoded code); not run in the recordings; the read flag in the log is only the discarded read of the page-crossing BNE at $CCF1; the bytes after it are noted at $CC01
    .byte $49
; data region $2DCC01-$2DCC01 (code): code reachable from executed code but not decoded: INC fall-through at $CBFC, reached by BNE at $CB5A
    .byte $CC
LCC02:
    LDA FigTile                 ; CC02
    CMP #$09                    ; CC05
    BNE StepFigureOnTileDone    ; CC07
    LDA FigHalfDone             ; CC09
    CMP #$00                    ; CC0C
    BNE LCC1B                   ; CC0E
    INC FigX                    ; CC10
    LDA #$04                    ; CC13
    STA FigFacing               ; CC15
    JMP StepFigureOnTileDone    ; CC18
LCC1B:
    DEC FigX                    ; CC1B
    LDA #$03                    ; CC1E
    STA FigFacing               ; CC20
    LDA #$81                    ; CC23
    STA FigCellStepX            ; CC25
    LDA #$00                    ; CC28
    STA FigCellStepY            ; CC2A
    LDA #$02                    ; CC2D
    STA FigExitSide             ; CC2F
    LDA ItemBTaken              ; CC32
    CMP #$00                    ; CC35
    BNE LCC46                   ; CC37
    LDA #$01                    ; CC39
    STA ItemBTaken              ; CC3B
    LDA #$12                    ; CC3E
    STA SndRequest              ; CC40
    INC ItemsTaken              ; CC43
LCC46:
    JMP StepFigureOnTileDone    ; CC46
StepFigureOnTileDone:
; the RTS that ends StepFigureOnTile; its per-tile-type branches jump here (JMPs from $C9BA, $C9D4, $C9F4, $CA0E, $CA20)
    RTS                         ; CC49
DrawWalker:
; animation frame $0844 (0-3, every 10 frames) and sprite by direction $084B at $0817/$0818; a different two-frame animation once $0868 is set
    LDA FiguresTouching         ; CC4A
    CMP #$00                    ; CC4D
    BEQ LCC54                   ; CC4F
    JMP LCCE9                   ; CC51
LCC54:
    INC WalkerAnimTimer         ; CC54
    LDA WalkerAnimTimer         ; CC57
    CMP #$0A                    ; CC5A
    BNE LCC72                   ; CC5C
    LDA #$00                    ; CC5E
    STA WalkerAnimTimer         ; CC60
    INC WalkerAnimFrame         ; CC63
    LDA WalkerAnimFrame         ; CC66
    CMP #$04                    ; CC69
    BNE LCC72                   ; CC6B
    LDA #$00                    ; CC6D
    STA WalkerAnimFrame         ; CC6F
LCC72:
    LDA WalkerFacing            ; CC72
    CMP #$01                    ; CC75
    BNE LCC8F                   ; CC77
    LDA #$05                    ; CC79
    STA Addr8000Bank            ; CC7B
    JSR MapRom8000              ; CC7D
    LDY WalkerAnimFrame         ; CC80
    LDA LD74C,Y                 ; CC83
    LDX WalkerX                 ; CC86
    LDY WalkerY                 ; CC89
    JSR DrawSpriteAt            ; CC8C
LCC8F:
    LDA WalkerFacing            ; CC8F
    CMP #$02                    ; CC92
    BNE LCCAC                   ; CC94
    LDA #$05                    ; CC96
    STA Addr8000Bank            ; CC98
    JSR MapRom8000              ; CC9A
    LDY WalkerAnimFrame         ; CC9D
    LDA LD750,Y                 ; CCA0
    LDX WalkerX                 ; CCA3
    LDY WalkerY                 ; CCA6
    JSR DrawSpriteAt            ; CCA9
LCCAC:
    LDA WalkerFacing            ; CCAC
    CMP #$03                    ; CCAF
    BNE LCCC9                   ; CCB1
    LDA #$05                    ; CCB3
    STA Addr8000Bank            ; CCB5
    JSR MapRom8000              ; CCB7
    LDY WalkerAnimFrame         ; CCBA
    LDA LD754,Y                 ; CCBD
    LDX WalkerX                 ; CCC0
    LDY WalkerY                 ; CCC3
    JSR DrawSpriteAt            ; CCC6
LCCC9:
    LDA WalkerFacing            ; CCC9
    CMP #$04                    ; CCCC
    BNE LCCE6                   ; CCCE
    LDA #$05                    ; CCD0
    STA Addr8000Bank            ; CCD2
    JSR MapRom8000              ; CCD4
    LDY WalkerAnimFrame         ; CCD7
    LDA LD758,Y                 ; CCDA
    LDX WalkerX                 ; CCDD
    LDY WalkerY                 ; CCE0
    JSR DrawSpriteAt            ; CCE3
LCCE6:
    JMP LCD85                   ; CCE6
LCCE9:
    INC WalkerTouchTimer        ; CCE9
    LDA WalkerTouchTimer        ; CCEC
    CMP #$10                    ; CCEF
    BNE LCD00                   ; CCF1
    LDA #$00                    ; CCF3
    STA $CD00                   ; CCF5
    LDA WalkerAnimFrame         ; CCF8
    EOR #$01                    ; CCFB
    STA WalkerAnimFrame         ; CCFD
LCD00:
    LDA WalkerFacing            ; CD00
    CMP #$04                    ; CD03
    BNE LCD20                   ; CD05
    LDA #$05                    ; CD07
    STA Addr8000Bank            ; CD09
    JSR MapRom8000              ; CD0B
    LDY WalkerAnimFrame         ; CD0E
    LDA LD75C,Y                 ; CD11
    LDX WalkerX                 ; CD14
    LDY WalkerY                 ; CD17
    JSR DrawSpriteAt            ; CD1A
    JMP LCD85                   ; CD1D
LCD20:
    LDA WalkerFacing            ; CD20
    CMP #$03                    ; CD23
    BNE LCD40                   ; CD25
    LDA #$05                    ; CD27
    STA Addr8000Bank            ; CD29
    JSR MapRom8000              ; CD2B
    LDY WalkerAnimFrame         ; CD2E
    LDA LD760,Y                 ; CD31
    LDX WalkerX                 ; CD34
    LDY WalkerY                 ; CD37
    JSR DrawSpriteAt            ; CD3A
    JMP LCD85                   ; CD3D
LCD40:
    LDA WalkerFacing            ; CD40
    CMP #$02                    ; CD43
    BNE LCD64                   ; CD45
    LDA #$05                    ; CD47
    STA Addr8000Bank            ; CD49
    JSR MapRom8000              ; CD4B
    LDA WalkerX                 ; CD4E
    SEC                         ; CD51
    SBC #$05                    ; CD52
    TAX                         ; CD54
    LDY WalkerAnimFrame         ; CD55
    LDA LD75C,Y                 ; CD58
    LDY WalkerY                 ; CD5B
    JSR DrawSpriteAt            ; CD5E
    JMP LCD85                   ; CD61
LCD64:
    LDA WalkerFacing            ; CD64
    CMP #$01                    ; CD67
    BNE LCD85                   ; CD69
    LDA #$05                    ; CD6B
    STA Addr8000Bank            ; CD6D
    JSR MapRom8000              ; CD6F
    LDA WalkerX                 ; CD72
    CLC                         ; CD75
    ADC #$04                    ; CD76
    TAX                         ; CD78
    LDY WalkerAnimFrame         ; CD79
    LDA LD760,Y                 ; CD7C
    LDY WalkerY                 ; CD7F
    JSR DrawSpriteAt            ; CD82
LCD85:
    RTS                         ; CD85
DrawSecondFigure:
; animation frame $0846 (0-3, every 10 frames) and sprite by direction $085E at $0813/$0814; a different animation once $0868 is set
    LDA FiguresTouching         ; CD86
    CMP #$00                    ; CD89
    BEQ LCD90                   ; CD8B
    JMP LCE25                   ; CD8D
LCD90:
    INC PartnerAnimTimer        ; CD90
    LDA PartnerAnimTimer        ; CD93
    CMP #$0A                    ; CD96
    BNE LCDAE                   ; CD98
    LDA #$00                    ; CD9A
    STA PartnerAnimTimer        ; CD9C
    INC PartnerAnimFrame        ; CD9F
    LDA PartnerAnimFrame        ; CDA2
    CMP #$04                    ; CDA5
    BNE LCDAE                   ; CDA7
    LDA #$00                    ; CDA9
    STA PartnerAnimFrame        ; CDAB
LCDAE:
    LDA PartnerFacing           ; CDAE
    CMP #$01                    ; CDB1
    BNE LCDCB                   ; CDB3
    LDA #$05                    ; CDB5
    STA Addr8000Bank            ; CDB7
    JSR MapRom8000              ; CDB9
    LDY PartnerAnimFrame        ; CDBC
    LDA LD734,Y                 ; CDBF
    LDX PartnerX                ; CDC2
    LDY PartnerY                ; CDC5
    JSR DrawSpriteAt            ; CDC8
LCDCB:
    LDA PartnerFacing           ; CDCB
    CMP #$02                    ; CDCE
    BNE LCDE8                   ; CDD0
    LDA #$05                    ; CDD2
    STA Addr8000Bank            ; CDD4
    JSR MapRom8000              ; CDD6
    LDY PartnerAnimFrame        ; CDD9
    LDA LD738,Y                 ; CDDC
    LDX PartnerX                ; CDDF
    LDY PartnerY                ; CDE2
    JSR DrawSpriteAt            ; CDE5
LCDE8:
    LDA PartnerFacing           ; CDE8
    CMP #$03                    ; CDEB
    BNE LCE05                   ; CDED
    LDA #$05                    ; CDEF
    STA Addr8000Bank            ; CDF1
    JSR MapRom8000              ; CDF3
    LDY PartnerAnimFrame        ; CDF6
    LDA LD73C,Y                 ; CDF9
    LDX PartnerX                ; CDFC
    LDY PartnerY                ; CDFF
    JSR DrawSpriteAt            ; CE02
LCE05:
    LDA PartnerFacing           ; CE05
    CMP #$04                    ; CE08
    BNE LCE22                   ; CE0A
    LDA #$05                    ; CE0C
    STA Addr8000Bank            ; CE0E
    JSR MapRom8000              ; CE10
    LDY PartnerAnimFrame        ; CE13
    LDA LD740,Y                 ; CE16
    LDX PartnerX                ; CE19
    LDY PartnerY                ; CE1C
    JSR DrawSpriteAt            ; CE1F
LCE22:
    JMP LCEC1                   ; CE22
LCE25:
    INC PartnerTouchTimer       ; CE25
    LDA PartnerTouchTimer       ; CE28
    CMP #$18                    ; CE2B
    BNE LCE3C                   ; CE2D
    LDA #$00                    ; CE2F
    STA PartnerTouchTimer       ; CE31
    LDA PartnerAnimFrame        ; CE34
    EOR #$01                    ; CE37
    STA PartnerAnimFrame        ; CE39
LCE3C:
    LDA PartnerFacing           ; CE3C
    CMP #$03                    ; CE3F
    BNE LCE5C                   ; CE41
    LDA #$05                    ; CE43
    STA Addr8000Bank            ; CE45
    JSR MapRom8000              ; CE47
    LDY PartnerAnimFrame        ; CE4A
    LDA LD744,Y                 ; CE4D
    LDX PartnerX                ; CE50
    LDY PartnerY                ; CE53
    JSR DrawSpriteAt            ; CE56
    JMP LCEC1                   ; CE59
LCE5C:
    LDA PartnerFacing           ; CE5C
    CMP #$04                    ; CE5F
    BNE LCE7C                   ; CE61
    LDA #$05                    ; CE63
    STA Addr8000Bank            ; CE65
    JSR MapRom8000              ; CE67
    LDY PartnerAnimFrame        ; CE6A
    LDA LD748,Y                 ; CE6D
    LDX PartnerX                ; CE70
    LDY PartnerY                ; CE73
    JSR DrawSpriteAt            ; CE76
    JMP LCEC1                   ; CE79
LCE7C:
    LDA PartnerFacing           ; CE7C
    CMP #$01                    ; CE7F
    BEQ LCEA0                   ; CE81
    LDA #$05                    ; CE83
    STA Addr8000Bank            ; CE85
    JSR MapRom8000              ; CE87
    LDA PartnerX                ; CE8A
    SEC                         ; CE8D
    SBC #$04                    ; CE8E
    TAX                         ; CE90
    LDY PartnerAnimFrame        ; CE91
    LDA LD748,Y                 ; CE94
    LDY PartnerY                ; CE97
    JSR DrawSpriteAt            ; CE9A
    JMP LCEC1                   ; CE9D
LCEA0:
    LDA PartnerFacing           ; CEA0
    CMP #$02                    ; CEA3
    BEQ LCEC1                   ; CEA5
    LDA #$05                    ; CEA7
    STA Addr8000Bank            ; CEA9
    JSR MapRom8000              ; CEAB
    LDA PartnerX                ; CEAE
    CLC                         ; CEB1
    ADC #$04                    ; CEB2
    TAX                         ; CEB4
    LDY PartnerAnimFrame        ; CEB5
    LDA LD744,Y                 ; CEB8
    LDY PartnerY                ; CEBB
    JSR DrawSpriteAt            ; CEBE
LCEC1:
    RTS                         ; CEC1
GridRowColToCell:
; cell $0811 = (row $0810 - 1) * 5 + column $080F
    LDA EVTAction               ; CEC2
    CMP #$01                    ; CEC5
    BNE LCED2                   ; CEC7
    LDA CursorColumn            ; CEC9
    STA CursorCell              ; CECC
    JMP LCF08                   ; CECF
LCED2:
    LDA EVTAction               ; CED2
    CMP #$02                    ; CED5
    BNE LCEE5                   ; CED7
    LDA CursorColumn            ; CED9
    CLC                         ; CEDC
    ADC #$05                    ; CEDD
    STA CursorCell              ; CEDF
    JMP LCF08                   ; CEE2
LCEE5:
    LDA EVTAction               ; CEE5
    CMP #$03                    ; CEE8
    BNE LCEF8                   ; CEEA
    LDA CursorColumn            ; CEEC
    CLC                         ; CEEF
    ADC #$0A                    ; CEF0
    STA CursorCell              ; CEF2
    JMP LCF08                   ; CEF5
LCEF8:
    LDA EVTAction               ; CEF8
    CMP #$04                    ; CEFB
    BNE LCF08                   ; CEFD
    LDA CursorColumn            ; CEFF
    CLC                         ; CF02
    ADC #$0F                    ; CF03
    STA CursorCell              ; CF05
LCF08:
    RTS                         ; CF08
TrySlideTileAtCursor:
; cursor Y $080A ($45/$65/$85/$A5) -> row $0810, X $0809 ($40-$C0) -> column $080F; GridRowColToCell; unless the cell holds a figure ($0853, $0847), the slide code at $D782
    LDA CursorY                 ; CF09
    CMP #$45                    ; CF0C
    BNE LCF18                   ; CF0E
    LDA #$01                    ; CF10
    STA EVTAction               ; CF12
    JMP LCF48                   ; CF15
LCF18:
    LDA CursorY                 ; CF18
    CMP #$65                    ; CF1B
    BNE LCF27                   ; CF1D
    LDA #$02                    ; CF1F
    STA EVTAction               ; CF21
    JMP LCF48                   ; CF24
LCF27:
    LDA CursorY                 ; CF27
    CMP #$85                    ; CF2A
    BNE LCF36                   ; CF2C
    LDA #$03                    ; CF2E
    STA EVTAction               ; CF30
    JMP LCF48                   ; CF33
LCF36:
    LDA CursorY                 ; CF36
    CMP #$A5                    ; CF39
    BNE LCF45                   ; CF3B
    LDA #$04                    ; CF3D
    STA EVTAction               ; CF3F
    JMP LCF48                   ; CF42
LCF45:
    JMP LCFA6                   ; CF45
LCF48:
    LDA CursorX                 ; CF48
    CMP #$40                    ; CF4B
    BNE LCF57                   ; CF4D
    LDA #$00                    ; CF4F
    STA CursorColumn            ; CF51
    JMP LCF90                   ; CF54
LCF57:
    LDA CursorX                 ; CF57
    CMP #$60                    ; CF5A
    BNE LCF66                   ; CF5C
    LDA #$01                    ; CF5E
    STA CursorColumn            ; CF60
    JMP LCF90                   ; CF63
LCF66:
    LDA CursorX                 ; CF66
    CMP #$80                    ; CF69
    BNE LCF75                   ; CF6B
    LDA #$02                    ; CF6D
    STA CursorColumn            ; CF6F
    JMP LCF90                   ; CF72
LCF75:
    LDA CursorX                 ; CF75
    CMP #$A0                    ; CF78
    BNE LCF84                   ; CF7A
    LDA #$03                    ; CF7C
    STA CursorColumn            ; CF7E
    JMP LCF90                   ; CF81
LCF84:
    LDA CursorX                 ; CF84
    CMP #$C0                    ; CF87
    BNE LCFA6                   ; CF89
    LDA #$04                    ; CF8B
    STA CursorColumn            ; CF8D
LCF90:
    JSR GridRowColToCell        ; CF90
    LDA CursorCell              ; CF93
    CMP PartnerCell             ; CF96
    BEQ LCFA6                   ; CF99
    LDA CursorCell              ; CF9B
    CMP WalkerCell              ; CF9E
    BEQ LCFA6                   ; CFA1
    JSR TrySlideTile            ; CFA3
LCFA6:
    RTS                         ; CFA6
UpdateCursorMove:
; latches the direction $080B in $080E and moves the cursor 2 pixels a frame until it reaches the next tile
    LDA PadDirection            ; CFA7
    CMP #$00                    ; CFAA
    BEQ LCFC0                   ; CFAC
    LDA CursorMoveStep          ; CFAE
    CMP #$00                    ; CFB1
    BNE LCFC0                   ; CFB3
    LDA PadDirection            ; CFB5
    STA CursorMoveDir           ; CFB8
    LDA #$01                    ; CFBB
    STA CursorMoveStep          ; CFBD
LCFC0:
    LDA CursorMoveStep          ; CFC0
    CMP #$00                    ; CFC3
    BEQ LD034                   ; CFC5
    LDA CursorMoveDir           ; CFC7
    CMP #$03                    ; CFCA
    BNE LCFDE                   ; CFCC
    LDA CursorX                 ; CFCE
    CMP #$42                    ; CFD1
    BCC LCFDB                   ; CFD3
    DEC CursorX                 ; CFD5
    DEC CursorX                 ; CFD8
LCFDB:
    JMP LD020                   ; CFDB
LCFDE:
    LDA CursorMoveDir           ; CFDE
    CMP #$01                    ; CFE1
    BNE LCFF5                   ; CFE3
    LDA CursorY                 ; CFE5
    CMP #$47                    ; CFE8
    BCC LCFF2                   ; CFEA
    DEC CursorY                 ; CFEC
    DEC CursorY                 ; CFEF
LCFF2:
    JMP LD020                   ; CFF2
LCFF5:
    LDA CursorMoveDir           ; CFF5
    CMP #$04                    ; CFF8
    BNE LD00C                   ; CFFA
    LDA CursorX                 ; CFFC
    CMP #$C0                    ; CFFF
    BCS LD009                   ; D001
    INC CursorX                 ; D003
    INC CursorX                 ; D006
LD009:
    JMP LD020                   ; D009
LD00C:
    LDA CursorMoveDir           ; D00C
    CMP #$02                    ; D00F
    BNE LD020                   ; D011
    LDA CursorY                 ; D013
    CMP #$A5                    ; D016
    BCS LD020                   ; D018
    INC CursorY                 ; D01A
    INC CursorY                 ; D01D
LD020:
    INC CursorMoveStep          ; D020
    LDA CursorMoveStep          ; D023
    CMP #$11                    ; D026
    BNE LD034                   ; D028
    LDA #$00                    ; D02A
    STA CursorMoveStep          ; D02C
    LDA #$00                    ; D02F
    STA CursorMoveDir           ; D031
LD034:
    RTS                         ; D034
CheckSpecialTile:
; tile type at cell $0811 into $083E; acts on types 8 and 9
    LDY CursorCell              ; D035
    LDA TileGrid,Y              ; D038
    STA SlidTileType            ; D03B
    CMP #$08                    ; D03E
    BNE LD051                   ; D040
    LDA SlideTargetX            ; D042
    STA ItemAX                  ; D045
    LDA SlideTargetY            ; D048
    STA ItemAY                  ; D04B
    JMP LD064                   ; D04E
LD051:
    LDA SlidTileType            ; D051
    CMP #$09                    ; D054
    BNE LD064                   ; D056
    LDA SlideTargetX            ; D058
    STA ItemBX                  ; D05B
    LDA SlideTargetY            ; D05E
    STA EVTYPosiL               ; D061
LD064:
    RTS                         ; D064
LoadAndDrawTileGrid:
; copies the 20 tiles of layout $0808 (pointer table $D5D9) to $0600, drawing one per frame (DrawGridTile)
    LDX BoardLayout             ; D065
    LDA LD5D9,X                 ; D068
    STA $04                     ; D06B
    LDA LD5D9+1,X               ; D06D
    STA $05                     ; D070
    LDY LoadCellIndex           ; D072
    LDA ($04),Y                 ; D075
    STA TileGrid,Y              ; D077
    STA LoadTileType            ; D07A
    JSR DrawGridTile            ; D07D
    JSR EndFrame                ; D080
    INC LoadCellIndex           ; D083
    LDA LoadCellIndex           ; D086
    CMP #$14                    ; D089
    BNE LoadAndDrawTileGrid     ; D08B
    RTS                         ; D08D
DrawGridTile:
; tile type $0803 -> screen-block offset; queues the 4x4 block at the cell's address
    LDA LoadTileType            ; D08E
    CMP #$01                    ; D091
    BNE LD0A0                   ; D093
    LDA #$E6                    ; D095
    STA $04                     ; D097
    LDA #$00                    ; D099
    STA $05                     ; D09B
    JMP LD13F                   ; D09D
LD0A0:
    LDA LoadTileType            ; D0A0
    CMP #$02                    ; D0A3
    BNE LD0B2                   ; D0A5
    LDA #$EA                    ; D0A7
    STA $04                     ; D0A9
    LDA #$00                    ; D0AB
    STA $05                     ; D0AD
    JMP LD13F                   ; D0AF
LD0B2:
    LDA LoadTileType            ; D0B2
    CMP #$03                    ; D0B5
    BNE LD0C4                   ; D0B7
    LDA #$EE                    ; D0B9
    STA $04                     ; D0BB
    LDA #$00                    ; D0BD
    STA $05                     ; D0BF
    JMP LD13F                   ; D0C1
LD0C4:
    LDA LoadTileType            ; D0C4
    CMP #$04                    ; D0C7
    BNE LD0D6                   ; D0C9
    LDA #$F2                    ; D0CB
    STA $04                     ; D0CD
    LDA #$00                    ; D0CF
    STA $05                     ; D0D1
    JMP LD13F                   ; D0D3
LD0D6:
    LDA LoadTileType            ; D0D6
    CMP #$05                    ; D0D9
    BNE LD0E8                   ; D0DB
    LDA #$F6                    ; D0DD
    STA $04                     ; D0DF
    LDA #$00                    ; D0E1
    STA $05                     ; D0E3
    JMP LD13F                   ; D0E5
LD0E8:
    LDA LoadTileType            ; D0E8
    CMP #$06                    ; D0EB
    BNE LD0FA                   ; D0ED
    LDA #$66                    ; D0EF
    STA $04                     ; D0F1
    LDA #$01                    ; D0F3
    STA $05                     ; D0F5
    JMP LD13F                   ; D0F7
LD0FA:
    LDA LoadTileType            ; D0FA
    CMP #$07                    ; D0FD
    BNE LD10C                   ; D0FF
    LDA #$6A                    ; D101
    STA $04                     ; D103
    LDA #$01                    ; D105
    STA $05                     ; D107
    JMP LD13F                   ; D109
LD10C:
    LDA LoadTileType            ; D10C
    CMP #$08                    ; D10F
    BNE LD11E                   ; D111
    LDA #$6E                    ; D113
    STA $04                     ; D115
    LDA #$01                    ; D117
    STA $05                     ; D119
    JMP LD13F                   ; D11B
LD11E:
    LDA LoadTileType            ; D11E
    CMP #$09                    ; D121
    BNE LD130                   ; D123
    LDA #$72                    ; D125
    STA $04                     ; D127
    LDA #$01                    ; D129
    STA $05                     ; D12B
    JMP LD13F                   ; D12D
LD130:
    LDA LoadTileType            ; D130
    CMP #$00                    ; D133
    BNE LD154                   ; D135
    LDA #$76                    ; D137
    STA $04                     ; D139
    LDA #$01                    ; D13B
    STA $05                     ; D13D
LD13F:
    LDA GridBlockAddr           ; D13F
    STA $02                     ; D142
    LDA GridBlockAddr+1         ; D144
    STA $03                     ; D147
    LDA #$04                    ; D149
    STA $06                     ; D14B
    LDA #$04                    ; D14D
    STA $07                     ; D14F
    JSR QueueScreenBlock        ; D151
LD154:
    LDA GridBlockAddr           ; D154
    CLC                         ; D157
    ADC #$04                    ; D158
    STA GridBlockAddr           ; D15A
    INC GridColumnCount         ; D15D
    LDA GridColumnCount         ; D160
    CMP #$05                    ; D163
    BNE LD1A2                   ; D165
    LDA #$00                    ; D167
    STA GridColumnCount         ; D169
    INC GridRowCount            ; D16C
    LDA GridRowCount            ; D16F
    CMP #$01                    ; D172
    BNE LD180                   ; D174
    LDA #$66                    ; D176
    STA GridBlockAddr           ; D178
    LDA #$01                    ; D17B
    STA GridBlockAddr+1         ; D17D
LD180:
    LDA GridRowCount            ; D180
    CMP #$02                    ; D183
    BNE LD191                   ; D185
    LDA #$E6                    ; D187
    STA GridBlockAddr           ; D189
    LDA #$01                    ; D18C
    STA GridBlockAddr+1         ; D18E
LD191:
    LDA GridRowCount            ; D191
    CMP #$03                    ; D194
    BNE LD1A2                   ; D196
    LDA #$66                    ; D198
    STA GridBlockAddr           ; D19A
    LDA #$02                    ; D19D
    STA GridBlockAddr+1         ; D19F
LD1A2:
    RTS                         ; D1A2
CheckWalkerAtGate:
; walker at X $70-$8F and Y >= $B0: draws it, sound $10, ShowResultScreen, $085F = 1 and resets the figures
    LDA WalkerX                 ; D1A3
    CMP #$70                    ; D1A6
    BCC LD1B8                   ; D1A8
    LDA WalkerX                 ; D1AA
    CMP #$90                    ; D1AD
    BCS LD1B8                   ; D1AF
    LDA WalkerY                 ; D1B1
    CMP #$B0                    ; D1B4
    BCS LD1BB                   ; D1B6
LD1B8:
    JMP LD28B                   ; D1B8
LD1BB:
    LDA #$05                    ; D1BB
    STA Addr8000Bank            ; D1BD
    JSR MapRom8000              ; D1BF
    LDY WalkerAnimFrame         ; D1C2
    LDA LD750,Y                 ; D1C5
    LDX #$80                    ; D1C8
    LDY WalkerY                 ; D1CA
    JSR DrawSpriteAt            ; D1CD
    LDA #$10                    ; D1D0
    STA SndRequest              ; D1D2
    LDA BoardLayout             ; D1D5
    CMP #$0F                    ; D1D8
    BCC LD1EF                   ; D1DA
    JSR AddClockToScore         ; D1DC
    JSR ShowResultScreen        ; D1DF
    LDA #$01                    ; D1E2
    STA GameEnded               ; D1E4
    LDA #$01                    ; D1E7
    STA LevelDone               ; D1E9
    JMP LD29C                   ; D1EC
LD1EF:
    JSR ShowLevelClearScreen    ; D1EF
    LDA QuitChoice              ; D1F2
    CMP #$00                    ; D1F5
    BEQ LD1FC                   ; D1F7
    JMP LD28B                   ; D1F9
LD1FC:
    LDA #$00                    ; D1FC
    STA ItemAX                  ; D1FE
    STA ItemAY                  ; D201
    STA ItemBX                  ; D204
    STA EVTYPosiL               ; D207
    LDA LevelBase               ; D20A
    CMP #$07                    ; D20D
    BCC LD220                   ; D20F
    LDA #$C0                    ; D211
    STA ItemBX                  ; D213
    LDA #$A8                    ; D216
    STA EVTYPosiL               ; D218
    LDA #$00                    ; D21B
    STA ItemBTaken              ; D21D
LD220:
    LDA LevelBase               ; D220
    CMP #$04                    ; D223
    BNE LD236                   ; D225
    LDA #$40                    ; D227
    STA ItemAX                  ; D229
    LDA #$A5                    ; D22C
    STA ItemAY                  ; D22E
    LDA #$00                    ; D231
    STA ItemATaken              ; D233
LD236:
    LDA LevelBase               ; D236
    CMP #$0C                    ; D239
    BNE LD24C                   ; D23B
    LDA #$C0                    ; D23D
    STA ItemAX                  ; D23F
    LDA #$68                    ; D242
    STA ItemAY                  ; D244
    LDA #$00                    ; D247
    STA ItemATaken              ; D249
LD24C:
    LDA RandomSeed              ; D24C
    AND #$02                    ; D24E
    CLC                         ; D250
    ADC LevelBase               ; D251
    STA BoardLayout             ; D254
    LDA #$01                    ; D257
    STA LevelDone               ; D259
    LDA BoardLayout             ; D25C
    CMP #$10                    ; D25F
    BNE LD272                   ; D261
    LDA #$C0                    ; D263
    STA ItemAX                  ; D265
    LDA #$65                    ; D268
    STA ItemAY                  ; D26A
    LDA #$00                    ; D26D
    STA ItemATaken              ; D26F
LD272:
    LDA BoardLayout             ; D272
    CMP #$12                    ; D275
    BNE LD288                   ; D277
    LDA #$A0                    ; D279
    STA ItemAX                  ; D27B
    LDA #$85                    ; D27E
    STA ItemAY                  ; D280
    LDA #$00                    ; D283
    STA ItemBTaken              ; D285
LD288:
    JMP LD29C                   ; D288
LD28B:
    LDA QuitChoice              ; D28B
    CMP #$01                    ; D28E
    BNE LD29C                   ; D290
    LDA #$01                    ; D292
    STA GameEnded               ; D294
    LDA #$01                    ; D297
    STA LevelDone               ; D299
LD29C:
    RTS                         ; D29C
; data region $2DD29D-$2DD29D (unused): bank 16E $D29D: first byte (LDA opcode) of the routine at $D29D (LDA $0830 / CMP #$18 / BCS $D2CD / INC $0830 / LDA #$05 / STA $30 / JSR $E15E / LDY #$00 / LDA $D770,Y / LDX #$78 / LDY #$77 / JSR $E4E6 / LDA #$05 / STA $30 ...), which counts $0830 up to $18 and draws two sprite frames (tables $D770/$D77B) at ($78,$77) and ($98,$77); nothing reaches it: it follows the RTS at $D29C, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 168-16F gives $D29D; the read flag in the log is only the discarded read after the RTS at $D29C; the bytes after it are noted at $D29E
    .byte $AD
; data region $2DD29E-$2DD2CD (unused): rest of a routine at $D29D that nothing calls (its first byte is identified): if $0830 < $18 it counts $0830 up and draws sprite frames $D770 (entry 0, frame $33) at ($78,$77) and $D77B (entry 0, frame $34) at ($98,$77) with DrawSpriteAt, bank 5; RTS at $D2CD; no JSR/JMP, word or immediate pair for $D29D in banks 168-16F
    .byte $30,$08,$C9,$18,$B0,$29,$EE,$30,$08,$A9,$05,$85,$30,$20,$5E,$E1
    .byte $A0,$00,$B9,$70,$D7,$A2,$78,$A0,$77,$20,$E6,$E4,$A9,$05,$85,$30
    .byte $20,$5E,$E1,$A0,$00,$B9,$7B,$D7,$A2,$98,$A0,$77,$20,$E6,$E4,$60
ShowLevelClearScreen:
; stage 1, sprite CHR and palettes, AddClockToScore; each frame Left/Right set the choice $0833 (1/0) and DrawLevelClearDigits, until A is pressed; ClearScreenFrame
    LDA #$00                    ; D2CE
    STA StageStartScrollY       ; D2D0
    LDA #$00                    ; D2D2
    STA StageStartScrollX       ; D2D4
    LDA #$01                    ; D2D6
    JSR LoadStageNumber         ; D2D8
    LDA #$05                    ; D2DB
    STA Addr8000Bank            ; D2DD
    JSR MapRom8000              ; D2DF
    LDA #$00                    ; D2E2
    STA $00                     ; D2E4
    LDA #$00                    ; D2E6
    STA $01                     ; D2E8
    LDA #$0C                    ; D2EA
    STA SprChrSetup             ; D2EC
    JSR SetSpriteChrBanks       ; D2EE
    LDA #$47                    ; D2F1
    STA $04                     ; D2F3
    LDA #$8A                    ; D2F5
    STA $05                     ; D2F7
    JSR LoadPaletteBlocks       ; D2F9
    JSR EndFrameWithPalette     ; D2FC
    JSR AddClockToScore         ; D2FF
LD302:
    JSR JmpClrACTFun            ; D302
    JSR JmpBiosKeyFun           ; D305
    LDA PadPressed              ; D308
    AND #$02                    ; D30A
    BEQ LD313                   ; D30C
    LDA #$01                    ; D30E
    STA QuitChoice              ; D310
LD313:
    LDA PadPressed              ; D313
    AND #$01                    ; D315
    BEQ LD31E                   ; D317
    LDA #$00                    ; D319
    STA QuitChoice              ; D31B
LD31E:
    JSR DrawLevelClearDigits    ; D31E
    JSR EndFrame                ; D321
    LDA PadPressed              ; D324
    AND #$80                    ; D326
    BNE LD32D                   ; D328
    JMP LD302                   ; D32A
LD32D:
    JSR ClearScreenFrame        ; D32D
    RTS                         ; D330
AddClockToScore:
; adds the clock digits $0834-$0836 plus a bonus $0865 (3 when $0864 = 1, 6 when 2) to the score digits $083B, $0839, $083A with carries; unused reads of $5000 before each digit
    LDA ItemsTaken              ; D331
    CMP #$01                    ; D334
    BNE LD340                   ; D336
    LDA #$03                    ; D338
    STA ItemBonus               ; D33A
    JMP LD354                   ; D33D
LD340:
    LDA ItemsTaken              ; D340
    CMP #$02                    ; D343
    BNE LD34F                   ; D345
    LDA #$06                    ; D347
    STA ItemBonus               ; D349
    JMP LD354                   ; D34C
LD34F:
    LDA #$00                    ; D34F
    STA ItemBonus               ; D351
LD354:
    LDA $5000                   ; D354
    LDA ScoreOnes               ; D357
    CLC                         ; D35A
    ADC ClockOnes               ; D35B
    CLC                         ; D35E
    ADC ItemBonus               ; D35F
    STA ScoreOnes               ; D362
    CMP #$0A                    ; D365
    BCC LD38F                   ; D367
    LDA ScoreOnes               ; D369
    CMP #$12                    ; D36C
    BCS LD381                   ; D36E
    LDA ScoreOnes               ; D370
    SEC                         ; D373
    SBC #$0A                    ; D374
    STA ScoreOnes               ; D376
    LDA #$01                    ; D379
    STA ScoreCarry1             ; D37B
    JMP LD38F                   ; D37E
LD381:
    LDA ScoreOnes               ; D381
    SEC                         ; D384
    SBC #$12                    ; D385
    STA ScoreOnes               ; D387
    LDA #$02                    ; D38A
    STA ScoreCarry1             ; D38C
LD38F:
    LDA $5000                   ; D38F
    LDA ScoreTens               ; D392
    CLC                         ; D395
    ADC ClockTens               ; D396
    CLC                         ; D399
    ADC ScoreCarry1             ; D39A
    STA ScoreTens               ; D39D
    CMP #$0A                    ; D3A0
    BCC LD3CA                   ; D3A2
    LDA ScoreTens               ; D3A4
    CMP #$12                    ; D3A7
    BCS LD3BC                   ; D3A9
    LDA ScoreTens               ; D3AB
    SEC                         ; D3AE
    SBC #$0A                    ; D3AF
    STA ScoreTens               ; D3B1
    LDA #$01                    ; D3B4
    STA ScoreCarry2             ; D3B6
    JMP LD3CA                   ; D3B9
LD3BC:
    LDA ScoreTens               ; D3BC
    SEC                         ; D3BF
    SBC #$12                    ; D3C0
    STA ScoreTens               ; D3C2
    LDA #$02                    ; D3C5
    STA ScoreCarry2             ; D3C7
LD3CA:
    LDA $5000                   ; D3CA
    LDA ScoreHundreds           ; D3CD
    CLC                         ; D3D0
    ADC ClockHundreds           ; D3D1
    CLC                         ; D3D4
    ADC ScoreCarry2             ; D3D5
    STA ScoreHundreds           ; D3D8
    CMP #$0A                    ; D3DB
    BCC LD408                   ; D3DD
    STA ScoreHundreds           ; D3DF
    CMP #$12                    ; D3E2
    BCS LD3F7                   ; D3E4
    LDA ScoreHundreds           ; D3E6
    SEC                         ; D3E9
    SBC #$09                    ; D3EA
    STA ScoreHundreds           ; D3EC
    LDA #$01                    ; D3EF
    STA ScoreCarry3             ; D3F1
    JMP LD408                   ; D3F4
LD3F7:
    LDA $5000                   ; D3F7
    LDA ScoreHundreds           ; D3FA
    SEC                         ; D3FD
    SBC #$12                    ; D3FE
    STA ScoreHundreds           ; D400
    LDA #$02                    ; D403
    STA ScoreCarry3             ; D405
LD408:
    LDA ScoreThousands          ; D408
    CLC                         ; D40B
    ADC ScoreCarry3             ; D40C
    STA ScoreThousands          ; D40F
    RTS                         ; D412
DrawStatusDigits:
; clock digits $0836/$0835/$0834 at ($3A-$4A,$DB) and score digits $0838/$083A/$0839/$083B at ($B8-$D0,$DB)
    LDA #$05                    ; D413
    STA Addr8000Bank            ; D415
    JSR MapRom8000              ; D417
    LDY ClockHundreds           ; D41A
    LDA LD771,Y                 ; D41D
    LDX #$3A                    ; D420
    LDY #$DB                    ; D422
    JSR DrawSpriteAt            ; D424
    LDA #$05                    ; D427
    STA Addr8000Bank            ; D429
    JSR MapRom8000              ; D42B
    LDY ClockTens               ; D42E
    LDA LD771,Y                 ; D431
    LDX #$42                    ; D434
    LDY #$DB                    ; D436
    JSR DrawSpriteAt            ; D438
    LDA #$05                    ; D43B
    STA Addr8000Bank            ; D43D
    JSR MapRom8000              ; D43F
    LDY ClockOnes               ; D442
    LDA LD771,Y                 ; D445
    LDX #$4A                    ; D448
    LDY #$DB                    ; D44A
    JSR DrawSpriteAt            ; D44C
    INC ClockFrames             ; D44F
    LDA ClockFrames             ; D452
    CMP #$44                    ; D455
    BNE LD497                   ; D457
    LDA #$00                    ; D459
    STA ClockFrames             ; D45B
    DEC ClockOnes               ; D45E
    LDA ClockOnes               ; D461
    CMP #$FF                    ; D464
    BNE LD47F                   ; D466
    LDA #$09                    ; D468
    STA ClockOnes               ; D46A
    DEC ClockTens               ; D46D
    LDA ClockTens               ; D470
    CMP #$FF                    ; D473
    BNE LD47F                   ; D475
    LDA #$09                    ; D477
    STA ClockTens               ; D479
    DEC ClockHundreds           ; D47C
LD47F:
    LDA ClockHundreds           ; D47F
    CMP #$00                    ; D482
    BNE LD497                   ; D484
    LDA ClockTens               ; D486
    CMP #$00                    ; D489
    BNE LD497                   ; D48B
    LDA ClockOnes               ; D48D
    CMP #$00                    ; D490
    BNE LD497                   ; D492
    JSR ShowTimeUpScreen        ; D494
LD497:
    LDA ShowScoreThousands      ; D497
    CMP #$00                    ; D49A
    BEQ LD4B2                   ; D49C
    LDA #$05                    ; D49E
    STA Addr8000Bank            ; D4A0
    JSR MapRom8000              ; D4A2
    LDY ScoreThousands          ; D4A5
    LDA LD771,Y                 ; D4A8
    LDX #$B8                    ; D4AB
    LDY #$DB                    ; D4AD
    JSR DrawSpriteAt            ; D4AF
LD4B2:
    LDA ShowScoreHundreds       ; D4B2
    CMP #$00                    ; D4B5
    BEQ LD4CD                   ; D4B7
    LDA #$05                    ; D4B9
    STA Addr8000Bank            ; D4BB
    JSR MapRom8000              ; D4BD
    LDY ScoreHundreds           ; D4C0
    LDA LD771,Y                 ; D4C3
    LDX #$C0                    ; D4C6
    LDY #$DB                    ; D4C8
    JSR DrawSpriteAt            ; D4CA
LD4CD:
    LDA ShowScoreTens           ; D4CD
    CMP #$00                    ; D4D0
    BEQ LD4E8                   ; D4D2
    LDA #$05                    ; D4D4
    STA Addr8000Bank            ; D4D6
    JSR MapRom8000              ; D4D8
    LDY ScoreTens               ; D4DB
    LDA LD771,Y                 ; D4DE
    LDX #$C8                    ; D4E1
    LDY #$DB                    ; D4E3
    JSR DrawSpriteAt            ; D4E5
LD4E8:
    LDA ShowScoreOnes           ; D4E8
    CMP #$00                    ; D4EB
    BEQ LD503                   ; D4ED
    LDA #$05                    ; D4EF
    STA Addr8000Bank            ; D4F1
    JSR MapRom8000              ; D4F3
    LDY ScoreOnes               ; D4F6
    LDA LD771,Y                 ; D4F9
    LDX #$D0                    ; D4FC
    LDY #$DB                    ; D4FE
    JSR DrawSpriteAt            ; D500
LD503:
    RTS                         ; D503
; data region $2DD504-$2DD504 (unused): bank 16E $D504: first byte (LDA opcode) of the routine at $D504 (LDA #$00 / STA $58 / LDA #$00 / STA $59 / LDA #$02 / JSR $E4F8 / LDA #$05 / STA $30 / JSR $E15E / LDA #$00 / STA $00 / LDA #$00 / STA $01 / LDA #$0C ...), a screen routine that clears $58/$59, loads stage 2 (JSR $E4F8) and sets up sprite banks and a palette; nothing reaches it: it follows the RTS at $D503, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 168-16F gives $D504; the read flag in the log is only the discarded read after the RTS at $D503; the bytes after it are noted at $D505
    .byte $A9
; data region $2DD505-$2DD50D (unused): bytes of a screen routine at $D504 that nothing calls (the rest of it, $D50E-$D532, is a copy of identified code): LDA #0/STA $58, LDA #0/STA $59, LDA #2 then LoadStageNumber (stage 2, used nowhere else), sprite CHR banks and palette $8A47, then the loop at $D550 (see the next line)
    .byte $00,$85,$58,$A9,$00,$85,$59,$A9,$02,$20,$F8,$E4,$A9,$05,$85,$30
    .byte $20,$5E,$E1,$A9,$00,$85,$00,$A9,$00,$85,$01,$A9,$0C,$85,$B9,$20
    .byte $51,$FA,$A9,$47,$85,$04,$A9,$8A,$85,$05,$20,$9D,$FC,$20
; data region $2DD533-$2DD5C5 (unused): rest of the screen routine at $D504: after queueing a 6 x 2 tile block from screen offset $02C0 to $0302 with QueueScreenBlock $E950, every $1A frames ($086B) it queues the block from $02CD or $030D (alternately, $086C) to $030D, a blinking text block of stage 2, until Start (PadPressed bit 7), then ClearScreenFrame and RTS at $D5C4; a second RTS at $D5C5; no JSR/JMP, word or immediate pair for $D504 in banks 168-16F
    .byte $3F,$E5,$A9,$C0,$85,$04,$A9,$02,$85,$05,$A9,$02,$85,$02,$A9,$03
    .byte $85,$03,$A9,$06,$85,$06,$A9,$02,$85,$07,$20,$50,$E9,$20,$75,$E5
    .byte $20,$78,$E5,$EE,$6B,$08,$AD,$6B,$08,$C9,$1A,$D0,$55,$A9,$00,$8D
    .byte $6B,$08,$AD,$6C,$08,$C9,$00,$D0,$26,$A9,$CD,$85,$04,$A9,$02,$85
    .byte $05,$A9,$0D,$85,$02,$A9,$03,$85,$03,$A9,$06,$85,$06,$A9,$02,$85
    .byte $07,$20,$50,$E9,$AD,$6C,$08,$49,$01,$8D,$6C,$08,$4C,$B5,$D5,$A9
    .byte $0D,$85,$04,$A9,$03,$85,$05,$A9,$0D,$85,$02,$A9,$03,$85,$03,$A9
    .byte $06,$85,$06,$A9,$02,$85,$07,$20,$50,$E9,$AD,$6C,$08,$49,$01,$8D
    .byte $6C,$08,$20,$7B,$E5,$A5,$34,$29,$80,$D0,$03,$4C,$50,$D5,$20,$49
    .byte $E5,$60,$60
; data region $2DD5C6-$2DD5D8 (unused): a routine that nothing calls: LDA RandomSeed, AND #3, JSR JumpTableA with the four words $D5D5-$D5D8, each pointing at one of the four RTS bytes that follow (an empty random dispatch); no JSR/JMP, word or immediate pair for $D5C6 in banks 168-16F
    .byte $A5,$40,$29,$03,$20,$49,$E1,$D5,$D5,$D6,$D5,$D7,$D5,$D8,$D5,$60
    .byte $60,$60,$60
LD5D9:
    .addr LD601                 ; D5D9
; data region $2DD5DB-$2DD5EC (table): bank 16E: pointer table at $D5D9, 10 words indexed by $0808 (LDA $D5D9,X / $D5DA,X at $D068), each pointing at one of the 20-byte records $D601-$D6C9 (the words after the tenth are no longer record pointers)
    .addr LD615                 ; D5DB
    .addr LD629                 ; D5DD
    .addr LD63D                 ; D5DF
    .addr LD651                 ; D5E1
    .addr LD665                 ; D5E3
    .addr LD679                 ; D5E5
    .addr LD68D                 ; D5E7
    .addr LD6A1                 ; D5E9
    .addr LD6B5                 ; D5EB
; data region $2DD5ED-$2DD5FF (unused): an 11th grid layout of 20 tile types (1-9, with 0 for the empty square at index 7 like all ten used layouts) in the format of the records $D601-$D6C8, just before them; the pointer table $D5D9 lists only $D601-$D6B5 (indexed by $0808, 0-9) and no other word or immediate pair gives $D5ED
    .byte $02,$01,$03,$04,$02,$01,$03,$00,$05,$08,$01,$01,$01,$01,$01,$04
    .byte $03,$06,$03,$06
LD601:
    .byte $01,$02,$03,$04,$02,$03,$03,$00,$05,$06,$03,$02,$04,$07,$05,$04
    .byte $03,$01,$03,$06
LD615:
; data region $2DD615-$2DD6C8 (table): bank 16E: 10 records of 20 bytes at $D601, $D615 ... $D6B5 (pointers at $D5D9), copied byte by byte into $0600-$0613 by the loop at $D072-$D08B (Y = $0802, 0 to $13)
    .byte $01,$02,$07,$04,$02,$03,$03,$00,$05,$06,$03,$02,$04,$07,$05,$04
    .byte $03,$01,$03,$06
LD629:
    .byte $01,$04,$03,$03,$02,$06,$07,$00,$05,$03,$02,$02,$04,$07,$02,$08
    .byte $05,$01,$03,$06
LD63D:
    .byte $01,$04,$03,$04,$02,$06,$03,$00,$05,$03,$07,$02,$04,$07,$03,$08
    .byte $05,$01,$02,$06
LD651:
    .byte $01,$03,$07,$03,$02,$03,$04,$00,$05,$06,$02,$02,$01,$07,$01,$04
    .byte $05,$01,$02,$09
LD665:
    .byte $01,$04,$07,$04,$02,$03,$04,$00,$05,$06,$02,$02,$01,$07,$01,$04
    .byte $05,$01,$02,$09
LD679:
    .byte $01,$02,$03,$05,$02,$03,$03,$00,$05,$08,$06,$07,$01,$07,$01,$04
    .byte $07,$01,$02,$09
LD68D:
    .byte $01,$03,$03,$05,$02,$03,$07,$00,$05,$08,$06,$02,$01,$07,$01,$04
    .byte $02,$01,$04,$09
LD6A1:
    .byte $01,$07,$03,$05,$02,$03,$04,$00,$05,$08,$06,$02,$01,$07,$01,$04
    .byte $02,$01,$02,$09
LD6B5:
    .byte $07,$03,$03,$05,$02,$04,$05,$00,$07,$01,$01,$06,$01,$08,$04,$04
    .byte $02,$01,$02,$09
LD6C9:
    .byte $76,$E6,$EA,$EE,$F2,$F6,$66
; data region $2DD6D0-$2DD6DC (table): bank 16E: two 10-byte tables at $D6C9 and $D6D3 (the second starts where the first ends), low and high byte of a source pointer into $04/$05, indexed by the piece number in $0812 ($D7B6/$D7BB and four other pairs), for the block copy JSR $E950
    .byte $6A,$6E,$72
LD6D3:
    .byte $01,$00,$00,$00,$00,$00,$01,$01,$01,$01
LD6DD:
    .byte $E6,$EA,$EE,$F2,$F6,$66,$6A,$6E,$72,$76,$E6
; data region $2DD6E8-$2DD704 (table): bank 16E: two 20-byte tables at $D6DD and $D6F1, one entry per board square ($0600,Y holds 20 squares), into $02 and $03 at $D7A9/$D7AE and four other pairs before JSR $E950
    .byte $EA,$EE,$F2,$F6,$66,$6A,$6E,$72,$76
LD6F1:
    .byte $00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$02
    .byte $02,$02,$02,$02
; data region $2DD705-$2DD71D (unused): a second copy of the four entry-side tile lists $D71E/$D723/$D728/$D72E in the order side 1, 0, 2, 3 ($D709, $D70E, $D713, $D718; entries 1-4 or 1-5 equal those of the used lists), after six $03 bytes that follow the 20-byte table $D6F1; CheckTileEntry reads only the lists at $D71E-$D733 and no operand, word or immediate pair reaches $D705-$D71D
    .byte $03,$03,$03,$03,$03,$03,$05,$06,$07,$00,$02,$04,$05,$06,$00,$01
    .byte $02,$03,$05,$08,$01,$04,$05,$07,$09
LD71E:
; data region $2DD71E-$2DD71E (unused): entry 0 ($00, the empty-square tile type) of the entry-side tile list $D71E: CheckTileEntry scans it from index 4 down to 1 (DEC/BNE at $C8AE-style loops) and never reads index 0
    .byte $00,$02,$04,$05,$06
LD723:
; data region $2DD723-$2DD723 (unused): entry 0 ($00, the empty-square tile type) of the entry-side tile list $D723: CheckTileEntry scans it from index 4 down to 1 (DEC/BNE at $C8AE-style loops) and never reads index 0
    .byte $00,$03,$05,$06,$07
LD728:
; data region $2DD728-$2DD728 (unused): entry 0 ($00, the empty-square tile type) of the entry-side tile list $D728: CheckTileEntry scans it from index 5 down to 1 (DEC/BNE at $C8AE-style loops) and never reads index 0
    .byte $00,$01,$02,$03,$05,$08
LD72E:
; data region $2DD72E-$2DD72E (unused): entry 0 ($00, the empty-square tile type) of the entry-side tile list $D72E: CheckTileEntry scans it from index 5 down to 1 (DEC/BNE at $C8AE-style loops) and never reads index 0
    .byte $00,$01,$04,$05,$07,$09
LD734:
    .byte $08,$09,$08,$09
LD738:
    .byte $00,$01,$00,$01
LD73C:
    .byte $02,$03,$04,$03
LD740:
    .byte $05,$06,$07,$06
LD744:
; data region $2DD744-$2DD763 (table): DrawWalker CC4A/DrawSecondFigure CD86 sprite frame tables, 4 bytes each ($D734-$D763), indexed by animation frame $0844/$0846 (0-3: counter wraps at 4, EOR #1 keeps 0-3)
    .byte $0A,$0B,$0A,$0B
LD748:
    .byte $3B,$3C,$3B,$3C
LD74C:
    .byte $14,$15,$14,$15
LD750:
    .byte $0C,$0D,$0C,$0D
LD754:
    .byte $0E,$10,$0F,$10
LD758:
    .byte $12,$11,$13,$11
LD75C:
    .byte $18,$19,$18,$19
LD760:
    .byte $3D,$3E,$3D,$3E
; data region $2DD764-$2DD770 (unused): sprite frame numbers (all below $3F, frames of the 63-entry table at $16D:$8001) in the format of the frame tables around them ($D734-$D763, digits $D771): $10,$11,$0A-$0F,$2E,$30-$33; only the unused routine $D29D reads one of them ($D770, Y = 0); no other operand or word reaches $D764-$D770
    .byte $10,$11,$0A,$0B,$0C,$0D,$0E,$0F,$2E,$30,$31,$32,$33
LD771:
    .byte $23,$24,$25,$26,$27,$28,$29,$2A,$2B,$2C
; data region $2DD77B-$2DD77F (unused): sprite frame numbers $34-$38 after the ten digit frames $D771-$D77A; only the unused routine $D29D reads one ($D77B, Y = 0); no other operand or word reaches $D77C-$D77F
    .byte $34,$35,$36,$37,$38
LD780:
    .byte $39
LD781:
; data region $2DD781-$2DD781 (table): sprite frame number $3A of the message ShowResultScreen draws: LDA $D781,Y with Y = 0 at $DAC7, then DrawSpriteAt at ($80,$78)
    .byte $3A
TrySlideTile:
; takes tile $0811 into $0812 and looks for the empty neighbour (cell -5, +5, -1, +1) to slide it into
    LDY CursorCell              ; D782
    LDA TileGrid,Y              ; D785
    STA HeldTile                ; D788
    LDA EVTAction               ; D78B
    CMP #$01                    ; D78E
    BEQ LD7E0                   ; D790
    LDA CursorCell              ; D792
    SEC                         ; D795
    SBC #$05                    ; D796
    TAY                         ; D798
    LDA TileGrid,Y              ; D799
    STA NeighbourTile           ; D79C
    CMP #$00                    ; D79F
    BNE LD7E0                   ; D7A1
    LDA HeldTile                ; D7A3
    STA TileGrid,Y              ; D7A6
    LDA LD6DD,Y                 ; D7A9
    STA $02                     ; D7AC
    LDA LD6F1,Y                 ; D7AE
    STA $03                     ; D7B1
    LDY HeldTile                ; D7B3
    LDA LD6C9,Y                 ; D7B6
    STA $04                     ; D7B9
    LDA LD6D3,Y                 ; D7BB
    STA $05                     ; D7BE
    LDA #$04                    ; D7C0
    STA $06                     ; D7C2
    LDA #$04                    ; D7C4
    STA $07                     ; D7C6
    JSR QueueScreenBlock        ; D7C8
    LDA CursorY                 ; D7CB
    SEC                         ; D7CE
    SBC #$20                    ; D7CF
    STA SlideTargetY            ; D7D1
    LDA CursorX                 ; D7D4
    STA SlideTargetX            ; D7D7
    JSR CheckSpecialTile        ; D7DA
    JMP LiftTile                ; D7DD
LD7E0:
    LDA EVTAction               ; D7E0
    CMP #$04                    ; D7E3
    BEQ LD835                   ; D7E5
    LDA CursorCell              ; D7E7
    CLC                         ; D7EA
    ADC #$05                    ; D7EB
    TAY                         ; D7ED
    LDA TileGrid,Y              ; D7EE
    STA NeighbourTile           ; D7F1
    CMP #$00                    ; D7F4
    BNE LD835                   ; D7F6
    LDA HeldTile                ; D7F8
    STA TileGrid,Y              ; D7FB
    LDA LD6DD,Y                 ; D7FE
    STA $02                     ; D801
    LDA LD6F1,Y                 ; D803
    STA $03                     ; D806
    LDY HeldTile                ; D808
    LDA LD6C9,Y                 ; D80B
    STA $04                     ; D80E
    LDA LD6D3,Y                 ; D810
    STA $05                     ; D813
    LDA #$04                    ; D815
    STA $06                     ; D817
    LDA #$04                    ; D819
    STA $07                     ; D81B
    JSR QueueScreenBlock        ; D81D
    LDA CursorY                 ; D820
    CLC                         ; D823
    ADC #$20                    ; D824
    STA SlideTargetY            ; D826
    LDA CursorX                 ; D829
    STA SlideTargetX            ; D82C
    JSR CheckSpecialTile        ; D82F
    JMP LiftTile                ; D832
LD835:
    LDA CursorColumn            ; D835
    CMP #$00                    ; D838
    BEQ LD887                   ; D83A
    LDY CursorCell              ; D83C
    DEY                         ; D83F
    LDA TileGrid,Y              ; D840
    STA NeighbourTile           ; D843
    CMP #$00                    ; D846
    BNE LD887                   ; D848
    LDA HeldTile                ; D84A
    STA TileGrid,Y              ; D84D
    LDA LD6DD,Y                 ; D850
    STA $02                     ; D853
    LDA LD6F1,Y                 ; D855
    STA $03                     ; D858
    LDY HeldTile                ; D85A
    LDA LD6C9,Y                 ; D85D
    STA $04                     ; D860
    LDA LD6D3,Y                 ; D862
    STA $05                     ; D865
    LDA #$04                    ; D867
    STA $06                     ; D869
    LDA #$04                    ; D86B
    STA $07                     ; D86D
    JSR QueueScreenBlock        ; D86F
    LDA CursorX                 ; D872
    SEC                         ; D875
    SBC #$20                    ; D876
    STA SlideTargetX            ; D878
    LDA CursorY                 ; D87B
    STA SlideTargetY            ; D87E
    JSR CheckSpecialTile        ; D881
    JMP LiftTile                ; D884
LD887:
    LDA CursorColumn            ; D887
    CMP #$04                    ; D88A
    BNE LD891                   ; D88C
    JMP LD914                   ; D88E
LD891:
    LDY CursorCell              ; D891
    INY                         ; D894
    LDA TileGrid,Y              ; D895
    STA NeighbourTile           ; D898
    CMP #$00                    ; D89B
    BEQ LD8A2                   ; D89D
    JMP LD914                   ; D89F
LD8A2:
    LDA HeldTile                ; D8A2
    STA TileGrid,Y              ; D8A5
    LDA LD6DD,Y                 ; D8A8
    STA $02                     ; D8AB
    LDA LD6F1,Y                 ; D8AD
    STA $03                     ; D8B0
    LDY HeldTile                ; D8B2
    LDA LD6C9,Y                 ; D8B5
    STA $04                     ; D8B8
    LDA LD6D3,Y                 ; D8BA
    STA $05                     ; D8BD
    LDA #$04                    ; D8BF
    STA $06                     ; D8C1
    LDA #$04                    ; D8C3
    STA $07                     ; D8C5
    JSR QueueScreenBlock        ; D8C7
    LDA CursorX                 ; D8CA
    CLC                         ; D8CD
    ADC #$20                    ; D8CE
    STA SlideTargetX            ; D8D0
    LDA CursorY                 ; D8D3
    STA SlideTargetY            ; D8D6
    JSR CheckSpecialTile        ; D8D9
LiftTile:
; tile at cell $0811 into $0812, empties the cell, queues the empty 4x4 block there, sound $13
    LDY CursorCell              ; D8DC
    LDA TileGrid,Y              ; D8DF
    STA HeldTile                ; D8E2
    LDA #$00                    ; D8E5
    STA TileGrid,Y              ; D8E7
    LDY NeighbourTile           ; D8EA
    LDA LD6C9,Y                 ; D8ED
    STA $04                     ; D8F0
    LDA LD6D3,Y                 ; D8F2
    STA $05                     ; D8F5
    LDY CursorCell              ; D8F7
    LDA LD6DD,Y                 ; D8FA
    STA $02                     ; D8FD
    LDA LD6F1,Y                 ; D8FF
    STA $03                     ; D902
    LDA #$04                    ; D904
    STA $06                     ; D906
    LDA #$04                    ; D908
    STA $07                     ; D90A
    JSR QueueScreenBlock        ; D90C
    LDA #$13                    ; D90F
    STA SndRequest              ; D911
LD914:
    RTS                         ; D914
PauseGame:
; ClrACTFun, draws the pause sprite and the status digits each frame until Start is pressed
    JSR JmpClrACTFun            ; D915
    LDA #$05                    ; D918
    STA Addr8000Bank            ; D91A
    JSR MapRom8000              ; D91C
    LDY #$00                    ; D91F
    LDA LD780,Y                 ; D921
    LDX #$80                    ; D924
    LDY #$76                    ; D926
    JSR DrawSpriteAt            ; D928
    LDA #$05                    ; D92B
    STA Addr8000Bank            ; D92D
    JSR MapRom8000              ; D92F
    LDY ClockHundreds           ; D932
    LDA LD771,Y                 ; D935
    LDX #$3A                    ; D938
    LDY #$DB                    ; D93A
    JSR DrawSpriteAt            ; D93C
    LDA #$05                    ; D93F
    STA Addr8000Bank            ; D941
    JSR MapRom8000              ; D943
    LDY ClockTens               ; D946
    LDA LD771,Y                 ; D949
    LDX #$42                    ; D94C
    LDY #$DB                    ; D94E
    JSR DrawSpriteAt            ; D950
    LDA #$05                    ; D953
    STA Addr8000Bank            ; D955
    JSR MapRom8000              ; D957
    LDY ClockOnes               ; D95A
    LDA LD771,Y                 ; D95D
    LDX #$4A                    ; D960
    LDY #$DB                    ; D962
    JSR DrawSpriteAt            ; D964
    LDA #$05                    ; D967
    STA Addr8000Bank            ; D969
    JSR MapRom8000              ; D96B
    LDY ScoreThousands          ; D96E
    LDA LD771,Y                 ; D971
    LDX #$B8                    ; D974
    LDY #$DB                    ; D976
    JSR DrawSpriteAt            ; D978
    LDA #$05                    ; D97B
    STA Addr8000Bank            ; D97D
    JSR MapRom8000              ; D97F
    LDY ScoreHundreds           ; D982
    LDA LD771,Y                 ; D985
    LDX #$C0                    ; D988
    LDY #$DB                    ; D98A
    JSR DrawSpriteAt            ; D98C
    LDA #$05                    ; D98F
    STA Addr8000Bank            ; D991
    JSR MapRom8000              ; D993
    LDY ScoreTens               ; D996
    LDA LD771,Y                 ; D999
    LDX #$C8                    ; D99C
    LDY #$DB                    ; D99E
    JSR DrawSpriteAt            ; D9A0
    LDA #$05                    ; D9A3
    STA Addr8000Bank            ; D9A5
    JSR MapRom8000              ; D9A7
    LDY ScoreOnes               ; D9AA
    LDA LD771,Y                 ; D9AD
    LDX #$D0                    ; D9B0
    LDY #$DB                    ; D9B2
    JSR DrawSpriteAt            ; D9B4
    LDA #$05                    ; D9B7
    STA Addr8000Bank            ; D9B9
    JSR MapRom8000              ; D9BB
    LDY #$00                    ; D9BE
    LDA LD771,Y                 ; D9C0
    LDX #$D8                    ; D9C3
    LDY #$DB                    ; D9C5
    JSR DrawSpriteAt            ; D9C7
    JSR EndFrame                ; D9CA
    JSR JmpBiosKeyFun           ; D9CD
    LDA PadPressed              ; D9D0
    AND #$10                    ; D9D2
    BNE LD9D9                   ; D9D4
    JMP PauseGame               ; D9D6
LD9D9:
    RTS                         ; D9D9
ShowTimeUpScreen:
; when the clock reaches 000: each frame sprites $2D/$2E at Y $77, the clock and score digit sprites, until A is pressed; then $086A = 1
    JSR JmpClrACTFun            ; D9DA
    LDA #$05                    ; D9DD
    STA Addr8000Bank            ; D9DF
    JSR MapRom8000              ; D9E1
    LDA #$2D                    ; D9E4
    LDX #$6C                    ; D9E6
    LDY #$77                    ; D9E8
    JSR DrawSpriteAt            ; D9EA
    LDA #$05                    ; D9ED
    STA Addr8000Bank            ; D9EF
    JSR MapRom8000              ; D9F1
    LDA #$2E                    ; D9F4
    LDX #$95                    ; D9F6
    LDY #$77                    ; D9F8
    JSR DrawSpriteAt            ; D9FA
    LDA #$05                    ; D9FD
    STA Addr8000Bank            ; D9FF
    JSR MapRom8000              ; DA01
    LDY ClockHundreds           ; DA04
    LDA LD771,Y                 ; DA07
    LDX #$3A                    ; DA0A
    LDY #$DB                    ; DA0C
    JSR DrawSpriteAt            ; DA0E
    LDA #$05                    ; DA11
    STA Addr8000Bank            ; DA13
    JSR MapRom8000              ; DA15
    LDY ClockTens               ; DA18
    LDA LD771,Y                 ; DA1B
    LDX #$42                    ; DA1E
    LDY #$DB                    ; DA20
    JSR DrawSpriteAt            ; DA22
    LDA #$05                    ; DA25
    STA Addr8000Bank            ; DA27
    JSR MapRom8000              ; DA29
    LDY ClockOnes               ; DA2C
    LDA LD771,Y                 ; DA2F
    LDX #$4A                    ; DA32
    LDY #$DB                    ; DA34
    JSR DrawSpriteAt            ; DA36
    LDA #$05                    ; DA39
    STA Addr8000Bank            ; DA3B
    JSR MapRom8000              ; DA3D
    LDY ScoreThousands          ; DA40
    LDA LD771,Y                 ; DA43
    LDX #$B8                    ; DA46
    LDY #$DB                    ; DA48
    JSR DrawSpriteAt            ; DA4A
    LDA #$05                    ; DA4D
    STA Addr8000Bank            ; DA4F
    JSR MapRom8000              ; DA51
    LDY ScoreHundreds           ; DA54
    LDA LD771,Y                 ; DA57
    LDX #$C0                    ; DA5A
    LDY #$DB                    ; DA5C
    JSR DrawSpriteAt            ; DA5E
    LDA #$05                    ; DA61
    STA Addr8000Bank            ; DA63
    JSR MapRom8000              ; DA65
    LDY ScoreTens               ; DA68
    LDA LD771,Y                 ; DA6B
    LDX #$C8                    ; DA6E
    LDY #$DB                    ; DA70
    JSR DrawSpriteAt            ; DA72
    LDA #$05                    ; DA75
    STA Addr8000Bank            ; DA77
    JSR MapRom8000              ; DA79
    LDY ScoreOnes               ; DA7C
    LDA LD771,Y                 ; DA7F
    LDX #$D0                    ; DA82
    LDY #$DB                    ; DA84
    JSR DrawSpriteAt            ; DA86
    LDA #$05                    ; DA89
    STA Addr8000Bank            ; DA8B
    JSR MapRom8000              ; DA8D
    LDY #$00                    ; DA90
    LDA LD771,Y                 ; DA92
    LDX #$D8                    ; DA95
    LDY #$DB                    ; DA97
    JSR DrawSpriteAt            ; DA99
    JSR EndFrame                ; DA9C
    JSR JmpBiosKeyFun           ; DA9F
    LDA PadPressed              ; DAA2
    AND #$80                    ; DAA4
    BNE LDAAB                   ; DAA6
    JMP ShowTimeUpScreen        ; DAA8
LDAAB:
    LDA #$01                    ; DAAB
    STA GameEnded               ; DAAD
    LDA #$01                    ; DAB0
    STA LevelDone               ; DAB2
    LDA #$04                    ; DAB5
    STA LevelBase               ; DAB7
    RTS                         ; DABA
ShowResultScreen:
; ClrACTFun, draws message sprite $D781 and the score digits each frame until A is pressed; then $086A = 1, $0866 = 4, sound stop ($05CD = $FE)
    JSR JmpClrACTFun            ; DABB
    LDA #$05                    ; DABE
    STA Addr8000Bank            ; DAC0
    JSR MapRom8000              ; DAC2
    LDY #$00                    ; DAC5
    LDA LD781,Y                 ; DAC7
    LDX #$80                    ; DACA
    LDY #$78                    ; DACC
    JSR DrawSpriteAt            ; DACE
    LDA #$05                    ; DAD1
    STA Addr8000Bank            ; DAD3
    JSR MapRom8000              ; DAD5
    LDY ScoreThousands          ; DAD8
    LDA LD771,Y                 ; DADB
    LDX #$B8                    ; DADE
    LDY #$DB                    ; DAE0
    JSR DrawSpriteAt            ; DAE2
    LDA #$05                    ; DAE5
    STA Addr8000Bank            ; DAE7
    JSR MapRom8000              ; DAE9
    LDY ScoreHundreds           ; DAEC
    LDA LD771,Y                 ; DAEF
    LDX #$C0                    ; DAF2
    LDY #$DB                    ; DAF4
    JSR DrawSpriteAt            ; DAF6
    LDA #$05                    ; DAF9
    STA Addr8000Bank            ; DAFB
    JSR MapRom8000              ; DAFD
    LDY ScoreTens               ; DB00
    LDA LD771,Y                 ; DB03
    LDX #$C8                    ; DB06
    LDY #$DB                    ; DB08
    JSR DrawSpriteAt            ; DB0A
    LDA #$05                    ; DB0D
    STA Addr8000Bank            ; DB0F
    JSR MapRom8000              ; DB11
    LDY ScoreOnes               ; DB14
    LDA LD771,Y                 ; DB17
    LDX #$D0                    ; DB1A
    LDY #$DB                    ; DB1C
    JSR DrawSpriteAt            ; DB1E
    LDA #$05                    ; DB21
    STA Addr8000Bank            ; DB23
    JSR MapRom8000              ; DB25
    LDY #$00                    ; DB28
    LDA LD771,Y                 ; DB2A
    LDX #$D8                    ; DB2D
    LDY #$DB                    ; DB2F
    JSR DrawSpriteAt            ; DB31
    JSR EndFrame                ; DB34
    JSR JmpBiosKeyFun           ; DB37
    LDA PadPressed              ; DB3A
    AND #$80                    ; DB3C
    BNE LDB43                   ; DB3E
    JMP ShowResultScreen        ; DB40
LDB43:
    LDA #$01                    ; DB43
    STA GameEnded               ; DB45
    LDA #$04                    ; DB48
    STA LevelBase               ; DB4A
    LDA #$FE                    ; DB4D
    STA SndRequest              ; DB4F
    LDA #$00                    ; DB52
    STA ItemAX                  ; DB54
    STA ItemAY                  ; DB57
    STA ItemBX                  ; DB5A
    STA EVTYPosiL               ; DB5D
    RTS                         ; DB60
DrawLevelClearDigits:
; digit sprites (table $D771) of the clock $0836-$0834 at Y $63 and of the score at Y $A6 for ShowLevelClearScreen
    LDA #$05                    ; DB61
    STA Addr8000Bank            ; DB63
    JSR MapRom8000              ; DB65
    LDY ClockHundreds           ; DB68
    LDA LD771,Y                 ; DB6B
    LDX #$60                    ; DB6E
    LDY #$63                    ; DB70
    JSR DrawSpriteAt            ; DB72
    LDA #$05                    ; DB75
    STA Addr8000Bank            ; DB77
    JSR MapRom8000              ; DB79
    LDY ClockTens               ; DB7C
    LDA LD771,Y                 ; DB7F
    LDX #$68                    ; DB82
    LDY #$63                    ; DB84
    JSR DrawSpriteAt            ; DB86
    LDA #$05                    ; DB89
    STA Addr8000Bank            ; DB8B
    JSR MapRom8000              ; DB8D
    LDY ClockOnes               ; DB90
    LDA LD771,Y                 ; DB93
    LDX #$70                    ; DB96
    LDY #$63                    ; DB98
    JSR DrawSpriteAt            ; DB9A
    LDA #$05                    ; DB9D
    STA Addr8000Bank            ; DB9F
    JSR MapRom8000              ; DBA1
    LDY ClockHundreds           ; DBA4
    LDA LD771,Y                 ; DBA7
    LDX #$88                    ; DBAA
    LDY #$63                    ; DBAC
    JSR DrawSpriteAt            ; DBAE
    LDA #$05                    ; DBB1
    STA Addr8000Bank            ; DBB3
    JSR MapRom8000              ; DBB5
    LDY ClockTens               ; DBB8
    LDA LD771,Y                 ; DBBB
    LDX #$90                    ; DBBE
    LDY #$63                    ; DBC0
    JSR DrawSpriteAt            ; DBC2
    LDA #$05                    ; DBC5
    STA Addr8000Bank            ; DBC7
    JSR MapRom8000              ; DBC9
    LDY ClockOnes               ; DBCC
    LDA LD771,Y                 ; DBCF
    LDX #$98                    ; DBD2
    LDY #$63                    ; DBD4
    JSR DrawSpriteAt            ; DBD6
    LDA #$05                    ; DBD9
    STA Addr8000Bank            ; DBDB
    JSR MapRom8000              ; DBDD
    LDY #$00                    ; DBE0
    LDA LD771,Y                 ; DBE2
    LDX #$A0                    ; DBE5
    LDY #$63                    ; DBE7
    JSR DrawSpriteAt            ; DBE9
    LDA #$05                    ; DBEC
    STA Addr8000Bank            ; DBEE
    JSR MapRom8000              ; DBF0
    LDY #$00                    ; DBF3
    LDA LD771,Y                 ; DBF5
    LDX #$A8                    ; DBF8
    LDY #$63                    ; DBFA
    JSR DrawSpriteAt            ; DBFC
    LDA #$05                    ; DBFF
    STA Addr8000Bank            ; DC01
    JSR MapRom8000              ; DC03
    LDY ItemsTaken              ; DC06
    LDA LD771,Y                 ; DC09
    LDX #$62                    ; DC0C
    LDY #$93                    ; DC0E
    JSR DrawSpriteAt            ; DC10
    LDA #$05                    ; DC13
    STA Addr8000Bank            ; DC15
    JSR MapRom8000              ; DC17
    LDY ItemBonus               ; DC1A
    LDA LD771,Y                 ; DC1D
    LDX #$78                    ; DC20
    LDY #$93                    ; DC22
    JSR DrawSpriteAt            ; DC24
    LDA #$05                    ; DC27
    STA Addr8000Bank            ; DC29
    JSR MapRom8000              ; DC2B
    LDY #$00                    ; DC2E
    LDA LD771,Y                 ; DC30
    LDX #$80                    ; DC33
    LDY #$93                    ; DC35
    JSR DrawSpriteAt            ; DC37
    LDA #$05                    ; DC3A
    STA Addr8000Bank            ; DC3C
    JSR MapRom8000              ; DC3E
    LDY #$00                    ; DC41
    LDA LD771,Y                 ; DC43
    LDX #$88                    ; DC46
    LDY #$93                    ; DC48
    JSR DrawSpriteAt            ; DC4A
    LDA #$05                    ; DC4D
    STA Addr8000Bank            ; DC4F
    JSR MapRom8000              ; DC51
    LDY ScoreThousands          ; DC54
    LDA LD771,Y                 ; DC57
    LDX #$98                    ; DC5A
    LDY #$A6                    ; DC5C
    JSR DrawSpriteAt            ; DC5E
    LDA #$05                    ; DC61
    STA Addr8000Bank            ; DC63
    JSR MapRom8000              ; DC65
    LDY ScoreHundreds           ; DC68
    LDA LD771,Y                 ; DC6B
    LDX #$A0                    ; DC6E
    LDY #$A6                    ; DC70
    JSR DrawSpriteAt            ; DC72
    LDA #$05                    ; DC75
    STA Addr8000Bank            ; DC77
    JSR MapRom8000              ; DC79
    LDY ScoreTens               ; DC7C
    LDA LD771,Y                 ; DC7F
    LDX #$A8                    ; DC82
    LDY #$A6                    ; DC84
    JSR DrawSpriteAt            ; DC86
    LDA #$05                    ; DC89
    STA Addr8000Bank            ; DC8B
    JSR MapRom8000              ; DC8D
    LDY ScoreOnes               ; DC90
    LDA LD771,Y                 ; DC93
    LDX #$B0                    ; DC96
    LDY #$A6                    ; DC98
    JSR DrawSpriteAt            ; DC9A
    LDA #$05                    ; DC9D
    STA Addr8000Bank            ; DC9F
    JSR MapRom8000              ; DCA1
    LDY #$00                    ; DCA4
    LDA LD771,Y                 ; DCA6
    LDX #$B8                    ; DCA9
    LDY #$A6                    ; DCAB
    JSR DrawSpriteAt            ; DCAD
    LDA #$05                    ; DCB0
    STA Addr8000Bank            ; DCB2
    JSR MapRom8000              ; DCB4
    LDY #$00                    ; DCB7
    LDA LD771,Y                 ; DCB9
    LDX #$C0                    ; DCBC
    LDY #$A6                    ; DCBE
    JSR DrawSpriteAt            ; DCC0
    INC ChoiceBlinkTimer        ; DCC3
    LDA ChoiceBlinkTimer        ; DCC6
    CMP #$20                    ; DCC9
    BNE LDCD5                   ; DCCB
    LDA #$00                    ; DCCD
    STA ChoiceBlinkTimer        ; DCCF
    JMP LDCD8                   ; DCD2
LDCD5:
    JMP LDDA8                   ; DCD5
LDCD8:
    LDA QuitChoice              ; DCD8
    CMP #$01                    ; DCDB
    BNE LDD45                   ; DCDD
    LDA ChoiceBlink             ; DCDF
    CMP #$00                    ; DCE2
    BNE LDD04                   ; DCE4
    LDA #$00                    ; DCE6
    STA $04                     ; DCE8
    LDA #$00                    ; DCEA
    STA $05                     ; DCEC
    LDA #$26                    ; DCEE
    STA $02                     ; DCF0
    LDA #$03                    ; DCF2
    STA $03                     ; DCF4
    LDA #$06                    ; DCF6
    STA $06                     ; DCF8
    LDA #$02                    ; DCFA
    STA $07                     ; DCFC
    JSR QueueScreenBlock        ; DCFE
    JMP LDD1F                   ; DD01
LDD04:
    LDA #$26                    ; DD04
    STA $04                     ; DD06
    LDA #$03                    ; DD08
    STA $05                     ; DD0A
    LDA #$26                    ; DD0C
    STA $02                     ; DD0E
    LDA #$03                    ; DD10
    STA $03                     ; DD12
    LDA #$06                    ; DD14
    STA $06                     ; DD16
    LDA #$02                    ; DD18
    STA $07                     ; DD1A
    JSR QueueScreenBlock        ; DD1C
LDD1F:
    LDA #$2F                    ; DD1F
    STA $04                     ; DD21
    LDA #$03                    ; DD23
    STA $05                     ; DD25
    LDA #$2F                    ; DD27
    STA $02                     ; DD29
    LDA #$03                    ; DD2B
    STA $03                     ; DD2D
    LDA #$0F                    ; DD2F
    STA $06                     ; DD31
    LDA #$02                    ; DD33
    STA $07                     ; DD35
    JSR QueueScreenBlock        ; DD37
    LDA ChoiceBlink             ; DD3A
    EOR #$01                    ; DD3D
    STA ChoiceBlink             ; DD3F
    JMP LDDA8                   ; DD42
LDD45:
    LDA ChoiceBlink             ; DD45
    CMP #$00                    ; DD48
    BNE LDD6A                   ; DD4A
    LDA #$00                    ; DD4C
    STA $04                     ; DD4E
    LDA #$00                    ; DD50
    STA $05                     ; DD52
    LDA #$2F                    ; DD54
    STA $02                     ; DD56
    LDA #$03                    ; DD58
    STA $03                     ; DD5A
    LDA #$0F                    ; DD5C
    STA $06                     ; DD5E
    LDA #$02                    ; DD60
    STA $07                     ; DD62
    JSR QueueScreenBlock        ; DD64
    JMP LDD85                   ; DD67
LDD6A:
    LDA #$2F                    ; DD6A
    STA $04                     ; DD6C
    LDA #$03                    ; DD6E
    STA $05                     ; DD70
    LDA #$2F                    ; DD72
    STA $02                     ; DD74
    LDA #$03                    ; DD76
    STA $03                     ; DD78
    LDA #$0F                    ; DD7A
    STA $06                     ; DD7C
    LDA #$02                    ; DD7E
    STA $07                     ; DD80
    JSR QueueScreenBlock        ; DD82
LDD85:
    LDA #$26                    ; DD85
    STA $04                     ; DD87
    LDA #$03                    ; DD89
    STA $05                     ; DD8B
    LDA #$26                    ; DD8D
    STA $02                     ; DD8F
    LDA #$03                    ; DD91
    STA $03                     ; DD93
    LDA #$06                    ; DD95
    STA $06                     ; DD97
    LDA #$02                    ; DD99
    STA $07                     ; DD9B
    JSR QueueScreenBlock        ; DD9D
    LDA ChoiceBlink             ; DDA0
    EOR #$01                    ; DDA3
    STA ChoiceBlink             ; DDA5
LDDA8:
    RTS                         ; DDA8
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
    .byte $00,$00,$00,$00,$00,$00,$00
