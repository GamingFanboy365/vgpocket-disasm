; Rainbows -- bank $1F6, file $3EC000-$3EDFFF, CPU $C000-$DFFF
; code 1749 bytes, CPU data 206, graphics 0, untouched 6269
.segment "BANK_1F6"

; data region $3EC000-$3EC000 (unused): bank 1F6 $C000: bank number byte ($06, the bank's index in the module); no instruction or recording reads it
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
; data region $3EC08F-$3EC098 (unused): map table in LoadMap's format: one pointer ($C091) and the map record it points at (map bank 1, graphics bits $12, header pointer $8001, then $9000 and $9001), read only by LoadMap ($EB3C) via LDA $C08F,Y at $EB5E; LoadMap is called only from $E4D8 in the routine at $E4BB, which nothing calls (no JSR/JMP or pointer to $E4BB)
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
    STA StageStartScrollY       ; C0B7
    LDA #$00                    ; C0B9
    STA StageStartScrollX       ; C0BB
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
    STA SprChrSetup             ; C0D3
    JSR SetSpriteChrBanks       ; C0D5
    LDA #<B1F5_89D5             ; C0D8
    STA $04                     ; C0DA
    LDA #>B1F5_89D5             ; C0DC
    STA $05                     ; C0DE
    JSR LoadPaletteBlocks       ; C0E0
    LDA #$00                    ; C0E3
    STA SndRequest              ; C0E5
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
; data region $3EC12A-$3EC12D (unused): code: JSR ScreenOff ($E4F6) / RTS after FinishRound's JMP $C0F1 at $C127; no JSR/JMP or pointer to $C12A in the module's banks (the same leftover as Bird Craze $C11B)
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
    STA TimeTens                ; C138
    LDA #$00                    ; C13B
    STA TimeOnes                ; C13D
    STA CaughtOnes              ; C140
    STA CaughtTens              ; C143
    STA SparkleActive           ; C146
    LDA $5000                   ; C149
    LDA RoundResult             ; C14C
    CMP #$00                    ; C14F
    BEQ LC156                   ; C151
    JMP LC15C                   ; C153
LC156:
    INC Level                   ; C156
    JMP LC193                   ; C159
LC15C:
    LDA RoundResult             ; C15C
    CMP #$01                    ; C15F
    BEQ LC166                   ; C161
    JMP LC169                   ; C163
LC166:
    JMP LC193                   ; C166
LC169:
; data region $3EC169-$3EC192 (code): bank 1F6 $C169-$C193: reached from the not-taken side of BEQ $C161
    LDA RoundResult             ; C169
    CMP #$02                    ; C16C
    BEQ LC173                   ; C16E
    JMP LC17E                   ; C170
LC173:
    LDA #$00                    ; C173
    STA Level                   ; C175
    JSR DrawLifeIcons           ; C178
    JMP LC193                   ; C17B
LC17E:
    LDA RoundResult             ; C17E
    CMP #$03                    ; C181
    BEQ LC188                   ; C183
    JMP LC193                   ; C185
LC188:
    LDA #$00                    ; C188
    STA Level                   ; C18A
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
    STA IrqPPUCTRL              ; C1A2
    LDA #$0E                    ; C1A4
    STA IrqPPUMASK              ; C1A6
    LDA #$23                    ; C1A8
    STA IrqPpuAddrHi            ; C1AA
    LDA #$00                    ; C1AC
    STA IrqPpuAddrLo            ; C1AE
    LDA #$00                    ; C1B0
    STA IrqScrollX              ; C1B2
    LDA #$00                    ; C1B4
    STA IrqScrollY              ; C1B6
    LDA #$80                    ; C1B8
    STA PotX                    ; C1BA
    JSR RandomizeStarX          ; C1BD
    LDA #$7F                    ; C1C0
    STA Unused0605              ; C1C2
    LDA #$03                    ; C1C5
    STA Unused0606              ; C1C7
    LDA #$95                    ; C1CA
    STA Unused0611              ; C1CC
    LDA #$02                    ; C1CF
    STA Unused0612              ; C1D1
    LDA #$18                    ; C1D4
    STA TrailFrame              ; C1D6
    LDA #$2C                    ; C1D9
    STA StarSprite              ; C1DB
    LDA #$19                    ; C1DE
    STA SparkleSprite           ; C1E0
    LDA #$03                    ; C1E3
    STA Unused060A              ; C1E5
    LDA #$08                    ; C1E8
    STA StarAnimTimer           ; C1EA
    LDA #$05                    ; C1ED
    STA SparkleTimer            ; C1EF
    LDA #$03                    ; C1F2
    STA StarYFrac               ; C1F4
    STA StarY                   ; C1F7
    LDA #$06                    ; C1FA
    STA TimeTens                ; C1FC
    LDA #$00                    ; C1FF
    STA Level                   ; C201
    LDA #$FF                    ; C204
    STA Unused0626              ; C206
    LDA #$00                    ; C209
    STA Unused0608              ; C20B
    STA Unused060B              ; C20E
    STA SparkleActive           ; C211
    STA SparkleStep             ; C214
    STA PotHoldTimer            ; C217
    STA TimeOnes                ; C21A
    STA SecondFrames            ; C21D
    STA CatchPending            ; C220
    STA Paused                  ; C223
    STA RoundResult             ; C226
    RTS                         ; C229
EndRound:
; compares the rainbow count $0621/$0620 with the target of level $0624; short of it sets $0629 and RemoveLifeIcon; shows the result sprite ($0629: 0 pass, 1 fail, 2 no lives left) at X $80, Y $60 for four seconds
    LDA #$00                    ; C22A
    STA RoundResult             ; C22C
    STA PhaseSeconds            ; C22F
    LDY Level                   ; C231
    LDA CaughtTens              ; C234
    CMP LC7B2,Y                 ; C237
    BCS LC244                   ; C23A
    LDA #$01                    ; C23C
    STA RoundResult             ; C23E
    JMP LC25F                   ; C241
LC244:
    LDY Level                   ; C244
    LDA LC7B2,Y                 ; C247
    CMP CaughtTens              ; C24A
    BNE LC25F                   ; C24D
    LDY Level                   ; C24F
    LDA CaughtOnes              ; C252
    CMP LC7B7,Y                 ; C255
    BCS LC25F                   ; C258
    LDA #$01                    ; C25A
    STA RoundResult             ; C25C
LC25F:
    LDA RoundResult             ; C25F
    BEQ LC267                   ; C262
    JSR RemoveLifeIcon          ; C264
LC267:
    JSR JmpClrACTFun            ; C267
    JSR AdvanceScrollX          ; C26A
    JSR DrawPot                 ; C26D
    INC SecondFrames            ; C270
    LDA SecondFrames            ; C273
    CMP #$3C                    ; C276
    BCC LC287                   ; C278
    LDA #$00                    ; C27A
    STA SecondFrames            ; C27C
    INC PhaseSeconds            ; C27F
    LDA PhaseSeconds            ; C281
    CMP #$04                    ; C283
    BEQ LC2C3                   ; C285
LC287:
    LDA SecondFrames            ; C287
    CMP #$1E                    ; C28A
    BCS LC2BD                   ; C28C
    LDA NoLivesLeft             ; C28E
    BEQ LC29D                   ; C291
    LDA #$02                    ; C293
    STA RoundResult             ; C295
    LDA #$00                    ; C298
    STA NoLivesLeft             ; C29A
LC29D:
    LDA RoundResult             ; C29D
    CMP #$00                    ; C2A0
    BNE LC2B0                   ; C2A2
    LDA Level                   ; C2A4
    CMP #$04                    ; C2A7
    BNE LC2B0                   ; C2A9
    LDA #$03                    ; C2AB
    STA RoundResult             ; C2AD
LC2B0:
    LDY RoundResult             ; C2B0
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
; data region $3EC2C4-$3EC2C4 (table): bank 1F6 $C2C4: entry 0 ($2A) of the 4-byte round result sprite table at $C2C4, read by LDA $C2C4,Y at $C2B3 in EndRound with Y = RoundResult $0629 (LDY at $C2B0): 0 for a passed round, 1 short of the target, 2 no lives left ($C295), 3 last level passed ($C2AD), so a passed round reads this entry (entry 1 at $C2C5 has a real read flag; entries 2-3 are noted at $C2C6); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $C2C3 sets it too; the bytes after it are read in the recordings
    .byte $2A,$25
; data region $3EC2C6-$3EC2C7 (table): entries 2 and 3 of the round result sprite table at $C2C4, read by LDA $C2C4,Y at $C2B3 with Y = RoundResult (2 when no lives are left, set at $C295; 3 when level 4 is passed, set at $C2AD)
    .byte $29,$3A
ShowLevelIntro:
; for six seconds: the level sprites ($1E and $1F + level $0624 at Y $45) and the sprites $26 then $27 at X $80, Y $60
    LDA #$00                    ; C2C8
    STA PhaseSeconds            ; C2CA
LC2CC:
    JSR JmpClrACTFun            ; C2CC
    JSR AdvanceScrollX          ; C2CF
    INC SecondFrames            ; C2D2
    LDA SecondFrames            ; C2D5
    CMP #$3C                    ; C2D8
    BCC LC2E3                   ; C2DA
    LDA #$00                    ; C2DC
    STA SecondFrames            ; C2DE
    INC PhaseSeconds            ; C2E1
LC2E3:
    LDA SecondFrames            ; C2E3
    CMP #$1E                    ; C2E6
    BCC LC305                   ; C2E8
    LDA PhaseSeconds            ; C2EA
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
    LDA Level                   ; C30E
    CLC                         ; C311
    ADC #$1F                    ; C312
    LDX #$95                    ; C314
    LDY #$45                    ; C316
    JSR DrawSpriteAt            ; C318
    JSR DrawPot                 ; C31B
    LDA PhaseSeconds            ; C31E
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
    LDX PotX                    ; C334
    LDY #$BF                    ; C337
    JSR DrawSpriteAt            ; C339
    RTS                         ; C33C
DrawRainbowTrail:
; SelectTrailFrame, then the trail sprite from a table by $0609 at the star's X $060D and Y $0610
    JSR SelectTrailFrame        ; C33D
    LDY TrailFrame              ; C340
    LDA LC482,Y                 ; C343
    LDX StarX                   ; C346
    LDY StarY                   ; C349
    JSR DrawSpriteAt            ; C34C
    RTS                         ; C34F
SelectTrailFrame:
; $0609 (0-15) from the star's Y $0610 in steps of 8 ($B8 and below)
    LDA StarY                   ; C350
    CMP #$B8                    ; C353
    BCC LC35F                   ; C355
    LDA #$00                    ; C357
    STA TrailFrame              ; C359
    JMP LC473                   ; C35C
LC35F:
    CMP #$B0                    ; C35F
    BCC LC36B                   ; C361
    LDA #$01                    ; C363
    STA TrailFrame              ; C365
    JMP LC473                   ; C368
LC36B:
    CMP #$A8                    ; C36B
    BCC LC377                   ; C36D
    LDA #$02                    ; C36F
    STA TrailFrame              ; C371
    JMP LC473                   ; C374
LC377:
    CMP #$A0                    ; C377
    BCC LC383                   ; C379
    LDA #$03                    ; C37B
    STA TrailFrame              ; C37D
    JMP LC473                   ; C380
LC383:
    CMP #$98                    ; C383
    BCC LC38F                   ; C385
    LDA #$04                    ; C387
    STA TrailFrame              ; C389
    JMP LC473                   ; C38C
LC38F:
    CMP #$90                    ; C38F
    BCC LC39B                   ; C391
    LDA #$05                    ; C393
    STA TrailFrame              ; C395
    JMP LC473                   ; C398
LC39B:
    CMP #$88                    ; C39B
    BCC LC3A7                   ; C39D
    LDA #$06                    ; C39F
    STA TrailFrame              ; C3A1
    JMP LC473                   ; C3A4
LC3A7:
    CMP #$80                    ; C3A7
    BCC LC3B3                   ; C3A9
    LDA #$07                    ; C3AB
    STA TrailFrame              ; C3AD
    JMP LC473                   ; C3B0
LC3B3:
    CMP #$78                    ; C3B3
    BCC LC3BF                   ; C3B5
    LDA #$08                    ; C3B7
    STA TrailFrame              ; C3B9
    JMP LC473                   ; C3BC
LC3BF:
    CMP #$70                    ; C3BF
    BCC LC3CB                   ; C3C1
    LDA #$09                    ; C3C3
    STA TrailFrame              ; C3C5
    JMP LC473                   ; C3C8
LC3CB:
    CMP #$68                    ; C3CB
    BCC LC3D7                   ; C3CD
    LDA #$0A                    ; C3CF
    STA TrailFrame              ; C3D1
    JMP LC473                   ; C3D4
LC3D7:
    CMP #$60                    ; C3D7
    BCC LC3E3                   ; C3D9
    LDA #$0B                    ; C3DB
    STA TrailFrame              ; C3DD
    JMP LC473                   ; C3E0
LC3E3:
    CMP #$58                    ; C3E3
    BCC LC3EF                   ; C3E5
    LDA #$0C                    ; C3E7
    STA TrailFrame              ; C3E9
    JMP LC473                   ; C3EC
LC3EF:
    CMP #$50                    ; C3EF
    BCC LC3FB                   ; C3F1
    LDA #$0D                    ; C3F3
    STA TrailFrame              ; C3F5
    JMP LC473                   ; C3F8
LC3FB:
    CMP #$48                    ; C3FB
    BCC LC407                   ; C3FD
    LDA #$0E                    ; C3FF
    STA TrailFrame              ; C401
    JMP LC473                   ; C404
LC407:
    CMP #$40                    ; C407
    BCC LC413                   ; C409
    LDA #$0F                    ; C40B
    STA TrailFrame              ; C40D
    JMP LC473                   ; C410
LC413:
    CMP #$38                    ; C413
    BCC LC41F                   ; C415
    LDA #$10                    ; C417
    STA TrailFrame              ; C419
    JMP LC473                   ; C41C
LC41F:
    CMP #$30                    ; C41F
    BCC LC42B                   ; C421
    LDA #$11                    ; C423
    STA TrailFrame              ; C425
    JMP LC473                   ; C428
LC42B:
    CMP #$28                    ; C42B
    BCC LC437                   ; C42D
    LDA #$12                    ; C42F
    STA TrailFrame              ; C431
    JMP LC473                   ; C434
LC437:
    CMP #$20                    ; C437
    BCC LC443                   ; C439
    LDA #$13                    ; C43B
    STA TrailFrame              ; C43D
    JMP LC473                   ; C440
LC443:
    CMP #$18                    ; C443
    BCC LC44F                   ; C445
    LDA #$14                    ; C447
    STA TrailFrame              ; C449
    JMP LC473                   ; C44C
LC44F:
    CMP #$10                    ; C44F
    BCC LC45B                   ; C451
    LDA #$15                    ; C453
    STA TrailFrame              ; C455
    JMP LC473                   ; C458
LC45B:
    CMP #$08                    ; C45B
    BCC LC467                   ; C45D
    LDA #$16                    ; C45F
    STA TrailFrame              ; C461
    JMP LC473                   ; C464
LC467:
    CMP #$00                    ; C467
    BCC LC473                   ; C469
    LDA #$17                    ; C46B
    STA TrailFrame              ; C46D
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
    STA StarX                   ; C47E
    RTS                         ; C481
LC482:
; data region $3EC482-$3EC482 (table): bank 1F6 $C482: entry 0 ($00) of the rainbow trail sprite table at $C482, read by LDA $C482,Y at $C343 in DrawRainbowTrail with Y = TrailFrame $0609 (LDY at $C340), which SelectTrailFrame ($C350, called at $C33D) sets to 0-23 from the star's height: 0 when StarY is $B8 or more, so a star near the bottom reads this entry (entries 1-23 have real read flags); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $C481 sets it too; the bytes after it are read in the recordings
    .byte $00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F
    .byte $10,$11,$12,$13,$14,$15,$16,$17
; data region $3EC49A-$3EC49A (unused): entry 24 ($18) of the rainbow trail sprite table at $C482 (25 bytes $00-$18), read by LDA $C482,Y at $C343 with Y = TrailFrame; SelectTrailFrame ($C350), called just before, always sets TrailFrame to 0-23 (its last test CMP #$00 always sets the carry), so the $18 stored at $C1D4 is overwritten before any read and entry 24 is never read
    .byte $18
UpdateFallingStar:
; unless paused ($0623): steps the star frame $060C every 8 frames, adds the level's fall speed to $060F/$0610; at the bottom picks a new X and restarts at the top, or ends the round (time 00); draws the star
    LDA Paused                  ; C49B
    BNE LC4EC                   ; C49E
    DEC StarAnimTimer           ; C4A0
    LDA StarAnimTimer           ; C4A3
    BNE LC4BC                   ; C4A6
    LDA #$08                    ; C4A8
    STA StarAnimTimer           ; C4AA
    INC StarSprite              ; C4AD
    LDA StarSprite              ; C4B0
    CMP #$2F                    ; C4B3
    BCC LC4BC                   ; C4B5
    LDA #$2C                    ; C4B7
    STA StarSprite              ; C4B9
LC4BC:
    LDY Level                   ; C4BC
    LDA StarYFrac               ; C4BF
    CLC                         ; C4C2
    ADC LC79E,Y                 ; C4C3
    STA StarYFrac               ; C4C6
    LDA StarY                   ; C4C9
    ADC LC7A3,Y                 ; C4CC
    STA StarY                   ; C4CF
    CMP #$C0                    ; C4D2
    BCC LC4EC                   ; C4D4
    JSR RandomizeStarX          ; C4D6
    LDA #$00                    ; C4D9
    STA StarYFrac               ; C4DB
    STA StarY                   ; C4DE
    LDA TimeOnes                ; C4E1
    ORA TimeTens                ; C4E4
    BNE LC4EC                   ; C4E7
    JMP FinishRound             ; C4E9
LC4EC:
    LDA StarSprite              ; C4EC
    LDX StarX                   ; C4EF
    LDY StarY                   ; C4F2
    JSR DrawSpriteAt            ; C4F5
    RTS                         ; C4F8
CheckStarCatch:
; a star low enough within 12 pixels of the pot X $0604: sparkle at its X ($0618), sound, $0622 (count up), $0619; then animates the sparkle frames (table) at Y $A7
    LDA Paused                  ; C4F9
    BNE LC53C                   ; C4FC
    LDA SparkleActive           ; C4FE
    BNE LC53C                   ; C501
    LDA StarY                   ; C503
    CMP #$A7                    ; C506
    BCC LC53C                   ; C508
    CMP #$B2                    ; C50A
    BCS LC53C                   ; C50C
    LDA PotX                    ; C50E
    SEC                         ; C511
    SBC #$0C                    ; C512
    CMP StarX                   ; C514
    BCS LC53C                   ; C517
    LDA PotX                    ; C519
    CLC                         ; C51C
    ADC #$0C                    ; C51D
    CMP StarX                   ; C51F
    BCC LC53C                   ; C522
    LDA StarX                   ; C524
    STA SparkleX                ; C527
    LDA #$01                    ; C52A
    STA SparkleActive           ; C52C
    LDA #$11                    ; C52F
    STA SndRequest              ; C531
    STA CatchPending            ; C534
    LDA #$10                    ; C537
    STA PotHoldTimer            ; C539
LC53C:
    LDA SparkleActive           ; C53C
    BEQ LC580                   ; C53F
    DEC SparkleTimer            ; C541
    LDA SparkleTimer            ; C544
    BNE LC575                   ; C547
    LDA #$05                    ; C549
    STA SparkleTimer            ; C54B
    INC SparkleStep             ; C54E
    LDY SparkleStep             ; C551
    LDA LC581,Y                 ; C554
    STA SparkleSprite           ; C557
    LDA SparkleStep             ; C55A
    CMP #$04                    ; C55D
    BNE LC575                   ; C55F
    LDA #$00                    ; C561
    STA SparkleStep             ; C563
    STA SparkleActive           ; C566
    LDY SparkleStep             ; C569
    LDA LC581,Y                 ; C56C
    STA SparkleSprite           ; C56F
    JMP LC580                   ; C572
LC575:
    LDA SparkleSprite           ; C575
    LDX SparkleX                ; C578
    LDY #$A7                    ; C57B
    JSR DrawSpriteAt            ; C57D
LC580:
    RTS                         ; C580
LC581:
; data region $3EC581-$3EC581 (table): bank 1F6 $C581: entry 0 ($19) of the 4-byte sparkle sprite table at $C581, read by LDA $C581,Y at $C56C with Y = the sparkle step just reset to 0 (LDA #$00 / STA at $C561-$C563 once the step reaches 4) and at $C554 with Y = the step after INC (1-4): the reset reads this entry (entries 1-3 have real read flags; at step 4 the read at $C554 takes the byte after the table, the JSR opcode at $C585, which the reset overwrites at once); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $C580 sets it too; the bytes after it are read in the recordings
    .byte $19,$1A,$1B,$1C
UpdatePot:
; JmpBiosKeyFun; moves the pot X $0603/$0604 with Left/Right at the level's speed, clamped to the screen (unless $0619 holds it); Start toggles the pause flag $0623
    JSR JmpBiosKeyFun           ; C585
    LDA Paused                  ; C588
    BEQ LC590                   ; C58B
    JMP LC5E2                   ; C58D
LC590:
    LDY Level                   ; C590
    LDA PotHoldTimer            ; C593
    BEQ LC59E                   ; C596
    DEC PotHoldTimer            ; C598
    JMP LC5E2                   ; C59B
LC59E:
    LDA PadHeld                 ; C59E
    AND #$02                    ; C5A0
    BEQ LC5C0                   ; C5A2
    LDA PotXFrac                ; C5A4
    SEC                         ; C5A7
    SBC LC7A8,Y                 ; C5A8
    STA PotXFrac                ; C5AB
    LDA PotX                    ; C5AE
    SBC LC7AD,Y                 ; C5B1
    STA PotX                    ; C5B4
    CMP #$16                    ; C5B7
    BCS LC5C0                   ; C5B9
    LDA #$16                    ; C5BB
    STA PotX                    ; C5BD
LC5C0:
    LDA PadHeld                 ; C5C0
    AND #$01                    ; C5C2
    BEQ LC5E2                   ; C5C4
    LDA PotXFrac                ; C5C6
    CLC                         ; C5C9
    ADC LC7A8,Y                 ; C5CA
    STA PotXFrac                ; C5CD
    LDA PotX                    ; C5D0
    ADC LC7AD,Y                 ; C5D3
    STA PotX                    ; C5D6
    CMP #$F3                    ; C5D9
    BCC LC5E2                   ; C5DB
    LDA #$F3                    ; C5DD
    STA PotX                    ; C5DF
LC5E2:
    LDA PadPressed              ; C5E2
    AND #$10                    ; C5E4
    BEQ LC5FA                   ; C5E6
    LDA Paused                  ; C5E8
    BEQ LC5F5                   ; C5EB
    LDA #$00                    ; C5ED
    STA Paused                  ; C5EF
    JMP LC5FA                   ; C5F2
LC5F5:
    LDA #$01                    ; C5F5
    STA Paused                  ; C5F7
LC5FA:
    RTS                         ; C5FA
UpdateTimer:
; every 60 frames ($061F) counts the time digits $061A/$061B down (unless paused), then DrawTime
    INC SecondFrames            ; C5FB
    LDA SecondFrames            ; C5FE
    CMP #$3C                    ; C601
    BCC LC62F                   ; C603
    LDA #$00                    ; C605
    STA SecondFrames            ; C607
    LDA Paused                  ; C60A
    BNE LC62C                   ; C60D
    LDA TimeOnes                ; C60F
    BEQ LC61A                   ; C612
    DEC TimeOnes                ; C614
    JMP LC62C                   ; C617
LC61A:
    LDA TimeTens                ; C61A
    BEQ LC62C                   ; C61D
    LDA #$09                    ; C61F
    STA TimeOnes                ; C621
    LDA TimeTens                ; C624
    BEQ LC62C                   ; C627
    DEC TimeTens                ; C629
LC62C:
    JSR DrawTime                ; C62C
LC62F:
    RTS                         ; C62F
DrawTime:
; the time digits $061B/$061A as tiles $0742+n at PPU $033D/$033E (QueueScreenBlock)
    LDA TimeTens                ; C630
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
    LDA TimeOnes                ; C64F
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
    LDA CatchPending            ; C66F
    BEQ LC691                   ; C672
    LDA #$00                    ; C674
    STA CatchPending            ; C676
    LDA CaughtOnes              ; C679
    CMP #$09                    ; C67C
    BEQ LC686                   ; C67E
    INC CaughtOnes              ; C680
    JMP LC68E                   ; C683
LC686:
    LDA #$00                    ; C686
    STA CaughtOnes              ; C688
    INC CaughtTens              ; C68B
LC68E:
    JSR DrawRainbowCount        ; C68E
LC691:
    RTS                         ; C691
DrawRainbowCount:
; the count digits $0621/$0620 at PPU $0330/$0331
    LDA CaughtTens              ; C692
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
    LDA CaughtOnes              ; C6B1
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
; data region $3EC6D1-$3EC6D1 (unused): bank 1F6 $C6D1: byte 0 ($30) of the ten-byte table $30-$39 at $C6D1-$C6DA (the ASCII codes of the digits 0-9) between the RTS at $C6D0 and the code at $C6DB; nothing reads it: no absolute or indexed operand, pointer word or lo/hi immediate pair in banks 1F0-1F7 gives an address in $C6D1-$C6DA; the read flag in the log is only the discarded read after the RTS at $C6D0; bytes 1-9 are noted at $C6D2
    .byte $30
; data region $3EC6D2-$3EC6DA (unused): bytes 1-9 of a ten-byte table at $C6D1 holding $30-$39 in order (the ASCII digit codes '0'-'9'), right after the RTS at $C6D0; nothing refers to $C6D1 (no word, immediate pair or operand in the module's banks), and the only recorded read of $C6D1 is the dummy read of the RTS before it (every executed RTS in this bank has its next byte marked read)
    .byte $31,$32,$33,$34,$35,$36,$37,$38,$39
DrawTargetCount:
; the target digits of level $0624 (two tables) at PPU $0336/$0337
    LDY Level                   ; C6DB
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
    LDY Level                   ; C6FD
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
    STA IconsDrawn              ; C722
    LDA #$24                    ; C724
    STA PhaseSeconds            ; C726
LC728:
    LDA #$40                    ; C728
    STA $04                     ; C72A
    LDA #$07                    ; C72C
    STA $05                     ; C72E
    LDA PhaseSeconds            ; C730
    STA $02                     ; C732
    LDA #$03                    ; C734
    STA $03                     ; C736
    LDA #$02                    ; C738
    STA $06                     ; C73A
    LDA #$02                    ; C73C
    STA $07                     ; C73E
    JSR QueueScreenBlock        ; C740
    INC IconsDrawn              ; C743
    LDA IconsDrawn              ; C745
    CMP #$03                    ; C747
    INC PhaseSeconds            ; C749
    INC PhaseSeconds            ; C74B
    BCC LC728                   ; C74D
    LDA PhaseSeconds            ; C74F
    STA LifeIconPos             ; C751
    RTS                         ; C754
RemoveLifeIcon:
; moves $062A back two tiles and queues the stage screen's own 2x2 block at that position (erasing the icon); with none left sets $062B
    LDA LifeIconPos             ; C755
    CMP #$24                    ; C758
    BEQ LC782                   ; C75A
    DEC LifeIconPos             ; C75C
    DEC LifeIconPos             ; C75F
    LDA LifeIconPos             ; C762
    STA $04                     ; C765
    LDA #$03                    ; C767
    STA $05                     ; C769
    LDA LifeIconPos             ; C76B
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
    STA NoLivesLeft             ; C784
LC787:
    RTS                         ; C787
DrawPauseSprite:
; while paused ($0623), sprite $28 at X $80, Y $64 in the second half of each second ($061F >= $1E)
    LDA Paused                  ; C788
    BEQ LC79D                   ; C78B
    LDA SecondFrames            ; C78D
    CMP #$1E                    ; C790
    BCC LC79D                   ; C792
    LDA #$28                    ; C794
    LDX #$80                    ; C796
    LDY #$64                    ; C798
    JSR DrawSpriteAt            ; C79A
LC79D:
    RTS                         ; C79D
LC79E:
; data region $3EC79E-$3EC79E (table): bank 1F6 $C79E: entry 0 ($00) of the 5-byte star fall speed (fraction) table at $C79E, read by ADC $C79E,Y at $C4C3 in UpdateFallingStar with Y = Level $0624 (LDY at $C4BC; 0-4, see the note at $C79F): level 0, the first, reads this entry (the whole-part table entry $C7A3 for the same level has a real read flag); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $C79D sets it too; the bytes after it are noted at $C79F
    .byte $00
; data region $3EC79F-$3EC7A2 (table): entries 1-4 of the star fall speed (fraction) table at $C79E, read by ADC $C79E,Y at $C4C3 with Y = Level ($0624, 0-4: StartNextRound raises it, and level 4 passed sets RoundResult 3, which resets it)
    .byte $C0,$80,$40,$00
LC7A3:
    .byte $03
; data region $3EC7A4-$3EC7A7 (table): entries 1-4 of the star fall speed (whole part) table at $C7A3, read by ADC $C7A3,Y at $C4CC with Y = Level (0-4)
    .byte $03,$04,$05,$06
LC7A8:
    .byte $70
; data region $3EC7A9-$3EC7AC (table): entries 1-4 of the pot speed (fraction) table at $C7A8, read by SBC/ADC $C7A8,Y at $C5A8/$C5CA with Y = Level (0-4)
    .byte $70,$70,$70,$70
LC7AD:
    .byte $04
; data region $3EC7AE-$3EC7B1 (table): entries 1-4 of the pot speed (whole part) table at $C7AD, read by SBC/ADC $C7AD,Y at $C5B1/$C5D3 with Y = Level (0-4)
    .byte $04,$04,$04,$04
LC7B2:
    .byte $04
; data region $3EC7B3-$3EC7B6 (table): entries 1-4 of the target tens table at $C7B2, read by CMP/LDA $C7B2,Y at $C237, $C247 and $C6DE with Y = Level (0-4)
    .byte $05,$05,$06,$06
LC7B7:
    .byte $05
; data region $3EC7B8-$3EC7BB (table): entries 1-4 of the target units table at $C7B7, read by CMP/LDA $C7B7,Y at $C255 and $C700 with Y = Level (0-4)
    .byte $00,$05,$00,$05,$00,$00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF
    .byte $DB,$FF,$D5,$FF,$CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF
    .byte $AA,$FF,$A4,$FF,$9F,$FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF,$82,$FF
    .byte $7D,$FF,$78,$FF,$72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF,$59,$FF
    .byte $55,$FF,$50,$FF,$4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF,$37,$FF
    .byte $33,$FF,$2F,$FF,$2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF,$1C,$FF
    .byte $19,$FF,$16,$FF,$14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF
    .byte $08,$FF,$07,$FF,$05,$FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF,$01,$FF
    .byte $01,$FF,$01,$FF,$00,$FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF,$02,$FF
    .byte $03,$FF,$04,$FF,$05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF,$0D,$FF
    .byte $0F,$FF,$12,$FF,$14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF,$22,$FF
    .byte $25,$FF,$28,$FF,$2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF,$3F,$FF
    .byte $43,$FF,$47,$FF,$4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF,$63,$FF
    .byte $68,$FF,$6D,$FF,$72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF,$8D,$FF
    .byte $93,$FF,$99,$FF,$9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF
    .byte $C2,$FF,$C8,$FF,$CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF
    .byte $F4,$FF,$FA,$FF,$00,$00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00
    .byte $25,$00,$2B,$00,$31,$00,$38,$00,$3E,$00,$44,$00,$4A,$00,$50,$00
    .byte $56,$00,$5C,$00,$61,$00,$67,$00,$6D,$00,$73,$00,$78,$00,$7E,$00
    .byte $83,$00,$88,$00,$8E,$00,$93,$00,$98,$00,$9D,$00,$A2,$00,$A7,$00
    .byte $AB,$00,$B0,$00,$B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5,$00,$C9,$00
    .byte $CD,$00,$D1,$00,$D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1,$00,$E4,$00
    .byte $E7,$00,$EA,$00,$EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4,$00,$F6,$00
    .byte $F8,$00,$F9,$00,$FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE,$00,$FF,$00
    .byte $FF,$00,$FF,$00
; data region $3EC93C-$3EC93D (unused): entry 192 ($0100) of the 256-word sine table at $C7BC (word k = -256*sin(k*2*pi/256), all other entries match identified copies of the table elsewhere); nothing in this game refers to $C7BC or $C9BC (no word, immediate pair or operand)
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
; data region $3EC9BC-$3EC9BD (unused): entry 0 ($0100) of the 256-word cosine table at $C9BC (word k = 256*cos(k*2*pi/256), the rest match identified copies); nothing in this game refers to it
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
; data region $3ECBBC-$3ECCBC (unused): arctangent table, 257 bytes: entry i = floor(atan(i/256) * 128/pi), the angle in 1/256 turns ($00-$20); the same bytes as Earth'sstarfighter's table at $8E28 (file $080E28) that its GetAimAngle ($D929) reads; nothing in this game refers to $CBBC (no word, immediate pair or operand)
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
; data region $3ECCBD-$3ECCFC (unused): two 32-byte tables that follow the arctangent table in the same block of shared math tables as in Bird Craze ($2CCC71) and Fungi ($05DEB5): $BC down to $C4 in steps of 8 (with $04 at entry 17) and $44 up to $3C in steps of 8; nothing in this game refers to $CCBD or $CCDD
    .incbin "baserom.bin", $3ECCBD, $1343   ; never accessed in recorded play
