; Sky Fighter -- bank $0AE, file $15C000-$15DFFF, CPU $C000-$DFFF
; code 5077 bytes, CPU data 931, graphics 0, untouched 2534
.segment "BANK_0AE"

    .byte $0E
LC001:
    .addr LC003                 ; C001
LC003:
    .byte $00,$02,$10,$0F,$00,$02,$00,$00,$00,$00
    .addr LC00F                 ; C00D
LC00F:
    .byte $1C,$00,$2C,$00,$22,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$0E,$00,$27,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $1D,$00,$1F,$00,$06,$00,$16,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $09,$00,$19,$00,$29,$00,$3A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC08F:
    .addr LC095                 ; C08F
    .addr LC09D                 ; C091
    .addr LC0A5                 ; C093
LC095:
    .byte $0B,$12
    .addr $8001                 ; C097
    .byte $68,$95,$69,$95
LC09D:
    .byte $0B,$12
    .addr $8A60                 ; C09F
    .byte $6A,$95,$6B,$95
LC0A5:
    .byte $0B,$12
    .addr $956C                 ; C0A7
    .byte $37,$9D,$38,$9D
RunGame:
; called by MainLoop (0AF:FBF7) and jumped to after game over (0AD:AE9E): sets 8x16 sprites and the $A000 bank, then StartStage, which never returns
    LDA #$48                    ; C0AD
    STA Reg2010_Shadow          ; C0AF
    LDA #$00                    ; C0B1
    STA Reg4106_Shadow          ; C0B3
    JSR SetSprites8x16          ; C0B5
    LDA #$0D                    ; C0B8
    STA AddrA000Bank            ; C0BA
    JSR MapRomA000              ; C0BC
    JSR ReadPadsAndEndFrame     ; C0BF
    JSR DoNothing               ; C0C2
    JSR StartStage              ; C0C5
    JMP RunGame                 ; C0C8
    .byte $60
ReadPadsAndEndFrame:
; JmpBiosKeyFun then EndFrame
    JSR JmpBiosKeyFun           ; C0CC
    JSR EndFrame                ; C0CF
    RTS                         ; C0D2
DoNothing:
; a lone RTS, called once from RunGame
    RTS                         ; C0D3
StartStage:
; loads the map for stage $0D01 (LoadMapAtCamera with map 2/1/0/0), sprite CHR, palettes, ScreenOn, ResetObjectRam, draws the player, then falls into GameFrameLoop
    JSR JmpBiosKeyFun           ; C0D4
    LDA #$00                    ; C0D7
    STA $8C                     ; C0D9
    LDA #$0E                    ; C0DB
    STA $8D                     ; C0DD
    LDA #$00                    ; C0DF
    STA $8E                     ; C0E1
    LDA #$00                    ; C0E3
    STA $8F                     ; C0E5
    LDA $0D01                   ; C0E7
    CMP #$00                    ; C0EA
    BNE LC0FA                   ; C0EC
    LDA #$02                    ; C0EE
    JSR LoadMapAtCamera         ; C0F0
    LDA $81                     ; C0F3
    STA $94                     ; C0F5
    JMP LC129                   ; C0F7
LC0FA:
    LDA $0D01                   ; C0FA
    CMP #$01                    ; C0FD
    BNE LC10D                   ; C0FF
LC101:
    LDA #$01                    ; C101
    JSR LoadMapAtCamera         ; C103
    LDA $81                     ; C106
    STA $94                     ; C108
    JMP LC129                   ; C10A
LC10D:
    LDA $0D01                   ; C10D
    CMP #$02                    ; C110
    BNE LC120                   ; C112
    LDA #$00                    ; C114
    JSR LoadMapAtCamera         ; C116
    LDA $81                     ; C119
    STA $94                     ; C11B
    JMP LC129                   ; C11D
LC120:
    LDA #$00                    ; C120
    JSR LoadMapAtCamera         ; C122
    LDA $81                     ; C125
    STA $94                     ; C127
LC129:
    LDA #$0C                    ; C129
    STA Addr8000Bank            ; C12B
    JSR MapRom8000              ; C12D
    LDA #$00                    ; C130
    STA $00                     ; C132
    LDA #$00                    ; C134
    STA $01                     ; C136
    LDA #$0C                    ; C138
    STA $B3                     ; C13A
    JSR SetSpriteChrBanks       ; C13C
    LDA #$49                    ; C13F
    STA $04                     ; C141
    LDA #$8E                    ; C143
    STA $05                     ; C145
    JSR LoadPaletteBlocks       ; C147
    JSR ScreenOn                ; C14A
    LDA #$0C                    ; C14D
    STA Addr8000Bank            ; C14F
    JSR MapRom8000              ; C151
    JSR ResetObjectRam          ; C154
    LDA #$00                    ; C157
    STA $05CD                   ; C159
    JSR JmpClrACTFun            ; C15C
    LDA LDA17                   ; C15F
    LDX $0600                   ; C162
    LDY $0601                   ; C165
    JSR DrawSpriteAt            ; C168
    JSR EndFrame                ; C16B
GameFrameLoop:
; per frame: MovePlayer, UpdateEnemyWaves, MoveEnemies, the $A000-bank updates, DrawAllSprites, scroll every second frame, EndFrame, JMP back
    JSR MovePlayer              ; C16E
    JSR UpdateEnemyWaves        ; C171
    JSR MoveEnemies             ; C174
    JSR FireEnemyShots          ; C177
    JSR MoveEnemyShots          ; C17A
    LDA $0851                   ; C17D
    CMP #$02                    ; C180
    BEQ LC18A                   ; C182
    INC $0851                   ; C184
    JMP LC192                   ; C187
LC18A:
    LDA #$00                    ; C18A
    STA $0851                   ; C18C
LC18F:
    JSR FireAndMovePlayerShots  ; C18F
LC192:
    JSR CheckEnemiesTouchPlayer ; C192
    JSR CheckShotsHitEnemies    ; C195
    JSR CheckEnemyShotsHitPlayer; C198
    JSR DrawAllSprites          ; C19B
    LDA $8D                     ; C19E
    CMP #$00                    ; C1A0
    BEQ LC1A7                   ; C1A2
    JMP LC258                   ; C1A4
LC1A7:
    LDA $0D01                   ; C1A7
    CMP #$03                    ; C1AA
    BNE LC1B7                   ; C1AC
    LDA $8C                     ; C1AE
    CMP #$40                    ; C1B0
    BCC LC1B7                   ; C1B2
    JMP LC258                   ; C1B4
LC1B7:
    LDA $086D                   ; C1B7
    CMP #$00                    ; C1BA
    BNE LC1CB                   ; C1BC
    LDA $0895                   ; C1BE
    CMP #$FF                    ; C1C1
    BNE LC1C8                   ; C1C3
    JMP LC258                   ; C1C5
LC1C8:
    JSR SpawnLargeEnemy         ; C1C8
LC1CB:
    LDA $0D01                   ; C1CB
    CMP #$00                    ; C1CE
    BNE LC1DE                   ; C1D0
    JSR MoveLargeEnemySway50ToB0; C1D2
    JSR LargeEnemyAttackStage0  ; C1D5
    JSR MoveFanShots            ; C1D8
    JMP LC258                   ; C1DB
LC1DE:
    CMP #$01                    ; C1DE
    BNE LC1EE                   ; C1E0
    JSR MoveLargeEnemySway68To98; C1E2
    JSR LargeEnemyAttackStage1  ; C1E5
    JSR MoveBurstShotsB         ; C1E8
    JMP LC258                   ; C1EB
LC1EE:
    CMP #$02                    ; C1EE
    BNE LC1FE                   ; C1F0
    JSR MoveLargeEnemySway68To98; C1F2
    JSR LargeEnemyAttackStage2  ; C1F5
    JSR MoveBurstShotsA         ; C1F8
    JMP LC258                   ; C1FB
LC1FE:
    INC $08A1                   ; C1FE
    LDA $08A1                   ; C201
    CMP #$20                    ; C204
    BCC LC20B                   ; C206
    JSR LargeEnemyFireAimed     ; C208
LC20B:
    JSR CheckLargeEnemyCollisions; C20B
    INC $089D                   ; C20E
    LDA $089D                   ; C211
    CMP #$F0                    ; C214
    BCC LC21B                   ; C216
    JMP LC22E                   ; C218
LC21B:
    LDA $089A                   ; C21B
    CMP #$00                    ; C21E
    BNE LC228                   ; C220
    JSR MoveBurstShotsB         ; C222
    JMP LC258                   ; C225
LC228:
    JSR MoveFanShots            ; C228
    JMP LC258                   ; C22B
LC22E:
    LDA #$00                    ; C22E
    STA $089D                   ; C230
    INC $089A                   ; C233
    LDA $089A                   ; C236
    CMP #$02                    ; C239
    BNE LC242                   ; C23B
    LDA #$00                    ; C23D
    STA $089A                   ; C23F
LC242:
    LDA $089A                   ; C242
    CMP #$00                    ; C245
    BNE LC252                   ; C247
    JSR FireLargeEnemyPair      ; C249
    JSR MoveBurstShotsB         ; C24C
    JMP LC258                   ; C24F
LC252:
    JSR FireLargeEnemyFan       ; C252
    JSR MoveFanShots            ; C255
LC258:
    JSR JmpBiosKeyFun           ; C258
    INC $0847                   ; C25B
    LDA $0847                   ; C25E
    CMP #$01                    ; C261
    BNE LC2B1                   ; C263
    LDA $086D                   ; C265
    CMP #$00                    ; C268
    BEQ LC276                   ; C26A
    LDA $086C                   ; C26C
    CMP #$40                    ; C26F
    BCS LC276                   ; C271
    INC $086C                   ; C273
LC276:
    JSR SetUpwardScrollSpeed    ; C276
    JSR UpdateMapScrollBanked   ; C279
    LDA $0896                   ; C27C
    CMP #$FF                    ; C27F
    BNE LC295                   ; C281
    INC $0898                   ; C283
    JSR CheckWeaponPickup       ; C286
    LDA $0898                   ; C289
    CMP #$F8                    ; C28C
    BCC LC295                   ; C28E
    LDA #$00                    ; C290
    STA $0896                   ; C292
LC295:
    LDA $0885                   ; C295
    CMP #$FF                    ; C298
    BNE LC2AE                   ; C29A
    INC $0887                   ; C29C
    JSR CheckEnergyPickup       ; C29F
    LDA $0887                   ; C2A2
    CMP #$F8                    ; C2A5
    BCC LC2AE                   ; C2A7
    LDA #$00                    ; C2A9
    STA $0885                   ; C2AB
LC2AE:
    JMP LC2B6                   ; C2AE
LC2B1:
    LDA #$00                    ; C2B1
    STA $0847                   ; C2B3
LC2B6:
    JSR EndFrame                ; C2B6
    JMP GameFrameLoop           ; C2B9
    .byte $A9,$00,$8D,$00,$0D,$8D,$01,$0D,$8D,$02,$0D,$8D,$03,$0D,$8D,$04
    .byte $0D,$8D,$05,$0D,$8D,$06,$0D,$8D,$07,$0D,$8D,$08,$0D,$20,$1D,$E5
    .byte $20,$F6,$E4,$20,$23,$E5,$4C,$AD,$C0,$60,$60
SetUpwardScrollSpeed:
; $7F = 0, $7E = $FF, $87 = $80 (map scroll speeds, see ApplyMapScroll); called every second frame
    LDA #$00                    ; C2E7
    STA $7E                     ; C2E9
    LDA #$00                    ; C2EB
    STA $7F                     ; C2ED
    LDA #$80                    ; C2EF
    STA $87                     ; C2F1
    LDA #$FF                    ; C2F3
    STA $7E                     ; C2F5
    RTS                         ; C2F7
    .byte $A5,$40,$29,$03,$20,$49,$E1,$07,$C3,$08,$C3,$09,$C3,$0A,$C3,$60
    .byte $60,$60,$60
ResetObjectRam:
; zeroes $0600-$06FE, $0800 (EVTType), $0900, $0A00, $0B00, $0C00 pages; player X $0600 = $80, Y $0601 = $D0; energy digits $0867 = 9, $0868 = 6
    LDY #$00                    ; C30B
LC30D:
    LDA #$00                    ; C30D
    STA $0600,Y                 ; C30F
    STA EVTType,Y               ; C312
    STA $0900,Y                 ; C315
    STA $0A00,Y                 ; C318
    STA $0B00,Y                 ; C31B
    STA $0C00,Y                 ; C31E
    INY                         ; C321
    STY $0602                   ; C322
    LDA $0602                   ; C325
    CMP #$FF                    ; C328
    BCC LC30D                   ; C32A
    LDY #$00                    ; C32C
    LDA #$80                    ; C32E
    STA $0600                   ; C330
    LDA #$D0                    ; C333
    STA $0601                   ; C335
    LDA #$09                    ; C338
    STA $0867                   ; C33A
    LDA #$06                    ; C33D
    STA $0868                   ; C33F
    RTS                         ; C342
