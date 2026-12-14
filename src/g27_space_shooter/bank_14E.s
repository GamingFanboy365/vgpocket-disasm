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
    .byte $60
InitGameVars:
; lives $0653 = 3, selection cursor at ($78,$B0)
    LDA #$03                    ; C13C
    STA $0653                   ; C13E
    LDA #$78                    ; C141
    STA $0660                   ; C143
    LDA #$B0                    ; C146
    STA $065F                   ; C148
    RTS                         ; C14B
RunAreaSelect:
; stage 0 screen; cursor sprite $14 at $0660/$065F moved by Left/Right in steps of $20; A picks the area $0601 from the cursor X ($78, $98, ...)
    LDA #$00                    ; C14C
    STA $58                     ; C14E
    LDA #$00                    ; C150
    STA $59                     ; C152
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
    STA $B3                     ; C16A
    JSR SetSpriteChrBanks       ; C16C
    LDA #$7F                    ; C16F
    STA $04                     ; C171
    LDA #$84                    ; C173
    STA $05                     ; C175
    JSR LoadPaletteBlocks       ; C177
    JSR ScreenOn                ; C17A
LC17D:
    JSR JmpClrACTFun            ; C17D
    LDA #$14                    ; C180
    LDX $0660                   ; C182
    LDY $065F                   ; C185
    JSR DrawSpriteAt            ; C188
    JSR EndFrame                ; C18B
    JSR JmpBiosKeyFun           ; C18E
    LDA PadPressed              ; C191
    AND #$02                    ; C193
    BEQ LC1A9                   ; C195
    LDA $0660                   ; C197
    CMP #$78                    ; C19A
    BEQ LC1A9                   ; C19C
    SEC                         ; C19E
    SBC #$20                    ; C19F
    STA $0660                   ; C1A1
    LDA #$10                    ; C1A4
    STA $05CD                   ; C1A6
LC1A9:
    LDA PadPressed              ; C1A9
    AND #$01                    ; C1AB
    BEQ LC1C1                   ; C1AD
    LDA $0660                   ; C1AF
    CMP #$B8                    ; C1B2
    BEQ LC1C1                   ; C1B4
    CLC                         ; C1B6
    ADC #$20                    ; C1B7
    STA $0660                   ; C1B9
    LDA #$10                    ; C1BC
    STA $05CD                   ; C1BE
LC1C1:
    LDA PadPressed              ; C1C1
    AND #$80                    ; C1C3
    BEQ LC17D                   ; C1C5
    LDA #$11                    ; C1C7
    STA $05CD                   ; C1C9
    LDA $0660                   ; C1CC
    CMP #$78                    ; C1CF
    BNE LC1DB                   ; C1D1
    LDA #$00                    ; C1D3
    STA $0601                   ; C1D5
    JMP LC1EF                   ; C1D8
LC1DB:
    LDA $0660                   ; C1DB
    CMP #$98                    ; C1DE
    BNE LC1EA                   ; C1E0
    LDA #$01                    ; C1E2
    STA $0601                   ; C1E4
    JMP LC1EF                   ; C1E7
LC1EA:
    LDA #$02                    ; C1EA
    STA $0601                   ; C1EC
LC1EF:
    JSR ScreenOff               ; C1EF
    RTS                         ; C1F2
RunGame:
; InitPlayVars, ClearGrid, stage 1 screen, palettes, QueueTopTwoRows, ScreenOn, then the frame loop
    JSR InitPlayVars            ; C1F3
    JSR ClearGrid               ; C1F6
    LDA $0601                   ; C1F9
    STA $065A                   ; C1FC
    LDA #$00                    ; C1FF
    STA $58                     ; C201
    LDA #$00                    ; C203
    STA $59                     ; C205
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
    STA $B3                     ; C21D
    JSR SetSpriteChrBanks       ; C21F
    LDA #$7F                    ; C222
    STA $04                     ; C224
    LDA #$84                    ; C226
    STA $05                     ; C228
    JSR LoadPaletteBlocks       ; C22A
    JSR QueueTopTwoRows         ; C22D
    JSR ScreenOn                ; C230
LC233:
    JSR SetAreaPalette          ; C233
    JSR JmpClrACTFun            ; C236
    INC $062F                   ; C239
    LDA $062F                   ; C23C
    CMP #$0B                    ; C23F
    BNE LC253                   ; C241
    LDA #$00                    ; C243
    STA $062F                   ; C245
    JSR ScrollInGridRow         ; C248
    JSR StepScroll              ; C24B
    LDA $0606                   ; C24E
    STA ScrollY                 ; C251
LC253:
    JSR FindLowestBlockAboveShip; C253
    LDA $064A                   ; C256
    CMP #$01                    ; C259
    BEQ LC266                   ; C25B
    JSR JmpBiosKeyFun           ; C25D
    JSR HandleShipInput         ; C260
    JSR CheckBlocksAtBottom     ; C263
LC266:
    JSR DrawShip                ; C266
    JSR ClearGridAfterLoss      ; C269
    LDA $060A                   ; C26C
    STA $0637                   ; C26F
    JSR FindLowestBlockInShotColumn; C272
    LDA $064E                   ; C275
    STA $063B                   ; C278
    LDA $0615                   ; C27B
    STA $0637                   ; C27E
    JSR FindLowestBlockInShotColumn; C281
    LDA $064E                   ; C284
    STA $063C                   ; C287
    LDA $0617                   ; C28A
    STA $0637                   ; C28D
    JSR FindLowestBlockInShotColumn; C290
    LDA $064E                   ; C293
    STA $063D                   ; C296
    JSR ClearShapeFromGrid      ; C299
    JSR QueueShapeEraseTile     ; C29C
    JSR UpdateScore             ; C29F
    JSR AdvanceAreaWhenScrollEnds; C2A2
    LDA $0601                   ; C2A5
    CMP #$03                    ; C2A8
    BEQ LC2C6                   ; C2AA
    CMP $065A                   ; C2AC
    BEQ LC2B4                   ; C2AF
    JMP RunGame                 ; C2B1
LC2B4:
    JSR WaitGameOver            ; C2B4
    LDA $0654                   ; C2B7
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
    .byte $A5,$40,$29,$03,$20,$49,$E1,$F0,$C2,$F1,$C2,$F2,$C2,$F3,$C2,$60
    .byte $60,$60,$60
