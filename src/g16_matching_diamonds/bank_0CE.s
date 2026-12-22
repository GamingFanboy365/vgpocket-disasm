; Matching Diamonds -- bank $0CE, file $19C000-$19DFFF, CPU $C000-$DFFF
; code 3210 bytes, CPU data 3240, graphics 0, untouched 1777
.segment "BANK_0CE"

    .byte $0E
LC001:
    .addr LC009                 ; C001
    .addr LC095                 ; C003
    .addr LC121                 ; C005
    .addr LC1AD                 ; C007
LC009:
    .byte $00,$12,$10,$0F,$00,$02,$00,$00,$00,$00
    .addr LC015                 ; C013
LC015:
    .byte $0E,$00,$07,$00,$06,$00,$27,$00,$0B,$00,$1B,$00,$2B,$00,$3B,$00
    .byte $09,$00,$19,$00,$29,$00,$39,$00,$06,$00,$16,$00,$26,$00,$36,$00
    .byte $10,$00,$09,$00,$19,$00,$29,$00,$02,$00,$12,$00,$22,$00,$32,$00
    .byte $0C,$00,$1C,$00,$2C,$00,$3C,$00,$0A,$00,$20,$00,$2A,$00,$3A,$00
    .byte $16,$00,$27,$00,$37,$00,$38,$00,$2D,$00,$00,$00,$10,$00,$3D,$00
    .byte $03,$00,$13,$00,$23,$00,$33,$00,$01,$00,$11,$00,$21,$00,$31,$00
    .byte $17,$00,$33,$00,$20,$00,$2D,$00,$05,$00,$15,$00,$25,$00,$35,$00
    .byte $07,$00,$17,$00,$27,$00,$37,$00,$2D,$00,$10,$00,$10,$00,$10,$00
LC095:
    .byte $01,$12,$20,$0F,$00,$FF,$08,$00,$01,$00
    .addr LC0A1                 ; C09F
LC0A1:
    .byte $10,$00,$37,$00,$0E,$00,$24,$00,$2D,$00,$10,$00,$0E,$00,$24,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $30,$00,$01,$00,$21,$00,$27,$00,$30,$00,$11,$00,$22,$00,$27,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $06,$00,$38,$00,$16,$00,$17,$00,$06,$00,$38,$00,$14,$00,$28,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC101:
    .byte $09
LC102:
    .byte $00,$19,$00,$29,$00,$3A,$00,$0A,$00,$2A,$00,$16,$00,$18,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC121:
    .byte $00,$12,$10,$0F,$02,$FF,$08,$00,$03,$00
    .addr LC12D                 ; C12B
LC12D:
    .byte $10,$00,$00,$00,$2D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$01,$00,$11,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $06,$00,$16,$00,$17,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $09,$00,$19,$00,$3A,$00,$37,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC1AD:
    .byte $01,$02,$20,$0F,$18,$1A,$00,$00,$04,$00
    .addr LC1B9                 ; C1B7
LC1B9:
    .byte $10,$00,$2C,$00,$3C,$00,$2D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $30,$00,$11,$00,$0E,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $06,$00,$14,$00,$16,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $16,$00,$2A,$00,$0A,$00,$24,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
RunGame:
; title screen then levels, forever (JMP to itself)
    LDA #$40                    ; C239
    STA Reg2010_Shadow          ; C23B
    LDA #$0D                    ; C23D
    STA AddrA000Bank            ; C23F
    JSR MapRomA000              ; C241
    JSR SetSprites8x8           ; C244
ReturnToTitleScreen:
; RunGame after its setup: ShowTitleScreen, PlayLevel, JMP RunGame; PlayLevel jumps here at game over ($C4A0) and after the end screen ($C4D0) without returning
    JSR ShowTitleScreen         ; C247
    JSR PlayLevel               ; C24A
    JMP RunGame                 ; C24D
; data region $19C250-$19C250 (unused): bank 0CE $C250: RTS after JMP RunGame at $C24D; no branch or jump reaches it
    .byte $60
ShowTitleScreen:
; stage 2, sound 1; until A is pressed, for half of each $3C frames stores sprites $30/$31 (PRESS, START) and their positions in the cursor variables, but never calls DrawCursor or DrawSpriteAt, so nothing is drawn
    LDA #$00                    ; C251
    STA StageStartScrollY       ; C253
    LDA #$00                    ; C255
    STA StageStartScrollX       ; C257
    LDA #$02                    ; C259
    JSR LoadStageNumber         ; C25B
    LDA #$0C                    ; C25E
    STA Addr8000Bank            ; C260
    JSR MapRom8000              ; C262
    LDA #$00                    ; C265
    STA $00                     ; C267
    LDA #$00                    ; C269
    STA $01                     ; C26B
    LDA #$0C                    ; C26D
    STA SprChrSetup             ; C26F
    JSR SetSpriteChrBanks       ; C271
    LDA #<B0CC_86E9             ; C274
    STA $04                     ; C276
    LDA #>B0CC_86E9             ; C278
    STA $05                     ; C27A
    JSR LoadPaletteBlocks       ; C27C
    LDA #$01                    ; C27F
    STA SndRequest              ; C281
    JSR ScreenOn                ; C284
    LDA #$00                    ; C287
    STA BoardCell               ; C289
    LDA #$01                    ; C28C
    STA CellTemp                ; C28E
LC291:
    JSR JmpClrACTFun            ; C291
    JSR JmpBiosKeyFun           ; C294
    LDA CellTemp                ; C297
    CMP #$01                    ; C29A
    BNE LC2D1                   ; C29C
    LDA #$30                    ; C29E
    STA CursorSprite            ; C2A0
    LDA #$D8                    ; C2A3
    STA CursorY                 ; C2A5
    LDA #$68                    ; C2A8
    STA CursorX                 ; C2AA
    LDA #$31                    ; C2AD
    STA CursorSprite            ; C2AF
    LDA #$D8                    ; C2B2
    STA CursorY                 ; C2B4
    LDA #$98                    ; C2B7
    STA CursorX                 ; C2B9
    INC BoardCell               ; C2BC
    LDA BoardCell               ; C2BF
    CMP #$3C                    ; C2C2
    BCC LC2E8                   ; C2C4
    LDA #$00                    ; C2C6
    STA BoardCell               ; C2C8
    STA CellTemp                ; C2CB
    JMP LC2E8                   ; C2CE
LC2D1:
    INC BoardCell               ; C2D1
    LDA BoardCell               ; C2D4
    CMP #$3C                    ; C2D7
    BCC LC2E8                   ; C2D9
    LDA #$00                    ; C2DB
    STA BoardCell               ; C2DD
    LDA #$01                    ; C2E0
    STA CellTemp                ; C2E2
    JMP LC2E8                   ; C2E5
LC2E8:
    JSR EndFrame                ; C2E8
    LDA PadPressed              ; C2EB
    AND #$80                    ; C2ED
    BEQ LC291                   ; C2EF
    JSR ScreenOff               ; C2F1
    RTS                         ; C2F4
PlayLevel:
; level $068A: stage 1, InitLevelState, flying "LEVEL" letters until $0683 = 4, LoadBoard, then the frame loop until restart ($0694) or quit ($0695); next level after level end, ending screen after level $10
    LDA #$00                    ; C2F5
    STA StageStartScrollY       ; C2F7
    LDA #$00                    ; C2F9
    STA StageStartScrollX       ; C2FB
    LDA #$01                    ; C2FD
    JSR LoadStageNumber         ; C2FF
    LDA #$0C                    ; C302
    STA Addr8000Bank            ; C304
    JSR MapRom8000              ; C306
    LDA #$00                    ; C309
    STA $00                     ; C30B
    LDA #$00                    ; C30D
    STA $01                     ; C30F
    LDA #$0C                    ; C311
    STA SprChrSetup             ; C313
    JSR SetSpriteChrBanks       ; C315
    LDA #<B0CC_86E9             ; C318
    STA $04                     ; C31A
    LDA #>B0CC_86E9             ; C31C
    STA $05                     ; C31E
    JSR LoadPaletteBlocks       ; C320
    JSR InitLevelState          ; C323
    JSR ScreenOn                ; C326
LC329:
    JSR JmpClrACTFun            ; C329
    LDY LevelNumber             ; C32C
    LDA LD511,Y                 ; C32F
    STA LevelDigits             ; C332
    LDA LD522,Y                 ; C335
LC338:
    STA LevelDigits+1           ; C338
    JSR AnimateLevelIntro       ; C33B
    JSR DrawStatusNumbers       ; C33E
    JSR EndFrame                ; C341
    LDA IntroPhase              ; C344
    CMP #$04                    ; C347
    BEQ LC34E                   ; C349
    JMP LC329                   ; C34B
LC34E:
    JSR LoadBoard               ; C34E
    LDA #$01                    ; C351
    STA BonusRunning            ; C353
    LDY LevelNumber             ; C356
    LDA LD533,Y                 ; C359
    CMP #$00                    ; C35C
    BEQ LC378                   ; C35E
    LDA LD533,Y                 ; C360
    STA LiftX                   ; C363
    LDA LD543,Y                 ; C366
    STA LiftY                   ; C369
    LDA LD553,Y                 ; C36C
    STA LiftTop                 ; C36F
    LDA LD563,Y                 ; C372
    STA LiftBottom              ; C375
LC378:
    JSR JmpClrACTFun            ; C378
    JSR DrawCursor              ; C37B
    JSR StartTileFallAndDrops   ; C37E
    JSR UpdateLift              ; C381
    JSR DrawLift                ; C384
    JSR ReadCursorPad           ; C387
    JSR PickUpTile              ; C38A
    JSR DropTile                ; C38D
    JSR SaveUndoState           ; C390
    JSR UndoLastMove            ; C393
    JSR MoveHeldTile            ; C396
    JSR FindMatches             ; C399
    JSR CheckCursorOnButtons    ; C39C
    JSR AnimateMatchedTiles     ; C39F
    JSR DrawStatusNumbers       ; C3A2
    LDA TilesLeft               ; C3A5
    CMP #$00                    ; C3A8
    BNE LC3B9                   ; C3AA
    INC SecondTick              ; C3AC
    LDA SecondTick              ; C3AF
    CMP #$3C                    ; C3B2
    BNE LC3B9                   ; C3B4
    JMP LC3D3                   ; C3B6
