; Matching Diamonds -- bank $0CE, file $19C000-$19DFFF, CPU $C000-$DFFF
; code 3210 bytes, CPU data 3247, graphics 0, untouched 1965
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
    .byte $60
ShowTitleScreen:
; stage 2, sound 1; blinks two sprites $30/$31 once a second ($3C frames) until A is pressed
    LDA #$00                    ; C251
    STA $58                     ; C253
    LDA #$00                    ; C255
    STA $59                     ; C257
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
    STA $B3                     ; C26F
    JSR SetSpriteChrBanks       ; C271
    LDA #$E9                    ; C274
    STA $04                     ; C276
    LDA #$86                    ; C278
    STA $05                     ; C27A
    JSR LoadPaletteBlocks       ; C27C
    LDA #$01                    ; C27F
    STA $05CD                   ; C281
    JSR ScreenOn                ; C284
    LDA #$00                    ; C287
    STA $060B                   ; C289
    LDA #$01                    ; C28C
    STA $060D                   ; C28E
LC291:
    JSR JmpClrACTFun            ; C291
    JSR JmpBiosKeyFun           ; C294
    LDA $060D                   ; C297
    CMP #$01                    ; C29A
    BNE LC2D1                   ; C29C
    LDA #$30                    ; C29E
    STA $0600                   ; C2A0
    LDA #$D8                    ; C2A3
    STA $0605                   ; C2A5
    LDA #$68                    ; C2A8
    STA $0603                   ; C2AA
    LDA #$31                    ; C2AD
    STA $0600                   ; C2AF
    LDA #$D8                    ; C2B2
    STA $0605                   ; C2B4
    LDA #$98                    ; C2B7
    STA $0603                   ; C2B9
    INC $060B                   ; C2BC
    LDA $060B                   ; C2BF
    CMP #$3C                    ; C2C2
    BCC LC2E8                   ; C2C4
    LDA #$00                    ; C2C6
    STA $060B                   ; C2C8
    STA $060D                   ; C2CB
    JMP LC2E8                   ; C2CE
LC2D1:
    INC $060B                   ; C2D1
    LDA $060B                   ; C2D4
    CMP #$3C                    ; C2D7
    BCC LC2E8                   ; C2D9
    LDA #$00                    ; C2DB
    STA $060B                   ; C2DD
    LDA #$01                    ; C2E0
    STA $060D                   ; C2E2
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
    STA $58                     ; C2F7
    LDA #$00                    ; C2F9
    STA $59                     ; C2FB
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
    STA $B3                     ; C313
    JSR SetSpriteChrBanks       ; C315
    LDA #$E9                    ; C318
    STA $04                     ; C31A
    LDA #$86                    ; C31C
    STA $05                     ; C31E
    JSR LoadPaletteBlocks       ; C320
    JSR InitLevelState          ; C323
    JSR ScreenOn                ; C326
LC329:
    JSR JmpClrACTFun            ; C329
    LDY $068A                   ; C32C
    LDA LD511,Y                 ; C32F
    STA $067F                   ; C332
    LDA LD522,Y                 ; C335
LC338:
    STA $0680                   ; C338
    JSR AnimateLevelIntro       ; C33B
    JSR DrawStatusNumbers       ; C33E
    JSR EndFrame                ; C341
    LDA $0683                   ; C344
    CMP #$04                    ; C347
    BEQ LC34E                   ; C349
    JMP LC329                   ; C34B
LC34E:
    JSR LoadBoard               ; C34E
    LDA #$01                    ; C351
    STA $0698                   ; C353
    LDY $068A                   ; C356
    LDA LD533,Y                 ; C359
    CMP #$00                    ; C35C
    BEQ LC378                   ; C35E
    LDA LD533,Y                 ; C360
    STA $061A                   ; C363
    LDA LD543,Y                 ; C366
    STA $061C                   ; C369
    LDA LD553,Y                 ; C36C
    STA $068C                   ; C36F
    LDA LD563,Y                 ; C372
    STA $068D                   ; C375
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
    LDA $068B                   ; C3A5
    CMP #$00                    ; C3A8
    BNE LC3B9                   ; C3AA
    INC $0699                   ; C3AC
    LDA $0699                   ; C3AF
    CMP #$3C                    ; C3B2
    BNE LC3B9                   ; C3B4
    JMP LC3D3                   ; C3B6
LC3B9:
    LDA $0694                   ; C3B9
    CMP #$01                    ; C3BC
    BNE LC3C3                   ; C3BE
    JMP LC455                   ; C3C0
LC3C3:
    LDA $0695                   ; C3C3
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
    STA $58                     ; C3DE
    LDA #$00                    ; C3E0
    STA $59                     ; C3E2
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
    STA $B3                     ; C3FD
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
    STA $0667                   ; C424
    LDA #$00                    ; C427
    STA $060D                   ; C429
    STA $0668                   ; C42C
    STA $0669                   ; C42F
    STA $066A                   ; C432
LC435:
    LDY $060D                   ; C435
    LDA $068E,Y                 ; C438
    STA $0662,Y                 ; C43B
    INC $060D                   ; C43E
    LDA $060D                   ; C441
    CMP #$04                    ; C444
    BCC LC435                   ; C446
    INC $068A                   ; C448
    LDA $068A                   ; C44B
    CMP #$11                    ; C44E
    BEQ LC4A3                   ; C450
    JMP PlayLevel               ; C452
LC455:
    LDA #$00                    ; C455
    STA $060D                   ; C457
LC45A:
    LDY $060D                   ; C45A
    LDA $068E,Y                 ; C45D
    STA $0662,Y                 ; C460
    INC $060D                   ; C463
    LDA $060D                   ; C466
    CMP #$04                    ; C469
    BCC LC45A                   ; C46B
    JSR ClearBoardTiles         ; C46D
    JSR RestoreBoard            ; C470
    JSR EndFrame                ; C473
    JSR InitLevelState          ; C476
    JMP LC378                   ; C479
