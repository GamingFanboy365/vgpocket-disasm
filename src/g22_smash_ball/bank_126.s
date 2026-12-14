; Smash Ball -- bank $126, file $24C000-$24DFFF, CPU $C000-$DFFF
; code 7007 bytes, CPU data 411, graphics 0, untouched 2744
.segment "BANK_126"

    .byte $06
LC001:
    .addr LC005                 ; C001
    .addr LC091                 ; C003
LC005:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LC011                 ; C00F
LC011:
    .byte $0E,$00,$21,$00,$2A,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$10,$00,$10,$00,$10,$00,$10,$00
    .byte $12,$00,$02,$00,$3D,$00,$15,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $10,$00,$10,$00,$10,$00,$20,$00,$10,$00,$10,$00,$10,$00,$10,$00
    .byte $1A,$00,$16,$00,$28,$00,$2B,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $10,$00,$10,$00,$10,$00,$20,$00,$10,$00,$10,$00,$10,$00,$10,$00
    .byte $27,$00,$0E,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00
LC091:
    .byte $00,$02,$10,$0F,$04,$06,$00,$00,$02,$00
    .addr LC09D                 ; C09B
LC09D:
    .byte $0E,$00,$1A,$00,$18,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $38,$00,$0E,$00,$12,$00,$22,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $27,$00,$16,$00,$35,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00
LC101:
    .byte $0E
LC102:
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
RunGame:
; called once from the main loop and never returns: InitGame, ShowBracket, PlayMatch, repeated by result $0678
    JSR InitGame                ; C11D
LC120:
    JSR ShowBracket             ; C120
LC123:
    JSR PlayMatch               ; C123
    LDA $0678                   ; C126
    CMP #$01                    ; C129
    BEQ LC120                   ; C12B
    LDA $0678                   ; C12D
    CMP #$02                    ; C130
    BEQ LC123                   ; C132
    JMP RunGame                 ; C134
    .byte $60
InitGame:
; clears the score $0618-$061A, round $061C = 1, ResetMatchState, 8x16 sprites, InitBracket
    LDA #$00                    ; C138
    STA $0618                   ; C13A
    STA $0619                   ; C13D
    STA $061A                   ; C140
    LDA #$01                    ; C143
    STA $061C                   ; C145
    JSR ResetMatchState         ; C148
    JSR SetSprites8x16          ; C14B
    JSR InitBracket             ; C14E
    RTS                         ; C151
ShowBracket:
; loads stage 1, draws the bracket, flashes it with DrawBracket every 8 frames for 4 x 32 frames
    LDA #$00                    ; C152
    STA $5D                     ; C154
    STA $5E                     ; C156
    LDA #$01                    ; C158
    JSR LoadStageNumber         ; C15A
    JSR ResetMatchState         ; C15D
    LDA #$00                    ; C160
    STA $0642                   ; C162
    STA $0624                   ; C165
    STA $063E                   ; C168
    STA $0622                   ; C16B
    STA Addr8000Bank            ; C16E
    JSR MapRom8000              ; C170
    LDA #$05                    ; C173
    STA Addr8000Bank            ; C175
    JSR MapRom8000              ; C177
    LDA #$00                    ; C17A
    STA $00                     ; C17C
    LDA #$00                    ; C17E
    STA $01                     ; C180
    LDA #$0C                    ; C182
    STA $B7                     ; C184
    JSR SetSpriteChrBanks       ; C186
    LDA #$7C                    ; C189
    STA $04                     ; C18B
    LDA #$9B                    ; C18D
    STA $05                     ; C18F
    JSR LoadPaletteBlocks       ; C191
    LDA #$04                    ; C194
    STA $0608                   ; C196
    LDA #$03                    ; C199
    STA $05                     ; C19B
    LDA #$00                    ; C19D
    STA $04                     ; C19F
    STA $02                     ; C1A1
    STA $03                     ; C1A3
    LDA #$14                    ; C1A5
    STA $06                     ; C1A7
    LDA #$03                    ; C1A9
    STA $07                     ; C1AB
    JSR QueueScreenBlock        ; C1AD
    JSR EndFrame                ; C1B0
    JSR FindOpponentInBracket   ; C1B3
    JSR ScreenOn                ; C1B6
    LDA #$FE                    ; C1B9
    STA $05CD                   ; C1BB
LC1BE:
    JSR JmpClrACTFun            ; C1BE
    JSR JmpReadPadsTwice        ; C1C1
    JSR IncGameFrameCount       ; C1C4
    LDA $0600                   ; C1C7
    AND #$1F                    ; C1CA
    BNE LC1D2                   ; C1CC
    CLC                         ; C1CE
    DEC $0608                   ; C1CF
LC1D2:
    LDA $0608                   ; C1D2
    BEQ LC1E7                   ; C1D5
    LDA $0600                   ; C1D7
    AND #$07                    ; C1DA
    BNE LC1E1                   ; C1DC
    JSR DrawBracket             ; C1DE
LC1E1:
    JSR EndFrame                ; C1E1
    JMP LC1BE                   ; C1E4
LC1E7:
    JSR JmpClrACTFun            ; C1E7
    JSR ScreenOff               ; C1EA
    RTS                         ; C1ED
PlayMatch:
; loads stage 0, InitBalls, DrawTimer, DrawScore; per frame runs the match routines and reads the pad (Left/Right move $0630, A = StartPlayerAction, Start = PauseGame) until $0678 is set
    LDA #$00                    ; C1EE
    JSR LoadStageNumber         ; C1F0
    LDA #$05                    ; C1F3
    STA Addr8000Bank            ; C1F5
    JSR MapRom8000              ; C1F7
    LDA #$05                    ; C1FA
    STA Addr8000Bank            ; C1FC
    JSR MapRom8000              ; C1FE
    LDA #$00                    ; C201
    STA $00                     ; C203
    LDA #$00                    ; C205
    STA $01                     ; C207
    LDA #$0C                    ; C209
    STA $B7                     ; C20B
    JSR SetSpriteChrBanks       ; C20D
    LDA #$7C                    ; C210
    STA $04                     ; C212
    LDA #$9B                    ; C214
    STA $05                     ; C216
    JSR LoadPaletteBlocks       ; C218
    JSR ResetMatchState         ; C21B
    JSR CopyTopBandForEvenRound ; C21E
    JSR InitBalls               ; C221
    JSR DrawTimer               ; C224
    JSR DrawScore               ; C227
    JSR DrawSetScoreboard       ; C22A
    LDA #$78                    ; C22D
    STA $065A                   ; C22F
    JSR ScreenOn                ; C232
    LDA $061C                   ; C235
    SEC                         ; C238
    SBC #$01                    ; C239
    STA $05CD                   ; C23B
LC23E:
    JSR JmpClrACTFun            ; C23E
    JSR JmpReadPadsTwice        ; C241
    JSR IncGameFrameCount       ; C244
    JSR DrawPlayer              ; C247
    JSR DrawOpponent            ; C24A
    JSR DrawRollingBalls        ; C24D
    JSR UpdateOpponentAI        ; C250
    JSR UpdateOpponentMove      ; C253
    JSR CheckBallCollisions     ; C256
    JSR MoveRollingBalls        ; C259
    JSR UpdateActionTimers      ; C25C
    JSR UpdateMatchClock        ; C25F
    JSR CheckAllBallsOneSide    ; C262
    JSR CheckSetEnd             ; C265
    LDA $0678                   ; C268
    BEQ LC26E                   ; C26B
    RTS                         ; C26D
LC26E:
    LDA #$00                    ; C26E
    STA $065C                   ; C270
    LDA $0634                   ; C273
    BEQ LC27B                   ; C276
    JMP LC31F                   ; C278
LC27B:
    LDA PadHeld                 ; C27B
    AND #$02                    ; C27D
    BEQ LC2C9                   ; C27F
    LDA #$01                    ; C281
    STA $065C                   ; C283
    LDA $0636                   ; C286
    CMP #$04                    ; C289
    BNE LC2B1                   ; C28B
    LDA #$06                    ; C28D
    STA $0636                   ; C28F
    LDA $0630                   ; C292
    CLC                         ; C295
    ADC #$07                    ; C296
    CMP #$EB                    ; C298
    BCS LC2A5                   ; C29A
    LDX $0646                   ; C29C
    STA $0720,X                 ; C29F
    JMP LC2B6                   ; C2A2
LC2A5:
    LDA $0630                   ; C2A5
    LDX $0646                   ; C2A8
    STA $0720,X                 ; C2AB
    JMP LC2B6                   ; C2AE
LC2B1:
    LDA #$05                    ; C2B1
    STA $0636                   ; C2B3
LC2B6:
    LDA $0630                   ; C2B6
    CMP #$16                    ; C2B9
    BCC LC2C9                   ; C2BB
    LDA $0630                   ; C2BD
    SEC                         ; C2C0
    SBC #$02                    ; C2C1
    STA $0630                   ; C2C3
    JMP LC30A                   ; C2C6
LC2C9:
    LDA PadHeld                 ; C2C9
    AND #$01                    ; C2CB
    BEQ LC30A                   ; C2CD
    LDA #$02                    ; C2CF
    STA $065C                   ; C2D1
    LDA $0636                   ; C2D4
    CMP #$04                    ; C2D7
    BNE LC2F5                   ; C2D9
    LDA #$06                    ; C2DB
    STA $0636                   ; C2DD
    LDA $0630                   ; C2E0
    CLC                         ; C2E3
    ADC #$07                    ; C2E4
    CMP #$F2                    ; C2E6
    BCC LC2EC                   ; C2E8
    LDA #$F2                    ; C2EA
LC2EC:
    LDX $0646                   ; C2EC
    STA $0720,X                 ; C2EF
    JMP LC2FA                   ; C2F2
LC2F5:
    LDA #$05                    ; C2F5
    STA $0636                   ; C2F7
LC2FA:
    LDA $0630                   ; C2FA
    CMP #$E8                    ; C2FD
    BCS LC30A                   ; C2FF
    LDA $0630                   ; C301
    CLC                         ; C304
    ADC #$02                    ; C305
    STA $0630                   ; C307
LC30A:
    LDA PadPressed              ; C30A
    AND #$80                    ; C30C
    BEQ LC313                   ; C30E
    JSR StartPlayerAction       ; C310
LC313:
    LDA PadPressed              ; C313
    AND #$40                    ; C315
    BEQ LC319                   ; C317
LC319:
    LDA PadPressed              ; C319
    AND #$20                    ; C31B
    BEQ LC31F                   ; C31D
LC31F:
    LDA PadPressed              ; C31F
    AND #$10                    ; C321
    BEQ LC328                   ; C323
    JSR PauseGame               ; C325
LC328:
    JSR EndFrame                ; C328
    JMP LC23E                   ; C32B
PauseGame:
; draws two pause sprites (table $DC7A) until Start is pressed again
    LDA #$FE                    ; C32E
    STA $05CD                   ; C330
LC333:
    JSR EndFrame                ; C333
    JSR JmpClrACTFun            ; C336
    JSR JmpReadPadsTwice        ; C339
    LDX #$00                    ; C33C
    LDA LDC7A,X                 ; C33E
    LDX #$82                    ; C341
    LDY #$64                    ; C343
    JSR DrawSpriteAt            ; C345
    LDX #$01                    ; C348
    LDA LDC7A,X                 ; C34A
    LDX #$82                    ; C34D
    LDY #$78                    ; C34F
    JSR DrawSpriteAt            ; C351
    LDA PadPressed              ; C354
    AND #$10                    ; C356
    BEQ LC333                   ; C358
    LDA $061C                   ; C35A
    SEC                         ; C35D
    SBC #$01                    ; C35E
    STA $05CD                   ; C360
    RTS                         ; C363
ShowSetResult:
; reached by JMP from CheckSetEnd: opens the message box with WipeScreenBlocks, picks the message from $066E/$063E, waits, sets $0678
    LDA #$FE                    ; C364
    STA $05CD                   ; C366
    LDA #$40                    ; C369
    STA $04                     ; C36B
    LDA #$05                    ; C36D
    STA $05                     ; C36F
    LDA #$87                    ; C371
    STA $02                     ; C373
    LDA #$01                    ; C375
    STA $03                     ; C377
    LDA #$02                    ; C379
    STA $06                     ; C37B
    LDA #$06                    ; C37D
    STA $07                     ; C37F
    JSR WipeScreenBlocks        ; C381
    LDA #$20                    ; C384
    STA $0620                   ; C386
    LDA #$00                    ; C389
    STA $0632                   ; C38B
    LDA $0662                   ; C38E
    BEQ LC3B5                   ; C391
    LDA $0620                   ; C393
    CLC                         ; C396
    ADC #$20                    ; C397
    STA $0620                   ; C399
    LDA #$00                    ; C39C
    STA $04                     ; C39E
    LDA #$07                    ; C3A0
    STA $05                     ; C3A2
    LDA #$A7                    ; C3A4
    STA $02                     ; C3A6
    LDA #$01                    ; C3A8
    STA $03                     ; C3AA
    LDA #$02                    ; C3AC
    STA $06                     ; C3AE
    STA $07                     ; C3B0
    JSR WipeScreenBlocks        ; C3B2
LC3B5:
    LDA #$00                    ; C3B5
    STA $0670                   ; C3B7
    LDA $066E                   ; C3BA
    BNE LC3CC                   ; C3BD
    LDA #$07                    ; C3BF
    STA $0633                   ; C3C1
    LDA #$40                    ; C3C4
    STA $0632                   ; C3C6
    JMP LC43E                   ; C3C9
LC3CC:
    LDA #$06                    ; C3CC
    STA $0633                   ; C3CE
    LDA $063E                   ; C3D1
    CMP #$00                    ; C3D4
    BNE LC3E8                   ; C3D6
    LDA $066E                   ; C3D8
    SEC                         ; C3DB
    SBC #$01                    ; C3DC
    BEQ LC3E5                   ; C3DE
    LDA #$40                    ; C3E0
    STA $0632                   ; C3E2
LC3E5:
    JMP LC43E                   ; C3E5
LC3E8:
    CMP #$01                    ; C3E8
    BNE LC401                   ; C3EA
    LDA $066E                   ; C3EC
    SEC                         ; C3EF
    SBC #$01                    ; C3F0
    BEQ LC3FE                   ; C3F2
    LDA #$C0                    ; C3F4
    STA $0632                   ; C3F6
    LDA #$02                    ; C3F9
    STA $0670                   ; C3FB
LC3FE:
    JMP LC43E                   ; C3FE
LC401:
    CMP #$02                    ; C401
    BNE LC422                   ; C403
; data region $24C405-$24C421 (code): bank 126 $C405-$C422: reached from the not-taken side of BNE $C403
    .byte $AD,$6E,$06,$38,$E9,$01,$F0,$08,$A9,$40,$8D,$32,$06,$4C,$3E,$C4
    .byte $A9,$80,$8D,$32,$06,$A9,$01,$8D,$70,$06,$4C,$3E,$C4
LC422:
    LDA #$01                    ; C422
    STA $0670                   ; C424
    LDA #$80                    ; C427
    STA $0632                   ; C429
    LDA $066E                   ; C42C
    SEC                         ; C42F
    SBC #$01                    ; C430
    BEQ LC43E                   ; C432
    LDA #$02                    ; C434
    STA $0670                   ; C436
    LDA #$C0                    ; C439
    STA $0632                   ; C43B
LC43E:
    LDA $066E                   ; C43E
    BEQ LC44B                   ; C441
    EOR #$03                    ; C443
    ORA $063E                   ; C445
    STA $063E                   ; C448
LC44B:
    LDA $0632                   ; C44B
    STA $04                     ; C44E
    LDA $0633                   ; C450
    STA $05                     ; C453
    LDA #$A7                    ; C455
    CLC                         ; C457
    ADC $0620                   ; C458
    STA $02                     ; C45B
    LDA #$01                    ; C45D
    STA $03                     ; C45F
    LDA #$02                    ; C461
    STA $06                     ; C463
    STA $07                     ; C465
    JSR WipeScreenBlocks        ; C467
    LDA #$F0                    ; C46A
    STA $0660                   ; C46C