LC3B9:
    LDA RestartRequest          ; C3B9
    CMP #$01                    ; C3BC
    BNE LC3C3                   ; C3BE
    JMP LC455                   ; C3C0
LC3C3:
    LDA QuitRequest             ; C3C3
    CMP #$01                    ; C3C6
    BNE LC3CD                   ; C3C8
    JMP LC47C                   ; C3CA
LC3CD:
    JSR EndFrame                ; C3CD
    JMP LC378                   ; C3D0
LC3D3:
; data region $19C3D3-$19C3EB (code): bank 0CE $C3D3-$C3EC: reached from the not-taken side of BNE $C3AA
    JSR EndFrame                ; C3D3
    JSR JmpClrACTFun            ; C3D6
    JSR ScreenOff               ; C3D9
    LDA #$00                    ; C3DC
    STA StageStartScrollY       ; C3DE
    LDA #$00                    ; C3E0
    STA StageStartScrollX       ; C3E2
    LDA #$03                    ; C3E4
    JSR LoadStageNumber         ; C3E6
    JSR ScreenOn                ; C3E9
    LDA #$0C                    ; C3EC
    STA Addr8000Bank            ; C3EE
    JSR MapRom8000              ; C3F0
    LDA #$00                    ; C3F3
    STA $00                     ; C3F5
    LDA #$00                    ; C3F7
    STA $01                     ; C3F9
    LDA #$0C                    ; C3FB
    STA SprChrSetup             ; C3FD
    JSR SetSpriteChrBanks       ; C3FF
    LDA #$E9                    ; C402
    STA $04                     ; C404
    LDA #$86                    ; C406
    STA $05                     ; C408
    JSR LoadPaletteBlocks       ; C40A
    JSR AddBonusToScore         ; C40D
LC410:
    JSR JmpBiosKeyFun           ; C410
    JSR JmpClrACTFun            ; C413
    JSR DrawLevelEndDigits      ; C416
    JSR EndFrame                ; C419
    LDA PadPressed              ; C41C
    AND #$80                    ; C41E
    BEQ LC410                   ; C420
    LDA #$01                    ; C422
    STA BonusDigits             ; C424
    LDA #$00                    ; C427
    STA CellTemp                ; C429
    STA BonusDigits+1           ; C42C
    STA BonusDigits+2           ; C42F
    STA BonusDigits+3           ; C432
LC435:
    LDY CellTemp                ; C435
    LDA TotalDigits,Y           ; C438
    STA ScoreDigits,Y           ; C43B
    INC CellTemp                ; C43E
    LDA CellTemp                ; C441
    CMP #$04                    ; C444
    BCC LC435                   ; C446
    INC LevelNumber             ; C448
    LDA LevelNumber             ; C44B
    CMP #$11                    ; C44E
    BEQ LC4A3                   ; C450
    JMP PlayLevel               ; C452
LC455:
    LDA #$00                    ; C455
    STA CellTemp                ; C457
LC45A:
    LDY CellTemp                ; C45A
    LDA TotalDigits,Y           ; C45D
    STA ScoreDigits,Y           ; C460
    INC CellTemp                ; C463
    LDA CellTemp                ; C466
    CMP #$04                    ; C469
    BCC LC45A                   ; C46B
    JSR ClearBoardTiles         ; C46D
    JSR RestoreBoard            ; C470
    JSR EndFrame                ; C473
    JSR InitLevelState          ; C476
    JMP LC378                   ; C479
LC47C:
    LDA #$01                    ; C47C
    STA BonusDigits             ; C47E
    LDA #$00                    ; C481
    STA CellTemp                ; C483
    STA BonusDigits+1           ; C486
    STA BonusDigits+2           ; C489
    STA BonusDigits+3           ; C48C
    STA ScoreDigits             ; C48F
    STA ScoreDigits+1           ; C492
    STA ScoreDigits+2           ; C495
    STA ScoreDigits+3           ; C498
    LDA #$00                    ; C49B
    STA LevelNumber             ; C49D
    JMP ReturnToTitleScreen     ; C4A0
LC4A3:
    JSR EndFrame                ; C4A3
    JSR JmpClrACTFun            ; C4A6
    JSR ScreenOff               ; C4A9
    LDA #$00                    ; C4AC
    STA StageStartScrollY       ; C4AE
    LDA #$00                    ; C4B0
    STA StageStartScrollX       ; C4B2
    LDA #$00                    ; C4B4
    JSR LoadStageNumber         ; C4B6
    JSR ScreenOn                ; C4B9
LC4BC:
    JSR JmpBiosKeyFun           ; C4BC
    JSR EndFrame                ; C4BF
    LDA PadPressed              ; C4C2
    AND #$80                    ; C4C4
    BEQ LC4BC                   ; C4C6
    JSR ScreenOff               ; C4C8
    LDA #$00                    ; C4CB
    STA LevelNumber             ; C4CD
    JMP ReturnToTitleScreen     ; C4D0
; data region $19C4D3-$19C4D6 (unused): bank 0CE $C4D3-$C4D6: JSR ScreenOff / RTS after JMP ReturnToTitleScreen at $C4D0; no branch, jump or word reaches $C4D3
    .byte $20,$F6,$E4,$60
InitLevelState:
; cursor $25 at ($80,$C0), clears the move/match flags, bonus digits $0667=1, intro letter positions $0679-$067D = $FF
    LDA RestartRequest          ; C4D7
    CMP #$01                    ; C4DA
    BEQ LC4EE                   ; C4DC
    LDA #$01                    ; C4DE
    STA BonusDigits             ; C4E0
    LDA #$00                    ; C4E3
    STA BonusRunning            ; C4E5
    STA LevelDigits             ; C4E8
    STA LevelDigits+1           ; C4EB
LC4EE:
    LDA #$08                    ; C4EE
    STA BlinkTimer              ; C4F0
    LDA #$80                    ; C4F3
    STA CursorX                 ; C4F5
    STA MatchSpriteXY           ; C4F8
    LDA #$C0                    ; C4FB
    STA CursorY                 ; C4FD
    STA MatchSpriteXY+1         ; C500
    LDA #$25                    ; C503
    STA CursorSprite            ; C505
    LDA #$00                    ; C508
    STA QueueCount              ; C50A
    STA QueueFrameCount         ; C50D
    STA LaunchSubGame           ; C510
    STA CursorUnused            ; C512
    STA $01                     ; C515
    STA CursorUnused+1          ; C517
    STA MoveLeft                ; C51A
    STA MoveRight               ; C51D
    STA MoveDown                ; C520
    STA TilePickedUp            ; C523
    STA TileMoved               ; C526
    STA HeldFromCell            ; C529
    STA HeldFromCell+1          ; C52C
    STA CheckMatches            ; C52F
    STA UndoSaved               ; C532
    STA BonusTick               ; C535
    STA RestartRequest          ; C538
    STA QuitRequest             ; C53B
    STA SecondTick              ; C53E
    LDA #$01                    ; C541
    STA IntroPhase              ; C543
    STA CursorStep              ; C546
    LDA #$7F                    ; C549
    STA CursorStep+1            ; C54B
    LDA #$00                    ; C54E
    STA LiftSpeed+1             ; C550
    LDA #$FF                    ; C553
    STA LiftSpeed               ; C555
    LDA #$00                    ; C558
    STA IntroStep               ; C55A
    LDA #$10                    ; C55D
    STA IntroStep+1             ; C55F
    LDA #$68                    ; C562
    STA IntroY                  ; C564
    LDA #$00                    ; C567
    STA IntroX                  ; C569
    LDA #$FF                    ; C56C
    STA IntroLetterX            ; C56E
    STA IntroLetterX+1          ; C571
    STA IntroLetterX+2          ; C574
    STA IntroLetterX+3          ; C577
    STA IntroLetterX+4          ; C57A
    STA IntroDigitX             ; C57D
    STA IntroDigitX+1           ; C580
    LDA #$1F                    ; C583
    STA MatchSprite             ; C585
    LDA #$84                    ; C588
    STA TilesLeft               ; C58A
    RTS                         ; C58D
LoadBoard:
; copies the $84 cells of level $068A (pointer table $D5D1) to $06E0 and draws every non-empty cell
    LDA #$00                    ; C58E
    TAY                         ; C590
LC591:
    TYA                         ; C591
    PHA                         ; C592
    LDA LevelNumber             ; C593
    ASL A                       ; C596
    TAY                         ; C597
    LDA LD5D1,Y                 ; C598
    STA $04                     ; C59B
    LDA LD5D1+1,Y               ; C59D
    STA $05                     ; C5A0
    PLA                         ; C5A2
    TAY                         ; C5A3
    LDA ($04),Y                 ; C5A4
    STA Board,Y                 ; C5A6
    INY                         ; C5A9
    TYA                         ; C5AA
    CMP #$84                    ; C5AB
    BCC LC591                   ; C5AD
    LDA #$00                    ; C5AF
    STA LoadCellIndex           ; C5B1
    STA BoardCell               ; C5B4
    STA BlockOffset             ; C5B7
    LDA #$88                    ; C5BA
    STA CursorUnused            ; C5BC
    LDA #$00                    ; C5BF
    STA CursorUnused+1          ; C5C1
LC5C4:
    LDA #$00                    ; C5C4
    STA BoardCell               ; C5C6
    STA BlockOffset             ; C5C9
    LDY LoadCellIndex           ; C5CC
    LDA Board,Y                 ; C5CF
    CMP #$01                    ; C5D2
    BCS LC5D9                   ; C5D4
    JMP LC5FC                   ; C5D6
LC5D9:
    LDY LoadCellIndex           ; C5D9
    LDA Board,Y                 ; C5DC
    STA BoardCell               ; C5DF
    DEC BoardCell               ; C5E2
LC5E5:
    LDA BoardCell               ; C5E5
    BEQ LC5F9                   ; C5E8
    LDA BlockOffset             ; C5EA
    CLC                         ; C5ED
    ADC #$02                    ; C5EE
    STA BlockOffset             ; C5F0
    DEC BoardCell               ; C5F3
    JMP LC5E5                   ; C5F6
LC5F9:
    JSR QueueBoardCellTile      ; C5F9
LC5FC:
    INC LoadCellIndex           ; C5FC
    LDA LoadCellIndex           ; C5FF
    CMP #$84                    ; C602
    BCS LC609                   ; C604
    JMP LC5C4                   ; C606
LC609:
    RTS                         ; C609
