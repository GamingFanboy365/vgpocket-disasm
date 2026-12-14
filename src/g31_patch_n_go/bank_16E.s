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
    STA $0808                   ; C1CB
    LDA #$04                    ; C1CE
    STA $0866                   ; C1D0
    JSR PlayGame                ; C1D3
    JMP RunGame                 ; C1D6
    .byte $60
PlayGame:
; while $086A is not 1: InitLevelState, PlayLevel, then adds 4 to $0866
    LDA $086A                   ; C1DA
    CMP #$01                    ; C1DD
    BNE LC206                   ; C1DF
    LDA #$00                    ; C1E1
    STA $086A                   ; C1E3
    STA $0833                   ; C1E6
    LDA RandomSeed              ; C1E9
    AND #$02                    ; C1EB
    STA $0808                   ; C1ED
    LDA #$01                    ; C1F0
    STA $0873                   ; C1F2
    STA $0874                   ; C1F5
    LDA #$00                    ; C1F8
    STA $0838                   ; C1FA
    STA $083A                   ; C1FD
    STA $0839                   ; C200
    STA $083B                   ; C203
LC206:
    JSR InitLevelState          ; C206
    JSR PlayLevel               ; C209
    LDA #$00                    ; C20C
    STA $085F                   ; C20E
    LDA $0866                   ; C211
    CLC                         ; C214
    ADC #$04                    ; C215
    STA $0866                   ; C217
    JMP PlayGame                ; C21A
    .byte $60
InitLevelState:
; cursor at ($80,$85), figures at ($80,$80) and ($80,$30), cells $0847/$0853, clock digits $0834-$0836 = 0/5/1 (150), clears the move and score flags
    LDA #$00                    ; C21E
    STA $0802                   ; C220
    LDA #$E6                    ; C223
    STA $0804                   ; C225
    LDA #$00                    ; C228
    STA $0805                   ; C22A
    LDA #$00                    ; C22D
    STA $0807                   ; C22F
    LDA #$80                    ; C232
    STA $0809                   ; C234
    LDA #$85                    ; C237
    STA $080A                   ; C239
    LDA #$00                    ; C23C
    STA $080B                   ; C23E
    LDA #$00                    ; C241
    STA $080C                   ; C243
    LDA #$04                    ; C246
    STA $080E                   ; C248
    LDA #$00                    ; C24B
    STA $081A                   ; C24D
    STA $081B                   ; C250
    STA $081C                   ; C253
    STA $0819                   ; C256
    LDA #$00                    ; C259
    STA $081F                   ; C25B
    STA $0820                   ; C25E
    LDA #$00                    ; C261
    STA $0815                   ; C263
    LDA #$80                    ; C266
    STA $0817                   ; C268
    LDA #$30                    ; C26B
    STA $0818                   ; C26D
    LDA #$80                    ; C270
    STA $0813                   ; C272
    LDA #$80                    ; C275
    STA $0814                   ; C277
    LDA #$02                    ; C27A
    STA $085E                   ; C27C
    STA $084B                   ; C27F
    LDA #$03                    ; C282
    STA $081E                   ; C284
    LDA #$02                    ; C287
    STA $0847                   ; C289
    STA $084A                   ; C28C
    LDA #$0C                    ; C28F
    STA $0853                   ; C291
    STA $0858                   ; C294
    LDA #$00                    ; C297
    STA $084E                   ; C299
    LDA #$11                    ; C29C
    STA $085B                   ; C29E
    LDA #$00                    ; C2A1
    STA $0848                   ; C2A3
    STA $0851                   ; C2A6
    LDA #$00                    ; C2A9
    STA $082A                   ; C2AB
    STA $082B                   ; C2AE
    LDA #$00                    ; C2B1
    STA $0850                   ; C2B3
    STA $0830                   ; C2B6
    LDA #$00                    ; C2B9
    STA $0834                   ; C2BB
    LDA #$05                    ; C2BE
    STA $0835                   ; C2C0
    LDA #$01                    ; C2C3
    STA $0836                   ; C2C5
    LDA #$00                    ; C2C8
    STA $0849                   ; C2CA
    LDA #$00                    ; C2CD
    STA $084C                   ; C2CF
    STA $084D                   ; C2D2
    STA $085C                   ; C2D5
    STA $085D                   ; C2D8
    LDA #$01                    ; C2DB
    STA $0863                   ; C2DD
    STA $0861                   ; C2E0
    STA $0862                   ; C2E3
    STA $0860                   ; C2E6
    LDA #$00                    ; C2E9
    STA $0864                   ; C2EB
    LDA #$00                    ; C2EE
    STA $0868                   ; C2F0
    STA $0877                   ; C2F3
    STA $0878                   ; C2F6
    STA $0879                   ; C2F9
    STA $0865                   ; C2FC
    STA $087A                   ; C2FF
    STA $0812                   ; C302
    RTS                         ; C305
PlayLevel:
; stage 0, sprite CHR and palettes, LoadAndDrawTileGrid; frame loop: A held TrySlideTileAtCursor, d-pad direction into $080B, cursor, figures, CheckFiguresTouch, Start PauseGame, CheckWalkerAtGate, DrawStatusDigits; ends when $085F = 1
    LDA #$00                    ; C306
    STA $58                     ; C308
    LDA #$00                    ; C30A
    STA $59                     ; C30C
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
    STA $B9                     ; C324
    JSR SetSpriteChrBanks       ; C326
    LDA #$47                    ; C329
    STA $04                     ; C32B
    LDA #$8A                    ; C32D
    STA $05                     ; C32F
    JSR LoadPaletteBlocks       ; C331
    JSR LoadAndDrawTileGrid     ; C334
    JSR EndFrameWithPalette     ; C337
    LDA #$00                    ; C33A
    STA $05CD                   ; C33C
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
    STA $080B                   ; C356
    JMP LC383                   ; C359
LC35C:
    LDA PadHeld                 ; C35C
    AND #$04                    ; C35E
    BEQ LC36A                   ; C360
    LDA #$02                    ; C362
    STA $080B                   ; C364
    JMP LC383                   ; C367
LC36A:
    LDA PadHeld                 ; C36A
    AND #$02                    ; C36C
    BEQ LC378                   ; C36E
    LDA #$03                    ; C370
    STA $080B                   ; C372
    JMP LC383                   ; C375
LC378:
    LDA PadHeld                 ; C378
    AND #$01                    ; C37A
    BEQ LC383                   ; C37C
    LDA #$04                    ; C37E
    STA $080B                   ; C380
LC383:
    JSR UpdateCursorMove        ; C383
    LDA #$05                    ; C386
    STA Addr8000Bank            ; C388
    JSR MapRom8000              ; C38A
    LDA #$22                    ; C38D
    LDX $0809                   ; C38F
    LDY $080A                   ; C392
    JSR DrawSpriteAt            ; C395
    JSR DrawWalker              ; C398
    JSR DrawSecondFigure        ; C39B
    JSR CheckFiguresTouch       ; C39E
    LDA $0873                   ; C3A1
    CMP #$00                    ; C3A4
    BNE LC3BA                   ; C3A6
    LDA #$05                    ; C3A8
    STA Addr8000Bank            ; C3AA
    JSR MapRom8000              ; C3AC
    LDA #$1B                    ; C3AF
    LDX $083C                   ; C3B1
    LDY $083D                   ; C3B4
    JSR DrawSpriteAt            ; C3B7
LC3BA:
    LDA $0874                   ; C3BA
    CMP #$00                    ; C3BD
    BNE LC3D3                   ; C3BF
    LDA #$05                    ; C3C1
    STA Addr8000Bank            ; C3C3
    JSR MapRom8000              ; C3C5
    LDA #$1F                    ; C3C8
    LDX $083F                   ; C3CA
    LDY EVTYPosiL               ; C3CD
    JSR DrawSpriteAt            ; C3D0
LC3D3:
    LDA #$00                    ; C3D3
    STA $080B                   ; C3D5
    LDA PadPressed              ; C3D8
    AND #$10                    ; C3DA
    BEQ LC3EB                   ; C3DC
    LDA #$FE                    ; C3DE
    STA $05CD                   ; C3E0
    JSR PauseGame               ; C3E3
    LDA #$00                    ; C3E6
    STA $05CD                   ; C3E8
LC3EB:
    JSR CheckWalkerAtGate       ; C3EB
    LDA $085F                   ; C3EE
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
    LDA $0817                   ; C406
    CMP $0813                   ; C409
    BCC LC41C                   ; C40C
    LDA $0817                   ; C40E
    SEC                         ; C411
    SBC $0813                   ; C412
    CMP #$0A                    ; C415
    BCC LC42A                   ; C417
    JMP LC462                   ; C419
LC41C:
    LDA $0813                   ; C41C
    SEC                         ; C41F
    SBC $0817                   ; C420
    CMP #$0A                    ; C423
    BCC LC42A                   ; C425
    JMP LC462                   ; C427
LC42A:
    LDA $0818                   ; C42A
    CMP $0814                   ; C42D
    BCC LC440                   ; C430
    LDA $0818                   ; C432
    SEC                         ; C435
    SBC $0814                   ; C436
    CMP #$05                    ; C439
    BCC LC44E                   ; C43B
    JMP LC462                   ; C43D
LC440:
    LDA $0814                   ; C440
    SEC                         ; C443
    SBC $0818                   ; C444
    CMP #$05                    ; C447
    BCC LC44E                   ; C449
    JMP LC462                   ; C44B
LC44E:
    LDA $0868                   ; C44E
    CMP #$00                    ; C451
    BNE LC45A                   ; C453
    LDA #$11                    ; C455
    STA $05CD                   ; C457
LC45A:
    LDA #$01                    ; C45A
    STA $0868                   ; C45C
    JMP LC467                   ; C45F
LC462:
    LDA #$00                    ; C462
    STA $0868                   ; C464
LC467:
    LDA $0868                   ; C467
    CMP #$00                    ; C46A
    BNE LC474                   ; C46C
    JSR StepWalker              ; C46E
    JMP LC4A1                   ; C471
LC474:
    INC $086D                   ; C474
    LDA $086D                   ; C477
    CMP #$04                    ; C47A
    BNE LC4A1                   ; C47C
    LDA #$00                    ; C47E
    STA $086D                   ; C480
    INC $0869                   ; C483
    LDA $0869                   ; C486
    CMP #$C0                    ; C489
    BCC LC490                   ; C48B
    JSR StepWalker              ; C48D
LC490:
    LDA $0869                   ; C490
    CMP #$F1                    ; C493
    BNE LC4A1                   ; C495
    LDA #$00                    ; C497
    STA $0869                   ; C499
    LDA #$00                    ; C49C
    STA $0868                   ; C49E
LC4A1:
    RTS                         ; C4A1
StepWalker:
; moves the figure at $0817/$0818 one step along the path of its cell; on entering a new cell updates $0847 by +-1/+-5 from $084C/$084D
    LDY $0847                   ; C4A2
    LDA $0600,Y                 ; C4A5
    STA $0848                   ; C4A8
    LDA $0852                   ; C4AB
    CMP #$01                    ; C4AE
    BNE LC4B5                   ; C4B0
    JMP LC4B8                   ; C4B2
LC4B5:
    JMP LC57B                   ; C4B5
LC4B8:
    LDA #$00                    ; C4B8
    STA $0852                   ; C4BA
    LDA #$00                    ; C4BD
    STA $084E                   ; C4BF
    LDA #$00                    ; C4C2
    STA $0849                   ; C4C4
    LDA $0847                   ; C4C7
    STA $084A                   ; C4CA
    LDA $084C                   ; C4CD
    CMP #$00                    ; C4D0
    BEQ LC4F0                   ; C4D2
    LDA $084C                   ; C4D4
    AND #$80                    ; C4D7
    BEQ LC4E7                   ; C4D9
    LDA $0847                   ; C4DB
    SEC                         ; C4DE
    SBC #$01                    ; C4DF
    STA $0847                   ; C4E1
    JMP LC4F0                   ; C4E4
LC4E7:
    LDA $0847                   ; C4E7
    CLC                         ; C4EA
    ADC #$01                    ; C4EB
    STA $0847                   ; C4ED
