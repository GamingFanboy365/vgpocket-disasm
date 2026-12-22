; Bounce -- bank $15E, file $2BC000-$2BDFFF, CPU $C000-$DFFF
; code 4969 bytes, CPU data 203, graphics 0, untouched 3361
.segment "BANK_15E"

; data region $2BC000-$2BC000 (unused): bank 15E $C000: bank number byte $06 (the bank's place in the module, the value Bounce stores in Addr8000Bank, e.g. LDA #$05 / STA Addr8000Bank for bank 15D at $C17E; MapRom8000 writes it unchanged), like $05 at 15D:$8000 and $07 at 15F:$E000; no instruction operand reads $C000
    .byte $06
LC001:
    .addr LC003                 ; C001
LC003:
    .byte $03,$12,$1F,$12,$00,$FF,$00,$00,$00,$00
    .addr LC00F                 ; C00D
LC00F:
    .byte $23,$00,$02,$00,$21,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$28,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $06,$00,$2D,$00,$20,$00,$2D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $16,$00,$1A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
GameMain:
; Reg2010 shadow $40, InitGameVars, RunGame, again
    LDA #$40                    ; C08F
    STA Reg2010_Shadow          ; C091
    JSR InitGameVars            ; C093
    JSR RunGame                 ; C096
    JMP GameMain                ; C099
; data region $2BC09C-$2BC09C (unused): a lone RTS after JMP GameMain ($C099): no branch, call or word reaches $C09C
    .byte $60
InitGameVars:
; ball at ($80,$86), paddle positions $0612-$0619, lives $061D = 3, score $0634-$0637 = 0, points $063A = 20, sound request $FE
    LDA #$80                    ; C09D
    STA BallX                   ; C09F
    LDA #$86                    ; C0A2
    STA BallY                   ; C0A4
    LDA #$00                    ; C0A7
    STA HeartsDrawn             ; C0A9
    LDA #$04                    ; C0AC
    STA DirDivisor              ; C0AE
    LDA #$FF                    ; C0B1
    STA RandomValue             ; C0B3
    LDA #$01                    ; C0B6
    STA RoundStart              ; C0B8
    LDA #$08                    ; C0BB
    STA PaddleStep              ; C0BD
    LDA #$80                    ; C0C0
    STA PaddleTopX              ; C0C2
    STA PaddleBottomX           ; C0C5
    LDA #$90                    ; C0C8
    STA PaddleLeftY             ; C0CA
    STA PaddleRightY            ; C0CD
    LDA #$38                    ; C0D0
    STA PaddleTopY              ; C0D2
    LDA #$D0                    ; C0D5
    STA PaddleBottomY           ; C0D7
    LDA #$21                    ; C0DA
    STA PaddleLeftX             ; C0DC
    LDA #$EA                    ; C0DF
    STA PaddleRightX            ; C0E1
    LDA #$30                    ; C0E4
    STA PaddleLength            ; C0E6
    LDA #$06                    ; C0E9
    STA BallRadius              ; C0EB
    LDA #$03                    ; C0EE
    STA Lives                   ; C0F0
    LDA #$00                    ; C0F3
    STA LivesLost               ; C0F5
    LDA #$14                    ; C0F8
    STA PointsPerHit            ; C0FA
    LDA #$09                    ; C0FD
LC0FF:
    STA ItemSpots               ; C0FF
LC102:
    LDA #$00                    ; C102
    STA ItemShown               ; C104
    STA ItemTime                ; C107
    STA ItemDelay               ; C10A
    LDA #$0C                    ; C10D
    STA ItemHalfSize            ; C10F
    LDA #$20                    ; C112
    STA InitByte0624            ; C114
    LDA #$01                    ; C117
    STA SequenceEnabled         ; C119
    LDA #$10                    ; C11C
    STA SequenceSteps           ; C11E
    LDA #$01                    ; C121
    STA Level                   ; C123
    LDA #$00                    ; C126
    STA LevelIndex              ; C128
    LDA #$04                    ; C12B
    STA SequenceSteps2          ; C12D
    LDA #$05                    ; C130
    STA ItemKinds               ; C132
    LDA #$C0                    ; C135
    STA PaddleMaxX              ; C137
    LDA #$A8                    ; C13A
    STA PaddleMaxY              ; C13C
    LDA #$00                    ; C13F
    STA PaddleSize              ; C141
    LDA #$01                    ; C144
    STA RedrawTopRow            ; C146
    LDA #$00                    ; C149
    STA Score                   ; C14B
    STA Score+1                 ; C14E
    STA Score+2                 ; C151
    STA Score+3                 ; C154
    LDA #$01                    ; C157
    STA HeartsRedraw            ; C159
    LDA #$02                    ; C15C
    STA MoveInterval            ; C15E
    LDA #$20                    ; C161
    STA InitByte067E            ; C163
    LDA #$FE                    ; C166
    STA SndRequest              ; C168
    RTS                         ; C16B
RunGame:
; LoadStageNumber 0, sprite CHR banks, palettes, ScreenOn, then the frame loop (pads, ball, paddles, item, score) ending each frame with EndFrame
    LDA #$01                    ; C16C
    STA SndRequest              ; C16E
    LDA #$00                    ; C171
    STA StageStartScrollY       ; C173
    LDA #$00                    ; C175
    STA StageStartScrollX       ; C177
    LDA #$00                    ; C179
    JSR LoadStageNumber         ; C17B
    LDA #$05                    ; C17E
    STA Addr8000Bank            ; C180
    JSR MapRom8000              ; C182
    LDA #$00                    ; C185
    STA $00                     ; C187
    LDA #$00                    ; C189
    STA $01                     ; C18B
    LDA #$0C                    ; C18D
LC18F:
    STA SprChrSetup             ; C18F
    JSR SetSpriteChrBanks       ; C191
    LDA #<B15D_8733             ; C194
    STA $04                     ; C196
    LDA #>B15D_8733             ; C198
    STA $05                     ; C19A
    JSR LoadPaletteBlocks       ; C19C
    JSR ScreenOn                ; C19F
RunGameFrameLoop:
; top of RunGame's frame loop (JMPs from $C3CC after a new round and $C3E4 after a lost ball): JmpClrACTFun, pads, CopyTopRowBlocks when $0649 is 1, then the frame's work
    JSR JmpClrACTFun            ; C1A2
    JSR JmpReadPadsTwice        ; C1A5
    LDA RedrawTopRow            ; C1A8
    CMP #$01                    ; C1AB
    BNE LC1B7                   ; C1AD
    JSR CopyTopRowBlocks        ; C1AF
    LDA #$00                    ; C1B2
    STA RedrawTopRow            ; C1B4
LC1B7:
    LDA #$05                    ; C1B7
    STA Addr8000Bank            ; C1B9
    JSR MapRom8000              ; C1BB
    LDA RoundStart              ; C1BE
    CMP #$01                    ; C1C1
    BNE LC1CD                   ; C1C3
    JSR PlayRoundStartSequence  ; C1C5
    LDA #$01                    ; C1C8
    STA RoundStart              ; C1CA
LC1CD:
    LDA RoundStart              ; C1CD
    CMP #$01                    ; C1D0
    BNE LC21A                   ; C1D2
    JSR DrawPlayIcon            ; C1D4
    JSR RandomByte              ; C1D7
    STA DivDividend             ; C1DA
    LDA #$00                    ; C1DD
    STA BallDir                 ; C1DF
    LDY #$10                    ; C1E2
    CLC                         ; C1E4
    ROL DivDividend             ; C1E5
    ROL DivDividend+1           ; C1E8
LC1EB:
    ROL BallDir                 ; C1EB
    BCS LC1F8                   ; C1EE
    LDA BallDir                 ; C1F0
    CMP DirDivisor              ; C1F3
    BCC LC202                   ; C1F6
LC1F8:
    LDA BallDir                 ; C1F8
    SBC DirDivisor              ; C1FB
    STA BallDir                 ; C1FE
    SEC                         ; C201
LC202:
    ROL DivDividend             ; C202
    ROL DivDividend+1           ; C205
    DEY                         ; C208
    BNE LC1EB                   ; C209
    LDA #$03                    ; C20B
    STA BallSpeedX              ; C20D
    LDA #$03                    ; C210
    STA BallSpeedY              ; C212
    LDA #$00                    ; C215
    STA RoundStart              ; C217
LC21A:
    JSR DrawLifeHearts          ; C21A
    JSR DrawScore               ; C21D
    LDA BallPastPaddle          ; C220
    CMP #$01                    ; C223
    BNE LC24A                   ; C225
    LDA BallComingBack          ; C227
    CMP #$01                    ; C22A
    BNE LC234                   ; C22C
    JSR CheckBallBackInField    ; C22E
    JMP LC24D                   ; C231
LC234:
    JSR CheckBallBehindPaddles  ; C234
    LDA BallLost                ; C237
    CMP #$01                    ; C23A
    BNE LC24D                   ; C23C
    JSR ResetRound              ; C23E
    DEC Lives                   ; C241
    INC LivesLost               ; C244
    JMP LC3CF                   ; C247
LC24A:
    JSR CheckPaddleReturn       ; C24A
LC24D:
    JSR UpdateItem              ; C24D
    JSR CheckBallHitsItem       ; C250
    JSR CheckPause              ; C253
    LDA MoveTimer               ; C256
    CMP MoveInterval            ; C259
    BCS LC261                   ; C25C
    JMP LC338                   ; C25E
LC261:
    LDA #$00                    ; C261
    STA MoveTimer               ; C263
    INC ItemTime                ; C266
    INC BallAnimTick            ; C269
    LDA BallAnimTick            ; C26C
    CMP #$06                    ; C26F
    BNE LC287                   ; C271
    LDA #$00                    ; C273
    STA BallAnimTick            ; C275
    INC BallAnimFrame           ; C278
    LDA BallAnimFrame           ; C27B
    CMP #$04                    ; C27E
    BNE LC287                   ; C280
    LDA #$00                    ; C282
    STA BallAnimFrame           ; C284
LC287:
    LDA BallDir                 ; C287
    CMP #$00                    ; C28A
    BEQ LC2A3                   ; C28C
    LDA BallDir                 ; C28E
    CMP #$01                    ; C291
    BEQ LC2C9                   ; C293
    LDA BallDir                 ; C295
    CMP #$02                    ; C298
    BEQ LC2EF                   ; C29A
    LDA BallDir                 ; C29C
    CMP #$03                    ; C29F
    BEQ LC315                   ; C2A1
LC2A3:
    LDA BallX                   ; C2A3
    CLC                         ; C2A6
    ADC BallSpeedX              ; C2A7
    STA BallX                   ; C2AA
    LDA #$00                    ; C2AD
    STA BallGoingLeft           ; C2AF
    SEC                         ; C2B2
    LDA BallY                   ; C2B3
    SBC BallSpeedY              ; C2B6
    STA BallY                   ; C2B9
    LDA #$01                    ; C2BC
    STA BallGoingUp             ; C2BE
    LDA #$01                    ; C2C1
    STA BallSprites             ; C2C3
    JMP LC338                   ; C2C6
LC2C9:
    LDA BallX                   ; C2C9
    CLC                         ; C2CC
    ADC BallSpeedX              ; C2CD
    STA BallX                   ; C2D0
    LDA #$00                    ; C2D3
    STA BallGoingLeft           ; C2D5
    LDA BallY                   ; C2D8
    CLC                         ; C2DB
    ADC BallSpeedY              ; C2DC
    STA BallY                   ; C2DF
    LDA #$00                    ; C2E2
    STA BallGoingUp             ; C2E4
    LDA #$03                    ; C2E7
    STA BallSprites             ; C2E9
    JMP LC338                   ; C2EC
LC2EF:
    SEC                         ; C2EF
    LDA BallX                   ; C2F0
    SBC BallSpeedX              ; C2F3
    STA BallX                   ; C2F6
    LDA #$01                    ; C2F9
    STA BallGoingLeft           ; C2FB
    LDA BallY                   ; C2FE
    CLC                         ; C301
    ADC BallSpeedY              ; C302
    STA BallY                   ; C305
    LDA #$00                    ; C308
    STA BallGoingUp             ; C30A
    LDA #$00                    ; C30D
    STA BallSprites             ; C30F
    JMP LC338                   ; C312
LC315:
    SEC                         ; C315
    LDA BallX                   ; C316
    SBC BallSpeedX              ; C319
    STA BallX                   ; C31C
    LDA #$01                    ; C31F
    STA BallGoingLeft           ; C321
    SEC                         ; C324
    LDA BallY                   ; C325
    SBC BallSpeedY              ; C328
    STA BallY                   ; C32B
    LDA #$01                    ; C32E
    STA BallGoingUp             ; C330
    LDA #$02                    ; C333
    STA BallSprites             ; C335
LC338:
    LDA BallSprites             ; C338
    CMP #$00                    ; C33B
    BNE LC348                   ; C33D
    LDY BallAnimFrame           ; C33F
    LDA LD412,Y                 ; C342
    JMP LC36E                   ; C345
LC348:
    LDA BallSprites             ; C348
    CMP #$01                    ; C34B
    BNE LC358                   ; C34D
    LDY BallAnimFrame           ; C34F
    LDA LD416,Y                 ; C352
    JMP LC36E                   ; C355
LC358:
    LDA BallSprites             ; C358
    CMP #$02                    ; C35B
    BNE LC368                   ; C35D
    LDY BallAnimFrame           ; C35F
    LDA LD41A,Y                 ; C362
    JMP LC36E                   ; C365
LC368:
    LDY BallAnimFrame           ; C368
    LDA LD41E,Y                 ; C36B
LC36E:
    LDX BallX                   ; C36E
    LDY BallY                   ; C371
    JSR DrawSpriteAt            ; C374
    JSR MovePaddles             ; C377
    LDY LevelIndex              ; C37A
    LDA LD44B,Y                 ; C37D
    STA LevelTarget             ; C380
    LDA LevelIndex              ; C383
    CMP #$06                    ; C386
    BCC LC390                   ; C388
    LDA ScoreTenThousands       ; C38A
    JMP LC393                   ; C38D
LC390:
    LDA ScoreHundreds           ; C390
LC393:
    CMP LevelTarget             ; C393
    BCC LC3C3                   ; C396
    INC Level                   ; C398
    INC LevelIndex              ; C39B
    LDA Level                   ; C39E
    CMP #$0A                    ; C3A1
    BCC LC3B0                   ; C3A3
    LDA #$01                    ; C3A5
    STA SequenceEnabled         ; C3A7
    JSR PlayAllLevelsSequence   ; C3AA
    JMP LC3EF                   ; C3AD
LC3B0:
    LDA #$01                    ; C3B0
    STA SequenceEnabled         ; C3B2
    JSR PlayLevelUpSequence     ; C3B5
    LDA #$01                    ; C3B8
    STA SequenceEnabled         ; C3BA
    JSR ResetRound              ; C3BD
    JSR PlayRoundStartSequence  ; C3C0
LC3C3:
    INC ItemDelay               ; C3C3
    INC MoveTimer               ; C3C6
    JSR EndFrame                ; C3C9
    JMP RunGameFrameLoop        ; C3CC
LC3CF:
    LDA Lives                   ; C3CF
    CMP #$00                    ; C3D2
    BEQ LC3E7                   ; C3D4
    LDA #$01                    ; C3D6
    STA SequenceEnabled         ; C3D8
    JSR PlayFailSequence        ; C3DB
    JSR ResetRound              ; C3DE
    JSR EndFrame                ; C3E1
    JMP RunGameFrameLoop        ; C3E4
LC3E7:
    LDA #$01                    ; C3E7
    STA SequenceEnabled         ; C3E9
    JSR PlayFailSequence        ; C3EC
LC3EF:
    JSR JmpClrACTFun            ; C3EF
    JSR EndFrame                ; C3F2
    JSR InitGameVars            ; C3F5
    JSR ScreenOff               ; C3F8
    RTS                         ; C3FB
; data region $2BC3FC-$2BC3FC (unused): bank 15E $C3FC: the opcode of LDA $0401 that begins the routine at $C3FC, which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 158-15F gives $C3FC. Its only read flag is the dummy read after the RTS at $C3FB
    .byte $AD
; data region $2BC3FD-$2BC411 (unused): rest of the routine at $C3FC (swaps $0401 and $0402 through $0623, then JSR $EA05, RTS) that nothing calls; decodes cleanly; no JSR/JMP operand, word or immediate pair for it in banks 15D-15F
    .byte $01,$04,$8D,$23,$06,$AD,$02,$04,$8D,$01,$04,$AD,$23,$06,$8D,$02
    .byte $04,$20,$05,$EA,$60
PlayLevelUpSequence:
; sound $14; if $066B: DrawLevelUpBlock 16 times, then RestoreCenterBlock_2 4 times; called when the level $066D goes up (below 10)
    LDA #$14                    ; C412
    STA SndRequest              ; C414
    LDA SequenceEnabled         ; C417
    CMP #$00                    ; C41A
    BEQ LC450                   ; C41C
    LDA #$00                    ; C41E
    STA SequenceEnabled         ; C420
LC423:
    JSR JmpClrACTFun            ; C423
    DEC SequenceSteps           ; C426
    JSR DrawLevelUpBlock        ; C429
    LDA SequenceSteps           ; C42C
    CMP #$00                    ; C42F
    BNE LC423                   ; C431
    LDA #$10                    ; C433
    STA SequenceSteps           ; C435
    JSR JmpClrACTFun            ; C438
    JSR EndFrame                ; C43B
LC43E:
    DEC SequenceSteps2          ; C43E
    JSR RestoreCenterBlock_2    ; C441
    LDA SequenceSteps2          ; C444
    CMP #$00                    ; C447
    BNE LC43E                   ; C449
    LDA #$04                    ; C44B
    STA SequenceSteps2          ; C44D
LC450:
    RTS                         ; C450
CheckPause:
; on Start: sound $18, hide sprites, copy blocks over the screen, then wait for Start again and copy them back
    LDA PadPressed              ; C451
    AND #$10                    ; C453
    BEQ LC47D                   ; C455
    LDA #$18                    ; C457
    STA SndRequest              ; C459
    JSR JmpClrACTFun            ; C45C
    JSR DrawPauseBlock          ; C45F
    JSR ErasePlayIcon           ; C462
    JSR EndFrame                ; C465
LC468:
    JSR JmpReadPadsTwice        ; C468
    LDA PadPressed              ; C46B
    AND #$10                    ; C46D
    BNE LC477                   ; C46F
    JSR EndFrame                ; C471
    JMP LC468                   ; C474
LC477:
    JSR DrawPlayIcon            ; C477
    JSR RestoreCenterBlock_3    ; C47A
LC47D:
    RTS                         ; C47D
PlayRoundStartSequence:
; sound $15; if $066B: CEDA 16 times, then CF76 4 times (block copies with frame waits); called when a round starts ($060E = 1)
    LDA #$15                    ; C47E
    STA SndRequest              ; C480
    LDA SequenceEnabled         ; C483
    CMP #$00                    ; C486
    BEQ LC4B9                   ; C488
    LDA #$00                    ; C48A
    STA SequenceEnabled         ; C48C
LC48F:
    DEC SequenceSteps           ; C48F
    JSR DrawLevelBlock          ; C492
    LDA SequenceSteps           ; C495
    CMP #$00                    ; C498
    BNE LC48F                   ; C49A
    LDA #$10                    ; C49C
    STA SequenceSteps           ; C49E
    JSR JmpClrACTFun            ; C4A1
    JSR EndFrame                ; C4A4
LC4A7:
    DEC SequenceSteps2          ; C4A7
    JSR RestoreCenterBlock      ; C4AA
    LDA SequenceSteps2          ; C4AD
    CMP #$00                    ; C4B0
    BNE LC4A7                   ; C4B2
    LDA #$04                    ; C4B4
    STA SequenceSteps2          ; C4B6
LC4B9:
    RTS                         ; C4B9
PlayAllLevelsSequence:
; sound $17; if $066B: DrawAllLevelsBlock 16 times; called when the level $066D reaches 10, before the game restarts
    LDA #$17                    ; C4BA
    STA SndRequest              ; C4BC
    LDA SequenceEnabled         ; C4BF
    CMP #$00                    ; C4C2
    BEQ LC4E6                   ; C4C4
    LDA #$00                    ; C4C6
    STA SequenceEnabled         ; C4C8
    JSR JmpClrACTFun            ; C4CB
LC4CE:
    DEC SequenceSteps           ; C4CE
    JSR DrawAllLevelsBlock      ; C4D1
    LDA SequenceSteps           ; C4D4
    CMP #$00                    ; C4D7
    BNE LC4CE                   ; C4D9
    LDA #$10                    ; C4DB
    STA SequenceSteps           ; C4DD
    JSR JmpClrACTFun            ; C4E0
    JSR EndFrame                ; C4E3
LC4E6:
    RTS                         ; C4E6
PlayFailSequence:
; sound $16; if $066B: lives display (CDC9), D012 16 times, CEA6, D04F 4 times; called after the ball is lost
    LDA #$16                    ; C4E7
    STA SndRequest              ; C4E9
    LDA SequenceEnabled         ; C4EC
    CMP #$00                    ; C4EF
    BEQ LC52D                   ; C4F1
    LDA #$00                    ; C4F3
    STA SequenceEnabled         ; C4F5
    LDA #$01                    ; C4F8
    STA HeartsRedraw            ; C4FA
    JSR DrawLifeHearts          ; C4FD
LC500:
    DEC SequenceSteps           ; C500
    JSR DrawFailBlock           ; C503
    LDA SequenceSteps           ; C506
    CMP #$00                    ; C509
    BNE LC500                   ; C50B
    LDA #$10                    ; C50D
    STA SequenceSteps           ; C50F
    JSR ErasePlayIcon           ; C512
    JSR JmpClrACTFun            ; C515
    JSR EndFrame                ; C518
LC51B:
    DEC SequenceSteps2          ; C51B
    JSR RestoreFailBlock        ; C51E
    LDA SequenceSteps2          ; C521
    CMP #$00                    ; C524
    BNE LC51B                   ; C526
    LDA #$04                    ; C528
    STA SequenceSteps2          ; C52A
LC52D:
    RTS                         ; C52D
MovePaddles:
; Left/Right move the top and bottom paddles ($0612/$0613, limits $22 and $0679), Up/Down the left and right ones ($0617/$0619, limits $39 and $067A); then DrawSpriteAt for each
    LDA PadHeld                 ; C52E
    AND #$02                    ; C530
    BEQ LC54A                   ; C532
    LDA PaddleTopX              ; C534
    CMP #$22                    ; C537
    BCC LC54A                   ; C539
    LDA PaddleTopX              ; C53B
    SBC PaddleStep              ; C53E
    STA PaddleTopX              ; C541
    STA PaddleBottomX           ; C544
    JMP LC59F                   ; C547
LC54A:
    LDA PadHeld                 ; C54A
    AND #$01                    ; C54C
    BEQ LC568                   ; C54E
    LDA PaddleTopX              ; C550
    CMP PaddleMaxX              ; C553
    BCS LC568                   ; C556
    LDA PaddleTopX              ; C558
    CLC                         ; C55B
    ADC PaddleStep              ; C55C
    STA PaddleTopX              ; C55F
    STA PaddleBottomX           ; C562
    JMP LC59F                   ; C565
LC568:
    LDA PadHeld                 ; C568
    AND #$08                    ; C56A
    BEQ LC584                   ; C56C
    LDA PaddleLeftY             ; C56E
    CMP #$39                    ; C571
    BCC LC584                   ; C573
    LDA PaddleLeftY             ; C575
    SBC PaddleStep              ; C578
    STA PaddleLeftY             ; C57B
    STA PaddleRightY            ; C57E
    JMP LC59F                   ; C581
LC584:
    LDA PadHeld                 ; C584
    AND #$04                    ; C586
    BEQ LC59F                   ; C588
    LDA PaddleLeftY             ; C58A
    CMP PaddleMaxY              ; C58D
    BCS LC59F                   ; C590
    LDA PaddleLeftY             ; C592
    CLC                         ; C595
    ADC PaddleStep              ; C596
    STA PaddleLeftY             ; C599
    STA PaddleRightY            ; C59C
LC59F:
    LDA PaddleSize              ; C59F
    CMP #$00                    ; C5A2
    BNE LC5D5                   ; C5A4
    LDA #$13                    ; C5A6
    LDX PaddleTopX              ; C5A8
    LDY PaddleTopY              ; C5AB
    JSR DrawSpriteAt            ; C5AE
    LDA #$12                    ; C5B1
    LDX PaddleBottomX           ; C5B3
    LDY PaddleBottomY           ; C5B6
    JSR DrawSpriteAt            ; C5B9
    LDA #$18                    ; C5BC
    LDX PaddleLeftX             ; C5BE
    LDY PaddleLeftY             ; C5C1
    JSR DrawSpriteAt            ; C5C4
    LDA #$19                    ; C5C7
    LDX PaddleRightX            ; C5C9
    LDY PaddleRightY            ; C5CC
    JSR DrawSpriteAt            ; C5CF
    JMP LC65C                   ; C5D2
LC5D5:
    LDA PaddleSize              ; C5D5
    CMP #$01                    ; C5D8
    BNE LC61A                   ; C5DA
    LDA #$11                    ; C5DC
    LDX PaddleTopX              ; C5DE
    LDY PaddleTopY              ; C5E1
    JSR DrawSpriteAt            ; C5E4
    LDA #$10                    ; C5E7
    LDX PaddleBottomX           ; C5E9
    LDY PaddleBottomY           ; C5EC
    JSR DrawSpriteAt            ; C5EF
    LDA #$16                    ; C5F2
    LDX PaddleLeftX             ; C5F4
    LDY PaddleLeftY             ; C5F7
    JSR DrawSpriteAt            ; C5FA
    LDA #$17                    ; C5FD
    LDX PaddleRightX            ; C5FF
    LDY PaddleRightY            ; C602
    JSR DrawSpriteAt            ; C605
; data region $2BC608-$2BC608 (code): bank 15E $C608: the opcode of LDA #$B8 at $C608, the instruction after the decoded JSR $E997 at $C605; the next line holds its operand and the code after it. Its only read flag is the wrong-page dummy read of the taken BCC $C708 at $C6C2
    LDA #$B8                    ; C608
    STA PaddleMaxX              ; C60A
    LDA #$A0                    ; C60D
    STA PaddleMaxY              ; C60F
    LDA #$38                    ; C612
    STA PaddleLength            ; C614
    JMP LC65C                   ; C617
LC61A:
    LDA PaddleSize              ; C61A
    CMP #$02                    ; C61D
    BNE LC65C                   ; C61F
    LDA #$15                    ; C621
    LDX PaddleTopX              ; C623
    LDY PaddleTopY              ; C626
    JSR DrawSpriteAt            ; C629
    LDA #$14                    ; C62C
    LDX PaddleBottomX           ; C62E
    LDY PaddleBottomY           ; C631
    JSR DrawSpriteAt            ; C634
    LDA #$1A                    ; C637
    LDX PaddleLeftX             ; C639
    LDY PaddleLeftY             ; C63C
    JSR DrawSpriteAt            ; C63F
    LDA #$1B                    ; C642
    LDX PaddleRightX            ; C644
    LDY PaddleRightY            ; C647
    JSR DrawSpriteAt            ; C64A
    LDA #$C8                    ; C64D
    STA PaddleMaxX              ; C64F
    LDA #$B0                    ; C652
    STA PaddleMaxY              ; C654
    LDA #$28                    ; C657
    STA PaddleLength            ; C659
LC65C:
    RTS                         ; C65C
CheckPaddleReturn:
; ball X/Y $0602/$0603 (radius $061E) against the four paddle lines: inside a paddle's span sets the new direction $0604 (SetBallSpeedYFromPaddle / X), $0625 = 0, AddScore (when $067C >= $067D) and sound $13; past a line without a paddle, $0625 = 1
    LDA BallX                   ; C65D
    SBC BallRadius              ; C660
    STA EdgeTempX               ; C663
    LDA EdgeTempX               ; C666
    CMP PaddleLeftX             ; C669
    BCS LC6B2                   ; C66C
    LDA BallY                   ; C66E
    CMP PaddleLeftY             ; C671
    BCS LC679                   ; C674
    JMP LC7B3                   ; C676
LC679:
    LDA PaddleLeftY             ; C679
    CLC                         ; C67C
    ADC PaddleLength            ; C67D
    STA EdgeTempY               ; C680
    LDA BallY                   ; C683
    CMP EdgeTempY               ; C686
    BCC LC68E                   ; C689
    JMP LC7B3                   ; C68B
LC68E:
    JSR SetBallSpeedYFromPaddle ; C68E
    LDA BallGoingUp             ; C691
    CMP #$01                    ; C694
    BNE LC6A5                   ; C696
    LDA #$00                    ; C698
    STA BallDir                 ; C69A
    LDA #$01                    ; C69D
    STA LeftPaddleHit           ; C69F
    JMP LC7BB                   ; C6A2
LC6A5:
    LDA #$01                    ; C6A5
    STA BallDir                 ; C6A7
    LDA #$01                    ; C6AA
    STA LeftPaddleHit           ; C6AC
    JMP LC7BB                   ; C6AF
LC6B2:
    LDA BallX                   ; C6B2
    CLC                         ; C6B5
    ADC BallRadius              ; C6B6
    STA EdgeTempX               ; C6B9
    LDA EdgeTempX               ; C6BC
    CMP PaddleRightX            ; C6BF
    BCC LC708                   ; C6C2
    LDA BallY                   ; C6C4
    CMP PaddleRightY            ; C6C7
    BCS LC6CF                   ; C6CA
    JMP LC7B3                   ; C6CC
LC6CF:
    LDA PaddleRightY            ; C6CF
    CLC                         ; C6D2
    ADC PaddleLength            ; C6D3
    STA EdgeTempY               ; C6D6
    LDA BallY                   ; C6D9
    CMP EdgeTempY               ; C6DC
    BCC LC6E4                   ; C6DF
    JMP LC7B3                   ; C6E1
LC6E4:
    JSR SetBallSpeedYFromPaddle ; C6E4
    LDA BallGoingUp             ; C6E7
    CMP #$01                    ; C6EA
    BNE LC6FB                   ; C6EC
    LDA #$03                    ; C6EE
    STA BallDir                 ; C6F0
    LDA #$01                    ; C6F3
    STA RightPaddleHit          ; C6F5
    JMP LC7BB                   ; C6F8
LC6FB:
    LDA #$02                    ; C6FB
    STA BallDir                 ; C6FD
    LDA #$01                    ; C700
    STA RightPaddleHit          ; C702
    JMP LC7BB                   ; C705
LC708:
    LDA BallY                   ; C708
    CLC                         ; C70B
    ADC BallRadius              ; C70C
    STA EdgeTempY               ; C70F
    LDA EdgeTempY               ; C712
    CMP PaddleBottomY           ; C715
    BCC LC75E                   ; C718
    LDA BallX                   ; C71A
    CMP PaddleBottomX           ; C71D
    BCS LC725                   ; C720
    JMP LC7B3                   ; C722
LC725:
    LDA PaddleBottomX           ; C725
    CLC                         ; C728
    ADC PaddleLength            ; C729
    STA EdgeTempX               ; C72C
    LDA BallX                   ; C72F
    CMP EdgeTempX               ; C732
    BCC LC73A                   ; C735
    JMP LC7B3                   ; C737
LC73A:
    JSR SetBallSpeedXFromPaddle ; C73A
    LDA BallGoingLeft           ; C73D
    CMP #$01                    ; C740
    BNE LC751                   ; C742
    LDA #$03                    ; C744
    STA BallDir                 ; C746
    LDA #$01                    ; C749
    STA BottomPaddleHit         ; C74B
    JMP LC7BB                   ; C74E
LC751:
    LDA #$00                    ; C751
    STA BallDir                 ; C753
    LDA #$01                    ; C756
    STA BottomPaddleHit         ; C758
    JMP LC7BB                   ; C75B
LC75E:
    LDA BallY                   ; C75E
    SBC BallRadius              ; C761
    STA EdgeTempY               ; C764
    LDA EdgeTempY               ; C767
    CMP PaddleTopY              ; C76A
    BCS LC7D0                   ; C76D
    LDA BallX                   ; C76F
    CMP PaddleTopX              ; C772
    BCS LC77A                   ; C775
    JMP LC7B3                   ; C777
LC77A:
    LDA PaddleTopX              ; C77A
    CLC                         ; C77D
    ADC PaddleLength            ; C77E
    STA EdgeTempX               ; C781
    LDA BallX                   ; C784
    CMP EdgeTempX               ; C787
    BCC LC78F                   ; C78A
    JMP LC7B3                   ; C78C
LC78F:
    JSR SetBallSpeedXFromPaddle ; C78F
    LDA BallGoingLeft           ; C792
    CMP #$01                    ; C795
    BNE LC7A6                   ; C797
    LDA #$02                    ; C799
    STA BallDir                 ; C79B
    LDA #$01                    ; C79E
    STA TopPaddleHit            ; C7A0
    JMP LC7BB                   ; C7A3
LC7A6:
    LDA #$01                    ; C7A6
    STA BallDir                 ; C7A8
    LDA #$01                    ; C7AB
    STA TopPaddleHit            ; C7AD
    JMP LC7BB                   ; C7B0
LC7B3:
    LDA #$01                    ; C7B3
    STA BallPastPaddle          ; C7B5
    JMP LC7D0                   ; C7B8
LC7BB:
    LDA #$00                    ; C7BB
    STA BallPastPaddle          ; C7BD
    LDA MoveTimer               ; C7C0
    CMP MoveInterval            ; C7C3
    BCC LC7D0                   ; C7C6
    JSR AddScore                ; C7C8
    LDA #$13                    ; C7CB
    STA SndRequest              ; C7CD
LC7D0:
    RTS                         ; C7D0
AddScore:
; 32-bit score $0634-$0637 += points $063A-$063D
    LDA Score                   ; C7D1
    CLC                         ; C7D4
    ADC PointsPerHit            ; C7D5
    STA Score                   ; C7D8
    LDA Score+1                 ; C7DB
    ADC PointsPerHit+1          ; C7DE
    STA Score+1                 ; C7E1
    LDA Score+2                 ; C7E4
    ADC PointsPerHit+2          ; C7E7
    STA Score+2                 ; C7EA
    LDA Score+3                 ; C7ED
    ADC PointsPerHit+3          ; C7F0
    STA Score+3                 ; C7F3
    LDA Score+1                 ; C7F6
    CMP #$27                    ; C7F9
    BCC LC808                   ; C7FB
    LDA #$00                    ; C7FD
    STA Score+1                 ; C7FF
; data region $2BC802-$2BC802 (code): bank 15E $C802: the opcode of DEC $0634 at $C802, the instruction after the decoded STA $0635 at $C7FF (fall-through of BCC $C808 at $C7FB); the next line holds its operand and the code after it. Its only read flag is the wrong-page dummy read of the taken BCC $C902 at $C8FD
    DEC Score                   ; C802
    INC ScoreTenThousands       ; C805
LC808:
    RTS                         ; C808
CheckBallBehindPaddles:
; with $0625 set: the ball is lost ($0621 = 1) at X < $0C, X >= $F0, Y >= $D5 or Y < $33; a paddle side still turns it ($0604, flags $063D-$0640, $0641 = 1, sound $13)
    LDA BallX                   ; C809
    CMP PaddleLeftX             ; C80C
    BCS LC86E                   ; C80F
    LDA BallX                   ; C811
    CMP #$0C                    ; C814
    BCC LC866                   ; C816
    LDA BallY                   ; C818
    CMP PaddleLeftY             ; C81B
    BCS LC823                   ; C81E
    JMP LC9A0                   ; C820
LC823:
    LDA PaddleLeftY             ; C823
    CLC                         ; C826
    ADC PaddleLength            ; C827
    STA EdgeTempY               ; C82A
    LDA BallY                   ; C82D
    CMP EdgeTempY               ; C830
    BCC LC838                   ; C833
    JMP LC9A0                   ; C835
LC838:
; data region $2BC838-$2BC838 (code): bank 15E $C838: the opcode of JSR $D2D3 at $C838, the target of the executed BCC $C838 at $C833; the next line holds the rest. Its only read flag is the wrong-page dummy read of the taken BCC $C938 at $C8D9
    JSR SetBallSpeedYFromPaddle ; C838
    LDA BallGoingUp             ; C83B
    CMP #$01                    ; C83E
    BNE LC84F                   ; C840
    LDA #$00                    ; C842
    STA BallDir                 ; C844
    LDA #$01                    ; C847
    STA PointsPerHit+3          ; C849
    JMP LC996                   ; C84C
LC84F:
    LDA #$01                    ; C84F
    STA BallDir                 ; C851
    LDA #$01                    ; C854
    STA PointsPerHit+3          ; C856
    JMP LC996                   ; C859
; data region $2BC85C-$2BC865 (unused): dead check after JMP $C996 at $C859 (LDA $0602 / CMP #$0E / BCC $C866 / JMP $C9A0): no branch, jump or word reaches $C85C; the live code reaches $C866 by BCC at $C816
    .byte $AD,$02,$06,$C9,$0E,$90,$03,$4C,$A0,$C9
LC866:
    LDA #$01                    ; C866
    STA BallLost                ; C868
    JMP LC9A0                   ; C86B
LC86E:
    LDA BallX                   ; C86E
    CMP PaddleRightX            ; C871
    BCC LC8D3                   ; C874
    LDA BallX                   ; C876
    CMP #$F0                    ; C879
    BCS LC8CB                   ; C87B
    LDA BallY                   ; C87D
    CMP PaddleLeftY             ; C880
    BCS LC888                   ; C883
    JMP LC9A0                   ; C885
LC888:
    LDA PaddleLeftY             ; C888
    CLC                         ; C88B
    ADC PaddleLength            ; C88C
    STA EdgeTempY               ; C88F
    LDA BallY                   ; C892
    CMP EdgeTempY               ; C895
    BCC LC89D                   ; C898
    JMP LC9A0                   ; C89A
LC89D:
    JSR SetBallSpeedYFromPaddle ; C89D
    LDA BallGoingUp             ; C8A0
    CMP #$01                    ; C8A3
    BNE LC8B4                   ; C8A5
    LDA #$03                    ; C8A7
    STA BallDir                 ; C8A9
    LDA #$01                    ; C8AC
    STA SideBehindFlags         ; C8AE
    JMP LC996                   ; C8B1
LC8B4:
    LDA #$02                    ; C8B4
    STA BallDir                 ; C8B6
    LDA #$01                    ; C8B9
    STA SideBehindFlags         ; C8BB
    JMP LC996                   ; C8BE
; data region $2BC8C1-$2BC8CA (unused): dead check after JMP $C996 at $C8BE (LDA $0602 / CMP #$F4 / BCS $C8CB / JMP $C9A0): no branch, jump or word reaches $C8C1; $C8CB is reached by BCS at $C87B
    .byte $AD,$02,$06,$C9,$F4,$B0,$03,$4C,$A0,$C9
LC8CB:
    LDA #$01                    ; C8CB
    STA BallLost                ; C8CD
    JMP LC9A0                   ; C8D0
LC8D3:
    LDA BallY                   ; C8D3
    CMP PaddleBottomY           ; C8D6
    BCC LC938                   ; C8D9
    LDA BallY                   ; C8DB
    CMP #$D5                    ; C8DE
    BCS LC930                   ; C8E0
    LDA BallX                   ; C8E2
    CMP PaddleBottomX           ; C8E5
    BCS LC8ED                   ; C8E8
    JMP LC9A0                   ; C8EA
LC8ED:
    LDA PaddleBottomX           ; C8ED
    CLC                         ; C8F0
    ADC PaddleLength            ; C8F1
    STA EdgeTempX               ; C8F4
    LDA BallX                   ; C8F7
    CMP EdgeTempX               ; C8FA
    BCC LC902                   ; C8FD
    JMP LC9A0                   ; C8FF
LC902:
    JSR SetBallSpeedXFromPaddle ; C902
    LDA BallGoingLeft           ; C905
    CMP #$01                    ; C908
    BNE LC919                   ; C90A
    LDA #$03                    ; C90C
    STA BallDir                 ; C90E
    LDA #$01                    ; C911
    STA SideBehindFlags+2       ; C913
    JMP LC996                   ; C916
LC919:
    LDA #$00                    ; C919
    STA BallDir                 ; C91B
    LDA #$01                    ; C91E
    STA SideBehindFlags+2       ; C920
    JMP LC996                   ; C923
; data region $2BC926-$2BC92F (unused): dead check after JMP $C996 at $C923 (LDA $0603 / CMP #$E4 / BCS $C930 / JMP $C9A0): no branch, jump or word reaches $C926; $C930 is reached by BCS at $C8E0
    .byte $AD,$03,$06,$C9,$E4,$B0,$03,$4C,$A0,$C9
LC930:
    LDA #$01                    ; C930
    STA BallLost                ; C932
    JMP LC9A0                   ; C935
LC938:
    LDA BallY                   ; C938
    CMP PaddleTopY              ; C93B
    BCC LC943                   ; C93E
    JMP LC9A0                   ; C940
LC943:
    LDA BallY                   ; C943
    CMP #$33                    ; C946
    BCC LC98E                   ; C948
    LDA BallX                   ; C94A
    CMP PaddleTopX              ; C94D
    BCS LC955                   ; C950
    JMP LC9A0                   ; C952
LC955:
    LDA PaddleTopX              ; C955
    CLC                         ; C958
    ADC PaddleLength            ; C959
    STA EdgeTempX               ; C95C
    LDA BallX                   ; C95F
    CMP EdgeTempX               ; C962
    BCC LC96A                   ; C965
    JMP LC9A0                   ; C967
LC96A:
    JSR SetBallSpeedXFromPaddle ; C96A
    LDA BallGoingLeft           ; C96D
    CMP #$01                    ; C970
    BNE LC981                   ; C972
    LDA #$02                    ; C974
    STA BallDir                 ; C976
    LDA #$01                    ; C979
    STA SideBehindFlags+1       ; C97B
    JMP LC996                   ; C97E
LC981:
    LDA #$01                    ; C981
    STA BallDir                 ; C983
    LDA #$01                    ; C986
    STA SideBehindFlags+1       ; C988
    JMP LC996                   ; C98B
LC98E:
    LDA #$01                    ; C98E
    STA BallLost                ; C990
    JMP LC9A0                   ; C993
LC996:
    LDA #$01                    ; C996
    STA BallComingBack          ; C998
    LDA #$13                    ; C99B
    STA SndRequest              ; C99D
LC9A0:
    RTS                         ; C9A0
CheckBallHitsItem:
; box of half-size $0653 around the item at $0651/$0652 against the ball $0602/$0603; on a hit clear the item
    LDA ItemX                   ; C9A1
    SBC ItemHalfSize            ; C9A4
    STA ItemBoxLeft             ; C9A7
    LDA ItemX                   ; C9AA
    CLC                         ; C9AD
    ADC ItemHalfSize            ; C9AE
    STA ItemBoxRight            ; C9B1
    LDA ItemY                   ; C9B4
    CLC                         ; C9B7
    ADC ItemHalfSize            ; C9B8
    STA ItemBoxBottom           ; C9BB
    LDA ItemY                   ; C9BE
    SBC ItemHalfSize            ; C9C1
    STA ItemBoxTop              ; C9C4
    LDA BallX                   ; C9C7
    CMP ItemBoxLeft             ; C9CA
    BCS LC9D2                   ; C9CD
    JMP LCA7A                   ; C9CF
LC9D2:
    LDA BallX                   ; C9D2
    CMP ItemBoxRight            ; C9D5
    BCC LC9DD                   ; C9D8
    JMP LCA7A                   ; C9DA
LC9DD:
    LDA BallY                   ; C9DD
    CMP ItemBoxTop              ; C9E0
    BCS LC9E8                   ; C9E3
    JMP LCA7A                   ; C9E5
LC9E8:
    LDA BallY                   ; C9E8
    CMP ItemBoxBottom           ; C9EB
    BCC LC9F3                   ; C9EE
    JMP LCA7A                   ; C9F0
LC9F3:
    LDA #$00                    ; C9F3
    STA ItemX                   ; C9F5
    STA ItemY                   ; C9F8
    LDA #$00                    ; C9FB
    STA ItemShown               ; C9FD
    STA ItemDelay               ; CA00
; data region $2BCA03-$2BCA03 (code): bank 15E $CA03: the opcode of STA $065B at $CA03, the instruction after the decoded STA $0650 at $CA00; the next line holds its operand and the code after it. Its only read flag is the wrong-page dummy read of the taken BEQ $CB03 at $CAFD
    STA Unused065B              ; CA03
    LDA ItemKind                ; CA06
    CMP #$00                    ; CA09
    BNE LCA1A                   ; CA0B
    LDA #$11                    ; CA0D
    STA SndRequest              ; CA0F
    LDA #$01                    ; CA12
    STA PaddleSize              ; CA14
    JMP LCA7A                   ; CA17
LCA1A:
    LDA ItemKind                ; CA1A
    CMP #$01                    ; CA1D
    BNE LCA31                   ; CA1F
    LDA #$04                    ; CA21
    STA BallSpeedX              ; CA23
    STA BallSpeedY              ; CA26
    LDA #$12                    ; CA29
    STA SndRequest              ; CA2B
    JMP LCA7A                   ; CA2E
LCA31:
    LDA ItemKind                ; CA31
    CMP #$02                    ; CA34
    BNE LCA54                   ; CA36
    LDA #$10                    ; CA38
    STA SndRequest              ; CA3A
    LDA PointsPerHit            ; CA3D
    STA SavedPointsPerHit       ; CA40
    LDA #$C8                    ; CA43
    STA PointsPerHit            ; CA45
    JSR AddScore                ; CA48
    LDA SavedPointsPerHit       ; CA4B
    STA PointsPerHit            ; CA4E
    JMP LCA7A                   ; CA51
LCA54:
    LDA ItemKind                ; CA54
    CMP #$03                    ; CA57
    BNE LCA70                   ; CA59
    LDA #$02                    ; CA5B
    STA BallSpeedX              ; CA5D
    STA BallSpeedY              ; CA60
    LDA #$04                    ; CA63
    STA MoveInterval            ; CA65
    LDA #$12                    ; CA68
    STA SndRequest              ; CA6A
    JMP LCA7A                   ; CA6D
LCA70:
    LDA #$02                    ; CA70
    STA PaddleSize              ; CA72
    LDA #$11                    ; CA75
    STA SndRequest              ; CA77
LCA7A:
    RTS                         ; CA7A
; data region $2BCA7B-$2BCA7B (unused): bank 15E $CA7B: the opcode of LDA $0604 that begins the routine at $CA7B, which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 158-15F gives $CA7B. Its only read flag is the dummy read after the RTS at $CA7A
    .byte $AD
; data region $2BCA7C-$2BCABF (unused): rest of the routine at $CA7B that nothing calls: $061F = $0603 minus or plus $061E depending on the direction $0604 (0-3), RTS at $CABF; decodes cleanly; no JSR/JMP operand, word or immediate pair for it in banks 15D-15F
    .byte $04,$06,$C9,$00,$D0,$0C,$AD,$03,$06,$ED,$1E,$06,$8D,$1F,$06,$4C
    .byte $BF,$CA,$AD,$04,$06,$C9,$01,$D0,$0D,$AD,$03,$06,$18,$6D,$1E,$06
    .byte $8D,$1F,$06,$4C,$BF,$CA,$AD,$04,$06,$C9,$02,$D0,$0D,$AD,$03,$06
    .byte $18,$6D,$1E,$06,$8D,$1F,$06,$4C,$BF,$CA,$AD,$03,$06,$ED,$1E,$06
    .byte $8D,$1F,$06,$60
DrawScore:
; score divided down into decimal digits (by $64 = 100, ...), each digit drawn with DrawSpriteAt from the table at $D42A
    LDA #$64                    ; CAC0
    STA Divisor                 ; CAC2
    LDA Score                   ; CAC5
    PHA                         ; CAC8
    .byte $1A
    LDA Score+1                 ; CACA
    PHA                         ; CACD
    .byte $1A
    LDA Score+2                 ; CACF
    PHA                         ; CAD2
    .byte $1A
    LDA Score+3                 ; CAD4
    PHA                         ; CAD7
    LDA #$00                    ; CAD8
    STA ScoreMod100             ; CADA
    STA ScoreMod100+1           ; CADD
    LDY #$20                    ; CAE0
    CLC                         ; CAE2
    ROL Score                   ; CAE3
    ROL Score+1                 ; CAE6
    ROL Score+2                 ; CAE9
    ROL Score+3                 ; CAEC
LCAEF:
    ROL ScoreMod100             ; CAEF
    ROL ScoreMod100+1           ; CAF2
    BCS LCB0B                   ; CAF5
    LDA ScoreMod100+1           ; CAF7
    CMP Divisor+1               ; CAFA
    BEQ LCB03                   ; CAFD
    BCC LCB1E                   ; CAFF
    BCS LCB0B                   ; CB01
LCB03:
    LDA ScoreMod100             ; CB03
    CMP Divisor                 ; CB06
    BCC LCB1E                   ; CB09
LCB0B:
    LDA ScoreMod100             ; CB0B
    SBC Divisor                 ; CB0E
    STA ScoreMod100             ; CB11
    LDA ScoreMod100+1           ; CB14
    SBC Divisor+1               ; CB17
    STA ScoreMod100+1           ; CB1A
    SEC                         ; CB1D
LCB1E:
    ROL Score                   ; CB1E
    ROL Score+1                 ; CB21
    ROL Score+2                 ; CB24
    ROL Score+3                 ; CB27
    DEY                         ; CB2A
    BNE LCAEF                   ; CB2B
    LDA $8001                   ; CB2D
    LDA Score                   ; CB30
    STA ScoreHundreds           ; CB33
    PLA                         ; CB36
    STA Score+3                 ; CB37
    .byte $3A
    PLA                         ; CB3B
    STA Score+2                 ; CB3C
    .byte $3A
    PLA                         ; CB40
    STA Score+1                 ; CB41
    .byte $3A
    PLA                         ; CB45
    STA Score                   ; CB46
    LDA #$0A                    ; CB49
    STA Divisor                 ; CB4B
    LDA ScoreMod100             ; CB4E
    PHA                         ; CB51
    LDA #$00                    ; CB52
    STA ScoreOnes               ; CB54
    LDY #$10                    ; CB57
    CLC                         ; CB59
    ROL ScoreMod100             ; CB5A
    ROL ScoreMod100+1           ; CB5D
LCB60:
    ROL ScoreOnes               ; CB60
    BCS LCB6D                   ; CB63
    LDA ScoreOnes               ; CB65
    CMP Divisor                 ; CB68
    BCC LCB77                   ; CB6B
LCB6D:
    LDA ScoreOnes               ; CB6D
    SBC Divisor                 ; CB70
    STA ScoreOnes               ; CB73
    SEC                         ; CB76
LCB77:
    ROL ScoreMod100             ; CB77
    ROL ScoreMod100+1           ; CB7A
    DEY                         ; CB7D
    BNE LCB60                   ; CB7E
    LDA ScoreMod100             ; CB80
    STA ScoreTens               ; CB83
    PLA                         ; CB86
    STA ScoreMod100             ; CB87
    LDA ScoreHundreds           ; CB8A
    PHA                         ; CB8D
    LDA #$00                    ; CB8E
    STA ScoreHundredsDigit      ; CB90
    LDY #$10                    ; CB93
    CLC                         ; CB95
    ROL ScoreHundreds           ; CB96
    ROL ScoreHundreds+1         ; CB99
LCB9C:
    ROL ScoreHundredsDigit      ; CB9C
    BCS LCBA9                   ; CB9F
    LDA ScoreHundredsDigit      ; CBA1
    CMP Divisor                 ; CBA4
    BCC LCBB3                   ; CBA7
LCBA9:
    LDA ScoreHundredsDigit      ; CBA9
    SBC Divisor                 ; CBAC
    STA ScoreHundredsDigit      ; CBAF
    SEC                         ; CBB2
LCBB3:
    ROL ScoreHundreds           ; CBB3
    ROL ScoreHundreds+1         ; CBB6
    DEY                         ; CBB9
    BNE LCB9C                   ; CBBA
    LDA ScoreHundreds           ; CBBC
    STA ScoreThousands          ; CBBF
    PLA                         ; CBC2
    STA ScoreHundreds           ; CBC3
    LDA ScoreTenThousands       ; CBC6
    PHA                         ; CBC9
    LDA #$00                    ; CBCA
    STA ScoreHighDigit          ; CBCC
    LDY #$10                    ; CBCF
    CLC                         ; CBD1
    ROL ScoreTenThousands       ; CBD2
    ROL ScoreTenThousands+1     ; CBD5
LCBD8:
    ROL ScoreHighDigit          ; CBD8
    BCS LCBE5                   ; CBDB
    LDA ScoreHighDigit          ; CBDD
    CMP Divisor                 ; CBE0
    BCC LCBEF                   ; CBE3
LCBE5:
    LDA ScoreHighDigit          ; CBE5
    SBC Divisor                 ; CBE8
    STA ScoreHighDigit          ; CBEB
    SEC                         ; CBEE
LCBEF:
    ROL ScoreTenThousands       ; CBEF
    ROL ScoreTenThousands+1     ; CBF2
    DEY                         ; CBF5
    BNE LCBD8                   ; CBF6
    LDA ScoreTenThousands       ; CBF8
    STA ScoreHighQuotient       ; CBFB
    PLA                         ; CBFE
    STA ScoreTenThousands       ; CBFF
    LDY ScoreTens               ; CC02
    LDA LD42A,Y                 ; CC05
    LDX #$5C                    ; CC08
    LDY #$1B                    ; CC0A
    JSR DrawSpriteAt            ; CC0C
    LDY ScoreHundredsDigit      ; CC0F
    LDA LD42A,Y                 ; CC12
    LDX #$54                    ; CC15
    LDY #$1B                    ; CC17
    JSR DrawSpriteAt            ; CC19
    LDY ScoreThousands          ; CC1C
    LDA LD42A,Y                 ; CC1F
    LDX #$4C                    ; CC22
    LDY #$1B                    ; CC24
    JSR DrawSpriteAt            ; CC26
    LDY ScoreHighDigit          ; CC29
    LDA LD42A,Y                 ; CC2C
    LDX #$44                    ; CC2F
    LDY #$1B                    ; CC31
    JSR DrawSpriteAt            ; CC33
    RTS                         ; CC36
CheckBallBackInField:
; with $0641 set: once the ball is back inside the paddle line its flag ($063D-$0640) names, clears the flags and $0625/$0641 and AddScore
    LDA PointsPerHit+3          ; CC37
    CMP #$01                    ; CC3A
    BEQ LCC41                   ; CC3C
    JMP LCC6A                   ; CC3E
LCC41:
    LDA BallX                   ; CC41
    SBC BallRadius              ; CC44
    STA EdgeTempX               ; CC47
    LDA EdgeTempX               ; CC4A
    CMP PaddleLeftX             ; CC4D
    BCS LCC55                   ; CC50
    JMP LCD02                   ; CC52
LCC55:
    LDA #$00                    ; CC55
    STA PointsPerHit+3          ; CC57
    LDA #$00                    ; CC5A
    STA BallPastPaddle          ; CC5C
    LDA #$00                    ; CC5F
    STA BallComingBack          ; CC61
    JSR AddScore                ; CC64
    JMP LCD02                   ; CC67
LCC6A:
    LDA SideBehindFlags         ; CC6A
    CMP #$01                    ; CC6D
    BEQ LCC74                   ; CC6F
    JMP LCC9E                   ; CC71
LCC74:
    LDA BallX                   ; CC74
    CLC                         ; CC77
    ADC BallRadius              ; CC78
    STA EdgeTempX               ; CC7B
    LDA EdgeTempX               ; CC7E
    CMP PaddleRightX            ; CC81
    BCC LCC89                   ; CC84
    JMP LCD02                   ; CC86
LCC89:
    LDA #$00                    ; CC89
    STA SideBehindFlags         ; CC8B
    LDA #$00                    ; CC8E
    STA BallPastPaddle          ; CC90
    LDA #$00                    ; CC93
    STA BallComingBack          ; CC95
    JSR AddScore                ; CC98
    JMP LCD02                   ; CC9B
LCC9E:
    LDA SideBehindFlags+2       ; CC9E
    CMP #$01                    ; CCA1
    BEQ LCCA8                   ; CCA3
    JMP LCCD2                   ; CCA5
LCCA8:
    LDA BallY                   ; CCA8
    CLC                         ; CCAB
    ADC BallRadius              ; CCAC
    STA EdgeTempY               ; CCAF
    LDA EdgeTempY               ; CCB2
    CMP PaddleBottomY           ; CCB5
    BCC LCCBD                   ; CCB8
    JMP LCD02                   ; CCBA
LCCBD:
    LDA #$00                    ; CCBD
    STA SideBehindFlags+2       ; CCBF
    LDA #$00                    ; CCC2
    STA BallPastPaddle          ; CCC4
    LDA #$00                    ; CCC7
    STA BallComingBack          ; CCC9
    JSR AddScore                ; CCCC
    JMP LCD02                   ; CCCF
LCCD2:
    LDA SideBehindFlags+1       ; CCD2
    CMP #$01                    ; CCD5
    BEQ LCCDC                   ; CCD7
    JMP LCD02                   ; CCD9
LCCDC:
    LDA BallY                   ; CCDC
    SBC BallRadius              ; CCDF
    STA EdgeTempY               ; CCE2
    LDA EdgeTempY               ; CCE5
    CMP PaddleTopY              ; CCE8
    BCS LCCF0                   ; CCEB
    JMP LCD02                   ; CCED
LCCF0:
    LDA #$00                    ; CCF0
    STA SideBehindFlags+1       ; CCF2
    LDA #$00                    ; CCF5
    STA BallPastPaddle          ; CCF7
    LDA #$00                    ; CCFA
    STA BallComingBack          ; CCFC
    JSR AddScore                ; CCFF
LCD02:
    RTS                         ; CD02
UpdateItem:
; while $0658 = 1 draw the item at $0651/$0652; after a time ($065A, $0650 reaching $FE) remove it or place a new one at a random spot (RandomByte)
    LDA ItemShown               ; CD03
    CMP #$01                    ; CD06
    BEQ LCD0D                   ; CD08
    JMP LCD3D                   ; CD0A
LCD0D:
    LDY ItemKind                ; CD0D
    LDA LD434,Y                 ; CD10
    LDX ItemX                   ; CD13
    LDY ItemY                   ; CD16
    JSR DrawSpriteAt            ; CD19
    LDA ItemTime                ; CD1C
    CMP #$FE                    ; CD1F
    BCS LCD26                   ; CD21
    JMP LCDC8                   ; CD23
LCD26:
    LDA #$00                    ; CD26
    STA ItemShown               ; CD28
    LDA #$00                    ; CD2B
    STA ItemTime                ; CD2D
    LDA #$00                    ; CD30
    STA ItemDelay               ; CD32
    LDA #$00                    ; CD35
    STA ItemX                   ; CD37
    STA ItemY                   ; CD3A
LCD3D:
    LDA ItemDelay               ; CD3D
    CMP #$FE                    ; CD40
    BCS LCD47                   ; CD42
    JMP LCDC8                   ; CD44
LCD47:
    LDA #$00                    ; CD47
    STA ItemDelay               ; CD49
    JSR RandomByte              ; CD4C
    STA DivDividend             ; CD4F
    LDA #$00                    ; CD52
    STA ItemKind                ; CD54
    LDY #$10                    ; CD57
    CLC                         ; CD59
    ROL DivDividend             ; CD5A
    ROL DivDividend+1           ; CD5D
LCD60:
    ROL ItemKind                ; CD60
    BCS LCD6D                   ; CD63
    LDA ItemKind                ; CD65
    CMP ItemKinds               ; CD68
    BCC LCD77                   ; CD6B
LCD6D:
    LDA ItemKind                ; CD6D
    SBC ItemKinds               ; CD70
    STA ItemKind                ; CD73
    SEC                         ; CD76
LCD77:
    ROL DivDividend             ; CD77
    ROL DivDividend+1           ; CD7A
    DEY                         ; CD7D
    BNE LCD60                   ; CD7E
    JSR RandomByte              ; CD80
    STA DivDividend             ; CD83
    LDA #$00                    ; CD86
    STA ItemSpot                ; CD88
    LDY #$10                    ; CD8B
    CLC                         ; CD8D
    ROL DivDividend             ; CD8E
    ROL DivDividend+1           ; CD91
LCD94:
    ROL ItemSpot                ; CD94
    BCS LCDA1                   ; CD97
    LDA ItemSpot                ; CD99
    CMP ItemSpots               ; CD9C
    BCC LCDAB                   ; CD9F
LCDA1:
    LDA ItemSpot                ; CDA1
    SBC ItemSpots               ; CDA4
    STA ItemSpot                ; CDA7
    SEC                         ; CDAA
LCDAB:
    ROL DivDividend             ; CDAB
    ROL DivDividend+1           ; CDAE
    DEY                         ; CDB1
    BNE LCD94                   ; CDB2
    LDA #$01                    ; CDB4
    STA ItemShown               ; CDB6
    LDY ItemSpot                ; CDB9
    LDA LD439,Y                 ; CDBC
    STA ItemX                   ; CDBF
    LDA LD442,Y                 ; CDC2
    STA ItemY                   ; CDC5
LCDC8:
    RTS                         ; CDC8
DrawLifeHearts:
; when $067B is set: one 2x2 block (offset 0) per life $061D from PPU $0077 rightwards (EndFrame each), then blank blocks for the lives lost $0620 from $007B leftwards
    LDA HeartsRedraw            ; CDC9
    CMP #$01                    ; CDCC
    BEQ LCDD3                   ; CDCE
    JMP LCE71                   ; CDD0
LCDD3:
    LDA #$00                    ; CDD3
    STA HeartsRedraw            ; CDD5
    LDA #$00                    ; CDD8
    STA BlockSrc                ; CDDA
    LDA #$00                    ; CDDD
    STA BlockSrc+1              ; CDDF
    LDA #$77                    ; CDE2
    STA BlockPpuAddr            ; CDE4
    LDA #$00                    ; CDE7
    STA BlockPpuAddr+1          ; CDE9
    LDA #$02                    ; CDEC
    STA BlockWidth              ; CDEE
    LDA #$02                    ; CDF1
    STA BlockHeight             ; CDF3
LCDF6:
    INC HeartsDrawn             ; CDF6
    JSR EndFrame                ; CDF9
    JSR QueueScreenBlockFromVars; CDFC
    LDA HeartsDrawn             ; CDFF
    CMP Lives                   ; CE02
    BCS LCE1E                   ; CE05
    LDA BlockSrc                ; CE07
    CLC                         ; CE0A
    ADC BlockWidth              ; CE0B
    STA BlockSrc                ; CE0E
    LDA BlockPpuAddr            ; CE11
    CLC                         ; CE14
    ADC BlockWidth              ; CE15
    STA BlockPpuAddr            ; CE18
    JMP LCDF6                   ; CE1B
LCE1E:
    LDA LivesLost               ; CE1E
    CMP #$00                    ; CE21
    BEQ LCE71                   ; CE23
    LDA #$7B                    ; CE25
    STA BlockSrc                ; CE27
    LDA #$00                    ; CE2A
    STA BlockSrc+1              ; CE2C
    LDA #$7B                    ; CE2F
    STA BlockPpuAddr            ; CE31
    LDA #$00                    ; CE34
    STA BlockPpuAddr+1          ; CE36
    LDA #$02                    ; CE39
    STA BlockWidth              ; CE3B
    LDA #$02                    ; CE3E
    STA BlockHeight             ; CE40
    LDA LivesLost               ; CE43
    STA HeartLoopCount          ; CE46
LCE49:
    DEC HeartLoopCount          ; CE49
    JSR QueueScreenBlockFromVars; CE4C
    LDA HeartLoopCount          ; CE4F
    CMP #$00                    ; CE52
    BEQ LCE6B                   ; CE54
    LDA BlockSrc                ; CE56
    SBC BlockWidth              ; CE59
    STA BlockSrc                ; CE5C
    LDA BlockPpuAddr            ; CE5F
    SBC BlockWidth              ; CE62
    STA BlockPpuAddr            ; CE65
    JMP LCE49                   ; CE68
LCE6B:
    LDA Lives                   ; CE6B
    STA HeartLoopCount          ; CE6E
LCE71:
    RTS                         ; CE71
DrawPlayIcon:
; 2x2 stage block offset $0554 to PPU $004C (CopyScreenBlockStepwise); at round start and when the pause ends
    LDA #$54                    ; CE72
    STA BlockSrc                ; CE74
    LDA #$05                    ; CE77
    STA BlockSrc+1              ; CE79
    LDA #$4C                    ; CE7C
    STA BlockPpuAddr            ; CE7E
    LDA #$00                    ; CE81
    STA BlockPpuAddr+1          ; CE83
    LDA #$02                    ; CE86
    STA BlockWidth              ; CE88
    LDA #$02                    ; CE8B
    STA BlockHeight             ; CE8D
    LDA BlockSrc                ; CE90
    CLC                         ; CE93
    ADC BlockWidth              ; CE94
    STA BlockRowEnd             ; CE97
    LDA #$40                    ; CE9A
    STA BlockRowStride          ; CE9C
    JSR EndFrame                ; CE9F
    JSR CopyScreenBlockStepwise ; CEA2
    RTS                         ; CEA5
ErasePlayIcon:
; 2x2 stage block offset $004C back to PPU $004C; when pausing and after a lost ball
    LDA #$4C                    ; CEA6
    STA BlockSrc                ; CEA8
    LDA #$00                    ; CEAB
    STA BlockSrc+1              ; CEAD
    LDA #$4C                    ; CEB0
    STA BlockPpuAddr            ; CEB2
    LDA #$00                    ; CEB5
    STA BlockPpuAddr+1          ; CEB7
    LDA #$02                    ; CEBA
    STA BlockWidth              ; CEBC
    LDA #$02                    ; CEBF
    STA BlockHeight             ; CEC1
    LDA BlockSrc                ; CEC4
    CLC                         ; CEC7
    ADC BlockWidth              ; CEC8
    STA BlockRowEnd             ; CECB
    LDA #$40                    ; CECE
    STA BlockRowStride          ; CED0
    JSR EndFrame                ; CED3
    JSR CopyScreenBlockStepwise ; CED6
    RTS                         ; CED9
DrawLevelBlock:
; 4x2 stage block offset $04C0 to PPU $01CC (middle of the field), then the level $066D as two digit sprites at ($AA/$B0,$7C) (division by 10)
    LDA #$C0                    ; CEDA
    STA BlockSrc                ; CEDC
    LDA #$04                    ; CEDF
    STA BlockSrc+1              ; CEE1
    LDA #$CC                    ; CEE4
    STA BlockPpuAddr            ; CEE6
    LDA #$01                    ; CEE9
    STA BlockPpuAddr+1          ; CEEB
    LDA #$04                    ; CEEE
    STA BlockWidth              ; CEF0
    LDA #$02                    ; CEF3
    STA BlockHeight             ; CEF5
    LDA BlockSrc                ; CEF8
    CLC                         ; CEFB
    ADC BlockWidth              ; CEFC
    STA BlockRowEnd             ; CEFF
    LDA #$40                    ; CF02
    STA BlockRowStride          ; CF04
    JSR EndFrame                ; CF07
    JSR CopyScreenBlockStepwise ; CF0A
    JSR JmpClrACTFun            ; CF0D
    LDA #$0A                    ; CF10
    STA Divisor                 ; CF12
    LDA Level                   ; CF15
    PHA                         ; CF18
    LDA #$00                    ; CF19
    STA LevelOnes               ; CF1B
    LDY #$10                    ; CF1E
    CLC                         ; CF20
    ROL Level                   ; CF21
    ROL LevelHi                 ; CF24
LCF27:
    ROL LevelOnes               ; CF27
    BCS LCF34                   ; CF2A
    LDA LevelOnes               ; CF2C
    CMP Divisor                 ; CF2F
    BCC LCF3E                   ; CF32
LCF34:
    LDA LevelOnes               ; CF34
    SBC Divisor                 ; CF37
    STA LevelOnes               ; CF3A
    SEC                         ; CF3D
LCF3E:
    ROL Level                   ; CF3E
    ROL LevelHi                 ; CF41
    DEY                         ; CF44
    BNE LCF27                   ; CF45
    LDA Level                   ; CF47
    STA LevelTens               ; CF4A
    PLA                         ; CF4D
    STA Level                   ; CF4E
    LDA LevelTens               ; CF51
    CMP #$00                    ; CF54
    BEQ LCF65                   ; CF56
    LDY LevelTens               ; CF58
    LDA LD42A,Y                 ; CF5B
    LDX #$B0                    ; CF5E
    LDY #$7C                    ; CF60
    JSR DrawSpriteAt            ; CF62
LCF65:
    LDY LevelOnes               ; CF65
    LDA LD42A,Y                 ; CF68
    LDX #$AA                    ; CF6B
    LDY #$7C                    ; CF6D
    JSR DrawSpriteAt            ; CF6F
    JSR EndFrame                ; CF72
    RTS                         ; CF75
RestoreCenterBlock:
; 4x2 stage block offset $01CC back to PPU $01CC (CopyScreenBlockStepwise)
    LDA #$CC                    ; CF76
    STA BlockSrc                ; CF78
    LDA #$01                    ; CF7B
    STA BlockSrc+1              ; CF7D
    LDA #$CC                    ; CF80
    STA BlockPpuAddr            ; CF82
    LDA #$01                    ; CF85
    STA BlockPpuAddr+1          ; CF87
    LDA #$04                    ; CF8A
    STA BlockWidth              ; CF8C
    LDA #$02                    ; CF8F
    STA BlockHeight             ; CF91
    LDA BlockSrc                ; CF94
    CLC                         ; CF97
    ADC BlockWidth              ; CF98
    STA BlockRowEnd             ; CF9B
    LDA #$40                    ; CF9E
    STA BlockRowStride          ; CFA0
    JSR EndFrame                ; CFA3
    JSR CopyScreenBlockStepwise ; CFA6
    RTS                         ; CFA9
DrawLevelUpBlock:
; 4x2 stage block offset $04C8 to PPU $01CC
    LDA #$C8                    ; CFAA
    STA BlockSrc                ; CFAC
    LDA #$04                    ; CFAF
    STA BlockSrc+1              ; CFB1
    LDA #$CC                    ; CFB4
    STA BlockPpuAddr            ; CFB6
    LDA #$01                    ; CFB9
    STA BlockPpuAddr+1          ; CFBB
    LDA #$04                    ; CFBE
    STA BlockWidth              ; CFC0
    LDA #$02                    ; CFC3
    STA BlockHeight             ; CFC5
    LDA BlockSrc                ; CFC8
    CLC                         ; CFCB
    ADC BlockWidth              ; CFCC
    STA BlockRowEnd             ; CFCF
    LDA #$40                    ; CFD2
    STA BlockRowStride          ; CFD4
    JSR EndFrame                ; CFD7
    JSR CopyScreenBlockStepwise ; CFDA
    RTS                         ; CFDD
RestoreCenterBlock_2:
; same code as RestoreCenterBlock
    LDA #$CC                    ; CFDE
    STA BlockSrc                ; CFE0
    LDA #$01                    ; CFE3
    STA BlockSrc+1              ; CFE5
    LDA #$CC                    ; CFE8
    STA BlockPpuAddr            ; CFEA
    LDA #$01                    ; CFED
    STA BlockPpuAddr+1          ; CFEF
    LDA #$04                    ; CFF2
    STA BlockWidth              ; CFF4
    LDA #$02                    ; CFF7
    STA BlockHeight             ; CFF9
    LDA BlockSrc                ; CFFC
    CLC                         ; CFFF
    ADC BlockWidth              ; D000
    STA BlockRowEnd             ; D003
    LDA #$40                    ; D006
    STA BlockRowStride          ; D008
    JSR EndFrame                ; D00B
    JSR CopyScreenBlockStepwise ; D00E
    RTS                         ; D011
DrawFailBlock:
; 4x2 stage block offset $04D0 to PPU $01CC; called by PlayFailSequence
    LDA #$D0                    ; D012
    STA BlockSrc                ; D014
    LDA #$04                    ; D017
    STA BlockSrc+1              ; D019
    LDA #$CC                    ; D01C
    STA BlockPpuAddr            ; D01E
    LDA #$01                    ; D021
    STA BlockPpuAddr+1          ; D023
    LDA #$04                    ; D026
    STA BlockWidth              ; D028
    LDA #$02                    ; D02B
    STA BlockHeight             ; D02D
    LDA BlockSrc                ; D030
    CLC                         ; D033
    ADC BlockWidth              ; D034
    STA BlockRowEnd             ; D037
    LDA #$40                    ; D03A
    STA BlockRowStride          ; D03C
    JSR EndFrame                ; D03F
    JSR CopyScreenBlockStepwise ; D042
    LDA BlockRowStride          ; D045
    SBC BlockWidth              ; D048
    STA BlockRowStep            ; D04B
    RTS                         ; D04E
RestoreFailBlock:
; 4x2 stage block offset $01CC back to PPU $01CC, then again at the position moved on by $064B
    LDA #$CC                    ; D04F
    STA BlockSrc                ; D051
    LDA #$01                    ; D054
    STA BlockSrc+1              ; D056
    LDA #$CC                    ; D059
    STA BlockPpuAddr            ; D05B
    LDA #$01                    ; D05E
    STA BlockPpuAddr+1          ; D060
    LDA #$04                    ; D063
    STA BlockWidth              ; D065
    LDA #$02                    ; D068
    STA BlockHeight             ; D06A
    LDA BlockSrc                ; D06D
    CLC                         ; D070
    ADC BlockWidth              ; D071
    STA BlockRowEnd             ; D074
    LDA #$40                    ; D077
    STA BlockRowStride          ; D079
    JSR EndFrame                ; D07C
    JSR CopyScreenBlockStepwise ; D07F
    LDA BlockRowStride          ; D082
    SBC BlockWidth              ; D085
    STA BlockRowStep            ; D088
    LDA BlockSrc                ; D08B
    CLC                         ; D08E
    ADC BlockRowStep            ; D08F
    STA BlockSrc                ; D092
    LDA BlockSrc+1              ; D095
    ADC BlockRowStepHi          ; D098
    STA BlockSrc+1              ; D09B
    LDA BlockPpuAddr            ; D09E
    CLC                         ; D0A1
    ADC BlockRowStep            ; D0A2
    STA BlockPpuAddr            ; D0A5
    LDA BlockPpuAddr+1          ; D0A8
    ADC BlockRowStepHi          ; D0AB
    STA BlockPpuAddr+1          ; D0AE
    LDA BlockSrc                ; D0B1
    CLC                         ; D0B4
    ADC BlockWidth              ; D0B5
    STA BlockRowEnd             ; D0B8
    JSR EndFrame                ; D0BB
    JSR CopyScreenBlockStepwise ; D0BE
    RTS                         ; D0C1
DrawPauseBlock:
; 4x2 stage block offset $0540 to PPU $01CC; called by CheckPause
    LDA #$40                    ; D0C2
    STA BlockSrc                ; D0C4
    LDA #$05                    ; D0C7
    STA BlockSrc+1              ; D0C9
    LDA #$CC                    ; D0CC
    STA BlockPpuAddr            ; D0CE
    LDA #$01                    ; D0D1
    STA BlockPpuAddr+1          ; D0D3
    LDA #$04                    ; D0D6
    STA BlockWidth              ; D0D8
    LDA #$02                    ; D0DB
    STA BlockHeight             ; D0DD
    LDA BlockSrc                ; D0E0
    CLC                         ; D0E3
    ADC BlockWidth              ; D0E4
    STA BlockRowEnd             ; D0E7
    LDA #$40                    ; D0EA
    STA BlockRowStride          ; D0EC
    JSR EndFrame                ; D0EF
    JSR CopyScreenBlockStepwise ; D0F2
    RTS                         ; D0F5
RestoreCenterBlock_3:
; 4x2 stage block offset $01CC back to PPU $01CC; called when the pause ends
    LDA #$CC                    ; D0F6
    STA BlockSrc                ; D0F8
    LDA #$01                    ; D0FB
    STA BlockSrc+1              ; D0FD
    LDA #$CC                    ; D100
    STA BlockPpuAddr            ; D102
    LDA #$01                    ; D105
    STA BlockPpuAddr+1          ; D107
    LDA #$04                    ; D10A
    STA BlockWidth              ; D10C
    LDA #$02                    ; D10F
    STA BlockHeight             ; D111
    LDA BlockSrc                ; D114
    CLC                         ; D117
; data region $2BD118-$2BD118 (code): bank 15E $D118: the opcode of ADC $0644 at $D118, the instruction after the decoded CLC at $D117; the next line holds its operand and the code after it. Its only read flag is the wrong-page dummy read of the taken BCS $D218 at $D1FC
    ADC BlockWidth              ; D118
    STA BlockRowEnd             ; D11B
    LDA #$40                    ; D11E
    STA BlockRowStride          ; D120
    JSR EndFrame                ; D123
    JSR CopyScreenBlockStepwise ; D126
    RTS                         ; D129
DrawAllLevelsBlock:
; 6x2 stage block offset $0548 to PPU $01CA
    LDA #$48                    ; D12A
    STA BlockSrc                ; D12C
    LDA #$05                    ; D12F
    STA BlockSrc+1              ; D131
    LDA #$CA                    ; D134
    STA BlockPpuAddr            ; D136
    LDA #$01                    ; D139
    STA BlockPpuAddr+1          ; D13B
    LDA #$06                    ; D13E
    STA BlockWidth              ; D140
    LDA #$02                    ; D143
    STA BlockHeight             ; D145
    LDA BlockSrc                ; D148
    CLC                         ; D14B
    ADC BlockWidth              ; D14C
    STA BlockRowEnd             ; D14F
    LDA #$40                    ; D152
    STA BlockRowStride          ; D154
    JSR EndFrame                ; D157
    JSR CopyScreenBlockStepwise ; D15A
    RTS                         ; D15D
; data region $2BD15E-$2BD164 (unused): start of the block routine at $D15E that nothing calls (BlockSrc and BlockPpuAddr $01CA, size 6 x 2, then CopyScreenBlockStepwise; its later bytes $D165-$D191 are identified as a copy of the same code elsewhere), like the live RestoreCenterBlock routines; no JSR/JMP operand, word or immediate pair for it in banks 15D-15F
    .byte $A9,$CA,$8D,$42,$06,$A9,$01,$8D,$43,$06,$A9,$CA,$8D,$46,$06,$A9
    .byte $01,$8D,$47,$06,$A9,$06,$8D,$44,$06,$A9,$02,$8D,$45,$06,$AD,$42
    .byte $06,$18,$6D,$44,$06,$8D,$4D,$06,$A9,$40,$8D,$4F,$06,$20,$05,$EA
    .byte $20,$92,$D1,$60
CopyScreenBlockStepwise:
; QueueScreenBlockTwice and EndFrame, moving the source/target ($0642/$0646) by the block width until $064D, then a second pass
    JSR QueueScreenBlockTwice   ; D192
    JSR EndFrame                ; D195
    LDA BlockSrc                ; D198
    CMP BlockRowEnd             ; D19B
    BCS LD1BA                   ; D19E
    LDA BlockSrc                ; D1A0
    CLC                         ; D1A3
    ADC BlockWidth              ; D1A4
    STA BlockSrc                ; D1A7
    LDA BlockPpuAddr            ; D1AA
    CLC                         ; D1AD
    ADC BlockWidth              ; D1AE
    STA BlockPpuAddr            ; D1B1
    JSR EndFrame                ; D1B4
    JMP CopyScreenBlockStepwise ; D1B7
LD1BA:
    LDA BlockRowStride          ; D1BA
    SBC BlockWidth              ; D1BD
    STA BlockRowStep            ; D1C0
    LDA BlockSrc                ; D1C3
    CLC                         ; D1C6
    ADC BlockRowStep            ; D1C7
    STA BlockSrc                ; D1CA
    LDA BlockSrc+1              ; D1CD
    ADC BlockRowStepHi          ; D1D0
    STA BlockSrc+1              ; D1D3
    LDA BlockPpuAddr            ; D1D6
    CLC                         ; D1D9
    ADC BlockRowStep            ; D1DA
    STA BlockPpuAddr            ; D1DD
    LDA BlockPpuAddr+1          ; D1E0
    ADC BlockRowStepHi          ; D1E3
    STA BlockPpuAddr+1          ; D1E6
    LDA BlockSrc                ; D1E9
    CLC                         ; D1EC
    ADC BlockWidth              ; D1ED
    STA BlockRowEnd2            ; D1F0
LD1F3:
    JSR QueueScreenBlockTwice   ; D1F3
    LDA BlockSrc                ; D1F6
    CMP BlockRowEnd2            ; D1F9
    BCS LD218                   ; D1FC
    LDA BlockSrc                ; D1FE
    CLC                         ; D201
    ADC BlockWidth              ; D202
    STA BlockSrc                ; D205
    LDA BlockPpuAddr            ; D208
    CLC                         ; D20B
    ADC BlockWidth              ; D20C
    STA BlockPpuAddr            ; D20F
    JSR EndFrame                ; D212
    JMP LD1F3                   ; D215
LD218:
    RTS                         ; D218
QueueScreenBlockFromVars:
; QueueScreenBlock with source $0642/$0643, PPU address $0646/$0647, size $0644 x $0645
    LDA BlockSrc                ; D219
    STA $04                     ; D21C
    LDA BlockSrc+1              ; D21E
    STA $05                     ; D221
    LDA BlockPpuAddr            ; D223
    STA $02                     ; D226
    LDA BlockPpuAddr+1          ; D228
    STA $03                     ; D22B
    LDA BlockWidth              ; D22D
    STA $06                     ; D230
    LDA BlockHeight             ; D232
    STA $07                     ; D235
    JSR QueueScreenBlock        ; D237
    RTS                         ; D23A
QueueScreenBlockTwice:
; QueueScreenBlock and QueueScreenBlock_2 with the same parameters ($0642-$0647)
    LDA BlockSrc                ; D23B
    STA $04                     ; D23E
    LDA BlockSrc+1              ; D240
    STA $05                     ; D243
    LDA BlockPpuAddr            ; D245
    STA $02                     ; D248
    LDA BlockPpuAddr+1          ; D24A
    STA $03                     ; D24D
    LDA BlockWidth              ; D24F
    STA $06                     ; D252
    LDA BlockHeight             ; D254
    STA $07                     ; D257
    JSR QueueScreenBlock        ; D259
    LDA BlockSrc                ; D25C
    STA $04                     ; D25F
    LDA BlockSrc+1              ; D261
    STA $05                     ; D264
    LDA BlockPpuAddr            ; D266
    STA $02                     ; D269
    LDA BlockPpuAddr+1          ; D26B
    STA $03                     ; D26E
    LDA BlockWidth              ; D270
    STA $06                     ; D273
    LDA BlockHeight             ; D275
    STA $07                     ; D278
    JSR QueueScreenBlock_2      ; D27A
    RTS                         ; D27D
RandomByte:
; $060D += 1; $060F = ($060F - $060D) * 5 (with carry); returns it in A
    INC RandomStep              ; D27E
    LDA RandomValue             ; D281
    SBC RandomStep              ; D284
    PHA                         ; D287
    ASL A                       ; D288
    ASL A                       ; D289
    STA $0F                     ; D28A
    PLA                         ; D28C
    ROL A                       ; D28D
    CLC                         ; D28E
    ADC $0F                     ; D28F
    STA RandomValue             ; D291
    RTS                         ; D294
CopyTopRowBlocks:
; two 4x2 stage blocks, offsets $08 and $0C to PPU $0000 and $0004 (QueueScreenBlockFromVars), then EndFrame; when $0649 is set (game or round reset)
    LDA #$08                    ; D295
    STA BlockSrc                ; D297
    LDA #$00                    ; D29A
    STA BlockSrc+1              ; D29C
    LDA #$00                    ; D29F
    STA BlockPpuAddr            ; D2A1
    LDA #$00                    ; D2A4
    STA BlockPpuAddr+1          ; D2A6
    LDA #$04                    ; D2A9
    STA BlockWidth              ; D2AB
    LDA #$02                    ; D2AE
    STA BlockHeight             ; D2B0
LD2B3:
    JSR QueueScreenBlockFromVars; D2B3
    LDA BlockSrc                ; D2B6
    CLC                         ; D2B9
    ADC #$04                    ; D2BA
    STA BlockSrc                ; D2BC
    LDA BlockPpuAddr            ; D2BF
    CLC                         ; D2C2
    ADC #$04                    ; D2C3
    STA BlockPpuAddr            ; D2C5
    LDA BlockSrc                ; D2C8
    CMP #$10                    ; D2CB
    BCC LD2B3                   ; D2CD
    JSR EndFrame                ; D2CF
    RTS                         ; D2D2
SetBallSpeedYFromPaddle:
; offset of the ball Y from the side paddle ($0603 - $0617) picks the Y speed $0601 (1, 2 or 4, by $0678)
    LDA BallY                   ; D2D3
    SBC PaddleLeftY             ; D2D6
    STA EdgeTempY               ; D2D9
    LDA PaddleSize              ; D2DC
    CMP #$00                    ; D2DF
    BNE LD304                   ; D2E1
    LDA EdgeTempY               ; D2E3
    CMP #$10                    ; D2E6
    BCS LD2F2                   ; D2E8
    LDA #$01                    ; D2EA
    STA BallSpeedY              ; D2EC
    JMP LD34A                   ; D2EF
LD2F2:
    LDA EdgeTempY               ; D2F2
    CMP #$20                    ; D2F5
    BCS LD2FC                   ; D2F7
    JMP LD34A                   ; D2F9
LD2FC:
    LDA #$04                    ; D2FC
    STA BallSpeedY              ; D2FE
    JMP LD34A                   ; D301
LD304:
    LDA PaddleSize              ; D304
    CMP #$01                    ; D307
    BNE LD32C                   ; D309
    LDA EdgeTempY               ; D30B
    CMP #$10                    ; D30E
    BCS LD31A                   ; D310
    LDA #$02                    ; D312
    STA BallSpeedY              ; D314
    JMP LD34A                   ; D317
LD31A:
    LDA EdgeTempY               ; D31A
    CMP #$20                    ; D31D
    BCS LD324                   ; D31F
    JMP LD34A                   ; D321
LD324:
    LDA #$04                    ; D324
    STA BallSpeedY              ; D326
    JMP LD34A                   ; D329
LD32C:
    LDA EdgeTempY               ; D32C
    CMP #$0B                    ; D32F
    BCS LD33B                   ; D331
    LDA #$02                    ; D333
    STA BallSpeedY              ; D335
    JMP LD34A                   ; D338
LD33B:
    LDA EdgeTempY               ; D33B
    CMP #$15                    ; D33E
    BCS LD345                   ; D340
    JMP LD34A                   ; D342
LD345:
    LDA #$04                    ; D345
    STA BallSpeedY              ; D347
LD34A:
    RTS                         ; D34A
SetBallSpeedXFromPaddle:
; offset of the ball X from the top/bottom paddle ($0602 - $0612) picks the X speed $0600
    LDA BallX                   ; D34B
    SBC PaddleTopX              ; D34E
    STA EdgeTempX               ; D351
    LDA PaddleSize              ; D354
    CMP #$00                    ; D357
    BNE LD37C                   ; D359
    LDA EdgeTempX               ; D35B
    CMP #$10                    ; D35E
    BCS LD36A                   ; D360
    LDA #$04                    ; D362
    STA BallSpeedX              ; D364
    JMP LD3C2                   ; D367
LD36A:
    LDA EdgeTempX               ; D36A
    CMP #$20                    ; D36D
    BCS LD374                   ; D36F
    JMP LD3C2                   ; D371
LD374:
    LDA #$02                    ; D374
    STA BallSpeedX              ; D376
    JMP LD3C2                   ; D379
LD37C:
    LDA PaddleSize              ; D37C
    CMP #$01                    ; D37F
    BNE LD3A4                   ; D381
    LDA EdgeTempX               ; D383
    CMP #$10                    ; D386
    BCS LD392                   ; D388
    LDA #$04                    ; D38A
    STA BallSpeedX              ; D38C
    JMP LD3C2                   ; D38F
LD392:
    LDA EdgeTempX               ; D392
    CMP #$20                    ; D395
    BCS LD39C                   ; D397
    JMP LD3C2                   ; D399
LD39C:
    LDA #$02                    ; D39C
    STA BallSpeedX              ; D39E
    JMP LD3C2                   ; D3A1
LD3A4:
    LDA EdgeTempX               ; D3A4
    CMP #$0B                    ; D3A7
    BCS LD3B3                   ; D3A9
    LDA #$04                    ; D3AB
    STA BallSpeedX              ; D3AD
    JMP LD3C2                   ; D3B0
LD3B3:
    LDA EdgeTempX               ; D3B3
    CMP #$15                    ; D3B6
    BCS LD3BD                   ; D3B8
    JMP LD3C2                   ; D3BA
LD3BD:
    LDA #$02                    ; D3BD
    STA BallSpeedX              ; D3BF
LD3C2:
    RTS                         ; D3C2
ResetRound:
; ball back to ($80,$86), item and flags cleared, $060E = 1 (round start), paddle limits $0679/$067A reset
    LDA #$80                    ; D3C3
    STA BallX                   ; D3C5
    LDA #$86                    ; D3C8
    STA BallY                   ; D3CA
    LDA #$00                    ; D3CD
    STA ItemX                   ; D3CF
    STA ItemY                   ; D3D2
    LDA #$01                    ; D3D5
    STA RoundStart              ; D3D7
    LDA #$00                    ; D3DA
    STA BallLost                ; D3DC
    LDA #$00                    ; D3DF
    STA BallPastPaddle          ; D3E1
    LDA #$00                    ; D3E4
    STA ItemShown               ; D3E6
    LDA #$00                    ; D3E9
    STA ItemDelay               ; D3EB
    LDA #$30                    ; D3EE
    STA PaddleLength            ; D3F0
    LDA #$C0                    ; D3F3
    STA PaddleMaxX              ; D3F5
    LDA #$A8                    ; D3F8
    STA PaddleMaxY              ; D3FA
    LDA #$01                    ; D3FD
    STA SequenceEnabled         ; D3FF
    LDA #$00                    ; D402
    STA PaddleSize              ; D404
    LDA #$01                    ; D407
    STA RedrawTopRow            ; D409
    LDA #$02                    ; D40C
    STA MoveInterval            ; D40E
    RTS                         ; D411
LD412:
; data region $2BD412-$2BD412 (table): bank 15E $D412: entry 0 ($00) of the first of the four 4-entry ball sprite tables ($D412/$D416/$D41A/$D41E, chosen by BallSprites), read by LDA $D412,Y at $C342 with Y = BallAnimFrame $0608 (0-3: INC at $C278, reset to 0 at $C284 when it reaches 4); entries 1-3 were read in recordings. Its own read flag is also the dummy read after the RTS at $D411
    .byte $00,$01,$02,$03
LD416:
    .byte $04,$05,$06,$07
LD41A:
    .byte $08,$09,$0A,$0B
LD41E:
    .byte $0C,$0D,$0E,$0F
; data region $2BD422-$2BD429 (unused): bank 15E $D422-$D429: two more 4-entry byte tables ($01 $02 $03 $04 and $01 $01 $02 $02) in the game's data block, between the four ball sprite tables $D412/$D416/$D41A/$D41E (four frames each, chosen by BallSprites, indexed by BallAnimFrame) and the digit sprite table $D42A. Certain: nothing reads them. The only operands that could reach them are LDA $D412,Y / $D416,Y / $D41A,Y / $D41E,Y at $C342/$C352/$C362/$C36B, all with Y = BallAnimFrame, which is 0-3 (its only stores are the INC at $C278 with the reset to 0 at 4 at $C27B-$C284 and the RAM clear at $FDE1-$FDFA), so the last byte read is $D421; no absolute operand, data word or lo/hi immediate pair in banks 158-15F gives $D422-$D429, and no recording reads them. Inferred: what they held; the values (1-4 and 1-2) are those of the ball speeds BallSpeedX/BallSpeedY (1-4, set from immediates at $C20B-$C212 and $D2EA-$D3BF) and four entries fit the four ball directions, so they look like two 4-entry speed tables that the final code replaced with immediates
    .byte $01,$02,$03,$04,$01,$01,$02,$02
LD42A:
    .byte $1C,$1D,$1E,$1F,$20,$21,$22,$23,$24
; data region $2BD433-$2BD433 (table): entry 9 of the 10-entry digit sprite table $D42A, read by DrawScore with each decimal digit (0-9) of the score
    .byte $25
LD434:
    .byte $26
; data region $2BD435-$2BD438 (table): entries 1-4 of the item sprite table $D434, read by UpdateItem (LDA $D434,Y at $CD10) with Y = ItemKind, RandomByte mod ItemKinds (5)
    .byte $27,$28,$29,$2A
LD439:
; data region $2BD439-$2BD441 (table): item X position table at $D439, 9 entries indexed by $0656 = RandomByte remainder mod $0659 (9, set at $C0FF; division loop $CD8B-$CDA7), read by LDA $D439,Y at $CDBC
    .byte $5A,$7E,$A6,$5E,$80,$A2,$60,$88,$98
LD442:
; data region $2BD442-$2BD44A (table): item Y position table at $D442, 9 entries indexed by $0656 (RandomByte mod 9, see $D439), read by LDA $D442,Y at $CDC2
    .byte $78,$7A,$7C,$96,$88,$8F,$AA,$A6,$A0
LD44B:
    .byte $0F
; data region $2BD44C-$2BD453 (table): level-up score threshold table at $D44B, 9 entries indexed by $066C (0 at $C128, +1 with the level $066D at $C39B; at level 10 the game ends, so 0-8), read by LDA $D44B,Y at $C37D
    .byte $1E,$32,$50,$78,$01,$02,$04,$08
LD454:
; data region $2BD454-$2BD459 (table): six launch bytes pushed before the return-to-menu stub (LDA $D454,Y ... with Y = $00 set at $D45A)
    .byte $00
LD455:
    .byte $00
LD456:
    .byte $00
LD457:
    .byte $00
LD458:
    .byte $00
LD459:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; D45A
    CLD                         ; D45C
    SEI                         ; D45D
    LDX #$FF                    ; D45E
    TXS                         ; D460
    LDA #$00                    ; D461
    STA PPUCTRL                 ; D463
    STA PPUMASK                 ; D466
    STA PPUSCROLL               ; D469
    STA PPUSCROLL               ; D46C
    STA VT_TIMER_IRQOFF         ; D46F
    LDA #$00                    ; D472
    STA SND_CHN                 ; D474
    LDA #$C0                    ; D477
    STA JOY2                    ; D479
LD47C:
    LDA PPUSTATUS               ; D47C
    BMI LD47C                   ; D47F
LD481:
    LDA PPUSTATUS               ; D481
    BPL LD481                   ; D484
    LDA #$3F                    ; D486
    STA PPUADDR                 ; D488
    LDA #$00                    ; D48B
    STA PPUADDR                 ; D48D
    LDX #$00                    ; D490
LD492:
    LDA #$0E                    ; D492
    STA PPUDATA                 ; D494
    INX                         ; D497
    BNE LD492                   ; D498
    TYA                         ; D49A
    PHA                         ; D49B
    LDA LD454,Y                 ; D49C
    PHA                         ; D49F
    LDA LD455,Y                 ; D4A0
    PHA                         ; D4A3
    LDA LD456,Y                 ; D4A4
    PHA                         ; D4A7
    LDA LD457,Y                 ; D4A8
    PHA                         ; D4AB
    LDA LD458,Y                 ; D4AC
    PHA                         ; D4AF
    LDA LD459,Y                 ; D4B0
    PHA                         ; D4B3
    LDX #$00                    ; D4B4
LD4B6:
    LDA LD4C8,X                 ; D4B6
    STA MapRowStrip,X           ; D4B9
    INX                         ; D4BC
    TXA                         ; D4BD
    CLC                         ; D4BE
    ADC #$C8                    ; D4BF
    CMP #$F4                    ; D4C1
    BNE LD4B6                   ; D4C3
    JMP MapRowStrip             ; D4C5
LD4C8:
; data region $2BD4C8-$2BD4F3 (code): return-to-menu stub: 44 bytes copied to $0100 by the loop at $D4B4 (X = 0 to $2B, LDA $D4C8,X) and run there by JMP $0100
    PLA                         ; D4C8
    STA VT_OUTERBANK            ; D4C9
    PLA                         ; D4CC
    STA VT_PRG_SIZE             ; D4CD
    PLA                         ; D4D0
    STA VT_PRG_MIDDLE           ; D4D1
    SEC                         ; D4D4
    SBC #$02                    ; D4D5
    STA VT_PRG_C000             ; D4D7
    SEC                         ; D4DA
    SBC #$01                    ; D4DB
    STA VT_PRG_A000             ; D4DD
    SEC                         ; D4E0
    SBC #$01                    ; D4E1
    STA VT_PRG_8000             ; D4E3
    PLA                         ; D4E6
    STA VT_CHR_MASK             ; D4E7
    PLA                         ; D4EA
    STA VT_CHR_VA18             ; D4EB
    LDX #$FF                    ; D4EE
    TXS                         ; D4F0
    JMP (LFFFC)                 ; D4F1
    .incbin "baserom.bin", $2BD4F4, $0B0C   ; never accessed in recorded play