UpdateLift:
; levels with an entry in $D533: sprite at X $061A, Y $061C moves up to $068C and down to $068D by $061D/$061E, pausing 16 frames ($0661) at each end ($0618 = direction); a held tile above it rides on it (cursor Y = $061C - $10)
    LDY LevelNumber             ; C60A
    LDA LD533,Y                 ; C60D
    CMP #$00                    ; C610
    BNE LC617                   ; C612
    JMP LC706                   ; C614
LC617:
    LDA LiftDirection           ; C617
    CMP #$00                    ; C61A
    BNE LC65C                   ; C61C
    LDA LiftY                   ; C61E
    CMP LiftTop                 ; C621
    BCS LC646                   ; C624
    INC LiftPause               ; C626
    LDA LiftPause               ; C629
    CMP #$10                    ; C62C
    BCS LC633                   ; C62E
    JMP LC6A1                   ; C630
LC633:
    LDA #$00                    ; C633
    STA LiftPause               ; C635
    LDA #$01                    ; C638
    STA LiftDirection           ; C63A
    LDA LiftTop                 ; C63D
    STA LiftY                   ; C640
    JMP LC6A1                   ; C643
LC646:
    STA LiftYFrac               ; C646
    LDA LiftYFrac               ; C649
    SEC                         ; C64C
    SBC LiftSpeed               ; C64D
    LDA LiftY                   ; C650
    SBC LiftSpeed+1             ; C653
    STA LiftY                   ; C656
    JMP LC6A1                   ; C659
LC65C:
    LDA LiftDirection           ; C65C
    CMP #$01                    ; C65F
    BEQ LC666                   ; C661
    JMP LC6A1                   ; C663
LC666:
    LDA LiftY                   ; C666
    CMP LiftBottom              ; C669
    BCC LC68E                   ; C66C
    INC LiftPause               ; C66E
    LDA LiftPause               ; C671
    CMP #$10                    ; C674
    BCS LC67B                   ; C676
    JMP LC6A1                   ; C678
LC67B:
    LDA #$00                    ; C67B
    STA LiftPause               ; C67D
    LDA #$00                    ; C680
    STA LiftDirection           ; C682
    LDA LiftBottom              ; C685
    STA LiftY                   ; C688
    JMP LC6A1                   ; C68B
LC68E:
    LDA LiftYFrac               ; C68E
    CLC                         ; C691
    ADC LiftSpeed               ; C692
    STA LiftYFrac               ; C695
    LDA LiftY                   ; C698
    ADC LiftSpeed+1             ; C69B
    STA LiftY                   ; C69E
LC6A1:
    LDA CursorSprite            ; C6A1
    CMP #$25                    ; C6A4
    BNE LC6AB                   ; C6A6
    JMP LC706                   ; C6A8
LC6AB:
    LDA LiftX                   ; C6AB
    SEC                         ; C6AE
    SBC #$03                    ; C6AF
    STA CellTemp                ; C6B1
    LDA CursorX                 ; C6B4
    CMP CellTemp                ; C6B7
    BCS LC6BF                   ; C6BA
    JMP LC706                   ; C6BC
LC6BF:
    LDA LiftX                   ; C6BF
    CLC                         ; C6C2
    ADC #$03                    ; C6C3
    STA CellTemp                ; C6C5
    LDA CursorX                 ; C6C8
    CMP CellTemp                ; C6CB
    BCC LC6D3                   ; C6CE
    JMP LC706                   ; C6D0
LC6D3:
    LDA LiftY                   ; C6D3
    SEC                         ; C6D6
    SBC #$15                    ; C6D7
    STA CellTemp                ; C6D9
    LDA CursorY                 ; C6DC
    CMP CellTemp                ; C6DF
    BCS LC6E7                   ; C6E2
    JMP LC706                   ; C6E4
LC6E7:
    LDA MoveLeft                ; C6E7
    CMP #$01                    ; C6EA
    BEQ LC706                   ; C6EC
    LDA MoveRight               ; C6EE
    CMP #$02                    ; C6F1
    BEQ LC706                   ; C6F3
    LDA LiftY                   ; C6F5
    SEC                         ; C6F8
    SBC #$10                    ; C6F9
    STA CursorY                 ; C6FB
    STA CellPixel+1             ; C6FE
    LDA #$01                    ; C701
    STA LiftCarry               ; C703
LC706:
    RTS                         ; C706
DrawLift:
; levels with an entry in $D533: sprite record 9 at ($061A,$061C) (DrawSpriteAt, bank $0C)
    LDY LevelNumber             ; C707
    LDA LD533,Y                 ; C70A
    CMP #$00                    ; C70D
    BEQ LC723                   ; C70F
    LDA #$0C                    ; C711
    STA Addr8000Bank            ; C713
    JSR MapRom8000              ; C715
    LDA #$09                    ; C718
    LDX LiftX                   ; C71A
    LDY LiftY                   ; C71D
    JSR DrawSpriteAt            ; C720
LC723:
    RTS                         ; C723
PickUpTile:
; cursor inside the board, empty cursor, A held: takes the tile under the cursor into sprite $0600 ($0621, $0636/$0637) and erases it from the screen; ignores empty and $0B cells
    LDA CursorX                 ; C724
    CMP #$40                    ; C727
    BCS LC72E                   ; C729
    JMP LC829                   ; C72B
LC72E:
    LDA CursorX                 ; C72E
    CMP #$F0                    ; C731
    BCC LC738                   ; C733
    JMP LC829                   ; C735
LC738:
    LDA CursorY                 ; C738
    CMP #$20                    ; C73B
    BCS LC742                   ; C73D
    JMP LC829                   ; C73F
LC742:
    LDA CursorY                 ; C742
    CMP #$E0                    ; C745
    BCC LC74C                   ; C747
    JMP LC829                   ; C749
LC74C:
    LDA CursorSprite            ; C74C
    CMP #$25                    ; C74F
    BEQ LC756                   ; C751
    JMP LC829                   ; C753
LC756:
    LDA PadHeld                 ; C756
    AND #$40                    ; C758
    BEQ LC75F                   ; C75A
    JMP LC829                   ; C75C
LC75F:
    LDA MoveLeft                ; C75F
    CMP #$00                    ; C762
    BEQ LC769                   ; C764
    JMP LC829                   ; C766
LC769:
    LDA MoveRight               ; C769
    CMP #$00                    ; C76C
    BEQ LC773                   ; C76E
    JMP LC829                   ; C770
LC773:
    LDA MatchCount              ; C773
    CMP #$00                    ; C776
    BEQ LC77D                   ; C778
    JMP LC829                   ; C77A
LC77D:
    LDA PadHeld                 ; C77D
    AND #$80                    ; C77F
    BNE LC786                   ; C781
    JMP LC829                   ; C783
LC786:
    LDX CursorX                 ; C786
    LDY CursorY                 ; C789
    JSR PixelToBoardCell        ; C78C
    LDY BoardCell               ; C78F
    LDA Board,Y                 ; C792
    STA HeldTile                ; C795
    STA HeldFromCell+1          ; C798
    LDA BoardCell               ; C79B
    STA HeldFromCell            ; C79E
    LDA Board,Y                 ; C7A1
    CMP #$00                    ; C7A4
    BNE LC7AB                   ; C7A6
    JMP LC829                   ; C7A8
LC7AB:
    LDA Board,Y                 ; C7AB
    CMP #$0B                    ; C7AE
    BNE LC7B5                   ; C7B0
    JMP LC829                   ; C7B2
LC7B5:
    LDA #$01                    ; C7B5
    STA TilePickedUp            ; C7B7
    LDA Board,Y                 ; C7BA
    STA CursorSprite            ; C7BD
    LDA CursorSprite            ; C7C0
    BEQ LC829                   ; C7C3
    DEC CursorSprite            ; C7C5
    LDA CursorSprite            ; C7C8
    LDY BoardCell               ; C7CB
    LDA LD409,Y                 ; C7CE
    STA $04                     ; C7D1
    LDA LD48D,Y                 ; C7D3
    STA $05                     ; C7D6
    LDA LD409,Y                 ; C7D8
    STA $02                     ; C7DB
    LDA LD48D,Y                 ; C7DD
    STA $03                     ; C7E0
    LDA #$02                    ; C7E2
    STA $06                     ; C7E4
    LDA #$02                    ; C7E6
    STA $07                     ; C7E8
    JSR QueueScreenBlock        ; C7EA
    LDY BoardCell               ; C7ED
    LDA LD409,Y                 ; C7F0
    STA $04                     ; C7F3
    LDA LD48D,Y                 ; C7F5
    STA $05                     ; C7F8
    LDA LD409,Y                 ; C7FA
    STA $02                     ; C7FD
    LDA LD48D,Y                 ; C7FF
    STA $03                     ; C802
    LDA #$02                    ; C804
    STA $06                     ; C806
    LDA #$02                    ; C808
    STA $07                     ; C80A
    JSR QueueScreenBlock_2      ; C80C
    LDA BoardCell               ; C80F
    STA TargetCell              ; C812
    JSR BoardCellToPixel        ; C815
    LDA CellPixel+1             ; C818
    STA CursorY                 ; C81B
    LDA CellPixel               ; C81E
    STA CursorX                 ; C821
    LDA #$00                    ; C824
    STA Board,Y                 ; C826
LC829:
    RTS                         ; C829
DropTile:
; holding a tile and A released: puts tile $0621 in the cell under the cursor and draws it
    LDA CursorSprite            ; C82A
    CMP #$25                    ; C82D
    BNE LC834                   ; C82F
    JMP LC90E                   ; C831
LC834:
    LDA MoveLeft                ; C834
    CMP #$00                    ; C837
    BEQ LC83E                   ; C839
    JMP LC90E                   ; C83B
LC83E:
    LDA MoveRight               ; C83E
    CMP #$00                    ; C841
    BEQ LC848                   ; C843
    JMP LC90E                   ; C845
LC848:
    LDA MoveDown                ; C848
    CMP #$00                    ; C84B
    BEQ LC852                   ; C84D
    JMP LC90E                   ; C84F