LC47C:
    LDA #$01                    ; C47C
    STA $0667                   ; C47E
    LDA #$00                    ; C481
    STA $060D                   ; C483
    STA $0668                   ; C486
    STA $0669                   ; C489
    STA $066A                   ; C48C
    STA $0662                   ; C48F
    STA $0663                   ; C492
    STA $0664                   ; C495
    STA $0665                   ; C498
    LDA #$00                    ; C49B
    STA $068A                   ; C49D
    JMP ReturnToTitleScreen     ; C4A0
LC4A3:
    JSR EndFrame                ; C4A3
    JSR JmpClrACTFun            ; C4A6
    JSR ScreenOff               ; C4A9
    LDA #$00                    ; C4AC
    STA $58                     ; C4AE
    LDA #$00                    ; C4B0
    STA $59                     ; C4B2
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
    STA $068A                   ; C4CD
    JMP ReturnToTitleScreen     ; C4D0
    .byte $20,$F6,$E4,$60
InitLevelState:
; cursor $25 at ($80,$C0), clears the move/match flags, bonus digits $0667=1, intro letter positions $0679-$067D = $FF
    LDA $0694                   ; C4D7
    CMP #$01                    ; C4DA
    BEQ LC4EE                   ; C4DC
    LDA #$01                    ; C4DE
    STA $0667                   ; C4E0
    LDA #$00                    ; C4E3
    STA $0698                   ; C4E5
    STA $067F                   ; C4E8
    STA $0680                   ; C4EB
LC4EE:
    LDA #$08                    ; C4EE
    STA $0602                   ; C4F0
    LDA #$80                    ; C4F3
    STA $0603                   ; C4F5
    STA $065D                   ; C4F8
    LDA #$C0                    ; C4FB
    STA $0605                   ; C4FD
    STA $065E                   ; C500
    LDA #$25                    ; C503
    STA $0600                   ; C505
    LDA #$00                    ; C508
    STA $0647                   ; C50A
    STA $0648                   ; C50D
    STA LaunchSubGame           ; C510
    STA $0608                   ; C512
    STA $01                     ; C515
    STA $0609                   ; C517
    STA $063C                   ; C51A
    STA $063D                   ; C51D
    STA $063E                   ; C520
    STA $0634                   ; C523
    STA $0635                   ; C526
    STA $0636                   ; C529
    STA $0637                   ; C52C
    STA $0656                   ; C52F
    STA $0638                   ; C532
    STA $0671                   ; C535
    STA $0694                   ; C538
    STA $0695                   ; C53B
    STA $0699                   ; C53E
    LDA #$01                    ; C541
    STA $0683                   ; C543
    STA $0645                   ; C546
    LDA #$7F                    ; C549
    STA $0646                   ; C54B
    LDA #$00                    ; C54E
    STA $061E                   ; C550
    LDA #$FF                    ; C553
    STA $061D                   ; C555
    LDA #$00                    ; C558
    STA $0672                   ; C55A
    LDA #$10                    ; C55D
    STA $0673                   ; C55F
    LDA #$68                    ; C562
    STA $0678                   ; C564
    LDA #$00                    ; C567
    STA $0676                   ; C569
    LDA #$FF                    ; C56C
    STA $0679                   ; C56E
    STA $067A                   ; C571
    STA $067B                   ; C574
    STA $067C                   ; C577
    STA $067D                   ; C57A
    STA $0681                   ; C57D
    STA $0682                   ; C580
    LDA #$1F                    ; C583
    STA $065C                   ; C585
    LDA #$84                    ; C588
    STA $068B                   ; C58A
    RTS                         ; C58D
LoadBoard:
; copies the $84 cells of level $068A (pointer table $D5D1) to $06E0 and draws every non-empty cell
    LDA #$00                    ; C58E
    TAY                         ; C590
LC591:
    TYA                         ; C591
    PHA                         ; C592
    LDA $068A                   ; C593
    ASL A                       ; C596
    TAY                         ; C597
    LDA LD5D1,Y                 ; C598
    STA $04                     ; C59B
    LDA LD5D1+1,Y               ; C59D
    STA $05                     ; C5A0
    PLA                         ; C5A2
    TAY                         ; C5A3
    LDA ($04),Y                 ; C5A4
    STA $06E0,Y                 ; C5A6
    INY                         ; C5A9
    TYA                         ; C5AA
    CMP #$84                    ; C5AB
    BCC LC591                   ; C5AD
    LDA #$00                    ; C5AF
    STA $060F                   ; C5B1
    STA $060B                   ; C5B4
    STA $060C                   ; C5B7
    LDA #$88                    ; C5BA
    STA $0608                   ; C5BC
    LDA #$00                    ; C5BF
    STA $0609                   ; C5C1
LC5C4:
    LDA #$00                    ; C5C4
    STA $060B                   ; C5C6
    STA $060C                   ; C5C9
    LDY $060F                   ; C5CC
    LDA $06E0,Y                 ; C5CF
    CMP #$01                    ; C5D2
    BCS LC5D9                   ; C5D4
    JMP LC5FC                   ; C5D6
LC5D9:
    LDY $060F                   ; C5D9
    LDA $06E0,Y                 ; C5DC
    STA $060B                   ; C5DF
    DEC $060B                   ; C5E2
LC5E5:
    LDA $060B                   ; C5E5
    BEQ LC5F9                   ; C5E8
    LDA $060C                   ; C5EA
    CLC                         ; C5ED
    ADC #$02                    ; C5EE
    STA $060C                   ; C5F0
    DEC $060B                   ; C5F3
    JMP LC5E5                   ; C5F6
LC5F9:
    JSR QueueBoardCellTile      ; C5F9
LC5FC:
    INC $060F                   ; C5FC
    LDA $060F                   ; C5FF
    CMP #$84                    ; C602
    BCS LC609                   ; C604
    JMP LC5C4                   ; C606