LC46F:
    JSR EndFrame                ; C46F
    JSR JmpClrACTFun            ; C472
    JSR JmpReadPadsTwice        ; C475
    JSR IncGameFrameCount       ; C478
    CLC                         ; C47B
    DEC $0660                   ; C47C
    LDA $066E                   ; C47F
    ASL A                       ; C482
    STA $060C                   ; C483
    LDA $0600                   ; C486
    AND #$08                    ; C489
    LSR A                       ; C48B
    LSR A                       ; C48C
    LSR A                       ; C48D
    CLC                         ; C48E
    ADC $060C                   ; C48F
    TAX                         ; C492
    LDA LDC95,X                 ; C493
    LDX $0630                   ; C496
    LDY #$C3                    ; C499
    JSR DrawSpriteAt            ; C49B
    LDA $066E                   ; C49E
    CMP #$02                    ; C4A1
    BNE LC4AA                   ; C4A3
    LDA #$15                    ; C4A5
    JMP LC4B0                   ; C4A7
LC4AA:
    CMP #$01                    ; C4AA
    BNE LC4B0                   ; C4AC
    LDA #$16                    ; C4AE
LC4B0:
    LDA $066E                   ; C4B0
    ASL A                       ; C4B3
    ASL A                       ; C4B4
    ASL A                       ; C4B5
    STA $060C                   ; C4B6
    LDA $0600                   ; C4B9
    AND #$08                    ; C4BC
    LSR A                       ; C4BE
    CLC                         ; C4BF
    ADC $060C                   ; C4C0
    CLC                         ; C4C3
    ADC $0642                   ; C4C4
    SEC                         ; C4C7
    SBC #$01                    ; C4C8
    TAX                         ; C4CA
    LDA LDCC3,X                 ; C4CB
    STA $0632                   ; C4CE
    LDA $0626                   ; C4D1
    LSR A                       ; C4D4
    CLC                         ; C4D5
    ADC #$40                    ; C4D6
    TAX                         ; C4D8
    LDY #$38                    ; C4D9
    LDA $0632                   ; C4DB
    JSR DrawSpriteAt            ; C4DE
    LDA $0660                   ; C4E1
    BEQ LC4E9                   ; C4E4
    JMP LC46F                   ; C4E6
LC4E9:
    LDA $0670                   ; C4E9
    CMP #$02                    ; C4EC
    BNE LC507                   ; C4EE
    LDA PadPressed              ; C4F0
    AND #$90                    ; C4F2
    BNE LC4FE                   ; C4F4
    LDA #$01                    ; C4F6
    STA $0660                   ; C4F8
    JMP LC46F                   ; C4FB
LC4FE:
    JSR ScreenOff               ; C4FE
    LDA #$03                    ; C501
    STA $0678                   ; C503
    RTS                         ; C506
LC507:
    LDA $0670                   ; C507
    BNE LC51F                   ; C50A
    LDA $066E                   ; C50C
    CMP #$01                    ; C50F
    BNE LC516                   ; C511
    JSR AwardEndOfSetBonus      ; C513
LC516:
    JSR ScreenOff               ; C516
    LDA #$02                    ; C519
    STA $0678                   ; C51B
    RTS                         ; C51E
LC51F:
    LDA $061C                   ; C51F
    CMP #$04                    ; C522
    BCC LC551                   ; C524
    LDX #$02                    ; C526
    LDA LDC7A,X                 ; C528
    LDX #$80                    ; C52B
    LDY #$4D                    ; C52D
    JSR DrawSpriteAt            ; C52F
    LDA PadPressed              ; C532
    AND #$90                    ; C534
    BNE LC540                   ; C536
    LDA #$01                    ; C538
    STA $0660                   ; C53A
    JMP LC46F                   ; C53D
LC540:
    JSR AwardEndOfSetBonus      ; C540
    LDA #$B4                    ; C543
    JSR WaitFrames              ; C545
    JSR ScreenOff               ; C548
    LDA #$03                    ; C54B
    STA $0678                   ; C54D
    RTS                         ; C550
LC551:
    JSR AwardEndOfSetBonus      ; C551
    JSR ScreenOff               ; C554
    LDA $061C                   ; C557
    ASL A                       ; C55A
    TAY                         ; C55B
    LDA LDCEF,Y                 ; C55C
    STA $B9                     ; C55F
    LDA LDCEF+1,Y               ; C561
    STA $BA                     ; C564
    LDA #$FF                    ; C566
    STA $0652                   ; C568
LC56B:
    CLC                         ; C56B
    INC $0652                   ; C56C
    LDY $0652                   ; C56F
    LDA ($B9),Y                 ; C572
    STA $0710,Y                 ; C574
    LDA $0652                   ; C577
    CMP #$0F                    ; C57A
    BCS LC581                   ; C57C
    JMP LC56B                   ; C57E
LC581:
    CLC                         ; C581
    INC $061C                   ; C582
    LDA #$01                    ; C585
    STA $0678                   ; C587
    RTS                         ; C58A
    .byte $60,$60
CopyTopBandForEvenRound:
; when the round $061C is even: 15 frames, each QueueScreenBlock of a 2 x 6 tile piece from stage-screen offset $0400 + 2i to offset 2i
    LDA $061C                   ; C58D
    AND #$01                    ; C590
    BEQ LC597                   ; C592
    JMP LC5CA                   ; C594
LC597:
    LDA #$FE                    ; C597
    STA $0644                   ; C599
LC59C:
    CLC                         ; C59C
    INC $0644                   ; C59D
    INC $0644                   ; C5A0
    LDA $0644                   ; C5A3
    STA $04                     ; C5A6
    STA $02                     ; C5A8
    LDA #$04                    ; C5AA
    STA $05                     ; C5AC
    LDA #$00                    ; C5AE
    STA $03                     ; C5B0
    LDA #$02                    ; C5B2
    STA $06                     ; C5B4
    LDA #$06                    ; C5B6
    STA $07                     ; C5B8
    JSR QueueScreenBlock        ; C5BA
    JSR EndFrame                ; C5BD
    LDA $0644                   ; C5C0
    CMP #$1E                    ; C5C3
    BCS LC5CA                   ; C5C5
    JMP LC59C                   ; C5C7
LC5CA:
    RTS                         ; C5CA
AwardEndOfSetBonus:
; counts the clock $0638 down adding 50 per second (AddScore), then counts $0674 down adding 500 each
    LDA $0638                   ; C5CB
    BNE LC5D3                   ; C5CE
    JMP LC5EE                   ; C5D0
LC5D3:
    JSR EndFrame                ; C5D3
    CLC                         ; C5D6
    DEC $0638                   ; C5D7
    LDA #$32                    ; C5DA
    LDX #$00                    ; C5DC
    JSR AddScore                ; C5DE
    LDA #$14                    ; C5E1
    STA $05CD                   ; C5E3
    JSR DrawTimer               ; C5E6
    LDA $0638                   ; C5E9
    BNE LC5D3                   ; C5EC
LC5EE:
    LDA #$C7                    ; C5EE
    STA $0620                   ; C5F0
    LDA $0662                   ; C5F3
    BEQ LC602                   ; C5F6
    LDA #$E7                    ; C5F8
    STA $0620                   ; C5FA
    LDA #$0A                    ; C5FD
    STA $0674                   ; C5FF
LC602:
    LDA #$80                    ; C602
    STA $04                     ; C604
    LDA #$07                    ; C606
    STA $05                     ; C608
    LDA $0620                   ; C60A
    STA $02                     ; C60D
    LDA #$01                    ; C60F
    STA $03                     ; C611
    LDA #$02                    ; C613
    STA $06                     ; C615
    STA $07                     ; C617
    JSR WipeScreenBlocks        ; C619
    LDA $0674                   ; C61C
    JSR DrawBonusCount          ; C61F
    LDA #$64                    ; C622
    JSR WaitFrames              ; C624
LC627:
    JSR EndFrame                ; C627
    CLC                         ; C62A
    DEC $0674                   ; C62B
    LDA #$F4                    ; C62E
    LDX #$01                    ; C630
    JSR AddScore                ; C632
    LDA #$14                    ; C635
    STA $05CD                   ; C637
    LDA $0674                   ; C63A
    JSR DrawBonusCount          ; C63D
    LDA $0674                   ; C640
    BNE LC627                   ; C643
    LDA #$64                    ; C645
    JSR WaitFrames              ; C647
    RTS                         ; C64A
DrawBonusCount:
; two digits of A (tiles from $DC66) queued at screen offset $0100 + $0620 + 7/8
    STA $0602                   ; C64B
    TAX                         ; C64E
    LDA LDC66,X                 ; C64F
    STA $04                     ; C652
    LDA #$05                    ; C654
    STA $05                     ; C656
    LDA $0620                   ; C658
    CLC                         ; C65B
    ADC #$08                    ; C65C
    STA $02                     ; C65E
    LDA #$01                    ; C660
    STA $03                     ; C662
    LDA #$01                    ; C664
    STA $06                     ; C666
    LDA #$02                    ; C668
    STA $07                     ; C66A
    JSR QueueScreenBlock        ; C66C
    LDX #$01                    ; C66F
    LDA $0602                   ; C671
    CMP #$0A                    ; C674
    BCS LC67A                   ; C676
    LDX #$0B                    ; C678
LC67A:
    LDA LDC66,X                 ; C67A
    STA $04                     ; C67D
    LDA #$05                    ; C67F
    STA $05                     ; C681
    LDA $0620                   ; C683
    CLC                         ; C686
    ADC #$07                    ; C687
    STA $02                     ; C689
    LDA #$01                    ; C68B
    STA $03                     ; C68D
    LDA #$01                    ; C68F
    STA $06                     ; C691
    LDA #$02                    ; C693
    STA $07                     ; C695
    JSR QueueScreenBlock        ; C697
    RTS                         ; C69A
WaitFrames:
; runs EndFrame A times (counter $0608)
    STA $0602                   ; C69B
    LDA #$00                    ; C69E
    STA $0608                   ; C6A0
    CLC                         ; C6A3
LC6A4:
    JSR EndFrame                ; C6A4
    INC $0608                   ; C6A7
    LDA $0608                   ; C6AA
    CMP $0602                   ; C6AD
    BCC LC6A4                   ; C6B0
    RTS                         ; C6B2
WipeScreenBlocks:
; nine steps, one frame each: QueueScreenBlock of $06 x $07 tiles from offset $04+2i to $02+2i
    LDA $04                     ; C6B3
    STA $B9                     ; C6B5
    LDA $02                     ; C6B7
    STA $BA                     ; C6B9
    LDA $05                     ; C6BB
    STA $BD                     ; C6BD
    LDA $03                     ; C6BF
    STA $BE                     ; C6C1
    LDA $06                     ; C6C3
    STA $BB                     ; C6C5
    LDA $07                     ; C6C7
    STA $BC                     ; C6C9
    LDA #$FF                    ; C6CB
    STA $0644                   ; C6CD
LC6D0:
    CLC                         ; C6D0
    INC $0644                   ; C6D1
    LDA $0644                   ; C6D4
    ASL A                       ; C6D7
    CLC                         ; C6D8
    ADC $B9                     ; C6D9
    STA $04                     ; C6DB
    LDA $BD                     ; C6DD
    STA $05                     ; C6DF
    LDA $0644                   ; C6E1
    ASL A                       ; C6E4
    CLC                         ; C6E5
    ADC $BA                     ; C6E6
    STA $02                     ; C6E8
    LDA $BE                     ; C6EA
    STA $03                     ; C6EC
    LDA $BB                     ; C6EE
    STA $06                     ; C6F0
    LDA $BC                     ; C6F2
    STA $07                     ; C6F4
    JSR QueueScreenBlock        ; C6F6
    JSR EndFrame                ; C6F9
    LDA $0644                   ; C6FC
    CMP #$08                    ; C6FF
    BCS LC706                   ; C701
    JMP LC6D0                   ; C703
LC706:
    RTS                         ; C706
CheckSetEnd:
; 180 frames after $0660 is set: counts far-edge balls ($0752 = 2) to decide $066E, then jumps to ShowSetResult
    LDA $0660                   ; C707
    BNE LC713                   ; C70A
    LDA $0600                   ; C70C
    STA $0672                   ; C70F
    RTS                         ; C712
LC713:
    LDA $0672                   ; C713
    ADC #$B4                    ; C716
    CMP $0600                   ; C718
    BNE LC76E                   ; C71B
    LDA $0662                   ; C71D
    BNE LC76B                   ; C720
    LDA #$FF                    ; C722
    STA $0644                   ; C724
    LDA #$00                    ; C727
    STA $0674                   ; C729
LC72C:
    CLC                         ; C72C
    INC $0644                   ; C72D
    LDX $0644                   ; C730
    LDA $0752,X                 ; C733
    CMP #$02                    ; C736
    BNE LC73E                   ; C738
    CLC                         ; C73A
    INC $0674                   ; C73B
LC73E:
    LDA $0644                   ; C73E
    CMP #$09                    ; C741
    BCS LC748                   ; C743
    JMP LC72C                   ; C745
LC748:
    LDA $0674                   ; C748
    CMP #$05                    ; C74B
    BEQ LC766                   ; C74D
    LDA $0674                   ; C74F
    CMP #$05                    ; C752
    BCC LC75E                   ; C754
    LDA #$01                    ; C756
    STA $066E                   ; C758
    JMP ShowSetResult           ; C75B
LC75E:
    LDA #$02                    ; C75E
    STA $066E                   ; C760
    JMP ShowSetResult           ; C763
LC766:
    LDA #$00                    ; C766
    STA $066E                   ; C768
LC76B:
    JMP ShowSetResult           ; C76B
LC76E:
    RTS                         ; C76E
CheckAllBallsOneSide:
; if all ten balls have the same place $0752 (1 or 2) sets $066E, $0662 and $0660
    LDX #$00                    ; C76F
    LDA $0752,X                 ; C771
    STA $0602                   ; C774
    BNE LC77C                   ; C777
    JMP LC7B5                   ; C779
LC77C:
    LDA #$00                    ; C77C
    STA $0644                   ; C77E
LC781:
    CLC                         ; C781
    INC $0644                   ; C782
    LDX $0644                   ; C785
    LDA $0752,X                 ; C788
    CMP $0602                   ; C78B
    BNE LC7B5                   ; C78E
    LDA $0644                   ; C790
    CMP #$09                    ; C793
    BCS LC79A                   ; C795
    JMP LC781                   ; C797
LC79A:
    LDA $0602                   ; C79A
    SEC                         ; C79D
    SBC #$01                    ; C79E
    EOR #$01                    ; C7A0
    CLC                         ; C7A2
    ADC #$01                    ; C7A3
    STA $066E                   ; C7A5
    LDA #$01                    ; C7A8
    STA $0662                   ; C7AA
    STA $0660                   ; C7AD
    LDA #$00                    ; C7B0
    STA $0658                   ; C7B2
LC7B5:
    RTS                         ; C7B5
UpdateMatchClock:
; start delay $065A (120 frames), then every 60 frames ($0658) decrements the clock $0638 and DrawTimer
    LDA $0660                   ; C7B6
    BNE LC7FA                   ; C7B9
    LDA $065A                   ; C7BB
    BEQ LC7D6                   ; C7BE
    CLC                         ; C7C0
    DEC $065A                   ; C7C1
    LDA $065A                   ; C7C4
    BNE LC7D3                   ; C7C7
    LDA #$3C                    ; C7C9
    STA $0658                   ; C7CB
    LDA #$10                    ; C7CE
    STA $05CD                   ; C7D0
LC7D3:
    JMP LC7FA                   ; C7D3
LC7D6:
    CLC                         ; C7D6
    DEC $0658                   ; C7D7
    LDA $0658                   ; C7DA
    BNE LC7FA                   ; C7DD
    CLC                         ; C7DF
    DEC $0638                   ; C7E0
    LDA #$3C                    ; C7E3
    STA $0658                   ; C7E5
    JSR DrawTimer               ; C7E8
    LDA $0638                   ; C7EB
    BNE LC7FA                   ; C7EE
    LDA #$01                    ; C7F0
    STA $0660                   ; C7F2
    LDA #$00                    ; C7F5
    STA $0658                   ; C7F7