InitPlayVars:
; ship at X $84 / Y $E0 ($0603/$0604), scroll and grid state cleared
    LDA #$E0                    ; C2F4
    STA $0604                   ; C2F6
    LDA #$84                    ; C2F9
    STA $0603                   ; C2FB
    LDA #$14                    ; C2FE
    STA $0605                   ; C300
    LDA #$00                    ; C303
    STA $0606                   ; C305
    LDA #$08                    ; C308
    STA $0602                   ; C30A
    LDA #$08                    ; C30D
    STA $0608                   ; C30F
    LDA #$10                    ; C312
    STA $0607                   ; C314
    LDA #$D0                    ; C317
    STA $0609                   ; C319
    STA $0616                   ; C31C
    STA $0618                   ; C31F
    LDA #$00                    ; C322
    STA $0613                   ; C324
    LDA #$00                    ; C327
    STA $060B                   ; C329
    STA $0619                   ; C32C
    STA $061A                   ; C32F
    STA $061B                   ; C332
    STA $061C                   ; C335
    STA $061D                   ; C338
    LDA #$00                    ; C33B
    STA $0614                   ; C33D
    STA $0631                   ; C340
    STA $0652                   ; C343
    STA $064A                   ; C346
    STA $0634                   ; C349
    STA $0650                   ; C34C
    STA $0655                   ; C34F
    STA $064B                   ; C352
    STA $062F                   ; C355
    STA $0632                   ; C358
    LDA #$08                    ; C35B
    STA $062A                   ; C35D
    LDA #$F0                    ; C360
    STA $0621                   ; C362
    LDA #$08                    ; C365
    STA $060E                   ; C367
    LDA #$00                    ; C36A
    STA $060F                   ; C36C
    STA $0623                   ; C36F
    LDA #$00                    ; C372
    STA $0600                   ; C374
    STA $063F                   ; C377
    STA $0644                   ; C37A
    STA $0645                   ; C37D
    STA $0647                   ; C380
    STA $0642                   ; C383
    STA $0649                   ; C386
    LDA #$01                    ; C389
    STA $064E                   ; C38B
    STA $063B                   ; C38E
    STA $063C                   ; C391
    STA $063D                   ; C394
    LDA #$44                    ; C397
    STA $0630                   ; C399
    LDA #$4C                    ; C39C
    STA $0633                   ; C39E
    LDA #$0C                    ; C3A1
    STA $0635                   ; C3A3
    LDA #$19                    ; C3A6
    STA $064C                   ; C3A8
    LDA #$00                    ; C3AB
    STA $0625                   ; C3AD
    STA $0654                   ; C3B0
    STA $0659                   ; C3B3
    STA $0658                   ; C3B6
    STA $0657                   ; C3B9
    STA $0656                   ; C3BC
    RTS                         ; C3BF
ClearGrid:
; rows 0-29 x 16 bytes of the grid at $0800 = 0
    LDA #$00                    ; C3C0
    STA $063A                   ; C3C2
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
    INC $063A                   ; C3D6
    LDA $063A                   ; C3D9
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
    LDA $0606                   ; C3ED
    STA ScrollY                 ; C3F0
    JSR FindLowestBlockAboveShip; C3F2
LC3F5:
    LDA PadPressed              ; C3F5
    AND #$02                    ; C3F7
    BEQ LC40B                   ; C3F9
    LDA $0603                   ; C3FB
    CMP #$44                    ; C3FE
    BEQ LC40B                   ; C400
    SEC                         ; C402
    SBC #$08                    ; C403
    STA $0603                   ; C405
    JSR FindLowestBlockAboveShip; C408
LC40B:
    LDA PadPressed              ; C40B
    AND #$01                    ; C40D
    BEQ LC421                   ; C40F
    LDA $0603                   ; C411
    CMP #$BC                    ; C414
    BEQ LC421                   ; C416
    CLC                         ; C418
    ADC #$08                    ; C419
    STA $0603                   ; C41B
    JSR FindLowestBlockAboveShip; C41E
LC421:
    LDA $0614                   ; C421
    BEQ LC438                   ; C424
    INC $0613                   ; C426
    LDA $0613                   ; C429
    CMP #$0C                    ; C42C
    BNE LC474                   ; C42E
    LDA #$00                    ; C430
    STA $0613                   ; C432
    STA $0614                   ; C435
LC438:
    LDA PadPressed              ; C438
    AND #$80                    ; C43A
    BEQ LC474                   ; C43C
    LDA $060B                   ; C43E
    BNE LC451                   ; C441
    LDA #$01                    ; C443
    STA $060B                   ; C445
    STA $0614                   ; C448
    STA $0631                   ; C44B
    JMP LC474                   ; C44E
LC451:
    LDA $0619                   ; C451
    BNE LC464                   ; C454
    LDA #$01                    ; C456
    STA $0619                   ; C458
    STA $0614                   ; C45B
    STA $0631                   ; C45E
    JMP LC474                   ; C461
LC464:
    LDA $061A                   ; C464
    BNE LC474                   ; C467
    LDA #$01                    ; C469
    STA $061A                   ; C46B
    STA $0631                   ; C46E
    STA $0614                   ; C471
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
    LDA $064A                   ; C485
    CMP #$01                    ; C488
    BEQ LC4BF                   ; C48A
    LDA $0631                   ; C48C
    BEQ LC4A9                   ; C48F
    INC $0632                   ; C491
    LDA $0632                   ; C494
    CMP #$0A                    ; C497
    BEQ LC4A9                   ; C499
    LDA #$01                    ; C49B
    LDX $0603                   ; C49D
    LDY $0604                   ; C4A0
    JSR DrawSpriteAt            ; C4A3
    JMP LC4F1                   ; C4A6
LC4A9:
    LDA #$00                    ; C4A9
    STA $0631                   ; C4AB
    STA $0632                   ; C4AE
    LDA #$00                    ; C4B1
    LDX $0603                   ; C4B3
    LDY $0604                   ; C4B6
    JSR DrawSpriteAt            ; C4B9
    JMP LC4F1                   ; C4BC
LC4BF:
    INC $064B                   ; C4BF
    LDA $064B                   ; C4C2
    CMP #$05                    ; C4C5
    BNE LC4E5                   ; C4C7
    LDA #$00                    ; C4C9
    STA $064B                   ; C4CB
    INC $064C                   ; C4CE
    LDA $064C                   ; C4D1
    CMP #$1D                    ; C4D4
    BNE LC4E5                   ; C4D6
    LDA #$19                    ; C4D8
    STA $064C                   ; C4DA
    LDA #$00                    ; C4DD
    STA $064A                   ; C4DF
    DEC $0653                   ; C4E2
LC4E5:
    LDA $064C                   ; C4E5
    LDX $0603                   ; C4E8
    LDY $0604                   ; C4EB
    JSR DrawSpriteAt            ; C4EE
LC4F1:
    LDA #$12                    ; C4F1
    LDX $0603                   ; C4F3
    LDY $0602                   ; C4F6
    JSR DrawSpriteAt            ; C4F9
    DEC $0635                   ; C4FC
    LDA $0635                   ; C4FF
    BNE LC511                   ; C502
    LDA #$0C                    ; C504
    STA $0635                   ; C506
    LDA $0634                   ; C509
    EOR #$01                    ; C50C
    STA $0634                   ; C50E
LC511:
    DEC $0608                   ; C511
    LDA $0608                   ; C514
    BNE LC52D                   ; C517
    LDA #$08                    ; C519
    STA $0608                   ; C51B
    INC $0607                   ; C51E
    LDA $0607                   ; C521
    CMP #$12                    ; C524
    BNE LC52D                   ; C526
    LDA #$10                    ; C528
    STA $0607                   ; C52A
