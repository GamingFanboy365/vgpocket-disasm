; Rainbows -- bank $1F6, file $3EC000-$3EDFFF, CPU $C000-$DFFF
; code 1749 bytes, CPU data 185, graphics 0, untouched 6403
.segment "BANK_1F6"

    .byte $06
LC001:
    .addr LC003                 ; C001
LC003:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LC00F                 ; C00D
LC00F:
    .byte $22,$00,$20,$00,$2C,$00,$32,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $3C,$00,$10,$00,$38,$00,$1C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $01,$00,$0E,$00,$26,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $05,$00,$06,$00,$27,$00,$07,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC08F:
    .addr LC091                 ; C08F
LC091:
    .byte $01,$12
    .addr $8001                 ; C093
    .byte $00,$90,$01,$90
GameMain:
; called from the reset code: video set-up, bank 4 at $A000, StopSound, PlayGame, and again forever
    LDA #$48                    ; C099
    STA Reg2010_Shadow          ; C09B
    LDA #$00                    ; C09D
    STA Reg4106_Shadow          ; C09F
    JSR SetSprites8x16          ; C0A1
    LDA #$04                    ; C0A4
    STA AddrA000Bank            ; C0A6
    JSR MapRomA000              ; C0A8
    JSR StopSound               ; C0AB
    JSR PlayGame                ; C0AE
    JMP GameMain                ; C0B1
    .byte $60
PlayGame:
; loads stage 0, CHR banks and palettes, InitGame, ScreenOn, DrawLifeIcons; each round: status digits, ShowLevelIntro, then the frame loop until the time runs out
    LDA #$00                    ; C0B5
    STA $58                     ; C0B7
    LDA #$00                    ; C0B9
    STA $59                     ; C0BB
    LDA #$00                    ; C0BD
    JSR LoadStageNumber         ; C0BF
    LDA #$05                    ; C0C2
    STA Addr8000Bank            ; C0C4
    JSR MapRom8000              ; C0C6
    LDA #$00                    ; C0C9
    STA $00                     ; C0CB
    LDA #$00                    ; C0CD
    STA $01                     ; C0CF
    LDA #$0C                    ; C0D1
    STA $B3                     ; C0D3
    JSR SetSpriteChrBanks       ; C0D5
    LDA #$D5                    ; C0D8
    STA $04                     ; C0DA
    LDA #$89                    ; C0DC
    STA $05                     ; C0DE
    JSR LoadPaletteBlocks       ; C0E0
    LDA #$00                    ; C0E3
    STA $05CD                   ; C0E5
    JSR InitGame                ; C0E8
    JSR ScreenOn                ; C0EB
    JSR DrawLifeIcons           ; C0EE
LC0F1:
    JSR DrawTime                ; C0F1
    JSR DrawRainbowCount        ; C0F4
    JSR DrawTargetCount         ; C0F7
    JSR ShowLevelIntro          ; C0FA
LC0FD:
    JSR JmpClrACTFun            ; C0FD
LC100:
    JSR AdvanceScrollX          ; C100
    JSR DrawPot                 ; C103
    JSR UpdatePot               ; C106
    JSR UpdateFallingStar       ; C109
    JSR DrawRainbowTrail        ; C10C
    JSR UpdateTimer             ; C10F
    JSR CountCaughtStar         ; C112
    JSR DrawPauseSprite         ; C115
    JSR CheckStarCatch          ; C118
    JSR EndFrame                ; C11B
    JMP LC0FD                   ; C11E
FinishRound:
; reached when the time is 00 (from UpdateFallingStar): EndRound, StartNextRound, then back to the round start of PlayGame
    JSR EndRound                ; C121
    JSR StartNextRound          ; C124
    JMP LC0F1                   ; C127
    .byte $20,$F6,$E4,$60
AdvanceScrollX:
; ScrollX + 1 (called every frame)
    LDA ScrollX                 ; C12E
    CLC                         ; C130
    ADC #$01                    ; C131
    STA ScrollX                 ; C133
    RTS                         ; C135
