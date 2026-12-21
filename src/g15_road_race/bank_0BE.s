; Road Race -- bank $0BE, file $17C000-$17DFFF, CPU $C000-$DFFF
; code 2932 bytes, CPU data 438, graphics 0, untouched 4881
.segment "BANK_0BE"

    .byte $0E
LC001:
    .addr LC005                 ; C001
    .addr LC091                 ; C003
LC005:
    .byte $00,$02,$10,$0F,$00,$02,$00,$00,$00,$00
    .addr LC011                 ; C00F
LC011:
    .byte $0E,$00,$20,$00,$0E,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC091:
    .byte $00,$12,$10,$0F,$00,$FF,$08,$00,$01,$00
    .addr LC09D                 ; C09B
LC09D:
    .byte $11,$00,$28,$00,$36,$00,$16,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$27,$00,$18,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $1D,$00,$11,$00,$06,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $2D,$00,$00,$00
LC101:
    .byte $10
LC102:
    .byte $00,$32,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC11D:
    .addr LC125                 ; C11D
    .addr LC12D                 ; C11F
    .addr LC135                 ; C121
    .addr LC13D                 ; C123
LC125:
    .byte $0B,$02
    .addr $8001                 ; C127
; data region $17C129-$17C12C (unused): bytes +4..+7 of the map record $C125 (the words $9F15 and $9F16, which point at $FF end marks: empty object lists): LoadMap reads +0..+3 only, no instruction in banks 0B0-0BF reads a map record past +3 (no LDY #4-#7 before a (zp),Y read), and the recordings, which load this map, never read them
    .byte $15,$9F,$16,$9F
LC12D:
    .byte $0B,$02
    .addr B0BB_8CFD             ; C12F
; data region $17C131-$17C134 (unused): bytes +4..+7 of the map record $C12D (the words $8CFB and $8CFC, which point at $FF end marks: empty object lists): LoadMap reads +0..+3 only, no instruction in banks 0B0-0BF reads a map record past +3 (no LDY #4-#7 before a (zp),Y read), and the recordings, which load this map, never read them
    .byte $FB,$8C,$FC,$8C
LC135:
    .byte $09,$02
    .addr $8600                 ; C137
; data region $17C139-$17C13C (unused): bytes +4..+7 of the map record $C135 (the words $93E1 and $93E2, which point at $FF end marks: empty object lists): LoadMap reads +0..+3 only, no instruction in banks 0B0-0BF reads a map record past +3 (no LDY #4-#7 before a (zp),Y read), and the recordings, which load this map, never read them
    .byte $E1,$93,$E2,$93
LC13D:
    .byte $09,$02
    .addr $93E3                 ; C13F
; data region $17C141-$17C144 (unused): bytes +4..+7 of the map record $C13D (the words $99FC and $99FD, which point at $FF end marks: empty object lists): LoadMap reads +0..+3 only, no instruction in banks 0B0-0BF reads a map record past +3 (no LDY #4-#7 before a (zp),Y read), and the recordings, which load this map, never read them
    .byte $FC,$99,$FD,$99
RunGame:
; called by the main loop, never returns: InitGame, RunTitleScreen, PlayScene, forever
    LDA #$48                    ; C145
    STA Reg2010_Shadow          ; C147
    LDA #$00                    ; C149
    STA Reg4106_Shadow          ; C14B
    JSR SetSprites8x16          ; C14D
    LDA #$0D                    ; C150
    STA AddrA000Bank            ; C152
    JSR MapRomA000              ; C154
    JSR InitGame                ; C157
    JSR RunTitleScreen          ; C15A
    JSR PlayScene               ; C15D
    JMP RunGame                 ; C160
; data region $17C163-$17C163 (unused): RTS byte after the JMP RunGame at $C160 that ends the routine before it; no branch, jump or call reaches $C163
    .byte $60
InitGame:
; scene $0602 = 0, score $074E-$0753 = 0, 3 cars ($075D), camera row $3B, digit sprite numbers $1D-$26 at $060D
    LDA #$00                    ; C164
    STA SceneNumber             ; C166
    STA CrashTimer              ; C169
    STA ScoreDigits             ; C16C
    STA ScoreDigits+1           ; C16F
    STA ScoreDigits+2           ; C172
    STA ScoreDigits+3           ; C175
    STA ScoreDigits+4           ; C178
    STA ScoreDigits+5           ; C17B
    STA CameraX                 ; C17E
    STA CameraX+1               ; C180
    STA CameraY                 ; C182
    LDA #$3B                    ; C184
    STA CameraY+1               ; C186
    LDA #$03                    ; C188
    STA LivesLeft               ; C18A
    LDX #$00                    ; C18D
    LDA #$1D                    ; C18F
LC191:
    STA DigitTiles,X            ; C191
    CLC                         ; C194
    ADC #$01                    ; C195
    INX                         ; C197
    CPX #$0A                    ; C198
    BCC LC191                   ; C19A
    RTS                         ; C19C
RunTitleScreen:
; stage 1 until A is pressed
    LDA #$00                    ; C19D
    STA StageStartScrollY       ; C19F
    STA StageStartScrollX       ; C1A1
    LDA #$01                    ; C1A3
    JSR LoadStageNumber         ; C1A5
    LDA #$0C                    ; C1A8
    STA Addr8000Bank            ; C1AA
    JSR MapRom8000              ; C1AC
    LDA #$00                    ; C1AF
    STA $00                     ; C1B1
    LDA #$00                    ; C1B3
    STA $01                     ; C1B5
    LDA #$0C                    ; C1B7
    STA SprChrSetup             ; C1B9
    JSR SetSpriteChrBanks       ; C1BB
    LDA #<B0BC_8791             ; C1BE
    STA $04                     ; C1C0
    LDA #>B0BC_8791             ; C1C2
    STA $05                     ; C1C4
    JSR LoadPaletteBlocks       ; C1C6
    JSR ScreenOn                ; C1C9
LC1CC:
    JSR JmpClrACTFun            ; C1CC
    INC TitleBlinkTimer         ; C1CF
    LDA TitleBlinkTimer         ; C1D2
    CMP #$10                    ; C1D5
    BCC LC1F2                   ; C1D7
    LDA TitleBlinkTimer         ; C1D9
    CMP #$20                    ; C1DC
    BCC LC1E5                   ; C1DE
    LDA #$00                    ; C1E0
    STA TitleBlinkTimer         ; C1E2
LC1E5:
    LDA #$0C                    ; C1E5
    STA Addr8000Bank            ; C1E7
    JSR MapRom8000              ; C1E9
    LDX #$80                    ; C1EC
    LDY #$A0                    ; C1EE
    LDA #$34                    ; C1F0
LC1F2:
    JSR JmpBiosKeyFun           ; C1F2
    LDA PadPressed              ; C1F5
    AND #$80                    ; C1F7
    BNE LC201                   ; C1F9
    JSR EndFrame                ; C1FB
    JMP LC1CC                   ; C1FE
LC201:
    JSR ScreenOff               ; C201
    RTS                         ; C204
PlayScene:
; next scene, CheckGameComplete, ShowSceneScreen, LoadSceneMap, then the per-frame game loop; restarts after a crash ($0717), next scene at the map's end ($0719), returns at game over ($0765)
    JSR RequestSoundStop        ; C205
    INC SceneNumber             ; C208
    JSR CheckGameComplete       ; C20B
    LDA GameComplete            ; C20E
    BNE LC290                   ; C211
LC213:
    JSR RequestSoundStop        ; C213
    JSR ResetCar                ; C216
    JSR ShowSceneScreen         ; C219
LC21C:
    JSR LoadSceneMap            ; C21C
    LDA #$00                    ; C21F
    STA SndRequest              ; C221
    JSR EndFrame                ; C224
LC227:
    JSR JmpClrACTFun            ; C227
    JSR JmpBiosKeyFun           ; C22A
    JSR CheckPauseButton        ; C22D
    JSR CheckCrashFinished      ; C230
    JSR CheckGameOver           ; C233
    LDA GameOver                ; C236
    BNE LC290                   ; C239
    LDA LifeLost                ; C23B
    BNE LC213                   ; C23E
    JSR CheckMapEnd             ; C240
    LDA SceneCleared            ; C243
    BNE PlayScene               ; C246
    JSR DrawSpeedometer         ; C248
    JSR ReadCarControls         ; C24B
    JSR UpdateJump              ; C24E
    JSR CountRoadObjects        ; C251
    JSR SpawnRoadObject         ; C254
    JSR SteerRoadObjects        ; C257
    JSR CheckCarCollisions      ; C25A
    JSR CheckObjectCollisions   ; C25D
    JSR MoveRoadObjectsX        ; C260
    JSR MoveCarX                ; C263
    JSR UpdateCarBumpTimer      ; C266
    JSR UpdateObjectBumpTimers  ; C269
    JSR CheckCarCrash           ; C26C
    JSR SteerObjectsByMap       ; C26F
    JSR CheckObjectsCrash       ; C272
    JSR UpdateWreckedObjects    ; C275
    JSR DrawExplosion           ; C278
    JSR UpdateCarScroll         ; C27B
    JSR MoveAndDrawRoadObjects  ; C27E
    JSR CarryScoreDigits        ; C281
    JSR BlinkMarkerSprite       ; C284
    JSR UpdateMapScrollKeepBank ; C287
    JSR EndFrame                ; C28A
    JMP LC227                   ; C28D
LC290:
    RTS                         ; C290
ResetCar:
; speed $0606 = $50, car at $7B/$B7, all 20 road objects free ($06E0 = $FF)
    LDA #$00                    ; C291
    STA LifeLost                ; C293
    STA CrashTimer              ; C296
    STA SceneCleared            ; C299
    STA MarkerVisible           ; C29C
    LDA #$50                    ; C29F
    STA CarSpeed                ; C2A1
    LDA #$FF                    ; C2A4
    STA ScrollSpeed             ; C2A6
    LDA #$7B                    ; C2A9
    STA CarX                    ; C2AB
    LDA #$B7                    ; C2AE
    STA CarY                    ; C2B0
    LDA #$00                    ; C2B3
    STA CarSprite               ; C2B5
    LDX #$00                    ; C2B8
    LDA #$FF                    ; C2BA
LC2BC:
    STA RoadObjActive,X         ; C2BC
    INX                         ; C2BF
    CPX #$14                    ; C2C0
    BCC LC2BC                   ; C2C2
    RTS                         ; C2C4
LoadSceneMap:
; camera back to the last checkpoint (GetCheckpointIndex, table $CD44), map of the scene (table $CCBA) through LoadMapNumber, property bank $94 = $0D, palettes
    JSR ScreenOff               ; C2C5
    LDA #$00                    ; C2C8
    STA CameraX                 ; C2CA
    STA CameraX+1               ; C2CC
    STA CameraY                 ; C2CE
    LDA CameraY+1               ; C2D0
    STA CheckpointRow           ; C2D2
    LDA #$05                    ; C2D5
    STA CheckpointStep          ; C2D7
    JSR GetCheckpointIndex      ; C2DA
    LDX CheckpointIndex         ; C2DD
    LDA LCD44,X                 ; C2E0
    STA CameraY+1               ; C2E3
    LDX SceneNumber             ; C2E5
    DEX                         ; C2E8
    LDA LCCBA,X                 ; C2E9
    JSR LoadMapNumber           ; C2EC
    LDA #$0D                    ; C2EF
    STA MapBlockBank            ; C2F1
    LDA #$0C                    ; C2F3
    STA Addr8000Bank            ; C2F5
    JSR MapRom8000              ; C2F7
    LDA #$00                    ; C2FA
    STA $00                     ; C2FC
    LDA #$00                    ; C2FE
    STA $01                     ; C300
    LDA #$0C                    ; C302
    STA SprChrSetup             ; C304
    JSR SetSpriteChrBanks       ; C306
    LDA #<B0BC_8791             ; C309
    STA $04                     ; C30B
    LDA #>B0BC_8791             ; C30D
    STA $05                     ; C30F
    JSR LoadPaletteBlocks       ; C311
    JSR ScreenOn                ; C314
    RTS                         ; C317
UpdateCarScroll:
; scroll speed $060B (0 to -4) from the speed band of $0606; draws the car sprite $0618 at $0619/$061A; scroll on ($87 = $80, $7E)
    LDA CarSpeed                ; C318
    CMP #$00                    ; C31B
    BEQ LC32F                   ; C31D
    CMP #$78                    ; C31F
    BCC LC337                   ; C321
    CMP #$A0                    ; C323
    BCC LC33F                   ; C325
    CMP #$C8                    ; C327
    BCC LC347                   ; C329
    CMP #$F1                    ; C32B
    BCC LC34F                   ; C32D
LC32F:
    LDA #$00                    ; C32F
    STA ScrollSpeed             ; C331
    JMP LC357                   ; C334
LC337:
    LDA #$FF                    ; C337
    STA ScrollSpeed             ; C339
    JMP LC357                   ; C33C
LC33F:
    LDA #$FE                    ; C33F
    STA ScrollSpeed             ; C341
    JMP LC357                   ; C344
LC347:
    LDA #$FD                    ; C347
    STA ScrollSpeed             ; C349
    JMP LC357                   ; C34C
LC34F:
    LDA #$FC                    ; C34F
    STA ScrollSpeed             ; C351
    JMP LC357                   ; C354
LC357:
    LDA #$0C                    ; C357
    STA Addr8000Bank            ; C359
    JSR MapRom8000              ; C35B
    LDX CarX                    ; C35E
    LDY CarY                    ; C361
    LDA CarSprite               ; C364
    JSR DrawSpriteAt            ; C367
    LDA #$80                    ; C36A
    STA MapScrollRequest        ; C36C
    LDA ScrollSpeed             ; C36E
    STA MapSpeedY               ; C371
    LDA #$00                    ; C373
    STA MapSpeedX               ; C375
    RTS                         ; C377
UpdateJump:
; A starts a jump (sound $12): car sprite 1, 2, 1 over 60 frames, then CheckJumpLanding
    LDA CrashTimer              ; C378
    BNE LC3D4                   ; C37B
    LDA CarSprite               ; C37D
    CMP #$00                    ; C380
    BNE LC397                   ; C382
    LDA PadPressed              ; C384
    AND #$80                    ; C386
    BEQ LC3D4                   ; C388
    STA $5000                   ; C38A
    LDA #$00                    ; C38D
    STA JumpTimer               ; C38F
    LDA #$12                    ; C392
    STA SndRequest              ; C394
LC397:
    INC JumpTimer               ; C397
    LDA JumpTimer               ; C39A
    CMP #$14                    ; C39D
    BCS LC3A9                   ; C39F
    LDA #$01                    ; C3A1
    STA CarSprite               ; C3A3
    JMP LC3D4                   ; C3A6
LC3A9:
    LDA JumpTimer               ; C3A9
    CMP #$28                    ; C3AC
    BCS LC3B8                   ; C3AE
    LDA #$02                    ; C3B0
    STA CarSprite               ; C3B2
    JMP LC3D4                   ; C3B5
LC3B8:
    LDA JumpTimer               ; C3B8
    CMP #$3C                    ; C3BB
    BCS LC3C7                   ; C3BD
    LDA #$01                    ; C3BF
    STA CarSprite               ; C3C1
    JMP LC3D4                   ; C3C4
LC3C7:
    LDA #$00                    ; C3C7
    STA CarSprite               ; C3C9
    LDA #$00                    ; C3CC
    STA JumpTimer               ; C3CE
    JSR CheckJumpLanding        ; C3D1
LC3D4:
    RTS                         ; C3D4
CheckJumpLanding:
; each road object within 16 pixels of the car in X and Y
    LDX #$00                    ; C3D5
LC3D7:
    LDA RoadObjActive,X         ; C3D7
    CMP #$FF                    ; C3DA
    BEQ LC40E                   ; C3DC
    LDA RoadObjY,X              ; C3DE
    STA AbsDiffA                ; C3E1
    LDA CarY                    ; C3E3
    STA AbsDiffB                ; C3E6
    JSR AbsDifference           ; C3E8
    LDA AbsDiffResult           ; C3EB
    CMP #$10                    ; C3EE
    BCS LC40E                   ; C3F0
    LDA RoadObjX,X              ; C3F2
    STA AbsDiffA                ; C3F5
    LDA CarX                    ; C3F7
    STA AbsDiffB                ; C3FA
    JSR AbsDifference           ; C3FC
    LDA AbsDiffResult           ; C3FF
    CMP #$10                    ; C402
    BCS LC40E                   ; C404
    LDA #$05                    ; C406
    STA RoadObjWreckTimer,X     ; C408
    JMP LC413                   ; C40B
LC40E:
    INX                         ; C40E
    CPX #$14                    ; C40F
    BCC LC3D7                   ; C411
LC413:
    RTS                         ; C413
ReadCarControls:
; Up accelerates, Down brakes, Left/Right set the side speed $0600 to -2/+2 inside the screen (not while bumped, $060C)
    LDA CrashTimer              ; C414
    BNE LC454                   ; C417
    LDA PadHeld                 ; C419
    AND #$08                    ; C41B
    BEQ LC422                   ; C41D
    JSR AccelerateCar           ; C41F
LC422:
    LDA PadHeld                 ; C422
    AND #$04                    ; C424
    BEQ LC42B                   ; C426
    JSR BrakeCar                ; C428
LC42B:
    LDA CarBumpTimer            ; C42B
    BNE LC454                   ; C42E
    LDA PadHeld                 ; C430
    AND #$02                    ; C432
    BEQ LC442                   ; C434
    LDA CarX                    ; C436
    CMP #$08                    ; C439
    BCC LC442                   ; C43B
    LDA #$FE                    ; C43D
    STA CarSideSpeed            ; C43F
LC442:
    LDA PadHeld                 ; C442
    AND #$01                    ; C444
    BEQ LC454                   ; C446
    LDA CarX                    ; C448
    CMP #$FD                    ; C44B
    BCS LC454                   ; C44D
    LDA #$02                    ; C44F
    STA CarSideSpeed            ; C451
LC454:
    RTS                         ; C454
AccelerateCar:
; speed $0606 + 1 up to $F0
    LDA CarSpeed                ; C455
    CMP #$F0                    ; C458
    BCS LC45F                   ; C45A
    INC CarSpeed                ; C45C
LC45F:
    RTS                         ; C45F
BrakeCar:
; speed $0606 - 1 down to $51
    LDA CarSpeed                ; C460
    CMP #$51                    ; C463
    BCC LC46A                   ; C465
    DEC CarSpeed                ; C467
LC46A:
    RTS                         ; C46A
DrawSpeedometer:
; speed $0606 in decimal as three digit sprites at Y $18 and sprite $1A (km/h)
    LDA #$00                    ; C46B
    STA SpeedDigits             ; C46D
    STA SpeedDigits+1           ; C470
    STA SpeedDigits+2           ; C473
    LDA CarSpeed                ; C476
    STA SpeedRemainder          ; C479
LC47C:
    LDA SpeedRemainder          ; C47C
    CMP #$64                    ; C47F
    BCC LC48F                   ; C481
    SEC                         ; C483
    SBC #$64                    ; C484
    STA SpeedRemainder          ; C486
    INC SpeedDigits+2           ; C489
    JMP LC47C                   ; C48C
LC48F:
    LDA SpeedRemainder          ; C48F
    CMP #$0A                    ; C492
    BCC LC4A2                   ; C494
    SEC                         ; C496
    SBC #$0A                    ; C497
    STA SpeedRemainder          ; C499
    INC SpeedDigits+1           ; C49C
    JMP LC48F                   ; C49F
LC4A2:
    LDA SpeedRemainder          ; C4A2
    STA SpeedDigits             ; C4A5
    LDA #$0C                    ; C4A8
    STA Addr8000Bank            ; C4AA
    JSR MapRom8000              ; C4AC
    LDX SpeedDigits             ; C4AF
    LDA DigitTiles,X            ; C4B2
    LDX #$19                    ; C4B5
    LDY #$18                    ; C4B7
    JSR DrawSpriteAt            ; C4B9
    LDX SpeedDigits+1           ; C4BC
    LDA DigitTiles,X            ; C4BF
    LDX #$11                    ; C4C2
    LDY #$18                    ; C4C4
    JSR DrawSpriteAt            ; C4C6
    LDX SpeedDigits+2           ; C4C9
    LDA DigitTiles,X            ; C4CC
    LDX #$09                    ; C4CF
    LDY #$18                    ; C4D1
    JSR DrawSpriteAt            ; C4D3
    LDX #$25                    ; C4D6
    LDY #$18                    ; C4D8
    LDA #$1A                    ; C4DA
    JSR DrawSpriteAt            ; C4DC
    RTS                         ; C4DF
SteerRoadObjects:
; per active object, the steering kind from the table at $CCEB: none, weave or chase
    LDA #$00                    ; C4E0
    TAY                         ; C4E2
LC4E3:
    LDX RoadObjActive,Y         ; C4E3
    CPX #$FF                    ; C4E6
    BEQ LC50B                   ; C4E8
    STX SteerSlot               ; C4EA
    LDA LCCEB,X                 ; C4ED
    CMP #$00                    ; C4F0
    BNE LC4FA                   ; C4F2
    JSR SteerObjectNone         ; C4F4
    JMP LC50B                   ; C4F7
LC4FA:
    CMP #$01                    ; C4FA
    BNE LC504                   ; C4FC
    JSR SteerObjectWeave        ; C4FE
    JMP LC50B                   ; C501
LC504:
    CMP #$02                    ; C504
    BNE LC50B                   ; C506
    JSR SteerObjectChase        ; C508
LC50B:
    INY                         ; C50B
    CPY #$14                    ; C50C
    BCC LC4E3                   ; C50E
    RTS                         ; C510
SteerObjectNone:
; RTS
    RTS                         ; C511
SteerObjectWeave:
; while it moves and is not wrecked or bumped: timer $0700,X picks the side speed $06A2,X (-1 below $40, else +1)
    LDA RoadObjSpeed,X          ; C512
    BEQ LC54C                   ; C515
    LDX SteerSlot               ; C517
    LDA RoadObjSprite,X         ; C51A
    CMP #$17                    ; C51D
    BEQ LC54C                   ; C51F
    LDA RoadObjBumpTimer,X      ; C521
    BNE LC54C                   ; C524
    INC RoadObjWeaveTimer,X     ; C526
    LDA RoadObjWeaveTimer,X     ; C529
    CMP #$40                    ; C52C
    BCS LC538                   ; C52E
    LDA #$FF                    ; C530
    STA RoadObjSideSpeed,X      ; C532
    JMP LC54C                   ; C535
LC538:
    CMP #$80                    ; C538
    BCC LC544                   ; C53A
    LDA #$00                    ; C53C
    LDX SteerSlot               ; C53E
    STA RoadObjWeaveTimer,X     ; C541
LC544:
    LDX SteerSlot               ; C544
    LDA #$01                    ; C547
    STA RoadObjSideSpeed,X      ; C549
LC54C:
    RTS                         ; C54C
SteerObjectChase:
; side speed towards the car's X, Y step towards the car's Y
    LDA RoadObjSpeed,X          ; C54D
    BEQ LC59A                   ; C550
    LDA CrashTimer              ; C552
    BNE LC59A                   ; C555
    LDX SteerSlot               ; C557
    LDA RoadObjSprite,X         ; C55A
    CMP #$17                    ; C55D
    BEQ LC59A                   ; C55F
    LDA RoadObjSpeed,X          ; C561
    BEQ LC59A                   ; C564
    LDA RoadObjBumpTimer,X      ; C566
    BNE LC59A                   ; C569
    LDA RoadObjX,X              ; C56B
    CMP CarX                    ; C56E
    BCS LC57B                   ; C571
    LDA #$01                    ; C573
    STA RoadObjSideSpeed,X      ; C575
    JMP LC583                   ; C578
LC57B:
    LDX SteerSlot               ; C57B
    LDA #$FF                    ; C57E
    STA RoadObjSideSpeed,X      ; C580
LC583:
    LDX SteerSlot               ; C583
    LDA RoadObjY,X              ; C586
    CMP CarY                    ; C589
    BCS LC594                   ; C58C
    INC RoadObjY,X              ; C58E
    JMP LC59A                   ; C591
LC594:
    LDX SteerSlot               ; C594
    DEC RoadObjY,X              ; C597
LC59A:
    RTS                         ; C59A
MoveRoadObjectsX:
; adds the signed side speed $06A2,X to X $0650,X for all 20 objects
    LDA #$00                    ; C59B
    STA ObjLoopIndex            ; C59D
    TAX                         ; C5A0
LC5A1:
    LDA RoadObjSideSpeed,X      ; C5A1
    BEQ LC5C1                   ; C5A4
    AND #$7F                    ; C5A6
    STA SpeedMagnitude          ; C5A8
    LDA RoadObjSideSpeed,X      ; C5AB
    AND #$80                    ; C5AE
    STA SpeedSign               ; C5B0
    LDA RoadObjX,X              ; C5B3
    CLC                         ; C5B6
    ADC SpeedMagnitude          ; C5B7
    SEC                         ; C5BA
    SBC SpeedSign               ; C5BB
    STA RoadObjX,X              ; C5BE
LC5C1:
    INC ObjLoopIndex            ; C5C1
    LDA ObjLoopIndex            ; C5C4
    TAX                         ; C5C7
    CPX #$14                    ; C5C8
    BCC LC5A1                   ; C5CA
    RTS                         ; C5CC
MoveCarX:
; adds the signed side speed $0600 to the car's X $0619
    LDA CarSideSpeed            ; C5CD
    BEQ LC5ED                   ; C5D0
    AND #$7F                    ; C5D2
    STA SpeedMagnitude          ; C5D4
    LDA CarSideSpeed            ; C5D7
    AND #$80                    ; C5DA
    STA SpeedSign               ; C5DC
    LDA CarX                    ; C5DF
    CLC                         ; C5E2
    ADC SpeedMagnitude          ; C5E3
    SEC                         ; C5E6
    SBC SpeedSign               ; C5E7
    STA CarX                    ; C5EA
LC5ED:
    RTS                         ; C5ED
UpdateObjectBumpTimers:
; counts $06B6,X and $0735,X down; at 0 the side speed is cleared and the speed $068D,X reset from $CCD7
    LDX #$00                    ; C5EE
LC5F0:
    LDA RoadObjBumpTimer,X      ; C5F0
    BEQ LC603                   ; C5F3
    DEC RoadObjBumpTimer,X      ; C5F5
    LDA RoadObjCrashTimer,X     ; C5F8
    BEQ LC60E                   ; C5FB
    DEC RoadObjCrashTimer,X     ; C5FD
    JMP LC60E                   ; C600
LC603:
    LDA #$00                    ; C603
    STA RoadObjSideSpeed,X      ; C605
    LDA LCCD7,X                 ; C608
    STA RoadObjSpeed,X          ; C60B
LC60E:
    INX                         ; C60E
    CPX #$14                    ; C60F
    BCC LC5F0                   ; C611
    RTS                         ; C613
UpdateCarBumpTimer:
; counts $060C down; at 0 the side speed $0600 is cleared
    LDA CarBumpTimer            ; C614
    BEQ LC61F                   ; C617
    DEC CarBumpTimer            ; C619
    JMP LC624                   ; C61C
LC61F:
    LDA #$00                    ; C61F
    STA CarSideSpeed            ; C621
LC624:
    RTS                         ; C624
MoveAndDrawRoadObjects:
; Y $0664,X += own speed - scroll speed; sprite $0678,X drawn at X/Y
    LDA #$00                    ; C625
    STA ObjLoopIndex            ; C627
    TAY                         ; C62A
LC62B:
    LDX RoadObjActive,Y         ; C62B
    CPX #$FF                    ; C62E
    BEQ LC66F                   ; C630
    LDA RoadObjSpeed,X          ; C632
    SEC                         ; C635
    SBC ScrollSpeed             ; C636
    PHA                         ; C639
    AND #$7F                    ; C63A
    STA SpeedMagnitude          ; C63C
    PLA                         ; C63F
    AND #$80                    ; C640
    STA SpeedSign               ; C642
    LDA RoadObjY,X              ; C645
    CLC                         ; C648
    ADC SpeedMagnitude          ; C649
    SEC                         ; C64C
    SBC SpeedSign               ; C64D
    STA RoadObjY,X              ; C650
    TYA                         ; C653
    PHA                         ; C654
    LDA RoadObjY,X              ; C655
    STA DrawObjY                ; C658
    LDA RoadObjX,X              ; C65B
    STA DrawObjX                ; C65E
    LDA RoadObjSprite,X         ; C661
    LDX DrawObjX                ; C664
    LDY DrawObjY                ; C667
    JSR DrawSpriteAt            ; C66A
    PLA                         ; C66D
    TAY                         ; C66E
LC66F:
    INY                         ; C66F
    CPY #$14                    ; C670
    BCC LC62B                   ; C672
    RTS                         ; C674
DrawRoadObjects:
; for the 20 entries with $06E0,X != $FF: sprite $0678,X at X $0650,X, Y $0664,X (DrawSpriteAt)
    LDX #$00                    ; C675
LC677:
    LDA RoadObjActive,X         ; C677
    CMP #$FF                    ; C67A
    BEQ LC69A                   ; C67C
    TXA                         ; C67E
    PHA                         ; C67F
    LDA RoadObjY,X              ; C680
    STA DrawObjY                ; C683
    LDA RoadObjX,X              ; C686
    STA DrawObjX                ; C689
    LDA RoadObjSprite,X         ; C68C
    LDX DrawObjX                ; C68F
    LDY DrawObjY                ; C692
    JSR DrawSpriteAt            ; C695
    PLA                         ; C698
    TAX                         ; C699
LC69A:
    INX                         ; C69A
    CPX #$14                    ; C69B
    BCC LC677                   ; C69D
    RTS                         ; C69F
CountRoadObjects:
; active objects (not $FF at $06E0) into $06F6
    LDA #$00                    ; C6A0
    STA RoadObjCount            ; C6A2
    LDX #$00                    ; C6A5
LC6A7:
    LDA RoadObjActive,X         ; C6A7
    CMP #$FF                    ; C6AA
    BEQ LC6B4                   ; C6AC
    INC RoadObjCount            ; C6AE
    JMP LC6B4                   ; C6B1
LC6B4:
    INX                         ; C6B4
    CPX #$14                    ; C6B5
    BCC LC6A7                   ; C6B7
    RTS                         ; C6B9
SpawnRoadObject:
; before camera row $39 and below the scene's limit ($CCBE): a random free slot gets speed, X and sprite from $CCD7/$CCFE/$CCC3, Y 0
    LDA CameraY+1               ; C6BA
    CMP #$39                    ; C6BC
    BCS LC6FE                   ; C6BE
    LDA RoadObjCount            ; C6C0
    LDX SceneNumber             ; C6C3
    CMP LCCBE,X                 ; C6C6
    BCS LC6FE                   ; C6C9
    JSR RandomNext              ; C6CB
    LDA RandomSeed              ; C6CE
    STA ModuloValue             ; C6D0
    LDA #$14                    ; C6D2
    STA ModuloDivisor           ; C6D4
    JSR ModuloB6                ; C6D6
    LDA ModuloValue             ; C6D9
    TAX                         ; C6DB
    LDA RoadObjActive,X         ; C6DC
    CMP #$FF                    ; C6DF
    BNE LC6FE                   ; C6E1
    TXA                         ; C6E3
    STA RoadObjActive,X         ; C6E4
    LDA LCCD7,X                 ; C6E7
    STA RoadObjSpeed,X          ; C6EA
    LDA LCCFE,X                 ; C6ED
    STA RoadObjX,X              ; C6F0
    LDA LCCC3,X                 ; C6F3
    STA RoadObjSprite,X         ; C6F6
    LDA #$00                    ; C6F9
    STA RoadObjY,X              ; C6FB
LC6FE:
    RTS                         ; C6FE
CheckObjectCollisions:
; two objects closer than $11/$12 pixels bump apart (timers $06B6 = $10, opposite side speeds)
    LDA #$00                    ; C6FF
    STA ObjLoopIndex            ; C701
    LDY ObjLoopIndex            ; C704
LC707:
    LDA RoadObjActive,Y         ; C707
    CMP #$FF                    ; C70A
    BEQ LC71D                   ; C70C
    LDA RoadObjWreckTimer,Y     ; C70E
    BNE LC71D                   ; C711
    LDA RoadObjSprite,Y         ; C713
    CMP #$39                    ; C716
    BEQ LC71D                   ; C718
    JMP LC720                   ; C71A
LC71D:
    JMP LC7A4                   ; C71D
LC720:
    LDA RoadObjY,Y              ; C720
    STA CollideY                ; C723
    LDA RoadObjX,Y              ; C726
    STA CollideX                ; C729
    LDX #$00                    ; C72C
LC72E:
    CPX ObjLoopIndex            ; C72E
    BEQ LC79F                   ; C731
    LDA RoadObjY,X              ; C733
    STA AbsDiffA                ; C736
    LDA CollideY                ; C738
    STA AbsDiffB                ; C73B
    JSR AbsDifference           ; C73D
    LDA AbsDiffResult           ; C740
    CMP #$12                    ; C743
    BCS LC79F                   ; C745
    LDA RoadObjX,X              ; C747
    STA AbsDiffA                ; C74A
    LDA CollideX                ; C74C
    STA AbsDiffB                ; C74F
    JSR AbsDifference           ; C751
    LDA AbsDiffResult           ; C754
    CMP #$11                    ; C757
    BCS LC79F                   ; C759
    LDA #$10                    ; C75B
    STA RoadObjBumpTimer,X      ; C75D
    STA RoadObjBumpTimer,Y      ; C760
    LDA RoadObjX,X              ; C763
    CMP CollideX                ; C766
    BCS LC778                   ; C769
    LDA #$FF                    ; C76B
    STA RoadObjSideSpeed,X      ; C76D
    LDA #$01                    ; C770
    STA RoadObjSideSpeed,Y      ; C772
    JMP LC782                   ; C775
LC778:
    LDA #$01                    ; C778
    STA RoadObjSideSpeed,X      ; C77A
    LDA #$FF                    ; C77D
    STA RoadObjSideSpeed,Y      ; C77F
LC782:
    LDA RoadObjY,X              ; C782
    CMP CollideY                ; C785
    BCS LC796                   ; C788
    LDA LCCD7,X                 ; C78A
    SEC                         ; C78D
    SBC #$01                    ; C78E
    STA RoadObjSpeed,X          ; C790
    JMP LC79F                   ; C793
LC796:
    LDA LCCD7,X                 ; C796
    CLC                         ; C799
    ADC #$01                    ; C79A
    STA RoadObjSpeed,X          ; C79C
LC79F:
    INX                         ; C79F
    CPX #$13                    ; C7A0
    BCC LC72E                   ; C7A2
LC7A4:
    INC ObjLoopIndex            ; C7A4
    LDY ObjLoopIndex            ; C7A7
    CPY #$13                    ; C7AA
    BCS LC7B1                   ; C7AC
    JMP LC707                   ; C7AE
LC7B1:
    RTS                         ; C7B1
CheckCarCollisions:
; when not jumping: an object within 16 pixels bumps (sound $10, side speeds apart); hit from behind costs speed 10
    LDA CarSprite               ; C7B2
    CMP #$00                    ; C7B5
    BNE LC80E                   ; C7B7
    LDY #$00                    ; C7B9
LC7BB:
    LDX RoadObjActive,Y         ; C7BB
    CPX #$FF                    ; C7BE
    BNE LC7C5                   ; C7C0
    JMP LC85D                   ; C7C2
LC7C5:
    LDA RoadObjWreckTimer,X     ; C7C5
    BEQ LC7CD                   ; C7C8
    JMP LC85D                   ; C7CA
LC7CD:
    STX SteerSlot               ; C7CD
    LDA RoadObjY,X              ; C7D0
    STA AbsDiffA                ; C7D3
    LDA CarY                    ; C7D5
    STA AbsDiffB                ; C7D8
    JSR AbsDifference           ; C7DA
    LDA AbsDiffResult           ; C7DD
    CMP #$10                    ; C7E0
    BCS LC85D                   ; C7E2
    LDA RoadObjX,X              ; C7E4
    STA AbsDiffA                ; C7E7
    LDA CarX                    ; C7E9
    STA AbsDiffB                ; C7EC
    JSR AbsDifference           ; C7EE
    LDA AbsDiffResult           ; C7F1
    CMP #$10                    ; C7F4
    BCS LC85D                   ; C7F6
    CPY #$13                    ; C7F8
    BNE LC811                   ; C7FA
    LDA #$FF                    ; C7FC
    STA RoadObjActive,Y         ; C7FE
    LDA #$05                    ; C801
    STA RoadObjWreckTimer,Y     ; C803
    LDA #$14                    ; C806
    STA SndRequest              ; C808
    INC LivesLeft               ; C80B
LC80E:
    JMP LC865                   ; C80E
LC811:
    LDA #$10                    ; C811
    STA SndRequest              ; C813
    LDA #$10                    ; C816
    LDX SteerSlot               ; C818
    STA RoadObjBumpTimer,X      ; C81B
    STA CarBumpTimer            ; C81E
    STA RoadObjCrashTimer,X     ; C821
    LDA RoadObjX,X              ; C824
    CMP CarX                    ; C827
    BCS LC839                   ; C82A
    LDA #$FF                    ; C82C
    STA RoadObjSideSpeed,X      ; C82E
    LDA #$01                    ; C831
    STA CarSideSpeed            ; C833
    JMP LC843                   ; C836
LC839:
    LDA #$01                    ; C839
    STA RoadObjSideSpeed,X      ; C83B
    LDA #$FF                    ; C83E
    STA CarSideSpeed            ; C840
LC843:
    LDA RoadObjY,X              ; C843
    CMP CarY                    ; C846
    BCS LC85A                   ; C849
    DEC RoadObjSpeed,X          ; C84B
    LDA CarSpeed                ; C84E
    SEC                         ; C851
    SBC #$0A                    ; C852
    STA CarSpeed                ; C854
    JMP LC85D                   ; C857
LC85A:
    INC RoadObjSpeed,X          ; C85A
LC85D:
    INY                         ; C85D
    CPY #$14                    ; C85E
    BCS LC865                   ; C860
    JMP LC7BB                   ; C862
LC865:
    RTS                         ; C865
CheckCarCrash:
; when not jumping: a non-zero GetMapPropertyAt under the car crashes it (sound $13, speed 0, sprites $17-$19 over $0715)
    LDA CrashTimer              ; C866
    BNE LC891                   ; C869
    LDA JumpTimer               ; C86B
    BNE LC8C2                   ; C86E
    LDA CarX                    ; C870
    STA MapProbeX               ; C873
    LDA #$00                    ; C875
    STA MapProbeX+1             ; C877
    LDA CameraY                 ; C879
    CLC                         ; C87B
    ADC CarY                    ; C87C
    STA JumpTarget              ; C87F
    LDA CameraY+1               ; C881
    ADC #$00                    ; C883
    STA JumpTarget+1            ; C885
    JSR GetMapPropertyAt        ; C887
    BEQ LC8C2                   ; C88A
    LDA #$13                    ; C88C
    STA SndRequest              ; C88E
LC891:
    LDA #$00                    ; C891
    STA CarSpeed                ; C893
    STA CarSideSpeed            ; C896
    STA ScrollSpeed             ; C899
    INC CrashTimer              ; C89C
    LDA CrashTimer              ; C89F
    CMP #$20                    ; C8A2
    BCS LC8AE                   ; C8A4
    LDA #$17                    ; C8A6
    STA CarSprite               ; C8A8
    JMP LC8C2                   ; C8AB
LC8AE:
    LDA CrashTimer              ; C8AE
    CMP #$40                    ; C8B1
    BCS LC8BD                   ; C8B3
    LDA #$18                    ; C8B5
    STA CarSprite               ; C8B7
    JMP LC8C2                   ; C8BA
LC8BD:
    LDA #$19                    ; C8BD
    STA CarSprite               ; C8BF
LC8C2:
    RTS                         ; C8C2
SteerObjectsByMap:
; map property under each object: 4 side speed -2, 3 side speed +2, 2 removes it, 1 stops it
    LDX #$00                    ; C8C3
LC8C5:
    LDA RoadObjActive,X         ; C8C5
    CMP #$FF                    ; C8C8
    BEQ LC931                   ; C8CA
    LDA RoadObjWreckTimer,X     ; C8CC
    BNE LC931                   ; C8CF
    LDA RoadObjX,X              ; C8D1
    STA MapProbeX               ; C8D4
    LDA #$00                    ; C8D6
    STA MapProbeX+1             ; C8D8
    LDA CameraY                 ; C8DA
    CLC                         ; C8DC
    ADC RoadObjY,X              ; C8DD
    STA JumpTarget              ; C8E0
    LDA CameraY+1               ; C8E2
    ADC #$00                    ; C8E4
    STA JumpTarget+1            ; C8E6
    JSR GetMapPropertyAt        ; C8E8
    BEQ LC931                   ; C8EB
    CMP #$04                    ; C8ED
    BEQ LC8FD                   ; C8EF
    CMP #$03                    ; C8F1
    BEQ LC90F                   ; C8F3
    CMP #$02                    ; C8F5
    BEQ LC921                   ; C8F7
    CMP #$01                    ; C8F9
    BEQ LC929                   ; C8FB
LC8FD:
    LDA #$FE                    ; C8FD
    STA RoadObjSideSpeed,X      ; C8FF
    LDA #$00                    ; C902
    STA RoadObjSpeed,X          ; C904
    LDA #$00                    ; C907
    STA RoadObjWeaveTimer,X     ; C909
    JMP LC931                   ; C90C
LC90F:
    LDA #$02                    ; C90F
    STA RoadObjSideSpeed,X      ; C911
    LDA #$00                    ; C914
    STA RoadObjSpeed,X          ; C916
    LDA #$40                    ; C919
    STA RoadObjWeaveTimer,X     ; C91B
    JMP LC931                   ; C91E
LC921:
    LDA #$FF                    ; C921
    STA RoadObjActive,X         ; C923
    JMP LC931                   ; C926
LC929:
    LDA #$00                    ; C929
    STA RoadObjSpeed,X          ; C92B
    STA RoadObjSideSpeed,X      ; C92E
LC931:
    INX                         ; C931
    CPX #$13                    ; C932
    BCC LC8C5                   ; C934
    RTS                         ; C936
CheckObjectsCrash:
; a bumped object ($0735) over a non-zero property gets the wreck timer $0720 = 5
    LDX #$00                    ; C937
LC939:
    LDA RoadObjWreckTimer,X     ; C939
    BNE LC964                   ; C93C
    LDA RoadObjCrashTimer,X     ; C93E
    BEQ LC964                   ; C941
    LDA RoadObjX,X              ; C943
    STA MapProbeX               ; C946
    LDA #$00                    ; C948
    STA MapProbeX+1             ; C94A
    LDA CameraY                 ; C94C
    CLC                         ; C94E
    ADC RoadObjY,X              ; C94F
    STA JumpTarget              ; C952
    LDA CameraY+1               ; C954
    ADC #$00                    ; C956
    STA JumpTarget+1            ; C958
    JSR GetMapPropertyAt        ; C95A
    BEQ LC964                   ; C95D
    LDA #$05                    ; C95F
    STA RoadObjWreckTimer,X     ; C961
LC964:
    INX                         ; C964
    CPX #$14                    ; C965
    BCC LC939                   ; C967
    RTS                         ; C969
UpdateWreckedObjects:
; wreck timer running: stopped, sprite $39, explosion effect set up; when it ends the object is removed and points from $CD26 added to $0750 (sound $11)
    LDX #$00                    ; C96A
LC96C:
    LDA RoadObjWreckTimer,X     ; C96C
    BEQ LC99B                   ; C96F
    DEC RoadObjWreckTimer,X     ; C971
    LDA #$00                    ; C974
    STA RoadObjSideSpeed,X      ; C976
    STA RoadObjSpeed,X          ; C979
    LDA #$39                    ; C97C
    STA RoadObjSprite,X         ; C97E
    LDA RoadObjX,X              ; C981
    STA ExplosionX              ; C984
    LDA RoadObjY,X              ; C987
    STA ExplosionY              ; C98A
    LDA LCD12,X                 ; C98D
    STA ExplosionSprite         ; C990
    LDA #$10                    ; C993
    STA ExplosionTimer          ; C995
    JMP LC9C4                   ; C998
LC99B:
    LDA RoadObjActive,X         ; C99B
    CMP #$FF                    ; C99E
    BEQ LC9C4                   ; C9A0
    LDA RoadObjSprite,X         ; C9A2
    CMP #$39                    ; C9A5
    BNE LC9C4                   ; C9A7
    LDA #$FF                    ; C9A9
    STA RoadObjActive,X         ; C9AB
    LDA ScoreDigits+2           ; C9AE
    CLC                         ; C9B1
    ADC LCD26,X                 ; C9B2
    STA ScoreDigits+2           ; C9B5
    CPX #$13                    ; C9B8
    BEQ LC9C4                   ; C9BA
    LDA #$11                    ; C9BC
    STA SndRequest              ; C9BE
    JMP LC9C4                   ; C9C1
LC9C4:
    INX                         ; C9C4
    CPX #$14                    ; C9C5
    BCC LC96C                   ; C9C7
    RTS                         ; C9C9
CarryScoreDigits:
; digits $074F-$0752 checked for 10 (the carry itself is not decoded)
    LDX #$00                    ; C9CA
LC9CC:
    LDA ScoreDigits+1,X         ; C9CC
    CMP #$0A                    ; C9CF
    BCC LC9DF                   ; C9D1
    LDA #$00                    ; C9D3
    STA ScoreDigits+1,X         ; C9D5
    INX                         ; C9D8
    INC ScoreDigits+1,X         ; C9D9
    JMP LC9E0                   ; C9DC
LC9DF:
    INX                         ; C9DF
LC9E0:
    CPX #$04                    ; C9E0
    BCC LC9CC                   ; C9E2
    RTS                         ; C9E4
DrawScore:
; six digit sprites for $074E-$0753 at Y $18
    LDX #$00                    ; C9E5
    LDA #$18                    ; C9E7
    STA ScoreDrawY              ; C9E9
    LDA #$40                    ; C9EC
    STA ScoreDrawX              ; C9EE
LC9F1:
    LDA ScoreDrawX              ; C9F1
    SEC                         ; C9F4
    SBC #$08                    ; C9F5
    STA ScoreDrawX              ; C9F7
    TXA                         ; C9FA
    PHA                         ; C9FB
    LDY ScoreDigits,X           ; C9FC
    LDA DigitTiles,Y            ; C9FF
    LDX ScoreDrawX              ; CA02
    LDY ScoreDrawY              ; CA05
    JSR DrawSpriteAt            ; CA08
    PLA                         ; CA0B
    TAX                         ; CA0C
    INX                         ; CA0D
    CPX #$06                    ; CA0E
    BCC LC9F1                   ; CA10
    RTS                         ; CA12
DrawExplosion:
; sprite $06FC at $06FD/$06FE while $06FF counts down
    LDA ExplosionTimer          ; CA13
    BEQ LCA27                   ; CA16
    DEC ExplosionTimer          ; CA18
    LDX ExplosionX              ; CA1B
    LDY ExplosionY              ; CA1E
    LDA ExplosionSprite         ; CA21
    JSR DrawSpriteAt            ; CA24
LCA27:
    RTS                         ; CA27
ShowSceneScreen:
; stage 0 for 96 frames: SCENE sprite and number, car icon, DrawLivesCount, DrawScore
    LDA #$00                    ; CA28
    STA StageStartScrollY       ; CA2A
    STA StageStartScrollX       ; CA2C
    LDA #$00                    ; CA2E
    JSR LoadStageNumber         ; CA30
    LDA #$0C                    ; CA33
    STA Addr8000Bank            ; CA35
    JSR MapRom8000              ; CA37
    LDA #$00                    ; CA3A
    STA $00                     ; CA3C
    LDA #$00                    ; CA3E
    STA $01                     ; CA40
    LDA #$0C                    ; CA42
    STA SprChrSetup             ; CA44
    JSR SetSpriteChrBanks       ; CA46
    LDA #<B0BC_8791             ; CA49
    STA $04                     ; CA4B
    LDA #>B0BC_8791             ; CA4D
    STA $05                     ; CA4F
    JSR LoadPaletteBlocks       ; CA51
    JSR ScreenOn                ; CA54
    LDA #$60                    ; CA57
    STA SceneScreenTimer        ; CA59
LCA5C:
    JSR JmpClrACTFun            ; CA5C
    LDA #$36                    ; CA5F
    LDX #$78                    ; CA61
    LDY #$30                    ; CA63
    JSR DrawSpriteAt            ; CA65
    LDX SceneNumber             ; CA68
    LDA LCD3A,X                 ; CA6B
    LDX #$A0                    ; CA6E
    LDY #$2F                    ; CA70
    JSR DrawSpriteAt            ; CA72
    LDA #$00                    ; CA75
    LDX #$70                    ; CA77
    LDY #$50                    ; CA79
    JSR DrawSpriteAt            ; CA7B
    LDA #$38                    ; CA7E
    LDX #$7D                    ; CA80
    LDY #$56                    ; CA82
    JSR DrawSpriteAt            ; CA84
    JSR DrawLivesCount          ; CA87
    JSR DrawScore               ; CA8A
    JSR EndFrame                ; CA8D
    DEC SceneScreenTimer        ; CA90
    LDA SceneScreenTimer        ; CA93
    BNE LCA5C                   ; CA96
    RTS                         ; CA98
CheckCrashFinished:
; crash counter $0715 at $80: restart ($0717 = 1) and one car less ($075D)
    LDA CrashTimer              ; CA99
    CMP #$80                    ; CA9C
    BCC LCAAB                   ; CA9E
    LDA #$01                    ; CAA0
    STA LifeLost                ; CAA2
    DEC LivesLeft               ; CAA5
    JMP LCAB0                   ; CAA8
LCAAB:
    LDA #$00                    ; CAAB
    STA LifeLost                ; CAAD
LCAB0:
    RTS                         ; CAB0
CheckMapEnd:
; when not jumping and the camera row $8D is 0 (the end of the map)
    LDA CarSprite               ; CAB1
    CMP #$00                    ; CAB4
    BNE LCAF0                   ; CAB6
    LDA CameraY+1               ; CAB8
    BNE LCAF0                   ; CABA
    LDA CameraY                 ; CABC
    BNE LCAF0                   ; CABE
    LDA #$60                    ; CAC0
    STA MapEndDelay             ; CAC2
LCAC5:
    JSR JmpClrACTFun            ; CAC5
    DEC MapEndDelay             ; CAC8
    JSR DrawRoadObjects         ; CACB
    JSR DrawSpeedometer         ; CACE
    JSR CarryScoreDigits        ; CAD1
    JSR UpdateCarScroll         ; CAD4
    JSR EndFrame                ; CAD7
    LDA MapEndDelay             ; CADA
    BNE LCAC5                   ; CADD
    LDA #$00                    ; CADF
    STA CameraX                 ; CAE1
    STA CameraX+1               ; CAE3
    STA CameraY                 ; CAE5
    LDA #$3B                    ; CAE7
    STA CameraY+1               ; CAE9
    LDA #$01                    ; CAEB
    STA SceneCleared            ; CAED
LCAF0:
    RTS                         ; CAF0
DrawLivesCount:
; two digit sprites for the cars left $075D at Y $52
    LDA #$00                    ; CAF1
    STA LivesOnes               ; CAF3
    STA LivesTens               ; CAF6
    LDA LivesLeft               ; CAF9
LCAFC:
    CMP #$0A                    ; CAFC
    BCC LCB09                   ; CAFE
    SEC                         ; CB00
    SBC #$0A                    ; CB01
    INC LivesTens               ; CB03
    JMP LCAFC                   ; CB06
LCB09:
    STA LivesOnes               ; CB09
    LDX LivesTens               ; CB0C
    LDA LCD3A,X                 ; CB0F
    LDX #$88                    ; CB12
    LDY #$52                    ; CB14
    JSR DrawSpriteAt            ; CB16
    LDX LivesOnes               ; CB19
    LDA LCD3A,X                 ; CB1C
    LDX #$92                    ; CB1F
    LDY #$52                    ; CB21
    JSR DrawSpriteAt            ; CB23
    RTS                         ; CB26
CheckMarkerAhead:
; property 1 at X $7B just above the screen sets $0763
    LDA CameraY+1               ; CB27
    SEC                         ; CB29
    SBC #$01                    ; CB2A
    STA JumpTarget+1            ; CB2C
    LDA CameraY                 ; CB2E
    STA JumpTarget              ; CB30
    LDA #$7B                    ; CB32
    STA MapProbeX               ; CB34
    LDA #$00                    ; CB36
    STA MapProbeX+1             ; CB38
    JSR GetMapPropertyAt        ; CB3A
    CMP #$01                    ; CB3D
    BNE LCB46                   ; CB3F
    LDA #$01                    ; CB41
    STA MarkerVisible           ; CB43
LCB46:
    RTS                         ; CB46
CheckMarkerReached:
; property 1 at X $7B at the car's Y clears $0763
    LDA #$7B                    ; CB47
    STA MapProbeX               ; CB49
    LDA #$00                    ; CB4B
    STA MapProbeX+1             ; CB4D
    LDA CameraY                 ; CB4F
    CLC                         ; CB51
    ADC CarY                    ; CB52
    STA JumpTarget              ; CB55
    LDA CameraY+1               ; CB57
    ADC #$00                    ; CB59
    STA JumpTarget+1            ; CB5B
    JSR GetMapPropertyAt        ; CB5D
    CMP #$01                    ; CB60
    BNE LCB69                   ; CB62
    LDA #$00                    ; CB64
    STA MarkerVisible           ; CB66
LCB69:
    RTS                         ; CB69
BlinkMarkerSprite:
; CheckMarkerAhead, CheckMarkerReached; while $0763 is set, sprite $27 at $7A/$40 every other 8 frames
    JSR CheckMarkerAhead        ; CB6A
    JSR CheckMarkerReached      ; CB6D
    LDA MarkerVisible           ; CB70
    BEQ LCB88                   ; CB73
    INC MarkerBlinkTimer        ; CB75
    LDA MarkerBlinkTimer        ; CB78
    AND #$08                    ; CB7B
    BEQ LCB88                   ; CB7D
    LDA #$27                    ; CB7F
    LDX #$7A                    ; CB81
    LDY #$40                    ; CB83
    JSR DrawSpriteAt            ; CB85
LCB88:
    RTS                         ; CB88
ModuloB6:
; $B5 = $B5 mod $B6
    LDA ModuloValue             ; CB89
LCB8B:
    CMP ModuloDivisor           ; CB8B
    BCC LCB95                   ; CB8D
    SEC                         ; CB8F
    SBC ModuloDivisor           ; CB90
    JMP LCB8B                   ; CB92
LCB95:
    STA ModuloValue             ; CB95
    RTS                         ; CB97
AbsDifference:
; $060A = |$BB - $BC|
    LDA AbsDiffA                ; CB98
    CMP AbsDiffB                ; CB9A
    BCC LCBA7                   ; CB9C
    SEC                         ; CB9E
    SBC AbsDiffB                ; CB9F
    STA AbsDiffResult           ; CBA1
    JMP LCBAF                   ; CBA4
LCBA7:
    LDA AbsDiffB                ; CBA7
    SEC                         ; CBA9
    SBC AbsDiffA                ; CBAA
    STA AbsDiffResult           ; CBAC
LCBAF:
    RTS                         ; CBAF
GetCheckpointIndex:
; $0762 = $0760 / $0761
    LDA #$00                    ; CBB0
    STA CheckpointIndex         ; CBB2
    LDA CheckpointRow           ; CBB5
LCBB8:
    CMP CheckpointStep          ; CBB8
    BCC LCBC7                   ; CBBB
    SEC                         ; CBBD
    SBC CheckpointStep          ; CBBE
    INC CheckpointIndex         ; CBC1
    JMP LCBB8                   ; CBC4
LCBC7:
    RTS                         ; CBC7
CheckGameOver:
; no cars left: stage 0 with sprites $33/$35 for 96 frames, $0765 = 1
    LDA LivesLeft               ; CBC8
    BNE LCC0B                   ; CBCB
    LDA #$60                    ; CBCD
    STA GameOverTimer           ; CBCF
    LDA #$00                    ; CBD2
    STA StageStartScrollY       ; CBD4
    STA StageStartScrollX       ; CBD6
    LDA #$00                    ; CBD8
    JSR LoadStageNumber         ; CBDA
    JSR ScreenOn                ; CBDD
    JSR RequestSoundStop        ; CBE0
LCBE3:
    JSR JmpClrACTFun            ; CBE3
    LDA #$33                    ; CBE6
    LDX #$7A                    ; CBE8
    LDY #$50                    ; CBEA
    JSR DrawSpriteAt            ; CBEC
    LDA #$35                    ; CBEF
    LDX #$7A                    ; CBF1
    LDY #$60                    ; CBF3
    JSR DrawSpriteAt            ; CBF5
    JSR EndFrame                ; CBF8
    DEC GameOverTimer           ; CBFB
    LDA GameOverTimer           ; CBFE
    BNE LCBE3                   ; CC01
    LDA #$01                    ; CC03
    STA GameOver                ; CC05
    JMP LCC10                   ; CC08
LCC0B:
    LDA #$00                    ; CC0B
    STA GameOver                ; CC0D
LCC10:
    RTS                         ; CC10
CheckGameComplete:
; after scene 5: stage 0 with sprite $37 for $0768 frames, $0767 = 1
    LDA SceneNumber             ; CC11
    CMP #$05                    ; CC14
    BCC LCC6B                   ; CC16
    LDA #$60                    ; CC18
    STA GameCompleteTimer       ; CC1A
    LDA #$00                    ; CC1D
    STA StageStartScrollY       ; CC1F
    STA StageStartScrollX       ; CC21
    LDA #$00                    ; CC23
    JSR LoadStageNumber         ; CC25
    LDA #$0C                    ; CC28
    STA Addr8000Bank            ; CC2A
    JSR MapRom8000              ; CC2C
    LDA #$00                    ; CC2F
    STA $00                     ; CC31
    LDA #$00                    ; CC33
    STA $01                     ; CC35
    LDA #$0C                    ; CC37
    STA SprChrSetup             ; CC39
    JSR SetSpriteChrBanks       ; CC3B
    LDA #$91                    ; CC3E
    STA $04                     ; CC40
    LDA #$87                    ; CC42
    STA $05                     ; CC44
    JSR LoadPaletteBlocks       ; CC46
    JSR ScreenOn                ; CC49
LCC4C:
    JSR JmpClrACTFun            ; CC4C
    LDA #$37                    ; CC4F
    LDX #$7A                    ; CC51
    LDY #$60                    ; CC53
    JSR DrawSpriteAt            ; CC55
    JSR EndFrame                ; CC58
    DEC GameCompleteTimer       ; CC5B
    LDA GameCompleteTimer       ; CC5E
    BNE LCC4C                   ; CC61
    LDA #$01                    ; CC63
    STA GameComplete            ; CC65
    JMP LCC70                   ; CC68
LCC6B:
    LDA #$00                    ; CC6B
    STA GameComplete            ; CC6D
LCC70:
    RTS                         ; CC70
CheckPauseButton:
; Start, unless crashing (the pause itself is not decoded)
    LDA CarSprite               ; CC71
    CMP #$17                    ; CC74
    BCS LCCB9                   ; CC76
    LDA PadPressed              ; CC78
    AND #$10                    ; CC7A
    BEQ LCCB9                   ; CC7C
    LDA #$15                    ; CC7E
    STA SndRequest              ; CC80
LCC83:
    LDA #$3B                    ; CC83
    LDX #$7A                    ; CC85
    LDY #$60                    ; CC87
    JSR DrawSpriteAt            ; CC89
LCC8C:
    JSR DrawRoadObjects         ; CC8C
    JSR UpdateCarScroll         ; CC8F
    JSR DrawSpeedometer         ; CC92
    JSR CarryScoreDigits        ; CC95
    JSR EndFrame                ; CC98
    JSR JmpBiosKeyFun           ; CC9B
    JSR JmpClrACTFun            ; CC9E
    LDA PadPressed              ; CCA1
    AND #$10                    ; CCA3
    BNE LCCB4                   ; CCA5
    INC PauseBlinkTimer         ; CCA7
    LDA PauseBlinkTimer         ; CCAA
    AND #$10                    ; CCAD
    BEQ LCC8C                   ; CCAF
    JMP LCC83                   ; CCB1
LCCB4:
    LDA #$15                    ; CCB4
    STA SndRequest              ; CCB6
LCCB9:
    RTS                         ; CCB9
LCCBA:
; data region $17CCBA-$17CCBA (table): bank 0BE $CCBA: entry 0 ($01) of the scene map number table at $CCBA, read by LDA $CCBA,X at $C2E9 in LoadSceneMap with X = SceneNumber - 1 (LDX SceneNumber / DEX at $C2E5): SceneNumber is 0 after InitGame ($C166), PlayScene raises it (INC at $C208) before LoadSceneMap is called at $C21C, and CheckGameComplete ($CC11) ends the game when it reaches 5 (CMP #$05 / BCC), so X = 0-3 and scene 1 reads this entry (entries 1-3 at $CCBB-$CCBD have real read flags); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $CCB9 sets it too; the bytes after it are read in the recordings
    .byte $01,$02,$00,$03
LCCBE:
; data region $17CCBE-$17CCBE (unused): entry 0 of the per-scene object limit table $CCBE: SpawnRoadObject reads it with LDX SceneNumber / CMP $CCBE,X ($C6C3), and runs only from the PlayScene loop ($C254), which is entered after INC SceneNumber at $C208 (InitGame sets SceneNumber to 0 at $C166; CheckGameComplete $CC11 ends the game when SceneNumber reaches 5: CMP #$05 / BCC at $CC14), so the index is 1-4 and entry 0 is never read
    .byte $03,$03,$04,$04,$05
LCCC3:
    .byte $03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12
    .byte $13,$14,$15,$16
LCCD7:
    .byte $FF,$FE,$FD,$FC,$FB,$FB,$FB,$FC,$FD,$FB,$FD,$FB,$FB,$FB,$FD,$FB
    .byte $FB,$FC,$FB,$00
LCCEB:
    .byte $00,$00,$00,$02,$01,$01,$00,$01,$01,$01,$00,$00,$00,$01,$02,$00
    .byte $01,$01,$00
LCCFE:
    .byte $70,$78,$80,$70,$78,$80,$70,$78,$80,$70,$78,$80,$70,$78,$80,$70
    .byte $78,$80,$80,$7B
LCD12:
    .byte $1B,$1B,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
    .byte $1C,$1C,$1B,$3A
LCD26:
    .byte $05,$05,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$05,$05
LCD3A:
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30
; data region $17CD42-$17CD43 (table): entries 8 and 9 (digit frames $31, $32) of the 10-entry digit frame table $CD3A, read by DrawLivesCount ($CB0F/$CB1C) with the ones digit of LivesLeft, which the CMP #$0A / SBC loop at $CAFC leaves in 0-9; LivesLeft is raised by INC at $C80B (object $13) with no upper bound, so 8 and 9 are reachable
    .byte $31,$32
LCD44:
; data region $17CD44-$17CD4F (table): bank 0BE $CD44: checkpoint camera rows, read by LoadSceneMap ($C2E0) indexed by $0762 = $0760 / 5 (GetCheckpointIndex), $0760 = camera row $8D, which starts at $3B and only decreases, so indexes 0-11
    .byte $05,$0A,$0F,$14,$19,$1E,$23,$28,$2D,$32,$37,$3B,$00,$00,$FA,$FF
    .byte $F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF,$DB,$FF,$D5,$FF,$CF,$FF,$C8,$FF
    .byte $C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF,$AA,$FF,$A4,$FF,$9F,$FF,$99,$FF
    .byte $93,$FF,$8D,$FF,$88,$FF,$82,$FF,$7D,$FF,$78,$FF,$72,$FF,$6D,$FF
    .byte $68,$FF,$63,$FF,$5E,$FF,$59,$FF,$55,$FF,$50,$FF,$4B,$FF,$47,$FF
    .byte $43,$FF,$3F,$FF,$3B,$FF,$37,$FF,$33,$FF,$2F,$FF,$2C,$FF,$28,$FF
    .byte $25,$FF,$22,$FF,$1F,$FF,$1C,$FF,$19,$FF,$16,$FF,$14,$FF,$12,$FF
    .byte $0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF,$08,$FF,$07,$FF,$05,$FF,$04,$FF
    .byte $03,$FF,$02,$FF,$02,$FF,$01,$FF,$01,$FF,$01,$FF,$00,$FF,$01,$FF
    .byte $01,$FF,$01,$FF,$02,$FF,$02,$FF,$03,$FF,$04,$FF,$05,$FF,$07,$FF
    .byte $08,$FF,$0A,$FF,$0C,$FF,$0D,$FF,$0F,$FF,$12,$FF,$14,$FF,$16,$FF
    .byte $19,$FF,$1C,$FF,$1F,$FF,$22,$FF,$25,$FF,$28,$FF,$2C,$FF,$2F,$FF
    .byte $33,$FF,$37,$FF,$3B,$FF,$3F,$FF,$43,$FF,$47,$FF,$4B,$FF,$50,$FF
    .byte $55,$FF,$59,$FF,$5E,$FF,$63,$FF,$68,$FF,$6D,$FF,$72,$FF,$78,$FF
    .byte $7D,$FF,$82,$FF,$88,$FF,$8D,$FF,$93,$FF,$99,$FF,$9F,$FF,$A4,$FF
    .byte $AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF,$C2,$FF,$C8,$FF,$CF,$FF,$D5,$FF
    .byte $DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF,$F4,$FF,$FA,$FF,$00,$00,$06,$00
    .byte $0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00,$2B,$00,$31,$00,$38,$00
    .byte $3E,$00,$44,$00,$4A,$00,$50,$00,$56,$00,$5C,$00,$61,$00,$67,$00
    .byte $6D,$00,$73,$00,$78,$00,$7E,$00,$83,$00,$88,$00,$8E,$00,$93,$00
    .byte $98,$00,$9D,$00,$A2,$00,$A7,$00,$AB,$00,$B0,$00,$B5,$00,$B9,$00
    .byte $BD,$00,$C1,$00,$C5,$00,$C9,$00,$CD,$00,$D1,$00,$D4,$00,$D8,$00
    .byte $DB,$00,$DE,$00,$E1,$00,$E4,$00,$E7,$00,$EA,$00,$EC,$00,$EE,$00
    .byte $F1,$00,$F3,$00,$F4,$00,$F6,$00,$F8,$00,$F9,$00,$FB,$00,$FC,$00
    .byte $FD,$00,$FE,$00,$FE,$00,$FF,$00,$FF,$00,$FF,$00
; data region $17CED0-$17CED1 (unused): the word $0100 at entry 192 of the library 256-word sine table $CD50 (the rest of the table and of the cosine table counts as copies of Pool Pro's $21E001 table, which has $00FF here; Fungi $05D9B4 has the same $0100 variant); no operand, pointer word or immediate pair in Road Race's banks reaches $CD50-$D14F, so the math tables are library data the game never uses
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
; data region $17CF50-$17CF51 (unused): the word $0100, first entry of the library cosine table $CF50 (same variant and same check as $CED0: no reference to $CD50-$D14F in Road Race)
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
; data region $17D150-$17D250 (unused): bank 0BE $D150-$D250: an arctangent table of 256 bytes plus one byte $20, the same 257 bytes as Earth'sstarfighter's table at $8E28 (bank 040, read there by its aiming routine with LDA $8E28,Y); no instruction in Road Race has an operand in $D150-$D250 and no recording reads it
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
; data region $17D251-$17D290 (unused): 64-byte library table after the arctangent table $D150 (two runs of 32 bytes stepping by 8: $BC down to $C4 and $44 up to $3C), the same bytes as Paddle Ball $DF87 and Go Bang $D6CD; no operand, pointer word or immediate pair in Road Race reaches it
    .incbin "baserom.bin", $17D251, $0DAF   ; never accessed in recorded play