LC52D:
    LDA $0634                   ; C52D
    BNE LC555                   ; C530
    LDA $0607                   ; C532
    LDX $0630                   ; C535
    LDY #$D0                    ; C538
    JSR DrawSpriteAt            ; C53A
    LDA $0630                   ; C53D
    CLC                         ; C540
    ADC #$10                    ; C541
    STA $0630                   ; C543
    LDA $0630                   ; C546
    CMP #$C4                    ; C549
    BNE LC52D                   ; C54B
    LDA #$44                    ; C54D
    STA $0630                   ; C54F
    JMP LC575                   ; C552
LC555:
    LDA $0607                   ; C555
    LDX $0633                   ; C558
    LDY #$D0                    ; C55B
    JSR DrawSpriteAt            ; C55D
    LDA $0633                   ; C560
    CLC                         ; C563
    ADC #$10                    ; C564
    STA $0633                   ; C566
    LDA $0633                   ; C569
    CMP #$CC                    ; C56C
    BNE LC555                   ; C56E
    LDA #$4C                    ; C570
    STA $0633                   ; C572
LC575:
    LDA $060B                   ; C575
    BEQ LC5D4                   ; C578
    LDA $064A                   ; C57A
    CMP #$01                    ; C57D
    BEQ LC5C7                   ; C57F
    LDA $061B                   ; C581
    BNE LC596                   ; C584
    LDA #$10                    ; C586
    STA $05CD                   ; C588
    LDA $0603                   ; C58B
    STA $060A                   ; C58E
    LDA #$01                    ; C591
    STA $061B                   ; C593
LC596:
    LDA $0601                   ; C596
    ASL A                       ; C599
    TAY                         ; C59A
    LDA LD043,Y                 ; C59B
    LDX $060A                   ; C59E
    LDY $0609                   ; C5A1
    JSR DrawSpriteAt            ; C5A4
    DEC $0609                   ; C5A7
    DEC $0609                   ; C5AA
    DEC $0609                   ; C5AD
    LDA $0609                   ; C5B0
    LSR A                       ; C5B3
    LSR A                       ; C5B4
    LSR A                       ; C5B5
    CMP $063B                   ; C5B6
    BPL LC5D4                   ; C5B9
    LDA $060A                   ; C5BB
    STA $0637                   ; C5BE
    JSR AttachShotBlock         ; C5C1
    JSR FindShapeToClear        ; C5C4
LC5C7:
    LDA #$00                    ; C5C7
    STA $060B                   ; C5C9
    STA $061B                   ; C5CC
    LDA #$D0                    ; C5CF
    STA $0609                   ; C5D1
LC5D4:
    LDA $0619                   ; C5D4
    BEQ LC633                   ; C5D7
    LDA $064A                   ; C5D9
    CMP #$01                    ; C5DC
    BEQ LC626                   ; C5DE
    LDA $061C                   ; C5E0
    BNE LC5F5                   ; C5E3
    LDA #$10                    ; C5E5
    STA $05CD                   ; C5E7
    LDA $0603                   ; C5EA
    STA $0615                   ; C5ED
    LDA #$01                    ; C5F0
    STA $061C                   ; C5F2
LC5F5:
    LDA $0601                   ; C5F5
    ASL A                       ; C5F8
    TAY                         ; C5F9
    LDA LD043,Y                 ; C5FA
    LDX $0615                   ; C5FD
    LDY $0616                   ; C600
    JSR DrawSpriteAt            ; C603
    DEC $0616                   ; C606
    DEC $0616                   ; C609
    DEC $0616                   ; C60C
    LDA $0616                   ; C60F
    LSR A                       ; C612
    LSR A                       ; C613
    LSR A                       ; C614
    CMP $063C                   ; C615
    BPL LC633                   ; C618
    LDA $0615                   ; C61A
    STA $0637                   ; C61D
    JSR AttachShotBlock         ; C620
    JSR FindShapeToClear        ; C623
LC626:
    LDA #$00                    ; C626
    STA $0619                   ; C628
    STA $061C                   ; C62B
    LDA #$D0                    ; C62E
    STA $0616                   ; C630
LC633:
    LDA $061A                   ; C633
    BEQ LC692                   ; C636
    LDA $064A                   ; C638
    CMP #$01                    ; C63B
    BEQ LC685                   ; C63D
    LDA $061D                   ; C63F
    BNE LC654                   ; C642
    LDA #$10                    ; C644
    STA $05CD                   ; C646
    LDA $0603                   ; C649
    STA $0617                   ; C64C
    LDA #$01                    ; C64F
    STA $061D                   ; C651
LC654:
    LDA $0601                   ; C654
    ASL A                       ; C657
    TAY                         ; C658
    LDA LD043,Y                 ; C659
    LDX $0617                   ; C65C
    LDY $0618                   ; C65F
    JSR DrawSpriteAt            ; C662
    DEC $0618                   ; C665
    DEC $0618                   ; C668
    DEC $0618                   ; C66B
    LDA $0618                   ; C66E
    LSR A                       ; C671
    LSR A                       ; C672
    LSR A                       ; C673
    CMP $063D                   ; C674
    BPL LC692                   ; C677
    LDA $0617                   ; C679
    STA $0637                   ; C67C
    JSR AttachShotBlock         ; C67F
    JSR FindShapeToClear        ; C682
LC685:
    LDA #$00                    ; C685
    STA $061A                   ; C687
    STA $061D                   ; C68A
    LDA #$D0                    ; C68D
    STA $0618                   ; C68F
LC692:
    LDA $0653                   ; C692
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
    LDA $0637                   ; C6B0
    LSR A                       ; C6B3
    LSR A                       ; C6B4
    LSR A                       ; C6B5
    SEC                         ; C6B6
    SBC #$08                    ; C6B7
    TAY                         ; C6B9
    LDA #$19                    ; C6BA
    STA $063A                   ; C6BC
LC6BF:
    JSR GridRowOffset           ; C6BF
    JSR GridRowPointer          ; C6C2
    LDA ($00),Y                 ; C6C5
    CMP #$00                    ; C6C7
    BNE LC6D9                   ; C6C9
    DEC $063A                   ; C6CB
    LDA $063A                   ; C6CE
    BNE LC6BF                   ; C6D1
    LDA #$01                    ; C6D3
    STA $064E                   ; C6D5
    RTS                         ; C6D8
LC6D9:
    LDA $063A                   ; C6D9
    STA $064E                   ; C6DC
    RTS                         ; C6DF
LC6E0:
    RTS                         ; C6E0
StepScroll:
; while $0605 is set: scroll position $0606 -= 1
    LDA $0605                   ; C6E1
    BEQ LC6E0                   ; C6E4
    LDA $0606                   ; C6E6
    SEC                         ; C6E9
    SBC #$01                    ; C6EA
    STA $0606                   ; C6EC
    LDA $0606                   ; C6EF
    BCC LC6F5                   ; C6F2
    RTS                         ; C6F4