MovePlayer:
; skipped while $089F = $FF; Up/Down/Left/Right (PadHeld bits 3-0) move $0601/$0600 by 2 within limits; frame $0854 by direction
    LDA $089F                   ; C343
    CMP #$FF                    ; C346
    BNE LC34D                   ; C348
    JMP LC3CB                   ; C34A
LC34D:
    LDA PadHeld                 ; C34D
    AND #$08                    ; C34F
    BEQ LC360                   ; C351
    LDA $0601                   ; C353
    CMP #$20                    ; C356
    BCC LC360                   ; C358
    DEC $0601                   ; C35A
    DEC $0601                   ; C35D
LC360:
    LDA PadHeld                 ; C360
    AND #$04                    ; C362
    BEQ LC373                   ; C364
    LDA $0601                   ; C366
    CMP #$D8                    ; C369
    BCS LC373                   ; C36B
    INC $0601                   ; C36D
    INC $0601                   ; C370
LC373:
    LDA PadHeld                 ; C373
    AND #$02                    ; C375
    BEQ LC38F                   ; C377
    LDA $0600                   ; C379
    CMP #$0B                    ; C37C
    BCC LC38F                   ; C37E
    DEC $0600                   ; C380
    DEC $0600                   ; C383
    LDA LDA18                   ; C386
    STA $0854                   ; C389
    JMP LC3CB                   ; C38C
LC38F:
    LDA PadHeld                 ; C38F
    AND #$01                    ; C391
    BEQ LC3AB                   ; C393
    LDA $0600                   ; C395
    CMP #$F8                    ; C398
    BCS LC3AB                   ; C39A
    INC $0600                   ; C39C
    INC $0600                   ; C39F
    LDA LDA19                   ; C3A2
    STA $0854                   ; C3A5
    JMP LC3CB                   ; C3A8
LC3AB:
    LDA $0857                   ; C3AB
    CMP #$00                    ; C3AE
    BEQ LC3C0                   ; C3B0
    LDA LDA1A                   ; C3B2
    STA $0854                   ; C3B5
    LDA #$00                    ; C3B8
    STA $0857                   ; C3BA
    JMP LC3CB                   ; C3BD
LC3C0:
    LDA LDA17                   ; C3C0
    STA $0854                   ; C3C3
    LDA #$01                    ; C3C6
    STA $0857                   ; C3C8
LC3CB:
    RTS                         ; C3CB
DrawAllSprites:
; score digits $0D03-$0D06 plus a fixed 0 at Y $20, enemy slots, shots, player, energy digits $0868/$0867 at Y $D8; also counts energy down every $60 frames and starts the player explosion at 0
    JSR JmpClrACTFun            ; C3CC
    LDA $0D00                   ; C3CF
    CMP #$FF                    ; C3D2
    BNE LC3E0                   ; C3D4
    LDA #$06                    ; C3D6
    STA $0868                   ; C3D8
    LDA #$09                    ; C3DB
    STA $0867                   ; C3DD
LC3E0:
    LDA $0896                   ; C3E0
    CMP #$FF                    ; C3E3
    BNE LC3F3                   ; C3E5
    LDA LDC79                   ; C3E7
    LDX $0897                   ; C3EA
    LDY $0898                   ; C3ED
    JSR DrawSpriteAt            ; C3F0
LC3F3:
    LDA $0892                   ; C3F3
    CMP #$00                    ; C3F6
    BEQ LC464                   ; C3F8
    LDA $0D01                   ; C3FA
    CMP #$00                    ; C3FD
    BNE LC407                   ; C3FF
    .byte $20,$FF,$AC,$4C,$1E,$C4
LC407:
    CMP #$01                    ; C407
    BNE LC411                   ; C409
    JSR MoveBurstShotsB         ; C40B
    JMP LC41E                   ; C40E
LC411:
    CMP #$02                    ; C411
    BNE LC41B                   ; C413
    JSR MoveBurstShotsA         ; C415
    JMP LC41E                   ; C418
LC41B:
    JSR MoveBurstShotsB         ; C41B
LC41E:
    LDA $0894                   ; C41E
    CMP #$25                    ; C421
    BCS LC457                   ; C423
    INC $0893                   ; C425
    LDA $0893                   ; C428
    CMP #$08                    ; C42B
    BCC LC443                   ; C42D
    LDA #$00                    ; C42F
    STA $0893                   ; C431
    INC $0894                   ; C434
    LDA $0894                   ; C437
    CMP #$25                    ; C43A
    BCC LC443                   ; C43C
    LDA #$00                    ; C43E
    STA $0894                   ; C440
LC443:
    LDY $0894                   ; C443
    LDA LDF4D,Y                 ; C446
    LDX $086B                   ; C449
    LDY $086C                   ; C44C
    JSR DrawSpriteAt            ; C44F
    LDA #$00                    ; C452
    STA $086D                   ; C454
LC457:
    DEC $0892                   ; C457
    LDA $0892                   ; C45A
    CMP #$02                    ; C45D
    BCS LC464                   ; C45F
    JMP FinishStage             ; C461
LC464:
    LDA LDDD5                   ; C464
    LDX #$90                    ; C467
    LDY #$20                    ; C469
    JSR DrawSpriteAt            ; C46B
    LDY $0D03                   ; C46E
    LDA LDDD5,Y                 ; C471
    LDX #$88                    ; C474
    LDY #$20                    ; C476
    JSR DrawSpriteAt            ; C478
    LDY $0D04                   ; C47B
    LDA LDDD5,Y                 ; C47E
    LDX #$80                    ; C481
    LDY #$20                    ; C483
    JSR DrawSpriteAt            ; C485
    LDY $0D05                   ; C488
    LDA LDDD5,Y                 ; C48B
    LDX #$78                    ; C48E
    LDY #$20                    ; C490
    JSR DrawSpriteAt            ; C492
    LDY $0D06                   ; C495
    LDA LDDD5,Y                 ; C498
    LDX #$70                    ; C49B
    LDY #$20                    ; C49D
    JSR DrawSpriteAt            ; C49F
    LDA $0885                   ; C4A2
    CMP #$00                    ; C4A5
    BEQ LC4B5                   ; C4A7
    LDA LDB4A                   ; C4A9
    LDX $0886                   ; C4AC
    LDY $0887                   ; C4AF
    JSR DrawSpriteAt            ; C4B2
LC4B5:
    LDA #$00                    ; C4B5
    STA $0602                   ; C4B7
LC4BA:
    LDY $0602                   ; C4BA
    LDA $0950,Y                 ; C4BD
    CMP $0853                   ; C4C0
    BEQ LC4D4                   ; C4C3
    INC $0853                   ; C4C5
    LDA #$02                    ; C4C8
    BCC LC4D1                   ; C4CA
    LDA #$00                    ; C4CC
    STA $0853                   ; C4CE
LC4D1:
    JMP LC502                   ; C4D1
LC4D4:
    INC $0853                   ; C4D4
    LDA #$02                    ; C4D7
    BCC LC4E0                   ; C4D9
    LDA #$00                    ; C4DB
    STA $0853                   ; C4DD
LC4E0:
    LDA $0900,Y                 ; C4E0
    CMP #$00                    ; C4E3
    BEQ LC502                   ; C4E5
    LDA $0920,Y                 ; C4E7
    STA $083C                   ; C4EA
    LDA $0910,Y                 ; C4ED
    STA $0899                   ; C4F0
    LDY $0D07                   ; C4F3
    LDA LDB4B,Y                 ; C4F6
    LDX $0899                   ; C4F9
    LDY $083C                   ; C4FC
    JSR DrawSpriteAt            ; C4FF
LC502:
    INC $0602                   ; C502
    LDA $0602                   ; C505
    CMP #$0F                    ; C508
    BCC LC4BA                   ; C50A
    LDY #$00                    ; C50C
LC50E:
    LDA EVTAngle,Y              ; C50E
    CMP #$00                    ; C511
    BEQ LC53F                   ; C513
    LDA EVTAngle,Y              ; C515
    STA $0602                   ; C518
    LDX $0602                   ; C51B
    LDA LDB51,X                 ; C51E
    STA $0858                   ; C521
    LDA EVTAngle,Y              ; C524
    SEC                         ; C527
    SBC #$01                    ; C528
    STA EVTAngle,Y              ; C52A
    LDA EVTSpeed,Y              ; C52D
    STA $0602                   ; C530
    LDA $0858                   ; C533
    LDX EVTParent,Y             ; C536
    LDY $0602                   ; C539
    JSR DrawSpriteAt            ; C53C
LC53F:
    INY                         ; C53F
    STY $0602                   ; C540
    LDA $0602                   ; C543
    CMP #$0F                    ; C546
    BCC LC50E                   ; C548
    LDA $086D                   ; C54A
    CMP #$00                    ; C54D
    BNE LC554                   ; C54F
    JMP LC5D6                   ; C551
LC554:
    LDA $0884                   ; C554
    CMP #$00                    ; C557
    BEQ LC56B                   ; C559
    LDY $0884                   ; C55B
    LDA LDDC3,Y                 ; C55E
    LDX #$81                    ; C561
    LDY #$43                    ; C563
    JSR DrawSpriteAt            ; C565
    DEC $0884                   ; C568
LC56B:
    LDA $089E                   ; C56B
    LDX $086B                   ; C56E
    LDY $086C                   ; C571
    JSR DrawSpriteAt            ; C574
    LDA #$00                    ; C577
    STA $0602                   ; C579
LC57C:
    LDY $0602                   ; C57C
    LDA $0C00,Y                 ; C57F
    CMP #$00                    ; C582
    BEQ LC598                   ; C584
    LDA $0C40,Y                 ; C586
    STA $0846                   ; C589
    LDA LDC78                   ; C58C
    LDX $0C20,Y                 ; C58F
    LDY $0846                   ; C592
    JSR DrawSpriteAt            ; C595
LC598:
    INC $0602                   ; C598
    LDA $0602                   ; C59B
    CMP #$20                    ; C59E
    BCC LC57C                   ; C5A0
    LDA #$00                    ; C5A2
    STA $0602                   ; C5A4
LC5A7:
    LDX $0602                   ; C5A7
    LDA $0D20,X                 ; C5AA
    CMP #$00                    ; C5AD
    BEQ LC5C9                   ; C5AF
    LDA $0D30,X                 ; C5B1
    STA $0845                   ; C5B4
    LDA $0D40,X                 ; C5B7
    .byte $8D,$46,$08,$AD,$4A,$DF,$AE,$45,$08,$AC,$46,$08,$20,$96,$E4
LC5C9:
    INC $0602                   ; C5C9
    LDA $0602                   ; C5CC
    CMP #$10                    ; C5CF
    BCC LC5A7                   ; C5D1
    JSR MoveAimedShots          ; C5D3
LC5D6:
    LDA $060E                   ; C5D6
    CMP #$00                    ; C5D9
    BNE LC5EC                   ; C5DB
    LDA $0854                   ; C5DD
    LDX $0600                   ; C5E0
    LDY $0601                   ; C5E3
    JSR DrawSpriteAt            ; C5E6
    JMP LC5EF                   ; C5E9
LC5EC:
    DEC $060E                   ; C5EC
LC5EF:
    LDX #$00                    ; C5EF
LC5F1:
    STX $0609                   ; C5F1
    LDA $0650,X                 ; C5F4
    CMP #$00                    ; C5F7
    BEQ LC613                   ; C5F9
    LDA $0610,X                 ; C5FB
    STA $0606                   ; C5FE
    LDA $0630,X                 ; C601
    STA $0607                   ; C604
    LDA $0670,X                 ; C607
    LDX $0606                   ; C60A
    LDY $0607                   ; C60D
    JSR DrawSpriteAt            ; C610
LC613:
    INC $0609                   ; C613
    LDX $0609                   ; C616
    LDA $0609                   ; C619
    CMP #$20                    ; C61C
    BCC LC5F1                   ; C61E
    LDY #$00                    ; C620
LC622:
    LDA $09D0,Y                 ; C622
    CMP #$00                    ; C625
    BEQ LC67A                   ; C627
    LDX $0A00,Y                 ; C629
    LDA $0610,X                 ; C62C
    STA $09E0,Y                 ; C62F
    LDA $0630,X                 ; C632
    STA $085A                   ; C635
    LDA $085A                   ; C638
    CLC                         ; C63B
    ADC #$02                    ; C63C
    STA $09F0,Y                 ; C63E
    LDA $09F0,Y                 ; C641
    CMP #$20                    ; C644
    BCS LC650                   ; C646
    LDA #$00                    ; C648
    STA $09D0,Y                 ; C64A
    JMP LC67A                   ; C64D
