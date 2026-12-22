; Smart Monkey -- bank $0EE, file $1DC000-$1DDFFF, CPU $C000-$DFFF
; code 6145 bytes, CPU data 356, graphics 0, untouched 2405
.segment "BANK_0EE"

    .byte $0E
LC001:
    .addr LC005                 ; C001
    .addr LC091                 ; C003
LC005:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LC011                 ; C00F
LC011:
    .byte $0E,$00,$08,$00,$18,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $21,$00,$16,$00,$28,$00,$37,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $19,$00,$29,$00,$0A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$06,$00,$0E,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC091:
    .byte $00,$12,$10,$0F,$00,$FF,$08,$00,$02,$00
    .addr LC09D                 ; C09B
LC09D:
    .byte $0E,$00,$08,$00,$29,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $2C,$00,$16,$00,$3D,$00,$37,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $1D,$00,$17,$00,$18,$00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$13,$00
LC101:
    .byte $19
LC102:
    .byte $00,$06,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC11D:
    .byte $FA
LC11E:
    .byte $1A,$3A,$5A,$7A,$9A,$BA,$DA,$FA,$1A,$3A,$5A,$7A,$9A
LC12B:
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02
RunGame:
; frame routine called by ProMain: maps bank 1 at $A000, three lives $0628, clears both scores, PlayTurnPlayer1, PlayTurnPlayer2, repeats
    LDA #$FE                    ; C139
    STA SndRequest              ; C13B
    LDA #$01                    ; C13E
    STA AddrA000Bank            ; C140
    JSR MapRomA000              ; C142
    JSR SetSprites8x16          ; C145
    LDA #$FE                    ; C148
    STA SndRequest              ; C14A
    LDA TitleCursorY            ; C14D
    CMP #$C0                    ; C150
    BNE LC159                   ; C152
    LDA #$03                    ; C154
    STA P2Lives                 ; C156
LC159:
    LDA #$03                    ; C159
    STA P1Lives                 ; C15B
    LDA #$00                    ; C15E
    STA P1ScoreOnes             ; C160
    STA P2ScoreOnes             ; C163
    STA P1ScoreTens             ; C166
    STA P2ScoreTens             ; C169
    STA P1ScoreHundreds         ; C16C
    STA P2ScoreHundreds         ; C16F
    STA P1ScoreThousands        ; C172
    STA P2ScoreThousands        ; C175
    LDA #$00                    ; C178
    STA P1Level                 ; C17A
    STA P2Level                 ; C17D
LC180:
    JSR PlayTurnPlayer1         ; C180
    JSR PlayTurnPlayer2         ; C183
    LDA P1Lives                 ; C186
    CLC                         ; C189
    ADC P2Lives                 ; C18A
    BEQ LC192                   ; C18D
    JMP LC180                   ; C18F
LC192:
    JMP RunGame                 ; C192
; data region $1DC195-$1DC195 (unused): bank 0EE $C195: a lone RTS after the JMP RunGame at $C192; no branch or call reaches it
    .byte $60
PlayTurnPlayer1:
; copies player 1's lives and score digits to the working copies, then runs the level routine for level $062A (ten-entry table)
    LDA P1Lives                 ; C196
    BNE LC19E                   ; C199
    JMP LC23C                   ; C19B
LC19E:
    STA Lives                   ; C19E
    LDA P1Level                 ; C1A1
    CMP #$0A                    ; C1A4
    BNE LC1AB                   ; C1A6
    JMP LC234                   ; C1A8
LC1AB:
    LDA P1ScoreOnes             ; C1AB
    STA ScoreDigits+3           ; C1AE
    LDA P1ScoreTens             ; C1B1
    STA ScoreDigits+2           ; C1B4
    LDA P1ScoreHundreds         ; C1B7
    STA ScoreDigits+1           ; C1BA
    LDA P1ScoreThousands        ; C1BD
    STA ScoreDigits             ; C1C0
    LDA #$01                    ; C1C3
    STA PlayerNumber            ; C1C5
    LDA #$00                    ; C1C8
    STA TurnOver                ; C1CA
    LDA P1Level                 ; C1CD
    JSR JumpTableA              ; C1D0
    .word PlayLevel0            ; C1D3
    .word PlayLevel1            ; C1D5
    .word PlayLevel2            ; C1D7
    .word PlayLevel3            ; C1D9
    .word PlayLevel4            ; C1DB
    .word PlayLevel5            ; C1DD
    .word PlayLevel6            ; C1DF
    .word PlayLevel7            ; C1E1
    .word PlayLevel8            ; C1E3
    .word PlayLevel9            ; C1E5
FinishTurnPlayer1:
; end of every level routine for player 1: lives back to $0628; with no foxes left ($07AA) level $062A + 1 and PlayTurnPlayer1 again, else the score digits saved to $0620-$0626
    LDA Lives                   ; C1E7
    STA P1Lives                 ; C1EA
    LDA FoxesLeft               ; C1ED
    BNE LC210                   ; C1F0
    INC P1Level                 ; C1F2
    LDA ScoreDigits+3           ; C1F5
    STA P1ScoreOnes             ; C1F8
    LDA ScoreDigits+2           ; C1FB
    STA P1ScoreTens             ; C1FE
    LDA ScoreDigits+1           ; C201
    STA P1ScoreHundreds         ; C204
    LDA ScoreDigits             ; C207
    STA P1ScoreThousands        ; C20A
    JMP PlayTurnPlayer1         ; C20D
LC210:
    LDA Lives                   ; C210
    STA P1Lives                 ; C213
    LDA ScoreDigits+3           ; C216
    STA P1ScoreOnes             ; C219
LC21C:
    LDA ScoreDigits+2           ; C21C
    STA P1ScoreTens             ; C21F
    LDA ScoreDigits+1           ; C222
    STA P1ScoreHundreds         ; C225
    LDA ScoreDigits             ; C228
    STA P1ScoreThousands        ; C22B
    JSR ShowGameOverScreen      ; C22E
    JMP LC23C                   ; C231
LC234:
    JSR ShowVictoryScreen       ; C234
    LDA #$00                    ; C237
    STA P1Lives                 ; C239
LC23C:
    RTS                         ; C23C
PlayTurnPlayer2:
; the same for player 2 ($0629 lives, level $062B); does nothing while $0629 is 0
    LDA P2Lives                 ; C23D
    BNE LC245                   ; C240
    JMP LC2C8                   ; C242
LC245:
    STA Lives                   ; C245
    LDA P2Level                 ; C248
    CMP #$0A                    ; C24B
    BEQ LC2C0                   ; C24D
    LDA P2ScoreOnes             ; C24F
    STA ScoreDigits+3           ; C252
    LDA P2ScoreTens             ; C255
    STA ScoreDigits+2           ; C258
    LDA P2ScoreHundreds         ; C25B
    STA ScoreDigits+1           ; C25E
    LDA P2ScoreThousands        ; C261
    STA ScoreDigits             ; C264
    LDA #$02                    ; C267
    STA PlayerNumber            ; C269
    LDA #$00                    ; C26C
    STA TurnOver                ; C26E
    LDA P2Level                 ; C271
    JSR JumpTableA              ; C274
    .word PlayLevel0            ; C277
    .word PlayLevel1            ; C279
    .word PlayLevel2            ; C27B
    .word PlayLevel3            ; C27D
    .word PlayLevel4            ; C27F
    .word PlayLevel5            ; C281
    .word PlayLevel6            ; C283
    .word PlayLevel7            ; C285
    .word PlayLevel8            ; C287
    .word PlayLevel9            ; C289
FinishTurnPlayer2:
; the same for player 2 ($0629, level $062B, score $0621-$0627)
    LDA Lives                   ; C28B
    STA P2Lives                 ; C28E
    LDA FoxesLeft               ; C291
    BNE LC29C                   ; C294
    INC P2Level                 ; C296
    JMP PlayTurnPlayer2         ; C299
LC29C:
    LDA Lives                   ; C29C
    STA P2Lives                 ; C29F
    LDA ScoreDigits+3           ; C2A2
    STA P2ScoreOnes             ; C2A5
    LDA ScoreDigits+2           ; C2A8
    STA P2ScoreTens             ; C2AB
    LDA ScoreDigits+1           ; C2AE
    STA P2ScoreHundreds         ; C2B1
    LDA ScoreDigits             ; C2B4
    STA P2ScoreThousands        ; C2B7
    JSR ShowGameOverScreen      ; C2BA
    JMP LC2C8                   ; C2BD
LC2C0:
    JSR ShowVictoryScreen       ; C2C0
    LDA #$00                    ; C2C3
    STA P2Lives                 ; C2C5
LC2C8:
    RTS                         ; C2C8