LC6F5:
    LDA $0606                   ; C6F5
    SEC                         ; C6F8
    SBC #$10                    ; C6F9
    STA $0606                   ; C6FB
    DEC $0605                   ; C6FE
    LDA $0605                   ; C701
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
    STA $0627                   ; C734
    LDA $0625                   ; C737
    STA $0626                   ; C73A
    ASL $0626                   ; C73D
    ROL $0627                   ; C740
    ASL $0626                   ; C743
    ROL $0627                   ; C746
    ASL $0626                   ; C749
    ROL $0627                   ; C74C
    ASL $0626                   ; C74F
    ROL $0627                   ; C752
    ASL $0626                   ; C755
    ROL $0627                   ; C758
    RTS                         ; C75B
QueueGridRowToPpu:
; VRAM queue entry: PPU address from the table at $C7E1 for row $0625, then 16 bytes from the grid at $0800
    LDX VramQueueWrite          ; C75C
    LDA $0625                   ; C75E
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
    LDA $0606                   ; C796
    AND #$0F                    ; C799
    BEQ LC7A2                   ; C79B
    CMP #$08                    ; C79D
    BEQ LC7A2                   ; C79F
    RTS                         ; C7A1
LC7A2:
    LDA $0625                   ; C7A2
    BEQ LC7C3                   ; C7A5
    DEC $0625                   ; C7A7
    LDA $0628                   ; C7AA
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
    STA $0625                   ; C7C5
    LDA $0628                   ; C7C8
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
    LDA $065C                   ; C85F
    STA $00                     ; C862
    LDA $065B                   ; C864
    STA $01                     ; C867
    LDA #$00                    ; C869
    STA $061E                   ; C86B
    STA $0623                   ; C86E
    JMP LC877                   ; C871
LC874:
    INC $061E                   ; C874
LC877:
    LDY $061E                   ; C877
    LDA ($00),Y                 ; C87A
    STA $0629                   ; C87C
    LDA #$00                    ; C87F
    STA $0620                   ; C881
    ASL $0629                   ; C884
    ROL $0620                   ; C887
    ASL $0629                   ; C88A
    ROL $0620                   ; C88D
    JSR SetBlockTilePointer     ; C890
    LDA $065E                   ; C893
    STA $04                     ; C896
    LDA $065D                   ; C898
    STA $05                     ; C89B
    LDA #$02                    ; C89D
    STA $061F                   ; C89F
LC8A2:
    LDY $061F                   ; C8A2
    LDA ($04),Y                 ; C8A5
    STA $062E                   ; C8A7
    LDA $062E                   ; C8AA
    LDY $0623                   ; C8AD
    STA EVTType,Y               ; C8B0
    INC $0623                   ; C8B3
    INC $061F                   ; C8B6
    LDA $061F                   ; C8B9
    CMP #$04                    ; C8BC
    BNE LC8A2                   ; C8BE
    LDA $0623                   ; C8C0
    CMP #$10                    ; C8C3
    BNE LC874                   ; C8C5
    LDA #$01                    ; C8C7
    STA $0628                   ; C8C9
    RTS                         ; C8CC
BuildTopRowUpperHalf:
; grid row 0 from bytes 0-1 of each block's tile entry; then the pattern offset $0621/$062A moves back 8 bytes (next block row) and $0628 = 0
    JSR RowTimes32              ; C8CD
    JSR SetRowPatternPointer    ; C8D0
    LDA $065C                   ; C8D3
    STA $00                     ; C8D6
    LDA $065B                   ; C8D8
    STA $01                     ; C8DB
    LDA #$00                    ; C8DD
    STA $061E                   ; C8DF
    STA $0623                   ; C8E2
    JMP LC8EB                   ; C8E5
LC8E8:
    INC $061E                   ; C8E8
LC8EB:
    LDY $061E                   ; C8EB
    LDA ($00),Y                 ; C8EE
    STA $0629                   ; C8F0
    LDA #$00                    ; C8F3
    STA $0620                   ; C8F5
    ASL $0629                   ; C8F8
    ROL $0620                   ; C8FB
    ASL $0629                   ; C8FE
    ROL $0620                   ; C901
    JSR SetBlockTilePointer     ; C904
    LDA $065E                   ; C907
    STA $04                     ; C90A
    LDA $065D                   ; C90C
    STA $05                     ; C90F
    LDA #$00                    ; C911
    STA $061F                   ; C913
LC916:
    LDY $061F                   ; C916
    LDA ($04),Y                 ; C919
    STA $062E                   ; C91B
    LDA $062E                   ; C91E
    LDY $0623                   ; C921
    STA EVTType,Y               ; C924
    INC $0623                   ; C927
    INC $061F                   ; C92A
    LDA $061F                   ; C92D
    CMP #$02                    ; C930
    BNE LC916                   ; C932
    LDA $0623                   ; C934
    CMP #$10                    ; C937
    BNE LC8E8                   ; C939
    LDA $0621                   ; C93B
    SEC                         ; C93E
    SBC #$08                    ; C93F
    STA $0621                   ; C941
    CMP #$F8                    ; C944
    BNE LC94B                   ; C946
    DEC $062A                   ; C948
LC94B:
    LDA #$00                    ; C94B
    STA $0628                   ; C94D
    RTS                         ; C950
GridRowOffset:
; $0636/$0638 = grid row $063A * 16
    LDA #$00                    ; C951
    STA $0638                   ; C953
    LDA $063A                   ; C956
    STA $0636                   ; C959
    ASL $0636                   ; C95C
    ROL $0638                   ; C95F
    ASL $0636                   ; C962
    ROL $0638                   ; C965
    ASL $0636                   ; C968
    ROL $0638                   ; C96B
    ASL $0636                   ; C96E
    ROL $0638                   ; C971
    RTS                         ; C974
SetRowPatternPointer:
; $065C/$065B = data table base for area $0601 (0, 1 or 2) + $0621/$062A
    LDA $0601                   ; C975
    CMP #$01                    ; C978
    BEQ LC994                   ; C97A
    CMP #$02                    ; C97C
    BEQ LC9A8                   ; C97E
    LDA #$01                    ; C980
    CLC                         ; C982
    ADC $0621                   ; C983
    STA $065C                   ; C986
    LDA #$A0                    ; C989
    ADC $062A                   ; C98B
    STA $065B                   ; C98E
    JMP LC9B9                   ; C991
LC994:
    LDA #$69                    ; C994
    CLC                         ; C996
    ADC $0621                   ; C997
    STA $065C                   ; C99A
    LDA #$AA                    ; C99D
    ADC $062A                   ; C99F
    STA $065B                   ; C9A2
    JMP LC9B9                   ; C9A5
LC9A8:
    LDA #$11                    ; C9A8
    CLC                         ; C9AA
    ADC $0621                   ; C9AB
    STA $065C                   ; C9AE
    LDA #$B5                    ; C9B1
    ADC $062A                   ; C9B3
    STA $065B                   ; C9B6