LC650:
    LDA $09D0,Y                 ; C650
    STA $0602                   ; C653
    LDX $0602                   ; C656
    LDA LDB51,X                 ; C659
    STA $0859                   ; C65C
    LDA $09D0,Y                 ; C65F
    SEC                         ; C662
    SBC #$01                    ; C663
    STA $09D0,Y                 ; C665
    LDA $09F0,Y                 ; C668
    STA $0602                   ; C66B
    LDA $0859                   ; C66E
    LDX $09E0,Y                 ; C671
    LDY $0602                   ; C674
    JSR DrawSpriteAt            ; C677
LC67A:
    INY                         ; C67A
    STY $0602                   ; C67B
    LDA $0602                   ; C67E
    CMP #$0F                    ; C681
    BCC LC622                   ; C683
    LDA #$00                    ; C685
    STA $0846                   ; C687
LC68A:
    LDY $0846                   ; C68A
    LDA $0A20,Y                 ; C68D
    CMP #$00                    ; C690
    BNE LC697                   ; C692
    JMP LC6A9                   ; C694
LC697:
    LDA $0A60,Y                 ; C697
    STA $0607                   ; C69A
    LDA LDC77                   ; C69D
    LDX $0A40,Y                 ; C6A0
    LDY $0607                   ; C6A3
    JSR DrawSpriteAt            ; C6A6
LC6A9:
    INC $0846                   ; C6A9
    LDA $0846                   ; C6AC
    CMP #$20                    ; C6AF
    BCC LC68A                   ; C6B1
    LDA $0866                   ; C6B3
    CMP #$00                    ; C6B6
    BEQ LC6D1                   ; C6B8
    LDA #$04                    ; C6BA
    STA $060E                   ; C6BC
    LDY $0866                   ; C6BF
    LDA LDB51,Y                 ; C6C2
    LDX $0600                   ; C6C5
    LDY $0601                   ; C6C8
    JSR DrawSpriteAt            ; C6CB
    DEC $0866                   ; C6CE
LC6D1:
    LDA $086A                   ; C6D1
    CMP #$00                    ; C6D4
    BEQ LC6DB                   ; C6D6
    JMP LC71D                   ; C6D8
LC6DB:
    INC $0869                   ; C6DB
    LDA $0869                   ; C6DE
    CMP #$60                    ; C6E1
    BCC LC71D                   ; C6E3
    LDA #$00                    ; C6E5
    STA $0869                   ; C6E7
    LDA $0867                   ; C6EA
    CMP #$00                    ; C6ED
    BNE LC71A                   ; C6EF
    LDA $0868                   ; C6F1
    CMP #$00                    ; C6F4
    BEQ LC703                   ; C6F6
    DEC $0868                   ; C6F8
    LDA #$09                    ; C6FB
    STA $0867                   ; C6FD
    JMP LC71D                   ; C700
LC703:
    LDA #$FF                    ; C703
    STA $086A                   ; C705
    LDA #$20                    ; C708
    STA EVTXPosiL               ; C70A
    LDA #$15                    ; C70D
    STA $05CD                   ; C70F
    LDA #$20                    ; C712
    STA $060E                   ; C714
    JMP LC71D                   ; C717
LC71A:
    DEC $0867                   ; C71A
LC71D:
    LDY $0867                   ; C71D
    LDA LDDD5,Y                 ; C720
    LDX #$E8                    ; C723
    LDY #$D8                    ; C725
    JSR DrawSpriteAt            ; C727
    LDY $0868                   ; C72A
    LDA LDDD5,Y                 ; C72D
    LDX #$E0                    ; C730
    LDY #$D8                    ; C732
    JSR DrawSpriteAt            ; C734
    LDA LDB43                   ; C737
    LDX #$D5                    ; C73A
    LDY #$D8                    ; C73C
    JSR DrawSpriteAt            ; C73E
    LDA EVTXPosiL               ; C741
    CMP #$00                    ; C744
    BEQ LC76E                   ; C746
    CMP #$02                    ; C748
    BCC LC76B                   ; C74A
    DEC EVTXPosiL               ; C74C
    LDA #$20                    ; C74F
    STA $060E                   ; C751
    LDA #$FF                    ; C754
    STA $089F                   ; C756
    LDY EVTXPosiL               ; C759
    LDA LDB59,Y                 ; C75C
    LDX $0600                   ; C75F
    LDY $0601                   ; C762
    JSR DrawSpriteAt            ; C765
    JMP LC76E                   ; C768
LC76B:
    JMP ShowGameOver            ; C76B
LC76E:
    RTS                         ; C76E
UpdateEnemyWaves:
; counts $0608; wave type $0848 from the stage table (DC7A/DCFD/DD3F/DD81 by $0D01) at index $0864; calls a spawner at set counts
    INC $0608                   ; C76F
    LDA $0D01                   ; C772
    CMP #$00                    ; C775
    BNE LC785                   ; C777
    LDY $0864                   ; C779
    LDA LDC7A,Y                 ; C77C
    STA $0848                   ; C77F
    JMP LC7AE                   ; C782
LC785:
    CMP #$01                    ; C785
    BNE LC795                   ; C787
    LDY $0864                   ; C789
    LDA LDCFD,Y                 ; C78C
    STA $0848                   ; C78F
    JMP LC7AE                   ; C792
LC795:
    CMP #$02                    ; C795
    BNE LC7A5                   ; C797
    LDY $0864                   ; C799
    LDA LDD3F,Y                 ; C79C
    STA $0848                   ; C79F
    JMP LC7AE                   ; C7A2
LC7A5:
    LDY $0864                   ; C7A5
    LDA LDD81,Y                 ; C7A8
    STA $0848                   ; C7AB
LC7AE:
    LDA $0848                   ; C7AE
    CMP #$00                    ; C7B1
    BNE LC7B8                   ; C7B3
    JMP LC816                   ; C7B5
LC7B8:
    CMP #$01                    ; C7B8
    BNE LC7BF                   ; C7BA
    JMP LC839                   ; C7BC
LC7BF:
    CMP #$02                    ; C7BF
    BNE LC7C6                   ; C7C1
    JMP LC85C                   ; C7C3
LC7C6:
    CMP #$03                    ; C7C6
    BNE LC7CD                   ; C7C8
    JMP LC883                   ; C7CA
LC7CD:
    CMP #$04                    ; C7CD
    BNE LC7D4                   ; C7CF
    JMP LC8AA                   ; C7D1
LC7D4:
    CMP #$05                    ; C7D4
    BNE LC7DB                   ; C7D6
    JMP LC8D1                   ; C7D8
LC7DB:
    CMP #$06                    ; C7DB
    BNE LC7E2                   ; C7DD
    JMP LC8F8                   ; C7DF
LC7E2:
    CMP #$07                    ; C7E2
    BNE LC7E9                   ; C7E4
    JMP LC91F                   ; C7E6
LC7E9:
    CMP #$08                    ; C7E9
    BNE LC7F0                   ; C7EB
    JMP LC946                   ; C7ED
LC7F0:
    CMP #$09                    ; C7F0
    BNE LC7F7                   ; C7F2
    JMP LC969                   ; C7F4
LC7F7:
    CMP #$0A                    ; C7F7
    BNE LC7FE                   ; C7F9
    JMP LC98C                   ; C7FB
LC7FE:
    CMP #$0B                    ; C7FE
    BNE LC805                   ; C800
    JMP LC9AA                   ; C802
LC805:
    CMP #$0C                    ; C805
    BNE LC80C                   ; C807
    JMP LC9C8                   ; C809
LC80C:
    CMP #$0D                    ; C80C
    BNE LC813                   ; C80E
    JMP RunWaveType0D           ; C810
LC813:
    JMP UpdateEnemyWavesDone    ; C813
LC816:
    LDA $0608                   ; C816
    CMP #$10                    ; C819
    BEQ LC833                   ; C81B
    CMP #$18                    ; C81D
    BEQ LC833                   ; C81F
    CMP #$20                    ; C821
    BEQ LC833                   ; C823
    LDY $0864                   ; C825
    CMP LDCBC,Y                 ; C828
    BNE LC830                   ; C82B
    JMP NextEnemyWave           ; C82D
LC830:
    JMP UpdateEnemyWavesDone    ; C830
LC833:
    JSR SpawnEnemy10Left        ; C833
    JMP UpdateEnemyWavesDone    ; C836
LC839:
    LDA $0608                   ; C839
    CMP #$10                    ; C83C
    BEQ LC856                   ; C83E
    CMP #$18                    ; C840
    BEQ LC856                   ; C842
    CMP #$20                    ; C844
    BEQ LC856                   ; C846
    LDY $0864                   ; C848
    CMP LDCBC,Y                 ; C84B
    BNE LC853                   ; C84E
    JMP NextEnemyWave           ; C850
LC853:
    JMP UpdateEnemyWavesDone    ; C853
LC856:
    JSR SpawnEnemy20Right       ; C856
    JMP UpdateEnemyWavesDone    ; C859
LC85C:
    LDA $0608                   ; C85C
    CMP #$10                    ; C85F
    BEQ LC87D                   ; C861
    CMP #$1B                    ; C863
    BEQ LC87D                   ; C865
    CMP #$26                    ; C867
    BEQ LC87D                   ; C869
    CMP #$31                    ; C86B
    BEQ LC87D                   ; C86D
    LDY $0864                   ; C86F
    CMP LDCBC,Y                 ; C872
    BNE LC87A                   ; C875
    JMP NextEnemyWave           ; C877
LC87A:
    JMP UpdateEnemyWavesDone    ; C87A
LC87D:
    JSR SpawnEnemy30Left        ; C87D
    JMP UpdateEnemyWavesDone    ; C880
LC883:
    LDA $0608                   ; C883
    CMP #$10                    ; C886
    BEQ LC8A4                   ; C888
    CMP #$1B                    ; C88A
    BEQ LC8A4                   ; C88C
    CMP #$26                    ; C88E
    BEQ LC8A4                   ; C890
    CMP #$31                    ; C892
    BEQ LC8A4                   ; C894
    LDY $0864                   ; C896
    CMP LDCBC,Y                 ; C899
    BNE LC8A1                   ; C89C
    JMP NextEnemyWave           ; C89E
LC8A1:
    JMP UpdateEnemyWavesDone    ; C8A1
LC8A4:
    JSR SpawnEnemy40Right       ; C8A4
    JMP UpdateEnemyWavesDone    ; C8A7
LC8AA:
    LDA $0608                   ; C8AA
    CMP #$10                    ; C8AD
    BEQ LC8CB                   ; C8AF
    CMP #$18                    ; C8B1
    BEQ LC8CB                   ; C8B3
    CMP #$20                    ; C8B5
    BEQ LC8CB                   ; C8B7
    CMP #$28                    ; C8B9
    BEQ LC8CB                   ; C8BB
    LDY $0864                   ; C8BD
    CMP LDCBC,Y                 ; C8C0
    BNE LC8C8                   ; C8C3
    JMP NextEnemyWave           ; C8C5
LC8C8:
    JMP UpdateEnemyWavesDone    ; C8C8
LC8CB:
    JSR SpawnEnemy50Or60Left    ; C8CB
    JMP UpdateEnemyWavesDone    ; C8CE
LC8D1:
    LDA $0608                   ; C8D1
    CMP #$10                    ; C8D4
    BEQ LC8F2                   ; C8D6
    CMP #$18                    ; C8D8
    BEQ LC8F2                   ; C8DA
    CMP #$20                    ; C8DC
    BEQ LC8F2                   ; C8DE
    CMP #$28                    ; C8E0
    BEQ LC8F2                   ; C8E2
    LDY $0864                   ; C8E4
    CMP LDCBC,Y                 ; C8E7
    BNE LC8EF                   ; C8EA
    JMP NextEnemyWave           ; C8EC
LC8EF:
    JMP UpdateEnemyWavesDone    ; C8EF
LC8F2:
    JSR SpawnEnemy50Or60Right   ; C8F2
    JMP UpdateEnemyWavesDone    ; C8F5
LC8F8:
    LDA $0608                   ; C8F8
    CMP #$10                    ; C8FB
    BEQ LC919                   ; C8FD
    CMP #$18                    ; C8FF
    BEQ LC919                   ; C901
    CMP #$20                    ; C903
    BEQ LC919                   ; C905
    CMP #$28                    ; C907
    BEQ LC919                   ; C909
    LDY $0864                   ; C90B
    CMP LDCBC,Y                 ; C90E
    BNE LC916                   ; C911
    JMP NextEnemyWave           ; C913
