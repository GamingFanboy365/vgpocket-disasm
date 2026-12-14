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
    .addr LC11F                 ; C11D
LC11F:
    .byte $01,$12
    .addr $8001                 ; C121
    .byte $00,$90,$01,$90
StartGame:
; clears $0800-$08FE, $0900-$09FE and $0A00-$0AFE, runs RunGame, and starts over; called from MainLoop
    LDA #$FE                    ; C127
    STA $05CD                   ; C129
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
    STA $0900,X                 ; C14F
    INX                         ; C152
    TXA                         ; C153
    CMP #$FF                    ; C154
    BNE LC14D                   ; C156
    LDX #$00                    ; C158
LC15A:
    LDA #$00                    ; C15A
    STA $0A00,X                 ; C15C
    INX                         ; C15F
    TXA                         ; C160
    CMP #$FF                    ; C161
    BNE LC15A                   ; C163
    JSR RunGame                 ; C165
    JMP StartGame               ; C168
    .byte $60,$A9,$01,$8D,$CD,$05,$A9,$FF,$8D,$74,$08,$A9,$00,$8D,$6E,$08
    LDA #$00                    ; C17B
    STA $58                     ; C17D
    LDA #$00                    ; C17F
    STA $59                     ; C181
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
    STA $B3                     ; C199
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
    LDA $0874                   ; C1BE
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
    STA $05CD                   ; C1D6
    JSR ScreenOff               ; C1D9
    RTS                         ; C1DC
StepTitleTimer:
; title counter $086E + 1 until $FF; at 16, $41, $60 and $90 sets or clears the title sprite flags $086A-$086C
    LDA $086E                   ; C1DD
    CMP #$FF                    ; C1E0
    BEQ LC224                   ; C1E2
    INC $086E                   ; C1E4
    LDA $086E                   ; C1E7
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
    STA $086A                   ; C1FF
    JMP LC224                   ; C202
LC205:
    LDA #$00                    ; C205
    STA $086C                   ; C207
    JMP LC224                   ; C20A
LC20D:
    LDA #$01                    ; C20D
    STA $086A                   ; C20F
    LDA #$FF                    ; C212
    STA $086B                   ; C214
    JMP LC224                   ; C217
LC21A:
    LDA #$01                    ; C21A
LC21C:
    STA $086C                   ; C21C
    LDA #$00                    ; C21F
    STA $086D                   ; C221
LC224:
    RTS                         ; C224
DrawTitleSprites:
; while $086A: sprite $4D at X $086B, Y $58, moving left to X $50; the same for the flag $086C
    LDA $086A                   ; C225
    BEQ LC24B                   ; C228
    LDA #$05                    ; C22A
    STA Addr8000Bank            ; C22C
    JSR MapRom8000              ; C22E
    LDA #$4D                    ; C231
    LDX $086B                   ; C233
    LDY #$58                    ; C236
    JSR DrawSpriteAt            ; C238
    LDA $086B                   ; C23B
    CMP #$50                    ; C23E
    BCC LC24B                   ; C240
    DEC $086B                   ; C242
    DEC $086B                   ; C245
    DEC $086B                   ; C248
LC24B:
    LDA $086C                   ; C24B
    BEQ LC271                   ; C24E
    LDA #$05                    ; C250
    STA Addr8000Bank            ; C252
    JSR MapRom8000              ; C254
    LDA #$4E                    ; C257
    LDX $086D                   ; C259
    LDY #$28                    ; C25C
    JSR DrawSpriteAt            ; C25E
    LDA $086D                   ; C261
    CMP #$80                    ; C264
    BCS LC271                   ; C266
    INC $086D                   ; C268
    INC $086D                   ; C26B
    INC $086D                   ; C26E
LC271:
    RTS                         ; C271
DrawTitleStepBlock:
; when $086E equals an entry of the table $D822, queues that entry's screen block (tables $D78C-$D809, QueueBlockFrom0802)
    LDX #$00                    ; C272
LC274:
    LDA $086E                   ; C274
    CMP LD822,X                 ; C277
    BNE LC2A6                   ; C27A
    LDA LD78C,X                 ; C27C
    STA $0804                   ; C27F
    LDA LD7A5,X                 ; C282
    STA $0805                   ; C285
    LDA LD7BE,X                 ; C288
    STA $0802                   ; C28B
    LDA LD7D7,X                 ; C28E
    STA $0803                   ; C291
    LDA LD7F0,X                 ; C294
    STA $0807                   ; C297
    LDA LD809,X                 ; C29A
    STA $0806                   ; C29D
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
    LDA $086E                   ; C2AD
    CMP #$D0                    ; C2B0
    BCC LC2F6                   ; C2B2
    INC $0874                   ; C2B4
    LDA $0874                   ; C2B7
    AND #$3F                    ; C2BA
    CMP #$16                    ; C2BC
    BCS LC2DF                   ; C2BE
    TAX                         ; C2C0
    LDA LD83B,X                 ; C2C1
    STA $0871                   ; C2C4
    LDA LD852,X                 ; C2C7
    STA $0872                   ; C2CA
    LDA #$05                    ; C2CD
    STA Addr8000Bank            ; C2CF
    JSR MapRom8000              ; C2D1
    LDA #$4F                    ; C2D4
    LDX $0871                   ; C2D6
    LDY $0872                   ; C2D9
    JSR DrawSpriteAt            ; C2DC
LC2DF:
    LDA $0874                   ; C2DF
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
    STA $05CD                   ; C2F9
    LDA #$10                    ; C2FC
    STA $096F                   ; C2FE
    LDA #$02                    ; C301
    STA $0971                   ; C303
    JSR InitGameVariables       ; C306
    LDA #$00                    ; C309
    STA $58                     ; C30B
    LDA #$00                    ; C30D
    STA $59                     ; C30F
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
    STA $B3                     ; C327
    JSR SetSpriteChrBanks       ; C329
    LDA #$9E                    ; C32C
    STA $04                     ; C32E
    LDA #$9C                    ; C330
    STA $05                     ; C332
    JSR LoadPaletteBlocks       ; C334
    JSR ScreenOn                ; C337
GameFrameLoop:
; one frame per pass: JmpClrACTFun, RandomNext, the game's update routines, EndFrame; ShowGameOver once $096E = 1
    JSR JmpClrACTFun            ; C33A
    JSR RandomNext              ; C33D
    JSR UpdateStartSprites      ; C340
    LDA $081E                   ; C343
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
    LDA $096E                   ; C38A
    CMP #$01                    ; C38D
    BEQ LC3A1                   ; C38F
    LDA $0820                   ; C391
    CLC                         ; C394
    ADC $0821                   ; C395
    CLC                         ; C398
    ADC $0822                   ; C399
    BEQ LC3A1                   ; C39C
    JMP GameFrameLoop           ; C39E
LC3A1:
    JSR ShowGameOver            ; C3A1
    JSR ScreenOff               ; C3A4
    RTS                         ; C3A7
InitGameVariables:
; $0862 = 9, start timer $081E = $A0, the seven sprites at $0809-$081D reset, speeds and counters
    LDA #$09                    ; C3A8
    STA $0862                   ; C3AA
    LDA #$48                    ; C3AD
    STA $0857                   ; C3AF
    LDA #$A0                    ; C3B2
    STA $081E                   ; C3B4
    LDX #$00                    ; C3B7
LC3B9:
    LDA #$00                    ; C3B9
    STA $0809,X                 ; C3BB
    LDA #$FF                    ; C3BE
    STA EVTAction,X             ; C3C0
    LDA #$68                    ; C3C3
    STA $0817,X                 ; C3C5
    INX                         ; C3C8
    TXA                         ; C3C9
    CMP #$07                    ; C3CA
    BNE LC3B9                   ; C3CC
    LDA #$00                    ; C3CE
    STA $0816                   ; C3D0
    STA $0824                   ; C3D3
    LDA #$00                    ; C3D6
    STA $082A                   ; C3D8
    LDA #$01                    ; C3DB
    STA $0826                   ; C3DD
    STA $0915                   ; C3E0
    LDA #$36                    ; C3E3
    STA $0916                   ; C3E5
    LDA #$20                    ; C3E8
    STA $0833                   ; C3EA
    LDA #$10                    ; C3ED
    STA $0832                   ; C3EF
    LDA #$00                    ; C3F2
    STA $0831                   ; C3F4
    LDA #$98                    ; C3F7
    STA $0905                   ; C3F9
    LDA #$CF                    ; C3FC
    STA $0906                   ; C3FE
    LDA #$17                    ; C401
    STA $0904                   ; C403
    LDA #$90                    ; C406
    STA $0834                   ; C408
    STA $0835                   ; C40B
    LDA #$01                    ; C40E
    STA $0838                   ; C410
    LDA #$50                    ; C413
    STA $083A                   ; C415
    LDA #$01                    ; C418
    STA $083C                   ; C41A
    LDX #$00                    ; C41D
LC41F:
    LDA #$26                    ; C41F
    STA $0929,X                 ; C421
    LDA LD71E,X                 ; C424
    STA $0917,X                 ; C427
    INX                         ; C42A
    TXA                         ; C42B
    CMP #$12                    ; C42C
    BNE LC41F                   ; C42E
    LDA #$02                    ; C430
    STA $0829                   ; C432
    LDA #$01                    ; C435
    STA $0A03                   ; C437
    LDA #$02                    ; C43A
    STA $0822                   ; C43C
    LDA #$00                    ; C43F
    STA $0821                   ; C441
    LDA #$01                    ; C444
    STA $0820                   ; C446
    RTS                         ; C449
ReadPlayerPad:
; clears the move flags $0900-$0903; unless $0968+$0969+$096E: Right sets $0901 and facing $0966 = 1, Left $0900 and facing 0
    LDA #$00                    ; C44A
    STA $0900                   ; C44C
    STA $0901                   ; C44F
    STA $0902                   ; C452
    STA $0903                   ; C455
    LDA $0968                   ; C458
    CLC                         ; C45B
    ADC $0969                   ; C45C
    CLC                         ; C45F
    ADC $096E                   ; C460
    BNE LC4C4                   ; C463
    JSR JmpBiosKeyFun           ; C465
    LDA PadHeld                 ; C468
    AND #$01                    ; C46A
    BEQ LC476                   ; C46C
    LDA #$01                    ; C46E
    STA $0901                   ; C470
    STA $0966                   ; C473
LC476:
    LDA PadHeld                 ; C476
    AND #$02                    ; C478
    BEQ LC486                   ; C47A
    LDA #$01                    ; C47C
    STA $0900                   ; C47E
    LDA #$00                    ; C481
    STA $0966                   ; C483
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
    STA $0902                   ; C49A
LC49D:
    LDA PadPressed              ; C49D
    AND #$40                    ; C49F
    BEQ LC4AD                   ; C4A1
    LDA $0910                   ; C4A3
    BNE LC4AD                   ; C4A6
    LDA #$01                    ; C4A8
    STA $0903                   ; C4AA
LC4AD:
    LDA $081E                   ; C4AD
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
    INC $096E                   ; C4EB
    LDA $096E                   ; C4EE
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
    LDA $0809,X                 ; C501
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
    STA $B5                     ; C51B
    LDA $0817,X                 ; C51D
    STA $BB                     ; C520
    LDA EVTAction,X             ; C522
    STA $BC                     ; C525
    LDA #$05                    ; C527
    STA Addr8000Bank            ; C529
    JSR MapRom8000              ; C52B
    LDA LD6E5,X                 ; C52E
    LDX $BC                     ; C531
    LDY $BB                     ; C533
    JSR DrawSpriteAt            ; C535
    LDA $B5                     ; C538
    TAX                         ; C53A