StartNextRound:
; time digits $061B/$061A = 60, rainbow count $0620/$0621 = 0, sparkle off; the level $0624 goes up when the round was passed ($0629 = 0)
    LDA #$06                    ; C136
    STA $061B                   ; C138
    LDA #$00                    ; C13B
    STA $061A                   ; C13D
    STA $0620                   ; C140
    STA $0621                   ; C143
    STA $0614                   ; C146
    LDA $5000                   ; C149
    LDA $0629                   ; C14C
    CMP #$00                    ; C14F
    BEQ LC156                   ; C151
    JMP LC15C                   ; C153
LC156:
    INC $0624                   ; C156
    JMP LC193                   ; C159
LC15C:
    LDA $0629                   ; C15C
    CMP #$01                    ; C15F
    BEQ LC166                   ; C161
    JMP LC169                   ; C163
LC166:
    JMP LC193                   ; C166
LC169:
; data region $3EC169-$3EC192 (code): bank 1F6 $C169-$C193: reached from the not-taken side of BEQ $C161
    LDA $0629                   ; C169
    CMP #$02                    ; C16C
    BEQ LC173                   ; C16E
    JMP LC17E                   ; C170
LC173:
    LDA #$00                    ; C173
    STA $0624                   ; C175
    JSR DrawLifeIcons           ; C178
    JMP LC193                   ; C17B
LC17E:
    LDA $0629                   ; C17E
    CMP #$03                    ; C181
    BEQ LC188                   ; C183
    JMP LC193                   ; C185
LC188:
    LDA #$00                    ; C188
    STA $0624                   ; C18A
LC18D:
    JSR DrawLifeIcons           ; C18D
LC190:
    JMP LC193                   ; C190
LC193:
    RTS                         ; C193
InitGame:
; scanline IRQ on ($C3), split-scroll values, pot X $0604 = $80, first star X (RandomizeStarX), speeds, timers and flags
    LDA #$01                    ; C194
    STA IRQEnable               ; C196
    LDA #$C3                    ; C198
    STA PortC000Val             ; C19A
    LDA PPUCTRL_Shadow          ; C19C
    AND #$FC                    ; C19E
    ORA #$00                    ; C1A0
    STA $20                     ; C1A2
    LDA #$0E                    ; C1A4
    STA $21                     ; C1A6
    LDA #$23                    ; C1A8
    STA $1C                     ; C1AA
    LDA #$00                    ; C1AC
    STA $1D                     ; C1AE
    LDA #$00                    ; C1B0
    STA $22                     ; C1B2
    LDA #$00                    ; C1B4
    STA $23                     ; C1B6
    LDA #$80                    ; C1B8
    STA $0604                   ; C1BA
    JSR RandomizeStarX          ; C1BD
    LDA #$7F                    ; C1C0
    STA $0605                   ; C1C2
    LDA #$03                    ; C1C5
    STA $0606                   ; C1C7
    LDA #$95                    ; C1CA
    STA $0611                   ; C1CC
    LDA #$02                    ; C1CF
    STA $0612                   ; C1D1
    LDA #$18                    ; C1D4
    STA $0609                   ; C1D6
    LDA #$2C                    ; C1D9
    STA $060C                   ; C1DB
    LDA #$19                    ; C1DE
    STA $0616                   ; C1E0
    LDA #$03                    ; C1E3
    STA $060A                   ; C1E5
    LDA #$08                    ; C1E8
    STA $0613                   ; C1EA
    LDA #$05                    ; C1ED
    STA $0615                   ; C1EF
    LDA #$03                    ; C1F2
    STA $060F                   ; C1F4
    STA $0610                   ; C1F7
    LDA #$06                    ; C1FA
    STA $061B                   ; C1FC
    LDA #$00                    ; C1FF
    STA $0624                   ; C201
    LDA #$FF                    ; C204
    STA $0626                   ; C206
    LDA #$00                    ; C209
    STA $0608                   ; C20B
    STA $060B                   ; C20E
    STA $0614                   ; C211
    STA $0617                   ; C214
    STA $0619                   ; C217
    STA $061A                   ; C21A
    STA $061F                   ; C21D
    STA $0622                   ; C220
    STA $0623                   ; C223
    STA $0629                   ; C226
    RTS                         ; C229
