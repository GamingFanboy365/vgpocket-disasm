; Bounce -- bank $15E, file $2BC000-$2BDFFF, CPU $C000-$DFFF
; code 4728 bytes, CPU data 192, graphics 0, untouched 4260
.segment "BANK_15E"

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
    .byte $60
InitGameVars:
; ball at ($80,$86), paddle positions $0612-$0619, lives $061D = 3, score $0634-$0637 = 0, points $063A = 20, sound request $FE
    LDA #$80                    ; C09D
    STA $0602                   ; C09F
    LDA #$86                    ; C0A2
    STA $0603                   ; C0A4
    LDA #$00                    ; C0A7
    STA $0648                   ; C0A9
    LDA #$04                    ; C0AC
    STA $060B                   ; C0AE
    LDA #$FF                    ; C0B1
    STA $060F                   ; C0B3
    LDA #$01                    ; C0B6
    STA $060E                   ; C0B8
    LDA #$08                    ; C0BB
    STA $061A                   ; C0BD
    LDA #$80                    ; C0C0
    STA $0612                   ; C0C2
    STA $0613                   ; C0C5
    LDA #$90                    ; C0C8
    STA $0617                   ; C0CA
    STA $0619                   ; C0CD
    LDA #$38                    ; C0D0
    STA $0614                   ; C0D2
    LDA #$D0                    ; C0D5
    STA $0615                   ; C0D7
    LDA #$21                    ; C0DA
    STA $0616                   ; C0DC
    LDA #$EA                    ; C0DF
    STA $0618                   ; C0E1
    LDA #$30                    ; C0E4
    STA $061C                   ; C0E6
    LDA #$06                    ; C0E9
    STA $061E                   ; C0EB
    LDA #$03                    ; C0EE
    STA $061D                   ; C0F0
    LDA #$00                    ; C0F3
    STA $0620                   ; C0F5
    LDA #$14                    ; C0F8
    STA $063A                   ; C0FA
    LDA #$09                    ; C0FD
LC0FF:
    STA $0659                   ; C0FF
LC102:
    LDA #$00                    ; C102
    STA $0658                   ; C104
    STA $065A                   ; C107
    STA $0650                   ; C10A
    LDA #$0C                    ; C10D
    STA $0653                   ; C10F
    LDA #$20                    ; C112
    STA $0624                   ; C114
    LDA #$01                    ; C117
    STA $066B                   ; C119
    LDA #$10                    ; C11C
    STA $066A                   ; C11E
    LDA #$01                    ; C121
    STA $066D                   ; C123
    LDA #$00                    ; C126
    STA $066C                   ; C128
    LDA #$04                    ; C12B
    STA $0676                   ; C12D
    LDA #$05                    ; C130
    STA $0677                   ; C132
    LDA #$C0                    ; C135
    STA $0679                   ; C137
    LDA #$A8                    ; C13A
    STA $067A                   ; C13C
    LDA #$00                    ; C13F
    STA $0678                   ; C141
    LDA #$01                    ; C144
    STA $0649                   ; C146
    LDA #$00                    ; C149
    STA $0634                   ; C14B
    STA $0635                   ; C14E
    STA $0636                   ; C151
    STA $0637                   ; C154
    LDA #$01                    ; C157
    STA $067B                   ; C159
    LDA #$02                    ; C15C
    STA $067D                   ; C15E
    LDA #$20                    ; C161
    STA $067E                   ; C163
    LDA #$FE                    ; C166
    STA $05CD                   ; C168
    RTS                         ; C16B
RunGame:
; LoadStageNumber 0, sprite CHR banks, palettes, ScreenOn, then the frame loop (pads, ball, paddles, item, score) ending each frame with EndFrame
    LDA #$01                    ; C16C
    STA $05CD                   ; C16E
    LDA #$00                    ; C171
    STA $58                     ; C173
    LDA #$00                    ; C175
    STA $59                     ; C177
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
    STA $B2                     ; C18F
    JSR SetSpriteChrBanks       ; C191
    LDA #$33                    ; C194
    STA $04                     ; C196
    LDA #$87                    ; C198
    STA $05                     ; C19A
    JSR LoadPaletteBlocks       ; C19C
    JSR ScreenOn                ; C19F
RunGameFrameLoop:
; top of RunGame's frame loop (JMPs from $C3CC after a new round and $C3E4 after a lost ball): JmpClrACTFun, pads, CopyTopRowBlocks when $0649 is 1, then the frame's work
    JSR JmpClrACTFun            ; C1A2
    JSR JmpReadPadsTwice        ; C1A5
    LDA $0649                   ; C1A8
    CMP #$01                    ; C1AB
    BNE LC1B7                   ; C1AD
    JSR CopyTopRowBlocks        ; C1AF
    LDA #$00                    ; C1B2
    STA $0649                   ; C1B4
LC1B7:
    LDA #$05                    ; C1B7
    STA Addr8000Bank            ; C1B9
    JSR MapRom8000              ; C1BB
    LDA $060E                   ; C1BE
    CMP #$01                    ; C1C1
    BNE LC1CD                   ; C1C3
    JSR PlayRoundStartSequence  ; C1C5
    LDA #$01                    ; C1C8
    STA $060E                   ; C1CA
LC1CD:
    LDA $060E                   ; C1CD
    CMP #$01                    ; C1D0
    BNE LC21A                   ; C1D2
    JSR DrawPlayIcon            ; C1D4
    JSR RandomByte              ; C1D7
    STA $0609                   ; C1DA
    LDA #$00                    ; C1DD
    STA $0604                   ; C1DF
    LDY #$10                    ; C1E2
    CLC                         ; C1E4
    ROL $0609                   ; C1E5
    ROL $060A                   ; C1E8
LC1EB:
    ROL $0604                   ; C1EB
    BCS LC1F8                   ; C1EE
    LDA $0604                   ; C1F0
    CMP $060B                   ; C1F3
    BCC LC202                   ; C1F6
LC1F8:
    LDA $0604                   ; C1F8
    SBC $060B                   ; C1FB
    STA $0604                   ; C1FE
    SEC                         ; C201
LC202:
    ROL $0609                   ; C202
    ROL $060A                   ; C205
    DEY                         ; C208
    BNE LC1EB                   ; C209
    LDA #$03                    ; C20B
    STA $0600                   ; C20D
    LDA #$03                    ; C210
    STA $0601                   ; C212
    LDA #$00                    ; C215
    STA $060E                   ; C217
LC21A:
    JSR DrawLifeHearts          ; C21A
    JSR DrawScore               ; C21D
    LDA $0625                   ; C220
    CMP #$01                    ; C223
    BNE LC24A                   ; C225
    LDA $0641                   ; C227
    CMP #$01                    ; C22A
    BNE LC234                   ; C22C
    JSR CheckBallBackInField    ; C22E
    JMP LC24D                   ; C231
LC234:
    JSR CheckBallBehindPaddles  ; C234
    LDA $0621                   ; C237
    CMP #$01                    ; C23A
    BNE LC24D                   ; C23C
    JSR ResetRound              ; C23E
    DEC $061D                   ; C241
    INC $0620                   ; C244
    JMP LC3CF                   ; C247
LC24A:
    JSR CheckPaddleReturn       ; C24A
LC24D:
    JSR UpdateItem              ; C24D
    JSR CheckBallHitsItem       ; C250
    JSR CheckPause              ; C253
    LDA $067C                   ; C256
    CMP $067D                   ; C259
    BCS LC261                   ; C25C
    JMP LC338                   ; C25E
LC261:
    LDA #$00                    ; C261
    STA $067C                   ; C263
    INC $065A                   ; C266
    INC $0607                   ; C269
    LDA $0607                   ; C26C
    CMP #$06                    ; C26F
    BNE LC287                   ; C271
    LDA #$00                    ; C273
    STA $0607                   ; C275
    INC $0608                   ; C278
    LDA $0608                   ; C27B
    CMP #$04                    ; C27E
    BNE LC287                   ; C280
    LDA #$00                    ; C282
    STA $0608                   ; C284
LC287:
    LDA $0604                   ; C287
    CMP #$00                    ; C28A
    BEQ LC2A3                   ; C28C
    LDA $0604                   ; C28E
    CMP #$01                    ; C291
    BEQ LC2C9                   ; C293
    LDA $0604                   ; C295
    CMP #$02                    ; C298
    BEQ LC2EF                   ; C29A
    LDA $0604                   ; C29C
    CMP #$03                    ; C29F
    BEQ LC315                   ; C2A1
LC2A3:
    LDA $0602                   ; C2A3
    CLC                         ; C2A6
    ADC $0600                   ; C2A7
    STA $0602                   ; C2AA
    LDA #$00                    ; C2AD
    STA $0605                   ; C2AF
    SEC                         ; C2B2
    LDA $0603                   ; C2B3
    SBC $0601                   ; C2B6
    STA $0603                   ; C2B9
    LDA #$01                    ; C2BC
    STA $0606                   ; C2BE
    LDA #$01                    ; C2C1
    STA $0611                   ; C2C3
    JMP LC338                   ; C2C6
LC2C9:
    LDA $0602                   ; C2C9
    CLC                         ; C2CC
    ADC $0600                   ; C2CD
    STA $0602                   ; C2D0
    LDA #$00                    ; C2D3
    STA $0605                   ; C2D5
    LDA $0603                   ; C2D8
    CLC                         ; C2DB
    ADC $0601                   ; C2DC
    STA $0603                   ; C2DF
    LDA #$00                    ; C2E2
    STA $0606                   ; C2E4
    LDA #$03                    ; C2E7
    STA $0611                   ; C2E9
    JMP LC338                   ; C2EC
LC2EF:
    SEC                         ; C2EF
    LDA $0602                   ; C2F0
    SBC $0600                   ; C2F3
    STA $0602                   ; C2F6
    LDA #$01                    ; C2F9
    STA $0605                   ; C2FB
    LDA $0603                   ; C2FE
    CLC                         ; C301
    ADC $0601                   ; C302
    STA $0603                   ; C305
    LDA #$00                    ; C308
    STA $0606                   ; C30A
    LDA #$00                    ; C30D
    STA $0611                   ; C30F
    JMP LC338                   ; C312