LC53B:
    INX                         ; C53B
    TXA                         ; C53C
    CMP #$07                    ; C53D
    BNE LC501                   ; C53F
    LDA $080F                   ; C541
    BEQ LC559                   ; C544
    LDA $0816                   ; C546
    CMP #$58                    ; C549
    BCS LC559                   ; C54B
    INC $0816                   ; C54D
    INC $0816                   ; C550
    INC $0816                   ; C553
    INC $0816                   ; C556
LC559:
    RTS                         ; C559
StepStartTimer:
; $081E - 1 while not 0; turns the seven start sprites on and off at the times in $D6D7/$D6DE
    LDA $081E                   ; C55A
    BEQ LC580                   ; C55D
    DEC $081E                   ; C55F
    LDX #$00                    ; C562
LC564:
    LDA $081E                   ; C564
    CMP LD6D7,X                 ; C567
    BNE LC572                   ; C56A
    INC $0809,X                 ; C56C
    JMP LC57A                   ; C56F
LC572:
    CMP LD6DE,X                 ; C572
    BNE LC57A                   ; C575
    DEC $0809,X                 ; C577
LC57A:
    INX                         ; C57A
    TXA                         ; C57B
    CMP #$07                    ; C57C
    BNE LC564                   ; C57E
LC580:
    RTS                         ; C580
DrawScore:
; when $0823 & $0F = 2: carries the score digits $082A-$082D at 10, then queues the four digits (positions $D6F6)
    LDA $0823                   ; C581
    AND #$0F                    ; C584
    CMP #$02                    ; C586
    BNE LC5DE                   ; C588
    LDA $082A                   ; C58A
    CMP #$0A                    ; C58D
    BCC LC599                   ; C58F
    LDA #$00                    ; C591
    STA $082A                   ; C593
    INC $082B                   ; C596
LC599:
    LDA $082B                   ; C599
    CMP #$0A                    ; C59C
    BCC LC5A8                   ; C59E
    LDA #$00                    ; C5A0
    STA $082B                   ; C5A2
    INC $082C                   ; C5A5
LC5A8:
    LDA $082C                   ; C5A8
    CMP #$0A                    ; C5AB
    BCC LC5B7                   ; C5AD
    LDA #$00                    ; C5AF
    STA $082C                   ; C5B1
    INC $082D                   ; C5B4
LC5B7:
    LDX #$00                    ; C5B7
LC5B9:
    LDA $082A,X                 ; C5B9
    STA $0804                   ; C5BC
    LDA #$04                    ; C5BF
    STA $0805                   ; C5C1
    LDA LD6F6,X                 ; C5C4
    STA $0802                   ; C5C7
    LDA #$01                    ; C5CA
    STA $0803                   ; C5CC
    STA $0807                   ; C5CF
    STA $0806                   ; C5D2
    JSR QueueBlockFrom0802      ; C5D5
    INX                         ; C5D8
    TXA                         ; C5D9
    CMP #$04                    ; C5DA
    BNE LC5B9                   ; C5DC
LC5DE:
    RTS                         ; C5DE
CountDownTimerDigits:
; every 60 frames ($0823): the two-digit counter $0820/$0821 - 1, $0852 and $0867 + 1
    DEC $0823                   ; C5DF
    LDA $0823                   ; C5E2
    BNE LC650                   ; C5E5
    LDA #$3C                    ; C5E7
    STA $0823                   ; C5E9
    DEC $0820                   ; C5EC
    INC $0852                   ; C5EF
    INC $0867                   ; C5F2
    LDA $0820                   ; C5F5
    CMP #$0A                    ; C5F8
    BCC LC604                   ; C5FA
    LDA #$09                    ; C5FC
    STA $0820                   ; C5FE
    DEC $0821                   ; C601
LC604:
    LDA $0821                   ; C604
    CMP #$0A                    ; C607
    BCC LC613                   ; C609
    LDA #$09                    ; C60B
    STA $0821                   ; C60D
    DEC $0822                   ; C610
LC613:
    LDA $0822                   ; C613
    CMP #$02                    ; C616
    BCC LC627                   ; C618
    LDA #$02                    ; C61A
    STA $0822                   ; C61C
    LDA #$00                    ; C61F
    STA $0820                   ; C621
    STA $0821                   ; C624
LC627:
    LDX #$00                    ; C627
LC629:
    LDA $0820,X                 ; C629
    STA $0804                   ; C62C
    LDA #$04                    ; C62F
    STA $0805                   ; C631
    LDA LD6FA,X                 ; C634
    STA $0802                   ; C637
    LDA #$02                    ; C63A
    STA $0803                   ; C63C
    LDA #$01                    ; C63F
    STA $0807                   ; C641
    STA $0806                   ; C644
    JSR QueueBlockFrom0802      ; C647
    INX                         ; C64A
    TXA                         ; C64B
    CMP #$03                    ; C64C
    BNE LC629                   ; C64E
LC650:
    RTS                         ; C650
UpdateLevelProgress:
; every 8 frames: when the count $0824/$0825 reaches the target $0828/$0829, clears it, level $0826 + 1, $083A + 16; queues the count's two digits (positions $D6FD)
    LDA $0823                   ; C651
    AND #$07                    ; C654
    CMP #$01                    ; C656
    BNE LC6B6                   ; C658
    LDA $0824                   ; C65A
    CMP $0828                   ; C65D
    BNE LC67E                   ; C660
    LDA $0825                   ; C662
    CMP $0829                   ; C665
    BNE LC67E                   ; C668
    LDA #$00                    ; C66A
    STA $0824                   ; C66C
    STA $0825                   ; C66F
    INC $0826                   ; C672
    LDA $083A                   ; C675
    CLC                         ; C678
    ADC #$10                    ; C679
    STA $083A                   ; C67B
LC67E:
    LDA $0824                   ; C67E
    CMP #$0A                    ; C681
    BCC LC68D                   ; C683
    LDA #$00                    ; C685
    STA $0824                   ; C687
    INC $0825                   ; C68A
LC68D:
    LDX #$00                    ; C68D
LC68F:
    LDA $0824,X                 ; C68F
    STA $0804                   ; C692
    LDA #$04                    ; C695
    STA $0805                   ; C697
    LDA LD6FD,X                 ; C69A
    STA $0802                   ; C69D
    LDA #$02                    ; C6A0
    STA $0803                   ; C6A2
    LDA #$01                    ; C6A5
    STA $0807                   ; C6A7
    STA $0806                   ; C6AA
    JSR QueueBlockFrom0802      ; C6AD
    INX                         ; C6B0
    TXA                         ; C6B1
    CMP #$02                    ; C6B2
    BNE LC68F                   ; C6B4
LC6B6:
    RTS                         ; C6B6
DrawLevelNumber:
; every 8 frames: carries $0826 at 10 into $0827 and queues the two level digits (positions $D6FF)
    LDA $0823                   ; C6B7
    AND #$07                    ; C6BA
    CMP #$01                    ; C6BC
    BNE LC6F8                   ; C6BE
    LDA $0826                   ; C6C0
    CMP #$0A                    ; C6C3
    BCC LC6CF                   ; C6C5
    LDA #$00                    ; C6C7
    STA $0826                   ; C6C9
    INC $0827                   ; C6CC
LC6CF:
    LDX #$00                    ; C6CF
LC6D1:
    LDA $0826,X                 ; C6D1
    STA $0804                   ; C6D4
    LDA #$04                    ; C6D7
    STA $0805                   ; C6D9
    LDA LD6FF,X                 ; C6DC
    STA $0802                   ; C6DF
    LDA #$02                    ; C6E2
    STA $0803                   ; C6E4
    LDA #$01                    ; C6E7
    STA $0807                   ; C6E9
    STA $0806                   ; C6EC
    JSR QueueBlockFrom0802      ; C6EF
    INX                         ; C6F2
    TXA                         ; C6F3
    CMP #$02                    ; C6F4
    BNE LC6D1                   ; C6F6
LC6F8:
    RTS                         ; C6F8
DrawNextTarget:
; every 8 frames: target $0828/$0829 from tables $D701/$D708 by the level (at most 6), queued at $0339/$0338
    LDA $0823                   ; C6F9
    AND #$07                    ; C6FC
    CMP #$01                    ; C6FE
    BNE LC75B                   ; C700
    LDA $0827                   ; C702
    BNE LC712                   ; C705
    LDA $0826                   ; C707
    CMP #$06                    ; C70A
    BCS LC712                   ; C70C
    TAX                         ; C70E
    JMP LC715                   ; C70F
LC712:
    LDA #$06                    ; C712
    TAX                         ; C714
LC715:
    LDA LD701,X                 ; C715
    STA $0828                   ; C718
    STA $0804                   ; C71B
    LDA #$04                    ; C71E
    STA $0805                   ; C720
    LDA #$39                    ; C723
    STA $0802                   ; C725
    LDA #$03                    ; C728
    STA $0803                   ; C72A
    LDA #$01                    ; C72D
    STA $0807                   ; C72F
    STA $0806                   ; C732
    JSR QueueBlockFrom0802      ; C735
    LDA LD708,X                 ; C738
    STA $0829                   ; C73B
    STA $0804                   ; C73E
    LDA #$04                    ; C741
    STA $0805                   ; C743
    LDA #$38                    ; C746
    STA $0802                   ; C748
    LDA #$03                    ; C74B
    STA $0803                   ; C74D
    LDA #$01                    ; C750
    STA $0807                   ; C752
    STA $0806                   ; C755
    JSR QueueBlockFrom0802      ; C758
LC75B:
    RTS                         ; C75B
StartRandomDrop:
; while $0862 > 0: marks a random free entry of $0A00-$0A07 and decrements $0862
    LDA $0862                   ; C75C
    BEQ LC796                   ; C75F
    JSR RandomNext              ; C761
    LDA RandomSeed              ; C764
    AND #$07                    ; C766
    TAX                         ; C768
    LDA $0A00,X                 ; C769
    BNE LC796                   ; C76C
    LDA #$01                    ; C76E
    STA $0A00,X                 ; C770
    DEC $0862                   ; C773
    LDA $0862                   ; C776
    BEQ LC796                   ; C779
    LDA $081E                   ; C77B
    AND #$01                    ; C77E
    BEQ LC796                   ; C780
    TXA                         ; C782
    CMP #$07                    ; C783
    BEQ LC796                   ; C785
    CLC                         ; C787
    ADC #$09                    ; C788
    TAX                         ; C78A
    LDA #$01                    ; C78B
    STA $0A00,X                 ; C78D
    DEC $0862                   ; C790
    JSR RandomNext              ; C793
LC796:
    RTS                         ; C796
UpdateStackCellGraphics:
; for each of the 81 cells of the stack grid: DrawStackCell where $0A00 is set and not yet drawn, EraseStackCell where it is clear but drawn ($0A70)
    LDX #$00                    ; C797
LC799:
    LDA $0A00,X                 ; C799
    BEQ LC7A1                   ; C79C
    JMP LC7AC                   ; C79E
LC7A1:
    LDA $0A70,X                 ; C7A1
    BEQ LC7B4                   ; C7A4
    JSR EraseStackCell          ; C7A6
    JMP LC7B4                   ; C7A9
LC7AC:
    LDA $0A70,X                 ; C7AC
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
    STA $0802                   ; C7BE
    LDA LD8BA,X                 ; C7C1
    STA $0803                   ; C7C4
    LDA LD869,X                 ; C7C7
    STA $0804                   ; C7CA
    LDA LD8BA,X                 ; C7CD
    STA $0805                   ; C7D0
    LDA #$02                    ; C7D3
    STA $0807                   ; C7D5
    LDA #$02                    ; C7D8
    STA $0806                   ; C7DA
    JSR QueueBlockFrom0802Both  ; C7DD
    LDA #$00                    ; C7E0
    STA $0A70,X                 ; C7E2
    RTS                         ; C7E5