EndRound:
; compares the rainbow count $0621/$0620 with the target of level $0624; short of it sets $0629 and RemoveLifeIcon; shows the result sprite ($0629: 0 pass, 1 fail, 2 no lives left) at X $80, Y $60 for four seconds
    LDA #$00                    ; C22A
    STA $0629                   ; C22C
    STA $B5                     ; C22F
    LDY $0624                   ; C231
    LDA $0621                   ; C234
    CMP LC7B2,Y                 ; C237
    BCS LC244                   ; C23A
    LDA #$01                    ; C23C
    STA $0629                   ; C23E
    JMP LC25F                   ; C241
LC244:
    LDY $0624                   ; C244
    LDA LC7B2,Y                 ; C247
    CMP $0621                   ; C24A
    BNE LC25F                   ; C24D
    LDY $0624                   ; C24F
    LDA $0620                   ; C252
    CMP LC7B7,Y                 ; C255
    BCS LC25F                   ; C258
    LDA #$01                    ; C25A
    STA $0629                   ; C25C
LC25F:
    LDA $0629                   ; C25F
    BEQ LC267                   ; C262
    JSR RemoveLifeIcon          ; C264
LC267:
    JSR JmpClrACTFun            ; C267
    JSR AdvanceScrollX          ; C26A
    JSR DrawPot                 ; C26D
    INC $061F                   ; C270
    LDA $061F                   ; C273
    CMP #$3C                    ; C276
    BCC LC287                   ; C278
    LDA #$00                    ; C27A
    STA $061F                   ; C27C
    INC $B5                     ; C27F
    LDA $B5                     ; C281
    CMP #$04                    ; C283
    BEQ LC2C3                   ; C285
LC287:
    LDA $061F                   ; C287
    CMP #$1E                    ; C28A
    BCS LC2BD                   ; C28C
    LDA $062B                   ; C28E
    BEQ LC29D                   ; C291
    LDA #$02                    ; C293
    STA $0629                   ; C295
    LDA #$00                    ; C298
    STA $062B                   ; C29A
LC29D:
    LDA $0629                   ; C29D
    CMP #$00                    ; C2A0
    BNE LC2B0                   ; C2A2
    LDA $0624                   ; C2A4
    CMP #$04                    ; C2A7
    BNE LC2B0                   ; C2A9
    LDA #$03                    ; C2AB
    STA $0629                   ; C2AD
LC2B0:
    LDY $0629                   ; C2B0
    LDA LC2C4,Y                 ; C2B3
    LDX #$80                    ; C2B6
    LDY #$60                    ; C2B8
    JSR DrawSpriteAt            ; C2BA
LC2BD:
    JSR EndFrame                ; C2BD
    JMP LC267                   ; C2C0
LC2C3:
    RTS                         ; C2C3
LC2C4:
    .byte $2A,$25,$29,$3A
ShowLevelIntro:
; for six seconds: the level sprites ($1E and $1F + level $0624 at Y $45) and the sprites $26 then $27 at X $80, Y $60
    LDA #$00                    ; C2C8
    STA $B5                     ; C2CA
LC2CC:
    JSR JmpClrACTFun            ; C2CC
    JSR AdvanceScrollX          ; C2CF
    INC $061F                   ; C2D2
    LDA $061F                   ; C2D5
    CMP #$3C                    ; C2D8
    BCC LC2E3                   ; C2DA
    LDA #$00                    ; C2DC
    STA $061F                   ; C2DE
    INC $B5                     ; C2E1
LC2E3:
    LDA $061F                   ; C2E3
    CMP #$1E                    ; C2E6
    BCC LC305                   ; C2E8
    LDA $B5                     ; C2EA
    CMP #$03                    ; C2EC
    BCC LC2FC                   ; C2EE
    LDA #$27                    ; C2F0
    LDX #$80                    ; C2F2
    LDY #$60                    ; C2F4
    JSR DrawSpriteAt            ; C2F6
    JMP LC305                   ; C2F9
LC2FC:
    LDA #$26                    ; C2FC
    LDX #$80                    ; C2FE
    LDY #$60                    ; C300
    JSR DrawSpriteAt            ; C302
LC305:
    LDA #$1E                    ; C305
    LDX #$80                    ; C307
    LDY #$45                    ; C309
    JSR DrawSpriteAt            ; C30B
    LDA $0624                   ; C30E
    CLC                         ; C311
    ADC #$1F                    ; C312
    LDX #$95                    ; C314
    LDY #$45                    ; C316
    JSR DrawSpriteAt            ; C318
    JSR DrawPot                 ; C31B
    LDA $B5                     ; C31E
    CMP #$06                    ; C320
    BCS LC32A                   ; C322
    JSR EndFrame                ; C324
    JMP LC2CC                   ; C327