LC315:
    SEC                         ; C315
    LDA $0602                   ; C316
    SBC $0600                   ; C319
    STA $0602                   ; C31C
    LDA #$01                    ; C31F
    STA $0605                   ; C321
    SEC                         ; C324
    LDA $0603                   ; C325
    SBC $0601                   ; C328
    STA $0603                   ; C32B
    LDA #$01                    ; C32E
    STA $0606                   ; C330
    LDA #$02                    ; C333
    STA $0611                   ; C335
LC338:
    LDA $0611                   ; C338
    CMP #$00                    ; C33B
    BNE LC348                   ; C33D
    LDY $0608                   ; C33F
    LDA LD412,Y                 ; C342
    JMP LC36E                   ; C345
LC348:
    LDA $0611                   ; C348
    CMP #$01                    ; C34B
    BNE LC358                   ; C34D
    LDY $0608                   ; C34F
    LDA LD416,Y                 ; C352
    JMP LC36E                   ; C355
LC358:
    LDA $0611                   ; C358
    CMP #$02                    ; C35B
    BNE LC368                   ; C35D
    LDY $0608                   ; C35F
    LDA LD41A,Y                 ; C362
    JMP LC36E                   ; C365
LC368:
    LDY $0608                   ; C368
    LDA LD41E,Y                 ; C36B
LC36E:
    LDX $0602                   ; C36E
    LDY $0603                   ; C371
    JSR DrawSpriteAt            ; C374
    JSR MovePaddles             ; C377
    LDY $066C                   ; C37A
    LDA LD44B,Y                 ; C37D
    STA $0675                   ; C380
    LDA $066C                   ; C383
    CMP #$06                    ; C386
    BCC LC390                   ; C388
    LDA $0630                   ; C38A
    JMP LC393                   ; C38D
LC390:
    LDA $062C                   ; C390
LC393:
    CMP $0675                   ; C393
    BCC LC3C3                   ; C396
    INC $066D                   ; C398
    INC $066C                   ; C39B
    LDA $066D                   ; C39E
    CMP #$0A                    ; C3A1
    BCC LC3B0                   ; C3A3
    LDA #$01                    ; C3A5
    STA $066B                   ; C3A7
    JSR PlayAllLevelsSequence   ; C3AA
    JMP LC3EF                   ; C3AD
LC3B0:
    LDA #$01                    ; C3B0
    STA $066B                   ; C3B2
    JSR PlayLevelUpSequence     ; C3B5
    LDA #$01                    ; C3B8
    STA $066B                   ; C3BA
    JSR ResetRound              ; C3BD
    JSR PlayRoundStartSequence  ; C3C0
LC3C3:
    INC $0650                   ; C3C3
    INC $067C                   ; C3C6
    JSR EndFrame                ; C3C9
    JMP RunGameFrameLoop        ; C3CC
LC3CF:
    LDA $061D                   ; C3CF
    CMP #$00                    ; C3D2
    BEQ LC3E7                   ; C3D4
    LDA #$01                    ; C3D6
    STA $066B                   ; C3D8
    JSR PlayFailSequence        ; C3DB
    JSR ResetRound              ; C3DE
    JSR EndFrame                ; C3E1
    JMP RunGameFrameLoop        ; C3E4
LC3E7:
    LDA #$01                    ; C3E7
    STA $066B                   ; C3E9
    JSR PlayFailSequence        ; C3EC
LC3EF:
    JSR JmpClrACTFun            ; C3EF
    JSR EndFrame                ; C3F2
    JSR InitGameVars            ; C3F5
    JSR ScreenOff               ; C3F8
    RTS                         ; C3FB
    .byte $AD,$01,$04,$8D,$23,$06,$AD,$02,$04,$8D,$01,$04,$AD,$23,$06,$8D
    .byte $02,$04,$20,$05,$EA,$60
PlayLevelUpSequence:
; sound $14; if $066B: DrawLevelUpBlock 16 times, then RestoreCenterBlock_2 4 times; called when the level $066D goes up (below 10)
    LDA #$14                    ; C412
    STA $05CD                   ; C414
    LDA $066B                   ; C417
    CMP #$00                    ; C41A
    BEQ LC450                   ; C41C
    LDA #$00                    ; C41E
    STA $066B                   ; C420
LC423:
    JSR JmpClrACTFun            ; C423
    DEC $066A                   ; C426
    JSR DrawLevelUpBlock        ; C429
    LDA $066A                   ; C42C
    CMP #$00                    ; C42F
    BNE LC423                   ; C431
    LDA #$10                    ; C433
    STA $066A                   ; C435
    JSR JmpClrACTFun            ; C438
    JSR EndFrame                ; C43B
LC43E:
    DEC $0676                   ; C43E
    JSR RestoreCenterBlock_2    ; C441
    LDA $0676                   ; C444
    CMP #$00                    ; C447
    BNE LC43E                   ; C449
    LDA #$04                    ; C44B
    STA $0676                   ; C44D
LC450:
    RTS                         ; C450
CheckPause:
; on Start: sound $18, hide sprites, copy blocks over the screen, then wait for Start again and copy them back
    LDA PadPressed              ; C451
    AND #$10                    ; C453
    BEQ LC47D                   ; C455
    LDA #$18                    ; C457
    STA $05CD                   ; C459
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
    STA $05CD                   ; C480
    LDA $066B                   ; C483
    CMP #$00                    ; C486
    BEQ LC4B9                   ; C488
    LDA #$00                    ; C48A
    STA $066B                   ; C48C
LC48F:
    DEC $066A                   ; C48F
    JSR DrawLevelBlock          ; C492
    LDA $066A                   ; C495
    CMP #$00                    ; C498
    BNE LC48F                   ; C49A
    LDA #$10                    ; C49C
    STA $066A                   ; C49E
    JSR JmpClrACTFun            ; C4A1
    JSR EndFrame                ; C4A4
LC4A7:
    DEC $0676                   ; C4A7
    JSR RestoreCenterBlock      ; C4AA
    LDA $0676                   ; C4AD
    CMP #$00                    ; C4B0
    BNE LC4A7                   ; C4B2
    LDA #$04                    ; C4B4
    STA $0676                   ; C4B6
LC4B9:
    RTS                         ; C4B9
PlayAllLevelsSequence:
; sound $17; if $066B: DrawAllLevelsBlock 16 times; called when the level $066D reaches 10, before the game restarts
    LDA #$17                    ; C4BA
    STA $05CD                   ; C4BC
    LDA $066B                   ; C4BF
    CMP #$00                    ; C4C2
    BEQ LC4E6                   ; C4C4
    LDA #$00                    ; C4C6
    STA $066B                   ; C4C8
    JSR JmpClrACTFun            ; C4CB
LC4CE:
    DEC $066A                   ; C4CE
    JSR DrawAllLevelsBlock      ; C4D1
    LDA $066A                   ; C4D4
    CMP #$00                    ; C4D7
    BNE LC4CE                   ; C4D9
    LDA #$10                    ; C4DB
    STA $066A                   ; C4DD
    JSR JmpClrACTFun            ; C4E0
    JSR EndFrame                ; C4E3
LC4E6:
    RTS                         ; C4E6
PlayFailSequence:
; sound $16; if $066B: lives display (CDC9), D012 16 times, CEA6, D04F 4 times; called after the ball is lost
    LDA #$16                    ; C4E7
    STA $05CD                   ; C4E9
    LDA $066B                   ; C4EC
    CMP #$00                    ; C4EF
    BEQ LC52D                   ; C4F1
    LDA #$00                    ; C4F3
    STA $066B                   ; C4F5
    LDA #$01                    ; C4F8
    STA $067B                   ; C4FA
    JSR DrawLifeHearts          ; C4FD
LC500:
    DEC $066A                   ; C500
    JSR DrawFailBlock           ; C503
    LDA $066A                   ; C506
    CMP #$00                    ; C509
    BNE LC500                   ; C50B
    LDA #$10                    ; C50D
    STA $066A                   ; C50F
    JSR ErasePlayIcon           ; C512
    JSR JmpClrACTFun            ; C515
    JSR EndFrame                ; C518
LC51B:
    DEC $0676                   ; C51B
    JSR RestoreFailBlock        ; C51E
    LDA $0676                   ; C521
    CMP #$00                    ; C524
    BNE LC51B                   ; C526
    LDA #$04                    ; C528
    STA $0676                   ; C52A
LC52D:
    RTS                         ; C52D
MovePaddles:
; Left/Right move the top and bottom paddles ($0612/$0613, limits $22 and $0679), Up/Down the left and right ones ($0617/$0619, limits $39 and $067A); then DrawSpriteAt for each
    LDA PadHeld                 ; C52E
    AND #$02                    ; C530
    BEQ LC54A                   ; C532
    LDA $0612                   ; C534
    CMP #$22                    ; C537
    BCC LC54A                   ; C539
    LDA $0612                   ; C53B
    SBC $061A                   ; C53E
    STA $0612                   ; C541
    STA $0613                   ; C544
    JMP LC59F                   ; C547
LC54A:
    LDA PadHeld                 ; C54A
    AND #$01                    ; C54C
    BEQ LC568                   ; C54E
    LDA $0612                   ; C550
    CMP $0679                   ; C553
    BCS LC568                   ; C556
    LDA $0612                   ; C558
    CLC                         ; C55B
    ADC $061A                   ; C55C
    STA $0612                   ; C55F
    STA $0613                   ; C562
    JMP LC59F                   ; C565
LC568:
    LDA PadHeld                 ; C568
    AND #$08                    ; C56A
    BEQ LC584                   ; C56C
    LDA $0617                   ; C56E
    CMP #$39                    ; C571
    BCC LC584                   ; C573
    LDA $0617                   ; C575
    SBC $061A                   ; C578
    STA $0617                   ; C57B
    STA $0619                   ; C57E
    JMP LC59F                   ; C581
LC584:
    LDA PadHeld                 ; C584
    AND #$04                    ; C586
    BEQ LC59F                   ; C588
    LDA $0617                   ; C58A
    CMP $067A                   ; C58D
    BCS LC59F                   ; C590
    LDA $0617                   ; C592
    CLC                         ; C595
    ADC $061A                   ; C596
    STA $0617                   ; C599
    STA $0619                   ; C59C
