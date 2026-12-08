; Bird Craze -- bank $166, file $2CC000-$2CDFFF, CPU $C000-$DFFF
; code 1687 bytes, CPU data 167, graphics 0, untouched 6475
.segment "BANK_166"

    .byte $06
LC001:
    .byte $03
LC002:
    .byte $C0,$01,$12,$12,$0F,$00,$FF,$00,$00,$00,$00,$0F,$C0,$22,$00,$05
    .byte $00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$38,$00,$20
    .byte $00,$27,$00,$2C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$01,$00,$19
    .byte $00,$11,$00,$3C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$31,$00,$29
    .byte $00,$39,$00,$26,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC08F:
    .byte $91
LC090:
    .byte $C0,$01,$12,$01,$80,$00,$90,$01,$90
GameMain:
; called from the reset code: video set-up (8x8 sprites), bank $0D at $A000, PlayGame, and again forever
    LDA #$48                    ; C099
    STA Reg2010_Shadow          ; C09B
    LDA #$00                    ; C09D
    STA Reg4106_Shadow          ; C09F
    JSR SetSprites8x8           ; C0A1
    LDA #$0D                    ; C0A4
    STA AddrA000Bank            ; C0A6
    JSR MapRomA000              ; C0A8
    JSR PlayGame                ; C0AB
    JMP GameMain                ; C0AE
    .byte $60
PlayGame:
; loads stage 0, CHR banks and palettes, InitGame, DrawLifeIcons, ScreenOn; each round: ShowLevelIntro, then the frame loop (sight, birds, shot, timer) until the time runs out
    LDA #$00                    ; C0B2
    STA $58                     ; C0B4
    LDA #$00                    ; C0B6
    STA $59                     ; C0B8
    LDA #$00                    ; C0BA
    JSR LoadStageNumber         ; C0BC
    LDA #$05                    ; C0BF
    STA Addr8000Bank            ; C0C1
    JSR MapRom8000              ; C0C3
    LDA #$00                    ; C0C6
    STA $00                     ; C0C8
    LDA #$00                    ; C0CA
    STA $01                     ; C0CC
    LDA #$0C                    ; C0CE
    STA $B3                     ; C0D0
    JSR SetSpriteChrBanks       ; C0D2
    LDA #$43                    ; C0D5
    STA $04                     ; C0D7
    LDA #$86                    ; C0D9
    STA $05                     ; C0DB
    JSR LoadPaletteBlocks       ; C0DD
    LDA #$00                    ; C0E0
    STA $05CD                   ; C0E2
    JSR InitGame                ; C0E5
    JSR DrawLifeIcons           ; C0E8
    JSR ScreenOn                ; C0EB
LC0EE:
    JSR ShowLevelIntro          ; C0EE
LC0F1:
    JSR JmpClrACTFun            ; C0F1
    JSR JmpBiosKeyFun           ; C0F4
    JSR UpdateSight             ; C0F7
    JSR DrawSightAndStatus      ; C0FA
    JSR UpdateBirds             ; C0FD
    JSR DrawBirds               ; C100
    JSR DrawShotEffect          ; C103
    JSR UpdateTimer             ; C106
    JSR DrawPauseSprite         ; C109
    JSR EndFrame                ; C10C
    JMP LC0F1                   ; C10F
FinishRound:
; reached when the time is 00: EndRound, StartNextRound, then back to the round intro of PlayGame
    JSR EndRound                ; C112
    JSR StartNextRound          ; C115
    JMP LC0EE                   ; C118
    .byte $20,$F6,$E4,$60
StartNextRound:
; time digits $064D/$064C = 60, bird count $064F/$0650 = 0, shot effect off; the level $060E goes up when the round was passed ($0653 = 0); target digits $0651/$0652 from two tables
    LDA #$06                    ; C11F
    STA $064D                   ; C121
    LDA #$00                    ; C124
    STA $064C                   ; C126
    STA $0650                   ; C129
    STA $064F                   ; C12C
    STA $060F                   ; C12F
    LDA $0653                   ; C132
    CMP #$00                    ; C135
    BEQ LC13C                   ; C137
    JMP LC142                   ; C139