LC32A:
    RTS                         ; C32A
DrawPot:
; sprite $1D at X $0604, Y $BF (bank 5 at $8000)
    LDA #$05                    ; C32B
    STA Addr8000Bank            ; C32D
    JSR MapRom8000              ; C32F
    LDA #$1D                    ; C332
    LDX $0604                   ; C334
    LDY #$BF                    ; C337
    JSR DrawSpriteAt            ; C339
    RTS                         ; C33C
DrawRainbowTrail:
; SelectTrailFrame, then the trail sprite from a table by $0609 at the star's X $060D and Y $0610
    JSR SelectTrailFrame        ; C33D
    LDY $0609                   ; C340
    LDA LC482,Y                 ; C343
    LDX $060D                   ; C346
    LDY $0610                   ; C349
    JSR DrawSpriteAt            ; C34C
    RTS                         ; C34F
SelectTrailFrame:
; $0609 (0-15) from the star's Y $0610 in steps of 8 ($B8 and below)
    LDA $0610                   ; C350
    CMP #$B8                    ; C353
    BCC LC35F                   ; C355
    LDA #$00                    ; C357
    STA $0609                   ; C359
    JMP LC473                   ; C35C
LC35F:
    CMP #$B0                    ; C35F
    BCC LC36B                   ; C361
    LDA #$01                    ; C363
    STA $0609                   ; C365
    JMP LC473                   ; C368
LC36B:
    CMP #$A8                    ; C36B
    BCC LC377                   ; C36D
    LDA #$02                    ; C36F
    STA $0609                   ; C371
    JMP LC473                   ; C374
LC377:
    CMP #$A0                    ; C377
    BCC LC383                   ; C379
    LDA #$03                    ; C37B
    STA $0609                   ; C37D
    JMP LC473                   ; C380
LC383:
    CMP #$98                    ; C383
    BCC LC38F                   ; C385
    LDA #$04                    ; C387
    STA $0609                   ; C389
    JMP LC473                   ; C38C
LC38F:
    CMP #$90                    ; C38F
    BCC LC39B                   ; C391
    LDA #$05                    ; C393
    STA $0609                   ; C395
    JMP LC473                   ; C398
LC39B:
    CMP #$88                    ; C39B
    BCC LC3A7                   ; C39D
    LDA #$06                    ; C39F
    STA $0609                   ; C3A1
    JMP LC473                   ; C3A4
LC3A7:
    CMP #$80                    ; C3A7
    BCC LC3B3                   ; C3A9
    LDA #$07                    ; C3AB
    STA $0609                   ; C3AD
    JMP LC473                   ; C3B0
LC3B3:
    CMP #$78                    ; C3B3
    BCC LC3BF                   ; C3B5
    LDA #$08                    ; C3B7
    STA $0609                   ; C3B9
    JMP LC473                   ; C3BC
LC3BF:
    CMP #$70                    ; C3BF
    BCC LC3CB                   ; C3C1
    LDA #$09                    ; C3C3
    STA $0609                   ; C3C5
    JMP LC473                   ; C3C8
LC3CB:
    CMP #$68                    ; C3CB
    BCC LC3D7                   ; C3CD
    LDA #$0A                    ; C3CF
    STA $0609                   ; C3D1
    JMP LC473                   ; C3D4
LC3D7:
    CMP #$60                    ; C3D7
    BCC LC3E3                   ; C3D9
    LDA #$0B                    ; C3DB
    STA $0609                   ; C3DD
    JMP LC473                   ; C3E0
LC3E3:
    CMP #$58                    ; C3E3
    BCC LC3EF                   ; C3E5
    LDA #$0C                    ; C3E7
    STA $0609                   ; C3E9
    JMP LC473                   ; C3EC
LC3EF:
    CMP #$50                    ; C3EF
    BCC LC3FB                   ; C3F1
    LDA #$0D                    ; C3F3
    STA $0609                   ; C3F5
    JMP LC473                   ; C3F8