; data region $1DC2C9-$1DC2C9 (unused): bank 0EE $C2C9: first byte (LDA opcode) of the routine at $C2C9 (LDA #$55 / STA $0702 / LDA #$B0 / STA $0703 / LDA #$22 / STA $0706 / LDA #$00 / STA $060D / STA $0631), which sets the title cursor (X $55, Y $B0, sprite $22 into $0702/$0703/$0706), clears $060D/$0631 and runs on into the code at $C2E0; nothing reaches it: it follows the RTS at $C2C8, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0E0-0EF gives $C2C9; the read flag in the log is only the discarded read after the RTS at $C2C8; the bytes after it are noted at $C2CA
    .byte $A9
; data region $1DC2CA-$1DC2DF (unused): bank 0EE $C2CA-$C2DF: the rest of a routine at $C2C9 (its first byte is marked read only by the dummy read after the RTS at $C2C8): title cursor X $55, Y $B0 and sprite $22 into $0702/$0703/$0706, $060D = $0631 = 0, then it runs into the decoded code at $C2E0; no JSR/JMP operand, word or immediate pair gives $C2C9, so the title cursor sprite stays 0
    .byte $55,$8D,$02,$07,$A9,$B0,$8D,$03,$07,$A9,$22,$8D,$06,$07,$A9,$00
    .byte $8D,$0D,$06,$8D,$31,$06
    LDA #$00                    ; C2E0
    STA StageStartScrollY       ; C2E2
    LDA #$00                    ; C2E4
    STA StageStartScrollX       ; C2E6
    LDA #$01                    ; C2E8
    JSR LoadStageNumber         ; C2EA
    LDA #$00                    ; C2ED
    STA Addr8000Bank            ; C2EF
    JSR MapRom8000              ; C2F1
    LDA #$00                    ; C2F4
    STA $00                     ; C2F6
    LDA #$00                    ; C2F8
    STA $01                     ; C2FA
    LDA #$0C                    ; C2FC
    STA SprChrSetup             ; C2FE
    JSR SetSpriteChrBanks       ; C300
    LDA #$A1                    ; C303
    STA $04                     ; C305
    LDA #$8B                    ; C307
    STA $05                     ; C309
    JSR LoadPaletteBlocks       ; C30B
    JSR ScreenOn                ; C30E
LC311:
    JSR JmpClrACTFun            ; C311
    JSR RedrawBlock0346Once     ; C314
    LDA TitleChosen             ; C317
    BNE LC375                   ; C31A
    LDA #$00                    ; C31C
    STA Addr8000Bank            ; C31E
    JSR MapRom8000              ; C320
    LDA TitleCursorSprite       ; C323
    LDX TitleCursorX            ; C326
    LDY TitleCursorY            ; C329
    JSR DrawSpriteAt            ; C32C
    JSR JmpReadPadsTwice        ; C32F
    LDA PadHeld                 ; C332
    AND #$04                    ; C334
    BEQ LC349                   ; C336
    LDA TitleCursorY            ; C338
    CMP #$C0                    ; C33B
    BEQ LC349                   ; C33D
    LDA #$15                    ; C33F
    STA SndRequest              ; C341
    LDA #$C0                    ; C344
    STA TitleCursorY            ; C346
LC349:
    LDA PadHeld                 ; C349
    AND #$08                    ; C34B
    BEQ LC360                   ; C34D
    LDA TitleCursorY            ; C34F
    CMP #$B0                    ; C352
    BEQ LC360                   ; C354
    LDA #$B0                    ; C356
    STA TitleCursorY            ; C358
    LDA #$15                    ; C35B
    STA SndRequest              ; C35D
LC360:
    LDA PadPressed              ; C360
    AND #$80                    ; C362
    BEQ LC397                   ; C364
    LDA #$1D                    ; C366
    STA SndRequest              ; C368
    LDA #$01                    ; C36B
    STA TitleChosen             ; C36D
    LDA #$A0                    ; C370
    STA TitleBlinkTimer         ; C372
LC375:
    DEC TitleBlinkTimer         ; C375
    LDA TitleBlinkTimer         ; C378
    BEQ LC39D                   ; C37B
    AND #$10                    ; C37D
    BEQ LC384                   ; C37F
    JMP LC397                   ; C381
LC384:
    LDA #$00                    ; C384
    STA Addr8000Bank            ; C386
    JSR MapRom8000              ; C388
    LDA TitleCursorSprite       ; C38B
    LDX TitleCursorX            ; C38E
    LDY TitleCursorY            ; C391
    JSR DrawSpriteAt            ; C394
LC397:
    JSR EndFrame                ; C397
    JMP LC311                   ; C39A
LC39D:
    LDA #$10                    ; C39D
    STA SndRequest              ; C39F
    JSR ScreenOff               ; C3A2
    RTS                         ; C3A5
InitLevelState:
; ResetFoxSlots, monkey at X $D8 Y $40, clears shots, throws and counters, foxes' throw timers and speeds
    JSR ResetFoxSlots           ; C3A6
    LDA #$D8                    ; C3A9
    STA PlayerX                 ; C3AB
    LDA #$40                    ; C3AE
    STA PlayerY                 ; C3B0
    LDA #$01                    ; C3B3
    STA PlayerVisible           ; C3B5
    LDA #$07                    ; C3B8
    STA RopeHolderFrame         ; C3BA
    LDA #$0A                    ; C3BD
    STA RopeHolderTimer         ; C3BF
    LDA #$0A                    ; C3C2
    STA RopeHolderTimer2        ; C3C4
    LDA #$00                    ; C3C7
    STA Shot1Active             ; C3C9
    STA Shot2Active             ; C3CC
    STA RopeMoving              ; C3CF
    STA PlayerHit               ; C3D2
    LDA #$01                    ; C3D5
    STA PlayerSprite            ; C3D7
    LDA #$90                    ; C3DA
    STA Shot1Y                  ; C3DC
    STA Shot2Y                  ; C3DF
    LDA #$01                    ; C3E2
    STA PlayerInputOn           ; C3E4
    LDA #$2D                    ; C3E7
    STA ComboSprite             ; C3E9
    STA ComboSprite+1           ; C3EC
    STA ComboSprite+2           ; C3EF
    STA ComboSprite+3           ; C3F2
    LDA #$00                    ; C3F5
    STA ComboTimer              ; C3F7
    STA ComboTimer+1            ; C3FA
    STA ComboTimer+2            ; C3FD
    STA ComboTimer+3            ; C400
    STA ItemDropped             ; C403
    STA ItemCarried             ; C406
    STA LadderFoxCount          ; C409
    STA ComboHitCount           ; C40C
    STA FoxesDontPush           ; C40F
    LDA #$40                    ; C412
    STA ItemBlinkTimer          ; C414
    LDA #$01                    ; C417
    STA ItemWaiting             ; C419
    LDA #$FF                    ; C41C
    STA ItemWaitTimer           ; C41E
    LDA #$05                    ; C421
    STA FoxLeavingSlot          ; C423
    LDA #$60                    ; C426
    STA FoxLeaveTimer           ; C428
    LDA #$19                    ; C42B
    STA SplashSprite            ; C42D
    STA SplashSprite+1          ; C430
    STA SplashSprite+2          ; C433
    STA SplashSprite+3          ; C436
    LDA #$FE                    ; C439
    STA ThrowSpeedY             ; C43B
    STA ThrowSpeedY+1           ; C43E
    STA ThrowSpeedY+2           ; C441
    STA ThrowSpeedY+3           ; C444
    LDA #$02                    ; C447
    STA ThrowGravityTimer       ; C449
    STA ThrowGravityTimer+1     ; C44C
    STA ThrowGravityTimer+2     ; C44F
    STA ThrowGravityTimer+3     ; C452
    LDA #$00                    ; C455
    STA ItemFallSpeed           ; C457
    STA RockFallSpeed           ; C45A
    STA WalkerTurnTableB        ; C45D
    LDA #$25                    ; C460
    STA ItemSpeedTimer          ; C462
    STA FoxCountShown           ; C465
    LDA #$10                    ; C468
    STA RockSpeedTimer          ; C46A
    RTS                         ; C46D
ResetFoxSlots:
; the four fox slots: X $10, sprite $14, walking, timers 8 and 2, all other flags clear
    LDA #$14                    ; C46E
    STA FoxSprite               ; C470
    STA FoxSprite+1             ; C473
    STA FoxSprite+2             ; C476
    STA FoxSprite+3             ; C479
    LDA #$10                    ; C47C
    STA FoxX                    ; C47E
    STA FoxX+1                  ; C481
    STA FoxX+2                  ; C484
    STA FoxX+3                  ; C487
    LDA #$02                    ; C48A
    STA FoxStepTimer            ; C48C
    STA FoxStepTimer+1          ; C48F
    STA FoxStepTimer+2          ; C492
    STA FoxStepTimer+3          ; C495
    LDA #$08                    ; C498
    STA FoxAnimTimer            ; C49A
    STA FoxAnimTimer+1          ; C49D
    STA FoxAnimTimer+2          ; C4A0
    STA FoxAnimTimer+3          ; C4A3
    LDA #$01                    ; C4A6
    STA FoxWalking              ; C4A8
    STA FoxWalking+1            ; C4AB
    STA FoxWalking+2            ; C4AE
    STA FoxWalking+3            ; C4B1
    STA FoxActive               ; C4B4
    STA FoxActive+1             ; C4B7
    STA FoxActive+2             ; C4BA
    STA FoxActive+3             ; C4BD
    LDA #$00                    ; C4C0
    STA FoxLanded               ; C4C2
    STA FoxLanded+1             ; C4C5
    STA FoxLanded+2             ; C4C8
    STA FoxLanded+3             ; C4CB
    STA FoxClimbing             ; C4CE
    STA FoxClimbing+1           ; C4D1
    STA FoxClimbing+2           ; C4D4
    STA FoxClimbing+3           ; C4D7
    STA FoxHit                  ; C4DA
    STA FoxHit+1                ; C4DD
    STA FoxHit+2                ; C4E0
    STA FoxHit+3                ; C4E3
    STA FoxPushTimer            ; C4E6
    STA FoxPushTimer+1          ; C4E9
    STA FoxPushTimer+2          ; C4EC
    STA FoxPushTimer+3          ; C4EF
    STA FoxOnTopBranch          ; C4F2
    STA FoxOnTopBranch+1        ; C4F5
    STA FoxOnTopBranch+2        ; C4F8
    STA FoxOnTopBranch+3        ; C4FB
    RTS                         ; C4FE
LoadPlayfield:
; loads stage 0, sprite CHR banks and palette, ScreenOn
    LDA #$00                    ; C4FF
    STA StageStartScrollY       ; C501
    LDA #$00                    ; C503
    STA StageStartScrollX       ; C505
    LDA #$00                    ; C507
    JSR LoadStageNumber         ; C509
    LDA #$00                    ; C50C
    STA Addr8000Bank            ; C50E
    JSR MapRom8000              ; C510
    LDA #$00                    ; C513
    STA $00                     ; C515
    LDA #$00                    ; C517
    STA $01                     ; C519
    LDA #$0C                    ; C51B
    STA SprChrSetup             ; C51D
    JSR SetSpriteChrBanks       ; C51F
    LDA #<B0E0_8BA1             ; C522
    STA $04                     ; C524
    LDA #>B0E0_8BA1             ; C526
    STA $05                     ; C528
    JSR LoadPaletteBlocks       ; C52A
    JSR ScreenOn                ; C52D
    RTS                         ; C530
PlayLevel0:
; table entry 0: InitLevelState, InitTopBranchFoxes, LoadPlayfield, then the per-frame loop until no foxes or lives are left
    JSR InitLevelState          ; C531
    JSR InitTopBranchFoxes      ; C534
    JSR LoadPlayfield           ; C537
LC53A:
    LDA FoxesLeft               ; C53A
    BEQ LC588                   ; C53D
    LDA Lives                   ; C53F
    BEQ LC588                   ; C542
    LDA TurnOver                ; C544
    BNE LC588                   ; C547
    JSR JmpClrACTFun            ; C549
    JSR DrawPlayerNumber        ; C54C
    JSR DrawPlayer              ; C54F
    JSR DrawRopeHolders         ; C552
    JSR UpdateFoxes             ; C555
    JSR UpdateComboPoints       ; C558
    JSR DrawLadderFox1          ; C55B
    JSR DrawLadderFox2          ; C55E
    JSR DrawLadderFox3          ; C561
    JSR DrawLadderFox4          ; C564
    JSR ReadPlayerInput         ; C567
    JSR MoveShots               ; C56A
    JSR UpdateItem              ; C56D
    JSR DrawLives               ; C570
    JSR RestoreRopeTile         ; C573
    JSR DrawFoxCount            ; C576
    JSR UpdateFoxThrows         ; C579
    JSR DrawScore               ; C57C
    JSR CheckExtraLifeScores    ; C57F
    JSR EndFrame                ; C582
    JMP LC53A                   ; C585
LC588:
    JSR ScreenOff               ; C588
    LDA PlayerNumber            ; C58B
    CMP #$01                    ; C58E
    BEQ LC595                   ; C590
    JMP FinishTurnPlayer2       ; C592
LC595:
    JMP FinishTurnPlayer1       ; C595
InitTopBranchFoxes:
; fox start Y $1A (top branch), ladder timers, foxes left $07AA = 36, $060B = 1
    LDA #$1A                    ; C598
    STA FoxY                    ; C59A
    STA FoxY+1                  ; C59D
    STA FoxY+2                  ; C5A0
    STA FoxY+3                  ; C5A3
    LDA #$FF                    ; C5A6
    STA LadderFox1Hidden        ; C5A8
    STA LadderFox2Hidden        ; C5AB
    STA LadderFox3Hidden        ; C5AE
    STA LadderFox4Hidden        ; C5B1
    LDA #$1C                    ; C5B4
    STA LadderFox1Frame         ; C5B6
    STA LadderFox2Frame         ; C5B9
    STA LadderFox3Frame         ; C5BC
    STA LadderFox4Frame         ; C5BF
    LDA #$20                    ; C5C2
    STA LadderFox1AnimTimer     ; C5C4
    STA LadderFox2AnimTimer     ; C5C7
    STA LadderFox3AnimTimer     ; C5CA
    STA LadderFox4AnimTimer     ; C5CD
    LDA #$24                    ; C5D0
    STA FoxesLeft               ; C5D2
    LDA #$01                    ; C5D5
    STA FoxStartsTop            ; C5D7
    RTS                         ; C5DA
PlayLevel1:
; table entry 1, with InitLevel1
    JSR InitLevelState          ; C5DB
    JSR InitLevel1              ; C5DE
    JSR LoadPlayfield           ; C5E1
LC5E4:
    LDA FoxesLeft               ; C5E4
    BEQ LC635                   ; C5E7
    LDA Lives                   ; C5E9
    BEQ LC635                   ; C5EC
    LDA TurnOver                ; C5EE
    BNE LC635                   ; C5F1
    JSR JmpClrACTFun            ; C5F3
    JSR DrawPlayerNumber        ; C5F6
    JSR DrawPlayer              ; C5F9
    JSR DrawRopeHolders         ; C5FC
    JSR UpdateFoxesBottomBranch ; C5FF
    JSR UpdateComboPoints       ; C602
    JSR UpdateFallingRock       ; C605
    JSR UpdateItem              ; C608
    JSR UpdateRisingObject      ; C60B
    JSR DrawShotHitPoints       ; C60E
    JSR UpdateRisingObjectB     ; C611
    JSR CheckShotsHitObjects    ; C614
    JSR ReadPlayerInput         ; C617
    JSR MoveShots               ; C61A
    JSR RestoreRopeTile         ; C61D
    JSR DrawLives               ; C620
    JSR UpdateFoxThrows         ; C623
    JSR DrawFoxCount            ; C626
    JSR DrawScore               ; C629
    JSR CheckExtraLifeScores    ; C62C
    JSR EndFrame                ; C62F
    JMP LC5E4                   ; C632
LC635:
    JSR ScreenOff               ; C635
    LDA PlayerNumber            ; C638
    CMP #$01                    ; C63B
    BEQ LC642                   ; C63D
    JMP FinishTurnPlayer2       ; C63F
LC642:
    JMP FinishTurnPlayer1       ; C642
InitLevel1:
; fox start Y $C2 (bottom branch), extra objects at $074F-$0754 and $0781-$0787, foxes left 40; also used by level 4
    LDA #$C2                    ; C645
    STA FoxY                    ; C647
    STA FoxY+1                  ; C64A
    STA FoxY+2                  ; C64D
    STA FoxY+3                  ; C650
    LDA #$30                    ; C653
    STA RisingObjDelay          ; C655
    LDA #$50                    ; C658
    STA RisingObjX              ; C65A
    LDA #$C0                    ; C65D
    STA RisingObjY              ; C65F
    LDA #$32                    ; C662
    STA RisingObjSprite         ; C664
    LDA #$03                    ; C667
    STA RisingObjStepTimer      ; C669
    LDA #$10                    ; C66C
    STA RisingObjAnimTimer      ; C66E
    LDA #$01                    ; C671
    STA RisingObjBInit          ; C673
    LDA #$90                    ; C676
    STA RisingObjBX             ; C678
    LDA #$C0                    ; C67B
    STA RisingObjBY             ; C67D
    LDA #$34                    ; C680
    STA RisingObjBSprite        ; C682
    LDA #$03                    ; C685
    STA RisingObjBStepTimer     ; C687
    LDA #$10                    ; C68A
    STA RisingObjBAnimTimer     ; C68C
    LDA #$00                    ; C68F
    STA PlayerHit               ; C691
    LDA #$01                    ; C694
    STA PlayerSprite            ; C696
    LDA #$01                    ; C699
    STA PlayerInputOn           ; C69B
    STA ItemWaiting             ; C69E
    LDA #$1E                    ; C6A1
    STA RockFrame               ; C6A3
    LDA #$78                    ; C6A6
    STA RockX                   ; C6A8
    LDA #$1A                    ; C6AB
    STA RockY                   ; C6AD
    LDA #$00                    ; C6B0
    STA FoxStartsTop            ; C6B2
    LDA #$26                    ; C6B5
    STA RockInit0779            ; C6B7
    LDA #$10                    ; C6BA
    STA RockInit0787            ; C6BC
    LDA #$40                    ; C6BF
    STA ItemBlinkTimer          ; C6C1
    LDA #$28                    ; C6C4
    STA FoxesLeft               ; C6C6
    LDA #$04                    ; C6C9
    STA RisingObjStepDelay      ; C6CB
    RTS                         ; C6CE
PlayLevel2:
; table entry 2, with InitLevel2
    JSR InitLevelState          ; C6CF
    JSR InitLevel2              ; C6D2
    JSR LoadPlayfield           ; C6D5
LC6D8:
    LDA Lives                   ; C6D8
    BEQ LC717                   ; C6DB
    LDA FoxesLeft               ; C6DD
    BEQ LC717                   ; C6E0
    LDA TurnOver                ; C6E2
    BNE LC717                   ; C6E5
    JSR JmpClrACTFun            ; C6E7
    JSR DrawPlayerNumber        ; C6EA
    JSR DrawPlayer              ; C6ED
    JSR DrawRopeHolders         ; C6F0
    JSR UpdateFoxesBottomBranch ; C6F3
    JSR UpdateComboPoints       ; C6F6
    JSR UpdateItem              ; C6F9
    JSR ReadPlayerInput         ; C6FC
    JSR MoveShots               ; C6FF
    JSR RestoreRopeTile         ; C702
    JSR DrawLives               ; C705
    JSR DrawFoxCount            ; C708
    JSR DrawScore               ; C70B
    JSR CheckExtraLifeScores    ; C70E
    JSR EndFrame                ; C711
    JMP LC6D8                   ; C714
LC717:
    JSR ScreenOff               ; C717
    LDA PlayerNumber            ; C71A
    CMP #$01                    ; C71D
    BEQ LC724                   ; C71F
    JMP FinishTurnPlayer2       ; C721
LC724:
    JMP FinishTurnPlayer1       ; C724
InitLevel2:
; like InitLevel1 with foxes left 40 and $07F0 = 1
    LDA #$C2                    ; C727
    STA FoxY                    ; C729
    STA FoxY+1                  ; C72C
    STA FoxY+2                  ; C72F
    STA FoxY+3                  ; C732
    LDA #$30                    ; C735
    STA RisingObjDelay          ; C737
    LDA #$50                    ; C73A
    STA RisingObjX              ; C73C
    LDA #$C0                    ; C73F
    STA RisingObjY              ; C741
    LDA #$32                    ; C744
    STA RisingObjSprite         ; C746
    LDA #$03                    ; C749
    STA RisingObjStepTimer      ; C74B
    LDA #$10                    ; C74E
    STA RisingObjAnimTimer      ; C750
    LDA #$01                    ; C753
    STA RisingObjBInit          ; C755
    LDA #$90                    ; C758
    STA RisingObjBX             ; C75A
    LDA #$C0                    ; C75D
    STA RisingObjBY             ; C75F
    LDA #$34                    ; C762
    STA RisingObjBSprite        ; C764
    LDA #$03                    ; C767
    STA RisingObjBStepTimer     ; C769
    LDA #$10                    ; C76C
    STA RisingObjBAnimTimer     ; C76E
    LDA #$00                    ; C771
    STA PlayerHit               ; C773
    LDA #$01                    ; C776
    STA PlayerSprite            ; C778
    LDA #$01                    ; C77B
    STA PlayerInputOn           ; C77D
    LDA #$00                    ; C780
    STA ComboTimer              ; C782
    STA ComboTimer+1            ; C785
    STA ComboTimer+2            ; C788
    STA ComboTimer+3            ; C78B
    LDA #$40                    ; C78E
    STA ItemBlinkTimer          ; C790
    LDA #$01                    ; C793
    STA ItemWaiting             ; C795
    LDA #$28                    ; C798
    STA FoxesLeft               ; C79A
    LDA #$01                    ; C79D
    STA FoxesDontPush           ; C79F
    RTS                         ; C7A2
PlayLevel3:
; table entry 3, with InitTopBranchFoxes and InitLevel3
    JSR InitLevelState          ; C7A3
    JSR InitTopBranchFoxes      ; C7A6
    JSR InitLevel3              ; C7A9
    LDA #$2C                    ; C7AC
    STA FoxesLeft               ; C7AE
    JSR LoadPlayfield           ; C7B1
LC7B4:
    LDA Lives                   ; C7B4
    BEQ LC80B                   ; C7B7
    LDA FoxesLeft               ; C7B9
    BEQ LC80B                   ; C7BC
    LDA TurnOver                ; C7BE
    BNE LC80B                   ; C7C1
    JSR JmpClrACTFun            ; C7C3
    JSR DrawPlayerNumber        ; C7C6
    JSR DrawPlayer              ; C7C9
    JSR DrawRopeHolders         ; C7CC
    JSR UpdateFoxes             ; C7CF
    JSR UpdateComboPoints       ; C7D2
    JSR DrawLadderFox1          ; C7D5
    JSR DrawLadderFox2          ; C7D8
    JSR DrawLadderFox3          ; C7DB
    JSR DrawLadderFox4          ; C7DE
    JSR ReadPlayerInput         ; C7E1
    JSR MoveShots               ; C7E4
    JSR UpdateItem              ; C7E7
    JSR UpdateTopBranchWalker   ; C7EA
    JSR UpdateFallingApples     ; C7ED
    JSR RestoreRopeTile         ; C7F0
    JSR CheckShotsHitApples     ; C7F3
    JSR DrawFoxCount            ; C7F6
    JSR DrawScore               ; C7F9
    JSR DrawLives               ; C7FC
    JSR UpdateFoxThrows         ; C7FF
    JSR CheckExtraLifeScores    ; C802
    JSR EndFrame                ; C805
    JMP LC7B4                   ; C808
LC80B:
    JSR ScreenOff               ; C80B
    LDA PlayerNumber            ; C80E
    CMP #$01                    ; C811
    BEQ LC818                   ; C813
    JMP FinishTurnPlayer2       ; C815
LC818:
    JMP FinishTurnPlayer1       ; C818
PlayLevel4:
; table entry 4, with InitLevel1
    JSR InitLevelState          ; C81B
    JSR InitLevel1              ; C81E
    LDA #$30                    ; C821
    STA FoxesLeft               ; C823
    JSR LoadPlayfield           ; C826
LC829:
    LDA FoxesLeft               ; C829
    BEQ LC87A                   ; C82C
    LDA Lives                   ; C82E
    BEQ LC87A                   ; C831
    LDA TurnOver                ; C833
    BNE LC87A                   ; C836
    JSR JmpClrACTFun            ; C838
    JSR DrawPlayerNumber        ; C83B
    JSR DrawPlayer              ; C83E
    JSR DrawRopeHolders         ; C841
    JSR UpdateFoxesBottomBranch ; C844
    JSR UpdateComboPoints       ; C847
    JSR UpdateFallingRock       ; C84A
    JSR UpdateItem              ; C84D
    JSR UpdateRisingObject      ; C850
    JSR DrawShotHitPoints       ; C853
    JSR UpdateRisingObjectB     ; C856
    JSR CheckShotsHitObjects    ; C859
    JSR ReadPlayerInput         ; C85C
    JSR MoveShots               ; C85F
    JSR RestoreRopeTile         ; C862
    JSR DrawLives               ; C865
    JSR UpdateFoxThrows         ; C868
    JSR DrawFoxCount            ; C86B
    JSR DrawScore               ; C86E
    JSR CheckExtraLifeScores    ; C871
    JSR EndFrame                ; C874
    JMP LC829                   ; C877
LC87A:
    JSR ScreenOff               ; C87A
    LDA PlayerNumber            ; C87D
    CMP #$01                    ; C880
    BEQ LC887                   ; C882
    JMP FinishTurnPlayer2       ; C884
LC887:
    JMP FinishTurnPlayer1       ; C887
PlayLevel5:
; table entry 5, with InitLevel3
    JSR InitLevelState          ; C88A
    JSR InitLevel3              ; C88D
    LDA #$20                    ; C890
    STA ApplesLeft              ; C892
    JSR LoadPlayfield           ; C895
LC898:
    LDA Lives                   ; C898
    BEQ LC8E0                   ; C89B
    LDA ApplesLeft              ; C89D
    STA FoxesLeft               ; C8A0
    LDA FoxesLeft               ; C8A3
    BEQ LC8E0                   ; C8A6
    LDA TurnOver                ; C8A8
    BNE LC8E0                   ; C8AB
    JSR JmpClrACTFun            ; C8AD
    JSR DrawPlayerNumber        ; C8B0
    JSR DrawPlayer              ; C8B3
    JSR DrawRopeHolders         ; C8B6
    JSR ReadPlayerInput         ; C8B9
    JSR MoveShots               ; C8BC
    JSR DrawLives               ; C8BF
    JSR UpdateTopBranchWalker   ; C8C2
    JSR UpdateFallingApples     ; C8C5
    JSR RestoreRopeTile         ; C8C8
    JSR CheckShotsHitApples     ; C8CB
    JSR UpdateComboPoints       ; C8CE
    JSR DrawFoxCount            ; C8D1
    JSR DrawScore               ; C8D4
    JSR CheckExtraLifeScores    ; C8D7
    JSR EndFrame                ; C8DA
    JMP LC898                   ; C8DD
LC8E0:
    JSR ScreenOff               ; C8E0
    LDA PlayerNumber            ; C8E3
    CMP #$01                    ; C8E6
    BEQ LC8ED                   ; C8E8
    JMP FinishTurnPlayer2       ; C8EA
LC8ED:
    JMP FinishTurnPlayer1       ; C8ED
InitLevel3:
; objects at $078C-$0798 and $07C6-$07C9, foxes left 16; also used by levels 5, 6 and 8
    LDA #$51                    ; C8F0
    STA WalkerSprite            ; C8F2
    LDA #$10                    ; C8F5
    STA WalkerX                 ; C8F7
    LDA #$1A                    ; C8FA
    STA WalkerY                 ; C8FC
    LDA #$02                    ; C8FF
    STA WalkerStepTimer         ; C901
    LDA #$08                    ; C904
    STA WalkerAnimTimer         ; C906
    LDA #$01                    ; C909
    STA WalkerGoingRight        ; C90B
    LDA #$00                    ; C90E
    STA WalkerGoingLeft         ; C910
    STA WalkerTurnCount         ; C913
    STA AppleActive             ; C916
    STA AppleActive+1           ; C919
    STA AppleActive+2           ; C91C
    STA AppleActive+3           ; C91F
    LDA #$03                    ; C922
    STA AppleStepTimer          ; C924
    STA AppleStepTimer+1        ; C927
    STA AppleStepTimer+2        ; C92A
    STA AppleStepTimer+3        ; C92D
    LDA #$00                    ; C930
    STA AppleSlot               ; C932
    LDA #$10                    ; C935
    STA FoxesLeft               ; C937
    LDA #$01                    ; C93A
    STA WalkerTurnTableB        ; C93C
    RTS                         ; C93F
PlayLevel6:
; table entry 6, with InitTopBranchFoxes and InitLevel3
    JSR InitLevelState          ; C940
    JSR InitTopBranchFoxes      ; C943
    JSR InitLevel3              ; C946
    LDA #$30                    ; C949
    STA FoxesLeft               ; C94B
    JSR LoadPlayfield           ; C94E
LC951:
    LDA Lives                   ; C951
    BEQ LC9A8                   ; C954
    LDA FoxesLeft               ; C956
    BEQ LC9A8                   ; C959
    LDA TurnOver                ; C95B
    BNE LC9A8                   ; C95E
    JSR JmpClrACTFun            ; C960
    JSR DrawPlayerNumber        ; C963
    JSR DrawPlayer              ; C966
    JSR DrawRopeHolders         ; C969
    JSR UpdateFoxes             ; C96C
    JSR UpdateComboPoints       ; C96F
    JSR UpdateFoxThrows         ; C972
    JSR DrawLadderFox1          ; C975
    JSR DrawLadderFox2          ; C978
    JSR DrawLadderFox3          ; C97B
    JSR DrawLadderFox4          ; C97E
    JSR ReadPlayerInput         ; C981
    JSR MoveShots               ; C984
    JSR UpdateItem              ; C987
    JSR DrawLives               ; C98A
    JSR UpdateTopBranchWalker   ; C98D
    JSR UpdateFallingApples     ; C990
    JSR RestoreRopeTile         ; C993
    JSR CheckShotsHitApples     ; C996
    JSR DrawFoxCount            ; C999
    JSR DrawScore               ; C99C
    JSR CheckExtraLifeScores    ; C99F
    JSR EndFrame                ; C9A2
    JMP LC951                   ; C9A5
LC9A8:
    JSR ScreenOff               ; C9A8
    LDA PlayerNumber            ; C9AB
    CMP #$01                    ; C9AE
    BEQ LC9B5                   ; C9B0
    JMP FinishTurnPlayer2       ; C9B2
LC9B5:
    JMP FinishTurnPlayer1       ; C9B5
PlayLevel7:
; table entry 7, with InitLevel7
    JSR InitLevelState          ; C9B8
    JSR InitLevel7              ; C9BB
    LDA #$34                    ; C9BE
    STA FoxesLeft               ; C9C0
    JSR LoadPlayfield           ; C9C3
LC9C6:
    LDA FoxesLeft               ; C9C6
    BEQ LCA1A                   ; C9C9
    LDA Lives                   ; C9CB
    BEQ LCA1A                   ; C9CE
    LDA TurnOver                ; C9D0
    BNE LCA1A                   ; C9D3
    JSR JmpClrACTFun            ; C9D5
    JSR DrawPlayerNumber        ; C9D8
    JSR DrawPlayer              ; C9DB
    JSR DrawRopeHolders         ; C9DE
    JSR UpdateFoxesBottomBranch ; C9E1
    JSR UpdateComboPoints       ; C9E4
    JSR UpdateFallingRock       ; C9E7
    JSR UpdateItem              ; C9EA
    JSR UpdateRisingObject      ; C9ED
    JSR DrawShotHitPoints       ; C9F0
    JSR UpdateRisingObjectB     ; C9F3
    JSR UpdateRisingObjectC     ; C9F6
    JSR CheckShotsHitObjects    ; C9F9
    JSR ReadPlayerInput         ; C9FC
    JSR MoveShots               ; C9FF
    JSR RestoreRopeTile         ; CA02
    JSR DrawLives               ; CA05
    JSR UpdateFoxThrows         ; CA08
    JSR DrawFoxCount            ; CA0B
    JSR DrawScore               ; CA0E
    JSR CheckExtraLifeScores    ; CA11
    JSR EndFrame                ; CA14
    JMP LC9C6                   ; CA17
LCA1A:
    JSR ScreenOff               ; CA1A
    LDA PlayerNumber            ; CA1D
    CMP #$01                    ; CA20
    BEQ LCA27                   ; CA22
    JMP FinishTurnPlayer2       ; CA24
LCA27:
    JMP FinishTurnPlayer1       ; CA27
InitLevel7:
; like InitLevel1 with a second object at $07F7-$07FC, foxes left 52
    LDA #$C2                    ; CA2A
    STA FoxY                    ; CA2C
    STA FoxY+1                  ; CA2F
    STA FoxY+2                  ; CA32
    STA FoxY+3                  ; CA35
    LDA #$30                    ; CA38
    STA RisingObjDelay          ; CA3A
    LDA #$50                    ; CA3D
    STA RisingObjX              ; CA3F
    LDA #$C0                    ; CA42
    STA RisingObjY              ; CA44
    LDA #$32                    ; CA47
    STA RisingObjSprite         ; CA49
    LDA #$03                    ; CA4C
    STA RisingObjStepTimer      ; CA4E
    LDA #$10                    ; CA51
    STA RisingObjAnimTimer      ; CA53
    LDA #$10                    ; CA56
    STA RisingObjCDelay         ; CA58
    LDA #$90                    ; CA5B
    STA RisingObjBX             ; CA5D
    STA RisingObjCX             ; CA60
    LDA #$C0                    ; CA63
    STA RisingObjBY             ; CA65
    STA RisingObjCY             ; CA68
    LDA #$34                    ; CA6B
    STA RisingObjBSprite        ; CA6D
    STA RisingObjCSprite        ; CA70
    LDA #$03                    ; CA73
    STA RisingObjBStepTimer     ; CA75
    STA RisingObjCStepTimer     ; CA78
    LDA #$10                    ; CA7B
    STA RisingObjBAnimTimer     ; CA7D
    STA RisingObjCAnimTimer     ; CA80
    LDA #$00                    ; CA83
    STA PlayerHit               ; CA85
    STA FoxStartsTop            ; CA88
    LDA #$01                    ; CA8B
    STA PlayerSprite            ; CA8D
    LDA #$01                    ; CA90
    STA PlayerInputOn           ; CA92
    STA ItemWaiting             ; CA95
    LDA #$1E                    ; CA98
    STA RockFrame               ; CA9A
    LDA #$78                    ; CA9D
    STA RockX                   ; CA9F
    LDA #$1A                    ; CAA2
    STA RockY                   ; CAA4
    LDA #$00                    ; CAA7
    STA RockPushers             ; CAA9
    LDA #$26                    ; CAAC
    STA RockInit0779            ; CAAE
    LDA #$10                    ; CAB1
    STA RockInit0787            ; CAB3
    LDA #$40                    ; CAB6
    STA ItemBlinkTimer          ; CAB8
    LDA #$02                    ; CABB
    STA RisingObjStepDelay      ; CABD
    LDA #$34                    ; CAC0
    STA FoxesLeft               ; CAC2
    RTS                         ; CAC5
PlayLevel8:
; table entry 8, with InitTopBranchFoxes and InitLevel3; also runs UpdateFoxShot
    JSR InitLevelState          ; CAC6
    JSR InitTopBranchFoxes      ; CAC9
    JSR InitLevel3              ; CACC
    LDA #$00                    ; CACF
    STA FoxShotHitTimer         ; CAD1
    STA FoxShotActive           ; CAD4
    STA FoxShotX                ; CAD7
    STA FoxShotY                ; CADA
    LDA #$38                    ; CADD
    STA FoxesLeft               ; CADF
    JSR LoadPlayfield           ; CAE2
LCAE5:
    LDA Lives                   ; CAE5
    BEQ LCB3F                   ; CAE8
    LDA FoxesLeft               ; CAEA
    BEQ LCB3F                   ; CAED
    LDA TurnOver                ; CAEF
    BNE LCB3F                   ; CAF2
    JSR JmpClrACTFun            ; CAF4
    JSR DrawPlayerNumber        ; CAF7
    JSR DrawPlayer              ; CAFA
    JSR DrawRopeHolders         ; CAFD
    JSR UpdateFoxes             ; CB00
    JSR UpdateComboPoints       ; CB03
    JSR DrawLadderFox1          ; CB06
    JSR DrawLadderFox2          ; CB09
    JSR DrawLadderFox3          ; CB0C
    JSR DrawLadderFox4          ; CB0F
    JSR ReadPlayerInput         ; CB12
    JSR MoveShots               ; CB15
    JSR UpdateItem              ; CB18
    JSR DrawLives               ; CB1B
    JSR UpdateTopBranchWalker   ; CB1E
    JSR UpdateFallingApples     ; CB21
    JSR RestoreRopeTile         ; CB24
    JSR CheckShotsHitApples     ; CB27
    JSR UpdateFoxThrows         ; CB2A
    JSR DrawFoxCount            ; CB2D
    JSR DrawScore               ; CB30
    JSR UpdateFoxShot           ; CB33
    JSR CheckExtraLifeScores    ; CB36
    JSR EndFrame                ; CB39
    JMP LCAE5                   ; CB3C
LCB3F:
    JSR ScreenOff               ; CB3F
    LDA PlayerNumber            ; CB42
    CMP #$01                    ; CB45
    BEQ LCB4C                   ; CB47
    JMP FinishTurnPlayer2       ; CB49
LCB4C:
    JMP FinishTurnPlayer1       ; CB4C
PlayLevel9:
; table entry 9, with InitLevel9; also runs UpdateFoxShot
    JSR InitLevelState          ; CB4F
    JSR InitLevel9              ; CB52
    JSR LoadPlayfield           ; CB55
LCB58:
    LDA FoxesLeft               ; CB58
    BEQ LCBAF                   ; CB5B
    LDA Lives                   ; CB5D
    BEQ LCBAF                   ; CB60
    LDA TurnOver                ; CB62
    BNE LCBAF                   ; CB65
    JSR JmpClrACTFun            ; CB67
    JSR DrawPlayerNumber        ; CB6A
    JSR DrawPlayer              ; CB6D
    JSR DrawRopeHolders         ; CB70
    JSR UpdateFoxesBottomBranch ; CB73
    JSR UpdateComboPoints       ; CB76
    JSR UpdateFallingRock       ; CB79
    JSR UpdateItem              ; CB7C
    JSR UpdateRisingObject      ; CB7F
    JSR DrawShotHitPoints       ; CB82
    JSR UpdateRisingObjectB     ; CB85
    JSR UpdateRisingObjectC     ; CB88
    JSR CheckShotsHitObjects    ; CB8B
    JSR ReadPlayerInput         ; CB8E
    JSR MoveShots               ; CB91
    JSR RestoreRopeTile         ; CB94
    JSR DrawLives               ; CB97
    JSR UpdateFoxThrows         ; CB9A
    JSR DrawFoxCount            ; CB9D
    JSR DrawScore               ; CBA0
    JSR UpdateFoxShot           ; CBA3
    JSR CheckExtraLifeScores    ; CBA6
    JSR EndFrame                ; CBA9
    JMP LCB58                   ; CBAC
LCBAF:
    JSR ScreenOff               ; CBAF
    LDA PlayerNumber            ; CBB2
    CMP #$01                    ; CBB5
    BEQ LCBBC                   ; CBB7
    JMP FinishTurnPlayer2       ; CBB9
LCBBC:
    JMP FinishTurnPlayer1       ; CBBC
InitLevel9:
; like InitLevel7 with foxes left 64
    LDA #$C2                    ; CBBF
    STA FoxY                    ; CBC1
    STA FoxY+1                  ; CBC4
    STA FoxY+2                  ; CBC7
    STA FoxY+3                  ; CBCA
    LDA #$30                    ; CBCD
    STA RisingObjDelay          ; CBCF
    LDA #$50                    ; CBD2
    STA RisingObjX              ; CBD4
    LDA #$C0                    ; CBD7
    STA RisingObjY              ; CBD9
    LDA #$32                    ; CBDC
    STA RisingObjSprite         ; CBDE
    LDA #$03                    ; CBE1
    STA RisingObjStepTimer      ; CBE3
    LDA #$10                    ; CBE6
    STA RisingObjAnimTimer      ; CBE8
    LDA #$90                    ; CBEB
    STA RisingObjBX             ; CBED
    STA RisingObjCX             ; CBF0
    LDA #$C0                    ; CBF3
    STA RisingObjBY             ; CBF5
    STA RisingObjCY             ; CBF8
    LDA #$34                    ; CBFB
    STA RisingObjBSprite        ; CBFD
    STA RisingObjCSprite        ; CC00
    LDA #$03                    ; CC03
    STA RisingObjBStepTimer     ; CC05
    STA RisingObjCStepTimer     ; CC08
    LDA #$10                    ; CC0B
    STA RisingObjBAnimTimer     ; CC0D
    STA RisingObjCAnimTimer     ; CC10
    LDA #$00                    ; CC13
    STA PlayerHit               ; CC15
    LDA #$01                    ; CC18
    STA PlayerSprite            ; CC1A
    LDA #$01                    ; CC1D
    STA PlayerInputOn           ; CC1F
    STA ItemWaiting             ; CC22
    LDA #$1E                    ; CC25
    STA RockFrame               ; CC27
    LDA #$78                    ; CC2A
    STA RockX                   ; CC2C
    LDA #$1A                    ; CC2F
    STA RockY                   ; CC31
    LDA #$00                    ; CC34
    STA FoxStartsTop            ; CC36
    STA FoxShotHitTimer         ; CC39
    STA FoxShotActive           ; CC3C
    STA FoxShotX                ; CC3F
    STA FoxShotY                ; CC42
    LDA #$26                    ; CC45
    STA RockInit0779            ; CC47
    LDA #$10                    ; CC4A
    STA RockInit0787            ; CC4C
    LDA #$40                    ; CC4F
    STA ItemBlinkTimer          ; CC51
    LDA #$40                    ; CC54
    STA FoxesLeft               ; CC56
    LDA #$01                    ; CC59
    STA RisingObjStepDelay      ; CC5B
    LDA #$30                    ; CC5E
    STA RisingObjCDelay         ; CC60
    RTS                         ; CC63
DrawPlayer:
; sprite $070A at $0708/$0709 while $070D is set, then the routines at $A1E8, $A333 and UpdatePlayerFall
    LDA PlayerVisible           ; CC64
    BEQ LCC82                   ; CC67
    LDA #$00                    ; CC69
    STA Addr8000Bank            ; CC6B
    JSR MapRom8000              ; CC6D
    LDA PlayerSprite            ; CC70
    LDX PlayerX                 ; CC73
    LDY PlayerY                 ; CC76
    JSR DrawSpriteAt            ; CC79
    JSR CheckLadderFoxesCatchPlayer; CC7C
    JSR CheckRockHitsPlayer     ; CC7F
LCC82:
    JSR UpdatePlayerFall        ; CC82
    RTS                         ; CC85
DrawRopeHolders:
; two sprites at X $E5 and $FC, Y $20; their frame $070E steps 7-8 every 10 frames while the rope moves ($074C)
    LDA RopeMoving              ; CC86
    BNE LCCAE                   ; CC89
    LDA #$00                    ; CC8B
    STA Addr8000Bank            ; CC8D
    JSR MapRom8000              ; CC8F
    LDA #$07                    ; CC92
    LDX #$E5                    ; CC94
    LDY #$20                    ; CC96
    JSR DrawSpriteAt            ; CC98
    LDA #$00                    ; CC9B
    STA Addr8000Bank            ; CC9D
    JSR MapRom8000              ; CC9F
    LDA #$07                    ; CCA2
    LDX #$FC                    ; CCA4
    LDY #$20                    ; CCA6
    JSR DrawSpriteAt            ; CCA8
    JMP LCCF1                   ; CCAB
LCCAE:
    DEC RopeHolderTimer         ; CCAE
    LDA RopeHolderTimer         ; CCB1
    BNE LCCCA                   ; CCB4
    LDA #$0A                    ; CCB6
    STA RopeHolderTimer         ; CCB8
    INC RopeHolderFrame         ; CCBB
    LDA RopeHolderFrame         ; CCBE
    CMP #$09                    ; CCC1
    BCC LCCCA                   ; CCC3
    LDA #$07                    ; CCC5
    STA RopeHolderFrame         ; CCC7
LCCCA:
    LDA #$00                    ; CCCA
    STA Addr8000Bank            ; CCCC
    JSR MapRom8000              ; CCCE
    LDA RopeHolderFrame         ; CCD1
    LDX #$E5                    ; CCD4
    LDY #$20                    ; CCD6
    JSR DrawSpriteAt            ; CCD8
    LDA #$00                    ; CCDB
    STA Addr8000Bank            ; CCDD
    JSR MapRom8000              ; CCDF
    LDA RopeHolderFrame         ; CCE2
    LDX #$FC                    ; CCE5
    LDY #$20                    ; CCE7
    JSR DrawSpriteAt            ; CCE9
    LDA #$00                    ; CCEC
    STA RopeMoving              ; CCEE
LCCF1:
    RTS                         ; CCF1
ReadPlayerInput:
; while $07E3: Down/Up move the monkey Y $0709 by 2 ($3A-$A8; Down also queues a tile $DA), A = FireShot, Start = PauseGame
    LDA #$00                    ; CCF2
    STA ClimbedUp               ; CCF4
    LDA PlayerInputOn           ; CCF7
    BNE LCCFF                   ; CCFA
    JMP LCD7F                   ; CCFC
LCCFF:
    JSR JmpReadPadsTwice        ; CCFF
    LDA PadHeld                 ; CD02
    AND #$04                    ; CD04
    BEQ LCD4D                   ; CD06
    LDA PlayerY                 ; CD08
    CMP #$A8                    ; CD0B
    BCS LCD4D                   ; CD0D
    INC PlayerY                 ; CD0F
    INC PlayerY                 ; CD12
    LDA #$01                    ; CD15
    STA RopeMoving              ; CD17
    LDA PlayerY                 ; CD1A
    CMP #$41                    ; CD1D
    BMI LCD4D                   ; CD1F
    SEC                         ; CD21
    SBC #$40                    ; CD22
    LSR A                       ; CD24
    LSR A                       ; CD25
    LSR A                       ; CD26
    CMP #$0E                    ; CD27
    BPL LCD4D                   ; CD29
    TAX                         ; CD2B
    LDA LC12B,X                 ; CD2C
    STA BlockPpuOffset+1        ; CD2F
    LDA LC11D,X                 ; CD32
    STA BlockPpuOffset          ; CD35
    LDA #$DA                    ; CD38
    STA BlockSrcOffset          ; CD3A
    LDA #$00                    ; CD3D
    STA BlockSrcOffset+1        ; CD3F
    LDA #$01                    ; CD42
    STA BlockRows               ; CD44
    STA BlockCols               ; CD47
    JSR QueueScreenBlockVars    ; CD4A
LCD4D:
    LDA PadHeld                 ; CD4D
    AND #$08                    ; CD4F
    BEQ LCD68                   ; CD51
    LDA PlayerY                 ; CD53
    CMP #$3A                    ; CD56
    BCC LCD68                   ; CD58
    DEC PlayerY                 ; CD5A
    DEC PlayerY                 ; CD5D
    LDA #$01                    ; CD60
    STA RopeMoving              ; CD62
    STA ClimbedUp               ; CD65
LCD68:
    LDA PadPressed              ; CD68
    AND #$80                    ; CD6A
    BEQ LCD71                   ; CD6C
    JSR FireShot                ; CD6E
LCD71:
    LDA PadPressed              ; CD71
    AND #$10                    ; CD73
    BEQ LCD7F                   ; CD75
    LDA #$10                    ; CD77
    STA PauseBlinkTimer         ; CD79
    JSR PauseGame               ; CD7C
LCD7F:
    RTS                         ; CD7F
FireShot:
; starts the first free shot slot at the monkey's X, Y+4 (sound $16); with $07A7 set instead sets $07A8 (sound $19)
    LDA ItemCarried             ; CD80
    BEQ LCD97                   ; CD83
    LDA #$19                    ; CD85
    STA SndRequest              ; CD87
    LDA #$00                    ; CD8A
    STA ItemCarried             ; CD8C
    LDA #$01                    ; CD8F
    STA ItemDropped             ; CD91
    JMP LCDDE                   ; CD94
LCD97:
    LDA Shot1Active             ; CD97
    BNE LCDBC                   ; CD9A
    LDA #$16                    ; CD9C
    STA SndRequest              ; CD9E
    LDA #$00                    ; CDA1
    STA Shot1Falling            ; CDA3
    LDA PlayerX                 ; CDA6
    STA Shot1X                  ; CDA9
    LDA PlayerY                 ; CDAC
    ADC #$04                    ; CDAF
    STA Shot1Y                  ; CDB1
    LDA #$01                    ; CDB4
    STA Shot1Active             ; CDB6
    JMP LCDDE                   ; CDB9
LCDBC:
    LDA Shot2Active             ; CDBC
    BNE LCDDE                   ; CDBF
    LDA #$16                    ; CDC1
    STA SndRequest              ; CDC3
    LDA #$00                    ; CDC6
    STA Shot2Falling            ; CDC8
    LDA PlayerX                 ; CDCB
    STA Shot2X                  ; CDCE
    LDA PlayerY                 ; CDD1
    ADC #$04                    ; CDD4
    STA Shot2Y                  ; CDD6
    LDA #$01                    ; CDD9
    STA Shot2Active             ; CDDB
LCDDE:
    RTS                         ; CDDE
MoveShots:
; each active shot moves left 2 px (or falls 3 px once its falling flag is set), sprite 0; freed at X < 5 or Y >= $D0
    LDA Shot1Active             ; CDDF
    BEQ LCE2B                   ; CDE2
    LDA Shot1X                  ; CDE4
    CMP #$05                    ; CDE7
    BCS LCDF3                   ; CDE9
    LDA #$00                    ; CDEB
    STA Shot1Active             ; CDED
    JMP LCE2B                   ; CDF0
LCDF3:
    LDA #$00                    ; CDF3
    STA Addr8000Bank            ; CDF5
    JSR MapRom8000              ; CDF7
    LDA #$00                    ; CDFA
    LDX Shot1X                  ; CDFC
    LDY Shot1Y                  ; CDFF
    JSR DrawSpriteAt            ; CE02
    LDA Shot1Falling            ; CE05
    BEQ LCE25                   ; CE08
    INC Shot1Y                  ; CE0A
    INC Shot1Y                  ; CE0D
    INC Shot1Y                  ; CE10
    LDA Shot1Y                  ; CE13
    CMP #$D0                    ; CE16
    BCC LCE2B                   ; CE18
    LDA #$00                    ; CE1A
    STA Shot1Active             ; CE1C
    STA Shot1Falling            ; CE1F
    JMP LCE2B                   ; CE22
LCE25:
    DEC Shot1X                  ; CE25
    DEC Shot1X                  ; CE28
LCE2B:
    LDA Shot2Active             ; CE2B
    BEQ LCE77                   ; CE2E
    LDA Shot2X                  ; CE30
    CMP #$05                    ; CE33
    BCS LCE3F                   ; CE35
    LDA #$00                    ; CE37
    STA Shot2Active             ; CE39
    JMP LCE77                   ; CE3C
LCE3F:
    LDA #$00                    ; CE3F
    STA Addr8000Bank            ; CE41
    JSR MapRom8000              ; CE43
    LDA #$00                    ; CE46
    LDX Shot2X                  ; CE48
    LDY Shot2Y                  ; CE4B
    JSR DrawSpriteAt            ; CE4E
    LDA Shot2Falling            ; CE51
    BEQ LCE71                   ; CE54
    INC Shot2Y                  ; CE56
    INC Shot2Y                  ; CE59
    INC Shot2Y                  ; CE5C
    LDA Shot2Y                  ; CE5F
    CMP #$D0                    ; CE62
    BCC LCE77                   ; CE64
    LDA #$00                    ; CE66
    STA Shot2Active             ; CE68
    STA Shot2Falling            ; CE6B
    JMP LCE77                   ; CE6E
LCE71:
    DEC Shot2X                  ; CE71
    DEC Shot2X                  ; CE74
LCE77:
    RTS                         ; CE77
UpdateFoxes:
; for each of the four fox slots: WalkFox, DescendFox, the routines at $A001/$A074/$A157, WalkLandedFox, $A0E9, then UpdateHitFox
    LDX #$00                    ; CE78
LCE7A:
    LDA FoxActive,X             ; CE7A
    BEQ LCE94                   ; CE7D
    JSR WalkFox                 ; CE7F
    JSR DescendFox              ; CE82
    JSR CheckShot1HitsFox       ; CE85
    JSR CheckShot2HitsFox       ; CE88
    JSR CheckDroppedItemHitsFox ; CE8B
    JSR WalkLandedFox           ; CE8E
    JSR CheckShotsTouchFox      ; CE91
LCE94:
    JSR UpdateHitFox            ; CE94
    INX                         ; CE97
    TXA                         ; CE98
    CMP #$04                    ; CE99
    BNE LCE7A                   ; CE9B
    RTS                         ; CE9D
WalkFox:
; walking fox: X += 1 every 2 frames (one fox leaves at a time from X $10), sprite $14-$15; at the limit $AE49,X starts descending
    INC FoxFrameTick            ; CE9E
    LDA FoxFrameTick            ; CEA1
    AND #$03                    ; CEA4
    TAY                         ; CEA6
    LDA FoxX,X                  ; CEA7
    CMP B0E1_AE49,X             ; CEAA
    BCC LCEB9                   ; CEAD
    LDA #$01                    ; CEAF
    STA FoxClimbing,X           ; CEB1
    LDA #$00                    ; CEB4
    STA FoxWalking,X            ; CEB6
LCEB9:
    LDA FoxWalking,X            ; CEB9
    BNE LCEC1                   ; CEBC
    JMP WalkFoxExit             ; CEBE
LCEC1:
    LDA FoxX,X                  ; CEC1
    CMP #$10                    ; CEC4
    BNE LCEF4                   ; CEC6
    LDA FoxLeavingSlot          ; CEC8
    CMP #$05                    ; CECB
    BEQ LCEED                   ; CECD
    TXA                         ; CECF
    CMP FoxLeavingSlot          ; CED0
    BNE WalkFoxExit             ; CED3
    DEC FoxLeaveTimer           ; CED5
    LDA FoxLeaveTimer           ; CED8
    BNE WalkFoxExit             ; CEDB
    LDA #$60                    ; CEDD
    STA FoxLeaveTimer           ; CEDF
    LDA #$05                    ; CEE2
    STA FoxLeavingSlot          ; CEE4
    INC FoxX,X                  ; CEE7
    JMP LCEF4                   ; CEEA
LCEED:
    TXA                         ; CEED
    STA FoxLeavingSlot          ; CEEE
    JMP WalkFoxExit             ; CEF1
LCEF4:
    DEC FoxStepTimer,X          ; CEF4
    LDA FoxStepTimer,X          ; CEF7
    BNE LCF04                   ; CEFA
    LDA #$02                    ; CEFC
    STA FoxStepTimer,X          ; CEFE
    INC FoxX,X                  ; CF01
LCF04:
    DEC FoxAnimTimer,X          ; CF04
    LDA FoxAnimTimer,X          ; CF07
    BNE LCF20                   ; CF0A
    LDA #$08                    ; CF0C
    STA FoxAnimTimer,X          ; CF0E
    INC FoxSprite,X             ; CF11
    LDA FoxSprite,X             ; CF14
    CMP #$16                    ; CF17
    BCC LCF20                   ; CF19
    LDA #$14                    ; CF1B
    STA FoxSprite,X             ; CF1D
LCF20:
    LDA FoxX,X                  ; CF20
    STA DiffA                   ; CF23
    LDA FoxY,X                  ; CF25
    STA DiffB                   ; CF28
    TXA                         ; CF2A
    STA SavedSlot               ; CF2B
    LDA #$00                    ; CF2E
    STA Addr8000Bank            ; CF30
    JSR MapRom8000              ; CF32
    LDA FoxSprite,X             ; CF35
    LDX DiffA                   ; CF38
    LDY DiffB                   ; CF3A
    JSR DrawSpriteAt            ; CF3C
    LDA SavedSlot               ; CF3F
    TAX                         ; CF42
WalkFoxExit:
; the RTS that ends WalkFox; WalkFoxOnBottomBranch jumps to it to return
    RTS                         ; CF43
DescendFox:
; descending fox: Y += 1 every 2 frames; at $AE4D,X starts a throw (sets $07B1,X, sound $14); at Y $BC it has landed
    LDA FoxY,X                  ; CF44
    CMP #$BC                    ; CF47
    BCC LCF55                   ; CF49
    LDA #$01                    ; CF4B
    STA FoxLanded,X             ; CF4D
    LDA #$00                    ; CF50
    STA FoxClimbing,X           ; CF52
LCF55:
    LDA FoxClimbing,X           ; CF55
    BEQ LCFCA                   ; CF58
    DEC FoxStepTimer,X          ; CF5A
    LDA FoxStepTimer,X          ; CF5D
    BNE LCF88                   ; CF60
    LDA #$02                    ; CF62
    STA FoxStepTimer,X          ; CF64
    INC FoxY,X                  ; CF67
    LDA FoxY,X                  ; CF6A
    CMP B0E1_AE4D,X             ; CF6D
    BNE LCF88                   ; CF70
    LDA #$01                    ; CF72
    STA ThrowActive,X           ; CF74
    LDA FoxX,X                  ; CF77
    STA ThrowX,X                ; CF7A
    LDA FoxY,X                  ; CF7D
    STA ThrowY,X                ; CF80
    LDA #$14                    ; CF83
    STA SndRequest              ; CF85
LCF88:
    DEC FoxAnimTimer,X          ; CF88
    LDA FoxAnimTimer,X          ; CF8B
    BNE LCFA4                   ; CF8E
    LDA #$08                    ; CF90
    STA FoxAnimTimer,X          ; CF92
    INC FoxSprite,X             ; CF95
    LDA FoxSprite,X             ; CF98
    CMP #$0F                    ; CF9B
    BCC LCFA4                   ; CF9D
    LDA #$0C                    ; CF9F
    STA FoxSprite,X             ; CFA1
LCFA4:
    JSR SetFoxThrowFrame        ; CFA4
    LDA FoxX,X                  ; CFA7
    STA DiffA                   ; CFAA
    LDA FoxY,X                  ; CFAC
    STA DiffB                   ; CFAF
    TXA                         ; CFB1
    STA SavedSlot               ; CFB2
    LDA #$00                    ; CFB5
    STA Addr8000Bank            ; CFB7
    JSR MapRom8000              ; CFB9
    LDA FoxSprite,X             ; CFBC
    LDX DiffA                   ; CFBF
    LDY DiffB                   ; CFC1
    JSR DrawSpriteAt            ; CFC3
    LDA SavedSlot               ; CFC6
    TAX                         ; CFC9
LCFCA:
    LDA FoxLanded,X             ; CFCA
    BEQ LCFDF                   ; CFCD
    LDA FoxSprite,X             ; CFCF
    CMP #$14                    ; CFD2
    BEQ LCFDF                   ; CFD4
    CMP #$15                    ; CFD6
    BEQ LCFDF                   ; CFD8
    LDA #$14                    ; CFDA
    STA FoxSprite,X             ; CFDC
LCFDF:
    RTS                         ; CFDF
WalkLandedFox:
; landed fox: Y $C2, X += 1 every 2 frames; at X $E0 counts it in $0605 and sends it back to the start
    LDA FoxX,X                  ; CFE0
    CMP #$E0                    ; CFE3
    BCC LCFFE                   ; CFE5
    INC LadderFoxCount          ; CFE7
    LDA #$10                    ; CFEA
    STA FoxX,X                  ; CFEC
    LDA #$1A                    ; CFEF
    STA FoxY,X                  ; CFF1
    LDA #$00                    ; CFF4
    STA FoxLanded,X             ; CFF6
    LDA #$01                    ; CFF9
    STA FoxWalking,X            ; CFFB
LCFFE:
    LDA FoxLanded,X             ; CFFE
    BEQ LD057                   ; D001
    LDA #$C2                    ; D003
    STA FoxY,X                  ; D005
    DEC FoxStepTimer,X          ; D008
    LDA FoxStepTimer,X          ; D00B
    BNE LD018                   ; D00E
    LDA #$02                    ; D010
    STA FoxStepTimer,X          ; D012
    INC FoxX,X                  ; D015
LD018:
    DEC FoxAnimTimer,X          ; D018
    LDA FoxAnimTimer,X          ; D01B
    BNE LD034                   ; D01E
    LDA #$08                    ; D020
    STA FoxAnimTimer,X          ; D022
    INC FoxSprite,X             ; D025
    LDA FoxSprite,X             ; D028
    CMP #$16                    ; D02B
    BCC LD034                   ; D02D
    LDA #$14                    ; D02F
    STA FoxSprite,X             ; D031
LD034:
    LDA FoxX,X                  ; D034
    STA DiffA                   ; D037
    LDA FoxY,X                  ; D039
    STA DiffB                   ; D03C
    TXA                         ; D03E
    STA SavedSlot               ; D03F
    LDA #$00                    ; D042
    STA Addr8000Bank            ; D044
    JSR MapRom8000              ; D046
    LDA FoxSprite,X             ; D049
    LDX DiffA                   ; D04C
    LDY DiffB                   ; D04E
    JSR DrawSpriteAt            ; D050
    LDA SavedSlot               ; D053
    TAX                         ; D056
LD057:
    RTS                         ; D057
UpdateHitFox:
; hit fox: waits $073E, then falls 1 px a frame to Y $B4; then foxes left $07AA -= 1, the slot restarts, sound $18
    LDA FoxHit,X                ; D058
    BNE LD060                   ; D05B
    JMP UpdateHitFoxExit        ; D05D
LD060:
    LDA FoxHitWait,X            ; D060
    BEQ LD09A                   ; D063
    DEC FoxHitWait,X            ; D065
    LDA FoxHitWait,X            ; D068
    CMP #$10                    ; D06B
    BCS LD074                   ; D06D
    LDA #$12                    ; D06F
    STA FoxSprite,X             ; D071
LD074:
    LDA FoxX,X                  ; D074
    STA DiffA                   ; D077
    LDA FoxY,X                  ; D079
    STA DiffB                   ; D07C
    TXA                         ; D07E
    STA SavedSlot               ; D07F
    LDA #$00                    ; D082
    STA Addr8000Bank            ; D084
    JSR MapRom8000              ; D086
    LDA FoxSprite,X             ; D089
    LDX DiffA                   ; D08C
    LDY DiffB                   ; D08E
    JSR DrawSpriteAt            ; D090
    LDA SavedSlot               ; D093
    TAX                         ; D096
    JMP UpdateHitFoxExit        ; D097
LD09A:
    LDA #$13                    ; D09A
    STA FoxSprite,X             ; D09C
    LDA FoxX,X                  ; D09F
    STA DiffA                   ; D0A2
    LDA FoxY,X                  ; D0A4
    STA DiffB                   ; D0A7
    TXA                         ; D0A9
    STA SavedSlot               ; D0AA
    LDA #$00                    ; D0AD
    STA Addr8000Bank            ; D0AF
    JSR MapRom8000              ; D0B1
    LDA FoxSprite,X             ; D0B4
    LDX DiffA                   ; D0B7
    LDY DiffB                   ; D0B9
    JSR DrawSpriteAt            ; D0BB
    LDA SavedSlot               ; D0BE
    TAX                         ; D0C1
    INC FoxY,X                  ; D0C2
    LDA FoxY,X                  ; D0C5
    CMP #$B4                    ; D0C8
    BCC UpdateHitFoxExit        ; D0CA
    DEC FoxesLeft               ; D0CC
    LDA #$10                    ; D0CF
    STA FoxX,X                  ; D0D1
    LDA #$1A                    ; D0D4
    STA FoxY,X                  ; D0D6
    LDA #$14                    ; D0D9
    STA FoxSprite,X             ; D0DB
    LDA #$01                    ; D0DE
    STA FoxActive,X             ; D0E0
    LDA #$00                    ; D0E3
    STA FoxHit,X                ; D0E5
    LDA #$18                    ; D0E8
    STA SndRequest              ; D0EA
UpdateHitFoxExit:
; the RTS that ends UpdateHitFox; UpdateHitFoxBottomBranch jumps to it to return
    RTS                         ; D0ED
DrawLadderFox1:
; when $0605 >= 1: animated sprite at X $DF, Y $AD (frames $1C-$1D) after a $96-frame wait with sprite $16 at X $E8
    LDA LadderFoxCount          ; D0EE
    CMP #$01                    ; D0F1
    BCC LD14F                   ; D0F3
    LDA LadderFox1Hidden        ; D0F5
    BEQ LD115                   ; D0F8
    DEC LadderFox1Hidden        ; D0FA
    LDA #$96                    ; D0FD
    STA LadderFox1ActiveTime    ; D0FF
    LDA #$00                    ; D102
    STA Addr8000Bank            ; D104
    JSR MapRom8000              ; D106
    LDA #$16                    ; D109
    LDX #$E8                    ; D10B
    LDY #$AD                    ; D10D
    JSR DrawSpriteAt            ; D10F
    JMP LD14F                   ; D112
LD115:
    DEC LadderFox1AnimTimer     ; D115
    LDA LadderFox1AnimTimer     ; D118
    BNE LD131                   ; D11B
    LDA #$20                    ; D11D
    STA LadderFox1AnimTimer     ; D11F
    INC LadderFox1Frame         ; D122
    LDA LadderFox1Frame         ; D125
    CMP #$1E                    ; D128
    BCC LD131                   ; D12A
    LDA #$1C                    ; D12C
    STA LadderFox1Frame         ; D12E
LD131:
    LDA #$00                    ; D131
    STA Addr8000Bank            ; D133
    JSR MapRom8000              ; D135
    LDA LadderFox1Frame         ; D138
    LDX #$DF                    ; D13B
    LDY #$AD                    ; D13D
    JSR DrawSpriteAt            ; D13F
    DEC LadderFox1ActiveTime    ; D142
    LDA LadderFox1ActiveTime    ; D145
    BNE LD14F                   ; D148
    LDA #$FF                    ; D14A
    STA LadderFox1Hidden        ; D14C
LD14F:
    RTS                         ; D14F
DrawLadderFox2:
; the same when $0605 >= 2, at Y $8D
    LDA LadderFoxCount          ; D150
    CMP #$02                    ; D153
    BCC LD1B1                   ; D155
    LDA LadderFox2Hidden        ; D157
    BEQ LD177                   ; D15A
    DEC LadderFox2Hidden        ; D15C
    LDA #$96                    ; D15F
    STA LadderFox2ActiveTime    ; D161
    LDA #$00                    ; D164
    STA Addr8000Bank            ; D166
    JSR MapRom8000              ; D168
    LDA #$16                    ; D16B
    LDX #$E8                    ; D16D
    LDY #$8D                    ; D16F
    JSR DrawSpriteAt            ; D171
    JMP LD1B1                   ; D174
LD177:
    DEC LadderFox2AnimTimer     ; D177
    LDA LadderFox2AnimTimer     ; D17A
    BNE LD193                   ; D17D
    LDA #$20                    ; D17F
    STA LadderFox2AnimTimer     ; D181
    INC LadderFox2Frame         ; D184
    LDA LadderFox2Frame         ; D187
    CMP #$1E                    ; D18A
    BCC LD193                   ; D18C
    LDA #$1C                    ; D18E
    STA LadderFox2Frame         ; D190
LD193:
    LDA #$00                    ; D193
    STA Addr8000Bank            ; D195
    JSR MapRom8000              ; D197
    LDA LadderFox2Frame         ; D19A
    LDX #$DF                    ; D19D
    LDY #$8D                    ; D19F
    JSR DrawSpriteAt            ; D1A1
    DEC LadderFox2ActiveTime    ; D1A4
    LDA LadderFox2ActiveTime    ; D1A7
    BNE LD1B1                   ; D1AA
    LDA #$FF                    ; D1AC
    STA LadderFox2Hidden        ; D1AE
LD1B1:
    RTS                         ; D1B1
DrawLadderFox3:
; the same when $0605 >= 3, at Y $6D
    LDA LadderFoxCount          ; D1B2
    CMP #$03                    ; D1B5
    BCC LD213                   ; D1B7
    LDA LadderFox3Hidden        ; D1B9
    BEQ LD1D9                   ; D1BC
    DEC LadderFox3Hidden        ; D1BE
    LDA #$96                    ; D1C1
    STA LadderFox3ActiveTime    ; D1C3
    LDA #$00                    ; D1C6
    STA Addr8000Bank            ; D1C8
    JSR MapRom8000              ; D1CA
    LDA #$16                    ; D1CD
    LDX #$E8                    ; D1CF
    LDY #$6D                    ; D1D1
    JSR DrawSpriteAt            ; D1D3
    JMP LD213                   ; D1D6
LD1D9:
    DEC LadderFox3AnimTimer     ; D1D9
    LDA LadderFox3AnimTimer     ; D1DC
    BNE LD1F5                   ; D1DF
    LDA #$20                    ; D1E1
    STA LadderFox3AnimTimer     ; D1E3
    INC LadderFox3Frame         ; D1E6
    LDA LadderFox3Frame         ; D1E9
    CMP #$1E                    ; D1EC
    BCC LD1F5                   ; D1EE
    LDA #$1C                    ; D1F0
    STA LadderFox3Frame         ; D1F2
LD1F5:
    LDA #$00                    ; D1F5
    STA Addr8000Bank            ; D1F7
    JSR MapRom8000              ; D1F9
    LDA LadderFox3Frame         ; D1FC
    LDX #$DF                    ; D1FF
    LDY #$6D                    ; D201
    JSR DrawSpriteAt            ; D203
    DEC LadderFox3ActiveTime    ; D206
    LDA LadderFox3ActiveTime    ; D209
    BNE LD213                   ; D20C
    LDA #$FF                    ; D20E
    STA LadderFox3Hidden        ; D210
LD213:
    RTS                         ; D213
DrawLadderFox4:
; the same check for $0605 >= 4
    LDA LadderFoxCount          ; D214
    CMP #$04                    ; D217
    BCC LD275                   ; D219
    LDA LadderFox4Hidden        ; D21B
    BEQ LD23B                   ; D21E
    DEC LadderFox4Hidden        ; D220
    LDA #$96                    ; D223
    STA LadderFox4ActiveTime    ; D225
    LDA #$00                    ; D228
    STA Addr8000Bank            ; D22A
    JSR MapRom8000              ; D22C
    LDA #$16                    ; D22F
    LDX #$E8                    ; D231
    LDY #$4D                    ; D233
    JSR DrawSpriteAt            ; D235
    JMP LD275                   ; D238
LD23B:
    DEC LadderFox4AnimTimer     ; D23B
    LDA LadderFox4AnimTimer     ; D23E
    BNE LD257                   ; D241
    LDA #$20                    ; D243
    STA LadderFox4AnimTimer     ; D245
    INC LadderFox4Frame         ; D248
    LDA LadderFox4Frame         ; D24B
    CMP #$1E                    ; D24E
    BCC LD257                   ; D250
    LDA #$1C                    ; D252
    STA LadderFox4Frame         ; D254
LD257:
    LDA #$00                    ; D257
    STA Addr8000Bank            ; D259
    JSR MapRom8000              ; D25B
    LDA LadderFox4Frame         ; D25E
    LDX #$DF                    ; D261
    LDY #$4D                    ; D263
    JSR DrawSpriteAt            ; D265
    DEC LadderFox4ActiveTime    ; D268
    LDA LadderFox4ActiveTime    ; D26B
    BNE LD275                   ; D26E
    LDA #$FF                    ; D270
    STA LadderFox4Hidden        ; D272
LD275:
    RTS                         ; D275
DrawLives:
; digit $0755 at screen offset $0346 (QueueScreenBlockVars)
    LDA Lives                   ; D276
    STA BlockSrcOffset          ; D279
    LDA #$04                    ; D27C
    STA BlockSrcOffset+1        ; D27E
    LDA #$46                    ; D281
    STA BlockPpuOffset          ; D283
    LDA #$03                    ; D286
    STA BlockPpuOffset+1        ; D288
    LDA #$02                    ; D28B
    STA BlockRows               ; D28D
    LDA #$01                    ; D290
    STA BlockCols               ; D292
    JSR QueueScreenBlockVars    ; D295
    RTS                         ; D298
RestoreRopeTile:
; restores from the stage screen the tile at row ($A8 - Y)/8 of the rope (tables $AE55/$AE63)
    LDA PlayerY                 ; D299
    CMP #$A8                    ; D29C
    BCS LD2C7                   ; D29E
    LDA #$A8                    ; D2A0
    SEC                         ; D2A2
    SBC PlayerY                 ; D2A3
    LSR A                       ; D2A6
    LSR A                       ; D2A7
    LSR A                       ; D2A8
    TAX                         ; D2A9
    LDA #$01                    ; D2AA
    STA BlockCols               ; D2AC
    STA BlockRows               ; D2AF
    LDA B0E1_AE55,X             ; D2B2
    STA BlockSrcOffset          ; D2B5
    STA BlockPpuOffset          ; D2B8
    LDA B0E1_AE63,X             ; D2BB
    STA BlockSrcOffset+1        ; D2BE
    STA BlockPpuOffset+1        ; D2C1
    JSR QueueScreenBlockVars    ; D2C4
LD2C7:
    RTS                         ; D2C7
DrawFoxCount:
; SplitFoxCount, and if it changed queues the two digits at screen offsets $0359/$035A
    JSR SplitFoxCount           ; D2C8
    LDA FoxCountOnes            ; D2CB
    CMP FoxCountShown           ; D2CE
    BEQ LD31A                   ; D2D1
    STA FoxCountShown           ; D2D3
    LDA FoxCountOnes            ; D2D6
    STA BlockSrcOffset          ; D2D9
    LDA #$04                    ; D2DC
    STA BlockSrcOffset+1        ; D2DE
    LDA #$5A                    ; D2E1
    STA BlockPpuOffset          ; D2E3
    LDA #$03                    ; D2E6
    STA BlockPpuOffset+1        ; D2E8
    LDA #$02                    ; D2EB
    STA BlockRows               ; D2ED
    LDA #$01                    ; D2F0
    STA BlockCols               ; D2F2
    JSR QueueScreenBlockVars    ; D2F5
    LDA FoxCountTens            ; D2F8
    STA BlockSrcOffset          ; D2FB
    LDA #$04                    ; D2FE
    STA BlockSrcOffset+1        ; D300
    LDA #$59                    ; D303
    STA BlockPpuOffset          ; D305
    LDA #$03                    ; D308
    STA BlockPpuOffset+1        ; D30A
    LDA #$02                    ; D30D
    STA BlockRows               ; D30F
    LDA #$01                    ; D312
    STA BlockCols               ; D314
    JSR QueueScreenBlockVars    ; D317
LD31A:
    RTS                         ; D31A
SplitFoxCount:
; foxes left $07AA -> tens $07AC, units $07AB
    LDA #$00                    ; D31B
    STA FoxCountOnes            ; D31D
    STA FoxCountTens            ; D320
    LDA FoxesLeft               ; D323
    STA WorkB4                  ; D326
LD328:
    LDA WorkB4                  ; D328
    CMP #$0A                    ; D32A
    BCS LD334                   ; D32C
    STA FoxCountOnes            ; D32E
    JMP LD341                   ; D331
LD334:
    LDA WorkB4                  ; D334
    SEC                         ; D336
    SBC #$0A                    ; D337
    STA WorkB4                  ; D339
    INC FoxCountTens            ; D33B
    JMP LD328                   ; D33E
LD341:
    RTS                         ; D341
CheckShotsHitRisingObject:
; object $074F/$0750 within 4 px X / 8 px Y of shot 1 (AbsDiffBA): shot 1 ends, points display $07AE = $20 at the object, score digit $07D7 + 2, object back to $50/$C0, sound $13; the shot 2 test is never reached (BCS at $D37C with carry always set)
    LDA RisingObjX              ; D342
    STA DiffA                   ; D345
    LDA Shot1X                  ; D347
    STA DiffB                   ; D34A
    JSR AbsDiffBA               ; D34C
    LDA DiffResult              ; D34F
    CMP #$04                    ; D352
    BCS LD372                   ; D354
    LDA RisingObjY              ; D356
    STA DiffA                   ; D359
    LDA Shot1Y                  ; D35B
    STA DiffB                   ; D35E
    JSR AbsDiffBA               ; D360
    LDA DiffResult              ; D363
    CMP #$08                    ; D366
    BCS LD372                   ; D368
    LDA #$00                    ; D36A
    STA Shot1Active             ; D36C
    JMP LD39F                   ; D36F
LD372:
    LDA RisingObjX              ; D372
    STA DiffA                   ; D375
    LDA Shot2X                  ; D377
    STA DiffB                   ; D37A
    BCS LD3C5                   ; D37C
    JSR AbsDiffBA               ; D37E
    LDA DiffResult              ; D381
    CMP #$04                    ; D384
    LDA RisingObjY              ; D386
    STA DiffA                   ; D389
    LDA Shot2Y                  ; D38B
    STA DiffB                   ; D38E
    JSR AbsDiffBA               ; D390
    LDA DiffResult              ; D393
    CMP #$08                    ; D396
    BCS LD3C5                   ; D398
    LDA #$00                    ; D39A
    STA Shot2Active             ; D39C
LD39F:
    LDA #$20                    ; D39F
    STA ShotPointsTimer         ; D3A1
    INC ScoreDigits+3           ; D3A4
    INC ScoreDigits+3           ; D3A7
    LDA RisingObjX              ; D3AA
    STA ShotPointsX             ; D3AD
    LDA RisingObjY              ; D3B0
    STA ShotPointsY             ; D3B3
    LDA #$50                    ; D3B6
    STA RisingObjX              ; D3B8
    LDA #$C0                    ; D3BB
    STA RisingObjY              ; D3BD
    LDA #$13                    ; D3C0
    STA SndRequest              ; D3C2
LD3C5:
    RTS                         ; D3C5
CheckShotsHitObjects:
; each shot against the objects at $0781/$0782 and $07F7/$07F8 (AbsDiffBA); a hit sets the shot's falling flag (sound $1E)
    LDA RisingObjBX             ; D3C6
    STA DiffA                   ; D3C9
    LDA Shot1X                  ; D3CB
    STA DiffB                   ; D3CE
    JSR AbsDiffBA               ; D3D0
    LDA DiffResult              ; D3D3
    CMP #$05                    ; D3D6
    BCS LD3F6                   ; D3D8
    LDA RisingObjBY             ; D3DA
    STA DiffA                   ; D3DD
    LDA Shot1Y                  ; D3DF
    STA DiffB                   ; D3E2
    JSR AbsDiffBA               ; D3E4
    LDA DiffResult              ; D3E7
    CMP #$08                    ; D3EA
    BCS LD3F6                   ; D3EC
    LDA #$01                    ; D3EE
    STA Shot1Falling            ; D3F0
    JMP LD48D                   ; D3F3
LD3F6:
    LDA RisingObjBX             ; D3F6
    STA DiffA                   ; D3F9
    LDA Shot2X                  ; D3FB
    STA DiffB                   ; D3FE
    JSR AbsDiffBA               ; D400
    LDA DiffResult              ; D403
    CMP #$04                    ; D406
    BCS LD42B                   ; D408
    LDA RisingObjBY             ; D40A
    STA DiffA                   ; D40D
    LDA Shot2Y                  ; D40F
    STA DiffB                   ; D412
    JSR AbsDiffBA               ; D414
    LDA DiffResult              ; D417
    CMP #$08                    ; D41A
    BCS LD42B                   ; D41C
    LDA #$01                    ; D41E
    STA Shot2Falling            ; D420
    LDA #$1E                    ; D423
; data region $1DD425-$1DD42A (code): code that decoded code at $D423 (bank 0EE) branches, falls or calls into; not decoded by disasm.py
    STA SndRequest              ; D425
    JMP LD48D                   ; D428
LD42B:
    LDA RisingObjCX             ; D42B
    STA DiffA                   ; D42E
    LDA Shot1X                  ; D430
    STA DiffB                   ; D433
    JSR AbsDiffBA               ; D435
    LDA DiffResult              ; D438
    CMP #$05                    ; D43B
    BCS LD45B                   ; D43D
    LDA RisingObjCY             ; D43F
    STA DiffA                   ; D442
    LDA Shot1Y                  ; D444
    STA DiffB                   ; D447
    JSR AbsDiffBA               ; D449
    LDA DiffResult              ; D44C
    CMP #$08                    ; D44F
    BCS LD45B                   ; D451
    LDA #$01                    ; D453
    STA Shot1Falling            ; D455
    JMP LD48D                   ; D458
LD45B:
    LDA RisingObjCX             ; D45B
    STA DiffA                   ; D45E
    LDA Shot2X                  ; D460
    STA DiffB                   ; D463
    JSR AbsDiffBA               ; D465
    LDA DiffResult              ; D468
    CMP #$04                    ; D46B
    BCS LD48D                   ; D46D
    LDA RisingObjCY             ; D46F
    STA DiffA                   ; D472
    LDA Shot2Y                  ; D474
    STA DiffB                   ; D477
    JSR AbsDiffBA               ; D479
    LDA DiffResult              ; D47C
    CMP #$08                    ; D47F
    BCS LD48D                   ; D481
    LDA #$01                    ; D483
    STA Shot2Falling            ; D485
    LDA #$1E                    ; D488
    STA SndRequest              ; D48A
LD48D:
    RTS                         ; D48D
DrawShotHitPoints:
; while $07AE counts down (set to $20 with 2 points when shot 2 hits the object at $074F/$0750): sprite $2E at $07AF/$07B0
    LDA ShotPointsTimer         ; D48E
    BEQ LD4A8                   ; D491
    DEC ShotPointsTimer         ; D493
    LDA #$00                    ; D496
    STA Addr8000Bank            ; D498
    JSR MapRom8000              ; D49A
    LDA #$2E                    ; D49D
    LDX ShotPointsX             ; D49F
    LDY ShotPointsY             ; D4A2
    JSR DrawSpriteAt            ; D4A5
LD4A8:
    RTS                         ; D4A8
DrawThrowHitPoints:
; while $0610,X counts down: sprite $2E at $0614,X/$0618,X (a fox throw hit by a shot)
    LDA ThrowPointsTimer,X      ; D4A9
    BEQ LD4D3                   ; D4AC
    DEC ThrowPointsTimer,X      ; D4AE
    LDA ThrowPointsX,X          ; D4B1
    STA PointsSpriteX           ; D4B4
    LDA ThrowPointsY,X          ; D4B6
    STA PointsSpriteY           ; D4B9
    TXA                         ; D4BB
    STA SavedSlot               ; D4BC
    LDA #$00                    ; D4BF
    STA Addr8000Bank            ; D4C1
    JSR MapRom8000              ; D4C3
    LDA #$2E                    ; D4C6
    LDX PointsSpriteX           ; D4C8
    LDY PointsSpriteY           ; D4CA
    JSR DrawSpriteAt            ; D4CC
    LDA SavedSlot               ; D4CF
    TAX                         ; D4D2
LD4D3:
    RTS                         ; D4D3
UpdateFoxThrows:
; each active throw: sprite $18, CheckThrowHitByShot, ApplyThrowGravity, X += 2 until $E0, then DrawThrowSplash for 32 frames
    LDX #$00                    ; D4D4
LD4D6:
    LDA ThrowActive,X           ; D4D6
    BEQ LD527                   ; D4D9
    LDA ThrowX,X                ; D4DB
    STA DiffA                   ; D4DE
    LDA ThrowY,X                ; D4E0
    STA DiffB                   ; D4E3
    TXA                         ; D4E5
    STA SavedSlot               ; D4E6
    LDA #$00                    ; D4E9
    STA Addr8000Bank            ; D4EB
    JSR MapRom8000              ; D4ED
    LDA #$18                    ; D4F0
    LDX DiffA                   ; D4F2
    LDY DiffB                   ; D4F4
    JSR DrawSpriteAt            ; D4F6
    LDA SavedSlot               ; D4F9
    TAX                         ; D4FC
    JSR CheckThrowHitByShot     ; D4FD
    JSR ApplyThrowGravity       ; D500
    JSR CheckFoxThrowHitsPlayer ; D503
    INC ThrowX,X                ; D506
    INC ThrowX,X                ; D509
    LDA ThrowX,X                ; D50C
    CMP #$E0                    ; D50F
    BCC LD527                   ; D511
    LDA #$20                    ; D513
    STA SplashTimer,X           ; D515
    LDA #$FE                    ; D518
    STA ThrowSpeedY,X           ; D51A
    LDA #$03                    ; D51D
    STA ThrowGravityTimer,X     ; D51F
    LDA #$00                    ; D522
    STA ThrowActive,X           ; D524
LD527:
    JSR DrawThrowSplash         ; D527
    JSR DrawThrowHitPoints      ; D52A
    INX                         ; D52D
    TXA                         ; D52E
    CMP #$04                    ; D52F
    BNE LD4D6                   ; D531
    RTS                         ; D533
DrawThrowSplash:
; while $07C0,X counts down: sprite $19 then $1A at the throw's last position
    LDA SplashTimer,X           ; D534
    BEQ LD570                   ; D537
    CMP #$10                    ; D539
    BCS LD545                   ; D53B
    LDA #$1A                    ; D53D
    STA SplashSprite,X          ; D53F
    JMP LD54A                   ; D542
LD545:
    LDA #$19                    ; D545
    STA SplashSprite,X          ; D547
LD54A:
    DEC SplashTimer,X           ; D54A
    LDA ThrowX,X                ; D54D
    STA DiffA                   ; D550
    LDA ThrowY,X                ; D552
    STA DiffB                   ; D555
    TXA                         ; D557
    STA SavedSlot               ; D558
    LDA #$00                    ; D55B
    STA Addr8000Bank            ; D55D
    JSR MapRom8000              ; D55F
    LDA SplashSprite,X          ; D562
    LDX DiffA                   ; D565
    LDY DiffB                   ; D567
    JSR DrawSpriteAt            ; D569
    LDA SavedSlot               ; D56C
    TAX                         ; D56F
LD570:
    RTS                         ; D570
CheckThrowHitByShot:
; throw X/Y against each shot X/Y within 4 px (AbsDiffBA)
    LDA ThrowX,X                ; D571
    STA DiffA                   ; D574
    LDA Shot1X                  ; D576
    STA DiffB                   ; D579
    JSR AbsDiffBA               ; D57B
    LDA DiffResult              ; D57E
    CMP #$04                    ; D581
    BCS LD5D1                   ; D583
    LDA ThrowY,X                ; D585
    STA DiffA                   ; D588
    LDA Shot1Y                  ; D58A
    STA DiffB                   ; D58D
    JSR AbsDiffBA               ; D58F
    LDA DiffResult              ; D592
    CMP #$04                    ; D595
    BCS LD5D1                   ; D597
    LDA #$FE                    ; D599
    STA ThrowSpeedY,X           ; D59B
    LDA #$02                    ; D59E
    STA ThrowGravityTimer,X     ; D5A0
    LDA #$20                    ; D5A3
    STA SplashTimer,X           ; D5A5
    LDA #$00                    ; D5A8
    STA ThrowActive,X           ; D5AA
    STA Shot1Active             ; D5AD
    LDA #$0C                    ; D5B0
    STA FoxSprite               ; D5B2
    LDA #$50                    ; D5B5
    STA ThrowPointsTimer,X      ; D5B7
    LDA ThrowX,X                ; D5BA
    STA ThrowPointsX,X          ; D5BD
    LDA ThrowY,X                ; D5C0
    SBC #$08                    ; D5C3
    STA ThrowPointsY,X          ; D5C5
    INC ScoreDigits+3           ; D5C8
    INC ScoreDigits+3           ; D5CB
    JMP LD62E                   ; D5CE
LD5D1:
    LDA ThrowX,X                ; D5D1
    STA DiffA                   ; D5D4
    LDA Shot2X                  ; D5D6
    STA DiffB                   ; D5D9
    JSR AbsDiffBA               ; D5DB
    LDA DiffResult              ; D5DE
    CMP #$04                    ; D5E1
    BCS LD62E                   ; D5E3
    LDA ThrowY,X                ; D5E5
    STA DiffA                   ; D5E8
    LDA Shot2Y                  ; D5EA
    STA DiffB                   ; D5ED
    JSR AbsDiffBA               ; D5EF
    LDA DiffResult              ; D5F2
    CMP #$04                    ; D5F5
    BCS LD62E                   ; D5F7
    LDA #$FE                    ; D5F9
    STA ThrowSpeedY,X           ; D5FB
    LDA #$02                    ; D5FE
; data region $1DD600-$1DD62D (code): code that decoded code at $D5FE (bank 0EE) branches, falls or calls into; not decoded by disasm.py
    STA ThrowGravityTimer,X     ; D600
    LDA #$20                    ; D603
    STA SplashTimer,X           ; D605
    LDA #$00                    ; D608
    STA ThrowActive,X           ; D60A
    STA Shot2Active             ; D60D
    LDA #$0C                    ; D610
    STA FoxSprite               ; D612
    LDA #$50                    ; D615
    LDA ThrowX,X                ; D617
    STA ThrowPointsTimer,X      ; D61A
    STA ThrowPointsX,X          ; D61D
    LDA ThrowY,X                ; D620
    SBC #$08                    ; D623
    STA ThrowPointsY,X          ; D625
    INC ScoreDigits+3           ; D628
    INC ScoreDigits+3           ; D62B
LD62E:
    RTS                         ; D62E
ApplyThrowGravity:
; Y += Y speed $07CE,X; every $07CA,X frames the speed grows by 1 (reload from $AE71 or $AE75)
    LDA ThrowY,X                ; D62F
    CLC                         ; D632
    ADC ThrowSpeedY,X           ; D633
    STA ThrowY,X                ; D636
    DEC ThrowGravityTimer,X     ; D639
    LDA ThrowGravityTimer,X     ; D63C
    BNE LD658                   ; D63F
    INC ThrowSpeedY,X           ; D641
    LDA FoxStartsTop            ; D644
    BEQ LD652                   ; D647
    LDA B0E1_AE71,X             ; D649
    STA ThrowGravityTimer,X     ; D64C
    JMP LD658                   ; D64F
LD652:
    LDA B0E1_AE75,X             ; D652
    STA ThrowGravityTimer,X     ; D655
LD658:
    RTS                         ; D658
DrawScore:
; CarryScoreDigits, then queues two of the score digits $07D4-$07D7 (screen offsets $0350-$0353) each frame
    JSR CarryScoreDigits        ; D659
    INC ScoreDrawToggle         ; D65C
    LDA ScoreDrawToggle         ; D65F
    AND #$01                    ; D662
    BEQ LD6AD                   ; D664
    LDA ScoreDigits             ; D666
    STA BlockSrcOffset          ; D669
    LDA #$04                    ; D66C
    STA BlockSrcOffset+1        ; D66E
    LDA #$50                    ; D671
    STA BlockPpuOffset          ; D673
    LDA #$03                    ; D676
    STA BlockPpuOffset+1        ; D678
    LDA #$02                    ; D67B
    STA BlockRows               ; D67D
    LDA #$01                    ; D680
    STA BlockCols               ; D682
    JSR QueueScreenBlockVars    ; D685
    LDA ScoreDigits+1           ; D688
    STA BlockSrcOffset          ; D68B
    LDA #$04                    ; D68E
    STA BlockSrcOffset+1        ; D690
    LDA #$51                    ; D693
    STA BlockPpuOffset          ; D695
    LDA #$03                    ; D698
    STA BlockPpuOffset+1        ; D69A
    LDA #$02                    ; D69D
    STA BlockRows               ; D69F
    LDA #$01                    ; D6A2
    STA BlockCols               ; D6A4
    JSR QueueScreenBlockVars    ; D6A7
    JMP LD6F1                   ; D6AA
LD6AD:
    LDA ScoreDigits+2           ; D6AD
    STA BlockSrcOffset          ; D6B0
    LDA #$04                    ; D6B3
    STA BlockSrcOffset+1        ; D6B5
    LDA #$52                    ; D6B8
    STA BlockPpuOffset          ; D6BA
    LDA #$03                    ; D6BD
    STA BlockPpuOffset+1        ; D6BF
    LDA #$02                    ; D6C2
    STA BlockRows               ; D6C4
    LDA #$01                    ; D6C7
    STA BlockCols               ; D6C9
    JSR QueueScreenBlockVars    ; D6CC
    LDA ScoreDigits+3           ; D6CF
    STA BlockSrcOffset          ; D6D2
    LDA #$04                    ; D6D5
    STA BlockSrcOffset+1        ; D6D7
    LDA #$53                    ; D6DA
    STA BlockPpuOffset          ; D6DC
    LDA #$03                    ; D6DF
    STA BlockPpuOffset+1        ; D6E1
    LDA #$02                    ; D6E4
    STA BlockRows               ; D6E6
    LDA #$01                    ; D6E9
    STA BlockCols               ; D6EB
    JSR QueueScreenBlockVars    ; D6EE
LD6F1:
    RTS                         ; D6F1
CarryScoreDigits:
; checks score digits $07D7, $07D6, $07D5 for values of 10 or more
    LDA ScoreDigits+3           ; D6F2
    CMP #$0A                    ; D6F5
    BCC LD702                   ; D6F7
    INC ScoreDigits+2           ; D6F9
    SEC                         ; D6FC
    SBC #$0A                    ; D6FD
    STA ScoreDigits+3           ; D6FF
LD702:
    LDA ScoreDigits+2           ; D702
    CMP #$0A                    ; D705
    BCC LD712                   ; D707
    INC ScoreDigits+1           ; D709
    SEC                         ; D70C
    SBC #$0A                    ; D70D
    STA ScoreDigits+2           ; D70F
LD712:
    LDA ScoreDigits+1           ; D712
    CMP #$0A                    ; D715
    BCC LD722                   ; D717
    INC ScoreDigits             ; D719
    SEC                         ; D71C
    SBC #$0A                    ; D71D
    STA ScoreDigits+1           ; D71F
LD722:
    RTS                         ; D722
SetFoxThrowFrame:
; while the fox's throw is active (and not at X $C0): fox sprite $0F or $10 from the throw's X
    LDA ThrowActive,X           ; D723
    BEQ LD742                   ; D726
    LDA ThrowX,X                ; D728
    CMP #$C0                    ; D72B
    BEQ LD742                   ; D72D
    AND #$0F                    ; D72F
    CMP #$08                    ; D731
    BCS LD73D                   ; D733
    LDA #$0F                    ; D735
    STA FoxSprite,X             ; D737
    JMP LD742                   ; D73A
LD73D:
    LDA #$10                    ; D73D
    STA FoxSprite,X             ; D73F
LD742:
    RTS                         ; D742
PauseGame:
; blinks the pause sprite $53 at $80/$80 every 16 frames until Start
    JSR JmpClrACTFun            ; D743
    INC PauseBlinkTimer         ; D746
    LDA PauseBlinkTimer         ; D749
    AND #$10                    ; D74C
    BEQ LD760                   ; D74E
    LDA #$00                    ; D750
    STA Addr8000Bank            ; D752
    JSR MapRom8000              ; D754
    LDA #$53                    ; D757
    LDX #$80                    ; D759
    LDY #$80                    ; D75B
    JSR DrawSpriteAt            ; D75D
LD760:
    JSR JmpReadPadsTwice        ; D760
    LDA PadPressed              ; D763
    AND #$10                    ; D765
    BEQ LD76C                   ; D767
    JMP PauseGameExit           ; D769
LD76C:
    JSR EndFrame                ; D76C
    JMP PauseGame               ; D76F
PauseGameExit:
; the RTS that ends PauseGame; ShowGameOverScreen and ShowVictoryScreen jump to it when A is pressed
    RTS                         ; D772
ResetFoxStartY:
; fox Y = $1A (top branch) if $060B, else $C2 (bottom)
    LDA FoxStartsTop            ; D773
    BEQ LD789                   ; D776
    LDA #$1A                    ; D778
    STA FoxY                    ; D77A
    STA FoxY+1                  ; D77D
    STA FoxY+2                  ; D780
    STA FoxY+3                  ; D783
    JMP LD797                   ; D786
LD789:
    LDA #$C2                    ; D789
    STA FoxY                    ; D78B
    STA FoxY+1                  ; D78E
    STA FoxY+2                  ; D791
    STA FoxY+3                  ; D794
LD797:
    RTS                         ; D797
UpdateFoxShot:
; a descending fox at the monkey's Y fires a shot (sound $10), then MoveFoxShot, CheckFoxShotHitsPlayer, DrawFoxShotHit
    LDX #$00                    ; D798
LD79A:
    LDA FoxClimbing,X           ; D79A
    BEQ LD7A7                   ; D79D
    LDA FoxY,X                  ; D79F
    CMP PlayerY                 ; D7A2
    BEQ LD7B0                   ; D7A5
LD7A7:
    INX                         ; D7A7
    TXA                         ; D7A8
    CMP #$04                    ; D7A9
    BNE LD79A                   ; D7AB
    JMP LD7CB                   ; D7AD
LD7B0:
    LDA FoxShotActive           ; D7B0
    BNE LD7CB                   ; D7B3
    LDA #$10                    ; D7B5
    STA SndRequest              ; D7B7
    LDA #$01                    ; D7BA
    STA FoxShotActive           ; D7BC
    LDA FoxY,X                  ; D7BF
    STA FoxShotY                ; D7C2
    LDA FoxX,X                  ; D7C5
    STA FoxShotX                ; D7C8
LD7CB:
    JSR MoveFoxShot             ; D7CB
    JSR CheckFoxShotHitsPlayer  ; D7CE
    JSR DrawFoxShotHit          ; D7D1
    RTS                         ; D7D4
MoveFoxShot:
; sprite $2A at $07FD/$07FE moving right 1 px a frame; at X $E0 ends and starts the 16-frame DrawFoxShotHit
    LDA FoxShotActive           ; D7D5
    BEQ LD803                   ; D7D8
    LDA #$00                    ; D7DA
    STA Addr8000Bank            ; D7DC
    JSR MapRom8000              ; D7DE
    LDA #$2A                    ; D7E1
    LDX FoxShotX                ; D7E3
    LDY FoxShotY                ; D7E6
    JSR DrawSpriteAt            ; D7E9
    INC FoxShotX                ; D7EC
    LDA FoxShotX                ; D7EF
    CMP #$E0                    ; D7F2
    BCC LD803                   ; D7F4
    LDA #$10                    ; D7F6
    STA FoxShotHitTimer         ; D7F8
    STA FoxShotX                ; D7FB
    LDA #$00                    ; D7FE
    STA FoxShotActive           ; D800
LD803:
    RTS                         ; D803
DrawFoxShotHit:
; sprite $2B at the shot position while $07F3 counts down
    LDA FoxShotHitTimer         ; D804
    BEQ LD82B                   ; D807
    DEC FoxShotHitTimer         ; D809
    LDA #$00                    ; D80C
    STA Addr8000Bank            ; D80E
    JSR MapRom8000              ; D810
    LDA #$2B                    ; D813
    LDX FoxShotX                ; D815
    LDY FoxShotY                ; D818
    JSR DrawSpriteAt            ; D81B
    LDA FoxShotHitTimer         ; D81E
    BNE LD82B                   ; D821
    LDA #$00                    ; D823
    STA FoxShotActive           ; D825
    STA FoxShotX                ; D828
LD82B:
    RTS                         ; D82B
CheckFoxShotHitsPlayer:
; shot within 8 px of the monkey: hit flag $070B, timer $070C = $40, sprite 2, input off, $07F3 = 16
    LDA FoxShotX                ; D82C
    STA DiffA                   ; D82F
    LDA PlayerX                 ; D831
    STA DiffB                   ; D834
    JSR AbsDiffBA               ; D836
    LDA DiffResult              ; D839
    CMP #$08                    ; D83C
    BCS LD86D                   ; D83E
    LDA FoxShotY                ; D840
    STA DiffA                   ; D843
    LDA PlayerY                 ; D845
    STA DiffB                   ; D848
    JSR AbsDiffBA               ; D84A
    LDA DiffResult              ; D84D
    CMP #$08                    ; D850
    BCS LD86D                   ; D852
    LDA #$01                    ; D854
    STA PlayerHit               ; D856
    LDA #$40                    ; D859
    STA PlayerHitTimer          ; D85B
    LDA #$02                    ; D85E
    STA PlayerSprite            ; D860
    LDA #$00                    ; D863
    STA PlayerInputOn           ; D865
    LDA #$10                    ; D868
    STA FoxShotHitTimer         ; D86A
LD86D:
    RTS                         ; D86D
CheckExtraLifeScores:
; score digit $07D5 reaching 1 or 5 and $07D4 reaching 1 or 2 each add one life $0755 once (flags $061C-$061F)
    LDA ScoreDigits+1           ; D86E
    CMP #$01                    ; D871
    BNE LD882                   ; D873
    LDA ExtraLife100Given       ; D875
    BNE LD882                   ; D878
    INC Lives                   ; D87A
    LDA #$01                    ; D87D
    STA ExtraLife100Given       ; D87F
LD882:
    LDA ScoreDigits+1           ; D882
    CMP #$05                    ; D885
    BNE LD896                   ; D887
    LDA ExtraLife500Given       ; D889
    BNE LD896                   ; D88C
    INC Lives                   ; D88E
    LDA #$01                    ; D891
    STA ExtraLife500Given       ; D893
LD896:
    LDA ScoreDigits             ; D896
    CMP #$01                    ; D899
    BNE LD8AA                   ; D89B
    LDA ExtraLife1000Given      ; D89D
    BNE LD8AA                   ; D8A0
    INC Lives                   ; D8A2
    LDA #$01                    ; D8A5
    STA ExtraLife1000Given      ; D8A7
LD8AA:
    LDA ScoreDigits             ; D8AA
    CMP #$02                    ; D8AD
    BNE LD8BE                   ; D8AF
    LDA ExtraLife2000Given      ; D8B1
    BNE LD8BE                   ; D8B4
    INC Lives                   ; D8B6
    LDA #$01                    ; D8B9
    STA ExtraLife2000Given      ; D8BB
LD8BE:
    RTS                         ; D8BE
DrawPlayerNumber:
; digit $062C at screen offset $034D
    LDA PlayerNumber            ; D8BF
    STA BlockSrcOffset          ; D8C2
    LDA #$04                    ; D8C5
    STA BlockSrcOffset+1        ; D8C7
    LDA #$4D                    ; D8CA
    STA BlockPpuOffset          ; D8CC
    LDA #$03                    ; D8CF
    STA BlockPpuOffset+1        ; D8D1
    LDA #$02                    ; D8D4
    STA BlockRows               ; D8D6
    LDA #$01                    ; D8D9
    STA BlockCols               ; D8DB
    JSR QueueScreenBlockVars    ; D8DE
    RTS                         ; D8E1
RedrawBlock0346Once:
; title routine: once ($0631), the 16 x 2 block at screen offset $0346 queued back from the stage screen (QueueScreenBlockVars)
    LDA Block0346Drawn          ; D8E2
    BNE LD90B                   ; D8E5
    LDA #$46                    ; D8E7
    STA BlockSrcOffset          ; D8E9
    LDA #$03                    ; D8EC
    STA BlockSrcOffset+1        ; D8EE
    LDA #$46                    ; D8F1
    STA BlockPpuOffset          ; D8F3
    LDA #$03                    ; D8F6
    STA BlockPpuOffset+1        ; D8F8
    LDA #$02                    ; D8FB
    STA BlockRows               ; D8FD
    LDA #$10                    ; D900
    STA BlockCols               ; D902
    JSR QueueScreenBlockVars    ; D905
    INC Block0346Drawn          ; D908
LD90B:
    RTS                         ; D90B
LD90C:
    .byte $00
LD90D:
    .byte $00
LD90E:
    .byte $00
LD90F:
    .byte $00
LD910:
    .byte $00
LD911:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; D912
    CLD                         ; D914
    SEI                         ; D915
    LDX #$FF                    ; D916
    TXS                         ; D918
    LDA #$00                    ; D919
    STA PPUCTRL                 ; D91B
    STA PPUMASK                 ; D91E
    STA PPUSCROLL               ; D921
    STA PPUSCROLL               ; D924
    STA VT_TIMER_IRQOFF         ; D927
    LDA #$00                    ; D92A
    STA SND_CHN                 ; D92C
    LDA #$C0                    ; D92F
    STA JOY2                    ; D931
LD934:
    LDA PPUSTATUS               ; D934
    BMI LD934                   ; D937
LD939:
    LDA PPUSTATUS               ; D939
    BPL LD939                   ; D93C
    LDA #$3F                    ; D93E
    STA PPUADDR                 ; D940
    LDA #$00                    ; D943
    STA PPUADDR                 ; D945
    LDX #$00                    ; D948
LD94A:
    LDA #$0E                    ; D94A
    STA PPUDATA                 ; D94C
    INX                         ; D94F
    BNE LD94A                   ; D950
    TYA                         ; D952
    PHA                         ; D953
    LDA LD90C,Y                 ; D954
    PHA                         ; D957
    LDA LD90D,Y                 ; D958
    PHA                         ; D95B
    LDA LD90E,Y                 ; D95C
    PHA                         ; D95F
    LDA LD90F,Y                 ; D960
    PHA                         ; D963
    LDA LD910,Y                 ; D964
    PHA                         ; D967
    LDA LD911,Y                 ; D968
    PHA                         ; D96B
    LDX #$00                    ; D96C
LD96E:
    LDA LD980,X                 ; D96E
    STA MapRowStrip,X           ; D971
    INX                         ; D974
    TXA                         ; D975
    CLC                         ; D976
    ADC #$80                    ; D977
    CMP #$AC                    ; D979
    BNE LD96E                   ; D97B
    JMP MapRowStrip             ; D97D
LD980:
    .incbin "baserom.bin", $1DD980, $0680   ; never accessed in recorded play