LC9B9:
    RTS                         ; C9B9
SetBlockTilePointer:
; $065E/$065D = tile table base for area $0601 (0, 1 or 2) + $0629/$0620
    LDA $0601                   ; C9BA
    CMP #$01                    ; C9BD
    BEQ LC9D9                   ; C9BF
    CMP #$02                    ; C9C1
    BEQ LC9ED                   ; C9C3
    LDA #$81                    ; C9C5
    CLC                         ; C9C7
    ADC $0629                   ; C9C8
    STA $065E                   ; C9CB
    LDA #$A9                    ; C9CE
    ADC $0620                   ; C9D0
    STA $065D                   ; C9D3
    JMP LC9FE                   ; C9D6
LC9D9:
    LDA #$E9                    ; C9D9
    CLC                         ; C9DB
    ADC $0629                   ; C9DC
    STA $065E                   ; C9DF
    LDA #$B3                    ; C9E2
    ADC $0620                   ; C9E4
    STA $065D                   ; C9E7
    JMP LC9FE                   ; C9EA
LC9ED:
    LDA #$91                    ; C9ED
    CLC                         ; C9EF
    ADC $0629                   ; C9F0
    STA $065E                   ; C9F3
    LDA #$BE                    ; C9F6
    ADC $0620                   ; C9F8
    STA $065D                   ; C9FB
LC9FE:
    RTS                         ; C9FE
FindLowestBlockAboveShip:
; column from ship X $0603; scan grid rows $1A down to 1 for a non-zero byte; $0602 = 4 when the column is empty
    LDA $0603                   ; C9FF
    LSR A                       ; CA02
    LSR A                       ; CA03
    LSR A                       ; CA04
    SEC                         ; CA05
    SBC #$08                    ; CA06
    TAY                         ; CA08
    LDA #$1A                    ; CA09
    STA $063A                   ; CA0B
LCA0E:
    JSR GridRowOffset           ; CA0E
    JSR GridRowPointer          ; CA11
    LDA ($00),Y                 ; CA14
    CMP #$00                    ; CA16
    BNE LCA28                   ; CA18
    DEC $063A                   ; CA1A
    LDA $063A                   ; CA1D
    BNE LCA0E                   ; CA20
    LDA #$04                    ; CA22
    STA $0602                   ; CA24
    RTS                         ; CA27
LCA28:
    ASL $063A                   ; CA28
    ASL $063A                   ; CA2B
    ASL $063A                   ; CA2E
    LDA $0606                   ; CA31
    AND #$07                    ; CA34
    STA $0623                   ; CA36
    LDA $063A                   ; CA39
    SEC                         ; CA3C
    SBC $0623                   ; CA3D
    CLC                         ; CA40
    ADC #$04                    ; CA41
    STA $0602                   ; CA43
    RTS                         ; CA46
ShiftGridDown:
; rows 26 down to 1: copy each grid row's 16 bytes into the row below
    LDA #$1B                    ; CA47
    STA $063A                   ; CA49
LCA4C:
    DEC $063A                   ; CA4C
    JSR GridRowOffset           ; CA4F
    LDA #$00                    ; CA52
    STA $0623                   ; CA54
    LDA #$10                    ; CA57
    STA $0624                   ; CA59
LCA5C:
    LDY $0623                   ; CA5C
    JSR GridRowPointer          ; CA5F
    LDA ($00),Y                 ; CA62
    STA $062E                   ; CA64
    LDY $0624                   ; CA67
    JSR GridRowPointer          ; CA6A
    LDA $062E                   ; CA6D
    STA ($00),Y                 ; CA70
    INC $0623                   ; CA72
    INC $0624                   ; CA75
    LDA $0623                   ; CA78
    CMP #$10                    ; CA7B
    BNE LCA5C                   ; CA7D
    LDA $063A                   ; CA7F
    BNE LCA4C                   ; CA82
    RTS                         ; CA84
AttachShotBlock:
; column from the shot X $0637; scans grid rows from $1A up for a $06/$1A or $07/$15 tile and writes $1A or $15 into the cell below, queuing each changed tile to the VRAM queue (row addresses $C7E1)
    LDA $0637                   ; CA85
    LSR A                       ; CA88
    LSR A                       ; CA89
    LSR A                       ; CA8A
    SEC                         ; CA8B
    SBC #$08                    ; CA8C
    TAY                         ; CA8E
    STA $0623                   ; CA8F
    LDA #$1A                    ; CA92
    STA $063A                   ; CA94
LCA97:
    JSR GridRowOffset           ; CA97
    JSR GridRowPointer          ; CA9A
    LDA ($00),Y                 ; CA9D
    STY $0624                   ; CA9F
    LDA $0625                   ; CAA2
    CLC                         ; CAA5
    ADC $063A                   ; CAA6
    STA $063E                   ; CAA9
    CMP #$3C                    ; CAAC
    BMI LCAB6                   ; CAAE
    SEC                         ; CAB0
    SBC #$3C                    ; CAB1
    STA $063E                   ; CAB3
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
    DEC $063A                   ; CACE
    LDA $063A                   ; CAD1
    BNE LCA97                   ; CAD4
    RTS                         ; CAD6
LCAD7:
    LDA $0624                   ; CAD7
    CLC                         ; CADA
    ADC #$10                    ; CADB
    TAY                         ; CADD
    LDA #$1A                    ; CADE
    STA ($00),Y                 ; CAE0
    LDX VramQueueWrite          ; CAE2
    LDA $063E                   ; CAE4
    ASL A                       ; CAE7
    TAY                         ; CAE8
    LDA LC7E1,Y                 ; CAE9
    STA VramQueue,X             ; CAEC
    INX                         ; CAEF
    LDA LC7E2,Y                 ; CAF0
    CLC                         ; CAF3
    ADC $0623                   ; CAF4
    STA VramQueue,X             ; CAF7
    INX                         ; CAFA
    LDA #$00                    ; CAFB
    STA VramQueue,X             ; CAFD
    INX                         ; CB00
    LDA #$1A                    ; CB01
    STA VramQueue,X             ; CB03
    INX                         ; CB06
    STX VramQueueWrite          ; CB07
    LDA $0624                   ; CB09
    CLC                         ; CB0C
    ADC #$11                    ; CB0D
    TAY                         ; CB0F
    LDA ($00),Y                 ; CB10
    CMP #$1A                    ; CB12
    BNE LCB58                   ; CB14
    LDY $0624                   ; CB16
    INY                         ; CB19
    LDA ($00),Y                 ; CB1A
    CMP #$07                    ; CB1C
    BEQ LCB24                   ; CB1E
    CMP #$15                    ; CB20
    BNE LCB58                   ; CB22