LC3FB:
    CMP #$48                    ; C3FB
    BCC LC407                   ; C3FD
    LDA #$0E                    ; C3FF
    STA $0609                   ; C401
    JMP LC473                   ; C404
LC407:
    CMP #$40                    ; C407
    BCC LC413                   ; C409
    LDA #$0F                    ; C40B
    STA $0609                   ; C40D
    JMP LC473                   ; C410
LC413:
    CMP #$38                    ; C413
    BCC LC41F                   ; C415
    LDA #$10                    ; C417
    STA $0609                   ; C419
    JMP LC473                   ; C41C
LC41F:
    CMP #$30                    ; C41F
    BCC LC42B                   ; C421
    LDA #$11                    ; C423
    STA $0609                   ; C425
    JMP LC473                   ; C428
LC42B:
    CMP #$28                    ; C42B
    BCC LC437                   ; C42D
    LDA #$12                    ; C42F
    STA $0609                   ; C431
    JMP LC473                   ; C434
LC437:
    CMP #$20                    ; C437
    BCC LC443                   ; C439
    LDA #$13                    ; C43B
    STA $0609                   ; C43D
    JMP LC473                   ; C440
LC443:
    CMP #$18                    ; C443
    BCC LC44F                   ; C445
    LDA #$14                    ; C447
    STA $0609                   ; C449
    JMP LC473                   ; C44C
LC44F:
    CMP #$10                    ; C44F
    BCC LC45B                   ; C451
    LDA #$15                    ; C453
    STA $0609                   ; C455
    JMP LC473                   ; C458
LC45B:
    CMP #$08                    ; C45B
    BCC LC467                   ; C45D
    LDA #$16                    ; C45F
    STA $0609                   ; C461
    JMP LC473                   ; C464
LC467:
    CMP #$00                    ; C467
    BCC LC473                   ; C469
    LDA #$17                    ; C46B
    STA $0609                   ; C46D
    JMP LC473                   ; C470
LC473:
    RTS                         ; C473
RandomizeStarX:
; star X $060D = (RandomSeed AND $EB) + $0F
    JSR RandomNext              ; C474
    LDA RandomSeed              ; C477
    AND #$EB                    ; C479
    CLC                         ; C47B
    ADC #$0F                    ; C47C
    STA $060D                   ; C47E
    RTS                         ; C481
LC482:
    .byte $00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F
    .byte $10,$11,$12,$13,$14,$15,$16,$17,$18
UpdateFallingStar:
; unless paused ($0623): steps the star frame $060C every 8 frames, adds the level's fall speed to $060F/$0610; at the bottom picks a new X and restarts at the top, or ends the round (time 00); draws the star
    LDA $0623                   ; C49B
    BNE LC4EC                   ; C49E
    DEC $0613                   ; C4A0
    LDA $0613                   ; C4A3
    BNE LC4BC                   ; C4A6
    LDA #$08                    ; C4A8
    STA $0613                   ; C4AA
    INC $060C                   ; C4AD
    LDA $060C                   ; C4B0
    CMP #$2F                    ; C4B3
    BCC LC4BC                   ; C4B5
    LDA #$2C                    ; C4B7
    STA $060C                   ; C4B9
LC4BC:
    LDY $0624                   ; C4BC
    LDA $060F                   ; C4BF
    CLC                         ; C4C2
    ADC LC79E,Y                 ; C4C3
    STA $060F                   ; C4C6
    LDA $0610                   ; C4C9
    ADC LC7A3,Y                 ; C4CC
    STA $0610                   ; C4CF
    CMP #$C0                    ; C4D2
    BCC LC4EC                   ; C4D4
    JSR RandomizeStarX          ; C4D6
    LDA #$00                    ; C4D9
    STA $060F                   ; C4DB
    STA $0610                   ; C4DE
    LDA $061A                   ; C4E1
    ORA $061B                   ; C4E4
    BNE LC4EC                   ; C4E7
    JMP FinishRound             ; C4E9
LC4EC:
    LDA $060C                   ; C4EC
    LDX $060D                   ; C4EF
    LDY $0610                   ; C4F2
    JSR DrawSpriteAt            ; C4F5
    RTS                         ; C4F8