LC852:
    LDA CursorX                 ; C852
    SEC                         ; C855
    SBC #$08                    ; C856
    STA ListIndex               ; C858
    LDX ListIndex               ; C85B
    LDX CursorX                 ; C85E
    LDY CursorY                 ; C861
    JSR PixelToBoardCell        ; C864
    LDA BoardCell               ; C867
    CLC                         ; C86A
    ADC #$0B                    ; C86B
    STA CellTemp                ; C86D
    LDX CellTemp                ; C870
    LDA Board,X                 ; C873
    CMP #$00                    ; C876
    BNE LC88B                   ; C878
    LDA CellTemp                ; C87A
    STA TargetCell              ; C87D
    JSR BoardCellToPixel        ; C880
    LDA #$03                    ; C883
    STA MoveDown                ; C885
    JMP LC90E                   ; C888
LC88B:
    LDA PadHeld                 ; C88B
    AND #$80                    ; C88D
    BEQ LC894                   ; C88F
    JMP LC90E                   ; C891
LC894:
    LDX CursorX                 ; C894
    LDY CursorY                 ; C897
    JSR PixelToBoardCell        ; C89A
    STA BoardCell               ; C89D
    LDA #$00                    ; C8A0
    STA CellIndex               ; C8A2
    LDA BoardCell               ; C8A5
    LDY BoardCell               ; C8A8
    LDA HeldTile                ; C8AB
    STA Board,Y                 ; C8AE
    DEC HeldTile                ; C8B1
LC8B4:
    LDA HeldTile                ; C8B4
    BEQ LC8C8                   ; C8B7
    LDA CellIndex               ; C8B9
    CLC                         ; C8BC
    ADC #$02                    ; C8BD
    STA CellIndex               ; C8BF
    DEC HeldTile                ; C8C2
    JMP LC8B4                   ; C8C5
LC8C8:
    LDA CellIndex               ; C8C8
    STA $04                     ; C8CB
    LDA #$04                    ; C8CD
    STA $05                     ; C8CF
    LDA LD409,Y                 ; C8D1
    STA $02                     ; C8D4
    LDA LD48D,Y                 ; C8D6
    STA $03                     ; C8D9
    LDA #$02                    ; C8DB
    STA $06                     ; C8DD
    LDA #$02                    ; C8DF
    STA $07                     ; C8E1
    JSR QueueScreenBlock        ; C8E3
    LDA CellIndex               ; C8E6
    STA $04                     ; C8E9
    LDA #$04                    ; C8EB
    STA $05                     ; C8ED
    LDA LD409,Y                 ; C8EF
    STA $02                     ; C8F2
    LDA LD48D,Y                 ; C8F4
    STA $03                     ; C8F7
    LDA #$02                    ; C8F9
    STA $06                     ; C8FB
    LDA #$02                    ; C8FD
    STA $07                     ; C8FF
    JSR QueueScreenBlock_2      ; C901
    LDA #$25                    ; C904
    STA CursorSprite            ; C906
    LDA #$01                    ; C909
    STA CheckMatches            ; C90B
LC90E:
    RTS                         ; C90E
DrawCursor:
; sprite $0600 at $0603/$0605
    LDA CursorSprite            ; C90F
    LDX CursorX                 ; C912
    LDY CursorY                 ; C915
    JSR DrawSpriteAt            ; C918
    RTS                         ; C91B
ReadCursorPad:
; empty cursor: Left/Right/Up/Down move it by $0645/$0646 within $10-$F0 / $10-$E8; holding a tile: Left/Right call the tile-move routines at $A0ED/$A1D8
    JSR JmpBiosKeyFun           ; C91C
    LDA CursorSprite            ; C91F
    CMP #$25                    ; C922
    BEQ LC93E                   ; C924
    LDA PadHeld                 ; C926
    AND #$02                    ; C928
    BEQ LC932                   ; C92A
    JSR StartTileMoveLeft       ; C92C
    JMP LC988                   ; C92F
LC932:
    LDA PadHeld                 ; C932
    AND #$01                    ; C934
    BEQ LC988                   ; C936
    JSR StartTileMoveRight      ; C938
    JMP LC988                   ; C93B
LC93E:
    LDA PadHeld                 ; C93E
    AND #$02                    ; C940
    BEQ LC963                   ; C942
    LDA CursorXFrac             ; C944
    SEC                         ; C947
    SBC CursorStep+1            ; C948
    STA CursorXFrac             ; C94B
    LDA CursorX                 ; C94E
    SBC CursorStep              ; C951
    STA CursorX                 ; C954
    LDA CursorX                 ; C957
    CMP #$10                    ; C95A
    BCS LC963                   ; C95C
    LDA #$10                    ; C95E
    STA CursorX                 ; C960
LC963:
    LDA PadHeld                 ; C963
    AND #$01                    ; C965
    BEQ LC988                   ; C967
    LDA CursorXFrac             ; C969
    CLC                         ; C96C
    ADC CursorStep+1            ; C96D
    STA CursorXFrac             ; C970
    LDA CursorX                 ; C973
    ADC CursorStep              ; C976
    STA CursorX                 ; C979
    LDA CursorX                 ; C97C
    CMP #$F0                    ; C97F
    BCC LC988                   ; C981
    LDA #$F0                    ; C983
    STA CursorX                 ; C985
LC988:
    LDA PadHeld                 ; C988
    AND #$04                    ; C98A
    BEQ LC9B4                   ; C98C
    LDA CursorSprite            ; C98E
    CMP #$25                    ; C991
    BNE LC9B4                   ; C993
    LDA CursorYFrac             ; C995
    CLC                         ; C998
    ADC CursorStep+1            ; C999
    STA CursorYFrac             ; C99C
    LDA CursorY                 ; C99F
    ADC CursorStep              ; C9A2
    STA CursorY                 ; C9A5
    LDA CursorY                 ; C9A8
    CMP #$E8                    ; C9AB
    BCC LC9B4                   ; C9AD
    LDA #$E8                    ; C9AF
    STA CursorY                 ; C9B1
LC9B4:
    LDA PadHeld                 ; C9B4
    AND #$08                    ; C9B6
    BEQ LC9E0                   ; C9B8
    LDA CursorSprite            ; C9BA
    CMP #$25                    ; C9BD
    BNE LC9E0                   ; C9BF
    LDA CursorYFrac             ; C9C1
    SEC                         ; C9C4
    SBC CursorStep+1            ; C9C5
    STA CursorYFrac             ; C9C8
    LDA CursorY                 ; C9CB
    SBC CursorStep              ; C9CE
    STA CursorY                 ; C9D1
    LDA CursorY                 ; C9D4
    CMP #$10                    ; C9D7
    BCS LC9E0                   ; C9D9
    LDA #$10                    ; C9DB
    STA CursorY                 ; C9DD
LC9E0:
    LDA PadPressed              ; C9E0
    AND #$10                    ; C9E2
    BEQ LC9ED                   ; C9E4
    LDA CursorFlag065F          ; C9E6
    CMP #$01                    ; C9E9
    BEQ LC9ED                   ; C9EB
LC9ED:
    RTS                         ; C9ED
QueueBlockPair:
; QueueScreenBlock and QueueScreenBlock_2: offset $0649/$0650, PPU address $0651/$0652, size $0653 x $0654
    LDA BlockSrcLo              ; C9EE
    STA $04                     ; C9F1
    LDA BlockArgs               ; C9F3
    STA $05                     ; C9F6
    LDA BlockArgs+1             ; C9F8
    STA $02                     ; C9FB
    LDA BlockArgs+2             ; C9FD
    STA $03                     ; CA00
    LDA BlockArgs+3             ; CA02
    STA $06                     ; CA05
    LDA BlockArgs+4             ; CA07
    STA $07                     ; CA0A
    JSR QueueScreenBlock        ; CA0C
    LDA BlockSrcLo              ; CA0F
    STA $04                     ; CA12
    LDA BlockArgs               ; CA14
    STA $05                     ; CA17
    LDA BlockArgs+1             ; CA19
    STA $02                     ; CA1C
    LDA BlockArgs+2             ; CA1E
    STA $03                     ; CA21
    LDA BlockArgs+3             ; CA23
    STA $06                     ; CA26
    LDA BlockArgs+4             ; CA28
    STA $07                     ; CA2B
    JSR QueueScreenBlock_2      ; CA2D
    RTS                         ; CA30
FindMatches:
; while $0656 is set, scans the board for equal tiles 1-8 side by side (cell+1) or one above the other (cell+11), lists them in $06B0 and their count in $0659
    LDA CheckMatches            ; CA31
    CMP #$00                    ; CA34
    BNE LCA3B                   ; CA36
    JMP LCB10                   ; CA38
LCA3B:
    LDA #$00                    ; CA3B
    STA CellIndex               ; CA3D
    STA ListIndex               ; CA40
    STA PairListed              ; CA43
    STA MatchCountCopy          ; CA46
    LDX ListIndex               ; CA49
LCA4C:
    LDY CellIndex               ; CA4C
    LDA Board,Y                 ; CA4F
    CMP #$00                    ; CA52
    BEQ LCAA9                   ; CA54
    CMP #$09                    ; CA56
    BCS LCAA9                   ; CA58
    LDA Board+1,Y               ; CA5A
    CMP #$00                    ; CA5D
    BEQ LCAA9                   ; CA5F
    CMP #$09                    ; CA61
    BCS LCAA9                   ; CA63
    LDA Board,Y                 ; CA65
    CMP Board+1,Y               ; CA68
    BNE LCAA9                   ; CA6B
    LDA Board,Y                 ; CA6D
    CMP DropCells+5,Y           ; CA70
    BEQ LCA8F                   ; CA73
    LDA Board,Y                 ; CA75
    CMP DropCells+15,Y          ; CA78
    BEQ LCA8F                   ; CA7B
    LDA CellIndex               ; CA7D
    STA MatchCells,X            ; CA80
    LDA Board,Y                 ; CA83
    STA MatchTiles,X            ; CA86
    INC ListIndex               ; CA89
    LDX ListIndex               ; CA8C
LCA8F:
    LDA CellIndex               ; CA8F
    CLC                         ; CA92
    ADC #$01                    ; CA93
    STA MatchCells,X            ; CA95
    LDA Board+1,Y               ; CA98
    STA MatchTiles,X            ; CA9B
    INC ListIndex               ; CA9E
    LDX ListIndex               ; CAA1
    LDA #$01                    ; CAA4
    STA PairListed              ; CAA6