LC4F0:
    LDA $084D                   ; C4F0
    CMP #$00                    ; C4F3
    BEQ LC513                   ; C4F5
    LDA $084D                   ; C4F7
    AND #$80                    ; C4FA
    BEQ LC50A                   ; C4FC
    LDA $0847                   ; C4FE
    SEC                         ; C501
    SBC #$05                    ; C502
    STA $0847                   ; C504
    JMP LC513                   ; C507
LC50A:
    LDA $0847                   ; C50A
    CLC                         ; C50D
    ADC #$05                    ; C50E
    STA $0847                   ; C510
LC513:
    LDA #$00                    ; C513
    STA $084C                   ; C515
    STA $084D                   ; C518
    LDY $0847                   ; C51B
    LDA $0600,Y                 ; C51E
    STA $0848                   ; C521
    LDA $084F                   ; C524
    STA $082D                   ; C527
    LDA $0848                   ; C52A
    STA $081E                   ; C52D
    LDA $084A                   ; C530
    STA $082C                   ; C533
    LDA $0847                   ; C536
    STA $0827                   ; C539
    LDA $0850                   ; C53C
    STA $0821                   ; C53F
    LDA $0851                   ; C542
    STA $0822                   ; C545
    LDA $0817                   ; C548
    STA $081F                   ; C54B
    LDA $0818                   ; C54E
    STA $0820                   ; C551
    JSR CheckTileEntry          ; C554
    LDA $081F                   ; C557
    STA $0817                   ; C55A
    LDA $0820                   ; C55D
    STA $0818                   ; C560
    LDA $0827                   ; C563
    STA $0847                   ; C566
    LDA $082C                   ; C569
    STA $084A                   ; C56C
    LDA $0821                   ; C56F
    STA $0850                   ; C572
    LDA $0822                   ; C575
    STA $0851                   ; C578
LC57B:
    INC $0849                   ; C57B
    LDA $0849                   ; C57E
    CMP #$05                    ; C581
    BNE LC588                   ; C583
    JMP LC58B                   ; C585
LC588:
    JMP LC679                   ; C588
LC58B:
    LDA #$00                    ; C58B
    STA $0849                   ; C58D
    LDA $0848                   ; C590
    CMP #$05                    ; C593
    BNE LC5D0                   ; C595
    LDA $084B                   ; C597
    CMP #$01                    ; C59A
    BNE LC5A6                   ; C59C
    LDA #$06                    ; C59E
    STA $0848                   ; C5A0
    JMP LC5D0                   ; C5A3
LC5A6:
    LDA $084B                   ; C5A6
    CMP #$02                    ; C5A9
    BNE LC5B5                   ; C5AB
    LDA #$06                    ; C5AD
    STA $0848                   ; C5AF
    JMP LC5D0                   ; C5B2
LC5B5:
    LDA $084B                   ; C5B5
    CMP #$03                    ; C5B8
    BNE LC5C4                   ; C5BA
    LDA #$01                    ; C5BC
    STA $0848                   ; C5BE
    JMP LC5D0                   ; C5C1
LC5C4:
    LDA $084B                   ; C5C4
    CMP #$04                    ; C5C7
    BNE LC5D0                   ; C5C9
    LDA #$01                    ; C5CB
    STA $0848                   ; C5CD
LC5D0:
    LDA $0847                   ; C5D0
    STA $0827                   ; C5D3
    LDA $0848                   ; C5D6
    STA $081E                   ; C5D9
    LDA $0849                   ; C5DC
    STA $0828                   ; C5DF
    LDA $084A                   ; C5E2
    STA $082C                   ; C5E5
    LDA $084B                   ; C5E8
    STA $0824                   ; C5EB
    LDA $0817                   ; C5EE
    STA $081F                   ; C5F1
    LDA $0818                   ; C5F4
    STA $0820                   ; C5F7
    LDA $084E                   ; C5FA
    STA $0823                   ; C5FD
    LDA $084F                   ; C600
    STA $082D                   ; C603
    LDA $0850                   ; C606
    STA $0821                   ; C609
    INC $0851                   ; C60C
    LDA $0852                   ; C60F
    STA $0829                   ; C612
    LDA $0851                   ; C615
    STA $0822                   ; C618
    JSR StepFigureOnTile        ; C61B
    LDA $0822                   ; C61E
    STA $0851                   ; C621
    LDA $0827                   ; C624
    STA $0847                   ; C627
    LDA $081E                   ; C62A
    STA $0848                   ; C62D
    STA $0828                   ; C630
    LDA $0849                   ; C633
    LDA $082C                   ; C636
    STA $084A                   ; C639
    LDA $0824                   ; C63C
    STA $084B                   ; C63F
    LDA $081F                   ; C642
    STA $0817                   ; C645
    LDA $0820                   ; C648
    STA $0818                   ; C64B
    LDA $082A                   ; C64E
    STA $084C                   ; C651
    LDA $082B                   ; C654
    STA $084D                   ; C657
    LDA $0823                   ; C65A
    STA $084E                   ; C65D
    LDA $082D                   ; C660
    STA $084F                   ; C663
    LDA $0821                   ; C666
    STA $0850                   ; C669
    LDA $0829                   ; C66C
    STA $0852                   ; C66F
    LDA $0851                   ; C672
    CMP #$0F                    ; C675
    BNE LC679                   ; C677
LC679:
    LDY $0853                   ; C679
    LDA $0600,Y                 ; C67C
    STA $0854                   ; C67F
    LDA $0855                   ; C682
    CMP #$01                    ; C685
    BNE LC68C                   ; C687
    JMP LC68F                   ; C689
LC68C:
    JMP LC752                   ; C68C
LC68F:
    LDA #$00                    ; C68F
    STA $0855                   ; C691
    LDA #$00                    ; C694
    STA $0856                   ; C696
    LDA #$00                    ; C699
    STA $0857                   ; C69B
    LDA $0853                   ; C69E
    STA $0858                   ; C6A1
    LDA $085C                   ; C6A4
    CMP #$00                    ; C6A7
    BEQ LC6C7                   ; C6A9
    LDA $085C                   ; C6AB
    AND #$80                    ; C6AE
    BEQ LC6BE                   ; C6B0
    LDA $0853                   ; C6B2
    SEC                         ; C6B5
    SBC #$01                    ; C6B6
    STA $0853                   ; C6B8
    JMP LC6C7                   ; C6BB
LC6BE:
    LDA $0853                   ; C6BE
    CLC                         ; C6C1
    ADC #$01                    ; C6C2
    STA $0853                   ; C6C4
LC6C7:
    LDA $085D                   ; C6C7
    CMP #$00                    ; C6CA
    BEQ LC6EA                   ; C6CC
    LDA $085D                   ; C6CE
    AND #$80                    ; C6D1
    BEQ LC6E1                   ; C6D3
    LDA $0853                   ; C6D5
    SEC                         ; C6D8
    SBC #$05                    ; C6D9
    STA $0853                   ; C6DB
    JMP LC6EA                   ; C6DE
LC6E1:
    LDA $0853                   ; C6E1
    CLC                         ; C6E4
    ADC #$05                    ; C6E5
    STA $0853                   ; C6E7
LC6EA:
    LDA #$00                    ; C6EA
    STA $085C                   ; C6EC
    STA $085D                   ; C6EF
    LDY $0853                   ; C6F2
    LDA $0600,Y                 ; C6F5
    STA $0854                   ; C6F8
    LDA $0859                   ; C6FB
    STA $082D                   ; C6FE
    LDA $0854                   ; C701
    STA $081E                   ; C704
    LDA $0858                   ; C707
    STA $082C                   ; C70A
    LDA $0853                   ; C70D
    STA $0827                   ; C710
    LDA $085A                   ; C713
    STA $0821                   ; C716
    LDA $085B                   ; C719
    STA $0822                   ; C71C
    LDA $0813                   ; C71F
    STA $081F                   ; C722
    LDA $0814                   ; C725
    STA $0820                   ; C728
    JSR CheckTileEntry          ; C72B
    LDA $081F                   ; C72E
    STA $0813                   ; C731
    LDA $0820                   ; C734
    STA $0814                   ; C737
    LDA $0827                   ; C73A
    STA $0853                   ; C73D
    LDA $082C                   ; C740
    STA $0858                   ; C743
    LDA $0821                   ; C746
    STA $085A                   ; C749
    LDA $0822                   ; C74C
    STA $085B                   ; C74F
LC752:
    INC $0857                   ; C752
    LDA $0857                   ; C755
    CMP #$05                    ; C758
    BNE LC75F                   ; C75A
    JMP LC762                   ; C75C
LC75F:
    JMP LC86C                   ; C75F
LC762:
    LDA #$00                    ; C762
    STA $0857                   ; C764
    LDA $0854                   ; C767
    CMP #$05                    ; C76A
    BNE LC7A7                   ; C76C
    LDA $085E                   ; C76E
    CMP #$01                    ; C771
    BNE LC77D                   ; C773
    LDA #$06                    ; C775
    STA $0854                   ; C777
    JMP LC7A7                   ; C77A
LC77D:
    LDA $085E                   ; C77D
    CMP #$02                    ; C780
    BNE LC78C                   ; C782
    LDA #$06                    ; C784
    STA $0854                   ; C786
    JMP LC7A7                   ; C789
LC78C:
    LDA $085E                   ; C78C
    CMP #$03                    ; C78F
    BNE LC79B                   ; C791
    LDA #$01                    ; C793
    STA $0854                   ; C795
    JMP LC7A7                   ; C798
LC79B:
    LDA $085E                   ; C79B
    CMP #$04                    ; C79E
    BNE LC7A7                   ; C7A0
    LDA #$01                    ; C7A2
    STA $0854                   ; C7A4
LC7A7:
    LDA $0853                   ; C7A7
    STA $0827                   ; C7AA
    LDA $0854                   ; C7AD
    STA $081E                   ; C7B0
    LDA $0857                   ; C7B3
    STA $0828                   ; C7B6
    LDA $0858                   ; C7B9
    STA $082C                   ; C7BC
    LDA $085E                   ; C7BF
    STA $0824                   ; C7C2
    LDA $0813                   ; C7C5
    STA $081F                   ; C7C8
    LDA $0814                   ; C7CB
    STA $0820                   ; C7CE
    LDA $0856                   ; C7D1
    STA $0823                   ; C7D4
    LDA $0859                   ; C7D7
    STA $082D                   ; C7DA
    LDA $085A                   ; C7DD
    STA $0821                   ; C7E0
    INC $085B                   ; C7E3
    LDA $0855                   ; C7E6
    STA $0829                   ; C7E9
    LDA $085B                   ; C7EC
    STA $0822                   ; C7EF
    LDA $0873                   ; C7F2
    STA $0875                   ; C7F5
    LDA $0874                   ; C7F8
    STA $0876                   ; C7FB
    LDA #$01                    ; C7FE
    STA $0873                   ; C800
    STA $0874                   ; C803
    JSR StepFigureOnTile        ; C806
    LDA $0875                   ; C809
    STA $0873                   ; C80C
    LDA $0876                   ; C80F
    STA $0874                   ; C812
    LDA $0822                   ; C815
    STA $085B                   ; C818
    LDA $0827                   ; C81B
    STA $0853                   ; C81E
    LDA $081E                   ; C821
    STA $0854                   ; C824
    STA $0828                   ; C827
    LDA $0857                   ; C82A
    LDA $082C                   ; C82D
    STA $0858                   ; C830
    LDA $0824                   ; C833
    STA $085E                   ; C836
    STA $0843                   ; C839
    LDA $081F                   ; C83C
    STA $0813                   ; C83F
    LDA $0820                   ; C842
    STA $0814                   ; C845
    LDA $082A                   ; C848
    STA $085C                   ; C84B
    LDA $082B                   ; C84E
    STA $085D                   ; C851
    LDA $0823                   ; C854
    STA $0856                   ; C857
    LDA $082D                   ; C85A
    STA $0859                   ; C85D
    LDA $0821                   ; C860
    STA $085A                   ; C863
    LDA $0829                   ; C866
    STA $0855                   ; C869