CheckStarCatch:
; a star low enough within 12 pixels of the pot X $0604: sparkle at its X ($0618), sound, $0622 (count up), $0619; then animates the sparkle frames (table) at Y $A7
    LDA $0623                   ; C4F9
    BNE LC53C                   ; C4FC
    LDA $0614                   ; C4FE
    BNE LC53C                   ; C501
    LDA $0610                   ; C503
    CMP #$A7                    ; C506
    BCC LC53C                   ; C508
    CMP #$B2                    ; C50A
    BCS LC53C                   ; C50C
    LDA $0604                   ; C50E
    SEC                         ; C511
    SBC #$0C                    ; C512
    CMP $060D                   ; C514
    BCS LC53C                   ; C517
    LDA $0604                   ; C519
    CLC                         ; C51C
    ADC #$0C                    ; C51D
    CMP $060D                   ; C51F
    BCC LC53C                   ; C522
    LDA $060D                   ; C524
    STA $0618                   ; C527
    LDA #$01                    ; C52A
    STA $0614                   ; C52C
    LDA #$11                    ; C52F
    STA $05CD                   ; C531
    STA $0622                   ; C534
    LDA #$10                    ; C537
    STA $0619                   ; C539
LC53C:
    LDA $0614                   ; C53C
    BEQ LC580                   ; C53F
    DEC $0615                   ; C541
    LDA $0615                   ; C544
    BNE LC575                   ; C547
    LDA #$05                    ; C549
    STA $0615                   ; C54B
    INC $0617                   ; C54E
    LDY $0617                   ; C551
    LDA LC581,Y                 ; C554
    STA $0616                   ; C557
    LDA $0617                   ; C55A
    CMP #$04                    ; C55D
    BNE LC575                   ; C55F
    LDA #$00                    ; C561
    STA $0617                   ; C563
    STA $0614                   ; C566
    LDY $0617                   ; C569
    LDA LC581,Y                 ; C56C
    STA $0616                   ; C56F
    JMP LC580                   ; C572
LC575:
    LDA $0616                   ; C575
    LDX $0618                   ; C578
    LDY #$A7                    ; C57B
    JSR DrawSpriteAt            ; C57D
LC580:
    RTS                         ; C580
LC581:
    .byte $19,$1A,$1B,$1C
UpdatePot:
; JmpBiosKeyFun; moves the pot X $0603/$0604 with Left/Right at the level's speed, clamped to the screen (unless $0619 holds it); Start toggles the pause flag $0623
    JSR JmpBiosKeyFun           ; C585
    LDA $0623                   ; C588
    BEQ LC590                   ; C58B
    JMP LC5E2                   ; C58D
LC590:
    LDY $0624                   ; C590
    LDA $0619                   ; C593
    BEQ LC59E                   ; C596
    DEC $0619                   ; C598
    JMP LC5E2                   ; C59B
LC59E:
    LDA PadHeld                 ; C59E
    AND #$02                    ; C5A0
    BEQ LC5C0                   ; C5A2
    LDA $0603                   ; C5A4
    SEC                         ; C5A7
    SBC LC7A8,Y                 ; C5A8
    STA $0603                   ; C5AB
    LDA $0604                   ; C5AE
    SBC LC7AD,Y                 ; C5B1
    STA $0604                   ; C5B4
    CMP #$16                    ; C5B7
    BCS LC5C0                   ; C5B9
    LDA #$16                    ; C5BB
    STA $0604                   ; C5BD
LC5C0:
    LDA PadHeld                 ; C5C0
    AND #$01                    ; C5C2
    BEQ LC5E2                   ; C5C4
    LDA $0603                   ; C5C6
    CLC                         ; C5C9
    ADC LC7A8,Y                 ; C5CA
    STA $0603                   ; C5CD
    LDA $0604                   ; C5D0
    ADC LC7AD,Y                 ; C5D3
    STA $0604                   ; C5D6
    CMP #$F3                    ; C5D9
    BCC LC5E2                   ; C5DB
    LDA #$F3                    ; C5DD
    STA $0604                   ; C5DF
LC5E2:
    LDA PadPressed              ; C5E2
    AND #$10                    ; C5E4
    BEQ LC5FA                   ; C5E6
    LDA $0623                   ; C5E8
    BEQ LC5F5                   ; C5EB
    LDA #$00                    ; C5ED
    STA $0623                   ; C5EF
    JMP LC5FA                   ; C5F2