LC916:
    JMP UpdateEnemyWavesDone    ; C916
LC919:
    JSR SpawnEnemy70Left        ; C919
    JMP UpdateEnemyWavesDone    ; C91C
LC91F:
    LDA $0608                   ; C91F
    CMP #$10                    ; C922
    BEQ LC940                   ; C924
    CMP #$18                    ; C926
    BEQ LC940                   ; C928
    CMP #$20                    ; C92A
    BEQ LC940                   ; C92C
    CMP #$28                    ; C92E
    BEQ LC940                   ; C930
    LDY $0864                   ; C932
    CMP LDCBC,Y                 ; C935
    BNE LC93D                   ; C938
    JMP NextEnemyWave           ; C93A
LC93D:
    JMP UpdateEnemyWavesDone    ; C93D
LC940:
    JSR SpawnEnemy80Right       ; C940
    JMP UpdateEnemyWavesDone    ; C943
LC946:
    LDA $0608                   ; C946
    CMP #$10                    ; C949
    BEQ LC963                   ; C94B
    CMP #$18                    ; C94D
    BEQ LC963                   ; C94F
    CMP #$20                    ; C951
    BEQ LC963                   ; C953
    LDY $0864                   ; C955
    CMP LDCBC,Y                 ; C958
    BNE LC960                   ; C95B
    JMP NextEnemyWave           ; C95D
LC960:
    JMP UpdateEnemyWavesDone    ; C960
LC963:
    JSR SpawnEnemy90Left        ; C963
    JMP UpdateEnemyWavesDone    ; C966
LC969:
    LDA $0608                   ; C969
    CMP #$10                    ; C96C
    BEQ LC986                   ; C96E
    CMP #$18                    ; C970
    BEQ LC986                   ; C972
    CMP #$20                    ; C974
    BEQ LC986                   ; C976
    LDY $0864                   ; C978
    CMP LDCBC,Y                 ; C97B
    BNE LC983                   ; C97E
    JMP NextEnemyWave           ; C980
LC983:
    JMP UpdateEnemyWavesDone    ; C983
LC986:
    JSR SpawnEnemy90Right       ; C986
    JMP UpdateEnemyWavesDone    ; C989
LC98C:
    LDA $0608                   ; C98C
    CMP #$10                    ; C98F
    BEQ LC9A1                   ; C991
    LDY $0864                   ; C993
    CMP LDCBC,Y                 ; C996
    BNE LC99E                   ; C999
    JMP NextEnemyWave           ; C99B
LC99E:
    JMP UpdateEnemyWavesDone    ; C99E
LC9A1:
    JSR SpawnEnemyB0Left        ; C9A1
    JSR SpawnEnemyC0Right       ; C9A4
    JMP UpdateEnemyWavesDone    ; C9A7
LC9AA:
    LDA $0608                   ; C9AA
    CMP #$10                    ; C9AD
    BEQ LC9BF                   ; C9AF
    LDY $0864                   ; C9B1
    CMP LDCBC,Y                 ; C9B4
    BNE LC9BC                   ; C9B7
    JMP NextEnemyWave           ; C9B9
LC9BC:
    JMP UpdateEnemyWavesDone    ; C9BC
LC9BF:
    JSR SpawnEnemyD0Left        ; C9BF
    JSR SpawnEnemyD0Right       ; C9C2
    JMP UpdateEnemyWavesDone    ; C9C5
LC9C8:
    LDA $0D01                   ; C9C8
    CMP #$02                    ; C9CB
    BCC LC9EA                   ; C9CD
    LDA $0608                   ; C9CF
    CMP #$10                    ; C9D2
    BEQ LC9E4                   ; C9D4
    LDY $0864                   ; C9D6
    CMP LDCBC,Y                 ; C9D9
    BNE LC9E1                   ; C9DC
    JMP NextEnemyWave           ; C9DE
LC9E1:
    JMP UpdateEnemyWavesDone    ; C9E1
LC9E4:
    JSR SpawnEnemyE0Left        ; C9E4
    JMP UpdateEnemyWavesDone    ; C9E7
LC9EA:
    LDA $0608                   ; C9EA
    CMP #$10                    ; C9ED
    BEQ LCA07                   ; C9EF
    CMP #$1A                    ; C9F1
    BEQ LCA07                   ; C9F3
    CMP #$24                    ; C9F5
    BEQ LCA07                   ; C9F7
    LDY $0864                   ; C9F9
    CMP LDCBC,Y                 ; C9FC
    BNE LCA04                   ; C9FF
    JMP NextEnemyWave           ; CA01
LCA04:
    JMP UpdateEnemyWavesDone    ; CA04
LCA07:
    JSR SpawnEnemyD2Left        ; CA07
    JSR SpawnEnemyD4Right       ; CA0A
    JMP UpdateEnemyWavesDone    ; CA0D
RunWaveType0D:
; UpdateEnemyWaves for wave type $0D: SpawnEnemyD5Center at count $10, NextEnemyWave at the count from $DCBC
    LDA $0608                   ; CA10
    CMP #$10                    ; CA13
    BEQ LCA25                   ; CA15
    LDY $0864                   ; CA17
    CMP LDCBC,Y                 ; CA1A
    BNE LCA22                   ; CA1D
    JMP NextEnemyWave           ; CA1F
LCA22:
    JMP UpdateEnemyWavesDone    ; CA22
LCA25:
    JSR SpawnEnemyD5Center      ; CA25
    JMP UpdateEnemyWavesDone    ; CA28
NextEnemyWave:
; $0608 = 0, $0864 + 1
    LDA #$00                    ; CA2B
    STA $0608                   ; CA2D
    INC $0864                   ; CA30
UpdateEnemyWavesDone:
; the RTS that ends UpdateEnemyWaves (shared by all wave types)
    RTS                         ; CA33
SpawnEnemy10Left:
; first free slot ($0650,X = 0): kind $10, X $18, Y 0, HP $09B0 = 1, $0603 + 1
    LDX #$00                    ; CA34
LCA36:
    LDA $0650,X                 ; CA36
    CMP #$00                    ; CA39
    BNE LCA6F                   ; CA3B
    LDA #$10                    ; CA3D
    STA $0650,X                 ; CA3F
    INC $0603                   ; CA42
    LDA #$18                    ; CA45
    STA $0610,X                 ; CA47
    LDA #$00                    ; CA4A
    STA $0630,X                 ; CA4C
    LDA #$01                    ; CA4F
    STA $09B0,X                 ; CA51
    LDA $0D01                   ; CA54
    CMP #$01                    ; CA57
    BEQ LCA68                   ; CA59
    CMP #$03                    ; CA5B
    BEQ LCA68                   ; CA5D
    LDA LDA1B                   ; CA5F
    STA $0670,X                 ; CA62
    JMP LCA6E                   ; CA65
LCA68:
    LDA LDA1B                   ; CA68
    STA $0670,X                 ; CA6B
LCA6E:
    RTS                         ; CA6E
LCA6F:
    INX                         ; CA6F
    JMP LCA36                   ; CA70
SpawnEnemy20Right:
; kind $20, X $D8, Y 0, HP 1
    LDX #$00                    ; CA73
LCA75:
    LDA $0650,X                 ; CA75
    CMP #$00                    ; CA78
    BNE LCAAC                   ; CA7A
    LDA #$20                    ; CA7C
    STA $0650,X                 ; CA7E
    INC $0603                   ; CA81
    LDA #$D8                    ; CA84
    STA $0610,X                 ; CA86
    LDA #$00                    ; CA89
    STA $0630,X                 ; CA8B
    LDA #$01                    ; CA8E
    STA $09B0,X                 ; CA90
    LDA $0D01                   ; CA93
    CMP #$01                    ; CA96
    BEQ LCAA5                   ; CA98
    CMP #$03                    ; CA9A
    BEQ LCAA5                   ; CA9C
    LDA LDA1F                   ; CA9E
    STA $0670,X                 ; CAA1
    RTS                         ; CAA4
LCAA5:
    LDA LDA23                   ; CAA5
    STA $0670,X                 ; CAA8
    RTS                         ; CAAB
LCAAC:
    INX                         ; CAAC
    JMP LCA75                   ; CAAD
SpawnEnemy30Left:
; kind $30, X 0, Y $40, HP 1
    LDX #$00                    ; CAB0
LCAB2:
    LDA $0650,X                 ; CAB2
    CMP #$00                    ; CAB5
    BNE LCAF6                   ; CAB7
    LDA #$30                    ; CAB9
    STA $0650,X                 ; CABB
    INC $0603                   ; CABE
    LDA #$00                    ; CAC1
    STA $0610,X                 ; CAC3
    LDA #$40                    ; CAC6
    STA $0630,X                 ; CAC8
    LDA #$01                    ; CACB
    STA $09B0,X                 ; CACD
    LDA $0D01                   ; CAD0
    CMP #$01                    ; CAD3
    BEQ LCAE4                   ; CAD5
    CMP #$03                    ; CAD7
    BEQ LCAE4                   ; CAD9
    LDA LDA67                   ; CADB
    STA $0670,X                 ; CADE
    JMP LCAEA                   ; CAE1
LCAE4:
    LDA LDA27                   ; CAE4
    STA $0670,X                 ; CAE7
LCAEA:
    LDA #$00                    ; CAEA
    STA $0690,X                 ; CAEC
    STA EVTAction,X             ; CAEF
    STA $0940,X                 ; CAF2
    RTS                         ; CAF5
LCAF6:
    INX                         ; CAF6
    JMP LCAB2                   ; CAF7
SpawnEnemy40Right:
; kind $40, X $F0, Y $40, HP 1
    LDX #$00                    ; CAFA
LCAFC:
    LDA $0650,X                 ; CAFC
    CMP #$00                    ; CAFF
    BNE LCB40                   ; CB01
    LDA #$40                    ; CB03
    STA $0650,X                 ; CB05
    INC $0603                   ; CB08
    LDA #$F0                    ; CB0B
    STA $0610,X                 ; CB0D
    LDA #$40                    ; CB10
    STA $0630,X                 ; CB12
    LDA #$01                    ; CB15
    STA $09B0,X                 ; CB17
    LDA $0D01                   ; CB1A
    CMP #$01                    ; CB1D
    BEQ LCB2E                   ; CB1F
    CMP #$03                    ; CB21
    BEQ LCB2E                   ; CB23
    LDA LDAE7                   ; CB25
    STA $0670,X                 ; CB28
    JMP LCB34                   ; CB2B
LCB2E:
    LDA LDAA7                   ; CB2E
    STA $0670,X                 ; CB31
LCB34:
    LDA #$00                    ; CB34
    STA $0690,X                 ; CB36
    STA EVTAction,X             ; CB39
    STA $0940,X                 ; CB3C
    RTS                         ; CB3F
LCB40:
    INX                         ; CB40
    JMP LCAFC                   ; CB41
SpawnEnemy50Or60Left:
; X $30, Y 0; kind $50 or $60 by comparing with player X $0600
    LDX #$00                    ; CB44
LCB46:
    LDA $0650,X                 ; CB46
    CMP #$00                    ; CB49
    BNE LCBAA                   ; CB4B
    LDA #$30                    ; CB4D
    STA $0610,X                 ; CB4F
    LDA #$00                    ; CB52
    STA $0630,X                 ; CB54
    LDA $0601                   ; CB57
    STA $0940,X                 ; CB5A
    LDA $0600                   ; CB5D
    CMP $0610,X                 ; CB60
    BCS LCB68                   ; CB63
    JMP LCB83                   ; CB65
LCB68:
    LDA #$50                    ; CB68
    STA $0650,X                 ; CB6A
    LDA $0600                   ; CB6D
    CLC                         ; CB70
    ADC #$10                    ; CB71
    STA $0602                   ; CB73
    LDA $0602                   ; CB76
    SEC                         ; CB79
    SBC $0610,X                 ; CB7A
    STA EVTAction,X             ; CB7D
    JMP LCB9B                   ; CB80
LCB83:
    LDA #$60                    ; CB83
    STA $0650,X                 ; CB85
    LDA $0610,X                 ; CB88
    CLC                         ; CB8B
    ADC #$10                    ; CB8C
    STA $0602                   ; CB8E
    LDA $0602                   ; CB91
    SEC                         ; CB94
    SBC $0600                   ; CB95
    STA EVTAction,X             ; CB98
LCB9B:
    INC $0603                   ; CB9B
    LDA #$01                    ; CB9E
    STA $09B0,X                 ; CBA0
    LDA LDB27                   ; CBA3
    STA $0670,X                 ; CBA6
    RTS                         ; CBA9