LC86C:
    RTS                         ; C86C
CheckTileEntry:
; on a figure's working copy ($081E-$082D): tile type $081E against the list of tiles open from entry side $082D (tables $D71E, $D723, $D728, $D72E); not open: TurnFigureBack; open: path half $0821 (for some tiles by position $081F)
    LDA $082D                   ; C86D
    CMP #$00                    ; C870
    BNE LC897                   ; C872
    LDA #$04                    ; C874
    STA $082E                   ; C876
LC879:
    LDY $082E                   ; C879
    LDA LD71E,Y                 ; C87C
    CMP $081E                   ; C87F
    BEQ LC88F                   ; C882
    DEC $082E                   ; C884
    BNE LC879                   ; C887
    JSR TurnFigureBack          ; C889
    JMP LC963                   ; C88C
LC88F:
    LDA #$01                    ; C88F
    STA $0821                   ; C891
    JMP LC963                   ; C894
LC897:
    LDA $082D                   ; C897
    CMP #$01                    ; C89A
    BNE LC8C1                   ; C89C
    LDA #$04                    ; C89E
    STA $082E                   ; C8A0
LC8A3:
    LDY $082E                   ; C8A3
    LDA LD723,Y                 ; C8A6
    CMP $081E                   ; C8A9
    BEQ LC8B9                   ; C8AC
    DEC $082E                   ; C8AE
    BNE LC8A3                   ; C8B1
    JSR TurnFigureBack          ; C8B3
    JMP LC963                   ; C8B6
LC8B9:
    LDA #$00                    ; C8B9
    STA $0821                   ; C8BB
    JMP LC963                   ; C8BE
LC8C1:
    LDA $082D                   ; C8C1
    CMP #$02                    ; C8C4
    BNE LC916                   ; C8C6
    LDA #$05                    ; C8C8
    STA $082E                   ; C8CA
LC8CD:
    LDY $082E                   ; C8CD
    LDA LD728,Y                 ; C8D0
    CMP $081E                   ; C8D3
    BEQ LC8E3                   ; C8D6
    DEC $082E                   ; C8D8
    BNE LC8CD                   ; C8DB
    JSR TurnFigureBack          ; C8DD
    JMP LC963                   ; C8E0
LC8E3:
    LDA $081F                   ; C8E3
    CMP #$35                    ; C8E6
    BCS LC8F0                   ; C8E8
    JSR TurnFigureBack          ; C8EA
    JMP LC963                   ; C8ED
LC8F0:
    LDA $081E                   ; C8F0
    CMP #$02                    ; C8F3
    BNE LC8FF                   ; C8F5
    LDA #$00                    ; C8F7
    STA $0821                   ; C8F9
    JMP LC963                   ; C8FC
LC8FF:
    LDA $081E                   ; C8FF
    CMP #$08                    ; C902
    BNE LC90E                   ; C904
    LDA #$00                    ; C906
    STA $0821                   ; C908
    JMP LC963                   ; C90B
LC90E:
    LDA #$01                    ; C90E
    STA $0821                   ; C910
    JMP LC963                   ; C913
LC916:
    LDA $082D                   ; C916
    CMP #$03                    ; C919
    BNE LC963                   ; C91B
    LDA #$05                    ; C91D
    STA $082E                   ; C91F
LC922:
    LDY $082E                   ; C922
    LDA LD72E,Y                 ; C925
    CMP $081E                   ; C928
    BEQ LC938                   ; C92B
    DEC $082E                   ; C92D
    BNE LC922                   ; C930
    JSR TurnFigureBack          ; C932
    JMP LC963                   ; C935
LC938:
    LDA $082D                   ; C938
    CMP #$03                    ; C93B
    BNE LC94C                   ; C93D
    LDA $081F                   ; C93F
    CMP #$CF                    ; C942
    BCC LC94C                   ; C944
    JSR TurnFigureBack          ; C946
    JMP LC963                   ; C949
LC94C:
    LDA $081E                   ; C94C
    CMP #$07                    ; C94F
    BNE LC95B                   ; C951
    LDA #$01                    ; C953
    STA $0821                   ; C955
    JMP LC963                   ; C958
LC95B:
    LDA #$00                    ; C95B
    STA $0821                   ; C95D
    JMP LC963                   ; C960
LC963:
    RTS                         ; C963
TurnFigureBack:
; flips the path half $0821, cell $0827 = previous cell $082C, step count $0822 = 0
    LDA $0821                   ; C964
    EOR #$01                    ; C967
    STA $0821                   ; C969
    LDA $082C                   ; C96C
    STA $0827                   ; C96F
    LDA #$00                    ; C972
    STA $0822                   ; C974
    RTS                         ; C977
StepFigureOnTile:
; working copy: $0823 = 1 after step $11, at step $20 the count restarts and $0829 = 1; then moves $081F/$0820 one pixel along the path of tile type $081E (half $0821), setting direction $0824, cell step $082A/$082B and exit side $082D
    LDA $0822                   ; C978
    CMP #$11                    ; C97B
    BCC LC995                   ; C97D
    LDA #$01                    ; C97F
    STA $0823                   ; C981
    LDA $0822                   ; C984
    CMP #$20                    ; C987
    BNE LC995                   ; C989
    LDA #$00                    ; C98B
    STA $0822                   ; C98D
    LDA #$01                    ; C990
    STA $0829                   ; C992
LC995:
    LDA $081E                   ; C995
    CMP #$01                    ; C998
    BNE LC9D7                   ; C99A
    LDA $0821                   ; C99C
    CMP #$00                    ; C99F
    BNE LC9BD                   ; C9A1
    LDA #$04                    ; C9A3
    STA $0824                   ; C9A5
    INC $081F                   ; C9A8
    LDA #$01                    ; C9AB
    STA $082A                   ; C9AD
    LDA #$00                    ; C9B0
    STA $082B                   ; C9B2
    LDA #$03                    ; C9B5
    STA $082D                   ; C9B7
    JMP StepFigureOnTileDone    ; C9BA
LC9BD:
    DEC $081F                   ; C9BD
    LDA #$03                    ; C9C0
    STA $0824                   ; C9C2
    LDA #$81                    ; C9C5
    STA $082A                   ; C9C7
    LDA #$00                    ; C9CA
    STA $082B                   ; C9CC
    LDA #$02                    ; C9CF
    STA $082D                   ; C9D1
    JMP StepFigureOnTileDone    ; C9D4
LC9D7:
    LDA $081E                   ; C9D7
    CMP #$02                    ; C9DA
    BNE LCA3D                   ; C9DC
    LDA $0821                   ; C9DE
    CMP #$00                    ; C9E1
    BNE LCA11                   ; C9E3
    LDA $0823                   ; C9E5
    CMP #$00                    ; C9E8
    BNE LC9F7                   ; C9EA
    DEC $081F                   ; C9EC
    LDA #$03                    ; C9EF
    STA $0824                   ; C9F1
    JMP StepFigureOnTileDone    ; C9F4
LC9F7:
    LDA #$02                    ; C9F7
    STA $0824                   ; C9F9
    INC $0820                   ; C9FC
    LDA #$00                    ; C9FF
    STA $082A                   ; CA01
    LDA #$01                    ; CA04
    STA $082B                   ; CA06
    LDA #$01                    ; CA09
    STA $082D                   ; CA0B
    JMP StepFigureOnTileDone    ; CA0E
LCA11:
    LDA $0823                   ; CA11
    CMP #$00                    ; CA14
    BNE LCA23                   ; CA16
    LDA #$01                    ; CA18
    STA $0824                   ; CA1A
    DEC $0820                   ; CA1D
    JMP StepFigureOnTileDone    ; CA20
LCA23:
    LDA #$04                    ; CA23
    STA $0824                   ; CA25
    INC $081F                   ; CA28
    LDA #$01                    ; CA2B
    STA $082A                   ; CA2D
    LDA #$00                    ; CA30
    STA $082B                   ; CA32
    LDA #$03                    ; CA35
    STA $082D                   ; CA37
    JMP StepFigureOnTileDone    ; CA3A
LCA3D:
    LDA $081E                   ; CA3D
    CMP #$03                    ; CA40
    BNE LCAA3                   ; CA42
    LDA $0821                   ; CA44
    CMP #$00                    ; CA47
    BNE LCA77                   ; CA49
    LDA $0823                   ; CA4B
    CMP #$00                    ; CA4E
    BNE LCA5D                   ; CA50
    INC $0820                   ; CA52
    LDA #$02                    ; CA55
    STA $0824                   ; CA57
    JMP StepFigureOnTileDone    ; CA5A
LCA5D:
    INC $081F                   ; CA5D
    LDA #$04                    ; CA60
    STA $0824                   ; CA62
    LDA #$01                    ; CA65
    STA $082A                   ; CA67
    LDA #$00                    ; CA6A
    STA $082B                   ; CA6C
    LDA #$03                    ; CA6F
    STA $082D                   ; CA71
    JMP StepFigureOnTileDone    ; CA74
LCA77:
    LDA $0823                   ; CA77
    CMP #$00                    ; CA7A
    BNE LCA89                   ; CA7C
    DEC $081F                   ; CA7E
    LDA #$03                    ; CA81
    STA $0824                   ; CA83
    JMP StepFigureOnTileDone    ; CA86
LCA89:
    DEC $0820                   ; CA89
    LDA #$01                    ; CA8C
    STA $0824                   ; CA8E
    LDA #$00                    ; CA91
    STA $082A                   ; CA93
    LDA #$81                    ; CA96
    STA $082B                   ; CA98
    LDA #$00                    ; CA9B
    STA $082D                   ; CA9D
    JMP StepFigureOnTileDone    ; CAA0
LCAA3:
    LDA $081E                   ; CAA3
    CMP #$04                    ; CAA6
    BNE LCB09                   ; CAA8
    LDA $0821                   ; CAAA
    CMP #$00                    ; CAAD
    BNE LCADD                   ; CAAF
    LDA $0823                   ; CAB1
    CMP #$00                    ; CAB4
    BNE LCAC3                   ; CAB6
    INC $081F                   ; CAB8
    LDA #$04                    ; CABB
    STA $0824                   ; CABD
    JMP StepFigureOnTileDone    ; CAC0
LCAC3:
    INC $0820                   ; CAC3
    LDA #$02                    ; CAC6
    STA $0824                   ; CAC8
    LDA #$00                    ; CACB
    STA $082A                   ; CACD
    LDA #$01                    ; CAD0
    STA $082B                   ; CAD2
    LDA #$01                    ; CAD5
    STA $082D                   ; CAD7
    JMP StepFigureOnTileDone    ; CADA
LCADD:
    LDA $0823                   ; CADD
    CMP #$00                    ; CAE0
    BNE LCAEF                   ; CAE2
    DEC $0820                   ; CAE4
    LDA #$01                    ; CAE7
    STA $0824                   ; CAE9
    JMP StepFigureOnTileDone    ; CAEC
LCAEF:
    DEC $081F                   ; CAEF
    LDA #$03                    ; CAF2
    STA $0824                   ; CAF4
    LDA #$81                    ; CAF7
    STA $082A                   ; CAF9
    LDA #$00                    ; CAFC
    STA $082B                   ; CAFE
    LDA #$02                    ; CB01
    STA $082D                   ; CB03
    JMP StepFigureOnTileDone    ; CB06
LCB09:
    LDA $081E                   ; CB09
    CMP #$05                    ; CB0C
    BNE LCB13                   ; CB0E
    JMP StepFigureOnTileDone    ; CB10
LCB13:
    LDA $081E                   ; CB13
    CMP #$06                    ; CB16
    BNE LCB55                   ; CB18
    LDA $0821                   ; CB1A
    CMP #$00                    ; CB1D
    BNE LCB3B                   ; CB1F
    INC $0820                   ; CB21
    LDA #$02                    ; CB24
    STA $0824                   ; CB26
    LDA #$00                    ; CB29
    STA $082A                   ; CB2B
    LDA #$01                    ; CB2E
    STA $082B                   ; CB30
    LDA #$01                    ; CB33
    STA $082D                   ; CB35
    JMP StepFigureOnTileDone    ; CB38