DrawStackCell:
; the 2 x 2 block at screen offset $040A at cell X; $0A70,X = 1
    LDA LD869,X                 ; C7E6
    STA $0802                   ; C7E9
    LDA LD8BA,X                 ; C7EC
    STA $0803                   ; C7EF
    LDA #$0A                    ; C7F2
    STA $0804                   ; C7F4
    LDA #$04                    ; C7F7
    STA $0805                   ; C7F9
    LDA #$02                    ; C7FC
    STA $0807                   ; C7FE
    LDA #$02                    ; C801
    STA $0806                   ; C803
    JSR QueueBlockFrom0802Both  ; C806
    LDA #$01                    ; C809
    STA $0A70,X                 ; C80B
    RTS                         ; C80E
CheckBottomRowFull:
; when the nine bottom cells $0A00-$0A08 are filled on two passes ($096D): sound $1E, FlashAndClearBottomRow, count $0824 + 1, time and score up, the grid moved down a row, player Y + 16
    LDX #$00                    ; C80F
LC811:
    LDA $0917,X                 ; C811
    CMP #$B8                    ; C814
    BCC LC81B                   ; C816
    JMP LC8D4                   ; C818
LC81B:
    INX                         ; C81B
    TXA                         ; C81C
    CMP #$09                    ; C81D
    BNE LC811                   ; C81F
    LDA #$00                    ; C821
    STA $B5                     ; C823
    LDX #$00                    ; C825
LC827:
    LDA $B5                     ; C827
    CLC                         ; C829
    ADC $0A00,X                 ; C82A
    STA $B5                     ; C82D
    INX                         ; C82F
    TXA                         ; C830
    CMP #$09                    ; C831
    BNE LC827                   ; C833
    LDA $B5                     ; C835
    CMP #$09                    ; C837
    BEQ LC83E                   ; C839
    JMP LC8D4                   ; C83B
LC83E:
    INC $096D                   ; C83E
    LDA $096D                   ; C841
    CMP #$02                    ; C844
    BEQ LC84B                   ; C846
    JMP LC8D4                   ; C848
LC84B:
    LDA #$1E                    ; C84B
    STA $05CD                   ; C84D
    JSR FlashAndClearBottomRow  ; C850
    INC $0824                   ; C853
    LDA $0821                   ; C856
    CMP #$09                    ; C859
    BNE LC868                   ; C85B
    INC $0822                   ; C85D
    LDA #$00                    ; C860
    STA $0821                   ; C862
    JMP LC86E                   ; C865
LC868:
    INC $0821                   ; C868
    INC $0820                   ; C86B
LC86E:
    LDA $082A                   ; C86E
    CLC                         ; C871
    ADC #$05                    ; C872
    STA $082A                   ; C874
    LDA #$00                    ; C877
    STA $096D                   ; C879
    LDA #$FF                    ; C87C
    STA $0866                   ; C87E
    LDX #$50                    ; C881
LC883:
    TXA                         ; C883
    TAY                         ; C884
LC885:
    LDA $0A00,Y                 ; C885
    BEQ LC8A1                   ; C888
    TXA                         ; C88A
    STA $B5                     ; C88B
    SEC                         ; C88D
    SBC #$48                    ; C88E
    TAX                         ; C890
    LDA #$00                    ; C891
    STA $0A00,Y                 ; C893
    LDA #$01                    ; C896
    STA $0A00,X                 ; C898
    LDA $B5                     ; C89B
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
    STA $B5                     ; C8B4
    JSR UpdateStackCellGraphics ; C8B6
    JSR EndFrame                ; C8B9
    LDA $B5                     ; C8BC
    TAX                         ; C8BE
    JMP LC883                   ; C8BF
LC8C2:
    LDA $0906                   ; C8C2
    CLC                         ; C8C5
    ADC #$10                    ; C8C6
    STA $0906                   ; C8C8
    LDA $0860                   ; C8CB
    CLC                         ; C8CE
    ADC #$10                    ; C8CF
    STA $0860                   ; C8D1
LC8D4:
    RTS                         ; C8D4
FlashAndClearBottomRow:
; step $0858: blinks every third bottom cell with the blocks of $D730 (QueueBlockFrom0802Both), from $40 clears the cells, until $43
    LDA $0858                   ; C8D5
    CMP #$40                    ; C8D8
    BCS LC918                   ; C8DA
    AND #$10                    ; C8DC
    JSR ShiftRight4             ; C8DE
    TAY                         ; C8E1
    LDA $0858                   ; C8E2
    AND #$0F                    ; C8E5
    CMP #$03                    ; C8E7
    BCS LC918                   ; C8E9
    TAX                         ; C8EB
LC8EC:
    LDA LD869,X                 ; C8EC
    STA $0802                   ; C8EF
    LDA LD8BA,X                 ; C8F2
    STA $0803                   ; C8F5
    LDA LD730,Y                 ; C8F8
    STA $0804                   ; C8FB
    LDA #$04                    ; C8FE
    STA $0805                   ; C900
    LDA #$02                    ; C903
    STA $0807                   ; C905
    LDA #$02                    ; C908
    STA $0806                   ; C90A
    JSR QueueBlockFrom0802Both  ; C90D
    INX                         ; C910
    INX                         ; C911
    INX                         ; C912
    TXA                         ; C913
    CMP #$09                    ; C914
    BCC LC8EC                   ; C916
LC918:
    LDA $0858                   ; C918
    CMP #$40                    ; C91B
    BCC LC933                   ; C91D
    CMP #$43                    ; C91F
    BCS LC93F                   ; C921
    AND #$0F                    ; C923
    TAX                         ; C925
LC926:
    LDA #$00                    ; C926
    STA $0A00,X                 ; C928
    INX                         ; C92B
    INX                         ; C92C
    INX                         ; C92D
    TXA                         ; C92E
    CMP #$09                    ; C92F
    BCC LC926                   ; C931
LC933:
    INC $0858                   ; C933
; data region $31C936-$31C937 (code): code reachable from executed code but not decoded: INC fall-through at $C933, reached by BEQ at $C839
    .byte $20,$97,$C7
; data region $31C939-$31C93A (code): code reachable from executed code but not decoded: JSR fall-through at $C936, reached by BEQ at $C839
    .byte $20,$20,$E5
; data region $31C93C-$31C93E (code): code reachable from executed code but not decoded: JSR fall-through at $C939, reached by BEQ at $C839
    .byte $4C,$D5,$C8
LC93F:
    LDA #$00                    ; C93F
    STA $0858                   ; C941
    RTS                         ; C944
AnimatePaletteSwap:
; every 16 frames swaps palette entries $0429 and $042A
    DEC $0832                   ; C945
    LDA $0832                   ; C948
    BNE LC964                   ; C94B
    LDA #$10                    ; C94D
    STA $0832                   ; C94F
    LDA $0429                   ; C952
    STA $0830                   ; C955
    LDA $042A                   ; C958
    STA $0429                   ; C95B
    LDA $0830                   ; C95E
    STA $042A                   ; C961
LC964:
    DEC $0833                   ; C964
    LDA $0833                   ; C967
    BNE LC999                   ; C96A
    INC $0831                   ; C96C
    LDA $0831                   ; C96F
    AND #$03                    ; C972
    TAX                         ; C974
    LDA LD71A,X                 ; C975
    STA $0833                   ; C978
    LDA $0448                   ; C97B
    STA $0830                   ; C97E
    LDA $040B                   ; C981
    STA $0448                   ; C984
    LDA $044A                   ; C987
    STA $040B                   ; C98A
    LDA $0449                   ; C98D
    STA $044A                   ; C990
    LDA $0830                   ; C993
    STA $0449                   ; C996
LC999:
    RTS                         ; C999
UpdatePlayer:
; once the start timer is over: the player's movement routines, then the player sprite $0904 at $0905/$0906
    LDA $081E                   ; C99A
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
    LDA $0904                   ; C9BB
    LDX $0905                   ; C9BE
    LDY $0906                   ; C9C1
    JSR DrawSpriteAt            ; C9C4
    RTS                         ; C9C7
StartPickUpOrThrow:
; on A ($0902), not jumping: empty-handed ($0965 = 0), a crate in the cell in front starts the lift ($0968 = 8, sound $15, cell in $0AE7); carrying, a free cell in front starts the throw ($0969 = $10, sound $1A)
    LDA $0902                   ; C9C8
    BEQ LCA38                   ; C9CB
    LDA $0910                   ; C9CD
    BNE LCA38                   ; C9D0
    LDA $0965                   ; C9D2
    BEQ LC9DA                   ; C9D5
    JMP LCA97                   ; C9D7
LC9DA:
    LDA $0966                   ; C9DA
    BNE LCA3B                   ; C9DD
    LDA $0905                   ; C9DF
    CMP #$20                    ; C9E2
    BCC LCA18                   ; C9E4
    SEC                         ; C9E6
    SBC #$0A                    ; C9E7
    STA $BB                     ; C9E9
    LDA $0906                   ; C9EB
    SEC                         ; C9EE
    SBC #$35                    ; C9EF
    STA $BC                     ; C9F1
    JSR GetCellAtPixel          ; C9F3
    LDA $0A00,Y                 ; C9F6
    BNE LCA38                   ; C9F9
    TYA                         ; C9FB
    SEC                         ; C9FC
    SBC #$09                    ; C9FD
    TAY                         ; C9FF
    LDA $0A00,Y                 ; CA00
    BEQ LCA1B                   ; CA03
    LDA #$15                    ; CA05
    STA $05CD                   ; CA07
    LDA #$08                    ; CA0A
    STA $0968                   ; CA0C
    LDA #$00                    ; CA0F
    STA $096A                   ; CA11
    TYA                         ; CA14
    STA $0AE7                   ; CA15
LCA18:
    JMP LCAF8                   ; CA18
LCA1B:
    TYA                         ; CA1B
    SEC                         ; CA1C
    SBC #$09                    ; CA1D
    TAY                         ; CA1F
    LDA $0A00,Y                 ; CA20
    BEQ LCA38                   ; CA23
    LDA #$15                    ; CA25
    STA $05CD                   ; CA27
    LDA #$08                    ; CA2A
    STA $0968                   ; CA2C
    LDA #$01                    ; CA2F
    STA $096A                   ; CA31
    TYA                         ; CA34
    STA $0AE7                   ; CA35
LCA38:
    JMP LCAF8                   ; CA38
LCA3B:
    LDA $0905                   ; CA3B
    CMP #$90                    ; CA3E
    BCS LCA38                   ; CA40
    CLC                         ; CA42
    ADC #$10                    ; CA43
    STA $BB                     ; CA45
    LDA $0906                   ; CA47
    SEC                         ; CA4A
    SBC #$35                    ; CA4B
    STA $BC                     ; CA4D
    JSR GetCellAtPixel          ; CA4F
    LDA $0A00,Y                 ; CA52
    BNE LCA38                   ; CA55
    TYA                         ; CA57
    SEC                         ; CA58
    SBC #$09                    ; CA59
    TAY                         ; CA5B
    LDA $0A00,Y                 ; CA5C
    BEQ LCA77                   ; CA5F
    LDA #$15                    ; CA61
    STA $05CD                   ; CA63
    LDA #$08                    ; CA66
    STA $0968                   ; CA68
    LDA #$02                    ; CA6B
    STA $096A                   ; CA6D
    TYA                         ; CA70
    STA $0AE7                   ; CA71
    JMP LCAF8                   ; CA74