LC13C:
    INC $060E                   ; C13C
    JMP LC179                   ; C13F
LC142:
    LDA $0653                   ; C142
    CMP #$01                    ; C145
    BEQ LC14C                   ; C147
    JMP LC14F                   ; C149
LC14C:
    JMP LC179                   ; C14C
LC14F:
; data region $2CC14F-$2CC178 (code): code reachable from executed code but not decoded: JMP at $C149, reached by BEQ fall-through at $C147
    LDA $0653                   ; C14F
    CMP #$02                    ; C152
    BEQ LC159                   ; C154
    JMP LC164                   ; C156
LC159:
    LDA #$00                    ; C159
    STA $060E                   ; C15B
    JSR DrawLifeIcons           ; C15E
    JMP LC179                   ; C161
LC164:
    LDA $0653                   ; C164
    CMP #$03                    ; C167
    BEQ LC16E                   ; C169
    JMP LC179                   ; C16B
LC16E:
    LDA #$00                    ; C16E
    STA $060E                   ; C170
    JSR DrawLifeIcons           ; C173
    JMP LC179                   ; C176
LC179:
    LDY $060E                   ; C179
    LDA LC762,Y                 ; C17C
    STA $0651                   ; C17F
    LDA LC767,Y                 ; C182
    STA $0652                   ; C185
    RTS                         ; C188
InitGame:
; clears the counters, level 0 and its target, time 60, sight at X $80, Y $78; five birds: Y from a table, frame $20, random X, delays
    LDA #$00                    ; C189
    STA $060B                   ; C18B
    STA $0607                   ; C18E
    STA $0609                   ; C191
    STA $0622                   ; C194
    STA $060D                   ; C197
    STA $0637                   ; C19A
    STA $064C                   ; C19D
    STA $064F                   ; C1A0
    STA $0650                   ; C1A3
    LDA #$00                    ; C1A6
    STA $060E                   ; C1A8
    LDY $060E                   ; C1AB
    LDA LC762,Y                 ; C1AE
    STA $0651                   ; C1B1
    LDA LC767,Y                 ; C1B4
    STA $0652                   ; C1B7
    LDA #$06                    ; C1BA
    STA $064D                   ; C1BC
    LDA #$0A                    ; C1BF
    STA $0610                   ; C1C1
    LDA #$02                    ; C1C4
    STA $0611                   ; C1C6
    LDA #$80                    ; C1C9
    STA $0608                   ; C1CB
    STA $0645                   ; C1CE
    LDA #$78                    ; C1D1
    STA $060A                   ; C1D3
    LDA #$01                    ; C1D6
    STA $0630                   ; C1D8
    STA $0632                   ; C1DB
    STA $0634                   ; C1DE
    STA $0655                   ; C1E1
    STA $0657                   ; C1E4
    STA $0659                   ; C1E7
    LDA #$00                    ; C1EA
    STA $0631                   ; C1EC
    STA $0633                   ; C1EF
    STA $0656                   ; C1F2
    STA $0658                   ; C1F5
    LDY #$00                    ; C1F8
LC1FA:
    TYA                         ; C1FA
    PHA                         ; C1FB
    LDA LC736,Y                 ; C1FC
    STA $0645,Y                 ; C1FF
    LDA $0630                   ; C202
    CMP #$01                    ; C205
    BEQ LC211                   ; C207
    LDA #$22                    ; C209
    STA $0614,Y                 ; C20B
    JMP LC216                   ; C20E
LC211:
    LDA #$20                    ; C211
    STA $0614,Y                 ; C213
LC216:
    LDA #$08                    ; C216
    STA $061B,Y                 ; C218
    JSR RandomNext              ; C21B
    LDA RandomSeed              ; C21E
    AND #$FF                    ; C220
    STA $0629,Y                 ; C222
    LDA #$0A                    ; C225
    STA $0637,Y                 ; C227
    PLA                         ; C22A
    TAY                         ; C22B
    INY                         ; C22C
    CPY #$05                    ; C22D
    BCC LC1FA                   ; C22F
    RTS                         ; C231