LCB24:
    LDA $0624                   ; CB24
    CLC                         ; CB27
    ADC #$11                    ; CB28
    TAY                         ; CB2A
    LDA #$15                    ; CB2B
    STA ($00),Y                 ; CB2D
    LDX VramQueueWrite          ; CB2F
    LDA $063E                   ; CB31
    ASL A                       ; CB34
    TAY                         ; CB35
    LDA LC7E1,Y                 ; CB36
    STA VramQueue,X             ; CB39
    INX                         ; CB3C
    LDA LC7E2,Y                 ; CB3D
    CLC                         ; CB40
    ADC $0623                   ; CB41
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
    LDA $0624                   ; CB59
    CLC                         ; CB5C
    ADC #$0F                    ; CB5D
    TAY                         ; CB5F
    LDA ($00),Y                 ; CB60
    CMP #$07                    ; CB62
    BNE LCB69                   ; CB64
    JMP LCAD7                   ; CB66
LCB69:
    LDA $0624                   ; CB69
    CLC                         ; CB6C
    ADC #$0F                    ; CB6D
    TAY                         ; CB6F
    LDA ($00),Y                 ; CB70
    CMP #$00                    ; CB72
    BNE LCB79                   ; CB74
    JMP LCAD7                   ; CB76
LCB79:
    LDA $0624                   ; CB79
    CLC                         ; CB7C
    ADC #$10                    ; CB7D
    TAY                         ; CB7F
    LDA #$15                    ; CB80
    STA ($00),Y                 ; CB82
    LDX VramQueueWrite          ; CB84
    LDA $063E                   ; CB86
    ASL A                       ; CB89
    TAY                         ; CB8A
    LDA LC7E1,Y                 ; CB8B
    STA VramQueue,X             ; CB8E
    INX                         ; CB91
    LDA LC7E2,Y                 ; CB92
    CLC                         ; CB95
    ADC $0623                   ; CB96
    STA VramQueue,X             ; CB99
    INX                         ; CB9C
    LDA #$00                    ; CB9D
    STA VramQueue,X             ; CB9F
    INX                         ; CBA2
    LDA #$15                    ; CBA3
    STA VramQueue,X             ; CBA5
    INX                         ; CBA8
    STX VramQueueWrite          ; CBA9
    LDA $0624                   ; CBAB
    CLC                         ; CBAE
    ADC #$11                    ; CBAF
    TAY                         ; CBB1
    LDA ($00),Y                 ; CBB2
    CMP #$1A                    ; CBB4
    BNE LCBFA                   ; CBB6
    LDY $0624                   ; CBB8
    INY                         ; CBBB
    LDA ($00),Y                 ; CBBC
    CMP #$07                    ; CBBE
    BEQ LCBC6                   ; CBC0
    CMP #$15                    ; CBC2
    BNE LCBFA                   ; CBC4
LCBC6:
    LDA $0624                   ; CBC6
    CLC                         ; CBC9
    ADC #$11                    ; CBCA
    TAY                         ; CBCC
    LDA #$15                    ; CBCD
    STA ($00),Y                 ; CBCF
    LDX VramQueueWrite          ; CBD1
    LDA $063E                   ; CBD3
    ASL A                       ; CBD6
    TAY                         ; CBD7
    LDA LC7E1,Y                 ; CBD8
    STA VramQueue,X             ; CBDB
    INX                         ; CBDE
    LDA LC7E2,Y                 ; CBDF
    CLC                         ; CBE2
    ADC $0623                   ; CBE3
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
    STA $063A                   ; CBFD
LCC00:
    LDA #$00                    ; CC00
    STA $0623                   ; CC02
    STA $063F                   ; CC05
LCC08:
    LDY $0623                   ; CC08
    JSR GridRowOffset           ; CC0B
    JSR GridRowPointer          ; CC0E
    LDA ($00),Y                 ; CC11
    STY $0624                   ; CC13
    LDA $063A                   ; CC16
    STA $062E                   ; CC19
    LDA ($00),Y                 ; CC1C
    CMP #$06                    ; CC1E
    BEQ LCC25                   ; CC20
    JMP LCCC1                   ; CC22
LCC25:
    INY                         ; CC25
    INC $0600                   ; CC26
    JSR GridRowPointer          ; CC29
    LDA ($00),Y                 ; CC2C
    CMP #$07                    ; CC2E
    BEQ LCC25                   ; CC30
    DEC $0600                   ; CC32
    INC $063A                   ; CC35
    JSR GridRowOffset           ; CC38
    LDY $0624                   ; CC3B
    JSR GridRowPointer          ; CC3E
    LDA ($00),Y                 ; CC41
    CMP #$1A                    ; CC43
    BEQ LCC4A                   ; CC45
    JMP LCCC1                   ; CC47
LCC4A:
    INY                         ; CC4A
    INC $063F                   ; CC4B
    JSR GridRowPointer          ; CC4E
    LDA ($00),Y                 ; CC51
    CMP #$15                    ; CC53
    BEQ LCC5A                   ; CC55
    JMP LCCC1                   ; CC57
LCC5A:
    LDA $063F                   ; CC5A
    CMP $0600                   ; CC5D
    BNE LCC4A                   ; CC60
    LDA #$00                    ; CC62
    STA $063F                   ; CC64
    LDY $0624                   ; CC67
    INC $063A                   ; CC6A
    JSR GridRowOffset           ; CC6D
    JSR GridRowPointer          ; CC70
    LDA ($00),Y                 ; CC73
    CMP #$1A                    ; CC75
    BEQ LCC4A                   ; CC77
LCC79:
    INY                         ; CC79
    INC $063F                   ; CC7A
    JSR GridRowPointer          ; CC7D
    LDA ($00),Y                 ; CC80
    CMP #$15                    ; CC82
    BEQ LCCC1                   ; CC84
    CMP #$1A                    ; CC86
    BEQ LCCC1                   ; CC88
    LDA $063F                   ; CC8A
    CMP $0600                   ; CC8D
    BNE LCC79                   ; CC90
    LDA #$01                    ; CC92
    STA $0642                   ; CC94
    STA $0649                   ; CC97
    STA $0652                   ; CC9A
    LDA $063A                   ; CC9D
    STA $0643                   ; CCA0
    SEC                         ; CCA3
    SBC #$02                    ; CCA4
    STA $064F                   ; CCA6
    LDA $0600                   ; CCA9
    STA $0644                   ; CCAC
    LDA $062E                   ; CCAF
    STA $0640                   ; CCB2
    LDA $0624                   ; CCB5
    STA $0646                   ; CCB8
    LDA $0625                   ; CCBB
    STA $0648                   ; CCBE
LCCC1:
    LDA #$00                    ; CCC1
    STA $0600                   ; CCC3
    STA $063F                   ; CCC6
    LDA $062E                   ; CCC9
    STA $063A                   ; CCCC
    INC $0623                   ; CCCF
    LDA $0623                   ; CCD2
    CMP #$10                    ; CCD5
    BEQ LCCDC                   ; CCD7
    JMP LCC08                   ; CCD9
LCCDC:
    DEC $063A                   ; CCDC
    LDA $063A                   ; CCDF
    BEQ LCCE7                   ; CCE2
    JMP LCC00                   ; CCE4
LCCE7:
    RTS                         ; CCE7