LCA77:
    TYA                         ; CA77
    SEC                         ; CA78
    SBC #$09                    ; CA79
    TAY                         ; CA7B
    LDA $0A00,Y                 ; CA7C
    BEQ LCAF8                   ; CA7F
    LDA #$15                    ; CA81
    STA $05CD                   ; CA83
    LDA #$08                    ; CA86
    STA $0968                   ; CA88
    LDA #$03                    ; CA8B
    STA $096A                   ; CA8D
    TYA                         ; CA90
    STA $0AE7                   ; CA91
    JMP LCAF8                   ; CA94
LCA97:
    LDA $0966                   ; CA97
    BEQ LCACA                   ; CA9A
    LDA $0905                   ; CA9C
    CMP #$90                    ; CA9F
    BCS LCAF8                   ; CAA1
    CLC                         ; CAA3
    ADC #$10                    ; CAA4
    STA $BB                     ; CAA6
    LDA $0906                   ; CAA8
    SEC                         ; CAAB
    SBC #$25                    ; CAAC
    STA $BC                     ; CAAE
    JSR GetCellAtPixel          ; CAB0
    LDA $0A00,Y                 ; CAB3
    BNE LCAF8                   ; CAB6
    LDA #$1A                    ; CAB8
    STA $05CD                   ; CABA
    LDA #$10                    ; CABD
    STA $0969                   ; CABF
    LDA #$00                    ; CAC2
    STA $096A                   ; CAC4
    JMP LCAF8                   ; CAC7
LCACA:
    LDA $0905                   ; CACA
    CMP #$20                    ; CACD
    BCC LCAF8                   ; CACF
    SEC                         ; CAD1
    SBC #$10                    ; CAD2
    STA $BB                     ; CAD4
    LDA $0906                   ; CAD6
    SEC                         ; CAD9
    SBC #$25                    ; CADA
    STA $BC                     ; CADC
    JSR GetCellAtPixel          ; CADE
    LDA $0A00,Y                 ; CAE1
    BNE LCAF8                   ; CAE4
    LDA #$1A                    ; CAE6
    STA $05CD                   ; CAE8
    LDA #$10                    ; CAEB
    STA $0969                   ; CAED
    LDA #$02                    ; CAF0
    STA $096A                   ; CAF2
    JMP LCAF8                   ; CAF5
LCAF8:
    RTS                         ; CAF8
UpdatePlayerSprite:
; player sprite $0904 by state: lift ($0968, table $D754; at the end takes the crate out of the grid and sets $0965), throw ($0969, $D758; at 8 launches a thrown crate $0AE0), jump, walk Right/Left, stand
    LDA $096E                   ; CAF9
    BEQ LCB01                   ; CAFC
    JMP LCC06                   ; CAFE
LCB01:
    LDA $0968                   ; CB01
    BEQ LCB2E                   ; CB04
    DEC $0968                   ; CB06
    LDA $096A                   ; CB09
    TAX                         ; CB0C
    LDA LD754,X                 ; CB0D
    STA $0904                   ; CB10
    LDA $0968                   ; CB13
    BNE LCB2B                   ; CB16
    LDA $0AE7                   ; CB18
    TAY                         ; CB1B
    LDA $0A00,Y                 ; CB1C
    BEQ LCB2B                   ; CB1F
    LDA #$00                    ; CB21
    STA $0A00,Y                 ; CB23
    LDA #$01                    ; CB26
    STA $0965                   ; CB28
LCB2B:
    JMP LCC06                   ; CB2B
LCB2E:
    LDA $0969                   ; CB2E
    BEQ LCB74                   ; CB31
    DEC $0969                   ; CB33
    LDA $096A                   ; CB36
    TAX                         ; CB39
    LDA LD758,X                 ; CB3A
    STA $0904                   ; CB3D
    LDA $0969                   ; CB40
    BEQ LCB6C                   ; CB43
    CMP #$08                    ; CB45
    BNE LCB71                   ; CB47
    INC $096A                   ; CB49
    LDA $0966                   ; CB4C
    TAX                         ; CB4F
    LDA #$01                    ; CB50
    STA $0AE0,X                 ; CB52
    LDA $0905                   ; CB55
    STA $0AE2,X                 ; CB58
    LDA $0906                   ; CB5B
    SEC                         ; CB5E
    SBC #$20                    ; CB5F
    STA $0AE4,X                 ; CB61
    LDA #$FE                    ; CB64
    STA $0AE6                   ; CB66
    JMP LCC06                   ; CB69
LCB6C:
    LDA #$00                    ; CB6C
    STA $0965                   ; CB6E
LCB71:
    JMP LCC06                   ; CB71
LCB74:
    LDA $0910                   ; CB74
    BEQ LCB9F                   ; CB77
    LDA $0966                   ; CB79
    ASL A                       ; CB7C
    CLC                         ; CB7D
    ADC $0965                   ; CB7E
    TAX                         ; CB81
    LDA $0911                   ; CB82
    CMP #$FF                    ; CB85
    BEQ LCB96                   ; CB87
    CMP #$09                    ; CB89
    BCC LCB96                   ; CB8B
    LDA LD736,X                 ; CB8D
    STA $0904                   ; CB90
    JMP LCC06                   ; CB93
LCB96:
    LDA LD732,X                 ; CB96
    STA $0904                   ; CB99
    JMP LCC06                   ; CB9C
LCB9F:
    LDA $0901                   ; CB9F
    BEQ LCBCB                   ; CBA2
    LDA $0861                   ; CBA4
    BEQ LCBB6                   ; CBA7
    LDA $0823                   ; CBA9
    AND #$0C                    ; CBAC
    LSR A                       ; CBAE
    CLC                         ; CBAF
    ADC $0965                   ; CBB0
    JMP LCBC1                   ; CBB3
LCBB6:
    LDA $0823                   ; CBB6
    AND #$18                    ; CBB9
    LSR A                       ; CBBB
    LSR A                       ; CBBC
    CLC                         ; CBBD
    ADC $0965                   ; CBBE
LCBC1:
    TAX                         ; CBC1
    LDA LD746,X                 ; CBC2
    STA $0904                   ; CBC5
    JMP LCC06                   ; CBC8
LCBCB:
    LDA $0900                   ; CBCB
    BEQ LCBF7                   ; CBCE
    LDA $0861                   ; CBD0
    BEQ LCBE2                   ; CBD3
    LDA $0823                   ; CBD5
    AND #$0C                    ; CBD8
    LSR A                       ; CBDA
    CLC                         ; CBDB
    ADC $0965                   ; CBDC
    JMP LCBED                   ; CBDF
LCBE2:
    LDA $0823                   ; CBE2
    AND #$18                    ; CBE5
    LSR A                       ; CBE7
    LSR A                       ; CBE8
    CLC                         ; CBE9
    ADC $0965                   ; CBEA
LCBED:
    TAX                         ; CBED
    LDA LD73E,X                 ; CBEE
    STA $0904                   ; CBF1
    JMP LCC06                   ; CBF4
LCBF7:
    LDA $0966                   ; CBF7
    ASL A                       ; CBFA
    CLC                         ; CBFB
    ADC $0965                   ; CBFC
    TAX                         ; CBFF
    LDA LD74E,X                 ; CC00
    STA $0904                   ; CC03
LCC06:
    RTS                         ; CC06
MovePlayerRight:
; while the Right flag $0901 is set and the right edge column ($0914) is below $9F: checks the stack height under it ($0907,Y) against the player's Y
    JSR GetPlayerSideColumns    ; CC07
    LDA $0901                   ; CC0A
    BEQ LCC65                   ; CC0D
    LDA $0914                   ; CC0F
    CMP #$9F                    ; CC12
    BCS LCC65                   ; CC14
    TYA                         ; CC16
    STA $B5                     ; CC17
    JSR PushPlayerOutOfRightCell; CC19
    LDA $B5                     ; CC1C
    TAY                         ; CC1E
    LDA $0AE0                   ; CC1F
    CLC                         ; CC22
    ADC $0AE1                   ; CC23
    BNE LCC65                   ; CC26
    LDA $0907,Y                 ; CC28
    CMP $0906                   ; CC2B
    BCC LCC65                   ; CC2E
    LDA $0910                   ; CC30
    BNE LCC4A                   ; CC33
    LDA $0861                   ; CC35
    BEQ LCC4A                   ; CC38
    DEC $0971                   ; CC3A
    LDA $0971                   ; CC3D
    BNE LCC4A                   ; CC40
    LDA #$02                    ; CC42
    STA $0971                   ; CC44
    INC $0905                   ; CC47
LCC4A:
    INC $0905                   ; CC4A
    JSR GetPlayerSideColumns    ; CC4D
    LDA $0906                   ; CC50
    CMP $0907,X                 ; CC53
    BCS LCC65                   ; CC56
    LDA $0910                   ; CC58
    BNE LCC65                   ; CC5B
    LDA #$01                    ; CC5D
    STA $0910                   ; CC5F
    STA $0911                   ; CC62
LCC65:
    LDA $0900                   ; CC65
    BEQ LCCC0                   ; CC68
    TYA                         ; CC6A
    STA $B5                     ; CC6B
    JSR PushPlayerOutOfLeftCell ; CC6D
    LDA $B5                     ; CC70
    TAY                         ; CC72
    LDA $0AE0                   ; CC73
    CLC                         ; CC76
    ADC $0AE1                   ; CC77
    BNE LCCC0                   ; CC7A
    LDA $0913                   ; CC7C
    CMP #$11                    ; CC7F
    BCC LCCC0                   ; CC81
    LDA $0907,X                 ; CC83
    CMP $0906                   ; CC86
    BCC LCCC0                   ; CC89
    DEC $0905                   ; CC8B
    LDA $0910                   ; CC8E
    BNE LCCA8                   ; CC91
    LDA $0861                   ; CC93
    BEQ LCCA8                   ; CC96
    DEC $0971                   ; CC98
    LDA $0971                   ; CC9B
    BNE LCCA8                   ; CC9E
    LDA #$02                    ; CCA0
    STA $0971                   ; CCA2
    DEC $0905                   ; CCA5
LCCA8:
    JSR GetPlayerSideColumns    ; CCA8
    LDA $0906                   ; CCAB
    CMP $0907,Y                 ; CCAE
    BCS LCCC0                   ; CCB1
    LDA $0910                   ; CCB3
    BNE LCCC0                   ; CCB6
    LDA #$01                    ; CCB8
    STA $0910                   ; CCBA
    STA $0911                   ; CCBD
LCCC0:
    LDA $0903                   ; CCC0
    BEQ LCCDD                   ; CCC3
    LDA #$01                    ; CCC5
    STA $0910                   ; CCC7
    LDA #$FD                    ; CCCA
    STA $0911                   ; CCCC
    LDA $0861                   ; CCCF
    BEQ LCCDD                   ; CCD2
    LDA $0911                   ; CCD4
    SEC                         ; CCD7
    SBC #$01                    ; CCD8
    STA $0911                   ; CCDA
LCCDD:
    LDA $0910                   ; CCDD
    BEQ LCD31                   ; CCE0
    LDA $0906                   ; CCE2
    CLC                         ; CCE5
    ADC $0911                   ; CCE6
    STA $0906                   ; CCE9
    JSR GetPlayerInnerColumns   ; CCEC
    LDA $0907,X                 ; CCEF
    CMP $0907,Y                 ; CCF2
    BCC LCCFF                   ; CCF5
    LDA $0907,Y                 ; CCF7
    STA $B5                     ; CCFA
    JMP LCD04                   ; CCFC