LCBAA:
    INX                         ; CBAA
    JMP LCB46                   ; CBAB
SpawnEnemy50Or60Right:
; X $B0, Y 0; kind $50 or $60 by player X
    LDX #$00                    ; CBAE
LCBB0:
    LDA $0650,X                 ; CBB0
    CMP #$00                    ; CBB3
    BNE LCC14                   ; CBB5
    LDA #$B0                    ; CBB7
    STA $0610,X                 ; CBB9
    LDA #$00                    ; CBBC
    STA $0630,X                 ; CBBE
    LDA $0601                   ; CBC1
    STA $0940,X                 ; CBC4
    LDA $0600                   ; CBC7
    CMP $0610,X                 ; CBCA
    BCS LCBD2                   ; CBCD
    JMP LCBED                   ; CBCF
LCBD2:
    LDA #$50                    ; CBD2
    STA $0650,X                 ; CBD4
    LDA $0600                   ; CBD7
    CLC                         ; CBDA
    ADC #$10                    ; CBDB
    STA $0602                   ; CBDD
    LDA $0602                   ; CBE0
    SEC                         ; CBE3
    SBC $0610,X                 ; CBE4
    STA EVTAction,X             ; CBE7
    JMP LCC05                   ; CBEA
LCBED:
    LDA #$60                    ; CBED
    STA $0650,X                 ; CBEF
    LDA $0610,X                 ; CBF2
    CLC                         ; CBF5
    ADC #$10                    ; CBF6
    STA $0602                   ; CBF8
    LDA $0602                   ; CBFB
    SEC                         ; CBFE
    SBC $0600                   ; CBFF
    STA EVTAction,X             ; CC02
LCC05:
    INC $0603                   ; CC05
    LDA #$01                    ; CC08
    STA $09B0,X                 ; CC0A
    LDA LDB29                   ; CC0D
    STA $0670,X                 ; CC10
    RTS                         ; CC13
LCC14:
    INX                         ; CC14
    JMP LCBB0                   ; CC15
SpawnEnemy70Left:
; kind $70, X 0, Y $20
    LDX #$00                    ; CC18
LCC1A:
    LDA $0650,X                 ; CC1A
    CMP #$00                    ; CC1D
    BNE LCC3F                   ; CC1F
    LDA #$70                    ; CC21
    STA $0650,X                 ; CC23
    INC $0603                   ; CC26
    LDA #$00                    ; CC29
    STA $0610,X                 ; CC2B
    LDA #$20                    ; CC2E
    STA $0630,X                 ; CC30
    LDA #$01                    ; CC33
    STA $09B0,X                 ; CC35
    LDA LDB2B                   ; CC38
    STA $0670,X                 ; CC3B
    RTS                         ; CC3E
LCC3F:
    INX                         ; CC3F
    JMP LCC1A                   ; CC40
SpawnEnemy80Right:
; kind $80, X $F8, Y $20
    LDX #$00                    ; CC43
LCC45:
    LDA $0650,X                 ; CC45
    CMP #$00                    ; CC48
    BNE LCC6A                   ; CC4A
    LDA #$80                    ; CC4C
    STA $0650,X                 ; CC4E
    INC $0603                   ; CC51
    LDA #$F8                    ; CC54
    STA $0610,X                 ; CC56
    LDA #$20                    ; CC59
    STA $0630,X                 ; CC5B
    LDA #$01                    ; CC5E
    STA $09B0,X                 ; CC60
    LDA LDB2D                   ; CC63
    STA $0670,X                 ; CC66
    RTS                         ; CC69
LCC6A:
    INX                         ; CC6A
    JMP LCC45                   ; CC6B
SpawnEnemy90Left:
; kind $90, X $40, Y 0
    LDX #$00                    ; CC6E
LCC70:
    LDA $0650,X                 ; CC70
    CMP #$00                    ; CC73
    BNE LCCA9                   ; CC75
    LDA #$90                    ; CC77
    STA $0650,X                 ; CC79
    INC $0603                   ; CC7C
    LDA #$40                    ; CC7F
    STA $0610,X                 ; CC81
    LDA #$00                    ; CC84
    STA $0630,X                 ; CC86
    LDA #$01                    ; CC89
    STA $09B0,X                 ; CC8B
    LDA $0D01                   ; CC8E
    CMP #$01                    ; CC91
    BEQ LCCA2                   ; CC93
    CMP #$03                    ; CC95
    BEQ LCCA2                   ; CC97
    LDA LDB2F                   ; CC99
    STA $0670,X                 ; CC9C
    JMP LCCA8                   ; CC9F
LCCA2:
    LDA LDB44                   ; CCA2
    STA $0670,X                 ; CCA5
LCCA8:
    RTS                         ; CCA8
LCCA9:
    INX                         ; CCA9
    JMP LCC70                   ; CCAA
SpawnEnemy90Right:
; kind $90, X $B0, Y 0
    LDX #$00                    ; CCAD
LCCAF:
    LDA $0650,X                 ; CCAF
    CMP #$00                    ; CCB2
    BNE LCCD4                   ; CCB4
    LDA #$90                    ; CCB6
    STA $0650,X                 ; CCB8
    INC $0603                   ; CCBB
    LDA #$B0                    ; CCBE
    STA $0610,X                 ; CCC0
    LDA #$00                    ; CCC3
    STA $0630,X                 ; CCC5
    LDA #$01                    ; CCC8
    STA $09B0,X                 ; CCCA
    LDA LDB33                   ; CCCD
    STA $0670,X                 ; CCD0
    RTS                         ; CCD3
LCCD4:
    INX                         ; CCD4
    JMP LCCAF                   ; CCD5
SpawnEnemyB0Left:
; kind $B0, X $40, Y 0
    LDX #$00                    ; CCD8
LCCDA:
    LDA $0650,X                 ; CCDA
    CMP #$00                    ; CCDD
    BNE LCCFF                   ; CCDF
    LDA #$B0                    ; CCE1
    STA $0650,X                 ; CCE3
    INC $0603                   ; CCE6
    LDA #$40                    ; CCE9
    STA $0610,X                 ; CCEB
    LDA #$00                    ; CCEE
    STA $0630,X                 ; CCF0
    LDA #$01                    ; CCF3
    STA $09B0,X                 ; CCF5
    LDA LDB37                   ; CCF8
    STA $0670,X                 ; CCFB
    RTS                         ; CCFE
LCCFF:
    INX                         ; CCFF
    JMP LCCDA                   ; CD00
SpawnEnemyC0Right:
; kind $C0, X $C0, Y 0
    LDX #$00                    ; CD03
LCD05:
    LDA $0650,X                 ; CD05
    CMP #$00                    ; CD08
    BNE LCD2A                   ; CD0A
    LDA #$C0                    ; CD0C
    STA $0650,X                 ; CD0E
    INC $0603                   ; CD11
    LDA #$C0                    ; CD14
    STA $0610,X                 ; CD16
    LDA #$00                    ; CD19
    STA $0630,X                 ; CD1B
    LDA #$01                    ; CD1E
    STA $09B0,X                 ; CD20
    LDA LDB37                   ; CD23
    STA $0670,X                 ; CD26
    RTS                         ; CD29
LCD2A:
    INX                         ; CD2A
    JMP LCD05                   ; CD2B
SpawnEnemyD0Left:
; kind $D0, X $40, Y 0
    LDX #$00                    ; CD2E
LCD30:
    LDA $0650,X                 ; CD30
    CMP #$00                    ; CD33
    BNE LCD55                   ; CD35
    LDA #$D0                    ; CD37
    STA $0650,X                 ; CD39
    INC $0603                   ; CD3C
    LDA #$40                    ; CD3F
    STA $0610,X                 ; CD41
    LDA #$00                    ; CD44
    STA $0630,X                 ; CD46
    LDA #$01                    ; CD49
    STA $09B0,X                 ; CD4B
    LDA LDB41                   ; CD4E
    STA $0670,X                 ; CD51
    RTS                         ; CD54
LCD55:
    INX                         ; CD55
    JMP LCD30                   ; CD56
SpawnEnemyD0Right:
; kind $D0, X $C0, Y 0
    LDX #$00                    ; CD59
LCD5B:
    LDA $0650,X                 ; CD5B
    CMP #$00                    ; CD5E
    BNE LCD80                   ; CD60
    LDA #$D0                    ; CD62
    STA $0650,X                 ; CD64
    INC $0603                   ; CD67
    LDA #$C0                    ; CD6A
    STA $0610,X                 ; CD6C
    LDA #$00                    ; CD6F
    STA $0630,X                 ; CD71
    LDA #$01                    ; CD74
    STA $09B0,X                 ; CD76
    LDA LDB41                   ; CD79
    STA $0670,X                 ; CD7C
    RTS                         ; CD7F
LCD80:
    INX                         ; CD80
    JMP LCD5B                   ; CD81
SpawnEnemyD2Left:
; kind $D2, X $38, Y 0
    LDX #$00                    ; CD84
LCD86:
    LDA $0650,X                 ; CD86
    CMP #$00                    ; CD89
    BNE LCDAB                   ; CD8B
    LDA #$D2                    ; CD8D
    STA $0650,X                 ; CD8F
    INC $0603                   ; CD92
    LDA #$38                    ; CD95
    STA $0610,X                 ; CD97
    LDA #$00                    ; CD9A
    STA $0630,X                 ; CD9C
    LDA #$01                    ; CD9F
    STA $09B0,X                 ; CDA1
    LDA LDB42                   ; CDA4
    STA $0670,X                 ; CDA7
    RTS                         ; CDAA
LCDAB:
    INX                         ; CDAB
    JMP LCD86                   ; CDAC
SpawnEnemyD4Right:
; kind $D4, X $C8, Y 0
    LDX #$00                    ; CDAF
LCDB1:
    LDA $0650,X                 ; CDB1
    CMP #$00                    ; CDB4
    BNE LCDD6                   ; CDB6
    LDA #$D4                    ; CDB8
    STA $0650,X                 ; CDBA
    INC $0603                   ; CDBD
    LDA #$C8                    ; CDC0
    STA $0610,X                 ; CDC2
    LDA #$00                    ; CDC5
    STA $0630,X                 ; CDC7
    LDA #$01                    ; CDCA
    STA $09B0,X                 ; CDCC
    LDA LDB42                   ; CDCF
    STA $0670,X                 ; CDD2
    RTS                         ; CDD5
LCDD6:
    INX                         ; CDD6
    JMP LCDB1                   ; CDD7
SpawnEnemyD5Center:
; kind $D5, X $80, Y 0, HP 8
    LDX #$00                    ; CDDA
LCDDC:
    LDA $0650,X                 ; CDDC
    CMP #$00                    ; CDDF
    BNE LCE01                   ; CDE1
    LDA #$D5                    ; CDE3
    STA $0650,X                 ; CDE5
    INC $0603                   ; CDE8
    LDA #$80                    ; CDEB
    STA $0610,X                 ; CDED
    LDA #$00                    ; CDF0
    STA $0630,X                 ; CDF2
    LDA #$08                    ; CDF5
    STA $09B0,X                 ; CDF7
    LDA LDF75                   ; CDFA
    STA $0670,X                 ; CDFD
    RTS                         ; CE00
LCE01:
    INX                         ; CE01
    JMP LCDDC                   ; CE02
MoveEnemies:
; Start pressed jumps to the pause loop at $A1D8 first; then moves each of the 32 enemy slots by kind ($0650,X), continuing in bank 0AD
    LDA PadPressed              ; CE05
    CMP #$10                    ; CE07
    BNE ResumeMoveEnemies       ; CE09
    JMP PauseUntilStart         ; CE0B
ResumeMoveEnemies:
; MoveEnemies after the Start test: X = 0, $0602 = $80, into MoveEnemySlot; the pause loop at $A1D8 (bank 0AD) jumps back here
    LDX #$00                    ; CE0E
    LDA #$80                    ; CE10
    STA $0602                   ; CE12
MoveEnemySlot:
; MoveEnemies loop body for slot X by kind $0650,X; StepToNextEnemy (bank 0AD) jumps back here for the next slot
    LDA $0650,X                 ; CE15
    CMP #$10                    ; CE18
    BNE LCE82                   ; CE1A
    INC $0B40,X                 ; CE1C
    LDA $0690,X                 ; CE1F
    CMP #$80                    ; CE22
    BEQ LCE5E                   ; CE24
    INC $0630,X                 ; CE26
    INC $0630,X                 ; CE29
    INC $0630,X                 ; CE2C
    LDA $0630,X                 ; CE2F
    CMP #$8A                    ; CE32
    BCC LCE64                   ; CE34
    LDA LDA1C                   ; CE36
    STA $0670,X                 ; CE39
    LDA $0630,X                 ; CE3C
    CMP #$95                    ; CE3F
    BCC LCE64                   ; CE41
    LDA LDA1D                   ; CE43
    STA $0670,X                 ; CE46
    LDA $0630,X                 ; CE49
    CMP #$A0                    ; CE4C
    BCC LCE64                   ; CE4E
    LDA #$80                    ; CE50
    STA $0690,X                 ; CE52
    LDA LDA1E                   ; CE55
    STA $0670,X                 ; CE58
    JMP LCE64                   ; CE5B
