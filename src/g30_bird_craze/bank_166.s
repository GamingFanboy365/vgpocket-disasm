; Bird Craze -- bank $166, file $2CC000-$2CDFFF, CPU $C000-$DFFF
; code 1687 bytes, CPU data 195, graphics 0, untouched 6350
.segment "BANK_166"

; data region $2CC000-$2CC000 (unused): bank number byte: the first byte of each of the module's last banks holds that bank's index in the module ($165: 5, $166: 6, $167: 7; Fungi's bank $02F holds 15 and the other games built this way do the same); no instruction or recording reads $8000/$C000/$E000 of these banks; the palette block table follows at $C001
    .byte $06
LC001:
    .addr LC003                 ; C001
LC003:
    .byte $01,$12,$12,$0F,$00,$FF,$00,$00,$00,$00
    .addr LC00F                 ; C00D
LC00F:
    .byte $22,$00,$05,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $38,$00,$20,$00,$27,$00,$2C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $01,$00,$19,$00,$11,$00,$3C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $31,$00,$29,$00,$39,$00,$26,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC08F:
; data region $2CC08F-$2CC098 (unused): map table in LoadMap's format: one pointer ($C091) and the map record it points at (map bank 1, graphics bits $12, header pointer $8001, then four bytes), read only by LoadMap ($EB3C) via LDA $C08F,Y; LoadMap is called only from $E4D8 in the routine at $E4BB, which nothing calls (no JSR/JMP or pointer to $E4BB)
    .addr LC091                 ; C08F
LC091:
    .byte $01,$12
    .addr $8001                 ; C093
    .byte $00,$90,$01,$90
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
    STA StageStartScrollY       ; C0B4
    LDA #$00                    ; C0B6
    STA StageStartScrollX       ; C0B8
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
    STA SpawnSpriteAttr         ; C0D0
    JSR SetSpriteChrBanks       ; C0D2
    LDA #<B165_8643             ; C0D5
    STA $04                     ; C0D7
    LDA #>B165_8643             ; C0D9
    STA $05                     ; C0DB
    JSR LoadPaletteBlocks       ; C0DD
    LDA #$00                    ; C0E0
    STA SndRequest              ; C0E2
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
LC100:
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
; data region $2CC11B-$2CC11E (unused): code: JSR ScreenOff ($E4F6) / RTS after FinishRound's JMP; no JSR/JMP or pointer to $C11B in the module's banks
    .byte $20,$F6,$E4,$60
StartNextRound:
; time digits $064D/$064C = 60, bird count $064F/$0650 = 0, shot effect off; the level $060E goes up when the round was passed ($0653 = 0); target digits $0651/$0652 from two tables
    LDA #$06                    ; C11F
    STA TimeDigits+1            ; C121
    LDA #$00                    ; C124
    STA TimeDigits              ; C126
    STA BirdCountUnits          ; C129
    STA BirdCountTens           ; C12C
    STA ShotActive              ; C12F
    LDA RoundResult             ; C132
    CMP #$00                    ; C135
    BEQ LC13C                   ; C137
    JMP LC142                   ; C139
LC13C:
    INC Level                   ; C13C
    JMP LC179                   ; C13F
LC142:
    LDA RoundResult             ; C142
    CMP #$01                    ; C145
    BEQ LC14C                   ; C147
    JMP LC14F                   ; C149
LC14C:
    JMP LC179                   ; C14C
LC14F:
    LDA RoundResult             ; C14F
    CMP #$02                    ; C152
    BEQ LC159                   ; C154
    JMP LC164                   ; C156
LC159:
    LDA #$00                    ; C159
    STA Level                   ; C15B
    JSR DrawLifeIcons           ; C15E
    JMP LC179                   ; C161
LC164:
    LDA RoundResult             ; C164
    CMP #$03                    ; C167
    BEQ LC16E                   ; C169
    JMP LC179                   ; C16B
LC16E:
    LDA #$00                    ; C16E
    STA Level                   ; C170
    JSR DrawLifeIcons           ; C173
    JMP LC179                   ; C176
LC179:
    LDY Level                   ; C179
    LDA LC762,Y                 ; C17C
    STA TargetTens              ; C17F
    LDA LC767,Y                 ; C182
    STA TargetUnits             ; C185
    RTS                         ; C188
InitGame:
; clears the counters, level 0 and its target, time 60, sight at X $80, Y $78; five birds: Y from a table, frame $20, random X, delays
    LDA #$00                    ; C189
    STA Paused                  ; C18B
LC18E:
    STA SightXFrac              ; C18E
    STA SightYFrac              ; C191
    STA BirdXFrac               ; C194
    STA OutOfLives              ; C197
    STA BirdTurnDelay           ; C19A
    STA TimeDigits              ; C19D
    STA BirdCountTens           ; C1A0
    STA BirdCountUnits          ; C1A3
    LDA #$00                    ; C1A6
    STA Level                   ; C1A8
    LDY Level                   ; C1AB
    LDA LC762,Y                 ; C1AE
    STA TargetTens              ; C1B1
    LDA LC767,Y                 ; C1B4
    STA TargetUnits             ; C1B7
    LDA #$06                    ; C1BA
    STA TimeDigits+1            ; C1BC
    LDA #$0A                    ; C1BF
    STA ShotFrame               ; C1C1
    LDA #$02                    ; C1C4
    STA ShotFrameDelay          ; C1C6
    LDA #$80                    ; C1C9
    STA SightX                  ; C1CB
    STA BirdY                   ; C1CE
    LDA #$78                    ; C1D1
    STA SightY                  ; C1D3
    LDA #$01                    ; C1D6
    STA BirdDirection           ; C1D8
    STA BirdDirection+2         ; C1DB
    STA BirdDirection+4         ; C1DE
    STA BirdYDirection          ; C1E1
    STA BirdYDirection+2        ; C1E4
    STA BirdYDirection+4        ; C1E7
    LDA #$00                    ; C1EA
    STA BirdDirection+1         ; C1EC
    STA BirdDirection+3         ; C1EF
    STA BirdYDirection+1        ; C1F2
    STA BirdYDirection+3        ; C1F5
    LDY #$00                    ; C1F8
LC1FA:
    TYA                         ; C1FA
    PHA                         ; C1FB
    LDA LC736,Y                 ; C1FC
    STA BirdY,Y                 ; C1FF
    LDA BirdDirection           ; C202
    CMP #$01                    ; C205
    BEQ LC211                   ; C207
    LDA #$22                    ; C209
    STA BirdFrame,Y             ; C20B
    JMP LC216                   ; C20E
LC211:
    LDA #$20                    ; C211
    STA BirdFrame,Y             ; C213
LC216:
    LDA #$08                    ; C216
    STA BirdFrameTimer,Y        ; C218
    JSR RandomNext              ; C21B
    LDA RandomSeed              ; C21E
    AND #$FF                    ; C220
    STA BirdX,Y                 ; C222
    LDA #$0A                    ; C225
    STA BirdTurnDelay,Y         ; C227
    PLA                         ; C22A
    TAY                         ; C22B
    INY                         ; C22C
    CPY #$05                    ; C22D
    BCC LC1FA                   ; C22F
    RTS                         ; C231
DrawPauseSprite:
; while paused ($060B), sprite $15 at X $80, Y $60 in the second half of each second ($064E >= $1E)
    LDA Paused                  ; C232
    BEQ LC256                   ; C235
    INC FrameTick               ; C237
    LDA FrameTick               ; C23A
    CMP #$3C                    ; C23D
    BCC LC246                   ; C23F
    LDA #$00                    ; C241
    STA FrameTick               ; C243
LC246:
    LDA FrameTick               ; C246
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
    STA LoopTemp                ; C259
LC25B:
    JSR JmpClrACTFun            ; C25B
    JSR DrawSightAndStatus      ; C25E
    INC FrameTick               ; C261
    LDA FrameTick               ; C264
    CMP #$3C                    ; C267
    BCC LC272                   ; C269
    LDA #$00                    ; C26B
    STA FrameTick               ; C26D
    INC LoopTemp                ; C270
LC272:
    LDA FrameTick               ; C272
    CMP #$1E                    ; C275
    BCC LC294                   ; C277
    LDA LoopTemp                ; C279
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
    LDA Level                   ; C29D
    CLC                         ; C2A0
    ADC #$1A                    ; C2A1
    LDX #$95                    ; C2A3
    LDY #$45                    ; C2A5
    JSR DrawSpriteAt            ; C2A7
    LDA LoopTemp                ; C2AA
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
    LDA BirdX,Y                 ; C2BB
    STA LoopTemp                ; C2BE
    LDA BirdY,Y                 ; C2C0
    STA BirdYTemp               ; C2C3
    LDA LoopTemp                ; C2C5
    CLC                         ; C2C7
    ADC #$08                    ; C2C8
    CMP SightX                  ; C2CA
    BCC LC318                   ; C2CD
    LDA LoopTemp                ; C2CF
    SEC                         ; C2D1
    SBC #$08                    ; C2D2
    CMP SightX                  ; C2D4
    BCS LC318                   ; C2D7
    LDA BirdYTemp               ; C2D9
    CLC                         ; C2DB
    ADC #$08                    ; C2DC
    CMP SightY                  ; C2DE
    BCC LC318                   ; C2E1
    LDA BirdYTemp               ; C2E3
    SEC                         ; C2E5
    SBC #$08                    ; C2E6
    CMP SightY                  ; C2E8
    BCS LC318                   ; C2EB
    LDA #$01                    ; C2ED
    STA ShotActive              ; C2EF
    LDA #$00                    ; C2F2
    STA BirdX,Y                 ; C2F4
    LDA SightX                  ; C2F7
    STA ShotX                   ; C2FA
    LDA SightY                  ; C2FD
    STA ShotY                   ; C300
    LDA BirdCountUnits          ; C303
    CMP #$09                    ; C306
    BEQ LC310                   ; C308
    INC BirdCountUnits          ; C30A
    JMP LC318                   ; C30D
LC310:
    LDA #$00                    ; C310
    STA BirdCountUnits          ; C312
    INC BirdCountTens           ; C315
LC318:
    PLA                         ; C318
    TAY                         ; C319
    INY                         ; C31A
    CPY #$05                    ; C31B
    BCC LC2B9                   ; C31D
    RTS                         ; C31F
DrawShotEffect:
; while $060F is set, steps the frame $0610 from $0A to $11 every 2 frames and draws it at $0612/$0613
    LDA ShotActive              ; C320
    BEQ LC355                   ; C323
    DEC ShotFrameDelay          ; C325
    LDA ShotFrameDelay          ; C328
    BNE LC349                   ; C32B
    LDA #$02                    ; C32D
    STA ShotFrameDelay          ; C32F
    INC ShotFrame               ; C332
    LDA ShotFrame               ; C335
    CMP #$12                    ; C338
    BCC LC349                   ; C33A
    LDA #$0A                    ; C33C
    STA ShotFrame               ; C33E
    LDA #$00                    ; C341
    STA ShotActive              ; C343
    JMP LC355                   ; C346
LC349:
    LDA ShotFrame               ; C349
    LDX ShotX                   ; C34C
    LDY ShotY                   ; C34F
    JSR DrawSpriteAt            ; C352
LC355:
    RTS                         ; C355
UpdateBirds:
; unless paused: moves each of the five birds along X by its direction $0630 at the level's speed and up and down within $10 of its base Y (table); PickBirdDirection near the screen edges
    LDA Paused                  ; C356
    BEQ LC35E                   ; C359
    JMP LC42B                   ; C35B
LC35E:
    LDY #$00                    ; C35E
LC360:
    TYA                         ; C360
    PHA                         ; C361
    LDX Level                   ; C362
    LDA BirdDirection,Y         ; C365
    BEQ LC384                   ; C368
    CMP #$03                    ; C36A
    BEQ LC384                   ; C36C
    LDA BirdXFrac,Y             ; C36E
    SEC                         ; C371
    SBC LC752,X                 ; C372
    STA BirdXFrac,Y             ; C375
    LDA BirdX,Y                 ; C378
    SBC LC757,X                 ; C37B
    STA BirdX,Y                 ; C37E
    JMP LC39A                   ; C381
LC384:
    LDA BirdXFrac,Y             ; C384
    CLC                         ; C387
    ADC LC752,X                 ; C388
    STA BirdXFrac,Y             ; C38B
    LDA BirdX,Y                 ; C38E
    ADC LC757,X                 ; C391
    STA BirdX,Y                 ; C394
    JMP LC39A                   ; C397
LC39A:
    LDA BirdYDirection,Y        ; C39A
    BEQ LC3C0                   ; C39D
    LDA LC736,Y                 ; C39F
    SEC                         ; C3A2
    SBC #$10                    ; C3A3
    CMP BirdY,Y                 ; C3A5
    BCS LC3E1                   ; C3A8
    LDA BirdYFrac,Y             ; C3AA
    SEC                         ; C3AD
    SBC LC73B,X                 ; C3AE
    STA BirdYFrac,Y             ; C3B1
    LDA BirdY,Y                 ; C3B4
    SBC LC740,X                 ; C3B7
    STA BirdY,Y                 ; C3BA
    JMP LC3F6                   ; C3BD
LC3C0:
    LDA LC736,Y                 ; C3C0
    CLC                         ; C3C3
    ADC #$10                    ; C3C4
    CMP BirdY,Y                 ; C3C6
    BCC LC3E1                   ; C3C9
    LDA BirdYFrac,Y             ; C3CB
    CLC                         ; C3CE
    ADC LC73B,X                 ; C3CF
    STA BirdYFrac,Y             ; C3D2
    LDA BirdY,Y                 ; C3D5
    ADC LC740,X                 ; C3D8
    STA BirdY,Y                 ; C3DB
    JMP LC3F6                   ; C3DE
LC3E1:
    LDA BirdYDirection,Y        ; C3E1
    BEQ LC3EE                   ; C3E4
    LDA #$00                    ; C3E6
    STA BirdYDirection,Y        ; C3E8
    JMP LC3F6                   ; C3EB
LC3EE:
    LDA #$01                    ; C3EE
    STA BirdYDirection,Y        ; C3F0
    JMP LC3F6                   ; C3F3
LC3F6:
    LDA BirdTurnDelay,Y         ; C3F6
    BEQ LC407                   ; C3F9
    LDA BirdTurnDelay,Y         ; C3FB
    SEC                         ; C3FE
    SBC #$01                    ; C3FF
    STA BirdTurnDelay,Y         ; C401
    JMP LC421                   ; C404
LC407:
    LDA BirdX,Y                 ; C407
    CMP #$FC                    ; C40A
    BCC LC414                   ; C40C
    JSR PickBirdDirection       ; C40E
    JMP LC421                   ; C411
LC414:
    LDA BirdX,Y                 ; C414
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
    STA BirdDirection,Y         ; C433
    LDA #$0A                    ; C436
    STA BirdTurnDelay,Y         ; C438
    LDA #$01                    ; C43B
    STA BirdFrameTimer,Y        ; C43D
    RTS                         ; C440
DrawBirds:
; steps each bird's frame $0614 at the level's rate and draws it when its X $0629 is between 3 and $FB
    LDY #$00                    ; C441
LC443:
    TYA                         ; C443
    PHA                         ; C444
    LDA Paused                  ; C445
    BNE LC483                   ; C448
    LDA BirdFrameTimer,Y        ; C44A
    SEC                         ; C44D
    SBC #$01                    ; C44E
    STA BirdFrameTimer,Y        ; C450
    LDA BirdFrameTimer,Y        ; C453
    BNE LC478                   ; C456
    LDX Level                   ; C458
    LDA LC75C,X                 ; C45B
    STA BirdFrameTimer,Y        ; C45E
    LDX BirdDirection,Y         ; C461
    LDA BirdFrame,Y             ; C464
    CLC                         ; C467
    ADC #$01                    ; C468
    STA BirdFrame,Y             ; C46A
    CMP LC747,X                 ; C46D
    BCC LC478                   ; C470
    LDA LC745,X                 ; C472
    STA BirdFrame,Y             ; C475
LC478:
    LDA BirdX,Y                 ; C478
    CMP #$FC                    ; C47B
    BCS LC493                   ; C47D
    CMP #$03                    ; C47F
    BCC LC493                   ; C481
LC483:
    LDA BirdY,Y                 ; C483
    STA LoopTemp                ; C486
    LDA BirdFrame,Y             ; C488
    LDX BirdX,Y                 ; C48B
    LDY LoopTemp                ; C48E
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
    LDA Paused                  ; C49B
    BEQ LC4A3                   ; C49E
    JMP LC523                   ; C4A0
LC4A3:
    LDA PadHeld                 ; C4A3
    AND #$01                    ; C4A5
    BEQ LC4C3                   ; C4A7
    LDA SightXFrac              ; C4A9
    CLC                         ; C4AC
    ADC #$70                    ; C4AD
    STA SightXFrac              ; C4AF
    LDA SightX                  ; C4B2
    ADC #$02                    ; C4B5
    STA SightX                  ; C4B7
    CMP #$F9                    ; C4BA
    BCC LC4C3                   ; C4BC
    LDA #$F9                    ; C4BE
    STA SightX                  ; C4C0
LC4C3:
    LDA PadHeld                 ; C4C3
    AND #$02                    ; C4C5
    BEQ LC4E3                   ; C4C7
    LDA SightXFrac              ; C4C9
    SEC                         ; C4CC
    SBC #$70                    ; C4CD
    STA SightXFrac              ; C4CF
    LDA SightX                  ; C4D2
    SBC #$02                    ; C4D5
    STA SightX                  ; C4D7
    CMP #$08                    ; C4DA
    BCS LC4E3                   ; C4DC
    LDA #$08                    ; C4DE
    STA SightX                  ; C4E0
LC4E3:
    LDA PadHeld                 ; C4E3
    AND #$08                    ; C4E5
    BEQ LC503                   ; C4E7
    LDA SightYFrac              ; C4E9
    SEC                         ; C4EC
    SBC #$70                    ; C4ED
    STA SightYFrac              ; C4EF
    LDA SightY                  ; C4F2
    SBC #$02                    ; C4F5
    STA SightY                  ; C4F7
    CMP #$0A                    ; C4FA
    BCS LC503                   ; C4FC
    LDA #$0A                    ; C4FE
    STA SightY                  ; C500
LC503:
    LDA PadHeld                 ; C503
    AND #$04                    ; C505
    BEQ LC523                   ; C507
    LDA SightYFrac              ; C509
    CLC                         ; C50C
    ADC #$70                    ; C50D
    STA SightYFrac              ; C50F
    LDA SightY                  ; C512
    ADC #$02                    ; C515
    STA SightY                  ; C517
    CMP #$A8                    ; C51A
    BCC LC523                   ; C51C
    LDA #$A8                    ; C51E
    STA SightY                  ; C520
LC523:
    LDA PadPressed              ; C523
    AND #$10                    ; C525
    BEQ LC53B                   ; C527
    LDA Paused                  ; C529
    BEQ LC536                   ; C52C
    LDA #$00                    ; C52E
    STA Paused                  ; C530
    JMP LC53B                   ; C533
LC536:
    LDA #$01                    ; C536
    STA Paused                  ; C538
LC53B:
    LDA PadPressed              ; C53B
    AND #$80                    ; C53D
    BEQ LC549                   ; C53F
    LDA #$12                    ; C541
    STA SndRequest              ; C543
    JSR CheckBirdsShot          ; C546
LC549:
    RTS                         ; C549
DrawSightAndStatus:
; sprites: sight $18 at X $0608 / Y $060A, hunter $1F under it at Y $BB, and the time, target and bird-count digits at Y $CF (bank 5 at $8000)
    LDA #$05                    ; C54A
    STA Addr8000Bank            ; C54C
    JSR MapRom8000              ; C54E
    LDA #$18                    ; C551
    LDX SightX                  ; C553
    LDY SightY                  ; C556
    JSR DrawSpriteAt            ; C559
    LDA #$1F                    ; C55C
    LDX SightX                  ; C55E
    LDY #$BB                    ; C561
    JSR DrawSpriteAt            ; C563
    LDA TimeDigits+1            ; C566
    LDX #$E2                    ; C569
    LDY #$CF                    ; C56B
    JSR DrawSpriteAt            ; C56D
    LDA TimeDigits              ; C570
    LDX #$EA                    ; C573
    LDY #$CF                    ; C575
    JSR DrawSpriteAt            ; C577
    LDA TargetTens              ; C57A
    LDX #$AE                    ; C57D
    LDY #$CF                    ; C57F
    JSR DrawSpriteAt            ; C581
    LDA TargetUnits             ; C584
    LDX #$B6                    ; C587
    LDY #$CF                    ; C589
    JSR DrawSpriteAt            ; C58B
    LDA BirdCountTens           ; C58E
    LDX #$7E                    ; C591
    LDY #$CF                    ; C593
    JSR DrawSpriteAt            ; C595
    LDA BirdCountUnits          ; C598
    LDX #$86                    ; C59B
    LDY #$CF                    ; C59D
    JSR DrawSpriteAt            ; C59F
    RTS                         ; C5A2
EndRound:
; sight back to the middle; compares the bird count $064F/$0650 with the level's target; short of it sets $0653 and RemoveLifeIcon; shows the result sprite (table by $0653) at X $80, Y $60 for four seconds
    LDA #$80                    ; C5A3
    STA SightX                  ; C5A5
    LDA #$78                    ; C5A8
    STA SightY                  ; C5AA
    LDA #$00                    ; C5AD
    STA RoundResult             ; C5AF
    STA LoopTemp                ; C5B2
    LDY Level                   ; C5B4
    LDA BirdCountTens           ; C5B7
    CMP LC762,Y                 ; C5BA
    BCS LC5C7                   ; C5BD
    LDA #$01                    ; C5BF
    STA RoundResult             ; C5C1
    JMP LC5E2                   ; C5C4
LC5C7:
    LDY Level                   ; C5C7
    LDA LC762,Y                 ; C5CA
    CMP BirdCountTens           ; C5CD
    BNE LC5E2                   ; C5D0
    LDY Level                   ; C5D2
    LDA BirdCountUnits          ; C5D5
    CMP LC767,Y                 ; C5D8
    BCS LC5E2                   ; C5DB
    LDA #$01                    ; C5DD
    STA RoundResult             ; C5DF
LC5E2:
    LDA RoundResult             ; C5E2
    BEQ LC5EA                   ; C5E5
    JSR RemoveLifeIcon          ; C5E7
LC5EA:
    JSR JmpClrACTFun            ; C5EA
    JSR DrawSightAndStatus      ; C5ED
    INC FrameTick               ; C5F0
    LDA FrameTick               ; C5F3
    CMP #$3C                    ; C5F6
    BCC LC607                   ; C5F8
    LDA #$00                    ; C5FA
    STA FrameTick               ; C5FC
    INC LoopTemp                ; C5FF
    LDA LoopTemp                ; C601
    CMP #$04                    ; C603
    BEQ LC643                   ; C605
LC607:
    LDA FrameTick               ; C607
    CMP #$1E                    ; C60A
    BCS LC63D                   ; C60C
    LDA OutOfLives              ; C60E
    BEQ LC61D                   ; C611
    LDA #$02                    ; C613
    STA RoundResult             ; C615
    LDA #$00                    ; C618
    STA OutOfLives              ; C61A
LC61D:
    LDA RoundResult             ; C61D
    CMP #$00                    ; C620
    BNE LC630                   ; C622
    LDA Level                   ; C624
    CMP #$04                    ; C627
    BNE LC630                   ; C629
    LDA #$03                    ; C62B
    STA RoundResult             ; C62D
LC630:
    LDY RoundResult             ; C630
    LDA LC76C,Y                 ; C633
    LDX #$80                    ; C636
    LDY #$60                    ; C638
    JSR DrawSpriteAt            ; C63A
LC63D:
    JSR EndFrame                ; C63D
    JMP LC5EA                   ; C640
LC643:
    RTS                         ; C643
; data region $2CC644-$2CC644 (unused): bank 166 $C644: a lone RTS right after the RTS at $C643: nothing reaches it (it does not end the code before it, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 160-167 gives $C644); the read flag in the log is only the discarded read after the RTS at $C643; the bytes after it are decoded as code
    .byte $60
RemoveLifeIcon:
; moves $060C back two tiles and queues the stage screen's own 2x4 block at that position (erasing the icon) through QueueScreenBlockBoth
    DEC IconPosition            ; C645
    DEC IconPosition            ; C648
    LDA IconPosition            ; C64B
    STA BlockSource             ; C64E
    LDA #$03                    ; C651
    STA BlockSource+1           ; C653
    LDA IconPosition            ; C656
    STA BlockPosition           ; C659
    LDA #$03                    ; C65C
    STA BlockPosition+1         ; C65E
    LDA #$02                    ; C661
    STA BlockSize               ; C663
    LDA #$04                    ; C666
    STA BlockSize+1             ; C668
    JSR QueueScreenBlockBoth    ; C66B
    LDA IconPosition            ; C66E
    CMP #$06                    ; C671
    BNE LC67A                   ; C673
    LDA #$01                    ; C675
    STA OutOfLives              ; C677
LC67A:
    RTS                         ; C67A
DrawLifeIcons:
; three 2x4 blocks (screen offset $0400) from PPU $0306 on; $060C = the position after the last
    LDA #$06                    ; C67B
    STA LoopTemp                ; C67D
    LDA #$00                    ; C67F
    STA IconCount               ; C681
LC683:
    LDA #$00                    ; C683
    STA BlockSource             ; C685
    LDA #$04                    ; C688
    STA BlockSource+1           ; C68A
    LDA LoopTemp                ; C68D
    STA BlockPosition           ; C68F
    LDA #$03                    ; C692
    STA BlockPosition+1         ; C694
    LDA #$02                    ; C697
    STA BlockSize               ; C699
    LDA #$04                    ; C69C
    STA BlockSize+1             ; C69E
    JSR QueueScreenBlockBoth    ; C6A1
    INC IconCount               ; C6A4
    LDA IconCount               ; C6A6
    CMP #$03                    ; C6A8
    INC LoopTemp                ; C6AA
    INC LoopTemp                ; C6AC
    BCC LC683                   ; C6AE
    LDA LoopTemp                ; C6B0
    STA IconPosition            ; C6B2
    RTS                         ; C6B5
QueueScreenBlockBoth:
; the block parameters $0601-$0606 to $04/$05, $02/$03, $06/$07, then QueueScreenBlock and QueueScreenBlock_2
    LDA BlockSource             ; C6B6
    STA $04                     ; C6B9
    LDA BlockSource+1           ; C6BB
    STA $05                     ; C6BE
    LDA BlockPosition           ; C6C0
    STA $02                     ; C6C3
    LDA BlockPosition+1         ; C6C5
    STA $03                     ; C6C8
    LDA BlockSize               ; C6CA
    STA $06                     ; C6CD
    LDA BlockSize+1             ; C6CF
    STA $07                     ; C6D2
    JSR QueueScreenBlock        ; C6D4
    LDA BlockSource             ; C6D7
    STA $04                     ; C6DA
    LDA BlockSource+1           ; C6DC
    STA $05                     ; C6DF
    LDA BlockPosition           ; C6E1
    STA $02                     ; C6E4
    LDA BlockPosition+1         ; C6E6
    STA $03                     ; C6E9
    LDA BlockSize               ; C6EB
    STA $06                     ; C6EE
    LDA BlockSize+1             ; C6F0
    STA $07                     ; C6F3
    JSR QueueScreenBlock_2      ; C6F5
    RTS                         ; C6F8
UpdateTimer:
; every 60 frames ($064E) counts the time digits $064C/$064D down (unless paused); at 00 jumps to FinishRound
    INC FrameTick               ; C6F9
    LDA FrameTick               ; C6FC
    CMP #$3C                    ; C6FF
    BCC LC72A                   ; C701
    LDA #$00                    ; C703
    STA FrameTick               ; C705
    LDA Paused                  ; C708
    BNE LC72A                   ; C70B
    LDA TimeDigits              ; C70D
    BEQ LC718                   ; C710
    DEC TimeDigits              ; C712
    JMP LC72A                   ; C715
LC718:
    LDA TimeDigits+1            ; C718
    BEQ LC72A                   ; C71B
    LDA #$09                    ; C71D
    STA TimeDigits              ; C71F
    LDA TimeDigits+1            ; C722
    BEQ LC72A                   ; C725
    DEC TimeDigits+1            ; C727
LC72A:
    LDA TimeDigits              ; C72A
    ORA TimeDigits+1            ; C72D
    BNE LC735                   ; C730
    JMP FinishRound             ; C732
LC735:
    RTS                         ; C735
LC736:
; data region $2CC736-$2CC736 (table): bank 166 $C736: entry 0 ($17) of the 5-byte bird row Y table at $C736 ($17, $37, $57, $77, $97), read by LDA $C736,Y at $C1FC in the bird setup loop with Y = 0-4 (LDY #$00 at $C1F8, INY / CPY #$05 / BCC at $C22C) and by LDA $C736,Y at $C39F/$C3C0 in UpdateBirds with Y = the bird number: bird 0 reads this entry (entries 1-4 have real read flags); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $C735 sets it too; the bytes after it are read in the recordings
    .byte $17,$37,$57,$77,$97
LC73B:
    .byte $20
; data region $2CC73C-$2CC73F (table): entries 1-4 of the bird Y speed (fraction) table at $C73B, read by SBC/ADC $C73B,X at $C3AE/$C3CF with X = Level ($060E, 0-4: StartNextRound raises it, and level 4 passed sets RoundResult 3 at $C62B, which resets it)
    .byte $40,$60,$80,$A0
LC740:
    .byte $00
; data region $2CC741-$2CC744 (table): entries 1-4 of the bird Y speed (whole part) table at $C740, read by SBC/ADC $C740,X at $C3B7/$C3D8 with X = Level (0-4)
    .byte $00,$00,$00,$00
LC745:
    .byte $22,$20
LC747:
    .byte $24,$22
; data region $2CC749-$2CC751 (unused): bank 166 $C749-$C751: nine bytes counting $0A-$12 after the two 2-entry bird frame tables $C745 (first frame) and $C747 (frame limit), which DrawBirds reads with X = BirdDirection (LDA $C745,X at $C472, CMP $C747,X at $C46D); BirdDirection is only 0 or 1 (immediates 1/0 at $C1D6-$C1EF, RandomSeed AND #$01 at $C431), so they end at $C748; no other operand, word or immediate pair in the module reaches $C749-$C751, and no recording reads them
    .byte $0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12
LC752:
    .byte $00
; data region $2CC753-$2CC756 (table): entries 1-4 of the bird X speed (fraction) table at $C752, read by SBC/ADC $C752,X at $C372/$C388 with X = Level (0-4)
    .byte $7F,$00,$7F,$00
LC757:
    .byte $01
; data region $2CC758-$2CC75B (table): entries 1-4 of the bird X speed (whole part) table at $C757, read by SBC/ADC $C757,X at $C37B/$C391 with X = Level (0-4)
    .byte $01,$02,$02,$03
LC75C:
    .byte $07
; data region $2CC75D-$2CC760 (table): entries 1-4 of the bird animation delay table at $C75C, read by LDA $C75C,X at $C45B with X = Level (0-4)
    .byte $06,$05,$04,$03
; data region $2CC761-$2CC761 (unused): a sixth entry ($02) of the bird animation delay table at $C75C, continuing its descending values 7, 6, 5, 4, 3; Level never exceeds 4, so LDA $C75C,X never reads it
    .byte $02
LC762:
    .byte $05
; data region $2CC763-$2CC766 (table): entries 1-4 of the target tens table at $C762, read by LDA/CMP $C762,Y at $C17C, $C1AE, $C5BA and $C5CA with Y = Level (0-4)
    .byte $04,$03,$03,$02
LC767:
    .byte $00
; data region $2CC768-$2CC76B (table): entries 1-4 of the target units table at $C767, read by LDA/CMP $C767,Y at $C182, $C1B4 and $C5D8 with Y = Level (0-4)
    .byte $00,$05,$00,$05
LC76C:
; data region $2CC76C-$2CC76C (table): entry 0 of the round result sprite table at $C76C, read by LDA $C76C,Y at $C633 with Y = RoundResult (0-3, set at $C5AF/$C5C1/$C5DF/$C615/$C62D)
    .byte $17,$12
; data region $2CC76E-$2CC76F (table): entries 2 and 3 of the round result sprite table at $C76C (LDA $C76C,Y at $C633, Y = RoundResult 0-3)
    .byte $16,$24,$00,$00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF,$DB,$FF
    .byte $D5,$FF,$CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF,$AA,$FF
    .byte $A4,$FF,$9F,$FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF,$82,$FF,$7D,$FF
    .byte $78,$FF,$72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF,$59,$FF,$55,$FF
    .byte $50,$FF,$4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF,$37,$FF,$33,$FF
    .byte $2F,$FF,$2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF,$1C,$FF,$19,$FF
    .byte $16,$FF,$14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF,$08,$FF
    .byte $07,$FF,$05,$FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF,$01,$FF,$01,$FF
    .byte $01,$FF,$00,$FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF,$02,$FF,$03,$FF
    .byte $04,$FF,$05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF,$0D,$FF,$0F,$FF
    .byte $12,$FF,$14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF,$22,$FF,$25,$FF
    .byte $28,$FF,$2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF,$3F,$FF,$43,$FF
    .byte $47,$FF,$4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF,$63,$FF,$68,$FF
    .byte $6D,$FF,$72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF,$8D,$FF,$93,$FF
    .byte $99,$FF,$9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF,$C2,$FF
    .byte $C8,$FF,$CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF,$F4,$FF
    .byte $FA,$FF,$00,$00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00
    .byte $2B,$00,$31,$00,$38,$00,$3E,$00,$44,$00,$4A,$00,$50,$00,$56,$00
    .byte $5C,$00,$61,$00,$67,$00,$6D,$00,$73,$00,$78,$00,$7E,$00,$83,$00
    .byte $88,$00,$8E,$00,$93,$00,$98,$00,$9D,$00,$A2,$00,$A7,$00,$AB,$00
    .byte $B0,$00,$B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5,$00,$C9,$00,$CD,$00
    .byte $D1,$00,$D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1,$00,$E4,$00,$E7,$00
    .byte $EA,$00,$EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4,$00,$F6,$00,$F8,$00
    .byte $F9,$00,$FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE,$00,$FF,$00,$FF,$00
    .byte $FF,$00
; data region $2CC8F0-$2CC8F1 (unused): entry 192 ($0100) of the 256-word sine table at $C770 (word k = -256*sin(k*2*pi/256), all other entries match identified copies of the table elsewhere); nothing in this game refers to $C770 or $C970 (no word, immediate pair or operand)
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
; data region $2CC970-$2CC971 (unused): entry 0 ($0100) of the 256-word cosine table at $C970 (word k = 256*cos(k*2*pi/256), the rest match identified copies); nothing in this game refers to it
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
; data region $2CCB70-$2CCC70 (unused): arctangent table, 257 bytes: entry i = floor(atan(i/256) * 128/pi), the angle in 1/256 turns ($00-$20); the same bytes as Earth'sstarfighter's table at $8E28 (file $080E28) that its GetAimAngle ($D929) reads; nothing in this game refers to $CB70 (no word, immediate pair or operand)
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
; data region $2CCC71-$2CCCB0 (unused): two 32-byte tables that follow the arctangent table in the same block of shared math tables in eleven other games (Fungi $05DEB5, Road Race, Matching Diamonds, Globs ...): $BC down to $C4 in steps of 8 (with $04 at entry 17) and $44 up to $3C in steps of 8; nothing in this game refers to $CC71 or $CC91
    .incbin "baserom.bin", $2CCC71, $138F   ; 0% read by CPU