LCCFF:
    LDA $0907,X                 ; CCFF
    STA $B5                     ; CD02
LCD04:
    LDA $0967                   ; CD04
    ADC #$38                    ; CD07
    STA $0967                   ; CD09
    LDA $0911                   ; CD0C
    ADC #$00                    ; CD0F
    STA $0911                   ; CD11
    LDA $B5                     ; CD14
    CMP $0906                   ; CD16
    BCS LCD31                   ; CD19
    LDA $0911                   ; CD1B
    CMP #$F0                    ; CD1E
    BCS LCD31                   ; CD20
    LDA #$1F                    ; CD22
    STA $05CD                   ; CD24
    LDA #$00                    ; CD27
    STA $0910                   ; CD29
    LDA $B5                     ; CD2C
    STA $0906                   ; CD2E
LCD31:
    RTS                         ; CD31
ComputeStackHeights:
; for each of the 9 columns: $0907,X = $CF less 16 for every filled cell of the stack grid at $0A00
    LDX #$00                    ; CD32
LCD34:
    LDA #$CF                    ; CD34
    STA $0907,X                 ; CD36
    INX                         ; CD39
    TXA                         ; CD3A
    CMP #$09                    ; CD3B
    BNE LCD34                   ; CD3D
    LDA #$00                    ; CD3F
    STA $B5                     ; CD41
    LDX #$00                    ; CD43
LCD45:
    LDA $B5                     ; CD45
    TAY                         ; CD47
LCD48:
    LDA $0A00,Y                 ; CD48
    BEQ LCD62                   ; CD4B
    LDA $0907,X                 ; CD4D
    SEC                         ; CD50
    SBC #$10                    ; CD51
    STA $0907,X                 ; CD53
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
    INC $B5                     ; CD68
    JMP LCD45                   ; CD6A
LCD6D:
    RTS                         ; CD6D
GetPlayerSideColumns:
; X and Y = the columns of player X $0905 - 5 and + 5 ($0913/$0914)
    LDA $0905                   ; CD6E
    SEC                         ; CD71
    SBC #$05                    ; CD72
    STA $0913                   ; CD74
    CLC                         ; CD77
    ADC #$0A                    ; CD78
    STA $0914                   ; CD7A
    LDA $0913                   ; CD7D
    SEC                         ; CD80
    SBC #$10                    ; CD81
    JSR ShiftRight4             ; CD83
    TAX                         ; CD86
    LDA $0914                   ; CD87
    SEC                         ; CD8A
    SBC #$10                    ; CD8B
    JSR ShiftRight4             ; CD8D
    TAY                         ; CD90
    RTS                         ; CD91
GetPlayerInnerColumns:
; X and Y = the columns of player X $0905 - 4 and + 4
    LDA $0905                   ; CD92
    SEC                         ; CD95
    SBC #$04                    ; CD96
    STA $B5                     ; CD98
    CLC                         ; CD9A
    ADC #$08                    ; CD9B
    STA $B6                     ; CD9D
    LDA $B5                     ; CD9F
    SEC                         ; CDA1
    SBC #$10                    ; CDA2
    JSR ShiftRight4             ; CDA4
    TAX                         ; CDA7
    LDA $B6                     ; CDA8
    SEC                         ; CDAA
    SBC #$10                    ; CDAB
    JSR ShiftRight4             ; CDAD
    TAY                         ; CDB0
    RTS                         ; CDB1
CheckFallingCrateHitsPlayer:
; for every active falling crate: within 8 px of the player's X and less than $1A above its Y
    LDX #$00                    ; CDB2
LCDB4:
    LDA $0952,X                 ; CDB4
    BEQ LCDFB                   ; CDB7
    LDA $0917,X                 ; CDB9
    STA $BB                     ; CDBC
    LDA $0905                   ; CDBE
    STA $BC                     ; CDC1
    JSR AbsDifference           ; CDC3
    LDA $0869                   ; CDC6
    CMP #$08                    ; CDC9
    BCS LCDFB                   ; CDCB
    LDA $0906                   ; CDCD
    SEC                         ; CDD0
    SBC $0929,X                 ; CDD1
    CMP #$1A                    ; CDD4
    BCS LCDFB                   ; CDD6
    LDA #$1C                    ; CDD8
    STA $05CD                   ; CDDA
    LDA #$00                    ; CDDD
    STA $0952,X                 ; CDDF
    LDA #$18                    ; CDE2
    STA $0877                   ; CDE4
    LDA #$30                    ; CDE7
    STA $096E                   ; CDE9
    LDA $0917,X                 ; CDEC
    STA $0875                   ; CDEF
    LDA $0929,X                 ; CDF2
    STA $0876                   ; CDF5
    JMP LCE01                   ; CDF8
LCDFB:
    INX                         ; CDFB
    TXA                         ; CDFC
    CMP #$12                    ; CDFD
    BNE LCDB4                   ; CDFF
LCE01:
    LDA $096E                   ; CE01
    BEQ LCE16                   ; CE04
    DEC $096E                   ; CE06
    LDA $096E                   ; CE09
    JSR ShiftRight4             ; CE0C
    TAX                         ; CE0F
    LDA LD789,X                 ; CE10
    STA $0904                   ; CE13
LCE16:
    RTS                         ; CE16
PushPlayerFromFallingCrates:
; for each of the 18 falling crates ($0952): pushes the player X 1-2 px away when 11-12 px to the side; $0911 = 1 when a crate is within 11 px across and 7 px below
    LDX #$00                    ; CE17
LCE19:
    LDA $0952,X                 ; CE19
    BEQ LCE77                   ; CE1C
    LDA $0906                   ; CE1E
    SEC                         ; CE21
    SBC $0929,X                 ; CE22
    CMP #$20                    ; CE25
    BCS LCE53                   ; CE27
    LDA $0917,X                 ; CE29
    SEC                         ; CE2C
    SBC $0905                   ; CE2D
    CMP #$0B                    ; CE30
    BEQ LCE3B                   ; CE32
    CMP #$0C                    ; CE34
    BNE LCE3E                   ; CE36
    DEC $0905                   ; CE38
LCE3B:
    DEC $0905                   ; CE3B
LCE3E:
    LDA $0905                   ; CE3E
    SEC                         ; CE41
    SBC $0917,X                 ; CE42
    CMP #$0B                    ; CE45
    BEQ LCE50                   ; CE47
    CMP #$0C                    ; CE49
    BNE LCE53                   ; CE4B
    INC $0905                   ; CE4D
LCE50:
    INC $0905                   ; CE50
LCE53:
    LDA $0917,X                 ; CE53
    STA $BB                     ; CE56
    LDA $0905                   ; CE58
    STA $BC                     ; CE5B
    JSR AbsDifference           ; CE5D
    LDA $0869                   ; CE60
    CMP #$0B                    ; CE63
    BCS LCE77                   ; CE65
    LDA $0929,X                 ; CE67
    SEC                         ; CE6A
    SBC $0906                   ; CE6B
    CMP #$07                    ; CE6E
    BCS LCE77                   ; CE70
    LDA #$01                    ; CE72
    STA $0911                   ; CE74
LCE77:
    INX                         ; CE77
    TXA                         ; CE78
    CMP #$12                    ; CE79
    BNE LCE19                   ; CE7B
    RTS                         ; CE7D
UpdateGrabbers:
; after the start timer: the two grabbers $083C,X move left by $0838 (+ fraction $083A) at Y $1F; past X $38 the other one starts with a random drop X $0843; at X < 3 back to $B0
    LDA $081E                   ; CE7E
    BEQ LCE86                   ; CE81
    JMP LCF28                   ; CE83
LCE86:
    LDX #$00                    ; CE86
LCE88:
    LDA $083C,X                 ; CE88
    BNE LCE90                   ; CE8B
    JMP LCF1F                   ; CE8D
LCE90:
    JSR UpdateGrabberDrop       ; CE90
    TXA                         ; CE93
    STA $B5                     ; CE94
    LDA $0834,X                 ; CE96
    STA $BB                     ; CE99
    LDA #$05                    ; CE9B
    STA Addr8000Bank            ; CE9D
    JSR MapRom8000              ; CE9F
    LDA $0836,X                 ; CEA2
    LDX $BB                     ; CEA5
    LDY #$1F                    ; CEA7
    JSR DrawSpriteAt            ; CEA9
    LDA $B5                     ; CEAC
    TAX                         ; CEAE
    LDA $0841,X                 ; CEAF
    CMP #$02                    ; CEB2
    BCS LCF1F                   ; CEB4
    LDA $083E,X                 ; CEB6
    CLC                         ; CEB9
    ADC $083A                   ; CEBA
    STA $083E,X                 ; CEBD
    BCC LCECA                   ; CEC0
    LDA $0834,X                 ; CEC2
    SBC #$01                    ; CEC5
    STA $0834,X                 ; CEC7
LCECA:
    LDA $0834,X                 ; CECA
    SEC                         ; CECD
    SBC $0838                   ; CECE
    STA $0834,X                 ; CED1
    LDA $0834,X                 ; CED4
    CMP #$38                    ; CED7
    BCS LCF06                   ; CED9
    TXA                         ; CEDB
    EOR #$01                    ; CEDC
    TAY                         ; CEDE
    LDA $083C,Y                 ; CEDF
    BNE LCF06                   ; CEE2
    LDA #$01                    ; CEE4
    STA $083C,Y                 ; CEE6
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
    STA $0843,Y                 ; CEFB
    JMP LCF06                   ; CEFE
LCF01:
    LDA #$98                    ; CF01
    STA $0843,Y                 ; CF03
LCF06:
    LDA $0834,X                 ; CF06
    CMP #$03                    ; CF09
    BCS LCF1F                   ; CF0B
    LDA #$B0                    ; CF0D
    STA $0834,X                 ; CF0F
    LDA #$15                    ; CF12
    STA $0836,X                 ; CF14
    LDA #$00                    ; CF17
    STA $083C,X                 ; CF19
    STA $0841,X                 ; CF1C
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
    LDA $0841,X                 ; CF2C
    BEQ LCF3D                   ; CF2F
    CMP #$01                    ; CF31
    BEQ LCF42                   ; CF33
    DEC $0841,X                 ; CF35
    LDA #$16                    ; CF38
    JMP LCF44                   ; CF3A
LCF3D:
    LDA #$14                    ; CF3D
    JMP LCF44                   ; CF3F
LCF42:
    LDA #$15                    ; CF42
LCF44:
    STA $0836,X                 ; CF44
    LDA $0841,X                 ; CF47
    CMP #$0F                    ; CF4A
    BNE LCF66                   ; CF4C
    LDA $0834,X                 ; CF4E
    SBC #$15                    ; CF51
    JSR ShiftRight4             ; CF53
    TAY                         ; CF56
    LDA $0952,Y                 ; CF57
    BEQ LCF61                   ; CF5A
    TYA                         ; CF5C
    CLC                         ; CF5D
    ADC #$09                    ; CF5E
    TAY                         ; CF60
LCF61:
    LDA #$01                    ; CF61
    STA $0952,Y                 ; CF63
LCF66:
    RTS                         ; CF66
CheckGrabberAtDropX:
; grabber X reached its drop X $0843: X = $0843, drop timer $0841 = $10
    LDA $0841,X                 ; CF67
    BNE LCF7C                   ; CF6A
    LDA $0843,X                 ; CF6C
    CMP $0834,X                 ; CF6F
    BCC LCF7C                   ; CF72
    STA $0834,X                 ; CF74
    LDA #$10                    ; CF77
    STA $0841,X                 ; CF79
LCF7C:
    RTS                         ; CF7C