LCB3B:
    DEC $0820                   ; CB3B
    LDA #$01                    ; CB3E
    STA $0824                   ; CB40
    LDA #$00                    ; CB43
    STA $082A                   ; CB45
    LDA #$81                    ; CB48
    STA $082B                   ; CB4A
    LDA #$00                    ; CB4D
    STA $082D                   ; CB4F
    JMP StepFigureOnTileDone    ; CB52
LCB55:
    LDA $081E                   ; CB55
    CMP #$07                    ; CB58
    BNE LCBBB                   ; CB5A
    LDA $0821                   ; CB5C
    CMP #$00                    ; CB5F
    BNE LCB8F                   ; CB61
    LDA $0823                   ; CB63
    CMP #$00                    ; CB66
    BNE LCB75                   ; CB68
    INC $0820                   ; CB6A
    LDA #$02                    ; CB6D
    STA $0824                   ; CB6F
    JMP StepFigureOnTileDone    ; CB72
LCB75:
    DEC $081F                   ; CB75
    LDA #$03                    ; CB78
    STA $0824                   ; CB7A
    LDA #$81                    ; CB7D
    STA $082A                   ; CB7F
    LDA #$00                    ; CB82
    STA $082B                   ; CB84
    LDA #$02                    ; CB87
    STA $082D                   ; CB89
    JMP StepFigureOnTileDone    ; CB8C
LCB8F:
    LDA $0823                   ; CB8F
    CMP #$00                    ; CB92
    BNE LCBA1                   ; CB94
    INC $081F                   ; CB96
    LDA #$04                    ; CB99
    STA $0824                   ; CB9B
    JMP StepFigureOnTileDone    ; CB9E
LCBA1:
    DEC $0820                   ; CBA1
    LDA #$01                    ; CBA4
    STA $0824                   ; CBA6
    LDA #$00                    ; CBA9
    STA $082A                   ; CBAB
    LDA #$81                    ; CBAE
    STA $082B                   ; CBB0
    LDA #$00                    ; CBB3
    STA $082D                   ; CBB5
    JMP StepFigureOnTileDone    ; CBB8
LCBBB:
    LDA $081E                   ; CBBB
    CMP #$08                    ; CBBE
    BNE LCC02                   ; CBC0
    LDA $0823                   ; CBC2
    CMP #$00                    ; CBC5
    BNE LCBD4                   ; CBC7
    DEC $081F                   ; CBC9
    LDA #$03                    ; CBCC
    STA $0824                   ; CBCE
    JMP StepFigureOnTileDone    ; CBD1
LCBD4:
    INC $081F                   ; CBD4
    LDA #$04                    ; CBD7
    STA $0824                   ; CBD9
    LDA #$01                    ; CBDC
    STA $082A                   ; CBDE
    LDA #$00                    ; CBE1
    STA $082B                   ; CBE3
    LDA #$03                    ; CBE6
    STA $082D                   ; CBE8
    LDA $0873                   ; CBEB
    CMP #$00                    ; CBEE
    BNE LCBFF                   ; CBF0
    LDA #$01                    ; CBF2
    STA $0873                   ; CBF4
    LDA #$12                    ; CBF7
    STA $05CD                   ; CBF9
    INC $0864                   ; CBFC
LCBFF:
; data region $2DCBFF-$2DCBFF (code): code reachable from executed code but not decoded: INC fall-through at $CBFC, reached by BNE at $CB5A
    .byte $4C,$49
; data region $2DCC01-$2DCC01 (code): code reachable from executed code but not decoded: INC fall-through at $CBFC, reached by BNE at $CB5A
    .byte $CC
LCC02:
    LDA $081E                   ; CC02
    CMP #$09                    ; CC05
    BNE StepFigureOnTileDone    ; CC07
    LDA $0823                   ; CC09
    CMP #$00                    ; CC0C
    BNE LCC1B                   ; CC0E
    INC $081F                   ; CC10
    LDA #$04                    ; CC13
    STA $0824                   ; CC15
    JMP StepFigureOnTileDone    ; CC18
LCC1B:
    DEC $081F                   ; CC1B
    LDA #$03                    ; CC1E
    STA $0824                   ; CC20
    LDA #$81                    ; CC23
    STA $082A                   ; CC25
    LDA #$00                    ; CC28
    STA $082B                   ; CC2A
    LDA #$02                    ; CC2D
    STA $082D                   ; CC2F
    LDA $0874                   ; CC32
    CMP #$00                    ; CC35
    BNE LCC46                   ; CC37
    LDA #$01                    ; CC39
    STA $0874                   ; CC3B
    LDA #$12                    ; CC3E
    STA $05CD                   ; CC40
    INC $0864                   ; CC43
LCC46:
    JMP StepFigureOnTileDone    ; CC46
StepFigureOnTileDone:
; the RTS that ends StepFigureOnTile; its per-tile-type branches jump here (JMPs from $C9BA, $C9D4, $C9F4, $CA0E, $CA20)
    RTS                         ; CC49
DrawWalker:
; animation frame $0844 (0-3, every 10 frames) and sprite by direction $084B at $0817/$0818; a different two-frame animation once $0868 is set
    LDA $0868                   ; CC4A
    CMP #$00                    ; CC4D
    BEQ LCC54                   ; CC4F
    JMP LCCE9                   ; CC51
LCC54:
    INC $0845                   ; CC54
    LDA $0845                   ; CC57
    CMP #$0A                    ; CC5A
    BNE LCC72                   ; CC5C
    LDA #$00                    ; CC5E
    STA $0845                   ; CC60
    INC $0844                   ; CC63
    LDA $0844                   ; CC66
    CMP #$04                    ; CC69
    BNE LCC72                   ; CC6B
    LDA #$00                    ; CC6D
    STA $0844                   ; CC6F
LCC72:
    LDA $084B                   ; CC72
    CMP #$01                    ; CC75
    BNE LCC8F                   ; CC77
    LDA #$05                    ; CC79
    STA Addr8000Bank            ; CC7B
    JSR MapRom8000              ; CC7D
    LDY $0844                   ; CC80
    LDA LD74C,Y                 ; CC83
    LDX $0817                   ; CC86
    LDY $0818                   ; CC89
    JSR DrawSpriteAt            ; CC8C
LCC8F:
    LDA $084B                   ; CC8F
    CMP #$02                    ; CC92
    BNE LCCAC                   ; CC94
    LDA #$05                    ; CC96
    STA Addr8000Bank            ; CC98
    JSR MapRom8000              ; CC9A
    LDY $0844                   ; CC9D
    LDA LD750,Y                 ; CCA0
    LDX $0817                   ; CCA3
    LDY $0818                   ; CCA6
    JSR DrawSpriteAt            ; CCA9
LCCAC:
    LDA $084B                   ; CCAC
    CMP #$03                    ; CCAF
    BNE LCCC9                   ; CCB1
    LDA #$05                    ; CCB3
    STA Addr8000Bank            ; CCB5
    JSR MapRom8000              ; CCB7
    LDY $0844                   ; CCBA
    LDA LD754,Y                 ; CCBD
    LDX $0817                   ; CCC0
    LDY $0818                   ; CCC3
    JSR DrawSpriteAt            ; CCC6
LCCC9:
    LDA $084B                   ; CCC9
    CMP #$04                    ; CCCC
    BNE LCCE6                   ; CCCE
    LDA #$05                    ; CCD0
    STA Addr8000Bank            ; CCD2
    JSR MapRom8000              ; CCD4
    LDY $0844                   ; CCD7
    LDA LD758,Y                 ; CCDA
    LDX $0817                   ; CCDD
    LDY $0818                   ; CCE0
    JSR DrawSpriteAt            ; CCE3
LCCE6:
    JMP LCD85                   ; CCE6
LCCE9:
    INC $086E                   ; CCE9
    LDA $086E                   ; CCEC
    CMP #$10                    ; CCEF
    BNE LCD00                   ; CCF1
    LDA #$00                    ; CCF3
    STA LCD00                   ; CCF5
    LDA $0844                   ; CCF8
    EOR #$01                    ; CCFB
    STA $0844                   ; CCFD
LCD00:
    LDA $084B                   ; CD00
    CMP #$04                    ; CD03
    BNE LCD20                   ; CD05
    LDA #$05                    ; CD07
    STA Addr8000Bank            ; CD09
    JSR MapRom8000              ; CD0B
    LDY $0844                   ; CD0E
    LDA LD75C,Y                 ; CD11
    LDX $0817                   ; CD14
    LDY $0818                   ; CD17
    JSR DrawSpriteAt            ; CD1A
    JMP LCD85                   ; CD1D
LCD20:
    LDA $084B                   ; CD20
    CMP #$03                    ; CD23
    BNE LCD40                   ; CD25
    LDA #$05                    ; CD27
    STA Addr8000Bank            ; CD29
    JSR MapRom8000              ; CD2B
    LDY $0844                   ; CD2E
    LDA LD760,Y                 ; CD31
    LDX $0817                   ; CD34
    LDY $0818                   ; CD37
    JSR DrawSpriteAt            ; CD3A
    JMP LCD85                   ; CD3D
LCD40:
    LDA $084B                   ; CD40
    CMP #$02                    ; CD43
    BNE LCD64                   ; CD45
    LDA #$05                    ; CD47
    STA Addr8000Bank            ; CD49
    JSR MapRom8000              ; CD4B
    LDA $0817                   ; CD4E
    SEC                         ; CD51
    SBC #$05                    ; CD52
    TAX                         ; CD54
    LDY $0844                   ; CD55
    LDA LD75C,Y                 ; CD58
    LDY $0818                   ; CD5B
    JSR DrawSpriteAt            ; CD5E
    JMP LCD85                   ; CD61
LCD64:
    LDA $084B                   ; CD64
    CMP #$01                    ; CD67
    BNE LCD85                   ; CD69
    LDA #$05                    ; CD6B
    STA Addr8000Bank            ; CD6D
    JSR MapRom8000              ; CD6F
    LDA $0817                   ; CD72
    CLC                         ; CD75
    ADC #$04                    ; CD76
    TAX                         ; CD78
    LDY $0844                   ; CD79
    LDA LD760,Y                 ; CD7C
    LDY $0818                   ; CD7F
    JSR DrawSpriteAt            ; CD82
LCD85:
    RTS                         ; CD85
DrawSecondFigure:
; animation frame $0846 (0-3, every 10 frames) and sprite by direction $085E at $0813/$0814; a different animation once $0868 is set
    LDA $0868                   ; CD86
    CMP #$00                    ; CD89
    BEQ LCD90                   ; CD8B
    JMP LCE25                   ; CD8D
LCD90:
    INC $081D                   ; CD90
    LDA $081D                   ; CD93
    CMP #$0A                    ; CD96
    BNE LCDAE                   ; CD98
    LDA #$00                    ; CD9A
    STA $081D                   ; CD9C
    INC $0846                   ; CD9F
    LDA $0846                   ; CDA2
    CMP #$04                    ; CDA5
    BNE LCDAE                   ; CDA7
    LDA #$00                    ; CDA9
    STA $0846                   ; CDAB
LCDAE:
    LDA $085E                   ; CDAE
    CMP #$01                    ; CDB1
    BNE LCDCB                   ; CDB3
    LDA #$05                    ; CDB5
    STA Addr8000Bank            ; CDB7
    JSR MapRom8000              ; CDB9
    LDY $0846                   ; CDBC
    LDA LD734,Y                 ; CDBF
    LDX $0813                   ; CDC2
    LDY $0814                   ; CDC5
    JSR DrawSpriteAt            ; CDC8
LCDCB:
    LDA $085E                   ; CDCB
    CMP #$02                    ; CDCE
    BNE LCDE8                   ; CDD0
    LDA #$05                    ; CDD2
    STA Addr8000Bank            ; CDD4
    JSR MapRom8000              ; CDD6
    LDY $0846                   ; CDD9
    LDA LD738,Y                 ; CDDC
    LDX $0813                   ; CDDF
    LDY $0814                   ; CDE2
    JSR DrawSpriteAt            ; CDE5