DrawPauseSprite:
; while paused ($060B), sprite $15 at X $80, Y $60 in the second half of each second ($064E >= $1E)
    LDA $060B                   ; C232
    BEQ LC256                   ; C235
    INC $064E                   ; C237
    LDA $064E                   ; C23A
    CMP #$3C                    ; C23D
    BCC LC246                   ; C23F
    LDA #$00                    ; C241
    STA $064E                   ; C243
LC246:
    LDA $064E                   ; C246
    CMP #$1E                    ; C249
    BCC LC256                   ; C24B
    LDA #$15                    ; C24D
    LDX #$80                    ; C24F
    LDY #$60                    ; C251
    JSR DrawSpriteAt            ; C253
LC256:
    RTS                         ; C256
ShowLevelIntro:
; for four seconds: the level sprites ($19 and $1A + level $060E at Y $45) and the sprites $13 then $14 at X $80, Y $60
    LDA #$00                    ; C257
    STA $B5                     ; C259
LC25B:
    JSR JmpClrACTFun            ; C25B
    JSR DrawSightAndStatus      ; C25E
    INC $064E                   ; C261
    LDA $064E                   ; C264
    CMP #$3C                    ; C267
    BCC LC272                   ; C269
    LDA #$00                    ; C26B
    STA $064E                   ; C26D
    INC $B5                     ; C270
LC272:
    LDA $064E                   ; C272
    CMP #$1E                    ; C275
    BCC LC294                   ; C277
    LDA $B5                     ; C279
    CMP #$03                    ; C27B
    BCC LC28B                   ; C27D
    LDA #$14                    ; C27F
    LDX #$80                    ; C281
    LDY #$60                    ; C283
    JSR DrawSpriteAt            ; C285
    JMP LC294                   ; C288
LC28B:
    LDA #$13                    ; C28B
    LDX #$80                    ; C28D
    LDY #$60                    ; C28F
    JSR DrawSpriteAt            ; C291
LC294:
    LDA #$19                    ; C294
    LDX #$80                    ; C296
    LDY #$45                    ; C298
    JSR DrawSpriteAt            ; C29A
    LDA $060E                   ; C29D
    CLC                         ; C2A0
    ADC #$1A                    ; C2A1
    LDX #$95                    ; C2A3
    LDY #$45                    ; C2A5
    JSR DrawSpriteAt            ; C2A7
    LDA $B5                     ; C2AA
    CMP #$04                    ; C2AC
    BCS LC2B6                   ; C2AE
    JSR EndFrame                ; C2B0
    JMP LC25B                   ; C2B3
LC2B6:
    RTS                         ; C2B6
CheckBirdsShot:
; for the five birds: one within 8 pixels of the sight X $0608 / Y $060A is moved to X 0, the shot effect starts at the sight ($060F, $0612/$0613) and the bird count $0650/$064F goes up by one
    LDY #$00                    ; C2B7
LC2B9:
    TYA                         ; C2B9
    PHA                         ; C2BA
    LDA $0629,Y                 ; C2BB
    STA $B5                     ; C2BE
    LDA $0645,Y                 ; C2C0
    STA $B9                     ; C2C3
    LDA $B5                     ; C2C5
    CLC                         ; C2C7
    ADC #$08                    ; C2C8
    CMP $0608                   ; C2CA
    BCC LC318                   ; C2CD
    LDA $B5                     ; C2CF
    SEC                         ; C2D1
    SBC #$08                    ; C2D2
    CMP $0608                   ; C2D4
    BCS LC318                   ; C2D7
    LDA $B9                     ; C2D9
    CLC                         ; C2DB
    ADC #$08                    ; C2DC
    CMP $060A                   ; C2DE
    BCC LC318                   ; C2E1
    LDA $B9                     ; C2E3
    SEC                         ; C2E5
    SBC #$08                    ; C2E6
    CMP $060A                   ; C2E8
    BCS LC318                   ; C2EB
    LDA #$01                    ; C2ED
    STA $060F                   ; C2EF
    LDA #$00                    ; C2F2
    STA $0629,Y                 ; C2F4
    LDA $0608                   ; C2F7
    STA $0612                   ; C2FA
    LDA $060A                   ; C2FD
    STA $0613                   ; C300
    LDA $0650                   ; C303
    CMP #$09                    ; C306
    BEQ LC310                   ; C308
    INC $0650                   ; C30A
    JMP LC318                   ; C30D