GridRowPointer:
; ($00) = $0800 + $0636/$0638 (start of grid row $063A)
    LDA #$00                    ; CCE8
    CLC                         ; CCEA
    ADC $0636                   ; CCEB
    STA $00                     ; CCEE
    LDA #$08                    ; CCF0
    ADC $0638                   ; CCF2
    STA $01                     ; CCF5
    RTS                         ; CCF7
LCCF8:
    RTS                         ; CCF8
ClearShapeFromGrid:
; when $0642: zeroes the grid cells of the shape found by FindShapeToClear (rows $0643 up to $0640, width $0644+1 from column $0646); $0642 = 0
    LDA $0642                   ; CCF9
    BEQ LCCF8                   ; CCFC
    LDA $0643                   ; CCFE
    STA $063A                   ; CD01
    LDA $0644                   ; CD04
    CLC                         ; CD07
    ADC #$01                    ; CD08
    STA $0623                   ; CD0A
LCD0D:
    LDY $0646                   ; CD0D
    DEC $063A                   ; CD10
    JSR GridRowOffset           ; CD13
LCD16:
    JSR GridRowPointer          ; CD16
    LDA #$00                    ; CD19
    STA ($00),Y                 ; CD1B
    INY                         ; CD1D
    INC $0647                   ; CD1E
    LDA $0647                   ; CD21
    CMP $0623                   ; CD24
    BPL LCD2C                   ; CD27
    JMP LCD16                   ; CD29
LCD2C:
    LDA #$00                    ; CD2C
    STA $0647                   ; CD2E
    LDA $063A                   ; CD31
    CMP $0640                   ; CD34
    BNE LCD0D                   ; CD37
    LDA #$00                    ; CD39
    STA $0642                   ; CD3B
    RTS                         ; CD3E
LCD3F:
    RTS                         ; CD3F
QueueShapeEraseTile:
; when $0649: sound $13, queues one blank tile of the shape's screen area per call (counters $0645/$0650/$064F); $0649 = 0 when done
    LDA $0649                   ; CD40
    BEQ LCD3F                   ; CD43
    LDA #$13                    ; CD45
    STA $05CD                   ; CD47
    LDA $0644                   ; CD4A
    CLC                         ; CD4D
    ADC #$01                    ; CD4E
    STA $0623                   ; CD50
    LDA $0640                   ; CD53
    SEC                         ; CD56
    SBC #$02                    ; CD57
    STA $0624                   ; CD59
    LDA $0648                   ; CD5C
    CLC                         ; CD5F
    ADC $064F                   ; CD60
    STA $063E                   ; CD63
    CMP #$3C                    ; CD66
    BMI LCD70                   ; CD68
    SEC                         ; CD6A
    SBC #$3C                    ; CD6B
    STA $063E                   ; CD6D
LCD70:
    LDX VramQueueWrite          ; CD70
    LDA $063E                   ; CD72
    ASL A                       ; CD75
    TAY                         ; CD76
    LDA LC7E1,Y                 ; CD77
    STA VramQueue,X             ; CD7A
    INX                         ; CD7D
    LDA LC7E2,Y                 ; CD7E
    CLC                         ; CD81
    ADC $0646                   ; CD82
    ADC $0650                   ; CD85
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
    INC $0650                   ; CD9E
    INC $0645                   ; CDA1
    LDA $0645                   ; CDA4
    CMP $0623                   ; CDA7
    BNE LCDC4                   ; CDAA
    LDA #$00                    ; CDAC
    STA $0645                   ; CDAE
    STA $0650                   ; CDB1
    DEC $064F                   ; CDB4
    LDA $064F                   ; CDB7
    CMP $0624                   ; CDBA
    BNE LCDC4                   ; CDBD
    LDA #$00                    ; CDBF
    STA $0649                   ; CDC1
LCDC4:
    RTS                         ; CDC4
CheckBlocksAtBottom:
; any non-zero byte in grid row $1B: $064A = 1 and sound $12
    LDA #$1B                    ; CDC5
    STA $063A                   ; CDC7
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
    STA $064A                   ; CDE2
    LDA #$12                    ; CDE5
    STA $05CD                   ; CDE7
LCDEA:
    RTS                         ; CDEA
WaitWhilePaused:
; until Start is pressed: pads, QueueGridRowScrolled, sprite $16 at ($80,$78), EndFrame; then a loop over the rows from $1A down
    LDA #$1C                    ; CDEB
    STA $063A                   ; CDED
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
    STA $063A                   ; CE10
LCE13:
    LDA $063A                   ; CE13
    CMP #$00                    ; CE16
    BEQ LCE75                   ; CE18
    LDA $0625                   ; CE1A
    CLC                         ; CE1D
    ADC $063A                   ; CE1E
    SEC                         ; CE21
    SBC #$01                    ; CE22
    STA $063E                   ; CE24
    CMP #$3C                    ; CE27
    BMI LCE31                   ; CE29
    SEC                         ; CE2B
    SBC #$3C                    ; CE2C
    STA $063E                   ; CE2E
LCE31:
    LDX VramQueueWrite          ; CE31
    LDA $063E                   ; CE33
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
    DEC $063A                   ; CE65
    LDA $063A                   ; CE68
    AND #$04                    ; CE6B
    BNE LCE13                   ; CE6D
    JSR EndFrame                ; CE6F
    JMP LCE13                   ; CE72
LCE75:
    RTS                         ; CE75
ClearGridAfterLoss:
; when $064A = 1: QueueGridRowScrolled, ClearGrid
    LDA $064A                   ; CE76
    CMP #$01                    ; CE79
    BNE LCE83                   ; CE7B
    JSR QueueGridRowScrolled    ; CE7D
    JSR ClearGrid               ; CE80
LCE83:
    RTS                         ; CE83
UpdateScore:
; when $0652 is set, count up the decimal digits $0656-$0659; then draw them and sprite 3 at ($28,$10) with DrawSpriteAt
    LDA $0652                   ; CE84
    BEQ LCEB9                   ; CE87
    INC $0656                   ; CE89
    LDA $0656                   ; CE8C
    CMP #$0A                    ; CE8F
    BNE LCEB9                   ; CE91
    LDA #$00                    ; CE93
    STA $0656                   ; CE95
    INC $0657                   ; CE98
    LDA $0657                   ; CE9B
    CMP #$0A                    ; CE9E
    BNE LCEB9                   ; CEA0
    LDA #$00                    ; CEA2
    STA $0657                   ; CEA4
    INC $0658                   ; CEA7
    LDA $0658                   ; CEAA
    CMP #$0A                    ; CEAD
    BNE LCEB9                   ; CEAF
    LDA #$00                    ; CEB1
    STA $0658                   ; CEB3
    INC $0659                   ; CEB6