LC59F:
    LDA $0678                   ; C59F
    CMP #$00                    ; C5A2
    BNE LC5D5                   ; C5A4
    LDA #$13                    ; C5A6
    LDX $0612                   ; C5A8
    LDY $0614                   ; C5AB
    JSR DrawSpriteAt            ; C5AE
    LDA #$12                    ; C5B1
    LDX $0613                   ; C5B3
    LDY $0615                   ; C5B6
    JSR DrawSpriteAt            ; C5B9
    LDA #$18                    ; C5BC
    LDX $0616                   ; C5BE
    LDY $0617                   ; C5C1
    JSR DrawSpriteAt            ; C5C4
    LDA #$19                    ; C5C7
    LDX $0618                   ; C5C9
    LDY $0619                   ; C5CC
    JSR DrawSpriteAt            ; C5CF
    JMP LC65C                   ; C5D2
LC5D5:
    LDA $0678                   ; C5D5
    CMP #$01                    ; C5D8
    BNE LC61A                   ; C5DA
    LDA #$11                    ; C5DC
    LDX $0612                   ; C5DE
    LDY $0614                   ; C5E1
    JSR DrawSpriteAt            ; C5E4
    LDA #$10                    ; C5E7
    LDX $0613                   ; C5E9
    LDY $0615                   ; C5EC
    JSR DrawSpriteAt            ; C5EF
    LDA #$16                    ; C5F2
    LDX $0616                   ; C5F4
    LDY $0617                   ; C5F7
    JSR DrawSpriteAt            ; C5FA
    LDA #$17                    ; C5FD
    LDX $0618                   ; C5FF
    LDY $0619                   ; C602
    JSR DrawSpriteAt            ; C605
    .byte $A9
; data region $2BC609-$2BC619 (code): code reachable from executed code but not decoded: JSR fall-through at $C605, reached by BNE at $C5A4
    .byte $B8,$8D,$79,$06,$A9,$A0,$8D,$7A,$06,$A9,$38,$8D,$1C,$06,$4C,$5C
    .byte $C6
LC61A:
    LDA $0678                   ; C61A
    CMP #$02                    ; C61D
    BNE LC65C                   ; C61F
    LDA #$15                    ; C621
    LDX $0612                   ; C623
    LDY $0614                   ; C626
    JSR DrawSpriteAt            ; C629
    LDA #$14                    ; C62C
    LDX $0613                   ; C62E
    LDY $0615                   ; C631
    JSR DrawSpriteAt            ; C634
    LDA #$1A                    ; C637
    LDX $0616                   ; C639
    LDY $0617                   ; C63C
    JSR DrawSpriteAt            ; C63F
    LDA #$1B                    ; C642
    LDX $0618                   ; C644
    LDY $0619                   ; C647
    JSR DrawSpriteAt            ; C64A
    LDA #$C8                    ; C64D
    STA $0679                   ; C64F
    LDA #$B0                    ; C652
    STA $067A                   ; C654
    LDA #$28                    ; C657
    STA $061C                   ; C659
LC65C:
    RTS                         ; C65C
CheckPaddleReturn:
; ball X/Y $0602/$0603 (radius $061E) against the four paddle lines: inside a paddle's span sets the new direction $0604 (SetBallSpeedYFromPaddle / X), $0625 = 0, AddScore (when $067C >= $067D) and sound $13; past a line without a paddle, $0625 = 1
    LDA $0602                   ; C65D
    SBC $061E                   ; C660
    STA $0622                   ; C663
    LDA $0622                   ; C666
    CMP $0616                   ; C669
    BCS LC6B2                   ; C66C
    LDA $0603                   ; C66E
    CMP $0617                   ; C671
    BCS LC679                   ; C674
    JMP LC7B3                   ; C676
LC679:
    LDA $0617                   ; C679
    CLC                         ; C67C
    ADC $061C                   ; C67D
    STA $061F                   ; C680
    LDA $0603                   ; C683
    CMP $061F                   ; C686
    BCC LC68E                   ; C689
    JMP LC7B3                   ; C68B
LC68E:
    JSR SetBallSpeedYFromPaddle ; C68E
    LDA $0606                   ; C691
    CMP #$01                    ; C694
    BNE LC6A5                   ; C696
    LDA #$00                    ; C698
    STA $0604                   ; C69A
    LDA #$01                    ; C69D
    STA $065D                   ; C69F
    JMP LC7BB                   ; C6A2
LC6A5:
    LDA #$01                    ; C6A5
    STA $0604                   ; C6A7
    LDA #$01                    ; C6AA
    STA $065D                   ; C6AC
    JMP LC7BB                   ; C6AF
LC6B2:
    LDA $0602                   ; C6B2
    CLC                         ; C6B5
    ADC $061E                   ; C6B6
    STA $0622                   ; C6B9
    LDA $0622                   ; C6BC
    CMP $0618                   ; C6BF
    BCC LC708                   ; C6C2
    LDA $0603                   ; C6C4
    CMP $0619                   ; C6C7
    BCS LC6CF                   ; C6CA
    JMP LC7B3                   ; C6CC
LC6CF:
    LDA $0619                   ; C6CF
    CLC                         ; C6D2
    ADC $061C                   ; C6D3
    STA $061F                   ; C6D6
    LDA $0603                   ; C6D9
    CMP $061F                   ; C6DC
    BCC LC6E4                   ; C6DF
    JMP LC7B3                   ; C6E1
LC6E4:
    JSR SetBallSpeedYFromPaddle ; C6E4
    LDA $0606                   ; C6E7
    CMP #$01                    ; C6EA
    BNE LC6FB                   ; C6EC
    LDA #$03                    ; C6EE
    STA $0604                   ; C6F0
    LDA #$01                    ; C6F3
    STA $065E                   ; C6F5
    JMP LC7BB                   ; C6F8
LC6FB:
    LDA #$02                    ; C6FB
    STA $0604                   ; C6FD
    LDA #$01                    ; C700
    STA $065E                   ; C702
    JMP LC7BB                   ; C705
LC708:
    LDA $0603                   ; C708
    CLC                         ; C70B
    ADC $061E                   ; C70C
    STA $061F                   ; C70F
    LDA $061F                   ; C712
    CMP $0615                   ; C715
    BCC LC75E                   ; C718
    LDA $0602                   ; C71A
    CMP $0613                   ; C71D
    BCS LC725                   ; C720
    JMP LC7B3                   ; C722
LC725:
    LDA $0613                   ; C725
    CLC                         ; C728
    ADC $061C                   ; C729
    STA $0622                   ; C72C
    LDA $0602                   ; C72F
    CMP $0622                   ; C732
    BCC LC73A                   ; C735
    JMP LC7B3                   ; C737
LC73A:
    JSR SetBallSpeedXFromPaddle ; C73A
    LDA $0605                   ; C73D
    CMP #$01                    ; C740
    BNE LC751                   ; C742
    LDA #$03                    ; C744
    STA $0604                   ; C746
    LDA #$01                    ; C749
    STA $0660                   ; C74B
    JMP LC7BB                   ; C74E
LC751:
    LDA #$00                    ; C751
    STA $0604                   ; C753
    LDA #$01                    ; C756
    STA $0660                   ; C758
    JMP LC7BB                   ; C75B
LC75E:
    LDA $0603                   ; C75E
    SBC $061E                   ; C761
    STA $061F                   ; C764
    LDA $061F                   ; C767
    CMP $0614                   ; C76A
    BCS LC7D0                   ; C76D
    LDA $0602                   ; C76F
    CMP $0612                   ; C772
    BCS LC77A                   ; C775
    JMP LC7B3                   ; C777
LC77A:
    LDA $0612                   ; C77A
    CLC                         ; C77D
    ADC $061C                   ; C77E
    STA $0622                   ; C781
    LDA $0602                   ; C784
    CMP $0622                   ; C787
    BCC LC78F                   ; C78A
    JMP LC7B3                   ; C78C
LC78F:
    JSR SetBallSpeedXFromPaddle ; C78F
    LDA $0605                   ; C792
    CMP #$01                    ; C795
    BNE LC7A6                   ; C797
    LDA #$02                    ; C799
    STA $0604                   ; C79B
    LDA #$01                    ; C79E
    STA $065F                   ; C7A0
    JMP LC7BB                   ; C7A3
LC7A6:
    LDA #$01                    ; C7A6
    STA $0604                   ; C7A8
    LDA #$01                    ; C7AB
    STA $065F                   ; C7AD
    JMP LC7BB                   ; C7B0
LC7B3:
    LDA #$01                    ; C7B3
    STA $0625                   ; C7B5
    JMP LC7D0                   ; C7B8
LC7BB:
    LDA #$00                    ; C7BB
    STA $0625                   ; C7BD
    LDA $067C                   ; C7C0
    CMP $067D                   ; C7C3
    BCC LC7D0                   ; C7C6
    JSR AddScore                ; C7C8
    LDA #$13                    ; C7CB
    STA $05CD                   ; C7CD
LC7D0:
    RTS                         ; C7D0
AddScore:
; 32-bit score $0634-$0637 += points $063A-$063D
    LDA $0634                   ; C7D1
    CLC                         ; C7D4
    ADC $063A                   ; C7D5
    STA $0634                   ; C7D8
    LDA $0635                   ; C7DB
    ADC $063B                   ; C7DE
    STA $0635                   ; C7E1
    LDA $0636                   ; C7E4
    ADC $063C                   ; C7E7
    STA $0636                   ; C7EA
    LDA $0637                   ; C7ED
    ADC $063D                   ; C7F0
    STA $0637                   ; C7F3
    LDA $0635                   ; C7F6
    CMP #$27                    ; C7F9
    BCC LC808                   ; C7FB
    LDA #$00                    ; C7FD
    STA $0635                   ; C7FF
    .byte $CE
; data region $2BC803-$2BC807 (code): code reachable from executed code but not decoded: STA fall-through at $C7FF, reached by BCC fall-through at $C7FB
    .byte $34,$06,$EE,$30,$06
LC808:
    RTS                         ; C808