LC7FA:
    RTS                         ; C7FA
CheckBallCollisions:
; lists the rolling balls ($0752 = 0) in $075C; for each pair dx*dx + dy*dy < $C5 pushes them apart (X speed 3, left one gets flags bit 0 = moving left, right one moving right), sound $13
    LDA #$00                    ; C7FB
    STA $0766                   ; C7FD
    LDA #$FF                    ; C800
    STA $0644                   ; C802
LC805:
    CLC                         ; C805
    INC $0644                   ; C806
    LDX $0644                   ; C809
    LDA $0752,X                 ; C80C
    BNE LC81E                   ; C80F
    LDX $0766                   ; C811
    LDA $0644                   ; C814
    STA $075C,X                 ; C817
    CLC                         ; C81A
    INC $0766                   ; C81B
LC81E:
    LDA $0644                   ; C81E
    CMP #$09                    ; C821
    BCS LC828                   ; C823
    JMP LC805                   ; C825
LC828:
    LDA $0766                   ; C828
    CMP #$02                    ; C82B
    BCS LC832                   ; C82D
    JMP LC9AB                   ; C82F
LC832:
    LDA #$FF                    ; C832
    STA $0644                   ; C834
LC837:
    CLC                         ; C837
    INC $0644                   ; C838
    LDX $0644                   ; C83B
    LDA $075C,X                 ; C83E
    STA $063A                   ; C841
    LDA $0644                   ; C844
    STA $0652                   ; C847
    LDA #$00                    ; C84A
LC84C:
    CLC                         ; C84C
    INC $0652                   ; C84D
    LDX $063A                   ; C850
    LDA $072A,X                 ; C853
    TAY                         ; C856
    LDX $0652                   ; C857
    LDA $075C,X                 ; C85A
    TAX                         ; C85D
    LDA $072A,X                 ; C85E
    JSR AbsDifference           ; C861
    STA $060C                   ; C864
    STA $0632                   ; C867
    LDX $063A                   ; C86A
    LDA $0720,X                 ; C86D
    TAY                         ; C870
    LDX $0652                   ; C871
    LDA $075C,X                 ; C874
    TAX                         ; C877
    LDA $0720,X                 ; C878
    JSR AbsDifference           ; C87B
    STA $060E                   ; C87E
    STA $0608                   ; C881
    LDA #$00                    ; C884
    STA $0614                   ; C886
    LDY #$08                    ; C889
LC88B:
    LSR $060C                   ; C88B
    BCC LC894                   ; C88E
    CLC                         ; C890
    ADC $0632                   ; C891
LC894:
    ROR A                       ; C894
    ROR $0614                   ; C895
    DEY                         ; C898
    BNE LC88B                   ; C899
    STA $0615                   ; C89B
    LDA $0614                   ; C89E
    STA $060A                   ; C8A1
    LDA $0615                   ; C8A4
    STA $060B                   ; C8A7
    LDA #$00                    ; C8AA
    STA $0614                   ; C8AC
    LDY #$08                    ; C8AF
LC8B1:
    LSR $060E                   ; C8B1
    BCC LC8BA                   ; C8B4
    CLC                         ; C8B6
    ADC $0608                   ; C8B7
LC8BA:
    ROR A                       ; C8BA
    ROR $0614                   ; C8BB
    DEY                         ; C8BE
    BNE LC8B1                   ; C8BF
    STA $0615                   ; C8C1
    LDA $0614                   ; C8C4
    CLC                         ; C8C7
    ADC $060A                   ; C8C8
    STA $0602                   ; C8CB
    LDA $0615                   ; C8CE
    ADC $060B                   ; C8D1
    STA $0603                   ; C8D4
    LDA $0603                   ; C8D7
    BNE LC8DF                   ; C8DA
    JMP LC8E2                   ; C8DC
LC8DF:
    JMP LC989                   ; C8DF
LC8E2:
    LDA $0602                   ; C8E2
    CMP #$C5                    ; C8E5
    BCS LC8EC                   ; C8E7
    JMP LC8EF                   ; C8E9
LC8EC:
    JMP LC989                   ; C8EC
LC8EF:
    LDA #$13                    ; C8EF
    STA $05CD                   ; C8F1
    LDX $0652                   ; C8F4
    LDA $075C,X                 ; C8F7
    TAX                         ; C8FA
    LDA $073E,X                 ; C8FB
    STA $0602                   ; C8FE
    LDX $063A                   ; C901
    LDA $073E,X                 ; C904
    CLC                         ; C907
    ADC $0602                   ; C908
    BEQ LC970                   ; C90B
    LDX $0652                   ; C90D
    LDA $075C,X                 ; C910
    TAX                         ; C913
    LDA $0720,X                 ; C914
    STA $0602                   ; C917
    LDX $063A                   ; C91A
    LDA $0720,X                 ; C91D
    CMP $0602                   ; C920
    BCS LC94C                   ; C923
    LDX $063A                   ; C925
    LDA #$03                    ; C928
    STA $0734,X                 ; C92A
    LDA $0748,X                 ; C92D
    ORA #$01                    ; C930
    STA $0748,X                 ; C932
    LDX $0652                   ; C935
    LDA $075C,X                 ; C938
    TAX                         ; C93B
    LDA #$03                    ; C93C
    STA $0734,X                 ; C93E
    LDA $0748,X                 ; C941
    AND #$FE                    ; C944
    STA $0748,X                 ; C946
    JMP LC970                   ; C949
LC94C:
    LDX $0652                   ; C94C
    LDA $075C,X                 ; C94F
    TAX                         ; C952
    LDA #$03                    ; C953
    STA $0734,X                 ; C955
    LDA $0748,X                 ; C958
    ORA #$01                    ; C95B
    STA $0748,X                 ; C95D
    LDX $063A                   ; C960
    LDA #$03                    ; C963
    STA $0734,X                 ; C965
    LDA $0748,X                 ; C968
    AND #$FE                    ; C96B
    STA $0748,X                 ; C96D
LC970:
    LDX $0652                   ; C970
    LDA $075C,X                 ; C973
    TAX                         ; C976
    LDA $0734,X                 ; C977
    STA $0602                   ; C97A
    LDX $063A                   ; C97D
    LDA $0734,X                 ; C980
    CLC                         ; C983
    ADC $0602                   ; C984
    BEQ LC989                   ; C987
LC989:
    LDA $0766                   ; C989
    SEC                         ; C98C
    SBC #$02                    ; C98D
    CMP $0652                   ; C98F
    BCC LC997                   ; C992
    JMP LC84C                   ; C994
LC997:
    LDA $0766                   ; C997
    SEC                         ; C99A
    SBC #$02                    ; C99B
    STA $0602                   ; C99D
    LDA $0644                   ; C9A0
    CMP $0602                   ; C9A3
    BCS LC9AB                   ; C9A6
    JMP LC837                   ; C9A8
LC9AB:
    RTS                         ; C9AB
FindFarBallNearOpponent:
; X of the far-edge ball ($0752 = 2) closest to the opponent $0626 (A = 0 if none)
    LDA #$FF                    ; C9AC
    STA $0644                   ; C9AE
    STA $0650                   ; C9B1
LC9B4:
    CLC                         ; C9B4
    INC $0644                   ; C9B5
    LDX $0644                   ; C9B8
    LDA $0752,X                 ; C9BB
    CMP #$02                    ; C9BE
    BNE LC9D9                   ; C9C0
    LDA $0720,X                 ; C9C2
    LDY $0626                   ; C9C5
    JSR AbsDifference           ; C9C8
    CMP $0650                   ; C9CB
    BCS LC9D9                   ; C9CE
    STA $0650                   ; C9D0
    LDA $0644                   ; C9D3
    STA $064E                   ; C9D6
LC9D9:
    LDA $0644                   ; C9D9
    CMP #$09                    ; C9DC
    BCS LC9E3                   ; C9DE
    JMP LC9B4                   ; C9E0
LC9E3:
    LDA $0650                   ; C9E3
    CMP #$FF                    ; C9E6
    BNE LC9ED                   ; C9E8
    LDA #$00                    ; C9EA
    RTS                         ; C9EC
LC9ED:
    LDX $064E                   ; C9ED
    LDA $0720,X                 ; C9F0
    RTS                         ; C9F3
CountFarEdgeBalls:
; A = number of balls with $0752 = 2
    LDA #$00                    ; C9F4
    STA $0604                   ; C9F6
    LDA #$FF                    ; C9F9
    STA $0644                   ; C9FB
LC9FE:
    CLC                         ; C9FE
    INC $0644                   ; C9FF
    LDX $0644                   ; CA02
    LDA $0752,X                 ; CA05
    CMP #$02                    ; CA08
    BNE LCA10                   ; CA0A
    CLC                         ; CA0C
    INC $0604                   ; CA0D
LCA10:
    LDA $0644                   ; CA10
    CMP #$09                    ; CA13
    BCS LCA1A                   ; CA15
    JMP LC9FE                   ; CA17
LCA1A:
    LDA $0604                   ; CA1A
    RTS                         ; CA1D
UpdateOpponentAI:
; when the opponent is idle chooses a target X $0666 and action $0664 from the rolling and far-edge balls
    LDA $062C                   ; CA1E
    BEQ LCA2A                   ; CA21
    CMP #$04                    ; CA23
    BEQ LCA2A                   ; CA25
    JMP UpdateOpponentAIBusy    ; CA27
LCA2A:
    LDA #$00                    ; CA2A
    STA $066C                   ; CA2C
    LDA $0624                   ; CA2F
    CMP #$01                    ; CA32
    BCS LCA39                   ; CA34
    JMP LCBAB                   ; CA36
LCA39:
    LDA #$FF                    ; CA39
    STA $0644                   ; CA3B
LCA3E:
    CLC                         ; CA3E
    INC $0644                   ; CA3F
    LDX $0644                   ; CA42
    LDA $0752,X                 ; CA45
    BNE LCA4D                   ; CA48
    JMP LCA50                   ; CA4A
LCA4D:
    JMP LCB2B                   ; CA4D
LCA50:
    LDA $0748,X                 ; CA50
    LSR A                       ; CA53
    BEQ LCA59                   ; CA54
    JMP LCA5C                   ; CA56
LCA59:
    JMP LCB2B                   ; CA59
LCA5C:
    LDA $072A,X                 ; CA5C
    SEC                         ; CA5F
    SBC #$3F                    ; CA60
    CMP #$28                    ; CA62
    BCS LCA69                   ; CA64
    JMP LCA6C                   ; CA66
LCA69:
    JMP LCB2B                   ; CA69
LCA6C:
    LDA $0734,X                 ; CA6C
    BNE LCA8D                   ; CA6F
    LDA $0720,X                 ; CA71
    LDY $0626                   ; CA74
    JSR AbsDifference           ; CA77
    CMP #$13                    ; CA7A
    BCS LCA81                   ; CA7C
    JMP LCA84                   ; CA7E
LCA81:
    JMP LCB2B                   ; CA81
LCA84:
    LDX $0644                   ; CA84
    LDA $0720,X                 ; CA87
    JMP LCB35                   ; CA8A
LCA8D:
    LDA $072A,X                 ; CA8D
    SEC                         ; CA90
    SBC #$3F                    ; CA91
    STA $060C                   ; CA93
    LDA #$01                    ; CA96
    STA $060E                   ; CA98
    LDA #$00                    ; CA9B
    STA $0614                   ; CA9D
    LDY #$08                    ; CAA0
LCAA2:
    LSR $060C                   ; CAA2
    BCC LCAAB                   ; CAA5
    CLC                         ; CAA7
    ADC $060E                   ; CAA8
LCAAB:
    ROR A                       ; CAAB
    ROR $0614                   ; CAAC
    DEY                         ; CAAF
    BNE LCAA2                   ; CAB0
    STA $0615                   ; CAB2
    LDA $0748,X                 ; CAB5
    AND #$01                    ; CAB8
    BEQ LCAF5                   ; CABA
    LDX $0644                   ; CABC
    LDA $0720,X                 ; CABF
    SEC                         ; CAC2
    SBC #$0C                    ; CAC3
    STA $0610                   ; CAC5
    CMP $0614                   ; CAC8
    BCS LCAEB                   ; CACB
    LDA $0614                   ; CACD
    SEC                         ; CAD0
    SBC $0610                   ; CAD1
    STA $060E                   ; CAD4
    LDA $0610                   ; CAD7
    SEC                         ; CADA
    SBC $060E                   ; CADB
    STA $060E                   ; CADE
    LDA $0720,X                 ; CAE1
    SEC                         ; CAE4
    SBC $060E                   ; CAE5
    JMP LCB35                   ; CAE8
LCAEB:
    LDA $0720,X                 ; CAEB
    SEC                         ; CAEE
    SBC $0614                   ; CAEF
    JMP LCB35                   ; CAF2
LCAF5:
    LDX $0644                   ; CAF5
    LDA #$F2                    ; CAF8
    SEC                         ; CAFA
    SBC $0720,X                 ; CAFB
    STA $0610                   ; CAFE
    CMP $0614                   ; CB01
    BCS LCB21                   ; CB04
    LDA $0614                   ; CB06
    SEC                         ; CB09
    SBC $0610                   ; CB0A
    STA $060E                   ; CB0D
    LDA $0610                   ; CB10
    SEC                         ; CB13
    SBC $060E                   ; CB14
    LDA $0720,X                 ; CB17
    CLC                         ; CB1A
    ADC $060E                   ; CB1B
    JMP LCB35                   ; CB1E
LCB21:
    LDA $0720,X                 ; CB21
    CLC                         ; CB24
    ADC $0614                   ; CB25
    JMP LCB35                   ; CB28
LCB2B:
    LDA $0644                   ; CB2B
    CMP #$09                    ; CB2E
    BCS LCBAB                   ; CB30
    JMP LCA3E                   ; CB32
LCB35:
    STA $0612                   ; CB35
    LDY $0626                   ; CB38
    JSR AbsDifference           ; CB3B
    CMP #$13                    ; CB3E
    BCS LCB2B                   ; CB40
    LDA #$16                    ; CB42
    STA $0608                   ; CB44
    LDA $0612                   ; CB47
    CMP $0626                   ; CB4A
    BCC LCB7D                   ; CB4D
    LDA $0612                   ; CB4F
    SEC                         ; CB52
    SBC $0608                   ; CB53
    STA $060A                   ; CB56
    SEC                         ; CB59
    SBC #$07                    ; CB5A
    CMP #$0C                    ; CB5C
    BCS LCB6A                   ; CB5E
    LDA $0612                   ; CB60
    CLC                         ; CB63
    ADC $0608                   ; CB64
    STA $060A                   ; CB67
LCB6A:
    LDA $060A                   ; CB6A
    STA $0666                   ; CB6D
    LDA #$05                    ; CB70
    STA $0664                   ; CB72
    LDA #$01                    ; CB75
    STA $066C                   ; CB77
    JMP UpdateOpponentAIDone    ; CB7A
LCB7D:
    LDA $0612                   ; CB7D
    CLC                         ; CB80
    ADC $0608                   ; CB81
    STA $060A                   ; CB84
    CLC                         ; CB87
    ADC #$07                    ; CB88
    CMP #$F2                    ; CB8A
    BCC LCB98                   ; CB8C
    LDA $0612                   ; CB8E
    SEC                         ; CB91
    SBC $0608                   ; CB92
    STA $060A                   ; CB95
LCB98:
    LDA $060A                   ; CB98
    STA $0666                   ; CB9B
    LDA #$05                    ; CB9E
    STA $0664                   ; CBA0
    LDA #$01                    ; CBA3
    STA $066C                   ; CBA5
    JMP UpdateOpponentAIDone    ; CBA8
LCBAB:
    LDA $062C                   ; CBAB
    BEQ LCBFF                   ; CBAE
    LDA $0624                   ; CBB0
    CMP #$02                    ; CBB3
    BCS LCBBA                   ; CBB5
    JMP LCBF7                   ; CBB7