LCAA9:
    LDA Board+11,Y              ; CAA9
    CMP #$00                    ; CAAC
    BEQ LCAED                   ; CAAE
    CMP #$09                    ; CAB0
    BCS LCAED                   ; CAB2
    LDA Board,Y                 ; CAB4
    CMP Board+11,Y              ; CAB7
    BNE LCAED                   ; CABA
    LDA PairListed              ; CABC
    CMP #$01                    ; CABF
    BEQ LCAD8                   ; CAC1
    LDX ListIndex               ; CAC3
    LDA CellIndex               ; CAC6
    STA MatchCells,X            ; CAC9
    LDA Board,Y                 ; CACC
    STA MatchTiles,X            ; CACF
    INC ListIndex               ; CAD2
    LDX ListIndex               ; CAD5
LCAD8:
    LDA CellIndex               ; CAD8
    CLC                         ; CADB
    ADC #$0B                    ; CADC
    STA MatchCells,X            ; CADE
    LDA Board+11,Y              ; CAE1
    STA MatchTiles,X            ; CAE4
    INC ListIndex               ; CAE7
    LDX ListIndex               ; CAEA
LCAED:
    LDA #$00                    ; CAED
    STA PairListed              ; CAEF
    INC CellIndex               ; CAF2
    LDA CellIndex               ; CAF5
    CMP #$85                    ; CAF8
    BCS LCAFF                   ; CAFA
    JMP LCA4C                   ; CAFC
LCAFF:
    LDA ListIndex               ; CAFF
    STA MatchCountCopy          ; CB02
    STA MatchCount              ; CB05
    LDA #$00                    ; CB08
    STA CheckMatches            ; CB0A
    STA RemoveIndex             ; CB0D
LCB10:
    RTS                         ; CB10
RemoveMatchedTiles:
; for each cell in $06B0: adds score ($A882), clears the cell and its tiles on screen
    LDA MatchCount              ; CB11
    CMP #$00                    ; CB14
    BNE LCB1B                   ; CB16
    JMP LCBB2                   ; CB18
LCB1B:
    LDA MatchCount              ; CB1B
    CMP #$02                    ; CB1E
    BNE LCB25                   ; CB20
    JSR AddMatchScore           ; CB22
LCB25:
    LDA MatchCount              ; CB25
    CMP #$03                    ; CB28
    BCC LCB2F                   ; CB2A
    JSR AddMultiMatchScore      ; CB2C
LCB2F:
    LDA #$00                    ; CB2F
    STA CellTemp                ; CB31
LCB34:
    LDX RemoveIndex             ; CB34
    LDY MatchCells,X            ; CB37
    LDA MatchTiles,X            ; CB3A
    SEC                         ; CB3D
    SBC #$01                    ; CB3E
    CMP CursorSprite            ; CB40
    BNE LCB4A                   ; CB43
    LDA #$25                    ; CB45
    STA CursorSprite            ; CB47
LCB4A:
    LDA LD409,Y                 ; CB4A
    STA $04                     ; CB4D
    LDA LD48D,Y                 ; CB4F
    STA $05                     ; CB52
    LDA LD409,Y                 ; CB54
    STA $02                     ; CB57
    LDA LD48D,Y                 ; CB59
    STA $03                     ; CB5C
    LDA #$02                    ; CB5E
    STA $06                     ; CB60
    LDA #$02                    ; CB62
    STA $07                     ; CB64
    JSR QueueScreenBlock        ; CB66
    LDA LD409,Y                 ; CB69
    STA $04                     ; CB6C
    LDA LD48D,Y                 ; CB6E
    STA $05                     ; CB71
    LDA LD409,Y                 ; CB73
    STA $02                     ; CB76
    LDA LD48D,Y                 ; CB78
    STA $03                     ; CB7B
    LDA #$02                    ; CB7D
    STA $06                     ; CB7F
    LDA #$02                    ; CB81
    STA $07                     ; CB83
    JSR QueueScreenBlock_2      ; CB85
    LDA #$00                    ; CB88
    STA Board,Y                 ; CB8A
    DEC MatchCount              ; CB8D
    LDA MatchCount              ; CB90
    CMP #$00                    ; CB93
    BNE LCB9D                   ; CB95
    JSR CountTilesAndListDrops  ; CB97
    JMP LCBB2                   ; CB9A
LCB9D:
    INC RemoveIndex             ; CB9D
    INC CellTemp                ; CBA0
    LDA CellTemp                ; CBA3
    CMP #$04                    ; CBA6
    BCC LCB34                   ; CBA8
    LDA #$00                    ; CBAA
    STA CellTemp                ; CBAC
    JSR EndFrame                ; CBAF
LCBB2:
    RTS                         ; CBB2
CountTilesAndListDrops:
; scans the $84 cells: $068B = tiles left (not 0, 9, $0A, $0B); each tile with an empty cell below gets that cell (+11) listed in $06D0, count $065B
    LDA #$00                    ; CBB3
    STA CellIndex               ; CBB5
    STA TilesLeft               ; CBB8
    STA ListIndex               ; CBBB
    STA DropCount               ; CBBE
LCBC1:
    LDY CellIndex               ; CBC1
    LDX ListIndex               ; CBC4
    LDA Board,Y                 ; CBC7
    CMP #$00                    ; CBCA
    BEQ LCBF6                   ; CBCC
    CMP #$0B                    ; CBCE
    BEQ LCBF6                   ; CBD0
    CMP #$0A                    ; CBD2
    BEQ LCBF6                   ; CBD4
    CMP #$09                    ; CBD6
    BEQ LCBDD                   ; CBD8
    INC TilesLeft               ; CBDA
LCBDD:
    LDA Board+11,Y              ; CBDD
    CMP #$00                    ; CBE0
    BNE LCBF6                   ; CBE2
    LDA CellIndex               ; CBE4
    CLC                         ; CBE7
    ADC #$0B                    ; CBE8
    STA DropCells,X             ; CBEA
    INC ListIndex               ; CBED
    LDA ListIndex               ; CBF0
    STA DropCount               ; CBF3
LCBF6:
    INC CellIndex               ; CBF6
    LDA CellIndex               ; CBF9
    CMP #$84                    ; CBFC
    BCS LCC03                   ; CBFE
    JMP LCBC1                   ; CC00
LCC03:
    RTS                         ; CC03
SaveUndoState:
; after a tile was picked up ($0634) and moved ($0635): $0638 = 1, score digits $0662-$0665 to $0685 and the board $06E0 (with the held tile back in cell $0636) to $0770
    LDA TilePickedUp            ; CC04
    CMP #$01                    ; CC07
    BEQ LCC0E                   ; CC09
    JMP LCC5E                   ; CC0B
LCC0E:
    LDA TileMoved               ; CC0E
    CMP #$01                    ; CC11
    BEQ LCC18                   ; CC13
    JMP LCC5E                   ; CC15
LCC18:
    LDA #$01                    ; CC18
    STA UndoSaved               ; CC1A
    LDA #$00                    ; CC1D
    STA TilePickedUp            ; CC1F
    STA TileMoved               ; CC22
    LDA #$00                    ; CC25
    STA CellIndex               ; CC27
LCC2A:
    LDY CellIndex               ; CC2A
    LDA ScoreDigits,Y           ; CC2D
    STA SavedScore,Y            ; CC30
    INC CellIndex               ; CC33
    LDA CellIndex               ; CC36
    CMP #$04                    ; CC39
    BCC LCC2A                   ; CC3B
    LDA #$00                    ; CC3D
    STA CellIndex               ; CC3F
LCC42:
    LDY CellIndex               ; CC42
    LDA Board,Y                 ; CC45
    STA UndoBoard,Y             ; CC48
    INC CellIndex               ; CC4B
    LDA CellIndex               ; CC4E
    CMP #$85                    ; CC51
    BCC LCC42                   ; CC53
    LDY HeldFromCell            ; CC55
    LDA HeldFromCell+1          ; CC58
    STA UndoBoard,Y             ; CC5B
LCC5E:
    RTS                         ; CC5E
UndoLastMove:
; with a saved state ($0638), nothing moving, B held and A not: score digits back from $0685, and each cell that differs from the copy at $0770 is restored and redrawn (QueueBlockPair, EndFrame every 3 cells)
    LDA UndoSaved               ; CC5F
    CMP #$00                    ; CC62
    BNE LCC69                   ; CC64
    JMP LCD6C                   ; CC66
LCC69:
    LDA MoveDown                ; CC69
    CMP #$00                    ; CC6C
    BEQ LCC73                   ; CC6E
    JMP LCD6C                   ; CC70
LCC73:
    JSR JmpBiosKeyFun           ; CC73
    LDA PadHeld                 ; CC76
    AND #$80                    ; CC78
    BEQ LCC7F                   ; CC7A
    JMP LCD6C                   ; CC7C
LCC7F:
    LDA MoveLeft                ; CC7F
    CMP #$00                    ; CC82
    BEQ LCC89                   ; CC84
    JMP LCD6C                   ; CC86
LCC89:
    LDA MoveRight               ; CC89
    CMP #$00                    ; CC8C
    BEQ LCC93                   ; CC8E
    JMP LCD6C                   ; CC90
LCC93:
    LDA MatchCount              ; CC93
    CMP #$00                    ; CC96
    BEQ LCC9D                   ; CC98
    JMP LCD6C                   ; CC9A
LCC9D:
    LDA PadHeld                 ; CC9D
    AND #$40                    ; CC9F
    BNE LCCA6                   ; CCA1
    JMP LCD6C                   ; CCA3
LCCA6:
    LDA #$00                    ; CCA6
    STA CellIndex               ; CCA8
LCCAB:
    LDY CellIndex               ; CCAB
    LDA SavedScore,Y            ; CCAE
    STA ScoreDigits,Y           ; CCB1
    INC CellIndex               ; CCB4
    LDA CellIndex               ; CCB7
    CMP #$04                    ; CCBA
    BCC LCCAB                   ; CCBC
    LDA #$00                    ; CCBE
    STA CellIndex               ; CCC0
    STA ListIndex               ; CCC3
LCCC6:
    LDY CellIndex               ; CCC6
    LDA Board,Y                 ; CCC9
    CMP UndoBoard,Y             ; CCCC
    BNE LCCDE                   ; CCCF
    INC CellIndex               ; CCD1
    LDA CellIndex               ; CCD4
    CMP #$84                    ; CCD7
    BCC LCCC6                   ; CCD9
    JMP LCD6C                   ; CCDB