CheckBallBehindPaddles:
; with $0625 set: the ball is lost ($0621 = 1) at X < $0C, X >= $F0, Y >= $D5 or Y < $33; a paddle side still turns it ($0604, flags $063D-$0640, $0641 = 1, sound $13)
    LDA $0602                   ; C809
    CMP $0616                   ; C80C
    BCS LC86E                   ; C80F
    LDA $0602                   ; C811
    CMP #$0C                    ; C814
    BCC LC866                   ; C816
    LDA $0603                   ; C818
    CMP $0617                   ; C81B
    BCS LC823                   ; C81E
    JMP LC9A0                   ; C820
LC823:
    LDA $0617                   ; C823
    CLC                         ; C826
    ADC $061C                   ; C827
    STA $061F                   ; C82A
    LDA $0603                   ; C82D
    CMP $061F                   ; C830
    BCC LC838                   ; C833
    JMP LC9A0                   ; C835
LC838:
    .byte $20,$D3,$D2,$AD,$06,$06,$C9,$01,$D0,$0D,$A9,$00,$8D,$04,$06,$A9
    .byte $01,$8D,$3D,$06,$4C,$96,$C9,$A9,$01,$8D,$04,$06,$A9,$01,$8D,$3D
    .byte $06,$4C,$96,$C9,$AD,$02,$06,$C9,$0E,$90,$03,$4C,$A0,$C9
LC866:
    LDA #$01                    ; C866
    STA $0621                   ; C868
    JMP LC9A0                   ; C86B
LC86E:
    LDA $0602                   ; C86E
    CMP $0618                   ; C871
    BCC LC8D3                   ; C874
    LDA $0602                   ; C876
    CMP #$F0                    ; C879
    BCS LC8CB                   ; C87B
    LDA $0603                   ; C87D
    CMP $0617                   ; C880
    BCS LC888                   ; C883
    JMP LC9A0                   ; C885
LC888:
    LDA $0617                   ; C888
    CLC                         ; C88B
    ADC $061C                   ; C88C
    STA $061F                   ; C88F
    LDA $0603                   ; C892
    CMP $061F                   ; C895
    BCC LC89D                   ; C898
    JMP LC9A0                   ; C89A
LC89D:
    JSR SetBallSpeedYFromPaddle ; C89D
    LDA $0606                   ; C8A0
    CMP #$01                    ; C8A3
    BNE LC8B4                   ; C8A5
    LDA #$03                    ; C8A7
    STA $0604                   ; C8A9
    LDA #$01                    ; C8AC
    STA $063E                   ; C8AE
    JMP LC996                   ; C8B1
LC8B4:
    LDA #$02                    ; C8B4
    STA $0604                   ; C8B6
    LDA #$01                    ; C8B9
    STA $063E                   ; C8BB
    JMP LC996                   ; C8BE
    .byte $AD,$02,$06,$C9,$F4,$B0,$03,$4C,$A0,$C9
LC8CB:
    LDA #$01                    ; C8CB
    STA $0621                   ; C8CD
    JMP LC9A0                   ; C8D0
LC8D3:
    LDA $0603                   ; C8D3
    CMP $0615                   ; C8D6
    BCC LC938                   ; C8D9
    LDA $0603                   ; C8DB
    CMP #$D5                    ; C8DE
    BCS LC930                   ; C8E0
    LDA $0602                   ; C8E2
    CMP $0613                   ; C8E5
    BCS LC8ED                   ; C8E8
    JMP LC9A0                   ; C8EA
LC8ED:
    LDA $0613                   ; C8ED
    CLC                         ; C8F0
    ADC $061C                   ; C8F1
    STA $0622                   ; C8F4
    LDA $0602                   ; C8F7
    CMP $0622                   ; C8FA
    BCC LC902                   ; C8FD
    JMP LC9A0                   ; C8FF
LC902:
    JSR SetBallSpeedXFromPaddle ; C902
    LDA $0605                   ; C905
    CMP #$01                    ; C908
    BNE LC919                   ; C90A
    LDA #$03                    ; C90C
    STA $0604                   ; C90E
    LDA #$01                    ; C911
    STA $0640                   ; C913
    JMP LC996                   ; C916
LC919:
    LDA #$00                    ; C919
    STA $0604                   ; C91B
    LDA #$01                    ; C91E
    STA $0640                   ; C920
    JMP LC996                   ; C923
    .byte $AD,$03,$06,$C9,$E4,$B0,$03,$4C,$A0,$C9
LC930:
    LDA #$01                    ; C930
    STA $0621                   ; C932
    JMP LC9A0                   ; C935
LC938:
    LDA $0603                   ; C938
    CMP $0614                   ; C93B
    BCC LC943                   ; C93E
    JMP LC9A0                   ; C940
LC943:
    LDA $0603                   ; C943
    CMP #$33                    ; C946
    BCC LC98E                   ; C948
    LDA $0602                   ; C94A
    CMP $0612                   ; C94D
    BCS LC955                   ; C950
    JMP LC9A0                   ; C952
LC955:
    LDA $0612                   ; C955
    CLC                         ; C958
    ADC $061C                   ; C959
    STA $0622                   ; C95C
    LDA $0602                   ; C95F
    CMP $0622                   ; C962
    BCC LC96A                   ; C965
    JMP LC9A0                   ; C967
LC96A:
    JSR SetBallSpeedXFromPaddle ; C96A
    LDA $0605                   ; C96D
    CMP #$01                    ; C970
    BNE LC981                   ; C972
    LDA #$02                    ; C974
    STA $0604                   ; C976
    LDA #$01                    ; C979
    STA $063F                   ; C97B
    JMP LC996                   ; C97E
LC981:
    LDA #$01                    ; C981
    STA $0604                   ; C983
    LDA #$01                    ; C986
    STA $063F                   ; C988
    JMP LC996                   ; C98B
LC98E:
    LDA #$01                    ; C98E
    STA $0621                   ; C990
    JMP LC9A0                   ; C993
LC996:
    LDA #$01                    ; C996
    STA $0641                   ; C998
    LDA #$13                    ; C99B
    STA $05CD                   ; C99D
LC9A0:
    RTS                         ; C9A0
CheckBallHitsItem:
; box of half-size $0653 around the item at $0651/$0652 against the ball $0602/$0603; on a hit clear the item
    LDA $0651                   ; C9A1
    SBC $0653                   ; C9A4
    STA $0661                   ; C9A7
    LDA $0651                   ; C9AA
    CLC                         ; C9AD
    ADC $0653                   ; C9AE
    STA $0662                   ; C9B1
    LDA $0652                   ; C9B4
    CLC                         ; C9B7
    ADC $0653                   ; C9B8
    STA $0664                   ; C9BB
    LDA $0652                   ; C9BE
    SBC $0653                   ; C9C1
    STA $0663                   ; C9C4
    LDA $0602                   ; C9C7
    CMP $0661                   ; C9CA
    BCS LC9D2                   ; C9CD
    JMP LCA7A                   ; C9CF
LC9D2:
    LDA $0602                   ; C9D2
    CMP $0662                   ; C9D5
    BCC LC9DD                   ; C9D8
    JMP LCA7A                   ; C9DA
LC9DD:
    LDA $0603                   ; C9DD
    CMP $0663                   ; C9E0
    BCS LC9E8                   ; C9E3
    JMP LCA7A                   ; C9E5
LC9E8:
    LDA $0603                   ; C9E8
    CMP $0664                   ; C9EB
    BCC LC9F3                   ; C9EE
    JMP LCA7A                   ; C9F0
LC9F3:
    LDA #$00                    ; C9F3
    STA $0651                   ; C9F5
    STA $0652                   ; C9F8
    LDA #$00                    ; C9FB
    STA $0658                   ; C9FD
    STA $0650                   ; CA00
    .byte $8D
; data region $2BCA04-$2BCA79 (code): code reachable from executed code but not decoded: STA fall-through at $CA00, reached by BCC at $C9EE
    .byte $5B,$06,$AD,$54,$06,$C9,$00,$D0,$0D,$A9,$11,$8D,$CD,$05,$A9,$01
    .byte $8D,$78,$06,$4C,$7A,$CA,$AD,$54,$06,$C9,$01,$D0,$10,$A9,$04,$8D
    .byte $00,$06,$8D,$01,$06,$A9,$12,$8D,$CD,$05,$4C,$7A,$CA,$AD,$54,$06
    .byte $C9,$02,$D0,$1C,$A9,$10,$8D,$CD,$05,$AD,$3A,$06,$8D,$66,$06,$A9
    .byte $C8,$8D,$3A,$06,$20,$D1,$C7,$AD,$66,$06,$8D,$3A,$06,$4C,$7A,$CA
    .byte $AD,$54,$06,$C9,$03,$D0,$15,$A9,$02,$8D,$00,$06,$8D,$01,$06,$A9
    .byte $04,$8D,$7D,$06,$A9,$12,$8D,$CD,$05,$4C,$7A,$CA,$A9,$02,$8D,$78
    .byte $06,$A9,$11,$8D,$CD,$05
LCA7A:
    RTS                         ; CA7A
    .byte $AD,$04,$06,$C9,$00,$D0,$0C,$AD,$03,$06,$ED,$1E,$06,$8D,$1F,$06
    .byte $4C,$BF,$CA,$AD,$04,$06,$C9,$01,$D0,$0D,$AD,$03,$06,$18,$6D,$1E
    .byte $06,$8D,$1F,$06,$4C,$BF,$CA,$AD,$04,$06,$C9,$02,$D0,$0D,$AD,$03
    .byte $06,$18,$6D,$1E,$06,$8D,$1F,$06,$4C,$BF,$CA,$AD,$03,$06,$ED,$1E
    .byte $06,$8D,$1F,$06,$60