LCDE8:
    LDA $085E                   ; CDE8
    CMP #$03                    ; CDEB
    BNE LCE05                   ; CDED
    LDA #$05                    ; CDEF
    STA Addr8000Bank            ; CDF1
    JSR MapRom8000              ; CDF3
    LDY $0846                   ; CDF6
    LDA LD73C,Y                 ; CDF9
    LDX $0813                   ; CDFC
    LDY $0814                   ; CDFF
    JSR DrawSpriteAt            ; CE02
LCE05:
    LDA $085E                   ; CE05
    CMP #$04                    ; CE08
    BNE LCE22                   ; CE0A
    LDA #$05                    ; CE0C
    STA Addr8000Bank            ; CE0E
    JSR MapRom8000              ; CE10
    LDY $0846                   ; CE13
    LDA LD740,Y                 ; CE16
    LDX $0813                   ; CE19
    LDY $0814                   ; CE1C
    JSR DrawSpriteAt            ; CE1F
LCE22:
    JMP LCEC1                   ; CE22
LCE25:
    INC $086F                   ; CE25
    LDA $086F                   ; CE28
    CMP #$18                    ; CE2B
    BNE LCE3C                   ; CE2D
    LDA #$00                    ; CE2F
    STA $086F                   ; CE31
    LDA $0846                   ; CE34
    EOR #$01                    ; CE37
    STA $0846                   ; CE39
LCE3C:
    LDA $085E                   ; CE3C
    CMP #$03                    ; CE3F
    BNE LCE5C                   ; CE41
    LDA #$05                    ; CE43
    STA Addr8000Bank            ; CE45
    JSR MapRom8000              ; CE47
    LDY $0846                   ; CE4A
    LDA LD744,Y                 ; CE4D
    LDX $0813                   ; CE50
    LDY $0814                   ; CE53
    JSR DrawSpriteAt            ; CE56
    JMP LCEC1                   ; CE59
LCE5C:
    LDA $085E                   ; CE5C
    CMP #$04                    ; CE5F
    BNE LCE7C                   ; CE61
    LDA #$05                    ; CE63
    STA Addr8000Bank            ; CE65
    JSR MapRom8000              ; CE67
    LDY $0846                   ; CE6A
    LDA LD748,Y                 ; CE6D
    LDX $0813                   ; CE70
    LDY $0814                   ; CE73
    JSR DrawSpriteAt            ; CE76
    JMP LCEC1                   ; CE79
LCE7C:
    LDA $085E                   ; CE7C
    CMP #$01                    ; CE7F
    BEQ LCEA0                   ; CE81
    LDA #$05                    ; CE83
    STA Addr8000Bank            ; CE85
    JSR MapRom8000              ; CE87
    LDA $0813                   ; CE8A
    SEC                         ; CE8D
    SBC #$04                    ; CE8E
    TAX                         ; CE90
    LDY $0846                   ; CE91
    LDA LD748,Y                 ; CE94
    LDY $0814                   ; CE97
    JSR DrawSpriteAt            ; CE9A
    JMP LCEC1                   ; CE9D
LCEA0:
    LDA $085E                   ; CEA0
    CMP #$02                    ; CEA3
    BEQ LCEC1                   ; CEA5
    LDA #$05                    ; CEA7
    STA Addr8000Bank            ; CEA9
    JSR MapRom8000              ; CEAB
    LDA $0813                   ; CEAE
    CLC                         ; CEB1
    ADC #$04                    ; CEB2
    TAX                         ; CEB4
    LDY $0846                   ; CEB5
    LDA LD744,Y                 ; CEB8
    LDY $0814                   ; CEBB
    JSR DrawSpriteAt            ; CEBE
LCEC1:
    RTS                         ; CEC1
GridRowColToCell:
; cell $0811 = (row $0810 - 1) * 5 + column $080F
    LDA EVTAction               ; CEC2
    CMP #$01                    ; CEC5
    BNE LCED2                   ; CEC7
    LDA $080F                   ; CEC9
    STA $0811                   ; CECC
    JMP LCF08                   ; CECF
LCED2:
    LDA EVTAction               ; CED2
    CMP #$02                    ; CED5
    BNE LCEE5                   ; CED7
    LDA $080F                   ; CED9
    CLC                         ; CEDC
    ADC #$05                    ; CEDD
    STA $0811                   ; CEDF
    JMP LCF08                   ; CEE2
LCEE5:
    LDA EVTAction               ; CEE5
    CMP #$03                    ; CEE8
    BNE LCEF8                   ; CEEA
    LDA $080F                   ; CEEC
    CLC                         ; CEEF
    ADC #$0A                    ; CEF0
    STA $0811                   ; CEF2
    JMP LCF08                   ; CEF5
LCEF8:
    LDA EVTAction               ; CEF8
    CMP #$04                    ; CEFB
    BNE LCF08                   ; CEFD
    LDA $080F                   ; CEFF
    CLC                         ; CF02
    ADC #$0F                    ; CF03
    STA $0811                   ; CF05
LCF08:
    RTS                         ; CF08
TrySlideTileAtCursor:
; cursor Y $080A ($45/$65/$85/$A5) -> row $0810, X $0809 ($40-$C0) -> column $080F; GridRowColToCell; unless the cell holds a figure ($0853, $0847), the slide code at $D782
    LDA $080A                   ; CF09
    CMP #$45                    ; CF0C
    BNE LCF18                   ; CF0E
    LDA #$01                    ; CF10
    STA EVTAction               ; CF12
    JMP LCF48                   ; CF15
LCF18:
    LDA $080A                   ; CF18
    CMP #$65                    ; CF1B
    BNE LCF27                   ; CF1D
    LDA #$02                    ; CF1F
    STA EVTAction               ; CF21
    JMP LCF48                   ; CF24
LCF27:
    LDA $080A                   ; CF27
    CMP #$85                    ; CF2A
    BNE LCF36                   ; CF2C
    LDA #$03                    ; CF2E
    STA EVTAction               ; CF30
    JMP LCF48                   ; CF33
LCF36:
    LDA $080A                   ; CF36
    CMP #$A5                    ; CF39
    BNE LCF45                   ; CF3B
    LDA #$04                    ; CF3D
    STA EVTAction               ; CF3F
    JMP LCF48                   ; CF42
LCF45:
    JMP LCFA6                   ; CF45
LCF48:
    LDA $0809                   ; CF48
    CMP #$40                    ; CF4B
    BNE LCF57                   ; CF4D
    LDA #$00                    ; CF4F
    STA $080F                   ; CF51
    JMP LCF90                   ; CF54
LCF57:
    LDA $0809                   ; CF57
    CMP #$60                    ; CF5A
    BNE LCF66                   ; CF5C
    LDA #$01                    ; CF5E
    STA $080F                   ; CF60
    JMP LCF90                   ; CF63
LCF66:
    LDA $0809                   ; CF66
    CMP #$80                    ; CF69
    BNE LCF75                   ; CF6B
    LDA #$02                    ; CF6D
    STA $080F                   ; CF6F
    JMP LCF90                   ; CF72
LCF75:
    LDA $0809                   ; CF75
    CMP #$A0                    ; CF78
    BNE LCF84                   ; CF7A
    LDA #$03                    ; CF7C
    STA $080F                   ; CF7E
    JMP LCF90                   ; CF81
LCF84:
    LDA $0809                   ; CF84
    CMP #$C0                    ; CF87
    BNE LCFA6                   ; CF89
    LDA #$04                    ; CF8B
    STA $080F                   ; CF8D
LCF90:
    JSR GridRowColToCell        ; CF90
    LDA $0811                   ; CF93
    CMP $0853                   ; CF96
    BEQ LCFA6                   ; CF99
    LDA $0811                   ; CF9B
    CMP $0847                   ; CF9E
    BEQ LCFA6                   ; CFA1
    JSR TrySlideTile            ; CFA3
LCFA6:
    RTS                         ; CFA6
UpdateCursorMove:
; latches the direction $080B in $080E and moves the cursor 2 pixels a frame until it reaches the next tile
    LDA $080B                   ; CFA7
    CMP #$00                    ; CFAA
    BEQ LCFC0                   ; CFAC
    LDA $080C                   ; CFAE
    CMP #$00                    ; CFB1
    BNE LCFC0                   ; CFB3
    LDA $080B                   ; CFB5
    STA $080E                   ; CFB8
    LDA #$01                    ; CFBB
    STA $080C                   ; CFBD
LCFC0:
    LDA $080C                   ; CFC0
    CMP #$00                    ; CFC3
    BEQ LD034                   ; CFC5
    LDA $080E                   ; CFC7
    CMP #$03                    ; CFCA
    BNE LCFDE                   ; CFCC
    LDA $0809                   ; CFCE
    CMP #$42                    ; CFD1
    BCC LCFDB                   ; CFD3
    DEC $0809                   ; CFD5
    DEC $0809                   ; CFD8
LCFDB:
    JMP LD020                   ; CFDB
LCFDE:
    LDA $080E                   ; CFDE
    CMP #$01                    ; CFE1
    BNE LCFF5                   ; CFE3
    LDA $080A                   ; CFE5
    CMP #$47                    ; CFE8
    BCC LCFF2                   ; CFEA
    DEC $080A                   ; CFEC
    DEC $080A                   ; CFEF
LCFF2:
    JMP LD020                   ; CFF2
LCFF5:
    LDA $080E                   ; CFF5
    CMP #$04                    ; CFF8
    BNE LD00C                   ; CFFA
    LDA $0809                   ; CFFC
    CMP #$C0                    ; CFFF
    BCS LD009                   ; D001
    INC $0809                   ; D003
    INC $0809                   ; D006
LD009:
    JMP LD020                   ; D009
LD00C:
    LDA $080E                   ; D00C
    CMP #$02                    ; D00F
    BNE LD020                   ; D011
    LDA $080A                   ; D013
    CMP #$A5                    ; D016
    BCS LD020                   ; D018
    INC $080A                   ; D01A
    INC $080A                   ; D01D
LD020:
    INC $080C                   ; D020
    LDA $080C                   ; D023
    CMP #$11                    ; D026
    BNE LD034                   ; D028
    LDA #$00                    ; D02A
    STA $080C                   ; D02C
    LDA #$00                    ; D02F
    STA $080E                   ; D031
LD034:
    RTS                         ; D034
CheckSpecialTile:
; tile type at cell $0811 into $083E; acts on types 8 and 9
    LDY $0811                   ; D035
    LDA $0600,Y                 ; D038
    STA $083E                   ; D03B
    CMP #$08                    ; D03E
    BNE LD051                   ; D040
    LDA $0841                   ; D042
    STA $083C                   ; D045
    LDA $0842                   ; D048
    STA $083D                   ; D04B
    JMP LD064                   ; D04E
LD051:
    LDA $083E                   ; D051
    CMP #$09                    ; D054
    BNE LD064                   ; D056
    LDA $0841                   ; D058
    STA $083F                   ; D05B
    LDA $0842                   ; D05E
    STA EVTYPosiL               ; D061
LD064:
    RTS                         ; D064
LoadAndDrawTileGrid:
; copies the 20 tiles of layout $0808 (pointer table $D5D9) to $0600, drawing one per frame (DrawGridTile)
    LDX $0808                   ; D065
    LDA LD5D9,X                 ; D068
    STA $04                     ; D06B
    LDA LD5D9+1,X               ; D06D
    STA $05                     ; D070
    LDY $0802                   ; D072
    LDA ($04),Y                 ; D075
    STA $0600,Y                 ; D077
    STA $0803                   ; D07A
    JSR DrawGridTile            ; D07D
    JSR EndFrame                ; D080
    INC $0802                   ; D083
    LDA $0802                   ; D086
    CMP #$14                    ; D089
    BNE LoadAndDrawTileGrid     ; D08B
    RTS                         ; D08D
DrawGridTile:
; tile type $0803 -> screen-block offset; queues the 4x4 block at the cell's address
    LDA $0803                   ; D08E
    CMP #$01                    ; D091
    BNE LD0A0                   ; D093
    LDA #$E6                    ; D095
    STA $04                     ; D097
    LDA #$00                    ; D099
    STA $05                     ; D09B
    JMP LD13F                   ; D09D