LCBBA:
    LDA $0636                   ; CBBA
    CMP #$01                    ; CBBD
    BNE LCBF7                   ; CBBF
    LDA $0626                   ; CBC1
    LDY $0630                   ; CBC4
    JSR AbsDifference           ; CBC7
    CMP #$02                    ; CBCA
    BCS LCBD1                   ; CBCC
    JMP LCBF7                   ; CBCE
LCBD1:
    JSR CountFarEdgeBalls       ; CBD1
    CMP #$03                    ; CBD4
    BCS LCBE9                   ; CBD6
    CMP #$01                    ; CBD8
    BNE LCBDF                   ; CBDA
    JMP LCBF7                   ; CBDC
LCBDF:
    LDA $0634                   ; CBDF
    CMP #$64                    ; CBE2
    BCS LCBE9                   ; CBE4
    JMP LCBF7                   ; CBE6
LCBE9:
    LDA $0630                   ; CBE9
    STA $0666                   ; CBEC
    LDA #$05                    ; CBEF
    STA $0664                   ; CBF1
    JMP UpdateOpponentAIDone    ; CBF4
LCBF7:
    LDA #$03                    ; CBF7
    STA $0664                   ; CBF9
    JMP UpdateOpponentAIDone    ; CBFC
LCBFF:
    LDA $0668                   ; CBFF
    BEQ LCC1E                   ; CC02
    LDX $0626                   ; CC04
    LDA #$02                    ; CC07
    JSR FindEdgeBallNearX       ; CC09
    BNE LCC16                   ; CC0C
    LDA #$FF                    ; CC0E
    STA $0664                   ; CC10
    JMP UpdateOpponentAIDone    ; CC13
LCC16:
    LDA #$02                    ; CC16
    STA $0664                   ; CC18
    JMP UpdateOpponentAIDone    ; CC1B
LCC1E:
    JSR FindFarBallNearOpponent ; CC1E
    BNE LCC25                   ; CC21
    LDA #$7F                    ; CC23
LCC25:
    STA $0666                   ; CC25
    LDA #$05                    ; CC28
    STA $0664                   ; CC2A
    JMP UpdateOpponentAIDone    ; CC2D
UpdateOpponentAIBusy:
; UpdateOpponentAI with the opponent busy ($062C not 0 or 4): for actions 5/6 with $066C clear and $0624 >= 1 scans the 10 balls for a rolling one ($0748,X) within $28 of Y $3F to aim at; actions 2/3 set $0664 = $FF
    CMP #$05                    ; CC30
    BEQ LCC3B                   ; CC32
    CMP #$06                    ; CC34
    BEQ LCC3B                   ; CC36
    JMP LCDC8                   ; CC38
LCC3B:
    LDA $066C                   ; CC3B
    BEQ LCC43                   ; CC3E
    JMP LCDC0                   ; CC40
LCC43:
    LDA $0624                   ; CC43
    CMP #$01                    ; CC46
    BCS LCC4D                   ; CC48
    JMP LCDC0                   ; CC4A
LCC4D:
    LDA #$FF                    ; CC4D
    STA $0644                   ; CC4F
LCC52:
    CLC                         ; CC52
    INC $0644                   ; CC53
    LDX $0644                   ; CC56
    LDA $0752,X                 ; CC59
    BNE LCC61                   ; CC5C
    JMP LCC64                   ; CC5E
LCC61:
    JMP LCDAE                   ; CC61
LCC64:
    LDA $0748,X                 ; CC64
    LSR A                       ; CC67
    BEQ LCC6D                   ; CC68
    JMP LCC70                   ; CC6A
LCC6D:
    JMP LCDAE                   ; CC6D
LCC70:
    LDA $072A,X                 ; CC70
    SEC                         ; CC73
    SBC #$3F                    ; CC74
    CMP #$28                    ; CC76
    BCS LCC7D                   ; CC78
    JMP LCC80                   ; CC7A
LCC7D:
    JMP LCDAE                   ; CC7D
LCC80:
    LDA #$00                    ; CC80
    STA $060C                   ; CC82
    LDX $0644                   ; CC85
    LDA $072A,X                 ; CC88
    SEC                         ; CC8B
    SBC #$3F                    ; CC8C
    STA $060E                   ; CC8E
    LDA #$00                    ; CC91
    STA $0614                   ; CC93
    LDY #$08                    ; CC96
LCC98:
    LSR $060C                   ; CC98
    BCC LCCA1                   ; CC9B
    CLC                         ; CC9D
    ADC $060E                   ; CC9E
LCCA1:
    ROR A                       ; CCA1
    ROR $0614                   ; CCA2
    DEY                         ; CCA5
    BNE LCC98                   ; CCA6
    STA $0615                   ; CCA8
    LDA $0626                   ; CCAB
    CMP $0666                   ; CCAE
    BCC LCCCB                   ; CCB1
    LDA $0626                   ; CCB3
    SEC                         ; CCB6
    SBC $0666                   ; CCB7
    STA $060E                   ; CCBA
    CMP $0614                   ; CCBD
    BCS LCCE0                   ; CCC0
    LDA $060E                   ; CCC2
    STA $0614                   ; CCC5
    JMP LCCE0                   ; CCC8
LCCCB:
    LDA $0666                   ; CCCB
    SEC                         ; CCCE
    SBC $0626                   ; CCCF
    STA $060E                   ; CCD2
    CMP $0614                   ; CCD5
    BCS LCCE0                   ; CCD8
    LDA $060E                   ; CCDA
    STA $0614                   ; CCDD
LCCE0:
    LDA $0626                   ; CCE0
    CMP $0666                   ; CCE3
    BCC LCCF3                   ; CCE6
    LDA $0614                   ; CCE8
    EOR #$FF                    ; CCEB
    CLC                         ; CCED
    ADC #$01                    ; CCEE
    STA $0614                   ; CCF0
LCCF3:
    LDA $0626                   ; CCF3
    CLC                         ; CCF6
    ADC $0614                   ; CCF7
    STA $0632                   ; CCFA
    LDA $0734,X                 ; CCFD
    BNE LCD0E                   ; CD00
    LDX $0644                   ; CD02
    LDA $0720,X                 ; CD05
    STA $066A                   ; CD08
    JMP LCD9E                   ; CD0B
LCD0E:
    LDA $072A,X                 ; CD0E
    SEC                         ; CD11
    SBC #$3F                    ; CD12
    STA $060E                   ; CD14
    LDA #$01                    ; CD17
    STA $060C                   ; CD19
    LDA #$00                    ; CD1C
    STA $0614                   ; CD1E
    LDY #$08                    ; CD21
LCD23:
    LSR $060E                   ; CD23
    BCC LCD2C                   ; CD26
    CLC                         ; CD28
    .byte $6D
; data region $24CD2A-$24CD2B (code): bank 126 $CD2A-$CD2C: reached from the fall-through of CLC $CD28
    .byte $0C,$06
LCD2C:
    ROR A                       ; CD2C
    ROR $0614                   ; CD2D
    DEY                         ; CD30
    BNE LCD23                   ; CD31
    STA $0615                   ; CD33
    LDA $0748,X                 ; CD36
    AND #$01                    ; CD39
    BEQ LCD6F                   ; CD3B
    LDA $0626                   ; CD3D
    SEC                         ; CD40
    SBC #$0C                    ; CD41
    STA $060C                   ; CD43
    CMP $0614                   ; CD46
    BCS LCD62                   ; CD49
    LDA $0614                   ; CD4B
    SEC                         ; CD4E
    SBC $060C                   ; CD4F
    STA $060E                   ; CD52
    ASL $060E                   ; CD55
    LDA $0614                   ; CD58
    SEC                         ; CD5B
    SBC $060E                   ; CD5C
    STA $0614                   ; CD5F
LCD62:
    LDA $0626                   ; CD62
    SEC                         ; CD65
    SBC $0614                   ; CD66
    STA $066A                   ; CD69
    JMP LCD9E                   ; CD6C
LCD6F:
    LDA #$F2                    ; CD6F
    SEC                         ; CD71
    SBC $0626                   ; CD72
    STA $060C                   ; CD75
    CMP $0614                   ; CD78
    BCS LCD94                   ; CD7B
    LDA $0614                   ; CD7D
    SEC                         ; CD80
    SBC $060C                   ; CD81
    STA $060E                   ; CD84
    ASL $060E                   ; CD87
    LDA $0614                   ; CD8A
    SEC                         ; CD8D
    SBC $060E                   ; CD8E
    STA $0614                   ; CD91
LCD94:
    LDA $0626                   ; CD94
    CLC                         ; CD97
    ADC $0614                   ; CD98
    STA $066A                   ; CD9B
LCD9E:
    LDA $0632                   ; CD9E
    LDY $066A                   ; CDA1
    JSR AbsDifference           ; CDA4
    CMP #$16                    ; CDA7
    BCS LCDAE                   ; CDA9
    JMP LCDB8                   ; CDAB
LCDAE:
    LDA $0644                   ; CDAE
    CMP #$09                    ; CDB1
    BCS LCDC0                   ; CDB3
    JMP LCC52                   ; CDB5
LCDB8:
    LDA #$00                    ; CDB8
    STA $0664                   ; CDBA
    JMP UpdateOpponentAIDone    ; CDBD
LCDC0:
    LDA #$05                    ; CDC0
    STA $0664                   ; CDC2
    JMP LCDC8                   ; CDC5
LCDC8:
    CMP #$02                    ; CDC8
    BNE LCDD4                   ; CDCA
    LDA #$FF                    ; CDCC
    STA $0664                   ; CDCE
    JMP UpdateOpponentAIDone    ; CDD1
LCDD4:
    CMP #$03                    ; CDD4
    BNE UpdateOpponentAIDone    ; CDD6
    LDA #$FF                    ; CDD8
    STA $0664                   ; CDDA
    JMP UpdateOpponentAIDone    ; CDDD
UpdateOpponentAIDone:
; the end of UpdateOpponentAI: $0668 = 0, RTS (JMP target of every decision branch)
    LDA #$00                    ; CDE0
    STA $0668                   ; CDE2
    RTS                         ; CDE5
UpdateOpponentMove:
; moves the opponent $0626 by 2 toward $0666 and starts the pick-up/throw actions in $062C
    LDA $0658                   ; CDE6
    BNE LCE29                   ; CDE9
    LDA $062C                   ; CDEB
    BNE LCDF3                   ; CDEE
    JMP LCEF5                   ; CDF0
LCDF3:
    CMP #$04                    ; CDF3
    BNE LCE08                   ; CDF5
    LDA #$00                    ; CDF7
    STA $062C                   ; CDF9
    LDX $0648                   ; CDFC
    LDA $0720,X                 ; CDFF
    JSR DrawFarEdgeBall         ; CE02
    JMP LCEF5                   ; CE05
LCE08:
    CMP #$06                    ; CE08
    BNE LCE1D                   ; CE0A
    LDA #$00                    ; CE0C
    STA $062C                   ; CE0E
    LDX $0648                   ; CE11
    LDA $0720,X                 ; CE14
    JSR DrawFarEdgeBall         ; CE17
    JMP LCEF5                   ; CE1A
LCE1D:
    CMP #$05                    ; CE1D
    BNE LCE26                   ; CE1F
    LDA #$00                    ; CE21
    STA $062C                   ; CE23
LCE26:
    JMP LCEF5                   ; CE26
LCE29:
    LDA $062A                   ; CE29
    BEQ LCE31                   ; CE2C
    JMP LCEF5                   ; CE2E
LCE31:
    LDA $0664                   ; CE31
    CMP #$05                    ; CE34
    BNE LCEAE                   ; CE36
    LDA $062C                   ; CE38
    BEQ LCE49                   ; CE3B
    CMP #$05                    ; CE3D
    BEQ LCE49                   ; CE3F
    LDA #$06                    ; CE41
    STA $062C                   ; CE43
    JMP LCE4E                   ; CE46
LCE49:
    LDA #$05                    ; CE49
    STA $062C                   ; CE4B
LCE4E:
    LDA $0666                   ; CE4E
    LDY $0626                   ; CE51
    JSR AbsDifference           ; CE54
    CMP #$02                    ; CE57
    BCC LCE9B                   ; CE59
    LDA $0626                   ; CE5B
    CMP $0666                   ; CE5E
    BCC LCE7F                   ; CE61
    LDA $0626                   ; CE63
    SEC                         ; CE66
    SBC #$02                    ; CE67
    STA $0626                   ; CE69
    LDA $062C                   ; CE6C
    CMP #$06                    ; CE6F
    BNE LCE7C                   ; CE71
    LDA $0626                   ; CE73
    LDX $0648                   ; CE76
    STA $0720,X                 ; CE79
LCE7C:
    JMP LCEF5                   ; CE7C
LCE7F:
    LDA $0626                   ; CE7F
    CLC                         ; CE82
    ADC #$02                    ; CE83
    STA $0626                   ; CE85
    LDA $062C                   ; CE88
    CMP #$06                    ; CE8B
    BNE LCE98                   ; CE8D
    LDA $0626                   ; CE8F
    LDX $0648                   ; CE92
    STA $0720,X                 ; CE95
LCE98:
    JMP LCEF5                   ; CE98
LCE9B:
    LDA #$01                    ; CE9B
    STA $0668                   ; CE9D
    LDA $062C                   ; CEA0
    SEC                         ; CEA3
    SBC #$05                    ; CEA4
    ASL A                       ; CEA6
    ASL A                       ; CEA7
    STA $062C                   ; CEA8
    JMP LCEF5                   ; CEAB
LCEAE:
    CMP #$02                    ; CEAE
    BNE LCEBF                   ; CEB0
    LDA #$02                    ; CEB2
    STA $062C                   ; CEB4
    LDA #$0C                    ; CEB7
    STA $062A                   ; CEB9
    JMP LCEF5                   ; CEBC
LCEBF:
    CMP #$03                    ; CEBF
    BNE LCED5                   ; CEC1
    LDA #$03                    ; CEC3
    STA $062C                   ; CEC5
    LDA #$0C                    ; CEC8
    STA $062A                   ; CECA
    LDA #$01                    ; CECD
    STA $0668                   ; CECF
    JMP LCEF5                   ; CED2
LCED5:
    CMP #$00                    ; CED5
    BNE LCEF5                   ; CED7
    LDA $062C                   ; CED9
    CMP #$04                    ; CEDC
    BEQ LCEF0                   ; CEDE
    CMP #$06                    ; CEE0
    BEQ LCEF0                   ; CEE2
    CMP #$03                    ; CEE4
    BEQ LCEF0                   ; CEE6
    LDA #$00                    ; CEE8
    STA $062C                   ; CEEA
    JMP LCEF5                   ; CEED
LCEF0:
    LDA #$04                    ; CEF0
    STA $062C                   ; CEF2
LCEF5:
    RTS                         ; CEF5
ProjectTableX:
; perspective: X' = $7F +/- (|X - $7F| * (Y + $3C)) / $F6 for X, Y in X, Y
    STX $064A                   ; CEF6
    STY $064C                   ; CEF9
    TXA                         ; CEFC
    CMP #$7F                    ; CEFD
    BCS LCF12                   ; CEFF
    LDA #$7F                    ; CF01
    SEC                         ; CF03
    SBC $064A                   ; CF04
    STA $064A                   ; CF07
    LDA #$00                    ; CF0A
    STA $0602                   ; CF0C
    JMP LCF20                   ; CF0F
LCF12:
    LDA $064A                   ; CF12
    SEC                         ; CF15
    SBC #$7F                    ; CF16
    STA $064A                   ; CF18
    LDA #$01                    ; CF1B
    STA $0602                   ; CF1D
LCF20:
    LDA $064C                   ; CF20
    CLC                         ; CF23
    ADC #$3C                    ; CF24
    STA $064C                   ; CF26
    LDA #$00                    ; CF29
    STA $0614                   ; CF2B
    LDY #$08                    ; CF2E
LCF30:
    LSR $064C                   ; CF30
    BCC LCF39                   ; CF33
    CLC                         ; CF35
    ADC $064A                   ; CF36