LC310:
    LDA #$00                    ; C310
    STA $0650                   ; C312
    INC $064F                   ; C315
LC318:
    PLA                         ; C318
    TAY                         ; C319
    INY                         ; C31A
    CPY #$05                    ; C31B
    BCC LC2B9                   ; C31D
    RTS                         ; C31F
DrawShotEffect:
; while $060F is set, steps the frame $0610 from $0A to $11 every 2 frames and draws it at $0612/$0613
    LDA $060F                   ; C320
    BEQ LC355                   ; C323
    DEC $0611                   ; C325
    LDA $0611                   ; C328
    BNE LC349                   ; C32B
    LDA #$02                    ; C32D
    STA $0611                   ; C32F
    INC $0610                   ; C332
    LDA $0610                   ; C335
    CMP #$12                    ; C338
    BCC LC349                   ; C33A
    LDA #$0A                    ; C33C
    STA $0610                   ; C33E
    LDA #$00                    ; C341
    STA $060F                   ; C343
    JMP LC355                   ; C346
LC349:
    LDA $0610                   ; C349
    LDX $0612                   ; C34C
    LDY $0613                   ; C34F
    JSR DrawSpriteAt            ; C352
LC355:
    RTS                         ; C355
UpdateBirds:
; unless paused: moves each of the five birds along X by its direction $0630 at the level's speed and up and down within $10 of its base Y (table); PickBirdDirection near the screen edges
    LDA $060B                   ; C356
    BEQ LC35E                   ; C359
    JMP LC42B                   ; C35B
LC35E:
    LDY #$00                    ; C35E
LC360:
    TYA                         ; C360
    PHA                         ; C361
    LDX $060E                   ; C362
    LDA $0630,Y                 ; C365
    BEQ LC384                   ; C368
    CMP #$03                    ; C36A
    BEQ LC384                   ; C36C
    LDA $0622,Y                 ; C36E
    SEC                         ; C371
    SBC LC752,X                 ; C372
    STA $0622,Y                 ; C375
    LDA $0629,Y                 ; C378
    SBC LC757,X                 ; C37B
    STA $0629,Y                 ; C37E
    JMP LC39A                   ; C381
LC384:
    LDA $0622,Y                 ; C384
    CLC                         ; C387
    ADC LC752,X                 ; C388
    STA $0622,Y                 ; C38B
    LDA $0629,Y                 ; C38E
    ADC LC757,X                 ; C391
    STA $0629,Y                 ; C394
    JMP LC39A                   ; C397
LC39A:
    LDA $0655,Y                 ; C39A
    BEQ LC3C0                   ; C39D
    LDA LC736,Y                 ; C39F
    SEC                         ; C3A2
    SBC #$10                    ; C3A3
    CMP $0645,Y                 ; C3A5
    BCS LC3E1                   ; C3A8
    LDA $063E,Y                 ; C3AA
    SEC                         ; C3AD
    SBC LC73B,X                 ; C3AE
    STA $063E,Y                 ; C3B1
    LDA $0645,Y                 ; C3B4
    SBC LC740,X                 ; C3B7
    STA $0645,Y                 ; C3BA
    JMP LC3F6                   ; C3BD
LC3C0:
    LDA LC736,Y                 ; C3C0
    CLC                         ; C3C3
    ADC #$10                    ; C3C4
    CMP $0645,Y                 ; C3C6
    BCC LC3E1                   ; C3C9
    LDA $063E,Y                 ; C3CB
    CLC                         ; C3CE
    ADC LC73B,X                 ; C3CF
    STA $063E,Y                 ; C3D2
    LDA $0645,Y                 ; C3D5
    ADC LC740,X                 ; C3D8
    STA $0645,Y                 ; C3DB
    JMP LC3F6                   ; C3DE