LD0A0:
    LDA $0803                   ; D0A0
    CMP #$02                    ; D0A3
    BNE LD0B2                   ; D0A5
    LDA #$EA                    ; D0A7
    STA $04                     ; D0A9
    LDA #$00                    ; D0AB
    STA $05                     ; D0AD
    JMP LD13F                   ; D0AF
LD0B2:
    LDA $0803                   ; D0B2
    CMP #$03                    ; D0B5
    BNE LD0C4                   ; D0B7
    LDA #$EE                    ; D0B9
    STA $04                     ; D0BB
    LDA #$00                    ; D0BD
    STA $05                     ; D0BF
    JMP LD13F                   ; D0C1
LD0C4:
    LDA $0803                   ; D0C4
    CMP #$04                    ; D0C7
    BNE LD0D6                   ; D0C9
    LDA #$F2                    ; D0CB
    STA $04                     ; D0CD
    LDA #$00                    ; D0CF
    STA $05                     ; D0D1
    JMP LD13F                   ; D0D3
LD0D6:
    LDA $0803                   ; D0D6
    CMP #$05                    ; D0D9
    BNE LD0E8                   ; D0DB
    LDA #$F6                    ; D0DD
    STA $04                     ; D0DF
    LDA #$00                    ; D0E1
    STA $05                     ; D0E3
    JMP LD13F                   ; D0E5
LD0E8:
    LDA $0803                   ; D0E8
    CMP #$06                    ; D0EB
    BNE LD0FA                   ; D0ED
    LDA #$66                    ; D0EF
    STA $04                     ; D0F1
    LDA #$01                    ; D0F3
    STA $05                     ; D0F5
    JMP LD13F                   ; D0F7
LD0FA:
    LDA $0803                   ; D0FA
    CMP #$07                    ; D0FD
    BNE LD10C                   ; D0FF
    LDA #$6A                    ; D101
    STA $04                     ; D103
    LDA #$01                    ; D105
    STA $05                     ; D107
    JMP LD13F                   ; D109
LD10C:
    LDA $0803                   ; D10C
    CMP #$08                    ; D10F
    BNE LD11E                   ; D111
    LDA #$6E                    ; D113
    STA $04                     ; D115
    LDA #$01                    ; D117
    STA $05                     ; D119
    JMP LD13F                   ; D11B
LD11E:
    LDA $0803                   ; D11E
    CMP #$09                    ; D121
    BNE LD130                   ; D123
    LDA #$72                    ; D125
    STA $04                     ; D127
    LDA #$01                    ; D129
    STA $05                     ; D12B
    JMP LD13F                   ; D12D
LD130:
    LDA $0803                   ; D130
    CMP #$00                    ; D133
    BNE LD154                   ; D135
    LDA #$76                    ; D137
    STA $04                     ; D139
    LDA #$01                    ; D13B
    STA $05                     ; D13D
LD13F:
    LDA $0804                   ; D13F
    STA $02                     ; D142
    LDA $0805                   ; D144
    STA $03                     ; D147
    LDA #$04                    ; D149
    STA $06                     ; D14B
    LDA #$04                    ; D14D
    STA $07                     ; D14F
    JSR QueueScreenBlock        ; D151
LD154:
    LDA $0804                   ; D154
    CLC                         ; D157
    ADC #$04                    ; D158
    STA $0804                   ; D15A
    INC $0806                   ; D15D
    LDA $0806                   ; D160
    CMP #$05                    ; D163
    BNE LD1A2                   ; D165
    LDA #$00                    ; D167
    STA $0806                   ; D169
    INC $0807                   ; D16C
    LDA $0807                   ; D16F
    CMP #$01                    ; D172
    BNE LD180                   ; D174
    LDA #$66                    ; D176
    STA $0804                   ; D178
    LDA #$01                    ; D17B
    STA $0805                   ; D17D
LD180:
    LDA $0807                   ; D180
    CMP #$02                    ; D183
    BNE LD191                   ; D185
    LDA #$E6                    ; D187
    STA $0804                   ; D189
    LDA #$01                    ; D18C
    STA $0805                   ; D18E
LD191:
    LDA $0807                   ; D191
    CMP #$03                    ; D194
    BNE LD1A2                   ; D196
    LDA #$66                    ; D198
    STA $0804                   ; D19A
    LDA #$02                    ; D19D
    STA $0805                   ; D19F
LD1A2:
    RTS                         ; D1A2
CheckWalkerAtGate:
; walker at X $70-$8F and Y >= $B0: draws it, sound $10, ShowResultScreen, $085F = 1 and resets the figures
    LDA $0817                   ; D1A3
    CMP #$70                    ; D1A6
    BCC LD1B8                   ; D1A8
    LDA $0817                   ; D1AA
    CMP #$90                    ; D1AD
    BCS LD1B8                   ; D1AF
    LDA $0818                   ; D1B1
    CMP #$B0                    ; D1B4
    BCS LD1BB                   ; D1B6
LD1B8:
    JMP LD28B                   ; D1B8
LD1BB:
    LDA #$05                    ; D1BB
    STA Addr8000Bank            ; D1BD
    JSR MapRom8000              ; D1BF
    LDY $0844                   ; D1C2
    LDA LD750,Y                 ; D1C5
    LDX #$80                    ; D1C8
    LDY $0818                   ; D1CA
    JSR DrawSpriteAt            ; D1CD
    LDA #$10                    ; D1D0
    STA $05CD                   ; D1D2
    LDA $0808                   ; D1D5
    CMP #$0F                    ; D1D8
    BCC LD1EF                   ; D1DA
    JSR AddClockToScore         ; D1DC
    JSR ShowResultScreen        ; D1DF
    LDA #$01                    ; D1E2
    STA $086A                   ; D1E4
    LDA #$01                    ; D1E7
    STA $085F                   ; D1E9
    JMP LD29C                   ; D1EC
LD1EF:
    JSR ShowLevelClearScreen    ; D1EF
    LDA $0833                   ; D1F2
    CMP #$00                    ; D1F5
    BEQ LD1FC                   ; D1F7
    JMP LD28B                   ; D1F9
LD1FC:
    LDA #$00                    ; D1FC
    STA $083C                   ; D1FE
    STA $083D                   ; D201
    STA $083F                   ; D204
    STA EVTYPosiL               ; D207
    LDA $0866                   ; D20A
    CMP #$07                    ; D20D
    BCC LD220                   ; D20F
    LDA #$C0                    ; D211
    STA $083F                   ; D213
    LDA #$A8                    ; D216
    STA EVTYPosiL               ; D218
    LDA #$00                    ; D21B
    STA $0874                   ; D21D
LD220:
    LDA $0866                   ; D220
    CMP #$04                    ; D223
    BNE LD236                   ; D225
    LDA #$40                    ; D227
    STA $083C                   ; D229
    LDA #$A5                    ; D22C
    STA $083D                   ; D22E
    LDA #$00                    ; D231
    STA $0873                   ; D233
LD236:
    LDA $0866                   ; D236
    CMP #$0C                    ; D239
    BNE LD24C                   ; D23B
    LDA #$C0                    ; D23D
    STA $083C                   ; D23F
    LDA #$68                    ; D242
    STA $083D                   ; D244
    LDA #$00                    ; D247
    STA $0873                   ; D249
LD24C:
    LDA RandomSeed              ; D24C
    AND #$02                    ; D24E
    CLC                         ; D250
    ADC $0866                   ; D251
    STA $0808                   ; D254
    LDA #$01                    ; D257
    STA $085F                   ; D259
    LDA $0808                   ; D25C
    CMP #$10                    ; D25F
    BNE LD272                   ; D261
    LDA #$C0                    ; D263
    STA $083C                   ; D265
    LDA #$65                    ; D268
    STA $083D                   ; D26A
    LDA #$00                    ; D26D
    STA $0873                   ; D26F
LD272:
    LDA $0808                   ; D272
    CMP #$12                    ; D275
    BNE LD288                   ; D277
    LDA #$A0                    ; D279
    STA $083C                   ; D27B
    LDA #$85                    ; D27E
    STA $083D                   ; D280
    LDA #$00                    ; D283
    STA $0874                   ; D285
LD288:
    JMP LD29C                   ; D288
LD28B:
    LDA $0833                   ; D28B
    CMP #$01                    ; D28E
    BNE LD29C                   ; D290
    LDA #$01                    ; D292
    STA $086A                   ; D294
    LDA #$01                    ; D297
    STA $085F                   ; D299
LD29C:
    RTS                         ; D29C
    .byte $AD,$30,$08,$C9,$18,$B0,$29,$EE,$30,$08,$A9,$05,$85,$30,$20,$5E
    .byte $E1,$A0,$00,$B9,$70,$D7,$A2,$78,$A0,$77,$20,$E6,$E4,$A9,$05,$85
    .byte $30,$20,$5E,$E1,$A0,$00,$B9,$7B,$D7,$A2,$98,$A0,$77,$20,$E6,$E4
    .byte $60
ShowLevelClearScreen:
; stage 1, sprite CHR and palettes, AddClockToScore; each frame Left/Right set the choice $0833 (1/0) and DrawLevelClearDigits, until A is pressed; ClearScreenFrame
    LDA #$00                    ; D2CE
    STA $58                     ; D2D0
    LDA #$00                    ; D2D2
    STA $59                     ; D2D4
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
    STA $B9                     ; D2EC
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
    STA $0833                   ; D310
LD313:
    LDA PadPressed              ; D313
    AND #$01                    ; D315
    BEQ LD31E                   ; D317
    LDA #$00                    ; D319
    STA $0833                   ; D31B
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
    LDA $0864                   ; D331
    CMP #$01                    ; D334
    BNE LD340                   ; D336
    LDA #$03                    ; D338
    STA $0865                   ; D33A
    JMP LD354                   ; D33D
LD340:
    LDA $0864                   ; D340
    CMP #$02                    ; D343
    BNE LD34F                   ; D345
    LDA #$06                    ; D347
    STA $0865                   ; D349
    JMP LD354                   ; D34C
LD34F:
    LDA #$00                    ; D34F
    STA $0865                   ; D351
LD354:
    LDA $5000                   ; D354
    LDA $083B                   ; D357
    CLC                         ; D35A
    ADC $0834                   ; D35B
    CLC                         ; D35E
    ADC $0865                   ; D35F
    STA $083B                   ; D362
    CMP #$0A                    ; D365
    BCC LD38F                   ; D367
    LDA $083B                   ; D369
    CMP #$12                    ; D36C
    BCS LD381                   ; D36E
    LDA $083B                   ; D370
    SEC                         ; D373
    SBC #$0A                    ; D374
    STA $083B                   ; D376
    LDA #$01                    ; D379
    STA $0877                   ; D37B
    JMP LD38F                   ; D37E
LD381:
    LDA $083B                   ; D381
    SEC                         ; D384
    SBC #$12                    ; D385
    STA $083B                   ; D387
    LDA #$02                    ; D38A
    STA $0877                   ; D38C
LD38F:
    LDA $5000                   ; D38F
    LDA $0839                   ; D392
    CLC                         ; D395
    ADC $0835                   ; D396
    CLC                         ; D399
    ADC $0877                   ; D39A
    STA $0839                   ; D39D
    CMP #$0A                    ; D3A0
    BCC LD3CA                   ; D3A2
    LDA $0839                   ; D3A4
    CMP #$12                    ; D3A7
    BCS LD3BC                   ; D3A9
    LDA $0839                   ; D3AB
    SEC                         ; D3AE
    SBC #$0A                    ; D3AF
    STA $0839                   ; D3B1
    LDA #$01                    ; D3B4
    STA $0878                   ; D3B6
    JMP LD3CA                   ; D3B9
LD3BC:
    LDA $0839                   ; D3BC
    SEC                         ; D3BF
    SBC #$12                    ; D3C0
    STA $0839                   ; D3C2
    LDA #$02                    ; D3C5
    STA $0878                   ; D3C7