LCF39:
    ROR A                       ; CF39
    ROR $0614                   ; CF3A
    DEY                         ; CF3D
    BNE LCF30                   ; CF3E
    STA $0615                   ; CF40
    LDA #$F6                    ; CF43
    STA $0610                   ; CF45
    LDA #$00                    ; CF48
    STA $0612                   ; CF4A
    LDY #$10                    ; CF4D
    CLC                         ; CF4F
    ROL $0614                   ; CF50
    ROL $0615                   ; CF53
LCF56:
    ROL $0612                   ; CF56
    BCS LCF63                   ; CF59
    LDA $0612                   ; CF5B
    CMP $0610                   ; CF5E
    BCC LCF6D                   ; CF61
LCF63:
    LDA $0612                   ; CF63
    SBC $0610                   ; CF66
    STA $0612                   ; CF69
    SEC                         ; CF6C
LCF6D:
    ROL $0614                   ; CF6D
    ROL $0615                   ; CF70
    DEY                         ; CF73
    BNE LCF56                   ; CF74
    LDA $0602                   ; CF76
    BNE LCF84                   ; CF79
    LDA #$7F                    ; CF7B
    SEC                         ; CF7D
    SBC $0614                   ; CF7E
    JMP LCF8A                   ; CF81
LCF84:
    LDA $0614                   ; CF84
    CLC                         ; CF87
    ADC #$7F                    ; CF88
LCF8A:
    RTS                         ; CF8A
MoveRollingBalls:
; moves each rolling ball, bounces it off the sides ($0C/$F2); at the near end ($BA) it may hit the player and becomes $0752 = 1, at the far end ($3F) it may hit the opponent (+500) and becomes 2
    LDA #$FF                    ; CF8B
    STA $0644                   ; CF8D
LCF90:
    CLC                         ; CF90
    INC $0644                   ; CF91
    LDX $0644                   ; CF94
    LDA $0752,X                 ; CF97
    BEQ LCF9F                   ; CF9A
    JMP LD0FA                   ; CF9C
LCF9F:
    LDA $0734,X                 ; CF9F
    BEQ LCFFE                   ; CFA2
    LDA $0748,X                 ; CFA4
    AND #$01                    ; CFA7
    BNE LCFD6                   ; CFA9
    LDX $0644                   ; CFAB
    LDA $0720,X                 ; CFAE
    CLC                         ; CFB1
    ADC #$07                    ; CFB2
    CMP #$F2                    ; CFB4
    BCC LCFC3                   ; CFB6
    LDA $0748,X                 ; CFB8
    EOR #$01                    ; CFBB
    STA $0748,X                 ; CFBD
    JMP LCFFE                   ; CFC0
LCFC3:
    LDA $0720,X                 ; CFC3
    STA $0602                   ; CFC6
    LDA $0734,X                 ; CFC9
    CLC                         ; CFCC
    ADC $0602                   ; CFCD
    STA $0720,X                 ; CFD0
    JMP LCFFE                   ; CFD3
LCFD6:
    LDX $0644                   ; CFD6
    LDA $0720,X                 ; CFD9
    SEC                         ; CFDC
    SBC #$07                    ; CFDD
    CMP #$0C                    ; CFDF
    BCS LCFEE                   ; CFE1
    LDA $0748,X                 ; CFE3
    EOR #$01                    ; CFE6
    STA $0748,X                 ; CFE8
    JMP LCFFE                   ; CFEB
LCFEE:
    LDA $0734,X                 ; CFEE
    STA $0602                   ; CFF1
    LDA $0720,X                 ; CFF4
    SEC                         ; CFF7
    SBC $0602                   ; CFF8
    STA $0720,X                 ; CFFB
LCFFE:
    LDA $073E,X                 ; CFFE
    BEQ LD006                   ; D001
    JMP LD009                   ; D003
LD006:
    JMP LD0FA                   ; D006
LD009:
    LDA $0748,X                 ; D009
    AND #$02                    ; D00C
    LSR A                       ; D00E
    BNE LD085                   ; D00F
    LDX #$00                    ; D011
    LDA LDC54,X                 ; D013
    STA $0602                   ; D016
    LDX $0644                   ; D019
    LDA #$BA                    ; D01C
    CLC                         ; D01E
    ADC $0602                   ; D01F
    CMP $072A,X                 ; D022
    BCS LD06F                   ; D025
    LDA $0720,X                 ; D027
    LDY $0630                   ; D02A
    JSR AbsDifference           ; D02D
    CMP #$11                    ; D030
    BCS LD05E                   ; D032
    LDA $0636                   ; D034
    CMP #$03                    ; D037
    BEQ LD046                   ; D039
    CMP #$04                    ; D03B
    BEQ LD046                   ; D03D
    CMP #$06                    ; D03F
    BEQ LD046                   ; D041
    JMP LD04F                   ; D043
LD046:
    LDX $0646                   ; D046
    LDA $0720,X                 ; D049
    JSR DrawNearEdgeBall        ; D04C
LD04F:
    LDA #$96                    ; D04F
    STA $0634                   ; D051
    LDA #$01                    ; D054
    STA $0636                   ; D056
    LDA #$17                    ; D059
    STA $05CD                   ; D05B
LD05E:
    LDX $0644                   ; D05E
    LDA #$01                    ; D061
    STA $0752,X                 ; D063
    LDA $0720,X                 ; D066
    JSR DrawNearEdgeBall        ; D069
    JMP LD0FA                   ; D06C
LD06F:
    LDX $0644                   ; D06F
    LDA $073E,X                 ; D072
    STA $0602                   ; D075
    LDA $072A,X                 ; D078
    CLC                         ; D07B
    ADC $0602                   ; D07C
    STA $072A,X                 ; D07F
    JMP LD0FA                   ; D082
LD085:
    LDX #$07                    ; D085
    LDA LDC54,X                 ; D087
    CLC                         ; D08A
    ADC #$3F                    ; D08B
    STA $0602                   ; D08D
    LDX $0644                   ; D090
    LDA $072A,X                 ; D093
    CMP $0602                   ; D096
    BCS LD0EA                   ; D099
    LDA $0720,X                 ; D09B
    LDY $0626                   ; D09E
    JSR AbsDifference           ; D0A1
    CMP #$11                    ; D0A4
    BCS LD0D9                   ; D0A6
    LDA $062C                   ; D0A8
    CMP #$03                    ; D0AB
    BEQ LD0BA                   ; D0AD
    CMP #$04                    ; D0AF
    BEQ LD0BA                   ; D0B1
    CMP #$06                    ; D0B3
    BEQ LD0BA                   ; D0B5
    JMP LD0C3                   ; D0B7
LD0BA:
    LDX $0648                   ; D0BA
    LDA $0720,X                 ; D0BD
    JSR DrawFarEdgeBall         ; D0C0
LD0C3:
    LDA #$96                    ; D0C3
    STA $062A                   ; D0C5
    LDA #$01                    ; D0C8
    STA $062C                   ; D0CA
    LDA #$F4                    ; D0CD
    LDX #$01                    ; D0CF
    JSR AddScore                ; D0D1
    LDA #$18                    ; D0D4
    STA $05CD                   ; D0D6
LD0D9:
    LDX $0644                   ; D0D9
    LDA #$02                    ; D0DC
    STA $0752,X                 ; D0DE
    LDA $0720,X                 ; D0E1
    JSR DrawFarEdgeBall         ; D0E4
    JMP LD0FA                   ; D0E7
LD0EA:
    LDA $073E,X                 ; D0EA
    STA $0602                   ; D0ED
    LDA $072A,X                 ; D0F0
    SEC                         ; D0F3
    SBC $0602                   ; D0F4
    STA $072A,X                 ; D0F7
LD0FA:
    LDA $0644                   ; D0FA
    CMP #$09                    ; D0FD
    BCS LD104                   ; D0FF
    JMP LCF90                   ; D101
LD104:
    RTS                         ; D104
DrawRollingBalls:
; sprite for each ball with $0752 = 0 at ProjectTableX, frame by distance (table $DC72)
    LDA #$FF                    ; D105
    STA $0644                   ; D107
LD10A:
    CLC                         ; D10A
    INC $0644                   ; D10B
    LDX $0644                   ; D10E
    LDA $0752,X                 ; D111
    CMP #$00                    ; D114
    BNE LD14C                   ; D116
    LDY $072A,X                 ; D118
    LDA $0720,X                 ; D11B
    TAX                         ; D11E
    JSR ProjectTableX           ; D11F
    STA $060A                   ; D122
    LDX $0644                   ; D125
    LDA $072A,X                 ; D128
    TAY                         ; D12B
    SEC                         ; D12C
    SBC #$3F                    ; D12D
    LSR A                       ; D12F
    LSR A                       ; D130
    LSR A                       ; D131
    LSR A                       ; D132
    STA $0608                   ; D133
    LDA #$07                    ; D136
    SEC                         ; D138
    SBC $0608                   ; D139
    CMP #$08                    ; D13C
    BCC LD142                   ; D13E
    LDA #$00                    ; D140
LD142:
    TAX                         ; D142
    LDA LDC72,X                 ; D143
    LDX $060A                   ; D146
    JSR DrawSpriteAt            ; D149
LD14C:
    LDA $0644                   ; D14C
    CMP #$09                    ; D14F
    BCS LD156                   ; D151
    JMP LD10A                   ; D153
LD156:
    RTS                         ; D156
UpdateActionTimers:
; counts down $0634 (player) and $062A (opponent); at zero finishes a pick-up (FindEdgeBallNearX) or a throw (ball back to rolling with Y speed 2)
    LDA $0634                   ; D157
    BNE LD15F                   ; D15A
    JMP LD20D                   ; D15C
LD15F:
    CLC                         ; D15F
    DEC $0634                   ; D160
    LDA $0636                   ; D163
    CMP #$01                    ; D166
    BNE LD177                   ; D168
    LDA $0634                   ; D16A
    BNE LD174                   ; D16D
    LDA #$00                    ; D16F
    STA $0636                   ; D171
LD174:
    JMP LD20D                   ; D174
LD177:
    CMP #$02                    ; D177
    BNE LD19B                   ; D179
    LDA $0634                   ; D17B
    BNE LD19B                   ; D17E
    LDX $0630                   ; D180
    LDA #$01                    ; D183
    JSR FindEdgeBallNearX       ; D185
    TAX                         ; D188
    DEX                         ; D189
    STX $0646                   ; D18A
    LDA $0720,X                 ; D18D
    JSR EraseNearEdgeBall       ; D190
    LDA #$04                    ; D193
    STA $0636                   ; D195
    JMP LD20D                   ; D198
LD19B:
    LDA $0636                   ; D19B
    CMP #$03                    ; D19E
    BNE LD20D                   ; D1A0
    LDA $0634                   ; D1A2
    BNE LD20D                   ; D1A5
    LDA $0660                   ; D1A7
    BEQ LD1B4                   ; D1AA
    LDA #$04                    ; D1AC
    STA $0636                   ; D1AE
    JMP LD20D                   ; D1B1
LD1B4:
    LDX $0646                   ; D1B4
    LDA $065E                   ; D1B7
    BNE LD1C4                   ; D1BA
    LDA #$00                    ; D1BC
    STA $0734,X                 ; D1BE
    JMP LD1E4                   ; D1C1
LD1C4:
    LDA $065E                   ; D1C4
    SEC                         ; D1C7
    SBC #$01                    ; D1C8
    EOR #$01                    ; D1CA
    STA $0602                   ; D1CC
    LDA $0748,X                 ; D1CF
    AND #$FE                    ; D1D2
    ORA $0602                   ; D1D4
    STA $0748,X                 ; D1D7
    LDA #$02                    ; D1DA
    STA $0734,X                 ; D1DC
    LDA #$00                    ; D1DF
    STA $065E                   ; D1E1
LD1E4:
    LDA #$00                    ; D1E4
    STA $0752,X                 ; D1E6
    STA $0636                   ; D1E9
    LDA #$02                    ; D1EC
    STA $073E,X                 ; D1EE
    LDA $0748,X                 ; D1F1
    ORA #$02                    ; D1F4
    STA $0748,X                 ; D1F6
    LDA #$BA                    ; D1F9
    STA $072A,X                 ; D1FB
    LDA $0720,X                 ; D1FE
    CMP #$F2                    ; D201
    BCC LD20A                   ; D203
    LDA #$0C                    ; D205
    STA $0720,X                 ; D207
LD20A:
    JMP LD20D                   ; D20A
LD20D:
    LDA $062A                   ; D20D
    BNE LD215                   ; D210
    JMP LD2E8                   ; D212
LD215:
    CLC                         ; D215
    DEC $062A                   ; D216
    LDA $062C                   ; D219
    CMP #$01                    ; D21C
    BNE LD22D                   ; D21E
    LDA $062A                   ; D220
    BNE LD22A                   ; D223
    LDA #$00                    ; D225
    STA $062C                   ; D227
LD22A:
    JMP LD2E8                   ; D22A
LD22D:
    CMP #$02                    ; D22D
    BNE LD24E                   ; D22F
    LDA $062A                   ; D231
    BNE LD24E                   ; D234
    LDX $0626                   ; D236
    LDA #$02                    ; D239
    JSR FindEdgeBallNearX       ; D23B
    TAX                         ; D23E
    DEX                         ; D23F
    STX $0648                   ; D240
    JSR DrawFarEdgeBalls        ; D243
    LDA #$04                    ; D246
    STA $062C                   ; D248
    JMP LD2E8                   ; D24B
LD24E:
    LDA $062C                   ; D24E
    CMP #$03                    ; D251
    BNE LD258                   ; D253
    JMP LD25B                   ; D255
LD258:
    JMP LD2E8                   ; D258
LD25B:
    LDA $062A                   ; D25B
    BNE LD263                   ; D25E
    JMP LD266                   ; D260
LD263:
    JMP LD2E8                   ; D263
LD266:
    LDA $0660                   ; D266
    BEQ LD273                   ; D269
    LDA #$04                    ; D26B
    STA $062C                   ; D26D
    JMP LD2E8                   ; D270
LD273:
    LDA $0638                   ; D273
    CMP #$15                    ; D276
    BCS LD27D                   ; D278
    JMP LD288                   ; D27A
LD27D:
    LDX $0648                   ; D27D
    LDA #$00                    ; D280
    STA $0734,X                 ; D282
    JMP LD2C8                   ; D285
LD288:
; data region $24D288-$24D2C7 (code): bank 126 $D288-$D2C8: reached from the not-taken side of BCS $D278
    LDA $0626                   ; D288
    LDY $0630                   ; D28B
    JSR AbsDifference           ; D28E
    CMP #$5C                    ; D291
    BCS LD2A0                   ; D293
    LDX $0648                   ; D295
    LDA #$00                    ; D298
    STA $0734,X                 ; D29A
    JMP LD2C8                   ; D29D
LD2A0:
    LDX $0648                   ; D2A0
    LDA $0626                   ; D2A3
    CMP $0630                   ; D2A6
    BCS LD2BB                   ; D2A9
    LDA $0748,X                 ; D2AB
    AND #$FE                    ; D2AE
    STA $0748,X                 ; D2B0
    LDA #$02                    ; D2B3
    STA $0734,X                 ; D2B5
    JMP LD2C8                   ; D2B8
LD2BB:
    LDA $0748,X                 ; D2BB
    ORA #$01                    ; D2BE
    STA $0748,X                 ; D2C0
    LDA #$02                    ; D2C3
    STA $0734,X                 ; D2C5
LD2C8:
    LDX $0648                   ; D2C8
    LDA #$00                    ; D2CB
    STA $0752,X                 ; D2CD
    STA $062C                   ; D2D0
    LDA #$02                    ; D2D3
    STA $073E,X                 ; D2D5
    LDA $0748,X                 ; D2D8
    AND #$FD                    ; D2DB
    STA $0748,X                 ; D2DD
    LDA #$3F                    ; D2E0
    STA $072A,X                 ; D2E2
    JMP LD2E8                   ; D2E5
LD2E8:
    RTS                         ; D2E8