LCE5E:
    DEC $0630,X                 ; CE5E
    DEC $0630,X                 ; CE61
LCE64:
    INC $0610,X                 ; CE64
    INC $0610,X                 ; CE67
    LDA $0610,X                 ; CE6A
    CMP #$F8                    ; CE6D
    BCC LCE7F                   ; CE6F
    DEC $0603                   ; CE71
    LDA #$00                    ; CE74
    STA $0B40,X                 ; CE76
    STA $0650,X                 ; CE79
    STA $0690,X                 ; CE7C
LCE7F:
    JMP StepToNextEnemy         ; CE7F
LCE82:
    CMP #$20                    ; CE82
    BNE LCEEC                   ; CE84
    INC $0B40,X                 ; CE86
    LDA $0690,X                 ; CE89
    CMP #$80                    ; CE8C
    BEQ LCEC8                   ; CE8E
    INC $0630,X                 ; CE90
    INC $0630,X                 ; CE93
    INC $0630,X                 ; CE96
    LDA $0630,X                 ; CE99
    CMP #$8A                    ; CE9C
    BCC LCECE                   ; CE9E
    LDA LDA20                   ; CEA0
    STA $0670,X                 ; CEA3
    LDA $0630,X                 ; CEA6
    CMP #$95                    ; CEA9
    BCC LCECE                   ; CEAB
    LDA LDA21                   ; CEAD
    STA $0670,X                 ; CEB0
    LDA $0630,X                 ; CEB3
    CMP #$A0                    ; CEB6
    BCC LCECE                   ; CEB8
    LDA #$80                    ; CEBA
    STA $0690,X                 ; CEBC
    LDA LDA22                   ; CEBF
    STA $0670,X                 ; CEC2
    JMP LCECE                   ; CEC5
LCEC8:
    DEC $0630,X                 ; CEC8
    DEC $0630,X                 ; CECB
LCECE:
    DEC $0610,X                 ; CECE
    DEC $0610,X                 ; CED1
    LDA $0610,X                 ; CED4
    CMP #$08                    ; CED7
    BCS LCEE9                   ; CED9
    DEC $0603                   ; CEDB
    LDA #$00                    ; CEDE
    STA $0B40,X                 ; CEE0
    STA $0650,X                 ; CEE3
    STA $0690,X                 ; CEE6
LCEE9:
    JMP StepToNextEnemy         ; CEE9
LCEEC:
    CMP #$30                    ; CEEC
    BNE LCF6B                   ; CEEE
    INC $0B40,X                 ; CEF0
    LDA $0690,X                 ; CEF3
    CMP #$80                    ; CEF6
    BEQ LCF1A                   ; CEF8
    INC $0610,X                 ; CEFA
    INC $0610,X                 ; CEFD
    LDA $0610,X                 ; CF00
    CMP #$60                    ; CF03
    BCC LCF51                   ; CF05
    CMP #$F8                    ; CF07
    BCS LCF54                   ; CF09
    LDA $0690,X                 ; CF0B
    CMP #$00                    ; CF0E
    BNE LCF51                   ; CF10
    LDA #$80                    ; CF12
    STA $0690,X                 ; CF14
    JMP LCF51                   ; CF17
LCF1A:
    STX $0845                   ; CF1A
    JSR StepEnemy30Path         ; CF1D
    LDA EVTAction,X             ; CF20
    CMP #$3F                    ; CF23
    BCC LCF51                   ; CF25
    LDA #$00                    ; CF27
    STA EVTAction,X             ; CF29
    STA $0940,X                 ; CF2C
    STA $0960,X                 ; CF2F
    LDA #$C0                    ; CF32
    STA $0690,X                 ; CF34
    LDA $0D01                   ; CF37
    CMP #$01                    ; CF3A
    BEQ LCF4B                   ; CF3C
    CMP #$03                    ; CF3E
    BEQ LCF4B                   ; CF40
    LDA LDA67                   ; CF42
    STA $0670,X                 ; CF45
    JMP StepToNextEnemy         ; CF48
LCF4B:
    LDA LDA27                   ; CF4B
    STA $0670,X                 ; CF4E
LCF51:
    JMP StepToNextEnemy         ; CF51
LCF54:
    LDA #$00                    ; CF54
    STA $0B40,X                 ; CF56
    STA $0650,X                 ; CF59
    STA $0690,X                 ; CF5C
    STA EVTAction,X             ; CF5F
    STA $0940,X                 ; CF62
    STA $0960,X                 ; CF65
    JMP StepToNextEnemy         ; CF68
LCF6B:
    CMP #$40                    ; CF6B
    BNE LCFEA                   ; CF6D
    INC $0B40,X                 ; CF6F
    LDA $0690,X                 ; CF72
    CMP #$80                    ; CF75
    BEQ LCF99                   ; CF77
    DEC $0610,X                 ; CF79
    DEC $0610,X                 ; CF7C
    LDA $0610,X                 ; CF7F
    CMP #$A0                    ; CF82
    BCS LCFD0                   ; CF84
    CMP #$03                    ; CF86
    BCC LCFD3                   ; CF88
    LDA $0690,X                 ; CF8A
    CMP #$00                    ; CF8D
    BNE LCFD0                   ; CF8F
    LDA #$80                    ; CF91
    STA $0690,X                 ; CF93
    JMP LCFD0                   ; CF96
LCF99:
    STX $0845                   ; CF99
    JSR StepEnemy40Path         ; CF9C
    LDA EVTAction,X             ; CF9F
    CMP #$3F                    ; CFA2
    BCC LCFD0                   ; CFA4
    LDA #$00                    ; CFA6
    STA EVTAction,X             ; CFA8
    STA $0940,X                 ; CFAB
    STA $0960,X                 ; CFAE
    LDA #$C0                    ; CFB1
    STA $0690,X                 ; CFB3
    LDA $0D01                   ; CFB6
    CMP #$01                    ; CFB9
    BEQ LCFCA                   ; CFBB
    CMP #$03                    ; CFBD
    BEQ LCFCA                   ; CFBF
    LDA LDAE7                   ; CFC1
    STA $0670,X                 ; CFC4
    JMP LCFD0                   ; CFC7
LCFCA:
    LDA LDAA7                   ; CFCA
    STA $0670,X                 ; CFCD
LCFD0:
    JMP StepToNextEnemy         ; CFD0
LCFD3:
    LDA #$00                    ; CFD3
    STA $0B40,X                 ; CFD5
    STA $0650,X                 ; CFD8
    STA $0690,X                 ; CFDB
    STA EVTAction,X             ; CFDE
    STA $0940,X                 ; CFE1
    STA $0960,X                 ; CFE4
    JMP StepToNextEnemy         ; CFE7
LCFEA:
    CMP #$50                    ; CFEA
    BEQ LCFF1                   ; CFEC
    JMP LD0BE                   ; CFEE
LCFF1:
    INC $0B40,X                 ; CFF1
    LDA $06B0,X                 ; CFF4
    STA $0834                   ; CFF7
    LDA $0610,X                 ; CFFA
    STA $0835                   ; CFFD
    LDA EVTAction,X             ; D000
    STA $0830                   ; D003
    LDA #$00                    ; D006
    STA $0831                   ; D008
    CLC                         ; D00B
    ROL $0830                   ; D00C
    ROL $0831                   ; D00F
    CLC                         ; D012
    ROL $0830                   ; D013
    ROL $0831                   ; D016
    LDA $0830                   ; D019
    CLC                         ; D01C
    ADC $0834                   ; D01D
    STA $0834                   ; D020
    LDA $0831                   ; D023
    ADC $0835                   ; D026
    STA $0835                   ; D029
    LDA $0834                   ; D02C
    STA $06B0,X                 ; D02F
    LDA $0835                   ; D032
    STA $0610,X                 ; D035
    LDA $0610,X                 ; D038
    CMP #$FA                    ; D03B
    BCC LD042                   ; D03D
    JMP LD0AA                   ; D03F
LD042:
    LDA $0940,X                 ; D042
    STA $0831                   ; D045
    LDA #$00                    ; D048
    STA $0830                   ; D04A
    LSR $0831                   ; D04D
    ROR $0830                   ; D050
    LSR $0831                   ; D053
    ROR $0830                   ; D056
    LSR $0831                   ; D059
    ROR $0830                   ; D05C
    LSR $0831                   ; D05F
    ROR $0830                   ; D062
    LSR $0831                   ; D065
    ROR $0830                   ; D068
    LDA $0831                   ; D06B
    CMP #$03                    ; D06E
    BCC LD078                   ; D070
    LSR $0831                   ; D072
    ROR $0830                   ; D075
LD078:
    LDA $06D0,X                 ; D078
    STA $0834                   ; D07B
    LDA $0630,X                 ; D07E
    STA $0835                   ; D081
    LDA $0830                   ; D084
    CLC                         ; D087
    ADC $0834                   ; D088
    STA $0834                   ; D08B
    LDA $0831                   ; D08E
    ADC $0835                   ; D091
    STA $0835                   ; D094
    LDA $0834                   ; D097
    STA $06D0,X                 ; D09A
    LDA $0835                   ; D09D
    STA $0630,X                 ; D0A0
    LDA $0630,X                 ; D0A3
    CMP #$F0                    ; D0A6
    BCC LD0BB                   ; D0A8
LD0AA:
    LDA #$00                    ; D0AA
    STA $0B40,X                 ; D0AC
    STA $0650,X                 ; D0AF
    STA $0690,X                 ; D0B2
    STA EVTAction,X             ; D0B5
    STA $0940,X                 ; D0B8
LD0BB:
    JMP StepToNextEnemy         ; D0BB
LD0BE:
    CMP #$60                    ; D0BE
    BEQ LD0C5                   ; D0C0
    JMP LD192                   ; D0C2
LD0C5:
    INC $0B40,X                 ; D0C5
    LDA $06B0,X                 ; D0C8
    STA $0834                   ; D0CB
    LDA $0610,X                 ; D0CE
    STA $0835                   ; D0D1
    LDA EVTAction,X             ; D0D4
    STA $0830                   ; D0D7
    LDA #$00                    ; D0DA
    STA $0831                   ; D0DC
    CLC                         ; D0DF
    ROL $0830                   ; D0E0
    ROL $0831                   ; D0E3
    CLC                         ; D0E6
    ROL $0830                   ; D0E7
    ROL $0831                   ; D0EA
    LDA $0834                   ; D0ED
    SEC                         ; D0F0
    SBC $0830                   ; D0F1
    STA $0830                   ; D0F4
    LDA $0835                   ; D0F7
    SBC $0831                   ; D0FA
    STA $0831                   ; D0FD
    LDA $0830                   ; D100
    STA $06B0,X                 ; D103
    LDA $0831                   ; D106
    STA $0610,X                 ; D109
    LDA $0610,X                 ; D10C
    CMP #$FA                    ; D10F
    BCC LD116                   ; D111
    JMP LD17E                   ; D113
LD116:
    LDA $0940,X                 ; D116
    STA $0831                   ; D119
    LDA #$00                    ; D11C
    STA $0830                   ; D11E
    LSR $0831                   ; D121
    ROR $0830                   ; D124
    LSR $0831                   ; D127
    ROR $0830                   ; D12A
    LSR $0831                   ; D12D
    ROR $0830                   ; D130
    LSR $0831                   ; D133
    ROR $0830                   ; D136
    LSR $0831                   ; D139
    ROR $0830                   ; D13C
    LDA $0831                   ; D13F
    CMP #$03                    ; D142
    BCC LD14C                   ; D144
    LSR $0831                   ; D146
    ROR $0830                   ; D149
LD14C:
    LDA $06D0,X                 ; D14C
    STA $0834                   ; D14F
    LDA $0630,X                 ; D152
    STA $0835                   ; D155
    LDA $0830                   ; D158
    CLC                         ; D15B
    ADC $0834                   ; D15C
    STA $0834                   ; D15F
    LDA $0831                   ; D162
    ADC $0835                   ; D165
    STA $0835                   ; D168
    LDA $0834                   ; D16B
    STA $06D0,X                 ; D16E
    LDA $0835                   ; D171
    STA $0630,X                 ; D174
    LDA $0630,X                 ; D177
    CMP #$F0                    ; D17A
    BCC LD18F                   ; D17C