DrawScore:
; score divided down into decimal digits (by $64 = 100, ...), each digit drawn with DrawSpriteAt from the table at $D42A
    LDA #$64                    ; CAC0
    STA $0626                   ; CAC2
    LDA $0634                   ; CAC5
    PHA                         ; CAC8
    .byte $1A
    LDA $0635                   ; CACA
    PHA                         ; CACD
    .byte $1A
    LDA $0636                   ; CACF
    PHA                         ; CAD2
    .byte $1A
    LDA $0637                   ; CAD4
    PHA                         ; CAD7
    LDA #$00                    ; CAD8
    STA $0628                   ; CADA
    STA $0629                   ; CADD
    LDY #$20                    ; CAE0
    CLC                         ; CAE2
    ROL $0634                   ; CAE3
    ROL $0635                   ; CAE6
    ROL $0636                   ; CAE9
    ROL $0637                   ; CAEC
LCAEF:
    ROL $0628                   ; CAEF
    ROL $0629                   ; CAF2
    BCS LCB0B                   ; CAF5
    LDA $0629                   ; CAF7
    CMP $0627                   ; CAFA
    BEQ LCB03                   ; CAFD
    BCC LCB1E                   ; CAFF
    BCS LCB0B                   ; CB01
LCB03:
    LDA $0628                   ; CB03
    CMP $0626                   ; CB06
    BCC LCB1E                   ; CB09
LCB0B:
    LDA $0628                   ; CB0B
    SBC $0626                   ; CB0E
    STA $0628                   ; CB11
    LDA $0629                   ; CB14
    SBC $0627                   ; CB17
    STA $0629                   ; CB1A
    SEC                         ; CB1D
LCB1E:
    ROL $0634                   ; CB1E
    ROL $0635                   ; CB21
    ROL $0636                   ; CB24
    ROL $0637                   ; CB27
    DEY                         ; CB2A
    BNE LCAEF                   ; CB2B
    LDA $8001                   ; CB2D
    LDA $0634                   ; CB30
    STA $062C                   ; CB33
    PLA                         ; CB36
    STA $0637                   ; CB37
    .byte $3A
    PLA                         ; CB3B
    STA $0636                   ; CB3C
    .byte $3A
    PLA                         ; CB40
    STA $0635                   ; CB41
    .byte $3A
    PLA                         ; CB45
    STA $0634                   ; CB46
    LDA #$0A                    ; CB49
    STA $0626                   ; CB4B
    LDA $0628                   ; CB4E
    PHA                         ; CB51
    LDA #$00                    ; CB52
    STA $062A                   ; CB54
    LDY #$10                    ; CB57
    CLC                         ; CB59
    ROL $0628                   ; CB5A
    ROL $0629                   ; CB5D
LCB60:
    ROL $062A                   ; CB60
    BCS LCB6D                   ; CB63
    LDA $062A                   ; CB65
    CMP $0626                   ; CB68
    BCC LCB77                   ; CB6B
LCB6D:
    LDA $062A                   ; CB6D
    SBC $0626                   ; CB70
    STA $062A                   ; CB73
    SEC                         ; CB76
LCB77:
    ROL $0628                   ; CB77
    ROL $0629                   ; CB7A
    DEY                         ; CB7D
    BNE LCB60                   ; CB7E
    LDA $0628                   ; CB80
    STA $062B                   ; CB83
    PLA                         ; CB86
    STA $0628                   ; CB87
    LDA $062C                   ; CB8A
    PHA                         ; CB8D
    LDA #$00                    ; CB8E
    STA $062E                   ; CB90
    LDY #$10                    ; CB93
    CLC                         ; CB95
    ROL $062C                   ; CB96
    ROL $062D                   ; CB99
LCB9C:
    ROL $062E                   ; CB9C
    BCS LCBA9                   ; CB9F
    LDA $062E                   ; CBA1
    CMP $0626                   ; CBA4
    BCC LCBB3                   ; CBA7
LCBA9:
    LDA $062E                   ; CBA9
    SBC $0626                   ; CBAC
    STA $062E                   ; CBAF
    SEC                         ; CBB2
LCBB3:
    ROL $062C                   ; CBB3
    ROL $062D                   ; CBB6
    DEY                         ; CBB9
    BNE LCB9C                   ; CBBA
    LDA $062C                   ; CBBC
    STA $062F                   ; CBBF
    PLA                         ; CBC2
    STA $062C                   ; CBC3
    LDA $0630                   ; CBC6
    PHA                         ; CBC9
    LDA #$00                    ; CBCA
    STA $0632                   ; CBCC
    LDY #$10                    ; CBCF
    CLC                         ; CBD1
    ROL $0630                   ; CBD2
    ROL $0631                   ; CBD5
LCBD8:
    ROL $0632                   ; CBD8
    BCS LCBE5                   ; CBDB
    LDA $0632                   ; CBDD
    CMP $0626                   ; CBE0
    BCC LCBEF                   ; CBE3
LCBE5:
    LDA $0632                   ; CBE5
    SBC $0626                   ; CBE8
    STA $0632                   ; CBEB
    SEC                         ; CBEE
LCBEF:
    ROL $0630                   ; CBEF
    ROL $0631                   ; CBF2
    DEY                         ; CBF5
    BNE LCBD8                   ; CBF6
    LDA $0630                   ; CBF8
    STA $0633                   ; CBFB
    PLA                         ; CBFE
    STA $0630                   ; CBFF
    LDY $062B                   ; CC02
    LDA LD42A,Y                 ; CC05
    LDX #$5C                    ; CC08
    LDY #$1B                    ; CC0A
    JSR DrawSpriteAt            ; CC0C
    LDY $062E                   ; CC0F
    LDA LD42A,Y                 ; CC12
    LDX #$54                    ; CC15
    LDY #$1B                    ; CC17
    JSR DrawSpriteAt            ; CC19
    LDY $062F                   ; CC1C
    LDA LD42A,Y                 ; CC1F
    LDX #$4C                    ; CC22
    LDY #$1B                    ; CC24
    JSR DrawSpriteAt            ; CC26
    LDY $0632                   ; CC29
    LDA LD42A,Y                 ; CC2C
    LDX #$44                    ; CC2F
    LDY #$1B                    ; CC31
    JSR DrawSpriteAt            ; CC33
    RTS                         ; CC36
CheckBallBackInField:
; with $0641 set: once the ball is back inside the paddle line its flag ($063D-$0640) names, clears the flags and $0625/$0641 and AddScore
    LDA $063D                   ; CC37
    CMP #$01                    ; CC3A
    BEQ LCC41                   ; CC3C
    JMP LCC6A                   ; CC3E
LCC41:
    LDA $0602                   ; CC41
    SBC $061E                   ; CC44
    STA $0622                   ; CC47
    LDA $0622                   ; CC4A
    CMP $0616                   ; CC4D
    BCS LCC55                   ; CC50
    JMP LCD02                   ; CC52
LCC55:
    LDA #$00                    ; CC55
    STA $063D                   ; CC57
    LDA #$00                    ; CC5A
    STA $0625                   ; CC5C
    LDA #$00                    ; CC5F
    STA $0641                   ; CC61
    JSR AddScore                ; CC64
    JMP LCD02                   ; CC67
LCC6A:
    LDA $063E                   ; CC6A
    CMP #$01                    ; CC6D
    BEQ LCC74                   ; CC6F
    JMP LCC9E                   ; CC71
LCC74:
    LDA $0602                   ; CC74
    CLC                         ; CC77
    ADC $061E                   ; CC78
    STA $0622                   ; CC7B
    LDA $0622                   ; CC7E
    CMP $0618                   ; CC81
    BCC LCC89                   ; CC84
    JMP LCD02                   ; CC86
LCC89:
    LDA #$00                    ; CC89
    STA $063E                   ; CC8B
    LDA #$00                    ; CC8E
    STA $0625                   ; CC90
    LDA #$00                    ; CC93
    STA $0641                   ; CC95
    JSR AddScore                ; CC98
    JMP LCD02                   ; CC9B
LCC9E:
    LDA $0640                   ; CC9E
    CMP #$01                    ; CCA1
    BEQ LCCA8                   ; CCA3
    JMP LCCD2                   ; CCA5
LCCA8:
    LDA $0603                   ; CCA8
    CLC                         ; CCAB
    ADC $061E                   ; CCAC
    STA $061F                   ; CCAF
    LDA $061F                   ; CCB2
    CMP $0615                   ; CCB5
    BCC LCCBD                   ; CCB8
    JMP LCD02                   ; CCBA
LCCBD:
    LDA #$00                    ; CCBD
    STA $0640                   ; CCBF
    LDA #$00                    ; CCC2
    STA $0625                   ; CCC4
    LDA #$00                    ; CCC7
    STA $0641                   ; CCC9
    JSR AddScore                ; CCCC
    JMP LCD02                   ; CCCF
LCCD2:
    LDA $063F                   ; CCD2
    CMP #$01                    ; CCD5
    BEQ LCCDC                   ; CCD7
    JMP LCD02                   ; CCD9
LCCDC:
    LDA $0603                   ; CCDC
    SBC $061E                   ; CCDF
    STA $061F                   ; CCE2
    LDA $061F                   ; CCE5
    CMP $0614                   ; CCE8
    BCS LCCF0                   ; CCEB
    JMP LCD02                   ; CCED
LCCF0:
    LDA #$00                    ; CCF0
    STA $063F                   ; CCF2
    LDA #$00                    ; CCF5
    STA $0625                   ; CCF7
    LDA #$00                    ; CCFA
    STA $0641                   ; CCFC
    JSR AddScore                ; CCFF
LCD02:
    RTS                         ; CD02
UpdateItem:
; while $0658 = 1 draw the item at $0651/$0652; after a time ($065A, $0650 reaching $FE) remove it or place a new one at a random spot (RandomByte)
    LDA $0658                   ; CD03
    CMP #$01                    ; CD06
    BEQ LCD0D                   ; CD08
    JMP LCD3D                   ; CD0A
LCD0D:
    LDY $0654                   ; CD0D
    LDA LD434,Y                 ; CD10
    LDX $0651                   ; CD13
    LDY $0652                   ; CD16
    JSR DrawSpriteAt            ; CD19
    LDA $065A                   ; CD1C
    CMP #$FE                    ; CD1F
    BCS LCD26                   ; CD21
    JMP LCDC8                   ; CD23
LCD26:
    LDA #$00                    ; CD26
    STA $0658                   ; CD28
    LDA #$00                    ; CD2B
    STA $065A                   ; CD2D
    LDA #$00                    ; CD30
    STA $0650                   ; CD32
    LDA #$00                    ; CD35
    STA $0651                   ; CD37
    STA $0652                   ; CD3A