LC5F5:
    LDA #$01                    ; C5F5
    STA $0623                   ; C5F7
LC5FA:
    RTS                         ; C5FA
UpdateTimer:
; every 60 frames ($061F) counts the time digits $061A/$061B down (unless paused), then DrawTime
    INC $061F                   ; C5FB
    LDA $061F                   ; C5FE
    CMP #$3C                    ; C601
    BCC LC62F                   ; C603
    LDA #$00                    ; C605
    STA $061F                   ; C607
    LDA $0623                   ; C60A
    BNE LC62C                   ; C60D
    LDA $061A                   ; C60F
    BEQ LC61A                   ; C612
    DEC $061A                   ; C614
    JMP LC62C                   ; C617
LC61A:
    LDA $061B                   ; C61A
    BEQ LC62C                   ; C61D
    LDA #$09                    ; C61F
    STA $061A                   ; C621
    LDA $061B                   ; C624
    BEQ LC62C                   ; C627
    DEC $061B                   ; C629
LC62C:
    JSR DrawTime                ; C62C
LC62F:
    RTS                         ; C62F
DrawTime:
; the time digits $061B/$061A as tiles $0742+n at PPU $033D/$033E (QueueScreenBlock)
    LDA $061B                   ; C630
    CLC                         ; C633
    ADC #$42                    ; C634
    STA $04                     ; C636
    LDA #$07                    ; C638
    STA $05                     ; C63A
    LDA #$3D                    ; C63C
    STA $02                     ; C63E
    LDA #$03                    ; C640
    STA $03                     ; C642
    LDA #$01                    ; C644
    STA $06                     ; C646
    LDA #$02                    ; C648
    STA $07                     ; C64A
    JSR QueueScreenBlock        ; C64C
    LDA $061A                   ; C64F
    CLC                         ; C652
    ADC #$42                    ; C653
    STA $04                     ; C655
    LDA #$07                    ; C657
    STA $05                     ; C659
    LDA #$3E                    ; C65B
    STA $02                     ; C65D
    LDA #$03                    ; C65F
    STA $03                     ; C661
    LDA #$01                    ; C663
    STA $06                     ; C665
    LDA #$02                    ; C667
    STA $07                     ; C669
    JSR QueueScreenBlock        ; C66B
    RTS                         ; C66E
CountCaughtStar:
; when $0622 is set: adds 1 to the rainbow count $0620/$0621, then DrawRainbowCount
    LDA $0622                   ; C66F
    BEQ LC691                   ; C672
    LDA #$00                    ; C674
    STA $0622                   ; C676
    LDA $0620                   ; C679
    CMP #$09                    ; C67C
    BEQ LC686                   ; C67E
    INC $0620                   ; C680
    JMP LC68E                   ; C683
LC686:
    LDA #$00                    ; C686
    STA $0620                   ; C688
    INC $0621                   ; C68B
LC68E:
    JSR DrawRainbowCount        ; C68E
LC691:
    RTS                         ; C691
DrawRainbowCount:
; the count digits $0621/$0620 at PPU $0330/$0331
    LDA $0621                   ; C692
    CLC                         ; C695
    ADC #$42                    ; C696
    STA $04                     ; C698
    LDA #$07                    ; C69A
    STA $05                     ; C69C
    LDA #$30                    ; C69E
    STA $02                     ; C6A0
    LDA #$03                    ; C6A2
    STA $03                     ; C6A4
    LDA #$01                    ; C6A6
    STA $06                     ; C6A8
    LDA #$02                    ; C6AA
    STA $07                     ; C6AC
    JSR QueueScreenBlock        ; C6AE
    LDA $0620                   ; C6B1
    CLC                         ; C6B4
    ADC #$42                    ; C6B5
    STA $04                     ; C6B7
    LDA #$07                    ; C6B9
    STA $05                     ; C6BB
    LDA #$31                    ; C6BD
    STA $02                     ; C6BF
    LDA #$03                    ; C6C1
    STA $03                     ; C6C3
    LDA #$01                    ; C6C5
    STA $06                     ; C6C7
    LDA #$02                    ; C6C9
    STA $07                     ; C6CB
    JSR QueueScreenBlock        ; C6CD
    RTS                         ; C6D0
    .byte $30,$31,$32,$33,$34,$35,$36,$37,$38,$39