LC609:
    RTS                         ; C609
UpdateLift:
; levels with an entry in $D533: sprite at X $061A, Y $061C moves up to $068C and down to $068D by $061D/$061E, pausing 16 frames ($0661) at each end ($0618 = direction); a held tile above it rides on it (cursor Y = $061C - $10)
    LDY $068A                   ; C60A
    LDA LD533,Y                 ; C60D
    CMP #$00                    ; C610
    BNE LC617                   ; C612
    JMP LC706                   ; C614
LC617:
    LDA $0618                   ; C617
    CMP #$00                    ; C61A
    BNE LC65C                   ; C61C
    LDA $061C                   ; C61E
    CMP $068C                   ; C621
    BCS LC646                   ; C624
    INC $0661                   ; C626
    LDA $0661                   ; C629
    CMP #$10                    ; C62C
    BCS LC633                   ; C62E
    JMP LC6A1                   ; C630
LC633:
    LDA #$00                    ; C633
    STA $0661                   ; C635
    LDA #$01                    ; C638
    STA $0618                   ; C63A
    LDA $068C                   ; C63D
    STA $061C                   ; C640
    JMP LC6A1                   ; C643
LC646:
    STA $061B                   ; C646
    LDA $061B                   ; C649
    SEC                         ; C64C
    SBC $061D                   ; C64D
    LDA $061C                   ; C650
    SBC $061E                   ; C653
    STA $061C                   ; C656
    JMP LC6A1                   ; C659
LC65C:
    LDA $0618                   ; C65C
    CMP #$01                    ; C65F
    BEQ LC666                   ; C661
    JMP LC6A1                   ; C663
LC666:
    LDA $061C                   ; C666
    CMP $068D                   ; C669
    BCC LC68E                   ; C66C
    INC $0661                   ; C66E
    LDA $0661                   ; C671
    CMP #$10                    ; C674
    BCS LC67B                   ; C676
    JMP LC6A1                   ; C678
LC67B:
    LDA #$00                    ; C67B
    STA $0661                   ; C67D
    LDA #$00                    ; C680
    STA $0618                   ; C682
    LDA $068D                   ; C685
    STA $061C                   ; C688
    JMP LC6A1                   ; C68B
LC68E:
    LDA $061B                   ; C68E
    CLC                         ; C691
    ADC $061D                   ; C692
    STA $061B                   ; C695
    LDA $061C                   ; C698
    ADC $061E                   ; C69B
    STA $061C                   ; C69E
LC6A1:
    LDA $0600                   ; C6A1
    CMP #$25                    ; C6A4
    BNE LC6AB                   ; C6A6
    JMP LC706                   ; C6A8
LC6AB:
    LDA $061A                   ; C6AB
    SEC                         ; C6AE
    SBC #$03                    ; C6AF
    STA $060D                   ; C6B1
    LDA $0603                   ; C6B4
    CMP $060D                   ; C6B7
    BCS LC6BF                   ; C6BA
    JMP LC706                   ; C6BC
LC6BF:
    LDA $061A                   ; C6BF
    CLC                         ; C6C2
    ADC #$03                    ; C6C3
    STA $060D                   ; C6C5
    LDA $0603                   ; C6C8
    CMP $060D                   ; C6CB
    BCC LC6D3                   ; C6CE
    JMP LC706                   ; C6D0
LC6D3:
    LDA $061C                   ; C6D3
    SEC                         ; C6D6
    SBC #$15                    ; C6D7
    STA $060D                   ; C6D9
    LDA $0605                   ; C6DC
    CMP $060D                   ; C6DF
    BCS LC6E7                   ; C6E2
    JMP LC706                   ; C6E4
LC6E7:
    LDA $063C                   ; C6E7
    CMP #$01                    ; C6EA
    BEQ LC706                   ; C6EC
    LDA $063D                   ; C6EE
    CMP #$02                    ; C6F1
    BEQ LC706                   ; C6F3
    LDA $061C                   ; C6F5
    SEC                         ; C6F8
    SBC #$10                    ; C6F9
    STA $0605                   ; C6FB
    STA $063B                   ; C6FE
    LDA #$01                    ; C701
    STA $063F                   ; C703
LC706:
    RTS                         ; C706
DrawLift:
; levels with an entry in $D533: sprite record 9 at ($061A,$061C) (DrawSpriteAt, bank $0C)
    LDY $068A                   ; C707
    LDA LD533,Y                 ; C70A
    CMP #$00                    ; C70D
    BEQ LC723                   ; C70F
    LDA #$0C                    ; C711
    STA Addr8000Bank            ; C713
    JSR MapRom8000              ; C715
    LDA #$09                    ; C718
    LDX $061A                   ; C71A
    LDY $061C                   ; C71D
    JSR DrawSpriteAt            ; C720
LC723:
    RTS                         ; C723
PickUpTile:
; cursor inside the board, empty cursor, A held: takes the tile under the cursor into sprite $0600 ($0621, $0636/$0637) and erases it from the screen; ignores empty and $0B cells
    LDA $0603                   ; C724
    CMP #$40                    ; C727
    BCS LC72E                   ; C729
    JMP LC829                   ; C72B
LC72E:
    LDA $0603                   ; C72E
    CMP #$F0                    ; C731
    BCC LC738                   ; C733
    JMP LC829                   ; C735
LC738:
    LDA $0605                   ; C738
    CMP #$20                    ; C73B
    BCS LC742                   ; C73D
    JMP LC829                   ; C73F
LC742:
    LDA $0605                   ; C742
    CMP #$E0                    ; C745
    BCC LC74C                   ; C747
    JMP LC829                   ; C749
LC74C:
    LDA $0600                   ; C74C
    CMP #$25                    ; C74F
    BEQ LC756                   ; C751
    JMP LC829                   ; C753