LCD3D:
    LDA $0650                   ; CD3D
    CMP #$FE                    ; CD40
    BCS LCD47                   ; CD42
    JMP LCDC8                   ; CD44
LCD47:
    LDA #$00                    ; CD47
    STA $0650                   ; CD49
    JSR RandomByte              ; CD4C
    STA $0609                   ; CD4F
    LDA #$00                    ; CD52
    STA $0654                   ; CD54
    LDY #$10                    ; CD57
    CLC                         ; CD59
    ROL $0609                   ; CD5A
    ROL $060A                   ; CD5D
LCD60:
    ROL $0654                   ; CD60
    BCS LCD6D                   ; CD63
    LDA $0654                   ; CD65
    CMP $0677                   ; CD68
    BCC LCD77                   ; CD6B
LCD6D:
    LDA $0654                   ; CD6D
    SBC $0677                   ; CD70
    STA $0654                   ; CD73
    SEC                         ; CD76
LCD77:
    ROL $0609                   ; CD77
    ROL $060A                   ; CD7A
    DEY                         ; CD7D
    BNE LCD60                   ; CD7E
    JSR RandomByte              ; CD80
    STA $0609                   ; CD83
    LDA #$00                    ; CD86
    STA $0656                   ; CD88
    LDY #$10                    ; CD8B
    CLC                         ; CD8D
    ROL $0609                   ; CD8E
    ROL $060A                   ; CD91
LCD94:
    ROL $0656                   ; CD94
    BCS LCDA1                   ; CD97
    LDA $0656                   ; CD99
    CMP $0659                   ; CD9C
    BCC LCDAB                   ; CD9F
LCDA1:
    LDA $0656                   ; CDA1
    SBC $0659                   ; CDA4
    STA $0656                   ; CDA7
    SEC                         ; CDAA
LCDAB:
    ROL $0609                   ; CDAB
    ROL $060A                   ; CDAE
    DEY                         ; CDB1
    BNE LCD94                   ; CDB2
    LDA #$01                    ; CDB4
    STA $0658                   ; CDB6
    LDY $0656                   ; CDB9
    LDA LD439,Y                 ; CDBC
    STA $0651                   ; CDBF
    LDA LD442,Y                 ; CDC2
    STA $0652                   ; CDC5
LCDC8:
    RTS                         ; CDC8
DrawLifeHearts:
; when $067B is set: one 2x2 block (offset 0) per life $061D from PPU $0077 rightwards (EndFrame each), then blank blocks for the lives lost $0620 from $007B leftwards
    LDA $067B                   ; CDC9
    CMP #$01                    ; CDCC
    BEQ LCDD3                   ; CDCE
    JMP LCE71                   ; CDD0
LCDD3:
    LDA #$00                    ; CDD3
    STA $067B                   ; CDD5
    LDA #$00                    ; CDD8
    STA $0642                   ; CDDA
    LDA #$00                    ; CDDD
    STA $0643                   ; CDDF
    LDA #$77                    ; CDE2
    STA $0646                   ; CDE4
    LDA #$00                    ; CDE7
    STA $0647                   ; CDE9
    LDA #$02                    ; CDEC
    STA $0644                   ; CDEE
    LDA #$02                    ; CDF1
    STA $0645                   ; CDF3
LCDF6:
    INC $0648                   ; CDF6
    JSR EndFrame                ; CDF9
    JSR QueueScreenBlockFromVars; CDFC
    LDA $0648                   ; CDFF
    CMP $061D                   ; CE02
    BCS LCE1E                   ; CE05
    LDA $0642                   ; CE07
    CLC                         ; CE0A
    ADC $0644                   ; CE0B
    STA $0642                   ; CE0E
    LDA $0646                   ; CE11
    CLC                         ; CE14
    ADC $0644                   ; CE15
    STA $0646                   ; CE18
    JMP LCDF6                   ; CE1B
LCE1E:
    LDA $0620                   ; CE1E
    CMP #$00                    ; CE21
    BEQ LCE71                   ; CE23
    LDA #$7B                    ; CE25
    STA $0642                   ; CE27
    LDA #$00                    ; CE2A
    STA $0643                   ; CE2C
    LDA #$7B                    ; CE2F
    STA $0646                   ; CE31
    LDA #$00                    ; CE34
    STA $0647                   ; CE36
    LDA #$02                    ; CE39
    STA $0644                   ; CE3B
    LDA #$02                    ; CE3E
    STA $0645                   ; CE40
    LDA $0620                   ; CE43
    STA $064A                   ; CE46
LCE49:
    DEC $064A                   ; CE49
    JSR QueueScreenBlockFromVars; CE4C
    LDA $064A                   ; CE4F
    CMP #$00                    ; CE52
    BEQ LCE6B                   ; CE54
    LDA $0642                   ; CE56
    SBC $0644                   ; CE59
    STA $0642                   ; CE5C
    LDA $0646                   ; CE5F
    SBC $0644                   ; CE62
    STA $0646                   ; CE65
    JMP LCE49                   ; CE68
LCE6B:
    LDA $061D                   ; CE6B
    STA $064A                   ; CE6E
LCE71:
    RTS                         ; CE71
DrawPlayIcon:
; 2x2 stage block offset $0554 to PPU $004C (CopyScreenBlockStepwise); at round start and when the pause ends
    LDA #$54                    ; CE72
    STA $0642                   ; CE74
    LDA #$05                    ; CE77
    STA $0643                   ; CE79
    LDA #$4C                    ; CE7C
    STA $0646                   ; CE7E
    LDA #$00                    ; CE81
    STA $0647                   ; CE83
    LDA #$02                    ; CE86
    STA $0644                   ; CE88
    LDA #$02                    ; CE8B
    STA $0645                   ; CE8D
    LDA $0642                   ; CE90
    CLC                         ; CE93
    ADC $0644                   ; CE94
    STA $064D                   ; CE97
    LDA #$40                    ; CE9A
    STA $064F                   ; CE9C
    JSR EndFrame                ; CE9F
    JSR CopyScreenBlockStepwise ; CEA2
    RTS                         ; CEA5
ErasePlayIcon:
; 2x2 stage block offset $004C back to PPU $004C; when pausing and after a lost ball
    LDA #$4C                    ; CEA6
    STA $0642                   ; CEA8
    LDA #$00                    ; CEAB
    STA $0643                   ; CEAD
    LDA #$4C                    ; CEB0
    STA $0646                   ; CEB2
    LDA #$00                    ; CEB5
    STA $0647                   ; CEB7
    LDA #$02                    ; CEBA
    STA $0644                   ; CEBC
    LDA #$02                    ; CEBF
    STA $0645                   ; CEC1
    LDA $0642                   ; CEC4
    CLC                         ; CEC7
    ADC $0644                   ; CEC8
    STA $064D                   ; CECB
    LDA #$40                    ; CECE
    STA $064F                   ; CED0
    JSR EndFrame                ; CED3
    JSR CopyScreenBlockStepwise ; CED6
    RTS                         ; CED9
DrawLevelBlock:
; 4x2 stage block offset $04C0 to PPU $01CC (middle of the field), then the level $066D as two digit sprites at ($AA/$B0,$7C) (division by 10)
    LDA #$C0                    ; CEDA
    STA $0642                   ; CEDC
    LDA #$04                    ; CEDF
    STA $0643                   ; CEE1
    LDA #$CC                    ; CEE4
    STA $0646                   ; CEE6
    LDA #$01                    ; CEE9
    STA $0647                   ; CEEB
    LDA #$04                    ; CEEE
    STA $0644                   ; CEF0
    LDA #$02                    ; CEF3
    STA $0645                   ; CEF5
    LDA $0642                   ; CEF8
    CLC                         ; CEFB
    ADC $0644                   ; CEFC
    STA $064D                   ; CEFF
    LDA #$40                    ; CF02
    STA $064F                   ; CF04
    JSR EndFrame                ; CF07
    JSR CopyScreenBlockStepwise ; CF0A
    JSR JmpClrACTFun            ; CF0D
    LDA #$0A                    ; CF10
    STA $0626                   ; CF12
    LDA $066D                   ; CF15
    PHA                         ; CF18
    LDA #$00                    ; CF19
    STA $066F                   ; CF1B
    LDY #$10                    ; CF1E
    CLC                         ; CF20
    ROL $066D                   ; CF21
    ROL $066E                   ; CF24
LCF27:
    ROL $066F                   ; CF27
    BCS LCF34                   ; CF2A
    LDA $066F                   ; CF2C
    CMP $0626                   ; CF2F
    BCC LCF3E                   ; CF32
LCF34:
    LDA $066F                   ; CF34
    SBC $0626                   ; CF37
    STA $066F                   ; CF3A
    SEC                         ; CF3D
LCF3E:
    ROL $066D                   ; CF3E
    ROL $066E                   ; CF41
    DEY                         ; CF44
    BNE LCF27                   ; CF45
    LDA $066D                   ; CF47
    STA $0670                   ; CF4A
    PLA                         ; CF4D
    STA $066D                   ; CF4E
    LDA $0670                   ; CF51
    CMP #$00                    ; CF54
    BEQ LCF65                   ; CF56
    LDY $0670                   ; CF58
    LDA LD42A,Y                 ; CF5B
    LDX #$B0                    ; CF5E
    LDY #$7C                    ; CF60
    JSR DrawSpriteAt            ; CF62
LCF65:
    LDY $066F                   ; CF65
    LDA LD42A,Y                 ; CF68
    LDX #$AA                    ; CF6B
    LDY #$7C                    ; CF6D
    JSR DrawSpriteAt            ; CF6F
    JSR EndFrame                ; CF72
    RTS                         ; CF75