LC3E1:
    LDA $0655,Y                 ; C3E1
    BEQ LC3EE                   ; C3E4
    LDA #$00                    ; C3E6
    STA $0655,Y                 ; C3E8
    JMP LC3F6                   ; C3EB
LC3EE:
    LDA #$01                    ; C3EE
    STA $0655,Y                 ; C3F0
    JMP LC3F6                   ; C3F3
LC3F6:
    LDA $0637,Y                 ; C3F6
    BEQ LC407                   ; C3F9
    LDA $0637,Y                 ; C3FB
    SEC                         ; C3FE
    SBC #$01                    ; C3FF
    STA $0637,Y                 ; C401
    JMP LC421                   ; C404
LC407:
    LDA $0629,Y                 ; C407
    CMP #$FC                    ; C40A
    BCC LC414                   ; C40C
    JSR PickBirdDirection       ; C40E
    JMP LC421                   ; C411
LC414:
    LDA $0629,Y                 ; C414
    CMP #$03                    ; C417
    BCS LC421                   ; C419
    JSR PickBirdDirection       ; C41B
    JMP LC421                   ; C41E
LC421:
    PLA                         ; C421
    TAY                         ; C422
    INY                         ; C423
    CPY #$05                    ; C424
    BCS LC42B                   ; C426
    JMP LC360                   ; C428
LC42B:
    RTS                         ; C42B
PickBirdDirection:
; bird Y: random direction $0630 (0/1), turn delay $0637 = $0A, animation timer $061B = 1
    JSR RandomNext              ; C42C
    LDA RandomSeed              ; C42F
    AND #$01                    ; C431
    STA $0630,Y                 ; C433
    LDA #$0A                    ; C436
    STA $0637,Y                 ; C438
    LDA #$01                    ; C43B
    STA $061B,Y                 ; C43D
    RTS                         ; C440
DrawBirds:
; steps each bird's frame $0614 at the level's rate and draws it when its X $0629 is between 3 and $FB
    LDY #$00                    ; C441
LC443:
    TYA                         ; C443
    PHA                         ; C444
    LDA $060B                   ; C445
    BNE LC483                   ; C448
    LDA $061B,Y                 ; C44A
    SEC                         ; C44D
    SBC #$01                    ; C44E
    STA $061B,Y                 ; C450
    LDA $061B,Y                 ; C453
    BNE LC478                   ; C456
    LDX $060E                   ; C458
    LDA LC75C,X                 ; C45B
    STA $061B,Y                 ; C45E
    LDX $0630,Y                 ; C461
    LDA $0614,Y                 ; C464
    CLC                         ; C467
    ADC #$01                    ; C468
    STA $0614,Y                 ; C46A
    CMP LC747,X                 ; C46D
    BCC LC478                   ; C470
    LDA LC745,X                 ; C472
    STA $0614,Y                 ; C475
LC478:
    LDA $0629,Y                 ; C478
    CMP #$FC                    ; C47B
    BCS LC493                   ; C47D
    CMP #$03                    ; C47F
    BCC LC493                   ; C481
LC483:
    LDA $0645,Y                 ; C483
    STA $B5                     ; C486
    LDA $0614,Y                 ; C488
    LDX $0629,Y                 ; C48B
    LDY $B5                     ; C48E
    JSR DrawSpriteAt            ; C490
LC493:
    PLA                         ; C493
    TAY                         ; C494
    INY                         ; C495
    CPY #$05                    ; C496
    BCC LC443                   ; C498
    RTS                         ; C49A
UpdateSight:
; unless paused: moves the sight $0607-$060A with the d-pad (X 8-$F9, Y $0A-$A8); Start toggles the pause flag $060B; A plays sound $12 and runs CheckBirdsShot
    LDA $060B                   ; C49B
    BEQ LC4A3                   ; C49E
    JMP LC523                   ; C4A0