UpdateFallingCrates:
; fall speed $0915/$0916 by $0826/$0827, then MoveFallingCrates
    LDA $0827                   ; CF7D
    BNE LCFAC                   ; CF80
    LDA $0826                   ; CF82
    CMP #$06                    ; CF85
    BCS LCFAC                   ; CF87
    AND #$02                    ; CF89
    BNE LCFA4                   ; CF8B
    LDA $0826                   ; CF8D
    AND #$40                    ; CF90
    BNE LCF97                   ; CF92
    JMP MoveFallingCrates       ; CF94
LCF97:
    LDA #$02                    ; CF97
    STA $0915                   ; CF99
    LDA #$00                    ; CF9C
    STA $0916                   ; CF9E
    JMP MoveFallingCrates       ; CFA1
LCFA4:
    LDA #$80                    ; CFA4
    STA $0916                   ; CFA6
    JMP MoveFallingCrates       ; CFA9
LCFAC:
    LDA #$02                    ; CFAC
    STA $0915                   ; CFAE
    LDA #$80                    ; CFB1
    STA $0916                   ; CFB3
MoveFallingCrates:
; every active entry: Y $0940/$0929 + speed $0916/$0915, drawn as sprite $11
    LDX #$00                    ; CFB6
LCFB8:
    LDA $0952,X                 ; CFB8
    BEQ LCFF6                   ; CFBB
    LDA $0940,X                 ; CFBD
    CLC                         ; CFC0
    ADC $0916                   ; CFC1
    STA $0940,X                 ; CFC4
    LDA $0929,X                 ; CFC7
    ADC #$00                    ; CFCA
    CLC                         ; CFCC
    ADC $0915                   ; CFCD
    STA $0929,X                 ; CFD0
    TXA                         ; CFD3
    STA $B5                     ; CFD4
    LDA $0917,X                 ; CFD6
    STA $BB                     ; CFD9
    LDA $0929,X                 ; CFDB
    STA $BC                     ; CFDE
    LDA #$05                    ; CFE0
    STA Addr8000Bank            ; CFE2
    JSR MapRom8000              ; CFE4
    LDA #$11                    ; CFE7
    LDX $BB                     ; CFE9
    LDY $BC                     ; CFEB
    JSR DrawSpriteAt            ; CFED
    LDA $B5                     ; CFF0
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
    LDA $0907,Y                 ; D00B
    SEC                         ; D00E
    SBC #$0C                    ; D00F
    STA $BB                     ; D011
    LDA $0929,X                 ; D013
    CMP $BB                     ; D016
    BCC LD04D                   ; D018
    TXA                         ; D01A
    CMP #$09                    ; D01B
    BCC LD022                   ; D01D
    SEC                         ; D01F
    SBC #$09                    ; D020
LD022:
    STA $B5                     ; D022
    LDA #$19                    ; D024
    STA $05CD                   ; D026
    LDA #$00                    ; D029
    STA $0952,X                 ; D02B
    LDA $0929,X                 ; D02E
    CMP #$40                    ; D031
    BCC LD048                   ; D033
    SEC                         ; D035
    SBC #$18                    ; D036
    JSR ShiftRight4             ; D038
    TAY                         ; D03B
    LDA LD70F,Y                 ; D03C
    CLC                         ; D03F
    ADC $B5                     ; D040
    TAY                         ; D042
    LDA #$01                    ; D043
    STA $0A00,Y                 ; D045
LD048:
    LDA #$26                    ; D048
    STA $0929,X                 ; D04A
LD04D:
    RTS                         ; D04D
CarryPlayTime:
; $0852 (seconds, + 1 in CountDownTimerDigits) carries at 60 into $0851, and $0851 at 60 into $0850
    LDA $0852                   ; D04E
    CMP #$3C                    ; D051
    BCC LD06C                   ; D053
    LDA #$00                    ; D055
    STA $0852                   ; D057
    INC $0851                   ; D05A
    LDA $0851                   ; D05D
    CMP #$3C                    ; D060
    BCC LD06C                   ; D062
    LDA #$00                    ; D064
    STA $0851                   ; D066
    INC $0850                   ; D069
LD06C:
    RTS                         ; D06C
CarryCounter0853:
; four decimal digits $0853-$0856 carried at 10
    LDA $0853                   ; D06D
    CMP #$0A                    ; D070
    BCC LD09A                   ; D072
    LDA #$00                    ; D074
    STA $0853                   ; D076
    INC $0854                   ; D079
    LDA $0854                   ; D07C
    CMP #$0A                    ; D07F
    BCC LD09A                   ; D081
    LDA #$00                    ; D083
    STA $0854                   ; D085
    INC $0855                   ; D088
    LDA $0855                   ; D08B
    CMP #$0A                    ; D08E
    BCC LD09A                   ; D090
    LDA #$00                    ; D092
    STA $0855                   ; D094
    INC $0856                   ; D097
LD09A:
    RTS                         ; D09A
UpdateThrownCrates:
; for both thrown crates $0AE0,X: sprite $11 at $0AE2/$0AE4, X step $D752,X snapping to a column, Y + speed $0AE6 (up to 3); on the stack (sound $19) the grid cell set, or once $0867 reaches $78 an item appears ($085A = $30)
    LDX #$00                    ; D09B
LD09D:
    LDA $0AE0,X                 ; D09D
    BNE LD0A5                   ; D0A0
    JMP LD164                   ; D0A2
LD0A5:
    LDA $0AE2,X                 ; D0A5
    STA $BB                     ; D0A8
    LDA $0AE4,X                 ; D0AA
    STA $BC                     ; D0AD
    TXA                         ; D0AF
    STA $B5                     ; D0B0
    LDA #$05                    ; D0B2
    STA Addr8000Bank            ; D0B4
    JSR MapRom8000              ; D0B6
    LDA #$11                    ; D0B9
    LDX $BB                     ; D0BB
    LDY $BC                     ; D0BD
    JSR DrawSpriteAt            ; D0BF
    LDA $B5                     ; D0C2
    TAX                         ; D0C4
    INC $096C                   ; D0C5
    LDA $096C                   ; D0C8
    CMP #$04                    ; D0CB
    BCC LD0EC                   ; D0CD
    LDA $0AE2,X                 ; D0CF
    AND #$0F                    ; D0D2
    CMP #$08                    ; D0D4
    BEQ LD0F6                   ; D0D6
    CMP #$07                    ; D0D8
    BNE LD0E2                   ; D0DA
    INC $0AE2,X                 ; D0DC
    JMP LD0F6                   ; D0DF
LD0E2:
    CMP #$09                    ; D0E2
    BNE LD0EC                   ; D0E4
    DEC $0AE2,X                 ; D0E6
    JMP LD0F6                   ; D0E9
LD0EC:
    LDA $0AE2,X                 ; D0EC
    CLC                         ; D0EF
    ADC LD752,X                 ; D0F0
    STA $0AE2,X                 ; D0F3
LD0F6:
    LDA $0AE4,X                 ; D0F6
    CLC                         ; D0F9
    ADC $0AE6                   ; D0FA
    STA $0AE4,X                 ; D0FD
    LDA $0AE6                   ; D100
    CMP #$03                    ; D103
    BEQ LD10A                   ; D105
    INC $0AE6                   ; D107
LD10A:
    LDA $0AE2,X                 ; D10A
    SEC                         ; D10D
    SBC #$10                    ; D10E
    JSR ShiftRight4             ; D110
    TAY                         ; D113
    LDA $0AE4,X                 ; D114
    CLC                         ; D117
    ADC #$05                    ; D118
    CMP $0907,Y                 ; D11A
    BCC LD164                   ; D11D
    LDA #$19                    ; D11F
    STA $05CD                   ; D121
    LDA #$00                    ; D124
    STA $0AE0,X                 ; D126
    STA $096C                   ; D129
    LDA $0867                   ; D12C
    CMP #$78                    ; D12F
    BCC LD14C                   ; D131
    LDA #$00                    ; D133
    STA $0867                   ; D135
    LDA #$30                    ; D138
    STA $085A                   ; D13A
    LDA $0907,Y                 ; D13D
    STA $085C                   ; D140
    LDA $0AE2,X                 ; D143
    STA $085B                   ; D146
    JMP LD16D                   ; D149
LD14C:
    LDA $0AE2,X                 ; D14C
    STA $BB                     ; D14F
    LDA $0AE4,X                 ; D151
    CLC                         ; D154
    SBC #$10                    ; D155
    STA $BC                     ; D157
    JSR GetCellAtPixel          ; D159
    LDA #$01                    ; D15C
    STA $0A00,Y                 ; D15E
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
    LDA $085A                   ; D16E
    BEQ LD1BF                   ; D171
    JSR ShiftRight4             ; D173
    TAX                         ; D176
    LDA #$05                    ; D177
    STA Addr8000Bank            ; D179
    JSR MapRom8000              ; D17B
    LDA LD760,X                 ; D17E
    LDX $085B                   ; D181
    LDY $085C                   ; D184
    JSR DrawSpriteAt            ; D187
    DEC $085A                   ; D18A
    LDA $085A                   ; D18D
    BNE LD1BF                   ; D190
    LDA RandomSeed              ; D192
    AND #$0F                    ; D194
    CMP #$05                    ; D196
    BCC LD1A6                   ; D198
    CMP #$0A                    ; D19A
    BCC LD1AE                   ; D19C
    LDA #$03                    ; D19E
    STA $085D                   ; D1A0
    JMP LD1B3                   ; D1A3
LD1A6:
    LDA #$01                    ; D1A6
    STA $085D                   ; D1A8
    JMP LD1B3                   ; D1AB
LD1AE:
    LDA #$03                    ; D1AE
    STA $085D                   ; D1B0
LD1B3:
    LDA $085B                   ; D1B3
    STA $085F                   ; D1B6
    LDA $085C                   ; D1B9
    STA $0860                   ; D1BC
LD1BF:
    RTS                         ; D1BF
DrawItem:
; item $085D: sprite $43 (type 1), $48 (type 2) or animated from $D75C at $085F/$0860
    LDA $085D                   ; D1C0
    BEQ LD223                   ; D1C3
    CMP #$01                    ; D1C5
    BEQ LD1F0                   ; D1C7
    CMP #$02                    ; D1C9
    BEQ LD20B                   ; D1CB
    LDA $0823                   ; D1CD
    JSR ShiftRight4             ; D1D0
    TAX                         ; D1D3
    LDA LD75C,X                 ; D1D4
    STA $085E                   ; D1D7
    LDA #$05                    ; D1DA
    STA Addr8000Bank            ; D1DC
    JSR MapRom8000              ; D1DE
    LDA $085E                   ; D1E1
    LDX $085F                   ; D1E4
    LDY $0860                   ; D1E7
    JSR DrawSpriteAt            ; D1EA
    JMP LD223                   ; D1ED
LD1F0:
    LDA #$43                    ; D1F0
    STA $085E                   ; D1F2
    LDA #$05                    ; D1F5
    STA Addr8000Bank            ; D1F7
    JSR MapRom8000              ; D1F9
    LDA $085E                   ; D1FC
    LDX $085F                   ; D1FF
    LDY $0860                   ; D202
    JSR DrawSpriteAt            ; D205
    JMP LD223                   ; D208
LD20B:
    LDA #$48                    ; D20B
    STA $085E                   ; D20D
    LDA #$05                    ; D210
    STA Addr8000Bank            ; D212
    JSR MapRom8000              ; D214
    LDA $085E                   ; D217
    LDX $085F                   ; D21A
    LDY $0860                   ; D21D
    JSR DrawSpriteAt            ; D220
LD223:
    RTS                         ; D223