LC756:
    LDA PadHeld                 ; C756
    AND #$40                    ; C758
    BEQ LC75F                   ; C75A
    JMP LC829                   ; C75C
LC75F:
    LDA $063C                   ; C75F
    CMP #$00                    ; C762
    BEQ LC769                   ; C764
    JMP LC829                   ; C766
LC769:
    LDA $063D                   ; C769
    CMP #$00                    ; C76C
    BEQ LC773                   ; C76E
    JMP LC829                   ; C770
LC773:
    LDA $0659                   ; C773
    CMP #$00                    ; C776
    BEQ LC77D                   ; C778
    JMP LC829                   ; C77A
LC77D:
    LDA PadHeld                 ; C77D
    AND #$80                    ; C77F
    BNE LC786                   ; C781
    JMP LC829                   ; C783
LC786:
    LDX $0603                   ; C786
    LDY $0605                   ; C789
    JSR PixelToBoardCell        ; C78C
    LDY $060B                   ; C78F
    LDA $06E0,Y                 ; C792
    STA $0621                   ; C795
    STA $0637                   ; C798
    LDA $060B                   ; C79B
    STA $0636                   ; C79E
    LDA $06E0,Y                 ; C7A1
    CMP #$00                    ; C7A4
    BNE LC7AB                   ; C7A6
    JMP LC829                   ; C7A8
LC7AB:
    LDA $06E0,Y                 ; C7AB
    CMP #$0B                    ; C7AE
    BNE LC7B5                   ; C7B0
    JMP LC829                   ; C7B2
LC7B5:
    LDA #$01                    ; C7B5
    STA $0634                   ; C7B7
    LDA $06E0,Y                 ; C7BA
    STA $0600                   ; C7BD
    LDA $0600                   ; C7C0
    BEQ LC829                   ; C7C3
    DEC $0600                   ; C7C5
    LDA $0600                   ; C7C8
    LDY $060B                   ; C7CB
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
    LDY $060B                   ; C7ED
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
    LDA $060B                   ; C80F
    STA $0628                   ; C812
    JSR BoardCellToPixel        ; C815
    LDA $063B                   ; C818
    STA $0605                   ; C81B
    LDA $063A                   ; C81E
    STA $0603                   ; C821
    LDA #$00                    ; C824
    STA $06E0,Y                 ; C826
LC829:
    RTS                         ; C829
DropTile:
; holding a tile and A released: puts tile $0621 in the cell under the cursor and draws it
    LDA $0600                   ; C82A
    CMP #$25                    ; C82D
    BNE LC834                   ; C82F
    JMP LC90E                   ; C831
LC834:
    LDA $063C                   ; C834
    CMP #$00                    ; C837
    BEQ LC83E                   ; C839
    JMP LC90E                   ; C83B
LC83E:
    LDA $063D                   ; C83E
    CMP #$00                    ; C841
    BEQ LC848                   ; C843
    JMP LC90E                   ; C845
LC848:
    LDA $063E                   ; C848
    CMP #$00                    ; C84B
    BEQ LC852                   ; C84D
    JMP LC90E                   ; C84F
LC852:
    LDA $0603                   ; C852
    SEC                         ; C855
    SBC #$08                    ; C856
    STA $0625                   ; C858
    LDX $0625                   ; C85B
    LDX $0603                   ; C85E
    LDY $0605                   ; C861
    JSR PixelToBoardCell        ; C864
    LDA $060B                   ; C867
    CLC                         ; C86A
    ADC #$0B                    ; C86B
    STA $060D                   ; C86D
    LDX $060D                   ; C870
    LDA $06E0,X                 ; C873
    CMP #$00                    ; C876
    BNE LC88B                   ; C878
    LDA $060D                   ; C87A
    STA $0628                   ; C87D
    JSR BoardCellToPixel        ; C880
    LDA #$03                    ; C883
    STA $063E                   ; C885
    JMP LC90E                   ; C888
LC88B:
    LDA PadHeld                 ; C88B
    AND #$80                    ; C88D
    BEQ LC894                   ; C88F
    JMP LC90E                   ; C891
LC894:
    LDX $0603                   ; C894
    LDY $0605                   ; C897
    JSR PixelToBoardCell        ; C89A
    STA $060B                   ; C89D
    LDA #$00                    ; C8A0
    STA $0615                   ; C8A2
    LDA $060B                   ; C8A5
    LDY $060B                   ; C8A8
    LDA $0621                   ; C8AB
    STA $06E0,Y                 ; C8AE
    DEC $0621                   ; C8B1
LC8B4:
    LDA $0621                   ; C8B4
    BEQ LC8C8                   ; C8B7
    LDA $0615                   ; C8B9
    CLC                         ; C8BC
    ADC #$02                    ; C8BD
    STA $0615                   ; C8BF
    DEC $0621                   ; C8C2
    JMP LC8B4                   ; C8C5
LC8C8:
    LDA $0615                   ; C8C8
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
    LDA $0615                   ; C8E6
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
    STA $0600                   ; C906
    LDA #$01                    ; C909
    STA $0656                   ; C90B
LC90E:
    RTS                         ; C90E
DrawCursor:
; sprite $0600 at $0603/$0605
    LDA $0600                   ; C90F
    LDX $0603                   ; C912
    LDY $0605                   ; C915
    JSR DrawSpriteAt            ; C918
    RTS                         ; C91B
ReadCursorPad:
; empty cursor: Left/Right/Up/Down move it by $0645/$0646 within $10-$F0 / $10-$E8; holding a tile: Left/Right call the tile-move routines at $A0ED/$A1D8
    JSR JmpBiosKeyFun           ; C91C
    LDA $0600                   ; C91F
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
    LDA $0604                   ; C944
    SEC                         ; C947
    SBC $0646                   ; C948
    STA $0604                   ; C94B
    LDA $0603                   ; C94E
    SBC $0645                   ; C951
    STA $0603                   ; C954
    LDA $0603                   ; C957
    CMP #$10                    ; C95A
    BCS LC963                   ; C95C
    LDA #$10                    ; C95E
    STA $0603                   ; C960