LC4A3:
    LDA PadHeld                 ; C4A3
    AND #$01                    ; C4A5
    BEQ LC4C3                   ; C4A7
    LDA $0607                   ; C4A9
    CLC                         ; C4AC
    ADC #$70                    ; C4AD
    STA $0607                   ; C4AF
    LDA $0608                   ; C4B2
    ADC #$02                    ; C4B5
    STA $0608                   ; C4B7
    CMP #$F9                    ; C4BA
    BCC LC4C3                   ; C4BC
    LDA #$F9                    ; C4BE
    STA $0608                   ; C4C0
LC4C3:
    LDA PadHeld                 ; C4C3
    AND #$02                    ; C4C5
    BEQ LC4E3                   ; C4C7
    LDA $0607                   ; C4C9
    SEC                         ; C4CC
    SBC #$70                    ; C4CD
    STA $0607                   ; C4CF
    LDA $0608                   ; C4D2
    SBC #$02                    ; C4D5
    STA $0608                   ; C4D7
    CMP #$08                    ; C4DA
    BCS LC4E3                   ; C4DC
    LDA #$08                    ; C4DE
    STA $0608                   ; C4E0
LC4E3:
    LDA PadHeld                 ; C4E3
    AND #$08                    ; C4E5
    BEQ LC503                   ; C4E7
    LDA $0609                   ; C4E9
    SEC                         ; C4EC
    SBC #$70                    ; C4ED
    STA $0609                   ; C4EF
    LDA $060A                   ; C4F2
    SBC #$02                    ; C4F5
    STA $060A                   ; C4F7
    CMP #$0A                    ; C4FA
    BCS LC503                   ; C4FC
    LDA #$0A                    ; C4FE
    STA $060A                   ; C500
LC503:
    LDA PadHeld                 ; C503
    AND #$04                    ; C505
    BEQ LC523                   ; C507
    LDA $0609                   ; C509
    CLC                         ; C50C
    ADC #$70                    ; C50D
    STA $0609                   ; C50F
    LDA $060A                   ; C512
    ADC #$02                    ; C515
    STA $060A                   ; C517
    CMP #$A8                    ; C51A
    BCC LC523                   ; C51C
    LDA #$A8                    ; C51E
    STA $060A                   ; C520
LC523:
    LDA PadPressed              ; C523
    AND #$10                    ; C525
    BEQ LC53B                   ; C527
    LDA $060B                   ; C529
    BEQ LC536                   ; C52C
    LDA #$00                    ; C52E
    STA $060B                   ; C530
    JMP LC53B                   ; C533
LC536:
    LDA #$01                    ; C536
    STA $060B                   ; C538
LC53B:
    LDA PadPressed              ; C53B
    AND #$80                    ; C53D
    BEQ LC549                   ; C53F
    LDA #$12                    ; C541
    STA $05CD                   ; C543
    JSR CheckBirdsShot          ; C546
LC549:
    RTS                         ; C549
DrawSightAndStatus:
; sprites: sight $18 at X $0608 / Y $060A, hunter $1F under it at Y $BB, and the time, target and bird-count digits at Y $CF (bank 5 at $8000)
    LDA #$05                    ; C54A
    STA Addr8000Bank            ; C54C
    JSR MapRom8000              ; C54E
    LDA #$18                    ; C551
    LDX $0608                   ; C553
    LDY $060A                   ; C556
    JSR DrawSpriteAt            ; C559
    LDA #$1F                    ; C55C
    LDX $0608                   ; C55E
    LDY #$BB                    ; C561
    JSR DrawSpriteAt            ; C563
    LDA $064D                   ; C566
    LDX #$E2                    ; C569
    LDY #$CF                    ; C56B
    JSR DrawSpriteAt            ; C56D
    LDA $064C                   ; C570
    LDX #$EA                    ; C573
    LDY #$CF                    ; C575
    JSR DrawSpriteAt            ; C577
    LDA $0651                   ; C57A
    LDX #$AE                    ; C57D
    LDY #$CF                    ; C57F
    JSR DrawSpriteAt            ; C581
    LDA $0652                   ; C584
    LDX #$B6                    ; C587
    LDY #$CF                    ; C589
    JSR DrawSpriteAt            ; C58B
    LDA $064F                   ; C58E
    LDX #$7E                    ; C591
    LDY #$CF                    ; C593
    JSR DrawSpriteAt            ; C595
    LDA $0650                   ; C598
    LDX #$86                    ; C59B
    LDY #$CF                    ; C59D
    JSR DrawSpriteAt            ; C59F
    RTS                         ; C5A2
