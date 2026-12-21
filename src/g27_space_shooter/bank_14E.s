; Space Shooter -- bank $14E, file $29C000-$29DFFF, CPU $C000-$DFFF
; code 3718 bytes, CPU data 415, graphics 4, untouched 4255
.segment "BANK_14E"

    .byte $06
LC001:
    .addr LC005                 ; C001
    .addr LC091                 ; C003
LC005:
    .byte $00,$02,$10,$0F,$00,$02,$00,$00,$00,$00
    .addr LC011                 ; C00F
LC011:
    .byte $0E,$00,$3F,$00,$02,$00,$11,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $1A,$00,$29,$00,$39,$00,$31,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $15,$00,$20,$00,$25,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $2D,$00,$17,$00,$38,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC091:
    .byte $02,$02,$10,$1E,$04,$06,$00,$00,$01,$00
    .addr LC09D                 ; C09B
LC09D:
    .byte $3F,$00,$29,$00,$39,$00,$17,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00
    .byte $3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00
    .byte $3C,$00,$1C,$00,$00,$00,$38,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00
    .byte $3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00
    .byte $1A,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00
    .byte $3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00
    .byte $3F,$00,$3F,$00
LC101:
    .byte $3F
LC102:
    .byte $00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F
    .byte $00,$3F,$00,$3F,$00,$3F,$00,$3F,$00,$3F,$00
GameMain:
; Reg2010 shadow $48, Reg4106 shadow 1, SetSprites8x8, bank 4 at $A000, InitGameVars, RunAreaSelect, RunGame, again
    LDA #$48                    ; C11D
    STA Reg2010_Shadow          ; C11F
    LDA #$01                    ; C121
    STA Reg4106_Shadow          ; C123
    JSR SetSprites8x8           ; C125
    LDA #$04                    ; C128
    STA AddrA000Bank            ; C12A
    JSR MapRomA000              ; C12C
    JSR InitGameVars            ; C12F
    JSR RunAreaSelect           ; C132
    JSR RunGame                 ; C135
    JMP GameMain                ; C138
; data region $29C13B-$29C13B (unused): RTS byte after the JMP GameMain at $C138 that ends the routine before it; no branch, jump or call reaches $C13B
    .byte $60
InitGameVars:
; lives $0653 = 3, selection cursor at ($78,$B0)
    LDA #$03                    ; C13C
    STA Lives                   ; C13E
    LDA #$78                    ; C141
    STA CursorX                 ; C143
    LDA #$B0                    ; C146
    STA CursorY                 ; C148
    RTS                         ; C14B
RunAreaSelect:
; stage 0 screen; cursor sprite $14 at $0660/$065F moved by Left/Right in steps of $20; A picks the area $0601 from the cursor X ($78, $98, ...)
    LDA #$00                    ; C14C
    STA StageStartScrollY       ; C14E
    LDA #$00                    ; C150
    STA StageStartScrollX       ; C152
    LDA #$00                    ; C154
    JSR LoadStageNumber         ; C156
    LDA #$05                    ; C159
    STA Addr8000Bank            ; C15B
    JSR MapRom8000              ; C15D
    LDA #$00                    ; C160
    STA $00                     ; C162
    LDA #$00                    ; C164
    STA $01                     ; C166
    LDA #$0C                    ; C168
    STA SprChrSetup             ; C16A
    JSR SetSpriteChrBanks       ; C16C
    LDA #<B14D_847F             ; C16F
    STA $04                     ; C171
    LDA #>B14D_847F             ; C173
    STA $05                     ; C175
    JSR LoadPaletteBlocks       ; C177
    JSR ScreenOn                ; C17A
LC17D:
    JSR JmpClrACTFun            ; C17D
    LDA #$14                    ; C180
    LDX CursorX                 ; C182
    LDY CursorY                 ; C185
    JSR DrawSpriteAt            ; C188
    JSR EndFrame                ; C18B
    JSR JmpBiosKeyFun           ; C18E
    LDA PadPressed              ; C191
    AND #$02                    ; C193
    BEQ LC1A9                   ; C195
    LDA CursorX                 ; C197
    CMP #$78                    ; C19A
    BEQ LC1A9                   ; C19C
    SEC                         ; C19E
    SBC #$20                    ; C19F
    STA CursorX                 ; C1A1
    LDA #$10                    ; C1A4
    STA SndRequest              ; C1A6
LC1A9:
    LDA PadPressed              ; C1A9
    AND #$01                    ; C1AB
    BEQ LC1C1                   ; C1AD
    LDA CursorX                 ; C1AF
    CMP #$B8                    ; C1B2
    BEQ LC1C1                   ; C1B4
    CLC                         ; C1B6
    ADC #$20                    ; C1B7
    STA CursorX                 ; C1B9
    LDA #$10                    ; C1BC
    STA SndRequest              ; C1BE
LC1C1:
    LDA PadPressed              ; C1C1
    AND #$80                    ; C1C3
    BEQ LC17D                   ; C1C5
    LDA #$11                    ; C1C7
    STA SndRequest              ; C1C9
    LDA CursorX                 ; C1CC
    CMP #$78                    ; C1CF
    BNE LC1DB                   ; C1D1
    LDA #$00                    ; C1D3
    STA AreaNumber              ; C1D5
    JMP LC1EF                   ; C1D8
LC1DB:
    LDA CursorX                 ; C1DB
    CMP #$98                    ; C1DE
    BNE LC1EA                   ; C1E0
    LDA #$01                    ; C1E2
    STA AreaNumber              ; C1E4
    JMP LC1EF                   ; C1E7
LC1EA:
    LDA #$02                    ; C1EA
    STA AreaNumber              ; C1EC
LC1EF:
    JSR ScreenOff               ; C1EF
    RTS                         ; C1F2
RunGame:
; InitPlayVars, ClearGrid, stage 1 screen, palettes, QueueTopTwoRows, ScreenOn, then the frame loop
    JSR InitPlayVars            ; C1F3
    JSR ClearGrid               ; C1F6
    LDA AreaNumber              ; C1F9
    STA AreaAtStart             ; C1FC
    LDA #$00                    ; C1FF
    STA StageStartScrollY       ; C201
    LDA #$00                    ; C203
    STA StageStartScrollX       ; C205
    LDA #$01                    ; C207
    JSR LoadStageNumber         ; C209
    LDA #$05                    ; C20C
    STA Addr8000Bank            ; C20E
    JSR MapRom8000              ; C210
    LDA #$00                    ; C213
    STA $00                     ; C215
    LDA #$00                    ; C217
    STA $01                     ; C219
    LDA #$0C                    ; C21B
LC21D:
    STA SprChrSetup             ; C21D
    JSR SetSpriteChrBanks       ; C21F
    LDA #<B14D_847F             ; C222
    STA $04                     ; C224
    LDA #>B14D_847F             ; C226
    STA $05                     ; C228
    JSR LoadPaletteBlocks       ; C22A
    JSR QueueTopTwoRows         ; C22D
    JSR ScreenOn                ; C230
LC233:
    JSR SetAreaPalette          ; C233
    JSR JmpClrACTFun            ; C236
    INC ScrollFrameCount        ; C239
    LDA ScrollFrameCount        ; C23C
    CMP #$0B                    ; C23F
    BNE LC253                   ; C241
    LDA #$00                    ; C243
    STA ScrollFrameCount        ; C245
    JSR ScrollInGridRow         ; C248
    JSR StepScroll              ; C24B
    LDA ScrollPos               ; C24E
    STA ScrollY                 ; C251
LC253:
    JSR FindLowestBlockAboveShip; C253
    LDA ShipLost                ; C256
    CMP #$01                    ; C259
    BEQ LC266                   ; C25B
    JSR JmpBiosKeyFun           ; C25D
    JSR HandleShipInput         ; C260
    JSR CheckBlocksAtBottom     ; C263
LC266:
    JSR DrawShip                ; C266
    JSR ClearGridAfterLoss      ; C269
    LDA Shot1X                  ; C26C
    STA ShotColumnX             ; C26F
    JSR FindLowestBlockInShotColumn; C272
    LDA ColumnLowestBlock       ; C275
    STA Shot1StopRow            ; C278
    LDA Shot2X                  ; C27B
    STA ShotColumnX             ; C27E
    JSR FindLowestBlockInShotColumn; C281
    LDA ColumnLowestBlock       ; C284
    STA Shot2StopRow            ; C287
    LDA Shot3X                  ; C28A
    STA ShotColumnX             ; C28D
    JSR FindLowestBlockInShotColumn; C290
    LDA ColumnLowestBlock       ; C293
    STA Shot3StopRow            ; C296
    JSR ClearShapeFromGrid      ; C299
    JSR QueueShapeEraseTile     ; C29C
    JSR UpdateScore             ; C29F
    JSR AdvanceAreaWhenScrollEnds; C2A2
    LDA AreaNumber              ; C2A5
    CMP #$03                    ; C2A8
    BEQ LC2C6                   ; C2AA
    CMP AreaAtStart             ; C2AC
    BEQ LC2B4                   ; C2AF
    JMP RunGame                 ; C2B1
LC2B4:
    JSR WaitGameOver            ; C2B4
    LDA GameOverDone            ; C2B7
    BNE LC2C2                   ; C2BA
    JSR EndFrame                ; C2BC
    JMP LC233                   ; C2BF
LC2C2:
    JSR ScreenOff               ; C2C2
    RTS                         ; C2C5
LC2C6:
    JSR JmpClrACTFun            ; C2C6
    LDA #$18                    ; C2C9
    LDX #$80                    ; C2CB
    LDY #$78                    ; C2CD
    JSR DrawSpriteAt            ; C2CF
    JSR EndFrame                ; C2D2
    JSR JmpBiosKeyFun           ; C2D5
    LDA PadPressed              ; C2D8
    AND #$80                    ; C2DA
    BEQ LC2C6                   ; C2DC
    JMP LC2C2                   ; C2DE