StartPlayerAction:
; A button: picks up a near-edge ball under the player (action 2) or throws the held ball (action 3, sound $12)
    LDA $0658                   ; D2E9
    BNE LD2F1                   ; D2EC
    JMP LD343                   ; D2EE
LD2F1:
    LDA $0636                   ; D2F1
    BNE LD2F9                   ; D2F4
    JMP LD2FD                   ; D2F6
LD2F9:
    CMP #$05                    ; D2F9
    BNE LD318                   ; D2FB
LD2FD:
    LDX $0630                   ; D2FD
    LDA #$01                    ; D300
    JSR FindEdgeBallNearX       ; D302
    BEQ LD343                   ; D305
    LDA #$02                    ; D307
    STA $0636                   ; D309
    LDA $0634                   ; D30C
    CLC                         ; D30F
    ADC #$0C                    ; D310
    STA $0634                   ; D312
    JMP LD343                   ; D315
LD318:
    CMP #$04                    ; D318
    BNE LD31F                   ; D31A
    JMP LD323                   ; D31C
LD31F:
    CMP #$06                    ; D31F
    BNE LD343                   ; D321
LD323:
    LDA #$03                    ; D323
    STA $0636                   ; D325
    LDA $0634                   ; D328
    CLC                         ; D32B
    ADC #$0C                    ; D32C
    STA $0634                   ; D32E
    LDA #$12                    ; D331
    STA $05CD                   ; D333
    LDA $0638                   ; D336
    CMP #$15                    ; D339
    BCS LD343                   ; D33B
    LDA $065C                   ; D33D
    STA $065E                   ; D340
LD343:
    RTS                         ; D343
FindEdgeBallNearX:
; X = position, A = place: index+1 of the first ball with $0752 = A within 10 pixels of X, else 0
    STX $060C                   ; D344
    STA $060E                   ; D347
    LDA #$FF                    ; D34A
    STA $0644                   ; D34C
    LDA #$00                    ; D34F
    STA $0614                   ; D351
LD354:
    CLC                         ; D354
    INC $0644                   ; D355
    LDX $0644                   ; D358
    LDA $0752,X                 ; D35B
    CMP $060E                   ; D35E
    BNE LD389                   ; D361
    LDA $0720,X                 ; D363
    CMP $060C                   ; D366
    BCC LD372                   ; D369
    SEC                         ; D36B
    SBC $060C                   ; D36C
    JMP LD379                   ; D36F
LD372:
    LDA $060C                   ; D372
    SEC                         ; D375
    SBC $0720,X                 ; D376
LD379:
    CMP #$0A                    ; D379
    BCS LD389                   ; D37B
    LDA $0644                   ; D37D
    CLC                         ; D380
    ADC #$01                    ; D381
    STA $0614                   ; D383
    JMP LD393                   ; D386
LD389:
    LDA $0644                   ; D389
    CMP #$09                    ; D38C
    BCS LD393                   ; D38E
    JMP LD354                   ; D390
LD393:
    LDA $0614                   ; D393
    RTS                         ; D396
DrawFarEdgeBall:
; A = ball X: queues one tile ($04D6) at screen offset $00E8 + X/16
    LSR A                       ; D397
    LSR A                       ; D398
    LSR A                       ; D399
    LSR A                       ; D39A
    CLC                         ; D39B
    ADC #$E8                    ; D39C
    CMP #$F6                    ; D39E
    BCC LD3A4                   ; D3A0
    LDA #$F6                    ; D3A2
LD3A4:
    STA $02                     ; D3A4
    LDA #$00                    ; D3A6
    STA $03                     ; D3A8
    LDA #$D6                    ; D3AA
    STA $04                     ; D3AC
    LDA #$04                    ; D3AE
    STA $05                     ; D3B0
    LDA #$01                    ; D3B2
    STA $06                     ; D3B4
    STA $07                     ; D3B6
    JSR QueueScreenBlock        ; D3B8
    RTS                         ; D3BB
DrawFarEdgeBalls:
; clears the far-edge tile row, then DrawFarEdgeBall for each ball with $0752 = 2 except the held one $0648
    LDA #$E9                    ; D3BC
    STA $04                     ; D3BE
    STA $02                     ; D3C0
    LDA #$00                    ; D3C2
    STA $05                     ; D3C4
    STA $03                     ; D3C6
    LDA #$0E                    ; D3C8
    STA $06                     ; D3CA
    LDA #$01                    ; D3CC
    STA $07                     ; D3CE
    JSR QueueScreenBlock        ; D3D0
    JSR EndFrame                ; D3D3
    LDA #$FF                    ; D3D6
    STA $0644                   ; D3D8
LD3DB:
    CLC                         ; D3DB
    INC $0644                   ; D3DC
    LDX $0644                   ; D3DF
    LDA $0752,X                 ; D3E2
    CMP #$02                    ; D3E5
    BNE LD3FA                   ; D3E7
    LDA $0644                   ; D3E9
    CMP $0648                   ; D3EC
    BEQ LD3FA                   ; D3EF
    LDX $0644                   ; D3F1
    LDA $0720,X                 ; D3F4
    JSR DrawFarEdgeBall         ; D3F7
LD3FA:
    LDA $0644                   ; D3FA
    AND #$07                    ; D3FD
    BNE LD404                   ; D3FF
    JSR EndFrame                ; D401
LD404:
    LDA $0644                   ; D404
    CMP #$09                    ; D407
    BCS LD40E                   ; D409
    JMP LD3DB                   ; D40B
LD40E:
    RTS                         ; D40E
DrawNearEdgeBalls:
; DrawNearEdgeBall for each ball with $0752 = 1
    LDA #$FF                    ; D40F
    STA $0644                   ; D411
LD414:
    CLC                         ; D414
    INC $0644                   ; D415
    LDX $0644                   ; D418
    LDA $0752,X                 ; D41B
    CMP #$01                    ; D41E
    BNE LD42B                   ; D420
    LDX $0644                   ; D422
    LDA $0720,X                 ; D425
    JSR DrawNearEdgeBall        ; D428
LD42B:
    LDA $0644                   ; D42B
    CMP #$09                    ; D42E
    BCS LD435                   ; D430
    JMP LD414                   ; D432
LD435:
    RTS                         ; D435
CheckNearBallInColumn:
; A = ball index: returns 1 if another near-edge ball is in the same 8-pixel column
    STA $064C                   ; D436
    LDA #$FF                    ; D439
    STA $0652                   ; D43B
LD43E:
    CLC                         ; D43E
    INC $0652                   ; D43F
    LDA $0652                   ; D442
    CMP $064C                   ; D445
    BEQ LD46B                   ; D448
    LDX $0652                   ; D44A
    LDA $0752,X                 ; D44D
    CMP #$01                    ; D450
    BNE LD46B                   ; D452
    LDA $0720,X                 ; D454
    LSR A                       ; D457
    LSR A                       ; D458
    LSR A                       ; D459
    STA $0602                   ; D45A
    LDX $064C                   ; D45D
    LDA $0720,X                 ; D460
    LSR A                       ; D463
    LSR A                       ; D464
    LSR A                       ; D465
    CMP $0602                   ; D466
    BEQ LD475                   ; D469
LD46B:
    LDA $0652                   ; D46B
    CMP #$09                    ; D46E
    BCS LD478                   ; D470
    JMP LD43E                   ; D472
LD475:
    LDA #$01                    ; D475
    RTS                         ; D477
LD478:
    LDA #$00                    ; D478
    RTS                         ; D47A
DrawNearEdgeBall:
; A = ball X: queues a 2x2 tile block at screen offset $0300 + X/8, tile chosen by the neighbouring near-edge balls
    LSR A                       ; D47B
    LSR A                       ; D47C
    LSR A                       ; D47D
    STA $064A                   ; D47E
    CMP #$1E                    ; D481
    BCC LD48A                   ; D483
    LDA #$1D                    ; D485
    STA $064A                   ; D487
LD48A:
    LDA #$FF                    ; D48A
    STA $0652                   ; D48C
    LDA #$00                    ; D48F
    STA $0656                   ; D491
    STA $0654                   ; D494
    LDA #$C6                    ; D497
    STA $04                     ; D499
LD49B:
    CLC                         ; D49B
    INC $0652                   ; D49C
    LDX $0652                   ; D49F
    LDA $0752,X                 ; D4A2
    CMP #$01                    ; D4A5
    BNE LD4E8                   ; D4A7
    LDA $0636                   ; D4A9
    CMP #$04                    ; D4AC
    BEQ LD4B7                   ; D4AE
    CMP #$06                    ; D4B0
    BEQ LD4B7                   ; D4B2
    JMP LD4C2                   ; D4B4
LD4B7:
    LDA $0652                   ; D4B7
    CMP $0646                   ; D4BA
    BNE LD4C2                   ; D4BD
    JMP LD4E8                   ; D4BF
LD4C2:
    LDA $0720,X                 ; D4C2
    CMP #$F3                    ; D4C5
    BCC LD4CE                   ; D4C7
    LDA #$F2                    ; D4C9
    STA $0720,X                 ; D4CB
LD4CE:
    LSR A                       ; D4CE
    LSR A                       ; D4CF
    LSR A                       ; D4D0
    SEC                         ; D4D1
    SBC $064A                   ; D4D2
    CMP #$01                    ; D4D5
    BNE LD4E0                   ; D4D7
    CLC                         ; D4D9
    INC $0656                   ; D4DA
    JMP LD4E8                   ; D4DD
LD4E0:
    CMP #$FF                    ; D4E0
    BNE LD4E8                   ; D4E2
    CLC                         ; D4E4
    INC $0654                   ; D4E5
LD4E8:
    LDA $0652                   ; D4E8
    CMP #$09                    ; D4EB
    BCS LD4F2                   ; D4ED
    JMP LD49B                   ; D4EF
LD4F2:
    LDA $0654                   ; D4F2
    BEQ LD50B                   ; D4F5
    LDA $0656                   ; D4F7
    BEQ LD503                   ; D4FA
    LDA #$D7                    ; D4FC
    STA $04                     ; D4FE
    JMP LD517                   ; D500
LD503:
    CLC                         ; D503
    INC $04                     ; D504
    INC $04                     ; D506
    JMP LD517                   ; D508
LD50B:
    LDA $0656                   ; D50B
    BEQ LD517                   ; D50E
    LDA #$DB                    ; D510
    STA $04                     ; D512
    JMP LD525                   ; D514
LD517:
    LDA $064A                   ; D517
    CMP #$1D                    ; D51A
    BNE LD525                   ; D51C
    LDA $04                     ; D51E
    CLC                         ; D520
    ADC #$04                    ; D521
    STA $04                     ; D523
LD525:
    LDA #$04                    ; D525
    STA $05                     ; D527
    LDA #$03                    ; D529
    STA $03                     ; D52B
    LDA $064A                   ; D52D
    STA $02                     ; D530
    LDA #$02                    ; D532
    STA $06                     ; D534
    STA $07                     ; D536
    JSR QueueScreenBlock        ; D538
    RTS                         ; D53B
EraseNearEdgeBall:
; A = ball X, X = ball index: unless CheckNearBallInColumn, queues the empty 2x2 block ($04CE) at $0300 + X/8
    LSR A                       ; D53C
    LSR A                       ; D53D
    LSR A                       ; D53E
    STA $064A                   ; D53F
    CMP #$1E                    ; D542
    BCC LD54B                   ; D544
    LDA #$1D                    ; D546
    STA $064A                   ; D548
LD54B:
    TXA                         ; D54B
    JSR CheckNearBallInColumn   ; D54C
    BEQ LD554                   ; D54F
    JMP LD5EB                   ; D551
LD554:
    LDA #$FF                    ; D554
    STA $0652                   ; D556
    LDA #$00                    ; D559
    STA $0654                   ; D55B
    STA $0656                   ; D55E
LD561:
    LDA #$CE                    ; D561
    STA $04                     ; D563
    CLC                         ; D565
    INC $0652                   ; D566
    LDX $0652                   ; D569
    LDA $0752,X                 ; D56C
    CMP #$01                    ; D56F
    BNE LD596                   ; D571
    LDA $0720,X                 ; D573
    LSR A                       ; D576
    LSR A                       ; D577
    LSR A                       ; D578
    CMP #$1E                    ; D579
    BCC LD57F                   ; D57B
    LDA #$1D                    ; D57D
LD57F:
    SEC                         ; D57F
    SBC $064A                   ; D580
    CMP #$01                    ; D583
    BNE LD58E                   ; D585
    CLC                         ; D587
; data region $24D588-$24D58D (code): bank 126 $D588-$D58E: reached from the not-taken side of BNE $D585
    INC $0656                   ; D588
    JMP LD596                   ; D58B
LD58E:
    CMP #$FF                    ; D58E
    BNE LD596                   ; D590
    CLC                         ; D592
; data region $24D593-$24D595 (code): bank 126 $D593-$D596: reached from the not-taken side of BNE $D590
    INC $0654                   ; D593
LD596:
    LDA $0652                   ; D596
    CMP #$09                    ; D599
    BCS LD5A0                   ; D59B
    JMP LD561                   ; D59D
LD5A0:
    LDA $0654                   ; D5A0
    BEQ LD5BB                   ; D5A3
    LDA $0656                   ; D5A5
    BEQ LD5B1                   ; D5A8
    LDA #$D9                    ; D5AA
    STA $04                     ; D5AC
    JMP LD5D5                   ; D5AE
LD5B1:
    LDA $04                     ; D5B1
    CLC                         ; D5B3
    ADC #$04                    ; D5B4
    STA $04                     ; D5B6
    JMP LD5C7                   ; D5B8
LD5BB:
    LDA $0656                   ; D5BB
    BEQ LD5C7                   ; D5BE
    LDA #$DD                    ; D5C0
    STA $04                     ; D5C2
    JMP LD5D5                   ; D5C4
LD5C7:
    LDA $064A                   ; D5C7
    CMP #$1D                    ; D5CA
    BNE LD5D5                   ; D5CC
    LDA $04                     ; D5CE
    CLC                         ; D5D0
    ADC #$02                    ; D5D1
    STA $04                     ; D5D3
LD5D5:
    LDA #$04                    ; D5D5
    STA $05                     ; D5D7
    LDA #$03                    ; D5D9
    STA $03                     ; D5DB
    LDA $064A                   ; D5DD
    STA $02                     ; D5E0
    LDA #$02                    ; D5E2
    STA $06                     ; D5E4
    STA $07                     ; D5E6
    JSR QueueScreenBlock        ; D5E8
LD5EB:
    RTS                         ; D5EB
InitBalls:
; five pairs from table $DC4F: even balls at the near edge (Y $BA, place 1), odd at the far edge (Y $3F, place 2); then draws both edges
    LDA #$FE                    ; D5EC
    STA $0604                   ; D5EE
LD5F1:
    CLC                         ; D5F1
    INC $0604                   ; D5F2
    INC $0604                   ; D5F5
    LDA $0604                   ; D5F8
    LSR A                       ; D5FB
    TAX                         ; D5FC
    LDA LDC4F,X                 ; D5FD
    LDX $0604                   ; D600
    STA $0720,X                 ; D603
    INX                         ; D606
    STA $0720,X                 ; D607
    LDA #$00                    ; D60A
    STA $0734,X                 ; D60C
    STA $073E,X                 ; D60F
    DEX                         ; D612
    STA $0734,X                 ; D613
    STA $073E,X                 ; D616
    LDA #$BA                    ; D619
    STA $072A,X                 ; D61B
    LDA #$01                    ; D61E
    STA $0752,X                 ; D620
    INX                         ; D623
    LDA #$3F                    ; D624
    STA $072A,X                 ; D626
    LDA #$02                    ; D629
    STA $0752,X                 ; D62B
    LDA $0604                   ; D62E
    CMP #$08                    ; D631
    BCC LD5F1                   ; D633
    JSR DrawNearEdgeBalls       ; D635
    JSR DrawFarEdgeBalls        ; D638
    RTS                         ; D63B