LCEB9:
    LDA #$03                    ; CEB9
    LDX #$28                    ; CEBB
    LDY #$10                    ; CEBD
    JSR DrawSpriteAt            ; CEBF
    LDA $0656                   ; CEC2
    ASL A                       ; CEC5
    TAY                         ; CEC6
    LDA LD02F,Y                 ; CEC7
    LDX #$20                    ; CECA
    LDY #$10                    ; CECC
    JSR DrawSpriteAt            ; CECE
    LDA $0657                   ; CED1
    ASL A                       ; CED4
    TAY                         ; CED5
    LDA LD02F,Y                 ; CED6
    LDX #$18                    ; CED9
    LDY #$10                    ; CEDB
    JSR DrawSpriteAt            ; CEDD
    LDA $0658                   ; CEE0
    ASL A                       ; CEE3
    TAY                         ; CEE4
    LDA LD02F,Y                 ; CEE5
    LDX #$10                    ; CEE8
    LDY #$10                    ; CEEA
    JSR DrawSpriteAt            ; CEEC
    LDA $0659                   ; CEEF
    ASL A                       ; CEF2
    TAY                         ; CEF3
    LDA LD02F,Y                 ; CEF4
    LDX #$08                    ; CEF7
    LDY #$10                    ; CEF9
    JSR DrawSpriteAt            ; CEFB
    LDA #$00                    ; CEFE
    STA $0652                   ; CF00
    RTS                         ; CF03
AdvanceAreaWhenScrollEnds:
; when the scroll counter $0605 is 0: 96 frames of DrawShip and EndFrame, then area $0601 + 1
    LDA $0605                   ; CF04
    BNE LCF24                   ; CF07
LCF09:
    JSR JmpClrACTFun            ; CF09
    JSR DrawShip                ; CF0C
    JSR EndFrame                ; CF0F
    INC $0655                   ; CF12
    LDA $0655                   ; CF15
    CMP #$60                    ; CF18
    BNE LCF09                   ; CF1A
    LDA #$00                    ; CF1C
    STA $0655                   ; CF1E
    INC $0601                   ; CF21
LCF24:
    RTS                         ; CF24
WaitGameOver:
; when lives $0653 = 0: until A is pressed, sprite $17 at ($80,$78) each frame; then $0654 = 1
    LDA $0653                   ; CF25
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
    STA $0654                   ; CF4A
    RTS                         ; CF4D
LCF4E:
    RTS                         ; CF4E
QueueGridRowScrolled:
; unless $063A = $FF: row ($0625 + $063A) mod 60 -> PPU address from the table at $C7E1, queue the grid row
    LDA $063A                   ; CF4F
    CMP #$FF                    ; CF52
    BEQ LCFA8                   ; CF54
    LDA $0625                   ; CF56
    CLC                         ; CF59
    ADC $063A                   ; CF5A
    STA $063E                   ; CF5D
    CMP #$3C                    ; CF60
    BMI LCF6A                   ; CF62
    SEC                         ; CF64
    SBC #$3C                    ; CF65
    STA $063E                   ; CF67
LCF6A:
    LDX VramQueueWrite          ; CF6A
    LDA $063E                   ; CF6C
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
    DEC $063A                   ; CF98
    LDA $063A                   ; CF9B
    AND #$04                    ; CF9E
    BNE QueueGridRowScrolled    ; CFA0
    JSR EndFrame                ; CFA2
    JMP QueueGridRowScrolled    ; CFA5
LCFA8:
    RTS                         ; CFA8
SetAreaPalette:
; palette buffer colours for area $0601
    LDA $0601                   ; CFA9
    CMP #$01                    ; CFAC
    BNE LCFED                   ; CFAE
    LDA #$3F                    ; CFB0
    STA PaletteBuffer           ; CFB2
    LDA #$35                    ; CFB5
    STA $0401                   ; CFB7
    LDA #$36                    ; CFBA
    STA $0402                   ; CFBC
    LDA #$19                    ; CFBF
    STA $0403                   ; CFC1
    LDA #$3C                    ; CFC4
    STA $0420                   ; CFC6
    LDA #$1C                    ; CFC9
    STA $0421                   ; CFCB
    LDA #$00                    ; CFCE
    STA $0422                   ; CFD0
    LDA #$38                    ; CFD3
    STA $0423                   ; CFD5
    LDA #$25                    ; CFD8
    STA $0440                   ; CFDA
    LDA #$3F                    ; CFDD
    STA $0441                   ; CFDF
    LDA #$3F                    ; CFE2
    STA $0442                   ; CFE4
    LDA #$3F                    ; CFE7
    STA $0443                   ; CFE9
    RTS                         ; CFEC
LCFED:
    LDA $0601                   ; CFED
    BNE LD02E                   ; CFF0
    LDA #$3F                    ; CFF2
    STA PaletteBuffer           ; CFF4
    LDA #$27                    ; CFF7
    STA $0401                   ; CFF9
    LDA #$28                    ; CFFC
    STA $0402                   ; CFFE
    LDA #$12                    ; D001
    STA $0403                   ; D003
    LDA #$3C                    ; D006
    STA $0420                   ; D008
    LDA #$1C                    ; D00B
    STA $0421                   ; D00D
    LDA #$00                    ; D010
    STA $0422                   ; D012
    LDA #$38                    ; D015
    STA $0423                   ; D017
    LDA #$17                    ; D01A
    STA $0440                   ; D01C
    LDA #$3F                    ; D01F
    STA $0441                   ; D021
    LDA #$3F                    ; D024
    STA $0442                   ; D026
    LDA #$3F                    ; D029
    STA $0443                   ; D02B
LD02E:
    RTS                         ; D02E
LD02F:
    .byte $03,$00,$04,$00
; data region $29D033-$29D033 (table): score digit table $D02F (bank 14E): low byte of word 2 = sprite frame of digit 2, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $05,$00
; data region $29D035-$29D035 (table): score digit table $D02F (bank 14E): low byte of word 3 = sprite frame of digit 3, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $06,$00
; data region $29D037-$29D037 (table): score digit table $D02F (bank 14E): low byte of word 4 = sprite frame of digit 4, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $07,$00
; data region $29D039-$29D039 (table): score digit table $D02F (bank 14E): low byte of word 5 = sprite frame of digit 5, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $08,$00
; data region $29D03B-$29D03B (table): score digit table $D02F (bank 14E): low byte of word 6 = sprite frame of digit 6, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $09,$00
; data region $29D03D-$29D03D (table): score digit table $D02F (bank 14E): low byte of word 7 = sprite frame of digit 7, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $0A,$00
; data region $29D03F-$29D03F (table): score digit table $D02F (bank 14E): low byte of word 8 = sprite frame of digit 8, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $0B,$00
; data region $29D041-$29D041 (table): score digit table $D02F (bank 14E): low byte of word 9 = sprite frame of digit 9, read by UpdateScore at $CEC7/$CED6/$CEE5/$CEF4 with digit*2 (digits count 0-9, CMP #$0A at $CE8F/$CE9E/$CEAD); the high bytes are not read
    .byte $0C,$00
LD043:
    .incbin "baserom.bin", $29D043, $0FBD   ; 0% drawn as graphics, 0% read by CPU