; data region $29C2E1-$29C2F3 (unused): code: routine $C2E1 (LDA $40 / AND #3 / JSR JumpTableA with the words $C2F0-$C2F3, each an RTS) and those RTS bytes $C2F0-$C2F3; nothing calls $C2E1 (no JSR/JMP operand, pointer or immediate pair for it in banks 148-14F)
    .byte $A5,$40,$29,$03,$20,$49,$E1,$F0,$C2,$F1,$C2,$F2,$C2,$F3,$C2,$60
    .byte $60,$60,$60
InitPlayVars:
; ship at X $84 / Y $E0 ($0603/$0604), scroll and grid state cleared
    LDA #$E0                    ; C2F4
    STA ShipY                   ; C2F6
    LDA #$84                    ; C2F9
    STA ShipX                   ; C2FB
    LDA #$14                    ; C2FE
    STA ScrollRowsLeft          ; C300
    LDA #$00                    ; C303
    STA ScrollPos               ; C305
    LDA #$08                    ; C308
    STA AimMarkerY              ; C30A
    LDA #$08                    ; C30D
    STA BottomRowTimer          ; C30F
    LDA #$10                    ; C312
    STA BottomRowSprite         ; C314
    LDA #$D0                    ; C317
    STA Shot1Y                  ; C319
    STA Shot2Y                  ; C31C
    STA Shot3Y                  ; C31F
    LDA #$00                    ; C322
    STA FireDelayTimer          ; C324
    LDA #$00                    ; C327
    STA Shot1Active             ; C329
    STA Shot2Active             ; C32C
    STA Shot3Active             ; C32F
    STA Shot1Launched           ; C332
    STA Shot2Launched           ; C335
    STA Shot3Launched           ; C338
    LDA #$00                    ; C33B
    STA FireDelay               ; C33D
    STA ShipFlash               ; C340
    STA ScoreAddPending         ; C343
    STA ShipLost                ; C346
    STA BottomRowPhase          ; C349
    STA EraseColumn             ; C34C
    STA AreaEndTimer            ; C34F
    STA ExplodeTimer            ; C352
    STA ScrollFrameCount        ; C355
    STA ShipFlashTimer          ; C358
    LDA #$08                    ; C35B
    STA PatternOffsetHi         ; C35D
    LDA #$F0                    ; C360
    STA PatternOffsetLo         ; C362
    LDA #$08                    ; C365
    STA PlayInit060E            ; C367
    LDA #$00                    ; C36A
    STA PlayInit060F            ; C36C
    STA GridColumn              ; C36F
    LDA #$00                    ; C372
    STA ShapeWidth              ; C374
    STA ShapeScanCount          ; C377
    STA ShapeWidthFound         ; C37A
    STA EraseColumnCount        ; C37D
    STA ClearColumnCount        ; C380
    STA ShapeClearPending       ; C383
    STA ShapeErasePending       ; C386
    LDA #$01                    ; C389
    STA ColumnLowestBlock       ; C38B
    STA Shot1StopRow            ; C38E
    STA Shot2StopRow            ; C391
    STA Shot3StopRow            ; C394
    LDA #$44                    ; C397
    STA BottomRowXA             ; C399
    LDA #$4C                    ; C39C
    STA BottomRowXB             ; C39E
    LDA #$0C                    ; C3A1
    STA BottomRowPhaseTimer     ; C3A3
    LDA #$19                    ; C3A6
    STA ExplodeSprite           ; C3A8
    LDA #$00                    ; C3AB
    STA ScreenRowCounter        ; C3AD
    STA GameOverDone            ; C3B0
    STA ScoreDigits+3           ; C3B3
    STA ScoreDigits+2           ; C3B6
    STA ScoreDigits+1           ; C3B9
    STA ScoreDigits             ; C3BC
    RTS                         ; C3BF
ClearGrid:
; rows 0-29 x 16 bytes of the grid at $0800 = 0
    LDA #$00                    ; C3C0
    STA GridRow                 ; C3C2
LC3C5:
    LDY #$00                    ; C3C5
    JSR GridRowOffset           ; C3C7
LC3CA:
    JSR GridRowPointer          ; C3CA
    LDA #$00                    ; C3CD
    STA ($00),Y                 ; C3CF
    INY                         ; C3D1
    CPY #$10                    ; C3D2
    BNE LC3CA                   ; C3D4
    INC GridRow                 ; C3D6
    LDA GridRow                 ; C3D9
    CMP #$1E                    ; C3DC
    BNE LC3C5                   ; C3DE
    RTS                         ; C3E0
HandleShipInput:
; Up held: scroll step and ScrollY; Left/Right pressed: ship X $0603 -= / += 8 (limits $44 ...); FindLowestBlockAboveShip after each
    LDA PadHeld                 ; C3E1
    AND #$08                    ; C3E3
    BEQ LC3F5                   ; C3E5
    JSR ScrollInGridRow         ; C3E7
    JSR StepScroll              ; C3EA
    LDA ScrollPos               ; C3ED
    STA ScrollY                 ; C3F0
    JSR FindLowestBlockAboveShip; C3F2
LC3F5:
    LDA PadPressed              ; C3F5
    AND #$02                    ; C3F7
    BEQ LC40B                   ; C3F9
    LDA ShipX                   ; C3FB
    CMP #$44                    ; C3FE
    BEQ LC40B                   ; C400
    SEC                         ; C402
    SBC #$08                    ; C403
    STA ShipX                   ; C405
    JSR FindLowestBlockAboveShip; C408
LC40B:
    LDA PadPressed              ; C40B
    AND #$01                    ; C40D
    BEQ LC421                   ; C40F
    LDA ShipX                   ; C411
    CMP #$BC                    ; C414
    BEQ LC421                   ; C416
    CLC                         ; C418
    ADC #$08                    ; C419
    STA ShipX                   ; C41B
    JSR FindLowestBlockAboveShip; C41E
LC421:
    LDA FireDelay               ; C421
    BEQ LC438                   ; C424
    INC FireDelayTimer          ; C426
    LDA FireDelayTimer          ; C429
    CMP #$0C                    ; C42C
    BNE LC474                   ; C42E
    LDA #$00                    ; C430
    STA FireDelayTimer          ; C432
    STA FireDelay               ; C435
LC438:
    LDA PadPressed              ; C438
    AND #$80                    ; C43A
    BEQ LC474                   ; C43C
    LDA Shot1Active             ; C43E
    BNE LC451                   ; C441
    LDA #$01                    ; C443
    STA Shot1Active             ; C445
    STA FireDelay               ; C448
    STA ShipFlash               ; C44B
    JMP LC474                   ; C44E
LC451:
    LDA Shot2Active             ; C451
    BNE LC464                   ; C454
    LDA #$01                    ; C456
    STA Shot2Active             ; C458
    STA FireDelay               ; C45B
    STA ShipFlash               ; C45E
    JMP LC474                   ; C461
LC464:
    LDA Shot3Active             ; C464
    BNE LC474                   ; C467
    LDA #$01                    ; C469
    STA Shot3Active             ; C46B
    STA ShipFlash               ; C46E
    STA FireDelay               ; C471
LC474:
    LDA PadPressed              ; C474
    AND #$10                    ; C476
    BEQ LC47D                   ; C478
    JSR WaitWhilePaused         ; C47A
LC47D:
    RTS                         ; C47D
DrawShip:
; bank 5 at $8000; sprite 0 (or sprite 1 for 10 frames while $0631 is set) at the ship position $0603/$0604; when $064A = 1, sprites $19-$1C every 5 frames, then lives $0653 -= 1
    LDA #$05                    ; C47E
    STA Addr8000Bank            ; C480
    JSR MapRom8000              ; C482
    LDA ShipLost                ; C485
    CMP #$01                    ; C488
    BEQ LC4BF                   ; C48A
    LDA ShipFlash               ; C48C
    BEQ LC4A9                   ; C48F
    INC ShipFlashTimer          ; C491
    LDA ShipFlashTimer          ; C494
    CMP #$0A                    ; C497
    BEQ LC4A9                   ; C499
    LDA #$01                    ; C49B
    LDX ShipX                   ; C49D
    LDY ShipY                   ; C4A0
    JSR DrawSpriteAt            ; C4A3
    JMP LC4F1                   ; C4A6
LC4A9:
    LDA #$00                    ; C4A9
    STA ShipFlash               ; C4AB
    STA ShipFlashTimer          ; C4AE
    LDA #$00                    ; C4B1
    LDX ShipX                   ; C4B3
    LDY ShipY                   ; C4B6
    JSR DrawSpriteAt            ; C4B9
    JMP LC4F1                   ; C4BC
LC4BF:
    INC ExplodeTimer            ; C4BF
    LDA ExplodeTimer            ; C4C2
    CMP #$05                    ; C4C5
    BNE LC4E5                   ; C4C7
    LDA #$00                    ; C4C9
    STA ExplodeTimer            ; C4CB
    INC ExplodeSprite           ; C4CE
    LDA ExplodeSprite           ; C4D1
    CMP #$1D                    ; C4D4
    BNE LC4E5                   ; C4D6
    LDA #$19                    ; C4D8
    STA ExplodeSprite           ; C4DA
    LDA #$00                    ; C4DD
    STA ShipLost                ; C4DF
    DEC Lives                   ; C4E2
LC4E5:
    LDA ExplodeSprite           ; C4E5
    LDX ShipX                   ; C4E8
    LDY ShipY                   ; C4EB
    JSR DrawSpriteAt            ; C4EE
LC4F1:
    LDA #$12                    ; C4F1
    LDX ShipX                   ; C4F3
    LDY AimMarkerY              ; C4F6
    JSR DrawSpriteAt            ; C4F9
    DEC BottomRowPhaseTimer     ; C4FC
    LDA BottomRowPhaseTimer     ; C4FF
    BNE LC511                   ; C502
    LDA #$0C                    ; C504
    STA BottomRowPhaseTimer     ; C506
    LDA BottomRowPhase          ; C509
    EOR #$01                    ; C50C
    STA BottomRowPhase          ; C50E
LC511:
    DEC BottomRowTimer          ; C511
    LDA BottomRowTimer          ; C514
    BNE LC52D                   ; C517
    LDA #$08                    ; C519
    STA BottomRowTimer          ; C51B
    INC BottomRowSprite         ; C51E
    LDA BottomRowSprite         ; C521
    CMP #$12                    ; C524
    BNE LC52D                   ; C526
    LDA #$10                    ; C528
    STA BottomRowSprite         ; C52A
LC52D:
    LDA BottomRowPhase          ; C52D
    BNE LC555                   ; C530
    LDA BottomRowSprite         ; C532
    LDX BottomRowXA             ; C535
    LDY #$D0                    ; C538
    JSR DrawSpriteAt            ; C53A
    LDA BottomRowXA             ; C53D
    CLC                         ; C540
    ADC #$10                    ; C541
    STA BottomRowXA             ; C543
    LDA BottomRowXA             ; C546
    CMP #$C4                    ; C549
    BNE LC52D                   ; C54B
    LDA #$44                    ; C54D
    STA BottomRowXA             ; C54F
    JMP LC575                   ; C552
LC555:
    LDA BottomRowSprite         ; C555
    LDX BottomRowXB             ; C558
    LDY #$D0                    ; C55B
    JSR DrawSpriteAt            ; C55D
    LDA BottomRowXB             ; C560
    CLC                         ; C563
    ADC #$10                    ; C564
    STA BottomRowXB             ; C566
    LDA BottomRowXB             ; C569
    CMP #$CC                    ; C56C
    BNE LC555                   ; C56E
    LDA #$4C                    ; C570
    STA BottomRowXB             ; C572
LC575:
    LDA Shot1Active             ; C575
    BEQ LC5D4                   ; C578
    LDA ShipLost                ; C57A
    CMP #$01                    ; C57D
    BEQ LC5C7                   ; C57F
    LDA Shot1Launched           ; C581
    BNE LC596                   ; C584
    LDA #$10                    ; C586
    STA SndRequest              ; C588
    LDA ShipX                   ; C58B
    STA Shot1X                  ; C58E
    LDA #$01                    ; C591
    STA Shot1Launched           ; C593
LC596:
    LDA AreaNumber              ; C596
    ASL A                       ; C599
    TAY                         ; C59A
    LDA LD043,Y                 ; C59B
    LDX Shot1X                  ; C59E
    LDY Shot1Y                  ; C5A1
    JSR DrawSpriteAt            ; C5A4
    DEC Shot1Y                  ; C5A7
    DEC Shot1Y                  ; C5AA
    DEC Shot1Y                  ; C5AD
    LDA Shot1Y                  ; C5B0
    LSR A                       ; C5B3
    LSR A                       ; C5B4
    LSR A                       ; C5B5
    CMP Shot1StopRow            ; C5B6
    BPL LC5D4                   ; C5B9
    LDA Shot1X                  ; C5BB
    STA ShotColumnX             ; C5BE
    JSR AttachShotBlock         ; C5C1
    JSR FindShapeToClear        ; C5C4
LC5C7:
    LDA #$00                    ; C5C7
    STA Shot1Active             ; C5C9
    STA Shot1Launched           ; C5CC
    LDA #$D0                    ; C5CF
    STA Shot1Y                  ; C5D1
LC5D4:
    LDA Shot2Active             ; C5D4
    BEQ LC633                   ; C5D7
    LDA ShipLost                ; C5D9
    CMP #$01                    ; C5DC
    BEQ LC626                   ; C5DE
    LDA Shot2Launched           ; C5E0
    BNE LC5F5                   ; C5E3
    LDA #$10                    ; C5E5
    STA SndRequest              ; C5E7
    LDA ShipX                   ; C5EA
    STA Shot2X                  ; C5ED
    LDA #$01                    ; C5F0
    STA Shot2Launched           ; C5F2
LC5F5:
    LDA AreaNumber              ; C5F5
    ASL A                       ; C5F8
    TAY                         ; C5F9
    LDA LD043,Y                 ; C5FA
    LDX Shot2X                  ; C5FD
    LDY Shot2Y                  ; C600
    JSR DrawSpriteAt            ; C603
    DEC Shot2Y                  ; C606
    DEC Shot2Y                  ; C609
    DEC Shot2Y                  ; C60C
    LDA Shot2Y                  ; C60F
    LSR A                       ; C612
    LSR A                       ; C613
    LSR A                       ; C614
    CMP Shot2StopRow            ; C615
    BPL LC633                   ; C618
    LDA Shot2X                  ; C61A
    STA ShotColumnX             ; C61D
    JSR AttachShotBlock         ; C620
    JSR FindShapeToClear        ; C623
LC626:
    LDA #$00                    ; C626
    STA Shot2Active             ; C628
    STA Shot2Launched           ; C62B
    LDA #$D0                    ; C62E
    STA Shot2Y                  ; C630
LC633:
    LDA Shot3Active             ; C633
    BEQ LC692                   ; C636
    LDA ShipLost                ; C638
    CMP #$01                    ; C63B
    BEQ LC685                   ; C63D
    LDA Shot3Launched           ; C63F
    BNE LC654                   ; C642
    LDA #$10                    ; C644
    STA SndRequest              ; C646
    LDA ShipX                   ; C649
    STA Shot3X                  ; C64C
    LDA #$01                    ; C64F
    STA Shot3Launched           ; C651
LC654:
    LDA AreaNumber              ; C654
    ASL A                       ; C657
    TAY                         ; C658
    LDA LD043,Y                 ; C659
    LDX Shot3X                  ; C65C
    LDY Shot3Y                  ; C65F
    JSR DrawSpriteAt            ; C662
    DEC Shot3Y                  ; C665
    DEC Shot3Y                  ; C668
    DEC Shot3Y                  ; C66B
    LDA Shot3Y                  ; C66E
    LSR A                       ; C671
    LSR A                       ; C672
    LSR A                       ; C673
    CMP Shot3StopRow            ; C674
    BPL LC692                   ; C677
    LDA Shot3X                  ; C679
    STA ShotColumnX             ; C67C
    JSR AttachShotBlock         ; C67F
    JSR FindShapeToClear        ; C682
LC685:
    LDA #$00                    ; C685
    STA Shot3Active             ; C687
    STA Shot3Launched           ; C68A
    LDA #$D0                    ; C68D
    STA Shot3Y                  ; C68F
LC692:
    LDA Lives                   ; C692
    CMP #$02                    ; C695
    BEQ LC6A6                   ; C697
    CMP #$01                    ; C699
    BEQ LC6AF                   ; C69B
    LDA #$15                    ; C69D
    LDX #$1C                    ; C69F
    LDY #$E0                    ; C6A1
    JSR DrawSpriteAt            ; C6A3
LC6A6:
    LDA #$15                    ; C6A6
    LDX #$0C                    ; C6A8
    LDY #$E0                    ; C6AA
    JSR DrawSpriteAt            ; C6AC
LC6AF:
    RTS                         ; C6AF
FindLowestBlockInShotColumn:
; column from $0637; scan grid rows $19 down to 1 for a non-zero byte; $064E = 1 when the column is empty
    LDA ShotColumnX             ; C6B0
    LSR A                       ; C6B3
    LSR A                       ; C6B4
    LSR A                       ; C6B5
    SEC                         ; C6B6
    SBC #$08                    ; C6B7
    TAY                         ; C6B9
    LDA #$19                    ; C6BA
    STA GridRow                 ; C6BC
LC6BF:
    JSR GridRowOffset           ; C6BF
    JSR GridRowPointer          ; C6C2
    LDA ($00),Y                 ; C6C5
    CMP #$00                    ; C6C7
    BNE LC6D9                   ; C6C9
    DEC GridRow                 ; C6CB
    LDA GridRow                 ; C6CE
    BNE LC6BF                   ; C6D1
    LDA #$01                    ; C6D3
    STA ColumnLowestBlock       ; C6D5
    RTS                         ; C6D8
LC6D9:
    LDA GridRow                 ; C6D9
    STA ColumnLowestBlock       ; C6DC
    RTS                         ; C6DF
LC6E0:
    RTS                         ; C6E0
StepScroll:
; while $0605 is set: scroll position $0606 -= 1
    LDA ScrollRowsLeft          ; C6E1
    BEQ LC6E0                   ; C6E4
    LDA ScrollPos               ; C6E6
    SEC                         ; C6E9
    SBC #$01                    ; C6EA
    STA ScrollPos               ; C6EC
    LDA ScrollPos               ; C6EF
    BCC LC6F5                   ; C6F2
    RTS                         ; C6F4
LC6F5:
    LDA ScrollPos               ; C6F5
    SEC                         ; C6F8
    SBC #$10                    ; C6F9
    STA ScrollPos               ; C6FB
    DEC ScrollRowsLeft          ; C6FE
    LDA ScrollRowsLeft          ; C701
    AND #$01                    ; C704
    BNE LC70F                   ; C706
    LDA PPUCTRL_Shadow          ; C708
    AND #$FC                    ; C70A
    STA PPUCTRL_Shadow          ; C70C
    RTS                         ; C70E
LC70F:
    LDA PPUCTRL_Shadow          ; C70F
    ORA #$03                    ; C711
    STA PPUCTRL_Shadow          ; C713
    RTS                         ; C715
QueueTopTwoRows:
; QueueScreenBlock: 32 x 2 tiles from screen offset $0040 to PPU address $0000
    LDA #$40                    ; C716
    STA $04                     ; C718
    LDA #$00                    ; C71A
    STA $05                     ; C71C
    LDA #$00                    ; C71E
    STA $02                     ; C720
    LDA #$00                    ; C722
    STA $03                     ; C724
    LDA #$20                    ; C726
    STA $06                     ; C728
    LDA #$02                    ; C72A
    STA $07                     ; C72C
    JSR QueueScreenBlock        ; C72E
    RTS                         ; C731
RowTimes32:
; $0626/$0627 = $0625 * 32
    LDA #$00                    ; C732
    STA RowTimes32Result+1      ; C734
    LDA ScreenRowCounter        ; C737
    STA RowTimes32Result        ; C73A
    ASL RowTimes32Result        ; C73D
    ROL RowTimes32Result+1      ; C740
    ASL RowTimes32Result        ; C743
    ROL RowTimes32Result+1      ; C746
    ASL RowTimes32Result        ; C749
    ROL RowTimes32Result+1      ; C74C
    ASL RowTimes32Result        ; C74F
    ROL RowTimes32Result+1      ; C752
    ASL RowTimes32Result        ; C755
    ROL RowTimes32Result+1      ; C758
    RTS                         ; C75B
QueueGridRowToPpu:
; VRAM queue entry: PPU address from the table at $C7E1 for row $0625, then 16 bytes from the grid at $0800
    LDX VramQueueWrite          ; C75C
    LDA ScreenRowCounter        ; C75E
    ASL A                       ; C761
    TAY                         ; C762
    LDA LC7E1,Y                 ; C763
    STA VramQueue,X             ; C766
    INX                         ; C769
    LDA LC7E2,Y                 ; C76A
    STA VramQueue,X             ; C76D
    INX                         ; C770
    LDA #$0F                    ; C771
    STA VramQueue,X             ; C773
    INX                         ; C776
    STX VramQueueWrite          ; C777
    JSR RowTimes32              ; C779
    LDA #$00                    ; C77C
    STA $00                     ; C77E
    LDA #$08                    ; C780
    STA $01                     ; C782
    LDY #$00                    ; C784
LC786:
    LDX VramQueueWrite          ; C786
    LDA ($00),Y                 ; C788
    STA VramQueue,X             ; C78A
    INX                         ; C78D
    INY                         ; C78E
    STX VramQueueWrite          ; C78F
    CPY #$10                    ; C791
    BNE LC786                   ; C793
    RTS                         ; C795
ScrollInGridRow:
; when the scroll position $0606 & $0F is 0 or 8: row counter $0625 (reload $3B), BuildTopRowLowerHalf or BuildTopRowUpperHalf by $0628, QueueGridRowToPpu, ShiftGridDown
    LDA ScrollPos               ; C796
    AND #$0F                    ; C799
    BEQ LC7A2                   ; C79B
    CMP #$08                    ; C79D
    BEQ LC7A2                   ; C79F
    RTS                         ; C7A1
LC7A2:
    LDA ScreenRowCounter        ; C7A2
    BEQ LC7C3                   ; C7A5
    DEC ScreenRowCounter        ; C7A7
    LDA RowHalfToggle           ; C7AA
    BNE LC7B9                   ; C7AD
    JSR BuildTopRowLowerHalf    ; C7AF
    JSR QueueGridRowToPpu       ; C7B2
    JSR ShiftGridDown           ; C7B5
    RTS                         ; C7B8
LC7B9:
    JSR BuildTopRowUpperHalf    ; C7B9
    JSR QueueGridRowToPpu       ; C7BC
    JSR ShiftGridDown           ; C7BF
    RTS                         ; C7C2
LC7C3:
    LDA #$3B                    ; C7C3
    STA ScreenRowCounter        ; C7C5
    LDA RowHalfToggle           ; C7C8
    BNE LC7D7                   ; C7CB
    JSR BuildTopRowLowerHalf    ; C7CD
    JSR QueueGridRowToPpu       ; C7D0
    JSR ShiftGridDown           ; C7D3
    RTS                         ; C7D6
LC7D7:
    JSR BuildTopRowUpperHalf    ; C7D7
    JSR QueueGridRowToPpu       ; C7DA
    JSR ShiftGridDown           ; C7DD
    RTS                         ; C7E0
LC7E1:
; data region $29C7E1-$29C7E1 (table): bank 14E $C7E1: the high byte ($24) of entry 0 of the 60-entry PPU address table at $C7E1 (high/low byte pairs $2408, $2428 ... one per nametable row), read by LDA $C7E1,Y at $C763 in QueueGridRowToPpu (and at $CAE9, $CB36, $CB8B, $CBD8, $CD77, $CE38, $CF71) with Y = ScreenRowCounter * 2 (LDA $0625 / ASL A at $C75E); ScrollInGridRow counts $0625 down from $3B (reload at $C7C5 when it is 0) to 0 (DEC at $C7A7) and queues a row after each step, so row 0 reads this entry (its low byte at $C7E2 and the rows after it have real read flags); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $C7E0 sets it too; the bytes after it are read in the recordings
    .byte $24
LC7E2:
    .byte $08,$24,$28,$24,$48,$24,$68,$24,$88,$24,$A8,$24,$C8,$24,$E8,$25
    .byte $08,$25,$28,$25,$48,$25,$68,$25,$88,$25,$A8,$25,$C8,$25,$E8,$26
    .byte $08,$26,$28,$26,$48,$26,$68,$26,$88,$26,$A8,$26,$C8,$26,$E8,$27
    .byte $08,$27,$28,$27,$48,$27,$68,$27,$88,$27,$A8,$2C,$08,$2C,$28,$2C
    .byte $48,$2C,$68,$2C,$88,$2C,$A8,$2C,$C8,$2C,$E8,$2D,$08,$2D,$28,$2D
    .byte $48,$2D,$68,$2D,$88,$2D,$A8,$2D,$C8,$2D,$E8,$2E,$08,$2E,$28,$2E
    .byte $48,$2E,$68,$2E,$88,$2E,$A8,$2E,$C8,$2E,$E8,$2F,$08,$2F,$28,$2F
    .byte $48,$2F,$68,$2F,$88,$2F,$A8
BuildTopRowLowerHalf:
; grid row 0 ($0800-$080F) from bytes 2-3 of the tile entry of each of the 8 blocks of the current pattern row (SetRowPatternPointer, SetBlockTilePointer); $0628 = 1
    JSR RowTimes32              ; C859
    JSR SetRowPatternPointer    ; C85C
    LDA RowPatternPtrLo         ; C85F
    STA $00                     ; C862
    LDA RowPatternPtrHi         ; C864
    STA $01                     ; C867
    LDA #$00                    ; C869
    STA PatternIndex            ; C86B
    STA GridColumn              ; C86E
    JMP LC877                   ; C871
LC874:
    INC PatternIndex            ; C874
LC877:
    LDY PatternIndex            ; C877
    LDA ($00),Y                 ; C87A
    STA BlockOffsetLo           ; C87C
    LDA #$00                    ; C87F
    STA BlockOffsetHi           ; C881
    ASL BlockOffsetLo           ; C884
    ROL BlockOffsetHi           ; C887
    ASL BlockOffsetLo           ; C88A
    ROL BlockOffsetHi           ; C88D
    JSR SetBlockTilePointer     ; C890
    LDA BlockTilePtrLo          ; C893
    STA $04                     ; C896
    LDA BlockTilePtrHi          ; C898
    STA $05                     ; C89B
    LDA #$02                    ; C89D
    STA TileByteIndex           ; C89F
LC8A2:
    LDY TileByteIndex           ; C8A2
    LDA ($04),Y                 ; C8A5
    STA GridByte                ; C8A7
    LDA GridByte                ; C8AA
    LDY GridColumn              ; C8AD
    STA EVTType,Y               ; C8B0
    INC GridColumn              ; C8B3
    INC TileByteIndex           ; C8B6
    LDA TileByteIndex           ; C8B9
    CMP #$04                    ; C8BC
    BNE LC8A2                   ; C8BE
    LDA GridColumn              ; C8C0
    CMP #$10                    ; C8C3
    BNE LC874                   ; C8C5
    LDA #$01                    ; C8C7
    STA RowHalfToggle           ; C8C9
    RTS                         ; C8CC
BuildTopRowUpperHalf:
; grid row 0 from bytes 0-1 of each block's tile entry; then the pattern offset $0621/$062A moves back 8 bytes (next block row) and $0628 = 0
    JSR RowTimes32              ; C8CD
    JSR SetRowPatternPointer    ; C8D0
    LDA RowPatternPtrLo         ; C8D3
    STA $00                     ; C8D6
    LDA RowPatternPtrHi         ; C8D8
    STA $01                     ; C8DB
    LDA #$00                    ; C8DD
    STA PatternIndex            ; C8DF
    STA GridColumn              ; C8E2
    JMP LC8EB                   ; C8E5
LC8E8:
    INC PatternIndex            ; C8E8
LC8EB:
    LDY PatternIndex            ; C8EB
    LDA ($00),Y                 ; C8EE
    STA BlockOffsetLo           ; C8F0
    LDA #$00                    ; C8F3
    STA BlockOffsetHi           ; C8F5
    ASL BlockOffsetLo           ; C8F8
    ROL BlockOffsetHi           ; C8FB
    ASL BlockOffsetLo           ; C8FE
    ROL BlockOffsetHi           ; C901
    JSR SetBlockTilePointer     ; C904
    LDA BlockTilePtrLo          ; C907
    STA $04                     ; C90A
    LDA BlockTilePtrHi          ; C90C
    STA $05                     ; C90F
    LDA #$00                    ; C911
    STA TileByteIndex           ; C913
LC916:
    LDY TileByteIndex           ; C916
    LDA ($04),Y                 ; C919
    STA GridByte                ; C91B
    LDA GridByte                ; C91E
    LDY GridColumn              ; C921
    STA EVTType,Y               ; C924
    INC GridColumn              ; C927
    INC TileByteIndex           ; C92A
    LDA TileByteIndex           ; C92D
    CMP #$02                    ; C930
    BNE LC916                   ; C932
    LDA GridColumn              ; C934
    CMP #$10                    ; C937
    BNE LC8E8                   ; C939
    LDA PatternOffsetLo         ; C93B
    SEC                         ; C93E
    SBC #$08                    ; C93F
    STA PatternOffsetLo         ; C941
    CMP #$F8                    ; C944
    BNE LC94B                   ; C946
    DEC PatternOffsetHi         ; C948
LC94B:
    LDA #$00                    ; C94B
    STA RowHalfToggle           ; C94D
    RTS                         ; C950
GridRowOffset:
; $0636/$0638 = grid row $063A * 16
    LDA #$00                    ; C951
    STA GridRowOffsetHi         ; C953
    LDA GridRow                 ; C956
    STA GridRowOffsetLo         ; C959
    ASL GridRowOffsetLo         ; C95C
    ROL GridRowOffsetHi         ; C95F
    ASL GridRowOffsetLo         ; C962
    ROL GridRowOffsetHi         ; C965
    ASL GridRowOffsetLo         ; C968
    ROL GridRowOffsetHi         ; C96B
    ASL GridRowOffsetLo         ; C96E
    ROL GridRowOffsetHi         ; C971
    RTS                         ; C974
SetRowPatternPointer:
; $065C/$065B = data table base for area $0601 (0, 1 or 2) + $0621/$062A
    LDA AreaNumber              ; C975
    CMP #$01                    ; C978
    BEQ LC994                   ; C97A
    CMP #$02                    ; C97C
    BEQ LC9A8                   ; C97E
    LDA #$01                    ; C980
    CLC                         ; C982
    ADC PatternOffsetLo         ; C983
    STA RowPatternPtrLo         ; C986
    LDA #$A0                    ; C989
    ADC PatternOffsetHi         ; C98B
    STA RowPatternPtrHi         ; C98E
    JMP LC9B9                   ; C991
LC994:
    LDA #$69                    ; C994
    CLC                         ; C996
    ADC PatternOffsetLo         ; C997
    STA RowPatternPtrLo         ; C99A
    LDA #$AA                    ; C99D
    ADC PatternOffsetHi         ; C99F
    STA RowPatternPtrHi         ; C9A2
    JMP LC9B9                   ; C9A5
LC9A8:
    LDA #$11                    ; C9A8
    CLC                         ; C9AA
    ADC PatternOffsetLo         ; C9AB
    STA RowPatternPtrLo         ; C9AE
    LDA #$B5                    ; C9B1
    ADC PatternOffsetHi         ; C9B3
    STA RowPatternPtrHi         ; C9B6
LC9B9:
    RTS                         ; C9B9
SetBlockTilePointer:
; $065E/$065D = tile table base for area $0601 (0, 1 or 2) + $0629/$0620
    LDA AreaNumber              ; C9BA
    CMP #$01                    ; C9BD
    BEQ LC9D9                   ; C9BF
    CMP #$02                    ; C9C1
    BEQ LC9ED                   ; C9C3
    LDA #$81                    ; C9C5
    CLC                         ; C9C7
    ADC BlockOffsetLo           ; C9C8
    STA BlockTilePtrLo          ; C9CB
    LDA #$A9                    ; C9CE
    ADC BlockOffsetHi           ; C9D0
    STA BlockTilePtrHi          ; C9D3
    JMP LC9FE                   ; C9D6
LC9D9:
    LDA #$E9                    ; C9D9
    CLC                         ; C9DB
    ADC BlockOffsetLo           ; C9DC
    STA BlockTilePtrLo          ; C9DF
    LDA #$B3                    ; C9E2
    ADC BlockOffsetHi           ; C9E4
    STA BlockTilePtrHi          ; C9E7
    JMP LC9FE                   ; C9EA
LC9ED:
    LDA #$91                    ; C9ED
    CLC                         ; C9EF
    ADC BlockOffsetLo           ; C9F0
    STA BlockTilePtrLo          ; C9F3
    LDA #$BE                    ; C9F6
    ADC BlockOffsetHi           ; C9F8
    STA BlockTilePtrHi          ; C9FB
LC9FE:
    RTS                         ; C9FE
FindLowestBlockAboveShip:
; column from ship X $0603; scan grid rows $1A down to 1 for a non-zero byte; $0602 = 4 when the column is empty
    LDA ShipX                   ; C9FF
    LSR A                       ; CA02
    LSR A                       ; CA03
    LSR A                       ; CA04
    SEC                         ; CA05
    SBC #$08                    ; CA06
    TAY                         ; CA08
    LDA #$1A                    ; CA09
    STA GridRow                 ; CA0B
LCA0E:
    JSR GridRowOffset           ; CA0E
    JSR GridRowPointer          ; CA11
    LDA ($00),Y                 ; CA14
    CMP #$00                    ; CA16
    BNE LCA28                   ; CA18
    DEC GridRow                 ; CA1A
    LDA GridRow                 ; CA1D
    BNE LCA0E                   ; CA20
    LDA #$04                    ; CA22
    STA AimMarkerY              ; CA24
    RTS                         ; CA27
LCA28:
    ASL GridRow                 ; CA28
    ASL GridRow                 ; CA2B
    ASL GridRow                 ; CA2E
    LDA ScrollPos               ; CA31
    AND #$07                    ; CA34
    STA GridColumn              ; CA36
    LDA GridRow                 ; CA39
    SEC                         ; CA3C
    SBC GridColumn              ; CA3D
    CLC                         ; CA40
    ADC #$04                    ; CA41
    STA AimMarkerY              ; CA43
    RTS                         ; CA46
ShiftGridDown:
; rows 26 down to 1: copy each grid row's 16 bytes into the row below
    LDA #$1B                    ; CA47
    STA GridRow                 ; CA49
LCA4C:
    DEC GridRow                 ; CA4C
    JSR GridRowOffset           ; CA4F
    LDA #$00                    ; CA52
    STA GridColumn              ; CA54
    LDA #$10                    ; CA57
    STA GridCellIndex           ; CA59
LCA5C:
    LDY GridColumn              ; CA5C
    JSR GridRowPointer          ; CA5F
    LDA ($00),Y                 ; CA62
    STA GridByte                ; CA64
    LDY GridCellIndex           ; CA67
    JSR GridRowPointer          ; CA6A
    LDA GridByte                ; CA6D
    STA ($00),Y                 ; CA70
    INC GridColumn              ; CA72
    INC GridCellIndex           ; CA75
    LDA GridColumn              ; CA78
    CMP #$10                    ; CA7B
    BNE LCA5C                   ; CA7D
    LDA GridRow                 ; CA7F
    BNE LCA4C                   ; CA82
    RTS                         ; CA84
AttachShotBlock:
; column from the shot X $0637; scans grid rows from $1A up for a $06/$1A or $07/$15 tile and writes $1A or $15 into the cell below, queuing each changed tile to the VRAM queue (row addresses $C7E1)
    LDA ShotColumnX             ; CA85
    LSR A                       ; CA88
    LSR A                       ; CA89
    LSR A                       ; CA8A
    SEC                         ; CA8B
    SBC #$08                    ; CA8C
    TAY                         ; CA8E
    STA GridColumn              ; CA8F
    LDA #$1A                    ; CA92
    STA GridRow                 ; CA94
LCA97:
    JSR GridRowOffset           ; CA97
    JSR GridRowPointer          ; CA9A
    LDA ($00),Y                 ; CA9D
    STY GridCellIndex           ; CA9F
    LDA ScreenRowCounter        ; CAA2
    CLC                         ; CAA5
    ADC GridRow                 ; CAA6
    STA ScreenRowOfGridRow      ; CAA9
    CMP #$3C                    ; CAAC
    BMI LCAB6                   ; CAAE
    SEC                         ; CAB0
    SBC #$3C                    ; CAB1
    STA ScreenRowOfGridRow      ; CAB3
LCAB6:
    LDA ($00),Y                 ; CAB6
    CMP #$06                    ; CAB8
    BEQ LCAD7                   ; CABA
    CMP #$1A                    ; CABC
    BEQ LCAD7                   ; CABE
    CMP #$07                    ; CAC0
    BNE LCAC7                   ; CAC2
    JMP LCB59                   ; CAC4
LCAC7:
    CMP #$15                    ; CAC7
    BNE LCACE                   ; CAC9
    JMP LCB59                   ; CACB
LCACE:
    DEC GridRow                 ; CACE
    LDA GridRow                 ; CAD1
    BNE LCA97                   ; CAD4
    RTS                         ; CAD6
LCAD7:
    LDA GridCellIndex           ; CAD7
    CLC                         ; CADA
    ADC #$10                    ; CADB
    TAY                         ; CADD
    LDA #$1A                    ; CADE
    STA ($00),Y                 ; CAE0
    LDX VramQueueWrite          ; CAE2
    LDA ScreenRowOfGridRow      ; CAE4
    ASL A                       ; CAE7
    TAY                         ; CAE8
    LDA LC7E1,Y                 ; CAE9
    STA VramQueue,X             ; CAEC
    INX                         ; CAEF
    LDA LC7E2,Y                 ; CAF0
    CLC                         ; CAF3
    ADC GridColumn              ; CAF4
    STA VramQueue,X             ; CAF7
    INX                         ; CAFA
    LDA #$00                    ; CAFB
    STA VramQueue,X             ; CAFD
    INX                         ; CB00
    LDA #$1A                    ; CB01
    STA VramQueue,X             ; CB03
    INX                         ; CB06
    STX VramQueueWrite          ; CB07
    LDA GridCellIndex           ; CB09
    CLC                         ; CB0C
    ADC #$11                    ; CB0D
    TAY                         ; CB0F
    LDA ($00),Y                 ; CB10
    CMP #$1A                    ; CB12
    BNE LCB58                   ; CB14
    LDY GridCellIndex           ; CB16
    INY                         ; CB19
    LDA ($00),Y                 ; CB1A
    CMP #$07                    ; CB1C
    BEQ LCB24                   ; CB1E
    CMP #$15                    ; CB20
    BNE LCB58                   ; CB22
LCB24:
    LDA GridCellIndex           ; CB24
    CLC                         ; CB27
    ADC #$11                    ; CB28
    TAY                         ; CB2A
    LDA #$15                    ; CB2B
    STA ($00),Y                 ; CB2D
    LDX VramQueueWrite          ; CB2F
    LDA ScreenRowOfGridRow      ; CB31
    ASL A                       ; CB34
    TAY                         ; CB35
    LDA LC7E1,Y                 ; CB36
    STA VramQueue,X             ; CB39
    INX                         ; CB3C
    LDA LC7E2,Y                 ; CB3D
    CLC                         ; CB40
    ADC GridColumn              ; CB41
    ADC #$01                    ; CB44
    STA VramQueue,X             ; CB46
    INX                         ; CB49
    LDA #$00                    ; CB4A
    STA VramQueue,X             ; CB4C
    INX                         ; CB4F
    LDA #$15                    ; CB50
    STA VramQueue,X             ; CB52
    INX                         ; CB55
    STX VramQueueWrite          ; CB56
LCB58:
    RTS                         ; CB58
LCB59:
    LDA GridCellIndex           ; CB59
    CLC                         ; CB5C
    ADC #$0F                    ; CB5D
    TAY                         ; CB5F
    LDA ($00),Y                 ; CB60
    CMP #$07                    ; CB62
    BNE LCB69                   ; CB64
    JMP LCAD7                   ; CB66
LCB69:
    LDA GridCellIndex           ; CB69
    CLC                         ; CB6C
    ADC #$0F                    ; CB6D
    TAY                         ; CB6F
    LDA ($00),Y                 ; CB70
    CMP #$00                    ; CB72
    BNE LCB79                   ; CB74
    JMP LCAD7                   ; CB76
LCB79:
    LDA GridCellIndex           ; CB79
    CLC                         ; CB7C
    ADC #$10                    ; CB7D
    TAY                         ; CB7F
    LDA #$15                    ; CB80
    STA ($00),Y                 ; CB82
    LDX VramQueueWrite          ; CB84
    LDA ScreenRowOfGridRow      ; CB86
    ASL A                       ; CB89
    TAY                         ; CB8A
    LDA LC7E1,Y                 ; CB8B
    STA VramQueue,X             ; CB8E
    INX                         ; CB91
    LDA LC7E2,Y                 ; CB92
    CLC                         ; CB95
    ADC GridColumn              ; CB96
    STA VramQueue,X             ; CB99
    INX                         ; CB9C
    LDA #$00                    ; CB9D
    STA VramQueue,X             ; CB9F
    INX                         ; CBA2
    LDA #$15                    ; CBA3
    STA VramQueue,X             ; CBA5
    INX                         ; CBA8
    STX VramQueueWrite          ; CBA9
    LDA GridCellIndex           ; CBAB
    CLC                         ; CBAE
    ADC #$11                    ; CBAF
    TAY                         ; CBB1
    LDA ($00),Y                 ; CBB2
    CMP #$1A                    ; CBB4
    BNE LCBFA                   ; CBB6
    LDY GridCellIndex           ; CBB8
    INY                         ; CBBB
    LDA ($00),Y                 ; CBBC
    CMP #$07                    ; CBBE
    BEQ LCBC6                   ; CBC0
    CMP #$15                    ; CBC2
    BNE LCBFA                   ; CBC4
LCBC6:
    LDA GridCellIndex           ; CBC6
    CLC                         ; CBC9
    ADC #$11                    ; CBCA
    TAY                         ; CBCC
    LDA #$15                    ; CBCD
    STA ($00),Y                 ; CBCF
    LDX VramQueueWrite          ; CBD1
    LDA ScreenRowOfGridRow      ; CBD3
    ASL A                       ; CBD6
    TAY                         ; CBD7
    LDA LC7E1,Y                 ; CBD8
    STA VramQueue,X             ; CBDB
    INX                         ; CBDE
    LDA LC7E2,Y                 ; CBDF
    CLC                         ; CBE2
    ADC GridColumn              ; CBE3
    ADC #$01                    ; CBE6
    STA VramQueue,X             ; CBE8
    INX                         ; CBEB
    LDA #$00                    ; CBEC
    STA VramQueue,X             ; CBEE
    INX                         ; CBF1
    LDA #$15                    ; CBF2
    STA VramQueue,X             ; CBF4
    INX                         ; CBF7
    STX VramQueueWrite          ; CBF8
LCBFA:
    RTS                         ; CBFA
FindShapeToClear:
; scans the grid for a $06 tile followed by $07 tiles over a row starting with $1A and no $15/$1A for the same width; records it ($0643/$0644/$0646/$0640/$0648) and sets $0642, $0649 and the score flag $0652
    LDA #$1A                    ; CBFB
    STA GridRow                 ; CBFD
LCC00:
    LDA #$00                    ; CC00
    STA GridColumn              ; CC02
    STA ShapeScanCount          ; CC05
LCC08:
    LDY GridColumn              ; CC08
    JSR GridRowOffset           ; CC0B
    JSR GridRowPointer          ; CC0E
    LDA ($00),Y                 ; CC11
    STY GridCellIndex           ; CC13
    LDA GridRow                 ; CC16
    STA GridByte                ; CC19
    LDA ($00),Y                 ; CC1C
    CMP #$06                    ; CC1E
    BEQ LCC25                   ; CC20
    JMP LCCC1                   ; CC22
LCC25:
    INY                         ; CC25
    INC ShapeWidth              ; CC26
    JSR GridRowPointer          ; CC29
    LDA ($00),Y                 ; CC2C
    CMP #$07                    ; CC2E
    BEQ LCC25                   ; CC30
    DEC ShapeWidth              ; CC32
    INC GridRow                 ; CC35
    JSR GridRowOffset           ; CC38
    LDY GridCellIndex           ; CC3B
    JSR GridRowPointer          ; CC3E
    LDA ($00),Y                 ; CC41
    CMP #$1A                    ; CC43
    BEQ LCC4A                   ; CC45
    JMP LCCC1                   ; CC47
LCC4A:
    INY                         ; CC4A
    INC ShapeScanCount          ; CC4B
    JSR GridRowPointer          ; CC4E
    LDA ($00),Y                 ; CC51
    CMP #$15                    ; CC53
    BEQ LCC5A                   ; CC55
    JMP LCCC1                   ; CC57
LCC5A:
    LDA ShapeScanCount          ; CC5A
    CMP ShapeWidth              ; CC5D
    BNE LCC4A                   ; CC60
    LDA #$00                    ; CC62
    STA ShapeScanCount          ; CC64
    LDY GridCellIndex           ; CC67
    INC GridRow                 ; CC6A
    JSR GridRowOffset           ; CC6D
    JSR GridRowPointer          ; CC70
    LDA ($00),Y                 ; CC73
    CMP #$1A                    ; CC75
    BEQ LCC4A                   ; CC77
LCC79:
    INY                         ; CC79
    INC ShapeScanCount          ; CC7A
    JSR GridRowPointer          ; CC7D
    LDA ($00),Y                 ; CC80
    CMP #$15                    ; CC82
    BEQ LCCC1                   ; CC84
    CMP #$1A                    ; CC86
    BEQ LCCC1                   ; CC88
    LDA ShapeScanCount          ; CC8A
    CMP ShapeWidth              ; CC8D
    BNE LCC79                   ; CC90
    LDA #$01                    ; CC92
    STA ShapeClearPending       ; CC94
    STA ShapeErasePending       ; CC97
    STA ScoreAddPending         ; CC9A
    LDA GridRow                 ; CC9D
    STA ShapeBottomRow          ; CCA0
    SEC                         ; CCA3
    SBC #$02                    ; CCA4
    STA EraseRow                ; CCA6
    LDA ShapeWidth              ; CCA9
    STA ShapeWidthFound         ; CCAC
    LDA GridByte                ; CCAF
    STA ShapeTopRow             ; CCB2
    LDA GridCellIndex           ; CCB5
    STA ShapeColumn             ; CCB8
    LDA ScreenRowCounter        ; CCBB
    STA ShapeScreenRow          ; CCBE
LCCC1:
    LDA #$00                    ; CCC1
    STA ShapeWidth              ; CCC3
    STA ShapeScanCount          ; CCC6
    LDA GridByte                ; CCC9
    STA GridRow                 ; CCCC
    INC GridColumn              ; CCCF
    LDA GridColumn              ; CCD2
    CMP #$10                    ; CCD5
    BEQ LCCDC                   ; CCD7
    JMP LCC08                   ; CCD9
LCCDC:
    DEC GridRow                 ; CCDC
    LDA GridRow                 ; CCDF
    BEQ LCCE7                   ; CCE2
    JMP LCC00                   ; CCE4
LCCE7:
    RTS                         ; CCE7
GridRowPointer:
; ($00) = $0800 + $0636/$0638 (start of grid row $063A)
    LDA #$00                    ; CCE8
    CLC                         ; CCEA
    ADC GridRowOffsetLo         ; CCEB
    STA $00                     ; CCEE
    LDA #$08                    ; CCF0
    ADC GridRowOffsetHi         ; CCF2
    STA $01                     ; CCF5
    RTS                         ; CCF7
LCCF8:
    RTS                         ; CCF8
ClearShapeFromGrid:
; when $0642: zeroes the grid cells of the shape found by FindShapeToClear (rows $0643 up to $0640, width $0644+1 from column $0646); $0642 = 0
    LDA ShapeClearPending       ; CCF9
    BEQ LCCF8                   ; CCFC
    LDA ShapeBottomRow          ; CCFE
    STA GridRow                 ; CD01
    LDA ShapeWidthFound         ; CD04
    CLC                         ; CD07
    ADC #$01                    ; CD08
    STA GridColumn              ; CD0A
LCD0D:
    LDY ShapeColumn             ; CD0D
    DEC GridRow                 ; CD10
    JSR GridRowOffset           ; CD13
LCD16:
    JSR GridRowPointer          ; CD16
    LDA #$00                    ; CD19
    STA ($00),Y                 ; CD1B
    INY                         ; CD1D
    INC ClearColumnCount        ; CD1E
    LDA ClearColumnCount        ; CD21
    CMP GridColumn              ; CD24
    BPL LCD2C                   ; CD27
    JMP LCD16                   ; CD29
LCD2C:
    LDA #$00                    ; CD2C
    STA ClearColumnCount        ; CD2E
    LDA GridRow                 ; CD31
    CMP ShapeTopRow             ; CD34
    BNE LCD0D                   ; CD37
    LDA #$00                    ; CD39
    STA ShapeClearPending       ; CD3B
    RTS                         ; CD3E
LCD3F:
    RTS                         ; CD3F
QueueShapeEraseTile:
; when $0649: sound $13, queues one blank tile of the shape's screen area per call (counters $0645/$0650/$064F); $0649 = 0 when done
    LDA ShapeErasePending       ; CD40
    BEQ LCD3F                   ; CD43
    LDA #$13                    ; CD45
    STA SndRequest              ; CD47
    LDA ShapeWidthFound         ; CD4A
    CLC                         ; CD4D
    ADC #$01                    ; CD4E
    STA GridColumn              ; CD50
    LDA ShapeTopRow             ; CD53
    SEC                         ; CD56
    SBC #$02                    ; CD57
    STA GridCellIndex           ; CD59
    LDA ShapeScreenRow          ; CD5C
    CLC                         ; CD5F
    ADC EraseRow                ; CD60
    STA ScreenRowOfGridRow      ; CD63
    CMP #$3C                    ; CD66
    BMI LCD70                   ; CD68
    SEC                         ; CD6A
    SBC #$3C                    ; CD6B
    STA ScreenRowOfGridRow      ; CD6D
LCD70:
    LDX VramQueueWrite          ; CD70
    LDA ScreenRowOfGridRow      ; CD72
    ASL A                       ; CD75
    TAY                         ; CD76
    LDA LC7E1,Y                 ; CD77
    STA VramQueue,X             ; CD7A
    INX                         ; CD7D
    LDA LC7E2,Y                 ; CD7E
    CLC                         ; CD81
    ADC ShapeColumn             ; CD82
    ADC EraseColumn             ; CD85
    STA VramQueue,X             ; CD88
    INX                         ; CD8B
    LDA #$00                    ; CD8C
    STA VramQueue,X             ; CD8E
    INX                         ; CD91
    STX VramQueueWrite          ; CD92
    LDX VramQueueWrite          ; CD94
    LDA #$00                    ; CD96
    STA VramQueue,X             ; CD98
    INX                         ; CD9B
    STX VramQueueWrite          ; CD9C
    INC EraseColumn             ; CD9E
    INC EraseColumnCount        ; CDA1
    LDA EraseColumnCount        ; CDA4
    CMP GridColumn              ; CDA7
    BNE LCDC4                   ; CDAA
    LDA #$00                    ; CDAC
    STA EraseColumnCount        ; CDAE
    STA EraseColumn             ; CDB1
    DEC EraseRow                ; CDB4
    LDA EraseRow                ; CDB7
    CMP GridCellIndex           ; CDBA
    BNE LCDC4                   ; CDBD
    LDA #$00                    ; CDBF
    STA ShapeErasePending       ; CDC1
LCDC4:
    RTS                         ; CDC4
CheckBlocksAtBottom:
; any non-zero byte in grid row $1B: $064A = 1 and sound $12
    LDA #$1B                    ; CDC5
    STA GridRow                 ; CDC7
    LDY #$00                    ; CDCA
    JSR GridRowOffset           ; CDCC
    JSR GridRowPointer          ; CDCF
LCDD2:
    LDA ($00),Y                 ; CDD2
    CMP #$00                    ; CDD4
    BNE LCDE0                   ; CDD6
    INY                         ; CDD8
    CPY #$10                    ; CDD9
    BNE LCDD2                   ; CDDB
    JMP LCDEA                   ; CDDD
LCDE0:
    LDA #$01                    ; CDE0
    STA ShipLost                ; CDE2
    LDA #$12                    ; CDE5
    STA SndRequest              ; CDE7
LCDEA:
    RTS                         ; CDEA
WaitWhilePaused:
; until Start is pressed: pads, QueueGridRowScrolled, sprite $16 at ($80,$78), EndFrame; then a loop over the rows from $1A down
    LDA #$1C                    ; CDEB
    STA GridRow                 ; CDED
LCDF0:
    JSR JmpClrACTFun            ; CDF0
    JSR JmpBiosKeyFun           ; CDF3
    LDA PadPressed              ; CDF6
    AND #$10                    ; CDF8
    BNE LCE0E                   ; CDFA
    JSR QueueGridRowScrolled    ; CDFC
    LDA #$16                    ; CDFF
    LDX #$80                    ; CE01
    LDY #$78                    ; CE03
    JSR DrawSpriteAt            ; CE05
    JSR EndFrame                ; CE08
    JMP LCDF0                   ; CE0B
LCE0E:
    LDA #$1A                    ; CE0E
    STA GridRow                 ; CE10
LCE13:
    LDA GridRow                 ; CE13
    CMP #$00                    ; CE16
    BEQ LCE75                   ; CE18
    LDA ScreenRowCounter        ; CE1A
    CLC                         ; CE1D
    ADC GridRow                 ; CE1E
    SEC                         ; CE21
    SBC #$01                    ; CE22
    STA ScreenRowOfGridRow      ; CE24
    CMP #$3C                    ; CE27
    BMI LCE31                   ; CE29
    SEC                         ; CE2B
    SBC #$3C                    ; CE2C
    STA ScreenRowOfGridRow      ; CE2E
LCE31:
    LDX VramQueueWrite          ; CE31
    LDA ScreenRowOfGridRow      ; CE33
    ASL A                       ; CE36
    TAY                         ; CE37
    LDA LC7E1,Y                 ; CE38
    STA VramQueue,X             ; CE3B
    INX                         ; CE3E
    LDA LC7E2,Y                 ; CE3F
    STA VramQueue,X             ; CE42
    INX                         ; CE45
    LDA #$0F                    ; CE46
    STA VramQueue,X             ; CE48
    INX                         ; CE4B
    STX VramQueueWrite          ; CE4C
    JSR GridRowOffset           ; CE4E
    JSR GridRowPointer          ; CE51
    LDY #$00                    ; CE54
LCE56:
    LDX VramQueueWrite          ; CE56
    LDA ($00),Y                 ; CE58
    STA VramQueue,X             ; CE5A
    INX                         ; CE5D
    INY                         ; CE5E
    STX VramQueueWrite          ; CE5F
    CPY #$10                    ; CE61
    BNE LCE56                   ; CE63
    DEC GridRow                 ; CE65
    LDA GridRow                 ; CE68
    AND #$04                    ; CE6B
    BNE LCE13                   ; CE6D
    JSR EndFrame                ; CE6F
    JMP LCE13                   ; CE72
LCE75:
    RTS                         ; CE75
ClearGridAfterLoss:
; when $064A = 1: QueueGridRowScrolled, ClearGrid
    LDA ShipLost                ; CE76
    CMP #$01                    ; CE79
    BNE LCE83                   ; CE7B
    JSR QueueGridRowScrolled    ; CE7D
    JSR ClearGrid               ; CE80
LCE83:
    RTS                         ; CE83
UpdateScore:
; when $0652 is set, count up the decimal digits $0656-$0659; then draw them and sprite 3 at ($28,$10) with DrawSpriteAt
    LDA ScoreAddPending         ; CE84
    BEQ LCEB9                   ; CE87
    INC ScoreDigits             ; CE89
    LDA ScoreDigits             ; CE8C
    CMP #$0A                    ; CE8F
    BNE LCEB9                   ; CE91
    LDA #$00                    ; CE93
    STA ScoreDigits             ; CE95
    INC ScoreDigits+1           ; CE98
    LDA ScoreDigits+1           ; CE9B
    CMP #$0A                    ; CE9E
    BNE LCEB9                   ; CEA0
    LDA #$00                    ; CEA2
    STA ScoreDigits+1           ; CEA4
    INC ScoreDigits+2           ; CEA7
    LDA ScoreDigits+2           ; CEAA
    CMP #$0A                    ; CEAD
    BNE LCEB9                   ; CEAF
    LDA #$00                    ; CEB1
    STA ScoreDigits+2           ; CEB3
    INC ScoreDigits+3           ; CEB6
LCEB9:
    LDA #$03                    ; CEB9
    LDX #$28                    ; CEBB
    LDY #$10                    ; CEBD
    JSR DrawSpriteAt            ; CEBF
    LDA ScoreDigits             ; CEC2
    ASL A                       ; CEC5
    TAY                         ; CEC6
    LDA LD02F,Y                 ; CEC7
    LDX #$20                    ; CECA
    LDY #$10                    ; CECC
    JSR DrawSpriteAt            ; CECE
    LDA ScoreDigits+1           ; CED1
    ASL A                       ; CED4
    TAY                         ; CED5
    LDA LD02F,Y                 ; CED6
    LDX #$18                    ; CED9
    LDY #$10                    ; CEDB
    JSR DrawSpriteAt            ; CEDD
    LDA ScoreDigits+2           ; CEE0
    ASL A                       ; CEE3
    TAY                         ; CEE4
    LDA LD02F,Y                 ; CEE5
    LDX #$10                    ; CEE8
    LDY #$10                    ; CEEA
    JSR DrawSpriteAt            ; CEEC
    LDA ScoreDigits+3           ; CEEF
    ASL A                       ; CEF2
    TAY                         ; CEF3
    LDA LD02F,Y                 ; CEF4
    LDX #$08                    ; CEF7
    LDY #$10                    ; CEF9
    JSR DrawSpriteAt            ; CEFB
    LDA #$00                    ; CEFE
    STA ScoreAddPending         ; CF00
    RTS                         ; CF03
AdvanceAreaWhenScrollEnds:
; when the scroll counter $0605 is 0: 96 frames of DrawShip and EndFrame, then area $0601 + 1
    LDA ScrollRowsLeft          ; CF04
    BNE LCF24                   ; CF07
LCF09:
    JSR JmpClrACTFun            ; CF09
    JSR DrawShip                ; CF0C
    JSR EndFrame                ; CF0F
    INC AreaEndTimer            ; CF12
    LDA AreaEndTimer            ; CF15
    CMP #$60                    ; CF18
    BNE LCF09                   ; CF1A
    LDA #$00                    ; CF1C
    STA AreaEndTimer            ; CF1E
    INC AreaNumber              ; CF21
LCF24:
    RTS                         ; CF24
WaitGameOver:
; when lives $0653 = 0: until A is pressed, sprite $17 at ($80,$78) each frame; then $0654 = 1
    LDA Lives                   ; CF25
    BNE LCF4E                   ; CF28
    JSR JmpClrACTFun            ; CF2A
    JSR JmpBiosKeyFun           ; CF2D
    LDA PadPressed              ; CF30
    AND #$80                    ; CF32
    BNE LCF48                   ; CF34
    JSR QueueGridRowScrolled    ; CF36
    LDA #$17                    ; CF39
    LDX #$80                    ; CF3B
    LDY #$78                    ; CF3D
    JSR DrawSpriteAt            ; CF3F
    JSR EndFrame                ; CF42
    JMP WaitGameOver            ; CF45
LCF48:
    LDA #$01                    ; CF48
    STA GameOverDone            ; CF4A
    RTS                         ; CF4D
LCF4E:
    RTS                         ; CF4E
QueueGridRowScrolled:
; unless $063A = $FF: row ($0625 + $063A) mod 60 -> PPU address from the table at $C7E1, queue the grid row
    LDA GridRow                 ; CF4F
    CMP #$FF                    ; CF52
    BEQ LCFA8                   ; CF54
    LDA ScreenRowCounter        ; CF56
    CLC                         ; CF59
    ADC GridRow                 ; CF5A
    STA ScreenRowOfGridRow      ; CF5D
    CMP #$3C                    ; CF60
    BMI LCF6A                   ; CF62
    SEC                         ; CF64
    SBC #$3C                    ; CF65
    STA ScreenRowOfGridRow      ; CF67
LCF6A:
    LDX VramQueueWrite          ; CF6A
    LDA ScreenRowOfGridRow      ; CF6C
    ASL A                       ; CF6F
    TAY                         ; CF70
    LDA LC7E1,Y                 ; CF71
    STA VramQueue,X             ; CF74
    INX                         ; CF77
    LDA LC7E2,Y                 ; CF78
    STA VramQueue,X             ; CF7B
    INX                         ; CF7E
    LDA #$0F                    ; CF7F
    STA VramQueue,X             ; CF81
    INX                         ; CF84
    STX VramQueueWrite          ; CF85
    LDY #$00                    ; CF87
LCF89:
    LDX VramQueueWrite          ; CF89
    LDA #$00                    ; CF8B
    STA VramQueue,X             ; CF8D
    INX                         ; CF90
    INY                         ; CF91
    STX VramQueueWrite          ; CF92
    CPY #$10                    ; CF94
    BNE LCF89                   ; CF96
    DEC GridRow                 ; CF98
    LDA GridRow                 ; CF9B
    AND #$04                    ; CF9E
    BNE QueueGridRowScrolled    ; CFA0
    JSR EndFrame                ; CFA2
    JMP QueueGridRowScrolled    ; CFA5
LCFA8:
    RTS                         ; CFA8
SetAreaPalette:
; palette buffer colours for area $0601
    LDA AreaNumber              ; CFA9
    CMP #$01                    ; CFAC
    BNE LCFED                   ; CFAE
    LDA #$3F                    ; CFB0
    STA PaletteBuffer           ; CFB2
    LDA #$35                    ; CFB5
    STA PaletteBytes+1          ; CFB7
    LDA #$36                    ; CFBA
    STA PaletteBytes+2          ; CFBC
    LDA #$19                    ; CFBF
    STA PaletteBytes+3          ; CFC1
    LDA #$3C                    ; CFC4
    STA PaletteBytes+32         ; CFC6
    LDA #$1C                    ; CFC9
    STA PaletteBytes+33         ; CFCB
    LDA #$00                    ; CFCE
    STA PaletteBytes+34         ; CFD0
    LDA #$38                    ; CFD3
    STA PaletteBytes+35         ; CFD5
    LDA #$25                    ; CFD8
    STA PaletteBytes+64         ; CFDA
    LDA #$3F                    ; CFDD
    STA PaletteBytes+65         ; CFDF
    LDA #$3F                    ; CFE2
    STA PaletteBytes+66         ; CFE4
    LDA #$3F                    ; CFE7
    STA PaletteBytes+67         ; CFE9
    RTS                         ; CFEC
LCFED:
    LDA AreaNumber              ; CFED
    BNE LD02E                   ; CFF0
    LDA #$3F                    ; CFF2
    STA PaletteBuffer           ; CFF4
    LDA #$27                    ; CFF7
    STA PaletteBytes+1          ; CFF9
    LDA #$28                    ; CFFC
    STA PaletteBytes+2          ; CFFE
    LDA #$12                    ; D001
    STA PaletteBytes+3          ; D003
    LDA #$3C                    ; D006
    STA PaletteBytes+32         ; D008
    LDA #$1C                    ; D00B
    STA PaletteBytes+33         ; D00D
    LDA #$00                    ; D010
    STA PaletteBytes+34         ; D012
    LDA #$38                    ; D015
    STA PaletteBytes+35         ; D017
    LDA #$17                    ; D01A
    STA PaletteBytes+64         ; D01C
    LDA #$3F                    ; D01F
    STA PaletteBytes+65         ; D021
    LDA #$3F                    ; D024
    STA PaletteBytes+66         ; D026
    LDA #$3F                    ; D029
    STA PaletteBytes+67         ; D02B
LD02E:
    RTS                         ; D02E
LD02F:
; data region $29D02F-$29D02F (table): bank 14E $D02F: low byte of word 0 of the score digit table at $D02F = sprite frame of digit 0 ($03), read by LDA $D02F,Y in UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with Y = digit * 2 (LDA ScoreDigits+n / ASL A / TAY; the digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD): a digit 0 reads this byte, like the low bytes of words 1-9 noted after it; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $D02E sets it too
    .byte $03
; data region $29D030-$29D030 (unused): bank 14E $D030: high byte of word 0 of the score digit table at $D02F: its readers (LDA $D02F,Y at $CEC7, $CED6, $CEE5, $CEF4 with Y = digit * 2) read only the even offsets, like the high bytes of words 1-9 noted after it; no read flag in the log
    .byte $00,$04
; data region $29D032-$29D032 (unused): high byte of word 1 of the score digit table $D02F (bank 14E): its readers (LDA $D02F,Y at $CEC7, $CED6, $CEE5, $CEF4 with Y = digit * 2) read only the low bytes
    .byte $00
; data region $29D033-$29D033 (table): score digit table $D02F (bank 14E): low byte of word 2 = sprite frame of digit 2, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $05
; data region $29D034-$29D034 (unused): high byte of word 2 of the score digit table $D02F (bank 14E): its readers (LDA $D02F,Y at $CEC7, $CED6, $CEE5, $CEF4 with Y = digit * 2) read only the low bytes
    .byte $00
; data region $29D035-$29D035 (table): score digit table $D02F (bank 14E): low byte of word 3 = sprite frame of digit 3, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $06
; data region $29D036-$29D036 (unused): high byte of word 3 of the score digit table $D02F (bank 14E): its readers (LDA $D02F,Y at $CEC7, $CED6, $CEE5, $CEF4 with Y = digit * 2) read only the low bytes
    .byte $00
; data region $29D037-$29D037 (table): score digit table $D02F (bank 14E): low byte of word 4 = sprite frame of digit 4, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $07
; data region $29D038-$29D038 (unused): high byte of word 4 of the score digit table $D02F (bank 14E): its readers (LDA $D02F,Y at $CEC7, $CED6, $CEE5, $CEF4 with Y = digit * 2) read only the low bytes
    .byte $00
; data region $29D039-$29D039 (table): score digit table $D02F (bank 14E): low byte of word 5 = sprite frame of digit 5, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $08
; data region $29D03A-$29D03A (unused): high byte of word 5 of the score digit table $D02F (bank 14E): its readers (LDA $D02F,Y at $CEC7, $CED6, $CEE5, $CEF4 with Y = digit * 2) read only the low bytes
    .byte $00
; data region $29D03B-$29D03B (table): score digit table $D02F (bank 14E): low byte of word 6 = sprite frame of digit 6, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $09
; data region $29D03C-$29D03C (unused): high byte of word 6 of the score digit table $D02F (bank 14E): its readers (LDA $D02F,Y at $CEC7, $CED6, $CEE5, $CEF4 with Y = digit * 2) read only the low bytes
    .byte $00
; data region $29D03D-$29D03D (table): score digit table $D02F (bank 14E): low byte of word 7 = sprite frame of digit 7, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $0A
; data region $29D03E-$29D03E (unused): high byte of word 7 of the score digit table $D02F (bank 14E): its readers (LDA $D02F,Y at $CEC7, $CED6, $CEE5, $CEF4 with Y = digit * 2) read only the low bytes
    .byte $00
; data region $29D03F-$29D03F (table): score digit table $D02F (bank 14E): low byte of word 8 = sprite frame of digit 8, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $0B
; data region $29D040-$29D040 (unused): high byte of word 8 of the score digit table $D02F (bank 14E): its readers (LDA $D02F,Y at $CEC7, $CED6, $CEE5, $CEF4 with Y = digit * 2) read only the low bytes
    .byte $00
; data region $29D041-$29D041 (table): score digit table $D02F (bank 14E): low byte of word 9 = sprite frame of digit 9, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $0C
; data region $29D042-$29D042 (unused): high byte of word 9 of the score digit table $D02F (bank 14E): its readers (LDA $D02F,Y at $CEC7, $CED6, $CEE5, $CEF4 with Y = digit * 2) read only the low bytes
    .byte $00
LD043:
    .byte $0D,$00,$0E,$00,$0F,$00,$00,$00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF
    .byte $E1,$FF,$DB,$FF,$D5,$FF,$CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF
    .byte $B0,$FF,$AA,$FF,$A4,$FF,$9F,$FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF
    .byte $82,$FF,$7D,$FF,$78,$FF,$72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF
    .byte $59,$FF,$55,$FF,$50,$FF,$4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF
    .byte $37,$FF,$33,$FF,$2F,$FF,$2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF
    .byte $1C,$FF,$19,$FF,$16,$FF,$14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF
    .byte $0A,$FF,$08,$FF,$07,$FF,$05,$FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF
    .byte $01,$FF,$01,$FF,$01,$FF,$00,$FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF
    .byte $02,$FF,$03,$FF,$04,$FF,$05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF
    .byte $0D,$FF,$0F,$FF,$12,$FF,$14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF
    .byte $22,$FF,$25,$FF,$28,$FF,$2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF
    .byte $3F,$FF,$43,$FF,$47,$FF,$4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF
    .byte $63,$FF,$68,$FF,$6D,$FF,$72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF
    .byte $8D,$FF,$93,$FF,$99,$FF,$9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF
    .byte $BC,$FF,$C2,$FF,$C8,$FF,$CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF
    .byte $EE,$FF,$F4,$FF,$FA,$FF,$00,$00,$06,$00,$0C,$00,$12,$00,$19,$00
    .byte $1F,$00,$25,$00,$2B,$00,$31,$00,$38,$00,$3E,$00,$44,$00,$4A,$00
    .byte $50,$00,$56,$00,$5C,$00,$61,$00,$67,$00,$6D,$00,$73,$00,$78,$00
    .byte $7E,$00,$83,$00,$88,$00,$8E,$00,$93,$00,$98,$00,$9D,$00,$A2,$00
    .byte $A7,$00,$AB,$00,$B0,$00,$B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5,$00
    .byte $C9,$00,$CD,$00,$D1,$00,$D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1,$00
    .byte $E4,$00,$E7,$00,$EA,$00,$EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4,$00
    .byte $F6,$00,$F8,$00,$F9,$00,$FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE,$00
    .byte $FF,$00,$FF,$00,$FF,$00,$00
; data region $29D1CA-$29D1CA (unused): high byte of the word $0100 at entry 192 of the library sine table $D049 (the same variant as Road Race $CED0 and Fungi); no operand, pointer word or immediate pair in Space Shooter reaches the math tables (only a coincidental CMP immediate pair at bank 14D $89AD)
    .byte $01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00,$FB
    .byte $00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00,$EC
    .byte $00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00,$D4
    .byte $00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00,$B5
    .byte $00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00,$8E
    .byte $00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00,$61
    .byte $00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00,$31
    .byte $00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
; data region $29D249-$29D24A (unused): the word $0100, first entry of the library cosine table $D249; same check as $D1CA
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
; data region $29D449-$29D549 (unused): bank 14E $D449-$D549: an arctangent table of 256 bytes plus one byte $20, the same 257 bytes as Earth'sstarfighter's table at $8E28 (bank 040, read there by its aiming routine with LDA $8E28,Y); no instruction in Space Shooter has an operand in $D449-$D549 and no recording reads it (docs/unused.md: bank 14E tables with no caller)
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
; data region $29D54A-$29D589 (unused): 64-byte library table after the arctangent table $D449 (two runs of 32 stepping by 8), the same bytes as Road Race $D251, Paddle Ball $DF87 and Go Bang $D6CD; no reference in Space Shooter
    .incbin "baserom.bin", $29D54A, $0AB6   ; 0% drawn as graphics