CheckCrateCrushesItem:
; item removed ($085D = 0) when the crate Y $0929 of its column is within 16 px above it
    LDA $085D                   ; D224
    BEQ LD243                   ; D227
    LDA $085F                   ; D229
    SEC                         ; D22C
    .byte $E9
; data region $31D22E-$31D242 (code): code reachable from executed code but not decoded: SEC fall-through at $D22C, reached by BEQ fall-through at $D227
    .byte $10,$20,$31,$D6,$AA,$AD,$60,$08,$38,$FD,$29,$09,$C9,$10,$B0,$05
    .byte $A9,$00,$8D,$5D,$08
LD243:
    RTS                         ; D243
CheckThrownCrateHitsItem:
; item removed when a thrown crate is within 5 px across and 13 px up or down
    LDA $085D                   ; D244
    BEQ LD282                   ; D247
    LDA #$00                    ; D249
LD24B:
    LDA $0AE0,X                 ; D24B
    BEQ LD27D                   ; D24E
    LDA $0917,X                 ; D250
    STA $BB                     ; D253
    LDA $085F                   ; D255
    STA $BC                     ; D258
    JSR AbsDifference           ; D25A
    LDA $0869                   ; D25D
    CMP #$05                    ; D260
    BCS LD282                   ; D262
    LDA $0929,X                 ; D264
    STA $BB                     ; D267
    LDA $0860                   ; D269
    STA $BC                     ; D26C
    JSR AbsDifference           ; D26E
    LDA $0869                   ; D271
    CMP #$0D                    ; D274
    BCS LD282                   ; D276
    LDA #$00                    ; D278
    STA $085D                   ; D27A
LD27D:
    INX                         ; D27D
    CMP #$02                    ; D27E
    BNE LD24B                   ; D280
LD282:
    RTS                         ; D282
CheckPlayerCollectsItem:
; player within 4 px of the item: $0861 = item type, sound $11, item removed; type 1 stores the second count $0852 in $0868
    LDA $085D                   ; D283
    BEQ LD2BF                   ; D286
    LDA $085F                   ; D288
    CMP $0905                   ; D28B
    BCC LD297                   ; D28E
    SEC                         ; D290
    SBC $0905                   ; D291
    JMP LD29E                   ; D294
LD297:
    LDA $0905                   ; D297
    SEC                         ; D29A
    SBC $085F                   ; D29B
LD29E:
    CMP #$04                    ; D29E
    BCS LD2BF                   ; D2A0
    LDA $085D                   ; D2A2
    STA $0861                   ; D2A5
    LDA #$11                    ; D2A8
    STA $05CD                   ; D2AA
    LDA #$00                    ; D2AD
    STA $085D                   ; D2AF
    LDA $0861                   ; D2B2
    CMP #$01                    ; D2B5
    BNE LD2BF                   ; D2B7
    LDA $0852                   ; D2B9
    STA $0868                   ; D2BC
LD2BF:
    RTS                         ; D2BF
UpdatePortrait:
; SelectPortraitMood; when the mood $0863 differs from the drawn one $0864, redraws the 6 x 2 portrait rows ($D763/$D769) over three frames; else animates it every 8 frames ($D781/$D785 at $00D8)
    JSR SelectPortraitMood      ; D2C0
    LDA $0864                   ; D2C3
    CMP $0863                   ; D2C6
    BEQ LD32D                   ; D2C9
    LDA $0865                   ; D2CB
    BNE LD2DE                   ; D2CE
    LDA $0823                   ; D2D0
    AND #$07                    ; D2D3
    CMP #$05                    ; D2D5
    BNE LD32D                   ; D2D7
    LDA #$03                    ; D2D9
    STA $0865                   ; D2DB
LD2DE:
    LDA $0863                   ; D2DE
    TAX                         ; D2E1
    LDA LD763,X                 ; D2E2
    STA $06                     ; D2E5
    LDA LD763+1,X               ; D2E7
    STA $07                     ; D2EA
    LDA LD769,X                 ; D2EC
    STA $02                     ; D2EF
    LDA LD769+1,X               ; D2F1
    STA $03                     ; D2F4
    DEC $0865                   ; D2F6
    LDA $0865                   ; D2F9
    TAY                         ; D2FC
    LDA ($06),Y                 ; D2FD
    STA $0804                   ; D2FF
    LDA ($02),Y                 ; D302
    STA $0805                   ; D304
    LDA LD76F,Y                 ; D307
    STA $0802                   ; D30A
    LDA #$00                    ; D30D
    STA $0803                   ; D30F
    LDA #$06                    ; D312
    STA $0807                   ; D314
    LDA #$02                    ; D317
    STA $0806                   ; D319
    JSR QueueBlockFrom0802Both  ; D31C
    LDA $0865                   ; D31F
    BNE LD36C                   ; D322
    LDA $0863                   ; D324
    STA $0864                   ; D327
    JMP LD36C                   ; D32A
LD32D:
    LDA $0864                   ; D32D
    BEQ LD36C                   ; D330
    AND #$02                    ; D332
    STA $B5                     ; D334
    LDA $0823                   ; D336
    AND #$07                    ; D339
    BNE LD36C                   ; D33B
    LDA $0823                   ; D33D
    AND #$08                    ; D340
    LSR A                       ; D342
    LSR A                       ; D343
    LSR A                       ; D344
    CLC                         ; D345
    ADC $B5                     ; D346
    TAX                         ; D348
    LDA LD781,X                 ; D349
    STA $0804                   ; D34C
    LDA LD785,X                 ; D34F
    STA $0805                   ; D352
    LDA #$D8                    ; D355
    STA $0802                   ; D357
    LDA #$00                    ; D35A
    STA $0803                   ; D35C
    LDA #$06                    ; D35F
    STA $0807                   ; D361
    LDA #$02                    ; D364
    STA $0806                   ; D366
    JSR QueueBlockFrom0802Both  ; D369
LD36C:
    RTS                         ; D36C
SelectPortraitMood:
; $0863 = 2 if any cell of grid row 3 ($0A1B-$0A23) is filled, else 0 (4 while $0866 counts down)
    LDA $0866                   ; D36D
    BEQ LD37D                   ; D370
    DEC $0866                   ; D372
    LDA #$04                    ; D375
    STA $0863                   ; D377
    JMP LD397                   ; D37A
LD37D:
    LDX #$1B                    ; D37D
LD37F:
    LDA $0A00,X                 ; D37F
    BNE LD392                   ; D382
    INX                         ; D384
    TXA                         ; D385
    CMP #$24                    ; D386
    BNE LD37F                   ; D388
    LDA #$00                    ; D38A
    STA $0863                   ; D38C
    JMP LD397                   ; D38F
LD392:
    LDA #$02                    ; D392
    STA $0863                   ; D394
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
    LDA $0861                   ; D3AB
    BEQ LD424                   ; D3AE
    CMP #$01                    ; D3B0
    BEQ LD3F5                   ; D3B2
    CMP #$02                    ; D3B4
    BEQ LD41F                   ; D3B6
    LDA $0821                   ; D3B8
    CMP #$09                    ; D3BB
    BNE LD3CA                   ; D3BD
    INC $0822                   ; D3BF
    LDA #$01                    ; D3C2
    STA $0821                   ; D3C4
    JMP LD3D0                   ; D3C7
LD3CA:
    INC $0821                   ; D3CA
    INC $0821                   ; D3CD
LD3D0:
    LDA $082B                   ; D3D0
    CMP #$09                    ; D3D3
    BNE LD3E7                   ; D3D5
    LDA #$01                    ; D3D7
    STA $082B                   ; D3D9
    INC $082C                   ; D3DC
    LDA #$00                    ; D3DF
    STA $0861                   ; D3E1
    JMP LD424                   ; D3E4
LD3E7:
    INC $082B                   ; D3E7
    INC $082B                   ; D3EA
    LDA #$00                    ; D3ED
    STA $0861                   ; D3EF
    JMP LD424                   ; D3F2
LD3F5:
    LDA $0852                   ; D3F5
    CMP #$1E                    ; D3F8
    BCC LD40C                   ; D3FA
    SEC                         ; D3FC
    SBC $0868                   ; D3FD
    CMP #$1E                    ; D400
    BNE LD424                   ; D402
    LDA #$00                    ; D404
    .byte $8D
; data region $31D407-$31D40B (code): code reachable from executed code but not decoded: LDA fall-through at $D404, reached by BEQ fall-through at $D3AE
    .byte $61,$08,$4C,$24,$D4
LD40C:
    LDA $0868                   ; D40C
    SEC                         ; D40F
    SBC $0852                   ; D410
    CMP #$1E                    ; D413
    BNE LD424                   ; D415
    LDA #$00                    ; D417
    STA $0861                   ; D419
    JMP LD424                   ; D41C
LD41F:
    LDA #$00                    ; D41F
    STA $0861                   ; D421
LD424:
    RTS                         ; D424
SettlePlayerAndStack:
; standing still: snaps player X to the column edge and Y to the higher of the two stack heights under it; then moves each filled cell with an empty cell below down one row
    LDA $0910                   ; D425
    BNE LD4A9                   ; D428
    LDA $0901                   ; D42A
    BNE LD4A9                   ; D42D
    LDA $0900                   ; D42F
    BNE LD4A9                   ; D432
    LDA $0905                   ; D434
    AND #$0F                    ; D437
    CMP #$0C                    ; D439
    BCC LD45D                   ; D43B
    LDA $0905                   ; D43D
    SEC                         ; D440
    SBC #$13                    ; D441
    JSR ShiftRight4             ; D443
    TAX                         ; D446
    LDA $0906                   ; D447
    CMP $0907,X                 ; D44A
    BEQ LD47E                   ; D44D
    LDA $0905                   ; D44F
    AND #$F0                    ; D452
    CLC                         ; D454
    ADC #$0B                    ; D455
    STA $0905                   ; D457
    JMP LD47E                   ; D45A
LD45D:
    CMP #$05                    ; D45D
    BCS LD47E                   ; D45F
    LDA $0905                   ; D461
    SEC                         ; D464
    SBC #$0D                    ; D465
    JSR ShiftRight4             ; D467
    TAX                         ; D46A
    LDA $0906                   ; D46B
    CMP $0907,X                 ; D46E
    BEQ LD47E                   ; D471
    LDA $0905                   ; D473
    AND #$F0                    ; D476
    CLC                         ; D478
    ADC #$04                    ; D479
    STA $0905                   ; D47B
LD47E:
    LDA $0905                   ; D47E
    SEC                         ; D481
    SBC #$13                    ; D482
    JSR ShiftRight4             ; D484
    TAX                         ; D487
    LDA $0907,X                 ; D488
    STA $B5                     ; D48B
    LDA $0905                   ; D48D
    SEC                         ; D490
    SBC #$0D                    ; D491
    JSR ShiftRight4             ; D493
    TAX                         ; D496
    LDA $0907,X                 ; D497
    CMP $B5                     ; D49A
    BCS LD4A4                   ; D49C
    STA $0906                   ; D49E
    JMP LD4A9                   ; D4A1
LD4A4:
    LDA $B5                     ; D4A4
    STA $0906                   ; D4A6
LD4A9:
    LDX #$00                    ; D4A9
LD4AB:
    LDA $0A00,X                 ; D4AB
    BNE LD4C4                   ; D4AE
    TXA                         ; D4B0
    CLC                         ; D4B1
    ADC #$09                    ; D4B2
    TAY                         ; D4B4
    LDA $0A00,Y                 ; D4B5
    BEQ LD4C4                   ; D4B8
    LDA #$00                    ; D4BA
    STA $0A00,Y                 ; D4BC
    LDA #$01                    ; D4BF
    STA $0A00,X                 ; D4C1
