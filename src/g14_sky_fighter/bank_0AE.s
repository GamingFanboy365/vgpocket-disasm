; Sky Fighter -- bank $0AE, file $15C000-$15DFFF, CPU $C000-$DFFF
; code 5098 bytes, CPU data 931, graphics 0, untouched 2534
.segment "BANK_0AE"

; data region $15C000-$15C000 (unused): bank number byte $0E (the bank's place in the program block, $0AE - $A0); no code reads $C000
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
; data region $15C099-$15C09C (unused): bytes +4..+7 of map record 0 at $C095 (words $9568/$9569): LoadMap reads only +0..+3 of the LC08F/LC18F records (bank, graphics bits, header pointer, LDY #$00..INY x3 at $EB76-$EB87); nothing else reads $C099
    .byte $68,$95,$69,$95
LC09D:
    .byte $0B,$12
    .addr $8A60                 ; C09F
; data region $15C0A1-$15C0A4 (unused): bytes +4..+7 of map record 1 at $C09D (words $956A/$956B), not read by LoadMap (+0..+3 only)
    .byte $6A,$95,$6B,$95
LC0A5:
    .byte $0B,$12
    .addr B0AB_956C             ; C0A7
; data region $15C0A9-$15C0AC (unused): bytes +4..+7 of map record 2 at $C0A5 (words $9D37/$9D38, the block table bytes at $9D37), not read by LoadMap (+0..+3 only)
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
; data region $15C0CB-$15C0CB (unused): RTS after the JMP $C0AD at $C0C8 that ends the routine before it: never reached (no branch, JSR/JMP operand or word gives $C0CB)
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
    STA CameraY                 ; C0D9
    LDA #$0E                    ; C0DB
    STA CameraY+1               ; C0DD
    LDA #$00                    ; C0DF
    STA CameraX                 ; C0E1
    LDA #$00                    ; C0E3
    STA CameraX+1               ; C0E5
    LDA CurrentStage            ; C0E7
    CMP #$00                    ; C0EA
    BNE LC0FA                   ; C0EC
    LDA #$02                    ; C0EE
    JSR LoadMapAtCamera         ; C0F0
    LDA MapBank                 ; C0F3
    STA MapBlockBank            ; C0F5
    JMP LC129                   ; C0F7
LC0FA:
    LDA CurrentStage            ; C0FA
    CMP #$01                    ; C0FD
    BNE LC10D                   ; C0FF
LC101:
    LDA #$01                    ; C101
    JSR LoadMapAtCamera         ; C103
    LDA MapBank                 ; C106
    STA MapBlockBank            ; C108
    JMP LC129                   ; C10A
LC10D:
    LDA CurrentStage            ; C10D
    CMP #$02                    ; C110
    BNE LC120                   ; C112
    LDA #$00                    ; C114
    JSR LoadMapAtCamera         ; C116
    LDA MapBank                 ; C119
    STA MapBlockBank            ; C11B
    JMP LC129                   ; C11D
LC120:
    LDA #$00                    ; C120
    JSR LoadMapAtCamera         ; C122
    LDA MapBank                 ; C125
    STA MapBlockBank            ; C127
LC129:
    LDA #$0C                    ; C129
    STA Addr8000Bank            ; C12B
    JSR MapRom8000              ; C12D
    LDA #$00                    ; C130
    STA $00                     ; C132
    LDA #$00                    ; C134
    STA $01                     ; C136
    LDA #$0C                    ; C138
    STA SprChrSetup             ; C13A
    JSR SetSpriteChrBanks       ; C13C
    LDA #<B0AC_8E49             ; C13F
    STA $04                     ; C141
    LDA #>B0AC_8E49             ; C143
    STA $05                     ; C145
    JSR LoadPaletteBlocks       ; C147
    JSR ScreenOn                ; C14A
    LDA #$0C                    ; C14D
    STA Addr8000Bank            ; C14F
    JSR MapRom8000              ; C151
    JSR ResetObjectRam          ; C154
    LDA #$00                    ; C157
    STA SndRequest              ; C159
    JSR JmpClrACTFun            ; C15C
    LDA LDA17                   ; C15F
    LDX PlayerX                 ; C162
    LDY PlayerY                 ; C165
    JSR DrawSpriteAt            ; C168
    JSR EndFrame                ; C16B
GameFrameLoop:
; per frame: MovePlayer, UpdateEnemyWaves, MoveEnemies, the $A000-bank updates, DrawAllSprites, scroll every second frame, EndFrame, JMP back
    JSR MovePlayer              ; C16E
    JSR UpdateEnemyWaves        ; C171
    JSR MoveEnemies             ; C174
    JSR FireEnemyShots          ; C177
    JSR MoveEnemyShots          ; C17A
    LDA ShotFrameCount          ; C17D
    CMP #$02                    ; C180
    BEQ LC18A                   ; C182
    INC ShotFrameCount          ; C184
    JMP LC192                   ; C187
LC18A:
    LDA #$00                    ; C18A
    STA ShotFrameCount          ; C18C
LC18F:
    JSR FireAndMovePlayerShots  ; C18F
LC192:
    JSR CheckEnemiesTouchPlayer ; C192
    JSR CheckShotsHitEnemies    ; C195
    JSR CheckEnemyShotsHitPlayer; C198
    JSR DrawAllSprites          ; C19B
    LDA CameraY+1               ; C19E
    CMP #$00                    ; C1A0
    BEQ LC1A7                   ; C1A2
    JMP LC258                   ; C1A4
LC1A7:
    LDA CurrentStage            ; C1A7
    CMP #$03                    ; C1AA
    BNE LC1B7                   ; C1AC
    LDA CameraY                 ; C1AE
    CMP #$40                    ; C1B0
    BCC LC1B7                   ; C1B2
    JMP LC258                   ; C1B4
LC1B7:
    LDA BigEnemyHP              ; C1B7
    CMP #$00                    ; C1BA
    BNE LC1CB                   ; C1BC
    LDA BigEnemySpawned         ; C1BE
    CMP #$FF                    ; C1C1
    BNE LC1C8                   ; C1C3
    JMP LC258                   ; C1C5
LC1C8:
    JSR SpawnLargeEnemy         ; C1C8
LC1CB:
    LDA CurrentStage            ; C1CB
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
    INC AimFireTimer            ; C1FE
    LDA AimFireTimer            ; C201
    CMP #$20                    ; C204
    BCC LC20B                   ; C206
    JSR LargeEnemyFireAimed     ; C208
LC20B:
    JSR CheckLargeEnemyCollisions; C20B
    INC Stage3Timer             ; C20E
    LDA Stage3Timer             ; C211
    CMP #$F0                    ; C214
    BCC LC21B                   ; C216
    JMP LC22E                   ; C218
LC21B:
    LDA Stage3Pattern           ; C21B
    CMP #$00                    ; C21E
    BNE LC228                   ; C220
    JSR MoveBurstShotsB         ; C222
    JMP LC258                   ; C225
LC228:
    JSR MoveFanShots            ; C228
    JMP LC258                   ; C22B
LC22E:
    LDA #$00                    ; C22E
    STA Stage3Timer             ; C230
    INC Stage3Pattern           ; C233
    LDA Stage3Pattern           ; C236
    CMP #$02                    ; C239
    BNE LC242                   ; C23B
    LDA #$00                    ; C23D
    STA Stage3Pattern           ; C23F
LC242:
    LDA Stage3Pattern           ; C242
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
    INC ScrollToggle            ; C25B
    LDA ScrollToggle            ; C25E
    CMP #$01                    ; C261
    BNE LC2B1                   ; C263
    LDA BigEnemyHP              ; C265
    CMP #$00                    ; C268
    BEQ LC276                   ; C26A
    LDA BigEnemyY               ; C26C
    CMP #$40                    ; C26F
    BCS LC276                   ; C271
    INC BigEnemyY               ; C273
LC276:
    JSR SetUpwardScrollSpeed    ; C276
    JSR UpdateMapScrollBanked   ; C279
    LDA WeaponItemActive        ; C27C
    CMP #$FF                    ; C27F
    BNE LC295                   ; C281
    INC WeaponItemY             ; C283
    JSR CheckWeaponPickup       ; C286
    LDA WeaponItemY             ; C289
    CMP #$F8                    ; C28C
    BCC LC295                   ; C28E
    LDA #$00                    ; C290
    STA WeaponItemActive        ; C292
LC295:
    LDA EnergyItemActive        ; C295
    CMP #$FF                    ; C298
    BNE LC2AE                   ; C29A
    INC EnergyItemY             ; C29C
    JSR CheckEnergyPickup       ; C29F
    LDA EnergyItemY             ; C2A2
    CMP #$F8                    ; C2A5
    BCC LC2AE                   ; C2A7
    LDA #$00                    ; C2A9
    STA EnergyItemActive        ; C2AB
LC2AE:
    JMP LC2B6                   ; C2AE
LC2B1:
    LDA #$00                    ; C2B1
    STA ScrollToggle            ; C2B3
LC2B6:
    JSR EndFrame                ; C2B6
    JMP GameFrameLoop           ; C2B9
    .byte $A9,$00,$8D,$00,$0D,$8D,$01,$0D,$8D,$02,$0D,$8D,$03,$0D,$8D,$04
    .byte $0D,$8D,$05,$0D,$8D,$06,$0D,$8D,$07,$0D,$8D,$08,$0D,$20
; data region $15C2DA-$15C2E6 (unused): never-run code inside a routine whose bytes before $C2DA are identified: (operand of JSR $E51D), JSR $E4F6, JSR $E523, JMP $C0AD, RTS, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 0A0-0AF outside this run gives its entry points $C2E5, $C2E6 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $1D,$E5,$20,$F6,$E4,$20,$23,$E5,$4C,$AD,$C0,$60,$60
SetUpwardScrollSpeed:
; $7F = 0, $7E = $FF, $87 = $80 (map scroll speeds, see ApplyMapScroll); called every second frame
    LDA #$00                    ; C2E7
    STA MapSpeedY               ; C2E9
    LDA #$00                    ; C2EB
    STA MapSpeedX               ; C2ED
    LDA #$80                    ; C2EF
    STA MapScrollRequest        ; C2F1
    LDA #$FF                    ; C2F3
    STA MapSpeedY               ; C2F5
    RTS                         ; C2F7
; data region $15C2F8-$15C2F8 (unused): bank 0AE $C2F8: first byte (LDA opcode) of the routine at $C2F8 (LDA $40 / AND #$03 / JSR $E149), which masks $40 with 3 and calls the kernel's inline jump table $E149 with four words that each point at an RTS ($C307-$C30A); nothing reaches it: it follows the RTS at $C2F7, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0A0-0AF gives $C2F8; the read flag in the log is only the discarded read after the RTS at $C2F7; the bytes after it are noted at $C2F9
    .byte $A5
; data region $15C2F9-$15C30A (unused): rest of an uncalled routine at $C2F8: LDA $40, AND #$03, JSR JumpTableA ($E149) with the inline words $C307/$C308/$C309/$C30A, each pointing at one of the four RTS bytes $C307-$C30A; no JSR/JMP operand, word or immediate pair in banks 0A0-0AF gives $C2F8
    .byte $40,$29,$03,$20,$49,$E1,$07,$C3,$08,$C3,$09,$C3,$0A,$C3,$60,$60
    .byte $60,$60
ResetObjectRam:
; zeroes $0600-$06FE, $0800 (EVTType), $0900, $0A00, $0B00, $0C00 pages; player X $0600 = $80, Y $0601 = $D0; energy digits $0867 = 9, $0868 = 6
    LDY #$00                    ; C30B
LC30D:
    LDA #$00                    ; C30D
    STA PlayerX,Y               ; C30F
    STA EVTType,Y               ; C312
    STA PlayerShotKind,Y        ; C315
    STA HitFlashEnemy,Y         ; C318
    STA EShotSignX,Y            ; C31B
    STA FallShotActive,Y        ; C31E
    INY                         ; C321
    STY LoopIndex               ; C322
    LDA LoopIndex               ; C325
    CMP #$FF                    ; C328
    BCC LC30D                   ; C32A
    LDY #$00                    ; C32C
    LDA #$80                    ; C32E
    STA PlayerX                 ; C330
    LDA #$D0                    ; C333
    STA PlayerY                 ; C335
    LDA #$09                    ; C338
    STA EnergyOnes              ; C33A
    LDA #$06                    ; C33D
    STA EnergyTens              ; C33F
    RTS                         ; C342
MovePlayer:
; skipped while $089F = $FF; Up/Down/Left/Right (PadHeld bits 3-0) move $0601/$0600 by 2 within limits; frame $0854 by direction
    LDA PlayerFrozen            ; C343
    CMP #$FF                    ; C346
    BNE LC34D                   ; C348
    JMP LC3CB                   ; C34A
LC34D:
    LDA PadHeld                 ; C34D
    AND #$08                    ; C34F
    BEQ LC360                   ; C351
    LDA PlayerY                 ; C353
    CMP #$20                    ; C356
    BCC LC360                   ; C358
    DEC PlayerY                 ; C35A
    DEC PlayerY                 ; C35D
LC360:
    LDA PadHeld                 ; C360
    AND #$04                    ; C362
    BEQ LC373                   ; C364
    LDA PlayerY                 ; C366
    CMP #$D8                    ; C369
    BCS LC373                   ; C36B
    INC PlayerY                 ; C36D
    INC PlayerY                 ; C370
LC373:
    LDA PadHeld                 ; C373
    AND #$02                    ; C375
    BEQ LC38F                   ; C377
    LDA PlayerX                 ; C379
    CMP #$0B                    ; C37C
    BCC LC38F                   ; C37E
    DEC PlayerX                 ; C380
    DEC PlayerX                 ; C383
    LDA LDA18                   ; C386
    STA PlayerSprite            ; C389
    JMP LC3CB                   ; C38C
LC38F:
    LDA PadHeld                 ; C38F
    AND #$01                    ; C391
    BEQ LC3AB                   ; C393
    LDA PlayerX                 ; C395
    CMP #$F8                    ; C398
    BCS LC3AB                   ; C39A
    INC PlayerX                 ; C39C
    INC PlayerX                 ; C39F
    LDA LDA19                   ; C3A2
    STA PlayerSprite            ; C3A5
    JMP LC3CB                   ; C3A8
LC3AB:
    LDA PlayerAnimToggle        ; C3AB
    CMP #$00                    ; C3AE
    BEQ LC3C0                   ; C3B0
    LDA LDA1A                   ; C3B2
    STA PlayerSprite            ; C3B5
    LDA #$00                    ; C3B8
    STA PlayerAnimToggle        ; C3BA
    JMP LC3CB                   ; C3BD
LC3C0:
    LDA LDA17                   ; C3C0
    STA PlayerSprite            ; C3C3
    LDA #$01                    ; C3C6
    STA PlayerAnimToggle        ; C3C8
LC3CB:
    RTS                         ; C3CB
DrawAllSprites:
; score digits $0D03-$0D06 plus a fixed 0 at Y $20, enemy slots, shots, player, energy digits $0868/$0867 at Y $D8; also counts energy down every $60 frames and starts the player explosion at 0
    JSR JmpClrACTFun            ; C3CC
    LDA EnergyResetFlag         ; C3CF
    CMP #$FF                    ; C3D2
    BNE LC3E0                   ; C3D4
    LDA #$06                    ; C3D6
    STA EnergyTens              ; C3D8
    LDA #$09                    ; C3DB
    STA EnergyOnes              ; C3DD
LC3E0:
    LDA WeaponItemActive        ; C3E0
    CMP #$FF                    ; C3E3
    BNE LC3F3                   ; C3E5
    LDA LDC79                   ; C3E7
    LDX WeaponItemX             ; C3EA
    LDY WeaponItemY             ; C3ED
    JSR DrawSpriteAt            ; C3F0
LC3F3:
    LDA BigEnemyDeathTimer      ; C3F3
    CMP #$00                    ; C3F6
    BEQ LC464                   ; C3F8
    LDA CurrentStage            ; C3FA
    CMP #$00                    ; C3FD
    BNE LC407                   ; C3FF
; data region $15C401-$15C406 (code): JSR $ACFF (MoveFanShots), JMP $C41E at $C401: the stage-0 case of the big-enemy death handling (BigEnemyDeathTimer non-zero, CurrentStage = 0: BNE $C407 at $C3FF falls through); not run in recorded play
    JSR MoveFanShots            ; C401
    JMP LC41E                   ; C404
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
    LDA DeathAnimFrame          ; C41E
    CMP #$25                    ; C421
    BCS LC457                   ; C423
    INC DeathAnimTick           ; C425
    LDA DeathAnimTick           ; C428
    CMP #$08                    ; C42B
    BCC LC443                   ; C42D
    LDA #$00                    ; C42F
    STA DeathAnimTick           ; C431
    INC DeathAnimFrame          ; C434
    LDA DeathAnimFrame          ; C437
    CMP #$25                    ; C43A
    BCC LC443                   ; C43C
    LDA #$00                    ; C43E
    STA DeathAnimFrame          ; C440
LC443:
    LDY DeathAnimFrame          ; C443
    LDA LDF4D,Y                 ; C446
    LDX BigEnemyX               ; C449
    LDY BigEnemyY               ; C44C
    JSR DrawSpriteAt            ; C44F
    LDA #$00                    ; C452
    STA BigEnemyHP              ; C454
LC457:
    DEC BigEnemyDeathTimer      ; C457
    LDA BigEnemyDeathTimer      ; C45A
    CMP #$02                    ; C45D
    BCS LC464                   ; C45F
    JMP FinishStage             ; C461
LC464:
    LDA LDDD5                   ; C464
    LDX #$90                    ; C467
    LDY #$20                    ; C469
    JSR DrawSpriteAt            ; C46B
    LDY ScoreDigits             ; C46E
    LDA LDDD5,Y                 ; C471
    LDX #$88                    ; C474
    LDY #$20                    ; C476
    JSR DrawSpriteAt            ; C478
    LDY ScoreDigits+1           ; C47B
    LDA LDDD5,Y                 ; C47E
    LDX #$80                    ; C481
    LDY #$20                    ; C483
    JSR DrawSpriteAt            ; C485
    LDY ScoreDigits+2           ; C488
    LDA LDDD5,Y                 ; C48B
    LDX #$78                    ; C48E
    LDY #$20                    ; C490
    JSR DrawSpriteAt            ; C492
    LDY ScoreDigits+3           ; C495
    LDA LDDD5,Y                 ; C498
    LDX #$70                    ; C49B
    LDY #$20                    ; C49D
    JSR DrawSpriteAt            ; C49F
    LDA EnergyItemActive        ; C4A2
    CMP #$00                    ; C4A5
    BEQ LC4B5                   ; C4A7
    LDA LDB4A                   ; C4A9
    LDX EnergyItemX             ; C4AC
    LDY EnergyItemY             ; C4AF
    JSR DrawSpriteAt            ; C4B2
LC4B5:
    LDA #$00                    ; C4B5
    STA LoopIndex               ; C4B7
LC4BA:
    LDY LoopIndex               ; C4BA
    LDA PlayerShotAlt,Y         ; C4BD
    CMP ShotFlicker             ; C4C0
    BEQ LC4D4                   ; C4C3
    INC ShotFlicker             ; C4C5
    LDA #$02                    ; C4C8
    BCC LC4D1                   ; C4CA
    LDA #$00                    ; C4CC
    STA ShotFlicker             ; C4CE
LC4D1:
    JMP LC502                   ; C4D1
LC4D4:
    INC ShotFlicker             ; C4D4
    LDA #$02                    ; C4D7
    BCC LC4E0                   ; C4D9
    LDA #$00                    ; C4DB
    STA ShotFlicker             ; C4DD
LC4E0:
    LDA PlayerShotKind,Y        ; C4E0
    CMP #$00                    ; C4E3
    BEQ LC502                   ; C4E5
    LDA PlayerShotY,Y           ; C4E7
    STA ShotDrawY               ; C4EA
    LDA PlayerShotX,Y           ; C4ED
    STA ShotDrawX               ; C4F0
    LDY ShotLevel               ; C4F3
    LDA LDB4B,Y                 ; C4F6
    LDX ShotDrawX               ; C4F9
    LDY ShotDrawY               ; C4FC
    JSR DrawSpriteAt            ; C4FF
LC502:
    INC LoopIndex               ; C502
    LDA LoopIndex               ; C505
    CMP #$0F                    ; C508
    BCC LC4BA                   ; C50A
    LDY #$00                    ; C50C
LC50E:
    LDA EVTAngle,Y              ; C50E
    CMP #$00                    ; C511
    BEQ LC53F                   ; C513
    LDA EVTAngle,Y              ; C515
    STA LoopIndex               ; C518
    LDX LoopIndex               ; C51B
    LDA LDB51,X                 ; C51E
    STA ExplosionSprite         ; C521
    LDA EVTAngle,Y              ; C524
    SEC                         ; C527
    SBC #$01                    ; C528
    STA EVTAngle,Y              ; C52A
    LDA EVTSpeed,Y              ; C52D
    STA LoopIndex               ; C530
    LDA ExplosionSprite         ; C533
    LDX EVTParent,Y             ; C536
    LDY LoopIndex               ; C539
    JSR DrawSpriteAt            ; C53C
LC53F:
    INY                         ; C53F
    STY LoopIndex               ; C540
    LDA LoopIndex               ; C543
    CMP #$0F                    ; C546
    BCC LC50E                   ; C548
    LDA BigEnemyHP              ; C54A
    CMP #$00                    ; C54D
    BNE LC554                   ; C54F
    JMP LC5D6                   ; C551
LC554:
    LDA StreamWarmup            ; C554
    CMP #$00                    ; C557
    BEQ LC56B                   ; C559
    LDY StreamWarmup            ; C55B
    LDA LDDC3,Y                 ; C55E
    LDX #$81                    ; C561
    LDY #$43                    ; C563
    JSR DrawSpriteAt            ; C565
    DEC StreamWarmup            ; C568
LC56B:
    LDA BigEnemySprite          ; C56B
    LDX BigEnemyX               ; C56E
    LDY BigEnemyY               ; C571
    JSR DrawSpriteAt            ; C574
    LDA #$00                    ; C577
    STA LoopIndex               ; C579
LC57C:
    LDY LoopIndex               ; C57C
    LDA FallShotActive,Y        ; C57F
    CMP #$00                    ; C582
    BEQ LC598                   ; C584
    LDA FallShotY,Y             ; C586
    STA ShotIndex               ; C589
    LDA LDC78                   ; C58C
    LDX FallShotX,Y             ; C58F
    LDY ShotIndex               ; C592
    JSR DrawSpriteAt            ; C595
LC598:
    INC LoopIndex               ; C598
    LDA LoopIndex               ; C59B
    CMP #$20                    ; C59E
    BCC LC57C                   ; C5A0
    LDA #$00                    ; C5A2
    STA LoopIndex               ; C5A4
LC5A7:
    LDX LoopIndex               ; C5A7
    LDA AimShotActive,X         ; C5AA
    CMP #$00                    ; C5AD
    BEQ LC5C9                   ; C5AF
    LDA AimShotX,X              ; C5B1
    STA EnemyIndex              ; C5B4
    LDA AimShotY,X              ; C5B7
; data region $15C5BA-$15C5BA (code): bank 0AE $C5BA: opcode of STA $0846 in the aimed-shot drawing, straight-line code after LDA $0D40,X at $C5B7, on the not-taken side of BEQ $C5C9 at $C5AF (taken in every recording, so the LDA $0D30,X at $C5B1 never ran); the read flag in the log is only the discarded read of the page-crossing BCC at $C50A; the bytes after it are noted at $C5BB
    STA ShotIndex               ; C5BA
    LDA LDF4A                   ; C5BD
    LDX EnemyIndex              ; C5C0
    LDY ShotIndex               ; C5C3
    JSR DrawSpriteAt            ; C5C6
LC5C9:
    INC LoopIndex               ; C5C9
    LDA LoopIndex               ; C5CC
    CMP #$10                    ; C5CF
    BCC LC5A7                   ; C5D1
    JSR MoveAimedShots          ; C5D3
LC5D6:
    LDA PlayerHideTimer         ; C5D6
    CMP #$00                    ; C5D9
    BNE LC5EC                   ; C5DB
    LDA PlayerSprite            ; C5DD
    LDX PlayerX                 ; C5E0
    LDY PlayerY                 ; C5E3
    JSR DrawSpriteAt            ; C5E6
    JMP LC5EF                   ; C5E9
LC5EC:
    DEC PlayerHideTimer         ; C5EC
LC5EF:
    LDX #$00                    ; C5EF
LC5F1:
    STX DrawSlot                ; C5F1
    LDA EnemyKind,X             ; C5F4
    CMP #$00                    ; C5F7
    BEQ LC613                   ; C5F9
    LDA EnemyX,X                ; C5FB
    STA SpriteX                 ; C5FE
    LDA EnemyY,X                ; C601
    STA SpriteY                 ; C604
    LDA EnemySprite,X           ; C607
    LDX SpriteX                 ; C60A
    LDY SpriteY                 ; C60D
    JSR DrawSpriteAt            ; C610
LC613:
    INC DrawSlot                ; C613
    LDX DrawSlot                ; C616
    LDA DrawSlot                ; C619
    CMP #$20                    ; C61C
    BCC LC5F1                   ; C61E
    LDY #$00                    ; C620
LC622:
    LDA HitFlashTimer,Y         ; C622
    CMP #$00                    ; C625
    BEQ LC67A                   ; C627
    LDX HitFlashEnemy,Y         ; C629
    LDA EnemyX,X                ; C62C
    STA HitFlashX,Y             ; C62F
    LDA EnemyY,X                ; C632
    STA HitFlashY               ; C635
    LDA HitFlashY               ; C638
    CLC                         ; C63B
    ADC #$02                    ; C63C
    STA HitFlashYPos,Y          ; C63E
    LDA HitFlashYPos,Y          ; C641
    CMP #$20                    ; C644
    BCS LC650                   ; C646
    LDA #$00                    ; C648
    STA HitFlashTimer,Y         ; C64A
    JMP LC67A                   ; C64D
LC650:
    LDA HitFlashTimer,Y         ; C650
    STA LoopIndex               ; C653
    LDX LoopIndex               ; C656
    LDA LDB51,X                 ; C659
    STA HitFlashSprite          ; C65C
    LDA HitFlashTimer,Y         ; C65F
    SEC                         ; C662
    SBC #$01                    ; C663
    STA HitFlashTimer,Y         ; C665
    LDA HitFlashYPos,Y          ; C668
    STA LoopIndex               ; C66B
    LDA HitFlashSprite          ; C66E
    LDX HitFlashX,Y             ; C671
    LDY LoopIndex               ; C674
    JSR DrawSpriteAt            ; C677
LC67A:
    INY                         ; C67A
    STY LoopIndex               ; C67B
    LDA LoopIndex               ; C67E
    CMP #$0F                    ; C681
    BCC LC622                   ; C683
    LDA #$00                    ; C685
    STA ShotIndex               ; C687
LC68A:
    LDY ShotIndex               ; C68A
    LDA EShotKind,Y             ; C68D
    CMP #$00                    ; C690
    BNE LC697                   ; C692
    JMP LC6A9                   ; C694
LC697:
    LDA EShotY,Y                ; C697
    STA SpriteY                 ; C69A
    LDA LDC77                   ; C69D
    LDX EShotX,Y                ; C6A0
    LDY SpriteY                 ; C6A3
    JSR DrawSpriteAt            ; C6A6
LC6A9:
    INC ShotIndex               ; C6A9
    LDA ShotIndex               ; C6AC
    CMP #$20                    ; C6AF
    BCC LC68A                   ; C6B1
    LDA PlayerHitFlash          ; C6B3
    CMP #$00                    ; C6B6
    BEQ LC6D1                   ; C6B8
    LDA #$04                    ; C6BA
    STA PlayerHideTimer         ; C6BC
    LDY PlayerHitFlash          ; C6BF
    LDA LDB51,Y                 ; C6C2
    LDX PlayerX                 ; C6C5
    LDY PlayerY                 ; C6C8
    JSR DrawSpriteAt            ; C6CB
    DEC PlayerHitFlash          ; C6CE
LC6D1:
    LDA EnergyOut               ; C6D1
    CMP #$00                    ; C6D4
    BEQ LC6DB                   ; C6D6
    JMP LC71D                   ; C6D8
LC6DB:
    INC EnergyTick              ; C6DB
    LDA EnergyTick              ; C6DE
    CMP #$60                    ; C6E1
    BCC LC71D                   ; C6E3
    LDA #$00                    ; C6E5
    STA EnergyTick              ; C6E7
    LDA EnergyOnes              ; C6EA
    CMP #$00                    ; C6ED
    BNE LC71A                   ; C6EF
    LDA EnergyTens              ; C6F1
    CMP #$00                    ; C6F4
    BEQ LC703                   ; C6F6
    DEC EnergyTens              ; C6F8
    LDA #$09                    ; C6FB
    STA EnergyOnes              ; C6FD
    JMP LC71D                   ; C700
LC703:
    LDA #$FF                    ; C703
    STA EnergyOut               ; C705
    LDA #$20                    ; C708
    STA EVTXPosiL               ; C70A
    LDA #$15                    ; C70D
    STA SndRequest              ; C70F
    LDA #$20                    ; C712
    STA PlayerHideTimer         ; C714
    JMP LC71D                   ; C717
LC71A:
    DEC EnergyOnes              ; C71A
LC71D:
    LDY EnergyOnes              ; C71D
    LDA LDDD5,Y                 ; C720
    LDX #$E8                    ; C723
    LDY #$D8                    ; C725
    JSR DrawSpriteAt            ; C727
    LDY EnergyTens              ; C72A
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
    STA PlayerHideTimer         ; C751
    LDA #$FF                    ; C754
    STA PlayerFrozen            ; C756
    LDY EVTXPosiL               ; C759
    LDA LDB59,Y                 ; C75C
    LDX PlayerX                 ; C75F
    LDY PlayerY                 ; C762
    JSR DrawSpriteAt            ; C765
    JMP LC76E                   ; C768
LC76B:
    JMP ShowGameOver            ; C76B
LC76E:
    RTS                         ; C76E
UpdateEnemyWaves:
; counts $0608; wave type $0848 from the stage table (DC7A/DCFD/DD3F/DD81 by $0D01) at index $0864; calls a spawner at set counts
    INC WaveCounter             ; C76F
    LDA CurrentStage            ; C772
    CMP #$00                    ; C775
    BNE LC785                   ; C777
    LDY WaveIndex               ; C779
    LDA LDC7A,Y                 ; C77C
    STA WaveType                ; C77F
    JMP LC7AE                   ; C782
LC785:
    CMP #$01                    ; C785
    BNE LC795                   ; C787
    LDY WaveIndex               ; C789
    LDA LDCFD,Y                 ; C78C
    STA WaveType                ; C78F
    JMP LC7AE                   ; C792
LC795:
    CMP #$02                    ; C795
    BNE LC7A5                   ; C797
    LDY WaveIndex               ; C799
    LDA LDD3F,Y                 ; C79C
    STA WaveType                ; C79F
    JMP LC7AE                   ; C7A2
LC7A5:
    LDY WaveIndex               ; C7A5
    LDA LDD81,Y                 ; C7A8
    STA WaveType                ; C7AB
LC7AE:
    LDA WaveType                ; C7AE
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
    LDA WaveCounter             ; C816
    CMP #$10                    ; C819
    BEQ LC833                   ; C81B
    CMP #$18                    ; C81D
    BEQ LC833                   ; C81F
    CMP #$20                    ; C821
    BEQ LC833                   ; C823
    LDY WaveIndex               ; C825
    CMP LDCBC,Y                 ; C828
    BNE LC830                   ; C82B
    JMP NextEnemyWave           ; C82D
LC830:
    JMP UpdateEnemyWavesDone    ; C830
LC833:
    JSR SpawnEnemy10Left        ; C833
    JMP UpdateEnemyWavesDone    ; C836
LC839:
    LDA WaveCounter             ; C839
    CMP #$10                    ; C83C
    BEQ LC856                   ; C83E
    CMP #$18                    ; C840
    BEQ LC856                   ; C842
    CMP #$20                    ; C844
    BEQ LC856                   ; C846
    LDY WaveIndex               ; C848
    CMP LDCBC,Y                 ; C84B
    BNE LC853                   ; C84E
    JMP NextEnemyWave           ; C850
LC853:
    JMP UpdateEnemyWavesDone    ; C853
LC856:
    JSR SpawnEnemy20Right       ; C856
    JMP UpdateEnemyWavesDone    ; C859
LC85C:
    LDA WaveCounter             ; C85C
    CMP #$10                    ; C85F
    BEQ LC87D                   ; C861
    CMP #$1B                    ; C863
    BEQ LC87D                   ; C865
    CMP #$26                    ; C867
    BEQ LC87D                   ; C869
    CMP #$31                    ; C86B
    BEQ LC87D                   ; C86D
    LDY WaveIndex               ; C86F
    CMP LDCBC,Y                 ; C872
    BNE LC87A                   ; C875
    JMP NextEnemyWave           ; C877
LC87A:
    JMP UpdateEnemyWavesDone    ; C87A
LC87D:
    JSR SpawnEnemy30Left        ; C87D
    JMP UpdateEnemyWavesDone    ; C880
LC883:
    LDA WaveCounter             ; C883
    CMP #$10                    ; C886
    BEQ LC8A4                   ; C888
    CMP #$1B                    ; C88A
    BEQ LC8A4                   ; C88C
    CMP #$26                    ; C88E
    BEQ LC8A4                   ; C890
    CMP #$31                    ; C892
    BEQ LC8A4                   ; C894
    LDY WaveIndex               ; C896
    CMP LDCBC,Y                 ; C899
    BNE LC8A1                   ; C89C
    JMP NextEnemyWave           ; C89E
LC8A1:
    JMP UpdateEnemyWavesDone    ; C8A1
LC8A4:
    JSR SpawnEnemy40Right       ; C8A4
    JMP UpdateEnemyWavesDone    ; C8A7
LC8AA:
    LDA WaveCounter             ; C8AA
    CMP #$10                    ; C8AD
    BEQ LC8CB                   ; C8AF
    CMP #$18                    ; C8B1
    BEQ LC8CB                   ; C8B3
    CMP #$20                    ; C8B5
    BEQ LC8CB                   ; C8B7
    CMP #$28                    ; C8B9
    BEQ LC8CB                   ; C8BB
    LDY WaveIndex               ; C8BD
    CMP LDCBC,Y                 ; C8C0
    BNE LC8C8                   ; C8C3
    JMP NextEnemyWave           ; C8C5
LC8C8:
    JMP UpdateEnemyWavesDone    ; C8C8
LC8CB:
    JSR SpawnEnemy50Or60Left    ; C8CB
    JMP UpdateEnemyWavesDone    ; C8CE
LC8D1:
    LDA WaveCounter             ; C8D1
    CMP #$10                    ; C8D4
    BEQ LC8F2                   ; C8D6
    CMP #$18                    ; C8D8
    BEQ LC8F2                   ; C8DA
    CMP #$20                    ; C8DC
    BEQ LC8F2                   ; C8DE
    CMP #$28                    ; C8E0
    BEQ LC8F2                   ; C8E2
    LDY WaveIndex               ; C8E4
    CMP LDCBC,Y                 ; C8E7
    BNE LC8EF                   ; C8EA
    JMP NextEnemyWave           ; C8EC
LC8EF:
    JMP UpdateEnemyWavesDone    ; C8EF
LC8F2:
    JSR SpawnEnemy50Or60Right   ; C8F2
    JMP UpdateEnemyWavesDone    ; C8F5
LC8F8:
    LDA WaveCounter             ; C8F8
    CMP #$10                    ; C8FB
    BEQ LC919                   ; C8FD
    CMP #$18                    ; C8FF
    BEQ LC919                   ; C901
    CMP #$20                    ; C903
    BEQ LC919                   ; C905
    CMP #$28                    ; C907
    BEQ LC919                   ; C909
    LDY WaveIndex               ; C90B
    CMP LDCBC,Y                 ; C90E
    BNE LC916                   ; C911
    JMP NextEnemyWave           ; C913
LC916:
    JMP UpdateEnemyWavesDone    ; C916
LC919:
    JSR SpawnEnemy70Left        ; C919
    JMP UpdateEnemyWavesDone    ; C91C
LC91F:
    LDA WaveCounter             ; C91F
    CMP #$10                    ; C922
    BEQ LC940                   ; C924
    CMP #$18                    ; C926
    BEQ LC940                   ; C928
    CMP #$20                    ; C92A
    BEQ LC940                   ; C92C
    CMP #$28                    ; C92E
    BEQ LC940                   ; C930
    LDY WaveIndex               ; C932
    CMP LDCBC,Y                 ; C935
    BNE LC93D                   ; C938
    JMP NextEnemyWave           ; C93A
LC93D:
    JMP UpdateEnemyWavesDone    ; C93D
LC940:
    JSR SpawnEnemy80Right       ; C940
    JMP UpdateEnemyWavesDone    ; C943
LC946:
    LDA WaveCounter             ; C946
    CMP #$10                    ; C949
    BEQ LC963                   ; C94B
    CMP #$18                    ; C94D
    BEQ LC963                   ; C94F
    CMP #$20                    ; C951
    BEQ LC963                   ; C953
    LDY WaveIndex               ; C955
    CMP LDCBC,Y                 ; C958
    BNE LC960                   ; C95B
    JMP NextEnemyWave           ; C95D
LC960:
    JMP UpdateEnemyWavesDone    ; C960
LC963:
    JSR SpawnEnemy90Left        ; C963
    JMP UpdateEnemyWavesDone    ; C966
LC969:
    LDA WaveCounter             ; C969
    CMP #$10                    ; C96C
    BEQ LC986                   ; C96E
    CMP #$18                    ; C970
    BEQ LC986                   ; C972
    CMP #$20                    ; C974
    BEQ LC986                   ; C976
    LDY WaveIndex               ; C978
    CMP LDCBC,Y                 ; C97B
    BNE LC983                   ; C97E
    JMP NextEnemyWave           ; C980
LC983:
    JMP UpdateEnemyWavesDone    ; C983
LC986:
    JSR SpawnEnemy90Right       ; C986
    JMP UpdateEnemyWavesDone    ; C989
LC98C:
    LDA WaveCounter             ; C98C
    CMP #$10                    ; C98F
    BEQ LC9A1                   ; C991
    LDY WaveIndex               ; C993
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
    LDA WaveCounter             ; C9AA
    CMP #$10                    ; C9AD
    BEQ LC9BF                   ; C9AF
    LDY WaveIndex               ; C9B1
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
    LDA CurrentStage            ; C9C8
    CMP #$02                    ; C9CB
    BCC LC9EA                   ; C9CD
    LDA WaveCounter             ; C9CF
    CMP #$10                    ; C9D2
    BEQ LC9E4                   ; C9D4
    LDY WaveIndex               ; C9D6
    CMP LDCBC,Y                 ; C9D9
    BNE LC9E1                   ; C9DC
    JMP NextEnemyWave           ; C9DE
LC9E1:
    JMP UpdateEnemyWavesDone    ; C9E1
LC9E4:
    JSR SpawnEnemyE0Left        ; C9E4
    JMP UpdateEnemyWavesDone    ; C9E7
LC9EA:
    LDA WaveCounter             ; C9EA
    CMP #$10                    ; C9ED
    BEQ LCA07                   ; C9EF
    CMP #$1A                    ; C9F1
    BEQ LCA07                   ; C9F3
    CMP #$24                    ; C9F5
    BEQ LCA07                   ; C9F7
    LDY WaveIndex               ; C9F9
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
    LDA WaveCounter             ; CA10
    CMP #$10                    ; CA13
    BEQ LCA25                   ; CA15
    LDY WaveIndex               ; CA17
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
    STA WaveCounter             ; CA2D
    INC WaveIndex               ; CA30
UpdateEnemyWavesDone:
; the RTS that ends UpdateEnemyWaves (shared by all wave types)
    RTS                         ; CA33
SpawnEnemy10Left:
; first free slot ($0650,X = 0): kind $10, X $18, Y 0, HP $09B0 = 1, $0603 + 1
    LDX #$00                    ; CA34
LCA36:
    LDA EnemyKind,X             ; CA36
    CMP #$00                    ; CA39
    BNE LCA6F                   ; CA3B
    LDA #$10                    ; CA3D
    STA EnemyKind,X             ; CA3F
    INC EnemyCount              ; CA42
    LDA #$18                    ; CA45
    STA EnemyX,X                ; CA47
    LDA #$00                    ; CA4A
    STA EnemyY,X                ; CA4C
    LDA #$01                    ; CA4F
    STA EnemyHP,X               ; CA51
    LDA CurrentStage            ; CA54
    CMP #$01                    ; CA57
    BEQ LCA68                   ; CA59
    CMP #$03                    ; CA5B
    BEQ LCA68                   ; CA5D
    LDA LDA1B                   ; CA5F
    STA EnemySprite,X           ; CA62
    JMP LCA6E                   ; CA65
LCA68:
    LDA LDA1B                   ; CA68
    STA EnemySprite,X           ; CA6B
LCA6E:
    RTS                         ; CA6E
LCA6F:
    INX                         ; CA6F
    JMP LCA36                   ; CA70
SpawnEnemy20Right:
; kind $20, X $D8, Y 0, HP 1
    LDX #$00                    ; CA73
LCA75:
    LDA EnemyKind,X             ; CA75
    CMP #$00                    ; CA78
    BNE LCAAC                   ; CA7A
    LDA #$20                    ; CA7C
    STA EnemyKind,X             ; CA7E
    INC EnemyCount              ; CA81
    LDA #$D8                    ; CA84
    STA EnemyX,X                ; CA86
    LDA #$00                    ; CA89
    STA EnemyY,X                ; CA8B
    LDA #$01                    ; CA8E
    STA EnemyHP,X               ; CA90
    LDA CurrentStage            ; CA93
    CMP #$01                    ; CA96
    BEQ LCAA5                   ; CA98
    CMP #$03                    ; CA9A
    BEQ LCAA5                   ; CA9C
    LDA LDA1F                   ; CA9E
    STA EnemySprite,X           ; CAA1
    RTS                         ; CAA4
LCAA5:
    LDA LDA23                   ; CAA5
    STA EnemySprite,X           ; CAA8
    RTS                         ; CAAB
LCAAC:
    INX                         ; CAAC
    JMP LCA75                   ; CAAD
SpawnEnemy30Left:
; kind $30, X 0, Y $40, HP 1
    LDX #$00                    ; CAB0
LCAB2:
    LDA EnemyKind,X             ; CAB2
    CMP #$00                    ; CAB5
    BNE LCAF6                   ; CAB7
    LDA #$30                    ; CAB9
    STA EnemyKind,X             ; CABB
    INC EnemyCount              ; CABE
    LDA #$00                    ; CAC1
    STA EnemyX,X                ; CAC3
    LDA #$40                    ; CAC6
    STA EnemyY,X                ; CAC8
    LDA #$01                    ; CACB
    STA EnemyHP,X               ; CACD
    LDA CurrentStage            ; CAD0
    CMP #$01                    ; CAD3
    BEQ LCAE4                   ; CAD5
    CMP #$03                    ; CAD7
    BEQ LCAE4                   ; CAD9
    LDA LDA67                   ; CADB
    STA EnemySprite,X           ; CADE
    JMP LCAEA                   ; CAE1
LCAE4:
    LDA LDA27                   ; CAE4
    STA EnemySprite,X           ; CAE7
LCAEA:
    LDA #$00                    ; CAEA
    STA EnemyState,X            ; CAEC
    STA EVTAction,X             ; CAEF
    STA EnemyMoveY,X            ; CAF2
    RTS                         ; CAF5
LCAF6:
    INX                         ; CAF6
    JMP LCAB2                   ; CAF7
SpawnEnemy40Right:
; kind $40, X $F0, Y $40, HP 1
    LDX #$00                    ; CAFA
LCAFC:
    LDA EnemyKind,X             ; CAFC
    CMP #$00                    ; CAFF
    BNE LCB40                   ; CB01
    LDA #$40                    ; CB03
    STA EnemyKind,X             ; CB05
    INC EnemyCount              ; CB08
    LDA #$F0                    ; CB0B
    STA EnemyX,X                ; CB0D
    LDA #$40                    ; CB10
    STA EnemyY,X                ; CB12
    LDA #$01                    ; CB15
    STA EnemyHP,X               ; CB17
    LDA CurrentStage            ; CB1A
    CMP #$01                    ; CB1D
    BEQ LCB2E                   ; CB1F
    CMP #$03                    ; CB21
    BEQ LCB2E                   ; CB23
    LDA LDAE7                   ; CB25
    STA EnemySprite,X           ; CB28
    JMP LCB34                   ; CB2B
LCB2E:
    LDA LDAA7                   ; CB2E
    STA EnemySprite,X           ; CB31
LCB34:
    LDA #$00                    ; CB34
    STA EnemyState,X            ; CB36
    STA EVTAction,X             ; CB39
    STA EnemyMoveY,X            ; CB3C
    RTS                         ; CB3F
LCB40:
    INX                         ; CB40
    JMP LCAFC                   ; CB41
SpawnEnemy50Or60Left:
; X $30, Y 0; kind $50 or $60 by comparing with player X $0600
    LDX #$00                    ; CB44
LCB46:
    LDA EnemyKind,X             ; CB46
    CMP #$00                    ; CB49
    BNE LCBAA                   ; CB4B
    LDA #$30                    ; CB4D
    STA EnemyX,X                ; CB4F
    LDA #$00                    ; CB52
    STA EnemyY,X                ; CB54
    LDA PlayerY                 ; CB57
    STA EnemyMoveY,X            ; CB5A
    LDA PlayerX                 ; CB5D
    CMP EnemyX,X                ; CB60
    BCS LCB68                   ; CB63
    JMP LCB83                   ; CB65
LCB68:
    LDA #$50                    ; CB68
    STA EnemyKind,X             ; CB6A
    LDA PlayerX                 ; CB6D
    CLC                         ; CB70
    ADC #$10                    ; CB71
    STA LoopIndex               ; CB73
    LDA LoopIndex               ; CB76
    SEC                         ; CB79
    SBC EnemyX,X                ; CB7A
    STA EVTAction,X             ; CB7D
    JMP LCB9B                   ; CB80
LCB83:
    LDA #$60                    ; CB83
    STA EnemyKind,X             ; CB85
    LDA EnemyX,X                ; CB88
    CLC                         ; CB8B
    ADC #$10                    ; CB8C
    STA LoopIndex               ; CB8E
    LDA LoopIndex               ; CB91
    SEC                         ; CB94
    SBC PlayerX                 ; CB95
    STA EVTAction,X             ; CB98
LCB9B:
    INC EnemyCount              ; CB9B
    LDA #$01                    ; CB9E
    STA EnemyHP,X               ; CBA0
    LDA LDB27                   ; CBA3
    STA EnemySprite,X           ; CBA6
    RTS                         ; CBA9
LCBAA:
    INX                         ; CBAA
    JMP LCB46                   ; CBAB
SpawnEnemy50Or60Right:
; X $B0, Y 0; kind $50 or $60 by player X
    LDX #$00                    ; CBAE
LCBB0:
    LDA EnemyKind,X             ; CBB0
    CMP #$00                    ; CBB3
    BNE LCC14                   ; CBB5
    LDA #$B0                    ; CBB7
    STA EnemyX,X                ; CBB9
    LDA #$00                    ; CBBC
    STA EnemyY,X                ; CBBE
    LDA PlayerY                 ; CBC1
    STA EnemyMoveY,X            ; CBC4
    LDA PlayerX                 ; CBC7
    CMP EnemyX,X                ; CBCA
    BCS LCBD2                   ; CBCD
    JMP LCBED                   ; CBCF
LCBD2:
    LDA #$50                    ; CBD2
    STA EnemyKind,X             ; CBD4
    LDA PlayerX                 ; CBD7
    CLC                         ; CBDA
    ADC #$10                    ; CBDB
    STA LoopIndex               ; CBDD
    LDA LoopIndex               ; CBE0
    SEC                         ; CBE3
    SBC EnemyX,X                ; CBE4
    STA EVTAction,X             ; CBE7
    JMP LCC05                   ; CBEA
LCBED:
    LDA #$60                    ; CBED
    STA EnemyKind,X             ; CBEF
    LDA EnemyX,X                ; CBF2
    CLC                         ; CBF5
    ADC #$10                    ; CBF6
    STA LoopIndex               ; CBF8
    LDA LoopIndex               ; CBFB
    SEC                         ; CBFE
    SBC PlayerX                 ; CBFF
    STA EVTAction,X             ; CC02
LCC05:
    INC EnemyCount              ; CC05
    LDA #$01                    ; CC08
    STA EnemyHP,X               ; CC0A
    LDA LDB29                   ; CC0D
    STA EnemySprite,X           ; CC10
    RTS                         ; CC13
LCC14:
    INX                         ; CC14
    JMP LCBB0                   ; CC15
SpawnEnemy70Left:
; kind $70, X 0, Y $20
    LDX #$00                    ; CC18
LCC1A:
    LDA EnemyKind,X             ; CC1A
    CMP #$00                    ; CC1D
    BNE LCC3F                   ; CC1F
    LDA #$70                    ; CC21
    STA EnemyKind,X             ; CC23
    INC EnemyCount              ; CC26
    LDA #$00                    ; CC29
    STA EnemyX,X                ; CC2B
    LDA #$20                    ; CC2E
    STA EnemyY,X                ; CC30
    LDA #$01                    ; CC33
    STA EnemyHP,X               ; CC35
    LDA LDB2B                   ; CC38
    STA EnemySprite,X           ; CC3B
    RTS                         ; CC3E
LCC3F:
    INX                         ; CC3F
    JMP LCC1A                   ; CC40
SpawnEnemy80Right:
; kind $80, X $F8, Y $20
    LDX #$00                    ; CC43
LCC45:
    LDA EnemyKind,X             ; CC45
    CMP #$00                    ; CC48
    BNE LCC6A                   ; CC4A
    LDA #$80                    ; CC4C
    STA EnemyKind,X             ; CC4E
    INC EnemyCount              ; CC51
    LDA #$F8                    ; CC54
    STA EnemyX,X                ; CC56
    LDA #$20                    ; CC59
    STA EnemyY,X                ; CC5B
    LDA #$01                    ; CC5E
    STA EnemyHP,X               ; CC60
    LDA LDB2D                   ; CC63
    STA EnemySprite,X           ; CC66
    RTS                         ; CC69
LCC6A:
    INX                         ; CC6A
    JMP LCC45                   ; CC6B
SpawnEnemy90Left:
; kind $90, X $40, Y 0
    LDX #$00                    ; CC6E
LCC70:
    LDA EnemyKind,X             ; CC70
    CMP #$00                    ; CC73
    BNE LCCA9                   ; CC75
    LDA #$90                    ; CC77
    STA EnemyKind,X             ; CC79
    INC EnemyCount              ; CC7C
    LDA #$40                    ; CC7F
    STA EnemyX,X                ; CC81
    LDA #$00                    ; CC84
    STA EnemyY,X                ; CC86
    LDA #$01                    ; CC89
    STA EnemyHP,X               ; CC8B
    LDA CurrentStage            ; CC8E
    CMP #$01                    ; CC91
    BEQ LCCA2                   ; CC93
    CMP #$03                    ; CC95
    BEQ LCCA2                   ; CC97
    LDA LDB2F                   ; CC99
    STA EnemySprite,X           ; CC9C
    JMP LCCA8                   ; CC9F
LCCA2:
    LDA LDB44                   ; CCA2
    STA EnemySprite,X           ; CCA5
LCCA8:
    RTS                         ; CCA8
LCCA9:
    INX                         ; CCA9
    JMP LCC70                   ; CCAA
SpawnEnemy90Right:
; kind $90, X $B0, Y 0
    LDX #$00                    ; CCAD
LCCAF:
    LDA EnemyKind,X             ; CCAF
    CMP #$00                    ; CCB2
    BNE LCCD4                   ; CCB4
    LDA #$90                    ; CCB6
    STA EnemyKind,X             ; CCB8
    INC EnemyCount              ; CCBB
    LDA #$B0                    ; CCBE
    STA EnemyX,X                ; CCC0
    LDA #$00                    ; CCC3
    STA EnemyY,X                ; CCC5
    LDA #$01                    ; CCC8
    STA EnemyHP,X               ; CCCA
    LDA LDB33                   ; CCCD
    STA EnemySprite,X           ; CCD0
    RTS                         ; CCD3
LCCD4:
    INX                         ; CCD4
    JMP LCCAF                   ; CCD5
SpawnEnemyB0Left:
; kind $B0, X $40, Y 0
    LDX #$00                    ; CCD8
LCCDA:
    LDA EnemyKind,X             ; CCDA
    CMP #$00                    ; CCDD
    BNE LCCFF                   ; CCDF
    LDA #$B0                    ; CCE1
    STA EnemyKind,X             ; CCE3
    INC EnemyCount              ; CCE6
    LDA #$40                    ; CCE9
    STA EnemyX,X                ; CCEB
    LDA #$00                    ; CCEE
    STA EnemyY,X                ; CCF0
    LDA #$01                    ; CCF3
    STA EnemyHP,X               ; CCF5
    LDA LDB37                   ; CCF8
    STA EnemySprite,X           ; CCFB
    RTS                         ; CCFE
LCCFF:
    INX                         ; CCFF
    JMP LCCDA                   ; CD00
SpawnEnemyC0Right:
; kind $C0, X $C0, Y 0
    LDX #$00                    ; CD03
LCD05:
    LDA EnemyKind,X             ; CD05
    CMP #$00                    ; CD08
    BNE LCD2A                   ; CD0A
    LDA #$C0                    ; CD0C
    STA EnemyKind,X             ; CD0E
    INC EnemyCount              ; CD11
    LDA #$C0                    ; CD14
    STA EnemyX,X                ; CD16
    LDA #$00                    ; CD19
    STA EnemyY,X                ; CD1B
    LDA #$01                    ; CD1E
    STA EnemyHP,X               ; CD20
    LDA LDB37                   ; CD23
    STA EnemySprite,X           ; CD26
    RTS                         ; CD29
LCD2A:
    INX                         ; CD2A
    JMP LCD05                   ; CD2B
SpawnEnemyD0Left:
; kind $D0, X $40, Y 0
    LDX #$00                    ; CD2E
LCD30:
    LDA EnemyKind,X             ; CD30
    CMP #$00                    ; CD33
    BNE LCD55                   ; CD35
    LDA #$D0                    ; CD37
    STA EnemyKind,X             ; CD39
    INC EnemyCount              ; CD3C
    LDA #$40                    ; CD3F
    STA EnemyX,X                ; CD41
    LDA #$00                    ; CD44
    STA EnemyY,X                ; CD46
    LDA #$01                    ; CD49
    STA EnemyHP,X               ; CD4B
    LDA LDB41                   ; CD4E
    STA EnemySprite,X           ; CD51
    RTS                         ; CD54
LCD55:
    INX                         ; CD55
    JMP LCD30                   ; CD56
SpawnEnemyD0Right:
; kind $D0, X $C0, Y 0
    LDX #$00                    ; CD59
LCD5B:
    LDA EnemyKind,X             ; CD5B
    CMP #$00                    ; CD5E
    BNE LCD80                   ; CD60
    LDA #$D0                    ; CD62
    STA EnemyKind,X             ; CD64
    INC EnemyCount              ; CD67
    LDA #$C0                    ; CD6A
    STA EnemyX,X                ; CD6C
    LDA #$00                    ; CD6F
    STA EnemyY,X                ; CD71
    LDA #$01                    ; CD74
    STA EnemyHP,X               ; CD76
    LDA LDB41                   ; CD79
    STA EnemySprite,X           ; CD7C
    RTS                         ; CD7F
LCD80:
    INX                         ; CD80
    JMP LCD5B                   ; CD81
SpawnEnemyD2Left:
; kind $D2, X $38, Y 0
    LDX #$00                    ; CD84
LCD86:
    LDA EnemyKind,X             ; CD86
    CMP #$00                    ; CD89
    BNE LCDAB                   ; CD8B
    LDA #$D2                    ; CD8D
    STA EnemyKind,X             ; CD8F
    INC EnemyCount              ; CD92
    LDA #$38                    ; CD95
    STA EnemyX,X                ; CD97
    LDA #$00                    ; CD9A
    STA EnemyY,X                ; CD9C
    LDA #$01                    ; CD9F
    STA EnemyHP,X               ; CDA1
    LDA LDB42                   ; CDA4
    STA EnemySprite,X           ; CDA7
    RTS                         ; CDAA
LCDAB:
    INX                         ; CDAB
    JMP LCD86                   ; CDAC
SpawnEnemyD4Right:
; kind $D4, X $C8, Y 0
    LDX #$00                    ; CDAF
LCDB1:
    LDA EnemyKind,X             ; CDB1
    CMP #$00                    ; CDB4
    BNE LCDD6                   ; CDB6
    LDA #$D4                    ; CDB8
    STA EnemyKind,X             ; CDBA
    INC EnemyCount              ; CDBD
    LDA #$C8                    ; CDC0
    STA EnemyX,X                ; CDC2
    LDA #$00                    ; CDC5
    STA EnemyY,X                ; CDC7
    LDA #$01                    ; CDCA
    STA EnemyHP,X               ; CDCC
    LDA LDB42                   ; CDCF
    STA EnemySprite,X           ; CDD2
    RTS                         ; CDD5
LCDD6:
    INX                         ; CDD6
    JMP LCDB1                   ; CDD7
SpawnEnemyD5Center:
; kind $D5, X $80, Y 0, HP 8
    LDX #$00                    ; CDDA
LCDDC:
    LDA EnemyKind,X             ; CDDC
    CMP #$00                    ; CDDF
    BNE LCE01                   ; CDE1
    LDA #$D5                    ; CDE3
    STA EnemyKind,X             ; CDE5
    INC EnemyCount              ; CDE8
    LDA #$80                    ; CDEB
    STA EnemyX,X                ; CDED
    LDA #$00                    ; CDF0
    STA EnemyY,X                ; CDF2
    LDA #$08                    ; CDF5
    STA EnemyHP,X               ; CDF7
    LDA LDF75                   ; CDFA
    STA EnemySprite,X           ; CDFD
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
    STA LoopIndex               ; CE12
MoveEnemySlot:
; MoveEnemies loop body for slot X by kind $0650,X; StepToNextEnemy (bank 0AD) jumps back here for the next slot
    LDA EnemyKind,X             ; CE15
    CMP #$10                    ; CE18
    BNE LCE82                   ; CE1A
    INC EnemyFireTimer,X        ; CE1C
    LDA EnemyState,X            ; CE1F
    CMP #$80                    ; CE22
    BEQ LCE5E                   ; CE24
    INC EnemyY,X                ; CE26
    INC EnemyY,X                ; CE29
    INC EnemyY,X                ; CE2C
    LDA EnemyY,X                ; CE2F
    CMP #$8A                    ; CE32
    BCC LCE64                   ; CE34
    LDA LDA1C                   ; CE36
    STA EnemySprite,X           ; CE39
    LDA EnemyY,X                ; CE3C
    CMP #$95                    ; CE3F
    BCC LCE64                   ; CE41
    LDA LDA1D                   ; CE43
    STA EnemySprite,X           ; CE46
    LDA EnemyY,X                ; CE49
    CMP #$A0                    ; CE4C
    BCC LCE64                   ; CE4E
    LDA #$80                    ; CE50
    STA EnemyState,X            ; CE52
    LDA LDA1E                   ; CE55
    STA EnemySprite,X           ; CE58
    JMP LCE64                   ; CE5B
LCE5E:
    DEC EnemyY,X                ; CE5E
    DEC EnemyY,X                ; CE61
LCE64:
    INC EnemyX,X                ; CE64
    INC EnemyX,X                ; CE67
    LDA EnemyX,X                ; CE6A
    CMP #$F8                    ; CE6D
    BCC LCE7F                   ; CE6F
    DEC EnemyCount              ; CE71
    LDA #$00                    ; CE74
    STA EnemyFireTimer,X        ; CE76
    STA EnemyKind,X             ; CE79
    STA EnemyState,X            ; CE7C
LCE7F:
    JMP StepToNextEnemy         ; CE7F
LCE82:
    CMP #$20                    ; CE82
    BNE LCEEC                   ; CE84
    INC EnemyFireTimer,X        ; CE86
    LDA EnemyState,X            ; CE89
    CMP #$80                    ; CE8C
    BEQ LCEC8                   ; CE8E
    INC EnemyY,X                ; CE90
    INC EnemyY,X                ; CE93
    INC EnemyY,X                ; CE96
    LDA EnemyY,X                ; CE99
    CMP #$8A                    ; CE9C
    BCC LCECE                   ; CE9E
    LDA LDA20                   ; CEA0
    STA EnemySprite,X           ; CEA3
    LDA EnemyY,X                ; CEA6
    CMP #$95                    ; CEA9
    BCC LCECE                   ; CEAB
    LDA LDA21                   ; CEAD
    STA EnemySprite,X           ; CEB0
    LDA EnemyY,X                ; CEB3
    CMP #$A0                    ; CEB6
    BCC LCECE                   ; CEB8
    LDA #$80                    ; CEBA
    STA EnemyState,X            ; CEBC
    LDA LDA22                   ; CEBF
    STA EnemySprite,X           ; CEC2
    JMP LCECE                   ; CEC5
LCEC8:
    DEC EnemyY,X                ; CEC8
    DEC EnemyY,X                ; CECB
LCECE:
    DEC EnemyX,X                ; CECE
    DEC EnemyX,X                ; CED1
    LDA EnemyX,X                ; CED4
    CMP #$08                    ; CED7
    BCS LCEE9                   ; CED9
    DEC EnemyCount              ; CEDB
    LDA #$00                    ; CEDE
    STA EnemyFireTimer,X        ; CEE0
    STA EnemyKind,X             ; CEE3
    STA EnemyState,X            ; CEE6
LCEE9:
    JMP StepToNextEnemy         ; CEE9
LCEEC:
    CMP #$30                    ; CEEC
    BNE LCF6B                   ; CEEE
    INC EnemyFireTimer,X        ; CEF0
    LDA EnemyState,X            ; CEF3
    CMP #$80                    ; CEF6
    BEQ LCF1A                   ; CEF8
    INC EnemyX,X                ; CEFA
    INC EnemyX,X                ; CEFD
    LDA EnemyX,X                ; CF00
    CMP #$60                    ; CF03
    BCC LCF51                   ; CF05
    CMP #$F8                    ; CF07
    BCS LCF54                   ; CF09
    LDA EnemyState,X            ; CF0B
    CMP #$00                    ; CF0E
    BNE LCF51                   ; CF10
    LDA #$80                    ; CF12
    STA EnemyState,X            ; CF14
    JMP LCF51                   ; CF17
LCF1A:
    STX EnemyIndex              ; CF1A
    JSR StepEnemy30Path         ; CF1D
    LDA EVTAction,X             ; CF20
    CMP #$3F                    ; CF23
    BCC LCF51                   ; CF25
    LDA #$00                    ; CF27
    STA EVTAction,X             ; CF29
    STA EnemyMoveY,X            ; CF2C
    STA EnemyWait,X             ; CF2F
    LDA #$C0                    ; CF32
    STA EnemyState,X            ; CF34
    LDA CurrentStage            ; CF37
    CMP #$01                    ; CF3A
    BEQ LCF4B                   ; CF3C
    CMP #$03                    ; CF3E
    BEQ LCF4B                   ; CF40
    LDA LDA67                   ; CF42
    STA EnemySprite,X           ; CF45
    JMP StepToNextEnemy         ; CF48
LCF4B:
    LDA LDA27                   ; CF4B
    STA EnemySprite,X           ; CF4E
LCF51:
    JMP StepToNextEnemy         ; CF51
LCF54:
    LDA #$00                    ; CF54
    STA EnemyFireTimer,X        ; CF56
    STA EnemyKind,X             ; CF59
    STA EnemyState,X            ; CF5C
    STA EVTAction,X             ; CF5F
    STA EnemyMoveY,X            ; CF62
    STA EnemyWait,X             ; CF65
    JMP StepToNextEnemy         ; CF68
LCF6B:
    CMP #$40                    ; CF6B
    BNE LCFEA                   ; CF6D
    INC EnemyFireTimer,X        ; CF6F
    LDA EnemyState,X            ; CF72
    CMP #$80                    ; CF75
    BEQ LCF99                   ; CF77
    DEC EnemyX,X                ; CF79
    DEC EnemyX,X                ; CF7C
    LDA EnemyX,X                ; CF7F
    CMP #$A0                    ; CF82
    BCS LCFD0                   ; CF84
    CMP #$03                    ; CF86
    BCC LCFD3                   ; CF88
    LDA EnemyState,X            ; CF8A
    CMP #$00                    ; CF8D
    BNE LCFD0                   ; CF8F
    LDA #$80                    ; CF91
    STA EnemyState,X            ; CF93
    JMP LCFD0                   ; CF96
LCF99:
    STX EnemyIndex              ; CF99
    JSR StepEnemy40Path         ; CF9C
    LDA EVTAction,X             ; CF9F
    CMP #$3F                    ; CFA2
    BCC LCFD0                   ; CFA4
    LDA #$00                    ; CFA6
    STA EVTAction,X             ; CFA8
    STA EnemyMoveY,X            ; CFAB
    STA EnemyWait,X             ; CFAE
    LDA #$C0                    ; CFB1
    STA EnemyState,X            ; CFB3
    LDA CurrentStage            ; CFB6
    CMP #$01                    ; CFB9
    BEQ LCFCA                   ; CFBB
    CMP #$03                    ; CFBD
    BEQ LCFCA                   ; CFBF
    LDA LDAE7                   ; CFC1
    STA EnemySprite,X           ; CFC4
    JMP LCFD0                   ; CFC7
LCFCA:
    LDA LDAA7                   ; CFCA
    STA EnemySprite,X           ; CFCD
LCFD0:
    JMP StepToNextEnemy         ; CFD0
LCFD3:
    LDA #$00                    ; CFD3
    STA EnemyFireTimer,X        ; CFD5
    STA EnemyKind,X             ; CFD8
    STA EnemyState,X            ; CFDB
    STA EVTAction,X             ; CFDE
    STA EnemyMoveY,X            ; CFE1
    STA EnemyWait,X             ; CFE4
    JMP StepToNextEnemy         ; CFE7
LCFEA:
    CMP #$50                    ; CFEA
    BEQ LCFF1                   ; CFEC
    JMP LD0BE                   ; CFEE
LCFF1:
    INC EnemyFireTimer,X        ; CFF1
    LDA EnemyXFrac,X            ; CFF4
    STA Work16C                 ; CFF7
    LDA EnemyX,X                ; CFFA
    STA Work16C+1               ; CFFD
    LDA EVTAction,X             ; D000
    STA Work16A                 ; D003
    LDA #$00                    ; D006
    STA Work16A+1               ; D008
    CLC                         ; D00B
    ROL Work16A                 ; D00C
    ROL Work16A+1               ; D00F
    CLC                         ; D012
    ROL Work16A                 ; D013
    ROL Work16A+1               ; D016
    LDA Work16A                 ; D019
    CLC                         ; D01C
    ADC Work16C                 ; D01D
    STA Work16C                 ; D020
    LDA Work16A+1               ; D023
    ADC Work16C+1               ; D026
    STA Work16C+1               ; D029
    LDA Work16C                 ; D02C
    STA EnemyXFrac,X            ; D02F
    LDA Work16C+1               ; D032
    STA EnemyX,X                ; D035
    LDA EnemyX,X                ; D038
    CMP #$FA                    ; D03B
    BCC LD042                   ; D03D
    JMP LD0AA                   ; D03F
LD042:
    LDA EnemyMoveY,X            ; D042
    STA Work16A+1               ; D045
    LDA #$00                    ; D048
    STA Work16A                 ; D04A
    LSR Work16A+1               ; D04D
    ROR Work16A                 ; D050
    LSR Work16A+1               ; D053
    ROR Work16A                 ; D056
    LSR Work16A+1               ; D059
    ROR Work16A                 ; D05C
    LSR Work16A+1               ; D05F
    ROR Work16A                 ; D062
    LSR Work16A+1               ; D065
    ROR Work16A                 ; D068
    LDA Work16A+1               ; D06B
    CMP #$03                    ; D06E
    BCC LD078                   ; D070
    LSR Work16A+1               ; D072
    ROR Work16A                 ; D075
LD078:
    LDA EnemyYFrac,X            ; D078
    STA Work16C                 ; D07B
    LDA EnemyY,X                ; D07E
    STA Work16C+1               ; D081
    LDA Work16A                 ; D084
    CLC                         ; D087
    ADC Work16C                 ; D088
    STA Work16C                 ; D08B
    LDA Work16A+1               ; D08E
    ADC Work16C+1               ; D091
    STA Work16C+1               ; D094
    LDA Work16C                 ; D097
    STA EnemyYFrac,X            ; D09A
    LDA Work16C+1               ; D09D
    STA EnemyY,X                ; D0A0
    LDA EnemyY,X                ; D0A3
    CMP #$F0                    ; D0A6
    BCC LD0BB                   ; D0A8
LD0AA:
    LDA #$00                    ; D0AA
    STA EnemyFireTimer,X        ; D0AC
    STA EnemyKind,X             ; D0AF
    STA EnemyState,X            ; D0B2
    STA EVTAction,X             ; D0B5
    STA EnemyMoveY,X            ; D0B8
LD0BB:
    JMP StepToNextEnemy         ; D0BB
LD0BE:
    CMP #$60                    ; D0BE
    BEQ LD0C5                   ; D0C0
    JMP LD192                   ; D0C2
LD0C5:
    INC EnemyFireTimer,X        ; D0C5
    LDA EnemyXFrac,X            ; D0C8
    STA Work16C                 ; D0CB
    LDA EnemyX,X                ; D0CE
    STA Work16C+1               ; D0D1
    LDA EVTAction,X             ; D0D4
    STA Work16A                 ; D0D7
    LDA #$00                    ; D0DA
    STA Work16A+1               ; D0DC
    CLC                         ; D0DF
    ROL Work16A                 ; D0E0
    ROL Work16A+1               ; D0E3
    CLC                         ; D0E6
    ROL Work16A                 ; D0E7
    ROL Work16A+1               ; D0EA
    LDA Work16C                 ; D0ED
    SEC                         ; D0F0
    SBC Work16A                 ; D0F1
    STA Work16A                 ; D0F4
    LDA Work16C+1               ; D0F7
    SBC Work16A+1               ; D0FA
    STA Work16A+1               ; D0FD
    LDA Work16A                 ; D100
    STA EnemyXFrac,X            ; D103
    LDA Work16A+1               ; D106
    STA EnemyX,X                ; D109
    LDA EnemyX,X                ; D10C
    CMP #$FA                    ; D10F
    BCC LD116                   ; D111
    JMP LD17E                   ; D113
LD116:
    LDA EnemyMoveY,X            ; D116
    STA Work16A+1               ; D119
    LDA #$00                    ; D11C
    STA Work16A                 ; D11E
    LSR Work16A+1               ; D121
    ROR Work16A                 ; D124
    LSR Work16A+1               ; D127
    ROR Work16A                 ; D12A
    LSR Work16A+1               ; D12D
    ROR Work16A                 ; D130
    LSR Work16A+1               ; D133
    ROR Work16A                 ; D136
    LSR Work16A+1               ; D139
    ROR Work16A                 ; D13C
    LDA Work16A+1               ; D13F
    CMP #$03                    ; D142
    BCC LD14C                   ; D144
    LSR Work16A+1               ; D146
    ROR Work16A                 ; D149
LD14C:
    LDA EnemyYFrac,X            ; D14C
    STA Work16C                 ; D14F
    LDA EnemyY,X                ; D152
    STA Work16C+1               ; D155
    LDA Work16A                 ; D158
    CLC                         ; D15B
    ADC Work16C                 ; D15C
    STA Work16C                 ; D15F
    LDA Work16A+1               ; D162
    ADC Work16C+1               ; D165
    STA Work16C+1               ; D168
    LDA Work16C                 ; D16B
    STA EnemyYFrac,X            ; D16E
    LDA Work16C+1               ; D171
    STA EnemyY,X                ; D174
    LDA EnemyY,X                ; D177
    CMP #$F0                    ; D17A
    BCC LD18F                   ; D17C
LD17E:
    LDA #$00                    ; D17E
    STA EnemyFireTimer,X        ; D180
    STA EnemyKind,X             ; D183
    STA EnemyState,X            ; D186
    STA EVTAction,X             ; D189
    STA EnemyMoveY,X            ; D18C
LD18F:
    JMP StepToNextEnemy         ; D18F
LD192:
    CMP #$70                    ; D192
    BNE LD1CA                   ; D194
    INC EnemyFireTimer,X        ; D196
    INC EnemyY,X                ; D199
    INC EnemyY,X                ; D19C
    INC EnemyX,X                ; D19F
    INC EnemyX,X                ; D1A2
    INC EnemyX,X                ; D1A5
    LDA EnemyY,X                ; D1A8
    LDA EnemyX,X                ; D1AB
    CMP #$F8                    ; D1AE
    BCS LD1B9                   ; D1B0
    LDA EnemyY,X                ; D1B2
    CMP #$F8                    ; D1B5
    BCC LD1C7                   ; D1B7
LD1B9:
    DEC EnemyCount              ; D1B9
    LDA #$00                    ; D1BC
    STA EnemyFireTimer,X        ; D1BE
    STA EnemyKind,X             ; D1C1
    STA EnemyState,X            ; D1C4
LD1C7:
    JMP StepToNextEnemy         ; D1C7
LD1CA:
    CMP #$80                    ; D1CA
    BNE LD1FF                   ; D1CC
    INC EnemyFireTimer,X        ; D1CE
    INC EnemyY,X                ; D1D1
    INC EnemyY,X                ; D1D4
    DEC EnemyX,X                ; D1D7
    DEC EnemyX,X                ; D1DA
    DEC EnemyX,X                ; D1DD
    LDA EnemyX,X                ; D1E0
    CMP #$08                    ; D1E3
    BCC LD1EE                   ; D1E5
    LDA EnemyY,X                ; D1E7
    CMP #$F8                    ; D1EA
    BCC LD1FC                   ; D1EC
LD1EE:
    DEC EnemyCount              ; D1EE
    LDA #$00                    ; D1F1
    STA EnemyFireTimer,X        ; D1F3
    STA EnemyKind,X             ; D1F6
    STA EnemyState,X            ; D1F9
LD1FC:
    JMP StepToNextEnemy         ; D1FC
LD1FF:
    CMP #$90                    ; D1FF
    BEQ LD206                   ; D201
    JMP LD346                   ; D203
LD206:
    INC EnemyFireTimer,X        ; D206
    LDA EnemyState,X            ; D209
    CMP #$80                    ; D20C
    BEQ LD231                   ; D20E
    INC EnemyY,X                ; D210
    INC EnemyY,X                ; D213
    INC EnemyY,X                ; D216
    LDA EnemyY,X                ; D219
    CMP #$50                    ; D21C
    BCS LD223                   ; D21E
    JMP LD343                   ; D220
LD223:
    LDA #$80                    ; D223
    STA EnemyState,X            ; D225
    STX EnemyIndex              ; D228
    JSR AimEnemy90AtPlayer      ; D22B
    JMP LD343                   ; D22E
LD231:
    INC EnemyWait,X             ; D231
    LDA EnemyWait,X             ; D234
    CMP #$03                    ; D237
    BCC LD26C                   ; D239
    LDA #$00                    ; D23B
    STA EnemyWait,X             ; D23D
    INC EVTConvert,X            ; D240
    LDA EVTConvert,X            ; D243
    CMP #$04                    ; D246
    BCC LD24F                   ; D248
    LDA #$00                    ; D24A
    STA EVTConvert,X            ; D24C
LD24F:
    LDY EVTConvert,X            ; D24F
    LDA CurrentStage            ; D252
    CMP #$01                    ; D255
    BEQ LD266                   ; D257
    CMP #$03                    ; D259
    BEQ LD266                   ; D25B
    LDA LDB2F,Y                 ; D25D
    STA EnemySprite,X           ; D260
    JMP LD26C                   ; D263
LD266:
    LDA LDB44,Y                 ; D266
    STA EnemySprite,X           ; D269
LD26C:
    LDA EVTAction,X             ; D26C
    STA Work16A                 ; D26F
    LDA #$00                    ; D272
    STA Work16A+1               ; D274
    CLC                         ; D277
    ROL Work16A                 ; D278
    ROL Work16A+1               ; D27B
    CLC                         ; D27E
    ROL Work16A                 ; D27F
    ROL Work16A+1               ; D282
    LDA Work16A+1               ; D285
    CMP #$02                    ; D288
    BCC LD294                   ; D28A
    LDA #$FF                    ; D28C
    STA AimShiftFlag            ; D28E
    JMP LD29B                   ; D291
LD294:
    CLC                         ; D294
    ROL Work16A                 ; D295
    ROL Work16A+1               ; D298
LD29B:
    LDA EnemyXFrac,X            ; D29B
    STA Work16C                 ; D29E
    LDA EnemyX,X                ; D2A1
    STA Work16C+1               ; D2A4
    LDA Work16A                 ; D2A7
    CLC                         ; D2AA
    ADC Work16C                 ; D2AB
    STA Work16C                 ; D2AE
    LDA Work16A+1               ; D2B1
    ADC Work16C+1               ; D2B4
    STA Work16C+1               ; D2B7
    LDA Work16C                 ; D2BA
    STA EnemyXFrac,X            ; D2BD
    LDA Work16C+1               ; D2C0
    STA EnemyX,X                ; D2C3
    LDA EnemyMoveY,X            ; D2C6
    STA Work16A                 ; D2C9
    LDA #$00                    ; D2CC
    STA Work16A+1               ; D2CE
    CLC                         ; D2D1
    ROL Work16A                 ; D2D2
    ROL Work16A+1               ; D2D5
    CLC                         ; D2D8
    ROL Work16A                 ; D2D9
    ROL Work16A+1               ; D2DC
    LDA AimShiftFlag            ; D2DF
    CMP #$FF                    ; D2E2
    BEQ LD2ED                   ; D2E4
    CLC                         ; D2E6
    ROL Work16A                 ; D2E7
    ROL Work16A+1               ; D2EA
LD2ED:
    LDA EnemyYFrac,X            ; D2ED
    STA Work16C                 ; D2F0
    LDA EnemyY,X                ; D2F3
    STA Work16C+1               ; D2F6
    LDA Work16A                 ; D2F9
    CLC                         ; D2FC
    ADC Work16C                 ; D2FD
    STA Work16C                 ; D300
    LDA Work16A+1               ; D303
    ADC Work16C+1               ; D306
    STA Work16C+1               ; D309
    LDA Work16C                 ; D30C
    STA EnemyYFrac,X            ; D30F
    LDA Work16C+1               ; D312
    STA EnemyY,X                ; D315
    LDA EnemyX,X                ; D318
    CMP #$FA                    ; D31B
    BCC LD322                   ; D31D
    JMP LD32C                   ; D31F
LD322:
    LDA EnemyY,X                ; D322
    CMP #$F8                    ; D325
    BCC LD343                   ; D327
    DEC EnemyCount              ; D329
LD32C:
    LDA #$00                    ; D32C
    STA EnemyFireTimer,X        ; D32E
    STA EnemyKind,X             ; D331
    STA EnemyState,X            ; D334
    STA EVTAction,X             ; D337
    STA EnemyMoveY,X            ; D33A
    STA EnemyWait,X             ; D33D
    STA EVTConvert,X            ; D340
LD343:
    JMP StepToNextEnemy         ; D343
LD346:
    CMP #$A0                    ; D346
    BEQ LD34D                   ; D348
    JMP LD467                   ; D34A
LD34D:
    INC EnemyFireTimer,X        ; D34D
    INC EnemyWait,X             ; D350
    LDA EnemyWait,X             ; D353
    CMP #$03                    ; D356
    BCC LD377                   ; D358
    LDA #$00                    ; D35A
    STA EnemyWait,X             ; D35C
    INC EVTConvert,X            ; D35F
    LDA EVTConvert,X            ; D362
    CMP #$04                    ; D365
    BCC LD36E                   ; D367
    LDA #$00                    ; D369
    STA EVTConvert,X            ; D36B
LD36E:
    LDY EVTConvert,X            ; D36E
    LDA LDB33,Y                 ; D371
    STA EnemySprite,X           ; D374
LD377:
    LDA EVTAction,X             ; D377
    STA Work16A                 ; D37A
    LDA #$00                    ; D37D
    STA Work16A+1               ; D37F
    CLC                         ; D382
    ROL Work16A                 ; D383
    ROL Work16A+1               ; D386
    CLC                         ; D389
    ROL Work16A                 ; D38A
    ROL Work16A+1               ; D38D
    LDA AimShiftFlag            ; D390
    CMP #$FF                    ; D393
    BEQ LD39E                   ; D395
    CLC                         ; D397
    ROL Work16A                 ; D398
    ROL Work16A+1               ; D39B
LD39E:
    LDA EnemyXFrac,X            ; D39E
    STA Work16C                 ; D3A1
    LDA EnemyX,X                ; D3A4
    STA Work16C+1               ; D3A7
    LDA Work16C                 ; D3AA
    SEC                         ; D3AD
    SBC Work16A                 ; D3AE
    STA Work16C                 ; D3B1
    LDA Work16C+1               ; D3B4
    SBC Work16A+1               ; D3B7
    STA Work16C+1               ; D3BA
    LDA Work16C                 ; D3BD
    STA EnemyXFrac,X            ; D3C0
    LDA Work16C+1               ; D3C3
    STA EnemyX,X                ; D3C6
    LDA EnemyMoveY,X            ; D3C9
    STA Work16A                 ; D3CC
    LDA #$00                    ; D3CF
    STA Work16A+1               ; D3D1
    CLC                         ; D3D4
    ROL Work16A                 ; D3D5
    ROL Work16A+1               ; D3D8
    CLC                         ; D3DB
    ROL Work16A                 ; D3DC
    ROL Work16A+1               ; D3DF
    LDA Work16A                 ; D3E2
    STA EnemyIndex              ; D3E5
    LDA Work16A+1               ; D3E8
    STA ShotIndex               ; D3EB
    CLC                         ; D3EE
    ROL Work16A                 ; D3EF
    ROL Work16A+1               ; D3F2
    LDA Work16A                 ; D3F5
    CLC                         ; D3F8
    ADC EnemyIndex              ; D3F9
    STA Work16A                 ; D3FC
    BCC LD404                   ; D3FF
    INC Work16A+1               ; D401
LD404:
    LDA Work16A+1               ; D404
    CLC                         ; D407
    ADC ShotIndex               ; D408
    STA Work16A+1               ; D40B
    LDA EnemyYFrac,X            ; D40E
    STA Work16C                 ; D411
    LDA EnemyY,X                ; D414
    STA Work16C+1               ; D417
    LDA Work16C                 ; D41A
    CLC                         ; D41D
    ADC Work16A                 ; D41E
    STA Work16C                 ; D421
    LDA Work16C+1               ; D424
    ADC Work16A+1               ; D427
    STA Work16C+1               ; D42A
    LDA Work16C                 ; D42D
    STA EnemyYFrac,X            ; D430
    LDA Work16C+1               ; D433
    STA EnemyY,X                ; D436
    LDA EnemyX,X                ; D439
    CMP #$06                    ; D43C
    BCS LD443                   ; D43E
    JMP LD44D                   ; D440
LD443:
    LDA EnemyY,X                ; D443
    CMP #$FA                    ; D446
    BCC LD464                   ; D448
    DEC EnemyCount              ; D44A
LD44D:
    LDA #$00                    ; D44D
    STA EnemyFireTimer,X        ; D44F
    STA EnemyKind,X             ; D452
    STA EnemyState,X            ; D455
    STA EVTAction,X             ; D458
    STA EnemyMoveY,X            ; D45B
    STA EnemyWait,X             ; D45E
    STA EVTConvert,X            ; D461
LD464:
    JMP StepToNextEnemy         ; D464
LD467:
    CMP #$B0                    ; D467
    BEQ LD46E                   ; D469
    JMP MoveEnemyKindsC0Up      ; D46B
LD46E:
    INC EnemyFireTimer,X        ; D46E
    LDA EnemyState,X            ; D471
    CMP #$80                    ; D474
    BEQ LD4A5                   ; D476
    INC EnemyY,X                ; D478
    INC EnemyY,X                ; D47B
    INC EnemyY,X                ; D47E
    INC EnemyY,X                ; D481
    INC EnemyY,X                ; D484
    INC EnemyY,X                ; D487
    LDA EnemyY,X                ; D48A
    CMP #$A0                    ; D48D
    BCS LD494                   ; D48F
    JMP LD4D3                   ; D491
LD494:
    LDA #$80                    ; D494
    STA EnemyState,X            ; D496
    LDA EnemyX,X                ; D499
    CLC                         ; D49C
    ADC #$08                    ; D49D
    STA EnemyX,X                ; D49F
    JMP LD4D3                   ; D4A2
LD4A5:
    DEC EnemyY,X                ; D4A5
    DEC EnemyY,X                ; D4A8
    LDA EnemyMoveY,X            ; D4AB
    CMP #$09                    ; D4AE
    BCS LD4BE                   ; D4B0
    INC EnemyMoveY,X            ; D4B2
    LDY EnemyMoveY,X            ; D4B5
    LDA LDB37,Y                 ; D4B8
    STA EnemySprite,X           ; D4BB
LD4BE:
    LDA EnemyY,X                ; D4BE
    CMP #$08                    ; D4C1
    BCS LD4D3                   ; D4C3
    LDA #$00                    ; D4C5
    STA EnemyFireTimer,X        ; D4C7
    STA EnemyKind,X             ; D4CA
    STA EnemyState,X            ; D4CD
    STA EnemyMoveY,X            ; D4D0
LD4D3:
    JMP StepToNextEnemy         ; D4D3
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
; data region $15D656-$15D657 (unused): two bytes ($0100) of a 256-entry, 4-byte speed table $D4D6-$D8D5 (X/Y speed words around a circle, Pool Pro's $10F:$E001 table with $0100 for its $00FF peaks), which nothing in Sky Fighter reads (no operand, word or immediate pair gives an address in $D4D6-$D8D5 in banks 0AC-0AF); the rest of it is identified as a copy
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
; data region $15D6D6-$15D6D7 (unused): two more bytes ($0100) of the never-read speed table $D4D6-$D8D5 (see $D656)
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
; data region $15D8D6-$15D9D6 (unused): a 257-byte arctangent table rising from 0 to $20 (angle for the ratio smaller/larger x 256): byte for byte Earth'sstarfighter's aim-angle table $040:$8E28 read by GetAimAngle; nothing in Sky Fighter reads it (no operand, word or immediate pair gives $D8D6-$D9D6 in banks 0AC-0AF; the word hits are in graphics data)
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
; data region $15D9D7-$15D9FF (unused): first 41 bytes of the 64-byte table $D9D7-$DA16 after the arctangent table (two runs of 32 values stepping by 8: $FC down to $04, with $04 in place of $34 at $D9F0, and $84 up to $7C), a variant of the table that follows the same arctangent table in Fungi ($02E:$DEB5); no operand, word or immediate pair gives $D9D7-$DA16; the CDL read flags on $DA00-$DA25 are the page-crossing dummy reads of LDA $DAE7,Y at $A545 (Y = $19-$3E)
    .byte $FC,$F4,$EC,$E4,$DC,$D4,$CC,$C4,$BC,$B4,$AC,$A4,$9C,$94,$8C,$84
    .byte $7C,$74,$6C,$64,$5C,$54,$4C,$44,$3C,$04,$2C,$24,$1C,$14,$0C,$04
    .byte $84,$8C,$94,$9C,$A4,$AC,$B4,$BC,$C4,$CC,$D4,$DC,$E4,$EC,$F4,$FC
    .byte $04,$0C,$14,$1C,$24,$2C,$34,$3C,$44,$4C,$54,$5C,$64,$6C,$74,$7C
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
    .byte $1A,$1B,$1C
; data region $15DA26-$15DA26 (unused): last of the four frame numbers $1A-$1D at $DA23: only $DA23 is read (LDA $DA23 at $CAA5); $DA24/$DA25 carry CDL read flags only from the dummy reads of LDA $DAE7,Y at $A545
    .byte $1D
LDA27:
    .byte $10,$10,$10,$10,$11,$11,$11,$11,$11,$11,$11,$11,$12,$12,$12,$12
    .byte $12,$12,$12,$12,$13,$13,$13,$13,$13,$13,$13,$13,$14,$14,$14,$14
    .byte $14,$14,$14,$14,$15,$15,$15,$15,$15,$15,$15,$15,$16,$16,$16,$16
    .byte $16,$16,$16,$16,$17,$17,$17,$17,$17,$17,$17,$17,$10,$10,$10
; data region $15DA66-$15DA66 (unused): entry $3F of the 64-byte frame table $DA27 (read by LDA $DA27,Y at $A51E with Y = EVTAction 0-$3E: StepEnemy30Path's caller resets it at $3F, CMP #$3F at $CF23)
    .byte $10
LDA67:
    .byte $3A,$3A,$3A,$3A,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3C,$3C,$3C,$3C
    .byte $3C,$3C,$3C,$3C,$3D,$3D,$3D,$3D,$3D,$3D,$3D,$3D,$3E,$3E,$3E,$3E
    .byte $3E,$3E,$3E,$3E,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$40,$40,$40,$40
    .byte $40,$40,$40,$40,$41,$41,$41,$41,$41,$41,$41,$41,$3A,$3A,$3A
; data region $15DAA6-$15DAA6 (unused): entry $3F of the 64-byte frame table $DA67 (LDA $DA67,Y at $A515, Y = 0-$3E as for $DA27)
    .byte $3A
LDAA7:
    .byte $14,$14,$14,$14,$13,$13,$13,$13,$13,$13,$13,$13,$12,$12,$12,$12
    .byte $12,$12,$12,$12,$11,$11,$11,$11,$11,$11,$11,$11,$10,$10,$10,$10
    .byte $10,$10,$10,$10,$17,$17,$17,$17,$17,$17,$17,$17,$16,$16,$16,$16
    .byte $16,$16,$16,$16,$15,$15,$15,$15,$15,$15,$15,$15,$14,$14,$14
; data region $15DAE6-$15DAE6 (unused): entry $3F of the 64-byte frame table $DAA7 (LDA $DAA7,Y at $A54E, Y = 0-$3E: CMP #$3F at $CFA2)
    .byte $14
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
; data region $15DB4A-$15DB4A (table): energy item sprite number at $DB4A, read by LDA $DB4A at $C4A9 while EnergyItemActive ($0885) is set (an energy drop, not seen in recorded play)
    .byte $34
LDB4B:
    .byte $04,$05,$06,$07
; data region $15DB4F-$15DB50 (unused): entries 4-5 of the player shot sprite table $DB4B (LDA $DB4B,Y at $C4F6, Y = ShotLevel $0D07): ShotLevel is 0 at start and goes up by 1 per weapon pickup, which only drops while it is below 3 (CMP #$03 at $A427), so it stays 0-3
    .byte $07,$0C
LDB51:
; data region $15DB51-$15DB51 (unused): entry 0 of the explosion sprite table $DB51 (LDA $DB51,X at $C51E/$C659, LDA $DB51,Y at $C6C2): all three readers skip a counter of 0 (BEQ at $C513, $C627, $C6B8), the counters start at 7, 2 and 6-7 and count down to 1
    .byte $49,$48,$47,$46,$45,$44,$43,$42
LDB59:
; data region $15DB59-$15DB59 (unused): entry 0 of the 34-byte sprite table $DB59 (LDA $DB59,Y at $C75C, Y = EVTXPosiL after DEC: set to $20, read with $1F down to 1, 0 and 1 skip the read at $C746/$C74A)
    .byte $54,$54,$55,$55,$56,$56,$57,$57,$20,$21,$22,$23,$20,$21,$22,$23
    .byte $23,$54,$54,$55,$55,$56,$56,$57,$57,$20,$21,$22,$23,$20,$21,$22
; data region $15DB79-$15DB7A (unused): entries $20-$21 of the sprite table $DB59: the index is at most $1F when read (EVTXPosiL is set to $20 and decremented before LDA $DB59,Y at $C75C)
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
; data region $15DC78-$15DC79 (table): sprite numbers $DC78 (falling shot, LDA $DC78 at $C58C for each FallShotActive slot) and $DC79 (weapon item, LDA $DC79 at $C3E7 while WeaponItemActive), drawn in paths not taken in recorded play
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
    .byte $05,$04
; data region $15DD0F-$15DD3E (table): stage 1 enemy wave list $DCFD entries $12-$41 (ending $FF at $DD3E), read by LDA $DCFD,Y at $C78C in UpdateEnemyWaves with Y = WaveIndex ($0864, + 1 per wave at $CA30; $FF holds); recorded play did not get further than entry $11
    .byte $00,$01,$02,$08,$03,$00,$01,$04,$05,$0C,$0B,$03,$04,$05,$02,$0A
    .byte $08,$06,$07,$0C,$0A,$0D,$01,$09,$05,$04,$08,$03,$0A,$02,$07,$06
    .byte $0B,$0D,$04,$05,$08,$09,$0C,$00,$03,$04,$06,$0B,$05,$08,$0A,$FF
LDD3F:
    .byte $08,$03,$0A,$02,$0C,$07,$06,$0B,$0D,$04,$05,$08,$09,$0C,$00
; data region $15DD4E-$15DD80 (table): stage 2 enemy wave list $DD3F entries $0F-$41 (ending $FF at $DD80), read by LDA $DD3F,Y at $C79C with Y = WaveIndex
    .byte $03,$04,$06,$0B,$05,$08,$0A,$08,$0B,$04,$05,$0A,$08,$09,$03,$04
    .byte $00,$0C,$05,$07,$04,$0D,$01,$0B,$05,$04,$00,$01,$02,$00,$01,$04
    .byte $05,$0C,$0B,$03,$04,$05,$02,$0A,$08,$06,$07,$0C,$0A,$0D,$01,$09
    .byte $05,$04,$FF
LDD81:
    .byte $00,$01,$04,$05,$0C,$0B,$03,$04,$05,$02,$0A
; data region $15DD8C-$15DDC2 (table): stage 3 enemy wave list $DD81 entries $0B-$41 (ending $FF at $DDC2), read by LDA $DD81,Y at $C7A8 with Y = WaveIndex
    .byte $08,$06,$07,$0C,$0A,$0D,$01,$09,$05,$04,$08,$0B,$04,$05,$0A,$08
    .byte $09,$03,$04,$00,$0C,$05,$07,$04,$0D,$01,$0B,$05,$04,$00,$01,$02
    .byte $0C,$08,$03,$0A,$02,$07,$06,$0B,$0D,$04,$05,$08,$09,$0C,$00,$03
    .byte $04,$06,$0B,$05,$08,$0A,$FF
LDDC3:
; data region $15DDC3-$15DDC3 (unused): entry 0 of the 18-byte muzzle sprite table $DDC3 (LDA $DDC3,Y at $C55E, Y = StreamWarmup $0884: set to $10 at $AECC, read $10 down to 1, BEQ at $C559 skips 0)
    .byte $59
; data region $15DDC4-$15DDD3 (table): muzzle sprite table $DDC3 entries 1-$10, read by LDA $DDC3,Y at $C55E with Y = StreamWarmup ($10 down to 1) while the big enemy's shot stream warms up (UpdateShotStream, not run in recorded play)
    .byte $59,$5A,$5A,$59,$59,$5A,$5A,$59,$59,$5A,$5A,$59,$59,$5A,$5A,$59
; data region $15DDD4-$15DDD4 (unused): entry $11 of the muzzle sprite table $DDC3 (StreamWarmup starts at $10)
    .byte $59
LDDD5:
    .byte $4A,$4B,$4C,$4D,$4E,$4F,$50,$51,$52,$53
LDDDF:
; data region $15DDDF-$15DDED (table): mirrored fan-shot X step table $DDDF, read by LDA $DDDF,X at $AD27 in MoveFanShots with X = shot slot 0-$0E (CMP #$0F at $AE29) when FanMirror ($087A) is set; fans are fired by FireLargeEnemyFan ($ACA8-$ACFE), not seen in recorded play
    .byte $5E,$62,$64,$62,$5E,$57,$4D,$40,$32,$22,$11,$00,$11,$22,$32
; data region $15DDEE-$15DDEE (unused): entry $0F ($80) of the fan-shot table $DDDF: MoveFanShots and the fan spawner use slots 0-$0E only (CMP #$0F at $AE29 and $ACF2)
    .byte $80
LDDEF:
; data region $15DDEF-$15DDFD (table): mirrored fan-shot Y step table $DDEF, read by LDA $DDEF,X at $AD2D with X = slot 0-$0E when FanMirror is set
    .byte $22,$11,$00,$11,$22,$32,$40,$4D,$57,$5E,$62,$64,$62,$5E,$57
; data region $15DDFE-$15DDFE (unused): entry $0F ($80) of the fan-shot table $DDEF (slots 0-$0E only)
    .byte $80
LDDFF:
; data region $15DDFF-$15DDFF (table): entry 0 of the mirrored fan-shot X sign table $DDFF, read by LDA $DDFF,X at $AD76 (X = slot 0-$0E) when FanMirror is set
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$00,$00,$00
LDE0F:
    .byte $FF
; data region $15DE10-$15DE1D (table): entries 1-$0E of the mirrored fan-shot Y sign table $DE0F, read by LDA $DE0F,X at $ADC3 (X = slot 0-$0E)
    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $15DE1E-$15DE1E (unused): entry $0F of the fan-shot table $DE0F (slots 0-$0E only)
    .byte $00
LDE1F:
; data region $15DE1F-$15DE2D (table): fan-shot X step table $DE1F, read by LDA $DE1F,X at $AD18 in MoveFanShots with X = slot 0-$0E when FanMirror is 0
    .byte $64,$62,$5E,$32,$22,$11,$00,$11,$22,$32,$40,$4D,$57,$5E,$62
; data region $15DE2E-$15DE2E (unused): entry $0F ($80) of the fan-shot table $DE1F (slots 0-$0E only)
    .byte $80
LDE2F:
; data region $15DE2F-$15DE3D (table): fan-shot Y step table $DE2F, read by LDA $DE2F,X at $AD1E with X = slot 0-$0E when FanMirror is 0
    .byte $00,$11,$22,$57,$5E,$62,$64,$62,$5E,$57,$4D,$40,$32,$22,$11
; data region $15DE3E-$15DE3E (unused): entry $0F ($80) of the fan-shot table $DE2F (slots 0-$0E only)
    .byte $80
LDE3F:
; data region $15DE3F-$15DE4D (table): fan-shot X sign table $DE3F ($00/$FF), read by LDA $DE3F,X at $AD6C with X = slot 0-$0E when FanMirror is 0
    .byte $00,$00,$00,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $15DE4E-$15DE4E (unused): entry $0F of the fan-shot table $DE3F (slots 0-$0E only)
    .byte $00
LDE4F:
; data region $15DE4F-$15DE5D (table): fan-shot Y sign table $DE4F, read by LDA $DE4F,X at $ADB9 with X = slot 0-$0E
    .byte $00,$0F,$0F,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $15DE5E-$15DE5E (unused): entry $0F of the fan-shot table $DE4F (slots 0-$0E only)
    .byte $00
LDE5F:
; data region $15DE5F-$15DE9D (table): bank 0AE $DE5F, $DE74, $DE89: three 21-byte rows (X step, Y step, sign: $00/$FF) of a shot pattern of the big enemies, read by LDA $DE5F,X at $B122, LDA $DE74,X at $B128 and LDA $DE89,X at $B17D; not run in recorded play
    .byte $0D,$15,$1A,$1F,$13,$1A,$1F,$0D,$15,$1A,$1F,$13,$1A,$1F,$0D,$15
    .byte $1A,$1F,$13,$1A,$1F
LDE74:
    .byte $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$2C,$2C
LDE89:
    .byte $00,$00,$00,$00,$FF,$FF,$FF,$00,$00,$00,$00,$FF,$FF,$FF,$00,$00
    .byte $00,$00,$FF,$FF,$FF
LDE9E:
; data region $15DE9E-$15DEFD (table): bank 0AE $DE9E, $DEB6, $DECE, $DEE6: four 24-byte rows (X step, Y step, X sign, Y sign) of another shot pattern of the big enemies, read by LDA $DE9E,X at $B320, LDA $DEB6,X at $B326, LDA $DECE,X at $B361 and LDA $DEE6,X at $B3A0; not run in recorded play
    .byte $00,$00,$0E,$0E,$1C,$1C,$29,$29,$35,$35,$40,$40,$4D,$4D,$57,$57
    .byte $5E,$5E,$62,$62,$64,$64,$62,$62
LDEB6:
    .byte $64,$64,$63,$63,$60,$60,$5B,$5B,$55,$55,$4D,$4D,$40,$40,$32,$32
    .byte $22,$22,$11,$11,$00,$00,$11,$11
LDECE:
    .byte $00,$00,$FF,$00,$FF,$00,$FF,$00,$FF,$00,$FF,$00,$FF,$00,$FF,$00
    .byte $FF,$00,$FF,$00,$FF,$00,$FF,$00
LDEE6:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$FF,$FF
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
; data region $15DF47-$15DF49 (table): big enemy sprite numbers for stages 1-3 at $DF47-$DF49, read by LDA $DF47/$DF48/$DF49 at $AB3C/$AB45/$AB4E (CurrentStage 1-3; recorded play only had stage 0's $DF46)
    .byte $5C
LDF48:
    .byte $5D
LDF49:
    .byte $5E
LDF4A:
; data region $15DF4A-$15DF4A (table): aimed enemy shot sprite number $DF4A, read by LDA $DF4A at $C5BB in the aimed-shot drawing loop (not run in recorded play)
    .byte $1E
LDF4B:
    .byte $64
LDF4C:
    .byte $65
LDF4D:
; data region $15DF4D-$15DF71 (table): big enemy death animation frame list $DF4D, entries 0-$24, read by LDA $DF4D,Y at $C446 with Y = DeathAnimFrame (wraps at $25, CMP #$25 at $C43A)
    .byte $5F,$60,$5F,$60,$20,$21,$5F,$60,$5F,$60,$23,$23,$5F,$60,$20,$22
    .byte $21,$61,$63,$61,$61,$20,$21,$61,$63,$61,$61,$23,$23,$61,$63,$20
    .byte $22,$21,$63,$63,$63
; data region $15DF72-$15DF74 (unused): entries $25-$27 ($63) of the death animation frame list $DF4D: DeathAnimFrame wraps to 0 at $25 (CMP #$25 at $C43A)
    .byte $63,$63,$63
LDF75:
    .byte $25
; data region $15DF76-$15DF76 (unused): the sprite number after $DF75 ($26, a second frame of the large white plane, tiles $150F40-$150F7F): LDA $DF75 at $CDFA reads only the first of the three; no operand, word or immediate pair gives $DF76
    .byte $26
LDF77:
; data region $15DF77-$15DF77 (table): sprite number $27, the VICTORY lettering: read by LDA $DF77 (bytes AD 77 DF at file $15AFF6, bank 0AD $AFF6) in FinishStage ($AF99), which draws it in the middle of the screen after the fourth large enemy is destroyed; not reached in the recordings, read in a run with the damage to the player patched out
    .byte $27
LDF78:
    .byte $24
; data region $15DF79-$15DF81 (unused): nine more copies of the pause sprite number $24 after $DF78: LDA $DF78 at $A1E3 reads only the first; no operand gives $DF79-$DF81
    .byte $24,$24,$24,$24,$24,$24,$24,$24,$24
; data region $15DF82-$15DFFF (other): $00 fill from the end of the bank 0AE tables to the end of the bank (126 bytes)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