LC963:
    LDA PadHeld                 ; C963
    AND #$01                    ; C965
    BEQ LC988                   ; C967
    LDA $0604                   ; C969
    CLC                         ; C96C
    ADC $0646                   ; C96D
    STA $0604                   ; C970
    LDA $0603                   ; C973
    ADC $0645                   ; C976
    STA $0603                   ; C979
    LDA $0603                   ; C97C
    CMP #$F0                    ; C97F
    BCC LC988                   ; C981
    LDA #$F0                    ; C983
    STA $0603                   ; C985
LC988:
    LDA PadHeld                 ; C988
    AND #$04                    ; C98A
    BEQ LC9B4                   ; C98C
    LDA $0600                   ; C98E
    CMP #$25                    ; C991
    BNE LC9B4                   ; C993
    LDA $0606                   ; C995
    CLC                         ; C998
    ADC $0646                   ; C999
    STA $0606                   ; C99C
    LDA $0605                   ; C99F
    ADC $0645                   ; C9A2
    STA $0605                   ; C9A5
    LDA $0605                   ; C9A8
    CMP #$E8                    ; C9AB
    BCC LC9B4                   ; C9AD
    LDA #$E8                    ; C9AF
    STA $0605                   ; C9B1
LC9B4:
    LDA PadHeld                 ; C9B4
    AND #$08                    ; C9B6
    BEQ LC9E0                   ; C9B8
    LDA $0600                   ; C9BA
    CMP #$25                    ; C9BD
    BNE LC9E0                   ; C9BF
    LDA $0606                   ; C9C1
    SEC                         ; C9C4
    SBC $0646                   ; C9C5
    STA $0606                   ; C9C8
    LDA $0605                   ; C9CB
    SBC $0645                   ; C9CE
    STA $0605                   ; C9D1
    LDA $0605                   ; C9D4
    CMP #$10                    ; C9D7
    BCS LC9E0                   ; C9D9
    LDA #$10                    ; C9DB
    STA $0605                   ; C9DD
LC9E0:
    LDA PadPressed              ; C9E0
    AND #$10                    ; C9E2
    BEQ LC9ED                   ; C9E4
    LDA $065F                   ; C9E6
    CMP #$01                    ; C9E9
    BEQ LC9ED                   ; C9EB
LC9ED:
    RTS                         ; C9ED
QueueBlockPair:
; QueueScreenBlock and QueueScreenBlock_2: offset $0649/$0650, PPU address $0651/$0652, size $0653 x $0654
    LDA $0649                   ; C9EE
    STA $04                     ; C9F1
    LDA $0650                   ; C9F3
    STA $05                     ; C9F6
    LDA $0651                   ; C9F8
    STA $02                     ; C9FB
    LDA $0652                   ; C9FD
    STA $03                     ; CA00
    LDA $0653                   ; CA02
    STA $06                     ; CA05
    LDA $0654                   ; CA07
    STA $07                     ; CA0A
    JSR QueueScreenBlock        ; CA0C
    LDA $0649                   ; CA0F
    STA $04                     ; CA12
    LDA $0650                   ; CA14
    STA $05                     ; CA17
    LDA $0651                   ; CA19
    STA $02                     ; CA1C
    LDA $0652                   ; CA1E
    STA $03                     ; CA21
    LDA $0653                   ; CA23
    STA $06                     ; CA26
    LDA $0654                   ; CA28
    STA $07                     ; CA2B
    JSR QueueScreenBlock_2      ; CA2D
    RTS                         ; CA30
FindMatches:
; while $0656 is set, scans the board for equal tiles 1-8 side by side (cell+1) or one above the other (cell+11), lists them in $06B0 and their count in $0659
    LDA $0656                   ; CA31
    CMP #$00                    ; CA34
    BNE LCA3B                   ; CA36
    JMP LCB10                   ; CA38
LCA3B:
    LDA #$00                    ; CA3B
    STA $0615                   ; CA3D
    STA $0625                   ; CA40
    STA $0657                   ; CA43
    STA $0658                   ; CA46
    LDX $0625                   ; CA49
LCA4C:
    LDY $0615                   ; CA4C
    LDA $06E0,Y                 ; CA4F
    CMP #$00                    ; CA52
    BEQ LCAA9                   ; CA54
    CMP #$09                    ; CA56
    BCS LCAA9                   ; CA58
    LDA $06E1,Y                 ; CA5A
    CMP #$00                    ; CA5D
    BEQ LCAA9                   ; CA5F
    CMP #$09                    ; CA61
    BCS LCAA9                   ; CA63
    LDA $06E0,Y                 ; CA65
    CMP $06E1,Y                 ; CA68
    BNE LCAA9                   ; CA6B
    LDA $06E0,Y                 ; CA6D
    CMP $06D5,Y                 ; CA70
    BEQ LCA8F                   ; CA73
    LDA $06E0,Y                 ; CA75
    CMP $06DF,Y                 ; CA78
    BEQ LCA8F                   ; CA7B
    LDA $0615                   ; CA7D
    STA $06B0,X                 ; CA80
    LDA $06E0,Y                 ; CA83
    STA $06C0,X                 ; CA86
    INC $0625                   ; CA89
    LDX $0625                   ; CA8C
LCA8F:
    LDA $0615                   ; CA8F
    CLC                         ; CA92
    ADC #$01                    ; CA93
    STA $06B0,X                 ; CA95
    LDA $06E1,Y                 ; CA98
    STA $06C0,X                 ; CA9B
    INC $0625                   ; CA9E
    LDX $0625                   ; CAA1
    LDA #$01                    ; CAA4
    STA $0657                   ; CAA6