LD3CA:
    LDA $5000                   ; D3CA
    LDA $083A                   ; D3CD
    CLC                         ; D3D0
    ADC $0836                   ; D3D1
    CLC                         ; D3D4
    ADC $0878                   ; D3D5
    STA $083A                   ; D3D8
    CMP #$0A                    ; D3DB
    BCC LD408                   ; D3DD
    STA $083A                   ; D3DF
    CMP #$12                    ; D3E2
    BCS LD3F7                   ; D3E4
    LDA $083A                   ; D3E6
    SEC                         ; D3E9
    SBC #$09                    ; D3EA
    STA $083A                   ; D3EC
    LDA #$01                    ; D3EF
    STA $0879                   ; D3F1
    JMP LD408                   ; D3F4
LD3F7:
    LDA $5000                   ; D3F7
    LDA $083A                   ; D3FA
    SEC                         ; D3FD
    SBC #$12                    ; D3FE
    STA $083A                   ; D400
    LDA #$02                    ; D403
    STA $0879                   ; D405
LD408:
    LDA $0838                   ; D408
    CLC                         ; D40B
    ADC $0879                   ; D40C
    STA $0838                   ; D40F
    RTS                         ; D412
DrawStatusDigits:
; clock digits $0836/$0835/$0834 at ($3A-$4A,$DB) and score digits $0838/$083A/$0839/$083B at ($B8-$D0,$DB)
    LDA #$05                    ; D413
    STA Addr8000Bank            ; D415
    JSR MapRom8000              ; D417
    LDY $0836                   ; D41A
    LDA LD771,Y                 ; D41D
    LDX #$3A                    ; D420
    LDY #$DB                    ; D422
    JSR DrawSpriteAt            ; D424
    LDA #$05                    ; D427
    STA Addr8000Bank            ; D429
    JSR MapRom8000              ; D42B
    LDY $0835                   ; D42E
    LDA LD771,Y                 ; D431
    LDX #$42                    ; D434
    LDY #$DB                    ; D436
    JSR DrawSpriteAt            ; D438
    LDA #$05                    ; D43B
    STA Addr8000Bank            ; D43D
    JSR MapRom8000              ; D43F
    LDY $0834                   ; D442
    LDA LD771,Y                 ; D445
    LDX #$4A                    ; D448
    LDY #$DB                    ; D44A
    JSR DrawSpriteAt            ; D44C
    INC $0837                   ; D44F
    LDA $0837                   ; D452
    CMP #$44                    ; D455
    BNE LD497                   ; D457
    LDA #$00                    ; D459
    STA $0837                   ; D45B
    DEC $0834                   ; D45E
    LDA $0834                   ; D461
    CMP #$FF                    ; D464
    BNE LD47F                   ; D466
    LDA #$09                    ; D468
    STA $0834                   ; D46A
    DEC $0835                   ; D46D
    LDA $0835                   ; D470
    CMP #$FF                    ; D473
    BNE LD47F                   ; D475
    LDA #$09                    ; D477
    STA $0835                   ; D479
    DEC $0836                   ; D47C
LD47F:
    LDA $0836                   ; D47F
    CMP #$00                    ; D482
    BNE LD497                   ; D484
    LDA $0835                   ; D486
    CMP #$00                    ; D489
    BNE LD497                   ; D48B
    LDA $0834                   ; D48D
    CMP #$00                    ; D490
    BNE LD497                   ; D492
    JSR ShowTimeUpScreen        ; D494
LD497:
    LDA $0860                   ; D497
    CMP #$00                    ; D49A
    BEQ LD4B2                   ; D49C
    LDA #$05                    ; D49E
    STA Addr8000Bank            ; D4A0
    JSR MapRom8000              ; D4A2
    LDY $0838                   ; D4A5
    LDA LD771,Y                 ; D4A8
    LDX #$B8                    ; D4AB
    LDY #$DB                    ; D4AD
    JSR DrawSpriteAt            ; D4AF
LD4B2:
    LDA $0861                   ; D4B2
    CMP #$00                    ; D4B5
    BEQ LD4CD                   ; D4B7
    LDA #$05                    ; D4B9
    STA Addr8000Bank            ; D4BB
    JSR MapRom8000              ; D4BD
    LDY $083A                   ; D4C0
    LDA LD771,Y                 ; D4C3
    LDX #$C0                    ; D4C6
    LDY #$DB                    ; D4C8
    JSR DrawSpriteAt            ; D4CA
LD4CD:
    LDA $0862                   ; D4CD
    CMP #$00                    ; D4D0
    BEQ LD4E8                   ; D4D2
    LDA #$05                    ; D4D4
    STA Addr8000Bank            ; D4D6
    JSR MapRom8000              ; D4D8
    LDY $0839                   ; D4DB
    LDA LD771,Y                 ; D4DE
    LDX #$C8                    ; D4E1
    LDY #$DB                    ; D4E3
    JSR DrawSpriteAt            ; D4E5
LD4E8:
    LDA $0863                   ; D4E8
    CMP #$00                    ; D4EB
    BEQ LD503                   ; D4ED
    LDA #$05                    ; D4EF
    STA Addr8000Bank            ; D4F1
    JSR MapRom8000              ; D4F3
    LDY $083B                   ; D4F6
    LDA LD771,Y                 ; D4F9
    LDX #$D0                    ; D4FC
    LDY #$DB                    ; D4FE
    JSR DrawSpriteAt            ; D500
LD503:
    RTS                         ; D503
    .byte $A9,$00,$85,$58,$A9,$00,$85,$59,$A9,$02,$20,$F8,$E4,$A9,$05,$85
    .byte $30,$20,$5E,$E1,$A9,$00,$85,$00,$A9,$00,$85,$01,$A9,$0C,$85,$B9
    .byte $20,$51,$FA,$A9,$47,$85,$04,$A9,$8A,$85,$05,$20,$9D,$FC,$20,$3F
    .byte $E5,$A9,$C0,$85,$04,$A9,$02,$85,$05,$A9,$02,$85,$02,$A9,$03,$85
    .byte $03,$A9,$06,$85,$06,$A9,$02,$85,$07,$20,$50,$E9,$20,$75,$E5,$20
    .byte $78,$E5,$EE,$6B,$08,$AD,$6B,$08,$C9,$1A,$D0,$55,$A9,$00,$8D,$6B
    .byte $08,$AD,$6C,$08,$C9,$00,$D0,$26,$A9,$CD,$85,$04,$A9,$02,$85,$05
    .byte $A9,$0D,$85,$02,$A9,$03,$85,$03,$A9,$06,$85,$06,$A9,$02,$85,$07
    .byte $20,$50,$E9,$AD,$6C,$08,$49,$01,$8D,$6C,$08,$4C,$B5,$D5,$A9,$0D
    .byte $85,$04,$A9,$03,$85,$05,$A9,$0D,$85,$02,$A9,$03,$85,$03,$A9,$06
    .byte $85,$06,$A9,$02,$85,$07,$20,$50,$E9,$AD,$6C,$08,$49,$01,$8D,$6C
    .byte $08,$20,$7B,$E5,$A5,$34,$29,$80,$D0,$03,$4C,$50,$D5,$20,$49,$E5
    .byte $60,$60,$A5,$40,$29,$03,$20,$49,$E1,$D5,$D5,$D6,$D5,$D7,$D5,$D8
    .byte $D5,$60,$60,$60,$60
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
    .byte $02,$02,$02,$02,$03,$03,$03,$03,$03,$03,$05,$06,$07,$00,$02,$04
    .byte $05,$06,$00,$01,$02,$03,$05,$08,$01,$04,$05,$07,$09
LD71E:
    .byte $00,$02,$04,$05,$06
LD723:
    .byte $00,$03,$05,$06,$07
LD728:
    .byte $00,$01,$02,$03,$05,$08
LD72E:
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
    .byte $3D,$3E,$3D,$3E,$10,$11,$0A,$0B,$0C,$0D,$0E,$0F,$2E,$30,$31,$32
    .byte $33
LD771:
    .byte $23,$24,$25,$26,$27,$28,$29,$2A,$2B,$2C,$34,$35,$36,$37,$38
LD780:
    .byte $39
LD781:
    .byte $3A
TrySlideTile:
; takes tile $0811 into $0812 and looks for the empty neighbour (cell -5, +5, -1, +1) to slide it into
    LDY $0811                   ; D782
    LDA $0600,Y                 ; D785
    STA $0812                   ; D788
    LDA EVTAction               ; D78B
    CMP #$01                    ; D78E
    BEQ LD7E0                   ; D790
    LDA $0811                   ; D792
    SEC                         ; D795
    SBC #$05                    ; D796
    TAY                         ; D798
    LDA $0600,Y                 ; D799
    STA $087B                   ; D79C
    CMP #$00                    ; D79F
    BNE LD7E0                   ; D7A1
    LDA $0812                   ; D7A3
    STA $0600,Y                 ; D7A6
    LDA LD6DD,Y                 ; D7A9
    STA $02                     ; D7AC
    LDA LD6F1,Y                 ; D7AE
    STA $03                     ; D7B1
    LDY $0812                   ; D7B3
    LDA LD6C9,Y                 ; D7B6
    STA $04                     ; D7B9
    LDA LD6D3,Y                 ; D7BB
    STA $05                     ; D7BE
    LDA #$04                    ; D7C0
    STA $06                     ; D7C2
    LDA #$04                    ; D7C4
    STA $07                     ; D7C6
    JSR QueueScreenBlock        ; D7C8
    LDA $080A                   ; D7CB
    SEC                         ; D7CE
    SBC #$20                    ; D7CF
    STA $0842                   ; D7D1
    LDA $0809                   ; D7D4
    STA $0841                   ; D7D7
    JSR CheckSpecialTile        ; D7DA
    JMP LiftTile                ; D7DD
LD7E0:
    LDA EVTAction               ; D7E0
    CMP #$04                    ; D7E3
    BEQ LD835                   ; D7E5
    LDA $0811                   ; D7E7
    CLC                         ; D7EA
    ADC #$05                    ; D7EB
    TAY                         ; D7ED
    LDA $0600,Y                 ; D7EE
    STA $087B                   ; D7F1
    CMP #$00                    ; D7F4
    BNE LD835                   ; D7F6
    LDA $0812                   ; D7F8
    STA $0600,Y                 ; D7FB
    LDA LD6DD,Y                 ; D7FE
    STA $02                     ; D801
    LDA LD6F1,Y                 ; D803
    STA $03                     ; D806
    LDY $0812                   ; D808
    LDA LD6C9,Y                 ; D80B
    STA $04                     ; D80E
    LDA LD6D3,Y                 ; D810
    STA $05                     ; D813
    LDA #$04                    ; D815
    STA $06                     ; D817
    LDA #$04                    ; D819
    STA $07                     ; D81B
    JSR QueueScreenBlock        ; D81D
    LDA $080A                   ; D820
    CLC                         ; D823
    ADC #$20                    ; D824
    STA $0842                   ; D826
    LDA $0809                   ; D829
    STA $0841                   ; D82C
    JSR CheckSpecialTile        ; D82F
    JMP LiftTile                ; D832
LD835:
    LDA $080F                   ; D835
    CMP #$00                    ; D838
    BEQ LD887                   ; D83A
    LDY $0811                   ; D83C
    DEY                         ; D83F
    LDA $0600,Y                 ; D840
    STA $087B                   ; D843
    CMP #$00                    ; D846
    BNE LD887                   ; D848
    LDA $0812                   ; D84A
    STA $0600,Y                 ; D84D
    LDA LD6DD,Y                 ; D850
    STA $02                     ; D853
    LDA LD6F1,Y                 ; D855
    STA $03                     ; D858
    LDY $0812                   ; D85A
    LDA LD6C9,Y                 ; D85D
    STA $04                     ; D860
    LDA LD6D3,Y                 ; D862
    STA $05                     ; D865
    LDA #$04                    ; D867
    STA $06                     ; D869
    LDA #$04                    ; D86B
    STA $07                     ; D86D
    JSR QueueScreenBlock        ; D86F
    LDA $0809                   ; D872
    SEC                         ; D875
    SBC #$20                    ; D876
    STA $0841                   ; D878
    LDA $080A                   ; D87B
    STA $0842                   ; D87E
    JSR CheckSpecialTile        ; D881
    JMP LiftTile                ; D884