DrawOpponent:
; sprite chosen by action $062C and character $0642 (tables $DC9B-$DCEB) at X $0626/2 + $40
    LDA #$38                    ; D63C
    STA $0640                   ; D63E
    LDA $062C                   ; D641
    BNE LD665                   ; D644
    LDA $0600                   ; D646
    ADC #$0F                    ; D649
    AND #$28                    ; D64B
    LSR A                       ; D64D
    STA $0602                   ; D64E
    LDA $0642                   ; D651
    SEC                         ; D654
    SBC #$01                    ; D655
    CLC                         ; D657
    ADC $0602                   ; D658
    TAX                         ; D65B
    LDA LDC9B,X                 ; D65C
    STA $0632                   ; D65F
    JMP LD6FF                   ; D662
LD665:
    CMP #$01                    ; D665
    BNE LD68F                   ; D667
    LDA $0600                   ; D669
    AND #$08                    ; D66C
    LSR A                       ; D66E
    STA $0602                   ; D66F
    LDA $0642                   ; D672
    SEC                         ; D675
    SBC #$01                    ; D676
    CLC                         ; D678
    ADC $0602                   ; D679
    TAX                         ; D67C
    LDA LDCB3,X                 ; D67D
    STA $0632                   ; D680
    LDA $0640                   ; D683
    CLC                         ; D686
    ADC #$01                    ; D687
    STA $0640                   ; D689
    JMP LD6FF                   ; D68C
LD68F:
    CMP #$02                    ; D68F
    BNE LD6A0                   ; D691
    LDX $0642                   ; D693
    DEX                         ; D696
    LDA LDCDB,X                 ; D697
    STA $0632                   ; D69A
    JMP LD6FF                   ; D69D
LD6A0:
    CMP #$03                    ; D6A0
    BNE LD6B1                   ; D6A2
    LDX $0642                   ; D6A4
    DEX                         ; D6A7
    LDA LDCE7,X                 ; D6A8
    STA $0632                   ; D6AB
    JMP LD6FF                   ; D6AE
LD6B1:
    CMP #$04                    ; D6B1
    BNE LD6C2                   ; D6B3
    LDX $0642                   ; D6B5
    DEX                         ; D6B8
    LDA LDCEB,X                 ; D6B9
    STA $0632                   ; D6BC
    JMP LD6FF                   ; D6BF
LD6C2:
    CMP #$05                    ; D6C2
    BNE LD6E5                   ; D6C4
    LDA $0626                   ; D6C6
    AND #$08                    ; D6C9
    STA $0602                   ; D6CB
    LSR $0602                   ; D6CE
    LDA $0642                   ; D6D1
    SEC                         ; D6D4
    SBC #$01                    ; D6D5
    CLC                         ; D6D7
    ADC $0602                   ; D6D8
    TAX                         ; D6DB
    LDA LDCBB,X                 ; D6DC
    STA $0632                   ; D6DF
    JMP LD6FF                   ; D6E2
LD6E5:
    LDA $0626                   ; D6E5
    AND #$08                    ; D6E8
    LSR A                       ; D6EA
    STA $0602                   ; D6EB
    LDA $0642                   ; D6EE
    .byte $38
; data region $24D6F2-$24D6FE (code): bank 126 $D6F2-$D6FF: reached from the fall-through of LDA $D6EE
    .byte $E9,$01,$18,$6D,$02,$06,$AA,$BD,$DF,$DC,$8D,$32,$06
LD6FF:
    LDA $0626                   ; D6FF
    LSR A                       ; D702
    CLC                         ; D703
    ADC #$40                    ; D704
    TAX                         ; D706
    LDY $0640                   ; D707
    LDA $0632                   ; D70A
    JSR DrawSpriteAt            ; D70D
    RTS                         ; D710
DrawPlayer:
; sprite chosen by action $0636 (tables $DC7D-$DC8F) at X $0630, Y $C3
    LDA #$C3                    ; D711
    STA $0628                   ; D713
    LDA $0636                   ; D716
    BNE LD72D                   ; D719
    LDA $0600                   ; D71B
    AND #$28                    ; D71E
    LSR A                       ; D720
    LSR A                       ; D721
    LSR A                       ; D722
    TAX                         ; D723
    LDA LDC7D,X                 ; D724
    STA $0632                   ; D727
    JMP LD7AE                   ; D72A
LD72D:
    CMP #$01                    ; D72D
    BNE LD74B                   ; D72F
    LDA $0600                   ; D731
    AND #$14                    ; D734
    LSR A                       ; D736
    LSR A                       ; D737
    TAX                         ; D738
    LDA LDC83,X                 ; D739
    STA $0632                   ; D73C
    LDA $0628                   ; D73F
    CLC                         ; D742
    ADC #$12                    ; D743
    STA $0628                   ; D745
    JMP LD7AE                   ; D748
LD74B:
    CMP #$02                    ; D74B
    BNE LD75A                   ; D74D
    LDX #$00                    ; D74F
    LDA LDC89,X                 ; D751
    STA $0632                   ; D754
    JMP LD7AE                   ; D757
LD75A:
    CMP #$03                    ; D75A
    BNE LD769                   ; D75C
    LDX #$00                    ; D75E
    LDA LDC8A,X                 ; D760
    STA $0632                   ; D763
    JMP LD7AE                   ; D766
LD769:
    CMP #$04                    ; D769
    BNE LD77F                   ; D76B
    LDA $0600                   ; D76D
    AND #$28                    ; D770
    LSR A                       ; D772
    LSR A                       ; D773
    LSR A                       ; D774
    TAX                         ; D775
    LDA LDC8F,X                 ; D776
    STA $0632                   ; D779
    JMP LD7AE                   ; D77C
LD77F:
    CMP #$05                    ; D77F
    BNE LD79A                   ; D781
    LDA $0630                   ; D783
    AND #$08                    ; D786
    LSR A                       ; D788
    LSR A                       ; D789
    LSR A                       ; D78A
    TAX                         ; D78B
    LDA LDC8B,X                 ; D78C
    STA $0632                   ; D78F
    LDA #$00                    ; D792
    STA $0636                   ; D794
    JMP LD7AE                   ; D797
LD79A:
    LDA $0630                   ; D79A
    AND #$08                    ; D79D
    LSR A                       ; D79F
    LSR A                       ; D7A0
    LSR A                       ; D7A1
    TAX                         ; D7A2
    LDA LDC8D,X                 ; D7A3
    STA $0632                   ; D7A6
    LDA #$04                    ; D7A9
    STA $0636                   ; D7AB
LD7AE:
    LDA $0632                   ; D7AE
    LDX $0630                   ; D7B1
    LDY $0628                   ; D7B4
    JSR DrawSpriteAt            ; D7B7
    RTS                         ; D7BA
DrawSetScoreboard:
; when the set results $063E (bits set in ShowSetResult) are not 0: QueueScreenBlock of a 2 x 4 tile block from screen offset $04C0 + 2 * ($063E - 1) to $015A
    LDA $063E                   ; D7BB
    BEQ LD7E0                   ; D7BE
    SEC                         ; D7C0
    SBC #$01                    ; D7C1
    ASL A                       ; D7C3
    CLC                         ; D7C4
    ADC #$C0                    ; D7C5
    STA $04                     ; D7C7
    LDA #$04                    ; D7C9
    STA $05                     ; D7CB
    LDA #$5A                    ; D7CD
    STA $02                     ; D7CF
    LDA #$01                    ; D7D1
    STA $03                     ; D7D3
    LDA #$02                    ; D7D5
    STA $06                     ; D7D7
    LDA #$04                    ; D7D9
    STA $07                     ; D7DB
    JSR QueueScreenBlock        ; D7DD
LD7E0:
    RTS                         ; D7E0
AddScore:
; adds A (low) and X (high) to the 24-bit score $0618-$061A, then DrawScore
    STA $B9                     ; D7E1
    STX $BA                     ; D7E3
    CLC                         ; D7E5
    LDA $0618                   ; D7E6
    ADC $B9                     ; D7E9
    STA $0618                   ; D7EB
    LDA $BA                     ; D7EE
    ADC $0619                   ; D7F0
    STA $0619                   ; D7F3
    LDA #$00                    ; D7F6
    ADC $061A                   ; D7F8
    STA $061A                   ; D7FB
    JSR DrawScore               ; D7FE
    RTS                         ; D801
DrawTimer:
; two decimal digits of the clock $0638 at screen offsets $57/$58 (QueueDigitTile)
    LDA $0638                   ; D802
    STA $063A                   ; D805
    LDA #$00                    ; D808
    STA $063B                   ; D80A
    LDA #$0A                    ; D80D
    STA $063C                   ; D80F
    LDA #$00                    ; D812
    STA $0612                   ; D814
    LDY #$10                    ; D817
    CLC                         ; D819
    ROL $063A                   ; D81A
    ROL $063B                   ; D81D
LD820:
    ROL $0612                   ; D820
    BCS LD82D                   ; D823
    LDA $0612                   ; D825
    CMP $063C                   ; D828
    BCC LD837                   ; D82B
LD82D:
    LDA $0612                   ; D82D
    SBC $063C                   ; D830
    STA $0612                   ; D833
    SEC                         ; D836
LD837:
    ROL $063A                   ; D837
    ROL $063B                   ; D83A
    DEY                         ; D83D
    BNE LD820                   ; D83E
    LDA #$57                    ; D840
    LDX $063A                   ; D842
    LDY #$00                    ; D845
    JSR QueueDigitTile          ; D847
    LDX $0612                   ; D84A
    LDA #$58                    ; D84D
    LDY #$00                    ; D84F
    JSR QueueDigitTile          ; D851
    RTS                         ; D854
DrawScore:
; eight decimal digits of the score $0618-$061A at screen offsets $48-$4F (QueueDigitTile)
    LDA $0618                   ; D855
    STA $063A                   ; D858
    LDA $0619                   ; D85B
    STA $063B                   ; D85E
    LDA $061A                   ; D861
    STA $063C                   ; D864
    LDA #$10                    ; D867
    STA $0606                   ; D869
    LDA #$27                    ; D86C
    STA $0607                   ; D86E
    LDA #$00                    ; D871
    STA $0614                   ; D873
    STA $0615                   ; D876
    LDY #$20                    ; D879
    CLC                         ; D87B
    ROL $063A                   ; D87C
    ROL $063B                   ; D87F
    ROL $063C                   ; D882
    ROL $063D                   ; D885
LD888:
    ROL $0614                   ; D888
    ROL $0615                   ; D88B
    BCS LD8A4                   ; D88E
    LDA $0615                   ; D890
    CMP $0607                   ; D893
    BEQ LD89C                   ; D896
    BCC LD8B7                   ; D898
    BCS LD8A4                   ; D89A
LD89C:
    LDA $0614                   ; D89C
    CMP $0606                   ; D89F
    BCC LD8B7                   ; D8A2
LD8A4:
    LDA $0614                   ; D8A4
    SBC $0606                   ; D8A7
    STA $0614                   ; D8AA
    LDA $0615                   ; D8AD
    SBC $0607                   ; D8B0
    STA $0615                   ; D8B3
    SEC                         ; D8B6
LD8B7:
    ROL $063A                   ; D8B7
    ROL $063B                   ; D8BA
    ROL $063C                   ; D8BD
    ROL $063D                   ; D8C0
    DEY                         ; D8C3
    BNE LD888                   ; D8C4
    LDA #$64                    ; D8C6
    STA $0606                   ; D8C8
    LDA #$00                    ; D8CB
    STA $0612                   ; D8CD
    LDY #$10                    ; D8D0
    CLC                         ; D8D2
    ROL $063A                   ; D8D3
    ROL $063B                   ; D8D6
LD8D9:
    ROL $0612                   ; D8D9
    BCS LD8E6                   ; D8DC
    LDA $0612                   ; D8DE
    CMP $0606                   ; D8E1
    BCC LD8F0                   ; D8E4
LD8E6:
    LDA $0612                   ; D8E6
    SBC $0606                   ; D8E9
    STA $0612                   ; D8EC
    SEC                         ; D8EF
LD8F0:
    ROL $063A                   ; D8F0
    ROL $063B                   ; D8F3
    DEY                         ; D8F6
    BNE LD8D9                   ; D8F7
    LDA #$0A                    ; D8F9
    STA $0606                   ; D8FB
    LDA #$00                    ; D8FE
    STA $060A                   ; D900
    LDY #$10                    ; D903
    CLC                         ; D905
    ROL $063A                   ; D906
    ROL $063B                   ; D909
LD90C:
    ROL $060A                   ; D90C
    BCS LD919                   ; D90F
    LDA $060A                   ; D911
    CMP $0606                   ; D914
    BCC LD923                   ; D917
LD919:
    LDA $060A                   ; D919
    SBC $0606                   ; D91C
    STA $060A                   ; D91F
    SEC                         ; D922
LD923:
    ROL $063A                   ; D923
    ROL $063B                   ; D926
    DEY                         ; D929
    BNE LD90C                   ; D92A
    LDX $063A                   ; D92C
    LDA #$48                    ; D92F
    LDY #$00                    ; D931
    JSR QueueDigitTile          ; D933
    JSR EndFrame                ; D936
    LDX $060A                   ; D939
    LDA #$49                    ; D93C
    LDY #$00                    ; D93E
    JSR QueueDigitTile          ; D940
    LDA #$0A                    ; D943
    STA $0606                   ; D945
    LDA #$00                    ; D948
    STA $0608                   ; D94A
    LDY #$10                    ; D94D
    CLC                         ; D94F
    ROL $0612                   ; D950
    ROL $0613                   ; D953
LD956:
    ROL $0608                   ; D956
    BCS LD963                   ; D959
    LDA $0608                   ; D95B
    CMP $0606                   ; D95E
    BCC LD96D                   ; D961
LD963:
    LDA $0608                   ; D963
    SBC $0606                   ; D966
    STA $0608                   ; D969
    SEC                         ; D96C
LD96D:
    ROL $0612                   ; D96D
    ROL $0613                   ; D970
    DEY                         ; D973
    BNE LD956                   ; D974
    LDX $0612                   ; D976
    LDA #$4A                    ; D979
    LDY #$00                    ; D97B
    JSR QueueDigitTile          ; D97D
    LDX $0608                   ; D980
    LDA #$4B                    ; D983
    LDY #$00                    ; D985
    JSR QueueDigitTile          ; D987
    JSR EndFrame                ; D98A
    LDA #$64                    ; D98D
    STA $0606                   ; D98F
    LDA #$00                    ; D992
    STA $0612                   ; D994
    LDY #$10                    ; D997
    CLC                         ; D999
    ROL $0614                   ; D99A
    ROL $0615                   ; D99D
LD9A0:
    ROL $0612                   ; D9A0
    BCS LD9AD                   ; D9A3
    LDA $0612                   ; D9A5
    CMP $0606                   ; D9A8
    BCC LD9B7                   ; D9AB
LD9AD:
    LDA $0612                   ; D9AD
    SBC $0606                   ; D9B0
    STA $0612                   ; D9B3
    SEC                         ; D9B6
LD9B7:
    ROL $0614                   ; D9B7
    ROL $0615                   ; D9BA
    DEY                         ; D9BD
    BNE LD9A0                   ; D9BE
    LDA #$0A                    ; D9C0
    STA $0606                   ; D9C2
    LDA #$00                    ; D9C5
    STA $060A                   ; D9C7
    LDY #$10                    ; D9CA
    CLC                         ; D9CC
    ROL $0614                   ; D9CD
    ROL $0615                   ; D9D0
LD9D3:
    ROL $060A                   ; D9D3
    BCS LD9E0                   ; D9D6
    LDA $060A                   ; D9D8
    CMP $0606                   ; D9DB
    BCC LD9EA                   ; D9DE
LD9E0:
    LDA $060A                   ; D9E0
    SBC $0606                   ; D9E3
    STA $060A                   ; D9E6
    SEC                         ; D9E9