DrawTargetCount:
; the target digits of level $0624 (two tables) at PPU $0336/$0337
    LDY $0624                   ; C6DB
    LDA LC7B2,Y                 ; C6DE
    CLC                         ; C6E1
    ADC #$42                    ; C6E2
    STA $04                     ; C6E4
    LDA #$07                    ; C6E6
    STA $05                     ; C6E8
    LDA #$36                    ; C6EA
    STA $02                     ; C6EC
    LDA #$03                    ; C6EE
    STA $03                     ; C6F0
    LDA #$01                    ; C6F2
    STA $06                     ; C6F4
    LDA #$02                    ; C6F6
    STA $07                     ; C6F8
    JSR QueueScreenBlock        ; C6FA
    LDY $0624                   ; C6FD
    LDA LC7B7,Y                 ; C700
    CLC                         ; C703
    ADC #$42                    ; C704
    STA $04                     ; C706
    LDA #$07                    ; C708
    STA $05                     ; C70A
    LDA #$37                    ; C70C
    STA $02                     ; C70E
    LDA #$03                    ; C710
    STA $03                     ; C712
    LDA #$01                    ; C714
    STA $06                     ; C716
    LDA #$02                    ; C718
    STA $07                     ; C71A
    JSR QueueScreenBlock        ; C71C
    RTS                         ; C71F
DrawLifeIcons:
; three 2x2 blocks (screen offset $0740) from PPU $0324 on; $062A = the position after the last
    LDA #$00                    ; C720
    STA $B6                     ; C722
    LDA #$24                    ; C724
    STA $B5                     ; C726
LC728:
    LDA #$40                    ; C728
    STA $04                     ; C72A
    LDA #$07                    ; C72C
    STA $05                     ; C72E
    LDA $B5                     ; C730
    STA $02                     ; C732
    LDA #$03                    ; C734
    STA $03                     ; C736
    LDA #$02                    ; C738
    STA $06                     ; C73A
    LDA #$02                    ; C73C
    STA $07                     ; C73E
    JSR QueueScreenBlock        ; C740
    INC $B6                     ; C743
    LDA $B6                     ; C745
    CMP #$03                    ; C747
    INC $B5                     ; C749
    INC $B5                     ; C74B
    BCC LC728                   ; C74D
    LDA $B5                     ; C74F
    STA $062A                   ; C751
    RTS                         ; C754
RemoveLifeIcon:
; moves $062A back two tiles and queues the stage screen's own 2x2 block at that position (erasing the icon); with none left sets $062B
    LDA $062A                   ; C755
    CMP #$24                    ; C758
    BEQ LC782                   ; C75A
    DEC $062A                   ; C75C
    DEC $062A                   ; C75F
    LDA $062A                   ; C762
    STA $04                     ; C765
    LDA #$03                    ; C767
    STA $05                     ; C769
    LDA $062A                   ; C76B
    STA $02                     ; C76E
    LDA #$03                    ; C770
    STA $03                     ; C772
    LDA #$02                    ; C774
    STA $06                     ; C776
    LDA #$02                    ; C778
    STA $07                     ; C77A
    JSR QueueScreenBlock        ; C77C
    JMP LC787                   ; C77F
LC782:
    LDA #$01                    ; C782
    STA $062B                   ; C784
LC787:
    RTS                         ; C787
DrawPauseSprite:
; while paused ($0623), sprite $28 at X $80, Y $64 in the second half of each second ($061F >= $1E)
    LDA $0623                   ; C788
    BEQ LC79D                   ; C78B
    LDA $061F                   ; C78D
    CMP #$1E                    ; C790
    BCC LC79D                   ; C792
    LDA #$28                    ; C794
    LDX #$80                    ; C796
    LDY #$64                    ; C798
    JSR DrawSpriteAt            ; C79A
LC79D:
    RTS                         ; C79D
LC79E:
    .byte $00,$C0,$80,$40,$00
LC7A3:
    .byte $03,$03,$04,$05,$06
LC7A8:
    .byte $70,$70,$70,$70,$70
LC7AD:
    .byte $04,$04,$04,$04,$04
LC7B2:
    .byte $04,$05,$05,$06,$06
LC7B7:
    .incbin "baserom.bin", $3EC7B7, $1849   ; 0% read by CPU