LD17E:
    LDA #$00                    ; D17E
    STA $0B40,X                 ; D180
    STA $0650,X                 ; D183
    STA $0690,X                 ; D186
    STA EVTAction,X             ; D189
    STA $0940,X                 ; D18C
LD18F:
    JMP StepToNextEnemy         ; D18F
LD192:
    CMP #$70                    ; D192
    BNE LD1CA                   ; D194
    INC $0B40,X                 ; D196
    INC $0630,X                 ; D199
    INC $0630,X                 ; D19C
    INC $0610,X                 ; D19F
    INC $0610,X                 ; D1A2
    INC $0610,X                 ; D1A5
    LDA $0630,X                 ; D1A8
    LDA $0610,X                 ; D1AB
    CMP #$F8                    ; D1AE
    BCS LD1B9                   ; D1B0
    LDA $0630,X                 ; D1B2
    CMP #$F8                    ; D1B5
    BCC LD1C7                   ; D1B7
LD1B9:
    DEC $0603                   ; D1B9
    LDA #$00                    ; D1BC
    STA $0B40,X                 ; D1BE
    STA $0650,X                 ; D1C1
    STA $0690,X                 ; D1C4
LD1C7:
    JMP StepToNextEnemy         ; D1C7
LD1CA:
    CMP #$80                    ; D1CA
    BNE LD1FF                   ; D1CC
    INC $0B40,X                 ; D1CE
    INC $0630,X                 ; D1D1
    INC $0630,X                 ; D1D4
    DEC $0610,X                 ; D1D7
    DEC $0610,X                 ; D1DA
    DEC $0610,X                 ; D1DD
    LDA $0610,X                 ; D1E0
    CMP #$08                    ; D1E3
    BCC LD1EE                   ; D1E5
    LDA $0630,X                 ; D1E7
    CMP #$F8                    ; D1EA
    BCC LD1FC                   ; D1EC
LD1EE:
    DEC $0603                   ; D1EE
    LDA #$00                    ; D1F1
    STA $0B40,X                 ; D1F3
    STA $0650,X                 ; D1F6
    STA $0690,X                 ; D1F9
LD1FC:
    JMP StepToNextEnemy         ; D1FC
LD1FF:
    CMP #$90                    ; D1FF
    BEQ LD206                   ; D201
    JMP LD346                   ; D203
LD206:
    INC $0B40,X                 ; D206
    LDA $0690,X                 ; D209
    CMP #$80                    ; D20C
    BEQ LD231                   ; D20E
    INC $0630,X                 ; D210
    INC $0630,X                 ; D213
    INC $0630,X                 ; D216
    LDA $0630,X                 ; D219
    CMP #$50                    ; D21C
    BCS LD223                   ; D21E
    JMP LD343                   ; D220
LD223:
    LDA #$80                    ; D223
    STA $0690,X                 ; D225
    STX $0845                   ; D228
    JSR AimEnemy90AtPlayer      ; D22B
    JMP LD343                   ; D22E
LD231:
    INC $0960,X                 ; D231
    LDA $0960,X                 ; D234
    CMP #$03                    ; D237
    BCC LD26C                   ; D239
    LDA #$00                    ; D23B
    STA $0960,X                 ; D23D
    INC EVTConvert,X            ; D240
    LDA EVTConvert,X            ; D243
    CMP #$04                    ; D246
    BCC LD24F                   ; D248
    LDA #$00                    ; D24A
    STA EVTConvert,X            ; D24C
LD24F:
    LDY EVTConvert,X            ; D24F
    LDA $0D01                   ; D252
    CMP #$01                    ; D255
    BEQ LD266                   ; D257
    CMP #$03                    ; D259
    BEQ LD266                   ; D25B
    LDA LDB2F,Y                 ; D25D
    STA $0670,X                 ; D260
    JMP LD26C                   ; D263
LD266:
    LDA LDB44,Y                 ; D266
    STA $0670,X                 ; D269
LD26C:
    LDA EVTAction,X             ; D26C
    STA $0830                   ; D26F
    LDA #$00                    ; D272
    STA $0831                   ; D274
    CLC                         ; D277
    ROL $0830                   ; D278
    ROL $0831                   ; D27B
    CLC                         ; D27E
    ROL $0830                   ; D27F
    ROL $0831                   ; D282
    LDA $0831                   ; D285
    CMP #$02                    ; D288
    BCC LD294                   ; D28A
    LDA #$FF                    ; D28C
    STA $0865                   ; D28E
    JMP LD29B                   ; D291
LD294:
    CLC                         ; D294
    ROL $0830                   ; D295
    ROL $0831                   ; D298
LD29B:
    LDA $06B0,X                 ; D29B
    STA $0834                   ; D29E
    LDA $0610,X                 ; D2A1
    STA $0835                   ; D2A4
    LDA $0830                   ; D2A7
    CLC                         ; D2AA
    ADC $0834                   ; D2AB
    STA $0834                   ; D2AE
    LDA $0831                   ; D2B1
    ADC $0835                   ; D2B4
    STA $0835                   ; D2B7
    LDA $0834                   ; D2BA
    STA $06B0,X                 ; D2BD
    LDA $0835                   ; D2C0
    STA $0610,X                 ; D2C3
    LDA $0940,X                 ; D2C6
    STA $0830                   ; D2C9
    LDA #$00                    ; D2CC
    STA $0831                   ; D2CE
    CLC                         ; D2D1
    ROL $0830                   ; D2D2
    ROL $0831                   ; D2D5
    CLC                         ; D2D8
    ROL $0830                   ; D2D9
    ROL $0831                   ; D2DC
    LDA $0865                   ; D2DF
    CMP #$FF                    ; D2E2
    BEQ LD2ED                   ; D2E4
    CLC                         ; D2E6
    ROL $0830                   ; D2E7
    ROL $0831                   ; D2EA
LD2ED:
    LDA $06D0,X                 ; D2ED
    STA $0834                   ; D2F0
    LDA $0630,X                 ; D2F3
    STA $0835                   ; D2F6
    LDA $0830                   ; D2F9
    CLC                         ; D2FC
    ADC $0834                   ; D2FD
    STA $0834                   ; D300
    LDA $0831                   ; D303
    ADC $0835                   ; D306
    STA $0835                   ; D309
    LDA $0834                   ; D30C
    STA $06D0,X                 ; D30F
    LDA $0835                   ; D312
    STA $0630,X                 ; D315
    LDA $0610,X                 ; D318
    CMP #$FA                    ; D31B
    BCC LD322                   ; D31D
    JMP LD32C                   ; D31F
LD322:
    LDA $0630,X                 ; D322
    CMP #$F8                    ; D325
    BCC LD343                   ; D327
    DEC $0603                   ; D329
LD32C:
    LDA #$00                    ; D32C
    STA $0B40,X                 ; D32E
    STA $0650,X                 ; D331
    STA $0690,X                 ; D334
    STA EVTAction,X             ; D337
    STA $0940,X                 ; D33A
    STA $0960,X                 ; D33D
    STA EVTConvert,X            ; D340
LD343:
    JMP StepToNextEnemy         ; D343
LD346:
    CMP #$A0                    ; D346
    BEQ LD34D                   ; D348
    JMP LD467                   ; D34A
LD34D:
    INC $0B40,X                 ; D34D
    INC $0960,X                 ; D350
    LDA $0960,X                 ; D353
    CMP #$03                    ; D356
    BCC LD377                   ; D358
    LDA #$00                    ; D35A
    STA $0960,X                 ; D35C
    INC EVTConvert,X            ; D35F
    LDA EVTConvert,X            ; D362
    CMP #$04                    ; D365
    BCC LD36E                   ; D367
    LDA #$00                    ; D369
    STA EVTConvert,X            ; D36B
LD36E:
    LDY EVTConvert,X            ; D36E
    LDA LDB33,Y                 ; D371
    STA $0670,X                 ; D374
LD377:
    LDA EVTAction,X             ; D377
    STA $0830                   ; D37A
    LDA #$00                    ; D37D
    STA $0831                   ; D37F
    CLC                         ; D382
    ROL $0830                   ; D383
    ROL $0831                   ; D386
    CLC                         ; D389
    ROL $0830                   ; D38A
    ROL $0831                   ; D38D
    LDA $0865                   ; D390
    CMP #$FF                    ; D393
    BEQ LD39E                   ; D395
    CLC                         ; D397
    ROL $0830                   ; D398
    ROL $0831                   ; D39B
LD39E:
    LDA $06B0,X                 ; D39E
    STA $0834                   ; D3A1
    LDA $0610,X                 ; D3A4
    STA $0835                   ; D3A7
    LDA $0834                   ; D3AA
    SEC                         ; D3AD
    SBC $0830                   ; D3AE
    STA $0834                   ; D3B1
    LDA $0835                   ; D3B4
    SBC $0831                   ; D3B7
    STA $0835                   ; D3BA
    LDA $0834                   ; D3BD
    STA $06B0,X                 ; D3C0
    LDA $0835                   ; D3C3
    STA $0610,X                 ; D3C6
    LDA $0940,X                 ; D3C9
    STA $0830                   ; D3CC
    LDA #$00                    ; D3CF
    STA $0831                   ; D3D1
    CLC                         ; D3D4
    ROL $0830                   ; D3D5
    ROL $0831                   ; D3D8
    CLC                         ; D3DB
    ROL $0830                   ; D3DC
    ROL $0831                   ; D3DF
    LDA $0830                   ; D3E2
    STA $0845                   ; D3E5
    LDA $0831                   ; D3E8
    STA $0846                   ; D3EB
    CLC                         ; D3EE
    ROL $0830                   ; D3EF
    ROL $0831                   ; D3F2
    LDA $0830                   ; D3F5
    CLC                         ; D3F8
    ADC $0845                   ; D3F9
    STA $0830                   ; D3FC
    BCC LD404                   ; D3FF
    INC $0831                   ; D401
LD404:
    LDA $0831                   ; D404
    CLC                         ; D407
    ADC $0846                   ; D408
    STA $0831                   ; D40B
    LDA $06D0,X                 ; D40E
    STA $0834                   ; D411
    LDA $0630,X                 ; D414
    STA $0835                   ; D417
    LDA $0834                   ; D41A
    CLC                         ; D41D
    ADC $0830                   ; D41E
    STA $0834                   ; D421
    LDA $0835                   ; D424
    ADC $0831                   ; D427
    STA $0835                   ; D42A
    LDA $0834                   ; D42D
    STA $06D0,X                 ; D430
    LDA $0835                   ; D433
    STA $0630,X                 ; D436
    LDA $0610,X                 ; D439
    CMP #$06                    ; D43C
    BCS LD443                   ; D43E
    JMP LD44D                   ; D440
LD443:
    LDA $0630,X                 ; D443
    CMP #$FA                    ; D446
    BCC LD464                   ; D448
    DEC $0603                   ; D44A
LD44D:
    LDA #$00                    ; D44D
    STA $0B40,X                 ; D44F
    STA $0650,X                 ; D452
    STA $0690,X                 ; D455
    STA EVTAction,X             ; D458
    STA $0940,X                 ; D45B
    STA $0960,X                 ; D45E
    STA EVTConvert,X            ; D461
LD464:
    JMP StepToNextEnemy         ; D464
LD467:
    CMP #$B0                    ; D467
    BEQ LD46E                   ; D469
    JMP MoveEnemyKindsC0Up      ; D46B
LD46E:
    INC $0B40,X                 ; D46E
    LDA $0690,X                 ; D471
    CMP #$80                    ; D474
    BEQ LD4A5                   ; D476
    INC $0630,X                 ; D478
    INC $0630,X                 ; D47B
    INC $0630,X                 ; D47E
    INC $0630,X                 ; D481
    INC $0630,X                 ; D484
    INC $0630,X                 ; D487
    LDA $0630,X                 ; D48A
    CMP #$A0                    ; D48D
    BCS LD494                   ; D48F
    JMP LD4D3                   ; D491
LD494:
    LDA #$80                    ; D494
    STA $0690,X                 ; D496
    LDA $0610,X                 ; D499
    CLC                         ; D49C
    ADC #$08                    ; D49D
    STA $0610,X                 ; D49F
    JMP LD4D3                   ; D4A2
LD4A5:
    DEC $0630,X                 ; D4A5
    DEC $0630,X                 ; D4A8
    LDA $0940,X                 ; D4AB
    CMP #$09                    ; D4AE
    BCS LD4BE                   ; D4B0
    INC $0940,X                 ; D4B2
    LDY $0940,X                 ; D4B5
    LDA LDB37,Y                 ; D4B8
    STA $0670,X                 ; D4BB