LCCDE:
    INC ListIndex               ; CCDE
    LDA UndoBoard,Y             ; CCE1
    STA Board,Y                 ; CCE4
    LDY CellIndex               ; CCE7
    LDA UndoBoard,Y             ; CCEA
    CMP #$00                    ; CCED
    BNE LCD2C                   ; CCEF
    LDX CellIndex               ; CCF1
    LDA LD409,X                 ; CCF4
    STA BlockSrcLo              ; CCF7
    LDA LD48D,X                 ; CCFA
    STA BlockArgs               ; CCFD
    LDA LD409,X                 ; CD00
    STA BlockArgs+1             ; CD03
    LDA LD48D,X                 ; CD06
    STA BlockArgs+2             ; CD09
    LDA #$02                    ; CD0C
    STA BlockArgs+3             ; CD0E
    STA BlockArgs+4             ; CD11
    JSR QueueBlockPair          ; CD14
    LDA ListIndex               ; CD17
    CMP #$03                    ; CD1A
    BCC LCD26                   ; CD1C
    LDA #$00                    ; CD1E
    STA ListIndex               ; CD20
    JSR EndFrame                ; CD23
LCD26:
    INC CellIndex               ; CD26
    JMP LCCC6                   ; CD29
LCD2C:
    LDY CellIndex               ; CD2C
    LDX UndoBoard,Y             ; CD2F
    LDY CellIndex               ; CD32
    LDA LD573,X                 ; CD35
    STA BlockSrcLo              ; CD38
    LDA #$04                    ; CD3B
    STA BlockArgs               ; CD3D
    LDA LD409,Y                 ; CD40
    STA BlockArgs+1             ; CD43
    LDA LD48D,Y                 ; CD46
    STA BlockArgs+2             ; CD49
    LDA #$02                    ; CD4C
    STA BlockArgs+3             ; CD4E
    STA BlockArgs+4             ; CD51
    JSR QueueBlockPair          ; CD54
    LDA ListIndex               ; CD57
    CMP #$03                    ; CD5A
    BCC LCD66                   ; CD5C
    LDA #$00                    ; CD5E
    STA ListIndex               ; CD60
    JSR EndFrame                ; CD63
LCD66:
    INC CellIndex               ; CD66
    JMP LCCC6                   ; CD69
LCD6C:
    RTS                         ; CD6C
AnimateMatchedTiles:
; while $0659 is non-zero: sound $15, steps sprite $065C $1F-$21 every 8 frames over the listed cells, then RemoveMatchedTiles
    LDA MatchCount              ; CD6D
    CMP #$00                    ; CD70
    BEQ LCDDB                   ; CD72
    LDA #$15                    ; CD74
    STA SndRequest              ; CD76
    DEC BlinkTimer              ; CD79
    LDA BlinkTimer              ; CD7C
    BNE LCD9D                   ; CD7F
    LDA #$08                    ; CD81
    STA BlinkTimer              ; CD83
    INC MatchSprite             ; CD86
    LDA MatchSprite             ; CD89
    CMP #$22                    ; CD8C
    BNE LCD9D                   ; CD8E
    LDA #$1F                    ; CD90
    STA MatchSprite             ; CD92
    JSR RemoveMatchedTiles      ; CD95
    LDA #$00                    ; CD98
    STA MatchCount              ; CD9A
LCD9D:
    LDA #$00                    ; CD9D
    STA MatchDrawIndex          ; CD9F
LCDA2:
    LDY MatchDrawIndex          ; CDA2
    LDA MatchCells,Y            ; CDA5
    STA TargetCell              ; CDA8
    JSR BoardCellToPixel        ; CDAB
    LDA CellPixel               ; CDAE
    STA MatchSpriteXY           ; CDB1
    LDA CellPixel+1             ; CDB4
    STA MatchSpriteXY+1         ; CDB7
    LDA #$0C                    ; CDBA
    STA Addr8000Bank            ; CDBC
    JSR MapRom8000              ; CDBE
    LDA MatchSprite             ; CDC1
    LDX MatchSpriteXY           ; CDC4
    LDY MatchSpriteXY+1         ; CDC7
    JSR DrawSpriteAt            ; CDCA
    JSR DrawStatusNumbers       ; CDCD
    INC MatchDrawIndex          ; CDD0
    LDA MatchDrawIndex          ; CDD3
    CMP MatchCount              ; CDD6
    BCC LCDA2                   ; CDD9
LCDDB:
    RTS                         ; CDDB
ClearBoardTiles:
; empties every cell holding 1-9 and redraws it from the stage screen, 3 cells per frame
    LDA #$00                    ; CDDC
    STA CellIndex               ; CDDE
    STA ListIndex               ; CDE1
LCDE4:
    LDY CellIndex               ; CDE4
    LDA Board,Y                 ; CDE7
    CMP #$00                    ; CDEA
    BNE LCDF1                   ; CDEC
    JMP LCE38                   ; CDEE
LCDF1:
    LDA Board,Y                 ; CDF1
    CMP #$0A                    ; CDF4
    BCC LCDFB                   ; CDF6
    JMP LCE38                   ; CDF8
LCDFB:
    INC ListIndex               ; CDFB
    LDY CellIndex               ; CDFE
    LDA #$00                    ; CE01
    STA Board,Y                 ; CE03
    LDA LD409,Y                 ; CE06
    STA BlockSrcLo              ; CE09
    LDA LD48D,Y                 ; CE0C
    STA BlockArgs               ; CE0F
    LDA LD409,Y                 ; CE12
    STA BlockArgs+1             ; CE15
    LDA LD48D,Y                 ; CE18
    STA BlockArgs+2             ; CE1B
    LDA #$02                    ; CE1E
    STA BlockArgs+3             ; CE20
    STA BlockArgs+4             ; CE23
    JSR QueueBlockPair          ; CE26
    LDA ListIndex               ; CE29
    CMP #$03                    ; CE2C
    BCC LCE38                   ; CE2E
    LDA #$00                    ; CE30
    STA ListIndex               ; CE32
    JSR EndFrame                ; CE35
LCE38:
    INC CellIndex               ; CE38
    LDA CellIndex               ; CE3B
    CMP #$84                    ; CE3E
    BCC LCDE4                   ; CE40
    RTS                         ; CE42
RestoreBoard:
; copies the level's board again and draws its tiles 1-9 (offsets $D573), 3 per frame
    LDA #$00                    ; CE43
    TAY                         ; CE45
LCE46:
    TYA                         ; CE46
    PHA                         ; CE47
    LDA LevelNumber             ; CE48
    ASL A                       ; CE4B
    TAY                         ; CE4C
    LDA LD5D1,Y                 ; CE4D
    STA $04                     ; CE50
    LDA LD5D1+1,Y               ; CE52
    STA $05                     ; CE55
    PLA                         ; CE57
    TAY                         ; CE58
    LDA ($04),Y                 ; CE59
    STA Board,Y                 ; CE5B
    INY                         ; CE5E
    TYA                         ; CE5F
    CMP #$84                    ; CE60
    BCC LCE46                   ; CE62
    LDA #$00                    ; CE64
    STA CellIndex               ; CE66
    STA ListIndex               ; CE69
LCE6C:
    LDY CellIndex               ; CE6C
    LDA Board,Y                 ; CE6F
    CMP #$00                    ; CE72
    BNE LCE79                   ; CE74
    JMP LCEBD                   ; CE76
LCE79:
    LDA Board,Y                 ; CE79
    CMP #$0A                    ; CE7C
    BCC LCE83                   ; CE7E
    JMP LCEBD                   ; CE80
LCE83:
    INC ListIndex               ; CE83
    LDY CellIndex               ; CE86
    LDX Board,Y                 ; CE89
    LDA LD573,X                 ; CE8C
    STA BlockSrcLo              ; CE8F
    LDA #$04                    ; CE92
    STA BlockArgs               ; CE94
    LDA LD409,Y                 ; CE97
    STA BlockArgs+1             ; CE9A
    LDA LD48D,Y                 ; CE9D
    STA BlockArgs+2             ; CEA0
    LDA #$02                    ; CEA3
    STA BlockArgs+3             ; CEA5
    STA BlockArgs+4             ; CEA8
    JSR QueueBlockPair          ; CEAB
    LDA ListIndex               ; CEAE
    CMP #$03                    ; CEB1
    BCC LCEBD                   ; CEB3
    LDA #$00                    ; CEB5
    STA ListIndex               ; CEB7
    JSR EndFrame                ; CEBA
LCEBD:
    INC CellIndex               ; CEBD
    LDA CellIndex               ; CEC0
    CMP #$84                    ; CEC3
    BCC LCE6C                   ; CEC5
    RTS                         ; CEC7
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
; data region $19D048-$19D049 (unused): bank 0CE: the word $0100 at entry 192 of the 256-word sine table at $CEC8 (library data, as in Go Bang at $D1CC); nothing in Matching Diamonds reads it; the rest of the table is counted as a copy
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
; data region $19D0C8-$19D0C9 (unused): bank 0CE: the first word ($0100) of the 16-bit cosine-shaped table at $D0C8 (library data, as in Go Bang at $D3CC); nothing in Matching Diamonds reads it; the rest is counted as a copy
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
; data region $19D2C8-$19D3C8 (unused): bank 0CE $D2C8-$D3C8: arctangent table, 257 bytes rising from 0 to $20 for the ratio smaller/larger x 256; the same bytes are Earth'sstarfighter's aim-angle table at $8E28 (bank 040, read by GetAimAngle, LDA $8E28,Y at $D929); nothing in Matching Diamonds points to it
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
; data region $19D3C9-$19D3FF (unused): bank 0CE $D3C9-$D3FF: 64-byte table that follows the arctangent table in the library data (as in Go Bang at $D6CD, same bytes), the first 55 bytes; nothing in Matching Diamonds points to it
    .byte $BC,$B4,$AC,$A4,$9C,$94,$8C,$84,$7C,$74,$6C,$64,$5C,$54,$4C,$44
    .byte $3C,$04,$2C,$24,$1C,$14,$0C,$04,$FC,$F4,$EC,$E4,$DC,$D4,$CC,$C4
    .byte $44,$4C,$54,$5C,$64,$6C,$74,$7C,$84,$8C,$94,$9C,$A4,$AC,$B4,$BC
    .byte $C4,$CC,$D4,$DC,$E4,$EC,$F4,$FC,$04,$0C,$14,$1C,$24,$2C,$34,$3C