LCAA9:
    LDA $06EB,Y                 ; CAA9
    CMP #$00                    ; CAAC
    BEQ LCAED                   ; CAAE
    CMP #$09                    ; CAB0
    BCS LCAED                   ; CAB2
    LDA $06E0,Y                 ; CAB4
    CMP $06EB,Y                 ; CAB7
    BNE LCAED                   ; CABA
    LDA $0657                   ; CABC
    CMP #$01                    ; CABF
    BEQ LCAD8                   ; CAC1
    LDX $0625                   ; CAC3
    LDA $0615                   ; CAC6
    STA $06B0,X                 ; CAC9
    LDA $06E0,Y                 ; CACC
    STA $06C0,X                 ; CACF
    INC $0625                   ; CAD2
    LDX $0625                   ; CAD5
LCAD8:
    LDA $0615                   ; CAD8
    CLC                         ; CADB
    ADC #$0B                    ; CADC
    STA $06B0,X                 ; CADE
    LDA $06EB,Y                 ; CAE1
    STA $06C0,X                 ; CAE4
    INC $0625                   ; CAE7
    LDX $0625                   ; CAEA
LCAED:
    LDA #$00                    ; CAED
    STA $0657                   ; CAEF
    INC $0615                   ; CAF2
    LDA $0615                   ; CAF5
    CMP #$85                    ; CAF8
    BCS LCAFF                   ; CAFA
    JMP LCA4C                   ; CAFC
LCAFF:
    LDA $0625                   ; CAFF
    STA $0658                   ; CB02
    STA $0659                   ; CB05
    LDA #$00                    ; CB08
    STA $0656                   ; CB0A
    STA $065A                   ; CB0D
LCB10:
    RTS                         ; CB10
RemoveMatchedTiles:
; for each cell in $06B0: adds score ($A882), clears the cell and its tiles on screen
    LDA $0659                   ; CB11
    CMP #$00                    ; CB14
    BNE LCB1B                   ; CB16
    JMP LCBB2                   ; CB18
LCB1B:
    LDA $0659                   ; CB1B
    CMP #$02                    ; CB1E
    BNE LCB25                   ; CB20
    JSR AddMatchScore           ; CB22
LCB25:
    LDA $0659                   ; CB25
    CMP #$03                    ; CB28
    BCC LCB2F                   ; CB2A
    JSR AddMultiMatchScore      ; CB2C
LCB2F:
    LDA #$00                    ; CB2F
    STA $060D                   ; CB31
LCB34:
    LDX $065A                   ; CB34
    LDY $06B0,X                 ; CB37
    LDA $06C0,X                 ; CB3A
    SEC                         ; CB3D
    SBC #$01                    ; CB3E
    CMP $0600                   ; CB40
    BNE LCB4A                   ; CB43
    LDA #$25                    ; CB45
    STA $0600                   ; CB47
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
    STA $06E0,Y                 ; CB8A
    DEC $0659                   ; CB8D
    LDA $0659                   ; CB90
    CMP #$00                    ; CB93
    BNE LCB9D                   ; CB95
    JSR CountTilesAndListDrops  ; CB97
    JMP LCBB2                   ; CB9A
LCB9D:
    INC $065A                   ; CB9D
    INC $060D                   ; CBA0
    LDA $060D                   ; CBA3
    CMP #$04                    ; CBA6
    BCC LCB34                   ; CBA8
    LDA #$00                    ; CBAA
    STA $060D                   ; CBAC
    JSR EndFrame                ; CBAF
LCBB2:
    RTS                         ; CBB2
CountTilesAndListDrops:
; scans the $84 cells: $068B = tiles left (not 0, 9, $0A, $0B); each tile with an empty cell below gets that cell (+11) listed in $06D0, count $065B
    LDA #$00                    ; CBB3
    STA $0615                   ; CBB5
    STA $068B                   ; CBB8
    STA $0625                   ; CBBB
    STA $065B                   ; CBBE
LCBC1:
    LDY $0615                   ; CBC1
    LDX $0625                   ; CBC4
    LDA $06E0,Y                 ; CBC7
    CMP #$00                    ; CBCA
    BEQ LCBF6                   ; CBCC
    CMP #$0B                    ; CBCE
    BEQ LCBF6                   ; CBD0
    CMP #$0A                    ; CBD2
    BEQ LCBF6                   ; CBD4
    CMP #$09                    ; CBD6
    BEQ LCBDD                   ; CBD8
    INC $068B                   ; CBDA
LCBDD:
    LDA $06EB,Y                 ; CBDD
    CMP #$00                    ; CBE0
    BNE LCBF6                   ; CBE2
    LDA $0615                   ; CBE4
    CLC                         ; CBE7
    ADC #$0B                    ; CBE8
    STA $06D0,X                 ; CBEA
    INC $0625                   ; CBED
    LDA $0625                   ; CBF0
    STA $065B                   ; CBF3
LCBF6:
    INC $0615                   ; CBF6
    LDA $0615                   ; CBF9
    CMP #$84                    ; CBFC
    BCS LCC03                   ; CBFE
    JMP LCBC1                   ; CC00
LCC03:
    RTS                         ; CC03
SaveUndoState:
; after a tile was picked up ($0634) and moved ($0635): $0638 = 1, score digits $0662-$0665 to $0685 and the board $06E0 (with the held tile back in cell $0636) to $0770
    LDA $0634                   ; CC04
    CMP #$01                    ; CC07
    BEQ LCC0E                   ; CC09
    JMP LCC5E                   ; CC0B
LCC0E:
    LDA $0635                   ; CC0E
    CMP #$01                    ; CC11
    BEQ LCC18                   ; CC13
    JMP LCC5E                   ; CC15
LCC18:
    LDA #$01                    ; CC18
    STA $0638                   ; CC1A
    LDA #$00                    ; CC1D
    STA $0634                   ; CC1F
    STA $0635                   ; CC22
    LDA #$00                    ; CC25
    STA $0615                   ; CC27