RestoreCenterBlock:
; 4x2 stage block offset $01CC back to PPU $01CC (CopyScreenBlockStepwise)
    LDA #$CC                    ; CF76
    STA $0642                   ; CF78
    LDA #$01                    ; CF7B
    STA $0643                   ; CF7D
    LDA #$CC                    ; CF80
    STA $0646                   ; CF82
    LDA #$01                    ; CF85
    STA $0647                   ; CF87
    LDA #$04                    ; CF8A
    STA $0644                   ; CF8C
    LDA #$02                    ; CF8F
    STA $0645                   ; CF91
    LDA $0642                   ; CF94
    CLC                         ; CF97
    ADC $0644                   ; CF98
    STA $064D                   ; CF9B
    LDA #$40                    ; CF9E
    STA $064F                   ; CFA0
    JSR EndFrame                ; CFA3
    JSR CopyScreenBlockStepwise ; CFA6
    RTS                         ; CFA9
DrawLevelUpBlock:
; 4x2 stage block offset $04C8 to PPU $01CC
    LDA #$C8                    ; CFAA
    STA $0642                   ; CFAC
    LDA #$04                    ; CFAF
    STA $0643                   ; CFB1
    LDA #$CC                    ; CFB4
    STA $0646                   ; CFB6
    LDA #$01                    ; CFB9
    STA $0647                   ; CFBB
    LDA #$04                    ; CFBE
    STA $0644                   ; CFC0
    LDA #$02                    ; CFC3
    STA $0645                   ; CFC5
    LDA $0642                   ; CFC8
    CLC                         ; CFCB
    ADC $0644                   ; CFCC
    STA $064D                   ; CFCF
    LDA #$40                    ; CFD2
    STA $064F                   ; CFD4
    JSR EndFrame                ; CFD7
    JSR CopyScreenBlockStepwise ; CFDA
    RTS                         ; CFDD
RestoreCenterBlock_2:
; same code as RestoreCenterBlock
    LDA #$CC                    ; CFDE
    STA $0642                   ; CFE0
    LDA #$01                    ; CFE3
    STA $0643                   ; CFE5
    LDA #$CC                    ; CFE8
    STA $0646                   ; CFEA
    LDA #$01                    ; CFED
    STA $0647                   ; CFEF
    LDA #$04                    ; CFF2
    STA $0644                   ; CFF4
    LDA #$02                    ; CFF7
    STA $0645                   ; CFF9
    LDA $0642                   ; CFFC
    CLC                         ; CFFF
    ADC $0644                   ; D000
    STA $064D                   ; D003
    LDA #$40                    ; D006
    STA $064F                   ; D008
    JSR EndFrame                ; D00B
    JSR CopyScreenBlockStepwise ; D00E
    RTS                         ; D011
DrawFailBlock:
; 4x2 stage block offset $04D0 to PPU $01CC; called by PlayFailSequence
    LDA #$D0                    ; D012
    STA $0642                   ; D014
    LDA #$04                    ; D017
    STA $0643                   ; D019
    LDA #$CC                    ; D01C
    STA $0646                   ; D01E
    LDA #$01                    ; D021
    STA $0647                   ; D023
    LDA #$04                    ; D026
    STA $0644                   ; D028
    LDA #$02                    ; D02B
    STA $0645                   ; D02D
    LDA $0642                   ; D030
    CLC                         ; D033
    ADC $0644                   ; D034
    STA $064D                   ; D037
    LDA #$40                    ; D03A
    STA $064F                   ; D03C
    JSR EndFrame                ; D03F
    JSR CopyScreenBlockStepwise ; D042
    LDA $064F                   ; D045
    SBC $0644                   ; D048
    STA $064B                   ; D04B
    RTS                         ; D04E
RestoreFailBlock:
; 4x2 stage block offset $01CC back to PPU $01CC, then again at the position moved on by $064B
    LDA #$CC                    ; D04F
    STA $0642                   ; D051
    LDA #$01                    ; D054
    STA $0643                   ; D056
    LDA #$CC                    ; D059
    STA $0646                   ; D05B
    LDA #$01                    ; D05E
    STA $0647                   ; D060
    LDA #$04                    ; D063
    STA $0644                   ; D065
    LDA #$02                    ; D068
    STA $0645                   ; D06A
    LDA $0642                   ; D06D
    CLC                         ; D070
    ADC $0644                   ; D071
    STA $064D                   ; D074
    LDA #$40                    ; D077
    STA $064F                   ; D079
    JSR EndFrame                ; D07C
    JSR CopyScreenBlockStepwise ; D07F
    LDA $064F                   ; D082
    SBC $0644                   ; D085
    STA $064B                   ; D088
    LDA $0642                   ; D08B
    CLC                         ; D08E
    ADC $064B                   ; D08F
    STA $0642                   ; D092
    LDA $0643                   ; D095
    ADC $064C                   ; D098
    STA $0643                   ; D09B
    LDA $0646                   ; D09E
    CLC                         ; D0A1
    ADC $064B                   ; D0A2
    STA $0646                   ; D0A5
    LDA $0647                   ; D0A8
    ADC $064C                   ; D0AB
    STA $0647                   ; D0AE
    LDA $0642                   ; D0B1
    CLC                         ; D0B4
    ADC $0644                   ; D0B5
    STA $064D                   ; D0B8
    JSR EndFrame                ; D0BB
    JSR CopyScreenBlockStepwise ; D0BE
    RTS                         ; D0C1
DrawPauseBlock:
; 4x2 stage block offset $0540 to PPU $01CC; called by CheckPause
    LDA #$40                    ; D0C2
    STA $0642                   ; D0C4
    LDA #$05                    ; D0C7
    STA $0643                   ; D0C9
    LDA #$CC                    ; D0CC
    STA $0646                   ; D0CE
    LDA #$01                    ; D0D1
    STA $0647                   ; D0D3
    LDA #$04                    ; D0D6
    STA $0644                   ; D0D8
    LDA #$02                    ; D0DB
    STA $0645                   ; D0DD
    LDA $0642                   ; D0E0
    CLC                         ; D0E3
    ADC $0644                   ; D0E4
    STA $064D                   ; D0E7
    LDA #$40                    ; D0EA
    STA $064F                   ; D0EC
    JSR EndFrame                ; D0EF
    JSR CopyScreenBlockStepwise ; D0F2
    RTS                         ; D0F5
RestoreCenterBlock_3:
; 4x2 stage block offset $01CC back to PPU $01CC (the rest of its code is not decoded); called when the pause ends
    LDA #$CC                    ; D0F6
    STA $0642                   ; D0F8
    LDA #$01                    ; D0FB
    STA $0643                   ; D0FD
    LDA #$CC                    ; D100
    STA $0646                   ; D102
    LDA #$01                    ; D105
    STA $0647                   ; D107
    LDA #$04                    ; D10A
    STA $0644                   ; D10C
    LDA #$02                    ; D10F
    STA $0645                   ; D111
    LDA $0642                   ; D114
    CLC                         ; D117
    .byte $6D
; data region $2BD119-$2BD129 (code): code reachable from executed code but not decoded: CLC fall-through at $D117, reached by BNE at $C46F
    .byte $44,$06,$8D,$4D,$06,$A9,$40,$8D,$4F,$06,$20,$05,$EA,$20,$92,$D1
    .byte $60
DrawAllLevelsBlock:
; 6x2 stage block offset $0548 to PPU $01CA
    LDA #$48                    ; D12A
    STA $0642                   ; D12C
    LDA #$05                    ; D12F
    STA $0643                   ; D131
    LDA #$CA                    ; D134
    STA $0646                   ; D136
    LDA #$01                    ; D139
    STA $0647                   ; D13B
    LDA #$06                    ; D13E
    STA $0644                   ; D140
    LDA #$02                    ; D143
    STA $0645                   ; D145
    LDA $0642                   ; D148
    CLC                         ; D14B
    ADC $0644                   ; D14C
    STA $064D                   ; D14F
    LDA #$40                    ; D152
    STA $064F                   ; D154
    JSR EndFrame                ; D157
    JSR CopyScreenBlockStepwise ; D15A
    RTS                         ; D15D
    .byte $A9,$CA,$8D,$42,$06,$A9,$01,$8D,$43,$06,$A9,$CA,$8D,$46,$06,$A9
    .byte $01,$8D,$47,$06,$A9,$06,$8D,$44,$06,$A9,$02,$8D,$45,$06,$AD,$42
    .byte $06,$18,$6D,$44,$06,$8D,$4D,$06,$A9,$40,$8D,$4F,$06,$20,$05,$EA
    .byte $20,$92,$D1,$60
CopyScreenBlockStepwise:
; QueueScreenBlockTwice and EndFrame, moving the source/target ($0642/$0646) by the block width until $064D, then a second pass
    JSR QueueScreenBlockTwice   ; D192
    JSR EndFrame                ; D195
    LDA $0642                   ; D198
    CMP $064D                   ; D19B
    BCS LD1BA                   ; D19E
    LDA $0642                   ; D1A0
    CLC                         ; D1A3
    ADC $0644                   ; D1A4
    STA $0642                   ; D1A7
    LDA $0646                   ; D1AA
    CLC                         ; D1AD
    ADC $0644                   ; D1AE
    STA $0646                   ; D1B1
    JSR EndFrame                ; D1B4
    JMP CopyScreenBlockStepwise ; D1B7
LD1BA:
    LDA $064F                   ; D1BA
    SBC $0644                   ; D1BD
    STA $064B                   ; D1C0
    LDA $0642                   ; D1C3
    CLC                         ; D1C6
    ADC $064B                   ; D1C7
    STA $0642                   ; D1CA
    LDA $0643                   ; D1CD
    ADC $064C                   ; D1D0
    STA $0643                   ; D1D3
    LDA $0646                   ; D1D6
    CLC                         ; D1D9
    ADC $064B                   ; D1DA
    STA $0646                   ; D1DD
    LDA $0647                   ; D1E0
    ADC $064C                   ; D1E3
    STA $0647                   ; D1E6
    LDA $0642                   ; D1E9
    CLC                         ; D1EC
    ADC $0644                   ; D1ED
    STA $064E                   ; D1F0
LD1F3:
    JSR QueueScreenBlockTwice   ; D1F3
    LDA $0642                   ; D1F6
    CMP $064E                   ; D1F9
    BCS LD218                   ; D1FC
    LDA $0642                   ; D1FE
    CLC                         ; D201
    ADC $0644                   ; D202
    STA $0642                   ; D205
    LDA $0646                   ; D208
    CLC                         ; D20B
    ADC $0644                   ; D20C
    STA $0646                   ; D20F
    JSR EndFrame                ; D212
    JMP LD1F3                   ; D215