LD409:
; data region $19D409-$19D4FF (table): bank 0CE: cell position tables $D409 (low) and $D48D (high), 132 bytes each, read with Y = cell number 0-$83 by RestoreBoard ($CE97/$CE9D, loop ends at CMP #$84 $CEC3) and at $CE06-$CE18 (loop CMP #$84 $CE3E)
    .byte $88,$8A,$8C,$8E,$90,$92,$94,$96,$98,$9A,$9C,$C8,$CA,$CC,$CE,$D0
    .byte $D2,$D4,$D6,$D8,$DA,$DC,$08,$0A,$0C,$0E,$10,$12,$14,$16,$18,$1A
    .byte $1C,$48,$4A,$4C,$4E,$50,$52,$54,$56,$58,$5A,$5C,$88,$8A,$8C,$8E
    .byte $90,$92,$94,$96,$98,$9A,$9C,$C8,$CA,$CC,$CE,$D0,$D2,$D4,$D6,$D8
    .byte $DA,$DC,$08,$0A,$0C,$0E,$10,$12,$14,$16,$18,$1A,$1C,$48,$4A,$4C
    .byte $4E,$50,$52,$54,$56,$58,$5A,$5C,$88,$8A,$8C,$8E,$90,$92,$94,$96
    .byte $98,$9A,$9C,$C8,$CA,$CC,$CE,$D0,$D2,$D4,$D6,$D8,$DA,$DC,$08,$0A
    .byte $0C,$0E,$10,$12,$14,$16,$18,$1A,$1C,$48,$4A,$4C,$4E,$50,$52,$54
    .byte $56,$58,$5A,$5C
LD48D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03,$03
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
    .byte $03,$03,$03,$03
LD511:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01
    .byte $01
LD522:
    .byte $01,$02,$03,$04,$05,$06,$07,$08,$09,$00,$01,$02,$03,$04,$05,$06
    .byte $07
LD533:
    .byte $00,$00,$00,$88,$C8,$00,$00,$00,$D8,$00,$00,$00,$00,$00,$00,$00
LD543:
    .byte $00,$00,$00,$B8,$B8,$00,$00,$00,$B0,$00,$00,$00,$00,$00,$00,$00
LD553:
    .byte $00,$00,$00,$68,$88,$00,$00,$00,$68,$00,$00,$00,$00,$00,$00,$00
LD563:
    .byte $00,$00,$00,$A8,$B8,$00,$00,$00,$A8,$00,$00,$00,$00,$00,$00,$00
LD573:
    .byte $00,$00,$02,$04,$06,$08,$0A,$0C,$0E
; data region $19D57C-$19D57E (table): bank 0CE: entries 9-11 of the tile-offset table $D573 read with X = board cell value by LDA $D573,X at $CE8C (values 1-9, CMP #$0A at $CE7C) and at $CD35 (any non-zero value of the undo board); the step-2 offsets continue up to $D57F
    .byte $10,$12,$14
LD57F:
; data region $19D57F-$19D57F (unused): bank 0CE $D57F: entry 0 ($00) of the level-intro sprite table $D57F; AnimateLevelIntro reads it only with Y = 1-5 (INC $060D before each LDA $D57F,Y, $AA15-$ACCF)
    .byte $00,$22,$23,$24,$23,$22
; data region $19D585-$19D5D0 (other): bank 0CE $D585-$D5D0: $00 fill after the five level-intro sprite numbers, up to the board pointer table $D5D1
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LD5D1:
    .addr LD5F3                 ; D5D1
; data region $19D5D3-$19D5F2 (table): bank 0CE: board pointer table $D5D1 read by LoadBoard ($C598) and at $CE4D with level $068A * 2; levels 0-16 ($C44B: INC $068A, CMP #$11 ends the game)
    .addr LD677                 ; D5D3
    .addr LD6FB                 ; D5D5
    .addr LD77F                 ; D5D7
    .addr LD803                 ; D5D9
    .addr LD887                 ; D5DB
    .addr LD90B                 ; D5DD
    .addr LD98F                 ; D5DF
    .addr LDA13                 ; D5E1
    .addr LDA97                 ; D5E3
    .addr LDB1B                 ; D5E5
    .addr LDB9F                 ; D5E7
    .addr LDC23                 ; D5E9
    .addr LDCA7                 ; D5EB
    .addr LDD2B                 ; D5ED
    .addr LDDAF                 ; D5EF
    .addr LDE33                 ; D5F1
LD5F3:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$00,$00,$00
    .byte $00,$00,$00,$00,$0B,$0B,$0B,$0B,$03,$04,$06,$07,$02,$00,$00,$00
    .byte $00,$0B,$0B,$0B,$0B,$03,$08,$04,$08,$06,$07,$02,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
LD677:
; data region $19D677-$19D6FA (table): bank 0CE: board of level 1 at $D677 (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$0B,$01,$0B,$00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$02,$0B,$00
    .byte $00,$00,$00,$00,$00,$0B,$0B,$01,$05,$0B,$00,$00,$00,$00,$00,$0B
    .byte $0B,$00,$07,$0B,$0B,$00,$00,$00,$00,$0B,$0B,$00,$00,$0B,$0B,$0B
    .byte $00,$00,$00,$00,$0B,$0B,$00,$00,$0B,$0B,$0B,$00,$00,$00,$00,$00
    .byte $0B,$0B,$01,$05,$0B,$0B,$00,$00,$00,$00,$00,$00,$0B,$0B,$07,$00
    .byte $0B,$00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$01,$0B,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$0B,$02,$0B,$00,$00,$00,$00,$00,$00,$00,$00,$0B
    .byte $0B,$0B,$00,$00
LD6FB:
; data region $19D6FB-$19D77E (table): bank 0CE: board of level 2 at $D6FB (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$01,$03,$07,$00,$00,$00,$04,$03,$08,$0B,$0B,$0B,$0B,$0B
    .byte $00,$0B,$0B,$0B,$0B,$0B,$0B,$00,$00,$0B,$00,$00,$0B,$00,$00,$00
    .byte $00,$00,$00,$0B,$0B,$00,$0B,$0B,$0B,$00,$00,$00,$00,$00,$0B,$00
    .byte $00,$00,$03,$0B,$00,$00,$00,$00,$00,$0B,$01,$0B,$04,$07,$0B,$00
    .byte $00,$00,$00,$00,$0B,$08,$0B,$07,$0B,$0B,$00,$00,$00,$00,$00,$0B
    .byte $0B,$0B,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
LD77F:
; data region $19D77F-$19D802 (table): bank 0CE: board of level 3 at $D77F (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B
    .byte $00,$00,$0B,$01,$00,$00,$00,$00,$00,$03,$0B,$00,$00,$0B,$03,$00
    .byte $00,$0B,$0B,$00,$0B,$0B,$00,$00,$0B,$02,$00,$00,$0B,$08,$02,$0B
    .byte $0B,$00,$00,$0B,$04,$00,$00,$0B,$0B,$07,$0B,$0B,$00,$00,$0B,$0B
    .byte $07,$00,$0B,$08,$01,$04,$0B,$00,$00,$00,$0B,$0B,$00,$0B,$0B,$0B
    .byte $0B,$0B,$00,$00,$00,$00,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
LD803:
; data region $19D803-$19D886 (table): bank 0CE: board of level 4 at $D803 (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$03,$09,$05,$00,$00,$00,$04,$06,$00,$0B,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$0B,$0B,$0B,$00,$0B,$00,$00,$00,$00,$00,$0B,$00,$00,$00
    .byte $07,$0B,$00,$00,$00,$00,$00,$0B,$00,$0B,$00,$0B,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$0B,$0B,$0B,$00,$0B,$00,$0B,$06,$03,$09,$04,$07,$00,$05
    .byte $00,$0B,$00,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$00,$0B,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
LD887:
; data region $19D887-$19D90A (table): bank 0CE: board of level 5 at $D887 (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$0B,$00,$0B,$0B,$0B
    .byte $00,$00,$00,$0B,$07,$00,$0B,$0B,$0B,$02,$0B,$00,$00,$0B,$0B,$0B
    .byte $00,$00,$00,$00,$01,$0B,$00,$00,$0B,$00,$00,$00,$03,$00,$00,$09
    .byte $0B,$00,$00,$0B,$00,$00,$00,$04,$00,$00,$01,$0B,$00,$00,$0B,$01
    .byte $00,$00,$03,$00,$00,$0B,$0B,$00,$00,$0B,$02,$00,$00,$09,$00,$00
    .byte $00,$0B,$00,$00,$0B,$07,$00,$00,$03,$00,$00,$04,$0B,$00,$00,$0B
    .byte $0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
LD90B:
; data region $19D90B-$19D98E (table): bank 0CE: board of level 6 at $D90B (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$01,$02,$03,$04,$00,$00,$00,$00,$00,$0B,$0B,$0B,$0B,$0B
    .byte $09,$09,$00,$00,$00,$00,$0B,$00,$00,$00,$0B,$05,$03,$04,$00,$00
    .byte $00,$0B,$00,$00,$00,$0B,$0B,$0B,$02,$03,$00,$00,$0B,$00,$00,$00
    .byte $00,$00,$0B,$01,$05,$00,$00,$0B,$00,$00,$00,$00,$00,$00,$0B,$0B
    .byte $00,$00,$0B,$00,$00,$00,$00,$00,$00,$00,$0B,$00,$00,$0B,$00,$00
    .byte $00,$00,$00,$00,$00,$0B,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
LD98F:
; data region $19D98F-$19DA12 (table): bank 0CE: board of level 7 at $D98F (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$0B,$0B,$00,$00
    .byte $00,$00,$00,$0B,$0B,$00,$02,$00,$0B,$0B,$00,$00,$00,$0B,$0B,$03
    .byte $00,$01,$00,$00,$0B,$0B,$00,$00,$0B,$00,$04,$00,$09,$00,$00,$02
    .byte $0B,$00,$00,$0B,$07,$01,$00,$0B,$00,$00,$01,$0B,$00,$00,$0B,$0B
    .byte $08,$04,$02,$09,$09,$0B,$0B,$00,$00,$00,$0B,$0B,$03,$08,$07,$0B
    .byte $0B,$00,$00,$00,$00,$00,$0B,$0B,$0B,$0B,$0B,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
LDA13:
; data region $19DA13-$19DA96 (table): bank 0CE: board of level 8 at $DA13 (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$00,$04,$01,$00,$0B,$00,$00,$00,$00,$0B,$0B,$07,$06,$02
    .byte $00,$0B,$04,$00,$0B,$00,$0B,$0B,$01,$07,$0B,$00,$0B,$06,$02,$0B
    .byte $00,$0B,$0B,$0B,$01,$0B,$00,$0B,$0B,$0B,$0B,$00,$0B,$00,$0B,$0B
    .byte $0B,$00,$00,$00,$00,$00,$00,$0B,$00,$00,$00,$0B,$0B,$0B,$0B,$0B
    .byte $0B,$00,$0B,$00,$00,$00,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
LDA97:
; data region $19DA97-$19DB1A (table): bank 0CE: board of level 9 at $DA97 (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $0B,$0B,$0B,$0B,$0B,$0B,$00,$00,$0B,$0B,$0B,$0B,$00,$00,$01,$0B
    .byte $0B,$00,$0B,$0B,$00,$00,$00,$00,$03,$05,$04,$0B,$0B,$0B,$06,$00
    .byte $00,$00,$00,$06,$07,$02,$0B,$0B,$08,$03,$07,$00,$00,$00,$0B,$0B
    .byte $0B,$0B,$0B,$05,$04,$06,$00,$00,$00,$0B,$0B,$0B,$0B,$0B,$0B,$05
    .byte $08,$03,$00,$00,$0B,$0B,$00,$00,$00,$0B,$0B,$0B,$0B,$04,$00,$03
    .byte $0B,$00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$02,$0B,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$0B,$01,$0B,$00,$00,$00,$00,$00,$00,$00,$00,$0B
    .byte $0B,$0B,$00,$00
LDB1B:
; data region $19DB1B-$19DB9E (table): bank 0CE: board of level 10 at $DB1B (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0B
    .byte $0B,$0B,$00,$00,$00,$00,$00,$00,$00,$00,$0B,$04,$0B,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$0B,$05,$0B,$00,$00,$00,$00,$00,$0B,$0B,$0B
    .byte $0B,$03,$0B,$0B,$0B,$0B,$00,$00,$0B,$06,$0B,$0B,$06,$0B,$0B,$01
    .byte $0B,$00,$00,$0B,$03,$00,$00,$07,$00,$00,$02,$0B,$00,$00,$0B,$07
    .byte $00,$00,$05,$00,$00,$03,$0B,$00,$00,$0B,$0B,$01,$00,$04,$00,$01
    .byte $0B,$0B,$00,$00,$00,$0B,$0B,$0B,$02,$0B,$0B,$0B,$00,$00,$00,$00
    .byte $00,$00,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
LDB9F:
; data region $19DB9F-$19DC22 (table): bank 0CE: board of level 11 at $DB9F (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$0B,$0B,$00,$00,$00,$0B,$07,$01,$00,$0B,$0B,$00,$0B,$0B
    .byte $0B,$00,$0B,$0B,$0B,$00,$0B,$0B,$00,$00,$00,$0B,$0B,$0B,$00,$0B
    .byte $00,$0B,$0B,$00,$00,$00,$00,$00,$00,$00,$0B,$00,$0B,$0B,$07,$00
    .byte $00,$00,$00,$01,$00,$0B,$00,$0B,$0B,$08,$04,$00,$00,$00,$02,$04
    .byte $01,$00,$0B,$0B,$06,$02,$00,$00,$00,$08,$06,$09,$00,$0B,$0B,$0B
    .byte $0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
LDC23:
; data region $19DC23-$19DCA6 (table): bank 0CE: board of level 12 at $DC23 (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$0B,$0B,$0B,$0B,$0B,$09,$00,$00,$00,$04,$00,$00,$00,$01
    .byte $0B,$0B,$02,$00,$00,$00,$08,$00,$00,$00,$09,$0B,$0B,$03,$00,$00
    .byte $00,$03,$00,$00,$00,$02,$0B,$0B,$09,$00,$00,$00,$09,$00,$00,$00
    .byte $03,$0B,$0B,$03,$00,$00,$00,$0B,$00,$00,$00,$04,$0B,$0B,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$08,$0B,$0B,$0B,$00,$00,$00,$0B,$00,$00
    .byte $00,$0B,$0B,$00,$0B,$0B,$00,$0B,$0B,$0B,$00,$0B,$0B,$00,$00,$00
    .byte $0B,$0B,$0B,$0B,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
LDCA7:
; data region $19DCA7-$19DD2A (table): bank 0CE: board of level 13 at $DCA7 (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$0B,$0B,$0B,$0B,$0B,$00,$02,$01,$00,$07,$00,$00,$08,$07
    .byte $0B,$0B,$01,$03,$04,$00,$06,$00,$00,$03,$01,$0B,$0B,$0B,$04,$05
    .byte $00,$05,$00,$00,$06,$0B,$0B,$00,$0B,$0B,$03,$00,$06,$00,$01,$0B
    .byte $0B,$00,$00,$00,$0B,$0B,$00,$0B,$00,$0B,$0B,$00,$00,$00,$00,$00
    .byte $0B,$00,$0B,$00,$0B,$00,$00,$00,$00,$00,$0B,$0B,$00,$0B,$00,$0B
    .byte $0B,$00,$00,$00,$00,$0B,$02,$00,$00,$00,$08,$0B,$00,$00,$00,$00
    .byte $0B,$0B,$0B,$0B,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
LDD2B:
; data region $19DD2B-$19DDAE (table): bank 0CE: board of level 14 at $DD2B (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $0B,$0B,$0B,$0B,$00,$00,$00,$0B,$0B,$0B,$0B,$0B,$01,$02,$0B,$0B
    .byte $00,$0B,$0B,$07,$01,$0B,$0B,$0B,$03,$04,$0B,$0B,$0B,$06,$08,$0B
    .byte $0B,$00,$0B,$0B,$01,$00,$0B,$00,$05,$0B,$0B,$00,$00,$00,$0B,$0B
    .byte $00,$0B,$00,$0B,$0B,$00,$00,$00,$00,$00,$0B,$00,$00,$00,$0B,$00
    .byte $00,$00,$00,$00,$0B,$0B,$00,$00,$00,$0B,$0B,$00,$00,$00,$0B,$0B
    .byte $00,$00,$0B,$00,$00,$0B,$0B,$00,$0B,$0B,$00,$04,$03,$0B,$07,$00
    .byte $00,$0B,$0B,$0B,$00,$00,$03,$0B,$0B,$0B,$02,$07,$01,$0B,$0B,$05
    .byte $00,$0B,$0B,$00,$0B,$0B,$08,$06,$0B,$0B,$0B,$0B,$0B,$00,$00,$00
    .byte $0B,$0B,$0B,$0B
LDDAF:
; data region $19DDAF-$19DE32 (table): bank 0CE: board of level 15 at $DDAF (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$0B,$0B,$0B,$00,$00,$00,$00,$0B,$0B,$0B,$00,$0B
    .byte $00,$0B,$00,$0B,$0B,$0B,$0B,$01,$0B,$00,$0B,$00,$0B,$00,$0B,$08
    .byte $0B,$0B,$02,$0B,$00,$0B,$08,$0B,$00,$0B,$02,$0B,$0B,$03,$0B,$00
    .byte $0B,$01,$0B,$00,$0B,$06,$0B,$0B,$04,$0B,$0B,$0B,$03,$0B,$0B,$0B
    .byte $04,$0B,$0B,$05,$00,$00,$00,$06,$00,$00,$00,$07,$0B,$0B,$0B,$00
    .byte $00,$00,$07,$00,$00,$00,$0B,$0B,$00,$0B,$0B,$0B,$00,$04,$00,$0B
    .byte $0B,$0B,$00,$00,$00,$00,$0B,$00,$0B,$07,$0B,$00,$00,$00,$00,$00
    .byte $00,$0B,$00,$0B,$05,$0B,$00,$00,$00,$00,$00,$00,$0B,$0B,$0B,$0B
    .byte $0B,$00,$00,$00
LDE33:
; data region $19DE33-$19DEB6 (table): bank 0CE: board of level 16 at $DE33 (pointer table $D5D1): LoadBoard copies $84 cells (CMP #$84 at $C5AB) to $06E0
    .byte $00,$00,$00,$00,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$00,$0B,$0B
    .byte $0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$0B,$07,$00,$04,$0B,$00,$00
    .byte $00,$00,$00,$0B,$0B,$02,$0B,$01,$0B,$0B,$00,$00,$00,$00,$0B,$00
    .byte $06,$00,$05,$00,$0B,$00,$00,$00,$00,$0B,$00,$02,$0B,$03,$00,$0B
    .byte $00,$00,$00,$00,$0B,$00,$05,$00,$04,$00,$0B,$00,$00,$0B,$0B,$0B
    .byte $00,$04,$0B,$08,$00,$0B,$0B,$0B,$0B,$06,$00,$00,$02,$00,$06,$00
    .byte $00,$08,$0B,$0B,$01,$0B,$00,$06,$0B,$03,$00,$0B,$06,$0B,$0B,$04
    .byte $0B,$0B,$0B,$0B,$0B,$0B,$0B,$07,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$0B,$0B
; data region $19DEB7-$19DF22 (unused): bank 0CE $DEB7-$DF22: an 18th board after the 17 that the pointer table $D5D1 lists (132 cells, $DEB7-$DF3A, like the others): the walls of the level-16 board at $DE33 with fewer pieces (19 cells differ); no pointer leads to it; docs/unused.md; $DF23-$DF3A is already counted
    .byte $00,$00,$00,$00,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$00,$0B,$0B
    .byte $0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$0B,$00,$00,$00,$0B,$00,$00
    .byte $00,$00,$00,$0B,$0B,$00,$0B,$00,$0B,$0B,$00,$00,$00,$00,$0B,$00
    .byte $06,$00,$00,$00,$0B,$00,$00,$00,$00,$0B,$00,$00,$0B,$00,$00,$0B
    .byte $00,$00,$00,$00,$0B,$00,$05,$00,$00,$00,$04,$00,$00,$0B,$0B,$0B
    .byte $00,$00,$0B,$00,$00,$03,$0B,$0B,$0B,$06,$00,$00,$00,$00,$00,$00
    .byte $06,$08,$0B,$0B,$01,$0B,$00,$00,$00,$00,$00,$03,$06,$0B,$0B,$04
    .byte $0B,$0B,$0B,$0B,$0B,$0B,$0B,$07,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$0B,$0B,$00,$00,$00,$00
; data region $19DF3F-$19DFFF (other): bank 0CE $DF3F-$DFFF: $00 fill to the end of the bank after the boards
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
    .byte $00