LCC2A:
    LDY $0615                   ; CC2A
    LDA $0662,Y                 ; CC2D
    STA $0685,Y                 ; CC30
    INC $0615                   ; CC33
    LDA $0615                   ; CC36
    CMP #$04                    ; CC39
    BCC LCC2A                   ; CC3B
    LDA #$00                    ; CC3D
    STA $0615                   ; CC3F
LCC42:
    LDY $0615                   ; CC42
    LDA $06E0,Y                 ; CC45
    STA $0770,Y                 ; CC48
    INC $0615                   ; CC4B
    LDA $0615                   ; CC4E
    CMP #$85                    ; CC51
    BCC LCC42                   ; CC53
    LDY $0636                   ; CC55
    LDA $0637                   ; CC58
    STA $0770,Y                 ; CC5B
LCC5E:
    RTS                         ; CC5E
UndoLastMove:
; with a saved state ($0638), nothing moving, B held and A not: score digits back from $0685, and each cell that differs from the copy at $0770 is restored and redrawn (QueueBlockPair, EndFrame every 3 cells)
    LDA $0638                   ; CC5F
    CMP #$00                    ; CC62
    BNE LCC69                   ; CC64
    JMP LCD6C                   ; CC66
LCC69:
    LDA $063E                   ; CC69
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
    LDA $063C                   ; CC7F
    CMP #$00                    ; CC82
    BEQ LCC89                   ; CC84
    JMP LCD6C                   ; CC86
LCC89:
    LDA $063D                   ; CC89
    CMP #$00                    ; CC8C
    BEQ LCC93                   ; CC8E
    JMP LCD6C                   ; CC90
LCC93:
    LDA $0659                   ; CC93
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
    STA $0615                   ; CCA8
LCCAB:
    LDY $0615                   ; CCAB
    LDA $0685,Y                 ; CCAE
    STA $0662,Y                 ; CCB1
    INC $0615                   ; CCB4
    LDA $0615                   ; CCB7
    CMP #$04                    ; CCBA
    BCC LCCAB                   ; CCBC
    LDA #$00                    ; CCBE
    STA $0615                   ; CCC0
    STA $0625                   ; CCC3
LCCC6:
    LDY $0615                   ; CCC6
    LDA $06E0,Y                 ; CCC9
    CMP $0770,Y                 ; CCCC
    BNE LCCDE                   ; CCCF
    INC $0615                   ; CCD1
    LDA $0615                   ; CCD4
    CMP #$84                    ; CCD7
    BCC LCCC6                   ; CCD9
    JMP LCD6C                   ; CCDB
LCCDE:
    INC $0625                   ; CCDE
    LDA $0770,Y                 ; CCE1
    STA $06E0,Y                 ; CCE4
    LDY $0615                   ; CCE7
    LDA $0770,Y                 ; CCEA
    CMP #$00                    ; CCED
    BNE LCD2C                   ; CCEF
    LDX $0615                   ; CCF1
    LDA LD409,X                 ; CCF4
    STA $0649                   ; CCF7
    LDA LD48D,X                 ; CCFA
    STA $0650                   ; CCFD
    LDA LD409,X                 ; CD00
    STA $0651                   ; CD03
    LDA LD48D,X                 ; CD06
    STA $0652                   ; CD09
    LDA #$02                    ; CD0C
    STA $0653                   ; CD0E
    STA $0654                   ; CD11
    JSR QueueBlockPair          ; CD14
    LDA $0625                   ; CD17
    CMP #$03                    ; CD1A
    BCC LCD26                   ; CD1C
    LDA #$00                    ; CD1E
    STA $0625                   ; CD20
    JSR EndFrame                ; CD23
LCD26:
    INC $0615                   ; CD26
    JMP LCCC6                   ; CD29
LCD2C:
    LDY $0615                   ; CD2C
    LDX $0770,Y                 ; CD2F
    LDY $0615                   ; CD32
    LDA LD573,X                 ; CD35
    STA $0649                   ; CD38
    LDA #$04                    ; CD3B
    STA $0650                   ; CD3D
    LDA LD409,Y                 ; CD40
    STA $0651                   ; CD43
    LDA LD48D,Y                 ; CD46
    STA $0652                   ; CD49
    LDA #$02                    ; CD4C
    STA $0653                   ; CD4E
    STA $0654                   ; CD51
    JSR QueueBlockPair          ; CD54
    LDA $0625                   ; CD57
    CMP #$03                    ; CD5A
    BCC LCD66                   ; CD5C
    LDA #$00                    ; CD5E
    STA $0625                   ; CD60
    JSR EndFrame                ; CD63
LCD66:
    INC $0615                   ; CD66
    JMP LCCC6                   ; CD69
LCD6C:
    RTS                         ; CD6C
AnimateMatchedTiles:
; while $0659 is non-zero: sound $15, steps sprite $065C $1F-$21 every 8 frames over the listed cells, then RemoveMatchedTiles
    LDA $0659                   ; CD6D
    CMP #$00                    ; CD70
    BEQ LCDDB                   ; CD72
    LDA #$15                    ; CD74
    STA $05CD                   ; CD76
    DEC $0602                   ; CD79
    LDA $0602                   ; CD7C
    BNE LCD9D                   ; CD7F
    LDA #$08                    ; CD81
    STA $0602                   ; CD83
    INC $065C                   ; CD86
    LDA $065C                   ; CD89
    CMP #$22                    ; CD8C
    BNE LCD9D                   ; CD8E
    LDA #$1F                    ; CD90
    STA $065C                   ; CD92
    JSR RemoveMatchedTiles      ; CD95
    LDA #$00                    ; CD98
    STA $0659                   ; CD9A
LCD9D:
    LDA #$00                    ; CD9D
    STA $0660                   ; CD9F