EndRound:
; sight back to the middle; compares the bird count $064F/$0650 with the level's target; short of it sets $0653 and RemoveLifeIcon; shows the result sprite (table by $0653) at X $80, Y $60 for four seconds
    LDA #$80                    ; C5A3
    STA $0608                   ; C5A5
    LDA #$78                    ; C5A8
    STA $060A                   ; C5AA
    LDA #$00                    ; C5AD
    STA $0653                   ; C5AF
    STA $B5                     ; C5B2
    LDY $060E                   ; C5B4
    LDA $064F                   ; C5B7
    CMP LC762,Y                 ; C5BA
    BCS LC5C7                   ; C5BD
    LDA #$01                    ; C5BF
    STA $0653                   ; C5C1
    JMP LC5E2                   ; C5C4
LC5C7:
    LDY $060E                   ; C5C7
    LDA LC762,Y                 ; C5CA
    CMP $064F                   ; C5CD
    BNE LC5E2                   ; C5D0
    LDY $060E                   ; C5D2
    LDA $0650                   ; C5D5
    CMP LC767,Y                 ; C5D8
    BCS LC5E2                   ; C5DB
    LDA #$01                    ; C5DD
    STA $0653                   ; C5DF
LC5E2:
    LDA $0653                   ; C5E2
    BEQ LC5EA                   ; C5E5
    JSR RemoveLifeIcon          ; C5E7
LC5EA:
    JSR JmpClrACTFun            ; C5EA
    JSR DrawSightAndStatus      ; C5ED
    INC $064E                   ; C5F0
    LDA $064E                   ; C5F3
    CMP #$3C                    ; C5F6
    BCC LC607                   ; C5F8
    LDA #$00                    ; C5FA
    STA $064E                   ; C5FC
    INC $B5                     ; C5FF
    LDA $B5                     ; C601
    CMP #$04                    ; C603
    BEQ LC643                   ; C605
LC607:
    LDA $064E                   ; C607
    CMP #$1E                    ; C60A
    BCS LC63D                   ; C60C
    LDA $060D                   ; C60E
    BEQ LC61D                   ; C611
    LDA #$02                    ; C613
    STA $0653                   ; C615
    LDA #$00                    ; C618
    STA $060D                   ; C61A
LC61D:
    LDA $0653                   ; C61D
    CMP #$00                    ; C620
    BNE LC630                   ; C622
    LDA $060E                   ; C624
    CMP #$04                    ; C627
    BNE LC630                   ; C629
    LDA #$03                    ; C62B
    STA $0653                   ; C62D
LC630:
    LDY $0653                   ; C630
    LDA LC76C,Y                 ; C633
    LDX #$80                    ; C636
    LDY #$60                    ; C638
    JSR DrawSpriteAt            ; C63A
LC63D:
    JSR EndFrame                ; C63D
    JMP LC5EA                   ; C640
LC643:
    RTS                         ; C643
    .byte $60
RemoveLifeIcon:
; moves $060C back two tiles and queues the stage screen's own 2x4 block at that position (erasing the icon) through QueueScreenBlockBoth
    DEC $060C                   ; C645
    DEC $060C                   ; C648
    LDA $060C                   ; C64B
    STA $0601                   ; C64E
    LDA #$03                    ; C651
    STA $0602                   ; C653
    LDA $060C                   ; C656
    STA $0603                   ; C659
    LDA #$03                    ; C65C
    STA $0604                   ; C65E
    LDA #$02                    ; C661
    STA $0605                   ; C663
    LDA #$04                    ; C666
    STA $0606                   ; C668
    JSR QueueScreenBlockBoth    ; C66B
    LDA $060C                   ; C66E
    CMP #$06                    ; C671
    BNE LC67A                   ; C673
    LDA #$01                    ; C675
    STA $060D                   ; C677
LC67A:
    RTS                         ; C67A
