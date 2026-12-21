; Drop and Stock -- bank $18E, file $31C000-$31DFFF, CPU $C000-$DFFF
; code 5492 bytes, CPU data 551, graphics 0, untouched 3562
.segment "BANK_18E"

    .byte $06
LC001:
    .addr LC005                 ; C001
    .addr LC091                 ; C003
LC005:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LC011                 ; C00F
LC011:
    .byte $16,$00,$17,$00,$27,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $07,$00,$1D,$00,$06,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC091:
    .byte $01,$02,$20,$0F,$04,$06,$00,$00,$02,$00
    .addr LC09D                 ; C09B
LC09D:
    .byte $13,$00,$05,$00,$36,$00,$2A,$00,$13,$00,$26,$00,$22,$00,$35,$00
    .byte $13,$00,$0C,$00,$10,$00,$20,$00,$13,$00,$17,$00,$27,$00,$22,$00
    .byte $1A,$00,$15,$00,$38,$00,$0E,$00,$36,$00,$05,$00,$15,$00,$0E,$00
    .byte $02,$00,$01,$00,$11,$00,$03,$00,$15,$00,$0E,$00,$36,$00,$30,$00
    .byte $22,$00,$26,$00,$30,$00,$0E,$00,$10,$00,$1C,$00,$0B,$00,$2D,$00
    .byte $12,$00,$21,$00,$2C,$00,$30,$00,$0C,$00,$0B,$00,$1A,$00,$2A,$00
    .byte $0E,$00,$0E,$00
LC101:
    .byte $0E
LC102:
    .byte $00,$0E,$00,$0C,$00,$38,$00,$1A,$00,$2A,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$06,$00,$35,$00,$37,$00,$38,$00
LC11D:
; data region $31C11D-$31C126 (unused): map table in LoadMap's format: one pointer ($C11F) and the map record it points at (map bank 1, graphics bits $12, header pointer $8001, then the words $9000 and $9001), read only by LoadMap ($EB3C, LDA $C11D,Y at $EB5E), whose only caller is the JSR at $E4D8 in the never-run library routine $E4BB (STA MapNumber, camera to map position, LoadMap), which nothing calls (no JSR/JMP operand or pointer for $E4BB in banks 188-18F)
    .addr LC11F                 ; C11D
LC11F:
    .byte $01,$12
    .addr $8001                 ; C121
    .byte $00,$90,$01,$90
StartGame:
; clears $0800-$08FE, $0900-$09FE and $0A00-$0AFE, runs RunGame, and starts over; called from MainLoop
    LDA #$FE                    ; C127
    STA SndRequest              ; C129
    LDA #$48                    ; C12C
    STA Reg2010_Shadow          ; C12E
    LDA #$00                    ; C130
    JSR SetSprites8x16          ; C132
    STA Reg4106_Shadow          ; C135
    LDA #$0D                    ; C137
    STA AddrA000Bank            ; C139
    JSR MapRomA000              ; C13B
    LDX #$00                    ; C13E
LC140:
    LDA #$00                    ; C140
    STA EVTType,X               ; C142
    INX                         ; C145
    TXA                         ; C146
    CMP #$FF                    ; C147
    BNE LC140                   ; C149
    LDX #$00                    ; C14B
LC14D:
    LDA #$00                    ; C14D
    STA PadLeftHeld,X           ; C14F
    INX                         ; C152
    TXA                         ; C153
    CMP #$FF                    ; C154
    BNE LC14D                   ; C156
    LDX #$00                    ; C158
LC15A:
    LDA #$00                    ; C15A
    STA StackGrid,X             ; C15C
    INX                         ; C15F
    TXA                         ; C160
    CMP #$FF                    ; C161
    BNE LC15A                   ; C163
    JSR RunGame                 ; C165
    JMP StartGame               ; C168
; data region $31C16B-$31C16B (unused): RTS byte after the JMP $C127 at $C168 that ends the routine before it; no branch, jump or call reaches $C16B
    .byte $60