LD218:
    RTS                         ; D218
QueueScreenBlockFromVars:
; QueueScreenBlock with source $0642/$0643, PPU address $0646/$0647, size $0644 x $0645
    LDA $0642                   ; D219
    STA $04                     ; D21C
    LDA $0643                   ; D21E
    STA $05                     ; D221
    LDA $0646                   ; D223
    STA $02                     ; D226
    LDA $0647                   ; D228
    STA $03                     ; D22B
    LDA $0644                   ; D22D
    STA $06                     ; D230
    LDA $0645                   ; D232
    STA $07                     ; D235
    JSR QueueScreenBlock        ; D237
    RTS                         ; D23A
QueueScreenBlockTwice:
; QueueScreenBlock and QueueScreenBlock_2 with the same parameters ($0642-$0647)
    LDA $0642                   ; D23B
    STA $04                     ; D23E
    LDA $0643                   ; D240
    STA $05                     ; D243
    LDA $0646                   ; D245
    STA $02                     ; D248
    LDA $0647                   ; D24A
    STA $03                     ; D24D
    LDA $0644                   ; D24F
    STA $06                     ; D252
    LDA $0645                   ; D254
    STA $07                     ; D257
    JSR QueueScreenBlock        ; D259
    LDA $0642                   ; D25C
    STA $04                     ; D25F
    LDA $0643                   ; D261
    STA $05                     ; D264
    LDA $0646                   ; D266
    STA $02                     ; D269
    LDA $0647                   ; D26B
    STA $03                     ; D26E
    LDA $0644                   ; D270
    STA $06                     ; D273
    LDA $0645                   ; D275
    STA $07                     ; D278
    JSR QueueScreenBlock_2      ; D27A
    RTS                         ; D27D
RandomByte:
; $060D += 1; $060F = ($060F - $060D) * 5 (with carry); returns it in A
    INC $060D                   ; D27E
    LDA $060F                   ; D281
    SBC $060D                   ; D284
    PHA                         ; D287
    ASL A                       ; D288
    ASL A                       ; D289
    STA $0F                     ; D28A
    PLA                         ; D28C
    ROL A                       ; D28D
    CLC                         ; D28E
    ADC $0F                     ; D28F
    STA $060F                   ; D291
    RTS                         ; D294
CopyTopRowBlocks:
; two 4x2 stage blocks, offsets $08 and $0C to PPU $0000 and $0004 (QueueScreenBlockFromVars), then EndFrame; when $0649 is set (game or round reset)
    LDA #$08                    ; D295
    STA $0642                   ; D297
    LDA #$00                    ; D29A
    STA $0643                   ; D29C
    LDA #$00                    ; D29F
    STA $0646                   ; D2A1
    LDA #$00                    ; D2A4
    STA $0647                   ; D2A6
    LDA #$04                    ; D2A9
    STA $0644                   ; D2AB
    LDA #$02                    ; D2AE
    STA $0645                   ; D2B0
LD2B3:
    JSR QueueScreenBlockFromVars; D2B3
    LDA $0642                   ; D2B6
    CLC                         ; D2B9
    ADC #$04                    ; D2BA
    STA $0642                   ; D2BC
    LDA $0646                   ; D2BF
    CLC                         ; D2C2
    ADC #$04                    ; D2C3
    STA $0646                   ; D2C5
    LDA $0642                   ; D2C8
    CMP #$10                    ; D2CB
    BCC LD2B3                   ; D2CD
    JSR EndFrame                ; D2CF
    RTS                         ; D2D2
SetBallSpeedYFromPaddle:
; offset of the ball Y from the side paddle ($0603 - $0617) picks the Y speed $0601 (1, 2 or 4, by $0678)
    LDA $0603                   ; D2D3
    SBC $0617                   ; D2D6
    STA $061F                   ; D2D9
    LDA $0678                   ; D2DC
    CMP #$00                    ; D2DF
    BNE LD304                   ; D2E1
    LDA $061F                   ; D2E3
    CMP #$10                    ; D2E6
    BCS LD2F2                   ; D2E8
    LDA #$01                    ; D2EA
    STA $0601                   ; D2EC
    JMP LD34A                   ; D2EF
LD2F2:
    LDA $061F                   ; D2F2
    CMP #$20                    ; D2F5
    BCS LD2FC                   ; D2F7
    JMP LD34A                   ; D2F9
LD2FC:
    LDA #$04                    ; D2FC
    STA $0601                   ; D2FE
    JMP LD34A                   ; D301
LD304:
    LDA $0678                   ; D304
    CMP #$01                    ; D307
    BNE LD32C                   ; D309
    LDA $061F                   ; D30B
    CMP #$10                    ; D30E
    BCS LD31A                   ; D310
    LDA #$02                    ; D312
    STA $0601                   ; D314
    JMP LD34A                   ; D317
LD31A:
    LDA $061F                   ; D31A
    CMP #$20                    ; D31D
    BCS LD324                   ; D31F
    JMP LD34A                   ; D321
LD324:
    LDA #$04                    ; D324
    STA $0601                   ; D326
    JMP LD34A                   ; D329
LD32C:
    LDA $061F                   ; D32C
    CMP #$0B                    ; D32F
    BCS LD33B                   ; D331
    LDA #$02                    ; D333
    STA $0601                   ; D335
    JMP LD34A                   ; D338
LD33B:
    LDA $061F                   ; D33B
    CMP #$15                    ; D33E
    BCS LD345                   ; D340
    JMP LD34A                   ; D342
LD345:
    LDA #$04                    ; D345
    STA $0601                   ; D347
LD34A:
    RTS                         ; D34A
SetBallSpeedXFromPaddle:
; offset of the ball X from the top/bottom paddle ($0602 - $0612) picks the X speed $0600
    LDA $0602                   ; D34B
    SBC $0612                   ; D34E
    STA $0622                   ; D351
    LDA $0678                   ; D354
    CMP #$00                    ; D357
    BNE LD37C                   ; D359
    LDA $0622                   ; D35B
    CMP #$10                    ; D35E
    BCS LD36A                   ; D360
    LDA #$04                    ; D362
    STA $0600                   ; D364
    JMP LD3C2                   ; D367
LD36A:
    LDA $0622                   ; D36A
    CMP #$20                    ; D36D
    BCS LD374                   ; D36F
    JMP LD3C2                   ; D371
LD374:
    LDA #$02                    ; D374
    STA $0600                   ; D376
    JMP LD3C2                   ; D379
LD37C:
    LDA $0678                   ; D37C
    CMP #$01                    ; D37F
    BNE LD3A4                   ; D381
    LDA $0622                   ; D383
    CMP #$10                    ; D386
    BCS LD392                   ; D388
    LDA #$04                    ; D38A
    STA $0600                   ; D38C
    JMP LD3C2                   ; D38F
LD392:
    LDA $0622                   ; D392
    CMP #$20                    ; D395
    BCS LD39C                   ; D397
    JMP LD3C2                   ; D399
LD39C:
    LDA #$02                    ; D39C
    STA $0600                   ; D39E
    JMP LD3C2                   ; D3A1
LD3A4:
    LDA $0622                   ; D3A4
    CMP #$0B                    ; D3A7
    BCS LD3B3                   ; D3A9
    LDA #$04                    ; D3AB
    STA $0600                   ; D3AD
    JMP LD3C2                   ; D3B0
LD3B3:
    LDA $0622                   ; D3B3
    CMP #$15                    ; D3B6
    BCS LD3BD                   ; D3B8
    JMP LD3C2                   ; D3BA
LD3BD:
    LDA #$02                    ; D3BD
    STA $0600                   ; D3BF
LD3C2:
    RTS                         ; D3C2
ResetRound:
; ball back to ($80,$86), item and flags cleared, $060E = 1 (round start), paddle limits $0679/$067A reset
    LDA #$80                    ; D3C3
    STA $0602                   ; D3C5
    LDA #$86                    ; D3C8
    STA $0603                   ; D3CA
    LDA #$00                    ; D3CD
    STA $0651                   ; D3CF
    STA $0652                   ; D3D2
    LDA #$01                    ; D3D5
    STA $060E                   ; D3D7
    LDA #$00                    ; D3DA
    STA $0621                   ; D3DC
    LDA #$00                    ; D3DF
    STA $0625                   ; D3E1
    LDA #$00                    ; D3E4
    STA $0658                   ; D3E6
    LDA #$00                    ; D3E9
    STA $0650                   ; D3EB
    LDA #$30                    ; D3EE
    STA $061C                   ; D3F0
    LDA #$C0                    ; D3F3
    STA $0679                   ; D3F5
    LDA #$A8                    ; D3F8
    STA $067A                   ; D3FA
    LDA #$01                    ; D3FD
    STA $066B                   ; D3FF
    LDA #$00                    ; D402
    STA $0678                   ; D404
    LDA #$01                    ; D407
    STA $0649                   ; D409
    LDA #$02                    ; D40C
    STA $067D                   ; D40E
    RTS                         ; D411
LD412:
    .byte $00,$01,$02,$03
LD416:
    .byte $04,$05,$06,$07
LD41A:
    .byte $08,$09,$0A,$0B
LD41E:
    .byte $0C,$0D,$0E,$0F,$01,$02,$03,$04,$01,$01,$02,$02
LD42A:
    .byte $1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
LD434:
    .byte $26,$27,$28,$29,$2A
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
    STA $0100,X                 ; D4B9
    INX                         ; D4BC
    TXA                         ; D4BD
    CLC                         ; D4BE
    ADC #$C8                    ; D4BF
    CMP #$F4                    ; D4C1
    BNE LD4B6                   ; D4C3
    JMP $0100                   ; D4C5
LD4C8:
; data region $2BD4C8-$2BD4F3 (code): return-to-menu stub: 44 bytes copied to $0100 by the loop at $D4B4 (X = 0 to $2B, LDA $D4C8,X) and run there by JMP $0100
    .incbin "baserom.bin", $2BD4C8, $0B38   ; never accessed in recorded play