DrawLifeIcons:
; three 2x4 blocks (screen offset $0400) from PPU $0306 on; $060C = the position after the last
    LDA #$06                    ; C67B
    STA $B5                     ; C67D
    LDA #$00                    ; C67F
    STA $B6                     ; C681
LC683:
    LDA #$00                    ; C683
    STA $0601                   ; C685
    LDA #$04                    ; C688
    STA $0602                   ; C68A
    LDA $B5                     ; C68D
    STA $0603                   ; C68F
    LDA #$03                    ; C692
    STA $0604                   ; C694
    LDA #$02                    ; C697
    STA $0605                   ; C699
    LDA #$04                    ; C69C
    STA $0606                   ; C69E
    JSR QueueScreenBlockBoth    ; C6A1
    INC $B6                     ; C6A4
    LDA $B6                     ; C6A6
    CMP #$03                    ; C6A8
    INC $B5                     ; C6AA
    INC $B5                     ; C6AC
    BCC LC683                   ; C6AE
    LDA $B5                     ; C6B0
    STA $060C                   ; C6B2
    RTS                         ; C6B5
QueueScreenBlockBoth:
; the block parameters $0601-$0606 to $04/$05, $02/$03, $06/$07, then QueueScreenBlock and QueueScreenBlock_2
    LDA $0601                   ; C6B6
    STA $04                     ; C6B9
    LDA $0602                   ; C6BB
    STA $05                     ; C6BE
    LDA $0603                   ; C6C0
    STA $02                     ; C6C3
    LDA $0604                   ; C6C5
    STA $03                     ; C6C8
    LDA $0605                   ; C6CA
    STA $06                     ; C6CD
    LDA $0606                   ; C6CF
    STA $07                     ; C6D2
    JSR QueueScreenBlock        ; C6D4
    LDA $0601                   ; C6D7
    STA $04                     ; C6DA
    LDA $0602                   ; C6DC
    STA $05                     ; C6DF
    LDA $0603                   ; C6E1
    STA $02                     ; C6E4
    LDA $0604                   ; C6E6
    STA $03                     ; C6E9
    LDA $0605                   ; C6EB
    STA $06                     ; C6EE
    LDA $0606                   ; C6F0
    STA $07                     ; C6F3
    JSR QueueScreenBlock_2      ; C6F5
    RTS                         ; C6F8
UpdateTimer:
; every 60 frames ($064E) counts the time digits $064C/$064D down (unless paused); at 00 jumps to FinishRound
    INC $064E                   ; C6F9
    LDA $064E                   ; C6FC
    CMP #$3C                    ; C6FF
    BCC LC72A                   ; C701
    LDA #$00                    ; C703
    STA $064E                   ; C705
    LDA $060B                   ; C708
    BNE LC72A                   ; C70B
    LDA $064C                   ; C70D
    BEQ LC718                   ; C710
    DEC $064C                   ; C712
    JMP LC72A                   ; C715
LC718:
    LDA $064D                   ; C718
    BEQ LC72A                   ; C71B
    LDA #$09                    ; C71D
    STA $064C                   ; C71F
    LDA $064D                   ; C722
    BEQ LC72A                   ; C725
    DEC $064D                   ; C727
LC72A:
    LDA $064C                   ; C72A
    ORA $064D                   ; C72D
    BNE LC735                   ; C730
    JMP FinishRound             ; C732
LC735:
    RTS                         ; C735
LC736:
    .byte $17,$37,$57,$77,$97
LC73B:
    .byte $20,$40,$60,$80,$A0
LC740:
    .byte $00,$00,$00,$00,$00
LC745:
    .byte $22,$20
LC747:
    .byte $24,$22,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12
LC752:
    .byte $00,$7F,$00,$7F,$00
LC757:
    .byte $01,$01,$02,$02,$03
LC75C:
    .byte $07,$06,$05,$04,$03,$02
LC762:
    .byte $05,$04,$03,$03,$02
LC767:
    .byte $00,$00,$05,$00,$05
LC76C:
    .incbin "baserom.bin", $2CC76C, $1894   ; 0% read by CPU