LCDA2:
    LDY $0660                   ; CDA2
    LDA $06B0,Y                 ; CDA5
    STA $0628                   ; CDA8
    JSR BoardCellToPixel        ; CDAB
    LDA $063A                   ; CDAE
    STA $065D                   ; CDB1
    LDA $063B                   ; CDB4
    STA $065E                   ; CDB7
    LDA #$0C                    ; CDBA
    STA Addr8000Bank            ; CDBC
    JSR MapRom8000              ; CDBE
    LDA $065C                   ; CDC1
    LDX $065D                   ; CDC4
    LDY $065E                   ; CDC7
    JSR DrawSpriteAt            ; CDCA
    JSR DrawStatusNumbers       ; CDCD
    INC $0660                   ; CDD0
    LDA $0660                   ; CDD3
    CMP $0659                   ; CDD6
    BCC LCDA2                   ; CDD9
LCDDB:
    RTS                         ; CDDB
ClearBoardTiles:
; empties every cell holding 1-9 and redraws it from the stage screen, 3 cells per frame
    LDA #$00                    ; CDDC
    STA $0615                   ; CDDE
    STA $0625                   ; CDE1
LCDE4:
    LDY $0615                   ; CDE4
    LDA $06E0,Y                 ; CDE7
    CMP #$00                    ; CDEA
    BNE LCDF1                   ; CDEC
    JMP LCE38                   ; CDEE
LCDF1:
    LDA $06E0,Y                 ; CDF1
    CMP #$0A                    ; CDF4
    BCC LCDFB                   ; CDF6
    JMP LCE38                   ; CDF8
LCDFB:
    INC $0625                   ; CDFB
    LDY $0615                   ; CDFE
    LDA #$00                    ; CE01
    STA $06E0,Y                 ; CE03
    LDA LD409,Y                 ; CE06
    STA $0649                   ; CE09
    LDA LD48D,Y                 ; CE0C
    STA $0650                   ; CE0F
    LDA LD409,Y                 ; CE12
    STA $0651                   ; CE15
    LDA LD48D,Y                 ; CE18
    STA $0652                   ; CE1B
    LDA #$02                    ; CE1E
    STA $0653                   ; CE20
    STA $0654                   ; CE23
    JSR QueueBlockPair          ; CE26
    LDA $0625                   ; CE29
    CMP #$03                    ; CE2C
    BCC LCE38                   ; CE2E
    LDA #$00                    ; CE30
    STA $0625                   ; CE32
    JSR EndFrame                ; CE35
LCE38:
    INC $0615                   ; CE38
    LDA $0615                   ; CE3B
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
    LDA $068A                   ; CE48
    ASL A                       ; CE4B
    TAY                         ; CE4C
    LDA LD5D1,Y                 ; CE4D
    STA $04                     ; CE50
    LDA LD5D1+1,Y               ; CE52
    STA $05                     ; CE55
    PLA                         ; CE57
    TAY                         ; CE58
    LDA ($04),Y                 ; CE59
    STA $06E0,Y                 ; CE5B
    INY                         ; CE5E
    TYA                         ; CE5F
    CMP #$84                    ; CE60
    BCC LCE46                   ; CE62
    LDA #$00                    ; CE64
    STA $0615                   ; CE66
    STA $0625                   ; CE69
LCE6C:
    LDY $0615                   ; CE6C
    LDA $06E0,Y                 ; CE6F
    CMP #$00                    ; CE72
    BNE LCE79                   ; CE74
    JMP LCEBD                   ; CE76
LCE79:
    LDA $06E0,Y                 ; CE79
    CMP #$0A                    ; CE7C
    BCC LCE83                   ; CE7E
    JMP LCEBD                   ; CE80
LCE83:
    INC $0625                   ; CE83
    LDY $0615                   ; CE86
    LDX $06E0,Y                 ; CE89
    LDA LD573,X                 ; CE8C
    STA $0649                   ; CE8F
    LDA #$04                    ; CE92
    STA $0650                   ; CE94
    LDA LD409,Y                 ; CE97
    STA $0651                   ; CE9A
    LDA LD48D,Y                 ; CE9D
    STA $0652                   ; CEA0
    LDA #$02                    ; CEA3
    STA $0653                   ; CEA5
    STA $0654                   ; CEA8
    JSR QueueBlockPair          ; CEAB
    LDA $0625                   ; CEAE
    CMP #$03                    ; CEB1
    BCC LCEBD                   ; CEB3
    LDA #$00                    ; CEB5
    STA $0625                   ; CEB7
    JSR EndFrame                ; CEBA
LCEBD:
    INC $0615                   ; CEBD
    LDA $0615                   ; CEC0
    CMP #$84                    ; CEC3
    BCC LCE6C                   ; CEC5
    RTS                         ; CEC7
    .incbin "baserom.bin", $19CEC8, $0541   ; 0% read by CPU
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
    .byte $00,$00,$02,$04,$06,$08,$0A,$0C,$0E,$10,$12,$14
LD57F:
    .byte $00,$22,$23,$24,$23,$22,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00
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
    .byte $0B,$0B,$0B,$0B,$00,$00,$00,$00,$0B,$0B,$0B,$00,$00,$00,$00,$00
    .byte $00,$00,$0B,$0B,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$0B,$00,$00
    .byte $00,$0B,$00,$00,$00,$00,$00,$0B,$0B,$00,$0B,$00,$0B,$0B,$00,$00
    .byte $00,$00,$0B,$00,$06,$00,$00,$00,$0B,$00,$00,$00,$00,$0B,$00,$00
    .byte $0B,$00,$00,$0B,$00,$00,$00,$00,$0B,$00,$05,$00,$00,$00,$04,$00
    .byte $00,$0B,$0B,$0B,$00,$00,$0B,$00,$00,$03,$0B,$0B,$0B,$06,$00,$00
    .byte $00,$00,$00,$00,$06,$08,$0B,$0B,$01,$0B,$00,$00,$00,$00,$00,$03
    .byte $06,$0B,$0B,$04,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$07,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