LD4C4:
    INX                         ; D4C4
    TXA                         ; D4C5
    CMP #$48                    ; D4C6
    BNE LD4AB                   ; D4C8
    RTS                         ; D4CA
UpdateItemPaletteFlash:
; while item type 1 is active: every 16 frames ($096F) swaps palette entries $0415/$0457 and $0454/$0474; else sets them to $19, $21, $0A, $11
    LDA $0861                   ; D4CB
    CMP #$01                    ; D4CE
    BNE LD506                   ; D4D0
    DEC $096F                   ; D4D2
    LDA $096F                   ; D4D5
    BNE LD51A                   ; D4D8
    LDA #$10                    ; D4DA
    STA $096F                   ; D4DC
    LDA $0415                   ; D4DF
    STA EVTConvert              ; D4E2
    LDA $0457                   ; D4E5
    STA $0415                   ; D4E8
    LDA EVTConvert              ; D4EB
    STA $0457                   ; D4EE
    LDA $0454                   ; D4F1
    STA EVTConvert              ; D4F4
    LDA $0474                   ; D4F7
    STA $0454                   ; D4FA
    LDA EVTConvert              ; D4FD
    STA $0474                   ; D500
    JMP LD51A                   ; D503
LD506:
    LDA #$19                    ; D506
    STA $0415                   ; D508
    LDA #$0A                    ; D50B
    STA $0454                   ; D50D
    LDA #$21                    ; D510
    STA $0457                   ; D512
    LDA #$11                    ; D515
    STA $0474                   ; D517
LD51A:
    RTS                         ; D51A
DrawPlayerSprites:
; the player sprite $0904 at $0905/$0906, and the sprites of $083C/$083D when set; called while ShowGameOver runs
    LDA #$05                    ; D51B
    STA Addr8000Bank            ; D51D
    JSR MapRom8000              ; D51F
    LDA $0904                   ; D522
    LDX $0905                   ; D525
    LDY $0906                   ; D528
    JSR DrawSpriteAt            ; D52B
    LDA $083C                   ; D52E
    BEQ LD545                   ; D531
    LDA #$05                    ; D533
    STA Addr8000Bank            ; D535
    JSR MapRom8000              ; D537
    LDA $0836                   ; D53A
    LDX $0834                   ; D53D
    LDY #$1F                    ; D540
    JSR DrawSpriteAt            ; D542
LD545:
    LDA $083D                   ; D545
    BEQ LD55C                   ; D548
    LDA #$05                    ; D54A
    STA Addr8000Bank            ; D54C
    JSR MapRom8000              ; D54E
    LDA $0837                   ; D551
    LDX $0835                   ; D554
    LDY #$1F                    ; D557
    JSR DrawSpriteAt            ; D559
LD55C:
    RTS                         ; D55C
CheckThrownCrateHitsFallingCrate:
; thrown crate within 14 px of a falling crate on both axes: both removed, burst $0877 = $18 at the falling crate's place
    LDX #$00                    ; D55D
LD55F:
    LDA $0AE0,X                 ; D55F
    BEQ LD5BA                   ; D562
    LDY #$00                    ; D564
LD566:
    LDA $0952,Y                 ; D566
    BEQ LD5B4                   ; D569
    LDA $0AE2,X                 ; D56B
    STA $BB                     ; D56E
    LDA $0917,Y                 ; D570
    STA $BC                     ; D573
    JSR AbsDifference           ; D575
    LDA $0869                   ; D578
    CMP #$0E                    ; D57B
    BCS LD5B4                   ; D57D
    LDA $0AE4,X                 ; D57F
    STA $BB                     ; D582
    LDA $0929,Y                 ; D584
    STA $BC                     ; D587
    JSR AbsDifference           ; D589
    LDA $0869                   ; D58C
    CMP #$0E                    ; D58F
    BCS LD5B4                   ; D591
    LDA #$18                    ; D593
    STA $0877                   ; D595
    LDA #$00                    ; D598
    STA $0AE0,X                 ; D59A
    STA $0952,Y                 ; D59D
    LDA $0929,Y                 ; D5A0
    STA $0876                   ; D5A3
    LDA $0917,Y                 ; D5A6
    STA $0875                   ; D5A9
    LDA #$26                    ; D5AC
    STA $0929,Y                 ; D5AE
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
    LDA $0877                   ; D5C1
    BEQ LD5E5                   ; D5C4
    DEC $0877                   ; D5C6
    LDA $0877                   ; D5C9
    AND #$18                    ; D5CC
    LSR A                       ; D5CE
    LSR A                       ; D5CF
    LSR A                       ; D5D0
    TAX                         ; D5D1
    LDA #$05                    ; D5D2
    STA Addr8000Bank            ; D5D4
    JSR MapRom8000              ; D5D6
    LDA LD760,X                 ; D5D9
    LDX $0875                   ; D5DC
    LDY $0876                   ; D5DF
    JSR DrawSpriteAt            ; D5E2
LD5E5:
    RTS                         ; D5E5
PushPlayerOutOfLeftCell:
; unless $0910: if the stack cell at player X-4, Y-21 is filled, player X + 2
    LDA $0910                   ; D5E6
    BNE LD609                   ; D5E9
    LDA $0905                   ; D5EB
    SEC                         ; D5EE
    SBC #$04                    ; D5EF
    STA $BB                     ; D5F1
    LDA $0906                   ; D5F3
    SEC                         ; D5F6
    SBC #$15                    ; D5F7
    STA $BC                     ; D5F9
    JSR GetCellAtPixel          ; D5FB
    LDA $0A00,Y                 ; D5FE
    BEQ LD609                   ; D601
    INC $0905                   ; D603
    INC $0905                   ; D606
LD609:
    RTS                         ; D609
PushPlayerOutOfRightCell:
; unless $0910: if the stack cell at player X+4, Y-21 is filled, player X - 2
    LDA $0910                   ; D60A
    BNE LD630                   ; D60D
    LDA $0905                   ; D60F
    CLC                         ; D612
    ADC #$04                    ; D613
    STA $BB                     ; D615
    LDA $0906                   ; D617
    SEC                         ; D61A
    SBC #$15                    ; D61B
    STA $BC                     ; D61D
    JSR GetCellAtPixel          ; D61F
    LDA $0A00,Y                 ; D622
    BEQ LD630                   ; D625
    LDA $5000                   ; D627
    DEC $0905                   ; D62A
    DEC $0905                   ; D62D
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
    LDA $BB                     ; D638
    SEC                         ; D63A
    SBC #$10                    ; D63B
    JSR ShiftRight4             ; D63D
    STA $B6                     ; D640
    LDA $BC                     ; D642
    SEC                         ; D644
    SBC #$18                    ; D645
    JSR ShiftRight4             ; D647
    TAY                         ; D64A
    LDA LD70F,Y                 ; D64B
    CLC                         ; D64E
    ADC $B6                     ; D64F
    TAY                         ; D651
    RTS                         ; D652
QueueBlockFrom0802:
; QueueScreenBlock with source $0804/$0805, destination $0802/$0803, size $0807 x $0806
    LDA $0804                   ; D653
    STA $04                     ; D656
    LDA $0805                   ; D658
    STA $05                     ; D65B
    LDA $0802                   ; D65D
    STA $02                     ; D660
    LDA $0803                   ; D662
    STA $03                     ; D665
    LDA $0807                   ; D667
    STA $06                     ; D66A
    LDA $0806                   ; D66C
    STA $07                     ; D66F
    JSR QueueScreenBlock        ; D671
    RTS                         ; D674
QueueBlockFrom0802Both:
; the same into both nametables (QueueScreenBlock and QueueScreenBlock_2)
    LDA $0804                   ; D675
    STA $04                     ; D678
    LDA $0805                   ; D67A
    STA $05                     ; D67D
    LDA $0802                   ; D67F
    STA $02                     ; D682
    LDA $0803                   ; D684
    STA $03                     ; D687
    LDA $0807                   ; D689
    STA $06                     ; D68C
    LDA $0806                   ; D68E
    STA $07                     ; D691
    JSR QueueScreenBlock        ; D693
    LDA $0804                   ; D696
    STA $04                     ; D699
    LDA $0805                   ; D69B
    STA $05                     ; D69E
    LDA $0802                   ; D6A0
    STA $02                     ; D6A3
    LDA $0803                   ; D6A5
    STA $03                     ; D6A8
    LDA $0807                   ; D6AA
    STA $06                     ; D6AD
    LDA $0806                   ; D6AF
    STA $07                     ; D6B2
    JSR QueueScreenBlock_2      ; D6B4
    RTS                         ; D6B7
AbsDifference:
; $0869 = |$BB - $BC|
    LDA $BB                     ; D6B8
    CMP $BC                     ; D6BA
    BCC LD6C7                   ; D6BC
    SEC                         ; D6BE
    SBC $BC                     ; D6BF
    STA $0869                   ; D6C1
    JMP LD6CF                   ; D6C4
LD6C7:
    LDA $BC                     ; D6C7
    SEC                         ; D6C9
    SBC $BB                     ; D6CA
    STA $0869                   ; D6CC
LD6CF:
    RTS                         ; D6CF
LD6D0:
    .byte $48,$50,$58,$60,$68,$60,$88
LD6D7:
    .byte $98,$90,$88,$80,$78,$40,$40
LD6DE:
    .byte $50,$4D,$4A,$47,$44,$02,$02
LD6E5:
    .byte $0C,$0D,$0E,$0F,$10,$0B,$0A,$00,$01,$02,$03,$04,$05,$06,$07,$08
    .byte $09
LD6F6:
    .byte $BB,$BA,$B9,$B8
LD6FA:
    .byte $1A,$19,$18
LD6FD:
    .byte $79,$78
LD6FF:
    .byte $D9,$D8
LD701:
    .byte $00,$05,$00,$00,$00,$00,$09
LD708:
    .byte $00,$01,$02,$03,$04,$07,$09
LD70F:
    .byte $5A,$51,$48,$3F,$36,$2D,$24,$1B,$12,$09,$00
LD71A:
    .byte $1D,$28,$12,$0A
LD71E:
    .byte $18,$28,$38,$49,$58,$68,$78,$88,$98,$18,$28,$38,$49,$58,$68,$78
    .byte $88,$98
LD730:
    .byte $0A,$0E
LD732:
    .byte $36,$39,$21,$2B
LD736:
    .byte $37,$3A,$20,$2A,$35,$38,$22,$2C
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
    .byte $44,$45,$46,$47
LD760:
    .byte $42,$41,$40
LD763:
    .addr LD76F                 ; D763
    .addr LD775                 ; D765
    .addr LD77B                 ; D767
LD769:
    .addr LD772                 ; D769
    .addr LD778                 ; D76B
    .addr LD77E                 ; D76D
LD76F:
    .byte $58,$98,$D8
LD772:
    .byte $00,$00,$00
LD775:
    .byte $42,$82,$C2
LD778:
    .byte $04,$04,$04
LD77B:
    .byte $42,$82,$C2
LD77E:
    .byte $05,$05,$05
LD781:
    .byte $C2,$CA,$C2,$CA
LD785:
    .byte $05,$05,$04,$04
LD789:
    .byte $1D,$1E,$1F
LD78C:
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
    .byte $03,$04,$04,$02,$02,$02,$02,$02,$01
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
    .byte $44,$46,$48,$4A,$4C,$4E,$50,$52,$02,$04,$06,$08,$0A,$0C,$0E,$10
    .byte $12
LD8BA:
    .incbin "baserom.bin", $31D8BA, $0746   ; 2% read by CPU