; data region $31C16C-$31C17A (unused): code: start of the title routine $C16C (LDA #1 / STA $05CD, $0874 = $FF, $086E = 0, then the title screen set-up with JSR $E4A8 ...): start-up goes straight to RunGame and nothing calls $C16C (no JSR/JMP operand, pointer or immediate pair for $C16B or $C16C in banks 188-18F; docs/unused.md)
    .byte $A9,$01,$8D,$CD,$05,$A9,$FF,$8D,$74,$08,$A9,$00,$8D,$6E,$08
    LDA #$00                    ; C17B
    STA StageStartScrollY       ; C17D
    LDA #$00                    ; C17F
    STA StageStartScrollX       ; C181
    LDA #$00                    ; C183
    JSR LoadStageNumber         ; C185
    LDA #$05                    ; C188
    STA Addr8000Bank            ; C18A
    JSR MapRom8000              ; C18C
    LDA #$00                    ; C18F
    STA $00                     ; C191
    LDA #$00                    ; C193
    STA $01                     ; C195
    LDA #$0C                    ; C197
    STA SprChrSetup             ; C199
    JSR SetSpriteChrBanks       ; C19B
    LDA #$9E                    ; C19E
    STA $04                     ; C1A0
    LDA #$9C                    ; C1A2
    STA $05                     ; C1A4
    JSR LoadPaletteBlocks       ; C1A6
    JSR ScreenOn                ; C1A9
LC1AC:
    JSR JmpClrACTFun            ; C1AC
    JSR DrawTitleStepBlock      ; C1AF
    JSR RandomNext              ; C1B2
    JSR DrawTitleSprites        ; C1B5
    JSR StepTitleTimer          ; C1B8
    JSR AnimateTitleSprite      ; C1BB
    LDA TitleBlinkCount         ; C1BE
    CMP #$FF                    ; C1C1
    BEQ LC1CE                   ; C1C3
    JSR JmpBiosKeyFun           ; C1C5
    LDA PadPressed              ; C1C8
    AND #$80                    ; C1CA
    BNE LC1D4                   ; C1CC
LC1CE:
    JSR EndFrame                ; C1CE
    JMP LC1AC                   ; C1D1
LC1D4:
    LDA #$14                    ; C1D4
    STA SndRequest              ; C1D6
    JSR ScreenOff               ; C1D9
    RTS                         ; C1DC
StepTitleTimer:
; title counter $086E + 1 until $FF; at 16, $41, $60 and $90 sets or clears the title sprite flags $086A-$086C
    LDA TitleTimer              ; C1DD
    CMP #$FF                    ; C1E0
    BEQ LC224                   ; C1E2
    INC TitleTimer              ; C1E4
    LDA TitleTimer              ; C1E7
    CMP #$10                    ; C1EA
    BEQ LC20D                   ; C1EC
    CMP #$41                    ; C1EE
    BEQ LC1FD                   ; C1F0
    CMP #$60                    ; C1F2
    BEQ LC21A                   ; C1F4
    CMP #$90                    ; C1F6
    BEQ LC205                   ; C1F8
    JMP LC224                   ; C1FA
LC1FD:
    LDA #$00                    ; C1FD
    STA TitleSpriteAOn          ; C1FF
    JMP LC224                   ; C202
LC205:
    LDA #$00                    ; C205
    STA TitleSpriteBOn          ; C207
    JMP LC224                   ; C20A
LC20D:
    LDA #$01                    ; C20D
    STA TitleSpriteAOn          ; C20F
    LDA #$FF                    ; C212
    STA TitleSpriteAX           ; C214
    JMP LC224                   ; C217
LC21A:
    LDA #$01                    ; C21A
LC21C:
    STA TitleSpriteBOn          ; C21C
    LDA #$00                    ; C21F
    STA TitleSpriteBX           ; C221
LC224:
    RTS                         ; C224
DrawTitleSprites:
; while $086A: sprite $4D at X $086B, Y $58, moving left to X $50; the same for the flag $086C
    LDA TitleSpriteAOn          ; C225
    BEQ LC24B                   ; C228
    LDA #$05                    ; C22A
    STA Addr8000Bank            ; C22C
    JSR MapRom8000              ; C22E
    LDA #$4D                    ; C231
    LDX TitleSpriteAX           ; C233
    LDY #$58                    ; C236
    JSR DrawSpriteAt            ; C238
    LDA TitleSpriteAX           ; C23B
    CMP #$50                    ; C23E
    BCC LC24B                   ; C240
    DEC TitleSpriteAX           ; C242
    DEC TitleSpriteAX           ; C245
    DEC TitleSpriteAX           ; C248
LC24B:
    LDA TitleSpriteBOn          ; C24B
    BEQ LC271                   ; C24E
    LDA #$05                    ; C250
    STA Addr8000Bank            ; C252
    JSR MapRom8000              ; C254
    LDA #$4E                    ; C257
    LDX TitleSpriteBX           ; C259
    LDY #$28                    ; C25C
    JSR DrawSpriteAt            ; C25E
    LDA TitleSpriteBX           ; C261
    CMP #$80                    ; C264
    BCS LC271                   ; C266
    INC TitleSpriteBX           ; C268
    INC TitleSpriteBX           ; C26B
    INC TitleSpriteBX           ; C26E
LC271:
    RTS                         ; C271
DrawTitleStepBlock:
; when $086E equals an entry of the table $D822, queues that entry's screen block (tables $D78C-$D809, QueueBlockFrom0802)
    LDX #$00                    ; C272
LC274:
    LDA TitleTimer              ; C274
    CMP LD822,X                 ; C277
    BNE LC2A6                   ; C27A
    LDA LD78C,X                 ; C27C
    STA BlockScreenOffset       ; C27F
    LDA LD7A5,X                 ; C282
    STA BlockScreenOffset+1     ; C285
    LDA LD7BE,X                 ; C288
    STA BlockPpuAddr            ; C28B
    LDA LD7D7,X                 ; C28E
    STA BlockPpuAddr+1          ; C291
    LDA LD7F0,X                 ; C294
    STA BlockWidth              ; C297
    LDA LD809,X                 ; C29A
    STA BlockHeight             ; C29D
    JSR QueueBlockFrom0802      ; C2A0
    JMP LC2AC                   ; C2A3
LC2A6:
    INX                         ; C2A6
    TXA                         ; C2A7
    CMP #$19                    ; C2A8
    BNE LC274                   ; C2AA
LC2AC:
    RTS                         ; C2AC
AnimateTitleSprite:
; from $086E = $D0: sprite $4F along the path in $D83B/$D852 ($0874)
    LDA TitleTimer              ; C2AD
    CMP #$D0                    ; C2B0
    BCC LC2F6                   ; C2B2
    INC TitleBlinkCount         ; C2B4
    LDA TitleBlinkCount         ; C2B7
    AND #$3F                    ; C2BA
    CMP #$16                    ; C2BC
    BCS LC2DF                   ; C2BE
    TAX                         ; C2C0
    LDA LD83B,X                 ; C2C1
    STA TitleSpriteCX           ; C2C4
    LDA LD852,X                 ; C2C7
    STA TitleSpriteCY           ; C2CA
    LDA #$05                    ; C2CD
    STA Addr8000Bank            ; C2CF
    JSR MapRom8000              ; C2D1
    LDA #$4F                    ; C2D4
    LDX TitleSpriteCX           ; C2D6
    LDY TitleSpriteCY           ; C2D9
    JSR DrawSpriteAt            ; C2DC
LC2DF:
    LDA TitleBlinkCount         ; C2DF
    AND #$08                    ; C2E2
    BEQ LC2F6                   ; C2E4
    LDA #$05                    ; C2E6
    STA Addr8000Bank            ; C2E8
    JSR MapRom8000              ; C2EA
    LDA #$50                    ; C2ED
    LDX #$80                    ; C2EF
    LDY #$B0                    ; C2F1
    JSR DrawSpriteAt            ; C2F3
LC2F6:
    RTS                         ; C2F6
RunGame:
; InitGameVariables, LoadStageNumber 1, sprite CHR banks and palettes, ScreenOn, then GameFrameLoop
    LDA #$03                    ; C2F7
    STA SndRequest              ; C2F9
    LDA #$10                    ; C2FC
    STA ItemFlashTimer          ; C2FE
    LDA #$02                    ; C301
    STA SpeedStepToggle         ; C303
    JSR InitGameVariables       ; C306
    LDA #$00                    ; C309
    STA StageStartScrollY       ; C30B
    LDA #$00                    ; C30D
    STA StageStartScrollX       ; C30F
    LDA #$01                    ; C311
    JSR LoadStageNumber         ; C313
    LDA #$05                    ; C316
    STA Addr8000Bank            ; C318
    JSR MapRom8000              ; C31A
    LDA #$00                    ; C31D
    STA $00                     ; C31F
    LDA #$00                    ; C321
    STA $01                     ; C323
    LDA #$0C                    ; C325
    STA SprChrSetup             ; C327
    JSR SetSpriteChrBanks       ; C329
    LDA #<B18D_9C9E             ; C32C
    STA $04                     ; C32E
    LDA #>B18D_9C9E             ; C330
    STA $05                     ; C332
    JSR LoadPaletteBlocks       ; C334
    JSR ScreenOn                ; C337
GameFrameLoop:
; one frame per pass: JmpClrACTFun, RandomNext, the game's update routines, EndFrame; ShowGameOver once $096E = 1
    JSR JmpClrACTFun            ; C33A
    JSR RandomNext              ; C33D
    JSR UpdateStartSprites      ; C340
    LDA StartDelay              ; C343
    BNE LC34B                   ; C346
    JSR UpdateGrabbers          ; C348
LC34B:
    JSR ReadPlayerPad           ; C34B
    JSR UpdateItemPaletteFlash  ; C34E
    JSR DrawScore               ; C351
    JSR CountDownTimerDigits    ; C354
    JSR UpdateLevelProgress     ; C357
    JSR DrawNextTarget          ; C35A
    JSR DrawLevelNumber         ; C35D
    JSR CarryPlayTime           ; C360
    JSR CarryCounter0853        ; C363
    JSR UpdatePlayer            ; C366
    JSR StartRandomDrop         ; C369
    JSR UpdatePortrait          ; C36C
    JSR AnimatePaletteSwap      ; C36F
    JSR UpdateStackCellGraphics ; C372
    JSR UpdateFallingCrates     ; C375
    JSR CheckThrownCrateHitsFallingCrate; C378
    JSR DrawCrateBurst          ; C37B
    JSR UpdateItem              ; C37E
    JSR CheckFallingCrateHitsPlayer; C381
    JSR CheckBottomRowFull      ; C384
    JSR EndFrame                ; C387
    LDA HurtTimer               ; C38A
    CMP #$01                    ; C38D
    BEQ LC3A1                   ; C38F
    LDA TimerDigits             ; C391
    CLC                         ; C394
    ADC TimerDigits+1           ; C395
    CLC                         ; C398
    ADC TimerDigits+2           ; C399
    BEQ LC3A1                   ; C39C
    JMP GameFrameLoop           ; C39E
LC3A1:
    JSR ShowGameOver            ; C3A1
    JSR ScreenOff               ; C3A4
    RTS                         ; C3A7
InitGameVariables:
; $0862 = 9, start timer $081E = $A0, the seven sprites at $0809-$081D reset, speeds and counters
    LDA #$09                    ; C3A8
    STA DropsLeft               ; C3AA
    LDA #$48                    ; C3AD
    STA Unused0857              ; C3AF
    LDA #$A0                    ; C3B2
    STA StartDelay              ; C3B4
    LDX #$00                    ; C3B7
LC3B9:
    LDA #$00                    ; C3B9
    STA StartSpriteOn,X         ; C3BB
    LDA #$FF                    ; C3BE
    STA EVTAction,X             ; C3C0
    LDA #$68                    ; C3C3
    STA StartSpriteY,X          ; C3C5
    INX                         ; C3C8
    TXA                         ; C3C9
    CMP #$07                    ; C3CA
    BNE LC3B9                   ; C3CC
    LDA #$00                    ; C3CE
    STA StartSpriteX+6          ; C3D0
    STA RowsClearedDigits       ; C3D3
    LDA #$00                    ; C3D6
    STA ScoreDigits             ; C3D8
    LDA #$01                    ; C3DB
    STA LevelDigits             ; C3DD
    STA FallSpeed               ; C3E0
    LDA #$36                    ; C3E3
    STA FallSpeedFrac           ; C3E5
    LDA #$20                    ; C3E8
    STA PaletteCycleTimer       ; C3EA
    LDA #$10                    ; C3ED
    STA PaletteSwapTimer        ; C3EF
    LDA #$00                    ; C3F2
    STA PaletteCycleStep        ; C3F4
    LDA #$98                    ; C3F7
    STA PlayerX                 ; C3F9
    LDA #$CF                    ; C3FC
    STA PlayerY                 ; C3FE
    LDA #$17                    ; C401
    STA PlayerSprite            ; C403
    LDA #$90                    ; C406
    STA GrabberX                ; C408
    STA GrabberX+1              ; C40B
    LDA #$01                    ; C40E
    STA GrabberSpeed            ; C410
    LDA #$50                    ; C413
    STA GrabberSpeedFrac        ; C415
    LDA #$01                    ; C418
    STA GrabberActive           ; C41A
    LDX #$00                    ; C41D
LC41F:
    LDA #$26                    ; C41F
    STA CrateY,X                ; C421
    LDA LD71E,X                 ; C424
    STA CrateX,X                ; C427
    INX                         ; C42A
    TXA                         ; C42B
    CMP #$12                    ; C42C
    BNE LC41F                   ; C42E
    LDA #$02                    ; C430
    STA RowsTargetDigits+1      ; C432
    LDA #$01                    ; C435
    STA StackGrid+3             ; C437
    LDA #$02                    ; C43A
    STA TimerDigits+2           ; C43C
    LDA #$00                    ; C43F
    STA TimerDigits+1           ; C441
    LDA #$01                    ; C444
    STA TimerDigits             ; C446
    RTS                         ; C449
ReadPlayerPad:
; clears the move flags $0900-$0903; unless $0968+$0969+$096E: Right sets $0901 and facing $0966 = 1, Left $0900 and facing 0
    LDA #$00                    ; C44A
    STA PadLeftHeld             ; C44C
    STA PadRightHeld            ; C44F
    STA PadAPressed             ; C452
    STA PadBPressed             ; C455
    LDA PickUpTimer             ; C458
    CLC                         ; C45B
    ADC ThrowTimer              ; C45C
    CLC                         ; C45F
    ADC HurtTimer               ; C460
    BNE LC4C4                   ; C463
    JSR JmpBiosKeyFun           ; C465
    LDA PadHeld                 ; C468
    AND #$01                    ; C46A
    BEQ LC476                   ; C46C
    LDA #$01                    ; C46E
    STA PadRightHeld            ; C470
    STA PlayerFacing            ; C473
LC476:
    LDA PadHeld                 ; C476
    AND #$02                    ; C478
    BEQ LC486                   ; C47A
    LDA #$01                    ; C47C
    STA PadLeftHeld             ; C47E
    LDA #$00                    ; C481
    STA PlayerFacing            ; C483
LC486:
    LDA PadHeld                 ; C486
    AND #$08                    ; C488
    BEQ LC48C                   ; C48A
LC48C:
    LDA PadHeld                 ; C48C
    AND #$04                    ; C48E
    BEQ LC492                   ; C490
LC492:
    LDA PadPressed              ; C492
    AND #$80                    ; C494
    BEQ LC49D                   ; C496
    LDA #$01                    ; C498
    STA PadAPressed             ; C49A
LC49D:
    LDA PadPressed              ; C49D
    AND #$40                    ; C49F
    BEQ LC4AD                   ; C4A1
    LDA PlayerAirborne          ; C4A3
    BNE LC4AD                   ; C4A6
    LDA #$01                    ; C4A8
    STA PadBPressed             ; C4AA
LC4AD:
    LDA StartDelay              ; C4AD
    BNE LC4C4                   ; C4B0
    LDA PadPressed              ; C4B2
    AND #$10                    ; C4B4
    BEQ LC4C4                   ; C4B6
LC4B8:
    JSR JmpBiosKeyFun           ; C4B8
    LDA PadPressed              ; C4BB
    AND #$10                    ; C4BD
    BNE LC4C4                   ; C4BF
    JMP LC4B8                   ; C4C1
LC4C4:
    RTS                         ; C4C4
ShowGameOver:
; sprites $4B and $4C at X $40 and $68, Y $70 every frame until $096E reaches $80
    JSR JmpClrACTFun            ; C4C5
    JSR DrawPlayerSprites       ; C4C8
    LDA #$05                    ; C4CB
    STA Addr8000Bank            ; C4CD
    JSR MapRom8000              ; C4CF
    LDA #$4B                    ; C4D2
    LDX #$40                    ; C4D4
    LDY #$70                    ; C4D6
    JSR DrawSpriteAt            ; C4D8
    LDA #$05                    ; C4DB
    STA Addr8000Bank            ; C4DD
    JSR MapRom8000              ; C4DF
    LDA #$4C                    ; C4E2
    LDX #$68                    ; C4E4
    LDY #$70                    ; C4E6
    JSR DrawSpriteAt            ; C4E8
    INC HurtTimer               ; C4EB
    LDA HurtTimer               ; C4EE
    CMP #$80                    ; C4F1
    BEQ LC4FB                   ; C4F3
    JSR EndFrame                ; C4F5
    JMP ShowGameOver            ; C4F8
LC4FB:
    RTS                         ; C4FB
UpdateStartSprites:
; StepStartTimer, then the seven sprites of $0809-$081D (sprite table $D6E5) moved and drawn
    JSR StepStartTimer          ; C4FC
    LDX #$00                    ; C4FF
LC501:
    LDA StartSpriteOn,X         ; C501
    BEQ LC53B                   ; C504
    LDA EVTAction,X             ; C506
    CMP LD6D0,X                 ; C509
    BCC LC51A                   ; C50C
    DEC EVTAction,X             ; C50E
    DEC EVTAction,X             ; C511
    DEC EVTAction,X             ; C514
    DEC EVTAction,X             ; C517
LC51A:
    TXA                         ; C51A
    STA TempIndex               ; C51B
    LDA StartSpriteY,X          ; C51D
    STA TempX                   ; C520
    LDA EVTAction,X             ; C522
    STA TempY                   ; C525
    LDA #$05                    ; C527
    STA Addr8000Bank            ; C529
    JSR MapRom8000              ; C52B
    LDA LD6E5,X                 ; C52E
    LDX TempY                   ; C531
    LDY TempX                   ; C533
    JSR DrawSpriteAt            ; C535
    LDA TempIndex               ; C538
    TAX                         ; C53A
LC53B:
    INX                         ; C53B
    TXA                         ; C53C
    CMP #$07                    ; C53D
    BNE LC501                   ; C53F
    LDA StartSpriteOn+6         ; C541
    BEQ LC559                   ; C544
    LDA StartSpriteX+6          ; C546
    CMP #$58                    ; C549
    BCS LC559                   ; C54B
    INC StartSpriteX+6          ; C54D
    INC StartSpriteX+6          ; C550
    INC StartSpriteX+6          ; C553
    INC StartSpriteX+6          ; C556
LC559:
    RTS                         ; C559
StepStartTimer:
; $081E - 1 while not 0; turns the seven start sprites on and off at the times in $D6D7/$D6DE
    LDA StartDelay              ; C55A
    BEQ LC580                   ; C55D
    DEC StartDelay              ; C55F
    LDX #$00                    ; C562
LC564:
    LDA StartDelay              ; C564
    CMP LD6D7,X                 ; C567
    BNE LC572                   ; C56A
    INC StartSpriteOn,X         ; C56C
    JMP LC57A                   ; C56F
LC572:
    CMP LD6DE,X                 ; C572
    BNE LC57A                   ; C575
    DEC StartSpriteOn,X         ; C577
LC57A:
    INX                         ; C57A
    TXA                         ; C57B
    CMP #$07                    ; C57C
    BNE LC564                   ; C57E
LC580:
    RTS                         ; C580
DrawScore:
; when $0823 & $0F = 2: carries the score digits $082A-$082D at 10, then queues the four digits (positions $D6F6)
    LDA TimerFrames             ; C581
    AND #$0F                    ; C584
    CMP #$02                    ; C586
    BNE LC5DE                   ; C588
    LDA ScoreDigits             ; C58A
    CMP #$0A                    ; C58D
    BCC LC599                   ; C58F
    LDA #$00                    ; C591
    STA ScoreDigits             ; C593
    INC ScoreDigits+1           ; C596
LC599:
    LDA ScoreDigits+1           ; C599
    CMP #$0A                    ; C59C
    BCC LC5A8                   ; C59E
    LDA #$00                    ; C5A0
    STA ScoreDigits+1           ; C5A2
    INC ScoreDigits+2           ; C5A5
LC5A8:
    LDA ScoreDigits+2           ; C5A8
    CMP #$0A                    ; C5AB
    BCC LC5B7                   ; C5AD
    LDA #$00                    ; C5AF
    STA ScoreDigits+2           ; C5B1
    INC ScoreDigits+3           ; C5B4
LC5B7:
    LDX #$00                    ; C5B7
LC5B9:
    LDA ScoreDigits,X           ; C5B9
    STA BlockScreenOffset       ; C5BC
    LDA #$04                    ; C5BF
    STA BlockScreenOffset+1     ; C5C1
    LDA LD6F6,X                 ; C5C4
    STA BlockPpuAddr            ; C5C7
    LDA #$01                    ; C5CA
    STA BlockPpuAddr+1          ; C5CC
    STA BlockWidth              ; C5CF
    STA BlockHeight             ; C5D2
    JSR QueueBlockFrom0802      ; C5D5
    INX                         ; C5D8
    TXA                         ; C5D9
    CMP #$04                    ; C5DA
    BNE LC5B9                   ; C5DC
LC5DE:
    RTS                         ; C5DE
CountDownTimerDigits:
; every 60 frames ($0823): the two-digit counter $0820/$0821 - 1, $0852 and $0867 + 1
    DEC TimerFrames             ; C5DF
    LDA TimerFrames             ; C5E2
    BNE LC650                   ; C5E5
    LDA #$3C                    ; C5E7
    STA TimerFrames             ; C5E9
    DEC TimerDigits             ; C5EC
    INC PlaySeconds             ; C5EF
    INC SecondsSinceItem        ; C5F2
    LDA TimerDigits             ; C5F5
    CMP #$0A                    ; C5F8
    BCC LC604                   ; C5FA
    LDA #$09                    ; C5FC
    STA TimerDigits             ; C5FE
    DEC TimerDigits+1           ; C601
LC604:
    LDA TimerDigits+1           ; C604
    CMP #$0A                    ; C607
    BCC LC613                   ; C609
    LDA #$09                    ; C60B
    STA TimerDigits+1           ; C60D
    DEC TimerDigits+2           ; C610
LC613:
    LDA TimerDigits+2           ; C613
    CMP #$02                    ; C616
    BCC LC627                   ; C618
    LDA #$02                    ; C61A
    STA TimerDigits+2           ; C61C
    LDA #$00                    ; C61F
    STA TimerDigits             ; C621
    STA TimerDigits+1           ; C624
LC627:
    LDX #$00                    ; C627
LC629:
    LDA TimerDigits,X           ; C629
    STA BlockScreenOffset       ; C62C
    LDA #$04                    ; C62F
    STA BlockScreenOffset+1     ; C631
    LDA LD6FA,X                 ; C634
    STA BlockPpuAddr            ; C637
    LDA #$02                    ; C63A
    STA BlockPpuAddr+1          ; C63C
    LDA #$01                    ; C63F
    STA BlockWidth              ; C641
    STA BlockHeight             ; C644
    JSR QueueBlockFrom0802      ; C647
    INX                         ; C64A
    TXA                         ; C64B
    CMP #$03                    ; C64C
    BNE LC629                   ; C64E
LC650:
    RTS                         ; C650
UpdateLevelProgress:
; every 8 frames: when the count $0824/$0825 reaches the target $0828/$0829, clears it, level $0826 + 1, $083A + 16; queues the count's two digits (positions $D6FD)
    LDA TimerFrames             ; C651
    AND #$07                    ; C654
    CMP #$01                    ; C656
    BNE LC6B6                   ; C658
    LDA RowsClearedDigits       ; C65A
    CMP RowsTargetDigits        ; C65D
    BNE LC67E                   ; C660
    LDA RowsClearedDigits+1     ; C662
    CMP RowsTargetDigits+1      ; C665
    BNE LC67E                   ; C668
    LDA #$00                    ; C66A
    STA RowsClearedDigits       ; C66C
    STA RowsClearedDigits+1     ; C66F
    INC LevelDigits             ; C672
    LDA GrabberSpeedFrac        ; C675
    CLC                         ; C678
    ADC #$10                    ; C679
    STA GrabberSpeedFrac        ; C67B
LC67E:
    LDA RowsClearedDigits       ; C67E
    CMP #$0A                    ; C681
    BCC LC68D                   ; C683
    LDA #$00                    ; C685
    STA RowsClearedDigits       ; C687
    INC RowsClearedDigits+1     ; C68A
LC68D:
    LDX #$00                    ; C68D
LC68F:
    LDA RowsClearedDigits,X     ; C68F
    STA BlockScreenOffset       ; C692
    LDA #$04                    ; C695
    STA BlockScreenOffset+1     ; C697
    LDA LD6FD,X                 ; C69A
    STA BlockPpuAddr            ; C69D
    LDA #$02                    ; C6A0
    STA BlockPpuAddr+1          ; C6A2
    LDA #$01                    ; C6A5
    STA BlockWidth              ; C6A7
    STA BlockHeight             ; C6AA
    JSR QueueBlockFrom0802      ; C6AD
    INX                         ; C6B0
    TXA                         ; C6B1
    CMP #$02                    ; C6B2
    BNE LC68F                   ; C6B4
LC6B6:
    RTS                         ; C6B6
DrawLevelNumber:
; every 8 frames: carries $0826 at 10 into $0827 and queues the two level digits (positions $D6FF)
    LDA TimerFrames             ; C6B7
    AND #$07                    ; C6BA
    CMP #$01                    ; C6BC
    BNE LC6F8                   ; C6BE
    LDA LevelDigits             ; C6C0
    CMP #$0A                    ; C6C3
    BCC LC6CF                   ; C6C5
    LDA #$00                    ; C6C7
    STA LevelDigits             ; C6C9
    INC LevelDigits+1           ; C6CC
LC6CF:
    LDX #$00                    ; C6CF
LC6D1:
    LDA LevelDigits,X           ; C6D1
    STA BlockScreenOffset       ; C6D4
    LDA #$04                    ; C6D7
    STA BlockScreenOffset+1     ; C6D9
    LDA LD6FF,X                 ; C6DC
    STA BlockPpuAddr            ; C6DF
    LDA #$02                    ; C6E2
    STA BlockPpuAddr+1          ; C6E4
    LDA #$01                    ; C6E7
    STA BlockWidth              ; C6E9
    STA BlockHeight             ; C6EC
    JSR QueueBlockFrom0802      ; C6EF
    INX                         ; C6F2
    TXA                         ; C6F3
    CMP #$02                    ; C6F4
    BNE LC6D1                   ; C6F6
LC6F8:
    RTS                         ; C6F8
DrawNextTarget:
; every 8 frames: target $0828/$0829 from tables $D701/$D708 by the level (at most 6), queued at $0339/$0338
    LDA TimerFrames             ; C6F9
    AND #$07                    ; C6FC
    CMP #$01                    ; C6FE
    BNE LC75B                   ; C700
    LDA LevelDigits+1           ; C702
    BNE LC712                   ; C705
    LDA LevelDigits             ; C707
    CMP #$06                    ; C70A
    BCS LC712                   ; C70C
    TAX                         ; C70E
    JMP LC715                   ; C70F
LC712:
    LDA #$06                    ; C712
    TAX                         ; C714
LC715:
    LDA LD701,X                 ; C715
    STA RowsTargetDigits        ; C718
    STA BlockScreenOffset       ; C71B
    LDA #$04                    ; C71E
    STA BlockScreenOffset+1     ; C720
    LDA #$39                    ; C723
    STA BlockPpuAddr            ; C725
    LDA #$03                    ; C728
    STA BlockPpuAddr+1          ; C72A
    LDA #$01                    ; C72D
    STA BlockWidth              ; C72F
    STA BlockHeight             ; C732
    JSR QueueBlockFrom0802      ; C735
    LDA LD708,X                 ; C738
    STA RowsTargetDigits+1      ; C73B
    STA BlockScreenOffset       ; C73E
    LDA #$04                    ; C741
    STA BlockScreenOffset+1     ; C743
    LDA #$38                    ; C746
    STA BlockPpuAddr            ; C748
    LDA #$03                    ; C74B
    STA BlockPpuAddr+1          ; C74D
    LDA #$01                    ; C750
    STA BlockWidth              ; C752
    STA BlockHeight             ; C755
    JSR QueueBlockFrom0802      ; C758
LC75B:
    RTS                         ; C75B
StartRandomDrop:
; while $0862 > 0: marks a random free entry of $0A00-$0A07 and decrements $0862
    LDA DropsLeft               ; C75C
    BEQ LC796                   ; C75F
    JSR RandomNext              ; C761
    LDA RandomSeed              ; C764
    AND #$07                    ; C766
    TAX                         ; C768
    LDA StackGrid,X             ; C769
    BNE LC796                   ; C76C
    LDA #$01                    ; C76E
    STA StackGrid,X             ; C770
    DEC DropsLeft               ; C773
    LDA DropsLeft               ; C776
    BEQ LC796                   ; C779
    LDA StartDelay              ; C77B
    AND #$01                    ; C77E
    BEQ LC796                   ; C780
    TXA                         ; C782
    CMP #$07                    ; C783
    BEQ LC796                   ; C785
    CLC                         ; C787
    ADC #$09                    ; C788
    TAX                         ; C78A
    LDA #$01                    ; C78B
    STA StackGrid,X             ; C78D
    DEC DropsLeft               ; C790
    JSR RandomNext              ; C793
LC796:
    RTS                         ; C796
UpdateStackCellGraphics:
; for each of the 81 cells of the stack grid: DrawStackCell where $0A00 is set and not yet drawn, EraseStackCell where it is clear but drawn ($0A70)
    LDX #$00                    ; C797
LC799:
    LDA StackGrid,X             ; C799
    BEQ LC7A1                   ; C79C
    JMP LC7AC                   ; C79E
LC7A1:
    LDA StackCellDrawn,X        ; C7A1
    BEQ LC7B4                   ; C7A4
    JSR EraseStackCell          ; C7A6
    JMP LC7B4                   ; C7A9
LC7AC:
    LDA StackCellDrawn,X        ; C7AC
    BNE LC7B4                   ; C7AF
    JSR DrawStackCell           ; C7B1
LC7B4:
    INX                         ; C7B4
    TXA                         ; C7B5
    CMP #$51                    ; C7B6
    BNE LC799                   ; C7B8
    RTS                         ; C7BA
EraseStackCell:
; cell X (screen position from $D869/$D8BA) redrawn from its own background into both nametables; $0A70,X = 0
    LDA LD869,X                 ; C7BB
    STA BlockPpuAddr            ; C7BE
    LDA LD8BA,X                 ; C7C1
    STA BlockPpuAddr+1          ; C7C4
    LDA LD869,X                 ; C7C7
    STA BlockScreenOffset       ; C7CA
    LDA LD8BA,X                 ; C7CD
    STA BlockScreenOffset+1     ; C7D0
    LDA #$02                    ; C7D3
    STA BlockWidth              ; C7D5
    LDA #$02                    ; C7D8
    STA BlockHeight             ; C7DA
    JSR QueueBlockFrom0802Both  ; C7DD
    LDA #$00                    ; C7E0
    STA StackCellDrawn,X        ; C7E2
    RTS                         ; C7E5
DrawStackCell:
; the 2 x 2 block at screen offset $040A at cell X; $0A70,X = 1
    LDA LD869,X                 ; C7E6
    STA BlockPpuAddr            ; C7E9
    LDA LD8BA,X                 ; C7EC
    STA BlockPpuAddr+1          ; C7EF
    LDA #$0A                    ; C7F2
    STA BlockScreenOffset       ; C7F4
    LDA #$04                    ; C7F7
    STA BlockScreenOffset+1     ; C7F9
    LDA #$02                    ; C7FC
    STA BlockWidth              ; C7FE
    LDA #$02                    ; C801
    STA BlockHeight             ; C803
    JSR QueueBlockFrom0802Both  ; C806
    LDA #$01                    ; C809
    STA StackCellDrawn,X        ; C80B
    RTS                         ; C80E
CheckBottomRowFull:
; when the nine bottom cells $0A00-$0A08 are filled on two passes ($096D): sound $1E, FlashAndClearBottomRow, count $0824 + 1, time and score up, the grid moved down a row, player Y + 16
    LDX #$00                    ; C80F
LC811:
    LDA CrateX,X                ; C811
    CMP #$B8                    ; C814
    BCC LC81B                   ; C816
    JMP LC8D4                   ; C818
LC81B:
    INX                         ; C81B
    TXA                         ; C81C
    CMP #$09                    ; C81D
    BNE LC811                   ; C81F
    LDA #$00                    ; C821
    STA TempIndex               ; C823
    LDX #$00                    ; C825
LC827:
    LDA TempIndex               ; C827
    CLC                         ; C829
    ADC StackGrid,X             ; C82A
    STA TempIndex               ; C82D
    INX                         ; C82F
    TXA                         ; C830
    CMP #$09                    ; C831
    BNE LC827                   ; C833
    LDA TempIndex               ; C835
    CMP #$09                    ; C837
    BEQ LC83E                   ; C839
    JMP LC8D4                   ; C83B
LC83E:
    INC RowFullCount            ; C83E
    LDA RowFullCount            ; C841
    CMP #$02                    ; C844
    BEQ LC84B                   ; C846
    JMP LC8D4                   ; C848
LC84B:
    LDA #$1E                    ; C84B
    STA SndRequest              ; C84D
    JSR FlashAndClearBottomRow  ; C850
    INC RowsClearedDigits       ; C853
    LDA TimerDigits+1           ; C856
    CMP #$09                    ; C859
    BNE LC868                   ; C85B
    INC TimerDigits+2           ; C85D
    LDA #$00                    ; C860
    STA TimerDigits+1           ; C862
    JMP LC86E                   ; C865
LC868:
    INC TimerDigits+1           ; C868
    INC TimerDigits             ; C86B
LC86E:
    LDA ScoreDigits             ; C86E
    CLC                         ; C871
    ADC #$05                    ; C872
    STA ScoreDigits             ; C874
    LDA #$00                    ; C877
    STA RowFullCount            ; C879
    LDA #$FF                    ; C87C
    STA HappyTimer              ; C87E
    LDX #$50                    ; C881
LC883:
    TXA                         ; C883
    TAY                         ; C884
LC885:
    LDA StackGrid,Y             ; C885
    BEQ LC8A1                   ; C888
    TXA                         ; C88A
    STA TempIndex               ; C88B
    SEC                         ; C88D
    SBC #$48                    ; C88E
    TAX                         ; C890
    LDA #$00                    ; C891
    STA StackGrid,Y             ; C893
    LDA #$01                    ; C896
    STA StackGrid,X             ; C898
    LDA TempIndex               ; C89B
    TAX                         ; C89D
    JMP LC8AD                   ; C89E
LC8A1:
    TYA                         ; C8A1
    SEC                         ; C8A2
    SBC #$09                    ; C8A3
    CMP #$09                    ; C8A5
    BCC LC8AD                   ; C8A7
    TAY                         ; C8A9
    JMP LC885                   ; C8AA
LC8AD:
    DEX                         ; C8AD
    TXA                         ; C8AE
    CMP #$47                    ; C8AF
    BEQ LC8C2                   ; C8B1
    TXA                         ; C8B3
    STA TempIndex               ; C8B4
    JSR UpdateStackCellGraphics ; C8B6
    JSR EndFrame                ; C8B9
    LDA TempIndex               ; C8BC
    TAX                         ; C8BE
    JMP LC883                   ; C8BF
LC8C2:
    LDA PlayerY                 ; C8C2
    CLC                         ; C8C5
    ADC #$10                    ; C8C6
    STA PlayerY                 ; C8C8
    LDA ItemY                   ; C8CB
    CLC                         ; C8CE
    ADC #$10                    ; C8CF
    STA ItemY                   ; C8D1
LC8D4:
    RTS                         ; C8D4
FlashAndClearBottomRow:
; step $0858: blinks every third bottom cell with the blocks of $D730 (QueueBlockFrom0802Both), from $40 clears the cells, until $43
    LDA RowFlashTimer           ; C8D5
    CMP #$40                    ; C8D8
    BCS LC918                   ; C8DA
    AND #$10                    ; C8DC
    JSR ShiftRight4             ; C8DE
    TAY                         ; C8E1
    LDA RowFlashTimer           ; C8E2
    AND #$0F                    ; C8E5
    CMP #$03                    ; C8E7
    BCS LC918                   ; C8E9
    TAX                         ; C8EB
LC8EC:
    LDA LD869,X                 ; C8EC
    STA BlockPpuAddr            ; C8EF
    LDA LD8BA,X                 ; C8F2
    STA BlockPpuAddr+1          ; C8F5
    LDA LD730,Y                 ; C8F8
    STA BlockScreenOffset       ; C8FB
    LDA #$04                    ; C8FE
    STA BlockScreenOffset+1     ; C900
    LDA #$02                    ; C903
    STA BlockWidth              ; C905
    LDA #$02                    ; C908
    STA BlockHeight             ; C90A
    JSR QueueBlockFrom0802Both  ; C90D
    INX                         ; C910
    INX                         ; C911
    INX                         ; C912
    TXA                         ; C913
    CMP #$09                    ; C914
    BCC LC8EC                   ; C916
LC918:
    LDA RowFlashTimer           ; C918
    CMP #$40                    ; C91B
    BCC LC933                   ; C91D
    CMP #$43                    ; C91F
    BCS LC93F                   ; C921
    AND #$0F                    ; C923
    TAX                         ; C925
LC926:
    LDA #$00                    ; C926
    STA StackGrid,X             ; C928
    INX                         ; C92B
    INX                         ; C92C
    INX                         ; C92D
    TXA                         ; C92E
    CMP #$09                    ; C92F
    BCC LC926                   ; C931
LC933:
    INC RowFlashTimer           ; C933
; data region $31C936-$31C937 (code): code reachable from executed code but not decoded: INC fall-through at $C933, reached by BEQ at $C839
    .byte $20,$97
; data region $31C938-$31C938 (code): bank 18E $C938: the high operand byte of JSR $C797 at $C936, between the bytes of the same instruction and of the next one that the lines before and after identify (fall-through of INC $0858 at $C933, reached by the BEQ at $C839). Its only read flag is the wrong-page dummy read of the taken BEQ $CA38 at $C9CB
    .byte $C7
; data region $31C939-$31C93A (code): code reachable from executed code but not decoded: JSR fall-through at $C936, reached by BEQ at $C839
    .byte $20,$20
; data region $31C93B-$31C93B (code): bank 18E $C93B: the high operand byte of JSR $E520 at $C939, between the bytes of the same instruction and the JMP $C8D5 at $C93C that the lines before and after identify (fall-through of JSR $C797 at $C936). Its only read flag is the wrong-page dummy read of the taken BNE $CA3B at $C9DD
    .byte $E5
; data region $31C93C-$31C93E (code): code reachable from executed code but not decoded: JSR fall-through at $C939, reached by BEQ at $C839
    .byte $4C,$D5,$C8
LC93F:
    LDA #$00                    ; C93F
    STA RowFlashTimer           ; C941
    RTS                         ; C944
AnimatePaletteSwap:
; every 16 frames swaps palette entries $0429 and $042A
    DEC PaletteSwapTimer        ; C945
    LDA PaletteSwapTimer        ; C948
    BNE LC964                   ; C94B
    LDA #$10                    ; C94D
    STA PaletteSwapTimer        ; C94F
    LDA PaletteBytes+41         ; C952
    STA PaletteSwapTemp         ; C955
    LDA PaletteBytes+42         ; C958
    STA PaletteBytes+41         ; C95B
    LDA PaletteSwapTemp         ; C95E
    STA PaletteBytes+42         ; C961
LC964:
    DEC PaletteCycleTimer       ; C964
    LDA PaletteCycleTimer       ; C967
    BNE LC999                   ; C96A
    INC PaletteCycleStep        ; C96C
    LDA PaletteCycleStep        ; C96F
    AND #$03                    ; C972
    TAX                         ; C974
    LDA LD71A,X                 ; C975
    STA PaletteCycleTimer       ; C978
    LDA PaletteBytes+72         ; C97B
    STA PaletteSwapTemp         ; C97E
    LDA PaletteBytes+11         ; C981
    STA PaletteBytes+72         ; C984
    LDA PaletteBytes+74         ; C987
    STA PaletteBytes+11         ; C98A
    LDA PaletteBytes+73         ; C98D
    STA PaletteBytes+74         ; C990
    LDA PaletteSwapTemp         ; C993
    STA PaletteBytes+73         ; C996
LC999:
    RTS                         ; C999
UpdatePlayer:
; once the start timer is over: the player's movement routines, then the player sprite $0904 at $0905/$0906
    LDA StartDelay              ; C99A
    BNE LC9B4                   ; C99D
    JSR StartPickUpOrThrow      ; C99F
    JSR UpdateThrownCrates      ; C9A2
    JSR ComputeStackHeights     ; C9A5
    JSR MovePlayerRight         ; C9A8
    JSR PushPlayerFromFallingCrates; C9AB
    JSR UpdatePlayerSprite      ; C9AE
    JSR SettlePlayerAndStack    ; C9B1
LC9B4:
    LDA #$05                    ; C9B4
    STA Addr8000Bank            ; C9B6
    JSR MapRom8000              ; C9B8
    LDA PlayerSprite            ; C9BB
    LDX PlayerX                 ; C9BE
    LDY PlayerY                 ; C9C1
    JSR DrawSpriteAt            ; C9C4
    RTS                         ; C9C7
StartPickUpOrThrow:
; on A ($0902), not jumping: empty-handed ($0965 = 0), a crate in the cell in front starts the lift ($0968 = 8, sound $15, cell in $0AE7); carrying, a free cell in front starts the throw ($0969 = $10, sound $1A)
    LDA PadAPressed             ; C9C8
    BEQ LCA38                   ; C9CB
    LDA PlayerAirborne          ; C9CD
    BNE LCA38                   ; C9D0
    LDA CarryingCrate           ; C9D2
    BEQ LC9DA                   ; C9D5
    JMP LCA97                   ; C9D7
LC9DA:
    LDA PlayerFacing            ; C9DA
    BNE LCA3B                   ; C9DD
    LDA PlayerX                 ; C9DF
    CMP #$20                    ; C9E2
    BCC LCA18                   ; C9E4
    SEC                         ; C9E6
    SBC #$0A                    ; C9E7
    STA TempX                   ; C9E9
    LDA PlayerY                 ; C9EB
    SEC                         ; C9EE
    SBC #$35                    ; C9EF
    STA TempY                   ; C9F1
    JSR GetCellAtPixel          ; C9F3
    LDA StackGrid,Y             ; C9F6
    BNE LCA38                   ; C9F9
    TYA                         ; C9FB
    SEC                         ; C9FC
    SBC #$09                    ; C9FD
    TAY                         ; C9FF
    LDA StackGrid,Y             ; CA00
    BEQ LCA1B                   ; CA03
    LDA #$15                    ; CA05
    STA SndRequest              ; CA07
    LDA #$08                    ; CA0A
    STA PickUpTimer             ; CA0C
    LDA #$00                    ; CA0F
    STA PlayerPose              ; CA11
    TYA                         ; CA14
    STA PickUpCell              ; CA15
LCA18:
    JMP LCAF8                   ; CA18
LCA1B:
    TYA                         ; CA1B
    SEC                         ; CA1C
    SBC #$09                    ; CA1D
    TAY                         ; CA1F
    LDA StackGrid,Y             ; CA20
    BEQ LCA38                   ; CA23
    LDA #$15                    ; CA25
    STA SndRequest              ; CA27
    LDA #$08                    ; CA2A
    STA PickUpTimer             ; CA2C
    LDA #$01                    ; CA2F
    STA PlayerPose              ; CA31
    TYA                         ; CA34
    STA PickUpCell              ; CA35
LCA38:
    JMP LCAF8                   ; CA38
LCA3B:
    LDA PlayerX                 ; CA3B
    CMP #$90                    ; CA3E
    BCS LCA38                   ; CA40
    CLC                         ; CA42
    ADC #$10                    ; CA43
    STA TempX                   ; CA45
    LDA PlayerY                 ; CA47
    SEC                         ; CA4A
    SBC #$35                    ; CA4B
    STA TempY                   ; CA4D
    JSR GetCellAtPixel          ; CA4F
    LDA StackGrid,Y             ; CA52
    BNE LCA38                   ; CA55
    TYA                         ; CA57
    SEC                         ; CA58
    SBC #$09                    ; CA59
    TAY                         ; CA5B
    LDA StackGrid,Y             ; CA5C
    BEQ LCA77                   ; CA5F
    LDA #$15                    ; CA61
    STA SndRequest              ; CA63
    LDA #$08                    ; CA66
    STA PickUpTimer             ; CA68
    LDA #$02                    ; CA6B
    STA PlayerPose              ; CA6D
    TYA                         ; CA70
    STA PickUpCell              ; CA71
    JMP LCAF8                   ; CA74
LCA77:
    TYA                         ; CA77
    SEC                         ; CA78
    SBC #$09                    ; CA79
    TAY                         ; CA7B
    LDA StackGrid,Y             ; CA7C
    BEQ LCAF8                   ; CA7F
    LDA #$15                    ; CA81
    STA SndRequest              ; CA83
    LDA #$08                    ; CA86
    STA PickUpTimer             ; CA88
    LDA #$03                    ; CA8B
    STA PlayerPose              ; CA8D
    TYA                         ; CA90
    STA PickUpCell              ; CA91
    JMP LCAF8                   ; CA94
LCA97:
    LDA PlayerFacing            ; CA97
    BEQ LCACA                   ; CA9A
    LDA PlayerX                 ; CA9C
    CMP #$90                    ; CA9F
    BCS LCAF8                   ; CAA1
    CLC                         ; CAA3
    ADC #$10                    ; CAA4
    STA TempX                   ; CAA6
    LDA PlayerY                 ; CAA8
    SEC                         ; CAAB
    SBC #$25                    ; CAAC
    STA TempY                   ; CAAE
    JSR GetCellAtPixel          ; CAB0
    LDA StackGrid,Y             ; CAB3
    BNE LCAF8                   ; CAB6
    LDA #$1A                    ; CAB8
    STA SndRequest              ; CABA
    LDA #$10                    ; CABD
    STA ThrowTimer              ; CABF
    LDA #$00                    ; CAC2
    STA PlayerPose              ; CAC4
    JMP LCAF8                   ; CAC7
LCACA:
    LDA PlayerX                 ; CACA
    CMP #$20                    ; CACD
    BCC LCAF8                   ; CACF
    SEC                         ; CAD1
    SBC #$10                    ; CAD2
    STA TempX                   ; CAD4
    LDA PlayerY                 ; CAD6
    SEC                         ; CAD9
    SBC #$25                    ; CADA
    STA TempY                   ; CADC
    JSR GetCellAtPixel          ; CADE
    LDA StackGrid,Y             ; CAE1
    BNE LCAF8                   ; CAE4
    LDA #$1A                    ; CAE6
    STA SndRequest              ; CAE8
    LDA #$10                    ; CAEB
    STA ThrowTimer              ; CAED
    LDA #$02                    ; CAF0
    STA PlayerPose              ; CAF2
    JMP LCAF8                   ; CAF5
LCAF8:
    RTS                         ; CAF8
UpdatePlayerSprite:
; player sprite $0904 by state: lift ($0968, table $D754; at the end takes the crate out of the grid and sets $0965), throw ($0969, $D758; at 8 launches a thrown crate $0AE0), jump, walk Right/Left, stand
    LDA HurtTimer               ; CAF9
    BEQ LCB01                   ; CAFC
    JMP LCC06                   ; CAFE
LCB01:
    LDA PickUpTimer             ; CB01
    BEQ LCB2E                   ; CB04
    DEC PickUpTimer             ; CB06
    LDA PlayerPose              ; CB09
    TAX                         ; CB0C
    LDA LD754,X                 ; CB0D
    STA PlayerSprite            ; CB10
    LDA PickUpTimer             ; CB13
    BNE LCB2B                   ; CB16
    LDA PickUpCell              ; CB18
    TAY                         ; CB1B
    LDA StackGrid,Y             ; CB1C
    BEQ LCB2B                   ; CB1F
    LDA #$00                    ; CB21
    STA StackGrid,Y             ; CB23
    LDA #$01                    ; CB26
    STA CarryingCrate           ; CB28
LCB2B:
    JMP LCC06                   ; CB2B
LCB2E:
    LDA ThrowTimer              ; CB2E
    BEQ LCB74                   ; CB31
    DEC ThrowTimer              ; CB33
    LDA PlayerPose              ; CB36
    TAX                         ; CB39
    LDA LD758,X                 ; CB3A
    STA PlayerSprite            ; CB3D
    LDA ThrowTimer              ; CB40
    BEQ LCB6C                   ; CB43
    CMP #$08                    ; CB45
    BNE LCB71                   ; CB47
    INC PlayerPose              ; CB49
    LDA PlayerFacing            ; CB4C
    TAX                         ; CB4F
    LDA #$01                    ; CB50
    STA ThrownActive,X          ; CB52
    LDA PlayerX                 ; CB55
    STA ThrownX,X               ; CB58
    LDA PlayerY                 ; CB5B
    SEC                         ; CB5E
    SBC #$20                    ; CB5F
    STA ThrownY,X               ; CB61
    LDA #$FE                    ; CB64
    STA ThrownSpeedY            ; CB66
    JMP LCC06                   ; CB69
LCB6C:
    LDA #$00                    ; CB6C
    STA CarryingCrate           ; CB6E
LCB71:
    JMP LCC06                   ; CB71
LCB74:
    LDA PlayerAirborne          ; CB74
    BEQ LCB9F                   ; CB77
    LDA PlayerFacing            ; CB79
    ASL A                       ; CB7C
    CLC                         ; CB7D
    ADC CarryingCrate           ; CB7E
    TAX                         ; CB81
    LDA PlayerSpeedY            ; CB82
    CMP #$FF                    ; CB85
    BEQ LCB96                   ; CB87
    CMP #$09                    ; CB89
    BCC LCB96                   ; CB8B
    LDA LD736,X                 ; CB8D
    STA PlayerSprite            ; CB90
    JMP LCC06                   ; CB93
LCB96:
    LDA LD732,X                 ; CB96
    STA PlayerSprite            ; CB99
    JMP LCC06                   ; CB9C
LCB9F:
    LDA PadRightHeld            ; CB9F
    BEQ LCBCB                   ; CBA2
    LDA ActiveItem              ; CBA4
    BEQ LCBB6                   ; CBA7
    LDA TimerFrames             ; CBA9
    AND #$0C                    ; CBAC
    LSR A                       ; CBAE
    CLC                         ; CBAF
    ADC CarryingCrate           ; CBB0
    JMP LCBC1                   ; CBB3
LCBB6:
    LDA TimerFrames             ; CBB6
    AND #$18                    ; CBB9
    LSR A                       ; CBBB
    LSR A                       ; CBBC
    CLC                         ; CBBD
    ADC CarryingCrate           ; CBBE
LCBC1:
    TAX                         ; CBC1
    LDA LD746,X                 ; CBC2
    STA PlayerSprite            ; CBC5
    JMP LCC06                   ; CBC8
LCBCB:
    LDA PadLeftHeld             ; CBCB
    BEQ LCBF7                   ; CBCE
    LDA ActiveItem              ; CBD0
    BEQ LCBE2                   ; CBD3
    LDA TimerFrames             ; CBD5
    AND #$0C                    ; CBD8
    LSR A                       ; CBDA
    CLC                         ; CBDB
    ADC CarryingCrate           ; CBDC
    JMP LCBED                   ; CBDF
LCBE2:
    LDA TimerFrames             ; CBE2
    AND #$18                    ; CBE5
    LSR A                       ; CBE7
    LSR A                       ; CBE8
    CLC                         ; CBE9
    ADC CarryingCrate           ; CBEA
LCBED:
    TAX                         ; CBED
    LDA LD73E,X                 ; CBEE
    STA PlayerSprite            ; CBF1
    JMP LCC06                   ; CBF4
LCBF7:
    LDA PlayerFacing            ; CBF7
    ASL A                       ; CBFA
    CLC                         ; CBFB
    ADC CarryingCrate           ; CBFC
    TAX                         ; CBFF
    LDA LD74E,X                 ; CC00
    STA PlayerSprite            ; CC03
LCC06:
    RTS                         ; CC06
MovePlayerRight:
; while the Right flag $0901 is set and the right edge column ($0914) is below $9F: checks the stack height under it ($0907,Y) against the player's Y
    JSR GetPlayerSideColumns    ; CC07
    LDA PadRightHeld            ; CC0A
    BEQ LCC65                   ; CC0D
    LDA PlayerRightEdge         ; CC0F
    CMP #$9F                    ; CC12
    BCS LCC65                   ; CC14
    TYA                         ; CC16
    STA TempIndex               ; CC17
    JSR PushPlayerOutOfRightCell; CC19
    LDA TempIndex               ; CC1C
    TAY                         ; CC1E
    LDA ThrownActive            ; CC1F
    CLC                         ; CC22
    ADC ThrownActive+1          ; CC23
    BNE LCC65                   ; CC26
    LDA ColumnTopY,Y            ; CC28
    CMP PlayerY                 ; CC2B
    BCC LCC65                   ; CC2E
    LDA PlayerAirborne          ; CC30
    BNE LCC4A                   ; CC33
    LDA ActiveItem              ; CC35
    BEQ LCC4A                   ; CC38
    DEC SpeedStepToggle         ; CC3A
    LDA SpeedStepToggle         ; CC3D
    BNE LCC4A                   ; CC40
    LDA #$02                    ; CC42
    STA SpeedStepToggle         ; CC44
    INC PlayerX                 ; CC47
LCC4A:
    INC PlayerX                 ; CC4A
    JSR GetPlayerSideColumns    ; CC4D
    LDA PlayerY                 ; CC50
    CMP ColumnTopY,X            ; CC53
    BCS LCC65                   ; CC56
    LDA PlayerAirborne          ; CC58
    BNE LCC65                   ; CC5B
    LDA #$01                    ; CC5D
    STA PlayerAirborne          ; CC5F
    STA PlayerSpeedY            ; CC62
LCC65:
    LDA PadLeftHeld             ; CC65
    BEQ LCCC0                   ; CC68
    TYA                         ; CC6A
    STA TempIndex               ; CC6B
    JSR PushPlayerOutOfLeftCell ; CC6D
    LDA TempIndex               ; CC70
    TAY                         ; CC72
    LDA ThrownActive            ; CC73
    CLC                         ; CC76
    ADC ThrownActive+1          ; CC77
    BNE LCCC0                   ; CC7A
    LDA PlayerLeftEdge          ; CC7C
    CMP #$11                    ; CC7F
    BCC LCCC0                   ; CC81
    LDA ColumnTopY,X            ; CC83
    CMP PlayerY                 ; CC86
    BCC LCCC0                   ; CC89
    DEC PlayerX                 ; CC8B
    LDA PlayerAirborne          ; CC8E
    BNE LCCA8                   ; CC91
    LDA ActiveItem              ; CC93
    BEQ LCCA8                   ; CC96
    DEC SpeedStepToggle         ; CC98
    LDA SpeedStepToggle         ; CC9B
    BNE LCCA8                   ; CC9E
    LDA #$02                    ; CCA0
    STA SpeedStepToggle         ; CCA2
    DEC PlayerX                 ; CCA5
LCCA8:
    JSR GetPlayerSideColumns    ; CCA8
    LDA PlayerY                 ; CCAB
    CMP ColumnTopY,Y            ; CCAE
    BCS LCCC0                   ; CCB1
    LDA PlayerAirborne          ; CCB3
    BNE LCCC0                   ; CCB6
    LDA #$01                    ; CCB8
    STA PlayerAirborne          ; CCBA
    STA PlayerSpeedY            ; CCBD
LCCC0:
    LDA PadBPressed             ; CCC0
    BEQ LCCDD                   ; CCC3
    LDA #$01                    ; CCC5
    STA PlayerAirborne          ; CCC7
    LDA #$FD                    ; CCCA
    STA PlayerSpeedY            ; CCCC
    LDA ActiveItem              ; CCCF
    BEQ LCCDD                   ; CCD2
    LDA PlayerSpeedY            ; CCD4
    SEC                         ; CCD7
    SBC #$01                    ; CCD8
    STA PlayerSpeedY            ; CCDA
LCCDD:
    LDA PlayerAirborne          ; CCDD
    BEQ LCD31                   ; CCE0
    LDA PlayerY                 ; CCE2
    CLC                         ; CCE5
    ADC PlayerSpeedY            ; CCE6
    STA PlayerY                 ; CCE9
    JSR GetPlayerInnerColumns   ; CCEC
    LDA ColumnTopY,X            ; CCEF
    CMP ColumnTopY,Y            ; CCF2
    BCC LCCFF                   ; CCF5
    LDA ColumnTopY,Y            ; CCF7
    STA TempIndex               ; CCFA
    JMP LCD04                   ; CCFC
LCCFF:
    LDA ColumnTopY,X            ; CCFF
    STA TempIndex               ; CD02
LCD04:
    LDA PlayerYFrac             ; CD04
    ADC #$38                    ; CD07
    STA PlayerYFrac             ; CD09
    LDA PlayerSpeedY            ; CD0C
    ADC #$00                    ; CD0F
    STA PlayerSpeedY            ; CD11
    LDA TempIndex               ; CD14
    CMP PlayerY                 ; CD16
    BCS LCD31                   ; CD19
    LDA PlayerSpeedY            ; CD1B
    CMP #$F0                    ; CD1E
    BCS LCD31                   ; CD20
    LDA #$1F                    ; CD22
    STA SndRequest              ; CD24
    LDA #$00                    ; CD27
    STA PlayerAirborne          ; CD29
    LDA TempIndex               ; CD2C
    STA PlayerY                 ; CD2E
LCD31:
    RTS                         ; CD31
ComputeStackHeights:
; for each of the 9 columns: $0907,X = $CF less 16 for every filled cell of the stack grid at $0A00
    LDX #$00                    ; CD32
LCD34:
    LDA #$CF                    ; CD34
    STA ColumnTopY,X            ; CD36
    INX                         ; CD39
    TXA                         ; CD3A
    CMP #$09                    ; CD3B
    BNE LCD34                   ; CD3D
    LDA #$00                    ; CD3F
    STA TempIndex               ; CD41
    LDX #$00                    ; CD43
LCD45:
    LDA TempIndex               ; CD45
    TAY                         ; CD47
LCD48:
    LDA StackGrid,Y             ; CD48
    BEQ LCD62                   ; CD4B
    LDA ColumnTopY,X            ; CD4D
    SEC                         ; CD50
    SBC #$10                    ; CD51
    STA ColumnTopY,X            ; CD53
    TYA                         ; CD56
    CLC                         ; CD57
    ADC #$09                    ; CD58
    CMP #$51                    ; CD5A
    BCS LCD62                   ; CD5C
    TAY                         ; CD5E
    JMP LCD48                   ; CD5F
LCD62:
    INX                         ; CD62
    TXA                         ; CD63
    CMP #$09                    ; CD64
    BEQ LCD6D                   ; CD66
    INC TempIndex               ; CD68
    JMP LCD45                   ; CD6A
LCD6D:
    RTS                         ; CD6D
GetPlayerSideColumns:
; X and Y = the columns of player X $0905 - 5 and + 5 ($0913/$0914)
    LDA PlayerX                 ; CD6E
    SEC                         ; CD71
    SBC #$05                    ; CD72
    STA PlayerLeftEdge          ; CD74
    CLC                         ; CD77
    ADC #$0A                    ; CD78
    STA PlayerRightEdge         ; CD7A
    LDA PlayerLeftEdge          ; CD7D
    SEC                         ; CD80
    SBC #$10                    ; CD81
    JSR ShiftRight4             ; CD83
    TAX                         ; CD86
    LDA PlayerRightEdge         ; CD87
    SEC                         ; CD8A
    SBC #$10                    ; CD8B
    JSR ShiftRight4             ; CD8D
    TAY                         ; CD90
    RTS                         ; CD91
GetPlayerInnerColumns:
; X and Y = the columns of player X $0905 - 4 and + 4
    LDA PlayerX                 ; CD92
    SEC                         ; CD95
    SBC #$04                    ; CD96
    STA TempIndex               ; CD98
    CLC                         ; CD9A
    ADC #$08                    ; CD9B
    STA TempB6                  ; CD9D
    LDA TempIndex               ; CD9F
    SEC                         ; CDA1
    SBC #$10                    ; CDA2
    JSR ShiftRight4             ; CDA4
    TAX                         ; CDA7
    LDA TempB6                  ; CDA8
    SEC                         ; CDAA
    SBC #$10                    ; CDAB
    JSR ShiftRight4             ; CDAD
    TAY                         ; CDB0
    RTS                         ; CDB1
CheckFallingCrateHitsPlayer:
; for every active falling crate: within 8 px of the player's X and less than $1A above its Y
    LDX #$00                    ; CDB2
LCDB4:
    LDA CrateFalling,X          ; CDB4
    BEQ LCDFB                   ; CDB7
    LDA CrateX,X                ; CDB9
    STA TempX                   ; CDBC
    LDA PlayerX                 ; CDBE
    STA TempY                   ; CDC1
    JSR AbsDifference           ; CDC3
    LDA AbsDiffResult           ; CDC6
    CMP #$08                    ; CDC9
    BCS LCDFB                   ; CDCB
    LDA PlayerY                 ; CDCD
    SEC                         ; CDD0
    SBC CrateY,X                ; CDD1
    CMP #$1A                    ; CDD4
    BCS LCDFB                   ; CDD6
    LDA #$1C                    ; CDD8
    STA SndRequest              ; CDDA
    LDA #$00                    ; CDDD
    STA CrateFalling,X          ; CDDF
    LDA #$18                    ; CDE2
    STA BurstTimer              ; CDE4
    LDA #$30                    ; CDE7
    STA HurtTimer               ; CDE9
    LDA CrateX,X                ; CDEC
    STA BurstX                  ; CDEF
    LDA CrateY,X                ; CDF2
    STA BurstY                  ; CDF5
    JMP LCE01                   ; CDF8
LCDFB:
    INX                         ; CDFB
    TXA                         ; CDFC
    CMP #$12                    ; CDFD
    BNE LCDB4                   ; CDFF
LCE01:
    LDA HurtTimer               ; CE01
    BEQ LCE16                   ; CE04
    DEC HurtTimer               ; CE06
    LDA HurtTimer               ; CE09
    JSR ShiftRight4             ; CE0C
    TAX                         ; CE0F
    LDA LD789,X                 ; CE10
    STA PlayerSprite            ; CE13
LCE16:
    RTS                         ; CE16
PushPlayerFromFallingCrates:
; for each of the 18 falling crates ($0952): pushes the player X 1-2 px away when 11-12 px to the side; $0911 = 1 when a crate is within 11 px across and 7 px below
    LDX #$00                    ; CE17
LCE19:
    LDA CrateFalling,X          ; CE19
    BEQ LCE77                   ; CE1C
    LDA PlayerY                 ; CE1E
    SEC                         ; CE21
    SBC CrateY,X                ; CE22
    CMP #$20                    ; CE25
    BCS LCE53                   ; CE27
    LDA CrateX,X                ; CE29
    SEC                         ; CE2C
    SBC PlayerX                 ; CE2D
    CMP #$0B                    ; CE30
    BEQ LCE3B                   ; CE32
    CMP #$0C                    ; CE34
    BNE LCE3E                   ; CE36
    DEC PlayerX                 ; CE38
LCE3B:
    DEC PlayerX                 ; CE3B
LCE3E:
    LDA PlayerX                 ; CE3E
    SEC                         ; CE41
    SBC CrateX,X                ; CE42
    CMP #$0B                    ; CE45
    BEQ LCE50                   ; CE47
    CMP #$0C                    ; CE49
    BNE LCE53                   ; CE4B
    INC PlayerX                 ; CE4D
LCE50:
    INC PlayerX                 ; CE50
LCE53:
    LDA CrateX,X                ; CE53
    STA TempX                   ; CE56
    LDA PlayerX                 ; CE58
    STA TempY                   ; CE5B
    JSR AbsDifference           ; CE5D
    LDA AbsDiffResult           ; CE60
    CMP #$0B                    ; CE63
    BCS LCE77                   ; CE65
    LDA CrateY,X                ; CE67
    SEC                         ; CE6A
    SBC PlayerY                 ; CE6B
    CMP #$07                    ; CE6E
    BCS LCE77                   ; CE70
    LDA #$01                    ; CE72
    STA PlayerSpeedY            ; CE74
LCE77:
    INX                         ; CE77
    TXA                         ; CE78
    CMP #$12                    ; CE79
    BNE LCE19                   ; CE7B
    RTS                         ; CE7D
UpdateGrabbers:
; after the start timer: the two grabbers $083C,X move left by $0838 (+ fraction $083A) at Y $1F; past X $38 the other one starts with a random drop X $0843; at X < 3 back to $B0
    LDA StartDelay              ; CE7E
    BEQ LCE86                   ; CE81
    JMP LCF28                   ; CE83
LCE86:
    LDX #$00                    ; CE86
LCE88:
    LDA GrabberActive,X         ; CE88
    BNE LCE90                   ; CE8B
    JMP LCF1F                   ; CE8D
LCE90:
    JSR UpdateGrabberDrop       ; CE90
    TXA                         ; CE93
    STA TempIndex               ; CE94
    LDA GrabberX,X              ; CE96
    STA TempX                   ; CE99
    LDA #$05                    ; CE9B
    STA Addr8000Bank            ; CE9D
    JSR MapRom8000              ; CE9F
    LDA GrabberSprite,X         ; CEA2
    LDX TempX                   ; CEA5
    LDY #$1F                    ; CEA7
    JSR DrawSpriteAt            ; CEA9
    LDA TempIndex               ; CEAC
    TAX                         ; CEAE
    LDA GrabberDropTimer,X      ; CEAF
    CMP #$02                    ; CEB2
    BCS LCF1F                   ; CEB4
    LDA GrabberXFrac,X          ; CEB6
    CLC                         ; CEB9
    ADC GrabberSpeedFrac        ; CEBA
    STA GrabberXFrac,X          ; CEBD
    BCC LCECA                   ; CEC0
    LDA GrabberX,X              ; CEC2
    SBC #$01                    ; CEC5
    STA GrabberX,X              ; CEC7
LCECA:
    LDA GrabberX,X              ; CECA
    SEC                         ; CECD
    SBC GrabberSpeed            ; CECE
    STA GrabberX,X              ; CED1
    LDA GrabberX,X              ; CED4
    CMP #$38                    ; CED7
    BCS LCF06                   ; CED9
    TXA                         ; CEDB
    EOR #$01                    ; CEDC
    TAY                         ; CEDE
    LDA GrabberActive,Y         ; CEDF
    BNE LCF06                   ; CEE2
    LDA #$01                    ; CEE4
    STA GrabberActive,Y         ; CEE6
    JSR RandomNext              ; CEE9
    LDA RandomSeed              ; CEEC
    CMP #$18                    ; CEEE
    BCC LCF01                   ; CEF0
    AND #$07                    ; CEF2
    ASL A                       ; CEF4
    ASL A                       ; CEF5
    ASL A                       ; CEF6
    ASL A                       ; CEF7
    CLC                         ; CEF8
    ADC #$18                    ; CEF9
    STA GrabberDropX,Y          ; CEFB
    JMP LCF06                   ; CEFE
LCF01:
    LDA #$98                    ; CF01
    STA GrabberDropX,Y          ; CF03
LCF06:
    LDA GrabberX,X              ; CF06
    CMP #$03                    ; CF09
    BCS LCF1F                   ; CF0B
    LDA #$B0                    ; CF0D
    STA GrabberX,X              ; CF0F
    LDA #$15                    ; CF12
    STA GrabberSprite,X         ; CF14
    LDA #$00                    ; CF17
    STA GrabberActive,X         ; CF19
    STA GrabberDropTimer,X      ; CF1C
LCF1F:
    INX                         ; CF1F
    TXA                         ; CF20
    CMP #$02                    ; CF21
    BEQ LCF28                   ; CF23
    JMP LCE88                   ; CF25
LCF28:
    RTS                         ; CF28
UpdateGrabberDrop:
; CheckGrabberAtDropX; sprite $14/$15/$16 by the drop timer $0841; at $0F starts a falling crate in the grabber's column ($0952,Y = 1, Y + 9 if taken)
    JSR CheckGrabberAtDropX     ; CF29
    LDA GrabberDropTimer,X      ; CF2C
    BEQ LCF3D                   ; CF2F
    CMP #$01                    ; CF31
    BEQ LCF42                   ; CF33
    DEC GrabberDropTimer,X      ; CF35
    LDA #$16                    ; CF38
    JMP LCF44                   ; CF3A
LCF3D:
    LDA #$14                    ; CF3D
    JMP LCF44                   ; CF3F
LCF42:
    LDA #$15                    ; CF42
LCF44:
    STA GrabberSprite,X         ; CF44
    LDA GrabberDropTimer,X      ; CF47
    CMP #$0F                    ; CF4A
    BNE LCF66                   ; CF4C
    LDA GrabberX,X              ; CF4E
    SBC #$15                    ; CF51
    JSR ShiftRight4             ; CF53
    TAY                         ; CF56
    LDA CrateFalling,Y          ; CF57
    BEQ LCF61                   ; CF5A
    TYA                         ; CF5C
    CLC                         ; CF5D
    ADC #$09                    ; CF5E
    TAY                         ; CF60
LCF61:
    LDA #$01                    ; CF61
    STA CrateFalling,Y          ; CF63
LCF66:
    RTS                         ; CF66
CheckGrabberAtDropX:
; grabber X reached its drop X $0843: X = $0843, drop timer $0841 = $10
    LDA GrabberDropTimer,X      ; CF67
    BNE LCF7C                   ; CF6A
    LDA GrabberDropX,X          ; CF6C
    CMP GrabberX,X              ; CF6F
    BCC LCF7C                   ; CF72
    STA GrabberX,X              ; CF74
    LDA #$10                    ; CF77
    STA GrabberDropTimer,X      ; CF79
LCF7C:
    RTS                         ; CF7C
UpdateFallingCrates:
; fall speed $0915/$0916 by $0826/$0827, then MoveFallingCrates
    LDA LevelDigits+1           ; CF7D
    BNE LCFAC                   ; CF80
    LDA LevelDigits             ; CF82
    CMP #$06                    ; CF85
    BCS LCFAC                   ; CF87
    AND #$02                    ; CF89
    BNE LCFA4                   ; CF8B
    LDA LevelDigits             ; CF8D
    AND #$40                    ; CF90
    BNE LCF97                   ; CF92
    JMP MoveFallingCrates       ; CF94
LCF97:
    LDA #$02                    ; CF97
    STA FallSpeed               ; CF99
    LDA #$00                    ; CF9C
    STA FallSpeedFrac           ; CF9E
    JMP MoveFallingCrates       ; CFA1
LCFA4:
    LDA #$80                    ; CFA4
    STA FallSpeedFrac           ; CFA6
    JMP MoveFallingCrates       ; CFA9
LCFAC:
    LDA #$02                    ; CFAC
    STA FallSpeed               ; CFAE
    LDA #$80                    ; CFB1
    STA FallSpeedFrac           ; CFB3
MoveFallingCrates:
; every active entry: Y $0940/$0929 + speed $0916/$0915, drawn as sprite $11
    LDX #$00                    ; CFB6
LCFB8:
    LDA CrateFalling,X          ; CFB8
    BEQ LCFF6                   ; CFBB
    LDA CrateYFrac,X            ; CFBD
    CLC                         ; CFC0
    ADC FallSpeedFrac           ; CFC1
    STA CrateYFrac,X            ; CFC4
    LDA CrateY,X                ; CFC7
    ADC #$00                    ; CFCA
    CLC                         ; CFCC
    ADC FallSpeed               ; CFCD
    STA CrateY,X                ; CFD0
    TXA                         ; CFD3
    STA TempIndex               ; CFD4
    LDA CrateX,X                ; CFD6
    STA TempX                   ; CFD9
    LDA CrateY,X                ; CFDB
    STA TempY                   ; CFDE
    LDA #$05                    ; CFE0
    STA Addr8000Bank            ; CFE2
    JSR MapRom8000              ; CFE4
    LDA #$11                    ; CFE7
    LDX TempX                   ; CFE9
    LDY TempY                   ; CFEB
    JSR DrawSpriteAt            ; CFED
    LDA TempIndex               ; CFF0
    TAX                         ; CFF2
    JSR CheckFallingCrateLanded ; CFF3
LCFF6:
    INX                         ; CFF6
    TXA                         ; CFF7
    CMP #$12                    ; CFF8
    BNE LCFB8                   ; CFFA
    RTS                         ; CFFC
CheckFallingCrateLanded:
; crate X reached the stack height of its column ($0907 - $0C): sound $19, entry freed, the grid cell set to 1 (from Y $40 down), Y back to $26
    TXA                         ; CFFD
    CMP #$09                    ; CFFE
    BCC LD009                   ; D000
    SEC                         ; D002
    SBC #$09                    ; D003
    TAY                         ; D005
    JMP LD00B                   ; D006
LD009:
    TXA                         ; D009
    TAY                         ; D00A
LD00B:
    LDA ColumnTopY,Y            ; D00B
    SEC                         ; D00E
    SBC #$0C                    ; D00F
    STA TempX                   ; D011
    LDA CrateY,X                ; D013
    CMP TempX                   ; D016
    BCC LD04D                   ; D018
    TXA                         ; D01A
    CMP #$09                    ; D01B
    BCC LD022                   ; D01D
    SEC                         ; D01F
    SBC #$09                    ; D020
LD022:
    STA TempIndex               ; D022
    LDA #$19                    ; D024
    STA SndRequest              ; D026
    LDA #$00                    ; D029
    STA CrateFalling,X          ; D02B
    LDA CrateY,X                ; D02E
    CMP #$40                    ; D031
    BCC LD048                   ; D033
    SEC                         ; D035
    SBC #$18                    ; D036
    JSR ShiftRight4             ; D038
    TAY                         ; D03B
    LDA LD70F,Y                 ; D03C
    CLC                         ; D03F
    ADC TempIndex               ; D040
    TAY                         ; D042
    LDA #$01                    ; D043
    STA StackGrid,Y             ; D045
LD048:
    LDA #$26                    ; D048
    STA CrateY,X                ; D04A
LD04D:
    RTS                         ; D04D
CarryPlayTime:
; $0852 (seconds, + 1 in CountDownTimerDigits) carries at 60 into $0851, and $0851 at 60 into $0850
    LDA PlaySeconds             ; D04E
    CMP #$3C                    ; D051
    BCC LD06C                   ; D053
    LDA #$00                    ; D055
    STA PlaySeconds             ; D057
    INC PlayMinutes             ; D05A
    LDA PlayMinutes             ; D05D
    CMP #$3C                    ; D060
    BCC LD06C                   ; D062
    LDA #$00                    ; D064
    STA PlayMinutes             ; D066
    INC PlayHours               ; D069
LD06C:
    RTS                         ; D06C
CarryCounter0853:
; four decimal digits $0853-$0856 carried at 10
    LDA UnusedCounter           ; D06D
    CMP #$0A                    ; D070
    BCC LD09A                   ; D072
    LDA #$00                    ; D074
    STA UnusedCounter           ; D076
    INC UnusedCounter+1         ; D079
    LDA UnusedCounter+1         ; D07C
    CMP #$0A                    ; D07F
    BCC LD09A                   ; D081
    LDA #$00                    ; D083
    STA UnusedCounter+1         ; D085
    INC UnusedCounter+2         ; D088
    LDA UnusedCounter+2         ; D08B
    CMP #$0A                    ; D08E
    BCC LD09A                   ; D090
    LDA #$00                    ; D092
    STA UnusedCounter+2         ; D094
    INC UnusedCounter+3         ; D097
LD09A:
    RTS                         ; D09A
UpdateThrownCrates:
; for both thrown crates $0AE0,X: sprite $11 at $0AE2/$0AE4, X step $D752,X snapping to a column, Y + speed $0AE6 (up to 3); on the stack (sound $19) the grid cell set, or once $0867 reaches $78 an item appears ($085A = $30)
    LDX #$00                    ; D09B
LD09D:
    LDA ThrownActive,X          ; D09D
    BNE LD0A5                   ; D0A0
    JMP LD164                   ; D0A2
LD0A5:
    LDA ThrownX,X               ; D0A5
    STA TempX                   ; D0A8
    LDA ThrownY,X               ; D0AA
    STA TempY                   ; D0AD
    TXA                         ; D0AF
    STA TempIndex               ; D0B0
    LDA #$05                    ; D0B2
    STA Addr8000Bank            ; D0B4
    JSR MapRom8000              ; D0B6
    LDA #$11                    ; D0B9
    LDX TempX                   ; D0BB
    LDY TempY                   ; D0BD
    JSR DrawSpriteAt            ; D0BF
    LDA TempIndex               ; D0C2
    TAX                         ; D0C4
    INC ThrownFrames            ; D0C5
    LDA ThrownFrames            ; D0C8
    CMP #$04                    ; D0CB
    BCC LD0EC                   ; D0CD
    LDA ThrownX,X               ; D0CF
    AND #$0F                    ; D0D2
    CMP #$08                    ; D0D4
    BEQ LD0F6                   ; D0D6
    CMP #$07                    ; D0D8
    BNE LD0E2                   ; D0DA
    INC ThrownX,X               ; D0DC
    JMP LD0F6                   ; D0DF
LD0E2:
    CMP #$09                    ; D0E2
    BNE LD0EC                   ; D0E4
    DEC ThrownX,X               ; D0E6
    JMP LD0F6                   ; D0E9
LD0EC:
    LDA ThrownX,X               ; D0EC
    CLC                         ; D0EF
    ADC LD752,X                 ; D0F0
    STA ThrownX,X               ; D0F3
LD0F6:
    LDA ThrownY,X               ; D0F6
    CLC                         ; D0F9
    ADC ThrownSpeedY            ; D0FA
    STA ThrownY,X               ; D0FD
    LDA ThrownSpeedY            ; D100
    CMP #$03                    ; D103
    BEQ LD10A                   ; D105
    INC ThrownSpeedY            ; D107
LD10A:
    LDA ThrownX,X               ; D10A
    SEC                         ; D10D
    SBC #$10                    ; D10E
    JSR ShiftRight4             ; D110
    TAY                         ; D113
    LDA ThrownY,X               ; D114
    CLC                         ; D117
    ADC #$05                    ; D118
    CMP ColumnTopY,Y            ; D11A
    BCC LD164                   ; D11D
    LDA #$19                    ; D11F
    STA SndRequest              ; D121
    LDA #$00                    ; D124
    STA ThrownActive,X          ; D126
    STA ThrownFrames            ; D129
    LDA SecondsSinceItem        ; D12C
    CMP #$78                    ; D12F
    BCC LD14C                   ; D131
    LDA #$00                    ; D133
    STA SecondsSinceItem        ; D135
    LDA #$30                    ; D138
    STA ItemAppearTimer         ; D13A
    LDA ColumnTopY,Y            ; D13D
    STA ItemAppearY             ; D140
    LDA ThrownX,X               ; D143
    STA ItemAppearX             ; D146
    JMP LD16D                   ; D149
LD14C:
    LDA ThrownX,X               ; D14C
    STA TempX                   ; D14F
    LDA ThrownY,X               ; D151
    CLC                         ; D154
    SBC #$10                    ; D155
    STA TempY                   ; D157
    JSR GetCellAtPixel          ; D159
    LDA #$01                    ; D15C
    STA StackGrid,Y             ; D15E
    JMP LD16D                   ; D161
LD164:
    INX                         ; D164
    TXA                         ; D165
    CMP #$02                    ; D166
    BEQ LD16D                   ; D168
    JMP LD09D                   ; D16A
LD16D:
    RTS                         ; D16D
UpdateItemAppear:
; while $085A counts down: sprite from $D760 at $085B/$085C; at 0 a random item type 1 or 3 in $085D at that place ($085F/$0860)
    LDA ItemAppearTimer         ; D16E
    BEQ LD1BF                   ; D171
    JSR ShiftRight4             ; D173
    TAX                         ; D176
    LDA #$05                    ; D177
    STA Addr8000Bank            ; D179
    JSR MapRom8000              ; D17B
    LDA LD760,X                 ; D17E
    LDX ItemAppearX             ; D181
    LDY ItemAppearY             ; D184
    JSR DrawSpriteAt            ; D187
    DEC ItemAppearTimer         ; D18A
    LDA ItemAppearTimer         ; D18D
    BNE LD1BF                   ; D190
    LDA RandomSeed              ; D192
    AND #$0F                    ; D194
    CMP #$05                    ; D196
    BCC LD1A6                   ; D198
    CMP #$0A                    ; D19A
    BCC LD1AE                   ; D19C
    LDA #$03                    ; D19E
    STA ItemType                ; D1A0
    JMP LD1B3                   ; D1A3
LD1A6:
    LDA #$01                    ; D1A6
    STA ItemType                ; D1A8
    JMP LD1B3                   ; D1AB
LD1AE:
    LDA #$03                    ; D1AE
    STA ItemType                ; D1B0
LD1B3:
    LDA ItemAppearX             ; D1B3
    STA ItemX                   ; D1B6
    LDA ItemAppearY             ; D1B9
    STA ItemY                   ; D1BC
LD1BF:
    RTS                         ; D1BF
DrawItem:
; item $085D: sprite $43 (type 1), $48 (type 2) or animated from $D75C at $085F/$0860
    LDA ItemType                ; D1C0
    BEQ LD223                   ; D1C3
    CMP #$01                    ; D1C5
    BEQ LD1F0                   ; D1C7
    CMP #$02                    ; D1C9
    BEQ LD20B                   ; D1CB
    LDA TimerFrames             ; D1CD
    JSR ShiftRight4             ; D1D0
    TAX                         ; D1D3
    LDA LD75C,X                 ; D1D4
    STA ItemSprite              ; D1D7
    LDA #$05                    ; D1DA
    STA Addr8000Bank            ; D1DC
    JSR MapRom8000              ; D1DE
    LDA ItemSprite              ; D1E1
    LDX ItemX                   ; D1E4
    LDY ItemY                   ; D1E7
    JSR DrawSpriteAt            ; D1EA
    JMP LD223                   ; D1ED
LD1F0:
    LDA #$43                    ; D1F0
    STA ItemSprite              ; D1F2
    LDA #$05                    ; D1F5
    STA Addr8000Bank            ; D1F7
    JSR MapRom8000              ; D1F9
    LDA ItemSprite              ; D1FC
    LDX ItemX                   ; D1FF
    LDY ItemY                   ; D202
    JSR DrawSpriteAt            ; D205
    JMP LD223                   ; D208
LD20B:
    LDA #$48                    ; D20B
    STA ItemSprite              ; D20D
    LDA #$05                    ; D210
    STA Addr8000Bank            ; D212
    JSR MapRom8000              ; D214
    LDA ItemSprite              ; D217
    LDX ItemX                   ; D21A
    LDY ItemY                   ; D21D
    JSR DrawSpriteAt            ; D220
LD223:
    RTS                         ; D223
CheckCrateCrushesItem:
; item removed ($085D = 0) when the crate Y $0929 of its column is within 16 px above it
    LDA ItemType                ; D224
    BEQ LD243                   ; D227
    LDA ItemX                   ; D229
    SEC                         ; D22C
; data region $31D22D-$31D22D (code): bank 18E $D22D: the opcode of SBC #$10 at $D22D, the instruction after the decoded SEC at $D22C (LDA $085F / SEC / SBC #$10); the next line holds its operand and the code after it. Its only read flag is the wrong-page dummy read of the taken BEQ $D32D at $D2C9
    .byte $E9
; data region $31D22E-$31D242 (code): code reachable from executed code but not decoded: SEC fall-through at $D22C, reached by BEQ fall-through at $D227
    .byte $10,$20,$31,$D6,$AA,$AD,$60,$08,$38,$FD,$29,$09,$C9,$10,$B0,$05
    .byte $A9,$00,$8D,$5D,$08
LD243:
    RTS                         ; D243
CheckThrownCrateHitsItem:
; item removed when a thrown crate is within 5 px across and 13 px up or down
    LDA ItemType                ; D244
    BEQ LD282                   ; D247
    LDA #$00                    ; D249
LD24B:
    LDA ThrownActive,X          ; D24B
    BEQ LD27D                   ; D24E
    LDA CrateX,X                ; D250
    STA TempX                   ; D253
    LDA ItemX                   ; D255
    STA TempY                   ; D258
    JSR AbsDifference           ; D25A
    LDA AbsDiffResult           ; D25D
    CMP #$05                    ; D260
    BCS LD282                   ; D262
    LDA CrateY,X                ; D264
    STA TempX                   ; D267
    LDA ItemY                   ; D269
    STA TempY                   ; D26C
    JSR AbsDifference           ; D26E
    LDA AbsDiffResult           ; D271
    CMP #$0D                    ; D274
    BCS LD282                   ; D276
    LDA #$00                    ; D278
    STA ItemType                ; D27A
LD27D:
    INX                         ; D27D
    CMP #$02                    ; D27E
    BNE LD24B                   ; D280
LD282:
    RTS                         ; D282
CheckPlayerCollectsItem:
; player within 4 px of the item: $0861 = item type, sound $11, item removed; type 1 stores the second count $0852 in $0868
    LDA ItemType                ; D283
    BEQ LD2BF                   ; D286
    LDA ItemX                   ; D288
    CMP PlayerX                 ; D28B
    BCC LD297                   ; D28E
    SEC                         ; D290
    SBC PlayerX                 ; D291
    JMP LD29E                   ; D294
LD297:
    LDA PlayerX                 ; D297
    SEC                         ; D29A
    SBC ItemX                   ; D29B
LD29E:
    CMP #$04                    ; D29E
    BCS LD2BF                   ; D2A0
    LDA ItemType                ; D2A2
    STA ActiveItem              ; D2A5
    LDA #$11                    ; D2A8
    STA SndRequest              ; D2AA
    LDA #$00                    ; D2AD
    STA ItemType                ; D2AF
    LDA ActiveItem              ; D2B2
    CMP #$01                    ; D2B5
    BNE LD2BF                   ; D2B7
    LDA PlaySeconds             ; D2B9
    STA ItemStartSecond         ; D2BC
LD2BF:
    RTS                         ; D2BF
UpdatePortrait:
; SelectPortraitMood; when the mood $0863 differs from the drawn one $0864, redraws the 6 x 2 portrait rows ($D763/$D769) over three frames; else animates it every 8 frames ($D781/$D785 at $00D8)
    JSR SelectPortraitMood      ; D2C0
    LDA PortraitShown           ; D2C3
    CMP PortraitMood            ; D2C6
    BEQ LD32D                   ; D2C9
    LDA PortraitStep            ; D2CB
    BNE LD2DE                   ; D2CE
    LDA TimerFrames             ; D2D0
    AND #$07                    ; D2D3
    CMP #$05                    ; D2D5
    BNE LD32D                   ; D2D7
    LDA #$03                    ; D2D9
    STA PortraitStep            ; D2DB
LD2DE:
    LDA PortraitMood            ; D2DE
    TAX                         ; D2E1
    LDA LD763,X                 ; D2E2
    STA $06                     ; D2E5
    LDA LD763+1,X               ; D2E7
    STA $07                     ; D2EA
    LDA LD769,X                 ; D2EC
    STA $02                     ; D2EF
    LDA LD769+1,X               ; D2F1
    STA $03                     ; D2F4
    DEC PortraitStep            ; D2F6
    LDA PortraitStep            ; D2F9
    TAY                         ; D2FC
    LDA ($06),Y                 ; D2FD
    STA BlockScreenOffset       ; D2FF
    LDA ($02),Y                 ; D302
    STA BlockScreenOffset+1     ; D304
    LDA LD76F,Y                 ; D307
    STA BlockPpuAddr            ; D30A
    LDA #$00                    ; D30D
    STA BlockPpuAddr+1          ; D30F
    LDA #$06                    ; D312
    STA BlockWidth              ; D314
    LDA #$02                    ; D317
    STA BlockHeight             ; D319
    JSR QueueBlockFrom0802Both  ; D31C
    LDA PortraitStep            ; D31F
    BNE LD36C                   ; D322
    LDA PortraitMood            ; D324
    STA PortraitShown           ; D327
    JMP LD36C                   ; D32A
LD32D:
    LDA PortraitShown           ; D32D
    BEQ LD36C                   ; D330
    AND #$02                    ; D332
    STA TempIndex               ; D334
    LDA TimerFrames             ; D336
    AND #$07                    ; D339
    BNE LD36C                   ; D33B
    LDA TimerFrames             ; D33D
    AND #$08                    ; D340
    LSR A                       ; D342
    LSR A                       ; D343
    LSR A                       ; D344
    CLC                         ; D345
    ADC TempIndex               ; D346
    TAX                         ; D348
    LDA LD781,X                 ; D349
    STA BlockScreenOffset       ; D34C
    LDA LD785,X                 ; D34F
    STA BlockScreenOffset+1     ; D352
    LDA #$D8                    ; D355
    STA BlockPpuAddr            ; D357
    LDA #$00                    ; D35A
    STA BlockPpuAddr+1          ; D35C
    LDA #$06                    ; D35F
    STA BlockWidth              ; D361
    LDA #$02                    ; D364
    STA BlockHeight             ; D366
    JSR QueueBlockFrom0802Both  ; D369
LD36C:
    RTS                         ; D36C
SelectPortraitMood:
; $0863 = 2 if any cell of grid row 3 ($0A1B-$0A23) is filled, else 0 (4 while $0866 counts down)
    LDA HappyTimer              ; D36D
    BEQ LD37D                   ; D370
    DEC HappyTimer              ; D372
    LDA #$04                    ; D375
    STA PortraitMood            ; D377
    JMP LD397                   ; D37A
LD37D:
    LDX #$1B                    ; D37D
LD37F:
    LDA StackGrid,X             ; D37F
    BNE LD392                   ; D382
    INX                         ; D384
    TXA                         ; D385
    CMP #$24                    ; D386
    BNE LD37F                   ; D388
    LDA #$00                    ; D38A
    STA PortraitMood            ; D38C
    JMP LD397                   ; D38F
LD392:
    LDA #$02                    ; D392
    STA PortraitMood            ; D394
LD397:
    RTS                         ; D397
UpdateItem:
; UpdateItemAppear, DrawItem, CheckCrateCrushesItem, CheckThrownCrateHitsItem, CheckPlayerCollectsItem, ApplyItemEffect
    JSR UpdateItemAppear        ; D398
    JSR DrawItem                ; D39B
    JSR CheckCrateCrushesItem   ; D39E
    JSR CheckThrownCrateHitsItem; D3A1
    JSR CheckPlayerCollectsItem ; D3A4
    JSR ApplyItemEffect         ; D3A7
    RTS                         ; D3AA
ApplyItemEffect:
; collected item $0861: type 3 adds 2 to the time digit $0821 and the score digit $082B; type 2 ends at once; type 1 ends 30 seconds ($0852) after $0868
    LDA ActiveItem              ; D3AB
    BEQ LD424                   ; D3AE
    CMP #$01                    ; D3B0
    BEQ LD3F5                   ; D3B2
    CMP #$02                    ; D3B4
    BEQ LD41F                   ; D3B6
    LDA TimerDigits+1           ; D3B8
    CMP #$09                    ; D3BB
    BNE LD3CA                   ; D3BD
    INC TimerDigits+2           ; D3BF
    LDA #$01                    ; D3C2
    STA TimerDigits+1           ; D3C4
    JMP LD3D0                   ; D3C7
LD3CA:
    INC TimerDigits+1           ; D3CA
    INC TimerDigits+1           ; D3CD
LD3D0:
    LDA ScoreDigits+1           ; D3D0
    CMP #$09                    ; D3D3
    BNE LD3E7                   ; D3D5
    LDA #$01                    ; D3D7
    STA ScoreDigits+1           ; D3D9
    INC ScoreDigits+2           ; D3DC
    LDA #$00                    ; D3DF
    STA ActiveItem              ; D3E1
    JMP LD424                   ; D3E4
LD3E7:
    INC ScoreDigits+1           ; D3E7
    INC ScoreDigits+1           ; D3EA
    LDA #$00                    ; D3ED
    STA ActiveItem              ; D3EF
    JMP LD424                   ; D3F2
LD3F5:
    LDA PlaySeconds             ; D3F5
    CMP #$1E                    ; D3F8
    BCC LD40C                   ; D3FA
    SEC                         ; D3FC
    SBC ItemStartSecond         ; D3FD
    CMP #$1E                    ; D400
    BNE LD424                   ; D402
    LDA #$00                    ; D404
; data region $31D406-$31D406 (code): bank 18E $D406: the opcode of STA $0861 at $D406, the instruction after the decoded LDA #$00 at $D404; the next line holds its operand and the JMP $D424 after it. Its only read flag is the wrong-page dummy read of the taken BNE $D506 at $D4D0
    .byte $8D
; data region $31D407-$31D40B (code): code reachable from executed code but not decoded: LDA fall-through at $D404, reached by BEQ fall-through at $D3AE
    .byte $61,$08,$4C,$24,$D4
LD40C:
    LDA ItemStartSecond         ; D40C
    SEC                         ; D40F
    SBC PlaySeconds             ; D410
    CMP #$1E                    ; D413
    BNE LD424                   ; D415
    LDA #$00                    ; D417
    STA ActiveItem              ; D419
    JMP LD424                   ; D41C
LD41F:
    LDA #$00                    ; D41F
    STA ActiveItem              ; D421
LD424:
    RTS                         ; D424
SettlePlayerAndStack:
; standing still: snaps player X to the column edge and Y to the higher of the two stack heights under it; then moves each filled cell with an empty cell below down one row
    LDA PlayerAirborne          ; D425
    BNE LD4A9                   ; D428
    LDA PadRightHeld            ; D42A
    BNE LD4A9                   ; D42D
    LDA PadLeftHeld             ; D42F
    BNE LD4A9                   ; D432
    LDA PlayerX                 ; D434
    AND #$0F                    ; D437
    CMP #$0C                    ; D439
    BCC LD45D                   ; D43B
    LDA PlayerX                 ; D43D
    SEC                         ; D440
    SBC #$13                    ; D441
    JSR ShiftRight4             ; D443
    TAX                         ; D446
    LDA PlayerY                 ; D447
    CMP ColumnTopY,X            ; D44A
    BEQ LD47E                   ; D44D
    LDA PlayerX                 ; D44F
    AND #$F0                    ; D452
    CLC                         ; D454
    ADC #$0B                    ; D455
    STA PlayerX                 ; D457
    JMP LD47E                   ; D45A
LD45D:
    CMP #$05                    ; D45D
    BCS LD47E                   ; D45F
    LDA PlayerX                 ; D461
    SEC                         ; D464
    SBC #$0D                    ; D465
    JSR ShiftRight4             ; D467
    TAX                         ; D46A
    LDA PlayerY                 ; D46B
    CMP ColumnTopY,X            ; D46E
    BEQ LD47E                   ; D471
    LDA PlayerX                 ; D473
    AND #$F0                    ; D476
    CLC                         ; D478
    ADC #$04                    ; D479
    STA PlayerX                 ; D47B
LD47E:
    LDA PlayerX                 ; D47E
    SEC                         ; D481
    SBC #$13                    ; D482
    JSR ShiftRight4             ; D484
    TAX                         ; D487
    LDA ColumnTopY,X            ; D488
    STA TempIndex               ; D48B
    LDA PlayerX                 ; D48D
    SEC                         ; D490
    SBC #$0D                    ; D491
    JSR ShiftRight4             ; D493
    TAX                         ; D496
    LDA ColumnTopY,X            ; D497
    CMP TempIndex               ; D49A
    BCS LD4A4                   ; D49C
    STA PlayerY                 ; D49E
    JMP LD4A9                   ; D4A1
LD4A4:
    LDA TempIndex               ; D4A4
    STA PlayerY                 ; D4A6
LD4A9:
    LDX #$00                    ; D4A9
LD4AB:
    LDA StackGrid,X             ; D4AB
    BNE LD4C4                   ; D4AE
    TXA                         ; D4B0
    CLC                         ; D4B1
    ADC #$09                    ; D4B2
    TAY                         ; D4B4
    LDA StackGrid,Y             ; D4B5
    BEQ LD4C4                   ; D4B8
    LDA #$00                    ; D4BA
    STA StackGrid,Y             ; D4BC
    LDA #$01                    ; D4BF
    STA StackGrid,X             ; D4C1
LD4C4:
    INX                         ; D4C4
    TXA                         ; D4C5
    CMP #$48                    ; D4C6
    BNE LD4AB                   ; D4C8
    RTS                         ; D4CA
UpdateItemPaletteFlash:
; while item type 1 is active: every 16 frames ($096F) swaps palette entries $0415/$0457 and $0454/$0474; else sets them to $19, $21, $0A, $11
    LDA ActiveItem              ; D4CB
    CMP #$01                    ; D4CE
    BNE LD506                   ; D4D0
    DEC ItemFlashTimer          ; D4D2
    LDA ItemFlashTimer          ; D4D5
    BNE LD51A                   ; D4D8
    LDA #$10                    ; D4DA
    STA ItemFlashTimer          ; D4DC
    LDA PaletteBytes+21         ; D4DF
    STA EVTConvert              ; D4E2
    LDA PaletteBytes+87         ; D4E5
    STA PaletteBytes+21         ; D4E8
    LDA EVTConvert              ; D4EB
    STA PaletteBytes+87         ; D4EE
    LDA PaletteBytes+84         ; D4F1
    STA EVTConvert              ; D4F4
    LDA PaletteBytes+116        ; D4F7
    STA PaletteBytes+84         ; D4FA
    LDA EVTConvert              ; D4FD
    STA PaletteBytes+116        ; D500
    JMP LD51A                   ; D503
LD506:
    LDA #$19                    ; D506
    STA PaletteBytes+21         ; D508
    LDA #$0A                    ; D50B
    STA PaletteBytes+84         ; D50D
    LDA #$21                    ; D510
    STA PaletteBytes+87         ; D512
    LDA #$11                    ; D515
    STA PaletteBytes+116        ; D517
LD51A:
    RTS                         ; D51A
DrawPlayerSprites:
; the player sprite $0904 at $0905/$0906, and the sprites of $083C/$083D when set; called while ShowGameOver runs
    LDA #$05                    ; D51B
    STA Addr8000Bank            ; D51D
    JSR MapRom8000              ; D51F
    LDA PlayerSprite            ; D522
    LDX PlayerX                 ; D525
    LDY PlayerY                 ; D528
    JSR DrawSpriteAt            ; D52B
    LDA GrabberActive           ; D52E
    BEQ LD545                   ; D531
    LDA #$05                    ; D533
    STA Addr8000Bank            ; D535
    JSR MapRom8000              ; D537
    LDA GrabberSprite           ; D53A
    LDX GrabberX                ; D53D
    LDY #$1F                    ; D540
    JSR DrawSpriteAt            ; D542
LD545:
    LDA GrabberActive+1         ; D545
    BEQ LD55C                   ; D548
    LDA #$05                    ; D54A
    STA Addr8000Bank            ; D54C
    JSR MapRom8000              ; D54E
    LDA GrabberSprite+1         ; D551
    LDX GrabberX+1              ; D554
    LDY #$1F                    ; D557
    JSR DrawSpriteAt            ; D559
LD55C:
    RTS                         ; D55C
CheckThrownCrateHitsFallingCrate:
; thrown crate within 14 px of a falling crate on both axes: both removed, burst $0877 = $18 at the falling crate's place
    LDX #$00                    ; D55D
LD55F:
    LDA ThrownActive,X          ; D55F
    BEQ LD5BA                   ; D562
    LDY #$00                    ; D564
LD566:
    LDA CrateFalling,Y          ; D566
    BEQ LD5B4                   ; D569
    LDA ThrownX,X               ; D56B
    STA TempX                   ; D56E
    LDA CrateX,Y                ; D570
    STA TempY                   ; D573
    JSR AbsDifference           ; D575
    LDA AbsDiffResult           ; D578
    CMP #$0E                    ; D57B
    BCS LD5B4                   ; D57D
    LDA ThrownY,X               ; D57F
    STA TempX                   ; D582
    LDA CrateY,Y                ; D584
    STA TempY                   ; D587
    JSR AbsDifference           ; D589
    LDA AbsDiffResult           ; D58C
    CMP #$0E                    ; D58F
    BCS LD5B4                   ; D591
    LDA #$18                    ; D593
    STA BurstTimer              ; D595
    LDA #$00                    ; D598
    STA ThrownActive,X          ; D59A
    STA CrateFalling,Y          ; D59D
    LDA CrateY,Y                ; D5A0
    STA BurstY                  ; D5A3
    LDA CrateX,Y                ; D5A6
    STA BurstX                  ; D5A9
    LDA #$26                    ; D5AC
    STA CrateY,Y                ; D5AE
    JMP LD5C0                   ; D5B1
LD5B4:
    INY                         ; D5B4
    TYA                         ; D5B5
    CMP #$12                    ; D5B6
    BNE LD566                   ; D5B8
LD5BA:
    INX                         ; D5BA
    TXA                         ; D5BB
    CMP #$02                    ; D5BC
    BNE LD55F                   ; D5BE
LD5C0:
    RTS                         ; D5C0
DrawCrateBurst:
; while $0877 counts down: sprite from $D760 at $0875/$0876
    LDA BurstTimer              ; D5C1
    BEQ LD5E5                   ; D5C4
    DEC BurstTimer              ; D5C6
    LDA BurstTimer              ; D5C9
    AND #$18                    ; D5CC
    LSR A                       ; D5CE
    LSR A                       ; D5CF
    LSR A                       ; D5D0
    TAX                         ; D5D1
    LDA #$05                    ; D5D2
    STA Addr8000Bank            ; D5D4
    JSR MapRom8000              ; D5D6
    LDA LD760,X                 ; D5D9
    LDX BurstX                  ; D5DC
    LDY BurstY                  ; D5DF
    JSR DrawSpriteAt            ; D5E2
LD5E5:
    RTS                         ; D5E5
PushPlayerOutOfLeftCell:
; unless $0910: if the stack cell at player X-4, Y-21 is filled, player X + 2
    LDA PlayerAirborne          ; D5E6
    BNE LD609                   ; D5E9
    LDA PlayerX                 ; D5EB
    SEC                         ; D5EE
    SBC #$04                    ; D5EF
    STA TempX                   ; D5F1
    LDA PlayerY                 ; D5F3
    SEC                         ; D5F6
    SBC #$15                    ; D5F7
    STA TempY                   ; D5F9
    JSR GetCellAtPixel          ; D5FB
    LDA StackGrid,Y             ; D5FE
    BEQ LD609                   ; D601
    INC PlayerX                 ; D603
    INC PlayerX                 ; D606
LD609:
    RTS                         ; D609
PushPlayerOutOfRightCell:
; unless $0910: if the stack cell at player X+4, Y-21 is filled, player X - 2
    LDA PlayerAirborne          ; D60A
    BNE LD630                   ; D60D
    LDA PlayerX                 ; D60F
    CLC                         ; D612
    ADC #$04                    ; D613
    STA TempX                   ; D615
    LDA PlayerY                 ; D617
    SEC                         ; D61A
    SBC #$15                    ; D61B
    STA TempY                   ; D61D
    JSR GetCellAtPixel          ; D61F
    LDA StackGrid,Y             ; D622
    BEQ LD630                   ; D625
    LDA $5000                   ; D627
    DEC PlayerX                 ; D62A
    DEC PlayerX                 ; D62D
LD630:
    RTS                         ; D630
ShiftRight4:
; A = A >> 4 (high nibble)
    AND #$F0                    ; D631
    LSR A                       ; D633
    LSR A                       ; D634
    LSR A                       ; D635
    LSR A                       ; D636
    RTS                         ; D637
GetCellAtPixel:
; Y = cell index of pixel X $BB, Y $BC: column (X-16)/16 plus the row offset of (Y-24)/16 from $D70F
    LDA TempX                   ; D638
    SEC                         ; D63A
    SBC #$10                    ; D63B
    JSR ShiftRight4             ; D63D
    STA TempB6                  ; D640
    LDA TempY                   ; D642
    SEC                         ; D644
    SBC #$18                    ; D645
    JSR ShiftRight4             ; D647
    TAY                         ; D64A
    LDA LD70F,Y                 ; D64B
    CLC                         ; D64E
    ADC TempB6                  ; D64F
    TAY                         ; D651
    RTS                         ; D652
QueueBlockFrom0802:
; QueueScreenBlock with source $0804/$0805, destination $0802/$0803, size $0807 x $0806
    LDA BlockScreenOffset       ; D653
    STA $04                     ; D656
    LDA BlockScreenOffset+1     ; D658
    STA $05                     ; D65B
    LDA BlockPpuAddr            ; D65D
    STA $02                     ; D660
    LDA BlockPpuAddr+1          ; D662
    STA $03                     ; D665
    LDA BlockWidth              ; D667
    STA $06                     ; D66A
    LDA BlockHeight             ; D66C
    STA $07                     ; D66F
    JSR QueueScreenBlock        ; D671
    RTS                         ; D674
QueueBlockFrom0802Both:
; the same into both nametables (QueueScreenBlock and QueueScreenBlock_2)
    LDA BlockScreenOffset       ; D675
    STA $04                     ; D678
    LDA BlockScreenOffset+1     ; D67A
    STA $05                     ; D67D
    LDA BlockPpuAddr            ; D67F
    STA $02                     ; D682
    LDA BlockPpuAddr+1          ; D684
    STA $03                     ; D687
    LDA BlockWidth              ; D689
    STA $06                     ; D68C
    LDA BlockHeight             ; D68E
    STA $07                     ; D691
    JSR QueueScreenBlock        ; D693
    LDA BlockScreenOffset       ; D696
    STA $04                     ; D699
    LDA BlockScreenOffset+1     ; D69B
    STA $05                     ; D69E
    LDA BlockPpuAddr            ; D6A0
    STA $02                     ; D6A3
    LDA BlockPpuAddr+1          ; D6A5
    STA $03                     ; D6A8
    LDA BlockWidth              ; D6AA
    STA $06                     ; D6AD
    LDA BlockHeight             ; D6AF
    STA $07                     ; D6B2
    JSR QueueScreenBlock_2      ; D6B4
    RTS                         ; D6B7
AbsDifference:
; $0869 = |$BB - $BC|
    LDA TempX                   ; D6B8
    CMP TempY                   ; D6BA
    BCC LD6C7                   ; D6BC
    SEC                         ; D6BE
    SBC TempY                   ; D6BF
    STA AbsDiffResult           ; D6C1
    JMP LD6CF                   ; D6C4
LD6C7:
    LDA TempY                   ; D6C7
    SEC                         ; D6C9
    SBC TempX                   ; D6CA
    STA AbsDiffResult           ; D6CC
LD6CF:
    RTS                         ; D6CF
LD6D0:
; data region $31D6D0-$31D6D0 (table): bank 18E $D6D0: entry 0 ($48) of the 7-entry limit table read by CMP $D6D0,X at $C509 in UpdateStartSprites with X = 0-6, the start sprite number (LDX #$00 at $C4FF; INX / TXA / CMP #$07 / BNE at $C53B); entries 1-6 were read in recordings. Its own read flag is also the dummy read after the RTS at $D6CF
    .byte $48,$50,$58,$60,$68,$60,$88
LD6D7:
    .byte $98,$90,$88,$80,$78,$40,$40
LD6DE:
    .byte $50,$4D,$4A,$47,$44,$02,$02
LD6E5:
    .byte $0C,$0D,$0E,$0F,$10,$0B,$0A
; data region $31D6EC-$31D6F5 (unused): bank 18E $D6EC-$D6F5: entries 7-16 (sprite numbers $00-$09) of the start sprite table $D6E5, read only by UpdateStartSprites (LDA $D6E5,X at $C52E) for X = 0-6 (CMP #$07 / BNE at $C53D); no other operand reaches them
    .byte $00,$01,$02,$03,$04,$05,$06,$07,$08,$09
LD6F6:
    .byte $BB,$BA,$B9,$B8
LD6FA:
    .byte $1A,$19,$18
LD6FD:
    .byte $79,$78
LD6FF:
    .byte $D9,$D8
LD701:
; data region $31D701-$31D701 (unused): bank 18E $D701: entry 0 of the row target table $D701 (low digit), read by DrawNextTarget (LDA $D701,X at $C715) with X = LevelDigits if the tens digit is 0 and it is below 6, else 6; LevelDigits is set to 1 by InitGameVariables ($C3DD, before GameFrameLoop in RunGame) and to 0 only at $C6C9 together with INC of the tens digit, so X is never 0
    .byte $00,$05
; data region $31D703-$31D707 (table): bank 18E $D703-$D707: entries 2-6 of the row target table $D701, read by DrawNextTarget ($C715) for levels 2-5 and for level 6 and up (X = 6); levels rise when the rows cleared reach the target ($C672); not reached in recorded play
    .byte $00,$00,$00,$00,$09
LD708:
; data region $31D708-$31D708 (unused): bank 18E $D708: entry 0 of the row target table $D708 (high digit), read by DrawNextTarget (LDA $D708,X at $C738) with the same X, which is never 0 (see $31D701)
    .byte $00,$01
; data region $31D70A-$31D70E (table): bank 18E $D70A-$D70E: entries 2-6 of the row target table $D708, read by DrawNextTarget at $C738 for levels 2-6 and up (see $31D703)
    .byte $02,$03,$04,$07,$09
LD70F:
; data region $31D70F-$31D710 (table): bank 18E $D70F-$D710: rows 0 and 1 ($5A, $51) of the 11-entry row offset table $D70F (cell index of column 0 for the 16-pixel row (Y - $18) / 16; rows 2-10 are the nine rows of the 9 x 9 stack grid, rows 0-1 lie above it), read by GetCellAtPixel (LDA $D70F,Y at $D64B). Bounds: the player stands at PlayerY = ColumnTopY = $CF - $10 * n on a stack of n crates (ComputeStackHeights $CD32; n goes up to 9, a falling crate still enters the grid when it stops at Y >= $40, $D031) and climbs one crate per jump (B: speed -3, gravity $38/256 per frame, $CCC0-$CD11). StartPickUpOrThrow calls GetCellAtPixel with TempY = PlayerY - $35 when A is pressed empty-handed ($C9F3 facing left, $CA4F facing right): row 1 on 7 crates (PlayerY $5F, TempY $2A) and row 0 on 8 (PlayerY $4F, TempY $1A); with PlayerY - $25 when carrying ($CAB0/$CADE): row 1 on 8, row 0 on 9; PushPlayerOutOfLeftCell/RightCell ($D5FB/$D61F, PlayerY - $15) and a thrown crate landing on a 9-crate column ($D159, ThrownY - $11) give row 1. The landing code at $D03C only uses rows 2-10 (CMP #$40 at $D031). Not reached in recorded play; run in the emulator from a save state whose grid was preset to a staircase (columns 0-7 holding 8 down to 1 crates): after climbing it with Left + B, A on 7 crates read $D710 from the call at $C9F3, and A facing right on 8 crates read $D70F from the call at $CA4F
    .byte $5A,$51,$48,$3F,$36,$2D,$24,$1B,$12,$09,$00
LD71A:
    .byte $1D,$28,$12,$0A
LD71E:
    .byte $18,$28,$38,$49,$58,$68,$78,$88,$98,$18,$28,$38,$49,$58,$68,$78
    .byte $88,$98
LD730:
; data region $31D730-$31D731 (table): bank 18E $D730-$D731: the two blink blocks of FlashAndClearBottomRow (LDA $D730,Y at $C8F8, Y = RowFlashTimer bit 4), which runs when the bottom row is full twice ($C83E-$C850: row clear, score + 5, HappyTimer $FF); not reached in recorded play
    .byte $0A,$0E
LD732:
    .byte $36,$39,$21,$2B
LD736:
    .byte $37,$3A,$20,$2A
; data region $31D73A-$31D73D (unused): bank 18E $D73A-$D73D: entries 4-7 ($35, $38, $22, $2C, sprite numbers like entries 0-3) of the airborne player sprite table $D736, read only at $CB8D with X = PlayerFacing * 2 + CarryingCrate; PlayerFacing is 0 or 1 ($C473, $C483) and CarryingCrate 0 or 1 ($CB28, $CB6E), so X is 0-3
    .byte $35,$38,$22,$2C
LD73E:
    .byte $30,$3E,$2F,$3D,$2E,$3C,$2D,$3B
LD746:
    .byte $19,$26,$1A,$27,$1B,$28,$1C,$29
LD74E:
    .byte $32,$3F,$17,$25
LD752:
    .byte $FE,$02
LD754:
    .byte $33,$34,$24,$23
LD758:
    .byte $2C,$24,$38,$33
LD75C:
; data region $31D75C-$31D75F (table): bank 18E $D75C-$D75F: the animation sprites of item type 3, read by DrawItem (LDA $D75C,X at $D1D4, X = TimerFrames >> 4, TimerFrames counting down from $3C) when ItemType is 3, which UpdateItemAppear sets at $D1A0/$D1B0 for 11 of the 16 random values; not reached in recorded play
    .byte $44,$45,$46,$47
LD760:
    .byte $42,$41,$40
LD763:
; data region $31D763-$31D764 (table): bank 18E $D763-$D764: entry 0 ($D76F) of the portrait source low-byte pointer table, read by UpdatePortrait (LDA $D763,X / $D764,X at $D2E2/$D2E7, X = PortraitMood) for mood 0, which SelectPortraitMood sets when grid row 3 is empty after HappyTimer ($D38C); the portrait is redrawn whenever the mood differs from the one shown, e.g. mood 4 (row clear, $C87E) back to 0; not reached in recorded play
    .addr LD76F                 ; D763
    .addr LD775                 ; D765
; data region $31D767-$31D76A (table): bank 18E $D767-$D76A: entry 4 ($D77B) of the low-byte pointer table $D763 and entry 0 ($D772) of the high-byte pointer table $D769 (LDA $D769,X / $D76A,X at $D2EC/$D2F1), read by UpdatePortrait for moods 4 (HappyTimer after a row clear, $D377) and 0 (see $31D763)
    .addr LD77B                 ; D767
LD769:
    .addr LD772                 ; D769
    .addr LD778                 ; D76B
; data region $31D76D-$31D76E (table): bank 18E $D76D-$D76E: entry 4 ($D77E) of the high-byte pointer table $D769, read by UpdatePortrait at $D2EC/$D2F1 for mood 4 (see $31D767)
    .addr LD77E                 ; D76D
LD76F:
    .byte $58,$98,$D8
LD772:
; data region $31D772-$31D774 (table): bank 18E $D772-$D774: the three source high bytes of portrait mood 0 (pointed to by $D769 entry 0), read by UpdatePortrait (LDA ($02),Y at $D302, Y = PortraitStep 2-0) when mood 0 is redrawn (see $31D763)
    .byte $00,$00,$00
LD775:
    .byte $42,$82,$C2
LD778:
    .byte $04,$04,$04
LD77B:
; data region $31D77B-$31D782 (table): bank 18E $D77B-$D782: the three source low and three high bytes of portrait mood 4 (pointed to by $D763/$D769 entry 4, LDA ($06),Y / ($02),Y at $D2FD/$D302) and entries 0-1 of the portrait animation table $D781 (LDA $D781,X at $D349, X = (TimerFrames bit 3) + (PortraitShown AND 2), 0-1 for mood 4); mood 4 follows every row clear ($C87E); not reached in recorded play
    .byte $42,$82,$C2
LD77E:
    .byte $05,$05,$05
LD781:
    .byte $C2,$CA,$C2,$CA
LD785:
; data region $31D785-$31D786 (table): bank 18E $D785-$D786: entries 0-1 of the portrait animation table $D785 (LDA $D785,X at $D34F), read while mood 4 is shown (see $31D77B)
    .byte $05,$05,$04,$04
LD789:
    .byte $1D,$1E,$1F
LD78C:
; data region $31D78C-$31D801 (unused): title screen tables $D78C-$D801 (block tables $D78C, $D7A5, $D7BE, $D7D7, $D7F0 of 25 entries each), read only by DrawTitleStepBlock ($C272: LDA $D78C,X ... $D809,X after CMP $D822,X) and the title blink routine $C2AD (LDA $D83B,X / $D852,X), which are called only from the uncalled title routine $C16C (JSR at $C1AF and $C1BB; docs/unused.md)
    .byte $2C,$31,$16,$1A,$1E,$28,$04,$00,$00,$40,$80,$C0,$04,$06,$08,$0A
    .byte $0C,$8F,$4F,$11,$0F,$18,$16,$14,$13
LD7A5:
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$05,$05,$05,$05,$05,$05,$05,$05
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05
LD7BE:
    .byte $08,$0D,$F2,$F6,$FA,$6C,$48,$44,$04,$44,$84,$C4,$A8,$AA,$AC,$AE
    .byte $31,$D4,$94,$56,$54,$52,$50,$4E,$4D
LD7D7:
    .byte $01,$01,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$00,$00,$00,$00,$00,$00,$00,$00
LD7F0:
    .byte $05,$05,$04,$04,$02,$04,$04,$04,$04,$04,$04,$04,$02,$02,$02,$02
    .byte $03,$04,$04,$02
; data region $31D804-$31D868 (unused): title screen tables $D804-$D868 (the rest of $D7F0, $D809, the step table $D822 and the blink tables $D83B/$D852), read only by DrawTitleStepBlock ($C272: LDA $D78C,X ... $D809,X after CMP $D822,X) and the title blink routine $C2AD (LDA $D83B,X / $D852,X), which are called only from the uncalled title routine $C16C (JSR at $C1AF and $C1BB; docs/unused.md)
    .byte $02,$02,$02,$02,$01
LD809:
    .byte $06,$06,$07,$07,$07,$04,$06,$06,$02,$02,$02,$02,$03,$03,$03,$03
    .byte $03,$02,$02,$02,$02,$02,$02,$02,$02
LD822:
    .byte $40,$41,$42,$43,$44,$90,$91,$92,$A0,$A1,$A2,$A3,$A4,$A5,$A6,$A7
    .byte $A8,$A9,$AA,$AB,$AC,$AD,$AE,$AF,$B0
LD83B:
    .byte $32,$31,$2D,$32,$3D,$4B,$5B,$68,$75,$82,$8F,$9A,$A5,$AF,$B4,$B4
    .byte $B1,$A6,$96,$89,$7B,$71,$65
LD852:
    .byte $4F,$5D,$6D,$74,$78,$78,$78,$73,$6D,$64,$5B,$53,$49,$3D,$30,$22
    .byte $17,$18,$19,$19,$19,$22,$26
LD869:
    .byte $02,$04,$06,$08,$0A,$0C,$0E,$10,$12,$C2,$C4,$C6,$C8,$CA,$CC,$CE
    .byte $D0,$D2,$82,$84,$86,$88,$8A,$8C,$8E,$90,$92,$42,$44,$46,$48,$4A
    .byte $4C,$4E,$50,$52,$02,$04,$06,$08,$0A,$0C,$0E,$10,$12,$C2,$C4,$C6
    .byte $C8,$CA,$CC,$CE,$D0,$D2,$82,$84,$86,$88,$8A,$8C,$8E,$90,$92,$42
    .byte $44,$46,$48,$4A,$4C,$4E,$50,$52,$02,$04
; data region $31D8B3-$31D8B9 (table): bank 18E $D8B3-$D8B9: entries $4A-$50 of the cell PPU address low-byte table $D869 (81 cells, 9 per row), the top row columns 2-8, read by EraseStackCell/DrawStackCell (LDA $D869,X at $C7BB/$C7C7/$C7E6) from UpdateStackCellGraphics' loop over cells 0-$50 ($C797, CMP #$51) when such a cell is filled: a crate stopping at Y $40-$47 fills row 2 of $D70F, cells $48-$50 ($D045); cells $48/$49 were drawn in the recordings
    .byte $06,$08,$0A,$0C,$0E,$10,$12
LD8BA:
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01
; data region $31D904-$31D90A (table): bank 18E $D904-$D90A: entries $4A-$50 of the cell PPU address high-byte table $D8BA, read by EraseStackCell/DrawStackCell (LDA $D8BA,X at $C7C1/$C7CD/$C7EC) for the top row columns 2-8 (see $31D8B3)
    .byte $01,$01,$01,$01,$01,$01,$01,$00,$00,$FA,$FF,$F4,$FF,$EE,$FF,$E7
    .byte $FF,$E1,$FF,$DB,$FF,$D5,$FF,$CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6
    .byte $FF,$B0,$FF,$AA,$FF,$A4,$FF,$9F,$FF,$99,$FF,$93,$FF,$8D,$FF,$88
    .byte $FF,$82,$FF,$7D,$FF,$78,$FF,$72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E
    .byte $FF,$59,$FF,$55,$FF,$50,$FF,$4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B
    .byte $FF,$37,$FF,$33,$FF,$2F,$FF,$2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F
    .byte $FF,$1C,$FF,$19,$FF,$16,$FF,$14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C
    .byte $FF,$0A,$FF,$08,$FF,$07,$FF,$05,$FF,$04,$FF,$03,$FF,$02,$FF,$02
    .byte $FF,$01,$FF,$01,$FF,$01,$FF,$00,$FF,$01,$FF,$01,$FF,$01,$FF,$02
    .byte $FF,$02,$FF,$03,$FF,$04,$FF,$05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C
    .byte $FF,$0D,$FF,$0F,$FF,$12,$FF,$14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F
    .byte $FF,$22,$FF,$25,$FF,$28,$FF,$2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B
    .byte $FF,$3F,$FF,$43,$FF,$47,$FF,$4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E
    .byte $FF,$63,$FF,$68,$FF,$6D,$FF,$72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88
    .byte $FF,$8D,$FF,$93,$FF,$99,$FF,$9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6
    .byte $FF,$BC,$FF,$C2,$FF,$C8,$FF,$CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7
    .byte $FF,$EE,$FF,$F4,$FF,$FA,$FF,$00,$00,$06,$00,$0C,$00,$12,$00,$19
    .byte $00,$1F,$00,$25,$00,$2B,$00,$31,$00,$38,$00,$3E,$00,$44,$00,$4A
    .byte $00,$50,$00,$56,$00,$5C,$00,$61,$00,$67,$00,$6D,$00,$73,$00,$78
    .byte $00,$7E,$00,$83,$00,$88,$00,$8E,$00,$93,$00,$98,$00,$9D,$00,$A2
    .byte $00,$A7,$00,$AB,$00,$B0,$00,$B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5
    .byte $00,$C9,$00,$CD,$00,$D1,$00,$D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1
    .byte $00,$E4,$00,$E7,$00,$EA,$00,$EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4
    .byte $00,$F6,$00,$F8,$00,$F9,$00,$FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE
    .byte $00,$FF,$00,$FF,$00,$FF,$00
; data region $31DA8B-$31DA8C (unused): bank 18E $DA8B-$DA8C: a word ($00, $01) inside the unreferenced 1 KB block $D90B-$DD0A, which equals Pool Pro's ball direction velocity tables at bank 10F $E001-$E400 (read there by LDA $E001,Y / $E002,Y / $E201,Y / $E202,Y at $B68F-$B6A1 with Y = direction * 2) except for this word (Pool Pro $FF, $00 at $E181) and the one at $DB0B; no instruction in Drop and Stock has an operand in $D90B-$DD0A and no recording reads it
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
; data region $31DB0B-$31DB0C (unused): bank 18E $DB0B-$DB0C: the other differing word ($00, $01; Pool Pro $FF, $00 at $E201, entry 0 of its X velocity table) of the unreferenced copy of Pool Pro's velocity tables at $D90B-$DD0A (see $31DA8B)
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
; data region $31DD0B-$31DE0B (unused): bank 18E $DD0B-$DE0B: an arctangent table of 256 bytes plus one byte $20, the same 257 bytes as Earth'sstarfighter's table at $8E28 (bank 040, read there by its aiming routine with LDA $8E28,Y); no instruction in Drop and Stock has an operand in $DD0B-$DE0B (the one word match, at $C50D, is BCC/CMP code) and no recording reads it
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
; data region $31DE0C-$31DE4B (unused): 64-byte library table after the arctangent table (two runs of 32 bytes stepping by 8), the same bytes as Road Race $D251, Paddle Ball $DF87 and Go Bang $D6CD; the only matching words are byte pairs in the data banks 18A-18D, no operand or pointer in the code reaches it
    .byte $BC,$B4,$AC,$A4,$9C,$94,$8C,$84,$7C,$74,$6C,$64,$5C,$54,$4C,$44
    .byte $3C,$04,$2C,$24,$1C,$14,$0C,$04,$FC,$F4,$EC,$E4,$DC,$D4,$CC,$C4
    .byte $44,$4C,$54,$5C,$64,$6C,$74,$7C,$84,$8C,$94,$9C,$A4,$AC,$B4,$BC
    .byte $C4,$CC,$D4,$DC,$E4,$EC,$F4,$FC,$04,$0C,$14,$1C,$24,$2C,$34,$3C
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
    .byte $00,$00,$00,$00