LD887:
    LDA $080F                   ; D887
    CMP #$04                    ; D88A
    BNE LD891                   ; D88C
    JMP LD914                   ; D88E
LD891:
    LDY $0811                   ; D891
    INY                         ; D894
    LDA $0600,Y                 ; D895
    STA $087B                   ; D898
    CMP #$00                    ; D89B
    BEQ LD8A2                   ; D89D
    JMP LD914                   ; D89F
LD8A2:
    LDA $0812                   ; D8A2
    STA $0600,Y                 ; D8A5
    LDA LD6DD,Y                 ; D8A8
    STA $02                     ; D8AB
    LDA LD6F1,Y                 ; D8AD
    STA $03                     ; D8B0
    LDY $0812                   ; D8B2
    LDA LD6C9,Y                 ; D8B5
    STA $04                     ; D8B8
    LDA LD6D3,Y                 ; D8BA
    STA $05                     ; D8BD
    LDA #$04                    ; D8BF
    STA $06                     ; D8C1
    LDA #$04                    ; D8C3
    STA $07                     ; D8C5
    JSR QueueScreenBlock        ; D8C7
    LDA $0809                   ; D8CA
    CLC                         ; D8CD
    ADC #$20                    ; D8CE
    STA $0841                   ; D8D0
    LDA $080A                   ; D8D3
    STA $0842                   ; D8D6
    JSR CheckSpecialTile        ; D8D9
LiftTile:
; tile at cell $0811 into $0812, empties the cell, queues the empty 4x4 block there, sound $13
    LDY $0811                   ; D8DC
    LDA $0600,Y                 ; D8DF
    STA $0812                   ; D8E2
    LDA #$00                    ; D8E5
    STA $0600,Y                 ; D8E7
    LDY $087B                   ; D8EA
    LDA LD6C9,Y                 ; D8ED
    STA $04                     ; D8F0
    LDA LD6D3,Y                 ; D8F2
    STA $05                     ; D8F5
    LDY $0811                   ; D8F7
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
    STA $05CD                   ; D911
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
    LDY $0836                   ; D932
    LDA LD771,Y                 ; D935
    LDX #$3A                    ; D938
    LDY #$DB                    ; D93A
    JSR DrawSpriteAt            ; D93C
    LDA #$05                    ; D93F
    STA Addr8000Bank            ; D941
    JSR MapRom8000              ; D943
    LDY $0835                   ; D946
    LDA LD771,Y                 ; D949
    LDX #$42                    ; D94C
    LDY #$DB                    ; D94E
    JSR DrawSpriteAt            ; D950
    LDA #$05                    ; D953
    STA Addr8000Bank            ; D955
    JSR MapRom8000              ; D957
    LDY $0834                   ; D95A
    LDA LD771,Y                 ; D95D
    LDX #$4A                    ; D960
    LDY #$DB                    ; D962
    JSR DrawSpriteAt            ; D964
    LDA #$05                    ; D967
    STA Addr8000Bank            ; D969
    JSR MapRom8000              ; D96B
    LDY $0838                   ; D96E
    LDA LD771,Y                 ; D971
    LDX #$B8                    ; D974
    LDY #$DB                    ; D976
    JSR DrawSpriteAt            ; D978
    LDA #$05                    ; D97B
    STA Addr8000Bank            ; D97D
    JSR MapRom8000              ; D97F
    LDY $083A                   ; D982
    LDA LD771,Y                 ; D985
    LDX #$C0                    ; D988
    LDY #$DB                    ; D98A
    JSR DrawSpriteAt            ; D98C
    LDA #$05                    ; D98F
    STA Addr8000Bank            ; D991
    JSR MapRom8000              ; D993
    LDY $0839                   ; D996
    LDA LD771,Y                 ; D999
    LDX #$C8                    ; D99C
    LDY #$DB                    ; D99E
    JSR DrawSpriteAt            ; D9A0
    LDA #$05                    ; D9A3
    STA Addr8000Bank            ; D9A5
    JSR MapRom8000              ; D9A7
    LDY $083B                   ; D9AA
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
    LDY $0836                   ; DA04
    LDA LD771,Y                 ; DA07
    LDX #$3A                    ; DA0A
    LDY #$DB                    ; DA0C
    JSR DrawSpriteAt            ; DA0E
    LDA #$05                    ; DA11
    STA Addr8000Bank            ; DA13
    JSR MapRom8000              ; DA15
    LDY $0835                   ; DA18
    LDA LD771,Y                 ; DA1B
    LDX #$42                    ; DA1E
    LDY #$DB                    ; DA20
    JSR DrawSpriteAt            ; DA22
    LDA #$05                    ; DA25
    STA Addr8000Bank            ; DA27
    JSR MapRom8000              ; DA29
    LDY $0834                   ; DA2C
    LDA LD771,Y                 ; DA2F
    LDX #$4A                    ; DA32
    LDY #$DB                    ; DA34
    JSR DrawSpriteAt            ; DA36
    LDA #$05                    ; DA39
    STA Addr8000Bank            ; DA3B
    JSR MapRom8000              ; DA3D
    LDY $0838                   ; DA40
    LDA LD771,Y                 ; DA43
    LDX #$B8                    ; DA46
    LDY #$DB                    ; DA48
    JSR DrawSpriteAt            ; DA4A
    LDA #$05                    ; DA4D
    STA Addr8000Bank            ; DA4F
    JSR MapRom8000              ; DA51
    LDY $083A                   ; DA54
    LDA LD771,Y                 ; DA57
    LDX #$C0                    ; DA5A
    LDY #$DB                    ; DA5C
    JSR DrawSpriteAt            ; DA5E
    LDA #$05                    ; DA61
    STA Addr8000Bank            ; DA63
    JSR MapRom8000              ; DA65
    LDY $0839                   ; DA68
    LDA LD771,Y                 ; DA6B
    LDX #$C8                    ; DA6E
    LDY #$DB                    ; DA70
    JSR DrawSpriteAt            ; DA72
    LDA #$05                    ; DA75
    STA Addr8000Bank            ; DA77
    JSR MapRom8000              ; DA79
    LDY $083B                   ; DA7C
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
    STA $086A                   ; DAAD
    LDA #$01                    ; DAB0
    STA $085F                   ; DAB2
    LDA #$04                    ; DAB5
    STA $0866                   ; DAB7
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
    LDY $0838                   ; DAD8
    LDA LD771,Y                 ; DADB
    LDX #$B8                    ; DADE
    LDY #$DB                    ; DAE0
    JSR DrawSpriteAt            ; DAE2
    LDA #$05                    ; DAE5
    STA Addr8000Bank            ; DAE7
    JSR MapRom8000              ; DAE9
    LDY $083A                   ; DAEC
    LDA LD771,Y                 ; DAEF
    LDX #$C0                    ; DAF2
    LDY #$DB                    ; DAF4
    JSR DrawSpriteAt            ; DAF6
    LDA #$05                    ; DAF9
    STA Addr8000Bank            ; DAFB
    JSR MapRom8000              ; DAFD
    LDY $0839                   ; DB00
    LDA LD771,Y                 ; DB03
    LDX #$C8                    ; DB06
    LDY #$DB                    ; DB08
    JSR DrawSpriteAt            ; DB0A
    LDA #$05                    ; DB0D
    STA Addr8000Bank            ; DB0F
    JSR MapRom8000              ; DB11
    LDY $083B                   ; DB14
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
    STA $086A                   ; DB45
    LDA #$04                    ; DB48
    STA $0866                   ; DB4A
    LDA #$FE                    ; DB4D
    STA $05CD                   ; DB4F
    LDA #$00                    ; DB52
    STA $083C                   ; DB54
    STA $083D                   ; DB57
    STA $083F                   ; DB5A
    STA EVTYPosiL               ; DB5D
    RTS                         ; DB60
DrawLevelClearDigits:
; digit sprites (table $D771) of the clock $0836-$0834 at Y $63 and of the score at Y $A6 for ShowLevelClearScreen
    LDA #$05                    ; DB61
    STA Addr8000Bank            ; DB63
    JSR MapRom8000              ; DB65
    LDY $0836                   ; DB68
    LDA LD771,Y                 ; DB6B
    LDX #$60                    ; DB6E
    LDY #$63                    ; DB70
    JSR DrawSpriteAt            ; DB72
    LDA #$05                    ; DB75
    STA Addr8000Bank            ; DB77
    JSR MapRom8000              ; DB79
    LDY $0835                   ; DB7C
    LDA LD771,Y                 ; DB7F
    LDX #$68                    ; DB82
    LDY #$63                    ; DB84
    JSR DrawSpriteAt            ; DB86
    LDA #$05                    ; DB89
    STA Addr8000Bank            ; DB8B
    JSR MapRom8000              ; DB8D
    LDY $0834                   ; DB90
    LDA LD771,Y                 ; DB93
    LDX #$70                    ; DB96
    LDY #$63                    ; DB98
    JSR DrawSpriteAt            ; DB9A
    LDA #$05                    ; DB9D
    STA Addr8000Bank            ; DB9F
    JSR MapRom8000              ; DBA1
    LDY $0836                   ; DBA4
    LDA LD771,Y                 ; DBA7
    LDX #$88                    ; DBAA
    LDY #$63                    ; DBAC
    JSR DrawSpriteAt            ; DBAE
    LDA #$05                    ; DBB1
    STA Addr8000Bank            ; DBB3
    JSR MapRom8000              ; DBB5
    LDY $0835                   ; DBB8
    LDA LD771,Y                 ; DBBB
    LDX #$90                    ; DBBE
    LDY #$63                    ; DBC0
    JSR DrawSpriteAt            ; DBC2
    LDA #$05                    ; DBC5
    STA Addr8000Bank            ; DBC7
    JSR MapRom8000              ; DBC9
    LDY $0834                   ; DBCC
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
    LDY $0864                   ; DC06
    LDA LD771,Y                 ; DC09
    LDX #$62                    ; DC0C
    LDY #$93                    ; DC0E
    JSR DrawSpriteAt            ; DC10
    LDA #$05                    ; DC13
    STA Addr8000Bank            ; DC15
    JSR MapRom8000              ; DC17
    LDY $0865                   ; DC1A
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
    LDY $0838                   ; DC54
    LDA LD771,Y                 ; DC57
    LDX #$98                    ; DC5A
    LDY #$A6                    ; DC5C
    JSR DrawSpriteAt            ; DC5E
    LDA #$05                    ; DC61
    STA Addr8000Bank            ; DC63
    JSR MapRom8000              ; DC65
    LDY $083A                   ; DC68
    LDA LD771,Y                 ; DC6B
    LDX #$A0                    ; DC6E
    LDY #$A6                    ; DC70
    JSR DrawSpriteAt            ; DC72
    LDA #$05                    ; DC75
    STA Addr8000Bank            ; DC77
    JSR MapRom8000              ; DC79
    LDY $0839                   ; DC7C
    LDA LD771,Y                 ; DC7F
    LDX #$A8                    ; DC82
    LDY #$A6                    ; DC84
    JSR DrawSpriteAt            ; DC86
    LDA #$05                    ; DC89
    STA Addr8000Bank            ; DC8B
    JSR MapRom8000              ; DC8D
    LDY $083B                   ; DC90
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
    INC $0832                   ; DCC3
    LDA $0832                   ; DCC6
    CMP #$20                    ; DCC9
    BNE LDCD5                   ; DCCB
    LDA #$00                    ; DCCD
    STA $0832                   ; DCCF
    JMP LDCD8                   ; DCD2
LDCD5:
    JMP LDDA8                   ; DCD5
LDCD8:
    LDA $0833                   ; DCD8
    CMP #$01                    ; DCDB
    BNE LDD45                   ; DCDD
    LDA $0831                   ; DCDF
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
    LDA $0831                   ; DD3A
    EOR #$01                    ; DD3D
    STA $0831                   ; DD3F
    JMP LDDA8                   ; DD42
LDD45:
    LDA $0831                   ; DD45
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
    LDA $0831                   ; DDA0
    EOR #$01                    ; DDA3
    STA $0831                   ; DDA5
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