LD9EA:
    ROL $0614                   ; D9EA
    ROL $0615                   ; D9ED
    DEY                         ; D9F0
    BNE LD9D3                   ; D9F1
    LDX $0614                   ; D9F3
    LDA #$4C                    ; D9F6
    LDY #$00                    ; D9F8
    JSR QueueDigitTile          ; D9FA
    LDX $060A                   ; D9FD
    LDA #$4D                    ; DA00
    LDY #$00                    ; DA02
    JSR QueueDigitTile          ; DA04
    LDA #$0A                    ; DA07
    STA $0606                   ; DA09
    LDA #$00                    ; DA0C
    STA $0608                   ; DA0E
    LDY #$10                    ; DA11
    CLC                         ; DA13
    ROL $0612                   ; DA14
    ROL $0613                   ; DA17
LDA1A:
    ROL $0608                   ; DA1A
    BCS LDA27                   ; DA1D
    LDA $0608                   ; DA1F
    CMP $0606                   ; DA22
    BCC LDA31                   ; DA25
LDA27:
    LDA $0608                   ; DA27
    SBC $0606                   ; DA2A
    STA $0608                   ; DA2D
    SEC                         ; DA30
LDA31:
    ROL $0612                   ; DA31
    ROL $0613                   ; DA34
    DEY                         ; DA37
    BNE LDA1A                   ; DA38
    LDX $0612                   ; DA3A
    LDA #$4E                    ; DA3D
    LDY #$00                    ; DA3F
    JSR QueueDigitTile          ; DA41
    JSR EndFrame                ; DA44
    LDX $0608                   ; DA47
    LDA #$4F                    ; DA4A
    LDY #$00                    ; DA4C
    JSR QueueDigitTile          ; DA4E
    RTS                         ; DA51
QueueDigitTile:
; X = digit, A/Y = screen offset low/high: one tile from table $DC5C via QueueScreenBlock
    STA $0602                   ; DA52
    LDA #$00                    ; DA55
    STA $0603                   ; DA57
    LDA LDC5C,X                 ; DA5A
    STA $04                     ; DA5D
    LDA #$00                    ; DA5F
    STA $05                     ; DA61
    LDA $0602                   ; DA63
    STA $02                     ; DA66
    TYA                         ; DA68
    STA $03                     ; DA69
    LDA #$01                    ; DA6B
    STA $06                     ; DA6D
    STA $07                     ; DA6F
    JSR QueueScreenBlock        ; DA71
    RTS                         ; DA74
FindOpponentInBracket:
; first bracket entry with a character ($0700) at the round of entry 1 ($0710): round $0624, character $0642, entry $0676
    LDX #$01                    ; DA75
    LDA $0710,X                 ; DA77
    STA $062E                   ; DA7A
    LDA #$FF                    ; DA7D
    STA $0604                   ; DA7F
LDA82:
    CLC                         ; DA82
    INC $0604                   ; DA83
    LDX $0604                   ; DA86
    LDA $0700,X                 ; DA89
    BEQ LDAAB                   ; DA8C
    LDA $0710,X                 ; DA8E
    CMP $062E                   ; DA91
    BNE LDAAB                   ; DA94
    LDA $0710,X                 ; DA96
    STA $0624                   ; DA99
    LDA $0700,X                 ; DA9C
    STA $0642                   ; DA9F
    LDA $0604                   ; DAA2
    STA $0676                   ; DAA5
    JMP LDAB2                   ; DAA8
LDAAB:
    LDA $0604                   ; DAAB
    CMP #$0F                    ; DAAE
    BCC LDA82                   ; DAB0
LDAB2:
    RTS                         ; DAB2
DrawBracket:
; queues the 2x2 block of each of the 16 bracket entries at a place set by its round $0710; flashes via $0622
    LDA #$FF                    ; DAB3
    STA $0604                   ; DAB5
LDAB8:
    CLC                         ; DAB8
    INC $0604                   ; DAB9
    LDX $0604                   ; DABC
    LDA $0700,X                 ; DABF
    STA $061E                   ; DAC2
    ASL A                       ; DAC5
    STA $0620                   ; DAC6
    LDA $0622                   ; DAC9
    BNE LDAD7                   ; DACC
    LDA $0620                   ; DACE
    CLC                         ; DAD1
    ADC #$0A                    ; DAD2
    STA $0620                   ; DAD4
LDAD7:
    LDA $0710,X                 ; DAD7
    CMP #$00                    ; DADA
    BNE LDAFA                   ; DADC
    LDA $0620                   ; DADE
    STA $04                     ; DAE1
    LDA #$00                    ; DAE3
    STA $05                     ; DAE5
    LDA $0604                   ; DAE7
    ASL A                       ; DAEA
    STA $02                     ; DAEB
    LDA #$03                    ; DAED
    STA $03                     ; DAEF
    LDA #$02                    ; DAF1
    STA $06                     ; DAF3
    STA $07                     ; DAF5
    JMP LDB5E                   ; DAF7
LDAFA:
    CMP #$01                    ; DAFA
    BNE LDB1D                   ; DAFC
    LDA $0620                   ; DAFE
    STA $04                     ; DB01
    LDA #$00                    ; DB03
    STA $05                     ; DB05
    LDA $0604                   ; DB07
    AND #$FE                    ; DB0A
    ASL A                       ; DB0C
    CLC                         ; DB0D
    ADC #$81                    ; DB0E
    STA $02                     ; DB10
    LDA #$02                    ; DB12
    STA $03                     ; DB14
    STA $06                     ; DB16
    STA $07                     ; DB18
    JMP LDB5E                   ; DB1A
LDB1D:
    CMP #$02                    ; DB1D
    BNE LDB40                   ; DB1F
    LDA $0620                   ; DB21
    STA $04                     ; DB24
    LDA #$00                    ; DB26
    STA $05                     ; DB28
    LDA $0604                   ; DB2A
    AND #$FC                    ; DB2D
    ASL A                       ; DB2F
    CLC                         ; DB30
    ADC #$03                    ; DB31
    STA $02                     ; DB33
    LDA #$02                    ; DB35
    STA $03                     ; DB37
    STA $06                     ; DB39
    STA $07                     ; DB3B
    JMP LDB5E                   ; DB3D
LDB40:
    LDA $0620                   ; DB40
    STA $04                     ; DB43
    LDA #$00                    ; DB45
    STA $05                     ; DB47
    LDA $0604                   ; DB49
    AND #$F8                    ; DB4C
    ASL A                       ; DB4E
    CLC                         ; DB4F
    ADC #$67                    ; DB50
    STA $02                     ; DB52
    LDA #$01                    ; DB54
    STA $03                     ; DB56
    LDA #$02                    ; DB58
    STA $06                     ; DB5A
    STA $07                     ; DB5C
LDB5E:
    LDA $061E                   ; DB5E
    BEQ LDB6B                   ; DB61
    LDA $0604                   ; DB63
    CMP $0676                   ; DB66
    BNE LDB91                   ; DB69
LDB6B:
    LDA #$04                    ; DB6B
    SEC                         ; DB6D
    SBC $0608                   ; DB6E
    ASL A                       ; DB71
    ASL A                       ; DB72
    ASL A                       ; DB73
    ASL A                       ; DB74
    ASL A                       ; DB75
    STA $0602                   ; DB76
    LDA $02                     ; DB79
    SEC                         ; DB7B
    SBC $0602                   ; DB7C
    STA $02                     ; DB7F
    LDA $03                     ; DB81
    SBC #$00                    ; DB83
    STA $03                     ; DB85
    LDA $0608                   ; DB87
    CMP #$04                    ; DB8A
    BEQ LDB91                   ; DB8C
    CLC                         ; DB8E
    INC $07                     ; DB8F
LDB91:
    JSR QueueScreenBlock        ; DB91
    LDA $0604                   ; DB94
    AND #$03                    ; DB97
    BNE LDB9E                   ; DB99
    JSR EndFrame                ; DB9B
LDB9E:
    LDA $0604                   ; DB9E
    CMP #$0F                    ; DBA1
    BCS LDBA8                   ; DBA3
    JMP LDAB8                   ; DBA5
LDBA8:
    LDA $0622                   ; DBA8
    EOR #$01                    ; DBAB
    STA $0622                   ; DBAD
    RTS                         ; DBB0
InitBracket:
; copies the 16 characters ($DC3F) to $0700 and rounds ($DCF7) to $0710
    LDA #$FF                    ; DBB1
    STA $0604                   ; DBB3
LDBB6:
    CLC                         ; DBB6
    INC $0604                   ; DBB7
    LDX $0604                   ; DBBA
    LDA LDC3F,X                 ; DBBD
    STA $0700,X                 ; DBC0
    LDA LDCF7,X                 ; DBC3
    STA $0710,X                 ; DBC6
    LDA $0604                   ; DBC9
    CMP #$0F                    ; DBCC
    BCC LDBB6                   ; DBCE
    RTS                         ; DBD0
IncGameFrameCount:
; 16-bit counter $0600/$0601 += 1
    LDA $0600                   ; DBD1
    CLC                         ; DBD4
    ADC #$01                    ; DBD5
    STA $0600                   ; DBD7
    LDA #$00                    ; DBDA
    ADC $0601                   ; DBDC
    STA $0601                   ; DBDF
    RTS                         ; DBE2
AbsDifference:
; A = |A - Y|
    STY $0602                   ; DBE3
    CMP $0602                   ; DBE6
    BCS LDBEF                   ; DBE9
    STA $0602                   ; DBEB
    TYA                         ; DBEE
LDBEF:
    SEC                         ; DBEF
    SBC $0602                   ; DBF0
    RTS                         ; DBF3
ResetMatchState:
; clears the action and match variables, player and opponent X = $7F, clock $0638 = 60
    LDA #$00                    ; DBF4
    STA $062A                   ; DBF6
    STA $062C                   ; DBF9
    STA $0670                   ; DBFC
    STA $062E                   ; DBFF
    STA $0634                   ; DC02
    STA $065C                   ; DC05
    STA $065E                   ; DC08
    STA $0646                   ; DC0B
    STA $0648                   ; DC0E
    STA $064E                   ; DC11
    STA $0636                   ; DC14
    STA $0658                   ; DC17
    STA $065A                   ; DC1A
    STA $0662                   ; DC1D
    STA $0660                   ; DC20
    STA $0678                   ; DC23
    STA $0664                   ; DC26
    STA $0666                   ; DC29
    STA $0668                   ; DC2C
    LDA #$7F                    ; DC2F
    STA $0630                   ; DC31
    LDA #$7F                    ; DC34
    STA $0626                   ; DC36
    LDA #$3C                    ; DC39
    STA $0638                   ; DC3B
    RTS                         ; DC3E
LDC3F:
    .byte $01,$00,$01,$02,$01,$02,$03,$02,$01,$03,$02,$02,$04,$03,$04,$01
LDC4F:
    .byte $13,$48,$7F,$B6,$EB
LDC54:
    .byte $07,$06,$05,$05,$04,$03,$03,$02
LDC5C:
    .byte $48,$49,$4A,$4B,$4C,$4D,$4E,$4F,$57,$58
LDC66:
    .byte $10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$10,$1A
LDC72:
    .byte $44,$45,$46,$47,$48,$49,$4A,$4B
LDC7A:
    .byte $51,$52,$53
LDC7D:
    .byte $00,$01,$00,$01,$00,$00
LDC83:
    .byte $04,$05,$04,$05,$04,$04
LDC89:
    .byte $0C
LDC8A:
    .byte $0F
LDC8B:
    .byte $02,$03
LDC8D:
    .byte $0A,$0B
LDC8F:
    .byte $0D,$0E,$0D,$0E,$0D,$0D
LDC95:
    .byte $00,$01,$06,$07,$08,$09
LDC9B:
    .byte $10,$1D,$2A,$37,$11,$1E,$2B,$38,$10,$1D,$2A,$37,$11,$1E,$2B,$37
    .byte $10,$1D,$2A,$37,$10,$1D,$2B,$37
LDCB3:
    .byte $1A,$27,$34,$41,$1B,$28,$35,$42
LDCBB:
    .byte $12
; data region $24DCBC-$24DCDA (table): sprite tables $DCBB (8 bytes, read at $D6DC with X = $0642 - 1 + ($0626 & 8)/2, character $0642 1-4) and $DCC3 (24 bytes, read at $C4CB with X = $066E*8 + ($0600 & 8)/2 + $0642 - 1; $066E is set to 0, 1 or 2 at $C758-$C7A5)
    .byte $1F,$2C,$39,$13,$20,$2D,$3A
LDCC3:
    .byte $10,$1D,$2A,$37,$11,$1E,$2B,$38,$14,$21,$2E,$3B,$15,$22,$2F,$3C
    .byte $10,$1D,$2A,$37,$11,$1E,$2B,$38
LDCDB:
    .byte $16,$23,$30,$3D,$17,$24,$31,$3E,$18,$25,$32,$3F
LDCE7:
    .byte $19,$26,$33,$40
LDCEB:
    .byte $1C,$29,$36,$43
LDCEF:
    .addr LDCF7                 ; DCEF
    .addr LDD07                 ; DCF1
    .addr LDD17                 ; DCF3
    .addr LDD27                 ; DCF5
LDCF7:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LDD07:
; data region $24DD07-$24DD36 (table): bracket rounds for rounds 2-4: 16-byte records at $DD07/$DD17/$DD27, pointer table $DCEF entries 1-3 (LDA $DCEF,Y / $DCF0,Y at $C55C with Y = round $061C*2; $061C starts at 1 at $C145 and $C551 runs only while it is below 4), copied 16 bytes to $0710 by the loop at $C56B
    .byte $00,$01,$00,$01,$00,$01,$01,$00,$00,$01,$01,$00,$01,$00,$01,$00
LDD17:
    .byte $00,$02,$00,$01,$00,$01,$02,$00,$00,$02,$01,$00,$01,$00,$02,$00
LDD27:
    .byte $00,$03,$00,$01,$00,$01,$02,$00,$00,$02,$01,$00,$01,$00,$03,$00
LDD37:
    .byte $00
LDD38:
    .byte $00
LDD39:
    .byte $00
LDD3A:
    .byte $00
LDD3B:
    .byte $00
LDD3C:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; DD3D
    CLD                         ; DD3F
    SEI                         ; DD40
    LDX #$FF                    ; DD41
    TXS                         ; DD43
    LDA #$00                    ; DD44
    STA PPUCTRL                 ; DD46
    STA PPUMASK                 ; DD49
    STA PPUSCROLL               ; DD4C
    STA PPUSCROLL               ; DD4F
    STA VT_TIMER_IRQOFF         ; DD52
    LDA #$00                    ; DD55
    STA SND_CHN                 ; DD57
    LDA #$C0                    ; DD5A
    STA JOY2                    ; DD5C
LDD5F:
    LDA PPUSTATUS               ; DD5F
    BMI LDD5F                   ; DD62
LDD64:
    LDA PPUSTATUS               ; DD64
    BPL LDD64                   ; DD67
    LDA #$3F                    ; DD69
    STA PPUADDR                 ; DD6B
    LDA #$00                    ; DD6E
    STA PPUADDR                 ; DD70
    LDX #$00                    ; DD73
LDD75:
    LDA #$0E                    ; DD75
    STA PPUDATA                 ; DD77
    INX                         ; DD7A
    BNE LDD75                   ; DD7B
    TYA                         ; DD7D
    PHA                         ; DD7E
    LDA LDD37,Y                 ; DD7F
    PHA                         ; DD82
    LDA LDD38,Y                 ; DD83
    PHA                         ; DD86
    LDA LDD39,Y                 ; DD87
    PHA                         ; DD8A
    LDA LDD3A,Y                 ; DD8B
    PHA                         ; DD8E
    LDA LDD3B,Y                 ; DD8F
    PHA                         ; DD92
    LDA LDD3C,Y                 ; DD93
    PHA                         ; DD96
    LDX #$00                    ; DD97
LDD99:
    LDA LDDAB,X                 ; DD99
    STA $0100,X                 ; DD9C
    INX                         ; DD9F
    TXA                         ; DDA0
    CLC                         ; DDA1
    ADC #$AB                    ; DDA2
    CMP #$D7                    ; DDA4
    BNE LDD99                   ; DDA6
    JMP $0100                   ; DDA8
LDDAB:
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00