LD4BE:
    LDA $0630,X                 ; D4BE
    CMP #$08                    ; D4C1
    BCS LD4D3                   ; D4C3
    LDA #$00                    ; D4C5
    STA $0B40,X                 ; D4C7
    STA $0650,X                 ; D4CA
    STA $0690,X                 ; D4CD
    STA $0940,X                 ; D4D0
LD4D3:
    JMP StepToNextEnemy         ; D4D3
    .incbin "baserom.bin", $15D4D6, $0541   ; 1% read by CPU
LDA17:
    .byte $00
LDA18:
    .byte $02
LDA19:
    .byte $03
LDA1A:
    .byte $01
LDA1B:
    .byte $1A
LDA1C:
    .byte $1B
LDA1D:
    .byte $1C
LDA1E:
    .byte $1D
LDA1F:
    .byte $1A
LDA20:
    .byte $1B
LDA21:
    .byte $1C
LDA22:
    .byte $1D
LDA23:
    .byte $1A,$1B,$1C,$1D
LDA27:
    .byte $10,$10,$10,$10,$11,$11,$11,$11,$11,$11,$11,$11,$12,$12,$12,$12
    .byte $12,$12,$12,$12,$13,$13,$13,$13,$13,$13,$13,$13,$14,$14,$14,$14
    .byte $14,$14,$14,$14,$15,$15,$15,$15,$15,$15,$15,$15,$16,$16,$16,$16
    .byte $16,$16,$16,$16,$17,$17,$17,$17,$17,$17,$17,$17,$10,$10,$10,$10
LDA67:
    .byte $3A,$3A,$3A,$3A,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3C,$3C,$3C,$3C
    .byte $3C,$3C,$3C,$3C,$3D,$3D,$3D,$3D,$3D,$3D,$3D,$3D,$3E,$3E,$3E,$3E
    .byte $3E,$3E,$3E,$3E,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$40,$40,$40,$40
    .byte $40,$40,$40,$40,$41,$41,$41,$41,$41,$41,$41,$41,$3A,$3A,$3A,$3A
LDAA7:
    .byte $14,$14,$14,$14,$13,$13,$13,$13,$13,$13,$13,$13,$12,$12,$12,$12
    .byte $12,$12,$12,$12,$11,$11,$11,$11,$11,$11,$11,$11,$10,$10,$10,$10
    .byte $10,$10,$10,$10,$17,$17,$17,$17,$17,$17,$17,$17,$16,$16,$16,$16
    .byte $16,$16,$16,$16,$15,$15,$15,$15,$15,$15,$15,$15,$14,$14,$14,$14
LDAE7:
    .byte $3E,$3E,$3E,$3E,$3D,$3D,$3D,$3D,$3D,$3D,$3D,$3D,$3C,$3C,$3C,$3C
    .byte $3C,$3C,$3C,$3C,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3A,$3A,$3A,$3A
    .byte $3A,$3A,$3A,$3A,$41,$41,$41,$41,$41,$41,$41,$41,$40,$40,$40,$40
    .byte $40,$40,$40,$40,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$3E,$3E,$3E,$3E
LDB27:
    .byte $36,$37
LDB29:
    .byte $36,$39
LDB2B:
    .byte $19,$18
LDB2D:
    .byte $18,$19
LDB2F:
    .byte $36,$37,$38,$39
LDB33:
    .byte $36,$39,$38,$37
LDB37:
    .byte $2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33
LDB41:
    .byte $29
LDB42:
    .byte $28
LDB43:
    .byte $0D
LDB44:
    .byte $08,$09,$0A,$0B
LDB48:
    .byte $0E
LDB49:
    .byte $0F
LDB4A:
    .byte $34
LDB4B:
    .byte $04,$05,$06,$07,$07,$0C
LDB51:
    .byte $49,$48,$47,$46,$45,$44,$43,$42
LDB59:
    .byte $54,$54,$55,$55,$56,$56,$57,$57,$20,$21,$22,$23,$20,$21,$22,$23
    .byte $23,$54,$54,$55,$55,$56,$56,$57,$57,$20,$21,$22,$23,$20,$21,$22
    .byte $23,$23
LDB7B:
    .byte $65,$68,$6B,$6D,$70,$72,$75,$77,$79,$7A,$7C,$7C,$7D,$7D,$7E,$7D
    .byte $7D,$7C,$7C,$7A,$79,$77,$75,$73,$71,$6E,$6B,$68,$66,$63,$60,$5D
    .byte $5A,$57,$54,$51,$4F,$4C,$4A,$48,$46,$45,$44,$43,$42,$41,$41,$41
    .byte $42,$45,$48,$49,$4B,$4D,$4F,$51,$53,$55,$58,$5B,$5E,$61,$64
LDBBA:
    .byte $40,$41,$42,$43,$45,$46,$48,$4A,$4D,$4F,$52,$55,$58,$5B,$5E,$61
    .byte $64,$67,$6A,$6C,$6F,$71,$74,$75,$77,$78,$7A,$7B,$7C,$7C,$7C,$7C
    .byte $7C,$7B,$7A,$78,$77,$75,$74,$71,$6F,$6C,$6A,$67,$64,$61,$5E,$5B
    .byte $58,$58,$58,$55,$52,$50,$4E,$4C,$4A,$48,$47,$46,$46,$45,$45
LDBF9:
    .byte $9A,$97,$94,$91,$8F,$8C,$8A,$88,$86,$84,$83,$82,$82,$81,$81,$81
    .byte $82,$83,$84,$85,$86,$88,$8A,$8C,$8F,$91,$94,$97,$9A,$9D,$A0,$A3
    .byte $A6,$A8,$AB,$AE,$B1,$B3,$B5,$B7,$B9,$BA,$BC,$BD,$BE,$BE,$BE,$BE
    .byte $BE,$BD,$BC,$BA,$B9,$B7,$B5,$B3,$B1,$AE,$AC,$A9,$A6,$A3,$A0
LDC38:
    .byte $40,$41,$42,$43,$45,$46,$48,$4A,$4D,$4F,$52,$55,$58,$5B,$5E,$61
    .byte $64,$67,$6A,$6C,$6F,$71,$74,$75,$77,$78,$7A,$7B,$7C,$7C,$7C,$7C
    .byte $7C,$7B,$7A,$78,$77,$75,$74,$71,$6F,$6C,$6A,$67,$64,$61,$5E,$5B
    .byte $58,$55,$53,$50,$4D,$4B,$49,$47,$45,$43,$42,$41,$40,$40,$40
LDC77:
    .byte $0C
LDC78:
    .byte $58
LDC79:
    .byte $35
LDC7A:
    .byte $00,$01,$04,$05,$02,$0B,$03,$04,$05,$02,$0A,$08,$06,$07,$03,$0A
    .byte $0D,$01,$09,$05,$04,$08,$03,$0B,$04,$05,$0A,$08,$09,$03,$04,$00
    .byte $01,$05,$07,$04,$0D,$01,$0B,$05,$04,$00,$01,$02,$08,$03,$0A,$02
    .byte $07,$06,$0B,$0D,$04,$05,$08,$09,$0A,$00,$03,$04,$06,$0B,$05,$08
    .byte $0A,$FF
LDCBC:
    .byte $40,$70,$60,$70,$70,$70,$70,$70,$70,$70,$30,$70,$50,$70,$70,$20
    .byte $50,$70,$70,$70,$70,$70,$70,$30,$70,$70,$30,$70,$70,$70,$70,$70
    .byte $70,$70,$70,$50,$70,$70,$70,$70,$70,$70,$70,$70,$70,$70,$30,$70
    .byte $70,$70,$20,$50,$70,$70,$70,$70,$70,$70,$50,$70,$30,$70,$70,$70
    .byte $70
LDCFD:
    .byte $0B,$04,$05,$0A,$08,$09,$03,$04,$00,$0C,$05,$07,$04,$0D,$01,$0B
    .byte $05,$04,$00,$01,$02,$08,$03,$00,$01,$04,$05,$0C,$0B,$03,$04,$05
    .byte $02,$0A,$08,$06,$07,$0C,$0A,$0D,$01,$09,$05,$04,$08,$03,$0A,$02
    .byte $07,$06,$0B,$0D,$04,$05,$08,$09,$0C,$00,$03,$04,$06,$0B,$05,$08
    .byte $0A,$FF
LDD3F:
    .byte $08,$03,$0A,$02,$0C,$07,$06,$0B,$0D,$04,$05,$08,$09,$0C,$00,$03
    .byte $04,$06,$0B,$05,$08,$0A,$08,$0B,$04,$05,$0A,$08,$09,$03,$04,$00
    .byte $0C,$05,$07,$04,$0D,$01,$0B,$05,$04,$00,$01,$02,$00,$01,$04,$05
    .byte $0C,$0B,$03,$04,$05,$02,$0A,$08,$06,$07,$0C,$0A,$0D,$01,$09,$05
    .byte $04,$FF
LDD81:
    .byte $00,$01,$04,$05,$0C,$0B,$03,$04,$05,$02,$0A,$08,$06,$07,$0C,$0A
    .byte $0D,$01,$09,$05,$04,$08,$0B,$04,$05,$0A,$08,$09,$03,$04,$00,$0C
    .byte $05,$07,$04,$0D,$01,$0B,$05,$04,$00,$01,$02,$0C,$08,$03,$0A,$02
    .byte $07,$06,$0B,$0D,$04,$05,$08,$09,$0C,$00,$03,$04,$06,$0B,$05,$08
    .byte $0A,$FF
LDDC3:
    .byte $59,$59,$5A,$5A,$59,$59,$5A,$5A,$59,$59,$5A,$5A,$59,$59,$5A,$5A
    .byte $59,$59
LDDD5:
    .byte $4A,$4B,$4C,$4D,$4E,$4F,$50,$51,$52,$53
LDDDF:
    .byte $5E,$62,$64,$62,$5E,$57,$4D,$40,$32,$22,$11,$00,$11,$22,$32,$80
LDDEF:
    .byte $22,$11,$00,$11,$22,$32,$40,$4D,$57,$5E,$62,$64,$62,$5E,$57,$80
LDDFF:
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$00,$00,$00
LDE0F:
    .byte $FF,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LDE1F:
    .byte $64,$62,$5E,$32,$22,$11,$00,$11,$22,$32,$40,$4D,$57,$5E,$62,$80
LDE2F:
    .byte $00,$11,$22,$57,$5E,$62,$64,$62,$5E,$57,$4D,$40,$32,$22,$11,$80
LDE3F:
    .byte $00,$00,$00,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LDE4F:
    .byte $00,$0F,$0F,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $0D,$15,$1A,$1F,$13,$1A,$1F,$0D,$15,$1A,$1F,$13,$1A,$1F,$0D,$15
    .byte $1A,$1F,$13,$1A,$1F,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$00,$00,$00,$00,$FF,$FF
    .byte $FF,$00,$00,$00,$00,$FF,$FF,$FF,$00,$00,$00,$00,$FF,$FF,$FF,$00
    .byte $00,$0E,$0E,$1C,$1C,$29,$29,$35,$35,$40,$40,$4D,$4D,$57,$57,$5E
    .byte $5E,$62,$62,$64,$64,$62,$62,$64,$64,$63,$63,$60,$60,$5B,$5B,$55
    .byte $55,$4D,$4D,$40,$40,$32,$32,$22,$22,$11,$11,$00,$00,$11,$11,$00
    .byte $00,$FF,$00,$FF,$00,$FF,$00,$FF,$00,$FF,$00,$FF,$00,$FF,$00,$FF
    .byte $00,$FF,$00,$FF,$00,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF
LDEFE:
    .byte $64,$5E,$4D,$32,$11,$11,$32,$4D,$5E,$64,$5E,$4D,$32,$11,$11,$32
    .byte $4D,$5E
LDF10:
    .byte $00,$22,$40,$57,$62,$62,$57,$40,$22,$00,$22,$40,$57,$62,$62,$57
    .byte $40,$22
LDF22:
    .byte $00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00
    .byte $00,$00
LDF34:
    .byte $00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00
LDF46:
    .byte $5B
LDF47:
    .byte $5C
LDF48:
    .byte $5D
LDF49:
    .byte $5E,$1E
LDF4B:
    .byte $64
LDF4C:
    .byte $65
LDF4D:
    .byte $5F,$60,$5F,$60,$20,$21,$5F,$60,$5F,$60,$23,$23,$5F,$60,$20,$22
    .byte $21,$61,$63,$61,$61,$20,$21,$61,$63,$61,$61,$23,$23,$61,$63,$20
    .byte $22,$21,$63,$63,$63,$63,$63,$63
LDF75:
    .byte $25,$26,$27
LDF78:
    .byte $24,$24,$24,$24,$24,$24,$24,$24,$24,$24,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
